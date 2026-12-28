# A03 · Correctness review 7 — positive coupling

<!-- review: correctness 5cce6e00df28031c2001c3c90efd1d14dfdbfb7dee0ec16af803773256fb988c -->

**Agent verdict: the local-law mathematics survives; hold external submission.** I computed SHA-256 `5cce6e00df28031c2001c3c90efd1d14dfdbfb7dee0ec16af803773256fb988c` for [v5](positive-coupling.md). This is independent mathematical agent review, not peer review, a proof replay or physical approval. I find no need to narrow either chart theorem, the full-round half-floor statement or the new quantitative bounds. Independent clean replay, missing historical evidence, unavailable primary comparisons, a separate physics review on these bytes and **human review by a QFT-on-curved-spacetime specialist** remain release gates.

**Scope and regime.** Exact four-dimensional unreduced law (1), not a state construction. On the three closed recipes at $10\le r\le28$ I find $.006575\le\inf F<.040$, $\mathcal B>1.8$, $D_2>3.86$, and $R(0)\ell_P^2\simeq113.13$ in the indicated single-copy field example. Neither widening nor replication supplies joint smallness. The mirror reverses the Euler sign. The verified-record claims stop at chart negations on $[7,28]$; the extensions, all-time rigidity, reconstructed fields, sharper estimates and changing family are separate arguments.

### Findings to retain

- **C7.1 · external evidence gap, repaired below, not an error in §6.4.** In [A03h.4](../../logs/20261228T220002Z.md#which-radiation-transfer-is-optimal) strict positivity against **8875** off the two candidate minima does not exclude a third ceiling between 8875 and the proposed optimum. I get strict positivity against **8876** on both disputed intervals with no subdivision. This proves uniqueness by the proposed crossing argument. I also locate the different absolute optimum (§4 below). Do not quote the finer claims as results already in v5.
- **C7.2 · interpretation of saturation.** NEC and DEC at the critical transfer do not in general preserve §6.2's scalar. I obtain an independent real-interval obstruction for the relative and absolute optima and the three rational controls; eight center-only endpoints admit the scalar even at equality. Table 3 correctly distinguishes changed residuals from the original reconstruction. If reusing it, say explicitly that the equality rows assert **energy conditions**, not scalar realization.
- **C7.3 · minor, §5 last paragraph.** In units with length dimensions displayed, $1+\sqrt{S_X}$ needs a reference scale. Simply take the test length $v(\eta)/(2\sqrt{S_X})$; $S_X>0$ and the same $3/2$ comparison holds. In fixed numerical units the printed choice works. The synthesis's Table 2 needs the $r>2$ qualifier; v5 already has it.
- **C7.4 · minor, §6.3.** Keep the restriction to the printed Friedmann comparison in [17]. In particular a differentiated constraint alone cannot pick the expanding branch at a static solution; see §5 below. No erratum or stability inference is warranted. For the earlier request for an actual frequency in the abstract, $c\ell_P\simeq1.98$ per single copy is available in the body via $c^2\ell_P^2$; I would add it alongside the central curvature, not replace the dimensionless tests.

| Notation in this report | Meaning |
|---|---|
| $e,n,b_0$ | Normal sign, coordinate and warp: $(-1,t,a)$ closed or $(+1,s,b)$ static |
| $H,U,X,Y,W$ | $\partial_n\log b_0,b_0^{-2},H^2+U,\partial_n H-U,Y+2X$ |
| $G,T^Q,S_{\rm cl}$ | Total Einstein tensor, specified local model source and residual $G-T^Q$ in gravitational units |
| $\alpha_c,\beta_c,C$ | Closed pair, $C=\beta_c$ for the examples; actual pair $(\alpha,\beta)=-e(\alpha_c,\beta_c)$ |
| $c,u,B,r$ | Inverse length, $-\alpha_c c^2,\beta_c c^2,B/u$ |
| $P,\mu,f,F$ | Schouten tensor, its metric part's coefficient and the two multipliers in (2) |
| $\rho,p,N$ | Closed residual density, pressure and sum; also data in (15), not static observer components |
| $T,x,z,q,K,j$ | $\tanh(cn),T^2,1-x$, polynomial, profile numerator and $q-2z\,dq/dx$ |
| $P_F,P_\rho,P_N$ | Cleared polynomials in (8), the last with $z$ removed |
| $\mathcal B,D_i$ | Scalar/spectral amplitude and proper-normal global variation ratios of §4.5 |
| $\eta,L,\ell,k,v$ | Conformal coordinate, width, affine parameter, tangent, reciprocal warp |
| $C_\star,S_X,T_\eta,\Xi,\mathscr L$ | $2\beta+4\alpha$, supremum of $X$, $\tan\eta$, angular expression and monotone primitive of §5 |
| $C_r,C_{r,\max},\delta_*,\theta,w$ | Added radiation constant, its NEC ceiling, fraction of $\beta_c$, coefficient-pair weight and fractional-ceiling weight |
| $M,D,J$ | Scaled numerator of a pointwise ppm ceiling, its stationary polynomial and scalar compatibility test (§4 here) |
| $G_{\rm N},\ell_P,\lambda$ | Newton constant, $\sqrt{G_{\rm N}}$ in light-speed and $\hbar$ units, and multiplier of the full matter-action addition |

## 1. Tensor checks and attempted counterexamples

**Rank and differentiation.** For $P=\mu g+d\,w_{\rm cov}\otimes w_{\rm cov}$ the mixed Ricci scalar part is $m=2\mu+R/6$. The rank-one part squares to $(R-4m)$ times itself, also when nilpotent. Consequently the Ricci-square null contraction is $(R-2m)R_{kk}$ and $H^{(3)}_{kk}=-4\mu R_{kk}$. A difference of two rank-at-most-one tensors cannot have rank four, so $\mu$ is unique. This neither supplies differentiability of a witness nor equates the restriction to algebraic multiplicity. The rearranged quotient has **plus** $f'F'/F^2$ in affine derivatives. Oppositely varying positive functions disprove a sign rule from positivity alone; no endpoint limit follows either. Equation (3) has the correct negative Hessian sign.

**Signed reduction.** In $e\,dn^2+b_0^2\gamma$ with slice curvature $-e$, the cross connections are $-eH g_{ij}$ and $H\delta^i_j$. Their normal curvature contribution is $-e(\partial_n H+H^2)=-e(X+Y)$; the tangential block is $-e/b_0^2-eH^2=-eX$. Summing sectional curvatures through each frame direction gives the mixed Ricci diagonal $-e(3(X+Y),3X+Y,3X+Y,3X+Y)$ and $R=-6eW$. Mixed scalar Hessian entries are $e\partial_n^2 R$ and $eH\partial_n R$. Thus the normal covariant entries of $G,H^{(1)},H^{(3)}$ are $3X,-6H\partial_n R-18eYW,3eX^2$. With the actual signs, normal entry and normal minus $e$ times slice multiplier of the residual have coefficients in $1,\alpha_c,\beta_c$ respectively
$$
(3X,3YW-6H\partial_n W,-3X^2),\qquad
(-2Y,4YW+2(\partial_n^2 W-H\partial_n W),4XY).
$$
They are $\rho,N$: the slice multiplier is $-ep$, not always $p$. These identities do not divide by null normal velocity. Substitution of $\partial_n X=2HY$ and $\partial_nY=\partial_nW-4HY$ kills $\partial_n\rho+3HN$ coefficientwise even at a turn. There is no mixed flux or tangential pressure derivative. This checks the full equation and divergence, not just its null projection. The attached computation starts at the sectional blocks and contracts all four directions for both signs. Both $R$ and $\mu=-eX/2$ reverse; simultaneous reversal of both couplings keeps $f,F$ fixed.

**Matter.** For finite $n$, the polynomial checks give $0<N\le\rho$. The canonical field $\partial_n\varphi=\sqrt N$, $V=-e(\rho-N/2)$ gives precisely the two geometric entries above. Its gradient never vanishes there, so conservation implies the scalar equation. Near either end $h=\sqrt z$ gives $|d\varphi/dh|=\sqrt{P_N}/(q^2\sqrt{1-h^2})$, regular and nonzero at zero for each fixed model. Analytic local inversion is enough; no shared potential, perturbative stability or state results.

Global conditions: “no” means fails somewhere. Mirror restricted to the five finite recipes. Transfers are on the closed branch only.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Closed residual / its reconstructed scalar | yes | yes | yes | no |
| Static residual / its reconstructed scalar | yes | no | no | yes |
| Either total $G$ | no | no | no | no |
| Either local $T^Q$ | no | no | no | no |
| Either signed curvature summand separately | no | no | no | no |
| Positive radiation alone | yes | yes | yes | yes |
| Closed residual, $0\le C_r\le C_{r,\max}$ | yes | yes | yes | no |
| Closed residual above threshold | no | no | no | no |
| Enlarged model at or below threshold, $C_r\ge0$ | no | no | no | no |
| Independently unspecified quantum state | unknown | unknown | unknown | unknown |

Closed SEC fails by $\rho+3p\to-6c^2(1-B)$. The static entries are $(p;\rho,-p,-p)$, giving SEC sums $N,0,0,\rho-p$, but negative tail energy. A negative total contraction somewhere implies an at least equally negative model contraction there while the residual obeys NEC. Every other listed condition implies NEC by continuity. For the separate terms, (13) and the integrated (4) force both signs of $Y$; $X>0$ handles $H^{(3)}$. The bracket $\partial_n^2W-H\partial_nW+2YW$ in the first correction has opposite signs at $x=0,1/2$ (code, factoring $u$ for the changing family). No overall sign fixes either. Under positive transfer the new pressure is $p-C_r/(3a^4)\le0$, making residual NEC sufficient for DEC; the SEC tail is unchanged. I do not infer a sign for the enlarged model above threshold from this argument.

## 2. Null lines, domains and the stronger hypothesis

**Affine sign.** Differentiating the hemisphere map using $Z\cdot dZ=0$ gives the single pullback in §5, positive denominator throughout the hemisphere since $|\eta|<\pi/2$. The static polar sector has factor $b/y$; on the line $y=\sec\eta$, $d\tau=\sec^2\eta\,d\eta$. In either case $d\ell=b_0^2d\eta=b_0\,dn$; the floor guarantees two infinite affine ends and the normal velocity is nonzero. The absolute integral is at most $2L\|Y\|_\infty$. As an independent strict-sign check, $dv/d\eta=-H$ is bounded, $v$ has zero endpoint values, and the Dirichlet inequality in (13) gives $\mathcal I\le 2(1-\pi^2/L^2)\int v^2d\eta<0$. A bounce alone does not suffice. At $L=\pi$ the cosine saturates instead.

- **Round.** Every designated segment has duration $|\Delta\eta|<\pi$ equal to its full spherical distance. Integrating the strict speed bound a.e. over a nondegenerate interval excludes absolutely continuous timelike shortcuts even outside the chart. Other null geodesics aimed at the equator leave at finite affine time, and the near-equator diamond in §5 loses compactness. This is an extendible, incomplete, non-globally-hyperbolic chart. Full-sphere homogeneity preserves all signs. Compact slices and the speed bound give spatial limits at interior time endpoints and hence Cauchy slices. The conserved $a^2|dZ/d\ell|$ and constant geodesic norm bound both rates even for spacelike geodesics; compactness on bounded time ranges gives continuation. The full smooth time-oriented spacetime is geodesically complete and $C^0$-inextendible by [14].
- **Static.** The missing-axis diamond and the finite-affine $\tau=y\to\infty$ escape ($\int_1^\infty y^{-2}dy$) test different boundaries. The incomplete non-GH sector extends to the universal AdS fiber, not periodic time. The line sits at $\chi=0,T_g=\eta$. The optical spatial embedding $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$ gives the same round lower bound against every competitor. Fiber homogeneity preserves signs; the times $\pm2$ diamond reaches arbitrarily near $\chi=\pi/2$, still non-GH. In $d\sigma=d\ell/b^2$, the quadric geodesic satisfies $Z_{\rm fib}''=J_{\rm fib}Z_{\rm fib}$, complete and liftable to the cover. The warp floor and constant norm bound $d\sigma/d\ell,ds/d\ell$; the normal equation is smooth with bounded acceleration on bounded $s$. Thus all geodesics continue. A boundary point of a proper connected same-dimensional $C^2$ extension would give a finite exiting geodesic in a convex normal neighborhood. Continuous inextendibility is **not** settled there by [14].

Neither full extension is a chart conclusion; neither cut protects the energy signs.

**Half-floor (§5, lines 415–431).** I checked the nonstrict case, not just strict calibration with assumed boundary data. On the whole cosmic axis a line traverses the whole strip: $|dt/d\ell|=E/a$ with $E>0$ cannot tend to a finite time limit. A round arc longer than $\pi$ admits a shorter path, hence $L\le\pi$. Set $b_a=-\alpha>0$. From $F=1-C_\star X+2b_aY\ge1/2$, any excess $C_\star X>1/2$ persists in the direction starting with $H\ge0$, by $\dot H=Y+U$, $\dot X=2HY$. This includes starting at $H=0$. Growth first at least linear then $\dot H\ge C_\star H^2/(4b_a)$ contradicts all-time existence. Thus $0<S_X\le1/(2C_\star)$ for $C_\star>0$.

Now primes denote $\eta$ derivatives. Bounded $v'$ gives finite endpoint limits, both zero by divergence of $\int d\eta/v$. The Lipschitz angle $\arcsin(v/m_X)$ for $m_X>\sqrt{S_X}$ is at most $L/2-|\eta|\le\pi/2-|\eta|$, hence $v^2\sec^2\eta\le S_X$. In fact $2X+4v^2\sec^2\eta-\Xi=(v'+vT_\eta)^2$. Let $w_0=v'+vT_\eta$ and $Q_0$ be **minus** the cubic/quartic bracket multiplying $-2C_\star$ in $\mathscr L$. Then $(vw_0)'=w_0^2-Y$ and $3Q_0'=3XY-\Xi w_0^2$ (attachment). Since $r_{\rm cl}=v\dot W=v^2Y'-4vv'Y$, $r_{\rm cl}'=\ddot W-H\dot W$, (4) yields $\mathscr L'=N+2(1-C_\star\Xi/3)w_0^2+4b_aY^2$. Equality $C_\star\Xi=3$ does not remove the last term.

