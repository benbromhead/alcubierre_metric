# Lean kernel of the 2D lemma (task #6, TwoD) — lean_check-clean in scratch, not kernel-replayed

## Verdict
- **The Kernel lemma K of local://swarm/twod.md is true as stated and machine-checked** [VERIFIED]: `TwoD.twod_kernel` below is K verbatim (identity ∧ sign). No restatement or weakening was needed.
- Also checked, same file: `TwoD.null_qi` (−∫φ'² ≤ ∫(r''/r)φ², the null QI for conformal vacua) and `TwoD.null_qi_window` (for L > 0: −(1/L)∫F'² ≤ ∫(r''/r)(x) F(x/L)² dx, the ANEC kernel: the bound → 0 as L → ∞).
- lean_check summary (command `mcp__proof_finder_proof_finder_lean_check`, scratch mode, no project_id, rel_path `src/Scratch_twod.lean`, targeted Mathlib imports):
  `{"rel_path":"src/Scratch_twod.lean","ok":true,"compiles":true,"error_count":0,"warning_count":0,"sorry_count":0,"diagnostics":["info 98:1: 'TwoD.twod_kernel' depends on axioms: [propext, Classical.choice, Quot.sound]","info 99:1: 'TwoD.null_qi_window' depends on axioms: [propext, Classical.choice, Quot.sound]"]}`
- Axioms line: `'TwoD.twod_kernel' depends on axioms: [propext, Classical.choice, Quot.sound]` (same for `TwoD.null_qi_window`, which uses `null_qi`, `kernel_nonneg`, `kernel_identity`).
- Draft recorded for operator review: `proof_propose_challenge` → **draft id `d-4faf061c`**, slug `twod-anec-kernel` (challenge = statement of `twod_kernel` ending `:= by sorry`; compiles with 1 sorry, 0 errors). `proof_create_project` was NOT called.
- **Label: lean_check-clean in scratch, not kernel-replayed.** No `proof_submit_lemma` / `lake build` / comparator run; per skill://proof-finder zero errors in `lean_check` is not an accepted proof.
- Not done: the independent `proof-referee` statement audit (skill Phase 0 step 4) — this worker cannot dispatch agents [OPEN, for the Referee].

