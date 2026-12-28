<!-- review: correctness 4727c47b4fcbb55ceab744cda69ff3fcc0510b6b9b754403fbaef5dac244dc7c -->
# P07f · Correctness review 6 — revision 4

**Agent verdict: minor revision; HOLD submission.** I find the Euclidean implication sound and the full-competition construction sufficient for the analytical line estimate (10). The proof of the derivative bounds contains a false numerical inequality, not a counterexample to the bounds. The published shift terminology also needs qualification. No matter realization, independent Lean replay or human peer review follows. This is the correctness half of the review on these bytes only.

* **R18v4C1, §4.4, repair required.** $1600+5\cdot4\cdot2\cdot96=5440$, **not** less than 5000. The argument mixed the maximum rank of one step with the maximum product cost of another. Use $1600+4\cdot4\cdot2\cdot96=4672$ then $1600+5\cdot4\cdot1\cdot96=3520$. Every quoted scale bound survives. Alternatively, frame differentiation costs at most 416 at the two orders in question.
* **R18v4C2, §5, minor.** Replace “same shift sign” by “our $\boldsymbol b$ equals their flow vector, the negative of what they call the shift vector.” [7] explicitly distinguishes these immediately after (2.1). The line element and (11) agree.
* **Separate evidence:** P07f.8–11 in the early log are **not** draft clauses. Their radial conclusions pass at the selected tilt, with qualifications in §4 below. I also obtain a uniqueness test for the *particular* smooth box profile, not an assumption in the draft. Neither that test nor the two calculations below is a Lean result.

## 1. Revision, notation and formal evidence

I recomputed SHA-256 of the [draft](endpoint-deficit.md), 39,889 bytes: `4727c47b4fcbb55ceab744cda69ff3fcc0510b6b9b754403fbaef5dac244dc7c`. The original evidence checkout's manuscript is **v3**, not the reviewed v4. Review inputs (SHA-256 prefixes): [six-draft requests](../../logs/002-six-draft-review.md) `4003a69e8c58`, [request register](../../logs/003-review-requests.md) `f7b883ed0645`, [R18 closeout](../../logs/049-review-endpoint-deficit.md) `b1d276cde115`, [construction record, lines 45–56](../../logs/041-hourly-findings-posts-38453871.md#L45-L56) `b73a219a9371`, [earlier summary, lines 49–53](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) `c0b8a1438a65`, [early snapshot](../../logs/20261228T160002Z.md) `cd67aa53860a1a8467bc9ae6c2fabfff730655e9a503849c7c812f0d17ead9c0`.

| Notation | Meaning in this report |
|---|---|
| $S,K_R,(x,y),(u,v),T,\delta,R$ | Full supplied relation, closed start truncation, selected and competing pairs, reference length, excess, start cutoff |
| $r,c,\theta,L,e,n$ | Scale, tilt coefficient, $\theta=r-1=c\delta/R$, selected norm, support direction, shift axis |
| $X,Y,s,\xi,\eta,A,B,F,k,t,[a,b]$ | Endpoint curves, variation parameter, two velocities, two accelerations, primitive, derivative, scalar argument and interval |
| $m,d,P,q,C,\rho$ | Ball offset, radius, translation length, quartic equality tilt, size and start radius |
| $g,\tau,\mathbf x,w,\chi,\boldsymbol b,\beta,\mathsf B,M$ | Metric, coordinate time, spatial position, pulse, cutoff, flow, its axial component, spatial Jacobian, displacement ceiling |
| $\nu,\boldsymbol\pi,\boldsymbol P,\alpha,\lambda,K,\ell$ | Control, adjoint, spatial momentum, affine time velocity, affine argument, tangent, affine cut length |
| $E_i,J_i,Z_i,\zeta_i,f,O$ | Parallel vectors, variation fields, spatial parts, control variations, common weight, transverse transport |
| $D_\mu,\Theta,\mathcal R,\mathcal P,\mathcal I$ | Eulerian frame, symmetric gradient, curvature operator, null Ricci contraction and its whole-line integral |
| $G,\Lambda,\kappa,\mathcal T,\mathcal Q,\mathcal D,L_0,\ell_P$ | Einstein tensor, cosmological constant, coupling, total stress, geometric model term, residual, length unit, Planck length |
| $\sigma,h,A_*,m_\chi,d_*,H_*,J_*,\theta_*,V_*$ | In §4: negative launch projection, negative axial position, gain, $-\chi'$, axial gradient, integrated gradient, launch sensitivity, tilt transition, axial second variation |

**Order and public access, UTC.** I checked commit records and hashed unauthenticated raw public files, not just directory listings. The [second](endpoint-deficit.review2.md) and [fifth](endpoint-deficit.review5.md) reports are secondary evidence here for internal creation 2026-12-12 05:56:51 and submission **186** 06:00:47, zero errors/sorries and three standard axioms. The [exported receipt](../proofs/achronal-endpoint-deficit/receipts.json), SHA-256 `2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e`, records **149**, 06:00:52–06:01:52, `plain`, `accepted`, exit 0, reported `nanoda`, `lean-default`, run-file config and matched build sidecar.

