<!-- review: correctness ea87cbb8423f511c7ace5a01400b5aa4f08c4aa07c953941d793dd8b5f66e58b -->
# R19 · FRW comparison v5 — independent correctness review

**Role: ComparisonMath, adversarial mathematics agent. Verdict: minor revision; HOLD external submission.** I found no counterexample to the two stated scalar clauses or the strengthened flat and closed comparisons. The new flat determinant, both changed speeds, and the pointwise versus averaged transfer thresholds survive exact checks. One cross-revision request is incomplete. Two further deductions below tighten the analysis; neither belongs to a comparator receipt. This is not peer review. Independent clean replay and independent human QFT-on-curved-spacetime specialist review remain mandatory.

**Abstract.** I tested the prescribed four-dimensional unreduced law on the specified domains, not a free choice of state. Varying coefficients and nonstatic complete-line flat data as defined in [§3.2](frw-classification.md#32-how-far-the-amplitude-argument-goes), I obtain $2349/1183<c_{\rm flat}\le24842169/10000250<2.48416$. Achronality is not required in the infimum. The old speed has no positive radiation allowance; both modified speeds do, including the last after scaling. On the five closed segments and reversed-coefficient walls, respectively for $10$–$28$ and $7$–$10$, $A\in(1.8,2.1],(2,2.3]$, $\inf F\in[.0065,.04),[.01,.09)$ and $(D_1,D_2)>(.24,.15),(.30,.37)$ componentwise. No fixed-law negative FRW example here with global residual NEC passes the simultaneous $9/11,0.1,0.1$ screen. The signed round example passes even on both active lengths with $A<1.3\cdot10^{-5}$ and $\inf F\ge.999993$, but **only the changed residual** obeys NEC. This neither supplies an admissible state nor refutes the original theorem.

## 1. Revision lock and findings

Recomputed [v5](frw-classification.md) SHA-256 `ea87cbb8423f511c7ace5a01400b5aa4f08c4aa07c953941d793dd8b5f66e58b` (101,763 bytes, 719 lines). [Correctness 6](frw-classification.review6.md) `1e7a79ef07c0f7f0170e5ad4c8494875d895c7cb458a27ada8d764ff49335e6a` and [physics 7](frw-classification.review7.md) `dcda51f021504d5e6b6c5f4e3bb53ec9d55c6c57c60742a9e7cfb0406d28dd3f` both required minor revision on **v4**, not this version. I treated their calculations as claims, not executable evidence. Additional SHA-256 prefixes:

| Evidence | Revision |
|---|---|
| [Six-draft requests](../../logs/002-six-draft-review.md), [request register](../../logs/003-review-requests.md), [v3 disposition](../../logs/046-review-frw-classification.md) | `4003a69e8c58`, `f7b883ed0645`, `a99572717aa9` |
| [13:00 closeout](../../logs/20261228T130002Z.md#frw-comparison-review), [15:00 signed law](../../logs/20261228T150002Z.md#how-much-negative-radiation-changes-the-result), [17:00 flat updates](../../logs/20261228T170002Z.md#flat-amplitude-bounds), [21:00 comparison](../../logs/20261228T210002Z.md#L316) | `a8eb3c70f38d`, `38003954dc37`, `d8b415e2425b`, `c5e89428369b` |
| [Flat paper](flat-frw-rigidity.md), [its later proposals](flat-frw-rigidity.review6.md), [closed paper](closed-frw-rigidity.md), [synthesis](frw-anec-classification.md), [register](../../DISCOVERIES.md) | `3b5a04e28c5f`, `ae5d59354882`, `f9e16e1238c0`, `26bc6e2ce28d`, `6386720ec6db` |
| [A01](anomaly-classification.md), [A02](small-curvature.md), [A03](positive-coupling.md), [A04](open-vacuum-bounce.md) | `c8a150b04427`, `9ec42c65e46e`, `5cce6e00df28`, `271442bb4c89` |

**R19v5M1 · minor, R19v4E1 partial.** The [17:00 request](../../logs/20261228T170002Z.md#L140) also names the abstract and table; its [later clarification](../../logs/20261228T170002Z.md#L246) includes endpoint masses. §§3.2 and 5.3 correctly distinguish the v4 gap $(4617/2339,2.493)$, intervening $(2313/1171,2493/1001)$, A08a.11–12 and the latest pair. But the abstract and §3.3 show only the intervening and latest brackets, without the zero/positive contrast. Add a short sentence or table note: “Unlike the original non-power flow, the modified upper witnesses retain residual NEC under some positive radiation transfer at fixed geometry.” Identify the intervening bracket as such. Give the endpoint-potential curvatures derived in §3 below, or explicitly decline them as outside this supporting paper. They are **not** the fixed-source trace mass of §5.3.

**R19v5M2 · minor citation precision and chronology.** At line 259 the [earlier link](frw-anec-classification.md#L405) locates the lower proof; point also to [the scaling and (24)](frw-anec-classification.md#L421). In §5.4 [14] specify PDF pp. 9, 12 and 14–16 respectively, lest the last range be read as covering (2.13) and (3.2). The [public v4 revision](https://github.com/benbromhead/alcubierre_metric/blob/4264879b2963b6be59b4219a0f1e0fce52c299a5/research/papers/frw-classification.md) can now be linked beside the v4 record. This is not evidence of public v5.

**R19v5M3 · optional resolution of an unknown, §5.3.** The original model term on the signed family is 1111 at the origin and **0000 for every other pair**, not merely unknown. Three necessary tests suffice (§5 below). **R19v5M4 · optional stronger bounds.** The final scaled speed actually tolerates $C_r/h^2\le3/100000$ for nonnegative transfer; the first modification tolerates $3/20000$. These are new sufficient bounds (§3), not minima or corrections to the conservative claims. Recheck before use. No other mathematical objection on these bytes.

| Symbols in this review | Meaning |
|---|---|
| $G,D,T^Q,D_r$ | Total, residual, prescribed local tensor, residual after a transfer to the model |
| $a,t,k,H,X,Y,U$ | Scale, cosmic time, reference slice curvature, rate, $H^2+k/a^2$, $\dot H-k/a^2$, $Y+2X$ |
| $\alpha,\beta,a_H,C,\chi$ | Cosmological couplings, $-\alpha$, $2\beta+4\alpha$, $\beta/\lvert\alpha\rvert$ |
| $R,\mu,f,F,\rho,p,N$ | Scalar curvature, Schouten metric coefficient, $1-2\alpha U$, $f-2\beta X$, residual density, pressure, sum |
| $\epsilon,\ell,\mathcal I$ | Normal signature, normalized affine parameter, total null integral |
| $x,\Omega,Q,\Psi$ | Flat inverse scale, (5) monotone and companion, unweighted comparison function |
| $M_0,T_0,K_0,h_0,v_0,y_0$ | §3.2 multiplier parameters, clipped coefficient ratio and normalized jets |
| $s_m,r_m,z_{\rm mult},p_m,\Delta_m$ | Exponent, cubic fraction, scaled fraction, cross-term parameter and determinant |
| $h,y_b,P_{b,0},g_b,r_b,w_b$ | Rate scale, squared normalized flat rate, speed factor, speed, normalized density and reduced sum |
| $L_b,E_b,\lambda_b,\phi,V$ | Reference coefficient products, common scale factor for those products, absorbed field and cosmological potential |
| $\eta,L,v,u,T,S_X,r,W,\Xi$ | Conformal time, duration, inverse scale in conformal time, its derivative, tangent of conformal time, supremum of $X$, $\dot U/a$, $u+vT$, calibration weight |
| $B,B_H,Q_H,s_H$ | Original primitive, shifted primitive, its bracket, shift parameter |
| $K,q,\sigma,\xi,e,u_*,b_*$ | Profile constant, polynomial, end rate, squared hyperbolic tangent, $1-\xi$, paired $\lvert\alpha\rvert\sigma^2,\beta\sigma^2$ |
| $A,D_j,C_r,C_*,J_r$ | Amplitude, relative normal derivatives, signed radiation constant, NEC ceiling, $a^4(1-y_b)$ |
| $x_c,\delta_c,l_c,Z_c,T_c,T_a,T_b$ | Signed test's cosine squared, distortion, factor, derivative polynomial and three threshold polynomials |
| $G_N,\ell_P,\kappa,n_s,n_M,n_v,m_c$ | Newton constant, Planck length, full Lorentzian action coefficient, real scalar, Majorana and vector counts, copies |

## 2. Reduction and implication attacks

**R19a, a.1; §§1–2.** For $\epsilon=\mp1$, actual slice curvature $-\epsilon k$ and coefficients $(-\epsilon\alpha,-\epsilon\beta)$, the normal Christoffels are $-\epsilon H g_{ij}$ and $H\delta^i_j$. Gauss and the normal derivative give plane curvatures $-\epsilon(\dot H+H^2)$ and $-\epsilon X$; summing gives mixed Ricci $-3\epsilon(X+Y),-\epsilon(3X+Y)$, multiplicities 1 and 3. Thus $R=-6\epsilon U$, mixed Hessian $(-6\ddot U,-6H\dot U)$ and $\mu=-\epsilon X/2$. A difference of rank-one remainders cannot be a nonzero multiple of a rank-four metric. The mixed Ricci eigenvalue is $2\mu+R/6$, not $\mu$; do not differentiate the witnesses. Substitution in the two curvature tensors gives mixed residual $(\epsilon\rho,-\epsilon p)$; the appendix tests both entries and both signatures. In cosmic time $H^{(3)}_{ll}=-2XR_{ll}$; the scalar Hessian acts on **$f$**, not $F$. Using $\dot X=2HY$, the conservation remainder is $3\alpha U(\dot Y+4HY-\dot U)=0$, without dividing by $H$. This proves the FRW reduction through a turn, not a global state law.

I: time reversal flips $r$ and preserves (3). On a positive component $2\alpha a\dot r=N+2YF>0$, so starting at $r\ge0$ makes $a^4Y$ nondecreasing and bounded away from zero. Continuity rules out a finite right endpoint. Subsequently $r\ge c>0$. If $U<0$ persisted, $k<0$ and $0<p_*\le a^4Y<-2ka^2$ would force $\dot U=ar$ uniformly positive. After $U\ge0$, continued nonexpansion would bound $a$ above, while $\ddot a\ge p_*/(2a^3)$. The two barrier derivatives have the required signs for $6b_{\rm bar}\le c$, $4d\le3b_{\rm bar}/2$; then $(a^{-1/3})^{\displaystyle\cdot}\le-d^{1/3}/3$ contradicts the half-axis. Compact-interval MVT suffices. On the cut $H=t$ both signs hold but $Y=1$; at $\alpha=0$ algebra still requires $F>0$ on $Y>0$ (flat $\beta=1,H=2+\tanh t$ has $N>0,F<0,Y>0$).

II: apply $\partial_t-3H$ to each bracket. The first loses the $\alpha H^2\dot H$ terms; the second gives $3\alpha\ddot H+18\alpha H\dot H-3H-81\alpha H^3/2$, requiring the **negative** cube of $Hx$ in (5). The identities precede all signs. Global $N_0\ge0,\ \beta+9\alpha\le0$ imply $\dot\Omega\le-6x^3H^2$, not constancy or decreasing $Q$. At $H=-t^3$ with the draft coefficients the pairs $(N_0,\dot\Omega/x^3)$ are $(-12,12),(246,-252)$ at zero and one despite (3). At zero coefficients $2+\sin t$ gives $N_0(0)<0$ but $\dot\Omega<0$; nonzero constant expansion gives nonconstant $\Omega$ and $H=-1$ increases $Q$.

**§§3–3.1.** The geodesic constant $a\,dt/ds_a\ne0$ forces both affine tails. Whole cosmic time alone does not: the expanding patch extends to the de Sitter hyperboloid via the indicated null coordinates. With $Y\le0$, open slices have strictly decreasing $H$; orient toward expansion in the past, then $a\to0$, $X\ge X(t_0)$ there gives $\dot a^2\ge-k/2$ eventually, impossible. In flat space either sign of nonincreasing $H$ gives a finite affine tail. On the full sphere only, $L>\pi$ permits a spherical shortcut. For $L<\pi$ the endpoint sequences from divergent cosmic time squeeze the convex $v/\cos\eta$ in $T$ to zero. At $L=\pi$ a nonzero slope instead keeps $v$ bounded away from zero on one tail. Positive cosine is the only remaining case.

The half-plane alternative retains global NEC, both tails and $\int |\dot H|\,dt/a<\infty$; $a=\cosh t$ at zero coefficients defeats dropping NEC. For $Hx$, subtract the bounded affine primitive of $x^2\dot H$: the remainder decreases, and if divergent to minus infinity its derivative is eventually at most minus a quarter of its square. Thus $Hx$ has a limit and is square-integrable, hence tends to zero at each end. Fix a negative upper bound on $\Omega$ before translating into the small-$|\dot x|$ region (reflect if necessary). The convolution weight integrates to $(y+L_0)^{-3}/12$, leaving $1/3$ times the weighted derivative square of $x^{3/2}$. Completing the square gives $4I_L/3-2x(0)^3/(3L_0^4)$. Integration by parts first at finite cutoff is legitimate: $x=O(1+t)$, $\dot x$ bounded, $x/(t+L_0)$ uniformly bounded for $L_0\ge1$. Absorb the error using $C_1 x\le x^3/6+C_2$ for fixed constants. The resulting $I_L/6+\delta/(12L_0^3)\le O(L_0^{-4})$ is impossible. The [bounded-rate alternative](frw-anec-classification.md#L372) instead controls the unweighted numerator by preceding/following bump averages and unit scale ratios. It is not Part II. Neither proof decides unbounded, nonintegrable ends.

**R19b/M1/P1, §§3.1, 5.4.** Full smooth Euclidean slices, whole axis, $\beta=0$, global $f>0,N\ge0$ and one two-sided complete nonzero null geodesic give all common affine tails and achronal conformal straight lines. Synthetic five with weight $-\log f$ gives $D_{ll}/f$; otherwise the extra term $2\beta XR_{ll}/f$ has no general sign. [1] is not a weighted-completeness shortcut. For $\theta=2H/a$, $v_f=\partial_\ell\log f$, direct differentiation yields the draft's inequality because $3(\theta^2/2+v_f^2)-(\theta+v_f)^2=(\theta-2v_f)^2/2$. Either nonzero sign fails by reciprocal comparison on its corresponding infinite tail. The sum and then each square vanish. This direct proof has no missing weighted hypothesis.

## 3. Strengthened flat bound and radiation

**Lower exclusion, §3.2.** Whole-axis Riccati comparison from the spatial eigenvalue gives $3|\beta|H^2\le A$ and from the scalar $12|\alpha|H^2\le A$ when active. This gives $F\ge1-A$ and explains the overlap at $9/11$. For $\alpha<0$, unit bump averages bound $\Psi$ by moving derivatives off $H,H^2$ and using monotonicity on either side. Then $\dot\Psi=N-6\alpha\dot H^2$ gives $\dot H\in L^2$. Uniform oscillation on unit translates escaping either end tends to zero. Every cluster value $h_c$ at that end thus gives the same limit $-2h_c+4\beta h_c^3/3$. When $\beta H^2\le3/2$ this has opposite weak sign to $h_c$; a positive future limit forces uniformly negative late rates and a finite affine tail. Reflect for the other end, so both limits vanish. At zero $\alpha$ use the discrete roots, treating both coefficients zero via monotonicity of $H$. For $\alpha>0,\beta\le0$, $A<3$ implies $F\ge f>0$.

For both positive, write the numerator of $V_m$ as $\dot f+2Hf-4r_m\beta H^3/3$. Its derivative is $-N+3H\dot f+4(1-r_m)\beta H^2\dot H$. Differentiating $a^{-1}f^{-s_m}$ gives the cross coefficient $p_m-2$ (twice the off-diagonal), so
$$
\Delta_m=2p_m-1-p_m^2/4-3s_m(M_0-z_{\rm mult})v_0.
$$
The normal cap gives $v_0+h_0\le y_0\le1$. For $K_0<1$ use $2\alpha T_0/\beta=T_0/(2K_0)$; at one use **only** $\le$ when $v_0>0$. The two upper lines meet at $(2K_0-1,2-2K_0)$; for $K_0=1$ the first follows from $v_0\le1-h_0$. No division by a possibly nonpositive left denominator on the small-ratio branch. The exponent and fraction are constant **in time**, even at the jump. $11/20\le p_m\le9/2$ lies strictly inside the two roots $4\pm2\sqrt3$; this covers discarded signs and the right vertex. At the left vertex the determinant times the positive denominator is concave in $K_0$ and has exactly the four listed endpoint values. Along each segment take endpoints by concavity. The appendix independently obtains both join quartics and positive lower bounds $40883/41472000,923/1310720$ for the **unscaled determinants** there. The compact branches have strict margins including both limiting choices at $2/3$. Consequently a common small increase in $M_0$ works. Bounded entries, bounded positive $f$ with positive lower bound and $f^{s_m-1}V_m=\partial_\ell\log f+(2-z_{\rm mult}h_0)H/a$ give $V_m'\le-\delta_0 V_m^2$ in affine time. The two-ended argument forces $V_m=0$ and then $H=0$. This proves the **strict** lower gap, not just exclusion at a single cost. The first multiplier row is A08a.11 at $2907/1469$ (with A08a.12 giving $2.489523609375$); A08a.14 reaches $2349/1183$ and A08a.15 supplies the final upper bound. These are successive choices of multiplier and example, not dependencies on a floating-point search.

I also get the old $144/73$ join margin from $587+768j\ge395$, $27/64-3j/4\ge21/64$; the shrinking positive region gives $3-(3-21/1600)(513/512)^2=606549/419430400$. The [next join](flat-frw-rigidity.md#L337) costs at least $951/16-2067^2/(4\cdot404732)>56$ **after** multiplying the determinant by $25600K_0^2$. At $189/95$ the normalized jets are $(0,32/59),(3/4,1/4)$. The combined expression in the paper has negative maximum since $20^2-4\cdot59\cdot7<0$. Perturbing inside and away from zero rate permits either form direction by changing $\ddot H$ and setting $N=0$ via $\dddot H$. Failure of this family of pointwise tests is not global existence.

**Upper witnesses.** The simple zeros at $H/h=\pm1$ yield infinite flow time. The sign of $H$ on either side gives $a\ge1$, and $\int\dot H\,dt=2h$ gives finite negative integral. I get $r_b'=-3w_b$ as a polynomial identity, also at the turn, and all the listed positive tests on 64 cells. The original scalar product has second derivative below $-1/10$; the tangent quadratic at $.87$ certifies the upper bound $<2.493$ and the lower probe $>2.4929$ beats the central temporal product. In both modifications $-3<g_b'<-1$ makes the two absolute Ricci suprema $3\lambda_b E_b g_b(0),3\lambda_b E_b$. The strict whole-interval gap over the scalar leaves the **central temporal** product dominant. Common scaling sends $w_b$ to $\lambda_b w_b-(1-\lambda_b)$ and interpolates $r_b-g_bw_b$ with $3y_b+g_b$. This preserves strict NEC at finite times and DEC. At $40000/40001$ the cost is $24842169/10000250$. The scaled original and first modification give the advertised intermediate upper bounds; no assertion of attainment of the infimum.

**Transfers, §5.3 and R19v5M4.** Both powers have $N=0$; for $a=\sqrt{\cosh(2ht)}$, $\beta=0$, $4\alpha h^2=1$ makes $U=2h^2$ and $f=F=0$. The second power at $(1/2,9/8)$ has $F=(3-11\tanh^2 t)/9$. Both have a complete line with negative finite integral, not a proof of optimal cost. The original speed has $P_{b,0}(1)=2.243$, so $a^4N\to0$ since $4.486h>4h$. Positive transfer fails even after rescaling. For the modifications the end value is 2; separating variables gives $(\log J_r)'=(2/P_{b,0}-1)/(1-y_b)$ in $y_b$. The removable endpoint and $P_{b,0}'\ge-4.86$ give $J_r\ge e^{-2.43}>1/12$ (here the exponential is meant). Thus both reference allowances $3/400000$ and $3/640000$ work, with DEC since $\rho-N/2$ loses only $C_r/(3a^4)$.

For a **stronger independent test**, put $Q_b=(P_{b,0}-2)/(1-y_b)$, a polynomial. Where $Q_b>0$, $P_{b,0}>2$; elsewhere the log derivative is nonnegative. Hence
$$
\log J_r\ge-\tfrac12\sum_{j\ge0}\frac{\max(0,[y_b^j]Q_b)}{j+1}>-1/5,\qquad J_r>4/5.
$$
I verified $2P_{b,0}w_b>1/4000,1/20000$ respectively on the closed interval, **using the scaled last pair** (the reference has larger $w_b$). Since $C_*/h^2=\tfrac34\inf 2P_{b,0}w_bJ_r$, this proves M4 with slack. Also $3y_b+g_b$ increases from $g_b(0)>1$, so the potential margin $>1$ persists under interpolation and dominates the stated loss. The analytic endpoint bounds ensure a positive periodically extended field derivative using the new reduced sum; no endpoint positivity of $N_r$ itself is needed.

**M1 endpoint masses.** Use $y_b=\sin^2 z_b$. With the reduced quantities after any of these strict transfers, conservation still gives $r_b'=-3w_b$. At $y_b=1$, $(V/h^2)'=(P_{b,0}(1)-3)w_b(1)$, $d^2y_b/dz_b^2=-2$ and $(d\phi/dz_b)^2=2w_b(1)/P_{b,0}(1)$. Thus $V_{\phi\phi}/h^2=P_{b,0}(1)(3-P_{b,0}(1))=1.697951,2,2$ in order. These are local curvatures of separate reconstructed potentials, not a coupled perturbation spectrum.

## 4. Closed bounds, witnesses and cuts

**§4.** Directly $(vW)'=W^2-Y$ and the cubic bracket derivative is $W^2\Xi/3-XY$; (6) follows, even as a polynomial identity at $v=0$. For $v>0$, $W'=TW-Y/v$ gives the shifted square with **plus** $4a_Hs_Hv^2W^2T$ in the primitive. Each positive-bracket test requires its own two zero limits. A shortened cosine has the zero limits but need not exhaust cosmic time. The arcsine estimate gives $v^2\sec^2\eta\le S_X$ only after using the endpoint on the appropriate side. It gives $\Xi\le6S_X$, not pointwise $6X$.

For regular ends the limiting **two-point** Lipschitz inequality forces the full cosine if $X=S_X$ at $H=0$. Otherwise an attained maximum has $Y=0$, $H\dot U=\ddot X/2\le0$. At escaping maxima penalized by $\varepsilon\sqrt{1+t^2}$, $H^2\to S_X>0$, $\dot X\to0$, $\limsup\ddot X\le0$; thus $Y\to0$ and $\limsup H\dot U\le0$. The sign of the density term is $+6a_H H\dot U$. Hence WEC gives $\beta S_X\le1$, or independently $3\beta S_X\le A$ from the eigenvalues. For $\chi\le2$ use $C\le0$; up to $41/16$ the WEC upper estimate on $C\Xi$ reaches only $108/41<3$ and the capped one is smaller. Thereafter the shifted expansion leaves at least $1-(4-17/(2\chi))\beta S_X+a_H v^2/2$. The multipliers at $17/6,51/2$ are $1,11/3$ versus bounds $1,3/11$, so the positive remainder handles both endpoints. Not a WEC conclusion from NEC alone.

**A09b.7.** If $CX>1/2$, orient to $H\ge0$. While in excess, $\dot H\ge(CX-1/2)/(2a_H)+v^2$ and $\dot X\ge0$ prevent exit, including at initial zero rate. The initial uniform positive lower bound eventually becomes a quadratic blowup comparison. Thus $CS_X\le1/2$, $Y\ge-1/(4a_H)$. Bounded $u$ and infinite cosmic time force zero limits of $v$ on the finite strip, so $vT$ stays bounded even at poles. Hence $B'\ge4a_HY^2$ and $B=-2a_H r+O(v)$, without assuming an $r$ limit. A negative value forces $r\ge c_r>0$ on a left tail. Integrating $(Y/v^4)'=r/v^6$ to a fixed interior cutoff, the initial length $v/(2\sqrt{S_X})$ contributes at least $c_r/(128\sqrt{S_X}v^5)$. This drives $Y$ below every lower bound. Reflection reverses $B$; therefore $B=Y=0$. A full cosine at $h^2=1/(2C)$ saturates the floor. Positivity alone fails by the five witnesses.

**Later evidence, not extra assertions in v5.** The [13:00 bootstrap](../../logs/20261228T130002Z.md#closed-coupling-floor) also checks out on the whole axis: bounded $X$ bounds the upper forcing in $\ddot Y+3H\dot Y\le-6Y^2+[(CX-1)/a_H+4(H^2-v^2)]Y$. Two separated unit-interval signed means of $Y=\dot H-v^2$ supply bounded values and an intermediate bounded derivative. Integrate forward with $a^3$ and bounded unit scale ratios, and reverse for the opposite bound. Thus $Y,\dot Y$ are bounded. A finite upper scalar bound first bounds $H$ by Riccati, then $v$ by $\int v\,dt\le\pi$ and bounded log derivative. For WEC with $\beta>0$, a hypothetical $X_0>1/\beta,Y\ge0$ oriented to expansion gives $2H\dot U\ge YU+(\beta-1/X_0)X^2/a_H$. The region cannot be exited downward. Near zero the derivative of $Y/X$ exceeds a positive multiple of $\sqrt X$, forcing $Y\ge cX$ eventually and blowup. Thus high $X$ requires $Y<0$. Orient $X>2/\beta$ toward contraction until a zero of $H$ (finite height forces it). The sine kernel for $v''+v>0$ gives $v\ge v_0\cos d$ through distance $\pi/4$ on both sides, excluding exit and any earlier endpoint by cosmic time. Such peaks lie in a compact interior strip and bound all starting values. These checks support regularity in those settings, not arbitrary cuts. In the [15:00 two-bound test](../../logs/20261228T150002Z.md#the-limit-of-the-shifted-test) the worst loss at the indicated vertex differs by $2t_*^2(s_H-s_*)^2$; the strict $v^2$ remainder protects equality. The adverse jets have **no NEC premise**. Even a negative bracket on a cosine gives no decreasing primitive there. No new sharp physical cutoff follows.

**R19d, §§4.1–5.1.** The five slopes in paired coordinates are $464/409,433/356,516/521,1595/1346,29/22$; the ratio is strictly monotone along each segment. I used exact endpoint pairs, not rectangles. The appendix recovers every duration, derivative-polynomial bound and minimum of $q$ at one, and finds $C\Xi(0)>27/5$ on the original three but only $>5$ uniformly on the widening (the 616 row reaches $123075/23716<27/5$). The hyperbolic jets are bounded and $a$ grows exponentially, so $vu,v^2T,r,B\to0$. Thus $\int Y=\int W^2>0$, while $\int FY=-\int N/2<0$, requiring a sign change. Integrating (6) gives (7) since $\int Y^2\ge(\int W^2)^2/L$. Bounded $Y$ on a finite conformal interval gives absolute convergence.

**R19M3/P4.** The chosen arc realizes full spherical distance at every separation $<\pi$; a future timelike-a.e. absolutely continuous competitor would have strictly shorter spatial length. The hemisphere equator cuts other rays in finite affine time and nearby diamonds are not compact. In the full product the unit conformal speed bound gives Cauchy slices; $a^2$ times spatial speed is constant and the norm equation bounds cosmic speed. Positive minimum scale makes position and tangent precompact at any finite affine end (bounded displacement for Euclidean slices). All geodesics continue, also on the full flat bounces and signed sphere. The convex-normal-neighborhood exit argument excludes proper connected smooth same-dimensional extensions of those **full** spacetimes. No global single pullback for the sphere or low-regularity inference.

For the Poincaré mirror set $y=\sec\eta,\ \tau=\tan\eta$ on the designated line, with positive warp $b(s)$ and $d\eta=ds/b$. On the mirror line $d\ell=(b/y)^2d\tau=b\,ds$. The separate central ray $\tau=y$ exits at $y=\infty$ in finite affine length; $y\downarrow0$ instead spoils compact diamonds. On the universal cover the original line lifts to $T_g=\eta,\zeta=0$ and realizes the same spherical distances. The parallel fiber momentum has **signed** squared norm $J_m$; the ambient equation is $Z''=J_m Z$ from $Z\cdot Z=-1$. Bounded base speed and bounded $b^{-2}$ give continuation on every finite parameter interval via this lifted fiber, not from a Lorentzian norm bound alone. The extension is complete and smoothly inextendible but a fixed-normal diamond of central duration $>\pi$ escapes to $\zeta=\pi/2$.

## 5. Splits, scales and counterexamples

**Fixed convention.** In $(-+++)$, $\hbar=c=1$, $\ell_P^2=G_N$, stresses here include $8\pi G_N$ and have units of inverse length squared. Both coefficients have units of area. The trace is $\alpha\Box R-\beta E_4/2$ with $E_4=24X(X+Y)$. For the full inverse-metric variation, the algebraic part of $\delta I_2/\sqrt{-g}$ is $2RR_{ab}-g_{ab}R^2/2$, the integrated derivatives $2(g_{ab}\Box-\nabla_a\nabla_b)R$. Thus the physical increment is $+2\kappa H^{(1)}$, trace $-12\kappa\Box R$; for $a=t^2,k=0$ at 1, $R=36/t^2$ gives $\Box R=216$ and trace $-2592\kappa$. Hence $\Delta\alpha=-96\pi G_N\kappa$ and no Euler shift. Compensate on the gravitational side to keep the same equation. At $\beta=0$ the fixed-trace wave operator has mass parameter squared $-1/\alpha$; neither this nor $F$ is a full perturbation test.

In units $\ell_P^2/(360\pi)$ the pair is $(n_s+3n_M+\nu_v n_v,n_s+11n_M/2+62n_v)$ with $\nu_v=-18,+12$ [12–14]. A one-vector change from $+12$ to $-18$ per copy needs $\kappa=m_c/(1152\pi^2)$. At negative first entry the unshifted ratio is at least $62/18>17/6$ (not a no-go after a finite shift); neither scheme gives the mirror sign or zero second entry for nonempty lists. An individual conformal scalar is positive-equal, not in the negative-first sector. Static-cylinder density per vector is 132 versus 222 in units $\ell_P^2/(360\pi a^4)$, not a spare radiation credit. On the closed cosine the two roots obey $3h^2(1-\beta h^2)=\Lambda$; only the minus root tends to $\Lambda/3$ at fixed source. The other is not a small correction.

| Check | Result, in the two prescriptions where relevant |
|---|---|
| $12,0,1$ and $8,0,1$ | $(-6,74)/(24,74)$ and $(-10,70)/(20,70)$. For the negative-first choices $m_c\ell_P^2(\sigma^2,R(0))\simeq(3.926022,113.131369),(3.711855,129.069015)$; 114 and 130 copies are necessary for the **central** scalar below one, not a global control proof. |
| Flat $9/4$ | 28 scalars plus one vector at $+12$, 82 plus one at $-18$: $(40,90),(64,144)$. For the first, $m_c\ell_P^2(H_\infty^2,\sup R)=(2\pi,24\pi)$ for the $2/3$ power, and $9\pi\lambda_b(33/160,(2.4929,2.493))$ as an enclosure for the original flow. Multiply by $5/8$ in the other count. |
| Modified speeds | For first numerator $d_f$, $m_c\ell_P^2h^2=360\pi\lambda_b L_b/d_f$ and $12h^2\le\sup R<3h^2 E_bg_b(0)/L_b$. Final $+12,-18$ examples have 13411 vectors and 354868 or 1066678 scalars: first entries 515800 and 825280, ratio $23727/10316$, factors $.000144\pi\lambda_b,.00009\pi\lambda_b$. |

**Prescription and order are separate.** The $-18$ and $+12$ assignments are point splitting or zeta versus dimensional regularization in [13]'s scheme discussion. The $\alpha$ in [13]'s Euclidean action is not ours. A purely local match of [14] after absorption concerns the specific closed conformal-vacuum term, with their third tensor and source coefficient both reversed and classical radiation excluded. It is not determined just by [12]'s trace. The physical $R^2$ shift changes the state-independent part, not a homogeneous radiation increment.

**Derivative check.** Take the global supremum ratio for $Y$ with proper normal derivatives, zero for identically zero $Y$. On an active length $\sqrt{|\alpha|}$ change to $\sqrt{|\beta|}$ by multiplying by $\chi^{j/2}$; a vanishing coefficient is inactive. Increasing multiplicity does not help at fixed shape and products. These are diagnostics, not a theorem of effective validity.

| Geometry | $A$ and $\inf F$ | $D_1,D_2$ and simultaneous test |
|---|---|---|
| Constant flat; de Sitter (either chart) | $0,1$; $h^2\max(12\lvert\alpha\rvert,3\lvert\beta\rvert),1-Ch^2$ | Zero; static passes, de Sitter passes at sufficiently small products but has zero null sum. |
| Einstein cylinder | $a^{-2}\max(6\lvert\alpha\rvert,2\lvert\beta\rvert),1-2d_s$, $d_s=(\alpha+\beta)/a^2$ | Zero; passes at large radius. Antipodes destroy global line achronality. |
| Flat powers in §3.2 order | $3,0$ and $8/3,-8/9$ | $(4/(3\sqrt3),2),(4/(3\sqrt6),1)$; both fail. |
| Three speeds | $\lambda_b$ times $(2.4929,2.493)$, $2.489523609375$, $2.4842169$ respectively; $\inf F=1-\lambda_b(4L_b+2E_b)$, with factors $1.753125,1.751371875,1.77436$ | $D_1^2>.32\lambda_b$ and $D_2\ge\lambda_b$ times $1.2138885,1.2126746115,1.1600115048$; all fail. Infima here are not attained. |
| Five and their reversals | Abstract ranges above, plus $\sup 2\beta X\in(1.06,1.20],(1.22,1.30]$ in paired variables, $\sup\lvert\alpha R\rvert\le.77,1.20$ | All fail. Strict probes at $\xi=.27,0,.16,0$ respectively for coupling upper and correction lower, amplitude lower, first and second variation lower. The other sides are polynomial enclosures, not sampled extrema. |
| $H=t$ cut; cubic | $9/4,1/4$; unbounded, 1 | Zero but fails amplitude and both tails finite; undefined relative norms for cubic. Zero-coefficient controls have $A=0,F=1$, no active scale. |

**Tensor audit.** Order NEC/WEC/DEC/SEC, global conjunction over points; `?` means not entailed or not established. Write $V_g(d)=(1,[d\ge0],[d\ge0],[d\le0])$. On walls the density is $p$ and principal pressures $\rho,-p,-p$, not the cosmological fluid. The five obey $\widehat\rho\ge1.9$, $2\widehat\rho-\widehat N\ge3$, $p\le0$, $\widehat N/e\ge10^{-6}$. Negative total null sum somewhere while the residual is nonnegative forces the model's NEC failure there too. For the short cut $N=1,\rho=3/4-3t^2/2$ proves the nontrivial DEC/SEC split. At a point of the cubic with $t=1$, $N=246>6$, defeating model NEC.

| Case | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Constant flat | 1111 | 1111 | 1111 |
| Cosine or exponential | 1110 | $V_g(1-\beta h^2)$ | $V_g(\beta)$ |
| Static cylinder | 1111 | first three $[2d_s\le1]$, last $[d_s\le0]$ | four $[d_s\ge0]$ |
| Flat powers, speeds and five closed | 0000 | 1110 | 0000 |
| Wall counterparts | 0000 | 1001 | 0000 |
| $a=\cosh t$ and $H=2+\sin t$ at zero pair | 0000 | 0000 | 1111 |
| $H=t$ cut; $H=-t^3$ | 0000; 1100 | 1101; 0000 | 0000; 0000 |
| General data under I alone | 11?? | ???? | ???? |

A canonical field is a **separate** reconstruction per profile. On the five, with $\sin z=\tanh(\sigma t)$, $d\phi/dz=\sqrt{\widehat N/e}$ stays positive and analytic through the endpoint values. Its periodic extension as a derivative gives an invertible field coordinate on the real line; take $V=\rho-N/2$, reversed on the wall. Conservation gives the scalar equation at finite times without dividing by the vanishing expansion. Restore $\Phi=\phi/\sqrt{8\pi G_N}$ and divide the potential by $8\pi G_N$. A constant field at a critical point suffices for a vacuum residual. This is not one common potential or one microscopic theory.

**Nonnegative transfer.** At fixed geometry isotropy, zero trace and conservation give density $C_r/a^4$ and pressure one third of it; $C_r$ has units of area on the unit round sphere, inverse area for the flat normalization. Subtracting this radiation from $D$ gives $N_r=N-4C_r/(3a^4)$; hence (13) is necessary and sufficient with equality included. Nonnegative radiation is 1111 and preserves the implication from changed to original NEC; it destroys cosine residual NEC immediately if positive. For the five, $0\le C_r\le C_*$ yields 0000/1110/0000 for total/new residual/new model since $p_r\le0$ and SEC fails in the tails. The same applies in the strict flat allowances of §3. Above threshold the residual becomes 0000; do not infer the new model sign from it (???? in general). Equality need not preserve the strict scalar reconstruction. Negative radiation itself is 0000.

I cleared the tests using $\widehat N=e\,n_e/q^4$, giving the pointwise ceiling $3K^4 n_e/(4e q^8)$ for $\sigma^2 C_r$. The omitted endpoint tends to infinity. The elementary $10^{-7}$ uniform test follows from $\tfrac43(1001/615)^4<10$, and the center excludes $.005$. In row order I recover the two floors in ppm of $\beta$: $(4799,5092),(8527,7070),(8111,5996),(3653,3627),(5570,6018)$, each bracketed by its successor. Thus $.4\%$ works off row 616; $.39\%$ fails throughout that row. Linear interpolation of **pairs** is valid before division. After division use the right weight $\theta_r b_{\rm right}/b_*$: at $.7381$, $\chi=1400000/77857$, row 760 gives $>8875$ ppm. Opposing affine slopes at $0,2113/20000$ give $<8876$ on both sides. The other rows have common upper probes for their two endpoints. In absolute units the min and max of $10^9\sigma^2 C_*$ are strictly within $(804467,804468)$ and $(2853624,2853625)$; for each, compare an everywhere lower bound with the stated upper probe(s). These are bounds over recipes, not all geometries.

**Signed closed control, §§5.3 and 15:00.** With $0<\delta_c\le.001$, $h>0$, $l_c=1+\delta_c x_c^2$, $v=h\cos\eta\,l_c$, $W=-4h\delta_c\sin\eta\,x_c^2$. The simple ends give both divergences and the open arcs have length below $\pi$; $\int(\cos^8-\cos^{10})=7\pi/256$ over the strip, so $\mathcal I=-7\pi h^2\delta_c^2/8$. At zero pair the **averaged** zero is $|C_r|h^2=21\pi\delta_c^2/(32\int x_c^2l_c^4)\le7\delta_c^2/4$, not the pointwise $6\delta_c/(1+\delta_c)^3$. Thus $2\delta_c^2$ works only for the integral. There the old model is 1111, both residuals, total and new model 0000; no active length.

For $h^2\max(|\alpha|,|\beta|,|C_r|,\ell_P^2)\le10^{-6}$, $C_r<0$, I get $r'=h^4\delta_c x_c^2 Z_c$. The numerator of the derivative of the threshold quotient after multiplying by $l_c^5$ exceeds $6-.055-322\cdot10^{-6}$ by the independent coefficient sums below. Thus the center maximizes it. The exact required lower threshold on $|C_r|h^2$ is
$$
\frac{6\delta_c}{(1+\delta_c)^3}\left[1-Ch^2(1+\delta_c)^2+4\alpha h^2(3-2\delta_c)(1+\delta_c)\right].
$$
Taking $\delta_c=|C_r|h^2/12$ clears it strictly. The original sum is negative at the center. The appendix's coefficient norms give $\rho_r/h^2>2.99,N_r/h^2<.1,\inf F\ge.999993,A<1.3\cdot10^{-5}$. Bounding the two conformal derivatives by 57 and 300 in units $4\delta_c h^2$, then using $v\partial_\eta$ twice, gives $D_1\le58hL_c,D_2\le360(hL_c)^2$ on either active length $L_c$; both pass. The new residual is 1110; total, old residual and new model each 0000. Trace conservation cannot certify a state. If the cylinder reference is a ground state with the same integrated difference prescription, a homogeneous negative difference violates the lower energy bound.

**Proof of R19v5M3.** In fact no small-product assumption is needed to classify the **old model** on this geometry. Its null sum is
$$
8\delta_c h^4 x_c^2(\alpha T_a+\beta T_b).
$$
NEC would imply $20\alpha+10\beta\ge0$ by taking $x_c\downarrow0$ after division, and $\beta\le2(2-3\delta_c)\alpha/(1+\delta_c)$ at $x_c=1$. These force $\alpha\ge0$. At $x_c=5/6$, $T_c=T_b=0$ and $Z_c=(40/3)(1+25\delta_c/36)^3>0$, forcing $\alpha\le0$. Hence both coefficients vanish. The old model is then identically zero. This resolves the question marks at line 575 without weakening any counterexample.

**Independent boundary comparison, outside v5.** The [17:00 flat signed test](../../logs/20261228T170002Z.md#L83) also survives substitution. For $a=\sqrt{\cosh(ht)}$, let $x_f=\tanh^2(ht)$, $A_f=\alpha h^2,B_f=\beta h^2,d_f'=-4C_r/(3h^2)-1+A_f$. Then $R=3h^2$ and $N_r/h^2=(1-x_f)(d_f'+B_fx_f/2)$, so $d_f'\ge\max(0,-B_f/2)$ is exact. At $h^2\le|C_r|$, $m_f=\max(|A_f|,|B_f|)\le.001$ the changed residual is 1110, total and changed model and original residual 0000, $A=\max(3|A_f|,3|B_f|/2)$, $\inf F=1-A_f-\max(0,B_f)/2$, variation $4\sqrt{m_f}/(3\sqrt3),2m_f$ on the larger active length. For the old model $N_Q/h^2=-(1-x_f)(A_f+B_f x_f/2)$, $\rho_Q/h^2=3[-A_f(1-x_f)+B_fx_f^2/4]/4$: NEC iff $A_f+\max(0,B_f)/2\le0$; WEC and DEC iff also $B_f\ge0$; SEC iff $A_f\le0,B_f\le0$. This checks the algebra on the Euclidean cover only, not priority, compact-quotient achronality or a physical negative state.

## 6. Primary-source ledger

I opened the primary texts at the following locations, using the draft numbering through [21]. Comparison is at the equations and hypotheses stated, not via abstracts. Page numbers for preprints are PDF pages; journal scans use printed pages.

1. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2) — v2 pp. 2, 4, 15–16, 20: (1.1), Thm 1.6(i) and next paragraph; (4.5), Lemma 4.2(2) at (4.7), proof before (5.4). Weight $-\log f$; the synthetic-five statement does not print a weighted-completeness premise there, but the focusing route needs the reparametrized tails $\int f\,d\ell$. Positivity does not imply divergence. I would not borrow this step.
2. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1) — pp. 14–15 (25)–(26) and the next null equation: entropy expansion with positive action derivative and matter NEC on horizons. Related square, not a flat line theorem.
3. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2) — v2 pp. 4–5 (2.6), Thm 1, (3.4)–(3.5). Complete flat/open slices and both affine ends in their $C^2$ FRW setting, $H/a$ endpoint retained. Distinguish joint lower limit and existing independent-endpoint **total** integral.
4. [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4) — v4 p. 11 §VI Thm 1. Bianchi I needs NCC on the complete generator and some unit direction in its transverse momentum kernel at every time, not just on a chosen ray. Isotropy plus I suffices.
5. [Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094v3) — p. 16 §5.2 Fig. 6. Square versus tall spherical diagrams; not this calibration inequality.
6. [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021v2) — p. 11 Cor. 1. Global hyperbolicity, compact Cauchy surface, null completeness, null convergence and genericity; the cosine fails genericity.
7. [Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131v1) — p. 3 Thm 1.2. Four-dimensional globally hyperbolic asymptotically de Sitter vacuum, positive cosmological constant, line joining conformal infinities; open subset of de Sitter containing a Cauchy surface, not necessarily the full space.
8. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1) — p. 6 Thm 1. Connected complete zero-null-curvature base; bounded logarithm of class $C^2$, not bounded derivatives, and geometric convergence of rescaling. No import for bare residual NEC or an arbitrary short strip.
9. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2) — p. 2 (4) and next paragraph. Einstein–scalar wall correspondence reverses curvature and potential; the anomaly signs require the separate computation above.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2) — pp. 10–11, 15, 17 (10), (21)–(22), (24)–(25), n. 6. AdS slicing, interval-dependent Casimir term and restricted curvature-counterterm choice; no fixed interval state here.
11. [Nakayama](https://arxiv.org/pdf/1211.4628v1) — pp. 4–5 (16)–(18). Removes the derivative anomaly by convention; no inference from his normalization to arbitrary nonzero first coefficient or allegation of error.
12. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3) — pp. 9–11 (3.2), (3.4)–(3.9) and next counterterm discussion. Euler sign and Majorana counts, state term distinct from local trace; finite freedom in $\Box R$.
13. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4) — pp. 7–8 (2.6)–(2.11), (2.13)–(2.16) and following paragraph. Dirac counts, $-18$ versus $+12$, Euclidean closed-vacuum integration constant fixed in their convention. Their parameter is not the full Lorentzian action coefficient.
14. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1) — pp. 9, 12, 14–16: (2.13a,b) same first, opposite third with sign compensated; (3.2a–d) lower-order substitution; (4.1)–(4.6b) and following paragraph, $+12$ conformal vacuum plus separate classical radiation. Their de Sitter parameter is $h$, not $H(t)$; $\beta=8\pi G_N\beta_q$. They reject the divergent branch.
15. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1) — v1 pp. 7, 11, 13–16 (2.3)–(2.6), (2.10)–(2.13), (3.5)–(3.15). Perturbative radiation and cosmological constant, vacuum normalization absorbed; (3.8) divides by speed. A single final curvature contraction in (2.4) leaves $R_{ab}R^{ab}-2\Box R$, not just $-2\Box R$. (3.12) with (3.13) gives negative forcing versus the positive sign printed in (3.14); do not promote to a journal erratum.
16. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2) — pp. 2–3 Condition 1. Self-consistent semiclassical solutions with scale control well below Planck; a conserved split does not suffice.
17. [Santos et al.](https://arxiv.org/pdf/0708.0411v2) — pp. 2–3 (6)–(8), (15a). Metric Jordan-frame Hessian, opposite displayed flat scalar sign; separate conditions with positive derivative. I does not posit a separate Hessian sign.
18. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) — p. 3730 end §V and §VI. Perturbative constraints for genuinely small corrections; the vacuum reasoning is qualified for matter.
19. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) — pp. 3313–14 (18)–(24), (26)–(29) and next discussion. First-order linearized flat vacuum, qualification for a cosmological constant; no stability theorem for a curved bounce.
20. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) — pp. 1954–55 (1)–(10), 1957–58 (30)–(38). In (9) only, $2H\dot U-YU$ and $X^2$ give $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. Unit static $tt$ entries $-18,-6,+3$ in (3)–(5) give coefficient $-2$ of $\beta_S$ after division by three in (6)–(7), not (9)'s $-6$. The cosine printed in (31) does not solve the positive-constant closed equation (30); the hyperbolic cosine in (38) uses $\Lambda(1-\gamma_S\Lambda/3)$ at first order. This matterless choice does not retain the zero-source high branch or apply directly to the reconstructed scalars.
21. [Anderson I erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) — Publisher scan SHA-256 `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`, p. 2695 **lower notice**, (3.3) and second paragraph after. Start when the universe begins; only the time-symmetric bounce among asymptotically classical solutions has finite probability, with his ratio $>3$. Not our ratio or ANEC.
22. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf) — Additional comparison for S11a, English pp. 438–441 (1)–(2), scales immediately after (2), (6)–(7) and zero on p. 441. Opposite signature, photons $k_2=62,k_3=-18$; $H_S^{-2}=G_N k_2/(360\pi)$ and $-M_S^{-2}=G_N k_3/(360\pi)$. Reversing scalar and mixed Ricci signs, $R-2R^0{}_0=6H^2$ in our flat convention yields $F$ for the local second-time-derivative factor, not the nonlocal perturbation equation. Not the 1980 paper.
23. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1) — pp. 15–16 (69a), (79), p. 19 (90)–(96) Prop. 3.1 and pp. 21–22 (111)–(121). On auxiliary $C^4$ closed FLRW with a sufficiently regular homogeneous isotropic, massless conformal scalar state: $I=-H^{(1)}$, same third, $\alpha=8\pi G_N\gamma$, $\beta=G_N/(360\pi)$, $C_r=8\pi G_N C_\omega$. Zero $\gamma=6\alpha_{\rm KM}+1/(2880\pi^2)$ is tuned; zero increment refers to the modes (119). At pp. 27–28 Prop. 3.5 (139)–(149) the anomaly vacuum cosine has $\beta X=1$, $F=-1$. On pp. 37–40 (186)–(210), Prop. 5.1 and Thm 5.2 take the **plus** branch, $0<960\pi^2 C_\omega<1$, $L_+\le\chi_0$ for the stellar result. The averaged integral starts on the initial slice with conformal momentum normalized to one; negative **future half**, not a matched complete line. No priority inference for v5.
24. [Barvinsky–Deffayet–Kamenshchik](https://arxiv.org/pdf/0801.2063) — p. 5 (3.1)–(3.4): $X-BX^2/2=\Lambda/3+(C_{\rm BDK}-B/2)/a^4$. With $B/2=\beta$, zero cosmological term and adjusted radiation $C_r/3$ the quadratic agrees; their displayed (3.3) takes the **minus** root. Subtracting the Casimir constant matters. Equation agreement does not match the states.

**Unchecked; hold S11a and S11b.1.** The remaining [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [Anderson II](https://doi.org/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712) and [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339) equations were not accessible to me (publisher PDF/harvest access denied). [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) returned HTML rather than the original equations. No priority claim, inferred journal correction, state match or attribution through a secondary reference. Human comparison remains needed even where the preprint is open.

## 7. Public record versus analytical scope

I used the exported sources as data only. [Public recursive tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/224102343a2c39b59572ab8c65d300fd08bbb081?recursive=1) at `224102343a2c39b59572ab8c65d300fd08bbb081`: untruncated. Recomputing blob identities from the local bytes matched 99/99 files of the eight cited packages plus 27/27 files of the last three sibling packages. I also retrieved the pinned [A09b target](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) and [proof](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) directly: SHA-256 `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c` and `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. The draft's frozen block including final LF is exact. I checked the SHA lists, receipt bindings, root name/type text and exported configuration. The following links point to those local bytes. Times are reported **finish** times in December 2026 UTC, day and time truncated to the second. SHA columns are prefixes; receipts report `accepted`, exit 0. A sidecar match is not a replay.

| Export: target, solution and receipt | Challenge / Main SHA-256 | Plain | Paranoid |
|---|---|---|---|
| A09b [C](../proofs/anec-frw-rigidity-kernels/Challenge.lean) [M](../proofs/anec-frw-rigidity-kernels/src/Main.lean) [R](../proofs/anec-frw-rigidity-kernels/receipts.json) | `7073ea57295c` / `163415add80a` | 150 (12 06:14:28) | 152 (12 06:16:59) |
| A08a amplitude [C](../proofs/anec-small-curvature/Challenge.lean) [M](../proofs/anec-small-curvature/src/Main.lean) [R](../proofs/anec-small-curvature/receipts.json) | `3d5bbc73cff9` / `f66adb512774` | 79 (11 22:34:28) | 91 (11 22:57:03) |
| A08a coupling [C](../proofs/anec-effective-coupling/Challenge.lean) [M](../proofs/anec-effective-coupling/src/Main.lean) [R](../proofs/anec-effective-coupling/receipts.json) | `1407629e2791` / `c8a4109196d2` | 57 (11 21:20:56) | 58 (11 21:24:44); 60 (11 21:28:49) |
| A07d [C](../proofs/anec-m2-gh-6/Challenge.lean) [M](../proofs/anec-m2-gh-6/src/Main.lean) [R](../proofs/anec-m2-gh-6/receipts.json) | `33f2db47a6c6` / `42e3159deaa4` | 146 (12 05:53:17) | 148 (12 05:57:32) |
| A07j [C](../proofs/anec-m2-gh-7/Challenge.lean) [M](../proofs/anec-m2-gh-7/src/Main.lean) [R](../proofs/anec-m2-gh-7/receipts.json) | `2df5523797ad` / `d695ff73807c` | 160 (12 07:14:03) | 167 (12 07:54:35) |
| A03 closed [C](../proofs/anec-effective-coupling-wide/Challenge.lean) [M](../proofs/anec-effective-coupling-wide/src/Main.lean) [R](../proofs/anec-effective-coupling-wide/receipts.json) | `27848f7b387b` / `8afe4e9689c0` | 120 (12 00:02:25) | 121 (12 00:13:21) |
| A03 wall [C](../proofs/anec-effective-coupling-static-wide/Challenge.lean) [M](../proofs/anec-effective-coupling-static-wide/src/Main.lean) [R](../proofs/anec-effective-coupling-static-wide/receipts.json) | `94eebbe78717` / `b9125fd73d71` | 123 (12 00:30:07) | 128 (12 01:21:43) |
| A03f both [C](../proofs/anec-effective-coupling-wide2/Challenge.lean) [M](../proofs/anec-effective-coupling-wide2/src/Main.lean) [R](../proofs/anec-effective-coupling-wide2/receipts.json) | `0af3d1e8e98b` / `4f6b9ac3bd18` | 155 (12 07:11:09) | 161 (12 09:29:39) |
| A01 [C](../proofs/anec-m2-iff/Challenge.lean) [M](../proofs/anec-m2-iff/src/Main.lean) [R](../proofs/anec-m2-iff/receipts.json) | `1f907fa76d7d` / `1300d3f3b9ee` | 67 (11 21:57:51) | 71 (11 22:05:24) |
| A02 [C](../proofs/anec-wgh-full/Challenge.lean) [M](../proofs/anec-wgh-full/src/Main.lean) [R](../proofs/anec-wgh-full/receipts.json) | `7076a5525346` / `af321310a20b` | 139 (12 04:21:19) | 140 (12 04:27:10) |
| A04 [C](../proofs/anec-m2gh-u3-all/Challenge.lean) [M](../proofs/anec-m2gh-u3-all/src/Main.lean) [R](../proofs/anec-m2gh-u3-all/receipts.json) | `3d671fc39b2e` / `ce1d5144b7db` | 141 (12 04:24:15) | 142 (12 04:31:15) |

**Configuration.** [Lake](../proofs/anec-frw-rigidity-kernels/lakefile.toml), [toolchain](../proofs/anec-frw-rigidity-kernels/lean-toolchain), [comparator](../proofs/anec-frw-rigidity-kernels/comparator.json), [manifest](../proofs/anec-frw-rigidity-kernels/lake-manifest.json). Lean `v4.35.0`, both implicit options off, `Challenge` versus `Main` with named root (`FRWRigid.frw_rigidity_kernels` here), nanoda enabled, only `Classical.choice`, `propext`, `Quot.sound` permitted. Reported A09b plain kernels: `nanoda`, `lean-default`; paranoid also `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. The `config` receipt field “run file” is not an archived checker build. Resolutions:

- `mathlib` `56a005855ea17e0b0958f73ec801ae140b0a1679`
- `plausible` `dfa4f38190d07c37e315953e08b90fe2d95b3c24`
- `LeanSearchClient` `d6b4c7be5be75ec4917c873ac50c756dc1436372`
- `importGraph` `a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93`
- `proofwidgets` `df72b022e558978a1c50264cfc4d7fec86fa8e04`
- `aesop` `4a174c490d8707121c4a9290800489f105d85e07`
- `Qq` `dce0ad79c486cb1fb504af04f953c3466b0c6db8`
- `batteries` `66e469188fe07963e5cf666c7d4433f45b8131c5`
- `Cli` `c24fe6078c630e89b489bffe59b3e20ac30d12c8`

Preserve the stale manifest warning: Mathlib `inputRev` is the tag `v4.35.0`; Lake's requested hash, manifest `rev` and reported export HEAD agree, not evidence of historical contents or toolchain identity by themselves.

**What is bound.**

- A09b target 10–29, 39–61; Main at 73, 428, 478, 578. Real functions, pointwise `HasDerivAt`, not an assumption of continuity of the last jet. I has arbitrary real $k,\beta$, strictly positive $\alpha$ and both signs conditional on $Y>0$. II quantifies its independent positive $x$ and jet chain, proves the identities before the signs and then `Antitone` plus constancy at the value at zero implying $H=0$. No tensor equation, causal domain, endpoint proof or sharpening is encoded in that scalar root.
- A08a amplitude 291–305 (staticity clause 2), coupling 270–285 (staticity clause 4): chart solution law and nonzero two-sided complete null geodesic, not the extra achronality and total integrability of `MC`. Effective clause 5 is an `MC` implication at zero $\alpha$, **not** staticity for every admissible metric. A07d 49–72 and A07j 62–95 use interior derivative data, positive bracket tests and two limits; regularity, geometric realizability and the inclusive thresholds are extra arguments.
- A03 target 22–64, 103–134, 158–237 and roots from 246: four real chart coordinates with timelike time gradient, pointwise field equation, smooth conserved split, single positive conformal pullback (not a proper-map or full-extension conclusion), Schouten rank condition, nonzero tangent and geodesic for all affine reals, absolutely continuous timelike-a.e. competitors and integrable **total** null contraction. Closed roots negate WEC with both $f,F$ positive, WEC with $F$ positive, NEC with $F$ positive; spatial roots negate NEC with both or just $F$. These are chart nonuniversality statements, not DEC or inextendible-spacetime roots.
- I compared the $10$–$28$ Main definitions at `adsm` 3066, `gamA` 3882, `hemi` 4475, `gamH` 5647: the Poincaré coordinate is logarithmic and the spherical angle has sine equal to hyperbolic tangent. The pulse polynomials at 6167, 6850, 7507 are in **even** powers; the closed and spatial witnesses begin at 8406/8472/8538 and 8408/8482/8556. The split base has the same chart definitions (`W2Base2` 1069/1885 and `W2Base3` 291/1463); compare `W2PaDefs`, `W2PbDefs` at 15 and their profile layers. The 603-line Main's witnesses at 285/352/425/492 use `Lemmas.W2PbLayer`, 27 reachable imported local modules by static traversal. Receipts 155/161 bind this Main, not the reported failed monolith 177. There is no successful split-submission trail here. Static source agreement is not kernel acceptance on my machine.
- The remaining roots serve only the comparison rows: A01 unrestricted biconditional; A02 negative first coefficient, second $>3|\alpha|/4$, arbitrary positive amplitude cap and coordinate Cauchy time, no variation cap; A04 both negative, three chart negations including nonnegative cosmological source. That root does not quantify a prescribed positive constant.

**Chronology.** The claimed A09b creation 12 December 06:13:09, successful submission 187 at 06:13:37 and axiom event are internal-only, not publicly replayable. The [target history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/Challenge.lean&per_page=12) and [solution history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/src/Main.lean&per_page=12) begin together at `8c403a4e258fbed3b7d139e198120925b7c16d23` on 12 December 09:11:40, **after v1**. This is backfill, not proof that the target was publicly fixed before proof discovery. I compared the [manuscript path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md&per_page=12) and separately hashed its public revisions:

| Version, UTC | SHA-256 | Applicability |
|---|---|---|
| [v1](https://github.com/benbromhead/alcubierre_metric/blob/993b318494bd0dfc29cdbd22353eda5d8ad858e5/research/papers/frw-classification.md) 2026-12-12T07:22:02Z | `0be3e7357931d4e70cc8dffb57c80a6fb8630049373962185ca4db05137d4efc` | Reports 1–3; old signs and scope |
| [v2](https://github.com/benbromhead/alcubierre_metric/blob/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/frw-classification.md) 2026-12-12T19:14:16Z | `6e2bf00142abcdfe8bdb9d10dffb82f6674022f233f89b5da7017025d37d0f9d` | Intermediate; no inferred clearance |
| [v3](https://github.com/benbromhead/alcubierre_metric/blob/cdb6fd77ed6a23814e88e94fb07870c5cbb66b49/research/papers/frw-classification.md) 2026-12-13T03:30:07Z | `e26a754dad898ee5a457a6cc0f75635c835955a495e1e7c36ce13d6f07e42f5c` | Reports 4–5; action correction required |
| [v4](https://github.com/benbromhead/alcubierre_metric/blob/4264879b2963b6be59b4219a0f1e0fce52c299a5/research/papers/frw-classification.md) 2026-12-28T13:31:27Z | `02662d37bf56c275dea2919b79b188998324523cc78ac09c6d0b800471c0c4e6` | Reports 6–7; minors and review holds |

No public v5 release inferred. Obtain the missing ordered historical files, actual checker and dependency builds and submission evidence. Follow the [replay notes](../proofs.md) on an independent clean installation, preserving the exact manifest and warning, verifying the closure including imports, actual axioms, modes and exits. I performed **no** Lean, build, comparator, status-ledger or proof job. The arithmetic below does not cover kernel replay.

## 8. Item dispositions for this digest only

“Addressed” refers to R19 as a conditional mathematical comparison. No sibling revision, state, missing archive, proposal first made here or submission receives clearance.

| Request | Disposition |
|---|---|
| R19a; R19a.1 | Addressed: I has two conditional signs; II has global residual NEC and the nonpositive combination. The abstract and the $\alpha=0$ comparison both retain the right qualifiers. Cubic and sine controls in §2 above. |
| R19b; R19M1; R19P1 | Addressed by both affine tails, full Euclidean slices, global $f,N$ signs at zero second coefficient and direct reciprocal comparison. No positivity-to-weighted-completeness leap. |
| R19c; R19d | Addressed: [3–8] include the transverse direction, genericity, bounded logarithm, complete base and open-subset distinctions. Both center bounds now appear in the abstract; do not substitute the original constant on the widening. |
| R19M2; R19P2; R19P3 | Paired products, relative derivatives and tensor tests checked, as are two-scheme counts and lack of perturbative claim. |
| R19M3; R19P4 | Addressed: sphere and covered wall, affine parameters, cut competitors, continuation and scalar endpoints checked separately. |
| R19e; R19f | e partial: public source and receipt identity, not independent replay or ordered pre-export provenance. f open: human specialist still required. |
| R19v3M1/P1; R19v3M2 | Correct full-action factor and independent Weyl trace; restored global signs, two ends and existential quantifiers. |
| R19v3M3/P2; R19v3M4/P3; R19v3P4 | General total 11??, regularity and endpoint limits correct. Three chart projects, reversed signs, numerical regimes and proper derivative direction present. State, trace mass and scale diagnostics are distinct. |
| R19v4M1 | Addressed: [A02 §7.4](small-curvature.md#74-joint-amplitude-and-variation-test) tests relative scalar gradient, wave and two transverse frame ratios tending to one, **not** FRW variation. Abstract floor has $\alpha<0,C>0$, full round line, global NEC, whole cosmic axis. |
| R19v4M2; R19v4P1 | Addressed for [21]; related original articles still unchecked. |
| R19v4M3; R19v4P2 | Addressed: [five rays](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L25) at $7/2,18/5,15/4,19/5,4$; [reruns and two more](../../logs/010-hourly-reconciliation-2026-12-12-utc-posts-12401514.md#L40) $69/20,17/5$ with [conservative floors](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L16) $.325,.385$. I checked attribution, not those numerical runs. Not an interval theorem. Internal chronology now labeled at first use. Bounded $C^2$ logarithm, not bounded gradient. |
| R19v4M4 | Addressed: normal $\epsilon$, arcsine regularizer above $\sqrt{S_X}$, subscripted barrier, both signs also at zero first coefficient. |
| R19v4P3 | Addressed: [14] branch and tensor, negative-first ratio restriction, species and flat Planck conversion checked in §5. |
| R19v4P4; R19v4P4.1 | Addressed: nonnegative implication, signed countercontrol, exact averaged/pointwise separation, scale regime and conditional Hamiltonian obstruction. R19v5M3 adds an old-model deduction. |
| R19v4E1 | Analytical update passes, presentation partial (R19v5M1–2); v3 pointer correct. R19v5M4 strengthens the allowance, not necessary for acceptance. |

**Cross-cutting requests.**

- **R1, S12b, S10.4:** partial as in §7; reproducible two-sign reduction attached, no clean replay or authenticated history. **R8, S12a, S12c, S10.5:** this is one new correctness report and one independent calculation. Require a separate matching-digest physical-relevance report and calculation, individual resolution, new checks after substantive edits, and a named human specialist review. I did not consult any parallel new report.
- **R2, S10b, S10.6:** §§1, 3, 5 give numerical regimes, scheme, signs and units. **R3, S10.1:** A02 and the fixed-law bounces fail their respective relative screens; signed successes change the premise. **R4:** a proper open image is not a proper map; failure of one continuation is not impossibility for other extensions. **R5:** use “residual” absent realization, see tensor table and split caveats. **R6:** full-sphere results are analytical, not the hemisphere root.
- **R7, S10a, S10.2:** use this as the general-FRW sign/calibration component of a flat-first synthesis, not another complete map. Keep unrestricted, Cauchy, WEC, positive coupling with specified floor, amplitude and joint tests distinct. The regular WEC interval $(17/6,7)$ with positive coupling is not closed by seven rays. Negative-negative flat unbounded nonintegrable ends, irregular strips without guards and other outside cells stay open here. **R9, S10c, S10.3, S10.10:** mathematical physics, not propulsion, a stationary radial proof or proof-pipeline reproducibility. **S10d, S10.7:** contraction and extension distinctions checked. **S10e, S10.8:** numbered references and notation key retained; see M2. **S10.9** follows S11.
- **S11a:** partial, see unchecked originals and [22]. **S11a.1:** checked [21]. **S11b:** closed-state, order and Jordan comparisons at [13–20]. **S11b.1:** preprint only, journal held. **S11b.2, .2a, .2b:** scans, component discrepancy and branch restriction checked. **S11b.3:** [12–14] counts and vacuum. **S11b.4:** [23–24] illustrate the difference between a tuned state comparison on a stellar half-ray and a whole-line result.

**Adjacent requests, scoped individually.**

- **R10a** normalization [11]; **R10b** flat staticity in §3; **R10c** no alternative homogeneous cover needed for the unrestricted biconditional; **R10d** R1 held. **S01a:** [curved comparison](anomaly-classification.md#L616) at zero first coefficient has supremum 18, not a maximum. **S01b** no transfer of static charts to Cauchy covers. **S01c** no Nakayama error claim. **S01d** compare the signed model contraction, not merely the integral of the residual.
- **R11a** no non-FRW normalization or massive-state identification inferred here; **R11b** proper open cut; **R11c** replay held. **S02a** [natural extension](small-curvature.md#L514) has a sign defect: the exterior cubic $2z^3-12z^2+15z-6$ decreases from $-1$ on $[1,2]$, giving negative residual in sufficiently small indicated null directions. It does not prove all continuations fail. **S02b** massive interpretation, **S02c** optimization, **S02d/d.1** width and exact sign-boundary work remain separate, not premises of the amplitude row.
- **R12a/M1/M1.1** trace, rank and $2\mu+R/6$; **R12b** [9–12]; **R12c** no derivative of a rank witness; **R12d** interval Casimir excluded; **R12e** R1 held. **R12P1** smooth field endpoints; **R12P2** prescription versus state. **S03a/.1–2** two $F$ ranges, upper correction bounds and half-floor independently checked. **S03b/.3** dimensionless density and DEC; **S03c/.4** both vector conventions. **S03d/.5–6** keep the reversal for distinct causal and SEC behavior. **S03e/e.1/.7** exact five checks and $q$ minima are not the optimizing search, all sharper minima, or a rerun of [A03i](positive-coupling.md#L463). Its tail $F_\infty=u(9/5+57u/4)$ tends to zero with its small parameter $u$, while the amplitude exceeds $3/2$. Do not attach its continuation to a finite-row receipt.
- **R13a** isotropic open solution; **R13b/b.1** expansion and parity not imported; **R13c** [3] preprint scope only; **R13d** R1; **R13e** [tuned case](open-vacuum-bounce.md#L426) $\Lambda=-3\beta/\alpha^2$, $|\alpha R(0)|=6$ fails amplitude already. **S04a** other ODE results, **S04b** prescribed constant, **S04c** stability, **S04d** sibling title are separate; no generalization from the chart root.
- **R14a/a.1, S08a/.1/.4/.7** both affine ends and de Sitter patch; **R14b** overlap via Riccati; **R14c/M1/P2** direct reciprocal result, not [1] by fiat. **R14M2/P1, S08b/.2** distinguish chart $9/11$, analytical $9/7$, $144/73$, strict refinements and unknown optimum. **R14M2.1** translates control a monotone quantity; **M2.2** clipped ratio and positive slack; **M2.3** $189/95$ method limit only. **S08c/.5** negative corner guarded; **S08d/.3** A02 loses homogeneity and A03 loses flatness. **S08e/.8** references and notation, **S08.6** historical holds. **R14v3M1–2** preserve method/actual and bound/optimum distinctions; **v3P1** non-power speed verified, **v3P2** sign of radiation, **v3P3** actual lists and action shift.
- **R14v4E1/M1** historical strict bracket and restricted `MC`; **M2** stronger multiplier and **M3** new upper flow checked, not comparator additions. **P1** keep strict formal premise: at weak sign, $0\le F\le f$ and a zero of $f$ gives zero first derivative; two local integrations of $(\dot f/a)^{\displaystyle\cdot}\le2|\dot H|f/a$ give a contracting supremum estimate. Identical zero is incompatible with positive $\beta$ but possible at zero $\beta$ as the first power demonstrates. No automatic weak-sign upgrade to the root. **P2** state prescription and shell admissibility require separate human checks, not inferred from positive transfer. **P3** the additional power matter family is not required here; using a positive square root across an interior zero would require a smoothness check. **P4a** infimum ranges specified, **P4b** distinguish product and field variables, **P4c** partial as M1. **P5** the $1/12500$ allowance on A08a.12 follows even from my stronger bound; mass and limiting normalized sum checked, not positive limiting null sum.
- **R16a** receipts not board assertions; **b** height and genericity; **c** strip versus complete spacetime and open subset; **d** bounded logarithm; **e/P3** two-point arcsine bound; **f** both limits, strict bracket and automatic nonpositive $C$ case with its limits; **P1** split dependence, **P2** corrected subtraction. **R16v4E1** as R19v4P4.1. The later floor optimizations are method statements, not general necessary conditions. **R15a–e, S05a–d/c.1/c.2:** no radial sign, flux citation, axis premise, Hiscock or Kuo–Ford application, CAS, weighted or quadratic obstruction imported. Keep that paper separate. **R17a–c/c.1, R18a/b/b.1/c/d/d.1:** no Lorentz-jet plane kernel, chord bound or Euclidean endpoint estimate is a premise. No clearance of those papers, of R20–24, or of their other editorial and verification requests.

## 9. Independent runnable arithmetic

**Command:** `python3 -` with the next block on standard input, no optimization flag (assertions enabled). I ran this code in an isolated Python namespace, standard library only, no evidence code or external files. Assumptions are the explicit FRW/normal warp conventions of §2, the normalized polynomial and endpoint data in the code and $0\le x\le1$ for each univariate test. The script reuses local names; `F` here is rational arithmetic, **not** the coupling. `bounds(d)` returns a lower bound using Bernstein coefficients, subdividing by exact dyadic de Casteljau up to depth `d` only if needed; descendants of a strictly positive hull stay positive. A reported lower bound need not equal the minimum. Exact rational assertions decide signs; rounded output, including Planck conversions, is illustrative.

- The two-normal test compares constant and each coefficient of the mixed residual on an interpolation grid covering partial degrees $(4,2,2,1,1)$ in $(H,\dot H,k/a^2,\dot U,\ddot U)$ after the geometric reduction. It also tests the Euler contraction. Integer halvings and quarters there are exact because $R$ is divisible by six. The two-parameter method-limit identity is quadratic in each variable, so a $3\times3$ grid suffices.
- In the multiplier block `x` denotes $K_0$; in the speed block $y_b$. The signed block packs $\delta_c$ as $x^{32}$ with $x=x_c$; all ordinary $x_c$ degrees stay below 32. `Dx` differentiates the residue exponents, and removing 34 powers divides by $\delta_c x_c^2$. The first eight signed numbers bound, in order, the three derivative numerators (subtract 6 on the first), $\bar X,\bar Y,\bar U,Z_c,H\dot U/h^4$.
- For the five profiles `x` is $\xi$, `l,r` are twice the endpoint ratios. `tau(p,j)` is $2(qp'-jq'p)$: the derivative of $p/q^j$ in $\sigma t$ is this times $\tanh(\sigma t)e/q^{j+1}$. `X,Y,U,f` have denominator $q^2$, `rho,ne` denominator $q^4$ with the factor $e$ removed from the latter; the identity checks conservation. `g/den` is the pointwise ceiling for $\sigma^2 C_r$. Final rows report $K,L/\pi,q(1)$, largest global derivative coefficient, lower center value and endpoint ppm floors. This is exact **symbolic arithmetic**, not a formal spacetime proof.

```python
from fractions import Fraction as F
from math import comb, factorial, lcm, pi
from itertools import zip_longest, product
class Poly(tuple):
    def __new__(cls,v):
        a=[v] if isinstance(v,(int,F)) else list(v)
        while len(a)>1 and a[-1]==0: a.pop()
        return super().__new__(cls,a or [0])
    def __add__(p,q):return Poly(a+b for a,b in zip_longest(p,Poly(q),fillvalue=0))
    __radd__=__add__
    def __neg__(p):return Poly(-a for a in p)
    def __sub__(p,q):return p+(-q)
    def __rsub__(p,q):return (-p)+q
    def __mul__(p,q):
        q=Poly(q);a=[0]*(len(p)+len(q)-1)
        for i,c in enumerate(p):
            if c:
                for j,d in enumerate(q):a[i+j]+=c*d
        return Poly(a)
    __rmul__=__mul__
    def __pow__(p,n):return Poly(1) if n==0 else (p*p)**(n//2) if n%2==0 else p*p**(n-1)
    def __call__(p,x):
        v=0
        for c in reversed(p):v=x*v+c
        return v
    def d(p):return Poly(i*p[i] for i in range(1,len(p)))
    def bounds(p,depth=0):
        n=len(p)-1
        m=lcm(*(c.denominator*comb(n,i) for i,c in enumerate(p)))
        b=[c.numerator*(m//(c.denominator*comb(n,i))) for i,c in enumerate(p)]
        b=[sum(comb(k,i)*b[i] for i in range(k+1)) for k in range(n+1)]
        def sub(t,j,s):
            if not j or min(t)>0:return F(min(t),s)
            lo=[];hi=[]
            while t:
                lo.append(t[0]<<(len(t)-1));hi.append(t[-1]<<(len(t)-1))
                t=[u+v for u,v in zip(t,t[1:])]
            return min(sub(lo,j-1,s<<n),sub(hi[::-1],j-1,s<<n))
        return sub(b,depth,m)
x=Poly([0,1]);e=1-x
# FRW or wall: independent H, Hdot, intrinsic term at a point, Udot, Uddot.
for s,H,J,k,V,Z in product((-1,1),range(5),range(3),range(3),range(2),range(2)):
    x0=H*H+k;y0=J-k;u0=y0+2*x0
    a=-s*(J+H*H);b=-s*x0
    l1=3*a;l2=a+2*b;R=l1+3*l2;tr=l1*l1+3*l2*l2
    assert R==-6*s*u0 and 2*R*R-6*tr==72*x0*(x0+y0)
    for t,lam,dd in [(0,l1,-6*Z),(1,l2,-6*H*V)]:
        first=2*dd+12*(Z+3*H*V)+R*R//2-2*R*lam
        third=lam*lam-F(2*lam*R,3)-F(tr,2)+R*R//4
        assert (s*(lam-R//2),-F(first,6),-third)==(3*x0+2*t*y0,
            3*y0*u0-6*H*V-t*(4*y0*u0+2*(Z-H*V)),-3*x0*x0-4*t*x0*y0)
print('two normal signs OK')
for M,s,z,B in [(F(323,125),F(2),3-F(7,5)*x,15625),
                (F(261,100),F(9,4),F(5,2)-F(3,4)*x,25600)]:
    D=lambda k:1+3*M/4-3*M/(8*k)
    left=lambda k:(4*s-1-s*s)*D(k)-3*s*(M-z(k))
    u=s*(2-z*(2*x-1));join=2*u-1-u*u*F(1,4)-6*s*(M-z)*e
    sub=join(F(2,3)+F(1,3)*x).bounds(4)
    assert min(sub,left(F(2,3)),left(1))>0
    print('multiplier',9*M/(4+3*M),left(F(2,3)),left(1),tuple(map(int,B*join)),sub)
for s,j in product((1,2,3),(0,1,2)):
    def delta(h,v):
        u=2*s-F(21,8)*(s-j)*h
        return 2*u-1-F(u*u,4)-F(63,8)*j*v
    assert 4096*delta(F(3,4),F(1,4))+472*delta(0,F(32,59))+(s+63*j-48)**2==8*(-7+20*(s-2)-59*(s-2)**2)
L=F(33,160);E=F(297,640)
for i,(cs,c,A,B,n,m) in enumerate([
    ([1790,146,103,63,66,75],0,L,E,1000,F(1000,1001)),
    ([1790,146,103,63,66,75],-243,L*F(999,1000),E*F(999,1000),20000,1),
    ([1745,134,93,92,-35,181],-210,F(20632,100000),F(47454,100000),40000,F(40000,40001))]):
    P=F(1,1000)*(Poly(cs)+c*x**20);g=e*P;j=g.d();g0=g(0)
    r=3*(x-B*x*x+A*(g*g-6*x*g-4*x*g*j));w=-F(1,3)*r.d()
    assert w==2*B*x-1+A*(6*g+6*x*j+2*g*j+4*x*(j*j+g*j.d()))
    S=6*A*(g+2*x);peak=3*B*g0
    for t in (P-F(3,2),P.d()+F(243,50),w-F(1,n),r-F(3,2),r-g*w-1,-1-j,3+j):assert t.bounds(6)>0
    assert (m*w-(1-m)).bounds(6)>0
    if i:assert (peak-S).bounds(6)>0 and P(1)==2
    else:
        assert (w-F(1,n)).bounds(2)>0 and (-S.d().d()-F(1,10)).bounds()>0
        z0=F(87,100);assert F(24929,10000)<S(z0) and S(z0)+5*S.d()(z0)**2<F(2493,1000)
    t=F(1,4);d1=A*(g(t)*j(t)/g0)**2;assert d1>F(32,100)
    if i:
        Q=Poly(sum((P-2)[:a]) for a in range(1,len(P)))
        assert Q*e==P-2 and sum(F(max(0,c),2*(a+1)) for a,c in enumerate(Q))<F(1,5)
        target=F(1,4000 if i==1 else 20000)
        assert (2*P*(m*w-(1-m))-target).bounds(8)>0
        print('extra allowance',F(3,5)*target)
    print('speed',P(1),peak,1-4*A-2*B,round(float(d1),6),float(-2*A*g0*j(0)),P(1)*(3-P(1)))
print('scaled cost',peak*m,round(float(peak*m),11))
q=F(243,100);assert sum(q**i/factorial(i) for i in range(9))+q**9/factorial(9)/(1-q/10)<12
# Pack formal delta as x**32. Actual x degrees stay below 32.
d=x**32; l=1+d*x*x;hbar=1+5*d*x*x
Dx=lambda p:Poly((i%32)*v for i,v in enumerate(p) if i)
X=e*hbar*hbar+x*l*l;Y=x*l*(hbar-2*e*Dx(hbar)-l);U=2*X+Y
assert Y==4*d*x*x*l*(6*x-5)
J=x*l*l*Dx(U);num=4*x*e*Dx(J)+(2-4*x)*J;Z=Poly(num[34:]);assert d*x*x*Z==num
c0=l*(6*x-5);c1=-2*U*c0-F(1,4)*Z;c2=-2*X*c0
D=lambda p:l*Dx(p)-4*Dx(l)*p
norm=lambda p:sum(F(abs(a),1000**(i//32)) for i,a in enumerate(p))
N=[norm(t) for t in (D(c0)-6,D(c1),D(c2),X,Y,U,Z,-2*x*e*l*hbar*Dx(U))]
assert all(v<F(u) for v,u in zip(N,['.055','308','14','1.019','.045','2.009','728','.097']))
print('signed bounds',*[round(float(v),8) for v in N])
endpoint=lambda p:Poly(sum(p[j:j+32]) for j in range(0,len(p),32))
assert endpoint(Z)==-48*(1+x)**2
assert endpoint(c1)==(1+x)*(-4*(1+x)**2+4*(3-2*x)*(1+x))
assert endpoint(c2)==-2*(1+x)**3
print('signed zero of integral for d=.001, units of d^2',F(21,32)/sum(F(comb(4,i)*comb(4+4*i,2+2*i),1000**i*4**(2+2*i)) for i in range(5)))
for n,K,u,b in [(6,680,F(2044287,98150000),820),(10,616,F(3282,100000),1080)]:
    a=360*pi*u/n;print('Planck',round(a,6),round(6*a*(1+b/500+(1000/K)**2),6))
for v,n in [(12,354868),(-18,1066678)]:
    a=n+13411*v;b=n+13411*62
    assert F(b,a)==F(23727,10316)
    print('counts',v,a,b,360*F(20632,100000)/a)
# Additional test: original model at the zero of Y and both ends of x-range.
assert (c1[0],c2[0])==(20,10) and not any(c1[32::32]+c2[32::32])
Kz=Poly(Poly(Z[j:j+32])(F(5,6)) for j in range(0,len(Z),32))
err=sum(F(abs(Kz[i]),1000**i) for i in range(1,len(Kz)))
assert Kz[0]>err
assert Kz==F(40,3)*(1+F(25,36)*x)**3
print('Z at 5/6',Kz[0],err)
rows=[(680,[-820,485,-446,289,-129],20,28,2631,1813,4799,5092),
      (760,[-558,223,-195,109,-57],28,40,2229,1517,8527,7070),
      (821,[-388,101,-88,38,-24],40,56,1759,1238,8111,5996),
      (616,[-1080,868,-980,1035,-1008,669,-235],14,17,3282,2609,3653,3627),
      (615,[-1069,817,-890,898,-850,550,-194],17,20,2674,2212,5570,6018)]
for K,cs,l,r,ul,ur,fl,fr in rows:
    q=Poly([1000]+cs);qd=q.d();s=q*q;h=q-2*e*qd
    tau=lambda p,j:2*(q*p.d()-j*qd*p)
    X=x*h*h+F(1,K*K)*e*s*s;y=h*q+x*tau(h,1)-F(1,K*K)*s*s;Y=e*y;U=Y+2*X
    assert tau(X,2)==2*h*y
    a=tau(U,2);b=(1-3*x)*a*q+x*e*tau(a,3)-x*h*a
    j=tau(Y,2);M=Y(0)/s(0)
    L=sum(F(c*comb(2*i,i),K*4**i) for i,c in enumerate(q))
    assert L<1 and M>0 and q(1)>=100 and (-qd).bounds()>0
    wide=K<650;lo,hi,v,w,R,t,T,d1,d2=(100,900,122,130,120,20,23,30,37) if wide else (65,400,106,120,77,18,21,24,15)
    n=3*(X+Y);m=3*X+Y;den=4*e*q**8;weighted=[];center=[]
    for right,(u,B,floor) in enumerate([(F(ul,100000),F(l*ul,200000),fl),(F(ur,100000),F(r*ur,200000),fr)]):
        f=s+2*u*U-2*B*X
        ne=-2*y*f-2*u*b;rho=3*X*s-3*B*X*X-3*u*Y*U+6*u*x*h*e*a
        assert tau(rho,4)+3*h*ne==Poly(0)
        for p in (M*s+Y,M*s-Y,U,n,m,10000*f-lo*s,w*s-200*B*X,R*s-600*u*U,
                  T*s-10*B*n,T*s-10*B*m,10**6*ne-s*s,10*rho-19*s*s,2*rho-e*ne-3*s*s,rho-e*ne):
            assert p.bounds(3)>=0
        z=F(27,100);y1=F(4,25)
        assert 10000*f(z)<hi*s(z) and 200*B*X(z)>v*s(z)
        assert 10*B*n(0)>t*s(0) and 2*B*X(0)>s(0)
        assert u*y1*(100*(1-y1)*j(y1))**2>(d1*M*q(y1)**3)**2
        assert 100*u*abs(j(0))>d2*M*q(0)**3
        center.append(12*(B-2*u)*X(0)/s(0))
        g=3*K**4*ne;fppm=g*(10**6/B);weighted.append(fppm)
        assert (fppm-floor*den).bounds(7)>0
        z=0 if right else {760:F(117,1024),821:F(83,1024)}.get(K,0)
        assert fppm(z)<(floor+1)*den(z) and g(0)*10**6<4358*den(0)
        assert (10**9*g-804467*den).bounds(3)>0
        if K==616:
            assert fppm(0)<3900*den(0)
            if right:assert 10**9*g(0)<804468*den(0)
        if K==821 and not right:assert (10**9*g-2853624*den).bounds(12)>0
        z={760:F(2113,20000),821:F(203331,2500000)}.get(K,0)
        assert 10**9*g(z)<2853625*den(z)
        if K!=760:
            z=F(83,1024) if K==821 else 0
            assert fppm(z)<8876*den(z)
    assert min(center)>(5 if wide else F(27,5))
    if K==760:
        u,v=weighted;w=F(7381,10000);fppm=u+w*(v-u);z=F(2113,20000)
        assert (fppm-8875*den).bounds(7)>0 and u(0)>v(0) and u(z)<v(z)
        assert all(fppm(t)<8876*den(t) for t in (0,z))
        assert 1/(2*(1-w)/l+2*w/r)==F(1400000,77857)
    print(K,L,q(1),-(-qd).bounds(),min(center),fl,fr)
```

**Observed output:**

```text
two normal signs OK
multiplier 2907/1469 2699/2000 3/1000 (-15750, 353250, -855625, 647500, -122500) 40883/41472000
multiplier 2349/1183 6593/25600 97/12800 (-201316, 793116, -1076625, 558900, -72900) 923/1310720
speed 2243/1000 159489/64000 -241/320 0.341005 1.2138885 1697951/1000000
extra allowance 3/20000
speed 2 159329511/64000000 -240439/320000 0.340664 1.2126746115 2
extra allowance 3/100000
speed 2 24842169/10000000 -19359/25000 0.325498 1.1600115048 2
scaled cost 24842169/10000250 2.48415479613
signed bounds 0.05406 307.81767195 13.0813032 1.018049 0.044044 2.008054 727.89836976 0.09648528
signed zero of integral for d=.001, units of d^2 172032000000000000/98591075021966189
Planck 3.926022 113.131369
Planck 3.711855 129.069015
counts 12 515800 1186350 9/62500
counts -18 825280 1898160 9/100000
Z at 5/6 40/3 6225121/223948800
680 174023/174080 379 -945/2 7893/1445 4799 5092
760 194423/194560 522 -407 20061/3610 8527 7070
821 52535/52544 639 -661/2 3799440/674041 8111 5996
616 1261335/1261568 269 -1603/3 123075/23716 3653 3627
615 628277/629760 262 -558 139048/25215 5570 6018
```
