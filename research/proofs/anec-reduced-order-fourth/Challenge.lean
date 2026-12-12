import Mathlib

open Real MeasureTheory

noncomputable section
namespace MasterConjecture

/-- The line functional of the conformally flat anomaly model. For `g = ψ⁻² η` on the flat chart
(`η = -2 du dv + dx²`) and the null direction `k = ∂_v`, the classical part of the stress tensor of
a solution of `G = S_cl + ε T^Q[α, β; g]` obeys, at every point,
`ψ · S_cl(k, k) = 2 ψ_vv (1 - ε c) + ε (α/3) (ψ R_vv + 2 ψ_v R_v) + 4 ε β ψ w`,
with `R` the curvature scalar, `c = (α/3) R + β b`, `b = 2 ψ Δ_⊥ψ - 2 |∇_⊥ψ|² + 4 ψ_u ψ_v` and
`w = |∇_⊥ ψ_v|²`. The arguments are the values of `ψ, ψ_v, ψ_vv, R_v, R_vv, c, w` at the point. -/
def lineS (α β ε psi psi' psi'' R' R'' c w : ℝ) : ℝ :=
  2 * psi'' * (1 - ε * c) + ε * (α / 3) * (psi * R'' + 2 * psi' * R') + 4 * ε * β * psi * w

