# R20 · Independent correctness review 19

<!-- review: correctness 1569533a7ea266130f808df1674cb2448b0904acca76671ea6ceb50a1e96c1cd -->

## Abstract and decision

**Agent mathematical verdict: the three counterexamples pass. Minor wording correction; hold submission.** I hashed the [version 10 manuscript](cauchy-chart-counterexamples.md), 131396 bytes, to the exact SHA-256 above. Negative, absolutely integrable **Einstein-total** averages coexist with residual WEC for the throat ($\alpha<0$, $r=\beta/|\alpha|\ge1$) and shifted wave ($\alpha\ge0$, $\beta>0$, $15\alpha^2\le\beta^2+\alpha\beta$), and residual NEC, not WEC, for the restricted AdS wave ($\alpha=0$, $\beta<0$). The respective spectral witnesses $16r,3/2,3\beta/(4\alpha+2\beta)$ exceed $9/11$; all three also fail the $10^{-2}$ relative scalar-Hessian test. I obtain $8.450481829344<r_*<8.450481833516$ for the throat DEC threshold. The $31/9$ switch reverses the assigned sum, not the geometry or the sign of the field integral. This is not a controlled semiclassical ANEC violation, a state determination or human peer review.

**Separate journal verdict:** the shrinking-loop obstruction in A07l.15l–m passes for locally Lipschitz metrics with smooth isometric embeddings, **not** for arbitrary continuous extensions. It is not in v10 or the formal statements.

1. **R20v10M1 · minor, §5 line 820.** Replace “every complete ray with changing $s$” by “every retained **two-sided complete null line** with changing $s$”. The proof uses both ends. A future-complete achronal ray in (10) need not have constant $\xi$: take $s\ge2$, $\xi=s$, $v=s/2$, $y=0$. Here $U=1$ and it survives even in the globally hyperbolic NEC region $s>1$ (a causally convex half-space). That half-space is not a counterexample to §3.5: it lacks the required entire changing-$s$ line. The distinction also matters in the opposite-end argument in §3.4.
2. **R20v10M2 · optional strengthening, §4.2 lines 501–503.** The shifted wave fails the frame Hessian test **at every event**, without a global-hyperbolicity or line hypothesis. For $y_D\ge1$, $R\ne0$, the displayed transverse component gives $2\beta b_D y_D(3y_D-2)/|2-y_D|\ge2\beta b_D>3/5$ since $3y_D-2\ge|2-y_D|$ and $\beta>3\alpha$. At $y_D=2$ that very component is nonzero. This concerns the stated frame, not all invariant derivative controls. The diamond theorem is still needed for the *two unbounded ends* and for the AdS transition.
3. **R20v10M3 · open release hold, §6.** Reconcile an independent physical-relevance calculation on precisely these bytes. Obtain independent clean replay, resolve the manifest warning and actual dependency/checker provenance, retain missing historical records and source limits, and require an **actual human specialist in quantum field theory on curved spacetime before submission**. No earlier report, comparator status or this review supplies those gates.

## 1. Evidence and notation

