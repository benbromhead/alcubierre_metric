# R20 · Independent correctness review, cycle 3

**Verdict: counterexamples pass; minor revision, hold submission.** [Draft v3](cauchy-chart-counterexamples.md), SHA-256 `31ceb7f625509d19ea33c53f8e61342cf1b472acf48f8a4b0ec0d433d3cc34a4` (matched). I found no false chart theorem, including the new endpoint in A07l. The extension arguments survive independently of the certificates. An additional analytic calculation decides the open throat DEC cell below; it is **not** in the roots. This agent correctness report is neither physics approval nor public replay.

## Requests on this digest

1. **R20v3M1 — minor, open, abstract and §4.2.** The third row gives a dimensionful eigenvalue, unlike the first two dimensionless tests. State that $3\beta/(4\alpha+2\beta)>9/11$ even on the central slice (indeed everywhere): this reduces to $5\beta>12\alpha$, implied by the sector. Specify a numerical derivative cutoff if proposing a simultaneous *test* rather than saying “small”; the amplitude exclusion is independent of that cutoff.
2. **R20v3M2 — minor, open, §1 key and §5.** Distinguish the translated coordinate $\tilde v$ along a null generator from a null **covector**: $g^{-1}(d\tilde v,d\tilde v)=-2C_0''Y_0^3/L^2$ generally does not vanish. The metric comparison is correct. Scope the transverse $z$ of (2) separately from the longitudinal $z$ of §3. The draft has a key and numbered references; a common template is still not series-wide (compare the abstract headings in A01 and A08a).
3. **R20v3M3 — optional strengthening, §4.1.** Consider the analytic DEC criterion below after independent checking, or retain “not decided here.” For example $r=2$ passes centrally and fails off center. No change to WEC or the roots.
4. **R20v3M4 — submission gates, open, §6.** Preserve the distinction between export, receipts and public reproducibility. Supply an immutable public bundle, ordered history to the extent recoverable and independent clean replay. Require a separate same-digest physics review and a **human QFT-on-curved-spacetime specialist before submission**.

## Revision audit

[Register](../../DISCOVERIES.md) SHA-256 `c27f7aede1df8cf01447f7b88dd9391ac1ff92b6594dbb650d4fa3a5d2f1153e`, lines 52–67, 69–84, 594–598, 639–642. Historical draft hashes are from register and reports, not retrieved historical trees. Short hashes below are SHA-256 prefixes.

- v1 `becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4`: [correctness](cauchy-chart-counterexamples.review.md) `81fc5bf7e923`, [physics](cauchy-chart-counterexamples.review2.md) `072ca015155a`.
- v2 `8d43cbdf2bfc5751709e1381e56886f1652d6246d5a47fcd6ecadf8af666dea0`: [correctness](cauchy-chart-counterexamples.review3.md) `aa04dc490927`, [physics](cauchy-chart-counterexamples.review4.md) `e8750fcd35f5`.
- v3 above adds the shifted wave and G3 comparison. Dispositions apply only to this digest.

| Prior request | Disposition and recheck |
|---|---|
| R20M1 / R20P1 | Closed, §5. [A08a](flat-frw-rigidity.md) `8ad66b1d39e2`, lines 53–75, requires $F_{\rm flat}=f-2\beta H^2>0$ with $\beta\ge0$, or the $9/11$ amplitude test. With $u=H^2$, the old counterexamples have $f=(1-u)/2,9-4u$ but $F_{\rm flat}=1/2-2u,9-52u$ respectively. Both cross zero and exceed the amplitude cap centrally. [A09b](frw-classification.md) `0be3e7357931`, lines 99–116, gives $N_0=0,14\dot H$ respectively. Neither defeats the correction. |
| R20M2 / R20P4 | Specific notation, effective factors, bars, root locations, non-Friedmann test and chronology fixed, §§1,5–6. Series template pending; see M2 above. |
| R20M3 / R20P3 | Closed for the pair, abstract, §§4.2–4.3. Radius versus area, species threshold, frame versus spectrum and chart widths distinguished. M1 above concerns the addition. |
| R20M4 / R20P5 | Closed, §§2–3. Complete sheet, cap crossings, central sign failure and noncompact diamond; completeness not inferred from continuation. |
| R20P2 | Closed, §§4–5. Finite wall, state term, cutoff qualification, stability disclaimer, perturbative branches and physical self-consistency separated. |
| R20E1 / R20v2M1 / R20v2P1 | Closed, §4.3. Vector coefficient now at [1] (3.8), Majorana conversion explicit, (3.9) separate. |
| R20v2M2 / R20v2P2 | Closed, §§1,5–6. $V$ versus $\tilde v$, common $c$, A02 NEC overlap versus A07i WEC and reported provenance explicit. |
| R20v2P2.1 | Incorporated correctly, §4.1; excludes one smooth canonical scalar, not general matter. |

