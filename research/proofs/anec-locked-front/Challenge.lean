import Mathlib

/-!
# Locked plane-fronted fronts (round 2, task #544, `anec-locked-front`)

Kernels of Theorem LF in `boost.md` §8 (members `g = ψ⁻² η`, `ψ = ψ(u, x⊥)`, exact scalaron locking
`e = F_μ(ψ)`). Physics enters only through the hand bridge recorded in `boost.md`; here everything is
real analysis or real algebra.
(1) Riccati blow-up: a positive `Ω` with `Ω' = V ≥ m Ω²` on a half-line `[x0, ∞)` cannot exist.
(2) One-dimensional Liouville: a positive function on `ℝ` with antitone derivative is constant.
(3)–(6) Critical-point algebra. At a transverse critical point of a locked slice, the transverse Hessian
eigenvalues `μ1, μ2` satisfy `μ1 + μ2 = -F/(2 a ψ)`, `ℓ = 3 (κ - 1/6) F / a`, and NEC forces
`μ_i (ℓ + ψ μ_i) ≥ 0` (b > 0) or `≤ 0` (b < 0). At a maximum (`F > 0`, `μ_i ≤ 0`) or a minimum
(`F < 0`, `μ_i ≥ 0`) this is impossible for `κ > 1/3` (b > 0), for `κ < 1/4` (b < 0, d = 2), and for
`κ < 1/3` (b < 0, d = 1, `μ2 = 0`).
-/

namespace LockedFront

/-- **Kernels of Theorem LF.** -/
theorem locked_front_kernel :
    -- (1) Riccati blow-up on a half-line
    (∀ (Ω V : ℝ → ℝ) (m x0 : ℝ), 0 < m → (∀ x, HasDerivAt Ω (V x) x) → (∀ x, 0 < Ω x) →
        (∀ x, x0 ≤ x → m * Ω x ^ 2 ≤ V x) → False) ∧
    -- (2) positive function on ℝ with antitone derivative is constant
    (∀ (Ω V : ℝ → ℝ), (∀ x, HasDerivAt Ω (V x) x) → Antitone V → (∀ x, 0 < Ω x) →
        ∀ x y, Ω x = Ω y) ∧
    -- (3) b > 0: no maximum with ψ > 1 and no minimum with ψ < 1 when κ > 1/3
    (∀ a ψ F κ μ1 μ2 : ℝ, 0 < a → 0 < ψ → F ≠ 0 → 1 / 3 < κ →
        ((0 < F ∧ μ1 ≤ 0 ∧ μ2 ≤ 0) ∨ (F < 0 ∧ 0 ≤ μ1 ∧ 0 ≤ μ2)) →
        μ1 + μ2 = -F / (2 * a * ψ) →
        0 ≤ μ1 * (3 * (κ - 1 / 6) * F / a + ψ * μ1) →
        0 ≤ μ2 * (3 * (κ - 1 / 6) * F / a + ψ * μ2) → False) ∧
    -- (4) b < 0, d = 2: same when κ < 1/4
    (∀ a ψ F κ μ1 μ2 : ℝ, 0 < a → 0 < ψ → F ≠ 0 → κ < 1 / 4 →
        ((0 < F ∧ μ1 ≤ 0 ∧ μ2 ≤ 0) ∨ (F < 0 ∧ 0 ≤ μ1 ∧ 0 ≤ μ2)) →
        μ1 + μ2 = -F / (2 * a * ψ) →
        μ1 * (3 * (κ - 1 / 6) * F / a + ψ * μ1) ≤ 0 →
        μ2 * (3 * (κ - 1 / 6) * F / a + ψ * μ2) ≤ 0 → False) ∧
    -- (5) b < 0, d = 1 (one transverse eigenvalue): same when κ < 1/3
    (∀ a ψ F κ μ1 : ℝ, 0 < a → 0 < ψ → F ≠ 0 → κ < 1 / 3 →
        ((0 < F ∧ μ1 ≤ 0) ∨ (F < 0 ∧ 0 ≤ μ1)) →
        μ1 = -F / (2 * a * ψ) →
        μ1 * (3 * (κ - 1 / 6) * F / a + ψ * μ1) ≤ 0 → False) := by
  sorry

end LockedFront
