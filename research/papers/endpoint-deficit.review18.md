<!-- review: correctness 6c8dd7b9c99dcff1e4e072232cef0345f22c7a9a63a68ae80968ffeb63bb0bb0 -->
# P07f · Independent correctness review 18 · v10

**Agent verdict: retain the internal helper and analytical example; HOLD submission.** No mathematical defect found in (1)–(15) or the new §4.5 tests at their stated scope. I get the printed off-knot rational bound exactly. The launch obstruction survives cancellation of the top three linear time orders. Neither statement is a consequence of receipt 149. No physical matter realization, public challenge-first history or independent clean replay established.

**Abstract.** The Euclidean sharp value at $\delta/R=1/2$ is $-1/8$ for the product, not the integral. For the full smooth spacetime (6), $T=\delta=1$, $R=6$, $M=2$, $r=13/12$, the final-unit complete achronal line has $-1/12<L_0\mathcal I<-1/18$. At $L_0=10^{16}\ell_P$ the Eulerian absolute jets are small together but the affine pointwise relative test fails. Residual NEC needs an expanded absolute coefficient sum above $4.46448\cdot10^{20}$ at one event, not a species count. For each fixed finite scale and fixed constant list, the residual forward contraction has both signs on every sufficiently early active slice. The analytical supplements below are separate from v10.

