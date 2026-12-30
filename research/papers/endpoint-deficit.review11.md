<!-- review: physics 68517157310cd5499a3b7c4cd560c0cadf606ab04d6a37c181bd7c2735cd69c4 -->
# P07f · Physical-relevance review 11 · revision 6

**Independent agent verdict: revise one connection sign; retain as an internal helper with an analytical geometric application. HOLD submission and source realization.** Not peer review, a formal check of the application, or independent comparator replay.

**Abstract.** I find that the full causal construction works at $T=\delta=1$, $R=6$, $M=2$, $r=13/12$ in cut units, despite a wrong longitudinal term for the *reverse* null direction. The error drops out of the trace. The selected complete achronal line with final-unit time speed has $-1/12<L_0\mathcal I<-1/18$, not just $L_0\mathcal I\le-1/180$. At $L_0=10^{16}\ell_P$ the Eulerian Planck bounds $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$ hold together, but a finite pointwise relative bound on the second affine derivative of the null contraction fails. The benchmark needs a negative peak slice integral below $-2\cdot10^{16}\ell_P^{-1}$ and locally Type IV stress, not a single perfect fluid. No state or matter model is established. **Separate journal only:** .14d–g pass at their stated scope; at $u=1/12,W=2$, fixed finite $J_0>6$, the smooth-class inner infimum equals the relaxed value but the outer one is strictly larger. Neither is a result about optimizing the single prescribed smoothing recipe.

## 1. Evidence and findings

