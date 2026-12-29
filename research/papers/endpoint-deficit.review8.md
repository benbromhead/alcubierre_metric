<!-- review: correctness 8e0acb887453dcc76d1d29b1020a6b4eee29ee887a9465a39aa0b3dc78781cd3 -->
# P07f · Correctness review 8 · revision 5

**Role and verdict.** Independent correctness agent. **Accept the Euclidean implication and the analytical example, with one minor projection clarification; HOLD submission.** This is not peer review, formal verification of the geometry, a matter solution or an independent Lean replay.

**Abstract.** On the [reviewed draft](endpoint-deficit.md), SHA-256 `8e0acb887453dcc76d1d29b1020a6b4eee29ee887a9465a39aa0b3dc78781cd3`, the sharp $-1/8$ is a **product** bound at $\delta/R=1/2$. The full causal example instead has $T=\delta=1$, $R=6$, $M=2$, $r=13/12$ in cut units. Its complete, achronal, final-unit line satisfies $-1/12<L_0\mathcal I<-1/18$, stronger than $L_0\mathcal I\le-1/180$. At $L_0=10^{16}\ell_P$ the simultaneous frame bounds through order two are $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$ in Planck units. The pointwise affine relative second-derivative test still fails. I checked the **separate** P07f.14a–b finite-budget argument below. Neither application is covered by receipt 149.

**R18v5C1 · minor, §4.4, “Sign on the selected line”.** After “For any unit projection direction”, specify that attainment along $n$ uses **a new projection direction $e=n$**, not the previously fixed $e$. For $e=-n$ the projected drift is nonpositive, so at $\sigma_0=2$ the fixed-direction objective is at most $1+2(r-1)$, strictly below $2+2(r-1)$. The scalar envelope is attained in the joint optimization over directions and paths. This is enough for every subsequent inference. No change to (13) or the receipt.

## 1. Evidence and notation

I compared the local v5 with the original project's **v4**, not a second v5. I used [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [049](../../logs/049-review-endpoint-deficit.md) `b1d276cde115`, [28 December](../../logs/20261228T160002Z.md#endpoint-review) `5e068d10cadf` (its first 52 lines with LF: `cd67aa53860a`), [009](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#timing-and-null-comparisons) `c0b8a1438a65` and [041](../../logs/041-hourly-findings-posts-38453871.md#endpoint-new-analytical-checks-not-additional-certificates) `b73a219a9371`. Prefixes here and below are SHA-256 unless identified as revisions. Earlier [1st](endpoint-deficit.review.md), [2nd](endpoint-deficit.review2.md), [3rd](endpoint-deficit.review3.md), [4th](endpoint-deficit.review4.md), [5th](endpoint-deficit.review5.md), [6th](endpoint-deficit.review6.md) and [7th](endpoint-deficit.review7.md) reports are objection records, not inherited approvals. Their hashes in order start `b548110d11d3`, `184693d16c1c`, `9b030a909527`, `d7fe9ccc3f58`, `ef10f134f3af`, `59cf82ad044b`, `c1fad151f785`. I checked the linked local targets, the two draft tables (2 and 5 columns), public revision pages and cited HTML anchors. The two line-range references in [8] are source locations, not section names. No patch prefixes found.

| Symbol | Meaning in this report |
|---|---|
| $S,K_R,T,\delta,R,M$ | Relation, closed-start truncation, reference time, excess, cutoff radius, travel ceiling |
| $x,y,e,n$ | Initial and final position vectors, projection direction, flow axis |
| $r,u,L,c$ | Tilt, $r-1$, selected scaled norm, coefficient in $u=c\delta/R$ |
| $X,Y,\xi,\eta,A,B$ | Endpoint curves, their velocities and accelerations at variation zero |
| $F,k,q,C$ | Flux primitive, integrand, quartic equality tilt, quartic size |
| $\tau,\lambda,\ell,K,\alpha$ | Coordinate time, affine parameter, affine cut length, tangent, time speed |
| $w,W,\chi,\boldsymbol b,\mathsf B$ | Pulse, its peak, radial cutoff, flow, spatial flow Jacobian |
| $\nu,\pi,\boldsymbol P,Z_i,\zeta_i,f,O$ | Control, adjoint, spatial momentum, spatial variation, control variation, weight, transverse endpoint matrix |
| $D_\mu,N_\pm,\Theta,\mathcal R,\mathcal P,\mathcal I$ | Eulerian frame, axial null vectors, symmetric gradient, curvature, affine null Ricci contraction, its physical line integral |
| $s,\mathcal Z,H,\beta$ | Negative initial projected coordinate, comparison trajectory, shift gain, axial spatial flow derivative |
| $Y_*,X_*,l,b_*,C_*,P,J,I$ | Incoming distance, reciprocal distance, outer and inner reciprocal edges, cutoff in reciprocal coordinate, cumulative speed loss, radial cost, $L_0\mathcal I$ |
| $G,G_N,\ell_P,L_0,\Lambda,\kappa,\mathcal T,\mathcal Q,\mathcal D$ | Einstein tensor, Newton constant, Planck length, cut unit, cosmological constant, coupling, total stress, geometric model term, residual |

## 2. Selection, quantifiers and failure tests

**R18c.** The witness gives $L\ge T+\delta>0$ on compact $K_R$. Both the selected pair and any dominator have projected displacement at least $L-uR\ge T+\delta/2$, beating the tail including its boundary. Thus each lies strictly inside. Within the truncation the final projected gain plus $r$ times the initial projected saving is nonpositive by maximality. Since both terms are nonnegative they vanish. This is global support, not global norm maximization. Add $(-4n,4n)$ outside the unit-ball example's truncation and support fails without the tail bound. Delete the translated ball's boundary instead and its supremum is not attained at the chosen tilt. A singleton origin witness has no unit screen.

