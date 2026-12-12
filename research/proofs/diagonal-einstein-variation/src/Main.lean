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

lemma dnum (n : ℕ) [n.AtLeastTwo] (i : Coord) : pderiv i (OfNat.ofNat n : Poly) = 0 := by
  simpa using (pderiv i : Derivation ℝ Poly Poly).map_natCast (OfNat.ofNat n)

lemma sum4 (f : Coord → ℝ) : ∑ i, f i = f 0 + (f 1 + (f 2 + f 3)) := by
  simp [Fin.sum_univ_succ]

set_option maxHeartbeats 2400000

lemma ricTT (k : ℝ) (x : Vec) : ric k x 3 3 =
    24 - k/2 - 32*((x 0)^2 + (x 1)^2) + 24*(x 2)^2 := by
  norm_num [ric, sum4, dd, b, H, Q, j, w, d, sign, rho, rSq, point,
    pderiv_mul, pderiv_pow, pderiv_X, Pi.single_apply, dnum 2, dnum 24, dnum 32]
  ring

lemma ricXX (k : ℝ) (x : Vec) : ric k x 0 0 = k/2 + 80*(x 0)^2 + 48*(x 1)^2 := by
  norm_num [ric, sum4, dd, b, H, Q, j, w, d, sign, rho, rSq, point,
    pderiv_mul, pderiv_pow, pderiv_X, Pi.single_apply, dnum 2, dnum 24, dnum 32]
  ring

lemma ricYY (k : ℝ) (x : Vec) : ric k x 1 1 = k/2 + 48*(x 0)^2 + 80*(x 1)^2 := by
  norm_num [ric, sum4, dd, b, H, Q, j, w, d, sign, rho, rSq, point,
    pderiv_mul, pderiv_pow, pderiv_X, Pi.single_apply, dnum 2, dnum 24, dnum 32]
  ring

lemma ricZZ (k : ℝ) (x : Vec) : ric k x 2 2 =
    -24 + 3*k/2 + 32*((x 0)^2 + (x 1)^2) - 24*(x 2)^2 := by
  norm_num [ric, sum4, dd, b, H, Q, j, w, d, sign, rho, rSq, point,
    pderiv_mul, pderiv_pow, pderiv_X, Pi.single_apply, dnum 2, dnum 24, dnum 32]
  ring

lemma noFlux (k : ℝ) (x : Vec) (i : Axis) : einstein k x 3 i.castSucc = 0 := by
  fin_cases i <;> norm_num [einstein, ric, sum4, dd, b, H, Q, j, w, d, sign, rho, rSq,
    point, pderiv_mul, pderiv_pow, pderiv_X, Pi.single_apply, dnum 2, dnum 24, dnum 32]

set_option maxHeartbeats 7200000 in
lemma mixed (k : ℝ) (x : Vec) :
    ric k x 0 1 = 32*x 0*x 1 ∧ ric k x 1 0 = 32*x 0*x 1 ∧
    ric k x 0 2 = 0 ∧ ric k x 2 0 = 0 ∧ ric k x 1 2 = 0 ∧ ric k x 2 1 = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals
    norm_num [ric, sum4, dd, b, H, Q, j, w, d, sign, rho, rSq, point,
      pderiv_mul, pderiv_pow, pderiv_X, Pi.single_apply, dnum 2, dnum 24, dnum 32]
  all_goals ring

lemma energyEq (k : ℝ) (x : Vec) : energy k x = k + 64*((x 0)^2 + (x 1)^2) := by
  norm_num [energy, einstein, sum4, sign, ricXX, ricYY, ricZZ, ricTT]
  ring

lemma interior (k : ℝ) (hk : k ≤ 1) (x v : Vec) :
    k * normSq v ≤ energy k x * normSq v + quad (pressure k x) v := by
  have hq : energy k x * normSq v + quad (pressure k x) v - k * normSq v =
      (24-k+16*((x 0)^2+(x 1)^2)+24*(x 2)^2)*((v 0)^2+(v 1)^2) +
        32*(x 0*v 0+x 1*v 1)^2 := by
    obtain ⟨h01,h10,h02,h20,h12,h21⟩ := mixed k x
    norm_num [energyEq, normSq, quad, Fin.sum_univ_three, pressure, einstein, sum4,
      sign, ricXX, ricYY, ricZZ, ricTT, h01, h10, h02, h20, h12, h21]
    ring
  apply sub_nonneg.mp
  rw [hq]
  have h : 0 ≤ 24 - k := by linarith
  positivity

