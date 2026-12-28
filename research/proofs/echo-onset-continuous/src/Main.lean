import Mathlib
open MeasureTheory Real
noncomputable section
namespace Wedge32

def affinity (p q : ℝ) := Real.sqrt p * Real.sqrt q + Real.sqrt (1-p) * Real.sqrt (1-q)

def budget (M p q : ℝ) : Prop :=
  ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ᵐ x ∂μ, 0 ≤ x) ∧
    Integrable (fun x => x) μ ∧ (∫ x, x ∂μ) ≤ M ∧
    (∫ x, cos x ∂μ)^2 + (∫ x, sin x ∂μ)^2 ≤ (affinity p q)^2

def contrast (M : ℝ) : Prop :=
  ∃ p q r : ℝ, p ∈ Set.Icc (0:ℝ) 1 ∧ q ∈ Set.Icc (0:ℝ) 1 ∧ r ∈ Set.Icc (0:ℝ) 1 ∧
    4/5 ≤ q-r ∧ budget M p q ∧ budget M p r

def attainable (M : ℝ) : Prop := ∃ w t : ℝ, 0 ≤ w ∧ w ≤ 1 ∧ 0 ≤ t ∧ t ≤ 2*π ∧
    w*t ≤ M ∧ 1-2*w*(1-w)*(1-cos t) ≤ 4/5

private def turn (y : ℝ) := π - 2 * arctan y
private def price (y : ℝ) := (1+y^2) * turn y / 2
private def cotan (x : ℝ) := sin x / (1-cos x)

private lemma posTurn (y : ℝ) : 0 < turn y := by
  unfold turn; linarith [arctan_lt_pi_div_two y]

private lemma turnCos (y : ℝ) : 1 - cos (turn y) = 2/(1+y^2) := by
  rw [turn, cos_pi_sub, cos_two_mul, cos_arctan, div_pow, Real.sq_sqrt (by positivity)]
  ring

private lemma turnSin (y : ℝ) : sin (turn y) = 2*y/(1+y^2) := by
  rw [turn, sin_pi_sub, sin_two_mul, cos_arctan, sin_arctan]
  rw [mul_assoc, div_mul_div_comm, ← sq, Real.sq_sqrt (by positivity)]
  ring

private lemma wrap (x : ℝ) (hx : 0 ≤ x) (h : 0 < 1 - cos x) : turn (cotan x) ≤ x := by
  by_cases hbig : 2*π ≤ x
  · unfold turn; linarith [neg_pi_div_two_lt_arctan (cotan x)]
  have h0 : 0 < x := hx.lt_of_ne (by rintro rfl; simp at h)
  have s := sin_pos_of_pos_of_lt_pi (x := x/2) (by linarith) (by linarith)
  have eq : cotan x = tan (π/2 - x/2) := by
    rw [cotan, tan_pi_div_two_sub, tan_eq_sin_div_cos, inv_div]
    apply (div_eq_div_iff h.ne' s.ne').2
    have hh : 2 * (x/2) = x := by ring
    have e1 := sin_two_mul (x/2)
    have e2 := cos_two_mul (x/2)
    rw [hh] at e1 e2
    rw [e1, e2]
    nlinarith [congrArg (fun a : ℝ => a * cos (x/2)) (sin_sq_add_cos_sq (x/2))]
  rw [turn, eq, arctan_tan (by linarith) (by linarith)]
  linarith

private lemma dturn (y : ℝ) : HasDerivAt turn (-2/(1+y^2)) y := by
  convert (((hasDerivAt_arctan y).const_mul 2).const_sub π) using 1
  · funext x; dsimp [turn]
  · ring

