# gbx.md — #913 GB-EXT: Theorem NN's sup K <= -kappa0 from literal A_small + NEC + completeness + (D) + (m)? (GBX)

Conventions as frame.md / gnull-audit.md: g = psi^-2 eta on R^4, a = alpha, b = beta, e = -(a/3)R, N = eta(dpsi,dpsi), n = N/psi, H = eta^-1 Hess psi,
P = g^-1 Ric = 2 psi H + (R/6 - N) Id, P' = P - (R/3) Id, K = -6(1+e) + b((14/3)R + 80N), U = psi(1+e)^(-1/2), Lam_1 = sup |lam - R/6| over REAL eigenvalues of P,
c1 := c(1 + |b|/(6|a|)) (>= |b| Lam_1 under literal A_small(c)). Scripts: /tmp/r2_913_a.py, _b.py, _c.py (math_python, sympy, exact unless stated).

## 0. Verdict (one decision)
**DECISION: option (2), sharpened.** sup K <= -kappa0 is NOT derivable from literal A_small + NEC + A_complete + (D) + (m) by any available argument, and the
external Theorem-U / pump-tube / DB route does not remove it. What IS proved here: (i) an exact reduction of sup K <= -kappa0 to ONE one-sided asymptotic number
L_b := limsup_{|x|->inf} b N(x) (Theorem GB_asym); (ii) the bad set is excluded exactly in the O(3,1)-invariant class by completeness alone, or by (m) alone
(Prop. LI); (iii) a K-free closure of the cell alpha = 0, beta < 0 (Theorem Z_-: literal A_small + NEC + A_complete => flat, no K, no growth, no (D)/(m)).
The obstruction for alpha*beta != 0 is the dangerous pump along the null lines of a far, near-Moebius region; it has no pointwise bound (exact jet, sec. 4).
No NEC-checked complete family with sup K >= 0 was constructed: NOT a candidate violator, a method gap.

