#!/usr/bin/env python3
"""MCP stdio server exposing the proof-finder Lean 4 tools to omp (or any MCP client).

Stdlib only. One long-lived process per client session keeps the warm Lean LSP pool alive across
calls; parallel tool calls run on a thread pool behind a per-project reader/writer lock.

Settings come from upstream's env overrides: PROOF_FINDER_WORKSPACES_ROOT, PROOF_FINDER_MATHLIB_TEMPLATE,
PROOF_FINDER_LEAN_TOOLCHAIN, PROOF_FINDER_RUNNER_MODE, PROOF_FINDER_WSL_DISTRO, PROOF_FINDER_DB_PATH,
plus PROOF_FINDER_UNSANDBOXED_PYTHON=1 to let math_python run without bwrap.
"""

from __future__ import annotations

import ast
import atexit
import json
import os
import sys
import threading
from concurrent.futures import ThreadPoolExecutor
from contextlib import contextmanager
from pathlib import Path
from typing import Any, Callable, Iterator, Optional

# Upstream's default ledger location needs the Hermes plugin_storage module; give it a host path instead.
os.environ.setdefault("PROOF_FINDER_DB_PATH", str(Path.home() / ".omp" / "plugin-data" / "proof-finder" / "data.db"))

_PROTO = None
if __name__ == "__main__":
    # fd 1 carries JSON-RPC only: keep a private handle, then point fd 1 (prints, inheriting children) at stderr.
    _PROTO = os.fdopen(os.dup(1), "w", encoding="utf-8", newline="\n")
    os.dup2(2, 1)
    sys.stdout = sys.stderr
    sys.stdin.reconfigure(encoding="utf-8", errors="replace")

from proof_finder import lean_project, pf_tools, runner, store  # noqa: E402  (after fd redirection on purpose)

VERSION = "0.2.1"
SUPPORTED_PROTOCOLS = ("2024-11-05", "2025-03-26", "2025-06-18", "2025-11-25")
INSTRUCTIONS = (
    "Lean 4 theorem proving, counterexample disproof, and lake comparator verification (NousResearch proof-finder). "
    "Read skill://proof-finder before using these tools. If proof_status/lean_check report the Mathlib base "
    "workspace missing, ask the user before calling proof_setup (it downloads the Mathlib cache, several GB)."
)

Handler = Callable[[dict[str, Any]], str]


def _err(message: str) -> str:
    return json.dumps({"error": message}, ensure_ascii=False)


def _with(text: str, **extra: str) -> str:
    """A handler's JSON result with extra top-level keys."""
    return json.dumps({**json.loads(text), **extra}, ensure_ascii=False)


# --- port-level tools and handler wrappers -------------------------------------------------------------------


def _handle_setup(args: dict[str, Any]) -> str:
    """Desktop 'Setup Mathlib' button equivalent: bootstrap <workspaces_root>/_base in the background."""
    r = runner.LeanRunner(runner.load_runner_config())
    seed = str(args.get("seed_from") or "").strip() or None
    started = False
    if not args.get("status_only") and not r.detect_mathlib_template():
        if seed:
            root = r.expand_path(seed).rstrip("/")
            needed = ("lean-toolchain", "lake-manifest.json", ".lake/packages/mathlib", runner.MATHLIB_OLEAN)
            missing = [rel for rel in needed if not r.path_exists(f"{root}/{rel}")]
            if missing:
                return _err(f"seed_from {seed!r} is not a prebuilt Lean/Mathlib project: missing {', '.join(missing)}.")
        started = bool(r.start_base_setup(seed_from=seed, lean_toolchain=r.config.lean_toolchain)["started"])
    env = r.probe_environment()
    return json.dumps(
        {"ready": bool(env.get("ready")), "started": started, "setup": runner.get_setup_state(), "environment": env},
        ensure_ascii=False,
    )


