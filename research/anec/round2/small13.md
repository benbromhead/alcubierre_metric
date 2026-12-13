# small13.md — frequency-uniform exclusion of pumping (task #413, SmallG; auditor AuditI)

Tags as decisions.md item 2. Notation as small11.md: g = psi^-2 eta, P2 = psi(u,x), class (b) = psi(u,x,y), a = alpha, b = beta,
e = f - 1 = -(a/3)R, p = psi_x^2, lam := 3 + 2b/a, R1 := literal A_small(c) and A_complete.

## 0. Verdict
| sector | P2, R1 | class (b), R1 | level |
|---|---|---|---|
| a<0, b<0 (lam > 3, every r = \|a\|/\|b\|) | **TRUE, rigid (flat)**, c <= c0 := min(3/35, min(lam,1)/(40(lam+1))) | psi_u == 0 (every member is static psi(x,y)); static 2-variable profiles stay OPEN | Theorem G: FORMAL kernel `anec-small-generator-rigid` (plain 193) + hand bridge (2 lines) + FORMAL plane theorem |
| a>0, -(3/2)a < b < 0 (0 < lam < 3) | **TRUE, rigid**, same c0 (c0 -> 0 as b -> -(3/2)a) | psi_u == 0, static 2-variable OPEN | same |
| a<0, b>0 | OPEN (HF pumping excluded globally, small11 sec. 3(c); non-HF open) | OPEN | sec. 4 |
| a>0, b<-(3/2)a or b>0 | OPEN (local pumping exists) | OPEN | small11 |
Spec answer: in both sectors of the assignment where b < 0 the exclusion is frequency-uniform and covers EVERY member of P2,
not only scalaron-mode members: R1 is decided (TRUE, rigid) for the general class psi(u,x) there. For the general class
psi(u,x_perp) (class (b)) the same argument kills all u-dependence, reducing R1 to static profiles psi(x,y), which is the
open static two-variable problem (small7 sec. 0 item 4, small8 sec. 3). The a<0, b>0 half of the assigned sector is NOT closed.

## 1. Theorem G (generator rigidity, b < 0, lam > 0) [R1; P2 and class (b); frequency-uniform]
1. Generator form (VERIFIED /tmp/r2_394/w.py (1), residual 0; AuditI own full tensor /tmp/r2_380/f.py): with the exact
   scalaron relation psi psi_xx = 2p - e/(2a),
   **M_uu = E2_uu/psi = D psi_uu - 2 psi_u e_u - psi e_uu + 4b psi psi_ux^2,  D := 2 + (lam-1)e - 4b p.**
   All free u-derivatives are now e_u, e_uu, psi_ux; the coefficient of e_uu is -psi (sign fixed). This is what the
   "Hill-type" reading of small10 sec. 4 missed: eps-hat = lam e - 4b p, not a free O(c) coefficient.
2. Functional: J := D psi_u - psi e_u, chi := exp(-sigma e), sigma := (lam+1)/2, **W := chi psi J.** Exact identity
   (VERIFIED w.py (2), w2.py (a); AuditI /tmp/r2_380/e_scan.py, residual 0), X = psi_u, Y = psi e_u, D0 = 2 + (lam-1)e:
   **W' = chi psi M_uu + chi[D0 X^2 + (lam-1 - sigma D) X Y + sigma Y^2 - 4b(psi psi_ux + psi_x X)^2].**
   b < 0: the last square is >= 0 (the r-term is a cost: this is where b < 0 enters).
3. Bounds from literal A_small on the line alone: |e| <= c/3, |(2b/a)e| = (2/3)|b||R| <= 4c (|b||R| <= 6c from the two real
   b-eigenvalues), so |(lam-1)e| <= 14c/3 UNIFORMLY in lam; 0 <= 4|b|p <= 8c/3. With d = (lam-1)e, g = D - 2:
   4AC - B^2 = 2lam + (2lam+1)d - (3lam+1)g - sigma^2 g^2 for the form minus J^2/4 (ring identity), positive when
   40c(lam+1) <= min(lam,1); so **W' >= chi J^2/4 >= W^2/(12 psi^2)** (chi <= e < 3).
