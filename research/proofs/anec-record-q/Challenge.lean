import Mathlib

/-- Parametrised record kernel (growth.md sec. 11.1 with general `Q`, `θ`, `e` and window length `M + 1`).
Nodes `j` = first hitting times of `Q^j m`; `L j` = chart gap between nodes `j` and `j+1`; for each window `k`
(nodes `k .. k+M+2`) `P k j` = right derivative of the window's convex function at node `j` and
`d k * Q^(4j)` = its ideal increment on gap `j`. Hypotheses: chord at `k`, tangent on `k+1..k+M+1`,
superconvex slope growth on `k+1..k+M`, and the window number condition `hnum`.
Conclusion: `∑_j L j / Q^(2j) < ∞`. (`record_chain` of anec-record-chain is the case `Q = 11/10`, `M = 31`.) -/
theorem record_chain_Q (L : ℕ → ℝ) (P : ℕ → ℕ → ℝ) (d : ℕ → ℝ) (Q θ e : ℝ) (M : ℕ)
    (hQ : 0 < Q) (hθ0 : 0 ≤ θ) (hθ1 : θ < 1) (he : 0 ≤ e)
    (hnum : (1 + θ) * Q ^ (2 * (M + 1)) < (1 - θ) * (1 + e / (1 + θ)) ^ M)
    (hL : ∀ j, 0 < L j) (hd : ∀ k, 0 < d k)
    (hCh : ∀ k, (1 - θ) * (d k * Q ^ (4 * k)) ≤ P k (k + 1) * L k)
    (hC : ∀ k j, k + 1 ≤ j → j ≤ k + (M + 1) →
      P k j * L j ≤ (1 + θ) * (d k * Q ^ (4 * j)))
    (hS : ∀ k j, k + 1 ≤ j → j ≤ k + M →
      P k j + e * (d k * Q ^ (4 * j)) / L j ≤ P k (j + 1)) :
    Summable (fun j => L j / Q ^ (2 * j)) := by
  sorry

/-- Every superconvexity constant `κ > 4` closes the record chain. With `B ≥ ((√f)')²/2` and `h'' ≥ κ B`, the
superconvexity input on a record gap is `e = (κ/2)(Q²-1)²/(Q⁴-1) = (κ/2)(Q²-1)/(Q²+1)` up to resolution losses,
here a factor `1 - θ₀`. For every `κ > 4` there are `1 < Q ≤ 11/10`, `0 < θ₀ ≤ 3/200` and a window length `M + 1`
such that the record-chain hypotheses with fuzz `θ ≤ θ₀` and such an `e` give `∑ L j / Q^(2j) < ∞`. -/
theorem record_chain_kappa (κ : ℝ) (hκ : 4 < κ) :
    ∃ Q θ₀ : ℝ, ∃ M : ℕ, 1 < Q ∧ Q ≤ 11 / 10 ∧ 0 < θ₀ ∧ θ₀ ≤ 3 / 200 ∧
      ∀ (L : ℕ → ℝ) (P : ℕ → ℕ → ℝ) (d : ℕ → ℝ) (θ e : ℝ), 0 ≤ θ → θ ≤ θ₀ →
        (1 - θ₀) * (κ / 2) * ((Q ^ 2 - 1) / (Q ^ 2 + 1)) ≤ e →
        (∀ j, 0 < L j) → (∀ k, 0 < d k) →
        (∀ k, (1 - θ) * (d k * Q ^ (4 * k)) ≤ P k (k + 1) * L k) →
        (∀ k j, k + 1 ≤ j → j ≤ k + (M + 1) →
          P k j * L j ≤ (1 + θ) * (d k * Q ^ (4 * j))) →
        (∀ k j, k + 1 ≤ j → j ≤ k + M →
          P k j + e * (d k * Q ^ (4 * j)) / L j ≤ P k (j + 1)) →
        Summable (fun j => L j / Q ^ (2 * j)) := by
  sorry

/-- Sharpness of the window condition: at `κ = 2(Q² + 1)` (no losses, `θ = 0`), for every `Q > 1` and every
window length, geometric data satisfy all record-chain hypotheses and `∑ L j / Q^(2j) = ∞`.
Since `2(Q² + 1) → 4` as `Q → 1`, the kernel closes exactly for `κ > 4`. -/
theorem record_chain_sharp (Q : ℝ) (hQ : 1 < Q) (M : ℕ) :
    ∃ (L : ℕ → ℝ) (P : ℕ → ℕ → ℝ) (d : ℕ → ℝ), (∀ j, 0 < L j) ∧ (∀ k, 0 < d k) ∧
      (∀ k, (1 - 0) * (d k * Q ^ (4 * k)) ≤ P k (k + 1) * L k) ∧
      (∀ k j, k + 1 ≤ j → j ≤ k + (M + 1) →
        P k j * L j ≤ (1 + 0) * (d k * Q ^ (4 * j))) ∧
      (∀ k j, k + 1 ≤ j → j ≤ k + M →
        P k j + (2 * (Q ^ 2 + 1) / 2) * ((Q ^ 2 - 1) / (Q ^ 2 + 1)) * (d k * Q ^ (4 * j)) / L j
          ≤ P k (j + 1)) ∧
      ¬ Summable (fun j => L j / Q ^ (2 * j)) := by
  sorry
