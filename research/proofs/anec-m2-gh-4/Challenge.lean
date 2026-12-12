import Mathlib

open Real MeasureTheory

noncomputable section
namespace XiComplete

/-! ### Null geodesic completeness of `g = (R - ρ)⁻² η` on `D_ρ = {X > 0, X² - T² > ρ²}`
Cartesian Minkowski coordinates `x = (T, X, Y, Z)`, `η = diag(-1, 1, 1, 1)`, Rindler radius
`R = √(X² - T²)`. The metric `g = Ω² η`, `Ω = 1/(R - ρ)`, is (up to a constant factor, which does
not change geodesics) the chart metric `c[-(1 + ρ e^ξ)² dt² + dξ² + e^{2ξ}(dy² + dz²)]` of task #117
(`T = (e^{-ξ} + ρ) sinh t`, `X = (e^{-ξ} + ρ) cosh t`, `Y = y`, `Z = z`). -/

abbrev Pt := Fin 4 → ℝ

/-- Minkowski product `η(v, w) = -v⁰w⁰ + v¹w¹ + v²w² + v³w³`. -/
def eta (v w : Pt) : ℝ := -(v 0 * w 0) + v 1 * w 1 + v 2 * w 2 + v 3 * w 3

/-- Rindler radius `R = √(X² - T²)`. -/
def Rr (p : Pt) : ℝ := Real.sqrt (p 1 ^ 2 - p 0 ^ 2)

/-- The region `D_ρ = {X > 0, X² - T² > ρ²}`. -/
def Dom (ρ : ℝ) : Set Pt := {p | 0 < p 1 ∧ ρ ^ 2 < p 1 ^ 2 - p 0 ^ 2}

/-- `φ_a = ∂_a ln Ω` for `Ω = 1/(R - ρ)`: `φ_T = T/(R(R - ρ))`, `φ_X = -X/(R(R - ρ))`, `φ_Y = φ_Z = 0`. -/
def dphi (ρ : ℝ) (p : Pt) : Pt :=
  ![p 0 / (Rr p * (Rr p - ρ)), -(p 1 / (Rr p * (Rr p - ρ))), 0, 0]

/-- `η^{ab} φ_b`. -/
def raise (φ : Pt) : Pt := ![-(φ 0), φ 1, φ 2, φ 3]

/-- `x` (with velocity `V`) is a geodesic of `Ω² η` inside `D_ρ`, defined for every real value of the
affine parameter: `ẍ^a = -Γ^a_{bc} ẋ^b ẋ^c` with the conformally flat Christoffel symbols
`Γ^a_{bc} = δ^a_b φ_c + δ^a_c φ_b - η_{bc} η^{ad} φ_d`, i.e.
`ẍ^a = -2 (φ_b ẋ^b) ẋ^a + η(ẋ, ẋ) η^{ad} φ_d`. -/
def IsCompleteGeod (ρ : ℝ) (x V : ℝ → Pt) : Prop :=
  ∀ l : ℝ, x l ∈ Dom ρ ∧ ∀ a : Fin 4,
    HasDerivAt (fun s => x s a) (V l a) l ∧
    HasDerivAt (fun s => V s a)
      (-2 * (∑ b, dphi ρ (x l) b * V l b) * V l a + eta (V l) (V l) * raise (dphi ρ (x l)) a) l

/-- The witness profile along the null line `T = s, X = X₀, Y = s, Z = 0`: `u(s) = √(X₀² - s²) - ρ`
(`= R - ρ`), on `|s| < √(X₀² - ρ²)`. -/
def uW (ρ X₀ : ℝ) (s : ℝ) : ℝ := Real.sqrt (X₀ ^ 2 - s ^ 2) - ρ

/-- **Kernel of task #117 (M2 at α = 0, β < 0 under A_complete).**
(1) Null geodesic completeness: for `ρ > 0`, through every point of `D_ρ` and every non-zero
`η`-null vector there is a geodesic of `(R - ρ)⁻² η` defined for all affine parameters and staying in
`D_ρ`.
(2) Sign kernel of the classical part (formulas from computer algebra on the chart metric, `q = ρ e^ξ ≥ 0`,
`α = 0`): for `β < 0` and `0 < c ≤ -β` the energy density `-3(β + c)(1 + q)³ / (c²(1 + q)³)` and the
null combinations `-2(2β + c)(1 + q)² / (c²(1 + q)³)` are non-negative.
(3) ANEC density of the witness: for `0 < ρ < X₀`, `s ↦ u u''` is integrable on `|s| < √(X₀² - ρ²)`
with negative integral (the ANEC integral is `(2/c) ∫ u u'' ds`). -/
theorem xi_complete_kernel :
    (∀ ρ : ℝ, 0 < ρ → ∀ p ∈ Dom ρ, ∀ w : Pt, w ≠ 0 → eta w w = 0 →
      ∃ x V : ℝ → Pt, x 0 = p ∧ V 0 = w ∧ IsCompleteGeod ρ x V) ∧
    (∀ β c q : ℝ, β < 0 → 0 < c → c ≤ -β → 0 ≤ q →
      0 ≤ -(3 * (β + c) * (1 + q) ^ 3) / (c ^ 2 * (1 + q) ^ 3) ∧
      0 ≤ -(2 * (2 * β + c) * (1 + q) ^ 2) / (c ^ 2 * (1 + q) ^ 3)) ∧
    (∀ ρ X₀ : ℝ, 0 < ρ → ρ < X₀ →
      IntegrableOn (fun s => uW ρ X₀ s * deriv (deriv (uW ρ X₀)) s)
        (Set.Ioo (-Real.sqrt (X₀ ^ 2 - ρ ^ 2)) (Real.sqrt (X₀ ^ 2 - ρ ^ 2))) ∧
      ∫ s in Set.Ioo (-Real.sqrt (X₀ ^ 2 - ρ ^ 2)) (Real.sqrt (X₀ ^ 2 - ρ ^ 2)),
        uW ρ X₀ s * deriv (deriv (uW ρ X₀)) s < 0) := by
  sorry

end XiComplete
