# smallgen.md — R1 for general members (no symmetry), sectors b>0 and a>0, b<-(3/2)a (task #436, Gen; auditor AuditJ)

Tags as decisions.md item 2. Notation as small16: g = psi^-2 eta on R^4, a = alpha, b = beta, e = -(a/3)R, N = eta(dpsi,dpsi),
H = eta^-1 Hess(psi), P = g^-1 Ric = 2 psi H + (R/6 - N) Id, P' = P - R/3, k any eta-null vector, d_k = k.d, div = eta-divergence,
grad = eta-gradient. NEC = E_kk >= 0 with psi E_kk = (2+2e)psi_kk - 2psi_k e_k - psi e_kk + (b/psi)|P'k|^2 (Theorem N, small16, two-party VERIFIED).
R1 = literal A_small(c) and A_complete. Physical reading: N = |d ln psi|_g^2 (g^ab = psi^2 eta^ab).

## 0. Verdict
| statement | level |
|---|---|
| **Theorem I (integrated NEC identity), every conformally flat member, every null k, every (a,b):** psi^4 E_kk = d_k B_k + div V + K psi^2 psi_k^2, **K := -6(1+e) + b((14/3)R + 80N)**, B_k = (2+2e)psi^3 psi_k - psi^4 e_k - 4b psi^3 (R/6+N) psi_k, V = 4b psi^4 psi_k grad psi_k - 12b psi^3 psi_k^2 grad psi | VERIFIED (sympy, general psi(s,u,x,y), residual 0; mutation 80 -> 79 detected) |
| reading: after integration the WHOLE pump b\|P'k\|^2 (imaginary/type IV, null-dust, type III and real-eigenvalue parts alike) is a divergence plus b((14/3)R + 80N) psi^2 psi_k^2 + 4b(R/6+N)-terms already in the line part; the boost-hidden O(1) pump of b>0 (small16 4(iv)) is a pure divergence. The conformal gradient N, which cancels pointwise (Theorem N), RETURNS after integration with coefficient 80b | hand on the identity |
| **Corollary I (decaying class), every sector:** psi - 1 compactly supported in R^4 (or psi - 1 = O(r^-p), p > 2, with derivatives to order 3, r = Euclidean norm of the chart), NEC in direction k, and K < 0 on {psi_k != 0} => psi_k == 0. Four independent null directions => flat. Sufficient: **80\|b\| sup\|N\| + 2c + (14/3)(\|b\|/\|a\|) c < 6**, or the sign condition b N <= 0 with 2c + (14/3)(\|b\|/\|a\|)c < 6. A_complete is automatic in the class (m <= psi <= M) | hand (integrate Theorem I; fluxes O(r^{2-p}) -> 0, psi^2 psi_k^2 in L^1 for p > 1) |
| second order about flat, general psi = 1 + eps h + eps^2 f (no symmetry): E^(1) = 2 d_k^2(h + a box h); with h + a box h = 0, **E^(2) = d_k^2 S - 6 h_k^2 + 4b div(h_k grad h_k)**, S = 2(f + a box f) - 4a N_h + (2b/a - 1)h^2 (= -2 lam h_k^2 + 4b\|grad h_k\|^2 + d_k^2 S). Space-time mean kills d_k^2 S and the b-divergence: h_k == 0 for bounded jets, every sector | VERIFIED (sympy, two-mode solutions for a = 2 (spacelike p) and a = -1 (timelike p), random f, residual 0; mutation 4b -> 5b detected) + hand averaging; subsumed by Theorem B (A_bdd'), recorded as the leading order of Theorem I |
| **sector b > 0 (all a), general members** | **OPEN.** Violator in the decaying class needs b((14/3)R + 80N) >= 6(1+e) on a substantial part of supp psi_k for EVERY null k, i.e. **N > 0 (d ln psi spacelike) with b N >~ 3/40 - O(c(1+b/\|a\|))**: ln psi varying on the anomaly LENGTH scale. Outside the decaying class: flux at infinity (RefD's W_D, U_d live there: extendible / null-incomplete, fluxes nonzero) |
| **sector a > 0, b < -(3/2)a, general members** | **OPEN.** Same with **N < 0 (d ln psi timelike), \|b\|\|N\| >~ 3/40 - O(c\|b\|/a)**: ln psi varying on the anomaly TIME scale. Sector condition lam < 0 plays no role in Theorem I (it entered only through the line split of small13 6.1) |
| exact obstruction, both sectors (and every other sector without symmetry) | the gradient bound **\|b\| \|d ln psi\|_g^2 <= C c** (or sign b N <= 0) is not implied pointwise by A_small (small16 sec. 3: P small allows H = (N/2psi)Id, an exactly inverted flat region); whether A_small + NEC + decay imply it globally is OPEN (heuristic: in the decaying class every inverted-flat region must be cut off by a curvature shell of physical width ~ \|d ln psi\|_g^-1, giving \|b\|N <~ c; INFERENCE, not proved; Lorentzian: no elliptic gradient estimate) |

## 1. Identities (VERIFIED, math_python; scripts /tmp/r2_436_a.py, _b.py, _c.py, _d.py, own code)
Own Christoffels of eta/p^2 for a general function p(s,u,x,y), eta = -2 ds du + dx^2 + dy^2, k = d_u (any null k by Lorentz covariance:
every term is an eta-scalar). Checked symbolically, residual 0:
(A) R = 6 psi box psi - 12N;  g^-1 Ric = 2 psi H + (R/6 - N) Id.
(B) pump in divergence form: **(b/psi)|P'k|^2 = 4b psi^3 div(psi^-2 psi_k grad psi_k) - 4b psi^2 d_k(N psi_k/psi^2) - (2/3)b psi d_k(R psi_k/psi)**
    (mutation of the N coefficient detected).
(C) line part, weight psi^3: **psi^3[(2+2e)psi_kk - 2psi_k e_k - psi e_kk] = -6(1+e) psi^2 psi_k^2 + d_k[(2+2e)psi^3 psi_k - psi^4 e_k]**.
    For weight psi^q the remainder is -2q(1+e)psi^(q-1)psi_k^2 + (q-3)psi^q psi_k e_k (hand): q = 3 is the unique power without the
    uncontrolled e_k cross term (an N-dependent weight brings psi^3 N_k psi e_k back). So the weight is forced.
(D) psi^2|P'k|^2 = 4 div(psi^4 psi_k grad psi_k) - 4 d_k(psi^3(R/6+N)psi_k) + (8/3)R psi^2 psi_k^2 + 20N psi^2 psi_k^2 - 12 psi^3 psi_k N_k;
    then psi_k N_k = eta(grad psi, grad psi_k^2), div(psi^3 grad psi) = psi^2(3N + psi box psi) = psi^2(5N + R/6): -12 psi^3 psi_k N_k =
    -12 div(psi^3 psi_k^2 grad psi) + (60N + 2R) psi^2 psi_k^2.
(E) Theorem I = Theorem N x psi^3 + (C) + b(D) + (E): checked in one piece (_d.py): residual 0; coefficient 80 -> 79 gives nonzero.
(F) second order (_b.py): psi = 1 + eps h + eps^2 f, h = sum of two plane modes with eta(p,p) = 1/a (a = 2: p spacelike; a = -1: p timelike),
    f a random quartic, k = (1/2, 1, 0, 1) (null for eta): E^(2) - d_k^2 S - N0 = 0 and N0 = -6 h_k^2 + 4b div(h_k grad h_k) exactly
    (evaluated at a rational point, 40 digits, b symbolic). Consistency: in class psi(u,x) this is small14 sec. 2's N0 = -2lam(n.V)^2 +
    (4b/a)(n_perp.V)^2 (|grad h_u|^2 = (n_perp.V)^2/a) and its x-mean -3|V|^2 = small10's <G2> (hand); and the O(eps^2) part of Theorem I
    (K -> -6, psi^2 psi_k^2 -> eps^2 h_k^2) (hand). Cross-check of a mean: <(1/psi)|P'k|^2>^(2) = 4<|grad h_k|^2> + (4/a)<h h_kk> = 0 (hand).

## 2. Corollary I (proof, hand)
Integrate Theorem I over the Euclidean ball B_r of the chart: int_{B_r} psi^4 E_kk = int_{dB_r}(B_k k.n + V.n) + int_{B_r} K psi^2 psi_k^2.
Decaying class: psi -> 1 with psi - 1 = O(r^-p), derivatives one order faster each: B_k = O(r^(-p-1)), V = O(r^(-2p-3)), so the sphere
integral is O(r^(2-p)) -> 0 (p > 2); K psi^2 psi_k^2 = O(r^(-2p-2)) is integrable (p > 1). NEC => 0 <= int K psi^2 psi_k^2; K < 0 on
{psi_k != 0} => psi_k == 0 there, i.e. everywhere. Bounds: |e| <= c/3 (A_small), |bR| = 3(|b|/|a|)|e| <= (|b|/|a|)c, so
K <= -6 + 2c + (14/3)(|b|/|a|)c + 80bN. With psi_k == 0 for k_1..k_4 spanning R^4: d psi = 0, psi == 1, flat. ANEC integral 0: MC TRUE.
Note: the class has m <= psi <= M, so every null geodesic is complete (dlambda = psi^-2 dsigma) and A_complete holds; A_small alone
bounds neither N nor its sign, so Corollary I is R1 + an explicit gradient hypothesis, NOT literal R1.
Without decay: the fluxes B_k, V are linear in psi_k (B_k) and contain b psi^4 psi_k grad psi_k (V); cut-off weights produce
d_k chi B_k terms linear in psi_k against the quadratic main term, i.e. Theorem B's hyperplane-energy situation (A_bdd': needs
|b||D psi|^2 and |b| psi |D^2 psi| frame bounds). Theorem I sharpens Theorem B's gradient condition to the eta-invariant 80|b||N|
in the decaying class only (hand; the cut-off step for bounded-geometry members was not redone).

## 3. Sector analysis (spec items)
(i) Sign of b|P'k|^2 for b > 0 (pointwise): pumps iff P'k spacelike; Lemma P (FORMAL, small16 clause A) bounds type IV only from the
    other side, f free: imaginary parts pump at O(1) pointwise (small16 4(iv)). Theorem I: integrated over the decaying class the
    pump is b int((14/3)R + 80N)psi^2 psi_k^2 modulo the line part: the imaginary/null-dust/type-III parts drop out entirely. So the
    pointwise b > 0 mechanism (RefD's) needs nonzero flux at infinity or at an edge (W_D tube walls, U_d pinch): consistent.
(ii) lam < 0 (a > 0, b < -(3/2)a): small13/small14 obstruction (Theorem G not rigid, FORMAL generator-sharp) was the line split
    D = 2 + (lam-1)e - 4bN; in Theorem I the coefficient of psi^2 psi_k^2 is -6(1+e) + b(14R/3 + 80N): lam does not appear, the
    only sector dependence is the sign of b (which sign of N is dangerous) and |b|/|a| in the O(c) term.
(iii) Theorem W extension: Theorem W's x-integration (P2, a > 0) used physical-distance weights on one slice; Theorem I integrates over
    all of R^4 with the forced weight psi^3 and the eta volume, needs no a > 0 (the 6a v_x^2 positivity of Theorem W is replaced by the
    -6(1+e) psi^2 psi_k^2 term, which is sector free), but needs decay at chart infinity, which P2 members with AdS-like/fast slice
    ends (small12 sec. 6, small14 sec. 4) do not have.
(iv) Violator search (not run): the template is a decaying lump with |b||d ln psi|_g^2 >~ 3/40 on supp psi_k for every null k while
    all real Ricci eigenvalues stay <= c/|b|, i.e. a nearly-Moebius (inverted flat) interior whose cut-off shell is curvature-small;
    the scaling argument of the verdict table (INFERENCE) says the shell then has |b|N <~ c, so no candidate exists at heuristic level.

## 4. Lean
No Lean kernel: no sector is decided by this task (both stay OPEN), and Corollary I's integration step is elementary (integral of a
nonpositive integrand >= 0 => zero); the load-bearing content is the sympy identity (sec. 1). Candidate for AuditJ: Theorem I (own
full tensor, recommended mutation: coefficient 80 or 14/3), Corollary I (hand), the forced-weight remark (C).

## 5. Dead ends / handover
- Theorem N removes N pointwise, but every integration by parts that turns the b-pump into a coercive form reintroduces N with
  coefficient 80b (weight forced to psi^3 by the e_k term). Gauge: N is Moebius-dependent; in the decaying class the gauge is fixed by
  psi -> 1, so N = |d ln psi|_g^2 is physical there.
- Adding the exact identity d_k(psi^3 N psi_k) = ... trades psi^3 psi_k N_k for psi^2 N eta(Pk,k) = 2 psi^3 N psi_kk, which is boost-
  unbounded (null dust); no improvement of 80.
- Next: (a) prove a global Lorentzian gradient estimate |b|N <= C c for decaying R1 members (would close every sector in the
  decaying class, rigid); (b) or build the nearly-Moebius lump of 3(iv) numerically and test K; (c) cut-off version of Corollary I
  for bounded-geometry members (compare Theorem B constants).

Audit: secs 0-2 AuditJ PASS #2226 (own full tensor, mutations 80->79 and 14/3->5 detected; second order with own modes). AuditJ remark:
the decaying class means decay in ALL chart directions, time included (psi -> 1 at timelike infinity).

## 6. Task #467 (SMALL-GRADB): gradient bound in the spherical class (no translation symmetry); flux
Split with SmallN (#462): O(3,1) class psi = F(sigma) is SmallN's (small16 sec. 9, Theorem Q_L |b||N| <= 12c, FORMAL anec-small-lorentz-rigid);
general members with b < 0 are SmallN's; here: spherical psi(t,r), the N > 0 sign (b > 0), flux at infinity.
### 6.0 Verdict
| statement | level |
|---|---|
| spherical reduction (any Ricci type): with p = t+r, q = t-r, lam_ang = the real Ricci eigenvalue on the spheres, m1 = R/3 - lam_ang, m2 = lam_ang - R/6: **(S1) psi psi_pq - psi_p psi_q = -m1/4; (S2) 2psi(psi_p - psi_q) + 4r psi_p psi_q = r m2**; areal radius rho = r/psi: rho_q = -D/(2psi), rho_p = (1 - rho^2 m2)/(2psi D), D := 1 + 2r psi_q/psi; kappa := 2psi_q/psi: kappa_p = -m1/(2psi^2); (ln(psi/D))_p = rR/(12 psi^2 D); N = -(D-1)(m2 + (D-1)/rho^2)/D. Only lam_ang and R enter: the boost-hidden (t,r)-block never appears | VERIFIED /tmp/r2_467_a.py (lam_ang and R formulas against the full P at a rational point; all identities symbolic, residual 0) |
| **Lemma R (ray drift)**: along a future-outgoing radial null ray from a point with kappa0 > 0, psi0^2 kappa0^2 >= 32 Lam (1 + D0) => the ray is null-INCOMPLETE (Lam bounds \|m1\|, \|R\|/6 on the ray). Mechanism (Theorem Q type): kappa drifts at rate <= Lam per affine parameter, psi ~ Phi D grows linearly while kappa > 0, 1/D satisfies (1/D)' <= -a + b/D and hits 0 at finite affine parameter | **FORMAL kernel**: `anec-small-ray-drift-w` (window form, root ray_drift_window; see 6.2 for status) + bridge VERIFIED (own sympy; AuditJ own sympy #2338); stress test VERIFIED /tmp/r2_467_b.py (adversarial m1, R: blow-up before lam1 = 4D0/(psi0^2 kappa0) for nu = 16 at D0 in {1, 1.5, 5, 50, -0.01, -0.5, -3}; nu = 0.5 survives 20 lam1: constant sharp up to O(1)) |
| **Theorem SG (spherical gradient bound)**: spherical member psi(t,r) on R^4, literal A_small(c), radial null geodesics complete (A_complete). At every NORMAL sphere (rho_q < 0 < rho_p, i.e. D > 0, untrapped) with rho^2 Lam <= 1/64, Lam := (c/\|b\|)(1 + \|b\|/(3\|a\|)): **-107 Lam <= N <= 2 rho^2 Lam^2 (<= Lam/32)**. So \|b\|\|N\| <= 107 c (1 + \|b\|/(3\|a\|)); the spacelike (b > 0 dangerous) part is O(rho^2 Lam^2) WITHOUT completeness | hand on Lemma R (FORMAL) + (S2) (sec. 6.3) |
| Corollary SG (with Theorem I): spherical members in the decaying class, NEC, A_small(c) with every sphere normal and rho^2 Lam_out <= 1/64 (Lam_out: sup of \|m1\|, \|m2\|, \|R\|/6 on the two outgoing radial rays from the point), every (a,b), c <= c_G(a,b) := 6/(80*107(1+\|b\|/(3\|a\|)) + 2 + (14/3)\|b\|/\|a\|) => flat | hand (Corollary I + Theorem SG) |
| general members | OPEN: the transverse derivative that drifts slowly along a null ray is, without symmetry, a boost-hidden component (n_k route: SmallN #462) |
| flux at infinity outside the decaying class | OPEN (sec. 6.4) |
### 6.1 Spherical reduction (VERIFIED /tmp/r2_467_a.py; AuditJ own sympy /tmp/r2_440_k.py #2338)
psi(t,r) on R^4 (smooth in t, r^2). P maps every sphere-tangent vector to lam_ang times itself: **lam_ang = 2psi psi_r/r + R/6 - N**, a real eigenvalue for every
Hawking–Ellis type of the (t,r) block. With R = 6psi box psi - 12N this gives (S1), (S2) and the identities of the 6.0 table (p = t+r, q = t-r,
r = (p-q)/2). Along the future-outgoing ray q = const with lambda the affine parameter (d lambda = psi^-2 dr; d/d lambda = 2psi^2 d_p):
r' = psi^2 = Phi^2 D^2, kappa' = -m1, (ln Phi)' = r (R/6)/D, Phi := psi/D, D = 1 + r kappa. The same holds on the past-outgoing ray (p = const) for
psi~(t,r) = psi(-t,r) (time reflection preserves A_small and A_complete), whose transverse quantity is kappa~ = -2psi_p/psi, D~ = 1 - 2r psi_p/psi.
### 6.2 Lemma R (FORMAL kernel)
Lean (proof-finder, scratch then locked): `anec-small-ray-drift`, root ray_drift_incomplete, Challenge sha f90b03ab... (AuditJ SOUND #2338), submit accepted
(propext, Classical.choice, Quot.sound), **plain verify id 237 ACCEPTED exit 0** (sol /tmp/r2_467_main.lean sha e0e5fc73). Bridge gap found afterwards (by me):
its hypotheses are required for ALL affine t >= 0, but Phi = psi/D is defined along a complete ray only if D != 0 on the whole ray, and beyond
lambda = kappa0/Lam kappa may turn negative. Fix: `anec-small-ray-drift-w`, root ray_drift_window. Identical except that every hypothesis
is required only on the window 0 <= t, Lam t <= kappa0/8. There kappa >= 7kappa0/8 and r >= 0, so D >= 1 holds for any ray that reaches the end of the window.
Challenge /tmp/r2_467_chal2.lean sha a2f77a35... (AuditJ SOUND #2381), proof /tmp/r2_467_main2.lean (sha 4bb15c5f, 221 lines), submit accepted
(propext, Classical.choice, Quot.sound), **plain verify id 240 ACCEPTED exit 0**. The old project's plain verify (237) stands, but it is NOT cited (bridge gap).
Proof (both projects): T = 4/(D0 Phi0^2 kappa0), Lam T <= kappa0/8 (from 32 Lam (1+D0) <= Phi0^2 D0^2 kappa0^2); on [0,T]: kappa >= 7kappa0/8, r >= 0, D >= 1,
r Lam <= c D (c := 8Lam/(7kappa0)), Phi >= Phi0 e^{-ct} >= (6/7)Phi0; Q = 1/D: (e^{-cs}(Q - A))' <= 0 with A = a/c, a = (9/14)Phi0^2 kappa0 <= Phi^2 kappa;
at s = T this forces A(1 - e^{-cT}) < 1/D0 while A(1 - e^{-cT}) >= (6/7) a T = (108/49)/D0: contradiction. Physical reading: r reaches +inf
(chart infinity) inside the window, so the ray is incomplete.
### 6.3 Theorem SG (hand on Lemma R and (S2); assembly NOT audited yet)
X := psi_q, Y := psi_p at a point, rho = r/psi, N = -4XY. (S2)/(2psi): **Y(1 + 2rho X) = X + rho m2/2** (equivalently X(1 - 2rho Y) = Y - rho m2/2).
Lemma R on the future-outgoing ray (kappa = 2X/psi > 0) and on the past-outgoing ray of psi~ (Y < 0): if X > 0 then X^2 < 16 Lam (1 + rho X); if Y < 0 then
Y^2 < 16 Lam (1 + rho|Y|). For rho sqrt(Lam) <= 1/8 both give |.| < 8 Lam rho + sqrt(64 Lam^2 rho^2 + 16 Lam) <= 5.13 sqrt(Lam).
Cases. (a) X > 0 > Y: the left side of (S2') is negative, so X < rho Lam/2 and |Y| <= X + rho Lam/2 <= rho Lam: 0 < N <= 2 rho^2 Lam^2.
(b) X < 0 < Y and D = 1 + 2rho X > 0 (normal sphere): the right side must be > 0, so |X| < rho Lam/2, D >= 1 - rho^2 Lam >= 63/64, and Y <= (rho Lam/2)/D:
0 < N <= 1.02 rho^2 Lam^2. (c) X, Y > 0: X < 5.13 sqrt(Lam), Y <= X + rho Lam/2 <= 5.19 sqrt(Lam): 0 > N >= -106.5 Lam. (d) X, Y < 0: symmetric (time reflection),
N >= -106.5 Lam. Hence on normal spheres with rho^2 Lam <= 1/64: -107 Lam <= N <= 2 rho^2 Lam^2. Lam may be taken as the sup of |m1|, |m2|, |R|/6 over the
two outgoing radial rays from the point (Lam_out). Completeness is used only for the timelike-gradient cases (c) and (d); the spacelike part (b > 0 danger) is
algebraic. Large or trapped spheres: not controlled (in (b) with D <= 0 a trapped sphere needs rho^2 |m2| >= 1).
Corollary SG: Corollary I needs K = -6(1+e) + b((14/3)R + 80N) < 0. With Theorem SG, 80|b||N| <= 80*107 c(1 + |b|/(3|a|)), so c <= c_G(a,b) suffices, every sector.
### 6.4 Flux at infinity (spec item 2): OPEN
Theorem I with a cut-off chi_L gives int chi_L(-K)psi^2 psi_k^2 <= -int (d_k chi_L) B_k - int grad chi_L . V. B_k contains (2+2e)psi^3 psi_k - psi^4 e_k, LINEAR in
first derivatives. After one integration by parts it is -(1/2)int (d_k^2 chi_L)(psi^4 - 1) + O(c) terms, of size L^2 sup|psi^4 - 1| on B_L. Against the main term
~ int_{B_L} psi_k^2 this closes only when int_{B_L} psi_k^2 >> L^2 sup|psi - 1|: true for bounded members with non-decaying psi_k (Theorem B's
regime, A_bdd'), false for members whose psi - 1 is bounded but psi_k decays slower than r^-2 in some directions. No better flux control found.
Dead end recorded: line-wise (d_k) flux terms cannot be absorbed by the transverse divergence V; they are the same boundary terms as in Theorem W's slice ends.
### 6.5 Audit record / handover (#467)
AuditJ: Lemma R statements SOUND #2338 (old) and #2381 (-w). Theorem SG + Corollary SG assembly PASS J30 #2412: case (a) is sharper, N <= rho^2 Lam^2; at rho = 0 the bound holds by continuity.
Kernel `anec-small-ray-drift-w` plain 240 ACCEPTED; AuditJ final source PASS (J30-J31); paranoid queued with AuditJ (#2447).
Theorem SG is therefore L-k + H (audited) in the spherical class. Still open:
(1) general members: the slowly drifting transverse quantity of Lemma R (kappa = 2psi_q/psi, driven only by real eigenvalues through (S1)) has no
    boost-free analogue without symmetry (SmallN #462, n_k route).
(2) large or trapped spheres (rho^2 Lam > 1/64 or D <= 0) in the spherical class: Lemma R still gives |psi_q|, |psi_p| < 8 Lam rho + 4 sqrt(Lam) (when applicable),
    so |N| = O(Lam^2 rho^2), not O(Lam).
(3) flux at infinity outside the decaying class (6.4).
No complete member with literal A_small and large |b||N| was found. Within the spherical class one would need trapped or large spheres (rho >~ 1/(8 sqrt Lam)).

## 7. Task #533 (SMALL-GRADC): all spheres (trapped included), flux at infinity, general members
### 7.0 Verdict
| statement | level |
|---|---|
| exact sphere algebra: with X = psi_q, Y = psi_p, D = 1 + 2rho X, D~ = 1 - 2rho Y, h = 1 - rho^2 m2: **D D~ = h, rho^2 N = (D-1)(D~-1)** (from (S2)) | VERIFIED /tmp/r2_533_a.py (sympy, residual 0) |
| **Lemma R_t (trapped case)**: future-outgoing radial ray from a point with kappa0 < 0, D0 < 0, psi0^2 kappa0^2 >= 32 Lam (1 + \|D0\|) is null-incomplete (Phi := psi/\|D\| obeys the same ODEs) | **FORMAL** `anec-small-ray-drift-tg`, root ray_drift_window_trapped_g: statement AuditJ SOUND #2546, sha 98a399b8; submit accepted with standard axioms; **plain verify id 259 ACCEPTED exit 0**; sol /tmp/r2_533_final2.lean sha fd0f6ccc, 294 lines, helper `_aux` under set_option maxHeartbeats 1000000, root verbatim. Every hypothesis carries both guards, Lam t <= \|kappa0\|/8 and r0 Lam t <= \|D0\|/8; on the guarded set a physical ray has -D >= (7/8)\|D0\|, so all hypotheses are supplied. No barrier argument is needed because r is nondecreasing. The earlier `anec-small-ray-drift-t` (plain 253, paranoid 255) has a bridge gap found by AuditJ J37: for \|D0\| <= 1/7, D can vanish inside the unguarded window. It is NOT cited |
| **Theorem SG' (spherical gradient bound, every sphere)**: spherical member psi(t,r), literal A_small(c), radial null geodesics complete. Then **-64 Lam <= N <= 65 Lam everywhere** (normal, trapped and anti-trapped spheres alike), Lam = (c/\|b\|)(1 + \|b\|/(3\|a\|)). Equivalently \|b\|\|N\| <= 65 c (1 + \|b\|/(3\|a\|)). Supersedes Theorem SG (no rho^2 Lam <= 1/64, no normal-sphere hypothesis) | hand on Lemma R (-w, FORMAL) and Lemma R_t (-tg, FORMAL), plus the exact algebra (7.1); assembly **AuditJ PASS J37**. Constant check: sup of the case (c) bound = 63.998 (VERIFIED); constrained random sampling (4e5 points with the Lemma R outcomes imposed) gives max N/Lam = 62.3 (N > 0) and max \|N\|/Lam = 63.8 (N < 0) |
| **Corollary SG'**: spherical members of the decaying class, NEC, literal A_small(c), radial completeness, every (a,b), **c <= 6/(5200(1 + \|b\|/(3\|a\|)) + 2 + (14/3)\|b\|/\|a\|)** => flat. No sphere hypotheses | hand (Corollary I + Theorem SG') |
| flux at infinity, bounded geometry (psi in [m,M], \|D^j psi\| <= C_j for j <= 3), no decay | partial: Theorem I with cut-offs gives int_{B_L} psi_k^2 = O(L^{2+eps}) for every eps > 0. Exact obstruction to rigidity: two LINEAR boundary terms, -(1/2) int (d_k^2 chi) psi^4 (gauge/mass term) and (3/2) int e (d_k^2 chi) psi^4 (scalaron flux). They are O(L^2) and vanish only when psi - const = o(r^-2) (p > 2, the decaying class). OPEN below that (7.3) | hand |
| general members, sectors b > 0 and a > 0, b < -(3/2)a | OPEN: no general gradient bound. Candidate violators with large \|b\|N are now excluded in every translation-symmetric class (small16 sec. 3), the O(3,1) class (small16 sec. 9) and the spherical class (Theorem SG'), so a violator needs no spherical and no translation symmetry |
### 7.1 Proof of Theorem SG' (hand; u := rho^2 Lam)
Lemma R (-w) on the future-outgoing ray (X > 0) and on the past-outgoing ray of psi(-t,r) (Y < 0); Lemma R_t on the same rays when X < 0, D < 0
(resp. Y > 0, D~ < 0). In ray form each gives **(D-1)^2 < 32u(1 + |D|)** (resp. (D~-1)^2 < 32u(1 + |D~|)).
(a) X > 0 > Y: D, D~ > 1, h = D D~ <= 1 + u; AM-GM D + D~ >= 2 sqrt h: rho^2 N <= (sqrt h - 1)^2 <= u, so 0 < N <= Lam (algebraic).
(b) X < 0 < Y: D, D~ < 1, rho^2 N = (1-D)(1-D~) > 0.
  (b1) D, D~ > 0 (normal): 0 < h < 1; rho^2 N <= (1 - sqrt h)^2 <= 1 - h = rho^2 m2 <= u, so N <= Lam (algebraic).
  (b2) D < 0 < D~: Lemma R_t gives 1 + |D| < 32u, rho^2 N <= 1 + |D|, so N < 32 Lam. (b3) mirror. D = 0: h = 0, so u >= 1 and N <= 1/rho^2 <= Lam.
  (b4) D, D~ < 0: rho^2 N = 1 + |D| + |D~| + h < 2 + u + 2(32u - 1), so N < 65 Lam.
(c) X, Y > 0 (N < 0): D > 1, D~ = h/D, rho^2|N| = (D-1)(D-h)/D <= delta(delta+u)/(1+delta), delta = D - 1, delta^2 < 32u(2 + delta); hence
    |N| <= g(u) Lam with sup_u g = 64 (u -> 0; g -> 33 as u -> inf). (d) X, Y < 0: mirror, |N| <= 64 Lam. Zero cases: N = 0.
### 7.2 Corollary SG' (hand): Corollary I needs K = -6(1+e) + b((14/3)R + 80N) < 0; |e| <= c/3, |bR| <= (|b|/|a|)c, 80|b||N| <= 5200 c(1+|b|/(3|a|)).
### 7.3 Flux at infinity (hand)
Integrate Theorem I against chi_L = chi(x/L) (chi = 1 on B_1, supp in B_2): kappa0 int chi psi^2 psi_k^2 <= |int (d_k chi) B_k| + |int grad chi . V|,
kappa0 := -sup K > 0. Write (2+2e)psi^3 psi_k = (1+e) d_k(psi^4)/2 and integrate the e_k terms by parts: every term is bounded by
C(L^2 + L E(2L)^{1/2} + E(2L)/L), E(L) := int_{B_L} psi_k^2. The only terms without psi_k are -(1/2) int (d_k^2 chi)(1+e) psi^4 and (3/2) int e (d_k^2 chi) psi^4
(after one more integration by parts), both O(L^2). Iterating from E <= C L^4 gives E(L) = O(L^{2+eps}). Rigidity would follow from
E(inf) < inf plus the vanishing of these linear terms. With psi^4 - const ~ M(angles) r^-p they behave like L^{2-p}: p > 2 is needed (the decaying class).
At p = 2 they converge to a finite 'mass integral' of indefinite sign. **Dead end:** the cut-off route cannot beat r^-2 decay. The missing ingredient is a
sign for the mass-like boundary term (a positive-energy statement for the linear flux of psi^4 and of the scalaron e).
### 7.4 Audit / handover
Kernels: -w (plain 240, paranoid 254 ACCEPTED: TERMINAL) and -tg (plain 259; final source + paranoid requested). Theorem SG' assembly: **AuditJ PASS J37 (#2538, #2546)**, conditional on citing -tg for (b2)-(b4). AuditJ remark: D = 0 with D~ < 0 falls under (b3), so N < 32 Lam.

## 8. Task #562 (SMALL-MASS): the r^-2 boundary mass term
### 8.0 Verdict
| statement | level |
|---|---|
| The critical mass term is a CUT-OFF ARTEFACT. With null-tube cut-offs adapted to k, chi = eta(x_perp/L) zeta(sigma/S) (k = d_sigma, x_perp = (u,y,z), S -> inf first), it vanishes for every BOUNDED psi: -(1/2) int (d_k^2 chi) psi^4 = -(1/2) S^-2 int eta zeta''(sigma/S) psi^4 = O(L^3 sup psi^4 / S). Its integrand is a total k-derivative along each complete null line, the ANEC-type cancellation int psi_kk dsigma = [psi_k]. So no sign has to be decided | hand (scaling) |
| **Corollary I\* (decay p > 0)**: \|D^j(psi - 1)\| <= C(1+r)^{-p-j} (j <= 3) for some p > 0, NEC, and sup K < 0 (e.g. 80\|b\| sup\|N\| + 2c + (14/3)(\|b\|/\|a\|)c < 6), every (a,b) => flat. Supersedes Corollary I (p > 2). A_complete is automatic | hand on Theorem I (VERIFIED, AuditJ PASS #2226) |
| **Corollary SG\***: spherical members with psi - 1 in that class (any p > 0), NEC, literal A_small(c), c <= 6/(5200(1+\|b\|/(3\|a\|)) + 2 + (14/3)\|b\|/\|a\|) => flat, every sector | hand (Corollary I* + Theorem SG', AuditJ PASS J37) |
| beyond decay (bounded geometry) | the linear part of the null flux reduces, modulo total k-derivatives of bounded functions, to psi^3 psi_k (6e - 4b(R/6 + N)): curvature times psi_k, no mass term. The remaining obstruction is the TRANSVERSE b-flux V_perp = 4b psi^4 psi_k grad_perp psi_k - 12b psi^3 psi_k^2 grad_perp psi, which is quadratic in psi_k. Tube cut-offs give: the mean of psi_k^2 over long tubes of width L is O(1/L). OPEN for members whose psi_k does not decay transversally |
### 8.1 Proof of Corollary I* (hand)
Fix a null k and coordinates (sigma, u, y, z) with k = d_sigma, eta = -2 dsigma du + dy^2 + dz^2 (Euclidean radius r ~ |(sigma, x_perp)|). Let
chi = eta(x_perp/L) zeta(sigma/S), with 0 <= eta, zeta <= 1 smooth, = 1 on the unit ball/interval and supported in the doubled ones. NEC and Theorem I give
  kappa0 int chi psi^2 psi_k^2 <= -int (d_k chi) B_k - int grad chi . V,   kappa0 := -sup K > 0.
(i) d_k chi = eta zeta'(sigma/S)/S lives on S <= |sigma| <= 2S, |x_perp| <= 2L, where r >= S. |B_k| <= C r^{-p-1} (psi_k ~ r^{-p-1}, e_k ~ r^{-p-3}), so
    |int (d_k chi) B_k| <= C S^-1 (S L^3) S^{-p-1} -> 0 as S -> inf (L fixed). No integration by parts is needed, and none of the r^-2 'mass' appears.
(ii) The sigma-part of grad chi . V is bounded the same way: S^-1 (S L^3) sup_{r>=S}|V| -> 0.
(iii) The transverse part: |grad_perp chi| <= C/L on L <= |x_perp| <= 2L, all sigma. |V| <= C r^{-2p-3}, int_R (sigma^2 + L^2)^{-(2p+3)/2} dsigma ~ L^{-2p-2}, so
    the term is <= C L^-1 L^3 L^{-2p-2} = C L^{-2p}, uniformly in S.
Let S -> inf: kappa0 int_{|x_perp|<=L} psi^2 psi_k^2 <= C L^{-2p}. Then L -> inf: psi_k == 0. Four independent null directions give d psi = 0, i.e. flat; the ANEC integral is 0.
Comparison with sec. 7.3: the Euclidean-ball cut-off differentiates chi in the k-direction on a sphere of radius ~ L, where psi^4 - 1 ~ L^-p,
giving the O(L^{2-p}) 'mass' term. A cut-off that varies along k only at distance S >> L sees psi^4 - const ~ S^-p over a volume S L^3 with weight S^-2.
### 8.2 Bounded geometry without decay (hand)
Modulo d_k of bounded functions (whose tube-end Cesaro means vanish as S -> inf): B_k == psi^3 psi_k (6e - 4b(R/6 + N)), using (2+2e)psi^3 psi_k = d_k(psi^4)/2 + 2e psi^3 psi_k
and psi^4 e_k = d_k(psi^4 e) - 4 psi^3 psi_k e. With Cauchy-Schwarz the tube ends contribute <= C L^{3/2} (T(2S)/S)^{1/2}, T(S) := int_{tube} psi_k^2, and the transverse
term <= C(T(2S)/L + (S L^3)^{1/2} T(2S)^{1/2}/L). Hence T(S) <= C S L^2, i.e. the mean of psi_k^2 over the tube is <= C/L: no rigidity without transverse decay of psi_k.
The obstruction is now quadratic: the transverse b-flux V_perp, which is the same mechanism as RefD's b > 0 scalaron walls (flux through a lateral boundary).
### 8.3 Audit
AuditJ J44 #2619: sec. 8 PASS (hand). Corollary I* (any p > 0) and Corollary SG* PASS. Sec. 8.2: the B_k reduction was re-derived; the tube estimate was read and judged plausible.
No Lean kernel needed: the abstract step is trivial and the content is scaling on the VERIFIED Theorem I. Still open: the transverse b-flux V_perp for members whose psi_k does not decay transversally.

## 9. Task #569 (SMALL-VPERP): transverse flux without decay; when sup K < 0 follows from literal A_small
### 9.0 Verdict
| statement | level |
|---|---|
| **Corollary I\*\* (scale-invariant bounded geometry)**: 0 < m <= psi <= M, \|D^j psi\| <= C(1+r)^{-j} for j = 1, 2, 3 (psi need NOT converge at infinity: angle-dependent limits psi -> Psi(x/\|x\|) and sin(log r) oscillations are allowed), NEC, sup K < 0 => flat. Contains Corollary I* | hand on Theorem I (9.1) |
| **Theorem DEC\* (R1 in that class, every sector)**: same class, literal A_small(c), **c < 3/(41 + 9\|b\|/\|a\|)**, NEC => flat (MC TRUE, rigid). sup K < 0 comes from Frame's Theorem GB (small18 sec. 7; its hypothesis n = N/psi -> 0 holds since \|D psi\| <= C/r) | hand: Corollary I** + Corollary GB (small18 7.0) |
| **Theorem GB\_inf (Frame's flow with a non-decaying end)**: m <= psi <= M, n_inf := limsup_{\|y\| -> inf} \|N/psi\| (y). Then **\|N(x)\| <= psi(x) n_inf + Lam_1 (1 - psi(x)/M)**, so \|N\| <= M n_inf + Lam_1 | hand on small18 7.1: in step (4) the escaping curve either goes to chart infinity, where \|n\| <= n_inf + o(1), or approaches G = 0, where n -> 0 |
| **exact list: when sup K < 0 follows from literal A_small(c)** (sec. 9.3) | hand bookkeeping |
| **Proposition D (zero density; genuinely non-decaying members)**: bounded geometry (m <= psi <= M, \|D^j psi\| <= C, j <= 3), NEC, sup K < 0. Then for every null k the mean of psi_k^2 over the null tubes {\|x_perp\| <= L, \|sigma\| <= S} is <= C/L + C/S, so its transverse density vanishes | hand (9.2) |
| **Corollary AP**: psi Bohr almost periodic on R^4 (with its derivatives to order 3), NEC, sup K < 0 => flat | hand: the Bohr mean of psi_k^2 equals the tube limit (uniform mean), which is 0, and an almost periodic function with mean square 0 vanishes |
| genuinely non-decaying members with zero density but psi_k != 0 (psi_k concentrated on a transverse set of density 0, e.g. near lower-dimensional surfaces, without symmetry) | **OPEN**. The transverse b-flux V_perp is bounded only through \|V\| <= C\|psi_k\|, which cannot beat a density-zero concentration. Members invariant along a 2-plane are already rigid (AuditI I15, two-variable classes) |
### 9.1 Proof of Corollary I** (hand)
Tube cut-off of sec. 8.1, S -> inf first. (i) \|B_k\| <= C(\|psi_k\| + \|e_k\| + \|psi_k\|(\|R\| + \|N\|)) <= C r^-1 with r >= S on the support of d_k chi:
\|int (d_k chi) B_k\| <= C S^-1 (S L^3) S^-1 = C L^3/S -> 0. (ii) Likewise the sigma-part of grad chi . V. (iii) Transverse part: \|V\| <= C(\|psi_k\|\|grad psi_k\| + psi_k^2\|grad psi\|),
with psi_k = O(r^-1) and grad psi_k = O(r^-2). Case int_{R^4} psi_k^2 = inf: the left side kappa0 m^2 int_{\|x_perp\| <= L} psi_k^2 -> inf as L -> inf, while
the transverse term is <= (C/L) L^3 int (sigma^2 + L^2)^{-3/2} dsigma = O(1): contradiction. Case int psi_k^2 < inf: by Cauchy-Schwarz the term is
<= (C/L)[(int_shell psi_k^2)^{1/2} (int_shell \|grad psi_k\|^2)^{1/2} + int_shell psi_k^2], int_shell \|grad psi_k\|^2 <= C L^3 int (sigma^2+L^2)^-2 dsigma = O(1),
and int_shell psi_k^2 -> 0 (tail): the term -> 0, so int psi^2 psi_k^2 = 0. Four null directions give flat.
### 9.2 Proof of Proposition D (hand)
Same cut-off; now all coefficients are bounded: tube ends <= C L^3 (no S growth), transverse term <= (C/L)(S L^3), main >= kappa0 m^2 int_tube psi_k^2.
Dividing by S L^3: mean_tube(psi_k^2) <= C/S + C/L. Cauchy-Schwarz refinement (tau(L) := limsup_S S^-1 int_tube psi_k^2 obeys tau(L) <= C L^{1/2} tau(2L)^{1/2})
gives tau(L) = O(L^{1+eps}), i.e. a density O(L^{-2+eps}) over the 3-dimensional cross-section.
### 9.3 When does sup K < 0 follow from literal A_small? (K = -6(1+e) + b((14/3)R + 80N); \|e\| <= c/3, \|bR\| <= (\|b\|/\|a\|)c)
Sufficient: **80 sup(bN) < 6 - 2c - (14/3)(\|b\|/\|a\|)c**. Only the sign b N > 0 matters (b > 0: spacelike grad psi; b < 0: timelike). It holds with c small, in these classes:
(1) one translation symmetry (spacelike, timelike or null): \|b\|\|N\| <= c(1 + \|b\|/(6\|a\|)) POINTWISE, no global hypothesis (small16 sec. 3; Frame 6.1);
(2) O(3,1) class with A_complete: \|b\|\|N\| <= 12c (small16 sec. 9, SmallN, FORMAL anec-small-lorentz-rigid);
(3) spherical class with radial completeness: -64 <= \|b\|N/(c(1+\|b\|/(3\|a\|))) <= 65 (Theorem SG', sec. 7, FORMAL kernels -w, -tg);
(4) bounded psi with n -> 0 at chart infinity (every member of Corollary I*/I**): \|b\|\|N\| <= c(1 + \|b\|/(6\|a\|)) (Frame Theorem GB, kernel anec-small-gradflow);
(5) bounded psi with a non-decaying end: \|b\|\|N\| <= c(1 + \|b\|/(6\|a\|)) + \|b\| M n_inf (Theorem GB_inf): sup K < 0 iff, additionally,
    80\|b\| M n_inf < 6 - c(82 + 18\|b\|/\|a\|), a smallness condition at infinity only (gradient at infinity in anomaly units);
(6) otherwise (psi unbounded, or no control of n at infinity): NOT implied by A_small pointwise (small16 sec. 3: H = (N/2psi)Id + hidden); no global
    member with literal A_small and large \|b\|\|N\| is known; every class above excludes one.
### 9.4 Handover / audit
New statements: Corollary I**, Theorem DEC*, Theorem GB_inf, Proposition D, Corollary AP (all hand, on audited Theorem I and Frame's GB). Audit requested.
No Lean kernel: elementary scaling, as for sec. 8 (AuditJ J44 found no kernel needed). Open: density-zero concentrations of psi_k without symmetry,
and non-decaying members whose gradient at infinity is not small in anomaly units.
Audit: secs 9.0-9.3 AuditK PASS (K2): Corollary I**, Theorem DEC*, GB_inf, Proposition D (with the tau refinement), Corollary AP (tubes are Folner for Bohr means), 9.3 list.
### 9.5 Theorem BG (bounded geometry, NO decay) — supersedes Proposition D and Corollary AP
| statement | level |
|---|---|
| **V rewrite and B_k split**: V = 2b grad(psi^4 psi_k^2) - 20b psi^3 psi_k^2 grad psi; B_k = d_k f + psi^3 psi_k kappa_c, f = psi^4(1/2 - e), kappa_c = 6e - 4b(R/6 + N) | VERIFIED /tmp/r2_569_a.py (sympy, general psi, residual 0; mutation 20 -> 19 detected) |
| **Theorem BG**: 0 < m <= psi <= M, \|D psi\|, \|D^2 psi\| bounded on R^4 (no decay, no limit at infinity), NEC, sup K < 0 => flat, every (a,b) | hand (9.6) |
| **Theorem BG\* (R1 with bounded geometry)**: the same class plus literal A_small(c) with c(82 + 18\|b\|/\|a\|) + 80\|b\| M n_inf < 6 (n_inf = limsup at infinity of \|N\|/psi; the condition is automatic when n_inf = 0) => flat (MC TRUE, rigid) | hand: Theorem BG + GB_inf (9.0) |
### 9.6 Proof of Theorem BG (hand)
Tube cut-off chi = eta(x_perp/L) zeta(sigma/S), S >= L >= 1. A(L,S) := int_{\|x_perp\|<=L, \|sigma\|<=S} psi^2 psi_k^2; a priori A(L,S) <= C1 L^3 S.
With the V rewrite, -int grad chi . V = 2b int (box chi) psi^4 psi_k^2 + 20b int psi^3 psi_k^2 eta(grad chi, grad psi). Here \|box chi\| <= C(L^-2 + (SL)^-1) and
\|grad chi\| \|grad psi\| <= C(L^-1 + S^-1): the transverse term is <= (C/L) A(2L,2S). This is the gain over 9.2: V_perp is a gradient plus psi_k^2 times a bounded
field, so no square root is lost. Ends: -int (d_k chi) d_k f = int (d_k^2 chi) f <= C L^3/S; \|int (d_k chi) psi^3 psi_k kappa_c\| <= C L^{3/2} S^{-1/2} A(2L,2S)^{1/2}
<= (C/L) A(2L,2S) + C L^4/S. NEC and Theorem I give **kappa0 A(L,S) <= (C/L) A(2L,2S) + C L^4/S**. Iterate along (2^j L, 2^j S):
A(L,S) <= sum_{j<n} P_j C (2^j L)^4/(2^j S) + P_n C1 (2^n L)^3 2^n S, P_j = prod_{i<j} C/(kappa0 2^i L) <= (C/(kappa0 L))^j 2^{-j(j-1)/2}.
The last term -> 0 as n -> inf (super-exponential decay beats 16^n), and the sum is <= C(L)/S. A(L,S) is nondecreasing in S, so A(L,S) <= C(L)/S' for every S' >= S:
A(L,S) = 0, i.e. psi_k == 0 on every tube. Four null directions give flat.
Consistency: RefD's witnesses W_D, U_d have unbounded psi (cosh profile) or are incomplete or extendible, so they lie outside the class. Theorem B (A_bdd') is the special
case with frame smallness. Corollary I* and I** are special cases (bounded psi and derivatives).
Open after 9.6: members with UNBOUNDED psi, or unbounded first or second derivatives (e.g. AdS-like slice ends, P2 members with linear growth),
and bounded members with a large gradient at infinity (80\|b\| M n_inf >= 6 - O(c)).
### 9.7 Lean kernel for Theorem BG, and unbounded geometry (Main's scope note)
**`anec-small-dyadic`** (root dyadic_rigidity; statement AuditK SOUND K9, sha 51316ffb; submit accepted, standard axioms; **plain verify id 293 ACCEPTED exit 0**;
sol /tmp/r2_569_main.lean sha 9c82ac0c, 115 lines). Clause 1: a_n <= q 2^-n a_{n+1} + eps 8^n and 0 <= a_n <= B 16^n => a_0 <= K(q) eps (K independent of B).
Clause 2: A nondecreasing, A(S) <= K/S on [L, inf) => A(L) <= 0. Certifies the dyadic step of 9.6. NOT certified: Theorem I (sympy, two parties), the tube estimates (hand,
AuditK K5). Frame's Theorem GB_bg (small18 sec. 9, AuditK K11) gives sup K < 0 for every bounded-geometry member under literal A_small, so with BG:
**R1 is TRUE (rigid, every sector) for every member with m <= psi <= M and bounded D psi, D^2 psi**, c < 18/(246 + 94|b|/|a|) (Frame's constant).
| statement | level |
|---|---|
| **Theorem BG' (no lower bound)**: 0 < psi <= M (inf psi = 0 allowed), \|D psi\|, \|D^2 psi\| bounded, NEC, sup K < 0 => flat. The proof of 9.6 never uses m: every term is written against psi^2 psi_k^2 (V rewrite: psi^4 psi_k^2 = psi^2 (psi^2 psi_k^2), psi^3 psi_k^2 grad psi = psi grad psi (psi^2 psi_k^2); ends: psi^3 psi_k kappa_c = psi kappa_c (psi^2 psi_k)), and the a-priori bound A <= C1 L^3 S needs only psi^2 psi_k^2 bounded. A_complete is automatic (psi <= M) | hand on 9.6 + FORMAL dyadic |
| **U2 (psi -> 0, proper) with bounded D psi, D^2 psi**: R1 TRUE, rigid, every sector (Theorem BG' + Frame's GB_prop(i): \|b\|\|N\| <= c(1 + \|b\|/(6\|a\|))) | hand |
| **U1 (psi -> inf)**: exact obstruction = the GAUGE FLUX of B_k, int (d_k^2 chi) psi^4/2. It is LINEAR in psi^4 and scale-invariant for power growth psi ~ sigma^gamma along null lines, and of the same order as the main term kappa0 int chi psi^2 psi_k^2 for every cut-off; it is exactly int chi(6 psi^2 psi_k^2 + 2 psi^3 psi_kk), i.e. the integration by parts of Theorem I is undone. Long tubes (S >> L) are blocked because psi grows along sigma and spoils the transverse coefficients psi^2/L^2, psi\|grad psi\|/L. A power count (S = L^beta) closes only growth gamma < 1/7 along null lines (hand estimate, not audited) | **OPEN** |
| U1 heuristic (INFERENCE, not used): if the curvature decays (\|e\|, \|De\|, \|D^2 e\|, \|P'k\| = O(r^-1), O(r^-2), O(r^-3), O(r^-1)), NEC on a complete null line forces psi'' >= -C(\|psi'\| s^-2 + psi s^-3 + ...), so psi' has limits at both ends; completeness excludes non-zero limits, and psi stays bounded along null lines: decaying-curvature U1 members (e.g. Frame's (1+\|x\|^2)^(1/4), whose concavity along null lines violates NEC at large r) are not R1 members. Members with non-decaying curvature at the anomaly scale stay OPEN | heuristic |
| U3 (bounded psi, unbounded derivatives) | BG needs \|D psi\|, \|D^2 psi\| bounded (kappa_c, f, V coefficients). Growing-frequency null plane waves are plane-symmetric (Theorem Q: rigid). General U3: **OPEN** |
Audit: Theorem BG and BG* PASS (AuditK K5). Kernel anec-small-dyadic: plain 293 and paranoid 294 ACCEPTED, final source PASS (K18): TERMINAL.
Theorem BG' and the U2 corollary PASS (K19). Open after #569: U1 (psi -> inf; gauge flux scale-invariant), general U3 (unbounded derivatives), and the
density-zero concentrations without symmetry when D psi or D^2 psi is unbounded.

## 10. Task #658 (SMALL-U1): psi -> inf, non-static, n -> 0
Scope: Pulse (#637) has static U1, Moeb (#630) has Moebius ends (n not -> 0). Here: U1 with n = N/psi -> 0, where GB_prop(iii) (small18 sec. 10, AuditK K14)
gives |b||N| <= c(1 + |b|/(6|a|)) and hence sup K < 0 for c < 3/(41 + 9|b|/|a|).
### 10.0 Verdict
| statement | level |
|---|---|
| **Proposition U1_gamma (slow power growth)**: 0 < m <= psi, psi <= C(1+r)^gamma, \|D psi\| <= C(1+r)^{gamma-1}, \|D^2 psi\| <= C(1+r)^{gamma-2} with **gamma < 1/7**, NEC, literal A_small(c), c < 3/(41 + 9\|b\|/\|a\|) => flat, every (a,b). (n = O(r^{2gamma-2}) -> 0; A_complete holds since gamma < 1/2) | hand (10.1) on Theorem I (VERIFIED, PASS), the V rewrite and B_k split (VERIFIED, PASS K5), GB_prop(iii) (PASS K14) |
| 1/7 <= gamma <= 1/2 (completeness caps gamma at 1/2 along null lines) | **OPEN**. Exact obstruction: with tube cut-offs of length S = L^beta, the transverse coefficients need beta gamma < 1 (psi^2/L^2 on tube points at distance S), and the gauge flux int (d_k^2 chi) psi^4/2 ~ L^{3 + beta(4gamma - 1)} must vanish, which needs beta > 3/(1 - 4gamma). Both hold only for gamma < 1/7. Ball and psi-level-set cut-offs reproduce the scale-invariant competition (10.2) |
| construction of a growing member with literal A_small, NEC, A_complete and ANEC < 0 | not attempted (no candidate). Heuristic (sec. 9.7 row 4): if the curvature decays, NEC + completeness keep psi bounded along null lines, so a violator needs curvature at the anomaly scale out to infinity |
### 10.1 Proof of Proposition U1_gamma (hand)
Tube chi = eta(x_perp/L) zeta(sigma/S), S = L^beta, beta > 1. Weighted mass A(L) := int_{\|x_perp\|<=L, \|sigma\|<=S} psi^2 psi_k^2 (nondecreasing in L). On the tube r <~ S,
so psi <~ S^gamma = L^{beta gamma}; on the lateral shell r >= L, so \|D psi\| <~ L^{gamma-1}. Curvature: P = 2psi H + (R/6 - N) Id = O(r^{2gamma-2}), so e, R, N, kappa_c are bounded.
(a) Transverse: -int grad chi . V = 2b int (box chi) psi^2 (psi^2 psi_k^2) + 20b int psi eta(grad chi, grad psi) (psi^2 psi_k^2) <= C(L^{2 beta gamma - 2} + L^{beta gamma + gamma - 2}) A(2L).
(b) Gauge end term: int (d_k^2 chi) f, f = psi^4(1/2 - e), <= C S^-2 (S L^3) S^{4 gamma} = C L^{mu}, mu = 3 + beta(4 gamma - 1).
(c) Curvature end term: (1/S) int_ends psi^3 \|psi_k\|\|kappa_c\| <= (1/S) A(2L)^{1/2} (S L^3 S^{4gamma})^{1/2} C <= L^{-delta'} A(2L) + C L^{mu + delta'}.
NEC and Theorem I give kappa0 A(L) <= C L^{-delta} A(2L) + C L^{mu + delta'}, with delta = min(2 - 2 beta gamma, 2 - beta gamma - gamma, delta') > 0.
Choose beta in (3/(1 - 4 gamma), 1/gamma) (non-empty iff gamma < 1/7) and delta' small, so mu + delta' < 0. A priori A(L) <= C L^p (polynomial). Iterating k times with
k delta > p gives A(L) <= C L^{p - k delta} + C L^{mu + delta'} -> 0 as L -> inf. A is nondecreasing, so A == 0, i.e. psi_k == 0 for every null k: flat.
### 10.2 Why the method stops at gamma = 1/7 (exact accounting)
For psi ~ sigma^gamma along a line, the gauge term equals int chi(6 psi^2 psi_k^2 + 2 psi^3 psi_kk): it is the main term itself after one integration by parts, with
the same scaling S^{4gamma - 1}. It is small only when the cut-off varies along k at distances where psi^4 grows slower than the tube volume (S L^3 S^{4gamma-2} vs L^3 S^{4gamma-1}),
which needs S >> L, while the transverse coefficient psi^2/L^2 needs S^gamma << L. Level-set cut-offs chi(log psi / l) make the d_k terms O(1/l)-small, but the dyadic
step l -> 2l squares the radius (A grows doubly exponentially in the index), and the B_k part linear in e_k needs |D e| bounds that A_small does not give. Dead ends recorded.
Note (AuditK K20): integrals over tube(2L, 2S) are bounded by A(2L) because S(2L) = 2^beta S >= 2S (beta > 1) and the integrand is >= 0.
### 10.3 Audit / handover
Proposition U1_gamma PASS (AuditK K20, hand). No Lean kernel: the iteration is a finite number of polynomial steps (elementary; same status as secs. 8 and 9.0).
Open for a successor: 1/7 <= gamma <= 1/2 (non-static U1 with n -> 0), or a growing member that violates ANEC (needs curvature at the anomaly scale out to infinity).
Possible route: cone-shaped tubes with transverse radius rho(sigma) ~ sigma^theta, theta > gamma, so that psi^2/rho^2 stays small. The new lateral d_k terms are
O(1/sigma) and give a source int sigma^{-2+3theta+4gamma} dsigma, convergent for 3theta + 4gamma < 1, i.e. theta in (gamma, (1-4gamma)/3) (non-empty iff gamma < 1/7):
no gain; a better weight than psi^3 is needed, and Theorem I's weight is unique (sec. 1 (C)).
