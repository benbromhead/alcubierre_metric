import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic

noncomputable section
namespace Charge29
open Real MeasureTheory

abbrev Radii := Set.Icc (0.899 : ℝ) 0.901 × Set.Icc (0.959 : ℝ) 0.961

def shellMass (z : Radii) : ℝ := 47 / 60 * (z.1 : ℝ)^3 + 1 / 100

def kernel (m x y : ℝ) : ℝ :=
  (17 / 5 * (x * cosh x - sinh x) - 7 / 20 * x^2 * sinh x +
    (m^3 / 100 * sinh y) / y) / m^3

def shell (m : ℝ) (z : Radii) : ℝ := kernel m (m * z.1) (m * z.2)

def mass (μ : Measure Radii) : ℝ := ∫ z, shellMass z ∂μ

def charge (μ : Measure Radii) (m : ℝ) : ℝ := ∫ z, shell m z ∂μ

private lemma small (x y : ℝ) (h₁ : 17.9 ≤ x) (h₂ : x ≤ 18.1)
    (h₃ : 19 ≤ y) (h₄ : y - x ≤ 1.25) : kernel 20 x y ≤ -50000 := by
  have hx : 40000000 ≤ exp x := by
    calc
      _ ≤ (2.7 : ℝ)^17 * (0.9 + 1) := by norm_num
      _ ≤ exp 1 ^ 17 * exp 0.9 := mul_le_mul
        (pow_le_pow_left₀ (by norm_num) (by linarith [exp_one_gt_d9]) 17)
        (add_one_le_exp _) (by norm_num) (by positivity)
      _ = exp (↑(17 : ℕ) * 1 + 0.9) := by rw [exp_add, exp_nat_mul]
      _ ≤ exp x := exp_le_exp.mpr (by norm_num; linarith)
  have hu : exp (y-x) ≤ 4 := by
    calc
      _ ≤ exp (↑(10 : ℕ) * (1/8)) := exp_le_exp.mpr (by norm_num; linarith)
      _ ≤ (1/(1-1/8) : ℝ)^10 := by
        rw [exp_nat_mul]
        exact pow_le_pow_left₀ (exp_pos _).le
          (exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)) 10
      _ ≤ 4 := by norm_num
  have hy : exp y ≤ 4 * exp x := by
    simpa only [← exp_add, sub_add_cancel] using mul_le_mul_of_nonneg_right hu (exp_pos x).le
  have hn : exp (-x) ≤ 1 := by simpa using exp_le_exp.mpr (show -x ≤ 0 by linarith)
  have hs : 19000000 ≤ sinh x := by rw [sinh_eq]; linarith
  have hc : cosh x ≤ 1.1 * sinh x := by rw [sinh_eq, cosh_eq]; linarith
  have hd : sinh y ≤ 5 * sinh x := by rw [sinh_eq, sinh_eq]; linarith [exp_pos (-y)]
  have hp : 0 ≤ sinh x := by linarith
  have hA : x * cosh x ≤ 18.1 * (1.1 * sinh x) :=
    mul_le_mul h₂ hc (cosh_pos _).le (by norm_num)
  have hB := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) h₁ 2) hp
  have hC : (20^3 / 100 * sinh y) / y ≤ 22 * sinh x := by
    apply (div_le_iff₀ (by linarith : 0 < y)).mpr
    linarith [mul_le_mul_of_nonneg_left h₃ hp]
  unfold kernel
  linarith only [hA, hB, hC, hs]

private lemma large (x y : ℝ) (h₁ : 0 < x) (h₂ : x ≤ 181)
    (h₃ : 191 ≤ y) (h₄ : y ≤ 193) : 10^76 ≤ kernel 200 x y := by
  have hy : 2 * 10^82 ≤ exp y := by
    calc
      _ ≤ (2.7 : ℝ)^191 := by norm_num
      _ ≤ exp 1 ^ 191 := pow_le_pow_left₀ (by norm_num) (by linarith [exp_one_gt_d9]) 191
      _ = exp (↑(191 : ℕ) * 1) := by rw [exp_nat_mul]
      _ ≤ exp y := exp_le_exp.mpr (by norm_num; linarith)
  have hu : 36 ≤ exp (y-x) := by
    calc
      _ ≤ exp 5 * exp 5 := by nlinarith [add_one_le_exp 5]
      _ ≤ exp (y-x) := by rw [← exp_add]; exact exp_le_exp.mpr (by linarith)
  have hx : 36 * exp x ≤ exp y := by
    simpa only [← exp_add, sub_add_cancel] using mul_le_mul_of_nonneg_right hu (exp_pos x).le
  have hn : exp (-y) ≤ 1 := by simpa using exp_le_exp.mpr (show -y ≤ 0 by linarith)
  have hs : 10^81 ≤ sinh y := by rw [sinh_eq]; linarith
  have hd : 36 * sinh x ≤ sinh y := by
    rw [sinh_eq, sinh_eq]; linarith [exp_pos (-x), exp_le_exp.mpr (show -y ≤ -x by linarith)]
  have hp : 0 < sinh x := sinh_pos_iff.mpr h₁
  have hA := mul_pos h₁ (cosh_pos x)
  have hB := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ h₁.le h₂ 2) hp.le
  have hC : 400 * sinh y ≤ (200^3 / 100 * sinh y) / y := by
    apply (le_div_iff₀ (by linarith : 0 < y)).mpr
    linarith [mul_le_mul_of_nonneg_left h₄ (show 0 ≤ sinh y by linarith)]
  unfold kernel
  linarith only [hA, hB, hC, hs, hd]

