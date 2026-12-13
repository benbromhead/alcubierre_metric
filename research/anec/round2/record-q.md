# record-q.md — task #950 (LEAN-RECORD-Q, Restart; auditor AuditQ)

## 1. Exact record-chain condition (from the anec-record-chain proof)
Inputs per window k (nodes k..k+M+2, normalised increment D_j = d Q^(4j)): (Ch) P_(k+1) L_k >= (1-θ) D_k; (C) P_j L_j <= (1+θ) D_j, j = k+1..k+M+1;
(S) P_(j+1) >= P_j + e D_j/L_j, j = k+1..k+M. (C)+(S) give P_(j+1) >= (1+e') P_j, e' = e/(1+θ); window step
  (1+e')^M (1-θ) L_(k+M+1) <= (1+θ) Q^(4(M+1)) L_k.
Chaining L_j/Q^(2j) needs the window contraction ρ < Q^(2(M+1)), i.e. EXACTLY
  **hnum: (1+θ) Q^(2(M+1)) < (1-θ) (1 + e/(1+θ))^M.**
(record_chain: Q = 11/10, M = 31, θ <= 3/200, e >= 9/40 is one instance: ratio 0.966.) As M -> ∞ with θ fixed, hnum is solvable iff 1 + e' > Q^2.
Superconvexity input: h'' >= κ B, B >= ((√f)')^2/2, C-S on one gap: e = (κ/2)(Q^2-1)^2/(Q^4-1) · (resolution loss) = (κ/2)(Q^2-1)/(Q^2+1) · (1 - o(1)) as η* -> 0.
So (θ, losses -> 0) the kernel closes iff **κ > 2(Q^2 + 1)**, and inf over Q > 1 is **κ > 4**, i.e. r = (6 - κ')/8 < 1/4 with κ' = 6 - 8r.
Sharp in the kernel: geometric data P_j = (1+e)^j, L_j = Q^(4j)/(1+e)^j, d = 1, θ = 0 satisfy (Ch), (C), (S) with equality and sum L_j/Q^(2j) = sum (Q^2/(1+e))^j
diverges iff e <= Q^2 - 1, i.e. κ <= 2(Q^2+1). Matches the intrinsic 1-D obstruction of uend.md 10.3 at κ' = 4 (v = σ^(2/(8-κ')) saturates h'' >= κ'B).

## 2. Draft statement (slug anec-record-q, NOT locked; for AuditQ)
/tmp/r2_950_chal.lean, sha256 279ff8d375da099c1fe2e3904a2b31264d01ee5bf636dd8bd2938e5b519b740d. Scratch: 0 errors, 3 sorry.
- record_chain_Q: general (Q, θ, e, M) with hnum -> Summable (L j / Q^(2j)). record_chain is the case Q = 11/10, M = 31.
- record_chain_kappa: ∀ κ > 4, ∃ 1 < Q <= 11/10, 0 < θ0 <= 3/200, M such that ∀ θ <= θ0, e >= (1-θ0)(κ/2)(Q^2-1)/(Q^2+1), hCh/hC/hS -> Summable.
- record_chain_sharp: ∀ Q > 1, M: at κ = 2(Q^2+1), θ = 0, all hypotheses hold for geometric data and the series diverges.

```lean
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
```

## 3. Audit, lock, proof
- AuditQ Q3 (audit-N.md): draft sha 279ff8d3... SOUND; witnesses κ = 4.5 -> (Q, θ0, M) = (1.095, 0.0056, 104), κ = 4.2 -> (1.025, 0.0060, 107),
  κ = 4.1 -> (1.00995, 0.0037, 189), κ = 4.05 -> (1.00995, 0.00062, 869) (/tmp/r2_946b/rq.py). Locked unchanged: project anec-record-q, challenge sha256
  279ff8d375da099c1fe2e3904a2b31264d01ee5bf636dd8bd2938e5b519b740d.
- Proof src/Main.lean sha256 7523acfc7b0c2f38c2f9c777864cb6e1bb13a0ebef784a102ee026f917f94a4c (= /tmp/r2_950_proof.lean, 283 lines). Submit 3/3 accepted,
  axioms propext, Classical.choice, Quot.sound. **Plain verify id 394 ACCEPTED exit 0.**
- Proof structure: record_window_Q (record_window with 31 -> M), shift_summable (a_(k+N) <= λ a_k, λ < 1, a >= 0 => partial sums <= (Σ_(i<N) a_i)/(1-λ) by strong
  induction => Summable; replaces record_sum's y^32 trick), record_chain_Q (λ = (1+θ)Q^(2(M+1))/((1-θ)(1+e')^M) < 1 is hnum).
  record_chain_kappa: δ = min(κ,5) - 4 ∈ (0,1], Q = √(1 + δ/50), θ0 = δ/100, β = 1 + δ²/1000; polynomial inequality (1+θ0)(x + (β-1)(1+x)) <= (1-θ0)((4+δ)/2) x/(2+x)
  (x = δ/50) gives 1 + e/(1+θ) >= Q² β for all θ <= θ0; M from β^M > (1+θ0)Q²/(1-θ0) (pow_unbounded_of_one_lt); then hnum. record_chain_sharp: P k j = L j = Q^(2j), d = 1.

