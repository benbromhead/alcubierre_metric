import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

open MeasureTheory Set
open scoped ContDiff
noncomputable section
namespace ShellBudget

/-- x = r/R, m = M/R. Curvature and stresses are in R⁻² and (κ R²)⁻¹ units.
The coefficients c,a,h below are their physical values divided by R². -/
def lo : ℝ := 7 / 8
def hi : ℝ := 15 / 16

def Step (χ : ℝ → ℝ) : Prop :=
  ContDiff ℝ ∞ χ ∧ Monotone χ ∧ (∀ x, x ≤ lo → χ x = 0) ∧ (∀ x, hi ≤ x → χ x = 1)

variable (χ : ℝ → ℝ) (m : ℝ)

def P (x : ℝ) := 1 + 2 * m * (1 - χ x)
def F (x : ℝ) := 1 - 2 * m * χ x / x
def weight (x : ℝ) := P χ m x * x ^ 2
def radial (x : ℝ) := weight χ m x * F χ m x

/-- Q = √F dN/dx with N=P√F. -/
def Q (x : ℝ) := -2 * m * F χ m x * deriv χ x +
  P χ m x * m * (χ x / x ^ 2 - deriv χ x / x)

def density (x : ℝ) := 2 * m * deriv χ x / x ^ 2
def pressure (x : ℝ) := -4 * m * F χ m x * deriv χ x / (x * P χ m x) - density χ m x
def angular (x : ℝ) := 2 * m * χ x / x ^ 3

/-- Reduced scalar, Weyl square, Euler and static d'Alembertian, in scaled units. -/
def scalar (x : ℝ) := 2 * density χ m x -
  2 * deriv (fun y => y ^ 2 * Q χ m y) x / weight χ m x

def weyl (x : ℝ) :=
  (scalar χ m x - 3 * (density χ m x - pressure χ m x) + 6 * angular χ m x) ^ 2 / 3

def euler (x : ℝ) :=
  -8 * deriv (fun y => (1 - F χ m y) * Q χ m y) x / weight χ m x

def box (x : ℝ) :=
  deriv (fun y => radial χ m y * deriv (scalar χ m) y) x / weight χ m x

def residual (c a h x : ℝ) :=
  scalar χ m x + c * weyl χ m x - a * euler χ m x + h * box χ m x

def resistance := ∫ x in lo..hi, 1 / radial χ m x
def test (x : ℝ) := (∫ y in x..hi, 1 / radial χ m y) / resistance χ m
def moment (g : ℝ → ℝ) := ∫ x in lo..hi, test χ m x * weight χ m x * g x

/-- Layer energy in R/G units, for a scaled, angular-mean density. -/
def energy (ρ : ℝ → ℝ) := (∫ x in lo..hi, weight χ m x * ρ x) / 2

private lemma euler_cancel (x P F Q k : ℝ) (hx : 0 < x) (hP : 0 < P) (hF : 0 < F) :
    8 * (-k / (P * x^2 * F)) * ((1-F)*Q) =
      -8 * k * (1-F) * (Q / (P*F)) / x^2 := by
  field_simp

