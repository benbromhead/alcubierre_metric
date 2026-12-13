# small18.md — SMALL-FRAME: eigenframe rapidity (type I) and transverse NEC on type IV diamonds, b < 0 (task #506, Frame; auditor AuditJ)

Tags as decisions.md item 2. Notation as small16/smallgen: g = psi^-2 eta on R^4, a = alpha, b = beta, e = -(a/3)R, N = eta(dpsi,dpsi),
H = eta^-1 Hess psi, P = g^-1 Ric = 2 psi H + (R/6 - N) Id, P' = P - R/3, k a constant eta-null chart vector, ' = d/dt along x0 + t k,
Theorem N: psi E_kk = (2+2e)psi'' - 2psi'e' - psi e'' + (b/psi)|P'k|^2, eta(P'k,k) = 2 psi psi''. Lam' := c'/|b|, c' = c(1 + 5|b|/(6|a|))
bounds |real eigenvalues of P'| and |real parts of complex pairs of P'| (small16 Corollary P).

## 0. Verdict
| statement | level |
|---|---|
| R1 (literal A_small(c) and A_complete) for general members, a<0,b<0 and a>0,-(3/2)a<b<0 | **OPEN** (no violator, no proof). Items (1) and (2) below do not combine into R1: see 4 |
| **(1a) rapidity law (type I, simple spectrum)**: E' = -2 psi sum_j k_j D^3psi(e_j,u,k)/(lam_T - lam_j) (u, e_j eigenframe of P, k = E u + sum k_j e_j). The rapidity is driven by THIRD derivatives over eigenvalue gaps | hand (Hellmann–Feynman, 3 lines, 1.1) |
| **(1b) no local Riccati for E**: at any point, every 3-jet of psi (hence any E', E'') with A_small holding strictly is compatible with strict NEC in all null directions on a neighbourhood (4-jet absorbs everything). Any control of E must be global | hand (1.2) |
| **(1c) E is unbounded along complete lines inside CLOSED classes**: class K2 psi = F(-2su) (O(1,1) x E(2)-invariant; subclass of the plane class, closed by Theorem Q + FORMAL `anec-small-planeq`): along k = d_s, u = u0 != 0, E = sqrt(\|u0\|/(2\|s\|)) diverges at the null plane s = 0 (type I -> II interface). Rigidity there never uses E; it is a monotone FLUX | VERIFIED /tmp/r2_506_a.py (eigenvectors X2, X2perp, x exact) + hand |
| **Theorem K2** (new short proof in the K2 subclass, every (a,b), b != 0): psi = F(-2su) > 0, F <= M, literal A_small(c) with **c < 9/13**, NEC along ONE in-plane null line with u0 != 0 => F' == 0, g flat (MC TRUE, rigid). Identity: psi E_kk = 4A^2 Q1 + w Q2 (A = eta(k,X2), w = \|k_perp\|^2), Q1 = (2+2e)F'' - 2F'e' - Fe'' + 16b sigma F'^2 F'', **F^3 Q1 = Phi' + K F^2 F'^2**, Phi = F^3((2+g)F' - Fe'), g = 2e + (4b/3)N, **K = -6 + 2aR - (2/3)b lam_X - 2b lam_Xp + 4b lam_perp** (all real eigenvalues) | identity VERIFIED /tmp/r2_506_a.py (residual 0; mutation 16 -> 15 detected); decisive step **FORMAL** `anec-small-lorentz-rigid` (root `LorentzRigid.lorentz_rigid`, plain 223 ACCEPTED) applied verbatim; bounds hand (2) |
| **(2a) Lemma IV (exact, type IV)**: P' = alpha' Id + omega J on the timelike 2-plane Pi, mu'_2, mu'_3 on Pi^perp. For every null k: **\|P'k\|^2 = omega^2 nu + sum_i (mu'_i - alpha')^2 k_i^2 + 2 alpha' eta(P'k,k)**, nu := \|k_perp\|^2_eta = -\|k_Pi\|^2; eta(P'k,k) = -alpha' nu + omega j + sum mu'_i k_i^2, j := eta(k_Pi, J k_Pi) | VERIFIED /tmp/r2_506_b.py (canonical form, residual 0, mutation detected) |
| consequence (b < 0): every null direction off Pi carries the cost \|b\| omega^2 nu/psi, QUADRATIC in omega (Lemma T4 of small16 sec. 10.3 is linear in omega, in-plane only). With rho := \|j\|/nu (in-plane rapidity of k_Pi in the canonical frame): \|P'k\|^2 >= nu(omega^2 - 2 Lam' rho \|omega\| - 4 Lam'^2) | VERIFIED (same script: 2e4 random canonical forms, min margin +0.008) |
| **(2b) Lemma T4perp (thin type IV diamonds, rigorous 1-D)**: b < 0, NEC, A_small(c), m <= psi <= M. On a null segment I of chart length l where P is type IV with \|omega\| >= W >= W*, nu >= nu0 > 0, \|j\| <= rho0 nu: **l <= sqrt(48 M Delta/(\|b\| nu0))/W** and **int over the middle half of I of \|omega\| dt <= sqrt(64 M Delta/(3\|b\| nu0))**, uniformly in omega and l (Delta := 2(M - m) + 2Mc/3) | hand (2.3); 1-D step elementary (tent test function) |
| what (2b) buys | the boost-hidden contribution of type IV to n_k, integrated over the middle half of a diamond, is <= sup\|<grad psi, J k_Pi>\| sqrt(64MDelta/(3\|b\|nu0))/m^2: BOUNDED, versus the sqrt(c\|omega\|) growth left by Lemma T4. Residual gaps: (i) a logarithmic loss at the diamond edges; (ii) rho0 (in-plane rapidity of k_Pi) is itself boost-hidden; (iii) infinitely many diamonds along a complete line | hand |

## 1. Type I: the eigenframe rapidity
1.1 (hand) P u = lam_T u, eta(u,u) = -1, simple spectrum. Differentiate along k, pair with e_j: eta(e_j, u') = eta(e_j, (d_k P)u)/(lam_T - lam_j);
the Id part of d_k P = 2psi_k H + 2psi d_k H + d_k(R/6 - N) Id drops (eta(e_j,u) = 0) and H(e_j,u) = 0 (common eigenframe), so with
E = -eta(u,k): **E' = -eta(u',k) = -2 psi sum_j k_j psi_{,abc} e_j^a u^b k^c/(lam_T - lam_j).**
1.2 (hand) Theorem N contains psi e_kk = -(a/3) psi R_kk, and R = 6 psi box psi - 12N gives R_kk = 6 psi (box psi)_kk + (terms of jet order <= 3).
Given any 3-jet at p with A_small strict at p (A_small sees only the 2-jet), choose the 4-jet with (box psi)_{,ab} = lam delta_ab (Euclidean, some frame;
box is onto the quadratics): psi E_kk contains 2a psi^2 lam \|k\|_E^2, which for sign(a) lam large dominates every other term (quadratic forms in
k with fixed coefficients). Strict NEC at p, hence on a ball. So E'(p), E''(p) are unconstrained by A_small + NEC on any neighbourhood.
1.3 (hand) Where E stays bounded nothing is gained at line level either: in type I, \|P'k\|^2 >= 2 lam'_T S + S^2/E^2 (small16 7.2), and the
Riccati functional of Theorem C then carries a constant forcing c'^2 E^2/(\|b\| psi); by scaling (INFERENCE) the non-rigid line data of
small16 4(ii) survive at oscillation amplitude eps <~ c' E/sqrt\|b\|. E-boundedness is neither provable locally (1.2) nor, at line level, sufficient (1.3).
1.4 (VERIFIED /tmp/r2_506_a.py + hand) Class K2, psi = F(sigma), sigma = -2su = eta(X2,X2), X2 = s d_s + u d_u: exact eigenvectors
X2 (lam_X = 4FF' + 8 sigma FF'' + R/6 - N), X2perp = s d_s - u d_u (lam_Xp = 4FF' + R/6 - N), d_x, d_y (lam_perp = R/6 - N);
R = 24FF' + 24 sigma FF'' - 48 sigma F'^2, N = 4 sigma F'^2. Type I off sigma = 0, type II on sigma = 0 if F''(0) != 0, never type IV.
Along k = d_s, u = u0: the timelike eigenvector is X2 (s u0 > 0) or X2perp (s u0 < 0), and E = \|u0\|/sqrt\|sigma\| = sqrt(\|u0\|/(2\|s\|)).

## 2. Proofs
2.1 Theorem K2 (hand on VERIFIED identities). Line x = (s0 + t, u0, x0, y0), u0 != 0: sigma = -2u0(s0 + t) runs over R affinely, A = eta(k,X2) = -u0.
NEC on the line <=> Q1(sigma) >= 0 for all sigma. A_small at the points (s, u0) (all three eigenvalues real there, also at sigma = 0 where
lam_X = lam_Xp): \|e\| <= c/3; \|bR\| = \|b(lam_X + lam_Xp + 2 lam_perp)\| <= 4c; \|bN\| = \|b(R/6 - lam_perp)\| <= 5c/3; \|g\| <= 2c/3 + (4/3)(5c/3) = 26c/9;
\|b FF'\| = \|b(lam_Xp - lam_perp)\|/4 <= c/2; \|K + 6\| <= 2c + (2/3 + 2 + 4)c = 26c/3. So Phi' = F^3 Q1 - K F^2F'^2 >= kappa F^2 F'^2, kappa = 6 - 26c/3 > 0.
F <= M gives int F^-2 = +inf at both ends. `lorentz_rigid` with (kappa, G, E, M, B) = (6 - 26c/3, 26c/9, c/3, M, c/(2\|b\|)), F1 = F', e1 = e',
Phi1 = Phi' (all smooth since F is): F' == 0. b = 0: Theorem C (FORMAL `anec-small-covariant-pump` (B)) directly. Completeness of all other null lines is
implied by F <= M. Relation: the plane class already gives c0 = 3/20 without F <= M (audit-G.md, plane Theorem Q entry); Theorem K2 is a cross-check with a larger c
and ONE line; its point here is 1.4: rigid despite unbounded E.
2.2 Lemma IV: algebra of the canonical form (2a); the lower bound uses \|alpha'\|, \|mu'_i\| <= Lam', \|j\| = rho nu, drops sum (mu'_i - alpha')^2 k_i^2 >= 0:
-2alpha'^2 nu + 2alpha' omega j + 2alpha' sum mu'_i k_i^2 >= -nu(2 Lam' rho\|omega\| + 4 Lam'^2). Also \|psi''\| = \|eta(P'k,k)\|/(2psi) <= nu(2Lam' + rho\|omega\|)/(2psi).
2.3 Lemma T4perp. b < 0, NEC: (2+2e)psi'' - 2psi'e' - psi e'' >= (\|b\|/psi)\|P'k\|^2. Put f := psi e, h := 2psi - f; exact: (2+2e)psi'' - 2psi'e' - psi e''
= h'' + 3e psi''. For \|omega\| >= W* := max(4Lam' rho0 + 3Lam', 4cM rho0/(\|b\| m), sqrt(8cM Lam'/(\|b\| m))): \|P'k\|^2 >= nu omega^2/2 and
3\|e\|\|psi''\| <= c nu(2Lam' + rho0\|omega\|)/(2m) <= \|b\| nu omega^2/(4M), hence **h'' >= \|b\| nu0 omega^2/(4M) on I.** osc(h) <= Delta (m <= psi <= M, \|e\| <= c/3).
Tent phi = (t - t0)(t0 + l - t): int_I phi h'' = -2 int_I h + l(h(t0) + h(t0 + l)) <= 2 l Delta, so int_I phi omega^2 <= 8 M l Delta/(\|b\| nu0).
(i) omega^2 >= W^2 and int phi = l^3/6 give l^2 <= 48 M Delta/(\|b\| nu0 W^2). (ii) phi >= 3l^2/16 on the middle half: int_mid omega^2 <= 128 M Delta/(3\|b\| nu0 l),
Cauchy–Schwarz over length l/2: int_mid \|omega\| <= sqrt(64 M Delta/(3\|b\| nu0)). Uses only m <= psi <= M and A_small; no bound on e' or psi'.

## 3. Dead ends / lessons
- "Bound E first" is not an intermediate step: E is driven by D^3 psi over eigenvalue gaps (1.1), free under local NEC (1.2), insufficient (1.3),
  and unbounded in rigid classes (1.4). Every closed class (L, K2/plane, spherical rays) closes through a 1-D monotone flux or ray drift whose
  coefficients are REAL eigenvalues and first-order invariants (in K2: the pump b|P'k|^2/psi = 4A^2 * 16b sigma F'^2 F'' integrates to
  -(16b/3)FF' - 4bN, both real-eigenvalue combinations because of the translation symmetry). The general obstruction stays d_k lam_T (small16 7.1).
- Type IV is harmless off-plane for b < 0 (quadratic cost, 2a) and only in-plane directions pump (bounded by Lemma P); the boost-hidden
  variable moves from E (type I) to rho = in-plane rapidity of k_Pi (type IV). Neither is controlled by literal A_small.
- Edge loss in (2b): the tent weight cannot be removed without a bound on h' = (2psi - psi e)' at the diamond ends (Theorem B-type C^1 data).

## 4. Combination with Theorems N / I (spec's final step)
Not possible as stated: Theorem I (smallgen) needs, in the decaying class, \|b\| sup(-N) < (6 - O(c))/80, i.e. a GLOBAL gradient bound. A
Theorem-Q mechanism for it needs the boost-hidden part of n_k = ((lam_T - R/6)psi_k + <grad psi, A_T k>)/psi^2 controlled along a whole null
half-line: type IV is now controlled per diamond (2b) but not across infinitely many diamonds nor at their edges, and type I needs E (or a
sign), which 1.2 shows is not locally available. Next (not started): (a) a covering argument for (2b) with h' bounded via the line flux of
Theorem C (W = e^{-e}psi((2+2e)psi' - psi e')) instead of C^1 data; (b) a Theorem-Q mechanism whose line direction is chosen adaptively
(k off Pi with rho bounded exists at every type IV point, 2a), followed through the change of type.

## 5. Audit / Lean record
Scripts: /tmp/r2_506_a.py (K2 reduction, eigenvectors, flux identity, mutation), /tmp/r2_506_b.py (Lemma IV, bound scan). No new Lean kernel:
Theorem K2's decisive step is the FORMAL `anec-small-lorentz-rigid` (plain 223 ACCEPTED; AuditJ paranoid in progress #2447), hypotheses mapped
in 2.1. Audit requested from AuditJ: 1.1-1.2 (hand), 2.1 mapping + constants, 2a identity, 2.3.
Update: **AuditJ J32 PASS #2466** (own code /tmp/r2_440_o.py: K2 identity, eigenvectors, flux with mutation 4b -> 5b detected; Lemma IV; hand: 1.1, 1.2,
2.1 constants and lorentz_rigid mapping, 2.2, 2.3). `anec-small-lorentz-rigid` paranoid id 245 ACCEPTED (6 kernels): TERMINAL.

## 6. Task #538 (SMALL-FRAME2): a global argument for the type I rapidity, the type IV gaps, violator template
### 6.0 Verdict
| statement | level |
|---|---|
| **Corollary I_y (new; every (a,b), a != 0)**: psi_y == 0 (spacelike translation symmetry), psi - 1 = O(r^-p), p > 1, with derivatives to order 3 one order faster each, r = Euclidean norm in (s,u,x); literal A_small(c) with **c < 3/(41 + 9\|b\|/\|a\|)**; NEC of the classical source => psi == 1 (flat; MC TRUE, rigid). A_complete automatic (m <= psi <= M) | hand on VERIFIED + audited Theorem I (smallgen sec. 1, AuditJ #2226); 6.1 |
| reading: a GLOBAL argument in which the rapidity never appears: type I with unbounded E and type IV of any omega are covered, because in Theorem I every boost-hidden component sits in a divergence and the only surviving coefficient K holds N, which a translation symmetry turns into a real eigenvalue | hand |
| class B1 psi = F(q,x), q = -2su (boost + y-translation; E unbounded along every line k = d_s): **psi E_ss = 4u^2 Q, Q = (2+2e)F_qq - 2F_q e_q - F e_qq + 4b F_qq(4qF_q^2 + F_x^2 - F F_xx) + 4b F F_qx^2** | VERIFIED /tmp/r2_538_a.py (full tensor via Theorem N, three random rational 4-jets, residual 0; R formula residual 0) |
| B1, line family k = d_s integrated over (q,x) with weight F^3 (**sign corrected after AuditJ J36 #2523**): **F^3 Q = d_q Phi + d_x J + F^2 F_q^2 [-6(1+e) - 4b((4/3)F F_q + 4q F_q^2 + 15 F_x^2)] - 56 b F^3 F_q F_x F_qx**. Within the homogeneous flux ansatz (all F-degree-6 q- and x-fluxes with jets up to order 3) the remainder is UNIQUE (not independently checked). The transverse term 4bF F_qx^2 of Q drops out completely (no F_qx^2 in the remainder). For b < 0 the remainder carries +60\|b\|F_x^2 F^2F_q^2 (the analogue of Theorem I's 80bN; bad for b < 0) and the uncontrolled cross term +56\|b\|F^3F_qF_xF_qx | VERIFIED /tmp/r2_538_b.py (linear solve: r1 = 0, r2 = -14, r3 = -15 forced), /tmp/r2_538_c.py (explicit fluxes, residual 0, mutation detected); AuditJ Euler-operator check #2523 |
| non-decaying B1 (the only B1 members: boost invariance and decay force F == 1) | **OPEN**: exact obstruction = the cross term above; violator template sent to Boost (#525) |
| type IV gaps | (b) the in-plane rapidity is no separate gap: rho\|omega\| = \|2psi psi'' + alpha' nu - sum mu'_i k_i^2\|/nu, so large rho\|omega\| IS large \|psi''\|, i.e. the universal pump 4c'\|psi''\| of (R) (6.2). (a) the edge log loss and (c) infinitely many diamonds remain; both concern only the n_k (gradient-bound) route. Corollary I_y shows that this route is unnecessary wherever N is eigenvalue-controlled | hand (6.2) |
| R1, general b < 0 members (no symmetry, or non-decaying) | **OPEN** |

### 6.1 Proof of Corollary I_y (hand)
(i) psi_y == 0 => Hess psi(., d_y) = 0 => P e_y = (R/6 - N) e_y: **lam_y := R/6 - N is a real eigenvalue**, \|b\|\|R/6 - N\| <= c. (ii) Theorem I (pointwise, every
null k): psi^4 E_kk = d_k B_k + div V + K psi^2 psi_k^2, K = -6(1+e) + b((14/3)R + 80N). All terms are y-independent, so d_y-components drop out and
the identity integrates over the Euclidean ball B_r of R^3 (s,u,x): fluxes B_k = O(r^(-p-1)), V = O(r^(-2p-3)), area O(r^2) => O(r^(1-p)) -> 0 (p > 1);
K psi^2 psi_k^2 = O(r^(-2p-2)) integrable (p > 1/2). NEC => int_{R^3} K psi^2 psi_k^2 >= 0. (iii) K = -6 - 6e + 18bR - 80b lam_y (substituting N = R/6 - lam_y),
\|6e\| <= 2c, \|18bR\| <= 18(\|b\|/\|a\|)c, \|80 b lam_y\| <= 80c: K <= -6 + c(82 + 18\|b\|/\|a\|) < 0. So psi_k == 0 for every null k; the null k span R^4, so
d psi = 0, and decay gives psi == 1. Consistency: RefD's W_D (psi(s,x) ~ cosh(mx), b > (3/4)\|a\|, a < 0) has a translation symmetry but does not decay; it is not covered.
Not covered: translation-symmetric members that do not decay (small13 5.2 stays OPEN for them), and every member without a translation symmetry.
### 6.2 Type IV gaps (hand on Lemma IV)
Lemma IV with eta(P'k,k) = 2 psi psi'': \|P'k\|^2 = omega^2 nu + sum(mu'_i - alpha')^2 k_i^2 + 4 alpha' psi psi'' >= omega^2 nu - 4 Lam' psi \|psi''\|, so for b < 0
**NEC => (2+2e)psi'' - 2psi'e' - psi e'' + 4c'\|psi''\| >= \|b\| omega^2 nu/psi** with no rho at all. Line-wise, type IV is (R) plus a non-negative cost, and every
type shares the one obstruction (R), equivalently the derivative of D_T in the lam_T gauge (small16 7.1). rho enters T4perp only through the bound for
\|psi''\|, and omega j = 2psi psi'' + alpha' nu - sum mu'_i k_i^2 shows that the regime of large rho is the regime of large \|psi''\|. Gap (a) (edge log) needs
h' = (2psi - psi e)' at the diamond ends, i.e. C^1 data (Theorem B regime); gap (c) needs a sum over diamonds that the per-diamond bound cannot give.
These belong to the n_k route. Corollary I_y shows that, wherever N is eigenvalue-controlled, the global identity makes that route unnecessary.
### 6.3 Lessons / handover
- The global mechanism that works is Theorem I (divergence form of the whole b-pump) plus control of N. The line-family mechanism (6.0, B1) fails
  even with a symmetry, because transverse integration uses up the transverse NEC cost exactly (unique remainder).
- The remaining R1 question for b < 0 comes in two independent pieces: (A) decaying members without a translation symmetry: a global gradient
  bound \|b\| sup(-N) < (6 - O(c))/80 (smallgen); (B) non-decaying members (translation-symmetric or not): flux at infinity. B1 is the cleanest test
  case for (B) with unbounded E.
- Next (not started): (A) via a Theorem-Q mechanism along null lines in the timelike-gradient region, (B) via a weighted (Theorem C-type
  e^{-e}) multiplier in B1, which might add an F_qx^2 term that the F^3 weight cannot.
Scripts: /tmp/r2_538_a.py, _b.py, _c.py. No new Lean kernel: Corollary I_y's integration step is elementary, and its load-bearing identity is Theorem I
(sympy, two parties). Audit request to AuditJ: 6.1 (hand), 6.0 B1 rows (own code), 6.2.

## 7. Task #548 (SMALL-FRAME3): piece (A), the global gradient bound in the decaying class
### 7.0 Verdict
| statement | level |
|---|---|
| **Theorem GB (global conformal-gradient bound; pure geometry, no NEC, no field equation)**: psi in C^inf(R^4), 0 < m <= psi <= M, n := N/psi -> 0 at chart infinity, Lam_1 := sup over R^4 of \|lam - R/6\| over the REAL eigenvalues lam of P = g^-1 Ric. Then **\|N(x)\| <= Lam_1 (1 - psi(x)/M) for every x.** Boost-hidden curvature (null dust, type III, complex pairs of any imaginary part, type I seen at any rapidity) never enters | hand (7.1); algebraic core and 1-D step **FORMAL** `anec-small-gradflow` (AuditK SOUND, plain id 274 ACCEPTED exit 0); bridge 7.1 AuditK PASS (K1, own full tensor for (1)); caveat: Lam_1 finite (true under A_small) |
| **Corollary GB**: literal A_small(c), a, b != 0 => \|b\|\|N\| <= c(1 + \|b\|/(6\|a\|)) everywhere in the decaying class | hand (\|lam\| <= c/\|b\|, \|R\| <= c/\|a\|) |
| **Theorem DEC (piece (A) closed, EVERY sign sector)**: decaying class (psi - 1 = O(r^-p), p > 2, derivatives to order 3 one order faster each, r = Euclidean norm of R^4), literal A_small(c) with **c < 3/(41 + 9\|b\|/\|a\|)**, NEC of the classical source => psi == 1 (flat; MC TRUE, rigid). b = 0: c < 3 suffices | hand: Corollary I (smallgen, AuditJ PASS #2226) with Corollary GB, constant as in Corollary I_y; AuditK PASS (K1) |
| numerics: 57 random decaying packets (sums of 1-3 boosted, modulated Gaussians; 21^4 grid): max sup\|N\|/Lam_1 = 0.198 <= 1; the five fixed test functions of _a.py (2.5-34% of grid points with complex Ricci pairs): ratios 0.06-0.10. Control: the non-decaying Moebius chart psi = 3 + sigma/20 on [-6,6]^4 gives ratio 1.80 > 1 (decay is essential; the test can see a violation) | VERIFIED /tmp/r2_548_a.py, _b.py, _c.py |
| piece (B) (non-decaying members) and RefD's b > 0 witnesses | untouched: W_D, U_d do not decay; outside the decaying class R1 stays OPEN |

### 7.1 Proof of Theorem GB (hand; steps (2) and (4) are clauses (A)-(B) and (C) of the kernel)
(1) Exact (small16 sec. 8.4, VERIFIED /tmp/r2_434_c.py): with G = grad psi, **dn = eta((P - R/6)G, .)/psi^2**, dpsi = eta(G, .).
(2) Good cone. Fix Lam > Lam_1 and x with G(x) != 0. If no vector X has dpsi(X) > 0 and \|dn(X)\| < (Lam/psi^2) dpsi(X), then (kernel (A))
dn = t dpsi with \|t\| >= Lam/psi^2, i.e. (P - R/6)G = t psi^2 G: G is an eigenvector of P with REAL eigenvalue lam = R/6 + t psi^2 and
\|lam - R/6\| >= Lam > Lam_1, a contradiction (kernel (B), with A = (P - R/6)/psi^2 and the eta-lowering inverted). So the open convex cone
C(x) = {X : dpsi(X) > 0, \|dn(X)\| < (Lam/psi^2) dpsi(X)} is non-empty at every point of U := {G != 0}.
(3) Selection. The conditions are open and C(x) is convex, so a partition of unity on U gives a smooth vector field Y on U with Y(x) in C(x)
and dpsi(Y) = 1.
(4) Flow. Let gamma: [0,T) -> U be the maximal integral curve of Y from x. psi(gamma(t)) = psi(x) + t <= M, so T <= M - psi(x) < inf, and by the
escape lemma gamma leaves every compact K subset of U at times arbitrarily close to T. Take K_d = {\|y\|_E <= 1/d, \|G(y)\|_E >= d}: there are
t_k -> T with gamma(t_k) outside K_d, so \|n(gamma(t_k))\| <= max(sup_{\|y\| > 1/d}\|n\|, d^2/m) -> 0 as d -> 0 (decay; \|N\| <= \|G\|_E^2).
Along gamma, \|d n(gamma)/dt\| < Lam/psi^2 with dpsi/dt = 1 (kernel (C)): \|n(gamma(t_k)) - n(x)\| <= Lam(1/psi(x) - 1/psi(gamma(t_k))) <= Lam(1/psi(x) - 1/M).
Let k -> inf, d -> 0, Lam -> Lam_1: \|n(x)\| <= Lam_1(1/psi(x) - 1/M), i.e. \|N(x)\| <= Lam_1(1 - psi(x)/M). Points with G = 0 have N = 0.
Mechanism: where grad psi is not a real eigenvector of P one can move with psi increasing and n = N/psi fixed (dn(X) = 0), so n changes only through
real eigenvalues; decay forces n -> 0. An "inverted flat" region must be closed off by REAL curvature of size \|N\| (smallgen's INFERENCE, now proved).
### 7.2 Theorem DEC (hand)
Corollary I: K = -6(1+e) + b((14/3)R + 80N) < 0 on {psi_k != 0} for every null k => flat. With \|e\| <= c/3, \|bR\| <= (\|b\|/\|a\|)c and Corollary GB:
K <= -6 + 2c + (14/3)(\|b\|/\|a\|)c + 80c + (40/3)(\|b\|/\|a\|)c = -6 + c(82 + 18\|b\|/\|a\|) < 0. The decaying class has m <= psi <= M, so A_complete holds.
Consequences for smallgen 0: its "violator templates" (b>0: \|b\|N >~ 3/40 with N > 0; a>0, b<-(3/2)a: \|b\|\|N\| >~ 3/40 with N < 0) are excluded in the
decaying class. Every remaining R1 question is a non-decaying one (flux at infinity, piece (B)).
### 7.3 Lean kernel `anec-small-gradflow` (root GradFlow.gradflow; Challenge /tmp/r2_548_chal.lean sha dd41e78d, AuditK SOUND; proof /tmp/r2_548_proof.lean sha 8f8beede; submit accepted (propext, Classical.choice, Quot.sound); **plain id 274 ACCEPTED exit 0**; AuditK final source PASS, **paranoid id 275 ACCEPTED exit 0 (6 kernels): TERMINAL**)
(A) good-cone lemma for two covectors on R^4; (B) its form with eta-lowering and a real-eigenvalue bound on G; (C) the 1-D drift inequality
\|m(T) - m(0)\| <= Lam(1/p(0) - 1/p(T)) for p' = 1, \|m'\| <= Lam/p^2. NOT certified: identity (1) (sympy, two parties), the selection (3), the
escape-lemma flow (4), Corollary I (sympy + hand, AuditJ PASS), the A_small bounds (hand).

## 8. Task #575 (SMALL-FRAME4): piece (B), non-decaying members
### 8.0 Verdict
| statement | level |
|---|---|
| **Theorem GB_D (maximum principle for n = N/psi, any member, no decay, no NEC)**: for every bounded open D and x in D, **\|n(x)\| <= sup_{dD}\|n\| + Lam_1^D min(1/psi(x) - 1/M_D, 1/m_D - 1/psi(x))**, where Lam_1^D = sup over D of \|lam - R/6\| over the real eigenvalues of P, and m_D, M_D are inf and sup of psi on D. Interior values of \|n\| exceed the boundary values only through REAL curvature | hand: proof of 7.1 with D in place of R^4 (the flow leaves D cap {G != 0} through dD or tends to {G = 0}; the second bound uses the psi-decreasing flow); decisive steps = clauses (A)-(C) of FORMAL `anec-small-gradflow` |
| **Corollary GB_inf**: \|N(x)\| <= Lam_1(1 - psi(x)/M) + psi(x) limsup_{\|y\|->inf}\|n(y)\| (M = sup psi <= inf). With literal A_small: \|b\|\|N\| <= c(1 + \|b\|/(6\|a\|)) + \|b\| psi l_inf, l_inf := limsup\|n\| at chart infinity | hand (balls D_r, r -> inf) |
| so the gradient part of piece (B) is exactly the asymptotic quantity l_inf. It is vacuous for members whose \|n\| reaches its sup at infinity (e.g. periodic ones) | hand |
| **Lemma MA (why no multiplier helps in B1)**: in Q of B1 the transverse cost and the hidden term combine as F^3 F_qq F_x^2 - F^4 det(D^2_{(q,x)}F), and det = d_q(F_q F_xx) - d_x(F_q F_qx) is a null Lagrangian. For any weight w = w(q, x, F, e) (e treated as an independent field), w det = div - (D_q w)F_q F_xx + (D_x w)F_q F_qx is linear in second derivatives. For weights depending on F_q the remainder picks up -F_q w_{F_q} det, so take w = F_q^-1 int_0^{F_q} W to get W det = div + linear in second derivatives (correction AuditK K6). With e = -(a/3)R(F) substituted, D_q w contains third derivatives: that case is NOT covered. So no integrated identity along the d_s family, e^{-e}-weighted or otherwise, keeps an F_qx^2 term. The Theorem-C weight e^{-sigma e}F^3 adds only -sigma F^4 e_q^2 (coercive in e_q, sigma < 6), not F_qx^2 | hand (2-line identity), consistent with the forced r1 = 0 of /tmp/r2_538_b.py |
| B1 in eigenvalue form: N = R/6 - lam_y is bounded (\|b\|\|N\| <= c + \|b\|\|R\|/6), so the F^3-weighted remainder is F^2F_q^2[-6(1+e) - 4b((4/3)F F_q + N + 14 F_x^2)] - 56b F^3F_qF_xF_qx. Both bad terms vanish when F_x == 0 (K2, rigid). **B1 stays OPEN**; the obstruction is the transverse gradient F_x (14 F_x^2 and the cross term), which no d_s-family identity controls (Lemma MA). Control must come from NEC in directions with an x-component, which do not respect the boost symmetry (their Theorem-I integrals over boost orbits grow like e^{2Y} in the rapidity cut-off Y, with boundary terms of the same order) | hand |
| **piece (B), what remains (exact)** | (B-i) l_inf = limsup\|n\| at chart infinity (the only gradient issue left, by GB_D); (B-ii) the Theorem I fluxes B_k, V at infinity (Gen #569, split agreed); (B-iii) boost-invariant members (B1 and the O(1,1) x O(2) class of small7 D3-D6), where E is unbounded on every orbit-adapted line and Lemma MA rules out d_s-family multipliers |

### 8.1 Proof of GB_D (hand; differences from 7.1 only)
Domain U_D := D cap {G != 0}. Flow of Y (dpsi(Y) = +1) from x: T <= M_D - psi(x). The escape lemma in U_D gives t_k -> T with gamma(t_k) leaving every
compact subset of U_D, i.e. dist(gamma(t_k), dD) -> 0 or G(gamma(t_k)) -> 0; continuity of n on the closure of D gives liminf \|n(gamma(t_k))\| <= sup_{dD}\|n\|.
The 1-D drift (kernel (C)) gives \|n(x)\| <= sup_{dD}\|n\| + Lam(1/psi(x) - 1/M_D). With dpsi(Y) = -1 instead (cone {dpsi < 0, \|dn\| < (Lam/psi^2)\|dpsi\|},
non-empty by the same kernel (A)-(B) applied to -alpha) the bound reads Lam(1/m_D - 1/psi(x)). Corollary GB_inf: D = ball of radius r, r -> inf.
### 8.2 Lessons / handover
- n = N/psi satisfies a maximum principle modulo real curvature (GB_D). Every large-gradient scenario is either fed from infinity (l_inf) or
  forced through real eigenvalues. Asymptotically Moebius regions are the natural source of l_inf != 0, and they are null-incomplete in class L
  (Theorem Q_L). A general "l_inf small under A_complete" lemma is the next target (not started; idea: Theorem-Q drift along null lines inside the
  GB flow's escape region).
- B1: next step is the full NEC cone at each (q,x) (the quadratic form in (k_s, k_u, k_x)), not only k = d_s; Lemma MA shows the d_s family alone is exhausted.
### 8.3 Addendum (after Main's request, with Gen's BG/BG*): what is known about n_inf = limsup N/psi
- Exact: **box(psi^2) = R/3 + 6N** (from R = 6 psi box psi - 12N). In bounded geometry (\|D psi\| bounded) the average of box(psi^2) over a box
  of side L is O(1/L), so **<N>_L = -<R>_L/18 + O(1/L)**: N has a large-scale mean bounded by \|R\|/18 <= c/(18\|a\|). So n_inf != 0 forces N to change
  sign on every large scale (hand).
- With a translation symmetry v, lam_v = R/6 - N is a real eigenvalue, so \|b\|\|N\| <= c(1 + \|b\|/(6\|a\|)) pointwise and n_inf is controlled
  (small16 3, Corollary I_y). A member with large n_inf therefore has no translation symmetry.
- Structure of a large-n_inf member (hand): small real spectrum together with R small forces H = eta^-1 Hess psi = (n/2) Id + (hidden: null dust,
  type III, type IV omega J, boosted type I) up to O(c/\|b\|). Superposed null waves fail: two waves f_1(L_1.x) + f_2(L_2.x) have real eigenvalues
  +-sqrt(f_1'' f_2'')\|eta(L_1,L_2)\| wherever f_1'' f_2'' > 0, which happens on a set of positive density for bounded f_i. Single-null-gradient
  members have N = 0. No member with n_inf >> Lam_1 was found; no proof that n_inf <= C Lam_1 either. **OPEN (B-i).**

## 9. Task #588 (SMALL-LINF): piece (B-i) closed for bounded geometry: Theorem GB_bg
### 9.0 Verdict
| statement | level |
|---|---|
| **Theorem GB_bg (gradient bound WITHOUT decay; pure geometry, no NEC, no completeness)**: psi in C^inf(R^4), 0 < m <= psi <= M, P = g^-1 Ric bounded in chart norm (e.g. \|D psi\|, \|D^2 psi\| bounded: Gen's class). Lam_2 := sup over R^4 of \|Re lam - R/6\| over ALL eigenvalues lam of P (complex pairs included). Then **\|N(x)\| <= Lam_2 (1 - psi(x)/M) for every x.** l_inf is not needed | hand (9.1), AuditK PASS K11 (constant corrected); cone step **FORMAL** `anec-small-gradflow-bg` (root GradFlowBG.fat_cone, Challenge sha 0b080648 AuditK SOUND, sol 956c6908, submit accepted std axioms, **plain id 284 ACCEPTED exit 0**; final source PASS + **paranoid 285 ACCEPTED, 6 kernels: TERMINAL** (AuditK K12)), drift = FORMAL `anec-small-gradflow` (C) (paranoid 275). NOT certified: pseudo-eigenvalue lemma (1), selection, flow (hand) |
| under literal A_small: real parts of a complex pair (type IV has exactly one) obey Re = (R - mu_2 - mu_3)/2, so Lam_2 <= c/\|b\| + \|R\|/3 and **\|b\|\|N\| <= c(1 + \|b\|/(3\|a\|))** | hand |
| **Theorem R1_bg (with Gen's Theorem BG, smallgen 9.5-9.6, AuditK K5 PASS)**: every member with 0 < m <= psi <= M and \|D psi\|, \|D^2 psi\| bounded on R^4 (no decay, no limit at infinity), literal A_small(c) with **c < 18/(246 + 94\|b\|/\|a\|)**, NEC => flat (MC TRUE, rigid), EVERY sign sector. b = 0: c < 3 | hand: K = -6(1+e) + b((14/3)R + 80N) <= -6 + 82c + (94/3)(\|b\|/\|a\|)c < 0 |
| numerics: periodic members (12^4 grid of the torus, 80 hill-climbed random trig polynomials psi = 2 + sum A_j cos(k_j.x + phi_j)): max sup\|N\|/Lam_1 = 0.256 (Lam_1 <= Lam_2) | VERIFIED /tmp/r2_588_a.py |
| consequence for piece (B) | (B-i) is closed for bounded geometry. R1 stays OPEN only for members with unbounded curvature or with psi -> 0 or psi -> inf at chart infinity (RefD's W_D: psi ~ cosh unbounded; U_d null-incomplete), and for the boost-invariant B1-type classes, which are unbounded along the boost orbits unless psi -> const |

### 9.1 Proof of GB_bg (hand)
Notation as 7.1: G = grad psi, alpha := eta G = dpsi, beta := eta(A G) = dn, A := (P - R/6)/psi^2, \|A\| <= K_A (chart operator norm), eta is a Euclidean
isometry. Fix delta > 0, Lam' := Lam_2 + delta, L(x) := Lam'/psi(x)^2.
(1) Pseudo-eigenvalue lemma (elementary): for a real 4x4 matrix B and a unit v, \|det B\| = prod sigma_i <= \|Bv\| \|B\|^3 and \|det B\| = prod \|lam_i(B)\|, so
some eigenvalue has \|lam_i(B)\| <= (\|Bv\| \|B\|^3)^(1/4). Apply it to B = A - t for ANY real t (not only the projection coefficient): if \|(A - t)G\| <= eps\|G\| then
\|t\| <= K_A + eps, so \|B\| <= 2K_A + eps, and A has an eigenvalue lam with \|lam - t\| <= (eps(2K_A + eps)^3)^(1/4); hence \|t\| <= Lam_2/psi^2 + (eps(2K_A + eps)^3)^(1/4).
Choose eps = eps(delta, K_A, M) with (eps(2K_A + eps)^3)^(1/4) < delta/(2M^2) (constant corrected after AuditK K11). This gives the Lean hypothesis
\|beta - t alpha\| > eps\|alpha\| for EVERY \|t\| >= L.
(2) Fat cone. Write beta = t alpha + r, r Euclidean-orthogonal to alpha, so (A - t)G = eta r. If \|t\| < L: X = alpha/\|alpha\| gives dpsi(X) = \|G\|, \|dn(X)\| = \|t\| dpsi(X) < L dpsi(X).
If \|t\| >= L > Lam_2/psi^2 + delta/(2M^2): by (1), \|r\| > eps\|alpha\|; X = alpha/\|alpha\| - (t\|alpha\|/\|r\|) r/\|r\| gives dpsi(X) = \|G\|, dn(X) = 0, \|X\| <= 1 + K_A/eps.
So at every point of U = {G != 0} the open convex set {X : dpsi(X) > 0, \|dn(X)\| < L dpsi(X), \|X\| < 2(1 + K_A/eps) dpsi(X)/\|G\|} is non-empty.
(3) Smooth selection by partition of unity (convexity), normalised to dpsi(Y) = 1: \|Y\| <= 2(1 + K_A/eps)/\|G\|, \|dn(Y)\| < Lam'/psi^2.
(4) Suppose \|n(x0)\| > Lam'(1/psi(x0) - 1/M). Along the maximal integral curve gamma of Y from x0: psi = psi(x0) + t, T <= M - psi(x0), and (kernel (C))
\|n\| >= n_* := \|n(x0)\| - Lam'(1/psi(x0) - 1/M) > 0, so \|G\|^2 >= \|N\| >= m n_* and the speed is <= 2(1 + K_A/eps)/sqrt(m n_*). Finite time, bounded speed:
gamma(t) -> x* in R^4. If G(x*) != 0 the curve extends (escape lemma), so G(x*) = 0 and n(x*) = 0, contradicting \|n\| >= n_* and continuity. Hence
\|n(x0)\| <= Lam'(1/psi(x0) - 1/M) for all x0; delta -> 0 gives \|N\| <= Lam_2(1 - psi/M).
Difference from GB (7.1): bounded curvature makes the good cone uniformly fat (step (2)), so the flow has finite LENGTH and cannot escape to infinity.
Decay is replaced by bounded curvature. The price is Lam_2 (real parts of complex pairs) instead of Lam_1, from the pseudospectrum of non-normal (hidden) parts.

## 10. Task #617 (SMALL-UNB): unbounded geometry — compatibility and gradient bounds
### 10.0 Verdict
| statement | level |
|---|---|
| **Compatibility (no NEC; literal A_small + A_complete)**: all four unbounded cases occur. U1 (psi -> inf): psi = (1 + \|x\|_E^2)^(1/4), complete (psi ~ \|t\|^(1/2) on null lines gives int psi^-2 = inf, logarithmically), P = O(1/r); U2 (psi -> 0): psi = (1 + \|x\|_E^2)^(-1/2), complete automatically, P = O(r^-4); U3 (bounded psi, unbounded D psi, D^2 psi): psi = 1 + eps f(L.x) with f bounded and frequency growing, L null (P has real spectrum {0}, N = 0); U4 (boost-invariant): K2 members F(-2su) with bounded F, derivatives unbounded along the orbits. A_small(c) by rescaling x -> x/l (P -> P/l^2). So none of U1-U4 is excluded by A_small + A_complete alone | hand (orders of magnitude; members not checked for NEC) |
| **Theorem GB_prop (gradient bound from properness, no decay, no bounded geometry, no NEC)**: (i) if every superlevel set {psi >= t}, t > 0, is compact (psi -> 0 at chart infinity, U2), then **\|N\| <= Lam_1(1 - psi/M)** everywhere (M = max psi). (ii) If every sublevel set {psi <= t} is compact (psi -> inf, U1), then \|N(x)\| <= Lam_1(psi(x)/m - 1) (m = min psi). (iii) If inf psi > 0 and n = N/psi -> 0 at chart infinity (sup psi = inf allowed), \|N\| <= Lam_1 (GB of 7.1 with M = inf). Lam_1 = sup \|lam - R/6\| over REAL eigenvalues only (exact-eigenvector argument; no pseudospectrum) | hand (10.1); steps = FORMAL `anec-small-gradflow` (A)-(C) |
| consequence | U2 has the full gradient bound \|b\|\|N\| <= c(1 + \|b\|/(6\|a\|)); U1 has it wherever n -> 0 at infinity (e.g. the U1 example: N ~ 1/r); general U1 only \|N\| <= Lam_1 psi/m (an unbounded bound, useless for K at large psi); U3, U4 reduce to l_inf (GB_D / GB_inf), OPEN |
| what remains of R1 (literal rung) | (a) the flux part of Theorem I / BG with unbounded geometry (Gen's area): U1, U2 and U3 need fluxes at infinity with psi -> inf / 0 or with unbounded derivatives; (b) l_inf for U3, U4; (c) the gradient for general U1 (psi -> inf with n not -> 0, which completeness should exclude: an asymptotically Moebius end psi ~ A sigma grows linearly along null lines, so it is null-incomplete as in class L. Not proved in general: psi_kk along those lines is boost-hidden) |

### 10.1 Proof of GB_prop (hand)
As 7.1 steps (1)-(4), with the escape argument replaced by compactness. (i) Flow Y with dpsi(Y) = +1 from x: gamma stays in {psi >= psi(x)}, a compact set.
Time T <= M - psi(x) is finite and gamma cannot leave the compact set, so by the escape lemma it approaches {G = 0} where n = 0 (sup psi = M is attained,
and inf psi > 0 on the compact set, so \|n\| <= \|G\|^2/psi -> 0 there). Drift: \|n(x)\| <= Lam(1/psi(x) - 1/M). (ii) The same with dpsi(Y) = -1 inside the
compact {psi <= psi(x)}: \|n(x)\| <= Lam(1/m - 1/psi(x)). (iii) as 7.1 with M = inf, plus one case (AuditK K14): if the flow time T is infinite, the
finite-time escape lemma is unavailable, but psi(gamma(t)) = psi(x) + t -> inf forces gamma out of every ball (psi is bounded on balls), where n -> 0,
and the drift on [0,t] stays <= Lam/psi(x). Sec. 10 audited: AuditK PASS K14 (U4 example by orders only). Only exact
eigenvectors are excluded from the good cone, so Lam_1 (real eigenvalues) suffices; the cone need not be fat because no length bound is used.

## 11. Task #627 (SMALL-MOEB): asymptotically Moebius ends (psi -> inf, n not -> 0)
### 11.0 Verdict
| statement | level |
|---|---|
| reduction: the U1 gradient gap is exactly nu := limsup_{x->inf}\|n(x)\| > 0 with psi proper (psi -> inf); GB_prop(ii) gives nu <= Lam_1/m, and GB_prop(iii) closes the case nu = 0 | hand on sec. 10 |
| **Moebius structure (exact, pointwise)**: every real eigenvalue h of H = eta^-1 Hess psi obeys \|2 psi h - N\| <= Lam_1, and tr H = 2n + R/(6psi), so H = (n/2) Id + O(Lam_1/psi) (real spectrum) + hidden (null dust, type III, omega J, boosts). Along every null line psi'' = H(k,k) = P(k,k)/(2psi): the Moebius part drops out, and psi'' is purely the hidden plus real-curvature part of P(k,k) | hand (from P = 2psi H + (R/6 - N) Id) |
| with P bounded in chart norm (K_P): \|psi''\| <= K_P\|k\|^2/(2psi) along every null line, so psi is nearly linear on null lines once psi >> K_P. This alone does NOT give incompleteness: f'' >= -kappa/f with f'(0) > 0 still lets f' -> 0 (the energy f'^2/2 + kappa ln f is only bounded below), so f can level off at f <= f(0) e^{f'(0)^2/(2 kappa)} | hand |
| bowl picture (INFERENCE): with P bounded, near far points x_k with \|n(x_k)\| >= nu, psi = Psi + G.y + (n/4) eta(y,y) + small on a region of size ~ sqrt(Psi/nu); along a time-like (n > 0) or space-like (n < 0) Euclidean-orthogonal direction psi falls to O(K_P/nu) within that distance; properness then forces Psi_k ~ \|x_k\|^2. Null lines crossing a bowl see psi linear with slope ~ \|x_k\| over length ~ \|x_k\|, contributing O(\|x_k\|^-3) to int psi^-2; incompleteness needs one null line crossing infinitely many bowls, which is not forced | heuristic |
| **asymptotically Moebius ends** | **OPEN** (neither incompleteness nor a complete member). Not decided: whether bowls can be arranged so that every null line meets only finitely many (complete member), or whether connectedness of the far region forces a Moebius cone around a null direction (incomplete) |
| (b) l_inf for U3/U4 | not started (no time); unchanged from sec. 10 |
### 11.1 Lessons / handover
- Ingredients that work at infinity: the GB flows (drift of n only through real curvature) and properness/compactness. What is missing is control of
  psi along NULL lines. psi'' = P(k,k)/(2psi) carries the boost-hidden null-null component, which literal A_small does not bound, and even bounded
  P gives only a one-sided ODE bound that does not force linear growth.
- Next: (1) a "bowl chaining" lemma: connectedness of {\|n\| > nu/2} in the far region plus the drift bound should give a continuous family of
  bowls along a curve to infinity. Then show that the asymptotic direction of that curve is null; the bowl along a null direction contains a full
  null half-line with linear psi, hence incompleteness. (2) Or build a member: a quadratic Moebius bowl supported in a space-like sector,
  closed off near the null cone by hidden (type IV) curvature, checked against literal A_small; sec. 8.3 suggests null-dust closures fail.
- Addendum (bounded chart-norm P): \|dn\| <= K'\|G\|/psi^2 with \|G\| ~ sqrt(nu psi), so changing n by nu takes chart length >~ sqrt(nu) psi^(3/2)/K', far longer
  than the bowl size sqrt(psi/nu). Hence at large psi, n is effectively constant on Moebius regions, and every bowl contains null half-lines on which
  psi grows linearly to leading order. What blocks incompleteness is only the log-divergent correction int K'/(2f) dt from P(k,k) = O(K')
  (trace-free part of P not decaying). Incompleteness would follow if the trace-free part of P decayed at infinity, i.e.
  \|P - (tr P/4) Id\| = o(1/log psi) on those lines (INFERENCE); literal A_small does not give this.
