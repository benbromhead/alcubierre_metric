import Mathlib
import Lemmas.BagBase

open Real MeasureTheory
open scoped ContDiff

noncomputable section
namespace MasterConjecture

/-! ## G. Locality: curvature tensors depend only on the germ of the metric -/

section Germ
open Filter Topology

lemma pd_congr {f f' : Pt → ℝ} {x : Pt} (h : f =ᶠ[𝓝 x] f') (μ : Fin 4) : pd μ f x = pd μ f' x := by
  unfold pd
  have hc : Continuous (fun s : ℝ => Function.update x μ s) := by fun_prop
  have h1 : Tendsto (fun s : ℝ => Function.update x μ s) (𝓝 (x μ)) (𝓝 x) := by
    have := hc.tendsto (x μ)
    simpa [Function.update_eq_self] using this
  exact Filter.EventuallyEq.deriv_eq (h1.eventually h)

lemma ev_pd {f f' : Pt → ℝ} {x : Pt} (h : f =ᶠ[𝓝 x] f') (μ : Fin 4) :
    (fun y => pd μ f y) =ᶠ[𝓝 x] (fun y => pd μ f' y) := by
  filter_upwards [h.eventuallyEq_nhds] with y hy
  exact pd_congr hy μ

variable {g g' : Metric} {x : Pt}

lemma ev_entry (h : g =ᶠ[𝓝 x] g') (i j : Fin 4) :
    (fun y => g y i j) =ᶠ[𝓝 x] (fun y => g' y i j) := by
  filter_upwards [h] with y hy; rw [hy]

lemma ev_gam (h : g =ᶠ[𝓝 x] g') : (fun y => Gam g y) =ᶠ[𝓝 x] (fun y => Gam g' y) := by
  filter_upwards [h.eventuallyEq_nhds] with y hy
  funext i j k
  unfold Gam
  rw [hy.eq_of_nhds]
  simp only [pd_congr (ev_entry hy _ _)]

lemma ev_gam_entry (h : g =ᶠ[𝓝 x] g') (a b c : Fin 4) :
    (fun y => Gam g y a b c) =ᶠ[𝓝 x] (fun y => Gam g' y a b c) := by
  filter_upwards [ev_gam h] with y hy; rw [hy]

lemma ev_riem (h : g =ᶠ[𝓝 x] g') : (fun y => Riem g y) =ᶠ[𝓝 x] (fun y => Riem g' y) := by
  filter_upwards [h.eventuallyEq_nhds] with y hy
  funext a b c d
  unfold Riem
  rw [pd_congr (ev_gam_entry hy _ _ _), pd_congr (ev_gam_entry hy _ _ _), (ev_gam hy).eq_of_nhds]

lemma ev_ric (h : g =ᶠ[𝓝 x] g') : (fun y => Ric g y) =ᶠ[𝓝 x] (fun y => Ric g' y) := by
  filter_upwards [ev_riem h] with y hy
  funext b d; unfold Ric; rw [hy]

lemma ev_scal (h : g =ᶠ[𝓝 x] g') : (fun y => scal g y) =ᶠ[𝓝 x] (fun y => scal g' y) := by
  filter_upwards [ev_ric h, h] with y hy hg
  unfold scal; rw [hy, hg]

lemma ev_ein (h : g =ᶠ[𝓝 x] g') : (fun y => Ein g y) =ᶠ[𝓝 x] (fun y => Ein g' y) := by
  filter_upwards [ev_ric h, ev_scal h, h] with y hy hs hg
  funext i j; unfold Ein; rw [hy, hs, hg]

lemma hess_congr {f f' : Pt → ℝ} {y : Pt} (hy : g =ᶠ[𝓝 y] g') (hf : f =ᶠ[𝓝 y] f') (i j : Fin 4) :
    hess g f y i j = hess g' f' y i j := by
  unfold hess
  have hG : Gam g y = Gam g' y := (ev_gam hy).self_of_nhds
  rw [pd_congr (ev_pd hf j) i, hG]
  simp only [pd_congr hf]

lemma ev_hess {f f' : Pt → ℝ} (h : g =ᶠ[𝓝 x] g') (hf : f =ᶠ[𝓝 x] f') :
    (fun y => hess g f y) =ᶠ[𝓝 x] (fun y => hess g' f' y) := by
  filter_upwards [h.eventuallyEq_nhds, hf.eventuallyEq_nhds] with y hy hfy
  funext i j
  exact hess_congr hy hfy i j

lemma ev_box {f f' : Pt → ℝ} (h : g =ᶠ[𝓝 x] g') (hf : f =ᶠ[𝓝 x] f') :
    (fun y => box g f y) =ᶠ[𝓝 x] (fun y => box g' f' y) := by
  filter_upwards [ev_hess h hf, h] with y hy hg
  unfold box; rw [hy, hg]

lemma ev_H1 (h : g =ᶠ[𝓝 x] g') : (fun y => H1 g y) =ᶠ[𝓝 x] (fun y => H1 g' y) := by
  filter_upwards [ev_hess h (ev_scal h), ev_box h (ev_scal h), ev_scal h, ev_ric h, h]
    with y h1 h2 h3 h4 hg
  funext i j; unfold H1; rw [h1, h2, h3, h4, hg]

lemma ev_H3 (h : g =ᶠ[𝓝 x] g') : (fun y => H3 g y) =ᶠ[𝓝 x] (fun y => H3 g' y) := by
  filter_upwards [ev_scal h, ev_ric h, h] with y h3 h4 hg
  funext i j; unfold H3; rw [h3, h4, hg]

lemma ev_TQ (h : g =ᶠ[𝓝 x] g') (α β : ℝ) :
    (fun y => TQ α β g y) =ᶠ[𝓝 x] (fun y => TQ α β g' y) := by
  filter_upwards [ev_H1 h, ev_H3 h] with y h1 h3
  funext i j; unfold TQ; rw [h1, h3]

lemma divS_congr {S S' : Stress} (h : g =ᶠ[𝓝 x] g') (hS : S =ᶠ[𝓝 x] S') (b : Fin 4) :
    divS g S x b = divS g' S' x b := by
  unfold divS
  have hSe : ∀ a c : Fin 4, (fun y => S y a c) =ᶠ[𝓝 x] (fun y => S' y a c) := fun a c => by
    filter_upwards [hS] with y hy; rw [hy]
  have hG : Gam g x = Gam g' x := (ev_gam h).self_of_nhds
  rw [h.self_of_nhds, hG, hS.self_of_nhds]
  simp only [pd_congr (hSe _ _)]

end Germ

section CmetExtra
open Real
variable {w : Pt → ℝ}

lemma cmet_det_unit (p : Pt) : IsUnit (cmet w p).det := by
  have h : cmet w p * (Matrix.diagonal fun i => exp (-(2 * w p)) * ηd i) = 1 := by
    unfold cmet
    rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
    congr 1; funext i
    rw [show exp (2 * w p) * ηd i * (exp (-(2 * w p)) * ηd i)
      = (exp (2 * w p) * exp (-(2 * w p))) * (ηd i * ηd i) by ring, ηd_sq, ← exp_add]
    simp
  exact Matrix.isUnit_det_of_right_inverse h

lemma cmet_smooth (hw : ContDiff ℝ ∞ w) (a b : Fin 4) : ContDiff ℝ ∞ (fun p => cmet w p a b) := by
  simp only [cmet_apply]
  split_ifs
  · exact ((contDiff_const.mul hw).exp).mul contDiff_const
  · exact contDiff_const

lemma cmet_symm (p : Pt) (a b : Fin 4) : cmet w p a b = cmet w p b a := by
  simp only [cmet_apply]
  by_cases h : a = b
  · subst h; rfl
  · simp [h, Ne.symm h]

end CmetExtra

/-! ## H. The chart of `D = {σ > -1}`: `φB (T, X) = (r(X) tanh T, X)`, `r = √(1 + |X|²)` -/

section ChartB
open Filter Topology

def rr (y : Pt) : ℝ := Real.sqrt (1 + y 1 ^ 2 + y 2 ^ 2 + y 3 ^ 2)

def φB (y : Pt) : Pt := ![rr y * Real.tanh (y 0), y 1, y 2, y 3]

lemma rr_sq (y : Pt) : rr y ^ 2 = 1 + y 1 ^ 2 + y 2 ^ 2 + y 3 ^ 2 :=
  Real.sq_sqrt (by positivity)

lemma rr_pos (y : Pt) : 0 < rr y := Real.sqrt_pos.mpr (by positivity)

lemma rr_contDiff : ContDiff ℝ ∞ rr := by
  unfold rr
  apply ContDiff.sqrt
  · fun_prop
  · intro y; positivity

lemma tanh_contDiff : ContDiff ℝ ∞ Real.tanh := by
  have : Real.tanh = fun s => Real.sinh s / Real.cosh s := by funext s; exact Real.tanh_eq_sinh_div_cosh s
  rw [this]
  exact Real.contDiff_sinh.div Real.contDiff_cosh (fun s => (Real.cosh_pos s).ne')

lemma φB_contDiff : ContDiff ℝ ∞ φB := by
  rw [contDiff_pi]
  intro a
  have hc : ∀ i : Fin 4, ContDiff ℝ ∞ (fun y : Pt => y i) := fun i => contDiff_apply ℝ (fun _ : Fin 4 => ℝ) i
  fin_cases a
  · exact rr_contDiff.mul (tanh_contDiff.comp (hc 0))
  · exact hc 1
  · exact hc 2
  · exact hc 3

lemma tanh_sq_lt_one (s : ℝ) : Real.tanh s ^ 2 < 1 := by
  have h := Real.abs_tanh_lt_one s
  have : |Real.tanh s| ^ 2 < 1 := by nlinarith [abs_nonneg (Real.tanh s)]
  rwa [sq_abs] at this

lemma hasDerivAt_tanh (s : ℝ) : HasDerivAt Real.tanh (1 - Real.tanh s ^ 2) s := by
  have h := (Real.hasDerivAt_sinh s).div (Real.hasDerivAt_cosh s) (Real.cosh_pos s).ne'
  have e : Real.tanh = fun s => Real.sinh s / Real.cosh s := by
    funext s; exact Real.tanh_eq_sinh_div_cosh s
  rw [e]
  refine h.congr_deriv ?_
  have hc := (Real.cosh_pos s).ne'
  have h2 := Real.cosh_sq_sub_sinh_sq s
  simp only
  field_simp

def th (y : Pt) : ℝ := Real.tanh (y 0)

lemma one_sub_th_pos (y : Pt) : 0 < 1 - th y ^ 2 := by have := tanh_sq_lt_one (y 0); unfold th; linarith

lemma upd_apply (y : Pt) (μ : Fin 4) (s : ℝ) (i : Fin 4) :
    Function.update y μ s i = if i = μ then s else y i := by
  rw [Function.update_apply]

lemma hasDerivAt_rr_upd (y : Pt) (i : Fin 4) (hi : i ≠ 0) :
    HasDerivAt (fun s => rr (Function.update y i s)) (y i / rr y) (y i) := by
  have hsq : ∀ s, 0 < 1 + (Function.update y i s) 1 ^ 2 + (Function.update y i s) 2 ^ 2
      + (Function.update y i s) 3 ^ 2 := fun s => by positivity
  have hq : HasDerivAt (fun s => 1 + (Function.update y i s) 1 ^ 2 + (Function.update y i s) 2 ^ 2
      + (Function.update y i s) 3 ^ 2) (2 * y i) (y i) := by
    have hp : HasDerivAt (fun s : ℝ => s ^ 2) (2 * y i) (y i) := by
      simpa using hasDerivAt_pow 2 (y i)
    fin_cases i
    · exact absurd rfl hi
    · have e : (fun s => 1 + (Function.update y 1 s) 1 ^ 2 + (Function.update y 1 s) 2 ^ 2
          + (Function.update y 1 s) 3 ^ 2) = fun s => s ^ 2 + (1 + y 2 ^ 2 + y 3 ^ 2) := by
        funext s; simp [Function.update_apply]; ring
      simp only [Fin.mk_one] at hp ⊢
      rw [e]; exact hp.add_const _
    · have e : (fun s => 1 + (Function.update y 2 s) 1 ^ 2 + (Function.update y 2 s) 2 ^ 2
          + (Function.update y 2 s) 3 ^ 2) = fun s => s ^ 2 + (1 + y 1 ^ 2 + y 3 ^ 2) := by
        funext s; simp [Function.update_apply]; ring
      simp only [Fin.reduceFinMk] at hp ⊢
      rw [e]; exact hp.add_const _
    · have e : (fun s => 1 + (Function.update y 3 s) 1 ^ 2 + (Function.update y 3 s) 2 ^ 2
          + (Function.update y 3 s) 3 ^ 2) = fun s => s ^ 2 + (1 + y 1 ^ 2 + y 2 ^ 2) := by
        funext s; simp [Function.update_apply]; ring
      simp only [Fin.reduceFinMk] at hp ⊢
      rw [e]; exact hp.add_const _
  have h := hq.sqrt (hsq (y i)).ne'
  unfold rr
  have e : Function.update y i (y i) = y := Function.update_eq_self i y
  simp only [e] at h ⊢
  convert h using 1
  field_simp

lemma rr_upd0 (y : Pt) (s : ℝ) : rr (Function.update y 0 s) = rr y := by
  simp [rr, Function.update_apply]

lemma pd_φB00 (y : Pt) : pd 0 (fun z => φB z 0) y = rr y * (1 - th y ^ 2) := by
  unfold pd
  have e : (fun s => φB (Function.update y 0 s) 0) = fun s => rr y * Real.tanh s := by
    funext s; simp [φB, rr_upd0]
  rw [e]
  exact ((hasDerivAt_tanh (y 0)).const_mul (rr y)).deriv

lemma pd_φB0i (y : Pt) (i : Fin 4) (hi : i ≠ 0) :
    pd i (fun z => φB z 0) y = th y * y i / rr y := by
  unfold pd
  have e : (fun s => φB (Function.update y i s) 0) = fun s => rr (Function.update y i s) * th y := by
    funext s; simp [φB, th, Function.update_apply, Ne.symm hi]
  rw [e]
  rw [((hasDerivAt_rr_upd y i hi).mul_const (th y)).deriv]
  ring

lemma pd_φBk (y : Pt) (k μ : Fin 4) (hk : k ≠ 0) :
    pd μ (fun z => φB z k) y = if μ = k then 1 else 0 := by
  unfold pd
  have e : (fun s => φB (Function.update y μ s) k) = fun s => if k = μ then s else y k := by
    funext s
    fin_cases k
    · exact absurd rfl hk
    all_goals simp [φB, Function.update_apply]
  rw [e]
  by_cases h : μ = k
  · subst h; simp
  · have h' : k ≠ μ := Ne.symm h
    simp [h, h']

/-- Jacobian of `φB`. -/
def Jm (y : Pt) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![rr y * (1 - th y ^ 2), th y * y 1 / rr y, th y * y 2 / rr y, th y * y 3 / rr y;
     0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]

/-- Its inverse. -/
def Linv (y : Pt) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1 / (rr y * (1 - th y ^ 2)), -(th y * y 1 / rr y) / (rr y * (1 - th y ^ 2)),
       -(th y * y 2 / rr y) / (rr y * (1 - th y ^ 2)), -(th y * y 3 / rr y) / (rr y * (1 - th y ^ 2));
     0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]

lemma jac_φB (y : Pt) : jac φB y = Jm y := by
  ext a j
  simp only [jac, Matrix.of_apply]
  fin_cases a <;> fin_cases j <;>
    simp [Jm, pd_φB00, pd_φB0i, pd_φBk]

lemma Jm_Linv (y : Pt) : Jm y * Linv y = 1 := by
  have h1 := rr_pos y
  have h2 := one_sub_th_pos y
  have hne : rr y * (1 - th y ^ 2) ≠ 0 := by positivity
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [Jm, Linv, Matrix.mul_apply, Fin.sum_univ_four] <;> field_simp <;> ring

lemma Linv_Jm (y : Pt) : Linv y * Jm y = 1 := mul_eq_one_comm.1 (Jm_Linv y)

lemma jdet_φB (y : Pt) : IsUnit (jac φB y).det := by
  rw [jac_φB]
  have h := Matrix.det_mul (Jm y) (Linv y)
  rw [Jm_Linv, Matrix.det_one] at h
  exact IsUnit.of_mul_eq_one _ h.symm

lemma jac_inv_φB (y : Pt) : (jac φB y)⁻¹ = Linv y := by
  rw [jac_φB]; exact Matrix.inv_eq_right_inv (Jm_Linv y)

end ChartB

/-! ## H2. The bag metric in the chart: spacetime, conformal flatness -/


section ChartB2
variable {w : Pt → ℝ}

lemma sig_φB (y : Pt) : sig (φB y) = rr y ^ 2 * (1 - th y ^ 2) - 1 := by
  rw [rr_sq]; simp [sig, φB, th]; ring_nf; rw [rr_sq]; ring

lemma sig_φB_gt (y : Pt) : -1 < sig (φB y) := by
  rw [sig_φB]
  have := rr_pos y; have := one_sub_th_pos y
  have : 0 < rr y ^ 2 * (1 - th y ^ 2) := by positivity
  linarith

lemma time_B (y : Pt) : (pull (cmet w) φB y)⁻¹ 0 0 < 0 := by
  have key : (pull (cmet w) φB y)⁻¹ 0 0
      = Real.exp (-(2 * w (φB y))) * (-(Linv y 0 0) ^ 2 + Linv y 0 1 ^ 2 + Linv y 0 2 ^ 2
          + Linv y 0 3 ^ 2) := by
    rw [inv_pull jdet_φB, ← Matrix.transpose_nonsing_inv, jac_inv_φB, cmet_inv]
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.diagonal_apply, Fin.sum_univ_four]
    simp [ηd]
    ring
  rw [key]
  apply mul_neg_of_pos_of_neg (Real.exp_pos _)
  have h1 := rr_pos y
  have h2 := one_sub_th_pos y
  have h3 : th y ^ 2 < 1 := by linarith
  set D := rr y * (1 - th y ^ 2) with hD
  have hDp : 0 < D := by positivity
  have e : -(Linv y 0 0) ^ 2 + Linv y 0 1 ^ 2 + Linv y 0 2 ^ 2 + Linv y 0 3 ^ 2
      = (-(rr y ^ 2) + th y ^ 2 * (y 1 ^ 2 + y 2 ^ 2 + y 3 ^ 2)) / (rr y ^ 2 * D ^ 2) := by
    simp [Linv, hD]
    field_simp
    ring
  rw [e]
  apply div_neg_of_neg_of_pos _ (by positivity)
  have hr := rr_sq y
  nlinarith [sq_nonneg (y 1), sq_nonneg (y 2), sq_nonneg (y 3), sq_nonneg (th y)]

lemma lorentz_B (x : Pt) : ∃ P : Matrix (Fin 4) (Fin 4) ℝ,
    P.transpose * pull (cmet w) φB x * P = Matrix.diagonal ![-1, 1, 1, 1] := by
  have hJL : jac φB x * Linv x = 1 := by rw [jac_φB]; exact Jm_Linv x
  refine ⟨Linv x * Matrix.diagonal (fun _ => Real.exp (-(w (φB x)))), ?_⟩
  have e : (Linv x * Matrix.diagonal (fun _ => Real.exp (-(w (φB x))))).transpose
        * pull (cmet w) φB x * (Linv x * Matrix.diagonal (fun _ => Real.exp (-(w (φB x)))))
      = Matrix.diagonal (fun _ => Real.exp (-(w (φB x)))) * ((jac φB x * Linv x).transpose
        * cmet w (φB x) * (jac φB x * Linv x)) * Matrix.diagonal (fun _ => Real.exp (-(w (φB x)))) := by
    rw [pull_eq_mul]
    simp only [Matrix.transpose_mul, Matrix.diagonal_transpose, Matrix.mul_assoc]
  rw [e, hJL, Matrix.transpose_one, Matrix.one_mul, Matrix.mul_one]
  unfold cmet
  rw [Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal]
  congr 1; funext i
  have : Real.exp (-(w (φB x))) * (Real.exp (2 * w (φB x)) * ηd i) * Real.exp (-(w (φB x))) = ηd i := by
    rw [show Real.exp (-(w (φB x))) * (Real.exp (2 * w (φB x)) * ηd i) * Real.exp (-(w (φB x)))
      = (Real.exp (-(w (φB x))) * Real.exp (2 * w (φB x)) * Real.exp (-(w (φB x)))) * ηd i by ring,
      ← Real.exp_add, ← Real.exp_add, show -(w (φB x)) + 2 * w (φB x) + -(w (φB x)) = 0 by ring,
      Real.exp_zero, one_mul]
  rw [this]
  fin_cases i <;> simp [ηd]

lemma φB_comp : ∀ a : Fin 4, ContDiff ℝ ∞ (fun x => φB x a) := contDiff_pi.1 φB_contDiff

lemma confFlat_B (hw : ContDiff ℝ ∞ (fun x => w (φB x))) : ConfFlat (pull (cmet w) φB) := by
  refine ⟨fun x => Real.exp (w (φB x)), φB, fun x => Real.exp_pos _, hw.exp, φB_comp,
    fun x i j => ?_⟩
  have h2 : Real.exp (2 * w (φB x)) = Real.exp (w (φB x)) ^ 2 := by
    rw [two_mul, Real.exp_add, sq]
  simp only [pull, jac, Matrix.of_apply, cmet_apply, Fin.sum_univ_four, Matrix.diagonal_apply, ηd,
    h2]
  simp
  ring

end ChartB2

/-! ## H3. Profiles smooth on `(-1, ∞)`: clamping and locality -/


def clampS (κ σ : ℝ) : ℝ :=
  (κ - 1) / 2 + (σ - (κ - 1) / 2) * Real.smoothTransition ((σ - (κ - 1) / 2) / (κ - (κ - 1) / 2))

lemma clampS_contDiff (κ : ℝ) : ContDiff ℝ ∞ (clampS κ) := by
  unfold clampS
  exact contDiff_const.add ((contDiff_id.sub contDiff_const).mul
    (Real.smoothTransition.contDiff.comp ((contDiff_id.sub contDiff_const).div_const _)))

lemma clampS_gt {κ : ℝ} (hκ : -1 < κ) (σ : ℝ) : -1 < clampS κ σ := by
  unfold clampS
  have h0 := Real.smoothTransition.nonneg ((σ - (κ - 1) / 2) / (κ - (κ - 1) / 2))
  rcases le_total σ ((κ - 1) / 2) with h | h
  · rw [Real.smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg (by linarith)
      (by linarith))]
    linarith
  · have : 0 ≤ (σ - (κ - 1) / 2) * Real.smoothTransition ((σ - (κ - 1) / 2) / (κ - (κ - 1) / 2)) :=
      mul_nonneg (by linarith) h0
    linarith

lemma clampS_eq {κ σ : ℝ} (hκ : -1 < κ) (h : κ ≤ σ) : clampS κ σ = σ := by
  unfold clampS
  rw [Real.smoothTransition.one_of_one_le]
  · ring
  · rw [le_div_iff₀ (by linarith)]; linarith

lemma Wcl_contDiff {W : ℝ → ℝ} (hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1))) {κ : ℝ} (hκ : -1 < κ) :
    ContDiff ℝ ∞ (fun σ => W (clampS κ σ)) :=
  hW.comp_contDiff (clampS_contDiff κ) (fun σ => clampS_gt hκ σ)

lemma sig_contDiff : ContDiff ℝ ∞ sig := contDiff_sig

lemma sigφB_cont : Continuous (fun y => sig (φB y)) := (sig_contDiff.comp φB_contDiff).continuous

/-- The chart metric of a radial profile `W` (smooth on `(-1, ∞)`). -/
def gB (W : ℝ → ℝ) : Metric := pull (cmet (wr W)) φB

/-- Near any chart point the chart metric equals the one of a globally smooth clamped profile. -/
lemma gB_germ (W : ℝ → ℝ) (y : Pt) :
    ∃ κ, -1 < κ ∧ κ < sig (φB y) ∧
      gB W =ᶠ[nhds y] pull (cmet (wr (fun σ => W (clampS κ σ)))) φB := by
  have hy := sig_φB_gt y
  refine ⟨(sig (φB y) - 1) / 2, by linarith, by linarith, ?_⟩
  have hopen : IsOpen {y' : Pt | (sig (φB y) - 1) / 2 < sig (φB y')} :=
    isOpen_lt continuous_const sigφB_cont
  filter_upwards [hopen.mem_nhds (show y ∈ _ by simp only [Set.mem_setOf_eq]; linarith)] with y' hy'
  have e : wr W (φB y') = wr (fun σ => W (clampS ((sig (φB y) - 1) / 2) σ)) (φB y') := by
    simp only [wr]; rw [clampS_eq (by linarith) hy'.le]
  unfold gB pull cmet
  rw [e]

lemma wrφB_contDiff {W : ℝ → ℝ} (hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1))) :
    ContDiff ℝ ∞ (fun x => wr W (φB x)) :=
  hW.comp_contDiff (sig_contDiff.comp φB_contDiff) (fun x => sig_φB_gt x)

lemma gB_smooth {W : ℝ → ℝ} (hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1))) (i j : Fin 4) :
    ContDiff ℝ ∞ (fun y => gB W y i j) := by
  rw [contDiff_iff_contDiffAt]
  intro y
  obtain ⟨κ, hκ, -, hg⟩ := gB_germ W y
  have hs : ContDiff ℝ ∞ (fun y => pull (cmet (wr (fun σ => W (clampS κ σ)))) φB y i j) :=
    contDiff_pull φB_contDiff (cmet_smooth ((Wcl_contDiff hW hκ).comp sig_contDiff)) i j
  refine hs.contDiffAt.congr_of_eventuallyEq ?_
  filter_upwards [hg] with y' hy'; rw [hy']

lemma isSpacetime_gB {W : ℝ → ℝ} (hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1))) : IsSpacetime (gB W) where
  smooth := gB_smooth hW
  lorentz := lorentz_B
  time := time_B

lemma confFlat_gB {W : ℝ → ℝ} (hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1))) : ConfFlat (gB W) :=
  confFlat_B (wrφB_contDiff hW)

section WghX
variable {φ : Pt → Pt}
open Filter Topology
lemma ac_lt {F : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hF : AbsolutelyContinuousOnInterval F a b)
    (hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → deriv F s < 0) : F b < F a := by
  have hGi : Integrable (deriv F) (volume.restrict (Set.Ioc a b)) := by
    have := hF.intervalIntegrable_deriv
    rwa [intervalIntegrable_iff_integrableOn_Ioc_of_le hab.le] at this
  have hint : (∫ s in Set.Ioc a b, deriv F s) = F b - F a := by
    rw [← intervalIntegral.integral_of_le hab.le]
    exact hF.integral_deriv_eq_sub
  have hneg' : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), deriv F s < 0 := by
    rw [ae_restrict_iff' measurableSet_Ioc]
    filter_upwards [hneg] with s hs hs'
    exact hs (Set.Ioc_subset_Icc_self hs')
  have hpos : 0 < ∫ s in Set.Ioc a b, (-(deriv F)) s := by
    rw [integral_pos_iff_support_of_nonneg_ae
      (hneg'.mono fun s hs => by simpa using hs.le) hGi.neg]
    by_contra h0
    have h1 : (volume.restrict (Set.Ioc a b)) (Function.support (-(deriv F))) = 0 :=
      le_antisymm (not_lt.mp h0) bot_le
    have h2 : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), s ∉ Function.support (-(deriv F)) :=
      measure_eq_zero_iff_ae_notMem.mp h1
    have h3 : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), False := by
      filter_upwards [h2, hneg'] with s hs1 hs2
      exact hs1 (by simpa [Function.mem_support] using hs2.ne)
    rw [Filter.eventually_false_iff_eq_bot, ae_eq_bot, Measure.restrict_eq_zero,
      Real.volume_Ioc, ENNReal.ofReal_eq_zero] at h3
    linarith
  have e : (∫ s in Set.Ioc a b, (-(deriv F)) s) = -∫ s in Set.Ioc a b, deriv F s :=
    integral_neg _
  rw [e, hint] at hpos
  linarith

lemma ac_le {F : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hF : AbsolutelyContinuousOnInterval F a b)
    (hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → deriv F s ≤ 0) : F b ≤ F a := by
  have hint : (∫ s in Set.Ioc a b, deriv F s) = F b - F a := by
    rw [← intervalIntegral.integral_of_le hab]
    exact hF.integral_deriv_eq_sub
  have hneg' : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), deriv F s ≤ 0 := by
    rw [ae_restrict_iff' measurableSet_Ioc]
    filter_upwards [hneg] with s hs hs'
    exact hs (Set.Ioc_subset_Icc_self hs')
  have h0 : (∫ s in Set.Ioc a b, deriv F s) ≤ 0 := integral_nonpos_of_ae hneg'
  linarith


lemma ac_pi {c : ℝ → Pt} {a b : ℝ}
    (h : ∀ i : Fin 4, AbsolutelyContinuousOnInterval (fun s => c s i) a b) :
    AbsolutelyContinuousOnInterval c a b := by
  rw [absolutelyContinuousOnInterval_iff]
  intro ε hε
  have h' := fun i => (absolutelyContinuousOnInterval_iff _ a b).1 (h i) (ε / 4) (by positivity)
  choose δ hδ hδ' using h'
  refine ⟨min (min (δ 0) (δ 1)) (min (δ 2) (δ 3)), by simp [hδ], fun E hE hs => ?_⟩
  have key : ∀ x y : Pt, dist x y ≤ ∑ i, dist (x i) (y i) := by
    intro x y
    rw [dist_pi_le_iff (Finset.sum_nonneg fun i _ => dist_nonneg)]
    intro i; exact Finset.single_le_sum (fun j _ => dist_nonneg) (Finset.mem_univ i)
  have hi : ∀ i : Fin 4, ∑ k ∈ Finset.range E.1, dist (c (E.2 k).1 i) (c (E.2 k).2 i) < ε / 4 := by
    intro i
    refine hδ' i E hE (lt_of_lt_of_le hs ?_)
    fin_cases i <;> simp
  calc ∑ k ∈ Finset.range E.1, dist (c (E.2 k).1) (c (E.2 k).2)
      ≤ ∑ k ∈ Finset.range E.1, ∑ i, dist (c (E.2 k).1 i) (c (E.2 k).2 i) :=
        Finset.sum_le_sum fun k _ => key _ _
    _ = ∑ i, ∑ k ∈ Finset.range E.1, dist (c (E.2 k).1 i) (c (E.2 k).2 i) := Finset.sum_comm
    _ < ε := by
      simp only [Fin.sum_univ_four]; linarith [hi 0, hi 1, hi 2, hi 3]

/-- A smooth function of a componentwise absolutely continuous curve is absolutely continuous. -/
lemma ac_comp {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) {c : ℝ → Pt} {a b : ℝ}
    (h : ∀ i : Fin 4, AbsolutelyContinuousOnInterval (fun s => c s i) a b) :
    AbsolutelyContinuousOnInterval (fun s => F (c s)) a b := by
  have hc := ac_pi h
  obtain ⟨R, hR⟩ :=
    (isCompact_uIcc.image_of_continuousOn hc.continuousOn).isBounded.subset_closedBall (0 : Pt)
  obtain ⟨K, hK⟩ := (hF.contDiffOn (s := Metric.closedBall (0 : Pt) R)).exists_lipschitzOnWith
    (by simp) (convex_closedBall 0 R) (isCompact_closedBall 0 R)
  exact hK.comp_absolutelyContinuousOnInterval (fun s hs => hR (Set.mem_image_of_mem _ hs)) hc

/-- Directional derivative `v^i ∂_i F`. -/
def dd (F : Pt → ℝ) (y v : Pt) : ℝ := ∑ i, pd i F y * v i

/-- Chain rule along a curve with differentiable components. -/
lemma hasDerivAt_comp_curve {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) {c : ℝ → Pt} {t : ℝ}
    (hd : ∀ i : Fin 4, DifferentiableAt ℝ (fun s => c s i) t) :
    HasDerivAt (fun s => F (c s)) (dd F (c t) (vel c t)) t := by
  have hc : HasDerivAt c (vel c t) t := hasDerivAt_pi.2 fun i => (hd i).hasDerivAt
  have := (cd_diff hF (c t)).hasFDerivAt.comp_hasDerivAt t hc
  rw [fderiv_apply_eq_sum (cd_diff hF (c t))] at this
  unfold dd
  refine HasDerivAt.congr_deriv this ?_
  exact Finset.sum_congr rfl fun i _ => mul_comm (vel c t i) (pd i F (c t))

/-- The straight line through `y` with velocity `v`. -/
def lineC (y v : Pt) (τ : ℝ) : Pt := fun i => y i + τ * v i

@[simp] lemma lineC_zero (y v : Pt) : lineC y v 0 = y := by funext i; simp [lineC]

lemma line_has (y v : Pt) (i : Fin 4) (t : ℝ) : HasDerivAt (fun τ => lineC y v τ i) (v i) t := by
  simpa [lineC] using ((hasDerivAt_id t).mul_const (v i)).const_add (y i)

lemma vel_line (y v : Pt) (t : ℝ) : vel (lineC y v) t = v :=
  funext fun i => (line_has y v i t).deriv

/-- Directional derivatives are computed along straight lines. -/
lemma dd_eq_of_line {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) (y v : Pt) {d : ℝ}
    (h : HasDerivAt (fun τ => F (lineC y v τ)) d 0) : dd F y v = d := by
  have h1 := hasDerivAt_comp_curve hF (c := lineC y v) (t := 0)
    (fun i => (line_has y v i 0).differentiableAt)
  rw [lineC_zero, vel_line] at h1
  exact h1.unique h

lemma line_dd {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) (y v : Pt) :
    HasDerivAt (fun τ => F (lineC y v τ)) (dd F y v) 0 := by
  have h1 := hasDerivAt_comp_curve hF (c := lineC y v) (t := 0)
    (fun i => (line_has y v i 0).differentiableAt)
  rwa [lineC_zero, vel_line] at h1

lemma timelike_lt {g : Metric} {c : ℝ → Pt} {s₁ s₂ : ℝ} (h : s₁ < s₂) (H : IsTimelikeFD g c s₁ s₂)
    {G : Pt → ℝ} (hG : ContDiff ℝ ∞ G) {d : Pt → Pt → ℝ}
    (hd : ∀ y v : Pt, HasDerivAt (fun τ => G (lineC y v τ)) (d y v) 0)
    (hpos : ∀ y v : Pt, 0 < v 0 → ∑ i, ∑ j, g y i j * v i * v j < 0 → 0 < d y v) :
    G (c s₁) < G (c s₂) := by
  have key : -G (c s₂) < -G (c s₁) := by
    refine ac_lt (F := fun s => -G (c s)) h (ac_comp hG.neg H.1) ?_
    have hdiff : ∀ i : Fin 4, ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ → DifferentiableAt ℝ (fun s => c s i) s := by
      intro i
      have := (H.1 i).ae_differentiableAt
      rwa [Set.uIcc_of_le h.le] at this
    filter_upwards [H.2, hdiff 0, hdiff 1, hdiff 2, hdiff 3] with s hs d0 d1 d2 d3 hmem
    have hd' : ∀ i : Fin 4, DifferentiableAt ℝ (fun s => c s i) s := by
      intro i; fin_cases i
      · exact d0 hmem
      · exact d1 hmem
      · exact d2 hmem
      · exact d3 hmem
    have e : deriv (fun s => -G (c s)) s = dd (fun z => -G z) (c s) (vel c s) :=
      (hasDerivAt_comp_curve hG.neg hd').deriv
    rw [e, dd_eq_of_line hG.neg _ _ (hd _ _).neg]
    linarith [hpos _ _ (hs hmem).1 (hs hmem).2]
  linarith

lemma vel_pull (hφ : ContDiff ℝ ∞ φ) {Γ : ℝ → Pt} {l : ℝ}
    (hΓ : ∀ i, DifferentiableAt ℝ (fun s => Γ s i) l) (a : Fin 4) :
    HasDerivAt (fun s => φ (Γ s) a) (∑ i, jac φ (Γ l) a i * vel Γ l i) l :=
  hasDerivAt_comp_curve (F := fun z => φ z a) (contDiff_pi.1 hφ a) hΓ

lemma along_pull (hφ : ContDiff ℝ ∞ φ) (T : Stress) {Γ : ℝ → Pt} {l : ℝ}
    (hΓ : ∀ i, DifferentiableAt ℝ (fun s => Γ s i) l) :
    along (pullS T φ) Γ l = along T (fun s => φ (Γ s)) l := by
  have hv : ∀ a, vel (fun s => φ (Γ s)) l a = ∑ i, jac φ (Γ l) a i * vel Γ l i :=
    fun a => (vel_pull hφ hΓ a).deriv
  simp only [along, pullS, hv, Fin.sum_univ_four]
  ring


lemma jac_mulVec (φ : Pt → Pt) (y v : Pt) (a : Fin 4) :
    (jac φ y).mulVec v a = dd (fun z => φ z a) y v := by
  simp [Matrix.mulVec, dotProduct, jac, dd]

end WghX

/-! ## H4. Null geodesics of `e^{2w} η`, `w = V ∘ sig`: straight null lines -/

section Geo
open Filter Topology

lemma sig_upd (q : Pt) (m : Fin 4) (t : ℝ) :
    sig (Function.update q m t) = sig q + ηd m * (t ^ 2 - q m ^ 2) := by
  fin_cases m <;> simp [sig, ηd, Function.update_apply] <;> ring

lemma pd_wrV {V : ℝ → ℝ} {q : Pt} {d : ℝ} (hV : HasDerivAt V d (sig q)) (m : Fin 4) :
    pd m (wr V) q = d * (2 * ηd m * q m) := by
  unfold pd wr
  have e : (fun t => V (sig (Function.update q m t))) =
      fun t => V (sig q + ηd m * (t ^ 2 - q m ^ 2)) := by
    funext t; rw [sig_upd]
  rw [e]
  have h1 : HasDerivAt (fun t => sig q + ηd m * (t ^ 2 - q m ^ 2)) (ηd m * (2 * q m)) (q m) := by
    have := ((hasDerivAt_pow 2 (q m)).sub_const (q m ^ 2)).const_mul (ηd m)
    simpa using this.const_add (sig q)
  have h2 : HasDerivAt V d (sig q + ηd m * (q m ^ 2 - q m ^ 2)) := by simpa using hV
  have h3 : HasDerivAt (fun t => V (sig q + ηd m * (t ^ 2 - q m ^ 2))) (d * (ηd m * (2 * q m))) (q m) :=
    h2.comp (q m) h1
  rw [h3.deriv]; ring

lemma cG_contract (i : Fin 4) (P n : Fin 4 → ℝ) :
    ∑ b, ∑ c, (∑ m, cG i b c m * P m) * n b * n c
      = 2 * n i * (∑ m, n m * P m) - ηd i * P i * (∑ b, ηd b * n b ^ 2) := by
  fin_cases i <;> simp [cG, ηd, Fin.sum_univ_four] <;> ring

/-- `η(x, n)`. -/
def etap (x n : Pt) : ℝ := ∑ m, ηd m * x m * n m

lemma sig_line (x n : Pt) (s : ℝ) (hn : ∑ b, ηd b * n b ^ 2 = 0) :
    sig (fun i => x i + s * n i) = sig x + 2 * etap x n * s := by
  have e : ∑ b, ηd b * n b ^ 2 = -(n 0) ^ 2 + n 1 ^ 2 + n 2 ^ 2 + n 3 ^ 2 := by
    simp [Fin.sum_univ_four, ηd]; try ring
  rw [e] at hn
  simp only [sig, etap, Fin.sum_univ_four, ηd]
  simp
  linear_combination s ^ 2 * hn

/-- Geodesic equation of `e^{2V(σ)} η` at one parameter value for a reparametrised null line
`q(t) = x + s(t) n` with `s' = exp(-2 V(σ(q)))`. -/
lemma line_geodesic_at {V : ℝ → ℝ} (hV : ContDiff ℝ ∞ V) {x n : Pt}
    (hn : ∑ b, ηd b * n b ^ 2 = 0) {s E : ℝ → ℝ}
    (hs : ∀ t, HasDerivAt s (E t) t)
    (l : ℝ) (hE : ∀ᶠ t in nhds l, E t = Real.exp (-(2 * V (sig x + 2 * etap x n * s t))))
    (i : Fin 4) :
    HasDerivAt (fun t => vel (fun t => fun j => x j + s t * n j) t i)
      (-(∑ b, ∑ c, Gam (cmet (wr V)) (fun j => x j + s l * n j) i b c
        * vel (fun t => fun j => x j + s t * n j) l b
        * vel (fun t => fun j => x j + s t * n j) l c)) l := by
  have hvel : ∀ t, vel (fun t => fun j => x j + s t * n j) t = fun j => E t * n j := fun t => by
    funext j
    exact (((hs t).mul_const (n j)).const_add (x j)).deriv
  simp only [hvel]
  set σl := sig x + 2 * etap x n * s l with hσl
  have hVd : HasDerivAt V (deriv V σl) σl := (hV.differentiable (by simp) σl).hasDerivAt
  have hσ : HasDerivAt (fun t => sig x + 2 * etap x n * s t) (2 * etap x n * E l) l :=
    ((hs l).const_mul (2 * etap x n)).const_add (sig x)
  have hEl : E l = Real.exp (-(2 * V σl)) := hE.self_of_nhds
  have hEd : HasDerivAt E (Real.exp (-(2 * V σl)) * (-(2 * (deriv V σl * (2 * etap x n * E l))))) l := by
    have h1 : HasDerivAt (fun t => V (sig x + 2 * etap x n * s t))
        (deriv V σl * (2 * etap x n * E l)) l := hVd.comp l hσ
    have h2 : HasDerivAt (fun t => -(2 * V (sig x + 2 * etap x n * s t)))
        (-(2 * (deriv V σl * (2 * etap x n * E l)))) l := (h1.const_mul 2).neg
    have h3 := h2.exp.congr_of_eventuallyEq hE
    convert h3 using 1
  rw [← hEl] at hEd
  refine (hEd.mul_const (n i)).congr_deriv ?_
  have hq : sig (fun j => x j + s l * n j) = σl := by rw [sig_line x n (s l) hn]
  have hpd : ∀ m, pd m (wr V) (fun j => x j + s l * n j)
      = deriv V σl * (2 * ηd m * (x m + s l * n m)) := fun m => by
    rw [pd_wrV (by rw [hq]; exact hVd) m]
  have hg : ∀ b c, Gam (cmet (wr V)) (fun j => x j + s l * n j) i b c
      = ∑ m, cG i b c m * (deriv V σl * (2 * ηd m * (x m + s l * n m))) := fun b c => by
    have hw : ContDiff ℝ ∞ (wr V) := hV.comp sig_contDiff
    rw [gam_cmet hw]
    simp only [hpd]
  have hc := cG_contract i (fun m => deriv V σl * (2 * ηd m * (x m + s l * n m))) n
  have e2 : ∑ b, ∑ c, Gam (cmet (wr V)) (fun j => x j + s l * n j) i b c * (E l * n b) * (E l * n c)
      = E l ^ 2 * ∑ b, ∑ c, (∑ m, cG i b c m * (deriv V σl * (2 * ηd m * (x m + s l * n m))))
          * n b * n c := by
    simp only [hg, Finset.mul_sum]
    refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun c _ => ?_
    ring
  rw [e2, hc, hn]
  have hm : ∑ m, n m * (deriv V σl * (2 * ηd m * (x m + s l * n m)))
      = 2 * deriv V σl * etap x n := by
    have e3 : ∑ m, ηd m * n m ^ 2 = 0 := hn
    simp only [etap] at *
    simp only [Fin.sum_univ_four] at e3 ⊢
    linear_combination (2 * deriv V σl * s l) * e3
  rw [hm]
  ring

section PullAt
variable {φ : Pt → Pt} {h : Metric}

/-- Pointwise version of Wgh's `geod_pull`. -/
lemma geod_pull_at (H : PullOK h φ) {Γ : ℝ → Pt}
    (hΓ : ∀ l i, DifferentiableAt ℝ (fun s => Γ s i) l) (l : ℝ)
    (hΓ2 : ∀ i, DifferentiableAt ℝ (fun s => vel Γ s i) l)
    (hgeo : ∀ a, HasDerivAt (fun s => vel (fun l => φ (Γ l)) s a)
      (-(∑ b, ∑ c, Gam h (φ (Γ l)) a b c * vel (fun l => φ (Γ l)) l b
        * vel (fun l => φ (Γ l)) l c)) l) (i : Fin 4) :
    HasDerivAt (fun s => vel Γ s i)
      (-(∑ b, ∑ c, Gam (pull h φ) (Γ l) i b c * vel Γ l b * vel Γ l c)) l := by
  have hvel : ∀ a, (fun s => vel (fun l => φ (Γ l)) s a)
      = fun s => ∑ i, jac φ (Γ s) a i * vel Γ s i :=
    fun a => funext fun s => (vel_pull H.smooth (hΓ s) a).deriv
  have hv : ∀ a, vel (fun l => φ (Γ l)) l a = ∑ i, jac φ (Γ l) a i * vel Γ l i :=
    fun a => congrFun (hvel a) l
  have hjd : ∀ a i, HasDerivAt (fun s => jac φ (Γ s) a i)
      (∑ j, jac2 φ (Γ l) a j i * vel Γ l j) l := fun a i =>
    hasDerivAt_comp_curve (contDiff_jac H.smooth a i) (hΓ l)
  have hacc : ∀ a, HasDerivAt (fun s => ∑ i, jac φ (Γ s) a i * vel Γ s i)
      (∑ i, ((∑ j, jac2 φ (Γ l) a j i * vel Γ l j) * vel Γ l i
        + jac φ (Γ l) a i * deriv (fun s => vel Γ s i) l)) l := fun a =>
    HasDerivAt.fun_sum fun i _ => (hjd a i).mul (hΓ2 i).hasDerivAt
  set u : Fin 4 → ℝ := fun i => deriv (fun s => vel Γ s i) l
    + ∑ j, ∑ k, Gam (pull h φ) (Γ l) i j k * vel Γ l j * vel Γ l k with hu
  have hmv : (jac φ (Γ l)).mulVec u = 0 := by
    funext a
    have g := hgeo a
    rw [hvel a] at g
    simp only [hv] at g
    have e := (hacc a).unique g
    have s := Finset.sum_congr rfl (fun j (_ : j ∈ Finset.univ) => Finset.sum_congr rfl
      (fun k (_ : k ∈ Finset.univ) => congrArg (· * (vel Γ l j * vel Γ l k))
        (jgam_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet (Γ l) a j k)))
    simp only [Matrix.mulVec, dotProduct, hu, Pi.zero_apply]
    simp only [Fin.sum_univ_four] at s e ⊢
    linear_combination e + s
  have hu0 : u = 0 := by
    have := congrArg (fun t => ((jac φ (Γ l))⁻¹).mulVec t) hmv
    simp only [Matrix.mulVec_mulVec, Matrix.mulVec_zero] at this
    rwa [Matrix.nonsing_inv_mul _ (H.jdet _), Matrix.one_mulVec] at this
  have h1 := (hΓ2 i).hasDerivAt
  have h2 := congrFun hu0 i
  simp only [hu, Pi.zero_apply] at h2
  refine h1.congr_deriv ?_
  linarith

end PullAt

end Geo

section NullK
open Filter Topology
/-- A global solution of `τ' = 1/a(τ)` through `t0` for `a ≥ m0 > 0` continuous. -/
lemma flow {a : ℝ → ℝ} {m0 : ℝ} (hc : Continuous a) (hm : 0 < m0) (h1 : ∀ t, m0 ≤ a t) (t0 : ℝ) :
    ∃ τ : ℝ → ℝ, τ 0 = t0 ∧ ∀ l, HasDerivAt τ (1 / a (τ l)) l := by
  have hL : ∀ t, HasDerivAt (fun t => ∫ s in t0..t, a s) (a t) t :=
    fun t => (hc.integral_hasStrictDerivAt t0 t).hasDerivAt
  set L : ℝ → ℝ := fun t => ∫ s in t0..t, a s with hLdef
  have hmono : StrictMono L :=
    strictMono_of_deriv_pos (fun t => by rw [(hL t).deriv]; linarith [h1 t])
  have hd : ∀ t, HasDerivAt (fun t => L t - m0 * t) (a t - m0 * 1) t :=
    fun t => (hL t).sub ((hasDerivAt_id' t).const_mul m0)
  have hsub : Monotone (fun t => L t - m0 * t) :=
    monotone_of_deriv_nonneg (fun t => (hd t).differentiableAt)
      (fun t => by rw [(hd t).deriv]; linarith [h1 t])
  have hL0 : L t0 = 0 := by simp [hLdef]
  have hge : ∀ t, t0 ≤ t → m0 * (t - t0) ≤ L t := fun t ht => by
    have := hsub ht
    simp only [hL0] at this
    linarith
  have hle : ∀ t, t ≤ t0 → L t ≤ m0 * (t - t0) := fun t ht => by
    have := hsub ht
    simp only [hL0] at this
    linarith
  have htop : Tendsto L atTop atTop := by
    refine tendsto_atTop_mono' atTop ((eventually_ge_atTop t0).mono hge) ?_
    exact (tendsto_atTop_add_const_right _ (-t0) tendsto_id).const_mul_atTop hm
  have hbot : Tendsto L atBot atBot := by
    refine tendsto_atBot_mono' atBot ((eventually_le_atBot t0).mono hle) ?_
    exact (tendsto_atBot_add_const_right _ (-t0) tendsto_id).const_mul_atBot hm
  have hcont : Continuous L := continuous_iff_continuousAt.2 fun t => (hL t).continuousAt
  have hsurj : Function.Surjective L := hcont.surjective htop hbot
  let e : ℝ ≃o ℝ := hmono.orderIsoOfSurjective L hsurj
  have he : ∀ l, L (e.symm l) = l := fun l => e.apply_symm_apply l
  refine ⟨e.symm, ?_, fun l => ?_⟩
  · apply hmono.injective
    rw [he 0, hL0]
  have hne : a (e.symm l) ≠ 0 := (lt_of_lt_of_le hm (h1 _)).ne'
  have := HasDerivAt.of_local_left_inverse (e.symm.continuous.continuousAt) (hL (e.symm l)) hne
    (Filter.Eventually.of_forall he)
  simpa [one_div] using this

/-- The auxiliary speed `ã(y) = e^y / U(-c + 2k e^y)²`. -/
def atil (U : ℝ → ℝ) (c k y : ℝ) : ℝ := Real.exp y / U (-c + 2 * k * Real.exp y) ^ 2

lemma atil_props {U : ℝ → ℝ} {c M k : ℝ} (hk : 0 < k) (hM : 0 < M)
    (hU : ContinuousOn U (Set.Ioi (-c))) (hpos : ∀ σ, -c < σ → 0 < U σ)
    (hlin : ∀ σ, -c < σ → U σ ≤ M * (σ + c)) (hbdd : ∀ σ, -c < σ → U σ ≤ M) :
    Continuous (atil U c k) ∧ ∀ y, min (1 / M ^ 2) (1 / (4 * k ^ 2 * M ^ 2)) ≤ atil U c k y := by
  have hin : ∀ y, -c < -c + 2 * k * Real.exp y := fun y => by
    have := Real.exp_pos y; nlinarith
  constructor
  · have hcomp : Continuous (fun y => U (-c + 2 * k * Real.exp y)) := by
      refine hU.comp_continuous (by fun_prop) (fun y => hin y)
    unfold atil
    exact Real.continuous_exp.div (hcomp.pow 2) (fun y => pow_ne_zero 2 (hpos _ (hin y)).ne')
  · intro y
    have hp := hpos _ (hin y)
    have hl := hlin _ (hin y)
    have hb := hbdd _ (hin y)
    have he := Real.exp_pos y
    have hU2 : 0 < U (-c + 2 * k * Real.exp y) ^ 2 := by positivity
    unfold atil
    rw [le_div_iff₀ hU2]
    rcases le_total 0 y with hy | hy
    · have h1 : 1 ≤ Real.exp y := Real.one_le_exp hy
      have : U (-c + 2 * k * Real.exp y) ^ 2 ≤ M ^ 2 := pow_le_pow_left₀ hp.le hb 2
      calc min (1 / M ^ 2) (1 / (4 * k ^ 2 * M ^ 2)) * U (-c + 2 * k * Real.exp y) ^ 2
          ≤ 1 / M ^ 2 * M ^ 2 := mul_le_mul (min_le_left _ _) this hU2.le (by positivity)
        _ = 1 := by field_simp
        _ ≤ Real.exp y := h1
    · have h1 : Real.exp y ≤ 1 := Real.exp_le_one_iff.mpr hy
      have hl' : U (-c + 2 * k * Real.exp y) ≤ M * (2 * k * Real.exp y) := by
        have := hl; ring_nf at this ⊢; linarith
      have : U (-c + 2 * k * Real.exp y) ^ 2 ≤ (M * (2 * k * Real.exp y)) ^ 2 :=
        pow_le_pow_left₀ hp.le hl' 2
      calc min (1 / M ^ 2) (1 / (4 * k ^ 2 * M ^ 2)) * U (-c + 2 * k * Real.exp y) ^ 2
          ≤ 1 / (4 * k ^ 2 * M ^ 2) * (M * (2 * k * Real.exp y)) ^ 2 :=
            mul_le_mul (min_le_right _ _) this hU2.le (by positivity)
        _ = Real.exp y * Real.exp y := by field_simp; ring
        _ ≤ Real.exp y * 1 := mul_le_mul_of_nonneg_left h1 he.le
        _ = Real.exp y := mul_one _

theorem null_complete :
    ∀ (c M : ℝ) (U : ℝ → ℝ), 0 < M → ContinuousOn U (Set.Ioi (-c)) →
      (∀ σ, -c < σ → 0 < U σ) → (∀ σ, -c < σ → U σ ≤ M * (σ + c)) →
      (∀ σ, -c < σ → U σ ≤ M) →
      ∀ σ₀ a : ℝ, -c < σ₀ →
        ∃ s : ℝ → ℝ, s 0 = 0 ∧ (∀ l, -c < σ₀ + 2 * a * s l) ∧
          ∀ l, HasDerivAt s (U (σ₀ + 2 * a * s l) ^ 2) l := by
  intro c M U hM hU hpos hlin hbdd σ₀ a hσ
  rcases lt_trichotomy a 0 with ha | ha | ha
  · -- `a < 0`: `s = s₊ - e^{τ(-l)}`
    have hk : 0 < -a := by linarith
    obtain ⟨hc, hlow⟩ := atil_props hk hM hU hpos hlin hbdd
    have hm : 0 < min (1 / M ^ 2) (1 / (4 * (-a) ^ 2 * M ^ 2)) := by positivity
    set sp := (σ₀ + c) / (-2 * a) with hsp
    have hsp0 : 0 < sp := by rw [hsp]; apply div_pos <;> linarith
    obtain ⟨τ, hτ0, hτ⟩ := flow hc hm hlow (Real.log sp)
    have key : ∀ l, σ₀ + 2 * a * (sp - Real.exp (τ (-l))) = -c + 2 * (-a) * Real.exp (τ (-l)) :=
      fun l => by have ha0 : a ≠ 0 := ha.ne; rw [hsp]; field_simp; ring
    refine ⟨fun l => sp - Real.exp (τ (-l)), ?_, fun l => ?_, fun l => ?_⟩
    · simp [hτ0, Real.exp_log hsp0]
    · rw [key]; have := Real.exp_pos (τ (-l)); nlinarith
    · have h1 : HasDerivAt (fun l => τ (-l)) (1 / atil U c (-a) (τ (- l)) * (-1)) l :=
        (hτ (-l)).comp l (hasDerivAt_neg l)
      have h2 := ((h1.exp).const_sub sp)
      refine h2.congr_deriv ?_
      rw [key]
      have hin : -c < -c + 2 * (-a) * Real.exp (τ (-l)) := by
        have := Real.exp_pos (τ (-l)); nlinarith
      have hp := hpos _ hin
      unfold atil
      field_simp
  · -- `a = 0`
    subst ha
    refine ⟨fun l => U σ₀ ^ 2 * l, by simp, fun l => by simpa using hσ, fun l => ?_⟩
    have h := (hasDerivAt_id' l).const_mul (U σ₀ ^ 2)
    simpa using h
  · -- `a > 0`: `s = s₋ + e^{τ(l)}`
    obtain ⟨hc, hlow⟩ := atil_props ha hM hU hpos hlin hbdd
    have hm : 0 < min (1 / M ^ 2) (1 / (4 * a ^ 2 * M ^ 2)) := by positivity
    set sm := (σ₀ + c) / (2 * a) with hsm
    have hsm0 : 0 < sm := by rw [hsm]; apply div_pos <;> linarith
    obtain ⟨τ, hτ0, hτ⟩ := flow hc hm hlow (Real.log sm)
    have key : ∀ l, σ₀ + 2 * a * (-sm + Real.exp (τ l)) = -c + 2 * a * Real.exp (τ l) :=
      fun l => by have ha0 : a ≠ 0 := ha.ne'; rw [hsm]; field_simp; ring
    refine ⟨fun l => -sm + Real.exp (τ l), ?_, fun l => ?_, fun l => ?_⟩
    · simp [hτ0, Real.exp_log hsm0]
    · rw [key]; have := Real.exp_pos (τ l); nlinarith
    · have h2 := ((hτ l).exp).const_add (-sm)
      refine h2.congr_deriv ?_
      rw [key]
      have hin : -c < -c + 2 * a * Real.exp (τ l) := by
        have := Real.exp_pos (τ l); nlinarith
      have hp := hpos _ hin
      unfold atil
      field_simp

end NullK
lemma pull_cmet_quad (w : Pt → ℝ) (φ : Pt → Pt) (y v : Pt) :
    ∑ i, ∑ j, pull (cmet w) φ y i j * v i * v j = exp (2 * w (φ y)) *
      (-(dd (fun z => φ z 0) y v) ^ 2 + dd (fun z => φ z 1) y v ^ 2 + dd (fun z => φ z 2) y v ^ 2
        + dd (fun z => φ z 3) y v ^ 2) := by
  simp only [dd, pull, jac, Matrix.of_apply, cmet_apply, Fin.sum_univ_four, ηd]
  simp
  ring

/-! ## H5. Null completeness of the chart metric (`A_complete`) -/

section AComp
open Filter Topology

def ψB (q : Pt) : Pt := ![(1 / 2) * Real.log ((rr q + q 0) / (rr q - q 0)), q 1, q 2, q 3]

lemma rr_ψB (q : Pt) : rr (ψB q) = rr q := by simp [rr, ψB]
lemma rr_φB (y : Pt) : rr (φB y) = rr y := by simp [rr, φB]

lemma abs_lt_rr {q : Pt} (hq : -1 < sig q) : q 0 ^ 2 < rr q ^ 2 := by
  rw [rr_sq]; simp only [sig] at hq; linarith

lemma rr_pm {q : Pt} (hq : -1 < sig q) : 0 < rr q + q 0 ∧ 0 < rr q - q 0 := by
  have h := abs_lt_rr hq
  have hr := rr_pos q
  constructor <;> nlinarith [sq_nonneg (rr q + q 0), sq_nonneg (rr q - q 0)]

lemma tanh_half_log {A : ℝ} (hA : 0 < A) : Real.tanh ((1 / 2) * Real.log A) = (A - 1) / (A + 1) := by
  set u := Real.exp ((1 / 2) * Real.log A) with hu
  have hu2 : u ^ 2 = A := by
    rw [hu, ← Real.exp_nat_mul]; push_cast
    rw [show (2:ℝ) * (1 / 2 * Real.log A) = Real.log A by ring, Real.exp_log hA]
  have hup : 0 < u := Real.exp_pos _
  rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_eq, Real.cosh_eq, ← hu, Real.exp_neg, ← hu]
  rw [← hu2]
  field_simp

lemma φB_ψB {q : Pt} (hq : -1 < sig q) : φB (ψB q) = q := by
  obtain ⟨h1, h2⟩ := rr_pm hq
  have hA : 0 < (rr q + q 0) / (rr q - q 0) := div_pos h1 h2
  funext i
  fin_cases i
  · simp only [φB, rr_ψB, Fin.zero_eta, Matrix.cons_val_zero]
    simp only [ψB, Matrix.cons_val_zero]
    rw [tanh_half_log hA]
    have : rr q - q 0 ≠ 0 := h2.ne'
    field_simp
    ring
  all_goals simp [φB, ψB]

lemma log_tanh (x : ℝ) : Real.log ((1 + Real.tanh x) / (1 - Real.tanh x)) = 2 * x := by
  rw [Real.tanh_eq_sinh_div_cosh]
  have hc := (Real.cosh_pos x).ne'
  have e : (1 + Real.sinh x / Real.cosh x) / (1 - Real.sinh x / Real.cosh x) = Real.exp (2 * x) := by
    rw [show 1 + Real.sinh x / Real.cosh x = (Real.cosh x + Real.sinh x) / Real.cosh x by field_simp,
      show 1 - Real.sinh x / Real.cosh x = (Real.cosh x - Real.sinh x) / Real.cosh x by field_simp,
      Real.cosh_add_sinh, Real.cosh_sub_sinh]
    rw [div_div_div_cancel_right₀ hc, ← Real.exp_sub]; ring_nf
  rw [e, Real.log_exp]

lemma ψB_φB (y : Pt) : ψB (φB y) = y := by
  funext i
  fin_cases i
  · simp only [ψB, rr_φB, Fin.zero_eta, Matrix.cons_val_zero]
    simp only [φB, Matrix.cons_val_zero]
    have hr := (rr_pos y).ne'
    rw [show (rr y + rr y * Real.tanh (y 0)) / (rr y - rr y * Real.tanh (y 0))
      = (1 + Real.tanh (y 0)) / (1 - Real.tanh (y 0)) by
        rw [show rr y + rr y * Real.tanh (y 0) = rr y * (1 + Real.tanh (y 0)) by ring,
          show rr y - rr y * Real.tanh (y 0) = rr y * (1 - Real.tanh (y 0)) by ring,
          mul_div_mul_left _ _ hr],
      log_tanh]
    ring
  all_goals simp [φB, ψB]

lemma Linv_contDiff (i j : Fin 4) : ContDiff ℝ ∞ (fun y => Linv y i j) := by
  have hr : ContDiff ℝ ∞ rr := rr_contDiff
  have ht : ContDiff ℝ ∞ th := tanh_contDiff.comp (contDiff_apply ℝ (fun _ : Fin 4 => ℝ) 0)
  have hc : ∀ k : Fin 4, ContDiff ℝ ∞ (fun y : Pt => y k) := fun k => contDiff_apply ℝ (fun _ : Fin 4 => ℝ) k
  have hD : ContDiff ℝ ∞ (fun y => rr y * (1 - th y ^ 2)) := hr.mul (contDiff_const.sub (ht.pow 2))
  have hDn : ∀ y, rr y * (1 - th y ^ 2) ≠ 0 := fun y => (mul_pos (rr_pos y) (one_sub_th_pos y)).ne'
  have hrn : ∀ y, rr y ≠ 0 := fun y => (rr_pos y).ne'
  have hth : ∀ y, 1 - th y ^ 2 ≠ 0 := fun y => (one_sub_th_pos y).ne'
  have hr' : ContDiff ℝ ∞ (fun y => (rr y)⁻¹) := hr.inv hrn
  have ht' : ContDiff ℝ ∞ (fun y => (1 - th y ^ 2)⁻¹) := (contDiff_const.sub (ht.pow 2)).inv hth
  fin_cases i <;> fin_cases j <;> simp [Linv] <;> fun_prop

end AComp

section AComp2
open Filter Topology

lemma W_diffAt {W : ℝ → ℝ} (hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1))) {σ : ℝ} (hσ : -1 < σ) :
    DifferentiableAt ℝ W σ :=
  ((hW.contDiffAt (Ioi_mem_nhds hσ)).differentiableAt (by simp))

/-- Reparametrised null lines of `gB W` (Minkowski data `x`, `n`). -/
theorem geo_gB {W : ℝ → ℝ} {M : ℝ} (hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1))) (hM : 0 < M)
    (hlin : ∀ σ, -1 < σ → Real.exp (-W σ) ≤ M * (σ + 1))
    (hbdd : ∀ σ, -1 < σ → Real.exp (-W σ) ≤ M) (x n : Pt) (hx : -1 < sig x)
    (hn : ∑ b, ηd b * n b ^ 2 = 0) :
    ∃ (Γ : ℝ → Pt) (s : ℝ → ℝ), s 0 = 0 ∧ (∀ l, -1 < sig x + 2 * etap x n * s l) ∧
      (∀ l, HasDerivAt s (Real.exp (-(2 * W (sig x + 2 * etap x n * s l)))) l) ∧
      (∀ l, φB (Γ l) = fun j => x j + s l * n j) ∧ IsCompleteGeodesic (gB W) Γ ∧
      (∀ l, (jac φB (Γ l)).mulVec (vel Γ l)
        = fun j => Real.exp (-(2 * W (sig x + 2 * etap x n * s l))) * n j) := by
  set a := etap x n with ha
  have hUc : ContinuousOn (fun σ => Real.exp (-W σ)) (Set.Ioi (-1)) :=
    Real.continuous_exp.comp_continuousOn hW.continuousOn.neg
  obtain ⟨s, hs0, hsdom, hsd⟩ := null_complete 1 M (fun σ => Real.exp (-W σ)) hM hUc
    (fun σ _ => Real.exp_pos _) hlin hbdd (sig x) a (hx)
  set E : ℝ → ℝ := fun t => Real.exp (-(2 * W (sig x + 2 * etap x n * s t))) with hEd
  have hsE : ∀ t, HasDerivAt s (E t) t := fun t => by
    refine (hsd t).congr_deriv ?_
    simp only [hEd, ← ha]
    rw [← Real.exp_nat_mul]; push_cast; ring_nf
  set Λ : ℝ → Pt := fun t => fun j => x j + s t * n j with hΛ
  have hσΛ : ∀ t, sig (Λ t) = sig x + 2 * a * s t := fun t => sig_line x n (s t) hn
  have hdom : ∀ t, -1 < sig (Λ t) := fun t => by rw [hσΛ]; exact hsdom t
  set Γ : ℝ → Pt := fun t => ψB (Λ t) with hΓd
  have hφΓ : ∀ t, φB (Γ t) = Λ t := fun t => φB_ψB (hdom t)
  have hΛd : ∀ t j, HasDerivAt (fun t => Λ t j) (E t * n j) t := fun t j =>
    ((hsE t).mul_const (n j)).const_add (x j)
  have hΛD : ∀ t, DifferentiableAt ℝ Λ t := fun t =>
    differentiableAt_pi.2 fun j => (hΛd t j).differentiableAt
  have hΓdiff : ∀ t i, DifferentiableAt ℝ (fun t => Γ t i) t := by
    intro t i
    fin_cases i
    · obtain ⟨h1, h2⟩ := rr_pm (hdom t)
      have hr : DifferentiableAt ℝ (fun t => rr (Λ t)) t :=
        (rr_contDiff.differentiable (by simp) (Λ t)).comp t (hΛD t)
      have h0 : DifferentiableAt ℝ (fun t => Λ t 0) t := (hΛd t 0).differentiableAt
      have hq : DifferentiableAt ℝ (fun t => (rr (Λ t) + Λ t 0) / (rr (Λ t) - Λ t 0)) t :=
        (hr.add h0).div (hr.sub h0) h2.ne'
      have hl := (hq.log (div_pos h1 h2).ne').const_mul (1 / 2)
      simpa [hΓd, ψB] using hl
    all_goals simpa [hΓd, ψB] using (hΛd t _).differentiableAt
  have hJv : ∀ t, (jac φB (Γ t)).mulVec (vel Γ t) = fun j => E t * n j := fun t => by
    funext a'
    have h1 := vel_pull φB_contDiff (hΓdiff t) a'
    have e : (fun s => φB (Γ s) a') = fun s => Λ s a' := funext fun s => by rw [hφΓ]
    rw [e] at h1
    rw [Matrix.mulVec, dotProduct]
    exact h1.unique (hΛd t a')
  have hvel : ∀ t, vel Γ t = (Linv (Γ t)).mulVec (fun j => E t * n j) := fun t => by
    rw [← hJv t, jac_φB, Matrix.mulVec_mulVec, Linv_Jm, Matrix.one_mulVec]
  have hEdiff : ∀ t, DifferentiableAt ℝ E t := fun t => by
    have hWd := W_diffAt hW (hsdom t)
    have hs' : DifferentiableAt ℝ (fun t => sig x + 2 * etap x n * s t) t :=
      ((hsE t).differentiableAt.const_mul _).const_add _
    exact ((hWd.comp t hs').const_mul 2).neg.exp
  have hΓ2 : ∀ t i, DifferentiableAt ℝ (fun t => vel Γ t i) t := fun t i => by
    have e : (fun t => vel Γ t i) = fun t => ∑ j, Linv (Γ t) i j * (E t * n j) := by
      funext t; rw [hvel t]; rfl
    rw [e]
    refine DifferentiableAt.fun_sum fun j _ => ?_
    have hΓD : DifferentiableAt ℝ Γ t := differentiableAt_pi.2 fun k => hΓdiff t k
    exact (((Linv_contDiff i j).differentiable (by simp) (Γ t)).comp t hΓD).mul
      ((hEdiff t).mul_const _)
  refine ⟨Γ, s, hs0, hsdom, hsE, hφΓ, fun l i => ⟨hΓdiff l i, ?_⟩, hJv⟩
  obtain ⟨κ, hκ, hκlt, hg⟩ := gB_germ W (Γ l)
  have hG : Gam (gB W) (Γ l) = Gam (pull (cmet (wr (fun σ => W (clampS κ σ)))) φB) (Γ l) :=
    (ev_gam hg).self_of_nhds
  rw [hG]
  have H : PullOK (cmet (wr (fun σ => W (clampS κ σ)))) φB :=
    ⟨φB_contDiff, cmet_smooth ((Wcl_contDiff hW hκ).comp contDiff_sig), cmet_symm, jdet_φB,
      cmet_det_unit⟩
  refine geod_pull_at H hΓdiff l (hΓ2 l) ?_ i
  intro a'
  have e : (fun l => φB (Γ l)) = Λ := funext hφΓ
  rw [e, hφΓ l]
  rw [hφΓ l, hσΛ l] at hκlt
  have hev : ∀ᶠ t in 𝓝 l, E t = Real.exp (-(2 * (fun σ => W (clampS κ σ))
      (sig x + 2 * etap x n * s t))) := by
    have hc : ContinuousAt (fun t => sig x + 2 * etap x n * s t) l :=
      ((hsE l).continuousAt.const_mul _).const_add _
    have hlt : κ < sig x + 2 * etap x n * s l := by rw [← ha]; exact hκlt
    filter_upwards [hc.eventually (lt_mem_nhds hlt)] with t ht
    simp only [hEd]
    rw [clampS_eq hκ ht.le]
  exact line_geodesic_at (Wcl_contDiff hW hκ) hn hsE l hev a'

/-- **Null completeness of the chart metric `gB W`.** -/
theorem acomplete_gB {W : ℝ → ℝ} {M : ℝ} (hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1))) (hM : 0 < M)
    (hlin : ∀ σ, -1 < σ → Real.exp (-W σ) ≤ M * (σ + 1))
    (hbdd : ∀ σ, -1 < σ → Real.exp (-W σ) ≤ M) (S : Stress) : A_complete (gB W) S := by
  intro p v hv hnull
  set n0 : Pt := (jac φB p).mulVec v with hn0d
  have hq := pull_cmet_quad (wr W) φB p v
  have hn0 : ∑ b, ηd b * n0 b ^ 2 = 0 := by
    have h1 : Real.exp (2 * wr W (φB p)) * (-(dd (fun z => φB z 0) p v) ^ 2 + dd (fun z => φB z 1) p v ^ 2
        + dd (fun z => φB z 2) p v ^ 2 + dd (fun z => φB z 3) p v ^ 2) = 0 := by
      rw [← hq]; exact hnull
    have h2 := (mul_eq_zero.mp h1).resolve_left (Real.exp_pos _).ne'
    simp only [Fin.sum_univ_four, ηd, hn0d, jac_mulVec]
    simp
    linarith
  set E0 := Real.exp (-(2 * W (sig (φB p)))) with hE0
  have hE0p : 0 < E0 := Real.exp_pos _
  set n : Pt := fun j => n0 j / E0 with hnd
  have hn : ∑ b, ηd b * n b ^ 2 = 0 := by
    have e : ∑ b, ηd b * n b ^ 2 = (∑ b, ηd b * n0 b ^ 2) / E0 ^ 2 := by
      simp only [hnd, div_pow, Finset.sum_div]
      refine Finset.sum_congr rfl fun b _ => by ring
    rw [e, hn0, zero_div]
  obtain ⟨Γ, s, hs0, -, -, hφΓ, hgeo, hJv⟩ := geo_gB hW hM hlin hbdd (φB p) n (sig_φB_gt p) hn
  have e1 : Γ 0 = p := by
    have h := congrArg ψB (hφΓ 0)
    rw [ψB_φB] at h
    rw [h]
    have e : (fun j => φB p j + s 0 * n j) = φB p := by funext j; simp [hs0]
    rw [e, ψB_φB]
  refine ⟨Γ, hgeo, e1, ?_⟩
  have h := hJv 0
  rw [hs0, mul_zero, add_zero, ← hE0, e1] at h
  have e2 : (fun j => E0 * n j) = n0 := by funext j; simp only [hnd]; field_simp
  rw [e2] at h
  have := congrArg (fun w => (Linv p).mulVec w) h
  simp only [Matrix.mulVec_mulVec, jac_φB, Linv_Jm, Matrix.one_mulVec] at this
  rw [this, hn0d, jac_φB, Matrix.mulVec_mulVec, Linv_Jm, Matrix.one_mulVec]

end AComp2

/-! ## H6. Achronality: chart curves timelike for `gB W` cannot join two points of a null line -/

section Ach
open Filter Topology

lemma future_of_chart {y v : Pt} (hv0 : 0 < v 0)
    (ht : -((jac φB y).mulVec v 0) ^ 2 + (jac φB y).mulVec v 1 ^ 2 + (jac φB y).mulVec v 2 ^ 2
      + (jac φB y).mulVec v 3 ^ 2 < 0) :
    0 < (jac φB y).mulVec v 0 := by
  set w := (jac φB y).mulVec v with hw
  have hv : v = (Linv y).mulVec w := by
    rw [hw, jac_φB, Matrix.mulVec_mulVec, Linv_Jm, Matrix.one_mulVec]
  have hr := rr_pos y
  have h1 := one_sub_th_pos y
  have hrr := rr_sq y
  have hw123 : w 1 = v 1 ∧ w 2 = v 2 ∧ w 3 = v 3 := by
    simp [hw, jac_φB, Jm, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have hv0' : v 0 = (w 0 - th y * (y 1 * w 1 + y 2 * w 2 + y 3 * w 3) / rr y) / (rr y * (1 - th y ^ 2)) := by
    rw [hv]; simp [Linv, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; field_simp; ring
  have hD : 0 < rr y * (1 - th y ^ 2) := by positivity
  have key : th y * (y 1 * w 1 + y 2 * w 2 + y 3 * w 3) < rr y * w 0 := by
    have : 0 < (w 0 - th y * (y 1 * w 1 + y 2 * w 2 + y 3 * w 3) / rr y) := by
      rw [hv0'] at hv0; exact (div_pos_iff_of_pos_right hD).mp hv0
    have e : w 0 - th y * (y 1 * w 1 + y 2 * w 2 + y 3 * w 3) / rr y
        = (rr y * w 0 - th y * (y 1 * w 1 + y 2 * w 2 + y 3 * w 3)) / rr y := by field_simp
    rw [e] at this
    have := (div_pos_iff_of_pos_right hr).mp this
    linarith
  by_contra hneg
  push_neg at hneg
  set P := y 1 * w 1 + y 2 * w 2 + y 3 * w 3
  set Q := w 1 ^ 2 + w 2 ^ 2 + w 3 ^ 2
  have hCS : P ^ 2 ≤ (rr y ^ 2 - 1) * Q := by
    rw [hrr]; nlinarith [sq_nonneg (y 1 * w 2 - y 2 * w 1), sq_nonneg (y 1 * w 3 - y 3 * w 1),
      sq_nonneg (y 2 * w 3 - y 3 * w 2)]
  have hQ : Q < w 0 ^ 2 := by simp only [Q]; linarith
  have hth : th y ^ 2 < 1 := by linarith
  have hneg2 : th y * P < 0 := by nlinarith
  have hrw : rr y * w 0 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hr.le hneg
  have h3 : (rr y * w 0) ^ 2 < (th y * P) ^ 2 := by
    nlinarith [mul_pos_of_neg_of_neg (sub_neg.mpr key) (by linarith : th y * P + rr y * w 0 < 0)]
  have h4 : (th y * P) ^ 2 ≤ P ^ 2 := by nlinarith [sq_nonneg P]
  nlinarith [sq_nonneg (w 0), sq_nonneg P]

lemma eta_neg {w m : Pt} (hw0 : 0 < w 0) (hw : -(w 0) ^ 2 + w 1 ^ 2 + w 2 ^ 2 + w 3 ^ 2 < 0)
    (hm0 : 0 < m 0) (hm : -(m 0) ^ 2 + m 1 ^ 2 + m 2 ^ 2 + m 3 ^ 2 = 0) :
    -(w 0 * m 0) + w 1 * m 1 + w 2 * m 2 + w 3 * m 3 < 0 := by
  have hCS : (w 1 * m 1 + w 2 * m 2 + w 3 * m 3) ^ 2 ≤ (w 1 ^ 2 + w 2 ^ 2 + w 3 ^ 2) * (m 0 ^ 2) := by
    have : m 0 ^ 2 = m 1 ^ 2 + m 2 ^ 2 + m 3 ^ 2 := by linarith
    rw [this]
    nlinarith [sq_nonneg (w 1 * m 2 - w 2 * m 1), sq_nonneg (w 1 * m 3 - w 3 * m 1),
      sq_nonneg (w 2 * m 3 - w 3 * m 2)]
  have h2 : (w 1 * m 1 + w 2 * m 2 + w 3 * m 3) ^ 2 < (w 0 * m 0) ^ 2 := by
    have : (w 1 ^ 2 + w 2 ^ 2 + w 3 ^ 2) * m 0 ^ 2 < w 0 ^ 2 * m 0 ^ 2 :=
      mul_lt_mul_of_pos_right (by linarith) (by positivity)
    nlinarith
  have h3 : 0 < w 0 * m 0 := mul_pos hw0 hm0
  have h4 := (abs_lt.mp (abs_lt_of_sq_lt_sq h2 h3.le)).2
  linarith

/-- Achronality of a curve whose chart image is a segment of a Minkowski null line. -/
theorem achronal_gB (W : ℝ → ℝ) {Γ : ℝ → Pt} {x n : Pt} {s : ℝ → ℝ}
    (hΓ : ∀ l, φB (Γ l) = fun j => x j + s l * n j)
    (hn : -(n 0) ^ 2 + n 1 ^ 2 + n 2 ^ 2 + n 3 ^ 2 = 0) (hn0 : n ≠ 0) :
    Achronal (gB W) Γ := by
  -- a future-directed null representative
  have hn00 : n 0 ≠ 0 := by
    intro h0
    apply hn0
    have : n 1 ^ 2 + n 2 ^ 2 + n 3 ^ 2 = 0 := by rw [h0] at hn; linarith
    have h1 : n 1 = 0 := by nlinarith [sq_nonneg (n 1), sq_nonneg (n 2), sq_nonneg (n 3)]
    have h2 : n 2 = 0 := by nlinarith [sq_nonneg (n 1), sq_nonneg (n 2), sq_nonneg (n 3)]
    have h3 : n 3 = 0 := by nlinarith [sq_nonneg (n 1), sq_nonneg (n 2), sq_nonneg (n 3)]
    funext i; fin_cases i <;> simp [h0, h1, h2, h3]
  obtain ⟨m, hm0, hm, hmn⟩ : ∃ m : Pt, 0 < m 0 ∧ -(m 0) ^ 2 + m 1 ^ 2 + m 2 ^ 2 + m 3 ^ 2 = 0 ∧
      -(n 0 * m 0) + n 1 * m 1 + n 2 * m 2 + n 3 * m 3 = 0 := by
    rcases lt_or_gt_of_ne hn00 with h | h
    · refine ⟨fun i => -n i, by simp; linarith, by simp; linarith, by simp; linarith⟩
    · exact ⟨n, h, hn, by linarith⟩
  set G : Pt → ℝ := fun y => -(-(φB y 0 * m 0) + φB y 1 * m 1 + φB y 2 * m 2 + φB y 3 * m 3) with hG
  have hGc : ContDiff ℝ ∞ G := by
    have h := φB_comp
    simp only [hG]
    exact ((((h 0).mul contDiff_const).neg.add ((h 1).mul contDiff_const)).add
      ((h 2).mul contDiff_const)).add ((h 3).mul contDiff_const) |>.neg
  rintro c s₁ s₂ hlt hT ⟨⟨l₁, e₁⟩, ⟨l₂, e₂⟩⟩
  have hd : ∀ y v : Pt, HasDerivAt (fun τ => G (lineC y v τ)) (dd G y v) 0 := fun y v => by
    have h := hasDerivAt_comp_curve hGc (c := lineC y v) (t := 0)
      (fun i => (line_has y v i 0).differentiableAt)
    rwa [lineC_zero, vel_line] at h
  have hlt' := timelike_lt hlt hT hGc hd (fun y v hv0 hneg => by
    have hq := pull_cmet_quad (wr W) φB y v
    have hneg' : -(dd (fun z => φB z 0) y v) ^ 2 + dd (fun z => φB z 1) y v ^ 2
        + dd (fun z => φB z 2) y v ^ 2 + dd (fun z => φB z 3) y v ^ 2 < 0 := by
      have : Real.exp (2 * wr W (φB y)) * (-(dd (fun z => φB z 0) y v) ^ 2 + dd (fun z => φB z 1) y v ^ 2
          + dd (fun z => φB z 2) y v ^ 2 + dd (fun z => φB z 3) y v ^ 2) < 0 := by
        rw [← hq]; exact hneg
      by_contra hc
      push_neg at hc
      have := mul_nonneg (Real.exp_pos (2 * wr W (φB y))).le hc
      linarith
    simp only [← jac_mulVec] at hneg'
    have hf := future_of_chart hv0 hneg'
    have he := eta_neg hf hneg' hm0 hm
    have hdd : dd G y v = -(-(dd (fun z => φB z 0) y v * m 0) + dd (fun z => φB z 1) y v * m 1
        + dd (fun z => φB z 2) y v * m 2 + dd (fun z => φB z 3) y v * m 3) := by
      have h1 : ∀ a : Fin 4, HasDerivAt (fun τ => φB (lineC y v τ) a) (dd (fun z => φB z a) y v) 0 :=
        fun a => by
          have h := hasDerivAt_comp_curve (φB_comp a) (c := lineC y v) (t := 0)
            (fun i => (line_has y v i 0).differentiableAt)
          rwa [lineC_zero, vel_line] at h
      have h2 : HasDerivAt (fun τ => G (lineC y v τ)) (-(-(dd (fun z => φB z 0) y v * m 0)
          + dd (fun z => φB z 1) y v * m 1 + dd (fun z => φB z 2) y v * m 2
          + dd (fun z => φB z 3) y v * m 3)) 0 :=
        (((((h1 0).mul_const (m 0)).neg.add ((h1 1).mul_const (m 1))).add
          ((h1 2).mul_const (m 2))).add ((h1 3).mul_const (m 3))).neg
      exact (hd y v).unique h2
    rw [hdd]
    simp only [← jac_mulVec]
    linarith)
  have hGΓ : ∀ l, G (Γ l) = -(-(x 0 * m 0) + x 1 * m 1 + x 2 * m 2 + x 3 * m 3) := fun l => by
    simp only [hG, hΓ l]
    linear_combination (-(s l)) * hmn
  rw [← e₁, ← e₂, hGΓ, hGΓ] at hlt'
  exact lt_irrefl _ hlt'

end Ach

end MasterConjecture