## Mathematical attacks

### Shifted wave, §§3.3–4

Write $Z=Z_D$, $B=b_D$, $t_*=t_D$ here only. Let $P=g^{-1}\ell^2$, $J=g^{-1}ds^2$. Then $P^2=ZP$, $PJ=JP=J^2=0$, $M=(3B-2Z)I+2P+2t_*h''J$. The simple eigenvalue is $3B$; the other has algebraic multiplicity three, not necessarily three eigenvectors. The trace is $12B-6Z$. Applying the connection to $dR=R_\chi\ell$ gives $\Box R=Z(R_{\chi\chi}-2t_*R_\chi)=-12BZ$. For the algebraic part of the null contraction the divided difference between the two eigenvalues and the derivative at the repeated eigenvalue give respectively

$$
f+2\beta(Z-B),\qquad f-2\beta B=2\alpha Z.
$$

The latter multiplies $2t_*h''$; the Hessian adds $-4\alpha Z t_*h''$, canceling it exactly. Dropping the nilpotent block before squaring would miss this. The other terms give (14); $Z\,dN_D-N_D\,dZ/2=(2\delta Z-6\alpha B)dZ=d\rho_D$. At nonzero $t_*h''$ subtraction of the only possible triple eigenvalue leaves rank two, so no single restricted Schouten factor works. The minima of $f,F_\ell,F_s$ are $1-2\alpha B,1-2\alpha B,2\alpha B$; at $\alpha=0$ the last vanishes identically, not a stability diagnosis.

The sector gives $\delta>0$. Completing the square yields (15), including the constant. At the positive-$\alpha$ edge and for $3<\beta/\alpha<(\sqrt{61}-1)/2$, the vertex has $Z/B=3\alpha/\delta>1$, available even in the lens on the negative $\chi$ branch. Its density is zero at the edge and negative below it. The calculation also gives a negative density at $\alpha=1,\beta=10/3$, $\tanh\chi=12/13$; either transverse sign gives the same density. This is not a universal no-go. Along any fixed finite offset $U_s=\kappa\sinh(\xi+h)h'$ is nonzero on an open set, even if it has zeros within the pulse. Thus (9) is strictly negative, not a universal offset-independent number.

### Earlier metrics and global issues

