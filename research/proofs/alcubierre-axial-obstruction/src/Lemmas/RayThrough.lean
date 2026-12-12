import Lemmas.Base
open Axial Set Metric
open scoped ContDiff NNReal

private theorem bounded_flow {F : ℝ → ℝ → ℝ} (hf : ContDiff ℝ ∞ (Function.uncurry F))
    {a b t : ℝ} (ht : t ∈ Icc a b) (z : ℝ) (L : ℝ≥0)
    (hb : ∀ s ∈ Icc a b, ∀ u, ‖F s u‖ ≤ L)
    (hout : ∀ s ∉ Icc a b, ∀ u, F s u = 1) :
    ∃ x : ℝ → ℝ, x t = z ∧ ∀ s, HasDerivAt x (F s (x s)) s := by
  let r : ℝ≥0 := ⟨L * max (b-t) (t-a), mul_nonneg L.coe_nonneg
    ((sub_nonneg.mpr ht.2).trans (le_max_left _ _))⟩
  obtain ⟨K, hK⟩ := hf.contDiffOn.exists_lipschitzOnWith (by simp)
    ((convex_Icc a b).prod (convex_closedBall z (r : ℝ)))
    (isCompact_Icc.prod (isCompact_closedBall z _))
  have pic : IsPicardLindelof F (⟨t,ht⟩ : Icc a b) z r 0 L K := by
    constructor
    · intro s hs
      apply LipschitzOnWith.of_dist_le_mul
      intro u hu v hv
      simpa [Prod.dist_eq, max_eq_right dist_nonneg] using
        hK.dist_le_mul (s,u) ⟨hs,hu⟩ (s,v) ⟨hs,hv⟩
    · intro u _
      exact (hf.continuous.comp (continuous_id.prodMk (continuous_const (y := u)))).continuousOn
    · exact fun s hs u _ => hb s hs u
    · rw [NNReal.coe_zero, sub_zero]
      exact le_rfl
  obtain ⟨α, hαt, hα⟩ := pic.exists_eq_forall_mem_Icc_hasDerivWithinAt₀
  have cα : ContinuousOn α (Icc a b) := fun s hs => (hα s hs).continuousWithinAt
  have hab := ht.1.trans ht.2
  let g := fun s => F s (α (projIcc a b hab s))
  have cg : Continuous g := hf.continuous.comp (continuous_id.prodMk
    (cα.comp_continuous (continuous_subtype_val.comp continuous_projIcc)
      (fun s => (projIcc a b hab s).property)))
  let x := fun s => z + ∫ q in t..s, g q
  have dx (s) : HasDerivAt x (g s) s :=
    (intervalIntegral.integral_hasDerivAt_right (cg.intervalIntegrable t s)
      (cg.stronglyMeasurableAtFilter _ _) cg.continuousAt).const_add z
  have xt : x t = z := by simp [x]
  have dz : ∀ s ∈ Icc a b, HasDerivWithinAt (fun q => x q - α q) 0 (Icc a b) s := by
    intro s hs
    have eq : g s = F s (α s) := by simp [g, projIcc_of_mem hab hs]
    have d := (dx s).hasDerivWithinAt.sub (hα s hs)
    rw [eq, sub_self] at d
    exact d
  refine ⟨x, xt, fun s => ?_⟩
  suffices eq : g s = F s (x s) by rw [← eq]; exact dx s
  by_cases hs : s ∈ Icc a b
  · have h0 := (convex_Icc a b).norm_image_sub_le_of_norm_hasDerivWithin_le
      (f' := fun _ => (0 : ℝ)) (C := 0) dz (by simp) ht hs
    change α t = z at hαt
    have ex : x s = α s := by simpa [xt, hαt, sub_eq_zero] using h0
    simp [g, projIcc_of_mem hab hs, ex]
  · exact (hout s hs _).trans (hout s hs _).symm

theorem Axial.ray_through {B : Profile} {X : ℝ → ℝ} (h : Pulse B X) (t z : ℝ) :
    ∃ x : ℝ → ℝ, x t = z ∧ Ray B X x := by
  obtain ⟨R,hR,cut⟩ := h.finite
  let A := R + |t|
  have ht : t ∈ Icc (-A) A := abs_le.mp (le_add_of_nonneg_left hR.le)
  have c : Continuous (fun s => 1 + B (s,0)) :=
    continuous_const.add (h.smooth.continuous.comp (continuous_id.prodMk continuous_const))
  obtain ⟨L,hL⟩ := (isCompact_Icc (a := -A) (b := A)).exists_bound_of_continuousOn c.continuousOn
  have hf : ContDiff ℝ ∞ (Function.uncurry (speed B X)) :=
    contDiff_const.add (h.smooth.comp (contDiff_fst.prodMk
      ((contDiff_snd.sub (h.center.comp contDiff_fst)).pow 2)))
  apply bounded_flow hf ht z ⟨L, (norm_nonneg _).trans (hL t ht)⟩
  · intro s hs u
    refine le_trans ?_ (hL s hs)
    simp only [speed, Real.norm_eq_abs]
    rw [abs_of_nonneg (add_nonneg zero_le_one (h.nonneg _ _ (sq_nonneg _)))]
    have hn := sq_nonneg (u - X s)
    exact (add_le_add_right (h.anti s (mem_Ici.mpr le_rfl) (mem_Ici.mpr hn) hn) _).trans (le_abs_self _)
  · intro s hs u
    have hRs : R ≤ |s| := (le_add_of_nonneg_right (abs_nonneg t)).trans
      (lt_of_not_ge (mt abs_le.mp hs)).le
    simp [speed, cut s hRs _ (sq_nonneg _)]
