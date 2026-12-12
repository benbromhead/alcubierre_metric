import Lemmas.WPBase

open Filter Topology MeasureTheory WeakPackets
open scoped RealInnerProductSpace ContDiff ComplexConjugate
noncomputable section

theorem wpRegular (S : Set Event) (ψ : Packet) (h : Regular ψ S) :
    Admissible ψ S ∧ Continuous (fun x => ∫ z, cross ψ x z) ∧
    Continuous (fun x => ∫ z, diagonal ψ x z) := by
  change Pair → ℂ at ψ
  obtain ⟨hdiff, hs, hsym, hband⟩ := h
  have hc := hdiff.continuous
  have hcross : ∀ x, Integrable (cross ψ x) := by
    intro x
    have hw := wpBase
    have hxc : Continuous (cross ψ x) := by unfold cross carrier total; fun_prop
    apply hxc.integrable_of_hasCompactSupport
    apply HasCompactSupport.of_support_subset_isCompact hs.isCompact
    intro z hz
    change cross ψ x z ≠ 0 at hz
    exact subset_tsupport ψ (by intro he; simp [cross, he] at hz)
  have hdiag : ∀ x, Integrable (diagonal ψ x) := by
    intro x
    have hw : Continuous (fun z : Triple => weight z.1 z.2.1) :=
      wpBase.comp (f := fun z : Triple => (z.1, z.2.1)) (by fun_prop)
    have hdc : Continuous (diagonal ψ x) := by
      change Continuous (fun z : Triple => diagonal ψ x z)
      simp only [diagonal, carrier]
      fun_prop
    apply hdc.integrable_of_hasCompactSupport
    apply HasCompactSupport.of_support_subset_isCompact ((hs.isCompact.image continuous_fst).prod hs.isCompact)
    intro z hz
    change diagonal ψ x z ≠ 0 at hz
    exact ⟨⟨(z.1,z.2.2), subset_tsupport ψ (by intro he; simp [diagonal, he] at hz), rfl⟩,
      subset_tsupport ψ (by intro he; simp [diagonal, he] at hz)⟩
  refine ⟨⟨hdiff, hs, hsym, hband, ?_, ?_, fun x => ⟨hcross x, hdiag x⟩⟩, ?_, ?_⟩
  · apply (hc.norm.pow 2).integrable_of_hasCompactSupport
    apply HasCompactSupport.of_support_subset_isCompact hs.isCompact
    intro z hz
    change ‖ψ z‖ ^ 2 ≠ 0 at hz
    exact subset_tsupport ψ (by intro he; simp [he] at hz)
  · have ht : Continuous (fun z => (total z).1) := by unfold total; fun_prop
    apply (ht.mul (hc.norm.pow 2)).integrable_of_hasCompactSupport
    apply HasCompactSupport.of_support_subset_isCompact hs.isCompact
    intro z hz
    change (total z).1 * ‖ψ z‖ ^ 2 ≠ 0 at hz
    exact subset_tsupport ψ (by intro he; simp [he] at hz)
  · apply continuous_of_dominated (fun x => (hcross x).aestronglyMeasurable) _ (hcross 0).norm
    · exact Eventually.of_forall (by intro z; unfold cross carrier; fun_prop)
    · intro x
      apply Eventually.of_forall
      intro z
      simp [cross, carrier, Complex.norm_exp]
  · apply continuous_of_dominated (fun x => (hdiag x).aestronglyMeasurable) _ (hdiag 0).norm
    · exact Eventually.of_forall (by intro z; unfold diagonal carrier; fun_prop)
    · intro x
      apply Eventually.of_forall
      intro z
      simp [diagonal, carrier, Complex.norm_exp]

end