I hashed the [v6 manuscript](endpoint-deficit.md) `68517157310cd5499a3b7c4cd560c0cadf606ab04d6a37c181bd7c2735cd69c4` and compared it with actual v5 `8e0acb887453dcc76d1d29b1020a6b4eee29ee887a9465a39aa0b3dc78781cd3` and [report 8](endpoint-deficit.review8.md) `9401db9608b3` and [report 9](endpoint-deficit.review9.md) `68c65e06cb6f`. I used [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [029:13](../../logs/029-draft-and-request-reconciliation.md#L13), [049](../../logs/049-review-endpoint-deficit.md) `b1d276cde115`, [11] `5e068d10cadf`, [12] `a1250712b5c0` and `e923e3f7dac6`, and earlier reports below. Digest prefixes are SHA-256. No prior verdict transferred.

**R18v6P1 · correction required, §4.4 “Two local directions”, immediately before (12).** Write $b=\boldsymbol b\cdot n$, $b_i=\partial_i b$. Both signs must have the **same** longitudinal coefficient:

$$\nabla_{N_\pm}N_\pm=b_1N_\pm\ \pm\sum_{i=2,3}b_iD_i.$$

Indeed $\nabla_0D_0=0$, $\nabla_1D_1=b_1D_0$ and $\nabla_0D_1+\nabla_1D_0=b_1D_1+\sum_{i=2,3}b_iD_i$ (subscripts on $\nabla$ denote frame directions). In particular the time component is $b_1$, not $-b_1$, on the incoming axis even for $N_-$. Equivalently $\Gamma^\tau(N_-,N_-)=b_1$ from (8). The transverse derivatives of the disputed term pair to zero with $D_i$ because $\nabla_i N_\pm=\pm b_i N_\pm/2$. The derivative of the transverse term contributes $\pm b_{ii}$, the ordering and bracket corrections each $-b_i^2/2$. Thus **(12) survives**, as do the forward affine equation, Type IV block and budgets. See independent coordinate calculation in §7.

**R18v6P2 · minor notation, §§1, 4.5–4.6.** The table assigns $t$ to the flux parameter; the boost rapidity and the speed-loss integration variable also use $t$. Use, for instance, $\vartheta$ and $p_{\rm loss}$ with local definitions. Replace the dummy contraction index $\eta$ in the curvature formula by an unused index, not the endpoint velocity. The single table and numbered comparisons otherwise distinguish illustrative $\delta/R=1/2$ from physical $1/6$ and the unit and physical line integrals.

| Symbol | Meaning in this report |
|---|---|
| $S,K_R,T,\delta,R,M,L,r,u$ | Relation, start truncation, time, excess, cutoff, travel bound, selected scaled norm, tilt and its excess |
| $e,n,\xi,\eta,A,B,F,k,\gamma$ | Projection, flow axis, endpoint velocities, endpoint accelerations, primitive, scalar derivative, general tilt coefficient $uR/\delta$ |
| $g,\tau,b,w,W,\chi,\nu,\mathsf B,\boldsymbol\pi$ | Metric, time, scalar axial flow, pulse, height cap, radial cutoff, control, flow Jacobian, adjoint |
| $K,\lambda,a,\ell,\mathcal R,\mathcal P,\mathcal I,I$ | Affine tangent, parameter, time speed, cut length, curvature, null Ricci contraction, full physical integral, $L_0\mathcal I$ |
| $D_\mu,N_\pm,E_i,Z_i,f,O$ | Eulerian frame, axial null directions, parallel screen vectors, spatial variations, common weight, terminal transverse matrix |
| $s,H,y,\beta,x,c,P,J,J_0$ | Launch depth, gain, incoming radius, axial flow derivative there, reciprocal radius, reciprocal cutoff, speed loss, slope cost, cost cap |
| $h_o,h_i,t,\mathcal A,\mathcal B,\mathfrak k,m$ | Relaxed outer and inner weights, positive multiplier, two profile integrals, optimal slope factor, passive rise fraction |
| $G,G_N,\ell_P,L_0,\Lambda,\kappa,\mathcal T,\mathcal Q,\mathcal D$ | Einstein tensor, Newton constant, Planck length, cut unit, cosmological term coefficient, coupling, required total, geometric model, residual |
| $f_{\rm ax},p_\perp,z,\lambda_*,m_{\rm pk},B_{\rm loc},D_{\rm loc}$ | Covariant axial flux, transverse pressure, axial-plane weight, trial eigenvalue, kernel peak, expanded coefficient cap and jet bound |

## 2. From selection to a physical line

**R18a, b, b.1, c, d, d.1 (§§1–4).** The all-scale heading now covers the $r=3$ tie of $2+u$ and $2u$ and vacuity above it. At $5/4$ the ball gives product $-9/8$; the quartic construction gives $-1/(8C)$ for the sum at size $C$, product $-1/8$. Off its equality tilt the positive maximizing radius permits rotations even at saturation, preserving the unit speeds by adding the two velocity coefficients. The diagonal tail defeats global norm maximization. At $\gamma=3/4$ a boundary win forces an origin tie; an interior winner strictly beats the projected cap. With $T=\delta=1,R=2$, translated balls approach but cannot attain $2-\gamma$ in the interior, losing the half-margin for $\gamma>1/2$; above $3/4$ the boundary can win alone. Positive parameters, projected support and mismatch are distinct: at the chosen tilt every dominator projects at least $L-uR\ge T+\delta/2$, hence starts inside, where both nonnegative gains must vanish. The two-sided half-square Hessian gives $Le\cdot(B-rA)\le-\|\eta-r\xi\|^2=-u^2-r\|\eta-\xi\|^2$. FTC converts the left side to $L\int k$; repeating an arm is not a trace. Each continuous density is negative somewhere, not at a prescribed point. Stretching linear $F$ permits simultaneously small amplitude and zero derivatives; endpoint-zero oscillations do not control derivatives. Neither identifies curvature.

**Flat countertest.** A time-dependent spatial translation gives only the negative second translation derivative in $\Gamma^i_{\tau\tau}$, zero Riemann tensor and zero jets. The unrestricted displaced unit ball permits displacement $2n$ at every radius; $5/2$ beats $9/4$ on the truncation despite support of the old pair. True speeds $1,1$ give zero acceleration difference, not the artificial $-1/4$. The open slab extends, while the inertial whole is complete and smoothly inextendible. Zero curvature passes absolute tests; supremum ratios with zero denominator are undefined.

**R18P1 / P07f-P1.1–3 (§§4.1–4.3).** Five kernel half-widths give the flat collars, support $[3/32,29/32]$, unit mass, peak two and wall $[2,3]$. Even at $b>1$, $g^{\tau\tau}=-1$; the full future cones are exactly graphs with measurable ball control, up to parametrization. Travel at most two keeps starts at six outside. The core launch achieves two but translating by $-2n$ improves the tilted value. Uniform limits preserve the 1-Lipschitz remainder after subtracting integrated drift. With bounded starts and speed at most three this gives compactness, not just closure for a chosen family.

At **every** required interior winner, signed launch variations at fixed control force $\boldsymbol\pi(0)=re$ for adjoint terminal value $e$, including the longitudinal response $r$. Convex variation towards the nonvanishing normalized adjoint forces that control a.e.; smooth equations then apply. The explicit time derivative in the time momentum equation cancels, leaving (8) and $a=\|\boldsymbol\pi\|$, constant $r,1$ on the infinite tails. For a parallel screen modulo $K$, differentiating $\boldsymbol\pi\cdot Z_i=0$ makes $\dot Z_i-\mathsf B Z_i$ transverse to the control. Normalization therefore realizes the prescribed linearization by a two-sided null family. The shared central time map and weight matter. Differentiating zero action twice gives final minus initial acceleration with weights $1,r$ equal to the tidal integral **minus** derivative cost. Null multiples disappear in the parallel frame. The two transverse directions trace Ricci; the pre-unit Hessian gives the squared column mismatch in (9) even for nonunit endpoint weights. At $f=1$ one has actual screens and $L\le5/2$, hence (10) with identically zero tails. The ordinary core witness alone has zero integral.

**R18v5C1, E1 / .9b, .10c (§4.4).** The v5 ambiguity is fixed: $e=-n$ at depth two gives at most $1+2u$; attainment of $2+2u$ uses a *new* direction. A nonnegative speed loss persists by the bounded divided-difference integrating factor. Joint optimization gives $1+\max(H+us)$. Unit gain and zero gain derivative at two, zero gain from four and competition with six imply $2<s<4$ and $H\ge u(6-s)>0$ for every interior winner. Thus displacement $1+H$ excludes exterior dominators even at the boundary tie. The transition $\max_{[2,4]}H/(6-s)$ lies strictly between $1/4$ and $1/2$ by positive derivative at two and zero at four. Above it the interior premise is empty. Equality forces $e=\nu=n$ and constant transverse offset. Stationarity gives $\int\beta=\log r$ with $\beta=-w\chi_y\ge0$; an open strict drop rules out nonzero offset. Since $\dot a=-a\beta$, the mass $\int a\beta=u$ is carried in $2<y<3$. Hence $I=-2\int a\beta/y\in(-u,-2u/3)$. Final-unit normalization is essential; initial-unit would divide by $r$.

**R4, R6, R18v5P1 / .17–17a (§§4.2, 5).** A timelike bypass between any two line points yields strict projection improvements after extension beyond both cuts and bypass, using slack in the outer flat legs and openness at the bypass ends. Equivalently the axial scalar comparison on the entire interval cannot recover a strict timelike loss. On the two full transverse planes the fixed axial coordinates force equality throughout, hence the same axial control and zero offset, independently of the start cutoff or uniqueness in depth. Straight radial spacelike geodesics in the collars give the disks of [2]. Nonzero transverse trace somewhere implies a nonzero tidal entry; contraction of the antisymmetrized genericity tensor with two complementary null and two transverse vectors isolates it. This is path genericity only. No antipodal cut or sphere argument applies.

The slab loses the line at finite affine lengths. In the global chart bounded speed in coordinate time allows causal continuation at any finite time end. Separately, on each geodesic excursion $|a|>1$, normalized squared speed $0,\pm1$ makes the squared momentum ratio at most two. Integrating $|d\log|a|/d\tau|\le10w$ from the initial point or last unit crossing gives one uniform bound, not a product across excursions. Smooth continuation with bounded velocities includes turning spacelike geodesics. A regular boundary point of a proper connected smooth same-dimensional isometric extension could be joined to an image point in a convex normal neighborhood; uniqueness and completeness keep the geodesic in the image, a contradiction. Not a result on singular or lower-regularity extensions.

## 3. Regime and sources

**R2, R3, R18v4C1/P1/P2.** Differentiating distinct boxes costs inverse half-width per order through four. In the wall differentiating the radial unit vector gives projector over radius, bounding successive radius derivatives by $1,1/y,3/y^2,15/y^3$; the stated Cartesian allowances fit $32^j$. Mixed derivatives of the pulse and cutoff separate. Scaled frame differentiation costs at most $32(1+6\cdot8)<1600$, connection jets at most 96. Two derivatives and twelve summed products in curvature give $2(1600)96+48(96)^2=749568$. Rank/output pairs $(4,1),(5,0)$ give factors 4672 and 3520, not the rejected 5440. Scaling by $L_0^{-2-j}$ gives the simultaneous abstract bounds and global ratios at most $5\cdot10^{-7},2.5\cdot10^{-19}$ from the transverse sectional witness $-1/L_0^2$. At $L_0=\ell_P$ at least one component is Planckian. These are fixed-frame bounds, not boost uniformity or a controlled semiclassical solution.

With $1\le a\le r$, $L_0/r\le\ell\le L_0$. Flat endpoint data bound $|\mathcal I|$ by the suprema of $|\mathcal P|,|\mathcal P'|,|\mathcal P''|$ times $\ell,\ell^2/4,\ell^3/24$ respectively by integrating from the nearer end. Thus .10c's strict floors $1/(18L_0^2),2/(9L_0^3),4/(3L_0^4)$ follow. A pointwise finite relative second-derivative bound instead propagates zero data on successive short intervals by double integration, even if first imposed only off the zeros. No dilation passes that test. Neither sharp-edge sequences nor journal smooth approximants inherit (6)'s derivative constants.

**R18P1.4, R18M4.1, R18v3P1, R18v4P3.** In units with light speed and reduced Planck constant one, $G_N=\ell_P^2$. The benchmark stipulates scalar/spinor/vector counts $0/0/0$ in either vector convention, zero finite curvature counterterms, $\Lambda=0$, $\mathcal Q=0$, and minimum $\kappa/(8\pi\ell_P^2)=1$ by assumption. With $G+\Lambda g=\kappa\mathcal T$ and everything else on the right, the null metric term drops out. Required stress integral lies between $-1/(96\pi\ell_P^2 L_0)$ and $-1/(144\pi\ell_P^2 L_0)$, in inverse length cubed. The transverse mean-value density is $-10^{-32}\ell_P^{-4}/(8\pi)$ at large scale. No nonzero anomaly sign, subtraction prescription or species inference. Defining $\mathcal D=G-\mathcal Q$ gives a **residual**, not matter.

Stress bumps $-1,+2$ weighted by $3,1$ give $-1$ weighted but $+1$ unweighted. Here the stronger pointwise sign permits $\mathcal I/\kappa_{\min}\le\int\mathcal T(K,K)d\lambda\le\mathcal I/\kappa_{\max}<0$ with continuous positive strip extrema, no universal floor. With constant $\Lambda$ and separately conserved stress a time-only varying coupling requires zero Eulerian row wherever it changes by Bianchi. The flat exterior forces $\Lambda=0$ there; the transverse negative density prevents changes on active slices. This is not a general variable-coupling theory.

**R18v5P2, E3 / .18–18a.** In the frame the block entries are $(-Q/4,H_\perp/2,-3Q/4)$ in order $00,01,11$, where $Q=b_2^2+b_3^2$ and $H_\perp=b_{22}+b_{33}$ in unit lengths. On axis only the flux $f_{\rm ax}=w\chi_y/(yL_0^2)$ remains in this block. The mixed pair $\pm i f_{\rm ax}$ survives a real identity shift and positive scaling. The boosted density $(f_{\rm ax}\sinh(2\vartheta)-\Lambda)/\kappa$ is unbounded below. No timelike rest frame and thus no single perfect fluid. Small symmetric stress perturbations preserve the isolated nonreal pair; Lorentz self-adjointness forces conjugate orthogonality by multiplying it by the eigenvalue difference. The repeated transverse eigenvalue is immaterial. This supports [13] against the specific structural-instability argument of [14], **not** dynamical stability.

For an ordinary Euclidean-unit timelike trial vector the squared correction is at least $f_{\rm ax}^2 z+\lambda_*^2 z+(p_\perp-\lambda_*)^2(1-z)$, $1/2<z\le1$. Minimize at $\lambda_*=p_\perp(1-z)$; the remainder is concave, so the infimum is the smaller endpoint value. A symmetric scaled Euclidean reflection maps the trial vector to the required correction at precisely its norm; $(\sqrt z,0,\sqrt{1-z},0)$ realizes every allowed weight. This proves (14) for fixed-frame covariant perturbations. If $p_\perp^2<2 f_{\rm ax}^2$ only the null limit gives the infimum. No conservation or fluid constraint is imposed on the perturbations.

**Independent axial check.** In unit lengths $G_{22}=-(D_0 b_1+b_1^2)$ on axis: the $03$ and $13$ sectional terms vanish there, leaving the $01$ term from $[D_1,D_0]=b_1D_1$. At peak time on the incoming axis, radius $5/2$, $b=1$, $b_1=20m_{\rm pk}$, $D_0 b_1=0$ by the pulse plateau and even kernel. Thus $L_0^2 p_\perp=-400m_{\rm pk}^2$ and $L_0^2 f_{\rm ax}=-8m_{\rm pk}$. Here the distance is actually $8m_{\rm pk}/L_0^2$, attained by cancelling the flux, not merely the weaker null-limit floor. This event need not lie on the selected line.

**R18v5E4 / .19–19a.** Residual NEC requires $\mathcal Q(N_+,N_+)\le G(N_+,N_+)$, not just a large norm. For only $\ell_P^2$ times curvature products or second covariant curvature derivatives, absolute coefficient sum after full frame expansion at most $B_{\rm loc}$, the magnitude cap is $B_{\rm loc}D_{\rm loc}\ell_P^2/L_0^4$ with $D_{\rm loc}=12326975569920>749568^2$. The support length $26/32$ and $\int\beta=\log r$ give the stated strict ray requirement $B_{\rm loc}>5.32\cdot10^{17}$. The four-box density at the unit mollifier argument is $(32-12v^2+3|v|^3)/96$ by simplex inclusion-exclusion. Positive covariance with the decreasing mollifier on $[0,1]$ gives $m_{\rm pk}>115/384$; symmetric box averages preserve central maximality. The attained equatorial minimum is $-100m_{\rm pk}^2/L_0^2$, not $-25/L_0^2$. On the axis instead $-L_0^2G(N_+,N_+)=16m_{\rm pk}>115/24$, requiring $B_{\rm loc}>3.88\cdot10^{19}$ globally at the stated large scale. Necessary only; no bound on nonlocal, state-dependent or lower-order terms. An actual source needs equations, conserved matching and, for a quantum model, state and renormalization data.

**R5 / S01d.** Negative null contractions already occur on the open slab. The null limit of WEC or SEC implies NEC, DEC implies WEC. Entries are global conditions, not signs everywhere.

| Object | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Endpoint relations and scalar fluxes | undefined | undefined | undefined | undefined |
| Flat $G$, zero stress and flat zero-model residual | saturated | saturated | saturated | saturated |
| Stipulated zero $\mathcal Q$ in either case | saturated | saturated | saturated | saturated |
| Isolated left-side $\Lambda g$ | saturated | iff $\Lambda\le0$ | iff $\Lambda\le0$ | iff $\Lambda\ge0$ |
| Pulse $G$, $G+\Lambda g$, zero-model residual | fails | fails | fails | fails |
| Required pulse total under the positive law | fails | fails | fails | fails |
| Unspecified $\mathcal Q$ | unknown | unknown | unknown | unknown |
| Its residual $\mathcal D$ | unknown | unknown | unknown | unknown |
| Realized stress absent such a law | unknown | unknown | unknown | unknown |

## 4. Edge tests: manuscript versus separate journal

**R18v5C2, P3, E2 / .14a–c, v6 §4.6.** The Eulerian slice measure is Euclidean. Integrating the transverse fraction gives $8\pi/3$, hence peak negative magnitude $L_0(\max w)^2 J/(12G_N)$, not ADM mass. The reciprocal wall $x=1/y$ has width $1/6$, $J=\int(c')^2dx>6$ since equality would require nonzero constant slope at smooth joins. For any interior winner $dx/d\tau=x^2(1+wc)$, $P=r-a$ and $P'=aw c'/(1+wc)$ with primes here in $x$. Extend the loss constantly on unvisited parts and set $w=0$ there; no jumps. Then $I=-2\int x\,dP$, and $[a(1+Wc)]'=ac'(W-w)/(1+wc)\ge0$ with endpoints $r,1+W$. This works even for an upper cap $W$.

The gaps $-2u/3-I$ and $u+I$ are $2\int(u-P)dx$ and $2\int Pdx$. Cauchy–Schwarz against $c'$ is **strict** in each: proportionality by continuity contradicts zero slope at the outer and inner endpoints respectively, where the corresponding weight is $\sqrt u$. Integrating by parts against $c$ for the decreasing weight and $-(1-c)$ for the increasing one uses the two ends of the monotonicity inequality. The factors from differentiating $P/a$ and $-(u-P)/a$ are respectively $r/a^2,1/a^2$ against $dP$. Substituting $u-P$ or $P$ equal to a square recovers $r\arctan\sqrt u-\sqrt u$ and $(1+W)(\sqrt u-\operatorname{artanh}\sqrt{u/r}/\sqrt r)$ in (15). No division by $P'$ on plateaus. Each improves **one** side; use both, and divide by $L_0$ for physical gaps. Strictness alone proves no stronger uniform constant. Concentrating the drop near either edge at $u=1/12$ preserves interiority but loses the common wall and derivative budgets.

**Journal only, not v6 or receipt 149.** I hashed [lines 1–34 including LF](../../logs/20261230T030002Z.md#L1-L34) `5f493d5709a4d35e0c30be65cfab4155af3f785465c693c80ecdc8af79290ee9` and [lines 1–46 including LF](../../logs/20261230T030002Z.md#L1-L46) `643f77000624b8972f6270a6fa7a7aaf1567cd86f7b8fbf1a38fdf4503c9b075`. The earlier “inner … not settled” concerns .14f alone.

* **.14d passes.** From $r\le a(1+Wc)\le1+W$, $u-P=a-1\ge h_o(c)$ and $P\ge h_i(c)$ with the journal's positive parts. Their zero regions have rise lengths $1-u/W$ and $(W-u)/(rW)$. Even using the full width, traversing such a rise costs at least $6m^2$ by Cauchy–Schwarz. On the complement this leaves at most $J_0-6m^2$ for the slope. The two changes of variable to loss give exactly (15)'s respective numerators including the $1/W$ factors before squaring. Plateaus cause no extra variation.
* **.14e passes.** Write $\mathcal A=\int\sqrt{h+t}$ and $\mathcal B=\int1/\sqrt{h+t}$ over profile values from zero to one. A positive-length zero set gives $\mathcal A\mathcal B\to\infty$ at zero, and the limit at infinity is one. Strict Cauchy applied to powers $1/4,-3/4$ of $h+t$ gives negative product derivative. The unique $\mathcal A\mathcal B=J_0/6$ maximizes the lower bound; equality requires spent budget and $c'=\mathfrak k\sqrt{h(c)+t}$, $\mathfrak k=J_0/\mathcal A$. Separation gives exactly the required width and uniqueness. This minimizer traverses the passive part in less than the full width, improving .14d strictly; it cannot join smoothly to constants.
* **.14f passes.** At fixed finite budget, convergence to the outer value forces both nonnegative slacks to zero, including the squared slope difference by expansion. Uniform compactness follows for both profiles and losses from the $L^2$ slope cap and $P'\le rWc'$. Uniform limits then give strong slope convergence and $P=u-h_o(c)>0$ for every $x>1/3$; thus $\liminf s\ge3$. Competitiveness gives $H\ge1-u(s-2)>5/6$. Before $c=1/24+\epsilon$ gain is at most that level by unit mass. Afterwards the remaining loss tends to zero (use uniform convergence and the fixed level margin). Away from a set of vanishing length the slopes are bounded below, so $w\,d\tau=dP/(ac'x^2)$ kills the remaining wall gain; on that set use $d\tau/dx\le9$. At core entry remaining time is $3-s+H_{\rm wall}$, at most wall gain in the upper limit. Therefore $\limsup H\le3/24$, impossible. This is separation at each fixed budget, not a measured extra gap.
* **.14g passes for varying shapes.** The inner optimal slope is nondecreasing, so the graph lies below its chord, $\chi(y)\le6/y-2$. At $\chi(s_*)=23/26$ this gives $s_*\le52/25$, hence core entry before shutoff. From three the travel time is at least $(4\log 2-1)/3>1/2$. For the ideal rectangle and core-reaching launches the derivative of gain plus tilt is $r-3/(1+2\chi(s))$, changing sign once. Nonentrants up to three have $H\le1/2$; from three to $7/2$ the bounds $s-5/2$ and $2(7/2-s)$ intersect at $19/6$, giving $H\le2/3$. Even adding $(7/2)u$ loses to $1+2u$. Deeper launches have zero gain, shallower than two gain at most one. This selects the global ideal depth. On the visited wall $a(1+2c)=3$ and on the unvisited part $P=h_i(c)=0$. For budgets approaching from below the inverse profiles converge uniformly. Compress within the slack and convolve constant extensions: the squared slope cost increases by the inverse width factor before smoothing and cannot increase under averaging. Translating then smoothing the rectangle inside the cuts preserves mass and cap. The limiting cutoff is Lipschitz, so uniform objective convergence follows by Grönwall using only that limiting constant and pulse $L^1$ convergence. Unique ideal depth forces every maximizing sequence there. At each fixed interior visited radius the limiting arrival is strictly after switch-on and before shutoff, with core entry still inside the plateau. Thus the terminal normalization fixes $P=r-3/(1+2c)$ there eventually; larger radii are eventually unvisited. Dominated convergence proves the inner infimum, not attainment, and gives no uniform higher-jet regime.

## 5. Primary comparisons opened at the relevant passages

Numbering follows v6. These comparisons do not supply any missing screen hypothesis.

1. [Crandall–Ishii–Lions](https://arxiv.org/pdf/math/9207212#page=17), §3 p. 17 before (3.9): identity/negative-identity block Hessian with unit penalty on $(r\xi,\eta)$, not an invocation of their viscosity theorem.
2. [Olum](https://arxiv.org/pdf/gr-qc/9805003#page=4), pp. 4–6 Condition 1(i–ii), (3)–(8): geodesically generated surfaces, isolated pair, path genericity, negative Ricci term in expansion. Not merely projection support or a complete-line constant.
3. [Gao–Wald](https://arxiv.org/html/gr-qc/0007021v2), (2), (9), §2 Theorem 1, §3 (16)–(17) and Theorem 2: null convergence and genericity throughout. First adds null completeness, both events outside the larger compact set and causal but not chronological relation; second uses smooth completion, timelike boundary, strong causality, compact diamonds and relative-boundary arrival, not finite cuts.
4. [Graham–Olum](https://arxiv.org/html/0705.3193v2), §I Condition 1, §IV.1 Theorem 1, proof and wormhole, §IV.4 final paragraphs: conjectured self-consistent condition, simply connected asymptotically flat globally hyperbolic setting with genericity, order at null infinities. Homotopy restriction can hide a bypass; partial integrals are not complete-line tests.
5. [Fewster–Kontou](https://arxiv.org/html/1907.13604v1#S2.SS2), end §1, §2.2 (18)–(22): $+---$, $G=-8\pi\mathcal T$, affine normal geodesic, fixed final point, initial shape and parallel sum with weight one to zero. Their kinetic sign is not ours.
6. [Piccione–Tausk](https://arxiv.org/pdf/math/9905136), §2 pp. 3, 9–10 (1), (11), Theorem 2.7: same commutator, reversed curvature arguments, initial minus/final plus shapes, normal incidence, terminal tangent coverage and containment of the Jacobi subspace for decomposition.
7. [Santiago–Schuster–Visser](https://arxiv.org/html/2105.03079v2), (2.1) and following text, (2.3), (3.2), (3.19), (4.1): smooth bounded flow and derivatives, flat slices, unit lapse, symmetric gradient and density $G_{00}/(8\pi)$. R18v4C2 resolved: flow is minus their ADM shift.
8. [009:49–53](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) `c0b8a1438a65`, [041:45–51](../../logs/041-hourly-findings-posts-38453871.md#L45-L51) `b73a219a9371`: earlier weighted control construction; see provenance limits below.
9. [Lobo–Visser](https://arxiv.org/html/gr-qc/0406083v2#S2.E13), §II (1)–(2), §II.1 (4)–(5), (10)–(13), (15)–(16): moving center, positive $8\pi$ conversion, same spatial-jet signs after relabeling. Slice integral not mass, directional mean not affine average. R18v4P4a passes.
10. [Le v6](https://arxiv.org/html/2602.18023v6#S3.SS5), (8), §3.5 (35), window paragraph and Table 8(a–b): $G=8\pi\mathcal T$, initially normalized numerical rays with neither omitted tail bounded versus null projections along coordinate paths. No numerical minimum transfers. R18v4P4b passes.
11. [28 December](../../logs/20261228T160002Z.md#which-line-is-selected), .7–15 and [review](../../logs/20261228T160002Z.md#endpoint-review): analytical pulse, gain, derivative repair, conservation. R18v4E1 concerns separate narrow-wall samples; not used as bounds or independently reproduced here. No reliance on .16 uniqueness.
12. [29 December](../../logs/20261229T070002Z.md#further-checks-on-the-selected-line), opening penalties, lines 185–215 and 264–274; [08:00 assessment](../../logs/20261229T080002Z.md#incoming-endpoint-evidence), lines 270–278. Rechecked in §§2–4, not receipt evidence.
13. [Martín–Moruno–Visser](https://arxiv.org/html/1802.00865v2), §2 (21)–(24), §5 following the perturbation examples: contravariant flux $-f_{\rm ax}$, nonreal pair, no causal eigenvector, Type IV stable. Transverse pressure need not vanish; not the stripped core.
14. [Rodal v1](https://arxiv.org/html/2512.18008v1), §3 (8), (11)–(12), §4.1.2 “Structural stability”, §4.2.1 axial paragraph and Fig. 6(a,c); also [journal PDF](https://link.springer.com/content/pdf/10.1007/s10714-025-03495-x.pdf), pp. 22, 28. Minus-flow convention, explicit coupling, numerical axial Type IV precedent. The all-radii description cannot transfer to flat ends. The published instability argument also treats automatic orthogonality as tuning; §3 above addresses this specific inference.
15. [Bobrick–Martire](https://arxiv.org/html/2102.06824#A1.SS3), Appendix A.3 (27)–(29) and following solution: same radial quadratic functional, decay at infinity and inverse-radius tail, not smooth compact joins or selected-ray constraints.

## 6. Formal perimeter, order and remaining decisions

**R1 / S12b partial, R18v5E5 partial.** I used only existing read-only status for `achronal-endpoint-deficit`. The lock was intact. [Challenge](../proofs/achronal-endpoint-deficit/Challenge.lean) `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617` and [Main](../proofs/achronal-endpoint-deficit/src/Main.lean) `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61` matched status and the latter the submitted root. Lines 1–46 match; 7–18 are Euclidean triples, closed truncation and support on all supplied pairs; 22–46 require local feasibility, everywhere first derivatives, unit velocities and their derivatives at zero, two-sided flux derivatives including endpoints and continuous density, orthogonality at both cuts for existence. Challenge 51–65 equals Main 106–120: all aligned interior maxima at every tilt above one in the premise, any two common-interval arms in the bound. Main 48–101 and 121–174 give local nonpositivity, FTC, selection and addition. Only the weak scalar product bound is certified. Challenge's `sorry` at 66 is not in the proof. No curvature, timelike comparison or supplement is certified.

The seven inputs matched [checksums](../proofs/achronal-endpoint-deficit/SHA256SUMS) and [receipt extract](../proofs/achronal-endpoint-deficit/receipts.json) `2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e`, including Mathlib-only Statements. [Comparator](../proofs/achronal-endpoint-deficit/comparator.json): Challenge/Main, `Arrival.advance` only, nanoda enabled, `propext`, `Classical.choice`, `Quot.sound`. Lean `leanprover/lean4:v4.35.0`; [manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` equals Lake pin and export HEAD despite `inputRev` tag `v4.35.0`; preserve “manifest out of date: git revision of dependency 'mathlib' changed”. Resolved plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. All nine package configurations returned HTTP 200 at the resolved revisions.

**2026 UTC order checked against status, anonymous public metadata and bytes.** Dec 12 creation 05:56:51 → submission 186 06:00:47 proved with zero errors/sorries → 149 06:00:52–06:01:52 plain accepted exit 0, reported nanoda and lean-default, run-file config and matched sidecar → [06:17:31 v1](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) `a7f5001c` and report 1 `b548110d` → [08:25:07](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) reports 2–3 `184693d1`, `9b030a90` still on v1 → [09:11:40 joint backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) → [11:11:33](https://github.com/benbromhead/alcubierre_metric/commit/224102343a2c39b59572ab8c65d300fd08bbb081) → [19:14:16 v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) `8dc0118a` lacking matched reviews → [Dec 13 06:19:18 v3](https://github.com/benbromhead/alcubierre_metric/commit/eb79c1fb37feda5a49d209203fc367d55c52df20) `cdbfa91a`, reports 4–5 `d7fe9ccc`, `ef10f134` → [Dec 28 16:28:42 v4](https://github.com/benbromhead/alcubierre_metric/commit/6fc3975a895d0803188042586b14d4a786ed36bb) `4727c47b`, reports 6–7 `59cf82ad`, `c1fad151` → [Dec 29 07:23:17 v5](https://github.com/benbromhead/alcubierre_metric/commit/78c05c7447f9f5e2a3af2891193a6b5d389963e4) and reports 8–9 → local v6. All nine reports matched their public revisions; all nine archive files matched at backfill, `2241023`, v3, v4 and v5.

The lead's archive audit reports two matching internal notes for tasks 235 and 236 (`48ee7fa4…`, `e737f68c…`), not authenticated public originals. Task 237 completion is recorded, no standalone authenticated audit established. No generalization by attribution. **HOLD** original run logs, exact historical imports and checker builds, pre-backfill order and independent pinned replay: internal-only or unavailable, not independently replayable from this extract. No proof job or public v6 check claimed.

* **R18P2 / P07f-P2, S10d–e:** scope, parameters and numbered comparisons pass subject to P1–2 above. **R7/S10a, R9/S10c:** exclude from FRW classification, stationary P05, propulsion and pipeline claims. S10b dictionary is benchmark-only. S10.1–10 correspond here to R3, R7, R9, R1, S12/R8, R2, S10d, S10e, S11, S10c.
* **R10–17, R19, S01a–c, S02a–d/d.1, S03a–e, S04a–d, S05a–d, S08a–e** address sibling geometries. **S11a/a.1, b/b.1/b.2 and variants, b.3–4** concern early cosmology and related models not used here. Unchecked here; no closure or transfer.
* **S12a:** this is the physics half only. Require an independent correctness report with its own calculation on these exact bytes; renew affected checks on changes. **R8/S12c: HOLD. A human QFT-on-curved-spacetime specialist must review before submission.**

## 7. Independent executable calculation

I ran this self-contained JavaScript in isolated JS eval. To reproduce, save as `physics11.js` and run `bun physics11.js`. No external packages, files, project code or imported evidence. For $g_{00}=b^2-1,g_{01}=-b$ and identity spatial block, differentiate the raised connection via $g\,\partial\Gamma=\partial\Gamma_{\rm low}-(\partial g)\Gamma$. Compute coordinate Ricci, change to the frame and separately include the directional derivative of the moving vector in each acceleration. Test 60 integer jets, then one incoming axial jet $b=1,b_1=5,b_{22}=b_{33}=-2$ with other derivatives zero. This last jet illustrates the sign, **not** the prescribed kernel height. For the two relaxations change to $q=\sqrt h$ on the active part, integrate in $q$ by composite Simpson and add the passive part exactly. Solve for $\log t$; compare the direct minimizing integral with its dual. Inner launch uses the passive width $m/(\mathfrak k\sqrt t)$. Budgets are illustrative, not certified pulse costs.

```js
{
const ix=[0,1,2,3], sum=f=>ix.reduce((s,j)=>s+f(j),0);
function metric(b,d,h){
  const inv=[[-1,-b,0,0],[-b,1-b*b,0,0],[0,0,1,0],[0,0,0,1]];
  function dg(i,j,k,t){
    const p=t==null?d[k]:h(k,t);
    return i+j==1?-p:i+j==0?2*(b*p+(t==null?0:d[k]*d[t])):0;
  }
  const low=(l,i,j,t)=>(dg(l,i,j,t)+dg(l,j,i,t)-dg(i,j,l,t))/2;
  const C=ix.map(a=>ix.map(i=>ix.map(j=>sum(l=>inv[a][l]*low(l,i,j)))));
  const dc=(a,i,j,t)=>sum(l=>inv[a][l]*(low(l,i,j,t)-sum(m=>dg(l,m,t)*C[m][i][j])));
  const ric=ix.map(i=>ix.map(j=>sum(a=>dc(a,i,j,a)-dc(a,i,a,j)+
    sum(m=>C[a][a][m]*C[m][i][j]-C[a][j][m]*C[m][i][a]))));
  const sc=sum(i=>sum(j=>inv[i][j]*ric[i][j]));
  const A=s=>{const v=[1,b+s,0,0];return ix.map(a=>(a==1?sum(i=>v[i]*d[i]):0)+sum(i=>sum(j=>v[i]*C[a][i][j]*v[j])))};
  const [x,y]=ric[0],z=ric[1][1];
  return [x+2*b*y+b*b*z+sc/2,y+b*z,z-sc/2,ric[2][2]-sc/2,A(-1),A(1)];
}
let err=0;
for(let j=0;j<60;j++){
  const b=j%5-2,d=ix.map(i=>((i+j+1)*(j+2))%11-5),h=(i,k)=>(i*k+j*(i+k+1))%13-6;
  const [x,y,z,p,m,n]=metric(b,d,h),Q=d[2]**2+d[3]**2,H=h(2,2)+h(3,3);
  const tests=[x+Q/4,2*y-H,4*z+3*Q];
  for(const s of [-1,1]){const a=s<0?m:n; tests.push(a[0]-d[1],a[1]-(b+s)*d[1],a[2]-s*d[2],a[3]-s*d[3])}
  err=Math.max(err,...tests.map(Math.abs));
}
console.log('max error',err);
console.log(JSON.stringify(metric(1,[0,5,0,0],(i,j)=>i===j&&i>=2?-2:0)));
const D=749568*4672*3520,u=1/12,r=1+u,W=2;
console.log(D,(2*32*Math.log(r)*1e32/(3*26*D)).toPrecision(7),(115e32/(24*D)).toPrecision(7));
function edge(inner,N,J){
  const m=(1-u/W)/(inner?r:1),dq=Math.sqrt(u)/N;
  function ints(t){
    let A=m*Math.sqrt(t),B=m/Math.sqrt(t),gap=0,base=0;
    for(let i=1;i<=N;i++){
      const q=dq*i,v=Math.sqrt(t+q*q),dz=2*q*dq*(i===N?1:i%2?4:2)/3*
        (inner?(1+W)/(r-q*q)**2:r/(1+q*q)**2)/W;
      A+=v*dz;B+=dz/v;gap+=q*q*dz/v;base+=q*dz;
    }
    return [A,B,gap,base];
  }
  let lo=-45,hi=20;
  for(let j=0;j<64;j++){
    const mid=(lo+hi)/2,[a,b]=ints(Math.exp(mid));
    if(a*b>J/6)lo=mid;else hi=mid;
  }
  const t=Math.exp(hi),[a,b,gap,base]=ints(t),k=J/a;
  const row=[2*base**2/J,2*base**2/(J-6*m*m),2*gap/k,2*(a*a/J-t/6)];
  if(inner)row.push(1/(1/3+m/(k*Math.sqrt(t))));
  console.log(inner?'in':'out',N,J,row.map(x=>x.toFixed(13)).join(' '));
}
for(const j of [6.2,14.226877,30]) for(const i of [false,true]) edge(i,4096,j);
}
```

Observed: maximum discrepancy against the **corrected** acceleration and three block tests; frame $00,01,11,22$ and coordinate accelerations in order minus, plus; $D_{\rm loc}$ and the two coefficient thresholds; edge, subdivisions, budget, (15), elementary, direct relaxed, dual relaxed and (inner only) ideal depth. Finite tests and quadrature, not certificates or enclosures.

```text
max error 0
[0,-2,0,-25,[5,0,0,0],[5,10,0,0]]
12326975569920 5.327833e+17 3.887139e+19
out 4096 6.2 0.0000200796480 0.0001805348411 0.0002181157354 0.0002181157354
in 4096 6.2 0.0001641665818 0.0006764205442 0.0009267210179 0.0009267210179 2.0506581961788
out 4096 14.226877 0.0000087506076 0.0000142826116 0.0000142970263 0.0000142970263
in 4096 14.226877 0.0000715429540 0.0001067849743 0.0001073636948 0.0001073636948 2.0071497890991
out 4096 30 0.0000041497939 0.0000050835417 0.0000050841950 0.0000050841950
in 4096 30 0.0000339277602 0.0000402230198 0.0000402539610 0.0000402539610 2.0027402713550
```