Bounded $v',vT_\eta$ give $\mathscr L=-2b_ar_{\rm cl}+O(v)$. Negativity at any point would imply $r_{\rm cl}\ge c_0>0$ sufficiently far left. Integrating $(Y/v^4)'=r_{\rm cl}/v^6$ to a fixed point, the first length in C7.3 contributes at least a positive constant times $v(\eta)^{-5}$, since $v$ there is at most $3v(\eta)/2$. Multiplying back gives $Y\le O(v^4)-c_1/v$, contradicting $Y\ge-1/(4b_a)$. Reflection about centered time reverses $\mathscr L$ and precludes positivity. Thus $Y=0$ and only the full cosine can meet both zero ends. No claim here for a cut, arbitrary chart, $C_\star\le0$ or walls.

**Additional stress test, not a v5 theorem.** I also recover [A09b.9's second branch](../../logs/20261228T130002Z.md#L54) from [R23 (30)](frw-anec-classification.md#L508): for $r\ge41/16$ the same setup allows $F\ge(4r-9)/(8r-17)$, e.g. $19/39$ at 7. The excess argument gives $(2C_\star-b_a/2)S_X\le1$. Add $2b_av^2w_0^2T_\eta=O(v)$ to $\mathscr L$. Differentiating with $w_0'=-Y/v+T_\eta w_0$ replaces the last two terms by $2Q_{1/2}w_0^2+4b_a(Y-vw_0T_\eta/2)^2$, where
$$
Q_{1/2}=1-(2C_\star-b_a/2)S_X+b_av^2/2+(4C_\star/3-3b_a/2)(S_X-v^2\sec^2\eta)+(2C_\star/3+b_a)(S_X-X)+(C_\star/3+b_a)w_0^2>0.
$$
The same sign argument applies because the floor still bounds $Y$ below. This is a sufficient condition, not sharpness or a transfer of a scalar kernel's end hypotheses.

## 3. Rational bounds and scales

**Finite rows.** I used $H/c=Tj/q$, $X_0=xj^2+zq^4/K^2$, $Y_0=z[qj+2x(qj_x-jq_x)-q^4/K^2]$. For an even numerator $A_0$, applying $(1-T^2)\partial_T$ to $A_0/q^2$ gives $T m_0/q^3$ with $m_0=2z(q\partial_x A_0-2A_0\partial_xq)$. The second derivative must differentiate the extra $T$. The code checks the independent conservation identity
$$3jP_N=2(4P_\rho\partial_xq-q\partial_xP_\rho)$$
without cancelling a zero Hubble rate. The heights below are strictly less than one in units of $\pi$; all five $q$ decrease. Cross multiplication gives $(1-\theta)u_0(r-r_0)=\theta u_1(r_1-r)$ as needed, including both seam choices. The tests are affine at fixed $x$, **not fixed time**. The $420+198+258$ unnormalized coefficients are strictly positive with the Table 2 offsets on $P_F$, not $F$. Over Table 1 the raw minima of $P_F,P_N,P_\rho$ lie respectively in $[4978.757,4978.758)$, $[689885673,689885674)$ and the singleton $456127914228267/10000$. These are compactified polynomial extrema, not stress minima.

| Finite recipes, each interpolant and its mirror | $\inf F$ | $\sup 2CX$ | $\mathcal B$ | $D_1$ | $D_2$ | $C\lvert R(0)\rvert$ |
|---|---|---|---|---|---|---|
| 10–28 | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40]$ | $(3.86,4.28]$ | $>6.77$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33]$ | $(3.76,4.15]$ | $>7.67$ |

