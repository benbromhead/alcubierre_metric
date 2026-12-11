---
name: proof-finder
description: Use when proving, disproving, or formalizing Lean 4 / Mathlib theorems with the proof-finder MCP tools (lean_check, lean_search, proof_*), drafting a Challenge.lean with the user, or running a multi-round proof campaign.
---

# proof-finder (Lean 4 proof discovery)

Port of NousResearch `proof-finder` to omp. The tools come from the plugin's `proof-finder` MCP server; omp
shows them prefixed (e.g. `mcp__proof_finder_proof_finder_lean_check`). This skill uses the bare names.

| Tool | Use |
| --- | --- |
| `proof_setup` | Bootstrap / poll the shared Mathlib base workspace (`status_only=true` to poll) |
| `lean_search` | Ripgrep Mathlib + project `src/` for declaration signatures and exact `import` lines |
| `lean_check` | Elaborate code in the warm LSP (no `project_id` = scratch mode on the Mathlib base) |
| `lean_goal` | Tactic/term goal (+ hover) at `(line, col)` |
| `math_python` | Networkless sandboxed Python (`sympy`, `numpy`, `mpmath`, `z3` when installed) |
| `proof_propose_challenge` | Record a compile-checked candidate `Challenge.lean` draft |
| `proof_create_project` | Lock `Challenge.lean` by SHA-256, create workspace + ledger |
| `proof_status` | List projects, DAG/manuscripts/attempts, one lemma, one manuscript, or a project file |
| `proof_write_manuscript` / `proof_review_manuscript` | Phase A informal proof + adversarial verdict |
| `proof_compile_blueprint` | Phase B: stub 10–120 modules + `src/Main.lean` in one call |
| `proof_decompose` | Split an open lemma into 2–6 child stubs and compile the parent skeleton |
| `proof_record_attempt` | Log a dead end / partial result with its lesson |
| `proof_submit_lemma` | `lake build` + `#print axioms`; promotes only if clean |
| `proof_submit_disproof` | Kernel-checked contradiction bridge for a counterexample |
| `proof_verify` | Start/poll `lake comparator` (`plain` or `paranoid`) |

## Ground rules

- Do all Lean, Mathlib, and numeric work through these tools. Do NOT run `lean`, `lake`, `rg`, `bwrap`, or `python` via `bash`/`eval`, and do NOT write probe `.lean` files. Read project files with `proof_status(project_id=..., file=...)`, not host paths.
- Never edit `Challenge.lean`, `comparator.json`, `lakefile.toml`, or `lake-manifest.json`.
- Zero errors in `lean_check` is not a proof. A lemma counts only when `proof_submit_lemma` returns `accepted: true` (clean `lake build`, axioms only `propext`, `Classical.choice`, `Quot.sound`). The root theorem is verified only when `proof_verify` returns `status: "accepted"` and `exit_code: 0`.
- Never refuse to attack an open conjecture, and never log a leaf `stalled` without concrete Lean attempts and divergent strategies.
- No finite-range peeling on infinite domains: never split `∀ x ≥ B, P x` into a checked window plus a shifted residual (or case tables) unless a proved theorem already bounds the problem to a concrete finite threshold. Keep helper lemmas flat under the active target; no `residual_1 → residual_2 → …` spines.
- Record every failed or stalled strategy with `proof_record_attempt` (concrete obstruction in `lesson`) so later workers skip it. Use `strategy_refuted`/`partial` for killed approaches; `disproved` is never valid on a root theorem (root disproofs go through `proof_submit_disproof`).
- Tool results may carry `::proof-draft{…}` / `::proof-status{…}` directives. Those are Hermes Desktop cards; omp has no renderer, so do not emit them.

## Setup

If a tool reports the Mathlib base workspace is missing, ask the user first (several GB download, needs `elan` on PATH or `~/.elan/bin`), then `proof_setup()` and poll `proof_setup(status_only=true)` until `setup.ok` is set. `seed_from=<path>` hardlinks from an existing Mathlib checkout instead.

## Phase 0: drafting `Challenge.lean` with the user

1. Clarify the math: ambient types (`ℕ`/`ℤ`/`ℝ`, `Finset` vs `Set`), quantifiers, non-degeneracy (`0 < n`, nonempty, distinct), proof vs counterexample search. Ask concrete questions when a detail changes the statement.
2. Ground names with `lean_search(query=...)` and type-check with `lean_check(code=...)`, both without `project_id`.
3. Audit vacuity: inside `lean_check`, add `example`s showing the hypotheses are satisfiable, a non-example fails them, and side conditions matter (watch `ℕ` truncated subtraction, `Fin 0`, division by zero = 0).
4. `proof_propose_challenge(slug, title, challenge_code, plain_english, checks_summary, description, blind)` records the compile-checked draft. Show the user the statement, plain-English reading, and checks, then use `ask` to get approval: lock and start proving / lock only / request changes, plus whether the campaign is blind.
5. On approval call `proof_create_project(project_id=<slug>, title, description, challenge_code)` with the approved code. Only call it without a proposal step when the user explicitly asks to lock directly.

## Single-lemma worker loop

