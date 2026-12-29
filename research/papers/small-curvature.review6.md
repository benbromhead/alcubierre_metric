<!-- review: correctness 9ec42c65e46e51008f327f719444a80cdfe88b2a48da01e4344e8438a8c32892 -->
# A02 · R11 v4 · Independent correctness report

**Role:** correctness agent, not human peer review. **Verdict: retain the exact local-law theorem; HOLD external submission.** I found no counterexample to §§2–6, the active simple spectral branch, the two profile optima or the finite-amplitude sign change. The new journal argument survives the checks below, including the full trace term, but is **not a v4 result or a comparator result**. No priority or quantum-state verdict. Require independent clean comparison and human specialist assessment in quantum field theory on curved spacetime before submission.

## Abstract

For [v4](small-curvature.md), SHA-256 `9ec42c65e46e51008f327f719444a80cdfe88b2a48da01e4344e8438a8c32892`, the result is per triple $a<0$, $d=b/|a|>3/4$, $c>0$. It controls a scalar and real Ricci eigenvalues, not relative variation or all observers. At $c=.01$ and $d=1,31/9$ I get maximal amplitudes $.0022646170,.0013142918$, sector infima $.99666667,.99806264$ and axis averages $-4.1998862\,10^{-6},-1.4152422\,10^{-6}$ in the specified clock. These extrema concern the fixed profile, graphs and axis only; the integral decimals are quadrature. At $d=31/6-10^{-4}$ and $\varepsilon=.0008$ the residual-plus-assigned-field sign changes near $x=-1.838$, not the total or the assigned field sign. The complete generators occupy a null sheet in an extendible, geodesically incomplete chart. No nonzero amplitude meets the joint relative test with cutoff below one. Separately I checked A02e.3–8 under fixed nonzero coefficients, not uniformly at zero Euler coefficient.

## 1. Evidence and notation

I used the [six-draft requests](../../logs/002-six-draft-review.md) and [R ledger](../../logs/003-review-requests.md) (SHA-256 prefixes `4003a69e8c58`, `f7b883ed0645`), not a blanket closure annotation. [Reports 1](small-curvature.review.md), [2](small-curvature.review2.md), [3](small-curvature.review3.md) (`74a801efbeac`, `2bbf7634dc1e`, `719afd3b51ca`) assessed the first manuscript, not this one. [Correctness 4](small-curvature.review4.md) `1d4f26e3ea29c237ed263fb80679822686212eaf50b8062a33b79309c4fabe01` and [physics 5](small-curvature.review5.md) `fc39f1ee4123df576e46a0ac7a7c2c84a84c1c69de8a894c55a2e647cf107c7e` held v3 `e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322`. I checked the [v3 decision and continuation](../../logs/20261228T100002Z.md#small-curvature-review) [22] `ec90707e95cd92588baf1717a1f29906fba324885714537e12c599caf1511b55` and [split, E1 and D1](../../logs/20261228T190002Z.md) [23] `0aa5c2e0702a10b11b8f83881ae5d4916c1a921cb3cf13ddd2b31a1901054726`. Numbers [1]–[23] follow v4. Separate evidence:

* [16] [Wedge](../anec/round2/smallrest.md), SHA-256 `02128100bafbaf1ed62392e59ba8d9790b9aaee6bc1f7ca6bf0ca5eee21e831c`; [24] [mirror hand chart §4](../anec/round2/mirror.md#L64-L75) `286cb563d3430810ec7eb60ae19f96bb99292617b9e5d0f6a46f9266ad79a3e6`. Scratch calculations cited there are not relied on.
* [25] [29 December journal](../../logs/20261229T010002Z.md), **only** lines 1–70 with LF `bceba06f63a021eeb36d526da12a8964753224c854fba7b662a6a94acf4a7735` and 175–205 with initial blank line and final LF `33848a7090ca0aa14799bb04471a8d786642120d7157faa1eed95a4c33f4811f`. I treated them as propositions to test. No manuscript, report, note or proof code was run. Appendices A–B are my calculations.

| Symbol | Meaning in this report |
|---|---|
| $a,b,m,d,c$ | net coefficients, $m=\lvert a\rvert$, dimensionless $d=b/m$, scalar/spectral cap |
| $\eta,s,u,x,y$ | flat metric $-2ds\,du+dx^2+dy^2$ and its coordinates |
| $X,G,T^Q$ | residual $G-T^Q$, Einstein total, net prescribed term |
| $F,W,D,U$ | v4 pulse, exponent profile, $F\partial_F$, $e^{-2W}$ |
| $A,B,C,J,N,r$ | $DW,D^2W,B-A^2,B+2A^2,B+A^2,mR$ |
| $p,\ell,L,P,Q$ | v4 unit flat covector, $ds$, log-envelope second derivative and two nonmetric residual coefficients |
| $\Pi,T_y,q_\perp,v_\perp$ | normalized transverse pressures, proper-distance exponent derivative and its derivative |
| $\mathcal F,\mathcal F_q,q_{\rm sh}$ | net and compensator multipliers, assigned box coefficient divided by $m$ |
| $\mathcal I,\mathcal K,\mathscr H,\mu$ | affine total integral, curvature-weighted ratio, mean kernel divided by six, offset amplitude |
| $\alpha,\beta,K,\kappa_J$ | [25] normalized coefficients $a/m,b/m$, mixing constant, quadratic margin parameter |
| $f,\zeta,D_J,U_J,t_J,J_J$ | compact envelope (journal $P$), $1-s^2$, $\zeta^{-2}$, $u/D_J$, $\varepsilon fD_J$, $\zeta^4+j_1^2$ |
| $v,z,\Phi,M,Z_J,T_J,Y_J,V_J$ | journal linear and quadratic exponents, $(1+\alpha\Box_\eta)z$, null representative, normalized full coefficient, its $yy$ entry, positive matrix and potential parameter |

## 2. Reduction and attempts to reverse the signs

The convention in §§2–3 agrees with the exported curvature contraction, not its negative. Constant multiplication by $m$ leaves covariant Ricci and $G$ fixed and divides scalar, mixed Ricci and both covariant $H$ tensors by $m$. The contracted Hessian commutator in $\operatorname{div}H^{(1)}$ has the plus Ricci sign. In $\operatorname{div}H^{(3)}$ the Cotton-free difference contracted with $R^{ik}$ gives $(R_j{}^iR_{,i}-RR_{,j})/6$, canceling the other terms. Trace is $a\Box R-bE_4/2$, since in this class $E_4/2=R^2/3-R_{ij}R^{ij}$. Conservation is special to this use of the law, not a claim about arbitrary nonconformal geometries.

**Independent route to the tensor.** For any translation-invariant exponent $w(s,x)$ temporarily use $A=w_x,B=w_{xx},U=e^{-2w}$. Inserting the conformal connection into Ricci gives $R_{xx}=-3B,R_{yy}=-J,R_{su}=J,R_{ss}=-2(w_{ss}-w_s^2),R_{sx}=-2(w_{sx}-Aw_s)$, other independent entries zero. Thus $r=-6UN$, $\mathrm{tr}[(h^{-1}\mathrm{Ric})^2]=U^2(9B^2+3J^2)$: the extra entries only feed a triangular part. In the scalar Hessian the $xx,yy,sx,ss$ entries are $r_{xx}-Ar_x, Ar_x,r_{sx}-w_s r_x-Ar_s,r_{ss}-2w_s r_s$; the trace is $U(r_{xx}+2Ar_x)$. This reproduces $H^{(1)}_{xx}=-6Ar_x+18U(A^4-B^2)$, $H^{(3)}_{xx}=3UA^4$, and

$$
 X_{xx}-X_{yy}=-2C+\frac{\alpha}{3}(r_{xx}-2Ar_x+2Cr)-4\beta UCA^2.
$$

Here $\alpha,\beta$ are the coefficients after stripping the metric scale. For $w=W(F)$, $w_s=A(\log f)'$ and $w_{ss}=B((\log f)')^2+AL$. Writing $p=dx+(\log f)'ds$ and using $p\cdot\ell=\ell^2=0$ gives $X_{sx}=P(\log f)'$, $X_{ss}=P((\log f)')^2+QL$ and $H^{(3)}_{ss}=-4U[CA^2((\log f)')^2+ABL]$. The affine Hessian is not discardable here. Using $Dr=-6U(DB-2A^3)$ reduces the two coefficients to §7.1. At second order they are $24\gamma-6,12\gamma-4d$. The midpoint makes them strictly positive and negative, respectively; the Taylor radius in §3.3 gives half margins even as $d\downarrow3/4$ **for each fixed** $d$, not uniformly. The $L$ pole helps the sign and is killed by the flat jets at the edges. Null vectors $(1,z_0^2/2,z_0,0)$ isolate the second term at $z_0=-(\log f)'$ and the first at unbounded slope. The missing $ds=0$ class is parallel to $\partial_u$ and saturates. No compact cone assumption on the unbounded log jets is needed.