lemma shell (k : ℝ) (hp : 0 < k) (hk : k ≤ 1) (x : Vec) (hx : normSq x = 1) :
    k / 2 ≤ shellEnergy k x ∧ ∀ v : Vec, k * normSq v ≤ shellAngular k x v := by
  let r := (x 0)^2+(x 1)^2
  have hr : 0 ≤ r := by unfold r; positivity
  have hz : (x 2)^2 = 1-r := by
    simp [normSq, Fin.sum_univ_three] at hx
    unfold r
    linarith
  constructor
  · have h : shellEnergy k x = 24*r^2+k*(1-r) := by
      norm_num [shellEnergy, boundaryQ, tr, quad, Fin.sum_univ_three, point, w, Q, rho]
      rw [hz]
      unfold r at hz ⊢
      linear_combination (16+k-24*((x 0)^2+(x 1)^2)) * hz
    rw [h]
    by_cases hr' : r ≤ 1/2
    · nlinarith [mul_nonneg hp.le (sub_nonneg.mpr hr')]
    · nlinarith [mul_nonneg hp.le (sq_nonneg (x 2))]
  · intro v
    have h : shellAngular k x v - k * normSq v = (40-k-24*(x 2)^2)*(v 2)^2 := by
      norm_num [shellAngular, boundaryQ, quad, normSq, Fin.sum_univ_three, point, Q, d]
      ring
    apply sub_nonneg.mp
    rw [h]
    exact mul_nonneg (by linarith) (sq_nonneg _)

lemma shellDEC (k : ℝ) (hk : k ≤ 1) : ∃ x v : Vec,
    normSq x = 1 ∧ normSq v = 1 ∧ dot x v = 0 ∧
      2 * shellEnergy k x < shellAngular k x v := by
  refine ⟨![0,3/5,4/5], ![0,4/5,-3/5], ?_⟩
  norm_num [shellEnergy, shellAngular, normSq, dot, tr, quad, Fin.sum_univ_three,
    boundaryQ, d, w, Q, point, rho]
  linarith

lemma intSpeed (k : ℝ) : (∫ z in (-1 : ℝ)..1, axisSpeed k z) =
    4 * d k / 3 + 2 * (-8+k) / 3 + 16 / 5 := by
  have e : axisSpeed k = fun z : ℝ => (-8+k)/2 +
      (2 * d k + 16 - k/2) * z^2 - 12 * z^4 := by
    funext z
    norm_num [axisSpeed, H, Q, rSq, rho]
    ring
  rw [e, intervalIntegral.integral_sub, intervalIntegral.integral_add]
  · norm_num [intervalIntegral.integral_const_mul, integral_pow]
    ring
  all_goals exact Continuous.intervalIntegrable (by fun_prop) _ _

lemma gainEq (k : ℝ) (hp : 0 < k) : gain k = 2 * (16 - 5*k) / (5 * (32+k)) := by
  unfold gain
  rw [intSpeed]
  unfold d
  have h : 0 < 32 + k := by positivity
  field_simp
  ring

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
  constructor
  · intro k hp hk
    have h : 0 < 5 * (32+k) := by positivity
    refine ⟨by unfold d; positivity, ?_, shell k hp hk, ?_, shellDEC k hk, gainEq k hp, ?_, ?_⟩
    · intro x
      refine ⟨?_, noFlux k x, interior k hk x⟩
      rw [energyEq]
      exact le_add_of_nonneg_right (by positivity)
    · norm_num [energyEq, pressure, einstein, sum4, sign, ricXX, ricYY, ricZZ, ricTT]
      linarith
    · rw [gainEq k hp, le_div_iff₀ h]
      linarith
    · rw [gainEq k hp, div_lt_iff₀ h]
      linarith
  · intro a ha
    let k := min 1 (1/5-a)
    have hp : 0 < k := lt_min zero_lt_one (sub_pos.mpr ha)
    have ha' : a ≤ 1/5-k := by
      have h : k ≤ 1/5-a := min_le_right _ _
      linarith
    refine ⟨k, hp, min_le_left _ _, ha'.trans_lt ?_⟩
    rw [gainEq k hp, lt_div_iff₀ (by positivity)]
    nlinarith [sq_nonneg k]

end
end DiagonalJet