1. `proof_status(project_id=...)`; then `proof_status(project_id=..., lemma='<name>')` for the target's source and every prior attempt's `strategy`/`lesson`.
2. `lean_search(project_id=..., query=...)` before guessing names; use the targeted `import Mathlib....` lines it returns (much faster than `import Mathlib`).
3. Iterate: `lean_check(project_id=..., rel_path=..., code=...)`; `lean_goal(..., line, col, include_hover=true)` at a `sorry` or failing tactic.
4. Decompose cleanly: `proof_decompose(project_id, parent_lemma, sublemmas=[...], parent_code)` builds stubs under `src/Lemmas/<Name>.lean` so `parent_code` importing them compiles in one call. If a helper is false, prove its negation and log `outcome="disproved"` on that helper.
5. Promote with `proof_submit_lemma(project_id, lemma, code)` once `lean_check` shows `error_count == 0` and `sorry_count == 0`.
6. When the root theorem in `src/Main.lean` is promoted: `proof_verify(project_id, mode="plain", wait_seconds=35)`, poll with `verification_id` until finished. `mode="paranoid"` adds every bundled checker.
7. Before returning, persist everything (submitted lemmas, recorded attempts). Work not in the ledger is lost.

## Campaigns (replaces Hermes Kanban rounds)

The main session is the campaign lead. Each round is one parallel `task` batch of fresh-context workers; workers share progress only through the ledger (proved lemmas, attempts, manuscripts), and the lead keeps only round summaries. Defaults: 6 rounds, 4 workers per round, plateau after 2 unchanged rounds. Stop when `proof_verify` accepts, a disproof is accepted, the round budget is spent, or the user stops it.

Agents (shipped with this plugin):
- `proof-worker`: proving/research worker with literature access (`read`, `web_search`).
- `proof-worker-blind`: same, but only MCP tools (no web, no file/URL reads). Use for every worker and referee when the user chose blind mode, and leave the project description out of their assignments.
- `proof-referee`: adversarial manuscript referee. For a cross-model referee, the user sets `task.agentModelOverrides: { proof-referee: <provider/model> }` (and likewise for `proof-worker` if desired).

Every worker assignment must be self-contained: project id, exact target name/signature/module path, the relevant prior lessons, the tool rule (proof-finder tools only), a cap of ~8 `math_python`/tool calls per hypothesis, and the instruction to persist results via `proof_submit_lemma` / `proof_record_attempt` / `proof_write_manuscript` before returning. Use plain identifiers (`D_K`, not LaTeX braces).

Each round: `proof_status`, compute the frontier (Phase A: manuscript statuses + referee reports; Phase B: set of open true leaves and their statements), dispatch, then compare the frontier afterwards to track the stall streak.

### Phase A: research (default start)

Goal: a complete, gap-free human-readable proof manuscript that survives an adversarial referee before any bulk Lean work.
- One wave per round of workers on genuinely orthogonal lenses (algebraic/number-theoretic, analytic/spectral, combinatorial/extremal, constructive) or on specific referee gaps. Each runs 1–2 `lean_search` probes so the architecture matches what Mathlib provides, and stress-tests its critical bridge in `math_python` on small/relaxed cases before writing anything up.
- Falsification track (when ≥2 workers): reserve one slot as Counterexample Hunter on the negation of the root theorem, searching inside the tightest proved structural restrictions (never blind brute force). UNSAT cores and thresholds go to `proof_record_attempt(outcome='partial')`. A real counterexample: verify every defining equation in exact arithmetic, formalize `src/Lemmas/Disproof.lean` (may `import Challenge`), and call `proof_submit_disproof`.
- Living manuscripts: at most 2 in `drafting` (the tool enforces it). Revise in place with `manuscript_id`; retire the weaker with `supersede_manuscript_id`. `status='under_review'` only when complete from `Challenge.lean` hypotheses to Q.E.D., with `critical_bridge` named and a Mathlib-grounded Lean blueprint outline.
- One settled-foundations worker may formalize 100%-settled preliminaries in Lean; nobody grinds Lean helpers for an unproved bridge.
- Referee: whenever a manuscript is `under_review`, dispatch `proof-referee` (zero context: project id + manuscript id only). It must try to break every bridge and constant in `math_python` and call `proof_review_manuscript` with `approved` only if airtight, else `needs_revision` (concrete gaps) or `refuted` (counterexample/fatal obstruction).
- Challenger (when a cross-model `proof-worker` override is set, alternate rounds): a fresh worker that challenges hidden assumptions of the stuck drafts instead of tweaking them.
- Portfolio audit (every 12th round with no manuscript ever reaching review): prune drafts to ≤2 with a kill list, or harvest the sharpest proved intermediate theorem as a new scoped `proof_propose_challenge`, or promote a complete candidate.
- Literature (non-blind only): workers may scout papers via `web_search`/`read`, verifying every quantitative claim independently.

### Phase B: formalization (after a manuscript is approved)

- First action when the DAG is just the root: `proof_compile_blueprint(project_id, modules=[...], main_code=...)` translating the approved manuscript's blueprint into the full multi-layer module tree.
- Then each round dispatch workers on distinct open modules across all layers at once (intermediate modules compile against their children's stub signatures; `proof_submit_lemma` serializes `lake build`).
- Blueprint-first when stalled (stall streak ≥2 or a leaf with ≥12 attempts): stop proving side lemmas. Workers each propose a complete end-to-end blueprint naming its critical bridge, falsify that bridge in `math_python` first, and formalize only survivors that close or strictly narrow the leaf. Clean falsification of 3–4 architectures beats 10 disconnected side lemmas.
- Escalation: if a genuine mathematical obstruction stalls a leaf for the plateau budget, send the failing targets back to Phase A: revise the approved manuscript to `needs_revision` with the exact Lean obstruction. Proved modules stay.
- When everything closes, run `proof_verify` (plain, then optionally paranoid) and report the result.

### Round summary

End each round with five bullets: what closed, structural progress, obstructions found, and the top two angles for the next round. Use these summaries (not worker transcripts) as the lead's memory.
