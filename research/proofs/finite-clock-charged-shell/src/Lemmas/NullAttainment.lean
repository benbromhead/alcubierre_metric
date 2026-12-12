import Lemmas.FlatSurvey
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
theorem nullAttainment (u : Profile) (hu : ContDiff ℝ ∞ u) (hp : ∀ r, 0 < u r) (R : ℝ) (hR : 0 < R) : ∃ γ : ℝ → X, γ 0 = axis 0 R ∧ γ 1 = clock u (opticalClock u R) ∧ FutureCausal u γ ∧ ∀ s ∈ Ioo (0:ℝ) 1, 0 < vel γ s 0 ∧ dotG u (γ s) (vel γ s) (vel γ s) = 0 := by
  let J (z : ℝ) := ∫ q in (0:ℝ)..z, (u q)^2
  have hJ (z : ℝ) : HasDerivAt J ((u z)^2) z := ((hu.continuous.pow 2).integral_hasStrictDerivAt 0 z).hasDerivAt
  have cJ : ContDiff ℝ ∞ J := contDiff_infty_iff_deriv.mpr ⟨fun z => (hJ z).differentiableAt, by simpa only [show deriv J = fun z => (u z)^2 from funext fun z => (hJ z).deriv] using hu.pow 2⟩
  let a (s : ℝ) := R*(1-s)
  let γ (s : ℝ) := axis (J R-J (a s)) (a s)
  have ca : ContDiff ℝ ∞ a := by dsimp [a]; fun_prop
  have cg : ContDiff ℝ ∞ γ := by
    rw [contDiff_pi]; intro i; fin_cases i <;> simp [γ,axis] <;> first | exact contDiff_const | exact ca | exact contDiff_const.sub (cJ.comp ca)
  have ac : AbsolutelyContinuousOnInterval γ 0 1 := by
    obtain ⟨K,hK⟩ := (cg.of_le (by simp : (1:ℕ∞ω) ≤ ∞)).locallyLipschitz.locallyLipschitzOn (s := [[(0:ℝ),1]]) |>.exists_lipschitzOnWith_of_compact isCompact_uIcc
    exact hK.absolutelyContinuousOnInterval
  have da (s : ℝ) : HasDerivAt a (-R) s := by simpa [a] using (((hasDerivAt_id s).const_sub 1).const_mul R)
  have dt (s : ℝ) : HasDerivAt (fun s => J R-J (a s)) (R*(u (a s))^2) s := by
    convert (((hJ (a s)).comp s (da s)).const_sub (J R)) using 1 <;> first | rfl | ring
  have vv (s : ℝ) : vel γ s = axis (R*(u (a s))^2) (-R) := by
    ext i; fin_cases i <;> simp [vel, γ,axis,(dt s).deriv,(da s).deriv]
  have point (s : ℝ) (hs : s ∈ Ioo 0 1) : 0 < vel γ s 0 ∧ dotG u (γ s) (vel γ s) (vel γ s) = 0 := by
    have ha : 0 ≤ a s := mul_nonneg hR.le (sub_nonneg.mpr hs.2.le)
    have hr : rad (γ s) = a s := by simp [γ,rad,axis,Fin.sum_univ_three,Real.sqrt_sq ha]
    rw [vv]; constructor
    · exact mul_pos hR (sq_pos_of_pos (hp _))
    · simp [dotG,g,Fin.sum_univ_four,axis,hr]; field_simp [(hp (a s)).ne']; ring
  refine ⟨γ,?_,?_,⟨ac,?_⟩,point⟩
  · simp [γ,a]
  · simp [γ,a,J,clock,opticalClock,(hp 0).ne']
  · filter_upwards [ae_restrict_mem measurableSet_Ioo] with s hs; exact ⟨(point s hs).1.le,(point s hs).2.le⟩
end
