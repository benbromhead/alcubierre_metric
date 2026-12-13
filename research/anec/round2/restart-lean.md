# restart-lean.md — task #900 (LEAN-RESTART, Restart; auditor AuditL2)

Goal: Lean kernel for gapflux-audit.md sec. 2(ii) (seed + upper secant => record_chain hypotheses) and sec. 3
(signed-slope restart inside a dip => int_parent v^-2 <= (10000/2499) L/m^2), with W/T outputs as hypotheses.

## 1. Draft statement (slug anec-restart, NOT locked; for AuditL2 statement audit)
Draft file /tmp/r2_900_chal.lean (sha256 below). Text:

```lean
import Mathlib

open MeasureTheory Set

/-- Window inputs delivered by Prop W and Lemma T (growth.md sec. 10; gapflux-audit.md sec. 0-1) at every
radius `Λ > 0`, on every interval `[p, q]` on which the line profile satisfies `v ≤ Λ`. The functions are
normalised by `K^4 = π S^2 / 6` of the radius `Λ`: `g Λ` = G/K^4, `J Λ` = an antiderivative of j = J/K^4,
`z Λ` = F0^(1/4)/K (so F0/K^4 = z^4), `P Λ` = the right derivative of `h Λ := g Λ + J Λ`.
(R) Lemma T resolution |z - v| ≤ η Λ, and |G - F0| ≤ (2c/3) F0.
(C) convexity of `h` on `[p, q)` with right derivative `P` (monotone, below/above secants).
(S) superconvexity: h'' ≥ 4.9 B, B ≥ ((F0^(1/2))')^2/2 and Cauchy-Schwarz on `[x, y]`.
(Rm) room bound 1(c): a segment `[x, y]` with `v ≤ H`, `η Λ ≤ H/2000` bounds `P x` above (room to the right
of `x`) and `P y` below (room to the left of `y`), by `20 H^4/(y - x)`.
(D) drift bound 1(d): |∫_x^y j| ≤ 40 c H^2 ((y - x)(P y - P x)/4)^(1/2), squared. -/
def WTInputs (v : ℝ → ℝ) (c η : ℝ) (g J z P : ℝ → ℝ → ℝ) : Prop :=
  ∀ Λ p q : ℝ, 0 < Λ → p < q → (∀ t ∈ Icc p q, v t ≤ Λ) →
    (∀ x ∈ Icc p q, 0 ≤ z Λ x ∧ |z Λ x - v x| ≤ η * Λ ∧
        |g Λ x - z Λ x ^ 4| ≤ 2 * c / 3 * z Λ x ^ 4) ∧
    (∀ x y, p ≤ x → x ≤ y → y < q → P Λ x ≤ P Λ y ∧
        P Λ x * (y - x) ≤ (g Λ y + J Λ y) - (g Λ x + J Λ x) ∧
        (g Λ y + J Λ y) - (g Λ x + J Λ x) ≤ P Λ y * (y - x)) ∧
    (∀ x y, p ≤ x → x < y → y < q →
        49 / 20 * (z Λ y ^ 2 - z Λ x ^ 2) ^ 2 / (y - x) ≤ P Λ y - P Λ x) ∧
    (∀ x y H, p ≤ x → x < y → y ≤ q → (∀ t ∈ Icc x y, v t ≤ H) → η * Λ ≤ H / 2000 →
        P Λ x ≤ 20 * H ^ 4 / (y - x) ∧ (y < q → -(20 * H ^ 4 / (y - x)) ≤ P Λ y)) ∧
    (∀ x y H, p ≤ x → x ≤ y → y < q → (∀ t ∈ Icc x y, v t ≤ H) → η * Λ ≤ H / 2000 →
        (J Λ y - J Λ x) ^ 2 ≤ 400 * c ^ 2 * H ^ 4 * ((y - x) * (P Λ y - P Λ x)))

/-- (a) Seed and upper-secant steps (gapflux-audit.md sec. 2(ii)). Nodes `T j` = first hitting times of
`Q^j v(0)` on the ray from `0`, `Q = 11/10`; a seed `k ≥ 1` has gap `L_k ≤ 2 T_k`. For every window
`i` (absolute index `k + i`, radius `Q^(k+i+33) v(0)` on `[0, T_(k+i+33)]`) the slopes
`P' i j := P (Q^(k+i+33) v 0) (T (k+j))`, gaps `L j := T (k+j+1) - T (k+j)` and increments
`d * Q^(4j)`, `d = (Q^4 - 1) v(0)^4 Q^(4k)`, satisfy exactly the hypotheses hCh, hC, hS of the
locked kernel `record_chain` (anec-record-chain) with `θ = 3/200`, `e = 9/40`. -/
theorem seed_chain (v : ℝ → ℝ) (c η : ℝ) (g J z P : ℝ → ℝ → ℝ)
    (hpos : ∀ x, 0 < v x) (hc0 : 0 ≤ c) (hc : c ≤ 1 / 10 ^ 8)
    (hη0 : 0 ≤ η) (hη : η * (11 / 10 : ℝ) ^ 33 ≤ 1 / 2000)
    (hW : WTInputs v c η g J z P)
    (T : ℕ → ℝ) (hT0 : T 0 = 0) (hTmono : StrictMono T)
    (hTv : ∀ j, v (T j) = (11 / 10 : ℝ) ^ j * v 0)
    (hfirst : ∀ j t, 0 ≤ t → t < T j → v t < (11 / 10 : ℝ) ^ j * v 0)
    (k : ℕ) (hk : 1 ≤ k) (hseed : T (k + 1) - T k ≤ 2 * T k) :
    (∀ i : ℕ, (1 - 3 / 200) * ((((11 / 10 : ℝ) ^ 4 - 1) * v 0 ^ 4 * (11 / 10 : ℝ) ^ (4 * k))
          * (11 / 10 : ℝ) ^ (4 * i))
        ≤ P ((11 / 10 : ℝ) ^ (k + i + 33) * v 0) (T (k + (i + 1)))
          * (T (k + i + 1) - T (k + i))) ∧
    (∀ i j : ℕ, i + 1 ≤ j → j ≤ i + 32 →
        P ((11 / 10 : ℝ) ^ (k + i + 33) * v 0) (T (k + j)) * (T (k + j + 1) - T (k + j))
          ≤ (1 + 3 / 200) * ((((11 / 10 : ℝ) ^ 4 - 1) * v 0 ^ 4 * (11 / 10 : ℝ) ^ (4 * k))
            * (11 / 10 : ℝ) ^ (4 * j))) ∧
    (∀ i j : ℕ, i + 1 ≤ j → j ≤ i + 31 →
        P ((11 / 10 : ℝ) ^ (k + i + 33) * v 0) (T (k + j))
          + 9 / 40 * ((((11 / 10 : ℝ) ^ 4 - 1) * v 0 ^ 4 * (11 / 10 : ℝ) ^ (4 * k))
            * (11 / 10 : ℝ) ^ (4 * j)) / (T (k + j + 1) - T (k + j))
          ≤ P ((11 / 10 : ℝ) ^ (k + i + 33) * v 0) (T (k + (j + 1)))) := by
  sorry