def _handle_campaign(args: dict[str, Any]) -> str:
    pid, action = str(args["project_id"]).strip(), args["action"]
    if action == "start":
        knobs = ("blind", "phase", "max_rounds", "workers_per_round", "plateau_rounds")
        given = {k: args[k] for k in knobs if args.get(k) is not None}
        store.create_campaign(project_id=pid, initial_hint=str(args.get("hint") or ""), **given)
    elif action == "round":
        camp = store.get_latest_campaign(pid)
        if not camp:
            return _err(f"Project {pid!r} has no campaign; call proof_campaign(action='start') first.")
        if args.get("round_num") is None:
            return _err("Missing required argument(s): round_num")
        rnd = store.record_campaign_round(
            campaign_id=camp["id"], project_id=pid, round_num=args["round_num"], kanban_task_id="",
            frontier_before=str(args.get("frontier_before") or ""), status="running",
        )
        store.update_campaign_round(
            rnd["id"], status="completed", summary=args.get("summary"),
            frontier_after=args.get("frontier_after"), finished=True,
        )
        if args.get("phase"):
            store.update_campaign(camp["id"], phase=args["phase"])
    camp = store.get_latest_campaign(pid)
    if camp:
        streak = 0
        for rnd in reversed(camp["rounds"]):
            if not rnd["frontier_after"] or rnd["frontier_after"] != rnd["frontier_before"]:
                break
            streak += 1
        camp["stall_streak"] = streak
    return json.dumps({"campaign": camp}, ensure_ascii=False)


def _write_manuscript(args: dict[str, Any]) -> str:
    # Upstream caps active drafts on insert only; a revision that puts a manuscript back into drafting counts too.
    if args.get("status") == "drafting" and args.get("manuscript_id") is not None:
        skip = {args["manuscript_id"], args.get("supersede_manuscript_id")}
        pid = str(args["project_id"]).strip().lower()
        drafts = store.list_manuscripts(pid, limit=100)
        others = [m["id"] for m in drafts if m["status"] == "drafting" and m["id"] not in skip]
        if len(others) >= store.MAX_ACTIVE_DRAFT_MANUSCRIPTS:
            return _err(
                f"Active drafting manuscript cap ({store.MAX_ACTIVE_DRAFT_MANUSCRIPTS}) reached: {others} are already "
                "drafting. Retire one with supersede_manuscript_id=<id>, or keep this manuscript out of drafting."
            )
    return pf_tools._handle_write_manuscript(args)


def _review_manuscript(args: dict[str, Any]) -> str:
    if not str(args["referee_model"]).strip():
        return _err("referee_model must name the model that reviewed the manuscript.")
    ms = store.get_manuscript(args["manuscript_id"])
    if ms and ms["status"] != "under_review":
        return _err(f"Manuscript {ms['id']} is {ms['status']!r}; only a manuscript that is under_review can be reviewed.")
    return pf_tools._handle_review_manuscript(args)


def _record_attempt(args: dict[str, Any]) -> str:
    text = pf_tools._handle_record_attempt(args)
    if args["outcome"] != "disproved" or "error" in json.loads(text):
        return text
    return _with(
        text,
        note=(
            "`disproved` is an unverified claim: no Lean proof of the negation was checked. It marks a helper "
            "lemma only; a root theorem keeps its status and is refuted with proof_submit_disproof."
        ),
    )


def _submit_lemma(args: dict[str, Any]) -> str:
    text = pf_tools._handle_submit_lemma(args)
    if not json.loads(text).get("accepted"):
        return text
    return _with(
        text,
        meaning=(
            "This module's declaration of that name builds, is sorry-free, uses only the standard axioms and "
            "passed a kernel replay. Its statement was not compared with the registered one: only proof_verify "
            "checks the root theorem against Challenge.lean."
        ),
    )


def _propose_challenge(args: dict[str, Any]) -> str:
    data = json.loads(pf_tools._handle_propose_challenge(args))
    for hermes_card_key in ("directive", "next_step"):  # they ask for a Desktop card omp cannot render
        data.pop(hermes_card_key, None)
    return json.dumps(data, ensure_ascii=False)


def _verify(args: dict[str, Any]) -> str:
    if args.get("verification_id") is not None:
        # The poller thread that finalizes a run dies with the server process that launched it.
        lean_project.reconcile_running_verification(str(args["project_id"]).strip())
    return pf_tools._handle_verify(args)


