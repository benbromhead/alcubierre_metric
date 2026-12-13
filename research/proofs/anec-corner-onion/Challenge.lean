import Mathlib

namespace Corner3O

/-- A(σ) of the O(3,1)-invariant class u = F(σ), σ = η(X,X): NEC ⇔ F''·A ≥ 0. -/
noncomputable def Aon (L F F1 σ : ℝ) : ℝ := 2*F*F1 - 2*σ*F1^2 + 1/(2*L^2)

theorem onion :
    (∀ L F F1 σ : ℝ, 0 < L → 0 < F → 0 ≤ F1 → 4*σ*L^2*F1^2 < 1 → 0 < Aon L F F1 σ) ∧
    (∀ L F F1 σ : ℝ, 0 < L → 0 < F → 0 ≤ F1 → σ ≤ 0 → 0 < Aon L F F1 σ) ∧
    (∀ L M F F1 σ : ℝ, 0 < L → 0 < F → F ≤ M → F1 < 0 → σ < -4*L^2*M^2 → 0 < Aon L F F1 σ) ∧
    (∀ L F σ : ℝ, Aon L F 0 σ = 1/(2*L^2)) ∧
    (∀ L F F1 σ : ℝ, 0 < L → 0 < F → 0 < F1 → Aon L F F1 σ ≤ 0 → F < σ*F1) := by
  sorry

end Corner3O
