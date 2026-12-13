# growth.md — SMALL-GROWTH: the growth window 1/7 <= gamma <= 1/2 (task #703, Growth; auditor AuditK)

Tags as decisions.md item 2. Notation as smallgen/small18/small20: g = psi^-2 eta on R^4, a = alpha, b = beta, e = -(a/3)R, N = eta(dpsi,dpsi),
H_eta = eta^-1 Hess psi, P = g^-1 Ric = 2 psi H_eta + (R/6 - N) Id, P' = P - (R/3) Id, k an eta-null chart vector, psi_k = k.dpsi, r = |x|_E.
Theorem N (small16, two-party VERIFIED): psi E_kk = (2+2e)psi_kk - 2 psi_k e_k - psi e_kk + (b/psi) eta(P'k,P'k); NEC = E_kk >= 0.

## 0. Verdict
| statement | level |
|---|---|
| **ray form of NEC**: with **H := psi(2 - e)** and the anomaly forcing **Phi_k := 3e psi_kk + (b/psi) eta(P'k,P'k)**: psi E_kk = d_k^2 H + Phi_k (exact, every member, every (a,b)). Decomposition **P' = Q + N Id, Q := 2 psi H_eta - psi (box psi) Id**, hence **eta(P'k,P'k) = eta(Qk,Qk) + 4 N psi psi_kk** (N drops out of the pump except through psi_kk). Also R_kk(g) = 2 psi_kk/psi | VERIFIED /tmp/r2_703_a.py (own Christoffels/Ricci of psi^-2 eta, rational quartic psi, two rational points and null k: P formula, R = 6 psi box psi - 12N, R_kk, P' decomposition all residual 0; mutation 4N -> 3N detected) |
| **Lemma RAY (1-D kernel)**: f'' >= -G(1+t)^-p on t >= 0 (p > 2, G >= 0) and f sublinear from above (forall eps > 0, f(t) <= eps t eventually) => **f(t) <= f(0) + G/((p-1)(p-2))** for all t >= 0 | **FORMAL** `anec-small-growth-ray` (AuditK SOUND K25; plain verify id 327 ACCEPTED exit 0) |
| **Theorem RAY (one ray, every (a,b), no A_small, no completeness)**: NEC on a null ray x0 + sigma k (sigma >= 0), \|e\| <= 1 on it, H = o(sigma) from above, Phi_k <= G(1+sigma)^-p with p > 2 => **psi <= 3 psi(x0) + G/((p-1)(p-2)) on the whole ray** | hand on the two rows above (sec. 1) |
| **Theorem U1-RAY (supersedes Gen's U1_gamma, gamma < 1/7, and U1_gamma's window)**: psi > 0 smooth, psi <= C(1+r)^gamma, \|D psi\| <= C(1+r)^(gamma-1), \|D^2 psi\| <= C(1+r)^(gamma-2) (Euclidean chart norms) with **gamma < 2/3**, NEC, ANY (a,b) => psi is bounded on every null ray. In particular **no proper (U1, psi -> inf) member of the class satisfies NEC**: the window 1/7 <= gamma <= 1/2 is CLOSED for Gen's class (MC TRUE there, the class has no NEC member). No A_small, no completeness, no lower bound m <= psi used | hand (sec. 2) on RAY (FORMAL kernel) + VERIFIED identities; **AuditK PASS K25** (own full tensor /tmp/r2_571_k.py, mutation detected; secs 0-2 by hand) |
| **ANEC on any null line (every member, not only static)**: int Ric(k_aff,k_aff) d lambda = 2[psi psi'] - 2 int psi'^2 d sigma (k_aff = psi^2 k). So every NEC member that is non-constant on a complete null line with psi psi' -> 0 and psi psi'' integrable violates ANEC on it (achronal: eta-null lines are achronal, causal structure is conformal). In the window (psi <= C\|sigma\|^gamma, gamma < 1/2) MC <=> no such NEC member exists | VERIFIED R_kk = 2 psi_kk/psi (row 1) + hand (Pulse's static formula, now general) |
| **violator template forced by U1-RAY**: a proper U1 member with NEC needs, on every null ray along which psi -> inf, **non-decaying anomaly forcing**: Phi_k^+ not O(sigma^-p) for any p > 2 (hand integral form: int sigma Phi_k^+ d sigma = inf). Since Phi_k = [(3e/2) eta(Pk,k) + b eta(P'k,P'k)]/psi, the curvature quadratic Pi_k := psi Phi_k must stay >~ psi sigma^-2 ~ sigma^(gamma-2) on average: curvature at the anomaly scale out to infinity (smallgen 9.7 heuristic, now a theorem) | hand |
| U1 with bounded but NON-decaying P (small20 U1_gamma^P window, Main's (B)) and K_+ = inf | **OPEN**. RAY gives only H H'' >= -3 Pi_k^+ with Pi_k bounded: no line-level exclusion (H ~ sigma^gamma has H H'' -> 0) |
| **e-weighted line identity (new, every q > 0)**: W = psi^q (1+e)^(-(3-q)/2): W[(2+2e)psi_kk - 2psi_k e_k - psi e_kk] = d_k[W(2+2e)psi_k - W psi e_k] - 2q(1+e) W psi_k^2/psi - ((3-q)/2) psi^(q+1)(1+e)^(-(5-q)/2) e_k^2. Both remainders <= 0: the psi_k e_k cross term is removed for EVERY q (smallgen 1(C)'s uniqueness of q = 3 holds only for e-independent weights), with a coercive e_k^2 bonus | VERIFIED /tmp/r2_703_b.py (q = 1/2, 3/2, 2, 3, explicit f, e: residual 0 to 30 digits; mutation of the e_k^2 coefficient detected) |
| use of the e-weight for the tube argument | dead end (sec. 3): gauge flux ~ psi^(q+1) still scales like the main term; Gen's power count becomes gamma < 1/(q+4) (-> 1/4 as q -> 0), and the weighted pump integration creates grad e . grad psi_k terms not controlled by A_small. Superseded by U1-RAY in the decaying class |

## 1. Proof of Theorem RAY (hand)
psi E_kk - d_k^2 H = (2+2e)psi_kk - 2psi_k e_k - psi e_kk - (2psi_kk - e psi_kk - 2psi_k e_k - psi e_kk) + pump = 3e psi_kk + (b/psi)eta(P'k,P'k) (VERIFIED, /tmp/r2_703_a.py
'H identity'). Along the ray f(sigma) := H(x0 + sigma k): f'' = d_k^2 H >= -Phi_k >= -G(1+sigma)^-p by NEC. H = o(sigma) from above. Lemma RAY: H <= H(x0) + G/((p-1)(p-2)).
\|e\| <= 1 gives psi <= H/(2 - e) <= H and H <= 3 psi. The kernel's proof: F = f + G(1+t)^(2-p)/((p-1)(p-2)) has F'' = f'' + G(1+t)^-p >= 0, so F' is nondecreasing;
F' (t0) = delta > 0 would give f(t) >= F(t0) + delta(t - t0) - G/((p-1)(p-2)) against f <= (delta/2)t; so F' <= 0, F nonincreasing, f(t) <= F(0) = f(0) + G/((p-1)(p-2)).
Integral form (hand, not kernelled): Phi_k <= g(sigma) with int_0^inf sigma g < inf gives H <= H(x0) + int sigma g.

## 2. Proof of Theorem U1-RAY (hand)
Fix x0 and a null k; rescale so k = (1, n), \|n\| = 1, \|k\|_E^2 = 2. On the ray r(sigma) >= sqrt2 sigma - \|x0\| and r <= \|x0\| + sqrt2 sigma. Start the ray at
x1 = x0 + sigma1 k with sigma1 >= 2\|x0\| so large that \|e\| <= 1 beyond it (possible: \|R\| = \|6 psi box psi - 12N\| <= C'(1+r)^(2gamma-2) -> 0); with tau = sigma - sigma1 >= 0,
1 + r >= (1 + tau)/2. Bounds (C' depends on C, \|a\|, \|b\|):
- \|psi_kk\| <= 2\|D^2 psi\| <= C'(1+r)^(gamma-2); \|e\| <= C'(1+r)^(2gamma-2); so \|3e psi_kk\| <= C'(1+r)^(3gamma-4).
- \|Q\|_op <= C' psi \|D^2 psi\|, so (\|b\|/psi)\|eta(Qk,Qk)\| <= C' psi \|D^2 psi\|^2 <= C'(1+r)^(3gamma-4) (the 1/psi is absorbed: no lower bound on psi).
- (\|b\|/psi) 4N psi \|psi_kk\| = 4\|b\| N \|psi_kk\| <= C'(1+r)^(2gamma-2)(1+r)^(gamma-2) = C'(1+r)^(3gamma-4).
Hence Phi_k <= G(1+tau)^-p with **p = 4 - 3gamma > 2 iff gamma < 2/3**, and H <= 3psi <= 3C(1+r)^gamma = o(tau) (gamma < 1). Theorem RAY: psi bounded on the ray.
Proper psi (psi -> inf at chart infinity, U1) tends to inf along every ray: contradiction. So the class has no NEC member with psi proper, for every (a,b).
Note: P = O(r^(2gamma-2)) in this class, so the class IS the decaying-curvature U1 class; RAY makes smallgen 9.7 row 4 (heuristic) rigorous, with no A_small and
no derivative bounds on e (the H = psi(2 - e) trick absorbs e_k and e_kk). Gen's power count (smallgen 10.2) is not the limit of the problem, only of the tube method.
Literal completeness caps gamma <= 1/2 (int psi^-2 = inf along null lines), so the window lies inside gamma < 2/3.

## 3. Dead ends and lessons
- e-weight (row 'e-weighted line identity'): the cross term disappears for every q, and for power growth Gen's iteration would close gamma < 1/(q+4). But
  (i) the pump integration (identity (D) of smallgen) with weight psi^(q-3)(1+e)^(-(3-q)/2) produces -4b psi^(q+1) phi'(e) psi_k grad e . grad psi_k, cubic in jets and not
  bounded by A_small (only e_k along k is controlled, by the e_k^2 bonus; averaging over a sphere of null directions controls \|De\|_E^2 but not grad psi_k);
  (ii) any weight's gauge flux int (d_k^2 chi) G(psi) is its own main term after one integration by parts (smallgen 10.2), so no weight beats the size of psi in tube
  methods. Lesson: in the decaying class the obstruction was the METHOD; the line-wise comparison with H = psi(2-e) avoids all fluxes.
- bounded non-decaying P: H H'' >= -3 Pi_k^+ (Pi_k bounded) admits every sublinear concave growth at line level (small20 6.2(iv) confirmed in the H variable).
- Bounded type-I eigenvalues do not bound the chart quantity Pi_k: eta(P'k,P'k) depends on the boost between the chart null vector and the eigenframe. So A_small
  alone gives no decay of Phi_k (the boost-hidden issue again).

## 4. Lean record (`anec-small-growth-ray`, root ray_bound)
Challenge /tmp/r2_703_chal.lean sha256 fc5c8e883218466f3d3d780446d3615ef5f64d4c77585e90c8558893b0d897e4 (draft d-2ffd0159); proof /tmp/r2_703_proof.lean (sha 6f68057f, 124 lines).
theorem ray_bound (f f1 f2 : R -> R) (G p : R) (hp : 2 < p) (hG : 0 <= G) (hf : forall t, HasDerivAt f (f1 t) t) (hf1 : forall t, HasDerivAt f1 (f2 t) t)
  (hlow : forall t, 0 <= t -> -G * (1 + t) ^ (-p) <= f2 t) (hsub : forall eps > 0, exists T, forall t >= T, f t <= eps * t) :
  forall t, 0 <= t -> f t <= f 0 + G / ((p - 1) * (p - 2))
Certifies: the 1-D comparison step of Theorem RAY. NOT certified: Theorem N (two-party sympy), the ray identity and P' decomposition (sympy, /tmp/r2_703_a.py),
the 4-D estimates of sec. 2 and the reduction of o(r^gamma) to hsub (hand), the ANEC line formula (hand).
Vacuity checks: hypotheses satisfiable (constant f); hsub is necessary (f = t, f'' = 0, G = 0 breaks the conclusion); p > 2 keeps the constant finite.
Status: **AuditK SOUND (K25)**, locked sha fc5c8e88; submit accepted (propext, Classical.choice, Quot.sound); **plain verify id 327 ACCEPTED exit 0** (nanoda, lean-default);
sol sha 6f68057f = /tmp/r2_703_proof.lean. AuditK may still run a final-source check and a paranoid verify. The e-weighted identity row was not audited; nothing depends on it.

## 5. Handover / open after #703
- Closed: Gen's U1_gamma class (power derivative bounds) for every gamma < 2/3, which covers the whole completeness window gamma <= 1/2, for every (a,b). This is MC TRUE because the class has no NEC member.
- OPEN: proper U1 with bounded but NON-decaying P (small20 U1_gamma^P, Main's (B)) and K_+ = inf. Exact need: on every ray where psi -> inf, int sigma Phi_k^+ d sigma = inf,
  i.e. Pi_k = (3e/2) eta(Pk,k) + b eta(P'k,P'k) must stay >~ sigma^(gamma-2) on average: anomaly-scale curvature out to infinity. The line level allows this (H H'' >= -3 Pi_k^+).
  A violator therefore needs a 4-D construction. By the ANEC line formula, any such NEC member that is non-constant on a line where psi psi' -> 0 is a violator.
- Possible routes: (a) a 4-D incompatibility between the non-decaying positive forcing Pi_k^+ on ascending rays and LOG's descending-ray bound; (b) a numerical
  log-periodic 4-D member extending small20's line data (b < 0, type I pump, P'k timelike for every null k requires the eigenframe timelike eigenvalue to dominate).

## 6. Task #754 (SMALL-GROWTH3, Growth2; auditor AuditL2) — exact u-form, null-divergence pump, routes (a)/(b)
### 6.0 Verdict
| statement | level |
|---|---|
| **Theorem U (exact, every member, every (a,b), 1+e > 0)**: with **u := psi (1+e)^(-1/2)** (the exact completion of H/2 = psi(1 - e/2)), (2+2e)psi_kk - 2psi_k e_k - psi e_kk = **2(1+e)^(3/2) u_kk - (3/2) psi e_k^2/(1+e)**; so by Theorem N **psi E_kk = 2(1+e)^(3/2) u_kk - (3/2) psi e_k^2/(1+e) + (b/psi) eta(P'k,P'k)**. Weighted form: psi^3(1+e)^-3 [a-part] = d_k^2(u^4/2) - 6u^2 u_k^2 - (3/2) psi^4 (1+e)^-4 e_k^2 (the weight psi^3(1+e)^-3 is the one e-weight whose line flux is exact). **The a-anomaly never forces**: the term 3e psi_kk of sec. 0's Phi_k is an artefact of the linearised H; it is a pure cost (coercive e_k^2) | VERIFIED r2_754_a.py (sympy, residual 0, mutation 3/2 -> 1 detected); **AuditL2 PASS K28** (own sympy, both forms, planted mutation caught) |
| **Theorem D (pump structure)**: **eta(P'k,P'k) = 4 psi^2 D_k + 4 N psi psi_kk = sum_A P_kA^2 - P_kk (tr_perp P - R/3)**, D_k := sum_A psi_kA^2 - psi_kk Lap_perp psi = **d_A(psi_k psi_kA) - d_k(psi_k Lap_perp psi)** (screen-independent; an exact null divergence; P_kA = eta(Pk,e_A), P_kk = 2 psi psi_kk). Hence psi E_kk = (2 + 2e - 2b(tr_perp P - R/3)) psi_kk - 2psi_k e_k - psi e_kk + (b/psi) sum_A P_kA^2 (any screen): for **b < 0** the only pump is the coefficient shift -2b(tr_perp P - R/3) (exact form of Lemma P's synchronised real-eigenvalue pump; adapted screen P_kA = 0); for **b > 0**, (b/psi) sum P_kA^2 >= 0 is a free pump from the k-screen shear of Ricci. N enters only through tr_perp P: large N alone never pumps (Moebius profiles are flat) | VERIFIED r2_754_a.py (own Christoffels/Ricci of psi^-2 eta, generic psi(x0..x3): R, P, R_kk, pump identity, divergence form, screen independence all residual 0; mutations 4N -> 3N and one-vector screen detected); **AuditL2 PASS K28** (hand: P' = 2psi(H - box psi/2) + N Id, null-frame expansion) |
| **Theorem U-LINE (sharpens small16 Theorem C: \|a\|\|R\| <= 3/4 -> every \|a\|\|R\| <= c < 3)**: complete null line, 1 + e >= kappa^2 > 0 on it, NEC along k, b eta(P'k,P'k) <= 0 on it => psi_k == 0 and e_k == 0 on it. Proof: Theorem U gives u'' >= (3/4) psi e'^2 (1+e)^(-5/2) >= beta w^2 (w = sqrt(psi) e', beta = (3/4) sup(1+e)^(-5/2)), psi >= kappa u; kernel; then psi = u sqrt(1+e) is constant | **FORMAL `anec-small-u-line`** (root u_line_rigid; AuditL2 SOUND K28; submit accepted std axioms; **plain id 345 ACCEPTED exit 0; paranoid id 346 ACCEPTED exit 0, 6 kernels; TERMINAL, AuditL2 K29**) + hand bridge |
| **Corollary U-0 (rung beta = 0)**: MC[T_anom a 0, \|a\|\|R\| <= c and A_complete] is TRUE, rigid (flat), for **every c < 3**, every member, no growth/decay/geometry hypothesis (Theorem C: c <= 3/4). Also small16's Corollary C (b eta(P'k_i,P'k_i) <= 0 on the lines of four independent null directions) for every c < 3 | hand on U-LINE (pump = 0 at b = 0; NEC and completeness on every null line => d psi = 0); **AuditL2 PASS K30** (kappa^2 = 1 - c/3) |
| **U-RAY (sharpens Theorem RAY / violator template of sec. 0)**: on a ray with 1+e >= kappa^2, NEC gives u'' >= -Phi_b, **Phi_b := (b/psi) eta(P'k,P'k) / (2(1+e)^(3/2))**. A proper U1 NEC member needs, on every ray where psi -> inf, int sigma Phi_b^+ = inf: the b-pump ALONE must bend every ascending ray; by Theorem D it is a null divergence (b < 0: a sign-synchronised coefficient shift; b > 0: k-screen shear) | hand on Theorems U, D and Lemma RAY (FORMAL) |
| **Identity I_H (= small5 item 2 identity (1), Theorem B's weighted NEC identity, re-derived in null-frame form; NOT new)**: psi^3 psi E_kk = d_k Phi_k + d_A S^A + K_H psi^2 psi_k^2, Phi_k = d_k f + 6e psi^3 psi_k - 4b psi^4 psi_k Lap_perp psi + 4bN psi^3 psi_k + 4b psi^3 psi_l psi_k^2 (f = psi^4(1/2 - e)), S^A = 4b psi^4 psi_k psi_kA - 12b psi^3 psi_A psi_k^2, **K_H = -6(1+e) - 12bN + 4b psi psi_kl - 12b psi_k psi_l + 36b\|grad_perp psi\|^2 + 28b psi Lap_perp psi** (chart null frame k = (1,n), l = (1,-n)/2); K_H = -(6f - 4bB) with small5's B = 7psi Lap_perp psi + 6h + 3qv + psi psi_us (match checked by hand), so under A_bdd'-type frame smallness K_H <= -6 + 6c. What Theorem B cannot do for unbounded psi: its Liouville step needs U = psi^4 f bounded (gauge term) and F <= psi^2 D bounded (transverse absorption). Screen average with weight rho: d_A S^A gives exactly 2b int (Lap_perp rho) psi^4 psi_k^2 + 20b int (grad_perp rho . grad_perp psi) psi^3 psi_k^2 (Theorem I's V-rewrite coefficients) | VERIFIED r2_754_c.py (sympy, generic psi(t,x,y,z), e independent, residual 0; mutation 36 -> 35 detected); screen-average identity of 6.2 VERIFIED r2_754_b.py; AuditL2 K30: consistent (own code, frame k = d_t + d_z, exact at two random points) |
| **MC on a line (exact, hand)**: on a complete null line with integrable T_kk (T(k_aff,k_aff) d lambda = 2 psi psi'' d sigma, psi psi'' in L^1), completeness forces int psi'^2 < inf, psi psi' -> 0 and psi = o(\|sigma\|^(1/2)) at both ends, so **ANEC = -2 int psi'^2 <= 0, = 0 iff psi is constant on the line**. Hence MC fails on a member iff it has a complete (eta-null, hence achronal) line with integrable focusing on which psi is non-constant; lines with non-integrable focusing are MC-vacuous (sharpens the sec. 0 row 'ANEC on any null line': psi psi' -> 0 is automatic) | hand (6.1); **AuditL2 PASS K30** (independent Riccati check in the affine parameter) |
| **route (a)** (4-D incompatibility between forcing on ascending rays and LOG's descending-ray bound) | **not closed; reduced.** With bounded P, LOG-2 already gives n -> 0 and \|N\| <= Lam_1 (GB_prop (iii)); LOG plays no further role. The whole 4-D content is Theorem D: the forcing is a null divergence whose screen average is O(c) psi^2 psi_k^2 + d_k(...) + transverse fluxes (6.2). Pointwise, a trade between the scalaron flux d_k^2 <psi^4 e> (e-free weight psi^3) and 12b psi^4 (1+e)^-4 e_A psi_k psi_kA (u-weight); in weak dyadic form on light cones (6.4) the scalaron flux is harmless and the residual obstruction is (B1) transferring completeness from cone averages to single lines (near-linear upper branch) and (B2) chart-frame (boost) coefficients | hand (6.2, 6.4) |
| **route (b)** (numerical log-periodic 4-D member) | **not built; obstruction at the two-scale level** (hand, not a theorem for general members): the gap class is automatically scale-separated; the psi^3-weighted cell average gives a coarse background with psi_bar'' >= -O(c^2) psi_bar/sigma^2 along every null line, hence (Euler comparison + completeness) growth O(sigma^(O(c^2))), inside U1_gamma^P (gamma < 1/7) for small c (6.3). small20's line data cannot be extended: its pump has a non-zero line mean, the 4-D b-pump is a null divergence | hand (6.3) |
| literal R1 gap (U1, bounded non-decaying P; K_+ = inf) | **OPEN** (sharpened: only the b-pump; program and blocker in 6.4) |

### 6.1 Proofs (hand)
**Theorem U.** Direct expansion of u = psi(1+e)^(-1/2): 2(1+e)^(3/2) u'' = (2+2e)psi'' - 2psi'e' - psi e'' + (3/2)psi e'^2/(1+e). Weighted form: d_k^2(u^4/2) = 2u^3 u_kk + 6u^2 u_k^2 and
u^3 = psi^3(1+e)^(-3/2). Combine with Theorem N (two-party VERIFIED, small16). Bridge condition for every use: **1 + e >= kappa^2 > 0** (A_small: \|a\|\|R\| <= c < 3 gives kappa^2 = 1 - c/3).
**Theorem D.** P' = Q + N Id, Q = 2psi H - psi(box psi) Id (sec. 0 row 1). Null frame (k, l, e_A), eta(k,l) = -1: eta(Qk,Qk) = 4psi^2[eta^-1(dpsi_k,dpsi_k) - box psi psi_kk]
= 4psi^2[sum psi_kA^2 - 2psi_kk psi_kl - psi_kk(-2psi_kl + Lap_perp psi)] = 4psi^2 D_k; cross term 2N eta(Qk,k) = 4N psi psi_kk. Divergence form by commuting flat derivatives. P-form: Pk = -P_kl k - P_kk l + P_kA e_A,
R = -2P_kl + tr_perp P. Screen change e_A -> e_A + alpha_A k leaves D_k invariant (checked symbolically).
**U-LINE bridge.** NEC and b eta(P'k,P'k) <= 0 in Theorem U give 2(1+e)^(3/2) u'' >= (3/2) psi e'^2/(1+e). Along x0 + t k: u, u' = u1, u'' = u2 (psi in C^4), w = sqrt(psi) e', psi >= kappa u,
completeness of the g-geodesic <=> int psi^-2 dt = inf on both half-lines (affine parameter d lambda = psi^-2 dt). Kernel conclusion u' == 0, w == 0 => e' == 0 => psi = u sqrt(1+e) constant.
**MC on a line.** If psi psi'' in L^1(R) then psi psi'(X) - int_0^X psi'^2 converges. If int psi'^2 = inf: psi psi' >= Q/2 eventually (Q = int_0^X psi'^2), so Q' = psi'^2 >= Q^2/(4psi^2),
psi^-2 <= 4Q'/Q^2 integrable: incomplete. So psi' in L^2, psi = o(X^(1/2)), and L = lim psi psi' is finite; L > 0 gives psi^2 >= L X/2, L < 0 gives psi^2 -> -inf: L = 0. Same at -inf.

### 6.2 Route (a): what the 4-D structure gives, and where it stops
Average NEC x psi^3 over the screen with a weight rho(y) (null hyperplane, k fixed). Theorem D: 4b<psi^4 D_k> = 12b<Lap_perp(psi^2) psi^2 psi_k^2> - 4b d_k<psi^4 psi_k Lap_perp psi> + flux(grad rho):
the forcing has no screen mean beyond O(c) psi^2 psi_k^2 (chart-frame coefficient), a d_k-derivative and transverse fluxes 2b int (Lap_perp rho) psi^4 psi_k^2 + 16b int (grad_perp rho . grad_perp psi) psi^3 psi_k^2,
small iff the screen width exceeds sqrt\|b\| psi and \|b\| psi \|grad psi\|. The a-part: Theorem I's -6(1+e) psi^2 psi_k^2 and the scalaron flux d_k^2 <psi^4 e>. The scalaron flux is LINEAR in e
(O(c), not decaying) and survives every e-free weight (psi^3 is the unique one, smallgen 1(C)). The u-weight removes it exactly (Theorem U), but then the screen integration by parts of the b-pump
produces 12b psi^4 (1+e)^-4 e_A psi_k psi_kA: e_A (screen gradient of e) is not controlled by the NEC bonus (which gives e_k for the same k only). Summing NEC over several null directions controls
\|de\|_E^2 but brings chart-frame quantities \|b\|\|D psi\|_E^2 (LOG-1 bound grows like ln psi). LOG adds nothing once P is bounded; for K_+ = inf, Theorem D shows positive focusing does not pump (b < 0) and large N does not pump (it enters only via tr_perp P).

### 6.3 Route (b): two-scale level
(i) Scale separation (hand): curvature \|P\| at a point with psi ~ r^gamma lives on chart scales lambda <= psi/\|P\|^(1/2) (relative amplitude <= 1); if \|P\| >> r^(2gamma-2) (the U1-RAY class), lambda << r.
(ii) Cell average with weight psi^3 (Theorem I form; fast structure periodic or almost periodic in lambda-cells, slow modulation on scale sigma): with psi = psi_bar + psi~, the d_k-total derivatives of fast
quantities and the b-divergence average out; on-shell ripples (forced at O(1): linear NEC terms 2 d_k^2[(1 + a psi_bar^2 box) psi~] must vanish) contribute -(6 - O(c)) psi_bar^2 <psi~_k^2> (smallgen's
E^(2) = d_k^2 S - 6h_k^2 + 4b div(h_k grad h_k) is the constant-background case). Slow-flux corrections are <= C c psi_bar^3 \|psi~_k\| / sigma <= 6 psi_bar^2 psi~_k^2 + (C^2 c^2/24) psi_bar^4/sigma^2 (AM-GM).
Result: **psi_bar'' >= -eps psi_bar/sigma^2, eps = O(c^2)**, along every null line. (iii) Euler comparison (hand, **AuditL2 PASS K30**; eps <= 1/4, and eps < 1/4 for alpha_+ > 1/2): Z > 0, Z'' >= -eps Z/sigma^2 on [s0, inf), alpha_+- = (1 +- (1-4eps)^(1/2))/2:
V = Z phi' - Z' phi (phi = sigma^alpha_-) is non-increasing; V < 0 somewhere => Z >= c sigma^alpha_+ (alpha_+ > 1/2: int psi^-2 < inf, incomplete, since in the two-scale class psi = psi_bar(1 + O(c))
pointwise); else Z/phi non-increasing, Z = O(sigma^alpha_-), alpha_- ~ eps.
(iv) With alpha_- < 1/7, U1_gamma^P (small20 6.1; bounded P, proper) gives flat. So no scale-separated violator for small c; route (b) is closed as a construction strategy (INFERENCE: the two-scale ansatz is
not proved for general members; the O(lambda/sigma) bookkeeping in (ii) is by hand). Numerics not run: no ansatz survives (ii).

### 6.4 Program for a proof of the frame-small unbounded class, and the blocker
Light-cone averaging: Z_x0(sigma) := (avg over n in S^2 of psi(x0 + sigma(1,n))^4)^(1/4). d/dsigma commutes exactly with the sphere average (each generator is a straight null line with its own NEC);
the screen of each generator is tangent to the sphere, so the screen divergence integrates to zero over the closed sphere up to O(1/sigma) geometric terms, which C-S turns into Euler-type errors
c^2 psi^4/sigma^2 under frame smallness (\|b\|(psi\|D^2 psi\|_E + \|D psi\|_E^2) <= c). Coarse convexity: (avg psi^4)'^2 <= 16 avg psi^4 avg psi^2 psi_k^2 turns the gauge term into the main term
of a convexity ODE ((avg psi^4)^(1/4 + O(c)) convex), instead of an error against the bulk (the reason Gen's tube count stops at gamma < 1/7). Then 6.3 (iii)-(iv).
Cone identity (hand, on Theorem I_H): for S^A = W.e_A, (d_A S^A)_frozen = div_S(Pi W) - (1/sigma) sum_A e_A.delta_k W[e_A] + (2/sigma) W.n; the one term without a psi_k factor,
(4b/sigma) psi^4 psi_A psi_kA, equals (2b/sigma) d_k(psi^4 \|grad_perp psi\|^2) - (8b/sigma) psi^3 psi_k \|grad_perp psi\|^2, so every geometric term is C-S-able into c^2 psi^4/sigma^2 or is a
d_sigma-derivative J' with \|J\| <= C c (avg psi^3\|psi_k\| + avg psi^4/sigma) (\|b\|\|psi_l\|\|psi_k\| <= c bounds the last flux of Phi_k). The 1-D system: G = avg f, G'' + J' >= kappa B - eps0 F0/sigma^2,
F0 = avg psi^4/2, F0'^2 <= 8 F0 B, \|G - F0\| <= (2c/3) F0, kappa = 6 - O(c), eps0 = O(c^2). In weak form on dyadic blocks the scalaron flux is absorbed exactly by G (no F1'' remains); the C-S
step sees G only through F0, a relative O(c) defect per dyadic block, i.e. an Euler-type dichotomy with eps = O(c) (hand, not written out). **Two blockers remain**: (B1) the upper branch: the
dichotomy leaves avg psi^4 ~ sigma^(4 - O(c)) (near-linear psi on part of each cone sphere); completeness is a statement on individual generators and does not transfer to sphere averages
(Jensen goes the wrong way; generators may dip to psi ~ m at cost O(1) per dip under bounded u u''), so this branch is not excluded. Generator-level try (hand): frame smallness bounds the
pump, u u'' >= -C1 with C1 = O(c^2/\|b\|); an ascending generator at height s sigma keeps slope >= v/2 only until ln(sigma/sigma1) ~ v s/C1, then may turn and dip: completeness survives through
exponentially long excursions, so near-straightness alone does not exclude (B1). The cone average cannot turn around (once V = Z phi' - Z' phi < 0 it stays negative: Z >= c sigma^alpha_+
for ever), so null-blocking hole shells at sparse log-scales (radial log-sawtooth) are excluded; the remaining (B1) template is 'moving holes': at every radius a positive fraction of each cone
sphere is high while every generator dips infinitely often; (B2) literal A_small: K_H and the transverse fluxes use
chart-frame components (boost-hidden), bounded only under frame smallness. Lesson: the size of psi and the scalaron flux are not the obstruction (C-S and weak form absorb them); the obstruction is
transferring completeness from averages to lines (B1) and the boost (B2).

### 6.5 Lean record (`anec-small-u-line`, root u_line_rigid)
Challenge sha256 465d6d68836d8ffa7e0b7e89c5d1267fe0e60e0201a9b21430679e92c62c05f7 (draft d-ca7ff114, AuditL2 SOUND K28); proof sha256 01d7a812... (164 lines; ledger src/Main.lean).
theorem u_line_rigid (u u1 u2 psi w : R -> R) (kappa beta : R) (hkappa : 0 < kappa) (hbeta : 0 < beta) (hu : forall t, HasDerivAt u (u1 t) t) (hu1 : forall t, HasDerivAt u1 (u2 t) t)
  (hpos : forall t, 0 < u t) (hpsi_cont : Continuous psi) (hpsi : forall t, kappa * u t <= psi t) (hconv : forall t, beta * w t ^ 2 <= u2 t)
  (hcomp_fut : not IntegrableOn (fun t => (psi t ^ 2)^-1) (Ici 0)) (hcomp_past : not IntegrableOn (fun t => (psi t ^ 2)^-1) (Iic 0)) : (forall t, u1 t = 0) and (forall t, w t = 0)
Certifies: the 1-D step of U-LINE (convexity + completeness => constancy). NOT certified: Theorem N (two-party sympy), Theorems U and D (sympy, AuditL2 own code), the bridge (hand).
Vacuity: constant data satisfy all hypotheses (Lean example); dropping one completeness side admits u = psi = e^t; dropping psi >= kappa u admits u = 1 + t^2, psi = 1.
Status: submit accepted (propext, Classical.choice, Quot.sound); **plain verify id 345 ACCEPTED exit 0; paranoid id 346 ACCEPTED exit 0 (6 kernels); final source check PASS: TERMINAL (AuditL2 K29)**. Scripts: r2_754_a.py (Theorems U, D), r2_754_b.py (screen average), r2_754_c.py (Theorem I_H).

### 6.6 Handover / open after #754
- Closed here: Theorem U, Theorem D (VERIFIED, PASS K28), U-LINE (FORMAL), rung beta = 0 for every c < 3, exact MC-on-a-line criterion.
- OPEN: literal R1 for proper U1 with bounded non-decaying P, and K_+ = inf. Sharpened need: on every ascending ray int sigma Phi_b^+ = inf with Phi_b the b-pump alone (a null divergence).
- Next: (1) exclude the upper branch (B1) of 6.4 under frame smallness: e.g. a Harnack inequality along generators from u u'' >= -C (U-RAY with frame-small pump) plus the gradient bound, or a
  completeness-weighted average (weight psi^-2 in the sphere average) that keeps an exact identity; (2) write out the dyadic Euler dichotomy as a Lean kernel (Z'' >= -eps Z/s^2, Z > 0:
  Z >= c s^alpha_+ eventually or Z = O(s^alpha_-)); (3) literal A_small (B2): replace K_H's chart-frame coefficients by eta-invariant ones (Theorem I's K uses only R, N, but its V has an
  l-component, so it needs 4-D regions, where the gauge flux returns).

## 7. Task #852 (SMALL-GROWTH4, Growth2; auditor AuditL2) — blocker B1 (moving holes), then B2
### 7.0 Verdict (B1)
| statement | level |
|---|---|
| **Good-line reformulation of MC (proper U1)**: call a null line GOOD if T_kk is integrable on it (psi psi'' in L^1(d sigma)). For a proper U1 member (psi -> inf at chart infinity) with NEC and A_complete: **MC fails iff the member has a good line** (proper => psi non-constant on every line; MC on a line gives ANEC = -2 int psi'^2 < 0; eta-null lines are achronal). On a good line psi' in L^2, psi psi' -> 0, psi = o(\|sigma\|^(1/2)). So B1 (rigidity) and MC separate: a member all of whose lines are bad is MC-vacuous, however its holes move. Convention used: MC (decisions item 8) tests only lines along which T_kk is integrable | hand on FORMAL `anec-line-good` (7.3, TERMINAL); **AuditL2 PASS K33** |
| **Lemma W (peak width, frame-small members)**: \|b\|(psi\|D^2 psi\|_E + \|D psi\|_E^2) <= c, 1+e >= kappa^2. Along every null line u'' >= -K/u, K = C0 c^2/(\|b\| kappa^4) (Theorem U + \|P'\|_E <= C0'(psi\|D^2 psi\|_E + \|D psi\|_E^2)). Hence at a local max u = H: u >= H/2 on \|sigma - sigma_max\| <= H/(2K)^(1/2); ascent energy u'^2/2 + K ln u is non-decreasing while u' >= 0 (a slope v at height u0 lifts the line to u0 e^(v^2/2K)). Concave turns cost log-scale length, convex turns are free | hand (two lines on Theorem U, PASS K28); **AuditL2 PASS K33** |
| **moving-holes template, exact form (proper U1, frame-small)**: holes are not at psi ~ m but at heights h_j -> inf; a dip with bottom height h contributes >= (\|b\|/c)^(1/2)/(2h) to int psi^-2 (frame smallness: \|psi''\| <= 2c/(\|b\| psi), so psi <= 2h on a bottom interval of half-width >= h(\|b\|/c)^(1/2)), so dips with sum 1/h_j = inf make a line complete at no cost (completeness is cheap; it obstructs nothing by itself); peaks H_j need half-width >= H_j/(2K)^(1/2) (Lemma W). Upper-branch lines (H_j ~ sigma_j at geometric spacing) have int psi'^2 >= sum H_j^2/(4 l_j) = inf: **they are bad lines (MC-vacuous)** | hand; the bad-line step **AuditL2 PASS K33**; template bookkeeping not audited |
| **radial hole shells about ANY point are excluded** (static spherical shells, light-cone shells): if the cone sphere S(x0, sigma) is mostly low at a sequence sigma_j -> inf, the cone average leaves the upper branch, which the Euler Wronskian forbids (Z >= c sigma^alpha_+ for all sigma after the first negative V) | hand on 6.3(iii) (PASS K30) + 6.4 (program, not audited) |
| **static realisation of the template, no B2**: static wall lattices (psi ~ m + v dist(x, union of planes x_i = +-2^j), smoothed at scale ~ dist; NOT proper: sup psi = inf, holes at psi ~ m; proper variant: wall heights h_j -> inf with sum 1/h_j = inf) are A_complete (every spatial line crosses infinitely many walls; lines inside a wall family's directions see constant psi or cross another family) with linear sup-growth, and A_small with c ~ \|b\| v^2 (small5 (I2)); for static members literal A_small already implies frame smallness (pulse.md BG_s), so B2 is absent. NEC NOT checked. Consequence: the static window of verdict2 row 80 (1/6 <= beta <= 1/2) is too narrow: completeness does not cap static growth at 1/2 (walls), the open static class is growth exponents in [1/6, 1] | hand (A_complete, A_small); NEC: OPEN |
| B1 for rigidity | **OPEN** (the template is line-level and cone-average consistent; no 4-D incompatibility found) |
| B1 for MC | **reduced** to: a proper U1 NEC A_complete member with a GOOD line (psi' in L^2, psi -> inf both ends, psi = o(sigma^(1/2))); along it U-RAY needs int sigma Phi_b^+ = inf on both rays with \|P'\| ~ (ln sigma)^(1/2)/sigma for psi ~ ln sigma: curvature decaying like 1/r along the line (between U1-RAY's power class and bounded P) | hand |
| **B2 (boost-hidden coefficients)** | **reduced, OPEN.** Static and steadily moving members: absent (literal A_small => frame smallness, pulse.md BG_s). b < 0, every member: Lemma P (small16, FORMAL clause (A)) makes the pump frame-free at line level, (R): (2+2e)psi'' - 2psi'e' - psi e'' >= -4c'\|psi''\|; with e~ = e/(1-2c') and u~ = psi(1+e~)^(-1/2), on {psi'' < 0} this is (1-2c')[2(1+e~)^(3/2) u~'' - (3/2) psi e~'^2/(1+e~)] >= 0 (exact rescaling of Theorem U; needs c' < 1/2 and 1 + e~ > 0; **AuditL2 PASS K33**), so concave turns obey Lemma W with K = 0 in the sign-adapted variable. In the cone average the residue is the sign-synchronised term 4c' avg psi^3 \|psi_kk\|, which no divergence or C-S step controls (\|psi_kk\| is not a derivative). b > 0: the shear pump (b/psi) sum P_kA^2 >= 0 helps NEC and is unbounded under literal A_small (type IV / null dust); it enters the cone program only through K_H's chart-frame terms | hand on Lemma P (FORMAL) + Theorem U (PASS K28) |

### 7.1 Proofs (hand)
**Good-line reformulation.** (=>) MC is a statement about complete achronal null geodesics with integrable T_kk; eta-null lines are achronal (conformal causal structure) and complete by A_complete; integrable T_kk is
psi psi'' in L^1(d sigma); by line_anec ANEC = -2 int psi'^2, which is < 0 since psi -> inf at both ends of every line (proper). (<=) a violating line has integrable T_kk. Null geodesics of g are eta-null lines up to
reparametrisation, so no other lines exist.
**Lemma W.** Theorem U + NEC: 2(1+e)^(3/2) u'' >= -(b/psi) eta(P'k,P'k) >= -(\|b\|/psi)\|P'\|_E^2 \|k\|_E^2 and \|b\|\|P'\|_E <= C0' c; with psi >= kappa u: u'' >= -K/u. At a max (u' = 0, u = H), while u >= H/2:
u'' >= -2K/H, so u(sigma) >= H - (K/H)(sigma - sigma_max)^2, which stays >= H/2 for \|sigma - sigma_max\| <= H/(2K)^(1/2). Ascent energy: (u'^2/2 + K ln u)' = u'(u'' + K/u) >= 0 for u' >= 0.
**Upper-branch lines are bad.** If a line rises from h_j <= H_j/2 to H_j and falls back within chart length l_j, C-S gives int psi'^2 >= (H_j/2)^2/l_j per rise; H_j ~ sigma_j, l_j <= (lambda - 1) sigma_j: divergent sum.
**B2, b < 0.** -2psi'e' - psi e'' = (1 - 2c')(-2psi'e~' - psi e~''), 2 + 2e - 4c' = (2 - 4c')(1 + e~); then Theorem U with e~ in place of e (needs 1 + e~ > 0).

### 7.2 Dead ends (#852)
- Completeness as an obstruction: a dip with bottom h contributes >= (\|b\|/c)^(1/2)/(2h) to int psi^-2, so sum 1/h_j = inf suffices; holes can sit at heights -> inf; completeness never forces a line down.
- Sphere averages of psi^-2: Jensen gives only avg psi^-2 >= (avg psi^4)^(-1/2), the wrong direction for incompleteness of a single generator.
- The averaged static NEC (2 Delta psi >= anomaly terms, an approximate subharmonicity) is scale-invariant: the anomaly errors scale like the main term, so it excludes no lattice by size; only the direction-wise Lemma W does (broad peaks), which wall lattices satisfy by taking slopes ~ c.
- Lesson: B1 is a rigidity question, not an MC question; MC needs only a good line, and every line of the upper-branch template is bad.

### 7.3 Lean record (`anec-line-good`, root line_anec)
Challenge sha256 198c672753c16bde7a93420f3b0a9197c25180825851b098ffa5c129fbc45b6a (draft d-2ca2a054; **AuditL2 SOUND K31**); proof sha256 d102c13d... (291 lines; helpers key_tail, half_line; ledger src/Main.lean).
theorem line_anec (f f1 f2 : R -> R) (hf : forall t, HasDerivAt f (f1 t) t) (hf1 : forall t, HasDerivAt f1 (f2 t) t) (hf2 : Continuous f2) (hpos : forall t, 0 < f t)
  (hint : Integrable (fun t => f t * f2 t)) (hcf : not IntegrableOn (fun t => (f t ^ 2)^-1) (Ici 0)) (hcp : not IntegrableOn (fun t => (f t ^ 2)^-1) (Iic 0)) :
  Integrable (fun t => f1 t ^ 2) and (int f f2 = - int f1^2) and (int f f2 = 0 -> forall t, f1 t = 0)
Proof: F = f f1 has F' = f1^2 + f f2; key_tail: \|F\| >= delta on [X0, inf) => f^-2 = f1^2/F^2 <= F'/F^2 + \|f f2\|/delta^2, whose integral is bounded => f^-2 integrable (contradiction);
half_line: partial integrals of f1^2 unbounded => F -> +inf; bounded => F -> L, L != 0 excluded; past half by reflection t -> -t. Certifies: 'MC on a line' (sec. 6.0, PASS K30) as a 1-D theorem.
NOT certified: the bridge (T(k_aff,k_aff) d lambda = 2 psi psi'' d sigma, completeness = int psi^-2 = inf both ends, achronality of eta-null lines; hand, K30) and the good-line reformulation (hand).
Vacuity: constant data satisfy all hypotheses (Lean example); completeness is necessary (f = 1 for t <= 0, f = t for t >= 2: f f'' compactly supported, int f'^2 = inf).
Status: submit accepted (propext, Classical.choice, Quot.sound); **plain verify id 359 ACCEPTED exit 0; paranoid id 360 ACCEPTED exit 0 (6 kernels); final source PASS: TERMINAL (AuditL2 K32)**.

### 7.4 Handover / open after #852
- Closed here: good-line reformulation of MC for proper U1 (hand on FORMAL line_anec); Lemma W; template bookkeeping (completeness is cheap, upper-branch lines are bad, radial shells excluded);
  B2 reduced (absent for static and steadily moving members; for b < 0 frame-free at line level via Lemma P plus the e~ rescaling of Theorem U).
- OPEN for MC: a proper U1 NEC A_complete member under literal A_small with a GOOD line (psi' in L^2, psi -> inf at both ends, psi = o(sigma^(1/2))). The template's line data are known:
  psi ~ ln sigma needs a pump Phi_b ~ 1/sigma^2 along it, \|P'\| ~ (ln sigma/\|b\|)^(1/2)/sigma. Next: (1) a 4-D obstruction for good lines: e.g. Lemma W applied to lines PARALLEL
  to a good line (all complete, NEC): does a slowly growing good line force its parallel neighbours to be good, so that a null hyperplane of good lines carries a Theorem-B-type identity with
  bounded gauge term U = psi^4 f along it? (2) a construction: a static or null-translation-invariant member (B2-free, small17 class psi(u,x,y)) with one good line, by perturbing
  a flat region along a logarithmic profile; check NEC with AuditL2's own code.
- OPEN for rigidity: B1 (moving holes) and B2 in the cone program (sec. 6.4).

## 8. Task #861 (SMALL-GOODLINE, Growth2; auditor AuditL2) — good lines: hyperplane exclusion of slow good lines
### 8.0 Verdict
| statement | level |
|---|---|
| **Theorem GL (one slow line rigidifies its null hyperplane)**: g = psi^-2 eta, N a null hyperplane with generator k (chart null frame k = (1,n), l, screen e_A), NEC(k) on N, frame smallness on N: \|b\|(psi\|D^2 psi\|_E + \|D psi\|_E^2) <= c and \|a\|\|R\| <= c. If ONE k-line L0 in N has psi <= C0(1+\|sigma\|)^gamma with **gamma < 1/6**, then for c < c0(gamma) (explicit 8.1, c0 ~ kappa/(C1 2^(5+beta)), any beta in (6, 1/gamma)): **psi_k == 0 on all of N**. No global growth bound, no lower bound on psi, no completeness, no symmetry | hand bridge (8.1) on Identity I_H (VERIFIED r2_754_c.py, consistent K30), **AuditL2 PASS K34**; 1-D kernel FORMAL `anec-goodline-dyadic` (8.3) |
| **Corollary GL-MC (B2-free classes)**: every static or steadily moving member under literal A_small(c), c < c0(gamma) (literal A_small => frame smallness for these, pulse.md BG_s), and every frame-small member: a null line along which psi = O(\|sigma\|^gamma), gamma < 1/6, has psi constant on it (ANEC = 0). With anec-line-good: **an MC violator in these classes needs a good line with growth exponent in [1/6, 1/2)**: psi' in L^2, limsup ln psi/ln\|sigma\| >= 1/6, psi = o(\|sigma\|^(1/2)). The 7.4 template psi ~ ln sigma is EXCLUDED | hand on GL + FORMAL anec-line-good; **AuditL2 PASS K34** (conditional on pulse.md BG_s for 'literal A_small => frame smallness', not re-audited) |
| comparison | GL localises Pulse's BG_beta (static, GLOBAL growth r^beta, beta < 1/6) to the growth along ONE line, for every member with frame smallness on one null hyperplane; the exponent 1/6 is the same (cross-section >= psi for the b-flux, gauge flux ~ volume x psi^4 / T^2) |
| construction side (B2-free good line, growth in [1/6, 1/2)) | **not attempted beyond scaling**: a static good line needs a transverse shear pump psi_kA ~ 1/sigma with bounded gradient, i.e. log-oscillating transverse profiles of width W ~ (ln sigma)^(1/2) (8.2); NEC in every direction off the line is not controlled (the oscillation's psi_xx ~ \|Y\|/x^2 is linear in the profile, the pump quadratic). OPEN |

### 8.1 Proof of Theorem GL (hand)
Identity I_H (sec. 6.0, VERIFIED) uses only d_k and screen derivatives, so it lives on N (coordinates sigma, s in R^2). For omega >= 0 compactly supported on N:
0 <= int omega psi^4 E_kk = int omega_kk f - int omega_k psi^2 psi_k X + 2b int (Lap_perp omega) psi^4 psi_k^2 + 20b int omega_A psi_A psi^3 psi_k^2 + int omega K_H psi^2 psi_k^2,
with f = psi^4(1/2 - e), X = 6e psi - 4b psi^2 Lap_perp psi + 4bN psi + 4b psi psi_l psi_k (so \|X\| <= C c psi), S^A = 2b d_A(psi^4 psi_k^2) - 20b psi^3 psi_A psi_k^2 (rewrite of I_H's S^A; checked by hand).
Frame smallness: -K_H >= kappa := 6 - C c. Boxes B_j = {\|sigma\| <= T_j, \|s\| <= S_j} around L0, S_j = 2^j S_0, T_j = S_j^beta, beta in (6, 1/gamma); omega_j = zeta(sigma/T_j)^2 chi(s/S_j) = 1 on B_j,
supported in B_(j+1). psi_(j+1) := sup over B_(j+1) of psi <= C0 T_(j+1)^gamma + (c/\|b\|)^(1/2) S_(j+1) <= C S_(j+1) (beta gamma < 1; screen gradient bound). Terms:
(i) int omega_kk f <= (C/T_j^2) int_(B_(j+1)) psi^4 <= C S^2 T psi^4 / T^2 ~ S_j^(6 - beta); (ii) Cauchy-Schwarz with \|zeta'\| <= C zeta^(1/2): <= (kappa/2) int omega psi^2 psi_k^2 + C c^2 S^2 T psi^4/T^2;
(iii)+(iv) <= C(\|b\| psi_(j+1)^2/S_j^2 + (c\|b\|)^(1/2) psi_(j+1)/S_j) A_(j+1) <= C1 c A_(j+1) for j >= j0 (A_j := int_(B_j) psi^2 psi_k^2).
Hence a_j := A_(j+j0) obeys a_j <= theta a_(j+1) + G_j, theta = 2 C1 c/kappa, G_j <= C q^j, q = 2^(6 - beta) < 1; a priori a_j <= \|B\| psi^2 (2c/\|b\|) <= C r^j, r = 2^(4 + beta);
a is non-decreasing (nested boxes). Kernel (8.3): theta r < 1, i.e. c < kappa/(2 C1 2^(4+beta)), forces a == 0: psi_k = 0 on every B_j, hence on N.
Notes (AuditL2 K34): j0 depends on \|b\|, C0 and S0; psi_l, psi_kl and N enter K_H only as pointwise coefficients (bounded by frame smallness), there is no l-integration; b != 0 (b = 0 is U-LINE).
Corollary GL-MC: L0 is a k-line of the hyperplane N through it with generator k; psi_k == 0 on L0 means psi constant on L0.

### 8.2 Construction side: scaling of a static good line (hand, no member)
Good line = x-axis, psi(x,0,0) ~ g(x). Needed pump (b > 0): 4b psi sum_A psi_kA^2 >= -2 g'' ~ 2/x^2 for g ~ ln x. Shear from quadrature log-oscillations
psi ⊃ (eps W/omega)[Y(y/W) sin(omega ln x) + Y(z/W) cos(omega ln x)], Y(0) = 0, Y'(0) = A: on the axis sum psi_kA^2 = eps^2 A^2/x^2 (phase-free), psi_xx unaffected.
A_small: psi psi_yy ~ (ln x) eps/(omega W) <= c/\|b\| needs W ~ (ln x)^(1/2); pump needs eps >= W/(A (2b ln x)^(1/2)). Off the axis the oscillating term gives psi_xx = -(eps W/x^2) Y (omega sin + cos), linear in Y,
while the available pump is quadratic: NEC fails near the maxima of \|Y\| unless another source (e-terms) compensates; not resolved. By Corollary GL-MC this ln-template is in any case excluded;
a construction must have power growth >= sigma^(1/6) along the good line, where the required pump ~ sigma^(gamma-2) grows relative to the template.

### 8.3 Lean record (`anec-goodline-dyadic`, root dyadic_const)
Challenge sha256 f7d63a7bc516dbd136d7a3cecce7eb9027dbc74b800620be22fdac0b3223ab4e (draft d-bc2cd1bb; **AuditL2 SOUND K34**); proof sha256 7f2ff2db... (60 lines; ledger src/Main.lean).
theorem dyadic_const (a G : N -> R) (theta r q C : R) (h : 0 <= theta) (hr : 1 <= r) (hthr : theta * r < 1) (hq0 : 0 <= q) (hq : q < 1) (ha0 : forall j, 0 <= a j) (hmono : Monotone a)
  (hstep : forall j, a j <= theta * a (j+1) + G j) (hG : forall j, G j <= C * q ^ j) (hgrow : forall j, a j <= C * r ^ j) : forall j, a j = 0
Proof: induction a_j <= D q^j + C r^j (theta r)^n, D = C/(1 - theta q); n -> inf; monotonicity and q^m -> 0. Certifies the iteration step of Theorem GL. NOT certified: Identity I_H (sympy), the box estimates (hand, K34).
Vacuity: zero data (Lean example); theta r < 1, q < 1 and monotonicity are each necessary (counterexamples in the draft's checks).
Status: submit accepted (propext, Classical.choice, Quot.sound); **plain verify id 361 ACCEPTED exit 0; paranoid id 362 ACCEPTED exit 0 (6 kernels); final source PASS: TERMINAL (AuditL2 K35)**.

### 8.4 Handover / open after #861
- Closed: Theorem GL + Corollary GL-MC (PASS K34, kernel FORMAL): in frame-small members (static and steadily moving members under literal A_small) a null line with psi = O(\|sigma\|^gamma),
  gamma < 1/6, has psi constant; the ln-template is excluded.
- OPEN: good lines with growth exponent in [1/6, 1/2) (both sides: GL's box method stops at 1/6 for the same reason as BG_beta: cross-section >= psi, gauge ~ volume psi^4/T^2);
  and members without frame smallness (B2). Next: (1) a construction with power growth sigma^gamma, 1/6 <= gamma < 1/2, along the line in a B2-free class (the required pump
  sigma^(gamma-2) is relatively larger, so the off-line NEC problem of 8.2 gets harder); (2) an exclusion beyond 1/6 needs a gauge-flux cancellation (smallgen's lesson: any weight's
  gauge flux is its own main term) or a non-box geometry (e.g. light-cone boxes adapted to the line).

## 9. Task #862 (SMALL-SHEAR, Growth2; auditor AuditL2) — the shear pump does not exist in the static class
### 9.0 Verdict
| statement | level |
|---|---|
| **Theorem S (static NEC = one 3x3 matrix inequality)**: static psi(x,y,z), H = D^2 psi, N = \|grad psi\|^2, every (a,b): psi E_kk = n^T M n for k = (1,n), \|n\| = 1, with **M = (2+2e) H - (grad psi grad e^T + grad e grad psi^T) - psi D^2 e + H beta(H)**, **beta(H) = 4b(N - psi tr H) Id + 4b psi H** (commutes with H). Equivalently (matrix form of Theorem U) M = 2(1+e)^(3/2) D^2 u - (3/2) psi grad e grad e^T/(1+e) + H beta(H), u = psi(1+e)^(-1/2). Hence **NEC in every null direction <=> M >= 0 pointwise** (also for steadily moving members, after the boost) | VERIFIED r2_862_a.py (own Christoffels/Ricci of psi^-2 eta, static generic psi and independent e, Theorem N's pump from the full tensor: residual 0; mutation 4b psi H -> 3b psi H detected; [H, beta] = 0; matrix u-form residual 0); **AuditL2 PASS K36** (own full-tensor code, 8 cases, b = 5/3 and -7) |
| **Corollary S1 (no shear pump)**: static literal A_small(c) gives \|b\|\|2 psi mu_i\| <= 2c and \|b\| N <= 4c/3 (from \|b\|\|R/6 - N\| <= c and R = 6 psi Delta psi - 12N), so the eigenvalues of beta obey \|beta_i\| <= 64c/3 and Gamma := 2(1+e) Id + beta(H) > 0 for c < 1/11 (eigenvalues >= 2 - 2c/3 - 64c/3 = 2 - 22c). On an eigenvector v of H with eigenvalue mu: v^T M v = mu Gamma_v - 2 psi_v e_v - psi e_vv. **Every negative eigenvalue of D^2 psi must be paid by the scalaron (e_v, e_vv); the b-term never pays it.** The 8.2 shear construction fails not near the profile maxima but on the good line itself, in the eigen-direction of the negative eigenvalue that psi_xy^2 > psi_xx psi_yy creates | algebra on Theorem S; **AuditL2 PASS K36** |
| **Corollary S0 (static, R constant; in particular alpha = 0)**: e constant => M = H Gamma, Gamma > 0 commuting => NEC <=> D^2 psi >= 0; psi convex on every null line; with A_complete, u_line_rigid (u = psi, w = 0) gives psi constant on every line: **flat, every growth, no symmetry beyond staticity**, c < 1/11 | hand on Theorem S + FORMAL anec-small-u-line; **AuditL2 PASS K36** |
| static mechanism left (the only one): scalaron ripples. With psi = u (1+e)^(1/2) and H ~ (u/2) D^2 e: M ~ 2 D^2 u - (3/2) u grad e grad e^T + b u^3 D^2e (D^2e - Delta e Id) + 2buN D^2 e; pump eigenvalues -b u^3 eps_i(eps_j + eps_k) (eps = eigenvalues of D^2 e): b < 0 needs D^2 e semidefinite, b > 0 needs near-harmonic saddles. **The x-component of the pump is a divergence**: (D^2e)^2_xx - Delta e e_xx = div(e_x grad e_x) - d_x(e_x Delta e) | divergence identity: hand (two lines), consistent with Theorem D; AuditL2 K36 (typo grad e -> grad e_x fixed) |
| **scaling obstruction for the ripple route (hand, INFERENCE)**: ripple wavelength lambda, amplitude E <= c/3, \|b\| u^2 \|D^2 e\| <~ 4c. Without scale separation (lambda ~ sigma) the pump is <= 4cE u/sigma^2 <= (4/3)c^2 u/sigma^2 < gamma(1-gamma) u/sigma^2 for gamma >= 1/6 unless c >~ 0.3. With separation the divergence cancels the cell average up to O(lambda/sigma), leaving a net coarse pump <~ (4/9) c u/sigma^2, against a coarse penalty (3/2)u<e_x^2> > 0: coarse u'' >= -O(c) u/sigma^2, Euler exponent O(c) < 1/6 for small c, then GL. So **for small c no static e-ripple member has a good line of exponent >= 1/6** at the two-scale level | hand; not a theorem (two-scale bookkeeping, as 6.3) |
| construction (static or psi(u,x,y)) with a good line, growth in [1/6, 1/2) | **not found.** The b-shear route is dead (S1, exact); the e-ripple route is obstructed at the scaling level for c < ~0.3. psi(u,x,y) class: not attempted (not B2-free under literal A_small) |

### 9.1 Proofs (hand)
**Theorem S.** Static k = (1,n): psi_k = n.grad psi, psi_kk = n^T H n, screen e_A = (0, e_A), e_A perp n, so sum_A psi_kA^2 = \|Hn\|^2 - (n^T H n)^2 and Lap_perp psi = tr H - n^T H n; Theorem D gives
D_k = n^T (H^2 - (tr H) H) n and (b/psi) eta(P'k,P'k) = n^T [4b psi (H^2 - tr H H) + 4bN H] n = n^T H beta(H) n. The e-part of Theorem N is n^T[(2+2e)H - sym(grad psi grad e^T) - psi D^2 e] n;
its matrix u-form is the polarisation of Theorem U (an identity on every line). psi E_kk is quadratic in n and invariant under k -> -k, so NEC for all null k <=> M >= 0.
**S1.** Static P is block-diagonal: lam_0 = R/6 - N (time), lam_i = 2 psi mu_i + lam_0. \|b\|\|lam_i - lam_0\| <= 2c gives \|b psi mu_i\| <= c; R/6 - N = psi Delta psi - 3N gives 3\|b\|N <= c + 3c.
beta has eigenvalues beta_i = 4b(N - psi sum mu + psi mu_i), \|beta_i\| <= 16c/3 + 12c + 4c = 64c/3; 2(1+e) >= 2 - 2c/3.
**S0.** grad e = 0, D^2 e = 0: M = H Gamma with Gamma > 0 commuting with H: M >= 0 <=> every mu_i >= 0. On a null line psi'' = n^T H n >= 0; A_complete = int psi^-2 = inf at both ends;
u_line_rigid with u = psi, w = 0, kappa = 1 (any beta > 0) gives psi' == 0 on every line, so psi is constant.

### 9.2 Handover / open after #862
- Closed (PASS K36): Theorem S (static NEC as M >= 0), S1 (no b-shear pump; every negative Hessian eigenvalue must be paid by the scalaron), S0 (static with constant R, alpha = 0 included: flat for every growth).
- Construction: NOT found. The b-shear route of 8.2 is dead by S1. The only static mechanism left is the scalaron ripple, which works through the sign of D^2 e (b < 0 needs D^2 e semidefinite, b > 0 needs near-harmonic saddles) and whose x-pump is a divergence. At the scaling level it is obstructed for c < ~0.3 (INFERENCE, 9.0 last rows).
- Next: (1) make the ripple obstruction a theorem in the static class. With S, the static problem is M >= 0 on R^3: average M's u-form over transverse discs with weight psi^3, use the divergence form of the
  pump, and compare with GL's box estimate. The goal is a coarse Euler inequality u'' >= -O(c) u/sigma^2 along lines, then GL. (2) A construction would need c >~ 0.3 (non-separated ripples), which is outside small c.

## 10. Task #863 (SMALL-RIPPLE, Growth2; auditor AuditL2) — static class: reduction of R1 to one weak Riccati lemma
### 10.0 Verdict
| statement | level |
|---|---|
| **Lemma L (static bounds)**: literal A_small(c) on a static member gives \|b\| N <= 4c/3 (Lipschitz: \|grad psi\| <= G := (4c/(3\|b\|))^(1/2)) and \|b\| psi \|\|D^2 psi\|\| <= c | hand (9.1 S1) |
| **Lemma E (scalaron gradients are controlled)**: M >= 0 (Theorem S) gives, in every direction n, (3/2) psi e_n^2/(1+e) <= 2(1+e)^(3/2) u_nn + (64c/3)(c/(\|b\| psi)), and in trace form \|grad e\|^2 <= (4/3)(1+e)^(5/2) Delta u/psi + (64c^2)(1+e)/(\|b\| psi^2) | hand on Theorem S (PASS K36) |
| **Proposition W (static, one direction n, transverse average, pointwise in sigma)**: sigma = n.x, s in R^2, Theta(s) = (1 + \|s\|^2/S^2)^(-4), F0 = (1/2) int Theta psi^4 ds, G = int Theta psi^4 (1/2 - e) ds, B = int Theta psi^2 psi_sigma^2 ds, J = int Theta psi^2 psi_sigma X ds (X of 8.1). On every sigma-range where S >= A \|b\|^(1/2) sup_s-line psi(sigma, 0) (A absolute): **G'' + J' >= (kappa - 1) B, kappa = 6 - 132c**; \|G - F0\| <= (2c/3) F0; \|J\| <= 18c (2 F0 B)^(1/2); **B >= F0'^2/(8 F0)** | hand on Identity I_H (VERIFIED, K30/K34) with static K_H (psi_l = -psi_n/2, psi_kl = -psi_nn/2), transverse absorption with polynomial Theta (8.1 style) |
| **Lemma T (scale separation)**: the absorption width S = A\|b\|^(1/2) Lambda and the Lipschitz scale Lambda/G differ by the factor A (4c/3)^(1/2): inside the averaging disc psi = psi(sigma,0) +- A(4c/3)^(1/2) Lambda. **Moving holes cannot hide inside the averaging disc**: F0^(1/4) = (pi S^2/6)^(1/4)(psi(sigma,0) +- C c^(1/2) Lambda) | hand (one line) |
| **heuristic dichotomy** (if W held with G = F0): v = ln F0^(1/4), omega = sigma v' obeys omega' sigma >= omega - (7/4) omega^2 - O(c): local exponent either <= O(c) for ever or >= 4/7 - O(c) for ever (then int psi^-2 < inf). Exponent O(c) + GL (8, gamma < 1/6) => psi_n == 0 for every n => flat | hand, conditional |
| **the exact remaining gap** | W has G (with the scalaron term psi^4 e) where the C-S bound needs F0: G' - F0' = -int Theta (4 psi^3 psi_sigma e + psi^4 e_sigma) contains e_sigma. In weak form this is harmless (int phi'' F1 <= (2c/3) int \|phi''\| F0), so W holds weakly with F0 and errors eps int (\|phi''\| + phi'^2/phi) F0, eps = O(c). **Missing**: (R) a weak Riccati comparison lemma turning this weak inequality on T-dependent windows (S_T tracks sup psi on [0, 2T]) into the exponent dichotomy. Lemma E bounds e_sigma by u_sigmasigma, which may allow a pointwise system instead | OPEN |
| static R1 for small c, growth exponents in [1/6, 1] | **OPEN, reduced to (R)**; the ingredients W, T, E, GL are in place |

### 10.1 Derivation of W (hand)
Identity I_H for static k = (1,n): d_k = d_sigma, screen = s-plane; psi_l = -psi_n/2, psi_kl = -psi_nn/2, so K_H = -6(1+e) - 12bN - 2b psi psi_nn + 6b psi_n^2 + 36b\|grad_s psi\|^2 + 28b psi Delta_s psi
<= -6 + 132c by Lemma L. Integrate psi^4 E_kk >= 0 over s against Theta (no sigma cut-off): int Theta d_sigma Phi = d_sigma(G' + J); the S^A term after the 8.1 rewrite is
2b int (Delta_s Theta) psi^4 psi_sigma^2 + 20b int (grad_s Theta . grad_s psi) psi^3 psi_sigma^2. With \|Delta_s Theta\| <= C Theta/(S^2 + \|s\|^2), \|grad_s Theta\| <= C Theta/(S^2 + \|s\|^2)^(1/2) and psi <= psi(sigma,0) + G\|s\|,
the coefficient is <= C(\|b\| psi(sigma,0)^2/S^2 + \|b\| G^2 + (c\|b\|)^(1/2) psi(sigma,0)/S + c) <= 1 for S >= A\|b\|^(1/2) psi(sigma,0), A absolute, c small. Hence G'' + J' >= (kappa - 1) B.
\|X\| <= 18 c psi (Lemma L); \|e\| <= c/3; F0' = 2 int Theta psi^3 psi_sigma and Cauchy-Schwarz give B >= F0'^2/(8F0). Decay of Theta (\|s\|^-8) against psi^4 = O(\|s\|^4) justifies the transverse integrations by parts.

### 10.2 Handover / open after #863
- Done: Proposition W (pointwise in sigma, with G), Lemma T (moving holes impossible below the absorption scale), Lemma E (scalaron gradients bounded by u-convexity). These reduce static R1 for small c to (R).
- (R), precise form wanted: an F0 > 0, smooth on [0, inf), with: for every T, on [T/8, 2T], weakly int phi F0'' + eps int (\|phi''\| + phi'^2/phi) F0 >= lam int phi F0'^2/F0 (lam > 1/2), with |F0^(1/4)/K_T - psi0| <= eta Lambda_T,
  Lambda_T = max_[0,2T] psi0, psi0 G-Lipschitz, and int psi0^-2 = inf => psi0(sigma) <= C sigma^(O(eta + eps)). Suggested proof: test with phi = eta(ln sigma - tau)^2 (dyadic bumps) to get a
  window-averaged Riccati inequality for omega = d ln F0^(1/4)/d ln sigma; the increment argument (a convex rise cannot turn flat: increments per dyadic scale are non-decreasing up to O(eta) Lambda)
  then gives either linear continuation (incomplete) or relative increments <= O(eta) per scale (growth sigma^(O(eta)))). Then GL.
- Not attempted: a > 0 vs a < 0 split (for a < 0 the static ripple is non-resonant: psi = u(1+e)^(1/2) with e = -(a/3)R forces \|1 + \|a\| psi^2 K^2\| <= O(c) for a ripple of wavenumber K, impossible;
  for a > 0 ripples must sit within O(c) of the scalaron resonance K^2 = 1/(a psi^2)). This may give a cleaner proof for a < 0 (heuristic, hand).
### 10.3 Sharper form of the gap (pointwise; supersedes the weak-form wording in 10.0/10.2)
Put G^ := G + int_(sigma_a)^sigma J. Proposition W is POINTWISE: **G^'' = G'' + J' >= (kappa-1) B >= ((kappa-1)/8) F0'^2/F0 >= 0, so G^ is convex** (exact, no test functions).
Integrated superconvexity (Cauchy-Schwarz on [s,t]: int F0'^2/F0 = 4 int ((F0^(1/2))')^2 >= 4(Delta F0^(1/2))^2/(t-s)):
  **G^'(t) - G^'(s) >= ((kappa-1)/2) (F0(t)^(1/2) - F0(s)^(1/2))^2/(t - s)**, with \|G - F0\| <= (2c/3)F0 and \|int_s^t J\| <= 18c (2/(kappa-1))^(1/2) (int_s^t F0)^(1/2) (G^'(t) - G^'(s))^(1/2).
Continuum model (G^ = F0): F0^(1 - (kappa-1)/8) convex, so a rising F0 grows like sigma^(8/(9-kappa)) ~ sigma^(2.7) and Z = F0^(1/4) like sigma^(0.67) > 1/2 (incomplete); otherwise F0 is non-increasing.
So the missing lemma is now a 1-D statement about ONE convex function on each window: (R') convex G^ on [a,b], positive, with the integrated superconvexity above against F0 that agrees with G^ up to relative
O(c) and O(c)-small J-drift  =>  on the window, either F0^(1/4) rises with local exponent >= 2/3 - O(c^(1/2)) after its first relative rise of size >~ c^(1/2), or stays within factor (1 + O(c^(1/2))).
Multi-window induction (hand outline): windows [0, T] with S_T = A\|b\|^(1/2) max_[0,T] psi0; Lemma T converts F0_T^(1/4) to psi0 +- eta max psi0, eta = O(c^(1/2)); a dyadic rise
M(2T) >= (1 + 10 eta) M(T) of the running max M forces local exponent >= 2/3 - O(eta) on the next window, hence psi0 >~ sigma^(0.6) eventually (incomplete); otherwise M(sigma) <~ sigma^(O(eta)) and GL applies.
### 10.4 Audit K37 and the discrete Riccati form of (R')
**AuditL2 K37**: Prop W PASS (the 132c and 18c sums rebuilt term by term; absorption, \|G - F0\|, \|J\|, B >= F0'^2/(8F0)); Lemma T PASS with C_Theta = 1; Lemma E PASS (the constant is 128/3, below the stated 64); 10.3 PASS
(pointwise convexity needs kappa > 1). **Regularity note (K37), adopted**: d_sigma under int ds needs local integrability of Theta psi^4 \|e_sigma\|, \|e_sigmasigma\|, and A_small does not bound De, D^2e. So W is
stated in WEAK form in sigma: int phi'' G^ >= (kappa-1) int phi B for phi >= 0 in C_c^inf (J needs no e-derivatives). This suffices: a continuous G^ whose distributional second derivative is a measure
>= (kappa-1) B d sigma is convex, and G^'_+(t) - G^'_-(s) >= (kappa-1) int_s^t B. Everything in 10.3 holds with one-sided derivatives.
**Discrete Riccati (hand, numbers checked in r2_863_a.py)**. Take sigma_j = a r^j, g_j = G^(sigma_j), p_j = sigma_j G^'(sigma_j). Convexity gives (r-1) p_j <= g_(j+1) - g_j <= ((r-1)/r) p_(j+1); superconvexity gives
p_(j+1) >= r p_j + (4 mu r/(r-1)) ((1+delta)^(-1/2) g_(j+1)^(1/2) - (1-delta)^(-1/2) g_j^(1/2))_+^2, with mu = (kappa - 1 - eps_J)/8 and delta the relative G^/F0 fuzz (O(c)).
A geometric rate g ~ r^(m j) is compatible only if (rho-1)(rho-r) >= 4 mu r (rho^(1/2) - 1 - delta'(rho^(1/2) + 1))^2, rho = r^m, so the minimal rising rate is m*(r, mu):
mu = 0.6: m* = 2.38 / 2.29 / 2.16 / 1.95 at r = 1.05 / 1.1 / 1.2 / 1.5; mu = 0.675: m* = 2.82 / 2.65 / 2.43 / 2.11. **Z = F0^(1/4) then has exponent m*/4 > 1/2** for mu >= 0.6 and r <= 1.2, and for mu = 0.675 and r <= 1.5:
a rising window is null-incomplete. The fuzz enters only through delta/(r-1) = O(c), well below the O(c^(1/2)) resolution of Lemma T. These two thresholds are separated, which the multi-window induction needs.
mu >= 0.6 needs kappa - 1 - eps_J >= 4.8, i.e. eps_J <= 0.2 (J-split cost 324c^2/eps_J -> 1620 c^2) and c <= ~0.0015.
Remaining for a complete proof: (R'a) the single-window comparison lemma for general (non-geometric) sequences, i.e. once p_j/g_j exceeds C delta/(r-1), the rate stays >= m* - o(1). This is a monotone
recursion and kernel-friendly. (R'b) the multi-window induction with T-dependent S_T, using Lemma T at the record times of M(sigma) = max_[0,sigma] psi0 (outline in 10.3).
### 10.5 Single-window dynamics (hand; closes (R'a) modulo writing it out) and what is left
With t_j := p_j/g_j and q_j := g_(j+1)/g_j, the inequalities give t_(j+1) >= Phi(t_j) := min over q >= 1+(r-1)t of max([r t + K(alpha q^(1/2) - beta)_+^2]/q, r(q-1)/((r-1)q)), K = 4 mu r/(r-1).
(i) Convexity alone: Phi(t) >= r t/(1 + (r-1)t) > t on (0,1). So any positive slope is driven to t >= 1 (at least linear growth). The fuzz plays no role here.
(ii) Superconvexity: Phi(t) > t on [1, tau*) and Phi(tau*) >= tau*, tau* = (rho-1)/(r-1), rho = r^(m*-), provided delta' < (r^(1/2)-1)/(r^(1/2)+1) (= 0.045 at r = 1.2). Checked numerically at
r = 1.2, mu = 0.675, m = 2.1, delta = 0.01: the worst q = rho gives 2.352 >= tau* = 2.334, and Phi is non-decreasing. So once G^ rises anywhere on a window it rises at rate >= m*.
(iii) **No repeated holes inside a window**: G^ is convex, so it is U-shaped. With Lemma T, psi0 = Z +- eta Lambda has at most one valley deeper than 2 eta Lambda per window. Moving holes along the line
are excluded at resolution eta Lambda_T.
(R'b), what is left: the windows [a, T] need S_T = A\|b\|^(1/2) max_[0,T] psi0, so the resolution eta Lambda_T coarsens as T grows. Two regimes must be closed: valley endpoints sigma_v(T) -> inf (psi0 stays
<~ eta Lambda_T on ever longer initial segments, i.e. psi0 is small compared with its own future maximum), and bounded valleys (fast growth, which local windows of fixed ratio R with eta R^(m*/4) << 1 should turn into
psi0 >~ sigma^(m*/4 - o(1)) on most dyadic blocks, hence incompleteness). This is a finite combinatorial argument on dyadic records of M(sigma) and is not yet written.

## 11. Task #864 (SMALL-RECORD, Record; auditor AuditL2) — the record induction (R'b) and what is left
### 11.0 Verdict
| statement | level |
|---|---|
| **Theorem RI (record induction, abstract 1-D, rigorous)**: psi0 > 0 continuous on [0, inf), Q = 11/10, N = 32. Nodes = first hitting times T_j of Q^j m (m = psi0(T_0)). Window W_k = [T_k, T_(k+N+1)] (all its nodes exist), Lambda_k := max_(W_k) psi0 = Q^(k+N+1) m (first hitting). Suppose each W_k carries a convex Ĝ_k with right derivative P_k, a function Y_k > 0 and a constant K_k > 0 with (H1) Ĝ_k'' >= (kappa-1) B_k as measures, B_k >= (Y_k')^2/2; (H2) resolution \|Y_k^(1/2)/K_k - psi0\| <= eta Lambda_k on W_k; (HJ) drift on W_k: \|(Ĝ_k - Y_k^2)(sigma) - (Ĝ_k - Y_k^2)(T_j)\| <= delta_J K_k^4 psi_(j+1)^4 for sigma in [T_j, T_(j+1)] (only DIFFERENCES across one record gap; no node-wise bound on Ĝ - Y^2, which accumulates). If kappa - 1 >= 4.9 and eta Q^(N+1), delta_J <= 5 10^-4, then **sum_j L_j/psi_j^2 < inf (L_j = T_(j+1) - T_j, psi_j = Q^j m) and psi0 >= psi_j/2 on [T_j, T_(j+1)]; hence an unbounded psi0 has int^inf psi0^-2 < inf** | hand (11.1); constants VERIFIED /tmp/r2_864_a.py (theta = 0.0149, e' = 0.2246, rho/Q^(2N) = 0.860; mutation e = 0 fails); FORMAL `anec-record-chain` (11.4; AuditL2 SOUND K40, 11.1 PASS K40; plain id 367 ACCEPTED) |
| **how S_T follows the records (the (R'b) bookkeeping)**: windows are anchored at first-hitting times, so the absorption width of W_k is S_k = A\|b\|^(1/2) Q^(k+N+1) m and the resolution at the LOWEST node is eta Q^(N+1) relative, uniformly in k. No coarsening: every window spans the same number N+1 of record steps, whatever the chart lengths L_j are | hand |
| **bridge W, T => (H1), (H2), half of (HJ)**: Prop W (PASS K37) on W_k with S = S_k gives (H1) for Ĝ = G + int J (weak form, right derivatives: B dsigma has no atoms) and B >= F0'^2/(8F0) = Y'^2/2 for Y = F0^(1/2); Lemma T (PASS K37, C_Theta = 1) gives (H2) with K^4 = pi S^2/6, eta = C_T c^(1/2) (C_T = Lemma T constant, ~ A(4/3)^(1/2)). (HJ) splits: Ĝ - Y^2 = (G - F0) + int J; the pointwise part \|G - F0\| <= (2c/3) F0 contributes <= (2c/3)(1 + Q^-4)(1+eta_*)^4 K^4 psi_(j+1)^4 <= (delta_J/2) K^4 psi_(j+1)^4 for c <= 4 10^-4; the J-drift part \|int_(T_j)^sigma J\| <= (delta_J/2) K^4 psi_(j+1)^4 is NOT supplied by W. Sizes: kappa - 1 = 5 - 132c >= 4.9 for c <= 7.5 10^-4; eta Q^33 <= 5 10^-4 for c <= 4.6 10^-10/C_T^2 | hand on PASS results |
| **the remaining gap (R'c) = (HJ), the J-drift between consecutive records**: \|J\| <= 18c int Theta psi^3 \|psi_sigma\| ds, so the J-half of (HJ) holds as soon as V_j := int_(I_j) int Theta psi^3 \|psi_sigma\| ds dsigma <= (delta_J/36c) K^4 psi_(j+1)^4 (int Theta psi^4 ds ~ 2K^4 psi0^4, so this is: transversally weighted total variation of psi on ONE record gap at most ~ Q^4 delta_J/(72c) times the level; monotone gaps have V_j ~ (Q^4-1) K^4 psi_j^4/2). W does not give it: the C-S bound \|int_(I_j) J\| <= 18 2^(1/2) c (int F0)^(1/2)(int B)^(1/2) is relatively small only for gaps L_j <~ psi_j/(c^2 G) (G = (4c/(3\|b\|))^(1/2)); a long wiggly gap (relative amplitude theta, wavelength lambda, theta^2 L_j/lambda^2 <~ G/psi_j) is consistent with (H1), (H2) and NEC at the 1-D level and drifts by c psi^4 (G L_j/psi_j)^(1/2) | OPEN (11.3) |
| **Corollary RI-S (static R1, conditional)**: static member, literal A_small(c) with c <= c_* := min(4 10^-4, 4.6 10^-10/C_T^2, c0(GL, gamma = 0)), NEC, A_complete, and the J-drift bound of (HJ) on every null line => psi constant on every null line => **flat** (every growth rate) | hand on RI + W, T (PASS K37) + GL (PASS K34, FORMAL dyadic_const); conditional on (R'c) |
| status of (R'a)/(R'b) of 10.4-10.5 | (R'b) CLOSED by RI (no dyadic records of max psi0 needed: hitting-time windows of fixed record length). (R'a) is replaced by the multiplicative slope invariant of 11.1 (one line of convexity + superconvexity at the nodes); 10.5's Phi-map is not needed. The 10.3-10.5 statement that the J-drift is 'O(c)' is only true per record gap of chart length <~ psi/(c^2 G): that is (R'c) |
### 11.1 Proof of Theorem RI (hand)
Notation on W_k (drop k): Ĝ_j := Ĝ(T_j), P_j := Ĝ'_+(T_j), Y_j := Y(T_j), psi_j = Q^j m, ideal increment D_j := K^4 psi_j^4 (Q^4 - 1) = d Q^(4j), d = K^4 m^4 (Q^4 - 1).
(H2) at a node: Y_j^(1/2)/K = psi_j(1 + r_j), \|r_j\| <= eta Lambda/psi_j <= eta Q^(N+1) =: eta_* (lowest node j = k is the worst). With (HJ) at sigma = T_(j+1):
  \|Ĝ_(j+1) - Ĝ_j - D_j\| <= \|Y_(j+1)^2 - Y_j^2 - D_j\| + delta_J Q^4 K^4 psi_j^4 <= theta D_j, theta := [(Q^4 + 1)((1 + eta_*)^4 - 1) + delta_J Q^4]/(Q^4 - 1) <= 0.0149
  (the script's value also absorbs an extra node fuzz 5 10^-4, so it is an upper bound).
Convexity of Ĝ (right derivatives): (C) P_j L_j <= Ĝ_(j+1) - Ĝ_j <= (1+theta) D_j; (Ch) P_(j+1) L_j >= Ĝ_(j+1) - Ĝ_j >= (1-theta) D_j.
Superconvexity (H1): the measure Ĝ'' has no atoms below (kappa-1) B dsigma, so P_(j+1) - P_j >= (kappa-1) int_(I_j) B >= ((kappa-1)/2) int_(I_j) Y'^2 >= ((kappa-1)/2)(Y_(j+1) - Y_j)^2/L_j (C-S), and
  (Y_(j+1) - Y_j)^2 >= K^4 psi_j^4 (Q^2(1-eta_*)^2 - (1+eta_*)^2)^2, so (S) P_(j+1) >= P_j + e D_j/L_j, e := ((kappa-1)/2)(Q^2(1-eta_*)^2 - (1+eta_*)^2)^2/(Q^4-1) = 0.2279.
**Discrete Riccati invariant (multiplicative slope growth).** (C) gives D_j/L_j >= P_j/(1+theta); with (S), P_(j+1) >= (1 + e') P_j, e' = e/(1+theta) = 0.2246 (P_j > 0 for j >= k+1 by (Ch)).
**Window step.** (Ch) at j = k, then (S) for j = k+1..k+N-1, then (C) at j = k+N:
  L_(k+N) <= (1+theta) D_(k+N)/P_(k+N) <= (1+theta) D_(k+N)/((1+e')^(N-1) P_(k+1)) <= rho L_k, **rho := ((1+theta)/(1-theta)) Q^(4N) (1+e')^-(N-1)** (the window normalisation d cancels).
  Numbers: rho/Q^(2N) = 0.860 < 1 (r2_864_a.py; exact rational check with theta = 3/200, e' = 11/50: (1+theta) Q^128 < (1-theta) Q^64 (61/50)^31). The step relates gaps of DIFFERENT windows only
  through L_k and L_(k+N), which are chart lengths, window-independent.
**Chaining (the record induction).** For every k >= 0 the window W_k exists (psi0 unbounded) and L_(k+N) <= rho L_k. Write j = qN + s (0 <= s < N): L_j <= rho^q L_s, so
  L_j/psi_j^2 <= (rho/Q^(2N))^q L_s/(m^2 Q^(2s)) and sum_j L_j/psi_j^2 <= (N/(1 - rho/Q^(2N))) max_(s<N) L_s/(m^2 Q^(2s)) < inf.
**Lower bound on a gap.** For sigma in I_j use W_(j-1) (j >= 1): P_j > 0 by (Ch), so Ĝ is non-decreasing on [T_j, T_(j+N)] and Ĝ(sigma) >= Ĝ_j; by (HJ)
  Y(sigma)^2 = Ĝ(sigma) - (Ĝ - Y^2)(sigma) >= Ĝ_j - (Ĝ - Y^2)(T_j) - delta_J K^4 psi_(j+1)^4 = Y_j^2 - delta_J Q^4 K^4 psi_j^4 >= 0.996 K^4 psi_j^4, so Y(sigma)^(1/2)/K >= 0.999 psi_j
  and by (H2) psi0(sigma) >= (0.999 - eta_* Q) psi_j >= psi_j/2.
  Hence int_(T_1)^inf psi0^-2 <= 4 sum L_j/psi_j^2 < inf. QED. (Unboundedness is used only to make every T_j exist; no Lipschitz bound, no lower bound on psi, no growth rate is assumed.)
Comparison: plain convexity (e = 0) gives only L_(k+N) <= ((1+theta)/(1-theta)) Q^(4N) L_k, i.e. psi ~ sigma^(1/4) allowed (mutation in r2_864_a.py fails the test); superconvexity is used
exactly once per record step. Continuum check: kappa = 6 gives Y^(3/4) convex, psi ~ sigma^(2/3); the window rate Q^4/(1+e) = 1.183 = Q^(1.76) per step is the discrete version (exponent 1/1.76 = 0.57 > 1/2).

### 11.2 Bridge to the static member (hand)
Static psi, literal A_small(c): frame smallness (pulse.md BG_s), Lemma L. Fix a null line, direction n, chart parameter sigma, psi0(sigma) = psi(sigma n + x0), transverse plane s.
For each k take S_k = A\|b\|^(1/2) Lambda_k: Prop W's absorption condition S >= A\|b\|^(1/2) sup_(W_k) psi0 holds with equality. Then on W_k: Ĝ_k = G_k + int J_k (any base point), Y_k = F0_k^(1/2),
B_k as in 10.0. (H1) = W in the K37 weak form; (H2) = Lemma T; (HJ) = pointwise \|G - F0\| <= (2c/3) F0 (11.0) plus the J-drift bound, the extra input. Both ends: reflecting sigma -> -sigma maps W to itself
(G'' and J' are even, J odd), so RI applies to the past half-line too. Unbounded psi0 on either half-line contradicts A_complete; so psi0 is bounded on every null line,
GL (gamma = 0, any beta in (6, inf), e.g. beta = 7) gives psi_k == 0 on the null hyperplane through the line, and over all lines and directions grad psi = 0: psi constant, flat.
Thresholds: kappa - 1 = 5 - 132c >= 4.9 <=> c <= 7.6 10^-4; G - F0 half of (HJ): c <= 4 10^-4; eta = C_T c^(1/2) with eta Q^33 <= 5 10^-4; GL's c0. The theorem is uniform in the member (no member constants enter).

### 11.3 The gap (R'c): J-drift on long record gaps
J = int Theta psi^2 psi_sigma X ds with \|X\| <= 18 c psi (static: X = psi(6e - 4b psi Lap_s psi + 4bN - 2b psi_sigma^2)). Pointwise \|J\| <= 18c (2 F0 B)^(1/2) and \|J\| <= 18c int Theta psi^3 \|psi_sigma\|.
(i) the J-half of (HJ) holds with delta_J = 5 10^-4 on every gap with V_j <= (delta_J/36c) K^4 psi_(j+1)^4 (11.0). (ii) Integrated C-S: \|int_(I_j) J\| <= 18 2^(1/2) c (L_j max F0)^(1/2) (int_(I_j) B)^(1/2) and
(kappa-1) int_(I_j) B <= P_(j+1) - P_j; this is relatively O(c) when L_j (P_(j+1) - P_j) <~ D_j/c^2... but P_(j+1) is not controlled by the gap I_j (the next gap may be steep). Using the
Lipschitz bound only (L_(j+1) >= (Q-1) psi_(j+1)/G) gives relative drift <= C c (G L_j/psi_j)^(1/2), small iff L_j <~ psi_j/(c^2 G). On rising lines L_j ~ psi_j^(1.76) >> psi_j/G, so (ii) does not close it.
(iii) Template not excluded at 1-D level: psi0 = psi_j(1 + theta sin(sigma/lambda)) on a gap of length L_j, then a rise. W allows it if theta^2 L_j/lambda^2 <~ G/psi_j (Pi jump paid by the next gap);
its drift c theta psi^4 L_j/lambda reaches psi^4 once L_j >~ psi_j/(c^2 G). Weights do not help: the u-weight (Theorem U) removes the e-part of J but leaves the b-part (O(c) psi^3 psi_sigma),
and treating the b-pump pointwise instead (Theorem S) leaves a zeroth-order forcing c^2 u^2/\|b\| whose relative size on a gap is c (G L_j/psi_j)^2: the same scale. The obstruction is the
same in all three forms: record gaps much longer than psi/(c G) carry O(c) first-order fluxes whose sign may correlate with psi_sigma.
(iv) What would close it: a static bound on the oscillation of psi along lines (transverse-weighted TV per record gap O(level/c)), e.g. from M >= 0 in directions transverse to n (Theorem S
bounds negative curvature of psi by scalaron terms in EVERY direction, and Lemma E bounds grad e by u-convexity), or a J-free form of W. Not found.

### 11.4 Lean record (`anec-record-chain`, root record_chain)
Challenge sha256 1e44c28be0848ed479ab05dbc382f2b5a026dacf6b8fb17e415ff377f0ede568 (draft d-6ee22841; **AuditL2 SOUND K40**); proof sha256 79b60f85bb70723034fb5c7a474703f24166e51147778da0c5bd5bbbec145f18 = /tmp/r2_864_proof.lean (helpers record_numbers, record_window, record_sum; ~160 lines; scratch-clean, axioms propext, Classical.choice, Quot.sound).
theorem record_chain (L : N -> R) (P : N -> N -> R) (d : N -> R) (theta e : R) (h : 0 <= theta) (h : theta <= 3/200) (he : 9/40 <= e) (hL : forall j, 0 < L j) (hd : forall k, 0 < d k)
  (hCh : forall k, (1 - theta) * (d k * (11/10)^(4k)) <= P k (k+1) * L k)
  (hC : forall k j, k+1 <= j -> j <= k+32 -> P k j * L j <= (1 + theta) * (d k * (11/10)^(4j)))
  (hS : forall k j, k+1 <= j -> j <= k+31 -> P k j + e * (d k * (11/10)^(4j)) / L j <= P k (j+1)) : Summable (fun j => L j / (11/10)^(2j))
Certifies: the discrete Riccati invariant P_(j+1) >= (1 + e/(1+theta)) P_j (record_window), the window step L_(k+32) <= rho L_k with rho <= (999/1000)^32 Q^64 (record_numbers, exact rationals),
and the chaining over all windows (record_sum: strong induction L_j <= C (yQ^2)^j). NOT certified: the bridge (11.1 node estimates from (H1), (H2), (HJ); 11.2 from W, T, GL), the incompleteness
step int psi0^-2 <= 4 sum L_j/psi_j^2 (hand), and (R'c).
Vacuity: geometric data L_j = Q^(4j)/(49/40)^j, P k j = (49/40)^j, d = 1, theta = 0, e = 9/40 satisfies every hypothesis with equality in hC, hS (Lean example compiles). Necessity of superconvexity:
e = 0, P = 1, L_j = Q^(4j) satisfies hCh and hC and sum L_j/Q^(2j) = inf.
Status: submit accepted (propext, Classical.choice, Quot.sound); **plain verify id 367 ACCEPTED exit 0** (nanoda, lean-default). AuditL2 K40: statement SOUND (worst case rho/Q^64 = 0.9258), 11.1 PASS, 11.2 PASS conditional on the J-drift half of (HJ), 11.3 gap confirmed real. AuditL2 K41: final source PASS, **paranoid id 368 ACCEPTED exit 0 (6 kernels): TERMINAL**.

### 11.5 Handover / open after #864
- Closed: (R'b), the record induction (Theorem RI, hand PASS K40 + FORMAL `anec-record-chain`, plain id 367). An unbounded psi0 along a line with the window inputs (H1), (H2), (HJ) is null-incomplete, for every growth rate, with explicit constants (Q = 11/10, N = 32).
- OPEN: (R'c), the J-drift half of (HJ): \|int J\| over one record gap <= (delta_J/2) K^4 psi_(j+1)^4. It fails to follow from W only on record gaps much longer than psi/(c^2 G) on which psi oscillates (transverse-weighted TV >> level/c). Static R1 for small c is therefore CONDITIONAL (Corollary RI-S).
- Next: (1) bound the oscillation of static psi along lines per record gap (Theorem S in transverse directions, Lemma E), or (2) find a J-free version of W (a weight whose first-order flux is a total derivative up to C-S-absorbable terms), or (3) build a static long-wiggly-gap member and test NEC with AuditL2's code.

## 12. Task #869 (SMALL-DRIFT, Record; auditor AuditL2) — (R'c): localised J-drift, reduction to catastrophic gaps
### 12.0 Verdict
| statement | level |
|---|---|
| **(WR), the J-free weak form of W** (static, window S): for phi >= 0 in C_c^inf of any sigma-range where psi0 <= Lambda (S = A\|b\|^(1/2) Lambda), and 0 < eps < kappa - 1: **(kappa - 1 - eps) int phi B <= int phi'' G + (162 c^2/eps) int (phi'^2/phi) F0**, G <= (1 + 2c/3) F0. Proof: W weak form int phi'' Ĝ >= (kappa-1) int phi B with Ĝ = G + int J; int phi'' int J = -int phi' J; \|phi' J\| <= 18 2^(1/2) c \|phi'\|(F0 B)^(1/2) <= eps phi B + (162 c^2/eps)(phi'^2/phi) F0 (AM-GM) | hand on W (PASS K37); **AuditL2 PASS K45** (constant 162c^2/eps exact) |
| **Proposition D (localised drift bound)**: record nodes T_j (sec. 11), F_j := K^4 psi_j^4, windows of sec. 11 with validity extended by M = 2 nodes (S for Lambda = Q^(k+N+3) m). For every gap I_j = [T_j, T_(j+1)] inside the window and sigma in I_j: **\|int_(T_j)^sigma J\| <= C_D c Q^(4(N+3)) F_j [2 + log2_+(L_j/L_(j+1)) + log2_+(L_j/L_(j-1))]**, C_D absolute. No dependence on the gap length itself, only on the ratio to its NEIGHBOURS | hand (12.1) on (WR); **AuditL2 PASS K45** |
| **Corollary D1 (left ratio is harmless)**: (S) and (C) of 11.1 give L_j <= ((1+theta_j) Q^4/e'') L_(j-1), e'' = e - O(c); with theta_j from Prop. D this is a fixed point with bounded solution, so log2_+(L_j/L_(j-1)) <= log2(8 Q^4/e) + log2(1 + C c log2_+ X_j) for c small (the last term matters only after a catastrophic gap; AuditL2 K45 scope note). **Only the right ratio X_j := L_j/L_(j+1) can be large** | hand; **AuditL2 PASS K45** (with scope note) |
| **Corollary D2 (RI with drift, non-catastrophic gaps)**: if X_j <= exp(kappa_D/c) for all large j, kappa_D := 10^-3/(C_D Q^(4(N+3))), then (HJ) holds with delta_J <= 5 10^-4 on all large gaps, RI applies verbatim, and **Corollary RI-S is unconditional for such members**: flat | hand on RI (FORMAL anec-record-chain, PASS K40, TERMINAL K41) + Prop. D; **AuditL2 PASS K45** (bracket <= 7.7 + kappa_D/(c ln 2), margins ~ Q^-132) |
| **the ONE remaining quantitative gap (R'd), catastrophic gaps**: a record gap with X_j = L_j/L_(j+1) > exp(kappa_D/c) (a long plateau below psi_(j+1), then a rise at least e^(kappa_D/c) times faster; by Lipschitz L_(j+1) >= (Q-1) psi_(j+1)/G, so L_j > (Q-1)(psi_(j+1)/G) e^(kappa_D/c)). Missing inequality: **on such gaps, psi0 >= psi_j/2 on the end zone [T_(j+1) - L_j e^(-kappa_D/c), T_(j+1)]** (equivalently \|int_(T_j)^sigma J\| <= (delta_J/2) F_(j+1) there), or at least sum over catastrophic j of int_(I_j) psi0^-2 < inf. The slope recurrence itself survives catastrophic gaps (12.2: gain X_j against loss 1 + C c ln X_j); only the LOWER bound of psi0 in the end zone is unproved | OPEN, reduced |
| 3-D tools (Theorem S, Lemma E) | the u-weighted static identity removes the a-part of J exactly (Theorem U weighted form), but the b-pump then gives either a b-part flux (J again, coefficient 4b psi Lap_s psi - 4bN) or, treated pointwise, a zeroth-order forcing c^2 F/(\|b\| psi^2) whose relative size on a gap is c (G L_j/psi_j)^2; Lemma E's grad e bound costs the same. They do not beat (WR), whose localisation is what closes the non-catastrophic case |
### 12.1 Proof of Proposition D (hand)
Window k of sec. 11 with S chosen for Lambda = Q^(k+N+3) m: W, hence (WR), holds on [T_0, T_(k+N+3)] (psi0 < Lambda there by first hitting); Lemma T gives F0 <= K^4 (psi0 + eta Lambda)^4. (RI is unchanged with this larger S except eta_* = eta Q^(N+3): c <= 3.17 10^-10/C_T^2, AuditL2 K45.)
Fix a gap I_j (k <= j <= k+N) and r > 0. **Bump estimate**: if phi = chi^2, chi = 1 on an interval P of length <= 2r, chi in C_c^inf of a range R inside the validity range with
transitions of length >= r/2 (\|chi'\| <= C/r, \|chi''\| <= C/r^2), then int \|phi''\| + int phi'^2/phi <= C/r, and (WR) with eps = 1 gives int_P B <= C F_R/r, F_R := sup_R F0.
Then C-S: \|int_P J\| <= 18 2^(1/2) c (2r F_R)^(1/2) (C F_R/r)^(1/2) <= C' c F_R. **Covering**: split I_j at its midpoint. Right half: pieces P_i = [T_(j+1) - 2^(i+1) l, T_(j+1) - 2^i l]
with l := min(L_(j+1), L_j/2), i = 0..log2(L_j/l), plus the end piece [T_(j+1) - l, T_(j+1)] whose bump extends to the right by l <= L_(j+1) (stays below T_(j+2), psi0 <= psi_(j+2) there);
each P_i has room 2^(i-1) l on both sides inside [T_j - L_(j-1), T_(j+1) + l]. Left half: mirror image with l' := min(L_(j-1), L_j/2) (room to the left down to T_(j-1); psi0 < psi_j there).
All ranges R lie in [T_(j-1), T_(j+2)], so F_R <= K^4 (psi_(j+2) + eta Lambda)^4 <= 2 Q^8 F_j (eta Lambda <= eta Q^(N+3) psi_j small). Summing over at most 2 + log2_+(L_j/L_(j+1)) + log2_+(L_j/L_(j-1))
pieces (a partial interval [T_j, sigma] is covered by the same pieces) gives Prop. D with constant C_D Q^8 (the table's Q^(4(N+3)) is a safe upper bound). The log is the price of
the J-free weak form: each dyadic scale costs O(c F) because (WR) bounds the energy only at the scale of the available room.
**Corollary D2.** (HJ) needs the drift <= (delta_J/2) F_(j+1); with X_j <= e^(kappa_D/c) and Corollary D1 the bracket is <= 2 + kappa_D/(c ln 2) + log2(8Q^4/e), so the drift is
  <= C_D Q^8 F_j (c(2 + log2(8Q^4/e)) + 1.45 kappa_D) <= (delta_J/2) F_(j+1) = 2.5 10^-4 Q^4 F_j for kappa_D = 10^-3/(C_D Q^(4(N+3))) and c <= kappa_D
  (both terms are then <= 10^-2 Q^(8-4(N+3)) F_j). The gap lower bound psi0 >= psi_j/2 follows as in 11.1.

### 12.2 Catastrophic gaps: what survives (hand; AuditL2 K45: (i), (ii) PASS, (iii) gap confirmed, (R'd) OPEN)
Let X_j > e^(kappa_D/c). (i) Prop. D still gives theta_j <= C_D Q^8 c (3 + log2 X_j), so (C) reads L_j P_j <= (1 + theta_j) D_j: L_j is over-estimated by the factor 1 + O(c ln X_j) only.
(ii) The next rise is fast: (S) at j+1 gives P_(j+2) >= e D_(j+1)/L_(j+1) = e Q^4 X_j D_j/L_j >= e Q^4 X_j P_j/(1 + theta_j): a slope gain ~ X_j against a loss 1 + O(c ln X_j), so the window
contraction L_(k+N) <= rho L_k of 11.1 only improves through such a gap (gaps after it are shorter by ~ X_j). (iii) What fails: the lower bound psi0 >= psi_j/2 on the end zone
Z_j := {sigma in I_j : T_(j+1) - sigma <= L_j e^(-kappa_D/c)}: there the drift bound from the left node exceeds delta_J F, and the tangent bound from the right node (Ĝ(sigma) >= Ĝ_(j+1) - P_(j+1)(T_(j+1) - sigma))
covers only T_(j+1) - sigma <~ L_(j+1); Lipschitz covers only (psi_(j+1)/(2G)). So psi0 may dip inside Z_j \ [T_(j+1) - max(L_(j+1), psi_(j+1)/(2G)), T_(j+1)], and dips there can make int psi0^-2 diverge
(completeness is cheap: 7.2). **Missing inequality (R'd)**: for every catastrophic gap, int_(Z_j) psi0^-2 <= C L_j/psi_j^2, or sum over catastrophic j of int_(Z_j) psi0^-2 < inf.
Template of a would-be member: plateaus of length L_j > (psi_j/G) e^(kappa_D/c), each ending in a dip and then a rise at least e^(kappa_D/c) times faster; not constructed (NEC in 3-D not checked).

### 12.3 Handover / open after #869
- Closed (hand, to AuditL2): (WR) and Proposition D. The J-drift across a record gap is O(c) times the level, times the log of the ratio to the neighbouring gaps, whatever the gap length. With Corollary D1 (left ratio bounded), (R'c) holds except on catastrophic gaps (L_j/L_(j+1) > e^(kappa_D/c)). Static members under literal A_small(c), c below the explicit constant, NEC and A_complete are flat **unless** their null lines have infinitely many catastrophic gaps with non-integrable dips in the end zones (Corollary D2 + RI + GL).
- OPEN: (R'd) (12.2 iii): psi0 in the end zone of a catastrophic gap. Natural next tool: apply GL's hyperplane argument locally on the plateau (length >= (psi/G) e^(kappa_D/c), far beyond the absorption scale S), which bounds the energy there without J. Bumps centred at T_(j+1) of size ~ L_j do not work: after a catastrophic gap many records follow within L_j, so F_R grows by Q^(4 x #records).

## 13. Task #873 (SMALL-CATGAP, Record; auditor AuditL2) — (R'd): sharpened, not decided
### 13.0 Verdict
| statement | level |
|---|---|
| **Lemma E1 (energy-weighted drift, sqrt-log)**: on a gap I_j of a window (sec. 11/12 set-up), for sigma in I_j with depth n(sigma) := log2_+(L_j/(T_(j+1) - sigma)): **\|int_(T_j)^sigma J\| <= C_E c F_j (1 + n(sigma))^(1/2) (1 + log2_+(L_j/L_(j-1)))^(1/2) (1 + c (log2_+ X_j)^(1/2))** (the last factor: the energy budget of the gap contains the total drift itself). Improves Prop. D's linear log | hand (13.1) on (WR), Prop. D covering, convexity of Ĝ; **AuditL2 PASS K47** |
| **Corollary E2 (end zone shrinks to 2^(-kappa_E/c^2))**: psi0 >= psi_j/2 on I_j except on Z'_j := {T_(j+1) - sigma <= L_j 2^(-kappa_E/(c^2 (1 + c^2 log2 X_j)))}; the tangent bound from the right node covers T_(j+1) - sigma <= L_(j+1)/(C_E(1 + c log2_+ X_(j+1))) (K47 note a). Z'_j escapes the tangent cover only if log2 X_j >= kappa_E/(c^2(1 + c^2 log2 X_j)), exact threshold x* = ((1 + 4 kappa_E)^(1/2) - 1)/(2c^2) = Theta(1/c^2) (K47 note b). So (R'd) concerns only **super-catastrophic gaps, log2 X_j >~ kappa_E^(1/2)/c^2**, and a dip there must sit in the last 2^(-kappa_E/(c^2(1 + c^2 log2 X_j))) fraction of the plateau | hand; **AuditL2 PASS K47** (notes a, b) |
| **anatomy of a would-be dip (necessary conditions)**: the J-drift must be coherent over >= kappa_E/c^2 consecutive dyadic scales below T_(j+1): at each scale near-equality in C-S, J = +-18c(2 F0 B)^(1/2) with ONE sign, i.e. the O(c) coefficient chi = 6e - 4b psi Lap_s psi + 4bN - 2b psi_sigma^2 of the flux psi^3 psi_sigma must correlate in sign with psi_sigma, at relative energy alpha_i^2 ~ c^2 per scale | hand |
| plane-symmetric static members (psi = psi(x)) | **AuditL2 PASS K47**. Cannot realise it: NEC is M_xx = (2 + 2e + 4b psi'^2) psi'' - 2 psi' e' - psi e'' >= 0 (Theorem S, H = diag(psi'',0,0), beta_x = 4b psi'^2), the b-part 4b psi'^2 psi'' = (4b/3)(psi'^3)' is an exact derivative, and GL applies; a member must be genuinely 3-D |
| **decision on (R'd)** | **NOT decided.** No proof (the 1-D window data allow coherent drift over 1/c^2 scales; Lemma T cannot resolve psi0 below eta Lambda, so the 3-D 'hole' route needs a second, smaller absorption scale inside the dip, where RI applies to the descent but not to the dip floor). No member (a 3-D static profile with super-catastrophic plateaus, coherent chi-psi_sigma correlation and NEC via M >= 0 was not built) |

### 13.1 Proof of Lemma E1 (hand)
Cover [T_j, sigma] by the pieces of 12.1 (right-end dyadic pieces P_i at distance [r_i, 2r_i) from T_(j+1), r_i = 2^i l, plus left pieces). Write the drift on P_i as c F_j alpha_i.
C-S: \|int_(P_i) J\| <= 18 2^(1/2) c (2 r_i F_R)^(1/2)(int_(P_i) B)^(1/2), F_R <= 2Q^8 F_j, so int_(P_i) B >= alpha_i^2 F_j/(C r_i).
Superconvexity: the slope of Ĝ jumps by >= (kappa-1) int_(P_i) B across P_i, and Ĝ is convex, so over the remaining length >= r_i up to T_(j+1):
  Ĝ_(j+1) - Ĝ_j >= sum_i (kappa-1) r_i int_(P_i) B >= ((kappa-1)/C) F_j sum_i alpha_i^2   (P_j >= 0 inside the window; the jumps accumulate).
And Ĝ_(j+1) - Ĝ_j = Y_(j+1)^2 - Y_j^2 + drift <= F_j(2Q^4 + c sum alpha_i). Hence sum alpha_i^2 <= C(1 + c sum alpha_i). With n pieces,
sum alpha_i <= (n_tot sum alpha_i^2)^(1/2) over all n_tot = log2 X_j + O(1) pieces, so (sum alpha_i^2)^(1/2) <= C(1 + c n_tot^(1/2)); the partial sum up to depth n(sigma) is <= (n(sigma) sum alpha_i^2)^(1/2). The left pieces add the factor in log2(L_j/L_(j-1)) the same way. Only the pieces up to depth n(sigma) enter the partial drift.
**E2.** psi0(sigma) >= psi_j/2 needs drift <= F_j/4 (then Y(sigma)^2 >= Ĝ_j - Ĝ-terms as in 11.1, and Lemma T), i.e. C_E c (1+n)^(1/2)(1 + c (log2 X_j)^(1/2)) <= 1/4 up to the D1 factor: n <= kappa_E/(c^2(1 + c^2 log2 X_j)).
Near T_(j+1): Ĝ(sigma) >= Ĝ_(j+1) - P_(j+1)(T_(j+1) - sigma), P_(j+1) <= (1+theta_(j+1)) D_(j+1)/L_(j+1), which keeps Y^2 >= F_j for T_(j+1) - sigma <= L_(j+1)/C_E.

### 13.2 Handover / open after #873
- Gained: (R'd) now concerns only super-catastrophic gaps (log2 X_j >~ kappa_E^(1/2)/c^2), with the dip in the end zone Z'_j of E2 and coherent sign of chi psi_sigma over kappa_E/c^2 dyadic scales.
- Two routes left. (a) Proof: a SECOND absorption scale inside a candidate dip. Where psi0 <= 3 eta Lambda on an interval, W holds with S' = A\|b\|^(1/2) 3 eta Lambda. Combining the two scales (the coherent drift at the outer scale against the U-shape at the inner one) may contradict coherence. (b) Construction: a 3-D static profile with a slowly varying transverse structure making chi = -(4b psi Lap_s psi - 4bN) of fixed sign on the descent, checked by M >= 0 exactly (Theorem S), with plateau lengths growing like (psi/G) 2^(kappa_E/c^2).

## 14. Task #899 (STATIC-A, Record; auditor AuditL2): numeric absorption constant A, explicit static threshold c*
### 14.0 Verdict
| statement | level |
|---|---|
| **Lemma A (Prop W's validity constant is numeric)**: under Lemma L (\|b\|N <= 4c/3), Prop W holds with transverse coefficient **<= 32/A^2 + 157.2 mu/A + 288 mu^2** (mu := (4c/3)^(1/2)) wherever S >= A\|b\|^(1/2) psi0(sigma). The absorption needs this <= 1. **A = 6 works for every c <= 9.7 10^-6** (the coefficient is <= 0.893 at c = 1e-8 and <= 0.987 at c = 9.7e-6; the exact sup is 0.8889 at c = 1e-8, attained at the axis s = 0). The optimum is A -> 32^(1/2) = 5.657 as c -> 0. A = 5 fails (32/25 > 1 at s = 0) | hand (14.1); **AuditL2 PASS K65** (middle constant corrected 184 -> 157.2); VERIFIED /tmp/r2_899_a.py (sympy: Lap Theta/Theta, grad Theta/Theta, int Theta = pi S^2/3, avg_Theta \|s\|^4 = S^4; numeric sup of the coefficient; mutation A = 5 fails) |
| **constants downstream**: C_T = A (4/3)^(1/2) = **4 3^(1/2) = 6.928**, C_T^2 = 48; eta = C_T c^(1/2). Lemma T's C_Theta = 1 (K37) is re-derived (avg_Theta \|s\|^4 = S^4, Minkowski). Lemma E and the K37 regularity note do not involve A (decay Theta ~ \|s\|^-8 against psi^4 = O(\|s\|^4) and \|grad psi\| <= G) | hand + script |
| **kappa condition (numeric)**: kappa = 6 - 132c (Lemma L in K_H, K37). Prop W needs kappa - 1 >= 4.9 (gapflux 1(b) uses h'' >= 4B, sec. 11 uses e = 0.2279 >= 9/40), i.e. **c <= 0.1/132 = 7.57 10^-4**. Theorem U and Lemma L need 1 + e >= 1 - c/3 > 0: automatic | hand |
| **explicit static threshold**: c_GF = min(1e-8, (5e-4)^2/(C_T^2 Q^66)) with C_T^2 = 48, Q = 11/10: (5e-4)^2/(48 x 1.1^66) = 9.6557 10^-12. **c* = 9.65 10^-12** (= min(c_GF, 7.57e-4, 9.7e-6); GL's c0 is not needed, because EndReview's final step is GL-free). Check at c*: eta Q^33 = 5.0 10^-4, eta Q = 2.37 10^-5 (gapflux 0 requires <= 2.4e-5) | script (exact rationals for Q^66) |
| **Corollary RI-S, explicit**: a static (or steadily moving) member with literal A_small(c), **c <= 9.65 10^-12**, NEC, A_complete and b != 0 is flat | hand on gapflux-audit.md (K63-K64) + Lemma A |

### 14.1 Proof of Lemma A (hand)
Static, direction n, transverse plane s in R^2, Theta = (1 + rho^2)^-4 with rho = \|s\|/S. Integrating Identity I_H against Theta (10.1) leaves the transverse term
T_perp = 2b int (Lap_s Theta) psi^4 psi_sigma^2 + 20b int (grad_s Theta . grad_s psi) psi^3 psi_sigma^2 (S^A = 2b d_A(psi^4 psi_k^2) - 20b psi^3 psi_A psi_k^2, integrated by parts twice in the first term and once in the second;
the form 4b psi^4 psi_k psi_kA is avoided because psi_kA is not controlled by B). W needs \|T_perp\| <= int Theta psi^2 psi_sigma^2 = B, so it suffices that pointwise
  2\|b\| (\|Lap Theta\|/Theta) psi^2 + 20\|b\| (\|grad Theta\|/Theta) \|grad_s psi\| psi <= 1.
Exact ratios: S^2 Lap Theta/Theta = (64 rho^2 - 16)/(1 + rho^2)^2 =: q(rho)/(1 + rho^2)^2, S \|grad Theta\|/Theta = 8 rho/(1 + rho^2).
Lemma L: \|grad_s psi\| <= G, psi(sigma, s) <= psi0 + G S rho. Put lam := \|b\|^(1/2) psi0/S <= 1/A and mu := \|b\|^(1/2) G = (4c/3)^(1/2). The left side is
  Tc(rho) = 2 \|q\|(lam + mu rho)^2/(1 + rho^2)^2 + 160 mu rho (lam + mu rho)/(1 + rho^2).
Elementary sups: \|q\|/(1+rho^2)^2 <= 16 (at rho = 0); \|q\| rho/(1+rho^2)^2 <= 19.3 (exact sup 19.227, numeric, AuditL2 K65; the crude bound (64 rho^3 + 16 rho)/(1+rho^2)^2 <= 26 is too weak at c = 9.7e-6);
\|q\| rho^2/(1+rho^2)^2 <= 64 (since rho^4 + rho^2/4 <= (1 + rho^2)^2), rho/(1+rho^2) <= 1/2, rho^2/(1+rho^2) <= 1. Hence
  **Tc <= 32 lam^2 + 77.2 lam mu + 128 mu^2 + 80 lam mu + 160 mu^2 = 32 lam^2 + 157.2 lam mu + 288 mu^2.**
Tc is increasing in lam, so the pointwise validity S >= A\|b\|^(1/2) psi0(sigma) gives Tc <= 32/A^2 + 157.2 mu/A + 288 mu^2.
A = 6: 0.8889 + 26.2 mu + 288 mu^2 <= 0.987 at mu = 3.596 10^-3 (c = 9.7 10^-6); at c = 1e-8 (mu = 1.155 10^-4) the bound is 0.892. (AuditL2 K65: with the crude 184 the bound would be 1.0029 at c = 9.7e-6; corrected to 157.2. Exact sup at A = 6, c = 9.7e-6: 0.88973.)
The integrations by parts are justified by Theta = O(\|s\|^-8) against psi^4 psi_sigma^2 = O(\|s\|^4) (Lipschitz) in R^2 (K37 note).
**Lemma T with A = 6**: F0 = (1/2) int Theta psi^4, int Theta = pi S^2/3, so K^4 = pi S^2/6. Minkowski in L^4(Theta) with \|psi - psi0\| <= G\|s\| and (avg_Theta \|s\|^4)^(1/4) = S gives
\|F0^(1/4)/K - psi0\| <= G S = (4c/(3\|b\|))^(1/2) A \|b\|^(1/2) Lambda = C_T c^(1/2) Lambda with C_T = A (4/3)^(1/2) (C_Theta = 1, K37).

### 14.2 Where A enters gapflux-audit.md (every occurrence)
- sec. 0: the radius S = A\|b\|^(1/2) Lambda, the validity of W (pointwise S >= A\|b\|^(1/2) v), and eta = C_T c^(1/2), C_T = A(4/3)^(1/2): **the only quantitative entry**, through c_GF = (5e-4)^2/(C_T^2 Q^66).
- sec. 1 (a)-(d), sec. 2 and sec. 3: A enters only through eta (eta Q^33 <= 5e-4, eta Q <= 2.4e-5) and through validity at each radius (window Lambda, parent Lambda' = Qm). The room bound, the drift
  and the record constants are in normalised units (f = F0/K^4) and are A-free.
- sec. 4 (1)-(2), threshold line: validity, and eta as above.
- sec. 5 (final step): S_T = A\|b\|^(1/2) H_T and the un-normalised bound (70 pi A^2 \|b\|/24) H_T^6/T = **105 pi \|b\| H_T^6/T** at A = 6. Only the decay to 0 matters, so the value of A is irrelevant there; the weight's lower bound on fixed boxes needs only A > 0.
- Not A-dependent: kappa (Lemma L), the 18c of J, \|g - f\| <= (2c/3) f, B >= ((sqrt f)')^2/2.