Numbering of equations and references 1–13 follows v10. I started with [5](cauchy-chart-counterexamples.review5.md) and [6](cauchy-chart-counterexamples.review6.md), tracked the intervening objections and adverse calculation, then checked [17](cauchy-chart-counterexamples.review17.md) and [18](cauchy-chart-counterexamples.review18.md) against v9 and the v10 changes. I fetched the raw v2–9 texts at the §6 revisions and matched the public blobs of reports 5–18 at [d7af701](https://github.com/benbromhead/alcubierre_metric/tree/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers). SHA-256 prefixes below; v1 `becb7dc8d90a` is **reported**, not recovered here.

| Version · public revision | Manuscript | Reports · hashes |
|---|---|---|
| 2 · 73387c73 | 8d43cbdf2bfc | 3/4 concerns via the v3 audit |
| 3 · a1d557c7 | 31ceb7f62550 | 5/6 b8c73adef09d / 5af7e2dc8f4b |
| 4 · c1b15f5d | 94d748ebf8d8 | 7/8 e1f7b3bd59b4 / f3619a045167 |
| 5 · e0714ad1 | 1593bded85df | 9/10 515d5da8cfb3 / 428f552d12f6 |
| 6 · fd14648b | 5044d0a0b4fa | 11/12 b7a3729fd4f1 / 29ce2ad4ca55 |
| 7 · e640c811 | e5a502844497 | 13/14 4dae21ceeea4 / 0ecd9f4ee094 |
| 8 · 09422c6c | d6c474055ddc | 15/16 d9decd8ae246 / 27f722682c05 |
| 9 · d7af7017 | 20f98017e605 | 17/18 c66c96822437 / d9a370ea7731 |

The read-only original checkout also has v9 `20f98017e6050f8c4167fbe2cd5adf7ac245d7ebd13d50b0cf25efb1795c5403`, not the target revision. Request evidence: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [v9 decision](../../logs/20261231T040002Z.md#cauchy-chart-review) `06c3ac145c95`, [later checks](../../logs/20261231T050002Z.md#cauchy-charts-and-crossings) `d9fafd021627`, [ledger](../../logs/20261231T120002Z.md#L106) `9901eda24a3e`, [scope](../../logs/20261231T160003Z.md#L172) `530e4d5e01b7`. None is a substitute for the equations.

| Symbol | Single meaning here |
|---|---|
| $G,Q,D$ | Einstein total, prescribed correction, residual $G-Q$ |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | (17) scalar assignment, gravitational term on right, residual plus scalar assignment |
| $A,r,w,Z,S$ | $-\alpha,\beta/A,\log\cosh(\mu x),3/2+w,e^{-2w}$ on the throat |
| $q_A,Q_q,\mathcal M_q$ | $a_q/A$, assigned field (20), $D+Q_q$ |
| $z_b,g_b,B_b,k_b$ | $2Z$ and scaled throat magnitudes in §6 below |
| $Z_D,b_D,y_D,J_D$ | $U^2,\kappa^2,Z_D/b_D,\tanh\chi\,h''$ on (12) |
| $M_c,B_c,C_c;M_t,J_t,C_t$ | cap branch and throat half-crossing moments, respectively |
| $R_L,E_L,L_0$ | first loop level of $U$, static geodesic energy, limiting generator in §5 |

## 2. Dispositions on these bytes

| Requests (R20 prefix implicit) | Decision |
|---|---|
| v9M1, v9P3 | **Open** per M3. V9 had a pair; neither role transfers. |
| v9M2 | Incorporated correctly, abstract and §3.4. Timelike incompleteness is proved, not simply left undecided. |
| v9M3, v9E1 | Properly **separate**. Keep $q_A$ for the sum and $q_A/r$ for the field, one contact radius but two leaves, and distinct pointwise, floor and average tests. At $q_A=-1$ the compensator is zero, passing all four. See §§4, 6. |
| v9P1, v9E2 | Pass §4.4 (20): headings now distinguish neck value and crossing **integrals**; field tail added. Two local reversals independently checked below, not claimed as a formal result. |
| v9P2 | Pass §§1, 4.2, 4.4: author’s allocation, [13] after (2.11), amplitude benchmark from flat FRW, not [6]. |
| v9E3 | Keep Jacobi comparison separate; use the corrected $+d u^2$ in the squared equation, not the comma in the earlier entry. No shooting accuracy or continuous-inextendibility inference. |
| v9E4, R22v7E1, R24v7E6 | The [two thresholds](../../logs/20261231T050002Z.md#separating-two-average-thresholds) are an analytic comparison, not a cap extension or an independent matter-sign theorem. Use outer boxes, not nearest-rounded baseline sums. |
| M2/P4, v2M2/P2, v3M2/P3, v5M1, v8E3, S08e/S10e | Local pass: one key, numerical abstract, numbered references, $z_P,z,t,\tau_F,\xi_{\rm int}$ separated; generator parameter is not a null covector. Thin space avoids the old Markdown link. Source review, not two-renderer or series-wide sign-off. |
| M3/P3, v3M1, v4M3/a, v5M2, R2–3, S10b | Pass §§4.2–3; relative Hessian, frame, zeros and cutoff separated from spectrum and absolute bounds. See M2. |
| M4/P5, v4P3/a/b, v6P1, v7M2 geometry, v8E4, R4/R6/R11b/R16c, S01b/S02a | Pass §§2–3.5 as two-ended statements; M1 for §5. Not a proof about a spatial hemisphere, an arbitrary new profile or a glued region. |
| P2/E1, v2M1/P1/P2.1, v3P1/P2, v5P1, v8P1, R5/R11a, S02b/S03c,d | Pass §§4–5 under the stated prescription, including scalar limits, finite action, vector weights and wall comparison. No Maxwell realization or general matter exclusion. |
| v3M3, v4P2b, v5P2/P2.1 | Pass §§4.1, 4.4 including threshold equality, corrected (19), vacuum bound and independent traceless mode. Reject report 8’s linear coefficients. |
| v4M3b, v4P2/a, v6M2, v7M2 stress, v7P1/P2, v7E2/E3, C13.1–4, v8E1/E2 | Pass (17a)–(19), direction versus tangent, exceptional $Q$ sign, clock versus observer, band and weighted test. Keep numerical shooting and any off-strip trapping estimate outside this verdict. |
| M1/P1, v3P3, v4M1, v8P2, R14a–c, R19a/a.1/b, S08a–d | Pass §5 conditional I versus global II, `Om` versus `Qf` and full-slice comparison. No $f$-only generalization or sharp universal ceiling. |
| v4P1, v7E1, v8E5, R7/R9, S02c/d, S10a/c | Keep as non-Friedmann evidence for Track B; no WEC priority over analytic A02, propulsion inference or general optimization. G3 is FRW, the product a different geometry; P05 separate. |
| v3M4, v4M2/P4, v5P3, v6M1/P2, v7M1/P3, v8M1/P3, R1/R8/R11c, S11–12 | Public inputs and S12b local reduction supplied; release **open**. No closure by transfer of other papers’ R10–19, S01–05, S08, S10 actions, in particular sphere, stability, other CAS, optimization, radiation and historical claims. |

## 3. Reduction and end attacks

* **Throat.** The cross symbols give $\mathrm{Ric}^x{}_x=-3b''/b$ and slice entry $-b''/b-2X$, so the difference is $-2Y$, not its opposite. The mixed Hessian entries differ by $R''-KR'$. Squaring before taking the trace gives $H^{(3)x}{}_x=3X^2$ and difference $-4XY$. I get (3) and $p'=-3K(E+p)$; using this identity only away from the turn and then continuity recovers (4). The $B\ge0$ lower polynomial uses $199/4-19w-12w^2>43$ through $.28$; the $B<0$ branch needs the reversed exponential inequality. The off-neck DEC derivative divided by $w^2$ increases (negative degrees have negative coefficients, positive degrees positive); the equality case is admissible. The pressure is quadratic versus cubic density in the normalized tail, defeating SEC for each fixed $r$.
* **Planar versus global.** The product relation $d\lambda=b^2d\lambda_\Pi$ matters: nonzero planar momentum gives finite past product length and bounded $\zeta$, so no large-$b$ rescue. Both normal signs with zero planar momentum survive. On the hyperboloid the de Sitter projection is complete; $b\ge b(0)>0$ bounds normal speed and accumulated fiber parameter on finite affine intervals for *all* causal types. The exterior Minkowski image makes every null image achronal. Angular compactness and bounded normal conformal speed give GH; [12, Theorem 1] now applies, not in the planar patch. The extra constant-normal lines have zero contractions, not negative integrals. The selected affine crossing scales by $|p_\zeta|$ even when the integration limits reverse.
* **Lens.** The cap derivative at fixed $d$ is $-4d a_c/[m_c(2d+a_c)^2]$ and $C_d=2j a_c/[m_c(2d+a_c)^2]$, giving exactly the inequality in §3.1. At $d=0$ the other denominator factors are regular. The cap differences control both clearances via the log ratio; finite variations of $s,v$ bound transverse variation by Cauchy–Schwarz. The image is proper open, not a proper map. Bounded $v$ forces an entire flat null line to fixed transverse position; the opposite cap limits force $v=0$. This is a sheet, not an open family of events. A constant-$s$ vertical ray exits regularly. A timelike path cannot reach both infinite $s$ tails with strictly increasing $v$; the other tail has finite proper length by the positive floor on $U$.
* **AdS.** In the mixed Ricci operator, the transverse projector and $\partial_v\otimes ds$ annihilate each other and the latter squares to zero. The derivative of the mixed polynomial at the triple eigenvalue gives the dust coefficient, its divided difference gives the transverse one. This yields (11), including $-4\beta h''B_0''$. Inside the linear side $D=3g/(2L^2)$, negative density, not negative NEC. At $s=0$, $\xi>\log2$ the dust contraction is strictly negative even past the flat join. Static SEC fails near $\xi_*$ since $B_0''/B_0'^2$ diverges. A cap crossing need not lose NEC; the stated larger domain lacks compact diamonds. At the negative transverse end the displayed ray has $t=s,z=0$, so $W'=(Y_0^2-s^2)/Y_0$ stays finite. The hyperboloid continuation is local, not a sign or achronality proof beyond it.
* **Shift.** Raising $\ell^2$ gives a rank-one operator whose square is $Z_D$ times itself, orthogonal to the null nilpotent. The trace gives $R=12b_D-6Z_D$; I get $\Box R=-12b_DZ_D$ and dust coefficient $2J_D[1-(4\alpha+2\beta)b_D]$ in $D$. The square completion (15) includes the boundary and gives a negative attained vertex just below the stated positive-$\alpha$ threshold on the indicated interval. The rank-one Schouten reduction fails when $J_D\ne0$. The two algebraic factors in §4.2, not a single effective Newton coupling, survive. At both ends $\int U^{-2}ds$ is finite on a tilted $\xi=s$ line and $R$ diverges. A first exit on a finite broken-null chain in a connected $C^2$ extension would have finite scalar curvature; the inverse-function argument uses a $C^1$ connection and signed null steps. Independently, at $s=t>1$ the outgoing timelike branch costs $\sim4e^{-2\xi}d\xi/(\mathcal E_g\kappa^2)$, so [12, Theorem 1] cannot be used there.
* **Cuts.** Openness and closedness of the interpolating-path parameter set use an existing *internal* route and one compact intrinsic diamond. No ambient causal convexity is assumed for arbitrary endpoints. The two null steps buy actual static transverse intervals of half-width $\sqrt{a_w\varepsilon_w}$. The AdS NEC failure set has interior $|s|<3^{-1/4},\xi>\log2$; an open sign cut excludes its closure. Positive spare $v$ between two retained lines buys a detour to a forbidden central point at cost $O(1/a_w)$ even for different slopes. Upper and lower chronological neighbors give local plane support only. The source-shadow cut realizes the bounds because source displacements are bounded for converging causal endpoints; the central connected width is $3^{1/4}(\log2)^2$, not proper distance. On every qualifying cut the static AdS join gives $R_{\varrho\varrho}/R\sim(\xi_*-\xi)^{-4}$ while the linear side supplies the spectral failure. Constant $R$ on the admitted pulse misses the varying null block. The shifted static tails force both curvature ends, even on cuts lacking the particular escape ray.

## 4. Stress, scales and comparisons

In NEC/WEC/DEC/SEC order, **global** $G,Q$ are 0000 in all three original geometries (negative total somewhere and residual NEC), and these violations persist in the indicated enlargements. The throat residual is 11[threshold]0, the AdS residual 1000 in the lens and 0000 in the full domain, shifted residual 1100. In (17) the throat field/finite/sum give 0000/0000/1000; shifted gives 0000 for all three. The negative-$\beta$ field split is **unavailable**, not 0000. The product residual is 1101 under the separate analytic construction. Signs of unspecified independent quantum matter remain unknown.

* Removing positive dust by an orthogonal boost limit in (17a) is legitimate for **closed** cones; it does not assume a timelike eigenvector. In the dust-free limit DEC and SEC compare $A_\circ$ with $2\rho_\circ$ in opposite directions after NEC. Substitution at the model cutoff gives residual polynomial $(25a_D^2+7a_D-2)/d_D$, hence the common SEC threshold. The model DEC endpoint precedes $6/5$, below the other four. The finite tensor has negative transverse coefficient everywhere and precludes six-way NEC. The tangent test uses $P_n=h'^2$, not an arbitrarily chosen zero-slope direction. At $s_c$ all three of $G,Q_{\rm vac},\mathcal M$ are positive; either the center or the inner edge makes all three negative. At $\alpha=0,\xi=-h(s_c)$ the model alone has the exceptional nonpositive sign.
* The affine Hessian is a boundary term only in the appropriate unweighted integral. I recover (18) from $-2(R+UR_U)U_s^2$ and the vacuum kernel $2z_h^2-2z_h-1$ by subtracting $D$. The variance lower bound in §4.4 exceeds $1/160$ even using $e<11/4$ and the stated loose bounds; with $\vartheta_c<7/200$ the positive second derivative proves uniqueness **at threshold**. At $\beta=4\alpha$ the band gives opposite vacuum and sum signs with positive linewise floor. Division gives a further *negative* squared-log-derivative term, not a change of clock. Incident normalization divides once by $U_{\rm in}(1+m_y^2)/2$; the returned frequency is a comparison in an observer field.
* On the throat $H^{(3)}_{kk}=2XG_{kk}$; replacing the decreasing factor by its value at $Z=2$ gives an **upper** bound on both sides of the zero, yielding $-\beta\mu^4/8$. The sum has positive crossing but negative waist density and fails tail SEC. A nonzero traceless normal pressure proportional to $b^{-4}$ dominates both residual tails: positive subtraction loses NEC, negative subtraction tends to pressure/density three and loses DEC. This is not the finite-action shift.
* The canonical inverse source for the throat has a finite field gap exponentially smaller than the $1/w$ correction to its second potential derivative: $C^2$, not $C^3$, at the ends. For (12) the canonically normalized physical potential tends as $-\pi G_{\rm N}\Phi^4/(2\delta)$; no lower bound. For (10) tangential null squares force a normal gradient locally, and the constant flat-tail Cauchy data imply local uniqueness for a smooth single canonical potential. These are minimal-coupling tests of $D$ only. Restricting the flat vacuum to causally convex images and using the full-slice orientation avoids the reversed planar time. Weight one for the field and the volume factor four give weight three for each test. This does not itself fix a local stress prescription.
* With $\ell_P^2=G_{\rm N}$ and conversion by $8\pi G_{\rm N}$, the Euler weights are $(1,11,62)$, the box weights $(1,6,12)$ or $(1,6,-18)$ in units $\ell_P^2/(360\pi)$. The half-action coefficient changes $\alpha$ by $-48\pi\ell_P^2\alpha_0$. Thus the $-18\to+12$ compensation **increases** $\alpha_0$ by $n_1/(576\pi^2)$. At $r=31/9$ the two sums have neck entries $-45/32,185/96$; finite term 1111 then 0000, assigned field 0000 both, sum 0000 then 1000. Both absolute waist curvature tests below one need $n_1>320\pi$ or for the scalar tuning $n_0>5760\pi r$. Neither changes $32r/3$ in the derivative test. At $\alpha/\beta=0,1/4$ the shifted central scalars in Planck units are $1080\pi/n_0,720\pi/n_0$; neither end is uniformly controlled. Negative $\beta$ is inaccessible to these counts.

At [d7af701](https://github.com/benbromhead/alcubierre_metric/tree/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers) I checked R11 `9cdd61fdbdec` §§7.3–5, R19 `e5e22e0da114` §2 and §5.4, R22 `44d653667550` §§5.1, 5.3–4, R23 `dc0da7d800c5` §3.3 and R24 `5d399b55bdae` §§4.2–3, 7.1. The R11 optimized width uses a moving barrier, not the AdS rectangle. Its $-18$ mean crosses by the derivative and covariance bounds, not bisection; $+12$ makes the sum negative there. The tilted events differ in central $v$; control along bounded-initial-boost causal paths is not control on repeated loops or the sharp shadow cut. R19 I only needs signs where $Y_F>0$; II needs global NEC and $\beta+9\alpha\le0$. $H=-\tau_F^3$ gives $N_0(0)=-12$ despite I; the constant negative $H$ example separates `Om` and `Qf`. The direct Riccati inequality uses the full flat slices and two affine ends. A08a `33e7cb84a8ed` needs the cap or $\beta\ge0,F_{\rm flat}>0$, A07d `2a686e0c53ab` strict calibration and both limits. A01 `dcdfcf3be5ab` drops Cauchy time, A03 `8434816b555f` keeps both factors positive at 10–28, A04 `f373b894fdec` uses $\Lambda=-3\beta/\alpha^2$.

For R23, $u_P=C_Pv_P(1-v_P)$ gives divergence independently at each end and integral $-2C_P^2/3$. The shifted Schouten trace is $3-8e_2$; positive trace plus WEC gives SEC, while the transverse pressure exceeds limiting density. The vertex proof must control $\mu_P\|\Lambda_P\|$ and the reflected factor’s first-order positive term uniformly over boosts before absorbing the quadratic Schur loss. Narrowing the diamonds and the spatial projection argument are essential. I checked this structure and the midpoint amplitude $>11$, not a fresh machine enclosure of all vertex remainders. No recut of the fixed AdS profile retaining the line can substitute: it sees negative density or fails NEC.

R22 has $b^2R=-2409/800$ at its active stationary radius versus $-3$ here; the spacelike simple eigendirection fixes the leaves and their intrinsic radius. This rules out even a neck identification. Branch contributions require the absolute radial Jacobian and vanishing endpoint derivatives; $C_c>B_c>M_c>0$ gives field negative, sum positive for $0\le q_A\le r$. At $8.5$ the cited cap margins differ with curvature. **No** extension, four-dimensional matter realization or transfer of such signs follows from R22’s all-null-data root.

For E1 the field contact uses $q_A/r$, sum contact $q_A$, loss of positive floor $q_A=-23/32$; zero compensator at $-1$. The two derivative numerators have negative constants and positive higher powers after the positive clearing in the journal. My direct computation below checks their sign brackets and shows failure at $w=.065$ for $(-1,159)$ weights, $q_A=-76/795$, while $76/719<.106$ puts the cap on the passing side of its own test. For E4 the outer boxes in the later journal imply $.353B_c-M_c>.000893$ and $.353J_t-M_t<-.000108$ at $q_A=-.647$. Two Dirac fields plus a vector give $(-6,84)$ and $r=9.058$, above both DEC bounds. With at most two counts the least negative-weight magnitude ratio is $12/73$; below Euler weight 75 it is at least $6/74$. Neither suffices. Thirteen scalars and a vector give $(-5,75)$, a different optimum. These implications use the journal’s loose boxes and R22’s analytic estimates, not a fresh certification of its entire switch subdivision. The $1.714$ field comparison is algebraic, outside the listed free fields.

## 5. Journal-only attack: the shrinking loop

I separately hashed the [20:00 entry](../../logs/20261231T200004Z.md#L7-L32) from the first `**A07l.15l–m` through the period in `matter state.` inclusive: 5544 bytes, SHA-256 `80b96f47eaea2e04132d5bda77c86e6cdba29e03a61787aa651aa800a7ec1b41`. No trailing newline. **Analytic only.**

1. **Endpoint selection.** Use [12, Theorem 2], not the converse of Theorem 1. In a small extension chart with timelike time differential, finite endpoint time variation controls Euclidean length and hence proper time. The image metric is smooth on the open image, so a local Lipschitz bound really does bound its classical coordinate derivatives there. No connection is evaluated on the boundary.
2. **Every possible timelike endpoint.** With $k_s=U^{-2}\dot s\ne0$, $y_s$ constant, $\xi_{ss}=U_\xi/(k_s^2 U^3)$ is bounded. The norm gives $2v_s=\xi_s^2+y_s^2+1/(k_s^2U^2)$. Finite $s$ would give a finite interior position and velocity, contradiction. On a static tail the translation momentum is timelike; the constant rest transformation cannot bring a translation of size $O(R_L^{-1})$ back into the pulse. Outside a large compact interval the radial speed cannot vanish, so an escaping endpoint approaches a single end. Orient outward and reverse time if necessary.
3. **Transport.** Write $B_L=E_LU$, $P_L^2=B_L^2-1$, $a_L=\tanh x$. The static plane is totally geodesic; its oriented unit normal to the velocity within that plane is parallel. For a unit translated direction $Y$, $\nabla_{\partial_y}e_x=-a_L Y$, $\nabla_{\partial_y}Y=a_L e_x$, $\nabla_{\partial_y}e_t=0$. Consequently the columns in the entry are correct; in particular $e_x=-P_LT+B_LN$. An independent check is $D_L^3=-a_L^2D_L$ for the translation matrix. Exponentiating is a rotation in the unboosted pair, but conjugating by the growing boost **before** taking the limit is essential. The geodesic sides have constant transport components and the two translations have opposite orientation, giving $\exp(2cE_LL_0)\exp(-cE_LL_0)=\exp(cE_LL_0)$. Since $L_0^2Y=0$, $Y$ changes by $cE_L(N-T)\ne0$. This is bounded, nonidentity holonomy.
4. **Escape from the chart is the real loophole.** The original geodesic has finite coordinate length, so its parallel frame and inverse are uniformly bounded there. Stop each loop on first exit from a fixed interior ball or on reaching a fixed small coordinate length. On any stopped prefix, $\int\|D_{\rm path}\|=O(1)$ and $\int\|\Gamma(\dot\gamma)\|$ is bounded by the stopping rule. Grönwall bounds the moving frame. The tangent-component lengths of both translations and both geodesic pieces are $O(R_L^{-2})$ because $P_L\asymp U$ and the radial span is bounded. Thus the actual coordinate length of the prefix is that small, excluding either stop for large $R_L$. The transport map in coordinates is now $I+O(R_L^{-2})$, and bounded base conjugation cannot give the nonidentity limit. No causal trapping of the spacelike edges was presumed. This step fails for merely continuous metrics.
5. **E3 check, independent of the loop contradiction.** For $u_J=\tanh|\xi|$ and remaining parameter $\Delta$, $(du_J/d\Delta)^2=\kappa^2[(E_L\kappa)^2-d+d u_J^2]$ with $d=0,1$. Thus $U^2\sim1/(2E_L\Delta)$ and the two transverse solutions per direction are $U^{-1},U^{-1}\int U^2d\Delta$, both vanishing, the second with a logarithm. The timelike longitudinal tidal eigenvalue after subtracting the transverse pair is $-\kappa^2$. This supports collapse, not continuous inextendibility. The escape, the Jacobi calculation and the shrinking-loop test have different logical roles.

## 6. Independent runnable calculations

I executed the following self-contained blocks in isolated Bun JavaScript evaluation. Commands below reproduce the inputs; no repository, manuscript, journal or prior-review code was executed. Neither computation is a Lean check.

**Exact check of (19), (20), the DEC bracket and journal E1/E2.** Fix length unit $\mu^{-1}$, so $A=8$. With $z_b=2Z$, $R=-12S(z_b-2)/z_b^2$, hence $R_w=24S(z_b^2-z_b-4)/z_b^3$, $R_{ww}=-48S(z_b^3-6z_b-12)/z_b^4$. From the normal-minus-slice difference of $-AH^{(1)}/6$ I obtain

$$B_b=-\frac{32Z^4}{3S}\left[(1-S)R_{ww}+\left(S-\frac{1-S}{Z}\right)R_w+2RY\right]=P_b+SH_b.$$

Here $P_b=32(z_b^3+z_b^2-7z_b-16)$, $H_b=16(-3z_b^3+z_b^2+18z_b+24)$, $g_b=z_b^2(z_b+2)$, $k_b=64(z_b+2)S$. This gives $32N_{\rm th}=B_b-g_b$ with linear coefficients $1586,-1824$. The five sign columns are $B_b-g_b$, the derivatives of $B_b/g_b$ and $B_b/k_b$, $6B_b-31k_b$ and $719B_b-795g_b$. In the fourth column, after multiplying by $e^{2w}$ the series starts $-9536-5312w+17280w^2$ and all higher coefficients are positive (the linear term of $P_b$ alone dominates its negative constant there; check cubic against $H_b$). Divide by $w>0$ for strict increase, hence the single positive root, visited **twice**. In the DEC part I use the polynomials obtained by differentiating the pressure via $3(\widehat E-\widehat p)=(2Z-2)\widehat p-Z\partial_w\widehat p$. The last two integers enclose $10^{12}r_*$ using the opposite endpoints for the negative increasing $P_*$ and negative decreasing $Q_*$. The exponential Taylor tail is less than term 28 times $1.46/(29-1.46)<1/16$; both endpoints are checked for each affine sign test.

```sh
bun - <<'JS'
{
const D=10n**12n, A=D*D, C=D*A
function exp2(w){
 let n=1n,d=1n,p=1n
 for(let j=1n;j<=28n;j++){p*=2n*w;d*=j*D;n=n*j*D+p}
 return [n,n+p/16n+1n,d]
}
const sign=x=>x>0n?'+':x<0n?'-':'0'
for(const w of [0n,38389302813n,38389302814n,65000000000n,65416236650n,65416236651n,512418496000n,512418496100n]){
 const z=3n*D+2n*w, u=z*z, v=u*z
 const g=u*(z+2n*D), k=64n*(z+2n*D)*A
 const P=32n*(v+u*D-7n*z*A-16n*C),H=16n*(-3n*v+u*D+18n*z*A+24n*C)
 const gd=2n*(3n*u+4n*z*D)*D,kd=128n*C
 const Pd=64n*(3n*u+2n*z*D-7n*A)*D,Hd=32n*(-9n*u+2n*z*D+18n*A)*D
 const [n,m,d]=exp2(w)
 const [l,h]=[n,m].map(t=>{
  const B=P*t+H*d, Bp=Pd*t+(Hd-2n*H)*d
  return [B-g*t,Bp*g-B*gd,Bp*k+B*(2n*k-kd),6n*B-31n*k*d,719n*B-795n*g*t]
 })
 console.log(String(w),l.map((x,i)=>sign(x)===sign(h[i])?sign(x):'?').join(''))
}
const [a,b]=[729486795700n,729486795800n]
function dec(w){
 const [n,m,d]=exp2(w), f=(...cs)=>cs.reduce((u,c,j)=>u*w+BigInt(c)*D**BigInt(j),0n)
 const P=f(248,492,-262,-407),Q=f(-384,-1088,-352,368)
 const L=f(496,1976,1696,-354,-669),J=D*f(768,2240,2176,720)
 console.log(String(w),sign(n*L-J*d),sign(m*L-J*d))
 return {n,m,d,P,Q}
}
const l=dec(a),h=dec(b)
function bound(x,p,q,w){return D+(-x*p-q)/(128n*(D+w)*D*l.d)}
console.log(String(bound(l.n,h.P,l.Q*l.d,b)),String(1n+bound(h.m,l.P,h.Q*l.d,a)))
}
JS
```

Observed:

```text
0 +---+
38389302813 +---+
38389302814 +-+-+
65000000000 +-+--
65416236650 +-+--
65416236651 +++--
512418496000 +++-+
512418496100 +++++
729486795700 - -
729486795800 + +
8450481829344 8450481833516
```

**E4 diagnostic only.** Independent baseline sums in order $M_c,B_c,C_c,M_t,J_t,C_t$. First three use the zero-switch outgoing cap with $w=t^2$, $0\le t\le4$, last three use $y=\tanh(\mu x)\in[0,1]$. Opposing endpoint factors account for $f=(1-e^{-aw})/(aw)$ decreasing. These are nearest-rounded binary floating computations, **not** directed enclosures, not the cap tail or a proof uniform in the switch.

```sh
bun - <<'JS'
{
const N=65536
function node(i){
 const y=i/N,w=16*y*y,z=1.5+w,b=20-w,a=2+1/(20*b),d=2+1/b**2,S=Math.exp(-a*w)
 return {z,a,d,S,f:i?-Math.expm1(-a*w)/(a*w):1}
}
for(const lower of [true,false]){
 let M=0,B=0,C=0,m=0,J=0,c=0
 for(let i=0;i<N;i++){
  const l=node(i+!lower),h=node(i+lower)
  const t=(2+l.z*l.d)*h.S/(h.z**3*Math.sqrt(h.a*l.f))
  M+=t; B+=t*8*(l.z*l.d-2)*h.S/h.z**2; C+=t*16*h.S/h.z**2
  const y=(i+lower)/N,s=1-y*y
  if(s){const z=1.5-.5*Math.log(s);m+=(z+1)/(4*z**3);J+=4*(z*z-1)*s/z**5;c+=4*(z+1)*s/z**5}
 }
 console.log([4*M,4*B,4*C,m,J,c].map(x=>(x/N).toFixed(9)).join(' '))
}
}
JS
```

Observed:

```text
0.543861419 1.544375917 2.642682035 0.136004138 0.384955338 0.660882054
0.543960891 1.544833950 2.643261747 0.136006963 0.384965384 0.660902148
```

## 7. Proof scope and access

I fetched the public files at [d7af701](https://github.com/benbromhead/alcubierre_metric/tree/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/proofs), matched **113 file blobs** across the twelve projects below by hash of the framed bytes, and compared all manifest input hashes, receipt hashes for challenge and solution, configurations, toolchains and pins. The four SHA-256 pairs printed in v10 §6 match in full. [7e939fc](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs) matches all 36 chart files; [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) and [09422c6](https://github.com/benbromhead/alcubierre_metric/tree/09422c6ca6397c0f983e9f381effc772b9cb1c61/research/proofs) match these and the ancillary packages. Of those 36, [8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) differs only in three non-FRW receipt files; [7fb3248](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs) matches all 36. This is evidence of backfill, not a chronological public record of individual proof attempts.

For the first five I also compared read-only `proof_status`: intact locks, proved submissions, accepted plain/paranoid with exit zero and matching solution SHA-256. UTC creation → submission → plain/paranoid finish (fractional seconds dropped), first four 12 December 2026, fifth 13 December:

| Project | Challenge / Main SHA-256 prefixes | Times and IDs |
|---|---|---|
| anec-m2gh-wedge | 2387a736db02 / 4e6f1ddd360e | 07:35:28 → 198 07:36:07 → 164 07:37:48 / 184 09:33:59 |
| anec-corner-nec-gh | 14219635c5a5 / 9a5b4b525536 | 07:44:59 → 200 07:46:00 → 166 07:48:20 / 185 09:38:15 |
| anec-m2gh-wec-gap | ce41afa25f19 / ca9d8488a2b1 | 08:19:15 → 201 08:19:46 → 170 08:21:20 / 171 08:27:17 |
| anec-m2gh-dswave | 085230d891ef / cf13a5464fc9 | 08:36:30 → 207 08:37:44 → 176 08:39:33 / 186 09:43:14 |
| anec-corner-cert | 621531f0e5a3 / b4eb2041eccf | 02:43:31 → 362 02:43:58 → 352 02:45:15 / 355 02:52:01 |

Additional public pairs, also marked accepted exit zero: `anec-corner-plane` 234/248, `anec-corner-sym` 250/257, `anec-corner-interface` 266/267, `anec-wedge-bag` 188/190, `anec-wgh-full` 139/140, `anec-wgh-mirror` 374/376, `anec-frw-rigidity-kernels` 150/152. Plane, symmetric and interface are inequality, endpoint and conditional algebra tests, not spacetime WEC. `CornerCert.corner_cert` lines 31–57 gives scalar polynomials, an interval integral and failure of reciprocal-square integrability on the whole interval; not separate ends or a chart theorem. The bag’s `A_complete` quantifies over every nonzero null initial datum, not `A_gh`. Neither small-amplitude root supplies slow variation.

Common `Challenge` 1–221 checked: ordered curvature and Hessian contractions, whole-axis affine equation and nonzero null velocity, AC timelike exclusion, smooth symmetric conserved total and residual, componentwise field equation, integrability of **total** `along`, single positive conformal pullback without surjectivity. Causal WEC at 225–237, `CauchyTime` with both endpoint limits under a.e. positive time velocity (247–265; corner 242–260). Wedge `Main` 1149, 1387, 1623–27, 1724, 2451 swaps the density role with the sign-reversed open pressure. Corner/shift `φW` 2357/2407, `ΓW_anec` 3352/3402; corner `Pw` 3536–44 yields (10). Shift 3852–61 has `LD` multiplying **flat** $\eta$, hence $-\rho_D/Z_D$; 4446 onward uses the same axis for both negations. Wedge and G3 state WEC negations only, corner NEC only. G3 `Main` 2078–93 has $\beta=0$ zero first endpoint coefficient, excludes $\beta=-\alpha$. No chart root asserts global completion, a state or the analytic bounds.

Lean `leanprover/lean4:v4.35.0`, Mathlib `inputRev` v4.35.0, resolved/Lake/export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; all eight transitives match [the resolved Mathlib manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json). `Challenge` versus `Main`, one named theorem per configuration, nanoda on, only `Classical.choice`, `Quot.sound`, `propext`. Chart records list nanoda and lean-default, plus leanchecker-paranoid, lean4lean, con-leche, con-ron in paranoid mode. Challenge holes are not submitted solutions. Static inspection of §6.1 finds the full connection, Ricci, trace Hessian, mixed residual and divergence tests and join substitutions with constant clearing factors $4,2,2b_D$; not a proof of global signs or a rerun here. [Historical warning](../proofs.md#L48-L51), binary/cache contents and pre-backfill drafts or attempts remain internal-only where retained, otherwise unavailable and **not publicly replayable**. No comparator or manuscript code run.

## 8. Primary passages and limits

I opened the following full texts at the cited passages; this is an overlap and convention check, not a priority claim.

1. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3#page=5), pp. 5, 7, 8–11 (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): slice conservation, traceless pressure three times density, regularity at a zero of the radius, not the positive waist. The negative-constant cutoff discussion omits the anomaly. Double Majoranas for a Dirac; $-18$ in (3.8), not (3.9).
2. [Mehdizadeh–Ziaie–Lobo](https://arxiv.org/pdf/2509.04049v2#page=3), p. 3 (5): static spherical areal radius, not a Lorentzian de Sitter fiber.
3. [Ayón-Beato–Hassaïne](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16)–(20): metric uses $-Fdu^2$, so $F=-2C_0''Y_0$; their cosmological and nonminimal equations are not (1).
4. [Urban–Olum](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 4, 7–8, 10 (5)–(7), (28)–(38), §V: $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$. Use the mixed transformation before dropping derivatives; their localized example and excited-state assumptions are distinct, without self-consistency.
5. [Carlson et al.](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5), (2.7)–(2.15): $+3H^4=-H^{(3)}_{tt}$ here; flat RW vacuum density, half-action and positive stress-side finite term, not a state theorem here.
6. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 (1), Condition 1 through Lemma 1: printed strict sign, complete achronal **self-consistent** regime well below Planck curvature; not the numerical cap in R20.
7. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), pp. 9–11 after (2.9), (2.10)–(2.13): perturbative iteration and branch selection, unlike inverse-scale curvature in the fixed-ratio limit.
8. [Bachelot](https://arxiv.org/pdf/1601.03682v3#page=30), pp. 30–31 (VII.2)–(VII.7): opposite signature, $R=0$, reversed Einstein expression. Recomputed $G_{kk}=-4a_H^2/b_H^6$; $1+2\beta X\to1$ defeats residual NEC in that tail.
9. [Pinamonti](https://arxiv.org/pdf/0806.0803v2#page=6), pp. 3–4 Definitions 1.1–1.2 and CLoc, pp. 6–9 (1)–(3), Lemmas 2.1–2.4: oriented conformal embedding, intertwiner, propagator and microlocal condition. Use causal convexity separately for restriction, not the stress law by inference.
10. [Chamblin–Gibbons](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2 (2.1)–(2.4), (3.1)–(3.2): $-du\,dv$ requires $v=2V_w$; in four dimensions their homogeneous operator here gives $-4Z_DJ_D$, generally nonzero.
11. [Bernal–Sánchez](https://arxiv.org/pdf/gr-qc/0401112#page=2), p. 2 Theorem 1.1: smooth splitting **after** GH, not identification of spatial topology.
12. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4#page=1), pp. 1–2 Theorems 1–2, p. 4 spacetime conventions: distinguish timelike completeness obstruction from boundary-geodesic existence.
13. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–8 (2.3)–(2.9), immediately after (2.11): scheme-dependent vector box, fixed Euler weight; either allocation permitted, they choose matter.
14. [Sbierski](https://arxiv.org/pdf/2007.12049#page=8), pp. 8–11 Definition 2.1, Proposition 2.11, Lemma 2.13, p. 13 Theorem 3.7: smooth embedding and local transport estimates; the cosmological particle-horizon result is not the spacelike-end application. The stopped-prefix proof above uses bounded inverse as well as bounded first derivatives inside the smooth image.
15. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2#page=4), p. 4 Theorem 1.6(i), p. 16 (4.7), p. 20 proof: null completeness, line and dimension-dependent weighted conditions; v10’s direct inequality does not assume weighted completeness from positivity.

**Unchecked:** DOI access to [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [correction](https://doi.org/10.1103/PhysRevD.28.2695.2) and [published Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339) returned 403 here; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) yielded a redirect page, not equations. No radiation-sign, nonunit-lapse, historical priority or branch inference from these gaps. S11 and M3 remain open.
