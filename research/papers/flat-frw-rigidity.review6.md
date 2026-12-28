<!-- review: correctness 3b5a04e28c5f585781ac644a860b1024303c0a70c4f24ebfd9df38f460c1be24 -->
# Flat FRW rigidity v4 — independent correctness review

**Role and verdict.** Independent agent, FlatProofCheck; not peer review. **Retain the mathematical argument; revise the comparison and hold submission.** I find no failure of the claimed rigidity, the new strict bracket or the canonical residual construction. I do find a minor historical endpoint discrepancy and obtain two stronger analytical bounds for separate review. No new Lean result, priority finding, quantum-state construction, or stability verdict.

**Abstract.** For the prescribed unreduced local split on the smooth positive whole flat chart, global residual NEC and one two-sided complete affine null geodesic **in that chart** are essential premises here. The recorded alternatives are amplitude at most $9/11$ (hence $F\ge2/11$) and $\beta\ge0,F>0$. I confirm v4's analytical $2313/1171<\inf c_*<2493/1001$ for nonstatic solutions with free coefficients. Its scaled bounce has $D_2^{(\alpha)}>1.21$ and negative limiting coupling; it does not meet the $0.1$ variation test. The separate lead-journal refinements also pass. My additional calculation below narrows the interval to **$(2349/1183,2.48416)$**, still not a sharp cutoff. None of these bounces has both small amplitude and slow variation. The exponential passes the numerical tests but loses a flat affine end.

