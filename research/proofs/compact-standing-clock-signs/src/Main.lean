import Mathlib

noncomputable section
namespace Osc30
open Real MeasureTheory

def ω : ℝ := 20 * π
def k : ℝ := √(ω ^ 2 - 20 ^ 2)
def U (r : ℝ) := sin (k * r) / r
def D : ℝ := sin (k * 4) - sin (k * 3)
def I : ℝ := ∫ r in (3:ℝ)..4, U r

private lemma freq : k ^ 2 + 20 ^ 2 = ω ^ 2 ∧ 59 < k ∧ k < 60 ∧
    12 / 100 < 19 * π - k ∧ 19 * π - k < 14 / 100 := by
  have h : 0 ≤ ω ^ 2 - 20 ^ 2 := by unfold ω; nlinarith [pi_gt_d4]
  have e : k ^ 2 + 20 ^ 2 = ω ^ 2 := by rw [k, Real.sq_sqrt h]; ring
  have p : 0 ≤ k := Real.sqrt_nonneg _
  refine ⟨e, ?_, ?_, ?_, ?_⟩ <;> unfold ω at e <;> nlinarith [pi_gt_d4, pi_lt_d4]

private lemma poscos {x b : ℝ} (h : 0 ≤ x) (hb : x ≤ b) : 1 - b ^ 2 / 2 ≤ cos x := by
  nlinarith [one_sub_sq_div_two_le_cos (x := x)]

private lemma phase : D < -1 / 2 ∧ cos (k * 3) < -4 / 5 ∧ 4 / 5 < cos (k * 4) ∧
    sin (k * (7 / 2)) > 0 := by
  let d := 19 * π - k
  have lo : 12 / 100 < d := freq.2.2.2.1
  have hi : d < 14 / 100 := freq.2.2.2.2
  have sa : 1 / 4 < sin (3 * d) := by
    have h := poscos (x := π / 2 - 3 * d) (b := 122 / 100)
      (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])
    rw [← sin_pi_div_two_sub, sub_sub_cancel] at h
    linarith
  have sb : 1 / 4 < sin (4 * d) := by
    have h := poscos (x := π / 2 - 4 * d) (b := 122 / 100)
      (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])
    rw [← sin_pi_div_two_sub, sub_sub_cancel] at h
    linarith
  have ca := poscos (x := 3 * d) (b := 14 / 25) (by linarith) (by linarith)
  have cb := poscos (x := 4 * d) (b := 14 / 25) (by linarith) (by linarith)
  have cm := poscos (x := 7 / 2 * d) (b := 14 / 25) (by linarith) (by linarith)
  have ha : k * 3 = (π - 3 * d) + (28:ℕ) * (2 * π) := by unfold d; norm_num; ring
  have hb : k * 4 = -(4 * d) + (38:ℕ) * (2 * π) := by unfold d; norm_num; ring
  have hm : k * (7 / 2) = (π / 2 - 7 / 2 * d) + (33:ℕ) * (2 * π) := by unfold d; norm_num; ring
  unfold D
  rw [ha, hb, hm, sin_add_nat_mul_two_pi, sin_add_nat_mul_two_pi, sin_add_nat_mul_two_pi,
    cos_add_nat_mul_two_pi, cos_add_nat_mul_two_pi, sin_pi_sub, cos_pi_sub, cos_neg, sin_neg,
    sin_pi_div_two_sub]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

