# R20 · Independent correctness review, cycle 4

<!-- review: correctness 94d748ebf8d8bbc941fe668a43d652d08b6409822d2f6b6fe1fccf61414adbd7 -->

**Agent verdict: mathematical pass; one minor clarification; hold external submission.** [Version 4](cauchy-chart-counterexamples.md), SHA-256 `94d748ebf8d8bbc941fe668a43d652d08b6409822d2f6b6fe1fccf61414adbd7` (computed). I find no counterexample to the three chart claims. The sharp DEC bracket, the full-slice geodesic argument and the positive **matter** average for the specified split survive independent calculation. None of those three additions is a new comparator conclusion. I used no other cycle-4 review. This is not human QFT-on-curved-spacetime review or a clean replay.

## 1. Requests and revision disposition

- **R20v4M1 — minor, §5 A09b row, line 430.** Name the nonincreasing quantity: “their first quantity $\Omega$ in (5)” or `Om`, not “the quantity in their (5)”. [A09b](frw-classification.md) lines 114–131 gives **two** derivatives there. Its second quantity need not decrease: take $\alpha=\beta=0$, $H=-1$, inverse scale factor $e^{\tau_F}$ on the whole proper-time axis. The residual null expression is zero, `Om` is $-2e^{3\tau_F}$, but `Qf` is $e^{3\tau_F}$. Part II imposes no null completeness. This is a reading hazard, not a refutation of the intended comparison. Using the Lean name avoids overloading §1's conformal multiplier or model tensor.
- **R20v4M2 — external gates, §6, remains open.** Retain the public-input versus historical-revision distinction. Archive an independent clean, pinned replay with actual checker versions, resolved package contents and disposition of the manifest warning. Preserve what is recoverable of pre-backfill history; do not infer it from acceptance times. Require the separate same-digest physics report and **human specialist review in quantum field theory on curved spacetime** before submission. No approval transfers across digests.
- **R20v4M3 — optional analytical additions, §§4.2, 4.4.** The static end of (10) defeats even the specified Hessian-only bound; the transported vacuum alone in (12) has **both signs** of average as the offset changes. Proofs below. Neither result is needed to sustain the claims as written.

