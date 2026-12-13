import Mathlib

/-!
# anec-corner-sheets (task #519, corner {α = 0, β < 0}, NEC law): sheet algebra of Theorems A′ and B

corner3.md §3 (A′ case analysis) and §3.1 (B2–B4). Units: AdS_L factors u_A = a + p·X − (m/2) η(X,X) with
|du_A|² + 2 m u_A = 1/L². A centred factor on a hyperboloid η(X − X₀, X − X₀) = σR² (σ = +1 one-sheeted,
σ = −1 two-sheeted) has |du_A|² = σ m² R² there. Spatial vectors are `Fin 3 → ℝ`, `dot3` the Euclidean product.
-/

namespace Corner3H

/-- Euclidean dot product on ℝ³. -/
def dot3 (a b : Fin 3 → ℝ) : ℝ := ∑ i, a i * b i

/-- Statement (seven clauses):
(1) one-sheeted hyperboloid: the totally-geodesic relation u₁ = −mR² and the AdS normalisation
    m²R² + 2mu₁ = 1/L² are incompatible;
(2) timelike hyperplane: a normal gradient p with ⟨p,n⟩ = 0 cannot have p² = 1/L²;
(3) two-sheeted sheet: −m²R² + 2mu₁ = 1/L², u₁ = mR², u₁ > 0 force m = 1/(LR) and u₁ = R/L;
(4) radial null derivative on a sheet: with P − X₀ = R(cosh χ, sinh χ ω), |ω| = 1, k = (1, ω),
    −η(P − X₀, k)/(LR) = e^{−χ}/L, and along P + s k: −η = R² + 2 s R e^{−χ};
(5) a spacelike D = (D⁰, D⃗) admits unit ω with −D⁰ + ω·D⃗ > 0 and unit ω with −D⁰ + ω·D⃗ < 0;
(6) τ₁(1, ω₁) − τ₂(1, ω₂) with unit ω's has η-norm 2τ₁τ₂(1 − ω₁·ω₂) (spacelike when τᵢ > 0, ω₁ ≠ ω₂);
(7) null box: for Λ, ε > 0 and ρ = √(Λε), e^{θ} = √(Λ/ε): ρ e^{θ} ≤ √2 Λ and ρ e^{−θ} ≤ √2 ε. -/
theorem corner_sheets :
    (∀ L m R u₁ : ℝ, 0 < L → u₁ = -m * R ^ 2 → m ^ 2 * R ^ 2 + 2 * m * u₁ = 1 / L ^ 2 → False) ∧
    (∀ L p : ℝ, 0 < L → p = 0 → p ^ 2 = 1 / L ^ 2 → False) ∧
    (∀ L m R u₁ : ℝ, 0 < L → 0 < R → 0 < u₁ → u₁ = m * R ^ 2 →
      -(m ^ 2 * R ^ 2) + 2 * m * u₁ = 1 / L ^ 2 → m = 1 / (L * R) ∧ u₁ = R / L) ∧
    (∀ (L R χ s : ℝ) (ω : Fin 3 → ℝ), 0 < L → 0 < R → dot3 ω ω = 1 →
      (-(-(R * Real.cosh χ) * 1 + R * Real.sinh χ * dot3 ω ω)) / (L * R) = Real.exp (-χ) / L ∧
      -(-(R * Real.cosh χ + s) ^ 2 + (R * Real.sinh χ + s) ^ 2 * dot3 ω ω)
        = R ^ 2 + 2 * s * R * Real.exp (-χ)) ∧
    (∀ (D0 : ℝ) (D : Fin 3 → ℝ), D0 ^ 2 < dot3 D D →
      (∃ ω : Fin 3 → ℝ, dot3 ω ω = 1 ∧ 0 < -D0 + dot3 ω D) ∧
      (∃ ω : Fin 3 → ℝ, dot3 ω ω = 1 ∧ -D0 + dot3 ω D < 0)) ∧
    (∀ (τ₁ τ₂ : ℝ) (ω₁ ω₂ : Fin 3 → ℝ), dot3 ω₁ ω₁ = 1 → dot3 ω₂ ω₂ = 1 →
      -(τ₁ - τ₂) ^ 2 + dot3 (fun i => τ₁ * ω₁ i - τ₂ * ω₂ i) (fun i => τ₁ * ω₁ i - τ₂ * ω₂ i)
        = 2 * τ₁ * τ₂ * (1 - dot3 ω₁ ω₂)) ∧
    (∀ Λ ε : ℝ, 0 < Λ → 0 < ε →
      Real.sqrt (Λ * ε) * Real.sqrt (Λ / ε) ≤ Real.sqrt 2 * Λ ∧
      Real.sqrt (Λ * ε) / Real.sqrt (Λ / ε) ≤ Real.sqrt 2 * ε) := by
  sorry

end Corner3H