**Evidence.** I hashed [v10](endpoint-deficit.md) to the full SHA-256 in the marker; the read-only original and public [v9](https://github.com/benbromhead/alcubierre_metric/blob/e262a11d3c8870fc236d818aee5ec51428f147e3/research/papers/endpoint-deficit.md) both gave 72fc34e6dbdf549cdc2945d0ecaee3d99ce2a9e093bc98d4feaa06b74767dd66. I read the actual [16](endpoint-deficit.review16.md) fd2beafb994fff1bfea54e076d4e12349a302d997ead0617bf8ae9e39aad74db and [17](endpoint-deficit.review17.md) 2fa3620629467e53582c15e7934f742d260f1ecd1d9ade8648e8e5199ed46376, matching public bytes; neither reviewed v10. Earlier report SHA-256 prefixes, in order 1–15: b548110d, 184693d1, 9b030a90, d7fe9ccc, ef10f134, 59cf82ad, c1fad151, 9401db96, 68c65e06, a928ef83, b00738e7, 29eb259c, 110963c2, 82ddcbb2, 86df3938. I checked inherited objections against [002](../../logs/002-six-draft-review.md) 4003a69e8c58, [003](../../logs/003-review-requests.md) f7b883ed0645, [049](../../logs/049-review-endpoint-deficit.md) b1d276cde115, [31 Dec](../../logs/20261231T090003Z.md) 493ade8dbc78, [1 Jan 01:00, especially lines 7–78, 176–257](../../logs/20270101T010003Z.md) 2c16994128d871a2e9ab51a2422d1cb63ecbb39d7b4a1096cf95039d12eaf4d1 and [02:00, lines 99–125, 150, 191](../../logs/20270101T020003Z.md) 59613fc365017f28558172632fdba016c7ffc04cf77a098ea9b434d8319a9742. Numbered equations, references and manuscript sections follow [v10](endpoint-deficit.md#references); report sections are explicitly identified.

| Review notation | Meaning |
|---|---|
| $L,L_0,\ell_P$ | Scaled endpoint norm, cut unit, Planck length |
| $D_0,D_i,n,N_\pm,K$ | Eulerian normal, spatial basis, axis 1, axial time-one nulls, affine tangent |
| $b,a,H,Y$ | Scalar flow $w\chi$, spatial gradient, spatial Hessian, componentwise $D_0a$ |
| $y,\widehat x,\gamma$ | Radius in cut units, radial unit vector, axial projection of that vector |
| $G,\mathcal Q,\mathcal D,\mathcal T$ | Einstein tensor, geometric model, residual, prescribed total stress |
| $m,V,x,u,q,F$ | Smoothed unit kernel, unit mollifier variate, second moment, inward argument $10(5/2-y)$, $(25-u)^{-1}$, negative scaled peak-equator forward contraction |
| $k,a_*,s,h$ | Last nonzero profile index, its pulse derivative, elapsed launch time, interpolation step |
| $Z,t,l,C_Z,A_Z,B_Z$ | Frozen tangent, its axial component and squared length, mixed curvature, circle and augmented angular factors |
| $m_c,H_c,P_c$ | $-\chi'$, $m_c+\lvert \chi''\rvert$, $wH_c+\lvert w'\rvert m_c$ |
| $d,W,X,C,P,J,J_0$ | Tilt excess, pulse cap, reciprocal radius, $\chi(1/X)$, speed loss, slope cost and budget |
| $h_o,h_i,\theta,A_0,B_0,k_0,\mu,E_o$ | Relaxed outer and inner weights, dual parameter, integrals, slope multiplier and floor, outer excess |

## 1. The two new tests

**R18v9E1, v8C1/E4, v7E2, v5E4, S01d — pass.** The metric reduction in report §2 gives $G_{++}=-|a_\perp|^2+\operatorname{tr}_\perp H$ in cut units. The plus sign is important. At fixed $y$ the result is affine in $\gamma^2$ and concave in $w$; zero, peak pole and peak equator are attained corners. Inclusion–exclusion on four width-two boxes gives the CDF $[(s_0+4)^4-4(s_0+2)_+^4]/384$ on $[-4,0]$. Reflect its derivative to get the central density $(32-12s_0^2+3|s_0|^3)/96$. Strict positive covariance with the decreasing mollifier on $[0,1]$ gives $m(0)>115/384$. Box averaging preserves even decrease. Thus the density minimum is $-100m(0)^2$, whereas the peak equator at $5/2$ already beats the whole forward axis ($400m(0)^2+8m(0)>20m(0)$). The radial derivative of the magnitude there is negative since $\chi'''\ge0$ and $\chi'<0$. The strongest forward test is not the minimum-density event.

At $y=73/30$, $u=2/3$, we sample $s_0=u-V\in[-1/3,5/3]$. Replacing $|s_0|^3$ by $s_0^3$ subtracts $2|s_0|^3$ on the negative part; replacing $s_0|s_0|$ by $s_0^2$ adds $2s_0^2$ there. Positive mass makes both comparisons strict, **in opposite directions**. Thus
$$96m>32-12(u^2+x)+3u(u^2+3x),\qquad -96m'>24u-9(u^2+x).$$
Both lower bounds stay positive and decrease with $x\in[0,1]$. Differentiating $v^{2j+1}(1-v^2)^2\psi_1(v)$ and integrating leaves the even-moment coefficients $2j+1,-4j-8,2j+5$. The ratio map has positive derivative and denominator at least $2j+3$ on the unit interval. The attached integer matrix product propagates both endpoints. At depth eight $x<5914609/37366817$; $\chi'=-10m$, $\chi''=+100m'$, so
$$ F=400m^2-200m'+600m/73>65429057588674113076525/1188892483511476961808>55.03362.$$
Using even the rounded lower bound gives $55.03362\cdot10^{32}/12326975569920>4.46448\cdot10^{20}$. Indeed residual NEC requires $\mathcal Q_{++}\le G_{++}<0$ and every allowed monomial has magnitude at most $D_{\rm loc}/L_0^4$. Equality at the excluded cap fails too. This is an eventwise necessary bound for a representation **after** expanding the null slots; variable weights multiply finished components. The line test instead uses $\int\beta=\log r$, duration $26/32$, $y<3$ at a positive maximum, giving the weaker $>5.32\cdot10^{17}$ with $N_+$, not $K$.

At the older $u=1$ knot the cubic needs no one-sided substitution: $96m=23-3x$, $-96m'=15-9x$. Depth three recovers the $7/41$ upper endpoint; depth 128 brackets the magnitude in $[52.2635219101,52.2635219102)$. Endpoint errors multiply by $(2j+5)r_j^\psi b_j^\psi/(2j+1)$, yielding at most $(2N+1)(2N+3)M_{2N}^\psi/3$ by telescoping, rapidly decreasing by endpoint flatness. The historical identification in [19] also checks: $v^2/(1-v^2)$ gives the unnormalized integral $e^{-1}\Gamma(j+1/2)U(j+1/2,0,1)$ by [DLMF 13.4.4](https://dlmf.nist.gov/13.4#E4) (positive real first parameter and zero phase); [13.3.7](https://dlmf.nist.gov/13.3#E7) at $(j+3/2,0,1)$ gives the recurrence. No quadrature premise or asserted optimal budget.

**R18v8E2, .19f–h — pass, including cancellations.** Work in cut units at fixed finite $L_0$. The frame brackets are linear in spatial jets $\partial_i b$. Koszul is algebraic in those brackets. Linearizing curvature differentiates a bracket once, and each covariant derivative differentiates once more. Replacing $D_0$ by $\partial_\tau$ at first order is legitimate: advection adds another factor of $b$. Slot corrections, including the derivative slot, also add factors. The symbolic check finds no time jet above three in **any** second covariant derivative, including nonlinear terms. Every linear term is a fourth jet with a spatial index; curvature products start at degree two. Spatial compactness and bounded jets then give the uniform $O(M_{\rm on}^2)$ error on the launch collar. The subtraction and scale merely multiply the constant fourth-order operators by signed constants. No regularity of a ratio of vanishing jets is assumed.

Every linear profile has zero spatial integral. Even an arbitrary fourth-order constant operator contributes zero against $x_2^2$ by integration by parts. The Einstein term contributes $2\int\chi>0$. Thus at least the zeroth profile survives. For signed nonzero compact profiles outside v10 one can use the Fourier polynomial instead: the quadratic symbol cannot cancel a homogeneous quartic on an open set. A commutator of covariant derivatives can cancel its entire linear part without being zero; inferring the size of the remainder from a nominal highest time order would not work.

At $0<s<2\epsilon$, the four box increments lie in a simplex of volume $(s-v)^4/24$ conditional on mollifier increment $v$. The height and four uniform densities give exactly $2/[24(2\epsilon)^4]$. The other rectangle edge is inactive. Differentiation through order four yields positive integrals, so for **every possible** $k\in\{0,1,2,3\}$, $a_*=w^{(k)}$ is positive, increasing and bounds the whole past, including the flat past. Lower orders cost $a_*s^{k-i}/(k-i)!$. In the degree-six backward interpolation of $w^{(k)}$, the actual highest derivative needed for the remainder is at most ten, bounded on a fixed neighborhood. The nodes may precede launch. With $h=a_*^{1/7}$, inversion of the constant matrix $((-i)^j/j!)_{0\le i,j\le6}$ gives $|w^{(k+j)}|=O(a_*^{1-j/7})$ through $j=3-k$. In the worst case $k=0$, $M_{\rm on}^2/a_*=O(a_*^{1/7})\to0$. All lower linear orders are negligible; all higher linear profiles vanish identically. This proves uniform convergence after division, hence two fixed balls of opposite sign, even when only the Einstein order survives. Common compact support gives normalized negative mass tending to half the leading profile's $L^1$ norm. Reflection gives a corresponding end test; for arbitrary flat launches only absolute records are justified, not every slice. No uniform launch window over lists and no selected-ray claim.

**Minor clarification, not a defect:** the weighted Laplacian in “Limits” illustrates loss of zero mean, not an allowed order-four model term. An example *inside* the list is $\chi$ times the $(D_2,D_2)$ second derivative of the mixed component $g(\mathcal R(D_2,D_1)D_2,D_0)$. Its linear spatial integral is $-w\int(\partial_{22}\chi)^2/2\ne0$ during activity, by two integrations by parts. Neither example alone proves a repair.

## 2. Independent geometric and scale reduction

**R18v4C2/P4a/P4b, v6P1.** Start with the orthonormal coframe $d\tau,dx^1-b\,d\tau,dx^2,dx^3$. Its dual has only $[D_0,D_i]=-a_iD_1$ and reversals. I computed the connection, curvature, traces and two covariant derivatives in the attachment without importing a tensor formula. In cut units I obtain
$$4G_{00}=a_1^2-a^Ta,\qquad 2G_{0i}=n_i\operatorname{tr}H-H_{1i},$$
$$4G_{ij}=2[n_i(Y_j+a_1a_j)+n_j(Y_i+a_1a_i)+a_i a_j-(a^Ta)n_i n_j]-(4Y_1+3a_1^2+a^Ta)\delta_{ij}.$$
Both null accelerations have time component $+a_1$ and spatial parts $\pm a$. Thus (11)–(12) follow, with cancellation of all $Y$ in the axial tests, **not** in transverse stress. The spatially constant control has zero brackets and curvature at every order; the inertial translation also gives just $\Gamma^i_{\tau\tau}=-H_{\rm flat}''n_i$ in coordinates, where $H_{\rm flat}$ denotes the flat translation profile.

**R18v7C1/P1/E1, v8C2.** On the peak central sphere $Y=Hn$, $a=-A_{\rm s}\widehat x$, $H=-h_{\rm s}(I-\widehat x\widehat x^T)$. Contracting the above matrix gives the printed Gram identity: the quadratic terms after adding $A_{\rm s}^2$ are $A_{\rm s}^2(\omega_r^2+\Delta_{\rm G}/2)$ and the Hessian terms after adding $h_{\rm s}$ give $h_{\rm s}[(1-\omega_n)(2+\omega_n-\gamma\omega_r)-\gamma^2]$. Use $\gamma^2\le3\omega_r^2+3(1-\omega_n^2)/2$ and $2(1-\omega_n)\gamma\omega_r\le(1-\omega_n)^2+\omega_r^2$. Pure axial-cosine terms cancel, leaving coefficient $A_{\rm s}^2-7h_{\rm s}/2>0$. Equality needs $\omega_r=0$ then $\omega_n=1$ from the second inequality, sufficient exactly at the equator. The axial oblique improvement $h_{\rm s}^2/A_{\rm s}^2=4/25$ is smaller than $h_{\rm s}$ and requires its own cap. No global sky minimum follows.

**R3, S10.1, R18v4C1/P1/P2/E1, v5E1.** Each differentiated box costs inverse half-width in variation. Up to four differentiations can use distinct boxes. For Cartesian radial derivatives the Hessian is the tangential projector divided by $y$; differentiating gives third/fourth component caps $3/y^2,15/y^3$. The cutoff chain rule stays within $32^j$. Products cost $2^j$ at output order $j$, giving $2(1600)96+48(96)^2=749568$. The rank/order pairs $(4,1),(5,0)$ give factors 4672, 3520 respectively, not rank five at order one. Their product with 749568 exceeds $749568^2$. At $10^{16}\ell_P$ smoothing lengths are $3.125\cdot10^{14},10^{15}$ Planck lengths; simultaneous fixed-frame Planck bounds are $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$. The mean-value transverse section has magnitude $L_0^{-2}$, Planckian at $L_0=\ell_P$. Ratios to the curvature supremum with Planck factors are at most $5\cdot10^{-7},2.5\cdot10^{-19}$. Flat joins and affine length at most $L_0$ give lower sup bounds strictly above $1/18,2/9,4/3$ for the contraction and its first two affine derivatives in cut units by the nearest-end envelopes. A finite relative pointwise second derivative bound propagates zero on successive short intervals, impossible even if zeros were omitted initially. No all-boost bound, inherited narrowing-wall bounds, or physical identification of a coefficient sum as an adiabatic length.

## 3. Scalar, causal and physical boundary

**R18a/b/b.1/c/d/d.1 — pass.** The origin forces $L\ge T+\delta$; losing at most $(r-1)R$ still beats escape. This places both winner and every dominator inside. Each improvement is nonnegative and their weighted sum is nonpositive, proving global support. Without escape, adjoining $(-3n,3n)$ to the unit-ball example destroys support without changing the truncation. The singleton lacks unit variations. At an interior maximum the squared norm has second derivative nonpositive by the mean value theorem, requiring no continuous second derivatives. The mismatch square is $(r-1)^2+r\|\eta-\xi\|^2$; the other term is $L$ times the primitive difference by FTC. Repeating an arm works for the scalar sum, not a Ricci trace. Negativity somewhere is forced; endpoint-zero changes defeat a prescribed-point sign. A long constant-density interpolation suppresses amplitude and derivatives without providing geometry.

The ball tie at three still needs screens; above three no interior winner exists. Quartic maximization gives the capped cube root, with both endpoint velocities equal since $q_{\rm eq}+(1-q_{\rm eq})=1$ for equality scale $q_{\rm eq}$. At $5/4$ each arm gives $-1/(16C_{\rm size})$ for size $C_{\rm size}$, product sum $-1/8$ versus ball $-9/8$, no unscaled uniform negative gap. At tilt coefficient $3/4$ a winning boundary ties the origin, not universal interiority. For $5/8$ take offset, radius, displacement $(15/8,1/16,23/16)$: $523/256>517/256$ but projection below $3/2$. Above $3/4$ witness radius below $2-3/(2c)$ for tilt coefficient $c$ leaves only the boundary. The translated flat example has true frequencies $1,1$: full competition reaches $5/2>9/4$ while preserving support and violating escape.

**R18P1 / P07f-P1, P1.1–3, v5C1/E1/P1, v6M1; R4/R6/S10d/.7 — pass for (6).** The lapse-one cone gives the entire measurable control ball. The unit-mass pulse bounds every subarc by two, so launches at six stay beyond the wall. The drift-subtracted increment inequality passes to uniform limits of bounded 3-Lipschitz graphs and recovers the a.e. control. The origin witness is flat. An interior maximum permits both launch signs, yielding initial adjoint $re$ from final $e$ and terminal longitudinal response $r$. The nonvanishing adjoint selects the unique unit maximizer a.e.; the smooth representative obeys (8), with explicit time derivatives cancelling in the time momentum equation. Subtracting a null multiple preserves the parallel screen Gram matrix. Differentiating adjoint orthogonality makes the control derivative tangent; normalization realizes both signs with the same unvaried time map. Twice varying zero action gives the boundary final minus initial with weights $1,r$, kinetic minus tidal by curvature antisymmetry. The two columns give (9) with a common weight before imposing unit speeds. At constant one the upper bound $L\le5/2$ yields $-1/180$.

The scalar envelope may fail at fixed projection ($-n$ and depth two); it is attained jointly by changing to $n$. Depth two has gain one and zero gain derivative, depths at least four zero gain. Comparing to six forces depth strictly between two and four and positive gain for interior winners, even at a boundary tie. The ratio to six minus depth increases at two and vanishes at four, hence the transition lies in $(1/4,1/2)$. The integrating factor preserves strict loss. Equality forces axial control and constant transverse offset; stationarity gives $\int\beta=\log r>0$, so the offset vanishes. This isolates even the full transverse planes, not necessarily the optimizing depth. By $\dot\alpha=-\alpha\beta$, the loss measure $\alpha\beta\,d\tau$ has mass $d=1/12$ at drops in $2<y<3$, giving (13) as its $-2/y$ moment. Initial-unit normalization divides by $r$. Nonzero tidal trace implies path genericity by contraction with a complementary null and transverse vectors in [3, (9)]. Rotation symmetry makes the screen Jacobi matrix scalar, convex prior to any first zero starting at one with zero slope: zero shear is possible. Exterior rays defeat global genericity.

A bypass anywhere would allow slower short pieces at both outer flat ends; propagating the controls to nearby bypass endpoints preserves timelike separation by openness. Both cut projections improve strictly, contradicting support on **all** competitors. The slab truncates the line and extends; attaching both flat ends does not cure the negative wall or onset witnesses. The full chart has Cauchy slices by continuation at finite coordinate-time limits. Separately, on every normalized geodesic excursion $|\alpha|>1$ the momentum-square ratio to $\alpha^2$ is at most two, so the variation of log absolute speed costs at most $10\int w$, restarting at each unit crossing, even for spacelike geodesics. Bounded velocities permit continuation at finite affine endpoints. Both full geometries are complete; a short boundary-reaching geodesic in a connected smooth same-dimensional extension would contradict uniqueness. No rough-extension or round-sphere conclusion.

**R2/R5/S10b/.6, R18P1.4/M4.1/v3P1/v4P3.** With light speed and $\hbar$ one, $G_N=\ell_P^2$. The zero model specifies zero real scalars, Weyl or Dirac spinors and vectors, no independent state and zero finite curvature terms. Model stress on the right enters with $+8\pi\ell_P^2$; moving a counterterm from the left reverses sign. $\mathcal D=G-\mathcal Q$ is a residual of dimension length$^{-2}$, not realized matter. The benchmark minimum $\kappa/(8\pi\ell_P^2)=1$ is stipulated. With $\Lambda=0$ the transverse stress witness is $-10^{-32}\ell_P^{-4}/(8\pi)$ and the attained minimum has $100m(0)^2$ times its magnitude. The stress integral has dimension length$^{-3}$. Weights $3,1$ reverse the average of masses $-1,2$; on this particular line pointwise nonpositivity gives bounds $\mathcal I/\kappa_{\min},\mathcal I/\kappa_{\max}$ with no universal variable-coupling floor. For separate conservation and time-only coupling, Bianchi requires the normal row zero wherever coupling changes, forcing $\Lambda=0$ in the exterior and contradicting active wall density.

**R18v5P2/E3, v6E1, v7P4/E3/P2.** The isolated nonreal pair $\pm i f_{\rm ax}$ persists locally and excludes a single perfect fluid. Conjugate orthogonality follows from Lorentz self-adjointness, not fine tuning. Eliminating the real eigenvalue at fixed Euclidean-unit timelike axial-plane weight $z_*>1/2$ gives squared cost $f_{\rm ax}^2z_*+p_\perp^2 z_*(1-z_*)$. A scaled reflection attains each directional cost, so concavity gives (14), null limit only below $p_\perp^2=2 f_{\rm ax}^2$. At fixed incoming $0<\chi<1/2$ with strict slope the worldline is timelike, with infinite proper tails. The pressure includes the convective $+w^2\chi\chi''$ inside $Y_1$; the bounded correction to the log derivative in the ratio cannot prevent both regimes. At pure flux a time-one null needs norm cost at least $|f_{\rm ax}|$; the axial correction gives null dust. The isotropic one passes the timelike and trace-reversed tests but gives $-|f_{\rm ax}|/2$ on opposed transverse nulls at axial cosine $1/2$. For a compact separately conserved smooth symmetric residual, the geodesic normal and unit determinant give the negative spatial work integral. Paired causal inequalities bound each spatial entry by density. Grönwall from the empty past followed by the causal mixed-row bound forces zero under DEC, not NEC alone.

| Tensor or data (global except event tests) | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar data | undefined | undefined | undefined | undefined |
| Flat $G$, vacuum stress, flat zero-model residual, either zero model | saturated | saturated | saturated | saturated |
| Left $\Lambda g$ | saturated | iff $\Lambda\le0$ | iff $\Lambda\le0$ | iff $\Lambda\ge0$ |
| Pulse $G$, $G+\Lambda g$, prescribed total, zero-model residual | fails | fails | fails | fails |
| Residual under excluded cap or constant launch list | fails | fails | fails | fails |
| Model if residual passes NEC at witness | fails | fails | fails | fails |
| General model, unrestricted residual, one-component repair alone, unsourced stress | unknown | unknown | unknown | unknown |
| Pure-flux event: axial repair | holds | holds | holds | holds |
| Pure-flux event: isotropic repair | holds | holds | fails | holds |
| Separate .19n/o algebraic residual / negative dust model | holds / fails | holds / fails | holds / fails | holds / fails |

One negative null test defeats WEC and SEC by limits and DEC by WEC. A failure somewhere is not negativity everywhere.

**R18v5C2/P3/E2, §4.6.** The angular integral $8\pi/3$ yields signed peak $-L_0 W^2J/(12G_N)$, not ADM mass. Reciprocal width $1/6$ and flat joins force $J>6$. With zero pulse on unvisited portions, $P'=\alpha w C'/(1+wC)$ and $\alpha(1+WC)$ is nondecreasing from $r$ to $1+W$. This gives $C\ge P/(W\alpha)$ and $1-C\ge(1+W)(d-P)/(W\alpha)$. Integration by parts gives gaps $2\int(d-P)dX$ and $2\int P\,dX$. Weighted Cauchy is strict at the edge with positive weight and zero slope. Integrating the two square roots against $dC$ and $-d(1-C)$ gives the factors $r/\alpha^2,(1+W)/\alpha^2$ against $dP/W$, also for plateaus. The substitutions $\sqrt{d-P},\sqrt P$ give the stated arctangent and artanh, one bound per edge. Divide physical gaps by $L_0$. Narrowing separately approaches each limit without a common budget.

## 4. Separate journal checks, not claims of v10 or receipt 149

**R18v9E2 / .19m.** I checked the entire [01:00 sign partition](../../logs/20270101T010003Z.md#where-the-forward-contraction-is-most-negative), not only the witness, and the [02:00 comparison](../../logs/20270101T020003Z.md#the-maximum-for-one-direction). Each centered average has negative derivative inside the positive half-support by the unequal endpoint values, starting at support radius one. Reflection thus favors $u>0$. Set $f=F/200=2m^2-m'+qm$. Then $f'=(4m+q)m'-m''+q^2m$, positive at zero, and
$$f''=4(m')^2+(4m+q)m''-m'''+2q^2m'+2q^3m.$$
On $[0,1]$, $96m''=-24+18\mathbb E|u-V|$, $m'''=3\Pr(|V|<u)/16$, $m\ge(23-3x)/96>7/30$. On the first half $|m'|\le1/8$ and $\mathbb E|u-V|\le\sqrt{1/4+1/5}<.7$; $1/16+2/(3\cdot24^3)<(14/15)(11.4/96)$. On the second half $|m'|<15/96$, $-m''\ge1/16$, $m'''\ge3/32$ by even decrease; $4(15/96)^2+2/(3\cdot24^3)<(14/15)/16+3/32$. Thus $f''<0$ throughout.

For $1\le u\le7/3$ include $-4(u-V-2)_+^3/96$ and no next knot. Through two the derivative of $96m''$ is at least six, so $m'$ is convex. At one and $3/2$ the respective numerator upper bounds $-15+9/5$ and $-36+81/4+9/5$ give $m'<-.13$. On this subinterval $m>1/8$ by bounding the truncated cube by $1/8$ at $3/2$, and $m''\ge-1/16$. Hence $f'<-4(.13)/8+1/16+1/1200<0$. The correction to $96m''$ at $3/2$ costs at most $24/16$ against three by comparison with the uniform tail. On $[2,7/3]$ use $\mathbb E(u-2-V)_+\le u-2+1/4$ to get $96m''\ge18-6u$. Subsequently all arguments exceed or equal $4/3$, where the central, outer and zero pieces are convex with matching slope. Thus from $3/2$ to five, $-m'\ge m/(5-u)>qm$ implies $f'<0$. Exactly one maximal radius for this direction follows. The attached bisection approximates it, not a certified decimal, unique event, sky extremum or optimal budget.

**R18v8E3/P1, v9P1/E3 / .19i,n,o.** Independent mixed-slot check of [17 §6](endpoint-deficit.review17.md#6-separate-switch-on-and-spatial-patching-evidence) (report 17), [01:00](../../logs/20270101T010003Z.md#spatial-weights-and-all-four-residual-conditions) and [02:00](../../logs/20270101T020003Z.md#the-tensor-completions). These constructions assume freedom to assign frame components, not a covariant law. From the symbolic curvature reduction,
$$C_Z=g(\mathcal R(Z,n)Z,D_0)=-w(\chi_{ZZ}-t\chi_{nZ})/2=-w(l-t^2)\chi'/(2y).$$
Freeze all slots before differentiating. Expanding the radius of $\mathbf x+\sigma n+\zeta Z$ through four gives for the Hessian difference after two more $Z$ derivatives $3l(l-t^2)(\chi''/y^2-\chi'/y^3)$; after two more $n$ derivatives the top term is $\gamma^2(l-3t^2)\chi'''/y+O(H_c)$. Every fourth radial derivative vanishes by a tangent slot. Likewise one $n$ derivative costs $O(H_c)$. The exact polynomial check below tests each radial Taylor power. The unit-circle mean has $\langle t^2\rangle=(1-\gamma^2)/2$, so $A_Z=(1+\gamma^2)/2$. The unmodified advective factor $\gamma^2(3\gamma^2-1)/2$ can be negative. Adding the unnormalized $Z=\widehat x\times n$ in the time-slot test adds $\gamma^2(1-\gamma^2)$, leaving $\gamma^2 A_Z$; the bare mean factor becomes $B_Z=(3-\gamma^2)/2$. No polar division.

* On both spatial collars the cubic simplex for $m_c$ gives $m_c\le\operatorname{dist}(y,\{2,3\})|\chi''|/3$ and $\chi'''<0$ on the active side. For two tangent derivative slots the averaged principal term is $-3w A_Z(\chi''/y^2-\chi'/y^3)/2$. Slot corrections including the derivative slot cost $O(wm_c)$ times bounded first derivatives, plus $O(wH_c)$ times curvature tending uniformly to zero, plus two-connection terms. Thus the remainder is $o(w|\chi''|)$ uniformly even as $w\to0$, with exact zero on flat slices. Signed collar multiples pay $wH_c$.
* On an overlapping closed middle annulus $m_c$ has positive minimum. For .19i the ordinary time pair hits the exact mixed component, giving $m_c A_Z w''/(2y)$; errors from material differentiation and frame slots are bounded by a constant times $w|w''|+(w')^2+w|w'|+w^2$. At each time edge $w''>0$, $|w'|/w''\le s_t/3$, $w/|w'|\le s_t/4$ for distance $s_t$ from that edge. The remainder is $o(w'')$. On the remaining compact active product the sum of curvature-entry squares has positive minimum by the nonzero mixed mean. Add a fixed multiple and combine with the collars by smooth radial weights. Circle moments are the tangent projector over two and the three paired projector products over eight. Extend coefficients over flat joins and cut off away from zero radius. They multiply finished entries. This gives a smooth majorant of $wH_c$ and, after scaling, of the forward magnitude, not yet a whole-tensor test.
* For .19n the coordinate-time pair uses $T_c=D_0-w\chi D_1$. Curvature is $O(P_c)$, and $P_c^2=O(wH_c)$ by $(w')^2\le2\|w''\|_\infty w$ from nonnegative Taylor control. Slot matrices $O(wm_c)$ multiply bounded derivatives; differentiated matrices $O(P_c)$ multiply curvature. The subtracted acceleration $\nabla_{T_c}T_c=-w'\chi D_1+O(wm_c)$ is potentially dangerous, but the projected $\nabla_1\mathcal R$ costs $O(wH_c)$ by the frozen one-tangent cancellation above. The result is $m_c A_Z w''/(2y)+O(wH_c)$ uniformly, not just at fixed radius.
* For .19o the $D_0,D_0$ acceleration vanishes. The one-advection cross terms cost $O(wH_c)$, including derivatives of the advector. The two-advection contribution gives the augmented result $m_c B_Z w''/(2y)-w^3\chi^2\gamma^2 A_Z\chi'''/(2y)+O(wH_c)$. The extra term helps on both collars and is $O(wH_c)$ in the middle. Thus either construction dominates $|w'|m_c$ up to $O(wH_c)$ by the two time-edge ratios and bounded ratios on compact interior times. Adding the preceding majorant and scaling yields a smooth amplitude $S_c\ge6\|G\|_{\rm op}$, with spacetime weights for .19n and spatial-only weights for .19o. Restore coefficients by $(L_0/\ell_P)^2$, not a uniform dilation budget.

For $\mathcal Q=-S_c D_0^\flat\otimes D_0^\flat$ a pair of causal time-one vectors costs at most $2\|G\|_{\rm op}$ against the added $S_c$. The trace-reversed Einstein norm is at most $3\|G\|_{\rm op}$ against $S_c I/2$. This proves the last table row for those **additional choices**, without contradicting v10's unknown unrestricted row. The nonzero compact DEC residual cannot be separately conserved. No state follows.

**R18v6M2, v7P3, v8P1 / .14d–i.** Checked the [30 Dec relaxation](../../logs/20261230T030002Z.md#L7-L53) fbb124a052cf and [sharpening](../../logs/20261230T180002Z.md#L176-L180) 6559ec37ae6a separately. For $d=1/12$, $W=2$, $6<J_0<\infty$, $J\le J_0$, monotonicity bounds $d-P,P$ below by $h_o(C)=[(d-2C)/(1+2C)]_+$, $h_i(C)=[r-3/(1+2C)]_+$. A passive rise of size $m_p$ costs at least $6m_p^2$. For either weight $A_0=\int_0^1\sqrt{h_j+\theta}$, $B_0=\int_0^1(h_j+\theta)^{-1/2}$ in profile values. Their product decreases strictly by Cauchy from infinity to one. At $A_0B_0=J_0/6$ the slope $k_0\sqrt{h_j+\theta}$, $k_0=J_0/A_0$, attains the relaxed value $2(A_0^2/J_0-\theta/6)$, not with flat joins. For outer excess $E_o$ above it, expansion bounds the integrated squared slope error by $k_0^2E_o/2$ and the unused loss integral by $E_o/2$. Below $E_o=\theta/240$ this gives $C(1/3+v)\ge\mu v/2$ for $v\ge1/120$, $\mu=k_0\sqrt\theta$.

Through depth $20/7$ there is no loss before $7/20$, so integrating $d\mu v$ to $1/60$ from $1/120$ gives $d\mu/9600$. Deeper, the depth-two comparison minus twice the positive part of three minus depth exceeds $9/14$ on both sides of three. Since core time is at most wall gain plus that positive part, high-wall gain exceeds $9/42-1/12=11/84$. The rise from $1/24$ to $1/12$ costs width at least $1/(576J_0)$, bounding remaining loss **at the upper crossing** by $288J_0E_o$. Where slope is at least $\mu/2$, $w\,d\tau=dP/(\alpha X^2C')$ charges at most $18/\mu$ times that loss. Else width is at most $2E_o/\theta$, gain at most $36E_o/\theta$. Hence the third alternative $11/[84(5184J_0/\mu+36/\theta)]$. The numerical minimum in the attachment uses an illustrative budget, not an enclosure of (6).

For the ideal inner profile convexity gives $\chi\le6/y-2$. During the first-half height-two rectangle the $23/26$ launch level is by $52/25$, enters before shutoff, and uniquely maximizes among entrants by the sign of $r-3/(1+2\chi)$. Travel from three takes at least $(4\log2-1)/3>1/2$; nonentrants up to three gain at most $1/2$, from three to $7/2$ at most $2/3$ including delay, deeper zero. All lose even with tilt. Thus $P=h_i(C)$ including the unvisited wall. Approach from smaller budgets, compress within the spare cost and smooth the rise and delayed rectangle. Uniform profile and integral pulse convergence give uniform objectives by the limiting Lipschitz bound, hence convergence of depths. Fixed intermediate crossings eventually lie inside the plateau through entry; dominated convergence gives the inner infimum only for this varying class.

**Further lead .19p–s, separate conditional check.** For smooth vector flow $\boldsymbol b$ in a common compact ball, the linearized $D_0+D_i$ test is $\Delta b_i-\partial_i\operatorname{div}\boldsymbol b+\partial_\tau(\partial_i b_i-\operatorname{div}\boldsymbol b)$ by the linear mixed divergence and spatial material derivative in [7]. Constant-limit corrections add homogeneous fourth derivatives with at least one spatial index. The degree-one spatial symbol at time variable $z$ is $z(\operatorname{diag}\xi-\mathbf1\xi^T)+z^3P_1(\xi)$; the lowest determinant term is $-2z^3\xi_1\xi_2\xi_3$. Thus over rational functions in $z$ the leading symbol is injective on polynomial vectors. For independent fixed spatial profiles one also gets injectivity by specializing small nonzero $z$ and using the dense open invertible spatial frequencies and Fourier continuity. For one **fixed global axis** $n$ one row suffices: the second-degree spatial polynomial at $z=0$ is $n_i|\xi|^2-\xi_i(n\cdot\xi)\not\equiv0$. This does not assert injectivity for a spatially turning axis.

For arbitrary smooth shifts use factorial-normalized moments through degree $m_0$; output moments through $m_0+1$ see the first nonzero input homogeneous block multiplied by that degree-one symbol, up to sign. Higher spatial orders involve only earlier blocks. For a fixed axis use the first nonzero degree, possibly two, extending the test degree accordingly. Full column rank gives a square minor; its adjugate gives scalar constant-coefficient ODEs with flat initial data. On short intervals their inverse has bounded sup cost on the differentiated output (constant determinant is immediate). With output coefficient or moment maximum $Y_*$, backward interpolation to arbitrary fixed order costs $O(Y_*^{1-\varepsilon})$ for any small $\varepsilon>0$, so the corresponding input maximum is at most that order. For finite span with amplitude $A_*$ the jet maximum is $O(A_*^{1-\varepsilon})$; choose $(1-\varepsilon)^2(1+\min(1,\theta_c))>1$ for coefficient convergence $O(\text{jet maximum}^{\theta_c})$, $\theta_c>0$. Then the remainder is $o(Y_*)$. Compactness of the unit output sphere and zero mean even allow finitely many spatial point pairs giving opposite signs of comparable size in one row.

For the moment version assume uniform coefficient error $O(A_*^{\theta_c})$, now with $A_*$ the past sup flow magnitude, and past moment maximum at least $A_*^{1+\rho}$ along a sequence, $0\le\rho<\min(1,\theta_c)$. Backward time and spatial jet interpolation gives nonlinear error $O(A_*^{2-\varepsilon}+A_*^{1+\theta_c-\varepsilon})=o(Y_*)$ for sufficiently small losses. A nonzero output moment of a zero-mean linear row bounds both signed masses below on the fixed ball. This yields arbitrarily early violations, not every slice. For one-sign scalar profiles a gradient bound $O(A_*^{1-\varepsilon})$ at an amplitude maximum gives a half-height ball of radius comparable to $A_*^\varepsilon$ and mass at least a constant times $A_*^{1+3\varepsilon}$; choose $3\varepsilon<\rho$ for positive $\rho$. No unrestricted shift or physical-law conclusion. These are checks of a separately communicated lead, not historical or certified results.

## 5. Formal scope, chronology and outstanding requests

**R1/S10.4/S12b — partial.** I used only read-only status for the existing achronal-endpoint-deficit project. The intact lock and numbered status sources (remove line prefixes, restore final LF) match public [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/e262a11d3c8870fc236d818aee5ec51428f147e3/research/proofs/achronal-endpoint-deficit/Challenge.lean) 7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617 and [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/e262a11d3c8870fc236d818aee5ec51428f147e3/research/proofs/achronal-endpoint-deficit/src/Main.lean) 6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61. The submitted root source hashes to Main too.

* Lines 1–46 identical: real Euclidean Fin 3, pairs, scaled displacement, inclusive start truncation, global projected support allowing ties; nearby feasibility but everywhere endpoint derivatives, speeds unit only at zero, velocity derivatives there, continuous integrand on the closed interval and ordinary two-sided primitive derivatives at both ends. Orthogonality between arms at each endpoint, not to the support direction.
* Challenge 51–65 equals Main 106–120 literally. Positive parameters, compact truncation, origin witness, inclusive tail, every qualifying aligned interior maximizer at every tilt above one in the existence premise. The conclusion at the chosen tilt includes support, aligned attainment, gain and an orthogonal instance, then **every** nondegenerate common interval and pair. Challenge 66 is the placeholder. Main 48–101 proves the local derivative and arm estimates; 121–174 selects, invokes existence and adds. Only the weak product inequality is formal; strict sign arithmetic, examples, all spacetime and model claims are external.
* 12 Dec 2026 UTC: creation 05:56:51 → proved attempt 186 at 06:00:47, zero errors/sorries → [receipt](../proofs/achronal-endpoint-deficit/receipts.json) 2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e, 149 06:00:52–06:01:52 plain accepted exit 0, reported nanoda and lean-default. [Handoff](../../logs/20261230T180002Z.md#L246-L248) records Interacting 247/1209 at 06:01:38 before completion and FreshVerify 248/1222 at 06:02:30 after it. Not the origin of the control route.
* All seven public input hashes match the checksum list and receipt, including Mathlib-only Statements. [Comparator](../proofs/achronal-endpoint-deficit/comparator.json) ce3552647dda targets only Arrival.advance in Challenge/Main with nanoda enabled and propext, Classical.choice, Quot.sound permitted; export says run-file config and matched build sidecar. Lean v4.35.0. The status tail really warns about the Mathlib manifest revision and module imports. The [manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) 51a793214f20 uses input tag v4.35.0, unlike Lake's SHA request; [tag](https://api.github.com/repos/leanprover-community/mathlib4/commits/v4.35.0), resolved pin, request and export HEAD agree at 56a005855ea17e0b0958f73ec801ae140b0a1679. I retrieved configurations there and at plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607. This is not authentication of historical imports.
* Anonymous public metadata and raw manuscript hashes at the [§6 revisions](endpoint-deficit.md#6-formal-scope-and-provenance), committer times UTC: 12 Dec 06:17:31 v1 a7f5001c → 08:25:07 same → 09:11:40 [joint backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit) → 11:11:33 revision 2241023 still v1 → 19:14:16 v2 8dc0118a (missing paired reviews, historical HOLD-EXCLUDE) → 13 Dec 06:19:18 v3 cdbfa91a reports 4–5 → 28 Dec 16:28:42 v4 4727c47b reports 6–7 → 29 Dec 07:23:17 v5 8e0acb88 reports 8–9 → 30 Dec 03:22:54 v6 68517157 reports 10–11 → 18:21:54 v7 83f004d5 reports 12–13 → 31 Dec 09:46:33 v8 23c1720c reports 14–15 → 1 Jan 2027 01:17:29 [v9 e262a11](https://github.com/benbromhead/alcubierre_metric/commit/e262a11d3c8870fc236d818aee5ec51428f147e3) 72fc34e6 reports 16–17 → local v10. Both public proof paths returned 404 at the first two snapshots. All nine archive files match from the backfill through every subsequent listed public snapshot. Not proof of challenge-first execution.

**R18v8E1/v5E5 — textual correction supported; authentication held.** [8] now agrees with [18] and the January header/body evidence, not the reversed [041](../../logs/041-hourly-findings-posts-38453871.md#L45-L51) b73a219a9371 or Dec 30 line 245. [009](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) c0b8a1438a65 alone does not bind the pairs. Lookup digest 2b2d309c… is reported to bind JointEnergy 236/1094 05:49:43 (body 9ebd371c, revised note e737f68c), then TimeTransfer 235/1099 05:50:03 (body e8a0b6b0, note 48ee7fa4). CheckRoutes 237 at 05:53:28 has reported body 45c47aef, not authentication of 1127, older fae42c69 or a blind audit. Original attachments, standalone sender-bound report and earliest priority remain unchecked. No private-source authentication inferred from agreement among records.

## 6. Primary passages and disposition

I opened the following primary versions at the indicated equations or statements. Neither abstracts nor historical reviews substitute for these passages.

* [1, §3 p.17 before (3.9)](https://arxiv.org/pdf/math/9207212#page=17): opposite off-diagonal identity blocks, evaluated on scaled first velocity; no viscosity theorem. [2, Condition 1(i–ii), (3)–(8), pp.4–6](https://arxiv.org/pdf/gr-qc/9805003#page=4): spacelike-geodesic surfaces and isolated pair, path genericity, negative Ricci sign and terminal expansion comparison; do not rely on the intervening shear inference. [3, (2),(9), Thm 1 p.6, (16)–(17), Thm 2 pp.12–13](https://arxiv.org/pdf/gr-qc/0007021): convergence and global null genericity in both, null completeness and both events outside the enlarged compact in the first, smooth conformal embedding, strong causality and compact diamonds in the completion with timelike boundary in the second. Neither proves this cut estimate.
* [4, I Condition 1, IV.1 Thm 1 and example, IV.4 end](https://arxiv.org/html/0705.3193v2): conjectural self-consistency; simply connected, asymptotically flat, globally hyperbolic, generic; null-infinity ordering, homotopy bypass and partial versus complete integrals. [5, conventions end §1, §2.2 (18)–(22)](https://arxiv.org/html/1907.13604v1#S2.SS2): $+---$, $G=-8\pi T$, affine normal, final-minus-initial acceleration but fixed final point, negative transverse norm, weight one to zero. [6, §2 pp.3,9–10 (1),(11), Thm 2.7](https://arxiv.org/pdf/math/9905136): same commutator, initial minus and terminal plus shape, both normal incidences, terminal tangent coverage and inclusion of the relevant Jacobi subspace. Neither constructs our moving families.
* [7, (2.1) and following, (2.3),(3.2),(3.19)–(3.22),(4.1)](https://arxiv.org/html/2105.03079v2#S3.E19): bounded smooth flow minus ADM shift, flat slices, unit lapse; symmetric gradient and mixed divergence agree, antisymmetric terms yield the gradient dyad difference, density divided by $8\pi$. [9, II (1)–(2),(4)–(5),(10)–(13),(15)–(16), III (50)–(51)](https://arxiv.org/html/gr-qc/0406083v2#S2.E15): moving center, axis z, same local tests after multiplying by $8\pi$ and matching spatial jets; directional average cancels Laplacian, weak-field comparison not the launch proof. [15, A.3 (27)–(29) and solution](https://arxiv.org/html/2102.06824#A1.SS3): same radial quadratic cost but decay at infinity and inverse-radius tail, not finite smooth joins.
* [10, (8), §2.3 (22) Thm 1, §3.5 (35), Table 8(a,b), App. E Cor. 2 (58) and proof](https://arxiv.org/html/2602.18023v6#Thmcorollary2): symmetric point test and normalized null vector divided by $\sqrt2$, DEC also needs WEC for the negative square; initial-unit finite windows and projected coordinate paths, not complete final-unit lines. [13, §2 (21)–(24), §5 conclusion](https://arxiv.org/html/1802.00865v2): contravariant flux opposite, stripped core only at zero transverse pressure, algebraic stability. [14, §3 (8),(11)–(12), §§4.1.2,4.2.1, Fig.6(a,c) caption and axial discussion](https://arxiv.org/html/2512.18008v1): minus-flow metric and numerical axial classification; no all-radii transfer or conjugate-orthogonality instability for these perturbations. [16, §3 Thm 1 and (6) p.4](https://arxiv.org/pdf/1406.5915#page=4): conservation and DEC on a relatively compact flow region bounded by locally achronal surfaces; v10 uses compact tensor support instead. Other editions and reproduction of external numerical plots unchecked.
* Internal [8] discussed above; [11](../../logs/20261228T160002Z.md#which-line-is-selected) 5e068d10cadf, [12](../../logs/20261229T070002Z.md#two-different-costs-of-approaching-the-wall-limits) a1250712b5c0, [17](../../logs/20261230T180002Z.md#further-endpoint-findings) 6559ec37ae6a and [18–20] in the dated evidence supply analytical histories only.

**R18P2 / P07f-P2, v6M3/P2, S10e/.8:** distinct regimes, notation and numbered comparisons adequate; retain separate rapidity, loss, flux and index symbols. **R7/9, S10a/c/.2/.3/.10:** separate helper, not FRW synthesis, P05, propulsion or pipeline demonstration. **R10–17/19, S01a–c, S02a–d, S03a–e, S04a–d, S05a–d, S08a–e:** sibling metrics; no sibling disposition changed. **S11a/a.1, b/b.1/b.2 and b.2a–f/b.3/b.4, S10.9:** anomaly, order-reduction, Jordan-frame and closed-cosmology texts are not premises; original access and comparison gaps unchecked here. **S12a–c, R1/R8, S10.4/.5 HOLD:** this is the correctness role only. Require independent physical-relevance review with its own run on these bytes, authenticated ordered inputs, original logs, exact imports and checker builds, independent clean pinned replay recording warnings, axioms and exits, and a human QFT-on-curved-spacetime specialist on law, state, renormalization and scales before submission. Historical run internal-only, not independently replayable from the extract. No proof job, paranoid run or release authorization. Reopen affected checks on changed evidence or text.

## 7. Attached original calculation

Exact invocation: **bun -** with the following single block on standard input, no packages or project files. I ran the three parts in isolated JavaScript function scopes; observed output in order below. The first uses exact small dyadic polynomial arithmetic and sorted derivative multi-indices for arbitrary scalar flow, with independent jets before separability or radial specialization. Counts: identities, second-derivative slots, surviving linear monomials by time order 0–3, highest time jet, largest factor count. The second uses BigInt for the knot (depth, endpoint, floor in ten-billionths), depth-eight ratio, off-knot lower polynomial and derivative factor, then floors in trillionths for that lower polynomial and the **rounded** floor's budget in units of $10^{20}$. The frozen-slot check expands the radius at one, exact dyadics for formal parameters; degrees at most four in the two projections and two in squared tangent length, so the Cartesian grid interpolates the identities. The last part is floating midpoint quadrature with cubic change of variable for the outer active interval and direct mollifier averaging for the peak. Columns: panels, illustrative outer excess floor estimate, maximizing inward argument, radius, peak magnitude, witness magnitude. These decimals are **diagnostics only**.

~~~js
{
// Sparse polynomials. Factors are jets of b, e.g. x012 = partial_012 b.
const I=[0,1,2,3],S=[1,2,3],sg=i=>i?1:-1,eq=(i,j)=>+(i===j),n=i=>eq(i,1);
const jet=(...a)=>new Map([['x'+a.sort().join(''),1]]),zero=new Map();
const inc=(p,k,x)=>{const v=(p.get(k)||0)+x;if(v)p.set(k,v);else p.delete(k)};
function add(...ps){const out=new Map();for(const p of ps)for(const [k,v] of p)inc(out,k,v);return out}
const scale=(p,a)=>a?new Map([...p].map(([k,v])=>[k,v*a])):zero, neg=p=>scale(p,-1);
function mul(p,q){const out=new Map();for(const [k,v] of p)for(const [l,h] of q)
 inc(out,(k+' '+l).split(' ').sort().join(' '),v*h);return out}
function diff(i,p){const out=new Map();for(const [k,v] of p){const u=k.split(' ');
 for(let j=0;j<u.length;j++){const t=u.slice();t[j]='x'+(u[j].slice(1)+i).split('').sort().join('');inc(out,t.sort().join(' '),v)}}return out}
const D=(i,p)=>i?diff(i,p):add(diff(0,p),mul(jet(),diff(1,p)));
const sum=f=>add(...I.map(f)),memo=f=>{const M=new Map();return (...a)=>{const k=a.join('');if(!M.has(k))M.set(k,f(...a));return M.get(k)}};
const C=(i,j,k)=>k===1&&i*j===0&&i!==j?scale(jet(i+j),i?1:-1):zero;
// Gamma(i,j,k) is output k of nabla_i D_j. R(i,j,k,l) = g(R(i,j)k,l).
const Gamma=memo((i,j,k)=>scale(add(C(i,j,k),neg(C(j,k,i)),C(k,i,j)),sg(k)/2));
const term=(i,j,k,l)=>add(D(i,Gamma(j,k,l)),sum(a=>mul(Gamma(j,k,a),Gamma(i,a,l))));
const R=memo((i,j,k,l)=>scale(add(term(i,j,k,l),neg(term(j,i,k,l)),neg(sum(a=>mul(C(i,j,a),Gamma(a,k,l))))),sg(l)));
const ric=memo((i,j)=>sum(a=>scale(R(a,i,j,a),sg(a)))),sc=sum(i=>scale(ric(i,i),sg(i)));
const G=(i,j)=>add(ric(i,j),scale(sc,-eq(i,j)*sg(i)/2));
let checks=0;function same(p,q){if(add(p,neg(q)).size)throw Error('identity '+checks);checks++}
const a2=add(...S.map(i=>mul(jet(i),jet(i)))),lap=add(...S.map(i=>jet(i,i)));
const Y=i=>add(D(0,jet(i)),mul(jet(1),jet(i)));
same(scale(G(0,0),4),add(mul(jet(1),jet(1)),neg(a2)));
for(const i of S){same(scale(G(0,i),2),add(scale(lap,n(i)),neg(jet(i,1))));
 for(const j of S){
  same(scale(G(i,j),4),add(scale(Y(i),2*n(j)),scale(Y(j),2*n(i)),scale(mul(jet(i),jet(j)),2),scale(a2,-2*n(i)*n(j)),
   scale(add(scale(D(0,jet(1)),4),scale(mul(jet(1),jet(1)),3),a2),-eq(i,j))));
  same(scale(R(i,1,j,0),-2),add(jet(i,j),scale(jet(1,j),-n(i))));
 }}
for(const s of [-1,1]){
 for(const k of I)same(add(Gamma(0,0,k),scale(Gamma(0,1,k),s),scale(Gamma(1,0,k),s),Gamma(1,1,k)),k?scale(jet(k),s):jet(1));
 same(add(G(0,0),scale(G(0,1),2*s),G(1,1)),add(...[2,3].map(i=>add(scale(jet(i,i),s),neg(mul(jet(i),jet(i)))))))}
function nabla(F){return memo((u,...slots)=>add(D(u,F(...slots)),...slots.map((i,j)=>neg(sum(a=>{
 const t=slots.slice();t[j]=a;return mul(Gamma(u,i,a),F(...t))}))))) }
const R2=nabla(nabla(R));let totals=[0,0,0,0],maxT=0,maxDegree=0,count=0;
const linear=p=>new Map([...p].filter(([k])=>!k.includes(' ')));
for(const u of I)for(const v of I)for(const i of I)for(const j of I)for(const k of I)for(const l of I){
 const p=R2(u,v,i,j,k,l);count++;
 same(linear(p),diff(u,diff(v,linear(R(i,j,k,l)))));
 for(const key of p.keys()){
  const factors=key.split(' ');maxDegree=Math.max(maxDegree,factors.length);
  if(factors.reduce((s,t)=>s+t.length-1,0)!==4||!/[123]/.test(key))throw Error('order');
  for(const t of factors)maxT=Math.max(maxT,t.split('0').length-1);
  if(factors.length===1)totals[key.split('0').length-1]++;
 }}
// Hessian of mixed entry: no linear third time jet. Commutator is nonlinear.
for(const i of S)for(const j of S){
 same(scale(linear(R2(0,0,i,1,j,0)),-2),add(jet(0,0,i,j),scale(jet(0,0,1,j),-n(i))));
 same(linear(add(R2(0,1,i,1,j,0),neg(R2(1,0,i,1,j,0)))),zero)}
console.log(checks,count,totals.join(','),maxT,maxDegree);
}
{
// Exact moment recursion by products of two-by-two integer matrices.
const gcd=(a,b)=>b?gcd(b,a%b):a,frac=(a,b)=>[a/gcd(a,b),b/gcd(a,b)].join('/');
const D=BigInt(2*1600*96+48*96**2)*4672n*3520n;
for(const depth of [3,8,128]){
 let a=1n,b=0n,c=0n,d=1n;
 for(let j=0n;j<BigInt(depth);j++){
  const s=2n*j+1n,t=4n*j+8n,h=2n*j+5n;
  [a,b,c,d]=[-h*b,s*a+t*b,-h*d,s*c+t*d];
 }
 for(const end of [0n,1n]){
  const x=a*end+b,y=c*end+d;
  if(depth===8&&end===1n){
   const u=2n,v=3n,h=u*u*y+v*v*x;
   const m=32n*y*v**3n-12n*h*v+3n*u*(u*u*y+3n*v*v*x);
   const p=24n*u*v*v*y-9n*v*h,q=96n*v**3n*y;
   const numerator=400n*m*m*73n+200n*p*q*73n+600n*m*q,denominator=q*q*73n;
   console.log(frac(x,y),frac(numerator,denominator),String(D));
   console.log(String(numerator*10n**12n/denominator),String(5503362n*10n**19n/D));
  }
  if(depth!==8){
   const m=23n*y-3n*x,p=15n*y-9n*x,q=96n*y;
   const F=1200n*m*m+600n*p*q+25n*m*q;
   console.log(depth,Number(end),String(F*10n**10n/(3n*q*q)));
  }
 }
}
// Frozen n,Z slots, radius one. Extract factorial-weighted derivatives
// from the Taylor jet in increments a n + b Z, n.radial=j, n.Z=t, Z.Z=l.
// 384 times Taylor coefficients use only small integers; j,t,l here are
// formal variables, not geometrically constrained in this identity check.
let cases=0;
for(let j=0;j<=4;j++)for(let t=0;t<=4;t++)for(let l=0;l<=2;l++){
 const table=()=>Array.from({length:5},()=>Array(5).fill(0));
 function product(P,Q){const W=table();
  for(let a=0;a<=4;a++)for(let b=0;a+b<=4;b++)for(let i=0;i<=a;i++)for(let k=0;k<=b;k++)W[a][b]+=P[i][k]*Q[a-i][b-k];return W}
 const u=table();u[1][0]=2*j;u[2][0]=1;u[1][1]=2*t;u[0][2]=l;
 const dr=table();let h=u;for(const f of [.5,-.125,.0625,-5/128]){
  for(let a=0;a<=4;a++)for(let b=0;a+b<=4;b++)dr[a][b]+=f*h[a][b];h=product(h,u)}
 let q=dr;
 for(let k=1;k<=4;k++){
  const base=2*q[0][2]-t*q[1][1],sp=24*q[0][4]-6*t*q[1][3],adv=4*q[2][2]-6*t*q[3][1];
  if(base!==(k===1?l-t*t:0)||sp!==3*l*(l-t*t)*[0,-1,2,0,0][k]||
    (k>=3&&adv!==(k===3?6*j*j*(l-3*t*t):0)))throw Error('Taylor');
  cases++;q=product(q,dr);
 }
}
console.log('radial powers',cases);
}
{
// Floating diagnostics (not interval certificates): outer relaxation and peak.
const J=14.226877,d=1/12;
for(const N of [1024,16384]){
 function averages(t){let a=0,b=0;
  for(let i=0;i<N;i++){
   const s=(i+.5)/N,x=d*(1-s**3)/2,y=Math.sqrt((d-2*x)/(1+2*x)+t),w=1.5*d*s*s/N;
   a+=w*y;b+=w/y;
  }return [a+(1-d/2)*Math.sqrt(t),b+(1-d/2)/Math.sqrt(t)]}
 let lo=0,hi=1;
 for(let k=0;k<62;k++){const t=(lo+hi)/2,[a,b]=averages(t);if(a*b>J/6)lo=t;else hi=t}
 const mu=J*Math.sqrt(hi)/averages(hi)[0];
 const margin=Math.min(hi/240,d*mu/9600,11/(84*(5184*J/mu+36/hi)));
 function kernel(u){let m=0,p=0,g=0,z=0;
  for(let i=0;i<N;i++){
   const v=(2*i+1)/N-1,a=Math.exp(-1/(1-v*v)),s=u-v,b=Math.abs(s);
   z+=a;m+=a*(32-12*b*b+3*b**3);p+=a*s*(-24+9*b);g+=a*(-24+18*b);
  }m/=96*z;p/=96*z;g/=96*z;const q=1/(25-u);
  return [200*(2*m*m-p+q*m),(4*m+q)*p-g+q*q*m]}
 lo=0;hi=1;
 for(let k=0;k<48;k++){const u=(lo+hi)/2;if(kernel(u)[1]>0)lo=u;else hi=u}
 console.log(N,[margin,hi,(25-hi)/10,kernel(hi)[0],kernel(2/3)[0]].map(x=>x.toPrecision(9)).join(' '));
}
}
~~~

Observed:

~~~text
4146 4096 432,468,168,20 3 4
3 0 523527358890
3 1 519496909908
5914609/37366817 65429057588674113076525/1188892483511476961808 12326975569920
55033620361889 4464486823052
128 0 522635219101
128 1 522635219101
radial powers 300
1024 9.81926067e-8 0.657528243 2.43424718 55.0556028 55.0533689
16384 9.81927347e-8 0.657528206 2.43424718 55.0556028 55.0533689
~~~
