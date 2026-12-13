import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

open MeasureTheory Set
open scoped ContDiff
noncomputable section
namespace ShellTrace

/-- L and T lie strictly inside the flat core and the Schwarzschild end. -/
def Shell (χ : ℝ → ℝ) (M C L u v T : ℝ) : Prop :=
  ContDiff ℝ ∞ χ ∧ 1 ≤ C ∧ 2 * M < u ∧ 0 < L ∧ L < u ∧ u < v ∧ v < T ∧
  (∀ r, χ r ∈ Icc (0 : ℝ) 1) ∧ (∀ r, r < u → χ r = 0) ∧ (∀ r, v < r → χ r = 1)

variable (χ : ℝ → ℝ) (M C : ℝ)

def F (r : ℝ) : ℝ := 1 - 2 * M * χ r / r
def P (r : ℝ) : ℝ := C - (C - 1) * χ r
def N (r : ℝ) : ℝ := P χ C r * Real.sqrt (F χ M r)
def Q (r : ℝ) : ℝ := F χ M r * deriv (P χ C) r + P χ C r * deriv (F χ M) r / 2

/-- Lower orthonormal Riemann entries 0101, 0202=0303, 1212=1313, 2323. -/
def A (r : ℝ) : ℝ := deriv (Q χ M C) r / P χ C r
def U (r : ℝ) : ℝ := Q χ M C r / (r * P χ C r)
def V (r : ℝ) : ℝ := -deriv (F χ M) r / (2 * r)
def D (r : ℝ) : ℝ := (1 - F χ M r) / r ^ 2

def scalar (r : ℝ) : ℝ :=
  -2 * A χ M C r - 4 * U χ M C r + 4 * V χ M r + 2 * D χ M r

def riemSq (r : ℝ) : ℝ :=
  4 * (A χ M C r ^ 2 + 2 * U χ M C r ^ 2 + 2 * V χ M r ^ 2 + D χ M r ^ 2)

def ricSq (r : ℝ) : ℝ :=
  (A χ M C r + 2 * U χ M C r) ^ 2 + (-A χ M C r + 2 * V χ M r) ^ 2 +
  2 * (-U χ M C r + V χ M r + D χ M r) ^ 2

def weylSq (r : ℝ) : ℝ := riemSq χ M C r - 2 * ricSq χ M C r + scalar χ M C r ^ 2 / 3
def euler (r : ℝ) : ℝ := riemSq χ M C r - 4 * ricSq χ M C r + scalar χ M C r ^ 2

def boxR (r : ℝ) : ℝ :=
  F χ M r * deriv (deriv (scalar χ M C)) r +
  (deriv (F χ M) r + F χ M r * deriv (P χ C) r / P χ C r + 2 * F χ M r / r) *
    deriv (scalar χ M C) r

def residual (c a h r : ℝ) : ℝ :=
  scalar χ M C r + c * weylSq χ M C r - a * euler χ M C r + h * boxR χ M C r

def weighted (g : ℝ → ℝ) (r : ℝ) : ℝ := P χ C r * r ^ 2 * g r
def moment (L T : ℝ) (g : ℝ → ℝ) : ℝ := ∫ r in L..T, weighted χ C g r
def tail (T : ℝ) (g : ℝ → ℝ) : ℝ := ∫ r in Ioi T, weighted χ C g r

theorem shell_trace_virial (χ : ℝ → ℝ) (M C L u v T c a h : ℝ)
    (hs : Shell χ M C L u v T) (hM : 0 < M) (hc : 0 ≤ c) :
    let d := residual χ M C c a h
    (∀ r, 0 < r → 0 < F χ M r ∧ 0 < P χ C r ∧
      Q χ M C r = Real.sqrt (F χ M r) * deriv (N χ M C) r ∧ 0 ≤ weylSq χ M C r) ∧
    (∀ r, 0 < r → r < u → d r = 0) ∧
    (∀ r, v < r → d r = 48 * (c - a) * M ^ 2 / r ^ 6) ∧
    IntervalIntegrable (weighted χ C d) volume L T ∧
    IntegrableOn (weighted χ C d) (Ioi T) ∧
    moment χ C L T (scalar χ M C) = 2 * M * C ∧
    moment χ C L T (euler χ M C) = -16 * M ^ 2 / T ^ 3 ∧
    moment χ C L T (boxR χ M C) = 0 ∧
    tail χ C T d = 16 * (c - a) * M ^ 2 / T ^ 3 ∧
    moment χ C L T d + tail χ C T d =
      2 * M * C + c * (moment χ C L T (weylSq χ M C) + 16 * M ^ 2 / T ^ 3) ∧
    0 < 2 * M * C ∧ 2 * M * C ≤ moment χ C L T d + tail χ C T d ∧
    (∃ r ∈ Icc L T, 0 < d r) ∧
    (∀ τ : ℝ → ℝ, (∀ r, 0 < r → d r + τ r = 0) →
      moment χ C L T τ + tail χ C T τ ≤ -(2 * M * C)) := by
  sorry

end ShellTrace
