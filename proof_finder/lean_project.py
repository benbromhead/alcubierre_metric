"""Lean 4 workspace initialization, axiom-audited lemma submission, and async lake comparator gate."""

from __future__ import annotations

import json
import logging
import os
import re
import secrets
import threading
import time
from pathlib import Path
from typing import Any, Optional

from .events import emit_event
from .lean_lsp import get_lsp_pool
from .runner import LeanRunner, load_runner_config
from . import store

logger = logging.getLogger(__name__)

# omp-port: Lean identifiers: unicode letters, subscripts, primes, `!`/`?`, dotted and «quoted» components.
_LEAN_IDENT_PART = r"(?:«[^»\n]+»|[^\W\d][\w'!?]*)"
_LEAN_IDENT = rf"{_LEAN_IDENT_PART}(?:\.{_LEAN_IDENT_PART})*"
_SAFE_LEAN_IDENT_RE = re.compile(rf"^{_LEAN_IDENT}$")
_KERNEL_PATTERNS = [
    ("nanoda", re.compile(r"nanoda kernel accepts", re.IGNORECASE)),
    ("lean-default", re.compile(r"Lean default kernel accepts", re.IGNORECASE)),
    ("leanchecker-paranoid", re.compile(r"leanchecker-paranoid.*accepts|paranoid kernel accepts", re.IGNORECASE)),
    ("lean4lean", re.compile(r"lean4lean.*accepts", re.IGNORECASE)),
    ("con-leche", re.compile(r"con-leche.*accepts", re.IGNORECASE)),
    ("con-ron", re.compile(r"con-ron.*accepts", re.IGNORECASE)),
]


_WORKSPACE_LOCKS_GUARD = threading.Lock()
_WORKSPACE_LOCKS: dict[str, threading.RLock] = {}


def _workspace_build_lock(ws: str) -> threading.RLock:
    key = ws.rstrip("/")
    with _WORKSPACE_LOCKS_GUARD:
        lk = _WORKSPACE_LOCKS.get(key)
        if lk is None:
            lk = threading.RLock()
            _WORKSPACE_LOCKS[key] = lk
        return lk


def _run_locked_lake_build(
    r: LeanRunner,
    ws: str,
    modules: list[str],
    *,
    timeout: int = 240,
) -> tuple[int, str, str]:
    """Run ``lake build`` under both an in-process RLock and cross-process ``flock`` on ``.lake/.pf-build.lock``.

    Prevents 10 parallel worker processes from colliding on Lake's ``.olean`` / lock files while
    keeping read-only ``lean_check`` LSP checks and ``math_python`` runs fully parallel.
    """
    script = (
        'export PATH="$(lean --print-prefix 2>/dev/null)/bin:$PATH"\n'
        'mkdir -p .lake\n'
        'if command -v flock >/dev/null 2>&1; then\n'
        '  flock -w 300 .lake/.pf-build.lock lake build "$@"\n'
        'else\n'
        '  lake build "$@"\n'
        'fi\n'
    )
    with _workspace_build_lock(ws):
        return r.run_bash(script, args=modules, cwd=ws, timeout=timeout)


def _extract_qualified_theorems(challenge_code: str) -> dict[str, str]:
    """Scan Challenge.lean tracking Lean ``namespace`` / ``end`` blocks so namespaced theorems resolve cleanly."""
    found: dict[str, str] = {}
    ns_stack: list[list[str]] = []
    # Strip block comments /- ... -/ and line comments -- ... before scanning namespaces/decls.
    cleaned = re.sub(r"/-[\s\S]*?-/", "", challenge_code)
    cleaned = re.sub(r"--[^\n]*", "", cleaned)

    # omp-port: full Lean identifiers, indented declarations, stacked attributes, `nonrec`/`unsafe`/`partial`,
    # and a `foo.{u}` universe binder that stays in the statement but not in the name.
    token_re = re.compile(
        r"^[ \t]*(?:"
        rf"namespace\s+({_LEAN_IDENT})\s*$"
        rf"|end(?:\s+({_LEAN_IDENT}))?\s*$"
        r"|(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|nonrec|noncomputable|unsafe|partial)\s+)*(?:theorem|lemma)\s+"
        rf"({_LEAN_IDENT}(?:\.\{{[^}}\n]*\}})?)(?![\w'!?«])(.*?)(?::=|\bwhere\b|$)"
        r")",
        re.MULTILINE | re.DOTALL,
    )
    for m in token_re.finditer(cleaned):
        ns_open, ns_end, decl_name, decl_rest = m.groups()
        if ns_open:
            ns_stack.append(ns_open.split("."))
        elif m.group(0).lstrip().startswith("end"):
            if ns_stack:
                if ns_end:
                    parts = ns_end.split(".")
                    if ns_stack[-1] == parts:
                        ns_stack.pop()
                    elif len(ns_stack[-1]) > len(parts) and ns_stack[-1][-len(parts) :] == parts:
                        ns_stack[-1] = ns_stack[-1][: -len(parts)]
                else:
                    # Plain `end` closes a `section` or `noncomputable section`, not a named namespace unless matched.
                    pass
        elif decl_name:
            decl_name, dot, universes = decl_name.partition(".{")
            prefix = ".".join(p for frame in ns_stack for p in frame)
            fq = f"{prefix}.{decl_name}" if prefix and not decl_name.startswith("_root_.") else decl_name.removeprefix("_root_.")
            sig = re.sub(r"\s+", " ", f"theorem {fq}{dot}{universes}{decl_rest or ''}").strip()
            if fq in found:
                # omp-port: a dropped duplicate would be a target the comparator is never asked about.
                raise ValueError(f"Challenge.lean declares theorem {fq!r} more than once.")
            found[fq] = sig
    return found


def parse_theorems_from_challenge(challenge_code: str, theorem_names: Optional[list[str]] = None) -> list[dict[str, str]]:
    """Extract fully-qualified theorem names and signatures from Challenge.lean text."""
    found = _extract_qualified_theorems(challenge_code)

    names = [n.strip() for n in (theorem_names or list(found.keys())) if n and n.strip()]
    if not names:
        raise ValueError("No theorem declarations found in Challenge.lean; pass theorem_names explicitly.")
    for n in names:
        if not _SAFE_LEAN_IDENT_RE.fullmatch(n):
            raise ValueError(f"Invalid Lean theorem name: {n!r}")

    out: list[dict[str, str]] = []
    for n in names:
        out.append(
            {
                "name": n,
                "module_path": "src/Main.lean",
                "statement": found.get(n, f"theorem {n}"),
            }
        )
    return out


def _validate_src_rel_path(rel_path: str) -> str:
    norm = (rel_path or "src/Main.lean").replace("\\", "/").strip().lstrip("/")
    parts = [p for p in norm.split("/") if p]
    if len(parts) < 2 or parts[0] != "src" or not parts[-1].endswith(".lean"):
        raise ValueError(f"Writable Lean files must live under src/*.lean (got {rel_path!r}).")
    if any(p in (".", "..") for p in parts):
        raise ValueError(f"Path traversal not allowed: {rel_path!r}")
    return "/".join(parts)


