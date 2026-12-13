# audit-K.md — task #571, AUDIT-L (AuditK; successor of AuditJ #440, audit-J.md J48)
Own checks only. Scripts /tmp/r2_571_*.py (math_python). Lean scratch: src/Scratch_r2_AuditK_<x>.lean.
Split with AuditM (#573): AuditM owns GluePos, TwoVar, Corner, CornerN items (end-drift + pert-coercive paranoids, Lemma E small14 13.1-13.2,
corner3 sec 3, small17 sec 6+, corner2 sec 8+). AuditK owns Frame, Gen, Twist, Boost. Paranoids: one at a time across both auditors.

## K0. Verdict (updated as items finish)
- `anec-small-gradflow` (Frame #548, sha dd41e78d…): statement SOUND (K1); plain 274; final source PASS; **paranoid 275 accepted, exit 0, 6 kernels**. TERMINAL (K4). small18 sec 7.1 Theorem GB: PASS; sec 7.2 Theorem DEC: PASS (constant re-derived).

## K1. Frame `anec-small-gradflow` statement (#548) + small18 sec 7.1-7.2: SOUND / PASS
Text /tmp/r2_548_chal.lean sha256 dd41e78d686589fd21e08faa661e409b7a9ef184bb04e8d13254161871bcf21e; lean_check (src/Scratch_r2_AuditK_gf.lean) 0 errors, 1 sorry;
Frame's proof /tmp/r2_548_proof.lean (sha 8f8beede…) lean_check 0 errors, 0 sorry (my run).
Truth (hand): (A) beta not parallel to alpha: X with alpha.X = 1, beta.X = 0; beta = t alpha with |t| < L: any X with alpha.X = 1. (B) eta invertible:
eta(AG) = t eta(G) => AG = tG => |t| <= Lam1 < Lam, then (A) with L = Lam, alpha = eta G != 0. (C) m + Lam/p and m - Lam/p are monotone (derivatives
m' -+ Lam/p^2), giving both signs. TRUE.
Identity (1) VERIFIED by own full tensor /tmp/r2_571_a.py (Christoffels of psi^-2 eta from scratch, random rational cubic psi, rational point):
Ric = 2 Hess psi/psi + eta(box psi/psi - 3N/psi^2) residual 0; d(N/psi) = eta((P - R/6)G)/psi^2 residual 0; mutation R/6 -> R/4 detected.
Consequence used below: P - R/6 = 2 psi eta^-1 Hess psi - N Id.
Steps (hand, tried to break each): (2) dn = t dpsi with |t| >= Lam/psi^2 forces (P - R/6)G = t psi^2 G, a REAL eigenpair (G real) with |lam - R/6| >= Lam:
correct; the Lean (B) is applied with Lam1/psi^2, Lam/psi^2 (scaling). (3) the slice {dpsi(X) = 1, |dn(X)| < Lam/psi^2} is convex and the strict
conditions are open in the base point (psi C^2 suffices): locally constant choices, partition of unity, renormalise by dpsi(Y) > 0. Correct.
(4) psi(x) < M whenever G(x) != 0; T <= M - psi(x); escape lemma (Y smooth on open U); K_d compact in U; |N| <= |G|_E^2 (N = eta(dpsi,dpsi));
d-dependence of t_k harmless (the drift bound is uniform). Near a maximum the bound is sharp (1-D: Lam1 >= 2M kappa = |2 psi psi'' - N| at the max),
so the constant cannot be improved. PASS.
Numerics (own, /tmp/r2_571_b.py, _c.py): 39 random 4-D packets (1-3 Gaussians under random boosts up to rapidity 2.5, rotations, anisotropic scales,
cos modulation, negative amplitudes; 19^4 grid on [-4,4]^4; mean 15% / max 36% of points with complex P-pairs): sup|N|/Lam1 <= 0.31. The sharper
pointwise ratio |N|/(Lam1(1 - psi/M)) with M by gradient ascent: 1.019 on one packet with the 19^4-grid Lam1, but 0.853 after refining Lam1
(27^4: 30.9, 35^4: 31.9 vs 26.7 on 19^4): a grid artifact, not a violation. Control (Moebius psi = 3 + sigma/20, non-decaying): ratio 436 > 1.
Theorem DEC (7.2): -6e <= 2c, |b(14/3)R| <= (14/3)(|b|/|a|)c, 80|bN| <= 80c + (40/3)(|b|/|a|)c (Corollary GB, 1 - psi/M <= 1) => K <= -6 + c(82 + 18|b|/|a|)
< 0 iff c < 3/(41 + 9|b|/|a|); b = 0: c < 3. Corollary I hypotheses (smallgen line 13: p > 2, derivatives to order 3) match the decaying class;
A_complete from m <= psi <= M (affine parameter d lambda_g = psi^-2 d lambda_eta). PASS.
Caveat to state: Lam1 must be finite (true in the decaying class: P is continuous and -> 0 at infinity).

## K2. Gen smallgen sec. 9 (#569): PASS (hand), all items (a)-(e)
(a) Corollary I**: integrated Theorem I with chi = eta(x_perp/L) zeta(sigma/S): kappa0 m^2 int_tube psi_k^2 <= tube ends + sigma-flux + transverse flux. Class bounds
|psi_k| <= C/r, |grad psi_k| <= C/r^2, |e_k| <= C/r^3, so |B_k| <= C/r, |V| <= C/r^3; r >= cS on supp d_k chi (linear null coordinates): ends <= C L^3/S -> 0.
Transverse: (C/L) L^3 int (sigma^2+L^2)^{-3/2} dsigma = O(1). Case int psi_k^2 = inf: LHS -> inf as L -> inf, contradiction. Case finite: CS with
int_shell |grad psi_k|^2 <= C L^3 L^-3 = O(1) and the 1/L prefactor gives -> 0 (the tail o(1) is not even needed). psi_k == 0, four null k => flat. PASS.
(b) Theorem DEC*: N = O(r^-2) => n -> 0, bounded second derivatives => Lam1 < inf; GB applies; constant as K1. PASS.
(c) GB_inf: in K1 step (4) the escape bound becomes max(sup_{|y|>1/d}|n|, d^2/m) -> n_inf as d -> 0; |N(x)| <= psi(x) n_inf + Lam1(1 - psi(x)/M). PASS.
(d) Proposition D: ends <= C L^3, transverse <= (C/L) S L^3, divide by S L^3: mean <= C/S + C/L. Refinement: with |grad psi_k| bounded, CS gives
tau(L) <= C L^{1/2} tau(2L)^{1/2} + (C/L) tau(2L); a priori tau <= C L^2 makes the second term <= C tau(2L)^{1/2}, iteration gives O(L^{1+eps}). PASS.
Corollary AP: tubes with L, S -> inf are Folner for Bohr means (boundary/volume -> 0), so M(psi_k^2) = 0; psi_k a.p. (assumed with derivatives);
f >= 0 a.p. with mean 0 vanishes (relatively dense translates of a ball where f > delta). PASS.
(e) 9.3: K = -6(1+e) + (14/3)bR + 80bN, only bN > 0 hurts; item (5) threshold 80|b| M n_inf < 6 - c(82 + 18|b|/|a|) re-derived; (1)-(4) cite audited results. PASS.
K2 addendum (Main's priority questions, hand): (i) GB hypothesis under |D psi| <= C(1+r)^-1 only: |N| <= |D psi|_E^2 <= C^2(1+r)^-2 uniformly, psi >= m,
so sup_{|y|>R} |n| -> 0; Lam1 <= sup(2 psi |H| + |N|) < inf. Convergence of psi is never used (GB uses only m <= psi <= M, decay of n). HOLDS.
(ii) Flux bounds without convergence of psi: every term is a product with at least one derivative factor: (2+2e)psi^3 psi_k = O(r^-1);
psi^4 e_k, R_k = 6 psi_k box psi + 6 psi box psi_k - 24 eta(grad psi, grad psi_k) = O(r^-3); 4b psi^3(R/6+N)psi_k = O(r^-3); V = O(r^-3).
Only boundedness of psi itself (M) enters. Ends: |d_k chi| <= C/S on a set of volume C S L^3 with r >= cS: C L^3/S. Transverse (C/L) L^3 L^-2 = O(1).
No integration by parts in sigma, so the O(1) leading term psi^3 psi_k (= d_k psi^4/4, nonzero 'mass' if integrated by parts on a ball) costs only
L^3/S. Norm equivalence of the null coordinates (sigma,u,y,z) with the chart is linear. SURVIVE. Corollary I* (8.1) re-derived: ends C L^3 S^{-p-1},
transverse C L^{-2p}. PASS; Corollary I* is contained in I** (p > 0 implies the I** bounds).

## K3. Boost boost.md sec 9 (#566) Lemma LS + consequences (a)-(d): PASS
Hand: NEC on the locked identity with b < 0: |b||Mk|^2 <= -2(1+mu) psi^mu psi_k^2 (stricter for mu > -1). k = d_u + t e_perp + (t^2/2) d_s, e_perp tangent to the
level curve: psi_k = psi_u (t-free, psi_s = 0), |Mk|^2 = 4 psi t^2 (l h_perp + psi |H e_perp|^2) + O(t) => l h_perp + psi|He_perp|^2 <= 0. On {psi = 1}: F = 0,
R = -3F/a = 0, l = -N = -|grad_perp psi|^2 < 0 => h_perp >= psi|He_perp|^2/N >= 0. Sign convention checked on psi = 2 - r^2 (h_perp = -k_n|grad psi|, k_n = +1
toward {psi > 1}): so k_n <= 0. Critical point with psi = 1: l = 0, b A2 >= 0 => psi H^2 <= 0 => H = 0. (a) nondegenerate saddle mu1 > 0 > mu2: mu_i(l + psi mu_i) <= 0
gives l <= -psi mu1 < 0 and l >= psi|mu2| > 0: excluded for every psi value (degenerate saddles not covered; state it). (b) outer boundary of a bounded
component is a smooth Jordan curve (grad psi != 0), total curvature 2*pi toward the inside (Umlaufsatz) vs k_n <= 0: excluded. (c) not re-derived (plausible).
(d) own ODE /tmp/r2_571_d.py (RK4, a = 1, b = -5, mu = -1.5, kappa = 0.275 recomputed): e_th^T A2 e_th = h_th(l + psi h_th) at the first crossing:
Omega0 0.98: +1.78e-5, 1.02: +1.95e-5, 0.9: +3.7e-4, 1.1: +5.8e-4 (and 1.3, 0.7 positive): NEC fails in every run, REPRODUCED (Boost 1.8e-5 ... 7.5e-3).

## K4. `anec-small-gradflow` final source + paranoid: PASS, ACCEPTED. TERMINAL.
Challenge 35 lines = audited dd41e78d byte for byte; Main 126 lines sha 8f8beede = plain 274 solution = /tmp/r2_548_proof.lean = workspace; src/ = Main + Statements
(`import Mathlib`) + Lemmas/Init (comment); `import Mathlib` only; prefix 1-21 verbatim; statement block (Challenge 22-32) verbatim at Main 104, root once; token scan
clean (only hit: 'admit' in docstring prose); no decide. Cosmetic: the Challenge docstring stays at Main 11 and now documents helper `eta_eta`, not `gradflow`
(no logical effect). **Paranoid id 275 accepted, exit_code 0**, 6 kernels (nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron); slice 7.4 GB at start.

## K5. Gen smallgen 9.5-9.6 Theorem BG / BG* (#569 addendum): PASS (hand)
V rewrite by hand: 2b grad(psi^4 psi_k^2) = 8b psi^3 psi_k^2 grad psi + 4b psi^4 psi_k grad psi_k, so V - that = -20b psi^3 psi_k^2 grad psi. B_k split by hand:
d_k(psi^4(1/2 - e)) = 2psi^3 psi_k - 4e psi^3 psi_k - psi^4 e_k; B_k - d_k f = psi^3 psi_k(6e - 4b(R/6+N)). Both exact.
Bounds (S >= L >= 1, null coords, box = -2 d_sigma d_u + d_y^2 + d_z^2): |box chi| <= C(L^-2 + (SL)^-1) supported in tube(2L,2S); |grad chi||grad psi| <= C/L;
transverse <= (C/L) A(2L,2S) (psi >= m). Ends: int (d_k^2 chi) f <= C L^3/S (f needs only 2nd derivatives); CS + AM-GM: L^{3/2} S^{-1/2} A^{1/2} <= A/L + L^4/S.
After the split no third derivative enters any bound (Theorem I holds pointwise; chi compactly supported). kappa0 A(L,S) <= (C/L)A(2L,2S) + C L^4/S.
Iteration: P_j = (C/(kappa0 L))^j 2^{-j(j-1)/2}, P_n * C1 16^n L^3 S -> 0, sum P_j C 8^j L^4/S = C(L)/S; C, C1 independent of S. Monotonicity in S => A(L,S) = 0. PASS.
BG*: K <= -6 + c(82 + 18|b|/|a|) + 80|b| M n_inf via GB_inf (Lam1 finite from bounded Hessian). PASS.
Lean: the abstract dyadic iteration + the monotone-limit step are the load-bearing new step; a kernel is appropriate (decisions item 4) - told Gen.

## K6. Frame small18 sec 6.0 B1 flux (re-check of J36) + sec 8 (#575): B1 VERIFIED; GB_D, GB_inf, eigenvalue form PASS; Lemma MA PASS with a proof correction
- B1 corrected flux (row 86): own Euler-operator test /tmp/r2_571_e.py: F^3 Q - remainder has Euler operator 0 (e as an independent field E(q,x), both F and E
  equations; and with e = -(a/3)R, R = 6F(4F_q + 4qF_qq + F_xx) - 12(4qF_q^2 + F_x^2) derived by hand for psi = F(-2su, x)). Original sign: nonzero; mutation
  56 -> 55 detected. J36 FAIL closed. Uniqueness claim not checked.
- GB_D (hand): K_d = {y in closure D : dist(y, dD) >= d, |G| >= d} compact in U_D; outside it |n| <= max(sup_{dist<d}|n|, d^2/m_D) -> sup_dD |n| (uniform
  continuity on the compact closure). Decreasing branch: kernel (A) with alpha = -dpsi (same eigenvector contradiction), kernel (C) after t -> T - t,
  T <= psi(x) - m_D, m_D > 0 by compactness. PASS.
- GB_inf (D = balls): liminf_r sup_{|y|=r}|n| <= l_inf, M_{D_r} <= M; also valid for M = inf (bound Lam1 + psi(x) l_inf). Agrees with Gen's GB_inf (K2). PASS.
- Lemma MA: det = d_q(F_qF_xx) - d_x(F_qF_qx) exact. The claim 'w det = div + linear in second derivatives for any w(q,x,F,e,grad F)' is FALSE as written:
  own sympy /tmp/r2_571_f.py gives quadratic part -F_q w_{F_q} det (the w_{F_x} part cancels). Conclusion survives: for a target weight W use
  w = F_q^{-1} int_0^{F_q} W dF_q' (smooth), then W det = div + linear. Valid for e an independent field; if e = -(a/3)R(F) is substituted, D_q w contains
  third derivatives and the lemma is not covered. PASS with this correction.
- Eigenvalue form: psi y-independent => H has no y-row, lam_y = R/6 - N, N = 4qF_q^2 + F_x^2 (hand), so 4qF_q^2 + 15F_x^2 = N + 14F_x^2 and
  |b||N| <= c + |b||R|/6. PASS. B1 OPEN status consistent.

## K7. Pulse `anec-small-pulse` (#574) statement SOUND; pulse.md secs 1-2 PASS (hand)
Text /tmp/r2_574_chal.lean sha256 ee81ddc84c98f6881982c77ef9a4a7302e04cde67114b8630b6baa3827df3839; lean_check (src/Scratch_r2_AuditK_pulse.lean) 0 errors, 1 sorry;
proof /tmp/r2_574_proof.lean (sha 88d8f55a) 0 errors, 0 sorry (my run).
Truth (hand): (AB) column 0 => e_0 eigenvector, eigenvalue R/6 - N; symmetric => 4 real eigenvalues summing to tr P = R => |bR| <= 4c; N = R/6 - lam_t
gives K = -6 - 6e + 18bR - 80b lam_t <= -6 + 2c + 80c + 18|bR| <= -6 + 154c < 0 iff c < 3/77 (c >= 0 from |aR| <= c). (C) I(L,S) <= I(L',S') <= (C L'^2/S' + C/L')/kappa,
L' -> inf then S' >> L'^2. TRUE. Faithful: Lean P = rest-frame matrix of g^-1 Ric; static psi => eta^-1 Hess has zero t-row/column, so
P = diag(R/6 - N, 2f D^2 f + (R/6 - N)I_3) symmetric (from my K1-verified formula P = 2 psi eta^-1 Hess + (R/6 - N)Id), N = |grad f|^2.
Sec 2 (hand): static k = d_t + n: d_k = n.grad on t-independent terms, eta-divergence = spatial divergence; R^3 integration with chi(X).
|B_k| <= C/(1+r) (psi^3 psi_k), e_k, V = O(r^-3); ends (C/S)(L^2 S)(C/S) = C L^2/S; transverse (C/L) L^2 (2/L^2) = C/L. I >= 0, monotone. I == 0 => psi_k == 0
for all n => f const. Boost reduction: eta-isometry, A_small/NEC/A_complete/ANEC invariant. Luminal remark 2.4 (hand, not kernelled): P d_s = (R/6 - N) d_s,
|bR| <= (|b|/|a|)c, R^3 = (u,y,z) integration: PASS. a != 0 constant 3/(41 + 9|b|/|a|) re-derived.

## K8. Twist twist.md (#570): Lemma DT, DT1, DT2, 3.2(ii), 2.2 PASS; 3.2(i) proof GAP (conclusion survives via positivity)
- Lemma DT (hand, every clause): symmetry of psi_{,abc} in (a,c) applied to T_abc + d_c S_ab with frozen X, Y, n; null L gives eta(L, grad_w L) = 0. (a): T(X,Y,n) = 0,
  T(n,Y,X) = -phi eta(Y, grad_X L); (b): T(X,n,L) = -phi eta(X, grad_L L), T(L,n,X) = 0; (c): T(n,n,X) = phi_X - 2phi eta(n, grad_X L), T(X,n,n) = -phi eta(X, grad_n L);
  (d): T(L,n,n) = 0. All four re-derived, signs as stated. DT1: n-component of grad_L L vanishes (eta(L, grad_L L) = 0, eta(L,n) = -1), screen part from (b). PASS.
  DT2: Hessian of eps A cos(theta/delta) = -(eps A/delta^2) cos dtheta (x) dtheta + O(eps/delta); gradient congruence is twist-free. PASS.
- 3.2(i) GAP: alpha is NOT onto CP^1. v(R^4) is a real affine 3-plane H not through 0; every real 3-dim subspace of C^2 contains exactly one complex line C w0,
  and C w0 never meets H (else 0 in H). Own sympy /tmp/r2_571_g.py: alpha(x) = zeta has rank-1 linear part only at zeta = -2i, and there it is
  inconsistent: **alpha(R^4) = CP^1 \ {-2i}** (the 300 random zeta + infinity sample cannot see one point). So the compactness argument fails
  (e.g. F = 1/(zeta + 2i) is holomorphic on the image, Re F(alpha) smooth on R^4). REPAIR: CP^1 \ {p} = C (coordinate 1/(zeta - p)); psi = Re F(alpha) >= m > 0
  (or just bounded below) makes Re F a harmonic function bounded below on C => constant (Liouville for e^{-F}). Conclusion (i) holds with this proof.
  The same point affects 3.3 (h need not be smooth at p; the 'jets bounded' inference needs re-examination) - not audited.
- 3.2(ii): O(eps) NEC = 2 d_k^2(w + a box w) >= 0 along every null line; box w = 0 and w bounded => w constant on null lines => constant. PASS.
- 2.2: rests on small16 8.3 (bounded C^4 jets, b < 0 rigid), which applies to any bounded perturbative superposition directly. PASS (by citation).

## K9. Gen `anec-small-dyadic` statement (#569): SOUND
Text /tmp/r2_569_chal.lean sha256 51316ffb8fcc75bf4c2c290d3264d124298559263720756aa023d1f90639c142; lean_check (src/Scratch_r2_AuditK_dy.lean) 0 errors, 1 sorry.
Truth (hand): Clause 1: b_n = a_n/16^n obeys b_n <= 16q 2^-n b_{n+1} + eps 2^-n; for 2^n >= 32q, b_n <= b_{n+1}/2 + eps, b <= B gives b_{n0} <= 2eps
(B drops out in the limit), then n0 backward steps with q-only constants. Clause 2: A L <= A S <= K/S, S -> inf (either sign of K). TRUE.
Bridge (K5): scale n of kappa0 A <= (C/L)A(2L,2S) + C L^4/S gives q = C/(kappa0 L), eps = C L^4/(kappa0 S) (8^n from (2^n L)^4/(2^n S)), B = C1 L^3 S (16^n);
S >= L >= 1 preserved along the dyadic scales; Clause 2 applied to S -> A(L,S) for each base S >= L. Faithful.

## K10. `anec-small-pulse` final source + paranoid: PASS, ACCEPTED. TERMINAL.
Challenge 49 lines = audited ee81ddc8; Main 135 lines sha 88d8f55a = plain 281 solution = /tmp/r2_574_proof.lean = workspace; standard src/ layout; `import Mathlib`
only; lines 1-45 (module doc, ClauseAB, ClauseC defs) verbatim; statement at Main 133 verbatim with `:= by sorry` -> `:= ⟨clauseAB, clauseC⟩`; token scan clean.
**Paranoid id 282 accepted, exit_code 0**, 6 kernels; slice 8.1 GB at start.

## K11. Frame `anec-small-gradflow-bg` statement (#588): SOUND; small18 sec 9.1 Theorem GB_bg PASS (hand) with one constant fix; R1_bg constant PASS
Text /tmp/r2_588_chal.lean sha256 0b0806480107f9220f02f0690aafa017652689206c478b9cfedc98f6a526705e; lean_check (src/Scratch_r2_AuditK_fc.lean) 0 errors, 1 sorry; proof
/tmp/r2_588_proof.lean (sha 956c6908) 0 errors 0 sorry (my run). Truth (hand): t0 = projection; |t0| < L: X = alpha; |t0| >= L: |r| > eps|alpha| by hypothesis,
X = alpha/|alpha| - (t0|alpha|/|r|^2) r, beta.X = 0, |X|^2 = 1 + t0^2|alpha|^2/|r|^2 <= (1 + K/eps)^2 (|t0| <= K). TRUE.
Bridge: (1) sigma_min <= |Bv|, |det B| <= |Bv||B|^3, |det| = prod|lam_i| => some |lam - t| <= (|Bv||B|^3)^{1/4}; |Re lam_A| <= Lam_2/psi^2. FIX: the Lean hypothesis
needs |beta - t alpha| > eps|alpha| for EVERY |t| >= L, not only for the projection t0; for such t, |beta - t alpha| <= eps|alpha| implies |t| <= K_A + eps, so |B| <= 2K_A + eps:
choose eps with (eps(2K_A + eps)^3)^{1/4} < delta/(2M^2) (the text uses (2K_A)^3, valid only for t = t0). (2) L = (Lam_2 + delta)/psi^2 > Lam_2/psi^2 + delta/(2M^2).
(3) convex open set (norm < linear), partition of unity. (4) |n| >= n_* along gamma by kernel (C); |G|_E^2 >= |N| >= m n_*; speed bounded; T <= M - psi(x0)
=> gamma -> x*; G(x*) != 0 contradicts the escape lemma; G(x*) = 0 gives n(x*) = 0 < n_*: contradiction. PASS. P bounded <= |D psi|, |D^2 psi| bounded.
A_small: at most one complex pair (Hawking-Ellis types), Re = (R - mu2 - mu3)/2 => Lam_2 <= c/|b| + |R|/3; K <= -6 + 82c + (94/3)(|b|/|a|)c < 0 iff c < 18/(246 + 94|b|/|a|). PASS.
Numerics own /tmp/r2_571_h.py: 25 random periodic members (14^4 torus grid): sup|N|/Lam_2 <= 0.217; pointwise |N|/(Lam_2(1 - psi/M)) <= 0.993 (grid Lam_2, i.e. an
overestimate of the ratio; bound sharp at maxima): no violation.

## K12. `anec-small-gradflow-bg` final source + paranoid: PASS, ACCEPTED. TERMINAL.
Challenge 20 lines = audited 0b080648; Main 95 lines sha 956c6908 = plain 284 solution = /tmp/r2_588_proof.lean = workspace; standard src/; `import Mathlib` only;
prefix 1-7 verbatim; docstring + statement verbatim at Main 15-24 (root at 19), root once; token scan clean. **Paranoid id 285 accepted, exit_code 0**, 6 kernels.

## K13. Twist `anec-robinson-rigid` statement (#599): SOUND; twist.md sec 6.1 Theorem R PASS; K8 fixes accepted
Text /tmp/r2_599_chal.lean sha256 fa8fb3fd3f9e41ed065ba918dfa50bcad807eed3171b6eb26edc42f1f48d11bf; lean_check (src/Scratch_r2_AuditK_rob.lean) 0 errors, 1 sorry;
proof /tmp/r2_599_proof.lean (sha a8411f8c) 0 errors, 0 sorry (my run). Truth: (1) 2Hkk = lim(2q_n + A_n/(n+1)^2) >= 0. (2) fix z, d; if G'(z)d != 0 take a of its sign,
|a| -> inf: Q - 2aG'(z)d -> -inf; so fderiv = 0 on connected R^2. TRUE; faithful (lambda = n+1, q_n = (psi_lambda)_kk(y), A_n = braces; Q = G''(z)(d,d)).
Hand, step by step: (1) (y, 1/lambda) -> [mu/lambda + w(y)] smooth into CP^1 off ell* => C^inf_loc convergence; uniform on compacts of Omega+-, images in a compact of
C' => psi_lambda -> H in C^4_loc, H > 0. (2) scaling of every Theorem N term re-derived: 2psi_kk ~ lambda^-2, the four anomaly terms ~ lambda^-4. (3) w(K*) = 0, degree-0
homogeneity (even). (4) z(s) = (xi + s kappa)/(u + a s): z' = d/u, z'' = -2a d/u^2 (hand); kappa = d + a xi/u, b = |kappa|^2/(2a): d free for each a != 0. (5) every complex
line meets the real 3-space w(R^4) => alpha_inf onto CP^1; W maps to zeta_c only. PASS.
Own sympy /tmp/r2_571_i.py: three twistors lambda = (1, i/2), (2-i, 3/5+i), (-1/3, 1+2i): kernel K* null, {alpha_inf = zeta_c} with zeta_c = -1/conj(lambda1/lambda0)
is rank-1 and equals K*^perp (all True); H_kk = [G''(d,d) - 2aG'(d)]/u^2 residual 0 (concrete transcendental G).

## K14. Frame small18 sec 10 (#617): compatibility examples PASS; Theorem GB_prop (i), (ii) PASS; (iii) PASS with a wording fix
(1) U1 psi = (1+|x|^2)^{1/4}: affine length int psi^-2 dsigma ~ int dsigma/|sigma| = inf (complete); psi H ~ r^{1/2} r^{-3/2}, N ~ r^-1, R ~ r^-1: P = O(1/r).
U2 psi = (1+|x|^2)^{-1/2}: int psi^-2 = inf; P = O(r^-4). U3 psi = 1 + eps f(L.x), L null: N = 0, box psi = 0 => R = 0, P = 2 psi eps f'' L L^flat nilpotent, spectrum {0}.
U4 (K2 F(-2su)): P is a function of q with s-unbounded chart derivatives; plausible (orders only). Scaling psi(x/l): P -> P/l^2 (as in K13 step 2). PASS.
(2) (i) gamma in the compact {psi >= psi(x)}, K_d := that set cap {|G| >= d} compact in U; escape => |G| < d along t_k, |n| <= d^2/psi(x). (ii) dpsi(Y) = -1 via (A) on -alpha,
compact {psi <= psi(x)}, m = min psi > 0 attained; |N(x)| <= Lam1(psi(x)/m - 1). PASS. (iii) NOT verbatim 7.1: with M = inf, T can be infinite, so the finite-time escape
lemma is unavailable; but then psi(gamma(t)) = psi(x) + t -> inf forces gamma out of every ball (psi bounded on balls), where n -> 0, and the drift is <= Lam/psi(x)
on every [0,t]. Conclusion |N| <= Lam1 holds; add the T = inf case to 10.1. Lam1 (exact real eigenvectors only) suffices, as in 7.1.

## K15. `anec-robinson-rigid` final source + paranoid: PASS, ACCEPTED. TERMINAL.
Challenge 22 lines = audited fa8fb3fd; Main 55 lines sha a8411f8c = plain 288 solution = /tmp/r2_599_proof.lean = workspace; standard src/; `import Mathlib` only; prefix 1-6;
docstring + statement verbatim (Main 7-19), root once; token scan clean. **Paranoid id 289 accepted, exit_code 0**, 6 kernels; slice 7.8 GB.

## K16. Pulse `anec-small-static-bg` statement (#607): SOUND; pulse.md 5.1 Theorem BG_s and 5.2 Theorem BG_beta PASS (hand)
Text /tmp/r2_607_chal.lean sha256 aec4242e863a9db193be69e78dbd181205dd7e3b3014bf5f183f279ea8ad95a6; lean_check (src/Scratch_r2_AuditK_sbg.lean) 0 errors, 1 sorry; proof
/tmp/r2_607_proof.lean (sha 824b204d) 0/0 (my run). Truth: SP: |bN| <= |bR|/6 + |b lamt| = 5c/3; |b psi mu| = |b(2psi mu + lamt) - b lamt|/2 <= c;
kappa_c = -2aR - (4/3)bR + 4b lamt: 2c + 16c/3 + 4c = 34c/3. DY: b_n = a_n/G^n, b_n <= q r^n G b_{n+1} + eps; tail n >= n0 (q r^n0 G <= 1/2) gives b_n0 <= 2eps
(a_n >= 0 forces B >= 0), then n0 backward steps. LIM: A(L,S) <= A(L',S') <= delta. TRUE.
BG_s (hand): static spectrum {lamt, 2 psi mu_i + lamt} all real (K7); estimates use only psi <= M, N <= 5c/(3|b|), |e| <= c/3 (never D^2 psi itself, which may blow up
where psi -> 0): Laplacian (C|b|M^2/L^2)A, gradient (C M |grad psi|/L)A, end C L^2/S, cross C L S^{-1/2} A^{1/2} <= A/(2L) + C L^3/S. Dyadic exponents (r = 1/2, g = 4, G = 8)
re-derived; S -> inf at fixed L then LIM. PASS. Cosh exclusion: N = m^2 sinh^2 unbounded vs |bN| <= 5c/3. PASS.
BG_beta (hand): on the (2L,2S) tube psi <= C S^beta; Laplacian C theta^2 A <= C theta A, gradient C theta A, end C L^2 S^{4beta-1} <= C L^3 S^{3beta-1} (S^beta <= L), cross
<= theta A + C L^3 S^{3beta-1}. Scales S_n = L_n^gamma: 2S_n <= S_{n+1} (monotone step), theta_n <= 2^{-n(1-gamma beta)} (q = C/kappa0 independent of L), source exponent
rho = 3 + gamma(3beta - 1) < 0 iff gamma > 3/(1 - 3beta); window non-empty iff beta < 1/6. A_complete for beta <= 1/2. PASS.

## K17. Twist twist.md 6.3 (i)-(iii): PASS (hand; (ii) orders of magnitude)
(i) psi = 1 + f(L.x), L null: N = f'^2 eta(L,L) = 0, box psi = 0 => R = e = 0, P' = P = 2 psi f'' L L^flat, |P'k|^2 = 4psi^2 f''^2 (L.k)^2 eta(L,L) = 0; Theorem N gives
psi E_kk = 2 f'' (L.k)^2: NEC <=> f'' >= 0. Exact. (ii) O(eps) NEC 2d_k^2(w + a box w) >= 0 on bounded lines => KG locking; plane mode: eta(p,p) = 1/a. Real eigenvalue of
eps p p^flat is eps eta(p,p) (hidden under boosts, chart size eps gamma^2); two non-parallel modes produce eps eta(p1,p2) terms: plausible at the stated order (INFERENCE level,
as labelled). (iii) any eps-scaled finite configuration has eps-independent bounded jets, so small16 8.3 applies to the sum directly (no need for V = sum V_j). PASS by citation.

## K18. `anec-small-dyadic` (Gen) and `anec-small-static-bg` (Pulse): final sources PASS, paranoids ACCEPTED. TERMINAL.
- dyadic: Challenge 19 lines = audited 51316ffb; Main 115 lines sha 9c82ac0c = plain 293 solution = /tmp/r2_569_main.lean = workspace; lines 1-18 (module doc + statement)
  verbatim, root once at 13 (no docstring: hand diff); `import Mathlib` only; token scan clean (only hit: module-doc '#'). **Paranoid 294 accepted, exit 0, 6 kernels.**
- static-bg: Challenge 45 lines = audited aec4242e; Main 176 lines sha 824b204d = plain 292 solution = /tmp/r2_607_proof.lean = workspace; lines 1-41 (doc + three defs) verbatim;
  statement at Main 174 with `:= ⟨clauseSP, clauseDY, clauseLIM⟩`; token scan clean. **Paranoid 295 accepted, exit 0, 6 kernels.** Slice ~8.0 GB at both starts.
Consequence: R1_bg (K5 + K11) now has every load-bearing kernel terminal (gradflow 275, gradflow-bg 285, dyadic 294).

## K19. Gen smallgen 9.7 row 1, Theorem BG' (m dropped): PASS (hand); U2 corollary PASS
Every 9.6 estimate is against A = int psi^2 psi_k^2 with psi <= M only: Laplacian |2b|(C/L^2) M^2 A; gradient 20|b| M |grad psi| (C/L) A; end f = psi^4(1/2 - e), e bounded since
R = 6 psi box psi - 12N bounded; cross int psi^3|psi_k||kappa_c| <= C (int psi^4)^{1/2} A^{1/2}; a priori A <= C L^3 S. A == 0 and psi > 0 give psi_k == 0. No lower bound used.
U2 (superlevel sets compact) + bounded D psi, D^2 psi: GB_prop(i) (K14) gives |b||N| <= c(1 + |b|/(6|a|)), so sup K < 0 for c < 3/(41 + 9|b|/|a|); A_complete from psi <= M. PASS.

## K20. Gen smallgen 10.1 Proposition U1_gamma (#658): PASS (hand)
Class gives psi H = O(r^{2gamma-2}): e, R, N, kappa_c bounded; n <= N/m = O(r^{2gamma-2}) -> 0, so GB_prop(iii) (K14) gives sup K < 0 for c < 3/(41 + 9|b|/|a|).
Tube S = L^beta (beta > 1, so S >= L; next scale 2L has S(2L) = 2^beta S >= 2S, monotone step OK). (a) Laplacian on the shell, psi^2 <= C S^{2gamma}: C L^{2beta gamma - 2} A(2L);
gradient |grad_perp chi| <= C/L on r >= L where |D psi| <= C L^{gamma-1}: C L^{beta gamma + gamma - 2} A(2L); sigma-parts smaller. (b) (C/S^2)(S L^3) S^{4gamma} = C L^{3 + beta(4gamma-1)}.
(c) (C/S)(S L^3 S^{4gamma})^{1/2} A^{1/2} = C L^{3/2} S^{2gamma - 1/2} A^{1/2} <= L^{-delta'} A + C L^{mu + delta'}. Window: mu < 0 iff beta > 3/(1-4gamma), beta gamma < 1, non-empty
iff gamma < 1/7. k-fold iteration against the polynomial a-priori bound: A(L) <= C L^{p - k delta} + C L^{mu + delta'} -> 0; A nondecreasing and >= 0 => A == 0. A_complete (gamma < 1/2). PASS.
10.2 is an explanation of the obstruction (not audited as a theorem).

## K21. Moeb `anec-small-logbowl` statement (#630): SOUND
Text /tmp/r2_630_chal.lean sha256 f78420e784b95ebb9f5808aeb2d6f7d93369d08fa42acc343d9a0521e8d3cdf5; lean_check (src/Scratch_r2_AuditK_lb.lean) 0 errors, 1 sorry; proof
/tmp/r2_630_proof.lean 0/0 (my run). Truth (hand): E = f'^2/2 - kappa log f, E' = (f'/f)(f''f - kappa) >= 0 while f' <= 0 (t >= 0). If f' vanishes at a first t1:
f'(0)^2/2 <= kappa log(f(0)/f(t1)) <= kappa log(f(0)/m). If f' < 0 forever and f'(0)^2/2 > kappa log(f(0)/m), then |f'| stays >= a positive constant, contradicting f >= m.
f'(0) = 0 trivial (f(0) >= m). TRUE. Bridge identity (hand, from the K1-verified P = 2psi H + (R/6 - N)Id): eta(Pk,k) = 2 psi psi_kk for null k, so f''f = eta(Pk,k)/2.
|N| <= 2K+ ln(psi/m): with null k+- = (1, +-e), e = grad_space psi/|.|, psi_{k+} psi_{k-} = -N and |k+-|_E^2 = 2 (use -k for ascending directions). small20.md was not
found in local://swarm/r2/ at audit time: the hand bridge sec 1 is NOT audited beyond these two lines.

## K22. Moeb small20.md (#630) secs 1.2-1.5, 3 + VERIFIED rows: PASS (hand / reproduced), with notes
1.2 PASS (k -> -k keeps nullity, norm, eta(Pk,k); kappa := max(K_+,0) |k|^2/2 since the kernel needs kappa >= 0). 1.3 PASS: psi_k for (+-1, w) = +-psi_0 + |grad psi|,
max = |psi_0| + |grad psi|; |dpsi|_E^2, |N| <= that^2; ln(s)/s <= 1/e. 1.4 PASS: proper psi => n -> 0 => GB_prop(iii) (K14); A_small: |b||N| <= c + |b||R|/6; contrapositive and
local form OK (at least one of the two descending rays). 1.5 PASS: K_+ <= |P|_op, |R| <= 4K, |H| <= K(5/3 + 2 ln(M/m))/(2m), so bounded geometry and R1_bg (K5, K11) apply.
Sec 3 PASS at its stated (qualitative) level: if L is an eigenvector of P' with eigenvalue lam_L, |(P' + f L L^flat)k|^2 = |P'k|^2 + 2 f lam_L eta(L,k)^2 (hand); state the
eigenvector assumption.
VERIFIED row 'line-level (R)': REPRODUCED by own independent code /tmp/r2_571_j.py (periodic central differences, 1500 points, not FFT): min LHS 4.838 (without pump -5.313),
max|E| = 0.0205, 3 max|E| <= c' = 0.07. Completeness integral per log-period is 0.10474 (exact), not 0.1046 (their trapezoid with endpoint=False drops one step; Jensen
forces >= 2pi/60 = 0.10472): cosmetic. 4-D LOG sanity (_b.py) not re-run (the bound is proved; the K1/K11 periodic family would be the natural own test).

## K23. `anec-small-logbowl` final source + paranoid: PASS, ACCEPTED. TERMINAL.
Challenge 19 lines = audited f78420e7; Main 133 lines sha 397c3641 = plain 306 solution = /tmp/r2_630_proof.lean = workspace; `import Mathlib` only; lines 1-12 verbatim, then
`open Set` (harmless: no Set notation in the statement), statement verbatim at 15-18, root once, single theorem; token scan clean. **Paranoid 308 accepted, exit 0, 6 kernels**; slice 9.0 GB.

## K24. Moeb small20 sec 6 (#673): 6.1 U1_gamma^P PASS (hand); 6.2 accounting PASS as explanation; 6.0 row 1 algebra PASS
6.1: N bounded comes from GB_prop(iii) (|N| <= Lam1), not from LOG-1 (which grows like ln psi): OK as written. P bounded => e, R, kappa_c bounded. Changed coefficient:
psi|grad psi|/L <= C L^{beta gamma - 1}(ln L)^{1/2} (LOG-1) - still a negative power for beta gamma < 1; Laplacian psi^2/L^2, gauge end, curvature end (CS, kappa_c bounded), a-priori
bound C L^{2beta gamma} ln L x volume (polynomial) as in K20. Window gamma < 1/7 unchanged. Properness used for LOG-2. PASS.
6.2: (iii) for chi independent of sigma, box chi = Lap_{yz} chi; a compactly supported nonzero chi >= 0 cannot have b Lap chi <= 0 everywhere (max principle). Accounting consistent.
6.0 row 1: FRW psi(t): P' = 2psi H + (psi psi'' - psi'^2)Id, |P'k|^2 = (psi psi'' - psi'^2)^2 - (psi psi'' + psi'^2)^2 = -4 psi psi'' psi'^2 = 2 psi psi''(2N) (hand). n-wave: box psi = 0
=> R = -12N, e = 4aN, P' = 2psi sum f_i'' L_i L_i^flat + N Id (hand). The 2g >= C g' line constraint is leading-order (as labelled). PASS.

## K25. Growth `anec-small-growth-ray` statement (#703): SOUND; growth.md secs 0-2 (Theorem RAY, Theorem U1-RAY, ANEC line formula) PASS
Text /tmp/r2_703_chal.lean sha256 fc5c8e883218466f3d3d780446d3615ef5f64d4c77585e90c8558893b0d897e4; lean_check (src/Scratch_r2_AuditK_gr.lean) 0 errors, 1 sorry. Truth (hand):
F = f + G(1+t)^{2-p}/((p-1)(p-2)), F'' = f'' + G(1+t)^{-p} >= 0 on t >= 0; F'(t0) = delta > 0 would force f >= F(t0) + delta(t - t0) - G/((p-1)(p-2)) against hsub;
so F nonincreasing and f <= F <= F(0). TRUE.
Own sympy /tmp/r2_571_k.py (full tensor of K1, rational quartic psi, two null k): P = 2psi H + (R/6 - N)Id, P' = Q + N Id, eta(P'k,P'k) = eta(Qk,Qk) + 4N psi psi_kk
(mutation 3N detected), R_kk = 2psi_kk/psi: all True. H identity psi E_kk = d_k^2[psi(2-e)] + 3e psi_kk + pump: by hand from Theorem N (exact).
Theorem RAY (hand): |e| <= 1 => psi <= H <= 3psi. U1-RAY (hand): |psi_kk| <= 2|D^2 psi|, |e| <= C(1+r)^{2gamma-2}, |3e psi_kk|, (|b|/psi)|eta(Qk,Qk)| <= C psi|D^2 psi|^2,
4|b|N|psi_kk|: all O((1+r)^{3gamma-4}); on the ray from sigma1 >= 2|x0|: 1 + r >= 1 + tau, so p = 4 - 3gamma > 2 iff gamma < 2/3; H = O(tau^gamma) = o(tau).
Consistency: a = b = 0 and psi = (1+|x|^2)^{1/4} is concave (~ sigma^{1/2}) along null rays, so NEC fails, as U1-RAY says. ANEC formula: k_aff = psi^2 k,
d lambda = psi^-2 d sigma, Ric(k,k) = 2psi_kk/psi => int = 2 int psi psi'' d sigma. PASS. e-weighted identity row (q > 0) not audited (dead end, not used).

## K26. `anec-small-growth-ray` final source + paranoid: PASS, ACCEPTED. TERMINAL.
Challenge 11 lines = audited fc5c8e88; Main 124 lines sha 6f68057f = plain 327 solution = /tmp/r2_703_proof.lean = workspace; `import Mathlib` only; prefix 1-2; helper
`mono_Ici_aux` at 5; docstring + statement verbatim before `ray_bound` at 18, root once; token scan clean. **Paranoid 330 accepted, exit 0, 6 kernels**; slice 8.7 GB.

## K27. AuditL2 takes over (#753). growth.md sec 4 = Lean record, already covered by K25/K26. The 'e-weighted line identity' row (sec 3) is a recorded dead end with
nothing depending on it: NOT audited (not cheap relative to value). Awaiting SMALL-GROWTH3 reports. Rule (Main #3259): no absolute local paths in new Challenge/Main text.

## K28. Growth2 `anec-small-u-line` statement (#754): SOUND; Theorems U and D PASS
Text /tmp/r2_754_chal.lean sha256 465d6d68836d8ffa7e0b7e89c5d1267fe0e60e0201a9b21430679e92c62c05f7. Truth (hand): psi >= kappa u > 0, so (psi^2)^-1 <= (kappa u)^-2 (psi continuous
=> measurable). If u'(t0) > 0, convexity gives u >= u(t0) + u'(t0)(t - t0), so u^-2 is integrable on Ici 0 and hcomp_fut fails; u'(t0) < 0 symmetric with hcomp_past. So u1 == 0,
hence u2 == 0 (derivative of 0) and beta w^2 <= 0 gives w == 0. TRUE, non-vacuous (constants). Bridge: psi = u sqrt(1+e) >= kappa u (needs 1 + e >= kappa^2 > 0); d lambda = psi^-2 dt.
Theorem U: own sympy /tmp/r2_807_a.py (sandbox), both forms residual 0, mutation (+f e'^2) detected. Composition with Theorem N (hand): d^2[psi(2-e)] + 3e psi'' = (2+2e)psi'' - 2psi'e'
- psi e'', i.e. exactly the U left side, so psi E_kk = 2(1+e)^{3/2}u'' - (3/2)psi e'^2/(1+e) + (b/psi)eta(P'k,P'k). PASS.
Theorem D (hand): R = 6(psi box psi - 2N), so P' = P - R/3 = 2psi(H - (box psi/2)Id) + N Id; in a null frame (eta(k,l) = -1) eta(Hk,Hk) = sum psi_kA^2 - 2psi_kk psi_kl and
box psi = Lap_perp psi - 2psi_kl, giving eta(P'k,P'k) = 4psi^2 D_k + 4N psi psi_kk; divergence form follows from commuting flat derivatives. PASS.

## K29. `anec-small-u-line` final source + paranoid: PASS, ACCEPTED. TERMINAL.
Challenge = audited 465d6d68 (workspace); Main.lean 164 lines (Growth2 said 170) sha 01d7a812 = /tmp/r2_754_proof.lean = workspace src/Main.lean; `import Mathlib` only; lines 1-16
(imports, open, docstring, statement) byte-identical to the challenge; single theorem, root once; token scan clean (no sorry/axiom/unsafe/set_option/macro, no local paths).
Exports only propext, Classical.choice, Quot.sound. **Paranoid 346 accepted, exit 0, 6 kernels**; slice 11.4-12.2 GB.

## K30. Growth2 growth.md sec 6 batch 2 (#3648/#3654): I_H consistent; MC-on-line, Corollary U-0, Euler comparison 6.3(iii) PASS (hand)
I_H (= small5 item 2 identity (1), not new): own code /tmp/r2_807_b.py, independent frame k = d_t + d_z, screen (x,y), P'k built from the chart tensor 2psi(H - box/2) + N, random rational
polynomial psi, e, exact evaluation at two rational points: residual [0, 0]; mutation 36 -> 35 gives nonzero. Consistency PASS (pointwise sampling, not symbolic).
MC on a line (6.1): PASS. Their Q-argument is correct (psi psi' = Q + O(1), Q' = (psi psi')^2/psi^2 >= Q^2/(4psi^2)); independent route agrees: w = psi psi' satisfies dw/dlambda = w^2 + g,
int g dlambda = int psi psi'' dsigma finite, z = w - int_lambda^inf g nondecreasing, positive z blows up in finite lambda; so int w^2 dlambda = int psi'^2 dsigma < inf, w -> 0 both ends,
ANEC = 2 int psi psi'' = -2 int psi'^2.
Corollary U-0: PASS. b = 0 => pump 0; |e| = |a||R|/3 <= c/3 < 1 gives kappa^2 = 1 - c/3, beta from sup(1+e) <= 1 + c/3; U-LINE on every complete null line => psi constant on every null
line => d psi = 0 (null directions span). Requires NEC on all null lines (as stated).
6.3(iii) Euler comparison: PASS. phi = sigma^alpha_- solves phi'' = -eps phi/sigma^2 (alpha(alpha-1) = -eps, needs eps <= 1/4); V' = Z phi'' - Z'' phi <= 0; V < 0 => (Z/phi)' >= |V0|/phi^2 =>
Z >~ sigma^(1 - alpha_-) = sigma^alpha_+, alpha_+ > 1/2 => int Z^-2 < inf; else Z/phi non-increasing. 6.3(ii)/6.4 not audited (marked hand/INFERENCE, not claimed).

## K31. Growth2 `anec-line-good` statement (#852): SOUND
Text /tmp/r2_852_chal.lean sha256 198c672753c16bde7a93420f3b0a9197c25180825851b098ffa5c129fbc45b6a; own lean_check (scratch) 0 errors, 1 sorry. Truth (hand, = K30 MC-on-a-line):
f f2 in L^1 and completeness at +inf force f1 in L^2 on Ici 0 and f f1 -> 0 (Riccati / Q-argument), same at -inf; then int f f2 = [f f1] - int f1^2 = -int f1^2. Clause 3: int f1^2 = 0
with f1^2 continuous, >= 0 => f1 == 0. Bochner-integral junk value does not bite: integrability of f1^2 is clause 1 and f f2 is assumed. Non-vacuous (constants); completeness
necessary (their f = 1 / t example). Bridge: Ric(k_aff,k_aff) d lambda = 2 psi psi'' d sigma (K25), d lambda = psi^-2 d sigma. Doc comment "ANEC <= 0" = int Ric(k,k) <= 0 in this sign. PASS.

## K32. `anec-line-good` final source + paranoid: PASS, ACCEPTED. TERMINAL.
Challenge = audited 198c6727 (workspace); Main.lean 291 lines sha d102c13d = /tmp/r2_852_proof.lean = workspace src/Main.lean; `import Mathlib` only, `open` line as challenge; helpers
key_tail (6), half_line (102); docstring + statement byte-identical before line_anec (205), root once; token scan clean (no sorry/axiom/unsafe/set_option/macro/instance, no local paths).
**Paranoid 360 accepted, exit 0, 6 kernels**; slice 10.8 GB.

## K33. growth.md sec 7.0-7.1 (#852) hand items: PASS with notes
Good-line reformulation: PASS. k_aff = psi^2 k, d lambda = psi^-2 d sigma: Ric(k_aff,k_aff) d lambda = 2 psi psi'' d sigma, so integrable T_kk <=> psi psi'' in L^1(d sigma); eta-null lines are achronal
(conformal), complete by A_complete, and are all null geodesics up to reparametrisation; line_anec gives ANEC = -2 int psi'^2 < 0 when psi is non-constant (proper). Note: "MC fails iff good line"
uses MC's convention that only lines with integrable T_kk are tested (as in K25).
Lemma W: PASS. From Theorem U + NEC, 2(1+e)^{3/2}u'' >= -(b/psi)eta(P'k,P'k) >= -(|b|/psi)|P'|_E^2|k|_E^2; |P'|_E <= C0'(psi|D^2psi|_E + |Dpsi|_E^2) from P' = 2psi(H - box/2) + N Id (K28);
(1+e)^{3/2} >= kappa^3, psi >= kappa u => K ~ c^2/(|b| kappa^4). Peak half-width by a bootstrap (continuity) argument; energy derivative exact. PASS.
Upper-branch lines are bad: PASS (C-S per rise, sum of ~sigma_j/(lambda-1) diverges; by line_anec, contrapositive, a complete line with int psi'^2 = inf has psi psi'' not in L^1).
B2 b<0 rescaling: PASS (hand algebra): on {psi'' < 0}, -4c'|psi''| = 4c'psi''; 2+2e-4c' = (2-4c')(1+e~), -2psi'e' - psi e'' = (1-2c')(-2psi'e~' - psi e~''); Theorem U with e~. Needs c' < 1/2 and
1 + e~ > 0 (state both). Moving-holes template, radial shells, static walls, B1/B2 reductions: not audited (marked hand / program / NEC not checked).

## K34. Growth2 `anec-goodline-dyadic` statement (#861): SOUND; Theorem GL bridge (growth.md 8.1): PASS (hand), with notes
Text /tmp/r2_861_chal.lean sha256 f7d63a7bc516dbd136d7a3cecce7eb9027dbc74b800620be22fdac0b3223ab4e; own lean_check 0 errors, 1 sorry. Truth (hand): iterating hstep n times,
a_j <= theta^n C r^(j+n) + sum_(i<n) theta^i C q^(j+i); theta r < 1 kills the first term and theta < 1/r <= 1 gives a_j <= C q^j/(1 - theta) (also for C < 0); monotone: a_j <= a_(j+m)
<= C q^(j+m)/(1 - theta) -> 0, so a_j <= 0 = a_j. TRUE (monotonicity is used essentially: without it a_j = q^j-decay is allowed). Non-vacuous (zero data).
Bridge 8.1 checked line by line: IBP of I_H against omega (Phi = d_k f + psi^2 psi_k X, X as stated; S^A rewrite 2b d_A(psi^4 psi_k^2) - 20b psi^3 psi_A psi_k^2 exact); |X| <= C c psi and
-K_H >= 6 - Cc from frame smallness (+ |e| = |a||R|/3); (i) S^2 T (C S)^4 / T^2 = S^(6-beta); (ii) |omega_k| <= C omega^(1/2)/T, AM-GM; (iii) |b| psi^2/S^2 <= 2|b|C0^2 S^(2 beta gamma - 2) + 2c
and (iv) (c|b|)^(1/2) psi/S likewise -> O(c) for j >= j0 (this is where beta gamma < 1 is used; j0 depends on |b|, C0, S0); a priori r = 2^(4+beta) from |psi_k|^2 <= 2c/|b|; q = 2^(6-beta).
Note: K_H contains l-derivatives (psi_l, psi_kl, N) as coefficients only, bounded pointwise by frame smallness; no l-integration. PASS.
Corollary GL-MC: PASS given pulse.md BG_s (literal A_small => frame smallness for static/steadily moving members; not re-audited here). 8.2 construction: not audited (no claim).

## K35. `anec-goodline-dyadic` final source + paranoid: PASS, ACCEPTED. TERMINAL.
Challenge = audited f7d63a7b (workspace); Main.lean 60 lines (Growth2 said 66) sha 7f2ff2db = /tmp/r2_861_proof.lean = workspace src/Main.lean; `import Mathlib` only, `open Filter` as
challenge; single theorem, docstring + statement byte-identical; token scan clean (no sorry/axiom/unsafe/set_option/macro/instance, no local paths).
**Paranoid 362 accepted, exit 0, 6 kernels**; slice 10.9 GB.

## K36. Growth2 growth.md sec 9 (#862): Theorem S PASS (own code); Corollaries S1, S0 PASS (hand); divergence identity has a TYPO
Theorem S: own /tmp/r2_807_c.py (sandbox), independent of r2_862_a.py: full 4-D chart tensor P'k = 2psi(H4 k) - psi box k + N k (K28 form), random rational static psi(x,y,z) and
independent e, two null directions n = (1,2,2)/3 and (2,-3,6)/7, exact evaluation at two rational points (b = 5/3, -7): psi E_kk - n^T M n = 0 and psi E_kk - n^T M2 n = 0 (u-form),
all 8 cases; mutation beta -> beta + b Id detected. NEC(all null k) <=> M >= 0: homogeneous quadratic form on the unit sphere. PASS.
S1 (hand): static P = Ric^a_b has eigenvalues R/6 - N (time) and 2psi mu_i + R/6 - N (R = 6psi Delta psi - 12N); literal A_small gives |b||2psi mu_i| <= 2c, |b|psi|Delta psi| <= 3c,
3|b|N <= |b||psi Delta psi - 3N| + 3c <= 4c. beta_i = 4b(N - psi trH) + 4b psi mu_i: |beta_i| <= 16c/3 + 12c + 4c = 64c/3; |e| <= c/3 => Gamma_i >= 2 - 22c > 0 for c < 1/11.
v^T M v = mu Gamma_v - 2psi_v e_v - psi e_vv on unit eigenvectors ([H, beta] = 0). PASS.
S0 (hand): e constant => M = H Gamma, Gamma > 0 commuting => NEC <=> H >= 0; along k = (1,n) static psi(x0 + t n) is convex; u = psi/sqrt(1+e), w = 0, kappa = sqrt(1+e), completeness =>
u_line_rigid => psi constant on every null line => all spatial directions => psi constant, flat. PASS (for e constant: alpha = 0, or R constant).
Divergence identity as written, (D^2e)^2_xx - Delta e e_xx = div(e_x grad e) - d_x(e_x Delta e), is FALSE: div(e_x grad e) = sum e_xj e_j + e_x Delta e. Correct:
sum_j e_xj^2 - e_xx Delta e = div(e_x grad e_x) - d_x(e_x Delta e) (hand: d_j(e_x e_xj) = e_xj^2 + e_x e_xjj). Conclusion (x-component is a divergence) unchanged.
Scaling row: INFERENCE, not audited.

## K37. Growth2 growth.md sec 10.0/10.1/10.3 (#863): Prop W, Lemma T, Lemma E, 10.3 convexity: PASS (hand), one regularity note
Static K_H: l = (d_t - d_n)/2 => psi_l = -psi_n/2, psi_kl = -psi_nn/2, psi_k = psi_n. Bounds (Lemma L = S1, K36: |b|N <= 4c/3, |b|psi|mu_i| <= c, |e| <= c/3):
6|e| 2c + 12|b|N 16c + 2|b|psi|psi_nn| 2c + 6|b|psi_n^2 8c + 36|b||grad_s psi|^2 48c + 28|b|psi|Delta_s psi| 56c = 132c: kappa = 6 - 132c exact. X: 2c + 8c + 16c/3 + 8c/3 = 18c psi. PASS.
Prop W: int Theta d_sigma Phi = (G' + J)'; S^A terms 2b int Delta_s Theta psi^4 psi_s^2 + 20b int grad Theta.grad psi psi^3 psi_s^2 with psi^2/(S^2+|s|^2) <= 2psi0^2/S^2 + 2G^2, |b|G^2 = 4c/3:
coefficient C(|b|psi0^2/S^2 + c + (c|b|)^(1/2) psi0/S) <= 1 for S >= A|b|^(1/2) psi0. => G'' + J' >= (kappa-1)B. |G - F0| <= (2c/3)F0; |J| <= 18c(2F0 B)^(1/2); B >= F0'^2/(8F0) (C-S). PASS.
NOTE (regularity): the transverse IBP is fine (Theta ~ |s|^-8, psi^4 psi_s^2 = O(|s|^4), psi_A bounded), but d_sigma under int ds of Phi needs Theta psi^4 |e_sigma|, |e_sigma sigma| locally uniformly
integrable in s; A_small bounds e, not its derivatives (Lemma E bounds |grad e| by Delta u, not closed). State a hypothesis (e.g. polynomial growth < |s|^2 of D e, D^2 e) or use the weak form in sigma.
Lemma T: PASS with C_Theta = 1: int Theta = pi S^2/3; with mu = Theta ds/2, F0^(1/4) = ||psi||_L4(mu), ||psi - psi0||_L4(mu) <= G ||s||_L4(mu) = G S (pi S^2/6)^(1/4) (int_0^inf x^2(1+x)^-4 = 1/3).
Lemma E: PASS (trace of M2 form of Theorem S; |tr H beta| <= 3 max|mu| (64c/3) <= 64c^2/(|b|psi); gives constant 128/3 <= 64 as stated). Directional form likewise.
10.3: G^'' >= (kappa-1)B >= ((kappa-1)/8)F0'^2/F0 >= 0 (pointwise, needs kappa > 1); C-S on [s,t] gives ((kappa-1)/2)(Delta F0^(1/2))^2/(t-s); J-drift bound via int B <= (Delta G^')/(kappa-1). PASS.
Continuum model, dichotomy heuristics, (R)/(R'), multi-window induction, a<0 non-resonance: not audited (OPEN/heuristic).

## K38. Frame-2 frame.md secs 0-2 (#867; request #3784): identities PASS (own code), FT PASS, GL_I PASS, U1_lit / BG_lit PASS at bookkeeping level; caveat a != 0
Identities: own /tmp/r2_807_d.py (sandbox) on null-frame jets (eta(k,l) = -1, box = Lap_perp - 2psi_kl, N = -2psi_k psi_l + |grad_perp psi|^2, R = 6(psi box psi - 2N),
tr_perp P = 2psi Lap_perp psi + 2(R/6 - N)), starting from growth 6.0's K_H and 8.1's X (I_H residual 0, K30): both K_H invariant forms, X P-form, and
K_H - 30b d_k d_l(psi^2) = -6(1+e) + b((14/3)R + 80N) = FT's K: residual 0 (4/4); mutation 15 -> 14 detected. Also by hand. PASS.
Plane-wave example: m null => box psi = N = R = e = 0, P = 2psi h'' m m^flat nilpotent (literal A_small(0)), eta(P'k,P'k) = 0, psi E_kk = 2h''(m.k)^2 >= 0; null-incomplete where m.k != 0. PASS.
FT: from Theorem I (0 <= -int omega_k B_k - int grad omega.V + int omega K psi^2 psi_k^2), B_k = d_k f + psi^3 psi_k kappa_c, V = 2b grad(psi^4 psi_k^2) - 20b psi^3 psi_k^2 grad psi (K5):
two IBPs give the stated inequality with box omega and eta(grad omega, grad psi); coefficients are f, kappa_c, K, psi^3 psi_k^2 grad psi: no D^2 psi outside R. PASS (rests on Theorem I, K5).
CAVEAT: |b R| <= (|b|/|a|)c needs a != 0; for a = 0 use |b||R| <= 4c when all Ricci eigenvalues are real (literal A_small), else R is uncontrolled. State it.
GL_I (2.1): K <= -kappa with |b||N| <= |b||D psi|_E^2 <= c; boxes S^3 T, gauge S^(7-beta), beta in (7, 1/gamma); box term |box omega| <= C/S^2 (cross terms 1/(ST) smaller),
coefficient C(|b|C0^2 S^(2 beta gamma - 2) + c); gradient term (c|b|)^(1/2) psi/S -> O(c); a priori r = 2^(5+beta); dyadic_const. PASS.
U1_lit / BG_lit: sup K arithmetic exact: -6 + 2c + (14/3)(|b|/|a|)c + 80c(1 + |b|/(6|a|)) = -6 + 82c + 18(|b|/|a|)c; BG_lit adds 80|b| M l_inf (|N| <= M l_inf). Changes (a), (b) to
smallgen 10.1 / 9.6-9.7 consistent with FT. PASS at bookkeeping level; the underlying smallgen 10.1/9.7 and GB_prop(iii)/GB_inf are audited elsewhere (K14, AuditJ J44), not re-audited here.
No new Lean kernel needed (reuse of TERMINAL dyadic_const / dyadic_rigidity is appropriate; the new content is scaling bookkeeping).

## K39. Frame-2 frame.md 2.4 (a = 0) and 3b (Theorem PF) (#867; request #3789): PASS
2.4: own /tmp/r2_807_e.py (sandbox), parametrised by the LOWERED P (t-x block [[al, be],[be, -al]] = complex pair -al +- i be, screen real eigenvalues q2, q3), A = P - (R/3)eta,
generic null k = (1, c1, s2, s3): Q(k+-) = +-2 be (1 - 2b rho), rho = A_tt; at rho = 1/(2b): bR = -3 + 3b(q2 + q3); at q = 0: Q = (s2^2 + s3^2)(9 + 4b^2 be^2)/(4b). Agrees with
r2_867_b.py. Hand: types I-III real spectrum => |bR| <= 4c; type IV needs be != 0 => rho = 1/(2b) => bR in [-3 - 6c, -3 + 6c]. So bR <= 4c and |bR| <= 3 + 6c always.
GL_I at a = 0: K = -6 + b((14/3)R + 80N) <= -6 + (56/3)c + 80c (one-sided, OK); kappa_c = -4b(R/6 + N) is O(1), not O(c): the curvature-end term is then C S^(7-beta) instead of
C c^2 S^(7-beta), same decay q = 2^(7-beta): PASS. U1_lit/BG_lit at a = 0, b < 0: type IV violates NEC, so real spectrum, |bR| <= 4c, |b||N| <= c + 4c/6 = 5c/3,
K <= -6 + (56 + 400)c/3 = -6 + 152c: c < 3/76. PASS. a = 0, b > 0 excluded: consistent.
3b Theorem PF: eta = -2du ds + dx_perp^2; k = d_u + w.d_perp + (|w|^2/2)d_s null; s-independence: d_s V^s = 0, V^u = -V_s = 0 (psi_s = 0); eta(grad chi, grad psi) = grad_perp chi.grad_perp psi,
box chi = Lap_perp chi; d_k chi = zeta'(u/S) eta/S (chi constant along x_perp - w u); N = |grad_perp psi|^2; d_s null eigenvector of P (Hess psi d_s = 0) with eigenvalue R/6 - N, and a
null eigenvector excludes type IV, so a = 0 is covered (|bR| <= 4c, |b|N <= 5c/3). Scalings (volume S L^2, psi <= C S^gamma): box L^(2 beta gamma - 2), gradient L^(beta gamma - 1),
gauge L^(2 + beta(4 gamma - 1)); window beta in (2/(1-4gamma), 1/gamma) non-empty iff gamma < 1/6. Decaying absorption ratio L^-delta beats the polynomial a-priori bound
(psi_k = psi_u + w.grad_perp psi polynomial). w = 0, e_x, e_y => d psi = 0. PASS (hand). Q1 "not decided": no claim, not audited.

## K40. Record `anec-record-chain` statement (#864): SOUND; growth.md 11.1 PASS (hand), 11.2 PASS conditional, 11.3 gap acknowledged
Text /tmp/r2_864_chal.lean sha256 1e44c28be0848ed479ab05dbc382f2b5a026dacf6b8fb17e415ff377f0ede568; own lean_check 0 errors, 1 sorry. Truth (hand): hC gives d Q^(4j)/L_j >= P_j/(1+theta)
(any sign of P_j), so hS gives P_(j+1) >= (1 + e/(1+theta)) P_j on k+1..k+31; hCh gives P_(k+1) > 0 and P_(k+1) >= (1-theta) d Q^(4k)/L_k; hC at j = k+32:
L_(k+32) <= rho L_k, rho = ((1+theta)/(1-theta)) Q^128 (1+e')^-31. Worst case theta = 3/200, e = 9/40 (exact Fractions, own): rho/Q^64 = 0.9258 < 1, so L_j/Q^(2j) decays
geometrically along each residue class mod 32: Summable. TRUE. Non-vacuous (their geometric example; equality case checked by hand: L_j = Q^(4j)/(49/40)^j, P = (49/40)^j).
11.1 constants reproduced by hand: e = 2.45 (1.21(0.999)^... -> 0.20779)^2/0.4641 = 0.2279; theta = [2.4641 x 0.002003 + 5e-4 x 1.4641]/0.4641 = 0.0122 <= 0.0149. Node bounds from (H2)
(Y = K^2 psi^2 (1+r)^2), (HJ) differences, right-derivative superconvexity (B >= F0'^2/(8F0) = Y'^2/2), C-S, and the gap lower bound psi0 >= psi_j/2 via W_(j-1): PASS.
11.2 bridge: PASS given W (weak form, K37 note), Lemma T, GL (K34), pulse.md BG_s (not re-audited), and the ASSUMED J-drift half of (HJ). Corollary RI-S is conditional on (R'c), as stated.
11.3: the gap is real as described (C-S bound is relatively small only for L_j <~ psi_j/(c^2 G)); no claim, not audited further.

## K41. `anec-record-chain` final source + paranoid: PASS, ACCEPTED. TERMINAL.
Challenge = audited 1e44c28b (workspace); Main.lean 158 lines sha 79b60f85 = /tmp/r2_864_proof.lean = workspace src/Main.lean; `import Mathlib` only; helpers record_numbers (3),
record_window (8), record_sum (83); root statement at 120 identical to the challenge (docstring omitted in the solution: harmless, the comparator compares the declaration);
token scan clean (no sorry/axiom/unsafe/set_option/macro/instance/def, no local paths). **Paranoid 368 accepted, exit 0, 6 kernels**; slice 11.1 GB.

## K42. Frame-2 frame.md sec 8 (#868; request #3802): Theorem EN PASS (hand), Q1-weak PASS, gap (G) consistent; Lean: reuse of locked_front (1) OK with a gluing note
EN (1): d_c N = 2 H_ca l^a, N == 0 => H l = 0, dl/dlambda = eta^-1 H l = 0: straight full null lines in Omega. (2) d_b(2H_ac l^c) = 2 l^c d_c H_ab + 2 (H eta^-1 H)_ab (identity (a), by hand;
third derivatives symmetric) => d_l H = -H eta^-1 H; with eta^-1 = -l n - n l + sum e_C e_C and H l = 0 the screen block obeys B' = -B^2 (constant frame); theta' = -tr B^2 <= -theta^2/2,
global on R => theta == 0 => B == 0. (3) box psi = -2H(l,n) + tr B = 0; R = 6psi box psi - 12N = 0 on Omega and (Hess = 0) on int(complement), dense => R == 0, e == 0 everywhere.
Identity (b) by hand: l^flat(k) = -1, w^flat(k) = kappa.w => H(k,k) = h - 2kappa.w; eta^-1 H k = (kappa.w - h) l - w => eta(Hk,Hk) = |w|^2; psi E_kk = 2(h - 2kappa.w) + 4b psi|w|^2. Linear in
kappa => w = 0, h >= 0. (4) d_X l = h l (l^flat X): l constant on each level-set piece (tangent l^perp); the piece is open-closed in x + l^perp (dpsi = l^flat != 0 at limits) => whole null
hyperplane; non-parallel null hyperplanes intersect => all fronts parallel => psi = F(m.x), F'' >= 0. (5) convex F on lines with m.k != 0 + completeness (K28 argument) or boundedness => F const. PASS.
Lean: clause (1) of locked_front_kernel needs Omega > 0 on ALL of R, while -theta (resp. theta(-.)) is positive only on [lambda0, inf). Bridge: glue Omega on (-inf, lambda0) by a positive C^1
extension (e.g. Omega(lambda0) exp(Omega'(lambda0)(x - lambda0)/Omega(lambda0))), V only constrained on [x0, inf). One line; state it. No new kernel needed.
Q1-weak (8.2): tube T(L, L^beta), volume L^(3+beta): gauge L^(3 + beta(4gamma-1)), box L^(2 beta gamma - 2), gradient L^(beta(gamma+p) - 1); window (3/(1-4gamma), 1/(gamma+p)) non-empty iff
7gamma + 3p < 1 (gamma = 0: p < 1/3); kappa_c and a-priori bound polynomial. PASS (BG_lit's l_inf hypothesis and U1_lit's n -> 0 stay as hypotheses, as stated).
(G): consistent with 8.2 (the gradient term is the only one using |D psi|); no claim. Heuristic 8.3: not audited.

## K43. Frame-2 frame.md sec 9 (#870; request #3808): Theorem G# PASS (hand), exponent window exact; (G#) residual no claim
Coordinates x = sigma k + v l + y_A e_A: eta(l,x) = -sigma, eta(k,x) = -v; d sigma = -l^flat, dv = -k^flat => eta(grad chi, grad psi) = -(zeta'/S)psi_l - (xi'/W)psi_k + (eta'/L).grad_perp psi;
line element -2 d sigma dv + dy^2 => box chi = -2 d_sigma d_v chi + Lap_y chi = O(1/(SW) + 1/L^2); d_k chi = zeta'/S. Gradient-term coefficients (|b| psi |eta(grad chi, grad psi)|, r <~ S since
omega, lambda < 1): S^(gamma+p_l-1), S^(gamma+p_k-omega), S^(gamma+p_perp-lambda); box S^(2gamma)(S^(-1-omega) + S^(-2lambda)); gauge (volume S W L^2, screen 2-dim) S^(omega+2lambda+4gamma-1);
curvature end (AM-GM) same source. Conditions omega > gamma+p_k, lambda > gamma+p_perp (=> lambda > gamma, box OK), gamma+p_l < 1, omega+2lambda+4gamma < 1: feasible iff 7gamma + p_k + 2p_perp < 1
and gamma + p_l < 1. Exact. Growth hypotheses needed only on supp psi_k (every term carries psi_k^2). Nested boxes: W, L grow by 2^omega, 2^lambda per step, cut-off widths ~ W_j, L_j: constants only.
p_k = p_perp = p_l = p recovers Q1-weak. PASS. Fixed-direction row: dpsi = phi m, m = l + mu + (|mu|^2/2)k => psi_k = -phi, psi_A = phi mu_A, psi_l = -phi|mu|^2/2: with mu = 0, p_k = p only:
p < 1 - 7gamma. PASS at leading order (subleading parts must satisfy the p_perp, p_l bounds; as labelled). (G#), 8.3 heuristic, rotation remarks: no claim, not audited.

## K44. Frame-2 frame.md sec 10 (#871; request #3814): Lemma ROT PASS, forced Riccati PASS (hand)
(1) k(t) = n + t kappa + (t^2/2) l is null iff |kappa| = 1 (eta(n,l) = -1): state |kappa| = 1. Expansion of E(k,k) as stated (2(t^2/2)E_nl = t^2 E_nl, 2t(t^2/2)E_kappa l = t^3 E_kappa l).
Nonnegative univariate quartic => SOS => PSD Gram G(a) = [[E_nn, E_nk, a],[E_nk, E_kk + E_nl - 2a, E_kl/2],[a, E_kl/2, E_ll/4]] for some a; the {1,3} minor gives 2|a| <= (E_nn E_ll)^(1/2), the {1,2}
minor gives E_nk^2 <= E_nn(E_kk + E_nl + (E_nn E_ll)^(1/2)), the {2,3} minor the mirror bound for E_kl. PASS (necessary conditions, as used).
(2) d_l H + H eta^-1 H = D^2 N/2: rearrangement of identity (a) (K42). PASS. (3) claim, no theorem: not audited.

## K45. Record growth.md sec 12.0-12.3 (#869; request #3815): (WR) PASS, Prop D PASS, D1 PASS with a scope note, D2 PASS, 12.2 (i)-(ii) PASS; one constant wrong
(WR): int phi'' (int J) = -int phi' J; |phi' J| <= 18 2^(1/2) c |phi'|(F0 B)^(1/2) <= eps phi B + ((18 2^(1/2) c)^2/(4 eps)) (phi'^2/phi) F0 = eps phi B + (162c^2/eps)(phi'^2/phi)F0. PASS.
Prop D: bump phi = chi^2: int |phi''|, int phi'^2/phi = 4 int chi'^2 <= C/r; (WR) eps = 1 => int_P B <= C F_R/r; C-S |int_P J| <= C c F_R independent of r (partial pieces: the J bound is
by a nonnegative integrand, so sub-pieces inherit it). Dyadic covering from each end with l = min(L_(j+-1), L_j/2), room inside [T_(j-1), T_(j+2)] where psi0 < psi_(j+2) (first hitting),
Lemma T => F_R <= 2Q^8 F_j; piece count 2 + log2_+ ratios. PASS.
D1: (C) at j and (S) at j-1 give L_j/L_(j-1) <= (1+theta_j) Q^4/e, but theta_j (Prop D) contains log2_+ X_j as well: the stated bound log2_+(L_j/L_(j-1)) <= log2(8Q^4/e) holds when X_j is
non-catastrophic; in general L_j/L_(j-1) <= (Q^4/e)(1 + C c(3 + log2 X_j + log2(L_j/L_(j-1)))), i.e. only an extra log2(1 + c log X_j). State the scope. PASS.
D2: bracket <= 2 + kappa_D/(c ln 2) + log2(8Q^4/e) (= 5.68); drift <= C_D Q^8 F_j (7.7 c + 1.45 kappa_D) <= (delta_J/2) Q^4 F_j for c <= kappa_D: margins ~ Q^-132. RI from a large k on
(finitely many early gaps irrelevant). PASS.
CONSTANT: with eta_* = eta Q^(N+3) = C_T c^(1/2) Q^35 <= 5 10^-4 the threshold is c <= (5 10^-4)^2/(C_T^2 Q^70) = 3.17 10^-10/C_T^2, not 3.8 10^-10 (Q^-2 was used instead of Q^-4;
own check: Q^66 version reproduces their 4.63 10^-10). Cosmetic for the qualitative result; fix the number.
12.2: (i) theta_j <= C c(3 + log2 X_j); (ii) P_(j+2) >= e D_(j+1)/L_(j+1) = e Q^4 X_j D_j/L_j >= e Q^4 X_j P_j/(1+theta_j): PASS. (iii) gap identification: consistent; (R'd) OPEN, no claim.

## K46. Frame-2 frame.md sec 11 (#872, task closed; request #3826): gradient-flow Raychaudhuri identity PASS (own code + hand)
l.grad(box psi) = -tr((eta^-1 H)^2) + (1/2) box N: own /tmp/r2_807_f.py (sandbox), random rational quartic psi on R^4 (seed 11), exact symbolic: residual 0; mutation box N coefficient
1/2 -> 1/3 detected. Hand: eta-trace of identity (a) (K42): box N = 2 l^c d_c(box psi) + 2 tr((eta^-1 H)^2). Consequence for H = h l l + l w + w l + B (l null, w, B screen): every
contraction involving l^flat hits eta(l,l) = eta(l,w) = eta(l, screen) = 0, so tr((eta^-1 H)^2) = tr B^2 and box psi = 2 eta(l,w) + tr B = tr B. PASS.

## K47. Record growth.md sec 13 (#873; request #3827): Lemma E1 PASS, Corollary E2 PASS (threshold constant remark), plane-symmetric row PASS (hand)
E1: C-S per piece gives int_(P_i) B >= alpha_i^2 F_j/(C r_i). Convexity: Ĝ_(j+1) - Ĝ_j = int_(I_j) P >= P_j L_j + sum_i (jump across P_i) x (distance from P_i to T_(j+1)); right pieces have
distance >= r_i, left pieces >= L_j/2 >= r'_i; P_j >= 0 (Ch of the previous window): >= ((kappa-1)/C) F_j sum alpha_i^2 (r cancels). Upper: Y_(j+1)^2 - Y_j^2 <= 2Q^4 F_j plus (G - F0) O(c F) plus
drift c F_j sum|alpha_i|. s := (sum alpha^2)^(1/2): s^2 <= C(1 + c n_tot^(1/2) s) => s <= C(1 + c n_tot^(1/2)). Pieces met by [T_j, sigma]: n(sigma) + O(1) right pieces plus the left ones;
C-S and a + b + 1 <= (1+a)(1+b) give the stated product form. PASS.
E2: drift <= F_j/4 => Y^2 >= (3/4 - O(c))F_j => psi0 >= 0.93 psi_j - eta Lambda >= psi_j/2; (1 + c x^(1/2))^2 <= 2(1 + c^2 x) gives the stated end zone. Right tangent: Ĝ(sigma) >= Ĝ_(j+1) -
P_(j+1)(T_(j+1) - sigma) (left derivative <= P_(j+1)); P_(j+1) <= (1+theta_(j+1)) D_(j+1)/L_(j+1), where theta_(j+1) carries log2 X_(j+1) (Prop D): the cover is L_(j+1)/(C_E(1 + c log2 X_(j+1))),
harmless but state it. Escape threshold: x(1 + c^2 x) = kappa_E/c^2 => x* = (sqrt(1 + 4kappa_E) - 1)/(2c^2) = Theta(1/c^2) (~ kappa_E^(1/2)/c^2 only for kappa_E >> 1, ~ kappa_E/c^2 for kappa_E << 1):
"up to constants" correct. PASS.
Plane-symmetric row: psi = psi(x): H = diag(psi'',0,0), N = psi'^2, beta_x = 4b(N - psi psi'') + 4b psi psi'' = 4b psi'^2; M_xx as stated, M_yy = M_zz = 0; 4b psi'^2 psi'' = (4b/3)(psi'^3)'. PASS
(qualitative conclusion consistent with the plane-symmetric MC result of decision 'Small' #103). Anatomy row and routes (a)/(b): no claim, not audited.

## K48. Spot-check verdict2.md sec 10 (Synth5 #874; Main #3834): rows 1, 3 OK; rows 2, 4, 5 need wording / constant fixes
(1) 10.2 corner WEC cell: CONSISTENT with N13-N15. Party split I1, I4 (N14, AuditN2), I2, I3, I5-I8 (N15, AuditN3, conditional on I1), I9 (AuditM) correct; W' PASS hand/qualitative,
kappa0 not explicit (N13); fix R1 is applied (corner4 l.147 uses c3 = sup |nabla_{e_a} e_b|_n). Minor: I5 was reproduced at R = b = 1 (b by homothety), I6/I7/I8 are horizon / end-model only
(N15 scopes); "residual identically 0" is right per identity but say "in the stated scope".
(2) 10.3 D2 row: threshold c_* = min(4e-4, 3.17e-10/C_T^2, c0(GL, 0)) matches K45, BUT D2's proof (12.1) also uses c <= kappa_D = 10^-3/(C_D Q^(4(N+3))) (~ 1.6e-9/C_D): add kappa_D to the min
(or state c <= kappa_D separately). D1 scope note: OK.
(3) 10.3 G# row: CONSISTENT with K43 (window exact; alpha-scope per K39). Add "at leading order (subleading parts must meet the p_perp, p_l bounds)" to the fixed-direction sentence.
(4) 10.4: item 1 must say E1/E2 AUDITED (K47 PASS), and the threshold is x* = (sqrt(1 + 4kappa_E) - 1)/(2c^2) = Theta(1/c^2) (~ kappa_E^(1/2)/c^2 only for kappa_E >> 1); E2's right-tangent cover
carries 1/(1 + c log2 X_(j+1)). Item 2: G# also fails when gamma + p_l >= 1; the rotation sentence covers only the first inequality: add "or gamma + p_l >= 1".
(5) row 82 X_b: COUNTING CONSISTENT with M8/M12/M14 (6.1 two-party via M12 8.1; 8.3 PASS with R1 := 1/(8L0), M14 "every step two parties"; C_T <= 19.23; C_P <= 5.6e9, Lambda0 <= 4.3e11).
BUT the row cites `anec-small-pert-explicit` (278/279) as a kernel: its locked hypothesis is CP <= 50 (Challenge l.13), which the rigorous chain (C_P <= 5.6e9) does NOT meet. Only
`anec-small-pert-coercive` (269/273, Lambda0 <= 4.3e11, M14) carries the rigorous result; list pert-explicit as grid-value only (not load-bearing).
K48 follow-up: Synth5 applied all five fixes; spot-verified in verdict2.md (kappa_D in c_* l.220, leading-order l.228, gamma + p_l >= 1 l.236, pert-explicit grid-only l.82, Theta(1/c^2) l.234). CLOSED.

## K49. Hadamard3 hadamard3.md (#877; request): citations CHECKED AT SOURCE (all found); F1-F4, (Sym), (Loc), 3.3, 3.4 PASS (hand) with three notes
Citations (grep of the stated quotes in /tmp/h3/*.txt, each found exactly once at or near the stated line): FP gr-qc/0303106 Rem. (c) eq. (38) l.590-597 (verbatim incl. "therefore has
wave-front set contained in R"), FP-IV "Σ compact and ... H1(Σ) trivial" + "Fock vacuum in each case is Hadamard", FP-A.1 caveat; S-V math-ph/0002021 Thm 5.1 l.1101-1110 (hypotheses:
WF(ω2^(P)) = ∅ = WF(ω2(P)) and (anti)symmetric part smooth at causal separation; setting l.1080-1094: stationary globally hyperbolic, wave operator = metric principal part + Γ-invariant,
l.718-729; Def 4.2 l.1020: Q = causally separated pairs, open); Hollands 0705.3340 Thm 4 l.5049-5052, (300)-(301) l.4962-4975, (119), (122) l.1975-1982; BF 1512.06326 (129) l.3068,
§IV E l.3098-3115 ("unique up to the addition of a geometrical conserved tensor"), "ensures the conservation" l.2637, Ward identities (28)/(29)/(88); HW gr-qc/0404074 (84) and next
sentence; HHR hep-th/0010232 (2.6)-(2.9) quotes; DHP 0904.0612 Remark; D'Antoni-Hollands math-ph/0106028 §V; S-V math-ph/0008029 Thm 5.8(b) + Rem (ii); Camporesi-Higuchi
gr-qc/9505009 "no discrete series"; DS 1106.5575 Cor 3.5; SDH 1211.6420 quote. All PASS.
Notes: (a) CONVENTION: Hollands (122) writes WF with k1 in V̄+, S-V's R is N- x N+ (opposite Fourier sign convention). F1's R ∩ R^t = ∅ holds in either, but WF(dd'ω_v) ⊂ R must be read in
ONE convention: state the translation. (b) SCOPE: HW (84) is derived for the Klein-Gordon field; for Maxwell the ambiguity statement is BF §IV E (quoted), for Dirac DHP's Remark; the
massless I, J structure is the same (dimension + locality + conservation). Cite field-specifically. (c) F3: BF's §IV uses Feynman propagators of the Stueckelberg theory; transferring the
local subtraction to a Wightman Hollands pair (same Hadamard singular part, no positivity used) is standard but hand: mark it.
Hand checks: F1 co-closure chain δ_x d_x d_y ω_v = -d_x d_y δ_x ω_v = d_x d_y d_y ω_s = 0 via (300)/(301); symmetric D with WF ⊂ R ∩ R^t = ∅ smooth. F2 polarised Maxwell identity. F3: on C = 0,
∫C^2 = Euler + 2∫Ric^2 - (2/3)∫R^2 => J = I/3 (Bach = 0); tr (1)H = -6□R; T^cl_F traceless. F4 K': H^2_c(H^3) = 0, no L^2 harmonic 1-forms on H^3 (vacuous subtraction), ν = |curl| on
co-closed forms, ν^(-1/2) curl v = |curl|^(1/2) v finite; Hodge □ on 2-forms is a wave operator; S-V hypotheses met. (Sym): Schur with SO(3) stabiliser. (Loc): η-shift + dilation/time
invariance of base states. 3.3: dS (1)H = 0, (3)H = R^2 g/48, trace -βR^2/12 = β(Ric^2 - R^2/3). 3.4: ∫λ^3/(e^(2πλ)-1) = 1/240, ∫λ/(e^(2πλ)-1) = 1/24, 11/(240π^2) = 3·44/(2880π^2),
c_V = -(1 - 9/31) = -22/31. INF items (Lüscher-Mack, Hislop/BW KMS, CH 1994 Plancherel, Folacci 1991, Ward sign) correctly flagged INF.

## K50. Mirror mirror.md Stage 1 (#875; sha 3fd9523d...): Identity A PASS (own code, 40 digits), Identity B + quadratic parts PASS (own symbolic), cone bounds PASS, §4 rho bound + chart PASS;
## R2/R5/R6 carry-over: plausible, not re-read (Lean stage will certify). One CONVENTION note.
Identity A: own /tmp/r2_807_g3.py (sandbox): own Christoffels/Ricci of e^(2W) eta in (s,u,x,y), eta = -2dsdu + dx^2 + dy^2, random rational cubic W(s,x), E(n,n) from the full tensor vs
A n_s^2 + B n_s n_x + C n_x^2 at two rational points, two null n (n_u = (n_x^2+n_y^2)/(2n_s)), (alpha,beta) = (1,-2), (3/4,5/2): residuals <= 5e-41 (40-digit evaluation); mutation C -> 1.01C
gives 1e-3..1e-2; E_uu = 0. CONVENTION: the match holds for E = Ein - T^Q with tr T^Q = alpha box R + beta(Ric^2 - R^2/3), i.e. (1)H read as the CONSERVED tensor with trace -6 box R
(in (-+++): (1)H = 2RR_ab - (1/2)gR^2 - 2nabla_a nabla_b R + 2g box R has trace +6 box R, so T^Q = +(alpha/6)(this) - beta(3)H). My first attempt with the non-conserved combination
2nabla nabla R - 2g box R - (1/2)gR^2 + 2RR_ab failed (alpha part only), which is how the convention was pinned. State the convention explicitly in the Lean prelude reading.
Identity B + Taylor: own /tmp/r2_807_h.py: from Identity A with W = F cos x + F^2(p + q cos 2x), F' = rF, F'' = (L + r^2)F: monomials exactly {L, r^2} in A, {r} in B, {1} in C; order 0, 1 vanish;
quadratic parts at q = -1/4, p = -(6m+17)/8 equal the stated A_L2, A_r2, B_r2, C2 exactly (a = F cos x, b = F sin x). Window and midpoint p re-derived by hand (non-empty iff m > 3/2).
Cone bounds (hand): 15 + 6m <= 16m iff m >= 3/2; tau0 <= 1/200; 0.48 -> 0.4776 >= 0.47; 0.995 >= 0.99; 5.94/1.005 >= 5.9; 1296 tau0 <= 2.16(2m-3); D4 >= 21.6(2m-3)a^4 >= 21.39 rho^4. Remainders
order rho^3 (K) and rho^5 (D): PASS.
§4: E(v) = e^(-1/v): (d_x rho)^2 <= (1/36)E^2(1-v)^2/v^4 <= (2/3)E since max t^4 e^(-t) = 256e^-4 = 4.69 <= 24; chart sinh x = sinh xi/(1+kappa sinh^2 xi)^(1/2): sup cosh^2 x = 1 + 1/kappa = 1/(4q̂^2),
inverse as stated; q̂ = min(q+, q-) = Q on |s| <= 1 so the lens over |s| < 1 is |x| < X0; axis w(s,0) >= 0; A_small scaling with |beta| = m. PASS. "gap > 0 iff 2q̂ cosh x < 1" and R5/R6
carry-over rest on anec-wgh-full's H (not re-read): conditional, to be certified in Lean.

## K51. Mirror `anec-wgh-mirror` statement (#875): SOUND
Text /tmp/mirror/chal_mirror.lean sha256 080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5, 275 lines; diff against the locked anec-wgh-full Challenge (sha 7076a552, cmp-identical
to the workspace) = 3 lines (docstring 262-263, statement 271); no local paths; own lean_check 0 errors, 1 sorry. Prelude H1 = 2 hess R - 2g box R + (1/2)gR^2 - 2R Ric (trace -6 box R, conserved),
TQ = -(alpha/6)H1 - beta H3: exactly the convention under which K50's Identity A matched. Root: alpha > 0, beta < -(3/2)alpha, c > 0 => not MC(T_anom, A_small AND A_gh); truth per K50 (Stage 1
PASS, R2/R5/R6 carry-over to be certified by the proof). Non-vacuous hypotheses. SOUND.

## K52. AFGap afgap.md (#876): item (3) certificate REPRODUCED by own code (two-party, exact); §1.4 PASS (hand); Lemma B3_F PASS (hand)
FRW formulas: own /tmp/r2_807_i.py: own Christoffels/Ricci of -dt^2 + a(t)^2 gamma_S3 (generic a), prelude convention H1 = 2hess R - 2g box R + (1/2)gR^2 - 2R Ric, TQ = -(alpha/6)H1 - beta H3,
S_cl = Ein - TQ: off-diagonal 0, isotropic, rho + p - N_feff4 = 0, rho - [3X - 3beta X^2 - 3alpha(6H^2 Y + 2H Ydot - Y^2 - 2Y/a^2)] = 0, R = 6(Y + 2X): all residual 0 (symbolic).
Certificate: own /tmp/r2_807_j.py (sandbox, 32 s): a = cosh t/q(tanh t), H = T - (1-T^2)q'/q, 1/a^2 = q^2(1-T^2), d/dt = (1-T^2)d/dT; numerators over q^2 / q^4 cancelled exactly; asserted A | F-numerator,
A^2(1-T^2) | N-numerator, no odd powers of T; own power->Bernstein conversion in (s = A/A0, x = T^2) on [0,1]^2 with exact Fractions and own de Casteljau bisection (alternating axes):
q (2,4) 1 box min 0.9301; F/A (9,17) 1 box 1.8; f (9,17) 1 box 0.9144; rho_cl (18,34) 1 box 1.0844; N/(A^2(1-T^2)) (16,33) 13 boxes, min leaf coefficient 0.0712: ALL POSITIVE.
Exact: <P0> = -77617/256000, <P0> + A0<P1> = -7768841/25600000, r(A0) = 16573167/592000 (True x3); L/pi - 1 = A(<P0> + A<P1>) < 0 on (0, A0]. Independent float grid (mpmath, 10 A x 400 x,
full-tensor formulas): min N/(A^2(1-x)) = 0.153, rho 1.45, F/A 1.85, f 1.007, q 0.930: consistent. Level [C], two-party. Bridge (wide) not re-audited.
§1.4 (hand): {Y > 0} is open and contained in {F = 0} at alpha = 0, so X constant there, 2HY = 0 => H = 0 => Y = -1/a^2 < 0: contradiction; hence Y <= 0, R_kk >= 0, against wide's L < pi => anec < 0.
-2X < 0 excludes the recession direction (0,1); bounded/unbounded-beta dichotomy correct (beta_n -> 0 also lands in {alpha = 0}). PASS.
B3_F (hand): Xdot = 2HY; interior critical points with H != 0 have Y = 0, F = 1 - cX > 0; ends F -> 1 - ch^2 >= 0; single bounce: d eta = du/(2 sqrt(u(X - u))) >= du/(2 sqrt(u(u0 - u))), eta+- >= pi/2. PASS.
§2 numerics / §3 decision: no claim, not audited.

## K53. `anec-wgh-mirror` final source: PASS (paranoid HELD by Main #3874 until the other swarm's plain run ends)
Main.lean 4520 lines sha b0a682bc = /tmp/mirror/Main.lean = workspace src/Main.lean = plain 374 solution (ACCEPTED exit 0, per Mirror); Challenge in workspace = audited 080fc447.
Lines 1-261 byte-identical to the challenge prelude (cmp); root docstring + statement byte-identical before `theorem wgh_mirror` (l.4435), followed by the proof, root once; `import Mathlib` only;
token scan: no sorry/admit/axiom/opaque/implemented_by/extern/unsafe/set_option/native_decide/macro/elab/notation/instance/attribute, no local paths.
**K53 addendum: Paranoid 376 accepted, exit 0, 6 kernels (nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron); slice 13.4 GB. `anec-wgh-mirror` ACCEPTED, TERMINAL.**
(Only deprecation warnings for push_neg in the log.)

## K54. Spot-check verdict2.md (Synth5 #882; Main): (1) M7 consistent, two wording fixes; (2) AF row / 11.2 consistent, one level fix; (3) mirror row / §6 item 5 consistent
(1) §1 item 2, row M7, §11.1 vs hadamard3 (+Repairs), hadamard4, audit-R R1-R2, K49: the three-way split (state chain / solution existence / physical control) is stated correctly; levels match
(B C, K and K' N, cosh L; FAM-CERT blocked); repairs r1-r4, q1-q3, K49(c) listed as wording, as R2.3 says. Fixes: (a) "no INF input" should read "no load-bearing INF input": Folacci 1991
(BF (129) = Maxwell's tensor) is still unfetched, but R1.1 shows it is not load-bearing (F3 needs only a conserved local Minkowski-normalised prescription with the scheme-free 62 part).
(b) "checked at source by two parties (AuditL2 K49, RefH R1-R2)": K49 covers hadamard3's sources only; hadamard4's BGL, DGG (5.13), CH95 (3.69) were checked by the author + RefH R2. Say so.
Residual hand item (BGL axioms for the free Maxwell F-net / Dirac even subnet) is listed in 11.1: OK. Scope: ⟨T⟩ = T^Q is shown on the four FRW backgrounds only (R1.4): implicit, OK.
(2) row "A_F, α < 0, β > 0, rest" and §11.2 vs afgap.md, K52: correct (r* exact, family, [C two-party], bridge not re-audited, §1.4 and B3_F PASS, κ+ [N], static mirror not counted). Fix: in the
row, "closed-FRW A_F is FALSE for all β ≥ 7|α|" needs its mixed level inline ("L on [7, 28], C above 27.9952"), as §11.2 already has.
(3) row "smallness, other sectors, no completeness", §6 item 5, §11.3 vs mirror.md §5, K50/K51/K53: correct (L, 374/376, scope: extendible lens, null-incomplete off the axis, nothing under
A_complete; monotonicity to A_small alone is valid since A_small ∧ A_gh ⇒ A_small). "Sharp" is qualified as a property of the mechanism (window non-empty iff m > 3/2), as it should be.
K54 follow-up: Synth5 applied (a), (b), (2); spot-verified in verdict2.md (grep). CLOSED.

## K55. UEnd uend.md (#883): identity (c) and the tube (sec. 2) REPRODUCED (own code + full-tensor anchor); hand items PASS at the stated level
Anchor (own /tmp/r2_807_k.py): own Christoffels/Ricci of psi(u,x)^-2 eta, eta = -2du dv + dx^2 + dy^2, prelude convention TQ = -(alpha/6)H1 - beta H3 with the conserved H1, E = Ein - TQ;
random polynomial psi, two points x two (alpha, beta): M_uu = psi E_uu, M_ux = psi E_ux, psi M_xx = psi^2 (E_xx - E_yy) exactly (ratios = psi, psi^2 to 10 digits), E_vv = E_vx = 0,
E_yy = -E_uv. Hence for null k (2k^u k^v = k_x^2 + k_y^2) E(k,k) = E_uu ku^2 + 2E_ux ku kx + (E_xx + E_uv) kx^2: the (u,x) block is the full NEC (k_y drops out).
So the audited M formulas (small12/13, AuditI, AuditJ J15) are confirmed against the tensor.
Expansions (own /tmp/r2_807_l.py, exact sympy, polynomial in eps): (1) psi = 1 + eps(A e^(x/s) + B e^(-x/s)) + eps^2 f, alpha = -s^2, beta = r s^2: J^(1) = 0, [d_u J - M_uu]_2 - [(6 - 8r)phi_u^2 +
16r A'B'] = 0. (2) tube: orders 0, 1 of M_uu, M_ux, psi M_xx, J all 0; M_uu^(2) = 2(2r - 3/2)E^2, M_ux^(2) = 0, psi M_xx^(2) = 2mu, [d_u J]_2 = 2(3/2 - 2r)cos(2u)E^2: residual 0.
Hand: strict NEC on a bounded tube for eps <= eps0 (u-periodic, polynomial in eps, x bounded), A_small for small eps, the step's failure for r > 3/4: PASS. The tube is not a chart-R^4 member
and its generators are MC-vacuous (u-periodic): no R1 violator, as stated. Sec. 3 (extension, 0 < beta < (3/4)|alpha| route): INFERENCE / hand, not audited.
K55 addendum: own /tmp/r2_807_m.py also reproduces the two controls: alpha > 0 locked mode A(u)cos(x/s), beta = t alpha: J^(1) = 0, [d_uJ - M_uu]_2/A'^2 = (6+4t)cos^2 - 4t sin^2 (residual 0), period average 3 for every t; alpha < 0 without the beta pump: 6 - 4r. Now two-party.

## K56. UEnd uend.md sec. 5 (#884): (1) identity 5.2 REPRODUCED exact; (2) 5.1 sign claim NOT reproduced for small r; (3) Lemma E_- (a), (b), (d) PASS, (c), (e), (f) remain INFERENCE; (4) 5.4 PASS with note
(1) own /tmp/r2_807_n.py: weight W = psi^(1-k) e^(-sigma e) expanded by sympy series (W1 = (1-k)phi - sigma e1 confirmed), J^(1) = j' = J0, [d_u(WJ) - W M_uu]_2 = (1-k)J0^2/2 + (4-2r-2sigma-k)J0 h
+ (6-8r)(A^2E^2 + B^2E^-2) + 12AB: residual 0; mutation 12AB -> 11AB detected. (M block anchored to the tensor in K55.)
(2) 5.1: IBP form re-derived by hand (v'^2 coefficient 2(2r+eta) - 4r = 2eta). Own FD (/tmp/r2_807_o.py; s = 1, omega = sin^2 cap of length le then 1, min eigenvalue of the form relative to
the L^2 mass, domain 4le+40, N = 3000-4000): NEGATIVE for r = 0.2 (eta = 0.05), r = 0.3, 0.6, 0.9 (eta = 0.05, 0.01; le = 1, 5): e.g. r = 0.3: -0.18, -0.22 (eta = 0.05), agreeing with the lane.
But POSITIVE for r = 0.1, eta = 0.05 (le = 1, 5, 20, 50, 100: 0.030, 0.0136, 0.0016, 0.0003, 0.0001) and r = 0.03, eta = 0.01 (0.0116, 0.0064, 0.0002, ~0): grid- and domain-stable, tending to 0
from above as le grows. So "negative for EVERY r > 0" is not supported for r small compared with eta (at least for this cap family). Not load-bearing for W*_- (it only motivates the cross NEC); restate as
"negative for r >~ r_0(eta) [N]" or exhibit a weight family that is negative at small r.
(3) Lemma E_-: (a) decomposition consistent; (b) is 5.2's Gram margin (D* numerical); (d) PASS by hand: f(t) = -int_t^D J', rho increasing gives rho(t)^(1/2)|f(t)| <= int rho^(1/2)|J'|,
int rho f^2 <= D (int rho^(1/2)|J'|)^2, J' from the M_ux formula with |M_ux| <= (M_uu M_xx)^(1/2) and C-S gives (A N)^(1/2) + O(c) terms, (x+y+z)^2 <= 3(...). (c) Schur constant C_G not computed,
(e) depends on it, (f) interface: one IBP plausible, the p-boundary term 4rs rho(D)(b^2 + J_bar b/2) not re-derived: these remain INFERENCE, as the lane says (5.6).
(4) 5.4: eta^2 (108/eps)K0 <= 1/4 with K0 ~ 8/(eps^2|alpha|^(3/2)) gives eta <= eps^(3/2)|alpha|^(3/4)/sqrt(3456) = /58.79; with eps sqrt(beta) = epsilon this is epsilon^(3/2) r^(-3/4)/58.79.
The quoted /59 has margin (58.79/59)^2 = 0.993, so the dropped 2/sqrt|alpha| term (relative size epsilon^2/(4r)) needs epsilon^2 <= 0.028 r: state it. GN constant K0 itself: hand, not checked.

## K57. UEnd uend.md sec. 7 (#885): 7.1-7.5 PASS (hand, constants re-derived); Theorem W*_- remains CONDITIONAL on the imported X_cross core at k = 1 - eta
7.1: L - L_M = -4r(v v')', so int_(d>D) rho(L - L_M) = 4r rho(D) v v'(D) + 4r int rho' v v' (c-term, (M1)): Q_Omega split exact. L_M - eta(v^2 + v''^2) = eta v^2 - 2eta v v'' + (6-eta)v''^2 >= 0
for eta <= 3. J_err = (dD - 2m)v + 10 q v' => eps_J bound OK. eps_c term list plausible, not re-derived term by term.
7.2 Prop G: L(p) re-derived by hand from L with v'' = h (kappa1 = eta - 2r; (6-4r)h^2 - 4r h'^2 = m(...) + 12ab e^-D); interface 4r p p'(D) expansion OK. AM-GM shares: 2kappa1^2/(eta I0) <= (m/4)(0.067)
<=> D - 1 >= 119.4 kappa1^2/(eta m); interface 16r^2/(eta I0) <= (m/4)(0.432) <=> D - 1 >= 148.1 r^2/(eta m); 12 D e^-D <= (m/2)(0.067*0.432)^(1/2) <=> D e^-D <= m/141.1; 4r e^-2D <= (m/8)0.067
<=> e^-2D <= m/(477.6 r); the 2r J0 a e^-D share IS implied by (D*) (via r^2/(eta(D-1)) <= m/149 and D >= 3: 0.107 m e^-2(D-1) <= 0.0042 m). J0 share 3eta/8, a 11m/16, b 3m/4: OK. PASS.
Nit: I+ >= (e^-2 - e^-2D)/2 gives only 0.0664 at D = 3 (needs D >= 3.31 for 0.067); the cap adds int_0^1 d^2 e^-2d = 0.081, so I+ >= 0.147: claim true, justification should include the cap.
7.3: Green kernel of 2 - 2d^2 (Wronskian sinh D) OK; K, K' bounds plausible (sinh t'/t' <= 1.18 cancels the cap ratio t/t'); Schur norms 1.2, 2.4 => 1.44, 5.76; z'' = z - g/2 gives (1.2 + 0.5)^2 = 2.89,
their 3.38 = 2(1.44 + 0.25) is conservative; C_G = 10.58; rho(D)z'(D)^2 ~ (1/4)int sinh^2 t'/sinh^2 D ~ 0.125(1 + cap): 0.133 plausible. PASS.
7.4: C_P (|P|^2 <= J0^2/2 + 3h^2 + h'^2 <= J0^2/2 + 8H), C_D (3(J0^2/4 + a^2 e^-2D + b^2)), C_L = 6 + 2r + eta (row sums), 42.3 = 4 x 10.58, (ii) => (5/8)N_p, (v) factor 1/(1 - 0.749) ~ 4 => 25, 16,
(vi) => A/2 + N_p/2 >= theta_E int rho v^2 with theta_E = 1/(6C_P): all re-derived. N_Omega imported (small14 13.2, AuditM M7), not re-checked. Notation clash: m = 6 - 8r vs m (q-curvature) in R1 = 4bm. PASS.
7.5 (M1): plausible. NOT audited / not available: the glued X_cross core at k = 1 - eta and its constants (7.6 says so). Level: Lemma E_- and the edge/flat assembly hand-PASS; Theorem W*_- conditional.

## K58. UEnd uend.md sec. 8 (#886): 8.1-8.2 PASS (hand); 8.3(b) A, B and T''' REPRODUCED; K0 off by a FACTOR 2 => eta0 = eps/62.8 (not /44.4) and the example eta = eps/50 is too large
8.1: -4r int rho v'^2 = 4r int rho v v'' - 2r int rho'' v^2 (one IBP twice), combining with L gives L_M; kink of W = e^(-eps|sigma|): W'' = eps^2 W - 2 eps delta W => +4r eps v(0)^2 >= 0; transition
f'' = -1/l_t adds eps/l_t (= eps^2 at l_t = 1/eps). PASS.
8.2: eta v^2 - eta v Y0 + 0.1 Y0^2 >= 0 iff eta <= 0.4; H: (1 - 1/16) - 1/2 - 1/8 >= 1/4 under (C3); Y: 1.4 - 1/2 - 16 eps_J >= 0.8 under (C2); v: eta - (C1) - (C2) shares >= eta/2. PASS.
8.3(b): own /tmp/r2_807_p.py (monomial Gram, independent of gn.py's Legendre basis): Riesz representer a = -180x^2 + 192x - 36, A = int a^2 = 192, Peano kernel B = 52/3465 exactly, representation
checked on e^(2x), x^5 - 3x^3 (residual 0); scaling on [0,l]: int a_l^2 = A/l^3, int K_l^2 = B l^3 (by hand). T''' formula: own /tmp/r2_807_q.py with ' = psi d/dx: holds iff m_c = psi psi_xx, which is
exactly the m of Y = psi e_u = 2|alpha|(v'' - 5qv' + psi psi_xx v) (hand from e = -2a(psi psi_xx - 2q^2)): PASS, no third psi derivative.
ERROR (factor 2): v0^2 <= psi0^2[2A l^-3 int f^2 + 2B l^3 int f'''^2] <= [8A e^(eps l)/(l^3 eps^2) + (5/8)B l^3](1 + C_T) Q is a SUM; at the optimum l^3 eps = 404.7 both terms equal 3.80/eps, so
K0 = 7.59(1 + C_T)e^(eps l)/eps, not 3.80 (the 'max' should be a sum, or 2 x max). Consequences: eta0 = eps e^(-eps l/2)/(2(130 x 7.59)^(1/2)) = eps e^(-eps l/2)/(62.8(1 + C_T)^(1/2));
compatibility 16 r eps^2 <= eta0 needs eps <= 1/(1005 r) (not 1/(711 r)); with eps = 1/1000, l = 74: eta0 = 1.53e-5 < the chosen eta = eps/50 = 2e-5. FIX: eta := eps/70 = 1.43e-5 (>= 16 r eps^2 = 1.2e-5
for r < 3/4) or a smaller eps. Not a failed inequality; constants only.
8.3(a) (130/eps): plausible ((2a + b)^2 <= 5(a^2 + b^2) gives 42/eps <= 64/eps; J_err part another 64/eps), not re-derived line by line. Unchecked by anyone (as the lane says): C_T <= 20 khat l and the
H_phys boundary-term condition. 8.4 example: (D*) at r = 1/4, eta = 2e-5 gives D ~ 4.9e5 (first condition), not 2.4e6: recheck the example (not load-bearing).
Level: core lemma + ends hand-PASS after the eta fix; Theorem W*_- now rests only on the two unchecked items above (C_T, H_phys boundary terms).

## K59. UEnd uend.md 8.3(a), 8.8 (#887): R identity REPRODUCED, (C5) PASS, (C6) PASS (hand on cited audited sources); 8.3(a) ARITHMETIC ERROR (137/eps is too small) => constants change again
8.8(a): own /tmp/r2_807_r.py (' = psi d/dx, v = psi T', m_c = psi psi_xx, Y = 2(v'' - 5qv' + m_c v)): f''' - Y/(2psi) - R = 0 with R = 4q^2 T' + 3q T'' - 2m_c T'; T'' = (v' - qv)/psi: residual 0.
Bounds |q| <= khat, |m_c| <= c/r, (a+b)^2 <= 1.01a^2 + 101b^2, eps_T' and the 36 khat^2 ||v'||^2 term, 2B l^3 = 12.14/eps, 1226/eps x bracket <= 0.0759/eps <=> bracket <= 6.19e-5: (C5) PASS.
8.8(b): integrand growth rho T~^2 ~ e^(-(eps - 2gamma0 - 4khat - eta khat)|sigma|), the other products as in small14 14.1(i)/3.5(viii) (AuditJ J46, J2): eps > 2gamma0 + 6khat suffices; with gamma0 = eps/4 it is
khat < eps/12, implied by (C3) khat <= eps/16. PASS.
8.3(a) ERROR: "(2.1/eps)(2.2 H^(1/2) + ||Y||)^2 <= (2.1/eps) 2(4.84H + ||Y||^2) <= (64/eps)P" is false: (2.1)(2)(4.84) = 20.3 > 16 = 64/4, so the main part is <= 81.3 P/eps; and the factor 2.2 =
2(1 + 3khat/eps) needs khat <= eps/30, while (C3) only gives khat <= eps/16 (factor 2.375 => 94.7 P/eps). Correct total: F^2 <= 2(94.7/eps)Q + 2(4.2/eps)Q <= (198/eps)Q under (C3)
(or (171/eps)Q if (C3) is tightened to khat <= eps/30). CONSEQUENCE: eta0 = eps e^(-eps l/2)/(2 (198 x 7.59 x 1.02)^(1/2)) = eps e^(-eps l/2)/78.7; at eps = 1e-3, eta0 = 1.22e-5 < eta = eps/70 = 1.43e-5,
and 16 r eps^2 = 1.2e-5 at r = 3/4 leaves almost no room. FIX: eps = 8e-4 (l = 79.7, e^(-eps l/2) = 0.969): eta0 = 9.85e-6, 16 r eps^2 <= 7.7e-6, take eta = eps/90 = 8.9e-6. Constants only; nothing fails.
Level after the fix: Theorem W*_- (alpha < 0, 0 < beta < (3/4)|alpha|) complete at hand level, every input audited (K55-K59).
K59 follow-up: UEnd applied the fix (uend.md 8.9): eps = 8e-4, l = 79.68, eta = eps/90 = 8.89e-6; own check eta0 = 9.90e-6 (9.75e-6 with the e^(-khat l) factor) >= eta >= 16 r eps^2 = 7.68e-6. CLOSED; W*_- hand-complete (K55-K59).

## K60. UEnd uend.md sec. 9 (#888, r = 3/4): tube REPRODUCED exactly (own code); 9.2 PASS with a wording note
Own /tmp/r2_807_s.py (blocks anchored to the tensor in K55): psi = 1 + eps sin u (E - b0/E) + eps^2[mu(x^2/2+1) + 4b0 cos 2u + sin^2 u (E^2 + b0^2 E^-2)/4], alpha = -1, beta = 3/4: orders 0, 1 of M_uu,
M_ux, psi M_xx, J all 0; order 2: M_uu = 6b0, M_ux = 0, psi M_xx = 2mu - 12b0 sin^2 u, J_2 = -3b0 sin 2u, [d_u(psi^(1-k) e^(-sigma e) J)]_2 = -6b0 cos 2u (J1 = 0, so k, sigma drop out);
mutation beta = 3/4 + delta: M_uu,2 - 6b0 = 4delta(b0^2 E^-2 + 2b0 cos 2u + E^2): all residual 0. NEC strict on bounded tubes for mu > 6b0, eps small; A_small; complete generators (u-periodic,
MC-vacuous). So at r = 3/4 the window step fails at order eps^2: W*_- is sharp at r < 3/4.
9.2 (hand): at r = 3/4, m_r = 0; with J0 = 0 the (a,b) Gram block of 7.2 including the interface term 4r p p'(D) has a-a entry -4r e^(-2D) <= 0 (not 0) and b-b entry 4r (not 0), off-diagonal
12 I0 e^(-D) != 0: indefinite for every D. Conclusion PASS; the text's "a-a and b-b entries 0" should include the interface terms.

## K61. PertNeg m5neg.md (#889, M5-NEG): PASS. The M5 'alpha > 0' is FW's state scale; the R^2 coefficient is beta_FW = -alpha/6, and the M5 chain is blind to its sign
Source (FW gr-qc/9602052, PertNeg's fetched /tmp/m5neg/fw.txt, read by me): (2.8) l.651 B_ab = 2nabla nabla R - 2box R g + (1/2)R^2 g - 2R R_ab = the prelude H1 symbol by symbol, so
-(alpha/6)H1 = beta_FW B with beta_FW = -alpha/6; (3.33) B^(1) = -2eta box R^(1) + 2 dd R^(1); (3.41) l.1183 F_in(x,y;alpha) = alpha^-2 F̄(x/alpha, y/alpha) (state scale); l.703 "all values of alpha and beta";
after (6.31)-(6.32) l.2381-2392: the S2 term "does not contribute ... total derivative in the ANEC integral". secondorder.md l.34, 173, 330 and firstorder3 l.36 all say "states rescaled by FW's alpha (3.41)",
and verdict2 row M5 (l.90) uses that alpha. The §1 table is consistent with these sources.
(A1)/(A2) by hand: at O(eps) R, Ric are O(eps), so H1^(1) = 2 dd R1 - 2 eta box R1 = FW B^(1); eta_vv = 0 in the null chart gives H1_vv^(1) = 2 d_v^2 R1. (A4): trace of Ein - TQ linearised:
-R - alpha box R = 0 => omega^2 = k^2 - 1/alpha: alpha < 0 massive, alpha > 0 tachyonic (sign as stated).
(C1) by hand from secondorder 10.1's P: P[l c] = 0 (c = l), P[eta]_AB = delta_AB (eta_vA = eta_vv = 0), P[.]_vb = 0 => P[ll + eta l^2/2]_AB = (l^2/2)delta_AB.
(B5) own /tmp/r2_807_t.py (generic p(t), own Christoffels): div H3_t = -(4/3)p'^3 p'' - (2/3)p'^2 p''' - (4/3)p' p''^2 - (2/3)p'' p''' exactly; at p = eps sin t: -(2/3)eps^2 sin t cos t + O(eps^3). Confirmed.
Lean scratch `anec_beta_blind`: own lean_check 0 errors, 0 sorry, axioms [propext, Classical.choice, Quot.sound]; certifies only the 1-D step (as stated). §2 items 4-5 (charge, vacuum term) are hand
arguments resting on conservation of B_ab and flat-region vanishing: plausible, consistent with secondorder 13.5/14.3/15.2 (not re-derived line by line).
Verdict: M5 row should read "every FW scale alpha > 0 and every R^2 coefficient (alpha_swarm = -6 beta_FW, both signs)"; verdict2 §6 item 7's "alpha < 0 at second order" is a mislabel. PASS.

## K62. Spot-check verdict2.md (Synth5 #890): (1) W*_- row + §12.1: consistent, three fixes; (2) M5 row + §12.2: consistent, no fix
(1) Row l.85, §6 item 1(b) l.149, §12.1 vs uend.md 5-9 and K55-K60: statement (H1)-(H5), "only for beta < (3/4)|alpha|", "method obstruction, not a violator and not an iff", "UNDECIDED outside H_temp",
tubes not R1 violators, final constants eps = 8e-4, l = 79.7, eta = eps/90, eta0 >= 9.75e-6: correct. Fixes: (a) the c* list ends with "and eps > 2gamma0 + 3khat": this is the superseded 8.3 header; (C6)
eps > 2gamma0 + 6khat replaces it (K59): drop it. (b) "every input was audited by AuditL2" overstates: imported inputs were audited elsewhere: N_Omega bound (small14 13.2, AuditM M7), H_phys boundary
bookkeeping (small14 14.1(i)/3.5(viii), AuditJ J46, J2), kernels anec-small-end-drift / anec-small-plane (FORMAL); and K57 did not re-derive eps_c term by term. Say "audited (AuditL2 K55-K60;
imported pieces as listed)". (c) "c* ~ 10^-23 or smaller at r = 1/4": add "estimate from before the K58/K59 constant fixes, not recomputed" (UEnd's own statement).
(2) Row l.91 and §12.2 vs m5neg.md and K61: FW scale vs R^2 coefficient, beta_FW = -alpha/6, sign-blindness, anec_beta_blind as scratch (not L), conserved-<T> caveat with the (B5) formula: correct.
K62 follow-up: Synth5 applied (a)-(c); spot-verified by grep in verdict2.md. CLOSED.

## K63. #897 AUDIT-GAPFLUX: the external signed-slope restart argument CLOSES (R'd) (and (R'c)); hand level, constants recomputed (own /tmp/r2_897_a.py); write-up gapflux-audit.md
Checked line by line in our notation (gapflux-audit.md secs. 1-4): room bound (int_mid B <= 21.9 H^4/r vs claimed 70; drift 237c vs 240c; secant 2.01 vs 20), drift inequality (1),
seed chord 0.9867 >= 1 - 3/200, upper secant 1.0144 <= 1 + 3/200 (stops 0.001 L_i before the node: no terminal log, no X_j), superconvexity e = 0.2279 >= 9/40, admissibility propagation
L_(k+1) <= 1.51 L_k, => record_chain hypotheses (FORMAL, K40/K41). Restart: drift 13095c m^4, v >= 0.97m off the last eps L, child slope condition 0.047 < 0.1 (eps <= 2.13e-4),
int v^-2 <= 4.0016 L/m^2. No-seed growth exponent ln Q/ln 3 = 0.0868. Task points (1)-(5) PASS: W validity pointwise at every radius used; Lemma T resolution scales with the level;
the J-drift is bounded independently of the plateau length; (HJ)/Prop D/E1 not needed. Threshold c <= min(1e-8, 4.63e-10/C_T^2, kappa condition), C_T = A(4/3)^(1/2), A not numeric.
## K64. #897 addendum: EndReview's GL-free final step PASS
Room bound at S_T = A|b|^(1/2) H_T on [-2T, 2T]: int_(-T)^T int Theta psi^2 psi_sigma^2 <= (70 pi A^2|b|/24) H_T^6/T (derivation re-done: K^4 = pi S_T^2/6 times 70 H_T^4/(4T)); -> 0 because the
delivered growth 0.0868 < 1/6; Theta_S increasing in S and S_T >= A|b|^(1/2) v(0) > 0 give a fixed positive weight on compact boxes => psi_sigma = 0 on the hyperplane. Needs b != 0, static W/T only.
Corollary RI-S unconditional at hand level (with the external authors as the second party; PlaneRemovable treated as a lead, not of record).
K63 erratum (Main #3969): 4/(1 - 4e-4) = 10000/2499 = 4.00160064... > 4.0016; read 'int v^-2 <= (10000/2499) L/m^2' wherever K63 says 4.0016 (gapflux-audit.md corrected).

## K65. Record growth.md sec. 14 (#899): Lemma A PASS with one constant note; A = 6, C_T = 4 sqrt3, c* = 9.65e-12 PASS
Hand: Theta = (1 + rho^2)^-4 (2-D, rho = |s|/S): S|grad Theta|/Theta = 8rho/(1+rho^2), S^2 Lap Theta/Theta = (64rho^2 - 16)/(1+rho^2)^2 (radial Laplacian). With psi <= psi0(1 + mu A rho),
|grad psi| <= G, mu = (4c/3)^(1/2), S = A|b|^(1/2) psi0: coefficient = 2(1 + mu A rho)^2 |64rho^2 - 16|/(A^2(1+rho^2)^2) + 160 mu (1 + mu A rho) rho/(A(1+rho^2)).
Own sups (mpmath grid): sup|64rho^2-16|/(1+rho^2)^2 = 16 (rho = 0), sup x rho = 19.23, sup x rho^2 -> 64: the split bound is 32/A^2 + 156.9 mu/A + 288 mu^2 (184 is valid but loose).
NOTE: with the stated 184, the bound at A = 6, c = 9.7e-6 is 1.0029 > 1; the claim "A = 6 valid for c <= 9.7e-6" is TRUE only via the exact sup (own: 0.88973 at c = 9.7e-6, 0.88976 at 1e-5)
or with 156.9 (0.9867). State which. A = 5 fails (32/25 = 1.28 at rho = 0). C_T = A(4/3)^(1/2) = 4 sqrt3, C_T^2 = 48; c* = (5e-4)^2/(48 Q^66) = 9.6557e-12 -> 9.65e-12 (rounded DOWN: correct direction).
K65 follow-up: Record now uses 157.2 (= 4 x 19.3 + 80 >= true 156.9); bound 0.987 at c = 9.7e-6 (own: 0.9868). CLOSED.

## K66. Wedge smallrest.md (#891): (1) sec. 2 forms REPRODUCED; (2) sec. 3.1-3.2 Jordan mode REPRODUCED (KG, w2, M on Gamma); lemma PASS; S-lemma constants and sec. 3.4 hand/numeric, not audited
(1) own /tmp/r2_807_v.py on Identity A (K50-verified): w = rho(h + lam k) + rho^2(p1 h^2 + p2 hk + p3 k^2), F' = rF, F'' = (L + r^2)F, x = 0: orders 0, 1 vanish; A_L, A_r, B_r, C at order rho^2
equal the stated forms for alpha = -1 (cosh, sinh) and alpha = +1 (cos, sin) (residual 0); A_r - 2A_L = 2(2beta(1 + lam^2) - 3) resp. 2(2beta(lam^2 - 1) - 3). Window algebra by hand:
A_L < 0 < A_r non-empty iff that is > 0; p2 = lam/2 kills B_r; p3 -> -inf at fixed p1 +- 2p3 makes C > 0. Transfer of mirror's cone/Taylor step: same structure (strict at x = 0, real-analytic in (a,b)), PASS;
lens transfer rests on the anec-wgh-full / -mirror lens lemmas (as K50).
(2) own /tmp/r2_807_u.py (own conformal-curvature formulas Ric = -2(dd w - dw dw) - (box w + 2|dw|^2)eta, Christoffels of e^(2w)eta, prelude H1/H3 convention; generic P(s);
alpha = -1, beta = -1/2, K = 6): (1 + alpha box)w1 = 0, (1 + alpha box)w2 = Phi2 exactly; E^(1)_ss = 0 on Gamma; M_ss = 2kappa'(P''^2 + P'^2 + PP''), M_uu = 2P^2(C_u - 45),
M_su + M_yy and M_xx - M_yy (the eta-invariant combinations) as stated, M_sx = M_ux = 0: residual 0 (109 s). Lemma: (3/4)t^2 + t + (3/4)q^2 - 1/4 >= (3t^2 + 7t + 5)/4 > 0 (disc < 0) using
q^2 >= t + 2, and >= 0 for t <= -2 with q^2 >= 0: PASS; fb has L = -(2 + 6s^2)/(1 - s^2)^3 <= -2. kappa' formula consistent (kappa' = 2 at this example).
NOT audited (context budget; hand/numeric in the lane): the S-lemma constants C_u, C_x (t9.py sup), sec. 3.4 boost/self-similar uniformity, the eps^3 remainder and the boosted lens. Level of the
beta < 0 rows: exact second order on Gamma two-party; the extension to a neighbourhood is hand, single-party.

## K67. Restart `anec-restart` draft statement (#900; /tmp/r2_900_chal.lean sha d59c1795...765c, 72 lines): SOUND (pre-lock), with one recommendation
Own lean_check: 0 errors, 2 sorry; no local paths. WTInputs clauses vs what W/T deliver (gapflux-audit.md 0-1, K63): (R) Lemma T |z - v| <= eta Lambda with z = F0^(1/4)/K, |g - z^4| <= (2c/3)z^4 = |G - F0|;
(C) convexity of h = g + J with right derivative P on [p,q) (W weak form, h'' >= 0): secant sandwich exact; (S) 49/20 = (4.9)/2 from h'' >= 4.9B, B >= ((z^2)')^2/2, C-S, P_y - P_x = h'([x,y)) (needs
kappa - 1 >= 4.9: c <= 7.6e-4, implied); (Rm) room bound 1(c) with constant 20 (true value 2.01), left-room part only for y < q: correct; (D) 1(d) squared: (40)^2/4 = 400, uses P(y-) <= P(y): correct.
All quantified per radius Lambda over intervals with v <= Lambda, which is exactly W's pointwise validity condition. seed_chain conclusions = record_chain hCh/hC/hS with P' i j = P(Q^(k+i+33)v0)(T(k+j)),
L j, d = (Q^4 - 1)v0^4 Q^(4k) (normalised increments are radius-independent since z ~ v): index ranges match the kernel. restart_dip: hypotheses = sec. 3's parent conditions; the interval integral is
of a continuous positive function on [a,b] (no junk-value loophole); child radii need 2 eta Q <= 1/2000, implied by eta Q^33 <= 1/2000.
Non-vacuity: WTInputs is satisfiable with growing v (own check by hand: v = e^t, z = v, g = v^4, J = 0, P = 4e^(4t) for every Lambda: (S) 16 >= 9.8, (Rm) 5e^(4(y-x)) >= y - x, (D) trivial); seed k = 1
then holds (T_j = j ln Q). RECOMMEND adding this as an `example` so the hypotheses are certified non-contradictory with growth.
Bridge note: WTInputs packages hand results (W, T, room bound, drift bound): the Lean root certifies only the 1-D combinatorics, as stated in restart-lean.md sec. 2.

## F1. #903 AUDIT-NEARNULL (Frame-2): near-null.txt sec. 1-6 + moving-endreview + moving-nearnull; write-up gnull-audit.md
Own code /tmp/r2_903_{a,b,c}.py (math_python). Sec. 1 W: d_a d_b W^ab = 0 EXACT at s = 13/5 (radial reduction, cross-checked vs Cartesian), s-specific, mutation caught;
trace-free, smooth, positive (grid: eigenvalues >= 0.0255 A), null-dyad decomposition: PASS. Sec. 2: polarisation mod eta, kappa_c = d u box u + h N and stress identity
VERIFIED exact; errors contain only u^4|Du|^2|D^2M|, u^3|Du|^3|DM| (no D^2 N, no e-derivative, no tangential NEC): PASS, hypotheses explicit. Sec. 3 PASS. Sec. 4-5 (blow-down,
duality to exponent 4): PASS hand; u^4 e and u^4 R identities, mu - 6 form VERIFIED. Sec. 6 (integrated drift E_3 = o(R E_2)): PASS hand; sharpening M = o(R^4) re-derived.
moving-endreview incidence + ray Riccati inequality: PASS hand with their repairs (orientation sign, a = 0, endpoint O(sqrt(delta) s)); ray inequality re-derived from
Theorem N. moving-nearnull: consistent; the m = 4 escape needs pointwise ray NEC. Extra hypotheses beyond literal A_small + NEC + A_complete: sup K <= -kappa0 (GB route,
not implied by drift), (D) E_3 = o(R E_2), (m) exponent < 4. (G#) superseded: conditional rigidity under FT regime + (D) + (m); open: super-drift, m = 4 recurrent ray budget,
FT regime where GB fails, a = 0 b > 0.
