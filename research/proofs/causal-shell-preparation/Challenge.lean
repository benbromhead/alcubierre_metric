import Mathlib

open MeasureTheory Set

noncomputable section
namespace LocalPreparation

/-- The radial profile is χ(R)(2401/R + b R³) for R>0, zero at the origin.
This is the profile multiplied by R, as it occurs after angular integration. -/
def radial (χ : ℝ → ℝ) (b R : ℝ) : ℝ := χ R * (2401 + b * R^4)

def Cutoff (χ : ℝ → ℝ) : Prop :=
  (∀ r, 0 ≤ χ r) ∧ (∀ r, r ≤ 1 ∨ 7 ≤ r → χ r = 0) ∧
    ∀ r ∈ Icc (2 : ℝ) 6, χ r = 1

/-- Radius times spherical mean at squared radius u, center offset d. -/
def shell (χ : ℝ → ℝ) (b d u : ℝ) : ℝ :=
  if d = 0 then radial χ b (Real.sqrt u)
  else (∫ r in Real.sqrt u - d..Real.sqrt u + d, radial χ b r) / (2 * d)

/-- The normalized light-cone residue for the minimal energy density. -/
def residue (w : ℝ → ℝ) (u : ℝ) : ℝ :=
  deriv (deriv w) u / 2 - deriv (deriv (deriv (fun v => v * w v))) u / 3

/-- Observer time, spatial offset, and switch time. A normalized sampling
measure may include point masses, or a smooth weight times the switch. -/
abbrev Sample := ℝ × ℝ × ℝ

def Tube (z : Sample) : Prop :=
  z.1 ∈ Ioo (4 : ℝ) 5 ∧ z.2.1 ∈ Ico (0 : ℝ) 1 ∧ z.2.2 ∈ Icc (0 : ℝ) 1

def first (χ : ℝ → ℝ) (b : ℝ) (ν : Measure Sample) : ℝ :=
  ∫ z, residue (shell χ b z.2.1) ((z.1 - z.2.2)^2) ∂ν

/-- Normalized free out-state sample: 2π² times the vacuum-subtracted reading.
The coefficients a n are of order n+2 and need not have either sign. -/
def reading (χ : ℝ → ℝ) (b : ℝ) (ν : Measure Sample) (a : ℕ → ℝ) (x : ℝ) : ℝ :=
  first χ b ν * x + ∑' n : ℕ, a n * x^(n+2)

/-- Radial light-cone response, both signs with nonnegative control, and
quantitative all-orders inversion. The wave-to-residue identity, existence of
unitary scattering, Taylor representation and coefficient convergence for a
physical field are external. No QFT or gravitational dynamics is asserted. -/
theorem tune (χ : ℝ → ℝ) (hc : Cutoff χ) (b : ℝ) (hb : b = 1 ∨ b = -1) :
    (∀ r : ℝ, 0 ≤ radial χ b r) ∧
    (∀ d ∈ Ico (0 : ℝ) 1, ∀ u ∈ Ioo (9 : ℝ) 25,
      shell χ b d u = 2401 + b * (u^2 + 2*u*d^2 + d^4/5) ∧
      residue (shell χ b d) u = -b) ∧
    ∀ (ν : Measure Sample) [IsProbabilityMeasure ν], (∀ᵐ z ∂ν, Tube z) →
      first χ b ν = -b ∧
      ∀ (a : ℕ → ℝ) (C L : ℝ), HasSum (fun n : ℕ => (n + 2 : ℝ) * |a n|) C →
        0 < L → L ≤ 1 → 2 * L * C ≤ 1 →
        (∀ x ∈ Icc (0 : ℝ) L, Summable (fun n : ℕ => a n * x^(n+2))) ∧
        (∀ x y : ℝ, 0 ≤ x → x ≤ y → y ≤ L →
          b * (reading χ b ν a x - reading χ b ν a y) ∈ Icc ((y-x)/2) (3*(y-x)/2)) ∧
        (∀ q ∈ Icc (0 : ℝ) (L/2),
          (∃! x, x ∈ Icc (0 : ℝ) L ∧ reading χ b ν a x = -b * q) ∧
          ∀ x ∈ Icc (0 : ℝ) L, reading χ b ν a x = -b * q → x ∈ Icc (2*q/3) (2*q)) := by sorry

end LocalPreparation
