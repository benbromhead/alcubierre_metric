# hidden.md — #952 OB-HIDDEN: (O_b), hidden curvature on the beta > 0 spacelike bad set (Hidden)

Conventions as gbx.md sec. 0/7: g = psi^-2 eta on (part of) R^4, G = eta^-1 dpsi, N = eta(G,G), S = P - (R/6)Id = 2psi H - N Id (H = eta^-1 Hess psi),
Lam_1 / Lam_2 = sup |real eigenvalue of S| / sup |Re eigenvalue of S|, Euclidean chart norms |.|_E, g = dpsi and s = eta(SG,.) as Euclidean vectors,
sigma = s.g/|g|^2, s_perp = s - sigma g. NEC source: S_cl(k,k) = (1 - aR/3)R_kk + (a/3)nabla nabla R(k,k) + b[(Ric g^-1 Ric)_kk - (2/3)R R_kk]
(boost.md sec. 1 / audit-D 3.1 form). Scripts (math_python, kept for the auditor): /tmp/r2_952_a.py (exact, generic F), /tmp/r2_952_b.py (exact,
specialisation), /tmp/r2_952_c.py (float, slopes).

## 0. Decision: option (2) — one explicit object, plus what it shows about (O_b)
**Object HD.** a < 0 < b. Fix a null m and the null coordinate u = eta(m,x); s = eta(x,x). On D = {u1 < u < u2, s > s1},
**psi = c0 + (h/2) s + F(u), F'' = -eps u^-4** (Moebius bowl + a hidden null-dust plane wave). Exact instance: a = -1, b = 1, h = 1, (u1,u2) = (1, 6/5),
u_* = 11/10, c0 = (eps/2)u_*^-2, F = -(eps/6)u^-2, s1 = 1/2, any eps in (0, 1/100]. On D:
| property | value | level |
|---|---|---|
| Ricci | **Ric = 3 lam0(u) g + (2F''/psi) du (x) du**, lam0 = 2h(c0 + F - uF') = eps h(u_*^-2 - u^-2); R = 12 lam0; P = 3lam0 Id + Nil, Nil = 2psiF'' m (x) du, **Nil^2 = 0** | VERIFIED (_a.py, generic F, residual 0; R = 6psi box psi - 12N re-checked; mutations caught) |
| literal A_small | spectrum of P = {3 lam0}: Lam_1 = Lam_2 = L0 = sup\|lam0\| = (21/121)eps; \|a\|\|R\|, 3\|b\|\|lam0\| <= c := (252/121)eps (= 0.0208 at eps = 1/100, below AP_b's threshold 3/110; any c > 0 by eps -> 0) | VERIFIED (_b.py, exact) |
| **NEC, every null k, pointwise, exact** | S_cl(k,k) = kappa^2 beta_c + alpha_c kappa eta(x,k), kappa = eta(m,k); for kappa = -1 (k = n + w + \|w\|^2 m/2): **S_cl = beta_c + alpha_c s/(2u) + (-alpha_c u/2)\|w - w*\|^2**, w* = -x_perp/u; alpha_c = -16 a h^2 u F''/psi (so -alpha_c u > 0 iff aF'' > 0); **psi(beta_c + alpha_c s/(2u)) = A0(u) + A1(u) s, A1 = -4ah^2(3F'' + uF''') = 4\|a\|h^2 eps u^-4 > 0**, and -A0/A1 <= 9017/18150 < 1/2 = s1 on the window at eps = 1/100; for every eps > 0: -A0/A1 = [2 + (2 eps/(3u^2u_*^2))(8u_*^2 - 12u^2)]/4 < 1/2 since 12u^2 > 8u_*^2 on the window (closed form printed by _b.py; this step hand); psi >= 1/4 - eps/6 > 0 on D. Hence S_cl(k,k) > 0 for every null k not parallel to m, = 0 on m | VERIFIED (_a.py identities, generic F; _b.py exact bound; mutation 3F'' -> 2F'' caught) |
| unbounded bad piece | the half-lines x = A m - u n (+ y), u in window, A -> inf lie in D; there N = h^2 s + 2hF'u -> inf > 2Lam_2, psi > 0 | exact |
| **(O_b) hidden growth realised** | along the piece: sigma -> lam0 - 2h eps u^-2 <= -(1825/1452)eps < -2L0 = -(42/121)eps on the window (NEGATIVE pseudo-eigenvalue), relative residual \|s_perp\|/\|g\| ~ 1/A -> 0 (D psi an asymptotic eigenvector of S), **\|S\|_op ~ \|D psi\|_E ~ A, so \|S\|_op^3/(1 + \|D psi\|_E) ~ A^2 -> inf: (H_1/3) FAILS**, slope ratio A_Lam'/\|D psi\|_E ~ 1/A -> 0 | exact formulas (hand, sec. 2) + numeric table (_c.py: A = 1e1..1e5, Lam' = 0.005) |
| **but the absolute slope does NOT collapse** | on all of D cap {N > Lam''}: **A_Lam' >= min(sqrt(Lam''), h u1/sqrt2)/sqrt2 > 0** (two-sided and one-sided); along the piece A^+ -> 1.115 (eps = 1/100). So the sharp (N27) form liminf A = 0 is NOT realised; AP's flow runs at bounded speed on D | hand (sec. 2) + _c.py (300 random points of D, bound holds; brute-force maximisation never exceeds the formula) |
**What prevents completing it (exact):** (P1) the piece consists of chart null lines A -> A m - u n + y, which stay in D and are null pregeodesics of g;
psi = c0 + h(Au + \|y\|^2/2) + F(u) grows linearly in A, so the affine length int psi^-2 dA is finite: **null-incomplete inside D**; no A_complete member contains
(D, psi). (P2) psi >= hs/2 - O(eps) is linear along the piece and quadratic in generic spacelike directions: psi != o(r), pointwise drift fails; in this class
psi > 0 on R^4 is impossible for h != 0 (s -> -inf at fixed u != 0). (P3) class rigidity: NEC at large s needs a F'' >= 0 and a (u^3 F'')' <= 0
(A1 = -4ah^2 u^-2 (u^3F'')'); on any region containing {0 < \|u\| < delta, s large} with F smooth across u = 0 this forces F'' == 0 (u^3F'' -> 0 at u = 0 and
is monotone with the opposite sign): the dust profile must be singular at the bowl's vertex hyperplane. HD is the Moebius-bowl / inverted-Minkowski end of
Prop. LI dressed with hidden dust; it is a local object, NOT a candidate violator.

**What HD shows.** (i) NEC (pointwise, every null k) + literal A_small(c), any c > 0, do NOT bound hidden curvature on the spacelike bad set, even with D psi an
asymptotic eigenvector of S and a negative pseudo-eigenvalue: (H_1/3) is not derivable from them on an unbounded piece. (ii) (H_1/3) is far from necessary for AP:
on HD it fails while the slope is uniformly bounded below. The obstruction to AP is the ABSOLUTE one-sided slope (O_b^+) below, not hidden growth relative to
\|D psi\|. (iii) The question "complete member realising (O_b)" stays OPEN: HD's mechanism is excluded by completeness (P1), and growth (P2).

## 1. Sharpened geometry (hand; pure geometry, no NEC, no completeness)
Exact: dN = eta((S + N)G, .)/psi, so for m_Lam := (N - Lam)/psi: **d m_Lam = eta((S + Lam)G, .)/psi^2** (dn = eta(SG,.)/psi^2 is Lam = 0).
- **One-sided slope.** A^+_Lam(x) := sup{dpsi(X) : \|X\|_E = 1, eta((S + Lam)G, X) >= 0} = \|g\|/sqrt(1 + T_+^2), **T_+ = (-sigma - Lam)_+ \|g\|/\|s_perp\|**;
  A^-_Lam(x) := sup{-dpsi(X) : same} = \|g\|/sqrt(1 + T_-^2), T_- = (sigma + Lam)_+ \|g\|/\|s_perp\|. (Proof: as gbx 7.1, one face: maximise g.X under v.X >= 0,
  v = s + Lam g; the max is \|g\| if g.v >= 0, else the norm of the projection of g on v^perp.) A^+ >= A (gbx's two-sided slope), equality iff sigma <= 0.
- **Theorem AP^+** (replaces AP). psi > 0, psi = o(r), Lam_1 < Lam' < Lam, A^+_Lam' >= A0 > 0 on {N > Lam} => N <= Lam on R^4. Proof: AP verbatim with the
  cone {dpsi(X) > (A0/4)\|X\|, eta((S + Lam)G, X) > 0} (a near-maximiser at Lam' has eta((S+Lam)G,X) >= (Lam - Lam')dpsi(X) > 0); along the flow m_Lam increases,
  so N - Lam >= (psi/psi0)(N0 - Lam) >= N0 - Lam. **Consequence: only NEGATIVE pseudo-eigenvalues sigma < -Lam' obstruct; T_+ = 0 wherever sigma >= -Lam'.**
- **Theorem AD** (descent; no growth hypothesis). psi > 0, 0 < Lam < Lam'', A^-_Lam'' >= A0 > 0 on {N > Lam} => N <= Lam. Proof: smooth Y with dpsi(Y) = -1,
  \|Y\| < 4/A0, dm_Lam(Y) >= (Lam'' - Lam)/psi^2 > 0. From x0 in U: psi = psi0 - t, so \|gamma - x0\| <= 4psi0/A0 (ball B), p := min_B psi > 0, T* <= psi0 - p < inf,
  and N - Lam = m psi >= m0 p > 0 keeps gamma in the compact B cap {N >= Lam + m0 p} of U: contradicts the escape lemma.
- **Dichotomy (exact).** max(A^+_Lam, A^-_Lam) = \|g\|_E >= sqrt(N) at every point of {N > Lam}, Lam > Lam_1 (sigma >= -Lam: X = ghat; sigma <= -Lam: X = -ghat;
  sigma = -Lam forces s_perp != 0). Where AP^+ stalls (A^+ small: sigma << -Lam), the descent runs at full speed \|g\|, and vice versa. Gluing both cones gives a
  bounded-speed (<= 2/sqrt(Lam)) curve from every bad point to infinity with m_Lam increasing (LaSalle: no finite omega-limit), but psi is not monotone on it,
  so neither contradiction applies: this is the precise reason the dichotomy does not close (O_b).
- **Dust-type PS (remark).** If S = lam0 Id + Nil, Nil^2 = 0 (Einstein + null dust, HD's type): (S - sigma)^-1 = (lam0 - sigma)^-1 - (lam0 - sigma)^-2 Nil, so
  A^+ >= A >= \|g\|/(3 + 4\|Nil\|_op/Lam') for Lam' >= 2Lam_2: exponent 1 instead of PS's 1/3. And an eps-pseudo-eigenvector G with \|sigma - lam0\| >= delta lies
  within Euclidean angle eps/delta of the dust direction m, so N >= Lam forces \|D psi\|_E^2 >= Lam delta/(3 eps): absolute slope collapse in dust type is a
  LARGE NEAR-NULL GRADIENT aligned with hidden dust (frame.md sec. 8-11 regime).

## 2. Slope on HD (hand; checked numerically in _c.py)
Normalisation of all scripts and of sec. 0: m = (1,1,0,0), n = (1,-1,0,0)/2 (eta(m,n) = -1; Euclidean \|m\| = sqrt2, \|n\| = 1/sqrt2, m perp n), u = eta(m,x),
x = A m - u n + y, y in span(e2,e3), s = 2Au + \|y\|^2. G = (hA + F')m - hu n + h y, \|g\|^2 = 2(hA + F')^2 + h^2u^2/2 + h^2\|y\|^2; eta(m,G) = hu,
(S - lam0)G = 2psiF''hu m. Hence sigma - lam0 = 4psiF''hu(hA + F')/\|g\|^2 and \|s_perp\| = 2psi\|F''\|hu * h sqrt(u^2 + 2\|y\|^2)/\|g\|. If sigma < -Lam' then
0 < -sigma - Lam' <= \|sigma - lam0\| (lam0 + Lam' >= Lam' - L0 > 0), so \|g\|/T_+ >= \|s_perp\|/\|sigma - lam0\| = h sqrt(u^2 + 2\|y\|^2)\|g\|/(2\|hA + F'\|) >= hu/sqrt2
(\|g\| >= sqrt2 \|hA + F'\|). So **A^+ >= min(\|g\|, \|g\|/T_+)/sqrt2 >= min(sqrt(Lam''), hu1/sqrt2)/sqrt2** on D cap {N > Lam''}; the two-sided A obeys the same bound
(\|sigma\| - Lam' <= \|sigma - lam0\|). Along y = 0: psi ~ hAu, \|g\| ~ sqrt2 hA, sigma - lam0 -> 2hu^2F'' = -2h eps u^-2, T_+ ~ A, \|Nil\|_op = 4psi eps u^-4 ~ A.
Table (_c.py, eps = 1/100, u = 1.1,
Lam' = 0.005): A = 1e1..1e5: sigma = -0.0165, T_+ = 12.7..1.27e5, A^+ = 1.115 (constant), A^+/\|g\| = 7.9e-2..7.9e-6, \|S\|^3/(1+\|g\|) = 1.8e-3..1.9e5.

## 3. The exact remaining inequality (for the complete-member question; supersedes the N27 form)
**(O_b^+)** A nonflat member in AP_b's class without (H_1/3) (a != 0, b > 0, literal A_small(c), c < 3/(81 + 29b/\|a\|), NEC, pointwise drift, (m) < 4) must have
**liminf over x in {N > Lam''}, \|x\|_E -> inf, of A^+_Lam'(x) = 0** (Lam' = 2Lam_2 or any Lam' in (Lam_1, Lam''), A^+ >= A), i.e. points escaping to infinity with
NEGATIVE pseudo-eigenvalue sigma < -Lam' and **\|s_perp\|_E/(-sigma - Lam') -> 0 in absolute terms** (relative smallness \|s_perp\|/\|D psi\| -> 0 is not enough: HD).
Corollary AP_b holds with (H_1/3) required only on {N > 2Lam_2} cap {sigma < -2Lam_2}, and (dust type) with exponent 1. Not decided: whether NEC + completeness
exclude (O_b^+). HD shows NEC + literal A_small alone do not exclude the hidden growth; its own end is null-incomplete. No complete NEC member with L_b > 0 known.

## 4. For the auditor
(1) Re-derive Ric of HD and the S_cl reduction (sec. 0 rows 1, 3) with own code from the Challenge tensors (not the S_cl short form), generic F; (2) the exact
window bound -A0/A1 < 1/2 and L0, c; (3) the slope bound of sec. 2 (hand) and the one-sided formula; (4) Theorems AP^+, AD, the dichotomy (hand). No Lean:
the decisive content is exact CAS (finite identities) and hand geometry; a kernel for the window inequality (A0 + A1 s > 0 on a box) is available on request.
