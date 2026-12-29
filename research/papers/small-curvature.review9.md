<!-- review: physics ba5c5f3b816f23e73e37353eaac2a55ad6199222d2c013e55fd92731ce13ad7a -->
# A02 / R11 · v5 · Independent physical-relevance review

## Abstract

**Retain the local-law result; revise the physical comparison; hold external submission.** I verified SHA-256 `ba5c5f3b816f23e73e37353eaac2a55ad6199222d2c013e55fd92731ce13ad7a` for [the complete draft](small-curvature.md). At cap 0.01 the two optimal fixed-lens amplitudes are about 0.002265 and 0.001314, with sector multiplier infima 0.99667 and 0.99806. Neither gives slow variation: both relative scalar tests tend to one. The conserved residual admits the stated classical realization, but the complete generators occupy a sheet in an extendible, incomplete spacetime. The sign reversal near coefficient ratio 31/6 is a property of an assigned **sum**, not the Einstein tensor, the field alone or a measured effect. The new analytical construction even permits the unshifted scalar signs; its scale can be extremely short in the incident frame despite negligible eigenvalues. It supplies algebraic dominant energy, not that residual's material equations. I find no refutation of semiclassical achronal ANEC, clean proof replay, priority determination or human specialist approval.

## 1. Evidence and notation

This is the physics lane only. I used the [six-draft brief](../../logs/002-six-draft-review.md) `4003a69e`, [register](../../logs/003-review-requests.md) `f7b883ed`, reports 1–7 (especially [6](small-curvature.review6.md) `7ee6c0d7`, [7](small-curvature.review7.md) `962f8d40`), [24] `36452901` including A02e.3–11 and the v4 decision, [26] `b8f50ae1` lines 167–171, and [29] `47977c6e` lines 5–102, 234–238. Short hashes are SHA-256 prefixes. Numbers [1]–[31] refer to v5's bibliography throughout. §6 below concerns **other bytes**, not extra v5 claims. The calculation in §9 is my own; no supplied code was run.

| Symbol | Meaning here |
|---|---|
| $a,b,m,d$ | net box and Euler parameters, $m=\lvert a\rvert$ (all length squared), $d=b/m$ dimensionless for $m>0$ |
| $u_P,N_s,N_D,N_v$ | $\ell_P^2/(360\pi)$; numbers of real conformal scalars, Dirac fermions and Maxwell fields |
| $G,T^Q,X$ | Einstein total, prescribed net local term, residual $G-T^Q$ |
| $a_q,\Delta a,q,T_q,\mathcal T_q$ | assigned field coefficient, $a-a_q$, $a_q/m$, assigned field tensor, $X+T_q$ |
| $\mathcal F,\mathcal F_q,Z$ | $1-aR/3$, $1-\Delta a R/3$, $1-(a+2b)R/3$ |
| $c,\kappa,\varepsilon,\mu$ | amplitude cap, relative derivative cutoff, pulse amplitude, line amplitude $\varepsilon e^x$ |
| $s,u,x,y,T,\lambda$ | ambient null and transverse coordinates, chart time, §6 dimensionless affine parameter |
| $F,W,U,D,A,B,C,J,r$ | $\mu f(s)$, exponent profile, $e^{-2W}$, $F\partial_F$, $DW,D^2W,B-A^2,B+2A^2,mR$ for the exponential pulse |
| $\mathcal I,\mathcal K$ | integral of $G_{kk}$, ratio of the integral of $rG_{kk}$ to it in that clock |
| $\hat a,\hat b,X_0,\delta_J$ | $a/m,b/m$, two-null box half-width and field boost parameter; subscripted jet quantities as in §7.6.1 |

## 2. Source, scales and the meaning of the split

Tracing in four conformally flat dimensions gives $-6\Box R$ and $R^2/3-R_{ij}R^{ij}=E_4/2$ for the two local tensors. In signature $(-+++)$ the geometric source is $8\pi G_N$ times physical stress and $\ell_P^2=\hbar G_N$ at light speed one. Thus $\operatorname{tr}T^Q=a\Box R-bE_4/2$. From [3,9],

$$a_q/u_P=N_s+6N_D+\nu N_v,\qquad b/u_P=N_s+11N_D+62N_v,$$

where [9] reports $\nu=-18$ for point splitting or zeta and $+12$ for dimensional regularization. The inverse-metric variation of $\int\sqrt{-g}R^2$ per volume is **minus** the printed $H^{(1)}$; the matter stress definition multiplies by $-2$. A positive action coefficient $\hbar\kappa_{\rm act}$ therefore contributes $\Delta a=-96\pi\ell_P^2\kappa_{\rm act}$. Moving that term to gravity yields $\mathcal T_q=G+\Delta a H^{(1)}/6$, **not** a second total at fixed Einstein equation. Holding $a$ fixed when switching vector lists requires $\Delta a\mapsto\Delta a-30N_vu_P$. Changing the prescription without compensation changes the inference for $X$.

The real scalar of [3] gives $a_q=b>0$: the exponential $d=1$ case requires $\Delta a=-2b$. There $\sqrt m/\ell_P=\sqrt{N_s/(360\pi)}$; the $-18$ vector with zero shift has $d=31/9$, $\sqrt m/\ell_P=\sqrt{N_v/(20\pi)}$. One (ten) Planck lengths require 1,131 (113,098) scalars or 63 (6,284) vectors. Unshifted $+12$ vectors miss the negative-$a$ sign. No nonnegative list gives $b<0$. These are length comparisons, not an effective-field-theory validity argument.

**Fixed witnesses (§§5–7.1).** The mixed Ricci map has eigenvalue $-3UB$ on the spacelike $p$ direction and $-UJ$ on its complement up to a nilpotent part. The first is **simple** for $C>0$, since $3B-J=2C$. For $F\le.002$ the stated quadratic bounds give $P/(2UF^2)>.32$ and $Q<0$; $D(UY)=U(DY-2AY)>0$ for $Y=B,J,B+A^2$. The first crossings of $6U(B+A^2)$ and $3dUB$ respectively control the two optima. The open upper endpoint $2\varepsilon/e$ admits equality of the supremum with the cap; any larger amplitude includes failures. $D(UA^2)=2UAC>0$ optimizes the negative integral on the **fixed** axis. No absolute optimum over clocks, pulse shapes or cuts. The draft's rational brackets are bounds; its quadratures, observer values and offset decimals are not.