_SETUP_SCHEMA = {
    "name": "proof_setup",
    "description": (
        "Initialize or inspect the shared Lean 4 + Mathlib base workspace (<workspaces_root>/_base) that every "
        "project hardlinks from. Unless the base is ready (Mathlib's compiled files present), starts or resumes a "
        "background `lake update && lake exe cache get` (or hardlinks from seed_from); call again with "
        "status_only=true to poll until `ready` is true. The download runs inside this server: ending the omp "
        "session interrupts it, and calling proof_setup again resumes. Returns `ready`, the setup state and a "
        "runner environment probe (lean, lake, rg, bwrap, comparator availability)."
    ),
    "parameters": {
        "type": "object",
        "properties": {
            "status_only": {"type": "boolean", "description": "Only report setup state and environment; never start setup."},
            "seed_from": {
                "type": "string",
                "description": "Optional path to an existing prebuilt Lean/Mathlib project to hardlink packages from instead of downloading (same filesystem as the workspaces root).",
            },
        },
    },
}

_CAMPAIGN_SCHEMA = {
    "name": "proof_campaign",
    "description": (
        "Persist campaign state in the ledger so the lead can resume after a restart or context compaction. "
        "action='start' opens a campaign (blind flag, phase, round budget); action='round' records or updates one "
        "round (summary, frontier before/after, optional phase change); action='get' returns the latest campaign "
        "with all rounds and `stall_streak` (trailing rounds whose frontier did not change). An approved "
        "proof_review_manuscript moves a running research-phase campaign to `formalize`."
    ),
    "parameters": {
        "type": "object",
        "properties": {
            "action": {"type": "string", "enum": ["start", "round", "get"]},
            "project_id": {"type": "string", "description": "Project slug."},
            "blind": {"type": "boolean", "description": "start: blind campaign (no literature, blind agents only)."},
            "phase": {"type": "string", "enum": ["research", "formalize", "direct"], "description": "start: initial phase (default direct). round: move the campaign to this phase."},
            "max_rounds": {"type": "integer", "description": "start: round budget agreed with the user."},
            "workers_per_round": {"type": "integer", "description": "start: parallel workers per round."},
            "plateau_rounds": {"type": "integer", "description": "start: unchanged rounds that count as a plateau."},
            "hint": {"type": "string", "description": "start: optional user guidance to keep with the campaign."},
            "round_num": {"type": "integer", "description": "round: 1-based round number."},
            "summary": {"type": "string", "description": "round: the round summary (the lead's memory of this round)."},
            "frontier_before": {"type": "string", "description": "round: frontier at the start of the round (pass both frontiers or neither)."},
            "frontier_after": {"type": "string", "description": "round: frontier at the end of the round; equal to frontier_before means the round stalled."},
        },
        "required": ["action", "project_id"],
    },
}

TOOLS: dict[str, tuple[dict[str, Any], Handler]] = {name: (schema, handler) for name, schema, handler in pf_tools.TOOL_SPECS}
TOOLS["proof_setup"] = (_SETUP_SCHEMA, _handle_setup)
TOOLS["proof_campaign"] = (_CAMPAIGN_SCHEMA, _handle_campaign)
for _name, _wrapper in (
    ("proof_write_manuscript", _write_manuscript),
    ("proof_review_manuscript", _review_manuscript),
    ("proof_record_attempt", _record_attempt),
    ("proof_submit_lemma", _submit_lemma),
    ("proof_propose_challenge", _propose_challenge),
    ("proof_verify", _verify),
):
    TOOLS[_name] = (TOOLS[_name][0], _wrapper)

