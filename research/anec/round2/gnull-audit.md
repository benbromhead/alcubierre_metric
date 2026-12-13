# gnull-audit.md — #903 AUDIT-NEARNULL: adversarial audit of near-null.txt sec. 1-6 (+ moving-endreview.txt, moving-nearnull.txt) against Theorem FT and frame.md (Frame-2)

Sources (other swarm, read-only): near-null.txt (52 lines, sec. 1-6), moving-endreview.txt, moving-nearnull.txt. Conventions as frame.md: g = psi^-2 eta, u = psi,
Y = u^2, N = eta(du,du), e = -(a/3)R, K = -6(1+e) + b((14/3)R + 80N), f = u^4(1/2 - e), kappa_c = 6e - 4b(R/6 + N). FT = Theorem I with V rewrite and B_k split
(frame.md sec. 0/2, AuditL2 K38). My code: /tmp/r2_903_a.py, _b.py, _c.py (math_python, sympy/numpy).

## 0. Verdict
| section | verdict |
|---|---|
| **1. Null tensor W** | **PASS.** VERIFIED exact: d_a d_b W^ab = 0 for s = 13/5 (radial reduction a00_tt + 2 d_t(b_r + 2b/r) + phi_r + 2phi/r, phi = c_r + d_r + 2d/r, cross-checked against Cartesian brute force on a polynomial test tensor: residual 0); the identity is s-specific (s = 3 gives a nonzero residual) and mutation B: 23/5 -> 22/5 is detected; eta-trace zero (hand: -F + 3(F-G)/2 + (3G-F)/2 = 0); smoothness: (3G - F)/(2r^2) = ((s-3) + X + 3YB)/(2rho^2) (sympy, residual 0), H e_t e_r = (tP/(2rho^2)) e_t x; positivity numerically on the closed region X,Y >= 0, X+Y <= 1 (200-grid): time-radial block eigenvalue >= 0.160, angular (F-G)/2 >= 0.0255 (their analytic inequalities not re-derived, numerics agree); decay |D^j W| <= C A rho^-j uniformly in L by homogeneity (hand). Null-dyad decomposition (zero-diagonal orthonormal basis for W^(1/2) eta W^(1/2)) correct |
| **2. FT with M = chi W** | **PASS, with the hypothesis list made explicit (repair).** Polarisation modulo eta is legitimate: Theorem I minus its right side is a quadratic form in constant k vanishing on the null cone, hence lambda(x) eta_ij, killed by every eta-tracefree M; x-dependent M is then integrated by parts. Kappa_c = d u box u + h N (d = -12a - 4b, h = 24a + 4b) and the stress identity J_j = d d^i[u^4(V_iV_j - eta_ij N/2)] + (h - 2d) u^3 N V_j: VERIFIED (exact, symbolic a, b). Gauge f-term vanishes in the bulk (d d W = 0), shell O(T^(2-s+4gamma)): gamma < 3/20 correct. **No D^2 N, no e-derivative, no front-tangential NEC component appears**: all errors are u^4\|Du\|^2\|D^2M\| and u^3\|Du\|^3\|DM\|; NEC enters only as W^ab E_ab >= 0 (NEC in every null direction). This is why rotation is irrelevant: the coercive term controls the full \|Du\|^2, not psi_k^2 alone (frame.md sec. 9 used single null dyads) |
| 3. integrated residual | PASS (restatement) |
| **4. blow-down** | **PASS (hand).** Radius selection (prefix records of M/r^p, tail maximiser of M/r^q) checked; energy estimate (ii) with diag(3,1,1,1) chi; w_j normalisation and W^{1,2}_loc bound; u^4 e = -(a/3) box(u^6) + 14a u^4 N VERIFIED; weak lsc gives d_kk(w^2) >= (kappa0/2)(d_k w)^2; mollified h_k^2 <= (8/kappa0) h h_kk (joint convexity of p^2/q); iterated Jensen on a null parallelepiped + concavity of x^d; convex sublinear => constant |
| **5. duality to exponent 4** | **PASS (hand).** mu - 6 = (-12a - 28b) u box u + (24a - 24b) N VERIFIED; both distributional limits via u^4 R = box(u^6) - 42 u^4 N (VERIFIED) and the stress identity; sup over g by density in L^2(phi w^2). Needs mu_j >= 0 (K <= 0) |
| **6. integrated drift** | **PASS (hand, sketch level).** Hoelder E_2 = o(R^6); H(R) = R^-1 E_3 + R^-2 int Y\|DY\|^2 = o(E_2) by L^3-Poincare and mean bound O(sqrt M) = o(R^2); weighted dyadic summation: sum_k 2^(-ks) eps_k E_2(2^k) <= C sup_(k>=j) eps_k * (weighted energy), core by large L; u^6 gauge error <= C[E_3(CR)/(R^3 M) + sqrt(M)/R^2] = o(1). Independent check of the optional sharpening: E_3 = o(R E_2) alone gives M = o(R^4) (avg\|DY\| = o(R) on B_R, dyadic means telescope to o(R^2), then Poincare) |
| **moving-endreview incidence (m = 4)** | **PASS (hand) with their repairs**: limit V = sqrt w convex on every null line, Lipschitz, not identically zero on the double cone; H^1 trace compactness on a cone patch + "limsup of sets" Fubini gives a positive-measure set of directions with limsup log psi/log r >= 1 on ONE time orientation (state which; future cone alone not shown). The ray inequality y' + y + y^2 >= (lambda e'^2 - 4b N' e')/(4A^2) - (2b/A) eta(G',G'), A = 1 + (1 + b/a)e - 2bN, lambda = 3 + 2b/a: RE-DERIVED by hand from Theorem N (my derivation reproduces every term). Barrier constants not re-derived; their endpoint repair O(sqrt(delta) s) accepted as stated. Sector notes (a = 0: no lambda, e = 0; b = -a; lambda <= 0) as in the review |
| **moving-nearnull falsifier** | consistent: sec. 1-6 of near-null use only macroscopic oriented tests, which the profile passes, and near-null claims nothing at m = 4, so it is not contradicted. moving-endreview's sec. 2 uses pointwise NEC on the actual null rays, which lie exactly in the profile's failure band (xi -> +-1/sqrt2), so it does NOT wrongly pass the profile. Lesson confirmed: the m = 4 escape can only be closed by pointwise (ray) NEC, never by averages at drift-power resolution |

