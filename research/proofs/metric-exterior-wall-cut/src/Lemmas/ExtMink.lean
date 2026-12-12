import Lemmas.ExtCone
open MetricExteriorBridge Set Filter Topology MeasureTheory
theorem ExtMink {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U) (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) {c : ℝ → Event} {s t : ℝ} (h : Segment g U false c s t) (hc : ∀ r ∈ Ioo s t, c r ∉ K) : Mink (c s) (c t) := by
  have proj (q : Space) (hq : ‖q‖ ≤ 1) : inner ℝ q ((c t).2 - (c s).2) ≤ (c t).1 - (c s).1 := by
    let F : Event →L[ℝ] ℝ := ContinuousLinearMap.fst ℝ ℝ Space - (innerSL ℝ q).comp (ContinuousLinearMap.snd ℝ ℝ Space)
    have hac := F.lipschitz.comp_absolutelyContinuousOnInterval h.2.1
    have hd : ∀ᵐ r ∂volume.restrict (Ioo s t), 0 ≤ deriv (F ∘ c) r := by
      filter_upwards [h.2.2, ae_restrict_mem (μ := volume) (measurableSet_Ioo (a := s) (b := t))] with r hv hr
      obtain ⟨v, hv, h1, h2⟩ := hv
      rw [(F.hasFDerivAt.comp_hasDerivAt r hv).deriv]
      change 0 ≤ v.1 - inner ℝ q v.2
      exact sub_nonneg.mpr ((real_inner_le_norm _ _).trans ((mul_le_of_le_one_left (norm_nonneg _) hq).trans (ExtCone K met flat (hc r hr) h1 h2)))
    rw [Measure.restrict_congr_set Ioo_ae_eq_Ioc] at hd
    have hn : 0 ≤ ∫ r in s..t, deriv (F ∘ c) r := by
      rw [intervalIntegral.integral_of_le h.1]
      exact integral_nonneg_of_ae hd
    rw [hac.integral_deriv_eq_sub] at hn
    change 0 ≤ ((c t).1 - inner ℝ q (c t).2) - ((c s).1 - inner ℝ q (c s).2) at hn
    rw [inner_sub_right]
    linarith
  let D := (c t).2 - (c s).2
  change ‖D‖ ≤ _
  by_cases hz : D = 0
  · simpa [hz] using proj 0 (by simp)
  · have hp := proj (‖D‖⁻¹ • D) (by simp [norm_smul, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr (norm_nonneg D)), inv_mul_cancel₀ (norm_ne_zero_iff.mpr hz)])
    change inner ℝ (‖D‖⁻¹ • D) D ≤ _ at hp
    rwa [real_inner_smul_left, real_inner_self_eq_norm_sq, pow_two, ← mul_assoc, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hz), one_mul] at hp