# Schema and description fixes for what the port changed (the handlers already read worker_id / model).
TOOLS["proof_record_attempt"][0]["parameters"]["properties"].update(
    worker_id={"type": "string", "description": "Who tried this: your agent id or assignment label."},
    model={"type": "string", "description": "Model that made the attempt (provider/model)."},
)
TOOLS["proof_review_manuscript"][0]["parameters"]["required"].append("referee_model")
TOOLS["proof_review_manuscript"][0]["parameters"]["properties"]["referee_model"]["description"] = "Model identifier of the referee."
TOOLS["proof_propose_challenge"][0]["description"] = (
    "Record a type-checked candidate Challenge.lean as a draft, without locking it. Then show the user the "
    "statement, its plain-English reading and the checks you ran, and ask for approval before calling "
    "proof_create_project."
)
TOOLS["proof_submit_lemma"][0]["description"] = (
    "Write a completed Lean proof under src/, run `lake build`, then audit the built declaration of that name: "
    "axioms (any `sorryAx` or non-standard axiom rejects) and a kernel replay of this workspace's modules. "
    "`accepted` promotes the lemma to `proved`; it does not compare the statement with the registered one. A "
    "rejected resubmission of a proved lemma leaves the proved file in place."
)
TOOLS["proof_submit_disproof"][0]["description"] = (
    "Submit a formal Lean 4 counterexample / disproof of the frozen Challenge.lean root theorem. "
    "Writes src/Lemmas/Disproof.lean (which may `import Challenge` for definitions), runs `lake build`, replays "
    "the module in the kernel, checks that `<disproof_theorem> <target_theorem> : False` type-checks against "
    "Challenge.lean's own theorem, and allows ONLY standard axioms (zero sorryAx, zero native_decide). "
    "On acceptance, marks the project formally `disproved` and completes the campaign."
)
TOOLS["proof_verify"][0]["description"] = (
    "Run or poll the final `lake comparator` verification gate inside `bwrap` (nanoda + Lean kernel, or "
    "`--paranoid` for all bundled checkers). Before launching it checks the Challenge.lean, lakefile.toml, "
    "lean-toolchain and lake-manifest.json hashes and writes the comparator config from the ledger. The verdict "
    "is `verification.status` with `verification.exit_code` (accepted = comparator exit 0, rejected = exit 1, "
    "error = it could not run)."
)

# Hermes UI wording in upstream descriptions and error messages -> what an omp agent can actually do.
_REWRITES = (
    ("Open Proofs -> Setup Mathlib (or configure mathlib_template_dir).", "Call proof_setup (or set PROOF_FINDER_MATHLIB_TEMPLATE to a prebuilt Mathlib project)."),
    ("Open Proofs -> Setup Mathlib.", "Call proof_setup."),
    ("Run Setup Mathlib in Proofs.", "Call proof_setup."),
    (
        "Set plugins.entries.proof-finder.settings.mathlib_template_dir or run the Lean Mathlib setup first.",
        "Call proof_setup, or set PROOF_FINDER_MATHLIB_TEMPLATE to a prebuilt Mathlib project.",
    ),
    (" Use this instead of execute_code or terminal python for all autonomous experiments.", " Use this instead of running python through bash or eval."),
    (" Approving a manuscript automatically advances a research-phase campaign into Phase B (bulk Lean formalization).", ""),
)


def _rewrite(text: str) -> str:
    for old, new in _REWRITES:
        text = text.replace(old, new)
    return text


# --- argument validation -------------------------------------------------------------------------------------

_JSON_TYPES: dict[str, tuple[type, ...]] = {
    "string": (str,), "integer": (int,), "number": (int, float), "boolean": (bool,), "array": (list,), "object": (dict,),
}


def _check_args(value: Any, schema: dict[str, Any], path: str, missing: list[str]) -> Optional[str]:
    """First type/enum violation in `value` as a message; missing required names are collected in `missing`."""
    kind = schema.get("type")
    if kind in _JSON_TYPES and (not isinstance(value, _JSON_TYPES[kind]) or (kind != "boolean" and isinstance(value, bool))):
        return f"Argument {path or 'arguments'} must be of type {kind} (got {type(value).__name__})."
    if "enum" in schema and value not in schema["enum"]:
        return f"Argument {path} must be one of {', '.join(map(str, schema['enum']))} (got {value!r})."
    if kind == "object":
        prefix = f"{path}." if path else ""
        missing.extend(prefix + name for name in schema.get("required", []) if value.get(name) is None)
        for name, sub in schema.get("properties", {}).items():
            if value.get(name) is not None:  # an explicit null counts as "not given"
                problem = _check_args(value[name], sub, prefix + name, missing)
                if problem:
                    return problem
    elif kind == "array" and "items" in schema:
        for i, item in enumerate(value):
            problem = _check_args(item, schema["items"], f"{path}[{i}]", missing)
            if problem:
                return problem
    return None


