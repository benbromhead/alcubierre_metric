import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Tactic

open Filter MeasureTheory Set Topology

namespace SignedResponse

noncomputable def kernel (r s : ℝ) : ℝ :=
  (3 * r^2 + s^2) / (3 * r * (r^2 - s^2)^3)

noncomputable def density (a R b : ℝ) (j : ℝ → ℝ) (r : ℝ) : ℝ :=
  -(48 * b * ∫ s in a..R, j s * kernel r s)

noncomputable def smear (a R L U b : ℝ) (j φ : ℝ → ℝ) : ℝ :=
  ∫ r in L..U, φ r * density a R b j r

structure Hump (a R : ℝ) (g j : ℝ → ℝ) : Prop where
  cg : Continuous g
  cj : Continuous j
  deriv : ∀ s ∈ Ioo a R, HasDerivAt g (j s) s
  left : g a = 0
  right : g R = 0
  nonpos : ∀ s ∈ Icc a R, g s ≤ 0
  strict : ∃ s ∈ Ioo a R, g s < 0

/-- `j` is the derivative of the unscaled first mass variation `g`. The test
    weight `φ` may include the angular area factor. `D` is the exact smeared
    observable; its one-sided response law is an input, not a QFT theorem. -/
theorem exteriorObstruction (a R L U b : ℝ) (ha : 0 < a) (haR : a < R)
    (hL : R < L) (hU : L < U) (hb : 0 < b)
    (g j φ : ℝ → ℝ) (hg : Hump a R g j)
    (hφ : ContinuousOn φ (Icc L U)) (hφ₀ : ∀ r ∈ Icc L U, 0 ≤ φ r)
    (hφ₁ : ∃ r ∈ Ioo L U, 0 < φ r) :
    (∀ r, R < r → density a R b j r < 0) ∧ smear a R L U b j φ < 0 ∧
    ∀ D : ℝ → ℝ, Tendsto (fun e => D e / e) (𝓝[>] 0) (𝓝 (smear a R L U b j φ)) →
      (∀ᶠ e in 𝓝[>] (0 : ℝ), D e < 0) ∧
      ¬ ∃ e : ℕ → ℝ, Tendsto e atTop (𝓝[>] 0) ∧ ∀ n, D (e n) = 0 := by
  sorry

end SignedResponse
