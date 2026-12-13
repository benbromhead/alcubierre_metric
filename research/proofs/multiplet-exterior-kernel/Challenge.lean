import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic

open Filter Real Topology

noncomputable section
namespace Ground27

def weight (S D V : ℕ) : ℝ := (S : ℝ) + 6 * D + 12 * V

def angular (s : ℝ) : ℝ :=
  ∫ a in (-1 : ℝ)..1, (1 - (max 1 s + min 1 s * a)) / (2 * max 1 s)

def radial (R : ℝ) : ℝ :=
  ∫ s in R⁻¹..R, (4 * π / s ^ 5) * angular s

def timeKernel (u : ℝ) : ℝ :=
  ((1 - 2 * u ^ 2 / (1 + u ^ 2)) ^ 2 - 1 / 4) / (1 + u ^ 2) ^ 4

def timePart (R : ℝ) : ℝ := 2 * ∫ u in (0 : ℝ)..R, timeKernel u

def response (M : ℝ) (S D V : ℕ) (R : ℝ) : ℝ :=
  2 * M * (weight S D V / (3 * π ^ 4)) * radial R * timePart R

theorem exterior_multiplet (M : ℝ) (S D V : ℕ) :
    (∀ s : ℝ, 0 < s → angular s = (1 - max 1 s) / max 1 s) ∧
    (∀ R : ℝ, 1 ≤ R → radial R = 4 * π * (R⁻¹ ^ 4 / 4 - R⁻¹ ^ 5 / 5) - π / 5) ∧
    Tendsto radial atTop (𝓝 (-π / 5)) ∧
    Tendsto timePart atTop (𝓝 (π / 8)) ∧
    (∀ ρ : ℝ → ℝ,
      Tendsto (fun R => R ^ 5 * ρ R - response M S D V R) atTop (𝓝 0) →
      Tendsto (fun R => R ^ 5 * ρ R) atTop (𝓝 (-(M * weight S D V) / (60 * π ^ 2))) ∧
      (M ≠ 0 → 0 < S + D + V → ∀ b : ℝ, ∀ᶠ R in atTop, b < R ∧ M * ρ R < 0 ∧ ρ R ≠ 0)) := by
  sorry

end Ground27
