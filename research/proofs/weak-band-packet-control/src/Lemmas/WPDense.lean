import Lemmas.WPRange
import Lemmas.WPLift
import Lemmas.WPSpectrum

open Filter Set Topology MeasureTheory WeakPackets
open scoped RealInnerProductSpace ContDiff ComplexConjugate
noncomputable section


theorem wpDense (K S : Set Event) [CompactSpace K] (hS : IsOpen S) (hs : S.Nonempty)
    (hb : S ⊆ band) (g : C(K, ℂ)) (δ : ℝ) (hd : 0 < δ) :
    ∃ f : C(K, ℂ), represents K S f ∧ ‖f - g‖ < δ := by
  obtain ⟨V,hV⟩ := wpRange K S
  have hm : ∀ P ∈ S, wave K P ∈ V.topologicalClosure := by
    intro P hp
    apply Metric.mem_closure_iff.mpr
    intro r hr
    obtain ⟨f,hf,hnear⟩ := wpLift K S hS hb P hp r hr
    exact ⟨f,(hV f).mpr hf, by rw [dist_comm, dist_eq_norm]; exact hnear⟩
  have hg : g ∈ closure (V : Set C(K,ℂ)) :=
    wpSpectrum K S hS hs V.topologicalClosure V.isClosed_topologicalClosure hm g
  obtain ⟨f,hf,hnear⟩ := Metric.mem_closure_iff.mp hg δ hd
  exact ⟨f,(hV f).mp hf, by rw [← dist_eq_norm, dist_comm]; exact hnear⟩

end
