# R20 · Cauchy charts · Independent correctness review 13

<!-- review: correctness e5a502844497a2cbeb02e4409139382be2be88827f7e2b1396e2f3d81600b5f2 -->

## Abstract and decision

**Mathematical pass on [v7](cauchy-chart-counterexamples.md); hold external submission.** I independently hashed the assigned draft to `e5a502844497a2cbeb02e4409139382be2be88827f7e2b1396e2f3d81600b5f2`. No correctness change required in the three counterexamples or the new cut results. The signs concern a specified unreduced local law: the integral of the effective total is negative, not necessarily that of matter after removing a gravitational term. The throat has $r\ge1$ and $|\alpha R|=32/3$ at its neck; the negative-$\beta$, zero-$\alpha$ wave has spectral amplitude $3/2$ on the AdS side; the shifted wave has $\alpha\ge0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$, simple amplitude $>9/11$ everywhere and divergent transverse ends. **None** survives the joint $9/11,10^{-2}$ test, even after the specified wave recuts. Chart existence, analytic extensions and the journal tests are different claims. I did not run a proof, execute any supplied program or consult a current co-review. This is neither human peer review nor a clean replay.

My principal attacks were on the interpolation inside a non-causally-convex cut, the two-line detour with unequal slopes, tangent versus test-direction signs, and the timelike maximum. I get three further analytic consequences: **C13.1** local parallelism in the AdS union, **C13.2** a proper-time obstruction for *all* timelike curves in either original lens, and **C13.3** an exceptional offset for the model term's tangent sign. **C13.4** below gives a quantitative proper-time comparison. These identifiers are local to this report, not project or receipt numbers.

## 1. Evidence and notation