**Evidence revisions.** [Register](../../DISCOVERIES.md) SHA-256 `b5ffe62f9fcc0358f144a614b7bd8c7de1d95def041b382b9c5564afdc110b44`; attribution 76–78, requests 84–150, history and supersessions 578–586, 619–694, 715–723, 798–810, 871–885, 930–961, 1023–27, 1084–1129, 1193–1201, 1244–48, 1376–84. I hashed [public v2](https://github.com/benbromhead/alcubierre_metric/blob/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers/cauchy-chart-counterexamples.md) and [public v3](https://github.com/benbromhead/alcubierre_metric/blob/a1d557c745da75adde325e13337354989fd598c7/research/papers/cauchy-chart-counterexamples.md); applying the register's backward text deltas as data to v2, not v3, reproduced v1. [Path history](https://github.com/benbromhead/alcubierre_metric/commits/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/papers/cauchy-chart-counterexamples.md) shows those two publications, not a public v1 lock. Earlier adverse reports remain on their versions (report hashes here and companion hashes below are SHA-256 prefixes):

| Version | Manuscript SHA-256 | Correctness / physics |
|---|---|---|
| 1 | `becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4` | [81fc5bf7e923](cauchy-chart-counterexamples.review.md) / [072ca015155a](cauchy-chart-counterexamples.review2.md) |
| 2 | `8d43cbdf2bfc5751709e1381e56886f1652d6246d5a47fcd6ecadf8af666dea0` | [aa04dc490927](cauchy-chart-counterexamples.review3.md) / [e8750fcd35f5](cauchy-chart-counterexamples.review4.md) |
| 3 | `31ceb7f625509d19ea33c53f8e61342cf1b472acf48f8a4b0ec0d433d3cc34a4` | [b8c73adef09d](cauchy-chart-counterexamples.review5.md) / [5af7e2dc8f4b](cauchy-chart-counterexamples.review6.md) |

| Request | Recheck on v4 only |
|---|---|
| R20M1 / R20P1 | Closed, §5. [A08a](flat-frw-rigidity.md) `d1d02bde5979` lines 44–76: two-sided complete null geodesic, global residual NEC and either the $9/11$ ceiling or $\beta\ge0$ with strict $f-2\beta H^2>0$. Substitution of the two old profiles gives $1/2-2H^2$ and $9-52H^2$ respectively, both crossing zero despite $f>0$; both exceed the ceiling centrally. |
| R20M2 / R20P4 / R20v2M2 / R20v2P2 | Local fixes stand, §§1, 5–6. Effective factors, common ceiling, escaped bars, affine/eigenvalue and vector/generator distinctions, non-Friedmann justification, root map, reported chronology and A02 overlap. Series-wide template not certified. |
| R20M3 / R20P3 / R20v3M1 | Closed, abstract, §§4.2–3: three dimensionless diagnostics, slice radius versus area radius, AdS background versus frame, unit widths, counts, species bounds and explicit simultaneous tolerance. |
| R20M4 / R20P5 | Closed, §§2–3. Full sheet, central cut, noncompact diamond, cap extension and distinct completeness claims check out. |
| R20P2 | Closed locally, §§4–5: finite wall, horizon, state freedom, cutoff, order reduction, no inference to propagators or controlled self-consistency. |
| R20E1 / R20v2M1 / R20v2P1 | Closed, §4.3, [1] (3.8), not (3.9), and explicit Majorana conversion. |
| R20v2P2.1 | Correctly incorporated in §4.1 for one smooth minimally coupled canonical scalar on shell. |
| R20v3M2 / R20v3P3 | Named coordinate issues closed: $z_P,z$, $t,\tau_F$, $V,\tilde v,V_w$ distinct; the translated differential need not be null. A09b I versus II hypotheses corrected; M1 above concerns only identification of the monotone expression. |
| R20v3M3 | Closed analytically, §4.1. Both the earlier weaker exclusions and the stronger bracket rechecked below. |
| R20v3M4 | Public inputs and recoverable order substantiated below. Replay, complete historical chain and specialist gate not cleared; M2 above. |
| R20v3P1 / R20v3P2 | Addressed, §§4.1, 4.4, 5. Transport separated from gravitational tuning and control; unbounded potential disclosed; [10] has the wall coordinates but a different wave equation. |

## 2. Mathematical checks

Numbering (1)–(16) and [1]–[10] follows the draft. Local notation for this report:

| Symbol | Meaning |
|---|---|
| $G,Q,D$ | Einstein source, prescribed term, residual $G-Q$ |
| $M,J_R$ | raised Ricci tensor and raised Hessian of scalar curvature |
| $w,Z,S,r$ | throat log-cosh, $3/2+w$, $e^{-2w}$ and $\beta/(-\alpha)$ |
| $B,Z_D,t_D$ | shifted-wave $\kappa^2,U^2,\tanh\chi$, respectively |
| $P_\ell,P_s$ | endomorphisms obtained by raising one index of $\ell^2,ds^2$ |
| $\mathcal M,Q_{\rm vac},Q_{\rm grav}$ | curvature-normalized matter sum, transported vacuum contribution and finite gravitational term in §4.4 |
| $k,n$ | distinguished affine tangent and arbitrary null test vector |

**Reductions.** Raising (1) yields the stated polynomial: the identity coefficient includes $-\alpha\operatorname{tr}J_R/3$ and $-\beta\operatorname{tr}(M^2)/2$. For (2) the mixed normal and tangential Ricci entries are $-3b''/b$ and $2(1-b'^2)/b^2-b''/b$. Their difference is $-2Y$. The $H^{(1)}$ difference is $2(R''-KR')+4RY$, the $H^{(3)}$ difference $-4XY$ and its normal entry $3X^2$. With $R=-6(2X+Y)$ and $X'=2KY$ these give (3), including the negative sign on the slice entry. The divergence is $p'+3K(p+E)$. Substituting $b'=\tanh(\mu x)$, $b''=\mu S$ gives (4). Every term in the pressure bracket is positive for $Z\ge3/2$ except possibly the last, which is nonnegative. For the density at $r=1$, the exponential coefficient changes sign between $.27$ and $.28$ by strict decrease. In the lower branch $e^{-w}\ge1-w$ can be squared there, and $199/4-19w-12w^2\ge43$. The tangent discriminant and all eight signs for the other branch are reproduced below. Increasing $r$ raises the density. This is not an inference from test jets.

**DEC.** In normalized units conservation gives $3(\widehat E-\widehat p)=(2Z-2)\widehat p-Z\partial_w\widehat p$ even at the neck by continuity. Separating the pressure into the polynomial and $S$ parts at $r=1$ yields precisely $P_*,Q_*$ after scaling the difference by 32. The $r$ slope is $4(1+w)S>0$. At $r=2$ the neck passes but $w=1/2$ gives $-12+2/e<0$. Differentiating the threshold gives $C_*=(1+w)P_*'+(1+2w)P_*$, $D_*=Q_*-(1+w)Q_*'$. The coefficients through degree three of $A_*$ are $-1389,-3868,-2590,3000$; the stated lower bound for higher terms is positive already at four and increases. Dividing by $w^2$ and differentiating therefore gives strict increase with one sign change, from the endpoint limits. The exponential tail factor $(1.46/21)/(1-1.46/22)$ is less than $16/210$. Independently using the endpoint argument itself in that geometric majorant, my outward intervals for $10^{12}A_*$ are $[-83600,-83599]$ and $[2609251,2609252]$. Throughout the bracket $P_*<0<P_*'$, $Q_*<0$, $Q_*'<0$ by substitution and coefficient signs. Mixing the endpoints outward gives $8.450481829344\le r_*\le8.450481833516$, inside the abstract's strict bounds. The maximum is attained, so equality passes. This is a global **residual** DEC criterion, not a field equation or a certified threshold.

**Waves.** The conformal connection gives (8) because $\Box_\eta U=U_{\xi\xi}$ and $|dU|_\eta^2=U_\xi^2$. In (10), writing $m_B=UB_0''-3B_0'^2$, the repeated eigenvalue contributes the derivative multiplier $1+\beta(2m_B-2R/3)$ on the null block, whereas the divided difference for the transverse block adds $2\beta UB_0''$. Lowering gives exactly (11), including $-4\beta h'' B_0''$. In the wave region the whole residual is $3g/(2L^2)$, not positive density. In the static region $p_\xi'=6B_0'B_0''(1-L^2 B_0'^2)=3B_0'N_\xi/U$. The joins are smooth.

For (12), $M=(3B-2Z_D)I+2P_\ell+2t_Dh''P_s$, $P_\ell^2=Z_DP_\ell$, $P_s^2=P_sP_\ell=P_\ell P_s=0$. Hence the scalar is $12B-6Z_D$. Applying the connection to $dR=-12Z_D t_D\ell$ gives $\Box R=-12BZ_D$. In (1) the algebraic $ds^2$ coefficient $2t_Dh''(f-2\beta B)$ cancels the Hessian contribution $-4\alpha Z_D t_Dh''$. The rest gives (14), with $d\rho_D/dZ_D=Z_D\,dN_D/dZ_D-N_D/2$. The condition forces $\delta=\beta-3\alpha>0$; expanding (15) verifies the constant. At positive $\alpha$ the vertex has $Z_D/B=3\alpha/\delta>1$ at the boundary and throughout $3<\beta/\alpha<(\sqrt{61}-1)/2$. The negative branch of $\chi$ realizes it in the lens. Its density is zero at equality and negative below. The separate $\alpha=0$ case needs no division by $\alpha$. A spacelike simple eigendirection or a nonzero nilpotent block rules out Friedmann Ricci type. At generic shifted pulse points subtraction of the only possible triple eigenvalue leaves rank two, excluding the restricted Schouten factor.

