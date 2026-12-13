# pulse.md — SMALL-PULSE: steadily moving localized members, every sign sector (task #574, Pulse; auditor AuditK)

Tags as decisions.md item 2. Notation as smallgen/small18: g = psi^-2 eta on R^4, a = alpha, b = beta, e = -(a/3)R, N = eta(dpsi,dpsi),
H = eta^-1 Hess psi, P = g^-1 Ric = 2 psi H + (R/6 - N) Id, K = -6(1+e) + b((14/3)R + 80N) (Theorem I). R1 = literal A_small(c) and A_complete,
NEC of the classical source.

## 0. Verdict
| statement | level |
|---|---|
| **Theorem P (moving pulses, EVERY (a,b), a = 0 and b = 0 included)**: psi(t,x,y,z) = f(gamma(x - vt), y, z), \|v\| < 1, gamma = (1-v^2)^-1/2 (equivalently, after the boost, a static f(X), X in R^3), with 0 < m <= f <= M and **\|D^j f\| <= C(1+\|X\|)^{-j}, j = 1, 2, 3** (contains f - 1 = O(\|X\|^-p) for any p > 0 with derivatives one order faster; angle-dependent limits allowed); literal A_small(c) with **c < 3/77** (uniform), or c < 3/(41 + 9\|b\|/\|a\|) when a != 0; NEC of the classical source => f == const, g flat (MC TRUE, rigid). A_complete automatic (m <= psi <= M) | hand (1, 2) on Theorem I (VERIFIED smallgen, AuditJ PASS #2226; own static re-check 3); decisive steps **FORMAL `anec-small-pulse`** (4; AuditK SOUND, plain 281 ACCEPTED exit 0); bridge secs 1-2 AuditK PASS K7 |
| spec Q1 "does N become a real eigenvalue?": YES, pointwise. psi_t == 0 gives Hess psi(., d_t) = 0, so **P d_t = (R/6 - N) d_t** (timelike eigenvector). More: in the rest frame P = diag(R/6 - N, 2 psi D^2 f + (R/6 - N) I_3) is a SYMMETRIC matrix, so P is type I with four real eigenvalues and R = tr P: **\|b R\| <= 4c** without using \|a\|. Theorem GB (small18 7) is not needed | VERIFIED /tmp/r2_574_a.py (own full tensor, random quartic f) + FORMAL clause (AB) |
| spec Q2 "is integration over R^3 slices legitimate for every null k?": YES. All terms of Theorem I are t-independent; for k = d_t + n (\|n\| = 1) d_k acts as the spatial derivative n.grad and div V as the spatial divergence (d_t V^t = 0). A tube cut-off along n in R^3 gives tube ends O(L^2/S) and a transverse term O(1/L) (one order better than the R^4 tubes of smallgen 8-9), so no decay RATE is needed | hand (2); integrated identity VERIFIED /tmp/r2_574_b.py (Gaussian-type static f, 181^3 grid: int psi^4 E_kk - int K psi^2 psi_k^2 = -2.7e-15 against -4.58) |
| spec alternative "static decaying violator in b > 0 or a > 0, b < -(3/2)a": does not exist (Theorem P covers these sectors) | hand |
| luminal pulses \|v\| = 1 (null translation, psi(t - x, y, z) decaying in (t - x, y, z)): rigid in every sector with a != 0, c < 3/(41 + 9\|b\|/\|a\|) (P d_s = (R/6 - N) d_s with a NULL eigenvector; \|bR\| <= (\|b\|/\|a\|)c only, since P need not be diagonalisable; same 3-D tube argument in (u,y,z)) | hand (remark 2.4; not kernelled) |
| static members WITHOUT decay (bounded geometry \|D^j f\| <= C only) outside b < 0, lam > 0 | **OPEN** (Theorem S3, small13 5.3, covers b < 0, lam > 0 without decay). 3-D analogue of Proposition D: the mean of psi_k^2 over 3-D tubes is <= C/L + C/S |

## 1. Pointwise step: K < 0 from literal A_small (hand; FORMAL clause (AB))
Rest frame (t,X), psi = f(X). H = eta^-1 Hess psi = diag(0, D^2 f) (eta = diag(-1,1,1,1), the t-row and t-column of Hess vanish), so
P = 2 psi H + (R/6 - N) Id = diag(lam_t, 2 f D^2 f + lam_t I_3), lam_t := R/6 - N, N = \|grad f\|^2 >= 0. P is a real symmetric matrix:
four real eigenvalues lam_t, lam_1..3 (eigenvectors d_t and the principal axes of D^2 f), tr P = R. A_small(c): \|b lam_t\| <= c, \|b lam_i\| <= c,
\|aR\| <= c, so **\|bR\| <= 4c**, \|e\| <= c/3. With N = R/6 - lam_t: K = -6 - 6e + 18bR - 80 b lam_t (= -6 + 2aR + 18bR - 80b lam_t), so
**K <= -6 + 82c + 18\|bR\| <= -6 + 154c**, and K <= -6 + c(82 + 18\|b\|/\|a\|) using \|bR\| <= (\|b\|/\|a\|)c. Hence sup K <= -kappa0 < 0, kappa0 = 6 - 154c,
when c < 3/77 (every (a,b)), or kappa0 = 6 - c(82 + 18\|b\|/\|a\|) when c < 3/(41 + 9\|b\|/\|a\|) (Corollary I_y's constant). b = 0: K <= -6 + 2c.
Compared with Corollary I_y (spacelike translation): there only lam_y is known to be real, so \|bR\| needs \|a\| != 0; a timelike translation makes the
whole spectrum real.

## 2. Integration step (hand)
2.1 Theorem I (pointwise, every null k): psi^4 E_kk = d_k B_k + div V + K psi^2 psi_k^2, B_k = (2+2e)psi^3 psi_k - psi^4 e_k - 4b psi^3(R/6+N)psi_k,
V = 4b psi^4 psi_k grad psi_k - 12b psi^3 psi_k^2 grad psi. Static, k = d_t + n: psi_k = n.grad f, d_k B_k = d_sigma B_k (sigma := n.X), div V = div_X V_sp.
2.2 Bounds in the class: \|psi_k\| <= C/(1+r) (r = \|X\|); R = 6 f Lap f - 12N is O(r^-2), e_k = -(a/3) d_n R = O(r^-3) (third derivatives);
\|b(R/6 + N)\| = \|b(R/3 - lam_t)\| <= 4c/3 + c: bounded. So **\|B_k\| <= C_B/(1+r), \|V\| <= C_V/(1+r)^3.**
2.3 Cut-off chi = eta2(x_perp/L) zeta(sigma/S), x_perp in R^2 orthogonal to n, 0 <= eta2, zeta <= 1 smooth, = 1 on the unit disc/interval, supported
in the doubled ones. NEC (E_kk >= 0) and Theorem I integrated over R^3 (compact support, no boundary): **kappa0 int chi psi^2 psi_k^2 <=
-int (d_sigma chi) B_k - int grad chi . V.** (i) d_sigma chi lives on S <= \|sigma\| <= 2S, \|x_perp\| <= 2L, where r >= S: <= (C/S)(4 pi L^2 . 2S)(C_B/S) = C L^2/S.
(ii) sigma-part of grad chi . V: same support, \|V\| <= C_V/S^3: smaller. (iii) transverse part: \|grad_perp chi\| <= C/L on the annulus L <= \|x_perp\| <= 2L,
all sigma: <= (C/L)(3 pi L^2) int_R C_V (sigma^2 + L^2)^{-3/2} dsigma = (C/L)(3 pi L^2)(2 C_V/L^2) = C/L. With I(L,S) := int_{\|x_perp\| <= L, \|sigma\| <= S}
psi^2 psi_k^2 (<= int chi psi^2 psi_k^2; nonnegative; monotone in L and S): **kappa0 I(L,S) <= C L^2/S + C/L for L, S >= 1** (C uniform).
Clause (C) of the kernel: I == 0. So psi_k == 0 for every n, grad f == 0, f const: g = const^-2 eta is flat, every ANEC integral is 0.
2.4 Luminal remark (hand): psi = f(u,y,z), u = t - x, s = t + x: Hess psi(., d_s) = 0, P d_s = lam_s d_s with lam_s = R/6 - N real (null eigenvector),
K = -6 - 6e + 18bR - 80 b lam_s with \|bR\| <= (\|b\|/\|a\|)c; for null k not parallel to d_s, d_k acts on (u,y,z) along a nonzero vector, and 2.3 runs
in R^3 = (u,y,z) with the Euclidean chart norm. For decaying f this gives flat. Not kernelled (same clause (C); the constant uses \|a\|).
2.5 Why the moving frame matters: in the lab chart the pulse does not decay in time, so Theorem DEC (small18 7.2, spacetime decay) and Corollary I*
(smallgen 8) do not apply; the timelike Killing vector d_t' (rest frame) replaces time decay. The boost is an eta-isometry and A_small, NEC,
A_complete and the ANEC integrals are diffeomorphism invariant, so Theorem P for static f is Theorem P for every |v| < 1.

## 3. Verification record
- /tmp/r2_574_a.py (own Christoffels/Ricci of f(x,y,z)^-2 eta, f = 1 + random rational quartic, rational point): P = 2 psi H + (R/6-N)Id, P e_t =
  (R/6-N)e_t, P symmetric, R = 6 psi box psi - 12N: all True. Theorem I (from Theorem N, two-party VERIFIED) for three null k (1,n): residual 0;
  mutation 80 -> 79: nonzero; d_t B_k = 0, d_t V^t = 0.
- /tmp/r2_574_b.py: f = 1 + 0.3 exp(-(x^2+2y^2+z^2/1.5)) + 0.2xy exp(-r^2/2 + x/3), a = 0.7, b = 1.3, n = (2,3,6)/7: int psi^4 E_kk =
  -4.580805620357894, int K psi^2 psi_k^2 = -4.580805620357891 on [-9,9]^3 (181^3): fluxes vanish (this f violates NEC, as it must).

## 4. Lean kernel `anec-small-pulse` (root StaticPulse.static_pulse; Challenge /tmp/r2_574_chal.lean sha ee81ddc8; proof /tmp/r2_574_proof.lean sha 88d8f55a, scratch-clean 0 errors 0 sorries)
Statement (verbatim defs):
ClauseAB := forall (P : Matrix (Fin 4) (Fin 4) R) (a b c R N e : R), P^T = P -> (forall i, P i 0 = if i = 0 then R/6 - N else 0) -> P.trace = R ->
  e = -(a/3) R -> |a R| <= c -> (forall lam v, v != 0 -> P *v v = lam . v -> |b lam| <= c) ->
  |b(R/6 - N)| <= c /\ |b R| <= 4c /\ -6(1+e) + b((14/3)R + 80N) <= -6 + 82c + 18|bR| /\ (77c < 3 -> -6(1+e) + b((14/3)R + 80N) < 0).
ClauseC := forall (I : R -> R -> R) kappa C, 0 < kappa -> (monotone: 1 <= L <= L', 1 <= S <= S' -> I L S <= I L' S') -> (forall L S, 0 <= I L S) ->
  (forall L S >= 1, kappa I L S <= C L^2/S + C/L) -> forall L S >= 1, I L S = 0.
theorem static_pulse : ClauseAB /\ ClauseC.
Reading: (AB) for a static member, the rest-frame matrix of g^-1 Ric is symmetric with e_0-column (R/6 - N)e_0 and trace R; real-eigenvalue
A_small bounds then force the Theorem I coefficient K < 0 (uniformly, c < 3/77). (C) the tube inequality of 2.3 forces the tube integrals to vanish.
Certifies: the spectral step (trace = sum of the real eigenvalues, via Matrix.IsHermitian.trace_eq_sum_eigenvalues), the K bound, the double limit.
NOT certified: Theorem I (sympy, two parties + 3), the tensor facts of sec. 1 (sympy, 3), the cut-off estimates 2.2-2.3 and the continuity step (hand),
the boost reduction 2.5 (hand). Proof: (AB) e_0 eigenvector via mulVec_single_one; eigenvectorBasis vectors are nonzero (norm 1); linarith.
(C) assume I L S = delta > 0, pick L' >= max(L, 4|C|/(kappa delta) + 1), then S' likewise: kappa delta <= kappa I L' S' < kappa delta.
Status: AuditK SOUND (K7, audit-K.md; also secs 1-2 hand PASS incl. 2.4); locked sha ee81ddc8; submit accepted (propext, Classical.choice, Quot.sound);
**plain verify id 281 ACCEPTED exit 0**; sol sha 88d8f55a = /tmp/r2_574_proof.lean. Paranoid: requested from AuditK.

## 5. Task #607 (SMALL-STATIC): static members without decay, sectors b > 0 and a > 0, b < -(3/2)a (every b != 0)
### 5.0 Verdict
| statement | level |
|---|---|
| **BG's hypotheses follow from literal A_small for static members (b != 0)**: in the rest frame lam_t = R/6 - N and 2 psi mu_i + lam_t (mu_i the eigenvalues of D^2 psi) are the four real eigenvalues, so **N = \|grad psi\|^2 <= 5c/(3\|b\|), \|psi D^2 psi\|_op <= c/\|b\|, \|bR\| <= 4c, \|kappa_c\| <= 34c/3** (kappa_c = 6e - 4b(R/6+N)). Only psi <= M has to be assumed; the lower bound m <= psi of Theorem BG is not used | hand (sec. 1) + **FORMAL** clause SP of `anec-small-static-bg` (plain 292 ACCEPTED) |
| **Theorem BG_s (static, bounded above, no decay)**: psi static (or steadily moving, \|v\| < 1), 0 < psi <= M, literal A_small(c) with **c < 3/77**, b != 0, NEC => flat (MC TRUE, rigid). No derivative bounds and no decay assumed. A_complete automatic (psi <= M) | hand (5.1) on Theorem I + Gen's B_k/V split (VERIFIED smallgen 9.5; own re-check /tmp/r2_607_a.py: residual 0, mutation 20 -> 19 detected) + FORMAL clauses DY, LIM |
| **static members with unbounded derivatives** (the spec's cosh(mx) profiles): EXCLUDED by literal A_small for every c (b != 0): sup N = inf contradicts N <= 5c/(3\|b\|). Static cosh(mx): \|b\|N = \|b\|m^2 sinh^2(mx) is unbounded. RefD's W_D = psi(s,x) is not static | hand (algebra in clause SP) |
| **Theorem BG_beta (slowly growing psi)**: psi static, 0 < psi <= C0(1 + r)^beta with **beta < 1/6**, literal A_small(c < 3/77), b != 0, NEC => flat. A_complete automatic (beta < 1/2) | hand (5.2) + FORMAL DY (geometric gain r = 2^-(1 - gamma beta)), LIM |
| static, psi unbounded with growth exponent 1/6 <= beta (\|grad psi\| bounded caps beta <= 1; completeness along every line needs int psi^-2 = inf, i.e. roughly beta <= 1/2) | **OPEN**. The obstruction is the 'mass' end term int (d_k^2 chi) psi^4 (1/2 - e) ~ L^2 S^{4beta-1} against the transverse gain S^beta/L |
| b = 0 (outside the task's sectors) | K = -6(1+e) < 0 still holds, but A_small gives no a priori bound on psi_k: not closed here |

### 5.1 Proof of Theorem BG_s (hand)
(1) Bounds (clause SP). With N = R/6 - lam_t: \|bN\| <= \|bR\|/6 + \|b lam_t\| <= 5c/3; 2b psi mu_i = b(2psi mu_i + lam_t) - b lam_t gives \|b psi mu_i\| <= c;
kappa_c = -2aR - (4/3)bR + 4b lam_t gives \|kappa_c\| <= 34c/3; \|e\| <= c/3; f = psi^4(1/2 - e) has \|f\| <= M^4(1/2 + c/3); \|b grad psi\| <= (5c\|b\|/3)^{1/2}.
K <= -kappa0 := -(6 - 154c) < 0 (pulse.md sec. 1).
(2) Identity. Static, k = d_t + n, sigma = n.X: Theorem I with B_k = d_k f + psi^3 psi_k kappa_c and V = 2b grad F - 20b psi^3 psi_k^2 grad psi, F = psi^4 psi_k^2. With the
3-D tube cut-off chi of sec. 2.3 (S >= L >= 1) and NEC: **kappa0 int chi psi^2 psi_k^2 <= int (d_sigma^2 chi) f - int (d_sigma chi) psi^3 psi_k kappa_c + 2b int (Lap chi) F
+ 20b int psi^3 psi_k^2 grad chi . grad psi.** Let A(L,S) = int over {\|x_perp\| <= L, \|sigma\| <= S} of psi^2 psi_k^2 (nonnegative, monotone in L and S).
(3) Estimates (\|d_sigma chi\| <= C/S, \|d_sigma^2 chi\| <= C/S^2, \|grad chi\| <= C/L, \|Lap chi\| <= C/L^2, everything supported in the (2L,2S) tube, volume <= 8 pi L^2 S):
end term <= C L^2/S; cross term <= (C/S)(L^2 S)^{1/2} A(2L,2S)^{1/2} <= A(2L,2S)/L + C L^3/S; Laplacian term <= (C\|b\|M^2/L^2) A(2L,2S); gradient term
<= (C M \|b grad psi\|/L) A(2L,2S). Hence **kappa0 A(L,S) <= (C/L) A(2L,2S) + C L^3/S**, and a priori A(L,S) <= 2 pi M^2 (5c/(3\|b\|)) L^2 S (psi_k^2 <= N).
(4) Dyadic: a_n = A(2^n L, 2^n S): a_n <= (C/(kappa0 L)) 2^-n a_{n+1} + (C L^3/(kappa0 S)) 4^n, a_n <= C1 L^2 S 8^n. Clause DY (q = C/(kappa0 L), r = 1/2, g = 4, G = 8):
A(L,S) <= K(L) C L^3/(kappa0 S) for all S >= L. Clause LIM (S -> inf): A == 0. So psi_k == 0 for every n: psi const, flat.
### 5.2 Proof of Theorem BG_beta (hand)
On the (2L,2S) tube (S >= L >= 1) r <= 4S, so psi <= C S^beta. The estimates of 5.1(3) become, with theta := S^beta/L <= 1: Laplacian + gradient terms
<= C theta A(2L,2S); end term <= C L^2 S^{4beta-1}; cross term <= (C/S)(L^2 S^{1+4beta})^{1/2} A^{1/2} <= theta A(2L,2S) + C L^2 S^{4beta-1}/theta. So
**kappa0 A(L,S) <= C theta A(2L,2S) + C L^3 S^{3beta-1}** (1/theta = L/S^beta >= 1). Fix gamma with **3/(1 - 3beta) < gamma < 1/beta** (possible iff beta < 1/6; then gamma > 3).
Scales L_n = 2^n L, S_n = L_n^gamma: 2S_n <= S_{n+1}, theta_n = L^{gamma beta - 1} 2^{-n(1 - gamma beta)} <= 2^{-n(1 - gamma beta)}, rho := 3 + gamma(3beta - 1) < 0,
so the source is <= C L^rho (g = 1); a priori a_n <= C L^{2 + gamma(1+2beta)} (2^{2 + gamma(1+2beta)})^n (psi^2 psi_k^2 <= C S^{2beta} N). Clause DY with q = C/kappa0,
r = 2^{-(1 - gamma beta)}, g = 1, G = 2^{2+gamma(1+2beta)}: **A(L, L^gamma) <= K C L^rho / kappa0 -> 0** as L -> inf (K independent of L). Clause LIM: A == 0, flat.
### 5.3 Lean kernel `anec-small-static-bg` (root StaticBG.static_bg; Challenge /tmp/r2_607_chal.lean; proof /tmp/r2_607_proof.lean, scratch-clean 0 errors 0 sorries)
ClauseSP := forall a b c R N e lamt mu psi, 0 < psi -> lamt = R/6 - N -> e = -(a/3)R -> |aR| <= c -> |b lamt| <= c -> |bR| <= 4c -> |b(2 psi mu + lamt)| <= c ->
  |bN| <= 5c/3 /\ |b(psi mu)| <= c /\ |6e - 4b(R/6 + N)| <= 34c/3.
ClauseDY := forall q r g G, 0 <= q -> 0 < r -> r < 1 -> 0 <= g -> g <= G -> 1 <= G -> exists K, forall (a : N -> R) B eps, 0 <= eps -> (forall n, 0 <= a n) ->
  (forall n, a n <= B G^n) -> (forall n, a n <= q r^n a(n+1) + eps g^n) -> a 0 <= K eps.
ClauseLIM := forall A, (monotone on [1,inf)^2) -> (forall L S, 0 <= A L S) -> (forall delta > 0, forall L0 S0, exists L S, L0 <= L /\ S0 <= S /\ A L S <= delta) ->
  forall L S >= 1, A L S = 0.   theorem static_bg : ClauseSP /\ ClauseDY /\ ClauseLIM.
Certifies: the coefficient bounds from the real spectrum, the dyadic iteration with any geometric gain (K independent of B and of the source; generalises Gen's
`anec-small-dyadic` clause 1, gain 1/2), the monotone limit. NOT certified: Theorem I and the split (sympy, two parties + /tmp/r2_607_a.py), the cut-off estimates
5.1(3)/5.2 (hand), |bR| <= 4c (FORMAL in `anec-small-pulse` clause AB), the continuity step psi_k == 0 => flat (hand).
Proof (DY): pick n0 with q r^n0 G <= 1/2; for n >= n0, a_n/G^n <= 2^-m B + 2eps by induction on m, so a_{n0} <= 2 eps G^n0; then backwards
a_{n0-j} <= Q^j (2G^n0 + j H^n0) eps, Q = max(q,1), H = max(g,1). Status: AuditK SOUND K16 (and 5.1, 5.2 hand PASS); locked sha aec4242e; submit accepted
(propext, Classical.choice, Quot.sound); **plain verify id 292 ACCEPTED exit 0**; sol sha 824b204d = /tmp/r2_607_proof.lean. Paranoid: requested from AuditK.
### 5.4 Dead end for beta >= 1/6 (recorded)
Weight psi^-s (0 < s < 3) in front of psi^4 E_kk moves the end term to psi^{4-s} and would allow beta < 1/(6-s). Exact identity, averaged over an orthonormal frame
of directions n (VERIFIED /tmp/r2_607_b.py, generic quartic psi, s = 5/2 and 7/4, residual 0, mutation detected): psi^-s psi^4 E_kk (avg) = divergences
+ (1/3)psi^{2-s} N [K + s(2+2e) - 4sb(R/6+N) + s(3-s)e] + (s/3) psi^{2-s} e (R/6 + 2N) + s[(2b/3)psi^{3-s} grad psi.grad N - 4b psi^{2-s} N^2].
The zero-order term (s/3)psi^{2-s} e R/6 = -(s a/54) psi^{2-s} R^2 has a sign only for a >= 0 and only AFTER averaging over directions (single direction:
s e psi^{3-s} psi_kk, no sign). Averaging needs one cut-off for all directions, while the end term needs tubes elongated along each n (ball cut-offs give
the end term ~ R^{1 + beta(4-s)}). So the weight does not close any further growth range. Lesson: the 'mass' end term int (d_k^2 chi) f is the only obstruction
for unbounded static psi; a sign for it (positive-mass type) or a direction-uniform cut-off would be needed.
## 6. Task #637 (SMALL-STATIC2): unbounded static members (growth exponent >= 1/6), the alpha = 0 and beta = 0 static cases (auditor AuditN)
### 6.0 Verdict
| statement | level |
|---|---|
| **Theorem Z (alpha = 0, static; NO bound and NO growth condition on psi)**: psi static (or steadily moving, \|v\| < 1), a = 0, every b, literal A_small(c) with **c < 3/20**, NEC, A_complete => flat (MC TRUE, rigid). Mechanism: NEC + A_small make D^2 psi positive semidefinite POINTWISE (psi convex on R^3); a non-constant convex psi grows linearly along some line, so that null line is incomplete | hand (6.1, AuditN PASS) + **FORMAL** `anec-small-static-convex` clauses EIG, LINE (AuditN SOUND; locked c5c2e807; plain 302 ACCEPTED exit 0) |
| beta = 0, static, every a (in fact every member, static or not): Theorem C (small16 sec. 2, FORMAL `anec-small-covariant-pump` (B), plain 213) needs b\|P'k\|^2 <= 0 on the line, trivially true at b = 0: c <= 3/4, NEC, A_complete => psi_k == 0 on every null line => flat | citation (no new step) |
| **exact ANEC on a static null line**: T = Ein, k_aff = psi^2 k, d lambda = psi^-2 d sigma: **int T(k_aff,k_aff) d lambda = int 2 psi psi'' d sigma = 2[psi psi'] - 2 int psi'^2 d sigma**. On a line with psi ~ \|sigma\|^beta at both ends: beta < 1/2 => T_kk integrable, [psi psi'] -> 0, ANEC = -2 int psi'^2 < 0 unless psi' == 0; beta > 1/2 => T_kk not integrable (MC vacuous) and the line is null-incomplete anyway | hand (R_kk = 2 psi_kk/psi for eta-null k) |
| **a != 0, b != 0, psi unbounded with growth exponent >= 1/6** (BG_beta covers beta < 1/6) | **OPEN**. Exact obstruction (6.2): convexity holds for H := psi(2 - e) = 2psi + 2a psi^2 Lap psi - 4a psi N up to O(c)\|D^2 psi\|, not for psi |
### 6.1 Proof of Theorem Z (hand; steps EIG and LINE are the kernel)
(1) Static NEC form (Theorem N with P' = mu' Id + 2 psi H, H k = (0, S n), S = D^2 psi, mu' = -R/6 - N; VERIFIED /tmp/r2_637_a.py, own full tensor:
eta(P'k,P'k) = 4 psi(mu' n.Sn + psi\|Sn\|^2), and the spatial eigenvalues of P are 2 psi mu_i + lam_t): for k = d_t + n,
**psi E_kk = (2 + 2e + 4b mu') n.Sn - 2 psi_k e_k - psi e_kk + 4b psi \|Sn\|^2.** At a = 0: e == 0, so psi E_kk = (2 + g) n.Sn + 4 q \|Sn\|^2, g = 4b mu', q = b psi.
(2) A_small: \|b mu'\| = \|b(R/3 - lam_t)\| <= 4c/3 + c, so \|g\| <= 28c/3; \|b psi mu_i\| <= c (pulse.md 5.1). On an eigenvector n of S (eigenvalue mu): psi E_kk = mu(2 + g + 4b psi mu)
with 2 + g + 4b psi mu >= 2 - 28c/3 - 4c > 0 (c < 3/20), so NEC gives mu >= 0: **S >= 0 at every point** (kernel EIG).
(3) Along each null line (t, x0 + t n): f(t) = psi, f'' = n.Sn >= 0; A_complete: the affine parameter (lambda' = f^-2) is unbounded both ways. Kernel LINE: f' == 0.
Every direction n, every x0: grad psi == 0, psi const, flat. b = 0 included (then q = g = 0). No use of decay, of psi <= M or of a growth bound.
### 6.2 Why a != 0 stays open here (obstruction, recorded)
With H = psi(2 - e): psi E_kk = d_k^2 H + (3e + 4b mu') psi_kk + 4b psi\|Sn\|^2 (exact, from (1)). So NEC <=> **D^2 H >= -(3e + 4b mu') S - 4b psi S^2** (as quadratic
forms): H is convex up to an error O(c)\|S\|, but S = D^2 psi and D^2 H differ by D^2(psi e) = 4th-order jets of psi, which A_small does not control; \|H - 2psi\| <= (c/3)psi is
only a zero-order closeness. Pointwise convexity of psi fails (local pumping, small11/small13), weak (integrated) convexity of psi carries the error (c/3)int\|D^2 phi\|psi,
which is not small against int phi\|S\| at large scales; the tube identities of sec. 5 stop at beta < 1/6. Candidate violators must use the scalaron terms
2 psi_k e_k + psi e_kk (a != 0) to pay for a concave direction of psi along a line on which psi psi' -> 0 (by the ANEC formula, exactly the violators).
### 6.3 Lean kernel `anec-small-static-convex` (root StaticConvex.static_convex; Challenge /tmp/r2_637_chal.lean; proof /tmp/r2_637_proof.lean, scratch-clean 0 errors 0 sorries)
ClauseEIG := forall (S : Matrix (Fin 3) (Fin 3) R) g q c, S^T = S -> c < 3/20 -> |g| <= 28c/3 -> (forall lam v, v != 0 -> S *v v = lam . v -> |q lam| <= c) ->
  (forall v, 0 <= (2 + g)(v . S v) + 4q (S v . S v)) -> forall v, 0 <= v . S v.
ClauseLINE := forall f f1 f2 lam : R -> R, f' = f1, f1' = f2 (HasDerivAt, everywhere) -> 0 <= f2 -> 0 < f -> lam' = (f^-1)^2 -> lam unbounded above -> lam unbounded below ->
  forall t, f1 t = 0.   theorem static_convex : ClauseEIG /\ ClauseLINE.
Certifies: the pointwise convexity step (via the eigenbasis and Matrix.IsHermitian.posSemidef_iff_eigenvalues_nonneg) and the 1-D rigidity of a convex profile along
a complete null line (linear lower bound by the mean value theorem; G = lam + 1/(s(A + s(t - t0))) is nonincreasing, so lam is bounded above; the other sign by reflection).
NOT certified: Theorem N (sympy, two parties), the static pump formula (sympy /tmp/r2_637_a.py), the A_small bookkeeping \|g\| <= 28c/3, \|b psi mu\| <= c (hand + clause SP of
`anec-small-static-bg`), the affine parameter of conformal null geodesics (lambda' = psi^-2, hand). Status: AuditN SOUND (own full-Christoffel check /tmp/r2_654_z.py of the
static NEC form; 6.1-6.2 and the ANEC formula PASS); submit accepted (standard axioms); **plain verify id 302 ACCEPTED exit 0**, sol 09ce903f. Paranoid requested.
## 7. Task #663 (SMALL-STATIC3): static violator attempt, a != 0, b != 0, unbounded psi (auditor AuditN)
### 7.0 Verdict
| statement | level |
|---|---|
| no static violator constructed. Every candidate mechanism is excluded or costs NEC (7.2); a violator must have curvature varying on the SCALARON length sqrt\|a\| on a large set (Theorem Z') | — |
| **Theorem Z' (scalaron-scale smoothness => rigid, a != 0, every b)**: static psi, literal A_small(c) with 43c/3 < (2 - kappa)/2, NEC, and \|\|D^2(psi e)\|\|_op <= kappa \|\|D^2 psi\|\|_op pointwise (kappa < 1; physically: curvature varies on physical lengths >> sqrt\|a\|, ratio ~ \|a\| psi^2/l^2), growth psi <= C(1+r)^beta with beta < alpha* := (1 - eps')/(1 + eps'), eps = (43c/3)/(2 - kappa), eps' = eps/(1 - 2eps) => flat. No completeness needed; alpha* -> 1 as c -> 0 (c = 0.01, kappa = 1/2: alpha* = 0.79) | hand (7.1, AuditN PASS) + **FORMAL** `anec-small-static-pucci` clauses PUC, BAR, HAD (AuditN SOUND; plain 310 ACCEPTED exit 0) |
| exact incompatibility for a violator: H = psi(2 - e) obeys D^2 H >= -(3e + 4b mu')S - 4b psi S^2; it fails to be (Pucci-)convex only where the 4th-jet term D^2(psi e) is comparable to D^2 psi, i.e. only through scalaron-scale structure | hand (6.2 + 7.1) |
| two-scale test of that structure: a scalaron-mode ripple h = eps cos(p.x), \|p\|^2 = 1/a (a > 0; for a < 0 the static scalaron is evanescent and a ripple violates NEC at FIRST order) is invisible at first order in every direction, and at second order costs, after the free second-order correction f removes all cos(2p.x) terms, **E^(2) = -3 eps^2 (p.n)^2 + d_k^2(slow)** (smallgen sec. 1 (F), VERIFIED two parties; phase average by hand). Ripples therefore make the background concavity worse; the slow part must itself be convex at leading order. INFERENCE: no static violator in the perturbative (c -> 0) two-scale regime | VERIFIED formula + hand averaging; conclusion INFERENCE |
| rigorous exclusion of static violators with unbounded psi and anomaly-scale structure (a != 0, b != 0, growth >= 1/6) | **OPEN** (no violator, no proof) |
### 7.1 Proof of Theorem Z' (hand; kernel steps in brackets)
T := D^2 H = 2S - U, U = D^2(psi e), S = D^2 psi, M := \|\|S\|\|_op. NEC (6.2): v.Tv >= -g v.Sv - 4b psi \|Sv\|^2 with \|g\| = \|3e + 4b mu'\| <= 31c/3 and \|4b psi\|Sv\|^2\| <= 4cM
(\|b psi lam_i\| <= c), so every eigenvalue tau_i of T is >= -A M, A = 43c/3. A unit eigenvector u of S with \|lam\| = M gives lam = (u.Tu + u.Uu)/2, so (2 - kappa)M <= max\|tau_i\|.
[PUC] tr T >= 0 and tau_i >= -eps' tr T: H is a smooth subsolution of the uniformly elliptic Pucci-type operator F(X) = lam_min(X) + eps' tr X.
[BAR] v = A0 + B\|x - x0\|^alpha (B > 0, alpha < alpha*) has F(D^2 v) < 0 on every annulus; at an interior maximum of H - v, D^2 H <= D^2 v and F monotone give
F(D^2 H) < 0, impossible; so H <= v on the annulus when it holds on the boundary (B -> B + delta for the case B = 0). Hence, with m(r) = max_{\|x - x0\| = r} H
(nondecreasing since tr T >= 0, i.e. H subharmonic): m(r) <= m(r1) + max(0, m(r2) - m(r1))(r^alpha - r1^alpha)/(r2^alpha - r1^alpha). H <= (2 + c/3)psi <= C r^beta.
[HAD] m(r) = m(r1) for all r >= r1; the strong maximum principle for the subharmonic H makes H constant. Then T = 0, so M <= max\|tau_i\|/(2 - kappa) = 0: S == 0,
psi affine and positive on R^3, hence constant: flat.
### 7.2 Mechanisms checked (hand)
(i) Static analogues of RefD's b > 0 tubes (cosh(mx)) are excluded by literal A_small (N is a real eigenvalue, pulse.md 5.0). (ii) Bounded psi: Theorem BG_s. (iii) alpha = 0:
Theorem Z. (iv) Slowly varying growth profiles psi ~ r^beta: all anomaly corrections are O(\|a\|R, \|b\| lam) = O(r^{2beta-2}) relative, so NEC needs D^2 psi >= -o(1)\|D^2 psi\|;
radial concavity beta(beta - 1) r^{beta-2} is not payable (Theorem Z' with kappa -> 0). (v) Scalaron ripples: second order -3 eps^2 (p.n)^2 (7.0). (vi) b-pump 4b psi\|Sn\|^2:
relative size \|b psi Sn\| <= c, and its phase average with the 4b mu' psi_kk term vanishes for scalaron ripples (the 4b div(h_k grad h_k) term of (F)).
### 7.3 Lean kernel `anec-small-static-pucci` (root StaticPucci.static_pucci; Challenge /tmp/r2_663_chal.lean; proof /tmp/r2_663_proof.lean, scratch-clean 0 errors 0 sorries)
PUC: reals t1 t2 t3 (eigenvalues of T), M, A, kappa with t_i >= -A M, (2 - kappa)M <= max\|t_i\|, A/(2 - kappa) < 1/2 => 0 <= sum t_i and t_i >= -eps' sum t_i.
BAR: B alpha(alpha-1) r^(alpha-2) + eps'(B alpha(alpha-1) r^(alpha-2) + 2 B alpha r^(alpha-2)) < 0 when (alpha - 1) + eps'(alpha + 1) < 0.
HAD: m nondecreasing on [r1, inf), m(r2) <= C r2^beta, 0 < beta < alpha, and the barrier inequality for all r < r2 => m(r) = m(r1) (r2 -> inf via rpow limits).
NOT certified: the NEC form (Theorem N, sympy; AuditN own full-Christoffel check, sec. 6), the matrix facts (Rayleigh quotient, eigenvector of S with \|lam\| = M), the comparison
principle and the strong maximum principle (classical, hand), the two-scale analysis 7.0/7.2 (INFERENCE). Status: AuditN SOUND (and 7.1 hand PASS); locked sha e3ea17cc;
submit accepted (standard axioms); **plain verify id 310 ACCEPTED exit 0**, sol 8ede6bf0. (Ids 311-318: duplicate plain runs started by a polling script of mine that
omitted verification_id; 311-317 also ACCEPTED exit 0, same source; no source change.)
