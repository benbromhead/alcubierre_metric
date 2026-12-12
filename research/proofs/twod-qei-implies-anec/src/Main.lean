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
open Filter Topology in
/-- Window form of "line QEI ⇒ ANEC": if `∫ T φ² ≥ -C ∫ φ'²` for all smooth compactly supported `φ`,
then for every smooth compactly supported window `F` and every `L > 0`,
`∫ T(x) F(x/L)² dx ≥ -(C/L) ∫ F'²`. No integrability of `T` is assumed. -/
theorem qei_window (T : ℝ → ℝ) (C : ℝ)
    (hQ : ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(C * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, T x * (φ x) ^ 2)
    (F : ℝ → ℝ) (hF : ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) F) (hc : HasCompactSupport F) (L : ℝ) (hL : 0 < L) :
    -(C / L * ∫ x, (deriv F x) ^ 2) ≤ ∫ x, T x * (F (x / L)) ^ 2 := by
  have hφ : ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) fun x : ℝ => F (x / L) := hF.comp (contDiff_id.div_const L)
  have hcφ : HasCompactSupport fun x : ℝ => F (x / L) := by
    have := hc.comp_homeomorph (Homeomorph.mulRight₀ L⁻¹ (inv_ne_zero hL.ne'))
    simpa [Function.comp_def, div_eq_mul_inv] using this
  have hd : ∀ x, deriv (fun x : ℝ => F (x / L)) x = deriv F (x / L) * (1 / L) := fun x =>
    (((hF.differentiable (by simp)) (x / L)).hasDerivAt.comp x ((hasDerivAt_id x).div_const L)).deriv
  have hint : ∫ x, (deriv (fun x : ℝ => F (x / L)) x) ^ 2 = (1 / L) * ∫ x, (deriv F x) ^ 2 := by
    simp_rw [hd, mul_pow]
    rw [integral_mul_const, Measure.integral_comp_div (fun y => (deriv F y) ^ 2) L, abs_of_pos hL, smul_eq_mul]
    field_simp
  have key := hQ _ hφ hcφ
  rw [hint] at key
  have e : C / L * ∫ x, (deriv F x) ^ 2 = C * (1 / L * ∫ x, (deriv F x) ^ 2) := by ring
  rw [e]; exact key

open Filter Topology in
/-- **Line QEI ⇒ ANEC.** If `T` is integrable and `∫ T φ² ≥ -C ∫ φ'²` for all smooth compactly
supported `φ` (a quantum energy inequality on a complete line), then `∫ T ≥ 0`. -/
theorem qei_implies_anec (T : ℝ → ℝ) (hT : Integrable T) (C : ℝ)
    (hQ : ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(C * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, T x * (φ x) ^ 2) :
    0 ≤ ∫ x, T x := by
  let f : ContDiffBump (0 : ℝ) := ⟨1, 2, one_pos, one_lt_two⟩
  set K : ℝ := ∫ x, (deriv f x) ^ 2 with hK
  have hw : ∀ n : ℕ, -(C * K) * (1 / ((n : ℝ) + 1)) ≤ ∫ x, T x * (f (x / ((n : ℝ) + 1))) ^ 2 := fun n => by
    have h := qei_window T C hQ f f.contDiff f.hasCompactSupport ((n : ℝ) + 1) (by positivity)
    have e : -(C * K) * (1 / ((n : ℝ) + 1)) = -(C / ((n : ℝ) + 1) * K) := by ring
    rw [e]; exact h
  have hlo : Tendsto (fun n : ℕ => -(C * K) * (1 / ((n : ℝ) + 1))) atTop (𝓝 0) := by
    simpa using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul (-(C * K))
  have hhi : Tendsto (fun n : ℕ => ∫ x, T x * (f (x / ((n : ℝ) + 1))) ^ 2) atTop (𝓝 (∫ x, T x)) := by
    refine tendsto_integral_of_dominated_convergence (fun x => ‖T x‖) (fun n => ?_) hT.norm (fun n => ?_) ?_
    · exact hT.aestronglyMeasurable.mul ((f.continuous.comp (continuous_id.div_const _)).pow 2).aestronglyMeasurable
    · refine Eventually.of_forall fun x => ?_
      have h0 := f.nonneg (x := x / ((n : ℝ) + 1)); have h1 := f.le_one (x := x / ((n : ℝ) + 1))
      rw [norm_mul, Real.norm_eq_abs ((f (x / ((n : ℝ) + 1))) ^ 2), abs_of_nonneg (by positivity)]
      exact mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ h0 h1)
    · refine Eventually.of_forall fun x => ?_
      have hev : ∀ᶠ n : ℕ in atTop, T x * (f (x / ((n : ℝ) + 1))) ^ 2 = T x := by
        filter_upwards [eventually_ge_atTop ⌈|x|⌉₊] with n hn
        have hx : |x| ≤ (n : ℝ) + 1 := by
          have h1 := Nat.le_ceil |x|; have h2 : (⌈|x|⌉₊ : ℝ) ≤ n := by exact_mod_cast hn
          linarith
        have h1 : f (x / ((n : ℝ) + 1)) = 1 := by
          apply f.one_of_mem_closedBall
          rw [mem_closedBall_zero_iff, Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
          exact (div_le_one (by positivity)).mpr hx
        rw [h1]; ring
      exact tendsto_const_nhds.congr' (hev.mono fun n h => h.symm)
  exact le_of_tendsto_of_tendsto' hlo hhi hw

open Filter in
/-- Smooth-cutoff form without integrability: the windowed averages are eventually `≥ -ε`
(i.e. their `liminf` is `≥ 0`). -/
theorem qei_eventually (T : ℝ → ℝ) (C : ℝ)
    (hQ : ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(C * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, T x * (φ x) ^ 2)
    (F : ℝ → ℝ) (hF : ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) F) (hc : HasCompactSupport F) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ L : ℝ in atTop, -ε ≤ ∫ x, T x * (F (x / L)) ^ 2 := by
  filter_upwards [eventually_gt_atTop (0 : ℝ), eventually_ge_atTop (|C * ∫ x, (deriv F x) ^ 2| / ε)] with L hL hLe
  have h := qei_window T C hQ F hF hc L hL
  have hb : C / L * ∫ x, (deriv F x) ^ 2 ≤ ε := by
    have h1 : C / L * ∫ x, (deriv F x) ^ 2 = (C * ∫ x, (deriv F x) ^ 2) / L := by ring
    rw [h1, div_le_iff₀ hL]
    have h2 : |C * ∫ x, (deriv F x) ^ 2| ≤ L * ε := (div_le_iff₀ hε).mp hLe
    nlinarith [le_abs_self (C * ∫ x, (deriv F x) ^ 2)]
  linarith

/-- Satisfiability of the hypothesis with a `T` that is negative somewhere: `T = r''/r`, `C = 1` (kernel lemma). -/
example (r : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x) :
    ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(1 * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, (deriv (deriv r) x / r x) * (φ x) ^ 2 := fun φ hφ hc => by
  simpa using null_qi r φ hr hpos (hφ.of_le (by simp)) hc
/-- Satisfiability with an integrable, non-zero `T`: a bump with `C = 0`. -/
example (f : ContDiffBump (0 : ℝ)) : Integrable f ∧ f 0 = 1 ∧ (∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ →
    HasCompactSupport φ → -(0 * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, f x * (φ x) ^ 2) :=
  ⟨f.continuous.integrable_of_hasCompactSupport f.hasCompactSupport, f.one_of_mem_closedBall (Metric.mem_closedBall_self f.rIn_pos.le),
    fun φ _ _ => by simpa using integral_nonneg fun x => mul_nonneg f.nonneg (sq_nonneg (φ x))⟩
end TwoD

open Filter in
/-- "A line quantum energy inequality implies ANEC" (analytic step of Theorem T, `local://swarm/twod.md`).
`T` is the null energy `⟨T_λλ⟩` along a complete null geodesic with affine parameter `x ∈ ℝ`; `hQ` is the
quantum energy inequality `∫ T φ² ≥ -C ∫ φ'²` for all smooth compactly supported `φ`. Then
(1) if `T` is integrable, `∫ T ≥ 0` (ANEC); (2) without integrability, for every smooth compactly
supported window `F` the cut-off averages `∫ T(x) F(x/L)² dx` are eventually `≥ -ε` as `L → ∞`. -/
theorem twod_qei_implies_anec (T : ℝ → ℝ) (C : ℝ)
    (hQ : ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(C * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, T x * (φ x) ^ 2) :
    (Integrable T → 0 ≤ ∫ x, T x) ∧
      (∀ F : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) F → HasCompactSupport F → ∀ ε : ℝ, 0 < ε →
        ∀ᶠ L : ℝ in atTop, -ε ≤ ∫ x, T x * (F (x / L)) ^ 2) :=
  ⟨fun hT => TwoD.qei_implies_anec T hT C hQ, fun F hF hc ε hε => TwoD.qei_eventually T C hQ F hF hc ε hε⟩

/-- The 2D chain (kernel lemma + QEI ⇒ ANEC): for a conformal vacuum with `T_λλ ∝ r''/r`, `r > 0` of class C²,
if `r''/r` is integrable along the line then `∫ r''/r ≥ 0`. -/
theorem twod_chain (r : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x)
    (hT : Integrable fun x => deriv (deriv r) x / r x) : 0 ≤ ∫ x, deriv (deriv r) x / r x :=
  (twod_qei_implies_anec (fun x => deriv (deriv r) x / r x) 1 fun φ hφ hc => by
    simpa using TwoD.null_qi r φ hr hpos (hφ.of_le (by simp)) hc).1 hT
