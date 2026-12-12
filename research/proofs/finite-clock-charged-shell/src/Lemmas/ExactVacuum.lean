import Lemmas.FlatSurvey
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
theorem exactVacuum : ExactChargedDust flatU (fun _ => 0) := by
  intro x
  simp [ric, conn, D, g, gi, Fup, F, A, stress, scalarR, current, flow, dotG, flatU, axis, Fin.sum_univ_four]
end
