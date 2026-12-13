import Mathlib
open MeasureTheory Filter Topology Real
namespace Null30

noncomputable def flux (α : ℝ) (f v : ℝ → ℝ) (x : ℝ) := exp (-2*α*f x) * v x
noncomputable def energy (α : ℝ) (f v : ℝ → ℝ) (x : ℝ) := exp (-2*α*f x) * (v x)^2
noncomputable def jordan (α : ℝ) (f v w : ℝ → ℝ) (x : ℝ) :=
  exp (-2*α*f x) * (2*(v x)^2 - 2*α*w x + 2*α^2*(v x)^2)

theorem averaged (α : ℝ) (f v w : ℝ → ℝ) (hα : 1 < α^2)
    (hf : ∀ x, HasDerivAt f (v x) x) (hv : ∀ x, HasDerivAt v (w x) x) (hw : Continuous w)
    (hl : Tendsto (flux α f v) atBot (𝓝 0)) (hr : Tendsto (flux α f v) atTop (𝓝 0))
    (he : Integrable (energy α f v)) (hn : ∃ x, v x ≠ 0) :
    let I := 2*(1-α^2) * ∫ x, energy α f v x
    Tendsto (fun p : ℝ × ℝ => ∫ x in p.1..p.2, jordan α f v w x)
      (atBot ×ˢ atTop) (𝓝 I) ∧ I < 0 ∧
      ∃ a b R : ℝ, a < b ∧ 0 < R ∧ 4/R < ∫ x in a..b, 2*(v x)^2 := by
  have cf : Continuous f := continuous_iff_continuousAt.mpr fun x => (hf x).continuousAt
  have cv : Continuous v := continuous_iff_continuousAt.mpr fun x => (hv x).continuousAt
  have ce : Continuous (energy α f v) := by unfold energy; fun_prop
  let D := fun x => exp (-2*α*f x) * (w x - 2*α*(v x)^2)
  have cd : Continuous D := by unfold D; fun_prop
  have hd (x : ℝ) : HasDerivAt (flux α f v) (D x) x := by
    have h := (((hf x).const_mul (-2*α)).exp).mul (hv x)
    convert h using 1
    · rfl
    unfold D
    ring
  have eq : jordan α f v w = fun x => 2*(1-α^2) * energy α f v x - 2*α * D x := by
    funext x
    unfold jordan energy D
    ring
  have fin (a b : ℝ) : (∫ x in a..b, jordan α f v w x) =
      2*(1-α^2)*(∫ x in a..b, energy α f v x) - 2*α * (flux α f v b - flux α f v a) := by
    have ic : IntervalIntegrable (fun x => 2*(1-α^2)*energy α f v x) volume a b :=
      (continuous_const.mul ce).intervalIntegrable a b
    have id : IntervalIntegrable (fun x => 2*α*D x) volume a b :=
      (continuous_const.mul cd).intervalIntegrable a b
    rw [eq, intervalIntegral.integral_sub ic id, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hd x)
        (cd.intervalIntegrable a b)]
  constructor
  · have left : Tendsto (Prod.fst : ℝ × ℝ → ℝ) (atBot ×ˢ atTop) atBot := tendsto_fst
    have right : Tendsto (Prod.snd : ℝ × ℝ → ℝ) (atBot ×ˢ atTop) atTop := tendsto_snd
    have h := ((intervalIntegral_tendsto_integral he left right).const_mul (2*(1-α^2))).sub
      (((hr.comp right).sub (hl.comp left)).const_mul (2*α))
    simp only [sub_zero, mul_zero, Function.comp_def] at h
    simpa only [fin] using h
  · obtain ⟨x,hx⟩ := hn
    have hi : 0 < ∫ t, energy α f v t := by
      apply integral_pos_of_integrable_nonneg_nonzero ce he
      · intro t; unfold energy; positivity
      · exact (show 0 < energy α f v x by unfold energy; positivity).ne'
    have hp : 0 < ∫ t in x..x+1, 2*(v t)^2 := by
      apply intervalIntegral.integral_pos (by linarith)
        (show Continuous (fun t => 2*(v t)^2) by fun_prop).continuousOn
      · intro t ht; positivity
      · exact ⟨x, ⟨le_rfl, by linarith⟩, by positivity⟩
    refine ⟨mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (by norm_num) (sub_neg.mpr hα)) hi,
      x, x+1, 8/(∫ t in x..x+1, 2*(v t)^2), by linarith, by positivity, ?_⟩
    rw [div_lt_iff₀ (by positivity), mul_div_cancel₀ _ hp.ne']
    norm_num

end Null30
