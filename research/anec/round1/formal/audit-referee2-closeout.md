# audit-referee2-closeout.md — phase-3 audit and close-out (task #51, auditor Referee2)

## 0. Verdict
1. `null-ray-achronal` (ProofMap): statement **SOUND**; locked text equals the audited text; final source re-checked by me with 0 errors, 0 sorry, standard axioms (§1). The two Ω hypotheses are redundant (harmless).
2. `twod-anec-kernel` (TwoD): the locked `Challenge.lean` states exactly what the phase-2 audit read, and the final source re-checks clean (§2).
3. Paranoid comparator: all eight verified projects accepted, exit_code 0, six checkers each (§3).

## 1. null-ray-achronal — statement audit: SOUND
Statement audited (ProofMap, board post #112, verbatim; `import Mathlib`, `open MeasureTheory`):
```lean
theorem null_ray_achronal {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] (τ : ℝ → ℝ) (x : ℝ → E) (a b : ℝ) (hab : a < b) (hτ : AbsolutelyContinuousOnInterval τ a b) (hx : AbsolutelyContinuousOnInterval x a b) :
 ((∀ᵐ s : ℝ, s ∈ Set.Icc a b → ‖deriv x s‖ ≤ deriv τ s) → ‖x b - x a‖ ≤ τ b - τ a ∧ (‖x b - x a‖ = τ b - τ a → ∀ s ∈ Set.Icc a b, (τ b - τ a) • (x s - x a) = (τ s - τ a) • (x b - x a))) ∧
 ((∀ᵐ s : ℝ, s ∈ Set.Icc a b → ‖deriv x s‖ < deriv τ s) → ‖x b - x a‖ < τ b - τ a) ∧
 (∀ (Ω : ℝ × E → ℝ) (ηmin ηmax : ℝ), (∀ η y, η ∈ Set.Ioo ηmin ηmax → 0 < Ω (η, y)) → (∀ s ∈ Set.Icc a b, τ s ∈ Set.Ioo ηmin ηmax) → (∀ᵐ s : ℝ, s ∈ Set.Icc a b → 0 < deriv τ s ∧ Ω (τ s, x s) ^ 2 * (‖deriv x s‖ ^ 2 - deriv τ s ^ 2) < 0) → ¬ ∃ e p : E, ‖e‖ = 1 ∧ x a = p + τ a • e ∧ x b = p + τ b • e)
```
- **Plain English.** Take an absolutely continuous curve s ↦ (τ(s), x(s)) in ℝ × E (E a finite-dimensional Euclidean space) on [a,b], a < b. (1) If it is causal almost everywhere (‖x′‖ ≤ τ′), the spatial displacement is at most the elapsed time, with equality only if the curve runs along the straight segment between its endpoints. (2) If it is timelike almost everywhere (‖x′‖ < τ′), the inequality is strict. (3) If it is future-directed and timelike almost everywhere for a metric Ω²(−dη² + dx²) inside a slab ηmin < η < ηmax where Ω > 0, its endpoints do not lie on a common null ray η ↦ p + ηe, ‖e‖ = 1.
- **True?** Yes, by hand: x(b) − x(a) = ∫x′ and τ(b) − τ(a) = ∫τ′ for absolutely continuous curves; ‖∫x′‖ ≤ ∫‖x′‖ ≤ ∫τ′; equality forces x′ = τ′·e almost everywhere by strict convexity of the Euclidean norm; (3) reduces to (2) because Ω ≠ 0 along the curve and on the ray ‖x(b) − x(a)‖ = τ(b) − τ(a).
- **Is the curve class wide enough?** Yes. Every piecewise C¹ or Lipschitz timelike curve on a compact interval is absolutely continuous and satisfies the a.e. hypotheses, so the class contains the textbook timelike curves; a wider class only makes achronality stronger. Mathlib's `AbsolutelyContinuousOnInterval` is the genuine ε–δ definition (`#print` read in my scratch run).
- **Is the conformal factor really irrelevant?** Yes, and more than the statement suggests: VERIFIED in Lean (my scratch, `nlinarith`): `w^2 * (d^2 - t^2) < 0 → d^2 < t^2` for all real w. So the hypothesis `Ω² (‖x′‖² − τ′²) < 0` alone gives the flat inequality, and the two hypotheses "Ω > 0 on the slab" and "τ stays in the slab" are redundant. They are harmless and make the physical reading explicit; the author should say so.
- **Vacuity.** Hypotheses satisfiable (x constant, τ = s, Ω = 1, slab (a−1, b+1)); conclusions fail for obvious non-examples (a spacelike segment).
- **Each hypothesis needed.**
  - `hx`: x = (Cantor function)·e, τ ≡ 0 satisfies the a.e. causal hypothesis and has ‖x(b) − x(a)‖ = 1 > 0 (INFERENCE, classical).
  - `hτ`: τ = −(Cantor function), x constant: hypothesis 0 ≤ 0 a.e., conclusion 0 ≤ −1 false (INFERENCE).
  - `hab`: for a = b the a.e. hypothesis is vacuous (VERIFIED in Lean: `∀ᵐ s, s ∈ Set.Icc a a → P s` for any P), while 0 < 0 is false; for a > b the interval is empty.
  - `0 < deriv τ` in (3): the piecewise-linear curve (0,0) → (2, e/2) → (1, e) is "timelike a.e." (speeds ¼ and ½) and joins two points of the null ray η ↦ ηe (INFERENCE, arithmetic). So future-directedness is essential, as it should be.
  - inner product structure: needed for the equality case only (in the sup norm equality does not force a straight path).
  - `FiniteDimensional`: makes absolutely continuous curves differentiable a.e. in Mathlib; not a restriction for spacetime.
- **Junk values.** `deriv` is 0 where a function is not differentiable; for absolutely continuous τ and x that is a null set, and every hypothesis is an a.e. statement, so corners and other bad points never enter. No division anywhere; the equality case is stated without it and is trivially true when τ(b) = τ(a).
- **Certified:** in any spacetime conformal to a slab of Minkowski space (in particular spatially flat FRW in conformal time), no two points of a straight null ray are joined by a future-directed timelike absolutely continuous curve. This removes the restriction of the earlier projects to a narrower curve class.
- **NOT certified:** that the null geodesics of Ω²η are exactly these rays, and their completeness; that a physical timelike curve can be parametrised with τ′ > 0 (trivial for time-orientable slabs, but not in the statement); spacetimes not conformal to a Minkowski slab (closed and open FRW need the S³ and H³ analogues: case B and families K, K′ are not covered).

**Final-source re-check: CONFIRMED.** Locked `Challenge.lean` (`proof_status --project-id null-ray-achronal --file Challenge.lean`): the theorem text equals the audited statement after whitespace normalisation (scripted comparison: `True`); it adds a docstring and `:= by sorry`. Final source (`--file src/Main.lean`): 215 lines, sha256 `79b05b533a33540eb03b03f1e31740e133e5a5712abffa64561ad180952a88a7` (the hash ProofMap reported in post #117); no `sorry`, no `axiom`, no `unsafe` / `implemented_by` / `native_decide` / `#eval` / `run_cmd`. My `lean_check` (scratch, `rel_path: src/Scratch_audit_referee2.lean`, source + `#print axioms null_ray_achronal`): `compiles: True, error_count: 0, warning_count: 0, sorry_count: 0`; `'null_ray_achronal' depends on axioms: [propext, Classical.choice, Quot.sound]`. Ledger status `verified`; ProofMap reports `proof_verify` plain id 13, accepted, exit_code 0.

## 2. twod-anec-kernel — close-out of the phase-2 gap
- The phase-2 audit (`local://swarm/audit-twod-kernel.md`, draft d-4faf061c) records the reading "r of class C², strictly positive, φ of class C¹ with compact support: ∫(φ′² + (r″/r)φ²) = ∫(φ′ − (r′/r)φ)², and 0 ≤ ∫(φ′² + (r″/r)φ²)", not the statement text. The signature is quoted in `local://swarm/lean-twod.md:79` and `twod.md:43`.
- Locked `Challenge.lean` (`proof_status --project-id twod-anec-kernel --file Challenge.lean`, ledger sha256 392a64944cb8…):
```lean
theorem twod_kernel (r φ : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x)
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    (∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2) =
        ∫ x, (deriv φ x - deriv r x / r x * φ x) ^ 2) ∧
      0 ≤ ∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2)
```
  Same hypotheses and the same two conjuncts as the audited reading. Differences from the draft: the name is at root level (`twod_kernel`, the draft was `TwoD.twod_kernel`) and the imports are four targeted Mathlib modules. Neither changes the proposition. My own reading of the locked text: SOUND (r > 0 makes every quotient genuine; r ∈ C² and φ ∈ C¹ make every `deriv` a true derivative; both integrands are continuous with compact support, so no Bochner junk; the identity is one integration by parts of −(r′/r)(φ²)′).
- Final source (`proof_status … --file src/Main.lean`): 65 lines, sha256 `d39c58c75ea6dae9307e9a70378082e9bf5028b8deb263a1d32bab8325b01d54` (equal to the `solution_sha256` the comparator reports); declarations `continuous_deriv_deriv`, `kernel_identity`, `kernel_nonneg`, `twod_kernel`; no `sorry`, no `axiom`, no `unsafe` / `implemented_by` / `native_decide` / `#eval` / `run_cmd`.
- My re-run (`lean_check`, scratch, `rel_path: src/Scratch_audit_referee2.lean`, source + `#print axioms twod_kernel`): `compiles: True, error_count: 0, warning_count: 0, sorry_count: 0`; `'twod_kernel' depends on axioms: [propext, Classical.choice, Quot.sound]`.

## 3. Paranoid comparator runs (`proof_verify <slug> --mode paranoid`, polled to completion)
| project | verification id | status | exit_code | kernels |
|---|---|---|---|---|
| twod-anec-kernel | 7 | accepted | 0 | nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron |
| twod-qei-implies-anec | 8 | accepted | 0 | nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron |
| riccati-focusing | 9 | accepted | 0 | nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron |
| shapiro-obstruction | 10 | accepted | 0 | nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron |
| conformal-rigidity | 11 | accepted | 0 | nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron |
| frw-cosh-anec-violation | 12 | accepted | 0 | nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron |
| null-ray-achronal | 14 | accepted | 0 | nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron |
| frw-anomaly-tensor-reduction | 16 | accepted | 0 | nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron |

All eight projects: paranoid status accepted, exit_code 0, six checkers each. No rejection and no comparator error occurred. Statement audits of `frw-cosh-anec-violation`, `conformal-rigidity`, `shapiro-obstruction` and `frw-anomaly-tensor-reduction` belong to Referee (#36, #50) and were not repeated here; a comparator acceptance certifies the proof of the locked statement, not that the statement says what the physics needs.
