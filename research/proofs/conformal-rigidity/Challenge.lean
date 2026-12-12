import Mathlib

open MeasureTheory intervalIntegral

namespace ConformalRigidity

/-- Null-null Ricci component along a null geodesic of `Ω² η`, with `w = log Ω` as a function of the
affine parameter: `R_kk = -2 (w'' + w'^2)`. -/
noncomputable def Rkk (w : ℝ → ℝ) (x : ℝ) : ℝ := -2 * (deriv (deriv w) x + (deriv w x) ^ 2)

/-- **Conformally flat rigidity (strict form).** `w = log Ω` along a complete null geodesic of a
spacetime conformal to Minkowski, as a function of the affine parameter on all of `ℝ`. -/
theorem conformal_rigidity (w : ℝ → ℝ) (hw : ContDiff ℝ 2 w) :
    (∀ a b : ℝ, ∫ x in a..b, Rkk w x =
        -2 * (deriv w b - deriv w a) - 2 * ∫ x in a..b, (deriv w x) ^ 2) ∧
    ((∀ x, deriv w x = 0) ∨
        ∃ ε : ℝ, 0 < ε ∧ ∀ T₀ : ℝ, ∃ T : ℝ, T₀ ≤ T ∧ ∫ x in (-T)..T, Rkk w x < -ε) ∧
    ((∀ ε : ℝ, 0 < ε → ∃ T₀ : ℝ, ∀ a b : ℝ, a ≤ -T₀ → T₀ ≤ b → -ε ≤ ∫ x in a..b, Rkk w x) →
        ∀ x, deriv w x = 0) ∧
    ((∀ x, deriv w x = 0) → ∀ a b : ℝ, ∫ x in a..b, Rkk w x = 0) := by
  sorry

end ConformalRigidity
