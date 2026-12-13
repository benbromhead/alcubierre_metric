# small16.md — the gradient bound and the timelike pump, re-derived covariantly (task #420, SmallN; auditor AuditJ)

Tags as decisions.md item 2. Notation as small13 sec. 6: g = psi^-2 eta on R^4, e = -(a/3)R, a = alpha, b = beta, lam = 3+2b/a,
N = eta(dpsi,dpsi), V = d(psi psi_k). NEW: P := g^-1 Ric (Ricci endomorphism; A_small bounds its REAL eigenvalues),
**P' := P - (R/3) Id**, all norms of vectors below are eta-norms |w|^2 = eta(w,w). E = Ric - (R/2)g + (a/6)(1)H + b(3)H
(AuditI's full-tensor normalisation, /tmp/r2_380/n.py), NEC = E(k,k) >= 0.

## 0. Verdict
| statement | level |
|---|---|
| **Theorem N (exact covariant NEC identity)**, every conformally flat member, every null k, every (a,b): psi E_kk = (2+2e) psi_kk - 2 psi_k e_k - psi e_kk + (b/psi) \|P'k\|^2 | VERIFIED (own full-tensor code, 2 random 4-jets, symbolic a, b: residual 0) |
| consequence: the conformal gradient N and the sector condition lam > 0 are artefacts of the 6.1 decomposition; obstructions (a) and (b) of small13 6.1 merge into ONE: the causal character of P'k | hand (2 lines, sec. 1) |
| **Theorem C (covariant line rigidity)**: complete null line, \|a\|\|R\| <= 3/4, NEC along k, b * \|P'k\|^2 <= 0 on the line => psi_k == 0 on it. Every (a,b); no gradient bound, no lam condition | **FORMAL** `anec-small-covariant-pump` clause (B): AuditJ SOUND #2101, submit accepted (std axioms), **plain verify id 213 ACCEPTED exit 0** |
| **Lemma P (pump bound)**: for every eta-symmetric P whose real eigenvalues and real parts of complex eigenvalues have modulus <= Lam, and every null k: \|Pk\|^2 >= -2 Lam \|eta(Pk,k)\|. Imaginary parts (type IV), null-dust (type II) and type III off-diagonal parts are UNBOUNDED and never make Pk timelike beyond this | **FORMAL** clause (A) on the four Hawking–Ellis canonical forms (same project, plain 213) + classification THEOREM arXiv:1702.05915 sec. 2.1 (Hawking–Ellis sec. 4.3; fetched this session) |
| spec (1) gradient bound \|b\|\|N\| <= Cc | NOT NEEDED (N cancels exactly). Holds pointwise for every member with a translation symmetry (sec. 3); in general undecided and now irrelevant to R1 |
| spec (2) can a timelike V pump under NEC? | b < 0: only through the O(c) REAL-eigenvalue part: pump <= 4c'\|psi_kk\|, c' := c(1 + 5\|b\|/(6\|a\|)). The reduced line inequality (R) is NOT rigid at line level (explicit data, VERIFIED numerics, sec. 4) |
| R1 for ALL conformally flat members in a<0,b<0 and a>0,-(3/2)a<b<0 | **OPEN** (no violator, no proof). Closed for every member with b\|P'k\|^2 <= 0 on the lines of four independent null directions (Corollary C) |

## 1. Theorem N (VERIFIED /tmp/r2_420_a.py, math_python, 53 s)
Own code: Christoffels of eta/psi^2 for a random rational degree-4 polynomial psi (all 4-jets free at the origin), Riemann, Ric, R,
(1)H, (3)H exactly as above, evaluated at the origin with alpha, beta symbolic, k = d_u (eta = -2 ds du + dx^2 + dy^2; any null k by
Lorentz covariance of both sides). Checked, residual 0 for two seeds:
- psi E_uu = (2 + 2e - (4/3) b R) psi_uu - 2 psi_u e_u - psi e_uu + (b/psi)|Pk|^2            (kappa = 0)
- psi E_uu = (2 + 2e) psi_uu - 2 psi_u e_u - psi e_uu + (b/psi)|(P - R/3)k|^2                (kappa = -1/3)
- eta(Pk, k) = 2 psi psi_kk  (so eta(P'k, k) = eta(Pk, k): k null).
Relation to small13 6.1 (hand): with 2 psi psi_ab = psi^2 R_ab + (N - R/6) eta_ab, psi^2|d psi_k|^2 = |Pk|^2/4 + (N - R/6) psi psi_kk, so
4b psi|d psi_k|^2 - 4bN psi_kk = (b/psi)|Pk|^2 - (2/3)bR psi_kk, and (lam-1)e - (2/3)bR = 2e - (4/3)bR. Hence the D of 6.1 (which
contains N) and the V-term recombine into a coefficient free of N. Physically: the b-term is (3)H_kk ~ (Ric^2)_kk; it pumps
(b<0) iff the Ricci endomorphism maps k to a timelike vector.

## 2. Theorem C and Lemma P (Lean `anec-small-covariant-pump`, root `CovariantPump.covariant_pump`)
(B) Functional W = e^{-e} psi ((2+2e)X - Y), X = psi_k, Y = psi e_k (sigma = 1 of small13 1.2 with D0 = 2+2e):
W' = e^{-e} psi Q + e^{-e}[(2+2e)X^2 - 2eXY + Y^2], Q := (2+2e)psi'' - 2psi'e' - psi e''. NEC + b|P'k|^2 <= 0 => Q >= 0.
|e| <= 1/4: form - J^2/8 has discriminant 5 + 5e - 4e^2 > 0, e^{-e} <= 4/3 => W' >= W^2/(11 psi^2); riccati_weight (verbatim from
`anec-small-plane`) + completeness => W == 0, then W' = 0 forces 3(2+2e)X^2 <= 0 => X == 0.
(A) Lemma P on the canonical forms T^{ab} (orthonormal frame, arXiv:1702.05915 eq. 2.9-2.18), Q = eta(Tk,Tk), S = T(k,k), k null:
type II: Q + 2mu S = (p2+mu)^2 k2^2 + (p3+mu)^2 k3^2; type III: Q + 2rho S = (p+rho)^2 k3^2 + f^2(k0+k1)^2;
type IV: Q + 2rho S = (f^2 + (p1+rho)^2) k2^2 + (f^2 + (p2+rho)^2) k3^2; type I: K Q = (m - rho K) S + sum_{i<j}(p_i-p_j)^2 k_i^2 k_j^2
(K = k1^2+k2^2+k3^2, m = sum p_i k_i^2, |m - rho K| <= 2 Lam K). VERIFIED /tmp/r2_420_b.py and /tmp/r2_420_c.py (residuals 0,
eigenvalue check of every form, mutation control, 2e4-sample scan of type IV with |f| <= 50: min (Q + 2|S|)/|k|^2 = 0.016 >= 0).
Challenge /tmp/r2_420_chal.lean sha256 2531c15addad317dfadc7e6024c8c64c7a868f064cb7ad87dad0f2d91adb1f9c; proof /tmp/r2_420_proof.lean
(360 lines, sha256 9ad0098e2d44cb655079257f8a08b3aa6460edcace629d24d15434c29e16c5b4). AuditJ SOUND #2101 (own full tensor
/tmp/r2_422_n.py for Theorem N, mutation R/3 -> R/4 detected; four identities; (B) by hand). proof_submit_lemma accepted (propext,
Classical.choice, Quot.sound); **proof_verify plain id 213 ACCEPTED, exit_code 0** (nanoda, lean-default). Paranoid: requested.
Certifies: (A) the inequality for each canonical form, f free; (B) one line. NOT certified: Theorem N (sympy), the Segre/Hawking–Ellis
classification (literature) and its Lorentz invariance (hand: both sides are eta-scalars), the corollaries below (hand).
**Corollary C [R1, conditional; every (a,b)].** Literal A_small(c) with c <= 3/4 (so |e| <= 1/4), A_complete, NEC. If b|P'k|^2 <= 0
holds on every line of four linearly independent null directions k_1..k_4, then psi_{k_i} == 0 for each i, d psi == 0, g flat, rigid.
**Corollary P (b < 0) [hand].** Real eigenvalues of P <= c/|b|; real part of a complex pair: |Re| <= |R|/2 + c/|b|; P' shifts all by
-R/3: Lam' <= c/|b| + (5/6)|R| <= c'/|b|. Theorem N + Lemma P + NEC give, along EVERY null line, uniformly in N, V and in every
boost-hidden (imaginary, null-dust, type III) curvature component:
**(R)  (2+2e) psi'' - 2 psi' e' - psi e'' >= -(4c') |psi''|.**

## 3. Spec item (1): the gradient bound
Not needed: Theorem N contains no N. For the record (hand, 2 lines): if d psi has a translation symmetry v (psi_v == 0), then
H v = 0 for the eta-Hessian H, so P v = (R/6 - N) v: R/6 - N is a real eigenvalue, |b||N| <= c + |b||R|/6 <= c(1 + |b|/(6|a|)).
This covers every member with a spacelike, timelike or null translation symmetry (psi(s,u,x), static, class (b)). Without symmetry
N is not locally bounded by real eigenvalues (P = 2 psi H + (R/6 - N)Id; H = (N/2psi)Id + O(c) is an exactly-inverted flat region),
so a general bound would have to be global; it is undecided and no longer on the critical path.

## 4. Spec item (2): what is left of the pump (b < 0)
(i) Size. By Lemma P the b-term is >= -4c'|psi_kk| psi: complex pairs (any imaginary part), null dust and type III never pump;
only a sign-synchronised mixture of real eigenvalues of size c/|b| can (gamma in Lemma P must flip with psi_kk).
(ii) Line level it DOES pump (VERIFIED /tmp/r2_420_d.py): psi = 1 + eps cos s, e = 2 eps cos s + eps^2 f, f'' = -2.4(1 + sin^2 s)
+ (3pi/2)|cos s| - mean, c' = 0.05, eps = c'/4: min[(R)-LHS + 4c'|psi''|] = +3.1e-5 > 0, max|e| = 0.025, psi in [0.987, 1.013]
(complete), psi' != 0; without the O(c') term the LHS has min -7.7e-4 < 0. So (R) alone is not rigid: no single-line argument
closes R1 from (R). Scaling: the pump is O(c' eps), the Riccati margin O(eps^2): a violator needs psi-oscillations of relative size
<~ c' along the line, synchronised with an O(c/|b|) real-eigenvalue structure.
(iii) Global (hand, INFERENCE-level): if in addition all chart components of D^2 psi were O(c/|b|), A_bdd'(15c) holds and Theorem B
(FORMAL `anec-small-bdd-2`) makes the member flat; so a violator must also carry boost-hidden curvature >= 0.06/|b| somewhere, which by
Lemma P cannot itself pump. No member with both features has been constructed.
(iv) b > 0 (for the other lanes): the pump is P'k SPACELIKE; type IV gives |Pk|^2 - 2Re S = f^2|k_perp|^2 + ... >= 0 with f free,
i.e. imaginary parts pump at O(1): consistent with RefD's b > 0 witnesses W_D, U_d.

## 5. Dead ends / lessons
- 6.1's D = 2 + (lam-1)e - 4bN with a separate V-term splits one covariant quantity, |P'k|^2, into two non-covariant pieces; both
  "obstructions" were the same thing. Use Theorem N.
- A pointwise lemma with a measurable coefficient (gamma in Lemma P) cannot be fed into a Riccati functional: W needs D' (sec. 4(ii)).
- Smooth choices gamma = R/2 or 2 Re fail: the difference is an O(c) real-eigenvalue combination without derivative control.

## 6. Audit record / handover
AuditJ SOUND #2101 (not audited: Corollary P's Lam' bound for complex pairs; classification completeness = literature).
Plain 213 ACCEPTED; final-source check + paranoid requested from AuditJ. Next steps if continued: (b) a two-scale/global
argument for (R) that uses NEC in a second null direction to control d/ds of the real-eigenvalue mixture gamma (the only free
coefficient left), or a 4D member realising sec. 4(ii) with literal A_small and NEC in all directions.
Update: AuditJ final source PASS #2108, **paranoid id 214 ACCEPTED exit 0 (6 kernels): `anec-small-covariant-pump` TERMINAL.**

## 7. Task #430 (SMALL-Z; "sec. 5" of its spec): the residual pump — second direction and 4D realisation
### 7.0 Verdict
| statement | level |
|---|---|
| (1) proof via a second null direction | **NOT closed.** Structural reduction 7.1-7.2: the whole residual is the k-derivative of ONE Lorentz-invariant scalar, the Hawking–Ellis "energy" eigenvalue lam_T of P; NEC in the other directions bounds lam_T - R/4 in size (7.2) but never its derivative |
| (2) 4D realisation of the non-rigid line data | **NOT found.** The exact-locking candidate class (7.3) reduces to a semilinear Klein–Gordon equation plus an algebraic causality condition (V2) on (P - kappa R)k; (V2) fails for every small-amplitude solution in both sectors (linearised-mode computation; and Theorem B); boost-hidden solutions untested |
| R1 for all conformally flat members, a<0,b<0 and a>0,-(3/2)a<b<0 | **OPEN** |
| new rigid class (hand on FORMAL kernels): Corollary C_kappa — R1 rigid if b \|(P - kappa R)k\|^2 <= 0 on lines of 4 independent null directions for ONE kappa with mu_kappa := 2 + 4b/a - 12 kappa b/a > -1, and c <= c(mu_kappa) (line bounds 3\|e\| <= c'', (3/4)\|mu_kappa - 2\|\|e\| <= c'', 40c''(mu_kappa + 2) <= min(mu_kappa + 1, 1); c(mu_kappa) -> 0 as mu_kappa -> -1; AuditJ J11 PASS via generator_rigid with q = r = 0, beta' = -1, alpha' = -2/(mu_kappa - 2)) | hand (exact algebra from Theorem N); the line ODE (2 + mu e)psi'' - 2psi'e' - psi e'' >= 0 is the q = r = 0 case of FORMAL `anec-small-generator-rigid` (mu = lam - 1 > -1, its smallness conditions; mapping by hand, not separately kernelled) and is sharp by FORMAL `anec-small-generator-sharp` (mu <= -1) |

### 7.1 The kappa-gauge family and the lam_T gauge (exact; algebra from Theorem N and eta(Pk,k) = 2 psi psi_kk, both VERIFIED)
For every real kappa: **psi E_kk = (2 + mu_kappa e) psi_kk - 2 psi_k e_k - psi e_kk + (b/psi)|(P - kappa R)k|^2**, mu_kappa = 2 + 4b/a - 12 kappa b/a
(|(P - kappa R)k|^2 = |P'k|^2 + 2(1/3 - kappa) R eta(Pk,k), R = -3e/a). kappa = 1/3: Theorem N (mu = 2). kappa = 1/2: P - R/2 = G# (Einstein
endomorphism), mu_d = 2 - 2b/a: the b-term of NEC is (b/psi)|G# k|^2. kappa = 1/4 (P - R/4 = trace-free Ricci), mu = 2 + b/a.
For every scalar tau: |(P + tau)k|^2 = |Pk|^2 + 4 tau psi psi_kk. **lam_T gauge:** let lam_T be the eigenvalue of P on its timelike (type I),
null (II, III) eigenvector, or the real part of the complex pair (IV). Then **|(P - lam_T)k|^2 >= 0 for every null k** (exact sums of
squares: type I Q + 2 rho S = sum (p_i + rho)^2 k_i^2; II-IV as in clause (A) of `anec-small-covariant-pump`), hence for b < 0
  **NEC  =>  D_T psi'' - 2 psi' e' - psi e'' >= (|b|/psi)|(P - lam_T)k|^2 >= 0,   D_T := 2 + (2 + 4b/a) e + 4b lam_T,**
with ONE scalar coefficient D_T for all null directions. The Riccati functional W = e^{-sigma e} psi (D_T X - Y) gives
W' = chi psi Q_T + chi[D_T X^2 + (mu - sigma D_T) X Y + sigma Y^2] + **4b chi psi psi_k d_k lam_T** (mu = 2 + 4b/a): the single
uncontrolled term. Integrating it by parts along the line returns the L^1-type term lam_T psi psi_kk (circular; 7.4).
### 7.2 What a second null direction gives (hand)
(i) Type I, eigen-aligned null directions k = u +- e_j: S = 2 psi psi_kk = lam_j - lam_T and the cost is (lam_j - lam_T)^2 = 4 psi^2 psi_kk^2;
in general |(P - lam_T)k|^2 >= (2 psi psi_kk)^2 / E^2, E = -u.k. So NEC in every direction carries a QUADRATIC cost 4|b| psi psi_kk^2/E^2.
(ii) The costs of the six aligned directions bound sum_j (lam_j - lam_T)^2, hence |lam_T - R/4| <= (1/4) sum_j |lam_j - lam_T|: if every
cost is small, lam_T is slaved to e (lam_T ~ R/4 = -3e/(4a)) and D_T becomes 2 + (2 + b/a) e: rigid (mu = 2 + b/a > -1 in both sectors).
(iii) Zeroth-order pump bound (type I): |P'k|^2 = |Ak|^2 + 2 lam'_T S >= S^2/E^2 + 2 lam'_T S >= -lam'_T^2 E^2, so the pump is
<= |b| lam'_T^2 E^2/psi <= c'^2 E^2/(|b| psi): no psi'' at all, but a constant forcing does not make a Riccati functional rigid.
None of (i)-(iii) controls d_k lam_T; a violator needs lam_T to oscillate along k in step with psi_kk while the costs stay small,
which by (ii) needs the spatial eigenvalues to follow lam_T. Dead end recorded: line or pointwise multi-direction bounds cannot close it;
a proof must integrate over a region (hyperplane / slab) with a mechanism that sees d_k lam_T (e.g. the contracted Bianchi identity
grad^a(R_ab - R g_ab/2) = 0, not yet exploited).
### 7.3 4D realisation: the exactly locked class (spec item 2)
The sharp line data of `anec-small-generator-sharp` translate covariantly: if mu_kappa <= -1 for some kappa, e = F(psi) :=
2(psi^mu - 1)/mu and b|(P - kappa R)k|^2 >= 0 (for b < 0: (P - kappa R)k causal, = (V2); sign slip corrected after AuditJ #2132) make NEC hold in EVERY null direction for ANY psi: psi E_kk = -2(1 + mu) psi^(mu-1) psi_k^2
+ (|b|/psi)(-|(P - kappa R)k|^2) >= 0 (hand, 3 lines: the psi'' coefficient vanishes on e = F(psi)). mu_kappa <= -1 is reachable in both
sectors: a<0,b<0 (r = b/a > 0) iff kappa >= 1/3 + 1/(4r) (kappa = 1/2 iff r >= 3/2); a>0,-(3/2)a<b<0 (r' = |b|/a) iff kappa <= 1/3 - 1/(4r').
A 4D violator of this type is psi on R^4 with (V1) R = -3F(psi)/a, i.e. for Omega = 1/psi the semilinear Klein–Gordon equation
box Omega = Omega^3 (Omega^(-mu) - 1)/(a mu) (linearisation box delta = -delta/a); (V2) (P - kappa R)k causal for every null k;
(V3) literal A_small (automatic for small Omega - 1 with small Hessian); (V4) null completeness, psi non-constant, ANEC < 0.
Findings (hand): (V1)+(V3) force |psi - 1| <~ c/6 (|a||R| = 3|F(psi)| <= c). Small-amplitude solutions fail (V2): for a linearised
mode psi = 1 + eps cos(p.x), p^2 = eta(p,p) = 1/a, (P - kappa R)k = -2 eps cos (p.k) p - eps p^2 cos (1 - 6 kappa) k + O(eps^2) and
|(P - kappa R)k|^2 = 4 eps^2 cos^2 (p.k)^2 p^2 (2 - 6 kappa), which is > 0 (cost, not pump) exactly in the locking range (a<0: p^2 < 0,
kappa > 1/3; a>0: p^2 > 0, kappa < 1/3). More generally every frame-bounded solution is excluded by Theorem B (FORMAL `anec-small-bdd-2`).
Boost-hidden (HF null-wave) solutions of (V1)+(V2) were not analysed beyond the sign of the null-dust cross term
(|(P - kappa R)k|^2 = 4 psi phi ((1/6 - kappa) R - N)(L.k)^2 for Hessian ~ phi L L^flat): not excluded. No candidate found.
Audit: AuditJ hand PASS #2132 (7.1 family, lam_T gauge, 7.3 locking ranges and linearised-mode value re-derived; Corollary C_kappa
mapping to generator_rigid plausible, constants not checked).
### 7.4 Lessons / handover for #430
- Gauge freedom (kappa, tau) moves the residual between "coefficient derivative" and "sign of the b-term"; it never removes it:
  the invariant content is d_k lam_T synchronised with psi_kk. Any proof must use information off the line beyond pointwise NEC.
- Exact-locking violators need (V2) = an Einstein-dominance condition that massive scalaron waves violate; a violator would have to
  be non-perturbative in the Hessian while |psi - 1| <= c/6.
- Next (not started): (a) hyperplane-integrated version of 7.1 with the contracted Bianchi identity to trade d_k lam_T for transverse
  divergences; (b) numerical search for non-perturbative solutions of (V1)+(V2) in a symmetry-reduced class (spherical psi(t,r) is
  excluded by smoothness at r = 0 only for pure radiation; general (V2) untested).

## 8. Task #434 (SMALL-BIANCHI): hyperplane integration with the contracted Bianchi identity
### 8.0 Verdict
| statement | level |
|---|---|
| R1 for all conformally flat members, a<0,b<0 and a>0,-(3/2)a<b<0, via a null hyperplane | **NOT closed.** Exact failing term 8.2 |
| (Bianchi) for g = psi^-2 eta the contracted Bianchi and Cotton (Codazzi) identities are commuting chart derivatives of psi; on a null hyperplane they are fully used by Theorem B's identity (small5 item 2, multiplier psi^4 forced), so no further integration by parts is available | hand + small5 sec. 2 |
| **exact transverse form** of Theorem B (every (a,b), every conformally flat member): Sk = d_s G - d_s^2 U + 2b psi^5 Lap_perp E - psi^3 E Z0, E = psi_s^2/psi, **Z0 = 6f + b(R/3 - 20 tau + 20 psi_u psi_s)**, tau = eta(P'k, l) = psi Lap_perp psi - N | VERIFIED /tmp/r2_434_a.py (residual 0; mutation detected) |
| for b < 0 the transverse operator has the GOOD sign (-2\|b\| psi^5 Lap_perp): the d_k lam_T obstruction of sec. 7 becomes the zeroth-order coefficient Z0, whose non-curvature part is **20\|b\|(tau - psi_u psi_s)** | hand on the identity |
| **Z0 is not Moebius-invariant: on the exact flat factor psi = A eta(x-x0, x-x0) (P = 0, R = 0, tau = 0) Z0 = 6 + 20 b psi_s psi_u, negative for b<0 wherever psi_s psi_u > 3/(10\|b\|)** | VERIFIED /tmp/r2_434_b.py (a) |
| the gauge term is frame-dependent: it is large on P2 plane waves psi = F(w) in a rotated chart (N = R = 0), which are rigid by Theorem G; so the route needs a frame-dependent (A_bdd'-type) gradient bound on a full hyperplane and is strictly weaker than the line results; even an invariant bound \|b\|\|N\| <= Cc would not suffice | VERIFIED /tmp/r2_434_d.py + hand |
| second-order perturbation psi = 1 + eps phi (bounded jets), b < 0, EVERY a: rigid, with NO transverse growth or decay condition | hand on the VERIFIED identity (8.3) |

### 8.1 The identity
From small5's verified identity Sk = d_s G - d_s^2 U + div_perp J - (6f - 4bB) psi^2 v^2 (re-verified, residual 0), J = 2b grad_perp(psi^4 v^2)
- 20b psi^3 v^2 grad_perp psi, B = 7 psi Lap_perp psi + 6h + 3qv + psi psi_us (q = psi_u, v = psi_s, h = |grad_perp psi|^2):
B = -R/12 + (15/2) tau + 5N + (15/2) h, and with E = v^2/psi the drift cancels exactly (D = psi^3 E removes it):
**div_perp J - (6f - 4bB) psi^2 v^2 = 2b psi^5 Lap_perp E - psi^3 E (6f + b(R/3 - 20 tau + 20 qv))** (all VERIFIED /tmp/r2_434_a.py).
For b < 0 NEC (Sk >= 0) gives along every generator, after d_s-averaging:
mean_s[ -2|b| psi^5 Lap_perp E - psi^3 E Z0 ] >= -(boundary terms of G, U)/T,  Z0 = 6f - |b|R/3 + 20|b|(tau - qv).
With psi^5 ~ const along the generator this is a positive-supersolution inequality -Lap_perp V >= (Z0/(2|b| psi^2)) V for V = mean_s E,
and a positive superharmonic function on R^2 is constant (Liouville), so Z0 >= delta > 0 would force V = 0.

### 8.2 The exact failing term
Z0 - (6f - |b|R/3) = 20|b|(tau - psi_u psi_s). tau = eta(P'k, l) is a mixed null-null component of the trace-adjusted Ricci endomorphism
in the CHART frame (boost-hidden: in type I with eigenframe boosted by gamma relative to (k, l), tau ~ gamma^2 (lam_x - lam_0)), and
psi_u psi_s = (h - N)/2 is pure conformal gauge. Both are unbounded under literal A_small; the second is non-zero on FLAT metrics:
(a) psi = A sigma, sigma = eta(x - x0, x - x0): g flat locally, tau = 0, Z0 = 6 + 20 b psi_s psi_u with psi_s psi_u = 4A^2 (s-s0)(u-u0) (VERIFIED).
(b) psi = A sigma + C: P = 12AC Id exactly (dS/AdS, R = 48AC), N = 4A^2 sigma unbounded at fixed small curvature (VERIFIED).
(c) psi = F(sigma) on all of R^4 (F = C for sigma <= -delta, F = A sigma + C' for sigma >= delta, monotone transition): positive, literal
    A_small with c ~ 12|b|AC' (eigenvalue lam_perp = 12FF' + 4 sigma(FF'' - 3F'^2) VERIFIED (c); lam_x - lam_perp = 8 sigma F F''),
    N = 4A^2 sigma unbounded; null lines with eta(x0, k) != 0 have psi linear at the sigma -> +inf end: INCOMPLETE. So large conformal
    gradient at small curvature is excluded, if at all, only by A_complete (as in Theorem Q), never pointwise.
(d) frame dependence: psi = F(w), w = s + t^2 u + sqrt(2) t x (null gradient, a P2 member in a rotated chart): N = 0, R = 0 and
    tau - qv = t^2 (2FF'' - F'^2) (VERIFIED /tmp/r2_434_d.py), so Z0 = 6 + 20|b|t^2(2FF'' - F'^2) < 0 for large t wherever F'^2 > 2FF''.
    These members are rigid by Theorem G (FORMAL `anec-small-generator-rigid`, b < 0, lam > 0), so the hyperplane route is strictly
    weaker than the existing line results; even an invariant bound |b||N| <= Cc would not give Z0 >= delta (h and qv are frame-dependent).
Hyperplane-preserving conformal maps (null rotations, special conformal maps with b parallel to k^flat: regular on Sigma, Omega = 1 there,
s -> s + z.x_perp + beta'|x_perp|^2) change tau and qv only by global quadratic gauges; they cannot remove a local large psi_s psi_u.

### 8.3 Second-order corollary [b < 0, every a; hand on 8.1]
psi = 1 + eps phi + eps^2 phi2, bounded C^4 jets, NEC to O(eps^2) on every null line. O(eps): d_s^2(phi + a box phi) >= 0 on every line, bounded
=> phi + a box phi = const (Klein–Gordon). O(eps^2), from 8.1 (psi^5 = 1 + O(eps), Z0 = 6 + O(eps), G and U bounded): with V := mean_s phi_s^2
(Cesaro mean along the generators of the hyperplane; or W := int phi_s^2 ds when it converges), **0 <= 2b Lap_perp V - 6V** on R^2
(small5's int S^(2) = 2b Lap_perp V - 6V, now exact). For b < 0: -Lap_perp V >= (3/|b|) V >= 0, V >= 0 => V constant => V = 0: phi_s has zero
mean square on every generator, every direction (or phi_s == 0 when W exists). No transverse growth, decay or boundedness of V is used
(for b > 0 positive solutions V ~ exp(x sqrt(3/b)) exist: RefD's W_D, U_d). Perturbatively the b < 0 sectors are therefore rigid for every
a, including the HF-pumping sector lam < 0 (pumping there is non-perturbative).

### 8.4 Lessons / handover for #434
- Bianchi/Cotton adds nothing beyond commuting chart derivatives; Theorem B's identity is the complete hyperplane integration and for
  b < 0 its transverse part is coercive. The ONLY obstruction is the zeroth-order gauge term 20|b|(tau - psi_u psi_s) (8.2).
- A proof by this route needs |b|(psi_u psi_s - tau) <= (6 - O(c))/20 on a full null hyperplane in SOME Lorentz frame, i.e. a frame-dependent
  (A_bdd'-type) bound; 8.2(d) shows it fails on members already known to be rigid, and 8.2(c) shows positivity of psi alone does not even
  give the invariant gradient bound. Dead end for b < 0 general members unless combined with a frame choice adapted to the member.
- Next (not started): (a) a Theorem-Q-type monotonicity for n := N/psi along null lines (exact for every vector k:
  n_k = (<d psi, Pk> - (R/6) psi_k)/psi^2, VERIFIED /tmp/r2_434_c.py residual 0) to show that |b||N| >> c forces linear growth of psi on a half-line; (b) null-cone version of 8.1 (compact S^2 transverse space;
  Moebius-adapted, gradient gauge removable at the vertex).

## 9. Task #462 (SMALL-GRADQ): gradient bound and rigidity for Lorentz-invariant members (every (a,b))
### 9.0 Verdict
| statement | level |
|---|---|
| general Theorem-Q gradient bound (no symmetry) | NOT proved: the n_k identity (sec. 8.4) gives n_k = ((lam_T - R/6)psi_k + <grad psi, (P - lam_T)k>)/psi^2; growth of \|N\| along a half-line needs a sign of the boost-hidden part (P - lam_T)k, which literal A_small does not give (exact obstruction 9.4) |
| **new class L: psi = F(sigma), sigma = eta(x - x0, x - x0)** (SO(1,3)-invariant about x0; no translation symmetry; chart Hessian unbounded, so Theorems B and I do not apply). NEC in EVERY null direction <=> one ODE inequality Q(sigma) >= 0 | VERIFIED /tmp/r2_462_a.py (psi E_kk = 4 eta(k, x-x0)^2 Q(sigma) from Theorem N, residual 0), /tmp/r2_462_b.py |
| **Theorem Q_L (gradient bound in class L)**: literal b-clause of A_small(c) + A_complete => \|b\|\|N\| <= 12c | hand (9.2) on VERIFIED identities /tmp/r2_462_e.py (3),(4) |
| **Theorem L (R1 in class L, EVERY (a,b), every sign sector)**: literal A_small(c), c <= c_L(\|a\|/\|b\|), A_complete, NEC, psi <= M => F' == 0 (flat) | 1D identity VERIFIED /tmp/r2_462_e.py (1) (mutation detected) and by AuditJ own code /tmp/r2_440_f.py; decisive step **FORMAL** `anec-small-lorentz-rigid` (AuditJ SOUND #2261, submit accepted, plain verify: see 9.5); bridge + Theorem Q_L + Corollary L AuditJ PASS #2261 |

### 9.1 Class L reduction (VERIFIED)
psi = F(sigma): Hess psi = 2F' eta + 4F'' X X^flat (X = x - x0), N = 4 sigma F'^2, P = lam_perp Id + 8FF'' X X^flat with real eigenvalues
lam_perp = 12FF' + 4 sigma FF'' - 12 sigma F'^2 (on X^perp, triple) and lam_X = lam_perp + ell, ell := 8 sigma F F'' (on X; null dust at sigma = 0);
R = 3 lam_perp + lam_X = 48FF' + 24 sigma FF'' - 48 sigma F'^2, e = -(a/3)R. For every null k with A := eta(k, X) != 0:
**psi E_kk = 4A^2 Q, Q = (2 + mu e)F'' - 2F'e' - Fe'' + 8b sigma F F''^2, mu = 2 + b/a** (' = d/d sigma). Every null line with A != 0 sees psi = F(sigma0 + 2At):
sigma runs over all of R linearly, so A_complete <=> int F^-2 d sigma = +inf at both ends. (For b < 0 the pump 8|b||sigma|FF''^2 lives inside the cone sigma < 0.)
Perturbatively Q^(1) = (L phi)'', L phi = 2phi + 8a(sigma phi'' + 2phi'): bounded => Bessel => phi const (VERIFIED (d)).
### 9.2 Theorem Q_L (hand on (3), (4) of /tmp/r2_462_e.py)
y := sigma F'/F. Exact: lam_perp - ell/2 = 12F^2 y(1-y)/sigma, |b||N| = 4K y^2 with K := |b|F^2/|sigma|, sigma y' = y(1-y) + sigma ell/(8F^2).
On K_nu := {|b||N| >= nu}, nu > 12c: 12K|y||1-y| <= 2c gives |1-y| <= (2c/(3nu))|y|, y in (2/3, 2); then K >= nu/16 and |sigma ell/(8F^2)| <= 4c/nu,
so d ln(|b||N|)/d ln|sigma| = 1 + 2(sigma y' - y(1-y))/y >= 1 - 12c/nu > 0: moving outward (|sigma| increasing, same sign) the line stays in K_nu,
y >= 2/3, F >= F0 (|sigma|/|sigma0|)^(2/3), int F^-2 < inf at that end: INCOMPLETE. Hence A_complete => |b||N| <= 12c. Consequence (exact (2)):
12FF' = lam_perp - ell/2 + 3N gives |F F'| <= B := 38c/(12|b|).
### 9.3 Theorem L
Exact (VERIFIED (1)): **F^3 Q = Phi' + K_L F^2 F'^2**, Phi := F^3((2 + g)F' - F e'), g := 2e + delta, delta := -(2b/3)(lam_perp - ell/2),
**K_L = -6 + (6a + 4b) lam_perp + 2(a - b) lam_X.** Literal A_small(c): |K_L + 6| <= (6 + 8r)c (r = |a|/|b|), |g| <= 2c (|e| <= c/3, |delta| <= 4c/3).
With c < 6/(6 + 8r) =: c_L(r): kappa := 6 - (6 + 8r)c > 0 and NEC (Q >= 0) gives **Phi' >= kappa F^2 F'^2**: Phi is non-decreasing.
Lean kernel `lorentz_rigid` (hypotheses: F > 0, F <= M, |e| <= E, |g| <= G, |FF'| <= B, the Phi formula, Phi' >= kappa F^2F'^2, both completeness
limits) => F' == 0. Proof (hand, 4 steps; H-functions with monotone derivative, A(s) := int_0^s F^-2): (i) Phi <= GBM^2: else for s >= s2,
e' = (2+g)F'/F - Phi/F^4 <= 2(ln F)' - eta/F^2, eta > 0, so e <= const + 2 ln M - eta A -> -inf; (ii) Phi <= 0: if Phi(s2) = L > 0, Young
G|F'|/F <= G^2F^2F'^2/(2L) + L/(2F^4) and F^2F'^2 <= Phi'/kappa give e' <= 2(ln F)' + (G^2/(2L kappa))Phi' - L/(2M^2F^2): e -> -inf;
(iii), (iv) mirror at -inf: Phi >= -GBM^2, Phi >= 0. So Phi == 0, Phi' == 0, F' == 0.
**Corollary L [R1, class L, every (a,b)].** g = F(sigma)^-2 eta on R^4, F <= M, literal A_small(c) with c < c_L(|a|/|b|), A_complete, NEC of the
classical source: F constant, g flat (MC TRUE, rigid). Not needed: b < 0, lam > 0, decay, frame bounds. Hypothesis psi <= M is used
(completeness alone allows F^2 ~ c|sigma|/|b|; that sub-case is open).
AuditJ refinement (#2261): |K_L + 6| <= 8c also holds (K_L + 6 = 2aR + b(4 lam_perp - 2 lam_X)... bounded via |a||R| <= c and |b||lam| <= c),
so c_L(r) = 6/min(8, 6 + 8r) works; completeness is implied by F <= M (int F^-2 >= int M^-2).
### 9.4 General gradient bound: exact obstruction
n := N/psi, n_k = ((lam_T - R/6)psi_k + <grad psi, A_T k>)/psi^2, A_T := P - lam_T (|A_T k|^2 >= 0 by sec. 7.1). In class L, A_T k = ell A X/sigma-type and
<grad psi, A_T k> = 8F'F''A sigma: its sign is tied to y, which is what makes 9.2 work. In general the boost-hidden part of A_T (type II/III/IV
parameter f, unbounded) enters <grad psi, A_T k> with free sign, so |N| can decrease along every null line through a point of large |N|; no
Theorem-Q mechanism without a sign or size condition on f along the line. Combined with Gen's Theorem I (smallgen.md: decaying class rigid if
80|b| sup|N| + O(c) < 6, every sector), a general gradient bound |b| sup|N| < 3/40 - O(c) would close the DECAYING class for b < 0; for
complete non-decaying members the hyperplane/space-time integration also needs control of the flux at infinity (cf. 9.3 steps (i)-(iv),
where the 1D structure supplies it).
### 9.5 Lean record
`anec-small-lorentz-rigid`, root `LorentzRigid.lorentz_rigid`: Challenge sha256 3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497
(/tmp/r2_462_chal.lean; AuditJ SOUND #2261); solution /tmp/r2_462_proof.lean (309 lines, sha256
8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4); proof_submit_lemma accepted (propext, Classical.choice, Quot.sound);
**proof_verify plain id 223 ACCEPTED, exit_code 0** (nanoda, lean-default). Certifies the 1D monotone-flux rigidity (steps (i)-(iv) of 9.3).
NOT certified: the class-L reduction and the identity F^3 Q = Phi' + K_L F^2 F'^2 (sympy, two codes), Theorem Q_L (hand, AuditJ PASS),
Corollary L glue (hand, AuditJ PASS). Paranoid + final source: requested.
### 9.6 Answer to the spec (what a gradient bound buys for b < 0)
- General Theorem-Q bound: not obtained (9.4: the boost-hidden part of (P - lam_T)k gives <grad psi, A_T k> a free sign).
- What suffices: (1) in the DECAYING class, |b| sup(-N) < (6 - O(c))/80 (only timelike gradients matter for b < 0 in Gen's Theorem I);
  (2) for complete members, a 1D or hyperplane flux whose derivative is >= kappa psi^2 psi_k^2 and whose boundary values are controlled by
  bounded e and psi <= M, as in 9.3 — this works whenever the NEC identity reduces to one variable along which every null line runs
  (class L; the line classes P2/static by earlier kernels). An invariant bound |b||N| <= Cc alone does not suffice for the hyperplane route (8.2(d)).
- Split with Gen (#467): Gen takes spherical psi(t,r), b > 0 (N > 0) and flux at infinity for Theorem I, citing sec. 9 for O(3,1).

## 10. Task #500 (SMALL-BH): reconciliation with Theorem C, and the boost-hidden part of n_k
### 10.0 Verdict
| statement | level |
|---|---|
| **Reconciliation (class L = SmallC's A_L restricted to D = R^4).** SmallC's Theorem C (small6.md item 1, FORMAL `anec-small-lorentz`, plain 144, paranoid 145) already proves R1 in the O(3,1) class for every (a,b) with A_small(3/11), using only ONE complete null geodesic with b != 0 and NEC on it, with psi unbounded and walls (D != R^4) allowed. Theorem L (sec. 9) is weaker there and duplicates it on c <= 3/11; it adds only the range **3/11 < c < 3/4 under psi <= M** (kappa = 6 - 8c > 0, AuditJ #2261; no compensator needed). Theorem Q_L (gradient bound \|b\|\|N\| <= 12c for every c) is not needed by Theorem C, whose compensator B = 2m, A = 2(m - X) has curvature-only coefficients. Lesson: small6 should have been read before sec. 9 | hand comparison |
| boost-hidden term of n_k by Hawking–Ellis type (10.2): it vanishes along the null eigenvector of types II/III, is real-eigenvalue controlled for type I at bounded eigenframe energy E = -u.k, and escapes control only for type IV and for type I with unbounded E along the line | hand (exact algebra) |
| **Lemma T4 (pointwise, every (a,b))**: at a type IV point (P' = alpha' Id + omega J on the timelike plane Pi, null basis n1, n2 of Pi with eta(n1,n2) = -1, P'n1 = alpha' n1 - omega n2), NEC along n1 and n2 forces -psi e_nn - 2 psi_n e_n >= (1 + e + 2b alpha') \|omega\|/psi along one of them (n = n2 if omega > 0). Bounded e then makes \|omega\| >= W regions thin along that null direction (null length <~ psi sqrt(c/W) when psi_n e_n is negligible) | hand from Theorem N (10.3) |
| general gradient bound and R1 for general b < 0 members | **OPEN**; no violator (search is Boost's #435; structure shared, 10.4) |

### 10.1 Which is stronger where (O(3,1) members psi = F(eta(x - x0, x - x0)))
- c <= 3/11: Theorem C (stronger: no bound on psi, one geodesic, walls allowed). Theorem L adds nothing.
- 3/11 < c < 3/4, psi <= M, D = R^4: Theorem L only (monotone flux Phi = F^3((2+g)F' - Fe'), Phi' >= (6 - 8c)F^2F'^2; FORMAL `anec-small-lorentz-rigid`).
- c >= 3/4, or psi unbounded with c > 3/11: open in this class.
### 10.2 n_k by type (n = N/psi; A_T := P - lam_T; n_k = ((lam_T - R/6)psi_k + <grad psi, A_T k>)/psi^2, VERIFIED /tmp/r2_434_c.py)
- type II (A_T = f L L^flat + diag(p_i - lam_T) on L^perp-screen) and type III (A_T = f(L E^flat + E L^flat) + ...): A_T L = (p - lam_T)-part only,
  so along k = L the boost-hidden parameter f drops out of n_k AND out of psi_kk = eta(A_T k, k)/(2psi).
- type I (eigenframe u, e_i): A_T k = sum_i (lam_i - lam_T) k_i e_i, |<grad psi, A_T k>| <= 2 Lam E |grad_sp psi| (eigenframe norms): controlled iff
  E = -u.k stays bounded along the line (the eigenframe boost relative to k is the hidden variable).
- type IV: A_T k = omega J k_Pi + (mu_i - alpha) k_i e_i: the omega J k_Pi part is never removed by a choice of k (no null eigenvector).
So a Theorem-Q mechanism (|N| non-decreasing outward along a null half-line, then incompleteness as in Q_L) needs, along that half-line, either
type II/III with k = L, or type I with E bounded; the obstruction is exactly type IV regions and unbounded eigenframe boosts.
### 10.3 Lemma T4 (hand)
With the normalisation above: eta(P'n1, n1) = omega = 2 psi psi_{n1 n1}, eta(P'n2, n2) = -omega, |P'n1|^2 = 2 alpha' omega, |P'n2|^2 = -2 alpha' omega
(corrected after AuditJ J25; the two NEC lines below already carry the flipped b-term). Theorem N:
psi E_{n1n1} = (1 + e)omega/psi - 2psi_{n1}e_{n1} - psi e_{n1n1} + 2b alpha' omega/psi and psi E_{n2n2} = -(1 + e)omega/psi - 2psi_{n2}e_{n2} - psi e_{n2n2} - 2b alpha' omega/psi.
NEC in both: the direction with the minus sign needs the scalaron term to supply (1 + e + 2b alpha')|omega|/psi >= (1 - O(c))|omega|/psi. Large
imaginary parts therefore cost scalaron concavity along a null line, which bounded e can pay only over null lengths ~ psi sqrt(c/|omega|).
Consequence for violators: type IV is admissible only in regions thin along the Pi-null directions; over such a region the boost-hidden
contribution to n_k integrates to <~ |grad psi| sqrt(c|omega|)/psi, which is still unbounded as |omega| -> inf: Lemma T4 does not close 9.4.
Audit: AuditJ J25 light hand audit PASS (10.1, 10.2, Lemma T4 re-derived; thin-region consequence heuristic, not claimed as a theorem).
### 10.4 Coordination
Structure sent to Boost (#435) directly: Theorem N, Lemma P, the n_k identity by type (10.2), Lemma T4, the list of rigid classes a violator
must avoid (Theorem B frame-bounded, Theorem I decaying with 80|b| sup|N| < 6, P2/class (b)/static/plane/FRW, O(3,1) (Theorem C), Corollary C_kappa),
and for b > 0 the spacelike-P'k pump. Split with Gen (#467) as recorded in 9.6.
Boost's reply (#2409, boost.md sec. 1): type IV imaginary parts pump at O(1) only in out-of-plane null directions; in the two in-plane directions
S_cl(k+-, k+-) = -+2f(1 + e - 2b rho) - grad grad e(k+-, k+-), so an O(1) pump needs a scalaron Hessian of size O(f) (same mechanism as Lemma T4).
Theorem F (FORMAL `anec-boost-frozen`, plain 242): at a point with grad grad R = 0, NEC + A_small(c < 3/(7 + 3|b|/|a|)) gives R_kk >= 0 in every
null direction, all types, both signs of b. So every violator needs a non-zero scalaron Hessian exactly where curvature defocuses.
### 10.5 Handover
Remaining for b < 0 general members: (a) type I with unbounded eigenframe energy along the line: a second-order Riccati in the boost rapidity
theta = ln E along k (E_k involves the derivative of the eigenframe, i.e. third derivatives of psi through dP); (b) type IV: combine Lemma T4 with
NEC in the transverse directions of Pi to bound |grad psi| on thin type IV diamonds. Neither started.