- **Throat.** For mixed entries $a_n=-3b''/b$ and $a_s=2(1-b'^2)/b^2-b''/b$, $a_n-a_s=-2Y$. The $H^{(3)}$ normal entry is $3X^2$ and the normal-minus-slice difference is $-4XY$; the $H^{(1)}$ difference is $2(R''-KR')+4RY$. With $\alpha=-A$ these give (3), density the **negative slice entry**. In (4), $B(w)$ decreases through zero between $0.27,0.28$. The small-$w$ cubic lower bound after tangent substitution has discriminant $-3762767559/10^8$; the large-$w$ polynomial after the stated shift has positive coefficients. No sampled WEC minimum. The linear upper bound on $b$ makes $\zeta$ onto; the speed estimates give endpoints. On the diagonal $d\lambda=b^2d\zeta$, so $-2Y/b^2$ is negative and absolutely integrable with this measure. Fixed-normal planar slice null rays instead have finite past length. On full slices the angularly constant line has $T=\zeta$; strict $|d\zeta|<dT$ excludes shortcuts. Product null completeness survives the lower bound on $b^2$.
- **Lens.** For the cap slope with $j<0$, use $a_c=d^2/(m_c-j)$ to bound $2j^2a_c\le2m_cd^2$; for $j\ge0$, $a_c\ge2j$. The chain-rule term has the required sign. Both $v-h_\pm$ are nondecreasing, including for $ds=0$. Bounded $\sigma$ controls $s$ and the log clearance ratio, and $\sqrt{2\Delta s\Delta v}$ controls transverse variation. The inverse chart thus has an interior endpoint in each bounded direction. Proper open image, not a proper map into Minkowski space. Fixed $v=0,\xi<\log2,y$ gives complete lines since $U^{\pm1}$ is bounded on each; strict increase of $v$ forbids shortcuts even after enlargement. The tangent is $U^2\partial_s$; $2UU_{ss}$ is compactly supported before integration by parts. Cap rays at fixed $s,\xi,y$ cost finite affine length in both lenses.
- **Corner.** For $m=UB_0''-3B_0'^2$ the null block sees $1+\beta(2m-2R/3)$, recovering the $-4\beta h''B_0''$ term of (11). No overlap occurs inside the lens. At $s=0,\xi>\log2$ the multiplier of $h''(0)=-2/e$ is positive even beyond the transition. Crossing a cap need not fail NEC; in the larger sign-preserving region both diamond segments have squared separation $\xi_j^2-1<0$ with an excluded limit. On the extended ray $\xi=s,v=s/2$ one has $t=s,z=0$, so $Y_0=C-s$ gives $W'\to2C$, $Z^0\to-L$, $W\to0$. The one-sided hyperboloid neighborhood really is AdS and allows local continuation, not a globally sign-preserving completion.
- **Inextendibility.** The full shifted wave is globally hyperbolic by positive conformal rescaling, independently of the lens. Maximal null images are straight lines; bounded $\xi$ implies infinite affine length, otherwise both ends have exponentially integrable $U^{-2}$ and $R\to-\infty$. At $C^2$ the connection is $C^1$, hence the geodesic flow is $C^1$ and four null directions can form a basis. Signed steps give open equivalence classes. A first exit along a finite chain therefore has a last interior null segment ending at a regular point. This contradicts either full-slice null completeness or full-wave scalar divergence. No such conclusion applies to the original charts, lower regularity or all completions of the corner.

### Energy, matter and scales

All four pointwise conditions fail somewhere for each $G,Q$: $Q_{kk}\le G_{kk}<0$ somewhere, and even SEC would imply NEC by a null limit. For the residual:

| Geometry | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Throat | yes | yes | partial in paper; analytic criterion below | no, cubic density versus quadratic pressure in tail |
| Corner lens | yes | no | no | no, $N_\xi>2p_\xi$ near static step end |
| Shifted lens and full domain | yes | yes | no, $p_\perp-\rho_D\sim2\delta Z^2$ | no, $p_\perp-\rho_D=-(4\beta+6\alpha)B^2$ at $\chi=0$ |

The scalar reconstructions have spacelike gradient and kinetic norm $E+p$ or $ZN_D$; conservation gives the scalar equation because the gradient does not vanish. The throat potential is specified only on the attained open interval. For the corner, vanishing on the tangent null cone forces a transverse gradient locally. At $s>3/2$ an interior $v<0$ is available across $\xi_*$; constant-tail data and local uniqueness for the regular scalar ODE contradict $N_\xi>0$ just to the left. None of this supplies a state for $Q$.

Differentiating $(Z-1+u)e^{-2w}/Z^2$ with **throat** $Z=3/2+w$, $u=0,r$ confirms $f_{\min}=-23/9$, $F_{\min}=1-64(r+1/2)/9$. Here $|\alpha R(0)|=32/3$, $|\beta a_n(0)|=16r$, $A|R''/R|(0)=32/3$. For the corner $f=1$, $F_{\min}=0$, $|\beta\lambda_{\rm Ric}|=3/2$ on the wave. Since $h^{(4)}(0)/h''(0)=6$, the frame rate is $6U^2-2U/e$, not a scalar norm; the proper local sampling scale is $1/U$. For the shifted wave the unit spacelike direction $e=\nabla\chi/\sqrt Z$ gives $\nabla^2R(e,e)=Z(24B-36Z)$, nonzero at $R=0$ ($Z=2B$). This also defeats the proposed zero rule. The gradient ratio grows as $2\sqrt Z$. All fail the simultaneous amplitude-plus-derivative test already by amplitude. No derivative-only or other-family exclusion follows.

