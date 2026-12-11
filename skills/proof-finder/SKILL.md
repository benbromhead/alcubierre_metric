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
| `math_python` | Python in a bwrap sandbox: no network, no host files (`sympy`, `numpy`, `mpmath`, `z3` when installed). Refuses to run when bwrap is unusable |
| `proof_propose_challenge` | Record a compile-checked candidate `Challenge.lean` draft |
| `proof_create_project` | Lock `Challenge.lean` by SHA-256, create workspace + ledger (refuses an existing id) |
| `proof_status` | List projects, DAG/manuscripts/attempts, one lemma, one manuscript, or a project file |
| `proof_write_manuscript` / `proof_review_manuscript` | Phase A informal proof + adversarial verdict |
| `proof_compile_blueprint` | Phase B: stub 10–120 modules + `src/Main.lean` in one call |
| `proof_decompose` | Split an open lemma into 2–6 child stubs and compile the parent skeleton |
| `proof_record_attempt` | Log a dead end / partial result with its lesson |
| `proof_submit_lemma` | `lake build` + axiom audit + kernel replay of the built declaration; promotes only if clean |
| `proof_submit_disproof` | Kernel-checked contradiction bridge for a counterexample |
| `proof_verify` | Start/poll `lake comparator` (`plain` or `paranoid`) |
| `proof_campaign` | Persist / read campaign state (blind flag, phase, round summaries, stall streak) |

## Ground rules

- Do all Lean, Mathlib, and numeric work through these tools. Do NOT run `lean`, `lake`, `rg`, `bwrap`, or `python` via `bash`/`eval`, and do NOT write probe `.lean` files. Read project files with `proof_status(project_id=..., file=...)`, not host paths.
- Never edit `Challenge.lean`, `comparator.json`, `lakefile.toml`, `lean-toolchain`, or `lake-manifest.json`, by any means including Lean code (`proof_verify` refuses a project whose build files changed). Lean code is for proofs: no `IO`/`run_cmd` side effects.
- Zero errors in `lean_check` is not a proof. A lemma counts only when `proof_submit_lemma` returns `accepted: true`: that module's declaration of that name builds, is sorry-free, uses only `propext`, `Classical.choice`, `Quot.sound`, and passed a kernel replay. It does NOT check the statement, so keep each registered statement exactly as it is. The root theorem is verified only when `proof_verify` returns `verification.status: "accepted"` with `verification.exit_code: 0`.
- A module with an accepted proof changes only through `proof_submit_lemma` for that lemma; `lean_check(save=true)`, `proof_decompose(parent_code)` and blueprint `main_code` refuse to overwrite it, and a rejected resubmission leaves the proved file in place.
- Two lemmas need names that differ in their ASCII characters (`step_1`/`step_2`, not `step₁`/`step₂`) and their own module each; the tools refuse a clash.
- Never refuse to attack an open conjecture, and never log a leaf `stalled` without concrete Lean attempts and divergent strategies.
- No finite-range peeling on infinite domains: never split `∀ x ≥ B, P x` into a checked window plus a shifted residual (or case tables) unless a proved theorem already bounds the problem to a concrete finite threshold. Keep helper lemmas flat under the active target; no `residual_1 → residual_2 → …` spines.
- Record every failed or stalled strategy with `proof_record_attempt(project_id, lemma, strategy, outcome, lesson, worker_id, model)` (concrete obstruction in `lesson`) so later workers skip it. Use `strategy_refuted`/`partial` for killed approaches. `disproved` is an unverified claim that marks a helper lemma false (no Lean proof is checked); it never applies to a root theorem (root disproofs go through `proof_submit_disproof`).
- One omp session per project: tool calls are serialized per project inside one session only.

## Setup

If a tool reports the Mathlib base workspace is missing, ask the user first (about 7 GB download plus the 3 GB toolchain, many minutes, needs `elan` on PATH or `~/.elan/bin`), then `proof_setup()` and poll `proof_setup(status_only=true)` until `ready` is true. It failed when `setup.ok` is false (report `setup.message`; calling `proof_setup()` again resumes). `seed_from=<path>` hardlinks from an existing built Mathlib checkout instead.

## Phase 0: drafting `Challenge.lean` with the user

1. Clarify the math: ambient types (`ℕ`/`ℤ`/`ℝ`, `Finset` vs `Set`), quantifiers, non-degeneracy (`0 < n`, nonempty, distinct), proof vs counterexample search. Ask concrete questions when a detail changes the statement.
2. Ground names with `lean_search(query=...)` and type-check with `lean_check(code=...)`, both without `project_id`.
3. Audit vacuity: inside `lean_check`, add `example`s showing the hypotheses are satisfiable, a non-example fails them, and side conditions matter (watch `ℕ` truncated subtraction, `Fin 0`, division by zero = 0).
4. Independent statement audit: dispatch `proof-referee` with only the `Challenge.lean` text. It restates the theorem in plain English, flags vacuous or trivial readings, and runs `plausible` on the statement and on each variant with one hypothesis dropped. Any mismatch with the user's intent goes back to step 1.
5. `proof_propose_challenge(slug, title, challenge_code, plain_english, checks_summary, description, blind)` records the compile-checked draft. Show the user the statement, plain-English reading, and checks, then use `ask` to get approval: lock and start proving / lock only / request changes, plus whether the campaign is blind.
6. On approval call `proof_create_project(project_id=<slug>, title, description, challenge_code)` with the approved code. Only call it without a proposal step when the user explicitly asks to lock directly. A locked statement cannot be revised: a changed statement is a new project id.

