# p2edge-audit.md — task #946 (AUDIT-P2EDGE, AuditQ): external growth-free rigidity for complete degenerate transverse slices, audited

Source (other swarm, read-only): local/typeIII-edge.txt of session 2026-12-12T05-25-39 (43 lines; uses typeIII-tube.txt sec. 1-2 and gap-flux.txt of the same session).
Our inputs: frame.md sec. 0/2 (Theorem FT), smallgen Theorem I, small14 sec. 3, 11-14 (W, W*, Lemma E), uend.md sec. 1-2, 9 (window obstruction), growth.md sec. 10, 14 (Prop W, Lemma T, A),
gapflux-audit.md (K63-K66), restart-lean.md + audit-N N20 (anec-restart, WTInputs, TERMINAL). Own code: /tmp/r2_946/{q.py, q2.py, fti.py, sec2.py, num.py, emodel3.py, aneg.py}
(math_python; own Christoffel/Ricci from the locked prelude definitions H1, H3, TQ, E = Ein - TQ). Notation: a = alpha, b = beta, lam = 3 + 2b/a, k = d_u + w.d_X + (|w|^2/2) d_v, v0 = psi_k.

## 0. Verdict
**PASS (hand level), no load-bearing repair.** The external argument is correct for P2 (psi(u, x)) in both claimed sectors, and for the degenerate class psi(u, X), det D^2_X psi = 0, at a > 0, b > 0.
c0 is existential (compactness in (E)), not explicit. Per item: (1) PASS, (2) PASS, (3) PASS (re-proved in the class, not transferred), (4) PASS, (5) PASS, (6) PASS, (7) PASS, (8) PASS; seven wording/constant nits in sec. 3.

**Theorem P2-edge (as audited).** Let a > 0, b != 0, or a < 0, b < 0. There is c0(a, b) > 0 such that every g = psi(u, x)^-2 (-2 du dv + dx^2 + dy^2) on R^4, psi > 0 smooth,
with literal A_small(c), c <= c0, NEC of S_cl (b > 0: the full NEC block; b < 0: Q_kk >= 0 for every null k with k^u != 0 suffices) and A_complete, is constant (flat; ANEC integral 0).
No H_temp, no H_phys (at any u), no slice-end condition, no lower bound on psi, no growth bound on psi_u. The same holds for psi(u, X), X in R^2, det D^2_X psi == 0, a > 0, b > 0.
- What it changes in P2: supersedes W (H_temp) for a > 0 and W* (H_phys at the u-ends) for a > 0, b < -(3/2)a and b > 0; covers the boundary lam = 0 (b = -(3/2)a), which before was only under H_temp.
  G (explicit c) and X_cross / W*_- are untouched. **P2 is now rigid growth-free in every sector except a < 0, b > 0** (there: X_cross under H_temp; W*_- under H_phys at the ends for b < (3/4)|a|).
- Level: H, two parties (external author + AuditQ); exact CAS V1-V4; numerics V5-V8; the 1-D record/restart combinatorics are the FORMAL kernel anec-restart (WTInputs, plain 388, paranoid 389).

## 1. Own verifications
- V1 (q.py, q2.py; exact): for psi(u, x, y) (v-independent) psi E = Q + mu eta with Q_v* = 0 and Q_ij = 2C psi_ij - psi_i e_j - psi_j e_i - psi e_ij + 4b psi sum_A psi_iA psi_jA,
  C = 1 + e - 2b(R/6 + N), e = -(a/3)R (residual 0 for uu, ux, uy, xy, vv, vx, vy, xx - yy, uv + xx). Mutations 4b -> 3b and 2b -> 3b in C detected. In P2 the y row of Q vanishes.
- V2 (fti.py; exact): Theorem I psi^4 E_kk = d_k B_k + div V + K psi^2 psi_k^2 (B_k = d_k f + psi^3 psi_k kappa_c, f = psi^4(1/2 - e), kappa_c = 6e - 4b(R/6 + N),
  V = 2b grad(psi^4 psi_k^2) - 20b psi^3 psi_k^2 grad psi, K = -6(1 + e) + b((14/3)R + 80N)) holds for psi(u, x, y) and every null k with k^u = 1: residual 0; mutation 80 -> 79 detected.
