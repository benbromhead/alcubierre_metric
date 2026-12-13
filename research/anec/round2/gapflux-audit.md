# gapflux-audit.md — task #897 (AUDIT-GAPFLUX, AuditL2): the external (R'd) argument in our notation, audited

Source (other swarm, read-only): local/gap-flux.txt of session 2026-12-12T05-25 (38 lines, "signed-slope restart"); EndReview's GL-free final step (relayed by Main).
Inputs (ours, audited): growth.md sec. 10 Prop W (weak form, K37), Lemma T (C_Theta = 1, K37), Lemma L (K36/K37), sec. 11 kernel `anec-record-chain` (K40, K41),
GL (K34) [replaced by EndReview, sec. 5]. Constants recomputed by own code /tmp/r2_897_a.py (math_python). Verdict: **CLOSES (R'd)**, at hand level, no repair needed
(constants have slack); EndReview's final step PASSES.

## 0. Setting (static member, literal A_small(c), NEC, A_complete, b != 0)
Fix a null line sigma -> x0 + sigma(1, n), v(sigma) := psi(x0 + sigma(1, n)) (psi0 of sec. 10). On any sigma-interval where v <= Lambda, Prop W holds at the radius
S = A |b|^(1/2) Lambda (validity is pointwise: S >= A|b|^(1/2) v(sigma)). Normalise by K^4 = pi S^2/6: f = F0/K^4, g = G/K^4, B, j = J/K^4, h = g + int j, P := h'_+.
Audited facts (K37, weak form in sigma, as measures): h'' >= (kappa - 1) B >= 4.9 B (c <= 7.6e-4), B >= ((sqrt f)')^2/2, |j| <= 18c (2fB)^(1/2), |g - f| <= (2c/3) f,
|f^(1/4) - v| <= eta Lambda with eta := C_T c^(1/2), C_T = A (4/3)^(1/2) (Lemma T: G S, G = (4c/(3|b|))^(1/2)). Q = 11/10. Standing smallness:
**c <= c_GF := min(1e-8, (5e-4)^2/(C_T^2 Q^66) = 4.63e-10/C_T^2)**, so eta Q^33 <= 5e-4 and eta Q <= 2.4e-5. All slopes are compared at ONE radius at a time.

## 1. Room bound (one radius; v <= H on the interval, eta Lambda <= 5e-4 H)
(a) f <= 1.002 H^4, |g| <= 3H^4, |g - v^4| <= 0.0021 H^4, |j| <= 36c H^2 B^(1/2) <= 40c H^2 B^(1/2).
(b) Segment of length r inside the interval, phi = t^2(1-t)^2 (C^1, phi' absolutely continuous, vanishes to first order at the ends): int phi dh' = int phi'' g - int phi' j;
    with h'' >= 4B and AM-GM, 3 int phi B <= 3H^4 int|phi''| + 400 c^2 H^4 int phi'^2/phi. Own: int_0^1 |phi_tt| = 0.770, int phi_t^2/phi = 4/3, phi >= 9/256 on the middle half,
    so **int_middle B <= 21.9 H^4/r** (claimed 70: true with slack); |int_middle j| <= 40c (35)^(1/2) H^4 = 237 c H^4 (claimed 240).
(c) Middle-half h-secant: |h(s2) - h(s1)| <= (1.0042 + 240c) H^4 over length r/2: **|secant| <= 2.01 H^4/r** (claimed 20). By convexity: r room to the LEFT of x gives
    P(x) >= -20 H^4/r; r room to the RIGHT gives P(x) <= 20 H^4/r.
(d) Drift by C-S and h'' >= 4B on [a, x]: **|int_a^x j| <= 40c H^2 ((x - a)(P(x) - P(a))/4)^(1/2)** (P(x) may be a left limit). [(a)-(d) PASS]

## 2. Record induction without assumptions on the gap ratios (replaces (HJ), Prop D, E1/E2)
Ray from 0, T_j = first hit of v_j = Q^j v(0), L_j = T_(j+1) - T_j, D_j = (Q^4 - 1) v_j^4, H^4/D_j = Q^4/(Q^4 - 1) for H = v_(j+1).
(i) No seed (L_k > 2T_k for all k >= 1): T_j >= 3^(j-1) T_1, so v = O((1 + sigma)^(ln Q/ln 3)), **ln Q/ln 3 = 0.0868 < 1/10 < 1/6**.
(ii) Seed k (L_k <= 2T_k); window W on [0, T_(k+33)] with Lambda = v_(k+33) (v <= Lambda there by first hitting); eta Lambda <= 5e-4 v_i for i >= k.
   - Chord: P_k >= -40 H^4/L_k (left room T_k >= L_k/2). If P_(k+1) <= D_k/L_k, (d) gives drift <= 20c H^2 (D_k + 40H^4)^(1/2) = 127 c H^4; increment >= D_k - (0.0042 + 127c)H^4:
     **P_(k+1) L_k >= 0.9867 D_k >= (1 - 3/200) D_k** (own).
   - Upper secant, i = k+1..k+32 (P_i > 0): stop at x = T_(i+1) - 0.001 L_i; right room gives P(x) <= 20000 H^4/L_i, drift <= 40c (5000)^(1/2) H^4 = 2828 c H^4,
     0.999 L_i P_i <= D_i + (0.0042 + 2828c) H^4: **L_i P_i <= 1.0144 D_i <= (1 + 3/200) D_i** (own). No terminal log, no X_j.
   - Superconvexity (drift-free), i = k+1..k+31: P_(i+1) - P_i >= (4.9/2)(Delta sqrt f)^2/L_i >= **0.2279 D_i/L_i >= (9/40) D_i/L_i** (own).
   - Admissibility propagates: L_(k+1) <= (1.015/0.985) Q^4 L_k = 1.51 L_k < 2 T_(k+1), so every later k is a seed.
   These are exactly hCh, hC, hS of the FORMAL kernel `record_chain` (theta = 3/200, e = 9/40; K40: rho/Q^64 = 0.926; with the lane's rounded factors 0.966) =>
   **sum_j L_j/v_j^2 < inf** from the seed on.

## 3. Restart inside dips (closes (R'd))
Parent [a, b], length L, v(a) = m, v <= Qm, a W radius with eta Lambda <= 5e-4 m, and P(a) >= -0.1 m^4/L. (Record gaps after the seed qualify: window i - 1 gives P(T_i) > 0.)
eps := 1e-4. For a < x <= b - eps L: right room eps L with H = Qm gives P(x) <= 20(Qm)^4/(eps L); (d) gives drift <= 40c Q^2 ((20Q^4/eps + 0.1)/4)^(1/2) m^4 = 13095 c m^4;
h(x) - h(a) >= (x - a)P(a) >= -0.1 m^4; so **v(x)^4 >= (0.9 - 0.0042 Q^4 - 14000c) m^4 = 0.894 m^4, v(x) >= 0.97 m > m/2** (own). Hence {v < m/2} lies in the last eps L.
For a component [a', b'] (length l <= eps L, v(a') = m/2, v <= m/2): NEW radius Lambda' = Qm on the whole parent (valid: v <= Qm there; eta Lambda' <= 2.4e-5 m << 5e-4 (m/2)).
Left room >= (1 - eps)L: P'(a') >= -20 Q^4 m^4/((1 - eps)L) >= -0.1 (m/2)^4/l, since 20 Q^4 16 eps/(1 - eps) = 0.047 < 0.1 (holds for eps <= 2.13e-4). So the child is a
parent with m/2. Induction: |{v < 2^-n m}| <= eps^n L; layer sum: **int_a^b v^-2 <= 4L/((1 - 4eps) m^2) = (10000/2499) L/m^2** (= 4.00160064..., exact rational; never round down).
Why the plateau no longer matters: the drift bound (d) involves (x - a)(P(x) - P(a)) <= L (20 H^4/(eps L) + 0.1 m^4/L), independent of L; the J-drift that Prop D/E1 had to control up to
T_(j+1) is never needed there, because the last eps L is handled one level down at a smaller radius, where Lemma T resolves v to 5e-4 of the new height.
**Consequence:** on any ray with a seed, int v^-2 <= int_0^(T_seed) v^-2 + (10000/2499) sum L_j/v_j^2 < inf: the generator is incomplete. Under A_complete every half-line is bounded
or has growth exponent <= 0.0868.

## 4. Audit points of the task (all PASS)
(1) W at the new radius: validity is pointwise S >= A|b|^(1/2) v; every radius used (window Lambda, parent Lambda' = Qm) dominates v on its interval; weak form = measure form used.
(2) Lemma T: at level n the resolution eta Lambda^(n) <= 2eta Q m_n <= 5e-4 m_n: a dip below m_n/2 cannot be invisible; only the last eps fraction is unresolved, and it is the next level.
(3) J-drift: bounded by (d) with right room eps L; independent of the plateau length (sec. 3). No (HJ) is used anywhere; Prop D / E1 / E2 are bypassed, not needed.
(4) Constants: all recomputed (above); every claimed constant holds, most with large slack.
(5) Feeds the final step: growth <= 0.0868 < 1/6 on both halves of every complete line (sec. 5); with GL (gamma = 1/10, beta = 7 in (6, 10)) or with EndReview's step.
Threshold: c <= min(c_GF, 7.6e-4, c of Lemma L's kappa) and, for GL, GL's c0(1/10); C_T = A (4/3)^(1/2) with A the absolute absorption constant of Prop W (not evaluated numerically).

## 5. EndReview's final step (GL replaced) — PASS
For a line with H_T := max_[-2T, 2T] v = O(T^0.0868): take Lambda = H_T, S_T = A|b|^(1/2) H_T (valid on [-2T, 2T]), room bound 1(b) on r = 4T, middle half [-T, T]:
int_(-T)^T B <= 70 H_T^4/(4T) (true constant 21.9), and un-normalising (K^4 = pi S_T^2/6):
**int_(-T)^T int Theta_(S_T) psi^2 psi_sigma^2 ds dsigma <= (70 pi A^2 |b|/24) H_T^6/T -> 0** since 6 x 0.0868 < 1. Theta_S(s) = (1 + |s|^2/S^2)^-4 is increasing in S and
S_T >= A|b|^(1/2) v(0) > 0, so on every fixed box the weight is bounded below: psi_sigma = 0 on the null hyperplane through the line; all directions => psi constant.
Uses only static W, T (literal A_small via Lemma L), b != 0; no frame smallness and no GL threshold. (b = 0: handled separately, e.g. Corollary U-0 / Theorem Z.)

## 6. Result
**Corollary RI-S becomes unconditional**: a static (or steadily moving) member with literal A_small(c), c <= c_GF (and Prop W's kappa condition), NEC, A_complete, b != 0, is flat.
Level: hand, two parties (external author + this audit; PlaneRemovable's external pass is a lead only), kernel `anec-record-chain` FORMAL for the 1-D chaining. (R'c) and (R'd) are closed.
