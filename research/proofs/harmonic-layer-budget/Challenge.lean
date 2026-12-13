import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

open MeasureTheory Set
open scoped ContDiff
noncomputable section
namespace ShellBudget

/-- x = r/R, m = M/R. Curvature and stresses are in R⁻² and (κ R²)⁻¹ units.
The coefficients c,a,h below are their physical values divided by R². -/
def lo : ℝ := 7 / 8
def hi : ℝ := 15 / 16

def Step (χ : ℝ → ℝ) : Prop :=
  ContDiff ℝ ∞ χ ∧ Monotone χ ∧ (∀ x, x ≤ lo → χ x = 0) ∧ (∀ x, hi ≤ x → χ x = 1)

variable (χ : ℝ → ℝ) (m : ℝ)

def P (x : ℝ) := 1 + 2 * m * (1 - χ x)
def F (x : ℝ) := 1 - 2 * m * χ x / x
def weight (x : ℝ) := P χ m x * x ^ 2
def radial (x : ℝ) := weight χ m x * F χ m x

/-- Q = √F dN/dx with N=P√F. -/
def Q (x : ℝ) := -2 * m * F χ m x * deriv χ x +
  P χ m x * m * (χ x / x ^ 2 - deriv χ x / x)

def density (x : ℝ) := 2 * m * deriv χ x / x ^ 2
def pressure (x : ℝ) := -4 * m * F χ m x * deriv χ x / (x * P χ m x) - density χ m x
def angular (x : ℝ) := 2 * m * χ x / x ^ 3

/-- Reduced scalar, Weyl square, Euler and static d'Alembertian, in scaled units. -/
def scalar (x : ℝ) := 2 * density χ m x -
  2 * deriv (fun y => y ^ 2 * Q χ m y) x / weight χ m x

def weyl (x : ℝ) :=
  (scalar χ m x - 3 * (density χ m x - pressure χ m x) + 6 * angular χ m x) ^ 2 / 3

def euler (x : ℝ) :=
  -8 * deriv (fun y => (1 - F χ m y) * Q χ m y) x / weight χ m x

def box (x : ℝ) :=
  deriv (fun y => radial χ m y * deriv (scalar χ m) y) x / weight χ m x

def residual (c a h x : ℝ) :=
  scalar χ m x + c * weyl χ m x - a * euler χ m x + h * box χ m x

def resistance := ∫ x in lo..hi, 1 / radial χ m x
def test (x : ℝ) := (∫ y in x..hi, 1 / radial χ m y) / resistance χ m
def moment (g : ℝ → ℝ) := ∫ x in lo..hi, test χ m x * weight χ m x * g x

/-- Layer energy in R/G units, for a scaled, angular-mean density. -/
def energy (ρ : ℝ → ℝ) := (∫ x in lo..hi, weight χ m x * ρ x) / 2

/-- ρ is apparatus density, p the sum of its three principal spatial stresses
(or spatial trace), q quantum density. The pressure inequality uses only the
sum of the paired null tests. No energy inequality is imposed on q. -/
theorem harmonic_layer_budget (c a h : ℝ) (hs : Step χ) (hm : 0 < m) (hm' : m ≤ 1 / 8)
    (hc : 0 ≤ c) (ha : 0 ≤ a) (hratio : 18 * a ≤ 31 * c) :
    let J := moment χ m
    let D := residual χ m c a h
    let E := energy χ m
    resistance χ m ∈ Icc (32 / 525 : ℝ) (8 / 75) ∧
    (∀ x ∈ Icc lo hi, test χ m x ∈ Icc (0 : ℝ) 1) ∧
    J (box χ m) = 0 ∧ 50 * m ≤ J (scalar χ m) ∧
    3000 * m ^ 2 ≤ J (weyl χ m) ∧ J (euler χ m) ≤ 1080 * m ^ 2 ∧
    50 * m + 1140 * c * m ^ 2 ≤ J D ∧ E (density χ m) = m * (1 + m) ∧
    ∀ ρ p q : ℝ → ℝ, IntervalIntegrable ρ volume lo hi →
      (∀ x ∈ Icc lo hi, 0 ≤ ρ x ∧ -3 * ρ x ≤ p x ∧ D x = ρ x - p x ∧
        ρ x + q x = density χ m x) →
      IntervalIntegrable (fun x => weight χ m x * q x) volume lo hi ∧
      25 * m / 4 + 285 * c * m ^ 2 / 2 ≤ E ρ ∧
      E q ≤ -(41 * m / 8) - 285 * c * m ^ 2 / 2 := by
  sorry

end ShellBudget