Two-sided feasibility and continuity keep the variation in $K_R$ near zero. A positive second derivative of half the squared objective, with first derivative zero, forces positive first derivative immediately to the right, contradicting the mean value theorem. The result is
$$
0\ge \|\eta-r\xi\|^2+L e\cdot(B-rA),\qquad e\cdot(B-rA)=F(b)-F(a)=\int_a^b k.
$$
No continuous second jet is needed. For unit velocities the square is $u^2+r\|\eta-\xi\|^2$. Repeating the same screen is legal in the **universal** conclusion; the orthogonal instance in the **existential** clause need not be used. Equality requires both second derivatives to vanish and matched velocities in each arm, then stationarity makes those velocities transverse. With only right feasibility the unit ball allows $X=(-1+v)n$, $Y=X+2n$ for variation parameter $v\ge0$, yielding zero acceleration. Without unit speeds the quartic branch allows $X=vh$, $Y=qX+(C-v^4)e$ with transverse unit $h$, also giving zero flux at $q$. These are failures of weakened statements.

* **R18a:** §3's heading and all-scale quantifier pass. A translated ball of offset $m$, radius $d$, translation length $P_0$ has unique far axial maximizer, value $P_0+u(m+d)$ and circle accelerations $n/d$ at both ends. A winning union member must maximize its own branch, including ties. The diagonal competes at $2u$ against $2+u$, tying at 3 in tilt, then leaving no required interior instance. At $r=5/4$ the product is $-9/8$; at 1 it is zero. The full diagonal makes the tilted objective unbounded.
* **R18b:** In the quartic case $C-\rho^4+|q-r|\rho$ has its maximum at positive $\rho=\min(1,(|q-r|/4)^{1/3})$ off $q$. The prescribed rotations preserve both radii even at 1; velocity coefficients $q$ and $1-q$ sum to one for either orientation. At $q$ all maximizing starts are zero; the quartic loss has vanishing second jet, so rotation gives $-(q-1)^2/C$ per arm. At $5/4$, $C=2,16$ give sums $-1/16,-1/128$, products $-1/8$ each. Sending $C$ to infinity disproves a uniform unscaled gap. This checks every aligned direction, not only one equality pair.
* **R18b.1:** For $0<c<3/4$ the projection margin beats the cap. At $3/4$ a winning boundary pair forces the origin witness to tie it, and any interior winner has strict projection margin above the cap. At $q=11/8,C=2$ the extra boundary pair indeed ties at 2. For the two balls the advantage is $P_0-2+cm/2$; taking $P_0\downarrow2-c$, $m\uparrow2$ and $d<2-m$ gives the infimum but cannot attain it at an interior start. For example $c=2/3,m=15/8,d=1/16,P_0=7/5$ gives advantage $1/40$ but projection $7/5<3/2$. For $c>3/4$ the boundary alone wins if $0<d<2-3/(2c)$ without the offset branch. Existence, universal interiority and half-margin are different claims.
* **R18d, R18d.1:** Continuity forces negativity in an open subinterval per arm. Endpoint-zero perturbations of $F$ can change any chosen derivative value; nor need the arms be negative on the same subinterval. Stretching a linear primitive makes amplitude and positive-order derivatives simultaneously small. This is scalar freedom, not a curvature test. In the translated flat metric the inverse coordinate change gives only $\Gamma^i_{\tau\tau}=-H_{\rm flat}''n^i$ for translation profile $H_{\rm flat}$, so antisymmetrization and connection products give zero. The full relation has $\|y-x-n\|\le1$, hence supports the old pair by a projection ceiling of 2 but allows $5/2>9/4$ on the cutoff and violates escape. Speeds are $1,1$, not $5/4,1$. Thus even physical null endpoints do not rescue a restricted relation.

## 3. The actual geometric application — analytical only

**R18P1 / P07f-P1, R18P1.1, full relation.** Four centered boxes and a mollifier spread support by at most five half-widths. This gives time support inside $[3/32,29/32]$, unit pulse mass and height two, core through radius two and zero flow from radius three. With $g^{\tau\tau}=-1$, future causal graphs are precisely the absolutely continuous solutions with measurable $\|\nu\|\le1$. Integrated travel is at most two, instantaneous speed at most three. Starts of norm at least six stay beyond the wall, travel at most one. On bounded launches subtract the integrated drift from each graph: the remainder is 1-Lipschitz, a property preserved under uniform limits since the drift converges uniformly. This supplies closure as well as precompactness. The origin core ray attains two; its translate starting at $-2n$ beats it in tilted norm. Neither samples wall curvature during the pulse.

**R18P1.2, normal and domain.** For *each* interior maximum and realizing control, linearize the projected objective, not just a guessed geodesic. At fixed control both launch signs are allowed, yielding $\pi(0)=re$ from $\dot\pi=-\mathsf B^T\pi$, $\pi(1)=e$. A longitudinal unit perturbation thus has terminal projection $r$. Invertibility of linear transport gives $\pi\ne0$; using $\pi/\|\pi\|$ in the convex one-sided control variation forces the maximizing control a.e. This bootstraps to a smooth solution. Differentiating time momentum $-\alpha-\boldsymbol b\cdot\boldsymbol P$ cancels the explicit time derivative and the spatial cross term by $\boldsymbol P'=-\alpha\mathsf B^T\boldsymbol P$, leaving $\alpha'=-\boldsymbol P^T\mathsf B\boldsymbol P$. Taking $\boldsymbol P=\pi$ gives affine speeds $r,1$. The log speed cost is at most $\int 5w=5$, giving the stated two-sided bounds also on $\ell$ in unit coordinates.

