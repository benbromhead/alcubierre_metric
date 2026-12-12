# R20 · A07i, A07h.1, A07l — physical relevance, cycle 3

**Independent agent verdict: minor revision; hold submission.** [Version 3](cauchy-chart-counterexamples.md), SHA-256 `31ceb7f625509d19ea33c53f8e61342cf1b472acf48f8a4b0ec0d433d3cc34a4` (matched). The added wave works as a counterexample for the stated local law, even without the lens. It does **not** demonstrate a controlled violation of self-consistent achronal ANEC in semiclassical gravity. The full shifted wave has a particularly direct conformal-vacuum candidate, but also unbounded curvature, a reconstructed potential unbounded below and no perturbative control. A comparator receipt establishes none of those physical interpretations. Independent clean replay and a **human specialist in quantum field theory on curved spacetime** are still required before submission. No same-cycle correctness report used.

## Requests on this digest

1. **R20v3P1 — minor, open, §§4.1, 4.3, 5.** Separate three questions for (12): existence of a conformally transported state, inclusion of a finite gravitational counterterm in the effective source, and validity of the resulting semiclassical approximation. The scalar count match alone supplies no state, as the draft says. But the exact transformation it cites gives considerably more than a trace match on this full domain. Identify the candidate and the counterterm explicitly, or delimit the non-realization disclaimer to what the paper proves. Disclose that the inverse canonical scalar for (14) has a potential unbounded below. Neither observation warrants a stability or physical-violation claim. Calculations below.
2. **R20v3P2 — minor, open, §5.** The wave comparisons cover (10) and prescribed-background anomaly violations, but not the closest wall-wave construction I found for (12). Compare [10], (2.1)–(2.4), (3.1)–(3.2): same metric form after changing coordinates, different wave equation. The distinction is the cancellation by the prescribed local tensor, not a new class of wave coordinates. This is not a priority finding.
3. **R20v3P3 — minor, open, §§1, 5.** Reserve $t$ for the wave Minkowski time and use a distinct proper-time argument in the G3 row; add the wave Cartesian pair $t,z$ to the key, distinguishing the latter from the transverse planar coordinate in (2). In the A09b row distinguish the conditional signs on $Y>0$ in I from the global null sign **and** $\beta+9\alpha\le0$ for monotonicity in II. The current sentence identifies the setting but not the hypotheses; monotonicity alone is not rigidity. No change to the chart theorem.

### Recheck of earlier requests

[Register](../../DISCOVERIES.md) `c27f7aede1df8cf01447f7b88dd9391ac1ff92b6594dbb650d4fa3a5d2f1153e`, lines 52–66, 74–84, 526–536, 594–598, 639–642. Earlier digests and reports, in order (short hashes throughout are SHA-256 prefixes):

- v1 `becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4` → [correctness](cauchy-chart-counterexamples.review.md) `81fc5bf7e923`, [physics](cauchy-chart-counterexamples.review2.md) `072ca015155a`.
- v2 `8d43cbdf2bfc5751709e1381e56886f1652d6246d5a47fcd6ecadf8af666dea0` → [correctness](cauchy-chart-counterexamples.review3.md) `aa04dc490927`, [physics](cauchy-chart-counterexamples.review4.md) `e8750fcd35f5`. Prior paper bytes are identified by the records, not independently reconstructed from revision history.