private lemma integrable_shell (m : ℝ) (hm : 0 < m) (μ : Measure Radii)
    [IsProbabilityMeasure μ] : Integrable (shell m) μ := by
  apply Continuous.integrable_of_hasCompactSupport _ (HasCompactSupport.of_compactSpace _)
  have hy (z : Radii) : m * (z.2 : ℝ) ≠ 0 :=
    mul_ne_zero hm.ne' (ne_of_gt (by linarith [z.2.property.1]))
  unfold shell kernel
  fun_prop (disch := exact hy _)

private lemma mass_range (z : Radii) : 0.57 ≤ shellMass z ∧ shellMass z ≤ 0.59 := by
  obtain ⟨hl, hu⟩ := z.1.property
  have hm := pow_le_pow_left₀ (by norm_num) hl 3
  have hM := pow_le_pow_left₀ (by linarith) hu 3
  unfold shellMass
  constructor <;> linarith

private lemma coupling (m M q v : ℝ) (hM : 0 < M) (h : 0 < v/q) :
    ∃ a : ℝ, 0 < a ∧ a^2 * q / M * exp (-m) = v := by
  have hp := mul_pos (mul_pos h hM) (exp_pos m)
  have hq : q ≠ 0 := by intro e; simp [e] at h
  refine ⟨_, Real.sqrt_pos.2 hp, ?_⟩
  rw [Real.sq_sqrt hp.le, exp_neg]
  have he := (exp_pos m).ne'
  field_simp

theorem common_source :
    (∀ f w d A : ℝ, 0 ≤ f → 0 ≤ w → 0 ≤ d → |A| ≤ 1/9 →
      let ρ := f + 9/20*w + d
      let p := -(4/5)*f
      let q := p + 2/5*w
      let t := q + A/2*(ρ+p)
      ρ - p - 2*q = 17/5*f - 7/20*w + d ∧
      |p| ≤ 8/9*ρ ∧ |q| ≤ 8/9*ρ ∧ |t| ≤ 17/18*ρ ∧
      4/5*w + A*(ρ+p) = 2*(t-p)) ∧
    (∀ m r : ℝ, 0 < m → HasDerivAt
      (fun t : ℝ => (m*t * cosh (m*t) - sinh (m*t)) / m^3)
      (r * sinh (m*r) / m) r) ∧
    (∀ μ : Measure Radii, IsProbabilityMeasure μ →
      0.57 ≤ mass μ ∧ mass μ ≤ 0.59 ∧
      charge μ 20 ≤ -50000 ∧ 10^76 ≤ charge μ 200 ∧
      ∃ a b : ℝ, 0 < a ∧ 0 < b ∧
        a^2 * charge μ 20 / mass μ * exp (-20) = -100 ∧
        b^2 * charge μ 200 / mass μ * exp (-200) = 130) := by
  refine ⟨?_, ?_, ?_⟩
  · intro f w d A hf hw hd hA
    dsimp
    obtain ⟨hl, hu⟩ := abs_le.mp hA
    have h := show 0 ≤ f + 9/20*w + d + -(4/5)*f by linarith
    have h₁ := mul_le_mul_of_nonneg_right hl h
    have h₂ := mul_le_mul_of_nonneg_right hu h
    simp only [abs_le]
    constructor
    · ring
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩ <;> linarith
  · intro m r hm
    have hm' := (hasDerivAt_id' r).const_mul m
    convert ((hm'.mul hm'.cosh).sub hm'.sinh).div_const (m^3) using 1
    field_simp
    ring
  · intro μ hμ
    have hi : Integrable shellMass μ := by
      apply Continuous.integrable_of_hasCompactSupport _ (HasCompactSupport.of_compactSpace _)
      unfold shellMass
      fun_prop
    have hL : 0.57 ≤ mass μ := by
      simpa [mass] using integral_mono (integrable_const (0.57 : ℝ)) hi (fun z => (mass_range z).1)
    have hU : mass μ ≤ 0.59 := by
      simpa [mass] using integral_mono hi (integrable_const (0.59 : ℝ)) (fun z => (mass_range z).2)
    have h20 : charge μ 20 ≤ -50000 := by
      have hs : shell 20 ≤ fun _ => -50000 := by
        intro z
        apply small <;> linarith [z.1.property.1, z.1.property.2, z.2.property.1, z.2.property.2]
      simpa [charge] using integral_mono (integrable_shell 20 (by norm_num) μ) (integrable_const _) hs
    have h200 : 10^76 ≤ charge μ 200 := by
      have hs : (fun _ => (10:ℝ)^76) ≤ shell 200 := by
        intro z
        apply large <;> linarith [z.1.property.1, z.1.property.2, z.2.property.1, z.2.property.2]
      simpa [charge] using integral_mono (integrable_const _) (integrable_shell 200 (by norm_num) μ) hs
    have hm : 0 < mass μ := by linarith
    obtain ⟨a, ha, ea⟩ := coupling 20 (mass μ) (charge μ 20) (-100) hm
      (div_pos_of_neg_of_neg (by norm_num) (by linarith))
    obtain ⟨b, hb, eb⟩ := coupling 200 (mass μ) (charge μ 200) 130 hm
      (div_pos (by norm_num) (by linarith))
    exact ⟨hL, hU, h20, h200, a, b, ha, hb, ea, eb⟩

end Charge29
