import Lemmas.WPBase

open Metric Filter Set Topology MeasureTheory WeakPackets
open scoped RealInnerProductSpace ContDiff ComplexConjugate
noncomputable section

theorem wpBump {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (S : Set Event) (hS : IsOpen S) (u : Pair) (hu : total u ∈ S)
    (G : Pair → E) (hG : Continuous G) (hs : ∀ z : Pair, G z.swap = G z)
    (δ : ℝ) (hd : 0 < δ) :
    ∃ b : Pair → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ (∀ z : Pair, b z.swap = b z) ∧
      (∀ z ∈ tsupport b, total z ∈ S) ∧ ‖(∫ z, b z • G z) - G u‖ < δ := by
  let η := δ / 2
  have hp : 0 < η := half_pos hd
  have ht : Continuous total := by unfold total; fun_prop
  have hn : total ⁻¹' S ∩ G ⁻¹' ball (G u) η ∈ 𝓝 u := inter_mem
    (ht.continuousAt (hS.mem_nhds hu)) (hG.continuousAt (ball_mem_nhds _ hp))
  obtain ⟨r, hr, hrb⟩ := nhds_basis_closedBall.mem_iff.mp hn
  let B : ContDiffBump u := ⟨r/2, r, half_pos hr, half_lt_self hr⟩
  let b := B.normed volume
  have hlo : tsupport b ⊆ total ⁻¹' S ∩ G ⁻¹' ball (G u) η := by
    rw [show tsupport b = closedBall u B.rOut from B.tsupport_normed_eq]
    exact hrb
  have hb : ContDiff ℝ ∞ b := B.contDiff_normed
  have hbs : ContDiff ℝ ∞ (fun z : Pair => b z.swap) :=
    hb.comp (contDiff_snd.prodMk contDiff_fst)
  have hc : HasCompactSupport b := B.hasCompactSupport_normed
  have hcs : HasCompactSupport (fun z : Pair => b z.swap) :=
    hc.comp_homeomorph (Homeomorph.prodComm _ _)
  refine ⟨fun z => (b z + b z.swap) / 2, (hb.add hbs).div_const 2,
    (hc.add hcs).comp_left (g := fun t : ℝ => t / 2) (zero_div _), ?_, ?_, ?_⟩
  · intro z
    simp only [Prod.swap_swap, add_comm]
  · intro z hz
    simp_rw [div_eq_mul_inv] at hz
    rcases tsupport_add b (fun w : Pair => b w.swap) (tsupport_mul_subset_left hz) with h | h
    · exact (hlo h).1
    · have hz' : z.swap ∈ tsupport b := tsupport_comp_subset_preimage b continuous_swap h
      rw [show total z = total z.swap by simp [total, add_comm]]
      exact (hlo hz').1
  · have hi : Integrable (fun z => b z • G z) :=
      (hb.continuous.smul hG).integrable_of_hasCompactSupport hc.smul_right
    have hi₂ : Integrable (fun z : Pair => b z.swap • G z) :=
      (hbs.continuous.smul hG).integrable_of_hasCompactSupport hcs.smul_right
    have hswap : (∫ z : Pair, b z.swap • G z) = ∫ z, b z • G z := by
      simpa only [hs] using! integral_prod_swap (μ := volume) (ν := volume) (fun z : Pair => b z • G z)
    simp_rw [div_eq_inv_mul, mul_smul, add_smul]
    rw [integral_smul, integral_add hi hi₂, hswap, ← two_smul ℝ, inv_smul_smul₀ (by norm_num : (2 : ℝ) ≠ 0)]
    have hB : Integrable b := B.integrable_normed
    have h1 : (∫ z, b z) = 1 := B.integral_normed
    calc
      _ = ‖∫ z, (b z • G z - b z • G u)‖ := by
          rw [integral_sub hi (hB.smul_const _), integral_smul_const, h1, one_smul]
      _ ≤ ∫ z, b z * η := by
          apply norm_integral_le_of_norm_le (hB.mul_const η)
          filter_upwards with z
          have hpos : 0 ≤ b z := B.nonneg_normed z
          rw [← smul_sub, norm_smul, Real.norm_of_nonneg hpos]
          by_cases hz : b z = 0
          · simp [hz]
          apply mul_le_mul_of_nonneg_left _ hpos
          rw [← dist_eq_norm]
          exact le_of_lt (hlo (subset_tsupport b hz)).2
      _ = η := by rw [integral_mul_const, h1, one_mul]
      _ < δ := half_lt_self hd

end