* [06:17:31](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) v1 `a7f5001ccbe00516e3f89fee7c4e4e02e3c484f2048ca153ce0bc436e22ea3b4` and [report 1](endpoint-deficit.review.md) `b548110d11d3` → [08:25:07](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) reports [2](endpoint-deficit.review2.md) `184693d16c1c` and [3](endpoint-deficit.review3.md) `9b030a909527`, both on v1.
* [09:11:40 backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit) **joint** statement and proof → [11:11:33 revision](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/achronal-endpoint-deficit) → [19:14:16 v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) `8dc0118ac17ecd5015d92661f37d0434e4bdabe3bb7c1480418a28f1316093d6`.
* [December 13 06:19:18 v3](https://github.com/benbromhead/alcubierre_metric/commit/eb79c1fb37feda5a49d209203fc367d55c52df20) `cdbfa91a293cefd0417bcf8584ae4b7bac9d7c76b01a9bfef9fcaf347329302d`, [report 4](endpoint-deficit.review4.md) `d7fe9ccc3f58` and [report 5](endpoint-deficit.review5.md) `ef10f134f3af` → local v4. All five report hashes match their public versions. No old recommendation transfers.

All nine files of [the endpoint export](../proofs/achronal-endpoint-deficit/) matched at backfill, `2241023` and `eb79c1f`. All seven input hashes agree with both lists. [Challenge](../proofs/achronal-endpoint-deficit/Challenge.lean) `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617`; [Main](../proofs/achronal-endpoint-deficit/src/Main.lean) `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61`. `src/Statements.lean` only imports Mathlib. [Comparator](../proofs/achronal-endpoint-deficit/comparator.json): Challenge/Main, **only** `Arrival.advance`, nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Lean `leanprover/lean4:v4.35.0`; [manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) `51a793214f201a59cf2253999aea110893803cf07ecb52b2272995a536cafc25`: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Resolved Mathlib, Lake pin and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679` agree; `inputRev` is a tag `v4.35.0`, not the requested commit string. Preserve the historical manifest warning.

**Definition match.** Challenge/Main 1–46 and Challenge 51–65 versus Main 106–120 compare equal. Lines 7–18: Euclidean triples, $y-rx$, closed start cutoff, support on **all** supplied pairs. Lines 22–46: local two-sided feasibility, global first derivatives, unit velocities and accelerations at zero, ordinary two-sided primitive derivatives even at endpoints, continuous $k$ on the closed interval. Orthogonality at both cuts is mutual, not to $e$. Positive parameters, inclusive tail and **every** $r>1$, interior maximum and aligned direction in the existence premise match §1. One selected pair/direction has an existential orthogonal instance and then the estimate for **any** two screens on **every** common ordered interval. Main 48–101 proves second nonpositivity and the one-arm bound; 121–174 selects, applies existence and adds. Challenge 66 is the frozen `sorry`. The root ends with a weak inequality. The strict sign is arithmetic; examples, other scales, causal geometry, variations in a metric and tensor bounds are not certified.

**R1/S12b partial.** These are public inputs and unsigned extracts, not independently replayable historical runs. Pre-backfill ordering of exact sources, original imports/build cache, checker binaries and full run logs are internal-only or unavailable. The [guide](../proofs.md) is not evidence of independent clean pinned replay; no such replay or paranoid verification here.

## 2. Scalar result and attempted failures

The origin forces $L\ge T+\delta$. Any dominator projects at least $L-\theta R\ge T+\delta/2$, excluding even the boundary by the cap. On the truncation the nonnegative gains $e\cdot(v-y)$ and $r e\cdot(x-u)$ sum to at most zero. Equality even implies $v-ru=Le$ by Cauchy–Schwarz; it need not identify pairs. Appending $(-3n,3n)$ to the unit-ball example preserves the truncation and screens but defeats support **without** the cap. The unmodified diagonal already makes full-set norm maximization impossible. Removing the closed ball's boundary destroys attainment at $5/4$; a singleton witness keeps compactness but loses the screen premise.

Interiority keeps both sides of a feasible local variation in the truncation. First derivative zero plus a positive second derivative would force a positive first derivative just to the right, contradicting maximality by the mean value theorem. No continuous second jet is needed. Half the squared norm has second derivative
$$
 \|\eta-r\xi\|^2+L e\cdot(B-rA)=\theta^2+r\|\eta-\xi\|^2+L\int_a^b k\le0
$$
for unit velocities, by terminal **minus** initial and the FTC. Lean uses reverse triangle. Repeating the same estimate is allowed; equality requires both half-second derivatives zero and matched velocities in each arm. Stationarity then makes those velocities transverse. Right-sided feasibility only would permit $X=(-1+s)n$, $Y=X+2n$ at the selected unit-ball pair and zero flux. Without unit speeds $X=sh_0$, $Y=qX+(C-s^4)e$ for a transverse unit $h_0$ in the quartic example gives zero flux at $r=q$. Neither attacks the actual hypotheses.

* Ball values are $P+\theta(m+d)$ with unique far axial starts; every interior union maximizer maximizes a containing branch even at ties. The circles have $A=B=n/d$, integral $-\theta/d$. The diagonal competes at $2\theta$ against $2+\theta$, tying at 3, winning above 3. At $5/4$ the product is $-9/8$, not $-1/8$; at 1 strictness fails.
* The quartic envelope derivative is $|q-r|-4\rho^3$. Off $q$ the radius is positive, possibly capped at one. Both circles stay feasible even at the cap; their velocity combination is $q h_0+(1-q)h_0=h_0$. At $q$ every maximizing direction occurs at zero start; the fourth-order radial loss has zero second jet and rotation gives $e\cdot(B-qA)=-(q-1)^2/C$. Thus at $q=5/4$ the product is exactly $-1/8$ and the unscaled sum approaches zero as $C\to\infty$. This is sharpness for relations, not an assertion of physical sharpness.
* For $0<c<3/4$, $T+(1-c)\delta$ beats the cap. At $3/4$ the boundary cannot exceed $T+\delta$; if it wins the origin ties it. Every interior maximizer then strictly beats the projection cap. The added boundary pair indeed ties at $q=11/8$, $C=2$. The two-ball advantage $P-2+cm/2>0$ places the projection as close above $2-c$ as desired, below $3/2$ when $c>1/2$ and the excess is small. Strict interiority forbids attainment of the infimum. Above $3/4$, $0<d<2-3/(2c)$ makes the boundary alone win. The same circles cover all other qualifying scales.
* Continuity forces each $k$ negative somewhere inside, not at any named point. An endpoint-zero perturbation changes that value; bounded-amplitude derivatives of progressively higher-frequency primitives need not vary slowly. Long linear interpolation makes $|k|$ and all positive-order derivatives jointly small. With length parameters $F,k$ have units length$^{-1}$ and length$^{-2}$; these are not curvature hypotheses.

## 3. Analytical geometry on the draft's own assumptions

**Full competition.** In the homogeneous control the inertial coordinate translation is global. Only $\Gamma^1_{\tau\tau}=-H''$ survives in axis coordinates ($H$ is the translation profile); curvature vanishes. Both allowed displacements have inertial lengths one. The complete straight line has affine speeds $1,1$, not $5/4,1$, and projected boundary difference zero. Restoring $\|y-x-n\|\le1$ allows $2n$ at every radius: escape fails, and $5/2$ at $(-2n,0)$ beats $9/4$ while the old support survives. Neither restricted competition nor mere support supplies the missing normalization.

For (6) the boxes and mollifier have total support half-width $5\epsilon$ and mass one. Thus $w$ has support $[3/32,29/32]$, plateau $[13/32,19/32]$, integral one, peak two. The radial profile is constant through radius two, so composition with radius is smooth even at the origin; it vanishes from three. The time gradient has norm squared $-1$. Integrating the causal cone inequality on subarcs gives the graph description (constant parameter pieces do not matter), and conversely every measurable unit-ball control gives an absolutely continuous graph by bounded spatial Lipschitz flow. Displacement is at most $1+\int w=2$; starts at six or beyond stay at least at four and move at most one. The central path reaches $2n$, with the translate from $-2n$ also in the core and strictly better for positive tilt. A uniform limit of graphs from the closed ball satisfies the integrated residual bound on **every** subinterval; the residual is 1-Lipschitz, so differentiating recovers an admissible control almost everywhere. Boundedness by eight and equicontinuity give compactness of the endpoint image, not just of chosen smooth rays.

**Normal and clock, all scales.** Fix any interior maximizing pair at any $r>1$, any realizing graph. Its nonzero aligned $e$ makes the same graph maximize the projection. Smooth bounded derivatives on the strip justify the difference quotient: the perturbation is uniformly $O(s)$ by Grönwall and the integrated Taylor remainder is $O(s^2)$. Pairing the linearized equation with the backward adjoint gives the displayed endpoint term plus control integral. At fixed control both signs of **every** launch direction are allowed; hence $\boldsymbol\pi(0)=re$, including the longitudinal test $e\cdot Z(1)=r$ for unit launch along $e$. The adjoint cannot hit zero by uniqueness. Taking the measurable maximizing unit control makes the integrand nonnegative, so equality almost everywhere forces $\nu=\boldsymbol\pi/\|\boldsymbol\pi\|$. Smoothness then follows by the coupled ODE, not a regularity assumption on an optimizer.

The spatial momentum is $\boldsymbol P=\mathbf x'-\alpha\boldsymbol b$ and time momentum $-\alpha-\boldsymbol b\cdot\boldsymbol P$. In the latter's equation the explicit time derivative cancels; the two terms proportional to $\alpha\boldsymbol P^T\mathsf B\boldsymbol b$ cancel by the spatial equation. This leaves $\alpha'=-\boldsymbol P^T\mathsf B\boldsymbol P$, with primes affine. For $\boldsymbol P=\boldsymbol\pi$ and $d\tau/d\lambda=\alpha=\|\boldsymbol\pi\|$ both equations hold. Since $\|\nabla\chi\|\le5$, the absolute log-speed change on any subinterval is at most five. Both $\alpha$ and $\ell=\int_0^1\alpha^{-1}d\tau$ lie between $\exp(-5)$ and $\exp(5)$. Speeds are $r,1$ on the infinite flat tails. A common positive rescaling of $K$ rescales $\mathcal I$ linearly.

**Bypasses, cuts and extension.** At $13/12$ support is global before invoking screens. Even if a bypass meets or lies outside a cut, choose line points strictly before and after both bypass and cuts; shorten the spatial travel on tiny outer flat pieces. Continuous dependence forwards and backwards preserves the intervening open timelike relation. Each outer-to-cut distance is now strictly less than elapsed time, forcing strict projected gain at both cuts. The portion between cuts is in the full relation, contradiction. For a bypass between cuts alone the short-leg test works at any tilt: moving the start by at most twice the appended duration keeps it inside. This argument does not assume global support for other tilts.

The open slab extends and truncates the line at finite affine times. On the entire chart, finite coordinate time endpoints of causal graphs give limiting positions by the speed bound and admit continuation. For a nonconstant geodesic normalize the constant $\|\boldsymbol P\|^2-\alpha^2$ to $0,\pm1$. On each excursion $|\alpha|>1$ the log derivative in coordinate time is bounded by $\|\mathsf B\|(1+\alpha^{-2})\le10w$. Integrate from the initial datum or nearest entry at $|\alpha|=1$; there is no multiplication over repeated excursions. Momentum and all coordinate velocities are bounded, so smooth continuation on every finite affine interval covers even spacelike geodesics. In both full examples a proper smooth equal-dimensional isometric embedding into a connected extension would have open image with a boundary point. A short geodesic from the image to that point in a convex normal neighborhood contradicts completeness and uniqueness. This says nothing about lower regularity extensions or other metrics.

**Both arms.** Projecting parallel fields modulo $K$ preserves the Gram matrix and orthogonality to $K$. Differentiating $\boldsymbol\pi\cdot Z_i=0$ gives $\nu\cdot\zeta_i=0$, so each normalized control is smooth for every real $s$, has norm one, and derivative $\zeta_i$ at zero. The launch and first-order equation uniquely realize $Z_i$; no Jacobi interpolation or varied affine gauge is needed. The common time map and flat cuts make the endpoint term $e\cdot(B-rA)$. Twice varying the zero action produces $+g(\mathcal R(J_i,K)J_i,K)=-g(\mathcal R(J_i,K)K,J_i)$ plus the positive derivative square. The longitudinal pieces drop out by nullness, parallelism and antisymmetry. The flux primitive extends by integration on the entire line. With $f=1$ these are actual mutually orthogonal unit endpoint screens at **all** required maxima; for general $f$, apply only the pre-unit Hessian. Taking the null-frame trace eliminates the two cross terms, yielding $2(f')^2-f^2\mathcal P$. Each column contributes at least $(|f(\ell)|-r|f(0)|)^2$. Tail curvature is zero. Hence $L\mathcal I\le-2/144$ and $L\le5/2$ imply (10) with the correct division direction.

An independent slack check, not using radial optimization: a start of norm at least $7/2$ cannot feel the flow before $1/2$ (unit speed until first contact with radius three). By symmetry at most half the pulse mass remains; then $L\le3/2+6/12=2$, losing to the translated core path. Thus $L<55/24$ at the selected tilt, already implying $\mathcal I<-1/165$ in these units. No optimality for (10) is needed.

**Tensor and scale estimates.** With the stated commutator sign the lowered Koszul formula gives $\nabla_iD_j=\Theta_{ij}D_0$ and $\nabla_iD_0=\Theta_{ij}D_j$. The timelike terms cancel in $G(D_0,D_0)$, leaving the sum of spatial sectional terms. Only the two transverse gradient squares survive with coefficient $-1/4$ in (11); see the independent coordinate calculation in §5. At the pulse maximum along axis 2 the radial drop of one in unit width gives a point of derivative $-1$; there the 12 sectional term and density are $-1$. Globally $|\nabla\chi|\le5$ gives the bound $[-25,0]$, not an assertion of attainment of $-25$.

Differentiating separate boxes through order four costs $1/\epsilon$ each in total variation. The radius derivatives follow from differentiating the unit vector with orthogonal projector divided by radius. At radius at least two the fourth-order chain-rule partition counts $1,6,3,4,1$ give at most $10^4+6\cdot10^3/2+3\cdot10^2/4+4\cdot10^2(3/4)+150/8<32^4$; lower orders also fit. Thus the scaled coordinate seminorms of the structure and connection coefficients through order three are at most 64 and 96. Frame differentiation costs at most $32(1+6\cdot2^j)$ at output order $j\le3$. The two differentiated connections and at most twelve products cost $749568$ at order two. A rank-$p$ covariant derivative at remaining order $j$ costs at most $1600+4p\,2^j\,96$: use $(p,j)=(4,1),(5,0)$, **not** $(5,1)$ for both. This proves the advertised $10^6(5000)^j$ bounds after R18v4C1 is repaired.

Dilation gives $L_0^{-2-j}$ and $L_0^{-1}$ for tensor derivatives and integrated curvature respectively. At $L_0=10^{16}\ell_P$ the three absolute Planck bounds are $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$; dividing by the amplitude **lower** bound gives global relative bounds $5\cdot10^{-7},2.5\cdot10^{-19}$ after multiplying by the appropriate Planck powers. At $L_0=\ell_P$ at least one component reaches Planck size. These are joint bounds in a chosen frame, not samples or uniform over boosts. On the line the nearer-end envelopes integrate to $\ell,\ell^2/4,\ell^3/24$, giving all three necessary lower bounds in §4.4. A finite pointwise $|\mathcal P''|\le C_*|\mathcal P|$ propagates zero from the flat data on short intervals with $C_*\Delta^2/2<1$. Continuity fills boundary zeros; on open zero sets the second derivative vanishes. This specific relative test fails at every dilation, not every notion of slow variation.

## 4. Separate audit of the early snapshot, not evidence for §3

**P07f.8.** In the log's wider nonnegative, unit-mass, monotone radial class write $\sigma=-e\cdot x$ and $h(\tau;\sigma)$ for minus the equality ray's axial position, $h(0)=\sigma$, $\dot h=-1-w\chi(|h|)$. The projected velocity of any competitor is bounded above by $1+w\chi(|e\cdot\mathbf x|)$, even when $e\cdot n<0$. Subtracting the scalar solutions gives a bounded divided difference times the gap plus nonnegative forcing. A positive integral of forcing leaves a strict gap. The projected upper bound $1+A_*(\sigma)+\theta\sigma$, $A_*=\sigma-h(1)-1$, is attained in projection on the axis; the norm dominates this projection even if the expression is negative. Choosing the actual displacement direction for the converse proves the claimed maximum identity. Since $A_*(2)=1$, $A_*'(2)=0$, nothing at or below 2 wins. At or above 4 only 6 can win. An interior winner therefore has $2<\sigma<4$, positive gain, $h>0$ between cuts. Equality forces $e=n$ and $\nu=n$ almost everywhere: positive axial gain precludes equality with zero actual flow. The transverse offset is constant. Here
$$
 m_\chi=-\chi',\quad d_*=w m_\chi(h),\quad J_*=\partial_\sigma h=\exp\!\left(\int_0^\tau d_*\right),\quad H_*=\log J_*(1),\quad J_*(1)=r
$$
by stationarity. On an interval $d_*>0$; a nonzero fixed offset sees strictly smaller cutoff there by local strict decrease and global monotonicity. Thus every interior optimizer is axial. Scalar comparison also excludes any timelike bypass along that axial ray, on any finite time interval including the tails: strict control loss gives strict terminal loss. This is extra radial information, not an implication of the arbitrary-tilt argument in §4.2 of the draft.

**P07f.9.** Boundary value $1+6\theta$ is attainable in the exterior. The threshold $\theta_*=\max_{[2,4]}A_*/(6-\sigma)$ strictly exceeds $1/4$ by the positive derivative at 2 and is below $1/2$ by compactness, $A_*\le1$ and $A_*(4)=0$. Below, at and above it one gets only interior, mixed and only boundary maxima respectively. Comparing objective values for two tilts orders the launches; a common interior launch cannot solve both stationarity equations. This transition is not the abstract $c=3/4$ test. For the draft pulse in particular the launch $2+3/32$ still has gain one, and $3+29/32$ has gain zero; the same argument narrows the range to $32/125<\theta_*<32/67$.

**P07f.10, including an independent weighted test.** With $\alpha(1)=1$, $\dot\alpha=-d_*\alpha$, $\alpha(0)=r$. The coordinate contraction in §5 gives $\mathcal P=-2\alpha^2 d_*/h$ on the active part (zero outside, without dividing by zero on a tail). Hence $1/r\le\ell\le1$. Transverse coordinate vectors are parallel there. For any common smooth affine weight let $\varphi(\tau)=f(\lambda(\tau))$. Vary one transverse coordinate to $s\varphi$ and take axial control $\sqrt{1-s^2\dot\varphi^2}$, transverse control $s\dot\varphi$ on the compact strip for small $|s|$. The first axial variation vanishes; the second satisfies
$$
 \dot V_*=d_*V_*-(d_*/h)\varphi^2-\dot\varphi^2,\quad V_*(0)=0,\qquad
 V_*(1)=\int_0^\ell\left(\tfrac12 f^2\mathcal P-(f')^2\right)d\lambda .
$$
Indeed multiply by $\alpha$ and use $d\tau=\alpha d\lambda$. This checks both the sign and the weight conversion independently of the action. For $f=1$, $\int\alpha d_*\,d\tau=\theta$ is positive and supported at $2<h<3$, so $-\theta<\mathcal I<-2\theta/3$. At $1/12$ this is $(-1/12,-1/18)$ versus the much looser (10). Squeezing the entire drop next to either endpoint squeezes the weighted reciprocal radius; the selected tilt stays interior by P07f.9. Sharpness here is a limit across profiles at that tilt, **not** over the single draft profile, a fixed derivative budget, or arbitrary tilts guaranteed to remain interior. Dilation erases a dimensionful uniform gap.

**Axial formal scope, separate from 149.** [Axial Challenge](../proofs/alcubierre-axial-obstruction/Challenge.lean) `a69cd148ca275b2305bd4c02c21bbf715d9b9ae2ca07e884622109934bece7b5`, [Main](../proofs/alcubierre-axial-obstruction/src/Main.lean) `bfd9030336ebb58f0e5eedead671eb9176e820e8b21cea4ced5f848cca2a180b`. Definitions match `Lemmas/Base`; the root header matches Main 11–19. `Pulse` requires smooth profile on all squared-radius arguments, smooth center, nonnegativity and antitonicity for nonnegative arguments and finite temporal support. Center zero and constant continuation through negative squared radii work because of the core. The metric and inverse have mixed entry $-\beta$; `Timelike` uses absolutely continuous coordinates with future timelike velocity almost everywhere. `CompleteLine` 83–108 normalizes at time **zero**, not one. [AxisContractions](../proofs/alcubierre-axial-obstruction/src/Lemmas/AxisContractions.lean) via [RicciEntries](../proofs/alcubierre-axial-obstruction/src/Lemmas/RicciEntries.lean) contracts to four times squared time speed times the **squared-radius** derivative; [NullIntegral](../proofs/alcubierre-axial-obstruction/src/Lemmas/NullIntegral.lean) removes one speed by substitution. Multiply the normalized tangent by $r$ and divide the affine differential by $r$ for the snapshot. This root does not optimize the endpoint norm, certify the threshold or prove the sharp interval.

[Receipt 236](../proofs/alcubierre-axial-obstruction/receipts.json) `10022154b568c973901d59a5e327cce8e6fa76ee7e2fc017a5ca1d1fbab58fa3`: 2026-12-12 19:25:24–19:26:50 UTC, plain accepted exit 0, same reported kernels, sidecar, toolchain, dependency revisions and axiom policy, target only `Axial.axial_obstruction`. [20:28:26 joint publication](https://github.com/benbromhead/alcubierre_metric/commit/c1b15f5dd0b1aaac657c7525dc271480b9021e8b): raw Challenge/Main/receipt matched. All 21 inputs agree with both hash lists; all 23 files matched [public v3](https://github.com/benbromhead/alcubierre_metric/tree/eb79c1fb37feda5a49d209203fc367d55c52df20/research/proofs/alcubierre-axial-obstruction). Same replay limitations as §1.

**P07f.11.** On this radial optimizer $\mathcal P\le0$ everywhere. Conditional on an exact pointwise law with positive continuous variable factor, division on the compact active strip gives $\mathcal I/\kappa_{\min}\le\int\mathcal T(K,K)d\lambda\le\mathcal I/\kappa_{\max}<0$. This does not follow from a signed average alone. The draft's $-1,+2$ stress bumps with factors $3,1$ give $-1$ weighted versus $+1$ unweighted. Report 5's $-2,+1$ cannot give a positive stress sum if read as stress integrals. No conserved field law is obtained by inserting an arbitrary multiplier.

**New analytical cross-check for the draft profile only.** In fact the interior maximizing launch, when present, is unique for this convolution. Here is a way to test the all-maxima issue without assuming uniqueness from a scan. The mollifier is strictly log-concave inside its support by differentiating the exponent. Convolution preserves log-concavity here: the translation kernel of a log-concave density has nonnegative ordered two-by-two minors by the concavity inequality for the inner pair of arguments at fixed sum (also for interval indicators). The minor of a composed kernel is the integral over ordered intermediate pairs of the product of the two minors, by expanding and interchanging the variables. The resulting translation kernel therefore obeys midpoint log-concavity, hence log-concavity by continuity on its positive interval. Thus $w$ is log-concave. Each centered box averaging a symmetric strictly decreasing bump of support radius at least the box radius has strictly negative derivative on the positive interior half: the derivative is the difference of the right and left edge values divided by the width. Consequently $m_\chi'$ is positive on $(2,5/2)$ and negative on $(5/2,3)$; $w'$ is nonzero on the two positive flanks outside the plateau.

For $\sigma>2$ change variables to $z=h(\tau;\sigma)$, decreasing in time. On the image of the positive pulse let $v_*=1+w\chi(z)$ and $W_\sigma(z)=wJ_*/v_*$ at that inverse time, zero off the image. Then
$$
 H_*'(\sigma)=\int_2^3 m_\chi'(z) W_\sigma(z)\,dz,\qquad
 \partial_z\log W_\sigma=-\frac{(\log w)'(\tau)}{(1+w\chi(z))^2}.
$$
The gradient terms cancel using $\dot J_*=d_*J_*$. At fixed $z$ the inverse time increases with launch; the last expression is nondecreasing in time by log-concavity, strictly increasing where $w'\ne0$ and $2<z<3$. Both support endpoints increase strictly. For $\sigma_2>\sigma_1$ the ratio $W_{\sigma_2}/W_{\sigma_1}$ therefore increases weakly on the overlap. If $H_*>0$ at both and $H_*'(\sigma_1)\le0\le H_*'(\sigma_2)$, both supports must straddle $5/2$ by the sign of $m_\chi'$ and their ordering. Compare $W_{\sigma_2}$ with $W_{\sigma_1}$ times their ratio at $5/2$: it is no larger on the left and no smaller on the right, including the nonoverlapping ends. At least one inequality is strict on an open set. Otherwise both supports cover the entire wall and the ratio is constant there; traversal takes at least $1/3$ by speed $\le3$, longer than the plateau $3/16$, forcing strict increase somewhere. Integrating gives a contradiction. The positive set of $H_*$ is one interval (the moving image must overlap the wall), with zero at both ends. Hence it rises then falls strictly. The objective derivative $\theta-(\exp H_*-1)$ can change from positive to negative at most once. This proves the stated uniqueness, not uniqueness for the wider class of the log.

**Snapshot diagnostic, minor reporting issue.** Its distinct smooth temporal bump and logistic wall are not (6). The prose lists 256, 512 and 1024 steps but the table also uses 2048; specify the latter runs separately. Its numerical entries were not used or certified. The actual profile calculation below differs by design.

## 5. Independent runnable calculations

Command for either block: `node -` with the block on stdin. I ran the blocks in isolated JavaScript eval without dependencies. These are my calculations, not executions of repository or log code.

**Coordinate reduction.** Axis 1, signature $-+++$, arbitrary smooth scalar $\beta(\tau,\mathbf x)$, unit lapse, Euclidean slices. Code `b,g,h` are the value, gradient and symmetric Hessian of $\beta$. `C` is the first-kind connection; `R(i,j,a,c)` is $g(\partial_i,\mathcal R(\partial_a,\partial_c)\partial_j)$ computed with all indices lowered, not using frame (11). For $k_+=(1,1+\beta,0,0)$ I obtain
$$
 \mathrm{Ric}(k_+,k_+)=\beta_{22}+\beta_{33}-\beta_2^2-\beta_3^2,\qquad
 \nabla_{k_+} k_+=\beta_1 k_++\beta_2D_2+\beta_3D_3.
$$
Together with (11), the spatial section and the homogeneous flat check, these are polynomial tests, not sampled assertions about an optimizer. At fixed value the curvature expressions are at most quadratic in the gradient plus linear in the Hessian, without mixed jet products. Zero, signed coordinate units, pair sums and Hessian units determine them. At fixed jets the first-kind terms are at most linear in the value, inverse components at most quadratic; lowered curvature degree at most four, contractions at most eight. Nine values suffice. Small integer and dyadic intermediates in the jet tests are exact; the final scale display is floating point.

```js
function pulseAudit(){
 const I=[0,1,2,3], dot=f=>I.reduce((s,i)=>s+f(i),0);
 const jet=(i,v=1)=>I.map(j=>+(i===j)*v), gradients=[jet(-1)];
 for(const i of I){gradients.push(jet(i),jet(i,-1));for(const j of I)if(i<j)gradients.push(jet(i).map((x,k)=>x+ +(k===j)));}
 const jets=gradients.map(g=>[g,-1,-1]);
 for(const i of I)for(const j of I)if(i<=j)jets.push([jet(-1),i,j]);
 const check=(x,y)=>{if(x!==y)throw Error(x+' vs '+y)};
 let tests=0;
 for(let b=-4;b<=4;b++)for(const [g,l,m] of jets){
  const h=(i,j)=>+(Math.min(i,j)===l && Math.max(i,j)===m);
  const inv=[[-1,-b,0,0],[-b,1-b*b,0,0],jet(2),jet(3)];
  const D=(i,j,p)=>i+j===0?2*b*g[p]:i+j===1?-g[p]:0;
  const DD=(i,j,p,q)=>i+j===0?2*(b*h(p,q)+g[p]*g[q]):i+j===1?-h(p,q):0;
  const C=(i,j,k)=>(D(i,j,k)+D(i,k,j)-D(j,k,i))/2;
  const R=(i,j,a,c)=>(DD(i,c,j,a)+DD(j,a,i,c)-DD(j,c,i,a)-DD(i,a,j,c))/2+
   dot(p=>dot(q=>inv[p][q]*(C(p,i,c)*C(q,j,a)-C(p,i,a)*C(q,j,c))));
  const ric=I.map(j=>I.map(c=>dot(i=>dot(a=>inv[i][a]*R(i,j,a,c)))));
  const quad=v=>dot(i=>dot(j=>ric[i][j]*v[i]*v[j]));
  const k=[1,b+1,0,0], transverse=g[2]**2+g[3]**2;
  check(quad([1,b,0,0])+dot(i=>dot(j=>inv[i][j]*ric[i][j]))/2,-transverse/4);
  check(R(1,2,1,2),-(g[2]**2)/4);
  check(quad(k),h(2,2)+h(3,3)-transverse);
  for(const i of I)check(dot(j=>dot(a=>dot(c=>inv[i][j]*C(j,a,c)*k[a]*k[c])))+(i===1?g[0]+(1+b)*g[1]:0),g[1]*k[i]+(i>=2?g[i]:0));
  if(!g[1]&&!g[2]&&!g[3]&&m<=0)for(const i of I)for(const j of I)for(const a of I)for(const c of I)check(R(i,j,a,c),0);
  tests++;
 }
 console.log('jet checks',tests);
 const R2=2*1600*96+12*4*96**2, c=(r,m)=>1600+r*4*2**m*96;
 console.log('curvature, printed cost, actual costs',R2,c(5,1),c(4,1),c(5,0));
 console.log('Planck upper',...[0,1,2].map(j=>1e6*5000**j/1e16**(2+j)));
}
pulseAudit()
```

Observed:

```text
jet checks 225
curvature, printed cost, actual costs 749568 5440 4672 3520
Planck upper 9.999999999999999e-27 5e-39 2.4999999999999997e-51
```

**Actual v4 pulse, diagnostic only.** `profile` integrates the CDF and density of four independent uniform boxes against midpoint samples of the normalized mollifier. On the lower half of the sum of four $[0,1]$ uniforms the CDF is $(p_+^4-4(p-1)_+^4)/24$ by subtracting the four clipped simplexes; reflection gives the upper half. Rescale to centered unit boxes. The time step is implicit midpoint (six fixed-point iterations); with half-step gradient `q` the midpoint launch multiplier is `D`. Differentiating that implicit step twice transversely gives `V=V*D-(D-1)/t`, with `t` the positive midpoint radius. I searched for the first stationary branch by a bisection on $[2,3]$ at $r=13/12$. Columns: time and mollifier counts, candidate launch $\sigma$, $L$, endpoint multiplier, $2V_*(1)$, $2LV_*(1)$. No error enclosure, uniqueness or maximum follows from this floating-point test.

```js
function shootPulse(N,M){
 const h=1/N, z=Array.from({length:M},(_,i)=>2*(i+.5)/M-1);
 const a=z.map(t=>Math.exp(-1/(1-t*t))), mass=a.reduce((u,v)=>u+v,0);
 function profile(x){
  if(Math.abs(x)>=5)return [+(x>0),0];
  let Q=0,m=0;
  for(let i=0;i<M;i++){
   const p=Math.max(0,(4-Math.abs(x-z[i]))/2), q=Math.max(p-1,0);
   const t=(p**4-4*q**4)/24;
   Q+=a[i]*(x<z[i]?t:1-t);m+=a[i]*(p**3-4*q**3)/12;
  }
  return [Q/mass,m/mass];
 }
 const w=Array.from({length:N},(_,i)=>2*(profile(32*(i+.5)*h-8)[0]-profile(32*(i+.5)*h-24)[0]));
 function shoot(s){
  let x=s,J=1,V=0;
  for(const y of w){
   let t=x-h/2;
   if(y)for(let k=0;k<6;k++)t=x-h*(1+y*profile(25-10*t)[0])/2;
   const q=5*h*y*profile(25-10*t)[1], D=(1+q)/(1-q);
   V=V*D-(D-1)/t;J*=D;x=2*t-x;
  }
  return {J,V,L:s*13/12-x};
 }
 let lo=2,hi=3;
 for(let k=0;k<36;k++){const s=(lo+hi)/2;if(shoot(s).J<13/12)lo=s;else hi=s;}
 const s=(lo+hi)/2,{J,V,L}=shoot(s);
 console.log(N,M,...[s,L,J,2*V,2*L*V].map(v=>v.toFixed(8)));
}
shootPulse(256,48);shootPulse(512,96);shootPulse(1024,160)
```

Observed:

```text
256 48 2.58353989 2.21038517 1.08333333 -0.07210491 -0.15937962
512 96 2.58352442 2.21038390 1.08333333 -0.07210488 -0.15937947
1024 160 2.58352057 2.21038358 1.08333333 -0.07210487 -0.15937943
```

## 6. Interpretation, dispositions and primary sources

**R2/S10b, R5, R18M4.1/R18v3P1.** In light-speed and $\hbar$ units one, $G_N=\ell_P^2$. The assumed $G+\Lambda g=\kappa\mathcal T$, with all other terms on the right and constant $\kappa=8\pi\ell_P^2>0$, gives $\int\mathcal T(K,K)d\lambda\le-1/(180\kappa L_0)$, dimension length$^{-3}$. Minimum normalized coupling is **one by stipulation**. In the zero benchmark $\Lambda=0$, scalar, spinor and vector counts are all zero under either counting convention; finite curvature counterterms vanish. No nonzero coefficients, sign prescription beyond the stated Einstein sign, field coupling, state or subtraction scheme are inferred. The required density is between $-25/(8\pi\ell_P^2 L_0^2)$ and zero, attaining at least the negative magnitude $1/(8\pi\ell_P^2 L_0^2)$ somewhere. The zero-model pulse is not vacuum. Absent sourced matter, $\mathcal D=G-\mathcal Q$ in matched geometric units is a **residual**; its NEC would require $\mathcal Q(K,K)\le G(K,K)<0$ where $\mathcal P<0$, not a tensor norm comparison.

| Tensor or object on its full stated domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar screens | undefined | undefined | undefined | undefined |
| Stipulated zero model in either geometry | saturated | saturated | saturated | saturated |
| Flat $G$, zero stress, zero-model residual | saturated | saturated | saturated | saturated |
| Pulse $G$ and zero-model residual | fails | fails | fails | fails |
| Required pulse total under the stated law | fails | fails | fails | fails |
| Unspecified model and corresponding residual | unknown | unknown | unknown | unknown |
| Physical source without a law | unknown | unknown | unknown | unknown |

A single negative null contraction defeats global NEC, hence WEC and SEC by continuity to null directions, and DEC through WEC. Zero uses the non-strict conventions. No residual NEC or self-consistent quantum counterexample is established.

| Request | Disposition on this digest |
|---|---|
| R18a | Closed §3: heading, tie and vacuity correct. |
| R18b, R18b.1 | Optional equality, infimum, half-margin and boundary existence checked in §2 of this report; analytical only. |
| R18c, R18d, R18d.1 | Closed: positive parameters, scaled mismatch even for equal velocities, product not unscaled integral; sign somewhere versus prescribed; scalar addition versus actual transverse trace. |
| R18P1/P07f-P1 | Draft §§4.1–4.3 supply the previously missing application on one escaping geometry, including arbitrary qualifying scales and both moving arms. Accept analytically, not as a formal, stability or matter result. |
| R18P2/P07f-P2 | Numerical abstract passes: illustrative $\delta/R=1/2$ versus actual $1/6$, $M=2,r=13/12$, full chart, normalized cost, $10^{16}\ell_P$ and failed pointwise test. One notation table and numbered references present; fix R18v4C2. |
| R18M4.1/R18v3P1 | Closed §4.5: constant conversion and corrected algebraic counterexample. Radial variable-factor exception is separate. |
| R1/S12b | Partial: source, pin, chronology, definition and tensor checks above; historical artifacts and independent replay still missing. |
| R2/S10b; R3; R5 | Zero benchmark and energy table only; no field dictionary for nonzero content. Joint estimates survive with **R18v4C1 open**. |
| R4; R6 | Slab extends, full chart and achronality separately tested; no sphere or antipodal cut here. No residual-positive extension claim. |
| R7/S10a; R9/S10c | Keep as endpoint helper plus analytical example, outside FRW synthesis and stationary P05. No propulsion, priority or replay-pipeline claim. |
| S10d, S10e | Domain, formal scope, notation and comparisons distinguished, subject to the sign terminology above. S10.1–10 map respectively to R3, S10a, R9, R1/S12b, S12a–c/R8, R2, S10d, S10e, S11a–b and S10c. |
| R10–17, R19; S01a–c, S02a–d, S03a–e, S04a–d, S05a–d, S08a–d and historical refinements | Other manuscripts' FRW, anomaly, threshold, search and stationary-wall questions; no sibling disposition changed. |
| S11a, S11a.1; S11b, S11b.1–2 | Cosmology, Jordan-frame and order-reduction sources not premises here; unchecked for their own papers, no closure. |
| S12a; R8/S12c | Correctness calculation attached. Require a separate physical-relevance calculation on the same bytes and renew affected checks after changes. **Human QFT-on-curved-spacetime specialist review required before submission.** |

**Primary texts opened at the relevant arguments, draft numbering.**

[1] [Crandall–Ishii–Lions](https://arxiv.org/pdf/math/9207212), §3 p. 17 immediately before (3.9): the Hessian for half squared distance has identity diagonal and negative identity off-diagonal blocks at unit coefficient. Evaluating on $(r\xi,\eta)$ needs no viscosity theorem.

[2] [Olum](https://arxiv.org/pdf/gr-qc/9805003), pp. 4–6 Condition 1(i–ii), (3)–(8): surfaces with spacelike geodesics from their base points, isolated causal pair and genericity along the path. The expansion equation has negative null Ricci, and the argument opposes negative to nonnegative final expansion under WEC. Projection ties do not supply isolation.

[3] [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021), (2), (9), §2 Theorem 1 p. 6, §3 (16)–(17) and Theorem 2 pp. 12–13. Null convergence and genericity in both; I checked the **nonzero** sign at a point on every null geodesic in the [TeX source](https://arxiv.org/src/gr-qc/0007021) because text extraction loses the slash. The first assumes null completeness, both endpoints outside the larger compact region and causal but not chronological relation. The second assumes smooth conformal embedding with timelike boundary, strong causality and compact diamonds in the completion. Its relative boundary is for endpoints reachable through the interior; every connecting causal curve remains on the boundary. Not two finite cuts.

[4] [Graham–Olum](https://arxiv.org/html/0705.3193v2), §I Condition 1, §IV.1 Theorem 1, proof and following wormhole example, §IV.4 final paragraphs: conjectural self-consistent complete achronal ANEC, simple connectedness, asymptotic flatness, global hyperbolicity, genericity and departure/arrival order at null infinity. A homotopy restriction can hide timelike alternatives. Partial and complete integrals differ.

[5] [Fewster–Kontou](https://arxiv.org/html/1907.13604v1#S2.SS2), end §1 and §2.2 (18)–(22): time positive, curvature commutator, $G=-8\pi\mathcal T$, affine normal geodesic, fixed final point, initial shape term, parallel transverse sum with a weight from one to zero. Negative transverse derivative square there is not a sign to copy into the draft's signature.

[6] [Piccione–Tausk](https://arxiv.org/pdf/math/9905136), §2 pp. 3, 9–10, (1), (11), Theorem 2.7: commutator minus bracket, opposite order of the curvature inputs explains the plus sign; initial minus, terminal plus shape forms. Both endpoints normal, terminal tangent coverage by initial-submanifold Jacobi fields and a variation space containing their relevant subspace. This decomposition does not give the draft's null families.

[7] [Santiago–Schuster–Visser](https://arxiv.org/html/2105.03079v2), §2 (2.1) and following convention paragraph, (2.2)–(2.3), §3 (3.2), (3.19), §4 (4.1): smooth bounded flow and derivatives, unit lapse, Euclidean spatial slices, symmetric flow gradient, $G=8\pi\mathcal T$. Their density is the same trace difference divided by $16\pi$; *flow* rather than their ADM shift matches the draft. This is not an integrated line theorem.

[8] [P07f.1 summary](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) and [construction](../../logs/041-hourly-findings-posts-38453871.md#L45-L51): matched flat ends, full bounded causal competition, normal test, transverse control variations and common weight. They are internal attribution records; original attachments 235/1094, 236/1099, 237/1127 unchecked. No use of their broader claims as premises for the draft audit.
