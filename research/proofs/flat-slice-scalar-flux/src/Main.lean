import Mathlib.Analysis.Calculus.LHopital
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic

namespace Flux30
open Filter MeasureTheory Set Topology

theorem vanishing (b B : ℝ → ℝ) (E : ℝ)
    (hd : ∀ᶠ r in atTop, HasDerivAt b (B r) r)
    (hb : Tendsto b atTop (𝓝 0))
    (hm : IntegrableOn (fun r => r^2 * b r^2) (Ioi 1))
    (hf : Tendsto (fun r => r^2 * B r) atTop (𝓝 (-2*E))) :
    E = 0 ∧ Tendsto (fun r => r * b r) atTop (𝓝 0) := by
  have hi : ∀ᶠ r : ℝ in atTop, HasDerivAt (fun x => x⁻¹) (-(r^2)⁻¹) r := by
    filter_upwards [eventually_gt_atTop 0] with r hr using hasDerivAt_inv hr.ne'
  have hn : ∀ᶠ r : ℝ in atTop, -(r^2)⁻¹ ≠ 0 := by
    filter_upwards [eventually_gt_atTop 0] with r hr
    exact neg_ne_zero.mpr (inv_ne_zero (pow_ne_zero _ hr.ne'))
  have hq : Tendsto (fun r => B r / (-(r^2)⁻¹)) atTop (𝓝 (2*E)) := by
    simpa only [div_neg_eq_neg_div, div_inv_eq_mul, mul_comm, mul_neg, neg_mul, neg_neg] using hf.neg
  have hl := HasDerivAt.lhopital_zero_atTop hd hi hn hb tendsto_inv_atTop_zero hq
  have ht : Tendsto (fun r => r * b r) atTop (𝓝 (2*E)) := by
    simpa only [div_inv_eq_mul, mul_comm] using hl
  have hz : E = 0 := by
    by_contra he
    have hp : 0 < E^2 := sq_pos_of_ne_zero he
    have hs : Tendsto (fun r => r^2 * b r^2) atTop (𝓝 ((2*E)^2)) := by
      simpa only [mul_pow] using ht.pow 2
    obtain ⟨a, ha⟩ := eventually_atTop.mp (hs.eventually (lt_mem_nhds (show E^2 < (2*E)^2 by nlinarith)))
    have hm' := hm.mono_set (Ioi_subset_Ioi (le_max_right a 1))
    have hc : IntegrableOn (fun _ => E^2) (Ioi (max a 1)) := by
      refine Integrable.mono hm' aestronglyMeasurable_const ?_
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
      have h := ha r ((le_max_left a 1).trans (le_of_lt hr))
      rw [Real.norm_eq_abs, abs_of_pos hp, Real.norm_eq_abs]
      exact h.le.trans (le_abs_self _)
    apply he
    simpa [integrableOn_const_iff, Real.volume_Ioi] using hc
  exact ⟨hz, by simpa [hz] using ht⟩

end Flux30
