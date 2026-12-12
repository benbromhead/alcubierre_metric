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
end TwoD

/-- Kernel lemma K of `local://swarm/twod.md`: for `r` of class C², strictly positive, and `φ` of class C¹
with compact support, `∫ (φ'² + (r''/r) φ²) = ∫ (φ' - (r'/r) φ)²`, hence the left side is `≥ 0`. -/
theorem twod_kernel (r φ : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x)
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    (∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2) =
        ∫ x, (deriv φ x - deriv r x / r x * φ x) ^ 2) ∧
      0 ≤ ∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2) :=
  ⟨TwoD.kernel_identity r φ hr hpos hφ hc, TwoD.kernel_nonneg r φ hr hpos hφ hc⟩
