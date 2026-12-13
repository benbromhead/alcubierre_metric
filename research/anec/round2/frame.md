# frame.md — SMALL-FRAME: does frame smallness transfer to literal A_small (blocker B2)? (task #867, Frame-2; auditor AuditL2)

Tags as decisions.md item 2. Notation as growth.md / smallgen: g = psi^-2 eta on R^4, e = -(a/3)R, N = eta(dpsi,dpsi), P = 2psi Hess psi + (R/6 - N) eta
(lowered), chart null frame k = (1,n), l = (1,-n)/2, screen e_A, Lap_perp, grad_perp. **Frame smallness** (growth.md 6.4/8.0) = |b|(psi|D^2 psi|_E + |D psi|_E^2) <= c
in one chart frame. It has a SECOND-ORDER half (|b| psi |D^2 psi|_E: the boost-hidden curvature) and a FIRST-ORDER half (|b| |D psi|_E^2).

## 0. Verdict (decision: option (C), sharpened — the residue is not the obstruction; B2 is first-order only)
| statement | level |
|---|---|
| **Theorem FT (second-order transfer, exact).** In Theorem I (smallgen, every member, every null k) with the V rewrite and the B_k split, the integrated NEC is: int omega (-K) psi^2 psi_k^2 <= int (d_k^2 omega) f - int (d_k omega) psi^3 psi_k kappa_c + 2b int (box omega) psi^4 psi_k^2 + 20b int psi^3 psi_k^2 eta(grad omega, grad psi), with K = -6(1+e) + b((14/3)R + 80N), f = psi^4(1/2 - e), kappa_c = 6e - 4b(R/6 + N). **No second derivative of psi occurs except inside R, and R is bounded by literal A_small.** So the second-order half of frame smallness (all boost-hidden curvature: null dust, type III, complex pairs, boosted type I) is never needed by a 4-D (Theorem I) argument; only psi, D psi and N enter. The b < 0 Lemma-P residue (growth 7.0) is an artefact of line-level arguments: Theorem I integrates the whole pump | hand bookkeeping on VERIFIED identities (Theorem I: smallgen sec. 1, two parties, PASS; V rewrite and B_k split: r2_569_a.py, AuditK PASS K5) |
| **Theorem U1_lit (time-dependent, no frame hypothesis).** 0 < m <= psi <= C(1+r)^gamma with **gamma < 1/7**, \|D psi\|_E <= L0 (ANY L0, no smallness, no Hessian bound), n = N/psi -> 0 at chart infinity (automatic if psi -> inf at chart infinity, since \|N\| <= L0^2), literal A_small(c), **c < 3/(41 + 9\|b\|/\|a\|)**, NEC => flat (MC TRUE, rigid), every (a,b) | hand (2.2) on Theorem FT + GB_prop(iii) (small18, real eigenvalues only, PASS K14) + FORMAL dyadic_const (`anec-goodline-dyadic`, TERMINAL). Supersedes smallgen Prop. U1_gamma (which assumed \|D psi\| = O(r^(gamma-1)), \|D^2 psi\| = O(r^(gamma-2))) |
| **Theorem BG_lit (bounded psi, unbounded Hessian).** 0 < psi <= M, \|D psi\|_E <= L0, literal A_small(c), NEC, and **c(82 + 18\|b\|/\|a\|) + 80\|b\| M l_inf < 6** (l_inf = limsup at chart infinity of \|N\|/psi; = 0 if D psi -> 0 and inf psi > 0) => flat. If psi has ONE translation symmetry (any causal type, e.g. psi(t,x,y) or the plane-fronted class psi(u,x_perp)) the l_inf term is dropped: c < 3/(41 + 9\|b\|/\|a\|) suffices | hand (2.3): Theorem BG' (smallgen 9.7) with D^2 psi removed by FT, sup K < 0 from GB_inf (real eigenvalues only) resp. small16 sec. 3; FORMAL `anec-small-dyadic` (TERMINAL). Supersedes BG* for this purpose (BG* needed \|D^2 psi\| bounded for GB_bg) |
| **Theorem GL_I (one slow line, first-order smallness only).** NEC(k) on R^4, \|a\|\|R\| <= c, **\|b\|\|D psi\|_E^2 <= c** (first-order half only; no Hessian or eigenvalue bound), one k-line with psi <= C0(1+\|sigma\|)^gamma, **gamma < 1/7**, c < c1(gamma) => psi_k == 0 on R^4 | hand (2.1) on FT + FORMAL dyadic_const. Compare GL (growth 8.0): gamma < 1/6, needs BOTH halves, but only on one null hyperplane |
| **Exact hyperplane obstruction (VERIFIED r2_867_a.py).** Identity I_H's coefficients in invariant form: **K_H = -6(1+e) - bR/3 + 15b Lap_perp(psi^2) - 10bN = -6(1+e) - (16/3)bR + 15b tr_perp P + 20bN + 30b\|grad_perp psi\|^2**, **X = psi[6e + (2/3)bR - 2b tr_perp P + 2b\|grad_perp psi\|^2 - 2bN]**, and **K_I = K_H - 30b d_k d_l(psi^2)**. Family K_theta = K_H - 30 theta b d_k d_l(psi^2) = -6(1+e) + (5theta - 1/3)bR + (90theta - 10)bN + **15(1-theta) b Lap_perp(psi^2)**: the ONLY second-order hidden coefficient is Lap_perp(psi^2); it is removed only at theta = 1 (Theorem I), whose l-flux forces 4-D integration. A pure hyperplane identity (theta = 0) keeps 15b Lap_perp(psi^2), unbounded under literal A_small(0) (tilted null plane wave: Lap_perp(psi^2) = 2v^2(h'^2 + psi h''), P nilpotent) | sympy residual 0 (4 identities + family), mutations 15->14, 80->79 detected |
| sign of the hyperplane obstruction | b < 0: NEC-sign hidden content (Lap_perp(psi^2) >= 0, e.g. convex dust) HELPS K_H; b > 0: it HURTS at size \|b\|*hidden. No sign transfer exists for b > 0 | hand on the VERIFIED form |
| **what B2 is now (exact)**: FIRST-ORDER only. Literal A_small controls N = -psi_t^2 + \|grad psi\|^2 through the GB flows (real eigenvalues, given n at infinity); frame smallness needs \|D psi\|_E^2 = N + 2 psi_t^2. The untransferred quantity is the NULL-GRADIENT part \|b\| psi_t^2 (chart frame) at bounded \|b\|N: d psi nearly null with large Euclidean size. It matters (i) for one-line results beyond 1/7 (GL, cone program 6.4, B1): they need \|b\|\|D psi\|_E^2 <= c; (ii) for U3 (\|D psi\| unbounded): Theorems U1_lit / BG_lit need \|D psi\| bounded (any size) | hand |
| **Theorem PF (plane-fronted class, null gradient moot).** psi = psi(u, x_perp) (null translation d_s), every (a,b) (a = 0 included: d_s is a null Ricci eigenvector, so the spectrum is real), literal A_small(c) with c < 3/(41 + 9\|b\|/\|a\|) (a = 0: c < 3/76), NEC, psi_u of polynomial growth (any size), and either 0 < psi <= M or 0 < psi <= C(1 + \|u\| + \|x_perp\|)^gamma with **gamma < 1/6** => flat. No completeness, no Hessian bound, no H_temp, no smallness of psi_u | hand (sec. 3b) on Theorem I (s-independent, integrated over R^3_(u,x_perp)) + small16 sec. 3 + FORMAL dyadic kernels |
| **Q1** (do literal A_small + NEC + A_complete bound \|b\|(u.d psi)^2 for one fixed unit timelike u?) | **NOT decided in general** (sec. 3b). Moot in class (b) (Theorem PF: the null gradient psi_u never enters). A negative answer needs a NON-FLAT complete NEC literal member, i.e. it would itself refute R1 rigidity; a positive answer is not needed by the 4-D theorems beyond bounded/polynomial \|D psi\| | hand |
| option (A) as literally posed (literal A_small + NEC + completeness => frame smallness along lines) | **not proved, and not needed for 4-D arguments** (FT). Pointwise it is false without completeness: psi = 1 + h(m.x), m null, h convex (e.g. 1 + (m.x)^2) is a global R^4 member with literal A_small(0), NEC for every (a,b) (e = 0, P'k parallel to m, psi E_kk = 2h''(m.k)^2 >= 0), and unbounded psi\|D^2 psi\|_E, \|D psi\|_E; it is null-incomplete (convex non-constant along tilted lines), MC-vacuous | hand + r2_867_a.py |
| option (B) (complete NEC literal member with unbounded frame curvature) | **not found**; by FT such a member lies outside the two classes of U1_lit / BG_lit: it has unbounded \|D psi\|_E, or (bounded psi) an anomaly-size gradient at infinity (80\|b\|M l_inf >= 6 - O(c)), or (unbounded psi) global growth >= 1/7, inf psi = 0, or n not -> 0 at infinity | hand |

## 1. Identities (VERIFIED /tmp/r2_867_a.py, math_python, sympy; psi, psi_a, psi_ab independent symbols, k = (1,0,0,1), l = (1,0,0,-1)/2)
Checked: tr(eta^-1 P) = R; K_H (growth 6.0, I_H) equals both invariant forms of row 5; X (growth 8.1) equals its P-form; K_I (smallgen Theorem I) = K_H - 30b d_k d_l(psi^2);
theta-family coefficients; mutations detected. Tilted null plane wave psi = 1 + h(m.x), m = l + v e_x + (v^2/2)k: N = R = 0, P^2 = 0 (char poly lambda^4),
Lap_perp(psi^2) = 2v^2(h1^2 + h2 psi), tr_perp P = 2 h2 psi v^2. Hand: d_k d_l(psi^2) = 2psi psi_kl + 2psi_k psi_l; box(psi^2) = R/3 + 6N (frame-free).
V rewrite / B_k split (smallgen 9.5): V = 2b grad(psi^4 psi_k^2) - 20b psi^3 psi_k^2 grad psi; B_k = d_k f + psi^3 psi_k kappa_c (re-derived by hand, 2 lines each).

## 2. Proofs (hand)
**FT.** NEC gives 0 <= int omega psi^4 E_kk = -int (d_k omega) B_k - int grad omega . V + int omega K psi^2 psi_k^2 for omega in C_c^inf, omega >= 0; insert the split and
the rewrite, integrate d_k f and grad(psi^4 psi_k^2) by parts once more. The resulting coefficients are f, kappa_c, K (functions of psi, e, R, N) times derivatives of
omega, and psi^3 psi_k^2 grad psi: no D^2 psi, no e_k. Under literal A_small: \|e\| <= c/3, \|bR\| <= (\|b\|/\|a\|)c; N is the only unbounded coefficient.
**2.1 GL_I.** Boxes B_j = {\|sigma\| <= T_j, \|y\| <= S_j} around the slow line (y in R^3 complementary to k), S_j = 2^j S0, T_j = S_j^beta, beta in (7, 1/gamma)
(non-empty iff gamma < 1/7); omega_j = zeta(sigma/T_j)^2 chi(y/S_j), = 1 on B_j, supported in B_(j+1). On B_(j+1): psi <= C0 T^gamma + 2(c/\|b\|)^(1/2) S <= C S (beta gamma < 1).
K <= -kappa, kappa = 6 - 2c - (14/3)(\|b\|/\|a\|)c - 80c (\|b\|\|N\| <= \|b\|\|D psi\|_E^2 <= c); \|kappa_c\| <= C c. Terms: gauge int (d_k^2 omega) f <= C S^3 T psi^4/T^2 <= C S^(7-beta);
curvature end (C-S, \|zeta'\| <= C zeta^(1/2)) <= (kappa/2) int omega psi^2 psi_k^2 + C c^2 S^(7-beta); box term 2\|b\| psi^2 \|box omega\| <= C(\|b\| C0^2 S^(2beta gamma - 2) + c) <= C c;
gradient term 20\|b\| psi \|grad omega\|_E \|D psi\|_E <= C c. Hence (kappa/2) A_j <= C1 c A_(j+1) + C q^j, q = 2^(7-beta) < 1, A_j = int_(B_j) psi^2 psi_k^2, monotone,
A_j <= C 2^((5+beta)j) a priori. dyadic_const (theta = 2C1c/kappa, theta 2^(5+beta) < 1) gives A == 0 for c < c1(gamma): psi_k == 0 on R^4.
**2.2 U1_lit.** smallgen 10.1 verbatim with two changes. (a) Transverse gradient term: psi \|grad chi\| \|D psi\| <= C L^(beta gamma) L^-1 L0, exponent beta gamma - 1 < 0
(the same condition beta gamma < 1 as the box term), so no decay of D psi is used. (b) kappa_c bounded by \|e\|, \|bR\| (literal) and \|N\| <= L0^2; no D^2 psi anywhere (FT).
sup K < 0: GB_prop(iii) (inf psi > 0, n -> 0) gives \|b\|\|N\| <= c(1 + \|b\|/(6\|a\|)), so K <= -6 + 82c + 18(\|b\|/\|a\|)c < 0. Iteration with gain L^-delta: dyadic_const after
a finite shift (theta_j -> 0), then monotonicity in L. Four independent null k: flat.
**2.3 BG_lit.** smallgen 9.6 / 9.7 (BG') verbatim: its coefficients are psi^2 <= M^2, psi\|D psi\| <= M L0, \|f\|, \|kappa_c\| (bounded by literal + L0^2) — no D^2 psi (FT).
sup K < 0 from GB_inf (small18 8.0, real eigenvalues only, valid without a lower bound on psi): \|b\|\|N\| <= c(1 + \|b\|/(6\|a\|)) + \|b\| M l_inf; with a translation
symmetry v, Hess psi v = 0 makes R/6 - N a real eigenvalue (small16 sec. 3) and the same bound holds pointwise without l_inf. anec-small-dyadic finishes.
**2.4 a = 0 (R is not bounded by literal A_small directly; Main's question).** Literal A_small bounds REAL eigenvalues only, and any P is the Ricci endomorphism of
some 4-jet of psi (choose N, then Hess psi = (P - (R/6 - N)eta)/(2psi); consistency R = 6psi box psi - 12N holds identically), so chart components give nothing.
With e = 0, Theorem N reads psi^2 E_kk = A(k,k) + b(A eta^-1 A)(k,k), A = P - (R/3)eta: NEC is algebraic in A. Hawking-Ellis (arXiv:1702.05915 sec. 2.1, as boost.md):
types I-III have only real eigenvalues, so \|bR\| <= 4c. Type IV (lowered A: rho, f, p2, p3): Q(k+-) = +-2f(1 - 2b rho) forces **rho = 1/(2b)**; then
R = -3/b + 3(q2 + q3) with q_i = 2rho - p_(5-i) the two real eigenvalues of P, i.e. **bR = -3 + O(c)**, and Q = sum_i s_i^2 [1/(4b) + b f^2 + p_i + b p_i^2] equals
(s2^2 + s3^2)(9 + 4b^2 f^2)/(4b) at q = 0: **NEC holds for b > 0, fails for b < 0** (VERIFIED r2_867_b.py, exact sympy; b = 1, f = 3: eigenvalues -3/2 +- 3i, 0, 0).
Consequences: always **bR <= 4c** (so K <= -6 + (56/3)c + 80bN) and \|bR\| <= 3 + 6c (kappa_c bounded). GL_I uses only these and \|b\|N <= c: holds for a = 0.
(At a = 0 kappa_c is O(1), not O(c); in GL_I the curvature-end term becomes C S^(7-beta), the same decay, so the result is unaffected.)
b < 0: \|bR\| <= 4c, Lam_1 <= 5c/(3\|b\|), \|b\|\|N\| <= 5c/3 (+ \|b\|M l_inf): U1_lit, BG_lit hold with K <= -6 + 152c, c < 3/76.
b > 0: at a type IV point Lam_1 >= \|lam - R/6\| ~ 1/(2b), so GB gives only \|b\|\|N\| <~ 1/2: U1_lit, BG_lit are NOT claimed (they hold if P has real spectrum everywhere).

## 3. The remaining (first-order) obstruction and its MC relevance
- By FT every 4-D argument needs only (G1) polynomial/bounded D psi (Lorentz-invariant as a class; no smallness) and (G2) \|b\|N one-sided small where psi_k != 0
  (Lorentz-invariant; from the GB flows when n is controlled at infinity). Hidden curvature is irrelevant.
- One-line / hyperplane / cone arguments (GL, the cone program 6.4, B1 good lines, Prop W) integrate over at most 3 dimensions and keep either the hidden
  coefficient 15b Lap_perp(psi^2) (theta < 1) or need the transverse Lipschitz smallness \|b\|\|D psi\|_E^2 <= c (GL_I) to control psi off the line.
  Literal A_small gives \|b\|N, never \|b\| psi_t^2. So for good lines (MC) under literal A_small, the frame-transfer question is exactly:
  **(Q1) do literal A_small + NEC + A_complete bound \|b\|(u.d psi)^2 for one fixed unit timelike u?** Testbed: the plane-fronted class psi(u,x_perp),
  where N = \|grad_perp psi\|^2 is bounded (translation) and psi_u is the null gradient (small17 needs H_temp exactly there).
- MC consequence today: an R1 violator among time-dependent members must have \|D psi\|_E unbounded, or global growth >= 1/7, or (bounded psi)
  80\|b\| M l_inf >= 6 - O(c): a non-decaying gradient of anomaly size at infinity. With \|b\|\|D psi\|_E^2 <= c it also needs every k-line growth >= 1/7 (GL_I).

## 3b. Q1 (Main, after K38): the null gradient
**Proof of Theorem PF.** eta = -2 du ds + dx_perp^2; every quantity of Theorem I is s-independent, so for null k = d_u + w.d_perp + (\|w\|^2/2) d_s the identity
psi^4 E_kk = d_k B_k + div V + K psi^2 psi_k^2 holds with d_k = d_u + w.grad_perp and div V = d_u V^u + div_perp V_perp, where V^u = -V_s = 0 (V = 2b grad(psi^4 psi_k^2)
- 20b psi^3 psi_k^2 grad psi has no d_s component). Integrate over R^3_(u,x_perp) (per unit s) against chi = zeta(u/S) eta((x_perp - wu)/L): only grad_perp chi and
Lap_perp chi occur in the flux, and **eta(grad chi, grad psi) = grad_perp chi . grad_perp psi (chi_s = psi_s = 0): psi_u never enters a coefficient**; N = \|grad_perp psi\|^2
obeys \|b\|N <= c(1 + \|b\|/(6\|a\|)) pointwise (R/6 - N is the real eigenvalue of d_s; a = 0: \|b\|N <= 5c/3). Then BG 9.6 verbatim (bounded: kappa0 A(L,S) <= (C/L)A(2L,2S)
+ C L^3/S, coefficients psi^2 <= M^2, psi\|grad_perp psi\| <= M (c/\|b\|)^(1/2)); growth: S = L^beta, box term L^(2beta gamma - 2), gradient term L^(beta gamma - 1), gauge
L^(2 + beta(4gamma - 1)), so beta in (2/(1 - 4gamma), 1/gamma), non-empty iff gamma < 1/6. psi_u enters only the a-priori bound A <= poly(L) (hence "polynomial growth").
w = 0, e_x, e_y give psi_u = 0, grad_perp psi = 0: flat. (Compare small17 H'_b: one generator, gamma < 1/4, but H_temp with psi|psi_ux|, psi^2|psi_uxx|.)
**Why Q1 is not decided in general.** In a general 4-D member the flux term 20b psi^3 psi_k^2 eta(grad chi, grad psi) sees d psi along every direction in which the compactly
supported chi varies, so a large null gradient enters unless chi can be taken constant along its null direction m. This works exactly when m is a symmetry (class (b));
for a varying m no compactly supported cut-off avoids it. Literal A_small controls N only (GB flows); any member with \|b\|(u.d psi)^2 unbounded for every u is non-flat,
so a negative answer to Q1 under A_complete is itself a counterexample to R1 rigidity, and the swarm's searches (boost.md, twist.md, smallgen, corner*) found none.
Positive partial answers on record: static/steady (pulse BG_s), one translation symmetry for N only, class (b) moot (PF), bounded \|D psi\| (U1_lit, BG_lit need nothing more).

## 4. Dead ends / lessons
- Lemma P route (b < 0): line-level and frame-free, but leaves the residue 4c'psi^3\|psi_kk\|, which is real (small16 4(ii): (R) is not rigid on one line). Weight psi
  makes the e-terms exact (int psi Q = int (2+2e) psi psi'' - [psi^2 e']), but the residue keeps the measurable coefficient. Do not use it for 4-D arguments.
- Screen-choice optimisation of the pump split (adapted screen P_kA = 0) reproduces Lemma P's two-sided bound exactly; no gain.
- Sign transfer in K_H: tr_perp A >= -2 Lam holds under NEC of Ric (A(e,e) >= -Lam for unit spacelike e, type I/II canonical forms), but NEC of Ric on N makes
  every k-line convex, so it trivialises GL; no frame-free lower bound on tr_perp P without it. Lesson: trade hidden coefficients for divergences in 4-D (theta = 1),
  not for signs.

## 5. Lean / audit record
**AuditL2 K38 (audit-K.md): (1) identities PASS (own sympy, mutation 15->14 caught; plane-wave example PASS); (2) FT PASS (bookkeeping on Theorem I, K5);
(3) GL_I PASS; U1_lit and BG_lit PASS at bookkeeping level (sup K arithmetic exact; smallgen 10.1/9.7, GB_prop(iii), GB_inf audited elsewhere). No new Lean kernel needed.**
**Scope caveat (K38), applies to FT, U1_lit, BG_lit, GL_I: the bound \|bR\| <= (\|b\|/\|a\|)c needs a != 0. For a = 0 use \|b\|\|R\| <= 4c, valid only where all Ricci
eigenvalues are real; otherwise R (hence K, kappa_c) is uncontrolled and the theorems are not claimed for a = 0.**
**AuditL2 K39: sec. 2.4 PASS (own sympy, different parametrisation, all three formulas reproduced); GL_I at a = 0 PASS; U1_lit/BG_lit at a = 0, b < 0 PASS (c < 3/76);
Theorem PF PASS (hand: V^u = 0, eta(grad chi, grad psi) = grad_perp chi . grad_perp psi, box chi = Lap_perp chi, no type IV, exponents). Q1: no claim, not audited.**
**Resolution of the a = 0 caveat (sec. 2.4, VERIFIED /tmp/r2_867_b.py): GL_I holds for a = 0 and every b; U1_lit, BG_lit hold for a = 0, b < 0 (c < 3/76);
a = 0, b > 0 is EXCLUDED from U1_lit / BG_lit (type IV points with bR = -3 + O(c) are NEC-compatible and spoil the GB gradient bound).**
No new Lean project: the decisive iterations are the TERMINAL kernels dyadic_const (`anec-goodline-dyadic`, plain 361 / paranoid 362) and dyadic_rigidity
(`anec-small-dyadic`, plain 293 / paranoid 294); the identities are sympy (r2_867_a.py) and the new content is coefficient bookkeeping (same status as smallgen 9-10,
AuditJ J44 / AuditK K20: no kernel needed for scaling). Audit request to AuditL2: (1) r2_867_a.py identities with own code; (2) FT bookkeeping; (3) GL_I, U1_lit, BG_lit.

## 6. Handover / open after #867
Closed here (AuditL2 K38 + K39 PASS): FT, U1_lit, BG_lit (a != 0, or a = 0 with b < 0), GL_I (every (a,b)), Theorem PF (every (a,b)), the a = 0 type IV lemma, the invariant form of the hyperplane obstruction. OPEN: (Q1) first-order transfer (null gradients);
one-line growth in [1/7, 1/6) without the Hessian half, [1/6, 1/2) in general; U3 with unbounded D psi; a = 0, b > 0 in U1_lit/BG_lit. Suggested next: (Q1) for
large null gradients whose null direction VARIES (class (b) is settled by PF): a cut-off adapted to the null direction field (twist.md DT1: dominant dust is locally
plane-fronted), or a cone program built on Theorem I in 4-D shells instead of I_H. Scripts /tmp/r2_867_a.py, /tmp/r2_867_b.py deleted after K39 (contents in secs 1, 2.4).

## 8. Task #868 (SMALL-Q1, Frame-2; auditor AuditL2) — null gradients with varying direction
### 8.0 Verdict (Q1 NOT decided; exact case decided; ONE quantitative gap)
| statement | level |
|---|---|
| **Theorem EN (exact null gradients cannot rotate).** psi in C^4(R^4), psi > 0, **N = eta(d psi, d psi) == 0 on R^4**, NEC of the classical source in every null direction, any (a,b) (a = 0 included). Then psi = F(m.x) for ONE constant null m with F'' >= 0 (a convex null plane wave); with A_complete (or psi bounded) F is constant: flat. No literal A_small, no growth hypothesis | hand (8.1) on VERIFIED r2_868_a.py: (a) d_a d_b N = 2 l^c d_c H_ab + 2(H eta^-1 H)_ab (generic quartic psi, residual 0); (b) Theorem N value psi E_kk = 2(h + 2b psi\|w\|^2 - 2 kappa.w) on the N = 0 structure (linear in kappa); (c) positive control: the rotating fronts theta = L(theta).x of twist.md 2.1 have N = 0 exactly and rotate (w != 0) — Theorem EN says they cannot be global NEC members (they have caustics) |
| **Corollary Q1-weak (polynomial null gradients).** BG_lit holds with \|D psi\|_E <= C(1+r)^p, **p < 1/3**, instead of \|D psi\| bounded; U1_lit holds with \|D psi\|_E <= C(1+r)^p and **7gamma + 3p < 1** (n -> 0 at infinity kept as a hypothesis). Same constants on c, same a = 0 scope (a = 0, b > 0 excluded) | hand (8.2) on Theorem FT (K38) |
| **THE quantitative gap (Q1, exact form).** The tube iteration of Theorem I needs only, for every null k and the tubes T(L, L^beta) along k with lateral shell Sigma_L (\|x_perp\| ~ L, \|sigma\| <= 2L^beta): **(G) int_(Sigma_L) psi^3 psi_k^2 \|d_perp psi\| <= C L^(1-delta) int_(T(2L, 2L^beta)) psi^2 psi_k^2, some delta > 0, with beta > 3 (bounded psi) resp. beta > 3/(1 - 4gamma) (growth gamma)**, d_perp the Euclidean derivative along x_perp/\|x_perp\|. Pointwise sufficient: \|D psi\|_E = O(r^p) on supp psi_k, p < 1/3 resp. 7gamma + 3p < 1. Every other term is controlled by literal A_small and the GB bound on N (FT). (G) is NOT implied by literal A_small + NEC + A_complete by any argument found; no member violating it is known | hand |
| **a = 0, b > 0 (kept explicit)**: the NEC-compatible type IV points with bR = -3 + O(c) (sec. 2.4) are a local algebraic possibility only; they are not a counterexample to anything without a complete NEC member; U1_lit/BG_lit/Q1-weak are simply not claimed there | — |
| explicit non-flat complete NEC literal member | **not found** (none attempted beyond the exact limit: Theorem EN excludes the N == 0 model of a rotating null gradient for every (a,b)) | — |

### 8.1 Proof of Theorem EN (hand)
(1) d_a N = 2 H_ab l^b (l := eta^-1 d psi, H = Hess psi), so H l = 0. On Omega := {d psi != 0} the integral curve of l through x has d l/d lambda = H l = 0:
it is the full straight null line x + lambda l(x), inside Omega, l constant on it. (2) d_a d_b N = 0 and identity (a) give **d_l H = -H eta^-1 H** along the line.
With constant null n, eta(l,n) = -1, screen e_A, and H l = 0: (H eta^-1 H)_AB = sum_C H_AC H_CB, so the screen block B (2x2 symmetric) obeys B' = -B^2 for all
lambda in R. theta = tr B: theta' = -tr B^2 <= -theta^2/2, so theta == 0 (blow-up forward if theta < 0, backward if theta > 0: Riccati kernel, FORMAL clause (1) of
`anec-locked-front`, applied to -theta and to theta(-.)), then tr B^2 = 0, B == 0. (3) Hence H = h l l + l w + w l (lowered; h = H_nn, w = -H_nA e_A), box psi = 0,
R = 6 psi box psi - 12N = 0, e = 0, P = 2 psi H. Theorem N with e = 0 and null k = n + kappa + (\|kappa\|^2/2) l: psi E_kk = 2(h + 2b psi\|w\|^2 - 2 kappa.w) (identity (b)).
NEC for all kappa in R^2 forces **w = 0** and h >= 0. (4) Then d_X l = H X is parallel to l for every X (H = h l l): the direction [l] is locally constant on Omega, and
on each front (level-set piece through x, tangent l^perp) d_X l = 0 for X in l^perp, so \|l\| is constant there and the front is the WHOLE null hyperplane
x + l(x)^perp, contained in Omega. Fronts of different values are disjoint, and a front of the same value cannot meet another non-parallel one (d psi would be normal
to both): all fronts are parallel, Omega = {m.x in U}, psi = F(m.x) on Omega and locally constant on its complement, so psi = F(m.x) on R^4, and Hess psi = F'' m m with h >= 0 gives F'' >= 0.
(5) F convex on R and psi > 0: along every null line not in the fronts, psi is convex; A_complete (int psi^-2 = inf both ways) or boundedness forces F constant.
Reading: the leading-order model of a large null gradient is a plane wave; rotation of its direction is the b-shear w, and NEC is LINEAR in the screen
component kappa of k, so w must vanish for every (a,b). Rotation of large null gradients is a genuinely approximate (N != 0, scalaron-active) effect.

### 8.2 Proof of Q1-weak (hand)
Tubes S = L^beta. On T(2L, 2S): \|D psi\|_E <= C S^p = C L^(beta p), psi <= C L^(beta gamma) (gamma = 0 if bounded). Gradient term 20\|b\| psi \|grad chi\|_E \|D psi\|_E
<= C L^(beta(gamma + p) - 1); box term C L^(2 beta gamma - 2); gauge C L^(3 + beta(4gamma - 1)); kappa_c bounded by literal + GB (N), as in FT. Choose
beta in (3/(1 - 4gamma), 1/(gamma + p)): non-empty iff 7gamma + 3p < 1 (gamma = 0: p < 1/3). Iterate as smallgen 10.1 (dyadic_const after a shift).

### 8.3 Handover / open after #868
OPEN: (G) (equivalently, for the pointwise version, gradient growth p >= 1/3 on supp psi_k in members with literal A_small + NEC + A_complete).
Heuristic only (INFERENCE, not used): near a large null gradient of strength phi with N != 0 small, NEC in the screen-tilted directions k = n + kappa + ... gives
2h - 4 kappa.w + 4b psi\|w\|^2 + 2B(kappa,kappa) + (scalaron) >= 0 with \|B\| <~ c/(\|b\| psi) (visible); minimising over kappa needs h >~ \|b\| psi \|w\|^2/c:
rotation costs convexity, so bounded psi should cap phi. Turning this into (G) needs control of N's derivatives (d N = 2H l), which literal A_small does not give.
Script /tmp/r2_868_a.py kept for AuditL2.
**AuditL2 K42: Theorem EN PASS (hand; identities (a), (b) re-derived independently; Riccati step, R == 0 by density, w = 0, whole parallel fronts, F constant);
Q1-weak PASS (window non-empty iff 7gamma + 3p < 1); (G) and 8.3 heuristics: no claim, not audited. No new Lean kernel needed.** Gluing for the reuse of
`anec-locked-front` clause (1), which assumes Omega > 0 on all of R: Omega := -theta (resp. theta(-.)) is positive on [lambda0, inf); extend it below lambda0 by the
positive C^1 function Omega(lambda0) exp(Omega'(lambda0)(x - lambda0)/Omega(lambda0)); the Riccati hypothesis is used only on the half-line, so this is legitimate.
Script /tmp/r2_868_a.py deleted after K42 (contents: sec. 8.0 rows 1 (a)-(c)).

## 9. Task #870 (SMALL-GAP-G, Frame-2; auditor AuditL2) — the shell inequality (G)
### 9.0 Verdict ((G) NOT decided; sharpened to ONE residual inequality on the ROTATION of large null gradients)
| statement | level |
|---|---|
| **Theorem G# (null-adapted boxes).** Fix a null k and ONE null l with eta(k,l) = -1 (screen e_A), coordinates x = sigma k + v l + y_A e_A. Assume literal A_small(c) (a != 0, or a = 0 with b < 0; c as in U1_lit/BG_lit), NEC, n = N/psi -> 0 at infinity (or bounded psi with the l_inf condition of BG_lit), psi <= C(1+r)^gamma, and on supp psi_k: **\|psi_k\| <= C(1+r)^(p_k), \|grad_perp psi\| <= C(1+r)^(p_perp), \|psi_l\| <= C(1+r)^(p_l)** (p_perp >= 0). If **7gamma + p_k + 2p_perp < 1 and gamma + p_l < 1**, then psi_k == 0. Four independent k (each with its own l) => flat | hand (9.1) on Theorem FT (K38) + FORMAL dyadic_const |
| what G# says about large null gradients d psi = phi m (m null, phi -> inf) | choose l parallel to the dominant direction m: then psi_l = psi_A = 0 at leading order and only p_k = p (growth of phi) enters: **a large null gradient of FIXED direction only needs p < 1 - 7gamma** (bounded psi: p < 1, versus p < 1/3 in Q1-weak). The screen gradient in the fixed frame is phi times the deviation mu of m from l (psi_A = phi mu_A, psi_l = phi\|mu\|^2/2): only ROTATION of the large gradient costs, and it costs twice | hand |
| **THE residual inequality (G#)**: for each of four independent null k there is a null l (eta(k,l) = -1) such that on supp psi_k: \|psi_k psi_l\| (equivalently \|grad_perp psi\|^2 - N, with \|b\|N bounded by GB) grows like r^(2p_perp) and \|psi_k\| like r^(p_k) with **7gamma + p_k + 2p_perp < 1**, and \|psi_l\| = O(r^(1 - gamma - delta)). In words: wherever psi varies along k, a large null gradient must keep its direction within angle o(r^(p_perp)/phi) of one fixed null direction l. Not implied by any argument found; no member violating it is known | hand |
| why the exact limit does not decide it | Theorem EN (sec. 8): with N == 0 and NEC the rotation w vanishes identically, i.e. G# holds with p_perp = 0, p_l = 0. With N != 0 (\|b\|N <= C c by GB) the rotation is controlled only through the NEC cost h >~ \|b\| psi \|w\|^2/c (8.3, INFERENCE), which needs d N = 2 H l, a derivative of N that literal A_small does not bound | hand |
| a = 0, b > 0 | excluded from G# exactly as from U1_lit/BG_lit (type IV points with bR = -3 + O(c) spoil the GB bound); a local algebraic possibility, not a counterexample | — |
| member violating (G) or (G#) | **not found**. Any such member under A_complete is non-flat, so it would refute R1 rigidity; it must contain large null gradients whose direction rotates at rate >~ r^(p_perp)/phi with p_k + 2p_perp >= 1 - 7gamma, i.e. twist.md 6.3(iii)'s mutually ultra-boosted patches | hand |

### 9.1 Proof of Theorem G# (hand)
Box B = {\|sigma\| <= S, \|v\| <= W, \|y\| <= L}, cut-off chi = zeta(sigma/S) xi(v/W) eta(y/L), S = 2^j S0, W = S^omega, L = S^lambda. Since sigma = -eta(l,x), v = -eta(k,x):
**eta(grad chi, grad psi) = -(zeta'/S) psi_l - (xi'/W) psi_k + (eta'/L).grad_perp psi**, box chi = -2 d_sigma d_v chi + Lap_y chi = O(1/(SW) + 1/L^2), d_k chi = zeta'/S.
In FT's inequality the gradient term 20b int psi^3 psi_k^2 eta(grad chi, grad psi) has coefficients (times psi^2 psi_k^2, on B_(j+1), r <~ S):
psi\|psi_l\|/S <~ S^(gamma + p_l - 1), psi\|psi_k\|/W <~ S^(gamma + p_k - omega), psi\|grad_perp psi\|/L <~ S^(gamma + p_perp - lambda); box term \|b\| psi^2 \|box chi\| <~ S^(2gamma)(S^(-1-omega) + S^(-2lambda));
gauge int (d_k^2 chi) f <~ S^-2 (S W L^2) S^(4gamma) = S^(omega + 2lambda + 4gamma - 1); curvature end (Cauchy-Schwarz) the same source plus an absorbed piece; K <= -kappa0 by GB as in U1_lit/BG_lit.
All coefficients -> 0 and the source decays geometrically iff omega > gamma + p_k, lambda > gamma + p_perp (>= gamma), gamma + p_l < 1, omega + 2lambda + 4gamma < 1:
**feasible iff 7gamma + p_k + 2p_perp < 1 and gamma + p_l < 1.** A priori A_j <= poly(S_j) (polynomial gradient bounds); dyadic_const after a finite shift gives A == 0,
i.e. psi_k == 0 on R^4. With p_k = p_perp = p_l = p this is Q1-weak (7gamma + 3p < 1); the gain is that psi_l is almost free and psi_k counts once.
**AuditL2 K43: Theorem G# PASS (hand; gradient-term formula from d sigma = -l, dv = -k and -2 d sigma dv + dy^2, box chi = O(1/(SW) + 1/L^2), gauge volume S W L^2);
exponent window exact (lambda > gamma + p_perp also covers the box term); fixed-direction row PASS at leading order (psi_k = -phi, psi_A = phi mu_A, psi_l = -phi\|mu\|^2/2):
the subleading (non-dominant) parts of d psi must themselves meet the p_perp and p_l bounds. (G#): no claim, not audited.**
### 9.2 Handover / open after #870
OPEN: (G#), i.e. rotation of large null gradients with p_k + 2p_perp >= 1 - 7gamma on supp psi_k. Route to a proof (not found): a quantitative Theorem EN controlling the
rotation w by NEC (cost h >~ |b| psi |w|^2/c) needs d N = 2 H l, which literal A_small does not bound. Route to a member: twist.md 6.3(iii) mutually ultra-boosted patches
with rotating fronts; any complete NEC literal one refutes R1 rigidity.

## 10. Task #871 (SMALL-ROT, Frame-2; auditor AuditL2) — quantitative stability of Theorem EN
### 10.0 Verdict: NOT decided. (G#) stays the residual; the two inputs a quantitative EN needs are identified exactly, and literal A_small controls neither.
| statement | level |
|---|---|
| **Forced Riccati (exact, every psi).** With l = eta^-1 d psi and H = Hess psi: **d_l H + H eta^-1 H = (1/2) D^2 N** (identity (a) of sec. 8, VERIFIED r2_868_a.py, K42). EN used D^2 N = 0 to get B' = -B^2 on complete straight lines. With N != 0 the screen block obeys B' = -B^2 + (1/2)(D^2 N)_screen + (terms with H(l - l0), since the l-lines are no longer straight: d_l l = H l = dN/2) | VERIFIED identity + hand |
| **Lemma ROT (pointwise, exact, every member, NEC only).** For any null frame (l, n, e_A) at a point (eta(l,n) = -1) and unit screen kappa^: NEC along k(t) = n + t kappa^ + (t^2/2) l is a quartic q(t) = E_nn + 2t E_(n kappa^) + t^2 (E_(kappa^ kappa^) + E_(nl)) + t^3 E_(kappa^ l) + (t^4/4) E_ll >= 0 for all t, hence (univariate SOS, Gram matrix) **E_(n kappa^)^2 <= E_nn (E_(kappa^ kappa^) + E_(nl) + sqrt(E_nn E_ll))** and **E_(kappa^ l)^2 <= E_ll (E_(kappa^ kappa^) + E_(nl) + sqrt(E_nn E_ll))**. In the exact case of EN, psi E_(n kappa^) = -2 w.kappa^ (rotation) and E_(kappa^ kappa^) + E_(nl) = E_ll = 0, which is step (3) of EN | hand (two lines: q = v^T M v, v = (1,t,t^2), M PSD, \|M_13\| <= sqrt(M_11 M_33)) |
| **what a quantitative EN needs (exact list)**: (i) the Riccati forcing (D^2 N)_screen integrated along the gradient lines through supp psi_k, and (ii) the front-tangential NEC components E_(kappa^ kappa^) + E_(nl), E_ll (which contain psi e_ll, psi_l e_l and the l-pump). Both vanish identically when N == 0 (EN). Literal A_small bounds N (GB) and e, but neither D^2 N nor D e, D^2 e: there is no pointwise or local route from literal A_small to (G#); any proof must be global along complete gradient lines, as EN is | hand |
| explicit member with a rotating large near-null gradient | **not found / not attempted numerically**: by Lemma ROT a rotation of size \|w\| needs E_nn (E_(kappa^ kappa^) + E_(nl) + sqrt(E_nn E_ll)) >~ \|w\|^2 / psi^2 at EVERY point where it occurs, i.e. front-tangential NEC excess paid by scalaron Hessian or by dN, sustained along complete lines without the caustic that the unforced Riccati produces; and any complete NEC literal such member is non-flat, refuting R1 rigidity | hand |
| a = 0, b > 0 | unchanged (excluded from the tube theorems; local type IV only) | — |

### 10.1 Handover / open after #871
The R1 frontier for time-dependent members is now one statement: (G#), equivalently a global quantitative EN in which the Riccati forcing (D^2 N)_screen and the
tangential NEC excess of Lemma ROT are controlled along complete gradient lines. Not provable from first/second-order literal data (both inputs are third/fourth-order:
D^2 N, D^2 e). Next: either a global argument coupling the forced Riccati with completeness of the gradient lines (the analogue of EN step (2) with an integrable
forcing), or a construction with front expansion B > 0 balancing rotation (h >= w^T B^-1 w at leading order) and scalaron-paid tangential NEC on complete lines.
**AuditL2 K44: Lemma ROT PASS (k(t) is null for unit kappa^, \|kappa^\| = 1; Gram matrix with free (1,3) entry a: the {1,3} minor gives 2\|a\| <= sqrt(E_nn E_ll), the {1,2} minor the stated bound,
the {2,3} minor the mirror bound); forced Riccati PASS (identity (a) rearranged); the "what a quantitative EN needs" list: no claim, not audited.**

## 11. Task #872 (SMALL-ROT-MEMBER, Frame-2) — rotating-front template vs global obstruction
### 11.0 Verdict: neither built nor excluded. One new exact identity; the template is pinned down further.
| statement | level |
|---|---|
| **Gradient-flow Raychaudhuri (exact, every psi).** With l = eta^-1 d psi, H = Hess psi: **l.grad(box psi) = -tr((eta^-1 H)^2) + (1/2) box N**, and box psi = (R + 12N)/(6 psi) | VERIFIED /tmp/r2_872_a.py (generic quartic psi, residual 0, mutation detected) |
| consequence: the EXPANSION of a large gradient is visible | for a near-null structure H = h l l + l w + w l + B (screen block B), tr((eta^-1 H)^2) = tr B^2 and box psi = tr B. Literal A_small + GB give \|box psi\| <= (\|R\| + 12\|N\|)/(6 psi) <= C c(1/\|a\| + 1/\|b\|)/psi. So the trace part of the front deformation is controlled pointwise; the shear (trace-free part of B) and the null rotations H(n,e_A) = w_A, H(k,e_A) are not | hand |
| template requirements (a member violating (G#)) | the screen gradient in a fixed frame must grow like r^(p_perp), p_k + 2p_perp >= 1 - 7gamma. Front expansion is O(c/psi) (above), so the growth must come from SHEAR of the fronts or from the hidden null rotations w (Lemma ROT: paid by front-tangential NEC excess, i.e. scalaron Hessian or dN). Since d psi_A/d(sigma) = H(k,e_A), a bounded hidden rotation already gives linear growth p_perp = 1 along k; the template needs hidden rotation of size >~ S^(p_perp - 1) on boxes of length S, sustained on complete lines. No finite-parameter family meeting these was found; none was checked numerically | hand |
| global obstruction | not found: the forced Raychaudhuri has forcing (1/2) box N, whose pointwise size literal A_small does not bound (only N itself); averaged forcing is O(sup\|N\|/rho^2) on transverse discs of radius rho, but the flow lines bend with d N = 2 H l, so no averaged Riccati inequality closes | hand |
| a = 0, b > 0 | unchanged | — |

### 11.1 Assessment for Main
Sections 7-11 have reduced B2 for time-dependent members to (G#): sublinear growth of the screen gradient on supp psi_k in a null-adapted frame. Every tool available
(literal A_small, NEC pointwise, GB, Theorems I/N/U, Riccati along complete lines) controls the visible part: N, R, the expansion box psi, the exact-null limit (EN).
None controls the hidden first-order rotation (shear and H(k,e_A), H(n,e_A) of the large gradient) beyond Lemma ROT, whose right side contains third/fourth-order data
(D^2 N, D^2 e). Further progress needs either a genuinely new global estimate for those, or a large-scale numerical construction (4-D, NEC on a dense set, completeness);
neither fits a single task. Recommendation: record the R1 frontier for time-dependent literal members as (G#) (sec. 9), with Theorems FT, U1_lit, BG_lit, GL_I, PF,
EN, G# and Lemma ROT as the proved surroundings.
**AuditL2 K46 (audit-K.md): gradient-flow Raychaudhuri identity PASS (own sympy on a random rational quartic, residual 0; changing the box N coefficient from 1/2 to 1/3 is caught; by hand
it is the eta-trace of identity (a)); consequence tr((eta^-1 H)^2) = tr B^2, box psi = tr B for the near-null structure PASS. Script /tmp/r2_872_a.py deleted.**
