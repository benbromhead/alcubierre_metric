<!-- review: physics 8e0acb887453dcc76d1d29b1020a6b4eee29ee887a9465a39aa0b3dc78781cd3 -->
# P07f · Physical-relevance review 9 · revision 5

**Independent agent verdict: accept the analytical geometry at the stated scope; retain as an internal helper. HOLD submission and any source-realization claim.** This is not peer review or Lean replay.

**Abstract.** The full causal comparison works on the entire smooth fixed-center pulse chart. In cut units $T=\delta=1$, $R=6$, $M=2$, $r=13/12$, the final-unit complete achronal line satisfies $-1/12<L_0\mathcal I<-1/18$, stronger than the screen estimate $L_0\mathcal I\le-1/180$. At $L_0=10^{16}\ell_P$ the simultaneous Eulerian curvature and two derivative bounds in Planck units are $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$; the pointwise relative second affine derivative test still fails. The zero-model Einstein benchmark needs a peak slice energy below $-2\cdot10^{16}\ell_P^{-1}$, and on the selected line the required stress has **no timelike rest frame** somewhere. It cannot be a single perfect fluid. No state, residual NEC or semiclassical counterexample follows. The two extra finite-budget penalties pass a **separate** analytical check; they are not in v5 or receipt 149.

## 1. Object, evidence and notation