### Analytic check: deciding the throat DEC cell

Collecting (4) gives

$$
\widehat E-\widehat p=P_d(w)+e^{-2w}[Q_d(w)+4(r-1)(1+w)],
$$

$$
32P_d=248w^3+492w^2-262w-407,\qquad Q_d=-12w^3-34w^2-11w+23/2.
$$

At $w=0$ this gives the draft's $4(r-1)-39/32$; at $w=1/2$ it is $-12+e^{-1}[-4+6(r-1)]$. Since $p>0$ and WEC holds, DEC everywhere is equivalent to $r\ge r_*=\max_{w\ge0}d(w)$ where

$$
d(w)=1-\frac{e^{2w}P_d(w)+Q_d(w)}{4(1+w)}.
$$

The sign of $d'$ is opposite to that of

$$
A_d=e^{2w}(496w^4+1976w^3+1696w^2-354w-669)-32(24w^3+70w^2+68w+45/2).
$$

Its value, first and second derivatives are negative at zero; all tend to positive infinity. Its third derivative is $e^{2w}$ times the positive-coefficient polynomial printed below minus $4608$, hence strictly positive. Successive monotonicity gives exactly one positive zero of $A_d$, the maximizer. The series bounds below put it strictly between $0.729$ and $0.730$. There $4.29<e^{2w}<4.31$, $7.48<-P_d<7.52$ and $19.23<-Q_d<19.32$ by monotonicity. Consequently **$8.4<r_*<8.5$**. This is an implicit threshold with a proved bracket, not a fitted extremum. Equality passes DEC.

## Primary comparisons and physical scope

Numbering follows the paper. I opened the primary texts at the sections below; these are comparisons of hypotheses, not priority claims.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=10), pp. 5,7–11, (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): same de Sitter slicing, finite-width pressure conservation and quadratic term. The horizon eliminates an independent $p_0/b^4$ stress; a positive minimum does not. Their cutoff objection concerns bouncing negative-$p_0$ solutions neglecting the anomaly. Equations (3.4)–(3.9) assign $-18$ to vectors in the box term, not the Euler term, with two Majoranas per Dirac. The supersymmetric choice sets the box coefficient to zero without a finite shift.
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4 (5): static spherical areal coordinate, not a de Sitter slice radius.
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16)–(20): the shift in §5 cancels the mixed and $C_0'^2$ terms, giving their profile $-2C_0''Y_0$ in four dimensions without their nonminimal scalar equations.
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 7–8 (28)–(32), (37)–(38), p. 10 §V; [rendered signs](https://ar5iv.labs.arxiv.org/html/0910.5925#S3.E28): $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$ for one scalar. Prescribed conformal background, not the all-direction residual test.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5a–c), (2.7)–(2.15): flat RW conformal vacuum, $3H^4=-H^{(3)}_{tt}$ and stress-side $+\alpha_0H^{(1)}$. Their effective parameters in (2.15) are not the draft's identically named coefficients.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 Condition 1 and discussion: full ordinary plus induced stress in a self-consistent regime well below Planck curvature. No such claim established here.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), pp. 9–11 after (2.9), (2.10)–(2.13): iterative reduction and branch selection even after reduction. These families instead diverge in curvature as coefficients shrink at fixed ratios.
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), §VII pp. 29–31 (VII.2)–(VII.7): Lorentzian full-slice metric with reversed signature, $\bar T=\bar R\bar g/2-\overline{\mathrm{Ric}}$. Independently in the draft's convention $b_H^2=x^2+a_H^2$ gives $Y=-2X=2a_H^2/b_H^4$, $R=0$, $G_{kk}=-4a_H^2/b_H^6$. Thus $(1+2\beta X)G_{kk}$ is negative at large $|x|$ for any fixed coefficients; the shared topology and complete crossing line do not give the residual sign.

