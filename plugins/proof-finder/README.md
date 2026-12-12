# proof-finder for omp

[NousResearch/proof-finder](https://github.com/NousResearch/proof-finder) (Hermes Agent plugin, MIT) ported to omp:
autonomous Lean 4 theorem proving, counterexample disproof, and `lake comparator` verification.

The plugin's code lives at the repository root (`server.py`, `proof_finder/`, `agents/`, `skills/`, `commands/`,
`tests/`); paths in this document are relative to the root.

> This marketplace (`exotic-matter`) also ships [`swarm`](../swarm/README.md): an agent swarm board with
> coordinator / worker / verifier / monitor agents on any mix of models, and a live operator board
> (`omp plugin install swarm@exotic-matter`).

| Hermes surface | omp port |
| --- | --- |
| 15 agent tools (`proof_*`, `lean_*`, `math_python`) | Same tools over MCP (`server.py`, stdlib only), core vendored in `proof_finder/` @ `fed1efe` with the patch set listed in `proof_finder/__init__.py` |
| Desktop "Setup Mathlib" button | `proof_setup` tool |
| `proof-worker` skill | `skills/proof-finder` (worker loop, Phase 0 drafting, campaign protocol) |
| Kanban multi-round campaigns | Main session leads rounds of parallel `task` workers (`agents/proof-worker.md` for Phase A, `agents/proof-formalizer.md` for Phase B, `agents/proof-referee.md`) |
| Campaign engine state (rounds, plateau, blind flag) | `proof_campaign` tool: the lead records each round in the ledger and reads it back to resume |
| Cross-model referee / formalizer | `task.agentModelOverrides: { proof-referee: <provider/model>, proof-formalizer: <provider/model> }` |
| Blind mode `pre_tool_call` gate | `proof-worker-blind` / `proof-referee` agents have no built-in tools and no MCP server other than proof-finder. Lean code is not sandboxed, so "no network from Lean" is a prompt rule, not a barrier (see Trust model) |
| `/proofs` | `/proof-finder:proofs [project]` command (lemmas, manuscripts, latest campaign round) |
| `::proof-draft` approval card | `ask` dialog, then `proof_create_project` |

Not ported: Hermes Desktop UI (radial proof graph, status chip), the Kanban campaign engine and its REST routes,
and the Phase C LaTeX paper pipeline.

## Install

Prerequisites on the machine that runs omp (Linux, macOS, or Windows with WSL):

