"""Shared test setup: a throwaway ledger (never the user's), repo imports, and Lean availability."""

from __future__ import annotations

import atexit
import os
import shutil
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

_TMP = Path(tempfile.mkdtemp(prefix="pf-tests-"))
atexit.register(shutil.rmtree, _TMP, True)
os.environ["PROOF_FINDER_DB_PATH"] = str(_TMP / "ledger.db")

from proof_finder import store  # noqa: E402  (after the ledger override on purpose)

WS_ROOT = Path(os.environ.get("PROOF_FINDER_WORKSPACES_ROOT") or "~/proof-finder-workspaces").expanduser()
HAVE_LEAN = (WS_ROOT / "_base/.lake/packages/mathlib/.lake/build/lib/lean/Mathlib.olean").is_file()
NEEDS_LEAN = "needs the Lean/Mathlib base workspace (proof_setup)"


def fresh_db() -> Path:
    """Point the ledger at a new empty temp file and return it."""
    path = Path(tempfile.mkdtemp(prefix="db-", dir=_TMP)) / "ledger.db"
    os.environ["PROOF_FINDER_DB_PATH"] = str(path)
    store.reset_schema_cache()
    return path


def fake_project(pid: str = "p", names: tuple[str, ...] = ("foo",)) -> Path:
    """Register a ledger-only project whose workspace is an empty temp dir (no Lean files)."""
    ws = Path(tempfile.mkdtemp(prefix="ws-", dir=_TMP))
    store.create_project(
        project_id=pid, title=pid, description="", workspace_path=str(ws), runner_mode="local", wsl_distro="",
        challenge_sha256="0" * 64, theorem_names=list(names),
        root_lemmas=[{"name": n, "module_path": "src/Main.lean", "statement": f"theorem {n} : True"} for n in names],
    )
    return ws