Here $\mathcal B=\sup\max(|\alpha R|,\max_i|\beta\lambda_i|)$ on mixed Ricci eigenvalues, $D_i=C^{i/2}\|\partial_n^iY\|_\infty/\|Y\|_\infty$, using zero only for identically zero $Y$; no division at isolated zeros. The opposite point tests use $x=1/4$ for $F,2CX$, $T=13/50,0$ for the derivatives, and the center for amplitudes. In particular deleting $H^{(1)}$ at this geometry gives $1-2CX<0$ somewhere, not an order-reduction test. The true global norm of $Y$ here equals $Y(0)$; squaring the $D_1$ test preserves affinity. For Table 1 jointly, the lower and upper sides tighten to $.006575\le\inf F<.006577$ and $1.1995<\sup2CX\le1.20$ respectively, **not** per member. I find $.11<C|\partial_n^2R(0)/R(0)|<.16$ there. The normalized density satisfies $\rho/c^2\ge3(1-B)\ge1.9446$ with tail equality in the first comparison, $2\rho-N\ge3c^2$, $N/c^2\ge z/200$ (bridge $z/500$). Neither a scale-independent positive density nor a positive infimum of $N$ follows.

**Changing family (§6.1).** The fixed-shape argument is valid in end units. A negative integral forces an open $Y>0$ set. At diverging $r$, bounded $B$ along a subsequence gives a limit with $u=0$ and $1-2B X/c^2=0$ on that set, by both limiting signs. Thus $X/c^2$ is constant there, forcing $H=0$ and contradicting $Y>0$. An unbounded subsequence with $B\to\infty$ forces $F/B\to-2X/c^2<0$. A finite list cannot evade this by switching.