def _src_rel_to_module(rel_path: str) -> str:
    clean = _validate_src_rel_path(rel_path)
    without_src = clean[len("src/") :]
    return without_src[:-len(".lean")].replace("/", ".")


def _lake_package_name(project_slug: str) -> str:
    safe_name = re.sub(r"[^A-Za-z0-9_]", "_", project_slug).strip("_") or "ProofProject"
    if safe_name[0].isdigit():
        safe_name = f"P_{safe_name}"
    return safe_name


def _build_lakefile(project_slug: str, mathlib_rev: str) -> str:
    safe_name = _lake_package_name(project_slug)
    return f'''name = "{safe_name}"
srcDir = "src"
defaultTargets = ["Lemmas", "Main"]

[leanOptions]
autoImplicit = false
relaxedAutoImplicit = false

[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4"
rev = "{mathlib_rev}"

[[lean_lib]]
name = "Lemmas"
globs = ["Lemmas.+"]

[[lean_lib]]
name = "Main"
roots = ["Statements", "Main"]

[[lean_lib]]
name = "Challenge"
srcDir = ".."
'''


def init_project(
    *,
    project_id: str,
    title: str,
    challenge_code: str,
    theorem_names: Optional[list[str]] = None,
    description: str = "",
    initial_solution: Optional[str] = None,
    runner: Optional[LeanRunner] = None,
    db_path: Optional[Path] = None,
) -> dict[str, Any]:
    """Create a Lean 4 + Mathlib workspace, lock Challenge.lean's SHA-256, and register in SQLite."""
    pid = store.validate_slug(project_id)
    if not (challenge_code or "").strip():
        raise ValueError("challenge_code must be non-empty Lean code.")
    root_lemmas = parse_theorems_from_challenge(challenge_code, theorem_names)
    resolved_names = [item["name"] for item in root_lemmas]
    # omp-port: everything that can refuse does so before the first file is written.
    lemma_ids: dict[str, str] = {}
    for name in resolved_names:
        lemma_id = store.make_lemma_id(pid, name)
        store.check_lemma_id_owner(lemma_id, lemma_ids.setdefault(lemma_id, name), name)

    r = runner or LeanRunner(load_runner_config())
    ws_root = r.expand_path(r.config.workspaces_root).rstrip("/")
    workspace = f"{ws_root}/{pid}"
    # omp-port: a second create used to overwrite the live project's files before the ledger refused it.
    if store.get_project(pid, db_path=db_path):
        raise ValueError(f"Project {pid!r} already exists.")
    if r.path_exists(workspace):
        raise ValueError(
            f"Workspace directory {workspace} already exists (another install's project, or a create that failed "
            "half-way); choose another project id or remove that directory."
        )
    template = r.detect_mathlib_template()
    if not template:
        raise RuntimeError(
            "No prebuilt Lean/Mathlib template found. Set plugins.entries.proof-finder.settings.mathlib_template_dir "
            "or run the Lean Mathlib setup first."
        )

    # Read template's mathlib rev and copy filtered manifest + hardlinked packages (0 extra disk!)
    scaffold_script = r"""
set -euo pipefail
tpl="$1"
ws="$2"
proj_name="$3"
mkdir -p "$ws/src/Lemmas" "$ws/.lake/packages" "$ws/logs"
cp "$tpl/lean-toolchain" "$ws/lean-toolchain"
python3 - "$tpl/lake-manifest.json" "$ws/lake-manifest.json" "$proj_name" << 'PY'
import json, sys
src_m = json.load(open(sys.argv[1], encoding="utf-8"))
keep = []
mathlib_rev = ""
for pkg in src_m.get("packages", []):
    name = pkg.get("name", "")
    if name not in {"mathlib", "batteries", "aesop", "Qq", "proofwidgets", "importGraph", "Cli", "LeanSearchClient", "plausible"}:
        continue
    keep.append(pkg)
    if name == "mathlib":
        mathlib_rev = pkg.get("rev", "")
src_m["packages"] = keep
src_m["name"] = sys.argv[3]
json.dump(src_m, open(sys.argv[2], "w", encoding="utf-8"), indent=2)
print(mathlib_rev)
PY
for pkg_dir in "$tpl"/.lake/packages/*; do
  [ -d "$pkg_dir" ] || continue
  base="$(basename "$pkg_dir")"
  case "$base" in
    mathlib|batteries|aesop|Qq|proofwidgets|importGraph|Cli|LeanSearchClient|plausible) ;;
    *) continue ;;
  esac
  if [ ! -e "$ws/.lake/packages/$base" ]; then
    cp -al "$pkg_dir" "$ws/.lake/packages/$base"
  fi
done
"""
    pkg_name = _lake_package_name(pid)
    rc, out, err = r.run_bash(scaffold_script, args=[template, workspace, pkg_name], timeout=120)
    if rc != 0:
        raise RuntimeError(f"Failed to scaffold Lean workspace: {err.strip() or out.strip()}")
    mathlib_rev = (out.strip().splitlines() or [""])[-1].strip()
    if not mathlib_rev:
        raise RuntimeError("Could not determine mathlib revision from template lake-manifest.json.")

    lakefile_toml = _build_lakefile(pid, mathlib_rev)
    solution_code = initial_solution if initial_solution is not None else challenge_code
    comparator_cfg = _comparator_config(resolved_names)

    r.write_text(f"{workspace}/lakefile.toml", lakefile_toml)
    r.write_text(f"{workspace}/Challenge.lean", challenge_code.rstrip() + "\n")
    r.write_text(f"{workspace}/src/Statements.lean", "import Mathlib\n")
    r.write_text(f"{workspace}/src/Lemmas/Init.lean", "-- Shared helper lemmas live under src/Lemmas/.\n")
    r.write_text(f"{workspace}/src/Main.lean", solution_code.rstrip() + "\n")
    r.write_text(f"{workspace}/comparator.json", comparator_cfg)
    # omp-port: hashes of the build files go next to the ledger, for start_comparator to check.
    check_build_integrity({"id": pid, "workspace_path": workspace}, runner=r, db_path=db_path, record=True)

    challenge_sha = r.file_sha256(f"{workspace}/Challenge.lean")
    for item in root_lemmas:
        item["code"] = solution_code.rstrip() + "\n"

    detail = store.create_project(
        project_id=pid,
        title=title,
        description=description,
        workspace_path=workspace,
        runner_mode=r.mode,
        wsl_distro=r.config.wsl_distro if r.mode == "wsl" else "",
        challenge_sha256=challenge_sha,
        theorem_names=resolved_names,
        root_lemmas=root_lemmas,
        db_path=db_path,
    )
    emit_event("project.created", {"project_id": pid})
    return detail


def check_challenge_integrity(project: dict[str, Any], runner: Optional[LeanRunner] = None) -> dict[str, Any]:
    r = runner or LeanRunner(load_runner_config())
    challenge_path = f"{project['workspace_path'].rstrip('/')}/Challenge.lean"
    try:
        current_sha = r.file_sha256(challenge_path)
        return {
            "intact": current_sha == project["challenge_sha256"],
            "expected_sha256": project["challenge_sha256"],
            "current_sha256": current_sha,
        }
    except Exception as exc:
        return {
            "intact": False,
            "expected_sha256": project["challenge_sha256"],
            "current_sha256": "",
            "error": str(exc),
        }


