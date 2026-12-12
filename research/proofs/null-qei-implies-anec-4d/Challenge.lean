import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Calculus.Deriv.Support
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

open MeasureTheory Filter Topology

noncomputable section
namespace NullQEI4d

/-- Smooth, compactly supported real test function on the line. -/
def IsTest (φ : ℝ → ℝ) : Prop :=
  ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ ∧ HasCompactSupport φ

/-- Quadratic form of the d = 4 double-smeared null-energy bound on a product window
`g(u,v) = φ(u) ψ(v)` with boost parameter `a = e^{2η} > 0`:
`a³ ‖φ‖² ‖ψ''‖² + 6 a ‖φ'‖² ‖ψ'‖² + a⁻¹ ‖φ''‖² ‖ψ‖²` (L² norms on ℝ).
`u` is the affine parameter along the null geodesics, `v` the transverse null coordinate. -/
def dsQ (a : ℝ) (φ ψ : ℝ → ℝ) : ℝ :=
  a ^ 3 * ((∫ u, (φ u) ^ 2) * ∫ v, (deriv (deriv ψ) v) ^ 2)
    + 6 * a * ((∫ u, (deriv φ u) ^ 2) * ∫ v, (deriv ψ v) ^ 2)
    + a⁻¹ * ((∫ u, (deriv (deriv φ) u) ^ 2) * ∫ v, (ψ v) ^ 2)

/-- Global (all scales) flat-form double-smeared null energy condition with constant `C` for the
null energy `T u v` on the tube `|v| < r`: for every product window and every boost `a > 0`,
`∫∫ T φ(u)² ψ(v)² du dv ≥ - C · dsQ a φ ψ`. -/
def DSNEC (r : ℝ) (T : ℝ → ℝ → ℝ) (C : ℝ) : Prop :=
  ∀ φ ψ : ℝ → ℝ, IsTest φ → IsTest ψ → (∀ v, r ≤ |v| → ψ v = 0) → ∀ a : ℝ, 0 < a →
    -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2

/-- Null energy along the null geodesics of the flat-FRW `cosh` bounce (`a(t) = cosh (h t)`),
as a function of the affine parameter: `-2h² / (1 + (h u)²)²`. -/
def coshProfile (h u : ℝ) : ℝ := -(2 * h ^ 2) / (1 + (h * u) ^ 2) ^ 2

theorem null_qei_implies_anec_4d :
    -- (A) the global double-smeared inequality implies ANEC
    (∀ (r : ℝ) (T : ℝ → ℝ → ℝ) (C : ℝ), 0 < r → DSNEC r T C →
      -- (A1) window bound, decaying like `L⁻²`
      (∀ F ψ : ℝ → ℝ, IsTest F → IsTest ψ → (∀ v, r ≤ |v| → ψ v = 0) → ∀ L : ℝ, 0 < L →
        -(C / L ^ 2 * dsQ 1 F ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (F (p.1 / L)) ^ 2 * (ψ p.2) ^ 2) ∧
      -- (A2) transversally smeared ANEC
      (∀ ψ : ℝ → ℝ, IsTest ψ → (∀ v, r ≤ |v| → ψ v = 0) →
        Integrable (fun p : ℝ × ℝ => T p.1 p.2 * (ψ p.2) ^ 2) →
        0 ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (ψ p.2) ^ 2) ∧
      -- (A3) ANEC on the central geodesic `v = 0`
      (Continuous (fun p : ℝ × ℝ => T p.1 p.2) →
        (∃ G : ℝ → ℝ, Integrable G ∧ ∀ u v, |v| < r → |T u v| ≤ G u) →
        0 ≤ ∫ u, T u 0)) ∧
    -- (B) it fails, for every constant, on any tube of geodesics sharing a profile of negative total
    (∀ (r : ℝ) (τ : ℝ → ℝ) (C : ℝ), 0 < r → Integrable τ → (∫ u, τ u) < 0 →
      ¬ DSNEC r (fun u _ => τ u) C) ∧
    -- (B') the cosh profile is such a profile, and is bounded below by `-2h²`
    (∀ h : ℝ, 0 < h → Integrable (coshProfile h) ∧ (∫ u, coshProfile h u) < 0 ∧
      ∀ u, -(2 * h ^ 2) ≤ coshProfile h u) ∧
    -- (C1) scale-restricted line inequality (SNEC form) is automatic for null energy bounded below
    (∀ (τ : ℝ → ℝ) (m C ρ u₀ : ℝ), Continuous τ → 0 ≤ m → (∀ u, -m ≤ τ u) → 4 * m * ρ ^ 2 ≤ C →
      ∀ φ : ℝ → ℝ, IsTest φ → (∀ u, ρ ≤ |u - u₀| → φ u = 0) →
        -(C * ∫ u, (deriv φ u) ^ 2) ≤ ∫ u, τ u * (φ u) ^ 2) ∧
    -- (C2) scale-restricted double-smeared inequality is automatic for null energy bounded below
    (∀ (T : ℝ → ℝ → ℝ) (m C ρu ρv u₀ v₀ : ℝ), Continuous (fun p : ℝ × ℝ => T p.1 p.2) →
      0 ≤ m → (∀ u v, -m ≤ T u v) → 0 < ρu → 0 < ρv → 16 * m * ρu ^ 3 * ρv ≤ C →
      ∀ φ ψ : ℝ → ℝ, IsTest φ → IsTest ψ →
        (∀ u, ρu ≤ |u - u₀| → φ u = 0) → (∀ v, ρv ≤ |v - v₀| → ψ v = 0) →
        ∀ a : ℝ, 0 < a →
          -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2) := by
  sorry

end NullQEI4d