| item | statement | level |
|---|---|---|
| **K in NN** (sec. 1) | K enters near-null sec. 2 (base, coercivity), sec. 4(ii) (energy bound -> W^{1,2} compactness) and sec. 5 (mu_j = -K >= 0 for the duality lower bound). NOT only in the incidence step. The weaker form that suffices: **(K_int)** limsup_R int_{B_R} (K + kappa0)_+ (psi^2 \|D psi\|^2 + R^-2 psi^4) / [int_{B_R} psi^2 \|D psi\|^2 + R^-2 int_{B_R} psi^4] = 0 | hand (INFERENCE-level bridge on near-null's hand proof) |
| **Theorem GB_asym** (sec. 2) | psi > 0 smooth on R^4 (no NEC, no decay, no bounded geometry, no properness): for every x, **b N(x) <= max(\|b\| Lam_1, L_b)** and b N(x) <= max(\|b\|Lam_1, \|b\|Lam_1 + psi(x) limsup b n). Hence under literal A_small(c): **sup K <= -6 + 2c + (14/3)(\|b\|/\|a\|)c + 80 max(c1, L_b)** | hand on FORMAL `anec-small-gradflow` (A)-(C) (same flow as small18 7.1/10.1) |
| **Prop. LI** (sec. 3) | psi = F(eta(x,x)) > 0, literal A_small(c), c < 1/160, c <= min( 1/(40(1 + \|b\|/(6\|a\|))), 1/(2 + 14\|b\|/(3\|a\|))). Then A_complete, OR (m) alone, implies 80 b N < 5 - 2c - (14/3)(\|b\|/\|a\|)c everywhere, i.e. **sup K <= -1** | VERIFIED eigenstructure (_b.py) + hand ODE |
| **Theorem Z_-** (sec. 5) | **alpha = 0, beta < 0**, psi in C^2, literal A_small(c) with **c < 3/14**, NEC (every null k), A_complete => psi constant (flat; MC TRUE, rigid). No K, no GB, no growth, no (D), (m) | VERIFIED (_a.py: Theorem N at alpha = 0 from own Ricci + (3)H; Lemma P' SOS types I-III; type IV excluded) + hand + FORMAL 1-D kernel `anec-small-u-line` (u_line_rigid, TERMINAL 345/346) |
| external Riccati (1), DB, charge formula (pump-tube.txt) | exact: VERIFIED (_a.py: (1) residual 0; DB coefficient; _c.py: F/(4Z^2) charge formula at a generic point, 30 digits, diff 0). K-free necessary conditions; they do not give flatness (sec. 4) | VERIFIED + hand |
| beta < 0, alpha != 0: Lemma P + DB | **U(x) U_k(x) <= (2c'/c_-^2) int_tail \|Ric(K,K)\| d lambda** (exact chart/affine identity P_kk dr = Ric(K,K) d lambda), = boundary term + scalaron X-ray int psi^2 \|e''\|. NOT O(c) x halving length; closes at alpha = 0 only (Theorem Z_-) | hand on Corollary P (AuditJ J11) + Theorem U (K28) |
| beta > 0: pump = (b/psi) sum_A P_kA^2 (k-screen Ricci shear) | **no pointwise control**: exact 4-jet with real spectrum {0}, R = 0, NEC at the point for every null k, pump b w^2 (m.k)^2 for any w (alpha != 0) | VERIFIED (_b.py) |

## 1. Where K enters Theorem NN, and the integrated form
FT: int omega (-K) psi^2 psi_k^2 <= (gauge, stress, box, gradient terms). (a) near-null sec. 2 and sec. 4(ii) replace -K by kappa0 to get the coercive left side
kappa0 int psi^2 V M V (M = chi W, resp. diag(3,1,1,1) chi); this yields E(T) <= C T^2 M(2T) + eps E(2T) and the H^1 bound on w_j. (b) sec. 5 lower-bounds
int phi mu_j (d_k w_j)^2 by int phi mu_j (2 g w_j d_k w_j - g^2 w_j^2): needs mu_j >= 0 pointwise; the limits mu_j w_j^2 -> 6 w^2, mu_j w_j d w_j -> 6 w dw hold for
any sign (mu - 6 linear in R, N; gnull-audit sec. 5). (c) moving-endreview sec. 1 and pump-tube's incidence input are built on (a)-(b). Repair: write
-K >= kappa0 - (K + kappa0)_+ and mu = mu_+ - mu_-. Every extra term is int (K + kappa0)_+ x {psi^2 \|D psi\|^2, psi^4/R^2} on B_{CR}, which (K_int) makes
o(E(CR) + R^2 M(CR)); in the dyadic sums of sec. 2/6 it enters exactly like H(R) = o(E_2(R)) in near-null sec. 6. So NN holds with (K_int) in place of sup K <= -kappa0
(hand; same level as near-null itself). (K_int) is not implied by the hypotheses either: by sec. 2 its failure needs a bad set reaching infinity, and nothing
in (D), (m) prevents a thin one.

## 2. Theorem GB_asym (proof)
Fix Lam > Lam_1, x with \|N(x)\| > Lam (so G = grad psi != 0). Good cone (small18 7.1 step (2), FORMAL kernel (A)-(B)): at every point of U = {G != 0} some X has
dpsi(X) > 0, \|dn(X)\| < (Lam/psi^2) dpsi(X); partition of unity gives smooth Y on U with dpsi(Y) = 1, \|dn(Y)\| < Lam/psi^2. Maximal integral curve gamma from x:
psi(gamma(t)) = psi(x) + t, and (kernel (C)) \|n(gamma) - n(x)\| <= Lam(1/psi(x) - 1/psi(gamma)). As long as the bracket keeps n away from 0, sign n is preserved and
**\|N(gamma)\| = psi(gamma)\|n(gamma)\| >= Lam + (psi(gamma)/psi(x))(\|N(x)\| - Lam) >= \|N(x)\|** (psi(gamma) >= psi(x)). So \|G(gamma)\|_E^2 >= \|N(x)\| > 0: gamma
never approaches {G = 0}. If T < inf the escape lemma makes gamma leave every compact {\|y\| <= rho, \|G\| >= \|N(x)\|^(1/2)} of U, hence every ball; if T = inf,
psi(gamma) -> inf forces the same. So gamma is unbounded with b N(gamma) >= b N(x): L_b >= b N(x). Lam -> Lam_1 gives the first bound; the second is
GB_inf (small18 8.0) one-sided. Plug into K with \|e\| <= c/3, \|bR\| <= (\|b\|/\|a\|)c.
Reading: a K-bad point is connected to chart infinity by a psi-increasing curve on which b N does not decrease. GB_prop (i)-(iii), GB_bg, decay are the
cases where L_b <= c1 is automatic. **GB-EXT is exactly the question L_b <= (6 - kappa0 - 2c - (14/3)(\|b\|/\|a\|)c)/80**; (D), (m) are integral and do not see a
single unbounded curve; completeness would have to (as in sec. 3).

## 3. Prop. LI (Lorentz-invariant class; exact)
psi = F(s), s = eta(x,x). VERIFIED (_b.py): N = 4sF'^2, R = 6F(8F' + 4sF'') - 48sF'^2, P x = lam_x x, P v = lam_perp v (eta(v,x) = 0), lam_perp = 4F'(F - sF') + R/6,
lam_x = lam_perp + 8sFF''. Spectrum real everywhere (at s = 0 the x-part is nilpotent), so literal A_small gives (L1) \|4F'(F - sF')\| <= c1/\|b\|, (L2) \|8sFF''\| <= 2c/\|b\|.
Bad point (K >= -1): b N >= theta := (5 - 2c - (14/3)(\|b\|/\|a\|)c)/80 >= 1/20. Take b > 0 (b < 0: s -> -s, same constraints). Then s0 > 0, p0 = F'(s0), b s0 p0^2 >= theta/4,
and (L1) gives F(s0) >= (1 - d0) s0 p0, d0 = c1/theta <= 1/2 (so p0 > 0). Let s1 be the first s > s0 with F' = p0/2. On [s0, s1]: F >= (1 - d0)(p0/2)s, so by (L2)
\|F''\| <= c/(4bsF) <= c/(2b(1 - d0)p0 s^2), and p0/2 <= c/(2b(1 - d0)p0 s0), i.e. theta/4 <= b s0 p0^2 <= c/(1 - d0) <= 2c < theta/4: contradiction. So F' >= p0/2 and
F >= (p0/4)s for all s >= s0. (i) Completeness: a chart null line x0 + lambda k with eta(x0,k) > 0 has s = s(x0) + 2 lambda eta(x0,k) -> inf and g-affine length
int psi^-2 d lambda = int F^-2 ds/(2 eta(x0,k)) < inf: incomplete. (ii) (m): psi >= (p0/4)\|X\|_E^2/3 on the cone {t^2 <= \|x\|^2/2} minus a ball, a fixed fraction
of B_R: M(R) >~ R^8, growth exponent >= 8 > 4. Lesson: in this class n = 4F'^2 s/F is Moebius-rigid (it moves only through real curvature, (L2)), so a bad region
is an inverted-Minkowski end, null-incomplete and super-quadratic. In general n can move transversally through hidden curvature (dn = eta((P - R/6)G,.)/psi^2
with the full P), which is why the class argument does not globalise (small18 sec. 11, OPEN).

## 4. External input (pump-tube.txt, DB, spectral-window.txt; unaudited): what it does and does not give
- VERIFIED: (1) y' >= y(1 - y) - wp from Theorem U (_a.py, equality-case residual 0; wp as defined there); DB: Theorem U gives U'' >= -[bF]_+/(2(1+e)^2 U), so on the
  tail until U' = v/2 (finite by completeness: otherwise psi >= c_-^(1/2) v r/2) **int_tail [bF]_+ dr >= c_-^2 U(x) v** (needs only 1 + e >= c_-); charge
  formula F/(4Z^2) = \|D Zdot\|^2 - [Lap Z + q - \|DZ\|^2/Z + 2z Zdot/Z](Zddot + Zdot) (_c.py, generic polynomial psi, apex 0, sigma = +1, diff 0 at 30 digits).
- Apex/continuity question: no neighbourhood is needed. Every line through a point with U_k > 0 carries its OWN charge int_I wp dr/r >= 1/2 with apex at
  x - (U/U_k)k (y = 1 there); nearby lines are not used. A neighbourhood size matters only for a MEASURE lower bound of the family (pump-tube (3), \|G_j\| >~ R_j);
  the local version has none (its modulus is that of D U, i.e. D^2 psi, hidden and unbounded under literal A_small). Irrelevant anyway: see next item.
- These are necessary conditions (a nonflat complete member needs dangerous pump). They close nothing without an UPPER bound on the dangerous pump X-ray, and
  literal A_small + NEC give none: **beta > 0**: psi = 1, D psi = 0, Hess psi = P/2 with P_ab = w(m_a e_b + e_a m_b) (m null, e unit, eta(m,e) = 0): P nilpotent,
  R = 0 (literal A_small(0)); with e = 0, De = 0, D^2 e = P (free 4-jet since alpha != 0) Theorem N gives **psi E_kk = b w^2 (m.k)^2 >= 0 for every null k** and
  F = w^2 (m.k)^2, any w (_b.py). Local realisation beyond the jet not claimed. **beta < 0**: Corollary P gives [bF]_+ <= 4c' psi \|psi_kk\| = 2c'\|P_kk\|, and
  P_kk dr = psi^2 Ric(k,k) dr = Ric(K,K) d lambda (K = psi^2 k affine). DB then gives U(x)U_k(x) <= (2c'/c_-^2) int_tail \|Ric(K,K)\| d lambda; splitting \|P_kk\| =
  P_kk + 2(P_kk)_- and using (R) on {psi'' < 0}: = 4c'[psi psi']_tail - 4c' int psi'^2 + O(c') int_tail psi(\|psi'e'\| + psi\|e''\|). The last term (high-frequency
  scalaron, amplitude <= c/3, \|e''\| free) is the old residue; at line level it bends U at rate ~ c' eps omega^2 (eps < 1.7c'), consistent with small20's line
  data. So for beta < 0, alpha != 0, DB + Lemma P do NOT bound U v by O(c) x halving length and do NOT give U' -> 0. spectral-window's beta < 0 sign argument
  addresses the same residual inside one window; it does not touch K.
- Hence: Theorem U / DB / pump-tube remove the K hypothesis from NOTHING that concludes flatness; NN's flatness (m < 4) uses K in its own core (sec. 1).

## 5. Theorem Z_- (alpha = 0, beta < 0): proof
(a) alpha = 0: e == 0 and psi^2 E_kk = eta(k,P'k) + b eta(P'k,P'k), eta(k,P'k) = 2 psi psi_kk (VERIFIED _a.py from own Christoffels/Ricci and (3)H, generic polynomial,
exact). (b) No type IV point: P' lowered [[rho,f],[f,-rho]] + diag(2rho - q3, 2rho - q2) (q_i = real eigenvalues of P, \|b q_i\| <= c): Q(k_+-) = -+2f(2b rho - 1) forces
rho = 1/(2b); then Q(1,0,s2,s3) = [9 + 4b^2 f^2 + sum (4b^2q^2 - 12bq)s^2]/(4b) <= (9 - 12c)/(4b) < 0 for c < 3/4 (VERIFIED). So the spectrum is real: \|b lam\| <= c,
\|bR\| <= 4c. (c) Lemma P' (all real-spectrum Segre types, Lorentz-covariant): with lam0 the timelike / null-plane / triple eigenvalue of P',
eta(P'k,P'k) = eta((P' - lam0)k, (P' - lam0)k) + 2 lam0 eta(P'k,k), and the first term is a sum of squares on null k: type I sum n_i^2(l_i - l0)^2, II
(p2-l0)^2 n2^2 + (p3-l0)^2 n3^2, III w^2(m.k)^2 + (p3-l0)^2 n3^2 (VERIFIED). \|lam0\| <= (c + 4c/3)/\|b\|, so c' := \|b\|\|lam0\| <= 7c/3. (d) NEC:
0 <= 2psi psi_kk + b eta(P'k,P'k) <= 2psi psi_kk + 4c' psi \|psi_kk\|; if psi_kk < 0 this is (2 - 4c')psi_kk >= 0, impossible for c' < 1/2. So **psi_kk >= 0 for every
null k at every point (c < 3/14)**. (e) Each chart null line is a g-null geodesic with affine parameter int psi^-2; A_complete gives non-integrability on both
half-lines; u_line_rigid (u = psi, w = 0, kappa = 1) gives psi_k == 0 on every null line; four independent null directions: D psi = 0. Flat, T = 0, ANEC = 0.
Scope: the literal A_small rung of the alpha = 0, beta < 0 cell (the WEC/A_gh and physical-reading rows of verdict2 sec. 10.5 are different statements).
Only c' = \|b\|\|lam0\| < 1/2 pointwise is used. For alpha != 0 the same absorption fails only through -2psi'e' - psi e'' (sec. 4).

## 6. Checks run / for the auditor
_a.py: P = 2psi H + (R/6 - N)Id and R = 6psi box psi - 12N (exact, rational point); Theorem N at alpha = 0 from (3)H; Lemma P' identity + SOS for types I-III; type IV
Q formulas; Riccati (1) and DB coefficient. _b.py: Lorentz-invariant eigenstructure; type III jet. _c.py: pump-tube charge formula. Hand (to audit): sec. 1 (K_int
bridge), sec. 2 (flow; reuses small18's audited steps), sec. 3 ODE constants, sec. 4 bookkeeping, sec. 5 (d)-(e). Lean: none new; load-bearing 1-D step is the
TERMINAL u_line_rigid. Suggested decisive Lean step if wanted: the pointwise absorption + type IV inequality (finite real algebra).

## 6. Task #932 GB-K-CHECK: external automatic-K.txt (NearNull) + tilt variant — verdict per step
Source: automatic-K.txt (other swarm, unaudited) and Main's relay of the tilt (#932 thread). Notation sec. 0; S = P - R/6, Lam_2 = sup |Re lam| over ALL eigenvalues
of S, dn = eta(SG, .)/psi^2 (small18 7.1 (1), VERIFIED there). Scripts /tmp/r2_932_a.py, _b.py (math_python).
**VERDICT: PASS (both versions), with two scope repairs.** The geometric step is pure geometry (no NEC, no completeness, no field equation); completeness is NOT
what gives the contradiction (boundedness of psi on compacts, resp. psi = o(r), does).
| step | check | verdict |
|---|---|---|
| 1. timelike good cone, types I-III | causal real eigenvector X0 of S (timelike in I, null in II/III); eta(G,X0) != 0 for timelike G; eta(SG,X0) = lam eta(G,X0) by eta-self-adjointness; null X0 perturbed into the timelike cone keeps the strict inequality. 1600 random boosted canonical forms: X future timelike, eta(G,X) > 0, ratio = eigenvalue (rel. err 1.6e-5 = perturbation size x nu) | PASS (VERIFIED _a.py + hand) |
| 1. type IV | block [[u,f],[-f,u]] (eta-self-adjoint, VERIFIED); ratios against X+-: u + f(g1 + g0)/(g0 - g1), u + f(g1 - g0)/(g0 + g1) (exact match), offsets multiply to **-f^2**: strictly opposite sides; eta(G,X+-) same sign for \|g0\| > \|g1\| (G timelike => its in-plane part is); out-of-plane part of SG is eta-orthogonal to the plane. Positive combination of two distinct future null vectors is timelike | PASS (VERIFIED exact) |
| 1. convexity / selection | {X timelike, dpsi(X) > 0} is ONE open time sheet (G timelike), intersected with two strict linear inequalities: convex, open in (x, X); partition of unity gives smooth Y, dpsi(Y) = 1 | PASS (hand) |
| 2. speed | 1 = dpsi(Y) >= (\|G0\| - \|G_sp\|)\|Y0\|, -N = (\|G0\| - \|G_sp\|)(\|G0\| + \|G_sp\|) => **\|Y\|_E <= 2\|D psi\|_E/(-N)**; numerics: max ratio 0.990 over the constructed X and over 20000 random causal Y | PASS (VERIFIED numerically + hand, exact algebra) |
| 3. GB on the flow | drift (FORMAL `anec-small-gradflow` (C)): -N(t) >= Lam + c0 u, c0 = (-N(x0) - Lam)/psi(x0), u = psi(x0) + t (re-derived) | PASS |
| 3. Osgood/Gronwall | \|x'\| <= \|D(psi^2)\|/(c0 u^2) <= B(r)/(c0 u^2) (psi\|D psi\| = \|D(psi^2)\|/2); int dr/B <= 1/(c0 psi(x0)); the orbit stays in the compact {r <= R*, -N >= Lam + c0 psi(x0)} of the open domain: no finite exit; infinite time impossible (psi bounded on the ball). Use Phi(r) = int_0^r ds/B (r = \|x\|_E is only Lipschitz at 0) | PASS (hand; repair: write it with Phi, B on [0, inf)) |
| 4. constants | Re lam_S = R/3 - (mu2 + mu3)/2 for a pair, real ones lam - R/6: **\|b\| Lam_2 <= c(1 + \|b\|/(3\|a\|))** (needs a != 0); b < 0: **K <= -6 + 82c + (94/3)(\|b\|/\|a\|)c**, threshold c < 18/(246 + 94\|b\|/\|a\|) (VERIFIED: = 9/(123 + 47q)); positive N harmless for b < 0 | PASS |
| **tilt** (phi = psi - delta t, H = eta^-1 d phi, m = -eta(H,H) - Lam) | exact: d(eta(H,H))(X) = 2 Hess psi(H,X) = [eta(SH,X) + N eta(H,X)]/psi (from P = 2psi H + (R/6 - N)Id, VERIFIED r2_913_a); **N_H - N = 2 delta psi_t - delta^2** (exact). On a good X for H (step 1 applied to timelike H): dm(X) >= (m + 2 delta psi_t - delta^2) dphi(X)/psi. With a = psi_t - delta > b = \|grad psi\| (future sheet), dphi(X) >= (a - b)X0 and m <= a^2 - b^2 <= 2a(a - b) (gap (a - b)^2, exact) => (2psi_t - delta) dphi(X) >= m X0, i.e. **dm >= m dpsi/psi: m/psi nondecreasing**, and **dpsi(X) >= delta X0**. 18723 random jets (types I and IV, boosted, delta in [0, 1/2]): min normalised [dm - m dpsi/psi] = +1.9e-4 >= 0 | PASS (VERIFIED exact identities + numerics + hand) |
| tilt contradiction | normalise X0 = 1 (future timelike, \|X_sp\| < 1): chart speed <= sqrt2, orbit stays in {m >= m0 > 0}, H keeps its sheet: global in t; psi(x(t)) >= psi0 + delta t while \|x(t)\|_E <= r0 + sqrt2 t and >= \|t0 + t\| -> inf, so psi/r >= delta/sqrt2 - o(1) along the orbit: **contradicts psi = o(r)**. Starting data: at x0 with -N > Lam2, pick Lam in (Lam2, -N(x0)) and small delta with the sign of the time orientation of dpsi (or reflect t -> -t) so that m(x0) > 0 and psi_t - delta > \|grad psi\|. No completeness, no derivative bound, no NEC | PASS (hand) |
**Statements (b < 0, a != 0; pure geometry, then literal A_small):** (KA) if \|D(psi^2)\|_E <= B(\|x\|_E) on {-N > Lam_2} with B positive, continuous, nondecreasing,
int^inf dr/B = inf, then -N <= Lam_2 on R^4. (KT) if psi(x) = o(\|x\|_E), then -N <= Lam_2 on R^4. Either gives sup K <= -kappa0, kappa0 = 6 - c(82 + (94/3)\|b\|/\|a\|) > 0
for c < 18/(246 + 94\|b\|/\|a\|), every b < 0. (KA) and (KT) are independent (O(r) drift gives psi = O(r), not o(r)); pointwise \|psi D psi\| = o(\|x\|) gives both and (D).
**Consequence (with Theorem NN, gnull-audit sec. 1):** a < 0 or a > 0, b < 0, literal A_small(c), c < min(18/(246 + 94\|b\|/\|a\|), NN's e-condition), NEC, (D), (m) < 4
and psi = o(r) (or the Osgood drift on the timelike bad set) => flat. Completeness not used. NOT covered: b > 0 (dangerous N > 0: G spacelike; no speed bound,
step 2 fails and the tilt has no sheet), integrated (D) without a pointwise majorant (KT/KA need pointwise information; spikes with psi/r not -> 0 are allowed by
(D) + (m)), a = 0 (closed separately by Theorem Z_-, sec. 5). This supersedes sec. 0's "option (2)" for b < 0 in the pointwise-drift / psi = o(r) regime: there sup K
<= -kappa0 IS automatic; sec. 2's L_b is then <= \|b\| Lam_2. Sec. 0-5 stand for b > 0 and for integrated hypotheses.
Noted, not judged (Main's relay): NearNull's VectorRemainder (flux/quadratic <= 30 sup\|Z_w\|/kappa0; a pulse with divergent signed flux at relative cost O(h^(1/20))
that fails NEC through a sign-changing scalaron term, P''' if a != 0, else P''): concerns NN's m = 4 residue, not the K step.

### 6.1 causal-trace.txt (NearNull, unaudited): K automatic for b < 0 under integrated (D) alone — verdict per step (script /tmp/r2_932_c.py)
**VERDICT: PASS (hand + exact checks).** Supersedes the "(KT)/(KA) need pointwise information" line above. Statement checked (KD): psi > 0 smooth on R^4,
literal A_small(c) with **a != 0, b != 0** (so Lam_2 <= c/\|b\| + c/(3\|a\|) and \|R\| <= c/\|a\|), (D) E_3(R) = o(R E_2(R)). Then **-N <= Lam_2 on R^4**. No NEC, no completeness,
no (m), no pointwise drift. For **b < 0** this is exactly the dangerous set: sup K <= -6 + c(82 + (94/3)\|b\|/\|a\|) =: -kappa0 < 0 for c < 18/(246 + 94\|b\|/\|a\|).
| step | check | verdict |
|---|---|---|
| rescaling, (D) => E_2 = o(R^6), E_3 = o(R^7), avg_{B_R} Y = o(R^2), M = o(R^4) | Hoelder E_2 <= C E_3^(2/3) R^(4/3); dyadic means + L^1/L^2 Poincare. Y_R(x) = psi(Rx)^2/R^2: \|DY_R\|_{L^3(B_C)} = (E_3(CR)/R^7)^(1/3) -> 0, \|Y_R\|_{L^1(B_C)} -> 0 | PASS (hand; = gnull-audit sec. 6 note) |
| divergence identity | (box u)^2 - tr H^2 = div((box u) grad u - grad N/2): exact; pointwise = (R^2/9 - tr T^2 + 2NR + 12N^2)/(4u^2), T = P - R/6 = 2uH - N Id; **tested against chi u^2: int chi[10N^2 + RN + (R^2/9 - tr T^2)/4] = -int (4N + R/6) u eta(grad u, D chi) - (1/2) int u^2 N box chi: exact, residual 0** (polynomial u, chi = prod(1 - x_i^2)^4 on the box, exact integration); the pairing is eta (Euclidean pairing fails: nonzero residual) | PASS (VERIFIED exact) |
| box Y bounded in L^2_loc | box(u^2) = 6N + R/3 (exact); scale-invariant (N, R, T at Rx); tr T^2 = sum lam_i^2 <= sum (Re lam_i)^2 <= 4 Lam_2^2; RN >= -N^2 - R^2/4; chi = zeta^4, Young on both cutoff terms: int_{B_1} N_R^2 <= C(Lam_2^2 + sup R^2) + C int_{B_2}(\|DY_R\|^2 + Y_R^2) = O(1). Needs a != 0 (R bounded) | PASS (hand) |
| Kirchhoff + averaging | v(t,X) = (4pi)^-1 int [v + h(omega.grad v + v_t)](t - h, X + h omega) d omega + (4pi)^-1 int_0^h r int (box v)(t - r, X + r omega) d omega dr (form re-checked on v = t and v = \|x\|^2 + 3t^2); map (t, h, omega) -> (t - h, X(t) + h omega): **Jacobian h^2 (1 + X'.omega) exact**; injective since \|X(t) - X(t')\| < \|t - t'\| (timelike graph) | PASS (VERIFIED + hand) |
| derivative data | dh/h average over [delta^(1/2), delta^(1/4)] (mass \|log delta\|/4), Hoelder with \|h^-2 J^-1\|_{3/2} ~ \|log delta\|^(2/3), int J^(-1/2) d omega <= 4 sqrt2 pi uniformly in \|X'\| < 1: **C \|log delta\|^(-1/3) \|DY\|_3** | PASS |
| undifferentiated data | \|v\|_3 <= C delta \|DY\|_3, \|h^-3 J^-1\|_{3/2} ~ delta^(-1/2): gain delta^(1/2) | PASS |
| forcing | J >= delta^5: Cauchy-Schwarz, int_{J >= d} J^-1 d omega <= 2pi log(2/d)/\|X'\| (uniform), so C delta^(1/8) \|log delta\|^(1/2) \|box Y\|_2; J < delta^5: area O(delta^5) (exact for \|X'\| -> 1), \|box v\|_inf <= C delta^-4 \|box Y\|_2, total O(delta^(3/2)) | PASS |
| superdyadic sum | delta_j = delta_0^(2^j): sum \|log delta_j\|^(-1/3) = C\|log delta_0\|^(-1/3), sum delta_j^(1/8)\|log delta_j\|^(1/2) -> 0 as delta_0 -> 0; order: fix delta_0 (box Y only bounded, not small), then R large (coarse part <= C delta_0^-4 \|Y_R\|_{L^1} -> 0, derivative part o(1)) | PASS |
| contradiction | tilted orbit from a point with -N > Lam > Lam_2 (sec. 6 tilt, PASS): future timelike graph, \|X'\| < 1, psi >= psi_0 + delta(t - t_0); segment t in [R, 2R] rescales into the fixed cylinder [1,2] x B_3 with int_1^2 Y_R >= delta^2 - o(1), against the uniform trace bound o(1) | PASS |
**Coverage (exact):** only the TIMELIKE bad set {N < -Lam_2}, any sign of a, b (a b != 0). For b < 0 that is all of what K needs (80 b N <= 80 \|b\| Lam_2; N > 0 helps).
**Remains (spacelike set, b > 0):** {N > Lam_1-type bound}: G spacelike, no time sheet for the tilt, no speed bound, and the trace lemma needs timelike graphs
(injectivity of the cone map fails for spacelike/null curves). The b > 0 question is still sec. 2's L_b = limsup b N on psi-increasing curves, plus a = 0, b > 0 (type IV).
**Consequence (Theorem NN + KD):** a != 0, **b < 0**, literal A_small(c) with c < 18/(246 + 94\|b\|/\|a\|) (and NN's e-condition), NEC, (D), (m) < 4 => flat. NN's K hypothesis is
REMOVED for b < 0 (with a = 0, b < 0 already K-free by Theorem Z_-). sec. 0's option (2) now applies to b > 0 only. Not claimed: anything without (m) (KD alone gives
no flatness), the m = 4 residue (VectorRemainder pulse, noted above).

## 7. Task #949 GB-LB: the b > 0 spacelike bad set (GBX)
Notation sec. 0/6; S = P - R/6 (endomorphism), Lam_1 (real eigenvalues), Lam_2 (real parts of all eigenvalues), \|.\|_E chart (Euclidean) norms; eta is a Euclidean
isometry, so \|eta S G\|_E = \|SG\|_E. Script /tmp/r2_949_a.py (math_python).
**DECISION: option (3), with a theorem on the near side.** The spacelike bad set is controlled EXACTLY by one chart quantity, the good-cone slope A (7.1); a uniform
slope gives L_b <= b Lam (Theorem AP, pure geometry, psi = o(r)); A -> 0 forces hidden curvature growth \|S\|_E^3 >> \|D psi\|_E (Lemma PS). **The obstruction is the
single inequality (O_b) below.** Neither NEC nor completeness has been shown to bound it; no complete NEC member with L_b > 0 was built (the type-III tube is local and
K ~ -6, typeIII-tube.txt sec. 1). Separately: the K-bad set has upper density O(c^2) under (D) (Prop. DEN), for both signs, not enough for K_int.
| item | statement | level |
|---|---|---|
| **7.1 good slope** | for x with G != 0 and Lam > Lam_1: A_Lam(x) := sup{dpsi(X) : \|X\|_E = 1, \|eta(SG,X)\| <= Lam dpsi(X)}. With g = dpsi, s = eta(SG, .) (Euclidean components), sigma = s.g/\|g\|^2, s_perp = s - sigma g: **A = \|g\|/sqrt(1 + T^2), T = (\|sigma\| - Lam)_+ \|g\|/\|s_perp\|_E** | VERIFIED (_a.py (a): 300 random instances vs SLSQP, max rel. err 4.7e-12) + hand (2-D reduction in span(g, s)) |
| **Theorem AP** (pure geometry) | psi > 0 smooth, psi(x) = o(\|x\|_E), Lam > Lam_1, and **A_Lam' >= A0 > 0 on {N > Lam} for some Lam' in (Lam_1, Lam)**. Then **N <= Lam on R^4** | hand (7.2) |
| **Lemma PS** (pseudo-spectral) | Lam >= 2Lam_2, \|sigma\| > Lam => **T <= 128 \|S\|_op^3/Lam^3** (\|.\|_op = Euclidean operator norm; the Frobenius-norm version of the det step is false, its constant would be 432, AuditP N26); hence A_Lam >= \|D psi\|_E Lam^3/(Lam^3 + 128\|S\|_op^3) everywhere on {G != 0} | hand (det lemma, small18 9.1) + VERIFIED (_a.py (b): 33514 adversarial pseudo-eigenvector samples, types I-IV boosted, hidden size up to 1e4: max T/(128\|S\|^3/Lam^3) = 1.6e-3) |
| **Corollary AP_b** (b > 0) | a != 0, b > 0, literal A_small(c), psi = o(r), and **(H_1/3): \|S\|_op^3 <= C0(1 + \|D psi\|_E) on {N > 2Lam_2}** => b N <= 2c(1 + b/(3\|a\|)) and **sup K <= -6 + c(162 + 58 b/\|a\|)** (< 0 for c < 3/(81 + 29b/\|a\|)). With Theorem NN (NEC, (D), (m) < 4): **flat**. The pointwise drift \|psi D psi\| = o(\|x\|) supplies BOTH psi = o(r) (radial integration of D(psi^2), near-null 4(i)) and (D) (gnull-audit sec. 1), so the hypothesis list is: literal A_small, NEC, pointwise drift, (m), (H_1/3) | hand on AP + PS + small18 9.0 (Lam_2 bound) |
| **(O_b) exact obstruction** | a nonflat NN-member (b > 0, a != 0, literal A_small(c) below that threshold, NEC, pointwise drift, (m)) with sup K > -kappa0 must have, on the spacelike set {N > 2Lam_2}, **sup \|P - (R/6) Id\|_op^3 / (1 + \|D psi\|_E) = +inf**, and more sharply **liminf of A_Lam' over x in {N > Lam''}, \|x\|_E -> inf, = 0** for Lam' = 2Lam_2 and some Lam'' > Lam' (A is bounded below on compacts by PS): hidden (boost-invisible) curvature growing faster than \|D psi\|_E^(1/3) on the large-gradient spacelike set | proved necessary (AP + PS) |
| **Prop. DEN** (both signs) | a b != 0, literal A_small, (D): **limsup_R avg_{B_R} N^2 <= (Lam_2^2 + (2/9) sup R^2)/9**; so {b N >= theta} has upper density <= b^2(Lam_2^2 + (2/9)(c/a)^2)/(9 theta^2) = O(c^2) | hand on the exact causal-trace identity (6.1) + _a.py (c) (tr A^2 <= sum (Re lam)^2) |

### 7.2 Proofs (hand)
**7.1.** Maximise g.X on the unit sphere under -Lam g.X <= s.X <= Lam g.X. Only the components of X in span(g, s) matter for both functionals and the rest only costs
norm, so X = cos th ghat + sin th e, e unit in span(g,s), e perp g. Then s.X = sigma\|g\| cos th + \|s_perp\| sin th (e chosen against s_perp): feasibility of th iff
(\|sigma\| - Lam)\|g\| <= \|s_perp\| tan th; the maximiser is the smallest such th: cos th = 1/sqrt(1 + T^2).
**AP.** A near-maximiser X for Lam' (dpsi(X) >= A0/2, |eta(SG,X)| <= Lam' dpsi(X) < Lam dpsi(X)) is strictly admissible for Lam. On U = {N > Lam} the set
C(x) = {X : \|eta(SG,X)\| < Lam dpsi(X), dpsi(X) > (A0/4)\|X\|_E} is an open convex cone (round-cone condition is convex), non-empty by 7.1, open in x. Partition of
unity: smooth Y on U with dpsi(Y) = 1, \|Y\|_E < 4/A0, \|dn(Y)\| < Lam/psi^2 (dn = eta(SG,.)/psi^2). From x0 in U: psi(gamma(t)) = psi(x0) + t and (FORMAL
`anec-small-gradflow` (C)) N(gamma(t)) >= Lam + (psi(gamma)/psi(x0))(N(x0) - Lam) >= N(x0): gamma stays in the closed set {N >= N(x0)} of the open U. Speed < 4/A0,
so a finite maximal time would give a limit point inside U: T = inf. psi(gamma(t)) -> inf forces \|gamma(t)\|_E -> inf, and \|gamma(t)\|_E <= \|x0\|_E + 4t/A0, so
psi/\|x\|_E >= A0/4 - o(1) along gamma: contradicts psi = o(r). Hence U is empty. No NEC, completeness, smallness or field equation. (Timelike analogue: automatic-K
step 2 is the bound A >= -N/(2\|D psi\|_E), which with the drift growth of -N is enough there; on the spacelike set no such bound exists, 7.3.)
**PS.** B = S - sigma: \|B G\|_E = \|s_perp\|_E =: eps\|G\|_E. det-lemma (singular values, OPERATOR norm): \|det B\| = prod sigma_i(B) <= sigma_min(B) \|B\|_op^3 <= eps \|B\|_op^3; every eigenvalue lam of S has \|lam - sigma\| >= \|sigma\| - \|Re lam\| >=
\|sigma\| - Lam_2 >= \|sigma\|/2. So (\|sigma\|/2)^4 <= eps (2\|S\|_op)^3 (\|B\|_op <= \|S\|_op + \|sigma\|, \|sigma\| <= \|S\|_op), eps >= \|sigma\|^4/(128\|S\|_op^3), and
T = (\|sigma\| - Lam)/eps <= \|sigma\| 128\|S\|_op^3/\|sigma\|^4 <= 128\|S\|_op^3/Lam^3. If \|sigma\| <= Lam, T = 0. A >= \|g\|/(1 + T).
**AP_b.** Lam' := 2Lam_2 (> Lam_1; if Lam_2 = 0 any small Lam' > 0), Lam > Lam' arbitrary; PS at Lam'. Under (H_1/3), A_Lam' >= \|g\| Lam'^3/(Lam'^3 + 128C0(1 + \|g\|)) >= min over \|g\| >= sqrt(Lam) > 0 on
{N > Lam} (\|g\|^2 >= N). AP: N <= Lam for every Lam > 2Lam_2, so N <= 2Lam_2; literal: b Lam_2 <= c(1 + b/(3\|a\|)) (small18 9.0). K <= -6 + 2c + (14/3)(b/\|a\|)c + 160c(1 + b/(3\|a\|)).
**DEN.** Identity (6.1, exact) with chi = zeta^4, zeta = 1 on B_1, supp in B_(1+eta), rescaled: 10N^2 - \|R\|\|N\| + R^2/36 - tr T^2/4 >= 9N^2 - (2/9)R^2 - Lam_2^2
(tr T^2 <= sum (Re lam)^2 <= 4 Lam_2^2). Both cutoff terms: Young with eps zeta^4 N^2, remainders C(eta, eps) int (\|DY_R\|^2 + Y_R^2) = o(1) under (D) (6.1 row 1).
eta, eps -> 0 after R -> inf.

### 7.3 Why the spacelike set is genuinely different, and what (O_b) means
- Timelike G: types I-III give a causal eigenvector, type IV a timelike invariant plane (6, row 1), so the good wedge always meets the causal cone and the slope obeys
  A >= -N/(2\|D psi\|_E). Spacelike G: the wedge {eta(G,X) > 0, \|eta(SG,X)\| < Lam eta(G,X)} misses the causal cone exactly when max_{\|mu\| <= Lam} eta(SG - mu G,
  SG - mu G) <= 0, i.e. **eta(SG,SG) + Lam^2 N <= -2Lam \|eta(SG,G)\|** (a large timelike SG: hidden curvature; ker of a timelike covector has no timelike vectors);
  then no tilt / trace argument with a time sheet exists (hand). A in 7.1 is the only quantity that matters (AP), whatever the causal character of the flow.
- (O_b) is chart-norm, not boost-invariant: hidden components (null dust, type III w, boosted type I, complex pairs with large Im) are not bounded by literal
  A_small, and NEC with b > 0 does not bound them either (the pump (b/psi) sum_A P_kA^2 >= 0 helps NEC; type-III jet sec. 4). A member realising (O_b) needs, on a set
  reaching infinity, \|D psi\|_E >~ (1/b)^(1/2) and \|S\|_op >> \|D psi\|_E^(1/3) with G an eps-pseudo-eigenvector of S, pseudo-eigenvalue sigma > 2Lam_2,
  eps <~ sigma^4/\|S\|_op^3. Not constructed; not excluded.
- typeIII-tube.txt (external, unaudited; read, not re-derived): local tube with K ~ -6 (not K-bad); its sec. 2 excludes the globally rank-one transverse class only.
  Irrelevant to (O_b) as stated.
### 7.4 Handover / next
(1) Decide (O_b) under NEC + completeness: candidates are Raychaudhuri on null generators crossing {N > 2Lam_2} with the pseudo-eigenvector structure (G nearly
S-invariant with sigma > 0 means Hess psi(G, .) ~ (sigma + N) G/(2psi): psi is strongly convex along G, a Moebius bowl, small18 sec. 11), or a member: a
pseudo-eigenvector region needs Jordan-type hidden curvature of size >> \|D psi\|^(1/3). (2) Replace psi = o(r) by (D): needs a trace lemma on the spacelike good
curves, which have no wave-operator control; (O_b)-type growth is again the obstacle. (3) a = 0, b > 0: same (O_b), plus type IV with bR = -3 + O(c) (frame 2.4).