_BUILD_FILES = ("lakefile.toml", "lean-toolchain", "lake-manifest.json")


def _comparator_config(theorem_names: list[str]) -> str:
    return json.dumps(
        {
            "challenge_module": "Challenge",
            "solution_module": "Main",
            "theorem_names": theorem_names,
            "permitted_axioms": sorted(store.STANDARD_AXIOMS),
            "enable_nanoda": True,
        },
        indent=2,
    ) + "\n"


def check_build_integrity(
    project: dict[str, Any],
    runner: Optional[LeanRunner] = None,
    db_path: Optional[Path] = None,
    *,
    record: bool = False,
) -> str:
    """omp-port: compare the workspace's build files with the SHA-256s recorded at project creation.

    The record lives next to the ledger DB, outside the workspace that worker-written Lean code runs in.
    Returns ``"ok"``, or ``"recorded now"`` for a project created before records existed; raises on a mismatch.
    """
    r = runner or LeanRunner(load_runner_config())
    ws = project["workspace_path"].rstrip("/")
    current = {name: r.file_sha256(f"{ws}/{name}") for name in _BUILD_FILES}
    ledger = db_path or os.environ.get("PROOF_FINDER_DB_PATH")
    if not ledger:
        raise RuntimeError("PROOF_FINDER_DB_PATH is not set; cannot locate the build-file integrity records.")
    sidecar = Path(ledger).parent / "integrity" / f"{project['id']}.json"
    if record or not sidecar.exists():
        sidecar.parent.mkdir(parents=True, exist_ok=True)
        sidecar.write_text(json.dumps(current, indent=2) + "\n", encoding="utf-8")
        return "recorded now"
    recorded = json.loads(sidecar.read_text(encoding="utf-8"))
    changed = [name for name in _BUILD_FILES if recorded.get(name) != current[name]]
    if changed:
        raise ValueError(
            f"{', '.join(changed)} changed since project creation: refusing to run the comparator on a modified "
            f"build configuration. Restore the original file(s) in {ws} (hashes recorded in {sidecar})."
        )
    return "ok"


# omp-port: the declaration audit. A constant script, so nothing a worker writes can change what it checks:
# it maps the built .olean files with `importModules` (no `initialize` code runs, no user macro is in scope),
# replays every constant of this workspace's modules in the kernel on top of the trusted packages (the same
# `Kernel.Environment.replay` that `leanchecker` uses), and reports the named declaration's axioms as JSON.
_AUDIT_LEAN = r"""
import Lean
import Lean.Replay
open Lean

/-- `A.«b c».d'` as a `Name`; guillemets quote one component verbatim. -/
def parseName (s : String) : Name := Id.run do
  let mut n := Name.anonymous
  let mut cur := ""
  let mut quoted := false
  for c in s.toList do
    if c == '«' then quoted := true
    else if c == '»' then quoted := false
    else if c == '.' && !quoted then
      n := .str n cur
      cur := ""
    else cur := cur.push c
  return .str n cur

def coreCtx : Core.Context := { fileName := "<audit>", fileMap := default }

/-- Does `d t : False` hold? `Meta` only picks the universe levels; the verdict is the kernel's. -/
def bridge (env : Environment) (d t : ConstantInfo) : IO Bool := do
  let act : MetaM (Option Expr) := do
    let ld ← Meta.mkFreshLevelMVars d.levelParams.length
    let lt ← Meta.mkFreshLevelMVars t.levelParams.length
    let dTy := d.type.instantiateLevelParams d.levelParams ld
    let tTy := t.type.instantiateLevelParams t.levelParams lt
    unless ← Meta.isDefEq dTy (.forallE `h tTy (mkConst ``False) .default) do return none
    let ground (ls : List Level) : MetaM (List Level) :=
      ls.mapM fun l => do
        let l ← instantiateLevelMVars l
        return if l.hasMVar then Level.zero else l
    return some (mkApp (mkConst d.name (← ground ld)) (mkConst t.name (← ground lt)))
  let (e?, _) ← (act.run' : CoreM _).toIO coreCtx { env }
  let some e := e? | return false
  match Kernel.check env {} e with
  | .error _ => return false
  | .ok ty => return (Kernel.isDefEq env {} ty (mkConst ``False)).toOption.getD false

def main (args : List String) : IO UInt32 := do
  let nonce :: modStr :: declStr :: rest := args
    | IO.eprintln "usage: <nonce> <module> <decl> [<challenge-module> <target>]"; return 2
  let emit (fields : List (String × Json)) : IO UInt32 := do
    IO.println (Json.mkObj (("nonce", Json.str nonce) :: fields)).compress
    return 0
  initSearchPath (← findSysroot)
  let imports := (modStr :: rest.take 1).toArray.map fun m => ({ module := m.toName } : Import)
  let env ← importModules imports {}
  let some ci := env.find? (parseName declStr) | emit [("found", false)]
  -- A library theorem of the same name, reached through an import, is not this module's proof.
  let declHome := (env.getModuleIdxFor? ci.name).bind (env.header.moduleNames[·.toNat]?)
  unless declHome == some modStr.toName do return ← emit [("found", false)]
  -- Modules built in this workspace are untrusted; the toolchain and the packages are the base.
  let buildDir := ((← IO.currentDir) / ".lake" / "build").toString
  let mut isLocal : Array Bool := #[]
  let mut replayed : Array String := #[]
  let mut trusted : Array Import := #[]
  for m in env.header.moduleNames do
    let l := (← findOLean m).toString.startsWith buildDir
    isLocal := isLocal.push l
    if l then replayed := replayed.push m.toString else trusted := trusted.push { module := m }
  unless replayed.contains modStr do
    return ← emit [("found", true), ("replay_error", s!"module {modStr} was not loaded from {buildDir}")]
  let untrusted := env.constants.map₁.fold (init := ({} : Std.HashMap Name ConstantInfo)) fun acc n c =>
    if ((env.getModuleIdxFor? n).bind (isLocal[·.toNat]?)).getD true then acc.insert n c else acc
  let replayError ← try
      discard <| (← importModules trusted {}).toKernelEnv.replay untrusted
      pure none
    catch e => pure (some (toString e))
  let (axioms, _) ← (collectAxioms ci.name : CoreM _).toIO coreCtx { env }
  let kind := match ci with
    | .thmInfo _ => "theorem" | .defnInfo _ => "def" | .opaqueInfo _ => "opaque"
    | .axiomInfo _ => "axiom" | _ => "other"
  let mut fields : List (String × Json) :=
    [("found", true), ("kind", kind), ("unsafe", ci.isUnsafe || ci.isPartial),
     ("axioms", toJson (axioms.map toString)), ("replay_error", toJson replayError)]
  if let [challenge, target] := rest then
    let ok ← match env.find? (parseName target) with
      | some t =>
        let home := (env.getModuleIdxFor? t.name).bind (env.header.moduleNames[·.toNat]?)
        if home == some challenge.toName then bridge env ci t else pure false
      | none => pure false
    fields := fields ++ [("bridge", Json.bool ok)]
  emit fields
"""

