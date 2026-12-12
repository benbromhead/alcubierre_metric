import Mathlib

namespace DiagonalJet
open MvPolynomial
noncomputable section

abbrev Axis := Fin 3
abbrev Coord := Fin 4
abbrev Vec := Axis → ℝ
abbrev Form := Axis → Axis → ℝ
abbrev Poly := MvPolynomial Coord ℝ

def normSq (v : Vec) : ℝ := ∑ i, v i ^ 2
def dot (x y : Vec) : ℝ := ∑ i, x i * y i
def quad (B : Form) (v : Vec) : ℝ := ∑ i, ∑ j, B i j * v i * v j
def tr (B : Form) : ℝ := ∑ i, B i i
def point (x : Vec) : Coord → ℝ := ![x 0, x 1, x 2, 0]

/- Coordinates x,y,z,t. Jets are derivatives in λ where mass M = d k * λ.
   H is the optical metric variation with time rows zero, j the variation
   of the inverse lapse, and b the full Lorentzian metric variation. -/
def d (k : ℝ) : ℝ := (32 + k) / 3
def rho : Poly := X 0 ^ 2 + X 1 ^ 2
def rSq : Poly := rho + X 2 ^ 2
def w (k : ℝ) : Poly := C (14 + k / 4) - 2 * rho + 2 * X 2 ^ 2
def Q (k : ℝ) (i j : Coord) : Poly :=
  if i ≠ j ∨ i = 3 then 0 else if i = 2 then C (-8 + k) + 24 * X 2 ^ 2 else 32

def H (k : ℝ) (i j : Coord) : Poly :=
  if i = 3 ∨ j = 3 then 0 else
    C (2 * d k) * ((if i = j then rSq else 0) + X i * X j) + (1 - rSq) * Q k i j

def j (k : ℝ) : Poly := C (d k) * rSq + (1 - rSq) * w k
def sign (i : Coord) : ℝ := if i = 3 then -1 else 1
def b (k : ℝ) (i l : Coord) : Poly :=
  H k i l - if i = l then C (2 * sign i) * j k else 0

def dd (x : Vec) (i l : Coord) (P : Poly) : ℝ :=
  eval (point x) (pderiv i (pderiv l P))

def ric (k : ℝ) (x : Vec) (i l : Coord) : ℝ :=
  (∑ a, sign a * (dd x a l (b k i a) + dd x a i (b k l a) -
    dd x a a (b k i l) - dd x i l (b k a a))) / 2

def einstein (k : ℝ) (x : Vec) (i l : Coord) : ℝ :=
  ric k x i l - if i = l then sign i * (∑ a, sign a * ric k x a a) / 2 else 0

def energy (k : ℝ) (x : Vec) : ℝ := einstein k x 3 3
def pressure (k : ℝ) (x : Vec) : Form := fun i l => einstein k x i.castSucc l.castSucc

/- At the unit sphere the angular null coefficient is the jump J,
   radial null and surface energy coefficients are both S. -/
def boundaryQ (k : ℝ) (x : Vec) : Form := fun i l =>
  eval (point x) (Q k i.castSucc l.castSucc)
def shellEnergy (k : ℝ) (x : Vec) : ℝ :=
  4 * eval (point x) (w k) - (tr (boundaryQ k x) - quad (boundaryQ k x) x)
def shellAngular (k : ℝ) (x v : Vec) : ℝ :=
  3 * d k * normSq v - quad (boundaryQ k x) v

def axisSpeed (k z : ℝ) : ℝ := eval ![0, 0, z, 0] (H k 2 2) / 2
def gain (k : ℝ) : ℝ := 4 / 3 - (∫ z in (-1 : ℝ)..1, axisSpeed k z) / d k

/- First-order coefficients only; not a smooth spacetime existence theorem. -/
theorem diagonal_jet :
    (∀ k : ℝ, 0 < k → k ≤ 1 →
      0 < d k ∧
      (∀ x : Vec, k ≤ energy k x ∧
        (∀ i : Axis, einstein k x 3 i.castSucc = 0) ∧
        ∀ v : Vec, k * normSq v ≤ energy k x * normSq v + quad (pressure k x) v) ∧
      (∀ x : Vec, normSq x = 1 → k / 2 ≤ shellEnergy k x ∧
        ∀ v : Vec, k * normSq v ≤ shellAngular k x v) ∧
      energy k 0 < pressure k 0 0 0 ∧
      (∃ x v : Vec, normSq x = 1 ∧ normSq v = 1 ∧ dot x v = 0 ∧
        2 * shellEnergy k x < shellAngular k x v) ∧
      gain k = 2 * (16 - 5*k) / (5 * (32+k)) ∧
      2 / 15 ≤ gain k ∧ gain k < 1 / 5) ∧
    (∀ a : ℝ, a < 1 / 5 → ∃ k : ℝ, 0 < k ∧ k ≤ 1 ∧ a < gain k) := by
  sorry

end
end DiagonalJet
