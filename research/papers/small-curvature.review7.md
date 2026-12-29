<!-- review: physics 9ec42c65e46e51008f327f719444a80cdfe88b2a48da01e4344e8438a8c32892 -->
# A02 / R11 · v4 · Independent physical-relevance review

**Agent verdict: retain the exact local-law result; HOLD external submission.** [Draft](small-curvature.md) SHA-256 `9ec42c65e46e51008f327f719444a80cdfe88b2a48da01e4344e8438a8c32892`. This is neither peer review nor a clean comparator replay. No fatal physics objection to the theorem as delimited. No approval of a semiclassical counterexample, novelty claim or transfer of later results.

## Abstract

For $a<0$, $d=b/|a|>3/4$ the interesting conjunction is a small scalar and real Ricci spectrum, residual NEC **in every direction**, a Cauchy chart and negative **Einstein total** on a complete achronal generator. The scalar plus dust reconstruction is credible for the residual, not for the local anomaly. At $c=.01$ I obtain amplitudes $.002264617,.001314292$ and sector infima $.99666667,.99806264$ for $d=1,31/9$. The observer samples are **negative**, about $-74.87/N_s,-2.414/N_v$ in Planck curvature units. Relative derivatives do not become small. At $d=31/6-10^{-4}$, $\varepsilon=.0008$, my direct Ricci-row quadrature puts the shifted-sum zero at $x\simeq-1.83754$; it disappears under a compensated change of field assignment. This is not an observable sign reversal established for a Maxwell state. Separately the journal's two-sign DEC construction survives my attack as an analytical candidate. Its natural full extension has finite-affine, curvature-divergent tails and fails residual NEC, even in the exceptional cancellation case (§6, A02e.9).

## 1. Evidence and notation

