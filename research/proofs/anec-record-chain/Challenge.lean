import Mathlib

/-- Record induction kernel (growth.md sec. 11.1). Nodes j = first hitting times of Q^j m, Q = 11/10;
`L j` = chart gap between nodes j and j+1; for each window k (nodes k .. k+33) `P k j` = right derivative of the
window's convex function at node j and `d k * Q^(4j)` = its ideal increment on gap j. Hypotheses:
chord at k, tangent on k+1..k+32, superconvex slope growth on k+1..k+31, with fuzz theta <= 3/200 and
superconvexity constant e >= 9/40. Conclusion: sum_j L j / Q^(2j) < inf. -/
theorem record_chain (L : ℕ → ℝ) (P : ℕ → ℕ → ℝ) (d : ℕ → ℝ) (θ e : ℝ)
    (hθ0 : 0 ≤ θ) (hθ : θ ≤ 3 / 200) (he : 9 / 40 ≤ e)
    (hL : ∀ j, 0 < L j) (hd : ∀ k, 0 < d k)
    (hCh : ∀ k, (1 - θ) * (d k * (11 / 10 : ℝ) ^ (4 * k)) ≤ P k (k + 1) * L k)
    (hC : ∀ k j, k + 1 ≤ j → j ≤ k + 32 →
      P k j * L j ≤ (1 + θ) * (d k * (11 / 10 : ℝ) ^ (4 * j)))
    (hS : ∀ k j, k + 1 ≤ j → j ≤ k + 31 →
      P k j + e * (d k * (11 / 10 : ℝ) ^ (4 * j)) / L j ≤ P k (j + 1)) :
    Summable (fun j => L j / (11 / 10 : ℝ) ^ (2 * j)) := by sorry
