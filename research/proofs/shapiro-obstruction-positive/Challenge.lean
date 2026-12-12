import Mathlib

open MeasureTheory

/-- Relative logarithmic potential of a profile `I` on the plane, normalised at the base point `x0`:
`relPot I x0 y = ∫ I(x) (log|y - x| - log|x0 - x|) dx`. For a transverse column density `I` the
first-order Shapiro delay difference between the lines through `y` and `x0` is `-8G * relPot I x0 y`. -/
noncomputable def Shapiro.relPot (I : EuclideanSpace ℝ (Fin 2) → ℝ)
    (x0 y : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  ∫ x, I x * (Real.log ‖y - x‖ - Real.log ‖x0 - x‖)

theorem shapiro_obstruction_positive :
    ∀ (I : EuclideanSpace ℝ (Fin 2) → ℝ),
      Integrable I → (∃ M, ∀ x, I x ≤ M) → (∀ x, 0 ≤ I x) → 0 < ∫ x, I x →
      ∀ x0 : EuclideanSpace ℝ (Fin 2),
        (∀ y, Integrable (fun x => I x * (Real.log ‖y - x‖ - Real.log ‖x0 - x‖))) ∧
        (∃ c C : ℝ, 0 < c ∧ ∀ y, 1 ≤ ‖y - x0‖ →
          c * Real.log ‖y - x0‖ - C ≤ Shapiro.relPot I x0 y) ∧
        (∀ (Bd : EuclideanSpace ℝ (Fin 2) → ℝ) (Mb : ℝ), (∀ x, |Bd x| ≤ Mb) →
          ∀ ℓ : EuclideanSpace ℝ (Fin 2) →L[ℝ] ℝ,
            ∃ b, -Shapiro.relPot I x0 (x0 + b) + Bd (x0 + b) < Bd x0 + ℓ b) := by
  sorry
