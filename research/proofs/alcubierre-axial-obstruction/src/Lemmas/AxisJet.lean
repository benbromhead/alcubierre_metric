import Lemmas.Base
open scoped ContDiff
open Axial

private theorem dirEq {f : Scalar} (hf : ContDiff ℝ ∞ f) (i : Ix) (p : Point) :
    coordD i f p = fderiv ℝ f p (Pi.single i (1 : ℝ)) := by
  have line := (((hasDerivAt_id' (0 : ℝ)).smul_const (Pi.single i (1 : ℝ) : Point)).const_add p)
  simpa [coordD, Function.comp_def] using
    (((hf.differentiable (by simp)) _).hasFDerivAt.comp_hasDerivAt 0 line).deriv

private theorem mixedEq {f : Scalar} (hf : ContDiff ℝ ∞ f) (p : Point) (i j : Ix) :
    coordD i (coordD j f) p = fderiv ℝ (fderiv ℝ f) p (Pi.single i 1) (Pi.single j 1) := by
  have hd : ContDiff ℝ ∞ (fderiv ℝ f) := hf.fderiv_right (by simp)
  rw [funext (dirEq hf j), dirEq (hd.clm_apply contDiff_const),
      fderiv_clm_apply (hd.differentiable (by simp) p) (differentiableAt_const _)]
  simp

private theorem transverse {f : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) (s : ℝ) :
    deriv (fun r => f (s + r^2)) 0 = 0 ∧
    deriv (fun r => deriv (fun u => f (s + (r+u)^2)) 0) 0 = 2 * deriv f s := by
  have eq (r : ℝ) : deriv (fun u => f (s + (r+u)^2)) 0 = deriv f (s+r^2) * (2*r) := by
    have h := (((hasDerivAt_id' (0:ℝ)).const_add r).pow 2).const_add s
    simpa [Function.comp_def] using (((hf.differentiable (by simp)) _).hasDerivAt.comp 0 h).deriv
  refine ⟨by simpa using eq 0, ?_⟩
  simp_rw [eq]
  have hd : Differentiable ℝ (deriv f) := (contDiff_infty_iff_deriv.mp hf).2.differentiable (by simp)
  have ha := ((hasDerivAt_id' (0:ℝ)).pow 2).const_add s
  have hh := ((hd _).hasDerivAt.comp 0 ha).fun_mul ((hasDerivAt_id' (0:ℝ)).const_mul 2)
  simpa [Function.comp_def, mul_comm] using hh.deriv

theorem Axial.axis_jet {B : Profile} {X : ℝ → ℝ} (h : Pulse B X) :
    let b := shift B X
    ContDiff ℝ ∞ b ∧ (∀ i p, coordD i b p = fderiv ℝ b p (Pi.single i (1 : ℝ))) ∧
    (∀ i, ContDiff ℝ ∞ (coordD i b)) ∧ ∀ t z : ℝ,
      let p := axis t z
      let c := bs B t ((z-X t)^2)
      coordD 1 b p = bx B X t z ∧ coordD 2 b p = 0 ∧ coordD 3 b p = 0 ∧
      coordD 2 (coordD 2 b) p = 2*c ∧ coordD 3 (coordD 3 b) p = 2*c ∧
      coordD 0 (coordD 1 b) p = coordD 1 (coordD 0 b) p := by
  have hb : ContDiff ℝ ∞ (shift B X) := by
    have hp (i : Ix) : ContDiff ℝ ∞ (fun p : Point => p i) := contDiff_apply ℝ (fun _ => ℝ) i
    exact h.smooth.comp ((hp 0).prodMk (((((hp 1).sub (h.center.comp (hp 0))).pow 2).add
      ((hp 2).pow 2)).add ((hp 3).pow 2)))
  refine ⟨hb, dirEq hb, ?_, ?_⟩
  · intro i
    rw [funext (dirEq hb i)]
    exact (hb.fderiv_right (by simp)).clm_apply contDiff_const
  intro t z
  have hf : ContDiff ℝ ∞ (fun s => B (t,s)) := h.smooth.comp (contDiff_const.prodMk contDiff_id)
  obtain ⟨h1, h2⟩ := transverse hf ((z-X t)^2)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · have ha := (((hasDerivAt_id' (0:ℝ)).const_add z).sub_const (X t)).pow 2
    simp only [coordD, shift, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.single_apply]
    simpa [axis, bx, bs, Function.comp_def, mul_comm] using
      (((hf.differentiable (by simp)) _).hasDerivAt.comp 0 ha).deriv
  case refine_6 =>
    rw [mixedEq hb, mixedEq hb]
    exact (hb.contDiffAt.isSymmSndFDerivAt (by simp)).eq _ _
  all_goals
    simp only [coordD, shift, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.single_apply]
    first | simpa [axis] using h1 | simpa [axis, bs] using h2
