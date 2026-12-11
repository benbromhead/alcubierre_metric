# formal/null-ray-achronal.md — task #49, slug `null-ray-achronal`

## 0. Verdict
- **Terminal state (a): FORMALLY PROVED, sorry-free.** Project `null-ray-achronal`: `proof_submit_lemma` returned `accepted: true`, stage `proved`, axioms `[propext, Classical.choice, Quot.sound]`; `proof_verify` (plain) id 13 returned `status: accepted`, `exit_code: 0`, kernels `[nanoda, lean-default]` ("nanoda kernel accepts the solution", "Lean default kernel accepts the solution", "Your solution is okay!").
- Challenge SHA-256 `63cadb83f5f7e873010986f7b30e98f599631a60aeb13fd4cbc87771d03285c2`; solution SHA-256 `79b05b533a33540eb03b03f1e31740e133e5a5712abffa64561ad180952a88a7`.
- Statement audit: Referee2, board post #114, **SOUND** for the statement verbatim. The locked `Challenge.lean` is that statement, unchanged; no restatement was made.
- Curve class: **absolutely continuous** curves with a general parametrisation (not graphs over η, corners allowed). This contains all Lipschitz and piecewise-C¹ curves.
- This file exceeds 150 lines only because decision 5 requires the complete final source (§5, 215 lines).

## 1. Lean statement (locked in `Challenge.lean`; `import Mathlib`, `open MeasureTheory`)
```lean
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
      ¬ ∃ e p : E, ‖e‖ = 1 ∧ x a = p + τ a • e ∧ x b = p + τ b • e)
```

## 2. Plain-English reading
A curve is s ↦ (τ(s), x(s)), s ∈ [a, b], a < b, in ℝ × E with E a finite-dimensional real inner product space (E = ℝ³ is the physical case); τ is conformal time. Both components are absolutely continuous; derivatives are Mathlib's `deriv`, which exist almost everywhere for such curves, and every condition is imposed almost everywhere.
1. **Causal curves** (‖x′‖ ≤ τ′ a.e.) satisfy ‖x(b) − x(a)‖ ≤ τ(b) − τ(a). If equality holds, every point of the curve lies on the straight segment between the endpoints: (τ(b) − τ(a))·(x(s) − x(a)) = (τ(s) − τ(a))·(x(b) − x(a)). So a causal curve joining two points of a null ray is that null ray segment, reparametrised by τ.
2. **Timelike curves** (‖x′‖ < τ′ a.e.) satisfy the strict inequality.
3. **Achronality.** Take any metric Ω²(−dη² + dx²) with Ω > 0 on a slab η_min < η < η_max and a curve that stays in the slab and is future-directed timelike for that metric almost everywhere (τ′ > 0 and g(γ′, γ′) < 0). Then its endpoints are not two points of a null ray η ↦ (η, p + ηe), ‖e‖ = 1. The case τ(a) = τ(b) (a timelike loop through one point) is excluded as well.

Remarks from the audit:
- The two Ω hypotheses of conjunct 3 are redundant (Ω² ≥ 0, so the product being negative already forces ‖x′‖² < τ′²). They are kept for the physical reading: Ω drops out, and the slab only records where the chart lives.
- `hab` is needed (for a = b the a.e. hypotheses are vacuous). `0 < deriv τ` in conjunct 3 is needed (a curve going up in τ and back down is "timelike" a.e. without it). Absolute continuity is needed (a Cantor-function curve has zero derivative a.e. and violates conjunct 1). The inner product is needed only for the equality case.