## 4. Consequence for growth-free W*_- (hand; bridge points from AuditQ Q3)
With κ' = 6 - 8r (uend.md 10.2): for every 0 < r < 1/4, κ' > 4 and record_chain_kappa supplies (Q, θ0, M) with 1 < Q <= 11/10. The bridge must then choose c small so that
(a) θ = [(Q⁴+1)((1+η*)⁴ - 1) + drift + stop-loss]/(Q⁴ - 1) <= θ0 with η* = η Q^(M+2) (window radius v_(k+M+2), not ηQ^33), drift O(c) and the upper-secant stop fraction
    (gap-flux's 0.001) all << θ0 (Q⁴ - 1);
(b) e >= (1-θ0)(κ'/2)(Q²-1)/(Q²+1): needs (Q²(1-η*)² - (1+η*)²)² >= (1-θ0)(Q²-1)², i.e. η* <~ θ0(Q²-1)/8.
Both are possible since η = O(c^(1/2)), drift = O(c) (c0 = c0(a, b) existential, as in P2-edge). Room bound, drift bound and restart use only h'' >= 4B (true for κ' > 4,
with the o(1) errors of 10.2 absorbed); seed propagation ((1+θ)/(1-θ))Q⁴ < 2 holds for Q <= 11/10; the restart (gapflux sec. 3) closes at hand level since v <= Q m <= (11/10) m.
[Corrected per AuditQ Q6] NEITHER anec-restart theorem applies verbatim for r >= 0.1375 (κ' < 4.9): both seed_chain and restart_dip take hW : WTInputs, whose
superconvexity conjunct hard-codes 49/20 (κ' >= 4.9) even though restart_dip's own argument does not use it. For 0.1375 <= r < 1/4 the seed/secant and restart steps are
hand-level (gapflux-audit secs. 2-3); only the chaining (record_chain_kappa) is FORMAL there.
**Result: growth-free W*_- (a < 0, literal A_small(c <= c0(a,b)), full NEC block, A_complete => flat) for 0 < r < 1/4 at hand level, with the 1-D chaining FORMAL
(record_chain_kappa; seed/secant and restart steps hand-level for r >= 0.1375). r = 1/4 is the exact limit: record_chain_sharp (kernel) and uend.md 10.3 (intrinsic 1-D saturation v = σ^(2/(8-κ')) at κ' = 4).**
- **AuditQ Q4 final source PASS; Q5 paranoid id 395 ACCEPTED exit 0 (6 kernels): TERMINAL.**
