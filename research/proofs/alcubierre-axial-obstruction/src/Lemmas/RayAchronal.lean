import Lemmas.Base
import Lemmas.ACBarrier
open scoped ContDiff
open Axial MeasureTheory Set

private theorem projected_speed {B : Profile} {X : ℝ → ℝ} (h : Pulse B X) (p v : Point)
    (ht : 0 ≤ v 0) (hv : quad (metric B X) p v < 0) :
    v 1 < speed B X (p 0) (p 1) * v 0 := by
  rw [metric_square] at hv
  have hs : (v 1 - shift B X p * v 0)^2 < (v 0)^2 := by
    linarith only [hv, sq_nonneg (v 2), sq_nonneg (v 3)]
  have hb : shift B X p ≤ B (p 0, (p 1 - X (p 0))^2) := by
    refine h.anti (p 0) ?_ ?_ ?_
    · rw [mem_Ici]; positivity
    · rw [mem_Ici]; positivity
    · linarith only [sq_nonneg (p 2), sq_nonneg (p 3)]
  unfold speed
  linarith only [(abs_lt_of_sq_lt_sq' hs ht).2, mul_le_mul_of_nonneg_right hb ht]

theorem Axial.ray_achronal {B : Profile} {X x : ℝ → ℝ} (h : Pulse B X) (hx : Ray B X x)
    (hs : ContDiff ℝ ∞ x) (T : ℝ → ℝ) : Achronal (metric B X) (path x T) := by
  rintro p q C a b ha hb ⟨hab, hC, htime⟩
  let τ (s : ℝ) := C s 0
  let y (s : ℝ) := C s 1
  have ht : AbsolutelyContinuousOnInterval τ a b := hC 0
  have hy : AbsolutelyContinuousOnInterval y a b := hC 1
  have hxτ := ac_comp_smooth (hs.of_le (by simp)) ht
  have hF : ContDiff ℝ 1 (fun z : ℝ × ℝ => speed B X z.1 z.2) := by
    have hB : ContDiff ℝ 1 B := h.smooth.of_le (by simp)
    have hX : ContDiff ℝ 1 X := h.center.of_le (by simp)
    exact contDiff_const.add (hB.comp (contDiff_fst.prodMk
      ((contDiff_snd.sub (hX.comp contDiff_fst)).pow 2)))
  have cx := isCompact_uIcc.image_of_continuousOn (ht.continuousOn.prodMk hxτ.continuousOn)
  have cy := isCompact_uIcc.image_of_continuousOn (ht.continuousOn.prodMk hy.continuousOn)
  obtain ⟨K, hK⟩ := compact_lipschitz hF (cx.union cy)
  refine ac_barrier hab K.coe_nonneg (hxτ.sub hy) ht ?_ ?_ ?_
  · filter_upwards [htime, ae_restrict_mem measurableSet_Icc,
      ae_restrict_of_ae ht.ae_differentiableAt, ae_restrict_of_ae hy.ae_differentiableAt]
      with s hcone hsab dτ dy
    have hm : s ∈ uIcc a b := by rwa [uIcc_of_le hab.le]
    have ht0 : 0 ≤ deriv τ s := hcone.1
    have hproj : deriv y s < speed B X (τ s) (y s) * deriv τ s :=
      projected_speed h (C s) (vel C s) hcone.1 hcone.2
    have hdist := hK.dist_le_mul _ (Or.inl (mem_image_of_mem _ hm)) _ (Or.inr (mem_image_of_mem _ hm))
    have hbound : |speed B X (τ s) (x (τ s)) - speed B X (τ s) (y s)| ≤
        (K : ℝ) * |x (τ s) - y s| := by
      simpa only [Function.comp_apply, Prod.dist_eq, dist_self, Real.dist_eq,
        max_eq_right (abs_nonneg (x (τ s) - y s))] using hdist
    refine ⟨ht0, ?_⟩
    rw [(((hx (τ s)).comp s (dτ hm).hasDerivAt).sub (dy hm).hasDerivAt).deriv,
      Pi.sub_apply, Function.comp_apply]
    linarith only [hproj, mul_le_mul_of_nonneg_right (abs_le.mp hbound).1 ht0]
  · simp [τ, y, ha, path, axis]
  · simp [τ, y, hb, path, axis]
