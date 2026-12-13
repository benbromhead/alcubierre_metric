import Mathlib

noncomputable section
namespace Axis30

theorem obstruction (R h : ℝ → ℝ) (hc : Continuous R) (hd : Differentiable ℝ h)
    (bound : ∀ x, R x ≤ 2 * deriv h x - 2 * h x ^ 2)
    (hit : ∃ x, R x < 2 * deriv h x - 2 * h x ^ 2) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ L : ℝ, ∃ t : ℝ, L < t ∧ (∫ x in -t..t, R x) ≤ -δ := by
  sorry

end Axis30