**R24v4D1 — correct the earlier report, not the branch.** In the order $s,x,y,u$ the mixed Ricci matrix is triangular, with diagonal $U(-J,-3B,-J,-J)$. Equivalently, $p^\sharp\otimes p$ is a rank-one projector annihilating $\ell^\sharp\otimes\ell$ on either side. Thus the normalized polynomial is $(\lambda+3UB)(\lambda+UJ)^3$. At active $F$ in the benchmark interval $3B-J=2C>0$; the second benchmark hits the **simple** eigenvalue, not the triple one. The latter has geometric multiplicity two when $AL\ne0$. At $F=0$ all eigenvalues coalesce; this argument does not assert distinctness there. In §5 the coarser Cartesian bounds $6\delta+10\delta^2$, $24\delta+24\delta^2$ give the claimed $16,48$ factors; four columns give 64 on a maximal vector component. No diagonalizability or control over arbitrary boosts follows.

**A02-N1.** On $0<F\le.002$ the stated $A,B,DB,DN$ bounds follow by substituting $151/216$ for the largest $\gamma$. The subtractive $2dCA^2/F^2$ term costs less than $.014$; the resulting lower estimate is $.327556$ and the upper estimate for $Q/(2UF^2)$ is $6\gamma-2d<0$. The derivative of $UY_0$ in $D$ is positive for $Y_0=B,N,J$ since $DY_0\ge F>2AY_0$. Trace dominates at one; $2N/B<2.005$ selects $3dUB$ at $31/9$. Appendix A proves the bracket signs by rational upper/lower bounds on $e^{-2W}$. The limiting $F_*$ is not attained at $\varepsilon_*=eF_*/2$, but every larger amplitude includes an interval just above it at $s=u=0$, whatever happens later. $D(UA^2)=2UAC>0$ makes the average most negative at this admissible endpoint. The §5 recipe with its envelope bound at least one gives improvement factors above 299 and 1350 via its last cutoff. No extremum over domain, profile, line, or affine rescalings follows; $\lambda\mapsto\sqrt m\lambda$ divides the average by $\sqrt m$.

## 3. Cut, clocks, completeness, extension

