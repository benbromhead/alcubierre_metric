---
description: Show proof-finder projects, or one project's lemma DAG, manuscripts, campaign round and verification status
---

Call the proof-finder `proof_status` tool with `project_id` set to "$ARGUMENTS" if that is non-empty, otherwise with no arguments. Report compactly:

- No project given: one line per project with id, title, status, closed/total lemmas, and latest comparator status ("unverified" if none). If there are none, say how to start one (draft a Challenge.lean with the proof-finder skill).
- Project given: title, id, status; lemma counts (closed/total, open, working, disproved); latest comparator run (status, mode, exit code, kernels) or "not run"; then up to 12 lemmas as `[status] name (attempts=N, axioms=...)`; then every manuscript as `[status vN] #id title - referee_summary` (or "no manuscripts"). Also call `proof_campaign` with `action: "get"` and the same `project_id`: if there is a campaign, add one line with phase, blind or not, round `current_round`/`max_rounds`, `stall_streak`, and the latest round's summary.

Do not call any other tool.
