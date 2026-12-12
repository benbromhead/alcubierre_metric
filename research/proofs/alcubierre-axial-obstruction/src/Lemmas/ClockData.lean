import Lemmas.ProfileFacts
import Lemmas.RayFacts
open scoped ContDiff
open Axial MeasureTheory

private theorem clock_inverse {w : ℝ → ℝ} (sw : ContDiff ℝ ∞ w) (hp : ∀ t, 0 < w t)
    {M : ℝ} (hm : ∀ t, w t ≤ M) :
    ∃ T : ℝ → ℝ, ContDiff ℝ ∞ T ∧ T 0 = 0 ∧ Function.Bijective T ∧
      ∀ l, HasDerivAt T (w (T l)) l := by
  let P := fun t => ∫ s in (0:ℝ)..t, (w s)⁻¹
  have h0 : P 0 = 0 := by simp [P]
  have ci : Continuous (fun s => (w s)⁻¹) := sw.continuous.inv₀ fun s => (hp s).ne'
  have dp (t) : HasDerivAt P (w t)⁻¹ t :=
    intervalIntegral.integral_hasDerivAt_right (ci.intervalIntegrable 0 t)
      (ci.stronglyMeasurableAtFilter _ _) ci.continuousAt
  have diff : Differentiable ℝ P := fun t => (dp t).differentiableAt
  have mono : StrictMono P := strictMono_of_deriv_pos fun t => by
    rw [(dp t).deriv]
    exact inv_pos.mpr (hp t)
  have onto : Function.Surjective P := by
    intro l
    have pos := (hp 0).trans_le (hm 0)
    let U := M * |l|
    have hu : 0 ≤ U := mul_nonneg pos.le (abs_nonneg _)
    have eq : M⁻¹ * U = |l| := inv_mul_cancel_left₀ pos.ne' _
    have low (t) : M⁻¹ ≤ deriv P t := by
      rw [(dp t).deriv]
      exact inv_anti₀ (hp t) (hm t)
    have hl := mul_sub_le_image_sub_of_le_deriv diff low (neg_nonpos.mpr hu)
    have hr := mul_sub_le_image_sub_of_le_deriv diff low hu
    rw [zero_sub, neg_neg, eq, h0] at hl
    rw [sub_zero, eq, h0] at hr
    have mem : l ∈ Set.Icc (P (-U)) (P U) := by
      constructor <;> linarith [le_abs_self l, neg_le_abs l]
    obtain ⟨t, _, ht⟩ := intermediate_value_Icc (neg_le_self hu) diff.continuous.continuousOn mem
    exact ⟨t, ht⟩
  let e := StrictMono.orderIsoOfSurjective P mono onto
  have dT (l) : HasDerivAt e.symm (w (e.symm l)) l := by
    have d := HasDerivAt.of_local_left_inverse e.symm.continuous.continuousAt (dp (e.symm l))
      (inv_ne_zero (hp _).ne') (Filter.Eventually.of_forall fun y => e.apply_symm_apply y)
    rw [inv_inv] at d
    exact d
  refine ⟨e.symm, smooth_ode (F := fun p => w p.2) (sw.comp contDiff_snd) dT, ?_,
    e.symm.bijective, dT⟩
  exact e.injective ((e.apply_symm_apply 0).trans h0.symm)

theorem Axial.clock_data {B : Profile} {X x : ℝ → ℝ} (h : Pulse B X) (hx : Ray B X x) :
    ∃ w T : ℝ → ℝ, ContDiff ℝ ∞ w ∧ ContDiff ℝ ∞ T ∧
      (∀ t, 0 < w t) ∧ (w 0 = 1 ∧ T 0 = 0) ∧ Function.Bijective T ∧
      (∀ t, HasDerivAt w (-bx B X t (x t) * w t) t) ∧
      (∀ l, HasDerivAt T (w (T l)) l) := by
  have sx := (ray_facts h hx).1
  have facts := profile_facts h
  let k := fun t => -bx B X t (x t)
  have sk : ContDiff ℝ ∞ k := ((contDiff_const.mul (sx.sub h.center)).mul
    (facts.1.comp (contDiff_id.prodMk ((sx.sub h.center).pow 2)))).neg
  obtain ⟨R, _, cut⟩ := h.finite
  have ik : Integrable k := by
    apply integrable_cutoff sk.continuous (R := R)
    intro t ht
    simp [k, bx, facts.2.2.1 t (cut t ht) _ (sq_nonneg _)]
  let w := fun t => Real.exp (∫ s in (0:ℝ)..t, k s)
  have hp (t) : 0 < w t := Real.exp_pos _
  have hw (t) : HasDerivAt w (k t * w t) t := by
    rw [mul_comm]
    exact (intervalIntegral.integral_hasDerivAt_right (sk.continuous.intervalIntegrable 0 t)
      (sk.continuous.stronglyMeasurableAtFilter _ _) sk.continuous.continuousAt).exp
  have sw : ContDiff ℝ ∞ w := smooth_ode (F := fun p => k p.1 * p.2)
    ((sk.comp contDiff_fst).mul contDiff_snd) hw
  have bound (t) : w t ≤ Real.exp (∫ s, ‖k s‖) := by
    apply Real.exp_le_exp.mpr
    refine (le_trans (le_abs_self _) ?_)
    rw [← Real.norm_eq_abs]
    exact intervalIntegral.norm_integral_le_integral_norm_uIoc.trans
      (setIntegral_le_integral ik.norm (Filter.Eventually.of_forall fun _ => norm_nonneg _))
  obtain ⟨T,sT,T0,bij,dT⟩ := clock_inverse sw hp bound
  exact ⟨w, T, sw, sT, hp, ⟨by simp [w], T0⟩, bij, hw, dT⟩