# The script goes in on stdin and lives in a temp dir of the runner, outside the workspace.
_AUDIT_RUNNER = r"""
export PATH="$(lean --print-prefix 2>/dev/null)/bin:$PATH"
dir="$(mktemp -d)" || exit 125
trap 'rm -rf "$dir"' EXIT
cat > "$dir/Audit.lean"
lake env lean --run "$dir/Audit.lean" "$@"
"""


def _run_audit(
    r: LeanRunner,
    ws: str,
    module_name: str,
    decl_name: str,
    *,
    target: str = "",
    timeout: int,
) -> dict[str, Any]:
    """Audit a built declaration; ``problem`` is empty only when every check passed (anything else fails closed).

    With ``target`` (a ``Challenge`` theorem) it also requires ``<decl_name> <target> : False`` to type-check.
    """
    nonce = secrets.token_hex(16)
    args = [nonce, module_name, decl_name] + (["Challenge", target] if target else [])
    rc, out, err = r.run_bash(_AUDIT_RUNNER, args=args, cwd=ws, stdin_text=_AUDIT_LEAN, timeout=timeout)
    verdicts = []
    for line in out.splitlines():
        try:
            parsed = json.loads(line)
        except ValueError:
            continue
        # Only the line carrying this run's random nonce is the script's; nothing else on stdout counts.
        if isinstance(parsed, dict) and parsed.get("nonce") == nonce:
            verdicts.append(parsed)
    res: dict[str, Any] = {"stage": "axiom_audit", "problem": "", "axioms": [], "disallowed": []}
    if rc != 0 or len(verdicts) != 1:
        res["problem"] = f"Declaration audit did not complete (rc={rc}): {(err.strip() or out.strip())[-600:]}"
        return res
    verdict = verdicts[0]
    res["axioms"] = [str(a) for a in verdict.get("axioms") or []]
    res["disallowed"] = [a for a in res["axioms"] if a not in store.STANDARD_AXIOMS]
    if verdict.get("found") is not True:
        res["problem"] = (
            f"No declaration named {decl_name!r} in module {module_name}: it must be public and carry exactly "
            "that fully-qualified name."
        )
    elif verdict.get("replay_error") is not None:
        res["stage"] = "kernel_replay"
        res["problem"] = f"Kernel replay of this workspace's modules failed: {verdict['replay_error']}"
    elif verdict.get("unsafe") is not False or verdict.get("kind") not in ("theorem", "def", "opaque"):
        res["problem"] = f"{decl_name!r} is an unsafe/partial or non-proof declaration ({verdict.get('kind')})."
    elif res["disallowed"]:
        res["problem"] = f"Disallowed axioms: {res['disallowed']}"
    elif target and verdict.get("bridge") is not True:
        res["stage"] = "contradiction_bridge"
        res["problem"] = (
            f"`{decl_name} {target}` does not type-check as a proof of False: {decl_name!r} must have type "
            f"`¬ <statement of Challenge's {target}>`."
        )
    return res


def _default_sublemma_module_path(name: str) -> str:
    parts = [p for p in re.split(r"[^A-Za-z0-9]+", name.strip()) if p]
    stem = "".join(p[:1].upper() + p[1:] for p in parts) or "Helper"
    return f"src/Lemmas/{stem}.lean"


def assign_module_paths(project_id: str, items: list[dict[str, Any]], db_path: Optional[Path] = None) -> None:
    """omp-port: set each item's ``module_path``; refuse a lemma id or path that belongs to another lemma.

    Default paths drop case and separators (``foo_bar`` / ``fooBar``), so two names can map to one file and the
    second would silently share or overwrite the first. Root theorems always stay in their registered module.
    """
    lemmas = store.get_project_detail(project_id, attempts_limit=1, db_path=db_path)["lemmas"]
    registered = {lem["name"]: lem["module_path"] for lem in lemmas}
    roots = {lem["name"] for lem in lemmas if lem["is_root"]}
    ids = {lem["id"]: lem["name"] for lem in lemmas}
    owners: dict[str, set[str]] = {}
    for lem in lemmas:
        owners.setdefault(lem["module_path"], set()).add(lem["name"])
    for item in items:
        name = str(item.get("name") or "").strip()
        if not name:
            continue
        lemma_id = store.make_lemma_id(project_id, name)
        store.check_lemma_id_owner(lemma_id, ids.setdefault(lemma_id, name), name)
        asked = "" if name in roots else str(item.get("module_path") or "").strip()
        rel_path = _validate_src_rel_path(asked or registered.get(name) or _default_sublemma_module_path(name))
        taken = owners.setdefault(rel_path, set())
        if taken and name not in taken:
            raise ValueError(
                f"Module path {rel_path} already belongs to lemma {sorted(taken)[0]!r}; "
                f"give {name!r} its own module_path."
            )
        taken.add(name)
        item["module_path"] = rel_path


def refuse_proved_overwrite(project_id: str, rel_path: str, db_path: Optional[Path] = None) -> None:
    """omp-port: a proved/verified lemma's module changes only through an accepted ``submit_lemma``."""
    for lem in store.get_project_detail(project_id, attempts_limit=1, db_path=db_path)["lemmas"]:
        if lem["module_path"] == rel_path and lem["status"] in ("proved", "verified"):
            raise ValueError(
                f"{rel_path} holds the accepted proof of {lem['name']!r} ({lem['status']}); resubmit that lemma "
                "with proof_submit_lemma instead of overwriting its module."
            )


def _format_stub_source(name: str, statement: str, stub_imports: str = "import Mathlib") -> str:
    stmt = (statement or "").strip()
    if not stmt:
        stmt = f"theorem {name} : True"
    if not re.match(r"^(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable)\s+)*(?:theorem|lemma|def)\b", stmt):
        stmt = f"theorem {name} {stmt}" if stmt.startswith(("(", "{", "[", ":")) else f"theorem {name} : {stmt}"
    if ":=" not in stmt:
        stmt = f"{stmt} := by\n  sorry"
    return f"{stub_imports.strip()}\n\n{stmt}\n"


