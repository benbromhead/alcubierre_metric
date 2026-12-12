import Mathlib

open Real MeasureTheory Filter Topology

noncomputable section
namespace ClosedGH

/-! ### Closed FRW universes in conformal time
`g = a(η)² (−dη² + dΩ₃²)` on `ℝ × S³` (any smooth `a > 0`), with `S³ = {y ∈ ℝ⁴ : |y| = 1}` carrying
the round metric induced from `ℝ⁴`. The causal character of a curve does not depend on the
conformal factor `a(η)² > 0`, so curves are tested against `−dη² + |dy|²`. -/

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

/-- Same as `IsCausalS3`, timelike: `|dy/ds|² < (dη/ds)²` almost everywhere. -/
def IsTimelikeS3 (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ) (s₁ s₂ : ℝ) : Prop :=
  AbsolutelyContinuousOnInterval η s₁ s₂ ∧
  (∀ k : Fin 4, AbsolutelyContinuousOnInterval (fun s => y s k) s₁ s₂) ∧
  (∀ s, OnS3 (y s)) ∧
  ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ →
    0 < deriv η s ∧ ∑ k, deriv (fun s => y s k) s ^ 2 < deriv η s ^ 2

/-- Spatial track of the null geodesic through the pole `(0, 0, 0, 1)`: the unit-speed great
circle in the `(y⁰, y³)` plane; the geodesic is `θ ↦ (η, y) = (θ, gamS3 θ)`. -/
def gamS3 (θ : ℝ) : Fin 4 → ℝ := ![-Real.sin θ, 0, 0, Real.cos θ]

/-- In the closed universe `(−L/2, L/2) × S³` of conformal height `L`, the null geodesic
`θ ↦ (θ, gamS3 θ)`, `|θ| < L/2`, is achronal: no future-directed timelike curve inside the universe
joins two of its points. -/
def AchronalS3 (L : ℝ) : Prop :=
  ∀ (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ) (s₁ s₂ : ℝ), s₁ < s₂ → IsTimelikeS3 η y s₁ s₂ →
    (∀ s ∈ Set.Icc s₁ s₂, |η s| < L / 2) →
    ¬ ((∃ θ₁ : ℝ, |θ₁| < L / 2 ∧ η s₁ = θ₁ ∧ y s₁ = gamS3 θ₁) ∧
      (∃ θ₂ : ℝ, |θ₂| < L / 2 ∧ η s₂ = θ₂ ∧ y s₂ = gamS3 θ₂))

/-- **Closed universes are globally hyperbolic; the pole geodesic is achronal iff `L ≤ π`.**
(K0) `gamS3` stays on `S³`, has unit speed and solves the great-circle equation `y'' = −y`
(so `θ ↦ (θ, gamS3 θ)` is a null curve of `a(η)²(−dη² + dΩ₃²)`).
(K1) Every causal curve defined on all of `ℝ` whose conformal time is bounded above (below)
converges, as `s → +∞` (`−∞`), to a point of `ℝ × S³`: an inextendible causal curve of the
universe `(η₋, η₊) × S³` has `η → η₊` (`η₋`), so every level set of `η` is a Cauchy surface.
(K2) For `L > 0`, the pole geodesic of the universe of conformal height `L` is achronal iff
`L ≤ π`. -/
theorem closed_gh :
    (∀ θ : ℝ, OnS3 (gamS3 θ) ∧ ∑ k, deriv (fun t => gamS3 t k) θ ^ 2 = 1 ∧
      ∀ k : Fin 4, deriv (fun t => deriv (fun t => gamS3 t k) t) θ = -gamS3 θ k) ∧
    (∀ (η : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ), (∀ s₁ s₂ : ℝ, s₁ < s₂ → IsCausalS3 η y s₁ s₂) →
      (BddAbove (Set.range η) → ∃ (e : ℝ) (p : Fin 4 → ℝ),
        Tendsto η atTop (𝓝 e) ∧ Tendsto y atTop (𝓝 p) ∧ OnS3 p) ∧
      (BddBelow (Set.range η) → ∃ (e : ℝ) (p : Fin 4 → ℝ),
        Tendsto η atBot (𝓝 e) ∧ Tendsto y atBot (𝓝 p) ∧ OnS3 p)) ∧
    (∀ L : ℝ, 0 < L → (AchronalS3 L ↔ L ≤ π)) := by
  sorry

end ClosedGH
