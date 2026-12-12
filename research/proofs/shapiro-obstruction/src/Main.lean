import Mathlib

open MeasureTheory InnerProductSpace
open scoped Laplacian Topology

/-- Logarithmic (two-dimensional Newtonian) potential of a profile `E`, with the sign of the
first-order Shapiro delay: `D = -(E ∗ log|·|)`. -/
noncomputable def Shapiro.delay (E : EuclideanSpace ℝ (Fin 2) → ℝ)
    (y : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  -∫ x, E x * Real.log ‖y - x‖

namespace Shapiro

/-- One-dimensional kernel: a nonnegative function vanishing with its derivative at `0`
has nonnegative second derivative there. -/
theorem second_deriv_nonneg_of_nonneg {ψ ψ' : ℝ → ℝ} {a : ℝ}
    (hψ : ∀ t, HasDerivAt ψ (ψ' t) t) (h0 : ψ 0 = 0) (h0' : ψ' 0 = 0)
    (hpos : ∀ t, 0 ≤ ψ t) (ha : HasDerivAt ψ' a 0) : 0 ≤ a := by
  by_contra hneg
  rw [not_le] at hneg
  have hs := hasDerivAt_iff_tendsto_slope.mp ha
  have hev : ∀ᶠ t in 𝓝[≠] (0:ℝ), slope ψ' 0 t < 0 := hs.eventually (gt_mem_nhds hneg)
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at hev
  obtain ⟨δ, hδ, hball⟩ := hev
  have hneg' : ∀ t, 0 < t → t < δ → ψ' t < 0 := by
    intro t ht htδ
    have h := hball (y := t) (by simpa [Real.dist_eq, abs_of_pos ht] using htδ) (ne_of_gt ht)
    rw [slope_def_field, h0', sub_zero, sub_zero] at h
    by_contra hge
    rw [not_lt] at hge
    exact absurd h (not_lt.mpr (div_nonneg hge ht.le))
  have hanti : StrictAntiOn ψ (Set.Icc 0 (δ / 2)) := by
    apply strictAntiOn_of_deriv_neg (convex_Icc _ _)
    · exact fun t _ => (hψ t).continuousAt.continuousWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      rw [(hψ t).deriv]
      exact hneg' t ht.1 (by linarith [ht.2])
  have h := hanti (Set.left_mem_Icc.mpr (by positivity)) (Set.right_mem_Icc.mpr (by positivity))
    (by positivity : (0:ℝ) < δ / 2)
  linarith [hpos (δ / 2)]

/-- Tangent-plane support at `x0` forces a positive semidefinite Hessian at `x0`. -/
theorem hessian_nonneg {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (D : F → ℝ) (x0 : F) (hD : ContDiff ℝ 2 D)
    (hsupp : ∀ x, D x0 + fderiv ℝ D x0 (x - x0) ≤ D x) (w : F) :
    0 ≤ iteratedFDeriv ℝ 2 D x0 ![w, w] := by
  have hD1 : Differentiable ℝ D := hD.differentiable (by norm_num)
  have hD2 : Differentiable ℝ (fderiv ℝ D) :=
    (hD.fderiv_right (m := 1) (by norm_num)).differentiable (by norm_num)
  have hline : ∀ t : ℝ, HasDerivAt (fun s : ℝ => x0 + s • w) w t := by
    intro t
    simpa using ((hasDerivAt_id t).smul_const w).const_add x0
  let ψ : ℝ → ℝ := fun t => D (x0 + t • w) - D x0 - t * fderiv ℝ D x0 w
  let ψ' : ℝ → ℝ := fun t => fderiv ℝ D (x0 + t • w) w - fderiv ℝ D x0 w
  have h1 : ∀ t, HasDerivAt ψ (ψ' t) t := by
    intro t
    have h := (hD1 (x0 + t • w)).hasFDerivAt.comp_hasDerivAt t (hline t)
    have h3 : HasDerivAt ψ (fderiv ℝ D (x0 + t • w) w - 1 * fderiv ℝ D x0 w) t :=
      (h.sub_const (D x0)).sub ((hasDerivAt_id t).mul_const (fderiv ℝ D x0 w))
    simpa [ψ'] using h3
  have h2 : HasDerivAt ψ' (iteratedFDeriv ℝ 2 D x0 ![w, w]) 0 := by
    have hc := (hD2 (x0 + (0:ℝ) • w)).hasFDerivAt.comp_hasDerivAt (0:ℝ) (hline 0)
    have h := (hc.clm_apply (hasDerivAt_const (0:ℝ) w)).sub_const (fderiv ℝ D x0 w)
    simpa [iteratedFDeriv_two_apply, ψ'] using h
  refine second_deriv_nonneg_of_nonneg h1 ?_ ?_ ?_ h2
  · simp [ψ]
  · simp [ψ']
  · intro t
    have h := hsupp (x0 + t • w)
    simp only [add_sub_cancel_left, map_smul, smul_eq_mul] at h
    simp only [ψ]
    linarith

/-- Upper bound for the potential far from the support. -/
theorem delay_le {E : EuclideanSpace ℝ (Fin 2) → ℝ} {R : ℝ} (hR : 0 ≤ R) (hE : Integrable E)
    (hsupp : ∀ x, R < ‖x‖ → E x = 0) (y : EuclideanSpace ℝ (Fin 2)) (hy : 2 * R + 1 ≤ ‖y‖) :
    delay E y ≤ -(∫ x, E x) * Real.log ‖y‖ + (∫ x, |E x|) * Real.log 2 := by
  have hypos : 0 < ‖y‖ := by linarith
  have hlog : ∀ x, ‖x‖ ≤ R → |Real.log ‖y - x‖ - Real.log ‖y‖| ≤ Real.log 2 := by
    intro x hx
    have h1 : ‖y‖ - ‖x‖ ≤ ‖y - x‖ := norm_sub_norm_le y x
    have h2 : ‖y - x‖ ≤ ‖y‖ + ‖x‖ := norm_sub_le y x
    have hlow : ‖y‖ / 2 ≤ ‖y - x‖ := by linarith
    have hpos : 0 < ‖y - x‖ := by linarith
    have hl1 : Real.log ‖y‖ - Real.log 2 ≤ Real.log ‖y - x‖ := by
      rw [← Real.log_div hypos.ne' two_ne_zero]
      exact Real.log_le_log (by positivity) hlow
    have hl2 : Real.log ‖y - x‖ ≤ Real.log ‖y‖ + Real.log 2 := by
      rw [← Real.log_mul hypos.ne' two_ne_zero]
      exact Real.log_le_log hpos (by linarith)
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  have hbd : ∀ x, |E x * Real.log ‖y - x‖ - E x * Real.log ‖y‖| ≤ |E x| * Real.log 2 := by
    intro x
    by_cases hx : R < ‖x‖
    · simp [hsupp x hx]
    · rw [not_lt] at hx
      rw [← mul_sub, abs_mul]
      exact mul_le_mul_of_nonneg_left (hlog x hx) (abs_nonneg _)
  have key : ∀ x, E x * Real.log ‖y‖ - |E x| * Real.log 2 ≤ E x * Real.log ‖y - x‖ := by
    intro x
    have h := (abs_le.mp (hbd x)).1
    linarith
  have hint : Integrable (fun x => E x * Real.log ‖y - x‖) := by
    refine Integrable.mono' (g := fun x => |E x| * (|Real.log ‖y‖| + Real.log 2))
      (hE.abs.mul_const _) ?_ ?_
    · exact hE.aestronglyMeasurable.mul
        ((Real.measurable_log.comp (measurable_norm.comp (measurable_const.sub measurable_id))).aestronglyMeasurable)
    · refine Filter.Eventually.of_forall fun x => ?_
      have h := (abs_le.mp (hbd x))
      have h3 : |E x * Real.log ‖y‖| = |E x| * |Real.log ‖y‖| := abs_mul _ _
      rw [Real.norm_eq_abs, abs_le]
      constructor
      · have := neg_abs_le (E x * Real.log ‖y‖); nlinarith [h.1, abs_nonneg (E x)]
      · have := le_abs_self (E x * Real.log ‖y‖); nlinarith [h.2, abs_nonneg (E x)]
  have hlowI : Integrable (fun x => E x * Real.log ‖y‖ - |E x| * Real.log 2) :=
    (hE.mul_const _).sub (hE.abs.mul_const _)
  have hmono := integral_mono hlowI hint key
  rw [integral_sub (hE.mul_const _) (hE.abs.mul_const _), integral_mul_const,
    integral_mul_const] at hmono
  unfold delay
  linarith

end Shapiro

theorem shapiro_obstruction :
    (∀ (D : EuclideanSpace ℝ (Fin 2) → ℝ) (x0 : EuclideanSpace ℝ (Fin 2)),
        ContDiff ℝ 2 D →
        (∀ x, D x0 + fderiv ℝ D x0 (x - x0) ≤ D x) →
        (∀ w, 0 ≤ iteratedFDeriv ℝ 2 D x0 ![w, w]) ∧ 0 ≤ Δ D x0) ∧
    (∀ (E : EuclideanSpace ℝ (Fin 2) → ℝ) (R0 : ℝ),
        Integrable E → (∀ x, R0 < ‖x‖ → E x = 0) → 0 < ∫ x, E x →
        ∀ (x0 : EuclideanSpace ℝ (Fin 2)) (ℓ : EuclideanSpace ℝ (Fin 2) →L[ℝ] ℝ),
          ∃ b, Shapiro.delay E (x0 + b) < Shapiro.delay E x0 + ℓ b) := by
  refine ⟨?_, ?_⟩
  · intro D x0 hD hsupp
    refine ⟨Shapiro.hessian_nonneg D x0 hD hsupp, ?_⟩
    rw [laplacian_eq_iteratedFDeriv_orthonormalBasis D (EuclideanSpace.basisFun (Fin 2) ℝ)]
    exact Finset.sum_nonneg fun i _ => Shapiro.hessian_nonneg D x0 hD hsupp _
  · intro E R0 hE hsupp hQ x0 ℓ
    set R := max R0 0 with hRdef
    have hR : 0 ≤ R := le_max_right _ _
    have hsuppR : ∀ x, R < ‖x‖ → E x = 0 :=
      fun x hx => hsupp x (lt_of_le_of_lt (le_max_left _ _) hx)
    set Q := ∫ x, E x with hQdef
    set C1 := (∫ x, |E x|) * Real.log 2 with hC1
    set c := Shapiro.delay E x0 - ℓ x0 with hc
    let e0 : EuclideanSpace ℝ (Fin 2) := EuclideanSpace.single 0 1
    have he0 : ‖e0‖ = 1 := by simp [e0]
    obtain ⟨e, he, hℓe⟩ : ∃ e : EuclideanSpace ℝ (Fin 2), ‖e‖ = 1 ∧ 0 ≤ ℓ e := by
      by_cases h : 0 ≤ ℓ e0
      · exact ⟨e0, he0, h⟩
      · refine ⟨-e0, by simpa using he0, ?_⟩
        rw [map_neg]
        linarith [not_le.mp h]
    set t := max (2 * R + 1) (Real.exp ((C1 - c) / Q) + 1) with ht
    have ht1 : 2 * R + 1 ≤ t := le_max_left _ _
    have ht2 : Real.exp ((C1 - c) / Q) < t := lt_of_lt_of_le (lt_add_one _) (le_max_right _ _)
    have htpos : 0 < t := lt_of_lt_of_le (by positivity) ht1
    refine ⟨t • e - x0, ?_⟩
    have hnorm : ‖t • e‖ = t := by
      rw [norm_smul, he, mul_one, Real.norm_of_nonneg htpos.le]
    have hle := Shapiro.delay_le hR hE hsuppR (t • e) (by rw [hnorm]; exact ht1)
    rw [hnorm] at hle
    have hlog : (C1 - c) / Q < Real.log t := by
      rw [← Real.log_exp ((C1 - c) / Q)]
      exact Real.log_lt_log (Real.exp_pos _) ht2
    have hlog' : C1 - c < Real.log t * Q := (div_lt_iff₀ hQ).mp hlog
    have hℓ : ℓ (t • e - x0) = t * ℓ e - ℓ x0 := by simp
    rw [add_sub_cancel, hℓ]
    nlinarith [mul_nonneg htpos.le hℓe]
