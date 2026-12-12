import Lemmas.WPPair
import Lemmas.WPBump

open Filter Set Topology MeasureTheory WeakPackets
open scoped RealInnerProductSpace ContDiff ComplexConjugate
noncomputable section

theorem wpLift (K S : Set Event) [CompactSpace K] (hS : IsOpen S) (hb : S ⊆ band)
    (P : Event) (hp : P ∈ S) (δ : ℝ) (hd : 0 < δ) :
    ∃ f : C(K, ℂ), represents K S f ∧ ‖f - wave K P‖ < δ := by
  obtain ⟨u, hu, hw⟩ := wpPair P (hb hp)
  let c := (weight u.1 u.2 : ℂ)⁻¹
  let F : C(Pair × K, ℂ) := ⟨fun zx => c * (weight zx.1.1 zx.1.2 : ℂ) *
    carrier (total zx.1) zx.2.val, by
      have h : Continuous (fun zx : Pair × K => weight zx.1.1 zx.1.2) := wpBase.comp continuous_fst
      unfold carrier total
      fun_prop⟩
  have hs : ∀ z : Pair, F.curry z.swap = F.curry z := by
    intro z
    ext x
    have ht : total z.swap = total z := by simp [total, add_comm]
    have hwz : weight z.2 z.1 = weight z.1 z.2 := by
      unfold weight
      rw [real_inner_comm, mul_comm ‖z.2‖]
    simp only [ContinuousMap.curry_apply, F, ContinuousMap.coe_mk, ht, Prod.fst_swap,
      Prod.snd_swap, hwz]
  have he : F.curry u = wave K P := by
    ext x
    change c * (weight u.1 u.2 : ℂ) * carrier (total u) x.val = carrier P x.val
    rw [hu, inv_mul_cancel₀ (Complex.ofReal_ne_zero.mpr hw.ne'), one_mul]
  obtain ⟨b, hbd, hbc, hbs, hbt, ha⟩ := wpBump S hS u (hu.symm ▸ hp) F.curry
    F.curry.continuous hs δ hd
  rw [he] at ha
  refine ⟨_, ⟨fun z => b z • c, ⟨hbd.smul contDiff_const, hbc.smul_right, ?_, ?_⟩, ?_⟩, ha⟩
  · intro p q
    exact congrArg (fun r : ℝ => r • c) (hbs (q,p))
  · intro z hz
    exact hbt z (tsupport_smul_subset_left b (fun _ => c) hz)
  · intro x
    have hi : Integrable (fun z => b z • F.curry z) :=
      (hbd.continuous.smul F.curry.continuous).integrable_of_hasCompactSupport hbc.smul_right
    rw [ContinuousMap.integral_apply hi]
    apply integral_congr_ae
    filter_upwards with z
    change (b z • c) * (weight z.1 z.2 : ℂ) * carrier (total z) x.val =
      b z • (c * (weight z.1 z.2 : ℂ) * carrier (total z) x.val)
    rw [smul_mul_assoc, smul_mul_assoc]

end
