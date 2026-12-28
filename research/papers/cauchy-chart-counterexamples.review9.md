# R20 · Independent correctness review, cycle 5

<!-- review: correctness 1593bded85dfae38154cf9ed55372237f258020cb141b57c61a96b68eed631b5 -->

## Abstract and decision

**Agent verdict: mathematical pass on [v5](cauchy-chart-counterexamples.md); hold submission.** Computed SHA-256 `1593bded85dfae38154cf9ed55372237f258020cb141b57c61a96b68eed631b5`. I found no false chart claim. For the prescribed local law the throat ($\alpha<0$, $r=\beta/|\alpha|\ge1$) gives residual WEC and analytically DEC iff $r\ge r_*$, $8.450481829<r_*<8.450481834$. The restricted AdS wave gives NEC but not WEC for $\alpha=0,\beta<0$, and the restricted shifted wave gives WEC at $\alpha\ge0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$ for the shifted one. The negative averages are of **$G$** on complete achronal lines, not an assertion of geodesic completeness. All three fail the $9/11$ amplitude and $10^{-2}$ relative Hessian tests separately. The disputed linear coefficients are **1586 and −1824**. The positive subtracted throat crossing, vacuum-only offset change at $\alpha=0$ and subtracted-wave offset change at $\beta=4\alpha$ survive. No controlled semiclassical violation follows.

This is an independent agent check, not peer review. I used the earlier 5/6 then 7/8 reports as objections, not as proofs, and did not consult a concurrent review. Remaining gates: a separate physical-relevance calculation and reconciliation on **these bytes**, independent clean pinned replay, historical evidence limits in §6 below and an independent **human specialist in quantum field theory on curved spacetime before submission**. No comparator or evidence code was run. §7 tests two separate research leads, **not claims of v5**.

## 1. Notation and evidence versions

Equation numbers (1)–(19) and references [1]–[10] refer to v5. I use its signature and curvature sign. The comparison paper's local symbols are not additional definitions of the same letters here.

| Symbol | Meaning in this review |
|---|---|
| $G,Q,D$ | Einstein tensor, prescribed term, residual $G-Q$ |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | specified scalar vacuum, finite gravitational term on the right, $G-Q_{\rm grav}$ |
| $k,n,\mathcal I$ | affine line tangent, null test vector, integral in physical affine parameter |
| $M,J_R$ | raised Ricci and raised Hessian of scalar curvature $R$ |
| $A,r,\mu$ | $-\alpha,\beta/A,\sqrt{8/A}$ on the throat |
| $w,Z,S,b,E,p$ | throat log-cosh, $3/2+w,e^{-2w}$, radius, density, normal pressure |
| $N_G,N_{\rm th}$ | mixed normal-minus-slice differences of $G,G-AH^{(1)}/6$ in units $AS/b^4$ |
| $s,v,\xi,y,U,h$ | two wave null coordinates, two transverse coordinates, inverse conformal multiplier, pulse |
| $L,B_0,\xi_*$ | AdS radius, static profile, flat join |
| $\chi,\ell,Z_D,b_D,t_D,\delta$ | shifted argument, $d\chi,U^2,\kappa^2,\tanh\chi,\beta-3\alpha$ |
| $f,F,B_*$ | $1-\alpha R/3$, restricted Schouten factor, $\max(\lvert\alpha\rvert,\lvert\beta\rvert)$ |
| $\psi,\mathcal V$ | inverse canonical scalar and potential |
| $\Omega_{\rm fl},H,\tau_F$ | A09b's `Om`, Friedmann expansion rate and proper time |
| $u_T,K_T,L_T,g_1$ | scaled throat coordinate, $\partial_{u_T}\log b,\partial_{u_T}\log g_1,\sqrt{E+p}$ in §7 |
| $\vartheta,\vartheta_c,m_2,m_4$ | shifted tuning ratio and critical value, two weighted pulse moments in §7 |

**Provenance.** Short digests are SHA-256 prefixes. I hashed the original v4, earlier reports, and public v2–v4 bytes, and recovered v1 from v2 using only the text differences in [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L96-L118) `ce2380317a57`. Recovery is not a contemporary public lock.