def prepare_decomposition_stubs(
    project: dict[str, Any],
    sublemmas: list[dict[str, Any]],
    *,
    runner: Optional[LeanRunner] = None,
) -> dict[str, Any]:
    """Ensure every sublemma file under ``src/`` exists and has a built ``.olean`` before skeleton checking.

    Fixes two real pitfalls:
      1. ``proof_decompose`` can check ``parent_code`` importing ``Lemmas.<Name>`` in one atomic call.
      2. Resets the workspace LSP after building new stub ``.olean``s so Lean never caches a stale
         ``lake setup-file`` import failure.
    """
    r = runner or LeanRunner(load_runner_config())
    ws = project["workspace_path"].rstrip("/")
    created_files: list[str] = []
    modules_to_build: list[str] = []

    for sub in sublemmas:
        name = str(sub.get("name") or "").strip()
        if not name:
            continue
        raw_path = str(sub.get("module_path") or "").strip() or _default_sublemma_module_path(name)
        rel_path = _validate_src_rel_path(raw_path)
        sub["module_path"] = rel_path
        full_path = f"{ws}/{rel_path}"
        rc_ex, _, _ = r.run_bash('test -f "$1"', args=[full_path], timeout=10)
        if rc_ex != 0:
            stub_code = str(sub.get("code") or "").strip()
            if not stub_code:
                stub_code = _format_stub_source(name, str(sub.get("statement") or ""))
            r.write_text(full_path, stub_code.rstrip() + "\n")
            created_files.append(rel_path)
            mod = _src_rel_to_module(rel_path)
            if mod not in modules_to_build:
                modules_to_build.append(mod)

    build_ok = True
    build_output = ""
    if modules_to_build:
        rc_b, out_b, err_b = _run_locked_lake_build(
            r,
            ws,
            modules_to_build,
            timeout=max(r.config.default_timeout_seconds, 180),
        )
        build_output = (out_b + "\n" + err_b).strip()
        build_ok = rc_b == 0
        # Always reset the workspace LSP so downstream modules see the newly created files/oleans.
        get_lsp_pool().reset_workspace(ws)

    return {
        "created_files": created_files,
        "built_modules": modules_to_build,
        "build_ok": build_ok,
        "build_output": build_output[-2000:],
    }


def compile_blueprint(
    *,
    project_id: str,
    modules: list[dict[str, Any]],
    main_code: Optional[str] = None,
    runner: Optional[LeanRunner] = None,
    db_path: Optional[Path] = None,
) -> dict[str, Any]:
    """Top-down bulk blueprint compiler for 10-100+ module proof trees.

    Writes every module stub (and optional ``src/Main.lean`` wiring), verifies the entire skeleton
    type-checks in a single locked ``lake build``, resets the warm LSP once, and atomically registers
    all nodes and dependency edges so parallel workers can prove every layer simultaneously.
    """
    if not isinstance(modules, list) or not modules:
        raise ValueError("modules must be a non-empty list of blueprint module descriptors.")
    if len(modules) > 120:
        raise ValueError("At most 120 modules may be compiled per blueprint call; batch larger trees in layers.")

    proj = store.get_project_detail(project_id, attempts_limit=5, db_path=db_path)
    r = runner or LeanRunner(load_runner_config())
    ws = proj["workspace_path"].rstrip("/")

    # omp-port: roots stay in src/Main.lean, distinct names never share a module, proved work is not overwritten.
    modules = [dict(m) for m in modules]
    assign_module_paths(project_id, modules, db_path=db_path)
    root_names = {lem["name"] for lem in proj["lemmas"] if lem["is_root"]}
    if main_code is not None and main_code.strip():
        refuse_proved_overwrite(project_id, "src/Main.lean", db_path=db_path)

    proved_paths = {
        lem["module_path"]
        for lem in (proj.get("lemmas") or [])
        if lem.get("status") in ("proved", "verified")
    }
    prepared: list[dict[str, Any]] = []
    written_files: list[str] = []
    modules_to_build: list[str] = []

    with _workspace_build_lock(ws):
        for raw_mod in modules:
            m = dict(raw_mod)
            name = str(m.get("name") or "").strip()
            if not name:
                raise ValueError("Every blueprint module entry requires a non-empty `name`.")
            raw_path = str(m.get("module_path") or "").strip() or _default_sublemma_module_path(name)
            rel_path = _validate_src_rel_path(raw_path)
            m["module_path"] = rel_path

            # Never overwrite an already-proved module; a root's module is written from main_code only.
            if rel_path not in proved_paths and name not in root_names:
                code_str = str(m.get("code") or "").strip()
                if not code_str:
                    imports = m.get("imports") or ["import Mathlib"]
                    if isinstance(imports, str):
                        imports = [ln.strip() for ln in imports.splitlines() if ln.strip()]
                    import_block = "\n".join(
                        ln if ln.startswith("import ") else f"import {ln}" for ln in imports
                    )
                    code_str = _format_stub_source(name, str(m.get("statement") or ""), stub_imports=import_block)
                m["code"] = code_str.rstrip() + "\n"
                r.write_text(f"{ws}/{rel_path}", m["code"])
                written_files.append(rel_path)
                mod_name = _src_rel_to_module(rel_path)
                if mod_name not in modules_to_build:
                    modules_to_build.append(mod_name)
            prepared.append(m)

        if main_code is not None and main_code.strip():
            r.write_text(f"{ws}/src/Main.lean", main_code.rstrip() + "\n")
            written_files.append("src/Main.lean")
            if "Main" not in modules_to_build:
                modules_to_build.append("Main")

        t0 = time.monotonic()
        rc_b, out_b, err_b = _run_locked_lake_build(
            r,
            ws,
            modules_to_build,
            timeout=max(r.config.default_timeout_seconds, 300),
        )
        elapsed_ms = int((time.monotonic() - t0) * 1000)
        build_output = (out_b + "\n" + err_b).strip()
        get_lsp_pool().reset_workspace(ws)

    if rc_b != 0:
        return {
            "compiled": False,
            "written_files": written_files,
            "built_modules": modules_to_build,
            "elapsed_ms": elapsed_ms,
            "build_output": build_output[-4000:],
            "error": "Blueprint skeleton failed `lake build`; fix module statements/imports and retry.",
        }

    reg = store.bulk_register_blueprint(
        project_id=project_id,
        modules=prepared,
        main_code=main_code.rstrip() + "\n" if main_code is not None and main_code.strip() else None,
        db_path=db_path,
    )
    emit_event("dag.updated", {"project_id": project_id, "blueprint_modules": reg["modules_registered"]})
    return {
        "compiled": True,
        "written_files": written_files,
        "built_modules": modules_to_build,
        "modules_registered": reg["modules_registered"],
        "edges_added": reg["edges_added"],
        "elapsed_ms": elapsed_ms,
        "build_output": build_output[-1200:],
    }