private lemma priceConvex : ConvexOn ℝ Set.univ price := by
  have d1 : ∀ y, HasDerivAt price (y*turn y - 1) y := by
    intro y
    convert (((((hasDerivAt_id' y).fun_pow 2).const_add 1).mul (dturn y)).div_const 2) using 1
    · funext x; dsimp [price]
    · norm_num; have : 0 < 1 + y^2 := by positivity
      field_simp; ring
  have d2 : ∀ y, HasDerivAt (deriv price) (turn y - sin (turn y)) y := by
    rw [show deriv price = fun y => y*turn y - 1 from funext fun y => (d1 y).deriv]
    intro y
    convert (((hasDerivAt_id' y).mul (dturn y)).sub_const 1) using 1
    rw [turnSin]; ring
  refine convexOn_of_deriv2_nonneg' (convex_univ) (fun y _ => (d1 y).differentiableAt.differentiableWithinAt)
    (fun y _ => (d2 y).differentiableAt.differentiableWithinAt) ?_
  intro y _
  change 0 ≤ deriv (deriv price) y
  rw [(d2 y).deriv]
  exact sub_nonneg.mpr (sin_le (posTurn y).le)

private lemma trigCost (x : ℝ) (hx : 0 ≤ x) :
    (1-cos x) * cotan x = sin x ∧ (1-cos x) * price (cotan x) ≤ x := by
  rcases (sub_nonneg.mpr (cos_le_one x)).eq_or_lt with e|h
  · have c : cos x = 1 := by linarith
    have s : sin x = 0 := by nlinarith [sin_sq_add_cos_sq x]
    simp [c,s,hx]
  have aux : (1-cos x) * (1+(cotan x)^2) = 2 := by
    rw [cotan]; field_simp; nlinarith [sin_sq_add_cos_sq x]
  refine ⟨by rw [cotan, mul_div_cancel₀ _ h.ne'], ?_⟩
  rw [price, ← mul_div_assoc, ← mul_assoc, aux]
  linarith [wrap x hx h]

set_option maxHeartbeats 1000000

private lemma expandAff {p q : ℝ} (hp : p ∈ Set.Icc (0:ℝ) 1) (hq : q ∈ Set.Icc (0:ℝ) 1) :
    affinity p q ^ 2 = p*q+(1-p)*(1-q)+2*√(p*(1-p))*√(q*(1-q)) := by
  unfold affinity
  rw [Real.sqrt_mul hp.1,Real.sqrt_mul hq.1, add_sq, mul_pow, mul_pow,
    Real.sq_sqrt hp.1, Real.sq_sqrt hq.1, Real.sq_sqrt (sub_nonneg.mpr hp.2),
    Real.sq_sqrt (sub_nonneg.mpr hq.2)]
  ring

private lemma splitBound {p q r : ℝ} (hp : p ∈ Set.Icc (0:ℝ) 1)
    (hq : q ∈ Set.Icc (0:ℝ) 1) (hr : r ∈ Set.Icc (0:ℝ) 1) (h : 4/5 ≤ q-r) :
    affinity p q ^ 2 ≤ 4/5 ∨ affinity p r ^ 2 ≤ 4/5 := by
  have e : affinity q r ≤ 3/5 := by
    have u := sq_nonneg (√(q*(1-q))-√(r*(1-r)))
    rw [sub_sq,Real.sq_sqrt (mul_nonneg hq.1 (sub_nonneg.mpr hq.2)),
      Real.sq_sqrt (mul_nonneg hr.1 (sub_nonneg.mpr hr.2))] at u
    nlinarith only [u,expandAff hq hr, h]
  have upper : (affinity p q + affinity p r)^2 ≤ 2+2*affinity q r := by
    have hh : (√p)^2 + (√(1-p))^2 = 1 := by
      rw [sq_sqrt hp.1,sq_sqrt (sub_nonneg.mpr hp.2)]; ring
    have k : (√q+√r)^2+(√(1-q)+√(1-r))^2 = 2+2*affinity q r := by
      unfold affinity
      rw [add_sq, add_sq (√(1-q)),sq_sqrt hq.1,sq_sqrt hr.1,sq_sqrt (sub_nonneg.mpr hq.2),
        sq_sqrt (sub_nonneg.mpr hr.2)]; ring
    rw [← k]
    have cs := sq_nonneg (√p*(√(1-q)+√(1-r))-√(1-p)*(√q+√r))
    unfold affinity
    linear_combination cs + ((√q+√r)^2+(√(1-q)+√(1-r))^2)*hh
  by_contra! bad
  have nn (v : ℝ) : 0 ≤ affinity p v := by unfold affinity; positivity
  have ka : √(4/5:ℝ) < affinity p q := by nlinarith [nn q, sq_sqrt (show (0:ℝ) ≤ 4/5 by norm_num),bad.1]
  have kb : √(4/5:ℝ) < affinity p r := by nlinarith [nn r, sq_sqrt (show (0:ℝ) ≤ 4/5 by norm_num),bad.2]
  have big := pow_lt_pow_left₀ (show 2*√(4/5:ℝ) < affinity p q + affinity p r by linarith)
      (by positivity) (by decide : (2:ℕ) ≠ 0)
  nlinarith only [big,upper,e,sq_sqrt (show (0:ℝ) ≤ 4/5 by norm_num)]

private lemma support (y : ℝ) : ∃ A B : ℝ, A + B*y = price y ∧
    ∀ x : ℝ, 0 ≤ x → A*(1-cos x) + B*sin x ≤ x := by
  have hp : HasDerivAt price (deriv price y) y := by
    have hh := (((((hasDerivAt_id' y).fun_pow 2).const_add 1).mul (dturn y)).div_const 2)
    exact (show DifferentiableAt ℝ price y from hh.differentiableAt).hasDerivAt
  let B := deriv price y
  have tangent (z : ℝ) : price y - B*y+B*z ≤ price z := by
    rcases lt_trichotomy y z with h|rfl|h
    · have hl := priceConvex.le_slope_of_hasDerivAt (Set.mem_univ y) (Set.mem_univ z) h hp
      rw [slope_def_field] at hl
      dsimp [B]; linarith [(le_div_iff₀ (sub_pos.mpr h)).mp hl]
    · linarith
    · have hl := priceConvex.slope_le_of_hasDerivAt (Set.mem_univ z) (Set.mem_univ y) h hp
      rw [slope_def_field] at hl
      dsimp [B]; linarith [(div_le_iff₀ (sub_pos.mpr h)).mp hl]
  refine ⟨price y-B*y,B,by ring,?_⟩
  intro x hx
  obtain ⟨e,l⟩ := trigCost x hx
  have hl := mul_le_mul_of_nonneg_left (tangent (cotan x)) (sub_nonneg.mpr (cos_le_one x))
  linarith only [hl,l,congrArg (fun w => B*w) e]

private lemma compress {M p q : ℝ} (h : budget M p q) (small : affinity p q ^ 2 ≤ 4/5) :
    attainable M := by
  obtain ⟨μ,hμ,nn,hi,hm,hf⟩ := h
  letI : IsProbabilityMeasure μ := hμ
  let a := ∫ x, cos x ∂μ
  let b := ∫ x, sin x ∂μ
  let d := 1-a
  have ball : a^2 + b^2 ≤ 4/5 := hf.trans small
  have hd : 0 < d := by dsimp [d]; nlinarith [sq_nonneg b]
  let y := b / d
  obtain ⟨A,B,eq,lower⟩ := support y
  have ci : Integrable cos μ := (integrable_const (1:ℝ)).mono'
    continuous_cos.aestronglyMeasurable (Filter.Eventually.of_forall fun x => by simpa using abs_cos_le_one x)
  have si : Integrable sin μ := (integrable_const (1:ℝ)).mono'
    continuous_sin.aestronglyMeasurable (Filter.Eventually.of_forall fun x => by simpa using abs_sin_le_one x)
  have ui : Integrable (fun x => 1-cos x) μ := (integrable_const (1:ℝ)).sub ci
  have bound := (integral_mono_ae ((ui.const_mul A).add (si.const_mul B)) hi
    (by filter_upwards [nn] with x hx using lower x hx)).trans hm
  simp only [Pi.add_apply] at bound
  rw [integral_add (ui.const_mul A) (si.const_mul B),integral_const_mul,integral_const_mul,
    integral_sub (integrable_const (1:ℝ)) ci] at bound
  have c1 : (∫ _ : ℝ, (1:ℝ) ∂μ) = 1 := by simp
  rw [c1] at bound
  change A*d+B*b ≤ M at bound
  let w := d*(1+y^2)/2
  have val : 2*d*w = d^2+b^2 := by dsimp [w,y]; field_simp
  have hu : w ≤ 1 := by
    apply le_of_mul_le_mul_left _ (show 0 < 2*d by positivity)
    rw [val]; dsimp [d]; nlinarith
  refine ⟨w,turn y,by unfold w; positivity,hu,(posTurn y).le,
    by unfold turn; linarith [neg_pi_div_two_lt_arctan y],?_,?_⟩
  · have ey : d*y=b := by dsimp [y]; field_simp
    unfold price at eq; unfold w
    linarith only [bound,congrArg (fun x => d*x) eq,congrArg (fun z => B*z) ey]
  · have ep : w*(1-cos (turn y)) = d := by
      rw [turnCos]; dsimp [w]; have hden : 0 < 1+y^2 := by positivity
      field_simp
    rw [show 2*w*(1-w)*(1-cos (turn y)) = 2*(1-w)*d by linear_combination 2*(1-w)*ep]
    dsimp [d] at val ⊢; nlinarith

private lemma witness {M p q : ℝ} (h : attainable M) (hf : 4/5 ≤ affinity p q ^ 2) :
    budget M p q := by
  obtain ⟨w,t,hw,hw1,ht,_,hm,ho⟩ := h
  have hw' := sub_nonneg.mpr hw1
  let μ := ENNReal.ofReal (1-w) • Measure.dirac (0:ℝ) + ENNReal.ofReal w • Measure.dirac t
  have good (f : ℝ → ℝ) (x a : ℝ) : Integrable f (ENNReal.ofReal a • Measure.dirac x) :=
    (integrable_dirac (by simp)).smul_measure ENNReal.ofReal_ne_top
  have eval (f : ℝ → ℝ) : (∫ x, f x ∂μ) = (1-w)*f 0 + w*f t := by
    rw [integral_add_measure (good f 0 _) (good f t _),integral_smul_measure,integral_smul_measure,
      integral_dirac,integral_dirac,ENNReal.toReal_ofReal hw,ENNReal.toReal_ofReal hw']
    rfl
  refine ⟨μ,⟨?_⟩, ?_, integrable_add_measure.mpr ⟨good _ _ _,good _ _ _⟩,?_,?_⟩
  · simp [μ,← ENNReal.ofReal_add hw' hw]
  · rw [ae_add_measure_iff]
    constructor
    · apply Measure.ae_smul_measure; simp
    · apply Measure.ae_smul_measure; simp [ht]
  · rw [eval]; simpa using hm
  · rw [eval,eval,cos_zero,sin_zero]
    apply le_trans _ (ho.trans hf)
    apply le_of_eq
    linear_combination w^2 * sin_sq_add_cos_sq t

private lemma quarter (z : ℝ) (hz : z ∈ Set.Icc (0:ℝ) 1) (he : z*(1-z) = 9/100) :
    4/5 ≤ affinity (1/2) z ^ 2 := by
  have a : √((1/2:ℝ)*(1-1/2)) = 1/2 := by
    rw [show (1/2:ℝ)*(1-1/2) = (1/2)^2 by norm_num, Real.sqrt_sq (by norm_num)]
  have b : √(9/100:ℝ) = 3/10 := by
    rw [show (9/100:ℝ) = (3/10)^2 by norm_num, Real.sqrt_sq (by norm_num)]
  rw [expandAff (by constructor <;> norm_num) hz,he,a,b]
  linarith

private lemma floorCost {M : ℝ} (h : attainable M) : 1/10 < M := by
  obtain ⟨w,t,hw,hw1,ht,_,hm,ho⟩ := h
  have one : 1-cos t ≤ t := by
    have hs := sin_le (show 0 ≤ t/2 by linarith)
    have h1 := sin_le_one (t/2)
    have c := cos_two_mul (t/2)
    rw [show 2*(t/2)=t by ring] at c
    by_cases hi : t ≤ 2
    · have hpos : 0 ≤ sin (t/2) := sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith [pi_gt_three])
      nlinarith [sin_sq_add_cos_sq (t/2)]
    · linarith [neg_one_le_cos t]
  have hwpos : 0 < w := hw.lt_of_ne (by rintro rfl; norm_num at ho)
  have tpos : 0 < t := ht.lt_of_ne (by rintro rfl; norm_num at ho)
  have price := mul_le_mul_of_nonneg_left one (show 0 ≤ 2*w*(1-w) from
    mul_nonneg (by positivity) (sub_nonneg.mpr hw1))
  nlinarith only [ho,hm,price,show 0 < w^2*t by positivity]
theorem onset (M : ℝ) : (contrast M ↔ attainable M) ∧ (contrast M → 1/10 < M) := by
  have go : contrast M → attainable M := by
    rintro ⟨p,q,r,hp,hq,hr,hd,u,v⟩
    rcases splitBound hp hq hr hd with h|h
    · exact compress u h
    · exact compress v h
  refine ⟨⟨go,?_⟩,fun h => floorCost (go h)⟩
  intro h
  refine ⟨1/2,9/10,1/10,by constructor <;> norm_num,by constructor <;> norm_num,
    by constructor <;> norm_num,by norm_num,witness h ?_,witness h ?_⟩
  all_goals exact quarter _ (by constructor <;> norm_num) (by norm_num)
end Wedge32