* At least one cutoff is on its plateau. Only a simultaneous zero collapses the gap. At zero of $\rho_+$ the square-root denominator is regular since $s>-3/2$; where the radial derivative of $H$ can be negative, $\rho_s=0$. Bounding $\rho_x^2\le4\rho$ and $\tilde r^2|\Phi'_{\rm graph}|\le1$ proves both graph inequalities by reflection. The sigmoid inverse divides by two **strict** gaps. The graph conormals $du-dh_\pm$ are future-nonnegative by completing a square in the causal slopes; adding $ds$ to their positive combination gives a timelike clock because the $du$ coefficient is positive. This also fixes orientation at $ds=0$.
* A bounded future clock bounds both nondecreasing summands separately, $u$ is bounded, and integrating $|\dot x|,|\dot y|,|\dot z_{\rm Cartesian}|\le\dot t_{\rm Cartesian}$ prevents lateral escape. The lower gap is bounded below by its initial value; the bounded log ratio then protects the upper gap. Reverse gaps for the past. This works for locally absolutely continuous curves, not merely smooth ones. Lower initial and upper final gaps protect the whole ambient diamond, proving causal convexity and compact diamonds independently of the coordinate criterion.
* $\Delta(0,0)=4\rho/(2\rho+4+\sqrt{16+\rho^2})\simeq.0112146$ for $\rho=e^{-2}/6$ is a coordinate width. Its collapse at $\log 2$ does not reflect an ambient singularity. A compact segment ending *on* the upper graph has half-open preimage; proper open image, not proper map. A fixed-base $u$ generator and a transversal timelike geodesic lose finite endpoints. Conversely a complete null image must be an entire straight line by bounded affine conversion; bounded $u$, nullity and both tail limits force constant $x,y$ and $u=0$. Exactly $x<\log2$ works, giving two labels and a **three**-dimensional sheet. On future timelike curves $u$ is strictly increasing even outside the lens. Along each such generator $k=U\partial_s$, $d\lambda=ds/U$ and $\int G_{kk}d\lambda=-2\int[(e^{-w})']^2 ds$ by parts; only the derivative needs compact support.
* For common graph scaling the maximum of $e^{-z_g}z_g^2(z_g-1)^2/6$ occurs at the larger root of $z_g^2-5z_g+2=0$. The allowed maximum scale is $4$ divided by that value, about $8.70491$, including equality. The large positive tail approaches saturation at fixed maximizing $x$, so larger scales produce a timelike graph at a **finite** point. Interior endpoints straddling it in a flattened timelike coordinate have a diamond missing its boundary limit. This proves necessity for that family, not just a failed clock. A fourfold widening preserves the pulse caps and positivity, including at the optima.
* The full pulse is null complete by $e^{2w}\ge1$. For unit timelike geodesics of $h$, $e^{2w}\dot s\ne0$ is constant, $x$ is concave in $s$, and $s$ stays bounded in finite proper time. A tangent-line upper bound on $x$ bounds $w,A$; the integrated $x$ momentum then bounds its speed and normalization bounds $\dot u$. Thus finite-time escape is impossible. Timelike chains in a connected extension propagate the image by uniqueness and timelike completeness, excluding a proper same-dimensional smooth extension. This is an **ambient** claim. At the first $C=0$, $1<A<2$ and $P/(2UA)=2A^3-12A^2+15A-6$ decreases from $-1$. Then $P-2Q\omega^2<0$ for sufficiently small positive $\omega$ on the stated null vector. This spoils the ambient residual; it need not happen immediately at the cut. An unrelated continuation is not excluded.

**A02f, v3P6.** For general $w(s,x)$ the reduction above gives $\Pi/3=U[A^2+U(B^2-2AB_x+(d+3)A^4)]$. Conservation gives $\Pi_x=-3A(\Pi-T_y)$, and large slope controls the **difference**, not the pressure. In proper distance $\dot q_\perp=v_\perp=UC$; a connected continuation of the incoming positive-$v_\perp$, negative-$\Pi$ tail cannot reach a first zero of $v_\perp$ since there $2q_\perp\dot v_\perp=q_\perp^2+dq_\perp^4-\Pi/3>0$. Thus $(e^{-w})_x\le-q_{\perp,0}$ and $d(v_\perp+3q_\perp^2/2)/dw>1/2$. For **positive** displacement, $|r|-|r_0|>3\Delta w$ bounds reach by $(1-e^{-(c-|r_0|)/3})/A_0$, with no positive reach at saturation. For $Y_\perp=v_\perp/q_\perp^2$, discarding the positive $1/(2q_\perp^2)-\Pi/(6q_\perp^4)$ gives the comparison polynomial $d/2-3Y_\perp-3Y_\perp^2/2$. Its positive zero and the initial value give the lower barrier, hence $d(1/q_\perp)/dl_\perp=-Y_\perp$ gives finite transverse distance. The spacelike geodesic additionally needs unrestricted product fibers; it is not a null-affine bound or a nonsymmetric no-go.

## 4. Residual, units and joint tests

Taking the metric term seriously gives $D[U(H_\eta+P)]=-3UAP$, with zero integration constant on the flat tail. Thus $H_\eta<-P$ in the active range. Positive analytic $P/F^2$ at zero makes the reconstructed scalar invertible there, and $\mathcal V=\varphi^2/(2m)+O(\varphi^3)$ follows because $H_\eta+P=O(F^3)$. The future null gradient $(U/m)\partial_u$ transports the density $QL$ and has zero divergence. The remaining scalar stress is conserved; nonzero $\partial_x\varphi$ yields its equation inside and flatness gives the equation across both edges. This is a realization of **only the residual**. The rest-frame density dominates the pressures, with two saturated transverse pressures. A boost orthogonal to the gradient toward $\partial_u$ suppresses the dust in the trace-reversed test, leaving $-\mathcal V<0$.

| Global test, on stated active lens unless noted | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Original residual, reconstructed scalar separately | yes | yes | yes | no |
| Null dust | yes | yes | yes | yes |
| $G$, $T^Q$ separately (also mirror and both full continuations) | no | no | no | no |
| $T_q$, $\mathcal T_q$ separately in §7.5; nonzero compensator | no | no | no | no |
| Zero compensator | yes | yes | yes | yes |
| Full ambient residual of pulse or small mirror | no | no | no | no |
| Small mirror residual (analytical strengthening) | yes | yes | yes | no |
| [16] proposals as scoped in v4 | hand claim only | unknown | unknown | unknown |
| [25] redesigned lens residual, if its choices below are made | analytical yes | analytical yes | analytical yes | analytical no |
| [25] lens $G$, $T^Q$ separately (thus also on any continuation) | no | no | no | no |
| [25] ambient residual (SEC already fails on lens) | unknown | unknown | unknown | no |
| Independently renormalized state | unknown | unknown | unknown | unknown |

Failure of NEC implies failure of WEC and SEC by the timelike limit and of DEC via WEC. The negative total integral supplies a point with $T^Q_{kk}\le G_{kk}<0$ under residual NEC; the comparison is not a tensor norm. In §7.5 nonzero split has both signs by the $2q_{\rm sh}(1-2\omega^2)F$ term at fixed slopes; zero split has a negative sum integral in the advertised cap regime. Subtracting a nonnegative residual preserves a negative null test.

**Scales.** With stresses multiplied by $8\pi G_N$, $u_P=\hbar G_N/(360\pi)$ and $(a_q,b)/u_P=(N_s+6N_D+\nu N_v,N_s+11N_D+62N_v)$ for real scalars, Dirac spinors and vectors, $\nu=-18$ or $+12$ as reported by [9]. Inverse-metric variation of $R^2$ gives $-H^{(1)}$, hence $\Delta a=-96\pi\ell_P^2\kappa_{\rm act}$ for the stated Lorentzian matter action. At fixed net pair the prescription change costs $-30N_vu_P$ in the compensator. An unshifted scalar has $a=b>0$ and misses this theorem. With $\Delta a=-2b$ for scalars or the unshifted $-18$ vectors respectively, $\sqrt m/\ell_P=\sqrt{N_s/(360\pi)},\sqrt{N_v/(20\pi)}$: first integer counts at one scale are 1131, 63 and at ten scales 113098, 6284. At the fixed optima the suprema of $(\ell_P^2|R|,\ell_P^2|\lambda_{\rm Ric}|)$ are $(11.3097,5.64546)/N_s$ and $(.365183,.182415)/N_v$. In contrast the specified observer sample gives $-74.8737/N_s,-2.41421/N_v$ (Appendix B), not an extremum. $\inf\mathcal F=299/300,.99806264$ respectively, not attained; $\min Z=1$ for the Ricci multiplier of v4. The assigned scalar and the two vector choices give $\inf\mathcal F_q=.993333\ldots,1,.99677$ respectively. None is the measured gravitational coupling of a complete theory.

**Joint cut.** $Dr/r,D^2r/r\to1$ on the left tail. Consequently $U(Dr/r)^2,U(D^2r+2A Dr)/r,\sqrt U Dr/r,U(D^2r-A Dr)/r$ all tend to one. Even with the scalar and spectral caps, every $0<\kappa<1$ fails at active points; the undivided zero tests do hold on the exterior. Absolute jets of any fixed order shrink; relative time variation instead diverges as $2|s|/(1-s^2)^2$. A fixed transverse stretch below or above one admits opposite choices of $\omega$ making $-2(1-\nu_x^2)(\nu_x^2-2\omega^2)F$ negative. The traced equation has **positive** geometric mass squared $1/m$. Its linear spatial exponential is removed by order reduction about sourceless flat GR; small amplitude is not a small-coupling expansion or a stability/fluctuation bound.

## 5. Critical factor, assigned field and remaining sectors

**C2/P1/P6/E1.** Moving a finite term is not changing the total. The assigned sum is $G-(1+q_{\rm sh})H^{(1)}/6$ in normalized units. The affine Hessian integrates away, and integration by parts against $r$ gives $\mathcal K=\langle r-Dr/A\rangle=6\langle\mathscr H\rangle$. Thus the ratio to the negative $\mathcal I$ is $1+(1+q_{\rm sh})\mathcal K/3$. The pressure inequality gives $r-Dr/A>3[1+v_\perp^2/q_\perp^2+(d-4)q_\perp^2]$ and $q_\perp^2\le c/12$, hence positive at $c\le3$. These are pulse identities, not identities for arbitrary continuations. $DB/A=1+6\gamma F/(1+2\gamma F)$ bounds $\mathscr H$ below one at $d=1$ and above one at $31/9$ on the entire benchmark interval. At zero split the first ratio is about $2.9991131$: **three is not a floor**. At $d=7$ the vector ratio $1-32\mathcal K/93<-1/31$ reverses sign, despite the compensator floor. The lower sign estimate in the $10^{-4}$ example is $12.451962>12.45$.

For the field alone, the $L$ term integrates with the derivative of $U^2AB$, giving the bracket $DB/A+(B/A)^2-5B+A^2$. A first $B=1/3$ would give $|r|\ge2e^{-2/3}>1$. For the two unshifted lists $q_{\rm sh}/d\ge-9/31$; at the lowest ratio the bracket after combination exceeds $22/31+1-146/93=13/93$. Multiplication by the **negative** total makes the assigned field average negative. This does not cover arbitrary finite subtractions.

At $d_*=31/6$, the coefficient $d_*-9/4=35/12$ in $\mathscr H-1$ gives $+(35/6)\mu^3\int f(f')^2$ for the first surviving sum. At $d_*-10^{-4}$ the required mean excess is $[1-18\cdot10^{-4}/31]^{-1}-1$. The actual lens has $F<.0006$; §7.5 gives the lower sign estimate $8.281788$, the other coefficient strictly negative, $3dUB<.00934$, $|r|<.00362$, $\mathcal F>.99879$, $\min\mathcal F_q=1$. The vector law gives $\sqrt m/\ell_P\simeq.10301\sqrt{N_v}$, not automatic Planck separation. The derivative bound $2.5<\mathscr H'<6$ is with respect to **ordinary** $F$. Differentiating the normalized measure adds a covariance of increasing functions, hence nonnegative. The rescaled moment lower bound $8/(27e)=.1090013159\ldots$ just clears $.109$. Therefore at $\mu=10^{-5}$ the excess is too small, at $.0008$ too large, and strict monotonicity proves one offset with arbitrary $y$. Appendix B integrates the unreduced Ricci square instead of the mean kernel. The opposite signs are at **fixed law on that lens**. Arbitrary caps via $d=d_*-\varepsilon/8$ change the law between lenses.

**Thresholds and mirror.** At $d=3/4$ the two cubic coefficients require simultaneously $\tau_3\ge5/24$ and $\tau_3\le11/96$. This is only an analytic exponential-profile obstruction. With $a\ge0$ the real exponential linear factor cannot vanish. For $b=0,c<3$, $X_{kk}=\mathcal F G_{kk}-\mathcal F''$ and the positive lower bound permit the log square of §7.6; the dilated derivative cost scales inversely with length and total integrability justifies the limit. At $a=0,b\ne0$ the normalizations do not apply.

After the mirror dilation the leading angular derivatives are $A_m=-z_m\sin\theta_m+O(z_m^2)$, $B_m=-z_m\cos\theta_m+z_m^2\cos2\theta_m$, $r=6z_m\cos\theta_m-18z_m^2\cos^2\theta_m+O(z_m^3)$. The transverse reduction in §2 above gives $US_{{\rm res},\theta_m\theta_m}=-3z_m^2+O(z_m^3)$ and the pressure difference $(9\cos2\theta_m-3)z_m^2+O(z_m^3)$ before multiplication by $U$. Angular periodicity makes the remainders uniform. The angular guard fits since $|x|<\operatorname{arcosh}2<2$ and $|\tan\theta_m|\le2|\theta_m|$. NEC tests every slope on the nonmetric two-block, so completing its square gives DEC and the suppressed-dust SEC violation, not an integrable scalar field. At $\pi/2$ the difference turns negative. The bounded periodic full extension is null and timelike complete by the same momenta argument and hence smoothly inextendible; the cut is not. The complete sheet uses $\cosh x<2$ and $u=0$; no timelike shortcut. At the crest the relative box tends to $-1$, despite any floor strictly below one. For [16, §§1–2,5], the axis budget $-6+4\beta(h_1'(0)^2-1/\alpha)$ follows by integrating the second variation below with $v=f h_1$; this is not an all-direction or uniform-remainder verification of those hand cases.

## 6. Separate journal attack — not additional v4 claims

**What v4 actually proves (C1/P3).** In [16, §3.4(e)] a unit-ball third jet derivative does not control a composition with quadratic velocity correction. For example $z\mapsto z^2$ has zero third derivative but $(t+t^2)^2$ has nonzero cubic coefficient. The $uu$ normalized second jet is $-C_u$, so the asserted unit ball is unjustified as well. v4 lines 682–689 correctly bound the third derivative by $M_{J,3}(L_1+2L_2)^3+6M_{J,2}(L_1+2L_2)L_2$ on the enlarged ball. With $t_J\le4e^{-2}\varepsilon$ the stated cap keeps half a **separately assumed** quadratic margin. This neither proves [16]'s decimal Lipschitz sums nor supplies that margin or the checked lens. [25] replaces these steps; it does not validate the original examples.

**A02e.3.** In flat derivatives let $S_v=dv\cdot dv$ and $W_v=v_{ij}v^{ij}$, with $\Box_\eta v=-\alpha v$. For the full second-order calculation use
$$
 r_1=6\alpha v,\quad r_2=-6(\Box_\eta z+S_v+2\alpha v^2),\quad
 (\nabla^2 R)^{[2]}_{ij}=r_{2,ij}-v_i r_{1,j}-v_j r_{1,i}+\eta_{ij}dv\cdot dr_1.
$$
The first Ricci row is $-2v_{ij}+\alpha\eta_{ij}v$. Squaring it and subtracting the $2R\operatorname{Ric}/3$ term gives $4(dv_n\cdot dv_n+\alpha vv_{nn})$ on a constant null vector. The Einstein and first-counterterm pieces sum to $-2\Phi_{nn}-10v_n^2-4vv_{nn}-2\alpha(S_v)_{nn}$. In particular the mixed metric term must be removed **before** comparing the $su$ entries. For the journal modes (here $h,k$ are the two transverse functions of [25]) $h'=-\alpha k$, $(\partial_x^2+\alpha)(xk)=2h$; $-2\partial_s\partial_u$ supplies the cancellation in $v$, and in $z$ cancels the terms from differentiating the journal’s $-C_u f^2$. At $u=x=0$, $v=f'$, $v_u=-Kf/2$, $v_{xx}=-(K+\alpha)f'$, $S_v=Kff''$. Differentiating before restriction gives $(S_v)_{su}=-K^2[(f')^2+ff'']/2$ and $(S_v)_{xx}=-K(2\alpha+K)ff''+2(K+\alpha)^2(f')^2$. For $ss$, $\phi''$ cancels the $ff^{(4)},f'f'''$ terms and leaves $2\kappa_J[(f'')^2+(f')^2+ff'']$. I obtain the journal's $su,uu,xx$ coefficients; for $(-1,-1/2,6)$ the pairs outside the $C_x$ term are $(-6,-12),(-48,60)$, not the raw numbers of [16] without its $yy$ correction.

**A02e.4–5.** Freeze the null boost at each point. Differentiating $fD_J^i j_i$ gives the displayed recurrence and $j_1=-2s,j_2=6s^4-2$. Applying the boost to derivatives, not differentiating the boost, removes one unit per $s$ index and adds one per $u$ index; substitution $u=D_J U_J$ leaves only nonnegative powers of $\zeta$ after extracting $t_J$ or $t_J^2$. Fourth derivatives of $z$ can require $j_6$. The boundary values are continuations of normalized coefficients, not physical stress at nonzero amplitude on the edge. With $r_s=s^2$, the normalized $ss$ bracket is $(6r_s^2-2)^2+(1-r_s)^4(4r_s+6r_s^2-2)$; Appendix A checks every Bernstein coefficient, minimum above $.073$, maximum 16. Adding $\eta$ to the normalized null representative puts ones in $yy$ and at least one in $xx$ by $J_J\ge1$, $|j_2|,j_1^2\le4$. The determinant lower bound is $.146\kappa_J(2C_u-5K^2/2)-L_0^2\ge1$ and the trace upper bound $32\kappa_J+2C_u$ controls the smaller eigenvalue. This argument would fail using a sign test on one direction only.

On the complex jet polydisc of [25], the monomial majorants bound both values and first derivatives; perturbing each jet by its frozen derivative costs at most twice the corresponding majorant before powers of $t_J$. With the stated radius all jet entries are within one. Flat contractions cost four terms; $\Box w+dw\cdot dw$ costs $8,12,20$ through two derivatives. Multiplying by $-6e^{-2w}$ costs at most $48,168,696$ times $e^2$. The null Hessian costs $(4\cdot696+8\cdot168)e^2$; adding $48\cdot16e^2$ and dividing by three gives $1632e^2$. The squared Ricci row and scalar cross term cost $(4096+512)e^2$. This recovers $M_0$ for the **null contraction**, not the full tensor. The linear auxiliary-variable coefficient at degree two in $t_J$ is the derivative by the chain rule, irrespective of higher auxiliary powers. Cauchy estimates give $L=M_0/\rho^2$, so two excursions of radius $e_0/(4L)$ lose at most $e_0/2$. The geometric tail at $t_J\le\rho/2$ is at most $2M_0(t_J/\rho)^3$, losing at most $e_0t_J^2/4$ at the proposed further cutoff. Thus [25] does supply an alternative explicit NEC bound without using the old sums.

**A02e.6.** The export uses $1-q\cosh x$ with plateau $1/2$; [24] uses $1-2q\cosh x$ with plateau $1/(2\cosh X_0)$. Substituting only the latter plateau into the export fails. Under uniform dilation by $\delta=X_0/\operatorname{arcosh}2$ the active band has $|x|<X_0$, $|u|\le\delta$. The independent field boost evaluates at $(s/\delta,\delta u)$, so $|U_J|\le\delta^2\le X_0$. This is an isometry **before** the chart pullback; shrinking the bump alone or treating the dilation as a fixed-law isometry is invalid. The pulled-back clock and causal proof survive positive conformal multiplication. Choose the cap after fixing the box and boost, using second jets on the compact active variables and independence of $y$. Uniform smallness of curvature follows, not uniformity in the boost. The odd axis term cannot be canceled by an even term. The entire line has flat tails, negative total average and strict timelike $u$ monotonicity.

**A02e.7–8: an independent full-trace test.** The following extra formula avoids inferring DEC from null data. At any point for these $y$-independent modes,
$$
 X_{yy}^{[2]}=2\Box_\eta\Phi+3S_v+(-7\alpha+2\beta)v^2+(4\alpha-2\beta)W_v .
$$
Indeed $G_{yy}^{[2]}=2\Box_\eta z+S_v$, $H^{(3)[2]}_{yy}=2(v^2-W_v)$ since the first Ricci norm squared is $4W_v+8v^2$. For $H^{(1)}$ use $-2\Box_\eta r_2-2dv\cdot dr_1+6v^2$ and $\Box_\eta S_v=2W_v-2\alpha S_v$. On axis $W_v=[K^2/2+(K+\alpha)^2]\,(f')^2$. Thus, after normalization,
$$
 T_J=-2C_xJ_J+3Kj_2+\left[-7\alpha+2\beta+(4\alpha-2\beta)\{K^2/2+(K+\alpha)^2\}\right]j_1^2.
$$
Appendix A checks this **with all metric terms** against all 16 entries for independent rational jets. In particular $\partial_{C_x}Z_J=2J_J(dx^2-\eta)$; $Z_{J,xx}$ itself is unchanged. For $Y_J=M+\eta$, $o=(\partial_s+\partial_u)/\sqrt2$ in the boosted basis, I obtain the simpler gap
$$
 V_J-Y_J(o,o)=-T_J-\tfrac12(M_{ss}+M_{uu}+M_{xx}),
$$
where $M$ is normalized. The mixed term cancels. Its slope in $C_x$ is $+J_J\ge1$, while $Y_J$ gains only a nonnegative $xx$ square. Thus the proposed increase gives gap at least one on the closed axis. No artificial energy sign can be obtained by adding a metric term to the **null** representative alone; it is the change of the actual $T_J$ that makes this work.

The whole linear variation vanishes identically. Extending $X/t_J^2$ through zero amplitude uses the entire finite-jet expression with two zero lower coefficients, not estimates on a moving observer. The positive eigenvalue lower bound for $Y_J$ and strict gap persist jointly on a compact neighborhood of the normalized axis for the final constants. For a covector with frame components $(p_0,\mathbf p)$ the trace-adjusted square has density $(p_0^2+|\mathbf p|^2)/2\ge |p_0||\mathbf p|$ for every observer; positive sums and $-V_J\eta$ preserve DEC. Trace reversal yields $Y_J(o,o)-V_J<0$. Exterior zero jets require no division. Both signs work algebraically: $K=-\alpha-2/\beta$ gives $\kappa_J=1$ even if $K=0$. No uniformity at $\beta=0$. Undo the constant scale last; reducing amplitude meets every fixed positive cap and floor below one. The box ratio tends to $-1/\alpha$ at fixed nonzero linear scalar. Other null generators at fixed active $s,x,y$ have finite affine conversion over a bounded $u$ interval even though $\partial_u$ is not generally affine. An ambient smooth extension exists, not a global energy or completeness theorem.

## 7. Primary text and static formal checks

* [1, Condition 1](https://arxiv.org/pdf/0705.3193) is about self-consistent semiclassical solutions, [4, (22) and following paragraph](https://arxiv.org/pdf/1002.4689) requires a state and classical stress on that geometry, and [13, (83) and following paragraph](https://arxiv.org/pdf/2003.01815) uses absolute convergence. The last is met; the first two are not established by choosing $X$.
* [3, §III (28)–(35),(37)–(39), §V](https://arxiv.org/pdf/0910.5925) has mixed weight $-4$, covariant $-2$, $\bar I=H^{(1)}$, $\bar H=-H^{(3)}$, scalar $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$. Their removal of a projected Hessian is integrated. For their Gaussian the quartic coefficient in $(1+a\Box_\eta)\omega$ after removing the Gaussian at $u=y=0$ is $4ab_0/r_0^2$; the second longitudinal derivative switches sign between zero and one radius. Prescribed-background violation is not the residual test. [17, Defs. 1.1–1.2, (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803) uses conformal embeddings preserving orientation and time orientation, the operator $-\Box+R/6$ and weights one and three. Causal convexity and global hyperbolicity permit the restricted flat kernel and its conformal transport, not a determination of finite stress subtraction or a Maxwell-state proof.
* [2, (2.8)–(2.9), §I.C (1.10)–(1.12), Table I](https://arxiv.org/pdf/gr-qc/9602052) prints the $B$ tensor with the v4 signs and free finite coefficients. Its reduced equations, incoming data and long-wavelength transversely smeared positivity are not this unsmeared line theorem. [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187) gives $+12\alpha$ for its trace variation; do not transplant that sign into the Lorentzian inverse-metric source. [9, (2.2) n. 2, (2.3)–(2.11), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232) uses positive signature and sphere curvature, minus Euler density with positive coefficient, and the two vector conventions above. Equatorial four-sphere continuation is not this pinched chart.
* [5, (2.3),(3.1), Theorems 1–2](https://arxiv.org/pdf/2106.09037) tests geometric null convergence, not residual NEC. The cut loses background completeness, the full exponent is bounded below but not above; the second theorem's complete-base alternative is consistent with geometric violation. [6, §II.A–C (3)–(5), Theorem 1](https://arxiv.org/pdf/1507.00297) uses a causally isolated tube, null convergence, finite adapted curvature and transverse derivative bounds and minimally coupled free massless Hadamard field there; no uniform negative congruence result transfers to this sheet.
* [10, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), [14, p. 3314 (26)–(29)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), [15, p. 1958 (33)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6): read the scans. Quantum origin does not by itself select perturbative constraints; the flat-vacuum retained-order constraint removes extra modes and the closed calculation shifts an existing cosmological constant. [11, §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002) substitutes lower-order radiation dynamics, dividing away from turns. [12, (3),(5)–(10)](https://arxiv.org/pdf/0708.0411) uses the opposite perfect-fluid signature and positive-$f'$ FLRW effective focusing. Moving $H^{(1)}$ left still leaves $-bH^{(3)}$ alongside the residual; these are not residual inequalities.
* [7](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [18](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [19](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [20](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615): APS PDFs returned 401; [21](https://www.sciencedirect.com/science/article/pii/037026938090670X) returned 403. **Equations unchecked.** No priority inference from abstracts or later accounts.

**Static exports.** I fetched the pinned public inputs for [full](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full) and [mirror](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror). All nine files per project matched the original exports; all seven input hashes per project matched both checksum list and receipt map. Both receipts in each case bind these exact two files:

| Target after `MasterConjecture.` / local plain, paranoid | Challenge SHA-256 | Main SHA-256 |
|---|---|---|
| `wgh_full` 139, 140 | `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242` | `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907` |
| `wgh_mirror` 374, 376 | `080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5` | `b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b` |

All four definition blocks through line 260 agree. Challenge 19–64 fixes curvature, Hessian and both local signs; 104–134 requires a differentiable everywhere-affine line, nonzero null tangent, and no compact future timelike join, not a ray. Lines 158–221 impose chart Lorentz congruence and timelike inverse time entry, global conformal representation without surjectivity, smooth symmetric conserved total and remainder, componentwise field equation, all null vectors for the latter, and **total** integrability before the sign. Lines 228–260 use nonzero real generalized eigenvectors and both endpoint limits under the respective bounded-clock assumptions on locally absolutely continuous causal curves. Lines 271–273 negate `MC` per triple; `sorry` there is the specification, not the proof. Full Main 4509–4572 assembles midpoint, pullback, scaling, bounds, clock and separate integrability/sign. Mirror Main 1131–1143, 2126–2134, 2614–2633, 2740, 2952–2959, 4435 onward encode the wave, angular guard, single-cutoff convention, chart and $a\sigma_{\rm mir}^2$ scale. Neither declaration encodes the later DEC, reach, finite optima, split, derivative, state or journal claims.

Both use `leanprover/lean4:v4.35.0`, `Challenge` against `Main`, only the named target, nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. Each receipt reports accepted/0 with nanoda and lean-default; paranoid additionally lists leanchecker-paranoid, lean4lean, con-leche and con-ron. The two resolved revision lists agree:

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

Mathlib `inputRev` is `v4.35.0` versus the full hash in Lake; resolved `rev` and reported export HEAD agree. Preserve that warning. Static checks of the dated public snapshots and reported receipt times give this UTC order in December 2026: 12th 04:21:19, 04:27:10 full finishes → 05:42:53 `09bb91e` manuscript `076796168de6ba8ef44c1aca3a98c8b64fa0afb0247fd7ddafa6f6100f22ebb7` → 09:11:40 `8c403a4` full backfill → 19:14:16 `fdf8f32` manuscript `26d03a1e43ed0aa77a81154fd30f0199c86032e8f02f043d6c900cba174cc098` → 13th 05:59:13, 06:07:11 mirror finishes → 07:27:40 `e867c76` mirror export → 28th 10:24:13 `1fa871d` v3 and reports 4–5 → current v4. This is not the pre-export development history. Unsigned local runs, sidecars and public bytes do not supply historical builds, raw logs, failed attempts or observed dependency checkouts. Require isolated independent comparison of both modes on both roots with exact checker builds, resolved checkouts, hashes, logs and exits per [replay instructions](../proofs.md); no replay performed here.

## 8. New objections and disposition register

1. **R11v4C1 (minor, abstract/§7.4).** The displayed sequence at $u=0$ is null, not the worldline of the stated observer. The unbounded frame component is correct. To establish the literal single-observer reading, take $x,y$ fixed and $u=(s-1)/2$ near $s=1$. This sits inside by the strict edge gaps, has normalized tangent $e_{\hat t}$, and gives the same divergence by $u$ independence. This is a Cartesian observer, not a claim of free fall.
2. **R11v4C2 (transfer safeguard, [25] only).** Do not reuse the explicit *null* cutoff after increasing $C_x$ or call it a quantitative DEC bound. Recompute the jet majorants for the final choice and use the compact full-tensor neighborhood, or independently bound its radius. The journal states the existence distinction correctly; the explicit $T_J$ and gap above are checks against silently dropping the metric term.
3. **R11v4C3 (minor, §7.6/[16] transfer).** State the two aperture conventions when referring to the repaired hand lens. The boost alone cannot correct an oversized transverse band. This is not an objection to the mirror root or to the v4 conditional Taylor lemma. [25] supplies a consistent alternative.

| Request | Disposition for the reviewed digest |
|---|---|
| R1 / R11c / v3P5 | Public statement, solution, pins, warning, configuration and order checked. Replay and unavailable historical evidence open, not inherited approval. |
| R2 / R11a | Addressed: abstract, §§2,7.1; signs, scales, finite choice and field counts above. Trace alone does not determine stress. |
| R3 / S02.2 | Negative joint result for pulse and mirror, not a general theorem; C1 above. |
| R4 / R11b / S02a / S02.1,4 | Proper image, widths, failed natural extension, sheet, incompleteness and symmetry-scoped reach addressed. General inextendible witness open. |
| R5 / A02-P1 / S01d as shared terminology | Residual named, separate equations, potential and edge regularity, global signs checked. No independent quantum realization. |
| R6 | Decline sphere test here; no hemisphere in this geometry. |
| R7 / S08d / S10a | Keep as technical support for Track B. A02 drops homogeneity, not a new FRW cell; A03 changes flat spatial geometry. Retain the flat-first common reduction elsewhere. |
| R8 | Open; human QFT-on-curved-spacetime specialist required. |
| R9 / S10c | Title and scope are mathematical, no propulsion claim or validated pipeline; stationary work separate. |
| S02b / S02.3 | Mass sign, order reduction, units and geometric versus matter modes addressed. |
| S02c / S02.5 / A02-N1 / R24v4D1 | Profile-only optima and clock checked. Active vector benchmark branch **simple**. Integrals numerical. |
| S02.6 | R11a–b addressed; R11c remains partial. |
| S02d / S02d.1 / R11-S02d.1 / S02.7 | Threshold, mirror, $b=0$ cutoff and unknown cells delimited. No journal promotion. |
| R11v3C1 | Conditional replacement correct; old hand estimate not established. Separate [25] alternative checked in §6 above. |
| R11v3C2 | Exact weighted ratio and both sides of three checked, asymptotic versus finite separated. |
| R11v3C3 | §2 now labels $d$ dimensionless; order and units of $a,b,m$ clear. |
| R11v3C4 | §8.1 gives versions, enabled assertions and expected silence. Scalar reduction explains absence of $L_s$; only transverse divergence is checked there. Listing inspected statically, not executed. |
| R11v3P1 | Trace, field assignment and compensating gravity distinguished. Scalar kernel route provided; finite term, physical dynamics and Maxwell stress not selected. |
| R11v3P2 | Observer sample and relative test included, validity not inferred; see C1. |
| R11v3P3 | Mirror analytical DEC/SEC, derivative failure and extension checks separated. No inference from the two-translation script to the hand sector. |
| R11v3P4 | Citation numbering repaired; five primary originals still unchecked. |
| R11v3P6 | Connected reach, incoming pressure, positive displacement and original-profile restriction now explicit. |
| R11v3E1 / R24v4E1 | A02g.4–6 assigned field sign, threshold and unique offset tested independently, fixed-law qualifier retained. |
| S10b,d,e / S08e | Coefficient map, residual, floor, amplitude versus joint, chart scope, notation and numbered references addressed; no unrestricted classification. S10.1–10 respectively map to R3, S10a, R9, R1, S12/R8, R2, S10d, S10e, S11, S10c. |
| S11a, a.1 / S11b.1–3 | Historical access open. Reduction, Jordan focusing and closed continuation checked directly above. |
| S12a | Correctness lane only. Require a separate physical-relevance calculation on the identical digest. |
| S12b | Reproducible component reduction and calculations below; static export audit is not clean replay. |
| S12c | Individual decisions here; no automated sign-off. |

## Appendix A. Independent exact calculation

Command: `python3 -` with the following standard input, assertions enabled (observed CPython 3.12.3, standard library only). Flat null basis, four dimensions, $u=x=0$ after differentiation. Independent rational envelope jets test the algebra, **not** global positivity; some test parameters deliberately fall outside the sign hypotheses. The first-crossing and Bernstein parts are exact integer/rational comparisons before printing. `H` is the Hessian coefficient, `D` the Ricci square. Both signs are tested without running supplied code.

```python
from math import comb
from itertools import product
from fractions import Fraction as F
# Axis jets in flat null coordinates. Jet keys are tuples of indices.
ix=range(4)
pairs=list(product(ix,repeat=2))
eta=lambda i,j: -int(i+j==1)+int(i==j>=2)
def box(f,*d): return f(*d,2,2)+f(*d,3,3)-2*f(*d,0,1)
def mul(f,g,*d):
    return sum(f(*(i for i,h in zip(d,p) if h))*g(*(i for i,h in zip(d,p) if not h))
               for p in product((0,1),repeat=len(d)))
def test(a,b,K,P):
    Cu,Cx=53,17
    kap=-3-2*b*(K+a)
    def v(*d):
        l,m,n=(d.count(i) for i in range(3))
        if 3 in d or m>1 or n%2:return 0
        h=(-a)**(n//2)
        return -K*P[l]*h/2 if m else P[l+1]*(h-K*n*((-a)**max(0,n//2-1))/2)
    def z(*d):
        l,m,n=(d.count(i) for i in range(3))
        def pp(i,j,r):return sum(comb(r,k)*P[i+k]*P[j+r-k] for k in range(r+1))
        p=lambda r:-Cu*pp(0,0,r)
        q=lambda r:-Cx*(pp(0,0,r)+pp(1,1,r))
        if 3 in d:return 0
        if m==n==0:
            return (-a*K*pp(0,2,l)+(b*(K+a)-1)*pp(1,1,l)-kap*pp(0,0,l)/2
                    -a*q(l)+4*p(l+2))
        if (m,n)==(1,0):return 2*a*p(l+1)
        if (m,n)==(2,0):return p(l)
        if (m,n)==(0,2):return q(l)
        return 0
    def dot(*d):
        return sum(eta(i,j)*mul(lambda *r:v(i,*r),lambda *r:v(j,*r),*d) for i,j in pairs)
    r1=lambda *d:-6*box(v,*d)
    r2=lambda *d:-6*(box(z,*d)+dot(*d))+12*mul(v,lambda *r:box(v,*r),*d)
    R=lambda i,j:-2*v(i,j)-eta(i,j)*box(v)
    S=lambda i,j:-2*z(i,j)+2*v(i)*v(j)-eta(i,j)*(box(z)+2*dot())
    H=lambda i,j:r2(i,j)-v(i)*r1(j)-v(j)*r1(i)+eta(i,j)*sum(eta(k,l)*v(k)*r1(l) for k,l in pairs)
    D=lambda i,j:sum(eta(k,l)*R(i,k)*R(l,j) for k,l in pairs)
    tr=lambda f:sum(eta(i,j)*f(i,j) for i,j in pairs)
    def X(i,j):
        g=eta(i,j)
        G=S(i,j)-g*(r2()/2+v()*r1())
        H1=2*(H(i,j)-g*tr(H)-r1()*R(i,j))+g*r1()**2/2
        H3=D(i,j)-2*r1()*R(i,j)/3+g*(r1()**2/4-tr(D)/2)
        return G+a*H1/6+b*H3
    p,u,h=P[:3]; J=p*p+u*u
    T=-2*Cx*J+3*K*p*h+(-7*a+2*b+(4*a-2*b)*(K*K/2+(a+K)**2))*u*u
    M={(0,0):2*kap*(h*h+u*u+p*h),
       (0,1):(5*K+a*K*K)*p*h+(2*K+a*K*K-b*K*(K+2*a))*u*u,
       (1,1):(2*Cu-5*K*K/2)*p*p,
       (2,2):2*Cx*J+(4*K+2*a*K*K)*p*h+4*K*(K+a)*(b-a)*u*u}
    for i,j in pairs:
        assert X(i,j)==M.get(tuple(sorted((i,j))),0)+T*eta(i,j)
count=0
for a,b,K in product((-1,1),map(F,[-2,'-1/2',1,3]),map(F,[-4,0,3,6])):
    for P in ([1,-3,2,4,1,-1,3],[3,5,7,-11,2,1,0]):
        test(a,b,K,list(map(F,P)));count+=16
print('axis entries checked',count)
# Outward rational test of the two first crossings
for d,l in [(F(1),16662),(F(31,9),9670)]:
    for side in (0,1):
        f=F(l+side,10**7); t=2*f+(F(1,4)+d/3)*f*f
        A=t-f;B=2*A-f
        bound=(1-t+t*t/2-side*t**3/6)*max(6*(B+A*A),3*d*B,d*(B+2*A*A))
        print(d,side,'%.9g'%float(bound-F(1,100)))
# Interval power-to-Bernstein map, applied to the normalized ss polynomial
c=[2,12,-46,8,54,-20,6]
lo=hi=None
for i in range(512):
    z=[sum(c[r]*comb(r,j)*i**(r-j)*512**(6-r) for r in range(j,7)) for j in range(7)]
    for k in range(7):
        val=sum(z[j]*comb(k,j)*(60//comb(6,j)) for j in range(k+1))
        lo=val if lo is None else min(lo,val);hi=val if hi is None else max(hi,val)
print(lo,hi,lo/(60*512**6))
```

Observed:

```text
axis entries checked 1024
1 0 -7.22438372e-08
1 1 5.28018705e-07
31/9 0 -1.89764972e-08
31/9 1 1.01592173e-06
78952524510550080 17293822569102704640 0.0730457588032456
```

## Appendix B. Independent numerical contraction

Command: `bun -` with the following JavaScript as standard input (observed Bun 1.4.5 in isolated evaluation). Binary64, reflected composite Simpson with **nonzero central endpoint** and zero outer jet. Use $G_{ss}$ directly, $\mathrm{Ric}_{su}=J$, $\mathrm{Ric}_{sx}=-2C(\log f)'$ and the vanishing integrated affine Hessian, not the integrated mean kernels. First line per optimum: $F_*,\varepsilon_*,\inf\mathcal F$, scalar and simple eigenvalue magnitudes and signed observer component in Planck units for one species. Then $\mathcal I,\mathcal K$ at two resolutions. Offset rows give $x$, then $(\mathcal I,\mathcal K,\int\mathcal T_{q,kk},\int T_{q,kk})$ at the two amplitudes per resolution; last row $d=7$. These are not interval enclosures; cancellation limits the transition precision.

```js
function jet(d,F) {
  const g=1/8+d/6, W=F+g*F*F, U=Math.exp(-2*W), A=2*W-F, B=2*A-F,
        J=B+2*A*A, r=-6*U*(B+A*A);
  return {U,A,B,J,r,cap:Math.max(-r,3*d*U*B,d*U*J)};
}
function zero(fn,a,b) {
  if (!(fn(a)<0 && fn(b)>0)) throw Error('not bracketed');
  for(let j=0;j<48;j++){let h=(a+b)/2;if(fn(h)>0)b=h;else a=h}
  return (a+b)/2;
}
function integrate(d,mu,n) {
  let I=0,R=0,H=0;
  for(let j=0;j<n;j++) {
    let s=j/n,z=1/(1-s*s),p=-2*s*z*z,L=-2*(1+3*s*s)*z**3;
    let {U,A,B,J,r}=jet(d,mu*Math.exp(-z));
    let G=-2*((B-A*A)*p*p+A*L), sx=-2*(B-A*A)*p;
    let weight=(j===0?2:j%2?8:4)/(3*n)*U;
    I+=weight*G; R+=weight*r*G;
    H+=weight*(U*(sx*sx-2*J*G)-2*r*G/3);
  }
  return [I,R/I,I+(1-9*d/31)*R/3,-3*d*R/31-d*H];
}
for (let d of [1,31/9]) {
  let F=zero(f=>jet(d,f).cap-.01,0,.002), eps=F*Math.E/2;
  let {r,U,B}=jet(d,F),scale=d===1?360*Math.PI:20*Math.PI;
  let s=.9,z=1/(1-s*s),p=-2*s*z*z,L=-2*(1+3*s*s)*z**3;
  let a=jet(d,eps*1.9*Math.exp(-z));
  let obs=scale*a.U*(a.J-2*((a.B-a.A**2)*p*p+a.A*L));
  console.log([F,eps,1+r/3,-scale*r,3*scale*U*B,obs].map(t=>t.toPrecision(8)).join(' '));
  for(let n of [1024,4096])console.log(integrate(d,eps,n).slice(0,2).map(t=>t.toPrecision(8)).join(' '));
}
for(let n of [1024,4096]) {
  let d=31/6-.0001;
  let x=zero(x=>integrate(d,.0008*Math.exp(x),n)[2],-4,0);
  console.log(x.toFixed(4));
  for(let mu of [.00001,.0008])console.log(integrate(d,mu,n).map(t=>t.toPrecision(5)).join(' '));
}
console.log(integrate(7,1e-4,4096).map(t=>t.toPrecision(6)).join(' '));
```

Observed:

```text
0.0016662120 0.0022646170 0.99666667 11.309734 5.6454602 -74.873684
-0.0000041998862 5.9973393
-0.0000041998862 5.9973393
0.00096700183 0.0013142918 0.99806264 0.36518291 0.18241506 -2.4142072
-0.0000014152422 6.0014669
-0.0000014152422 6.0014669
-1.8375
-8.1918e-11 6.0000 -4.3830e-15 -1.4472e-9
-5.2440e-7 6.0022 1.6056e-10 -0.0000092642
-1.8375
-8.1918e-11 6.0000 -4.3830e-15 -1.4472e-9
-5.2440e-7 6.0022 1.6056e-10 -0.0000092642
-8.19215e-9 6.00045 8.72193e-9 -1.96088e-7
```

**Typesetting note from the review lead.** The reviewed lines 1–70 are recovered by removing the thin space after the bracket on line 32 of the journal. With that space the LF-inclusive SHA-256 is `802991ee68c5b3b6d9b328e4bb2e21edfcbaf15e22e324b5f52d0861c9d699cd`. The same typographical change in this report prevents the derivative factor from rendering as a link. Neither the mathematics nor the reviewed manuscript changed.