| $d$ | $\varepsilon_*$ approximately | $\inf\mathcal F$ | $\sup\ell_P^2(\lvert R\rvert,\max\lvert\lambda_{\rm Ric}\rvert)$ approximately | $\ell_P\mathcal I_{\rm in}$ approximately |
|---|---|---|---|---|
| 1 | .002264617 | $299/300$ | $(11.31,5.645)/N_s$ | $-2.825\,10^{-4}/\sqrt{N_s}$ |
| $31/9$ | .001314292 | .99806264 | $(.3652,.1824)/N_v$ | $-2.244\,10^{-5}/\sqrt{N_v}$ |

Neither infimum is attained; $\min Z=1$. The split infima are $1-.02/3$ for the scalar and $1,\simeq.99677$ for the two vector assignments. These are sector derivatives, not measured gravitational constants. In the incoming flat tail $-g(\partial_s,e_{\hat t})=\sqrt m/2$, so $\lambda_{\rm in}=\sqrt m\lambda/2$ and $\mathcal I_{\rm in}=2\mathcal I/\sqrt m$; divide by $8\pi G_N$ for physical stress. Using $\sqrt m\lambda$ instead halves this answer. The original mirror clock uses $\sqrt a\,\sigma_{\rm mir}$, not its transverse scale $\sqrt a$. At $s=.9,e^x=1.9$, $mR_{\hat t\hat t}=U[J-2(Cp_s^2+AL)]$ gives the draft's roughly $-74.87/N_s,-2.414/N_v$ in Planck units. One vector is already large in this frame; no boost optimization is required.

**Residual realization (§7.2).** The transverse divergence gives $U(H_\eta+P)=-3\int_0^F UAP\,dv/v<0$ with the zero exterior constant. Thus $d\varphi=\sqrt P\,p$ and $\mathcal V=-U(H_\eta+P/2)/m$ reproduce the whole nondust tensor, not just its null representative. $P/F^2$ extends positively through zero, giving a single-valued smooth potential on the field range with $\mathcal V''(0)=1/m$. The physical scalar is $\varphi/\sqrt{8\pi G_N}$. The null gradient generator $(U/m)\partial_u$ has zero divergence and transports $QL$; separate dust conservation leaves the scalar equation wherever $\varphi_x\ne0$, and flat edge jets extend it through zero. This is a tuned classical model; no continuation of its potential or matter evolution for arbitrary perturbations follows. In the dyad frame two pressures saturate the density bound, the third lies between minus the density and zero. Boosting orthogonally to the gradient toward the dust generator suppresses dust but leaves negative trace-reversed scalar contribution $-\mathcal V$.

**Split attack (§7.5; [22, A02g–g.3], [23, A02g.4–6]).** Only after affine integration can one remove the scalar Hessian. Integration by parts against $r$ gives the positive-weight mean $\mathcal K=\langle r-Dr/A\rangle$. Hence the sum divided by the negative total is $1+(1+q)\mathcal K/3$. At $q=0$ it is below three for $d=1$ and above for $31/9$ because $DB/A=1+6\gamma F/(1+2\gamma F)$ puts the two kernels on opposite sides of one. Three is a limit, not a lower bound. The zero-field-box split can use 18 scalars and one $-18$ vector, not pure scalars. At $d=7,\varepsilon=10^{-4}$, $q=-63/31$, $\mathcal K>3$ makes the ratio $<-1/31$ despite $\mathcal F_q\ge1$. The field alone remains negative: before the first $B=1/3$ crossing ($2e^{-2/3}>1$ excludes it for $|r|\le1$), the worst species ratio $q/d=-9/31$ gives the lower kernel bound $22/31+1-146/93=13/93$ after removing $2dU$. This does not cover arbitrary finite field subtractions.

