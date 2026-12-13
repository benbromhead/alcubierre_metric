import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic

open Filter Real Topology

noncomputable section
namespace Ground27

def weight (S D V : ℕ) : ℝ := (S : ℝ) + 6 * D + 12 * V

def angular (s : ℝ) : ℝ :=
  ∫ a in (-1 : ℝ)..1, (1 - (max 1 s + min 1 s * a)) / (2 * max 1 s)

def radial (R : ℝ) : ℝ :=
  ∫ s in R⁻¹..R, (4 * π / s ^ 5) * angular s

def timeKernel (u : ℝ) : ℝ :=
  ((1 - 2 * u ^ 2 / (1 + u ^ 2)) ^ 2 - 1 / 4) / (1 + u ^ 2) ^ 4

def timePart (R : ℝ) : ℝ := 2 * ∫ u in (0 : ℝ)..R, timeKernel u

def response (M : ℝ) (S D V : ℕ) (R : ℝ) : ℝ :=
  2 * M * (weight S D V / (3 * π ^ 4)) * radial R * timePart R
set_option maxHeartbeats 1500000

private theorem angular_eq (s : ℝ) : angular s = (1 - max 1 s) / max 1 s := by
  unfold angular
  rw [intervalIntegral.integral_div, intervalIntegral.integral_sub
    (by exact continuous_const.intervalIntegrable _ _)
    (by apply Continuous.intervalIntegrable; fun_prop),
    intervalIntegral.integral_add (by exact continuous_const.intervalIntegrable _ _)
      (by apply Continuous.intervalIntegrable; fun_prop), intervalIntegral.integral_const,
    intervalIntegral.integral_const, intervalIntegral.integral_const_mul, integral_id]
  simp only [smul_eq_mul]
  ring

private theorem radial_eq {R : ℝ} (hR : 1 ≤ R) :
    radial R = 4 * π * (R⁻¹ ^ 4 / 4 - R⁻¹ ^ 5 / 5) - π / 5 := by
  let f (s : ℝ) := (4 * π / s ^ 5) * angular s
  have hR' : R⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hR
  have hz : Set.EqOn f (fun _ => (0 : ℝ)) (Set.uIcc R⁻¹ 1) := by
    rw [Set.uIcc_of_le hR']
    intro x hx
    simp [f, angular_eq, max_eq_left hx.2]
  have hcont : ContinuousOn f (Set.uIcc 1 R) := by
    rw [Set.uIcc_of_le hR]
    intro x hx
    have hp : 0 < x := lt_of_lt_of_le zero_lt_one hx.1
    simp only [f, angular_eq]
    apply ContinuousAt.continuousWithinAt
    have hm : max 1 x ≠ 0 := by positivity
    fun_prop (disch := positivity)
  have hder : ∀ x ∈ Set.uIcc 1 R, HasDerivAt
      (fun s : ℝ => 4 * π * (s⁻¹ ^ 4 / 4 - s⁻¹ ^ 5 / 5)) (f x) x := by
    rw [Set.uIcc_of_le hR]
    intro x hx
    have hp : 0 < x := lt_of_lt_of_le zero_lt_one hx.1
    have h := (hasDerivAt_id' x).inv hp.ne'
    apply ((((h.pow 4).div_const 4).sub ((h.pow 5).div_const 5)).const_mul (4 * π)).congr_deriv
    simp only [Pi.inv_apply, f, angular_eq, max_eq_right hx.1]
    norm_num
    field_simp
    ring
  have hzcont : ContinuousOn f (Set.uIcc R⁻¹ 1) := continuousOn_const.congr hz
  change (∫ s in R⁻¹..R, f s) = _
  rw [← intervalIntegral.integral_add_adjacent_intervals hzcont.intervalIntegrable
    hcont.intervalIntegrable, intervalIntegral.integral_congr hz, intervalIntegral.integral_zero,
    intervalIntegral.integral_eq_sub_of_hasDerivAt hder hcont.intervalIntegrable]
  norm_num
  ring

private theorem radial_lim : Tendsto radial atTop (𝓝 (-π / 5)) := by
  have h := (tendsto_inv_atTop_zero : Tendsto (fun x : ℝ => x⁻¹) atTop (𝓝 0))
  have h' := (((((h.pow 4).div_const 4).sub ((h.pow 5).div_const 5)).const_mul
    (4 * π)).sub_const (π / 5))
  simp only [zero_pow (by decide : 4 ≠ 0), zero_pow (by decide : 5 ≠ 0), zero_div,
    sub_zero, mul_zero, zero_sub, neg_div] at h' ⊢
  apply h'.congr'
  filter_upwards [eventually_ge_atTop (1 : ℝ)] with R hR using (radial_eq hR).symm

private def poly (w : ℝ) := 48 * w ^ 4 - 6 * w ^ 3 + 8 * w ^ 2 + 10 * w + 15

private def tp (u : ℝ) :=
  u / (1 + u ^ 2) * poly (1 / (1 + u ^ 2)) / 120 + arctan u / 8

