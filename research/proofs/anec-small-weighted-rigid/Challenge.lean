import Mathlib

open Real Filter Topology Set

noncomputable section
namespace WeightedRigid

theorem weighted_rigid :
    ∀ (a s ε κ0 m0 d0 z0 N1 N2 : ℝ) (F F1 ψ0 α β γ x y ν : ℝ → ℝ),
      0 < s → a = s ^ 2 → 0 < ε → 0 ≤ κ0 → 0 ≤ m0 → 0 ≤ d0 → 0 ≤ z0 → 0 ≤ N1 → 0 ≤ N2 →
      16 * (ε * s) ≤ 1 → 256 * N1 ^ 2 * (ε * s) ≤ 1 → 64 * κ0 ≤ ε → 16 * m0 ≤ ε ^ 2 →
      6144 * d0 ^ 2 ≤ ε * s → 24576 * a ^ 2 * m0 ^ 2 ≤ ε * s → 192 * z0 ≤ ε * s →
      192 * s * κ0 ≤ 1 → 1024 * N2 ^ 2 * κ0 ^ 2 * a ≤ ε * s →
      (∀ u, HasDerivAt F (F1 u) u) → Continuous ψ0 → (∀ u, 0 < ψ0 u) →
      (∀ u, 0 ≤ α u ∧ 0 ≤ β u ∧ 0 ≤ γ u ∧ 0 ≤ x u ∧ 0 ≤ y u ∧ 0 ≤ ν u) →
      (∀ u, x u ^ 2 ≤ ε * α u * x u + α u * y u) →
      (∀ u, y u ^ 2 ≤ 3 * (β u ^ 2 + m0 ^ 2 * α u ^ 2 + κ0 ^ 2 * x u ^ 2)) →
      (∀ u, γ u ^ 2 ≤ 2 * x u ^ 2 + 2 * κ0 ^ 2 * α u ^ 2) →
      (∀ u, ε ^ 2 * α u ^ 2 + 6 * a * β u ^ 2
          - (2 * ε * κ0 * α u ^ 2 + ε * d0 * α u * γ u + 2 * a * ε * N1 * γ u * β u
            + 2 * a * ε ^ 2 * α u * β u + 12 * a * ε * κ0 * α u * β u + 2 * a * ε * m0 * α u * γ u
            + z0 * γ u ^ 2 + a * N2 * κ0 * γ u * β u) ≤ F1 u) →
      (∀ u, |F u| ≤ ν u * ((2 * ε + 4 * κ0) * α u + (d0 + 2 * a * m0) * γ u
          + (2 * a * ε + 12 * a * κ0) * β u)) →
      (∀ u, ν u ^ 2 * (ε - 2 * κ0) ≤ 2 * ψ0 u ^ 2) →
      Tendsto (fun t => ∫ u in (0:ℝ)..t, 1 / ψ0 u ^ 2) atTop atTop →
      Tendsto (fun t => ∫ u in t..(0:ℝ), 1 / ψ0 u ^ 2) atBot atTop →
      ∀ u, α u = 0 := by
  sorry

end WeightedRigid
