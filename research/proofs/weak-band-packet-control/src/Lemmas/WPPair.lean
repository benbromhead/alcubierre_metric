import Lemmas.WPBase

open Filter Set Topology MeasureTheory WeakPackets
open scoped RealInnerProductSpace ContDiff ComplexConjugate
noncomputable section

theorem wpPair (P : Event) (hp : P ∈ band) : ∃ u : Pair, total u = P ∧ 0 < weight u.1 u.2 := by
  obtain ⟨t, k⟩ := P
  change ‖k‖ < t ∧ k ≠ 0 at hp
  obtain ⟨ht, hk⟩ := hp
  have ht₀ := (norm_nonneg k).trans ht.le
  have hperp : (ℝ ∙ k)ᗮ ≠ ⊥ := by
    intro h
    have hdim := finrank_span_singleton (K := ℝ) hk
    rw [Submodule.orthogonal_eq_bot_iff.mp h] at hdim
    simp [Mom, finrank_euclideanSpace] at hdim
  obtain ⟨v, hv, hv₀⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hperp
  let d := (Real.sqrt (t ^ 2 - ‖k‖ ^ 2) / ‖v‖) • v
  have hd : ⟪k, d⟫ = 0 := by
    unfold d
    rw [real_inner_smul_right,
      Submodule.mem_orthogonal_singleton_iff_inner_right.mp hv, mul_zero]
  have hd₂ : ‖d‖ ^ 2 = t ^ 2 - ‖k‖ ^ 2 := by
    unfold d
    rw [norm_smul, Real.norm_of_nonneg (by positivity),
      div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hv₀), Real.sq_sqrt]
    exact sub_nonneg.mpr (pow_le_pow_left₀ (norm_nonneg k) ht.le 2)
  have hplus : ‖k + d‖ = t := by
    apply (sq_eq_sq₀ (norm_nonneg _) ht₀).mp
    rw [norm_add_sq_real, hd, hd₂]
    ring
  have hminus : ‖k - d‖ = t := by
    apply (sq_eq_sq₀ (norm_nonneg _) ht₀).mp
    rw [norm_sub_sq_real, hd, hd₂]
    ring
  let p := (1/2 : ℝ) • (k + d)
  let q := (1/2 : ℝ) • (k - d)
  have hsum : p + q = k := by unfold p q; module
  have hpn : ‖p‖ = 1/2 * t := by rw [norm_smul, Real.norm_of_nonneg (by norm_num), hplus]
  have hqn : ‖q‖ = 1/2 * t := by rw [norm_smul, Real.norm_of_nonneg (by norm_num), hminus]
  refine ⟨(p, q), Prod.ext ?_ hsum, ?_⟩
  · change ‖p‖ + ‖q‖ = t
    linarith
  change 0 < weight p q
  have he := hpn.trans hqn.symm
  have h : 0 < ‖p + q‖ ^ 2 := sq_pos_of_pos (norm_pos_iff.mpr (hsum ▸ hk))
  rw [norm_add_sq_real, he] at h
  have hq : 0 < ‖q‖ := hqn.symm ▸ mul_pos (by norm_num) ((norm_nonneg k).trans_lt ht)
  unfold weight
  rw [he]
  exact div_pos (by linarith) (Real.sqrt_pos.2 (mul_pos hq hq))

end
