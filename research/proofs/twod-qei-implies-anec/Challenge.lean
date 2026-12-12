import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Calculus.Deriv.Support
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.MeasureTheory.Function.LocallyIntegrable

open MeasureTheory Filter

/-- "A line quantum energy inequality implies ANEC" (analytic step of Theorem T, `local://swarm/twod.md`).
`T` is the null energy `⟨T_λλ⟩` along a complete null geodesic with affine parameter `x ∈ ℝ`; `hQ` is the
quantum energy inequality `∫ T φ² ≥ -C ∫ φ'²` for all smooth compactly supported `φ`. Then
(1) if `T` is integrable, `∫ T ≥ 0` (ANEC); (2) without integrability, for every smooth compactly
supported window `F` the cut-off averages `∫ T(x) F(x/L)² dx` are eventually `≥ -ε` as `L → ∞`. -/
theorem twod_qei_implies_anec (T : ℝ → ℝ) (C : ℝ)
    (hQ : ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(C * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, T x * (φ x) ^ 2) :
    (Integrable T → 0 ≤ ∫ x, T x) ∧
      (∀ F : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) F → HasCompactSupport F → ∀ ε : ℝ, 0 < ε →
        ∀ᶠ L : ℝ in atTop, -ε ≤ ∫ x, T x * (F (x / L)) ^ 2) := by sorry