Contracting (1) gives $\operatorname{tr}Q=\alpha\Box R-\beta E_4/2$ in the conformally flat case. With $\hbar$ and light speed one, physical stress is curvature-normalized stress divided by $8\pi G_{\rm N}$, $\ell_P^2=G_{\rm N}$. Applying [5] gives the $(1,6,12)$ and $(1,11,62)$ weights on real scalar, Dirac and vector counts over $360\pi$ in Planck units, with $-48\pi\alpha_0$ only in $\alpha/\ell_P^2$. The [1] vector change is $30/(360\pi)=48\pi/(576\pi^2)$ per vector. For $n$ scalars the two stated tunings $n/(8640\pi^2),n/(17280\pi^2)$ give respectively $\alpha=-\beta,0$, $\beta=n\ell_P^2/(360\pi)$. Thus $b(0)^2,\mu^{-2}$ in Planck units are $n/(1280\pi),n/(2880\pi)$; central $|R|\ell_P^2=3840\pi/n$ requires $n>3840\pi$ just to get below unity. Shifted central $R\ell_P^2=1080\pi/n$, $\kappa^{-2}/\ell_P^2=n/(180\pi)$, no uniform bound at either end. Corner $|R|\ell_P^2=6\ell_P^2/|\beta|$ on the pulse and the sign of $\beta$ is unavailable from these counts.

**Scope map.** [A01](anomaly-classification.md) `a0352f9f7324`, lines 9–21,82–89 drops Cauchy time. [A02](small-curvature.md) `076796168de6`, 56–69,193–215 already covers the wedge for NEC at arbitrary positive tolerance and uses the same lens. [A03](positive-coupling.md) `385fd92010dd`, 55–75,91–99 has the two positive factors on the stated closed interval, not positive $\alpha$. [A04](open-vacuum-bounce.md) `1e4a20e6f53e`, 46–70 chooses $\Lambda=-3\beta/\alpha^2$. [A07d](closed-frw-rigidity.md) `4e1524e1be27`, 26–43 needs its calibrated strip and endpoint tests. A09b lines 46–60 and 99–116 distinguish signs only where $Y>0$ from global residual NEC for flat monotonicity. None converts the spacelike simple direction or null Jordan block into a Friedmann example. G3 below is separate.

## Internal proof and provenance boundary

Read-only status pages: checked consecutively numbered lines through the reported totals, removed display prefixes, restored final LF, hashed both full texts. All eight hashes match §6 and all five receipts; `src/Statements.lean` hashes also match export metadata. Challenges intact. Record order below is UTC on 2026-12-12, truncated to seconds, creation → proved submission → verification finish. Every receipt reports accepted, exit zero; plains report `nanoda`, `lean-default`; 171 also reports `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`.

| Project | Challenge / Main SHA-256 prefixes | Order and scope |
|---|---|---|
| [anec-m2gh-wedge](../proofs/anec-m2gh-wedge/receipts.json) | `2387a736db02` / `4e6f1ddd360e` | 07:35:28 → 198 07:36:07 → 164 plain 07:37:48; WEC including equality |
| [anec-corner-nec-gh](../proofs/anec-corner-nec-gh/receipts.json) | `14219635c5a5` / `9a5b4b525536` | 07:44:59 → 200 07:46:00 → 166 plain 07:48:20; NEC only |
| [anec-m2gh-wec-gap](../proofs/anec-m2gh-wec-gap/receipts.json) | `ce41afa25f19` / `ca9d8488a2b1` | 08:19:15 → 201 08:19:46 → 170 plain 08:21:20, 171 paranoid 08:27:17; G3 WEC |
| [anec-m2gh-dswave](../proofs/anec-m2gh-dswave/receipts.json) | `085230d891ef` / `cf13a5464fc9` | 08:36:30 → 207 08:37:44 → 176 plain 08:39:33; WEC and NEC |

Common Challenge lines 1–221 match: 19–64 curvature and sign; 103–134 affine geodesic on all reals, nonzero null velocity, AC timelike exclusion and integral; 158–191 Lorentzian metric, timelike coordinate differential, conserved stress and integrable **total**; 199–221 null residual and one smooth pullback, not necessarily onto. WEC lines 225–237 include all causal vectors; 247–265 (corner 242–260) require both bounded-time endpoint implications on locally AC curves, positive coordinate speed a.e. No smallness, state, extension, scalar dynamics, DEC or SEC premise.

