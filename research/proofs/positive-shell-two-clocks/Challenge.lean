import Mathlib

open MeasureTheory Set Real

noncomputable section
namespace Gain28

def symbol (d z : ℝ) : ℝ := d + (1 - d) * (1 + z ^ 2 * (2 * log z - 1))

def shell (μ : Measure ℝ) (z : ℝ) : ℝ := ∫ y, sinc (z * y) ∂μ

def numerator (μ : Measure ℝ) (c z : ℝ) : ℝ :=
  shell μ z * ((∫ t in (0 : ℝ)..2 * π, sinc (z * t)) - c * (2 * π) * sinc (z * (2 * π)))

def shift (μ : Measure ℝ) (M c d : ℝ) : ℝ :=
  4 * M / π * (∫ z in Ioi (0 : ℝ), numerator μ c z / symbol d z) - (1 - c) * M / 2

/-- The two half-delay coefficients at KR = 2π, for a positive radial mass law
supported on 4 ≤ Kr ≤ 5, in the unreduced static response with scalar factor 1. -/
theorem simultaneous_advance (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hs : ∀ᵐ y ∂μ, y ∈ Icc (4 : ℝ) 5) (M : ℝ) (hM : 0 < M) :
    ∀ B : ℝ, ∃ e > (0 : ℝ), ∀ d ∈ Ioo (0 : ℝ) e,
      (∀ z > (0 : ℝ), d ≤ symbol d z) ∧
      (∀ c : ℝ, IntegrableOn (fun z => numerator μ c z / symbol d z) (Ioi 0)) ∧
      shift μ M (1 / 3) d < -B ∧ shift μ M 1 d < -B := by
  sorry

end Gain28