For [AFGap §1](../anec/round2/afgap.md#L12), $d(B/u)/du=-1/(2u^2)-57/8<0$ and the endpoint is $16573167/592000<28$. I recover both negative moment means and all bidegrees and strict positivity tests in §6.1. In particular [A03i.5](../../logs/20261228T220002Z.md#sharp-coupling-floor) **is now in the manuscript**. Independent interpolation of the exact quotient gives the minimum among 170 normalized coefficients at $(9,16)$, exactly the printed fraction $>3/2$. Thus $F-F_\infty>3uz/(2q^2)$ at finite $n$; the infimum $u(9/5+57u/4)$ is never attained, and $r\inf F\to9/10$. This is stronger than mere positivity, not a uniform positive floor. No witness at $u=0$.

The ends give $\mathcal B\ge3B>3/2$. The factored norm bound and derivative witnesses imply $D_1>26\sqrt B/11,\ D_2>108B/11$; $Y(0)/(c^2u)\to-439/50$ and the compact differentiated profiles are $O(u)$ in end units. So the $|\alpha|$-only rates vanish there, not the active rates. Each displayed family fails both simultaneous tests ($.1,.1,.01$ and R23's $9/11,.1,.1$ in amplitude/first/second order); the finite families even fail both derivative bounds after division by $r^{i/2}$. No general small-and-slow exclusion follows.

## 4. Radiation: manuscript results versus external leads

**What §6.4 claims.** At fixed trace a conserved homogeneous isotropic difference has pressure one third its density, hence density $C_r/a^4$. Only the changed split subtracts $4C_r/(3a^4)$ from $N$. Therefore $C_{r,\max}=3\min a^4N/4$, of dimension length squared. In ppm $10^6\delta_*$ is the minimum of $M/(zq^8)$ where $M=3\cdot10^6K^4P_N/(4B)$. The pole is uniform on each row by the positive $P_N$ bound. Relative pointwise values interpolate in $w=\theta B_1/B$; the absolute dimensionless values $10^9C_{r,\max}c^2$ use $1000BM$ and interpolate pointwise in $\theta$. Their minima over $x$ are concave in the respective weights. Neither minimum function need be affine.

I reproduce the ten strict one-ppm brackets in Table 4 (output below), the shared center failure at 3900 ppm across $K=616$, and the uniform 4000 pass on the other four rows. The seam $17/2$ is not a single geometry. At $K=760$, $\theta=1/2$ gives $(10^5u,10^5B)=(1873,30773)$, not the arithmetic ratio midpoint: 8769 passes and 8770 fails at $1093/10000$. At $w=.7381$, $1/r=(1-w)/14+w/20$ gives $r=1400000/77857$. The 8875 test passes uniformly; the increasing constraint at $2113/20000$ and decreasing one at zero exclude 8876 on complementary sides. All other rows fail at a common test point per row. Thus the **maximum** is strictly between 8875 and 8876 ppm. I also reproduce the distinct dimensionless absolute min/max brackets $(804467,804468)$ and $(2853624,2853625)$ after scaling by $10^9$.

For the changing family I get $J_{\rm rad}(1)=654003/10000$ from $J_{\rm rad}=\tfrac34[u^2]P_N$. The removable factor and $q\to1$ give uniform convergence before division by $z$; positivity near 1 and a bounded center value exclude the pole uniformly from the minimizing set. My strict lower test on $10^9J_{\rm rad}-164904282z$ and negative upper test at $1618989/12500000$ verify the limiting absolute coefficient in $(.164904282,.164904283)$. The fractional coefficient is twice this, not a finite-$u$ inequality.

**External only: A03h.4.** Let $I=[.10,.11]$, $D=zqM_x+(q-8zq_x)M$, so the derivative of $M/(zq^8)$ is $D/(z^2q^9)$. The point caps at $(x,w)=(2113/20000,.737),(0,.739)$ and the feasible weight above restrict maximizers to $.737<w<.739$. At both ends of this weight window, strict coefficient tests give:

- $D>0$ on $[0,.01]$, $D_x>0$ and $D(.10)<0<D(.11)$ on/at the ends of $I$;
- **$M-8876zq^8>0$** on $[.01,.10]$ and $[.11,1]$. This is the stronger comparison needed in C7.1; 8875 by itself would not suffice;
- the right-minus-left endpoint numerator is strictly positive on $I$.

By affinity, the two relevant minima are the center, strictly decreasing in $w$, and the unique stationary minimum in $I$, continuous and strictly increasing by a uniform positive slope. For $M(x)q(0)^8-zq(x)^8 M(0)$ I get a negative value at $.10562681$ for $w=.738137691947$, strict positivity on $I$ at $.738137691948$. This proves a unique crossing and maximum. Substitution in the center cap and reciprocal ratio gives
$$17.981945531<r<17.981945532,\qquad 8875.34147136<10^6\delta_*<8875.34147138.$$
Uniqueness is for the recipe and weight, not the overall homothety or all metrics.

**External only: A03h.5–5a.** At saturation set $g_*=\min g_{\rm rad}$ with $g_{\rm rad}=a^4N$, $n_*=a^{-4}(g_{\rm rad}-g_*)$. For a smooth homogeneous canonical scalar without exchange $n_*=\dot\varphi^2$. At a nondegenerate zero, $\dot\varphi=0$, $\ddot\varphi\ne0$; differentiating its equation gives $\dddot\varphi=-3H\ddot\varphi$. Hence $\dddot n_*/\ddot n_*=-9H=\dddot g_{\rm rad}/\ddot g_{\rm rad}-12H$. At an interior stationary point, $(g_{\rm rad})_{xxx}/(g_{\rm rad})_{xx}=D_{xx}/D_x+4/z-18q_x/q$. Using $\dot x=2c\sqrt{x}z$ on the future half, $H=c\sqrt{x}j/q$, the necessary condition is
$$J=2xzqD_{xx}+[(3-4x)q-30xzq_x]D_x=0.$$
But $J>0$ throughout $I$ at both weight-window endpoints and hence at the optimum. One incompatible off-center minimum already suffices even though there is a simultaneous center minimum.

I used **real intervals instead of the log's modular gcd** for the two left endpoints 760, 821 and the equal-coefficient-weight 760 example. With $t_0$ their rational upper witness in §6.4, use $[t_0-.002,t_0+.002]$. The ceiling is higher than its value at $t_0$ everywhere outside this interval by the cleared comparison in the code. Inside, $D_x,J>0$ without splitting. Thus each has an off-center nondegenerate obstructed minimum. At each other endpoint the center comparison divided by $x$ is strictly positive on $[0,1]$. There the saturated $n_*$ is $t^2$ times a positive even analytic function near zero. Choose the odd square root; the field and potential are even, with the field invertible in $t^2$ near zero and strictly monotone on the positive half. The scalar equation continues through the turn by continuity, not division by zero. Below saturation the strict reconstruction works. Thus the scalar-compatible **relative** supremum agrees with the energy ceiling but is not attained. No statement about noncanonical sources, energy exchange, a quantum state or the mirror.

**Additional independent consequence, not a manuscript claim.** The dimensionless **absolute** minimum is unique at 616 right: all nine other endpoints exceed 804468 and concavity rules out any interior tie. The maximum is unique at 821 left: each other row has a common test point below 2853624; the left minimizer of 821 lies in $[.08,.083]$ since the left value exceeds 2853625 outside. There the right value is strictly below 2853624, so at that same left minimizer any nonzero right admixture strictly lowers the ceiling. These checks are in the attachment. By the preceding scalar obstruction the absolute scalar-compatible supremum is likewise not attained. This is about $C_{r,\max}c^2$, not dimensionful $C_{r,\max}$ under changes of scale.

## 5. Units, conventions and primary texts

Tracing (1) yields $-6\Box R,E_4/2$ for the two tensors. Hence $(\alpha,\beta)=8\pi G_{\rm N}(d_{\rm GP},2a_{\rm E})$ before shifts. In $\ell_P^2/(360\pi)$ units I obtain scalar $(1,1)$, Dirac $(6,11)$, Majorana $(3,11/2)$ and vector $(\nu,62)$, $\nu=-18$ or $12$. For $+\lambda\int\sqrt{-g}R^2$ in the matter action, inverse-metric variation is $-\lambda H^{(1)}$ per volume. The stress prescription multiplies by $-2$, hence $\Delta\alpha=-96\pi G_{\rm N}\lambda$. A change of $-30$ units takes $+1/(1152\pi^2)$ and cannot change the Euler sign. A compensated convention change leaves the effective law fixed; an uncompensated action change need not.

Twelve real conformal scalars and one vector give $(-6,74)$ versus $(24,74)$. Only the former unshifted hits Theorem 1; neither reaches the mirror. At $r=37/3$ I get $u=2044287/98150000$, $c^2\ell_P^2=3.926022\ldots$, $a(0)/\ell_P\simeq.343188$, $R(0)\ell_P^2\simeq113.131369$, $|\alpha R(0)|\simeq.600181$, $\beta R(0)\simeq7.402227$. Multiplicity divides frequency squared and scalar curvature in these Planck units, not the last two or the joint diagnostics. On the static Einstein cylinder $T^Q_{tt}=3(\alpha+\beta)/a^4$: scalar 6, Majorana $51/2$, vector 132 versus 222 in corresponding density units. The 90-unit difference moves **with** the vacuum subtraction. Treating it as an extra negative radiation source holds one reference fixed in the wrong convention.

I opened the following primary passages (numbers [1]–[18] as in v5; [19] additional). These are comparisons, not priority clearance.

- [1 · Graham–Olum, Condition 1 and subsequent discussion](https://arxiv.org/pdf/0705.3193v2) requires the full self-consistent system in the semiclassical regime, specifically well below Planck curvature. [2 · Urban–Olum, §III (37)–(42)](https://arxiv.org/pdf/0910.5925v2) prescribes a localized transformation and works to low order; its negative constant is not evidence for this mirror's Euler sign. [5 · Burwig–Easson (2.3)–(2.6), Theorem 3(b)](https://arxiv.org/pdf/2605.18965v2) has the positive curvature term, independent endpoint limits and the same affine weighting. Smooth positive full round profiles, bounded curvature blocks and finite $\int H^2dt/a,\int dt/a^3$ here meet that criterion. Absolute convergence, achronality and the split still need separate arguments.
- [3 · Cesar e Silva–Shapiro after (14)](https://arxiv.org/pdf/2012.10554v2) identifies finite local $R^2$ freedom. [4 · Gao–Anderson–Link (2.13a,b), (2.14e), (4.1)–(4.3), (4.11)](https://arxiv.org/pdf/2308.11040v1) has the **negative** inverse-metric variation for the first tensor, opposite third tensor with positive coefficient, $+12$ vector, and closed Robertson–Walker conformal vacuum plus radiation. It gives a candidate **tensor** in that prescription, not a demonstrated global Hadamard state here. [7 · Grisa–Pujolàs (2.2), (3.1)–(3.9) and following paragraph, §3.1 n. 6](https://arxiv.org/pdf/0712.2786v3) uses Majoranas, $-a_{\rm E}E_4+d_{\rm GP}\Box R$ at zero Weyl and a separate traceless state part. The horizon argument excludes the AdS slices.
- [6 · Skenderis–Townsend (2)–(4) and next paragraph](https://arxiv.org/pdf/hep-th/0602260v2) exchanges normal sign, potential and slice curvature in Einstein–scalar theory, not both anomaly coefficients. [8 · Barceló–Visser §2.3 (2.8)–(2.11)](https://arxiv.org/pdf/gr-qc/0003025v2) retains boundary and possible pole terms in a different scalar theory. [9 · Nakayama (2), before (13), (15)–(18)](https://arxiv.org/pdf/1211.4628v1) uses flat slices and removes the derivative anomaly; no published-error premise. [10 · Pujolàs (2), (16), (18), (23)–(27), n. 6](https://arxiv.org/pdf/0809.0005v2) has subcritical walls, widths $\Delta\eta+\pi$ versus $2\Delta\eta$, boundary-dependent Casimir stress and no finite $R^2$ term. Neither supplies the mirror boundary state.
- [11 · Hawking–Hertog–Reall (2.3)–(2.9), (2.15)–(2.16) and next paragraph, (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4) counts Dirac fields and contrasts point splitting/zeta with dimensional regularization. The vacuum constant equals half **their** counterterm parameter; it is not $C_r$. Their continued closed de Sitter has $Y=0,L=\pi$.
- [12 · Parker–Simon v1 (2.3)–(2.5), (3.5)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002v1) order-reduces radiation plus $\Lambda$ at first order and explicitly divides by $\dot a$ in (3.8). Independently, expanding (3.12) with (3.13) gives a **negative** $\tilde\alpha_3/\tilde a_0^6$ contribution versus the plus in (3.14) of v1. This is not used, and the journal equation is unchecked. [13 · Santos–Rebouças–Alcaniz (1)–(7)](https://arxiv.org/pdf/0807.2443v2) gives the Hessian subtraction by inserting $R-\alpha R^2/6$ in the **form** of (2) in our convention. Its (7) has the opposite flat scalar sign and (3)–(6) add focusing constraints. [14 · Galloway–Ling–Sbierski Theorem 1](https://arxiv.org/pdf/1704.00353) requires time orientation, at least $C^2$, timelike completeness **and** global hyperbolicity; only the full round model here qualifies.
- [15 · Simon 1990, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) separates quantum origin and perturbatively small corrections. [16 · Simon 1991 pp. 3314–15, (26)–(29) and §V](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) uses a first-order constraint about flat space and vacuum matter, yielding nonnegative quadratic energy. The text after (29) distinguishes $\Lambda\ne0$. This is not a stability test for an exact closed bounce.
- [17 · Simon 1992 pp. 1954–55, (3)–(10)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) and [pp. 1957–58, (30)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=5). Expanding $W=\ddot a/a+X$ and $Y=\ddot a/a-X$ gives the first bracket of (9) as $2H\dot W-YW$; the second is $X^2$. Thus only at the level of (9) I get $\alpha=6(\alpha_{\rm S}+\beta_{\rm S})$, $\beta=-\gamma_{\rm S}$, and (10) has $X=1/\beta,Y=0$. In contrast (37)–(38) give the first-order shifted cosmological constant and closed cosh on the retained matterless branch. On the off-shell unit static cylinder I get $(-18,-6,3)$ for the printed (3)–(5) time entries; (7) divided by three has $-2\beta_{\rm S}$, (9) has $-6\beta_{\rm S}$. The single Riemann contraction in (4) and [12] (2.4) contributes minus one Ricci norm to the trace, leaving $R_{ab}R^{ab}-2\Box R$, not one third of the first trace. These are literal displayed-expression checks. Also, a constant unit radius with $\Lambda=3,k=1$ satisfies the leading constraint (32) and differentiated constraints but has first bracket 1, not 0. It need not satisfy the spatial equation. Cite the reported de Sitter branch, not a universal elimination by those constraints alone.
- [18 · Starobinskiĭ 1981 pp. 438–439, (1)–(4)](http://jetpletters.ru/ps/1520/article_23236.pdf) prints $+---$, photon weights $62,-18$, and nonlocal vacuum polarization for perturbations. Not the 1980 paper. I inspected [15]–[18] as page images; file SHA-256 prefixes `5618b4f4`, `61b0ad05`, `c57d14a5`, `6e45a568`. [19 · Cárdenas–del Campo §II (1)–(7), §IV (15)](https://arxiv.org/html/astro-ph/0401031#S2) uses the homogeneous scalar equation in (2); multiplying by velocity gives conservation but cannot be inverted at a zero. Their (6)–(7) reconstruct the Einstein source, not the shifted residual; (15) explicitly admits a source term.

**Unchecked.** I could not retrieve readable full equations for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky 1980](https://doi.org/10.1016/0370-2693%2880%2990670-X) or the [Parker–Simon journal text](https://doi.org/10.1103/PhysRevD.47.1339) from the APS/Harvest or publisher endpoints. The [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) yielded no readable page in my retrieval. I do not substitute earlier reports, abstracts, metadata or the 1981 article.

## 6. Statement, proof and revision audit

I retrieved all 54 files of these three [public exports at ac594619](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) and matched the original local export, the 48 input hashes, `SHA256SUMS` and receipt maps. I used read-only `proof_status` on **only** the three receipt-bearing projects below. Challenge integrity was intact. The six public records matched project IDs, modes, accepted status, exit zero, both hashes, start and finish times and reported kernels; the public `config: run file` is not a separate status field. This is access and consistency checking, not a comparator run.

| Project after `anec-effective-coupling-` | Public lines, receipt IDs and `MasterConjecture` target | Actual conclusion |
|---|---|---|
| `wide` | [Challenge 274–278](../proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278), [Main 8612–8630](../proofs/anec-effective-coupling-wide/src/Main.lean#L8612-L8630), [120/121](../proofs/anec-effective-coupling-wide/receipts.json) `effective_coupling_wide` | Closed signs 10–28: WEC with both tests, WEC with $F$, NEC with $F$ |
| `static-wide` | [Challenge 273–276](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276), [Main 8636–8650](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636-L8650), [123/128](../proofs/anec-effective-coupling-static-wide/receipts.json) `effective_coupling_static_wide` | Reversed signs 10–28: NEC with both tests, NEC with $F$ |
| `wide2` | [Challenge 274–281](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281), [Main 573–601](../proofs/anec-effective-coupling-wide2/src/Main.lean#L573-L601), [155/161](../proofs/anec-effective-coupling-wide2/receipts.json) `effective_coupling_wide2` | 7–10, first three closed and last two static in the same order |

Recomputed SHA-256, Challenge then Main in row order:

```text
27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b  8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b
94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71  b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816
0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11  4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86
```

These are negations of **universal chart implications** with inclusive sign ranges. The proof bodies split inclusively at 14/20 or $17/2$ and weaken the strongest case. The public target statements agree after whitespace normalization; the first 262 lines are embedded in Main or `W2Base1`, with only a heading differing across the three specifications. In the [closed Challenge](../proofs/anec-effective-coupling-wide/Challenge.lean), lines 19–64 give the stated curvature sign, inverse contractions, Hessian and stresses. Lines 103–134 and 187–191 require differentiable components on the real affine line, geodesic acceleration, everywhere nonzero null velocity, no componentwise absolutely continuous future-timelike-a.e. competitor on a nondegenerate interval, and integrability of the **total** contraction. This is not a principal value or a formal zero for nonintegrability. Lines 158–182 and 199–237 impose smooth Lorentz signature with timelike coordinate differential, all tensor components, one global conformal representation, smooth symmetric conserved total and residual and the causal/null signs. The auxiliary flat/radiation definitions do not constrain the targets. Lines 245–262 implement the actual pointwise rank formula, not the gloss at 248–250. Neither DEC, static WEC failure, an FRW classification, a quantitative floor, all-geodesic completeness, the extensions, §6's constructions nor a physical state is a root conclusion. The frozen `sorry` is not a solution.

I checked `sg`, `hemi`, `gamH` (closed Main 4413, 4475–77, 5647–48; `W2Base3` 291–93, 1463–64). Each nested pair $\tanh\xi_i,\operatorname{sech}\xi_i$ contributes the prefix product of squared sech factors to the round metric. Dividing by $Z_0$ gives $y_i=\sinh\xi_i\prod_{j>i}\cosh\xi_j$, invertible from last to first. Thus the formal line maps to $y_1=\tan\eta$; reflection supplies [R23 Table 4](frw-anec-classification.md#L217)'s minus sign. `Ex,adsm,gamA` at static Main 3051, 3066–67, 3882–83 agree directly. The closed Main `qP` definitions at 6167, 6850, 7507 and both `W2P[a,b]Defs` 15–16 give $q(T^2)$. This is an analytical coordinate dictionary.

All three `comparator.json` files compare `Challenge` to `Main` for one named target, nanoda enabled, permitting `Classical.choice`, `Quot.sound`, `propext`. Plain reports nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. The toolchain is `leanprover/lean4:v4.35.0`, Mathlib [Lake request](../proofs/anec-effective-coupling-wide/lakefile.toml), [resolution](../proofs/anec-effective-coupling-wide/lake-manifest.json) and recorded export HEAD all `56a005855ea17e0b0958f73ec801ae140b0a1679`. Package arrays match, including resolved plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Mathlib `inputRev=v4.35.0` differs from the requested commit string. Retain the [manifest warning and historical caveats](../proofs.md); a pinned export does not prove each historic cache, import or binary.

**UTC chronology, December 2026.** On 11 Dec: closed lock 23:51:59, proved attempt 150 at 23:58:02, static lock 23:59:00. On 12 Dec: closed plain finish 00:02:25, bridge lock 00:06:20, closed paranoid 00:13:21; static 152 failed 00:22:26, 153 proved 00:26:35, finishes 00:30:07 and 01:21:43. Bridge 177 failed 04:00:48, finishes 07:11:09 and 09:29:39. Stored root code matches the first two accepted Main hashes. The third is the 8,122-line monolith `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`, **not** the 603-line split Main. I followed all 27 W2 imports into Main; the ordered lowercase digest list for those modules then Main, LF-joined without final LF, hashes to `eec34cddbc6618900140e38fe7264b740e357d532b335c65fe9d2a44ec6284c2`. [Feff4 60–63](../anec/round2/feff4.md#L60-L63) reports a 300-second declaration-audit timeout after the split build. [Audit G 155–56](../anec/round2/audit-G.md#L155-L156) describes a **separate** scratch axiom check; [Audit I 5](../anec/round2/audit-I.md#L5) records the later paranoid result. The timed-out audit is internal-only, not replayable here. Do not seek an assumed successful record or use the failed attempt's empty axiom list. The split comparator inputs are public, unlike that history.

**Revision binding.** [Report 1](positive-coupling.review.md) records `8d116a903f9ad8b7cf3bd6a9e30ac1364c007c1dc7a7cd40d4751f53ff4ec1f6` (not independently recovered). [2](positive-coupling.review2.md), [3](positive-coupling.review3.md), [4](positive-coupling.review4.md) concern `385fd92010ddd66d57bc4aa53cbb541a0b3c7613d9850e164928cf40cadb1d44`, which I retrieved at [09bb91e](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) and [8c403a4](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23). The three receipt paths gave 404 at the first, all three were accessible at the second. **The backfill bridge receipt had 155 only** (`44f37203`); [fdf8f32](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) and `ac594619` have `f30924c6` with 161 added and the same input map. Both later paper snapshots hash to `1a361122c5e2d158ec4536d9d21f392e9b4abd47515307d0234e7ac27c0c9d52`. This is not a public challenge-before-proof sequence. The original local v4, reviewed by [5](positive-coupling.review5.md) and [6](positive-coupling.review6.md), is `b53ff7464368e935250db397e913eb54bf5f095a2ed2fc856b640bc18b5f4478`. Original report hashes in order start `f84e690d`, `dc0461a8`, `26cae60d`, `dc2acfd5`, `021cdc38`, `bfa33865`. None approves these new bytes.

For comparison I used [R23 v4](frw-anec-classification.md) `26bc6e2ce28d5569354e2e187965275e271f26870146ac518a39fadf6cb9ca18`, [correctness](frw-anec-classification.review5.md) `593c9ad2`, [physics](frw-anec-classification.review6.md) `39109e95`, [21:00](../../logs/20261228T210002Z.md) `c5e89428`, [07:00](../../logs/20261228T070002Z.md) `e658bee1`, and the [22:00 analytical leads](../../logs/20261228T220002Z.md#sharp-coupling-floor), lines 7–53 in the incoming editor log (initial digest prefix `f85c68df`, before later additions). I did not treat log findings as proofs. R23's lines 529–531, 575–611, 632–640 and Appendix A agree on the important distinctions above. Line 107 lacks the ratio restriction; lines 629–630 do not supply v5's full quantitative proof. Its line 818 lists v4 A03 as a historical comparison input. No sibling approval implied.

## 7. Request dispositions for this digest

I used the [six-draft review](../../logs/002-six-draft-review.md), [request register](../../logs/003-review-requests.md), prior objections and [R12 closeout](../../logs/20261228T070002Z.md#positive-coupling). “Addressed” below is local to this paper.

| Request | Disposition and recheck |
|---|---|
| R12a, S03c / S03.4 | Addressed §§2, 6.3–4: trace, signs, both vector conventions, action factor and Planck conversion (§5 here). |
| R12b | Addressed §1 and Appendix A: established normal, curvature and potential flip versus extra coefficient flip [6,7,9]. |
| R12c | Addressed §2: qualified differentiability and correct product sign; boundary comparison [8]. |
| R12d | Optional comparison addressed in Appendix A: boundary and width effects [10]. |
| R12e, R12e.1, R1, S10.4 | Partial §7. Public inputs and six local records checked, timeout distinguished. First historical bytes, internal audit trail and independent clean replay remain unavailable or outstanding. |
| R12-M1 / A03-M1, M1.1 | Addressed (2)–(3), §7: rank versus multiplicity; mixed eigenvalue is not $\mu$. |
| R12-P1 / A03-P1, R5 | Addressed (4), (15), §6.2 and Table 3. Actual scalar for the original residual, static observer sign and unknown state distinguished. Keep C7.2 at saturation. |
| R12-P2 / A03-P2 | Addressed at local-law scope §6.4 by tensor candidate and explicit refusal of stronger application. Global state, restriction, boundary data and physical control open. |
| S03a / S03.1 | Addressed §4.4: proved memberwise bounds versus joint extrema, not samples. |
| S03.2, R23v3E5 | Addressed §§4–5 for these examples and the stated full-round class only. Retain C7.3 and R23v4M1's qualifier. |
| S03b / S03.3 | Addressed §4.4: DEC and normalized density, no absolute floor in length units. |
| S03d / S03.5–6 | Addressed abstract, (2), Appendix A: rank restriction explicit; mirror separately scoped. |
| S03e / S03.7, C4 search, R12-P6.4 | Text addressed §4.1: [Feff3 §2](../anec/round2/feff3.md#L32) says sampled $N$; [recovery](../../logs/20261228T070002Z.md#L98) gives the tail-divided variant, grid, seeds, rounding and acceptance test. Historical restart sequence not public; do not claim exact discovery replay or global optimality. |
| S03e.1 | Addressed §§4.3–4: all 876 tests and sharper raw minima reproduced. |
| R2, S10.6 | Regime, scheme and numerical scales addressed in abstract and §6.3. Literal abstract frequency suggestion remains minor C7.4. |
| R3 analogue, S10.1, S10b | Addressed §§4.5, 6.1: no example passes the joint diagnostics; unrestricted question open. A03i.4–5 independently checked. |
| R4 and R6 analogues | Addressed §5, A.2–3: cuts, full signs, all-geodesic completeness, achronality and regularity-specific extension claims tested separately. |
| A03v5-C1, R12-P6.2, R23v3E2/E2a–d, E3 | Substantive conflict resolved against R23 v4: endpoint, interior and limiting quantifiers agree, no fictitious vacuum debit. A03h.4–5a external only; see C7.1. Keep the [index](../../README.md#L143) distinction between superseded classification and continuing technical evidence explicit. |
| A03v5-C2, R12-P6.1, S11b.2–3 | Addressed §§2, 6.3: recovered Simon scans and equation-form Jordan comparison. Keep C7.4 and the off-shell limits. |
| A03v5-C3 | Addressed §7: explicit invertible chart dictionary and line reflection, not same coordinate entries. |
| A03v5-C4 notation, R12-P6.3, S10d–e / S10.7–8 | Prior collisions resolved: $p_{\rm test},d_{\rm test},x_R,v_0,k_{\rm prod},D_0$; two-sided line, notation table and numbered citations. C7.3 is a separate units refinement. |
| R7, S10a / S10.2 | Companion rationale accepted: certificates, reconstruction, sensitivity. Keep one flat-first classification and hypothesis map in R23. Broader map/README reconciliation still partial. |
| R9, S10c / S10.3, S10.10 | Addressed: conditional cosmology, no propulsion or P05 transfer, no validated public workflow claim. |
| S11a, S11a.1, S10.9 | Open for inaccessible originals and erratum; [18] checked only as itself. |
| S11b, S11b.1 | Comparisons [11]–[13] and [15]–[17] checked as above. Journal check open; do not rely on the later v1 radiation sign. |
| S12a, S10.5 | Independent correctness calculation attached. Separate same-digest physics report required. |
| S12b | Both reductions and calculation supplied; historical chronology partial per R1. |
| S12c, R8 | Hold. Recheck changes on their own digest; no release without human specialist review. |

## 8. Standalone calculation and observed output

Command: **`python3 -`**, supplying the following block on standard input with assertions enabled. I executed this block in isolated Python 3.12.3 with fresh globals, standard library only, no imported project code or data. These are exact arithmetic checks except the displayed Planck conversions, **not a Lean certificate**.

The first identity checks start after the sectional-curvature derivation in §1. In the independent jets $H,X,Y,\partial_nW,\partial_n^2W$ each coefficient has degree at most two per variable. The two monotone-identity differences have separate degrees at most $4,4,1,4$ in $v,v',v'',T_\eta$. Thus the Cartesian tests prove polynomial identities by interpolation; the angular inequality follows from the explicit square, not the grid. `bern` returns normalized coefficients multiplied by a positive common denominator. Recursive bisection uses integer-scaled adjacent sums. `law` returns the three numerators; `rel` and `ab` store numerators over $zq^8$. In `tail`, $q$ has degree two in $u$; $X_0,Y_0,W_0$ at most eight, jets at most ten and twelve, and the residual numerators at most eighteen. Nineteen integer evaluation nodes therefore suffice to recover those polynomials, **not** to apply the model outside its range. The zero node supplies the constant coefficient before stripping factors. `off-center` prints the row, test point and numbers of accepted leaves to its left and right outside the comparison interval.

```python
from fractions import Fraction as R
from itertools import product,accumulate,zip_longest
from math import comb,lcm,pi,sqrt
# Warp in an adapted orthonormal basis; normal first. Two sectional blocks.
for e,H,X,Y,V,Z in product((-1,1),*[range(-1,2)]*5):
 sig=[e,-e,1,1]
 m=[sum(-e*(X+Y*(min(i,j)==0)) for j in range(4) if i!=j) for i in range(4)]
 W=Y+2*X; s=sum(m); sq=sum(t*t for t in m); assert s==-6*e*W
 hes=[-6*Z]+[-6*H*V]*3                 # mixed Hessian of R
 def stress(i):
  g=sig[i]; l=m[i]
  h1=2*hes[i]-2*sum(hes)+R(s*s,2)-2*s*l
  h3=l*l-R(2*s*l,3)-R(sq,2)+R(s*s,4)
  return [g*(l-s//2),-e*g*h1/6,-e*g*h3]
 rho=stress(0); total=[-2*Y,4*Y*W+2*Z-2*H*V,4*X*Y]
 assert rho==[3*X,3*Y*W-6*H*V,-3*X**2]
 for i in range(1,4): assert [a-e*sig[i]*b for a,b in zip(rho,stress(i))]==total
 dX=2*H*Y; dY=V-2*dX; dH=X+Y-H**2
 dr=[3*dX,3*(dY*W+Y*V)-6*(dH*V+H*Z),-6*X*dX]
 assert all(d+3*H*a==0 for d,a in zip(dr,total))
# L' identity: remove 2 alpha r' on both sides. Compare constant and C_star terms.
for v,h,k,t in product(range(5),range(5),range(2),range(5)):
 X=h*h+v*v; Y=-v*(v+k); w=h+v*t; Xi=(h-v*t)**2+2*v*v*t*t+6*v*v
 assert h*w+v*(k+h*t+v*(1+t*t))==w*w-Y
 d3=-(h**4+3*v*h*h*k+9*v*v*h*h+3*v**3*k+3*(1+t*t)**2*v**4+4*(t**3+3*t)*v**3*h)
 assert d3==3*X*Y-Xi*w*w and Xi<=2*X+4*v*v*(1+t*t)
print('warp and monotone identities: OK')
class P(tuple):
 def __new__(cls,*a):
  n=len(a)
  while n and not a[n-1]: n-=1
  return tuple.__new__(cls,a[:n])
 def __add__(p,b):return P(*(x+y for x,y in zip_longest(p,cast(b),fillvalue=0)))
 __radd__=__add__
 def __neg__(p):return P(*(-i for i in p))
 def __sub__(p,b):return p+-b
 def __rsub__(p,b):return -p+b
 def __mul__(p,b):
  b=cast(b); a=[0]*(len(p)+len(b))
  for i,c in enumerate(p):
   if c:
    for j,d in enumerate(b):a[i+j]+=c*d
  return P(*a)
 __rmul__=__mul__
 def __pow__(p,k):return P(1) if k==0 else p*(p**(k-1))
 def d(p):return P(*(j*p[j] for j in range(1,len(p))))
 def __call__(p,r):
  h=0
  for c in reversed(p):h=h*r+c
  return h
 def unz(p):
  a=list(accumulate(p)); assert not a or a[-1]==0; return P(*a[:-1])
def cast(a):return a if isinstance(a,P) else P(a)
x=P(0,1);z=1-x
# Rescale to integer coefficients, then perform interval substitution and basis change.
def bern(p,lo=0,hi=1):
 d=len(p)-1; assert d>=0
 L=lcm(*(b.denominator for b in p)); v=[int(b*L) for b in p]
 if (lo,hi)!=(0,1):
  a=R(lo);gap=hi-a; k=lcm(a.denominator,gap.denominator);s=int(k*a);h=int(k*gap)
  v=[h**j*sum(v[i]*comb(i,j)*s**(i-j)*k**(d-i) for i in range(j,d+1)) for j in range(d+1)];L*=k**d
 row=[comb(d,j) for j in range(d+1)];m=lcm(*row)
 v=[t*(m//a) for t,a in zip(v,row)]
 return [sum(comb(i,j)*v[j] for j in range(i+1)) for i in range(d+1)],L*m
def check(p,depth=0,lo=0,hi=1,weak=False):
 def rec(v,n):
  if min(v)>0 or (weak and min(v)==0):return 1
  assert n>0 and min(v[0],v[-1])>=0,(lo,hi,depth,n)
  l=[];r=[]
  while v:
   l.append(v[0]<<(len(v)-1));r.append(v[-1]<<(len(v)-1));v=[a+b for a,b in zip(v,v[1:])]
  return rec(l,n-1)+rec(r[::-1],n-1)
 return rec(bern(p,lo,hi)[0],depth)
def moment(a):return sum(c*R(comb(2*i,i),4**i) for i,c in enumerate(a))
def shape(q,K):
 j=q-2*z*q.d(); g=q*q; U=R(1,K*K)*z*g*g
 X=x*j*j+U; Y=z*(j*q+2*x*(q*j.d()-j*q.d()))-U
 return g,j,X,Y,2*X+Y
def jets(p,q):
 # D(p/q^2)=T*m/q^3, D^2(p/q^2)=b/q^4
 m=2*z*(p.d()*q-2*p*q.d())
 return m,z*(m*q+2*x*(q*m.d()-3*m*q.d()))
def law(q,K,u,B):
 g,j,X,Y,W=shape(q,K);m,b=jets(W,q);F=g+2*u*W-2*B*X
 p=3*X*g-3*B*X*X+u*(6*x*j*m-3*Y*W)
 n=(-2*Y*F-2*u*(b-x*j*m)).unz()
 # independent numerator identity via the density derivative, no cancellation at a turn
 assert 3*j*n==2*(4*p*q.d()-p.d()*q)
 return F,p,n
rows=[(680,P(1000,-820,485,-446,289,-129),[(10,2631,4799,0,2),(14,1813,5092,0,1)]),
 (760,P(1000,-558,223,-195,109,-57),[(14,2229,8527,117,7),(20,1517,7070,0,0)]),
 (821,P(1000,-388,101,-88,38,-24),[(20,1759,8111,83,6),(28,1238,5996,0,0)]),
 (616,P(1000,-1080,868,-980,1035,-1008,669,-235),[(7,3282,3653,0,3),(R(17,2),2609,3627,0,1)]),
 (615,P(1000,-1069,817,-890,898,-850,550,-194),[(R(17,2),2674,5570,0,2),(10,2212,6018,0,0)])]
coeffs=[[],[],[]]; rel={};ab={};scale=10**6
for a,(K,q,ends) in enumerate(rows):
 g,j,X,Y,W=shape(q,K);y=R(Y(0),g(0));m,b=jets(Y,q);assert y>0 and moment(q)<K
 check(-q.d());assert q(1)>100
 for v in (W,g*W(0)-W*g(0),y*g-Y,y*g+Y):check(v,weak=True)
 for sign,point in ((1,0),(-1,R(1,2))):
  wm,wb=jets(W,q);assert sign*(wb-x*j*wm+2*Y*W)(point)>0
 rel[K]=[];ab[K]=[]
 for side,(r,s,ppm,loc,dep) in enumerate(ends):
  u=R(s,10**5); B=r*u;F,p,n=law(q,K,u,B);assert 3*(1-B)>=R('1.9446')
  if a<3:
   i=2*a+side;eps=R([12328076,2489533,10101781,2920759,9037860,2651573][i],1000)
   for c,v,k in zip(coeffs,(n,F-eps,p),([2,1,1,0,0,0][i],side,0)):
    cuts=[0]+[R(1,2),R(3,4)][:k]+[1]
    for l,h in zip(cuts,cuts[1:]):
     arr,L=bern(v,l,h);c.extend(R(val*comb(len(v)-1,jj),L) for jj,val in enumerate(arr))
   check(F-R('4978.757'),11);check(n-689885673,16);check(p-R(456127914228267,10000),weak=True)
   if i==0:assert n(R('.804641'))<689885674 and p(1)==R(456127914228267,10000) and (2*B*X-R('1.1995')*g)(R('.229'))>0
   if i==1:assert F(R('.264156'))<R('4978.758')
   if i==5:assert (F-R('.006577')*g)(R('.276'))<0
   assert R('.11')<B*abs(wb(0))/(g(0)*W(0))<R('.16')
  for v in (p-3*(1-B)*g*g,p-z*n,2*p-z*n-3*g*g,n-R(1,200 if a<3 else 500)*g*g):check(v,3,weak=True)
  bounds='.006575 .040 1.069 1.20 1.8 2.1 1.29 1.40 3.86 4.28 6.77' if a<3 else '.01 .09 1.22 1.30 2 2.3 1.24 1.33 3.76 4.15 7.67'
  l,h,c,d,f,k,r1,s1,r2,s2,v0=map(R,bounds.split()); t=R(1,4)
  check(F-l*g,7);check(d*g-2*B*X,7);assert F(t)<h*g(t) and 2*B*X(t)>c*g(t)
  for v in [6*u*W,3*B*(X+Y),B*(3*X+Y)]:check(k*g-v,3);check(k*g+v,3)
  assert 3*B*(X+Y)(0)>f*g(0) and 6*B*W(0)>v0*g(0)
  check(s1**2*y*y*g**3-B*x*m*m,3);check(s2*y*g*g+B*b,3);check(s2*y*g*g-B*b,3)
  assert (B*x*m*m-r1**2*y*y*g**3)(R(13,50)**2)>0 and B*abs(b(0))>r2*y*g(0)**2
  den=z*q**8;num=R(3*K**4*scale,4*B)*n
  rel[K].append(num); ab[K].append(1000*B*num)
  check(num-ppm*den,dep);assert (num-(ppm+1)*den)(R(loc,1024))<0
  if K==616:assert (num-3900*den)(0)<0
  else:check(num-4000*den,7)
  check(1000*B*num-804467*den,3)
  assert (1000*B*num-2853625*den)([0,R(2113,20000),R(203331,2500000),0,0][a])<0
  if K==616 and side:assert (1000*B*num-804468*den)(0)<0
  if K==821 and not side:check(1000*B*num-2853624*den,12)
  if K!=760:assert (num-(8112 if K==821 else 6019)*den)(R(83,1024) if K==821 else 0)<0
 print(K,moment(q)/K,'ppm:',*(t[2] for t in ends))
for c in coeffs: print(len(c),min(c));assert min(c)>0
# num/den is the pointwise relative ceiling in ppm. D and J have one fixed scale.
def turns(p,q):
 D=z*q*p.d()+(q-8*z*q.d())*p
 J=2*x*z*q*D.d().d()+((3-4*x)*q-30*x*z*q.d())*D.d()
 return D,J
for a,(K,q,ends) in enumerate(rows):
 den=z*q**8; left,right=ab[K];xx=R(2113,20000) if K==760 else 0
 if K==821:
  l=R('.08');h=R('.083');check(left-2853625*den,0,0,l);check(left-2853625*den,0,h,1)
  check(2853624*den-right,0,l,h)
 else:assert max(left(xx),right(xx))<2853624*den(xx)
 for i,p in enumerate([left,right]):
  if not (K==616 and i):check(p-804468*den,4)
  if i or K not in (760,821):
   cp=p*den(0)-p(0)*den; assert cp(0)==0
   check(P(*cp[1:]),[(2,1),(0,0),(0,0),(3,1),(2,0)][a][i])
 if K in (760,821):
  cases=[(rel[K][0],R(117 if K==760 else 83,1024))]
  if K==760:
   mid=(left+right)*R(50,30773); cases.append((mid,R('.1093')))
   check(mid-8769*den,6);assert mid(R('.1093'))<8770*den(R('.1093'))
  for p,t0 in cases:
   l=t0-R('.002');h=t0+R('.002');cp=p*den(t0)-den*p(t0)
   D,J=turns(p,q);assert (len(D),len(J))==(37,42)
   c1=check(cp,8,0,l);c2=check(cp,8,h,1);check(D.d(),0,l,h);check(J,0,l,h)
   print('off-center',K,t0,c1,c2)
print('center-only: 8; absolute extremes: 616 right, 821 left')
K,q,_=rows[1]; den=z*q**8;left,right=rel[K];diff=right-left
l=R('.10');h=R('.11');v=R('.7381');edge=R('.01');pt=R(2113,20000)
def mix(w):return left+w*diff
check(mix(v)-8875*den,7);check(diff,0,l,h)
assert diff(0)<0<diff(pt) and all(mix(v)(a)<8876*den(a) for a in [0,pt])
for w,t0 in [(R('.737'),pt),(R('.739'),0)]:
 p=mix(w);assert p(t0)<8875*den(t0)
 check(p-8876*den,0,edge,l);check(p-8876*den,0,h,1)
 D,J=turns(p,q);check(D,0,0,edge);check(D.d(),0,l,h);check(J,0,l,h)
 assert D(l)<0<D(h)
def center(w):return mix(w)*den(0)-mix(w)(0)*den
wl=R(738137691947,10**12);wr=wl+R(1,10**12)
assert center(wl)(R('.10562681'))<0;check(center(wr),14,l,h)
for w in (wl,wr):
 assert R('17.981945531')<1/((1-w)/14+w/20)<R('17.981945532')
 assert R('8875.34147136')<mix(w)(0)/den(0)<R('8875.34147138')
print('crossing bracket:',wl,wr,'; excluded bands > 8876; J positive')
# Interpolate the u-dependence at integers (not a physical domain extension).
qa=R(1,2000)*P(-7400,16180,-2174,-1880,389);qb=R(1,100)*P(-415,668,5020,-2246,-4027)
assert (moment(qa),moment(qb))==(R(-77617,256000),R(-193,12800))
limit=R(37,2000)
def tail(u):
 q=1+u*qa+u*u*qb;B=R(1,2)+R(11,10)*u-R(57,8)*u*u
 g,j,X,Y,W=shape(q,1);F,p,n=law(q,1,u,B)
 m,b=jets(Y,q);t=R(2,5);wm,wb=jets(W,q);s=wb-x*j*wm+2*Y*W
 assert F(1)==g(1)*u*(R(9,5)+R(57,4)*u)
 return (q,F,p,p-z*n,n,11*u*g-Y,11*u*g+Y,(F-g*(1+4*u-2*B)).unz() if u else P(),
  P((t*m-26*u*q**3)(t*t)),P((b-108*u*g*g)(0)),P(s(0)),P(-s(R(1,2))),P(Y(0)))
def interp(vals):
 # Convert Newton series to monomials in u, keeping the polynomial in x.
 levels=[]
 while vals:
  levels.append(vals[0]);vals=[b-a for a,b in zip(vals,vals[1:])]
 ans=[levels.pop()]
 for j in reversed(range(len(levels))):
  ans=[R(1,j+1)*(b-j*c) for b,c in zip([P()]+ans,ans+[P()])];ans[0]+=levels[j]
 while not ans[-1]:ans.pop()
 return ans
for ix,vals in enumerate(zip(*(tail(i) for i in range(19)))):
 a=interp(vals); cut=[0,1,0,0,2,1,1,1,1,1,1,1,1][ix];assert all(not v for v in a[:cut])
 a=a[cut:];m=len(a)-1;d=max(map(len,a))-1
 if ix==12:assert a[0](0)==R(-439,50);continue
 if ix==4:rad=R(3,4)*a[0]
 if ix<8: assert (m,d)==[(2,4),(9,17),(18,34),(18,34),(16,33),(7,17),(7,17),(9,16)][ix]
 data=[]
 for i in range(m+1):
  poly=sum(a[j]*R(comb(i,j),comb(m,j))*limit**j for j in range(i+1))
  assert len(poly)<=d+1;check(poly,4 if ix==4 else 0)
  if ix==7:
   data.extend((sum(poly[j]*R(comb(k,j),comb(d,j)) for j in range(min(k+1,len(poly)))),i,k) for k in range(d+1))
 if ix==7:
  print('G*:',len(data),min(data));assert min(data)[0]>R(3,2)
assert rad(1)==R(654003,10000);check(10**9*rad-164904282*z,18)
assert (10**9*rad-164904283*z)(R(1618989,12500000))<0
print('tail and radiation limit: OK')
r=R(37,3);u=4*R(2631,100000)*1813/(2631*(r-10)+1813*(14-r))
c2=60*pi*u;R0=6*(R(264,100)+R(1000,680)**2)
print('u, Planck c^2, a(0), R(0), abs(alpha R), beta R:',u,*(round(v,6) for v in [c2,.68/sqrt(c2),c2*R0,u*R0,r*u*R0]))
```

Observed output:

```text
warp and monotone identities: OK
680 174023/174080 ppm: 4799 5092
760 194423/194560 ppm: 8527 7070
821 52535/52544 ppm: 8111 5996
616 1261335/1261568 ppm: 3653 3627
615 628277/629760 ppm: 5570 6018
420 38241587882207445633900954882639/30091611558208895713280
198 1282357839932006303/77577846784000
258 456127914228267/10000
off-center 760 117/1024 1 2
off-center 760 1093/10000 1 1
off-center 821 83/1024 1 1
center-only: 8; absolute extremes: 616 right, 821 left
crossing bracket: 738137691947/1000000000000 184534422987/250000000000 ; excluded bands > 8876; J positive
G*: 170 (Fraction(4960602824518294153646926749, 3276800000000000000000000000), 9, 16)
tail and radiation limit: OK
u, Planck c^2, a(0), R(0), abs(alpha R), beta R: 2044287/98150000 3.926022 0.343188 113.131369 600181/1000000 7402227/1000000
```
