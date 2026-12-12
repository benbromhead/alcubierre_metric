import Mathlib

namespace ProperDistanceCoercive

/-- Constant chase of the proper-distance weighted generator Riccati (small12 sec. 9), weight `psi^(-k) exp(-eps |sigma|)`,
`k = 1 - eta`, chi-exponent `2 - k/2`. `x = ||psi_u||`, `y = ||psi e_u||`, `z = sqrt(beta)||psi psi_ux||`, `E = sup sqrt(beta) psi |e_x|`,
`r = beta/|alpha|`, `s = sqrt(2c/3)`. `F` = form + weight-derivative terms, bounded below by the eta-form minus `rho (x^2+y^2)`;
`T`, the interpolation inequality and the Landau bounds as in `anec-small-slice-kernels`. Conclusion: `F + T >= (eta/8)(x^2+y^2)`. -/
theorem pd_coercive :
    ∀ (η x y z E r c s F T ew ew' ρ : ℝ), 0 < η → η ≤ 1 → 0 ≤ x → 0 ≤ y → 0 ≤ z → 0 ≤ E → 0 < r → 0 < c →
      c ≤ η / 400 → E ≤ 2 * c → E ^ 2 * r ≤ 49 * c ^ 2 → 0 ≤ s → s ^ 2 = 2 * c / 3 →
      0 ≤ ew → ew ≤ η / 64 → 0 ≤ ew' → ew' ≤ η / 64 → 0 ≤ ρ → ρ ≤ η / 16 →
      z ^ 2 ≤ r / 2 * x * y + (6 * c + 6 * s * E + ew') * x ^ 2 + 2 * E * x * z →
      2 * η * x ^ 2 - 2 * η * x * y + (5 / 4 + η / 2) * y ^ 2 - ρ * (x ^ 2 + y ^ 2) ≤ F →
      -((20 * c + 16 * s * E + ew) * x ^ 2) - 8 * E * x * z ≤ T →
      η / 8 * (x ^ 2 + y ^ 2) ≤ F + T := by
  sorry

end ProperDistanceCoercive
