import Lemmas.DirectionalJet
import Lemmas.ShellRegional
open Set Filter MeasureTheory FiniteMatterClock ShellCalc
open scoped BigOperators Interval ContDiff Topology
noncomputable section
namespace ShellCalc
private def line (x : X) (i : I) (s : ℝ) := x + s • basis i
@[simp] private theorem line0 (x : X) (i : I) : line x i 0 = x := by simp [line]
private theorem lineCont (x : X) (i : I) : Continuous (line x i) := continuous_const.add (continuous_id.smul continuous_const)
private theorem coord (x : X) (i j : I) : HasDerivAt (fun s => line x i s j) (basis i j) 0 := by
  simpa [line] using (((hasDerivAt_id (0:ℝ)).mul_const (basis i j)).const_add (x j))
private theorem rDer (x : X) (i : Fin 3) (h : 0 < rad x) : HasDerivAt (fun s => rad (line x i.succ s)) (x i.succ / rad x) 0 := by
  have hS := HasDerivAt.fun_sum (u := (Finset.univ : Finset (Fin 3))) (fun j _ => (coord x i.succ j.succ).pow 2)
  have hP : 0 < ∑ j : Fin 3, x j.succ ^ 2 := Real.sqrt_pos.mp h
  have hT := hS.sqrt (by simpa using hP.ne')
  convert hT using 1 <;> simp [basis, mul_ite, rad, Pi.pow_apply] <;> ring
private theorem first (x : X) (i : Fin 3) (h : 0 < rad x) : D i.succ (fun y => starU (rad y)) x = -enclosed (rad x) * x i.succ / rad x ^ 3 := by
  have hR := rDer x i h
  have hU := (U_der (rad (line x i.succ 0))).comp 0 hR
  refine hU.deriv.trans ?_
  rw [line0,H_eq]; ring
private theorem locallyConst (f : X → ℝ) (x : X) (i : I) {c : ℝ} (hc : ∀ᶠ y in 𝓝 x, f y = c) : D i f x = 0 := by
  apply HasDerivAt.deriv
  apply (hasDerivAt_const 0 c).congr_of_eventuallyEq
  exact ((show Tendsto (line x i) (𝓝 0) (𝓝 x) by simpa using (lineCont x i).tendsto 0).eventually hc)
end ShellCalc
open ShellCalc

theorem shellPoisson (x : X) : (∑ i : Fin 3, D i.succ (D i.succ (fun y => starU (rad y))) x) = -4 * Real.pi * starDensity (rad x) * (starU (rad x))^3 := by
  by_cases core : rad x < 1
  · have h (z : X) (hz : rad z < 1) : ∀ᶠ y in 𝓝 z, rad y < 1 := radCont.continuousAt.eventually_lt continuousAt_const hz
    have h1 (z : X) (i : I) (hz : rad z < 1) : D i (fun y => starU (rad y)) z = 0 := locallyConst _ _ _ ((h z hz).mono fun y hy => shellProfile.2.2.2.2.1 _ hy.le)
    have h2 (i : Fin 3) := locallyConst (D i.succ (fun y => starU (rad y))) x i.succ ((h x core).mono fun y hy => h1 y _ hy)
    simp [h2,densityLeft core.le]
  · have h : 0 < rad x := by linarith
    have hsq : (rad x)^2 = ∑ j : Fin 3, x j.succ ^ 2 := Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)
    have second (i : Fin 3) : D i.succ (D i.succ (fun y => starU (rad y))) x = -(bump (rad x)/Z) * (x i.succ)^2 / (rad x)^4 + 3 * enclosed (rad x) * (x i.succ)^2 / (rad x)^5 - enclosed (rad x) / (rad x)^3 := by
      have hr := rDer x i h
      have hm := (massDer (rad (line x i.succ 0))).comp 0 hr
      have hd := (hm.neg.mul (coord x i.succ i.succ)).div (hr.pow 3) (by simpa using (pow_ne_zero 3 h.ne'))
      have hh : ∀ᶠ t in 𝓝 (0:ℝ), 0 < rad (line x i.succ t) := (radCont.comp (lineCont x i.succ)).continuousAt.eventually (lt_mem_nhds (by simpa using h : 0 < rad (line x i.succ 0)))
      have hd' := hd.congr_of_eventuallyEq (f₁ := fun s => D i.succ (fun y => starU (rad y)) (line x i.succ s)) (hh.mono fun s hs => first _ _ hs)
      refine hd'.deriv.trans ?_; simp [basis]; field_simp [h.ne']; ring
    simp_rw [second]; simp only [Finset.sum_sub_distrib,Finset.sum_add_distrib, ← Finset.sum_div, ← Finset.mul_sum, ← hsq, Finset.sum_const,Finset.card_fin, nsmul_eq_mul]; rw [densityEq]
    have hU : starU (rad x) ≠ 0 := by linarith [shellProfile.2.1 (rad x)]
    field_simp [h.ne',hU,Real.pi_ne_zero,shellNormalization.ne']; ring
end
