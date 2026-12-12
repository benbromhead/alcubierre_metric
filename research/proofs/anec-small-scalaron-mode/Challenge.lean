import Mathlib

open Real Filter Topology Set

noncomputable section
namespace NoScalaronMode

theorem no_bounded_scalaron_mode :
    (∀ (κ K : ℝ) (ψ P z z1 z2 : ℝ → ℝ), 0 < κ →
      (∀ x, HasDerivAt z (z1 x) x) → (∀ x, HasDerivAt z1 (z2 x) x) →
      (∀ x, 0 < ψ x) → (∀ x, z2 x = P x * z x) → (∀ x, κ ≤ P x * ψ x ^ 2) →
      (∀ x, |z x| * ψ x ≤ K) → ∀ x, z x = 0) ∧
    (∀ (α β L ψ ψ1 : ℝ), α ≠ 0 → β < 0 → 0 < ψ →
      2 * |β| * ψ1 ^ 2 ≤ L * (3 / 2 + β / α) →
      ∀ v w : ℝ, 2 * β * ψ * w ^ 2 + 4 * β * ψ1 * v * w - L * v ^ 2 / ψ * (3 / 2 + β / α) ≤ 0) := by
  sorry

end NoScalaronMode
