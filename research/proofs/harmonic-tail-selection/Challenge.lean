import Mathlib

open MeasureTheory Metric Real InnerProductSpace

/-- Tail-robust selection on a circle. `P` is the regular part of a gain potential, `ψ` a harmonic
part of arbitrary size (the trace-free "radiation tail"), `ℓ` a tangent-plane term. On every circle
about the centre some point `b` has total defect at least the circle average of the defect of `P`
alone: neither `ψ` nor `ℓ` can lower it in every direction. -/
theorem harmonic_tail_selection (P ψ : ℂ → ℝ) (ℓ : ℂ →L[ℝ] ℝ) (r : ℝ) (hr : 0 < r)
    (hψ : HarmonicOnNhd ψ (closedBall 0 r))
    (hP : ContinuousOn P (sphere 0 r)) :
    ∃ b ∈ sphere (0 : ℂ) r,
      circleAverage P 0 r - P 0 ≤ (P b + ψ b) - (P 0 + ψ 0) - ℓ b := by
  sorry
