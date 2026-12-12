import Lemmas.FlatSurvey
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
theorem markedFlat (L : ℝ) : MarkedExperiment flatU L L := by
  let σ : ℝ → X := fun s => axis 0 s
  let V : ℝ → X := fun _ => axis 1 0
  let e : ℝ → X := fun s => axis s L
  have hσ (s : ℝ) : vel σ s = axis 0 1 := by ext i; fin_cases i <;> simp [vel, σ, axis]
  have hV (s : ℝ) : vel V s = 0 := by ext i; simp [vel, V]
  have he (s : ℝ) : vel e s = axis 1 0 := by ext i; fin_cases i <;> simp [vel, e, axis]
  have hc (s : ℝ) : vel (clock flatU) s = axis 1 0 := by ext i; fin_cases i <;> simp [vel, clock, flatU, axis]
  have hΓ (x : X) (k a b : I) : conn flatU x k a b = 0 := by simp [conn, flatU, D, g]
  have cclock : ContDiff ℝ 2 (clock flatU) := by rw [contDiff_pi]; intro i; fin_cases i <;> simp [clock, flatU, axis] <;> fun_prop
  have cs : ContDiff ℝ 2 σ := by rw [contDiff_pi]; intro i; fin_cases i <;> simp [σ, axis] <;> fun_prop
  have ce : ContDiff ℝ 2 e := by rw [contDiff_pi]; intro i; fin_cases i <;> simp [e, axis] <;> fun_prop
  refine ⟨cclock, ?_, σ, V, e, 1, zero_lt_one, cs, contDiff_const, ?_, rfl, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ce.contDiffOn, ?_⟩
  all_goals try simp only [geodAt, hc, hσ, hV, he, hΓ]
  all_goals simp [dotG, g, flatU, clock, Fin.sum_univ_four, σ, V, e, axis]
end
