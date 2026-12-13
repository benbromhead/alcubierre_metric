import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic

noncomputable section
namespace Dist30
open scoped InnerProductSpace

abbrev State (ι : Type) [Fintype ι] := EuclideanSpace ℂ ι

variable {ι : Type} [Fintype ι]

def energy (E : ι → ℝ) (x : State ι) : ℝ := ∑ i, E i * ‖x i‖^2

def evolve (E : ι → ℝ) (t h : ℝ) (x : State ι) : State ι :=
  WithLp.toLp 2 (fun i => Complex.exp (↑(-(E i * t / h)) * Complex.I) * x i)

def prob (A : State ι →ₗ[ℂ] State ι) (x : State ι) : ℝ :=
  (1 + (⟪x, A x⟫_ℂ).re) / 2

private lemma phase (s : ℝ) (hs : 0 ≤ s) :
    ‖Complex.exp (↑(-s) * Complex.I) - 1‖^2 ≤ 2*s := by
  have h₁ := Complex.sq_norm_sub_sq_re (Complex.exp (↑(-s) * Complex.I) - 1)
  have h₂ := Complex.sq_norm_sub_sq_re (Complex.exp (↑(-s) * Complex.I))
  simp only [Complex.sub_re, Complex.sub_im, Complex.one_re, Complex.one_im, sub_zero,
    Complex.norm_exp_ofReal_mul_I, Complex.exp_ofReal_mul_I_re, Real.cos_neg] at h₁ h₂
  have hc := Real.abs_cos_sub_cos_le 0 s
  rw [Real.cos_zero, zero_sub, abs_neg, abs_of_nonneg hs] at hc
  linarith [(abs_le.mp hc).2]

private lemma unit (E : ι → ℝ) (t h : ℝ) (x : State ι) (hx : ‖x‖ = 1) :
    ‖evolve E t h x‖ = 1 := by
  have H : ‖evolve E t h x‖^2 = ‖x‖^2 := by
    rw [EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq]
    simp only [evolve, PiLp.toLp_apply, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul]
  nlinarith [norm_nonneg (evolve E t h x)]

private lemma displacement (E : ι → ℝ) (t h : ℝ) (x : State ι)
    (hE : ∀ i, 0 ≤ E i) (ht : 0 ≤ t) (hh : 0 < h) :
    h * ‖evolve E t h x - x‖^2 ≤ 2*t * energy E x := by
  rw [EuclideanSpace.norm_sq_eq, energy, Finset.mul_sum, Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  change h * ‖Complex.exp (↑(-(E i*t/h)) * Complex.I) * x i - x i‖^2 ≤ _
  rw [← sub_one_mul, norm_mul, mul_pow]
  have hs := phase (E i*t/h) (div_nonneg (mul_nonneg (hE i) ht) hh.le)
  refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hs (sq_nonneg _)) hh.le).trans_eq ?_
  field_simp

private lemma readout (A : State ι →ₗ[ℂ] State ι) (hA : ∀ z, ‖A z‖ ≤ ‖z‖)
    (u v : State ι) (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) :
    |prob A u - prob A v| ≤ ‖u-v‖ := by
  have h₁ := (Complex.abs_re_le_norm (⟪u-v, A u⟫_ℂ)).trans (norm_inner_le_norm _ _)
  have h₂ := (Complex.abs_re_le_norm (⟪v, A (u-v)⟫_ℂ)).trans (norm_inner_le_norm _ _)
  have H₁ := h₁.trans (mul_le_mul_of_nonneg_left (hA u) (norm_nonneg _))
  have H₂ := h₂.trans (mul_le_mul_of_nonneg_left (hA (u-v)) (norm_nonneg _))
  rw [hu, mul_one, inner_sub_left, Complex.sub_re] at H₁
  rw [hv, one_mul, map_sub, inner_sub_right, Complex.sub_re] at H₂
  unfold prob
  rw [abs_le] at H₁ H₂ ⊢
  constructor <;> linarith

theorem fixed_contrast (E : ι → ℝ) (t h L C : ℝ) (x y : State ι)
    (A : State ι →ₗ[ℂ] State ι) (hE : ∀ i, 0 ≤ E i) (ht : 0 ≤ t) (hh : 0 < h)
    (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) (hA : ∀ z, ‖A z‖ ≤ ‖z‖)
    (hleak : |prob A x - prob A y| ≤ L)
    (hreach : C ≤ |prob A (evolve E t h x) - prob A (evolve E t h y)|) :
    h * (max (C - L) 0)^2 ≤ 4 * t * (energy E x + energy E y) ∧
    (L = 0 → 1/2 ≤ C → h/32 ≤ t * max (energy E x) (energy E y)) := by
  have h₁ := abs_le.mp (readout A hA _ x (unit E t h x hx) hx)
  have h₂ := abs_le.mp (readout A hA _ y (unit E t h y hy) hy)
  have hm : max (C-L) 0 ≤ ‖evolve E t h x - x‖ + ‖evolve E t h y - y‖ := by
    refine max_le ?_ (by positivity)
    have hu : |prob A (evolve E t h x) - prob A (evolve E t h y)| ≤
        L + ‖evolve E t h x - x‖ + ‖evolve E t h y - y‖ := by
      rw [abs_le] at hleak ⊢
      constructor <;> linarith
    linarith
  have bound : h * (max (C - L) 0)^2 ≤ 4 * t * (energy E x + energy E y) := by
    apply (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (le_max_right _ _) hm 2) hh.le).trans
    linarith only [displacement E t h x hE ht hh, displacement E t h y hE ht hh,
      mul_nonneg hh.le (sq_nonneg (‖evolve E t h x - x‖ - ‖evolve E t h y - y‖))]
  refine ⟨bound, ?_⟩
  intro e hC
  have hl : 1/2 ≤ max (C-L) 0 := le_max_of_le_left (by linarith)
  have hq := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by norm_num) hl 2) hh.le
  linarith only [hq, bound, mul_le_mul_of_nonneg_left (le_max_left (energy E x) (energy E y)) ht,
    mul_le_mul_of_nonneg_left (le_max_right (energy E x) (energy E y)) ht]

end Dist30