- `python3` ≥ 3.10, `git`, `curl`, [`ripgrep`](https://github.com/BurntSushi/ripgrep) (`lean_search`).
- [`elan`](https://github.com/leanprover/elan), which provides Lean 4 and `lake`:
  `curl https://elan.lean-lang.org/elan-init.sh -sSf | sh -s -- -y --default-toolchain none`
- `bubblewrap` (`bwrap`): `math_python` refuses to run without it, and `lake comparator` (the final gate) needs it.
  Linux only; on other systems see `PROOF_FINDER_UNSANDBOXED_PYTHON` below.
- Disk: about 7.3 GB for the Mathlib base workspace plus 3 GB for the Lean toolchain. Projects hardlink from the
  base, so each one costs almost nothing, but they must live on the same filesystem as the base.

```sh
git clone <this-repo-url> exotic_matter
omp plugin marketplace add /path/to/exotic_matter     # or owner/repo once pushed
omp plugin install proof-finder@exotic-matter
```

Installs copy the tree into omp's plugin cache; after local edits run
`omp plugin marketplace update exotic-matter && omp plugin upgrade proof-finder@exotic-matter`.

### bwrap on Ubuntu 23.10+

AppArmor blocks unprivileged user namespaces there, so `bwrap` fails with `setting up uid map: Permission denied`.
Check with `bwrap --unshare-all --ro-bind / / true`. If it fails, save this as `/etc/apparmor.d/bwrap`:

```
abi <abi/4.0>,
include <tunables/global>
profile bwrap /usr/bin/bwrap flags=(unconfined) {
  userns,
  include if exists <local/bwrap>
}
```

then `sudo apparmor_parser -r /etc/apparmor.d/bwrap` and run the check again.

### Optional: packages for `math_python`

`math_python` uses `~/proof-finder-workspaces/.pyvenv` when it exists, else the system `python3` (stdlib only):

```sh
python3 -m venv ~/proof-finder-workspaces/.pyvenv
~/proof-finder-workspaces/.pyvenv/bin/pip install sympy numpy mpmath z3-solver
```

### First run

In omp, ask for a proof. The agent asks before calling `proof_setup`, which downloads the Mathlib build cache into
`~/proof-finder-workspaces/_base`: many minutes, with a 20-minute cap per attempt. Setup is finished when
`proof_setup(status_only=true)` reports `ready: true` (ask the agent "is proof-finder set up?"). The download runs
inside the plugin's server process, so quitting omp interrupts it; `proof_setup` resumes a half-installed base when
called again. To reuse an existing built Mathlib checkout on the same filesystem, tell the agent to pass it as
`seed_from`.

## Using it

- Start: describe the theorem. The agent drafts `Challenge.lean` with you (Phase 0), has it audited, asks for
  approval, then locks it. A locked statement is never edited; a changed statement is a new project.
- Watch: `/proof-finder:proofs` lists projects; `/proof-finder:proofs <slug>` shows lemmas, manuscripts, the
  latest campaign round and the comparator verdict.
- Where things live: each project is `~/proof-finder-workspaces/<slug>/` (`Challenge.lean`, `src/Main.lean`,
  `src/Lemmas/`). The ledger (lemma DAG, attempts, manuscripts, campaign rounds, verdicts) is
  `~/.omp/plugin-data/proof-finder/data.db`, with build-file hashes in `integrity/` next to it. Comparator
  configs and logs are in `~/proof-finder-workspaces/.verify/<slug>/`.
- Export a proof: `tar --exclude=.lake -czf <slug>.tgz -C ~/proof-finder-workspaces <slug>`.
- Resume a campaign: reopen the session (`omp -c`, or `omp --resume`) and say "resume the proof-finder campaign
  for `<slug>`". The lead reads the recorded rounds with `proof_campaign`. A fresh session works too.
- Stop a campaign: Esc stops the lead and its workers. A comparator run is detached and keeps going (up to 2 h,
  4 h in paranoid mode); stop it with `kill -- -$(cat ~/proof-finder-workspaces/.verify/<slug>/comparator-*.log.pid)`.
- One omp session per project. Tool calls on a project are serialized inside one session; two sessions working
  on the same project at once can interleave writes, builds and checks.

## Settings

The server reads these environment variables. Set them in the shell that starts omp (the plugin's MCP server
inherits omp's environment):

| Variable | Default |
| --- | --- |
| `PROOF_FINDER_WORKSPACES_ROOT` | `~/proof-finder-workspaces` |
| `PROOF_FINDER_MATHLIB_TEMPLATE` | unset (prebuilt Mathlib project to hardlink from; same filesystem as the workspaces) |
| `PROOF_FINDER_LEAN_TOOLCHAIN` | `leanprover/lean4:v4.35.0` (only read when the base workspace is created) |
| `PROOF_FINDER_RUNNER_MODE` / `PROOF_FINDER_WSL_DISTRO` | `auto` / `Ubuntu` (WSL on Windows) |
| `PROOF_FINDER_DB_PATH` | `~/.omp/plugin-data/proof-finder/data.db` |
| `PROOF_FINDER_UNSANDBOXED_PYTHON` | unset. `1` lets `math_python` run model-written Python without bwrap, with your privileges and network (results then report `sandbox: "none"`) |
| `PROOF_FINDER_MEMORY_MAX` | `25G`: RAM cap shared by every Lean, Lake, comparator and `math_python` process of all your proof-finder servers (one systemd user slice, no swap; the kernel kills the largest process inside it when it is exceeded). `off` disables. Linux with a systemd user session only; elsewhere there is no cap |
| `PROOF_FINDER_MEMORY_SLICE` | `prooffinder.slice` (the slice that carries the cap; servers sharing a name share the cap) |

Do not redefine the server in `~/.omp/agent/mcp.json` to pass an `env` block: the plugin's server is named
`proof-finder:proof-finder`, so a user-level `proof-finder` entry is a second server with its own ledger and every
tool appears twice.

## Trust model

What each gate means, and what it does not:

- `proof_submit_lemma` returning `accepted: true` means: the submitted module built, and a fixed audit script
  (not text printed by the module) found a public declaration of exactly that name that is sorry-free, uses only
  `propext` / `Classical.choice` / `Quot.sound`, is not `unsafe`, and whose workspace modules replay in the Lean
  kernel. It does not compare the declaration's statement with the registered one. A sub-lemma proved in a
  weakened form is caught only when the modules that use it, and finally the root, fail to check.
- The guarantee for the root theorem is `proof_verify`: `lake comparator` builds `Challenge.lean` and
  `src/Main.lean` in its own bwrap sandbox, checks that the solution proves exactly the challenge statement with
  only the permitted axioms, and re-checks it with the Lean kernel and nanoda (more checkers in `paranoid` mode).
  The plugin takes the verdict from the comparator's exit code only, regenerates the comparator config from the
  ledger for every run, and refuses to launch when `Challenge.lean`, `lakefile.toml`, `lean-toolchain` or
  `lake-manifest.json` differ from the hashes recorded at project creation.
- `proof_submit_disproof` uses the same audit plus a kernel check that `<disproof> <challenge theorem> : False`.
- Not sandboxed: Lean code written by the model (`lean_check`, `lean_goal`, `lake build` during submissions) runs
  with your privileges, file access and network. The skill and agents forbid side effects, but nothing enforces
  it, so a deliberately adversarial model could tamper with the workspace, the ledger, or the comparator's files
  while a run is in progress, and blind mode cannot stop Lean code from reaching the network. `math_python` is
  sandboxed (no network, no home directory), and the comparator sandboxes its own build.
- For a result that matters, re-check it independently: copy `Challenge.lean` and `src/` out of the workspace,
  create a fresh project from that `Challenge.lean` (a new slug, ideally on another machine), copy `src/` over
  the new project's, and run `lake comparator` there yourself:
  `cd ~/proof-finder-workspaces/<new-slug> && PATH="$(lean --print-prefix)/bin:$PATH" lake comparator` (exit code 0 and
  "Your solution is okay!"). Read `Challenge.lean` yourself: the tools prove the statement as written, not as
  intended.

## Updating the vendored core

Copy `events.py runner.py store.py lean_lsp.py lean_project.py search.py pf_tools.py LICENSE` from the upstream
commit into `proof_finder/`, re-apply every patch listed in `proof_finder/__init__.py` that upstream has not
fixed (each site is marked `# omp-port:`; `python3 -m unittest discover tests` fails when one is missing), and
bump the pin there. Upstream PR #2 is already included; `lean_lsp.py`, `events.py` and `search.py` are unmodified.

## Test

```sh
python3 -m unittest discover tests
```

The Lean-backed tests run only when the Mathlib base workspace exists (they create and remove `pftest-*` projects
next to it); the rest need nothing but Python. The ledger is always a temp file.

## Uninstall

```sh
omp plugin uninstall proof-finder@exotic-matter
rm -rf ~/proof-finder-workspaces ~/.omp/plugin-data/proof-finder   # all projects, the Mathlib base, the ledger
elan toolchain uninstall leanprover/lean4:v4.35.0                   # if nothing else uses it
```