- Wedge Challenge 270 / Main 2451: `aU`, `mir`, `SclM_eq`, `ein_mir_mem_anomW`, `cauchyTime_mir`, `EU_nonneg`, `clause_wedge` at 1149,1387,1724,1828,2050,2265,2352 confirm $E$ is `pO` with both inputs negated. NEC follows by inclusion.
- Corner Challenge 269 / Main 3918: `Pw` 3536, `Bw` 3714, `scl_null` 3771, `nec_C` 3833, `axisOK_C` 3879 reproduce the integrated step and restricted null test. Common corner/shifted `hp_ach` 2076/2126, `φW` 2357/2407, `cauchyTime_W` 2848/2898, `ΓW_anec` 3352/3402 give the lens and axis, not the extra sheet.
- G3 Challenge 272 / Main 2078: 1878,2049,2078–2099 use the open horospheric chart, $\omega_0^2=1/(\beta-\alpha)$ and $a_0^{-2}=5/[2(-\alpha-\beta)]$. The null polynomial's first endpoint vanishes at $\beta=0$; the denominator excludes $\beta=-\alpha$.
- Shifted Challenge 273 / Main 4446–4488: 1615,3576,3615–18,3852–61,4249,4285,4317,4404 confirm the bump, $w_D=-\log U$, `ND` and `LD` equal to $N_D$ and $-\rho_D/Z_D$ respectively (the latter multiplies **Minkowski**, not physical metric). `wec_D` holds before pullback. Both negations use the same pulled-back witness. Full-domain Cauchy time and inextendibility are analytic comparisons, not root clauses.

[Export](../proofs/README.md) metadata and [replay limitations](../proofs.md): all four configurations specify `Challenge` versus `Main`, the matching root, `enable_nanoda`, and only `Classical.choice`, `Quot.sound`, `propext`. Lean `v4.35.0`; Mathlib input `v4.35.0`, resolved revision, Lake pin and reported export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. All eight transitive revision strings agree across manifests. Exported receipt hashes, modes, times and checker lists match status. These observations do not verify historical caches or clear the historical manifest warning. The [cited public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/899f25485cbeac8072c2596927489be03e62fe7b/research) has no `research/proofs` entry. I did not authenticate discussion order, a public revision chain or later publication, and ran no comparator. **Internal evidence only; public replay unverified.**

**Register disposition.** R1 partial, R8 open per M4. R2 quantitative checks pass with M1 pending. R3 simultaneous exclusion only; R4 cuts and extensions checked, including two analytic $C^2$ inextendibility arguments, not a result for A02's own profile. R5 passes with the paper's explicit DEC uncertainty. R6 full-slice analogue only, not A01's hemisphere. R7 separate non-Friedmann companion defensible given the spacelike normal, domain-dependent NEC and full-domain WEC wave. R9 passes: neither warp nor priority inference. S01–05 and S08 remain sibling-specific; this comparison does not clear them. S10a–e: retain flat-first synthesis separately, dictionary and restricted hypotheses present, template pending, P05 separate, mathematical claim not pipeline validation. S11a historical cosmology and S11b standalone Simon, Jordan-frame and closed-slice literature not relied on here and unchecked; Parker–Simon checked above. S12a–c: this role only, tensor checks and available order below/above, other review and public history not certified; retain human gate.

## Reproducible calculation