# --- per-project locking -------------------------------------------------------------------------------------


class _RWLock:
    """Reader/writer lock with writer preference: readers queue behind a waiting writer."""

    def __init__(self) -> None:
        self._cond = threading.Condition()
        self._readers = 0
        self._writing = False
        self._writers_waiting = 0

    @contextmanager
    def shared(self) -> Iterator[None]:
        with self._cond:
            self._cond.wait_for(lambda: not self._writing and not self._writers_waiting)
            self._readers += 1
        try:
            yield
        finally:
            with self._cond:
                self._readers -= 1
                self._cond.notify_all()

    @contextmanager
    def exclusive(self) -> Iterator[None]:
        with self._cond:
            self._writers_waiting += 1
            try:
                self._cond.wait_for(lambda: not self._writing and not self._readers)
            finally:
                self._writers_waiting -= 1
            self._writing = True
        try:
            yield
        finally:
            with self._cond:
                self._writing = False
                self._cond.notify_all()


# ponytail: lock tables grow by one entry per project / checked file and are never pruned; fine for a session.
_LOCKS_GUARD = threading.Lock()
_PROJECT_LOCKS: dict[str, _RWLock] = {}
_FILE_LOCKS: dict[tuple[str, str], threading.Lock] = {}

# Checks share a project (one LSP document at a time per file); these write files, build, or reset the LSP.
_CHECK_TOOLS = {"lean_check", "lean_goal", "proof_propose_challenge"}
_WRITE_TOOLS = {
    "proof_submit_lemma", "proof_submit_disproof", "proof_compile_blueprint", "proof_decompose", "proof_create_project",
}


@contextmanager
def _tool_lock(name: str, args: dict[str, Any]) -> Iterator[None]:
    """All subagents of one omp session share this process: make write+build+audit atomic per project and keep
    two checks of the same LSP document from interleaving. Other omp sessions are not coordinated."""
    project = "" if name == "proof_propose_challenge" else str(args.get("project_id") or "").strip()
    write = name in _WRITE_TOOLS or (name == "lean_check" and args.get("save")) or (
        name == "proof_verify" and args.get("verification_id") is None
    )
    if not write and name not in _CHECK_TOOLS:
        yield
        return
    with _LOCKS_GUARD:
        lock = _PROJECT_LOCKS.setdefault(project or "_scratch", _RWLock())
    if write:
        with lock.exclusive():
            yield
        return
    rel = "" if name == "proof_propose_challenge" else str(args.get("rel_path") or "").replace("\\", "/").strip().lstrip("/")
    rel = rel or ("src/Main.lean" if project else "src/Scratch.lean")
    with _LOCKS_GUARD:
        file_lock = _FILE_LOCKS.setdefault((project, rel), threading.Lock())
    with lock.shared(), file_lock:
        yield


# --- JSON-RPC ------------------------------------------------------------------------------------------------

_SEND_LOCK = threading.Lock()


def _send(msg: Any) -> None:
    line = json.dumps(msg, ensure_ascii=False)
    with _SEND_LOCK:
        _PROTO.write(line + "\n")
        _PROTO.flush()


