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

private lemma numeralDerivative (n : ℕ) [n.AtLeastTwo] (i : Idx) :
    pderiv i (OfNat.ofNat n : P) = 0 := by
  simpa using (pderiv i : Derivation ℝ P P).map_natCast (OfNat.ofNat n)

set_option maxHeartbeats 12000000 in
private lemma coefficients (x : Point) :
    nullJet x 0 0 = 327 + 75 * x 0 ^ 2 + 59 * x 1 ^ 2 - 149 * x 2 ^ 2 ∧
    nullJet x 1 1 = 327 + 59 * x 0 ^ 2 + 75 * x 1 ^ 2 - 149 * x 2 ^ 2 ∧
    nullJet x 2 2 = 2 + 2 * (x 0 ^ 2 + x 1 ^ 2) + 10 * x 2 ^ 2 ∧
    nullJet x 0 1 = 16 * x 0 * x 1 ∧ nullJet x 1 0 = 16 * x 0 * x 1 ∧
    nullJet x 0 2 = -82 * x 0 * x 2 ∧ nullJet x 2 0 = -82 * x 0 * x 2 ∧
    nullJet x 1 2 = -82 * x 1 * x 2 ∧ nullJet x 2 1 = -82 * x 1 * x 2 ∧
    (∑ k, second x k k inverseLapseJet) =
      -164 - 26 * (x 0 ^ 2 + x 1 ^ 2) + 72 * x 2 ^ 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals
    norm_num [nullJet, second, metricJet, correction, inverseLapseJet, bubble, weight,
      delta, rad, cyl, Fin.sum_univ_three, pderiv_mul, pderiv_pow, pderiv_X, Pi.single_apply,
      numeralDerivative 2, numeralDerivative 5, numeralDerivative 13, numeralDerivative 66,
      numeralDerivative 117, numeralDerivative 144, numeralDerivative 234,
      numeralDerivative 311, numeralDerivative 377, numeralDerivative 395]
  all_goals ring

set_option maxHeartbeats 3000000 in
private lemma interior (x : Point) (hx : sq x ≤ 1) :
    92 ≤ density x ∧ ∀ v : Point, sq v / 2 ≤ contract (nullJet x) v ∧
      contract (nullJet x) v ≤ 2 * density x * sq v - sq v / 2 := by
  obtain ⟨h00,h11,h22,h01,h10,h02,h20,h12,h21,hlap⟩ := coefficients x
  have hE : density x = 164 + 42 * (x 0 ^ 2 + x 1 ^ 2) - 72 * x 2 ^ 2 := by
    unfold density trace3
    rw [hlap, Fin.sum_univ_three, h00, h11, h22]
    ring
  have hr := add_nonneg (sq_nonneg (x 0)) (sq_nonneg (x 1))
  simp only [sq, Fin.sum_univ_three] at hx
  refine ⟨by rw [hE]; linarith, ?_⟩
  intro v
  let r := x 0 ^ 2 + x 1 ^ 2
  let u := 1 - (r + x 2 ^ 2)
  let W := v 0 ^ 2 + v 1 ^ 2
  let d := x 0 * v 0 + x 1 * v 1
  have hu : 0 ≤ u := sub_nonneg.mpr hx
  have hW : 0 ≤ W := add_nonneg (sq_nonneg _) (sq_nonneg _)
  have hd : 0 ≤ r * W - d ^ 2 := by
    unfold r W d
    linear_combination sq_nonneg (x 0 * v 1 - x 1 * v 0)
  have hA : 0 ≤ 384*r*W + 11*x 2^2*v 2^2 - 128*d*x 2*v 2 := by
    linear_combination (1/384) * sq_nonneg (384*d - 64*x 2*v 2) +
      384 * hd + (1/3) * sq_nonneg (x 2 * v 2)
  have hA' : 0 ≤ 177*x 2^2*W + 3*r*v 2^2 - 36*d*x 2*v 2 := by
    unfold r W d
    linear_combination (1/177) * sq_nonneg (177*x 2*v 0 - 18*x 0*v 2) +
      (1/177) * sq_nonneg (177*x 2*v 1 - 18*x 1*v 2) +
      (69/59) * sq_nonneg (x 0*v 2) + (69/59) * sq_nonneg (x 1*v 2)
  have hB : 0 ≤ 9*r*W + 170*x 2^2*v 2^2 + 76*d*x 2*v 2 := by
    linear_combination (1/9) * sq_nonneg (9*d + 38*x 2*v 2) +
      9 * hd + (86/9) * sq_nonneg (x 2 * v 2)
  have hB' : 0 ≤ 5*x 2^2*W + 400*r*v 2^2 + 88*d*x 2*v 2 := by
    unfold r W d
    linear_combination (1/5) * sq_nonneg (5*x 2*v 0 + 44*x 0*v 2) +
      (1/5) * sq_nonneg (5*x 2*v 1 + 44*x 1*v 2) +
      (64/5) * sq_nonneg (x 0*v 2) + (64/5) * sq_nonneg (x 1*v 2)
  have huW := mul_nonneg hu hW
  have hrW := mul_nonneg hr hW
  have htW := mul_nonneg (sq_nonneg (x 2)) hW
  have huc := mul_nonneg hu (sq_nonneg (v 2))
  have hrc := mul_nonneg hr (sq_nonneg (v 2))
  have htc := mul_nonneg (sq_nonneg (x 2)) (sq_nonneg (v 2))
  have hd2 := sq_nonneg d
  simp only [contract, sq, Fin.sum_univ_three, h00,h11,h22,h01,h10,h02,h20,h12,h21,hE]
  simp only [u, r, W, d] at hd hd2 hA hA' hB hB' huW hrW htW huc hrc htc
  constructor
  · linear_combination hA + hA' + 16*hd2 + (653/2)*huW + (3/2)*hrW + (1/2)*htW +
      (3/2)*huc + (1/2)*hrc + (1/2)*htc
  · linear_combination hB + hB' + 16*hd + (1/2)*huW + (1/2)*hrW + (1/2)*htW +
      (651/2)*huc + (15/2)*hrc + (3/2)*htc

