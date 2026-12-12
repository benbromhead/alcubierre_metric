import Mathlib

open MeasureTheory Filter Topology Real Set

/-- Angular helicity-2 moment of a function `A θ φ` given in polar coordinates `(θ, φ)` around a
direction (the pole `θ = 0`): `helicity2 A θ = ∫₀^{2π} A θ φ cos (2φ) dφ`. -/
noncomputable def helicity2 (A : ℝ → ℝ → ℝ) (θ : ℝ) : ℝ :=
  ∫ φ in (0:ℝ)..2 * π, A θ φ * Real.cos (2 * φ)

/-- Kernel of task #114 (second-order rung M5, last technical hypotheses).
(1) Polar cancellation (radiation with momenta along the line). If `A` is jointly continuous and
Lipschitz at the pole in the sense `|A θ φ - a0| ≤ K θ` for `θ ∈ [0, 1]` (the pole value `a0` does not
depend on `φ`: `A` is continuous in Cartesian coordinates there), then the helicity-2 moment is
`O(θ)`, and the principal-value integral `∫_{θ0}^1 helicity2 A θ / θ dθ` converges as `θ0 → 0⁺`, with
limit bounded by `2πK`.
(2) Lorenz-gauge improvement (one-variable core of the weak-null estimate). If `|F'(q)| ≤ C/(1+q²)`
and `F → 0` as `q → -∞`, then `|F| ≤ π C` everywhere.
(3) Charge sandwich. If a constant `P` equals `N c - D c` for every `c`, with `N c ≥ 0` and
`D c → 0` as `c → -∞`, then `P ≥ 0`; if moreover `N c → 0`, then `P = 0`. -/
theorem second_order_unconditional_kernel :
    (∀ (A : ℝ → ℝ → ℝ) (a0 K : ℝ), Continuous (Function.uncurry A) →
      (∀ θ ∈ Icc (0:ℝ) 1, ∀ φ, |A θ φ - a0| ≤ K * θ) →
      (∀ θ ∈ Icc (0:ℝ) 1, |helicity2 A θ| ≤ 2 * π * K * θ) ∧
      ∃ L : ℝ, |L| ≤ 2 * π * K ∧
        Tendsto (fun θ0 => ∫ θ in θ0..1, helicity2 A θ / θ) (𝓝[>] 0) (𝓝 L)) ∧
    (∀ (F F' : ℝ → ℝ) (C : ℝ), (∀ q, HasDerivAt F (F' q) q) →
      (∀ q, |F' q| ≤ C / (1 + q ^ 2)) → Tendsto F atBot (𝓝 0) →
      ∀ q, |F q| ≤ π * C) ∧
    (∀ (P : ℝ) (N D : ℝ → ℝ), (∀ c, P = N c - D c) → (∀ c, 0 ≤ N c) →
      Tendsto D atBot (𝓝 0) →
      0 ≤ P ∧ (Tendsto N atBot (𝓝 0) → P = 0)) := by
  sorry
