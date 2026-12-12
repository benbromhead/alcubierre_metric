import Lemmas.OpticalBound
import Lemmas.NullAttainment
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
theorem firstOptical (u : Profile) (hu : ContDiff ℝ ∞ u) (hp : ∀ r, 0 < u r) (R : ℝ) (hR : 0 < R) : FirstLight u R (opticalClock u R) := by
  obtain ⟨γ,h0,h1,hc,hn⟩ := nullAttainment u hu hp R hR
  exact ⟨⟨⟨γ,h0,h1,hc⟩, fun τ hτ => opticalBound u hu hp R τ hR hτ⟩, γ,h0,h1,hc,hn⟩
end