The bypass argument works even across cuts: fix two outer points beyond both cuts and the putative timelike segment, shorten speeds on nonempty flat pieces **outside both**, propagate controls to the two bypass ends and use openness there. From the outer points to the cut crossings, the flat distances are now strictly less than the available times. Projecting gives a strictly earlier start and later finish in the sense of (1). At the chosen tilt, support excludes both. For a bypass inside the cuts at another tilt, short legs keep the launch inside $K_R$. Neither argument assumes the variation curves remain affine.

**R4, R6.** Straight tails give affine line completeness, not by themselves spacetime completeness. The open slab loses both ends in finite affine length and extends smoothly; in the full chart finite coordinate time forces a limiting position and continuation of a causal graph. For an arbitrary geodesic normalized to signed squared speed $-1,0,1$, on each $|\alpha|>1$ excursion one has $\|\boldsymbol P\|^2/\alpha^2\le2$. Integrate the log estimate $10w$ in monotone time starting from initial data or the last unit crossing. The resulting uniform bound does **not** multiply across excursions. Bounded velocities prevent finite affine escape by smooth ODE continuation, including spacelike and turning geodesics. The flat control is globally Minkowski by diffeomorphism. In either complete case a proper connected same-dimensional smooth extension would give a short geodesic to a boundary point in a convex normal neighborhood; uniqueness and continuation inside exclude it. This says nothing about rough extensions or a round-sphere cut.

**R18P1.3, two screens and signs.** Projecting parallel vectors along $K$ onto time slices preserves their Gram matrix modulo the radical. The adjoint gives $0=\frac{d}{d\tau}(\pi\cdot Z_i)=\pi\cdot\zeta_i$, so normalization of $\nu+v\zeta_i$ leaves the desired derivative. Bounded spatial speed and smooth dependence give two-sided feasible families for all real variation parameters, with the prescribed linearized fields. The time map is common. Twice differentiating zero action gives final minus initial spatial acceleration weighted $1,r$ at flat cuts; commuting derivatives gives $-g(\mathcal R(J_i,K)K,J_i)$ in the index form. Hence the flux is curvature **minus** derivative cost. Terms along parallel null $K$ vanish. A common $f$ and independent screen columns give the Ricci trace; repeated scalar arms would not. Only $f=1$ is needed for actual unit screens at all qualifying maxima. Arbitrary weights use the pre-unit inequality and the two column reverse triangle inequalities, giving (9) even for opposite endpoint signs. $L\le2+6/12=5/2$ then gives (10), with zero omitted tails.

**Radial cross-check and quantifier stress test.** Write $s=-e\cdot x$ and $H(s)=\mathcal Z(1;s)+s-1$. The one-dimensional comparison has a bounded linear divided difference and a nonnegative loss; strict loss on a positive-measure set cannot disappear at the terminal time. Maximizing also over $e$ (C1) gives $1+\max_{[-6,6]}(H+us)$. As $0\le H\le1=H(2)$ and $H'(2)=0$, $s\le2$ loses. For $s\ge4$ there is no gain. At **any** interior winner $H\ge u(6-s)>0$ by the exterior candidate. Thus $2<s<4$, the axial trajectory remains negative, and equality forces $e=n$ and axial unit control. The remaining transverse offset is constant. Stationarity gives $-\partial_s\mathcal Z(1;s)=\exp(\int\beta)=r$; positive $\beta$ on an interval forces zero offset by strict radial loss. This also proves global support for these particular interior winners at **other** positive tilts: displacement projects to $1+H>1$, excluding the entire exterior before maximality is used. This last extension uses the sharper actual tail, not general hypothesis 3.

The interior threshold is $\max_{[2,4]}H(s)/(6-s)$, strictly above $1/4$ by differentiation at 2 and below $1/2$ by compactness and $H(4)=0$. There is a tie at threshold and no interior obligation above. No uniqueness or optimizer continuity is required. On the axis (12) gives $\mathcal P=-2\alpha^2\beta/|\mathcal Z|$ in unit coordinates, $\dot\alpha=-\alpha\beta$. The measure $\alpha\beta\,d\tau$ has mass $u$ and is carried by $2<|\mathcal Z|<3$. Its reciprocal-radius moment proves $-u<I<-2u/3$ and hence (13). As another sign check, an offset $v\phi(\tau)$ with transverse control $v\dot\phi$ gives axial second variation $V$ satisfying $\dot V=\beta V-\beta\phi^2/|\mathcal Z|-\dot\phi^2$ by differentiating the radius and complementary axial speed. Multiplication by $\alpha$ gives the same flux per arm as (9) for $\phi=f\circ\lambda$.

## 4. Joint bounds, tensors and sourcing