set_option maxHeartbeats 2000000 in
private lemma seam (x : Point) (hx : sq x = 1) :
    1 / 2 ≤ surfaceDensity x ∧ ∀ v : Point, pair x v = 0 →
    sq v / 2 ≤ surfaceNull x v ∧ surfaceNull x v ≤ 2 * surfaceDensity x * sq v - sq v / 2 := by
  let b := x 0^2 + x 1^2
  let a := 311 + 13 * b - 66 * x 2^2
  let d := -377 - b + 395 * x 2^2
  have hq (v : Point) : contract (restriction x) v = a * sq v + d * v 2^2 := by
    unfold a b d
    norm_num [contract, restriction, bubble, delta, cyl, sq, Fin.sum_univ_three]
    ring
  have ht : trace3 (restriction x) = 3 * a + d := by
    simp only [a,b,d]
    norm_num [trace3, restriction, bubble, delta, cyl, Fin.sum_univ_three]
    ring
  have hz : x 2^2 = 1 - b := by
    simp only [sq, Fin.sum_univ_three] at hx
    unfold b
    linarith
  have ha : a = 245 + 79*b := by unfold a; rw [hz]; ring
  have hd : d = 18 - 396*b := by unfold d; rw [hz]; ring
  have hs : surfaceDensity x = 66 - 148*b + 396*b^2 := by
    unfold surfaceDensity
    rw [hq, hx, ht, ha, hd, hz]
    norm_num [weight, cyl]
    rw [hz]
    unfold b
    ring
  have hb : b ≤ 1 := by linarith [sq_nonneg (x 2)]
  rw [hs]
  refine ⟨by linarith only [sq_nonneg (792*b-148)], ?_⟩
  intro v hv
  have hn : 0 ≤ sq v := Finset.sum_nonneg (fun _ _ => sq_nonneg _)
  have hc : v 2^2 ≤ b * sq v := by
    simp only [pair, sq, Fin.sum_univ_three] at hv hx ⊢
    unfold b
    linear_combination sq_nonneg (x 0*v 1 - x 1*v 0) -
      (x 0*v 0 + x 1*v 1 - x 2*v 2) * hv - (v 2^2) * hx
  unfold surfaceNull
  rw [hq, ha, hd]
  have hp : (1:ℝ)/2 ≤ 106 - 79*b := by linarith
  have hm : (1:ℝ)/2 ≤ 106 - 97*b + 396*b^2 := by
    linarith only [sq_nonneg (792*b-97)]
  have hP : (1:ℝ)/2 ≤ 26 - 217*b + 792*b^2 := by
    linarith only [sq_nonneg (1584*b-217)]
  have hM : (1:ℝ)/2 ≤ 26 - 199*b + 396*b^2 := by
    linarith only [sq_nonneg (792*b-199)]
  rcases le_total 0 (18 - 396*b) with h|h
  · constructor
    · linarith only [mul_le_mul_of_nonneg_right hm hn, mul_le_mul_of_nonneg_left hc h]
    · linarith only [mul_le_mul_of_nonneg_right hP hn, mul_nonneg h (sq_nonneg (v 2))]
  · constructor
    · linarith only [mul_le_mul_of_nonneg_right hp hn, mul_nonpos_of_nonpos_of_nonneg h (sq_nonneg (v 2))]
    · linarith only [mul_le_mul_of_nonneg_right hM hn, mul_le_mul_of_nonpos_left hc h]

private lemma exactAxis (z : ℝ) : axisCorrection z = -66 + 395 * z ^ 2 - 329 * z ^ 4 := by
  norm_num [axisCorrection, correction, bubble, delta, rad, cyl]
  ring

private lemma moment : (∫ z in (-1 : ℝ)..1, axisCorrection z / 2) = -2 / 15 := by
  have eq : (fun z => axisCorrection z / 2) =
      fun z : ℝ => (-66 + 395 * z ^ 2 - 329 * z ^ 4) / 2 := by
    funext z; rw [exactAxis]
  rw [eq, intervalIntegral.integral_div, intervalIntegral.integral_sub,
    intervalIntegral.integral_add]
  · norm_num [intervalIntegral.integral_const_mul, integral_pow]
  all_goals exact Continuous.intervalIntegrable (by fun_prop) _ _

