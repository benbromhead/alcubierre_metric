import Lemmas.FlatSurvey
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
theorem shellNormalization : 0 < Z := by
  have hc : Continuous bump := by
    unfold bump
    exact (Real.smoothTransition.continuous.comp (continuous_id.sub continuous_const)).mul
      (Real.smoothTransition.continuous.comp (continuous_const.sub continuous_id))
  exact intervalIntegral.intervalIntegral_pos_of_pos_on (hc.intervalIntegrable ..)
    (fun x hx => mul_pos (Real.smoothTransition.pos_of_pos (sub_pos.mpr hx.1))
      (Real.smoothTransition.pos_of_pos (sub_pos.mpr hx.2))) (by norm_num)
end