- V3 (fti.py; exact): P2 spectrum of g^-1 Ric: R/6 - N (x3), R/6 - N + 2 psi H; R = 6(psi H - 2p^2), N = p^2 = psi_x^2. All real.
- V4 (sec2.py; exact): e = -2a(psi H - 2p^2), C = 1 + (1 + b/a)e - 2bp^2, Q_qq, Q_kq = (2 + 2e + 4bp^2)(v0)_q - v0 e_q - (psi e_k)_q, e_k = -2a(H v0 + psi (v0)_qq - 4p (v0)_q);
  after psi = sF(t), v0 = V(t), q = q0 + st: s Q_qq = P and s Q_kq = B exactly as in the text, and **(F^2 e')' = F(2 + 2e + 4bF'^2)F'' - F P** (so P >= 0 gives the text's upper bound).
- V5 (num.py): sup over span{1, cos(t/sqrt a), sin(t/sqrt a)} of D^2 int_0^D V^2 / int_0^D t^2 V^2 = 16.98, 3.73, 3.29, 3.13, 3.01 at D/sqrt(a) = 5, 10, 50, 100, 1000 (limit 3): the text's 50/D^2 holds for D >= 5 sqrt(a).
- V6 (num.py, aneg.py): theta = (1 - q^2/S^2)^2, d = S - |q|: d|theta'|/theta <= 2, d^2|theta''|/theta <= 4; theta'' >= 0 iff d <= (1 - 1/sqrt3)S; on d <= S/4: theta'' >= 2.75/S^2 and
  |theta'| <= 1.91 d theta''. Disc reduction int_{-A}^{A}(A^2 - z^2)^(3/2) dz = 3 pi A^4/8 (ratio 1.0000000000), so the 2-D weight (1 - r^2/S^2)_+^(3/2) gives theta ∝ S(1 - q^2/S^2)^2.
- V7 (emodel3.py; model of (E) at c -> 0: F = 1, e = 0, a = 1, B = 2V' + 2V''' free, A = B^2/P, P >= 0 with int P = delta; V = homogeneous + Green forcing, stable pencil):
  min int t^2(V^2 + A)/int V^2 in units D^2/100: uniform P: D = 10: 18.1, 26.3, 26.8 (delta = 1, 0.1, 1e-3); D = 40: 5.4, 26.5, 31.0; edge-concentrated P (t < 0.3): 26.8 (D = 10), 31.0 (D = 40),
  delta-independent (concentration at the edge buys nothing: the Green kernel vanishes to second order). (E) needs >= 1: holds with large margin.
- V8 (aneg.py): for a < 0 (s = sqrt|a|) the limit span is {1, e^(t/s), e^(-t/s)}; sup int V^2/int t^2 V^2 = 2.104, 2.009, 2.001, 2.0001 (D/s = 10, 20, 40, 80) -> 2/|a| (the edge-decaying mode).

## 2. Items
(1) **H_phys: where W* used it and what replaces it — PASS.** W* (small14 14.1-14.2) uses H_phys(gamma0) at |u| >= U in exactly two places: (a) the end functional F_k = int e^(-eps|sigma|) psi^k J dx over
   the WHOLE slice (finiteness, d/du under the integral, boundary terms at sigma -> +-inf, 3.5(viii)) feeding the one-ended Riccati for Ft = psi0^-k F_k; (b) the window step's limit sigma_c, L1, L2 -> inf
   at the slices u', u'' (dominated convergence). The new proof uses neither the J-functional nor any slice-infinity limit. (a) is replaced by the gap-flux record/restart along every null line
   u -> (u, X0 + uw): completeness => psi0 = O((1 + |u|)^0.0868) on each half (ln(11/10)/ln 3 = 0.0868 < 1/10), else int psi0^-2 < inf; (b) by the compact final step (item 5).
   Every test is compact in (u, X), per unit v: with omega = phi(u) Theta(X - X0 - uw) chi(v), every chi', chi'' term multiplies a v-independent factor and integrates to 0 (hand); d_k Theta = 0, box omega = phi Lap_X Theta,
   eta(grad omega, grad psi) = phi DTheta.Dpsi (psi_v = omega_v = 0). With V2 and Theta in W^{2,1} (second derivatives ~ d^(-1/2)) this gives, as distributions in u,
   **G'' + J' = int Theta [psi^3 Q_kk - K psi^2 v0^2] - 2b int (Lap Theta) psi^4 v0^2 - 20b int (DTheta.Dpsi) psi^3 v0^2**, G = int Theta psi^4 (1/2 - e), J = int Theta kappa_c psi^3 v0 (an identity; the text's >= is fine).