**R18v4C1 / R18v4P1, R2, R3.** The v4 step costing $5440$ has been replaced correctly. Differentiating separate boxes costs one inverse half-width each through order four. For radius $\varrho$ with unit normal $m$, $\partial m=(1-mm^T)/\varrho$. The radius Hessian is this projector over radius; its derivative is minus three projector-normal terms over squared radius, so differentiating once more costs at most $3(2+1+2)/\varrho^3$. This justifies $1,1/\varrho,3/\varrho^2,15/\varrho^3$ in the wall, with constant cutoff near the origin. Even the stated fourth-order overestimate $17420$ is below $32^4$. Mixed time-space derivatives separate. For the scaled coordinate jets the Leibniz cost at **output** order $j$ is $2^j$, frame differentiation costs at most $32(1+6\cdot2^3)=1568<1600$, brackets at most 64 and connection at most 96. The curvature cost is
$$
2(1600)96+12(4)96^2=749568.
$$
Rank four, remaining order one costs $1600+16(2)96=4672$; rank five, remaining order zero costs $1600+20(1)96=3520$. Both are below 5000. At peak, a transverse unit radial derivative in magnitude exists by the mean value theorem, giving sectional component $-1/L_0^2$. Thus the simultaneous absolute bounds in the abstract and the relative **supremum ratios** $5\cdot10^{-7},2.5\cdot10^{-19}$ follow by scaling with $L_0^{-2-j}$. At Planck cut size the amplitude is at least Planckian. This is one frame, not a bound over boosts.

Nearer-end envelopes integrate to $\ell,\ell^2/4,\ell^3/24$ for orders zero through two, as both value and slope vanish at the joins. With $\ell\le L_0$ here ($1\le\alpha\le r$), (13) even forces respective suprema above $1/(18L_0^2),2/(9L_0^3),4/(3L_0^4)$. A pointwise finite relative second-derivative constant would propagate zero data on successive intervals where the double-integration factor is below one. Excluding zeros from the inequality does not help by continuity. **R18v4P2 passes:** the abstract specifies this affine contraction, not every derivative criterion. The flat control satisfies absolute tests, with undefined zero-denominator ratios and no escape.

**Tensor reduction.** In the orthonormal frame, $[D_0,D_i]=-(\partial_i b^1)D_1$. Koszul gives $\nabla_iD_j=\Theta_{ij}D_0$, $\nabla_iD_0=\sum_j\Theta_{ij}D_j$, $\nabla_0D_i=\nabla_iD_0-(\partial_i b^1)D_1$ and $\nabla_0D_0=0$. The spatial sectional sum is $-[(\partial_2 b^1)^2+(\partial_3 b^1)^2]/4$. In each transverse null contraction the differentiated acceleration contributes $\pm\partial_i^2 b^1$ and the second derivative-ordering and bracket terms each subtract $(\partial_i b^1)^2/2$. This reproduces (11)–(12), including opposite axial signs where normal density is zero. The independent coordinate check in §6 uses neither these connection entries nor the frame curvature formula as inputs. The density bound $-25$ is safe, not the minimum. For the four-box kernel the unit-scale density at zero is the mollifier expectation of $(32-12z^2+3|z|^3)/96$ by the reflected four-uniform volume derivative. Centered averaging preserves even decrease (differentiate by edge values), so its peak $m_0$ yields the **attained** minimum $-100m_0^2/L_0^2$ at peak pulse on the transverse equator of radius $5L_0/2$. The decimal in §6 is only a sample estimate.

**R18P1.4, R18M4.1, R18v3P1, R18v4P3.** Set light speed and reduced Planck constant to one, $G_N=\ell_P^2$. For $G+\Lambda g=\kappa\mathcal T$, constant $\kappa=8\pi\ell_P^2$, all other terms included, the minimum normalized coupling is exactly 1 by stipulation. Physical density at the sectional witness for $\Lambda=0$ is $-1/(8\pi\ell_P^2 L_0^2)$, or $-10^{-32}/(8\pi)$ in Planck units at the stated scale. The integrated stress scales as $\mathcal I/\kappa$, with inverse-cubed-length units. A negative average alone cannot be unweighted for a positive variable factor: stress integrals $-1,2$ with factors $3,1$ give weighted $-1$, unweighted $+1$ (not the erroneous stress reading $-2,1$ in report 5). Here the pointwise sign gives $\mathcal I/\kappa_{\min}\le\int\mathcal T(K,K)\,d\lambda\le\mathcal I/\kappa_{\max}<0$ for a continuous positive factor, extrema on the cuts' closed interval; there is no universal numerical floor. For a full tensor equality with constant $\Lambda$ and separate conservation, a nonzero time derivative of $\kappa(\tau)$ would force the entire Eulerian row to vanish. The flat exterior forces $\Lambda=0$ and an active transverse wall contradicts the row condition. Thus §4.5's extra restriction is justified, not a consequence of a null equation alone.

**R5, S10b.** The zero-model benchmark uses zero scalar, spinor and vector counts in either vector normalization, zero finite curvature counterterms and $\Lambda=0$; no anomaly coefficient or nonzero field sign follows. $\mathcal D=G-\mathcal Q$ is a **residual**, not matter. For unspecified content, even residual NEC would require $\mathcal Q(K,K)\le G(K,K)<0$ on the negative locus, not a tensor-norm comparison. WEC and SEC imply NEC by the timelike limit, DEC implies WEC. The classifications below are global, not pointwise everywhere.

| Object | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar endpoint and flux data | undefined | undefined | undefined | undefined |
| Flat $G$, zero-model residual and zero stress | saturated | saturated | saturated | saturated |
| Stipulated zero $\mathcal Q$ in either metric | saturated | saturated | saturated | saturated |
| Pulse $G$, also $G+\Lambda g$ | fails | fails | fails | fails |
| Pulse zero-model $\mathcal D$ | fails | fails | fails | fails |
| Pulse total $\mathcal T$ required by the positive law | fails | fails | fails | fails |
| Unspecified $\mathcal Q$ | unknown | unknown | unknown | unknown |
| Corresponding $\mathcal D$ | unknown | unknown | unknown | unknown |
| Independently realized stress without a sourcing law | unknown | unknown | unknown | unknown |