## Statement audit
- Hypotheses: `ContDiff ℝ 2 r`, `∀ x, 0 < r x`, `ContDiff ℝ 1 φ`, `HasCompactSupport φ`. Conclusion: `∫ x, (deriv φ x ^ 2 + deriv (deriv r) x / r x * φ x ^ 2) = ∫ x, (deriv φ x - deriv r x / r x * φ x) ^ 2` and `0 ≤` the left side (Bochner integrals over ℝ, Lebesgue measure).
- No junk-value artefacts: r > 0 so no division by zero; both integrands are continuous with compact support, hence integrable (the proof shows it), so `∫` of a non-integrable function (= 0 in Mathlib) never occurs; `deriv` is applied only to differentiable functions.
- Vacuity (Lean `example`s in the file): (1) r = 2 + cos x, φ = smooth bump with φ 0 = 1 satisfy all hypotheses, with r''(0)/r(0) < 0, so the potential is not pointwise ≥ 0 and the inequality is not trivial; (2) the theorem applied to that instance; (3) `cos` fails `∀ x, 0 < r x`.
- The positivity hypothesis is needed [VERIFIED, `mcp__proof_finder_proof_finder_math_python @/tmp/twod_ne.py`, sympy]: for r = cos (r''/r = −1 a.e.), φ = cos²(πx/2a) on [−a,a] (C¹, compact support), ∫(φ'² + (r''/r)φ²) = π²/(4a) − 3a/4: output `a=1: 1.71740`, `a=2: -0.266299`, `a=3: -1.42753`, `a=6: -4.08877`. Script: `import sympy as sp; x=sp.symbols('x',real=True)` / `for a in (1,2,3,6): ph=sp.cos(sp.pi*x/(2*a))**2; print(a, sp.N(sp.integrate(sp.diff(ph,x)**2-ph**2,(x,-a,a)),6))`.
- Proof idea: φ'² + (r''/r)φ² = (φ' − (r'/r)φ)² + (φ² r'/r)'; the last term is the derivative of a C¹ compactly supported function, so its integral vanishes (`integral_eq_zero_of_hasDerivAt_of_integrable`).
- Dictionary to twod.md: x = λ (affine parameter), r = e^{w} = (dλ/du)^{1/2}, T_λλ^{vac} = (c/12π) r''/r; `null_qi_window` × c/12π is Theorem T for conformal vacua.

## Final Lean source (exactly the text checked above)
```lean
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Calculus.Deriv.Support
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
open MeasureTheory
namespace TwoD
/-- The second derivative of a C² function is continuous. -/
theorem continuous_deriv_deriv {r : ℝ → ℝ} (hr : ContDiff ℝ 2 r) : Continuous (deriv (deriv r)) :=
  (contDiff_succ_iff_deriv.mp
    (by simpa [one_add_one_eq_two] using hr : ContDiff ℝ ((1 : WithTop ℕ∞) + 1) r)).2.2.continuous_deriv_one
/-- Kernel identity (Jacobi / ground-state transform): `∫ (φ'² + (r''/r) φ²) = ∫ (φ' - (r'/r) φ)²`. -/
theorem kernel_identity (r φ : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x)
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    ∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2) =
      ∫ x, (deriv φ x - deriv r x / r x * φ x) ^ 2 := by
  have hr1 : Differentiable ℝ r := hr.differentiable (by norm_num)
  have hφ1 : Differentiable ℝ φ := hφ.differentiable (by norm_num)
  have cr := hr.continuous; have cφ := hφ.continuous; have cφ1 := hφ.continuous_deriv_one
  have cr1 : Continuous (deriv r) := hr.continuous_deriv (by norm_num)
  have cr2 := continuous_deriv_deriv hr
  have hne : ∀ x, r x ≠ 0 := fun x => (hpos x).ne'
  -- boundary function `F = φ² r'/r`, its derivative `F'`, and the square `S`
  set F : ℝ → ℝ := fun x => φ x ^ 2 * (deriv r x / r x) with hF
  set F' : ℝ → ℝ := fun x => 2 * φ x * deriv φ x * (deriv r x / r x)
      + φ x ^ 2 * ((deriv (deriv r) x * r x - deriv r x * deriv r x) / r x ^ 2) with hF'
  set S : ℝ → ℝ := fun x => (deriv φ x - deriv r x / r x * φ x) ^ 2 with hS
  have hderiv : ∀ x, HasDerivAt F (F' x) x := fun x => by
    have h1 : HasDerivAt (fun x => φ x ^ 2) (2 * φ x * deriv φ x) x := by
      convert (hφ1 x).hasDerivAt.mul (hφ1 x).hasDerivAt using 1
      · funext y; simp only [Pi.mul_apply]; ring
      · ring
    exact h1.mul ((hr.differentiable_deriv_two x).hasDerivAt.div (hr1 x).hasDerivAt (hne x))
  have cF : Continuous F := (cφ.pow 2).mul (cr1.div cr hne)
  have cF' : Continuous F' := (((continuous_const.mul cφ).mul cφ1).mul (cr1.div cr hne)).add
    ((cφ.pow 2).mul (((cr2.mul cr).sub (cr1.mul cr1)).div (cr.pow 2) fun x => pow_ne_zero 2 (hne x)))
  have sF : HasCompactSupport F := hc.mono' fun x hx => subset_tsupport _ fun h0 => hx (by simp [hF, h0])
  have sF' : HasCompactSupport F' := hc.mono' fun x hx => subset_tsupport _ fun h0 => hx (by simp [hF', h0])
  have sS : HasCompactSupport S := hc.mono' fun x hx => by
    by_contra hcon
    exact hx (by simp [hS, image_eq_zero_of_notMem_tsupport hcon,
      image_eq_zero_of_notMem_tsupport fun h => hcon (tsupport_deriv_subset h)])
  have iF' : Integrable F' := cF'.integrable_of_hasCompactSupport sF'
  have hzero : ∫ x, F' x = 0 :=
    integral_eq_zero_of_hasDerivAt_of_integrable hderiv iF' (cF.integrable_of_hasCompactSupport sF)
  have hpt : ∀ x, (deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2 = S x + F' x := fun x => by
    have := hne x; simp only [hS, hF']; field_simp; ring
  have iS : Integrable S := ((cφ1.sub ((cr1.div cr hne).mul cφ)).pow 2).integrable_of_hasCompactSupport sS
  simp_rw [hpt]; rw [integral_add iS iF', hzero, add_zero]
/-- The quadratic form `φ ↦ ∫ (φ'² + (r''/r) φ²)` is non-negative. -/
theorem kernel_nonneg (r φ : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x)
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    0 ≤ ∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2) := by
  rw [kernel_identity r φ hr hpos hφ hc]; exact integral_nonneg fun x => sq_nonneg _
/-- **Kernel lemma K of `twod.md`, exactly as stated there** (identity and sign). -/
theorem twod_kernel (r φ : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x)
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    (∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2) =
        ∫ x, (deriv φ x - deriv r x / r x * φ x) ^ 2) ∧
      0 ≤ ∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2) :=
  ⟨kernel_identity r φ hr hpos hφ hc, kernel_nonneg r φ hr hpos hφ hc⟩
/-- Null quantum inequality for conformal vacua (`x = λ`, `T_λλ = (c/12π) r''/r`): `-∫ φ'² ≤ ∫ (r''/r) φ²`. -/
theorem null_qi (r φ : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x)
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    -(∫ x, (deriv φ x) ^ 2) ≤ ∫ x, (deriv (deriv r) x / r x) * (φ x) ^ 2 := by
  have h := kernel_nonneg r φ hr hpos hφ hc
  have hne : ∀ x, r x ≠ 0 := fun x => (hpos x).ne'
  have s1 : HasCompactSupport fun x => (deriv φ x) ^ 2 := hc.mono' fun x hx => by
    by_contra hcon
    exact hx (by simp [image_eq_zero_of_notMem_tsupport fun h => hcon (tsupport_deriv_subset h)])
  have s2 : HasCompactSupport fun x => (deriv (deriv r) x / r x) * (φ x) ^ 2 :=
    hc.mono' fun x hx => subset_tsupport _ fun h0 => hx (by simp [h0])
  have i1 : Integrable fun x => (deriv φ x) ^ 2 :=
    (hφ.continuous_deriv_one.pow 2).integrable_of_hasCompactSupport s1
  have i2 : Integrable fun x => (deriv (deriv r) x / r x) * (φ x) ^ 2 :=
    (((continuous_deriv_deriv hr).div hr.continuous hne).mul (hφ.continuous.pow 2)).integrable_of_hasCompactSupport s2
  have hsum : ∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2)
      = (∫ x, (deriv φ x) ^ 2) + ∫ x, (deriv (deriv r) x / r x) * (φ x) ^ 2 := integral_add i1 i2
  linarith
