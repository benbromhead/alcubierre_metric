"""Vendored core of NousResearch/proof-finder (MIT, see LICENSE), pinned at upstream commit fed1efe.

Hermes-only modules (campaigns, paper_pipeline, dashboard, desktop) are not vendored; ../server.py exposes the
agent tools over MCP instead. events.py and search.py are unmodified upstream copies. The other files carry the
patches below, each marked `# omp-port:` at its site; re-apply them after copying a newer upstream commit
(the tests in ../tests fail when one is missing).

runner.py
  1. `MATHLIB_OLEAN`; `detect_mathlib_template` requires Mathlib's compiled files, so a base whose cache download
     was interrupted is not a template and `proof_setup` resumes it.
  2. `run_bash`: `Popen` with `kill_group` (kills the process group on timeout); stdin is /dev/null when no input
     is given, never the MCP server's JSON-RPC pipe.
  3. `run_math_python`: fails closed without a working `bwrap` unless `PROOF_FINDER_UNSANDBOXED_PYTHON=1`
     (`sandbox: "none"`); bwrap unshares all namespaces, runs in a new session and hides `$HOME` and `/run`
     (venv/interpreter re-bound read-only); `PYTHONPATH`/`PYTHONHOME` unset (upstream PR #2).

lean_project.py
  4. `_LEAN_IDENT` / `_SAFE_LEAN_IDENT_RE` / `_extract_qualified_theorems`: real Lean identifiers (unicode,
     subscripts, primes, `!`/`?`, «quoted»), `foo.{u}`, stacked attributes, more modifiers, indented declarations;
     a theorem declared twice raises. Supersedes the earlier primed-name patch.
  5. `init_project`: refuses before writing anything when the id is in the ledger, the workspace directory
     exists, or two root names share a lemma id; records the build-file hashes; `_comparator_config`.
  6. `check_build_integrity` (new): SHA-256 of lakefile.toml / lean-toolchain / lake-manifest.json in
     `<ledger dir>/integrity/<project>.json`.
  7. `_AUDIT_LEAN`, `_AUDIT_RUNNER`, `_run_audit` (new) replace `parse_print_axioms` and the `#print axioms`
     text audit in `submit_lemma` and `submit_disproof` (including the contradiction bridge): a fixed
     `lake env lean --run` script that imports the built modules, replays the workspace's constants in the
     kernel, and reports axioms on a nonce-tagged JSON line.
  8. `assign_module_paths`, `refuse_proved_overwrite` (new), used by `compile_blueprint` (roots stay in
     src/Main.lean, `main_code` never replaces a proved root), `submit_lemma` (another lemma's module is refused,
     a rejected resubmission restores the proved file, proved lemmas sharing the module are re-audited) and
     `submit_disproof`.
  9. `reconcile_running_verification`: the verdict is the comparator's exit file (0 accepted, 1 rejected, else
     error); the log text decides nothing and no exit code is synthesized.
 10. `start_comparator`: checks build integrity, writes the comparator config from the ledger and passes it with
     `--config`, keeps config/log/pid/exit files in `<workspaces_root>/.verify/<project>/` under a unique name,
     returns `integrity`.

store.py
 11. `check_lemma_id_owner` (new), called by `add_decomposition` and `bulk_register_blueprint`: two different
     names never share a lemma id.
 12. `record_attempt`: never replaces the stored code of a proved/verified lemma.
 13. `bulk_register_blueprint`: never rewrites a root lemma's statement or module path.

pf_tools.py
 14. `_handle_lean_check`: `save=true` is refused over a proved/verified lemma's module.
 15. `_handle_decompose`: `assign_module_paths` before any stub is written; `parent_code` is refused over a
     proved/verified lemma's module.
"""
