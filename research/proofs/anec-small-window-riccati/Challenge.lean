import Mathlib

open Set

namespace WindowRiccati

/-- Finite-window Riccati bound (small12 sec. 7). On `[-U, U]` let `f' >= q >= 0` and `f^2 <= T0 f'` (`T0 > 0`), and let `I` be a
primitive of `q`. Then the total `q`-mass on the middle half is at most `4 T0 / U`:
`I (U/2) - I (-U/2) <= 4 T0 / U`. -/
theorem window_riccati :
    ∀ (T0 U : ℝ) (f f1 I q : ℝ → ℝ), 0 < T0 → 0 < U →
      (∀ u ∈ Icc (-U) U, HasDerivAt f (f1 u) u) →
      (∀ u ∈ Icc (-U) U, HasDerivAt I (q u) u) →
      (∀ u ∈ Icc (-U) U, q u ≤ f1 u) →
      (∀ u ∈ Icc (-U) U, 0 ≤ q u) →
      (∀ u ∈ Icc (-U) U, f u ^ 2 ≤ T0 * f1 u) →
      I (U / 2) - I (-(U / 2)) ≤ 4 * T0 / U := by
  sorry

end WindowRiccati
