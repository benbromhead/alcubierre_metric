import Mathlib

noncomputable section
namespace Opt29
open Real MeasureTheory

def E (m r : ℝ) := exp (-m * (r - 1))
def U (r : ℝ) := (1 - 100 * E 20 r + 130 * E 200 r) / r
def I : ℝ := ∫ r in (1:ℝ)..2, U r
def H : ℝ := ∫ r in (1:ℝ)..2, 1 / r

private lemma de (m r : ℝ) : HasDerivAt (E m) (E m r * (-m)) r := by
  unfold E
  simpa only [mul_one] using (((hasDerivAt_id' r).sub_const 1).const_mul (-m)).exp

private lemma ei (m : ℝ) : IntervalIntegrable (E m) volume 1 2 :=
  (continuous_iff_continuousAt.mpr fun x => (de m x).continuousAt).intervalIntegrable _ _

private lemma area (m : ℝ) (hm : m ≠ 0) :
    (∫ r in (1:ℝ)..2, E m r) = (1 - exp (-m)) / m := by
  have hd : ∀ x ∈ Set.uIcc (1:ℝ) 2, HasDerivAt (fun r => E m r / (-m)) (E m x) x := by
    intro x _
    simpa [hm] using (de m x).div_const (-m)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (ei m)]
  norm_num [E]
  ring

private lemma small (x : ℝ) (h : 20 ≤ x) : exp (-x) ≤ 1 / 121 := by
  rw [Real.exp_neg, ← one_div]
  apply one_div_le_one_div_of_le (by norm_num)
  calc
    (121:ℝ) ≤ exp 10 * exp 10 := by nlinarith [Real.add_one_le_exp 10]
    _ ≤ exp x := by rw [← Real.exp_add]; exact Real.exp_le_exp.mpr (by linarith)

private lemma bounds : -5 ≤ I ∧ I < 0 ∧ H ≤ 1 := by
  have h12 : (1:ℝ) ≤ 2 := by norm_num
  have hu : IntervalIntegrable U volume 1 2 := by
    apply ContinuousOn.intervalIntegrable_of_Icc h12
    unfold U E
    exact ContinuousOn.div (by fun_prop) continuousOn_id (fun x hx => by
      change x ≠ 0; linarith [hx.1])
  have hh : IntervalIntegrable (fun r : ℝ => 1 / r) volume 1 2 := by
    apply ContinuousOn.intervalIntegrable_of_Icc h12
    exact continuousOn_const.div continuousOn_id (fun x hx => by
      change x ≠ 0; linarith [hx.1])
  have h1 : H ≤ 1 := by
    have a := intervalIntegral.integral_mono_on h12 hh (intervalIntegrable_const (c := (1:ℝ)))
      (fun x hx => (div_le_iff₀ (by linarith [hx.1] : 0 < x)).mpr (by linarith [hx.1]))
    norm_num [H, intervalIntegral.integral_const] at a ⊢
    exact a
  have lo : (∫ r in (1:ℝ)..2, (-100:ℝ) * E 20 r) ≤ I := by
    apply intervalIntegral.integral_mono_on h12 ((ei 20).const_mul _) hu
    intro x hx
    rw [U, le_div_iff₀ (by linarith [hx.1] : 0 < x)]
    have p : 0 < E 20 x := exp_pos _
    have q : 0 < E 200 x := exp_pos _
    nlinarith [hx.1]
  have hi : I ≤ ∫ r in (1:ℝ)..2, 1 - 50 * E 20 r + 130 * E 200 r := by
    apply intervalIntegral.integral_mono_on h12 hu
      ((intervalIntegrable_const.sub ((ei 20).const_mul _)).add ((ei 200).const_mul _))
    intro x hx
    rw [U, div_le_iff₀ (by linarith [hx.1] : 0 < x)]
    have p : 0 < E 20 x := exp_pos _
    have q : 0 < E 200 x := exp_pos _
    nlinarith [hx.1, hx.2]
  rw [intervalIntegral.integral_const_mul, area 20 (by norm_num)] at lo
  rw [intervalIntegral.integral_add (intervalIntegrable_const.sub ((ei 20).const_mul _))
      ((ei 200).const_mul _), intervalIntegral.integral_sub intervalIntegrable_const
      ((ei 20).const_mul _), intervalIntegral.integral_const,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      area 20 (by norm_num), area 200 (by norm_num), smul_eq_mul] at hi
  exact ⟨by linarith [exp_pos (-20)], by linarith [small 20 le_rfl, exp_pos (-200)], h1⟩

private lemma density : deriv (deriv (fun r => r * U r)) (3 / 2) / (3 / 2) < 0 := by
  let f := fun x => 1 - 100 * E 20 x + 130 * E 200 x
  have h : (fun r => r * U r) =ᶠ[nhds (3 / 2 : ℝ)] f := by
    filter_upwards [isOpen_ne.mem_nhds (show (3 / 2 : ℝ) ≠ 0 by norm_num)] with x hx
    exact mul_div_cancel₀ _ hx
  have df : deriv f = fun x => 2000 * E 20 x - 26000 * E 200 x := by
    funext x
    rw [show deriv f x = _ from (((de 20 x).const_mul 100).const_sub 1 |>.add
      ((de 200 x).const_mul 130)).deriv]
    ring
  rw [h.deriv.deriv_eq, df, show deriv (fun x => 2000 * E 20 x - 26000 * E 200 x)
    (3 / 2) = _ from (((de 20 (3 / 2)).const_mul 2000).sub
      ((de 200 (3 / 2)).const_mul 26000)).deriv]
  have he : exp (-100) = exp (-10) * exp (-90) := by rw [← Real.exp_add]; norm_num
  norm_num [E, he]
  have h90 : exp (-90) ≤ 1 / 441 := by
    rw [Real.exp_neg, ← one_div]
    apply one_div_le_one_div_of_le (by norm_num)
    calc
      (441:ℝ) ≤ exp 45 * exp 45 := by nlinarith [Real.add_one_le_exp 45]
      _ = exp 90 := by rw [← Real.exp_add]; norm_num
  linarith [mul_le_mul_of_nonneg_left h90 (exp_pos (-10)).le, exp_pos (-10)]

theorem exterior : I < 0 ∧ I - U 1 < 0 ∧ I - U 2 < 0 ∧
    2 * H + 2 * U 2 - U 1 - I < 0 ∧
    deriv (deriv (fun r => r * U r)) (3 / 2) / (3 / 2) < 0 := by
  obtain ⟨lo, hi, hh⟩ := bounds
  have ha : U 1 = 31 := by norm_num [U, E]
  have hb : 0 < U 2 ∧ U 2 < 2 := by
    norm_num [U, E]
    constructor <;> linarith [small 20 le_rfl, small 200 (by norm_num), exp_pos (-20), exp_pos (-200)]
  exact ⟨hi, by linarith, by linarith [hb.1], by linarith [hb.2], density⟩

end Opt29