def submit_lemma(
    *,
    project_id: str,
    lemma_ref: str,
    code: str,
    module_path: Optional[str] = None,
    worker_id: str = "",
    runner: Optional[LeanRunner] = None,
    db_path: Optional[Path] = None,
) -> dict[str, Any]:
    """Write a lemma under src/, run ``lake build`` and the declaration audit, and promote only if clean."""
    proj = store.get_project(project_id, db_path=db_path)
    if not proj:
        raise KeyError(f"Project {project_id!r} not found.")
    lemma = store.resolve_lemma(project_id, lemma_ref, db_path=db_path)
    rel_path = _validate_src_rel_path(module_path or lemma["module_path"])
    module_name = _src_rel_to_module(rel_path)
    decl_name = lemma["name"]
    if not _SAFE_LEAN_IDENT_RE.fullmatch(decl_name):
        raise ValueError(f"Unsafe declaration name: {decl_name!r}")

    # omp-port: never write into another lemma's module, and keep what is already proved in this one.
    sharing = [
        lem
        for lem in store.get_project_detail(project_id, attempts_limit=1, db_path=db_path)["lemmas"]
        if lem["module_path"] == rel_path and lem["id"] != lemma["id"]
    ]
    if sharing and rel_path != lemma["module_path"]:
        raise ValueError(
            f"{rel_path} is the module of lemma {sharing[0]['name']!r}; submit {decl_name!r} to its own module "
            f"({lemma['module_path']})."
        )
    proved_here = [lem for lem in (lemma, *sharing) if lem["status"] in ("proved", "verified")]

    r = runner or LeanRunner(load_runner_config())
    ws = proj["workspace_path"].rstrip("/")
    full_path = f"{ws}/{rel_path}"
    build_timeout = max(r.config.default_timeout_seconds, 180)
    previous = r.read_text(full_path) if proved_here and r.path_exists(full_path) else None
    # Build the module under the workspace flock so parallel workers never collide on .lake/.
    t0 = time.monotonic()
    with _workspace_build_lock(ws):
        r.write_text(full_path, code.rstrip() + "\n")
        rc_build, out_build, err_build = _run_locked_lake_build(r, ws, [module_name], timeout=build_timeout)
    elapsed_ms = int((time.monotonic() - t0) * 1000)
    combined_build = (out_build + "\n" + err_build).strip()

    def rejected(stage: str, lesson: str, **detail: Any) -> dict[str, Any]:
        if previous is not None:
            # A rejected resubmission leaves the proved module, and the .olean its dependants import, as it was.
            r.write_text(full_path, previous)
            _run_locked_lake_build(r, ws, [module_name], timeout=build_timeout)
        store.record_attempt(
            project_id=project_id,
            lemma_ref=lemma["id"],
            strategy=f"submit_lemma ({stage.replace('_', ' ')} failed)",
            outcome="failed",
            lesson=lesson,
            worker_id=worker_id,
            sorry_count=1 if "sorryAx" in detail.get("disallowed_axioms", ()) else 0,
            error_count=1,
            duration_ms=elapsed_ms,
            code=code,
            db_path=db_path,
        )
        emit_event("lemma.updated", {"project_id": project_id, "lemma_id": lemma["id"]})
        return {
            "accepted": False,
            "stage": stage,
            "lemma_id": lemma["id"],
            "module": module_name,
            **detail,
            "elapsed_ms": elapsed_ms,
        }

    if rc_build != 0:
        return rejected("lake_build", combined_build[-600:], output=combined_build[-3000:])

    audit_timeout = max(r.config.default_timeout_seconds, 300)
    audit = _run_audit(r, ws, module_name, decl_name, timeout=audit_timeout)
    for lem in proved_here:
        # Several lemmas in one module (the roots in src/Main.lean): the ones already proved must stay proved.
        if lem["id"] != lemma["id"] and not audit["problem"]:
            other = _run_audit(r, ws, module_name, lem["name"], timeout=audit_timeout)
            if other["problem"]:
                still = f"{lem['name']!r}, already proved in this module, would no longer pass"
                audit = {**other, "problem": f"{still}: {other['problem']}"}
    axioms = audit["axioms"]
    if audit["problem"]:
        return rejected(
            audit["stage"],
            audit["problem"],
            axioms=axioms,
            disallowed_axioms=audit["disallowed"],
            output=audit["problem"][-2000:],
        )

    # Refresh warm LSP cache if a session exists for this workspace so sibling modules see new oleans.
    if rel_path != "src/Main.lean":
        get_lsp_pool().reset_workspace(ws)

    updated = store.mark_lemma_proved(
        project_id=project_id,
        lemma_ref=lemma["id"],
        code=code.rstrip() + "\n",
        axioms=axioms,
        worker_id=worker_id,
        db_path=db_path,
    )
    store.record_attempt(
        project_id=project_id,
        lemma_ref=lemma["id"],
        strategy="submit_lemma (lake build + axiom audit passed)",
        outcome="proved",
        lesson=f"Accepted with axioms: {axioms}",
        worker_id=worker_id,
        duration_ms=elapsed_ms,
        code=code.rstrip() + "\n",
        db_path=db_path,
    )
    emit_event("lemma.proved", {"project_id": project_id, "lemma_id": lemma["id"], "axioms": axioms})
    return {
        "accepted": True,
        "stage": "proved",
        "lemma": updated,
        "axioms": axioms,
        "elapsed_ms": elapsed_ms,
    }


def submit_disproof(
    *,
    project_id: str,
    code: str,
    disproof_theorem: str,
    target_theorem: str = "",
    witness_summary: str = "",
    module_path: str = "src/Lemmas/Disproof.lean",
    worker_id: str = "",
    runner: Optional[LeanRunner] = None,
    db_path: Optional[Path] = None,
) -> dict[str, Any]:
    """Verify a Lean 4 disproof (negation) of frozen ``Challenge.lean`` via kernel contradiction bridge + axiom audit.

    Verification is zero-trust against the worker's Lean source (it is built, never asked for a verdict):
      1. Confirms frozen ``Challenge.lean`` SHA-256 is unchanged.
      2. Builds ``src/Lemmas/Disproof.lean`` under workspace build lock.
      3. Runs the declaration audit (``_run_audit``): kernel replay of the workspace's modules, the contradiction
         bridge ``<disproof_theorem> <target_theorem> : False`` against ``Challenge``'s own theorem, and axioms
         restricted to ``STANDARD_AXIOMS`` (zero ``sorryAx``, zero ``native_decide``).
      4. On acceptance, marks the project ``disproved``, closes active campaigns, and emits ``project.disproved``.
    """
    proj = store.get_project(project_id, db_path=db_path)
    if not proj:
        raise KeyError(f"Project {project_id!r} not found.")

    disproof_ident = (disproof_theorem or "").strip()
    if not _SAFE_LEAN_IDENT_RE.fullmatch(disproof_ident):
        raise ValueError(f"Unsafe disproof_theorem identifier: {disproof_theorem!r}")

    theorems = proj.get("theorem_names") or []
    target_ident = (target_theorem or (theorems[0] if theorems else "")).strip()
    if not target_ident or not _SAFE_LEAN_IDENT_RE.fullmatch(target_ident):
        raise ValueError(f"Could not resolve a valid target_theorem (got {target_ident!r}).")
    if theorems and target_ident not in theorems:
        raise ValueError(f"target_theorem {target_ident!r} is not in frozen Challenge.lean theorems {theorems!r}.")

    rel_path = _validate_src_rel_path(module_path or "src/Lemmas/Disproof.lean")
    if rel_path == "src/Main.lean":
        raise ValueError("Disproof must live in a dedicated module (default src/Lemmas/Disproof.lean), not src/Main.lean.")
    module_name = _src_rel_to_module(rel_path)
    refuse_proved_overwrite(project_id, rel_path, db_path=db_path)  # omp-port

    r = runner or LeanRunner(load_runner_config())
    integrity = check_challenge_integrity(proj, runner=r)
    if not integrity["intact"]:
        return {
            "accepted": False,
            "stage": "challenge_integrity",
            "error": (
                "Challenge.lean hash mismatch: cannot accept disproof when statement file changed "
                f"(expected {integrity['expected_sha256'][:12]}, got {integrity.get('current_sha256', '')[:12]})."
            ),
        }

    # Quick pre-check blocking obvious cheat tokens before invoking lake build.
    if re.search(r"\b(?:sorry|admit|native_decide)\b", code or ""):
        return {
            "accepted": False,
            "stage": "static_guard",
            "error": "Disproof code contains forbidden token (sorry, admit, or native_decide).",
        }

    ws = proj["workspace_path"].rstrip("/")
    full_path = f"{ws}/{rel_path}"
    t0 = time.monotonic()
    with _workspace_build_lock(ws):
        r.write_text(full_path, code.rstrip() + "\n")
        rc_build, out_build, err_build = _run_locked_lake_build(
            r,
            ws,
            ["Challenge", module_name],
            timeout=max(r.config.default_timeout_seconds, 180),
        )
    elapsed_ms = int((time.monotonic() - t0) * 1000)
    combined_build = (out_build + "\n" + err_build).strip()
    if rc_build != 0:
        return {
            "accepted": False,
            "stage": "lake_build",
            "module": module_name,
            "output": combined_build[-3000:],
            "elapsed_ms": elapsed_ms,
        }

    # omp-port: replay, axioms and bridge come from the fixed audit script, not from text the module can print.
    audit = _run_audit(
        r, ws, module_name, disproof_ident, target=target_ident, timeout=max(r.config.default_timeout_seconds, 300)
    )
    axioms = audit["axioms"]

    if audit["problem"]:
        return {
            "accepted": False,
            "stage": audit["stage"],
            "module": module_name,
            "disproof_theorem": disproof_ident,
            "target_theorem": target_ident,
            "axioms": axioms,
            "disallowed_axioms": audit["disallowed"],
            "output": audit["problem"][-3000:],
            "elapsed_ms": elapsed_ms,
        }

    get_lsp_pool().reset_workspace(ws)
    detail = store.mark_project_disproved(
        project_id=project_id,
        disproof_theorem=disproof_ident,
        target_theorem=target_ident,
        module_path=rel_path,
        witness_summary=witness_summary,
        axioms=axioms,
        code=code.rstrip() + "\n",
        worker_id=worker_id,
        db_path=db_path,
    )
    emit_event(
        "project.disproved",
        {
            "project_id": project_id,
            "disproof_theorem": disproof_ident,
            "target_theorem": target_ident,
            "axioms": axioms,
        },
    )
    return {
        "accepted": True,
        "stage": "disproved",
        "project": detail,
        "module": module_name,
        "disproof_theorem": disproof_ident,
        "target_theorem": target_ident,
        "axioms": axioms,
        "elapsed_ms": elapsed_ms,
    }


