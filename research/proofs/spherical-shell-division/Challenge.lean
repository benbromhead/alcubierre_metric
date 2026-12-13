import Mathlib

open MeasureTheory Set Filter Topology

noncomputable section
namespace Shell28

def quotient (a : ℝ) (g : ℝ → ℝ) (dbl : Bool) : ℝ :=
  ∫ t in (0 : ℝ)..a, (g t / t ^ (if dbl then 2 else 1 : ℕ)) ^ 2

def cost (a : ℝ) (g : ℝ → ℝ) (dbl : Bool) : ℝ :=
  if dbl then (16 / 9) * ∫ t in (0 : ℝ)..a, (deriv (deriv g) t) ^ 2
  else 4 * ∫ t in (0 : ℝ)..a, (deriv g t) ^ 2

/-- The solution has finite shell energy; no trace values or estimates assumed. -/
def slice (a : ℝ) (g : ℝ → ℝ) (dbl : Bool) : Prop :=
  0 < a ∧ AbsolutelyContinuousOnInterval g 0 a ∧
  IntervalIntegrable (fun t => (g t / t ^ (if dbl then 2 else 1 : ℕ)) ^ 2) volume 0 a ∧
  if dbl then DifferentiableAt ℝ g 0 ∧ AbsolutelyContinuousOnInterval (deriv g) 0 a ∧
    IntervalIntegrable (fun t => (deriv (deriv g) t) ^ 2) volume 0 a
  else IntervalIntegrable (fun t => (deriv g t) ^ 2) volume 0 a

/-- One-sided normal division, then angular aggregation and forced absorption. -/
theorem shell_division_absorption :
    (∀ a g dbl, slice a g dbl → g 0 = 0 ∧ (dbl = true → deriv g 0 = 0) ∧
      quotient a g dbl ≤ cost a g dbl) ∧
    (∀ {Ω : Type} [MeasurableSpace Ω] (μ : Measure Ω) (a w : Ω → ℝ)
      (g : Ω → ℝ → ℝ) (dbl : Ω → Bool) (A B C U D M : ℝ),
      (∀ᵐ i ∂μ, 0 ≤ w i ∧ slice (a i) (g i) (dbl i)) →
      Integrable (fun i => w i * quotient (a i) (g i) (dbl i)) μ →
      Integrable (fun i => w i * cost (a i) (g i) (dbl i)) μ →
      A ^ 2 ≤ D + (∫ i, w i * quotient (a i) (g i) (dbl i) ∂μ) →
      D + (∫ i, w i * cost (a i) (g i) (dbl i) ∂μ) ≤ C * U ^ 4 + M →
      0 ≤ U → 0 ≤ C → U ^ 3 ≤ B * A ^ 2 → (2 * C) ^ 3 * B ^ 4 * A ^ 2 ≤ 1 →
      A ^ 2 ≤ 2 * M ∧ (M = 0 → A = 0)) := by
  sorry

end Shell28