I used the original exported evidence, not the assigned copy as a source for the previous revision. Below, short hashes are SHA-256 prefixes unless identified as public revision IDs. I checked the [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/cauchy-chart-counterexamples.md&per_page=100), fetched and hashed the five public versions, and recovered v1 in memory from public v2 and the **text data** at [011, lines 97–115](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#r20--revision-history-and-evidence). The recovered file is not a separately authenticated commit.

| Draft | Public revision → digest | Earlier correctness / physics reports |
|---|---|---|
| 1 | recovered → `becb7dc8d90a` | 1 `81fc5bf7e923` / 2 `072ca015155a` |
| 2 | `73387c733b90` → `8d43cbdf2bfc` | 3 `aa04dc490927` / 4 `e8750fcd35f5` |
| 3 | `a1d557c745da` → `31ceb7f62550` | [5](cauchy-chart-counterexamples.review5.md) `b8c73adef09d` / [6](cauchy-chart-counterexamples.review6.md) `5af7e2dc8f4b` |
| 4 | `c1b15f5dd0b1` → `94d748ebf8d8` | [7](cauchy-chart-counterexamples.review7.md) `e1f7b3bd59b4` / [8](cauchy-chart-counterexamples.review8.md) `f3619a045167` |
| 5 | `e0714ad13019` → `1593bded85df` | [9](cauchy-chart-counterexamples.review9.md) `515d5da8cfb3` / [10](cauchy-chart-counterexamples.review10.md) `428f552d12f6` |
| 6 | `fd14648b72d3` → `5044d0a0b4fa` | [11](cauchy-chart-counterexamples.review11.md) `b7a3729fd4f1` / [12](cauchy-chart-counterexamples.review12.md) `29ce2ad4ca55` |

Requests: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`. Original [§19.3–4](../anec/round2/m2gh.md#L328) `ff869806dc9b`; 29 December [02](../../logs/20261229T020002Z.md#cauchy-chart-review) `b8f50ae1db20`, [03](../../logs/20261229T030002Z.md#cauchy-chart-checks) `1eb04f960806`, [10](../../logs/20261229T100002Z.md#what-a-new-cut-cannot-retain) `47977c6e658e`, [21](../../logs/20261229T210002Z.md#a-tilted-family-fills-a-different-cut) `c841a9aedb0e`. The three 22:00 excerpts are bound separately below. I use v7 equation numbers and the following key; the journal's reused letters are renamed here.

| Symbol | Meaning |
|---|---|
| $G,Q,D$ | effective Einstein total, model tensor (1), residual $G-Q$ |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | scalar prescription, finite term on right, $G-Q_{\rm grav}$ in (17) |
| $\alpha,\beta,A,r,B_*$ | signed length-squared coefficients, $-\alpha$ in throat, $\beta/A$, larger absolute coefficient |
| $b,Z,S,w$ | slice radius, $\mu b$, $e^{-2w}$, $\log\cosh(\mu x)$ in throat |
| $s,v,\xi,y,h,U$ | wave coordinates in that order, pulse, inverse conformal multiplier |
| $b_D,Z_D,\chi,t_D,\delta$ | $\kappa^2,U^2,\xi+h,\tanh\chi,\beta-3\alpha$ in (12) |
| $l,k,n$ | flat changing-$s$ tangent with $ds(l)=1$, physical affine tangent, arbitrary null test vector |
| $L_0,s_*,H_p$ | $\log2,3^{-1/4},1/e$ |
| $W,k_t,m_t,a_t,C_t$ | $U^{-2}$, positive timelike momentum $W\dot s$, $dy/ds$ on the orbit, $(k_t\kappa)^{-1}$, tail first integral |
| $f,F,f_{\rm shift}$ | scalar and restricted algebraic factors of §4.2, finite-action coefficient of §4.4 |

## 2. Domains, completeness and the new proposition

**Throat.** Dividing by $b^2$ converts the normal variable to $\zeta$ with unbounded range by the linear upper bound on $b$. For bounded slice time the speed inequalities give endpoints, including in the full fiber with its compact angles. The planar Minkowski time reverses the comoving orientation; §4.4 correctly avoids using it to define the transported state. In product affine time the planar momentum term gives $d\lambda_\Pi/d\tau\le e^\tau/|\mathbf P_\perp|$ if nonzero. Bounded past product length then bounds $\zeta,b$ there; physical length is finite. Zero momentum needs $p_\zeta\ne0$. In the full fiber all projected geodesics exist by the hyperboloid linear ODE. Normal speed squared $\varepsilon_g-C_H/b^2$ and the fiber clock rate $b^{-2}$ remain bounded on finite intervals; the smooth normal acceleration $C_Hb'/b^3$ continues the solution. Thus **all** full-slice geodesics are complete. The exterior-cone conformal embedding takes every null image into a straight line, so no timelike shortcut, including around the sphere. Crossings in both directions scale all integrals by $|p_\zeta|$ (reverse the limits for negative velocity); the additional full-fiber $p_\zeta=0$ null lines give zero. This is not the round spatial hemisphere problem.

**Lens.** At least one step is fully on. The gap vanishes precisely when both $d$'s vanish, so the inverse (7) uses a positive log argument. The denominator cannot degenerate when $d=0$. For the cap inequality I obtain $C_s=-4d a_c/[m_c(2d+a_c)^2]$, $C_d=2j a_c/[m_c(2d+a_c)^2]$; this gives exactly the stated reduced inequality. Also $d_\xi^2/d\le (1/6)e^{-1/\varpi}\varpi^{-4}\le4$. The lower cap inherits the same square inequality under reflection. Consequently both clearances **in signed form** $v-h_\pm$ increase weakly; the positive upper clearance decreases. The bounded clock argument controls $s$, the ratio, and then transverse variation. The lower clearance is bounded away from zero toward the future, the upper toward the past; the ratio controls the other. A timelike path strictly increases both null coordinates. These facts establish the endpoint test and achronality, not geodesic completeness of the chart.

**Complete waves.** $U$ has a positive floor in both full profiles. A physical complete null image must therefore be an entire flat line, even after a cut. Nonconstant $\xi$ costs finite affine time toward $-\infty$ in both profiles, also toward $+\infty$ for (12). Constant $\xi$ gives either a vertical generator or $l=\partial_s+m_y\partial_y+(m_y^2/2)\partial_v$. In the lens bounded $v$ eliminates the former and nonzero slopes, and the two shrinking cap limits force $v=0$, leaving exactly $\xi<L_0$. The affine clock is $U^{-2}ds$; $k=U^2l$. Thus $G_{kk}d\lambda=2UU_{ss}ds$ and the boundary derivative vanishes. Both pulses vary at **every** finite offset, including the cases where $\chi$ changes sign. Vertical contractions vanish. At a common incident event $-g(k,U_{\rm in}\partial_t)=U_{\rm in}(1+m_y^2)/2$, since $t=s/2+v$. The unit-energy integral, weighted or not by a fixed function of $s,\xi$, divides by this once. The ratio to zero tilt is $1/(1+m_y^2)$ when defined, not its square. No uniform nonzero magnitude follows (A07l.14; R24v5P3 locally addressed).

**Extension attacks.** Varying $v$ alone exits either lens in finite affine time. Removing caps is smooth. The union cut in §3.2 keeps NEC but misses a diamond limit: $(\log2)^2<1$ suffices for strict separation in both legs. At $s=0$ *all* $\xi>L_0$ fail on $\partial_s$, even past the flat static join. The unrestricted AdS wave is globally hyperbolic but incomplete; the indicated past ray has $t=s, z=0$, $Y_0=\mathrm{const}-s$, finite $W'$ and reaches a regular piece of the AdS hyperboloid. This is local continuation, not achronality through an arbitrary gluing. On full (12), finite null escapes force $|\xi|\to\infty$, hence scalar blowup. The signed short-null-step argument works at $C^2$: a local frame supplies independent null columns, $C^1$ geodesic flow gives the inverse function theorem, reversals make reachability symmetric, and an open class partition on a connected extension has one class. First exit along a finite chain is a finite affine null exit. This excludes such extensions of full (12) and of the complete full throat, **not** of their original charts or at lower regularity. A proper open cut inside a smooth connected ambient space likewise has a finite exit.

**A07h.1d, A07l.16, R20v6P1.** I tried to invalidate §3.5 using nonconvex cuts. No global causal-convexity hypothesis is needed. A preexisting internal route is indispensable: the endpoints' *intrinsic* diamond is compact, and its continuous inclusion into Minkowski space has closed image. On a common compact Minkowski-time interval every route is a spatial 1-Lipschitz graph after ignoring pauses. Uniform interpolation stays causal. Membership of the entire path is open by compactness, closed since every point of a convergent sequence of internal paths belongs to that same closed diamond. Thus any ambient two-leg route with the given endpoints lies inside. The null rotation preserves $-2ds\,dv+dy^2$ exactly. With a step $\epsilon$ in $v$, each midpoint leg has squared interval $-a_w\epsilon+(\Delta\xi)^2$; one can even include $(\Delta y)^2$ in the cost. One fixed step suffices at every large positive and negative $s$. The segments—not the generator itself—see the static joins, the central shifted values and arbitrarily large $|\xi|$.

**A07h.1e.** A timelike intrinsic link has $\Delta s>0$ and strict surplus $\Delta v-(\Delta y)^2/(2\Delta s)>0$ even if the two offsets coincide. Extend on each side along its *own* line. The two added $y$ costs equal the added $v$ increments exactly; the middle linear $y$ path leaves the original surplus. The two-piece $\xi$ excursion costs $O(1/a_w)$ independently of both slopes. Assigning the remaining $v$ increment uniformly yields a route through $s=0,\xi>L_0$ **between the extended endpoints**. Those endpoints already have an intrinsic route. The preceding argument gives the contradiction. It would be wrong to require the varied curve to pass through the original link endpoints. The result is intrinsic achronality and empty interior, not a claim about all ambient pairs.

**C13.1 — stronger local consequence, independent analytic argument.** Rotate one retained line to $v=y=0$. At any point of it choose nearby events $q_\pm$ on small vertical steps at slightly later/earlier $s$, with $\pm v(q_\pm)>0$, timelike to the future/past of the chosen point. In a small neighborhood between them any event with $v>0$ is timelike from a sufficiently early point of the line in the ambient metric, and timelike before $q_+$. The extended endpoints have the internal line-plus-step route; their diamond makes this an **intrinsic** timelike connection from the line. Similarly for $v<0$. Thus every other retained changing-$s$ line meeting that neighborhood must lie locally in $v=0$, hence entirely there by straightness. Its slope in the rotated coordinates is zero. The union is locally contained in one null hyperplane; second countability gives at most countably many such supporting planes. No assertion of a single global plane or an open subset of one is needed.

**C13.2 — either lens.** Even a future timelike curve, geodesic or not, cannot have infinite proper time both ways. If $s$ ran from $-\infty$ to $+\infty$, the cap limits would force past $v\ge0$ and future $v\le0$, impossible for strictly increasing $v$. On a tail of bounded $s$ the variation in $v$ is bounded too; proper length is at most $\sqrt{2\Delta s\Delta v}/\inf U$. This is stronger than the timelike-geodesic exclusion for the shifted lens, not a statement about the full wave.

## 3. Reduction, signs and scales

**Tensor reduction.** I use $(-+++)$, (1)'s Ricci trace and a mixed endomorphism with coefficients $(u_m,x_m,n_m)$ in the basis identity, rank-one spacelike projector, and mutually annihilating null dyad. Its trace, trace of the square and square coefficients are $4u_m+x_m$, $3u_m^2+(u_m+x_m)^2$, $(u_m^2,(2u_m+x_m)x_m,2u_m n_m)$. Keeping the last coefficient is essential. The code in §8 reconstructs the residual from these data rather than using a presumed energy-condition formula.

* In (2), contraction of the cross connections gives $-3b''/b$ normally and $(2-2b'^2-bb'')/b^2$ on the fiber. Hessian eigenvalues are $R'',KR'$. Thus the mixed pressure is the normal entry, density the **negative** slice entry. The difference gives (3); at $Z=3$ both Ricci eigenvalues are negative. Conservation is $p'+3K(p+E)=0$. The normalized pressure is positive since $3Z^2-2Z-3$ starts positive and increases. At $r=1$, the lower polynomial in the $B\ge0$ interval follows by discarding $[199/4-19w-12w^2-43]w^3\ge0$ and the cubic tangent gives a positive quadratic. For $B<0$, multiplying by $(1+w+w^2/2)^2$ preserves the sign of the lower bound and shifting by $27/100$ gives positive coefficients. Larger $r$ only helps. $G_{kk}=-2Y/b^2$ in the selected normalization is integrable with $b\,dx$.
* For (8), tracing the conformal Christoffels gives $2U_{ab}/U+\eta_{ab}(U_{\xi\xi}/U-3U_\xi^2/U^2)$ because $U_v=U_y=0$. In (10) the transverse and null raised coefficients are $2UB_0''$ and $2U$ in the basis using $h''ds^2$ raised with the flat metric. Squaring gives different multipliers; lowering divides by $U^2$. This gives (11), $p_\xi=3B_0'^2+3\beta B_0'^4$ and the sign of $\partial_\xi p_\xi=3B_0'N_\xi/U$. The AdS portion has $D=3g/(2L^2)$ even where $h''\ne0$; in particular WEC fails.
* In (12) use $\ell=d\chi$, $\ell^2$ raised with $\eta$ for the projector and $t_D h''ds^2$ raised with $\eta$ for the nilpotent basis element. For $M$ the three entries are $(3b_D-2Z_D,2Z_D,2Z_D)$ and for the raised Hessian $(12Z_D(Z_D-b_D),Z_D(36b_D-48Z_D),-12Z_D^2)$. Their traces give (13) and $-12b_DZ_D$. The residual null-dyad coefficient vanishes by $(4\alpha+2\beta)b_D=1$, not because the Jordan block is absent. The remaining entries are $-\rho_D,Z_DN_D$; differentiation yields $d\rho_D=Z_DdN_D-N_DdZ_D/2$. At equality in (15), $\delta>0$ and the zero-density vertex is attained. Just below, for $3<\beta/\alpha<(\sqrt{61}-1)/2$, a timelike vector annihilated by $\ell$ detects the negative vertex. At $\alpha=0$, $N_D=4\beta Z_D$, $\rho_D=\beta(Z_D^2+3b_D^2)>0$. This is not a classification for other profiles.

**Global tests.** Order NEC/WEC/DEC/SEC; Y holds everywhere, N fails somewhere, ? unavailable for (17). A negative null value rules out all four. Entries include the indicated extensions, not an inference from local chart completeness.

| Domain | $G$ | $Q$ | $D$ | $Q_{\rm vac}$ | $Q_{\rm grav}$ | $\mathcal M$ |
|---|---|---|---|---|---|---|
| Throat planar or full | NNNN | NNNN | YY (iff $r\ge r_*$) N | NNNN | NNNN | YNNN |
| AdS lens, sign-preserving larger cut, or §3.5 NEC cut | NNNN | NNNN | YNNN | ???? | ???? | ???? |
| Full AdS profile | NNNN | NNNN | NNNN | ???? | ???? | ???? |
| Shifted lens, full or §3.5 cut | NNNN | NNNN | YYNN | NNNN | NNNN | NNNN |

Here §3.5 cuts retain a complete changing-$s$ line. If an AdS recut loses residual NEC, $D$ and $G$ fail all four; without further information leave $Q$ there undetermined. For the ordinary domains, negative total somewhere plus residual NEC gives $Q_{kk}\le G_{kk}<0$; failures persist on enlarging. Static corner SEC needs $2p_\xi\ge N_\xi$ but $B_0''/B_0'^2$ diverges at the join. Shifted $Z_D N_D-2\rho_D$ is negative centrally, positive eventually, defeating SEC then DEC. In the throat the cubic density beats quadratic pressure in the tail, excluding SEC. For DEC I recover $4S(1+w)(r-d_*)$ from conservation, $4(r-1)-39/32$ at zero but $-12+(6r-10)/e$ at $1/2$. Thus $r=2$ passes the former but not the latter. In $A_*/w^2$ the negative inverse powers increase, the constant drops out of its derivative and all positive powers have positive coefficients. Hence one maximum of $d_*$. §8 independently encloses it in $[8.450481829344,8.450481833516]$, equality admissible, not a sampled maximum.

**Throat split and state freedom.** Evaluating the coefficient-polynomial at $r=0$ does not extend the WEC sector. I get (19), in particular **1586 and −1824**, not report 8's 1509 and −1728. Multiplication by $32e^{2w}$ gives quadratic $19-392w+2590w^2$ with discriminant $-43176$, and strictly positive subsequent coefficients. Thus $(1+r)N_{\rm th}-rN_G>0$ and the $AS\,dx/b^5$ crossing integral is positive. The sum's normalized neck density $-(37+28r)/16$ and tail pressure-minus-density $\sim-(31+32r)w^3/4$ exclude WEC, DEC and SEC. The vacuum Hessian boundary term vanishes. Since $H^{(3)}_{kk}=2XG_{kk}$, the field integral has weight $4\beta\mu^4 (Z+1)(Z-2)S^2/Z^5$ in $du_T$. Replacing the decreasing positive factor by $3/32$ raises the integral on both sides of $Z=2$; $2w\le\sinh^2 u_T$ and $\int(S-2S^2)=-2/3$ give the negative upper bound $-\beta\mu^4/8$. The finite term averages negatively as well.

For the independent field increment $C_c$ of pressure $p_c/b^4$, trace and conservation give density one third of that pressure. At $p_c>0$ it is YYNY (NEC/WEC/SEC, not DEC); at $p_c<0$ NNNN; at zero YYYY. Compensation $D-C_c$ is NNNN for positive coefficient by the decaying original tails. For negative coefficient it is YYN with SEC iff $2|p_c|/3\ge\sup b^4(E-p)$; the asymptotic pressure/density ratio is three. The sum does not change. As a check of journal A07i.3j only, the slope of the shifted field crossing is $(4/3)\mu^4\int Z^{-5}du_T>0$; $\int Z^{-5}<0.2832$ gives a zero above $0.33\beta$, and averaging $3(Z+1)(2-Z)S^2$ gives the strict upper $15\beta/4$. No second state follows from conservation.

**Matter limits.** In (2) conservation with $g_1=\sqrt{E+p}>0$ yields the canonical scalar equation. The cubic leading coefficient gives $g_1\sim\mu^2\sqrt{31A/4}\,e^{-w}/\sqrt w$. Its logarithmic derivative in $\mu x$ is $-1-1/(2w)+O(w^{-2})$ on the right, that of $b$ is $1/w+O(w^{-2})$. Hence $\mathcal V_{,\psi\psi}/\mu^2=1-2/w+O(w^{-2})$ while the remaining field gap is $\sim g_1/\mu$. The quadratic continuation is $C^2$, not $C^3$; reflection treats the other end. In (10), tangential null annihilation forces a single canonical gradient transverse; the constant flat data are critical and the regular ODE cannot leave them. In (14) $d\psi/d\chi=\sqrt{N_D}$ gives the whole real field range and $\mathcal V\sim-\psi^4/(16\delta)$. With $\Phi=\psi/\sqrt{8\pi G_N}$ and physical potential divided by $8\pi G_N$, this is $-\pi G_N\Phi^4/(2\delta)$, i.e. coefficients $-180\pi^2/n_0,-720\pi^2/n_0$ in the two scalar tunings. These are inverse classical source tests only.

**Scaling and control.** In units $\hbar=c_{\rm light}=1,\ell_P^2=G_N$, divide curvature stresses by $8\pi G_N$. Equations (1), (16) have trace $\alpha\Box R-\beta E_4/2$ and
$$
(\alpha,\beta)/\ell_P^2=(n_0+6n_D+12n_1,n_0+11n_D+62n_1)/(360\pi)-(48\pi\alpha_0,0).
$$
Counts are real conformal scalars, Dirac fermions, vectors. The action term is $+\alpha_0R^2/2$ and contributes $+\alpha_0H^{(1)}$ on the stress side before normalization. The $-18$ alternative uses $2n_D$ Majoranas; increase $\alpha_0$ by $n_1/(576\pi^2)$ to emulate it in the $+12$ scheme, **decrease** when switching schemes at fixed net law. Unshifted $+12$ vectors give $31/6$, zero finite tensor YYYY and assigned field and sum NNNN, not a Maxwell state identification.

* Throat scalar counts require $\alpha_0=n_0(1+1/r)/(17280\pi^2)$. Neck and width squared in Planck units are $n_0/(1280\pi r),n_0/(2880\pi r)$; $|R|\ell_P^2=3840\pi r/n_0$, normal $5760\pi r/n_0$. Both below one require $n_0>5760\pi r$. Still $|\beta R^x{}_x|=16r$ and $B_*|R''/R|=32r/3$ there. The minima of $f,F,f_{\rm shift}$ are $-23/9,1-64(r+1/2)/9,1-32(1+r)/9$.
* AdS has $L^2=-2\beta$, $|R|\ell_P^2=6\ell_P^2/|\beta|$ on the pulse, incompatible with the positive-count Euler sign. $f=1$, minimum restricted $F=0$ on the lens. Half-width and step width are one chart unit, local scale $1/U$; the null block contributes $2Uh''$ to the stated observer Ricci component, with relative second frame rate $6U^2-2U/e$ at zero. This does not differentiate $R$ there. In the static join $R\sim(6e/L)\epsilon^{-2}e^{-1/\epsilon}$, so the geodesic-unit transverse Hessian ratio diverges as $\epsilon^{-4}$ despite vanishing jets at the endpoint. Bounded relative Hessian would propagate zero data by the first-order system. The forced segment sees this and the AdS amplitude regardless of any pulse-frame bound.
* Shifted scalar counts give $\alpha_0=(1-\alpha/\beta)n_0/(17280\pi^2)$. At $\alpha=0$ and $\alpha=\beta/4$ respectively, $\kappa^{-2}/\ell_P^2=n_0/(180\pi),n_0/(120\pi)$ and $R(0\text{ in }\chi)\ell_P^2=1080\pi/n_0,720\pi/n_0$. The simple amplitude exceeds $9/11$ by $5\beta>12\alpha$. The spacelike projector plus a nonzero independent nilpotent block prevents the restricted Schouten form. The minima are $1-2\alpha b_D$ for $f,F_\ell$ and $2\alpha b_D$ for $F_s$; $f_{\rm shift}$ is unbounded below. The radial Hessian is $Z_D(24b_D-36Z_D)$, giving relative ratio $2\beta b_D$ centrally and nonzero Hessian at $R=0$; $|\nabla R|/|R|\sim2\sqrt{Z_D}$ at the ends. Every specified cut sees these values.

The test uses the named orthonormal frames and requires a zero Hessian at scalar zeros. It is neither invariant under arbitrary boosts nor a bound on the full derivative expansion. No general slow-variation exclusion follows.

## 4. Shifted averages and the separate tangent result

With $dR/d\lambda$ compactly supported, integration by parts gives $\int RG_{kk}\,d\lambda=\int(36Z_D-24b_D)U_s^2ds>0$. Thus the finite term integrates negatively. For $z_h=\sinh^2\chi$, divide by $4b_D^2\int h'^2ds$. With the corresponding means $m_j$ the integrals of $\mathcal M,D,Q_{\rm vac}$ become respectively
$$
3[(\beta-\alpha)m_2-\alpha m_1],\quad
\beta+(2\beta-3\alpha)m_1+(\beta-3\alpha)m_2,\quad
\beta(2m_2-2m_1-1).
$$
Hence vacuum negative at zero and positive at $-2$, even at $\alpha=0$ where the sum is positive for every changing-$s$ offset. At $\beta=4\alpha$ the sum switches between $0$ (negative) and $-1$ (positive), since $1/e<\log(3)/2<1-1/e$. The action coefficient $2-\cosh^2\chi/2$ is above one and above $0.809$ respectively. For any such line with positive coefficient, $\mathcal M_{kk}=f_{\rm shift}G_{kk}-f_{\rm shift}''$ gives after division the additional **negative** integral of the squared logarithmic derivative, not an affine renormalization (A07l.13).

For the threshold, $m_2/m_1\ge m_1>0$ diverges at either end. The midpoint trial gives $<7/200$; $\xi\ge L_0$ gives $m_1\ge9/16$. The lower weight polynomial bounds the squared deviation for **each** center, so minimization before normalization is valid. The quoted gamma moments even with the loose bounds give $(4/11)^2(25/128-49/324)/(9/10)>1/160$. At the minimum parameter $\vartheta_c$, $J_c=m_2-\vartheta_cm_1\ge0$ and $J_c''=16J_c+12(1+\vartheta_c)m_1-2\vartheta_c>12/160-14/200>0$. Unique zero **offset** there, both signs above, strictly positive sums at all offsets below threshold. Extra counts and floors A07l.9–.10a/.9b in the 02 journal require separate moment estimates, not a numerical minimum or a v7/root conclusion. Vertical lines are separate zeros.

**A07l.17 (v7).** The test $n=\partial_s-h'\partial_\xi+h'^2\partial_v/2$ is null, $\ell(n)=0$, and $H^{(1)}_{nn}=-48b_Dt_D h''$. Both the sum and field give $12\beta b_Dt_Dh''$. The center works for $\xi>-H_p$, a sufficiently close inner edge works otherwise. This is a direction available *at* some event of each changing line. It need not be the tangent.

**A07l.17a, [journal only](../../logs/20261229T220002Z.md#signs-on-the-generator-itself)**, heading through first retry LF `6a2c830530919d4c6e67ea89ebc75a3a285d727612c5429432de1c620a06dd59`. I independently got the tangent $H^{(1)}$, sum and negative edge test before receiving this excerpt; the simultaneous positive test is also correct. $H^{(1)}_{ll}=(24b_D-72Z_D)h'^2-48b_Dt_Dh''$. Thus the $h'^2$ coefficients of $G,\mathcal M,Q_{\rm vac}$ are $2,2+4(\beta-\alpha)(3Z_D-b_D),8\beta Z_D$ and the $t_Dh''$ coefficients are $2,12\beta b_D,12\beta b_D$. All positive at $s=s_*$ since $h'\ne0,h''=0$; all negative at the center for $\xi>-H_p$, otherwise near $1^-$ since $h'^2/h''=2s^2h/(3s^4-1)\to0$ and $t_D\to\tanh\xi<0$. Equality at $-H_p$ is covered. Multiplication by $Z_D^2$ preserves signs for every tilt. $Q_{\rm grav}$ has the **opposite** strict signs at those tests by its displayed Hessian expression. No common edge distance for all offsets is needed.

**C13.3 — the model term differs.** On these same lines
$$
 Q_{ll}=[8\alpha b_D-4\delta(Z_D-b_D)]h'^2+2t_Dh''.
$$
It is negative somewhere by $D_{ll}\ge0$. It also takes a positive value **except precisely** when $\alpha=0,\ \xi=-h(s_*)$. For $\xi>0$ use the inner edge and for $\xi<-H_p$ the center. At $\xi=0$ near the edge $t_D\sim h$, $h'^2/h''\sim h$, and the possibly negative coefficient is bounded below by $-O(h^2)$. At $\xi=-H_p$ near zero $\chi\sim-H_p s^2$, so the positive term is order $s^2$ against a possible negative term of order $s^6$. In between take $s\in(0,1)$ where $\chi=0$: if $\alpha>0$ the first term is strictly positive. At $\alpha=0$ its first derivative there vanishes and the derivative of the second term is $2h'h''$, so one side works unless $s=s_*$. In that exceptional case $\chi$ and $h''$ have opposite weak signs throughout the pulse and $8\alpha b_D-4\delta(Z_D-b_D)\le0$ everywhere. This resolves a stronger, **different** question than either (17) or the sign of an average.

## 5. Two other journal attacks — not v7 or Lean

**[Sharp AdS cut](../../logs/20261229T220002Z.md#the-sharp-ads-cut), A07h.1f–h**, heading through retry LF `d5b554f248340d448375d7307e6561992fd542921d817a3dc913d3394dd5de4a`. Pass. In the introductory recap of .1e, “same stationary offset” should mean **constant along each line, not necessarily equal between lines**. The v7 proof uses distinct $\xi_1,\xi_2$ correctly.

* The coefficient of $h''(n^s)^2$ in (11) is $2L^2B_0''+2(1-L^2B_0'^2)/U$, strictly positive for $\xi>L_0$, zero for $\xi\le L_0$. The other coefficient is nonnegative. Thus there exists a negative null test exactly on $|s|<s_*,\xi>L_0$. Its closure is excluded in an open NEC set even though equality alone is harmless.
* For $p\in I_O^+(\gamma)$, $v>0$. When $s(p)>-s_*$, strict excess $2v(s(p)+s_*)>(L_0-\xi)_+^2$ places a forbidden point just above $-s_*$, at small positive $v_b$, same $y$, and arbitrarily near a nearest forbidden transverse position, timelike before $p$. It is timelike from a sufficiently early point of $\gamma$, whose intrinsic route to $p$ exists by concatenation. Hence the diamond contradiction. Equality is impossible by openness of $I_O^+(\gamma)$ and increasing $v$. At $s=-s_*$ the excluded closure directly forces $\xi<L_0$; no such bound for earlier $s$. Reflecting $s,v$ gives the other side. This is **not** an envelope for disconnected fiber pieces outside this chronological set.
* For the removed sheet $K$ the noncompact transverse variables do not spoil closedness of $J^\pm(K)$: a convergent target sequence bounds both null increments and therefore the source transverse coordinates. The complement is open and causally convex by transitivity. Its line component inherits ambient compact diamonds. At $v=0$ a causal relation to $K$ requires the same transverse position, so $\gamma$ survives. Every forbidden or limiting point lies on a vertical null through $K$. At $v>0$ the maximum available forward span from $K$ is $s+s_*$ when nonnegative, the minimum transverse cost precisely $(L_0-\xi)_+^2$. At equality the point is removed. Every other positive-$v$ point of the complement is timelike from some sufficiently early point of $\gamma$ and the ambient segment stays in that component; the reversed statement holds for $v<0$. This proves simultaneous attainment without assuming every NEC cut causally convex.
* A nonzero vertical step in the central interval is chronologically related to a point of the line: round the corner of the two null legs in a small open ball. The two strict half-width bounds therefore give the sharp open width $(L_0-\xi_0)^2/s_*$. At the axis I bound it between $0.63231172606244706232070749042$ and $0.63231172606244706232070749043$ (§8). It is neither proper distance nor the original graph width.

**[Timelike lines](../../logs/20261229T220002Z.md#timelike-lines-on-the-full-profile), A07l.15–15c**, first section through first retry LF `578d815465408dea25d0623203e709aed20aa274e217edc22db476b7c1bf7f29`. Pass for the fixed smooth compact translation and the stated momenta, not for arbitrary forcing.

1. With unit norm $-1$, the Euler derivative of $W\dot\xi$ is $-W_\xi/(2W)=t_D$. Conservation of $W\dot s=k_t>0$ and $W\dot y=k_t m_t$ gives $\xi''=a_t^2\tanh\chi\,\mathrm{sech}^2\chi$, $2v'=\xi'^2+m_t^2+W/k_t^2$, $d\tau=Wds/k_t$. The missing component is fixed by constant norm and $\dot s\ne0$. Acceleration is bounded in $s$; no other coordinate escapes on compact $s$ intervals. On static tails $C_t=\xi'^2+a_t^2\mathrm{sech}^2\xi>0$. Below the barrier the allowed half-line turns at most once (outward acceleration); above it speed is bounded below. At equality the nonconstant separatrices satisfy $\xi'=\pm a_t\tanh\xi$ and cannot cross zero. Infinite proper time at each end requires the equilibrium or the decaying branch there: plus at $-1$, minus at $1$. Escapes have limiting speed $\sqrt{C_t}$ and finite proper time.
2. Any solution decaying at both ends stays in $[-H_p,0]$ by the signed acceleration at an exterior extremum. The force $f_t(u)=\tanh u\,\mathrm{sech}^2u$ has $f_t'>0$ on $[-H_p,H_p]$. Constant extension at the edges is Lipschitz, sufficient for continuous shooting. The shot at $-H_p$ goes down, the one at zero goes up since the bump is positive inside; shots ordered by initial height have strictly increasing separation by their ordered starting velocities and monotone force. Attach the unique zero of the endpoint mismatch to the two decaying tails. Even if its terminal value were outside the strip the tails would still exist; the maximum argument for the truncated equation excludes that excursion. Hence it solves the original smooth problem, and evenness follows by reflection. This fixes the history, not the two additive translations nor the choice of $k_t,m_t$. The bound on $v'$ excludes the lens; see also C13.2.
3. **C13.4 — quantitative form of .15b.** For a competing path on the same finite $s$ interval let $x_p$ be its projected transverse coordinate, $x_g$ the selected solution, $e_x=x_p-x_g$, and $c_t=\min_{|u|\le H_p} f_t'(u)>0$. The proper-time advantage of the geodesic over the competitor is at least
$$
 \frac{k_t}{2}\int\big[e_x'^2+(y'-m_t)^2\big]ds+
 \frac{c_t}{2k_t\kappa^2}\int e_x^2ds.
$$
Indeed the AM–GM bound on length is $k_t\Delta v+\int[W/(2k_t)-k_t(\xi'^2+y'^2)/2]ds$, attained on the solution. Projection lowers kinetic cost and brings $\xi$ closer to $-h$, increasing $W$. Taylor's upper bound uses $W_{\xi\xi}\le-2c_t/\kappa^2$. The linear terms cancel by the geodesic equation and fixed endpoints, leaving precisely the stated squares. No causality of the projection is presumed. For absolutely continuous causal paths use an increasing parameter: on $\dot s>0$ weight the comparison by $\dot s$, using speed ratios; on $\dot s=0$ transverse derivatives vanish and the only cost left is the nonnegative $k_t\dot v$. The linear integration by parts is valid in that parameter. This proves global maximality between each pair of points, not just stationarity.
4. On escape, $|d\log W/ds|\to2\sqrt{C_t}$ in the decaying orientation, hence remaining proper time $\Delta$ satisfies $\Delta Z_D\to1/(2k_t\sqrt{C_t})$. The two terms in the timelike contraction are $2Z_D-3b_D$ and $2k_t^2 Z_D^2\xi'^2$. Multiplication by $\Delta^2$ kills the former and leaves $1/2$. For an escaping null image the metric term vanishes and the same calculation uses constant nonzero $d\xi/ds$ and the positive affine momentum. No vertical escape on the full profile. At any event choosing data off the unique entire history gives at least one finite end; restriction can only shorten it. This excludes timelike geodesic completeness of any nonempty open recut, not its extendibility.

## 6. Requests and companion overlap

All dispositions are local to the assigned digest. I preserve adverse earlier findings where they bear on what can be claimed now.

| Request | Disposition and check |
|---|---|
| R20M1/P1, v3P3, v4M1, R19a/a.1/b | Corrected in §5. [Flat](flat-frw-rigidity.md) `4b1eb3f2e1b7` (3)–(6) needs a two-sided complete null geodesic, global residual NEC and the ceiling or strict uppercase factor with nonnegative $\beta$. Old profiles give $1/2-2H^2$ and $9-52H^2$ despite $f>0$. [A09b](frw-classification.md) `ea87cbb8423f` §2 (3),(5): conditional signs only on $Y_F>0$ in I; global NEC and $\beta+9\alpha\le0$ in II. `Om`, not `Qf`, decreases weakly. For $H=-1$ at zero couplings `Qf` increases; $H=-\tau_F^3$ gives $-12$ at zero for $(1,-9)$. Neither kernel needs null completeness. §5.4's distinct full-flat $\beta=0$ proof needs global $f>0$, NEC and one complete line; the difference of squares is $(\Theta-2v_f)^2/2$, no assumed weighted completeness. |
| R20M2/P4, v2M2/P2, v3M2, v5M1, S08e/S10e | Local key, numbered references, bars, root map, $c$, $\xi_{\rm int}$, $z_P,z$, $t,\tau_F$, affine and spectral meanings, generator versus level covector pass. $g^{-1}(d\tilde v,d\tilde v)=-2C_0''Y_0^3/L^2$. Spacelike simple Ricci direction or nonzero nilpotent part, not a curvature-sign slogan, excludes FRW. No series-wide template sign-off. |
| R20M3/P3, v3M1, v4M3/M3a, v5M2/P1, R2–3 | Pass locally in abstract and §§4.1–3: slice rather than area radius, physical scalar normalization, spectrum versus frame, derivative tolerance and scalar-zero rule. Joint exclusion only; decline any boost or higher-order inference. |
| R20M4/P5, v4P3/P3a/P3b, v6P1, R4/R6 | Pass §§2–3.5 and 4.2–4.4; proper open **image**, some incomplete lines, all complete images on stated domains, fixed-profile cuts and lens comparisons. No other hemisphere theorem transferred. |
| R20P2/E1, v2M1/P1/P2.1, v3P1/P2 | Pass §§4–5: one-scalar obstruction only, state freedom, two Majoranas, [1] (3.8), opposite shifts, finite wall, wall-wave equation, horizon and cutoff limits. No identification by trace alone. |
| R20v3M3, v4M3b/P2/P2a/P2b, v5P2/P2.1, R5 | Pass analytically §§3–4 above. DEC endpoint, scalar tunings, corrected (19), field sign reversal, crossing bound and both signs of compensation. |
| R20v6M2 | Pass as scope guard. No transfer of A07l.9–10a or stronger floor into the draft or root. No inference of a state on arbitrary cuts. |
| R20v4P1, R7/S10a, R11a–b, S02a–d/d.1, S08a–d | Distinct geometry, not first analytic WEC or fourth non-FRW chart. See companion checks below. Neither pulse optimality, a massive scalaron, $9/7$ nor a new negative-coupling classification follows here. |
| R20v3M4, v4M2/P4, v5P3, v6M1/P2, R1/R8/R11c/R19e–f/S12a–c | **Partial/open.** §7 checks access, statement map, ordered evidence and gaps; §8 is my independent calculation. Older pairs do not cover this draft. Require same-digest independent physics review, clean replay and actual human specialist approval. |

**Comparison checks.** [A02](small-curvature.md) `ba5c5f3b816f` §§3.1,7.2–7.5: the root is NEC-only with arbitrarily small spectral ceiling in $\beta>3|\alpha|/4$, not a DEC root. The integrated transverse divergence gives $H_\eta<-P$ on the pulse; the diagonal plus positive null dust gives analytic DEC, not SEC or slow variation (relative transverse second derivative tends to one). At $31/6-10^{-4},0.0008,c=0.01$ the $-18$ sum crosses once: the kernel derivative exceeds $2.5$, the covariance correction is nonnegative, and the two endpoint tests straddle the target excess. The compensated $+12$ sum stays negative; field negative in each. Neither assignment is the scalar split. In [A02i.5–7](../../logs/20261229T210002Z.md#a-tilted-family-fills-a-different-cut), substitution gives $q_{\rm cut}=r_{\rm cut}^2$, implicit slope derivative $r_{\rm cut}>0$, and $-r_{\rm cut}dm_{\rm cut}\ge0$ on future causal vectors. Inversion reflects the projected cone in a spacelike normal and preserves time orientation. Bounded clock bounds each monotone summand; a nonzero null limit makes inverted time diverge, the origin cannot be causally related to spacelike projected points, and the artanh term controls the slope edges. The image is connected and open; the straight lines stay below $5/8$ during the pulse and have flat tails. **Changing $\xi$** is essential; those tilts are incomplete here. The open congruence does not refute the AdS union theorem.

[R22](null-complete-bag.md) `c5ec6fa001a2` (3)–(4), §5.1 (7)–(10): simple eigendirection fixes the normal and orthogonal leaf curvature fixes radius. In a nonconstant layer the only stationary radius is $3/2$ in layer units. Its slope $-801/400$ gives radius squared times scalar $6+3(3/2)(-801/400)=-2409/800\ne-3$; constant-curvature pieces cannot match either. This is not an extension. The branch order $C>B>M>0$ in that paper gives $-M<0,(a_q/A)B-rC<0,(1+a_q/A)B-M>0$ for $0\le a_q\le\beta$, all zero for constant-invariant lines. [R24](non-frw-anec-counterexamples.md) `814701f2c5a4` §§4.2–3,7.1 overlaps the tunings, conditional transport and corrected polynomial. Preserve the changing-$s$ and vertical exceptions and separate analytic refinements from R24 and the roots. This is material for a shared non-FRW synthesis, not an independent priority claim.

[A01](anomaly-classification.md) `caa958eba796` §7 uses `A_true`; [A07d](closed-frw-rigidity.md) `67f5df157249` §1 requires the strip, strict calibration and both zero endpoint limits. [A03](positive-coupling.md) `98cf6154de67` covers the stated $10$–$28$ closed examples; [A04](open-vacuum-bounce.md) `5cce8daa84b4` uses the tuned $-3\beta/\alpha^2$, not all later hand results. G3 is open FRW only. R9/S10b–d: model and scope, not propulsion or a reproducible discovery pipeline. S10.1–10 map respectively to R3,R7,R9,R1,S12,R2,R5,S10e,S11,S10c. S01, S03–05, R10,R12–18 and remaining sibling requests, including R21–22, are not disposed of for other drafts. Keep P05 separate. S11 is addressed to the extent of the primary checks below, not a complete priority search.

## 7. Formal scope, public access and unresolved release conditions

I read the exported [statements, proof files and records](../proofs/README.md), queried only existing project status for the four chart and three ancillary projects, and compared **raw** public tree entries, not rendered HTML. The four Challenges have the same first 221 lines. Each Main matches its own Challenge through line 266 (corner 261), i.e. past the definitions. `src/Statements.lean` is not the proof. `Challenge` deliberately contains a proof hole. The curvature order and both $H$ signs agree at 19–64. Lines 103–134 require all-real affine acceleration, nowhere-zero null velocity and exclusion of absolutely continuous future timelike curves, not just smooth competitors. Lines 158–191 require a smooth metric with Lorentz congruence and timelike time differential; `MC` uses pointwise component equality and integrability of **total** stress. Lines 199–221 impose a single smooth positive conformal pullback (not surjectivity), conserved symmetric smooth tensors and a residual NEC decomposition. WEC at 225–237 tests every causal vector. Both bounded-time endpoint clauses are present at 247–265 (corner 242–260). No presupposed scalar dynamics or independent quantum state.

| Export: Challenge / Main root lines | Proved attempt → plain/paranoid | SHA-256 prefixes, statement / solution | Witness check |
|---|---|---|---|
| [wedge](../proofs/anec-m2gh-wedge/) 270 / 2451 | 198 → 164/184 | `2387a736db02` / `4e6f1ddd360e` | `aU` 1149, `mir` 1387, `diagM` 1623, `SclM_eq` 1724: negative slice entry `-pO` at negated coefficients, hence positive density `pO`; WEC root. |
| [corner](../proofs/anec-corner-nec-gh/) 269 / 3918 | 200 → 166/185 | `14219635c5a5` / `9a5b4b525536` | `fb` 1592, `Hcap` 1740, `qp` 1911, `φW` 2357, `Pw` 3536, `Bw` 3714 and `scl_null` 3771; $P_w'=T_0-1$. **NEC only**. |
| [G3](../proofs/anec-m2gh-wec-gap/) 272 / 2078 | 201 → 170/171 | `ce41afa25f19` / `ca9d8488a2b1` | 2088–93: first numerator contains $4\beta$, vanishes at zero; denominator excludes $\beta=-\alpha$. WEC. |
| [shifted](../proofs/anec-m2gh-dswave/) 273 / 4446 | 207 → 176/186 | `085230d891ef` / `cf13a5464fc9` | `Hcap` 1790, `φW` 2407, `Wc` 3576, `Xf` 3615, `ellD,ND,LD` 3852–61, `SclD_comp` 4249, signs 4285: `LD` is $-\rho_D/Z_D$ multiplying $\eta$. Same pulled metric, `Ein`, `ΓW` and residual in both WEC and NEC branches. |

I compared all seven input SHA-256 hashes per chart with `SHA256SUMS` and `receipts.json`, the full Challenge/Main pairs with the records and v7, configuration targets and live intact statement hashes. Creation, proved attempts and plain finishes follow table order; paranoid finishes G3, wedge, corner, shifted. All eight records say accepted, exit 0. Plain reports `nanoda`, `lean-default`; paranoid adds `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. The configs compare `Challenge` to `Main`, single qualified root, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext` permitted. Toolchain `leanprover/lean4:v4.35.0`, Mathlib `inputRev` `v4.35.0`, resolved and requested pin and reported export HEAD all `56a005855ea17e0b0958f73ec801ae140b0a1679`. The eight transitive resolved revisions agree (prefixes): `plausible dfa4f38190d0`, `LeanSearchClient d6b4c7be5be7`, `importGraph a41f0e9a4dea`, `proofwidgets df72b022e558`, `aesop 4a174c490d87`, `Qq dce0ad79c486`, `batteries 66e469188fe0`, `Cli c24fe6078c63`.

I compared SHA-1 of the Git blob framing plus exact exported bytes, including checksum and receipt files, to the nontruncated recursive public trees. At [joint backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) only the three non-FRW `receipts.json` differ from the current four exports; at the [receipt update](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs), [7e939fc](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs) and [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) all 36 match. Directory histories agree. The latter tree also matches all 27 ancillary files. Plane 22 (269 → 234/248), symmetric 17 (287 → 250/257), interface 58 (296 → 266/267) have accepted exit-zero pairs, same pin set; these are algebra, endpoint/trapping and conditional interface tests, not corner WEC theorems. A flat join need not have a nonzero finite-order leading term. A02 `A_small` 235, root 271 (139/140), and R22 `A_complete` 270, root 278 (188/190), match the linked interpretations; their 9 and 14 files also match the latter tree. `A_complete` is all null initial data, **not** `A_gh`.

**R20v7M1 — release hold.** This is access and record matching, not replay. [Archive qualifications](../proofs.md): package identities at historical build time, binaries, caches and the manifest warning must be reconciled in a clean independent pinned replay. Attempts and pre-backfill proof/statement history are internal-only where recorded and otherwise unavailable, not publicly replayable. No authentic discovery chronology follows from unsigned acceptance records. The sheet, extra clocks, complete extensions, cuts, DEC, scalar potentials, state and journal calculations are not new comparator clauses. Require both roles on these exact bytes and a **human specialist in quantum field theory on curved spacetime before submission**; no approval carries across a digest change.

**R20v7M2 — optional analytic clarification only.** Keep A07l.17 distinct from the stronger tangent test, and do not extend the latter's simultaneous signs to $Q$ without the exception in C13.3. In the sharp-cut recap distinguish constant from equal offsets. No need to enlarge the theorem for either point.

## 8. Independent runnable calculations (not Lean)

Observed in isolated CPython 3.12.3; run each block as standard input to `python3 -I -S -`. No files, third-party packages or supplied program. First block uses the mixed basis in §3, $\mu=1,A=8$ in the throat and $b_D=1$ for the shifted calculation. $S$ is formal after differentiation, $w'^2=1-S,w''=S$; some algebraic jets are deliberately off the physical locus. In the corner $u,p,q$ denote $U,B_0',B_0''$ and the Hessian is unused at zero $\alpha$. Finite tensor checks complement the symbolic reduction, not a proof by sampling. The DEC bounds use an exponential series at $w/8$, a positive geometric tail and the 16th power. The shooting diagnostic uses reflection and integrates the original, **unclipped** force from $s=0$ to $1$ with $k_t=\kappa=1$. Its printed values and binary width are diagnostics, not error-certified bounds.

```python
from fractions import Fraction as F
from itertools import product
from math import factorial, exp, log, sqrt, tanh, cosh

def alg(a,b,m,j):
    u,x,n=m; v,y,o=j
    R=4*u+x; T=4*v+y; V=3*u*u+(u+x)**2
    G=(u-R/2,x,n)
    H=(2*v-2*T+R*R/2-2*R*u,2*y-2*R*x,2*o-2*R*n)
    K=(u*u-2*R*u/3+R*R/4-V/2,(2*u+x-2*R/3)*x,(2*u-2*R/3)*n)
    D=tuple(g+a*h/6+b*k for g,h,k in zip(G,H,K))
    return D,G,H

for w,S,r in product(map(F,range(5)),map(F,[1,-1,2]),map(F,[0,1,4])):
    z=w+F(3,2); X=-S/z**2; Y=-(z+1)*X
    g=1/z-1/z**2; gp=-1/z**2+2/z**3; gpp=2/z**3-6/z**4
    v=-6*S*(1-S)*(gp-2*g)/z
    j=-6*S*((3*S-2)*(gp-2*g)+(1-S)*(gpp-2*gp))
    D,G,H=alg(-8,8*r,(-3*X-Y,-2*Y,0),(v,j-v,0))
    p=(D[0]+D[1])*z**4/(8*S); E=-D[0]*z**4/(8*S)
    assert p==3*(7*z*z/8-1+r*S+(1-S)*(3*z*z-2*z-3))
    assert 16*E==124*w**3+432*w*w+331*w-121+S*(-192*w**3-688*w*w-512*w+196+16*(r-1)*(4*z+1))
    assert 4*z**4/S*(G[1]-F(4,3)*H[1])==-77+1586*w+1236*w*w+248*w**3+S*(96-1824*w-1664*w*w-384*w**3)
for z,a in product(map(F,range(1,6)),[F(0),F(1,12),F(1,2)]):
    b=F(1,2)-2*a; d=b-3*a
    D,G,H=alg(a,b,(3-2*z,2*z,2*z),(12*z*(z-1),z*(36-48*z),-12*z*z))
    assert D==(-d*z*z+6*a*z-3*(4*a+b),z*(4*d*z+12*a),0)
    X,Y=[(G[i]-(b-a)*H[i]/6)/z for i in [1,2]]
    assert (X,Y)==(2+4*(b-a)*(3*z-1),12*b)
    assert (X-D[1]/z,Y-D[2]/z)==(8*b*z,12*b)
    assert 2-D[1]/z==8*a-4*d*(z-1)
for u,p,q,b in product(map(F,range(1,5)),map(F,range(-2,3)),map(F,range(3)),[F(0),F(-2)]):
    D,_,_=alg(0,b,(u*q-3*p*p,2*u*q,2*u),(F(0),F(0),F(0)))
    assert (D[0]+D[1],D[1],D[2])==(3*p*p+3*b*p**4,2*u*q*(1+2*b*p*p),2*u*(1+2*b*p*p)-4*b*q*u*u)
print('mixed checks: throat 45, shifted 15, corner 120')

def exp2(x):
    a=x/8
    v=sum(a**j/factorial(j) for j in range(13))
    return v**16,(v+a**13/factorial(13)/(1-a/14))**16
P=lambda x:248*x**3+492*x*x-262*x-407
Q=lambda x:-384*x**3-1088*x*x-352*x+368
C=lambda x:496*x**4+1976*x**3+1696*x*x-354*x-669
B=lambda x:768*x**3+2240*x*x+2176*x+720
lo,hi=F('0.7294867957'),F('0.7294867958')
for z in (lo,hi): print('stationary bounds *1e12 (floor)',[(C(z)*v-B(z))*10**12//1 for v in exp2(z)])
l=1-(exp2(lo)[0]*P(hi)+Q(lo))/(128*(1+hi))
u=1-(exp2(hi)[1]*P(lo)+Q(hi))/(128*(1+lo))
print('threshold *1e12 (outward)',l*10**12//1,-(-u*10**12//1))
print('axis width %.15f'%(3**.25*log(2)**2))

# Even half orbit from symmetry, no continued force. k=kappa=1.
def evolve(q,n):
    step=1/n; x=q; v=0.
    def f(t,y):
        r=y+(exp(-1/(1-t*t)) if t<1 else 0.)
        return tanh(r)/cosh(r)**2
    for i in range(n):
        t=i*step; h=step/2
        a=f(t,x); b=f(t+h,x+h*v); c=f(t+h,x+h*(v+h*a)); d=f(t+step,x+step*(v+h*b))
        x+=step*(v+step*(a+b+c)/6);v+=step*(a+2*b+2*c+d)/6
    return v+tanh(x),x,v
for n in (128,512):
    l,r=-exp(-1),0.
    for _ in range(50):
        q=(l+r)/2
        if evolve(q,n)[0]>0:r=q
        else:l=q
    err,x,v=evolve(q,n)
    print(n,'center %.10f endpoint %.10f slope %.10f'%(q,x,v))
```

Observed:

```text
mixed checks: throat 45, shifted 15, corner 120
stationary bounds *1e12 (floor) [-83600, -83600]
stationary bounds *1e12 (floor) [2609251, 2609251]
threshold *1e12 (outward) 8450481829344 8450481833516
axis width 0.632311726062447
128 center -0.1590732360 endpoint -0.0868407699 slope 0.0866231284
512 center -0.1590732360 endpoint -0.0868407699 slope 0.0866231284
```

Independent rational aperture enclosure (nested integer square roots give the floor of the scaled fourth root):

```python
from fractions import Fraction as F
from math import isqrt
# 2 atanh(1/3); ratio of successive summands less than 1/9
N=32; scale=10**32
S=sum(F(2,(2*i+1)*3**(2*i+1)) for i in range(N))
T=S+F(9,8)*F(2,(2*N+1)*3**(2*N+1))
k=isqrt(isqrt(3*scale**4))
print('width x 10^29', k*S*S*10**29//scale,-(-(k+1)*T*T*10**29//scale))
```

Observed:

```text
width x 10^29 63231172606244706232070749042 63231172606244706232070749043
```

## 9. Primary passages and limits

Numbering 1–10 follows v7. I opened the equations in the linked PDFs, not just abstracts. Locations are PDF pages unless printed pagination is specified.

1. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3#page=5), pp. 5,7–11 (2.2)–(2.4),(2.11)–(2.12),(3.1)–(3.10). Spacelike normal, mixed density sign, finite-width law and $p_0/R^4$. Their horizon regularity and cutoff warning for a negative state constant neglecting the anomaly are not obstructions for a positive minimum. Majorana counts, vector −18 at (3.8); (3.9) sets the box coefficient to zero for their supersymmetric choice.
2. [Mehdizadeh–Ziaie–Lobo](https://arxiv.org/pdf/2509.04049v2#page=3), p. 3 (5). Static areal-radius Morris–Thorne shape function, not the slice radius of (2).
3. [Ayón-Beato–Hassaïne](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16)–(20). Their profile enters with a minus, hence $-2C_0''Y_0$; not their nonminimal scalar equations.
4. [Urban–Olum](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 4,7–8,10 (5)–(7),(28)–(35),(37)–(38), §V. Use **mixed** (28) before discarding the Hessian: $\bar H=-H^{(3)},\bar I=H^{(1)}$, scalar $-2\beta_{\rm UO}=\gamma_{\rm UO}=1/(2880\pi^2)$. With flat stress zero this yields (17). Their excited-state hypotheses and small prescribed deformation do not prove backreaction here.
5. [Carlson et al.](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5),(2.7)–(2.15). Flat RW conformal-vacuum density, $+3H^4=-H^{(3)}_{tt}$, action half and stress-side sign as above; their (2.15) symbols differ.
6. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 Condition 1 and discussion. Self-consistent ordinary plus induced stress in a well-sub-Planckian regime, not just a residual.
7. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), pp. 9–11 after (2.9), (2.10)–(2.13). Iterative perturbative selection even after reduction. Fixed-ratio scaling here drives curvature up. In this preprint pp. 15–16 the minus correction in (3.12) would remain minus in (3.14), which prints plus. Not used; no conclusion about published text.
8. [Bachelot](https://arxiv.org/pdf/1601.03682v3#page=30), pp. 30–31 (VII.2)–(VII.7). Opposite metric and Einstein conventions; substituting $b_H^2=x^2+a_H^2$ in ours gives scalar zero and $G_{kk}=-4a_H^2/b_H^6$, with residual multiplier $1-2\beta a_H^2/b_H^4$ positive far out. Not residual NEC.
9. [Pinamonti](https://arxiv.org/pdf/0806.0803v2#page=3), pp. 3–4 Definitions 1.1–1.2 and CLoc, pp. 6–9 (1)–(3), Lemmas 2.1–2.4. The oriented identity on each domain has field/test weights one/three for $-\Box+R/6$. Two volume factors turn the inverse field weights into $\Omega^3$ on each physical test. Use actual causal convexity for the exterior, planar null half-space and lens via monotone cap differences. Do **not** infer causal convexity merely from the converse in p. 4 n. 3. The local cutoff of $\log\Omega$ preserves two-point functions and metric jets on a neighborhood; stress still requires the same local prescription and finite terms. No automatic state on arbitrary cuts.
10. [Chamblin–Gibbons](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2 (2.1)–(2.4),(3.1)–(3.2). Radial scalar and homogeneous operator; $v_{\rm CG}=2V_w$, $H_w=2\chi h''$ gives $-4Z_D t_Dh''$, generally not zero.
11. [Barbosa-Cendejas et al.](https://arxiv.org/pdf/0712.3098v3#page=7), pp. 6–7 §2.1.1 (14) and preceding warning: five-dimensional static $A=\log\mathrm{sech}(az)$ and finite proper distance, not the forced selection.
12. [Wang](https://arxiv.org/pdf/gr-qc/9411020v1#page=3), pp. 3–5 (1)–(3) and normal first integrals. Time-dependent tangential scale, power $0<q<1$, $dt/d\tau=E\cosh^{2q}(pz)$; no application of this orbit theorem.
13. [Santos et al.](https://arxiv.org/pdf/0708.0411#page=2), pp. 2–3 (3),(5)–(10). Opposite perfect-fluid signature, positive action derivative and FLRW inequalities; no transfer of separate signs to these waves.
14. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232#page=7), pp. 7–8 (2.3)–(2.10), p. 11 (2.27)–(2.28). Dirac counts, −18 point splitting versus +12 dimensional prescription, finite adjustment and equatorial continuation to a **closed** cosh, not (2).
15. Simon author scans: [1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) printed p. 3730 §§V–VI, [1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) p. 3314 (26)–(29), [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) pp. 1954 (3)–(9),1958 (33)–(38). Taylor constraints with matter caveat, linearized flat vacuum (dot is not time derivative), first-order shifted cosmological constant, not an unrestricted exact fourth-order solution. Do not import (9)'s combined coefficient without reconciling the two variations: static unit closed data give $-18,-6$ in their first two 00 tensors.

**S11a/a.1 unchecked:** attempted primary PDFs for [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [Anderson II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) (403) and [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) (HTML, no primary equations obtained). No claim of historical priority, no reliance on metadata for conventions. S11b and its subitems are comparisons within the above limits only.
