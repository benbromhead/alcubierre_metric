import Mathlib

open MeasureTheory Set Real Filter Topology

noncomputable section
namespace Energy28

def symbol (d z : ℝ) : ℝ := d + (1 - d) * (1 + z ^ 2 * (2 * log z - 1))

def shell (μ : Measure ℝ) (z : ℝ) : ℝ := ∫ y, sinc (z * y) ∂μ

def weight (μ ν : Measure ℝ) (z : ℝ) : ℝ := z^2 * shell μ z * shell ν z

def sampled (μ ν : Measure ℝ) (d w r : ℝ) : ℝ :=
  w * (∫ z in Ioi (0 : ℝ), weight μ ν z / symbol d z) + r

lemma lower {d z : ℝ} (hd : d ≤ 1/2) (hz : 0 < z) :
    d + (z - 1)^2 / 2 ≤ symbol d z := by
  have h := mul_le_mul_of_nonneg_left (one_sub_inv_le_log_of_pos hz) (sq_nonneg z)
  have h' : z^2 * z⁻¹ = z := by field_simp
  have hφ : (z - 1)^2 ≤ 1 + z^2 * (2 * log z - 1) := by nlinarith only [h, h']
  unfold symbol
  nlinarith only [mul_le_mul_of_nonneg_left hφ (show 0 ≤ 1 - d by linarith),
    mul_nonneg (show 0 ≤ 1/2 - d by linarith) (sq_nonneg (z - 1))]

lemma upper {d z r : ℝ} (hd : 0 < d) (hd' : d ≤ r^2) (hr : r ≤ 1)
    (hz : z ∈ Icc 1 (1+r)) : symbol d z ≤ 6*r^2 := by
  obtain ⟨hz1,hz2⟩ := hz
  have hz0 : 0 < z := by linarith
  have h := mul_le_mul_of_nonneg_left (log_le_sub_one_of_pos hz0) (sq_nonneg z)
  have hφ : 1 + z^2 * (2 * log z - 1) ≤ 5*r^2 := by
    nlinarith only [h, mul_nonneg (show 0 ≤ 4 - 2*z by linarith) (sq_nonneg (z-1)),
      mul_nonneg (show 0 ≤ r - (z-1) by linarith) (show 0 ≤ r + (z-1) by linarith)]
  have hd1 : 0 ≤ 1 - d := by nlinarith
  unfold symbol
  nlinarith only [hd', mul_le_mul_of_nonneg_left hφ hd1, mul_nonneg hd.le (sq_nonneg r)]

lemma shell_cont (ν : Measure ℝ) [IsFiniteMeasure ν] : Continuous (shell ν) := by
  refine continuous_of_dominated (F := fun z y : ℝ => sinc (z*y)) (bound := fun _ => 1)
    (fun z => (continuous_sinc.comp (continuous_const.mul continuous_id)).aestronglyMeasurable)
    (fun z => Eventually.of_forall fun y => ?_) (integrable_const 1) ?_
  · exact (Real.norm_eq_abs _).trans_le (abs_sinc_le_one _)
  · exact Eventually.of_forall fun y => continuous_sinc.comp (continuous_id.mul continuous_const)

lemma shell_neg (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hs : ∀ᵐ y ∂μ, y ∈ Icc (4 : ℝ) 5) : shell μ 1 < 0 := by
  have hn : ∀ᵐ y ∂μ, 0 < -sinc y := by
    filter_upwards [hs] with y hy
    rcases hy with ⟨h4,h5⟩
    have hy0 : 0 < y := by linarith
    rw [neg_pos, sinc_of_ne_zero hy0.ne', ← sin_sub_two_pi]
    exact div_neg_of_neg_of_pos
      (sin_neg_of_neg_of_neg_pi_lt (by linarith [pi_gt_three]) (by linarith [pi_lt_four])) hy0
  have hI : Integrable (fun y => -sinc y) μ := by
    apply (integrable_const (μ := μ) (1 : ℝ)).mono' continuous_sinc.neg.aestronglyMeasurable
    exact Eventually.of_forall fun y => by simpa using abs_sinc_le_one y
  have hp : 0 < ∫ y, -sinc y ∂μ := by
    apply (integral_pos_iff_support_of_nonneg_ae (hn.mono fun _ h => h.le) hI).mpr
    have he : Function.support (fun y => -sinc y) =ᵐ[μ] univ := by
      filter_upwards [hn] with y hy
      simp [Function.mem_support, (neg_pos.mp hy).ne]
    rw [measure_congr he, measure_univ]
    exact zero_lt_one
  simpa [shell, integral_neg] using hp

def envelope (C z : ℝ) := C * (1 + (z - 1)^2)⁻¹

lemma env_int (C : ℝ) : IntegrableOn (envelope C) (Ioi 0) :=
  ((integrable_inv_one_add_sq.comp_sub_right 1).const_mul C).integrableOn

lemma env_bound {d z C t : ℝ} (hz : 0 < symbol d z)
    (ht : |t| * (1 + (z-1)^2) ≤ C * symbol d z) :
    |t / symbol d z| ≤ envelope C z := by
  rw [abs_div, abs_of_pos hz, envelope, ← div_eq_mul_inv]
  exact (div_le_div_iff₀ hz (by positivity)).mpr ht

lemma finite {f : ℝ → ℝ} {d B : ℝ} (hf : Continuous f) (hB : 0 ≤ B)
    (hb : ∀ z, |f z| ≤ B) (hd : 0 < d) (hd' : d ≤ 1/2) :
    IntegrableOn (fun z => f z / symbol d z) (Ioi 0) := by
  have meas : Measurable (fun z => f z / symbol d z) := by
    unfold symbol
    exact hf.measurable.div (by fun_prop)
  apply Integrable.mono' (env_int (B/d)) meas.aestronglyMeasurable
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with z hz
  have h := lower hd' hz
  rw [Real.norm_eq_abs]
  apply env_bound (by nlinarith [sq_nonneg (z-1)] : 0 < symbol d z)
  have hd2 : d * (1 + (z-1)^2) ≤ symbol d z := by
    nlinarith only [h, mul_nonneg (sub_nonneg.mpr hd') (sq_nonneg (z-1))]
  calc
    _ ≤ B * (1 + (z-1)^2) := mul_le_mul_of_nonneg_right (hb z) (by positivity)
    _ = B/d * (d * (1 + (z-1)^2)) := by field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left hd2 (by positivity)

lemma gain {f : ℝ → ℝ} (hf : Continuous f) (hn : f 1 < 0)
    (hb : ∃ B, 0 ≤ B ∧ ∀ z, |f z| ≤ B) (T : ℝ) :
    ∃ e > (0 : ℝ), ∀ d ∈ Ioo (0 : ℝ) e,
      (∫ z in Ioi (0 : ℝ), f z / symbol d z) < T := by
  obtain ⟨B,hB,bound⟩ := hb
  let a := -f 1 / 2
  have ha : 0 < a := by unfold a; linarith
  obtain ⟨h,hh,hcl⟩ := Metric.continuousAt_iff.mp (hf.continuousAt (x := 1)) a ha
  have hnear {z : ℝ} (hz : |z-1| < h) : f z ≤ -a := by
    have h' := hcl (x := z) (by simpa only [Real.dist_eq] using hz)
    rw [Real.dist_eq] at h'
    unfold a at *
    linarith [(abs_lt.mp h').2]
  let C := 2*B + 2*B/h^2
  have hC : 0 ≤ C := by unfold C; positivity
  let G := ∫ z in Ioi (0 : ℝ), envelope C z
  let H := |G-T| + 1
  have hH : 0 < H := by unfold H; positivity
  let r := min (min (h/2) 1) (a/(6*H))
  have hr : 0 < r := by unfold r; positivity
  have hrh : r < h := lt_of_le_of_lt ((min_le_left _ _).trans (min_le_left _ _)) (by linarith)
  have hr1 : r ≤ 1 := (min_le_left _ _).trans (min_le_right _ _)
  have hrA : r * (6*H) ≤ a := (le_div_iff₀ (by positivity)).mp (min_le_right _ _)
  refine ⟨min (r^2) (1/2), by positivity, ?_⟩
  rintro d ⟨hd,hd'⟩
  obtain ⟨hdr,hd2⟩ := lt_min_iff.mp hd'
  let J := Icc 1 (1+r)
  let W := a / (6*r^2)
  have hW : 0 < W := by unfold W; positivity
  have hw : IntegrableOn (J.indicator (fun _ => W)) (Ioi 0) :=
    (continuous_const.integrableOn_Icc.integrable_indicator measurableSet_Icc).integrableOn
  have hi : (∫ z in Ioi (0 : ℝ), f z / symbol d z) ≤
      ∫ z in Ioi (0 : ℝ), envelope C z - J.indicator (fun _ => W) z := by
    apply setIntegral_mono_on (finite hf hB bound hd hd2.le)
      (Integrable.sub (env_int C) hw) measurableSet_Ioi
    intro z hz
    have lo := lower hd2.le hz
    have hp : 0 < symbol d z := by nlinarith [sq_nonneg (z-1)]
    have he : 0 ≤ envelope C z := by unfold envelope; positivity
    rw [Pi.sub_apply]
    by_cases hj : z ∈ J
    · rw [indicator_of_mem hj]
      have hnz : f z ≤ -a := hnear (by
        obtain ⟨h1,h2⟩ := hj
        rw [abs_lt]
        constructor <;> linarith)
      have hwa : W * symbol d z ≤ a := calc
        _ ≤ W * (6*r^2) := mul_le_mul_of_nonneg_left (upper hd hdr.le hr1 hj) hW.le
        _ = a := div_mul_cancel₀ _ (by positivity)
      exact (div_le_iff₀ hp).mpr (by nlinarith only [hnz,hwa,mul_nonneg he hp.le])
    rw [indicator_of_notMem hj, sub_zero]
    by_cases hc : |z-1| < h
    · exact (div_nonpos_of_nonpos_of_nonneg (by linarith [hnear hc]) hp.le).trans he
    apply (le_abs_self _).trans
    apply env_bound hp
    have ho : h^2 ≤ (z-1)^2 := by
      simpa only [sq_abs] using pow_le_pow_left₀ hh.le (le_of_not_gt hc) 2
    have hm := mul_le_mul_of_nonneg_left ho (show 0 ≤ 2*B/h^2 by positivity)
    rw [div_mul_cancel₀ _ (by positivity : h^2 ≠ 0)] at hm
    calc
      _ ≤ B * (1 + (z-1)^2) := mul_le_mul_of_nonneg_right (bound z) (by positivity)
      _ ≤ C * ((z-1)^2/2) := by unfold C; linarith only [hm]
      _ ≤ C * symbol d z := mul_le_mul_of_nonneg_left (by linarith) hC
  have hjsub : J ⊆ Ioi (0 : ℝ) := fun z hz => lt_of_lt_of_le zero_lt_one hz.1
  rw [integral_sub (env_int C) hw, integral_indicator measurableSet_Icc,
      Measure.restrict_restrict_of_subset hjsub, setIntegral_const, Real.volume_real_Icc,
      smul_eq_mul, add_sub_cancel_left, max_eq_left hr.le] at hi
  have hwH : H ≤ r * W := by
    unfold W
    rw [← mul_div_assoc, le_div_iff₀ (by positivity)]
    nlinarith only [mul_le_mul_of_nonneg_left hrA hr.le]
  have ht : G - r * W < T := by
    unfold H at hwH
    linarith [le_abs_self (G-T)]
  exact hi.trans_lt ht

lemma shell_pos (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hs : ∀ᵐ y ∂μ, 0 < y ∧ y ≤ 2) : 0 < shell μ 1 := by
  have hn : ∀ᵐ y ∂μ, 0 < sinc y := by
    filter_upwards [hs] with y hy
    rcases hy with ⟨hy,hy'⟩
    rw [sinc_of_ne_zero hy.ne']
    exact div_pos (sin_pos_of_pos_of_lt_pi hy (by linarith [pi_gt_three])) hy
  have hI : Integrable sinc μ := by
    apply (integrable_const (μ := μ) (1 : ℝ)).mono' continuous_sinc.aestronglyMeasurable
    exact Eventually.of_forall fun y => (Real.norm_eq_abs _).trans_le (abs_sinc_le_one _)
  have hp : 0 < ∫ y, sinc y ∂μ := by
    apply (integral_pos_iff_support_of_nonneg_ae (hn.mono fun _ h => h.le) hI).mpr
    have he : Function.support sinc =ᵐ[μ] univ := by
      filter_upwards [hn] with y hy
      simp [Function.mem_support, hy.ne']
    rw [measure_congr he, measure_univ]
    exact zero_lt_one
  simpa [shell] using hp

lemma weighted_sinc (z : ℝ) {y : ℝ} (hy : 0 < y) : |z * sinc (z*y)| ≤ y⁻¹ := by
  by_cases hz : z = 0
  · simp [hz, hy.le]
  have he : z * sinc (z*y) = sin (z*y) * y⁻¹ := by
    rw [sinc_of_ne_zero (mul_ne_zero hz hy.ne')]
    field_simp
  rw [he, abs_mul, abs_of_pos (inv_pos.mpr hy)]
  exact mul_le_of_le_one_left (by positivity) (abs_sin_le_one _)

lemma weight_data (μ ν : Measure ℝ) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (hs : ∀ᵐ y ∂μ, 1 ≤ y) (hν : ∀ᵐ y ∂ν, 0 < y)
    (hi : Integrable (fun y : ℝ => y⁻¹) ν) :
    Continuous (weight μ ν) ∧ ∃ L, 0 ≤ L ∧ ∀ z, |weight μ ν z| ≤ L := by
  refine ⟨((continuous_id.pow 2).mul (shell_cont μ)).mul (shell_cont ν),
    ∫ y, y⁻¹ ∂ν, integral_nonneg_of_ae (hν.mono fun y hy => (inv_pos.mpr hy).le), ?_⟩
  intro z
  have hm : |z * shell μ z| ≤ 1 := by
    rw [shell, ← integral_const_mul, ← Real.norm_eq_abs]
    have h : ∀ᵐ y ∂μ, ‖z * sinc (z*y)‖ ≤ (1 : ℝ) := by
      filter_upwards [hs] with y hy
      rw [Real.norm_eq_abs]
      exact (weighted_sinc z (zero_lt_one.trans_le hy)).trans (inv_le_one_of_one_le₀ hy)
    simpa using norm_integral_le_of_norm_le_const h
  have hn : |z * shell ν z| ≤ ∫ y, y⁻¹ ∂ν := by
    rw [shell, ← integral_const_mul, ← Real.norm_eq_abs]
    apply norm_integral_le_of_norm_le hi
    filter_upwards [hν] with y hy
    exact (Real.norm_eq_abs _).trans_le (weighted_sinc z hy)
  rw [weight, show z^2 * shell μ z * shell ν z = (z * shell μ z) * (z * shell ν z) by ring,
      abs_mul]
  exact (mul_le_of_le_one_left (abs_nonneg _) hm).trans hn

/-- Two unit radial source laws, one unit finite-radius sampling law, and the same
strictly positive spin-two response gap. Uniform in the positive normalization
above a fixed floor and in independently bounded additive corrections. -/
theorem sampled_energy_sign_control (A B ν : Measure ℝ)
    [IsProbabilityMeasure A] [IsProbabilityMeasure B] [IsProbabilityMeasure ν]
    (hA : ∀ᵐ y ∂A, y ∈ Icc (4 : ℝ) 5)
    (hB : ∀ᵐ y ∂B, y ∈ Icc (3/2 : ℝ) 2)
    (hν : ∀ᵐ y ∂ν, y ∈ Ioc (0 : ℝ) 1)
    (hi : Integrable (fun y : ℝ => y⁻¹) ν) (m : ℝ) (hm : 0 < m) :
    ∀ T C : ℝ, ∃ e > (0 : ℝ), ∀ d ∈ Ioo (0 : ℝ) e,
      (∀ z > (0 : ℝ), d ≤ symbol d z) ∧ symbol d 1 = d ∧
      IntegrableOn (fun z => weight A ν z / symbol d z) (Ioi 0) ∧
      IntegrableOn (fun z => weight B ν z / symbol d z) (Ioi 0) ∧
      ∀ w ≥ m, ∀ u v : ℝ, |u| ≤ |C| → |v| ≤ |C| →
        sampled A ν d w u < -T ∧ T < sampled B ν d w v := by
  intro T C
  have hp := shell_pos ν (hν.mono fun y hy => ⟨hy.1, by linarith [hy.2]⟩)
  have hna : weight A ν 1 < 0 := by
    simpa [weight] using mul_neg_of_neg_of_pos (shell_neg A hA) hp
  have hnb : 0 < weight B ν 1 := by
    have hs := shell_pos B (hB.mono fun y hy => ⟨by linarith [hy.1],hy.2⟩)
    simpa [weight] using mul_pos hs hp
  obtain ⟨fa,ba⟩ := weight_data A ν (hA.mono fun y hy => by linarith [hy.1])
    (hν.mono fun _ hy => hy.1) hi
  obtain ⟨fb,bb⟩ := weight_data B ν (hB.mono fun y hy => by linarith [hy.1])
    (hν.mono fun _ hy => hy.1) hi
  let L := |T| + |C| + 1
  have hL : 0 < L := by unfold L; positivity
  obtain ⟨ea,hea,pa⟩ := gain fa hna ba (-L/m)
  have hneg : ∃ D, 0 ≤ D ∧ ∀ z, |(-weight B ν) z| ≤ D := by
    obtain ⟨D,hD,hh⟩ := bb
    exact ⟨D,hD,fun z => by simpa only [Pi.neg_apply, abs_neg] using hh z⟩
  obtain ⟨eb,heb,pb⟩ := gain fb.neg (neg_lt_zero.mpr hnb) hneg (-L/m)
  refine ⟨min (1/2) (min ea eb), by positivity, ?_⟩
  rintro d ⟨hd,hd'⟩
  simp only [lt_min_iff] at hd'
  obtain ⟨Da,hDa,hba⟩ := ba
  obtain ⟨Db,hDb,hbb⟩ := bb
  refine ⟨fun z hz => le_trans (le_add_of_nonneg_right (by positivity)) (lower hd'.1.le hz),
    by simp [symbol], finite fa hDa hba hd hd'.1.le, finite fb hDb hbb hd hd'.1.le, ?_⟩
  intro w hw u v hu hv
  have ha := (lt_div_iff₀' hm).mp (pa d ⟨hd,hd'.2.1⟩)
  have hb := (lt_div_iff₀' hm).mp (pb d ⟨hd,hd'.2.2⟩)
  simp only [Pi.neg_apply, neg_div, integral_neg, mul_neg, neg_lt_neg_iff] at hb
  have ha' := mul_le_mul_of_nonpos_right hw
    (le_of_not_gt fun hp => absurd (mul_pos hm hp) (not_lt.mpr (ha.le.trans (neg_nonpos.mpr hL.le))))
  have hb' := mul_le_mul_of_nonneg_right hw
    (nonneg_of_mul_nonneg_right (hL.le.trans hb.le) hm)
  unfold sampled L at *
  constructor
  · linarith [le_abs_self T,le_abs_self u]
  · linarith [le_abs_self T,neg_le_abs v]

end Energy28
