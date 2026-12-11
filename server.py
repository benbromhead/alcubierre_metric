#!/usr/bin/env python3
"""MCP stdio server exposing the proof-finder Lean 4 tools to omp (or any MCP client).

Stdlib only. One long-lived process per client session keeps the warm Lean LSP pool alive across
calls; parallel tool calls run on a thread pool (upstream serializes `lake build` per workspace).

Settings come from upstream's env overrides: PROOF_FINDER_WORKSPACES_ROOT, PROOF_FINDER_MATHLIB_TEMPLATE,
PROOF_FINDER_LEAN_TOOLCHAIN, PROOF_FINDER_RUNNER_MODE, PROOF_FINDER_WSL_DISTRO, PROOF_FINDER_DB_PATH.
"""

from __future__ import annotations

import atexit
import json
import os
import sys
import threading
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from typing import Any

# Upstream's default ledger location needs the Hermes plugin_storage module; give it a host path instead.
os.environ.setdefault("PROOF_FINDER_DB_PATH", str(Path.home() / ".omp" / "plugin-data" / "proof-finder" / "data.db"))

# fd 1 carries JSON-RPC only: keep a private handle, then point fd 1 (prints, inheriting children) at stderr.
_PROTO = os.fdopen(os.dup(1), "w", encoding="utf-8", newline="\n")
os.dup2(2, 1)
sys.stdout = sys.stderr
sys.stdin.reconfigure(encoding="utf-8")

from proof_finder import pf_tools, runner  # noqa: E402  (after fd redirection on purpose)

VERSION = "0.1.0"
SUPPORTED_PROTOCOLS = ("2024-11-05", "2025-03-26", "2025-06-18", "2025-11-25")
INSTRUCTIONS = (
    "Lean 4 theorem proving, counterexample disproof, and lake comparator verification (NousResearch proof-finder). "
    "Read skill://proof-finder before using these tools. If proof_status/lean_check report the Mathlib base "
    "workspace missing, ask the user before calling proof_setup (it downloads the Mathlib cache, several GB)."
)


def _handle_setup(args: dict[str, Any], **_: Any) -> str:
    """Desktop 'Setup Mathlib' button equivalent: bootstrap <workspaces_root>/_base in the background."""
    r = runner.LeanRunner(runner.load_runner_config())
    seed = str(args.get("seed_from") or "").strip() or None
    started = False
    if not args.get("status_only") and (seed or not r.detect_mathlib_template()):
        started = bool(r.start_base_setup(seed_from=seed, lean_toolchain=r.config.lean_toolchain)["started"])
    return json.dumps(
        {"started": started, "setup": runner.get_setup_state(), "environment": r.probe_environment()},
        ensure_ascii=False,
    )


_SETUP_SCHEMA = {
    "name": "proof_setup",
    "description": (
        "Initialize or inspect the shared Lean 4 + Mathlib base workspace (<workspaces_root>/_base) that every "
        "project hardlinks from. Starts a background `lake update && lake exe cache get` (or hardlinks from "
        "seed_from) when no template exists; call again with status_only=true to poll. Returns the setup state "
        "and a runner environment probe (lean, lake, rg, bwrap, comparator availability)."
    ),
    "parameters": {
        "type": "object",
        "properties": {
            "status_only": {"type": "boolean", "description": "Only report setup state and environment; never start setup."},
            "seed_from": {
                "type": "string",
                "description": "Optional path to an existing prebuilt Lean/Mathlib project to hardlink packages from instead of downloading.",
            },
        },
    },
}

TOOLS: dict[str, tuple[dict[str, Any], Any]] = {name: (schema, handler) for name, schema, handler in pf_tools.TOOL_SPECS}
TOOLS["proof_setup"] = (_SETUP_SCHEMA, _handle_setup)

_SEND_LOCK = threading.Lock()


def _send(msg: dict[str, Any]) -> None:
    line = json.dumps(msg, ensure_ascii=False)
    with _SEND_LOCK:
        _PROTO.write(line + "\n")
        _PROTO.flush()


def _call_tool(name: str, args: dict[str, Any]) -> dict[str, Any]:
    entry = TOOLS.get(name)
    if entry is None:
        return {"content": [{"type": "text", "text": f"Unknown tool {name!r}."}], "isError": True}
    try:
        text = entry[1](args)
    except Exception as exc:  # upstream handlers catch their own errors; this guards argument-shape bugs
        text = json.dumps({"error": f"{type(exc).__name__}: {exc}"})
    try:
        is_error = "error" in json.loads(text)
    except (ValueError, TypeError):
        is_error = False
    return {"content": [{"type": "text", "text": text}], "isError": is_error}


def _result(mid: Any, result: dict[str, Any]) -> dict[str, Any]:
    return {"jsonrpc": "2.0", "id": mid, "result": result}


def _handle(msg: dict[str, Any]) -> dict[str, Any]:
    mid, method, params = msg.get("id"), msg.get("method"), msg.get("params") or {}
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
            {"name": name, "description": schema["description"], "inputSchema": schema["parameters"]}
            for name, (schema, _) in TOOLS.items()
        ]
        return _result(mid, {"tools": tools})
    if method == "tools/call":
        args = params.get("arguments") or {}
        if not isinstance(args, dict):
            return {"jsonrpc": "2.0", "id": mid, "error": {"code": -32602, "message": "arguments must be an object"}}
        return _result(mid, _call_tool(str(params.get("name") or ""), args))
    return {"jsonrpc": "2.0", "id": mid, "error": {"code": -32601, "message": f"Method not found: {method}"}}


def main() -> None:
    pool = ThreadPoolExecutor(max_workers=16, thread_name_prefix="pf-call")
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        try:
            msg = json.loads(line)
        except ValueError:
            _send({"jsonrpc": "2.0", "id": None, "error": {"code": -32700, "message": "Parse error"}})
            continue
        if not isinstance(msg, dict) or "method" not in msg or "id" not in msg:
            continue  # notifications (initialized, cancelled) need no reply; cancellation cannot stop a Lean call
        if msg["method"] == "tools/call":
            pool.submit(lambda m=msg: _send(_handle(m)))
        else:
            _send(_handle(msg))
    # Client closed stdin: stop warm LSPs (upstream atexit hooks) without waiting on in-flight lake builds.
    atexit._run_exitfuncs()
    os._exit(0)


if __name__ == "__main__":
    main()
