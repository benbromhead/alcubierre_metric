import Mathlib

noncomputable section
namespace Free30
open Real MeasureTheory

def E (m r : ℝ) := exp (-m * (r - 3))
def F (q r : ℝ) := -100 * E 20 r + (130 + q) * E 200 r - q * E 400 r
def U (q r : ℝ) := F q r / r
def I (q : ℝ) := ∫ r in (3:ℝ)..4, U q r
def P (q : ℝ) := 4 * U q 4 - 3 * U q 3 - I q
def A (q : ℝ) := I q - U q 3 + deriv (U q) 4 / 2 - deriv (U q) 3
def B (q : ℝ) := I q - U q 4 + deriv (U q) 4 - deriv (U q) 3 / 2
def Q : ℝ := 120 + 1 / 20

private lemma de (m r : ℝ) : HasDerivAt (E m) (E m r * (-m)) r := by
  unfold E
  simpa only [mul_one] using (((hasDerivAt_id' r).sub_const 3).const_mul (-m)).exp

private lemma ei (m : ℝ) : IntervalIntegrable (E m) volume 3 4 :=
  (continuous_iff_continuousAt.mpr fun x => (de m x).continuousAt).intervalIntegrable _ _

private lemma area (m : ℝ) (hm : m ≠ 0) :
    (∫ r in (3:ℝ)..4, E m r) = (1 - exp (-m)) / m := by
  have hd : ∀ x ∈ Set.uIcc (3:ℝ) 4, HasDerivAt (fun r => E m r / (-m)) (E m x) x := by
    intro x _
    simpa [hm] using (de m x).div_const (-m)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (ei m)]
  norm_num [E]
  ring

private lemma small (x : ℝ) (h : 20 ≤ x) : exp (-x) ≤ 1 / 1000000 := by
  rw [Real.exp_neg, ← one_div]
  apply one_div_le_one_div_of_le (by norm_num)
  calc
    (1000000:ℝ) ≤ 2 ^ 20 := by norm_num
    _ ≤ exp 1 ^ 20 := pow_le_pow_left₀ (by norm_num) (by linarith [Real.add_one_le_exp 1]) _
    _ ≤ exp x := by rw [← Real.exp_nat_mul]; exact Real.exp_le_exp.mpr (by norm_num; exact h)

private lemma bounds (q : ℝ) (hq : q ∈ Set.Icc (0:ℝ) 121) :
    -6 ≤ I q ∧ I q < -1 / 2 := by
  have h34 : (3:ℝ) ≤ 4 := by norm_num
  have hu : IntervalIntegrable (U q) volume 3 4 := by
    apply ContinuousOn.intervalIntegrable_of_Icc h34
    unfold U F E
    exact ContinuousOn.div (by fun_prop) continuousOn_id (fun x hx => by
      change x ≠ 0; linarith [hx.1])
  have lo : (∫ r in (3:ℝ)..4, -100 * E 20 r - 121 * E 400 r) ≤ I q := by
    apply intervalIntegral.integral_mono_on h34 (((ei 20).const_mul _).sub ((ei 400).const_mul _)) hu
    intro x hx
    rw [U, F, le_div_iff₀ (by linarith [hx.1] : 0 < x)]
    have p : 0 < E 20 x := exp_pos _
    have u : 0 < E 200 x := exp_pos _
    have v : 0 < E 400 x := exp_pos _
    nlinarith [hx.1, hq.1, hq.2]
  have hi : I q ≤ ∫ r in (3:ℝ)..4, -25 * E 20 r + 84 * E 200 r := by
    apply intervalIntegral.integral_mono_on h34 hu
      (((ei 20).const_mul _).add ((ei 200).const_mul _))
    intro x hx
    rw [U, F, div_le_iff₀ (by linarith [hx.1] : 0 < x)]
    have p : 0 < E 20 x := exp_pos _
    have u : 0 < E 200 x := exp_pos _
    have v : 0 < E 400 x := exp_pos _
    nlinarith [hx.1, hx.2, hq.1, hq.2]
  rw [intervalIntegral.integral_sub ((ei 20).const_mul _) ((ei 400).const_mul _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      area 20 (by norm_num), area 400 (by norm_num)] at lo
  rw [intervalIntegral.integral_add ((ei 20).const_mul _) ((ei 200).const_mul _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      area 20 (by norm_num), area 200 (by norm_num)] at hi
  exact ⟨by linarith [exp_pos (-20), exp_pos (-400)], by linarith [small 20 le_rfl, exp_pos (-200)]⟩

private lemma accel (q r : ℝ) (hr : r ≠ 0) : deriv (U q) r =
    ((2000 * E 20 r - 200 * (130 + q) * E 200 r + 400 * q * E 400 r) * r - F q r) / r ^ 2 := by
  have df : HasDerivAt (F q) (2000 * E 20 r - 200 * (130 + q) * E 200 r + 400 * q * E 400 r) r := by
    unfold F
    convert ((((de 20 r).const_mul (-100)).add ((de 200 r).const_mul (130 + q))).sub
      ((de 400 r).const_mul q)) using 1
    ring
  change deriv (F q / fun x => x) r = _
  simpa only [mul_one] using (df.div (hasDerivAt_id' r) hr).deriv

private lemma inner (q : ℝ) : U q 3 = 10 ∧ deriv (U q) 3 = (200 * q - 24010) / 3 := by
  rw [accel q 3 (by norm_num)]
  norm_num [U, F, E]
  constructor <;> ring

private lemma outer (q : ℝ) (hq : q ∈ Set.Icc (0:ℝ) 121) :
    -1 / 10 < U q 4 ∧ U q 4 < 1 / 10 ∧ 0 < deriv (U q) 4 ∧ deriv (U q) 4 < 1 / 100 := by
  rw [accel q 4 (by norm_num)]
  norm_num [U, F, E]
  have e : exp (-200) ≤ exp (-20) / 1000000 := by
    have eq : exp (-200) = exp (-20) * exp (-180) := by rw [← Real.exp_add]; norm_num
    rw [eq, div_eq_mul_one_div]
    exact mul_le_mul_of_nonneg_left (small 180 (by norm_num)) (exp_pos _).le
  have e4 : exp (-400) ≤ exp (-200) := Real.exp_le_exp.mpr (by norm_num)
  have p := exp_pos (-20)
  have u := exp_pos (-200)
  have v := exp_pos (-400)
  have b := small 20 le_rfl
  have q1 := mul_nonneg hq.1 u.le
  have q2 := mul_nonneg hq.1 v.le
  have q3 := mul_le_mul_of_nonneg_right hq.2 u.le
  have q4 := mul_le_mul_of_nonneg_right hq.2 v.le
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem released : deriv (U Q) 3 = 0 ∧ 0 < deriv (U Q) 4 ∧ deriv (U Q) 4 < 1 / 100 ∧
    P Q < 0 ∧ A Q < 0 ∧ B Q < 0 ∧
    deriv (U 0) 3 < -8000 ∧ 0 < deriv (U 0) 4 ∧ P 0 < 0 ∧
    0 < A 0 + P 0 ∧ 0 < B 0 + P 0 ∧
    ∀ q ∈ Set.Icc (0:ℝ) 121, I q < 0 ∧ I q - U q 3 < 0 ∧ I q - U q 4 < 0 ∧
      P q < 0 ∧ (Q ≤ q → A q < 0 ∧ B q < 0) := by
  have gen : ∀ q ∈ Set.Icc (0:ℝ) 121, I q < 0 ∧ I q - U q 3 < 0 ∧ I q - U q 4 < 0 ∧
      P q < 0 ∧ (Q ≤ q → A q < 0 ∧ B q < 0) := by
    intro q hq
    obtain ⟨lo, hi⟩ := bounds q hq
    obtain ⟨u, v, w, z⟩ := outer q hq
    obtain ⟨a, b⟩ := inner q
    unfold P A B Q
    refine ⟨by linarith, by linarith, by linarith, by linarith, ?_⟩
    intro h
    constructor <;> linarith
  have hQ : Q ∈ Set.Icc (0:ℝ) 121 := by norm_num [Q, Set.mem_Icc]
  have h0 : (0:ℝ) ∈ Set.Icc (0:ℝ) 121 := by norm_num [Set.mem_Icc]
  obtain ⟨_, _, _, p, h⟩ := gen Q hQ
  obtain ⟨a, b⟩ := h le_rfl
  obtain ⟨_, _, m, n⟩ := outer Q hQ
  obtain ⟨u, v, w, _⟩ := outer 0 h0
  obtain ⟨j, k⟩ := inner 0
  have e : deriv (U Q) 3 = 0 := by rw [(inner Q).2]; norm_num [Q]
  refine ⟨e, m, n, p, a, b, by linarith, w, (gen 0 h0).2.2.2.1, ?_, ?_, gen⟩
  · unfold A P; linarith
  · unfold B P; linarith

end Free30
