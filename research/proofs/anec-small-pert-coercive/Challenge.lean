import Mathlib

namespace PertCoercive

/-- Perturbative coercivity of the centre-averaged k = 2 functional (small17 sec. 6.3), abstract reals.
`z0` = weighted norm of the Omega-mean of Z = J/2, `dl` = weighted norm of Z minus its mean, `y` = weighted norm of
`psi e_u`, `F` = the quadratic form (u-derivative of the functional minus the kept NEC term), `V` = staggered-cell variance
of Z. Hypotheses: (h1) locked-limit margin `a z0^2 + b y^2 - B0 z0 y` with `B0^2 <= a b`, minus bounded cross terms
`B1 z0 dl + B2 dl y + B3 dl^2`, is a lower bound for `F`; (h2) discrete Poincare `dl^2 <= CP V`; (h3) the cross-NEC penalty
coefficient is large: `CP (B3 + 2 B1^2/a + 2 B2^2/b + 1) <= Lam`.
Conclusion: `F + Lam V >= (a z0^2 + b y^2)/4 + dl^2`. -/
theorem pert_coercive :
    ∀ (F V z0 y dl a b B0 B1 B2 B3 CP Lam : ℝ),
      0 < a → 0 < b → 0 ≤ B0 → 0 ≤ B1 → 0 ≤ B2 → 0 ≤ B3 → 0 < CP →
      0 ≤ z0 → 0 ≤ y → 0 ≤ dl →
      B0 ^ 2 ≤ a * b →
      a * z0 ^ 2 + b * y ^ 2 - B0 * z0 * y - B1 * z0 * dl - B2 * dl * y - B3 * dl ^ 2 ≤ F →
      dl ^ 2 ≤ CP * V →
      CP * (B3 + 2 * B1 ^ 2 / a + 2 * B2 ^ 2 / b + 1) ≤ Lam →
      (a * z0 ^ 2 + b * y ^ 2) / 4 + dl ^ 2 ≤ F + Lam * V := by
  sorry

end PertCoercive