**Global geometry.**

- In (2), $b(0)\le b\le b(0)+|x|$ makes $\zeta$ onto. Integrating the speed bounds on a bounded-time tail gives Cauchy limits, and strict $|d\zeta|<d\tau$ excludes a timelike connection on the diagonal. Affine measure $b^2d\zeta=b\,dx$ gives (5), strictly negative with exponentially decaying tails. Constant-normal null rays instead have finite planar past length. At the planar spatial origin the hyperboloid embedding gives $T=\tau$ at fixed angle, so the crossing remains achronal on the full slices, with Cauchy levels by the product speed bounds. For any affine geodesic the normal equation follows from $\Gamma^x_{ij}=-Kg_{ij}$ and conserved fiber squared speed in the $b^{-2}$ clock. Bounded normal speed, bounded fiber-clock increment and smooth normal acceleration on compact $x$ ranges preclude finite-parameter escape of any type. Full hyperboloid geodesics continue by the constant-coefficient ambient equation. This is not an $\mathbb R^4$ extension chart.
- In (6) the potentially singular $d=0$ case has $j>0$. For $j<0$, $2j^2a_c\le2m_cd^2$, and for $j\ge0$ use $a_c\ge2j$. Also $d_\xi^2/d\le4$ where positive by the fourth exponential term. The cap slope estimate follows with the indicated sign of $C_d d_s$. Completing the square makes $v-h_-$ nondecreasing and $h_+-v$ nonincreasing. If $ds=0$ a nonzero future causal vector has $dv>0$; otherwise the $s$ term itself enforces strict time increase. Bounds on $\sigma$ control $s$, the log ratio and both end clearances in the relevant direction. The transverse variation estimate forces convergence and (7) inverts at an interior point. The image is proper open, not a proper map into Minkowski space.
- At fixed offsets $v=0,\xi<\log2,y$ the whole line lies inside. Strict increase of $v$ forbids a shortcut even on the full conformal domain. $k=U^2\partial_s$ gives $2UU_{ss}\,ds$, compactly supported, and (9) is strict even when $\sinh\chi$ vanishes at isolated interior values. The full domains have the same argument at every finite offset. Other null rays hit the caps at finite cost. For (10), both diamond legs have squared separation $\xi_j^2-1<0$, and the limit is excluded in the enlarged NEC region. At $s=0$ and **every** $\xi>\log2$, $h''=-2/e$ multiplies a strictly positive bracket, even past the step. This is not an obstruction to every enlargement or every corner WEC model.
- On the full AdS-profile domain the escaping past ray has $t=s,z=0$, $Y_0=C-s$ for a constant $C$, $W'\to2C$, $Z^0\to-L$. A small positive-$W$ neighborhood is exactly AdS; local extension is possible. Achronality after further gluing, a maximal completion and its global signs are not established. The full shifted domain is globally hyperbolic but null incomplete: complete straight null images with fixed $\xi$ cost infinite affine length, all other images escape at finite physical length with divergent scalar curvature. In a connected equal-dimensional $C^2$ extension, the $C^1$ geodesic flow and a basis of four null directions give open broken-null reachability classes by signed steps. Reversal gives symmetry. The first exit in a finite chain supplies a finite-affine null segment from inside, impossible by completeness for the full throat or scalar blowup for the full shifted domain. No lower-regularity result follows. **All three original charts extend.**

## 3. Energy, scales and the new average

The order below is NEC/WEC/DEC/SEC. A “no” is global failure by some point and direction. For each chart, $Q(k,k)\le G(k,k)<0$ somewhere, and a null limit also excludes SEC. These failures persist in enlargements.

| Domain | $G$ | $Q$ | $D$ |
|---|---|---|---|
| Planar and full throat | no/no/no/no | no/no/no/no | yes/yes/iff $r\ge r_*$ /no |
| Corner lens and larger NEC domain | no/no/no/no | no/no/no/no | yes/no/no/no |
| Corner full conformal domain | no/no/no/no | no/no/no/no | no/no/no/no |
| Shifted lens and full domain | no/no/no/no | no/no/no/no | yes/yes/no/no |

For the principal pattern $(p_\perp,-\rho,-\rho)$ under WEC, DEC requires $p_\perp\le\rho$, SEC the reverse. The throat density dominates the pressure in the tail. For (10) the negative density excludes WEC and DEC, and $B_0''/B_0'^2\to\infty$ forces $N_\xi>2p_\xi$ near the static join, excluding SEC. For (14), $Z_DN_D-2\rho_D$ is $-(4\beta+6\alpha)B^2$ at zero shift argument and grows as $2\delta Z_D^2$ at the negative end. All directions used occur inside the relevant lenses.

