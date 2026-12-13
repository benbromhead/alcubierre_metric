import Mathlib
open MeasureTheory Filter Topology Set Real
namespace TF30

noncomputable def cost (p d : ℝ → ℝ) (x : ℝ) := x^2 * |d x - p x / x|

theorem rigidity :
    (∀ p d : ℝ → ℝ, (∀ x ∈ Ici (1 : ℝ), HasDerivAt p (d x) x) →
      ContinuousOn d (Ici 1) → Tendsto (fun x => p x / x) atTop (𝓝 0) →
      IntegrableOn (cost p d) (Ioi 1) →
      (∀ r ≥ (1 : ℝ), |r^2 * p r| ≤ ∫ x in Ioi r, cost p d x) ∧
      Tendsto (fun r => r^2 * p r) atTop (𝓝 0)) ∧
    (∀ B Y : ℝ → ℝ → ℝ, (∀ y z, HasDerivAt (fun t => B t z) (Y y z) y) →
      (∀ y z, HasDerivAt (Y y) 0 z) →
      (∀ z, Tendsto (fun y => B y z) atTop (𝓝 0)) →
      (∀ y, Tendsto (B y) atTop (𝓝 0)) → ∀ y z, B y z = 0) := by
  constructor
  · intro p d hp hd hl hi
    have bound (r : ℝ) (hr : 1 ≤ r) : |r^2 * p r| ≤ ∫ x in Ioi r, cost p d x := by
      have hr0 := zero_lt_one.trans_le hr
      let F := fun x => r^3 * (p x / x)
      let D := fun x => r^3 * ((d x - p x / x) / x)
      have hder : ∀ x ∈ Ici r, HasDerivAt F (D x) x := by
        intro x hx
        have hx0 := hr0.trans_le hx
        convert (((hp x (hr.trans hx)).div (hasDerivAt_id' x) hx0.ne').const_mul (r^3)) using 1
        unfold D
        field_simp
      have hlim : Tendsto F atTop (𝓝 0) := by simpa using hl.const_mul (r^3)
      have cp : ContinuousOn p (Ioi r) := fun x hx =>
        (hp x (hr.trans (le_of_lt hx))).continuousAt.continuousWithinAt
      have cn : ContinuousOn d (Ioi r) := hd.mono fun x hx => hr.trans (le_of_lt hx)
      have nz : ∀ x ∈ Ioi r, x ≠ (0 : ℝ) := fun x hx => (hr0.trans hx).ne'
      have cd : ContinuousOn D (Ioi r) := continuousOn_const.mul
        ((cn.sub (cp.div continuousOn_id nz)).div continuousOn_id nz)
      have maj : ∀ᵐ x ∂volume.restrict (Ioi r), ‖D x‖ ≤ cost p d x := by
        filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
        have hx0 := hr0.trans hx
        unfold D cost
        rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : 0 < r^3),
          abs_div, abs_of_pos hx0, ← mul_div_assoc, div_le_iff₀ hx0]
        calc
          _ ≤ x^3 * |d x - p x / x| := mul_le_mul_of_nonneg_right
            (pow_le_pow_left₀ hr0.le (le_of_lt hx) 3) (abs_nonneg _)
          _ = _ := by ring
      have ht : IntegrableOn (cost p d) (Ioi r) := hi.mono_set (Ioi_subset_Ioi hr)
      have iD : IntegrableOn D (Ioi r) := ht.mono' (cd.aestronglyMeasurable measurableSet_Ioi) maj
      have h := norm_integral_le_of_norm_le ht maj
      rw [integral_Ioi_of_hasDerivAt_of_tendsto' hder iD hlim, zero_sub, norm_neg,
        show F r = r^2*p r by unfold F; field_simp, Real.norm_eq_abs] at h
      exact h
    refine ⟨bound, (tendsto_zero_iff_abs_tendsto_zero _).mpr ?_⟩
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
      (tendsto_integral_Ioi_zero (f := cost p d) (μ := volume) tendsto_id)
      (Eventually.of_forall fun r => abs_nonneg _) ((eventually_ge_atTop 1).mono bound)
  intro B Y hy hm hb hc y z
  have const (g : ℝ → ℝ) (h : ∀ t, HasDerivAt g 0 t) (u v : ℝ) : g u = g v :=
    is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) u v
  have hz (w : ℝ) : B y z = B y w := by
    have h (t : ℝ) : HasDerivAt (fun a => B a z - B a w) 0 t := by
      simpa only [Pi.sub_def, const (Y t) (hm t) z w, sub_self] using (hy t z).sub (hy t w)
    have he (t : ℝ) : B t z - B t w = B y z - B y w := const _ h t y
    have ht := (hb z).sub (hb w)
    simp only [he, sub_zero] at ht
    exact sub_eq_zero.mp (tendsto_nhds_unique tendsto_const_nhds ht)
  exact tendsto_nhds_unique tendsto_const_nhds ((hc y).congr' (Eventually.of_forall fun w => (hz w).symm))

end TF30
