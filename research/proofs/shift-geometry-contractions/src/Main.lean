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

theorem volume (b : ℝ) : (Matrix.of (metric b)).det = -1 := by
  rw [Matrix.det_succ_row_zero, Fin.sum_univ_four]
  norm_num [Matrix.det_fin_three, Matrix.submatrix_apply, metric, Fin.succAbove]
  ring

theorem invert (b : ℝ) : Matrix.of (metric b) * Matrix.of (inverseMetric b) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_four, metric, inverseMetric] <;> ring

theorem ortho (b : ℝ) (i j : Ix) :
    (∑ μ : Ix, ∑ ν : Ix, frame b i μ * metric b μ ν * frame b j ν) =
      if i = j then sg i else 0 := by
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, frame, metric, sg]; ring

private theorem frameD_eq (b : ℝ) (d : V) (μ i ν : Ix) :
    frameD b d μ i ν = if i = 0 ∧ ν = 1 then d μ else 0 := by
  by_cases h : i = 0 ∧ ν = 1 <;> simp [frameD, frame, h]

theorem comm (b : ℝ) (d : V) (i j ν : Ix) :
    (∑ k : Ix, bracket d i j k * frame b k ν) =
      ∑ μ : Ix, (frame b i μ * frameD b d μ j ν - frame b j μ * frameD b d μ i ν) := by
  fin_cases i <;> fin_cases j <;> fin_cases ν <;>
    simp [frameD_eq, frame, bracket]

private theorem addBracket (d x : V) (s : ℝ) (i j k : Ix) :
    bracket (fun μ => d μ + s * x μ) i j k = bracket d i j k + s * bracket x i j k := by
  unfold bracket
  split_ifs <;> ring

theorem connJet (b : ℝ) (d : V) (dd : M) (i j k l : Ix) :
    HasDerivAt (fun s : ℝ => conn (fun μ => d μ + s * ∑ ν : Ix, frame b i ν * dd ν μ) j k l)
      (conn (direction b dd i) j k l) 0 := by
  have dir (μ : Ix) : (∑ ν : Ix, frame b i ν * dd ν μ) = direction b dd i μ := by
    fin_cases i <;> simp [Fin.sum_univ_four, frame, direction]
  have lin (s : ℝ) : conn (fun μ => d μ + s * direction b dd i μ) j k l =
      conn d j k l + s * conn (direction b dd i) j k l := by
    simp only [conn, addBracket]; ring
  simp only [dir, lin]
  simpa using (((hasDerivAt_id' (0:ℝ)).mul_const (conn (direction b dd i) j k l)).const_add
    (conn d j k l))

set_option maxHeartbeats 800000 in
theorem scalarCalc (b : ℝ) (d : V) (dd : M) : scalar b d dd =
    2 * (dd 0 1 + b * dd 1 1 + d 1 ^ 2) + (d 2 ^ 2 + d 3 ^ 2)/2 := by
  simp [scalar, ric, riem, conn, bracket, direction, sg, Fin.sum_univ_four]
  ring

theorem axialSign (b bt bx btt btx bxt bxx δ : ℝ) :
    let d : V := ![bt,bx,0,0]
    let dd : M := ![![btt,btx,0,0],![bxt,bxx,0,0],![0,0,δ,0],![0,0,0,δ]]
    riem b d dd 0 1 0 1 = -scalar b d dd/2 ∧
    riem b d dd 0 2 1 2 = δ/2 ∧ ric b d dd 0 1 = δ := by
  simp [scalarCalc, ric, riem, conn, bracket, direction, sg, Fin.sum_univ_four]
  repeat' first | constructor | ring

set_option maxHeartbeats 2000000 in
set_option maxRecDepth 4000 in
theorem axialContractions (b bt bx btt btx bxt bxx δ : ℝ) :
    let d : V := ![bt,bx,0,0]
    let dd : M := ![![btt,btx,0,0],![bxt,bxx,0,0],![0,0,δ,0],![0,0,0,δ]]
    let R := scalar b d dd
    let I := riemSq b d dd
    let J := ricSq b d dd
    I = R^2 - 4*δ^2 ∧ J = R^2/2 - 2*δ^2 ∧
    I - 2*J + R^2/3 = R^2/3 ∧ I - 4*J + R^2 = 4*δ^2 := by
  simp [scalarCalc, riemSq, ricSq, ric, riem, conn, bracket, direction, sg, Fin.sum_univ_four]
  repeat' first | constructor | ring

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
  refine ⟨volume, invert, ortho, comm, connJet, scalarCalc, ?_⟩
  intro b bt bx btt btx bxt bxx δ
  have a := axialSign b bt bx btt btx bxt bxx δ
  exact ⟨a.1,a.2.1,a.2.2,axialContractions b bt bx btt btx bxt bxx δ⟩

end ShiftMetric
end