def _call_tool(name: str, args: dict[str, Any]) -> dict[str, Any]:
    entry = TOOLS.get(name)
    if entry is None:
        return {"content": [{"type": "text", "text": f"Unknown tool {name!r}."}], "isError": True}
    schema, handler = entry
    missing: list[str] = []
    problem = _check_args(args, schema["parameters"], "", missing)
    if missing:
        problem = f"Missing required argument(s): {', '.join(missing)}"
    if problem:
        text = _err(problem)
    else:
        try:
            with _tool_lock(name, args):
                text = _rewrite(handler(args))
        except (KeyError, ValueError, RuntimeError) as exc:  # the ledger's own refusals, raised through a wrapper
            text = _err(str(exc.args[0]) if exc.args else type(exc).__name__)
        except Exception as exc:  # upstream handlers catch their own errors; this guards argument-shape bugs
            text = _err(f"{type(exc).__name__}: {exc}")
    try:
        data = json.loads(text)
    except (ValueError, TypeError):
        data = None
    is_error = isinstance(data, dict) and "error" in data
    if is_error and isinstance(data["error"], str) and data["error"][:1] in ("'", '"'):
        # Upstream reports a KeyError as str(exc), which is the repr of its message: unquote it.
        try:
            data["error"] = str(ast.literal_eval(data["error"]))
            text = json.dumps(data, ensure_ascii=False)
        except (ValueError, SyntaxError):
            pass
    return {"content": [{"type": "text", "text": text}], "isError": is_error}


def _result(mid: Any, result: dict[str, Any]) -> dict[str, Any]:
    return {"jsonrpc": "2.0", "id": mid, "result": result}


def _error(mid: Any, code: int, message: str) -> dict[str, Any]:
    return {"jsonrpc": "2.0", "id": mid, "error": {"code": code, "message": message}}


def _handle(msg: dict[str, Any]) -> dict[str, Any]:
    mid, method, params = msg.get("id"), msg.get("method"), msg.get("params")
    if params is None:
        params = {}
    if not isinstance(params, dict):
        return _error(mid, -32602, "params must be an object")
    if method == "initialize":
        requested = params.get("protocolVersion")
        return _result(
            mid,
            {
                "protocolVersion": requested if requested in SUPPORTED_PROTOCOLS else SUPPORTED_PROTOCOLS[-1],
                "capabilities": {"tools": {"listChanged": False}},
                "serverInfo": {"name": "proof-finder", "version": VERSION},
                "instructions": INSTRUCTIONS,
            },
        )
    if method == "ping":
        return _result(mid, {})
    if method == "tools/list":
        tools = [
            {"name": name, "description": _rewrite(schema["description"]), "inputSchema": schema["parameters"]}
            for name, (schema, _) in TOOLS.items()
        ]
        return _result(mid, {"tools": tools})
    if method == "tools/call":
        args = params.get("arguments")
        if args is None:
            args = {}
        if not isinstance(args, dict):
            return _error(mid, -32602, "arguments must be an object")
        return _result(mid, _call_tool(str(params.get("name") or ""), args))
    return _error(mid, -32601, f"Method not found: {method}")


def _reply_one(msg: Any) -> Optional[dict[str, Any]]:
    if not isinstance(msg, dict):
        return _error(None, -32600, "Invalid Request")
    if "method" not in msg or "id" not in msg:
        return None  # notifications (initialized, cancelled) need no reply; cancellation cannot stop a Lean call
    try:
        return _handle(msg)
    except Exception as exc:
        return _error(msg["id"], -32603, f"Internal error: {type(exc).__name__}: {exc}")


def _reply(msg: Any) -> Any:
    """The reply to one JSON-RPC message (request, notification or batch array), or None when none is due."""
    if not isinstance(msg, list):
        return _reply_one(msg)
    if not msg:
        return _error(None, -32600, "Invalid Request")
    return [reply for reply in map(_reply_one, msg) if reply is not None] or None


def _respond(msg: Any) -> None:
    reply = _reply(msg)
    if reply is not None:
        _send(reply)


def main() -> None:
    pool = ThreadPoolExecutor(max_workers=16, thread_name_prefix="pf-call")
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        try:
            msg = json.loads(line)
        except ValueError:
            _send(_error(None, -32700, "Parse error"))
            continue
        if any(isinstance(m, dict) and m.get("method") == "tools/call" for m in (msg if isinstance(msg, list) else [msg])):
            pool.submit(_respond, msg)
        else:
            _respond(msg)
    # Client closed stdin: stop warm LSPs (upstream atexit hooks) without waiting on in-flight lake builds.
    atexit._run_exitfuncs()
    os._exit(0)


if __name__ == "__main__":
    main()
