import Mathlib

open MeasureTheory Set

namespace NullCoupling

/-- Data along a two-sided affine parameter line. In the intended application
R is null Ricci curvature, F the positive coupling and K the residual FR − F″. -/
structure Ray (F D A R K : ℝ → ℝ) : Prop where
  pos : ∀ t, 0 < F t
  first : ∀ t, HasDerivAt F (D t) t
  second : ∀ t, HasDerivAt D (A t) t
  field : ∀ t, F t * R t = K t + A t
  sign : ∀ t, R t ≤ 0
  strict : ∃ t, R t < 0

/-- Strict negativity somewhere on a nonpositive line forces K negative
somewhere. If the conformal null-convergence numerator is nonnegative,
at least one tail has finite transformed affine length and inverse-square
or faster decay of F. No endpoint regularity of F is assumed. -/
theorem complete_ray (F D A R K : ℝ → ℝ) (h : Ray F D A R K) :
    (∃ t, K t < 0) ∧
    ((∀ t, 0 ≤ 2 * F t * K t + 3 * D t ^ 2) →
      ∃ σ C T : ℝ, (σ = 1 ∨ σ = -1) ∧ 0 < C ∧ 1 ≤ T ∧
        (∀ t ≥ T, F (σ * t) ≤ C / t ^ 2) ∧
        IntegrableOn (fun t => F (σ * t)) (Ici T)) := by
  sorry

end NullCoupling