private lemma weighted : (∫ z in (-1 : ℝ)..1, z ^ 2 * axisCorrection z) = 20 := by
  have eq : (fun z : ℝ => z ^ 2 * axisCorrection z) =
      fun z : ℝ => -66 * z ^ 2 + 395 * z ^ 4 - 329 * z ^ 6 := by
    funext z; rw [exactAxis]; ring
  rw [eq, intervalIntegral.integral_sub, intervalIntegral.integral_add]
  · norm_num [intervalIntegral.integral_const_mul, integral_pow]
  all_goals exact Continuous.intervalIntegrable (by fun_prop) _ _

set_option maxHeartbeats 1200000 in
private lemma optical (m : ℝ) (hm : 0 < m) (hu : m < 1/2) :
    (∀ z ∈ Set.Icc (-1 : ℝ) 1, 0 < axisSquare m z) ∧
    (∫ z in (-1 : ℝ)..1, Real.sqrt (axisSquare m z)) +
      m / 117 * (2 / 15 + 20 * m) ≤ ∫ z in (-1 : ℝ)..1, baseSpeed m z := by
  have hz (z : ℝ) (h : z ∈ Set.Icc (-1 : ℝ) 1) : z^2 ≤ 1 := by
    nlinarith [h.1, h.2]
  have hf (z : ℝ) (h : z ∈ Set.Icc (-1 : ℝ) 1) : 0 < 1 - 2*m*z^2 := by
    nlinarith [hz z h]
  have hb (z : ℝ) (h : z ∈ Set.Icc (-1 : ℝ) 1) : 1 ≤ baseSpeed m z := by
    rw [baseSpeed, le_div_iff₀ (hf z h)]
    nlinarith [mul_nonneg hm.le (sq_nonneg z)]
  have hA (z : ℝ) (h : z ∈ Set.Icc (-1 : ℝ) 1) : 0 < axisSquare m z := by
    have hp : -66 ≤ axisCorrection z := by
      rw [exactAxis]
      nlinarith [sq_nonneg z, mul_nonneg (sq_nonneg z) (sub_nonneg.mpr (hz z h))]
    unfold axisSquare
    nlinarith [hb z h, mul_le_mul_of_nonneg_left hp hm.le]
  refine ⟨hA, ?_⟩
  have hp : Continuous axisCorrection := by
    have eq : axisCorrection = fun z => -66 + 395*z^2 - 329*z^4 := funext exactAxis
    rw [eq]
    fun_prop
  have hc : ContinuousOn (baseSpeed m) (Set.Icc (-1 : ℝ) 1) := by
    exact continuousOn_const.div (show ContinuousOn (fun z : ℝ => 1 - 2*m*z^2)
      (Set.Icc (-1 : ℝ) 1) by fun_prop) (fun z h => (hf z h).ne')
  have ha : ContinuousOn (axisSquare m) (Set.Icc (-1 : ℝ) 1) := by
    unfold axisSquare
    fun_prop
  have hle : (-1:ℝ) ≤ 1 := by norm_num
  have iB := ContinuousOn.intervalIntegrable_of_Icc (μ := MeasureTheory.volume) hle hc
  have iA := ContinuousOn.intervalIntegrable_of_Icc (μ := MeasureTheory.volume) hle ha.sqrt
  have iP : IntervalIntegrable (fun z => axisCorrection z / 2) MeasureTheory.volume (-1 : ℝ) 1 :=
    Continuous.intervalIntegrable (by fun_prop) _ _
  have iW : IntervalIntegrable (fun z => z^2 * axisCorrection z) MeasureTheory.volume (-1 : ℝ) 1 :=
    Continuous.intervalIntegrable (by fun_prop) _ _
  have i := iP.sub (iW.const_mul m)
  have cmp := intervalIntegral.integral_mono_on hle iA (iB.add (i.const_mul (m/117))) (by
    intro z h
    have b := hb z h
    have id : baseSpeed m z * (1 - 2*m*z^2) = 1 := div_mul_cancel₀ _ (hf z h).ne'
    apply (mul_le_mul_iff_right₀ (show 0 < 2 * baseSpeed m z by linarith)).mp
    calc
      _ ≤ 2 * (baseSpeed m z)^2 + m/117 * axisCorrection z := by
        have e := Real.sq_sqrt (hA z h).le
        unfold axisSquare at e
        unfold axisSquare
        nlinarith only [e, sq_nonneg (Real.sqrt ((baseSpeed m z)^2 + m/117 * axisCorrection z) - baseSpeed m z)]
      _ = _ := by linear_combination -(m/117 * axisCorrection z) * id)
  rw [intervalIntegral.integral_add iB (i.const_mul (m/117)), intervalIntegral.integral_const_mul,
    intervalIntegral.integral_sub iP (iW.const_mul m), intervalIntegral.integral_const_mul,
    moment, weighted] at cmp
  linarith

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
  exact ⟨interior, seam, moment, optical⟩

end
end DominantBallJet
