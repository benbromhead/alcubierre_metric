# small14.md — sector a>0, b<-(3/2)a (lam<0) of R1 on P2: generator no-go + physically weighted slice functional (task #416, SmallJ2; auditors AuditI -> AuditJ)

Tags as decisions.md item 2. Notation as small11/small13: g = psi(u,x)^-2 eta, a = alpha, b = beta, B := -b, lam = 3+2b/a,
v := psi_u, q := psi_x, p = q^2, m := psi psi_xx, e = -2a(m - 2p), D = 2+(lam-1)e-4bp, Y := psi e_u, J := D v - Y,
R1 := literal A_small(c) and A_complete. M_uu = E_uu/psi (form 1.1 of small13, VERIFIED there and by AuditI f.py).

## 0. Verdict
| statement | level |
|---|---|
| (G-sharp) For a>0, lam<0 and EVERY c>0 the one-generator data system of Theorem G (all its hypotheses except lam>0) has bounded complete solutions with psi_u != 0: no single-generator (frequency-uniform or not) argument can prove rigidity in this sector | **FORMAL** `anec-small-generator-sharp` (plain 200 ACCEPTED) + full-tensor jet realisation VERIFIED |
| (P2) Second-order perturbation of flat space, any u-frequency, a>0, b<0: forces psi_u == 0 at O(eps) | VERIFIED sympy + hand (sec. 2) |
| (W) **a>0, every b != 0: R1 member of P2 with tempered u-derivatives (H_temp(N)) and c <= c0(a,b,N) is flat** (MC TRUE, rigid). Covers the assigned sector lam<0 and also a>0, b>0 | identities VERIFIED (sympy residual 0 + quadrature to 5 digits); positivity numerics; constants + Riccati **FORMAL** `anec-small-weighted-rigid` (plain 208 ACCEPTED, final source PASS AuditJ #2085); bridge secs. 3.1-3.5 **AuditJ PASS #2088** (own sympy + quadrature of the full chain F' = int w M_uu + Q to 9-10 digits, audit-J.md J2) |
| a<0 | the same functional has the WRONG sign (v_x^2 coefficient 6a<0; numerics: min eigenvalue -70 ... -640): consistent with RefD's a<0 witnesses; not decided here | VERIFIED (control) |

## 1. (G-sharp) the one-generator system is not rigid for lam < 0
1. Exact family (hand, 3 lines): along x = x0 take q = r = 0, h(u) arbitrary bounded, psi = e^h, mu := lam-1,
   **e = 2(e^{mu h} - 1)/mu**, m = -e/(2a). Then 2 + mu e = 2e^{mu h}, J = D psi_u - psi e_u == 0 and
   **M_uu = -2 lam e^{mu h} psi h'^2 >= 0 iff lam <= 0.** (Theorem G's W-functional vanishes identically on it: J == 0.)