| Request | Disposition on v3 |
|---|---|
| R20M1 / P1 | Closed, §5. Flat rigidity uses $F_{\rm flat}=f-2\beta H^2>0$ with $\beta\ge0$, or the common $9/11$ cap. The old examples have $F_{\rm flat}=1/2-2H^2$ and $9-52H^2$, crossing zero despite positive $f$. |
| R20M2 / P4 | Original local issues closed, §§1, 5–6: effective factors, line versus eigenvalue, vector versus wave coordinate, non-Friedmann Ricci types, table cells, Cauchy predicate, roots and reported chronology. One abstract, a common key, consistent table widths and eight numbered references. New G3 notation under P3; no series-wide template sign-off. |
| R20M3 / P3 | Closed for the stated regimes, abstract and §§4.2–4.3: slice radius, dimensionless amplitudes, AdS scale versus frame, chart width, counts and prescription. Added wave has exact simple eigenvalue and divergent ends in the abstract. |
| R20M4 / P5 | Closed, §§2, 3.1–3.4. Complete sheet, cap versus overlap, noncompact diamond and extension qualifications survive. The stronger inextendibility argument is analytic, not part of a receipt. |
| R20P2 | Closed for the original pair, §§4–5: finite wall, state term, horizon, cutoff, scheme, no propagator inference, physical conjecture versus truncated law and order reduction. New wave under P1–2. |
| R20E1 / R20v2M1 / R20v2P1 | Closed, §4.3: [1] (3.4), (3.6)–(3.9), $-18$ in (3.8) and two Majoranas per Dirac. |
| R20v2M2 / R20v2P2 | Closed, §§1, 5–6: $\tilde v$, common $c$, A02 covers the wedge for NEC, A07i adds WEC, chronology marked reported. |
| R20v2P2.1 | Incorporated correctly, §4.1. Obstruction for **one smooth minimally coupled canonical scalar** obeying its equation on the entire corner lens, not a general matter exclusion. |

## Physical checks

### New wave and matter

Use $Z=Z_D$, $B=b_D$, $t_D=\tanh\chi$, $\delta=\beta-3\alpha$ here. In mixed form the Ricci tensor is $(3B-2Z)I+2P+2t_Dh''J$ with $P=g^{-1}\ell^2$, $J=g^{-1}ds^2$, $P^2=ZP$, $PJ=JP=J^2=0$. Thus $R=12B-6Z$, $\operatorname{tr}M^2=9B^2+3(3B-2Z)^2$. For a scalar function of $\chi$, subtracting (8)'s connection from the ordinary Hessian gives the three terms in §3.3; in particular $\Box R=-12BZ$. The algebraic null factors are $f+2\beta(Z-B)$ and $f-2\beta B$; the Hessian adds $-4\alpha Zt_Dh''$ to the $ds^2$ component of $D$. The sum is $2t_Dh''[1-(4\alpha+2\beta)B]$, zero at precisely the stated tuning for a nontrivial pulse. Dropping the nilpotent term before squaring would miss this test.

The remaining coefficients are (14). Direct differentiation gives $d\rho_D/dZ=2\delta Z-6\alpha B=Z\,dN_D/dZ-N_D/2$, the conservation equation. For $\alpha>0$ the lower allowed ratio is $(\sqrt{61}-1)/2\simeq3.4051$, not $4.5$. At equality the density vertex $Z/B=3\alpha/\delta>1$ is attained even in the lens (take $s>3/2$). Just below threshold with $3<\beta/\alpha$ the vertex is negative. The calculation below also tests $10/3$ away from the vertex. For $\alpha=0$, $N_D=4\beta Z$ and $\rho_D=\beta(Z^2+3B^2)$; no division by $\alpha$ is needed.

For the canonical inverse construction, $\psi_\chi=\sqrt{N_D}$ gives

$$
\mathcal V=\rho_D-ZN_D/2=-\delta Z^2-12\alpha BZ+3(4\alpha+\beta)B^2.
$$

With $\psi(0)=0$, $\psi\sim 2\sqrt\delta\,\operatorname{sgn}(\chi)\sqrt Z$ at the ends, so the field covers the whole real axis and $\mathcal V\sim-\psi^4/(16\delta)$. One cannot cure the negative tail merely by choosing a different extension outside the sampled field range. This is a smooth on-shell reconstruction (conservation and nonzero gradient imply the scalar equation), not a stable matter theory selected in advance. For the throat $\psi'=\sqrt{E+p}$ likewise gives $\mathcal V=(E-p)/2$ on its attained open interval only. For (10), in a static neighborhood across $\xi_*$, null vectors in the constant-$\xi$ three-plane span it. Their zero contractions force $d\psi$ normal to it. The flat region forces a constant field at a critical value; the regular scalar ODE in §4.1 then has unique constant continuation, inconsistent with $N_\xi>0$ on the left. Otherwise $D$ means **residual**, not independently established matter.

