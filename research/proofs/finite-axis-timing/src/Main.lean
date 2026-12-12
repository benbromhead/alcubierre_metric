import Mathlib

open MeasureTheory Set Real

namespace OpticalCut

noncomputable def factor (M R k u : ℝ) : ℝ :=
  if u ≤ R then 1 - k^2 * u^2 else 1 - 2*M/u

noncomputable def projected (M R k : ℝ) (q z : ℝ → ℝ) (t : ℝ) : ℝ :=
  z t / √(factor M R k (q t))

def opticalJet (M R k : ℝ) (q z : ℝ → ℝ) (t : ℝ) : Prop :=
  ∃ c s p G : ℝ, 0 ≤ q t ∧ z t = q t * c ∧ c^2 + s^2 = 1 ∧
    deriv z t = c * deriv q t + s * p ∧ 0 < G ∧
    ((q t ≤ R ∧ G ≤ 1 - k^2 * (q t)^2) ∨ (R ≤ q t ∧ G = 1 - 2*M/q t)) ∧
    (deriv q t)^2 + G * p^2 ≤ G^2

open Filter Topology

private lemma seam {M R k : ℝ} (hr : 0 < R) (hm : k^2 * R^3 = 2*M)
    {u : ℝ} (hu : R ≤ u) : factor M R k u = 1 - 2*M/u := by
  unfold factor
  split_ifs with h
  · rw [le_antisymm h hu, ← hm, pow_succ R 2, ← mul_assoc, mul_div_cancel_right₀ _ hr.ne']
  · rfl

private lemma branch {Y z F : ℝ → ℝ} {S : Set ℝ} {t d : ℝ}
    (hy : DifferentiableAt ℝ Y t) (hz : DifferentiableAt ℝ z t)
    (hf : HasDerivAt F d t) (hp : 0 < F t) (ht : t ∈ S)
    (hs : ∃ᶠ x in 𝓝[≠] t, x ∈ S) (he : ∀ x ∈ S, Y x = z x / √(F x)) :
    F t * √(F t) * deriv Y t = F t * deriv z t - z t * d / 2 := by
  have hu := uniqueDiffWithinAt_iff_accPt.mpr (accPt_iff_frequently_nhdsNE.mpr hs)
  have hr := Real.sqrt_pos_of_pos hp
  have hd := hz.hasDerivAt.fun_div (hf.sqrt hp.ne') hr.ne'
  have h1 := (hd.hasDerivWithinAt.congr he (he t ht)).derivWithin hu
  rw [hy.hasDerivAt.hasDerivWithinAt.derivWithin hu] at h1
  rw [h1, sq_sqrt hp.le]
  field_simp
  linear_combination 2 * deriv z t * Real.sq_sqrt hp.le

private lemma exterior {M R k u : ℝ} (hM : 0 < M) (hR : 2*M < R)
    (hm : k^2 * R^3 = 2*M) (hu : R ≤ u) :
    (1 - 3*M/u)^2 ≤ 1 - 2*M/u + k^2 * u^2 := by
  have hr : 0 < R := by linarith
  have hu0 := hr.trans_le hu
  have hx : 2*(M/u) ≤ k^2*u^2 := by
    rw [← mul_div_assoc, div_le_iff₀ hu0, ← hm, mul_assoc, ← pow_succ]
    gcongr
  have hx0 : 0 < M/u := by positivity
  have hx1 : M/u < 1/2 := (div_lt_iff₀ hu0).mpr (by linarith)
  rw [mul_div_assoc, mul_div_assoc]
  nlinarith

private lemma projected_bound {G A C r c s p v k z y dy : ℝ}
    (hG : 0 < G) (hga : G ≤ A) (hv : v^2 + G*p^2 ≤ G^2)
    (hc : c^2 + s^2 = 1) (hz : z = r*c) (hy : y = z / √A)
    (hC : C^2 ≤ A + k^2*r^2) (hd : A*√A*dy = C*c*v + A*s*p) :
    dy^2 ≤ 1 + (k*y)^2 := by
  have ha := hG.trans_le hga
  have hp : p^2 ≤ G := by
    apply le_of_mul_le_mul_left _ hG
    nlinarith [sq_nonneg v]
  have hw : v^2 + A*p^2 ≤ A^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hga) (sub_nonneg.mpr (hp.trans hga))]
  have ht : C^2*c^2 + A*s^2 ≤ A + (k*z)^2 := by
    calc
      _ ≤ (A + k^2*r^2)*c^2 + A*s^2 := by gcongr
      _ = A + (k*z)^2 := by rw [hz]; linear_combination A * hc
  apply le_of_mul_le_mul_left _ (show (0:ℝ) < A^3 by positivity)
  calc
    A^3 * dy^2 = (A * √A * dy)^2 := by rw [mul_pow, mul_pow, sq_sqrt ha.le]; ring
    _ = (C*c*v + A*s*p)^2 := by rw [hd]
    _ ≤ (v^2 + A*p^2) * (C^2*c^2 + A*s^2) := by
      nlinarith only [mul_nonneg ha.le (sq_nonneg (v*s - C*c*p))]
    _ ≤ A^2 * (A + (k*z)^2) := mul_le_mul hw ht (by positivity) (by positivity)
    _ = A^3 * (1 + (k*y)^2) := by
      rw [hy, mul_pow k (z / √A), div_pow, sq_sqrt ha.le]
      field_simp