/-- (b) Signed-slope restart inside a dip (gapflux-audit.md sec. 3). Parent `[a, b]`, `L = b - a`,
`v a = m`, `v ≤ Q m` on the parent, a radius `Λ` with `v ≤ Λ` on the parent and `η Λ ≤ m/2000`, and
`P Λ a ≥ -0.1 m^4/L`. Then for every `n`, `|{v < 2^-n m} ∩ (a, b)| ≤ ε^n L` with `ε = 10^-4`
(the per-halving fraction, derived), and `∫_a^b v^-2 ≤ 4/(1 - 4ε) · L/m^2 = (10000/2499) L/m^2`. -/
theorem restart_dip (v : ℝ → ℝ) (c η : ℝ) (g J z P : ℝ → ℝ → ℝ)
    (hv : Continuous v) (hpos : ∀ x, 0 < v x) (hc0 : 0 ≤ c) (hc : c ≤ 1 / 10 ^ 8)
    (hη0 : 0 ≤ η) (hη : η * (11 / 10 : ℝ) ^ 33 ≤ 1 / 2000)
    (hW : WTInputs v c η g J z P)
    (a b m Λ : ℝ) (hab : a < b) (hm : v a = m) (hup : ∀ t ∈ Icc a b, v t ≤ 11 / 10 * m)
    (hΛ : 0 < Λ) (hvΛ : ∀ t ∈ Icc a b, v t ≤ Λ) (hηΛ : η * Λ ≤ m / 2000)
    (hP : -(1 / 10 * m ^ 4 / (b - a)) ≤ P Λ a) :
    (∀ n : ℕ, volume {x | x ∈ Ioo a b ∧ v x < m / 2 ^ n}
        ≤ ENNReal.ofReal ((1 / 10000 : ℝ) ^ n * (b - a))) ∧
    ∫ x in a..b, (v x ^ 2)⁻¹ ≤ 10000 / 2499 * ((b - a) / m ^ 2) := by
  sorry