**State versus counterterm.** On the full (12), $\Omega=1/U$ is positive and smooth at every finite point. The identity between the two globally hyperbolic conformal spacetimes is onto and preserves time orientation; no condition at a finite boundary is needed. For a massless conformally coupled scalar the candidate is $W_g(p,q)=U(p)U(q)W_\eta(p,q)$ from the Minkowski vacuum. Positivity follows by rescaling test functions with their volume measures; [9] transports the commutator and microlocal spectrum. This does not follow from a trace alone. With zero flat vacuum stress, [4] (28)–(32), **before** dropping total derivatives or expanding, gives per scalar $(-H^{(1)}/6-H^{(3)})/(2880\pi^2)$ in that prescription. For $n_0$ copies the stress-side $+n_0H^{(1)}/(17280\pi^2)$ in [5] cancels the first term. Multiplication by $8\pi G_{\rm N}$ gives exactly the $\alpha=0$ shifted example. The bare choice of state does not tune that gravitational coupling. This is a conditional analytical identification using the cited renormalization prescription, not a new certified state, a proof of small omitted terms, or a result about negative $\beta$. It is stronger than saying only that a field count fits. No inference about uniqueness or a vacuum preferred by an observer.

### Signs, scales and joint cutoff

The following are **global** tests in order NEC/WEC/DEC/SEC. One failure direction suffices. Since the negative integrated total has $G_{kk}<0$ somewhere and $Q_{kk}\le G_{kk}$ there, both fail all four conditions, including SEC by timelike approximation to the null direction.

| Geometry | $G$ | $Q$ | $D$ |
|---|---|---|---|
| Throat, also full slices | no/no/no/no | no/no/no/no | yes/yes/partial/no |
| Corner lens | no/no/no/no | no/no/no/no | yes/no/no/no |
| Shifted lens and full wave | no/no/no/no | no/no/no/no | yes/yes/no/no |

For type I pressures $(p,-\rho,-\rho)$ with WEC, DEC requires $p\le\rho$ and SEC $p\ge\rho$. In (14) $p-\rho=ZN_D-2\rho_D$ is $-(4\beta+6\alpha)B^2$ at zero and grows as $2\delta Z^2$ in the tail. In (10) the wave density is $-3/(2L^2)$ and static SEC fails because $B_0''/B_0'^2\to\infty$ forces $N_\xi>2p_\xi$ near $\xi_*^-$. Full (10) loses residual NEC and hence all four.

