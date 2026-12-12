import Mathlib

open MeasureTheory Set Filter Topology

namespace Detector

/-- `x = 1/(4s)`. The unnormalized heat pairing is the half-line Gaussian
    transform of a cosine response. `d` can overestimate the aperture distance. -/
structure HeatProbe (lo d T : ℝ) (H w Y : ℝ → ℝ) : Prop where
  floor : 0 ≤ lo
  ordered : lo ≤ d
  deadline : d < T
  wave : Continuous w
  bounded : ∃ B : ℝ, 0 < B ∧ ∀ t : ℝ, |w t| ≤ B
  early : ∀ t ∈ Ioc 0 lo, w t = 0
  transform : ∀ x : ℝ, 0 < x → H x = ∫ t in Ioi (0:ℝ), Real.exp (-x * t^2) * w t
  heatRate : ∀ E : ℝ, d < E → ∀ᶠ x : ℝ in atTop, Real.exp (-x * E^2) ≤ H x
  primitive : ∀ t ∈ Ioo 0 T, HasDerivAt Y (w t) t

/-- The two bit channels have opposite infinitesimal polarizations. The sample
    clock is common to them. `cut` is a comparison deadline in the same unit. -/
structure Readout (T rate : ℝ) (Y : ℝ → ℝ) (plus minus clock : ℝ → ℝ → ℝ)
    (cut : ℝ → ℝ) : Prop where
  start : ∀ t ∈ Ioo 0 T, plus t 0 = 0 ∧ minus t 0 = 0
  linear : ∀ t ∈ Ioo 0 T, HasDerivAt (plus t) (Y t) 0 ∧ HasDerivAt (minus t) (-Y t) 0
  rate_pos : 0 < rate
  stamp : ∀ t ∈ Ioo 0 T, clock t 0 = rate * t ∧ ContinuousAt (clock t) 0
  slow : rate * T < cut 0
  stable : ContinuousAt cut 0

theorem heat_to_finite_readout (lo d T rate : ℝ) (H w Y : ℝ → ℝ)
    (plus minus clock : ℝ → ℝ → ℝ) (cut : ℝ → ℝ)
    (h : HeatProbe lo d T H w Y) (r : Readout T rate Y plus minus clock cut) :
    ∃ t ∈ Ioo lo T, 0 < w t ∧ Y t ≠ 0 ∧
      ∀ᶠ ε : ℝ in 𝓝[>] 0, 0 < clock t ε ∧ clock t ε < cut ε ∧
        plus t ε * minus t ε < 0 ∧
        ε * |Y t| / 2 < |plus t ε| ∧ ε * |Y t| / 2 < |minus t ε| := by sorry

end Detector
