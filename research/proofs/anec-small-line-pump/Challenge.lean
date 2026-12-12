import Mathlib

open Real Filter Topology Set

noncomputable section
namespace LinePump

/-- The beta > 0 analogue of `GeneratorRigid.generator_rigid` (project `anec-small-generator-rigid`) is false:
for every alpha != 0, beta > 0 and every c > 0 there is generator data (psi, e, q = psi_x, r = psi_ux, m = psi psi_xx)
satisfying every hypothesis of that theorem with beta > 0 (scalaron relation, the three literal A_small bounds, the
generator form M_uu >= 0, affine completeness at both ends) with psi_u not identically zero. -/
theorem line_pump_exists :
    ∀ (α β c : ℝ), α ≠ 0 → 0 < β → 0 < c →
      ∃ (ψ ψ1 ψ2 e e1 e2 q r m : ℝ → ℝ),
        (∀ u, HasDerivAt ψ (ψ1 u) u) ∧ (∀ u, HasDerivAt ψ1 (ψ2 u) u) ∧
        (∀ u, HasDerivAt e (e1 u) u) ∧ (∀ u, HasDerivAt e1 (e2 u) u) ∧
        (∀ u, HasDerivAt q (r u) u) ∧ (∀ u, 0 < ψ u) ∧
        (∀ u, e u = -2 * α * (m u - 2 * q u ^ 2)) ∧
        (∀ u, |α| * |6 * m u - 12 * q u ^ 2| ≤ c) ∧
        (∀ u, |β| * |m u - 3 * q u ^ 2| ≤ c) ∧
        (∀ u, |β| * |3 * m u - 3 * q u ^ 2| ≤ c) ∧
        (∀ u, 0 ≤ (2 + (2 + 2 * β / α) * e u - 4 * β * q u ^ 2) * ψ2 u
            - 2 * ψ1 u * e1 u - ψ u * e2 u + 4 * β * ψ u * r u ^ 2) ∧
        Tendsto (fun t => ∫ u in (0:ℝ)..t, 1 / ψ u ^ 2) atTop atTop ∧
        Tendsto (fun t => ∫ u in t..(0:ℝ), 1 / ψ u ^ 2) atBot atTop ∧
        ∃ u, ψ1 u ≠ 0 := by
  sorry

end LinePump