def _parse_accepted_kernels(output: str) -> list[str]:
    found: list[str] = []
    for name, pat in _KERNEL_PATTERNS:
        if pat.search(output):
            found.append(name)
    return found


def _is_comparator_alive(runner: LeanRunner, log_path: str) -> Optional[bool]:
    """Return True if the detached comparator for ``log_path`` is still alive, False if gone, None if unknown."""
    if not log_path:
        return None
    script = r"""
log="$1"
pidfile="${log}.pid"
if [ -f "$pidfile" ]; then
  pid="$(cat "$pidfile" 2>/dev/null | tr -dc '0-9')"
  if [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null; then
    echo "ALIVE"
    exit 0
  fi
fi
for p in $(pgrep -f -- "$log" 2>/dev/null || true); do
  if [ "$p" != "$$" ] && [ "$p" != "$PPID" ]; then
    cmd="$(ps -p "$p" -o args= 2>/dev/null || true)"
    # Empty: already gone, e.g. this probe's own command-substitution subshell, which carries "$log" too.
    case "$cmd" in
      ""|*pgrep*) ;;
      *) echo "ALIVE"; exit 0 ;;
    esac
  fi
done
echo "DEAD"
"""
    try:
        rc, out, _ = runner.run_bash(script, args=[log_path], timeout=10)
        if rc != 0:
            return None
        token = (out or "").strip().splitlines()[-1] if (out or "").strip() else ""
        if token == "ALIVE":
            return True
        if token == "DEAD":
            return False
    except Exception:
        return None
    return None


def _kill_comparator(runner: LeanRunner, log_path: str) -> None:
    """Terminate the detached comparator process tree for ``log_path`` so timed-out runs never orphan."""
    if not log_path:
        return
    script = r"""
log="$1"
pidfile="${log}.pid"
kill_tree() {
  local p="$1"
  local sig="$2"
  for child in $(pgrep -P "$p" 2>/dev/null || true); do
    kill_tree "$child" "$sig"
  done
  kill "-$sig" "$p" 2>/dev/null || true
}
pids=""
if [ -f "$pidfile" ]; then
  p="$(cat "$pidfile" 2>/dev/null | tr -dc '0-9')"
  [ -n "$p" ] && pids="$p"
fi
for p in $(pgrep -f -- "$log" 2>/dev/null || true); do
  pids="$pids $p"
done
for p in $pids; do
  kill_tree "$p" TERM
done
sleep 1
for p in $pids; do
  kill_tree "$p" KILL
done
"""
    try:
        runner.run_bash(script, args=[log_path], timeout=15)
    except Exception:
        pass


def reconcile_running_verification(
    project_id: str,
    *,
    runner: Optional[LeanRunner] = None,
    db_path: Optional[Path] = None,
) -> Optional[dict[str, Any]]:
    """Recover a ``status='running'`` verification whose owning CLI worker exited while WSL finished.

    Inspects the comparator's ``.exit`` sentinel next to its log file; if ``lake comparator`` already
    finished, finalizes the SQLite verification row from its exit code and promotes the project to
    ``verified`` when accepted.
    """
    running = store.get_running_verification(project_id, db_path=db_path)
    if not running:
        return None
    log_path = str(running.get("log_path") or "").strip()
    if not log_path:
        return running

    try:
        r = runner or LeanRunner(load_runner_config())
    except Exception:
        return running

    exit_path = f"{log_path}.exit"
    exit_code: Optional[int] = None
    has_exit_file = False
    try:
        if r.path_exists(exit_path):
            raw_rc = r.read_text(exit_path).strip()
            has_exit_file = True
            exit_code = int(raw_rc) if raw_rc.lstrip("-").isdigit() else None
    except Exception:
        pass

    log_text = ""
    try:
        if r.path_exists(log_path):
            log_text = r.read_text(log_path)
    except Exception:
        log_text = ""

    # omp-port: the verdict is the comparator's exit code (0 accepted, 1 rejected, anything else: it could not
    # run). The log also carries the solution's own build output, so its text decides nothing, and a run
    # without an exit file is still running.
    if has_exit_file:
        kernels = _parse_accepted_kernels(log_text)
        status = "accepted" if exit_code == 0 else "rejected" if exit_code == 1 else "error"
        finished = store.finish_verification(
            verification_id=running["id"],
            status=status,
            exit_code=exit_code,
            kernels=kernels,
            output_tail=log_text[-6000:],
            db_path=db_path,
        )
        emit_event("verification.finished", {"project_id": project_id, "verification_id": running["id"]})
        return finished

    # If the record has been running > 5 min with no exit marker and its workspace comparator process
    # is no longer alive, mark it errored so a fresh verification can be started cleanly.
    age_s = time.time() - float(running.get("started_at") or 0.0)
    if age_s > 300:
        alive = _is_comparator_alive(r, log_path)
        if alive is False:
            finished = store.finish_verification(
                verification_id=running["id"],
                status="error",
                exit_code=None,
                kernels=_parse_accepted_kernels(log_text),
                output_tail=(
                    log_text[-5500:]
                    + "\n[Comparator worker process exited without writing a final verdict; retry proof_verify.]"
                ).strip(),
                db_path=db_path,
            )
            emit_event("verification.finished", {"project_id": project_id, "verification_id": running["id"]})
            return finished
    return running


