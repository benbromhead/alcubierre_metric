import Mathlib

open Set
open scoped ContDiff
noncomputable section
namespace AxisTrace

structure Pulse (I f : ℝ → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ I
  mono : Monotone I
  early : ∀ u ≤ (100 : ℝ), I u = 0
  late : ∀ u ≥ (101 : ℝ), I u = 1
  radial : ContDiff ℝ ∞ f
  range : ∀ r ≥ (0 : ℝ), f r ∈ Icc (0 : ℝ) 1
  core : ∀ r ∈ Icc (0 : ℝ) 17, f r = 1
  exterior : ∀ r ≥ (18 : ℝ), f r = 0

def bend (f : ℝ → ℝ) (r : ℝ) := (deriv f r)^2 + f r * deriv (deriv f) r

/-- Expanded geometric jets at (t, σr, 0, 0), σ = ±1 in the theorem.
The identification with the four-dimensional curvature of the shift metric
and the physical Ward identity are external. The Laplacian includes both
transverse derivatives. The time derivative of the shift is not frozen. -/
def trace (I f : ℝ → ℝ) (m l c e h d t r σ : ℝ) : ℝ :=
  let a := m * deriv I t
  let v := m * deriv (deriv I) t
  let w := m * deriv (deriv (deriv I)) t
  let j := m * deriv (deriv (deriv (deriv I))) t
  let F := f r
  let P := deriv f r
  let Q := deriv (deriv f) r
  let T := deriv (deriv (deriv f)) r
  let K := deriv (deriv (deriv (deriv f))) r
  let D := bend f r
  let D1 := 3*P*Q + F*T
  let D2 := 3*Q^2 + 4*P*T + F*K
  let J := 2*F*(Q-P/r) + 3*P^2/2
  let b := a*F
  let bt := v*F
  let bx := σ*a*P
  let byy := a*P/r
  let R := 2*a^2*D + 2*σ*v*P
  let Rt := 4*a*v*D + 2*σ*w*P
  let Rtt := 4*(v^2+a*w)*D + 2*σ*j*P
  let Rx := 2*σ*a^2*D1 + 2*v*Q
  let Rxt := 4*σ*a*v*D1 + 2*w*Q
  let Rxx := 2*a^2*D2 + 2*σ*v*T
  let lap := 2*a^2*(D2+2*D1/r) - 4*a^2*J/r^2 + 2*σ*v*(T+2*Q/r-2*P/r^2)
  let box := lap - Rtt - 2*b*Rxt - bt*Rx - bx*Rt - 2*b*bx*Rx - b^2*Rxx
  let riemSq := 4*((-R/2)^2 - 4*(byy/2)^2)
  let ricSq := (-R/2)^2 + (R/2)^2 - 2*byy^2
  l*R + c*(riemSq-2*ricSq+R^2/3) + e*(riemSq-4*ricSq+R^2) + h*box + d*R^2

def gap (I f : ℝ → ℝ) (m l c e h d r t : ℝ) : ℝ :=
  trace I f m l c e h d t r 1 - trace I f m l c e h d t r (-1)

/-- A single wall radius chosen before the coefficients suffices. At that
radius classify all blind cases, including zero shift, an arbitrary box
counterterm, and a possible cancellation by a separate R² trace. In all
other cases the axial difference has both signs, and it cannot remain zero
on any initial interval in which the drift has already become nonzero. -/
theorem pulse_trace :
    (∃ I f, Pulse I f) ∧
    ∀ I f, Pulse I f → ∃ r ∈ Ioo (17 : ℝ) 18, deriv f r ≠ 0 ∧ bend f r ≠ 0 ∧
    ∀ m l c e h d : ℝ,
      ((∀ t ∈ Ioo (100 : ℝ) 101, trace I f m l c e h d t r 1 = 0 ∧
          trace I f m l c e h d t r (-1) = 0) ↔
        m = 0 ∨ (l = 0 ∧ h = 0 ∧ c + 3*d = 0 ∧ e = 0)) ∧
      (m ≠ 0 → (l ≠ 0 ∨ h ≠ 0 ∨ c + 3*d ≠ 0) →
        (∃ t ∈ Ioo (100 : ℝ) 101, 0 < gap I f m l c e h d r t) ∧
        (∃ t ∈ Ioo (100 : ℝ) 101, gap I f m l c e h d r t < 0) ∧
        ∀ T : ℝ, (∃ t ∈ Ioo (100 : ℝ) T, m * deriv I t ≠ 0) →
          ∃ t ∈ Ioo (100 : ℝ) T, gap I f m l c e h d r t ≠ 0) := by
  sorry

end AxisTrace
end