| Draft | SHA-256 | Prior correctness / physics report hashes |
|---|---|---|
| v1 recovered | `becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4` | [81fc5bf7e923](cauchy-chart-counterexamples.review.md) / [072ca015155a](cauchy-chart-counterexamples.review2.md) |
| [v2](https://github.com/benbromhead/alcubierre_metric/blob/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers/cauchy-chart-counterexamples.md) | `8d43cbdf2bfc5751709e1381e56886f1652d6246d5a47fcd6ecadf8af666dea0` | [aa04dc490927](cauchy-chart-counterexamples.review3.md) / [e8750fcd35f5](cauchy-chart-counterexamples.review4.md) |
| [v3](https://github.com/benbromhead/alcubierre_metric/blob/a1d557c745da75adde325e13337354989fd598c7/research/papers/cauchy-chart-counterexamples.md) | `31ceb7f625509d19ea33c53f8e61342cf1b472acf48f8a4b0ec0d433d3cc34a4` | [b8c73adef09d](cauchy-chart-counterexamples.review5.md) / [5af7e2dc8f4b](cauchy-chart-counterexamples.review6.md) |
| [v4](https://github.com/benbromhead/alcubierre_metric/blob/c1b15f5dd0b1aaac657c7525dc271480b9021e8b/research/papers/cauchy-chart-counterexamples.md) | `94d748ebf8d8bbc941fe668a43d652d08b6409822d2f6b6fe1fccf61414adbd7` | [e1f7b3bd59b4](cauchy-chart-counterexamples.review7.md) / [f3619a045167](cauchy-chart-counterexamples.review8.md) |

Request evidence: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [029](../../logs/029-draft-and-request-reconciliation.md) `a9dff10fb9e9`, [044](../../logs/044-review-cauchy-chart-counterexamples.md) `47d9cbbe0add`, [08:00 throat/cap and comparison notes](../../logs/20261228T080002Z.md#throat-and-cap) `5aabd6f3c3e7`, [09:00](../../logs/20261228T090002Z.md#L98) `0dd45012865c` and [10:00](../../logs/20261228T100002Z.md#L79) `ec90707e95cd`. The historical INCLUDE labels and supersessions in 003 are not approvals of the current companions.

## 2. Itemized disposition on this digest

“Resolved” here means the local objection survives a recheck **as corrected**, not a release decision.

| Objection | Disposition and location in v5 |
|---|---|
| R20M1 / P1 | Resolved, §5. Both older flat witnesses still disprove the $f$-only shortcut, not the actual two tests. See §5 below. |
| R20M2 / P4 | Resolved locally, §§1,5,6: coefficient ceiling, factors, key, table delimiters, non-Friedmann test, named statements, provenance limits. Series formatting remains separate. |
| R20M3 / P3 | Resolved, abstract and §§4.2–3: slice radius, not area radius; frame rates versus amplitudes; species, units, tunings. |
| R20M4 / P5 | Resolved, §§2–3: two-sided line, sheet, cap versus transverse cut, noncompact diamond and qualified continuation. |
| R20P2 | Resolved, §§4–5: finite-width comparison, state freedom, cutoff scope, coupling versus stability, no order reduction or semiclassical inference. |
| R20E1 / v2M1 / v2P1 | Resolved, §4.3: [1] (3.8), not (3.9); two Majoranas per Dirac; compensation opposite to emulation. |
| R20v2M2 / v2P2 / v4P1 | Resolved against **current** A02, §5: common lens, analytical DEC implies WEC there, certified NEC; distinct certified spacelike-normal WEC here. $c$, translated parameter and reported order explicit. |
| R20v2P2.1 | Resolved, §4.1: excludes one smooth canonical on-shell scalar on the corner lens, not general matter. |
| R20v3M1 | Resolved, abstract and §4.2: shifted amplitude dimensionless, specified derivative threshold and zero rule. |
| R20v3M2 / v3P3 | Resolved locally, §§1,5: $z_P$ versus $z$, $t$ versus $\tau_F$, $V$ versus $\tilde v,V_w$, translated generator versus level covector; conditional versus global Friedmann signs. |
| R20v3M3 | Resolved analytically, §4.1: exact unique DEC threshold including equality, not a sampled maximum. |
| R20v3P1 / v3P2 | Resolved within stated scope, §§4.1,4.4,5: state, gravity and control separate; negative quartic tail; [10] coordinates not its homogeneous equation. |
| R20v4M1 / R19a, a.1, b | Resolved for the §5 comparison: named `Om`, not `Qf`, and independent two-ended direct flat argument. No imported weighted completeness. |
| R20v4M3, M3a | Resolved, §4.2: static proper Hessian obstruction, independent of the amplitude failure. |
| R20v4M3b | Resolved for (17), §4.4: vacuum only at $0,-2$; not the subtracted sum. |
| R20v4P2, P2a | Resolved, §§4.3–4.4: fixed $\beta=4\alpha>0$ gives opposite **subtracted** signs at $0,-1$. |
| R20v4P2b | Arithmetic and conditional construction pass this role, §4.4. Report 8's linear terms are wrong. Require independent physics reconciliation; this is not unconditional state or validity approval. |
| R20v4P3, P3a, P3b | Resolved, abstract and §3.4: onto a proper open subset, not a proper map; some incomplete rays, not all rays off one axis. |
| R20v3M4 / v4M2 / v4P4 | **Open** beyond public input availability: §6 below. Rebind both roles on any revision. |

**Shared requests, local only.** R1/S10.4/S12b partial: metric derivations and available revision order below, not clean replay. R2/S10b/S10.6 quantitative scope passes. R3/S10.1 excludes these three profiles only. R4/S10d/S10.7 cuts, energy extension and completeness distinguished. R5 passes including unknowns. R6 checks the full de Sitter **fiber**, not the A01 round spatial hemisphere. R7/S10a/S10.2: retain one flat-first map and these distinct reductions in the non-Friedmann track with A02 and R22; G3 is a comparison. R9/S10c/S10.3/S10.10: mathematical local-law result, not a warp, propulsion or pipeline finding; keep P05 separate. S10e/S10.8 local template, key and numbered citations pass; companion abstract formats still differ. S11a/S11b/S11b.1/S10.9 limits below. R8/S12a,c/S10.5: this role only; paired review and human gate still required. S01–05, S08 and sibling R10–19/R21–24 actions, including R19c–f, are not cleared by comparison.

**Two minor distinctions.** The use of dummy $u$ in (10) does not substitute the throat quantity $b^{-2}$ into that integral; an unrelated integration letter would avoid the visual collision. The relative frame derivative test is a stated diagnostic, not a bound on every derivative in the derivative expansion. Neither point changes a formula or the verdict.

## 3. Metric, signs and global geometry

**Conventions.** With $M=g^{-1}\mathrm{Ric}$, $J_R=g^{-1}\nabla^2 R$, raising (1) on the first index gives
$
g^{-1}D=\beta M^2+(f-2\beta R/3)M+\alpha J_R/3+
[-R/2+\alpha R^2/12-\alpha\,\mathrm{tr}(J_R)/3+\beta R^2/4-\beta\,\mathrm{tr}(M^2)/2]\,\mathbf 1.
$
The last trace is of the square. This cannot generally be checked by eigenvalues alone. On the restricted Schouten ansatz $g^{-1}P=\nu\mathbf 1$ plus a rank-one term, the two Ricci entries are $R/6+2\nu$ (triple) and $R/2-6\nu$ (simple); their sum minus $2R/3$ gives $-4\nu$. For the null rank-one limit the derivative rather than a numerical difference quotient gives the same $F=f-4\beta\nu$. This does not supply a scalar factor on the generic rank-two wave.

**Throat.** Directly from (2), intrinsic slice Ricci is twice its unit metric and $\Gamma^x_{ij}=-(b'/b)g_{ij}$, $\Gamma^i_{xj}=(b'/b)\delta^i_j$. The mixed Ricci entries are $-3b''/b$ and $2(1-b'^2)/b^2-b''/b$, differing by $-2Y$. The two Hessian entries are $R''$ and $KR'$. The $H^{(3)}$ normal entry is $3X^2$ and its normal-minus-slice difference is $-4XY$; the $H^{(1)}$ difference is $2(R''-KR')+4RY$. Thus with $X'=2KY$ I recover (3), including the minus on the slice entry (the observer density in a slice frame is $E$), and $p'+3K(p+E)=0$. No timelike-normal sign swap is implicit. §8 computes (4) directly from the metric.

For WEC, $3Z^2-2Z-3\ge3/4$, $7Z^2/8>1$, and $\partial_r\widehat E=(4Z+1)S>0$. At $r=1$ the decreasing exponential coefficient $B(w)$ is positive at $.27$ and negative at $.28$. On the nonnegative branch the lower bound $S\ge(1-w)^2$ is legitimate there. The cubic multiplier $199/4-19w-12w^2$ exceeds 43 through $.28$; the cubic tangent substitution gives discriminant $-3762767559/10^8$. On the negative branch the reciprocal Taylor bound is in the right direction: the ascending coefficients of $64[P(1+w+w^2/2)^2+B]$ before shifting are given by convolution of $(-121,331,432,124)$ with $(4,8,8,4,1)$ plus $(784,-2048,-2752,-768)$ in degrees 0–3. Translating by $27/100$ makes all eight positive. These are bounds, not a search for a minimum.

**DEC.** The normalized pressure differentiation follows by differentiating the normalization too: $3(\widehat E+\widehat p)=(2Z+4)\widehat p-Z\partial_w\widehat p$. Extend through the neck by continuity. In $32(\widehat E-\widehat p)$ the slope in $r$ is $128(1+w)S$ and the intercept at $r=1$ is $P_*+SQ_*$ as printed. For $r=2$ the neck passes, $w=1/2$ gives $-12+2/e<0$. Differentiating the threshold gives $C_*=(1+w)P_*'+(1+2w)P_*$ and $D_*=Q_*-(1+w)Q_*'$. The first four coefficients of $A_*$ are $-1389,-3868,-2590,3000$; all higher scaled coefficients exceed or equal $424j(j-1)-177j-669>0$. Consequently $A_*/w^2$ strictly increases between opposite infinite limits. This proves uniqueness of the maximum, not just stationarity. The factor $(1.46/21)/(1-1.46/22)<16/210$ validates the upper exponential bound. Throughout the narrow bracket $C_*>0$, $P_*,Q_*<0$, $P_*'>0>Q_*'$ by substitution and monotonicity of the derivatives. §8 gives outward bounds on the endpoint signs and $8.450481829344\le r_*\le8.450481833516$; equality passes because the difference need only be nonnegative.

**Throat geometry.** The planar pullback gives $b^2(-d\tau^2+d\zeta^2+e^{2\tau}(dy_P^2+dz_P^2))$. Its displayed Minkowski time runs backwards at fixed $\zeta$; no reversal is used for the state below. The linear upper bound on $b$ makes $\zeta$ onto. Integrated speed bounds give endpoints on bounded time tails and strict $|d\zeta|<d\tau$ forbids AC timelike shortcuts. $d\lambda=b^2d\zeta=b\,dx$ gives $G_{kk}=-2Y/b^2$ with exponentially integrable tails. A fixed-$x$ planar null ray instead has finite past length, since the normal acceleration is proportional to its null square and the slice affine cost is proportional to $e^\tau d\tau$.

On the full hyperboloid the planar spatial origin has $n_H=(\sinh\tau,0,0,\cosh\tau)$, so the crossing has $T=\zeta$ at fixed angle. Causal product speeds bound both $\zeta$ and spherical length on bounded time intervals, and strict $|d\zeta|<dT$ still forbids shortcuts. For arbitrary affine geodesics $b^2$ times the fiber velocity is parallel along the projection. In the $b^{-2}$ clock the fiber is a complete hyperboloid geodesic (ambient acceleration is minus its signed squared speed times position). The normal energy integral bounds speed by $\sqrt{|\varepsilon_g|+|C_H|/b(0)^2}$; the fiber-clock increment is bounded by elapsed absolute affine time divided by $b(0)^2$. Normal acceleration is smooth and bounded on the resulting compact normal range. Hence no finite-parameter obstruction for **any** geodesic type. This is a different topology from the planar chart.

**Lens.** For $d>0$ put $D_c=2d+a_c$ with the cap variables of (6). Then $C_s=-4da_c/(m_cD_c^2)$ and $C_d=2ja_c/(m_cD_c^2)$. The required inequality follows from $a_c\ge2j$ for $j\ge0$ and $2j^2a_c\le2m_cd^2$ otherwise. At $d=0$ the denominator is regular. The chain term is nonpositive, and $d_\xi^2/d\le4$ where defined by $e^{1/a}\ge a^{-4}/24$. Reflection preserves the bound. Since one cutoff equals $1/2$, positivity of the gap is precisely the stated condition, and (7) inverts with positive Jacobian in the two solved variables. On future causal vectors with $ds>0$ one has
$$
2ds\,d(v-h_\pm)\ \ge\ (d\xi-h_{\pm,\xi}ds)^2+dy^2.
$$
For $ds=0$ a nonzero future causal vector has only $dv>0$. Thus the log ratio is nondecreasing, $d\sigma$ strictly positive on the nonzero cone and timelike. Bounded $\sigma$ on the relevant tail controls both monotone summands; neither cap clearance can tend to zero. Cauchy–Schwarz bounds transverse variation by $\sqrt{2\Delta s\Delta v}$. This gives an interior limit in either direction and also proves causal convexity between lens endpoints. The image is proper open, not a proper map into Minkowski space.

**Waves.** In the conformal connection $\Box_\eta U=U_{\xi\xi}$ and $|dU|_\eta^2=U_\xi^2$, yielding (8). On the entire stated sheet, $k=U^2\partial_s$ and $G_{kk}\,d\lambda=2UU_{ss}\,ds$; $U^{\pm1}$ is bounded along each line. Compact support justifies absolute convergence before integration by parts. Both profiles vary, even if $\sinh(\xi+h)$ vanishes somewhere. The result is strictly negative. A timelike curve must strictly change $v$, even on the whole conformal domain. At fixed $s,\xi,y$ the $v$ rays instead reach caps at finite affine distance in the lenses.

* In (10) the nilpotent part of $M$ sees the derivative $1+\beta(2m_B-2R/3)$ of the mixed polynomial. The transverse divided difference adds $2\beta UB_0''$. Lowering gives (11), including $-4\beta h''B_0''$. The wave-side residual $3g/(2L^2)$ has **negative** density. The static difference $N_\xi=2UB_0''(1-L^2B_0'^2)$ is nonnegative and $p_\xi'=3B_0'N_\xi/U$. The lens avoids overlap. In the larger sign region both legs of the proposed diamond have squared separation $\xi_j^2-1<0$ and an excluded limit. By contrast at $s=0,\xi>\log2$ the strictly positive bracket times $-2/e$ is negative, including beyond the step. Thus neither mere cap removal nor a universal WEC obstruction follows from this failure.
* In (12) raising $\ell^2$ gives an endomorphism squaring to $Z_D$ times itself, annihilating the square-zero raised $ds^2$. Thus the spectrum and (13) survive even at a nondiagonalizable point. Subtracting the connection from $\partial^2R$ gives $\Box R=-12b_DZ_D$. The $ds^2$ Hessian contribution $-4\alpha Z_Dt_D h''$ cancels $2t_Dh''(f-2\beta b_D)$, not an arbitrary null term. The rest gives (14); $d\rho_D/dZ_D=Z_D\,dN_D/dZ_D-N_D/2$ checks conservation. The sector forces $\delta>0$ and completing the square gives (15). At the positive-$\alpha$ edge the zero-density vertex is attained; just below it with $3<\beta/\alpha<(\sqrt{61}-1)/2$ the vertex is negative and the negative $\chi$ branch lies within the lens. This is a genuine sharpness test for this profile, not for all witnesses. No division by $\alpha$ at zero.

**Further extensions.** Both full conformal domains are globally hyperbolic by their unchanged causal cones. In (10) the displayed escaping line has $t=s,z=0,Y_0=C_H^{\rm AdS}-s$ in its exact AdS past tail, hence $W'\to2C_H^{\rm AdS}$ and $Z^0\to-L$. The positive-$W$ side of a small neighborhood is entirely in that tail, allowing local continuation; no conclusion on achronality in arbitrary further extensions. In (12) any finite-affine null escape has nonconstant transverse $\xi$: a finite flat endpoint is regular, a constant-$\xi$ line has infinite cost both ways, and every other straight null line has exponentially finite cost and $R\to-\infty$ both ways. At $C^2$ the geodesic flow is $C^1$; composing four short signed steps in independent frame-null directions has invertible differential at zero. Broken-null reachability (reversible) has open classes, hence one class in a connected extension. First exit from a proper open image then yields a last finite-affine null segment, incompatible either with full-throat null completeness or with full shifted scalar blowup at a regular point. This proves exactly those two inextendibilities, not one for the lenses, planar chart or lower regularity.

## 4. Stress subtraction, conditions and scales

**Transport and stress.** The image of $e^\zeta n_H$ is exactly the spacelike exterior of the double cone; the flat pullback factor squared is $e^{2\zeta}$ relative to the product, so $\Omega=be^{-\zeta}$. Increasing global time preserves the ambient future. A future causal segment from exterior to exterior cannot visit the future cone by transitivity, nor the past cone by the reverse argument, even at the vertex. The planar cut $X^0+X^3>0$ is also causally convex, by monotonicity. This avoids choosing a second vacuum via the time-reversed planar map. Restrict the Minkowski state first. For compact tests the zero extensions and causal convexity give the correct restricted advanced/retarded supports and uniqueness, not just positivity. On each onto, orientation-compatible conformal identification the two field factors $\Omega^{-1}$ become two test factors $\Omega^3$ in the flat measure, preserving positivity. [9] supplies the intertwining, commutator and wavefront statement. The shifted full domain needs no boundary extension; restriction to its lens works by the cap argument.

At a test point, a cutoff on $\log\Omega$ supported inside the flat image gives a positive full multiplier agreeing on a neighborhood. For the chosen state the restricted two-point functions agree there in **both** arguments. Local point splitting with the same finite terms therefore gives the same local stress. I find the proposed transport and application of [4] consistent **under this prescription**; [9] alone is not that stress law. The independent traceless $b^{-4}$ term of [1] is not removed by a horizon here. The selected input is a choice, not forced by the geometry.

**Counts and signs.** From (1), $\operatorname{tr}H^{(1)}=-6\Box R$, $\operatorname{tr}H^{(3)}=R^2/3-\operatorname{tr}(M^2)=E_4/2$ in conformal flatness. In units with light speed and $\hbar$ one, divide curvature stresses by $8\pi G_{\rm N}$ for physical stresses, $\ell_P^2=G_{\rm N}$. The real-scalar, Dirac, vector weights in $\alpha/\ell_P^2,\beta/\ell_P^2$ are $(1,6,12)$ and $(1,11,62)$ over $360\pi$ with $-48\pi\alpha_0$ only in the first. The full-action coefficient multiplying $R^2$ is **half** $\alpha_0$; the inverse-metric variation is $-H^{(1)}$ with volume removed, stress multiplier $-2$, hence $+\alpha_0 H^{(1)}$ on the right before $8\pi G_{\rm N}$. Replacing $12$ by $-18$ emulates raising $\alpha_0$ by $n_1/(576\pi^2)$; preserving the old effective $\alpha$ across that switch instead requires lowering it. For scalars alone $\beta=n_0\ell_P^2/(360\pi)$, and $\alpha_0=(1-\alpha/\beta)n_0/(17280\pi^2)$. Equations [4] (28)–(32) give $Q_{\rm vac}=-\beta(H^{(1)}/6+H^{(3)})$; the remainder is $(\beta-\alpha)H^{(1)}/6$. Thus $\mathcal M=D+Q_{\rm vac}$ algebraically. A matter reading needs **both** that vacuum stress and a source for $D$.

**R20v4P2b.** The independent metric calculation below does not add the disputed coefficients. For $\mu=1$ it computes $12Z^4$ times the mixed normal-minus-slice difference at $r=0$, namely $96 S N_{\rm th}$. After division the coefficients of $32N_{\rm th}$ in ascending $w$ are
$$
(-77,1586,1236,248)+S(96,-1824,-1664,-384).
$$
As checks, (4)'s pressure linear coefficients scaled by 32 are $924,-672$; the density contributes $662,-1152$. Report 8's $1509,-1728$ would give a different first derivative at the neck in $w$. The expansion of $32e^{2w}N_{\rm th}$ begins $19-392w+2590w^2+(16216/3)w^3$ with quadratic discriminant $-43176$; higher scaled coefficients are at least $793j-77>0$. Thus $N_{\rm th}>0$ despite using a **formal** parameter outside the theorem. The difference for $\mathcal M$ is $(1+r)N_{\rm th}-rN_G>0$ since $N_G=-(1+Z)Z^2/4$. On the crossing the remaining measure is $AS\,dx/b^5$; exponential decay controls each polynomial term separately. So $\mathcal I[\mathcal M]>0$. At the neck $N_G=-45/32$, $N_{\rm th}=19/32$, $\mathcal N[AH^{(3)}]=10$, giving $-2(1+r),-8r$ for the respective finite and vacuum differences. The sum's normalized density is $-(37+28r)/16$; its pressure minus density has leading term $-(31+32r)w^3/4$ in the tail. Thus no extension of its NEC verdict to WEC, DEC or SEC.

**Wave contrast.** Independently of the integration of $RG_{kk}$, (13) yields on null tests
$$
H^{(1)}(n,n)=(24b_D-72Z_D)\ell(n)^2-48b_Dt_Dh''(n^s)^2.
$$
Multiply the $ss$ contraction by $Z_D$ and integrate. Using $(Z_Dt_D)_s=(2Z_D-b_D)h'$ and the compactly supported derivative gives
$$
\mathcal I[\mathcal M]=12\int [(\beta-\alpha)(Z_D-b_D)-\alpha b_D](Z_D-b_D)h'^2\,ds,
$$
confirming (18). The $RG_{kk}$ check gives $(36Z_D-24b_D)U_s^2$ after integration by parts, positive in integral, so $\mathcal I[Q_{\rm grav}]<0$. At $s=\xi=0$ the residual $ss$ term vanishes and $\mathcal M_{ss}=(Q_{\rm vac})_{ss}=[2+8(\beta-\alpha)b_D]t_Dh''<0$.

* $\alpha=0$: the sum's integral is strictly positive. Subtracting $4\beta\int Z_D^2 h'^2ds$ leaves the **vacuum** polynomial $4y_*^2-12y_*+6$ in units $b_Dh'^2$, $y_*=\cosh^2\chi$. It is strictly negative on $[1,3/2]$ and positive above 3. The offsets 0 and $-2$ sit respectively in those ranges by $0\le h\le1/e$.
* $\beta=4\alpha>0$: the **sum** has the sign of the weighted bracket $3\sinh^2\chi-1$, negative at 0 and positive at $-1$ since $1/e<\log(3)/2<1-1/e$. The weight is strictly positive on an open set in either case. Both comparisons use offsets inside the lens. Varying the coupling between comparisons changes the geometric scale.

**Global verdicts**, ordered NEC/WEC/DEC/SEC; N means failure somewhere, ? no such physical split established. For the throat C denotes precisely $r\ge r_*$. The last three columns are only for (17).

| Domain | $G$ | $Q$ | $D$ | $Q_{\rm vac}$ | $Q_{\rm grav}$ | $\mathcal M$ |
|---|---|---|---|---|---|---|
| Throat, planar and full | NNNN | NNNN | YYCN | NNNN | NNNN | YNNN |
| Corner lens and larger NEC region | NNNN | NNNN | YNNN | ???? | ???? | ???? |
| Corner full | NNNN | NNNN | NNNN | ???? | ???? | ???? |
| Shifted lens and full | NNNN | NNNN | YYNN | NNNN | NNNN | NNNN |

At a negative total point on the original line $Q_{kk}\le G_{kk}<0$; the failures persist under enlargement, including SEC by a null limit. For principal pressures $(p_\perp,-\rho,-\rho)$ one needs $p_\perp+\rho\ge0$ for NEC, also $\rho\ge0$ for WEC, $p_\perp\le\rho$ additionally for DEC, and NEC plus $p_\perp\ge\rho$ for SEC. For (3) $\widehat E$ grows cubically and $\widehat p$ quadratically. On (10) static SEC requires $2p_\xi\ge N_\xi$, false near the join because $B_0''/B_0'^2\to\infty$. On (14) $Z_DN_D-2\rho_D$ is $-(4\beta+6\alpha)b_D^2$ at $\chi=0$ and grows as $2\delta Z_D^2$ toward negative infinity. Each failure direction is available within the original chart.

The inverse scalars have nonzero spacelike gradients of squared norm $E+p$ and $Z_D N_D$, so conservation gives their equations. For the throat v5 claims smoothness only on the attained open interval. For the shifted case the field covers the real axis and $\mathcal V\sim-\psi^4/(16\delta)$, not a stable potential selected a priori. Near $\xi_*$ at fixed $s>3/2$ an interior cap midpoint gives an open neighborhood across the join. Tangential null vectors span the constant-$\xi$ three-plane; the square of their scalar derivative must vanish. The flat region forces constant critical data for the transverse ODE, whose locally unique solution stays constant across $\xi_*$ although $N_\xi>0$ immediately to its left. This test needs smooth potential and field equation.

**Joint test, derivatives and Planck conversion.** The fixed-frame requirement $B_*|(\nabla^2R)_{ij}|\le10^{-2}|R|$ includes zeros; it asks for relative lengths at least $10\sqrt{B_*}$ where finite. It is not boost invariant. The joint exclusion is not a no-go for other witnesses.

1. Throat: $(Z-1+r)S/Z^2$ decreases for $r\ge0$, so $\min f=-23/9$ and $\min F=1-64(r+1/2)/9$; both change sign. Centrally $A|R|=32/3$, $|\beta R^x{}_x|=16r$, $R''=16\mu^4/9$, $B_*|R''/R|=32r/3$. Scalar tuning gives squared radius and width in Planck units $n_0/(1280\pi r),n_0/(2880\pi r)$. The two curvatures in magnitude are $3840\pi r/n_0,5760\pi r/n_0$ in inverse Planck units: strict $n_0>5760\pi r$ gets both below one there only, not slow variation.
2. Corner: $f=1,\min F=0$ in the lens; $L^2=2|\beta|$ and $|R|\ell_P^2=6\ell_P^2/|\beta|$ on the wave. Negative $\beta$ is inaccessible to those counts. Amplitude $3/2$ misses the unbounded null addition $2Uh''$; $h^{(4)}(0)/h''(0)=6$ gives the stated frame rate $6U^2-2U/e$, not a scalar Hessian. On the static transition $B_0\partial_\xi$ is geodesic; $d\varrho=d\xi/B_0$ gives the indicated Hessian component. Fix $s>3/2$ and evaluate inside the caps at each transverse point; any variation of the chosen cap midpoint is irrelevant because the component is independent of $v$. Finite $|R_{\varrho\varrho}|\le C_1|R|$ propagates the flat zero jet by Grönwall, contradicting the AdS value. Directly $R=e^{-1/\epsilon}\epsilon^{-2}$ times a smooth nonzero limiting factor $6e/L$, so $(\log R)_\xi=-\epsilon^{-2}+O(\epsilon^{-1})$ gives $R_{\varrho\varrho}/R\sim\epsilon^{-4}$.
3. Shifted: generic rank two after subtracting the only candidate triple eigenvalue excludes a global restricted $F$. The two algebraic minima are $\min F_\ell=\min f=1-2\alpha b_D$ and $\min F_s=2\alpha b_D$; $F_s$ vanishes identically at zero $\alpha$. The simple amplitude exceeds $9/11$ since $5\beta>12\alpha$. The transverse unit Hessian $Z_D(24b_D-36Z_D)$ gives relative ratio $2\beta b_D$ centrally; at $Z_D=2b_D$ the scalar is zero and $\Box R=-24b_D^2$. Both ends diverge, with logarithmic gradient rate asymptotic to $2\sqrt{Z_D}$. At $\alpha=0$ and $\beta=4\alpha>0$ respectively, $\alpha_0=n_0/(17280\pi^2), n_0/(23040\pi^2)$, squared transverse scales in Planck units are $n_0/(180\pi), n_0/(120\pi)$ and central $R\ell_P^2=1080\pi/n_0,720\pi/n_0$.

For the split, the algebraic multiplier $1+(\beta-\alpha)R/3$ has throat minimum $1-32(1+r)/9$ and shifted infimum $-\infty$. No uniformly positive effective coupling, propagator result or bound on omitted terms is proved.

## 5. Comparisons and primary passages

**Current companions.** [A08a](flat-frw-rigidity.md) `6115e189b5a5` §1 (3)–(6) requires global residual NEC, a two-ended complete null geodesic and either the ceiling or $\beta\ge0$ with $F_{\rm flat}=f-2\beta H^2>0$. For $a=\cosh\tau_F$, $(\alpha,\beta)=(1/4,3/4)$ and $a=\cosh^{1/4}(4\tau_F)$, $(-1,24)$ I get $f=(1-H^2)/2,9-4H^2$ and $F_{\rm flat}=1/2-2H^2,9-52H^2$ respectively. The residual null coefficients are $0,14\dot H$; neither example passes either actual sufficient test. No optimality claim for $9/11$.

[R19/A09b](frw-classification.md) `e26a754dad89` §§2,5.4: I at $\alpha>0$ requires both signs only on $Y_F>0$; II independently requires global residual NEC and $\beta+9\alpha\le0$ for the stated implication. With $H=-1,\alpha=\beta=0$ on the whole axis, $N_0=0$ and $\Omega_{\rm fl}=-2e^{3\tau_F}$ decreases but `Qf` equals $e^{3\tau_F}$ and increases. Neither clause assumes complete geodesics. In the separate flat comparison all full Euclidean slices, the whole time axis, $\beta=0$, global $f>0$ and residual NEC plus one complete two-ended null geodesic are needed as stated. All null images are straight and share the affine primitive up to scale. For $\Theta=2H/a$, $v_f=\partial_\lambda\log f$, the key identity is $3(\Theta^2/2+v_f^2)-(\Theta+v_f)^2=(\Theta-2v_f)^2/2$. The reciprocal argument on **both ends** forces the sum and then both terms to vanish. No use of weighted completeness from positivity alone; compare [11].

[A01](anomaly-classification.md) `b2d70111f032` §1 (2)–(3) does not require Cauchy time. [A02](small-curvature.md) `e71d079ad9bf` §§3.2–4.1,7.2,7.4,8 uses the same caps but different profile. Its coefficients of the spacelike square and null dust are positive in the small pulse since $24\gamma-6>0$, $4d-12\gamma>0$ and the log pulse is concave. In its notation, multiplying the transverse divergence equation by $e^{-2W}$ gives $F\partial_F[e^{-2W}(H_\eta+P)]=-3e^{-2W}(F\partial_FW)P\le0$ from zero. Hence $H_\eta\le-P$; the density dominates all diagonal pressure magnitudes. Adding positive null dust preserves DEC by convexity of the future cone. This **analytical** DEC covers the wedge; the actual theorem uses `T_anom`, not `T_anomW`. A02's scalar derivative diagnostic is not identical to v5's frame test. The contribution of (2) is a certified WEC witness of different type, not the first WEC consequence.

[A07d](closed-frw-rigidity.md) `6d64882e3569` §1 requires the strip, $\alpha\le0$, residual sign, strict $(2\beta+4\alpha)\Xi<3$ and both boundary limits. [A03](positive-coupling.md) `b53ff7464368` Theorem 1 and §4 give $f>F\ge1/500$ for the specified closed 10–28 profiles. [A04](open-vacuum-bounce.md) `6b332b04241d` Theorem 1 tunes $\Lambda=-3\beta/\alpha^2$ for the negative pair. The R20 throat and shifted wave have a spacelike simple direction, the AdS pulse a genuine null Jordan term somewhere. None is globally Friedmann.

[R22](null-complete-bag.md) `92c06febe012` §§1–5 has domain $|\mathbf x|^2-T^2>-1$, cap and exactly flat exterior, $8(803/600)=803/75\ne32/3$ centrally. Its all-data null completeness is not an extension argument for (2); no cap interpolation or shifted-NEC estimate was used. [R24](non-frw-anec-counterexamples.md) `14b99da49d2f` §§4.2–3 already has the two scalar tunings and **corrected** throat polynomial with general nonnegative box weight. It holds throat state transport open. V5's contribution here is the scalar-specific domain and local stress argument, not independent certification of R24's other cases. **Collateral wording issue for R24, not a v5 error:** line 444 puts an unqualified failure of all four conditions for the finite term beside a zero-counterterm Maxwell case. The zero tensor passes all four. Make the restriction of that failure to the nonzero scalar tunings explicit. Do not transfer a Maxwell state interpretation or the pending cap claim at R24 line 588.

**Primary texts opened at the equations** (not a priority search):

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=5), pp. 5,7–11, (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10). Same unit slice, transverse conservation and quadratic term. Regular horizon sets the independent traceless coefficient to zero. The p. 10 cutoff concern is for negative state constant neglecting anomaly. Majorana/Euler/box conventions and supersymmetric zero agree with the distinction in §4 above.
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4 (5)–(6). Static spherical shape function of areal radius, not the radius of Lorentzian homogeneous slices.
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16)–(20). $Y_0=C_0-\xi$ and the translated $v$ cancel the two mixed and squared first-derivative terms, giving their profile $-2C_0''Y_0$. $g^{-1}(d\tilde v,d\tilde v)=-2C_0''Y_0^3/L^2$ despite the null generator. Their nonminimal equations are not used.
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 3–4 (2)–(7), 7–8 (28)–(35), (37)–(38), p. 10 §V; [rendered tensor signs](https://ar5iv.labs.arxiv.org/html/0910.5925#S3.E28). Mixed stress scales as $\Omega^{-4}$ plus $-2\beta_{\rm UO}\bar H-\gamma_{\rm UO}\bar I/6$; $\bar H=-H^{(3)},\bar I=H^{(1)},\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$. Use the undropped transformation, not the excited-state restrictions or the small localized approximation. They explicitly do not impose backreaction.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5), (2.7)–(2.15). Flat RW conformal vacuum, $+3H^4=-H^{(3)}_{tt}$ here. Their (2.9a)–(2.12) fix the action normalization; their (2.15) effective coefficient labels are different. Not a stress derivation on these charts.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 Condition 1 and ensuing discussion. Full ordinary and induced stress, complete achronal geodesic, semiclassical regime well below Planck curvature. A negative effective source or uncontrolled subtraction does not suffice.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), §2 pp. 9–11 following (2.9), (2.10)–(2.13). Iterative substitution and further perturbative branch selection. The characteristic curvature here diverges in the fixed-ratio zero-coefficient limit. Not relying on the later radiation expansion.
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), §VII pp. 29–31 (VII.2)–(VII.7). Reverse line-element sign and note his $\bar R\bar g/2-\overline{\rm Ric}$. With $b_H^2=x^2+a_H^2$ in v5 conventions $Y=-2X=2a_H^2/b_H^4$, $R=0$, $G_{kk}=-4a_H^2/b_H^6$. Hence $D_{kk}=(1+2\beta X)G_{kk}<0$ in both far tails, notwithstanding similar geometry.
9. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=3), Definitions 1.1–1.2, CLoc pp. 3–4, (1)–(3) and Lemmas 2.1–2.4 pp. 6–9. Four dimensions, $-\Box+R/6$, weights one and three, causal propagator and microlocal spectrum on the image. Here restrictions are causally convex and conformal changes onto. Not stress renormalization.
10. [Chamblin–Gibbons v3](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2 (2.1)–(2.4), (3.1)–(3.2). With their longitudinal coordinate $2V_w$ and $\partial_{r_w}=U\partial_\chi$, the homogeneous operator in four dimensions on $2\chi h''$ gives $2Z_D t_D h''-6Z_Dt_Dh''=-4Z_Dt_Dh''$, generally nonzero. Same form, not that Einstein–scalar solution.
11. Additional check for R19 only: [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), Theorem 1.6(i), next paragraph, (4.5), Lemma 4.2 (4.7), proof before (5.4). At finite synthetic dimension five in four spacetime dimensions the printed weighted-completeness range and conformal proof demand distinction. V5 correctly avoids inferring divergence of $\int f\,d\lambda$ from positivity.

S11a historical Fischetti–Hartle–Hu, Anderson and Starobinsky primary equations, S11b standalone Simon, Jordan and Hawking–Hertog–Reall comparisons and S11b.1 journal radiation-sign reconciliation remain **unchecked in this review**; none is a premise of my verdict.

## 6. Formal scope and replay boundary

I compared the exported declarations, selected proof reductions and final assembly, and read-only project records. The four Challenge prefixes through 221 match; the WEC trio also agree through 265. Lines 19–64 encode the curvature, raising and stress signs of (1). Lines 103–134 ask for coordinate differentiability, acceleration on **all reals**, nowhere-zero null velocity, no future timelike AC connection on any nondegenerate compact interval and the whole-line integral. Lines 158–191 require smooth Lorentz congruence and timelike coordinate differential, smooth symmetric conserved stress, all components of the field equation, and `Integrable (along S Γ)` for the **total**, not for $D$ separately. Lines 199–221 require one smooth positive global pullback, not onto, and conserved all-null-positive residual. Lines 225–237 of the WEC trio include all causal vectors; 247–265 (corner 242–260) impose both bounded-time endpoint implications on locally AC curves with positive time derivative a.e. Neither the earlier radiation definitions nor the corner's defined `A_small` are extra hypotheses. No root requires extension, state, derivative control, sheet, scalar matter, DEC or SEC.

All four locks intact; each full Challenge/Main SHA-256 pair equals the one printed in v5 §6. UTC 2026-12-12, fractions dropped, **recorded**, not independently dated, creation → proved submission → plain / paranoid finish:

| Project; statement / proof root line | SHA-256 prefixes | Order |
|---|---|---|
| [anec-m2gh-wedge](../proofs/anec-m2gh-wedge/receipts.json) 270/2451 | `2387a736db02` / `4e6f1ddd360e` | 07:35:28 → 198 07:36:07 → 164 07:37:48 / 184 09:33:59 |
| [anec-corner-nec-gh](../proofs/anec-corner-nec-gh/receipts.json) 269/3918 | `14219635c5a5` / `9a5b4b525536` | 07:44:59 → 200 07:46:00 → 166 07:48:20 / 185 09:38:15 |
| [anec-m2gh-wec-gap](../proofs/anec-m2gh-wec-gap/receipts.json) 272/2078 | `ce41afa25f19` / `ca9d8488a2b1` | 08:19:15 → 201 08:19:46 → 170 08:21:20 / 171 08:27:17 |
| [anec-m2gh-dswave](../proofs/anec-m2gh-dswave/receipts.json) 273/4446 | `085230d891ef` / `cf13a5464fc9` | 08:36:30 → 207 08:37:44 → 176 08:39:33 / 186 09:43:14 |

* Wedge Main 1149,1387,1623,1724,1828,1849,2050,2232–57,2265,2352–59,2420–60: `mir` has normal index 1, $E$ is `pO` at **both negated inputs**, and the curve is the inverse normal clock with time $\zeta$. The theorem negates WEC-law MC including $r=1$; NEC follows by inclusion.
* Corner/shift Main 1592/1615, 1740/1790, 1945/1995, 2076/2126, 2351/2401 through `φW` at 2357/2407, 2848/2898, 3068/3118, 3217/3267, 3352/3402 give the caps, chart, affine clock and axis. $\Gamma^2$ in chart coordinates equals $-\log(1-\mathrm{cutQ})$, **not zero**; (7) sends it to $\xi=0$. The extra sheet is analytical. Corner 3511,3536,3714,3771,3833,3879,3918: derivative of `Pw` is step minus one; `scl_null` includes the overlap, `nec_C` is after pullback. NEC-law negation only.
* G3 Main 1878,2049,2078–2100: separate open horospheric WEC-law negation. $\omega_0^2=1/(\beta-\alpha)$ and $a_0^{-2}=5/[2(-\alpha-\beta)]$; first null endpoint numerator $4\beta(-7\alpha+3\beta)$ is zero at $\beta=0$ and the denominator excludes $\beta=-\alpha$.
* Shifted 3576,3615–18,3852–61,4249,4285,4317,4404,4446–88: `wD` is $-\log U$, `LD` is $-\rho_D/Z_D$ multiplying **$\eta$**, not $g$. `wec_D` applies before pullback. The theorem states the conjunction of two negations, not syntactically one existential; both proof branches in fact instantiate the same pulled metric, Einstein stress, residual and curve. The full-domain Cauchy and inextendibility arguments are separate.

**Access.** I compared each local byte string's blob ID against nontruncated public tree responses at [7e939fc](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs) and [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs). All 36 core files match at both, including `src/Statements.lean`, checksums, receipts and build/configuration files. I also received HTTP 200 for each raw core Challenge/Main pair at the latter and matched the bytes by SHA-256. At [8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs), 33/36 match; the three other receipts contain 164,166,176 only. [7fb3248](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs) matches 36/36. The four public path histories through ac59461 start together at the backfill, then the three receipt updates, not a public statement-first chronology.

[Archive](../proofs/README.md) `ff20a2c0e465`, [limits](../proofs.md) `75d5b37ce8ae`: checked all seven per-project SHA-256 entries against both maps. I matched all eight core accepted exit-zero records, modes, hashes, checker lists and times to status. Plain reports `nanoda` and `lean-default`; paranoid additionally `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. Each comparator is Challenge versus Main for the one named theorem, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext`. The holes in Challenge belong to the target, not the submitted proof. The [upstream toolchain](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain) and [eight transitive pins](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) agree with the exports. Lean `v4.35.0`; Mathlib `inputRev` is `v4.35.0`, resolved revision, Lake request and reported export HEAD all `56a005855ea17e0b0958f73ec801ae140b0a1679`. Compare package revisions, not raw manifest equality.

**Other evidence.** The [plane](../proofs/anec-corner-plane/Challenge.lean#L22) `c717e3d1bd9f/de462ccf8081` 234/248, [symmetric](../proofs/anec-corner-sym/Challenge.lean#L17) `8494967d9f35/b54369e34292` 250/257 and [interface](../proofs/anec-corner-interface/Challenge.lean#L58) `1e60b94cd01c/c19098185750` 266/267 projects were absent from the first tree but all 27 files match at ac59461. Raw pairs and accepted exit-zero records match; intact status. These are pointwise and one-variable tests, or algebra with bounded-remainder cubic and conditional umbilicity statements. No universal WEC classification or proof of the motivating spacetime bridges; a flat join need not have a first nonzero finite jet. The [A02 root](../proofs/anec-wgh-full/Challenge.lean) 139/140 (also checked by status), [R19 kernel](../proofs/anec-frw-rigidity-kernels/Challenge.lean) 150/152 and [R22 root](../proofs/anec-wedge-bag/Challenge.lean) 188/190 likewise have matching public tree inputs and exported accepted pairs. R22 uses `A_complete` for all nonzero null initial data, **not** `A_gh` as an extra conjunct.

**Hold R1/R8.** I did not replay, authenticate binaries or recover pre-backfill statement revisions, drafts, failures, decisions or attribution. Those historical details are internal-only where recorded, otherwise unavailable and not replayable from this bundle. Require independent pinned checkout, dependency contents and actual checker versions, comparator logs and reconciliation of the historical manifest warning. A recorded success is not certification of the new analytic work or of the discovery pipeline. Keep the specialist and same-digest review gates distinct.

## 7. Separate journal-only stress tests (neither part of v5 nor Lean)

**A07i.3d — differentiability at the missing field values.** Fix finite $r$ and choose the increasing field. The leading term of $\widehat E+\widehat p$ is $31w^3/4$, the rest lower powers and an exponentially small polynomial. Hence
$$
g_1=\sqrt{AS(\widehat E+\widehat p)}/b^2
=\mu^2\sqrt{31A/4}\,e^{-w}w^{-1/2}(1+O(w^{-1})).
$$
After removing the leading factor the expression is analytic near $(1/w,e^{-2w})=(0,0)$, so differentiation of the expansion is justified. With the sign of $x$ on each tail, $w_{u_T}=\pm\sqrt{1-S}$, $L_T=\pm[-1-1/(2w)+O(w^{-2})]$ and $K_T=\pm[1/w+O(w^{-2})]$. Both scaled derivatives are $O(w^{-2})$. The field equation gives
$$
\mathcal V_{,\psi}=\mu g_1(L_T+3K_T),\qquad
\mathcal V_{,\psi\psi}/\mu^2=L_T^2+\partial_{u_T}L_T+3K_TL_T+3\partial_{u_T}K_T
=1-2/w+O(w^{-2}).
$$
At either omitted endpoint $\psi_e$, $|\psi-\psi_e|\sim g_1/\mu$ by the tail integral or l'Hôpital. The potential and first derivative tend to zero; the second tends to $\mu^2$. The one-sided mean value theorem gives the matching jet. Attaching $\mu^2(\psi-\psi_e)^2/2$ outside each end is $C^2$, whereas the second-derivative difference quotient diverges in magnitude. **No matching $C^3$ extension** of this inverse potential. This is not a contradiction on the open field range or a theorem about other sources.

**A07l.6/.6a — line classification and sign transition.** On the full shifted domain all null images are straight. A complete line must have $\xi$ constant by the affine test of §3; every such inextendible image is complete and achronal. For $ds=0$ the line is a pure $v$ generator, and all the tensor contractions above vanish. For $ds>0$, $y=y_0+ms$, $v=v_0+m^2s/2$, so (18) is unchanged up to a positive affine normalization. These can drift in $v,y$. In the lens finite flat parameter distance always costs finite affine length since $U\ge\kappa$. Completeness therefore needs both flat ends, and bounded $v$ forces zero drift; the cap limits at opposite ends force $v=0$. The remaining cut is exactly $\xi<\log2$. No claim that all complete lines are axes in the full spacetime.

Normalize the $h'^2ds$ weight to a probability and write $m_j(\xi)=\langle\sinh^j(\xi+h)\rangle$ for $j=2,4$. For $s$-changing lines the sign is that of $m_4-\vartheta m_2$, $\vartheta=\alpha/(\beta-\alpha)$. Nonconstancy gives $m_2>0$ and Jensen gives $m_4/m_2\ge m_2\to\infty$ at either end. Hence $\vartheta_c=\min_{\xi\in\mathbb R}m_4/m_2>0$ exists. For $\xi\ge\log2$ the ratio is at least $9/16$; at $-1/(2e)$ it is at most $\sinh^2(1/(2e))<7/200$ (use $e>27/10$ and $\sinh x\le x/(1-x^2/6)$ there). Thus the lens attains the same minimum. Below threshold the sums are positive; at threshold nonnegative with a zero; above it both signs occur, even in the lens, using the negative-$\xi$ tail. The pure $v$ zeros remain separate.

One can show **uniqueness at threshold** without trusting numerical minimization. Since $\sinh^2 z\ge z^2$, $m_2\ge\operatorname{Var}(h)$. On the positive half set $q_J=(1-s^2)^{-1}-1$. The weight becomes $2e^{-2}e^{-2q_J}\sqrt{q_J}(1+q_J)^{3/2}dq_J$, with $h=e^{-1-q_J}$. Bound $(1+q_J)^{3/2}$ between $1+3q_J/2$ and $1+3q_J/2+3q_J^2/8$ by convexity and the decreasing second derivative. Use the lower polynomial in the unnormalized squared error **before** minimizing over the constant center, and the upper in the mass. Integration with $\Gamma(3/2)$ factored out gives
$$
\operatorname{Var}(h)\ge e^{-2}\frac{L_4^*- (L_3^*)^2/L_2^*}{U_2^*}>1/160,
\quad L_j^*=j^{-3/2}(1+9/(4j)),\quad U_2^*=2^{-3/2}(1+9/8+45/128).
$$
Indeed $e<11/4$, $L_2^*>3/4$, $(L_3^*)^2=49/432$, $L_4^*=25/128$ and $U_2^*<9/10$. At threshold $J_c=m_4-\vartheta_c m_2\ge0$, and
$$
J_c''=16J_c+12(1+\vartheta_c)m_2-2\vartheta_c>0
$$
by differentiating in $\xi$. Thus exactly one zero offset at threshold; this does not count roots above threshold or prove any quoted decimal approximation.

## 8. Independent reproducible calculations

I wrote and executed the following isolated JavaScript computations (Bun 1.4.5). For each block separately the reproduction command is **`bun -`** with the block contents on standard input, no project, network or packages. Outputs below are observations. The reductions are not Lean, and the numerical check in C supplies no bounds.

### A. Four-dimensional connection to all 16 residual components

Use diagonal coordinates $(\tau,x,y_P,z_P)$ or $(t,z,\xi,y)$, $s=t+z$. In the code `z` is a **polynomial variable**, not the second Cartesian coordinate. Laurent monomials carry exponent tuples and small dyadic coefficients; `put` checks the working lattice and safe-integer range. `C,R,H,h1,h3,T` represent Christoffels, Ricci, scalar Hessian, $2H^{(1)},12H^{(3)},12D$. Only the target `model` uses the claimed residual formulas. In particular the throat extraction uses `T`, not the claimed polynomials.

| mode | Variables and jet rules |
|---|---|
| 0 | Set $\mu=1,A=8$, retain formal $r$. `z,t,c` represent $Z,\tanh x,e^\tau$. After differentiation at formal $r=0$ the constant and linear coefficients in $S$ of $32N_{\rm th}$ are extracted in ascending $w$ powers via $\tanh^2x=1-S$. |
| 1 | $\alpha=0$, arbitrary $\beta$. `z,t,c,d,j,r` represent $U,B_0',h',h'',B_0'',\beta$. Independent jets include the overlap. No third derivatives are needed: the Hessian has zero coefficient. The target is $(p_\xi-N_\xi)g+N_\xi d\xi^2/U^2+[-4\beta B_0''+(2+4\beta B_0'^2)/U]h''ds^2$. |
| 2 | Constant scaling $g\mapsto\kappa^2g$, $(\alpha,\beta)\mapsto\kappa^2(\alpha,\beta)$ leaves covariant $D$ fixed, normalizing $b_D=1$. `z,t,c,d,r` represent $U,t_D,h',h'',\alpha$ in these units. $\beta=1/2-2\alpha$. Enforce $t_D^2=1-U^{-2}$ only upon comparison. Since the scalar trace is independent of pulse derivatives, no higher pulse jets enter its Hessian. |


```js
const check=x=>{if(!x)throw Error('identity failed')};
const I=[0,1,2,3], K=[0,1,2,3,4,5], zero=K.map(()=>0);
const mat=f=>I.map(i=>I.map(j=>f(i,j)));
const mon=(e,n=1)=>new Map([[e.join(),n]]);
const unit=k=>K.map(j=>+(j===k));
const [z,t,c,d,j,r]=K.map(k=>mon(unit(k)));
const as=P=>P instanceof Map?P:mon(zero,P);
function put(A,e,n){
  check(Number.isSafeInteger(65536*n));
  let k=e.join(); n+=A.get(k)||0;
  check(Number.isSafeInteger(65536*n)); if(n)A.set(k,n);else A.delete(k);
}
function add(...P){const A=new Map;for(let p of P)for(let [k,n] of as(p))put(A,k.split(','),n);return A}
const exp=k=>k.split(',').map(Number);
function mul(...P){return P.reduce((p,q)=>{
  const A=new Map;
  for(let [k,a] of as(p))for(let [l,b] of as(q)){
    const e=exp(k),f=exp(l);put(A,e.map((v,i)=>v+f[i]),a*b);
  }return A;
},1)}
const sub=(a,b)=>add(a,mul(-1,b)),sum=f=>add(...I.map(f)),sq=a=>mul(a,a);
const Z=sq(z),iz=mon([-2,0,0,0,0,0]);
function run(mode){
  const neck=mode===0,shift=mode===2,oneT=sub(1,sq(t));
  // t^2=1-z^(-2) only for mode 2; enforce it at the comparison stage.
  function canon(p){const A=new Map;
    function term(e,n){if(shift&&e[1]>=2){e[1]-=2;term(e.slice(),n);e[0]-=2;term(e,-n)}else put(A,e,n)}
    for(let [k,n] of as(p))term(exp(k),n);return A;
  }
  const eq=(a,b)=>check(canon(sub(a,b)).size===0);
  const ds=shift?[mul(z,t,c),mul(oneT,c),d]:[c,0,d];
  const dx=shift?[mul(z,t),oneT]:[t,j];
  const jets=neck?[[0,0,c],[t,oneT],[],[]]:[ds,ds,dx,[]];
  function D(i,p){const A=[];
    for(let [k,n] of as(p)){const e=exp(k);jets[i].forEach((v,a)=>{
      if(v&&e[a]) A.push(mul(mon(e.map((w,l)=>w-(l===a)),n*e[a]),v));
    })}return add(...A);
  }
  const g=neck?[mul(-1,Z),1,mul(Z,c,c),mul(Z,c,c)]:[mul(-1,iz),iz,iz,iz];
  const inv=g.map(p=>{let [[k,n]]=as(p);return mon(exp(k).map(x=>-x),1/n)});
  const C=I.map(k=>mat((a,b)=>mul(0.5,inv[k],add(k===b?D(a,g[k]):0,k===a?D(b,g[k]):0,a===b?mul(-1,D(k,g[a])):0))));
  const R=mat((a,b)=>sum(k=>add(D(k,C[k][a][b]),mul(-1,D(b,C[k][a][k])),
    sum(l=>sub(mul(C[k][k][l],C[l][a][b]),mul(C[k][b][l],C[l][a][k]))))));
  const tr=M=>sum(a=>mul(inv[a],M[a][a])),s=tr(R);
  eq(s,neck?mul(-6,oneT,sub(z,1),iz):shift?sub(12,mul(6,Z)):sub(mul(6,z,j),mul(12,t,t)));
  const H=mat((a,b)=>sub(D(a,D(b,s)),sum(k=>mul(C[k][a][b],D(k,s)))));
  const rr=mat((a,b)=>sum(k=>mul(R[a][k],inv[k],R[k][b])));
  const h1=mat((a,b)=>add(mul(4,H[a][b]),mul(-4,s,R[a][b]),a===b?mul(sub(sq(s),mul(4,tr(H))),g[a]):0));
  const h3=mat((a,b)=>add(mul(12,rr[a][b]),mul(-8,s,R[a][b]),a===b?mul(sub(mul(3,s,s),mul(6,tr(rr))),g[a]):0));
  const a=neck?-8:shift?r:0,b=neck?mul(8,r):shift?sub(0.5,mul(2,r)):r;
  const T=mat((i,k)=>add(mul(12,R[i][k]),i===k?mul(-6,s,g[i]):0,mul(a,h1[i][k]),mul(b,h3[i][k])));
  let model;
  if(neck){
    const w=sub(z,1.5),S=oneT;
    const p=mul(3,add(mul(0.875,Z),-1,mul(r,S),mul(t,t,add(mul(3,Z),mul(-2,z),-3))));
    const P=add(mul(7.75,w,w,w),mul(27,w,w),mul(331/16,w),-121/16);
    const B=add(mul(-12,w,w,w),mul(-43,w,w),mul(-32,w),49/4);
    const E=add(P,mul(S,add(B,mul(sub(r,1),add(mul(4,z),1)))));
    model=mat((i,k)=>i===k?mul(96,S,iz,iz,g[i],i===1?p:mul(-1,E)):0);
    const raw=mul(Z,Z,sub(T[1][1],mul(inv[0],T[0][0])));
    const co=[Array(4).fill(0),Array(4).fill(0),Array(4).fill(0)];
    for(let [k,n] of raw){let [l,m,u,v,x,y]=exp(k);if(y)continue;
      check(!u&&!v&&!x&&l>=0&&l<=3&&m%2===0&&m<=4);
      let e=[1];for(let h=0;h<l;h++)e=[...e,0].map((a,i)=>1.5*a+(e[i-1]||0));
      for(let h=0;h<e.length;h++)co[m/2][h]+=n*e[h];
    }
    // raw at r=0 is 96 S N_th; substitute t^2=1-S before dividing.
    for(let k of I)check(co[0][k]+co[1][k]+co[2][k]===0);
    printRow('32 N_th',I.map(k=>(-co[1][k]-2*co[2][k])/3),co[2].map(x=>x/3));
  }else if(!shift){
    const px=mul(3,t,t,add(1,mul(r,t,t))),N=mul(2,z,j,add(1,mul(2,r,t,t)));
    const wave=mul(d,add(mul(-4,r,j),mul(2,add(1,mul(2,r,t,t)),z,iz)));
    model=mat((i,k)=>mul(12,add(i===k?mul(g[i],i===2?px:sub(px,N)):0,i<2&&k<2?wave:0)));
  }else{
    const ell=[c,c,1,0],del=sub(b,mul(3,r));
    const N=add(mul(4,del,Z),mul(12,r)),rho=add(mul(del,Z,Z),mul(-6,r,Z),mul(3,add(mul(4,r),b)));
    model=mat((i,k)=>mul(12,sub(mul(N,ell[i],ell[k]),i===k?mul(rho,g[i]):0)));
    eq(tr(H),mul(-12,Z));
    eq(h1[0][1],add(mul(sub(48,mul(144,Z)),c,c),mul(-96,t,d)));
  }
  for(let i of I)for(let k of I)eq(T[i][k],model[i][k]);
  printRow('mode',mode,'16 components OK');
}
function printRow(...xs){console.log(xs.join(' '))}
[0,1,2].forEach(run);
```

Observed:

```text
32 N_th -77,1586,1236,248 96,-1824,-1664,-384
mode 0 16 components OK
mode 1 16 components OK
mode 2 16 components OK
```

### B. Integer threshold certificate

Assume the monotonicity and signs proved in §3. The common denominator $210\,20!\,(10^{10})^{20}$ clears both the degree-20 exponential polynomial at rational endpoints and the upper tail multiple. Rows are outward-rounded bounds times $10^{12}$ for $A_*$ at the left and right endpoints, then for $r_*$. In the last row the lower quotient uses the smaller exponential, smaller $-P_*$ and $-Q_*$, and larger positive denominator; conversely for the upper.


```js
const n=10n**10n,l=7294867957n,u=l+1n;
const P=[-407,-262,492,248],Q=[368,-352,-1088,-384];
// Return n^3 times polynomial and n^2 times its derivative at x/n.
const val=(a,x)=>a.reduce((s,c,i)=>s+BigInt(c)*x**BigInt(i)*n**BigInt(3-i),0n);
const grad=(a,x)=>val([a[1],2*a[2],3*a[3]],x)/n;
let d=210n*n**20n;for(let j=2n;j<=20n;j++)d*=j;
const interval=x=>{
  let term=d,sum=d;
  for(let j=1n;j<=20n;j++){term=term*(2n*x)/(n*j);sum+=term}
  return [sum,sum+term*16n/210n];
};
const floor=(a,b)=>a<0n?-((-a+b-1n)/b):a/b;
function out(lo,ld,hi,hd){console.log(String(floor(lo*10n**12n,ld)),String(-floor(-hi*10n**12n,hd)))}
for(const x of [l,u]){
  const C=(n+x)*grad(P,x)*n+(n+2n*x)*val(P,x),D=n*(val(Q,x)-(n+x)*grad(Q,x));
  const [v,w]=interval(x),z=d*n**4n;
  out(v*C-d*D,z,w*C-d*D,z);
}
const den=x=>128n*(n+x)*d*n*n;
out(den(u)-interval(l)[0]*val(P,u)-d*val(Q,l),den(u),
    den(l)-interval(u)[1]*val(P,l)-d*val(Q,u),den(l));
```

Observed:

```text
-83600 -83599
2609251 2609252
8450481829344 8450481833516
```

### C. Journal-only numerical check

For the actual even pulse, midpoint sampling on $0<s<1$ suffices for normalized moments. Accumulate five exponentials against $h'^2$, compute the sampled minimum of $m_2$ via the geometric mean and run 34 ternary steps on $[-1/2,1/5]$ for the ratio. Rows: panel count, sampled minimum of $m_2$, candidate offset, candidate threshold and corresponding $\beta/\alpha$. Underflow, quadrature, cancellation and search error are not enclosed. **Samples only.**


```js
for(const panels of [2048,16384]){
  const E=[0,0,0,0,0];
  for(let i=0;i<panels;i++){
    const s=(i+0.5)/panels,u=1/(1-s*s),h=Math.exp(-u),w=(2*s*u*u*h)**2;
    for(let j=-2;j<=2;j++)E[j+2]+=w*Math.exp(2*j*h);
  }
  const m=(Math.sqrt(E[1]*E[3])/E[2]-1)/2;
  const ratio=x=>{
    const C=k=>(Math.exp(2*k*x)*E[2+k]+Math.exp(-2*k*x)*E[2-k])/(2*E[2]);
    return (C(2)-4*C(1)+3)/(4*(C(1)-1));
  };
  let l=-0.5,r=0.2;
  for(let k=0;k<34;k++){
    const a=(2*l+r)/3,b=(l+2*r)/3;
    if(ratio(a)<ratio(b))r=b;else l=a;
  }
  const x=(l+r)/2,t=ratio(x);
  console.log(panels,[m,x,t,1+1/t].map(q=>q.toFixed(6)).join(' '));
}
```

Observed:

```text
2048 0.008114 -0.170256 0.016604 61.225008
16384 0.008114 -0.170256 0.016604 61.225008
```
