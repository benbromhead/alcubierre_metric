import Mathlib

open Real MeasureTheory Polynomial

noncomputable section
namespace MasterConjecture

/-- The line functional of the conformally flat anomaly model (as in `anec-reduced-order-fourth`).
For `g = ψ⁻² η` (`η = -2 du dv + dx²`) and `k = ∂_v`, the classical part of a solution of
`G = S_cl + ε T^Q[α, β; g]` obeys, at every point, `ψ · S_cl(k, k) = lineS α β ε ψ ψ_v ψ_vv R_v R_vv c w`
with `R` the curvature scalar, `c = (α/3) R + β b`, `b = 2 ψ Δ_⊥ψ - 2 |∇_⊥ψ|² + 4 ψ_u ψ_v`,
`w = |∇_⊥ ψ_v|²`. -/
def lineS (α β ε psi psi' psi'' R' R'' c w : ℝ) : ℝ :=
  2 * psi'' * (1 - ε * c) + ε * (α / 3) * (psi * R'' + 2 * psi' * R') + 4 * ε * β * psi * w

/-- The truncated series `Σ_{i ≤ N} a_i ε^i`, as a polynomial in `ε`. -/
def trunc (N : ℕ) (a : ℕ → ℝ) : ℝ[X] := ∑ i ∈ Finset.range (N + 1), C (a i) * X ^ i

