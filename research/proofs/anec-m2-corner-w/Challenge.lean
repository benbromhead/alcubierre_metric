import Mathlib

open Real Set

noncomputable section
namespace CornerW

/-! ### Corner cell `alpha = 0`, `beta = -b < 0` of rung M2: real-analysis kernels.

Notation of m2gh.md sec. 19: `Q = P + g/(4b)` (Schouten tensor shifted), `q1 q2 q3` the eigenvalues of
`Q` restricted to the orthogonal complement of a unit timelike vector `t`, energy density of the classical
part `rho_t = -3/(4b) + 4b * e2`, `e2 = q1 q2 + q1 q3 + q2 q3`, and `q1 + q2 + q3 = G(t,t)/2 + 3/(4b)`
with `G` the Einstein tensor. -/

/-- **Kernels for the corner cell.** -/
theorem corner_w :
    -- (1) type dichotomy: `e2 ≥ 3/(16 b^2)` forces `|q1+q2+q3| ≥ 3/(4b)`
    (∀ b q1 q2 q3 : ℝ, 0 < b → 3 / (16 * b ^ 2) ≤ q1 * q2 + q1 * q3 + q2 * q3 →
        (3 / (4 * b) ≤ q1 + q2 + q3 ∨ q1 + q2 + q3 ≤ -(3 / (4 * b)))) ∧
    -- (2) Einstein-tensor form: `G(t,t) ≥ 0` or `G(t,t) ≤ -3/b`
    (∀ b G q1 q2 q3 : ℝ, 0 < b → 3 / (16 * b ^ 2) ≤ q1 * q2 + q1 * q3 + q2 * q3 →
        q1 + q2 + q3 = G / 2 + 3 / (4 * b) → (0 ≤ G ∨ G ≤ -(3 / b))) ∧
    -- (3) boost limit: a bound in all boosted frames gives the sign of the null component
    (∀ a c d : ℝ, (∀ θ : ℝ, 0 ≤ a * exp (2 * θ) + c * exp (-(2 * θ)) + d) → 0 ≤ a) ∧
    (∀ a c d : ℝ, (∀ θ : ℝ, a * exp (2 * θ) + c * exp (-(2 * θ)) + d ≤ 0) → a ≤ 0) ∧
    -- (4) a positive concave function on the whole line is constant
    (∀ u : ℝ → ℝ, ConcaveOn ℝ Set.univ u → (∀ s, 0 < u s) → ∀ s t, u s = u t) ∧
    -- (5) one-dimensional lemma (plane symmetry / weak transverse curvature)
    (∀ (φ h e : ℝ → ℝ) (M D δ : ℝ), 0 < δ → 0 < D →
        (∀ p, DifferentiableAt ℝ φ p) → (∀ p, DifferentiableAt ℝ (deriv φ) p) →
        (∀ p, |φ p| ≤ M) → (∀ p, |h p| ≤ D) → (∀ p, δ ≤ e p) →
        (∀ p, 0 ≤ deriv (deriv φ) p * (e p + deriv φ p * h p)) →
        ∀ p, deriv φ p = 0) ∧
    -- (6) Yamabe substitution `u = z^2`, `z = 1/zeta` (jets: `L` = Laplacian, `G` = |grad|^2 of `zeta`)
    (∀ z L G : ℝ, z ^ 2 * (-2 * z ^ 3 * L + 6 * z ^ 4 * G) - 3 / 2 * (4 * z ^ 6 * G) = -2 * z ^ 5 * L) ∧
    -- (7) Keller-Osserman barrier in dimension 3: `f = (R^2 - r^2)^(-1/2)` has `f'' + (2/r) f' = 3 R^2 f^5`
    (∀ R r f : ℝ, f ^ 2 * (R ^ 2 - r ^ 2) = 1 →
        (f ^ 3 + 3 * r ^ 2 * f ^ 5) + 2 * f ^ 3 = 3 * R ^ 2 * f ^ 5) := by
  sorry

end CornerW
