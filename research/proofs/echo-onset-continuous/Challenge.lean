import Mathlib
open MeasureTheory Real
noncomputable section
namespace Wedge32

def affinity (p q : ℝ) := Real.sqrt p * Real.sqrt q + Real.sqrt (1-p) * Real.sqrt (1-q)

def budget (M p q : ℝ) : Prop :=
  ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ᵐ x ∂μ, 0 ≤ x) ∧
    Integrable (fun x => x) μ ∧ (∫ x, x ∂μ) ≤ M ∧
    (∫ x, cos x ∂μ)^2 + (∫ x, sin x ∂μ)^2 ≤ (affinity p q)^2

def contrast (M : ℝ) : Prop :=
  ∃ p q r : ℝ, p ∈ Set.Icc (0:ℝ) 1 ∧ q ∈ Set.Icc (0:ℝ) 1 ∧ r ∈ Set.Icc (0:ℝ) 1 ∧
    4/5 ≤ q-r ∧ budget M p q ∧ budget M p r

def attainable (M : ℝ) : Prop := ∃ w t : ℝ, 0 ≤ w ∧ w ≤ 1 ∧ 0 ≤ t ∧ t ≤ 2*π ∧
    w*t ≤ M ∧ 1-2*w*(1-w)*(1-cos t) ≤ 4/5

theorem onset (M : ℝ) : (contrast M ↔ attainable M) ∧ (contrast M → 1/10 < M) := by
  sorry
end Wedge32
