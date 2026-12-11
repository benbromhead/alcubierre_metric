# Statement audit of Lean draft d-4faf061c (twod-anec-kernel)

Source: independent `proof-referee` agent `StatementAudit` (saw only the statement, not TwoD's proof); recorded here by the coordinator from its final report. Scratch mode only; nothing locked, not kernel-replayed.

**Verdict: SOUND.** Statement matches the intended meaning, is not vacuous, and the auditor independently proved it sorry-free in scratch (`#print axioms TwoD.twod_kernel` -> `[propext, Classical.choice, Quot.sound]`, sorry_count 0).

## Reading
For r : R -> R of class C^2 and strictly positive, and phi : R -> R of class C^1 with compact support:
int (phi'^2 + (r''/r) phi^2) dx = int (phi' - (r'/r) phi)^2 dx, and 0 <= int (phi'^2 + (r''/r) phi^2) dx.
Both integrands are continuous with compact support under the hypotheses, so both Bochner integrals are genuine (not Lean's junk 0 for non-integrable functions). Parse confirmed by an `Iff.rfl` check against the fully parenthesised form.

## Vacuity
- Satisfiable: r = 1, phi = 0; r = exp non-constant (compiled).
- Non-trivial numeric instances, phi = (1-x^2)^2 on [-1,1]: LHS = RHS = 3.25079365079365 (r = e^x), 3.94167293362717 (r = 1+x^2), 0.782374592750901 (r = 2+cos 3x).
- Second conjunct is redundant given the first (harmless).

## Each hypothesis is needed (counterexamples checked in math_python)
| Dropped | Counterexample | Result |
|---|---|---|
| r in C^2 (C^1 only) | r' = Cantor function, phi = (1-(x/3)^2)^2 | equality fails: RHS - LHS = 0.74285578 |
| r > 0 | r = cos, phi = (1-(x/10)^2)^2 | LHS = -7.883; RHS integrand non-integrable (Lean RHS = 0); both conjuncts fail |
| phi in C^1 | phi = indicator of [0,1], r = 2+cos x | LHS = -0.2944, RHS = 0.0368; both fail |
| compact support | r = phi = sqrt(1+2 ln cosh x) | LHS = 2.0, RHS = 0; equality fails |

`plausible` cannot test the statement (no `SampleableExt` for R -> R; hypotheses undecidable).

## Junk values
Under the hypotheses r x != 0 everywhere and every `deriv` is a genuine derivative (compiled `HasDerivAt` examples). The proof uses positivity only through r x != 0.
