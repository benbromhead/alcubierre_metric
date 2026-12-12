import Mathlib
open MeasureTheory Set Filter

theorem Axial.compact_lipschitz {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [ProperSpace E] {f : E → ℝ} (hf : ContDiff ℝ 1 f) {s : Set E} (hs : IsCompact s) :
    ∃ K, LipschitzOnWith K f s := by
  obtain ⟨r, hr⟩ := hs.isBounded.subset_closedBall 0
  obtain ⟨K, hK⟩ := hf.contDiffOn.exists_lipschitzOnWith one_ne_zero
    (convex_closedBall (0 : E) r) (isCompact_closedBall _ _)
  exact ⟨K, hK.mono hr⟩

theorem Axial.ac_comp_smooth {a b : ℝ} {f g : ℝ → ℝ} (hf : ContDiff ℝ 1 f)
    (hg : AbsolutelyContinuousOnInterval g a b) : AbsolutelyContinuousOnInterval (f ∘ g) a b := by
  obtain ⟨_, hL⟩ := Axial.compact_lipschitz hf (isCompact_uIcc.image_of_continuousOn hg.continuousOn)
  exact hL.comp_absolutelyContinuousOnInterval (mapsTo_image _ _) hg

private theorem ac_increase {f : ℝ → ℝ} {u v : ℝ} (huv : u < v)
    (hf : AbsolutelyContinuousOnInterval f u v)
    (hp : ∀ᵐ s ∂volume.restrict (Ioc u v), 0 < deriv f s) : f u < f v := by
  rw [← sub_pos, ← hf.integral_deriv_eq_sub, intervalIntegral.integral_of_le huv.le]
  have hi := (intervalIntegrable_iff_integrableOn_Ioc_of_le huv.le).mp hf.intervalIntegrable_deriv
  apply (integral_pos_iff_support_of_nonneg_ae (hp.mono fun _ h => h.le) hi).mpr
  have hm : Function.support (deriv f) =ᵐ[volume.restrict (Ioc u v)] (univ : Set ℝ) := by
    filter_upwards [hp] with s hs
    exact propext ⟨fun _ => mem_univ s, fun _ => hs.ne'⟩
  rw [measure_congr hm, Measure.restrict_apply_univ, Real.volume_Ioc]
  exact ENNReal.ofReal_pos.mpr (sub_pos.mpr huv)

theorem Axial.ac_barrier {a b K : ℝ} {d τ : ℝ → ℝ} (hab : a < b) (hK : 0 ≤ K)
    (hd : AbsolutelyContinuousOnInterval d a b) (ht : AbsolutelyContinuousOnInterval τ a b)
    (hs : ∀ᵐ s ∂volume.restrict (Set.Icc a b), 0 ≤ deriv τ s ∧ -K * |d s| * deriv τ s < deriv d s)
    (ha : d a = 0) : d b ≠ 0 := by
  have inc (L u v : ℝ) (hL : |L| = K) (huv : u < v) (hau : a ≤ u) (hvb : v ≤ b)
      (sign : ∀ s ∈ Ioc u v, 0 ≤ L * d s) :
      Real.exp (L * τ u) * d u < Real.exp (L * τ v) * d v := by
    have hE : AbsolutelyContinuousOnInterval ((fun s => Real.exp (L * τ s)) * d) a b :=
      (Axial.ac_comp_smooth (f := fun t => Real.exp (L * t)) (by fun_prop) ht).mul hd
    have sub := Icc_subset_Icc hau hvb
    apply ac_increase huv (hE.mono (by rw [uIcc_of_le huv.le, uIcc_of_le hab.le]; exact sub))
    filter_upwards [ae_restrict_of_ae_restrict_of_subset (Ioc_subset_Icc_self.trans sub) hs,
      ae_restrict_mem measurableSet_Ioc, ae_restrict_of_ae hd.ae_differentiableAt,
      ae_restrict_of_ae ht.ae_differentiableAt] with s h hmem hds hts
    have hm : s ∈ uIcc a b := by rw [uIcc_of_le hab.le]; exact sub (Ioc_subset_Icc_self hmem)
    rw [(((hts hm).hasDerivAt.const_mul L).exp.mul (hds hm).hasDerivAt).deriv]
    have eq : L * d s = K * |d s| := by rw [← abs_of_nonneg (sign s hmem), abs_mul, hL]
    have hp : 0 < deriv d s + L * d s * deriv τ s := by rw [eq]; linarith only [h.2]
    convert mul_pos (Real.exp_pos (L * τ s)) hp using 1
    ring
  have nonneg (c : ℝ) (hc : c ∈ Icc a b) : 0 ≤ d c := by
    by_contra! hneg
    have hcont := hd.continuousOn
    rw [uIcc_of_le hab.le] at hcont
    have hclosed := (hcont.mono (Icc_subset_Icc le_rfl hc.2)).preimage_isClosed_of_isClosed
      isClosed_Icc (isClosed_Ici (a := (0 : ℝ)))
    have hcpt := isCompact_Icc.of_isClosed_subset hclosed inter_subset_left
    obtain ⟨r, ⟨hr, hr0⟩, hmax⟩ := hcpt.exists_isGreatest ⟨a, ⟨le_rfl, hc.1⟩, ha.ge⟩
    change 0 ≤ d r at hr0
    have hrc : r < c := lt_of_le_of_ne hr.2 (by intro e; rw [e] at hr0; exact hneg.not_ge hr0)
    have hi := inc (-K) r c (by rw [abs_neg, abs_of_nonneg hK]) hrc hr.1 hc.2 (by
      intro s hmem
      have hds : d s < 0 := lt_of_not_ge fun hpos => hmem.1.not_ge
        (hmax ⟨⟨hr.1.trans hmem.1.le, hmem.2⟩, hpos⟩)
      exact mul_nonneg_of_nonpos_of_nonpos (neg_nonpos.mpr hK) hds.le)
    exact (mul_neg_of_pos_of_neg (Real.exp_pos _) hneg).not_ge
      ((mul_nonneg (Real.exp_pos _).le hr0).trans hi.le)
  have hi := inc K a b (abs_of_nonneg hK) hab le_rfl le_rfl fun s hmem =>
    mul_nonneg hK (nonneg s (Ioc_subset_Icc_self hmem))
  intro hb
  rw [ha, hb, mul_zero, mul_zero] at hi
  exact lt_irrefl _ hi
