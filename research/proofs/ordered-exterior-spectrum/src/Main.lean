import Mathlib
open MeasureTheory Set Real Filter
namespace Order29

private lemma clock {U : ℝ → ℝ} {a b s : ℝ} (ha : 0 < a) (hab : a < b) (hs : 0 ≤ s)
    (hc : ContinuousOn U (Icc a b))
    (ho : ∀ r ∈ Icc a b, exp (-s * (r-a)) * (a * U a) ≤ r * U r) :
    IntegrableOn U (Icc a b) ∧ ((0 ≤ ∫ r in Icc a b, U r) ∨
      (b-a) * U a ≤ ∫ r in Icc a b, U r) := by
  have hi : IntegrableOn U (Icc a b) := hc.integrableOn_Icc
  refine ⟨hi, ?_⟩
  rcases le_total 0 (U a) with h|h
  · left
    apply setIntegral_nonneg measurableSet_Icc
    intro r hr
    exact nonneg_of_mul_nonneg_right ((show 0 ≤ exp (-s * (r-a)) * (a * U a) by positivity).trans
      (ho r hr)) (ha.trans_le hr.1)
  right
  have hl : (∫ _ in Icc a b, U a) ≤ ∫ r in Icc a b, U r := by
    apply setIntegral_mono_on continuous_const.integrableOn_Icc hi measurableSet_Icc
    intro r hr
    apply le_of_mul_le_mul_left _ (ha.trans_le hr.1)
    have he : exp (-s * (r-a)) ≤ 1 := exp_le_one_iff.mpr
      (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hs) (sub_nonneg.mpr hr.1))
    exact (mul_le_mul_of_nonpos_right hr.1 h).trans
      ((le_mul_of_le_one_left (mul_nonpos_of_nonneg_of_nonpos ha.le h) he).trans (ho r hr))
  simpa only [setIntegral_const, Real.volume_real_Icc, max_eq_left (sub_nonneg.mpr hab.le),
    smul_eq_mul] using hl

private lemma data {μ : Measure ℝ} {a b : ℝ} (hm : ∀ᵐ m ∂μ, 0 ≤ m)
    (hi : Integrable (fun m => exp (-m*a)) μ) :
    ContinuousOn (fun r => ∫ m, exp (-m*r) ∂μ) (Icc a b) ∧
    ∀ r ≥ a, Integrable (fun m => exp (-m*r)) μ := by
  have bound (r : ℝ) (hr : a ≤ r) : ∀ᵐ m ∂μ, ‖exp (-m*r)‖ ≤ exp (-m*a) := by
    filter_upwards [hm] with m h
    rw [Real.norm_eq_abs, abs_of_pos (exp_pos _), exp_le_exp]
    exact mul_le_mul_of_nonpos_left hr (neg_nonpos.mpr h)
  have hc : Continuous (fun r => ∫ m, exp (-m * max a r) ∂μ) := by
    apply continuous_of_dominated (bound := fun m => exp (-m*a)) _ _ hi
    · exact Eventually.of_forall fun m => by fun_prop
    · intro r
      exact (show Continuous (fun m : ℝ => exp (-m * max a r)) by fun_prop).aestronglyMeasurable
    · exact fun r => bound _ (le_max_left a r)
  refine ⟨hc.continuousOn.congr (fun r hr => by simp only [max_eq_right hr.1]), fun r hr => ?_⟩
  exact hi.mono' (show Continuous (fun m : ℝ => exp (-m*r)) by fun_prop).aestronglyMeasurable (bound r hr)

theorem ordered (μ ν : Measure ℝ) (M a b s : ℝ) (U : ℝ → ℝ)
    (hM : 0 ≤ M) (ha : 0 < a) (hab : a < b) (hs : 0 ≤ s)
    (hp : ∀ᵐ m ∂μ, m ∈ Icc 0 s) (hn : ∀ᵐ m ∂ν, s ≤ m)
    (ip : Integrable (fun m => exp (-m*a)) μ) (ineg : Integrable (fun m => exp (-m*a)) ν)
    (hu : ∀ r ∈ Icc a b, U r = (M + (∫ m, exp (-m*r) ∂μ) - (∫ m, exp (-m*r) ∂ν)) / r) :
    IntegrableOn U (Icc a b) ∧ ((0 ≤ ∫ r in Icc a b, U r) ∨
      (b-a) * U a ≤ ∫ r in Icc a b, U r) := by
  obtain ⟨cp,jp⟩ := data (b := b) (hp.mono fun _ h => h.1) ip
  obtain ⟨cn,jn⟩ := data (b := b) (hn.mono fun _ h => hs.trans h) ineg
  refine clock ha hab hs ((((continuousOn_const.add cp).sub cn).div continuousOn_id
    (fun r hr => (ha.trans_le hr.1).ne')).congr hu) ?_
  intro r hr
  let w := exp (-s * (r-a))
  have hw : w ≤ 1 := exp_le_one_iff.mpr
    (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hs) (sub_nonneg.mpr hr.1))
  have mul (m : ℝ) : w * exp (-m*a) = exp (-s * (r-a) + -m*a) := (exp_add _ _).symm
  have p : w * (∫ m, exp (-m*a) ∂μ) ≤ ∫ m, exp (-m*r) ∂μ := by
    rw [← integral_const_mul]
    apply integral_mono_ae (ip.const_mul w) (jp r hr.1)
    filter_upwards [hp] with m h
    rw [mul, exp_le_exp]
    nlinarith only [mul_nonneg (sub_nonneg.mpr h.2) (sub_nonneg.mpr hr.1)]
  have n : (∫ m, exp (-m*r) ∂ν) ≤ w * (∫ m, exp (-m*a) ∂ν) := by
    rw [← integral_const_mul]
    apply integral_mono_ae (jn r hr.1) (ineg.const_mul w)
    filter_upwards [hn] with m h
    rw [mul, exp_le_exp]
    nlinarith only [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr hr.1)]
  rw [hu a ⟨le_rfl,hab.le⟩, hu r hr, mul_div_cancel₀ _ ha.ne',
    mul_div_cancel₀ _ (ha.trans_le hr.1).ne', mul_sub, mul_add]
  exact sub_le_sub (add_le_add (mul_le_of_le_one_left hM hw) p) n

end Order29
