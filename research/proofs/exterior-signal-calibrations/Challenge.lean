import Mathlib

open MeasureTheory Set Real Filter Topology

noncomputable section
namespace Leg28

def symbol (d z : ℝ) : ℝ := d + (1 - d) * (1 + z ^ 2 * (2 * log z - 1))

def shell (μ : Measure ℝ) (z : ℝ) : ℝ := ∫ y, sinc (z * y) ∂μ

def inner (n : ℕ) : ℝ := n * (2 * π)
def outer (m : ℕ) : ℝ := inner m + π

def numerator (μ : Measure ℝ) (n m : ℕ) (c l r z : ℝ) : ℝ :=
  shell μ z * (c * (∫ t in inner n..outer m, sinc (z*t)) +
    l * sinc (z * inner n) + r * sinc (z * outer m))

def below (μ : Measure ℝ) (n m : ℕ) (M d T C c l r : ℝ) : Prop :=
  IntegrableOn (fun z => numerator μ n m c l r z / symbol d z) (Ioi 0) ∧
  ∀ u : ℝ, |u| ≤ |C| →
    4 * M / π * (∫ z in Ioi (0 : ℝ), numerator μ n m c l r z / symbol d z) + u < -T

/-- In order: the four first variations P−L, T∞−P, T_inner−P, T_outer−P.
The same gap works for all four, uniformly in bounded additive corrections. -/
theorem exterior_leg_comparison (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hs : ∀ᵐ y ∂μ, y ∈ Icc (4 : ℝ) 5) (M : ℝ) (hM : 0 < M)
    (n m : ℕ) (hn : 1 ≤ n) (hnm : n ≤ m) :
    5 < inner n ∧ inner n < outer m ∧
    ∀ T C : ℝ, ∃ e > (0 : ℝ), ∀ d ∈ Ioo (0 : ℝ) e,
      (∀ z > (0 : ℝ), d ≤ symbol d z) ∧ symbol d 1 = d ∧
      below μ n m M d T C (1/3) (inner n/3) (-outer m/3) ∧
      below μ n m M d T C (2/3) 0 0 ∧
      below μ n m M d T C (2/3) (-(2/3)*(outer m-inner n)) 0 ∧
      below μ n m M d T C (2/3) 0 (-(2/3)*(outer m-inner n)) := by
  sorry

end Leg28