(2) **Compact weights and edge absorption — PASS.** P2 integrands are y-independent, so integrating the ruling variable gives the 1-D weight theta (V6). Far zone d >= Ds: psi <= s + Ld gives psi/d <= 1/D + L and
   errors <= |b|[8(1/D + L)^2 + 40L(1/D + L)] x bulk (V6 constants). Near zone d <= Ds (t = d/s = proper distance from the edge, scale-free in the edge height s): with theta >= d^2/S^2, theta'' <= 8/S^2,
   |theta'| <= 8d/S^2: errors <= |b|(16 + 160 L D)(s^5/S^2) int_0^D V^2 (1 + O(D sqrt c)), good >= (s^5/S^2) int_0^D t^2(6V^2 + A)(1 - O(D sqrt c)). (E) then needs D >= 57 sqrt|b| (and D >= 5 sqrt a, V5)
   for errors <= half the near-zone good term, which leaves G'' + J' >= (6 - 0.5 - 0.3 - O(c)) B0 >= 4.9 B0. Proof of (E) re-done: V4 identity => (F^2 e')' <= O(c) => |e'| <= C_D c on [0, D] (one-sided MVT
   points within distance 1) => int_0^D P <= C_D c => int t|B| <= (int t^2 A)^(1/2)(int P)^(1/2); third-order Green kernel <= C_D (r - t)^2 <= C_D D r; jets bounded by the weighted-L^2 contradiction;
   limit in span{1, cos, sin}; V5. Correct. **Uniformity:** constants depend on (a, b, D) only, never on u, w, X0, the radius, the record interval or s. **NEC used pointwise**: A = sQ_kk >= 0,
   P = sQ_qq >= 0, B^2 <= AP, the (k, q) principal minor of the PSD 3x3 block on (u, x, y) (V1: the y row is 0 in P2). No averaged NEC. Wording: the absorbed edge term is the transverse
   2b theta'' psi^4 psi_k^2, not a Q_uu term; psi^3 Q_kk (= Q_uu at w = 0) is the absorbing resource.
(3) **Prop W / Lemma T — PASS (re-proved in the class).** Prop W (static, I_H + Lemma L) is not transferred; it is replaced by the compact W of (1)-(2) (Theorem I has no hidden second-order coefficient, frame.md FT).
   Inputs: |G - F0| <= (2c/3)F0 (|e| <= c/3); |J| <= sup|kappa_c| (2 F0 B0)^(1/2) with |kappa_c| <= 10c + (2/3)(|b|/|a|)c; B0 >= F0'^2/(8F0) (Cauchy-Schwarz, d_k Theta = 0);
   Lemma T by Minkowski on the compact support: |F0^(1/4)/K0 - psi0| <= LS = (L D0) Lambda, L^2 = sup N <= c(1/|b| + 1/(6|a|)) (V3). Validity: any S >= D0 Lambda on u-intervals with psi0 <= Lambda,
   D0 >= 4D, D L <= 1/4 (then Ds <= S/2 at both edges since s <= Lambda + LS).
(4) **Record/restart in the non-static class — PASS.** gap-flux secs. 1-3 are 1-D: they use only the inputs packaged in WTInputs (anec-restart) at every radius on every interval where v <= Lambda, with
   v = psi0(u) = psi(u, X0 + uw). The u-dependence of psi enters only through those inputs, re-established per u-slab above; sign coherence (P(a) >= -0.1 m^4/L via left room at the NEW parent radius) and the drift
   bounds are consequences. Constants: c of gap-flux becomes c_eff = C(a, b)c (kappa_c, e), eta = L D0; thresholds eta Q^33 <= 5e-4, c_eff <= 1e-8, coefficient 4.9: all satisfiable for small c.
(5) **Compact GL (final step) — PASS.** On [-2T, 2T] with Lambda_T = C_line(1 + 2T)^0.0868 >= max psi0 and S_T = D0 Lambda_T, the room bound (r = 4T) and K^4 = int Theta/2 = pi S^2/5 give
   int_{-T}^{T} int Theta psi^2 v0^2 <= (7 pi/2) D0^2 Lambda_T^6/T -> 0 (6 x 0.0868 < 1); Theta_{S_T} -> 1 uniformly on compact sets, so psi_k == 0; all w: psi_u = psi_x = 0, constant. (= gapflux-audit sec. 5 with compact Theta.)
