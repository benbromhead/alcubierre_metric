import Mathlib

open Real Filter Topology Set

noncomputable section
namespace GeneratorRigidB

theorem generator_rigid_b :
    ∀ (α β c : ℝ) (ψ ψ1 ψ2 e e1 e2 q1 q2 r1 r2 mm dd : ℝ → ℝ),
      α ≠ 0 → β < 0 → 0 < 3 + 2 * β / α → 0 ≤ c →
      60 * c * (4 + 2 * β / α) ≤ 3 + 2 * β / α → 60 * c * (4 + 2 * β / α) ≤ 1 →
      (∀ u, HasDerivAt ψ (ψ1 u) u) → (∀ u, HasDerivAt ψ1 (ψ2 u) u) →
      (∀ u, HasDerivAt e (e1 u) u) → (∀ u, HasDerivAt e1 (e2 u) u) →
      (∀ u, HasDerivAt q1 (r1 u) u) → (∀ u, HasDerivAt q2 (r2 u) u) → (∀ u, 0 < ψ u) →
      (∀ u, e u = -2 * α * (mm u - 2 * (q1 u ^ 2 + q2 u ^ 2))) →
      (∀ u, |α| * |6 * mm u - 12 * (q1 u ^ 2 + q2 u ^ 2)| ≤ c) →
      (∀ u, |β| * |mm u - 3 * (q1 u ^ 2 + q2 u ^ 2)| ≤ c) →
      (∀ u, |β| * |2 * dd u + mm u - 3 * (q1 u ^ 2 + q2 u ^ 2)| ≤ c) →
      (∀ u, |β| * |2 * (mm u - dd u) + mm u - 3 * (q1 u ^ 2 + q2 u ^ 2)| ≤ c) →
      (∀ u, 0 ≤ (2 + (2 + 2 * β / α) * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ2 u
          - 2 * ψ1 u * e1 u - ψ u * e2 u + 4 * β * ψ u * (r1 u ^ 2 + r2 u ^ 2)) →
      Tendsto (fun t => ∫ u in (0:ℝ)..t, 1 / ψ u ^ 2) atTop atTop →
      Tendsto (fun t => ∫ u in t..(0:ℝ), 1 / ψ u ^ 2) atBot atTop →
      ∀ u, ψ1 u = 0 := by
  sorry

end GeneratorRigidB
