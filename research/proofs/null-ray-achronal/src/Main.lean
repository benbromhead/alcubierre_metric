import Mathlib

open MeasureTheory

namespace NullRayAchronal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- The scalar function `F s = ⟪u, x s⟫ - τ s`: it is absolutely continuous, its derivative is
integrable on `(a, b]` with integral `F b - F a`, and a.e. equals `⟪u, x'⟫ - τ'`. -/
theorem scalar_key {τ : ℝ → ℝ} {x : ℝ → E} {a b : ℝ} (hab : a ≤ b)
    (hτ : AbsolutelyContinuousOnInterval τ a b) (hx : AbsolutelyContinuousOnInterval x a b) (u : E) :
    ∃ G : ℝ → ℝ, Integrable G (volume.restrict (Set.Ioc a b)) ∧
      (∫ s in Set.Ioc a b, G s) = (inner ℝ u (x b) - τ b) - (inner ℝ u (x a) - τ a) ∧
      ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), G s = inner ℝ u (deriv x s) - deriv τ s := by
  have hFac : AbsolutelyContinuousOnInterval (fun s => inner ℝ u (x s) - τ s) a b := by
    have h1 : AbsolutelyContinuousOnInterval ((innerSL ℝ u : E → ℝ) ∘ x) a b :=
      (innerSL ℝ u).lipschitzWith.comp_absolutelyContinuousOnInterval hx
    have h2 := h1.sub hτ
    have e : ((innerSL ℝ u : E → ℝ) ∘ x) - τ = fun s => inner ℝ u (x s) - τ s := by
      funext s; simp
    rwa [e] at h2
  refine ⟨deriv (fun s => inner ℝ u (x s) - τ s), ?_, ?_, ?_⟩
  · have := hFac.intervalIntegrable_deriv
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hab] at this
    exact this
  · rw [← intervalIntegral.integral_of_le hab]
    exact hFac.integral_deriv_eq_sub
  · rw [ae_restrict_iff' measurableSet_Ioc]
    filter_upwards [hτ.ae_differentiableAt, hx.boundedVariationOn.ae_differentiableAt_of_mem_uIcc]
      with s hs1 hs2 hs
    have hsI : s ∈ Set.uIcc a b := by
      rw [Set.uIcc_of_le hab]; exact Set.Ioc_subset_Icc_self hs
    have hxd := (hs2 hsI).hasDerivAt
    have htd := (hs1 hsI).hasDerivAt
    have h3 : HasDerivAt (fun s => inner ℝ u (x s) - τ s)
        (inner ℝ u (deriv x s) - deriv τ s) s := by
      refine (((hasDerivAt_const s u).inner ℝ hxd).sub htd).congr_deriv ?_
      simp
    exact h3.deriv

/-- Causal: `⟪u, x b - x a⟫ ≤ τ b - τ a` for every `‖u‖ ≤ 1`. -/
theorem inner_le_of_causal {τ : ℝ → ℝ} {x : ℝ → E} {a b : ℝ} (hab : a ≤ b)
    (hτ : AbsolutelyContinuousOnInterval τ a b) (hx : AbsolutelyContinuousOnInterval x a b)
    (hc : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → ‖deriv x s‖ ≤ deriv τ s) (u : E) (hu : ‖u‖ ≤ 1) :
    inner ℝ u (x b - x a) ≤ τ b - τ a := by
  obtain ⟨G, -, hint, hG⟩ := scalar_key hab hτ hx u
  have hc' : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), ‖deriv x s‖ ≤ deriv τ s := by
    rw [ae_restrict_iff' measurableSet_Ioc]
    filter_upwards [hc] with s hs hs'
    exact hs (Set.Ioc_subset_Icc_self hs')
  have hneg : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), G s ≤ 0 := by
    filter_upwards [hG, hc'] with s hs1 hs2
    rw [hs1]
    have h4 : inner ℝ u (deriv x s) ≤ ‖u‖ * ‖deriv x s‖ := real_inner_le_norm _ _
    have h5 : ‖u‖ * ‖deriv x s‖ ≤ 1 * ‖deriv x s‖ :=
      mul_le_mul_of_nonneg_right hu (norm_nonneg _)
    linarith
  have hle : (∫ s in Set.Ioc a b, G s) ≤ 0 := integral_nonpos_of_ae hneg
  rw [hint] at hle
  rw [inner_sub_right]
  linarith

/-- Timelike: `⟪u, x b - x a⟫ < τ b - τ a` for every `‖u‖ ≤ 1`, when `a < b`. -/
theorem inner_lt_of_timelike {τ : ℝ → ℝ} {x : ℝ → E} {a b : ℝ} (hab : a < b)
    (hτ : AbsolutelyContinuousOnInterval τ a b) (hx : AbsolutelyContinuousOnInterval x a b)
    (hc : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → ‖deriv x s‖ < deriv τ s) (u : E) (hu : ‖u‖ ≤ 1) :
    inner ℝ u (x b - x a) < τ b - τ a := by
  obtain ⟨G, hGi, hint, hG⟩ := scalar_key hab.le hτ hx u
  have hc' : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), ‖deriv x s‖ < deriv τ s := by
    rw [ae_restrict_iff' measurableSet_Ioc]
    filter_upwards [hc] with s hs hs'
    exact hs (Set.Ioc_subset_Icc_self hs')
  have hneg : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), G s < 0 := by
    filter_upwards [hG, hc'] with s hs1 hs2
    rw [hs1]
    have h4 : inner ℝ u (deriv x s) ≤ ‖u‖ * ‖deriv x s‖ := real_inner_le_norm _ _
    have h5 : ‖u‖ * ‖deriv x s‖ ≤ 1 * ‖deriv x s‖ :=
      mul_le_mul_of_nonneg_right hu (norm_nonneg _)
    linarith
  have hpos : 0 < ∫ s in Set.Ioc a b, (-G) s := by
    rw [integral_pos_iff_support_of_nonneg_ae
      (hneg.mono fun s hs => by simpa using hs.le) hGi.neg]
    by_contra h0
    have h1 : (volume.restrict (Set.Ioc a b)) (Function.support (-G)) = 0 :=
      le_antisymm (not_lt.mp h0) bot_le
    have h2 : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), s ∉ Function.support (-G) :=
      measure_eq_zero_iff_ae_notMem.mp h1
    have h3 : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), False := by
      filter_upwards [h2, hneg] with s hs1 hs2
      exact hs1 (by simpa [Function.mem_support] using hs2.ne)
    rw [Filter.eventually_false_iff_eq_bot, ae_eq_bot, Measure.restrict_eq_zero,
      Real.volume_Ioc, ENNReal.ofReal_eq_zero] at h3
    linarith
  have e : (∫ s in Set.Ioc a b, (-G) s) = -∫ s in Set.Ioc a b, G s := integral_neg G
  rw [e, hint] at hpos
  rw [inner_sub_right]
  linarith

omit [FiniteDimensional ℝ E] in
/-- If all unit functionals are bounded by `c`, so is the norm. -/
theorem norm_le_of_forall_inner_le {v : E} {c : ℝ}
    (h : ∀ u : E, ‖u‖ ≤ 1 → inner ℝ u v ≤ c) : ‖v‖ ≤ c := by
  by_cases hv : v = 0
  · have := h 0 (by simp)
    simpa [hv] using this
  · have hn : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr hv
    have h1 := h (‖v‖⁻¹ • v) (by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn])
    rw [real_inner_smul_left, real_inner_self_eq_norm_sq] at h1
    have e : ‖v‖⁻¹ * ‖v‖ ^ 2 = ‖v‖ := by field_simp
    rwa [e] at h1

omit [FiniteDimensional ℝ E] in
theorem norm_lt_of_forall_inner_lt {v : E} {c : ℝ}
    (h : ∀ u : E, ‖u‖ ≤ 1 → inner ℝ u v < c) : ‖v‖ < c := by
  by_cases hv : v = 0
  · have := h 0 (by simp)
    simpa [hv] using this
  · have hn : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr hv
    have h1 := h (‖v‖⁻¹ • v) (by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn])
    rw [real_inner_smul_left, real_inner_self_eq_norm_sq] at h1
    have e : ‖v‖⁻¹ * ‖v‖ ^ 2 = ‖v‖ := by field_simp
    rwa [e] at h1

/-- Causal curves: `‖x b - x a‖ ≤ τ b - τ a`. -/
theorem norm_le_of_causal {τ : ℝ → ℝ} {x : ℝ → E} {a b : ℝ} (hab : a ≤ b)
    (hτ : AbsolutelyContinuousOnInterval τ a b) (hx : AbsolutelyContinuousOnInterval x a b)
    (hc : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → ‖deriv x s‖ ≤ deriv τ s) :
    ‖x b - x a‖ ≤ τ b - τ a :=
  norm_le_of_forall_inner_le (inner_le_of_causal hab hτ hx hc)

/-- Timelike curves: `‖x b - x a‖ < τ b - τ a`. -/
theorem norm_lt_of_timelike {τ : ℝ → ℝ} {x : ℝ → E} {a b : ℝ} (hab : a < b)
    (hτ : AbsolutelyContinuousOnInterval τ a b) (hx : AbsolutelyContinuousOnInterval x a b)
    (hc : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → ‖deriv x s‖ < deriv τ s) :
    ‖x b - x a‖ < τ b - τ a :=
  norm_lt_of_forall_inner_lt (inner_lt_of_timelike hab hτ hx hc)

/-- Equality case for causal curves: the curve lies on the straight segment between its endpoints. -/
theorem eq_case_of_causal {τ : ℝ → ℝ} {x : ℝ → E} {a b : ℝ} (hab : a ≤ b)
    (hτ : AbsolutelyContinuousOnInterval τ a b) (hx : AbsolutelyContinuousOnInterval x a b)
    (hc : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → ‖deriv x s‖ ≤ deriv τ s)
    (heq : ‖x b - x a‖ = τ b - τ a) (s : ℝ) (hs : s ∈ Set.Icc a b) :
    (τ b - τ a) • (x s - x a) = (τ s - τ a) • (x b - x a) := by
  have hsub1 : Set.uIcc a s ⊆ Set.uIcc a b := by
    rw [Set.uIcc_of_le hs.1, Set.uIcc_of_le hab]; exact Set.Icc_subset_Icc_right hs.2
  have hsub2 : Set.uIcc s b ⊆ Set.uIcc a b := by
    rw [Set.uIcc_of_le hs.2, Set.uIcc_of_le hab]; exact Set.Icc_subset_Icc_left hs.1
  have h1 : ‖x s - x a‖ ≤ τ s - τ a :=
    norm_le_of_causal hs.1 (hτ.mono hsub1) (hx.mono hsub1)
      (hc.mono fun r hr hr' => hr ⟨hr'.1, hr'.2.trans hs.2⟩)
  have h2 : ‖x b - x s‖ ≤ τ b - τ s :=
    norm_le_of_causal hs.2 (hτ.mono hsub2) (hx.mono hsub2)
      (hc.mono fun r hr hr' => hr ⟨hs.1.trans hr'.1, hr'.2⟩)
  have hsum : (x s - x a) + (x b - x s) = x b - x a := by abel
  have h3 : ‖(x s - x a) + (x b - x s)‖ ≤ ‖x s - x a‖ + ‖x b - x s‖ := norm_add_le _ _
  rw [hsum, heq] at h3
  have e1 : ‖x s - x a‖ = τ s - τ a := by linarith
  have e2 : ‖x b - x s‖ = τ b - τ s := by linarith
  have hray : SameRay ℝ (x s - x a) (x b - x s) := by
    rw [sameRay_iff_norm_add, hsum, heq, e1, e2]; ring
  have h4 := hray.norm_smul_eq
  rw [e1, e2] at h4
  -- h4 : (τ s - τ a) • (x b - x s) = (τ b - τ s) • (x s - x a)
  have e3 : (τ b - τ a) • (x s - x a)
      = (τ b - τ s) • (x s - x a) + (τ s - τ a) • (x s - x a) := by
    rw [← add_smul]; congr 1; ring
  rw [e3, ← h4, ← smul_add]
  congr 1
  abel

end NullRayAchronal

/-- **Null rays are achronal in conformally flat charts, for general (absolutely continuous) curves.**
A curve `s ↦ (τ s, x s)`, `s ∈ [a, b]`, in `ℝ × E` (`E` a finite-dimensional real inner product space,
e.g. `ℝ³`) is given by absolutely continuous `τ` and `x`; `deriv` is taken where it exists, which is
almost everywhere. Conformal time is `τ`.
(1) Causal curves (`‖x'‖ ≤ τ'` a.e.) satisfy `‖x b - x a‖ ≤ τ b - τ a`, and equality forces the curve onto
the straight null segment between its endpoints (reparametrised by `τ`).
(2) Timelike curves (`‖x'‖ < τ'` a.e.) satisfy the strict inequality.
(3) Hence no curve that is future-directed timelike a.e. for a metric `Ω² (-dη² + dx²)`, `Ω > 0` on a
slab `ηmin < η < ηmax` in which the curve stays, joins two points of a null ray `η ↦ (η, p + η • e)`,
`‖e‖ = 1`. -/
theorem null_ray_achronal {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] (τ : ℝ → ℝ) (x : ℝ → E) (a b : ℝ) (hab : a < b)
    (hτ : AbsolutelyContinuousOnInterval τ a b) (hx : AbsolutelyContinuousOnInterval x a b) :
    ((∀ᵐ s : ℝ, s ∈ Set.Icc a b → ‖deriv x s‖ ≤ deriv τ s) →
      ‖x b - x a‖ ≤ τ b - τ a ∧
      (‖x b - x a‖ = τ b - τ a →
        ∀ s ∈ Set.Icc a b, (τ b - τ a) • (x s - x a) = (τ s - τ a) • (x b - x a))) ∧
    ((∀ᵐ s : ℝ, s ∈ Set.Icc a b → ‖deriv x s‖ < deriv τ s) → ‖x b - x a‖ < τ b - τ a) ∧
    (∀ (Ω : ℝ × E → ℝ) (ηmin ηmax : ℝ),
      (∀ η y, η ∈ Set.Ioo ηmin ηmax → 0 < Ω (η, y)) →
      (∀ s ∈ Set.Icc a b, τ s ∈ Set.Ioo ηmin ηmax) →
      (∀ᵐ s : ℝ, s ∈ Set.Icc a b →
        0 < deriv τ s ∧ Ω (τ s, x s) ^ 2 * (‖deriv x s‖ ^ 2 - deriv τ s ^ 2) < 0) →
      ¬ ∃ e p : E, ‖e‖ = 1 ∧ x a = p + τ a • e ∧ x b = p + τ b • e) := by
  refine ⟨fun hc => ⟨NullRayAchronal.norm_le_of_causal hab.le hτ hx hc,
    fun heq s hs => NullRayAchronal.eq_case_of_causal hab.le hτ hx hc heq s hs⟩,
    fun hc => NullRayAchronal.norm_lt_of_timelike hab hτ hx hc, ?_⟩
  rintro Ω ηmin ηmax hΩ hslab htl ⟨e, p, he, hxa, hxb⟩
  have hc : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → ‖deriv x s‖ < deriv τ s := by
    filter_upwards [htl] with s hs hsI
    obtain ⟨hpos, hm⟩ := hs hsI
    have hΩs : 0 < Ω (τ s, x s) ^ 2 := pow_pos (hΩ _ _ (hslab s hsI)) 2
    have h1 : ‖deriv x s‖ ^ 2 - deriv τ s ^ 2 < 0 := by
      by_contra h
      have := mul_nonneg hΩs.le (not_lt.mp h)
      linarith
    nlinarith [norm_nonneg (deriv x s)]
  have hlt := NullRayAchronal.norm_lt_of_timelike hab hτ hx hc
  have e1 : x b - x a = (τ b - τ a) • e := by
    rw [hxa, hxb, sub_smul]; abel
  rw [e1, norm_smul, he, mul_one, Real.norm_eq_abs] at hlt
  exact absurd hlt (not_lt.mpr (le_abs_self _))
