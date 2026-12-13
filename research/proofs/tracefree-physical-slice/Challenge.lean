import Mathlib
open MeasureTheory Filter Topology Set Real
namespace TF30

noncomputable def cost (p d : ℝ → ℝ) (x : ℝ) := x^2 * |d x - p x / x|

theorem rigidity :
    (∀ p d : ℝ → ℝ, (∀ x ∈ Ici (1 : ℝ), HasDerivAt p (d x) x) →
      ContinuousOn d (Ici 1) → Tendsto (fun x => p x / x) atTop (𝓝 0) →
      IntegrableOn (cost p d) (Ioi 1) →
      (∀ r ≥ (1 : ℝ), |r^2 * p r| ≤ ∫ x in Ioi r, cost p d x) ∧
      Tendsto (fun r => r^2 * p r) atTop (𝓝 0)) ∧
    (∀ B Y : ℝ → ℝ → ℝ, (∀ y z, HasDerivAt (fun t => B t z) (Y y z) y) →
      (∀ y z, HasDerivAt (Y y) 0 z) →
      (∀ z, Tendsto (fun y => B y z) atTop (𝓝 0)) →
      (∀ y, Tendsto (B y) atTop (𝓝 0)) → ∀ y z, B y z = 0) := by
  sorry
end TF30