## Single-lemma worker loop

1. `proof_status(project_id=...)`; then `proof_status(project_id=..., lemma='<name>')` for the target's source and every prior attempt's `strategy`/`lesson`.
2. `lean_search(project_id=..., query=...)` before guessing names; use the targeted `import Mathlib....` lines it returns (much faster than `import Mathlib`). Non-blind workers may also put `#leansearch "natural-language query."` or `#loogle <pattern>` in a `lean_check` (they call web services: at most 3 queries per 30 s, never in blind mode).
3. Iterate: `lean_check(project_id=..., rel_path=..., code=...)`; `lean_goal(..., line, col, include_hover=true)` at a `sorry` or failing tactic. Always pass a `rel_path` unique to your assignment (the lemma's own module, or `src/Scratch_<target>.lean` in scratch mode): checks of one file run one at a time.
   - Automation first: at each goal try `try?`, `exact?`, `apply?`, then `grind`, `omega`, `positivity`, `nlinarith [...]`, `norm_num`, `decide`, `aesop`; paste only what Lean prints.
   - Sorry-skeleton repair: on failure, replace each failing step with `sorry` until the skeleton compiles, then close the sorries one at a time. Never regenerate a whole proof to fix one step.
4. Decompose cleanly: `proof_decompose(project_id, parent_lemma, sublemmas=[{name, statement}, ...], parent_code)` builds stubs under `src/Lemmas/<Name>.lean` so `parent_code` importing them compiles in one call. If a helper is false, say why in `proof_record_attempt(..., outcome="disproved")` on that helper; this is your claim, not a checked proof, so include the counterexample in `lesson`.
5. Promote with `proof_submit_lemma(project_id, lemma, code)` once `lean_check` shows `error_count == 0` and `sorry_count == 0`. The declaration must be public and carry exactly the lemma's name.
6. When the root theorem in `src/Main.lean` is promoted: `proof_verify(project_id, mode="plain", wait_seconds=35)`, then poll `proof_verify(project_id, verification_id=<id>)` until `verification.status` is no longer `running`. `accepted` (exit code 0) is the only pass; `rejected` (exit 1) is a bad proof; `error` means the comparator could not run. After a rejection, never re-run `proof_verify` on an unchanged `src/Main.lean`. `mode="paranoid"` adds every bundled checker.
7. Before returning, persist everything (submitted lemmas, recorded attempts). Work not in the ledger is lost.

## Campaigns (replaces Hermes Kanban rounds)

The main session is the campaign lead. Each round is one parallel `task` batch of fresh-context workers; workers share progress only through the ledger (proved lemmas, attempts, manuscripts), and the lead keeps only round summaries. Before round 1, confirm the budget with the user (defaults: 6 rounds, 4 workers per round, plateau after 2 unchanged rounds; which models run workers, formalizers and referee) and record it with `proof_campaign(action="start", project_id, blind, phase, max_rounds, workers_per_round, plateau_rounds)`. Stop when `proof_verify` accepts, a disproof is accepted, the round budget is spent, or the user stops it.

Resuming (new session, restart, or after compaction): `proof_campaign(action="get", project_id)` returns the blind flag, phase, current round, every round summary and `stall_streak`; continue from there instead of starting over.

Agents (shipped with this plugin):
- `proof-worker`: Phase A proving/research worker with literature access (`read`, `web_search`).
- `proof-formalizer`: Phase B Lean formalization worker (same tools); a separate agent so the user can route it to another model.
- `proof-worker-blind`: no built-in tools and no MCP server other than proof-finder. Use for every worker and referee when the user chose blind mode, and leave the project description out of their assignments. Lean code is not sandboxed, so staying offline inside Lean (`#eval`, `IO`, `#leansearch`) is a rule in the agent's prompt, not a barrier.
- `proof-referee`: adversarial manuscript referee and Phase 0 statement auditor (same isolation as the blind worker).
- Per-agent models: the user sets `task.agentModelOverrides: { proof-referee: <provider/model>, proof-formalizer: <provider/model>, proof-worker: <provider/model> }`.

Every worker assignment must be self-contained: project id, exact target name/signature/module path, the relevant prior lessons, the tool rule (proof-finder tools only), a `rel_path` of its own for scratch checks, a cap of ~8 `math_python`/tool calls per hypothesis, and the instruction to persist results via `proof_submit_lemma` / `proof_record_attempt` / `proof_write_manuscript` before returning. Use plain identifiers (`D_K`, not LaTeX braces).

Each round: `proof_status`, compute the frontier (Phase A: manuscript statuses + referee reports; Phase B: set of open true leaves and their statements), dispatch, then compute the frontier again and record the round with `proof_campaign(action="round", project_id, round_num, summary, frontier_before, frontier_after)`. An unchanged frontier is a stalled round; `stall_streak` in the reply counts them.

### Phase A: research (default start)

Goal: a complete, gap-free human-readable proof manuscript that survives an adversarial referee before any bulk Lean work.
- One wave per round of workers on genuinely orthogonal lenses (algebraic/number-theoretic, analytic/spectral, combinatorial/extremal, constructive) or on specific referee gaps. Each runs 1–2 `lean_search` probes so the architecture matches what Mathlib provides, and stress-tests its critical bridge in `math_python` on small/relaxed cases before writing anything up.
- Falsification track (when ≥2 workers): reserve one slot as Counterexample Hunter on the negation of the root theorem, searching inside the tightest proved structural restrictions (never blind brute force). UNSAT cores and thresholds go to `proof_record_attempt(outcome='partial')`. A real counterexample: verify every defining equation in exact arithmetic, then `proof_submit_disproof(project_id, code, disproof_theorem)`, where `code` is the whole `src/Lemmas/Disproof.lean` (may `import Challenge`) and `disproof_theorem` names a theorem in it of type `¬ <the Challenge statement>`.
- Living manuscripts: `proof_write_manuscript(project_id, title, body_markdown, status, architecture, critical_bridge)`. Always pass `status`: `drafting` until the manuscript is complete (the default is `under_review`, which sends it to the referee). At most 2 manuscripts may be in `drafting`; a third, or a revision back into `drafting` beyond that, is refused. Revise in place with `manuscript_id`; retire the weaker with `supersede_manuscript_id`. `status='under_review'` only when complete from `Challenge.lean` hypotheses to Q.E.D., with `critical_bridge` named and a Mathlib-grounded Lean blueprint outline.
- One settled-foundations worker may formalize 100%-settled preliminaries in Lean; nobody grinds Lean helpers for an unproved bridge.
- Referee: whenever a manuscript is `under_review`, dispatch `proof-referee` (zero context: project id + manuscript id only). It must try to break every bridge and constant in `math_python` and call `proof_review_manuscript(project_id, manuscript_id, verdict, referee_report, referee_model)` with `approved` only if airtight, else `needs_revision` (concrete gaps) or `refuted` (counterexample/fatal obstruction). Only an `under_review` manuscript can be reviewed; a revised one must be set back to `under_review` first.
- Challenger (only if the user said a cross-model `proof-worker` override is set; alternate rounds): a fresh worker that challenges hidden assumptions of the stuck drafts instead of tweaking them.
- Portfolio audit (after 3 rounds with no manuscript under review): prune drafts to ≤2 with a kill list, or harvest the sharpest proved intermediate theorem as a new scoped `proof_propose_challenge`, or promote a complete candidate.
- Literature (non-blind only): workers may scout papers via `web_search`/`read`, verifying every quantitative claim independently.

### Phase B: formalization (after a manuscript is approved)

- An approved review moves a running research-phase campaign to `formalize` (see `proof_campaign(action="get")`).
- First action when the DAG is just the root: `proof_compile_blueprint(project_id, modules=[{name, statement, imports, depends_on}, ...], main_code=...)` translating the approved manuscript's blueprint into the full multi-layer module tree. The root theorem is not a module entry: its wiring is `main_code` (the whole `src/Main.lean`).
- Then each round dispatch `proof-formalizer` workers (`proof-worker-blind` in blind mode) on distinct open modules across all layers at once (intermediate modules compile against their children's stub signatures; submissions of one project run one at a time).
- Blueprint-first when stalled (stall streak ≥2 or a leaf with ≥12 attempts): stop proving side lemmas. Workers each propose a complete end-to-end blueprint naming its critical bridge, falsify that bridge in `math_python` first, and formalize only survivors that close or strictly narrow the leaf. Clean falsification of 3–4 architectures beats 10 disconnected side lemmas.
- Escalation: if a genuine mathematical obstruction stalls a leaf for the plateau budget, send the failing targets back to Phase A (`proof_campaign(action="round", ..., phase="research")`): write a revised manuscript version with the exact Lean obstruction and put it `under_review` again. Proved modules stay.
- When everything closes, run `proof_verify` (plain, then optionally paranoid) and report `verification.status` / `verification.exit_code`.

### Round summary

End each round with five bullets: what closed, structural progress, obstructions found, and the top two angles for the next round. Store them as the round's `summary` in `proof_campaign`; these summaries (not worker transcripts) are the lead's memory.
