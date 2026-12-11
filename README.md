# proof-finder for omp

[NousResearch/proof-finder](https://github.com/NousResearch/proof-finder) (Hermes Agent plugin, MIT) ported to omp:
autonomous Lean 4 theorem proving, counterexample disproof, and `lake comparator` verification.

> This marketplace (`exotic-matter`) also ships [`swarm`](plugins/swarm/README.md): an agent swarm board with
> coordinator / worker / monitor agents on any mix of models, and a live operator board
> (`omp plugin install swarm@exotic-matter`).

| Hermes surface | omp port |
| --- | --- |
| 15 agent tools (`proof_*`, `lean_*`, `math_python`) | Same tools over MCP (`server.py`, stdlib only), core vendored in `proof_finder/` @ `fed1efe` (one patch: primed theorem names) |
| Desktop "Setup Mathlib" button | `proof_setup` tool |
| `proof-worker` skill | `skills/proof-finder` (worker loop, Phase 0 drafting, campaign protocol) |
| Kanban multi-round campaigns | Main session leads rounds of parallel `task` workers (`agents/proof-worker*.md`, `agents/proof-referee.md`) |
| Cross-model referee | `task.agentModelOverrides: { proof-referee: <provider/model> }` |
| Blind mode `pre_tool_call` gate | `proof-worker-blind` / `proof-referee` agents have no built-in tools (no web, no URL reads) |
| `/proofs` | `/proofs [project]` command |
| `::proof-draft` approval card | `ask` dialog, then `proof_create_project` |

Not ported: Hermes Desktop UI (radial proof graph, status chip), the Kanban campaign engine and its REST routes,
and the Phase C LaTeX paper pipeline.

## Install

```sh
omp plugin marketplace add /home/ben/git/exotic_matter   # or owner/repo once pushed
omp plugin install proof-finder@exotic-matter
```

Installs copy the tree into omp's plugin cache; after local edits run
`omp plugin marketplace update exotic-matter && omp plugin upgrade proof-finder@exotic-matter`.

Requirements (runner side): `python3` ≥ 3.10, [`elan`](https://github.com/leanprover/elan) (Lean 4 + `lake`), `ripgrep`,
`bubblewrap` (sandboxed `math_python`, comparator). Optional: `sympy numpy mpmath z3-solver` in
`~/proof-finder-workspaces/.pyvenv` for `math_python`. On Ubuntu 23.10+ AppArmor blocks unprivileged user namespaces,
so `bwrap` fails (`setting up uid map: Permission denied`) until a `bwrap` AppArmor profile with `userns,` is installed.

Then in omp: ask for a proof; the agent runs `proof_setup` once (Mathlib cache download, several GB) after asking.

## Settings

Environment variables read by the server (set them in the shell that starts omp, or redefine the `proof-finder`
server in `~/.omp/agent/mcp.json` with an `env` block; user config wins over the plugin's `.mcp.json`):

| Variable | Default |
| --- | --- |
| `PROOF_FINDER_WORKSPACES_ROOT` | `~/proof-finder-workspaces` |
| `PROOF_FINDER_MATHLIB_TEMPLATE` | unset (prebuilt Mathlib project to hardlink from) |
| `PROOF_FINDER_LEAN_TOOLCHAIN` | `leanprover/lean4:v4.35.0` |
| `PROOF_FINDER_RUNNER_MODE` / `PROOF_FINDER_WSL_DISTRO` | `auto` / `Ubuntu` (WSL on Windows) |
| `PROOF_FINDER_DB_PATH` | `~/.omp/plugin-data/proof-finder/data.db` |

## Updating the vendored core

Copy `events.py runner.py store.py lean_lsp.py lean_project.py search.py pf_tools.py LICENSE` from the upstream
commit into `proof_finder/`, re-apply the primed-name patch unless upstream fixed it (`tests/test_theorem_names.py`
catches it), and bump the pin in `proof_finder/__init__.py`.

## Test

```sh
python3 -m unittest discover tests
```
