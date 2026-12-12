import Lemmas.WPRegular

open Filter Set Topology MeasureTheory WeakPackets
open scoped RealInnerProductSpace ContDiff ComplexConjugate
noncomputable section

theorem wpRange (K S : Set Event) [CompactSpace K] :
    ∃ V : Submodule ℂ C(K, ℂ), ∀ f : C(K, ℂ), f ∈ V ↔ represents K S f := by
  refine ⟨{ carrier := {f | represents K S f}
            zero_mem' := ?_
            add_mem' := ?_
            smul_mem' := ?_ }, fun _ => Iff.rfl⟩
  · rintro f g ⟨ψ, hψ, hf⟩ ⟨φ, hφ, hg⟩
    refine ⟨ψ + φ, ⟨hψ.1.add hφ.1, hψ.2.1.add hφ.2.1, ?_, ?_⟩, ?_⟩
    · intro p q
      simp only [Pi.add_apply, hψ.2.2.1 p q, hφ.2.2.1 p q]
    · intro z hz
      exact (tsupport_add ψ φ hz).elim (hψ.2.2.2 z) (hφ.2.2.2 z)
    · intro x
      have hi := ((wpRegular S ψ hψ).1.2.2.2.2.2.2 x.val).1
      have hj := ((wpRegular S φ hφ).1.2.2.2.2.2.2 x.val).1
      rw [ContinuousMap.add_apply, ← hf, ← hg, ← integral_add hi hj]
      simp only [cross, Pi.add_apply, add_mul]
  · refine ⟨0, ⟨contDiff_const, HasCompactSupport.zero, fun _ _ => rfl, ?_⟩, ?_⟩
    · simp
    · intro x
      simp [cross]
  · rintro c f ⟨ψ, hψ, hf⟩
    have hs : tsupport (c • ψ) ⊆ tsupport ψ := tsupport_smul_subset_right (fun _ => c) ψ
    refine ⟨c • ψ, ⟨hψ.1.const_smul c, IsCompact.of_isClosed_subset hψ.2.1 (isClosed_tsupport _) hs,
      ?_, fun z hz => hψ.2.2.2 z (hs hz)⟩, ?_⟩
    · intro p q
      simp only [Pi.smul_apply, hψ.2.2.1 p q]
    · intro x
      rw [ContinuousMap.smul_apply, smul_eq_mul, ← hf, ← integral_const_mul]
      simp only [cross, Pi.smul_apply, smul_eq_mul, mul_assoc]

end
