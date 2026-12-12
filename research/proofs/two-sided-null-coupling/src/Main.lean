import Mathlib

open MeasureTheory Set

namespace NullCoupling

/-- Data along a two-sided affine parameter line. In the intended application
R is null Ricci curvature, F the positive coupling and K the residual FR − F″. -/
structure Ray (F D A R K : ℝ → ℝ) : Prop where
  pos : ∀ t, 0 < F t
  first : ∀ t, HasDerivAt F (D t) t
  second : ∀ t, HasDerivAt D (A t) t
  field : ∀ t, F t * R t = K t + A t
  sign : ∀ t, R t ≤ 0
  strict : ∃ t, R t < 0

private theorem linear_tail (f d a : ℝ → ℝ)
    (hf : ∀ t, HasDerivAt f (d t) t) (hd : ∀ t, HasDerivAt d (a t) t)
    (ha : ∀ t, 0 ≤ a t) (hs : ∃ t, 0 < a t) :
    ∃ σ m T : ℝ, (σ = 1 ∨ σ = -1) ∧ 0 < m ∧ 1 ≤ T ∧ ∀ t ≥ T, m*t ≤ f (σ*t) := by
  have hm : Monotone d := monotone_of_hasDerivAt_nonneg hd ha
  have hc : Continuous f := continuous_iff_continuousAt.mpr fun x => (hf x).continuousAt
  have hn : ∃ x, d x ≠ 0 := by
    by_contra! hz
    obtain ⟨x,hx⟩ := hs
    have h := hd x
    rw [show d = fun _ => 0 from funext hz] at h
    exact hx.ne' (h.unique (hasDerivAt_const x 0))
  obtain ⟨x,hx⟩ := hn
  have support (y : ℝ) : f x + d x * (y-x) ≤ f y := by
    rcases lt_trichotomy x y with h|h|h
    · obtain ⟨z,hz,eq⟩ := exists_hasDerivAt_eq_slope f d h hc.continuousOn (fun t _ => hf t)
      have hle := hm hz.1.le
      rw [eq] at hle
      linarith [(le_div_iff₀ (sub_pos.mpr h)).mp hle]
    · simp [h]
    · obtain ⟨z,hz,eq⟩ := exists_hasDerivAt_eq_slope f d h hc.continuousOn (fun t _ => hf t)
      have hle := hm hz.2.le
      rw [eq] at hle
      linarith [(div_le_iff₀ (sub_pos.mpr h)).mp hle]
  have hor : ∃ σ : ℝ, (σ = 1 ∨ σ = -1) ∧ 0 < d x * σ := by
    rcases lt_or_gt_of_ne hx with h|h
    · exact ⟨-1, Or.inr rfl, by simpa using neg_pos.mpr h⟩
    · exact ⟨1, Or.inl rfl, by simpa using h⟩
  obtain ⟨σ,hσ,hp⟩ := hor
  let m := d x * σ / 2
  have hm' : 0 < m := half_pos hp
  refine ⟨σ, m, max 1 ((d x*x - f x)/m), hσ, hm', le_max_left _ _, ?_⟩
  intro t ht
  have hle := (div_le_iff₀ hm').mp (le_trans (le_max_right _ _) ht)
  unfold m at hle ⊢
  linarith [support (σ*t)]

/-- Strict negativity somewhere on a nonpositive line forces K negative
somewhere. If the conformal null-convergence numerator is nonnegative,
at least one tail has finite transformed affine length and inverse-square
or faster decay of F. No endpoint regularity of F is assumed. -/
theorem complete_ray (F D A R K : ℝ → ℝ) (h : Ray F D A R K) :
    (∃ t, K t < 0) ∧
    ((∀ t, 0 ≤ 2 * F t * K t + 3 * D t ^ 2) →
      ∃ σ C T : ℝ, (σ = 1 ∨ σ = -1) ∧ 0 < C ∧ 1 ≤ T ∧
        (∀ t ≥ T, F (σ * t) ≤ C / t ^ 2) ∧
        IntegrableOn (fun t => F (σ * t)) (Ici T)) := by
  obtain ⟨x,hx⟩ := h.strict
  constructor
  · by_contra! hk
    have ha (t : ℝ) : 0 ≤ (-A) t := by
      change 0 ≤ - A t
      linarith [h.field t, hk t, mul_nonpos_of_nonneg_of_nonpos (h.pos t).le (h.sign t)]
    have hs : 0 < (-A) x := by
      change 0 < - A x
      linarith [h.field x, hk x, mul_neg_of_pos_of_neg (h.pos x) hx]
    obtain ⟨σ,m,T,_,hm,hT,hl⟩ := linear_tail (-F) (-D) (-A)
      (fun t => (h.first t).neg) (fun t => (h.second t).neg) ha ⟨x,hs⟩
    have hb := hl T le_rfl
    change m*T ≤ -F (σ*T) at hb
    exact (not_lt_of_ge hb) ((neg_neg_of_pos (h.pos _)).trans
      (mul_pos hm (lt_of_lt_of_le zero_lt_one hT)))
  · intro health
    let u (t : ℝ) := 1 / Real.sqrt (F t)
    let v (t : ℝ) := -D t / (2 * Real.sqrt (F t) ^ 3)
    let a (t : ℝ) := (3 * D t ^ 2 - 2 * Real.sqrt (F t) ^ 2 * A t) /
      (4 * Real.sqrt (F t) ^ 5)
    have hu (t : ℝ) : HasDerivAt u (v t) t := by
      have hp := Real.sqrt_pos.mpr (h.pos t)
      have hd := (h.first t).sqrt (h.pos t).ne'
      convert (hasDerivAt_const t (1:ℝ)).div hd hp.ne' using 1
      unfold v
      field_simp
      ring
    have hv (t : ℝ) : HasDerivAt v (a t) t := by
      have hp := Real.sqrt_pos.mpr (h.pos t)
      have hd := (h.first t).sqrt (h.pos t).ne'
      have hd' := (hd.pow 3).const_mul 2
      convert (h.second t).neg.div hd' (by simp only [Pi.pow_apply]; positivity) using 1
      norm_num [a, Pi.pow_apply, Pi.neg_apply]
      field_simp
      ring
    have ha (t : ℝ) : 0 ≤ a t := by
      unfold a
      apply div_nonneg _ (by positivity)
      rw [Real.sq_sqrt (h.pos t).le]
      have hm := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg (F t)) (h.sign t)
      linarith [health t, congrArg (fun z => 2 * F t * z) (h.field t)]
    have hs : 0 < a x := by
      have hp := Real.sqrt_pos.mpr (h.pos x)
      unfold a
      apply div_pos _ (by positivity)
      rw [Real.sq_sqrt (h.pos x).le]
      have hm := mul_neg_of_pos_of_neg (pow_pos (h.pos x) 2) hx
      linarith [health x, congrArg (fun z => 2 * F x * z) (h.field x)]
    obtain ⟨σ,m,T,hσ,hm,hT,hl⟩ := linear_tail u v a hu hv ha ⟨x,hs⟩
    have hT' := lt_of_lt_of_le zero_lt_one hT
    let C := 1 / m ^ 2
    have hC : 0 < C := by unfold C; positivity
    have hb (t : ℝ) (ht : T ≤ t) : F (σ*t) ≤ C / t ^ 2 := by
      have ht' := hT'.trans_le ht
      have hp := Real.sqrt_pos.mpr (h.pos (σ*t))
      have he := (le_div_iff₀ hp).mp (hl t ht)
      have he' := pow_le_pow_left₀ (by positivity) he 2
      rw [mul_pow, Real.sq_sqrt (h.pos _).le, mul_pow, one_pow] at he'
      unfold C
      rw [le_div_iff₀ (pow_pos ht' 2), le_div_iff₀ (pow_pos hm 2)]
      linarith
    refine ⟨σ,C,T,hσ,hC,hT,hb,?_⟩
    have hi : IntegrableOn (fun t : ℝ => t ^ (-(2:ℝ))) (Ici T) :=
      (integrableOn_Ici_iff_integrableOn_Ioi).mpr (integrableOn_Ioi_rpow_of_lt (by norm_num) hT')
    have hf : Continuous F := continuous_iff_continuousAt.mpr fun t => (h.first t).continuousAt
    have hc : Continuous (fun t => F (σ*t)) := hf.comp (continuous_const.mul continuous_id)
    apply Integrable.mono (Integrable.const_mul hi C) hc.aestronglyMeasurable
    filter_upwards [ae_restrict_mem measurableSet_Ici] with t ht
    have ht' : 0 < t := hT'.trans_le ht
    rw [Real.norm_eq_abs, Real.norm_eq_abs, Real.rpow_neg ht'.le, Real.rpow_two,
      abs_of_pos (h.pos _), abs_of_pos (by positivity), ← div_eq_mul_inv]
    exact hb t ht

end NullCoupling