/-- Window form (the ANEC kernel): with the window `F(x/L)` the negative part is at most
`(1/L) ∫ F'²`, which tends to `0` as `L → ∞`. -/
theorem null_qi_window (r F : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x)
    (hF : ContDiff ℝ 1 F) (hc : HasCompactSupport F) (L : ℝ) (hL : 0 < L) :
    -((1 / L) * ∫ x, (deriv F x) ^ 2) ≤ ∫ x, (deriv (deriv r) x / r x) * (F (x / L)) ^ 2 := by
  have hφ : ContDiff ℝ 1 fun x : ℝ => F (x / L) := hF.comp (contDiff_id.div_const L)
  have hcφ : HasCompactSupport fun x : ℝ => F (x / L) := by
    have := hc.comp_homeomorph (Homeomorph.mulRight₀ L⁻¹ (inv_ne_zero hL.ne'))
    simpa [Function.comp_def, div_eq_mul_inv] using this
  have hd : ∀ x, deriv (fun x : ℝ => F (x / L)) x = deriv F (x / L) * (1 / L) := fun x =>
    (((hF.differentiable (by norm_num)) (x / L)).hasDerivAt.comp x ((hasDerivAt_id x).div_const L)).deriv
  have key := null_qi r (fun x => F (x / L)) hr hpos hφ hcφ
  have hint : ∫ x, (deriv (fun x : ℝ => F (x / L)) x) ^ 2 = (1 / L) * ∫ x, (deriv F x) ^ 2 := by
    simp_rw [hd, mul_pow]
    rw [integral_mul_const, Measure.integral_comp_div (fun y => (deriv F y) ^ 2) L, abs_of_pos hL, smul_eq_mul]
    field_simp
  rw [hint] at key; exact key
#print axioms twod_kernel
#print axioms null_qi_window
/-! ### Vacuity audit -/
/-- Hypotheses are jointly satisfiable with `φ ≢ 0` and a potential `r''/r` that is negative somewhere. -/
example : ∃ r φ : ℝ → ℝ, ContDiff ℝ 2 r ∧ (∀ x, 0 < r x) ∧ ContDiff ℝ 1 φ ∧ HasCompactSupport φ ∧
    φ 0 = 1 ∧ deriv (deriv r) 0 / r 0 < 0 := by
  let f : ContDiffBump (0 : ℝ) := ⟨1, 2, one_pos, one_lt_two⟩
  refine ⟨fun x => 2 + Real.cos x, f, contDiff_const.add Real.contDiff_cos,
    fun x => by linarith [Real.neg_one_le_cos x], f.contDiff, f.hasCompactSupport,
    f.one_of_mem_closedBall (Metric.mem_closedBall_self f.rIn_pos.le), ?_⟩
  have h1 : deriv (fun x : ℝ => 2 + Real.cos x) = fun x => -Real.sin x := by funext x; simp
  rw [h1]; simp; norm_num
/-- The theorem applies to that instance (conclusion is not vacuous). -/
example (f : ContDiffBump (0 : ℝ)) : 0 ≤ ∫ x, ((deriv f x) ^ 2 +
    (deriv (deriv fun y : ℝ => 2 + Real.cos y) x / (2 + Real.cos x)) * (f x) ^ 2) :=
  kernel_nonneg (fun y => 2 + Real.cos y) f (contDiff_const.add Real.contDiff_cos)
    (fun x => by linarith [Real.neg_one_le_cos x]) f.contDiff f.hasCompactSupport
/-- Non-example: a sign-changing `r` such as `cos` fails the positivity hypothesis. -/
example : ¬ ∀ x : ℝ, 0 < Real.cos x := fun h => by have := h Real.pi; norm_num [Real.cos_pi] at this
end TwoD
```
