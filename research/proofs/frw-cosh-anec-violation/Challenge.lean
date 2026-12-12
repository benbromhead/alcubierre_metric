import Mathlib

open Real MeasureTheory Set Filter
open scoped Topology ContDiff

noncomputable section
namespace FRWCosh

/-- Hubble rate `H = ȧ/a` of a scale factor `a(t)` (cosmic time). -/
def hub (a : ℝ → ℝ) (t : ℝ) : ℝ := deriv a t / a t

/-- Trace-anomaly energy density of conformal fields in spatially flat FRW (units `8πG = 1`),
as a function of `H, Ḣ, Ḧ`; `α` multiplies the `□R`-type term, `β` the Euler-type term. -/
def rhoQ (α β H H1 H2 : ℝ) : ℝ :=
  3 * β * H ^ 4 + α * (18 * H ^ 2 * H1 + 6 * H * H2 - 3 * H1 ^ 2)

/-- The matching pressure (from the `ij` component; equivalently from conservation). -/
def pQ (α β H H1 H2 H3 : ℝ) : ℝ :=
  -β * (3 * H ^ 4 + 4 * H ^ 2 * H1) - α * (2 * H3 + 12 * H * H2 + 9 * H1 ^ 2 + 18 * H ^ 2 * H1)

/-- `a` solves the semiclassical FRW equations with anomaly coefficients `α, β` and radiation
constant `ρr` (radiation energy density `ρr / a⁴`, pressure one third of it). -/
structure IsSolution (α β : ℝ) (a : ℝ → ℝ) (ρr : ℝ) : Prop where
  smooth : ContDiff ℝ ∞ a
  pos : ∀ t, 0 < a t
  eq00 : ∀ t, 3 * hub a t ^ 2 =
    ρr / a t ^ 4 + rhoQ α β (hub a t) (deriv (hub a) t) (deriv (deriv (hub a)) t)
  eqij : ∀ t, -(2 * deriv (hub a) t + 3 * hub a t ^ 2) =
    ρr / (3 * a t ^ 4) + pQ α β (hub a t) (deriv (hub a) t) (deriv (deriv (hub a)) t)
      (deriv (deriv (deriv (hub a))) t)

/-- Null geodesics are complete: the affine parameter `λ(t) = ∫₀ᵗ a` maps `ℝ` onto `ℝ` bijectively. -/
def NullComplete (a : ℝ → ℝ) : Prop :=
  Function.Bijective (fun t : ℝ => ∫ s in (0:ℝ)..t, a s)

/-- Conformal time `η(t) = ∫₀ᵗ ds / a(s)`. -/
def confTime (a : ℝ → ℝ) (t : ℝ) : ℝ := ∫ s in (0:ℝ)..t, (a s)⁻¹

/-- The null ray `η ↦ (η, η e₁)` of the metric `a²(-dη² + dx²)` is achronal: no curve
`η ↦ (η, x η)` that is timelike (`‖x'‖ < 1`) joins two of its points. -/
def NullRayAchronal (a : ℝ → ℝ) : Prop :=
  ∀ η₁ ∈ Set.range (confTime a), ∀ η₂ ∈ Set.range (confTime a), η₁ < η₂ →
    ¬ ∃ x : ℝ → EuclideanSpace ℝ (Fin 3),
      ContinuousOn x (Set.Icc η₁ η₂) ∧
      (∀ η ∈ Set.Ioo η₁ η₂, DifferentiableAt ℝ x η ∧ ‖deriv x η‖ < 1) ∧
      x η₁ = η₁ • EuclideanSpace.single (0 : Fin 3) (1 : ℝ) ∧
      x η₂ = η₂ • EuclideanSpace.single (0 : Fin 3) (1 : ℝ)

/-- `R_ab k^a k^b` along the null geodesic with `k^t = 1/a` in flat FRW. -/
def Rkk (a : ℝ → ℝ) (t : ℝ) : ℝ := -2 * deriv (hub a) t / a t ^ 2

/-- Integrand of the ANEC integral in cosmic time (`dλ = a dt`). -/
def anecIntegrand (a : ℝ → ℝ) (t : ℝ) : ℝ := Rkk a t * a t

/-- The ANEC integral `∫ R_kk dλ` (equal to `8πG ∫ T_kk dλ` on shell). -/
def anec (a : ℝ → ℝ) : ℝ := ∫ t, anecIntegrand a t

/-- **Exact bounce and failure of the strict FRW-reduced ANEC statement.**
(1) For every `α > 0`, with `β = 2α`, `h = 1/√(2α)`, `a(t) = cosh (h t)` and radiation constant
`ρr = 3/(4α) > 0`: the semiclassical FRW equations hold, null geodesics are complete, the null ray is
achronal, the ANEC integrand is integrable and the ANEC integral equals `-π h < 0`.
(2) Hence "every solution with `ρr ≥ 0`, complete and achronal null geodesics and integrable integrand
has non-negative ANEC integral" is false. -/
theorem frw_cosh_anec_violation :
    (∀ α : ℝ, 0 < α →
      0 < 3 / (4 * α) ∧
      IsSolution α (2 * α) (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) (3 / (4 * α)) ∧
      NullComplete (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) ∧
      NullRayAchronal (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) ∧
      Integrable (anecIntegrand (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t))) ∧
      anec (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) = -π * (1 / Real.sqrt (2 * α)) ∧
      anec (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) < 0) ∧
    ¬ (∀ (α β : ℝ) (a : ℝ → ℝ) (ρr : ℝ), 0 ≤ ρr → IsSolution α β a ρr → NullComplete a →
        NullRayAchronal a → Integrable (anecIntegrand a) → 0 ≤ anec a) := by
  sorry