For $-18$ vectors at $d=31/6$, the order-two sum cancels but the next coefficient is $+(35/6)\int f(f')^2$. At $d=31/6-10^{-4}$, $\varepsilon=.0008$, $\sqrt m/\ell_P\simeq.10301\sqrt{N_v}$, $\mathcal F>.99879$, $\min\mathcal F_q=1$. The target mean excess is between .000058 and .000059; $6\cdot10^{-5}/e$ is below it and $2.5(.0008)8/(27e)$ above. The increasing kernel and increasing logarithmic weight derivative give nonnegative covariance, so the zero is unique in $x$ with arbitrary $y$. The fixed-law compensated $+12$ assignment has $q=6d/31>0$ and no zero. The arbitrarily small cap sequence changes $d$ between lenses.

**R11v5P1 · application sensitivity (minor addition, §7.5).** Even much smaller reallocations than switching the vector list matter. At fixed net law the change of $q$ that zeros the sum is $-3\int\mathcal T_{q,kk}/\int rG_{kk}$, same clock in both integrals. I find approximately $-2.68\,10^{-5}$ and $+1.53\,10^{-4}$ at the two sample amplitudes (§9). Report this sensitivity or an equivalent ratio next to the almost-cancelled numbers. It measures assignment dependence, not state evolution, fluctuations or a theoretical error bar. The existing sign proof does not depend on the small numerical difference.

## 3. Geometry, variation and energy tests

The graph inequalities make both $u-h_\pm$ nondecreasing. The lower initial gap and upper final gap trap every ambient diamond; on a bounded-time tail the two monotone terms of $T$ have limits and control the opposite gap. The inverse chart therefore supplies endpoints. The image is proper open, not a proper inclusion map (half-open preimage of the compact vertical segment). Its central null-coordinate width is about .011215. Maximizing $e^{-z_g}z_g^2(z_g-1)^2/6$ gives the common widening limit $8.70491\ldots$; above it the late conormal is spacelike at a finite point and a timelike-boundary diamond loses a limit. This is sharp for common multiplication only.

Bounded affine conversion and $u$ force complete lines to have constant $u,x,y$, then the graph tails force $u=0$. Exactly $x<\log2$ survives, with free $y$; the three-dimensional union is not a tube. Strict increase of $u$ along timelike curves protects achronality even uncut. Finite vertical null intervals and short timelike crossings show chart incompleteness. For the exponential ambient metric, $e^{2w}\ge1$ gives null completeness; conserved $e^{2w}\dot s\ne0$ and concave $x(s)$ bound momenta on finite timelike intervals, giving timelike completeness. Short timelike chains in both orientations exclude a proper connected smooth extension of **that ambient metric**, not of its cut. At $C=0$, $1<A<2$, the cubic multiplying $2UA$ decreases from $-1$; $P-2Q\omega^2<0$ for sufficiently small $\omega>0$. The full extension fails residual NEC. In the redesigned two-translation end [22, A02f–f.3], the matched tail fixes negative initial pressure; NEC controls its difference from the other pressure, not its absolute sign. A first zero of $v_\perp$ would require positive derivative there. Integrating the consequent $q_\perp$ and $v_\perp/q_\perp^2$ barriers gives the stated strict positive-displacement cap and finite transverse proper reach. Only with unrestricted product fibres does the spacelike geodesic conclusion follow. No general exclusion of symmetry-breaking ends.

The relative tests are undivided at zeros. Since $r=-6F+O(F^2)$, both invariant ratios and the two transverse frame ratios approach one on the left; no positive amplitude passes both caps for $0<\kappa<1$. The sequence $u=0$ is null; the repaired $u=(s-1)/2$ lies inside near the exit, has fixed Cartesian position and samples the same divergent logarithmic derivative. It need not be geodesic. Changing the transverse exponential rate gives the factor $(1-\nu_x^2)(\nu_x^2-2\omega^2)$ of either sign unless $\nu_x=1$. Small absolute jets at fixed order are compatible with failure of every such relative test. The trace mode for $a<0$ has mass squared $1/m$; it is not the reconstructed scalar and not a massive quantum species. Vacuum order reduction loses it if the entire higher derivative term is perturbative. A leading gravitational $R^2$ operator need not be reduced this way.

| Tensor and domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ and $T^Q$ separately, exponential, mirror, two-null cuts and their stated full continuations | fail | fail | fail | fail |
| $X$ on each of those cuts, established small ranges | yes | yes | yes | fail |
| Reconstructed scalar, exponential cut | yes | yes | yes | fail |
| Its null dust | yes | yes | yes | yes |
| $X$ on each natural full continuation | fail | fail | fail | fail |
| $T_q$, $\mathcal T_q$ separately on §7.5 lenses; nonzero compensator | fail | fail | fail | fail |
| Zero compensator | yes | yes | yes | yes |
| [16] original hand examples, $X$ | claimed, unchecked | unknown | unknown | unknown |
| [16] $G$; $T^Q$ conditional on residual NEC and negative line | fail | fail | fail | fail |
| §7.6.2 negative-sign endpoint dust $X$ | yes | yes | yes | yes |
| Same endpoint $G,T^Q$ separately | fail | fail | fail | fail |
| Independently prescribed quantum state; unproved matter continuations | unknown | unknown | unknown | unknown |

A negative total integral implies $T^Q_{kk}\le G_{kk}<0$ somewhere when $X$ obeys NEC. This compares contractions, not norms. The $2q(1-2\omega^2)F$ tail test defeats pointwise positivity even for positive sum averages; for $q=0$ use the negative integral. Null failure excludes WEC and SEC by limits, DEC via WEC.

## 4. Sign map and new quantitative construction

**Profile and mirror.** The exponential boundary would require both $\tau_3\ge5/24$ and $\tau_3\le11/96$. This is not a sign theorem for other modes. For the mirror, the narrow angular band satisfies the exported guard. In angular coordinates the transverse pressure begins at $-3z_m^2$ and the pressure difference at $(9\cos2\theta_m-3)z_m^2$. NEC controls the whole nonmetric two-block by arbitrary slope; completing its square yields DEC and the suppressed-dust SEC failure, not exactness of a scalar gradient. At $\pi/2$ the difference reverses. Bounded periodic exponent and first derivatives give complete ambient null and timelike geodesics and the same inextendibility argument. The cut is incomplete, with complete achronal sheet $u=0,\cosh x<2$. The crest box ratio tends to $-1$. Neither its sign of $b$ nor slow variation follows from large species counts.

**A02e.3–8, v5 §7.6.1.** The old third-jet bound [16, §3.4(e)] misses both the size of the jet path and its second derivative. The repaired chain rule includes $6\,\mathrm d^2\mathscr X[\mathcal J',\mathcal J_2]$; it is conditional on a separate margin. I do not accept the old decimal sums or infer uniform NEC from the off-crest integrated budget. The new route does not need them. With $\Box_\eta v_J=-\hat a v_J$, the entire linear tensor vanishes. Using $\Box_\eta S_v=2W_v-2\hat a S_v$, I obtain the quadratic trace

$$6\Box_\eta\Phi_J+6S_v+4(3\hat a-\hat b)W_v+4(\hat b-6\hat a)v_J^2.$$

Subtract the trace of the nonmetric representative and divide by four to recover the displayed $yy$ coefficient. Thus $\partial_{C_x}Z_J=2J_J(dx^2-\eta)$ on the divided axis; the raw $xx$ does **not** increase. The gap increases by $J_J\ge1$. This check is essential for DEC. Freezing the boost before differentiation permits the stated weight count through $j_6$; no finite edge boost is asserted. The $ss$ bracket bound $1/64$ gives $(M_J)_{ss}\ge1/32$ and $(M_J)_{uu}=32(L_J^2+1)$, enough for determinant at least one. The trace ceiling gives $e_J$. Increase $C_x$ before estimating the final jets.

**Full radius.** On the auxiliary complex bidisc the entry bound is at most $2\rho_J(B_{J,1}+B_{J,2})<1$. Flat contractions have four summands. The scalar combination and first two partials cost $8,12,20$; after differentiating the exponential the second scalar derivative costs $6(20+4\cdot12+6\cdot8)e^2=696e^2$. The connection adds at most $3\cdot168e^2$. Cancelling conformal factors in the metric terms gives $2448e^2$ for $H^{(1)}/6$ and $4160e^2$ for $H^{(3)}$, below the stated allowances. No use of a null-only bound. Cauchy's $t_J^2\omega_J$ coefficient controls the quadratic derivative; the two coordinate moves together and the geometric remainder each cost $\tau_J/2$. Removing the metric representative costs at most twice the entry error, so the matrix loses at most $8\tau_J$ and the gap at most $5\tau_J$. Each trace-adjusted covector square has energy at least the magnitude of its flux; the positive potential preserves DEC and violates SEC on $o_J$. Exterior zero stress requires no division. This is a sufficient radius, not an optimum or a uniform limit at $b=0$.

The mirror export has $1-q_\pm\cosh x$ with plateau $1/2$; [25, lines 64–75] uses twice the cutoff and plateau $1/(2\cosh X_0)$. The fixed-lens dilation and separate reciprocal field isometry give $|U_J|\le\delta_J^2\le X_0$. Dilation is not a fixed-law isometry. The odd axis term survives, and the new $s$-clock yields $1/\delta_J$ times the unboosted integral, not invariant amplification. The finite vertical affine cost does not require $\partial_u$ itself to be affine. The same sheet argument now gives $|x|<X_0$; smooth graph crossing still defeats timelike completeness. On the axis at fixed nonzero amplitude the nonlinear derivatives carry at least two bumps, so $m\Box_gR/R\to-1/\hat a$ at the edge.

**Ambient attack (A02e.9–11).** At $x=0$, $w_u=p_b$, $\partial_u p_b=D_b$, the null Hessian uses $R_{,uu}-2p_b R_{,u}$. Inserting $R=-6e^{-2w}C_b$ and combining the $R\operatorname{Ric}_{uu}$ term leaves $C_{b,uu}-6p_b C_{b,u}+6p_b^2C_b$. The signed fifth coefficient is $2(3\hat a-\hat b)D_b'D_b^3$. At $\hat b=3\hat a$, $C_{b,uu}=-2D_b'p_b-4D_b\partial_s p_b$ and $p_b\partial_u l_b-D_bl_b$ is constant in $u$; the surviving slope is $-6\hat a D_b'D_b$, not zero. One tail fails residual NEC. Gaussian decay gives finite null affine cost with divergent scalar curvature at both tails. In the reflection plane $1/4\le s\le1/2$, $D_b<0,D_b'>0$ uniformly. For positive slope $p_b^*=ds/du$, the log derivative is $2w_u-2w_sp_b^*\le-2\sigma_bu$ at large $u$. Its Gaussian bound gives displacement at most $p_b^*(u_0)/(2\sigma_bu_0)<1/4$ and finite proper time even using $e^w\le1$. Uniqueness keeps the slope positive at finite $u$ and boundedness gives continuation throughout every finite interval. The cubic divergence is uniform there. This proves a timelike escape, not global maximality. Minkowski causal structure and axis achronality survive; no regular $C^2$ endpoint on these escapes.

**R11v5P2 · substantive physical comparison (§§2, 7.6.1, 7.7).** Explicitly cross-link the two-null family to the **unshifted** $a=b=N_su_P>0$ assignment. It misses the main theorem, not the analytical DEC construction. Here $\Delta a=0$, $\mathcal T_q=G$, and $T_q=T^Q$ also averages negatively by residual NEC. The linear trace operator is now $\Box_g+1/m$ (negative mass squared in this signature), not §7.4's positive mass squared. This is not a stability proof. The scalar vacuum transport and a matched local prescription are relevant here, but a choice of renormalized stress, the status of an algebraic residual as classical matter, validity of unreduced dynamics and fluctuation control require separate assessment. Add an incident-frame scale, not just the cap; §6 below checks one independent candidate. Do not transplant §7.2's material equations.

## 5. Pure axes and prior geometry

For $b=0,c<3$, $X_{kk}=\mathcal F G_{kk}-\mathcal F''$ permits division by a positive function. Completing the logarithmic square leaves cutoff cost inverse in dilation length; total integrability justifies the limit, without a Cauchy assumption. For $a=0$ no such normalization by $m$ is available.

For [29, A16g–k], lowering one index in [30] and applying the mixed polynomial gives the stated type I gaps and type II derivative multiplying dust. Type III's signed cubic tilt cannot be canceled by the quartic dust; at zero derivative the remaining square has the Euler sign. For negative $b$ a bad spatial gap requires $4c\ge3+2h_E$; WEC additionally needs $u_E\ge6$. At equality a strict negative Ricci contraction persists on an open set, forcing the two constant eigenvalues; Codazzi then makes the timelike eigenfield parallel, contradicting its nonzero Ricci eigenvalue. These inclusive NEC/WEC thresholds 3/4 and 3/2 are domain claims, not jet claims. DEC's sum test gives $-4x_E\ge6+2h_E+d_0+9/d_0\ge12$; without a bad gap negative dust needs $u_E=-i-j\ge6$. Thus $c<3$ suffices, not equality.

For positive $b$, real gaps have factor at least $1-2c$. The type IV plane must resonate; its screen gaps are positive and its plane value negative, so WEC need not exclude it. For $c<1/2$ the real part lies below $-c$, forbidding collision with real spectrum. **One point with wholly real spectrum**, not merely a real eigenvalue, suffices on a connected chart. DEC excludes IV through $3/2-\sqrt{3/2}$ by the larger screen gap and strictly nonzero imaginary part. On the resonance branch $G,T^Q$ fail all four pointwise tests by the two plane null directions and residual NEC; $X$ has NEC/WEC, DEC excluded at that small cap, SEC holds there since its trace-reversed timelike minimum has sign of the sum of the two screen pressures (each gap exceeds twice the density there). These are conditional algebraic statements, not a global example. The flat target formula [5] gives $0=\operatorname{Ric}_{kk}+2(\Omega\circ\Gamma)''/(\Omega\circ\Gamma)$ without a global inverse. Positive concavity forces constancy on a complete line, and all-null completeness forces flatness **if** convergence holds.

At $c=3,b<0$ the substitution in [31] gives linear Siklos profile $-4r_E$, not a new geometry or an added cosmological source. The square-zero perturbation gives $P_E(-3)=0,P_E'(-3)=-1$; the axis integral is $-16/3$ with $d\lambda=U_E^{-2}ds$ in normalized units. Simple zeros make changing-$s$ chords complete, vertical rays have zero contraction, and flat causality gives achronality. Null chains exclude connected $C^2$ extension. As an extra analytical check, for unit timelike motion in the normalized Siklos coordinates, conserved covariant momenta give $\dot r_E^2=-r_E^2+r_E^4(2p_{v_E}p_{s}^{\rm Kil}-p_y^2-4r_Ep_{v_E}^2)$, where $p_s^{\rm Kil}$ is the Killing momentum and $p_{v_E}\ne0$. This traps the radius away from zero and infinity and bounds all velocities, giving timelike completeness there too. A changing-$s$ chord ends at a finite flat timelike boundary: the intrinsic-diamond interpolation of [29, lines 234–238] forces an exterior point in any proposed globally hyperbolic recut retaining it. Hence this is neither a small-cap nor a Cauchy counterexample.

**R11v5P3 · clarify the derivative test on the pure axis (§7.6.2).** With $a=0$ the literal §7.4 scalar inequalities have zero left sides and are vacuous. Name $|b|$ in place of $m$ for a nontrivial slow-variation question, including both undivided zero tests. The constant scalar endpoint passes even this replacement, not a bound on the full Ricci jet. Keep the everywhere-IV positive-sign case and large-cap Cauchy plus DEC problem open.

## 6. Separate evidence only — not v5 or a comparator result

I verified the LF-inclusive [21:00 journal](../../logs/20261229T210002Z.md) excerpts **1–36** `3a3d3e5dcdfff2589bef446b805e9cdc8a80283e71a0152f87b08f20c4eb0598` and **105–128** `bf79ba817921741ec4221194b9ebafb1387c1f97aaf027ac850ef797b1261970`.

**A02i.2–4.** On the connected axis component the first open interval of cap failure blocks later allowed values by continuity; openness excludes the first equality since $F_x=F$. At optimum this gives exactly $x<\log2+s^2/(1-s^2)$ in the pulse. A pre-existing inside route from the early axis to a point of the connected fibre interval is essential. Equal-time interpolation has convex speed constraint; compact path image makes the inside parameters open, intrinsic diamond compactness makes them closed. A two-leg route through the forbidden surface then imposes the stated cost bound. Conversely the source set at $u=0$ has closed causal futures and pasts: bounded endpoints bound transverse separation and divergence of the cutoff prevents escaping source sequences. Their complement is causally convex, the axis component inherits compact diamonds and retains the entire allowed open fibre interval. The map to a specific smooth exported clock is **not** proved. This proper restriction is extendible, with incomplete vertical null and timelike geodesics; the axis remains complete and achronal.

The stationary equation in the excerpt follows from differentiating the squared cost numerator over the available time. Its right side decreases for $2\log2>1$ while the left increases. At zero the stated quadratic gives a width about 1.951676, not proper length or increased amplitude. My bisections (§9) agree; $r_{\rm opt}\sim\log2/(4t)$ gives $2tH(t)\to(\log2)^2$ (here $t$ labels the fibre's $s$). This excludes a parallel open bundle on *any* such recut, not by itself all tilted congruences. Compare [32, §5.1 Lemma 5.2 p.26](https://arxiv.org/pdf/2501.05856#page=26), developing-map diamond images in the universal Einstein universe, and [33, §3 Fact 3.1](https://arxiv.org/pdf/2602.02194), causal convexity implies global hyperbolicity in Minkowski space; neither supplies the cost optimum.

**A02h.2.** At a smooth timelike crossing $v=\dot s(\tau_*)>0$, $1-s^2\sim2v(\tau_*-\tau)$ and $\dot x$ is bounded. The signed scaled logarithmic derivative tends to $-1/(2v)$. Local free fall through each interior edge event exists by smoothness, not every observer reaches it. Vanishing absolute jets do not imply a detector signal.

**A02e.13–13a.** Independently substituting $(\hat a,\hat b)=(1,1)$ gives $K_J=-3$, coefficient pairs $(-6,0),(6,0)$, $C_u=10027.25$, initial gap $12\zeta_J^4+6j_2-10016-(M_J)_{ss}/2$. It is at least $-10052$, so final $C_x=10065$ suffices. The recurrence costs $4(3i)+8i+2$ per step; products at total index six cost at most $958313664$ before Leibniz factors. The prefactor sum is $95378.625$; multiplying by $2\cdot64\cdot958313664$ stays below $1.28\,10^{16}$. For the linear jet, even $[2+1.5(12+2)]958313664<10^{11}$. The stated $10^{17}$ majorant, $M_*<50000$, $\tau_J>10^{-6}$ justify $X_0=10^{-47},\varepsilon=10^{-65}$ at $c=.01$, $|aR|<3.84\,10^{-46}$, real spectral products below $5.12\,10^{-46}$, $\mathcal F>1-1.28\,10^{-46}$. The two-null cut and extension rows of §3 apply. No material equations follow.

At pre-boost $s=-1/2$, $j_3=25/16$ and $f'''\simeq2.314159$. The $10^{18}$ correction bound after unfreezing is ample: the bracket in $R_{ss}$ differs from $\varepsilon f'''$ by less than $2\cdot10^{-112}$. I get $R_{ss}\simeq-8.0273\,10^{29}$ and incident-unit $\ell_P^2R_{kk}\simeq-3.6314\,10^{33}/N_s$. The clock scale $\delta_J\sqrt m$ reaches $\ell_P$ at about $1.9615\,10^{97}$ species. This is frame-specific, not a minimum for the model. Independently, even the **recipe** in v5 at this coefficient pair forces a very thin transverse segment: at $s=0$ the initial gap is $-10018$, so $C_x\ge10031$; the normalized second $xx$ jet at the support limit has modulus $4C_x$. Consequently $\rho_J\le1/160500$ and $X_0\lesssim3.045\,10^{-22}$ by the recipe. At fixed $s=u=y=0$ the physical transverse length is at most $2eX_0\sqrt m$ since $|w|\le1$. Even that loose upper bound needs roughly $4.13\,10^{44}$ scalars to reach one Planck length. Neither scale is necessary for differently bounded constructions. The box ratio still tends to $-1$ regardless of species.

**R11v5E1 · A02i.5–7, still outside v5.** I verified [lines 129–152](../../logs/20261229T210002Z.md#L129-L152), LF-inclusive SHA-256 `a603b1ce91998ea848316909eaae4554dd3a288d293687ebf6211e253fae1dbd`. This passes my analytical check and **defeats a generalization** of the original sheet claim. Denote the new radial label by $r_c>0$, tilt by $v_c$ with $|v_c|<1/8$, and $Q_c=(x-1/2)^2-2su$. At $x=1/2-r_c+sv_c,\ u=-r_cv_c+sv_c^2/2$ the Jacobian in the two labels has determinant $r_c$, $Q_c=r_c^2$, and the quadratic in $v_c$ has derivative $r_c$ at the chosen root. Thus there is one smooth branch, even at $s=0$, and the connected parameter domain maps diffeomorphically onto an open cut. The metric reduces to $(dr_c-s\,dv_c)^2+dy^2+2r_c\,ds\,dv_c$. Substituting the excerpt's coordinate identification into [34, Podolský–Beláň §2, Fig. 1 and (8), (11)](https://arxiv.org/pdf/gr-qc/0404068#page=3) reproduces the flat limit, not the clock or residual test.

For a future causal tangent the numerator of $-r_c\,dv_c$ is nonnegative by completing a square in $v_c$ (when $ds=0$, $dx=0$). Inversion in the three projected coordinates has differential a positive multiple of a spacelike reflection, preserving the time cone. Thus $s+u$, $(s+u)/Q_c$ and $-\operatorname{artanh}(8v_c)$ are nondecreasing, with timelike sum differential. Bounded sum on a tail bounds each term; ambient convergence follows from bounded flat time. A nonzero null projected limit would blow up inverted time; the projected origin is spacelike separated from every interior projection. The bounded last term excludes the tilt edges. Together with the strict constant slope along each fibre, this verifies both endpoint tests and a global clock chart, not just a time orientation.

In the pulse $x<5/8<\log2$, so all original pointwise cap and residual tests persist. Each fixed-label tangent $(1,v_c^2/2,v_c,0)$ is flat null and straight. Flat tails give both infinite affine lengths; ambient null separation gives achronality. The positive nonconstant bump has logarithmic slope $p_s+v_c$, so the negative Dirichlet integral holds throughout this open congruence, uniformly away from zero on compact label boxes only. Residual NEC gives a negative **net local** average too, without identifying a state. The finite vertical interval at the centre and smooth extension still defeat null and timelike completeness; the original ambient failure and edge derivative remain. This does not supply [6]'s parallel-transport tube, even on the incoming flat side, or geometric convergence. **Revision:** qualify “not an open tube” in the abstract and §7.7 explicitly by “on our original cut”; the width obstruction in A02i.4 concerns parallel lines only. Do not append this hand evidence to either root.

## 7. Primary checks and verification boundary

I opened the following passages, not just abstracts. These are scope comparisons, not a comprehensive novelty search.

- [1, Condition 1](https://arxiv.org/pdf/0705.3193) requires a self-consistent semiclassical solution; [4, (22) and following paragraph](https://arxiv.org/pdf/1002.4689) requires a quantum stress in that background and a classical source obeying energy conditions. [13, (83) and next paragraph](https://arxiv.org/pdf/2003.01815#page=28) uses absolute convergence on inextendible geodesics. Flat tails give compact affine support here.
- [3, (3), §III (28)–(35), (37)–(42), §V](https://arxiv.org/pdf/0910.5925) gives affine weight two, mixed stress weight minus four, $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ with matching Ricci sign. Their integrated Hessian deletion is not pointwise. The Gaussian's transformed polynomial has quartic coefficient $4ab_0/r_0^2$; where it is nonzero the second null derivative changes sign between $v=0,r_0$. No all-null small-amplitude shortcut. They explicitly do not enforce self-consistency.
- [17, Definitions 1.1–1.2, (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803) transports the conformal operator, propagator and microlocal spectrum for oriented, time-oriented globally hyperbolic conformal embeddings. The causally convex cut permits vacuum restriction; test weight three and volume weight four give kernel weight minus one on each leg. This is not the differentiated stress subtraction. [9, (2.2) n.2, (2.3)–(2.11), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232) uses positive signature, positive sphere curvature, minus Euler and Dirac counts; the continuation is closed de Sitter from a four-sphere equator. The trace list does not fix a traceless stress. [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187) gives its $+12\alpha$ trace shift; [2, (2.8)–(2.9)](https://arxiv.org/pdf/gr-qc/9602052) prints the matching tensor with free coefficient. Do not import an action sign from a tensor label.
- [5, (2.3), (3.1), Theorems 1–2](https://arxiv.org/pdf/2106.09037) tests geometric convergence, not $X$. The cut base is incomplete; the full exponential has exponent bounded below on complete flat space and violates convergence, consistent with Theorem 2. [6, §II.A–C (3)–(5), Theorem 1](https://arxiv.org/pdf/1507.00297) uses null convergence, an isolated controlled tube, finite adapted curvature and transverse derivatives through order three, and a free massless minimally coupled field there in a Hadamard state. Its uniform-negative-convergence exclusion does not apply to the sheet or the failing geometric null sign.
- [2, §I.C (1.10)–(1.12), Table I](https://arxiv.org/pdf/gr-qc/9602052) uses reduced order, restricted incoming data, long wavelengths and transverse smearing. [10, p.3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes quantum origin from imposing perturbative constraints; [14, p.3314 (26)–(29) and discussion](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) removes extra degrees at retained order about flat vacuum, expressly not every background; [15, p.1958 (33)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) shifts an existing cosmological constant on the closed branch. The scans' OCR is imperfect; I use the explicit branch discussion, not an independent transcription of every coefficient. [11, §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002) substitutes lower-order radiation equations at first order in $\hbar$, dividing away from turns. [12, (3), (5)–(10)](https://arxiv.org/pdf/0708.0411) uses opposite-signature perfect fluid, positive Lagrangian derivative and effective FLRW focusing. Moving the box term leaves $X-bH^{(3)}$ on the right, not $X$ alone.
- [30, §2.1 (2.9), (2.11), (2.16), (2.18)](https://arxiv.org/pdf/1702.05915) gives two-upper-index orthonormal forms, not the polynomial thresholds. [31, §4 (33)–(35)](https://arxiv.org/pdf/0812.4944#page=6) identifies the linear profile at $2\lambda_{\rm Siklos}^2=1$, geometric $\Lambda=-3$ in normalized units. Its Einstein null radiation has opposite sign to the residual.
- **Unchecked:** [7](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [18](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [19](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [20](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned 401 at APS and Harvest; [21](https://www.sciencedirect.com/science/article/pii/037026938090670X) article and PDF returned 403. Obtain readable Brown–Cassidy, Fischetti–Hartle–Hu, Anderson I/II and Starobinsky originals before comparing equations, state, branch and counterterms or asserting priority.

**Static archive.** I retrieved the public [full](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full) and [mirror](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror) exports. All 18 matched local text, all seven inputs per project matched receipt digests and checksum lists. Challenge/Main prefixes through line 260 agree across all four. `Challenge:273` is a specification stub, not a proof.

| Target; internal plain/paranoid accepted, exit 0 | Challenge SHA-256 | Main SHA-256 |
|---|---|---|
| `MasterConjecture.wgh_full` 139/140 | `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242` | `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907` |
| `MasterConjecture.wgh_mirror` 374/376 | `080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5` | `b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b` |

Challenge 19–64 fixes curvature and signs; 104–134, 158–191, 199–221 require a smooth Lorentzian time chart, global conformal representation without surjectivity, both conserved stresses, all components and residual null directions, affine whole-line nonzero tangent, no timelike joins and **total** integrability. Lines 228–260 test real generalized eigenpairs and both endpoint implications for locally absolutely continuous causal curves. Lines 271–272 negate the universal statement per coefficient/cap triple. Full Main 4509–4572 and mirror Main 4435–end use the corresponding scales, NEC kernel, clock and separate integrability and negativity; mirror 1131–1143, 2126–2134, 2622, 2740, 2952–2959 fix its guard and cut. Neither target demands DEC, a state, slow variation or completeness of every geodesic.

Both configurations compare Challenge to Main on the single named target with nanoda and `Classical.choice`, `Quot.sound`, `propext`. Reports name nanoda and lean-default, additionally leanchecker-paranoid, lean4lean, con-leche and con-ron in paranoid mode. Toolchain `leanprover/lean4:v4.35.0`; both manifests resolve Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` and the same eight other full revisions (prefixes plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`). Preserve the `inputRev=v4.35.0` versus Lake full-hash warning. Export HEAD and positive sidecars do not authenticate binaries.

I matched public manuscript hashes in §8 order: 12 Dec full finishes 04:21/04:27 UTC → `09bb91e` / `07679616` (reports 1–3) → challenge backfill `8c403a4` → `fdf8f32` / `26d03a1e` (unpaired); 13 Dec mirror finishes 05:59/06:07 → export `e867c76`; 28 Dec `1fa871d` / `e71d079a` (4–5); 29 Dec `b61cee2` / `9ec42c65` (6–7); now this v5 digest. Both backfill Challenge hashes match. Dates/order are the recorded chronology, not authenticated pre-export history. Historical runs are **internal-only, not replayable as historical environments** from these artifacts. Require clean isolated comparisons of both roots in both modes with observed dependency and checker builds, outputs and exit codes. §8.1's metric reduction is reproducible in form for $w(s,x)$: the scalar loses all $s$ jets before the Hessian, explaining the missing $L_s$ substitution. It checks transverse divergence only. I inspected but did not execute it. Require a clean rerun and retain the distinct full-component two-null calculation [27, Appendix A] alongside §7.6.1; neither algebra nor numerical agreement is Lean.

## 8. Dispositions on this digest

| Request | Finding and action |
|---|---|
| R1 / R11c / v3P5 / S10.4 | Static access, definition map and order pass §7; clean replay and historical evidence remain open. |
| R2 / R11a / S02.6 / S10.6 | Main abstract, §2 and §7.1 numerical regime and signs pass; add the positive-pair comparison P2 above. |
| R3 / S02.2 / S10.1 | Negative joint tests checked for all three small-cap families. No universal rigidity; clarify pure axis P3. |
| R4 / R11b / S02a / S02.1, .4 | Proper image, width, complete sheet, failed extensions and symmetry-scoped obstruction checked §3. No general inextendible small witness. |
| R5 / A02-P1 / S01d, S01.2 shared terminology | Residual fields, potential, edge equations and separate energy rows checked. Do not infer matter from DEC elsewhere. |
| R6 | Decline here: no hemisphere or spatial sphere. |
| R7 / S08d, S08.3 / S10a, S10.2 | Keep as technical support for Track B. A02 drops homogeneity; A03 changes spatial curvature. Keep the flat-first FRW map separate. |
| R8 / S12c | Open. Require a human QFT-on-curved-spacetime specialist on subtraction, source, stability, fluctuations, validity and priority. No automated approval. |
| R9 / S10c, S10.3, S10.10 | Mathematical physics, not propulsion, a second FRW classification or a verified discovery pipeline. Keep stationary work separate. |
| S02b, .3 | Geometric mass sign and order reduction addressed; extend sign contrast as P2. |
| S02c, .5 / A02-N1 / R24v4D1 | Fixed optima and affine normalization checked; active vector branch simple. Samples not enclosures. |
| S02d, d.1, .7 / R11-S02d.1 | Profile boundaries, mirror, both nonzero signs and pure axes separately checked §§4–5. Old hand boxes not endorsed. |
| R11v3C1 | Conditional chain rule repaired; new majorant bypasses [16] rather than validating it. |
| R11v3C2 / v3E1 / R24v4E1 | Finite versus limiting ratio, strict field sign, equality cubic and fixed-lens offset pass §2. Retain P1 sensitivity. |
| R11v3C3 / S10d–e, .7–8 / S08e, .8 | Dimensionless ratio, distinct clocks, sector multiplier, sheet and numbered sources now explicit. |
| R11v3C4 / S12b | §8.1 versions, assertions, silent success and reduction scope stated; no execution claim. Preserve distinct two-null reduction, revision order and replay gap. |
| R11v3P1 | Trace, state transport and finite assignment separated; no Maxwell expectation or selected prescription. |
| R11v3P2 | Observer sample and derivative failure checked, not a validity cutoff. |
| R11v3P3 | Mirror DEC versus SEC, extension, angular and clock scales checked separately from [16]. |
| R11v3P4 / S11a, a.1 / S10.9 | Numbering fixed. Five unavailable originals remain unchecked, §7. |
| R11v3P6 | Matched tail, connected reach, strict positive displacement and product qualification pass; split restricted to original pulse. |
| R11v4C1 | Repaired single observer at fixed Cartesian position passes; freely falling refinement separately in §6. |
| R11v4C2 | New component radius uses final transverse coefficient, includes metric terms and controls the DEC gap. |
| R11v4C3 | Two cutoff conventions and dilation versus boost correctly separated. |
| R11v4P1 | Observer and incident factor of two pass, including mirror conversion. |
| R11v4P2 | Compensated vector control removes the sign change at fixed net law; checked independently below. |
| R11v4P3 | Exceptional boundary cancellation and finite timelike escape pass §4, not an overall maximality proof. |
| R11v4E1 | A02e.3–11 checked analytically in §4, not appended to either formal theorem. |
| R11v4E2 | Restricted pure-Euler implications and no-Cauchy recut checked §5. Unrestricted IV and large-cap Cauchy plus DEC stay open. |
| S10b / S11b, b.1–3 | Physical dictionary, reduction, Jordan-frame and closed continuation comparisons at §7 locations only. |
| S12a / S10.5 | Physics calculation below. Require independent correctness work on these exact bytes; no inference about another current reviewer. |

No sibling disposition changes. P1–P3 above are **R11v5P1–P3**, not objections to the exported roots.

## 9. Independent runnable calculation

I ran the following self-contained JavaScript in isolated Bun 1.5.0 eval, capturing `console.log`. Reproduce with `bun -` on standard input. Binary64 diagnostic only. For the exponential pulse I integrated the **unfactored Ricci row** with $s=\tanh z$, trapezoids on $[-4,4]$, and separately the Dirichlet identity. $R_{su}=J$, $R_{sx}=-2Cp_s$, $d\lambda=ds/U$; only the integrated Hessian was removed. Rows 1–4: total directly, total by parts, assigned sum, field alone, compensated sum, zeroing change in $q$, for $\mu=10^{-5},.0008$ at each resolution. Row 5: conservative scalar recipe ceilings for $X_0,\delta_J,\varepsilon$ and species comparison for the transverse length. Rows 6–9: separate A02i squared minimizing radius and positive endpoint. Row 10: A02e.13 recurrence bound, prefactor sum, third bump derivative, leading boosted component, incident Planck coefficient before dividing by species, and clock count. The analytic sign, margin and correction bounds above are independent of floating-point cancellation.

```js
const {exp,cosh,tanh,sqrt,acosh,PI,log}=Math;
const fmt=v=>v.toExponential(6), show=(...v)=>console.log(v.map(fmt).join(' '));
function bench(d,mu,n) {
  const ga=1/8+d/6, h=4/n, q=-9*d/31, alt=6*d/31;
  let I=0, R=0, H=0, neg=0;
  for(let j=-n;j<=n;j++) {
    const z=j*h, s=tanh(z), l=cosh(z)**2, F=mu*exp(-l);
    const a1=F+2*ga*F*F, b1=F+4*ga*F*F, p=-2*s*l*l;
    const U=exp(-2*(F+ga*F*F)), wt=U*h/l*(Math.abs(j)==n?.5:1);
    const r=-6*U*(b1+a1*a1), g=-2*((b1-a1*a1)*p*p-2*a1*(1+3*s*s)*l**3);
    const rsu=b1+2*a1*a1, rsx=-2*(b1-a1*a1)*p;
    I+=wt*g; R+=wt*r*g; H+=wt*(U*(-2*g*rsu+rsx*rsx)-2*r*g/3);
    neg-=2*wt*(a1*p)**2;
  }
  const sum=I+(1+q)*R/3;
  show(I,neg,sum,q*R/3-d*H,I+(1+alt)*R/3,-3*sum/R);
}
for(const n of [400,800]) for(const mu of [1e-5,8e-4]) bench(31/6-1e-4,mu,n);
const cu=45/4+16*(25**2+1), xMin=12+1+10018;
const rMax=1/(4*(1+4*xMin)), tau=1/(32*(48+2*cu));
const xmax=tau*rMax**2/(4*(40+6700*exp(2)));
show(xmax,xmax/acosh(2),exp(2)*xmax*rMax/4,360*PI/(2*exp(1)*xmax)**2);
for(const t of [0,1,10,100]) {
  let lo=0,hi=1,r; const L=log(2);
  for(let i=0;i<60;i++) {
    r=(lo+hi)/2;
    if(4*r*(t+r)<(L+(1-L)*r*r)*(1-r*r))lo=r;else hi=r;
  }
  show(r*r,(L+r*r/(1-r*r))**2/(2*(t+r)));
}
let coeff=1;
for(let i=0;i<6;i++) coeff*=20*i+2;
const delta=1e-47/acosh(2), jet=25/16*(16/9)**3*exp(-4/3);
const Rss=-2*1e-65*jet/delta**2;
show(coeff,6.5+3*10065+6.5*cu,jet,Rss,1440*PI*Rss,360*PI/delta**2);
```

Observed output:

```text
-8.191766e-11 -8.191766e-11 -4.382946e-15 -1.447184e-9 -4.095866e-10 -2.675202e-5
-5.243989e-7 -5.243989e-7 1.605561e-10 -9.264207e-6 -2.622738e-6 1.530301e-4
-8.191766e-11 -8.191766e-11 -4.382969e-15 -1.447184e-9 -4.095866e-10 -2.675216e-5
-5.243989e-7 -5.243989e-7 1.605561e-10 -9.264207e-6 -2.622738e-6 1.530301e-4
3.044916e-22 2.312083e-22 3.504526e-27 4.127173e+44
1.563163e-1 9.758380e-1
2.217945e-2 2.229958e-1
2.991473e-4 2.400188e-2
3.002717e-6 2.402244e-3
9.583137e+8 9.537863e+4 2.314159e+0 -8.027252e+29 -3.631443e+33 1.961535e+97
```
