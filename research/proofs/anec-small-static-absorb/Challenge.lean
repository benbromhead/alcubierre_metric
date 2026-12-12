import Mathlib

namespace StaticAbsorb

/-- Static two-variable absorption step (small17 sec. 1), abstract reals at one value of the line
parameter x. `F1` = d/dx of the weighted static functional at k = 1 (before the correction),
`g` = |beta| d/dx Gamma1 (the x-derivative term of the static interpolation identity),
`A` = weighted integral of `psi M_xx`, `H` = Hardy gain, `x, y, z` = weighted norms of `psi_x`,
`psi e_x`, `sqrt|beta| psi d_y psi_x`, `Dl` = squared weighted distance of `psi_x` from its
window-piecewise-constant part, `W0` = uncorrected functional, `Gc` = functional correction,
`P` = weighted mass of `psi^2`.
Hypotheses: (h1) lower bound of `F1` with O(c) remainder and the explicit correlation term `KE x z`;
(h2) reverse Hardy on windows; (h3) cross-NEC window estimate WITHOUT z (static); (h4) static
interpolation with the derivative term `g`; (h5) `W0^2 <= 9 P (H + y^2)`; (h6) `Gc^2 <= d^2 P x^2`;
smallness of the constants (theta > 0 free).
Conclusion: with mu = KE/(2 theta), `F1 + mu g >= (A + H + y^2)/4`, `x^2 <= 2(C1 H + C3 CA A + C3 C2 y^2)`,
and the Riccati bound `(W0 + Gc)^2 <= 4 K P (F1 + mu g)`, K = 18 + 4 d^2 (C1 + C3 CA + C3 C2). -/
theorem static_absorb :
    ∀ (F1 A H x y z Dl g κ KE θ C1 C2 C3 CA CR rz W0 Gc P d : ℝ),
      0 ≤ A → 0 ≤ H → 0 ≤ x → 0 ≤ z → 0 ≤ κ → 0 ≤ KE → 0 < θ →
      0 ≤ C1 → 0 ≤ C2 → 0 ≤ C3 → 0 ≤ CA → 0 ≤ CR → 0 ≤ rz → 0 ≤ P → 0 ≤ d →
      A + H / 2 + y ^ 2 - κ * (x ^ 2 + y ^ 2 + H) - KE * x * z ≤ F1 →
      x ^ 2 ≤ C1 * H + C3 * Dl →
      Dl ≤ CA * A + C2 * y ^ 2 + CR * x ^ 2 →
      z ^ 2 ≤ rz * (x ^ 2 + y ^ 2 + H) + g →
      W0 ^ 2 ≤ 9 * P * (H + y ^ 2) →
      Gc ^ 2 ≤ d ^ 2 * P * x ^ 2 →
      C3 * CR ≤ 1 / 2 →
      (κ + KE * (θ + rz / θ) / 2) * (2 * C1 + 1) ≤ 1 / 4 →
      2 * (κ + KE * (θ + rz / θ) / 2) * (C3 * CA) ≤ 3 / 4 →
      (κ + KE * (θ + rz / θ) / 2) * (2 * (C3 * C2) + 1) ≤ 3 / 4 →
      (A + H + y ^ 2) / 4 ≤ F1 + KE / (2 * θ) * g ∧
      x ^ 2 ≤ 2 * (C1 * H + C3 * CA * A + C3 * C2 * y ^ 2) ∧
      (W0 + Gc) ^ 2 ≤ 4 * (18 + 4 * d ^ 2 * (C1 + C3 * CA + C3 * C2)) * P * (F1 + KE / (2 * θ) * g) := by
  sorry

end StaticAbsorb
