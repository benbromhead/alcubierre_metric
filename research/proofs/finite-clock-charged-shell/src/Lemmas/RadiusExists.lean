import Lemmas.FlatSurvey
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
theorem radiusExists (u : Profile) (hu : Continuous u) (h1 : ∀ r, 1 ≤ u r) : 0 < surveyLength u 2 ∧ ∀ L > surveyLength u 2, ∃ R > 2, surveyLength u R = L := by
  have lower (r : ℝ) (hr : 0 ≤ r) : r ≤ surveyLength u r := by
    simpa [surveyLength] using intervalIntegral.integral_mono_on hr (continuous_const.intervalIntegrable (μ := volume) 0 r) (hu.intervalIntegrable 0 r) (fun x _ => h1 x)
  have h2 := lower 2 (by norm_num)
  refine ⟨by linarith, fun L hL => ?_⟩
  have h2L : 2 ≤ L := by linarith
  have hc : Continuous (surveyLength u) := continuous_iff_continuousAt.mpr fun r => (hu.integral_hasStrictDerivAt 0 r).hasDerivAt.continuousAt
  obtain ⟨R,hR,he⟩ := intermediate_value_Icc h2L hc.continuousOn (show L ∈ Icc (surveyLength u 2) (surveyLength u L) from ⟨hL.le, lower L (by linarith)⟩)
  exact ⟨R,lt_of_le_of_ne hR.1 (by rintro rfl; linarith),he⟩
end
