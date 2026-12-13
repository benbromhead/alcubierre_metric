import Mathlib

namespace PertCoerciveExplicit

/-- Explicit-constant instance of the perturbative coercivity step (small17 sec. 7.1), abstract reals.
Flat-model constants (eps = 1, centre spread s = 1): locked margin a = 2, b = 3/2, `B0 <= 0.52` (computed 0.5147),
`B1 <= 1.57` (computed 1.5606), `sT = sqrt C_T <= 4.83` (Muckenhoupt bound C_T <= 23.29), B2 = 2 + sT, B3 = 2 + 2 sT,
discrete Poincare constant `CP <= 50` (computed 34-38). Conclusion: every penalty coefficient `Lam >= 4000` gives
`F + Lam V >= (2 z0^2 + (3/2) y^2)/4 + dl^2`. -/
theorem pert_coercive_explicit :
    ∀ (F V z0 y dl B0 B1 sT CP Lam : ℝ),
      0 ≤ z0 → 0 ≤ y → 0 ≤ dl →
      0 ≤ B0 → B0 ≤ 52 / 100 → 0 ≤ B1 → B1 ≤ 157 / 100 → 0 ≤ sT → sT ≤ 483 / 100 → 0 < CP → CP ≤ 50 →
      2 * z0 ^ 2 + 3 / 2 * y ^ 2 - B0 * z0 * y - B1 * z0 * dl - (2 + sT) * dl * y - (2 + 2 * sT) * dl ^ 2 ≤ F →
      dl ^ 2 ≤ CP * V →
      4000 ≤ Lam →
      (2 * z0 ^ 2 + 3 / 2 * y ^ 2) / 4 + dl ^ 2 ≤ F + Lam * V := by
  sorry

end PertCoerciveExplicit
