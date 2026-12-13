import Mathlib

open Set

noncomputable section
namespace GradFlowBG

/-- **Fat good cone** (bounded-geometry gradient bound, small18 sec. 9). Covectors `α = dψ ≠ 0`
and `β = dn` on `ℝ⁴` (Euclidean dot product). If `β` is never `ε`-close to `t α` with `|t| ≥ L`
(`‖β - t α‖² > ε² ‖α‖²`) and `‖β‖ ≤ K ‖α‖`, then there is a vector `X` with `α X > 0`,
`|β X| < L α X` and `‖X‖ ‖α‖ ≤ (1 + K/ε) α X` (a uniformly fat cone). -/
theorem fat_cone :
    ∀ (α β : Fin 4 → ℝ) (L ε K : ℝ), 0 < L → 0 < ε → 0 ≤ K → α ≠ 0 →
      β ⬝ᵥ β ≤ K ^ 2 * (α ⬝ᵥ α) →
      (∀ t : ℝ, L ≤ |t| → ε ^ 2 * (α ⬝ᵥ α) < (β - t • α) ⬝ᵥ (β - t • α)) →
      ∃ X : Fin 4 → ℝ, 0 < α ⬝ᵥ X ∧ |β ⬝ᵥ X| < L * (α ⬝ᵥ X) ∧
        (X ⬝ᵥ X) * (α ⬝ᵥ α) ≤ (1 + K / ε) ^ 2 * (α ⬝ᵥ X) ^ 2 := by
  sorry

end GradFlowBG