private lemma differential {M R k t : ℝ} {q z : ℝ → ℝ}
    (hM : 0 < M) (hR : 2*M < R) (hm : k^2 * R^3 = 2*M)
    (q1 : DifferentiableAt ℝ q t) (z1 : DifferentiableAt ℝ z t)
    (y1 : DifferentiableAt ℝ (projected M R k q z) t) (jet : opticalJet M R k q z t) :
    (deriv (projected M R k q z) t)^2 ≤ 1 + (k * projected M R k q z t)^2 := by
  obtain ⟨c,s,p,G,_,hz,hcs,hd,hG,hmatch,hv⟩ := jet
  have hr : 0 < R := by linarith
  have ha : G ≤ factor M R k (q t) := by
    rcases hmatch with ⟨h,hg⟩|⟨h,hg⟩
    · simpa [factor,h] using hg
    · rw [seam hr hm h,hg]
  have hf : (∃ᶠ u in 𝓝[≠] t, q u ≤ R) ∨ ∃ᶠ u in 𝓝[≠] t, R ≤ q u :=
    frequently_or_distrib.mp (Eventually.of_forall fun u => le_total (q u) R).frequently
  rcases hf with hf|hf
  · have ht : q t ≤ R := by
      by_contra! ht
      exact hf ((q1.continuousAt.eventually (lt_mem_nhds ht)).filter_mono nhdsWithin_le_nhds |>.mono
        fun u hu => not_le.mpr hu)
    rw [factor, ite_eq_left ht] at ha
    have hder : HasDerivAt (fun u => 1 - k^2 * (q u)^2) (-2*k^2*q t*deriv q t) t := by
      convert (((q1.hasDerivAt.pow 2).const_mul (k^2)).const_sub 1) using 1
      norm_num
      ring
    have he := branch (S := {u | q u ≤ R}) y1 z1 hder (hG.trans_le ha) ht hf
      (fun u hu => by simp [projected, factor, show q u ≤ R from hu])
    apply projected_bound hG ha hv hcs hz (C := 1) (by simp [projected, factor, ht]) (by linarith)
    rw [he, hd, hz]; ring
  · have ht : R ≤ q t := by
      by_contra! ht
      exact hf ((q1.continuousAt.eventually (gt_mem_nhds ht)).filter_mono nhdsWithin_le_nhds |>.mono
        fun u hu => not_le.mpr hu)
    rw [seam hr hm ht] at ha
    have hqt := hr.trans_le ht
    have hder : HasDerivAt (fun u => 1 - 2*M/q u) (2*M*deriv q t/(q t)^2) t := by
      convert (((hasDerivAt_const t (2*M)).fun_div q1.hasDerivAt hqt.ne').const_sub 1) using 1
      ring
    have he := branch (S := {u | R ≤ q u}) y1 z1 hder (hG.trans_le ha) ht hf
      (fun u hu => by rw [projected, seam hr hm hu])
    apply projected_bound hG ha hv hcs hz (by rw [projected, seam hr hm ht]) (exterior hM hR hm ht)
    rw [he, hd, hz]; field_simp; ring

theorem angle_time (M R k a b h : ℝ) (q z : ℝ → ℝ)
    (hM : 0 < M) (hR : 2*M < R) (hk : 0 < k) (hmatch : k^2 * R^3 = 2*M)
    (hab : a < b) (_hh : h ∈ Ioc (0 : ℝ) 1)
    (hq : AbsolutelyContinuousOnInterval q a b)
    (hz : AbsolutelyContinuousOnInterval z a b)
    (hp : AbsolutelyContinuousOnInterval (projected M R k q z) a b)
    (hqa : q a = R) (hqb : q b = R) (hza : z a = -(R*h)) (hzb : z b = R*h)
    (hv : ∀ᵐ t ∂volume.restrict (Icc a b), opticalJet M R k q z t) :
    2 * arsinh (k * (R*h) / √(1 - 2*M/R)) / k ≤ b-a := by
  let F := fun x : ℝ => arsinh (k*x)
  have hF : LipschitzWith ⟨k,hk.le⟩ F := by
    have d := fun x : ℝ => ((hasDerivAt_id' x).const_mul k).arsinh
    apply lipschitzWith_of_nnnorm_deriv_le (fun x => (d x).differentiableAt)
    intro x
    change ‖deriv (fun y : ℝ => arsinh (k*y)) x‖ ≤ k
    rw [Real.norm_eq_abs, (d x).deriv, smul_eq_mul, mul_one, abs_of_pos (by positivity),
      inv_mul_le_iff₀ (by positivity)]
    change k ≤ _ * k
    exact le_mul_of_one_le_left hk.le (Real.one_le_sqrt.mpr (by nlinarith))
  have hu := hF.comp_absolutelyContinuousOnInterval hp
  have hle : deriv (F ∘ projected M R k q z) ≤ᵐ[volume.restrict (Icc a b)] fun _ => k := by
    filter_upwards [hv, ae_restrict_mem measurableSet_Icc, ae_restrict_of_ae hq.ae_differentiableAt,
      ae_restrict_of_ae hz.ae_differentiableAt, ae_restrict_of_ae hp.ae_differentiableAt]
        with t jet ht q1 z1 y1
    have ht1 : t ∈ uIcc a b := by rwa [uIcc_of_le hab.le]
    have hd := differential hM hR hmatch (q1 ht1) (z1 ht1) (y1 ht1) jet
    have hy := (((y1 ht1).hasDerivAt).const_mul k).arsinh
    rw [Function.comp_def, hy.deriv, smul_eq_mul, inv_mul_le_iff₀ (by positivity), mul_comm _ k]
    apply mul_le_mul_of_nonneg_left _ hk.le
    exact Real.le_sqrt_of_sq_le hd
  have h := intervalIntegral.integral_mono_ae_restrict hab.le hu.intervalIntegrable_deriv
    (intervalIntegrable_const) hle
  rw [hu.integral_deriv_eq_sub, intervalIntegral.integral_const, smul_eq_mul] at h
  have hr : 0 < R := by linarith
  simp only [Function.comp_apply, F, projected, hqa, hqb, hza, hzb, seam hr hmatch le_rfl,
    neg_div, mul_neg, ← mul_div_assoc, Real.arsinh_neg] at h
  apply (div_le_iff₀ hk).mpr
  linarith only [h]

noncomputable def axisSquared (M z : ℝ) : ℝ :=
  (1 / (1 - 2*M*z^2))^2 + M/117 * ((1-z^2) * (-66 + 329*z^2))

noncomputable def axisTime (M R : ℝ) : ℝ :=
  (∫ z in (-1:ℝ)..1, √(axisSquared M z)) + 2 * ∫ r in (1:ℝ)..R, (1 - 2*M/r)⁻¹

private noncomputable def corr (M z : ℝ) : ℝ :=
  M / 234 * ((1-z^2) * (-66 + 329*z^2)) * (1-2*M*z^2)

private lemma corr_integral (M : ℝ) :
    (∫ z in (-1:ℝ)..1, corr M z) = -(M/117 * (2/15 + 20*M)) := by
  let F := fun z : ℝ =>
    M/234 * (z*(-66) + z^3*((395+132*M)/3) - z^5*((329+790*M)/5) + z^7*(658*M/7))
  have hd : ∀ z ∈ uIcc (-1:ℝ) 1, HasDerivAt F (corr M z) z := by
    intro z _
    have i := hasDerivAt_id' z
    convert ((((i.mul_const (-66)).fun_add ((i.fun_pow 3).mul_const ((395+132*M)/3))).fun_sub
      ((i.fun_pow 5).mul_const ((329+790*M)/5))).fun_add
      ((i.fun_pow 7).mul_const (658*M/7))).const_mul (M/234) using 1
    unfold corr
    norm_num
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
    (Continuous.intervalIntegrable (by unfold corr; fun_prop) _ _)]
  dsimp [F]
  ring

private lemma axis_bounds {M z : ℝ} (hM : M ∈ Ioc (0:ℝ) (1/4)) (hz : z ∈ Icc (-1:ℝ) 1) :
    0 < 1 - 2*M*z^2 ∧ 0 < axisSquared M z ∧
    √(axisSquared M z) ≤ 1 / (1 - 2*M*z^2) + corr M z := by
  have hm := hM.1
  have hz2 : z^2 ≤ 1 := by nlinarith [hz.1, hz.2]
  have hf : 0 < 1 - 2*M*z^2 := by
    linarith only [hM.2, mul_le_mul_of_nonneg_left hz2 hm.le]
  let a := 1 / (1 - 2*M*z^2)
  let w := M/117 * ((1-z^2) * (-66 + 329*z^2))
  have ha : 1 ≤ a := (one_le_div hf).mpr (by nlinarith [mul_nonneg hm.le (sq_nonneg z)])
  have ap := zero_lt_one.trans_le ha
  have hw : -66 ≤ (1-z^2) * (-66 + 329*z^2) := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr hz2) (sq_nonneg z), sq_nonneg z]
  have hp : 0 < axisSquared M z := by
    change 0 < a^2 + w
    unfold w
    nlinarith only [ha, hM.2, mul_le_mul_of_nonneg_left hw hm.le]
  refine ⟨hf, hp, ?_⟩
  have hw' : 2*a*corr M z = w := by
    dsimp [a, w, corr]
    field_simp
    ring
  have hs : (√(axisSquared M z))^2 = a^2 + w := Real.sq_sqrt hp.le
  change √(axisSquared M z) ≤ a + corr M z
  apply le_of_mul_le_mul_left _ ap
  linarith only [hw', hs, sq_nonneg (√(axisSquared M z) - a)]

private lemma radius_cost {M R x : ℝ} (hM : M ∈ Ioc (0:ℝ) (1/4))
    (hR : 1 < R) (hx : 0 ≤ x) (hxm : x ≤ 2*M) :
    1/(1-x) + (R-1)*(1-16*M^2) ≤ R/(1-x/R) := by
  have hr : 0 < R := by linarith
  have hf : 1/2 ≤ 1-x := by linarith [hM.2]
  have hg : 1/2 ≤ R-x := by linarith
  have hf' : 0 < 1-x := by linarith
  have hg' : 0 < R-x := by linarith
  have hd : 1/4 ≤ (R-x)*(1-x) := by
    have := mul_le_mul hg hf (by norm_num) hg'.le
    linarith
  have frac : x^2 / ((R-x)*(1-x)) ≤ 16*M^2 := by
    apply (div_le_iff₀ (mul_pos hg' hf')).mpr
    linarith only [pow_le_pow_left₀ hx hxm 2, mul_le_mul_of_nonneg_left hd (sq_nonneg M)]
  have eq : R/(1-x/R) = 1/(1-x) + (R-1)*(1 - x^2/((R-x)*(1-x))) := by
    rw [show 1 - x/R = (R-x)/R by field_simp]
    field_simp
    ring
  rw [eq]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_left (sub_le_sub_left frac _) (by linarith))

private lemma leg_bounds {M r : ℝ} (hM : M ∈ Ioc (0:ℝ) (1/4)) (hr : 1 ≤ r) :
    0 < 1 - 2*M/r ∧ (1 - 2*M/r)⁻¹ ≤ 1 + 2*M + 8*M^2 := by
  have hm := hM.1
  have h : 2*M/r ≤ 2*M := (div_le_iff₀ (zero_lt_one.trans_le hr)).mpr
    (le_mul_of_one_le_right (by positivity) hr)
  have hf : 0 < 1-2*M := by linarith [hM.2]
  have h1 : 1-2*M ≤ 1-2*M/r := sub_le_sub_left h _
  refine ⟨hf.trans_le h1, ?_⟩
  rw [← one_div]
  apply (one_div_le_one_div_of_le hf h1).trans
  apply (div_le_iff₀ hf).mpr
  linarith only [mul_nonneg (sq_nonneg M) (sub_nonneg.mpr hM.2)]

private lemma asinh_ball (x : ℝ) (hp : 0 < 1-x^2) :
    HasDerivAt (fun u : ℝ => arsinh (u / √(1-u^2))) (1 / (1-x^2)) x := by
  have hs := Real.sqrt_pos_of_pos hp
  have i := hasDerivAt_id' x
  have d := (((i.fun_pow 2).const_sub 1).sqrt hp.ne')
  have e : √(1 + (x / √(1-x^2))^2) = (√(1-x^2))⁻¹ := by
    apply (Real.sqrt_eq_iff_eq_sq (by positivity) (by positivity)).mpr
    rw [div_pow, inv_pow, Real.sq_sqrt hp.le]
    field_simp
    ring
  convert (i.fun_div d hs.ne').arsinh using 1
  rw [smul_eq_mul, e, inv_inv]
  norm_num
  field_simp
  nlinarith only [Real.sq_sqrt hp.le]

private noncomputable def refSpeed (M R z : ℝ) : ℝ := R / (1 - 2*M*z^2/R)

private lemma ref_clock {M R k : ℝ} (hM : M ∈ Ioc (0:ℝ) (1/4))
    (hR : 1 < R) (hk : 0 < k) (hm : k^2 * R^3 = 2*M) :
    IntervalIntegrable (refSpeed M R) volume (-1:ℝ) 1 ∧
    (∫ z in (-1:ℝ)..1, refSpeed M R z) = 2 * arsinh (k*R / √(1 - 2*M/R)) / k := by
  have hr : 0 < R := by linarith
  have matchZ (z : ℝ) : (k*R*z)^2 = 2*M*z^2/R := by rw [← hm]; field_simp
  have hp (z) (hz : z ∈ uIcc (-1:ℝ) 1) : 0 < 1 - 2*M*z^2/R := by
    rw [uIcc_of_le (by norm_num : (-1:ℝ) ≤ 1)] at hz
    have hf := (axis_bounds hM hz).1
    have := (div_lt_iff₀ hr).mpr (show 2*M*z^2 < 1*R by linarith)
    linarith
  have int : IntervalIntegrable (refSpeed M R) volume (-1:ℝ) 1 := by
    apply ContinuousOn.intervalIntegrable
    exact continuousOn_const.div (g := fun z => 1 - 2*M*z^2/R) (by fun_prop) (fun z hz => (hp z hz).ne')
  let F := fun z : ℝ => arsinh (k*R*z / √(1-(k*R*z)^2)) / k
  have d : ∀ z ∈ uIcc (-1:ℝ) 1, HasDerivAt F (refSpeed M R z) z := by
    intro z hz
    have hb := asinh_ball (k*R*z) (by rw [matchZ]; exact hp z hz)
    have i := (hasDerivAt_id' z).const_mul (k*R)
    convert (hb.comp z i).div_const k using 1
    · rfl
    · unfold refSpeed
      rw [matchZ]
      field_simp
  refine ⟨int, ?_⟩
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt d int]
  have e : (k*R)^2 = 2*M/R := by simpa using matchZ 1
  dsimp [F]
  rw [mul_one, mul_neg_one, neg_sq, e, neg_div, Real.arsinh_neg]
  ring

theorem finite_axis_clock (M R k : ℝ) (hM : M ∈ Ioc (0:ℝ) (1/4))
    (hR : R ∈ Ioc (1:ℝ) (1+1/3510)) (hk : 0 < k) (hm : k^2 * R^3 = 2*M) :
    (∀ z ∈ Icc (-1:ℝ) 1, 0 < axisSquared M z) ∧
    IntervalIntegrable (fun z => √(axisSquared M z)) volume (-1:ℝ) 1 ∧
    IntervalIntegrable (fun r => (1 - 2*M/r)⁻¹) volume 1 R ∧
    axisTime M R + M^2/8 < 2 * arsinh (k*R / √(1 - 2*M/R)) / k ∧
    ∀ (a b : ℝ) (q z : ℝ → ℝ), a < b →
      AbsolutelyContinuousOnInterval q a b → AbsolutelyContinuousOnInterval z a b →
      AbsolutelyContinuousOnInterval (projected M R k q z) a b →
      q a = R → q b = R → z a = -R → z b = R →
      (∀ᵐ t ∂volume.restrict (Icc a b), opticalJet M R k q z t) →
      2 * arsinh (k*R / √(1 - 2*M/R)) / k ≤ b-a := by
  have half : 2*M < R := by linarith [hM.2, hR.1]
  have order : (-1:ℝ) ≤ 1 := by norm_num
  have intA : IntervalIntegrable (fun z => √(axisSquared M z)) volume (-1:ℝ) 1 := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le order]
    have ha : ContinuousOn (fun z : ℝ => 1 / (1-2*M*z^2)) (Icc (-1:ℝ) 1) :=
      continuousOn_const.div (g := fun z => 1-2*M*z^2) (by fun_prop) (fun z hz => (axis_bounds hM hz).1.ne')
    exact ((ha.pow 2).add (g := fun z => M/117 * ((1-z^2) * (-66 + 329*z^2))) (by fun_prop)).sqrt
  have intB : IntervalIntegrable (fun r => (1-2*M/r)⁻¹) volume 1 R := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le hR.1.le]
    have hr : ∀ r ∈ Icc 1 R, r ≠ 0 := fun r h => (zero_lt_one.trans_le h.1).ne'
    have cc : ContinuousOn (fun r => 1-2*M/r) (Icc 1 R) :=
      continuousOn_const.sub (continuousOn_const.div continuousOn_id hr)
    exact cc.inv₀ (fun r h => (leg_bounds hM h.1).1.ne')
  refine ⟨fun z hz => (axis_bounds hM hz).2.1, intA, intB, ?_, ?_⟩
  · have intC : IntervalIntegrable (corr M) volume (-1:ℝ) 1 :=
      Continuous.intervalIntegrable (by unfold corr; fun_prop) _ _
    obtain ⟨intRef, refEq⟩ := ref_clock hM hR.1 hk hm
    let cost := (R-1)*(1-16*M^2)
    have intCost : IntervalIntegrable (fun _ => cost) volume (-1:ℝ) 1 := intervalIntegrable_const
    have inside := intervalIntegral.integral_mono_on order intA
      ((intRef.add intC).sub intCost) (by
        intro z hz
        have hz2 : z^2 ≤ 1 := by nlinarith [hz.1, hz.2]
        have pm := hM.1
        have d := radius_cost hM hR.1 (show 0 ≤ 2*M*z^2 by positivity)
          (by nlinarith [mul_le_mul_of_nonneg_left hz2 pm.le])
        change √(axisSquared M z) ≤ refSpeed M R z + corr M z - cost
        unfold refSpeed cost
        linarith only [d, (axis_bounds hM hz).2.2])
    rw [intervalIntegral.integral_sub (intRef.add intC) intCost,
      intervalIntegral.integral_add intRef intC, intervalIntegral.integral_const,
      smul_eq_mul, corr_integral, refEq] at inside
    have legs := intervalIntegral.integral_mono_on hR.1.le intB
      (intervalIntegrable_const (c := 1+2*M+8*M^2)) (fun r hr => (leg_bounds hM hr.1).2)
    rw [intervalIntegral.integral_const, smul_eq_mul] at legs
    have pm := hM.1
    have loss := mul_le_mul_of_nonneg_left hR.2 (show 0 ≤ 4*M + 48*M^2 by positivity)
    unfold axisTime
    dsimp [cost] at inside
    linarith only [inside, legs, loss, sq_pos_of_pos pm]
  · intro a b q z hab hq hz hp hqa hqb hza hzb hv
    simpa only [mul_one] using angle_time M R k a b 1 q z hM.1 half hk hm hab
      (by norm_num [mem_Ioc]) hq hz hp hqa hqb (by simpa using hza) (by simpa using hzb) hv

end OpticalCut
