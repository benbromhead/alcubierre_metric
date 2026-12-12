import Mathlib

open MeasureTheory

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
  sorry
