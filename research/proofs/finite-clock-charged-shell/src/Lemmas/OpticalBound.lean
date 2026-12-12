import Lemmas.FlatSurvey
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
theorem opticalBound (u : Profile) (hu : ContDiff ℝ ∞ u) (hp : ∀ r, 0 < u r) (R τ : ℝ) (hR : 0 < R) (hτ : τ ∈ readings u R) : opticalClock u R ≤ τ := by
  obtain ⟨γ, h0,h1,hac,hcone⟩ := hτ
  let r (s : ℝ) := rad (γ s)
  let t (s : ℝ) := γ s 0
  let J (z : ℝ) := ∫ q in (0:ℝ)..z, (u q)^2
  have hJ (z : ℝ) : HasDerivAt J ((u z)^2) z := ((hu.continuous.pow 2).integral_hasStrictDerivAt 0 z).hasDerivAt
  have cJ : ContDiff ℝ 1 J := contDiff_one_iff_deriv.mpr ⟨fun z => (hJ z).differentiableAt, by simpa only [Pi.pow_apply, show deriv J = fun z => (u z)^2 from funext fun z => (hJ z).deriv] using (show Continuous (fun z => (u z)^2) from (hu.continuous.pow 2))⟩
  have hc (i : I) : AbsolutelyContinuousOnInterval (fun s => γ s i) 0 1 := (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : I => ℝ) i).lipschitz.comp_absolutelyContinuousOnInterval hac
  let sp : X →L[ℝ] EuclideanSpace ℝ (Fin 3) := (EuclideanSpace.equiv (Fin 3) ℝ).symm.toContinuousLinearMap.comp (ContinuousLinearMap.pi (fun i : Fin 3 => ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : I => ℝ) i.succ))
  have normL : LipschitzWith 1 (fun z : EuclideanSpace ℝ (Fin 3) => ‖z‖) := by
    rw [lipschitzWith_iff_dist_le_mul]; intro x y; simpa [Real.dist_eq,dist_eq_norm] using abs_norm_sub_norm_le x y
  have rn (x : X) : rad x = ‖sp x‖ := by simp [rad,EuclideanSpace.norm_eq,sp,Real.norm_eq_abs,sq_abs]
  have hrac : AbsolutelyContinuousOnInterval r 0 1 := by
    simpa only [r,rn,Function.comp_def] using normL.comp_absolutelyContinuousOnInterval (sp.lipschitz.comp_absolutelyContinuousOnInterval hac)
  obtain ⟨K,hLip⟩ := (cJ.locallyLipschitz.locallyLipschitzOn (s := r '' [[(0:ℝ),1]])).exists_lipschitzOnWith_of_compact (isCompact_uIcc.image_of_continuousOn hrac.continuousOn)
  have acJ := hLip.comp_absolutelyContinuousOnInterval (Set.mapsTo_image r _) hrac
  have acF := (hc 0).add acJ
  let f (s : ℝ) := t s + J (r s)
  have hF : AbsolutelyContinuousOnInterval f 0 1 := acF
  have derivnonneg : ∀ᵐ s ∂volume.restrict (Ioo (0:ℝ) 1), 0 ≤ deriv f s := by
    have hc' : ∀ᵐ s ∂volume, ∀ i : I, s ∈ [[(0:ℝ),1]] → DifferentiableAt ℝ (fun a => γ a i) s := ae_all_iff.mpr fun i => (hc i).ae_differentiableAt
    filter_upwards [hcone, ae_restrict_mem measurableSet_Ioo, ae_restrict_of_ae hc', ae_restrict_of_ae hrac.ae_differentiableAt] with s hv hs hg hr
    have hs' : s ∈ [[(0:ℝ),1]] := by rw [uIcc_of_le zero_le_one]; exact ⟨hs.1.le, hs.2.le⟩
    have hd (i : I) : HasDerivAt (fun a => γ a i) (vel γ s i) s := (hg i hs').hasDerivAt
    have hF' : deriv f s = vel γ s 0 + (u (r s))^2 * deriv r s := ((hd 0).add ((hJ (r s)).comp s (hr hs').hasDerivAt)).deriv
    rw [hF']
    by_cases hz : r s = 0
    · have hm : IsLocalMin r s := Eventually.of_forall fun y => hz ▸ Real.sqrt_nonneg _
      rw [hm.deriv_eq_zero]; simpa using hv.1
    let V := ∑ i : Fin 3, vel γ s i.succ ^ 2
    have hS (y : ℝ) : (r y)^2 = ∑ i : Fin 3, γ y i.succ ^ 2 := Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)
    have ha := (hr hs').hasDerivAt.pow 2
    have hb := HasDerivAt.fun_sum (u := (Finset.univ : Finset (Fin 3))) (fun i _ => (hd i.succ).pow 2)
    have hh := ha.unique (hb.congr_of_eventuallyEq (Eventually.of_forall hS))
    have hp' : 0 < r s := lt_of_le_of_ne (Real.sqrt_nonneg _) (Ne.symm hz)
    have hh' : r s * deriv r s = ∑ i : Fin 3, γ s i.succ * vel γ s i.succ := by
      simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, ← mul_assoc] at hh
      simp only [Fin.sum_univ_three] at hh ⊢; nlinarith [hh]
    have hCS := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun i : Fin 3 => γ s i.succ) (fun i => vel γ s i.succ)
    rw [← hh', ← hS] at hCS
    have hspeed : (deriv r s)^2 ≤ V := by apply le_of_mul_le_mul_left (a := (r s)^2) _ (sq_pos_of_pos hp'); simpa [V,mul_pow] using hCS
    have hv' : (u (r s))^4 * V ≤ (vel γ s 0)^2 := by
      have he : (u (r s))^4 * V - (vel γ s 0)^2 = (u (r s))^2 * dotG u (γ s) (vel γ s) (vel γ s) := by
        simp [dotG,g,Fin.sum_univ_four,V,Fin.sum_univ_three,← show r s = rad (γ s) from rfl]; field_simp [(hp (r s)).ne']; ring
      apply sub_nonpos.mp; rw [he]; exact mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) hv.2
    have hsq : ((u (r s))^2 * deriv r s)^2 ≤ (vel γ s 0)^2 := by
      calc _ = (u (r s))^4 * (deriv r s)^2 := by ring
           _ ≤ (u (r s))^4 * V := mul_le_mul_of_nonneg_left hspeed (by positivity)
           _ ≤ _ := hv'
    nlinarith [sq_nonneg (vel γ s 0 + (u (r s))^2 * deriv r s), hv.1, (abs_le.mp (abs_le_of_sq_le_sq hsq hv.1)).1]
  have integ := hF.integral_deriv_eq_sub
  have hInt : 0 ≤ ∫ x in (0:ℝ)..1, deriv f x := by
    rw [intervalIntegral.integral_of_le zero_le_one]; apply integral_nonneg_of_ae
    exact (ae_restrict_congr_set Ioo_ae_eq_Ioc).mp derivnonneg
  rw [integ] at hInt; apply (div_le_iff₀ (hp 0)).mpr
  simpa [f,t,r,J,h0,h1,axis,clock,rad,Fin.sum_univ_three,Real.sqrt_sq hR.le,sub_nonneg] using hInt
end