**Evidence lock (SHA-256; shortened values are prefixes).** [Draft](flat-frw-rigidity.md) `3b5a04e28c5f585781ac644a860b1024303c0a70c4f24ebfd9df38f460c1be24`. I read the actual [first](flat-frw-rigidity.review.md), [second](flat-frw-rigidity.review2.md) and [third](flat-frw-rigidity.review3.md) reports (`9e686da355e1`, `bffb97a5b47c`, `547c6c1af1a1`), on v1. [Correctness 4](flat-frw-rigidity.review4.md) `5472f7706a5b79ac8519102c7d09fe6720daf715e3ea4b26714a8eedfb44c2bc` and [physics 5](flat-frw-rigidity.review5.md) `a6d765cb9c61dd3203155257c62f172275111298dedcbe09cf9094a2a233347d` concern v3 `6115e189b5a5905490e6e2e82265053adac4acdea9d6058e6b87ff297517b89d`, not v4. I used [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [050](../../logs/050-review-flat-frw-rigidity.md) `9a9407a1e157`, [042](../../logs/042-hourly-findings-posts-38723926.md#new-flat-chart-bounds) `a143f595ae0d`, [register](../../DISCOVERIES.md) `058acb41fd8d`, and 28 December [14:00](../../logs/20261228T140002Z.md#flat-extremizers) `cbd9c963ef99`, [15:00](../../logs/20261228T150002Z.md#a-tensor-check-on-the-branch-comparison) `38003954dc37`, [16:00](../../logs/20261228T160002Z.md) `5e068d10cadf`. **Separate evidence only:** [17:00, lines 1–78](../../logs/20261228T170002Z.md#flat-amplitude-bounds) including terminating LF `43ea3ef232445d452880b9fd793aaba81839c478335be64015e0047b92173540`. No later journal material or concurrent assessment is covered.

| Symbol | Meaning here |
|---|---|
| $G,T^Q,D$ | Einstein source, prescribed tensor (1), residual $G-T^Q$ |
| $a,H,d,U$ | Scale factor, cosmic logarithmic rate, $\dot H$, $d+2H^2$ |
| $A,B,R$ | Mixed Ricci entries $3(d+H^2),d+3H^2$, trace $6U$ |
| $\rho,p,N$ | Residual density, pressure, sum |
| $f,F,c_*,c$ | $1-\alpha R/3$, $f-2\beta H^2$, supremum in (4), ceiling |
| $\ell,\theta,\sigma,m,Z$ | $d\ell=a\,dt$, $H/a$, $(\log f)'$, $4\beta H^2/(3f)$, (9) expansion; primes affine |
| $\Psi,J,\Omega,b_9$ | (12) primitive, (13) numerator, $J/a^3$, $\beta+9\alpha$ |
| $T,M,K,\xi,\zeta$ | $c/(3-c),4T/3$, capped ratio, normalized squared rate and rate derivative of §4.2 |
| $s_m,r,z,\Delta,D_K$ | Multiplier exponent, cubic fraction, $rM$, determinant, $1+T-T/(2K)$ |
| $h,\nu,u,\delta_b$ | Positive inverse time, cosh power, $\tanh(ht)$, excess over $9/8$ in §5.1 |
| $L_0,E_0,\lambda$ | A flow's reference pair $(\alpha h^2,\beta h^2)$, common scaling factor |
| $y,x,P,g,w,q$ | $H/h,y^2$, speed polynomial, $(1-x)P$, $N/(2h^2 g)$, $\rho/h^2$ at the stated pair |
| $z_b,\phi,\mathcal V,J_r,c_r$ | Angle with $y=\sin z_b$, scalar, potential, $a^4(1-x)$, transfer $C_r/h^2$ |
| $D_j^{(\gamma)},D_j$ | §5.3 ratios on coefficient $\gamma$, and on the largest absolute coefficient |

## 1. New requests and analytical results outside the draft

**R14v4M1 — minor, §7 line 580.** Distinguish the historical **closed** lower endpoint in 042 A08a.8a from the two actual linked syntheses. [R19 §3.2](frw-classification.md#32-how-far-the-amplitude-argument-goes) `02662d37bf56` and [R23 §4.1 and line 695](frw-anec-classification.md#L695) `3ad5d4b8f3b6` already use **$(4617/2339,2.493)$**, not the half-closed interval v4 attributes to the earlier synthesis. The weaker enclosure is true but understates the previous strictness. On merger update R23's v3 pointer at line 750, the bracket, and its line 733 description: effective clause 5 is `MC` for $\alpha=0$ on admissible metrics, **not** all-metric Minkowski rigidity. A nonflat admissible example is full-coordinate flat-slicing exponential with $\alpha=\beta=0$, residual $G=-3h^2 g_{\rm met}$ satisfying NEC and $F=1$; `MC` does not supply null completeness or staticity. Keep the present v4 §7 clause mapping.

**R14v4M2 — incorporate or explicitly assess this stronger lower bound before fixing the synthesis range.** This is my hand extension of (14), not A08a.11. For positive coefficients set
$$
 M=261/100,\qquad c=9M/(4+3M)=2349/1183,\qquad s_m=9/4,
 \qquad z=\begin{cases}M&K\le2/3,\\5/2-3K/4&K>2/3.\end{cases}
$$
$0<z\le M$ and the jump is in a fixed coefficient ratio, never in time. The determinant at $(\xi,\zeta)$ is
$$
 \Delta=s_m[2-z\xi-3(M-z)\zeta]-(s_m(2-z\xi)/2-1)^2.
$$
At $\zeta=0$ it equals $2v-1-v^2/4$ for $v=s_m(2-z\xi)$. In the first branch $zK\le1.74$; in the second, $Kz$ increases to $7/4$. Thus $9/16\le v\le9/2$, strictly inside $(4-2\sqrt3,4+2\sqrt3)$. This suffices for all $\zeta\le0$ and the entire first branch. Otherwise use the same two upper segments as v4, taking the closed second branch for estimates. The determinant is decreasing in $\zeta$ and concave on each segment. The right end was just checked. At the left end,
$$
 D_K\Delta(0,1/D_K)=47D_K/16-27(M-z)/4
$$
is concave in $K$ with endpoint values $6593/25600,194/25600$. At the join $(2K-1,2-2K)$ I obtain
$$
 25600\Delta=-201316+793116K-1076625K^2+558900K^3-72900K^4.
$$
The exact check in §6 gives positive coefficients on every twenty-fourth from cell 16 through 23, minimum 18638748 after clearing denominators. Hence a **uniform** positive margin. This persists for a common small increase of $M$ by compactness on each branch, with $z=M$ still on the first. The exponent is now different: $V=f^{1-s_m}[\sigma+(2-z\xi)\theta]$, so both bounds on $f$ give $V'\le-\delta V^2$ from (14) and the bounded trace. The other signs have room below $3,9/2$ as in §4. Thus the infimum is **strictly above** $2349/1183$, still below the two-jet barrier as a *sufficient bound*, not as an asserted upper limit on the infimum.

**R14v4M3 — additional upper example; check independently before transfer.** I varied the coefficients and speed in the journal's $P(1)=2$ class. Take v4's normalized initial data but
$$
 1000P=1745+134x+93x^2+92x^3-35x^4+181x^5-210x^{20},\qquad
 (L_0,E_0)=(20632,47454)/100000.
$$
$P\ge1.5$ and $P(1)=2$. The separation, existence, affine and full-geodesic arguments in §3 below apply. Row 2 of §6 certifies, on the **entire closed interval**, $w>1/40000$, $q>3/2$, $q-gw>1$, $-3<g_x<-1$, and $6L_0(g+2x)<3E_0g(0)$. Thus the central time product **attains** the maximum $2.4842169$; the spatial supremum is $3E_0$. Since $E_0>L_0$, $F_x<0$ and $\inf F=-0.77436$. The residual is 1110 and $G,T^Q$ each 0000 in the order of §3. The scalar endpoint mass squared is $2h^2$. In particular $1.1600115048\le D_2^{(\alpha)}<8L_0$ and $(D_1^{(\alpha)})^2<4L_0$; the larger coefficient is worse by the corresponding powers of $E_0/L_0$. Even a first-order lower test follows from $x=1/4$, $g(1/4)\ge1.125$, $|g_x|>1$: $(D_1^{(\alpha)})^2>L_0(1.125/1.745)^2$. This example is neither small nor slow.

Now scale both coefficients by $\lambda=40000/40001$. Then $w_\lambda=\lambda w-(1-\lambda)>0$ and $q_\lambda-gw_\lambda>0$ by convexity with $3x+g$. The end density stays positive. The same time product dominates, giving $c_*=2.4842169\lambda<2.48416$. The new infimum of $F$ is $1-1.77436\lambda$; multiply the squared first and unsquared second ratios by $\lambda$. At trace level $n_s$ scalars require $h^2\ell_P^2=360\pi E_0\lambda/n_s$ and $h^2\Delta\alpha=(L_0-E_0)\lambda$; $\sup R\ell_P^2<360\pi E_0\lambda\,2.4842169/(n_s L_0)$. Unshifted integer lists also exist: $(n_s,n_M,n_v)=(1066678,0,13411)$ or $(354868,0,13411)$ for vector weights $-18,+12$ respectively, giving $h^2\ell_P^2=(0.00009,0.000144)\pi\lambda$ respectively. These are algebraic lists, not claimed minimal or physical.

At the **reference** pair $P_x\ge-4.34$, so the journal radiation argument in §4 gives $J_r>1/12$ and $Na^4/h^2>1/160000$. Hence $0\le c_r\le3/640000$ works, with the same scalar reconstruction and energy bits. Do not attach that allowance to the rescaled pair without rescaling the margin. These new findings strengthen the bounds, not objections to the truth of the weaker v4 inequalities. The search was exploratory; the proof uses the exact checks, not the search values.

## 2. Reduction and endpoints on the reviewed bytes

**R14a, a.1, b; S08a/.1/.4/.7 — addressed, §§1–4.** With the stated curvature convention the spatial product terms add $(3-2)H^2g_{ij}$ to $\partial_t(Hg_{ij})$. Raising the time index flips $-A$ to $A$. The Schouten metric coefficient $H^2/2$ is unique by rank even when $d=0$; the repeated Ricci entry is $B$, not that coefficient. The Ricci-square null contraction is $(A+B)R_{vv}$, whence $H^{(3)}_{vv}=-2H^2R_{vv}$. The time entries are $-6H\dot R+18Ud,-3H^4$. For (1) this gives
$$
 \rho/3=H^2-\beta H^4+\alpha(d^2-6H^2d-2H\ddot H),\quad
 N=-2Fd+2\alpha(\ddot U-H\dot U).
$$
Zero flux and isotropy fix every entry. Expanding gives the $12,6,2$ coefficients in (6); $\dot\rho+3HN=0$ through turns with no division. I inspected the [metric-to-16-component calculation](flat-frw-rigidity.review2.md#5-attached-independent-calculation), not executed prior code. It constructs the Levi-Civita connection and contractions and includes the conservation and cubic tests. My executable check below works **after** that reduction.

Nullity gives constant nonzero $a\,dt/ds$ for the original affine parameter $s$; either sign makes $\ell(t(s))$ onto. Then $N/a^2=FR_{kk}-f''$, **not** a Hessian of $F$. Differentiating $W$ gives $-N+3H\dot f$ and the quotient gives **plus** $m\sigma\theta$ in $Z'$. At $9/11$, $f\ge8/11$ and $|m|\le1$ give $Q\ge Z^2/20$. For $\beta\ge0,F>0$, $0\le m<2/3$; in (10) I get mixed coefficient $-(22+7m)/18$ and final coefficient $(28+8m-11m^2)/36$ before completing the square. The reciprocal contradiction goes forward at negative $Z$, backward at positive $Z$, with sign protected by monotonicity. Thus $Z=0$ identically, then $Q=0$ and $H=0$ by strict pointwise positivity; no uniform floor in test 2. Equality of total ANEC follows from the zero tensor.

Whole-axis comparison (11) uses the spatial and scalar bounds separately. Exceeding the positive equilibrium backward or crossing below its negative forward forces a runaway with finite reciprocal-rate integral, even for equilibrium zero. Omit a zero coefficient. Thus $3|\beta|H^2,12|\alpha|H^2\le c$ and $F\ge1-c$; subsumption at $9/11$ by the recorded coupling result needs $\beta\ge0$. **R14v3M2 addressed**: staticity itself gives both tests, not any coefficient restriction.

**S08c/.5; R14M2.1 — addressed in scope.** For positive $\alpha$ the A09b I proof needs the two signs only where $d>0$. Reflect to start with $\dot U/a\ge0$; its strict increase there forces persistence via $(a^4d)^{\displaystyle\cdot}=a^4\dot U$. Eventual $H>0$ and $\dot U/a\ge d_0>0$ give $(a^4d)\dot a\ge d_1 a^6$ by differentiation for $6d_1\le d_0$ with small initial constant. Multiplying $\dot a\ddot a\ge d_1a^3$ by $\dot a$ then integrating gives $\dot a\gtrsim a^{4/3}$, impossible. At $\alpha=0$ use $N=-2Fd$. Nonincreasing $H$ and both affine ends force zero.

* In (12) $\dot\Psi=N-6\alpha d^2$. Transfer derivatives of $H,H^2$ to a unit bump. Bounded averages sandwich the monotone primitive, hence finite limits. For $\alpha<0$ integration gives $d\in L^2$, so every escaping unit interval has vanishing oscillation of $H$. All cluster values map to the same cubic level at each end; compact connected cluster sets are singletons. At $\alpha=0$ use the polynomial directly. Only **then** use $\beta H^2\le3/2$; even at equality the end levels squeeze $\Psi$ to a constant, forcing constant $H$ by the square or discreteness.
* For (13), $\dot J-3HJ=-N-6H^2+4b_9H^4$. This needs **global** NEC for monotonicity of $\Omega$, not the companion quantity. Average $J$, not $\Omega$. For $J(t)>0$ the preceding unit average is at least $e^{-3\|H\|_\infty}J(t)$, and for $J(t)<0$ use the following average with reversed inequality. Thus $J$ is bounded. For $\alpha\ne0$, $\dot B$ is bounded and unit averages of $B$ are bounded by $2\|H\|_\infty+3\|H\|_\infty^2$; Lipschitz control bounds $B,d,\ddot H$. For $\alpha=0$ here $F\ge1$.
* Nonzero $\Omega$ gives, after reflection if needed, $J\le-\epsilon a^3$ on a future tail, hence $a$ bounded above. For $\alpha<0$ the limit proof **before** the $3/2$ test forces $H\to0$ by the upper bound and affine completeness. Then $\Psi\le0$; integrating $\ddot H/(2-4\beta H^2/3)$ gives a bounded endpoint term and an integral bounded by a multiple of $\int d^2dt$. The remaining $Hd$ term divided by that denominator has a bounded primitive. Thus $\log a$ is bounded below, contradicting translated $J$ averages tending to zero.
* For $\alpha>0$, no nonnegative local maximum survives $J<0$; a final nonnegative tail would force $\dot B$ uniformly positive. Negative values recur and exclude intervening zero touches, so put $z_H=-H>0$ eventually. Completeness gives $\liminf z_H=0$; two-sided Taylor with step $\sqrt{z_H}$ and bounded second derivative gives $\dot z_H\to0$ along this sequence. Thus $\rho\to0$ along it; $\dot\rho=3z_HN\ge0$ implies $\rho\le0$ there and throughout the tail. Rearranging gives $2\alpha z_H(\ddot z_H-3z_H\dot z_H)\ge z_H^2-\beta z_H^4+\alpha\dot z_H^2$. The bounded primitive yields integrable $z_H$, hence $a$ bounded below and $z_H\to0$ by uniform continuity. Same contradiction. This includes $b_9=0$.

The different [R19 §3.1](frw-classification.md#31-flat-chart-and-the-missing-endpoint-step) proof uses absolute affine integrability to get $H/a\to0$ first; its weighted square gives $4I_L/3$ up to a boundary error, leaving order $L_0^{-3}$ against $O(L_0^{-4})$ in that section's notation. Neither assumption follows just from completeness. The uncontrolled negative-negative corner stays open here, even with $F>0$. Effective clause 8 requires $f>0$ and both eventual derivative signs.

**R14M2, P1, M2.1–3, v3M1; S08b/.2 — previous bounds addressed; sharpness open.** The improved bound on $|m|$ gives $9/7$ inclusive; $Q+\sigma Z$ has determinant $3-m^2$, only a strict $9\sqrt3/(4+3\sqrt3)$ test. In (14) the partial cubic adds $4(1-r)\beta H^2d$ to (8). The separated optimization minimizes $s_m+[1+3(4-2\sqrt3)]/s_m$ with vanishing margin at the optimum. Both whole-axis bounds enter $\xi\le K$; at $K=1$ use $\zeta+\xi\le1$, not $\beta=4\alpha$. At $144/73$ the three lower margins are $3/49,21/1600,11/25$. The upper **envelope** contracts, so the common floor at $4617/2339$ is at least $606549/419430400$.

At v4's $M=257/100$, $s_m=2$, $r=\min(1,5/(8K))$, the left loss peaks at $9M/(4+3M/2)<3$ and the square costs at most $(5M/8)^2$. I obtain the displayed cubic after multiplication by $25600K^2$: for $j=K-7/8$, $951/16-2067j+(602108+789504j)j^2\ge951/16-2067^2/(4\cdot404732)>56$. The compact margin **does** give a common increase, so strictness at $2313/1171$ is justified. At $189/95$ both limiting jets give $(0,32/59),(3/4,1/4)$ and the final quadratic discriminant is $-1252$. Shrink inward before perturbing the first squared rate above zero: now $\ddot H$ selects any $\sigma/\theta$, and $2\alpha\ne0$ makes $N=0$ a regular local third-order ODE. This defeats pointwise semidefiniteness for each fixed multiplier, **not** global rigidity.

## 3. Witness, geometry and scales on v4

**R14v3P1; S08b.** For the powers (15) the central test for $\nu>1/3$ gives the displayed scalar lower estimate, exceeding $8/3$ by $12(\nu-2/3)^2/(6\nu-2)$. At $1/3$ the center fails; below it the negative first coefficient forces $3\widehat\beta\nu>9/2$ by the tail. At $2/3$ the center fixes $\widehat\alpha=1/2$ for equality, while the tail and time eigenvalue allow exactly $0\le\delta_b\le5/24$. Substitution gives $N/(2d)=8\delta_bu^2/9$, $\rho/h^2=2/3-16\delta_bu^4/27$, hence $N/h^2\le8\delta_b/27<2\rho/h^2$ and SEC fails at the center. This minimum is over powers only. The alternate A01i uses $1/\nu$ and limiting rate $\nu h$: $\max(|\alpha|,|\beta|)\sup |R|$ and a supremum of pointwise derivative ratios, not (4) and not ratios of norms. Its two bounding branches meet at $1+\sqrt{2/3}$; no contradiction.

For v4's polynomial, $g=(1-x)P>0$ inside, and separation at the two simple zeros yields $1-x\sim C_\pm e^{-2P(1)|ht|}$, $a\sim A_\pm e^{|ht|}$ with positive constants. The nonconstant $P$ excludes a power normalized by its limiting rate. The total integral $-2h\int_{-1}^1dy/a$ is finite and negative. The chain rule gives $\ddot H/h^3=2yg g_x$, $\dddot H/h^4=2g[gg_x+2x(g_x^2+gg_{xx})]$, recovering the two polynomials and $q_x=-3w$. Row 0 in §6 verifies the **reference** coefficients and the exact v4 subdivision counts. Thus at every $1000/1001\le\lambda\le1$, $w_\lambda=\lambda w-(1-\lambda)>0$ even at the lower endpoint; $q_\lambda-gw_\lambda=\lambda(q-gw)+(1-\lambda)(3x+g)>0$. The spectral suprema are $\lambda(2.492015625,1.3921875)$. The scalar polynomial's second derivative is below $-1/10$ by replacing $x^2,x^3$ by $x$ in the two positive terms. At $87/100$ the quadratic tangent estimate, not a node maximum, puts its supremum in $\lambda(2.4929,2.493)$. It dominates. Hence the strict upper $2493/1001$ at the scaled endpoint. $F_x<0$ gives an infimum, not a minimum.

**Endpoint curvature.** On $x=\sin^2 z_b$, $d\phi/dz_b=\sqrt{2w_\lambda/P}$ is positive periodic with positive lower bound; its primitive is a diffeomorphism of the real line, not a periodic field. On the physical interval $\dot z_b=h\cos z_b\,P$ and $\dot\phi^2=N>0$, so conservation implies the scalar equation. At either endpoint, $(q_\lambda-gw_\lambda)_x=(P(1)-3)w_\lambda(1)$, $x_{z_b}=0$, $x_{z_bz_b}=-2$. Divide the second angle derivative by $(d\phi/dz_b)^2$: $\mathcal V_{\phi\phi}/h^2=P(1)(3-P(1))=1697951/10^6$ at **both** ends for all v4 scalings, not the value 2 for the later flows. No stability inference.

**R3, R5, R6, S10.1.** Entries are global NEC/WEC/DEC/SEC in this order; 0 fails somewhere, ? undetermined. Define $d_{\rm pow}(b_p)=(4\sqrt{b_p}/(3\sqrt3),2b_p)$ by extremizing $u(1-u^2)$ and $(1-u^2)(1-3u^2)$. Here $b_p$ is the maximum absolute hatted coefficient. The test requires $c_*\le9/11$ and both $D_j\le0.1$. For nonzero profiles a finite nonzero denominator is required, and a zero coefficient supplies no length. Larger active length dominates both ratios.

| Profile | $c_*;\inf F$ | $(D_1,D_2)$ | $G$ | $D$ | $T^Q$ | Joint test and premises |
|---|---|---|---|---|---|---|
| Constant | $0;1$ | $0,0$ | 1111 | 1111 | 1111 | yes |
| Exponential, both hats $1/20$ | $3/5;7/10$ | $0,0$ | 1110 | 1110 | 1110 | incomplete patch |
| $\nu=1/2,(1,0)$ | $3;0$ | $d_{\rm pow}(1)$ | 0000 | 1110 | 0000 | no; disproves weak coupling sign |
| $\nu=2/3$ equality interval | $8/3;-8(1+\delta_b)/9$ | $d_{\rm pow}(9/8+\delta_b)$ | 0000 | 1110 | 0000 | no |
| v4 flow | $\lambda(2.4929,2.493);1-561\lambda/320$ | bounds below | 0000 | 1110 | 0000 | no |
| $\nu=1,(1/2,1)$ | $6;-3$ | $d_{\rm pow}(1)$ | 0000 | 1111 | 0000 | no |
| $\nu=1,(0,0)$ | $0;1$ | no scale | 0000 | 0000 | 1111 | residual NEC fails |
| Residual NEC alone | unspecified | unspecified | ???? | 1??? | ???? | unknown |

For v4, $.341\lambda<(D_1^{(\alpha)})^2<4L_0\lambda$, $1.2138885\lambda\le D_2^{(\alpha)}<8L_0\lambda$ from the two lower tests and §6. Multiply unsquared ratios by $3/2,9/4$ respectively. The exponential has densities $(3,57/20,3/20)h^2$ with opposite pressures; the first two powers at zero excess have vacuum residuals $3h^2/4,2h^2/3$, the unit radiation power $\rho=3h^2/(2a^4)$, $p=\rho/3$ and total integral $-\pi h$. For all these increasing-rate bounces the total violates NEC and so does the model whenever $N\ge0$. A positive limiting residual density with $N\to0$ violates SEC. The scalar realizes only $D$; the signs of any unspecified quantum state remain `????`.

Straight conformal lines admit no absolutely continuous timelike shortcut by integrating the strict speed inequality. Bounded spatial travel on bounded conformal intervals with full Euclidean slices gives Cauchy slices. The exponential has $\ell\to-1/h$ in the past; the hyperboloid embedding covers only $Z_0+Z_4>0$. The closed continuation preserves the tensors and tests (use $\dot H-a^{-2}=0$ there), has duration $\pi$ and finite arcs shorter than the antipodal cut. Its ambient acceleration is a constant multiple of position, giving all-geodesic completeness. For the other whole flat examples $a$ is bounded below; constant spatial momentum and norm bound velocities and then positions on finite affine intervals, including spacelike curves. A proper connected smooth same-dimensional extension of these full metrics would supply a short boundary-reaching geodesic in a convex normal neighborhood. This is not a consequence of one complete line and says nothing about low regularity.

**R14v3P2, R5 — addressed in §5.4.** Transferring absorbed radiation subtracts $(C_r,4C_r/3)/a^4$ from $(\rho,N)$. Positive transfer breaks every zero sum, including the centers of all power optimizers; $2P(1)=4.486>4$ forces $Na^4\to0$ in v4, hence no positive allowance there either. The radiation power allows exactly $0\le C_r/h^2\le3/2$ among positive or zero transfers (still 0000,1111,0000); radiation itself is 1111. At zero coefficients $a^4d$ is unbounded for $\nu=1$ but constant $h^2/2$ for $1/2$; $C_r/h^2=-3/4$ in the latter gives 0000,1110,0000, $c_*=0,F=1$ with no active length. Negative radiation alone is 0000. These changed laws are not counterexamples to (1).

**R14v3P3, R2, S10b/.6 — addressed.** With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$ and $8\pi G_N$ absorbed, trace $\alpha\Box R-\beta E_4/2$ gives length-squared coefficients $\ell_P^2(n_s+3n_M+\chi n_v,n_s+11n_M/2+62n_v)/(360\pi)+(\Delta\alpha,0)$ for real conformal scalars, Majoranas (two per Dirac) and vectors. $\chi=-18,+12$ in the cited point-splitting/zeta and dimensional prescriptions. A **full Lorentzian source** $+\kappa\int\sqrt{-g_{\rm met}}R^2$ gives $+2\kappa H^{(1)}$ before absorption, hence $\Delta\alpha=-96\pi G_N\kappa$, half for a half coefficient. [R19 (9)–(11)](frw-classification.md#53-scheme-before-scale) now agrees. A nonempty list has $\beta>0$; with no shift negative $\alpha$ needs the former scheme and $\beta/|\alpha|\ge31/9$. For scalars alone exponential, zero-excess optimizer and radiation give $h^2\ell_P^2=(18,405,360)\pi/n_s$, $\sup R\ell_P^2=(216,2160,4320)\pi/n_s$, $h^2\Delta\alpha=(0,-5/8,-1/2)$. For v4's flow $h^2\ell_P^2=2673\lambda\pi/(16n_s)$, $h^2\Delta\alpha=-33\lambda/128$. One vector with $82,28$ scalars gives $9/4$ respectively; $98,38$ gives 2. For $n_c$ copies at $9/4$, the flow requires $h^2\ell_P^2=(297/256,297/160)\lambda\pi/n_c$, $\sup R\ell_P^2=(45/8,9)c_*\pi/(\lambda n_c)$. Multiplicity does not fix either joint-test failure or identify a state.

## 4. Separate 17:00 evidence and adjacent hypotheses

**A08a.11 passes.** At $M=323/125$, $s_m=2$, $z=M$ up to $K=2/3$, else $3-7K/5$, the first branch has margin $3-(2M/3)^2>0$ and the second $Kz\le8/5$. At zero the concave product $3D_K-6(M-z)$ has values $1.3495,0.003$ at the ends. At the join the §6 test reconstructs $125^2\Delta$ with minimum cleared coefficient 176829500. Thus $2907/1469$ is safe, with compact slack. This is **not** v4's multiplier or my §1 choice.

**A08a.12/.12a/.12b pass.** Subtract $243x^{20}/1000$ from v4's $P$, use $999/1000$ times its reference pair (not the v4 interval). Row 1 verifies all six inequalities with the stated minima. Now $P\ge1.547$, $P(1)=2$, central amplitude **exactly** $2.489523609375$, $\inf F=-0.751371875$, $1.2126746115\le D_2^{(\alpha)}<8L_0$, $(D_1^{(\alpha)})^2<4L_0$ with $L_0=131868/640000$. Beta ratios are again larger as in v4. Same field mixtures, Planck rate scaled by $999/1000$, same global geometry and 0000,1110,0000. The algebraic lower test at $1/4$ already gives $(D_1^{(\alpha)})^2>L_0(3\cdot1.547/(4\cdot1.79))^2$.

Since $d\log a/dx=1/(2g)$ off the center, $(\log J_r)_x=(2-P)/[(1-x)P]$ extends analytically through one. $P_x\ge-4.86$ makes this at least $-2.43$; $J_r(0)=1$ and $e^{2.45}<12$ by the degree-eight sum plus a geometric tail of ratio $2.45/10$. Thus $2PJ_rw>2(1.547)/(12\cdot20000)>10^{-5}$. Even at $c_r=3/400000$, $w_r=w-2c_r/(3PJ_r)>0$ uniformly through both limiting endpoints. $q_r=q-c_r(1-x)/J_r$ and $q_r-gw_r=q-gw-c_r(1-x)/(3J_r)>0$. The density and DEC survive, SEC fails in the tails and the changed model and total each fail NEC. Separate conservation yields $(q_r)_x=-3w_r$, so the global scalar construction and endpoint computation work with mass squared $2h^2$ also after transfer. This is sufficient, not an optimal allowance. It changes the profile relative to v4, not the old zero-tolerance conclusion.

**R4, R6, S08c–d/.3/.5 — comparisons only.** [Closed §3](closed-frw-rigidity.md#32-sufficient-tests-on-the-whole-axis-analytical) `f9e16e1238c0` uses a conformal substrip, $\alpha\le0$, global NEC, two zero boundary limits and $(2\beta+4\alpha)\Xi<3$; equality is analytical, a cosine may be cut. The stronger whole-axis result uses the full round sphere, duration at most $\pi$ and separate end control. With $\alpha<0,2\beta+4\alpha>0$, a half floor suffices. In the shifted high-ratio test the factor $4-17/(2\chi_c)$ with $\chi_c=\beta/|\alpha|$ times $\beta\sup(H^2+a^{-2})$ is at most one through $17/6$ under WEC or $51/2$ at amplitude $9/11$ under NEC; the positive interior remainder handles equality. The earlier $11/9$ is an infimum for the first estimate. No flat implication. [R19 §§4.1–5.2](frw-classification.md#41-two-sets-of-witnesses) give five paired recipes: quoted rational enclosures for ratios 7–10 and 10–28 respectively have amplitudes $>2,>1.8$, coupling infima in $[.01,.09),[.0065,.04)$, alpha derivative pairs on $\dot H-a^{-2}$ above $(.30,.37),(.24,.15)$. I checked the hypotheses and enclosure procedure, not a fresh full polynomial rerun. These 0000,1110,0000 comparisons fail the joint test and half floor. Hemisphere escape can occur in finite affine time. Homogeneity preserves signs on the sphere; bounded velocities and finite arcs shorter than $\pi$ give full completeness and achronality, then smooth inextendibility as above. Do not apply the enclosures to varying families.

[A02 §§7.3–4](small-curvature.md#73-domain-achronality-and-the-natural-extension) `e71d079ad9bf` and [mirror §3.3](non-frw-anec-counterexamples.md#L303) `14b99da49d2f` drop homogeneity. Bounded longitudinal coordinate and conformal factors on the lens force complete straight lines onto a sheet; the open images are proper subsets, not proper maps. In the former exponential continuation the transverse cubic decreases from $-1$ on $[1,2]$, so a small null tilt retains negativity. In the mirror at the first cosine zero the leading pressure excess is $-12$ times the positive quadratic scale; in the narrow cut the leading density and transverse pressure are near $9,-3$ in those units. The positive null remainder preserves DEC; the trace-reversed test toward the null direction tends to a negative value. Thus the small-cut 0000,1110,0000 assignments use analytical signs beyond the mirror root; in each stated continuation all three fail NEC. Relative transverse and wave ratios tend to $+1$ on the exponential tail and $-1$ in the small mirror limit on the pulse, not the FRW norms. No FRW coupling floor assigned; no conclusion for all continuations.

## 5. Primary equations, formal scope and remaining requests

**R14c, R14M1, R14P2; S11a–b, S08.6, S10.9.** I opened the cited editions at the following passages. Numbering follows v4, with one later comparison. Not a priority determination.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), pp. 9–11 (3.2), (3.4)–(3.9): separate state term, negative Euler sign, Majorana counts. No wall-state transfer.
2. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), pp. 7–9, 11 (2.3)–(2.11), (2.16)–(2.19), (2.27)–(2.28): Dirac counts, vector schemes, Euclidean counterterm; pole regularity fixes their radiation constant to half their parameter and continuation gives closed de Sitter, not a flat complete patch.
3. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), PDF pp. 14–15 (25)–(27): affine horizon expansion plus log entropy-density derivative. With area $a^2$ and density $f>0$ this gives $2\theta+\sigma$, not the cubic correction.
4. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), pp. 2–4 (1.1), Def. 1.3, Thm 1.6(i) and next paragraph; pp. 16, 20 Lemma 4.2(2), (4.7), proof before (5.4). In dimension four, synthetic five, weight $-\log f$, $\beta=0$, $R_{kk}-f''/f=N/(a^2f)$. Global signs, null completeness and a null line hold. The printed exemption at five is in tension with the paragraph and conformal proof requiring both divergent $\int f\,d\ell$ tails. A floor suffices. The direct bound $Z'\le-Z^2/3$ needs none. For nonzero $\beta$ the extra $2\beta H^2 R_{kk}/f$ lacks a fixed sign. **Caveat addressed.**
5. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), p. 5 Thm 1 (3.4)–(3.5): complete flat/open slices with both affine ends; joint lower limit versus existing independent-endpoint **total** integral, not residual NEC.
6. [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4), p. 11 §VI Thm 1 after (47): convergence on the complete generator plus a direction in the momentum kernel at each time; both give $d\le0$ here.
7. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2), pp. 2–3 (6)–(8), (15a): opposite flat scalar sign, positive action derivative and separate matter/Hessian inequalities. Here at $\beta=0$ the action polynomial $R-\alpha R^2/6$ gives derivative $f$ without separate Hessian sign.
8. **S11b.2/.2a** [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI: quantum origin versus perturbative constraints, with matter caveat. [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) `c57d14a515a0`, pp. 1954, 1957–58 (3)–(9), (30)–(38): I get $2H\ddot H+6H^2d-d^2$ for the flat bracket, so **equation (9) only** maps $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. On the unit static cylinder $R=6$, Ricci square 12, no time curvature or derivatives, giving $tt=(-18,-6,3)$ from the displays, hence $-2\beta_S$ rather than $-6\beta_S$ after division by three. The expandable matterless branch has $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ at first order; (38)'s cosh fits (30), not a branch choice in v4.
9. **S11b.1/.2b** [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1) `ccde53248f8e`, p. 7 (2.3)–(2.6), pp. 13–16 (3.4)–(3.15). Tracing the printed second tensor here and in [8] gives $2\operatorname{Ric}^2-\operatorname{Ric}^2+(-1-2+1)\Box R$, not $-2\Box R$. On unit de Sitter the last contraction before its minus is $9g_{\rm met}$, leaving $9g_{\rm met}$ in the second tensor while the first vanishes. A factor two fixes this test, not the static time mismatch. The true variation ratio follows from Weyl-square minus Euler at zero Weyl; no inference of authorial intent. Third time component opposite; radiation reduction divides by $\dot a$ at (3.8). Substitution of (3.13) keeps the minus of (3.12), not the plus of (3.14). [Journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) HTTP 401: authoritative comparison **unchecked**, neither sign used.
10. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf), scan pp. 438–441 (1)–(2), scales p. 439, (6)–(7) and following zero. $R_*=-R$, $(R_*)^0{}_0=-A$, $R-2A=6H^2$ give $F$ at $\alpha=-M_S^{-2},\beta=H_S^{-2}$. The nonlocal term prevents reading this local coefficient as a stability test.
11. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2), pp. 2–3 Condition 1 through discussion before Lemma 1: self-consistent semiclassical stress, sub-Planckian qualification, complete achronal null curve; not any prescribed tensor split.
12. **S11b.3** [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1), pp. 9,14–16 (2.13a,b), (4.1)–(4.6b) and next paragraph: negative inverse-metric variation, reversed third tensor, $+12$ vector, specified closed vacuum plus radiation. Rejection of the divergent plus root is an added classical-limit requirement.
13. **S11a.1** [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) `2d27ae1a6216`, p. 2695 lower notice: (3.3)'s lower limit is the universe's beginning; finite probability only for the time-symmetric asymptotically classical bounce existing above their ratio three. No conversion to our ratio or null average.
14. **S11b.4, separate comparison** [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1), pp. 15–16 (69a), (79), p. 19 (90)–(93), Prop. 3.1, pp. 21–22 (111)–(114), (119)–(121), pp. 27–28 Prop. 3.5 (139)–(149). Closed homogeneous isotropic conformal scalar with sufficient regularity, $I=-H^{(1)}$, $\alpha=8\pi G_N\gamma$, $\beta=G_N/(360\pi)$; zero state increment relative to those modes is not arbitrary signed radiation. Their stellar-patch and closed-cosine calculation does not realize a flat example.

**S11a remains open.** Original PDFs [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned HTTP 401; [Starobinsky 1980](https://www.sciencedirect.com/science/article/pii/037026938090670X/pdfft) returned challenge HTML, not text of the equations. Unchecked; abstracts are not evidence.

### Formal boundary and revision order

**R1, S12b, S10.4 — partial.** I compared anonymous public bytes at [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) with the five local exports: all seven mapped inputs per project, `SHA256SUMS` and receipts matched. Each mapped input matched its digest. Read-only status gave verified roots, intact locks and matching ordered accepted record fields, all exit 0. I reconstructed all ten numbered source files (LF, smaller chunks for the mirror) and matched their hashes. Root statements through the proof delimiter match after removing line comments and whitespace. This is evidence of binding and scope, **not** fresh execution.

| Project, Challenge → Main → receipts SHA-256 prefixes | Submission history; plain / paranoid | Scope |
|---|---|---|
| [effective](../proofs/anec-effective-coupling/Challenge.lean#L277) `1407629e2791` → `c8a4109196d2` → `9d1376f55344` | failed 67–69 → 70; 57 / 58,60 | 230–254, 277–285 clauses 2–4, 293–297 guarded clause 8; [Main](../proofs/anec-effective-coupling/src/Main.lean#L871) 871–943,1538; $11a/36$ |
| [small](../proofs/anec-small-curvature/Challenge.lean#L291) `3d5bbc73cff9` → `f66adb512774` → `f1e06cf6d01d` | failed 101,104,109,112,116,119 → 122; 79 / 91 | 227–243,291–305 clauses 1–3; [Main](../proofs/anec-small-curvature/src/Main.lean#L894) 894–970,1019ff.,1422; $a/20$, auxiliary $H^2/3$, not $B$ |
| [A09b](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L38) `7073ea57295c` → `163415add80a` → `142dff53681d` | 187; 150 / 152 | 38–61, Main 578: scalar conditional I, derivatives, global monotonicity and constant case II; **not** end proofs |
| [A02c](../proofs/anec-wgh-mirror/Challenge.lean#L223) `080fc447c952` → `b0a682bc5780` → `c021c805e6ab` | 380; 374 / 376 | Main 4435: negated `MC` for $\alpha>0,\beta<-3\alpha/2,c>0$, spectral and Cauchy-time predicates, not DEC, slow control or all-null completeness |
| [A08x.9](../proofs/anec-small-u-line/Challenge.lean#L10) `465d6d68836d` → `01d7a81261c9` → `fdc6c35963b3` | 355; 345 / 346 | Main 10: positive scalar on whole coordinate line, continuous positive lower comparison, coercive second derivative and nonintegrable inverse-square weight on **both** halves; not automatic from amplitude |

Shared chart definitions 19–64,77–78,103–134,158–221 give (1)'s signs, whole flat metric, affine nonzero tangent, AC timelike exclusion, all equations, smooth symmetric conserved total and existential NEC residual, not `Trad`. The pullback map need not be onto. Schouten rank-one remainder and real generalized eigenvalue tests match the prose; neither equivalence needs the coefficient restriction of the corresponding rigidity result. Only `MC` adds achronality and integrability and concludes nonnegativity. The staticity conjuncts do not derive equality by assigning a value to a divergent integral.

All five configurations name their roots in Challenge versus Main, Nanoda enabled; allowed and ledger-reported axioms `Classical.choice`, `Quot.sound`, `propext`. Run-file configurations, build-sidecar matches; Lean `v4.35.0`, identical nine resolved package records. Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake request and export HEAD, despite manifest `inputRev` tag `v4.35.0` and recorded warnings (including 57/58/60/79; silence in 91 does not resolve them). Other pins: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`; [full manifest](../proofs/anec-effective-coupling/lake-manifest.json).

I checked public file contents and UTC commit times: 12 Dec 2026 [05:42 v1](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) `8ad66b1d39e2` with report 1 → [08:25](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) reports 2–3 on v1 → [09:11](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) both chart statements and proofs together → [19:14 v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) `d1d02bde5979` → 13 Dec [19:54](https://github.com/benbromhead/alcubierre_metric/commit/ac594619384a5e967345031d24b2ecf6b5ba4809) v3 and reports 4–5 → isolated v4. Failed runs, original caches and pre-backfill order remain internal-only, not publicly replayable as history. [Clean pinned replay](../proofs.md) not performed; no proof job.

**R7/S10a/.2:** keep this supporting argument in one flat-first synthesis, with common reduction and coefficient rows distinguishing unrestricted, globally hyperbolic, WEC/DEC, positive floor, small and simultaneously slow regimes. The new witnesses retain global hyperbolicity and DEC, lose the floor and both numerical restrictions. Keep open cells and the separate unrestricted negative corner. **R9/S10c/.3/.10:** title and abstract are conditional cosmology, not propulsion, P05 or pipeline validation. **S10d/.7, S10e/.8, S08e/.8:** labels, one table and numbered references supplied; align $x=y^2$ here with R19's squared-rate variable on merger. **S12a/.5:** correctness side and independent calculation only; require an independent physics report on exactly these bytes. **S12c/R8:** retain individual dispositions, independently check M2–3 before use, resolve the source and replay gaps, and require a human QFT-on-curved-spacetime specialist. No sibling approval or automated clearance.

## 6. Independent runnable calculation

Command: `node -` with this block on stdin (standard modern JavaScript, no packages). Executed in isolated JS eval with BigInt. Assumptions: (6), positive $h$, the three reference flows above, and the joint-envelope reduction of (14). This is exact polynomial arithmetic, **not Lean**. Row IDs 0,1,2 mean v4 reference, journal .12, M3 reference. The code uses integer polynomial arrays in ascending order; `G,U,V` are $1000g,1000g_x,1000g_{xx}$, `L,E` are the two hatted numerators over `D`, `W,R` are $w,q$ times `k`. The margin order is null slack, density above $3/2$, potential above 0 (row 0) or 1, the two slope bounds, then central time minus scalar where applicable. `J` checks the second cosmic derivative of the dimensionless speed, not (13). For each cell, homogeneous Horner evaluation gives all coefficients of $[n(1+t)]^D p((i+(i+1)t)/(n(1+t)))$ for local polynomial degree bound $D$. Positive coefficients cover the continuum including the right endpoint by the leading coefficient. Additional assertions check conservation, both derivative ceilings, and v4's tangent bound and first-derivative lower test. The output's central A is the **weighted** time product, not necessarily the joint maximum.

```js
const add=(...a)=>Array.from({length:Math.max(...a.map(p=>p.length))},
 (_,i)=>a.reduce((s,p)=>s+(p[i]||0n),0n));
const mul=(...a)=>a.reduce((p,q)=>{
 let z=Array(p.length+q.length-1).fill(0n);
 p.forEach((b,i)=>q.forEach((c,j)=>z[i+j]+=b*c)); return z;
},[1n]);
const t=(c,...a)=>mul([BigInt(c)],...a), x=[0n,1n], d=p=>p.slice(1).map((v,i)=>v*BigInt(i+1));
function ok(b){if(!b)throw Error('check failed')}
function test(p,n=1,start=0,D=p.length-1){
 let m=null; ok(p.length<=D+1);
 for(let i=start;i<n;i++){
  let X=[BigInt(i),BigInt(i+1)],Y=[BigInt(n),BigInt(n)],R=[p[D]||0n],b=[1n];
  for(let k=D-1;k>=0;k--){b=mul(b,Y);R=add(mul(R,X),t(p[k]||0n,b))}
  for(let v of R) if(m===null||v<m)m=v;
 }
 ok(m>0n); return m.toString();
}
const join=add(t(76800,x,x),t(-66049,[-1n,2n],[-1n,2n]),t(-12336,x,[-5n,8n],[1n,-1n]));
const z=[375n,-175n],j2=add([46875n],t(-1,z,z,[-1n,2n],[-1n,2n]),t(-1500,add([323n],t(-1,z)),[1n,-1n]));
console.log('v4 join, .11 join',test(join,64,40),test(j2,48,32));
const Z=[10n,-3n],X=[-1n,2n],Y=[2n,-2n],C=add([8n],t(-1,Z,X)),B=add([11n],t(75,x));
// 25600 * (9/4*(C/4-3*(B/100)*Y)-(9*C/32-1)^2)
const join3=add(t(14400,C),t(-1728,B,Y),t(-25,add(t(9,C),[-32n]),add(t(9,C),[-32n])));
console.log('improved join',join3.map(String).join(' '),test(join3,24,16));
const sum=p=>p.reduce((a,b)=>a+b,0n);
function flow(id,coeff,extra,D,L,E,eps){
 const P=coeff.map(BigInt);if(extra){while(P.length<20) P.push(0n);P.push(BigInt(extra))}
 const G=mul([1n,-1n],P),U=d(G),V=d(U),k=D*1000000n;
 const W=add([-k],t(2000000n*E,x),t(L,add(t(6000,G),t(6000,x,U),t(2,G,U),t(4,x,U,U),t(4,x,G,V))));
 const R=t(3,add(t(k,x),t(-1000000n*E,x,x),t(L,add(mul(G,G),t(-6000,x,G),t(-4,x,G,U)))));
 ok(add(d(R),t(3,W)).every(c=>c===0n)); ok(k%eps===0n);
 const margins=[test(add(W,[-k/eps]),id===0?4:16),test(add(R,[-3n*k/2n])),
 test(add(t(1000,R),t(-1,G,W),[id?-1000n*k:0n])),test(add([-1000n],t(-1,U))),test(add([3000n],U))];
 const S=t(6n*L,add(G,t(2000,x))),A=3n*E*G[0];
 {
  const J=t(2,G,add(mul(G,U),t(2,x,U,U),t(2,x,G,V)));
  for(let p of [add([4n*G[0]**2n*1000000n],t(-4,x,G,G,U,U)),add([8000000n*G[0]],J),add([8000000n*G[0]],t(-1,J))])test(p,16,0,id?p.length-1:23);
 }
 if(id===0){
  const at=(p,a,b)=>p.reduceRight((s,v,i)=>s*a+v*b**BigInt(p.length-i-1),0n);
  const den=D*1000n*100n**6n,p=at(S,87n,100n),u=100n*at(d(S),87n,100n);
  ok(24929n*den<10000n*p&&1000n*(p*den+5n*u*u)<2493n*den*den);
  ok(1000n*L*at(G,1n,4n)**2n*at(U,1n,4n)**2n>341n*D*1000000n*G[0]**2n*4n**22n);
 }else margins.push(test(add([A],t(-1,S)),id===1?4:256));
 console.log(id,'margins',margins.join(' '));
 console.log('central A, end F, D2 test, mass^2/h^2',String(A)+'/'+String(1000n*D),String(D-4n*L-2n*E)+'/'+String(D),String(-2n*L*G[0]*U[0])+'/'+String(k),String(sum(P)*(3000n-sum(P)))+'/1000000');
}
const base=[1790,146,103,63,66,75];
flow(0,base,0,640n,132n,297n,1000n);
flow(1,base,-243,640000n,131868n,296703n,20000n);
flow(2,[1745,134,93,92,-35,181],-210,100000n,20632n,47454n,40000n);
```

Observed output:

```text
v4 join, .11 join 2818310144 176829500
improved join -201316 793116 -1076625 558900 -72900 18638748
0 margins 404438695936 69000000 1029000000000 644 757
central A, end F, D2 test, mass^2/h^2 1594890/640000 -482/640 776888640/640000000 1697951/1000000
1 margins 2210825051391141701499001588168859549521046576118440862024 69891000000 389891000000000 644 1000 28772749218417701112
central A, end F, D2 test, mass^2/h^2 1593295110/640000000 -480878/640000 776111751360/640000000000 2000000/1000000
2 margins 88540498603338046700572121997075001457257536282259619840 7638000000 57638000000000 611 1000 155704988266263037081699649636095087716377975720704416
central A, end F, D2 test, mass^2/h^2 248421690/100000000 -77436/100000 116001150480/100000000000 2000000/1000000
```