/-- **Rung M3, all orders, uniform (tube) reading: the kernels.**
(1) A bounded function on the whole line with non-negative second derivative is constant.
(2) Order-`j` coefficient of the line functional: if the coefficients of order `< j` of
`ψ_v, ψ_vv, R_v, R_vv, w` vanish, the line functional of the truncated series is a polynomial in `ε`
divisible by `ε^j` whose `ε^j`-coefficient is `2 ψ_j''`.
(3) Lowest-order sign: a function bounded below by `-C ε^(j+1)` and within `C ε^(j+1)` of a
polynomial divisible by `ε^j` forces the `ε^j`-coefficient to be `≥ 0`.
(4) Theorem T (all orders, every `α, β`): on a tube `ℝ_v × B` (one line `v ↦ (v, b)` per `b ∈ B`),
let the exact quantity `S_ε(b, v) = ψ S_cl(k, k)` be non-negative up to `K ε^(N+1)` and equal, up to
`K ε^(N+1)`, to the line functional of the truncated Taylor series of `ψ, ψ_v, ψ_vv, R_v, R_vv, c, w`
(coefficients `ψ j, ψ1 j, ψ2 j, r1 j, r2 j, c j, w j`). Assume every coefficient `ψ j` (`j ≤ N`) is
bounded on every line, and the jet closure: if `ψ_v`'s coefficients of order `< j` vanish on the whole
tube, so do those of `R_v, R_vv, w`. Then `ψ_v` and `ψ_vv` vanish to order `N` on the whole tube.
(5) ANEC to order `N`: if `ψ_v` vanishes to order `N` and the remainder is bounded by
`C ε^(N+1) h(v)` with `h²` integrable, then the ANEC integral `-2 ∫ ψ_v² dv` is
`O(ε^(2N+2))`.
(6) Analytic families: if `ψ_v` is the sum of its Taylor series in `ε` and every coefficient
vanishes, the ANEC integral `-2 ∫ ψ_v² dv` is `0`. -/
theorem ro_all_orders_kernel :
    -- (1) bounded and convex on the whole line
    (∀ (f f' f'' : ℝ → ℝ) (K : ℝ), (∀ v, HasDerivAt f (f' v) v) →
      (∀ v, HasDerivAt f' (f'' v) v) → (∀ v, 0 ≤ f'' v) → (∀ v, |f v| ≤ K) →
      (∀ v, f' v = 0) ∧ (∀ v, f'' v = 0)) ∧
    -- (2) order-j coefficient of the line functional
    (∀ (α β : ℝ) (N j : ℕ) (a a1 a2 r1 r2 c w : ℕ → ℝ), j ≤ N →
      (∀ i, i < j → a1 i = 0 ∧ a2 i = 0 ∧ r1 i = 0 ∧ r2 i = 0 ∧ w i = 0) →
      ∃ L : ℝ[X], (∀ ε : ℝ, L.eval ε = lineS α β ε ((trunc N a).eval ε) ((trunc N a1).eval ε)
          ((trunc N a2).eval ε) ((trunc N r1).eval ε) ((trunc N r2).eval ε)
          ((trunc N c).eval ε) ((trunc N w).eval ε)) ∧
        X ^ j ∣ L ∧ L.coeff j = 2 * a2 j) ∧
    -- (3) lowest-order sign
    (∀ (f : ℝ → ℝ) (L : ℝ[X]) (j : ℕ) (K ε₀ : ℝ), 0 < ε₀ →
      (∀ ε, 0 < ε → ε < ε₀ → |f ε - L.eval ε| ≤ K * ε ^ (j + 1)) →
      (∀ ε, 0 < ε → ε < ε₀ → -(K * ε ^ (j + 1)) ≤ f ε) →
      X ^ j ∣ L → 0 ≤ L.coeff j) ∧
    -- (4) Theorem T: all orders on a tube
    (∀ (B : Type) (α β ε₀ : ℝ) (N : ℕ) (S : ℝ → B → ℝ → ℝ)
      (ψ ψ1 ψ2 r1 r2 c w : ℕ → B → ℝ → ℝ) (K : B → ℝ → ℝ), 0 < ε₀ →
      (∀ j b v, HasDerivAt (ψ j b) (ψ1 j b v) v ∧ HasDerivAt (ψ1 j b) (ψ2 j b v) v) →
      (∀ j b, j ≤ N → ∃ M : ℝ, ∀ v, |ψ j b v| ≤ M) →
      (∀ j, j ≤ N → (∀ i, i < j → ∀ b v, ψ1 i b v = 0) →
        ∀ i, i < j → ∀ b v, r1 i b v = 0 ∧ r2 i b v = 0 ∧ w i b v = 0) →
      (∀ ε b v, 0 < ε → ε < ε₀ →
        |S ε b v - lineS α β ε (∑ i ∈ Finset.range (N + 1), ψ i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), ψ1 i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), ψ2 i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), r1 i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), r2 i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), c i b v * ε ^ i)
          (∑ i ∈ Finset.range (N + 1), w i b v * ε ^ i)| ≤ K b v * ε ^ (N + 1)) →
      (∀ ε b v, 0 < ε → ε < ε₀ → -(K b v * ε ^ (N + 1)) ≤ S ε b v) →
      ∀ j b v, j ≤ N → ψ1 j b v = 0 ∧ ψ2 j b v = 0) ∧
    -- (5) the ANEC integral is O(ε^(2N+2))
    (∀ (N : ℕ) (dψ : ℝ → ℝ → ℝ) (ψ1 : ℕ → ℝ → ℝ) (h : ℝ → ℝ) (K ε : ℝ),
      (∀ j, j ≤ N → ∀ v, ψ1 j v = 0) →
      (∀ v, |dψ ε v - ∑ j ∈ Finset.range (N + 1), ψ1 j v * ε ^ j| ≤ K * |ε| ^ (N + 1) * h v) →
      Integrable (fun v => h v ^ 2) →
      |-2 * ∫ v, dψ ε v ^ 2| ≤ 2 * K ^ 2 * |ε| ^ (2 * N + 2) * ∫ v, h v ^ 2) ∧
    -- (6) analytic families: the ANEC integral vanishes
    (∀ (dψ : ℝ → ℝ → ℝ) (ψ1 : ℕ → ℝ → ℝ) (ε : ℝ),
      (∀ v, HasSum (fun j => ψ1 j v * ε ^ j) (dψ ε v)) → (∀ j v, ψ1 j v = 0) →
      -2 * ∫ v, dψ ε v ^ 2 = 0) := by
  sorry

end MasterConjecture
