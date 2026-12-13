import Mathlib

noncomputable section
open Set MeasureTheory
namespace IndependentTrace

/-- Necessary radial data; P,B,N are allowed to be independent in this relaxation. -/
structure Profile (b : ℝ) where
  A : ℝ → ℝ
  S : ℝ → ℝ
  d : ℝ → ℝ
  P : ℝ → ℝ
  B : ℝ → ℝ
  D : ℝ → ℝ
  N : ℝ → ℝ
  cA : Continuous A
  cS : Continuous S
  cd : Continuous d
  cP : Continuous P
  cB : Continuous B
  cD : Continuous D
  cN : Continuous N
  density : ∀ r ∈ Icc 0 b, 0 ≤ A r
  redshift : ∀ r ∈ Icc 0 b, 0 < P r
  radial : ∀ r ∈ Icc 0 b, 0 < B r ∧ B r ≤ 1
  lapse : ∀ r ∈ Icc 0 b, 0 < N r
  edge : A b = 0
  norm : N b ≤ 1
  origin : D 0 = 0
  scalar : ∀ r ∈ Ioo 0 b, HasDerivAt D (r^2 * P r * (A r - S r / 2)) r
  gradient : ∀ r ∈ Ioo 0 b, HasDerivAt N (D r / (r^2 * B r)) r

variable {b : ℝ}

def L (g : Profile b) (c r : ℝ) : ℝ :=
  (1 - 4 * c * g.A r / 3) * g.S r + (4 * c / 3) * (2 * (g.A r)^2 + (g.d r)^2)

/-- H = -h > 0. T = 2m/r³, J = Pr²F S', Z² = Weyl square. -/
structure Flux (g : Profile b) (c H : ℝ) where
  T : ℝ → ℝ
  J : ℝ → ℝ
  X : ℝ → ℝ
  Z : ℝ → ℝ
  cT : Continuous T
  cJ : Continuous J
  cX : Continuous X
  center : T 0 = g.A 0 / 3
  exterior : 4 * c * T b < 1
  regular : J 0 = 0
  terminal : J b = 0
  vacuum : g.S b = 0
  mass : ∀ r ∈ Ioo 0 b, HasDerivAt (fun s => s^3 * T s) (r^2 * g.A r) r
  shear : ∀ r ∈ Ioo 0 b, g.d r = g.S r / 2 - g.A r / 2 +
    (3 * g.D r / (r^3 * g.P r) - 3 * T r / 2)
  curvature : ∀ r ∈ Ioo 0 b, HasDerivAt g.S (J r / (r^2 * g.P r * (g.B r)^2)) r
  trace : ∀ r ∈ Ioo 0 b, HasDerivAt J (r^2 * g.P r * L g c r / H) r
  balance : ∀ r ∈ Icc 0 b, X r = (1 - 4 * c * T r) * g.D r + H * J r / 2
  virial : ∀ r ∈ Ioo 0 b, HasDerivAt X (r^2 * g.P r * (g.A r + c * (Z r)^2 / 2)) r

def Exact (g : Profile b) (c H : ℝ) : Prop :=
  (H = 0 ∧ ∀ r ∈ Icc 0 b, L g c r = 0) ∨ (0 < H ∧ Nonempty (Flux g c H))

/-- z is the projected spatial coordinate, t the normalized time. -/
def Projected (g : Profile b) (r z t : ℝ → ℝ) : Prop :=
  AbsolutelyContinuousOnInterval z 0 1 ∧ AbsolutelyContinuousOnInterval t 0 1 ∧
  z 1 - z 0 = 2 * b ∧
  ∀ᵐ s ∂volume.restrict (Icc (0 : ℝ) 1),
    r s ∈ Icc 0 b ∧ 0 ≤ deriv t s ∧ deriv z s ≤ g.N (r s) * deriv t s

theorem independent_obstruction (hb : 0 < b) (g : Profile b) (c H : ℝ)
    (hc : 0 ≤ c) (law : Exact g c H) :
    (∀ r ∈ Icc 0 b, g.S r ≤ 0) ∧
    (0 < H → ∀ r ∈ Icc 0 b, g.S r = 0 ∧ (0 < c → g.A r = 0)) ∧
    MonotoneOn g.N (Icc 0 b) ∧
    (∀ r ∈ Icc 0 b, g.N r * g.B r ≤ g.N b ∧ g.N r ≤ 1) ∧
    (∀ r z t, Projected g r z t → 2 * b / g.N b ≤ t 1 - t 0) := by
  sorry

end IndependentTrace
