import Lemmas.ExtMink
open MetricExteriorBridge Set Filter Topology MeasureTheory
private theorem radial_support (z x : Space) : ‖z‖ - inner ℝ (‖z‖⁻¹ • z) x ≤ ‖z - x‖ := by
  by_cases hz : z = 0
  · simp [hz]
  have hn : ‖z‖ ≠ 0 := norm_ne_zero_iff.mpr hz
  have hh := real_inner_le_norm (‖z‖⁻¹ • z) (z-x)
  rw [inner_sub_right, real_inner_smul_left, real_inner_self_eq_norm_sq, norm_smul, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr (norm_nonneg _)), inv_mul_cancel₀ hn, one_mul] at hh
  convert hh using 1
  field_simp

theorem ExtTailPhase {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U) (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) {n : Space} (hn : ‖n‖ = 1) {a u : ℝ} {c : ℝ → Event} (hr : Route g U n a u c) (s : ℝ) : ((∀ r ≤ s, c r ∉ K) → a ≤ phase n (c s)) ∧ ((∀ r ≥ s, c r ∉ K) → phase n (c s) ≤ u) := by
  obtain ⟨seg, _, ha, hang, _, hu, hang'⟩ := hr
  have hcb : Tendsto (fun _ : ℝ => (c s).1) atBot (𝓝 (c s).1) := tendsto_const_nhds
  have hct : Tendsto (fun _ : ℝ => (c s).1) atTop (𝓝 (c s).1) := tendsto_const_nhds
  constructor
  · intro outside
    have lim := hcb.add (hang.inner (𝕜 := ℝ) (y := (c s).2) tendsto_const_nhds)
    have bound := le_of_tendsto_of_tendsto ha lim (by
      filter_upwards [eventually_le_atBot s] with r hr
      have hm := ExtMink K met flat (seg r s hr) (fun q hq => outside q hq.2.le)
      unfold Mink at hm
      rw [norm_sub_rev] at hm
      linarith [radial_support (c r).2 (c s).2])
    simpa [phase, sub_eq_add_neg] using bound
  · intro outside
    have lim := hct.sub (hang'.inner (𝕜 := ℝ) (y := (c s).2) tendsto_const_nhds)
    apply le_of_tendsto_of_tendsto lim hu
    filter_upwards [eventually_ge_atTop s] with r hr
    have hm := ExtMink K met flat (seg s r hr) (fun q hq => outside q hq.1.le)
    unfold Mink at hm
    linarith [radial_support (c r).2 (c s).2]
