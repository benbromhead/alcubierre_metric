import Lemmas.FlatSurvey
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
private theorem d_eq {f : X → ℝ} (hf : ContDiff ℝ ∞ f) (i : I) : D i f = fun x => fderiv ℝ f x (basis i) := by
  funext x
  exact (hf.differentiable (by simp) x).lineDeriv_eq_fderiv

theorem directionalJet (f : X → ℝ) (hf : ContDiff ℝ ∞ f) (i j : I) : (∀ x, D i f x = fderiv ℝ f x (basis i)) ∧ ContDiff ℝ ∞ (D i f) ∧ ∀ x, D j (D i f) x = D i (D j f) x := by
  have hf' : ContDiff ℝ ∞ (fderiv ℝ f) := hf.fderiv_right (by simp)
  have hs (k : I) : ContDiff ℝ ∞ (D k f) := by
    rw [d_eq hf]; exact hf'.clm_apply contDiff_const
  refine ⟨fun x => congrFun (d_eq hf i) x, hs i, fun x => ?_⟩
  have h2 (k l : I) : D l (D k f) x = fderiv ℝ (fderiv ℝ f) x (basis l) (basis k) := by
    rw [d_eq (hs k), d_eq hf k]
    dsimp only
    rw [fderiv_clm_apply (hf'.differentiable (by simp) x) (differentiableAt_const (basis k))]
    simp
  rw [h2, h2]
  exact (hf.contDiffAt.isSymmSndFDerivAt (by simp)).eq _ _
end