4. Completeness of the generator (affine dlam = psi^-2 du, both ends) + Riccati kernel => W == 0 => J == 0 and W' == 0
   => form(X, D X) = (2 + (lam-1)e + (lam-1)D) X^2 <= 0 with positive coefficient => **psi_u == 0**.
   No growth bound, no transverse weight, no averaging: every frequency at once. The sector condition lam > 0 is exactly the
   discriminant threshold of the high-frequency analysis (small11 sec. 3(b): |b| < (3/2)a for a > 0) — sharp in that sense:
   for lam < 0 (a > 0, b < -(3/2)a) or b > 0 local pumping exists (small11 sec. 4 (iii)).
5. **Lean: project `anec-small-generator-rigid`, root `GeneratorRigid.generator_rigid` — FORMAL.** Challenge sha256
   4c4f9945244b7f33b682c0a2eb420f1638972808917b1369bbc997c7c4383348 (/tmp/r2_394/chal2.lean; AuditI SOUND #2007, after
   retracting #2004 which had dropped the b-hypotheses from its scan); proof_submit_lemma accepted (axioms propext,
   Classical.choice, Quot.sound); **proof_verify plain id 193 ACCEPTED, exit_code 0**; solution sha256
   2d9f17fec93555afa6ac2d4ed90e4b1b4c1a06a436ff33f2b2938eaebcdbade8 (369 lines, /tmp/r2_394/proof2.lean; riccati_weight
   verbatim from `anec-small-plane`). Statement: a != 0, b < 0, lam > 0, 0 <= c, 40c(lam+1) <= lam, 40c(lam+1) <= 1,
   HasDerivAt chains psi -> psi1 -> psi2, e -> e1 -> e2, q -> r, psi > 0, e = -2a(m - 2q^2), the three literal A_small
   bounds in (m, q), M_uu >= 0 (form 1.1), int_0^t psi^-2 -> +inf both ends => psi1 == 0.
   Certifies: one generator. NOT certified: the tensor form 1.1 (sympy, two independent codes), "every generator => static
   => flat" (hand, sec. 2).
6. **Corollary [R1, P2].** g = psi(u,x)^-2 eta on R^4, literal A_small(c), c <= c0, NEC of S_cl, A_complete, b < 0, lam > 0.
   NEC => M_uu >= 0 on every generator x = x0 (diagonal of the PSD 2x2 block); A_small pointwise => the line bounds; A_complete
   => each generator complete. Theorem G => psi_u == 0 everywhere, psi = F(x) static; static NEC + completeness of the lines
   u = s, x = x0 + m s + Small's plane theorem (FORMAL `anec-small-plane`, c <= 3/35) => F constant. **MC TRUE, rigid.**
   Class (b) (hand): identical with p -> h = |grad_perp psi|^2, psi_ux^2 -> |grad_perp psi_u|^2 and
   -4b(psi^2|grad psi_u|^2 + 2 psi psi_u grad psi.grad psi_u) = -4b|psi grad psi_u + psi_u grad psi|^2 + 4b h psi_u^2;
   bounds |(lam-1)e| <= 6c, 4|b|h <= 4c, so c <= min(lam,1)/(60(lam+1)) works by the same estimate => psi = psi(x,y).

## 2. Consistency checks
- Theorem E (small8 item 6: b < 0 violator must be unbounded on every generator) is superseded and consistent.
- RefD's witnesses W_D, U_d have b > (3/4)|a| > 0: outside Theorem G (the r-term is then a pump).
- small11 HF: lam > 0, b < 0 is exactly the "Pi <= 0" region; Theorem G is its frequency-uniform version.