private lemma integral : -1 / 40 < I ∧ I < -1 / 200 := by
  have h34 : (3:ℝ) ≤ 4 := by norm_num
  let g := fun r => cos (k * r) / r ^ 2
  have hu : IntervalIntegrable U volume 3 4 := by
    apply ContinuousOn.intervalIntegrable_of_Icc h34
    unfold U
    exact ContinuousOn.div (by fun_prop) continuousOn_id (fun x hx => by
      change x ≠ 0; linarith [hx.1])
  have hg : IntervalIntegrable g volume 3 4 := by
    apply ContinuousOn.intervalIntegrable_of_Icc h34
    exact ContinuousOn.div (by fun_prop) (by fun_prop) (fun x hx => by
      change x ^ 2 ≠ 0; exact pow_ne_zero _ (by linarith [hx.1]))
  have hd : ∀ r ∈ Set.uIcc (3:ℝ) 4, HasDerivAt (fun x => -cos (k * x) / x)
      (k * U r + g r) r := by
    rw [Set.uIcc_of_le h34]
    intro r hr
    have ne : r ≠ 0 := by linarith [hr.1]
    convert ((((hasDerivAt_id' r).const_mul k).cos.neg).div (hasDerivAt_id' r) ne) using 1
    unfold U g
    simp only [Pi.neg_apply]
    field_simp
    ring
  have eq := intervalIntegral.integral_eq_sub_of_hasDerivAt hd ((hu.const_mul k).add hg)
  rw [intervalIntegral.integral_add (hu.const_mul k) hg, intervalIntegral.integral_const_mul] at eq
  have low := intervalIntegral.integral_mono_on h34 (intervalIntegrable_const (c := (-1 / 9 : ℝ))) hg
    (fun x hx => by
      change -1 / 9 ≤ cos (k * x) / x ^ 2
      rw [le_div_iff₀ (by nlinarith [hx.1] : 0 < x ^ 2)]
      nlinarith [neg_one_le_cos (k * x), hx.1])
  have upp := intervalIntegral.integral_mono_on h34 hg (intervalIntegrable_const (c := (1 / 9 : ℝ)))
    (fun x hx => by
      change cos (k * x) / x ^ 2 ≤ 1 / 9
      rw [div_le_iff₀ (by nlinarith [hx.1] : 0 < x ^ 2)]
      nlinarith [cos_le_one (k * x), hx.1])
  rw [intervalIntegral.integral_const, smul_eq_mul] at low upp
  obtain ⟨_, a, b, _⟩ := phase
  obtain ⟨_, l, u, _⟩ := freq
  have kp : 0 < k := by linarith
  unfold I
  constructor <;> apply lt_of_mul_lt_mul_left _ kp.le <;>
    linarith [cos_le_one (k * 4), neg_one_le_cos (k * 3)]

private lemma density : deriv (deriv (fun r => r * U r)) (7 / 2) / (7 / 2) < 0 := by
  have h : (fun r => r * U r) =ᶠ[nhds (7 / 2 : ℝ)] (fun x => sin (k * x)) := by
    filter_upwards [isOpen_ne.mem_nhds (show (7 / 2 : ℝ) ≠ 0 by norm_num)] with x hx
    exact mul_div_cancel₀ _ hx
  have df : deriv (fun x => sin (k * x)) = fun x => cos (k * x) * k := by
    funext x
    simpa only [mul_one] using (((hasDerivAt_id' x).const_mul k).sin).deriv
  rw [h.deriv.deriv_eq, df, ((((hasDerivAt_id' (7 / 2)).const_mul k).cos).mul_const k).deriv]
  have p : 0 < k := by linarith [freq.2.1]
  exact div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos
    (mul_neg_of_neg_of_pos (neg_lt_zero.mpr phase.2.2.2) (by positivity)) p) (by norm_num)

private lemma timing (n : ℕ) : cos (ω * n) = 1 ∧ (∫ t in (0:ℝ)..n, cos (ω * t)) = 0 ∧
    (∫ t in (0:ℝ)..n, (n - t) * cos (ω * t)) = 0 := by
  have e : ω * n = 0 + (↑(10 * n) : ℝ) * (2 * π) := by unfold ω; push_cast; ring
  have c : cos (ω * n) = 1 := by rw [e, cos_add_nat_mul_two_pi, cos_zero]
  have s : sin (ω * n) = 0 := by rw [e, sin_add_nat_mul_two_pi, sin_zero]
  have p : ω ≠ 0 := by unfold ω; positivity
  have hc : ∀ t ∈ Set.uIcc (0:ℝ) n, HasDerivAt (fun x => sin (ω * x) / ω) (cos (ω * t)) t := by
    intro t _
    simpa [p] using (((hasDerivAt_id' t).const_mul ω).sin).div_const ω
  have ht : ∀ t ∈ Set.uIcc (0:ℝ) n, HasDerivAt
      (fun x => (n - x) * (sin (ω * x) / ω) - cos (ω * x) / ω ^ 2)
      ((n - t) * cos (ω * t)) t := by
    intro t h
    convert ((((hasDerivAt_id' t).const_sub (n:ℝ)).mul (hc t h)).sub
      ((((hasDerivAt_id' t).const_mul ω).cos).div_const (ω ^ 2))) using 1
    field_simp
    ring
  refine ⟨c, ?_, ?_⟩
  · rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hc (Continuous.intervalIntegrable (by fun_prop) _ _)]
    simp [s]
  · rw [intervalIntegral.integral_eq_sub_of_hasDerivAt ht (Continuous.intervalIntegrable (by fun_prop) _ _)]
    simp [s, c]

theorem oscillation : k ^ 2 + 20 ^ 2 = ω ^ 2 ∧ D < -1 / 2 ∧ D < I ∧
    -1 / 40 < I ∧ I < -1 / 200 ∧ sin (k * (7 / 2)) > 0 ∧
    deriv (deriv (fun r => r * U r)) (7 / 2) / (7 / 2) < 0 ∧
    ∀ n : ℕ, cos (ω * n) = 1 ∧ (∫ t in (0:ℝ)..n, cos (ω * t)) = 0 ∧
      (∫ t in (0:ℝ)..n, (n - t) * cos (ω * t)) = 0 := by
  exact ⟨freq.1, phase.1, by linarith [phase.1, integral.1], integral.1, integral.2,
    phase.2.2.2, density, timing⟩

end Osc30
