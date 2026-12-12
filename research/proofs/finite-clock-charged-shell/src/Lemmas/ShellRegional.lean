import Lemmas.ShellProfile
open Set Filter MeasureTheory FiniteMatterClock ShellCalc
open scoped BigOperators Interval ContDiff Topology
noncomputable section
namespace ShellCalc
theorem radSqSmooth : ContDiff ℝ ∞ (fun x : X => ∑ i : Fin 3, x i.succ ^ 2) := by
  simp only [Fin.sum_univ_three]; fun_prop

theorem radCont : Continuous rad := radSqSmooth.continuous.sqrt

theorem radSmooth {x : X} (hx : 0 < rad x) : ContDiffAt ℝ ∞ rad x :=
  radSqSmooth.contDiffAt.sqrt (Real.sqrt_pos.mp hx).ne'

theorem densityLeft {r : ℝ} (h : r ≤ 1) : starDensity r = 0 := by simp [starDensity,h]
theorem densityEq (r : ℝ) : starDensity r = bump r / (4 * Real.pi * Z * r^2 * (starU r)^3) := by
  by_cases h : r ≤ 1 <;> simp [starDensity,h,bumpLeft]
end ShellCalc

theorem shellRegional : ContDiff ℝ ∞ (fun x : X => starU (rad x)) ∧ ContDiff ℝ ∞ (fun x : X => starDensity (rad x)) ∧ (∀ r ≥ 0, 0 ≤ starDensity r) ∧ (∀ r ≤ 1, starDensity r = 0) ∧ (∀ r ∈ Ioo 1 2, 0 < starDensity r) ∧ (∀ r ≥ 2, starDensity r = 0) ∧ Tendsto starU atTop (𝓝 1) ∧ (∫ r in (0:ℝ)..2, 4 * Real.pi * r^2 * (starU r)^3 * starDensity r) = 1 := by
  obtain ⟨hU,h1,_,_,hcore,hext⟩ := shellProfile
  have hp (r : ℝ) : 0 < starU r := lt_of_lt_of_le zero_lt_one (h1 r)
  have hZ := shellNormalization
  have hlocal (x : X) (hx : rad x < 1) : ∀ᶠ y in 𝓝 x, rad y < 1 := radCont.continuousAt.eventually_lt continuousAt_const hx
  refine ⟨?_,?_,?_,fun r h => densityLeft h,?_,?_,?_,?_⟩
  · apply contDiff_iff_contDiffAt.mpr; intro x
    by_cases hx : rad x < 1
    · apply (contDiffAt_const (c := starU 0)).congr_of_eventuallyEq; filter_upwards [hlocal x hx] with y hy; exact hcore _ hy.le
    · exact hU.contDiffAt.comp x (radSmooth (by linarith))
  · apply contDiff_iff_contDiffAt.mpr; intro x
    by_cases hx : rad x < 1
    · apply (contDiffAt_const (c := (0:ℝ))).congr_of_eventuallyEq; filter_upwards [hlocal x hx] with y hy; exact densityLeft hy.le
    · have hrad : 0 < rad x := by linarith
      have hD : ContDiffAt ℝ ∞ starDensity (rad x) := by
        apply ContDiffAt.congr_of_eventuallyEq _ (Eventually.of_forall densityEq)
        exact bumpSmooth.contDiffAt.div ((contDiffAt_const.mul (contDiffAt_id.pow 2)).mul (hU.contDiffAt.pow 3)) (by dsimp; positivity [hp (rad x), Real.pi_pos])
      exact hD.comp x (radSmooth hrad)
  · intro r _; rw [densityEq]; exact div_nonneg (mul_nonneg (Real.smoothTransition.nonneg _) (Real.smoothTransition.nonneg _)) (by positivity [hp r, Real.pi_pos])
  · intro r hr; have h : 0 < r := by linarith [hr.1]
    rw [densityEq]; exact div_pos (bumpPos hr) (by positivity [hp r, Real.pi_pos])
  · intro r hr; simp [densityEq,bumpRight hr]
  · have ht : Tendsto (fun x : ℝ => 1 + x⁻¹) atTop (𝓝 1) := by simpa using (tendsto_const_nhds (x := (1:ℝ))).add (tendsto_inv_atTop_zero (𝕜 := ℝ))
    apply ht.congr'; filter_upwards [eventually_ge_atTop (2:ℝ)] with x hx; simpa [one_div] using (hext x hx).symm
  · have he (r : ℝ) : 4 * Real.pi * r^2 * (starU r)^3 * starDensity r = bump r / Z := by
      by_cases h : r ≤ 1
      · simp [densityLeft h,bumpLeft h]
      · have hr : r ≠ 0 := by linarith
        rw [densityEq]; field_simp [hr, Real.pi_ne_zero, (hp r).ne', hZ.ne']
    simp_rw [he]; rw [intervalIntegral.integral_div]
    have h := intervalIntegral.integral_add_adjacent_intervals (bumpSmooth.continuous.intervalIntegrable (μ := volume) 0 1) (bumpSmooth.continuous.intervalIntegrable 1 2)
    rw [intervalIntegral.integral_congr (a := 0) (b := 1) (g := fun _ => (0:ℝ)) (by intro x hx; exact bumpLeft ((uIcc_of_le (by norm_num : (0:ℝ) ≤ 1)) ▸ hx).2)] at h
    simp only [intervalIntegral.integral_zero,zero_add] at h; rw [← h]
    change enclosed 2 = 1
    exact massRight le_rfl
end
