import Mathlib

noncomputable section
namespace Collar30
open Real MeasureTheory Filter Topology

def E (m r : ℝ) := exp (-m * (r - 3))
def U (r : ℝ) := (-100 * E 20 r + 130 * E 200 r) / r
def I : ℝ := ∫ r in (3:ℝ)..4, U r
def D : ℝ := 4 * U 4 - 3 * U 3
def K : ℝ := deriv (deriv (fun r => r * U r)) (7 / 2) / (7 / 2)

def Jet (f : ℝ → ℝ) (a b : ℝ) : Prop := f 0 = a ∧
  Tendsto (fun e => (f e - a) / e) (𝓝[>] (0 : ℝ)) (𝓝 b)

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

private lemma small (x : ℝ) (h : 20 ≤ x) : exp (-x) ≤ 1 / 121 := by
  rw [Real.exp_neg, ← one_div]
  apply one_div_le_one_div_of_le (by norm_num)
  calc
    (121:ℝ) ≤ exp 10 * exp 10 := by nlinarith [Real.add_one_le_exp 10]
    _ ≤ exp x := by rw [← Real.exp_add]; exact Real.exp_le_exp.mpr (by linarith)

private lemma bounds : -5 ≤ I ∧ I < -1 / 2 := by
  have h34 : (3:ℝ) ≤ 4 := by norm_num
  have hu : IntervalIntegrable U volume 3 4 := by
    apply ContinuousOn.intervalIntegrable_of_Icc h34
    unfold U E
    exact ContinuousOn.div (by fun_prop) continuousOn_id (fun x hx => by
      change x ≠ 0; linarith [hx.1])
  have lo : (∫ r in (3:ℝ)..4, (-100:ℝ) * E 20 r) ≤ I := by
    apply intervalIntegral.integral_mono_on h34 ((ei 20).const_mul _) hu
    intro x hx
    rw [U, le_div_iff₀ (by linarith [hx.1] : 0 < x)]
    have p : 0 < E 20 x := exp_pos _
    have q : 0 < E 200 x := exp_pos _
    nlinarith [hx.1]
  have hi : I ≤ ∫ r in (3:ℝ)..4, -25 * E 20 r + 130 * E 200 r := by
    apply intervalIntegral.integral_mono_on h34 hu
      (((ei 20).const_mul _).add ((ei 200).const_mul _))
    intro x hx
    rw [U, div_le_iff₀ (by linarith [hx.1] : 0 < x)]
    have p : 0 < E 20 x := exp_pos _
    have q : 0 < E 200 x := exp_pos _
    nlinarith [hx.1, hx.2]
  rw [intervalIntegral.integral_const_mul, area 20 (by norm_num)] at lo
  rw [intervalIntegral.integral_add ((ei 20).const_mul _) ((ei 200).const_mul _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      area 20 (by norm_num), area 200 (by norm_num)] at hi
  exact ⟨by linarith [exp_pos (-20)], by linarith [small 20 le_rfl, exp_pos (-200)]⟩

private lemma density : K < 0 := by
  unfold K
  let f := fun x => -100 * E 20 x + 130 * E 200 x
  have h : (fun r => r * U r) =ᶠ[nhds (7 / 2 : ℝ)] f := by
    filter_upwards [isOpen_ne.mem_nhds (show (7 / 2 : ℝ) ≠ 0 by norm_num)] with x hx
    exact mul_div_cancel₀ _ hx
  have df : deriv f = fun x => 2000 * E 20 x - 26000 * E 200 x := by
    funext x
    rw [show deriv f x = _ from (((de 20 x).const_mul (-100)).add
      ((de 200 x).const_mul 130)).deriv]
    ring
  rw [h.deriv.deriv_eq, df, show deriv (fun x => 2000 * E 20 x - 26000 * E 200 x)
    (7 / 2) = _ from (((de 20 (7 / 2)).const_mul 2000).sub
      ((de 200 (7 / 2)).const_mul 26000)).deriv]
  have he : exp (-100) = exp (-10) * exp (-90) := by rw [← Real.exp_add]; norm_num
  norm_num [E, he]
  have h90 : exp (-90) ≤ 1 / 441 := by
    rw [Real.exp_neg, ← one_div]
    apply one_div_le_one_div_of_le (by norm_num)
    calc
      (441:ℝ) ≤ exp 45 * exp 45 := by nlinarith [Real.add_one_le_exp 45]
      _ = exp 90 := by rw [← Real.exp_add]; norm_num
  linarith [mul_le_mul_of_nonneg_left h90 (exp_pos (-10)).le, exp_pos (-10)]

private lemma compare {f g : ℝ → ℝ} {a b c s : ℝ} (hs : s ≠ 0)
    (hf : Jet f a (s * b)) (hg : Jet g a (s * c)) (h : b < c) :
    ∀ᶠ e in 𝓝[>] (0 : ℝ), s * f e < s * g e := by
  have lt : s * (s * b) < s * (s * c) := by
    rw [← mul_assoc, ← mul_assoc]
    exact mul_lt_mul_of_pos_left h (mul_self_pos.mpr hs)
  have ev := (hf.2.const_mul s).eventually_lt (hg.2.const_mul s) lt
  filter_upwards [ev, self_mem_nhdsWithin] with e he hp
  change 0 < e at hp
  change s * ((f e - a) / e) < s * ((g e - a) / e) at he
  rw [← mul_div_assoc, ← mul_div_assoc, div_lt_div_iff_of_pos_right hp] at he
  linarith

private lemma fixed (s a : ℝ) : Jet (fun _ => a) a (s * 0) := by
  refine ⟨rfl, ?_⟩
  simp

theorem collar : I < 0 ∧ I - U 3 < 0 ∧ I - U 4 < 0 ∧ D - I < 0 ∧ K < 0 ∧
    ∀ (s : ℝ), s ≠ 0 → ∀ P A B T₃ T₄ R : ℝ → ℝ,
      Jet P 1 (s * (D - I)) → Jet A 1 (s * (D - U 3)) → Jet B 1 (s * (D - U 4)) →
      Jet T₃ 1 (s * D) → Jet T₄ 1 (s * D) → Jet R 0 (s * K) →
      ∀ᶠ e in 𝓝[>] (0 : ℝ), s * A e < s * P e ∧ s * B e < s * P e ∧
        s * T₃ e < s * P e ∧ s * T₄ e < s * P e ∧ s * P e < s ∧ s * R e < 0 := by
  obtain ⟨lo, hi⟩ := bounds
  have ha : U 3 = 10 := by norm_num [U, E]
  have hb : -1 / 2 < U 4 ∧ U 4 < 1 := by
    norm_num [U, E]
    constructor <;> linarith [small 20 le_rfl, small 200 (by norm_num), exp_pos (-20), exp_pos (-200)]
  have hp : D - I < 0 := by unfold D; linarith [hb.2]
  refine ⟨by linarith, by linarith, by linarith [hb.1], hp, density, ?_⟩
  intro s hs P A B T₃ T₄ R p a b t u r
  filter_upwards [compare hs a p (by linarith), compare hs b p (by linarith [hb.1]),
    compare hs t p (by linarith), compare hs u p (by linarith),
    compare hs p (fixed s 1) hp, compare hs r (fixed s 0) density] with e ea eb et eu ep er
  exact ⟨ea, eb, et, eu, by simpa using ep, by simpa using er⟩

end Collar30
