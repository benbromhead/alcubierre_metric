import Lemmas.Base
open scoped ContDiff
open Axial MeasureTheory

theorem Axial.smooth_ode {F : ℝ × ℝ → ℝ} {x : ℝ → ℝ} (hF : ContDiff ℝ ∞ F)
    (hx : ∀ t, HasDerivAt x (F (t,x t)) t) : ContDiff ℝ ∞ x := by
  have hd : Differentiable ℝ x := fun t => (hx t).differentiableAt
  have he : deriv x = fun t => F (t,x t) := funext fun t => (hx t).deriv
  apply contDiff_infty.mpr
  intro n
  induction n with
  | zero => simpa using hd.continuous
  | succ n ih =>
    rw [Nat.cast_succ, contDiff_succ_iff_deriv, he]
    exact ⟨hd, by simp, (contDiff_infty.mp hF n).comp (contDiff_id.prodMk ih)⟩

theorem Axial.integrable_cutoff {f : ℝ → ℝ} (hf : Continuous f) {R : ℝ}
    (hz : ∀ t, R ≤ |t| → f t = 0) : Integrable f := by
  apply hf.integrable_of_hasCompactSupport
  apply HasCompactSupport.of_support_subset_isCompact (isCompact_Icc (a := -R) (b := R))
  intro t ht
  exact abs_le.mp (le_of_not_ge fun h => ht (hz t h))

theorem Axial.ray_facts {B : Profile} {X x : ℝ → ℝ} (h : Pulse B X) (hx : Ray B X x) :
    ContDiff ℝ ∞ x ∧ StrictMono x ∧ Integrable (drift B X x) ∧
    ∀ R : ℝ, 0 < R → (∀ t, R ≤ |t| → ∀ s, 0 ≤ s → B (t,s) = 0) →
      ∀ a b : ℝ, a ≤ -R → R ≤ b → x b - x a - (b-a) = ∫ t, drift B X x t := by
  have sx : ContDiff ℝ ∞ x := smooth_ode (F := Function.uncurry (speed B X))
    (contDiff_const.add (h.smooth.comp (contDiff_fst.prodMk
      ((contDiff_snd.sub (h.center.comp contDiff_fst)).pow 2)))) hx
  have cd : Continuous (drift B X x) := h.smooth.continuous.comp
    (continuous_id.prodMk ((sx.continuous.sub h.center.continuous).pow 2))
  refine ⟨sx, strictMono_of_deriv_pos ?_, ?_, ?_⟩
  · intro t
    rw [(hx t).deriv]
    exact add_pos_of_pos_of_nonneg one_pos (h.nonneg _ _ (sq_nonneg _))
  · obtain ⟨R, _, cut⟩ := h.finite
    exact integrable_cutoff cd (R := R) fun t ht => cut t ht _ (sq_nonneg _)
  · intro R hR cut a b ha hb
    have hd (t : ℝ) : HasDerivAt (fun s => x s - s) (drift B X x t) t := by
      have d := (hx t).sub (hasDerivAt_id' t)
      rw [speed, add_sub_cancel_left] at d
      exact d
    calc
      _ = (x b - b) - (x a - a) := by ring
      _ = ∫ t in a..b, drift B X x t :=
        (intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hd t)
          (cd.intervalIntegrable a b)).symm
      _ = _ := by
        rw [intervalIntegral.integral_of_le (by linarith : a ≤ b)]
        apply setIntegral_eq_integral_of_forall_compl_eq_zero
        intro t ht
        apply cut t _ _ (sq_nonneg _)
        by_contra! hl
        exact ht ⟨ha.trans_lt (abs_lt.mp hl).1, (abs_lt.mp hl).2.le.trans hb⟩
