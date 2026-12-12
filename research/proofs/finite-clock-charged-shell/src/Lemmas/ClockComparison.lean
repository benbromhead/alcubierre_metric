import Lemmas.FlatSurvey
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
theorem clockComparison (u : Profile) (hu : Continuous u) (h1 : ∀ r, 1 ≤ u r) (hm : Antitone u) (hs : ∀ r > 1, u r < u 0) (R : ℝ) (hr : 2 < R) : 0 < opticalClock u R ∧ opticalClock u R < surveyLength u R := by
  have hp (r : ℝ) : 0 < u r := lt_of_lt_of_le zero_lt_one (h1 r)
  have hr0 : 0 < R := by linarith
  have hi := intervalIntegral.intervalIntegral_pos_of_pos_on ((hu.pow 2).intervalIntegrable 0 R) (fun x _ => sq_pos_of_pos (hp x)) hr0
  refine ⟨div_pos hi (hp 0), ?_⟩
  unfold opticalClock surveyLength
  rw [← intervalIntegral.integral_div]
  apply intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt hr0 ((hu.pow 2).div_const _).continuousOn hu.continuousOn
  · intro x hx; apply (div_le_iff₀ (hp 0)).mpr; rw [pow_two]; exact mul_le_mul_of_nonneg_left (hm hx.1.le) (hp x).le
  · refine ⟨2,⟨by norm_num,hr.le⟩,(div_lt_iff₀ (hp 0)).mpr ?_⟩; rw [pow_two]; exact mul_lt_mul_of_pos_left (hs 2 (by norm_num)) (hp 2)
end
