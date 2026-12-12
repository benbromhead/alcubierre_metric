import Mathlib

open MeasureTheory Filter Topology Real Set

/-- Direction selection used in Theorem 3 (tail-robust rival criterion). `G n θ` is the truncated
second-order gain of the rival at the `n`-th baseline in the direction `θ`. Nothing is assumed
about any fixed direction (the gains may diverge as `n → ∞`). If the circle means converge to
`A > 0`, then for all large `n` some direction has gain exactly equal to the mean, and that gain
exceeds `A / 2`. -/
theorem mean_direction_selection (G : ℕ → ℝ → ℝ) (A : ℝ) (hA : 0 < A)
    (hG : ∀ n, Continuous (G n))
    (hmean : Tendsto (fun n => (2 * π)⁻¹ * ∫ θ in (0:ℝ)..2 * π, G n θ) atTop (𝓝 A)) :
    ∀ᶠ n in atTop, ∃ θ ∈ Icc (0:ℝ) (2 * π),
      G n θ = (2 * π)⁻¹ * ∫ θ in (0:ℝ)..2 * π, G n θ ∧ A / 2 < G n θ := by
  sorry
