import Mathlib

open Set

namespace AdsEndDistance

/-- Finite AdS-type slice ends are at infinite proper distance (small12 sec. 11). If `0 < psi x <= L (b - x)` on `[a, b)`
(the literal A_small slope bound `|psi_x| <= L` with `psi -> 0` at the end `b`) and `psi` is continuous there, then the proper
distance `int_a^t dx / psi` exceeds every bound before `b`. -/
theorem ads_end_infinite :
    ∀ (L a b : ℝ) (ψ : ℝ → ℝ), 0 < L → a < b → ContinuousOn ψ (Ico a b) →
      (∀ x ∈ Ico a b, 0 < ψ x ∧ ψ x ≤ L * (b - x)) →
      ∀ M : ℝ, ∃ t ∈ Ioo a b, M ≤ ∫ x in a..t, 1 / ψ x := by
  sorry

end AdsEndDistance
