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
  intro F1 A H x y z Dl κ C1 C2 C3 CA CR rz hA hH hκ hC1 hC2 hC3 hCA hCR hrz h1 h2 h3 h4 hs0 hs1 hs2 hs3
  have hx2 : 0 ≤ x ^ 2 := sq_nonneg x
  have hy2 : 0 ≤ y ^ 2 := sq_nonneg y
  -- x^2 <= C1 H + C3 CA A + C3 C2 y^2 + C3 CR (x^2 + z^2)
  have hstep : x ^ 2 ≤ C1 * H + C3 * (CA * A + C2 * y ^ 2 + CR * (x ^ 2 + z ^ 2)) := by
    have := mul_le_mul_of_nonneg_left h3 hC3; linarith only [h2, this]
  have hz' : CR * (x ^ 2 + z ^ 2) ≤ CR * ((1 + rz) * x ^ 2 + rz * y ^ 2) := by
    apply mul_le_mul_of_nonneg_left _ hCR
    have : z ^ 2 ≤ rz * x ^ 2 + rz * y ^ 2 := by linarith only [h4, show rz * (x ^ 2 + y ^ 2) = rz * x ^ 2 + rz * y ^ 2 by ring]
    nlinarith only [this]
  have hstep2 : x ^ 2 ≤ C1 * H + C3 * CA * A + C3 * C2 * y ^ 2 + (C3 * CR * (1 + rz)) * x ^ 2 + C3 * CR * rz * y ^ 2 := by
    have := mul_le_mul_of_nonneg_left hz' hC3
    have e1 : C3 * (CA * A + C2 * y ^ 2 + CR * (x ^ 2 + z ^ 2)) =
        C3 * CA * A + C3 * C2 * y ^ 2 + C3 * (CR * (x ^ 2 + z ^ 2)) := by ring
    have e2 : C3 * (CR * ((1 + rz) * x ^ 2 + rz * y ^ 2)) = (C3 * CR * (1 + rz)) * x ^ 2 + C3 * CR * rz * y ^ 2 := by ring
    linarith only [hstep, this, e1, e2]
  have hhalf : (C3 * CR * (1 + rz)) * x ^ 2 ≤ (1 / 2) * x ^ 2 := mul_le_mul_of_nonneg_right hs0 hx2
  have hx : x ^ 2 ≤ 2 * (C1 * H + C3 * CA * A + C3 * (C2 + CR * rz) * y ^ 2) := by
    have e : C3 * (C2 + CR * rz) * y ^ 2 = C3 * C2 * y ^ 2 + C3 * CR * rz * y ^ 2 := by ring
    linarith only [hstep2, hhalf, e]
  refine ⟨?_, hx⟩
  have hκx : κ * x ^ 2 ≤ κ * (2 * (C1 * H + C3 * CA * A + C3 * (C2 + CR * rz) * y ^ 2)) :=
    mul_le_mul_of_nonneg_left hx hκ
  have e3 : κ * (2 * (C1 * H + C3 * CA * A + C3 * (C2 + CR * rz) * y ^ 2)) =
      (2 * κ * C1) * H + (2 * κ * (C3 * CA)) * A + (2 * κ * (C3 * (C2 + CR * rz))) * y ^ 2 := by ring
  have b1 : (2 * κ * C1) * H ≤ (1 / 4) * H := mul_le_mul_of_nonneg_right hs1 hH
  have b2 : (2 * κ * (C3 * CA)) * A ≤ (3 / 4) * A := mul_le_mul_of_nonneg_right hs2 hA
  have b3 : (κ + 2 * κ * (C3 * (C2 + CR * rz))) * y ^ 2 ≤ (3 / 4) * y ^ 2 := mul_le_mul_of_nonneg_right hs3 hy2
  have e4 : κ * (x ^ 2 + y ^ 2) = κ * x ^ 2 + κ * y ^ 2 := by ring
  have e5 : (κ + 2 * κ * (C3 * (C2 + CR * rz))) * y ^ 2 = κ * y ^ 2 + (2 * κ * (C3 * (C2 + CR * rz))) * y ^ 2 := by ring
  linarith only [h1, hκx, e3, b1, b2, b3, e4, e5, hA, hH, hy2]

end CrossAbsorb
