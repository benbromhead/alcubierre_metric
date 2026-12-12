import Mathlib

noncomputable section
namespace ShiftMetric

abbrev Ix := Fin 4
abbrev V := Ix → ℝ
abbrev M := Ix → V

def sg (i : Ix) : ℝ := if i = 0 then -1 else 1

def metric (b : ℝ) : M :=
  ![![b^2 - 1, -b, 0, 0], ![-b, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]]

def inverseMetric (b : ℝ) : M :=
  ![![-1, -b, 0, 0], ![-b, 1-b^2, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]]

/-- Rows are e₀ = ∂t + b ∂x and the three spatial coordinate fields. -/
def frame (b : ℝ) (i μ : Ix) : ℝ :=
  (if i = μ then 1 else 0) + (if i = 0 ∧ μ = 1 then b else 0)

/-- d μ = ∂μ b. Differentiate the frame along the coordinate first jet. -/
def frameD (b : ℝ) (d : V) (μ i ν : Ix) : ℝ :=
  deriv (fun s => frame (b+s*d μ) i ν) 0

/-- For dd ν μ = ∂ν ∂μ b, direction i μ is e_i(∂μ b). -/
def direction (b : ℝ) (dd : M) (i μ : Ix) : ℝ :=
  dd i μ + (if i = 0 then b * dd 1 μ else 0)

/-- [e_i,e_j] in the frame. Coordinate bracket equality is a conclusion. -/
def bracket (d : V) (i j k : Ix) : ℝ :=
  if k = 1 then (if j = 0 then d i else 0) - (if i = 0 then d j else 0) else 0

/-- Lowered Koszul connection, Γ(i,j,k) = g(∇_{e_i} e_j,e_k). -/
def conn (d : V) (i j k : Ix) : ℝ :=
  (sg k * bracket d i j k - sg i * bracket d j k i + sg j * bracket d k i j)/2

/-- R(A,B,C,D) = g(e_A, (∇_C∇_D - ∇_D∇_C - ∇_[C,D]) e_B).
First two terms use linearity of conn in d, proved by differentiation below. -/
def riem (b : ℝ) (d : V) (dd : M) (A B C D : Ix) : ℝ :=
  conn (direction b dd C) D B A - conn (direction b dd D) C B A +
  ∑ k : Ix, (sg k * (conn d D B k * conn d C k A - conn d C B k * conn d D k A) -
    bracket d C D k * conn d k B A)

def ric (b : ℝ) (d : V) (dd : M) (i j : Ix) : ℝ :=
  ∑ k : Ix, sg k * riem b d dd k i k j

def scalar (b : ℝ) (d : V) (dd : M) : ℝ :=
  ∑ i : Ix, sg i * ric b d dd i i

def riemSq (b : ℝ) (d : V) (dd : M) : ℝ :=
  ∑ i : Ix, ∑ j : Ix, ∑ k : Ix, ∑ l : Ix,
    sg i * sg j * sg k * sg l * riem b d dd i j k l ^ 2

def ricSq (b : ℝ) (d : V) (dd : M) : ℝ :=
  ∑ i : Ix, ∑ j : Ix, sg i * sg j * ric b d dd i j ^ 2

/-- Finite jet calculation for arbitrary shift, then axial specialization.
No curvature identity, bound on b or nonvanishing assumption on a jet is input.
The geometric interpretation of Koszul and of the invariant contractions,
and the physical trace law, are external. -/
theorem contractions :
    (∀ b : ℝ, (Matrix.of (metric b)).det = -1) ∧
    (∀ b : ℝ, Matrix.of (metric b) * Matrix.of (inverseMetric b) = 1) ∧
    (∀ (b : ℝ) (i j : Ix),
      (∑ μ : Ix, ∑ ν : Ix, frame b i μ * metric b μ ν * frame b j ν) =
        if i = j then sg i else 0) ∧
    (∀ (b : ℝ) (d : V) (i j ν : Ix),
      (∑ k : Ix, bracket d i j k * frame b k ν) =
        ∑ μ : Ix, (frame b i μ * frameD b d μ j ν - frame b j μ * frameD b d μ i ν)) ∧
    (∀ (b : ℝ) (d : V) (dd : M) (i j k l : Ix),
      HasDerivAt (fun s : ℝ => conn (fun μ => d μ + s * ∑ ν : Ix, frame b i ν * dd ν μ) j k l)
        (conn (direction b dd i) j k l) 0) ∧
    (∀ (b : ℝ) (d : V) (dd : M), scalar b d dd =
      2 * (dd 0 1 + b * dd 1 1 + d 1 ^ 2) + (d 2 ^ 2 + d 3 ^ 2)/2) ∧
    ∀ b bt bx btt btx bxt bxx δ : ℝ,
      let d : V := ![bt,bx,0,0]
      let dd : M := ![![btt,btx,0,0],![bxt,bxx,0,0],![0,0,δ,0],![0,0,0,δ]]
      let R := scalar b d dd
      let I := riemSq b d dd
      let J := ricSq b d dd
      riem b d dd 0 1 0 1 = -R/2 ∧ riem b d dd 0 2 1 2 = δ/2 ∧ ric b d dd 0 1 = δ ∧
      I = R^2 - 4*δ^2 ∧ J = R^2/2 - 2*δ^2 ∧
      I - 2*J + R^2/3 = R^2/3 ∧ I - 4*J + R^2 = 4*δ^2 := by
  sorry

end ShiftMetric
end
