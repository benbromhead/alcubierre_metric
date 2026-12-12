import Mathlib

open MeasureTheory

/-- Second-order (saturated) focusing criterion, scalar/trace form.
`θ` is the expansion (`n = d - 2`) or the logarithmic derivative of a Jacobi field (`n = 1`) along a
complete null geodesic with affine parameter `t`; the focusing source is `q = ε k1 + ε² k2`.
`B` is a primitive of `-k1` (the first-order expansion), `BB` a bounded primitive of `B`.
If the inclusive second-order quantity `∫ (k2 + B²/n)` is positive, then for all small `ε > 0`
no globally defined `θ` with `θ' ≤ -θ²/n - q` exists. -/
theorem second_order_conjugate_criterion (n : ℝ) (hn : 0 < n)
    (k1 k2 B BB : ℝ → ℝ) (M : ℝ)
    (hk2 : Continuous k2)
    (hB : ∀ t, HasDerivAt B (-(k1 t)) t)
    (hBB : ∀ t, HasDerivAt BB (B t) t)
    (hM : ∀ t, |BB t| ≤ M)
    (hint : Integrable (fun t => k2 t + (B t) ^ 2 / n))
    (hpos : 0 < ∫ t, (k2 t + (B t) ^ 2 / n)) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε < ε₀ →
      ¬ ∃ θ : ℝ → ℝ, Differentiable ℝ θ ∧
        ∀ t, deriv θ t ≤ -(θ t) ^ 2 / n - (ε * k1 t + ε ^ 2 * k2 t) := by
  sorry