I recomputed the [v5 draft](endpoint-deficit.md) SHA-256: `8e0acb887453dcc76d1d29b1020a6b4eee29ee887a9465a39aa0b3dc78781cd3`. The original evidence checkout has **v4**, `4727c47b4fcbb55ceab744cda69ff3fcc0510b6b9b754403fbaef5dac244dc7c`. I used [six-draft questions](../../logs/002-six-draft-review.md) `4003a69e8c58`, [request register](../../logs/003-review-requests.md) `f7b883ed0645`, [v3 decision](../../logs/049-review-endpoint-deficit.md) `b1d276cde115`, [v4 record](../../logs/20261228T160002Z.md#endpoint-review) `5e068d10cadfa9c78441f98acd108648453faa4a9a36ed111855951ec7a041d7` and the seven reports listed in §6. These original and staged evidence files matched. Prior verdicts do not transfer. The later journal cut is identified separately in §4.

| Symbol | Meaning here |
|---|---|
| $S,K_R,T,\delta,R,M$ | Endpoint relation, closed launch truncation, reference length, excess, launch cutoff, displacement ceiling |
| $r,u,L,e,n$ | Tilt, its excess $r-1$, maximum scaled norm, aligned direction, flow axis |
| $\xi,\eta,A,B,F,k$ | Initial and final velocity, initial and final acceleration, scalar primitive and derivative |
| $q,C,\gamma$ | Quartic test tilt and size; general tilt coefficient $uR/\delta$ |
| $g,\tau,\mathbf x,b,w,W,\chi,\rho$ | Metric, time, position, flow component along $n$, pulse, pulse maximum, radial cutoff, radius |
| $\nu,\mathsf B,\boldsymbol\pi,\boldsymbol P$ | Control, spatial flow Jacobian, adjoint, spatial geodesic momentum |
| $K,\lambda,a,\ell,E_i,Z_i,f,O$ | Affine tangent, affine parameter, time speed, affine cut separation, parallel transverse fields, spatial variations, common weight, transverse transport |
| $D_\mu,N_\pm,\mathcal R,\mathcal P,\mathcal I,I$ | Eulerian frame, axial null directions, curvature, null Ricci contraction, physical full affine integral, $L_0\mathcal I$ |
| $Q_\perp,H_\perp,s,y,\beta$ | Squared transverse flow gradient, transverse Laplacian, launch depth, incoming axial distance, axial flow derivative |
| $x,c,P,J,m_0,E$ | Reciprocal wall radius, cutoff in that variable, accumulated speed loss, wall quadratic integral, central unit kernel height, magnitude of peak negative slice integral |
| $L_0,\ell_P,G_N,G,\Lambda,\kappa$ | Cut length, Planck length, Newton constant, Einstein tensor, cosmological constant, gravitational coupling |
| $\mathcal T,\mathcal Q,\mathcal D,B_{\rm loc}$ | Total stress, geometric model term, residual, coefficient budget in the conditional test below |

## 2. Does the application follow?

**Scalar controls (§§1–4).** Maximizing on the truncation gets $L\ge T+\delta$. Projected improvement forces displacement at least $L-uR\ge T+\delta/2$ at the chosen tilt. Even equality puts the start strictly inside by the inclusive tail cap. There the two projected gains with positive weights $r,1$ must vanish. This is not global norm maximization. Two-sided feasibility gives the half-square second derivative $\|\eta-r\xi\|^2+Le\cdot(B-rA)\le0$. The final-minus-initial flux difference equals the projection; for unit velocities the square is $u^2+r\|\eta-\xi\|^2$. Duplicating one screen is allowed, not a curvature trace. Continuity forces a negative open subinterval, not a specified point: add to the primitive an endpoint-zero function with prescribed derivative there. Long linear interpolation makes an abstract integrand small with zero derivatives; a bounded oscillatory change need not vary slowly.

The ball and diagonal tie at $r=3$, with no required interior instance above it. The product at $5/4$ is $-9/8$. At $q=5/4$ the quartic rotation gives terminal speed $q+(1-q)=1$, projected acceleration difference $-(q-1)^2/C$ and integral sum $-1/(8C)$: sharp product $-1/8$, no unscaled uniform gap. Off $q$ the maximizing radius is positive and the two rotations remain feasible even at radius one. For $\gamma=3/4$ the boundary cannot beat the origin; a boundary win ties it. The translated ball can approach projection $2-\gamma$ from above, losing the half-margin for $\gamma>1/2$; for $\gamma>3/4$ a small centered ball loses even interiority. None is a physical optimum. In the translated Minkowski control the global inertial coordinate change leaves only $\Gamma^1_{\tau\tau}$ equal to minus the translation's second derivative, hence zero curvature. At full competition a displacement $2n$ remains possible at every radius and $5/2$ beats $9/4$; the old pair still has support but true affine ratio one. Restricting competitors would give a spurious physical deficit.

**Full relation (§§4.1–4.2).** The convolution adds five box half-widths on each side. The pulse has area one, peak two and support in $[3/32,29/32]$; the cutoff is constant through radius two and vanishes from three. For signature $-+++$, $g^{\tau\tau}=-1$ even when $b>1$. All causal graphs have velocity $bn+\nu$, $\|\nu\|\le1$ a.e.; conversely this entire control ball is feasible. Travel is at most two, so starts at six never touch the wall. The origin reaches $2n$ but translating that path by $-2n$ strictly improves the tilted norm. Compactness uses all bounded-start graphs: uniform limits preserve the 1-Lipschitz bound after subtracting the integrated drift, hence admissibility. The 3-Lipschitz bound and closed initial ball give compactness before taking endpoints.

At **every** qualifying interior maximum, launch changes of both signs at fixed control give $\boldsymbol\pi(0)=re$ for the adjoint ending at $e$; the launch along $e$ has output projection $r$, a necessary longitudinal test. Convex variation toward the normalized nonvanishing adjoint forces that control a.e. and thus a smooth representative. Differentiating time momentum $-a-bn\cdot\boldsymbol P$ cancels the explicit time derivative of the flow and the spatial momentum equation cancels the drift term. The remainder $da/d\lambda=-\boldsymbol P^T\mathsf B\boldsymbol P$ agrees with $a=\|\boldsymbol\pi\|$, $\boldsymbol P=\boldsymbol\pi$. The log-speed bound follows from $\int\|\mathsf B\|d\tau\le5$. Infinite flat tails have speeds $r,1$, not $1,r$.

**Domain tests.** A timelike bypass anywhere gives a timelike connection between line points strictly outside both cuts and bypass by extending and pushing up. The two exterior flat legs then have strict distance slack, decreasing the initial and increasing the final projection at the cuts. This contradicts full support at $13/12$. Independently, on the axial solution below, projection onto $n$ obeys a scalar speed inequality throughout both tails and core; a strict timelike loss persists by a bounded divided difference on any finite interval. A cut-only slab is extendible and truncates the affine line. The full chart admits continuation of causal paths with finite limiting time by bounded speed. For all geodesics normalize squared speed to $0,\pm1$; on each monotone excursion $|a|>1$, $\|\boldsymbol P\|^2/a^2\le2$. Integrating the log bound $10w$ from the datum or last unit crossing gives a uniform factor $\exp(10)$, **not** compounded at turns. Bounded velocities and smooth equations preclude a finite affine endpoint even for spacelike geodesics. Both full metrics are geodesically complete. An open proper image in a connected smooth equal-dimensional extension would have a boundary reachable from an interior point by a short geodesic in a convex normal neighborhood. Completeness and uniqueness forbid this. No lower-regularity or other-domain inextendibility conclusion.

**Screens (§4.3).** Removing the time component of each $fE_i$ modulo $K$ preserves the transverse Gram form and derivative square because $K$ is parallel and null. Differentiating $\boldsymbol\pi\cdot Z_i=0$ makes $\dot Z_i-\mathsf BZ_i$ perpendicular to $\nu$, hence the normalized two-sided control variation realizes just this linearization. Both arms use one weight and one fixed central time map. Commuting the derivatives of the identically zero action gives the negative tidal term and boundary $e\cdot(B-rA)$, with no connection correction at the flat cuts. Thus curvature enters the flux with a **plus sign**, the derivative square with a minus sign. Tracing the two independent transverse representatives gives (9) by the pre-unit Hessian; arbitrary weights do not generally produce unit screens. At $f=1$ they do, and $L\le2+6/12=5/2$ gives $I\le-2(1/12)^2/(5/2)=-1/180$. Both omitted tails vanish exactly. No generic ADM extension is being assumed.

**Selection (§4.4).** For any projection the speed is at most $1+w\chi$ evaluated at absolute projected position. Equality along the flow axis for the same scalar launch is feasible. Comparison is strict at the end after a positive-measure loss, even with a nonmonotone scalar right side, by the integrating factor for its bounded divided difference. The gain peaks at one at launch depth two with zero derivative there; adding $us$ rules out $s\le2$. Zero gain loses to the translated core path. So $y>0$ throughout, equality forces $e=\nu=n$ a.e. and the transverse offset is constant. Launch stationarity gives $\int_0^1\beta\,d\tau=\log r$ with $\beta=-w\chi'(y)\ge0$. On an open strict drop even a constant nonzero offset would lose. Hence every selected pair is axial. From $\dot a=-a\beta$ follows $\int a\beta\,d\tau=u$ and $1/r\le\ell/L_0\le1$. The forward sign in (12) gives $I=-2\int a\beta/y\,d\tau$ strictly between $-u$ and $-2u/3$. The central ray instead sees zero curvature. Initial-unit rather than final-unit normalization divides the integral by $r$.

**R18v5P1 · minor comparison, §5.** The abstract support relation need not isolate endpoints, but the actual example meets the stronger isolation test in [2]. Take small flat transverse disks in the collars through the selected endpoints. Any causal pair on them has the same two projections; it is inside the truncation and attains the maximum since its projected objective is already $L$. The preceding offset argument forces both endpoints on axis, hence the original pair. The disks contain their radial spacelike geodesics. Nonzero screen curvature on the line gives path genericity (contract the antisymmetrized generic tensor against a complementary null vector in each outer slot and screen vectors in the other two). So do not present mere failure of isolation in the abstract as a distinction for the pulse. The quantitative normalized whole-line bound, not just WEC failure, is the relevant comparison.

## 3. Tensor reduction, simultaneous scales and sources

With $D_0=\partial_\tau+b\partial_1$, $D_i=\partial_i$, $N_\pm=D_0\pm D_1$, take curvature commutator minus bracket and $G=\mathrm{Ric}-g\,\mathrm{Scal}/2$. Independently using the coordinate metric $g_{00}=b^2-1$, $g_{01}=-b$, $g_{ij}=\delta_{ij}$ for spatial indices, I get in the **frame** (see §5)

$$
 Q_\perp=b_2^2+b_3^2,\qquad H_\perp=b_{22}+b_{33},\qquad
 (G_{00},G_{01},G_{11})=(-Q_\perp/4,H_\perp/2,-3Q_\perp/4).
$$

Subscripts on $b$ are spatial partials. Consequently $G(N_\pm,N_\pm)=-Q_\perp\pm H_\perp$, and the 12 sectional term is $-b_2^2/4$. On axis $Q_\perp=0$, $H_\perp=2w\chi'(\rho)/\rho$; forward and reverse signs oppose at a strict active drop, not two oppositely signed complete integrals. The peak-pulse transverse mean-value witness has $\chi'=-1$ and both density and 12 sectional term $-1/L_0^2$. The bound $-25\le L_0^2G_{00}\le0$ is safe, not the attained minimum.

**R18v5P2 · source limit, not a failure of (11)–(13).** On that axial drop rotation symmetry decouples the transverse subspace. The mixed time–axis block of $G$ is $\left(\begin{smallmatrix}0&-H_\perp/2\\H_\perp/2&0\end{smallmatrix}\right)$ in cut units. Its eigenvalues are $\pm i H_\perp/2$; adding $\Lambda g$ and dividing by a positive coupling preserves the nonreal pair. All real eigenvectors are transverse. No single perfect fluid can supply the required total there, regardless of pressure sign. Boosting toward $N_+$ gives unbounded negative measured energy, not a small bound for all observers. This Type IV obstruction has precedents [14–15]; it does not exclude every exotic or quantum source. Retain the source hold even though the constant-law tensor is conserved. Compare the metric-first versus source-first distinction in [13].

**Absolute versus relative (§4.4).** Differentiating different boxes costs inverse width per order through four. At radius at least two the fourth Cartesian cutoff derivative costs at most $10^4+6\cdot10^3/2+3\cdot10^2/4+4\cdot10^2(3/4)+150/8<32^4$; lower orders fit as well. For the weighted coordinate jets the frame differentiation factor is at most $32(1+6\cdot8)=1568$. The commutator and connection bounds 64 and 96 give $2(1600)96+48(96)^2=749568$. Rank and remaining output order now pair correctly: $(4,1)$ costs $1600+32(96)=4672$, $(5,0)$ costs $1600+20(96)=3520$. This fixes v4's erroneous $5440<5000$. With $L_0^{-2-j}$ scaling the abstract numbers above follow jointly, not by sampling. At $L_0=\ell_P$ at least one component is Planckian. The lower witness bounds $\ell_P^j\|\nabla^j\mathcal R\|_\infty/\|\mathcal R\|_\infty$ from above by $5\cdot10^{-7},2.5\cdot10^{-19}$ for $j=1,2$ at the large scale. The flat control has zero absolute jets and undefined ratios.

Nearer-cut envelopes of orders zero to two for $\mathcal P=\mathrm{Ric}(K,K)$ integrate to $\ell,\ell^2/4,\ell^3/24$ times the respective supremum. Dividing $1/(180L_0)$ by those factors gives necessary floors. A fixed finite pointwise bound on $|\mathcal P''|/|\mathcal P|$ wherever nonzero implies the undivided inequality everywhere by continuity and on open zero sets. On sufficiently short intervals starting from flat data two integrations bound the supremum by strictly less than itself unless zero. Iteration contradicts (10) at every dilation. This does not test every invariant or every semiclassical expansion.

**Conversion (§4.5).** Set light speed and $\hbar$ to one, $G_N=\ell_P^2$. Under $G+\Lambda g=\kappa\mathcal T$, all other terms on the right, constant $\kappa=8\pi\ell_P^2$, the minimum normalized coupling is exactly one by stipulation. The metric term vanishes on null vectors. At the illustrative large scale (13) puts the required unweighted integral between about $-3.316\cdot10^{-19}$ and $-2.210\cdot10^{-19}$ in $\ell_P^{-3}$; the transverse mean-value density at $\Lambda=0$ is $-1/(8\pi\ell_P^2L_0^2)$, about $-3.979\cdot10^{-34}\ell_P^{-4}$. In the benchmark scalar, spinor and vector counts are all zero in either counting convention, all finite curvature counterterms are set to zero, $\Lambda=0$, $\mathcal Q=0$. There is no nonzero anomaly sign prescription, state, subtraction choice beyond that stipulation or dynamical minimum to infer. This is **not** vacuum.

For a variable positive factor the $-1,+2$ stress bumps with factors $3,1$ have sums $+1$ unweighted versus $-1$ weighted. But here $\mathcal P\le0$ pointwise on the line; continuous positivity gives $\mathcal I/\kappa_{\min}\le\int\mathcal T(K,K)d\lambda\le\mathcal I/\kappa_{\max}<0$ via extrema on the strip. No universal floor. With separately conserved stress, constant $\Lambda$ and smooth time-only coupling, Bianchi requires $\mathcal T(\nabla\kappa,\cdot)=0$. Nonzero derivative forces zero Eulerian row on the entire slice. The exterior then requires $\Lambda=0$ and a transverse wall point rules it out on each active slice. This does not cover exchange or general spatial dependence.

**A conditional residual test (review inference only).** $\mathcal D=G-\mathcal Q$ in geometric units is a **residual**, not realized matter. Its NEC requires $\mathcal Q(N_+,N_+)\le G(N_+,N_+)$ at the axial drop. Somewhere $\beta\ge\log r$ in unit time, so $G(N_+,N_+)<-2\log r/(3L_0^2)$. Suppose, additionally, the model contraction is only $\ell_P^2$ times a sum of products of two curvature components or components of the second covariant derivative of curvature, with absolute coefficient sum at most $B_{\rm loc}$ **after** expanding contractions in this frame. Its absolute value is at most $2.5\cdot10^{13}B_{\rm loc}\ell_P^2/L_0^4$. Thus residual NEC at the large scale requires $B_{\rm loc}>2\log(13/12)10^{32}/(3\cdot2.5\cdot10^{13})>2.13\cdot10^{17}$. This necessary bound is not sufficient, not a species count, and does not apply to unknown state-dependent, nonlocal or lower-order contributions.

| Full-domain object | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar endpoints and flux | undefined | undefined | undefined | undefined |
| Stipulated zero model in either geometry | saturated | saturated | saturated | saturated |
| Flat control $G$, zero total and zero-model residual | saturated | saturated | saturated | saturated |
| Pulse $G$, zero-model residual and $G+\Lambda g$ | fails | fails | fails | fails |
| Required pulse total under the positive law | fails | fails | fails | fails |
| Unspecified model $\mathcal Q$ | unknown | unknown | unknown | unknown |
| Corresponding unspecified residual $\mathcal D$ | unknown | unknown | unknown | unknown |
| Independently realized material stress absent a law | unknown | unknown | unknown | unknown |

The negative null witness is already in the open pulse slab; attaching flat ends does not repair it. WEC and SEC imply NEC by the null limit, DEC implies WEC. These are global failures, not negativity everywhere. For the isolated geometric term $\Lambda g$ NEC saturates, WEC and DEC hold iff $\Lambda\le0$ and SEC iff $\Lambda\ge0$ in four dimensions; moving it across the equation reverses that sign convention.

## 4. Wall cost and separate P07f.14a–b attack

**In v5 §5:** the spatial volume element is Euclidean, and the weighted transverse fraction integrates over angles to $8\pi/3$. For the benchmark only,

$$
 J=\int_2^3 y^2\chi'(y)^2dy,\qquad E=\frac{L_0W^2J}{12G_N}.
$$

The slice integral at peak is $-E$, not ADM mass, conserved charge, or apparatus cost. Cauchy–Schwarz uses $\int_2^3y^{-2}dy=1/6$, so $J>6$ because the equality derivative cannot match the constant regions smoothly. Tapering and renormalizing that derivative approaches the infimum. At $W=2$ the magnitude exceeds $2L_0/G_N$ at every scale and grows linearly at fixed shape. Neither the sign nor the magnitude describes the total over infinite space for nonzero $\Lambda$.

**Outside v5:** only [29 December, lines 1–29 including LF](../../logs/20261229T070002Z.md#two-different-costs-of-approaching-the-wall-limits), SHA-256 `f97f5f5bc3f471ba167dae887f634f700cfd8ee3024616c9779b9f2283499bef`, ending “No claim of external priority.” I checked the radial unit-mass nonnegative pulse and smooth monotone compact wall assumptions of [11], not general shifts. For an interior optimizer at arbitrary $u>0$, launch depth must exceed two by the gain test. Zero gain loses to the boundary at six for an interior launch. Thus the same strict-drop, stationarity and offset arguments apply; existence is not automatic for every tilt. Concentrating a smooth drop near either edge at $u=1/12$ preserves interiority and squeezes the corresponding limit, but not at bounded derivative or slice cost.

On the wall $x=1/y$ increases at $(1+w\chi)/y^2$, $c(x)=\chi(1/x)$ increases from zero to one, $P=r-a$ increases from zero to $u$. Extending $P$ constantly outside the visited interval loses no active derivative. With primes now denoting $x$ derivatives,

$$
 P'=aw c'/(1+wc),\quad J=\int_{1/3}^{1/2}(c')^2 dx,\quad I=-2\int_{1/3}^{1/2}x\,dP.
$$

In particular $[a(1+Wc)]'=a c'(W-w)/(1+wc)\ge0$ also off the visited interval with $w=0$. End values $r,1+W$ give $1+W\ge r$, $c\ge P/(Wa)$ and $1-c\ge(1+W)(u-P)/(Wa)$. This checks the speed direction and the **remaining** rather than elapsed drop at the inner edge.

Integrating by parts, outer and inner gaps are respectively $2\int(u-P)dx$ and $2\int Pdx$. Cauchy–Schwarz times $J$ bounds each below by twice the square of the corresponding square-root weight integrated against $dc$. For the decreasing weight move the derivative to the weight, then insert the lower bound on $c$; for the increasing weight use $1-c$ instead. Boundary terms vanish and monotone Stieltjes integration handles flat pieces without division by $P'$. Changing variables to accumulated loss $p$ yields lower gaps $2A_{\rm out}^2/(W^2J)$ and $2A_{\rm in}^2/(W^2J)$ with

$$
 A_{\rm out}=r\int_0^u\frac{\sqrt{u-p}}{(r-p)^2}dp=r\arctan\sqrt u-\sqrt u,
$$
$$
 A_{\rm in}=(1+W)\int_0^u\frac{\sqrt p}{(r-p)^2}dp=(1+W)\left(\sqrt u-\frac{\operatorname{artanh}\sqrt{u/r}}{\sqrt r}\right).
$$

Substitute $u-p$ or $p$ equal to a square, respectively. Each numerator strictly exceeds $2u^{3/2}/(3r)$ by $r-p<r$ for $p>0$ and $1+W\ge r$. Each thus improves its side of $8u^3/(9r^2 W^2 J)$; both together improve the minimum-gap exclusion. No optimum constant proved. **R18v5P3 · journal wording only:** “independently imply” should mean each implies its corresponding side, not that either alone controls both limits. Use $I=L_0\mathcal I$ throughout this comparison; divide gaps by $L_0$ in physical units.

The four independent unit boxes give the reflected lower-tail CDF $[(4-|t|)_+^4-4(2-|t|)_+^4]/384$ for $t\le0$ by inclusion–exclusion. Differentiate before averaging with the unit mollifier. Each centered box average preserves even decrease by its edge derivative. Thus with $U$ distributed by that mollifier, $m_0=\mathbb E[(32-12U^2+3|U|^3)/96]$ and the **attained** minimum is $L_0^2G_{00}=-100m_0^2$ at the midpoint transverse wall, radius $5/2$. The decimal below is only an estimate.

## 5. Independent executable checks

I ran these functions in isolated JS eval (Bun); reproduction command: save the block as `check.js` and run `bun check.js`. No packages, imported project code, source files or proof inference. First calculation: independent first-kind Christoffels and lowered coordinate curvature $R_{abcd}=g(\mathcal R(\partial_c,\partial_d)\partial_b,\partial_a)$, contracting with the inverse metric before changing frames. Jet order: four first derivatives then ten symmetric second derivatives, including time. The tested differences are polynomials of degree at most two jointly in these jets and at most eight in the undifferentiated flow: two first-kind factors contribute at most two, the inverse metric in the curvature formula two, and the Ricci contraction plus trace or two frame factors at most another four. Nine distinct flow values suffice. Values are small dyadic rationals; the zero jet, signed basis and pair sums test all quadratic coefficients. Second calculation: direct midpoint convolution (reflect each CDF term **before** averaging), RK4 for incoming distance, integrated $\beta$ and initial-unit integral, then final-unit rescaling. Bisection on a bracket tests **one stationary candidate**, not uniqueness or global optimality. Independent quadrature with $p=ut^2$ or $u-p=ut^2$ removes the endpoint roots. No error enclosures.

```js
function metricCheck() {
  const I=[0,1,2,3], sum=f=>I.reduce((s,i)=>s+f(i),0);
  let n=0,err=0;
  function sample(b,j) {
    let h=I.map(()=>Array(4)), k=4;
    for(let i of I)for(let t=i;t<4;t++) h[i][t]=h[t][i]=j[k++];
    const inv=[[-1,-b,0,0],[-b,1-b*b,0,0],[0,0,1,0],[0,0,0,1]];
    function d(a,c,i,t) {
      let z=t===undefined?j[i]:h[i][t];
      if(a+c===1)return -z;
      return a+c===0?2*(b*z+(t===undefined?0:j[i]*j[t])):0;
    }
    const H=I.map(m=>I.map(i=>I.map(t=>(d(m,t,i)+d(m,i,t)-d(i,t,m))/2)));
    const R=(a,v,c,z)=>(d(a,z,v,c)+d(v,c,a,z)-d(v,z,a,c)-d(a,c,v,z))/2+
      sum(m=>sum(l=>inv[m][l]*(H[m][z][a]*H[l][c][v]-H[m][c][a]*H[l][z][v])));
    const ric=(i,t)=>sum(a=>sum(c=>inv[a][c]*R(a,i,c,t)));
    const s=ric(0,0),t=ric(0,1),v=ric(1,1),tr=-s-2*b*t+(1-b*b)*v+ric(2,2)+ric(3,3);
    const q=j[2]**2+j[3]**2, lap=h[2][2]+h[3][3];
    const val=[s+2*b*t+b*b*v+tr/2,t+b*v,v-tr/2,R(1,2,1,2)];
    const want=[-q/4,lap/2,-3*q/4,-(j[2]**2)/4];
    err=Math.max(err,...val.map((x,i)=>Math.abs(x-want[i]))); n++;
  }
  const zero=()=>Array(14).fill(0);
  for(let b=-4;b<=4;b++) {
    sample(b,zero());
    for(let i=0;i<14;i++) {
      for(let sign of [-1,1]) {let j=zero(); j[i]=sign; sample(b,j)}
      for(let t=0;t<i;t++){let j=zero(); j[i]=j[t]=1; sample(b,j)}
    }
  }
  console.log(n,err);
}
function pulse(N){
  const M=N/4, u=1/12, r=1+u, W=2;
  let norm=0, wt=[], U=[];
  for(let i=0;i<M;i++){let v=(2*i+1)/M-1; U.push(v); wt.push(Math.exp(-1/(1-v*v)));norm+=wt[i]}
  function box(z,p){
    if(Math.abs(z)>=5)return p===4&&z>0?1:0;
    let total=0;
    for(let i=0;i<M;i++){
      let t=Math.abs(z-U[i]);
      let a=(Math.max(4-t,0)**p-4*Math.max(2-t,0)**p)/(p===4?384:96);
      total+=wt[i]*(p===4&&z>U[i]?1-a:a);
    }
    return total/norm;
  }
  const chi=y=>box(25-10*y,4), m=y=>10*box(25-10*y,3);
  const w=Array.from({length:2*N+1},(_,i)=>2*(box(16*i/N-8,4)-box(16*i/N-24,4)));
  function ray(s){
    let y=s,H=0,F=0;
    function rhs(i,z,h){let d=w[i]*m(z);return [-(1+w[i]*chi(z)),d,-2*d*Math.exp(-h)/z]}
    for(let i=0;i<2*N;i+=2){
      const step=(k,l,a)=>rhs(i+l,y+k[0]*a/N,H+k[1]*a/N);
      let A=rhs(i,y,H),B=step(A,1,.5),C=step(B,1,.5),D=step(C,2,1);
      const avg=j=>(A[j]+2*B[j]+2*C[j]+D[j])/(6*N);
      y+=avg(0);H+=avg(1);F+=avg(2);
    }
    return [Math.exp(H)-r,r*s-y,Math.exp(H)*F];
  }
  let lo=2.4, hi=2.8;
  if(!(ray(lo)[0]<0&&ray(hi)[0]>0))throw Error('bracket');
  for(let i=0;i<35;i++){const s=(lo+hi)/2;if(ray(s)[0]<0)lo=s;else hi=s}
  const s=(lo+hi)/2,[,L,F]=ray(s);
  let J=0, A=0, B=0;
  for(let j=0;j<4*N;j++){
    let t=(j+.5)/(4*N),y=2+t, p=u*t*t;
    J+=(y*m(y))**2/(4*N);
    A+=2*Math.sqrt(u)*p*r/(1+p)**2/(4*N);
    B+=2*Math.sqrt(u)*p*(1+W)/(r-p)**2/(4*N);
  }
  const a=r*Math.atan(Math.sqrt(u))-Math.sqrt(u);
  const b=(1+W)*(Math.sqrt(u)-Math.atanh(Math.sqrt(u/r))/Math.sqrt(r));
  const gap=v=>2*v*v/(J*W*W);
  console.log(N,[s,L,F,J,-(m(2.5)**2),W*W*J/12,A,a,B,b,gap(a),gap(b),8*u**3/(9*r*r*W*W*J)].map(x=>x.toFixed(10)).join(' '));
}
metricCheck(); pulse(256); pulse(512);
```

Observed output: jet count and max error; then steps, launch, scaled norm, $I,J$, minimum density in geometric units, $G_NE/L_0$, outer quadrature/primitive, inner quadrature/primitive, outer/inner/old lower gaps.

```text
1080 0
256 2.5835192685 2.2103834756 -0.0721048692 14.2268766020 -10.0045856084 4.7422922007 0.0157793390 0.0157793420 0.0451183378 0.0451183512 0.0000087506 0.0000715430 0.0000077021
512 2.5835192791 2.2103834768 -0.0721048695 14.2268770284 -10.0045861932 4.7422923428 0.0157793413 0.0157793420 0.0451183478 0.0451183512 0.0000087506 0.0000715430 0.0000077021
```

## 6. Formal boundary, access and chronology

I compared [Challenge](../proofs/achronal-endpoint-deficit/Challenge.lean) `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617` with [Main](../proofs/achronal-endpoint-deficit/src/Main.lean) `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61`. Lines 1–46 match, as do 51–65 against 106–120. Lines 7–18: Euclidean triples, scaled subtraction, closed truncation, support on **all** supplied pairs. Lines 22–46: local two-sided feasibility, global first derivatives, unit speeds and their derivatives at zero, ordinary primitive derivatives even at the endpoints and continuous integrand on the closed interval. Orthogonality at both ends is for existence. Positive parameters, inclusive escape, every aligned interior maximizer at every tilt above one in the premise, one selected tilt and any two screens on any ordered common interval in the estimate agree with §§1–2. Main 48–101 proves second nonpositivity and one-arm FTC estimate; 121–174 selects, obtains existence and adds. Challenge 66 is the frozen stub. The comparator target ends at the weak product inequality; strict sign is arithmetic. **None** of the metrics, source interpretations, examples, alternative tilts or journal arguments are in that root.

All seven exported input digests matched [checksums](../proofs/achronal-endpoint-deficit/SHA256SUMS) and [receipt](../proofs/achronal-endpoint-deficit/receipts.json) `2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e`. Statements imports only Mathlib. [Comparator](../proofs/achronal-endpoint-deficit/comparator.json): Challenge/Main, `Arrival.advance` only, nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. Run-file configuration and matched sidecar reported. Lean `leanprover/lean4:v4.35.0`; [manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) `51a793214f201a59cf2253999aea110893803cf07ecb52b2272995a536cafc25` resolves Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matching Lake request and export HEAD despite historical warning about input tag `v4.35.0`. Resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`.

**Order, UTC.** [Report 2](endpoint-deficit.review2.md) is secondary evidence for creation 12 Dec 2026 05:56:51 → submission 186 at 06:00:47, no errors/sorries and the three axioms. The export records 149 at 06:00:52–06:01:52, plain accepted exit 0, reported nanoda and lean-default. I checked anonymous public metadata and raw bytes:

* [06:17:31 v1](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) `a7f5001c` and [report 1](endpoint-deficit.review.md) `b548110d` → [08:25:07](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) report 2 `184693d1` and [3](endpoint-deficit.review3.md) `9b030a90` on v1.
* [09:11:40 joint statement/proof backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit) → [11:11:33](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/achronal-endpoint-deficit) → [19:14:16 v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) `8dc0118a`, no matched pair established.
* [13 Dec 06:19:18 v3](https://github.com/benbromhead/alcubierre_metric/commit/eb79c1fb37feda5a49d209203fc367d55c52df20) `cdbfa91a`, [4](endpoint-deficit.review4.md) `d7fe9ccc` and [5](endpoint-deficit.review5.md) `ef10f134` → [28 Dec 16:28:42 v4](https://github.com/benbromhead/alcubierre_metric/commit/6fc3975a895d0803188042586b14d4a786ed36bb) `4727c47b`, [6](endpoint-deficit.review6.md) `59cf82ad` and [7](endpoint-deficit.review7.md) `c1fad151` → local v5.

All nine archive files matched at backfill, `2241023`, v3 and v4; public historical report bytes and v4 journal also matched. No authenticated public challenge-first sequence, exact historical import tree, checker builds or complete run logs: these artifacts are internal-only or unavailable, the historical run **not independently replayable from the extract**. The [replay guide](../proofs.md) describes a fresh check, not evidence it happened. I ran no proof job. No priority, human approval or v5 publication inferred.

## 7. Request decisions on this digest

| Request | Disposition |
|---|---|
| R18a | §3 all-scale heading, tie and vacuity pass. |
| R18b | Optional equality and lack of unscaled gap pass analytically. |
| R18b.1 | Tilt endpoint, infimum versus attainment and loss of interiority pass. |
| R18c | Positive data, scaled mismatch even at equal velocities and product in abstract pass. |
| R18d | Negative somewhere versus prescribed point passes. |
| R18d.1 | Duplicated estimate not trace; unrestricted flat control fails escape. |
| R18P1 / P07f-P1 | .1 full compact competition, .2 clock and bypasses, .3 feasible common screens and .4 conditional interpretation pass for this one pulse only. |
| R18P2 / P07f-P2 | One notation table, numbered references, illustrative ratio $1/2$ versus actual $1/6$ pass. See R18v5P1 for closer overlap. |
| R18M4.1 / R18v3P1 | Constant-law unweighted transfer passes, variable case separately qualified. |
| R18v4C1 / R18v4P1 | Corrected rank/order pairing checked; all quoted regime bounds survive. |
| R18v4C2 | Flow equals minus the ADM shift of [7]; now explicit. |
| R18v4P2 | Abstract now names the exact affine derivative test and separates global suprema. |
| R18v4P3 | Average-only warning, signed exception and conservation now distinguished. |
| R18v4P4a | [9] directional and slice comparisons pass. |
| R18v4P4b | [10] initial normalization, finite ray windows and projected paths distinguished. |
| R18v4E1 | Journal only: [11] states the two narrow-wall runs used 2048 steps; not a v5 premise or independently reproduced here. |
| R18v5P1 | Minor, compare actual isolated disks, not just the weaker abstract support relation (§2). |
| R18v5P2 | Source realization held; no single perfect fluid at the axial defect (§3). Not a refutation of a geometry-only claim. |
| R18v5P3 | Minor, separate journal only: pair the two one-sided comparisons (§4). |
| R1 / S12b | Partial: public bytes, chronology, definition map and independent tensor calculation above; independent pinned clean replay and historical authentication open. |
| R2 / S10b | Zero-count dictionary, physical units, minimum and scales pass only for the benchmark. |
| R3 | Joint absolute and global ratio bounds pass; specified pointwise relative test fails. No inference to A02. |
| R4 | Slab extends; whole chart complete, smooth same-dimensional extension excluded separately. |
| R5 / S01d | Residual terminology and tensor statuses pass. Unknown matter remains unknown. |
| R6 | Full competition and achronality tested; no round sphere or antipodal cut applies. |
| R7 / S10a | Exclude from FRW synthesis. |
| R9 / S10c | Not P05, propulsion, cosmological classification or a replay pipeline. |
| S10d / S10e | Scope, domains, terminology, tables and numbered comparisons checked. |
| S12a | Physics half with independent calculations only; require separate correctness calculation on the same hash and renew affected checks on changes. |
| R8 / S12c | **HOLD. Human QFT-on-curved-spacetime specialist review required before submission.** |

S10.1–10 correspond respectively to R3, S10a, R9, R1/S12b, S12a–c/R8, R2, S10d, S10e, S11 and S10c. S11a, a.1, b, b.1, b.2, b.2a–b, b.3–4 concern early cosmology, order reduction and other source models; unchecked here, no closure. R10–17, R19, S01a–c, S02a–d including d.1, S03a–e, S04a–d, S05a–d, S08a–e concern sibling metrics, coefficients, searches and thresholds. No sibling disposition changed. I checked the draft's local link targets and named headings, line ranges in the underlying files, both table widths and absence of patch-prefixed lines. Its 17 external links returned HTTP 200, including the cited HTML fragment IDs where used.

## 8. Primary comparisons opened at the cited passages

[1] [Crandall–Ishii–Lions](https://arxiv.org/pdf/math/9207212), §3 p. 17 just before (3.9): unit half-distance Hessian with identity diagonal and negative identity cross blocks on $(r\xi,\eta)$. No viscosity result needed.

[2] [Olum](https://arxiv.org/pdf/gr-qc/9805003), pp. 4–6 Condition 1(i–ii), (3)–(8): radial spacelike geodesics on the two surfaces, isolated causal pair, genericity on that path, negative Ricci term and opposing final expansion signs under WEC. See R18v5P1; this does not give (13).

[3] [Gao–Wald](https://arxiv.org/html/gr-qc/0007021v2), (2), (9), §2 Theorem 1 and §3 (16)–(17), Theorem 2: both use null convergence and global null genericity. The first adds null completeness with both events outside the enlarged compact set, causally but not chronologically related. The second instead uses smooth conformal embedding with timelike boundary, strong causality and compact diamonds in the completion; its relative-boundary arrivals connect only on that boundary. The pulse fails convergence and has flat rays missing all curvature.

[4] [Graham–Olum](https://arxiv.org/html/0705.3193v2), §I Condition 1, §IV.1 Theorem 1, proof and wormhole example, §IV.4 last two paragraphs: self-consistent achronal ANEC is conjectured. Simple connectedness, asymptotic flatness, global hyperbolicity, genericity and ordering at null infinities differ from finite cuts. Homotopy restriction can hide a bypass; segment integrals need not give whole-line signs.

[5] [Fewster–Kontou](https://arxiv.org/html/1907.13604v1#S2.SS2), §1 conventions and §2.2 (18)–(22): time-positive signature, commutator curvature, $G=-8\pi\mathcal T$, affine normal geodesic, fixed final point, initial shape term, parallel transverse sum with weight one to zero. Not two moving endpoint families.

[6] [Piccione–Tausk](https://arxiv.org/pdf/math/9905136), §2 pp. 3, 9–10, (1), (11), Theorem 2.7: same commutator sign, reversed first curvature arguments, initial minus and final plus shape terms. Their decomposition assumes normal endpoints, terminal tangent coverage by initial-submanifold Jacobi fields and a space containing the relevant Jacobi subspace.

[7] [Santiago–Schuster–Visser](https://arxiv.org/html/2105.03079v2), (2.1) and following paragraphs, (2.3), (3.2), (3.19), (4.1): smooth bounded flow and derivatives, unit lapse, flat slices, symmetric gradient, normal density $G_{00}/(8\pi)$ in geometric units. The flow, not their ADM shift, agrees.

[8] Internal [P07f.1 summary](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) `c0b8a143` and [construction](../../logs/041-hourly-findings-posts-38453871.md#L45-L51) `b73a219a` record the earlier common-weight comparison and control route. Original attachments 235/1094, 236/1099 and 237/1127 unchecked; no generalization inferred.

[9] [Lobo–Visser](https://arxiv.org/html/gr-qc/0406083v2#S2.E13), §II (1)–(2), §II.1 (4)–(5), (10)–(13), (15)–(16): $G_N=1$, positive $8\pi$ conversion, translating center tied to velocity. Matching spatial jets reproduces the Eulerian density, volume integral and axial null pair, not the selected integral. Averaging directions cancels the Laplacian.

[10] [Le](https://arxiv.org/html/2602.18023v6#S3.SS5), (8), §3.5 (35), [Table 8(a–b)](https://arxiv.org/html/2602.18023v6#S3.T8): $G/(8\pi)$ effective tensor, initial Eulerian frequency one; finite numerical geodesic windows, neither omitted tail bounded. Separate coordinate-path projections need not be tangents. No numerical minimum transfers.

[11] [28 December analytical record](../../logs/20261228T160002Z.md#which-line-is-selected), P07f.7–15, especially .8–11, .11a, .12–15. Internal evidence, not certification. Its surrogate narrow-wall examples and separate uniqueness discussion are not inputs to the review calculation.

[12] [Bobrick–Martire](https://arxiv.org/html/2102.06824#A1.SS3), Appendix A.3 (27)–(29) and following solution: same signed slice functional, Euler–Lagrange equation for constant radius-squared times slope, inverse-radius tail with decay at infinity. Not smooth compact matching or a speed-loss moment constraint.

[13] [Le, source-consistent shells](https://arxiv.org/html/2605.25417v2#S9.SS0.SSS0.Px6), §2 B–C (1)–(2), §3.2 (4)–(5), §9 geodesic diagnostic and Fig. 5: distinguishes defining $G/(8\pi)$ from a prescribed source. Plus-shift convention, nontrivial spatial metric and lapse, sampled positive integrals for other shell data, not a theorem about this optimizer.

[14] [Rodal](https://arxiv.org/html/2512.18008), §3 (8), (11)–(12), §4 discussion of the Alcubierre axial cut, Fig. 6(a,c): same minus-flow metric convention, coupling explicit, numerical Type IV comparison. Do not transfer “all radii” to this compact pulse with flat regions.

[15] [Martín–Moruno–Visser](https://arxiv.org/html/1802.00865v2), (21)–(24), §4.4: their contravariant off-diagonal flux is minus our covariant mixed entry. Complex eigenvalues preclude a causal eigenvector. Transverse pressures need not vanish here; this is Type IV, not necessarily its stripped core. No claim of external priority.
