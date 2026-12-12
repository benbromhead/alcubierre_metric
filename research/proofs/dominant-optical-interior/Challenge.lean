import Mathlib

namespace DominantBallJet
open MvPolynomial
noncomputable section

abbrev Idx := Fin 3
abbrev Point := Idx → ℝ
abbrev Tensor := Idx → Idx → ℝ
abbrev P := MvPolynomial Idx ℝ

def sq (v : Point) : ℝ := ∑ i, v i ^ 2
def pair (x v : Point) : ℝ := ∑ i, x i * v i
def contract (A : Tensor) (v : Point) : ℝ := ∑ i, ∑ j, A i j * v i * v j
def trace3 (A : Tensor) : ℝ := ∑ i, A i i

def cyl : P := X 0 ^ 2 + X 1 ^ 2
def rad : P := cyl + X 2 ^ 2
def weight : P := 144 + 2 * cyl - 5 * X 2 ^ 2
def delta (i j : Idx) : P := if i = j then 1 else 0

def bubble (i j : Idx) : P :=
  (311 + 13 * cyl - 66 * X 2 ^ 2) * delta i j +
  (-377 - cyl + 395 * X 2 ^ 2) * delta i 2 * delta j 2

def correction (i j : Idx) : P := (1 - rad) * bubble i j

/- Full first derivatives at ε=0 of the optical metric h and the
   inverse lapse q in g=q⁻²(-dt²+h), with M=117ε. -/
def metricJet (i j : Idx) : P :=
  234 * (rad * delta i j + X i * X j) + correction i j

def inverseLapseJet : P := 117 * rad + (1 - rad) * weight

def second (x : Point) (i j : Idx) (f : P) : ℝ :=
  eval x (pderiv i (pderiv j f))

/- Coordinate linearization of Ric(h)+2 Hess_h(q)/q and of static energy
   q² Scal(h)/2 + 2q Δ_h q - 3 |dq|². Spatial flux vanishes by staticity. -/
def nullJet (x : Point) : Tensor := fun i j =>
  (∑ k, (second x k j (metricJet i k) + second x k i (metricJet j k) -
    second x k k (metricJet i j) - second x i j (metricJet k k))) / 2 +
    2 * second x i j inverseLapseJet

def density (x : Point) : ℝ :=
  trace3 (nullJet x) / 2 + ∑ k, second x k k inverseLapseJet

/- At the unit sphere, x is the outward normal. The unperturbed angular
   jump is 3M times the unit sphere metric; its radial surplus is zero. -/
def restriction (x : Point) : Tensor := fun i j => eval x (bubble i j)

def surfaceDensity (x : Point) : ℝ :=
  4 * eval x weight - (trace3 (restriction x) - contract (restriction x) x)

def surfaceNull (x v : Point) : ℝ :=
  351 * sq v - contract (restriction x) v

def axisCorrection (z : ℝ) : ℝ := eval ![0, 0, z] (correction 2 2)
def baseSpeed (m z : ℝ) : ℝ := 1 / (1 - 2 * m * z ^ 2)
def axisSquare (m z : ℝ) : ℝ := (baseSpeed m z) ^ 2 + m / 117 * axisCorrection z

/- Full directional and interface signs at first order, plus a finite-mass
   optical inequality on the axis. Not a nonlinear curvature/gluing claim. -/
theorem dominant_ball_axis_gain :
    (∀ x : Point, sq x ≤ 1 → 92 ≤ density x ∧
      ∀ v : Point, sq v / 2 ≤ contract (nullJet x) v ∧
        contract (nullJet x) v ≤ 2 * density x * sq v - sq v / 2) ∧
    (∀ x : Point, sq x = 1 → 1 / 2 ≤ surfaceDensity x ∧
      ∀ v : Point, pair x v = 0 → sq v / 2 ≤ surfaceNull x v ∧
        surfaceNull x v ≤ 2 * surfaceDensity x * sq v - sq v / 2) ∧
    (∫ z in (-1 : ℝ)..1, axisCorrection z / 2) = -2 / 15 ∧
    (∀ m : ℝ, 0 < m → m < 1 / 2 →
      (∀ z ∈ Set.Icc (-1 : ℝ) 1, 0 < axisSquare m z) ∧
      (∫ z in (-1 : ℝ)..1, Real.sqrt (axisSquare m z)) +
        m / 117 * (2 / 15 + 20 * m) ≤ ∫ z in (-1 : ℝ)..1, baseSpeed m z) := by
  sorry

end
end DominantBallJet