```
d59c17951d22473bb19f3567c427472b86eca66a8baf97823ca4383924d7765c

## 2. Reading of the hypotheses (map to gapflux-audit.md)
- WTInputs: one family of functions per radius Λ (Prop W at S = A|b|^(1/2) Λ is valid on every sigma-range with v <= Λ; G, F0, B, j are transverse
  integrals at each sigma, normalised by K^4(Λ); J only enters through differences). Clauses: (R) Lemma T + |G - F0| <= (2c/3)F0 [sec. 0];
  (C) convexity of h = g + int j with right derivative P on [p, q) [sec. 0: h'' >= 4.9B >= 0]; (S) superconvexity 49/20 = 4.9/2 [sec. 2(ii)];
  (Rm) room bound 1(c) with the claimed constant 20 (true ~4); (D) drift 1(d) squared: (40 c H^2)^2/4 = 400 c^2 H^4.
- Smallness: c <= 10^-8 (c_GF <= 1e-8), η Q^33 <= 1/2000 (sec. 0 standing smallness).
- seed_chain: nodes T_j first hitting times of Q^j v(0) (hTv, hfirst), seed k >= 1 with L_k <= 2T_k; windows [0, T_(k+i+33)] at radius v_(k+i+33).
  Conclusion = hCh, hC, hS of record_chain (θ = 3/200, e = 9/40) for L j = L_(k+j), P' i j = slope of window k+i at node k+j, d = (Q^4-1) v0^4 Q^(4k).
  Seed propagation (sec. 2(ii) last bullet) is proved inside, not assumed.
- restart_dip: parent data as in sec. 3. Conclusion: the per-halving measure bound |{v < 2^-n m} ∩ (a,b)| <= ε^n L (ε = 10^-4) is DERIVED
  (dip lies in the last εL; children = components of {v < m/2}, radius Qm on the whole parent, left room >= (1-ε)L), and the layer sum
  int_a^b v^-2 <= (10000/2499) L/m^2 (exact rational; 4/(1-4ε) = 10000/2499, per Main #3968).

## 3. Locked statement and proof
- AuditL2 K67: draft (sha d59c1795...) SOUND. Per K67/Main #3988 a third target `wt_nonvacuous` was appended (pure addition; the
  three earlier blocks are byte-identical): v = e^t, z = v, g = v^4, J = 0, P = 4e^(4t), c = η = 0 satisfies WTInputs and the
  node/seed hypotheses of seed_chain (T j = j log(11/10), seed k = 1). (S) for this witness: with s = e^(y-x), d(y-x) >= 1 - 1/s
  reduces to 31 s^2 - 49 s + 80 > 0.
- Project anec-restart. Challenge sha256 7d61cc5605363d378bd8020567d324dab7d1550897678388dc4fbd8993d5d734
  (= /tmp/r2_900_challenge_final.lean). Proof src/Main.lean sha256 d391073adc3b2ce957b5e767702f9bc59d060007d9e426dc2185b9192a33efcd
  (= /tmp/r2_900_proof.lean, 885 lines). Submit: seed_chain, restart_dip, wt_nonvacuous accepted, axioms propext, Classical.choice, Quot.sound.
- Proof structure (helpers): res_of (resolution: (1 ∓ 1e-8) z^4 bounds on g), drift_of (squared drift => |ΔJ| <= s),
  window_step (one window k: chord at k, upper secant at k+1..k+32 [stop point T_(j+1) - L_j/1000, right room L_j/1000],
  superconvexity at k+1..k+31; uses η Λ <= v_k/2000 for every node of the window), seed_chain (seed propagation
  L_(k+1) <= ((1+θ)/(1-θ)) Q^4 L_k <= 2 L_k by induction, then reindexing to record_chain form);
  dip_free (v > m/2 on [a, b - εL]: right room εL, drift <= m^4/1000, increment >= -0.1 m^4), comp_props (a component of a bounded
  open set of reals is (inf, sup), endpoints outside the set), child_parent (each component of {v < m/2} ∩ (a,b) is a parent at level
  m/2 with radius (11/10) m on the whole parent; left room >= (1-ε)L), layer (induction on n: components countable and pairwise disjoint,
  measure_biUnion_le + measure_sUnion, |{v < m/2} ∩ (a,b)| <= εL), restart_dip (finite layer sum up to a level below min v on [a,b]:
  f <= 4/m^2 + Σ_(i<=N) 3·4^(i+1)/m^2 · 1{v < m/2^(i+1)}, Σ 3(4ε)^(i+1) <= 3/2499, total 9999/2499 <= 10000/2499).
- Numbers used (all proved by norm_num on exact rationals): chord 0.98995 D vs needed 0.985 D; secant 1.0105 D/0.999 vs 1.015 D;
  superconvexity 49/20 ((1.0995)^2 - (1.0005)^2)^2 = 0.10590 vs (9/40)(Q^4 - 1) = 0.10442; dip v^4 >= 0.896 m^4 > (0.5005)^4 m^4 ·(1+1e-8);
  child 20 Q^4 ε <= (1/160)(1 - ε). No numerical fact is a hypothesis.
- **Plain verify id 388 ACCEPTED exit 0** (nanoda, lean-default). Final source + paranoid: requested from AuditP (Main #3988), #4042.

## 4. What is certified / not
Certified: gapflux-audit.md sec. 2(ii) (seed, chord, upper secant, superconvexity, seed propagation) => record_chain hypotheses; sec. 3
(dip-free stretch, children as parents, per-halving fraction ε = 10^-4 derived, layer sum int v^-2 <= (10000/2499) L/m^2), from WTInputs.
Not certified (hand, audited K37/K63-K64): WTInputs themselves (Prop W, Lemma T, room bound 1(b)-(c) via test functions, drift 1(d) via C-S),
the summation over record gaps int v^-2 <= int_0^T_seed + (10000/2499) Σ L_j/v_j^2 (one line, P(T_i) > 0 from window i-1), and sec. 5 (EndReview).
- **AuditP N20 (audit-N.md): final-source PASS; paranoid verify id 389 ACCEPTED exit 0 (6 kernels), solution d391073a: TERMINAL.**