## 3. What it certifies, and what it does not
- **Certified:** in any spacetime that is globally a conformally flat chart ℝ × ℝ³ ⊇ slab with metric Ω²(−dη² + dx²), every coordinate null ray is achronal with respect to all absolutely continuous future-directed timelike curves, with no assumption that the curve is a graph over η or has no corners. This removes restriction (c)/"no-kink form" noted for `NullRayAchronal` in `frw-cosh-anec-violation.md` (lines 8 and 10 there). It also gives the rigidity of causal curves between ray points.
- **Slab versus whole spacetime.** The theorem quantifies over curves of the chart. If the chart is the entire spacetime (as for the cosh bounce, whose conformal time ranges over a bounded interval and whose spatial sections are all of ℝ³), every curve of the spacetime is a curve of the chart, so "leaving and re-entering" cannot occur: there is nowhere else to go. That identification is a statement about the spacetime, not about this theorem, and is not formalised. For a chart that covers only part of a spacetime the theorem certifies achronality within the chart only.
- **Not certified (bridges, per the audit):**
  1. that the null geodesics of Ω²η are exactly these coordinate rays and are complete (completeness of the cosh ray is `NullComplete` in the frw-cosh project; the geodesic property is elementary conformal invariance, not formalised);
  2. that a given spacetime is globally conformal to a Minkowski slab (k = ±1 FRW needs the S³/H³ analogue; `frw.md` treats k = +1 by the conformal-height criterion, not formalised);
  3. that every physical timelike curve can be parametrised absolutely continuously with τ′ > 0 a.e. (standard: timelike curves are locally Lipschitz in such a chart; not formalised).

## 4. Proof idea (as formalised)
1. For a vector u with ‖u‖ ≤ 1 put F(s) = ⟨u, x(s)⟩ − τ(s). F is absolutely continuous (a Lipschitz map composed with an AC curve, minus an AC function), so F(b) − F(a) = ∫_a^b F′ (`AbsolutelyContinuousOnInterval.integral_deriv_eq_sub`, real-valued FTC).
2. x is differentiable a.e. (AC ⇒ bounded variation ⇒ a.e. differentiable in finite dimension) and so is τ; there F′ = ⟨u, x′⟩ − τ′ ≤ ‖x′‖ − τ′.
3. Causal: F′ ≤ 0 a.e., so ⟨u, x(b) − x(a)⟩ ≤ τ(b) − τ(a). Timelike: F′ < 0 a.e. on a set of positive measure, so the integral is strictly negative.
4. Take u = (x(b) − x(a))/‖x(b) − x(a)‖ (or u = 0 if the endpoints coincide) to get the norm inequalities.
5. Equality case: apply step 4 on [a, s] and [s, b]; equality in the triangle inequality in a strictly convex space gives `SameRay`, hence the division-free collinearity identity.
6. Conjunct 3: Ω² > 0 turns the metric condition into ‖x′‖ < τ′; then ‖x(b) − x(a)‖ = |τ(b) − τ(a)| ≥ τ(b) − τ(a) contradicts step 4.
Dead ends: none. Repairs after the first full draft: a deprecated `ContinuousLinearMap.lipschitz`, an instance mismatch when differentiating through `innerSL` (replaced by `HasDerivAt.inner`), `(-G) s` versus `-G s` under `integral_pos_iff_support_of_nonneg_ae`, and `norm_smul_inv_norm` being stated with an `RCLike` coercion.

## 5. Final source (`src/Main.lean` of project `null-ray-achronal`, verbatim; read back with `proof_status --project-id null-ray-achronal --file src/Main.lean`)
```lean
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
```

## 6. Check summaries
- Scratch (`lean_check --rel-path src/Scratch_achronal.lean`, source above + five `example`s + `#print axioms`): `ok: true, error_count: 0, warning_count: 0, sorry_count: 0`; `'null_ray_achronal' depends on axioms: [propext, Classical.choice, Quot.sound]`; same line for `NullRayAchronal.eq_case_of_causal`.
- Non-vacuity `example`s (scratch, error_count 0): τ(s) = s and x ≡ 0 in ℝ³ are `AbsolutelyContinuousOnInterval` on [0, 1] and satisfy the a.e. timelike hypothesis; every `LipschitzOnWith` curve is in the class; the timelike conjunct instantiates at `EuclideanSpace ℝ (Fin 3)`.
- `proof_create_project --project-id null-ray-achronal`: `created: true`, `theorem_names: ["null_ray_achronal"]`.
- `proof_submit_lemma --project-id null-ray-achronal --lemma null_ray_achronal`: `accepted: true`, `stage: proved`, `is_root: true`, `axioms: [propext, Classical.choice, Quot.sound]`, `elapsed_ms: 6753`.
- `proof_verify --project-id null-ray-achronal --mode plain`: verification id 13, `status: accepted`, `exit_code: 0`, `kernels: [nanoda, lean-default]`.
- Not run by me: `proof_verify --mode paranoid` (assigned to Referee2 in task #51).