(6) **Orientation — PASS.** Moot in P2. Degenerate class: per-u reduction with a rotation-invariant disc, no ruling-frame derivative; nonflat u-set open with locally constant omega (own algebra:
   Q_uz = theta'(2Cp - F e_q); at an interior max of p, H = 0, Q_qq = -lam p e_q < 0 needs lam > 0, true for a > 0, b > 0); nonisolated flat times: psi_u X-constant, errors vanish (int Lap Theta = 0, Dpsi = 0);
   isolated flat times countable. The cylinder step is Hartman-Nirenberg (complete developable graphs are cylinders); the text's ruling argument is the classical proof.
(7) **beta < 0 — PASS; no conflict with the window obstruction.** No (E): theta'' >= 0 on d <= (1 - 1/sqrt3)S makes -2b theta'' psi^4 v0^2 >= 0; on d <= S/4, |theta'| <= 1.91 d theta'' (V6) absorbs the
   first-derivative error where L d/psi is small, else psi/d <= C L puts it in the bulk at O(c); d >= S/4 is O(|b|(1/D0 + L)^2). Only Q_kk >= 0 is used; any a != 0, lam irrelevant. Claimed only for P2:
   correct, since in the degenerate class with a > 0, b <= -(3/2)a the rotation exclusion fails (Q_qq = -lam p e_q >= 0). The claim never touches a < 0, b > 0, so it does not meet uend sec. 2/9.
   **Consistency (the method knows the obstruction):** for a < 0 the (E) limit span is {1, e^(+-t/sqrt|a|)} (V8: sup ratio -> 2/|a|); with the exact edge ratio theta''/theta -> 2/d^2, the edge term on the decaying mode
   is absorbed by the bulk iff (2b/3)(2/|a|) < 1, i.e. **b < (3/4)|a| — exactly the audited window threshold (K55, K60)**. Lead only (INFERENCE, not claimed by the text, not audited): the same compactness gives
   int V^2 <= (2/|a| + eps) int t^2 V^2 + eps int t^2 A, which suggests a growth-free W*_- for a < 0, 0 < b < (3/4)|a|.
(8) **Literal A_small vs frame smallness — PASS.** Used: |e| <= c/3, |b|N <= c(1 + |b|/(6|a|)), |b psi H| <= c, |bR| <= (|b|/|a|)c, all from the real eigenvalues (V3). psi_u (the null gradient) is never bounded;
   no frame bound, no H_temp-type bound, no lower bound on psi.

## 3. Nits (wording / constants; none load-bearing)
R1. c0(a, b) is existential (compactness in (E), then gap-flux thresholds); do not quote it as explicit. A Lean kernel for (E) would need an explicit Green-kernel version (as anec-small-edge-absorb for Lemma E).
R2. Growth exponent: ln(11/10)/ln 3 = 0.0868; the text's 1/10 is an upper bound.  R3. "F'' = O_D(c)": in fact |F''| <= c/(|b| F), D-free.
R4. "K = -6 + O(c)": K <= -6 + 2c + (14/3)(|b|/|a|)c + 80c(1 + |b|/(6|a|)) (b > 0; for b < 0 the 80bN term helps).  R5. State theta ∝ S(1 - q^2/S^2)^2 (V6 disc reduction).
R6. The PSD block is the representative Q (psi E = Q + mu eta, V1), so Q_qq != psi E_qq; the text says so; keep it.  R7. D must satisfy D >= max(5 sqrt a, 57 sqrt|b|) with the crude near-zone constants above.

## 4. Scope and level
Covered: P2 for a > 0 (every b != 0) and for a < 0, b < 0; the degenerate class psi(u, X), det D^2_X psi == 0, for a > 0, b > 0. Not covered: a < 0, b > 0 in P2 (the (E) span changes, V8);
the degenerate class at b < 0; any non-degenerate psi(u, X) (the text's own transition remark: degeneracy does not continue across interfaces). Level: H, two parties (external author + AuditQ),
on exact CAS (V1-V4) and the FORMAL 1-D kernel anec-restart; no Lean of its own; c0 not explicit.
