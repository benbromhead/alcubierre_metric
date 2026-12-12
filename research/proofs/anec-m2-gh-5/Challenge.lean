import Mathlib

open Real MeasureTheory Filter Topology

noncomputable section
namespace ClosedU

/-! ### Closed FRW universes in conformal time (definitions verbatim from `anec-m2-gh-2`)
`g = a(η)² (−dη² + dΩ₃²)` on `ℝ × S³`, `S³ = {y ∈ ℝ⁴ : |y| = 1}`; causal character is tested
against `−dη² + |dy|²` (conformal invariance). -/

/-- `p` lies on the unit sphere `S³ ⊂ ℝ⁴`. -/
def OnS3 (p : Fin 4 → ℝ) : Prop := ∑ k, p k ^ 2 = 1

/-- `s ↦ (η s, y s)` restricted to `[s₁, s₂]` is an absolutely continuous curve in `ℝ × S³` that is
almost everywhere future-directed (`dη/ds > 0`) and causal (`|dy/ds|² ≤ (dη/ds)²`). -/
def IsCausalS3 (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ) (s₁ s₂ : ℝ) : Prop :=
  AbsolutelyContinuousOnInterval η s₁ s₂ ∧
  (∀ k : Fin 4, AbsolutelyContinuousOnInterval (fun s => y s k) s₁ s₂) ∧
  (∀ s, OnS3 (y s)) ∧
  ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ →
    0 < deriv η s ∧ ∑ k, deriv (fun s => y s k) s ^ 2 ≤ deriv η s ^ 2

/-- Spatial track of the null geodesic through the pole `N = (0, 0, 0, 1)`. -/
def gamS3 (θ : ℝ) : Fin 4 → ℝ := ![-Real.sin θ, 0, 0, Real.cos θ]

/-- The region `U = {(η, y) : |η| + dist(y, N) < π}` of a closed universe `|η| < π/2`, written
algebraically: for `|η| < π/2`, `|η| + arccos (y 3) < π ↔ y 3 + cos η > 0`. -/
def InU (e : ℝ) (p : Fin 4 → ℝ) : Prop := 0 < p 3 + Real.cos e

/-- **GH5 kernel: the region `U` is causally convex; it contains the hemisphere chart and the pole
geodesic; closed cosh bounces exist on `β > 3|α|`.**
(U1) In a closed universe with `|η| < π/2`, every future-directed causal curve whose end points lie
in `U` stays in `U`.
(U2) `U` contains every point `(η, y)` with `|η| < π/2` and `y 3 ≥ 0` (the hemisphere chart of
`anec-m2-iff`, image `{y 3 > 0}`), in particular the pole geodesic `θ ↦ (θ, gamS3 θ)`, `|θ| < π/2`.
(U3) For `α < 0 < β + 3α` there are `b0, c > 0` with `c b0 > 1` such that the two coefficients of
`hemi_family_nec` (project `anec-m2-iff`) are non-negative: the closed cosh bounce
`a = b0 cosh(c t)` is an NEC-law witness with conformal height `< π`. -/
theorem closed_u :
    (∀ (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ) (s₁ s₂ : ℝ), s₁ < s₂ → IsCausalS3 η y s₁ s₂ →
      (∀ s ∈ Set.Icc s₁ s₂, |η s| < π / 2) →
      InU (η s₁) (y s₁) → InU (η s₂) (y s₂) → ∀ s ∈ Set.Icc s₁ s₂, InU (η s) (y s)) ∧
    (∀ (e : ℝ) (p : Fin 4 → ℝ), |e| < π / 2 → 0 ≤ p 3 → InU e p) ∧
    (∀ θ : ℝ, |θ| < π / 2 → InU θ (gamS3 θ)) ∧
    (∀ α β : ℝ, α < 0 → 0 < β + 3 * α → ∃ b0 c : ℝ, 0 < b0 ∧ 0 < c ∧ 1 < c ^ 2 * b0 ^ 2 ∧
      0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1) ∧
      0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (β - α) - 1)) := by
  sorry

end ClosedU
