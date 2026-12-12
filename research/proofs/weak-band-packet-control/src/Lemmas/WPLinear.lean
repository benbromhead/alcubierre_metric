import Lemmas.WPDense

open Filter Set Topology MeasureTheory WeakPackets
open scoped RealInnerProductSpace ContDiff ComplexConjugate
noncomputable section


theorem wpLinear (K S : Set Event) (hK : IsCompact K) (hS : IsOpen S) (hs : S.Nonempty) (hb : S ⊆ band)
    (F : Event → ℝ) (hf : ContinuousOn F K) (ε : ℝ) (hε : 0 < ε) :
    ∃ ψ : Packet, Regular ψ S ∧ ∀ x ∈ K,
      |(-(∫ z, cross ψ x z).re / Real.sqrt 2) / (2 * Real.pi)^3 - F x| < ε := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let c := Real.sqrt 2 * (2 * Real.pi)^3
  have hc : 0 < c := by unfold c; positivity
  let g : C(K,ℂ) := ⟨fun x => ((-c * F x.val : ℝ) : ℂ),
    Complex.continuous_ofReal.comp (continuous_const.mul hf.domRestrict)⟩
  obtain ⟨f,⟨ψ,hψ,heq⟩,hclose⟩ := wpDense K S hS hs hb g (c*ε) (mul_pos hc hε)
  refine ⟨ψ,hψ,?_⟩
  intro x hx
  let t : K := ⟨x,hx⟩
  have ht : |(f t).re - (-c * F x)| < c * ε := by
    have hle := (Complex.abs_re_le_norm ((f - g) t)).trans ((f-g).norm_coe_le_norm t)
    simpa [g,t] using lt_of_le_of_lt hle hclose
  rw [show (∫ z, cross ψ x z) = f t from heq t]
  have he : -(f t).re / Real.sqrt 2 / (2 * Real.pi)^3 - F x = -((f t).re - (-c * F x)) / c := by
    rw [div_div]
    change -(f t).re / c - F x = _
    field_simp
    ring
  rw [he, abs_div, abs_neg, abs_of_pos hc, div_lt_iff₀ hc, mul_comm ε]
  exact ht

end
