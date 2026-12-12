import Mathlib

open Real MeasureTheory Filter Topology Set

noncomputable section
namespace BentEndCompletePos

theorem bent_end_complete_pos :
    (∀ (α β c : ℝ) (ψ ψ1 ψ2 ψ3 ψ4 : ℝ → ℝ), 0 < α → β ≠ 0 →
      c * (46 * |α| + 20 * |β|) ≤ 3 * |β| →
      (∀ y, HasDerivAt ψ (ψ1 y) y) → (∀ y, HasDerivAt ψ1 (ψ2 y) y) →
      (∀ y, HasDerivAt ψ2 (ψ3 y) y) → (∀ y, HasDerivAt ψ3 (ψ4 y) y) → (∀ y, 0 < ψ y) →
      (∀ y, |β| * |3 * (ψ y * ψ2 y - ψ1 y ^ 2)| ≤ c) →
      (∀ y, |β| * |ψ y * ψ2 y - 3 * ψ1 y ^ 2| ≤ c) →
      (∀ y, |α| * |6 * ψ y * ψ2 y - 12 * ψ1 y ^ 2| ≤ c) →
      (∀ y, 0 ≤ ψ2 y + α * ψ y ^ 2 * ψ4 y - 5 * α * ψ y * ψ2 y ^ 2
          + 2 * (β - α) * ψ1 y ^ 2 * ψ2 y) →
      (∀ y, ψ1 y * (1 - (5 * α + 2 * β) * ψ y * ψ2 y + (4 * α + 2 * β) * ψ1 y ^ 2)
          + α * ψ y ^ 2 * ψ3 y ≤ 0) →
      Tendsto (fun t => ∫ y in (0:ℝ)..t, 1 / ψ y ^ 2) atTop atTop) ∧
    (∀ (α β c : ℝ) (ψ ψ1 ψ2 ψ3 ψ4 : ℝ → ℝ), 0 < α → β ≠ 0 →
      c * (46 * |α| + 20 * |β|) ≤ 3 * |β| →
      (∀ y, HasDerivAt ψ (ψ1 y) y) → (∀ y, HasDerivAt ψ1 (ψ2 y) y) →
      (∀ y, HasDerivAt ψ2 (ψ3 y) y) → (∀ y, HasDerivAt ψ3 (ψ4 y) y) → (∀ y, 0 < ψ y) →
      (∀ y, |β| * |3 * (ψ y * ψ2 y - ψ1 y ^ 2)| ≤ c) →
      (∀ y, |β| * |ψ y * ψ2 y - 3 * ψ1 y ^ 2| ≤ c) →
      (∀ y, |α| * |6 * ψ y * ψ2 y - 12 * ψ1 y ^ 2| ≤ c) →
      (∀ y, 0 ≤ ψ2 y + α * ψ y ^ 2 * ψ4 y - 5 * α * ψ y * ψ2 y ^ 2
          + 2 * (β - α) * ψ1 y ^ 2 * ψ2 y) →
      (∀ y, 0 ≤ ψ1 y * (1 - (5 * α + 2 * β) * ψ y * ψ2 y + (4 * α + 2 * β) * ψ1 y ^ 2)
          + α * ψ y ^ 2 * ψ3 y) →
      Tendsto (fun t => ∫ y in t..(0:ℝ), 1 / ψ y ^ 2) atBot atTop) := by
  sorry

end BentEndCompletePos