## 3. What remains in the assigned scope: a < 0, b > 0
Along one generator the term +4b psi psi_ux^2 is a genuine pump (RefD's finite-x tubes realise it), so no single-generator
functional can work: any proof must be global in x. Exact handle: for a < 0, v := psi_u solves the x-ODE
psi v_xx - 4 psi_x v_x + psi_xx v = e_u/(2|a|) (u-derivative of the scalaron relation), whose homogeneous part is the
no-bounded-mode operator of `anec-small-scalaron-mode` (z'' = P z, P > 0); the source e_u is free at moderate frequency.
A proof would combine W of sec. 1 with an x-integration of the pump 4b psi v_x^2 using this ODE; the boundary terms at
x -> +-inf (AdS-like slice ends) are the known transverse-flux obstruction. HF limit: excluded (small11 sec. 3(c)).

## 4. Audit record / handover
AuditI: statement SOUND #2007 (faithfulness by own full-tensor code; uniform bound checked by hand). Paranoid + final
source: requested. Scripts: /tmp/r2_394/w.py, w2.py, chal2.lean, proof2.lean. Next: sec. 3 (a < 0, b > 0, global in x);
static two-variable profiles psi(x,y) (closes class (b) in the b < 0, lam > 0 sectors).

## 4. Task #415: static psi(x,y) and class (b) closed in the b < 0, lam > 0 sectors
### 4.0 Verdict
| class | a<0,b<0 | a>0, -(3/2)a<b<0 | level |
|---|---|---|---|
| static psi(x,y), R1 | **TRUE, rigid (flat)**, c <= min(lam,1)/(60(lam+1)) | **TRUE, rigid**, same | Theorem S: FORMAL `anec-small-static-line` (plain 195) + hand (every line in every direction) |
| class (b) psi(u,x,y), R1 | **TRUE, rigid**, c <= c0b := min(lam,1)/(60(lam+1)) | **TRUE, rigid** | Theorem G_b (FORMAL `anec-small-generator-rigid-b`, see 4.3) => static => Theorem S |
| P2 psi(u,x) | TRUE, rigid (sec. 1.6, AuditI PASS #2023) | TRUE, rigid | FORMAL `anec-small-generator-rigid` (plain 193, paranoid 194) |
| general conformally flat psi(s,u,x,y) (no null Killing vector) | OPEN | OPEN | 4.4 |
### 4.1 Static reduction (VERIFIED /tmp/r2_394/st.py, residual 0; AuditI own code /tmp/r2_380/h.py)
g = psi(x,y)^-2 eta: E2 has zero s- and u-rows; for null k = d_u + n + (1/2)d_s, |n| = 1 in the (x,y) plane,
**E2_nn/psi = (2 + (lam-1)e - 4b|grad psi|^2) psi_nn - 2 psi_n e_n - psi e_nn + 4b psi psi_nn^2 + 4b psi psi_nm^2**
(exact relation psi Lap psi = 2|grad psi|^2 - e/(2a) used). g^-1 Ric: lsu = psi Lap psi - 3|grad psi|^2 (double, s-u block) and
the x-y block lsu + 2 psi D^2 psi, whose diagonal entries lie between its eigenvalues. From literal A_small: |b||grad psi|^2 <= c
(6|grad psi|^2 = diag_n + diag_m - 4 lsu), |b||R| <= 4c (R = 2(mm + lsu) + 2 lsu), so |(lam-1)e| <= 10c/3 <= 6c.
Completeness: the null lines u = s, x_perp = x0 + n s project onto every line of the plane, dlam = psi^-2 ds.
### 4.2 Theorem S (line rigidity) [R1, static]
Along a line with direction n (q = psi_m, r = psi_nm): Theorem G's functional W = exp(-sigma e) psi (D psi_n - psi e_n),
D = 2 + (lam-1)e - 4b q^2 (transverse part only). The two extra terms of 4.1 combine to
4b psi psi_nn^2 - 4b psi_n^2 psi_nn = |b|[(2 psi psi_nn - psi_n^2)^2 - psi_n^4]/psi >= -|b| psi_n^4/psi (b < 0), so the kernel form
M_k >= -|b| psi_n^4/psi; the defect eps X^2 with eps = |b| psi_n^2 <= c is absorbed by the form margin (4AC - B^2 >= 2lam - 0.74 lam).
Riccati W' >= W^2/(12 psi^2) + completeness => W == 0, then (coef - eps) psi_n^2 <= 0 with coef - eps > 0 => **psi_n == 0**.
**Lean: `anec-small-static-line`, root `StaticLineRigid.static_line_rigid` — FORMAL.** Challenge sha256
970107b6074fb6d53681882b9f56579445f01922e0d53302108595c15d665658 (/tmp/r2_394/chal3.lean; AuditI SOUND #2025, own tensor code +
eigenvalue reading + scan); submit accepted (propext, Classical.choice, Quot.sound); **plain id 195 ACCEPTED exit 0**; solution
sha256 c741c4a616ce7380828294b1c718aae11d3eabb3e52c11507a0baf494333ee02 (412 lines, /tmp/r2_394/proof3.lean); final source PASS
(AuditI #2027); paranoid running. Hypotheses use only the alpha-scalar, lsu and the two DIAGONAL x-y entries (implied by literal
A_small), NEC along one null direction, completeness of one line.
Corollary (hand; AuditI PASS #2025): every line, every direction => grad psi == 0 => psi const => flat.
### 4.3 Class (b) generator step in Lean (replaces the unaudited hand lines of 1.6)
`anec-small-generator-rigid-b`, root `GeneratorRigidB.generator_rigid_b`: Theorem G with two transverse components
(q1, q2 = psi_x, psi_y; r1, r2 = psi_ux, psi_uy; mm = psi Lap_perp psi; dd = psi psi_xx), NEC form VERIFIED /tmp/r2_394/cb.py
(residual 0): E2_uu/psi = (2 + (lam-1)e - 4b|grad psi|^2) psi_uu - 2 psi_u e_u - psi e_uu + 4b psi |grad psi_u|^2;
Z = -4b[(psi r1 + q1 X)^2 + (psi r2 + q2 X)^2]. Statement /tmp/r2_394/chal4.lean sha256
98caf8e6ea2b88ece66d0e774548187a5f478fba325bf144a17326c48643239b, proof scratch-clean (393 lines, /tmp/r2_394/proof4.lean,
sha 9b98592cfac6361f3dab2192e47396054395d150d44d82d3b713617061d3f518); AuditI SOUND #2029 (own full-tensor code k.py, identity k2.py, scan); submit accepted (propext, Classical.choice, Quot.sound); **plain id 197 ACCEPTED exit 0** — FORMAL.
**Corollary [R1, class (b)].** psi(u,x,y), literal A_small(c), c <= min(lam,1)/(60(lam+1)), NEC, A_complete, b < 0, lam > 0:
every generator (x,y fixed) is complete => psi_u == 0 (G_b) => static psi(x,y) => flat (Theorem S). Applies in every null
chart: any metric with a null Killing vector K = d_s (conformally flat members of class (b) after an eta-isometry).
### 4.4 What remains for ALL conformally flat members in these sectors
General psi(s,u,x,y): along d_u the same reduction gives E2_uu/psi = M_k + 8b psi_uu (psi_s psi_u - psi psi_us)
= M_k - 8b psi^2 psi_uu (psi_s/psi)_u (D taken with the transverse h only); the extra term has free sign and free size
(psi_uu times the u-derivative of the boost weight psi_s/psi): the boost loophole of small8 item 4(a) in Riccati form.
So R1 is decided in these two sectors for every member with a null Killing vector (P2, class (b), static, plane symmetric)
and stays OPEN exactly for members without one. Next: a two-direction functional (along d_u and d_s jointly, using
E2_ss, E2_su) to control psi_us; or a member with growing boost weight.
### 4.5 Audit record (task #415)
static-line: SOUND #2025, plain 195 ACCEPTED, final source PASS #2027, paranoid 196 ACCEPTED (6 kernels): TERMINAL.
generator-rigid-b: SOUND #2029, plain 197 ACCEPTED exit 0 (sol 9b98592c); paranoid requested.
generator-rigid (P2): plain 193, paranoid 194 ACCEPTED, corollary 1.6 PASS #2023: TERMINAL.
Scripts: st.py (static reduction), cb.py (class (b) generator form), chal3/proof3, chal4/proof4 in /tmp/r2_394.

## 5. Task #417: members without a null Killing vector (b < 0, lam > 0)
### 5.0 Verdict
| class (translation symmetry of psi in an inertial chart) | R1 in both sectors | level |
|---|---|---|
| null translation Killing (P2, class (b)) | TRUE, rigid | sec. 1, 4 (FORMAL generator-rigid, -b) |
| 2-variable psi (psi depends on a 2-plane of covectors) | TRUE, rigid | Lorentzian plane = plane-symmetric (Theorem Q + FORMAL planeq, every (a,b)); degenerate plane = P2; Euclidean plane = static psi(x,y) (Theorem S) — hand classification, 2 lines |
| timelike translation Killing, static psi(x,y,z) | **TRUE, rigid**, c <= min(lam,1)/(80(lam+1)) | Theorem S3: FORMAL `anec-small-static3-line` (plain 201 ACCEPTED) + hand (every spatial line) |
| spacelike translation Killing only (psi(s,u,x) type, Lorentzian 3-dependence) | OPEN | 5.2 |
| no translation symmetry (general psi(s,u,x,y)) | OPEN | 5.2 |
R1 is therefore NOT yet decided for ALL conformally flat members in these sectors; it is decided for every member that is
invariant under a null or timelike translation, every 2-variable member, plane-symmetric and FRW members.
### 5.1 Exact general generator form (VERIFIED /tmp/r2_394/gen.py, residual 0, generic psi(s,u,x,y))
**E2_uu/psi = [Theorem-G form with D = 2 + (lam-1)e - 4b|grad_perp psi|^2] + T,  T = -8b psi^2 psi_uu d_s(psi_u/psi)**;
equivalently E2_uu/psi = (2 + 2e - 4b(psi Lap_perp psi - N)) psi_uu - 2 psi_u e_u - psi e_uu + 4b psi|grad_perp psi_u|^2,
N = eta(d psi, d psi). The scalaron relation psi box psi = 2N - e/(2a) now reads psi Lap_perp psi - N = N - e/(2a) + 2 psi psi_us,
so the single new free jet is the mixed second derivative psi psi_us (boost weight d_s(psi_u/psi) = d_u(psi_s/psi)): it enters
D, and D' carries the free third jet psi_uus. Along d_s the mirror term is -8b psi^2 psi_ss d_u(psi_s/psi) with the SAME
mixed weight. Plane symmetry: psi psi_us is fixed by e and N (box = -2 d_s d_u), which is why Theorem Q closes that class.
### 5.2 Remaining obstruction (precise)
Any proof for psi depending on a Lorentzian 3-plane or on all four coordinates must control the boost weight
G := d_s d_u ln psi along the null generators of BOTH families (d_u and d_s), e.g. by a two-direction functional using
E2_uu, E2_ss and E2_us jointly, or by s-integration over the transverse null family (the T term is not a total
s-derivative: -8b psi^2 psi_uu G). Candidates for a violator must have G != 0 and psi_uu G of the pumping sign
(b < 0: psi_uu G > 0 where psi_uu < 0), with no null or timelike translation symmetry.
### 5.3 Theorem S3 (static three-variable profiles) [R1]
Same as Theorem S (sec. 4.2) with two transverse directions (VERIFIED /tmp/r2_394/st3.py: E2(d_t + n, d_t + n)/psi =
(2 + (lam-1)e - 4b|grad psi|^2) psi_nn - 2 psi_n e_n - psi e_nn + 4b psi psi_nn^2 + 4b psi(psi_nm1^2 + psi_nm2^2); g^-1 Ric:
l0 on d_t, spatial block l0 + 2 psi D^2 psi). Bounds: |b||grad psi|^2 <= 4c/3, |b||R| <= 4c, so the static-line proof runs
with c -> 4c/3. **Lean `anec-small-static3-line`, root `Static3LineRigid.static3_line_rigid`.** Challenge sha256
13f0526c256926a0043421982ade9524234ec35e55278d55fbcdf6d88a9095c3 (/tmp/r2_394/chal5.lean; AuditI SOUND #2045, own tensor
code m.py/m2.py + scan + corollary PASS); submit accepted (propext, Classical.choice, Quot.sound); solution sha256
88b8bf5aa1b97b52e51006bb93daf103f5297732815d8abdd308fa97509ccd78 (429 lines, /tmp/r2_394/proof5.lean); **plain id 201 ACCEPTED exit 0** — FORMAL (paranoid requested).
Corollary (hand, AuditI PASS #2045): every spatial line => grad psi == 0 => flat.
Audit record: anec-small-generator-rigid-b paranoid 199 ACCEPTED (TERMINAL); anec-small-static-line paranoid 196 ACCEPTED.

## 6. Task #419: members with only a spacelike translation symmetry or none — covariant Theorem G and the exact obstruction
AuditI PASS #2051: sec. 5.0 classification (hand) and sec. 5.1 general form (own full tensor, /tmp/r2_380/n.py, residual 0);
`anec-small-static3-line` paranoid 202 ACCEPTED (TERMINAL).
### 6.1 Covariant identity (VERIFIED /tmp/r2_394/lor.py, residual 0, generic psi(s,u,x,y); k = d_u, any null k by Lorentz covariance)
**E2_kk/psi = D psi_kk - 2 psi_k e_k - psi e_kk + 4b psi |H(k,.)|^2_eta,   D = 2 + (lam-1)e - 4b N,  N = eta^-1(d psi, d psi);**
with W = exp(-sigma e) psi (D psi_k - psi e_k), X = psi_k, Y = psi e_k:
**W' = chi psi E2_kk/psi + chi[(2 + (lam-1)e) X^2 + (lam-1 - sigma D) X Y + sigma Y^2 - 4b |d(psi psi_k)|^2_eta].**
Theorem G is exactly this identity in the case where (a) N = |grad_perp psi|^2 >= 0 with |b|N <= c, and (b) the last square is
Euclidean. In general both inputs can fail, and these are the ONLY two failure points of the proof:
(a) the conformal gradient: D needs |b||N| <= C c; N = eta(d psi, d psi) is not a curvature quantity (inverted flat regions),
    bounded by completeness only in plane symmetry (Theorem Q). This is small7 D10.5 / small8 item 4(c), still OPEN in general.
(b) the boost weight: with b < 0 the term -4b|V|^2_eta, V := d(psi psi_k) = (1/2) d(d_k psi^2), is a cost iff V is spacelike or
    null; pumping requires V TIMELIKE, i.e. 2 d_l(psi psi_k) d_k(psi psi_k) > |grad_perp(psi psi_k)|^2 (l the conjugate null
    direction). High-frequency null waves have V null: no pump (checked: T exactly cancels the transverse cost).
### 6.2 Conditional theorem (hand on the FORMAL proof pattern; not separately kernelled)
Along a complete null line with direction k on which |b||N| <= c and V = d(psi psi_k) is non-timelike, in the sectors b < 0,
lam > 0 with 60c(lam+1) <= min(lam,1): psi_k == 0 on the line. (Same algebra as `anec-small-generator-rigid-b` with -4b q^2
replaced by -4b N and the Euclidean square by the non-negative -4b|V|^2_eta.)
### 6.3 Verdict for #419
OPEN. No violator constructed; no proof. A violator must have, on a set met by every null line of some direction family,
either |b||eta(d psi, d psi)| >> c or a timelike d(psi d_k psi) with psi_kk < 0, while every null line stays complete and the
literal real-eigenvalue bounds hold. Plane-symmetric (Theorem Q), FRW, all members with a null or timelike translation
symmetry and all 2-variable members are excluded (secs. 1, 4, 5). Next steps (handover): (i) prove the gradient bound
|b||N| <= Cc from A_small and A_complete beyond plane symmetry (it would close (a)); (ii) a two-family (d_u, d_s) functional
on each null 2-plane, generalising Theorem Q's N-identity with the transverse terms, to control the timelike part of V;
(iii) a constructive search restricted to psi(s,u,x) with V timelike on a slab (DSS ansatz in the boost variable).
