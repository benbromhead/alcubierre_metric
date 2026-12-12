import Mathlib

open MeasureTheory

/-- Log-weighted disc integral of a transverse profile `E`:
`discLogMean E r = ∫_{|x| < r} E(x) (log r - log |x|) d²x`. For the profile
`E(x) = ∫ R_vv dv` of the second-order metric this is `π` times the averaged second-order gain
`Ā(r)` of a rival curve at transverse distance `r`. -/
noncomputable def discLogMean (E : EuclideanSpace ℝ (Fin 2) → ℝ) (r : ℝ) : ℝ :=
  ∫ x in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r, E x * (Real.log r - Real.log ‖x‖)

/-- Total-charge criterion. If the transverse profile `E` is integrable and bounded (any sign, no
decay rate, no log-moment) and its total `∫ E` is positive, then the log-weighted disc integral
grows at least like `(∫ E / 2) log r`, hence is positive for all large radii. -/
theorem total_charge_log_growth :
    ∀ (E : EuclideanSpace ℝ (Fin 2) → ℝ),
      Integrable E → (∃ M, ∀ x, |E x| ≤ M) → 0 < ∫ x, E x →
      (∀ r : ℝ, 0 < r → IntegrableOn (fun x => E x * (Real.log r - Real.log ‖x‖))
          (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r)) ∧
      (∃ C r₀ : ℝ, ∀ r : ℝ, r₀ ≤ r → (∫ x, E x) / 2 * Real.log r - C ≤ discLogMean E r) ∧
      (∃ r₁ : ℝ, ∀ r : ℝ, r₁ ≤ r → 0 < discLogMean E r) := by
  sorry
