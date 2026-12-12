import Lemmas.ExtCone
open MetricExteriorBridge Set Filter Topology MeasureTheory
theorem ExtRestrict {g : Tensor} {U : Event → Event} {c : ℝ → Event} {s t : ℝ} (h : Segment g U false c s t) {b e : ℝ} (hb : s ≤ b) (hbe : b ≤ e) (he : e ≤ t) : Segment g U false c b e := by
  refine ⟨hbe, h.2.1.mono ?_, (ae_mono (Measure.restrict_mono (Ioo_subset_Ioo hb he) le_rfl)) h.2.2⟩
  simpa only [uIcc_of_le hbe, uIcc_of_le h.1] using Icc_subset_Icc hb he
