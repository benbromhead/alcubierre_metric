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
    (hab : a < b) (hh : h ∈ Ioc (0 : ℝ) 1)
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

end OpticalCut
