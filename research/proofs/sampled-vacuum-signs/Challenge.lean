import Mathlib

open MeasureTheory Set Real Filter Topology

noncomputable section
namespace Energy28

def symbol (d z : ℝ) : ℝ := d + (1 - d) * (1 + z ^ 2 * (2 * log z - 1))

def shell (μ : Measure ℝ) (z : ℝ) : ℝ := ∫ y, sinc (z * y) ∂μ

def weight (μ ν : Measure ℝ) (z : ℝ) : ℝ := z^2 * shell μ z * shell ν z

def sampled (μ ν : Measure ℝ) (d w r : ℝ) : ℝ :=
  w * (∫ z in Ioi (0 : ℝ), weight μ ν z / symbol d z) + r

/-- Two unit radial source laws, one unit finite-radius sampling law, and the same
strictly positive spin-two response gap. Uniform in the positive normalization
above a fixed floor and in independently bounded additive corrections. -/
theorem sampled_energy_sign_control (A B ν : Measure ℝ)
    [IsProbabilityMeasure A] [IsProbabilityMeasure B] [IsProbabilityMeasure ν]
    (hA : ∀ᵐ y ∂A, y ∈ Icc (4 : ℝ) 5)
    (hB : ∀ᵐ y ∂B, y ∈ Icc (3/2 : ℝ) 2)
    (hν : ∀ᵐ y ∂ν, y ∈ Ioc (0 : ℝ) 1)
    (hi : Integrable (fun y : ℝ => y⁻¹) ν) (m : ℝ) (hm : 0 < m) :
    ∀ T C : ℝ, ∃ e > (0 : ℝ), ∀ d ∈ Ioo (0 : ℝ) e,
      (∀ z > (0 : ℝ), d ≤ symbol d z) ∧ symbol d 1 = d ∧
      IntegrableOn (fun z => weight A ν z / symbol d z) (Ioi 0) ∧
      IntegrableOn (fun z => weight B ν z / symbol d z) (Ioi 0) ∧
      ∀ w ≥ m, ∀ u v : ℝ, |u| ≤ |C| → |v| ≤ |C| →
        sampled A ν d w u < -T ∧ T < sampled B ν d w v := by
  sorry

end Energy28
