import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
open scoped RealInnerProductSpace
namespace Arrival
abbrev V := EuclideanSpace ℝ (Fin 3)
abbrev Pair := V × V

def displacement (r : ℝ) (p : Pair) : V := p.2 - r • p.1

def starts (S : Set Pair) (R : ℝ) : Set Pair := {p ∈ S | ‖p.1‖ ≤ R}

/-- No competitor enters at or behind the initial plane and exits at or ahead
of the final plane with at least one strict inequality. -/
def supported (S : Set Pair) (p : Pair) (e : V) : Prop :=
  ∀ q ∈ S, ⟪e, q.1⟫ ≤ ⟪e, p.1⟫ → ⟪e, p.2⟫ ≤ ⟪e, q.2⟫ →
    ⟪e, q.1⟫ = ⟪e, p.1⟫ ∧ ⟪e, p.2⟫ = ⟪e, q.2⟫

/-- Endpoint variation and its affine flux identity. The geometric origin
of these data (null curves, parallel screens, tidal curvature) is external. -/
structure Screen (S : Set Pair) (p : Pair) (e : V) (r a b : ℝ) where
  x : ℝ → V
  y : ℝ → V
  x0 : x 0 = p.1
  y0 : y 0 = p.2
  feasible : ∀ᶠ s in 𝓝 (0 : ℝ), (x s, y s) ∈ S
  v : ℝ → V
  w : ℝ → V
  dx : ∀ s, HasDerivAt x (v s) s
  dy : ∀ s, HasDerivAt y (w s) s
  unitX : ‖v 0‖ = 1
  unitY : ‖w 0‖ = 1
  A : V
  B : V
  dv : HasDerivAt v A 0
  dw : HasDerivAt w B 0
  flux : ℝ → ℝ
  tidal : ℝ → ℝ
  df : ∀ t ∈ Icc a b, HasDerivAt flux (tidal t) t
  reg : ContinuousOn tidal (Icc a b)
  left : flux a = r * ⟪e, A⟫
  right : flux b = ⟪e, B⟫

def TwoScreens (S : Set Pair) (p : Pair) (e : V) (r a b : ℝ) : Prop :=
  ∃ U W : Screen S p e r a b, ⟪U.v 0, W.v 0⟫ = 0 ∧ ⟪U.w 0, W.w 0⟫ = 0

/-- A finite advance forces a globally supported pair and a strict negative
integrated trace for every pair of admissible screen variations there.
Existence of two variations is an explicit premise, not a vacuous universal. -/
theorem advance (S : Set Pair) (T δ R : ℝ) (hT : 0 < T) (hδ : 0 < δ) (hR : 0 < R)
    (compact : IsCompact (starts S R))
    (witness : ∃ y : V, ((0 : V),y) ∈ S ∧ T + δ ≤ ‖y‖)
    (tail : ∀ p ∈ S, R ≤ ‖p.1‖ → ‖p.2 - p.1‖ ≤ T + δ / 4)
    (variation : ∀ (r : ℝ) (p : Pair) (e : V), 1 < r → p ∈ S → ‖p.1‖ < R →
      ‖e‖ = 1 → displacement r p = ‖displacement r p‖ • e →
      IsMaxOn (fun q => ‖displacement r q‖) (starts S R) p →
      ∃ a b : ℝ, a < b ∧ TwoScreens S p e r a b) :
    let r := 1 + δ / (2 * R)
    ∃ (p : Pair) (e : V), p ∈ S ∧ ‖p.1‖ < R ∧ ‖e‖ = 1 ∧
      displacement r p = ‖displacement r p‖ • e ∧ T + δ / 2 ≤ ⟪e, p.2 - p.1⟫ ∧
      supported S p e ∧ IsMaxOn (fun q => ‖displacement r q‖) (starts S R) p ∧
      (∃ a b : ℝ, a < b ∧ TwoScreens S p e r a b) ∧
      ∀ a b : ℝ, a < b → ∀ U W : Screen S p e r a b,
        ‖displacement r p‖ * (∫ t in a..b, U.tidal t + W.tidal t) ≤ -2 * (r-1)^2 := by
  sorry

end Arrival
