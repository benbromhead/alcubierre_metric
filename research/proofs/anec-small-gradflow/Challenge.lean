import Mathlib

open Set

noncomputable section
namespace GradFlow

/-- The Minkowski metric `diag(-1, 1, 1, 1)` acting on column vectors. -/
def eta : Matrix (Fin 4) (Fin 4) ℝ := !![-1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]

/-- **Gradient-flow kernel for the conformal-gradient bound** (decaying conformally flat members
`g = ψ⁻² η`, `n = N/ψ`, `dn = η((P - R/6)∇ψ)/ψ²`).

(A) Good-cone lemma: two covectors `α ≠ 0`, `β` with `β ≠ t α` for every `|t| ≥ L` admit a vector `X`
with `α X > 0` and `|β X| < L α X`.

(B) Linear-algebra bridge: if `G ≠ 0` and every real `μ` with `A G = μ G` has `|μ| ≤ Λ₁ < Λ`, then
there is `X` with `η(G, X) > 0` and `|η(A G, X)| < Λ η(G, X)` (`A = (P - R/6)/ψ²`, `G = ∇ψ`).

(C) One-dimensional drift: along a curve parametrised by `ψ` (`p' = 1`) with `|m'| ≤ Λ / p²`,
`|m(T) - m(0)| ≤ Λ (1/p(0) - 1/p(T))` (`m = n` along the curve). -/
theorem gradflow :
    (∀ (α β : Fin 4 → ℝ) (L : ℝ), 0 < L → α ≠ 0 → (∀ t : ℝ, β = t • α → |t| < L) →
      ∃ X : Fin 4 → ℝ, 0 < α ⬝ᵥ X ∧ |β ⬝ᵥ X| < L * (α ⬝ᵥ X)) ∧
    (∀ (A : Matrix (Fin 4) (Fin 4) ℝ) (G : Fin 4 → ℝ) (Λ₁ Λ : ℝ), G ≠ 0 → 0 ≤ Λ₁ → Λ₁ < Λ →
      (∀ μ : ℝ, A.mulVec G = μ • G → |μ| ≤ Λ₁) →
      ∃ X : Fin 4 → ℝ, 0 < (eta.mulVec G) ⬝ᵥ X ∧
        |(eta.mulVec (A.mulVec G)) ⬝ᵥ X| < Λ * ((eta.mulVec G) ⬝ᵥ X)) ∧
    (∀ (p m m' : ℝ → ℝ) (Λ T : ℝ), 0 ≤ T → 0 ≤ Λ → (∀ t, HasDerivAt p 1 t) →
      (∀ t, HasDerivAt m (m' t) t) → (∀ t ∈ Icc 0 T, 0 < p t) →
      (∀ t ∈ Icc 0 T, |m' t| ≤ Λ / p t ^ 2) →
      |m T - m 0| ≤ Λ * (1 / p 0 - 1 / p T)) := by
  sorry

end GradFlow
