import Lemmas.ShellNormalization
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
namespace ShellCalc
theorem bumpSmooth : ContDiff ℝ ∞ bump := (Real.smoothTransition.contDiff.comp (contDiff_id.sub contDiff_const)).mul (Real.smoothTransition.contDiff.comp (contDiff_const.sub contDiff_id))
theorem bumpLeft {r : ℝ} (h : r ≤ 1) : bump r = 0 := by simp [bump, Real.smoothTransition.zero_of_nonpos (show r-1 ≤ 0 by linarith)]
theorem bumpRight {r : ℝ} (h : 2 ≤ r) : bump r = 0 := by simp [bump, Real.smoothTransition.zero_of_nonpos (show 2-r ≤ 0 by linarith)]
theorem bumpPos {r : ℝ} (h : r ∈ Ioo 1 2) : 0 < bump r := mul_pos (Real.smoothTransition.pos_of_pos (sub_pos.mpr h.1)) (Real.smoothTransition.pos_of_pos (sub_pos.mpr h.2))
theorem massDer (r : ℝ) : HasDerivAt enclosed (bump r / Z) r := ((bumpSmooth.continuous.integral_hasStrictDerivAt 1 r).hasDerivAt.div_const Z)
theorem massSmooth : ContDiff ℝ ∞ enclosed := contDiff_infty_iff_deriv.mpr ⟨fun x => (massDer x).differentiableAt, by rw [show deriv enclosed = fun r => bump r / Z from funext fun r => (massDer r).deriv]; exact bumpSmooth.div_const _⟩
theorem massLeft {r : ℝ} (h : r ≤ 1) : enclosed r = 0 := by
  unfold enclosed
  rw [intervalIntegral.integral_congr (g := fun _ => (0:ℝ)) (by intro x hx; rw [uIcc_of_ge h] at hx; exact bumpLeft hx.2)]
  simp
theorem massRight {r : ℝ} (h : 2 ≤ r) : enclosed r = 1 := by
  have e := intervalIntegral.integral_add_adjacent_intervals (bumpSmooth.continuous.intervalIntegrable (μ := volume) 1 2) (bumpSmooth.continuous.intervalIntegrable 2 r)
  rw [intervalIntegral.integral_congr (a := 2) (b := r) (g := fun _ => (0:ℝ)) (by intro x hx; rw [uIcc_of_le h] at hx; exact bumpRight hx.1)] at e
  simp only [intervalIntegral.integral_zero, add_zero] at e
  rw [enclosed, ← e]; exact div_self shellNormalization.ne'
theorem massPos {r : ℝ} (h : 1 < r) : 0 < enclosed r := by
  by_cases h' : 2 ≤ r
  · rw [massRight h']; norm_num
  exact div_pos (intervalIntegral.intervalIntegral_pos_of_pos_on (bumpSmooth.continuous.intervalIntegrable 1 r) (fun x hx => bumpPos ⟨hx.1, lt_trans hx.2 (lt_of_not_ge h')⟩) h) shellNormalization
def H (r : ℝ) : ℝ := if r ≤ 1 then 0 else enclosed r / r^2
theorem H_eq (r : ℝ) : H r = enclosed r / r^2 := by by_cases h : r ≤ 1 <;> simp [H,h,massLeft]
theorem H_smooth : ContDiff ℝ ∞ H := by
  apply contDiff_iff_contDiffAt.mpr; intro r
  by_cases h : r < 1
  · apply (contDiffAt_const (c := (0:ℝ))).congr_of_eventuallyEq; filter_upwards [gt_mem_nhds h] with t ht; simp [H,ht.le]
  · apply (massSmooth.contDiffAt.div (contDiffAt_id.pow 2) (by dsimp; exact pow_ne_zero 2 (by linarith : r ≠ 0) : r^2 ≠ 0)).congr_of_eventuallyEq; exact Eventually.of_forall H_eq
theorem U_der (r : ℝ) : HasDerivAt starU (-H r) r := by
  change HasDerivAt (fun x => 3/2 + ∫ s in x..2, H s) (-H r) r
  simp_rw [intervalIntegral.integral_symm (2:ℝ) _]
  exact (((H_smooth.continuous.integral_hasStrictDerivAt 2 r).hasDerivAt.neg).const_add (3/2:ℝ))
end ShellCalc
open ShellCalc
theorem shellProfile : ContDiff ℝ ∞ starU ∧ (∀ r, 1 ≤ starU r) ∧ Antitone starU ∧ (∀ r > 1, starU r < starU 0) ∧ (∀ r ≤ 1, starU r = starU 0) ∧ (∀ r ≥ 2, starU r = 1 + 1/r) := by
  have smooth : ContDiff ℝ ∞ starU := contDiff_infty_iff_deriv.mpr ⟨fun r => (U_der r).differentiableAt, by rw [show deriv starU = fun r => -H r from funext fun r => (U_der r).deriv]; exact H_smooth.neg⟩
  have anti : Antitone starU := antitone_of_deriv_nonpos (fun r => (U_der r).differentiableAt) (by intro r; rw [(U_der r).deriv, neg_nonpos,H]; split_ifs with h; exact le_rfl; exact div_nonneg (massPos (lt_of_not_ge h)).le (sq_nonneg _))
  have core : ∀ r ≤ 1, starU r = starU 1 := by
    intro r hr
    have e := intervalIntegral.integral_add_adjacent_intervals (H_smooth.continuous.intervalIntegrable (μ := volume) r 1) (H_smooth.continuous.intervalIntegrable (μ := volume) 1 2)
    rw [intervalIntegral.integral_congr (a := r) (b := 1) (g := fun _ => (0:ℝ)) (by intro x hx; rw [uIcc_of_le hr] at hx; simp [H,hx.2])] at e
    simp only [intervalIntegral.integral_zero,zero_add] at e; exact congrArg (fun t : ℝ => 3/2 + t) e.symm
  have extU : ∀ r ≥ 2, starU r = 1 + 1/r := by
    intro r hr
    have e := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := r) (b := 2) (f := fun s : ℝ => -(1/s)) (f' := H) (by
      intro t ht; rw [uIcc_of_ge hr] at ht; have hp : 0 < t := by linarith [ht.1]
      rw [H_eq, massRight ht.1]; convert (((hasDerivAt_const t (1:ℝ)).div (hasDerivAt_id t) hp.ne').neg) using 1 <;> first | rfl | (simp only [id_eq]; ring)) (H_smooth.continuous.intervalIntegrable r 2)
    change 3/2 + (∫ s in r..2, H s) = _; rw [e]; ring
  refine ⟨smooth, ?_, anti, ?_, fun r hr => (core r hr).trans (core 0 (by norm_num)).symm, extU⟩
  · intro r; by_cases h : 2 ≤ r
    · rw [extU r h]; exact le_add_of_nonneg_right (div_nonneg zero_le_one (by linarith))
    · have := anti (le_of_not_ge h); rw [extU 2 le_rfl] at this; linarith
  · intro r hr; rw [core 0 (by norm_num)]
    apply strictAntiOn_of_deriv_neg (convex_Ici (1:ℝ)) smooth.continuous.continuousOn _ (show (1:ℝ) ∈ Ici 1 from Set.mem_Ici.mpr le_rfl) (show r ∈ Ici 1 from Set.mem_Ici.mpr hr.le) hr
    intro t ht; rw [interior_Ici] at ht; have h : 1 < t := ht; rw [(U_der _).deriv, neg_lt_zero, H, if_neg (not_le.mpr h)]; exact div_pos (massPos h) (sq_pos_of_pos (by linarith))
end
