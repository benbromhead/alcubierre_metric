import Lemmas.ExtMink
import Lemmas.ExtRestrict
open MetricExteriorBridge Set Filter Topology MeasureTheory
theorem ExtContacts {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U) (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) (compactK : IsCompact K) : Contacts g U K := by

  intro c s t h hs ht
  have cont : ContinuousOn c (Icc s t) := by simpa [uIcc_of_le h.1] using h.2.1.continuousOn
  let A := c ⁻¹' K ∩ Icc s t
  by_cases hA : A.Nonempty
  · obtain ⟨F, hF, hEq⟩ := continuousOn_iff_isClosed.mp cont K compactK.isClosed
    have hcomp : IsCompact A := by
      change IsCompact (c ⁻¹' K ∩ Icc s t)
      rw [hEq, inter_comm]
      exact isCompact_Icc.inter_right hF
    obtain ⟨b, hb, bmin⟩ := hcomp.exists_isLeast hA
    obtain ⟨e, he, emax⟩ := hcomp.exists_isGreatest hA
    have hble : b ≤ e := bmin he
    have hsb : s < b := lt_of_le_of_ne hb.2.1 (fun eq => hs (eq ▸ hb.1))
    have het : e < t := lt_of_le_of_ne he.2.2 (fun eq => ht (eq ▸ he.1))
    have left : ∀ r ∈ Ico s b, c r ∉ K := fun r hr hk => (not_le.mpr hr.2) (bmin ⟨hk, hr.1, hr.2.le.trans hb.2.2⟩)
    have right : ∀ r ∈ Ioc e t, c r ∉ K := fun r hr hk => (not_le.mpr hr.1) (emax ⟨hk, he.2.1.trans hr.1.le, hr.2⟩)
    have lmap : MapsTo c (Ico s b) Kᶜ := left
    have rmap : MapsTo c (Ioc e t) Kᶜ := right
    have lcl : MapsTo c (Icc s b) (closure Kᶜ) := by
      rw [← closure_Ico hsb.ne]
      exact lmap.closure_of_continuousOn (by rw [closure_Ico hsb.ne]; exact cont.mono (Icc_subset_Icc le_rfl hb.2.2))
    have rcl : MapsTo c (Icc e t) (closure Kᶜ) := by
      rw [← closure_Ioc het.ne]
      exact rmap.closure_of_continuousOn (by rw [closure_Ioc het.ne]; exact cont.mono (Icc_subset_Icc he.2.1 le_rfl))
    refine Or.inr ⟨b, hb.2, e, ⟨hble, he.2.2⟩, ?_, ?_, hb.1, he.1, left, right, ?_, ?_⟩
    · rw [frontier_eq_closure_inter_closure]
      exact ⟨subset_closure hb.1, lcl ⟨hsb.le, le_rfl⟩⟩
    · rw [frontier_eq_closure_inter_closure]
      exact ⟨subset_closure he.1, rcl ⟨le_rfl, het.le⟩⟩
    · exact ExtMink K met flat (ExtRestrict h le_rfl hb.2.1 hb.2.2) (fun r hr => left r ⟨hr.1.le, hr.2⟩)
    · exact ExtMink K met flat (ExtRestrict h he.2.1 he.2.2 le_rfl) (fun r hr => right r ⟨hr.1, hr.2.le⟩)
  · have hall : ∀ r ∈ Icc s t, c r ∉ K := fun r hr hk => hA ⟨r, hk, hr⟩
    exact Or.inl ⟨hall, ExtMink K met flat h (fun r hr => hall r ⟨hr.1.le, hr.2.le⟩)⟩