def start_comparator(
    *,
    project_id: str,
    mode: str = "plain",
    wait_seconds: int = 0,
    runner: Optional[LeanRunner] = None,
    db_path: Optional[Path] = None,
) -> dict[str, Any]:
    """Launch ``lake comparator`` asynchronously (never blocking HTTP routes beyond wait_seconds)."""
    if mode not in store.VALID_VERIFICATION_MODES:
        raise ValueError(f"mode must be 'plain' or 'paranoid' (got {mode!r}).")
    proj = store.get_project(project_id, db_path=db_path)
    if not proj:
        raise KeyError(f"Project {project_id!r} not found.")

    reconcile_running_verification(project_id, runner=runner, db_path=db_path)
    running = store.get_running_verification(project_id, db_path=db_path)
    if running:
        return {"verification": running, "already_running": True}

    r = runner or LeanRunner(load_runner_config())
    ws = proj["workspace_path"].rstrip("/")

    # Guard against spawning a duplicate comparator if a prior detached process is still live in this workspace.
    # omp-port: config, log, pid and exit files live outside the workspace the solution's Lean code runs in.
    run_dir = f"{ws.rsplit('/', 1)[0]}/.verify/{project_id}"
    if _is_comparator_alive(r, f"{run_dir}/comparator-") is True:
        detail = store.get_project_detail(project_id, db_path=db_path) or {}
        for v in detail.get("verifications") or []:
            if str(v.get("status") or "") in ("accepted", "rejected"):
                continue
            lp = str(v.get("log_path") or "").strip()
            if lp and _is_comparator_alive(r, lp) is True:
                return {"verification": v, "already_running": True}

    integrity = check_challenge_integrity(proj, runner=r)
    if not integrity["intact"]:
        raise ValueError(
            "Challenge.lean hash mismatch: the statement file changed since project creation "
            f"(expected {integrity['expected_sha256'][:12]}, got {integrity.get('current_sha256', '')[:12]})."
        )
    # omp-port: the build files must be the ones recorded at creation, and the comparator config is written
    # from the ledger for every run instead of being read from the workspace.
    build_integrity = check_build_integrity(proj, runner=r, db_path=db_path)

    solution_sha = r.file_sha256(f"{ws}/src/Main.lean") if r.path_exists(f"{ws}/src/Main.lean") else ""
    log_path = f"{run_dir}/comparator-{mode}-{int(time.time())}-{secrets.token_hex(4)}.log"
    r.write_text(f"{log_path}.json", _comparator_config(proj["theorem_names"]))

    verif = store.create_verification(
        project_id=project_id,
        mode=mode,
        challenge_sha256=integrity["current_sha256"],
        solution_sha256=solution_sha,
        log_path=log_path,
        db_path=db_path,
    )
    vid = verif["id"]
    emit_event("verification.started", {"project_id": project_id, "verification_id": vid, "mode": mode})

    done_evt = threading.Event()

    # Launch `lake comparator` as a truly detached OS process (Windows DETACHED_PROCESS / POSIX setsid)
    # so a short-lived Kanban CLI worker exiting after `wait_seconds` NEVER kills a long plain/paranoid run.
    flag = "--paranoid" if mode == "paranoid" else ""
    comparator_script = r"""
set -o pipefail
export PATH="$(lean --print-prefix 2>/dev/null)/bin:$PATH"
export RUST_MIN_STACK=134217728
ulimit -s unlimited 2>/dev/null || true
log="$1"
flag="$2"
echo "$$" > "${log}.pid"
rc=0
if [ -n "$flag" ]; then
  lake comparator --config "${log}.json" "$flag" > "$log" 2>&1 || rc=$?
else
  lake comparator --config "${log}.json" > "$log" 2>&1 || rc=$?
fi
echo "$rc" > "${log}.exit"
exit "$rc"
"""
    try:
        r.spawn_detached_bash(comparator_script, args=[log_path, flag], cwd=ws)
    except Exception as exc:
        store.finish_verification(
            verification_id=vid,
            status="error",
            exit_code=None,
            kernels=[],
            output_tail=f"Comparator launch error: {exc}",
            db_path=db_path,
        )
        emit_event("verification.finished", {"project_id": project_id, "verification_id": vid})
        latest = store.get_verification(vid, db_path=db_path) or verif
        return {"verification": latest, "already_running": False, "integrity": build_integrity}

    base_timeout = max(60, int(r.config.comparator_timeout_seconds))
    effective_timeout = max(base_timeout, 14400) if mode == "paranoid" else base_timeout

    def _poller() -> None:
        deadline = time.time() + float(effective_timeout)
        try:
            while time.time() < deadline:
                rec = reconcile_running_verification(project_id, runner=r, db_path=db_path)
                if not rec or rec.get("status") != "running":
                    return
                time.sleep(3.0)
            # Timed out waiting; check once more right on the boundary before stopping the process tree.
            rec = reconcile_running_verification(project_id, runner=r, db_path=db_path)
            if rec and rec.get("status") == "running":
                _kill_comparator(r, log_path)
                log_text = ""
                try:
                    if r.path_exists(log_path):
                        log_text = r.read_text(log_path)
                except Exception:
                    log_text = ""
                kernels = _parse_accepted_kernels(log_text)
                tail = (
                    (log_text[-5000:] + "\n" if log_text else "")
                    + f"[Comparator timed out after {effective_timeout}s and was stopped.]"
                ).strip()
                store.finish_verification(
                    verification_id=vid,
                    status="error",
                    exit_code=None,
                    kernels=kernels,
                    output_tail=tail,
                    db_path=db_path,
                )
                emit_event("verification.finished", {"project_id": project_id, "verification_id": vid})
        except Exception as exc:
            logger.debug("Comparator poller stopped for %s: %s", project_id, exc)
        finally:
            done_evt.set()

    t = threading.Thread(target=_poller, name=f"proof-comparator-{vid}", daemon=True)
    t.start()

    clamped_wait = max(0, min(int(wait_seconds or 0), 45))
    if clamped_wait > 0:
        done_evt.wait(timeout=clamped_wait)

    latest = store.get_verification(vid, db_path=db_path) or verif
    return {"verification": latest, "already_running": False, "integrity": build_integrity}