The canonical reconstructions have nonzero spacelike gradient with squared norm $E+p$ or $Z_D N_D$; conservation implies the scalar equation. The throat potential is smooth on the attained open interval only as far as proved. In the shifted case $\psi\sim2\sqrt\delta\,\operatorname{sgn}(\chi)\sqrt{Z_D}$ gives $\mathcal V\sim-\psi^4/(16\delta)$ on the whole real field range. At the corner the tangent null vectors span the constant-$\xi$ three-plane, forcing a putative canonical field to depend only on $\xi$ near the flat join. Constant critical data and regular ODE uniqueness then contradict $N_\xi>0$ just to the left. These checks concern **one** smooth minimally coupled canonical scalar on shell. Otherwise $D$ is a residual, not an inferred material source. Separate state stresses for (2) and (10) and their energy conditions remain unknown here.

**Factors and simultaneous control.** In (2), differentiating $(Z-1+u)e^{-2w}/Z^2$ for $u=0,r$ confirms minima $-23/9$ and $1-64(r+1/2)/9$ for $f,F$. Both change sign. The proper scale is $\sqrt{A/8}$, $A|R|=A|R''/R|=32/3$ and $|\beta R^x{}_x|=16r$ centrally. In (10), $f=1$, $\min F=0$; the $3/2$ spectral amplitude misses $2Uh''$, unbounded toward negative $\xi$. The fourth-to-second pulse derivative ratio at zero is 6, giving the quoted $6U^2-2U/e$ **frame** rate, not a scalar Hessian. For (12), $\min f=\min F_\ell=1-2\alpha B$, $\min F_s=2\alpha B$ and the simple spectral amplitude $3\beta B>9/11$ since $5\beta>12\alpha$. The unit transverse Hessian is $Z_D(24B-36Z_D)$, giving $2\beta B$ in the relative test at $\chi=0$ and a nonzero value even at $R=0$. The logarithmic gradient rate diverges as $2\sqrt{Z_D}$. All three fail the proposed simultaneous $9/11$ and $10^{-2}$ test already by amplitude. Neither spectral smallness nor positive algebraic factors alone imply a controlled theory.

**Extra check on (10), M3.** Fix $s>3/2$ and $y$. Choose a smooth interior $v(\xi)$ in the lens, for instance the cap midpoint. All static quantities are independent of $v$. In the static profile the unit vector $U\partial_\xi$ has zero covariant acceleration at fixed $s,v,y$; thus the indicated Hessian component is $d^2R/dq^2$ in proper transverse distance $dq=d\xi/B_0$. A uniform bound $|R_{qq}|\le C_1|R|$ for any finite $C_1$ would propagate $R=R_q=0$ from $\xi_*$ back to $\log2$ by the integral inequality for $|R|+|R_q|$ on a finite interval. But $R=-12/L^2$ there. This derivative failure is specific to the smooth flat join, not to the constant-curvature pulse or to every possible chart.

**Independent split calculation.** For $\alpha=0$, $2\beta B=1$, let $\mathcal M=G-Q_{\rm grav}$, $Q_{\rm grav}=\beta H^{(1)}/6$. Directly at an arbitrary null vector, (13) gives

$$
H^{(1)}(n,n)=(24B-72Z_D)\ell(n)^2-48B t_D h''(n^s)^2,\qquad
\mathcal M(n,n)=12\beta Z_D\ell(n)^2+6t_D h''(n^s)^2.
$$

This checks the sign independently of the draft's integration of $R G(k,k)$. On the sheet, multiply the $ss$ component by $Z_D$ and integrate in $s$. Since $(Z_Dt_D)_s=(2Z_D-B)h'$ and $h'$ has compact support,

$$
\int\mathcal M(k,k)\,d\lambda
=\int(12\beta Z_D^2-12Z_D+6B)h'^2\,ds
=12\beta\int(Z_D-B)U_s^2\,ds>0 .
$$

Here $U_s^2=(Z_D-B)h'^2$; equality cannot persist through a varying pulse. This is **opposite** to the effective total average. $Q_{\rm grav}$ has negative integral by subtraction. At $s=\xi=0$, $D_{ss}=0$ and $\mathcal M_{ss}=(Q_{\rm vac})_{ss}=6t_Dh''<0$. Each of $\mathcal M,Q_{\rm grav},Q_{\rm vac}$ therefore fails **all four** pointwise conditions. No such global test is inferred just from a positive average.

**Extra check on (12), M3.** Subtract $D_{ss}=4\beta Z_D h'^2$ before integration. Writing $y_*=Z_D/B$, the vacuum-only integral is $B\int(4y_*^2-12y_*+6)h'^2 ds$. It is negative at $\xi=0$ since $1\le y_*\le\cosh^2(1/e)<3/2$ (use $\cosh^2(1/2)=(1+\cosh 1)/2$). It is positive at $\xi=-2$ since $|\chi|>3/2$ gives $y_*>(1+9/8)^2>3$. Both offsets are inside the lens. This does **not** change the matter-sum conclusion or turn it into a general ANEC theorem.

## 4. Primary-text and companion comparisons