/-- **Rung M3 at fourth order, conformally flat anomaly model: the one-dimensional kernels.**
(1) Transverse scaling kernel (first-order rigidity). Let `f0 + ε f1` be bounded below by `-C ε²`
for small `ε > 0` on `|z| < r` (the null energy condition of the classical source to first order,
along a transverse line `z` through a point of the null line), let `f0 ≤ C |z|⁵` (the background
term is flat to fourth order) and `f1 ≤ ℓ z + b z² + C |z|³`. Then `ℓ = 0` and `b ≥ 0`.
(2) A bounded function on the whole line with non-negative second derivative has vanishing first
and second derivative.
(3) Fourth-order coefficient of the line functional. For a family `ψ = 1 + ε² Y₂ + ε³ Y₃ + ε⁴ Y₄`,
`R = R₀ + ε R₁ + ε² R₂ + ε³ R₃` (`R₀` constant), `c = c₀ + ε c₁ + ε² c₂` with
`c₁ = (α/3) R₁ + β b₁`, `w = ε⁴ w₄`, and with the second- and third-order saturation relations
`Y₂ = -(α/6) R₁ + k₂`, `Y₃'' = -(α/6) (R₂'' + c₀ R₁'')`, the line functional is, as a polynomial
in `ε`, `ε⁴ (Φ'' - (α²/6) R₁'² + (α β/3) b₁ R₁'') + ε⁵ (…)`, where
`Φ = 2 Y₄ - 2 c₀ Y₃ + (α/3) R₃ + (α k₂/3) R₁ + (α²/36) R₁²` (stated for the values of the functions
and their derivatives at one point; primes are `d/dv`).
(4) Fourth-order balance. If `Ψ` is bounded and `Ψ'' = S + (α²/6) ρ² + (α β/3) b' ρ` with `S ≥ 0`
(`S` the fourth-order classical source on the line, `ρ = R₁'`, `b' = b₁'`) and
`α β b' ρ ≥ 0` pointwise (e.g. `β = 0` or `b' = 0`), then `S = 0` and `α ρ = 0` on the line.
In general, if `Ψ' → 0` at both ends, `∫ (S + (α²/6) ρ² + (α β/3) b' ρ) = 0`.
(5) Explicit data violating saturation, for every `α > 0` and every `β`: with `m = arctan`
(first-order transverse Hessian `ψ₁,AB = m δ_AB`), background `ψ₀,uu = q` with
`q'' = qh + (3α + β)/(6α²) arctan` and `ψ₀ ∋ (gh v²/16) |x|⁴`: `q'' > 0`, the transverse
coefficient `W = 2 m'' + 8 α gh > 0`, `ρ = R₁' = 12 m' - 24 α q''' = -(4β/α) m'`, the fourth-order
source `J = -(α²/6) ρ² - (α β/3) (4 m') ρ = (8/3) β² m'² ≥ 0`, `Y₂ = -(α/6) R₁` is bounded with
`Y₂' = (2β/3) m'`, and the fourth-order ANEC coefficient is
`A₄ = -2 ∫ Y₂'² dv = -(4π/9) β²`. -/
theorem ro_fourth_order_kernel :
    -- (1) transverse scaling kernel
    (∀ (f0 f1 : ℝ → ℝ) (ℓ b C r ε₀ : ℝ), 0 < r → 0 < ε₀ → 0 ≤ C →
      (∀ ε z : ℝ, 0 < ε → ε < ε₀ → |z| < r → -(C * ε ^ 2) ≤ f0 z + ε * f1 z) →
      (∀ z : ℝ, |z| < r → f0 z ≤ C * |z| ^ 5) →
      (∀ z : ℝ, |z| < r → f1 z ≤ ℓ * z + b * z ^ 2 + C * |z| ^ 3) →
      ℓ = 0 ∧ 0 ≤ b) ∧
    -- (2) bounded and convex on the whole line
    (∀ (f f' f'' : ℝ → ℝ) (C : ℝ), (∀ v, HasDerivAt f (f' v) v) →
      (∀ v, HasDerivAt f' (f'' v) v) → (∀ v, 0 ≤ f'' v) → (∀ v, |f v| ≤ C) →
      (∀ v, f' v = 0) ∧ (∀ v, f'' v = 0)) ∧
    -- (3) fourth-order coefficient of the line functional
    (∀ (α β c0 c2 b1 k2 r1 r1' r1'' r2' r2'' r3' r3'' y3 y3' y4 y4' y4'' w4 : ℝ),
      ∃ q0 q1 q2 q3 q4 : ℝ, ∀ ε : ℝ,
        lineS α β ε
          (1 + ε ^ 2 * (-(α / 6) * r1 + k2) + ε ^ 3 * y3 + ε ^ 4 * y4)
          (ε ^ 2 * (-(α / 6) * r1') + ε ^ 3 * y3' + ε ^ 4 * y4')
          (ε ^ 2 * (-(α / 6) * r1'') + ε ^ 3 * (-(α / 6) * (r2'' + c0 * r1'')) + ε ^ 4 * y4'')
          (ε * r1' + ε ^ 2 * r2' + ε ^ 3 * r3')
          (ε * r1'' + ε ^ 2 * r2'' + ε ^ 3 * r3'')
          (c0 + ε * (α / 3 * r1 + β * b1) + ε ^ 2 * c2)
          (ε ^ 4 * w4)
        = ε ^ 4 * ((2 * y4'' - 2 * c0 * (-(α / 6) * (r2'' + c0 * r1'')) + α / 3 * r3''
              + α * k2 / 3 * r1'' + α ^ 2 / 36 * (2 * r1 * r1'' + 2 * r1' ^ 2))
            - α ^ 2 / 6 * r1' ^ 2 + α * β / 3 * b1 * r1'')
          + ε ^ 5 * (q0 + ε * q1 + ε ^ 2 * q2 + ε ^ 3 * q3 + ε ^ 4 * q4)) ∧
    -- (4) fourth-order balance
    (∀ (Ψ Ψ' Ψ'' S ρ b' : ℝ → ℝ) (α β C : ℝ), (∀ v, HasDerivAt Ψ (Ψ' v) v) →
      (∀ v, HasDerivAt Ψ' (Ψ'' v) v) → (∀ v, |Ψ v| ≤ C) → (∀ v, 0 ≤ S v) →
      (∀ v, Ψ'' v = S v + α ^ 2 / 6 * ρ v ^ 2 + α * β / 3 * (b' v * ρ v)) →
      (∀ v, 0 ≤ α * β * (b' v * ρ v)) →
      (∀ v, S v = 0) ∧ (∀ v, α * ρ v = 0)) ∧
    (∀ (Ψ' Ψ'' S ρ b' : ℝ → ℝ) (α β : ℝ), (∀ v, HasDerivAt Ψ' (Ψ'' v) v) →
      (∀ v, Ψ'' v = S v + α ^ 2 / 6 * ρ v ^ 2 + α * β / 3 * (b' v * ρ v)) →
      Integrable Ψ'' → Filter.Tendsto Ψ' Filter.atTop (nhds 0) →
      Filter.Tendsto Ψ' Filter.atBot (nhds 0) →
      ∫ v, (S v + α ^ 2 / 6 * ρ v ^ 2 + α * β / 3 * (b' v * ρ v)) = 0) ∧
    -- (5) explicit data with negative fourth-order ANEC coefficient
    (∀ (α β qh gh : ℝ), 0 < α → 1 < 4 * α * gh → |3 * α + β| * π < 12 * α ^ 2 * qh →
      (∀ v : ℝ, HasDerivAt (fun t : ℝ => 1 / (1 + t ^ 2)) (-(2 * v) / (1 + v ^ 2) ^ 2) v) ∧
      (∀ v : ℝ, 0 < qh + (3 * α + β) / (6 * α ^ 2) * Real.arctan v) ∧
      (∀ v : ℝ, HasDerivAt (fun t : ℝ => qh + (3 * α + β) / (6 * α ^ 2) * Real.arctan t)
        ((3 * α + β) / (6 * α ^ 2) * (1 / (1 + v ^ 2))) v) ∧
      (∀ v : ℝ, 0 < 2 * (-(2 * v) / (1 + v ^ 2) ^ 2) + 8 * α * gh) ∧
      (∀ v : ℝ, 12 * (1 / (1 + v ^ 2))
          - 24 * α * ((3 * α + β) / (6 * α ^ 2) * (1 / (1 + v ^ 2)))
        = -(4 * β / α) * (1 / (1 + v ^ 2))) ∧
      (∀ v : ℝ, -(α ^ 2 / 6) * (-(4 * β / α) * (1 / (1 + v ^ 2))) ^ 2
          - α * β / 3 * (4 * (1 / (1 + v ^ 2)) * (-(4 * β / α) * (1 / (1 + v ^ 2))))
        = 8 / 3 * β ^ 2 * (1 / (1 + v ^ 2)) ^ 2) ∧
      (∀ v : ℝ, -(α / 6) * (12 * Real.arctan v
          - 24 * α * (qh + (3 * α + β) / (6 * α ^ 2) * Real.arctan v))
        = 4 * α ^ 2 * qh + 2 * β / 3 * Real.arctan v) ∧
      (∀ v : ℝ, HasDerivAt (fun t : ℝ => 4 * α ^ 2 * qh + 2 * β / 3 * Real.arctan t)
        (2 * β / 3 * (1 / (1 + v ^ 2))) v) ∧
      (∀ v : ℝ, |4 * α ^ 2 * qh + 2 * β / 3 * Real.arctan v - 4 * α ^ 2 * qh| ≤ |β| * π / 3) ∧
      Integrable (fun v : ℝ => (2 * β / 3 * (1 / (1 + v ^ 2))) ^ 2) ∧
      -2 * ∫ v : ℝ, (2 * β / 3 * (1 / (1 + v ^ 2))) ^ 2 = -(4 * π / 9) * β ^ 2) := by
  sorry

end MasterConjecture