2. Full tensor (VERIFIED /tmp/r2_416_a.py, AuditI's f.py prelude): psi(u,x) = Psi(u) - e(u) x^2/(4a Psi(u)) realises these jets at
   x = 0 (q = r = 0, psi psi_xx = -e/(2a)); psi E_uu(x=0) = -2 lam e^{mu h} Psi h'^2: residual 0; mutation e -> 2h detected.
3. **Lean `anec-small-generator-sharp`, root `GeneratorSharp.generator_rigid_sharp` — FORMAL.** Challenge sha256
   76f75dd09c56d4400031392d2284f0541877d7515b9c6cafaf1f1de3e75003c0 (/tmp/r2_416_chal.lean; AuditI SOUND #2041); solution
   /tmp/r2_416_proof.lean (177 lines, sha256 9d775c2fed9c0e9ba35ce44a913b660d8a00e4faf5e2aea000c7dcbb3c6ddbae; witness h = d sin u,
   d = min(1/2, 1/|mu|, c a/(12(a+|b|)))); proof_submit_lemma accepted (propext, Classical.choice, Quot.sound);
   **proof_verify plain id 200 ACCEPTED, exit_code 0.** Statement: a>0, lam<0, c>0 => exist psi..m with every hypothesis of
   GeneratorRigid.generator_rigid (lines 15-22 verbatim) plus psi <= 2 and psi1(0) != 0.
   Certifies: Theorem G is sharp in lam. Does NOT certify: anything about global P2 members.
4. Reading: on the locked branch J = 0 the u-dependence is the scalaron mode in x (Y = Dv forces psi^2 v_xx ~ -v/(2a)): any proof
   in this sector must integrate over x on the scalaron scale sqrt(a) psi. Secs. 2-3 do exactly that.

## 2. Second-order perturbation theory (all frequencies) [VERIFIED /tmp/r2_416_b.py, residual 0]
psi = 1 + eps phi + eps^2 f2. O(eps): M^(1)_uu = 2 d_u^2(phi + a phi_xx); bounded + convex => phi + a phi_xx = const => (a>0)
phi = A(u) cos(x/sqrt a) + B(u) sin(x/sqrt a) (+const). O(eps^2): **M^(2)_uu = d_u^2 S + N0**, S = 2(f2 + a f2_xx) + (lam-4)phi^2 - 4a phi_x^2,
**N0 = -2 lam (n.V)^2 + (4b/a)(n_perp.V)^2**, V = (A',B'), n = (cos, sin)(x/sqrt a). Integrating M^(2) >= 0 against (T-|u|) over u
with S bounded gives, for every x, 2|lam| n.G n >= (4|b|/a) n_perp.G n_perp + o(1) (G = Cesaro mean of V V^T, b<0, lam<0); at the
x where n_perp is the top eigenvector this reads -6 gamma_1(G) >= o(1) (since 2|lam| - 4|b|/a = -6): **G = 0, phi_u == 0**.
(Pointwise-in-x version of small10's <G2> = -3A^2/a; no averaging over x, every u-frequency.)

## 3. (W) the physically weighted slice functional [a>0, every b != 0]
Fix x0. On the slice u let sigma(u,x) := int_{x0}^x dx'/psi(u,x') (physical distance), s := sgn(sigma), eps > 0,
**w := exp(-eps |sigma|), F(u) := int_R w J dx.**  Physical-scale weight: this is what a fixed x-weight cannot do (scale = psi).
3.1 Exact identities.
 (a) (VERIFIED r2_416_b.py C1, k = 0) d_u J = M_uu + psi^-1 brk0, brk0 = -4Bp v^2 + lam v Y + 4B(psi v_x + q v)^2.
 (b) (VERIFIED C2, k = 0) w psi^-1 brk0 = d_x(2a nu w psi v v_x) + w psi^-1[(-nu e + 4a nu p)v^2 + 6a psi^2 v_x^2 + (8B - 10a nu) psi q v v_x]
     - 2a nu w_x psi v v_x, nu := -lam. **The v_x^2 coefficient 6a = 2a(3-k) is b-independent: lam enters only through O(c) terms.**
 (c) d_u w = eps w s S, S := int_{x0}^x v/psi^2 (hand: d_u sigma = -S). F' = int w M_uu dx + Q(v), Q := int w psi^-1 brk0 + int (d_u w) J.
 (d) sigma-form (hand; quadrature check /tmp/r2_416_n.py sigma_form_check: x-form = sigma-form to 5 digits, 8 cases incl. a<0):
     T := psi S, v = T' - qT (' = d/dsigma), v_sigma = psi v_x, dsigma = dx/psi; with A := int w T^2, V := int w v^2, Vs := int w v_sigma^2:
     **Q = eps^2 A + 6a Vs + E**, E = -2eps int w s q T^2 + eps int w s T(D-2)v + 2a eps(nu-1) int w s v v' + 2a eps^2 int w T v'
     - 12a eps int w s T q v' + 2a eps int w s T m v + int w(-nu e + 4a nu p)v^2 + (8B - 10a nu) int w q v v'.
     (main term: 2eps int w s T T' = eps^2 A, by parts on each half-line, T(0) = 0.)
 (e) F = 2eps int s w psi T - 4 int w psi q T + int w psi(D-2)v + 2a eps int s w psi v' - 12a int w psi q v' + 2a int w psi m v (sigma-measure).
3.2 Bounds (hand). A_small(c): |e| <= c/3, |b| p <= 2c/3, |b||m| <= c => kappa0^2 := 2c/(3|b|) >= q^2, m0 := c/|b| >= |m| = |q'|,
 d0 := 38c/3 >= |D-2|, z0 := 47c/3 + 8ac/|b| >= |-nu e + 4a nu p|; N1 := |nu-1| = |4+2b/a|, N2 := |8B-10a nu|/a = |30+12b/a|.
 Interpolation (T(0) = 0, by parts): Bq := int w T'^2 <= eps sqrt(A Bq) + sqrt(A Cq), Cq := int w T''^2 <= 3(Vs + m0^2 A + kappa0^2 Bq)
 (T'' = v' + mT + qT'), V <= 2Bq + 2 kappa0^2 A. Cauchy-Schwarz: |E| <= 2eps kappa0 A + eps d0 sqrt(AV) + 2a eps N1 sqrt(V Vs)
 + 2a eps^2 sqrt(A Vs) + 12a eps kappa0 sqrt(A Vs) + 2a eps m0 sqrt(AV) + z0 V + a N2 kappa0 sqrt(V Vs);
 |F| <= sqrt(Npsi)[(2eps+4kappa0)sqrt A + (d0+2a m0)sqrt V + (2a eps+12a kappa0)sqrt Vs], Npsi := int w psi^2 dsigma <= 2psi0^2/(eps-2kappa0)
 (|d ln psi/dsigma| = |q| <= kappa0). With delta := eps sqrt(a): sqrt(A Vs) <= P/(2 delta), P := eps^2 A + 6a Vs, and delta V <= 6P.
 Constants (Lean kernel, sec. 4): with 16 delta <= 1, 256 N1^2 delta <= 1, 64 kappa0 <= eps, 16 m0 <= eps^2, 6144 d0^2 <= delta,
 24576 a^2 m0^2 <= delta, 192 z0 <= delta, 192 sqrt(a) kappa0 <= 1, 1024 N2^2 kappa0^2 a <= delta:
 **F' >= int w M_uu + (5/8)P and eps F^2 <= 55 psi0^2 F'.** (Lean: 2 delta alpha beta <= P, delta gamma^2 <= 6P, errors <= 3P/8,
 eps F^2 <= 34 psi0^2 P.) Each inequality holds for c small since kappa0 ~ sqrt(c), m0, d0, z0 ~ c: c0(a,b,N) is the min of the
 resulting explicit bounds with eps := delta/sqrt(a), delta := min(1/16, 1/(256 N1^2)), plus (2N+8)kappa0 <= eps.
3.3 Theorem W. a>0, b != 0; psi(u,x) > 0 on R^2 smooth, NEC of S_cl (so M_uu >= 0), literal A_small(c), the generator x = x0 complete
 (int psi0^-2 du = inf both ends, psi0(u) := psi(u,x0)), and H_temp(N): on each compact u-set, |psi_u|, psi|psi_ux|, psi^2|psi_uxx|,
 |psi_uu|, psi|psi_uux|, psi^2|psi_uuxx| <= C(1+|x|)^N (justifies differentiating F under the integral and the vanishing of all
 boundary terms at x -> +-inf: w <= (1 + kappa0|x-x0|/psi0)^(-eps/kappa0)). Then c <= c0(a,b,N) (the seven inequalities with
 eps := delta/sqrt(a), plus (2N+8)kappa0 <= eps) gives: Riccati (riccati_weight, FORMAL) => F == 0 => P == 0 => T == 0 => **psi_u == 0**.
 With A_complete on the tilted lines the static profile is flat by the plane theorem (FORMAL anec-small-plane, c <= 3/35). **MC TRUE, rigid.**
 H_temp(N) holds for every candidate named in small10-12 (AdS-like slices psi ~ a(u)|x|: N = 1).
3.4 Numerics (/tmp/r2_416_n.py; Galerkin, 260 sine modes, Q vs N(v) = int w psi^-1 v^2, smallest generalised eigenvalue):
 flat slice, eps = 0.3 / 0.1: (a,b) = (1,-2) +0.91/+0.42; (1,-5) +0.11/+0.31; (1,-1) +0.98/+0.43; (1,1) +0.85/+0.42; (1,3) +0.53/+0.38;
 control a<0: (-1,1) -630/-70, (-1,-1) -639/-71. Curved/AdS-like slices psi = sqrt(1+k^2(x-3)^2)(1+eta cos kx x), eps = 0.2:
 positive whenever A_small holds (|e| <= 0.14), e.g. (1,-5) +0.38, +0.35, +0.25; negative only at |b|Ric ~ 11-29 (A_small violated)
 and (1,2) at |b|Ric = 0.25 (c too large). Margin ~ 2 sqrt(6) eps sqrt(a) as predicted by the Fourier symbol of P.

3.5 Bridge details (hand; each step to be audited).
 (i) 3.1(b) without w_xx: from C2, Q_0's weight part a nu (w_xx psi + w_x q)v^2 = a nu (w_x psi)_x v^2, so
     w psi^-1 brk0 = d_x(2a nu w psi v v_x) - 2a nu w_x psi v v_x + w psi^-1[...]; only w_x enters (w Lipschitz, kink at x0 harmless:
     w psi v v_x is continuous), and -2a nu w_x psi v v_x dx = 2a nu eps s w v v' dsigma (w_x = -eps s w/psi).
 (ii) Y = -2a[(psi^2 v_x)_x - 6 psi q v_x + m v]; in X the term 2a eps int w s S (psi^2 v_x)_x dx is integrated by parts once
     ((w s S)_x = -eps w S/psi + w s v/psi^2; S(x0) = 0 so s' contributes nothing), giving 2a eps^2 int w T v' - 2a eps int w s v v'.
 (iii) d psi/dsigma = psi q, dq/dsigma = m, T' = qT + v, so v = T' - qT and T'' = v' + mT + qT'.
 (iv) 2eps int w s T v = eps int w s (T^2)' - 2eps int w s q T^2 = eps^2 A - 2eps int w s q T^2 (each half-line by parts, T(0) = 0).
 (v) Bq = eps int w s T T' - int w T T'' (by parts, T(0) = 0) <= eps sqrt(A Bq) + sqrt(A Cq).
 (vi) F: 2 int w psi v = 2eps int s w psi T - 4 int w psi q T; -int w Y dx = -2a int w_x psi^2 v_x - 12a int w psi q v' + 2a int w psi m v.
 (vii) Npsi <= psi0^2 int exp(-(eps - 2kappa0)|sigma|) since |d ln psi/dsigma| <= kappa0.
 (viii) H_temp(N) with (2N+8)kappa0 <= eps: |x - x0| <= psi0(e^{kappa0|sigma|} - 1)/kappa0, so every integrand is O(e^{-(eps-(2N+6)kappa0)|sigma|})
     in dsigma, all boundary terms at sigma -> +-inf vanish and F' = int d_u(wJ) dx by dominated convergence (locally uniform in u).
 (ix) A_small bounds (as in generator_rigid lines 16-18): |e| <= c/3, |b| q^2 <= 2c/3, |b||m| <= c; |(2b/a)e| = 4|b||m-2q^2| <= 28c/3;
     d0 = 2c/3 + 28c/3 + 8c/3, z0 = (c + 28c/3) + (12a + 8|b|)(2c/(3|b|)).

## 4. Lean
`anec-small-weighted-rigid`, root `WeightedRigid.weighted_rigid` — **FORMAL.** Challenge sha256
7e94fd98e298389b5c793d4e9e1b8a06de23055cd21cbcefe5d96ae697dcb51b (/tmp/r2_416_chal2.lean; AuditI SOUND #2063, own SLSQP cone check
min Q/L^2 = 0.339); solution /tmp/r2_416_wr_full.lean (453 lines, sha256 daa7987bb39e00d54cbf16f701e34b5ddd4d139bab7ed2c5955b8af221379473;
riccati_weight + prim_surj verbatim from anec-small-generator-rigid; lemmas stepB, stepACD, stepE, stepF); proof_submit_lemma accepted
(propext, Classical.choice, Quot.sound); **proof_verify plain id 208 ACCEPTED, exit_code 0.**
Statement: functions alpha = sqrt A, beta = sqrt Vs, gamma = sqrt V, x = sqrt Bq, y = sqrt Cq, nu = sqrt Npsi of u, F with derivative F1;
hypotheses = interpolation (v), Cq and V bounds (iii), the E bound as a lower bound on F1 (with int w M_uu >= 0 dropped), the F bound (vi),
the Npsi bound (vii), the nine smallness inequalities, psi0 continuous, positive, complete at both ends => alpha == 0.
Certifies: the constants and the Riccati step. Does NOT certify: 3.1 (sympy + quadrature), 3.5 (hand), H_temp justification, the plane theorem step (FORMAL elsewhere).

## 5. Audit record / handover
AuditI SOUND #2041 (generator-sharp); final source PASS + paranoid id 205 ACCEPTED (6 kernels): TERMINAL.
AuditI SOUND #2063 (weighted-rigid statement, abstract kernel); plain 208 ACCEPTED; AuditJ final source PASS #2085, paranoid id 211 ACCEPTED (6 kernels, #2092): TERMINAL.
AuditJ bridge PASS #2088 (audit-J.md J2): 3.1(a),(b) own sympy (mutation 6a->7a detected); 3.1(c)-(e) and F' = int w M_uu + Q by
quadrature with exact sigma on 6 explicit psi(u,x) (bounded and AdS-like slices, a<0 and b>0 included); 3.5 (ii),(iv)-(ix) by hand
((2N+5)kappa0 < eps suffices in (viii)).
Scope of the decided statement: P2 members with H_temp(N) (polynomial growth of the listed u-derivatives in x, locally uniform in u);
literal R1 without H_temp stays OPEN only for members whose u-derivatives grow faster than any fixed power of |x| on some slice.
Open: (a) remove H_temp (needs control of u-derivatives at AdS-like slice ends, or a cut-off with signed boundary terms);
(b) class (b) psi(u,x,y): see sec. 4.1 (identities extend; point-centred weights obstructed by scaling); (c) a < 0 is NOT covered (6a < 0).

## 4. Task #425 (SMALL-W2): class psi(u,x,y) and the hypothesis H_temp
### 4.0 Verdict
| item | result | level |
|---|---|---|
| transverse identities of 3.1 for psi(u,x,y) (any k, any weight w(x,y)) | hold verbatim with d_x -> grad, psi_xx -> Lap, p -> |grad psi|^2 | VERIFIED /tmp/r2_425_a.py (residual 0, AuditI's class-(b) M_uu form #2051) |
| Theorem W for class (b) | **NOT obtained**: dimensional obstruction 4.1 (any point-centred physical weight) | hand (scaling + explicit test function) |
| H_temp implied by literal A_small + A_complete? | **NO** (explicit member, 4.2); whether NEC adds growth control: OPEN | hand |
| H_temp weakened | Theorem W holds under H_phys(gamma0): growth <= C e^{gamma0 |sigma|} in PHYSICAL slice distance, gamma0 = delta/(4 sqrt a) independent of c and N | hand on the PASSed bridge (3.5 (viii)) |
| corollary | every non-flat P2 member of R1 (a>0, b != 0, c <= c0(a,b)) has, for some u and every x0, u-derivatives growing faster than e^{gamma0 sigma} on that slice | from Theorem W |
### 4.1 Class (b): why the weighted functional does not extend (d = 2 transverse dimensions)
(i) VERIFIED: with N = |grad psi|^2, e = -2a(psi Lap psi - 2N), D = 2+(lam-1)e-4bN, Y = psi e_u, J = Dv - Y,
 d_u(psi^k J) = psi^(k-1)(psi M_uu + brk_k) and w psi^(k-1) brk_k = div(2a nu w psi^(k+1) v grad v - a nu psi^(k+1) v^2 grad w) + Q_k with
 Q_k = w psi^(k-1)[(k D0 - nu e + (4kB + 4a nu)N)v^2 + 2a(3-k) psi^2 |grad v|^2 + (8B - 2a nu(k+5)) psi v grad psi.grad v] + a nu(Lap w psi^(k+1)
 + (k+1) psi^k grad psi.grad w)v^2 (nu = k - lam): the 6a (k = 0) transverse gradient coefficient survives in 2-D.
(ii) Scaling (exact, isometry x -> L x, psi -> L psi): for a weight of physical width 1/eps centred at p0, F_k = int w psi^k J d^dx and the
 positive form P_k ~ int w psi^(k-1)(v^2 + psi^2|grad v|^2) d^dx satisfy F_k^2/P_k ~ psi0^(d+1+k)/eps^d. Riccati along the generator through
 p0 needs psi0^2, i.e. **k = 1 - d** (d = 1: k = 0, Theorem W; d = 2: k = -1).
(iii) Positivity forces k >= 0 in every d: on a slice with psi(u0,.) = const take v = cos(omega x) g, g a smooth envelope of physical width
 L with 1/omega << L << 1/eps and eps << omega << 1/sqrt(a). The cross term (d_u w) J is O(eps^2/omega^2) relative, the weight
 derivatives O(eps L) relative, so Q_k = int w [2k v^2 + 2a(3-k)|grad v|^2](1 + o(1)) = (2k + O(a omega^2)) int w v^2: negative for k < 0.
 Low frequencies alone would allow k = -1 (coefficient 2k + 2d = 2 at d = 2), the band eps << omega << 1/sqrt(a) does not.
(iv) Hence with k = 0 in d = 2 the Riccati inequality reads F' >= theta F^2/psi0^3 and closes only if int psi0^-3 du = inf at both ends
 (e.g. psi bounded above on one generator); with k = -1 it is false. A point-centred physical weight cannot decide class (b);
 a proof needs either a 1-D (line-centred) weight in the 2-D slice (cut-locus / focal geometry and the y-terms of the weight derivative,
 |psi d_y sigma| <= kappa0 |sigma| e^(kappa0|sigma|), are then not controlled by the core form) or a non-Riccati closing step.
 Dead end recorded: y-integration of the per-line 1-D functional leaves a v^2 sigma^2 term that the exponential weight cannot absorb.
### 4.2 H_temp
(i) Not implied by literal A_small + A_complete: psi = 1 + beta0 phi(e^x u), phi in C_c^inf, 0 < beta0 small. With t = e^x u:
 psi_x = beta0 t phi'(t), psi_xx = beta0(t phi' + t^2 phi'')(t), so |q|, |m|, |e| <= C beta0 (all three literal A_small bounds),
 1 - beta0 max|phi| <= psi <= 1 + beta0 max|phi| (every null line complete), while psi_u = beta0 e^x phi'(e^x u) grows like e^x = e^(sigma)
 (sigma ~ x): H_temp(N) fails for every N and H_phys(gamma) for every gamma < 1. NEC is not checked (a generic pulse violates M_uu >= 0);
 whether NEC + A_small + A_complete force sub-exponential growth in sigma is OPEN: no component of the NEC block bounds psi_u pointwise
 (M_uu contains the free psi_uu, M_xx is static, M_ux^2 <= M_uu M_xx only couples v_x to psi_uu). Only u-AVERAGES are controlled:
 |int_{u1}^{u2} psi_ux du| <= 2 kappa0 and |int_{u1}^{u2} psi_u du| <= |psi(u2,x0) - psi(u1,x0)| + 2 kappa0 |x - x0|.
(ii) Weakening (hand, on AuditJ's 3.5 (viii) count: integrands need eps > 2 gamma + 5 kappa0): Theorem W holds with H_temp(N) replaced by
 H_phys(gamma0): on compact u-sets |psi_u|, |d_sigma psi_u|, |d_sigma^2 psi_u|, |psi_uu|, |d_sigma psi_uu|, |d_sigma^2 psi_uu| <= C e^(gamma0|sigma|),
 gamma0 := delta/(4 sqrt a) (eps = delta/sqrt a, 64 kappa0 <= eps). H_temp(N) => H_phys(gamma0) once (N+2) kappa0 <= gamma0, so the
 constant no longer depends on N. Cut-off weights (compact W) were tried and fail: W'' ~ W/(R-sigma)^2 near the edge enters as
 2a int W'' T v' against 6a int W v'^2.

## 6. Task #427 (SMALL-X): violators in the super-exponential growth window?
### 6.0 Verdict
| item | result | level |
|---|---|---|
| the exact window family psi = F(e^x u) (any F, u != 0) | is X_{-1} (boost-translation self-similar, y = ln u + x) on each half-space u > 0, u < 0: Theorem X (small10 sec. 2) => F constant on each, smoothness at u = 0 => flat | hand on PASSed Theorem X |
| general window family psi = 1 + bb Phi(e^x u, x) | O(bb) part of M_uu = e^{2x} d_T^2 g, g := 2Phi + 2a(T^2 Phi_TT + T Phi_T + 2T Phi_Tx + Phi_xx), T = e^x u; NEC at O(bb) => g convex in T; bounded (A_small bounds T Phi_T, T^2 Phi_TT, Phi_x, Phi_xx) => g = g0(x) => on u > 0 (and u < 0) Phi = P(x) + A(ln|u|) cos(r/sqrt a) + B(ln|u|) sin(r/sqrt a), r = x + (ln|u|)/2: u-derivatives carry no e^x factor | VERIFIED /tmp/r2_427_a.py (residual 0) + hand |
| any branch bifurcating from flat (psi = 1 + bb h + O(bb^2), R1 for small |bb|), any growth | O(bb): M^(1) = 2 Hess_(u,x)(h + a h_xx) >= 0 on R^2 (VERIFIED uu entry; full block from small10 sec. 4: M = D^2 h~ + eps H2 - ..., h~ = psi(2-e)); completeness for +-bb => h sublinear on every null line, A_small => h_xx bounded => h + a h_xx convex and sublinear on R^2 => constant => **h = const + A(u) cos(x/sqrt a) + B(u) sin(x/sqrt a), psi_u bounded in x at first order**; second order (sec. 2) => A' = B' = 0 when the first and second variations are bounded | hand on VERIFIED identities |
| non-perturbative growth bound from NEC | **OPEN**; no ODE comparison in sigma found (6.2) | — |
| structural restriction from Theorem W (pointwise-in-u version) | if F(u) is finite for u > u_s with H_phys locally uniform there, Riccati with the +inf end alone gives F <= 0 and int_{u1}^inf P du <= |F(u1)|/theta: a violator must concentrate its super-exponential growth at slice infinity near isolated null hypersurfaces u = u_s, with the weighted mean velocity F jumping from +inf (u -> u_s-) to -inf (u -> u_s+) | hand |
### 6.1 Why the window looks empty at leading order
Every term of M_uu carries exactly two u-derivatives, so under T = e^x u, M_uu = e^{2x} m(Phi-jets in (T,x)) exactly (VERIFIED for the
O(bb^2) part; all orders by homogeneity): fast growth does not break the amplitude expansion. At leading order NEC becomes the scalaron
constraint Phi + a (d_s + d_x)^2 Phi = 0 (s = ln T) — the O(1/eps) condition of small11 sec. 3(a) in exact form — whose bounded solutions
are scalaron modes in x with u-dependence through ln u only (no e^x scaling). A pulse of width e^{-x} in u is therefore not a solution;
the self-similar Euler solutions cos(ln|T|/sqrt a) are singular at u = 0. Numerics were not run: a blind 2-D search in this window
reduces to the DSS searches of small10/small11 (controls unreliable), and the O(bb) theorem above is stronger than a finite search.
### 6.2 Obstruction to a NEC growth bound
In NEC = (M_uu >= 0, M_xx >= 0, M_ux^2 <= M_uu M_xx), M_uu contains the free psi_uu, M_xx is static, and M_ux couples v_x only to
psi_uu; with K := Hess(h~) + eps Hess(psi), K_ux = d_x(h~_u) + eps v_x, but the x-integral of K_xx involves e_x (psi psi_xxx), which A_small
does not bound. Pointwise growth of psi_u at fixed u is compatible with A_small + A_complete even on a single slice (pulse train
psi = 1 + sum_n b_n phi(e^n u) chi(x - n): psi_x, psi_xx bounded, psi_u(0,x) ~ e^x), so a bound must use NEC non-perturbatively;
the leading-order analysis (6.0 row 2) indicates it should hold but gives no uniform constant.
### 6.3 Next
(a) prove the O(bb)-to-nonlinear step: show that within the growth window the O(bb^2) remainder cannot compensate a nonzero d_T^2 g
(needs an a-priori smallness of bb Phi in the window: A_small gives |Phi_T T|, |Phi_x| <= C c only); (b) Theorem W with a moving
centre x0(u) -> infinity tracking the growth, to exclude the u = u_s concentration.

## 7. Task #428 (SMALL-Y): moving centre / window bound — NOT closed
| item | result | level |
|---|---|---|
| moving centre x0(u) | cannot help: the singular u-set of F is centre-independent, since e^{-eps|sigma_{x0}|} <= e^{eps d(x0,x0')} e^{-eps|sigma_{x0'}|} at fixed u (d = slice distance), so finiteness of every weighted slice integral is the same for all centres, moving or not | hand |
| truncated / one-sided weights (W(R) = 0 at a moving edge) | the main cross term gains a GOOD edge term |W'(R)| T(R)^2, but the Y-part and the nu-1 term give |W'(R)|[2a S psi^2 v_x + a(nu-1) v^2](R): the edge quadratic form in (T, v, v_x) has a T v_x term and no v_x^2 term, hence is indefinite; W'(R) = 0 brings back 2a int W'' T v' against 6a int W v'^2 with W''/W unbounded at the edge (sec. 4.2) | hand |
| NEW exact integrating factor | **chi psi J = d_u Phi - 4b q^2 chi psi psi_u, chi := D0^{-(lam+1)/(lam-1)}, Phi := (psi^2/2) D0^{-2/(lam-1)}, D0 = 2 + (lam-1)e** (lam -> 1: e^{-e}); it is the exact form of Theorem G's chi = e^{-sigma e} | VERIFIED /tmp/r2_428_a.py (numerical residual <= 2e-17 at 3 points, 3 (a,b); symbolic simplify inconclusive on the rational powers) |
| growth-free functional | G(u) := int e^{-eps|sigma|} Phi dx is finite and continuous for EVERY u under literal A_small alone (psi <= psi0 + kappa0|x|, |e| <= c/3); on regular u-intervals G' = (weighted mean of chi psi J) + O(c) v-terms + cross term, so Theorem W's F is G' up to O(c) | hand |
| what would close alpha>0 in P2 | distributional convexity-type inequality for G across a singular slice u_s, equivalently: the u-smeared edge flux at slice infinity, lim_R int eta(u) |W'(R)|[T^2 + 2aS psi^2 v_x + a(nu-1)v^2](u,R) du, is >= 0 (or -> 0) | OPEN |
Reading: the only escape left for a violator in P2 with alpha>0 is NEC-compatible flux injected from slice infinity along an isolated null
hypersurface u = u_s (super-exponential u-derivative growth at the AdS-like slice ends, with the convex-on-each-side, Lambda-shaped
weighted mean G). No example is known; the O(bb) analysis of sec. 6 excludes it to first order in amplitude.

## 8. Task #431 (SMALL-E2): the Lambda cusp of G — NOT decided
| item | result | level |
|---|---|---|
| exact identity chi psi J = d_u Phi - 4b q^2 chi psi psi_u (sec. 7) | **PASS** (AuditJ #2115, own sympy /tmp/r2_422_phi.py, residual 0); valid for D0 > 0 (A_small) and lam != 1 | VERIFIED |
| Lambda cusp to first order in amplitude, ANY growth | **excluded**. psi = 1 + bb h: NEC at O(bb) gives H := h + a h_xx with H_uu >= 0 at every x (sec. 6). For w = e^{-eps|x - x0|}, w + a w'' = (1 + a eps^2) w - 2a eps delta_{x0}, so (1 + a eps^2) int w h dx - 2a eps h(u,x0) = int w H dx, an integral of u-convex functions that is finite for every u (H has no u-derivatives). Hence G1(u) := int w h dx = [convex + 2a eps h(u,x0)]/(1 + a eps^2): G1'' >= 2a eps h_uu(u,x0)/(1 + a eps^2) as distributions, with h(.,x0) smooth: no concave kink, whatever the growth of h_u at slice infinity | hand on VERIFIED O(bb) identities |
| non-linear pointwise version | fails exactly at the cusp: d_u^2 Phi = chi psi M_uu + chi form(X,Y) + d_u(4b q^2 chi psi psi_u) (Theorem G's W' identity with the exact chi). form is negative only near the locked direction J = 0, which is where Phi_u = 0, i.e. at the top of a peak of Phi(.,x); there d_u^2 Phi >= 2 lam chi X^2 (+ b-term), so for lam < 0 (and, through -4b(psi psi_ux + qX)^2, for b > 0) a peak of height A(x) and width delta(x) is allowed pointwise once |lam| psi_u^2 >~ A/delta^2. A pointwise u-convexity of a local function of (psi, x-jets) is therefore not available; every x-integration that restores positivity (sec. 3) moves the same quadratic terms to the slice boundary (sec. 7, row 2) | hand |
| kinematics of a cusp | possible: with psi(u,x) - psi(u,x0) Lipschitz in x only, |Delta_u psi(x)| <= |Delta_u psi(x0)| + 2 kappa0 |x - x0| does not vanish uniformly as the u-window shrinks, so G(u) - G(u_s) ~ -(tail of int w A(x) dx beyond X(|u - u_s|)) with infinite slope is compatible with G continuous | hand |
| NEC-compatible flux from slice infinity (construction) | not found. Exact locking (J == 0) fails at the nodes of the scalaron mode (M_uu = 4b psi psi_ux^2 < 0 for b < 0, sec. 2 sign), and the O(bb) row above kills every small-amplitude attempt | hand |
Status: alpha > 0 in P2 remains decided only under H_phys(gamma0) (Theorem W). The missing statement is non-perturbative: a
Lambda-shaped weighted mean G at an isolated null hypersurface u = u_s, fed by near-locked peaks at slice infinity, is excluded to O(bb)
but not beyond. Suggested attack: a non-linear analogue of the w + a w'' identity, i.e. a weight acting on x-jets that turns
int w chi form(X,Y) dx into a u-convex quantity without x-integration by parts of u-derivatives (the O(bb) identity works because M^(1)
is linear in h and the e-term is a pure d_u^2 of x-jets).

## 9. Task #432 (SMALL-E3): non-linear analogue of the weight identity — FAILS; the breaking terms
| item | result | level |
|---|---|---|
| exact local u-convex quantity | **none exists**: a local H(psi, e, q) with d_u^2 H = mu psi M_uu + (terms quadratic in first u-derivatives) needs H_psi = mu D, H_e = -mu psi, H_q = 0 (q_uu = psi_uxx occurs in no NEC component), hence mu_q = 0 and mu D_q = 0, contradicting D_q = -8bq. The obstruction is the term -4b q^2 psi_uu in M_uu (the b |grad psi|^2 d^2 psi part of (3)H) | hand (3 lines) |
| best local choice Phi (exact chi) | **d_u^2 Phi = chi psi M_uu + chi form(X,Y) + 4b q^2 chi psi psi_uu + 4b X d_u(q^2 chi psi)**, form = D0 X^2 + (lam-1-sD) X Y + s Y^2 - 4b(psi psi_ux + qX)^2, s = (lam+1)/D0; also d_u(chi psi J) = chi psi M_uu + chi form (Theorem G identity with the exact chi) | VERIFIED /tmp/r2_432_a.py (numeric residual <= 1.3e-16 at 3 points, 3 (a,b)) |
| breaking terms and their sign at a cusp (top of a peak of Phi(.,x), Phi_u = 0, so J = 4b q^2 X/D-small, i.e. near-locked Y ~ DX) | (i) chi form ~ chi[2 lam X^2 - 4b(psi psi_ux + qX)^2] + O(c)X^2: **negative** for lam < 0 (any b < 0) and, through the gradient term, for b > 0; (ii) 4b q^2 chi psi psi_uu: at a psi-peak psi_uu < 0, so its sign is -sgn b: **helps for b < 0, hurts for b > 0**, size <= (8c/3) chi psi |psi_uu|; (iii) 4b X d_u(q^2 chi psi): O(c) X^2 + O(sqrt c) X |psi_ux|, indefinite. At first order in amplitude all three are O(bb^2), which is why sec. 8 closes there | hand on VERIFIED identity |
| size of an admissible concave peak (INFERENCE) | a peak of Phi(.,x) of height A and width delta needs |Phi_uu| ~ A/delta^2 <= 2|lam| chi X^2 near J = 0; locking gives Delta e ~ 2 Delta psi/psi with |e| <= c/3, so A/Phi <~ (4/9)|lam| c^2 (b < 0). Peaks are thus small in relative height but not excluded; a cusp of G built from them has finite depth (int w psi^2 < inf) and infinite slope, consistent with sec. 8 kinematics | hand, not audited |
Conclusion: the O(bb) mechanism (pointwise u-convexity of a local x-jet quantity) has no non-linear analogue; the obstruction is
precisely the near-locked quadratic form (negative where Phi_u = 0) plus, for b > 0, the -4b q^2 psi_uu term. alpha > 0 in P2 stays
decided only under H_phys(gamma0) (Theorem W) and to first order in amplitude without it. Any closing argument must couple
x-structure (scalaron-mode cost at nodes, sec. 2 / small12) with the edge flux, i.e. it cannot be pointwise in x.

## 10. Task #437 (SMALL-EDGE): coupling the node cost with the edge — NOT closed
### 10.0 Verdict
| item | result | level |
|---|---|---|
| exact slice operator | **J = L v, L := 2a psi^2 d_x^2 - 8a psi q d_x + K, K := 2 + (lam-2)e + 4(a-b)q^2**: the locked branch J = 0 is EXACTLY the linear scalaron ODE L v = 0 on each slice; also brk0 = 4bq^2 v^2 + lam v(Dv - J) - 4b(v_sigma + qv)^2 | VERIFIED /tmp/r2_437_a.py (sympy residual 0) |
| local (node-cost) form with weights that vanish at an edge (lam < 0, any k in (0,1]) | the k-version of 3.1(b) (C2, 2a(3-k) gradient coefficient, k D0 ~ 2k zero-order coefficient) is pointwise positive, Q_k >= int w psi^(k-1)[(k/2)v^2 + 2a(psi v_x)^2], for every weight with **psi^2 w''/w >= (psi w'/w)^2/2 - k/(4a nu)** (nu = k - lam > 0) and c <= c(a,b,k): this admits compact supports with quadratic vanishing w ~ d^2 (equality case), so the LOCAL part has no edge flux | random test, 2e5 admissible samples (a in [1e-2,1e2], b < -(3/2)a, k in (0,1]): min normalised eigenvalue 0.586 > 0 (/tmp/r2_437_a.py); proof by hand of the 2x2 form not written |
| growth-free monotone functional (lam < 0) | with a u-INDEPENDENT coordinate weight omega of width L there is no cross term; on a u-window where psi <= Psi on supp omega, F_c := int omega psi^k J dx is finite for every u (no growth hypothesis) and nondecreasing once L >= 3 Psi sqrt(2a nu/k); since Psi <= psi0max + kappa0 L this holds for all large L when 3 kappa0 sqrt(2a nu/k) < 1. A singular slice u_s inside the window is invisible to it (the growth sits at slice infinity) | hand on the row above |
| why it does not close | (a) physical (u-dependent) compact weights: the Y-part of the cross term gives 2a int W'' T v' (sec. 3.5(ii) with general W), and near an edge W''/W is unbounded; integrating by parts leaves 2a W''(R) T(R) v(R) for quadratic edges or -2a int W''' T v with |W'''|/W'' = (n-2)/d for W ~ d^n: indefinite either way. (b) coordinate weights: F_c^2/P_c ~ Psi^(k+1) L, so no Riccati along a generator with psi0 unbounded (Theorem E), and F_c has no exact growth-free primitive: chi_k psi^k J = d_u Phi_k - 4b q^2 chi_k psi^k psi_u with chi_k = D0^(-(lam+k)/(lam-1)), and the q^2 psi_u remainder (and the omega_x terms if it is moved into an x-divergence) is first order in psi_u, not exact | hand (chi_k: same 3-line computation as sec. 7) |
| sector b > 0 | not covered by any of the above: nu < 0 there and the weight-curvature term a nu psi^2 w'' changes sign | — |
### 10.1 What would close it
A weight that is physical in the interior (to carry the low-frequency cross-term positivity and the psi0^2 Riccati scaling of Theorem W)
and u-independent near its edge (so that the cross term has no W'' T v' edge part), glued where psi is bounded on the window. The
gluing region carries both a cross term and a coordinate-curvature term; whether the 2 x 2 form stays positive there is the
remaining computation.
### 10.2 Repair of sec. 6 row 1 (AuditJ J10 note)
psi = F(e^x u) on u > 0 is X_{-1} with y = ln u + x. One-ended rays suffice: the null line x = x0 + m u stays in u > 0 for u >= u0 > 0,
with dy/du = 1/u + m, so m > 0 rays reach y -> +inf and m < 0 rays reach y -> -inf, each with |dy/du| >= |m|/2 for u large; A_complete
gives int^{+-inf} F^-2 dy = inf at both y-ends from two different one-ended rays, and Theorem X's static reduction + plane theorem then
make F constant on u > 0; u < 0 is the same with F_-(y) = F(-e^y). Tag: hand, re-audit requested.

## 11. Task #473 (SMALL-GLUE): glued weights — H_temp reduced to the two ends of u (b < -(3/2)a); b > 0 not covered
### 11.0 Verdict
| item | result | level |
|---|---|---|
| glued weight | w = W(|sigma|) omega(x): W = e^{-eps f}, f(s) = s (s <= sigma_c), smooth C^1 transition of width l_t to a constant (W flat beyond sigma_c + l_t, so d_u w = 0 there: no cross term), omega u-INDEPENDENT smoothstep, 1 on |x| <= L1, quadratic vanishing at |x| = L2, with L1 chosen so that sigma(u, +-L1) >= sigma_c + l_t on the u-window | — |
| positivity of the exact glued form Q_k(v) = int w psi^(k-1) brk_k dx + int (d_u w) psi^k J dx, lam < 0 | **positive**: min generalised eigenvalue vs int w psi^(k-1) v^2: (a,b) = (1,-2), (1,-5), (2,-7), k = 0.1: +0.19 ... +0.24; k = 0.3: +0.57 ... +0.63; flat and curved/AdS-like slices (|e| <= 0.07); controls: a < 0 -393, b > 0 (nu < 0) -21. (eps = 0.2, sigma_c = 10, l_t = 5, L1 = 20, L2 = 55, Galerkin 300 modes supported in |x| < L2.) A first run with modes beyond L2 gave spurious ~ -3e-4 (modes where w == 0) | VERIFIED numerically /tmp/r2_473_n2.py; **no hand proof** of the glued 2x2 form yet (regions: physical interior = Theorem W at k > 0; transition f'' <= 0 so W'' >= 0; coordinate edge = sec. 10 pointwise form) |
| consequence: monotone functional with NO growth hypothesis on a compact u-window | F_g(u) := int w psi^k J dx is finite and nondecreasing on [u1, u2] for every k in (0, k1], sigma_c, L (psi is bounded on [u1,u2] x [-L2,L2]; transition width L2 - L1 >= 3 Psi sqrt(2a nu/k), Psi <= Psi0 + kappa0 L2, satisfiable for large L when 3 kappa0 sqrt(2a nu/k) < 1) | hand on the row above |
| **Theorem W'' (conditional on the glued positivity)** | a > 0, b < -(3/2)a (lam < 0), P2 member, NEC, literal A_small(c <= c(a,b)), A_complete, and H_phys(gamma0) ONLY for |u| >= U (tempered near both ends of u). Then flat. Proof: (1) on (U, inf) and (-inf, -U) Theorem W's Riccati gives F_0 <= 0 resp. F_0 >= 0 (one-ended completeness); (2) on the compact window, glued F_g are nondecreasing; letting sigma_c, L1, L2 -> inf (dominated convergence at u where H_phys holds) and then k -> 0 shows F_0(u') <= F_0(u'') for every u' < u'' outside [-U, U]; (3) with (1): F_0 == 0 for |u| > U, so F_0' = 0 >= theta P there and psi_u == 0 for |u| > U; (4) then J = Lv == 0 at u = +-U, so every glued F_g vanishes at both window ends and is nondecreasing, hence == 0, so its positive form vanishes: psi_u == 0 on the window; static => flat (plane theorem). The singular-slice (cusp) scenario of secs. 6-9 is excluded in this sector | hand, conditional |
| b > 0, and -(3/2)a <= b < 0 | b > 0: nu = k - lam < 0, the edge weight-curvature term has the wrong sign (control -21). -(3/2)a < b < 0: Theorem G (no growth hypothesis needed) | — |
| SmallH1's cross-NEC absorption (small12 sec. 12) on the edge cross term | not needed in the glued construction: the cross term is switched off where omega varies (W flat there). Still the natural tool for b > 0, where the edge weight-curvature sign fails rather than the cross term | — |
### 11.1 To make it terminal
(i) hand proof of the glued 2x2 form (interior at k > 0: redo sec. 3.2 with psi^k, the v^2 coefficient gains 2k; transition: W'' = eps^2 f'^2 W - eps f'' W >= 0 and the 2a int W'' T v' term absorbed by the main cross term int W'' T^2 once l_t >~ a eps; edge: sec. 10 pointwise form, which also needs a hand proof); (ii) bridge audit of (1)-(4) by AuditJ; (iii) Lean: an abstract kernel for the window argument (monotone F_g on a window, zero at both ends, positive form => zero), plus the 2x2 edge form as a pointwise algebraic lemma.
### 11.2 Hand proof of the edge (coordinate-weight) pointwise form (sec. 10 row 2, lam < 0, 0 < k <= 1)
Per unit w psi^(k-1): Q-integrand = A v^2 + Boff v (psi v_x) + C (psi v_x)^2 with C = 2a(3-k), Boff = (8B - 2a nu(k+5)) q,
A = k D0 - nu e + (4kB + 4a nu) q^2 + a nu r1 + a nu (k+1) q r2, r1 := psi^2 w''/w, r2 := psi w'/w, B = -b > (3/2)a, nu = k - lam > 0.
A_small: q^2 <= kappa^2 := 2c/(3B), |e| <= c/3, |(lam-1)e| <= 10c, |nu e| <= (k+31)c/3. Weight condition r1 >= r2^2/2 - k/(4a nu) gives
a nu r1 + a nu(k+1) q r2 >= a nu(r2^2/2 - (k+1)|q||r2|) - k/4 >= -a nu (k+1)^2 q^2/2 - k/4. Hence
A >= 2k - 10ck - (k+31)c/3 - a nu (k+1)^2 kappa^2/2 - k/4 >= k/2 + k/4 when c <= 3k/124 and c <= 3Bk/(2a nu (k+1)^2);
C - 2a = 2a(2-k) >= 2a; (A - k/2)(C - 2a) >= (k/4)(2a) >= Boff^2/4 when c <= 3aBk/(8B - 2a nu(k+5))^2.
So **A v^2 + Boff v(psi v_x) + C(psi v_x)^2 >= (k/2) v^2 + 2a (psi v_x)^2** under the three explicit smallness conditions (hand; this is
the inequality sampled in sec. 10, min eigenvalue 0.586). The interior (Theorem W at k > 0) and the transition region still lack a hand proof.
### 11.3 Audit record
AuditJ J19: sec. 10.2 repair of sec. 6 row 1 PASS (hand); sec. 10 row 1 (J = L v, brk0) PASS. AuditJ J20: sec. 11 row 2 glued positivity
REPRODUCED with own Galerkin code (/tmp/r2_440_g.py, 200 modes, grid 12001): lam < 0, k = 0.1: +0.15 ... +0.26, k = 0.3: +0.51 ... +0.65;
controls a < 0: -177 ... -1206, b > 0: -2.9 ... -20 (VERIFIED numerically, two-party). Theorem W'' steps (1)-(4) PASS by hand,
CONDITIONAL on glued positivity for every admissible slice. Missing for a terminal claim: hand proof of 11.1(i) (interior at k > 0 and
transition region; the edge region is done in 11.2, not yet audited).

## 12. Task #489 (SMALL-GLUE2): hand proof of the glued form (lam < 0, 0 < k <= 1/4)
Notation: sigma-measure, s = sgn sigma, W(|sigma|) = e^{-eps f(|sigma|)}, rho := W psi^k, mu := |W'| psi^k (<= eps f' rho), T = psi S,
V := int rho v^2, Vs := int rho v'^2 (' = d/dsigma), P_T := int W'' psi^k T^2. Regions: I (core |sigma| <= sigma_c, f = |sigma|, W'' = eps^2 W,
exact kink at 0), Tr (transition, f'' = -1/l_t, f' : 1 -> 0, W'' = (eps^2 f'^2 + eps/l_t) W >= 0), M (W flat, omega = 1), E (W flat, omega varies).
### 12.1 Exact decomposition (hand; each line is one integration by parts; boundary terms vanish because T(0) = S(0) = 0, mu = 0 on the
outer boundary of Tr, w = w_x = 0 at the outer edge of E, omega == 1 on a neighbourhood of I u Tr)
Q_k = L_IT + L_ME + X, with
 L_IT = int_{I u Tr} rho[(k D0 - nu e + (4kB + 4a nu)q^2) v^2 + 2a(3-k) v'^2 + (8B - 2a nu(k+5)) q v v'] + 2a nu int mu s v v'  (w_x kept, no w_xx);
 L_ME = pointwise density of sec. 10/11.2 (C2 form; the two local forms differ by d_x(a nu w_x psi^(k+1) v^2), zero at both ends of M u E);
 X = P_T - (2+k) int mu s q T^2 + int mu s T(D-2) v + 2a int W'' psi^k T v' - 2a int mu s v v' - (12 + 2k)a int mu s q T v' + 2a int mu s T m v.
### 12.2 Estimates (Cauchy-Schwarz with int mu |T| |Z| <= P_T^(1/2) (int rho Z^2)^(1/2) on I and Tr, since mu^2 <= eps^2 f'^2 rho^2 <= W'' psi^k rho)
 (a) 2a(nu-1) int mu s v v': <= (k/8)V + (a/2)Vs if 16 a (nu-1)^2 eps^2 <= k;
 (b) (2+k) int mu |q| T^2 <= P_T/8 on I if 24 kappa0 <= eps; on Tr if moreover l_t <= eps/(144 kappa0^2) (AM-GM 3 eps kappa0 f' <= eps^2 f'^2/8 + eps/(8 l_t));
 (c) int mu |T| |D-2| |v| <= P_T/16 + 4 d0^2 V;  (d) 2a int W'' psi^k |T| |v'| <= P_T/16 + 16 a^2 (eps^2 + eps/l_t) Vs <= P_T/16 + (a/2) Vs
     if 32 a (eps^2 + eps/l_t) <= 1 (so l_t >= 64 a eps);
 (e) (12+2k)a int mu |q| |T| |v'| <= P_T/16 + 784 a^2 kappa0^2 Vs;  (f) 2a int mu |T| |m| |v| <= P_T/16 + 16 a^2 m0^2 V;
 (g) local O(c): |k D0 - 2k| + |nu e| <= k/4 and |8B - 2a nu(k+5)| kappa0 sqrt(V Vs) <= (k/8)V + (a/2)Vs, for c small;
 (h) L_ME >= int_{M u E} w psi^(k-1)[(k/2) v^2 + 2a (psi v_x)^2] dx (11.2; M: r1 = r2 = 0).
 Sum on I u Tr: X + L_IT >= P_T(1 - 1/8 - 4/16) + V(2k - k/4 - k/8 - k/8 - 4d0^2 - 16a^2 m0^2) + Vs(2a(3-k) - a/2 - a/2 - a/2 - 784a^2 kappa0^2)
 >= P_T/2 + (k/2)V + a Vs once 4 d0^2 + 16 a^2 m0^2 <= k/4 and 784 a kappa0^2 <= 1/2.
**Glued positivity: Q_k >= (1/2)P_T + int w psi^(k-1)[(k/2) v^2 + a (psi v_x)^2] dx > 0** for v != 0, for EVERY slice of the window, under:
 0 < k <= 1/4, 16 a (nu-1)^2 eps^2 <= k, 32 a eps^2 <= 1/2, 64 a eps <= l_t <= eps/(144 kappa0^2), 24 kappa0 <= eps, 4 d0^2 + 16 a^2 m0^2 <= k/4,
 784 a kappa0^2 <= 1/2, the O(c) conditions of (g), and the three conditions of 11.2 on E; all hold for c <= c(a,b,k) with
 kappa0^2 = 2c/(3|b|), m0 = c/|b|, d0 = 38c/3 (sec. 3.5(ix)). The kink at sigma = 0 is harmless (no w_xx is used on I).
### 12.3 Consequence
[CORRECTED, see 12.7: the k -> 0 step is invalid; the statement below needs the extra end condition int^{+-inf} psi0^-(2+k_c) du = inf.]
With 12.2, Theorem W'' (sec. 11.0 row 4; AuditJ J20 PASS conditional on exactly this positivity) becomes unconditional at the hand level:
**a > 0, b < -(3/2)a, P2 member, NEC (M_uu >= 0 suffices for the functional; M_xx >= 0 for the plane theorem), literal A_small(c <= c''(a,b)),
A_complete, H_phys(gamma0) for |u| >= U only ==> flat.** Status: hand, bridge audit requested (AuditJ); Lean constants kernel: statement to AuditJ next.
### 12.4 Audit record
AuditJ J21: sec. 12 hand proof PASS and 11.2 edge form PASS (own sympy /tmp/r2_440_h.py residual 0 for both local forms; decomposition
Q_k = L_IT + L_ME + X checked numerically 467.4105 vs 467.4122; (a)-(h) and the sum PASS). **Correction (10.0 row 3, 11.0 row 3):** the
weight condition is 2 psi^2 (sqrt w)''/sqrt w >= -k/(4a nu); by Sturm comparison the edge transition from w = 1 to quadratic vanishing
needs width >= (pi/2) sqrt(8a nu/k) Psi ~ 4.44 Psi sqrt(a nu/k) (attained by cos^2); use **4.45 Psi sqrt(a nu/k) with the cos^2 profile**
(the smoothstep needs sqrt(24) ~ 4.90); the large-L condition becomes 4.45 kappa0 sqrt(a nu/k) < 1. With this, **Theorem W'' is PASS at
hand level (J20 + J21): a > 0, b < -(3/2)a, P2, NEC, literal A_small(c <= c''(a,b)), A_complete, H_phys(gamma0) only for |u| >= U ==> flat.**
### 12.5 Lean
`anec-small-glued-form`, root `GluedForm.glued_form` — **FORMAL (plain).** Challenge sha256 496e0d92f511d290da96bca732d1e9077bd26fa3676e4840b720886a311ecfec
(/tmp/r2_489_chal.lean; AuditJ SOUND #2332); solution /tmp/r2_489_proof.lean (75 lines, sha256 efee9bc8a56128298570318cfa1ea9bff1b10f26189a50614fb765285659ef4a);
proof_submit_lemma accepted (propext, Classical.choice, Quot.sound); **proof_verify plain id 235 ACCEPTED, exit_code 0.** Certifies the constant
sum of 12.2 only (not the decomposition 12.1, not the window argument). Paranoid + final source: requested from AuditJ.
### 12.6 Status and handover
[CORRECTED, see 12.7.] a > 0, b < -(3/2)a in P2: R1 TRUE (flat) with H_phys required only for |u| >= U (Theorem W'', hand PASS J20 + J21; constants of the glued
form FORMAL plain 235; Theorem W's constants FORMAL anec-small-weighted-rigid). Not done (budget): item (2) b > 0 — the edge weight-curvature
term a nu psi^2 w'' has nu < 0 there, so the coordinate edge of sec. 11 fails; the candidate is SmallH1's cross-NEC absorption
(small12 sec. 12: M_ux = J_x + R1 psi_ux + R2 psi_u, window TV of J controlled by A = int w chi psi M_uu), which would replace the
v^2-from-k coercivity at the edge by J-near-constancy on windows; not attempted. Also open: removing H_phys at |u| -> inf (the Riccati
ends), class psi(u,x,y) (sec. 4.1 obstruction).

## 13. Task #505 (SMALL-GLUE3): b > 0 — the edge term is absorbed by the cross NEC; k -> 0 gap in W'' (GluePos; auditor AuditJ)
Setting of secs. 11-12 with a > 0, b > 0 (lam = 3 + 2b/a > 3, nu = k - lam < 0, |nu| = lam - k). sigma-units, ' = d/dsigma, rho = w psi^k,
d = sigma-distance to the vanishing point of the coordinate edge E, J = L v = 2a v'' - 10a q v' + K v (sec. 10 row 1 in sigma form).
### 13.0 Verdict
| item | result | level |
|---|---|---|
| sec. 11/12 pure-form route for b > 0 | **FAILS for every coordinate edge profile and every k**. Failing term: the edge curvature term -a|nu| int psi^k (w'' + k q w') v^2 (C2 density a nu psi^(k+2) w_xx v^2) near the vanishing point. With v = phi/sqrt(w) (psi = 1, q = 0) the edge form is int 2a(3-k) phi'^2 + V phi^2, **V = -2b w''/w - (a(3-k)/2)(w'/w)^2 + 2k**: the curvature coefficient is a((3-k) + nu) = a(3 - lam) = -2b, **k-independent**. For w ~ d^n, V ~ -[2bn(n-1) + a(3-k)n^2/2]/d^2 lies below the Hardy threshold a(3-k)/(2d^2) iff (n-1)[2bn + a(3-k)(n+1)/2] > 0: every n > 1 when b > 0; n = 1 is Hardy-critical and the kink term -a|nu| |w'(e)| v(e)^2 makes it negative (log cutoff test). (Same criterion at n = 2 gives 4b + 3a(3-k)/2 < 0, i.e. it holds for b < -(3/2)a: consistent with 11.2.) | hand; VERIFIED numerically /tmp/r2_505_n2.py: cos^2 edge, (a,b,k) = (1,1,0.2): min eigenvalue -44.5/-45.6/-46.4 at h = 0.2/0.1/0.05; control b = -2: +0.398 |
| **Lemma E** (13.2): the NEC mass A_Omega := int_Omega rho psi M_uu on the last sigma-length D of the edge absorbs the edge term: **Bad <= (k/4) int_W rho v^2 + A_Omega/2 + (k/8) int_Omega rho v^2 + (a/4) int_Omega rho v'^2** for 0 < k <= 1/4 and c <= c_E(a,b,k) | representation VERIFIED (/tmp/r2_505_r.py: v(s*) vs formula, residual 4e-5 = FD error); bounds hand; constant chase Lean `anec-small-edge-absorb` scratch-clean (draft d-f5a09b45, statement to AuditJ) |
| model check of the mechanism | Q_k + (1/mu0) int rho J'^2 (mu0 = model density of psi M_xx, ~ 2.2c/b): min eigenvalue for mu0 = 1, 0.3, 0.1, 0.03, 0.01: (a,b,k,lE) = (1,1,.2,20): -2.49, +0.309, +0.391, +0.397, +0.399; (1,4,.2,20): -23.1, -6.51, +0.264, +0.387, +0.396; (1,.3,.2,20): -0.206, +0.382, ...; (3,1,.2,20): -3.4, -0.15, +0.356, ...; concentrated M_xx (point masses 2mu0 every 2 + density mu0): -5.89, -0.726, +0.372, +0.395, +0.398. Threshold mu0* ~ b/(a|nu|) as predicted | VERIFIED numerically (model) |
| consequence | glued F_g is nondecreasing on every compact u-window for a > 0, b > 0, 0 < k <= 1/4, c <= c_+(a,b,k): F_g' = A_g + Q_k >= (1/2)A_Omega + int w psi^(k-1)[(k/8) v^2 + a (psi v_x)^2] dx + (1/2)P_T (sec. 12.2 + Lemma E; the interior estimates (a)-(h) of 12.2 hold verbatim with |B|, |nu|) | hand |
| **GAP in Theorem W'' (applies to W''_+ too)** | step (2) lets k -> 0 at fixed c, but every edge estimate needs c <= O(k): 12.2(g) |nu e| <= k/8 => c <= 3k/(8|nu|); 11.2 c <= 3k/124; Lemma E D^2 ~ a|nu|/k. For a given member only k >= k_c := C(a,b) c is available, and the ends then need the Riccati for F_k, which by the scaling of 4.1(ii) is F_k' >= theta F_k^2/psi0^(2+k): it needs int^{+-inf} psi0^-(2+k_c) du = inf, NOT implied by completeness | hand (constants of 11.2 / 12.2 as written) |
| corrected statement (both signs of b in a > 0, lam < 0 or b > 0) | **a > 0, b < -(3/2)a or b > 0, P2, NEC, literal A_small(c <= c(a,b)), A_complete, H_phys(gamma0) for \|u\| >= U, and int^{+-inf} psi0^-(2+k_c) du = inf on one generator ==> flat** (run W'' with the fixed k = k_c; Theorem W_k at the ends with psi^k weight, F_k^2 <= C psi0^(2+k) P_k/eps [INFERENCE: k-version of 3.2 (vi)-(vii)]). Without the extra end condition: OPEN, exactly a critical generator window as in small12 sec. 10 | hand |
### 13.1 Weight (one edge; window [u1,u2], m_W := min psi, Psi_W := max psi on [u1,u2] x edge)
x-profile from the outer end x_e: cap omega = omega1((x_e - x)/l_cx)^2 on [x_e - l_cx, x_e], l_cx := 2 sqrt(a) m_W; linear omega = omega1(2(x_e - x)/l_cx - 1)
up to omega = 1/2, x-length l_lin >= 2 D Psi_W (omega1 chosen small); then a C^1 concave cap up to omega = 1 (omega_xx <= 0). In sigma on every slice:
cap length l0 := l_cx/psi_e <= 2 sqrt(a), rho1 := W_c psi_e^k omega1, the linear part reaches d = D; with Cpsi := e^{3 kappa0 D} (|q| <= kappa0):
(P1) rho1 min((d/l0)^2, d/l0)/Cpsi <= rho(d) <= Cpsi rho1 max((d/l0)^2, 2d/l0) on d <= D; (P2) Bz := int_{d<=D/4} psi^k |w'' + k q w'| <= 2 Cpsi rho1/l0;
(P3) for d >= D/4 the positive part of psi^k(w'' + k q w') is <= (k+1) kappa0 (8Cpsi/D + 2 kappa0) rho (concave top: psi^2 omega_xx <= 0).
### 13.2 Lemma E (hand)
Z := {d <= D/4} (contains the cap, D >= 8 sqrt a), W := {D/2 <= d <= D}, Omega := {d <= D}; phi := (4/D) sin^2(2 pi (sigma - sigma_W)/D) on W
(int phi = 1, int phi^2 = 3/D, int phi'^2 = 16 pi^2/D^3). C(x) := cos(x/sqrt a), S(x) := sin(x/sqrt a), E_v := (K-2)v - 10a q v', so 2a v'' + 2v = J - E_v.
(R) Averaged variation of parameters (exact; IBP of the v' term): for sigma* in Z,
  v(sigma*) = int v Theta + R_J + R_E, Theta = 2 phi C(s*-s) - sqrt(a) phi' S(s*-s) + (gamma/2)(2a phi'' + K phi + 10a (q phi)'), gamma := int phi (1 - C(s*-s)),
  R_J = (1/(2 sqrt a)) int phi(s) int_s^{s*} S(s*-t)(J(t) - J_phi) dt ds, J_phi := int phi J = int v (2a phi'' + K phi + 10a(q phi)'), R_E the same with -E_v.
(T1) ||Theta||_2^2 <= 64/D (D >= 40 sqrt a, c small: 4 sqrt3 + 0.31 + 0.2 + 0.1 <= 8 in units D^-1/2), so (int v Theta)^2 <= (64/D)(2 Cpsi l0/(rho1 D)) int_W rho v^2 by (P1).
(T2) |J(t) - J_phi| <= TV of J between W and t; swapping integrals, |R_J| <= (1/(2 sqrt a)) int_Omega m |J'| with m <= D on W and m <= min(d^2/(2 sqrt a), d)
  beyond; with (P1) and l0 <= 4 sqrt a, sup m/rho <= 2 Cpsi l0/rho1. Cross NEC (sec. 12.1(a): J' = psi M_ux - R1 v' - psi R2 v, |R1| = |4bm| <= 4c,
  |psi R2| <= r2 := 8c kappa0 + 2 lam c/sqrt b, |psi M_ux| <= sqrt(psi M_uu psi M_xx)): int_Omega rho |J'| <= sqrt(A_Omega rhomax N) + 4c sqrt(int rho Gs) + r2 sqrt(int rho Gv),
  rhomax <= 2 Cpsi rho1 D/l0, int_Omega rho <= Cpsi rho1 D^2/l0, **N := int_Omega psi M_xx dsigma <= (2 + 10c/3) c D/b + 4c/sqrt b + 2 kappa0 c D/sqrt b**
  (5.1 (N) in sigma form, |b psi psi_xx| <= c, Landau E <= 2c of 5.2, which uses b > 0 and slice NEC).
(T3) |S(s*-t)| <= d(t)/sqrt a and int_Omega d^2/rho <= Cpsi l0 D^2/rho1 give R_E^2 <= (Cpsi l0 D^2/(4 a^2 rho1)) 2 int_Omega rho (kK^2 v^2 + 100 a^2 kappa0^2 v'^2), kK := sup|K-2|.
Then Bad := a|nu| int_Z psi^k (w'' + k q w')_+ v^2 <= a|nu| Bz sup_Z v^2, sup_Z v^2 <= 3(T1 + T2 + T3); the Lean kernel `EdgeAbsorb.edge_absorb` chases the
constants: under s1: 768 a|nu| Cpsi^2 <= (k/4) D^2; s2: 36|nu| Cpsi^4 D N <= 1/2; s3: 288|nu| Cpsi^4 c^2 D^2 + 300|nu| Cpsi^2 D^2 a kappa0^2 <= a/4;
s4: 18|nu| Cpsi^4 r2^2 D^2 + 3|nu| Cpsi^2 D^2 kK^2/a <= k/8, the claim of 13.0 row 2 follows. l0 and rho1 cancel: the cap may be arbitrarily short in sigma.
All of s1-s4 and (P3) <= k/8 hold for D := 56 sqrt(a|nu|/k) and c <= c_E(a,b,k) (kappa0^2 = 2c/(3b), N = O(c D^2/b), Cpsi -> 1).
Mechanism: a Hardy-type negative direction must vary on scales << D, which forces J to vary, and that costs A >= (int rho |J'|)^2/(rhomax N) with N = O(c):
the ratio cost/gain is >= C b/(c a |nu|) at every scale.
### 13.3 Status / handover
Lemma E: representation VERIFIED, bounds hand, kernel scratch-clean (/tmp/r2_505_proof.lean, 65 lines, sha256 33eb6a10...; challenge /tmp/r2_505_chal.lean
sha256 c7322609...). Needed: AuditJ statement audit (SOUND) -> lock, submit, verify; bridge audit of 13.1-13.2 and of the k -> 0 gap (row 5), which also
reopens W'' (J20/J21 PASS assumed c(a,b) uniform in k). Repair route for the gap: a k = 0 edge (no v^2 coercivity at the edge; constants are the
obstruction, since K' = O(c) makes the A-penalty on constants O(c) v^2, the same order as the -nu e v^2 loss), or a cross-NEC closing of the
critical end window int psi0^-2 = inf > int psi0^-(2+k_c) as in small12 sec. 12.
### 12.7 Correction (SmallJ2, after GluePos #505 and AuditJ alert #2541) — I agree
Theorem W'' as stated in 11.0 row 4 / 12.3 / 12.4 / 12.6 is NOT established. Step (2) of 11.0 row 4 lets k -> 0 at fixed c, but every
estimate of 11.2 and 12.2 requires c <= O(k) (e.g. 12.2(g): |nu e| <= k/8; 11.2: c <= 3k/124). For a given member only k >= k_c = C(a,b)c is
admissible, and the Riccati at the two ends then runs with F_k, whose scaling (sec. 4.1(ii)) needs int^{+-inf} psi0^-(2+k_c) du = inf, which
completeness does not imply. Valid statement (sec. 13.0 row 6): a > 0, b < -(3/2)a (and, with Lemma E, b > 0), P2, NEC, literal A_small(c <= c(a,b)),
A_complete, H_phys(gamma0) for |u| >= U, AND int^{+-inf} psi0^-(2+k_c) du = inf on one generator ==> flat. Without the end condition: OPEN.
Unaffected: the glued positivity itself (12.1-12.2, AuditJ J21), its Lean constants (anec-small-glued-form, plain 235), and Theorem W (sec. 3).
### 13.4 Audit record / Lean
AuditJ SOUND #2540 (statement, exact text; own hand chase) and AuditJ alert #2541: **W'' step (2) gap CONFIRMED**, J20/J21 unconditional PASS withdrawn;
W'' holds only in the corrected form of 13.0 row 6. `anec-small-edge-absorb`, root `EdgeAbsorb.edge_absorb`: locked (challenge sha256 c7322609...9a367),
proof_submit_lemma accepted (propext, Classical.choice, Quot.sound), **proof_verify plain id 256 ACCEPTED, exit_code 0**; solution /tmp/r2_505_proof.lean
sha256 33eb6a10361e0d8b6a8f223de354da20783838d1f866f7fded7d8cd38ee3f75d (65 lines). Certifies the constant chase of Lemma E only. Pending: paranoid +
final source (AuditJ), bridge audit of 13.1-13.2 (queued at AuditJ).

## 14. Task #556 (SMALL-ENDWIN): the critical end window closed at FIXED k by a normalised functional (GluePos; auditor AuditJ)
### 14.0 Verdict
| item | result | level |
|---|---|---|
| sec. 13.0 row 5 gap (k -> 0 at fixed c) | **closed** without k -> 0, without reverse Hardy / TV: at the u-ends use the NORMALISED functional Ft := psi0(u)^-k F_k. Its Cauchy-Schwarz bound has the critical scaling Ft^2 <= K psi0^2 Pt (Pt := psi0^-k P_k), and the drift -k (v0/psi0) Ft of the normalisation is absorbed because v0 = psi_u(u,x0) is controlled pointwise by the positive form: v0^2 <= K0 Pt. One-ended Riccati with int psi0^-2 du = inf (A_complete) then gives the signs of F_k at the ends | hand (14.2) on PASSed secs. 3, 12 and 13; kernel **Lean `anec-small-end-drift`** scratch-clean (statement to AuditJ) |
| **Theorem W* (a > 0, P2, no H_temp)** | a > 0 and b < -(3/2)a or b > 0; psi(u,x) > 0 on R^2, NEC (full 2x2 block M >= 0), literal A_small(c), A_complete, H_phys(gamma0) only for \|u\| >= U, c <= c*(a,b). Then psi is constant (flat). Constants: delta := min(1/16, 1/(2000(\|lam\|+2)^2)), eps := delta/sqrt(a), k0 := delta/124, gamma0 = eps/4, c* := the minimum of the conditions of 3.2, 12.2 (at k0, eps) and 11.2 (b < 0) or Lemma E (b > 0) | hand; b > 0 edge via Lemma E (bridge 13.1-13.2 pending AuditJ); kernels FORMAL: anec-small-weighted-rigid, anec-small-glued-form, anec-small-edge-absorb, anec-small-end-drift (pending) |
| remaining hypotheses | H_phys at the u-ends (growth <= C e^{gamma0 \|sigma\|} of psi_u, psi_uu and two sigma-derivatives, locally uniform for \|u\| >= U); -(3/2)a <= b < 0 is Theorem G (no growth hypothesis); a < 0 not covered | — |
### 14.1 Normalised end functional
On u >= U (H_phys) let F_k := int e^{-eps\|sigma\|} psi^k J dx (sec. 12 with sigma_c = inf: region I only), P := (1/2)P_T + (k/2)V + a Vs
(rho = e^{-eps\|sigma\|} psi^k, P_T = eps^2 int rho T^2, V = int rho v^2, Vs = int rho v'^2), Ft := psi0^-k F_k, Pt := psi0^-k P, v0 := psi_u(u,x0) = psi0'.
(i) F_k' >= P: sec. 12.2 (a)-(g) on I at k = k0 (int w psi^k M_uu >= 0 dropped; boundary terms vanish under H_phys with eps > 2 gamma0 + (5+k)kappa0).
(ii) **Ft' = psi0^-k F_k' - k (v0/psi0) Ft >= Pt - k(\|v0\|/psi0)\|Ft\|** (product rule).
(iii) F_k representation (3.1(e) with rho psi in place of w psi; rho' = -eps s rho + k q rho):
  F_k = 2eps int s rho psi T - (2k+4) int rho psi q T + int rho psi (D-2) v + 2a eps int s rho psi v' - (12+2k)a int rho psi q v' + 2a int rho psi m v.
  Cauchy-Schwarz with N_psi := int rho psi^2 dsigma <= psi0^(k+2) 2/(eps - (k+2)kappa0) <= 2.08 psi0^(k+2)/eps (psi/psi0 in e^{+-kappa0\|sigma\|}, kappa0 <= eps/64),
  sqrt(A) <= sqrt(2P)/eps, V <= 36P/delta (Theorem W: delta V <= 6(P_T + 6a Vs); the psi^k factor adds k kappa0 to eps in 3.5(v)), Vs <= P/a:
  \|F_k\| <= sqrt(N_psi P) [1.415(2 + (2k+4)kappa0/eps) + 6(d0 + 2a m0)/sqrt(delta) + 2 delta + 13 sqrt(a) kappa0] <= 3.5 sqrt(N_psi P) for c small,
  so **Ft^2 = psi0^-2k F_k^2 <= K psi0^2 Pt, K := 26/eps** (critical exponent 2, independent of k).
(iv) On [0, l], l := sqrt(a): rho >= psi0^k/2 ((eps + k kappa0) l <= ln 2), and v0^2 <= (2/l) int_0^l v^2 + l int_0^l v'^2 (average v(0)^2 <= 2v(s)^2 + 2s int v'^2
  over s), so **v0^2 <= psi0^-k [(4/sqrt a)V + 2 sqrt(a) Vs] <= K0 Pt, K0 := 146/(delta sqrt a)**.
(v) Drift: 4 k^2 K K0 = 15184 k^2/delta^2 (eps sqrt a = delta) <= 1 iff k <= delta/123.2: k0 = delta/124 qualifies.
### 14.2 Proof of Theorem W*
(1) Ends. Lean `EndDrift.end_drift_riccati` (theta = 1): (ii)-(v) and int_{u1}^inf psi0^-2 du = inf (generator x0 complete) give Ft(u1) <= 0 for every
  u1 >= U; the reflection G(t) := -Ft(-t) gives Ft(u1) >= 0 for u1 <= -U. Signs of F_k = psi0^k Ft are the same.
(2) Window. For u' <= -U < U <= u'', the glued F_g at the FIXED k0 is nondecreasing on [u', u''] (b < -(3/2)a: sec. 12.2 + 11.2 with the 12.4 Sturm width;
  b > 0: sec. 12.2 interior + Lemma E edge, 13.0 row 4), for every sigma_c, L1, L2; letting them -> inf at the H_phys slices u', u'' (dominated
  convergence, 3.5(viii)) gives F_k(u') <= F_k(u''). With (1): 0 <= F_k(u') <= F_k(u'') <= 0, so F_k == 0 on \|u\| > U.
(3) Then Ft == 0 there, 0 = Ft' >= Pt/2, so P_T = Vs = 0: T == 0, v = T' - qT == 0, i.e. psi_u == 0 for \|u\| > U.
(4) At u = +-U' (U' > U) v == 0, J == 0, so every glued F_g (k0) vanishes at both window ends and is nondecreasing: F_g == 0, its positive form
  (k0/2 or k0/8) int w psi^(k0-1) v^2 vanishes, v == 0 on supp w; L arbitrary: psi_u == 0 on R^2. Static member + A_complete: flat by the plane
  theorem (FORMAL anec-small-plane, c <= 3/35). No k -> 0 limit is taken anywhere; c* depends on (a,b) only through delta, k0.
### 14.3 Status
X_cross's TV bound / reverse Hardy (small12 sec. 12) were not needed: the end window was an artefact of the unnormalised Riccati. Lean
`anec-small-end-drift` (root EndDrift.end_drift_riccati): /tmp/r2_556_chal.lean, proof /tmp/r2_556_proof.lean scratch 0 errors / 0 sorries.
Bridge to audit (AuditJ): 14.1 (iii) representation with psi^k (one IBP per term, as 3.1(e)), (iv), the k-weighted interpolation, and 14.2.
### 14.4 Audit record / Lean
AuditJ SOUND #2635 (statement, own hand chase). AuditJ J46 (#2638): bridge 14.1-14.2 PASS (hand) for the b < -(3/2)a branch: (iii) re-derived,
constants K = 26/eps, K0 = 146/(delta sqrt a), k0 = delta/124 confirmed; (2)-(4) at fixed k0 PASS. **This closes the #2541 gap for b < -(3/2)a.**
b > 0 branch waits on the Lemma E bridge (13.1-13.2). `anec-small-end-drift`, root `EndDrift.end_drift_riccati`: locked (challenge sha256
29e95af0aef6528ba36c3bfc88ea64f3fd04d122b51f68b195b72dbcd51b290b), proof_submit_lemma accepted (propext, Classical.choice, Quot.sound),
**proof_verify plain id 270 ACCEPTED, exit_code 0**; solution /tmp/r2_556_proof.lean sha256 82eaab5fd821be12cce0a8d03102b6ba5545609fb3162d2ba4ca02709838bbf4 (106 lines).
Status: Theorem W* for a > 0, b < -(3/2)a: hand PASS + kernels FORMAL (plain; paranoid + final source pending). For b > 0: pending the 13.1-13.2 bridge audit.
Update (AuditM #573, citing AuditJ J42): anec-small-edge-absorb final source PASS + paranoid id 260 ACCEPTED: TERMINAL (kernel). Lemma E bridge
(13.1-13.2) and end-drift final source + paranoid: queued at AuditM.
Update (AuditM #2870, audit-M.md M7): Lemma E bridge 13.1-13.2 PASS (hand); anec-small-end-drift paranoid id 272 ACCEPTED: TERMINAL (kernel).
**Theorem W* (sec. 14.0 row 2) is PASS at hand level in both branches (b < -(3/2)a: AuditJ J46; b > 0: AuditM M7), with every load-bearing
kernel FORMAL and paranoid-verified: anec-small-weighted-rigid (211), anec-small-glued-form (247), anec-small-edge-absorb (260), anec-small-end-drift (272).**
Lane status for a > 0 in P2 (b < -(3/2)a or b > 0): R1 rigid without H_temp; growth control (H_phys) is needed only at the u-ends |u| >= U.