I hashed the draft and evidence, read the [six-draft requests](../../logs/002-six-draft-review.md) `4003a69e`, [register](../../logs/003-review-requests.md) `f7b883ed`, [R11 decision](../../logs/20261228T100002Z.md#small-curvature-review) `ec90707e` and [A02g.4–6 and transfer requests](../../logs/20261228T190002Z.md#one-lens-with-both-signs) `0aa5c2e0`. Hash prefixes here are SHA-256, not revision IDs. [Reports 1](small-curvature.review.md), [2](small-curvature.review2.md), [3](small-curvature.review3.md) (`74a801ef`, `2bbf7634`, `719afd3b`) all address **v1**, not v2. [Correctness 4](small-curvature.review4.md) `1d4f26e3ea29c237ed263fb80679822686212eaf50b8062a33b79309c4fabe01` and [physics 5](small-curvature.review5.md) `fc39f1ee4123df576e46a0ac7a7c2c84a84c1c69de8a894c55a2e647cf107c7e` held **v3**, SHA-256 `e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322`. I did not consult another v4 report. A previous closure label is not evidence for changed bytes.

I use the draft's numbered references [1]–[23] throughout; [22] and [23] are the two 28 December journals above. Additional evidence [24] is the [29 December journal](../../logs/20261229T010002Z.md), **only** lines 1–70 including final LF `bceba06f63a021eeb36d526da12a8964753224c854fba7b662a6a94acf4a7735` and lines 175–205 including initial blank and final LF `33848a7090ca0aa14799bb04471a8d786642120d7157faa1eed95a4c33f4811f`. [25] is the [hand mirror](../anec/round2/mirror.md) `286cb563d3430810ec7eb60ae19f96bb99292617b9e5d0f6a46f9266ad79a3e6`. [16] is [Wedge](../anec/round2/smallrest.md) `02128100bafbaf1ed62392e59ba8d9790b9aaee6bc1f7ca6bf0ca5eee21e831c`. Neither [24] nor my continuation test below is a manuscript claim.

| Symbol | Meaning in this review |
|---|---|
| $a,b,m,d$ | Net box and Euler parameters, $m=\lvert a\rvert$, dimensionless $d=b/m$ for nonzero $a$ |
| $a_q,\Delta a,q_{\rm sh}$ | Assigned box coefficient, $a-a_q$, $a_q/m$ |
| $X,T^Q,T_q,\mathcal T_q$ | Residual $G-T^Q$, net local term, assigned local term, $X+T_q$ |
| $\mathcal F,\mathcal F_q,Z$ | $1-aR/3$, $1-\Delta a R/3$, $1-(a+2b)R/3$ |
| $s,u,x,y;T,\lambda$ | Ambient null and transverse coordinates; Cauchy clock and §6 affine parameter of the draft |
| $F,W,U,D,r$ | Exponential pulse argument, profile, $e^{-2W}$, $F\partial_F$, $mR$ |
| $A,B,C,J,P,Q$ | $DW,D^2W,B-A^2,B+2A^2$ and the two residual coefficients of §3 |
| $\mu,\mathcal I,\mathcal K$ | $\varepsilon e^x$, total line integral, ratio of curvature-weighted to total integral |
| $\hat a,\hat b,f,v,z$ | $a/m,b/m$, flat-edged envelope, first and second exponent coefficients of [24] |
| $D_j,U_j,t_j,\zeta$ | Journal boost $(1-s^2)^{-2}$, $u/D_j$, $\varepsilon fD_j$, $1-s^2$ |
| $M_j,Z_j,Y_j,V_j$ | Journal null representative, full quadratic coefficient, positive matrix and algebraic potential; not the reconstructed scalar potential |

## 2. Physical source and the clock

**R11a / R2 / v3P1.** Trace the displayed tensors, not their names. In signature $(-+++)$, $\operatorname{tr}H^{(1)}=-6\Box R$, $\operatorname{tr}H^{(3)}=R^2/3-R_{ij}R^{ij}=E_4/2$ here. Thus the trace is $a\Box R-bE_4/2$. In $c_{\rm light}=1$, $\ell_P^2=\hbar G_N$, geometric stress is $8\pi G_N$ times physical stress. Write $u_P=\ell_P^2/(360\pi)$. From [3,9] with the conventions in §5 below:

| Field | $a_q/u_P$ | $b/u_P$ |
|---|---:|---:|
| Real massless conformal scalar | 1 | 1 |
| Dirac (two Majorana) | 6 | 11 |
| Maxwell, point splitting or zeta per [9] | −18 | 62 |
| Maxwell, dimensional per [9] | 12 | 62 |

Inverse-metric variation of $\int\sqrt{-g}R^2$ per volume is $-H^{(1)}$. With matter sign $-2\delta S/\delta g^{ij}$ per volume the action coefficient $+\hbar\kappa_{\rm act}$ gives stress $+2\hbar\kappa_{\rm act} H^{(1)}$, hence $\Delta a=-96\pi\ell_P^2\kappa_{\rm act}$. Do not import a Euclidean trace shift with the same written sign. A scalar pair with no shift is **outside** the theorem. $\Delta a=-2b$ gives $d=1$; unshifted $-18$ vectors give $31/9$; the $+12$ choice needs $-30N_vu_P$ more compensation at the same net law. Changing the net law at fixed metric would instead change $X$.

The scalar state proposal is meaningful on the cut: causal convexity implies agreement of the restricted flat causal propagator, and the identity on the two versions of the lens is a conformal embedding with positive factor $\sqrt m e^w$. Pulling back the two-point kernel with inverse factors on both slots gives weight three in the smeared arguments after changing volume, preserves positivity and the Hadamard condition [17]. This does **not** fix the renormalized stress. Conditional on [3]'s complete transformation with zero flat stress, the unshifted scalar gives the positive pair; an explicitly chosen local subtraction could implement the net shift. The draft now separates this from merely matching a trace (a conserved traceless tensor is still free), and from leaving the compensation in gravity. No Maxwell stress-state identification, renormalization condition selecting the shift, fluctuation bound or dynamical stability argument is supplied. These are not deductions from species counts. I accept the **narrowing**, not the missing physical identification.

**R11v4P1 · clock and observer qualification (minor).** The dimensionless affine parameter $d\lambda=e^{2w}ds$ is not chart time or automatically a unit-energy clock. In the incoming flat tail $k=\partial_s$ and $e_{\hat t}=(\partial_s+\partial_u/2)/\sqrt m$, so $-g(k,e_{\hat t})=\sqrt m/2$. With incident energy one, use $\lambda_{\rm in}=\sqrt m\,\lambda/2$, giving $2\mathcal I/\sqrt m$ in geometric units and $2\mathcal I/(8\pi G_N\sqrt m)$ in stress units. This is **twice** what one gets using the draft's legitimate length clock $\sqrt m\lambda$; no error in its stated convention. At the optima, $\ell_P$ times the geometric answer on this unit-energy clock is about $-2.825\,10^{-4}/\sqrt{N_s}$ or $-2.244\,10^{-5}/\sqrt{N_v}$. Replace $m$ by $a\sigma_{\rm mir}^2$ for the mirror in its original coordinates. Include a reference observer when quoting a physical magnitude in a synthesis. The unbounded relative time derivative in §7.4 is sampled along a **null** locus. To literally realize the abstract's single-observer reading, take constant $x<\log 2,y,z_{\rm Cartesian}=1/2$, i.e. $u=(s-1)/2$, on a short interval ending at $s=1$. Both gaps are positive at the endpoint. This timelike curve has precisely the stated unit tangent and sees the same divergent ratio by $u$ independence. It need not be geodesic.

**R3 / S02b / v3P2.** $\sqrt m/\ell_P=\sqrt{N_s/(360\pi)}$ or $\sqrt{N_v/(20\pi)}$; one and ten Planck lengths require respectively $(1131,113098)$ scalars or $(63,6284)$ vectors. These are transverse scales, not a cutoff proof. At $c=.01$ the two $(\sup\ell_P^2|R|,\sup\ell_P^2|\lambda_{\rm Ric}|)$ are approximately $(11.31,5.645)/N_s$ and $(.3652,.1824)/N_v$. The sample at $s=.9,e^x=1.9$ in the abstract of this review is not a supremum: $mR_{\hat t\hat t}=U(R_{ss}+J)$ contains the large null term invisible to the spectrum. One vector fails even that one component test. No all-boost control follows.

With $r=-6F+O(F^2)$ on the left tail, $U(Dr/r)^2$, $U(D^2r+2A Dr)/r$, $\sqrt U Dr/r$ and $U(D^2r-A Dr)/r$ all tend to **one**. The time ratio has the additional absolute factor $2|s|/(1-s^2)^2$. Thus **no** positive amplitude passes the simultaneous §7.4 test at $0<\kappa<1$, including $.1$, irrespective of the cap or species. Impose the undivided bounds at zeros; the flat jets satisfy them. Fixed absolute jets shrink, a different assertion. For a stretched exponential the linear sign $-2(1-\nu_x^2)(\nu_x^2-2\omega^2)$ can always be made negative for fixed $\nu_x\ne1$ positive. This is not a general slow-variation no-go. Indeed a full frame gradient bound proportional to $|R|$ would propagate a zero along any compact smooth path by Grönwall, unlike the signed Lorentzian invariant alone; neither scalar test sees arbitrary traceless curvature.

The trace gives $(\Box_g-1/m)R=(\operatorname{tr} X-bE_4/2)/m$ on this branch. The geometric homogeneous mass squared is **positive**, not a species mass measurement. Since $\Box_\eta F=F$, the nominal higher derivative term already balances the linear curvature. Vacuum order reduction at that order removes the mode. Small pulse amplitude does not justify an expansion in the higher derivative coefficient; large species counts do not change the relative ratios. Moving the net $H^{(1)}$ to the left leaves $X-bH^{(3)}$ on the right, not just a positive material fluid.

## 3. Residual, sharpness and split

**A02-P1 / R5.** For a reproducible hand reduction, start with $\Gamma^i{}_{jk}=\delta^i_jw_k+\delta^i_kw_j-\eta_{jk}w^i$, with indices on the right raised flat. For any $w(s,x)$ the nonzero covariant Ricci entries up to symmetry are $R_{ss}=-2(w_{ss}-w_s^2)$, $R_{sx}=-2(w_{sx}-w_sw_x)$, $R_{su}=-R_{yy}=w_{xx}+2w_x^2$, $R_{xx}=-3w_{xx}$. In normalized units the contracted Ricci square is $U^2(9B^2+3J^2)$, $r=-6U(B+A^2)$, with $A=w_x,B=w_{xx}$; the scalar Hessian has $xx$ entry $r_{xx}-A r_x$ and trace $U(r_{xx}+2Ar_x)$. Substitution gives $H^{(1)}_{xx}=-6Ar_x+18U(A^4-B^2)$, $H^{(3)}_{xx}=3UA^4$. For the exponential, $w_s=A p_s$, $w_{sx}=B p_s$, $w_{ss}=B p_s^2+A L$ with $p_s=(\log f)'$, $L=p_s'$. The null square and Hessian then have the two coefficients of draft §3.2, yielding $P=(24\gamma-6)F^2+O(F^3)$ and $Q=(12\gamma-4d)F^2+O(F^3)$. The $ss$ square used independently in the Appendix is $U(R_{sx}^2-2R_{ss}R_{su})$, **not** the Euclidean row norm. Covariant conservation uses the Bianchi identity, Hessian commutator and conformally flat Schouten identity; the pressure equation alone would not prove it.

Write $H_\eta=X_{yy}$. In $\partial_x(UX_{xx})=-3A U(X_{xx}-X_{yy})$ the extra flux differentiates in $u$. Integrating from the flat limit gives $U(H_\eta+P)=-3\int_0^F UAP\,dv/v<0$ (functions evaluated at $v$). Hence $H_\eta<-P$, $H_\eta+P=O(F^3)$. The map $d\varphi/dF=\sqrt P/F$ is smooth positive up to zero, enabling a single-valued potential $-U(H_\eta+P/2)/m=\varphi^2/(2m)+O(\varphi^3)$. It gives the **whole** nondust block, not just its null projection. The null gradient $-g^{-1}ds=(U/m)\partial_u$ transports $QL$ with zero divergence. Subtracting the separately conserved dust enforces the scalar equation wherever $\partial_x\varphi>0$; flatness kills the edge poles and gives the zero solution outside. Canonical physical field and potential are divided by $\sqrt{8\pi G_N}$ and $8\pi G_N$, respectively. The reconstruction concerns only the occupied range, not stability or a continuation of that matter model. In the gradient frame the scalar density $-UH_\eta/m$ dominates its pressures, with two equalities. On timelike directions orthogonal to the gradient boosted toward $\partial_u$ the trace-reversed scalar value is minus the potential, while the dust term tends to zero.

| Global pointwise test | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$, net $T^Q$ separately on pulse and mirror lenses | fail | fail | fail | fail |
| $X$ on pulse and on small mirror lens (analytical refinements) | yes | yes | yes | fail |
| Pulse scalar | yes | yes | yes | fail |
| Pulse dust | yes | yes | yes | yes |
| $T_q$, $\mathcal T_q$ separately on the §7.5 lenses | fail | fail | fail | fail |
| Nonzero $H^{(1)}$ compensator of either sign there | fail | fail | fail | fail |
| Identically zero compensator | yes | yes | yes | yes |
| Independently specified state stress | unknown | unknown | unknown | unknown |
| $X,G,T^Q$ separately on the two natural full extensions | fail | fail | fail | fail |
| Matter continued beyond the reconstructed range | unknown | unknown | unknown | unknown |
| [16] hand proposals as relied on in v4 | NEC claimed for $X$ | unknown | unknown | unknown |
| [24] retuned $X$ on its own lens, analytical candidate only | yes | yes | yes | fail |

The negative total integral gives a point with $T^Q_{kk}\le G_{kk}<0$ when residual NEC holds. WEC and SEC imply NEC by a null limit and DEC implies WEC. The same inference for [16] is conditional on its residual claim. For [24] the same four failures for $G,T^Q$ hold on its lens; §6 below addresses the extension. No dust/scalar identification is inferred for the mirror or [24].

**A02-N1 / S02c.** For fixed clock, axis, profile and graphs the exact occupied interval is $[0,2\varepsilon/e)$. The active test is the maximum of $6U(B+A^2),3dUB,dUJ$, the nilpotent null part being invisible. On $0<F\le.002$, $3B-J=2C>0$, the derivative of each $UY_0$ has sign of $DY_0-2AY_0>0$, and the worst lower estimate for $P/(2UF^2)$ is $.327556$; $6\gamma-2d<0$ bounds the other coefficient. The two first crossings, not sampled extrema, select trace then spectral caps respectively. A larger amplitude necessarily includes values just beyond the crossing even if the test decreases later. $D(UA^2)=2UAC>0$ proves the optimum of the signed axis integral in this family. $\inf\mathcal F=299/300,\simeq.99806264$ are not attained; $\min Z=1$ outside. Neither is a measured Newton constant. A floor below one is possible by lowering the cap. Quadrature digits in the Appendix are not bounds. No unrestricted optimum survives affine rescaling.

**v3C2 / v3P6 / v3E1, [22–23].** The integrated Hessian vanishes only after affine integration with flat tails. Put $\psi=e^{-W}$. Integrating $2r\psi\psi''$ by parts and dividing by $\mathcal I<0$ gives a positive-weight mean of $r-Dr/A=6U(DB/A-B-3A^2)$. Thus the shifted ratio is $1+(1+q_{\rm sh})\mathcal K/3$. The pressure inequality in §4 below gives $r-Dr/A>3[1+v_\perp^2/q_\perp^2+(d-4)q_\perp^2]$, positive at $c\le3$ since $q_\perp^2\le c/12$. The zero is $-1-3/\mathcal K$, not $-1$. $DB/A=1+6\gamma F/(1+2\gamma F)$ puts $\mathcal K$ strictly below six for $d=1$ and above for $31/9$ on the benchmarks: the bracket grows by less than $.75F$ or more than $3.17F$, against $2F\le e^{2W}-1\le2.02F$. The factor $3+2q_{\rm sh}$ is asymptotic, not an exact floor. Zero assigned box coefficient fits 18 scalars and one $-18$ vector with $b=80u_P$, not a pure scalar. At the optima $\inf\mathcal F_q$ is $1-.02/3$ for $q_{\rm sh}=1$ and $1,\simeq.99677$ for the two vector choices. At $d=7$, $q_{\rm sh}=-63/31$ gives a negative ratio $1-32\mathcal K/93<-1/31$ and **positive** sum despite a floor of one. For every nonzero ratio, the two signs of $2q_{\rm sh}(1-2\omega^2)F$ on the $s=0$ tail exclude pointwise positivity; at zero use the negative average. Subtracting the NEC residual cannot repair this.

For the field alone the Ricci row above gives $H^{(3)}_{ss}=-4U(CA^2p_s^2+AB L)$. Integration of the $L$ term differentiates **both** factors of $U$ in $U^2AB$. For $|r|\le1$, first crossing of $B=1/3$ is impossible since $W\le B$ gives $|r|\ge2e^{-2/3}>1$ there. Then $DB/A-B-3A^2>0$. At the worst species bound $q_{\rm sh}/d=-9/31$ the combined bracket is greater than $22/31+1-146/93=13/93$. Its positive sign multiplies a **negative** integral. This does not cover arbitrary finite subtractions.

At $d_*=31/6$ the kernel divided by six is $1+(35/12)F+O(F^2)$, so the pure-vector sum starts at $+(35/6)\mu^3\int f(f')^2ds$. For $d=d_*-10^{-4}$ the §7.5 lower estimates evaluate to $8.281788$ for the transverse sign and $2.63926\ldots$ for the kernel slope. Both $U(1+2\gamma F)^2$ and its logarithmic elasticity increase. The covariance of two increasing functions is nonnegative by the two-copy difference identity. Hence the mean is strictly increasing; the rescaled $s^2/(1-s^2)$ integral gives $e^{-1}(2/3)^3=.1090013\ldots>.109$. The target excess $\simeq5.807\,10^{-5}$ lies between $6\cdot10^{-5}/e$ and $2.5(.0008)(.109)$, ensuring one zero in $x$, all $y$. Throughout this example $|r|<.00362$, the spectral cap is below $.00934$, $\mathcal F>.99879$, $\min\mathcal F_q=1$ and $\sqrt m/\ell_P\simeq.10301\sqrt{N_v}$. Small caps along the proposed sequence change the law; this is not a common-law limit.

**R11v4P2 · application test.** At that very same net vector law the compensated $+12$ prescription has $q_{\rm sh}=6d/31>0$, so the shifted sum is **negative on every generator**. The nominal zero and positive region have gone away while $G,X$ and the geometry have not changed. This follows directly from the ratio and does not refute the fixed-assignment result. State this control next to any physical use of the offset claim. A field plus residual is not automatically the Einstein source once an $R^2$ term is left on the gravity side.

## 4. Cuts, extensions and other signs

**R11b / R4 / S02a.** The conormals $du-dh_\pm$ pair nonnegatively with future causal vectors by the graph inequalities. Thus ambient diamonds with interior endpoints remain inside; strong causality is inherited. The monotone sum $T=s+\log[(u-h_-)/(h_+-u)]$ controls both summands on a bounded-clock tail, hence the opposite gap and, via the Minkowski clock, finite spatial endpoints. This is not geodesic completeness. The inclusion is onto a proper open image, not a proper map (compact segment with half-open preimage). The central $u$ width $.0112146$ is not a spatial distance. For common graph scaling the ratio $\rho_x^2/\rho=e^{-z_g}z_g^2(z_g-1)^2/6$ has maximum at $(5+\sqrt{17})/2$. The scaled conormal condition therefore holds through $\omega_*\simeq8.70491$; above it the late-tail graph is timelike at finite points since $\tilde r^2|\Phi'|\to1$. A local timelike-boundary diamond has a missing limit. Fourfold extension at either optimum works. No optimization over different cuts follows.

Bounded $w,u$ on the chart force a complete null line to be straight as an unparametrized curve with constant $u,x,y$; the graph tails force $u=0$. The surviving $x<\log2$ and free $y$ label a **three-dimensional** union, not an open tube. Strict timelike increase in $u$ persists in the full extension. The chart has finite-affine $\partial_u$ segments and timelike crossings in finite proper time. In the full ambient metric $e^{2w}\ge1$ suffices for null completeness. The nonzero conserved $e^{2w}\dot s$ and concavity of $x(s)$ bound $x$ above on finite timelike proper intervals, hence bound $w,w_x$, momenta and velocities. Timelike completeness prevents a proper connected smooth extension in the same dimension by chains of short timelike geodesics of either orientation. This ambient spacetime fails the source test: at $C=0$, $1<A<2$ and $2A^3-12A^2+15A-6<0$ by its derivative there. Then $P-2Q\omega^2<0$ for small positive $\omega$ on $(\omega,1/(2\omega),1,0)$ at $s=0$. At the optima even the amplitude bound fails just beyond the transverse cut. No general inextendibility theorem for modified ends follows.

**A02f–i.** Maintaining the two translations, set $dl_\perp=e^w dx$, $q_\perp=e^{-w}w_x$, $v_\perp=dq_\perp/dl_\perp$. The §3 component calculation gives
$$
 UX_{xx}/3=q_\perp^2+v_\perp^2-2q_\perp\dot v_\perp-6q_\perp^2v_\perp+dq_\perp^4.
$$
The incoming whole small tail gives strictly negative pressure; large null slope forces $X_{xx}-X_{yy}\ge0$, **not** positive pressure. Along a connected smooth continuation the pressure cannot rise while $q_\perp>0$. A first zero of $v_\perp$ requires $\dot v_\perp>0$, impossible. Therefore $(e^{-w})_x\le-q_{\perp,0}$ and $\dot v_\perp+3q_\perp v_\perp>q_\perp/2$. Integration yields the stated reach $[1-e^{-(c-|r_0|)/3}]/A_0$ as strict upper bound for **positive** displacements with the cap. For $Y_\perp=v_\perp/q_\perp^2$, $dY_\perp/dw>d/2-3Y_\perp-3Y_\perp^2/2$ indeed gives the improved barrier $(\sqrt{9+3d}-3)/3$ or the initial value if lower. Finite transverse proper distance follows; with unrestricted $u,y$ the spacelike geodesic also requires the stated $u$ quadrature. This is not an affine null bound. No extrapolation of the exponential split to a redesigned end.

**S02d / v3P3.** At the analytic exponential boundary the incompatible cubic constraints $\tau_3\ge5/24$ and $\tau_3\le11/96$ exclude this ansatz, not off-crest modes. For $a\ge0$ there is no real-rate linear cancellation with a transverse exponential. For $b=0,c<3$ the identity $X_{kk}=\mathcal F G_{kk}-\mathcal F''$ and a squared cutoff give a nonnegative square less the derivative cost $O(1/\text{width})$; the positive floor and total integrability suffice. $a=0,b\ne0$ is not covered. In [16, §§1–2,5] substituting $h_1''=-h_1/\hat a$ into the transverse Laplacian of $(f'h_1)^2$ gives the budget $-6+4\hat b(h_1'(0)^2-1/\hat a)$; this is not uniform NEC. The old numerical boxes and coefficient sums are not verified here.

For the mirror, scale all coordinates by $\sigma_{\rm mir}$ before comparing derivatives. In the resulting angle coordinate take $w=z_m\cos\theta_m-z_m^2[(6d_{\rm mir}+17)/8+\cos(2\theta_m)/4]$, $z_m=\varepsilon f(s)$ with the envelope argument correspondingly rescaled. The same Ricci entries with normalized signs $(1,-d_{\rm mir})$ give $UX_{\theta_m\theta_m}=3U[A_m^2+U(2A_m\partial_{\theta_m}B_m-B_m^2-(3+d_{\rm mir})A_m^4)]$ where $A_m,B_m$ are the first two angle derivatives. The quadratic part is $-3z_m^2$; subtracting the $yy$ component gives $(9\cos(2\theta_m)-3)z_m^2$ by the Hessian difference. Periodicity controls remainders. Positive difference on the narrow band and residual NEC allow a spacelike square plus nonnegative dust after removing the metric part. This gives DEC and the same suppressed-dust SEC failure, **not** a scalar integration theorem. At $\theta_m=\pi/2$ the difference is negative; the smooth bounded periodic continuation has complete null lines and bounded timelike momenta on finite intervals, but fails all four residual tests. The chart has the analogous incomplete directions, complete sheet $u=0,\cosh x<2$ and ambient achronality. The edge gradient ratio tends to $\tan^2\theta_m$ but $a\Box R/R\to-1$ at the crest. No slow example or listed species with negative $b$ results.

## 5. Primary-source comparison

I inspected the following passages, not abstract summaries. The numbered links refer to the draft's bibliography. They support comparisons, not an exhaustive priority search.

- [1, Condition 1 and following paragraph](https://arxiv.org/pdf/0705.3193) requires self-consistency in semiclassical gravity. [4, (22) and following paragraph](https://arxiv.org/pdf/1002.4689) explicitly includes a quantum expectation in that very background and a classical source obeying energy conditions. [13, (83) and next paragraph](https://arxiv.org/pdf/2003.01815) uses absolute convergence; compact affine support here is stronger. Only the geometric/model test follows without the state stress.
- [3, (3), §III (28)–(35), (37)–(40), §V](https://arxiv.org/pdf/0910.5925): affine weight $+2$, transported stress weight $-4$ mixed or $-2$ covariant, $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ with matching conformal Ricci sign. The Hessian omission in (33) is for integration. They explicitly do not impose self-consistency. At $u=y=0$ the Gaussian's quartic coefficient after $1+a\Box_\eta$ is $4ab_0/r_0^2$ in $x/r_0$; the second null derivative in the other null coordinate reverses sign from zero to $r_0$. It cannot supply this all-null residual by that small-amplitude shortcut.
- [17, §1.1 Def. 1.2, (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803) transports the $-\Box+R/6$ operator, propagator and microlocal spectrum on oriented, time-oriented globally hyperbolic conformal embeddings. These conditions are met as above, not a proof about the finite stress subtraction. [9, (2.2) n. 2, (2.3)–(2.11)](https://arxiv.org/pdf/hep-th/0010232) has positive signature and sphere curvature, minus Euler, Dirac counting and the two vector prescriptions; (2.27)–(2.28) continues a four-sphere equator to **closed** de Sitter, not this lens. [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187) shifts its trace by $+12\alpha\Box R$ using its variation; [2, (2.8)–(2.9)](https://arxiv.org/pdf/gr-qc/9602052) prints the tensor used as $H^{(1)}$ with free coefficient. I use the explicit Lorentzian inverse-metric variation in §2 here, not a sign inferred from those action labels.
- [5, (2.3), (3.1), Theorems 1–2](https://arxiv.org/pdf/2106.09037) concerns geometric null convergence. The cut flat base lacks geodesic completeness; the uncut exponent is unbounded above but bounded below on a complete flat base, fitting Theorem 2's alternative. [6, §II.A–B (3)–(5), Theorem 1](https://arxiv.org/pdf/1507.00297) assumes null convergence, finite adapted curvature and up to third transverse derivative bounds, a causally isolated tube, and a minimally coupled free massless field there in a Hadamard state. It excludes uniform negative convergence on the congruence. Here even the axis fails null convergence and there is no open tube of complete generators.
- [2, §I.C (1.10)–(1.12), Table I](https://arxiv.org/pdf/gr-qc/9602052) treats reduced-order perturbations, restricted incoming data, long wavelengths and transverse averaging, not this unsmeared unreduced solution. [10, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes quantum origin from the imposition of perturbative constraints. [14, p. 3314 (26)–(29)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) removes extra modes at retained order around flat vacuum and expressly qualifies other backgrounds. [15, p. 1958 (33)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) shifts an existing cosmological constant on the closed branch, with no new de Sitter solution at zero constant in that reduction. I inspected all three scans. [11, §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002) substitutes radiation equations through first order in $\hbar$, dividing away from turning points. [12, (3), (5)–(10)](https://arxiv.org/pdf/0708.0411) uses opposite-signature perfect fluid, $\mathfrak f'>0$ and FLRW effective focusing, not residual NEC with the Euler term present.
- **v3P4 / S11a open:** [7](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [18](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [19](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [20](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615): APS and its alternate full-text endpoint returned 401. [21](https://www.sciencedirect.com/science/article/pii/037026938090670X): publisher blocked, PDF 403. Brown–Cassidy, Fischetti–Hartle–Hu, Anderson I/II and Starobinsky equations remain **unchecked**. The numbering and no-priority qualification are fixed; the underlying access gap is not.

## 6. Separate journal attack — not v4 or comparator results

**A02e.3 · second variation.** Write $w=\varepsilon v+\varepsilon^2 z$, $(1+\hat a\Box_\eta)v=0$, $\Phi=(1+\hat a\Box_\eta)z$. For any conformal exponent, put $H=\Box_\eta w+dw\cdot dw$. Then $R=-6e^{-2w}H$ in normalized units. In the null test the Hessian is $R_{nn}^{\rm partial}-2w_nR_n$ and the Ricci row is $-2d w_n+2w_n dw-(\Box_\eta w+2dw\cdot dw)n^\flat$. Squaring this row before truncating, I get at order two
$$
 -2\Phi_{nn}-10v_n^2-4vv_{nn}-2\hat a(dv\cdot dv)_{nn}
 +4\hat b(dv_n\cdot dv_n+\hat a vv_{nn}).
$$
Here $n$ is frozen and flat null. The $-10$ includes $+2$ from Ricci, $-8$ from differentiating $v^2$ and $-4$ from the connection. For [24]'s $v$, $h'=-\hat a k,k'=h$ gives $(\partial_x^2+\hat a)(xk)=2h$, canceled by $-2\partial_s\partial_u$. In $z$, $\Box_\eta(u^2p/2)=-2up'$, $\Box_\eta(2\hat a u p')=-4\hat a p''$, hence the stated $\Phi$ including cancellation of the $x^2$ correction's constant piece. On axis $v=f'$, $v_u=-Kf/2$, $v_{su}=-Kf'/2$, $v_{xx}=-(K+\hat a)f'$, $v_s=f''$. Thus $dv\cdot dv=Kff''$, with $u$ and $xx$ derivatives $-K^2ff'/2$ and $-K(2\hat a+K)ff''+2(\hat a+K)^2(f')^2$. Substitution recovers the $ss$ bracket $2\kappa_j[(f'')^2+(f')^2+ff'']$ with $\kappa_j=-3-2\hat b(K+\hat a)$, $uu$ coefficient $2C_u-5K^2/2$, and for $su,xx$ after removing the $2C_x$ term the pairs
$$
 (5K+\hat aK^2,2K+\hat aK^2-\hat bK(K+2\hat a)),\qquad
 (4K+2\hat aK^2,4K(K+\hat a)(\hat b-\hat a)).
$$
For $(-1,-1/2,6)$ they are $(-6,-12),(-48,60)$. Compare $su+yy$ and $xx-yy$, not raw $su$ in [16].

**A02e.4–5 · uniformity.** Freeze $(D_j^{-1}\partial_s,D_j\partial_u,\partial_x,\partial_y)$ at each point: it is a Lorentz basis change, not differentiation in moving coordinates. Dividing $f^{(i)}$ by $fD_j^i$ in the interior gives $j_{i+1}=\zeta^2 j_i'+(4is\zeta-2s)j_i$, $j_1=-2s,j_2=6s^4-2$. Each $s$ derivative costs one weight, each $u$ derivative releases one; substitution $u=D_jU_j$ after differentiation leaves nonnegative powers of $\zeta$ in both normalized jets. The fourth derivative of the $p''$ term requires up to $j_6$. At $t_j=0$ the polynomial coefficients extend, not the individual boost at an edge. The Appendix confirms the Bernstein extrema for $j_2^2+\zeta^4(j_1^2+j_2)$. Adding $\eta$ to the representative with $yy=0$ gives $yy=1$, $xx\ge1$ because $\zeta^4+j_1^2\ge1$. The off-diagonal bound includes the extra one. The $su$ block determinant bound uses $.146\kappa_j(2C_u-5K^2/2)-L_0^2\ge1$ and trace at most $32\kappa_j+2C_u$; these give the stated uniform eigenvalue bound. Not a validation of the original example's constants.

I checked the complex bound on the **composed** jet: each entry has size at most $2\rho(B_1+B_2)$ for $|t_j|\le\rho$, $|y_{\rm aux}|\le1$. The four flat inverse entries give costs $8,12,20$ for $H,\partial H,\partial^2H$; exponential differentiation gives $6(20+4\cdot12+6\cdot8)=696$ for the second scalar derivative in units $e^2$. For unit Euclidean null directions the Hessian plus scalar–Ricci part costs $(4\cdot696+8\cdot168+48\cdot16)/3=1632$ and the Euler part $4\cdot32^2+512=4608$. The analytic jet expression uses no complex conjugation or singular scalar division. The auxiliary linear deformation need not itself solve the field equation: the coefficient of $t_j^2 y_{\rm aux}$ still differentiates the real quadratic coefficient. Two Cauchy bounds give $L=M_0/\rho^2$; two coordinate displacements of $e_0/(4L)$ lose at most $e_0/2$. For $t_j\le\rho/2$ the tail is bounded by $2M_0(t_j/\rho)^3$; the second cutoff leaves at least $e_0 t_j^2/4$. $fD_j\le4e^{-2}$ transfers this to amplitude. This replaces the old unverified Lipschitz sums and invalid unit-jet derivative, not a numerical confirmation of either. At the true physical edge all jets vanish.

**A02e.6 · chart and clocks.** The exported graph uses $1-q\cosh x$, $q=1/2$ on the plateau (mirror Main 2614–2633, 2740); [25, lines 64–75] uses $1-2q\cosh x$ with plateau $1/(2\cosh X_0)$. Substituting that plateau into the export without doubling is wrong. Let $\delta=X_0/\operatorname{arcosh}2$. Under dilation of the fixed-lens image by $\delta$ the support $|s|<\delta$ has $|x|<X_0, |u|\le\delta$; the independent field isometry uses $(s/\delta,\delta u)$ so $|U_j|\le\delta^2\le X_0$. Pullback of the ambient conformal metric by the dilated chart adds a constant factor $\delta^2$ to the flat pullback. Orientation, the graph endpoint argument for the original chart time and causal convexity persist; the constant dilation is **not** an isometry of the fixed law. Compute the law before this coordinate pullback. Choose the positive box, then boost and lens, then lower amplitude. Derivatives through second order are uniformly $O(\varepsilon)$ on the active compact variables, independent of $y$, but constants can grow as $\delta$ shrinks. Scalar and real spectrum caps follow by the largest-component estimate, not a uniform all-frame bound.

On the axis the odd $f'$ cannot cancel the even quadratic term, with flat tails. The ambient $s$ clock has $d\lambda=e^{2w^\delta}ds$ and gives the strict negative Dirichlet integral. If comparing to the unboosted profile's integral in its own $s$ clock, the boosted answer acquires **$1/\delta$**; this is not a new invariant amplification. $u$ is strictly increasing on future timelike curves even in the full extension. Since the exponent is bounded on the lens, the complete generators again have $u=0,|x|<X_0$ with free $y$; the finite $u$ intervals on other lines have bounded affine conversion even though $\partial_u$ itself need not be affine. A timelike geodesic can cross a finite smooth graph. At fixed nonzero linear scalar $m\Box_gR/R\to-1/\hat a$ as amplitude decreases. Even at fixed amplitude on the axis approaching an edge the nonlinear terms are products of at least two flat bumps times at worst rational poles, negligible compared with the linear $f'$; hence no ten-scale relative box bound. This is not a small-and-slow solution.

**A02e.7–8 · full stress, both signs.** An independent way to recover the missing metric coefficient is to trace. In normalized flat variables put $D_v=v_{ij}v^{ij}$ with indices raised by $\eta$. Using $\Box_g R=e^{-2w}(\Box_\eta R+2dw\cdot dR)$ and $\Box_\eta(dv\cdot dv)=2D_v-2\hat a\,dv\cdot dv$, I obtain
$$
 [\varepsilon^2]\operatorname{tr}_g X=6\Box_\eta\Phi+6dv\cdot dv+4(3\hat a-\hat b)D_v+4(\hat b-6\hat a)v^2.
$$
Indeed $\operatorname{Ric}^{[1]}=-2\partial^2v+\hat a\eta v$ has square $4D_v+8v^2$, and the inverse metric's linear correction to the trace of $X$ vanishes because the **whole** linear tensor is zero. On axis $D_v=[K^2/2+(K+\hat a)^2]\,(f')^2$, $\Box_\eta\Phi=-C_x(f^2+(f')^2)$. Divide by $f^2D_j^2$ and extend continuously: $\partial_{C_x}\operatorname{tr}_\eta Z_j=-6J_j$, where $J_j=\zeta^4+j_1^2$. Since $\partial_{C_x}\operatorname{tr}_\eta M_j=2J_j$, the full $yy$ coefficient drops by $2J_j$, independently confirming $\partial_{C_x}Z_j=2J_j(dx^2-\eta)$. No conclusion about DEC would follow from the null representative alone.

Writing $T_j=(Z_j)_{yy}$, $Y_j=M_j+\eta$, $V_j=1-T_j-\tfrac12\operatorname{tr}_\eta Y_j$, I get $\partial_{C_x}V_j=J_j\ge1$ while $Y_j(o,o)$ is unchanged for the journal's boosted unit timelike $o$. Thus the proposed finite increase from the starting supremum gives $V_j\ge1+Y_j(o,o)$ and preserves positive definiteness. The exact divided tensor extends at $t_j=0$ by the full vanishing linear variation; compactness now permits a **new** box and amplitude with strict matrix and SEC margins. Recompute bounds after changing $C_x$; the old cutoffs do not carry over. A covector square minus half its Lorentz trace times $\eta$ has energy $(p_0^2+|\mathbf p|^2)/2\ge |p_0||\mathbf p|$ in every orthonormal observer frame. Summing such stresses and $-V_j\eta$ gives DEC. Trace reversal yields $Y_j(o,o)-V_j<0$ in the active region. This proves the algebraic distinction sought, not exactness of covectors, matter evolution or a quantum state.

$K=-\hat a-2/\hat b$ gives $\kappa_j=1$ for either nonzero sign. Even $K=0$ when $\hat b=-2/\hat a$ leaves the odd axis mode. The estimates use absolute coefficients or the positive margin; no uniform $\hat b\to0$ limit is justified. Restore $m$ only after normalization. There is no $a=0$ claim or species realization for negative $b$. This route may improve the comparison map after separate review, not retroactively validate [16] or enlarge either root.

**R11v4P3 / A02e.9 · new analytical boundary test, not in the reviewed journal ranges.** The natural full continuation in [24] is more problematic than the finite cut suggests. Undo the reciprocal boost (an isometry between the two presentations), take $x=0$, fix $0<s<1$ and allow $u\to\pm\infty$. Write
$$
 w=\tfrac12 D_0(s)u^2+D_1(s)u+D_2(s),\qquad D_0=-\varepsilon^2 C_u f^2<0,\qquad D_0'\ne0.
$$
By parity $w_x=w_{ux}=0$ there. Set $W_s=w_s$, $W_u=w_u$, $E=w_{su}$, $B_x=w_{xx}$ (at most affine in $u$), and $H_0=2E-B_x+2W_s W_u$. Then $R=6e^{-2w}H_0$, $H_0\sim D_0'D_0 u^3$. The $u$ null geodesic has finite affine tails $\int e^{2w}du$ and diverging $|R|$ on both ends. Hence no smooth endpoint can repair either tail, and any finite scalar cap fails. This is a different ambient spacetime from §4.

For a direct sign test $R_{uu}=2(W_u^2-D_0)$, $R_{su}=B_x-4E-2W_sW_u$, and the Ricci row square is $-2e^{-2w}R_{su}R_{uu}$. Substitution gives the exact expression
$$
 \tfrac12e^{2w}X_{uu}=e^{2w}(W_u^2-D_0)
 +\hat a[(H_0)_{uu}-6W_u(H_0)_u+6W_u^2 H_0]
 +2\hat b(W_u^2-D_0)(B_x-2W_sW_u).
$$
Its leading polynomial term is $2(3\hat a-\hat b)D_0'D_0^3 u^5$. Even if $\hat b=3\hat a$, the surviving bracket after factoring $\hat a$ is $(H_0)_{uu}-12W_u E_u+6W_u(B_x)_u-6D_0 B_x$. Since $(H_0)_{uu}=2D_0'W_u+4ED_0$, the leading term is then $-6\hat aD_0'D_0 u$. Either way one tail has **negative residual null contraction**. Therefore the uncut formula fails all four global residual tests as well as null completeness; $G,T^Q$ already fail inside. Conformal Minkowski causality and axis achronality survive. The lens admits smooth finite extensions into this formula. Curvature blowup on particular ambient rays does **not** decide all possible smooth extensions elsewhere, timelike completeness of the full spacetime or maximality of other solutions. Keep this result separate pending independent scrutiny.

## 7. Static formal and revision audit

I obtained the exact public [full](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full) and [mirror](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror) bytes at `ac594619384a5e967345031d24b2ecf6b5ba4809`: **18/18 matched** the original exports. In each project all seven input hashes matched both the receipt map and `SHA256SUMS`. The four definition prefixes through line 260 coincide. Both `Challenge.lean:273` entries are `sorry` **specifications**, not the Main solutions. Both configs compare `Challenge` to `Main` on the one named target, nanoda enabled, permitted axioms `Classical.choice`, `Quot.sound`, `propext`. Toolchain `leanprover/lean4:v4.35.0`.

| Target and internal accepted/0 receipts (plain, paranoid) | Challenge SHA-256 | Main SHA-256 |
|---|---|---|
| `MasterConjecture.wgh_full` [139,140](../proofs/anec-wgh-full/receipts.json) | `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242` | `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907` |
| `MasterConjecture.wgh_mirror` [374,376](../proofs/anec-wgh-mirror/receipts.json) | `080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5` | `b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b` |

[Full statement](../proofs/anec-wgh-full/Challenge.lean) lines 19–64 fix the connection, curvature, Hessian and signs; 104–134 require an all-real affine parameter, nonzero null tangent and no future timelike AC joining interval. Lines 158–191, 199–221 give smooth Lorentzian chart and timelike clock differential, every component of the field equation, smooth symmetric conserved total and residual, conformal representation without a surjectivity requirement, all-null residual test and **total integrability**. Lines 228–260 quantify real generalized Ricci eigenpairs and both bounded-clock endpoints for locally AC causal curves with strictly positive clock speed a.e. Lines 271–272 negate the implication per triple; radiation and FRW auxiliaries are not hypotheses. [Full Main 4509–4572](../proofs/anec-wgh-full/src/Main.lean#L4509) applies the midpoint sign kernel and scaling and separately uses integrability and strict sign. [Mirror statement](../proofs/anec-wgh-mirror/Challenge.lean#L271) changes to $a>0,b<-3a/2$; [mirror Main](../proofs/anec-wgh-mirror/src/Main.lean#L1131) 1131–1143, 2126–2134, 2614–2633, 2740, 2952–2959 and 4435–end give the wave, angular guard, aperture, inverse construction and $a\sigma_{\rm mir}^2$ scaling. Neither statement includes DEC, SEC, optimal amplitudes, derivative tests, extension claims, a matter equation, state or split.

I compared all nine resolved revisions in both manifests, not branch labels:

```text
mathlib          56a005855ea17e0b0958f73ec801ae140b0a1679
plausible        dfa4f38190d07c37e315953e08b90fe2d95b3c24
LeanSearchClient d6b4c7be5be75ec4917c873ac50c756dc1436372
importGraph      a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
proofwidgets     df72b022e558978a1c50264cfc4d7fec86fa8e04
aesop            4a174c490d8707121c4a9290800489f105d85e07
Qq               dce0ad79c486cb1fb504af04f953c3466b0c6db8
batteries        66e469188fe07963e5cf666c7d4433f45b8131c5
Cli              c24fe6078c630e89b489bffe59b3e20ac30d12c8
```

Mathlib `inputRev=v4.35.0` differs from Lake's full-hash request; the resolved hash and reported export HEAD agree. Preserve the historical warning and pins. Both modes report nanoda/lean-default; paranoid additionally reports leanchecker-paranoid, lean4lean, con-leche, con-ron. The build-sidecar flag and unsigned summaries do not authenticate the historical checker builds.

I retrieved public commit dates and corresponding file bytes. UTC order in December 2026: 12th full receipts end 04:21:19, 04:27:10 → [v1](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) 05:42:53 `076796168de6ba8ef44c1aca3a98c8b64fa0afb0247fd7ddafa6f6100f22ebb7` → [full backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) 09:11:40 → [v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) 19:14:16 `26d03a1e43ed0aa77a81154fd30f0199c86032e8f02f043d6c900cba174cc098` → 13th mirror receipts end 05:59:13, 06:07:11 → [mirror export](https://github.com/benbromhead/alcubierre_metric/commit/e867c76955e3b9449f9cdb2de7fed9a7157cdcf7) 07:27:40 → 28th [v3 and reports 4/5](https://github.com/benbromhead/alcubierre_metric/tree/1fa871da49f4e94cb2fba20cf8fcbad774879caf/research/papers) 10:24:13 matched the three §1 digests → current v4 as locally hashed. Public inputs are available; missing raw histories, caches and exact historical executables remain internal-only or unavailable, **not historically replayable from these records**. Require independent clean pinned comparison in both modes for each project, identified checker builds, observed dependency revisions, logs and exits. I executed no supplied code and no proof job.

## 8. Dispositions on this digest

| Request | Result |
|---|---|
| R1 / R11c / v3P5 / S10.4 | Static inputs and definition map pass §7; independent replay and pre-export history open. Bind this digest to both new reports. |
| R2 / R11a / S02.6 / S10.6 | Trace, signs, units, counts, numerical abstract and floors addressed. See v4P1–2 for physical comparisons. |
| R3 / S02.2 / S10.1 | Joint test fails on the pulse and mirror; general joint problem open. Do not weaken or extend the root. |
| R4 / R11b / S02a, .1, .4 | Proper image, pinch, extrema of common widening, sheet, ambient failure and conditional redesign obstruction addressed. General inextendible alternatives open. |
| R5 / A02-P1 / S01d | Scalar, dust and separate conservation addressed for pulse residual. State and other matter realizations not established. |
| R6 | Decline sphere test here; no spherical cut. |
| R7 / S08d / S10a, .2 | Keep as technical evidence for the non-FRW comparison. Transverse kernel and cut are distinct obligations; do not duplicate a homogeneous classification. A02 drops homogeneity, not just flat spatial curvature. |
| R8 | **Open**: actual human QFT-on-curved-spacetime specialist review before submission. |
| R9 / S10c, .3, .10 | Topic separation passes; a model theorem, not propulsion or pipeline validation. Keep stationary radial work separate. |
| S02b, .3 | Positive geometric mass and reduction-of-order distinction addressed, not massive quantum matter. |
| S02c, .5 / A02-N1 | Fixed-generator normalization and two first-crossing optima addressed. No general optimum; decimals are samples. |
| S02d, d.1, .7 / R11-S02d.1 | Threshold and open cells properly tiered. [24] must be assessed separately from the mirror and [16]. |
| v3C1 | §7.6 now includes the composed derivative and enlarged compact set conditionally. [16]'s original constant and sums unverified; [24] replaces rather than verifies them. |
| v3C2 | Exact finite split versus asymptotic amplification addressed; no blanket factor-three inequality. |
| v3C3 / S10e, .8 / S08e | Dimensionless $d$, notation row, template and numbered historical citations repaired. |
| v3C4 | §8.1 states versions, assertion mode, silent success and transverse-only divergence. No $L_s$ needed after tracing; not arbitrary jets. Static assessment, no execution of the listing. |
| v3P1 | Trace vs expectation vs compensator is explicit. Full state interpretation remains excluded. |
| v3P2 | Signed frame sample, unbounded time ratio and species caveat added. See v4P1 for operational wording. |
| v3P3 | Analytical mirror DEC/SEC, continuation and derivative limits separated from certified NEC. No promotion of hand cases. |
| v3P4 / S11a, a.1 / S10.9 | Numbering fixed; unavailable originals remain unchecked (§5). |
| v3P6 | Connected incoming tail, positive displacement, spacelike qualification, original-profile restriction and $d=7$ rechecked. |
| v3E1 | A02g.4–6 sign, uniqueness, field-only and fixed-law limit checked in §3 and Appendix; scheme control v4P2. |
| S10b,d, .7 | Residual terminology, hypothesis map, coupling and chart distinctions pass in this scope. |
| S11b, b.1–3 | Simon, Parker–Simon, Jordan-frame and closed continuation comparisons checked at §5 locations only. |
| S12a / S10.5 | Physics lane and independent calculation below. Require separate same-digest correctness calculation; no inference about its outcome. |
| S12b | Metric reduction in draft §8.1 and separate hand reductions here; no replay or historical authentication. Distinct $u$-dependent calculation in §6, not the two-translation listing. |
| S12c | Individual dispositions above, not committee or human approval. No sibling request closed by this report. |

## Appendix. Independent runnable calculation

I ran the following self-contained standard-library calculation in isolated CPython 3.12.3. Reproduction command: `python3 -I -` with the block on standard input. No data files. It uses the specified positive pulse, original lens, dimensionless §6 clock, no arbitrary traceless stress and the $-18$ vector assignment for the split cases. It evaluates the mixed Lorentzian Ricci row and $rR_{ss}$ directly, **not** either mean kernel. I integrate away the scalar affine Hessian using the exact zero edge jets, use the Dirichlet form only for the total, and double the half-pulse Simpson integral. Printed optimization columns are amplitude, sector infimum, total and Planck observer sample times the respective species count. Triples are total, shifted sum and assigned field, in loop order. Binary floating results are diagnostics only. The last, independent integer calculation is for the journal polynomial, not the rest of its box.

```python
from math import exp, log, pi, fsum, e

def geom(d,F):
    h=(1/8+d/6)*F*F
    U=exp(-2*(F+h)); A=F+2*h; B=F+4*h
    return U,A,B,-6*U*(B+A*A)

def sample(d,mu,s):
    z=1/(1-s*s); p=-2*s*z*z; L=-2*(1+3*s*s)*z**3
    U,A,B,r=geom(d,mu*exp(-z))
    ss=-2*((B-A*A)*p*p+A*L)
    su=B+2*A*A; sx=-2*(B-A*A)*p
    h3=U*(sx*sx-2*ss*su)-(2/3)*r*ss
    return (-2*U*(A*p)**2,U*r*ss,U*h3,U*(ss+su))

def line(d,mu,q,n):
    # Composite Simpson; even in s, with zero jets at s=1.
    rows=[tuple((1 if j==0 else 4 if j%2 else 2)*v for v in sample(d,mu,j/n)[:3]) for j in range(n)]
    I,B,H=(2*fsum(v)/(3*n) for v in zip(*rows))
    return I,I+(1+q)*B/3,q*B/3-d*H

for d,unit in [(1,360*pi),(31/9,20*pi)]:
    lo,hi=0,.002
    for _ in range(55):
        f=(lo+hi)/2; U,A,B,r=geom(d,f)
        if max(-r,3*d*U*B,d*U*(B+2*A*A))>.01: hi=f
        else: lo=f
    eps=f*e/2
    print('opt %.10g %.10g %.10g %.10g'%(eps,1+r/3,line(d,eps,-1,600)[0],unit*sample(d,1.9*eps,.9)[3]))
for d,mu in [(31/6-.0001,1e-5),(31/6-.0001,.0008),(31/6,.0008),(7,.0001)]:
    for n in [300,600]: print(n,'%.8g %.8g %.8g'%line(d,mu,-9*d/31,n))
d=31/6-.0001
lo,hi=1e-5,.0008
for _ in range(40):
    mu=(lo+hi)/2
    if line(d,mu,-9*d/31,600)[1]>0: hi=mu
    else: lo=mu
print('transition %.9f'%log(mu/.0008))

from math import comb
N=512
# polynomial in r=s^2, j2=6r^2-2
coef=[2,12,-46,8,54,-20,6]
vals=[]
for i in range(N):
    # Scale by N^6, then convert each power coefficient.
    p=[sum(coef[m]*comb(m,j)*i**(m-j)*N**(6-m) for m in range(j,7)) for j in range(7)]
    vals.extend(sum(p[j]*comb(k,j)*(60//comb(6,j)) for j in range(k+1)) for k in range(7))
print(min(vals),max(vals),60*N**6)
```

Observed output:

```text
opt 0.002264616961 0.9966666667 -4.199886233e-06 -74.87368359
opt 0.001314291758 0.9980626445 -1.415242232e-06 -2.41420723
300 -8.1917661e-11 -4.3829739e-15 -1.447184e-09
600 -8.1917661e-11 -4.3829739e-15 -1.447184e-09
300 -5.243989e-07 1.6055612e-10 -9.2642069e-06
600 -5.243989e-07 1.6055612e-10 -9.2642069e-06
300 -5.2439891e-07 1.9102273e-10 -9.2643864e-06
600 -5.2439891e-07 1.9102273e-10 -9.2643864e-06
300 -8.1921468e-09 8.7219283e-09 -1.9608755e-07
600 -8.1921468e-09 8.7219283e-09 -1.9608755e-07
transition -1.837544284
78952524510550080 17293822569102704640 1080863910568919040
```

**Typesetting note from the review lead.** The reviewed lines 1–70 are recovered by removing the thin space after the bracket on line 32 of the journal. With that space the LF-inclusive SHA-256 is `802991ee68c5b3b6d9b328e4bb2e21edfcbaf15e22e324b5f52d0861c9d699cd`. The same typographical change in this report prevents the derivative factor from rendering as a link. Neither the mathematics nor the reviewed manuscript changed.