## 1. What near-null proves (exact statement after audit)
**Theorem NN.** psi > 0 smooth on R^4, NEC in every null direction, \|e\| <= c/3 (i.e. \|a\|\|R\| <= c; a = 0: e = 0), and the FT regime **sup K <= -kappa0 < 0**. If
(D) E_3(R) = o(R E_2(R)) (integrated sublinear drift; implied by the pointwise \|psi D psi\| = o(\|x\|)) and (m) limsup log M(R)/log R < 4 (e.g. psi = O(\|x\|^gamma), gamma < 1),
then psi is constant (flat; MC TRUE, rigid). No rotation, frame, Hessian or second-derivative bound; no completeness.
Hypotheses BEYOND literal A_small + NEC + A_complete: (D) and (m) are extra (nothing in literal A_small bounds \|D psi\| beyond N; moving-nearnull exhibits a complete,
frame-small, n -> 0 profile with (D) and m = 4, so completeness + (D) do not force (m)); **sup K <= -kappa0 is NOT supplied by "bounded e" + K < 0**: under literal A_small it
needs the GB route (inf psi > 0 and n = N/psi -> 0 at infinity, or bounded psi with 80\|b\|M l_inf small, or a translation symmetry), which (D) does not imply.
**a = 0, b > 0**: K <= -kappa0 cannot be derived (type IV points with bR = -3 + O(c), frame.md 2.4, spoil GB); local algebra only, not a counterexample; Theorem NN applies there
only if sup K <= -kappa0 is assumed outright.

## 2. What (G#) becomes
(G#) (frame.md sec. 9: 7gamma + p_k + 2p_perp < 1 in a null-adapted frame) is **SUPERSEDED as the residual**: rotation needs no control. Time-dependent R1 is
**conditionally rigid** under (FT regime) + (D) + (m). It is **still OPEN** in exactly three places: (O1) super-drift members, E_3 >= delta R E_2 on a sequence
(|psi D psi| >~ |x| on a substantial set); (O2) the critical exponent m = 4 with (D): closed iff the recurrent ray budget of moving-endreview sec. 2,
limsup int_s^(s+1) [\|N'\|^2 + (b eta(G',G'))_+ + 1_(lambda<=0) \|e'\|^2] (log-ray variable), vanishes on the positive-measure family of rays of the incidence step; for
b < 0, Lemma P bounds the pump part by C c\|psi''\|/psi (the old residue), for b > 0 it is the hidden shear; literal A_small bounds none of N', e', the hidden pump;
(O3) the FT regime itself (sup K < 0) where GB fails (n not -> 0, unbounded psi with large gradients at infinity; a = 0, b > 0).
frame.md sec. 10-11 stand: they concern single-dyad (tube) arguments; near-null avoids them by a positive-definite double-divergence-free multiplier.

## 3. Checks run (VERIFIED, math_python)
_a.py: d d W = 0 exactly at s = 13/5 (radial form), nonzero at s = 3, mutation detected. _c.py: radial reduction = Cartesian on a polynomial test tensor (residual 0);
(3G - F)/(2r^2) identity. _b.py: kappa_c = d u box u + h N; stress identity (4 components, exact at a rational point, symbolic a, b); u^4 R = box(u^6) - 42u^4 N;
mu - 6 linear form; W positivity grid. Not checked numerically: the blow-down/compactness steps (hand), moving-nearnull's construction (not needed for the verdict).