For (2), normal and slice Ricci entries are $-3b''/b$ and $2(1-b'^2)/b^2-b''/b$. With mixed Hessian entries $R'',KR'$, the normal-minus-slice differences of $H^{(1)},H^{(3)}$ are $2(R''-KR')+4RY,-4XY$. This gives (3) with density $E$, not $p$. The sign proof in (4) uses bounds, not sampled extrema. The cubic density tail excludes SEC. The draft's center DEC exclusion is correct but weak: **at $w=1/2$**, (4) gives $\widehat E-\widehat p=-12+(6r-10)/e$. Thus DEC fails at least for $1\le r<2e+5/3$, not just below $167/128$. This is an off-center exclusion, not an optimized boundary or a demand for reclassification. I leave larger ratios undecided.

- Throat: differentiating $(Z-1+u)e^{-2w}/Z^2$ with the **throat** $Z=3/2+w$ and $u=0,r$ gives the minima $-23/9$ and $1-64(r+1/2)/9$ for $f,F$. Width $\sqrt{A/8}$; center $A|R|=A|R''/R|=32/3$, $|\beta R^x{}_x|=16r$. Both factors cross zero.
- Corner: $f=1$, $F_{\min}=0$. The nilpotent part is invisible to $|\beta\lambda_{\rm Ric}|=3/2$. At $s=0$ the unit-frame contribution is $-4U/e$; $h''''(0)/h''(0)=6$ gives the stated $6U^2-2U/e$ component rate. Neither one coordinate unit nor the constant AdS scalar curvature bounds the local variation uniformly.
- Shifted: $f_{\min}=F_{\ell,\min}=1-2\alpha B$, $F_{s,\min}=2\alpha B$. At a generic pulse point subtracting the triple eigenvalue leaves rank two, so there is no restricted scalar $F$ and no ghost or propagation conclusion. Even the **simple** spectral amplitude $3\beta B>9/11$ since $\beta>3\alpha$; the triple eigenvalue is unbounded. In the unit transverse direction $U\partial_\xi$ at $\chi=0$, $\beta|(\nabla^2R)_{\hat\xi\hat\xi}/R|=2\beta B$. At $Z=2B$ the scalar vanishes but $\Box R=-24B^2\ne0$. Thus this witness also fails the proposed zero rule in any frame. The tail logarithmic rate grows as $2\sqrt Z$.

For example require the §1 cap $c\le9/11$ **and** all $B_*|(\nabla^2 R)_{ij}|\le 10^{-2}|R|$, $B_*=\max(|\alpha|,|\beta|)$, in the natural diagonal orthonormal frame for (2) or the $U$-scaled Cartesian frame for the waves, including zeros. All three fail by amplitude regardless of that derivative constant. This is not a derivative-only impossibility theorem. Values above are analytic diagnostics; the finite jet checks below are not global bounds.

**Units.** With $\hbar$ and light speed one, $\ell_P^2=G_{\rm N}$, physical stresses are curvature stresses divided by $8\pi G_{\rm N}$. Tracing (1) gives $\alpha\Box R-\beta E_4/2$ in conformal flatness. In [5] the two numerator vectors for real scalars, Dirac fields and vectors are $(1,6,12)$ and $(1,11,62)$ over $360\pi$ in Planck units, with $-48\pi\alpha_0$ added to the first. In [1] replace $12$ by $-18$, equivalent to raising $\alpha_0$ by $n_1/(576\pi^2)$; Euler sign unchanged. At $r=1$ the scalar tuning $n_0/(8640\pi^2)$ gives $b(0)^2/\ell_P^2=n_0/(1280\pi)$, $\mu^{-2}/\ell_P^2=n_0/(2880\pi)$ and $|R(0)|\ell_P^2=3840\pi/n_0$. The shifted tuning above gives $\kappa^{-2}/\ell_P^2=n_0/(180\pi)$ and $R(0)\ell_P^2=1080\pi/n_0$ at $\chi=0$. Getting below one locally is not uniform control or even necessarily well below one. The corner has $L^2=2|\beta|$, $|R|\ell_P^2=6\ell_P^2/|\beta|$ on the pulse and **no** such nonnegative count realization.

### Causal and extension checks

- In (2), $d\lambda=b^2d\zeta=b\,dx$, hence the selected line is complete and the integral $-2\int Y/b\,dx$ is negative and finite. Constant-normal slice null geodesics instead have finite planar past length. The full $\mathrm{dS}_3$ fiber retains all local signs; at the comoving origin $T=\zeta$ with fixed angle, and $|d\zeta|<dT$ defeats any timelike shortcut. Bounded $T$ gives endpoints. Product null geodesics project to complete geodesics and $b^2$ has a positive floor. This is not the chart topology, nor a proof of completeness of every geodesic type.
- In (6)–(7) the two cap clearances have opposite monotonicities, the log ratio increases weakly, and bounded time controls $s,v$ and transverse variation by $\sqrt{2\Delta s\Delta v}$. The image is a proper open subset, not a proper map into the whole space. On each stated sheet line $v=0$, $d\lambda=U^{-2}ds$, $\int G_{kk}d\lambda=-2\int U_s^2ds$; for (12) $\sinh(\xi+h)$ cannot vanish throughout a changing pulse. Strict increase of $v$ on timelike curves preserves achronality even on full conformal Minkowski space. Other rays hit caps at finite affine length.
- For (10), keeping the nilpotent block gives the $-4\beta h''B_0''$ overlap term of (11). Crossing a cap need not enter the overlap. In the larger sign-preserving region the diamond segments have squared interval $\xi_j^2-1<0$ and a missing limit. At $s=0,\xi>\log2$ the bracket multiplying $-2/e$ is strictly positive. On the escaping ray $t=s,z=0,Y_0=C- s$ in the past tail, $W'\to2C$ and $Z^0\to-L$; a small positive-$W$ neighborhood there is already exact AdS. Local continuation is credible; no global sign or achronality conclusion beyond the full conformal domain follows.
- On full (12) the Cauchy time is Minkowski time, but every null line with transverse velocity escapes at finite affine length with $R\to-\infty$. Constant-$\xi$ lines have infinite length. For a connected same-dimensional $C^2$ extension, short signed geodesic steps in four independent frame-null directions depend $C^1$ on initial data; their derivative at zero spans the tangent space. Thus broken-null reachability classes are open, and a first exiting segment would contradict either null completeness of full (2) or scalar blowup of full (12). I find no gap for that regularity. Full (12) is inextendible in this sense **and null incomplete**. All three certified charts extend. None of this settles the separate small-amplitude lens or spatial hemisphere problems.

## Literature and overlap

Numbers 1–8 follow the draft. Primary texts checked at the following locations, not inferred from abstracts.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=11), pp. 5, 7, 9–11, (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): same unit de Sitter slicing, transverse conservation and quadratic pressure. A zero radius horizon removes the independent $p_0/b^4$ term, not compelled here. The p. 10 cutoff objection concerns negative $p_0$ neglecting the anomaly. Their supersymmetric choice has $d=0$ before a finite shift.
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4, (5): static areal-radius shape function, unlike (2).
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5, (16)–(20): the §5 shift cancels the cross and squared first-derivative terms, yielding profile $-2C_0''Y_0$ in their sign convention; their nonminimal scalar equations are not imposed.
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), §III (28)–(35), (37)–(38), §V; [rendered equations](https://ar5iv.labs.arxiv.org/html/0910.5925#S3.E28). (34)–(35) agree with (8) at $\omega=-\log U$; $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$. Their localized small-deformation example, unlike the transformation law itself, is perturbative. They do not impose self-consistency.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13, (2.5), (2.7)–(2.15): flat RW conformal vacuum; their $+3H^4=-H^{(3)}_{tt}$ here. The $+\alpha_0H^{(1)}$ in (2.12) comes from the gravitational action, not from changing states.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3, Condition 1 and discussion: complete achronal line and full ordinary plus induced stress, with curvature well below Planck. The local-law antecedent is insufficient.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), §2 pp. 9–11 after (2.9), (2.10)–(2.13): iterative substitution and further branch selection. Fixed-ratio divergent characteristic curvatures do not give a regular small-correction family here.
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), §VII pp. 29–31, (VII.2)–(VII.7): reverse the line-element sign; $b_H^2=x^2+a_H^2$, $R=0$. He uses $\bar R\bar g/2-\overline{\mathrm{Ric}}$. Independently $Y=-2X=2a_H^2/b_H^4$ gives $G_{kk}=-4a_H^2/b_H^6$, $D_{kk}=(1+2\beta X)G_{kk}<0$ sufficiently far out. A close geometric precedent, not residual WEC.
9. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=8), pp. 3–4 Definitions 1.1–1.2 and pp. 7–9 Lemmas 2.2–2.4, (3): causal propagator and microlocal spectrum for conformal embeddings, test-function weight three. Applied above only to an onto conformal map; not a stress renormalization theorem.
10. [Chamblin–Gibbons v3](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2, (2.1)–(2.4), (3.1)–(3.2). Set $v=V_w-h'\chi+\tfrac12\int h'^2ds$, $dr_w=d\chi/U$, $e^{A_w}=1/U$. Then their $u=s,v_{\rm CG}=2V_w$ gives their wall-wave form with $H_w=2\chi h''$. In four dimensions their source-free wave operator on this profile gives $H_{w,r_wr_w}+3A_{w,r_w}H_{w,r_w}=-4Zt_Dh''$, generally nonzero (no remaining transverse dependence). Their Einstein-scalar mechanism does not supply (14); this profile needs the additional term. No priority claim.

Companion checks: [A08a](flat-frw-rigidity.md) `8ad66b1d39e2` lines 42–76; [A07d](closed-frw-rigidity.md) `4e1524e1be27` 26–43 (strip, calibration, endpoints); [A09b](frw-classification.md) `0be3e7357931` 46–60, 99–116; [A01](anomaly-classification.md) `a0352f9f7324` 9–21, 82–89 (no Cauchy premise); [A02](small-curvature.md) `076796168de6` 56–69, 193–217 (same lens and broader NEC wedge); [A03](positive-coupling.md) `385fd92010dd` 55–75, 91–99 (both factors positive); [A04](open-vacuum-bounce.md) `1e4a20e6f53e` 46–70 (chosen $\Lambda=-3\beta/\alpha^2$). G3 is the distinct open FRW comparison below, not another wave.

## Formal evidence and limits

Read-only status. Checked contiguous numbered pages, removed display prefixes and restored final LF. All eight complete `Challenge.lean` and `src/Main.lean` SHA-256 values match §6 and the indicated receipt records; each one-line `src/Statements.lean` also hashes to its export entry. All four challenges intact. UTC 2026-12-12 creation → proved attempt → comparator finish, truncated to seconds:

| Project / recorded acceptance (exit 0) | Challenge → Main hash prefixes | Times and source anchors |
|---|---|---|
| [anec-m2gh-wedge, 164 plain](../proofs/anec-m2gh-wedge/receipts.json) | `2387a736db02` → `4e6f1ddd360e` | 07:35:28 → 198 07:36:07 → 07:37:48. Challenge 270; Main 1149, 1387, 1724, 1828, 2050, 2265, 2352, 2451: spacelike swap with negated inputs, WEC including edge. |
| [anec-corner-nec-gh, 166 plain](../proofs/anec-corner-nec-gh/receipts.json) | `14219635c5a5` → `9a5b4b525536` | 07:44:59 → 200 07:46:00 → 07:48:20. Challenge 269; Main 1592, 2357, 2848, 3352, 3511, 3536, 3714, 3771, 3833, 3879, 3918: $P_w'=T_0-1$, overlap term, NEC only. |
| [anec-m2gh-wec-gap, 170 plain / 171 paranoid](../proofs/anec-m2gh-wec-gap/receipts.json) | `ce41afa25f19` → `ca9d8488a2b1` | 08:19:15 → 201 08:19:46 → 08:21:20 / 08:27:17. Challenge 272; Main 1878, 2049, 2078–2095: $a_0^{-2}=5/[2(-\alpha-\beta)]$, $\omega_0^2=1/(\beta-\alpha)$, WEC, $0\le\beta<-\alpha$. |
| [anec-m2gh-dswave, 176 plain](../proofs/anec-m2gh-dswave/receipts.json) | `085230d891ef` → `cf13a5464fc9` | 08:36:30 → 207 08:37:44 → 08:39:33. Challenge 273; Main 1615, 1790, 1961, 1995, 2401–07, 2898, 3271, 3402, 3576, 3615–18, 3852–61, 4249, 4285, 4317, 4404, 4446–88: $w_D=-\log U$, `LD` is $-\rho_D/Z$, **same** pulled-back axis and stress for both negations. |

Common Challenge 1–221 identical: 19–64 curvature signs and local law; 103–134 nonzero two-sided affine tangent and AC timelike exclusion; 158–191 smooth Lorentz metric, timelike time differential, conserved stress, componentwise field equation, integrable **total** contraction; 199–221 global pullback without surjectivity and conserved null-positive residual. WEC files 225–237, 247–265 include all causal vectors and both endpoint tests, corner 242–260 only adds the endpoint criterion to NEC. No derivative, state, DEC/SEC, inextendibility, sheet or all-geodesic completeness clause. The full-domain WEC lemma is stronger than the domain needed by the wave root; the full-domain geodesic and extension conclusions are analytical.

[Local archive](../proofs/README.md) `767159cad211`, [replay limits](../proofs.md) `8b8e85ae4a1e`. All four exported comparator files specify Challenge versus Main, the matching single root, nanoda enabled and only `Classical.choice`, `Quot.sound`, `propext`. Plain receipts list nanoda and lean-default; 171 additionally lists leanchecker-paranoid, lean4lean, con-leche and con-ron. All four metadata hash sets agree with the read inputs. Lean `v4.35.0`; Mathlib `inputRev` `v4.35.0`, resolved `56a005855ea17e0b0958f73ec801ae140b0a1679` equals the Lake pin and recorded export HEAD. All nine resolved package entries agree across the four manifests. This does not clear the historical manifest warning or authenticate historical binaries or caches. At the [cited public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/899f25485cbeac8072c2596927489be03e62fe7b/research) there is no `research/proofs` directory in the listing. Internal chronology is not an ordered public statement/proof revision chain; backfill cannot establish the original order. **Local evidence only; public replay unverified.** No rebuild or pipeline certification.

**Register dispositions, confined to this paper.** R1 partial, R8 open as above. R2 numerical regimes checked; new interpretation under P1. R3 joint exclusion only. R4 central cut and two distinct inextendible extensions checked; not a small-amplitude result. R5 signs and unknowns checked. R6 full de Sitter comparison only, not the round spatial hemisphere. R7 separate companion justified by the spacelike WEC reduction and two different null cancellations; G3 stays in the map. R9 title and abstract concern the local law, no propulsion or causal-shortcut inference. S10a common reduction and map present, P3 pending; b dictionary, scales and negative-corner WEC limitation present; c mathematical implication, not a pipeline result, P05 separate. S11a Fischetti–Hartle–Hu, Anderson and Starobinsky not relied on or checked here; S11b [7] checked, standalone Simon, Jordan-frame and Hawking–Hertog–Reall comparisons unchecked. S12a this role only; require independent same-digest correctness review. S12b tensor check below, original public history not established. S12c retain open items and human gate. Other drafts' S01–05/S08 requests are not closed by these comparisons.

## Independent runnable calculation

Executed in isolated Python, standard library. Run `python3 -` with the block on stdin, assertions enabled. Signature and tensors as in (1); covariant component construction, not a call into the proofs. For waves use coordinates $(s,v,\xi,y)$, inputs $z=U^2$, $d=\partial U/U$, $j=\partial^2 U/U$ and the covariant scalar Hessian. Shift jets $h'=2/3,h''=-3$ test cancellation with nonzero mixed components, not a claimed sample of the locked bump. First rows: $\alpha,\beta,t_D,\rho_D/B^2,(p_\perp-\rho_D)/B^2$. Corner jets $(B_0',B_0'',h'')$ at $U=2,L=1$ print $D_{ss},D_{\xi\xi}-D_{yy},U^2D_{sv}$. Throat uses $\mu=1$, normal index 1, $w''=S$, $(w')^2=1-S$; varying $S$ independently probes formal jets, not extrema. Last row checks a below-threshold shifted jet, printing only density after the three inputs. Exact finite substitutions, **not Lean or a global proof**.

```python
from fractions import Fraction as F
I=range(4)
def mat(fn): return [[F(fn(i,j)) for j in I] for i in I]
def mul(a,b): return mat(lambda i,j:sum(a[i][k]*b[k][j] for k in I))
def tr(a): return sum(a[i][i] for i in I)
def D(g,gi,ric,H,a,b):
    m=mul(gi,ric); r=tr(m); rr=mul(ric,m); lap=tr(mul(gi,H)); m2=tr(mul(m,m))
    def comp(i,j):
        x=ric[i][j]; y=g[i][j]
        h1=2*H[i][j]-2*y*lap+y*r*r/2-2*r*x
        h3=rr[i][j]-2*r*x/3+(r*r/4-m2/2)*y
        return x-r*y/2+a*h1/6+b*h3
    return mat(comp)
eta=mat(lambda i,j: (i==j and i>1)-(i+j==1))
def wave(z,d,j,H,a,b):
    g=mat(lambda i,k:eta[i][k]/z);gi=mat(lambda i,k:eta[i][k]*z)
    ric=mat(lambda i,k:2*j[i][k]+eta[i][k]*(j[2][2]-3*d[2]**2))
    return D(g,gi,ric,H,a,b)
for a,b in [(0,1),(1,4),(1,F(7,2))]:
    B=F(1,4*a+2*b); delta=b-3*a
    for t in (F(0),F(-3,5),F(9,10)):
        z=B/(1-t*t); e=[F(2,3),0,1,0]; q=-3
        d=[t*x for x in e]; j=mat(lambda i,k:e[i]*e[k]+t*q*(i==k==0))
        r1=-12*z*t; r2=-12*z*(1+t*t)
        H=mat(lambda i,k:r2*e[i]*e[k]+r1*(q*(i==k==0)+d[i]*e[k]+d[k]*e[i]-eta[i][k]*t))
        T=wave(z,d,j,H,a,b)
        rho=z*T[0][1]; N=T[2][2]-T[3][3]
        assert T==mat(lambda i,k:N*e[i]*e[k]-rho*eta[i][k]/z)
        assert N==4*delta*z+12*a*B
        assert rho==delta*z*z-6*a*B*z+3*(4*a+b)*B*B
        print(a,b,t,rho/B**2,(z*N-2*rho)/B**2)
for x,y,q in [(-1,0,-2),(F(-1,4),1,0),(F(-1,4),1,-2)]:
    U=F(2); j=mat(lambda i,k:(y*(i==k==2)+q*(i==k==0))/U)
    T=wave(U**2,[1,0,x/U,0],j,mat(lambda i,k:0),0,F(-1,2))
    print(T[0][0],T[2][2]-T[3][3],U**2*T[0][1])
for w in (F(0),F(1,2)):
    z=F(3,2)+w; m=(z-1)/z**2; u=(2-z)/z**3; v=(2*z-6)/z**4
    for S in (F(1),F(2,5)):
        Rxx=-6*S*((v-4*u+4*m)*(1-S)+(u-2*m)*S); KR=-6*S*(1-S)*(u-2*m)/z
        def diag(p,y): return mat(lambda i,k:(i==k)*[-y,p,y,y][i])
        g=diag(1,1); ric=diag(-3*S/z,(2-z)*S/z**2)
        for r in (1,8):
            T=D(g,g,ric,diag(Rxx,KR),-8,8*r)
            diff=(T[0][0]-T[1][1])*z**4/(8*S)
            if w: assert diff==-12+(6*r-10)*S
            elif S==1: assert diff==4*(r-1)-F(39,32)
print('throat identities at test jets OK')
a=1; b=F(10,3); B=F(1,4*a+2*b); t=F(-15,16); z=B/(1-t*t)
d=[t*x for x in e]; j=mat(lambda i,k:e[i]*e[k]-3*t*(i==k==0)); r1=-12*z*t; r2=-12*z*(1+t*t)
H=mat(lambda i,k:r2*e[i]*e[k]+r1*(-3*(i==k==0)+d[i]*e[k]+d[k]*e[i]-eta[i][k]*t))
T=wave(z,d,j,H,a,b); print(a,b,t,z*T[0][1]/B**2)
```

Observed output:

```text
0 1 0 4 -4
0 1 -3/5 1393/256 -143/128
0 1 9/10 11083/361 17834/361
1 4 0 19 -22
1 4 -3/5 4369/256 -719/128
1 4 9/10 7264/361 48272/361
1 7/2 0 17 -20
1 7/2 -3/5 7345/512 -1295/256
1 7/2 9/10 3445/722 39355/361
0 0 -3/2
0 15/16 1827/512
-47/8 15/16 1827/512
throat identities at test jets OK
1 10/3 -15/16 -13886/2883
```