private lemma euler_estimate (x u d z k : ℝ) (hm : 0 < m) (hu : 0 ≤ u) (hd : 0 ≤ d)
    (hx : 7/8 ≤ x) (hk : 0 ≤ k) (hk' : k ≤ 525/32)
    (hz : -z ≤ 18/5 * m * d) :
    -8*k*(2*m*u/x)*z/x^2 ≤ 2160*m^2*(u*d) := by
  have hx' : 0 < x := by linarith
  calc
    _ = 8*k*(2*m*u)*(-z)/x^3 := by field_simp
    _ ≤ 8*k*(2*m*u)*(18/5*m*d)/x^3 := by gcongr
    _ ≤ 8*(525/32)*(2*m*u)*(18/5*m*d)/(7/8)^3 := by gcongr
    _ = 69120/49*m^2*(u*d) := by ring
    _ ≤ _ := by gcongr; norm_num

private lemma derivative_moment (u d : ℝ → ℝ) (ha : u lo = 0) (hb : u hi = 1)
    (hd : ∀ x ∈ uIcc lo hi, HasDerivAt u (d x) x)
    (hi' : IntervalIntegrable (fun x => u x * d x) volume lo hi) :
    (∫ x in lo..hi, u x * d x) = 1/2 := by
  have h : ∀ x ∈ uIcc lo hi, HasDerivAt (fun y => (1/2 : ℝ) * (u y * u y)) (u x * d x) x := by
    intro x hx
    convert ((hd x hx).mul (hd x hx)).const_mul (1/2 : ℝ) using 1
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt h hi', ha, hb]
  norm_num

-- Tangent-line version of weighted Cauchy. No division by a possibly zero moment.
private lemma moment_square (v y : ℝ → ℝ) (hm : 0 < m)
    (hv : ∀ x ∈ Icc lo hi, 0 ≤ v x)
    (iv : IntervalIntegrable v volume lo hi)
    (iy : IntervalIntegrable (fun x => v x * y x) volume lo hi)
    (iz : IntervalIntegrable (fun x => v x * (y x ^ 2 / 3)) volume lo hi)
    (vol : (∫ x in lo..hi, v x) ≤ 1125 / 16384)
    (avg : 101 * m / 4 ≤ ∫ x in lo..hi, v x * y x) :
    3000 * m ^ 2 ≤ ∫ x in lo..hi, v x * (y x ^ 2 / 3) := by
  have hab : lo ≤ hi := by norm_num [lo, hi]
  have h := intervalIntegral.integral_mono_on hab
    ((iy.const_mul (240 * m)).sub (iv.const_mul (43200 * m ^ 2))) iz (by
      intro x hx
      nlinarith only [mul_nonneg (hv x hx) (sq_nonneg (y x - 360 * m))])
  rw [intervalIntegral.integral_sub (iy.const_mul _) (iv.const_mul _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at h
  nlinarith only [h, mul_le_mul_of_nonneg_left avg hm.le,
    mul_le_mul_of_nonneg_left vol (sq_nonneg m), sq_nonneg m]

-- WEC to energy comparison with unbounded integrable densities allowed.
private lemma support_compare (v ψ d ρ p : ℝ → ℝ)
    (id : IntervalIntegrable (fun x => ψ x * v x * d x) volume lo hi)
    (iρ : IntervalIntegrable (fun x => v x * ρ x) volume lo hi)
    (h : ∀ x ∈ Icc lo hi, 0 ≤ v x ∧ ψ x ∈ Icc (0 : ℝ) 1 ∧ 0 ≤ ρ x ∧
      -3 * ρ x ≤ p x ∧ d x = ρ x - p x) :
    (∫ x in lo..hi, ψ x * v x * d x) ≤ 4 * ∫ x in lo..hi, v x * ρ x := by
  rw [← intervalIntegral.integral_const_mul]
  apply intervalIntegral.integral_mono_on (by norm_num [lo, hi]) id (iρ.const_mul 4)
  intro x hx
  obtain ⟨hv, ⟨hψ, hψ'⟩, hr, hp, hd⟩ := h x hx
  have h₁ := mul_le_mul_of_nonneg_left (show d x ≤ 4 * ρ x by linarith) (mul_nonneg hψ hv)
  have h₂ := mul_le_mul_of_nonneg_right hψ' (mul_nonneg hv hr)
  nlinarith only [h₁, h₂]

private lemma constants (c a : ℝ) (hm : 0 < m) (hm' : m ≤ 1/8) (hc : 0 ≤ c)
    (ha : 0 ≤ a) (hr : 18*a ≤ 31*c)
    (s w e : ℝ) (hs : 50*m ≤ s) (hw : 3000*m^2 ≤ w) (he : e ≤ 1080*m^2) :
    50*m + 1140*c*m^2 ≤ s + c*w - a*e ∧
    m*(1+m) - (25*m/4 + 285*c*m^2/2) ≤ -(41*m/8) - 285*c*m^2/2 := by
  constructor
  · nlinarith only [hs, mul_le_mul_of_nonneg_left hw hc, mul_le_mul_of_nonneg_left he ha,
      mul_le_mul_of_nonneg_right hr (sq_nonneg m)]
  · nlinarith only [mul_le_mul_of_nonneg_left hm' hm.le]


open Filter Topology
set_option maxHeartbeats 700000

private lemma ordered : lo ≤ hi := by norm_num [lo, hi]
private abbrev I := Icc lo hi
private lemma ui : uIcc lo hi = I := uIcc_of_le ordered
private abbrev Intg (f : ℝ → ℝ) := IntervalIntegrable f volume lo hi

private structure Data (χ : ℝ → ℝ) (m : ℝ) : Prop where
  step : Step χ
  pos : 0 < m
  small : m ≤ 1/8

section
variable {χ : ℝ → ℝ} {m x : ℝ}

private lemma xpos (hx : x ∈ I) : 0 < x := lt_of_lt_of_le (by norm_num [lo]) hx.1

private lemma const_deriv {f : ℝ → ℝ} {s : Set ℝ} {c : ℝ}
    (hs : UniqueDiffOn ℝ s) (hx : x ∈ s) (hc : ∀ y ∈ s, f y = c) : deriv f x = 0 := by
  by_cases hf : DifferentiableAt ℝ f x
  · have h : HasDerivWithinAt f 0 s x :=
      (hasDerivAt_const x c).hasDerivWithinAt.congr hc (hc x hx)
    exact (hf.hasDerivAt.hasDerivWithinAt.derivWithin (hs x hx)).symm.trans
      (h.derivWithin (hs x hx))
  · exact deriv_zero_of_not_differentiableAt hf

private lemma ends (hs : Step χ) (m : ℝ) :
    Q χ m lo = 0 ∧ scalar χ m lo = 0 ∧ deriv (scalar χ m) lo = 0 ∧ scalar χ m hi = 0 := by
  have dl (x : ℝ) (h : x ≤ lo) : deriv χ x = 0 :=
    const_deriv (uniqueDiffOn_Iic lo) h hs.2.2.1
  have dr (x : ℝ) (h : hi ≤ x) : deriv χ x = 0 :=
    const_deriv (uniqueDiffOn_Ici hi) h hs.2.2.2
  have ql (x : ℝ) (h : x ≤ lo) : Q χ m x = 0 := by
    simp [Q, dl x h, hs.2.2.1 x h]
  have sl (x : ℝ) (h : x ≤ lo) : scalar χ m x = 0 := by
    have z : deriv (fun y => y ^ 2 * Q χ m y) x = 0 :=
      const_deriv (uniqueDiffOn_Iic lo) h (c := 0) (fun y hy => by simp [ql y hy])
    simp [scalar, density, dl x h, z]
  refine ⟨ql lo le_rfl, sl lo le_rfl, const_deriv (uniqueDiffOn_Iic lo) self_mem_Iic sl, ?_⟩
  have z : deriv (fun y => y ^ 2 * Q χ m y) hi = 0 := by
    apply const_deriv (uniqueDiffOn_Ici hi) self_mem_Ici (c := m)
    intro y hy
    have hy' : 0 < y := lt_of_lt_of_le (by norm_num [hi]) (show hi ≤ y from hy)
    simp only [Q, dr y hy, P, hs.2.2.2 y hy]
    field_simp
    ring
  simp [scalar, density, dr hi le_rfl, z]

private structure Bounds (χ : ℝ → ℝ) (m x : ℝ) : Prop where
  xx : 0 < x
  u : 0 ≤ χ x
  d : 0 ≤ deriv χ x
  pl : 1 ≤ P χ m x
  ph : P χ m x ≤ 5/4
  fl : 5/7 ≤ F χ m x
  fh : F χ m x ≤ 1
  pp : 0 < P χ m x
  fp : 0 < F χ m x
  wp : 0 < weight χ m x
  rp : 0 < radial χ m x

private lemma Data.bounds (s : Data χ m) (hx : x ∈ I) : Bounds χ m x := by
  have a := xpos hx
  have b := s.pos
  have hu : 0 ≤ χ x := by simpa [s.step.2.2.1 lo le_rfl] using s.step.2.1 hx.1
  have hv : χ x ≤ 1 := by simpa [s.step.2.2.2 hi le_rfl] using s.step.2.1 hx.2
  have pl : 1 ≤ P χ m x := by unfold P; nlinarith
  have ph : P χ m x ≤ 5/4 := by unfold P; nlinarith [s.small]
  have fl : 5/7 ≤ F χ m x := by
    unfold F
    have h : 2 * m * χ x / x ≤ 2/7 := by
      rw [div_le_iff₀ a]
      have hx' : 7/8 ≤ x := hx.1
      nlinarith [s.small]
    linarith
  have fh : F χ m x ≤ 1 := sub_le_self _ (by positivity)
  have pp : 0 < P χ m x := by linarith
  have fp : 0 < F χ m x := by linarith
  have wp : 0 < weight χ m x := by unfold weight; positivity
  exact ⟨a, hu, s.step.2.1.deriv_nonneg, pl, ph, fl, fh, pp, fp, wp, mul_pos wp fp⟩

private abbrev sm (f : ℝ → ℝ) (x : ℝ) := ContDiffAt ℝ ∞ f x
private lemma sm.der {f : ℝ → ℝ} (h : sm f x) : sm (deriv f) x :=
  h.derivWithin (by simp)
private lemma sm.hd {f : ℝ → ℝ} (h : sm f x) : HasDerivAt f (deriv f x) x :=
  (h.differentiableAt (by simp)).hasDerivAt

private structure Regular (χ : ℝ → ℝ) (m x : ℝ) : Prop where
  u : sm χ x
  p : sm (P χ m) x
  f : sm (F χ m) x
  w : sm (weight χ m) x
  r : sm (radial χ m) x
  q : sm (Q χ m) x
  a : sm (density χ m) x
  l : sm (pressure χ m) x
  t : sm (angular χ m) x
  s : sm (scalar χ m) x
  e : sm (euler χ m) x
  b : sm (box χ m) x
  y : sm (fun y => y ^ 2 * Q χ m y) x
  j : sm (fun y => (1 - F χ m y) * Q χ m y) x
  k : sm (fun y => radial χ m y * deriv (scalar χ m) y) x

private lemma Data.reg (s : Data χ m) (hx : x ∈ I) : Regular χ m x := by
  have h := s.bounds hx
  have X := h.xx.ne'
  have U : sm χ x := s.step.1.contDiffAt
  have Du := U.der
  have p : sm (P χ m) x := by unfold sm P; fun_prop
  have f : sm (F χ m) x := by unfold sm F; fun_prop (disch := positivity)
  have w : sm (weight χ m) x := p.mul (contDiffAt_id.pow 2)
  have r : sm (radial χ m) x := w.mul f
  have q : sm (Q χ m) x := by unfold sm Q; fun_prop (disch := positivity)
  have a : sm (density χ m) x := by unfold sm density; fun_prop (disch := positivity)
  have pp := h.pp
  have l : sm (pressure χ m) x := by unfold sm pressure; fun_prop (disch := positivity)
  have t : sm (angular χ m) x := by unfold sm angular; fun_prop (disch := positivity)
  have y : sm (fun y => y ^ 2 * Q χ m y) x := (contDiffAt_id.pow 2).mul q
  have j : sm (fun y => (1 - F χ m y) * Q χ m y) x := (contDiffAt_const.sub f).mul q
  have S : sm (scalar χ m) x := (contDiffAt_const.mul a).sub
    ((contDiffAt_const.mul y.der).div w h.wp.ne')
  have k : sm (fun y => radial χ m y * deriv (scalar χ m) y) x := r.mul S.der
  exact ⟨U,p,f,w,r,q,a,l,t,S,(contDiffAt_const.mul j.der).div w h.wp.ne',
    k.der.div w h.wp.ne',y,j,k⟩

private lemma ii {g : ℝ → ℝ} (h : ∀ x ∈ I, ContinuousAt g x) : Intg g :=
  ContinuousOn.intervalIntegrable_of_Icc ordered (fun x hx => (h x hx).continuousWithinAt)

private lemma ft {f g : ℝ → ℝ} (hg : ∀ x ∈ I, HasDerivAt f (g x) x)
    (hi' : Intg g) : (∫ x in lo..hi, g x) = f hi - f lo := by
  apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ hi'
  rwa [ui]

private lemma Data.inv_int (s : Data χ m) :
    Intg (fun x => 1 / radial χ m x) :=
  ii fun _ hx => continuousAt_const.div (s.reg hx).r.continuousAt (s.bounds hx).rp.ne'

private lemma Data.res (s : Data χ m) :
    resistance χ m ∈ Icc (32 / 525 : ℝ) (8 / 75) := by
  have h (k : ℝ) : (∫ x in lo..hi, k / x ^ 2) = -k / hi - -k / lo := by
    refine ft (f := fun x => -k / x) ?_ (ii fun x hx =>
      continuousAt_const.div (continuousAt_id.pow 2) (pow_ne_zero 2 (xpos hx).ne'))
    intro x hx
    convert (hasDerivAt_const x (-k)).div (hasDerivAt_id' x) (xpos hx).ne' using 1
    ring
  have j (k : ℝ) : Intg (fun x => k / x ^ 2) :=
    ii fun x hx => continuousAt_const.div (continuousAt_id.pow 2) (pow_ne_zero 2 (xpos hx).ne')
  have a := intervalIntegral.integral_mono_on ordered (j (4/5)) s.inv_int (by
    intro x hx
    have B := s.bounds hx
    rw [div_le_div_iff₀ (sq_pos_of_pos B.xx) B.rp]
    unfold radial weight
    have hpf := mul_le_mul B.ph B.fh B.fp.le (by norm_num)
    nlinarith only [mul_le_mul_of_nonneg_right hpf (sq_nonneg x)])
  have b := intervalIntegral.integral_mono_on ordered s.inv_int (j (7/5)) (by
    intro x hx
    have B := s.bounds hx
    rw [div_le_div_iff₀ B.rp (sq_pos_of_pos B.xx)]
    unfold radial weight
    have hpf := mul_le_mul B.pl B.fl (by norm_num) B.pp.le
    nlinarith only [mul_le_mul_of_nonneg_right hpf (sq_nonneg x)])
  rw [h] at a b
  change 32 / 525 ≤ (∫ x in lo..hi, 1 / radial χ m x) ∧
    (∫ x in lo..hi, 1 / radial χ m x) ≤ 8 / 75
  norm_num [lo, hi] at a b ⊢
  exact ⟨a,b⟩

private lemma Data.ip (s : Data χ m) : 0 < resistance χ m :=
  lt_of_lt_of_le (by norm_num) s.res.1

private lemma Data.psi (s : Data χ m) (hx : x ∈ I) :
    test χ m x ∈ Icc (0 : ℝ) 1 := by
  have il : IntervalIntegrable (fun x => 1 / radial χ m x) volume lo x :=
    s.inv_int.mono_set (by rw [uIcc_of_le hx.1,ui]; exact Icc_subset_Icc le_rfl hx.2)
  have ir : IntervalIntegrable (fun x => 1 / radial χ m x) volume x hi :=
    s.inv_int.mono_set (by rw [uIcc_of_le hx.2,ui]; exact Icc_subset_Icc hx.1 le_rfl)
  have hl : 0 ≤ ∫ y in lo..x, 1 / radial χ m y :=
    intervalIntegral.integral_nonneg hx.1 fun y hy =>
      one_div_nonneg.mpr (s.bounds ⟨hy.1,hy.2.trans hx.2⟩).rp.le
  have hr : 0 ≤ ∫ y in x..hi, 1 / radial χ m y :=
    intervalIntegral.integral_nonneg hx.2 fun y hy =>
      one_div_nonneg.mpr (s.bounds ⟨hx.1.trans hy.1,hy.2⟩).rp.le
  refine ⟨div_nonneg hr s.ip.le, (div_le_iff₀ s.ip).mpr ?_⟩
  rw [one_mul, resistance, ← intervalIntegral.integral_add_adjacent_intervals il ir]
  exact le_add_of_nonneg_left hl

private lemma Data.dpsi (s : Data χ m) (hx : x ∈ I) :
    HasDerivAt (test χ m) (-(resistance χ m)⁻¹ / radial χ m x) x := by
  have ir : IntervalIntegrable (fun x => 1 / radial χ m x) volume x hi :=
    s.inv_int.mono_set (by rw [uIcc_of_le hx.2,ui]; exact Icc_subset_Icc hx.1 le_rfl)
  have meas : StronglyMeasurable (fun x => 1 / radial χ m x) := by
    have hχ := s.step.1.continuous.measurable
    unfold radial weight P F
    exact (by fun_prop : Measurable (fun x : ℝ =>
      1 / ((1 + 2 * m * (1 - χ x)) * x ^ 2 * (1 - 2*m*χ x/x)))).stronglyMeasurable
  have ca : ContinuousAt (fun x => 1 / radial χ m x) x :=
    continuousAt_const.div (s.reg hx).r.continuousAt (s.bounds hx).rp.ne'
  unfold test
  convert (intervalIntegral.integral_hasDerivAt_left ir meas.stronglyMeasurableAtFilter ca).div_const
    (resistance χ m) using 1
  ring

private lemma Data.vc (s : Data χ m) (hx : x ∈ I) :
    ContinuousAt (fun y => test χ m y * weight χ m y) x :=
  (s.dpsi hx).continuousAt.mul (s.reg hx).w.continuousAt

private lemma Data.vn (s : Data χ m) (hx : x ∈ I) :
    0 ≤ test χ m x * weight χ m x :=
  mul_nonneg (s.psi hx).1 (s.bounds hx).wp.le

private lemma test_hi : test χ m hi = 0 := by
  simp [test]

private lemma Data.logd (s : Data χ m) (hx : x ∈ I) :
    HasDerivAt (fun x => Real.log (P χ m x) + Real.log (F χ m x) / 2)
      (Q χ m x / (P χ m x * F χ m x)) x := by
  have B := s.bounds hx
  have hd := (s.reg hx).u.hd
  have hp : HasDerivAt (P χ m) (2*m*(-deriv χ x)) x :=
    ((hd.const_sub 1).const_mul (2*m)).const_add 1
  have hf := (((hd.const_mul (2*m)).div (hasDerivAt_id' x) B.xx.ne').const_sub 1)
  have hf' : HasDerivAt (F χ m) _ x := hf
  convert (hp.log B.pp.ne').add ((hf'.log B.fp.ne').div_const 2) using 1
  unfold Q
  have hx' := B.xx
  have hp' := B.pp
  have hf'' := B.fp
  field_simp
  ring

private lemma Data.drop (s : Data χ m) :
    8/3*m ≤ (Real.log (P χ m lo) + Real.log (F χ m lo) / 2) -
      (Real.log (P χ m hi) + Real.log (F χ m hi) / 2) := by
  have hm := s.pos
  have h := Real.log_le_sub_one_of_pos (inv_pos.mpr (show 0 < 1+2*m by positivity))
  rw [Real.log_inv] at h
  have h' : (1+2*m)⁻¹ ≤ 1 - 8/5*m := by
    rw [inv_le_iff_one_le_mul₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_left s.small hm.le]
  have hf := Real.log_le_sub_one_of_pos (s.bounds (show hi ∈ I from ⟨ordered, le_rfl⟩)).fp
  simp only [P, F, s.step.2.2.1 lo le_rfl, s.step.2.2.2 hi le_rfl, mul_zero, mul_one,
    zero_div, sub_zero, sub_self, add_zero, Real.log_one] at hf ⊢
  unfold hi at hf ⊢
  linarith

private lemma Data.bridge (s : Data χ m) {Y : ℝ → ℝ} (Y0 : Y lo = 0)
    (hY : ∀ x ∈ I, sm Y x) :
    (∫ x in lo..hi, test χ m x * deriv Y x) =
      ∫ x in lo..hi, ((resistance χ m)⁻¹ / radial χ m x) * Y x := by
  have il : Intg (fun x => test χ m x * deriv Y x) :=
    ii fun x hx => (s.dpsi hx).continuousAt.mul (hY x hx).der.continuousAt
  have ir : Intg (fun x => ((resistance χ m)⁻¹ / radial χ m x) * Y x) :=
    ii fun x hx => (continuousAt_const.div (s.reg hx).r.continuousAt
      (s.bounds hx).rp.ne').mul (hY x hx).continuousAt
  have h := ft (f := fun x => test χ m x * Y x) (g := fun x =>
      test χ m x * deriv Y x - ((resistance χ m)⁻¹ / radial χ m x) * Y x)
      (by intro x hx; convert (s.dpsi hx).mul (hY x hx).hd using 1; ring) (il.sub ir)
  rw [intervalIntegral.integral_sub il ir, test_hi, Y0, zero_mul, mul_zero, sub_zero] at h
  exact sub_eq_zero.mp h

private lemma Data.iS (s : Data χ m) :
    Intg (fun x => test χ m x * weight χ m x * scalar χ m x) :=
  ii fun _ hx => (s.vc hx).mul (s.reg hx).s.continuousAt

private lemma Data.iB (s : Data χ m) :
    Intg (fun x => test χ m x * weight χ m x * box χ m x) :=
  ii fun _ hx => (s.vc hx).mul (s.reg hx).b.continuousAt

private lemma Data.iE (s : Data χ m) :
    Intg (fun x => test χ m x * weight χ m x * euler χ m x) :=
  ii fun _ hx => (s.vc hx).mul (s.reg hx).e.continuousAt

private lemma Data.box0 (s : Data χ m) : moment χ m (box χ m) = 0 := by
  obtain ⟨_, hl, hdl, hr⟩ := ends s.step m
  let Y := fun y => radial χ m y * deriv (scalar χ m) y
  have h := s.bridge (Y := Y) (by simp [Y,hdl]) (fun _ hx => (s.reg hx).k)
  calc
    _ = ∫ x in lo..hi, test χ m x * deriv Y x := by
      apply intervalIntegral.integral_congr
      rw [ui]
      intro x hx
      have wp := (s.bounds hx).wp
      unfold box Y
      field_simp
    _ = _ := by
      rw [h]
      have eq : (∫ x in lo..hi, (resistance χ m)⁻¹ / radial χ m x * Y x) =
          ∫ x in lo..hi, (resistance χ m)⁻¹ * deriv (scalar χ m) x := by
        apply intervalIntegral.integral_congr
        rw [ui]
        intro x hx
        have rp := (s.bounds hx).rp
        unfold Y
        field_simp
      rw [eq, intervalIntegral.integral_const_mul,
        ft (f := scalar χ m) (g := deriv (scalar χ m)) (fun _ hx => (s.reg hx).s.hd)
          (ii fun _ hx => (s.reg hx).s.der.continuousAt), hr,hl,sub_zero,mul_zero]

private lemma Data.bigS (s : Data χ m) : 50*m ≤ moment χ m (scalar χ m) := by
  let Y := fun x => x^2 * Q χ m x
  have hY := s.bridge (Y := Y) (by simp [Y,(ends s.step m).1]) (fun _ hx => (s.reg hx).y)
  have ih : Intg (fun x => test χ m x * deriv Y x) :=
    ii fun _ hx => (s.dpsi hx).continuousAt.mul (s.reg hx).y.der.continuousAt
  have a := intervalIntegral.integral_mono_on ordered (ih.const_mul (-2)) s.iS (by
    intro x hx
    have B := s.bounds hx
    have A : 0 ≤ density χ m x := div_nonneg (mul_nonneg
      (mul_nonneg (by norm_num) s.pos.le) B.d) (sq_nonneg x)
    have wp := B.wp
    have eq : test χ m x * weight χ m x * scalar χ m x =
        2 * (test χ m x * weight χ m x * density χ m x) - 2 * (test χ m x * deriv Y x) := by
      unfold scalar Y
      field_simp
    rw [eq]
    linarith only [mul_nonneg (s.vn hx) A])
  rw [intervalIntegral.integral_const_mul,hY] at a
  apply le_trans _ a
  let z := fun x => Q χ m x / (P χ m x * F χ m x)
  have eq : (∫ x in lo..hi, (resistance χ m)⁻¹ / radial χ m x * Y x) =
      ∫ x in lo..hi, (resistance χ m)⁻¹ * z x := by
    apply intervalIntegral.integral_congr
    rw [ui]
    intro x hx
    have B := s.bounds hx
    have xp := B.xx
    have pp := B.pp
    have fp := B.fp
    unfold z Y radial weight
    field_simp
  have iz : Intg z := ii fun x hx => (s.reg hx).q.continuousAt.div
    ((s.reg hx).p.continuousAt.mul (s.reg hx).f.continuousAt)
    (mul_pos (s.bounds hx).pp (s.bounds hx).fp).ne'
  rw [eq, intervalIntegral.integral_const_mul, ft (fun _ hx => s.logd hx) iz]
  have hk : 75/8 ≤ (resistance χ m)⁻¹ := by
    rw [← one_div, le_div_iff₀ s.ip]
    linarith [s.res.2]
  nlinarith only [mul_le_mul hk s.drop (by have := s.pos; positivity) (inv_pos.mpr s.ip).le]

private lemma Data.slope (s : Data χ m) (hx : x ∈ I) :
    -(Q χ m x / (P χ m x * F χ m x)) ≤ 18/5*m*deriv χ x := by
  have B := s.bounds hx
  have xp := B.xx
  have pp := B.pp
  have fp := B.fp
  have hm := s.pos
  have hu := B.u
  have hd := B.d
  have eq : -(Q χ m x / (P χ m x * F χ m x)) =
      2*m*deriv χ x / P χ m x + m*deriv χ x / (x*F χ m x) -
        m*χ x / (x^2*F χ m x) := by
    unfold Q
    field_simp
    ring
  rw [eq]
  have h1 : 2*m*deriv χ x / P χ m x ≤ 2*m*deriv χ x :=
    div_le_self (by positivity) B.pl
  have h2 : m*deriv χ x / (x*F χ m x) ≤ m*deriv χ x / (7/8*(5/7)) := by
    gcongr
    · exact hx.1
    · exact B.fl
  rw [show m*deriv χ x / (7/8*(5/7)) = 8/5*m*deriv χ x by ring] at h2
  linarith only [h1,h2,show 0 ≤ m*χ x / (x^2*F χ m x) by positivity]

private lemma Data.capE (s : Data χ m) : moment χ m (euler χ m) ≤ 1080*m^2 := by
  let Y := fun x => (1 - F χ m x) * Q χ m x
  let k := (resistance χ m)⁻¹
  have hY := s.bridge (Y := Y) (by simp [Y,(ends s.step m).1]) (fun _ hx => (s.reg hx).j)
  have ik : Intg (fun x => k / radial χ m x * Y x) :=
    ii fun _ hx => (continuousAt_const.div (s.reg hx).r.continuousAt
      (s.bounds hx).rp.ne').mul (s.reg hx).j.continuousAt
  have iu : Intg (fun x => χ x * deriv χ x) :=
    ii fun _ hx => (s.reg hx).u.continuousAt.mul (s.reg hx).u.der.continuousAt
  have hk : 0 ≤ k := (inv_pos.mpr s.ip).le
  have hk' : k ≤ 525/32 := by
    unfold k
    rw [← one_div, div_le_iff₀ s.ip]
    linarith [s.res.1]
  have e : moment χ m (euler χ m) = -8 * ∫ x in lo..hi, test χ m x * deriv Y x := by
    rw [moment, ← intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_congr
    rw [ui]
    intro x hx
    have wp := (s.bounds hx).wp
    unfold euler Y
    field_simp
  rw [e,hY,← intervalIntegral.integral_const_mul]
  have h := intervalIntegral.integral_mono_on ordered (ik.const_mul (-8))
      (iu.const_mul (2160*m^2)) (by
    intro x hx
    have B := s.bounds hx
    have eq : -8*(k / radial χ m x * Y x) =
        -8*k*(2*m*χ x/x)*(Q χ m x/(P χ m x*F χ m x))/x^2 := by
      unfold Y radial weight
      have h0 := euler_cancel x (P χ m x) (F χ m x) (Q χ m x) k B.xx B.pp B.fp
      rw [show 2*m*χ x/x = 1 - F χ m x by unfold F; ring]
      rw [← h0,neg_div]
      ring
    rw [eq]
    exact euler_estimate m x (χ x) (deriv χ x) _ k s.pos B.u B.d hx.1 hk hk' (s.slope hx))
  rw [intervalIntegral.integral_const_mul (2160*m^2),
    derivative_moment χ (deriv χ) (s.step.2.2.1 lo le_rfl) (s.step.2.2.2 hi le_rfl)
      (by rw [ui]; exact fun _ hx => (s.reg hx).u.hd) iu] at h
  convert h using 1
  ring

private lemma Data.iA (s : Data χ m) : Intg (fun x => weight χ m x * density χ m x) :=
  ii fun _ hx => (s.reg hx).w.continuousAt.mul (s.reg hx).a.continuousAt

private lemma Data.mass (s : Data χ m) :
    (∫ x in lo..hi, weight χ m x * density χ m x) = 2*m*(1+m) := by
  let L := fun x => 2*m*((1+2*m)*χ x - m*(χ x * χ x))
  have h : ∀ x ∈ I, HasDerivAt L (weight χ m x * density χ m x) x := by
    intro x hx
    have d := (s.reg hx).u.hd
    unfold L
    convert ((d.const_mul (1+2*m)).sub ((d.mul d).const_mul m)).const_mul (2*m) using 1
    have xp := xpos hx
    unfold weight density P
    field_simp
    ring
  rw [ft h s.iA]
  unfold L
  rw [s.step.2.2.1 lo le_rfl, s.step.2.2.2 hi le_rfl]
  ring

private def shift (χ : ℝ → ℝ) (m x : ℝ) :=
  scalar χ m x - 3*(density χ m x - pressure χ m x) + 6*angular χ m x

private lemma Data.yc (s : Data χ m) (hx : x ∈ I) : ContinuousAt (shift χ m) x := by
  have r := s.reg hx
  exact (r.s.continuousAt.sub (continuousAt_const.mul
    (r.a.continuousAt.sub r.l.continuousAt))).add (continuousAt_const.mul r.t.continuousAt)

private lemma Data.iW (s : Data χ m) :
    Intg (fun x => test χ m x * weight χ m x * weyl χ m x) :=
  ii fun _ hx => (s.vc hx).mul (((s.yc hx).pow 2).div_const 3)

private lemma Data.iY (s : Data χ m) :
    Intg (fun x => test χ m x * weight χ m x * shift χ m x) :=
  ii fun _ hx => (s.vc hx).mul (s.yc hx)

private lemma Data.lowerY (s : Data χ m) : 101*m/4 ≤ moment χ m (shift χ m) := by
  have id : Intg (deriv χ) := ii fun _ hx => (s.reg hx).u.der.continuousAt
  have hd : (∫ x in lo..hi, deriv χ x) = 1 := by
    rw [ft (f := χ) (fun _ hx => (s.reg hx).u.hd) id,
      s.step.2.2.1 lo le_rfl, s.step.2.2.2 hi le_rfl, sub_zero]
  have h := intervalIntegral.integral_mono_on ordered (s.iS.sub s.iY)
      ((s.iA.const_mul 6).add (id.const_mul (12*m*hi))) (by
    intro x hx
    have B := s.bounds hx
    have xp := B.xx
    have pp := B.pp
    have hF := B.fp
    have m0 := s.pos
    have h' := B.d
    have hu := B.u
    have hn : 0 ≤ angular χ m x := by unfold angular; positivity
    have ha : 0 ≤ density χ m x := by unfold density; positivity
    have hl : pressure χ m x ≤ 0 := by
      unfold pressure
      have hq : -4*m*F χ m x*deriv χ x/(x*P χ m x) ≤ 0 := by
        rw [neg_mul, neg_mul, neg_mul, neg_div]
        exact neg_nonpos.mpr (by positivity)
      linarith
    have le := mul_le_mul_of_nonneg_right (s.psi hx).2
      (mul_nonneg B.wp.le (sub_nonneg.mpr (hl.trans ha)))
    have eq : weight χ m x * (density χ m x - pressure χ m x) =
        2 * (weight χ m x * density χ m x) + 4*m*x*F χ m x*deriv χ x := by
      unfold weight pressure
      field_simp
      ring
    rw [eq] at le
    have le' := mul_le_mul_of_nonneg_left (show x * F χ m x ≤ hi by
      exact (mul_le_of_le_one_right xp.le B.fh).trans hx.2) (mul_nonneg m0.le h')
    have eq' := congrArg (fun a => test χ m x * a) eq
    unfold shift
    nlinarith only [le,le',eq',mul_nonneg (s.vn hx) hn])
  rw [intervalIntegral.integral_sub s.iS s.iY,
    intervalIntegral.integral_add (s.iA.const_mul 6) (id.const_mul _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, s.mass,hd] at h
  unfold hi at h
  have hS := s.bigS
  unfold moment at hS ⊢
  unfold hi at hS ⊢
  nlinarith only [h,hS,mul_le_mul_of_nonneg_left s.small s.pos.le]

private lemma Data.bigW (s : Data χ m) : 3000*m^2 ≤ moment χ m (weyl χ m) := by
  have iv := ii (g := fun x => test χ m x * weight χ m x) (fun _ hx => s.vc hx)
  refine moment_square m _ (shift χ m) s.pos (fun _ hx => s.vn hx) iv s.iY s.iW ?_ s.lowerY
  have h := intervalIntegral.integral_mono_on ordered iv
    (intervalIntegrable_const (c := (5/4 : ℝ)*(15/16)^2)) (by
      intro x hx
      have B := s.bounds hx
      have xp := B.xx
      apply le_trans (mul_le_of_le_one_left B.wp.le (s.psi hx).2)
      unfold weight
      have q : x ≤ 15/16 := hx.2
      have p := B.ph
      gcongr)
  rw [intervalIntegral.integral_const, smul_eq_mul, show (hi-lo)*(5/4*(15/16)^2) =
    (1125/16384 : ℝ) by norm_num [lo,hi]] at h
  exact h

private lemma Data.combine (s : Data χ m) (c a h : ℝ) :
    moment χ m (residual χ m c a h) = moment χ m (scalar χ m) +
      c * moment χ m (weyl χ m) - a * moment χ m (euler χ m) := by
  let v := fun x => test χ m x * weight χ m x
  have eq : moment χ m (residual χ m c a h) =
      ∫ x in lo..hi, v x * scalar χ m x + c * (v x * weyl χ m x) -
        a * (v x * euler χ m x) + h * (v x * box χ m x) := by
    apply intervalIntegral.integral_congr
    intro x _
    unfold residual v
    ring
  rw [eq,intervalIntegral.integral_add
      ((s.iS.add (s.iW.const_mul c)).sub (s.iE.const_mul a)) (s.iB.const_mul h),
      intervalIntegral.integral_sub (s.iS.add (s.iW.const_mul c)) (s.iE.const_mul a),
      intervalIntegral.integral_add s.iS (s.iW.const_mul c),
      intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul]
  have hz := s.box0
  unfold moment at hz
  rw [hz,mul_zero,add_zero]
  rfl

private lemma Data.iD (s : Data χ m) (c a h : ℝ) :
    Intg (fun x => test χ m x * weight χ m x * residual χ m c a h x) := by
  apply ii
  intro x hx
  have r := s.reg hx
  have hw : ContinuousAt (weyl χ m) x := ((s.yc hx).pow 2).div_const 3
  exact (s.vc hx).mul (((r.s.continuousAt.add (continuousAt_const.mul hw)).sub
    (continuousAt_const.mul r.e.continuousAt)).add (continuousAt_const.mul r.b.continuousAt))

end

/-- ρ is apparatus density, p the sum of its three principal spatial stresses
(or spatial trace), q quantum density. The pressure inequality uses only the
sum of the paired null tests. No energy inequality is imposed on q. -/
theorem harmonic_layer_budget (c a h : ℝ) (hs : Step χ) (hm : 0 < m) (hm' : m ≤ 1 / 8)
    (hc : 0 ≤ c) (ha : 0 ≤ a) (hratio : 18 * a ≤ 31 * c) :
    let J := moment χ m
    let D := residual χ m c a h
    let E := energy χ m
    resistance χ m ∈ Icc (32 / 525 : ℝ) (8 / 75) ∧
    (∀ x ∈ Icc lo hi, test χ m x ∈ Icc (0 : ℝ) 1) ∧
    J (box χ m) = 0 ∧ 50 * m ≤ J (scalar χ m) ∧
    3000 * m ^ 2 ≤ J (weyl χ m) ∧ J (euler χ m) ≤ 1080 * m ^ 2 ∧
    50 * m + 1140 * c * m ^ 2 ≤ J D ∧ E (density χ m) = m * (1 + m) ∧
    ∀ ρ p q : ℝ → ℝ, IntervalIntegrable ρ volume lo hi →
      (∀ x ∈ Icc lo hi, 0 ≤ ρ x ∧ -3 * ρ x ≤ p x ∧ D x = ρ x - p x ∧
        ρ x + q x = density χ m x) →
      IntervalIntegrable (fun x => weight χ m x * q x) volume lo hi ∧
      25 * m / 4 + 285 * c * m ^ 2 / 2 ≤ E ρ ∧
      E q ≤ -(41 * m / 8) - 285 * c * m ^ 2 / 2 := by
  dsimp only
  have s : Data χ m := ⟨hs,hm,hm'⟩
  have ⟨hJ,hQ⟩ := constants m c a hm hm' hc ha hratio _ _ _ s.bigS s.bigW s.capE
  rw [← s.combine c a h] at hJ
  have hE : energy χ m (density χ m) = m * (1 + m) := by
    rw [energy,s.mass]
    ring
  refine ⟨s.res,fun _ hx => s.psi hx,s.box0,s.bigS,s.bigW,s.capE,hJ,hE,?_⟩
  intro ρ p q iρ hsrc
  have hρ : Intg (fun x => weight χ m x * ρ x) := by
    apply iρ.continuousOn_mul
    rw [ui]
    exact fun _ hx => (s.reg hx).w.continuousAt.continuousWithinAt
  have cmp := support_compare (weight χ m) (test χ m) (residual χ m c a h) ρ p
    (s.iD c a h) hρ (by
      intro x hx
      obtain ⟨r,hp,hd,_⟩ := hsrc x hx
      exact ⟨(s.bounds hx).wp.le,s.psi hx,r,hp,hd⟩)
  have cost : 25*m/4 + 285*c*m^2/2 ≤ energy χ m ρ := by
    unfold energy
    unfold moment at hJ
    linarith only [hJ,cmp]
  have eq : EqOn (fun x => weight χ m x * density χ m x - weight χ m x * ρ x)
      (fun x => weight χ m x * q x) (uIcc lo hi) := by
    rw [ui]
    intro x hx
    dsimp only
    rw [← (hsrc x hx).2.2.2]
    ring
  have iq := IntervalIntegrable.congr (eq.mono uIoc_subset_uIcc) (s.iA.sub hρ)
  refine ⟨iq,cost,?_⟩
  have split : energy χ m q = energy χ m (density χ m) - energy χ m ρ := by
    unfold energy
    rw [← intervalIntegral.integral_congr eq, intervalIntegral.integral_sub s.iA hρ]
    ring
  rw [split,hE]
  linarith only [hQ,cost]

end ShellBudget
