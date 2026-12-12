import Mathlib

namespace CrossAbsorb

/-- Absorption step of the critical-window argument (small12 sec. 12), abstract reals.
`F1` = d/du of the weighted functional at k = 1, `A` = weighted integral of `psi M_uu`, `H` = Hardy gain, `x, y, z` = weighted
norms of `psi_u`, `psi e_u`, `sqrt(beta) d_sigma psi_u`, `Dl` = squared weighted distance of `psi_u` from its window-piecewise
constant part. Hypotheses: (h1) lower bound of `F1` with O(c) remainder `kap (x^2 + y^2)`; (h2) reverse Hardy on windows
`x^2 <= C1 H + C3 Dl`; (h3) cross-NEC window estimate `Dl <= CA A + C2 y^2 + CR (x^2 + z^2)`; (h4) interpolation `z^2 <= rz (x^2+y^2)`;
smallness of the constants. Conclusion: `F1 >= (A + H + y^2)/4` and `x^2 <= 2 (C1 H + C3 CA A + C3 (C2 + CR rz) y^2)`. -/
theorem cross_absorb :
    ∀ (F1 A H x y z Dl κ C1 C2 C3 CA CR rz : ℝ),
      0 ≤ A → 0 ≤ H → 0 ≤ κ → 0 ≤ C1 → 0 ≤ C2 → 0 ≤ C3 → 0 ≤ CA → 0 ≤ CR → 0 ≤ rz →
      A + H / 2 + y ^ 2 - κ * (x ^ 2 + y ^ 2) ≤ F1 →
      x ^ 2 ≤ C1 * H + C3 * Dl →
      Dl ≤ CA * A + C2 * y ^ 2 + CR * (x ^ 2 + z ^ 2) →
      z ^ 2 ≤ rz * (x ^ 2 + y ^ 2) →
      C3 * CR * (1 + rz) ≤ 1 / 2 →
      2 * κ * C1 ≤ 1 / 4 → 2 * κ * (C3 * CA) ≤ 3 / 4 → κ + 2 * κ * (C3 * (C2 + CR * rz)) ≤ 3 / 4 →
      (A + H + y ^ 2) / 4 ≤ F1 ∧ x ^ 2 ≤ 2 * (C1 * H + C3 * CA * A + C3 * (C2 + CR * rz) * y ^ 2) := by
  sorry

end CrossAbsorb
