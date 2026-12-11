---
description: Show proof-finder projects, or one project's lemma DAG and verification status
---

Call the proof-finder `proof_status` tool with `project_id` set to "$ARGUMENTS" if that is non-empty, otherwise with no arguments. Report compactly:

- No project given: one line per project with id, title, status, closed/total lemmas, and latest comparator status ("unverified" if none). If there are none, say how to start one (draft a Challenge.lean with the proof-finder skill).
- Project given: title, id, status; lemma counts (closed/total, open, working, disproved); latest comparator run (status, mode, kernels) or "not run"; then up to 12 lemmas as `[status] name (attempts=N, axioms=...)`.

Do not call any other tool.
