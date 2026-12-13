# Inspecting and replaying a Lean proof

[All projects and comparator receipts](proofs/README.md) · [Claim register](../DISCOVERIES.md)

Find the project slug or verification number from the register in the index. Read `Challenge.lean`
first: its definitions, assumptions and quantifiers are what the comparator checked. The challenge
is a specification, not the proof. Read `src/Main.lean` and follow its local imports under `src/`.
`comparator.json` identifies the target declarations and permitted axioms. A check of one root does
not certify a whole paper, a physical interpretation, or an agent's calculation.

## Replay one project

Use a fresh checkout on Linux with [elan](https://github.com/leanprover/elan), Git, `bubblewrap`
and working unprivileged user namespaces. Use an isolated machine or VM: retrieving and building
Lean dependencies can execute code. Allow space for the toolchain and Mathlib. No swarm database,
proof-finder installation or private credentials are required. From the repository root:

```sh
cd research/proofs/anec-m2-iff
sha256sum -c SHA256SUMS
elan toolchain install "$(cat lean-toolchain)"
export PATH="$(lean --print-prefix)/bin:$PATH"
export RUST_MIN_STACK=134217728
ulimit -s unlimited
lake exe cache get
git -C .lake/packages/mathlib rev-parse HEAD
lake comparator --config "$PWD/comparator.json"
```

Compare the checkout revision with `mathlib_head_at_export` in `receipts.json` and Mathlib's `rev`
in `lake-manifest.json`. Do not update the manifest. If replaying a **paranoid** receipt, add
`--paranoid` to the comparator command. Check the exit status (0 means accepted), not just build
messages. A build of `Main` alone does not compare it to `Challenge`. Record the repository commit,
toolchain, actual revisions, mode, status and any warnings when reporting a replay.

## What the archive establishes

- `receipts.json` contains selected fields from successful local verification records, not signed
  attestations. Times are Unix seconds. Kernel names are reported from output; the verdict is based
  on the recorded exit status. Each receipt binds the challenge and Main file by SHA-256. The
  ordered `sha256` map and `SHA256SUMS` cover the exported inputs, **not** a historical hash of
  every imported file. `src/Statements.lean` is also included as a Lake library root.
- For the first eight projects (runs 1–16), the original per-run configuration and build integrity
  sidecars were unavailable. Their comparator configuration is reconstructed from the registered
  targets and standard policy. For later projects the configuration is checked against each run
  file and the three build files against the stored sidecar. No workspace scratch files, caches,
  raw logs, private paths or failed submissions are part of the archive.
- The initial export uses Lean 4.35.0. The manifest's Mathlib `inputRev` is `v4.35.0`; the Lake file
  requests the full commit `56a005855ea17e0b0958f73ec801ae140b0a1679`. The manifest's resolved `rev`
  and observed checkout HEAD agree with that commit. Historical runs emitted a manifest warning.
  The export checks today's HEAD, not the historical package contents or build cache. The manifest
  lists the resolved revisions of transitive dependencies. No fresh independent replay is claimed.
- [Receipt 155](proofs/anec-effective-coupling-wide2/receipts.json) binds the split proof, **not**
  the failed monolithic submission. See [the register](../DISCOVERIES.md) for that distinction and
  the earlier aggregate digest. The ordered revision history of the public files starts at backfill.

## Hourly publication

The [watcher](watch_discoveries.py) runs the [exporter](publish_proofs.py) before deciding whether
there is anything to review. It uses the local board and register, not links in this archive, to
associate project IDs with qualified theorem names, receipt numbers or hashes. Only accepted, exit-zero comparator results
are eligible. Missing evidence stays pending; a helper, manuscript or running verification is not
an accepted root. If a new project's inputs contain a private path or credential, the exporter
withholds that whole project, logs the slug locally and retries next scan. It does not redact
the certified files or block other new projects. A different accepted solution under an existing
slug requires manual revision reconciliation. The watcher rejects changes to published source bytes and verifies the proposed
Git tree before pushing. Install both Python scripts together beside each other (Python 3.11+).