private theorem tp_deriv (x : ℝ) : HasDerivAt tp (timeKernel x) x := by
  have hx := hasDerivAt_id' x
  have hd := (hx.pow 2).const_add (1 : ℝ)
  have hp : 1 + x ^ 2 ≠ 0 := by positivity
  have hw := (hasDerivAt_const x (1 : ℝ)).div hd hp
  have hpoly := (((((hw.pow 4).const_mul 48).sub ((hw.pow 3).const_mul 6)).add
    ((hw.pow 2).const_mul 8)).add (hw.const_mul 10)).add_const 15
  apply ((((hx.div hd hp).mul hpoly).div_const 120).add
    ((Real.hasDerivAt_arctan x).div_const 8)).congr_deriv
  norm_num [timeKernel]
  field_simp
  ring

private theorem time_lim : Tendsto timePart atTop (𝓝 (π / 8)) := by
  have h : Tendsto (fun x : ℝ => x⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
  have hden := (h.pow 2).add_const 1
  have h1 : Tendsto (fun x : ℝ => x / (1 + x ^ 2)) atTop (𝓝 0) := by
    have hh := h.div hden (by norm_num)
    rw [zero_div] at hh
    apply hh.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
    simp only [Pi.div_apply]
    field_simp
  have h2 : Tendsto (fun x : ℝ => 1 / (1 + x ^ 2)) atTop (𝓝 0) := by
    have hh := (h.pow 2).div hden (by norm_num)
    norm_num at hh
    apply hh.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
    simp only [Pi.div_apply]
    field_simp
  have hp : Continuous poly := by unfold poly; fun_prop
  have har : Tendsto arctan atTop (𝓝 (π / 2)) :=
    Real.tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds
  have htp : Tendsto tp atTop (𝓝 (0 * poly 0 / 120 + π / 2 / 8)) :=
    ((h1.mul ((hp.tendsto 0).comp h2)).div_const 120).add (har.div_const 8)
  have hh := (htp.sub_const (tp 0)).const_mul 2
  have hz : tp 0 = 0 := by simp [tp]
  rw [hz, show 2 * (0 * poly 0 / 120 + π / 2 / 8 - 0) = π / 8 by ring] at hh
  apply hh.congr
  intro R
  unfold timePart
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => tp_deriv x)
    (by apply Continuous.intervalIntegrable; unfold timeKernel; fun_prop (disch := intro x; positivity)), hz]

theorem exterior_multiplet (M : ℝ) (S D V : ℕ) :
    (∀ s : ℝ, 0 < s → angular s = (1 - max 1 s) / max 1 s) ∧
    (∀ R : ℝ, 1 ≤ R → radial R = 4 * π * (R⁻¹ ^ 4 / 4 - R⁻¹ ^ 5 / 5) - π / 5) ∧
    Tendsto radial atTop (𝓝 (-π / 5)) ∧
    Tendsto timePart atTop (𝓝 (π / 8)) ∧
    (∀ ρ : ℝ → ℝ,
      Tendsto (fun R => R ^ 5 * ρ R - response M S D V R) atTop (𝓝 0) →
      Tendsto (fun R => R ^ 5 * ρ R) atTop (𝓝 (-(M * weight S D V) / (60 * π ^ 2))) ∧
      (M ≠ 0 → 0 < S + D + V → ∀ b : ℝ, ∀ᶠ R in atTop, b < R ∧ M * ρ R < 0 ∧ ρ R ≠ 0)) := by
  refine ⟨fun s _ => angular_eq s, fun _ h => radial_eq h, radial_lim, time_lim, ?_⟩
  intro ρ hresponse
  have ht := hresponse.add ((radial_lim.const_mul
    (2 * M * (weight S D V / (3 * π ^ 4)))).mul time_lim)
  rw [show 0 + 2 * M * (weight S D V / (3 * π ^ 4)) * (-π / 5) * (π / 8) =
    -(M * weight S D V) / (60 * π ^ 2) by field_simp; ring] at ht
  have hl : Tendsto (fun R => R ^ 5 * ρ R) atTop (𝓝 (-(M * weight S D V) / (60 * π ^ 2))) :=
    ht.congr (by intro x; simp [response])
  refine ⟨hl, ?_⟩
  intro hM hcount b
  have hw : 0 < weight S D V := by
    have hpos : 0 < (S : ℝ) + D + V := by exact_mod_cast hcount
    unfold weight
    linarith [Nat.cast_nonneg (α := ℝ) D, Nat.cast_nonneg (α := ℝ) V]
  have hneg : M * (-(M * weight S D V) / (60 * π ^ 2)) < 0 := by
    rw [show M * (-(M * weight S D V) / (60 * π ^ 2)) =
      -(M ^ 2 * weight S D V / (60 * π ^ 2)) by ring]
    exact neg_neg_of_pos (by positivity)
  filter_upwards [(hl.const_mul M).eventually_lt_const hneg,
    eventually_gt_atTop b, eventually_gt_atTop (0 : ℝ)] with R h hb hR
  have hs : M * ρ R < 0 := by
    apply (mul_lt_mul_iff_right₀ (show 0 < R ^ 5 by positivity)).mp
    rw [mul_zero, show R ^ 5 * (M * ρ R) = M * (R ^ 5 * ρ R) by ring]
    exact h
  exact ⟨hb, hs, fun he => by simp [he] at hs⟩
end Ground27
