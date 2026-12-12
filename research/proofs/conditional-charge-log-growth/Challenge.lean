import Mathlib

open MeasureTheory Filter Topology

/-- Log-weighted disc integral of a transverse profile `E` (as in `total-charge-log-growth`). -/
noncomputable def discLogMean (E : EuclideanSpace ℝ (Fin 2) → ℝ) (r : ℝ) : ℝ :=
  ∫ x in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r, E x * (Real.log r - Real.log ‖x‖)

/-- Charge of `E` inside the disc of radius `σ`. -/
noncomputable def discCharge (E : EuclideanSpace ℝ (Fin 2) → ℝ) (σ : ℝ) : ℝ :=
  ∫ x in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) σ, E x

theorem conditional_charge_log_growth :
    ∀ (E : EuclideanSpace ℝ (Fin 2) → ℝ) (Q : ℝ),
      Measurable E → (∃ M, ∀ x, |E x| ≤ M) → 0 < Q →
      Tendsto (discCharge E) atTop (𝓝 Q) →
      (∀ r : ℝ, 0 < r → discLogMean E r = ∫ σ in (0:ℝ)..r, discCharge E σ / σ) ∧
      (∃ C r₀ : ℝ, ∀ r : ℝ, r₀ ≤ r → Q / 2 * Real.log r - C ≤ discLogMean E r) ∧
      (∀ B : ℝ → ℝ, (∃ D, ∀ r, |B r| ≤ D) →
        ∃ r₁ : ℝ, ∀ r : ℝ, r₁ ≤ r → 0 < discLogMean E r + B r) := by
  sorry
