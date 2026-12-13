import Mathlib

open MeasureTheory Set Real Filter Topology

noncomputable section
namespace Leg28

def symbol (d z : ℝ) : ℝ := d + (1 - d) * (1 + z ^ 2 * (2 * log z - 1))

def shell (μ : Measure ℝ) (z : ℝ) : ℝ := ∫ y, sinc (z * y) ∂μ

def inner (n : ℕ) : ℝ := n * (2 * π)
def outer (m : ℕ) : ℝ := inner m + π

def numerator (μ : Measure ℝ) (n m : ℕ) (c l r z : ℝ) : ℝ :=
  shell μ z * (c * (∫ t in inner n..outer m, sinc (z*t)) +
    l * sinc (z * inner n) + r * sinc (z * outer m))

def below (μ : Measure ℝ) (n m : ℕ) (M d T C c l r : ℝ) : Prop :=
  IntegrableOn (fun z => numerator μ n m c l r z / symbol d z) (Ioi 0) ∧
  ∀ u : ℝ, |u| ≤ |C| →
    4 * M / π * (∫ z in Ioi (0 : ℝ), numerator μ n m c l r z / symbol d z) + u < -T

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

lemma separated {n m : ℕ} (hn : 1 ≤ n) (hnm : n ≤ m) :
    5 < inner n ∧ inner n < outer m := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hm' : (n : ℝ) ≤ m := by exact_mod_cast hnm
  unfold outer inner
  constructor
  · nlinarith [pi_gt_three]
  · nlinarith [pi_pos]

lemma sin_phase (n : ℕ) (t : ℝ) : sin t = sin (t - inner n) := by
  simp [inner]

lemma lobe_nonneg (n : ℕ) {t : ℝ} (ht : t ∈ Icc (inner n) (outer n)) : 0 ≤ sin t := by
  rw [sin_phase n]
  exact sin_nonneg_of_nonneg_of_le_pi (sub_nonneg.mpr ht.1) (by
    unfold outer at ht
    linarith [ht.2])