## 5. Separate attack on P07f.14a–b (not v5 or receipt 149)

This section addresses **only** the [29 December opening section](../../logs/20261229T070002Z.md#two-different-costs-of-approaching-the-wall-limits) ending “No claim of external priority.” SHA-256 of the early file: `f97f5f5bc3f471ba167dae887f634f700cfd8ee3024616c9779b9f2283499bef`. **Both estimates pass** for an interior optimizer in the stated radial class. The condition matters: the unshifted exterior branch has no speed loss, and arbitrary tilts need not have an interior winner. The argument in §3 above needs only smooth monotone cutoff, nonnegative smooth unit-mass pulse and matched flat ends, not log concavity or a unique launch.

Use $Y_*=-\mathcal Z$, $X_*=1/Y_*$, $l=1/3$, $b_*=1/2$, $C_*(X_*)=\chi(1/X_*)$ and $P=r-\alpha$. Here $C_*$ denotes the journal's profile, **not** the draft's derivative constant. The change is strictly increasing with $\dot X_*=(1+wC_*)/Y_*^2$. On the visited part $C_*'=-Y_*^2\chi'(Y_*)$ and $P'=\alpha w C_*'/(1+wC_*)$ in reciprocal coordinate. Before entry extend $P$ by zero and after exit by $u$; a cut within the wall causes no jump because of the flat collars. The profile remains defined on the **whole** wall even if the ray samples only part. Consequently
$$
 J=\int_l^{b_*}(C_*')^2\,dX_*=\int_2^3 y_*^2\chi'(y_*)^2\,dy_*,\qquad I=-2\int_l^{b_*}X_*\,dP.
$$
No factor $Y_*^2$ or affine normalization is lost. The peak magnitude of negative slice energy is $L_0W^2J/(12G_N)$ in the zero-model benchmark: (11) gives angular factor $8\pi/3$. $J>6$ since the unit drop on reciprocal width $1/6$ cannot have constant slope with smooth flat joins; tapering and renormalizing the slope approaches 6. Thus v5's peak signed slice energy is below $-2L_0/G_N$. Not ADM mass.

An exact check of the monotonicity step, using $w=0$ on unvisited portions, is
$$
 [\alpha(1+WC_*)]'=\alpha\,\frac{W-w}{1+wC_*}\,C_*'\ge0.
$$
The end values are $r,1+W$, so $W\ge u$, $C_*\ge P/(W\alpha)$ and $1-C_*\ge(1+W)(u-P)/(W\alpha)$. The second inequality uses the **upper** endpoint value. Integrating the first moment by parts gives outer and inner gaps $2\int(u-P)\,dX_*$ and $2\int P\,dX_*$. Cauchy–Schwarz multiplies each by $J$ and bounds from below by twice the squared integral of the corresponding square root against $dC_*$. For the decreasing weight integrate by parts against $C_*$, for the increasing one against $-(1-C_*)$; the boundary products vanish. This proves the comparisons even with pauses and disconnected pulse support, with no division by $P'$.

* **.14a:** $d(P/\alpha)=r\,dP/\alpha^2$. Substitute $p=u-t^2$ into $r\int_0^u\sqrt{u-p}\,(r-p)^{-2}dp$. This gives $2r\int_0^{\sqrt u}t^2/(1+t^2)^2dt=r\arctan\sqrt u-\sqrt u$. Thus $-2u/3-I$ is at least $2(r\arctan\sqrt u-\sqrt u)^2/(W^2J)$.
* **.14b:** $-d((u-P)/\alpha)=dP/\alpha^2$. With $p=t^2$ the second primitive is $2\int_0^{\sqrt u}t^2/(r-t^2)^2dt=\sqrt u-\operatorname{artanh}\sqrt{u/r}/\sqrt r$. Thus $u+I$ is at least $2(1+W)^2/(W^2J)$ times its square. Leaving out the remaining-drop factor loses the inner improvement.

Each improves its corresponding old gap $8u^3/(9r^2W^2J)$ since $r-p<r$ for $p>0$ and $1+W\ge r$. In fact equality in either Cauchy step would make the continuous slope proportional to a weight positive at one flat edge, impossible. This strictness does **not** prove a larger uniform constant or sharpness. **R18v5C2 · journal only, wording:** read “independently imply the old finite-budget exclusion” as “together recover the two-sided exclusion without using the old estimate.” A lower bound on one gap alone does not bound the other from below. No draft change for this item.

## 6. Reproducible independent calculations

I ran my own JavaScript in isolated JS eval, not source or commands from any evidence file. To reproduce, save the following block as `review8.js` and run `bun review8.js`. No packages or input files. For $g_{00}=(b^1)^2-1$, $g_{01}=-b^1$, identity spatial metric, the first function constructs first-kind Christoffels and the covariant Riemann tensor directly from coordinate derivatives. It contracts slots one and three with the inverse and tests the Eulerian and both null directions. Integer two-jets include time-only jets; this finite test is not a tensor identity proof.

For the actual four boxes I integrate their reflected CDF and density directly against the mollifier using midpoint nodes, not an interpolated profile. The explicit midpoint solver advances distance, integrated log gain and the initial-unit integral; multiplying the latter by final log gain exponent restores final-unit normalization. Bisection locates a local stationary candidate, **not** a certified global extremum. Last, Simpson quadrature checks both primitives after square-root substitution; the extra tilts test algebra only, not existence. These calculations imply nothing about Lean.

```js
const tensor = () => {
  const I = [0, 1, 2, 3], sum = (f) => I.reduce((a, i) => a + f(i), 0);
  let err = 0, count = 0, flat = 0;
  for (const b of [-2, 0, 1, 2])
    for (let seed = 0;seed < 33; seed++) {
      const d = I.map((i) => seed ? (seed ** 2 + seed * (i + 1) + i ** 2) % 7 - 3 : i ? 0 : 2);
      const H = (i, j) => seed ? (seed * (i + j + 2) + i * j) % 9 - 4 : i + j === 0 ? 3 : 0;
      const M = [[-1, -b, 0, 0], [-b, 1 - b * b, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]];
      const dg = (i, j, k, l) => i + j === 0 ? l == null ? 2 * b * d[k] : 2 * (b * H(k, l) + d[k] * d[l]) : i + j === 1 ? -(l == null ? d[k] : H(k, l)) : 0;
      const C = (p, i, j) => (dg(p, j, i) + dg(p, i, j) - dg(i, j, p)) / 2;
      const R = (i, j, k, l) => (dg(i, l, j, k) + dg(j, k, i, l) - dg(j, l, i, k) - dg(i, k, j, l)) / 2 + sum((p) => sum((q) => M[p][q] * (C(p, i, l) * C(q, j, k) - C(p, i, k) * C(q, j, l))));
      if (!seed)
        for (let i of I)
          for (let j of I)
            for (let k of I)
              for (let l of I)
                flat = Math.max(flat, Math.abs(R(i, j, k, l)));
      const Ric = I.map((j) => I.map((l) => sum((i) => sum((k) => M[i][k] * R(i, j, k, l)))));
      const S = sum((i) => sum((j) => M[i][j] * Ric[i][j])), Q = d[2] ** 2 + d[3] ** 2;
      for (let s of [-1, 0, 1]) {
        const v = [1, b + s, 0, 0], actual = sum((i) => sum((j) => v[i] * Ric[i][j] * v[j])) + (s ? 0 : S / 2);
        const expected = s ? s * (H(2, 2) + H(3, 3)) - Q : -Q / 4;
        err = Math.max(err, Math.abs(actual - expected));
        count++;
      }
    }
  console.log(count, err, flat);
};
tensor();
const pulse = ()=>{
  const u=1/12,r=1+u,W=2;
  const check=N=>{
    const M=N/8, q=[]; let mass=0;
    for(let j=0;j<M;j++){
      const z=(2*j+1)/M-1, p=Math.exp(-1/(1-z*z)); q.push([z,p]); mass+=p;
    }
    function kernel(v,k=4){
      if(Math.abs(v)>=5)return +(v>0&&k===4);
      let s=0;
      for(const [z,p] of q){
        const t=v-z,h=Math.abs(t);
        const a=(Math.max(0,4-h)**k-4*Math.max(0,2-h)**k)/(k===4?384:96);
        s+=p*(k===4&&t>0?1-a:a);
      }
      return s/mass;
    }
    let J=0;
    for(let i=0;i<N;i++){
      const y=2+(i+0.5)/N;J+=(10*y*kernel(25-10*y,3))**2/N;
    }
    const pulse=Array.from({length:2*N},(_,i)=>2*(kernel(16*i/N-8)-kernel(16*i/N-24)));
    function ray(s){
      let y=s,h=0,I=0;
      for(let i=0;i<2*N;i+=2){
        const z=25-10*y,w=pulse[i+1],m=y-(1+pulse[i]*kernel(z))/(2*N);
        const dh=10*w*kernel(25-10*m,3)/N;
        I-=2*Math.exp(-h-5*pulse[i]*kernel(z,3)/N)*dh/m;
        h+=dh;y-=(1+w*kernel(25-10*m))/N;
      }
      return [Math.exp(h),r*s-y,Math.exp(h)*I];
    }
    let lo=2.4,hi=2.8;
    if(!(ray(lo)[0]<r&&ray(hi)[0]>r))throw Error('bracket');
    for(let j=0;j<36;j++){
      const s=(lo+hi)/2;if(ray(s)[0]<r)lo=s;else hi=s;
    }
    const s=(lo+hi)/2,[speed,L,I]=ray(s);
    const A=(r*Math.atan(Math.sqrt(u))-Math.sqrt(u))/W;
    const B=(1+W)/W*(Math.sqrt(u)-Math.atanh(Math.sqrt(u/r))/Math.sqrt(r));
    const row=[s,L,I,-100*kernel(0,3)**2,J,-2*u/3-I,u+I,8*u**3/(9*r*r*W*W*J),2*A*A/J,2*B*B/J];
    console.log(N,row.map(x=>x.toFixed(9)).join(' '));
  };
  check(512);check(1024);
};
pulse();
const primitives = () => {
  for (let u of [1 / 12, 0.249, 0.45]) {
    let r = 1 + u, A = 0, B = 0, N = 4096;
    for (let j = 0;j <= N; j++) {
      let t = j / N, k = (j === 0 || j === N ? 1 : j % 2 ? 4 : 2) * 2 * u ** 1.5 * t * t / (3 * N);
      A += k * r / (1 + u * t * t) ** 2;
      B += 3 * k / (r - u * t * t) ** 2;
    }
    let a = r * Math.atan(Math.sqrt(u)) - Math.sqrt(u), b = 3 * (Math.sqrt(u) - Math.atanh(Math.sqrt(u / r)) / Math.sqrt(r));
    console.log(A.toFixed(12), B.toFixed(12), Math.max(Math.abs(a - A), Math.abs(b - B)) < 0.0000000000001);
  }
};
primitives();
```

Observed output, in order: contraction count, largest error and largest time-only curvature component; then time steps, $s,L,I$, estimated minimum unit density in geometric units, $J$, outer and inner distances, old and two new lower estimates. Last three rows are the two numerators before squaring and doubling (with $1+W$ on the inner term), and whether both errors were below $10^{-13}$ at $u=1/12,0.249,0.45$, $W=2$. Decimals are **not enclosures**.

```text
396 0 0
512 2.583508958 2.210382636 -0.072104883 -10.004585608 14.226876602 0.016549328 0.011228450 0.000007702 0.000008751 0.000071543
1024 2.583516700 2.210383267 -0.072104870 -10.004586193 14.226877028 0.016549315 0.011228463 0.000007702 0.000008751 0.000071543
0.015779342033 0.045118351189 true
0.079096264016 0.207657217640 true
0.185945094461 0.446394719398 true
```

## 7. Formal perimeter and chronology — R1 / S12b partial

I inspected the exports and used read-only status only for the two named receipted projects. No build or proof job. Both locks returned intact; the submitted source strings matched the archived Main and, for the axial project, all fourteen lemma modules. Every receipt input matched both its listed digest and `SHA256SUMS`. The original [replay guide](../proofs.md) distinguishes exported pins from historical builds.

* [Challenge](../proofs/achronal-endpoint-deficit/Challenge.lean) `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617`, [Main](../proofs/achronal-endpoint-deficit/src/Main.lean) `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61`, [receipt file](../proofs/achronal-endpoint-deficit/receipts.json) `2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e`. On 12 December 2026 UTC: creation 05:56:51 → submitted root 186 at 06:00:47, zero errors/sorries → 149 at 06:00:52–06:01:52, plain accepted exit 0. Reported kernels nanoda and lean-default, run-file config, matched sidecar. Frozen Challenge's `sorry` at 66 is not the proof.
* I compared lines 1–46 identically, and Challenge 51–65 to Main 106–120 identically. Triples, start cutoff and displacement (7–12), global projection support (16–18), neighborhood feasibility, everywhere-defined derivatives of curves, unit velocities and their derivative at zero, two-sided flux derivatives even at the interval ends and continuity (22–43), and orthogonal existence (45–46) match §1. All $r>1$, all interior maximizers and all aligned unit directions are in the premise. The selected point has one orthogonal pair plus a bound on **any** common-interval pair. Main 48–101 uses local nonpositivity, reverse triangle and FTC; 121–174 uses compact attainment, the cap, existence and linearity. Only the weak product inequality is in the root; strict sign is arithmetic. Neither arbitrary weights, all-tilt selection, examples, curvature nor spacetime conclusions are formal consequences checked there.
* [Comparator](../proofs/achronal-endpoint-deficit/comparator.json): Challenge/Main, only `Arrival.advance`, nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Seven hashed inputs including Mathlib-only `src/Statements.lean`. Lean `leanprover/lean4:v4.35.0`. [Manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) `51a793214f20`; both exports resolve Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matching Lake and export HEAD, but `inputRev` is the tag `v4.35.0`: preserve the historical warning. Resolved plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Each package's config at the resolved revision returned HTTP 200; Mathlib's toolchain agrees.
* Separately [axial Challenge](../proofs/alcubierre-axial-obstruction/Challenge.lean) `a69cd148ca27`, [Main](../proofs/alcubierre-axial-obstruction/src/Main.lean) `bfd9030336eb`, [receipt file](../proofs/alcubierre-axial-obstruction/receipts.json) `10022154b568`: keep rejected 228 exit 1, earlier root `b551406410be`, before repaired submission 272 → 236 plain accepted exit 0 at 19:25:24–19:26:50 UTC. Same allowed axioms, nanoda and pins; target only `Axial.axial_obstruction`. Challenge's Pulse, Ray, Timelike and CompleteLine require monotonicity in squared radius, forward axial dynamics, absolutely continuous timelike competitors, and **initial** normalization. With stationary center and squared-radius derivative $w\chi'(Y_*)/(2Y_*)$, its factor four agrees with (12) on the axis after scaling tangent by $r$ and affine differential by $1/r$. No proof there of the tilted optimization, arbitrary moving screens, full geodesic completeness or budget constants.

**Public order checked, not inferred from the latest tree.** Anonymous raw requests returned 200 and matched all nine endpoint files at [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit), [2241023](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/achronal-endpoint-deficit), [v3](https://github.com/benbromhead/alcubierre_metric/tree/eb79c1fb37feda5a49d209203fc367d55c52df20/research/proofs/achronal-endpoint-deficit) and [v4](https://github.com/benbromhead/alcubierre_metric/tree/6fc3975a895d0803188042586b14d4a786ed36bb/research/proofs/achronal-endpoint-deficit); all 23 [axial files at v3](https://github.com/benbromhead/alcubierre_metric/tree/eb79c1fb37feda5a49d209203fc367d55c52df20/research/proofs/alcubierre-axial-obstruction) likewise. I compared public draft and report bytes and revision timestamps: 12 December [06:17:31 v1](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) `a7f5001ccbe0` with first report → [08:25:07 reports 2–3](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) → 09:11:40 joint backfill → 11:11:33 revision 2241023 → [19:14:16 v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) `8dc0118ac17e` (no matched review pair) → 13 December 06:19:18 v3 `cdbfa91a293c` with 4–5 → 28 December 16:28:42 v4 `4727c47b4fcbb55ceab744cda69ff3fcc0510b6b9b754403fbaef5dac244dc7c` with 6–7 → local v5 under review. No public v5 identified. The public archive is **not** an authenticated challenge-first chronology. Original logs, historical dependency contents and checker builds, pre-backfill changes and failed axial solution are internal-only or unavailable for independent historical replay. No clean replay or paranoid receipt established.

## 8. Primary references and remaining dispositions

I opened the following texts at the indicated locations. Numbering 1–11 follows v5; 12 concerns only the journal.

1. [Crandall–Ishii–Lions](https://arxiv.org/pdf/math/9207212#page=17), §3 p. 17 before (3.9): the identity/negative-identity blocks apply to $(r\xi,\eta)$ with unit penalty coefficient; no viscosity theorem needed.
2. [Olum](https://arxiv.org/pdf/gr-qc/9805003#page=4), pp. 4–6 Condition 1(i–ii), (3)–(8): isolated causal pair on spacelike-geodesic surfaces, genericity and negative Ricci term in expansion. Projection equality need not isolate endpoints.
3. [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021), (2), (9), Theorem 1 p. 6, (16)–(17) and Theorem 2 pp. 12–13: null convergence and genericity; first adds completeness and both events outside the larger compact set, second strong causality and compact diamonds in a completion with timelike boundary, using the relative boundary of the interior-reachable set. Neither is a finite-cut selection rule.
4. [Graham–Olum](https://arxiv.org/html/0705.3193v2#S4.SS1), Condition 1, IV.1 Theorem 1 and example, IV.4 final paragraphs: conjectural self-consistent complete-line condition; simple connectivity, asymptotic flatness, global hyperbolicity, genericity in their infinity comparison. A fastest homotopy-class curve may have a timelike bypass. A segment integral is different.
5. [Fewster–Kontou](https://arxiv.org/html/1907.13604v1#S2.SS2), end §1 and (18)–(22): time-positive, $G=-8\pi\mathcal T$, normal affine curve, fixed final point and weight from one to zero; do not copy the negative kinetic sign into the present signature.
6. [Piccione–Tausk](https://arxiv.org/pdf/math/9905136#page=3), §2 pp. 3, 9–10, (1), (11), Theorem 2.7: same curvature commutator, initial minus and final plus shapes. Normal incidence, Jacobi coverage at the terminal tangent space and containment of the Jacobi subspace are needed for their decomposition, not assumed here.
7. [Santiago–Schuster–Visser](https://arxiv.org/html/2105.03079v2#S2.E1), (2.1) and text following, (2.3), (3.2), (3.19), (4.1): smooth bounded flow, unit lapse, flat slices, symmetric gradient, Eulerian density $G_{00}/(8\pi)$ in their frame. **R18v4C2 resolved:** flow is minus their ADM shift.
8. [009 lines 49–53](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#timing-and-null-comparisons), [041 lines 45–51](../../logs/041-hourly-findings-posts-38453871.md#endpoint-new-analytical-checks-not-additional-certificates): weighted comparison and projected-family records (235/1094, 236/1099, 237/1127). Original attachments unchecked; no general ADM result inferred from the records.
9. [Lobo–Visser](https://arxiv.org/html/gr-qc/0406083v2#S2.E13), II (1)–(2), II.1 (4)–(5), (10)–(13), (15)–(16): moving center tied to velocity, not this fixed center. Local signs agree after axis relabeling and division by $8\pi$; spatial integral and directional mean are not line integrals. **R18v4P4a resolved.**
10. [Le v6](https://arxiv.org/html/2602.18023v6#S3.SS5), (8), §3.5 (35) and [Table 8(a–b)](https://arxiv.org/html/2602.18023v6#S3.T8): geometric effective stress, initial-unit geodesic window with omitted tails unbounded by that calculation versus path-projected directions. Initial normalization divides this draft's line integral by $r$. **R18v4P4b resolved.**
11. [28 December pulse record](../../logs/20261228T160002Z.md#which-line-is-selected), .7–11, .11a, .12–15: rederived projection, affine sign, budget and conservation here. **R18v4E1** addressed in its later note distinguishing separate 2048-step narrow-wall runs from the full-width sequence. The early bump diagnostic is not (6); no reliance on those samples or on .16 uniqueness.
12. [Bobrick–Martire](https://arxiv.org/html/2102.06824#A1.SS3), Appendix A.3 (27)–(29) and subsequent solution: same quadratic radial cost with decay at infinity and inverse-radius extremal tail, not the finite smooth wall or a constraint on a chosen affine line. No priority inference.

**R18P2 / P07f-P2, S10d–e:** positive parameters, illustrative versus actual ratios, scaled mismatch, numbered comparisons, notation, domains and sign qualifiers checked; retain C1. **R7/S10a and R9/S10c:** retain the internal helper with analytical example, not FRW classification, stationary P05, propulsion, or a verified discovery pipeline. S10.1–10 correspond here to R3, R7, R9, R1, S12/R8, R2, S10d, S10e, S11 and S10c respectively. R10–17, R19, S01a–c, S02a–d including d.1, S03a–e, S04a–d, S05a–d and S08a–e concern different witnesses and remain with those papers; S01d terminology only as in §4. S11a, a.1, b, b.1, b.2, b.2a–b, b.3 and b.4 concern early cosmology, errata, order reduction and related models not used here. Those originals are unchecked here; no sibling closure.

**Holds.** R1/S12b independent pinned replay and historical provenance remain open. S12a: this is the correctness half only; require an independent physical-relevance report with its own calculation on these exact bytes. R8/S12c: a **human specialist in quantum field theory on curved spacetime is required before submission**. Reassess changed bytes; no automated sign-off.