I opened the primary texts at the following locations, not just their abstracts. The comparisons do not establish priority or independently derive the renormalization prescription.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=5), pp. 5, 7–11, (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): same de Sitter slicing, transverse pressure equation and quadratic term. Horizon regularity removes a traceless integration term proportional to $b^{-4}$; the positive floor here does not. The p. 10 cutoff warning is for negative state constant, neglecting anomaly. With two Majoranas per Dirac, (3.6) and (3.8) give the Euler and box weights; (3.9) vanishes in the box sector for the supersymmetric choice before a finite shift.
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4 (5): static spherical areal-radius shape function, not the radius of Lorentzian homogeneous slices.
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16)–(20): the shift in §5 cancels the cross term and squared first derivative; their profile is $-2C_0''Y_0$ because it enters with a minus sign. Their nonminimal scalar equation is not (11). The inverse translated-coordinate component is $-2C_0''Y_0^3/L^2$.
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 7–8 (28)–(35), (37)–(38), p. 10 §V; [rendered signs](https://ar5iv.labs.arxiv.org/html/0910.5925#S3.E28). Their mixed transformation has $-2\beta_{\rm UO}\bar H-\gamma_{\rm UO}\bar I/6$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$, $\bar H=-H^{(3)},\bar I=H^{(1)}$. Equations (34)–(35) agree with (8) for $\omega=-\log U$. Use (28), not the projected (33) or localized small-deformation truncation (38). Their background is prescribed, without our residual condition.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5a–c), (2.7)–(2.15): flat RW conformal vacuum, $3H^4=-H^{(3)}_{tt}$ in draft signs. Action $\alpha_0R^2/2$ yields stress-side $+\alpha_0H^{(1)}$ inside $8\pi G_{\rm N}$, not part of the state. Their (2.15) names different effective parameters. They do not derive stress on (12).
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 Condition 1 and discussion: complete achronal geodesic, ordinary plus induced stress and semiclassical applicability well below Planck curvature. Not settled by a sign for $G$ in a chosen local law.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), §2 pp. 9–11 following (2.9), (2.10)–(2.13): iterative reduction with perturbatively expandable branch selection even after reduction. Here the characteristic curvature diverges in a fixed-ratio zero-coefficient limit. No use of the disputed later radiation expansion.
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), §VII pp. 29–31 (VII.2)–(VII.7): reverse the line element's sign; his tensor is $\bar R\bar g/2-\overline{\mathrm{Ric}}$. In draft conventions $b_H^2=x^2+a_H^2$ gives $Y=-2X=2a_H^2/b_H^4$, $R=0$, $G_{kk}=-4a_H^2/b_H^6$. Thus $(1+2\beta X)G_{kk}<0$ in both far tails for fixed coefficients despite similar full-slice geometry and complete crossing.
9. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=3), pp. 3–4 Definitions 1.1–1.2, pp. 6–9 (1)–(3), Lemmas 2.1–2.4: four-dimensional massless conformally coupled scalar, $-\Box+R/6$, field weight one, test weight three. Here the identity is onto, orientation and time orientation preserving, with positive smooth multiplier $1/U$ on a globally hyperbolic domain. The volume factor $U^{-4}$ per argument leaves $U^{-3}$ on tests. The intertwiner, causal propagator and microlocal statements justify transport, positivity following from the flat state. Not a stress or stability theorem.
10. [Chamblin–Gibbons v3](https://arxiv.org/pdf/hep-th/9909130v3#page=1), pp. 1–2 (2.1)–(2.4), (3.1)–(3.2): with their longitudinal coordinate $2V_w$, $\partial_{r_w}=U\partial_\chi$, $\partial_{r_w}A_w=-Ut_D$, the homogeneous operator on $2\chi h''$ gives $-4Z_D t_D h''$ in four dimensions. Same coordinate form, not the same Einstein–scalar solution.

**Units and counts.** In conformal flatness tracing (1) gives $\alpha\Box R-\beta E_4/2$. Divide curvature-normalized tensors by $8\pi G_{\rm N}$ for physical stress. With light speed and $\hbar$ one, $\ell_P^2=G_{\rm N}$. For real conformal scalar, Dirac and vector counts, [5] gives weights $(1,6,12)$ and $(1,11,62)$ divided by $360\pi$ in Planck units, and $-48\pi\alpha_0$ in the first coefficient only. The [1] change to $-18$ is emulated by increasing $\alpha_0$ by $n_1/(576\pi^2)$; compensating that change instead requires decreasing it. For scalars the throat choice $n_0(1+1/r)/(17280\pi^2)$ gives $b(0)^2/\ell_P^2=n_0/(1280\pi r)$ and $\mu^{-2}/\ell_P^2=n_0/(2880\pi r)$. The two central curvatures in Planck units are $3840\pi r/n_0$ and $5760\pi r/n_0$ in magnitude, so the stronger local threshold is strict $n_0>5760\pi r$, not uniform semiclassical control. The corner needs unavailable negative $\beta$, $L^2=2|\beta|$, $|R|\ell_P^2=6\ell_P^2/|\beta|$. In (12), [4] and [5] give the split only after tuning $\alpha_0=n_0/(17280\pi^2)$; then $\kappa^{-2}/\ell_P^2=n_0/(180\pi)$ and central $R\ell_P^2=1080\pi/n_0$, without uniform control at either end.

**Scope map.** [A01](anomaly-classification.md) `fd5c12dc243b` §1.1 (2)–(3) has no Cauchy requirement. [A02](small-curvature.md) `26d03a1e43ed` lines 81–98, 222–240 covers the entire wedge for NEC at arbitrary positive tolerance, with the same caps but another profile. [A03](positive-coupling.md) `1a361122c5e2` (2), Theorem 1 has both factors positive for ratios 10–28 and negative $\alpha$. [A04](open-vacuum-bounce.md) `2961811dc472` Theorem 1 (2)–(4) chooses $\Lambda=-3\beta/\alpha^2$. [A07d](closed-frw-rigidity.md) `410906ff8252` lines 7–43 uses the calibrated strip and both endpoint limits. [A09b](frw-classification.md) `6e2bf00142ab` lines 59–73, 114–133 separates signs where $Y_F>0$ in I from global NEC and $\beta+9\alpha\le0$ in II; constancy, not monotonicity alone, forces vanishing expansion. [R22](null-complete-bag.md) `726fe599f13f` §§1–5 fills a cap with a different profile and all-data null completeness. Its $8(803/600)=803/75$ neck diagnostic differs from $32/3$; **not an extension proof**. Later flat amplitude analyses in the register (including the reported $144/73$ and the limitation of one multiplier) are not used here; $9/11$ is a sufficient comparison, not asserted sharp.

## 5. Formal and public evidence

I matched all four exported Challenge/Main SHA-256 pairs to the full values in §6, the seven input hashes to both `SHA256SUMS` and `receipts.json`, and the eight accepted entries to read-only status (locks intact, exit 0). Each row gives project, statement/proof root line, hash prefixes, and recorded order on 2026-12-12 UTC, dropping fractional seconds; the times are not an authenticated discussion history.

| Project and root lines | Challenge / Main | Created → proved submission → plain / paranoid finishes |
|---|---|---|
| [anec-m2gh-wedge](../proofs/anec-m2gh-wedge/receipts.json) 270/2451 | `2387a736db02` / `4e6f1ddd360e` | 07:35:28 → 198 07:36:07 → 164 07:37:48 / 184 09:33:59 |
| [anec-corner-nec-gh](../proofs/anec-corner-nec-gh/receipts.json) 269/3918 | `14219635c5a5` / `9a5b4b525536` | 07:44:59 → 200 07:46:00 → 166 07:48:20 / 185 09:38:15 |
| [anec-m2gh-wec-gap](../proofs/anec-m2gh-wec-gap/receipts.json) 272/2078 | `ce41afa25f19` / `ca9d8488a2b1` | 08:19:15 → 201 08:19:46 → 170 08:21:20 / 171 08:27:17 |
| [anec-m2gh-dswave](../proofs/anec-m2gh-dswave/receipts.json) 273/4446 | `085230d891ef` / `cf13a5464fc9` | 08:36:30 → 207 08:37:44 → 176 08:39:33 / 186 09:43:14 |

**Definitions.** Common Challenge lines 1–221 identical. Lines 19–64 fix curvature contractions, derivative signs and (1); 103–134 require coordinate differentiability and affine acceleration for every real parameter, nonzero null velocity, exclusion by AC future timelike curves on nondegenerate intervals and the whole-line integral. Lines 158–191 impose smooth Lorentz congruence, timelike coordinate differential, smooth symmetric conserved stress, componentwise equality, and **integrability of the total** before nonnegativity. Lines 199–221 require all-direction residual NEC and one smooth positive conformal pullback, not surjectivity. WEC files 225–237 include all causal vectors, 247–265 (corner 242–260) require both endpoint implications for locally AC curves with positive coordinate speed a.e. The corner defines but does not impose `A_small`. The earlier radiation/FRW definitions are not premises of these roots. Nothing in the negated implications requires a physical state, DEC, SEC, smallness, inextendibility or completeness of all rays.

- Wedge `Main` 1149, 1387, 1724, 1828, 2050, 2265, 2352–2459: `aU`, `mir`, `SclM_eq`, `ein_mir_mem_anomW` exchange normal and slice roles: $E$ is `pO` with both input signs reversed. The WEC negation includes equality $r=1$; NEC follows by inclusion.
- Corner/shifted `Main` 1592/1615, 1740/1790, 2076/2126, 2351–57/2401–07, 2848/2898, 3221/3271, 3352/3402 encode the pulse, cap, pulled chart, Cauchy property and **axis**, not the larger sheet. Corner 3511, 3536, 3714, 3771, 3833, 3879, 3918: `Pw` differentiates to step minus one, `Bw` matches (10), `scl_null` includes the overlap term and `nec_C` applies after pullback. NEC negation only.
- G3 `Main` 1878, 2049–63, 2078–2112: open horospheric family with $\omega_0^2=1/(\beta-\alpha)$, $a_0^{-2}=5/[2(-\alpha-\beta)]$. `N0` has numerator $4\beta(-7\alpha+3\beta)$, vanishing at zero, not a strict inequality; $\beta=-\alpha$ is excluded. WEC negation only; a Friedmann comparison.
- Shifted `Main` 3576, 3615–18, 3852–61, 4249, 4285, 4317, 4404, 4446–88: `wD` is $-\log U$, `LD` multiplies **Minkowski** metric and equals $-\rho_D/Z_D$ using the tuning. `wec_D` is pre-pullback; both root negations use the same pulled metric, stress and line. Full-domain global arguments are analytical.

**Publication and pins.** [Earlier research listing](https://github.com/benbromhead/alcubierre_metric/tree/899f25485cbeac8072c2596927489be03e62fe7b/research) lacked proofs. I checked all four public directory histories through 7e939fc and compared immutable raw files by hashing the served bytes. At [8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) all four pairs were together; only the three non-G3 receipts differ from the local 36-file set. They then contained only 164, 166, 176 respectively. Their [7fb3248](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs) updates match. All 36 files match at **both** [2241023](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs) and [7e939fc](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs), including complete paginated proof texts, comparator, checksums, receipts and build inputs. This is direct file comparison, not an independent whole-tree audit: recursive API pagination hit HTTP 403. The register's proposal, handoff and attribution sequence is reported only; the public backfill does not reconstruct private drafts or establish a public statement-before-proof history.

[Archive](../proofs/README.md) `c67d6c56de3d` and [limitations](../proofs.md) `8b8e85ae4a1e`: same Lean `v4.35.0`, Mathlib `inputRev` `v4.35.0`, resolved `56a005855ea17e0b0958f73ec801ae140b0a1679` matching Lake and reported export HEAD. All nine manifest package entries agree, including eight transitive revisions. Comparator `Challenge` vs `Main`, one corresponding `MasterConjecture` root, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext`. Plain records list `nanoda`, `lean-default`; paranoid adds `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. Reported sidecar matches are not historical binary/cache authentication. No comparator executed here.

**Later internal-only records.** Read-only status and rehashed Challenge text: `anec-corner-plane` lines 22–37 `c717e3d1bd9f` → `de462ccf8081` (269 → 234/248), `anec-corner-sym` 17–32 `8494967d9f35` → `b54369e34292` (287 → 250/257), `anec-corner-interface` 58–73 `1e60b94cd01c` → `c19098185750` (296 → 266/267). Intact, accepted plain/paranoid pairs, exit zero; solution prefixes here are **receipt** values. Only the NEC chart project among these corner names appears in the checked 7e939fc directory listing. The additional records establish conditional pointwise inequalities and endpoint or trapping lemmas, or algebra with a bounded-remainder two-sided cubic test and conditional umbilicity, not general spacetime reductions. Smooth flat joins need not have a first nonzero finite jet. No public replayable inputs established for these three at that revision, no independent validation of their geometric bridges and no general WEC no-go.

**Register disposition limited to R20.** R1 partial/R8 open (M2); R2 quantitative checks pass; R3 joint exclusion only; R4 cuts and two $C^2$ tests pass but not for A02's own profile; R5 signs and unknowns separated; R6 full de Sitter analogue, not a round spatial hemisphere. R7/S10a: retain the distinct non-Friedmann reductions in the common non-FRW track, alongside A02/R22, with G3 only a comparison. S10b–d/R9: local-law theorem, not a pipeline, warp or propulsion inference; physical dictionary, limits and open corner clear. S10e: local key and numbered references work, M1 above; abstract styles still differ across companions. S01–05 and S08 are sibling requests; no transfer. S11a original historical cosmology texts, S11b standalone Simon, Jordan-frame and closed-slice papers and S11b.1 journal sign issue are not relied on and remain unchecked here; [7] checked at the cited passage only. S12a this role only; S12b runnable reductions below and recoverable chronology above; S12c retain M1–2 and the human gate. No earlier adverse verdict is erased.

## 6. Independent runnable calculation

Run `python3 -` with the following block on stdin, standard library, assertions enabled. I executed this independent calculation in isolated Python. No proof code or prior report calculation was executed. `Jet` represents a bivariate fourth-order Taylor polynomial. The input is a **metric**, not a Ricci or Hessian table. Components use coordinates $(\tau,y_P,x,z_P)$ or $(s,v,\xi,y)$; `Z` in the routine is the supplied squared radius or squared inverse conformal factor. It differentiates to the connection, Ricci, scalar Hessian and mixed (1); `matter` is used only at the specified zero-$\alpha$ tuning. Throat $\mu=1$, $A=8$; only the neck is an actual profile point, the second jet varies $w$ and the local hyperbolic tangent independently. Corner $L=1,U(0)=2,h''=-2$ tests cancellation and overlap. Shifted jets use $h'=2/3,h''=-3$, normalized cosh derivatives and $Z_D=B/(1-t_D^2)$. These formal jets stress mixed terms, not sampled solutions or extrema. Output fields: throat scalar and normalized density minus pressure; corner scalar, $D_{ss}$, transverse mixed difference; shifted coefficients, normalized density, $D_{ss}$, matter $ss$ when applicable. The last part uses rational interval arithmetic and polynomial coefficients, with the global argument in §2. No finite jet test, symbolic reduction or enclosure substitutes for kernel verification.

```python
from fractions import Fraction as F
from math import factorial as fac
from functools import lru_cache
I=range(4)
class Jet(dict):
    def __add__(u,v):
        if not isinstance(v,Jet): v=C(v)
        r=Jet(u)
        for k,t in v.items(): r[k]=r.get(k,0)+t
        return r
    __radd__=__add__
    def __mul__(u,v):
        if not isinstance(v,Jet): v=C(v)
        r=Jet()
        for (a,b),t in u.items():
            for (c,d),q in v.items():
                if a+b+c+d<=4 and t*q:
                    k=a+c,b+d; r[k]=r.get(k,0)+t*q
        return r
    __rmul__=__mul__
    def d(u,i):
        if i not in (0,2): return Jet()
        return Jet({(a-(i==0),b-(i==2)):t*(a if i==0 else b)
                    for (a,b),t in u.items() if (a if i==0 else b)})
    def val(u): return u.get((0,0),F(0))
def C(v): return Jet({(0,0):F(v)})
s=Jet({(1,0):F(1)}); x=Jet({(0,1):F(1)})
def inv(u):
    c=1/u.val(); y=1+(-c)*u; r=C(1)
    for _ in I: r=1+y*r
    return c*r

def check(wave,Z,a,b):
    if wave:
        q=inv(Z); g=[-1*q,-1*q,q,q]; p=[1,0,2,3]
    else:
        et=1+2*s+2*s*s+F(4,3)*s*s*s+F(2,3)*s*s*s*s
        g=[-1*Z,Z*et,C(1),Z*et]; p=list(I)
    # Only g[i,p[i]] is nonzero. Indices 0,2 are the active coordinates.
    gi=list(map(inv,g))
    def dg(i,j,k): return g[i].d(k) if p[i]==j else Jet()
    @lru_cache(None)
    def A(i,j,k):
        l=p[i]
        return F(1,2)*gi[i]*(dg(l,k,j)+dg(l,j,k)+(-1)*dg(j,k,l))
    @lru_cache(None)
    def Ric(i,j):
        return sum(A(k,i,j).d(k)+(-1)*A(k,i,k).d(j)+sum(
          A(k,k,l)*A(l,i,j)+(-1)*A(k,j,l)*A(l,i,k) for l in I) for k in I)
    R=sum(gi[i]*Ric(i,p[i]) for i in I)
    def mat(f): return [[f(i,j) for j in I] for i in I]
    M=mat(lambda i,j:(gi[i]*Ric(p[i],j)).val()); r=R.val()
    J=mat(lambda i,j:gi[i].val()*(R.d(p[i]).d(j).val()-sum(
          A(k,p[i],j).val()*R.d(k).val() for k in I)))
    tr=lambda B:sum(B[i][i] for i in I)
    M2=mat(lambda i,j:sum(M[i][k]*M[k][j] for k in I))
    def entry(i,j):
        h=2*J[i][j]-2*r*M[i][j]+(i==j)*(r*r/2-2*tr(J))
        z=M2[i][j]-2*r*M[i][j]/3+(i==j)*(r*r/4-tr(M2)/2)
        return M[i][j]-(i==j)*r/2+a*h/6+b*z
    D=mat(entry)
    def low(i,j):return g[i].val()*D[p[i]][j]
    return r,D,low,g[0].val()*(M[p[0]][0]-b*(J[p[0]][0]-r*M[p[0]][0])/3)
for w,t,r in [(F(0),F(0),1),(F(1,2),F(3,5),8)]:
    z=w+F(3,2); S=1-t*t
    u=z+t*x+S*x*x*F(1,2)
    u=u+(-t*S/3)*x*x*x+S*(3*t*t-1)/12*x*x*x*x
    R,D,_,_=check(False,u*u,-8,8*r)
    delta=-(D[0][0]+D[2][2])*z**4/(8*S)
    print('throat',R,delta)
    assert delta==(-F(39,32) if not w else -12+(6*r-10)*S)
for m,d in [(F(-1),0),(F(-1,2),1)]:
    U=2+m*x+F(d,2)*x*x+(-1)*s*s
    R,D,L,_=check(True,U*U,0,F(-1,2))
    print('corner',R,L(0,0),D[2][2]-D[3][3])
    assert L(0,0)==-4*d-2*(1-m*m)
for a,b,t in [(0,F(1,2),F(3,5)),(1,F(7,2),F(-4,5)),(1,F(10,3),F(12,13))]:
    B=1/(4*a+2*b);z=B/(1-t*t);h=F(2,3);j=-3;y=x+h*s+F(j,2)*s*s
    V=1+t*y+F(1,2)*y*y+(t/6)*y*y*y+F(1,24)*y*y*y*y
    R,D,L,matter=check(True,z*V*V,a,b)
    N=4*(b-3*a)*z+12*a*B;rho=(b-3*a)*z*z-6*a*B*z+3*(4*a+b)*B*B
    assert R==12*B-6*z and z*L(0,1)==rho and L(0,0)==N*h*h and L(0,2)==N*h
    if a==0: assert matter==12*b*z*h*h+6*t*j
    print('shift',a,b,rho/B**2,L(0,0),matter if a==0 else '-')
# Derive the two polynomials directly from the pressure at r=1 via conservation.
# p_hat=p0+S*p1; coefficient arrays in ascending w order.
p0=[F(3)*(F(31,32)+F(3,4)),F(3)*(F(21,8)+7),F(3)*F(31,8)]
p1=[F(3,4),F(-21),F(-9)]
def diffcoef(p,e):
    a,b,c=p
    return [32*v/3 for v in ((1+3*e)*a-F(3,2)*b,
            (2+2*e)*a+3*e*b-3*c,(2+2*e)*b+(3*e-1)*c,(2+2*e)*c)]
P=diffcoef(p0,0);Q=diffcoef(p1,1)
def showcoef(p):return [str(v) for v in p]
print('polynomials',showcoef(P),showcoef(Q))
def poly(p,w):return sum(c*w**k for k,c in enumerate(p))
def deriv(p,w):return sum(i*p[i]*w**(i-1) for i in range(1,len(p)))
def expbounds(w):
    z=2*w; t=sum(z**i/fac(i) for i in range(21))
    return t,t+z**21/fac(21)/(1-z/22)
def out(l,u):return l*10**12//1,-((-u)*10**12//1)
l=F('0.7294867957');u=F('0.7294867958')
for w in (l,u):
    def A(e):
        return (1+w)*(e*(deriv(P,w)+2*poly(P,w))+deriv(Q,w))-e*poly(P,w)-poly(Q,w)
    print('stationary x 1e12',out(*map(A,expbounds(w))))
lo=1-(expbounds(l)[0]*poly(P,u)+poly(Q,l))/(128*(1+u))
hi=1-(expbounds(u)[1]*poly(P,l)+poly(Q,u))/(128*(1+l))
print('DEC x 1e12',out(lo,hi))
from math import comb
p=[-121,331,432,124]
b=[196,-512,-688,-192]
a=F(27,100)
u=F(6,25)
assert poly(b,a)>0>poly(b,F(7,25))
D=(-573+3*688*u*u)**2-4*964*(75-2*688*u**3)
q=[4,8,8,4,1]
g=[sum(q[i]*p[j] for i in range(5) for j in range(4) if i+j==k)
   +(4*b[k] if k<4 else 0) for k in range(8)]
h=[sum(g[j]*comb(j,i)*a**(j-i) for j in range(i,8)) for i in range(8)]
print('WEC',D/256,[v>0 for v in h])
```

Observed output:

```text
throat -4/3 -39/32
throat -24/25 308/25
corner -12 0 0
corner 9 -11/2 3
shift 0 1/2 1393/512 25/18 -199/30
shift 1 7/2 785/81 632/891 -
shift 1 10/3 -6239/1875 197/225 -
polynomials ['-407', '-262', '492', '248'] ['368', '-352', '-1088', '-384']
stationary x 1e12 (-83600, -83599)
stationary x 1e12 (2609251, 2609252)
DEC x 1e12 (8450481829344, 8450481833516)
WEC -3762767559/100000000 [True, True, True, True, True, True, True, True]
```