lemma lobe_pos {n : ℕ} (hn : 1 ≤ n) : 0 < ∫ t in inner n..outer n, sinc t := by
  obtain ⟨ha,hab⟩ := separated hn le_rfl
  apply intervalIntegral.integral_pos hab continuous_sinc.continuousOn
  · rintro t ⟨ht,ht'⟩
    have hp : 0 < t := by linarith
    rw [sinc_of_ne_zero hp.ne']
    exact div_nonneg (lobe_nonneg n ⟨ht.le,ht'⟩) hp.le
  · have hp : 0 < inner n + π/2 := by linarith [pi_pos]
    refine ⟨inner n + π/2, ?_, ?_⟩
    · unfold outer
      constructor <;> linarith [pi_pos]
    rw [sinc_of_ne_zero hp.ne', sin_phase n, add_sub_cancel_left, sin_pi_div_two]
    exact div_pos one_pos hp

lemma pair_nonneg {n : ℕ} (hn : 1 ≤ n) : 0 ≤ ∫ t in inner n..inner (n+1), sinc t := by
  obtain ⟨ha,hab⟩ := separated hn le_rfl
  have hstep : inner (n+1) = outer n + π := by
    simp only [inner, outer, Nat.cast_add, Nat.cast_one]
    ring
  have ca : Continuous (fun t : ℝ => sinc (t + π)) :=
    continuous_sinc.comp (continuous_id.add continuous_const)
  have he := intervalIntegral.integral_comp_add_right (a := inner n) (b := outer n) sinc π
  change (∫ t in inner n..outer n, sinc (t + π)) = ∫ t in outer n..outer n + π, sinc t at he
  rw [hstep, ← intervalIntegral.integral_add_adjacent_intervals (b := outer n)
      (continuous_sinc.intervalIntegrable _ _) (continuous_sinc.intervalIntegrable _ _),
    ← he, ← intervalIntegral.integral_add (continuous_sinc.intervalIntegrable _ _)
      (ca.intervalIntegrable _ _)]
  apply intervalIntegral.integral_nonneg hab.le
  intro t ht
  have hp : 0 < t := by linarith [ht.1]
  change 0 ≤ sinc t + sinc (t + π)
  rw [sinc_of_ne_zero hp.ne', sinc_of_ne_zero (by positivity : t + π ≠ 0),
    sin_add_pi, neg_div, ← sub_eq_add_neg, sub_nonneg]
  exact div_le_div_of_nonneg_left (lobe_nonneg n ht) hp (le_add_of_nonneg_right pi_pos.le)

lemma leg_pos {n m : ℕ} (hn : 1 ≤ n) (hnm : n ≤ m) :
    0 < ∫ t in inner n..outer m, sinc t := by
  have pairs : 0 ≤ ∫ t in inner n..inner m, sinc t := by
    induction m, hnm using Nat.le_induction with
    | base => simp
    | succ i hi ih =>
      rw [← intervalIntegral.integral_add_adjacent_intervals (b := inner i)
        (continuous_sinc.intervalIntegrable _ _) (continuous_sinc.intervalIntegrable _ _)]
      exact add_nonneg ih (pair_nonneg (hn.trans hi))
  rw [← intervalIntegral.integral_add_adjacent_intervals (b := inner m)
    (continuous_sinc.intervalIntegrable _ _) (continuous_sinc.intervalIntegrable _ _)]
  exact add_pos_of_nonneg_of_pos pairs (lobe_pos (hn.trans hnm))

lemma numerator_data (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hs : ∀ᵐ y ∂μ, y ∈ Icc (4 : ℝ) 5) {n m : ℕ} (hn : 1 ≤ n) (hnm : n ≤ m)
    {c : ℝ} (hc : 0 < c) (l r : ℝ) :
    Continuous (numerator μ n m c l r) ∧ numerator μ n m c l r 1 < 0 ∧
    ∃ B : ℝ, 0 ≤ B ∧ ∀ z, |numerator μ n m c l r z| ≤ B := by
  obtain ⟨ha,hab⟩ := separated hn hnm
  let ν := volume.restrict (Ioc (inner n) (outer m))
  have eq (z : ℝ) : numerator μ n m c l r z = shell μ z *
      (c * shell ν z + l * sinc (z * inner n) + r * sinc (z * outer m)) := by
    unfold numerator
    rw [intervalIntegral.integral_of_le hab.le]
    rfl
  refine ⟨?_, ?_, ?_⟩
  · rw [funext eq]
    exact (shell_cont μ).mul (((continuous_const.mul (shell_cont ν)).add
      (continuous_const.mul (continuous_sinc.comp (continuous_id.mul continuous_const)))).add
      (continuous_const.mul (continuous_sinc.comp (continuous_id.mul continuous_const))))
  · have si : sinc (inner n) = 0 := by
      rw [sinc_of_ne_zero (by linarith : inner n ≠ 0), sin_phase n, sub_self, sin_zero, zero_div]
    have so : sinc (outer m) = 0 := by
      rw [sinc_of_ne_zero (by linarith : outer m ≠ 0), sin_phase m, outer, add_sub_cancel_left,
        sin_pi, zero_div]
    simpa [numerator, si, so] using mul_neg_of_neg_of_pos (shell_neg μ hs)
      (mul_pos hc (leg_pos hn hnm))
  · refine ⟨μ.real univ * (|c| * ν.real univ + |l| + |r|), by positivity, fun z => ?_⟩
    rw [eq, abs_mul]
    apply mul_le_mul (shell_bound μ z) _ (abs_nonneg _) (by positivity)
    refine (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add ?_ ?_)) ?_)
    · rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (shell_bound ν z) (abs_nonneg _)
    · rw [abs_mul]
      exact mul_le_of_le_one_right (abs_nonneg _) (abs_sinc_le_one _)
    · rw [abs_mul]
      exact mul_le_of_le_one_right (abs_nonneg _) (abs_sinc_le_one _)

/-- In order: the four first variations P−L, T∞−P, T_inner−P, T_outer−P.
The same gap works for all four, uniformly in bounded additive corrections. -/
theorem exterior_leg_comparison (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hs : ∀ᵐ y ∂μ, y ∈ Icc (4 : ℝ) 5) (M : ℝ) (hM : 0 < M)
    (n m : ℕ) (hn : 1 ≤ n) (hnm : n ≤ m) :
    5 < inner n ∧ inner n < outer m ∧
    ∀ T C : ℝ, ∃ e > (0 : ℝ), ∀ d ∈ Ioo (0 : ℝ) e,
      (∀ z > (0 : ℝ), d ≤ symbol d z) ∧ symbol d 1 = d ∧
      below μ n m M d T C (1/3) (inner n/3) (-outer m/3) ∧
      below μ n m M d T C (2/3) 0 0 ∧
      below μ n m M d T C (2/3) (-(2/3)*(outer m-inner n)) 0 ∧
      below μ n m M d T C (2/3) 0 (-(2/3)*(outer m-inner n)) := by
  obtain ⟨ha,hab⟩ := separated hn hnm
  refine ⟨ha,hab,?_⟩
  intro T C
  have row (c l r : ℝ) (hc : 0 < c) : ∃ e > (0 : ℝ), ∀ d ∈ Ioo (0 : ℝ) e,
      below μ n m M d T C c l r := by
    obtain ⟨hf,hneg,hb⟩ := numerator_data μ hs hn hnm hc l r
    obtain ⟨e,he,hh⟩ := gain hf hneg hb ((-T - |C|)/(4*M/π))
    obtain ⟨B,hB,hb'⟩ := hb
    refine ⟨min (1/2) e,by positivity,?_⟩
    rintro d ⟨hd,hd'⟩
    obtain ⟨hd2,hde⟩ := lt_min_iff.mp hd'
    refine ⟨finite hf hB hb' hd hd2.le, fun u hu => ?_⟩
    have ht := (lt_div_iff₀' (by positivity : 0 < 4*M/π)).mp (hh d ⟨hd,hde⟩)
    linarith [le_abs_self u]
  obtain ⟨p,hp,pp⟩ := row (1/3) (inner n/3) (-outer m/3) (by norm_num)
  obtain ⟨q,hq,pq⟩ := row (2/3) 0 0 (by norm_num)
  obtain ⟨a,ha',pa⟩ := row (2/3) (-(2/3)*(outer m-inner n)) 0 (by norm_num)
  obtain ⟨b,hb',pb⟩ := row (2/3) 0 (-(2/3)*(outer m-inner n)) (by norm_num)
  refine ⟨min (1/2) (min (min p q) (min a b)), by positivity, ?_⟩
  rintro d ⟨hd,hd'⟩
  simp only [lt_min_iff] at hd'
  exact ⟨fun z hz => le_trans (le_add_of_nonneg_right (by positivity)) (lower hd'.1.le hz),
    by simp [symbol], pp d ⟨hd,hd'.2.1.1⟩, pq d ⟨hd,hd'.2.1.2⟩,
    pa d ⟨hd,hd'.2.2.1⟩, pb d ⟨hd,hd'.2.2.2⟩⟩

end Leg28
