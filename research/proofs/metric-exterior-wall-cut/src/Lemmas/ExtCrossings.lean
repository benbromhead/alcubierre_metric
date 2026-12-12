import Lemmas.ExtMink
import Lemmas.ExtMink
import Lemmas.ExtRestrict
open MetricExteriorBridge Set Filter Topology MeasureTheory
theorem ExtCrossings {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U) (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) (T : ℝ) (posT : 0 < T) (slab : ∀ p ∈ K, -T < p.1 ∧ p.1 < T) : Crossings g U K T := by

  intro c s t h hs ht
  let f := fun r => (c r).1
  have cont : ContinuousOn f (Icc s t) := by simpa [f, uIcc_of_le h.1] using h.2.1.continuousOn.fst
  have iv {l r d : ℝ} (hl : s ≤ l) (hlr : l ≤ r) (hr : r ≤ t) (hd₁ : f l ≤ d) (hd₂ : d ≤ f r) : ∃ w ∈ Icc l r, f w = d :=
    intermediate_value_Icc hlr (cont.mono (Icc_subset_Icc hl hr)) ⟨hd₁, hd₂⟩
  let lvl := fun d : ℝ => f ⁻¹' ({d} : Set ℝ) ∩ Icc s t
  have comp (d : ℝ) : IsCompact (lvl d) := by
    obtain ⟨F,hF,hEq⟩ := continuousOn_iff_isClosed.mp cont {d} isClosed_singleton
    change IsCompact (f ⁻¹' {d} ∩ Icc s t)
    rw [hEq, inter_comm]; exact isCompact_Icc.inter_right hF
  have between : -T ≤ T := by linarith
  obtain ⟨x, hx, hx'⟩ := iv le_rfl h.1 le_rfl hs (between.trans ht)
  obtain ⟨b, hb, bmin⟩ := (comp (-T)).exists_isLeast ⟨x, hx', hx⟩
  have fb : f b = -T := hb.1
  obtain ⟨z, hz, hz'⟩ := iv hb.2.1 hb.2.2 le_rfl (fb ▸ between) ht
  have hzL : z ∈ lvl T := ⟨hz', hb.2.1.trans hz.1, hz.2⟩
  obtain ⟨e, he, emax⟩ := (comp T).exists_isGreatest ⟨z,hzL⟩
  have fe : f e = T := he.1
  have hbe := hz.1.trans (emax hzL)
  have left : ∀ r ∈ Icc s b, c r ∉ K := by
    intro r hr hk
    have hk' : -T < f r := (slab _ hk).1
    obtain ⟨w,hw,hw'⟩ := iv le_rfl hr.1 (hr.2.trans hb.2.2) hs hk'.le
    have hwB := bmin (show w ∈ lvl (-T) from ⟨hw',hw.1,hw.2.trans (hr.2.trans hb.2.2)⟩)
    have eq : r = b := le_antisymm hr.2 (hwB.trans hw.2)
    exact (ne_of_gt hk') (eq ▸ fb)
  have right : ∀ r ∈ Icc e t, c r ∉ K := by
    intro r hr hk
    have hk' : f r < T := (slab _ hk).2
    obtain ⟨w,hw,hw'⟩ := iv (he.2.1.trans hr.1) hr.2 le_rfl hk'.le ht
    have hwE := emax (show w ∈ lvl T from ⟨hw', (he.2.1.trans hr.1).trans hw.1, hw.2⟩)
    have eq : r = e := le_antisymm (hw.1.trans hwE) hr.1
    exact (ne_of_lt hk') (eq ▸ fe)
  refine ⟨b, hb.2, e, ⟨hbe, he.2.2⟩, fb, fe, left, right, ?_, ExtRestrict h hb.2.1 hbe he.2.2, ?_⟩
  · exact ExtMink K met flat (ExtRestrict h le_rfl hb.2.1 hb.2.2) (fun r hr => left r ⟨hr.1.le,hr.2.le⟩)
  · exact ExtMink K met flat (ExtRestrict h he.2.1 he.2.2 le_rfl) (fun r hr => right r ⟨hr.1.le,hr.2.le⟩)
