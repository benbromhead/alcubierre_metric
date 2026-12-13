import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic

noncomputable section
namespace Dist30
open scoped InnerProductSpace

abbrev State (ι : Type) [Fintype ι] := EuclideanSpace ℂ ι

variable {ι : Type} [Fintype ι]

def energy (E : ι → ℝ) (x : State ι) : ℝ := ∑ i, E i * ‖x i‖^2

def evolve (E : ι → ℝ) (t h : ℝ) (x : State ι) : State ι :=
  WithLp.toLp 2 (fun i => Complex.exp (↑(-(E i * t / h)) * Complex.I) * x i)

def prob (A : State ι →ₗ[ℂ] State ι) (x : State ι) : ℝ :=
  (1 + (⟪x, A x⟫_ℂ).re) / 2

theorem fixed_contrast (E : ι → ℝ) (t h L C : ℝ) (x y : State ι)
    (A : State ι →ₗ[ℂ] State ι) (hE : ∀ i, 0 ≤ E i) (ht : 0 ≤ t) (hh : 0 < h)
    (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) (hA : ∀ z, ‖A z‖ ≤ ‖z‖)
    (hleak : |prob A x - prob A y| ≤ L)
    (hreach : C ≤ |prob A (evolve E t h x) - prob A (evolve E t h y)|) :
    h * (max (C - L) 0)^2 ≤ 4 * t * (energy E x + energy E y) ∧
    (L = 0 → 1/2 ≤ C → h/32 ≤ t * max (energy E x) (energy E y)) := by
  sorry

end Dist30
