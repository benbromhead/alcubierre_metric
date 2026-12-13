# uend.md — task #883 (UEND-NEG, UEnd): class psi(u,x), alpha < 0, beta > 0, W*-type u-end theorem under H_phys

Notation as small12/small14: g = psi(u,x)^-2 eta, a = alpha = -s^2 (s = sqrt|alpha|), b = beta = r|alpha| (r > 0), lam = 3 + 2b/a = 3 - 2r,
e = -2a(psi psi_xx - 2 psi_x^2), D = 2 + (lam-1)e - 4b psi_x^2, J = D psi_u - psi e_u, L := 1 + a d_x^2 = 1 - s^2 d_x^2.
NEC block (audited formulas: small13 1.1 / AuditI; M_ux AuditJ J15; psi M_xx small12 5.1 (N)).
Scripts (math_python, exact sympy): /tmp/uend/m2.py, /tmp/uend/tube.py, /tmp/uend/apos.py. All residuals below are exactly 0.

## 0. Decision
**THE failing step is the window step (W* sec. 14.2 (2)), not the end Riccati.** On scalaron-locked slices the monotonicity inequality of
every cut-off functional F_w = int w chi psi^(..) J dx has the exact sign of **6|alpha| - 8 beta**. For **beta > (3/4)|alpha|** a genuine local
counterexample to that step exists that solves the full NEC block exactly, satisfies literal A_small(c) and is generator-complete at both
u-ends (an explicit u-periodic tube, sec. 2); it has no perturbative complete extension, and a complete extension is exactly the frozen
residual (G#) (verdict2 sec. 6 item 1(b) -> sec. 10.4 item 2): **no new lever, STOP** for beta > (3/4)|alpha|.
For 0 < beta < (3/4)|alpha| the same identity has the good sign: the obstruction is absent there, but no repair is proved (sec. 3).

## 1. The step and the one inequality
(a) Verbatim W* fails first at 14.1(i) (F_k' >= P): the v_sigma^2 coefficient 2a(3-k) (= 2a lam - 4b, from IBP of lam v Y minus the pump)
is negative for a < 0. NOT decisive: X_cross's (X, Y) form (small12 4.2, sec. 12) has a sign-independent leading form and replaces W's
functional at the ends; under H_phys at |u| >= U its one-ended Riccati gives the end signs (hand, not re-audited here).
(b) The window needs F_w nondecreasing on a compact u-window with NO growth hypothesis, so w must be cut off (coordinate edge or compact
sigma-support). F_w' = int w chi psi M_uu + Q_w; the step is **Q_w >= 0** (int w M_uu >= 0 dropped).
(c) **Exact identity [VERIFIED tube.py (A)]**: for psi = 1 + eps phi + eps^2 f with J^(1) = 0, i.e. phi_u in ker L, phi = A(u) e^(x/s) + B(u) e^(-x/s):
  **[d_u J - M_uu]_(eps^2) = (6 - 8r) phi_u^2 + 16 r A' B'**   (pointwise; f arbitrary).
Since J^(1) = 0, the weight's u-derivative enters only at O(eps^3): for the one-sided mode (B = 0) **Q_w = eps^2 (6 - 8 beta/|alpha|) int w chi psi psi_u^2**
for EVERY weight (coordinate or proper-distance, any psi-power k, any sigma_chi, any profile). Changes sign at beta = (3/4)|alpha|.
(d) Which term and why: on the mode psi_ux = psi_u/s pointwise (real exponential), so the beta-pump 4b psi psi_ux^2 = 4r psi_u^2 has no
phase average against lam psi_u Y = (6 - 4r) psi_u^2 (control without the pump: 6 - 4r, tube.py (C)). For alpha > 0 the locked mode is
cos(x/sqrt a): density (6+4t)cos^2 - 4t sin^2, x-average **3 for every beta** (apos.py), which is why W* closes for alpha > 0 (Lemma E needs
wide weights only). For alpha < 0 the mode can concentrate at the edge (e^(x/s)), so no weight profile helps.

## 2. Counterexample to the step [exact, tube.py (B)]
r > 3/4, mu > 0, E = e^(x/s):  **psi_eps = 1 + eps sin(u) E + eps^2 [mu (x^2/2 + s^2) + (1/4) sin^2(u) E^2]**.
- Orders 0, 1 of M_uu, M_ux, psi M_xx, J vanish; order 2: **M_uu = 2(2r - 3/2) E^2, M_ux = 0, psi M_xx = 2 mu** (residual 0). M, psi M_xx are
  polynomials in eps (degree 6, 8), periodic in u, so on any tube x in [x1, x2], u in R: M = eps^2 diag(2(2r-3/2)E^2, 2mu) + eps^3 O(1):
  **NEC (full block) strict** for eps <= eps0(tube); curvature O(eps): literal A_small(c) for eps small; psi in [1/2, 2]: every generator
  complete at both u-ends (H_phys trivial on a bounded tube).
- **[d_u J]_(eps^2) = 2(3/2 - 2r) cos(2u) E^2** (residual 0): F_w' = 2 eps^2 (3/2 - 2r) cos(2u) int w E^2 + O(eps^3) < 0 near u = 0 for every
  w >= 0 supported in the tube. The step fails. This is RefD's W_D threshold (#432, e^x profile, (3/4)|alpha|) in u-periodic form.
- General second order [m2.py]: with P := L f + (3/4) g^2 E^2 (phi = g E), **M^(2)/2 = Hess_(u,x) P + (2r - 3/2)(g'^2 - g g'') E^2 e_u e_u**;
  so r > 3/4 admits bounded oscillating amplitudes g, r < 3/4 forces log-convex g (no bounded oscillation) unless P_uu pays.

## 3. Extension; ANEC
- Perturbative: M_uu^(1) = 2 d_u^2 L phi (small14 sec. 2, any a). On R^2 with phi bounded in u, NEC forces L phi_u = 0, so phi_u = A' e^(x/s) + B' e^(-x/s)
  on the whole slice: the mode cannot be cut off at small amplitude. A_small caps it: |e| <= c/3 gives eps|g| e^(x/s) <= c/6 [hand].
- Complete member: each slice must cut the mode off; in proper distance it grows like e^(sigma/s), outside H_phys(gamma0) (gamma0 = eps/4 << 1/s)
  and outside X_cross's H_temp(N) at c <= c_X(N, r) (needs N >~ (3r/(2c))^(1/2)). That is the open item "psi(u,x), alpha < 0, beta > 0 outside
  H_temp" (verdict2 6.1(b)), which sec. 10.4 places in the FROZEN residual (G#) (psi_u growth breaks G#'s p_k bound). The tube adds no lever
  for it: STOP.
- ANEC: no chart-R^4 member is produced, so anec-line-good does not apply; on the tube the generators are u-periodic (int psi'^2 = inf,
  MC-vacuous lines). No R1 violator.
- 0 < beta < (3/4)|alpha| [hand on (c)]: on all J^(1) = 0 data Q_w = (6 - 8r) int w phi_u^2 + 16 r A'B' int w, positive for weights equal to 1 on an
  interval of length >= C(r) s around the sinh centre. Not refuted; a W*_- theorem there would still need an edge lemma with the decaying Green
  kernel of 2 - 2|alpha| d_sigma^2 (Lemma E analogue) and normalised ends at k = 1 - eta. NOT proved; INFERENCE route only.

## 4. Level
Identities (c) and sec. 2 orders 0-2 (and, AuditL2 K55 addendum, the alpha > 0 and no-pump controls, now two-party): VERIFIED and **REPRODUCED by AuditL2 K55** (own Christoffel/Ricci code: M_uu = psi E_uu, M_ux = psi E_ux,
psi M_xx = psi^2(E_xx - E_yy), the (u,x) block is the whole NEC form; own exact expansions, residual 0). Sec. 2 hand steps (strict NEC on
bounded tubes for small eps, A_small, completeness, failure of the step for r > 3/4): **AuditL2 K55 PASS**.
Sec. 3 (perturbative rigidity, residual placement, the 0 < beta < (3/4)|alpha| route): NOT audited,
INFERENCE. No Lean.

## 5. Task #884 (UEND-REPAIR): W*_- for alpha < 0, 0 < beta < (3/4)|alpha| — no failing inequality found; proof at hand level (NOT audited)
Notation of secs. 0-1; r = beta/|alpha| < 3/4, k = 1 - eta (small12 convention, weight psi^-k), sigma_chi = 3/2, kappa1 := eta - 2r, m_r := 6 - 8r > 0.
Scripts: /tmp/uend/edge.py (exact), /tmp/uend/rel.py, rel3.py, w4.py (numerical, leading order only).
### 5.0 Verdict
| piece | result | level |
|---|---|---|
| (i) window step on general slices | locked data are NOT the worst case without the cross NEC: the A-free leading edge form (5.1) is negative for r >~ r0(eta) [N] (AuditL2 K56: positive, tending to 0, at r = 0.1, eta = 0.05 and r = 0.03, eta = 0.01; not load-bearing) (min generalised eigenvalue -0.18 ... -0.31 at r = 0.3; eigenvector at the vanishing point of omega, grid-converged). With the cross-NEC cost A the slice reduces, as c -> 0, to J = const on the edge region, where the density is the exact 3x3 form (5.2), positive iff r < 3/4 once the edge region has width D >= D*(r, eta) | (5.1) numerical; (5.2) VERIFIED exact; D* numerical |
| (ii) Lemma E_- (edge absorption) | proof sketch 5.3: decomposition v = J_bar/2 + h + z on the edge region, z = Dirichlet Green solution of 2z - 2s^2 z'' = J - J_bar + err; z costs A through the cross NEC; constants by Schur tests | hand, INFERENCE |
| (iii) normalised ends at k = 1 - eta | X_cross coercivity F1 >= (A + H + y^2)/4 is eta-independent; drift eta (v0/psi0) Ft absorbed for eta <= eta0(eps) (5.4) | hand, INFERENCE |
| (iv) assembly | as W* sec. 14.2 at fixed k = 1 - eta (5.5) | hand, INFERENCE |
**No inequality failed.** Theorem W*_- (claimed at hand level only): alpha < 0, 0 < beta < (3/4)|alpha|, psi(u,x) > 0 on R^2, NEC (full 2x2 block),
literal A_small(c), A_complete, H_phys(gamma0) for |u| >= U only, c <= c*(r) := min of the conditions in 5.3-5.5 ==> flat.
c* is explicit up to two computable constants: D*(r, eta) (5.2) and the Schur constant C_G(l0/s, D/s) (5.3), neither evaluated in closed form.
### 5.1 Leading-order edge form without the cross NEC
Coordinate weight w = psi^-k chi omega(x) with omega u-independent: no IBP is needed, F' = int omega psi^(1-k) chi [M_uu + Dens] dx with
Dens = psi^-1[(1-k)D v^2 + 4b q^2 v^2 + (lam - (1-k) - sigma D) v Y + sigma Y^2 - 4b(psi v_x + q v)^2] (exact, from small14 3.1(a)).
Leading order (s = sqrt|alpha|, ' = d/dsigma, Y = 2s^2 v''): L(v) = 2 eta v^2 - 2(2r+eta) s^2 v v'' + 6 s^4 v''^2 - 4 r s^2 v'^2;
after one IBP: int omega L = int omega(2 eta v^2 + 2 eta s^2 v'^2 + 6 s^4 v''^2) - (2r+eta) s^2 int omega'' v^2. Galerkin/FD (rel.py; omega = sin^2 cap
of length le, then 1): negative for r = 0.3 ... 0.9 (K56: only for r >~ r0(eta); positive at small r), eta = 0.05, 0.01, le = 1, 5, 20 (e.g. r = 0.3: -0.25, -0.21, -0.18). So small12 2.3
("compact weights never admissible for beta > 0") persists for alpha < 0; the cross NEC is indispensable.
### 5.2 J-constant reduction [VERIFIED edge.py, residual 0]
For psi = 1 + eps(j(u)/2 + g(u)E + b(u)/E) + eps^2 f (J^(1) = j' =: J0 constant in x, A = g', B = b'):
**[d_u(psi^(1-k) e^(-sigma e) J) - psi^(1-k) e^(-sigma e) M_uu]_(eps^2) = (1-k)J0^2/2 + (4 - 2r - 2sigma - k) J0 h + m_r(A^2E^2 + B^2E^-2) + 12AB**, h = AE + B/E.
At sigma = 3/2, k = 1 - eta: eta J0^2/2 + kappa1 J0 h + m_r(...) + 12AB, pointwise, no weight derivative. On an edge region of sigma-length D
(omega = min(d/s, 1), d = distance to the vanishing point) the Gram matrix in (J0, a, b) is PD with half of each diagonal to spare iff
D >= D*(r, eta): D*/s = 3.25, 14.75, 46.75 (r = 1/4; eta = 0.1, 0.03, 0.01); 31.75, 121.25, 377.75 (r = 1/2); 325.75 (r = 0.7, eta = 0.1)
(w4.py, numerical); D* ~ kappa1^2/(eta m_r) -> inf as r -> 3/4 (hand: the J0-b coupling needs D >~ 2 kappa1^2/(eta m_r)). For r > 3/4 the a-a
entry m_r I_+ is negative: sec. 1 again.
### 5.3 Lemma E_- (hand sketch)
Region Omega = {d <= D}, D >= D* + l_theta, rho := omega psi^(1-k) chi (sigma-measure; increasing in d up to e^(O(kappa0 D))), cap omega = (d/l0)^2 omega1 with l0 >= s.
(a) Decompose v = p + z, p = J_bar/2 + h, J_bar := J(D), h = a e^(-d/s) + b e^((d-D)/s) matching v at d = 0, D; z(0) = z(D) = 0 and 2z - 2s^2 z'' = g := (J - J_bar) - J_err,
   |J_err| <= C(kappa0 + m0 + d0)(|v| + s|v'| ) (Y = 2|alpha|(v'' - 5qv' + mv), sec. 1 notation).
(b) int rho L(p) >= N_p/2, N_p := eta J_bar^2 I_0 + m_r(a^2 I_+ + b^2 I_-) (5.2, half-diagonal margin).
(c) Cross terms 2 int rho L(p,z) and int rho L(z): z'' = (2z - g)/(2s^2) turns every term into int rho (p, p', p'') x (z, z', g); Schur test with kernels G, s d_t G of
   the Dirichlet Green function of 2 - 2s^2 d^2 on [0, D] weighted by (rho(t)/rho(t'))^(1/2) (finite: G vanishes linearly at t' = 0, rho ~ t'^2): int rho(z^2 + s^2 z'^2) <= C_G int rho g^2.
   Hence int rho L(v) >= N_p/4 - (K/eta) C_G int rho g^2, K absolute.
(d) Cross NEC (small12 12.1(a), small14 13.2 (T2)): rho increasing => rho(t) f(t)^2 <= (int_Omega rho^(1/2)|J'|)^2, f = J - J_bar, and
   int_Omega rho^(1/2)|J'| <= (A_Omega N_Omega)^(1/2) + 4c (D int rho v'^2)^(1/2) + r2 (D int rho v^2)^(1/2), A_Omega := int_Omega rho psi M_uu dsigma,
   N_Omega <= (2 + 10c/3) c D/b + 4c/sqrt b + 2 kappa0 c D/sqrt b. So int rho f^2 <= 3D[A_Omega N_Omega + D(16c^2 int rho v'^2 + r2^2 int rho v^2)].
(e) Conclusion: with int rho(v^2 + s^2 v'^2) <= (C/eta)N_p + C C_G int rho g^2 and c <= c_E(r, eta, D, C_G) (all c-terms <= N_p/16, and
   (3K C_G D/eta) N_Omega <= 1/2): **A_Omega + int_Omega rho Dens >= A_Omega/2 + N_p/8 >= theta_E int_Omega rho v^2**, theta_E = theta_E(r, eta) > 0.
(f) Interface with the flat region M (IBP'd form 2eta X^2 - eta XY + (3/2)Y^2, PD): with a cutoff theta (0 near the edge, 1 from d = D - l_0 on, zone inside Omega),
   exactly (one IBP of the pump on the whole slice, no boundary terms since rho theta vanishes at the outer edge):
   Q = [int rho(1-theta) L_non + int_(theta<1 or d<=D) rho theta L_IBP - 2r s^2 int (rho theta)'' v^2] + int_(d>D) rho L_IBP =: Q_Omega + Q_M, all pointwise integrands.
   On p the bracket equals the 3x3 form of 5.2 plus 4 r s^2 rho p p'(D) = 4 r s rho(D)(b^2 + J_bar b/2) (leading order): the b^2 part has the good sign, the J_bar b part
   is absorbed by the margins once D >= 16 r^2 s/(eta m_r) (same order as D*). On z the mixed density is bounded pointwise (theta'' term <= 2b C/l_theta^2, l_theta^2 >= C b/eta).
   (rho theta)'' with theta = 1 is O(kappa0^2 + m0) rho: a c-term. [hand]
### 5.4 Ends at k = 1 - eta (hand)
X_cross at k = 1 - eta: the k-term adds 2 eta X^2 - eta XY (harmless), F1 >= (A + H + y^2)/4 unchanged. Riccati: W^2 <= 9 P_eta (H + y^2), P_eta <= 3 psi0^(2+eta)/eps.
Ft := psi0^-eta W, Pt := psi0^-eta (A + H + y^2)/4: Ft^2 <= (108/eps) psi0^2 Pt, Ft' >= Pt - eta |v0| psi0^-1 |Ft|. Pointwise: v0 = psi0 T'(0), T''' = Y/(2|alpha| psi) + O(kappa0)(|T''| + |T'|),
Gagliardo-Nirenberg on [0, l], l = sqrt|alpha|: v0^2 <= K0 Pt, K0 = 8/(eps^2 |alpha|^(3/2)) + 2/sqrt|alpha| (up to (1 + O(kappa0))). Absorption: eta^2 (108/eps) K0 <= 1/4.
With eps sqrt(beta) = epsilon fixed (not c^(1/3); X_cross's absorption only needs epsilon^2 small and c/epsilon^2 small): **eta0 = epsilon^(3/2) r^(-3/4)/59**; then end-drift kernel as anec-small-end-drift. [K56: exact constant 1/sqrt(3456) = 1/58.79; the dropped 2/sqrt|alpha| term in K0 needs epsilon^2 <= 0.028 r; K0 (Gagliardo-Nirenberg) not yet checked.]
### 5.5 Assembly
Order of choices: epsilon(r) (X_cross absorption), eta <= eta0, D >= D*(r, eta) + l_theta, then c <= c*(r) = min(c_X at k = 1 - eta, c_M(eta) (M-region remainder
O(c) <= eta/2), c_E(r, eta, D, C_G)). Steps (1)-(4) of small14 14.2 verbatim at fixed k = 1 - eta; flat by the plane theorem (anec-small-plane, every beta).
### 5.6 What is missing for a claim
5.3(c) Schur constant C_G (finite, not computed); 5.3(f) interface (hand, one IBP); 5.4 (Gagliardo-Nirenberg constant and the eta-modified X_cross chain, hand);
the end-drift kernel's hypotheses at k = 1 - eta (abstract kernel identical; inputs differ). Everything in sec. 5 is INFERENCE until AuditL2 PASS.

## 6. Main follow-up to #884: sec. 3 for beta > (3/4)|alpha| — first outer obstruction (hand; INFERENCE until AuditL2)
Requested: any psi(u,x) on R^2 with full NEC, literal A_small, generator completeness, "containing the growing mode", must leave H_phys at a u-end.
6.1 What the statement is. Under H_phys at EVERY u, X_cross (small12 sec. 12, AuditJ J15) already gives flat. So "must leave H_phys at a u-end" is the
   same as: H_phys at |u| >= U only ==> flat, i.e. a W*-type theorem at r > 3/4. Its proof needs the window step, and **the first outer obstruction is
   that window step itself** (sec. 1-2, audited K55): on locked slices Q_w = (6 - 8r) int w psi_u^2 < 0 for every weight, realised by the NEC tube.
6.2 What does hold (hand): (a) amplitude cap: on a locked patch |e| ~ 2 eps|g| E (leading order) so literal A_small caps the mode at eps|g| E <= c/6;
   (b) the mode cannot fill a half-slice: if psi_u = a(u) e^(sigma/s) on sigma >= sigma1 for u in an interval, then psi(u2) - psi(u1) = (int a) e^(sigma/s)
   + ... must stay <= psi <= psi0 e^(kappa0 sigma) with kappa0 < 1/s, so int a = 0 on every subinterval, a = 0 (leading order; the exact nonlinear version
   is not written). Hence locked patches are confined to sigma-ranges of length <= s ln(c/eps) and do not by themselves violate H_phys (which is a
   condition at slice infinity). An H_phys-everywhere member has no such patch (X_cross). A member with H_phys only at the u-ends and a patch in the
   window is not excluded by anything on record: the gap is exactly the window step, not the u-ends. **No theorem; STOP here.**
6.3 Two-sided weights (A, B and 16r A'B'): not needed to decide, and cannot help: by 5.2 the Gram entry of the one-sided edge mode (J0 = 0, B = 0) is
   m_r I_+ < 0 for r > 3/4, so the direction (0, a, 0) is negative for every weight, whatever the B-weight and the 12AB coupling.

## 7. Theorem W*_- to audit level (Main redirect after #884; supersedes 5.3; sec. 6 dropped by Main) — hand, INFERENCE until AuditL2
Units s = sqrt|alpha| = 1 (sigma-lengths in units of s), beta = r < 3/4, m := 6 - 8r > 0, k = 1 - eta (0 < eta <= 1/4), sigma_chi = 3/2,
kappa1 := eta - 2r, khat := (2c/(3r))^(1/2) (>= s|psi_x|), d0 := 38c/3 (>= |D - 2|), lam = 3 - 2r.
Right edge (left symmetric): d := sigma-distance from the point where omega vanishes; Omega := {0 <= d <= D}; omega(x) u-independent,
omega = (dist_x/l_x)^2 on the cap, 1 after it, l_x := s m_W (m_W = min psi on the window edge), so the sigma-cap length l0 <= 1 (up to e^(+-khat)).
rho := omega psi^(1-k) chi (sigma-measure), delta_rho := eta khat D + c (oscillation of ln(psi^eta chi) on Omega). Require delta_rho <= 0.01 (*).
### 7.1 Exact density, no IBP (sigma-measure; exact from small14 3.1(a), VERIFIED/AuditJ)
F_g' = int rho psi M_uu dsigma + int rho Dsig dsigma, Dsig = (1-k)D v^2 + 4b q^2 v^2 + (lam - 1 + k - sigma D) vY + sigma Y^2 - 4b(v' + qv)^2,
v' = psi v_x, Y = 2|alpha|(v'' - 5qv' + mv). Leading part L(v) = 2eta v^2 - 2(2r+eta) v v'' + 6 v''^2 - 4r v'^2 and |Dsig - L| <= eps_c |V|^2,
|V|^2 := v^2 + v'^2 + v''^2, **eps_c := eta d0 + 16c/3 + 1.5 d0(1 + 5khat + 2c/r) + (2r+eta)(5khat + 2c/r) + 6(5khat + c/r) + 12(25khat^2 + (c/r)^2) + 4r khat**
(term by term: (1-k)deltaD v^2; 4bq^2v^2 <= (8c/3)v^2; -sigma deltaD vY; (-2r-eta)vY1; sigma(2Y0Y1 + Y1^2); pump -4b(2qvv' + q^2v^2); Y0 = 2v'', |Y1| <= 2(5khat|v'| + (c/r)|v|)).
J = Dv - Y = 2v - 2v'' + J_err, J_err^2 <= eps_J |V|^2, **eps_J := 2(d0 + 2c/r)^2 + 200 khat^2**.
Splitting at d = D (one IBP of -4r v'^2 on d > D): int rho L = [int_Omega rho L + 4r rho(D) v(D) v'(D)] + int_(d>D) rho L_M + c-terms, L_M = 2eta v^2 - 2eta v v'' + 6v''^2
= 2eta X^2 - eta X Y0 + (3/2) Y0^2 >= eta(v^2 + v''^2) (pointwise). So Q_Omega(v) := int_Omega rho Dsig + 4r rho(D) v v'(D) carries the edge.
### 7.2 Proposition G (Gram positivity; exact proof)
p = J0/2 + h, h = a e^(-d) + b e^(d-D). Exactly (5.2, sigma = 3/2): L(p) = eta J0^2/2 + kappa1 J0 h + m(a^2 e^(-2d) + b^2 e^(2(d-D))) + 12 ab e^(-D), and
4r p(D) p'(D) = 4r[b^2 + J0 b/2 - J0 a e^(-D)/2 - a^2 e^(-2D)].
With I0 = int omega, I+ = int omega e^(-2d), I- = int omega e^(2(d-D)), I1+ = int omega e^(-d), I1- = int omega e^(d-D) on [0, D], l0 <= 1, D >= 3:
I0 in [D-1, D], I+ >= (e^-2 - e^(-2D))/2 >= 0.067, I- >= (1 - e^-2)/2 >= 0.432, I1+, I1- <= 1.
Claim: **int omega L(p) + 4r p p'(D) >= N_p := (eta/8) I0 J0^2 + (m/4)(a^2 I+ + b^2 I-)** whenever
**(D*)  D >= 1 + [120 (2r + eta)^2 + 149 r^2]/(eta m),   D e^(-D) <= m/142,   e^(-2D) <= m/(478 r).**
Proof (AM-GM, each line uses the stated share): kappa1 J0 a I1+ <= (eta/8) I0 J0^2 + (2 kappa1^2 I1+^2/(eta I0)) a^2 and 2kappa1^2/(eta I0) <= (m/4)(0.067) by (D*);
same for b with (m/4)(0.432); 12 ab e^(-D) I0 <= (m/4)(a^2 I+ + b^2 I-) since 12 D e^(-D) <= (m/2)(0.067 * 0.432)^(1/2); interface 2r J0 b <= (eta/16) I0 J0^2 + (16 r^2/(eta I0)) b^2
<= ... + (m/4)(0.432) b^2 by (D*); 4r a^2 e^(-2D) <= (m/8)(0.067) a^2; 2r J0 a e^(-D) <= (eta/16) I0 J0^2 + (m/16)(0.067) a^2 (implied by (D*)); 4r b^2 >= 0.
J0 share used 3eta/8 of eta/2 (leaves eta/8); a share 11m/16 of m; b share 3m/4 of m (+ the free 4r b^2); each leaves >= m/4. With rho in place of omega the same holds with I's multiplied by e^(+-delta_rho)
(slack in every share, by (*)). For r >= 3/4 the a-entry m I+ is <= 0 and no D works (sec. 1). [hand; the D* table of 5.2 is consistent: formula is conservative]
### 7.3 Green kernel and Schur constants (exact kernel, hand bounds)
z solves 2z - 2z'' = g on [0, D], z(0) = z(D) = 0: z = (1/2) int G g, G(t,t') = sinh(min) sinh(D - max)/sinh D. Bounds (D >= 3, l0 <= 1, rho ~ (t/l0)^2 on the cap):
K := (1/2) G (rho(t)/rho(t'))^(1/2) <= 0.6 e^(-|t-t'|) and K' := (1/2)|d_t G| (rho(t)/rho(t'))^(1/2) <= 1.2 e^(-|t-t'|) (cap: sinh t'/t' <= 1.18 on [0,1], cosh(D-t)/sinh D <= 2.02 e^(-t);
outside the cap the ratio is <= 1 for t' > t). Schur: **int rho z^2 <= 1.44 int rho g^2, int rho z'^2 <= 5.76 int rho g^2, int rho z''^2 <= 3.38 int rho g^2** (z'' = z - g/2),
so **int rho |Z|^2 <= C_G int rho g^2, C_G = 10.58**; and rho(D) z'(D)^2 <= 0.133 int rho g^2 (d_t G(D,t') = -sinh t'/sinh D). All times e^(delta_rho) <= 1.01.
### 7.4 Lemma E_- (full)
Decompose v = p + z on Omega: J0 := J(D); a, b fit v(0), v(D); g := (J - J0) - J_err; z as in 7.3 (exact: 2p - 2p'' = J0). Constants:
C_P := 4/eta + 32/m (int rho |P|^2 <= C_P N_p, from |P|^2 <= J0^2/2 + 8H), C_L := 6 + 2r + eta (norm of the coefficient matrix of L),
C_D := 3(2/(eta(D-1)) + 9.3/m + 60 e^(-2D)/m) (rho p(D)^2 <= C_D N_p), K_g := 42.3 C_L^2 C_P + 10.58 C_L + 8.6 r^2 C_D + 21.2 eps_c,
rhat2 := 8c khat + 2 lam c/r^(1/2) (|psi R2| bound of small14 13.2, s-units), eps_T := 3.1 D^2 (16c^2 + rhat2^2),
N_Omega := (2 + 10c/3) c D/r + 4c/r^(1/2) + 2 khat c D/r^(1/2) (bound on int_Omega psi M_xx dsigma; small14 13.2, AuditM M7; uses beta > 0 and slice NEC only).
Steps: (i) 7.2: int rho L(p) + 4r rho p p'(D) >= N_p. (ii) cross terms: 2|int rho L(p,z)| <= N_p/4 + 42.3 C_L^2 C_P int rho g^2; int rho L(z) >= -10.58 C_L int rho g^2;
4r rho p(D) z'(D) <= N_p/16 + 8.6 r^2 C_D int rho g^2; |int rho (Dsig - L)(v)| <= eps_c(2 C_P N_p + 21.2 int rho g^2). With (E1) 2 eps_c C_P <= 1/16:
Q_Omega >= (5/8) N_p - K_g int rho g^2. (iii) J_err: int rho g^2 <= 2 int rho f^2 + 2 eps_J int rho |V|^2, f := J - J0, int rho |V|^2 <= 2 C_P N_p + 21.2 int rho g^2.
(iv) cross NEC: rho nondecreasing up to e^(delta_rho) gives rho(t) f(t)^2 <= e^(delta_rho) T^2, T := int_Omega rho^(1/2)|J'| <= (A_Omega N_Omega)^(1/2) + 4c(D int rho v'^2)^(1/2)
+ rhat2 (D int rho v^2)^(1/2) (J' = psi M_ux - R1 v' - psi R2 v, |R1| = |4bm| <= 4c, |psi M_ux| <= (psi M_uu psi M_xx)^(1/2)), so
int rho f^2 <= 3.1 D A_Omega N_Omega + eps_T int rho |V|^2. (v) With (E2) 42.4 eps_J <= 1/2 and (E3) 85 eps_T <= 1/2:
int rho g^2 <= 25 D A_Omega N_Omega + 16(eps_J + eps_T) C_P N_p. (vi) With (E4) 16 K_g (eps_J + eps_T) C_P <= 1/8 and (E5) 25 K_g D N_Omega <= 1/2:
**A_Omega + Q_Omega >= A_Omega/2 + N_p/2 >= theta_E int_Omega rho v^2, theta_E := 1/(6 C_P)** (since int rho v^2 <= 3 C_P N_p + A_Omega under (E4), (E5)).
### 7.5 Flat region and window assembly
M (W flat, omega = 1, d > D): int rho L_M >= eta int rho(v^2 + v''^2); its c-terms (as 7.1, plus 4r rho' v v' with |rho'| <= (eta khat + c) rho and int rho v'^2 <= int rho(v^2 + v''^2) + c-terms)
are <= eta/2 of it under **(M1) 2 eps_c + 4r(eta khat + c) <= eta/4**. Core I and transition Tr: X_cross's chain (small12 12.1-12.2, AuditJ J15) at k = 1 - eta; the k-shift adds
2eta X^2 - eta XY (absorbed by its Y^2 term). Ends: 5.4 (eta <= eta0 = epsilon^(3/2) r^(-3/4)/59). Steps (1)-(4) of small14 14.2 at fixed k = 1 - eta; flat by anec-small-plane.
### 7.6 Theorem W*_- (statement)
Let alpha < 0, 0 < beta < (3/4)|alpha|, r := beta/|alpha|. Let psi in C^4(R^2), psi > 0, g = psi(u,x)^-2 (-2du dv + dx^2 + dy^2) on R^4, with
(H1) NEC of S_cl for T_anom(alpha, beta): the full 2x2 block M (M_uu, M_ux, M_xx) is positive semidefinite everywhere;
(H2) literal A_small(c): |alpha||R| <= c and |beta||lam_i| <= c for every real Ricci eigenvalue, everywhere;
(H3) A_complete (every null geodesic affinely complete; used: generator completeness int psi(u,x0)^-2 du = inf at both ends, and tilted lines for the static step);
(H4) H_phys(gamma0) for |u| >= U only (growth <= C e^(gamma0|sigma|) of psi_u, psi_uu and two sigma-derivatives, locally uniform in u), gamma0 = eps/4;
(H5) c <= c*(r) := the largest c meeting (*), (D*) [via D], (E1)-(E5), (M1), and X_cross's four absorption conditions at k = 1 - eta, after choosing
     epsilon(r) (X_cross absorption), eta := min(1/4, eta0), D := the least D satisfying (D*).
Then psi is constant (flat).
**Explicitness**: (*), (D*), (E1)-(E5), (M1) are explicit in (c, r, eta, D). NOT explicit: X_cross's absorption constants (C1 ~ 50, C3 ~ 200 numeric reverse-Hardy values; kappa, CA, CR, rz
only O(.) in small12 12.2), hence epsilon(r) and the core part of c*. This is an imported gap, not a failed inequality. Example of the explicit part: r = 1/4, eta = 0.1: m = 4, D ~ 132, C_P = 48,
K_g ~ 1.3e5, (E5) gives c <~ 1e-12.
### 7.7 Level
Exact: 7.1 density (from audited 3.1(a)), 7.2's L(p) (VERIFIED 5.2). Hand: 7.2-7.5 bounds (each a stated AM-GM/Cauchy-Schwarz/Schur step). Not done: the glued
X_cross core at k = 1 - eta (transplant of small12 12 + small14 12.1; plausible, unwritten), explicit X_cross constants. No Lean.
### 7.8 Audit record (AuditL2 K57) and fixes
K57: 7.1-7.5 PASS by hand. AuditL2 re-derived the constants: 119.4 under 120, 148.1 under 149, m/141.1 under m/142, 477.6 under 478, Schur 1.44 / 5.76, C_G = 10.58 (3.38 conservative, tight 2.89),
C_P, C_D, C_L and the chain to theta_E = 1/(6C_P). Fixes: (a) I+ bound: (e^-2 - e^(-2D))/2 is only 0.0664 at D = 3; the cap contributes int_0^1 d^2 e^(-2d) = 0.081, so
**I+ >= 0.147** (the 0.067 used in 7.2 is therefore valid with margin). (b) Notation: in secs. 7.0-7.6 the symbol m in Gram/AM-GM expressions means **m_r := 6 - 8r**; the curvature
psi psi_xx (small14 m, entering Y, R1 = 4b m) is written m_c there (|m_c| <= c/beta). Not audited: N_Omega (imported from small14 13.2 / AuditM M7) and the X_cross core at k = 1 - eta.
**Status: Theorem W*_- is CONDITIONAL on the glued X_cross core at k = 1 - eta (imported, not written, constants only O(.)); every other step PASS (K55-K57).**

## 8. Task #886 (UEND-CORE): the core at k = 1 - eta WITHOUT reverse Hardy or cross NEC — W*_- made unconditional (hand; INFERENCE until AuditL2)
K57 nits: fixed in 7.8 (I+ >= 0.147 with the cap; m_r := 6 - 8r vs curvature m_c).
### 8.0 Verdict
No step fails. The X_cross absorption (reverse Hardy + window TV + cross NEC) is NOT needed in the core once k = 1 - eta with eta > 0: the k-shift gives a direct
eta||v||^2 term that absorbs every ||v||^2 remainder, while the end drift only needs the eta-INDEPENDENT part H + ||Y||^2 of the coercivity. The two requirements are
compatible: **16 r eps^2 <= eta <= eta0 = eps/44.4 (x e^(-eps l/2))**, nonempty for eps <= 1/(711 r). The imported X_cross core of 7.5/7.6 is replaced by 8.2; the
cross NEC is used only at the coordinate edges (Lemma E_-, 7.4).
### 8.1 Exact core density (sigma-weights)
Weight w = psi^-k chi W(sigma) (W = e^(-eps f(|sigma|)), core f = |sigma|, transition f'' = -1/l_t). With sigma_u = -T, T := int_0^sigma v/psi dsigma (T' = v/psi exactly),
F = int W psi^(2-k) chi J dsigma, rho := W psi^(1-k) chi, Ttil := psi T:
  F' = int rho psi M_uu + int rho Dsig - int W' psi^(2-k) chi T J dsigma     (exact; Dsig as 7.1; small12 9.2 decomposition, VERIFIED/AuditJ).
Leading order (s = 1): with J = 2 Ttil' - Y0 - 2q Ttil + J_err (Ttil' = v + q Ttil), -int W' Ttil (2Ttil' - Y0) = int W'' Ttil^2 + int W' Ttil Y0 (T(0) = 0, the kink carries Ttil(0)^2 = 0).
  X-part >= (1 - 2khat/eps) H, H := int W'' psi^(1-k)chi Ttil^2 >= eps^2 int rho Ttil^2 on the core (W'' >= eps^2 f'^2 W >= 0 on I u Tr);
  |Y-part| <= H^(1/2) ||Y|| (Cauchy-Schwarz, eps^2 f'^2 W <= W''); |J_err part| <= H^(1/2) (2 eps_J)^(1/2)(||v|| + ||Y||), ||f||^2 := int rho f^2.
Pump: one IBP on the core/transition/flat part (d > D): -4r int rho v'^2 = 4r int rho v v'' - 2r int rho'' v^2 + [edge terms of 7.1]; rho'' = W''-part + psi-part, and
  -2r int rho'' v^2 >= -2r(eps^2 + eps/l_t + 3 eps khat + 3 khat^2 + 3c)||v||^2 (the kink of W contributes +4r eps v(0)^2 >= 0).
Pointwise remainder |Dsig - L| <= eps_c |V|^2 (7.1) and int rho v'^2 <= int rho(v^2 + v''^2) for eps <= 1/4 (|rho'| <= 2 eps rho).
### 8.2 Core lemma (explicit)
Under (C1) 2r(2eps^2 + 3 eps khat + 3 khat^2 + 3c) <= eta/4 (with l_t := 1/eps), (C2) 2 eps_c + 16 eps_J <= eta/4, (C3) 2 khat/eps <= 1/8, eta <= 1/4:
  **Q_mid := F' - int rho psi M_uu (core, transition, flat part) >= (eta/2)||v||^2 + 0.8||Y||^2 + H/4.**
Proof: pointwise form 2eta v^2 - eta v Y0 + (3/2)Y0^2 >= eta v^2 + 1.4 Y0^2 (eta <= 0.4); H^(1/2)||Y|| <= H/2 + ||Y||^2/2; H^(1/2)(2eps_J)^(1/2)(||v|| + ||Y||) <= H/8 + 16 eps_J(||v||^2 + ||Y||^2);
remainders by (C1)-(C3). [hand]
### 8.3 Ends (normalised, k = 1 - eta; replaces 5.4)
End functional: W = e^(-eps|sigma|) on R (H_phys at |u| >= U makes it finite and differentiable; boundary terms vanish for eps > 2 gamma0 + 3 khat), Q >= Q_mid bound of 8.2.
(a) F^2 <= (137/eps) psi0^(2+eta) Q (normalised units, psi ~ psi0 on the weight's effective support): F = int rho psi (2v - Y + J_err).
    2 int rho v = -2 int rho' Ttil - 2 int rho q Ttil, |rho'| <= (eps + 2khat) rho, int rho <= 2.1/eps, H >= eps^2 int rho Ttil^2: |2 int rho v| <= 2(1 + 3khat/eps)(2.1/eps)^(1/2) H^(1/2);
    |int rho Y| <= (2.1/eps)^(1/2)||Y||. So (main part)^2 <= (2.1/eps)(2.2 H^(1/2) + ||Y||)^2 <= (2.1/eps) 2(4.84 H + ||Y||^2) <= (64/eps) P, P := (H + ||Y||^2)/4 <= Q.
    J_err part: <= (d0 + 2c/r)(2.1/eps)^(1/2)||v||, ||v||^2 <= (2/eta)Q, so its square is <= (4.2/(eps eta))(d0 + 2c/r)^2 Q <= (4.2/eps)Q under (C4) (d0 + 2c/r)^2 <= eta.
    Total F^2 <= 2(64/eps)Q + 2(4.2/eps)Q <= (137/eps)Q; use K := 137/eps (8.3(c) constant 44.4 -> 45.6: eta0 = eps e^(-eps l/2)/(45.6(1 + C_T)^(1/2)); 8.4 choice eta = eps/50 still valid). [hand]
(b) v0^2 <= K0 Q, K0 := (1 + C_T) e^(eps l) max(8A/(l^3 eps^2), (5/8) B l^3), from the Peano/Gagliardo-Nirenberg bound on [0, l] for f = T (f' = v/psi):
    **f'(0)^2 <= 2A l^-3 int_0^l f^2 + 2B l^3 int_0^l f'''^2, A = 192, B = 52/3465** [VERIFIED /tmp/uend/gn.py: Riesz representer a of f -> f'(0) on quadratics,
    Peano kernel K(t) = -(1/2) int_t^1 a(x)(x-t)^2 dx; representation checked exactly on x^3, x^4, sin x; A = int a^2, B = int K^2], and
    T''' = (Y/2 + 5qv' - m_c v)/psi - 2qT'' - (q^2 + m_c)T' (no third derivative of psi enters); the lower-order terms give the factor (1 + C_T), C_T <= 20 khat l (hand).
    Optimal l^3 = (64A/(5B))^(1/2)/eps = 404.7/eps: **K0 = 3.80 (1 + C_T) e^(eps l)/eps**.
(c) Drift absorption (kernel anec-small-end-drift, theta = 1, verbatim with k -> eta): 4 eta^2 (137/eps) K0 <= 1, i.e.
    **eta <= eta0 := eps e^(-eps l/2) / (2 (137 * 3.80 (1 + C_T))^(1/2)) = eps e^(-eps l/2)/(45.6 (1 + C_T)^(1/2))**. (This replaces 5.4's eps^(3/2) bound, which used H only through
    the ||Y|| part with l = 1; K57-noted 1/58.79 is superseded.)
### 8.4 Choices and c* (explicit)
eps := 1/1000 (s-units; any eps <= 1/(711 r) works), l = 74 (eps l = 0.074), eta := eps/50 = 2e-5 (in [16 r eps^2, eta0] for every r < 3/4, C_T <= 0.01),
D := least D with (D*) of 7.2 at this eta, l_x := s m_W. c*(r) := the largest c with (*), (D*)-dependent (E1)-(E5) (7.4), (M1) (7.5), (C1)-(C4), and
eps > 2 gamma0 + 3 khat, gamma0 := eps/4. Every condition is an explicit inequality in (c, r); e.g. r = 1/4: D ~ 2.4e6, C_P ~ 2e5, K_g ~ 5e8, (E5) gives c <~ 1e-23.
### 8.5 Theorem W*_- (unconditional at hand level)
alpha < 0, 0 < beta < (3/4)|alpha|; psi in C^4(R^2), psi > 0; (H1) full 2x2 NEC block; (H2) literal A_small(c); (H3) A_complete; (H4) H_phys(eps/4) for |u| >= U only;
(H5) c <= c*(r) of 8.4. Then psi is constant. Proof: small14 14.2 steps (1)-(4) at fixed k = 1 - eta with: ends 8.3 + anec-small-end-drift; window = glued weight
(core/transition 8.2, flat region 7.5, edges Lemma E_- 7.4), F_g nondecreasing, positive form >= min(eta/2, theta_E) int rho v^2; static step anec-small-plane.
### 8.6 Level / open
Exact: 8.3(b) constants A, B (sympy). Hand: 8.1-8.4. Not checked by anyone: C_T <= 20 khat l (lower-order T''', T'' absorption on [0, l]); the H_phys boundary-term
condition. Everything in sec. 8 is INFERENCE until AuditL2.
### 8.7 Audit record (AuditL2 K58) and correction — I agree
K58: 8.1, 8.2, 8.3(b) PASS (A = 192, B = 52/3465 reproduced in an independent basis, representer a = -180x^2 + 192x - 36; T''' formula PASS with m_c = psi psi_xx).
**ERROR (fixed here): v0^2 is bounded by the SUM 8A e^(eps l)/(l^3 eps^2) + (5/8)B l^3, not the max.** Corrected constants (supersede 8.3(b)-(c), 8.4):
**K0 = 7.59 (1 + C_T) e^(eps l)/eps; eta0 = eps e^(-eps l/2)/(62.8 (1 + C_T)^(1/2)); compatibility 16 r eps^2 <= eta0 needs eps <= 1/(1005 r).**
Choices: eps = 1e-3 (<= 1/(1005 r) for every r < 3/4 since 1005 * 0.75 < 1000? NO: 1/(1005*0.75) = 1.327e-3 >= 1e-3, OK), **eta := eps/70 = 1.43e-5**
(eta0 = 1e-3 * 0.964/(62.8 * 1.005) = 1.53e-5 >= eta; 16 r eps^2 <= 1.2e-5 <= eta). Example (not load-bearing): (D*) at r = 1/4 with eta = 1.43e-5 gives D ~ 6.9e5
(K58: 4.9e5 at the old eta = 2e-5; my 2.4e6 was wrong). Still unchecked: C_T <= 20 khat l, the H_phys boundary-term condition.
### 8.8 Task #887 (UEND-CLOSE): the two remaining inputs (hand; INFERENCE until AuditL2)
K58 fix applied in 8.7 (K0 = sum; eta0 = eps/62.8 x e^(-eps l/2)/(1 + C_T)^(1/2); eta := eps/70 = 1.43e-5 at eps = 1e-3).
(a) **C_T: replaced by an explicit condition (C5); result (1 + C_T) <= 1.02.** On [0, l], f = T: f''' = Y/(2psi) + R with (exact, from v = psi T', v' = psi(qT' + T''),
   Y = 2|alpha|(v'' - 5qv' + m_c v)): **R = 4q^2 T' + 3q T'' - 2 m_c T'**, so (s-units) |R| <= 3 khat |T''| + (4khat^2 + 2c/r)|T'|, T' = v/psi, T'' = (v' - qv)/psi.
   Then int_0^l f'''^2 <= (1.01) int Y^2/(4psi^2) + 101 int R^2 and psi0^2 int_0^l R^2 <= e^(2khat l + eps l)[eps_T' ||v||^2 + 36 khat^2 ||v'||^2],
   eps_T' := 36khat^4 + 2(4khat^2 + 2c/r)^2; ||v'||^2 <= ||v||^2 + 1.1||Y||^2/4 (8.1 interpolation, v'' = Y/2 + 5qv' - m_c v); ||v||^2 <= (2/eta)Q, ||Y||^2 <= 1.25 Q.
   The extra contribution to K0 is 2B l^3 * 101 * e^(...)[ (2/eta)(eps_T' + 36khat^2) + 12.5 khat^2 ] with B l^3 = 6.07/eps; it is <= 0.01 * 7.59/eps under
   **(C5) (2/eta)(eps_T' + 36 khat^2) + 12.5 khat^2 <= 6.1e-5.** Hence K0 <= 7.59 * 1.02 e^(eps l + 2khat l)/eps, eta0 >= eps e^(-0.04)/(62.8 * 1.01) = 1.52e-5 >= eta. [hand]
   (The 1/eta in (C5) is harmless: it is multiplied by khat^2 = 2c/(3r); the drift condition 4 eta^2 K K0 <= 1 only needs K0 bounded at the chosen eta.)
(b) **Boundary terms under H_phys: cite small14 14.1(i) (AuditJ J46 PASS) and 3.5(viii) (AuditJ J2 PASS).** There, with rho = e^(-eps|sigma|) psi^k (sigma-measure) and
   H_phys(gamma0) = growth <= C e^(gamma0|sigma|) of psi_u, psi psi_ux, psi^2 psi_uxx, psi_uu, psi psi_uux, psi^2 psi_uuxx, locally uniformly in u (= v, v', v'', v_u, v_u', v_u''),
   every integrand of F, F' and every IBP boundary term is O(e^(-(eps - 2gamma0 - (5+k)kappa0)|sigma|)), so they vanish and F' = int d_u(...) by dominated convergence when
   eps > 2gamma0 + (5+k)kappa0. Our integrands are the same products (rho x quadratic forms in v, v', v'', T~ = psi T, and M_uu), with rho = W psi^(1-k) chi = W psi^eta chi:
   psi^eta <= e^(eta khat|sigma|), chi in [e^(-c/2), e^(c/2)], |T~| <= C e^((gamma0 + 2khat)|sigma|)/(gamma0 + khat) (T' = v/psi, psi/psi0 in e^(+-khat|sigma|)). So the same proof gives
   **(C6) eps > 2 gamma0 + 6 khat**; with gamma0 = eps/4 this is khat < eps/12, implied by (C3) khat <= eps/16. The glued-window limit (small14 14.2(2): sigma_c, L -> inf at
   the H_phys slices) uses 3.5(viii) verbatim. [hand on audited sources]
**c*(r)** := largest c with (*), (E1)-(E5) [7.4, at D = D*(r, eta)], (M1) [7.5], (C1)-(C5) [8.2, 8.3, 8.8], at eps = 1e-3, eta = eps/70, l = (404.7/eps)^(1/3) = 74, gamma0 = eps/4.
**Status of Theorem W*_- (8.5): every input written; audited K55-K58 except 8.3(a), 8.8 (a)-(b).** No step failed.
### 8.9 Audit record (AuditL2 K59) and final constants — I agree
K59: 8.8(a) PASS (R reproduced, residual 0; (C5) bracket <= 6.19e-5, my 6.1e-5 is conservative); 8.8(b) PASS. **8.3(a) ERROR (fixed here):** (2.1/eps) 2(4.84H + ||Y||^2) <= (64/eps)P is
false (4.2 * 4.84 = 20.3 > 16), and 2(1 + 3khat/eps) <= 2.2 needs khat <= eps/30, whereas (C3) gives eps/16 (factor 2.375). Correct: **F^2 <= (198/eps) Q**, hence
**eta0 = eps e^(-eps l/2)/(78.7 (1 + C_T)^(1/2))**. Final choices (supersede 8.4, 8.7): **eps = 8e-4, l = (404.7/eps)^(1/3) = 79.7 (eps l = 0.064), eta := eps/90 = 8.89e-6**;
check: eta0 >= 8e-4 * e^(-0.032)/(78.7 * 1.01) = 9.75e-6 >= eta >= 16 r eps^2 (<= 7.68e-6 for r < 3/4). c*(r) as in 8.8 at these values.
**Status: every input of Theorem W*_- (8.5) audited by AuditL2 (K55-K59): PASS at hand level, constants explicit. No Lean root.**

## 9. Task #888 (UEND-EQ): the equality case beta = (3/4)|alpha| — the window step FAILS already at order eps^2 (two-sided locked data)
### 9.0 Verdict
At r = 3/4 the one-sided coefficient (6 - 8r) vanishes, but the **two-sided cross term 16r A'B' = 12 A'B' of identity (c) is sign-indefinite and is realised by NEC data**:
an explicit u-periodic tube (any x-width up to ~ln(1/eps) s) satisfies the full NEC block strictly at eps^2, literal A_small and generator completeness, and every window
functional F_w (any weight, coordinate or proper-distance, any k, sigma_chi) has F_w' = -6 beta0 eps^2 cos(2u) int omega + O(eps^3). No higher order is needed.
**The W*-type theorem is therefore sharp at r < 3/4; the equality case is on the obstructed side (case (3) of the spec).** No complete member is claimed (sec. 3/6 not reopened).
### 9.1 Exact data [VERIFIED /tmp/uend/eqtube.py, sympy, residual 0; s = sqrt|alpha| = 1, E = e^(x/s)]
**psi = 1 + eps sin(u)(E - beta0/E) + eps^2 [mu(x^2/2 + 1) + 4 beta0 cos 2u + (1/4) sin^2(u)(E^2 + beta0^2 E^-2)]**, beta0 > 0, mu > 6 beta0.
- orders 0, 1 of M_uu, M_ux, psi M_xx, J vanish (J^(1) = 0: locked, A = cos u, B = -beta0 cos u, A'B'-type product g'b' = -beta0 cos^2 u <= 0);
- order 2: **M_uu = 6 beta0, M_ux = 0, psi M_xx = 2mu - 12 beta0 sin^2 u >= 2(mu - 6beta0) > 0**: strictly PD, periodic in u, so NEC holds on any bounded tube for eps <= eps0(tube);
  curvature O(eps): literal A_small(c); psi in [1/2, 2]: generators complete at both u-ends;
- window: [d_u(psi^(1-k) e^(-sigma e) J)]_(eps^2) = **-6 beta0 cos 2u** (x-independent, k- and sigma-independent), and J_(eps^2) = -3 beta0 sin 2u.
- Mutation control: at r = 3/4 + delta the same data give M_uu,2 - 6 beta0 = 4 delta(beta0^2 E^-2 + 2beta0 cos 2u + E^2) (x-dependent, nonzero): the exact cancellation is special to r = 3/4.
### 9.2 Why every edge width fails (hand on 9.1 and 7.2)
At r = 3/4 the Gram matrix of 7.2 has a-a and b-b entries m_r I+ = m_r I- = 0 and off-diagonal 6 I0 e^(-D) != 0 (with J0 = 0): indefinite for every D, so Lemma E_- has no
D*(3/4, eta). The tube realises the negative direction with M_uu,2 = 6 beta0 constant in x, so its x-width is limited only by eps E << 1: for any fixed D take eps small.
(For r < 3/4 the same ansatz needs 6beta0 + 4(r - 3/4)(beta0^2 E^-2 + E^2 + ...) > 0, which bounds the tube width by ~ (1/2) ln(beta0/|r - 3/4|): consistent with D* -> inf as r -> 3/4, 7.2.)
### 9.3 Level
9.1 exact (sympy, residual 0, mutation detected); 9.2 hand. Audit requested from AuditL2.
### 9.4 Audit record (AuditL2 K60)
K60: every exact claim of 9.1 REPRODUCED with own code (orders 0, 1 vanish; M_uu = 6b0, M_ux = 0, psi M_xx = 2mu - 12b0 sin^2 u, J_2 = -3b0 sin 2u, window integrand -6b0 cos 2u;
mutation identity at 3/4 + delta). 9.2 PASS with a wording fix (applied here): including the interface term 4r p p'(D), the (a, b) block at J0 = 0 is
[[-4r e^(-2D), 6 I0 e^(-D)], [6 I0 e^(-D), 4r]] (quadratic form a^2(-4r e^(-2D)) + 12 I0 e^(-D) ab + 4r b^2): determinant -(16 r^2 + 36 I0^2) e^(-2D) < 0, indefinite for every D.
**Status: sec. 9 audited (K60). Theorem W*_- sharp: holds for 0 < beta < (3/4)|alpha|; obstructed at beta = (3/4)|alpha| and beyond (secs. 1-2, 9).**

## 10. Task #947 (UEND-GF): growth-free W*_- via the P2-edge mechanism — closes for 0 < r < 0.145; FAILS at the record step for r >= 0.145 (THE failing inequality: 6 - 8r >= 4.84)
Inputs: p2edge-audit.md (AuditQ, Theorem P2-edge: compact Theorem-I identity G'' + J' = int Theta[psi^3 Q_kk - K psi^2 v0^2] - 2b int (Lap Theta) psi^4 v0^2 - 20b int (DTheta.Dpsi) psi^3 v0^2,
edge lemma (E), gap-flux record/restart, compact final step), gapflux-audit.md (AuditL2), growth.md 11.4 (`record_chain`, e >= 9/40). r := b/|a|, s := |a|^(1/2), t = proper distance from the disc edge.
### 10.1 Refined edge lemma (E_-) for a < 0 [hand on AuditQ's (E) proof; constant VERIFIED /tmp/uend/cd.py]
Every step of AuditQ's proof of (E) (item (2)) is sign-free in a (V4 identity, (F^2 e')' <= O(c), int P <= C_D c, third-order Green kernel <= C_D (r - t)^2, jet compactness) except the limit span,
which for a < 0 is span{1, e^(t/s), e^(-t/s)} (V''' - V'/|a| = 0). Two refinements: (i) normalise by int t^2(V^2 + lambda A) = 1 for any fixed lambda > 0 (the forcing bound int t|B| <= (int t^2 A)^(1/2)(int P)^(1/2)
<= (C_D c/lambda)^(1/2) -> 0 is unchanged); (ii) keep the sharp span constant C_D := sup_span int_0^D V^2/int_0^D t^2 V^2. Result, for every D, eps, lambda > 0 and c <= c(a, b, D, eps, lambda):
  **(E_-)  int_0^D V^2 dt <= (C_D + eps) int_0^D t^2 (V^2 + lambda A) dt,  C_D |a| = 2.1036, 2.0092, 2.00098, 2.00011 at D/s = 10, 20, 40, 80 (-> 2, the edge-decaying mode).**
(C_D = largest generalised eigenvalue of the exact 3x3 Gram pair; certified by Sylvester minors at 50 digits; agrees with AuditQ V8.)
### 10.2 Sharp near-zone balance
Near the disc edge (d <= Ds, D0 >> D so theta = 4d^2/S^2 (1 + O(D/D0)), theta'' = (8/S^2)(1 + O(D/D0))): in t-units the per-line density is
(dq = psi dt, d/dq = psi^-1 d/dt) int[6 theta psi^2 v0^2 - 2b theta_qq psi^4 v0^2] dq = psi^3 int[6 theta - 2b theta_tt] V^2 dt (psi ~ s near the edge): good (s^5/S^2) int t^2 (24 V^2 + 4A)
(the 4A from theta psi^3 Q_kk, A = s Q_kk), edge error 16 b (s^5/S^2) int V^2. By (E_-) with lambda small:
  **G'' + J' >= (kappa' - o(1)) B0,  kappa' := 6 - 4 b (C_D + eps) -> 6 - 8r**  (far-zone and O(c), O(L) errors as in P2-edge item (2), all -> 0 with 1/D, D/D0, c).
This is sharp for the method: on the locked edge-decaying mode V = e^(-t/s) (A = 0, B = 0) the exact identity int theta_tt V^2 = (4/s^2) int theta V^2 (theta vanishing at the edge) gives the edge
error 8r x (near B0) exactly, i.e. coefficient 6 - 8r — the same 6 - 8r as identity (c) (sec. 1), as it must be.
### 10.3 The record step
gap-flux (gapflux-audit.md sec. 2, superconvexity) feeds `record_chain` with e = (kappa'/2)(Delta sqrt f)^2/D_i x (Lemma T losses); at kappa' = 4.9 this is 0.2279 >= 9/40, so the
locked kernel (he : 9/40 <= e) needs **kappa' >= 4.838**. Hence:
- **0 < r < r1 := (6 - 4.84)/8 = 0.145**: choose D with 4 b C_D <= 8r + (6 - 8r - 4.84)/2, then D0, then c. Every remaining step of Theorem P2-edge is sign-free in a (items (1), (3)-(5), (8);
  item (6) is moot in P2): **growth-free W*_- holds: psi(u, x) > 0 on R^2, a < 0, 0 < b < 0.145|a|, literal A_small(c <= c0(a, b)), full 2x2 NEC block, A_complete => flat; no H_temp, no H_phys,
  no slice-end condition.** c0 existential (compactness in (E_-)), as in P2-edge (R1).
- **0.145 <= r < 3/4: THE failing inequality is the record-kernel input kappa' = 6 - 8r >= 4.84** (superconvexity e >= 9/40). Not a constants artefact beyond r = 1/4: the 1-D inputs
  h'' >= kappa' B, B = ((f^(1/2))')^2/2, h = f = v^4 are saturated by v = sigma^(2/(8 - kappa')) (exact: (v^4)'' = 2 kappa' v^2 v'^2), whose growth exponent 2/(8 - kappa') <= 1/2 iff kappa' <= 4,
  i.e. int v^-2 = inf (complete). So for **r >= 1/4** no record/restart argument that uses only (H1) can force incompleteness (intrinsic). For 0.145 <= r < 1/4 a re-tuned kernel (Q -> 1, smaller
  theta, e needed -> (kappa' - 4)-dependent) is plausible but NOT done (would need a new Lean kernel and a re-audit of gap-flux constants).
### 10.4 Level
(E_-) and 10.2: hand on AuditQ's audited (E) proof; C_D exact-numeric. 10.3: hand on gapflux-audit (AuditL2) and FORMAL record_chain. The saturation example in 10.3 is exact (one line).
Audit requested from AuditQ. Combined picture for P2, a < 0, b > 0: growth-free for r < 0.145; H_phys at the u-ends (W*_-, secs. 7-8) for r < 3/4; obstructed (window) for r >= 3/4.
### 10.5 Audit record (AuditQ, audit-N.md Q2) and corrected thresholds — I agree
Q2: (1) (E_-), (2) the near-zone balance 6 - 8r, (4) the intrinsic r >= 1/4 saturation example: PASS. (3) the sufficient result PASSES; the failure threshold is REPAIRED:
my 4.838 used gap-flux's Lemma T losses at fixed resolution; with resolution eta* -> 0 (free as c -> 0) the locked `record_chain` (e >= 9/40) accepts **kappa' > 4.73571, i.e. r < 0.158036**.
The FORMAL `anec-restart` (WTInputs, constant 49/20 hard-coded) applies verbatim only for **kappa' >= 4.9, i.e. r < 0.1375**.
**Corrected statement:** growth-free W*_- (a < 0, literal A_small(c <= c0), full NEC block, A_complete => flat): **r < 0.1375** on the FORMAL kernels as locked; **r < 0.158036** at hand level
(record_chain with eta* -> 0). THE failing inequality above that: kappa' = 6 - 8r > 4.73571 (record_chain superconvexity e >= 9/40); intrinsic for r >= 1/4 (10.3). 0.158 <= r < 1/4: open (new kernel).
Q2 notes applied: (a) the saturating profile is v = (sigma0 + sigma)^(2/(8 - kappa')) (shifted to stay positive); it is a 1-D obstruction to the record method only, not a psi(u, x) with NEC and
literal A_small, and says nothing against R1. (b) C_D certified sharp by AuditQ (Sylvester at C_D(1 +- 1e-30), /tmp/r2_946b/cd.py); 6 - 8r is weight-profile independent (theta(0) = theta'(0) = 0).
(c) For 0.1375 <= r < 0.158 the 1-D chain is gapflux-audit's hand argument feeding the FORMAL record_chain (anec-restart's hard-coded 49/20 does not apply verbatim).
