import Mathlib

open MeasureTheory Set Real Filter Topology

noncomputable section
namespace Joint28

def symbol (d z : ℝ) : ℝ := d + (1 - d) * (1 + z ^ 2 * (2 * log z - 1))

def shell (μ : Measure ℝ) (z : ℝ) : ℝ := ∫ y, sinc (z * y) ∂μ

def numerator (μ : Measure ℝ) (c z : ℝ) : ℝ :=
  shell μ z * ((∫ t in (0 : ℝ)..2 * π, sinc (z * t)) - c * (2 * π) * sinc (z * (2 * π)))

def shift (μ : Measure ℝ) (M c d : ℝ) : ℝ :=
  4 * M / π * (∫ z in Ioi (0 : ℝ), numerator μ c z / symbol d z) - (1 - c) * M / 2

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

lemma shell_bound (ν : Measure ℝ) [IsFiniteMeasure ν] (z : ℝ) :
    |shell ν z| ≤ ν.real univ := by
  rw [← Real.norm_eq_abs, ← one_mul (ν.real univ)]
  exact norm_integral_le_of_norm_le_const (Eventually.of_forall fun y =>
    (Real.norm_eq_abs _).trans_le (abs_sinc_le_one _))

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

lemma sine_area : 0 < ∫ t in (0 : ℝ)..2*π, sinc t := by
  have ca : Continuous (fun x : ℝ => sinc (x + π)) :=
    continuous_sinc.comp (continuous_id.add continuous_const)
  have he := intervalIntegral.integral_comp_add_right (a := 0) (b := π) sinc π
  rw [zero_add, ← two_mul] at he
  rw [← intervalIntegral.integral_add_adjacent_intervals (b := π)
      (continuous_sinc.intervalIntegrable _ _) (continuous_sinc.intervalIntegrable _ _),
    ← he, ← intervalIntegral.integral_add (continuous_sinc.intervalIntegrable _ _)
      (ca.intervalIntegrable _ _)]
  apply intervalIntegral.integral_pos pi_pos (continuous_sinc.add ca).continuousOn
  · rintro t ⟨ht,hπ⟩
    change 0 ≤ sinc t + sinc (t + π)
    rw [sinc_of_ne_zero ht.ne', sinc_of_ne_zero (by positivity : t + π ≠ 0),
      sin_add_pi, neg_div, ← sub_eq_add_neg, sub_nonneg]
    exact div_le_div_of_nonneg_left (sin_nonneg_of_nonneg_of_le_pi ht.le hπ) ht
      (le_add_of_nonneg_right pi_pos.le)
  · refine ⟨0, ⟨le_rfl, pi_pos.le⟩, ?_⟩
    simp [sinc_of_ne_zero pi_pos.ne']

lemma numerator_data (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hs : ∀ᵐ y ∂μ, y ∈ Icc (4 : ℝ) 5) (c : ℝ) :
    Continuous (numerator μ c) ∧ numerator μ c 1 < 0 ∧
    ∃ B : ℝ, 0 ≤ B ∧ ∀ z, |numerator μ c z| ≤ B := by
  let ν := volume.restrict (Ioc (0 : ℝ) (2*π))
  have eq (z : ℝ) : numerator μ c z = shell μ z * (shell ν z - c * (2*π) * sinc (z*(2*π))) := by
    unfold numerator
    rw [intervalIntegral.integral_of_le (by positivity : (0 : ℝ) ≤ 2*π)]
    rfl
  refine ⟨?_, ?_, ?_⟩
  · rw [funext eq]
    exact (shell_cont μ).mul ((shell_cont ν).sub (continuous_const.mul
      (continuous_sinc.comp (continuous_id.mul continuous_const))))
  · have hsi : sinc (2*π) = 0 := by rw [sinc_of_ne_zero (by positivity), sin_two_pi, zero_div]
    simpa [numerator, hsi] using mul_neg_of_neg_of_pos (shell_neg μ hs) sine_area
  · refine ⟨μ.real univ * (ν.real univ + |c * (2*π)|), by positivity, fun z => ?_⟩
    rw [eq, abs_mul]
    apply mul_le_mul (shell_bound μ z) _ (abs_nonneg _) (by positivity)
    refine (abs_sub _ _).trans (add_le_add (shell_bound ν z) ?_)
    rw [abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg _) (abs_sinc_le_one _)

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

/-- The two half-delay coefficients at KR = 2π, for a positive radial mass law
supported on 4 ≤ Kr ≤ 5, in the unreduced static response with scalar factor 1. -/
theorem simultaneous_advance (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hs : ∀ᵐ y ∂μ, y ∈ Icc (4 : ℝ) 5) (M : ℝ) (hM : 0 < M) :
    ∀ B : ℝ, ∃ e > (0 : ℝ), ∀ d ∈ Ioo (0 : ℝ) e,
      (∀ z > (0 : ℝ), d ≤ symbol d z) ∧
      (∀ c : ℝ, IntegrableOn (fun z => numerator μ c z / symbol d z) (Ioi 0)) ∧
      shift μ M (1 / 3) d < -B ∧ shift μ M 1 d < -B := by
  intro B
  have hc (c : ℝ) : ∃ e > (0 : ℝ), ∀ d ∈ Ioo (0 : ℝ) e, shift μ M c d < -B := by
    obtain ⟨hf,hn,hb⟩ := numerator_data μ hs c
    obtain ⟨e,he,hh⟩ := gain hf hn hb ((-B + (1-c)*M/2) / (4*M/π))
    refine ⟨e,he,fun d hd => ?_⟩
    unfold shift
    exact (sub_lt_iff_lt_add).mpr ((lt_div_iff₀' (by positivity)).mp (hh d hd))
  obtain ⟨u,hu,pu⟩ := hc (1/3)
  obtain ⟨v,hv,pv⟩ := hc 1
  refine ⟨min (1/2) (min u v), by positivity, ?_⟩
  rintro d ⟨hd,hd'⟩
  simp only [lt_min_iff] at hd'
  refine ⟨fun z hz => ?_, fun c => ?_, pu d ⟨hd,hd'.2.1⟩, pv d ⟨hd,hd'.2.2⟩⟩
  · exact le_trans (le_add_of_nonneg_right (by positivity)) (lower hd'.1.le hz)
  · obtain ⟨hf,_,B',hB',hb⟩ := numerator_data μ hs c
    exact finite hf hB' hb hd hd'.1.le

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

private theorem implicitJet28
    {X Y Z : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] [CompleteSpace Y]
    [NormedAddCommGroup Z] [NormedSpace ℝ Z] [CompleteSpace Z]
    {P : X × Y → Z} {D : X × Y →L[ℝ] Z} {u x : X} {w y : Y}
    (hd : HasStrictFDerivAt P D (u, w))
    (hi : (D.comp (ContinuousLinearMap.inr ℝ X Y)).IsInvertible) (hv : D (x, y) = 0) :
    ∃ (f : X → Y) (d : X →L[ℝ] Y), f u = w ∧ HasFDerivAt f d u ∧ d x = y ∧
      (∀ᶠ t in 𝓝 u, ContinuousAt f t ∧ P (t, f t) = P (u, w)) ∧
      (∀ᶠ p in 𝓝 (u, w), P p = P (u, w) ↔ f p.1 = p.2) := by
  have hu := hd.eventually_apply_eq_iff_implicitFunctionOfProdDomain hi
  have hf := hd.hasStrictFDerivAt_implicitFunctionOfProdDomain hi
  refine ⟨_, _, hu.self_of_nhds.mp rfl, hf.hasFDerivAt, ?_, ?_, hu⟩
  · change -((D.comp (ContinuousLinearMap.inr ℝ X Y)).inverse (D (x, 0))) = y
    rw [neg_eq_iff_eq_neg, hi.inverse_apply_eq]
    change D (x, 0) = D (0, -y)
    rw [← sub_eq_zero, ← map_sub, show ((x, 0) : X × Y) - (0, -y) = (x, y) by simp, hv]
  · obtain ⟨K, s, hs, hl⟩ := hf.exists_lipschitzOnWith
    have hs' : ∀ᶠ t in 𝓝 u, s ∈ 𝓝 t := eventually_eventually_nhds.mpr hs
    filter_upwards [hs', hd.eventually_apply_implicitFunctionOfProdDomain hi] with t ht hp
    exact ⟨hl.continuousOn.continuousAt ht, hp⟩

private theorem shorter28 {f : ℝ → ℝ} {R a : ℝ} (h : HasDerivAt f a 0)
    (h0 : f 0 = R) (hr : 0 < R) (ha : a < 0) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < f t ∧ f t < R := by
  have hp := h.continuousAt.eventually (eventually_gt_nhds (h0.symm ▸ hr : 0 < f 0))
  have hm := (h.tendsto_slope.mono_left (nhdsGT_le_nhdsNE 0)).eventually (eventually_lt_nhds ha)
  filter_upwards [hp.filter_mono nhdsWithin_le_nhds, hm, self_mem_nhdsWithin] with t ht hs hpos
  rw [slope_def_field, sub_zero, h0, div_lt_iff₀ (show 0 < t from hpos), zero_mul, sub_neg] at hs
  exact ⟨ht, hs⟩

/-- An implicit field equation and an implicit fixed-areal-radius endpoint.
Only derivatives of ambient maps are supplied, not derivatives along a branch. -/
theorem compactClockLift28
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    (Φ : ℝ × E → F) (D : ℝ × E →L[ℝ] F) (v : E)
    (h0 : Φ (0, 0) = 0) (hd : HasStrictFDerivAt Φ D (0, 0))
    (hi : (D.comp (ContinuousLinearMap.inr ℝ ℝ E)).IsInvertible) (hv : D (1, v) = 0)
    (R I U V : ℝ) (hr : 0 < R)
    (A J N : E × ℝ → ℝ) (DA DJ DN : E × ℝ →L[ℝ] ℝ)
    (ha0 : A (0, R) = R) (ha : HasStrictFDerivAt A DA (0, R))
    (hav : DA (v, 0) = R * V) (hal : DA (0, 1) = 1)
    (hj0 : J (0, R) = R) (hj : HasFDerivAt J DJ (0, R))
    (hjv : DJ (v, 0) = I) (hjl : DJ (0, 1) = 1)
    (hn0 : N (0, R) = 1) (hn : HasFDerivAt N DN (0, R))
    (hnv : DN (v, 0) = -U) (hnl : DN (0, 1) = 0)
    (hinf : I - R * V < 0) (hrec : I - R * (U + V) < 0) :
    ∃ (γ : ℝ → E) (l : ℝ → ℝ), γ 0 = 0 ∧ l 0 = R ∧
      HasDerivAt γ v 0 ∧ HasDerivAt l (-(R * V)) 0 ∧
      (∀ᶠ t in 𝓝 (0 : ℝ), ContinuousAt γ t ∧ ContinuousAt l t ∧
        Φ (t, γ t) = 0 ∧ A (γ t, l t) = R ∧ 0 < l t) ∧
      (∀ᶠ p in 𝓝 ((0, 0) : ℝ × E), Φ p = 0 ↔ γ p.1 = p.2) ∧
      HasDerivAt (fun t => J (γ t, l t)) (I - R * V) 0 ∧
      HasDerivAt (fun t => N (γ t, l t) * J (γ t, l t)) (I - R * (U + V)) 0 ∧
      (∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < J (γ t, l t) ∧ J (γ t, l t) < R ∧
        0 < N (γ t, l t) * J (γ t, l t) ∧ N (γ t, l t) * J (γ t, l t) < R) := by
  obtain ⟨γ, d, hγ, hγd, hdv, he, hu⟩ := implicitJet28 hd hi hv
  have hγv : HasDerivAt γ v 0 := hdv ▸ hγd.hasDerivAt
  have hlin (L : E × ℝ →L[ℝ] ℝ) (s : ℝ) : L (v, s) = L (v, 0) + s * L (0, 1) := by
    rw [show (v, s) = (v, (0 : ℝ)) + s • ((0, 1) : E × ℝ) by simp, map_add, map_smul, smul_eq_mul]
  have hai : (DA.comp (ContinuousLinearMap.inr ℝ E ℝ)).IsInvertible := by
    refine ⟨ContinuousLinearEquiv.refl ℝ ℝ, ?_⟩
    ext
    exact hal.symm
  have hdir : DA (v, -(R * V)) = 0 := by rw [hlin, hav, hal, mul_one, add_neg_cancel]
  obtain ⟨L, dL, hL, hLd, hLv, hLe, _⟩ := implicitJet28 ha hai hdir
  have hl : HasDerivAt (L ∘ γ) (-(R * V)) 0 := by
    rw [← hLv]
    exact hLd.comp_hasDerivAt_of_eq 0 hγv hγ.symm
  have hl0 : (L ∘ γ) 0 = R := by simp [hγ, hL]
  let p := fun t => (γ t, (L ∘ γ) t)
  have hp : (0, R) = p 0 := by simp only [p, hγ, hl0]
  have hJ : HasDerivAt (J ∘ p) (I - R * V) 0 := by
    have q := hj.comp_hasDerivAt_of_eq 0 (hγv.prodMk hl) hp
    rwa [hlin, hjv, hjl, mul_one, ← sub_eq_add_neg] at q
  have hN : HasDerivAt (N ∘ p) (-U) 0 := by
    have q := hn.comp_hasDerivAt_of_eq 0 (hγv.prodMk hl) hp
    rwa [hlin, hnv, hnl, mul_zero, add_zero] at q
  have hJ0 : (J ∘ p) 0 = R := by rw [Function.comp_apply, ← hp, hj0]
  have hN0 : (N ∘ p) 0 = 1 := by rw [Function.comp_apply, ← hp, hn0]
  have hNJ : HasDerivAt ((N ∘ p) * (J ∘ p)) (I - R * (U + V)) 0 := by
    have q := hN.mul hJ
    rwa [hN0, hJ0, show -U * R + 1 * (I - R * V) = I - R * (U + V) by ring] at q
  refine ⟨γ, L ∘ γ, hγ, hl0, hγv, hl, ?_, ?_, hJ, hNJ, ?_⟩
  · have ht : Tendsto γ (𝓝 0) (𝓝 0) := by simpa [hγ] using hγv.continuousAt.tendsto
    have hpos := hl.continuousAt.eventually (eventually_gt_nhds (hl0.symm ▸ hr : 0 < (L ∘ γ) 0))
    filter_upwards [he, ht.eventually hLe, hpos] with t h1 h2 h3
    exact ⟨h1.1, h2.1.comp h1.1, h1.2.trans h0, h2.2.trans ha0, h3⟩
  · rwa [h0] at hu
  · have hNJ0 : ((N ∘ p) * (J ∘ p)) 0 = R := by rw [Pi.mul_apply, hN0, hJ0, one_mul]
    filter_upwards [shorter28 hJ hJ0 hr hinf, shorter28 hNJ hNJ0 hr hrec] with t h1 h2
    exact ⟨h1.1, h1.2, h2⟩

/-- One field operator with two source coordinates, one sampled observable, and
an implicitly calibrated endpoint on the first branch. All derivative data are
ambient. The positive-gap threshold precedes the nonlinear problem data. -/
theorem simultaneous_branches (A B ν : Measure ℝ)
    [IsProbabilityMeasure A] [IsProbabilityMeasure B] [IsProbabilityMeasure ν]
    (hA : ∀ᵐ y ∂A, y ∈ Icc (4 : ℝ) 5)
    (hB : ∀ᵐ y ∂B, y ∈ Icc (3/2 : ℝ) 2)
    (hν : ∀ᵐ y ∂ν, y ∈ Ioc (0 : ℝ) 1)
    (hint : Integrable (fun y : ℝ => y⁻¹) ν)
    (M m C : ℝ) (hM : 0 < M) (hm : 0 < m) :
    ∃ e ∈ Ioc (0 : ℝ) (1/2), ∀ d ∈ Ioo (0 : ℝ) e,
      (∀ z > (0 : ℝ), d ≤ symbol d z) ∧ symbol d 1 = d ∧
      (∀ c : ℝ, IntegrableOn (fun z => numerator A c z / symbol d z) (Ioi 0)) ∧
      IntegrableOn (fun z => weight A ν z / symbol d z) (Ioi 0) ∧
      IntegrableOn (fun z => weight B ν z / symbol d z) (Ioi 0) ∧
      ∀ {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
        [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
        (Φ : (ℝ × ℝ) × E → F) (D : (ℝ × ℝ) × E →L[ℝ] F) (a b : E),
        Φ (0, 0) = 0 → HasStrictFDerivAt Φ D (0, 0) →
        (D.comp (ContinuousLinearMap.inr ℝ (ℝ × ℝ) E)).IsInvertible →
        D ((1, 0), a) = 0 → D ((0, 1), b) = 0 →
        ∀ (Q : E → ℝ) (DQ : E →L[ℝ] ℝ) (w u v : ℝ),
        Q 0 = 0 → HasFDerivAt Q DQ 0 → m ≤ w → |u| ≤ |C| → |v| ≤ |C| →
        DQ a = sampled A ν d (M*w) u → DQ b = sampled B ν d (M*w) v →
        ∀ (R I U V δ : ℝ) (P J N : E × ℝ → ℝ) (DP DJ DN : E × ℝ →L[ℝ] ℝ),
        0 < R → P (0, R) = R → HasStrictFDerivAt P DP (0, R) →
        DP (a, 0) = R * V → DP (0, 1) = 1 →
        J (0, R) = R → HasFDerivAt J DJ (0, R) → DJ (a, 0) = I → DJ (0, 1) = 1 →
        N (0, R) = 1 → HasFDerivAt N DN (0, R) → DN (a, 0) = -U → DN (0, 1) = 0 →
        δ ≤ M/3 → I - R * V = shift A M (1/3) d + δ →
        I - R * (U + V) = shift A M 1 d →
        ∃ (γ η : ℝ → E) (l : ℝ → ℝ), γ 0 = 0 ∧ η 0 = 0 ∧ l 0 = R ∧
          HasDerivAt γ a 0 ∧ HasDerivAt η b 0 ∧ HasDerivAt l (-(R * V)) 0 ∧
          (∀ᶠ p in 𝓝 ((0, 0) : ℝ × E),
            (Φ ((p.1, 0), p.2) = 0 ↔ γ p.1 = p.2) ∧
            (Φ ((0, p.1), p.2) = 0 ↔ η p.1 = p.2)) ∧
          (∀ᶠ t in 𝓝[>] (0 : ℝ), ContinuousAt γ t ∧ ContinuousAt η t ∧ ContinuousAt l t ∧
            Φ ((t, 0), γ t) = 0 ∧ Φ ((0, t), η t) = 0 ∧
            Q (γ t) < 0 ∧ 0 < Q (η t) ∧
            P (γ t, l t) = R ∧ 0 < l t ∧ 0 < J (γ t, l t) ∧ J (γ t, l t) < R ∧
            0 < N (γ t, l t) * J (γ t, l t) ∧ N (γ t, l t) * J (γ t, l t) < R) := by
  obtain ⟨e₁,h₁,k₁⟩ := simultaneous_advance A hA M hM M
  obtain ⟨e₂,h₂,k₂⟩ := sampled_energy_sign_control A B ν hA hB hν hint (M*m)
    (mul_pos hM hm) 0 C
  refine ⟨min (1/2) (min e₁ e₂), ⟨by positivity, min_le_left _ _⟩, ?_⟩
  rintro d ⟨hd,hd'⟩
  simp only [lt_min_iff] at hd'
  obtain ⟨_,ig,ginf,grec⟩ := k₁ d ⟨hd,hd'.2.1⟩
  obtain ⟨hs,hs',iA,iB,energy⟩ := k₂ d ⟨hd,hd'.2.2⟩
  refine ⟨hs,hs',ig,iA,iB,?_⟩
  intro E F _ _ _ _ _ _ Φ D a b h0 hD hi ha hb Q DQ w u v hq0 hq hw hu hv hqa hqb
    R I U V δ P J N DP DJ DN hr hp0 hp hpv hpl hj0 hj hjv hjl hn0 hn hnv hnl hδ hcal hprop
  obtain ⟨ea,eb⟩ := energy (M*w) (mul_le_mul_of_nonneg_left hw hM.le) u v hu hv
  rw [neg_zero, ← hqa] at ea
  rw [← hqb] at eb
  have hclock : I - R * V < 0 := by linarith only [hcal,hδ,hM,ginf]
  have hproper : I - R * (U + V) < 0 := by linarith only [hprop,hM,grec]
  let ia := (ContinuousLinearMap.inl ℝ ℝ ℝ).prodMap (ContinuousLinearMap.id ℝ E)
  let ib := (ContinuousLinearMap.inr ℝ ℝ ℝ).prodMap (ContinuousLinearMap.id ℝ E)
  have da : HasStrictFDerivAt (fun p => Φ (ia p)) (D.comp ia) (0, 0) :=
    HasStrictFDerivAt.comp (0, 0) (g := Φ) (f := ia) hD ia.hasStrictFDerivAt
  have db : HasStrictFDerivAt (fun p => Φ (ib p)) (D.comp ib) (0, 0) :=
    HasStrictFDerivAt.comp (0, 0) (g := Φ) (f := ib) hD ib.hasStrictFDerivAt
  obtain ⟨γ,l,ga,gl,dγ,dl,solveA,uniqA,_,_,clock⟩ := compactClockLift28 _ _ a
    h0 da hi ha R I U V hr P J N DP DJ DN hp0 hp hpv hpl hj0 hj hjv hjl hn0 hn hnv hnl
    hclock hproper
  obtain ⟨η,dη,gb,hη,jet,solveB,uniqB⟩ := implicitJet28 db hi (x := (1 : ℝ)) (y := b) hb
  have dη' : HasDerivAt η b 0 := jet ▸ hη.hasDerivAt
  have decr := hq.comp_hasDerivAt_of_eq 0 dγ ga.symm
  have incr := hq.comp_hasDerivAt_of_eq 0 dη' gb.symm
  have neg := (decr.tendsto_slope.mono_left (nhdsGT_le_nhdsNE 0)).eventually
    (eventually_lt_nhds ea)
  have pos := (incr.tendsto_slope.mono_left (nhdsGT_le_nhdsNE 0)).eventually
    (eventually_gt_nhds eb)
  refine ⟨γ,η,l,ga,gb,gl,dγ,dη',dl,?_,?_⟩
  · filter_upwards [uniqA,uniqB] with p qa qb
    exact ⟨qa, (iff_of_eq (congrArg (fun r => Φ (ib p) = r) h0.symm)).trans qb⟩
  filter_upwards [self_mem_nhdsWithin,neg,pos,clock,solveA.filter_mono nhdsWithin_le_nhds,
    solveB.filter_mono nhdsWithin_le_nhds] with t ht hn' hp' hc sa sb
  have ht' : 0 < t := ht
  rw [slope_def_field, sub_zero, Function.comp_apply, Function.comp_apply, ga, hq0, sub_zero,
    div_lt_iff₀ ht', zero_mul] at hn'
  rw [slope_def_field, sub_zero, Function.comp_apply, Function.comp_apply, gb, hq0, sub_zero,
    lt_div_iff₀ ht', zero_mul] at hp'
  exact ⟨sa.1,sb.1,sa.2.1,sa.2.2.1,sb.2.trans h0,hn',hp',sa.2.2.2.1,sa.2.2.2.2,hc⟩

end Joint28
