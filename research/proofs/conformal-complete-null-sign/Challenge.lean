import Mathlib
open MeasureTheory Filter Topology Real
namespace Null30

noncomputable def flux (α : ℝ) (f v : ℝ → ℝ) (x : ℝ) := exp (-2*α*f x) * v x
noncomputable def energy (α : ℝ) (f v : ℝ → ℝ) (x : ℝ) := exp (-2*α*f x) * (v x)^2
noncomputable def jordan (α : ℝ) (f v w : ℝ → ℝ) (x : ℝ) :=
  exp (-2*α*f x) * (2*(v x)^2 - 2*α*w x + 2*α^2*(v x)^2)

theorem averaged (α : ℝ) (f v w : ℝ → ℝ) (hα : 1 < α^2)
    (hf : ∀ x, HasDerivAt f (v x) x) (hv : ∀ x, HasDerivAt v (w x) x) (hw : Continuous w)
    (hl : Tendsto (flux α f v) atBot (𝓝 0)) (hr : Tendsto (flux α f v) atTop (𝓝 0))
    (he : Integrable (energy α f v)) (hn : ∃ x, v x ≠ 0) :
    let I := 2*(1-α^2) * ∫ x, energy α f v x
    Tendsto (fun p : ℝ × ℝ => ∫ x in p.1..p.2, jordan α f v w x)
      (atBot ×ˢ atTop) (𝓝 I) ∧ I < 0 ∧
      ∃ a b R : ℝ, a < b ∧ 0 < R ∧ 4/R < ∫ x in a..b, 2*(v x)^2 := by
  sorry
end Null30