Run `python3 -` with the block on stdin, standard library only. Executed independently in isolated Python. Matrix tests use (1) and the local Ricci/Hessian reductions, not a metric-to-curvature proof. Throat $\mu=1$, $A=8$, with formal jets (not all physical points); corner $U=2$, $L=1$ and illustrative $(B_0'',B_0',h'')$ for wave, overlap and static cases; shifted $\ell=(2/5,0,1,0)$, $h''=-3$ and consistent transverse identities. The finite substitutions are not extrema or global proofs. The last test uses the geometric bound on the exponential tail and coefficients in ascending powers. No part is a Lean verification.

```python
from fractions import Fraction as q
from math import factorial
# Residual of (1) in mixed components; J = raised Hessian of R.
I = range(4)
def mat(f): return [[q(f(i,j)) for j in I] for i in I]
def prod(A,B): return mat(lambda i,j: sum(A[i][k]*B[k][j] for k in I))
def tr(A): return sum(A[i][i] for i in I)
def residual(M,J,a,b):
    R=tr(M); P=prod(M,M)
    return mat(lambda i,j: M[i][j]-R*(i==j)/2
      +a*(2*J[i][j]+(R**2/2-2*tr(J))*(i==j)-2*R*M[i][j])/6
      +b*(P[i][j]-2*R*M[i][j]/3+(R**2/4-tr(P)/2)*(i==j)))
# Throat: mu=1. R=-6 S g(z); dz/dx=t, dt/dx=S, S=1-t^2.
def diag(x,y): return mat(lambda i,j:(x if i==0 else y)*(i==j))
for w,t,r in [(q(0),q(0),1),(q(1,2),q(2,3),4),(q(3),q(-1,4),9)]:
    z=w+q(3,2); S=1-t*t
    g=(z-1)/z**2; d=(2-z)/z**3; dd=(2*z-6)/z**4
    M=diag(-3*S/z,2*S/z**2-S/z)
    J=diag(-6*S*((dd-4*d+4*g)*t*t+(d-2*g)*S),-6*S*(d-2*g)*t*t/z)
    D=residual(M,J,-8,8*r)
    P=(248*w**3+492*w**2-262*w-407)/32
    Q=-12*w**3-34*w**2-11*w+q(23,2)
    assert -(D[1][1]+D[0][0])*z**4/(8*S)==P+S*(Q+4*(r-1)*(1+w))
# s,v,xi,y.  eta is its own inverse.
eta=mat(lambda i,j: -1 if i+j==1 else int(i==j and i>=2))
for j,d,H in [(0,-1,-2),(1,0,-2),(1,0,0)]:
    U=q(2); m=U*j-3*d*d
    M=mat(lambda i,k:m*(i==k)+2*U*(j*(i==k==2)-H*(i==1 and k==0)))
    D=residual(M,diag(0,0),0,q(-1,2))
    print('corner Dss, Nxi:',-D[1][0]/U**2,D[2][2]-D[3][3])
# Shifted wave: make Z,b,t consistent via b=Z*(1-t^2).
for a,b,t in [(0,1,q(3,5)),(1,4,q(0)),(1,4,q(-4,5)),(1,q(10,3),q(12,13))]:
    B=q(1)/(4*a+2*b); Z=B/(1-t*t); L=[q(2,5),0,1,0]; H=-3
    def basis(x,y,z):
        return mat(lambda i,j:x*eta[i][j]+y*L[i]*L[j]+z*(i==j==0))
    inv=mat(lambda i,j:Z*eta[i][j]); R1=-12*Z*t; R2=12*B-24*Z
    M=prod(inv,basis((3*B-2*Z)/Z,2,2*t*H))
    J=prod(inv,basis(-t*R1,R2+2*t*R1,R1*H))
    D=residual(M,J,a,b); N=4*(b-3*a)*Z+12*a*B
    rho=(b-3*a)*Z**2-6*a*B*Z+3*(4*a+b)*B**2
    assert tr(J)==-12*B*Z and D==prod(inv,basis(-rho/Z,N,0))
    print('shift rho, p-rho:',rho,Z*N-2*rho)
# DEC stationary equation scaled by 32. Bound exp(2w) by series with geometric tail.
C=[-669,-354,1696,1976,496]
A=C
for _ in range(3):
    A=[2*x+((i+1)*A[i+1] if i+1<len(A) else 0) for i,x in enumerate(A)]
print('third derivative exponential polynomial:',A)
for w in [q(729,1000),q(73,100)]:
    T=sum((2*w)**k/factorial(k) for k in range(13))
    U=T+(2*w)**13/factorial(13)/(1-2*w/14)
    c=sum(x*w**k for k,x in enumerate(C)); d=32*(24*w**3+70*w**2+68*w+q(45,2))
    assert q(429,100)<T<U<q(431,100) and c>0
    print('bracket:',w,c*U<d,c*T>d)
```

Observed:

```text
corner Dss, Nxi: 0 0
corner Dss, Nxi: -6 4
corner Dss, Nxi: 0 4
shift rho, p-rho: 1393/1024 -143/512
shift rho, p-rho: 19/144 -11/72
shift rho, p-rho: 1219/11664 1381/5832
shift rho, p-rho: -18717/640000 418233/320000
third derivative exponential polynomial: [22608, 120912, 120416, 39616, 3968]
bracket: 729/1000 True False
bracket: 73/100 False True
```
