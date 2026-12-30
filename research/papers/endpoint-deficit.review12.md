<!-- review: correctness 83f004d50b2b9bb3c2051a54f8664bb8a81b30179484fb194311917abcb9c110 -->
# P07f · Correctness review 12 · revision 7

**Independent correctness agent verdict: accept the scoped implication and analytical application as an internal helper. HOLD submission, replay claims and matter realization.** The v6 reverse acceleration was wrong; the v7 correction is right. I find no outstanding mathematical defect in the stated bounds. The journal results below pass separately. They are not part of v7 or receipt 149. This is not peer review.

**Abstract.** The Euclidean constant $-1/8$ at $\delta/R=1/2$ is sharp for a product. The compact pulse uses unit cuts, $T=\delta=1$, $R=6$, $M=2$, $r=13/12$. Its final-unit complete achronal line has $-1/12<L_0\mathcal I<-1/18$, stronger than $L_0\mathcal I\le-1/180$. At $L_0=10^{16}\ell_P$, Eulerian Planck bounds through curvature derivative order two are $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$ together; no finite pointwise relative second-affine-derivative bound holds for the null contraction. With constant $8\pi\ell_P^2$ the required total violates all four conditions. Separately, the peak axial event costs about $20.0892/L_0^2$ to repair all four, versus $2.5304/L_0^2$ for a rest frame. The DEC/NEC repair ratio has no finite upper bound on this pulse. These are algebraic perturbations, not sources.

## 1. Evidence and notation

I hashed [v7](endpoint-deficit.md) at SHA-256 `83f004d50b2b9bb3c2051a54f8664bb8a81b30179484fb194311917abcb9c110` and compared actual [v6](https://github.com/benbromhead/alcubierre_metric/blob/63f9dcbb3f2f5e30d6006ee4e5a8b92ddae38715/research/papers/endpoint-deficit.md) `68517157310cd5499a3b7c4cd560c0cadf606ab04d6a37c181bd7c2735cd69c4`. [Report 10](endpoint-deficit.review10.md) `a928ef83324c94a99884b24e34089a5bf4fb9b08ed55e22270ef27080ece9591` tested the trace but not the disputed longitudinal term. [Report 11](endpoint-deficit.review11.md) `b00738e7d3f6e9e1c312cec27e1f1bae2d4346f5de2e0b7ab76bd8f77edcbc93` correctly objected. No verdict inherited.

Requests: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [029:13](../../logs/029-draft-and-request-reconciliation.md#L13), [049](../../logs/049-review-endpoint-deficit.md) `b1d276cde115`, [11–12] and [16] lines 219–281. SHA prefixes here and below refer to SHA-256. Separate evidence:

* [16] [Dec 30 03:00](../../logs/20261230T030002Z.md#additional-analytical-findings) `fbb124a052cfa849434a66223187d56952c1928c36e27af1d7c98ac4d194f9d5`. Lines 1–34 and 1–46 including LF match `5f493d5709a4` and `643f77000624`; lines 47–64 add .14h, .17b, .18b–c.
* [17] [Dec 30 18:00](../../logs/20261230T180002Z.md#L1-L19) **only lines 1–19 including LF**, SHA-256 `78fc2056ee737e59fd936ebbfd0ddc6cf3d104bbbc6f5a1761ce07c9a5c5c8d2`, .21–21b.

| Symbol | Meaning here |
|---|---|
| $S,K_R,T,\delta,R,M$ | Relation, truncation, baseline, excess, cutoff, travel ceiling |
| $r,u,L,e,n,\gamma$ | Tilt, tilt excess, selected norm, support direction, axis, coefficient $uR/\delta$ |
| $\xi,\eta,A_0,B_0,F,k_0,q,C$ | Endpoint velocities and accelerations, primitive and density, quartic scale and size |
| $\tau,\lambda,K,\alpha,\ell,\mathcal R,\mathcal P,\mathcal I,I$ | Time, affine parameter, tangent, time speed, affine cut length, curvature, affine Ricci contraction, physical integral, $L_0\mathcal I$ |
| $w,W,\chi,B,\mathsf B,\nu,\pi$ | Pulse, height cap, radial cutoff, scalar flow, flow Jacobian, control, adjoint |
| $Z,\zeta,f,O,D_i,N_\pm,\varepsilon$ | Spatial variation, control variation, common weight, transverse transport, frame, axial null vectors, direction sign |
| $s,H,y,\beta,d_{\rm J}$ | Launch depth, gain, incoming radius, longitudinal flow derivative there, Jacobi scale |
| $G,G_N,\ell_P,L_0,\Lambda,\kappa,\mathcal T,\mathcal Q,\mathcal D$ | Einstein tensor, Newton constant, Planck length, cut unit, cosmological constant, coupling, required stress, geometric model and residual |
| $j,p,a,b,m,m_{\rm pk},z,\lambda_*,B_{\rm loc},D_{\rm loc}$ | Axial covariant flux, transverse pressure, their magnitudes, maximal wall slope, central kernel height, axial-plane weight, trial eigenvalue, coefficient budget and component factor |
| $x,l,D,c,P,J,J_0$ | Reciprocal radius, outer endpoint, reciprocal width, cutoff in that coordinate, speed loss, slope cost and budget |
| $g_o,g_i,h_o,h_i,t,A,B_t,k,\mu,V,E$ | Outer and inner gaps, relaxed weights, multiplier, two dual integrals, optimal slope factor, slope floor, relaxed value, outer excess |
| $X,d_N,d_D,\sigma,\mathsf g,\mathbf1_d$ | Absolute axial null component, NEC and DEC repair distances, LMI multiplier, frame metric, dimension-$d$ identity |

## 2. Endpoint theorem and countertests

* **R18c, v7 §§1–2 pass.** The origin and compactness give $L\ge T+\delta$. At $u=\delta/(2R)$ the selected displacement projects to at least $L-uR\ge T+\delta/2$. So does every projected dominator. The inclusive escape cap forces all these starts inside. There the end improvement plus $r$ times the launch saving is at most zero by maximality; both vanish. This is support against all of $S$, not norm maximality outside $K_R$.
* Two-sided local feasibility suffices by interiority. A positive second derivative of the squared norm at its stationary maximum would make the first derivative positive immediately to the right, contradicting the mean value theorem. The half-square gives $0\ge\|\eta-r\xi\|^2+Le\cdot(B_0-rA_0)$. The projection is $\int k_0$ by FTC; the unit square equals $u^2+r\|\eta-\xi\|^2$. One-sided feasibility would not do: move the leftmost unit-ball start inward at unit speed with the endpoint translated rigidly, giving zero accelerations. A singleton advance meets hypotheses 1–3 but has no unit variation.
* **R18a, §3 passes.** A winning translated ball wins on its branch, including ties. Its boundary circle gives matched unit tangents and both accelerations equal to the axis divided by the radius. The unit-ball value $2+u$ ties $2u$ at $r=3$, still an obligation there, none above. At $5/4$ the product is $-9/8$; the diagonal tail makes the full objective unbounded.
* **R18b passes outside the receipt.** For $r\ne q$ maximize $C-\rho^4+|q-r|\rho$ over radii $0\le\rho\le1$. The maximizing radius is positive, capped at one. Rotations keep both radii fixed even at saturation and the terminal velocity coefficient is $q+(1-q)=1$. At $r=q$ the quartic loss has zero second jet at the origin; only the angular term $-(1-q)^2/C$ remains per arm. At $5/4$ the product equals $-1/8$ for arbitrarily large $C$, excluding any uniform negative bound for the sum alone at fixed data.
* **R18b.1 passes.** At $\gamma=3/4$ the boundary upper bound equals the origin lower bound, so a boundary win forces a tie and there is an interior choice strictly beating the escape cap in projection. The extra boundary pair at $q=11/8$ attains two. For $\gamma=2/3$, offset $19/10$, radius $1/20$, translation $7/5$, the shifted ball beats the centered one by $1/30$ but projects below $3/2$. Shrinking the radius as the offset tends to two gives the unattained interior infimum $2-\gamma$ with appropriate translations. Above $3/4$ a centered radius below $2-3/(2\gamma)$ loses to the boundary alone. Universal interiority, existence and half-margin are distinct.
* **R18d, §4 passes.** Each density is negative somewhere inside, not necessarily on a common interval. Endpoint-zero changes of $F$ can move the sign at any point. Stretching a linear primitive makes the constant density small with zero derivatives; oscillations defeat slow variation. **R18d.1 passes.** Duplication is legal but does not trace a tensor. In the flat control only the negative second translation derivative in the spatial time-time connection survives, so curvature and its derivatives vanish. The true cut speeds are $1,1$, and the boundary difference is zero, not $-1/4$. The full relation retains support by displacement projection ceiling two but admits $5/2>9/4$ on the truncation and breaks the tail cap everywhere.

## 3. Analytical spacetime checks

**R18P1 / P07f-P1 passes for this geometry.** The following uses the full relation, not just selected axial paths.

1. **R18P1.1, §4.1.** Five half-widths give pulse support $[3/32,29/32]$, peak two and mass one, core through two and exterior from three. Time is temporal even for $B>1$. All causal graphs have velocity $Bn+\nu$, $\|\nu\|\le1$ a.e. Speed at most three, travel at most two; starts at six stay outside. The core launch reaches two but loses to its depth-two translate. Subtracting integrated drift leaves a 1-Lipschitz remainder, preserved by uniform limits. This gives compactness by bounded starts and equicontinuity.
2. **R18P1.2, §4.2.** At every interior maximizer transport $\pi(1)=e$ by $\dot\pi=-\mathsf B^T\pi$. Signed free launches at fixed control force $\pi(0)=re$, including longitudinal response $r$. Convex variation toward the normalized nonzero adjoint forces equality a.e. and yields smoothness. Spatial momentum is $\pi$; differentiating time momentum $-\alpha-Bn\cdot\pi$ cancels explicit time derivatives and gives $d\alpha/d\lambda=-\pi^T\mathsf B\pi$. This checks affine normalization $r,1$, not its inverse. One box bounds the cutoff slope by five, hence $|\log\alpha|\le5$ and $\exp(-5)\le\ell\le\exp(5)$ in cut units.
3. **R18P1.3, §4.3.** Projecting parallel vectors modulo $K$ preserves their screen Gram matrix. Differentiating $\pi\cdot Z=0$ makes $\zeta=\dot Z-\mathsf B Z$ perpendicular to $\nu$, so normalized perturbed controls realize precisely this linearization on both sides. Use the same time map and weight for both arms. Commuting derivatives in the null action gives minus the tidal form in the index and final minus initial acceleration with weights $1,r$. Thus the flux has **plus** tidal term minus $(f')^2$. Null multiples drop out. Constant one supplies the unit orthogonal instance at every qualifying maximum. The pre-unit Hessian gives the full column cost $\|f(\ell)O-rf(0)\mathbf1_2\|_{\rm HS}^2$ even for other weights. At $r=13/12$, $L\le2+6u=5/2$ gives $2u^2/L\ge1/180$ with zero tails.

**R18v5C1, R18v5E1, §§4.2, 4.4 pass.** At fixed $e=-n$ and $s=2$ the projection is at most $1+2u$; the draft now changes direction for attainment. The projection loss relative to scalar equality solves a linear equation with bounded divided difference and nonnegative forcing; a positive-measure loss persists. Joint maximization gives $1+\max(H+us)$. Since $H(2)=1$, $H'(2)=0$ and $H=0$ from four, every interior winner satisfies $2<s<4$, $H\ge u(6-s)>0$ against depth six, **including ties**. The quotient $H/(6-s)$ has positive derivative at two and vanishes at four. Its maximum lies strictly between $1/4$ and $1/2$; at equality of tilt excess and maximum, boundary and interior coexist. Exterior domination is impossible since displacement projects to $1+H>1$.

Equality forces $e=\nu=n$ a.e. and constant transverse offset. The comparison trajectory stays negative by travel at most two. Depth stationarity gives $\int\beta\,d\tau=\log r$ with $\beta=-w\chi'(y)\ge0$. Strict drop on an interval eliminates any nonzero offset. As $\dot\alpha=-\alpha\beta$, $\int\alpha\beta\,d\tau=u$ and $I=-2\int\alpha\beta/y\,d\tau$ lies strictly between $-u$ and $-2u/3$ because $2<y<3$ on the active drop. No unique depth needed.

**R4, R6, S10d.** Any timelike bypass anywhere can be bracketed, together with both cuts, by flat outer legs. Slowing slightly there and propagating to the bypass ends preserves timelike relation by openness. Strict slack on each flat leg improves both cut projections, contradicting global support. Alternatively the scalar loss comparison persists on any extended interval. Infinite affine tails give line completeness. The slab alone truncates it and extends; no spherical cut is involved. Bounded travel at finite coordinate time gives Cauchy slices in the full chart. For normalized geodesics, including spacelike ones, on each $|\alpha|>1$ excursion the squared momentum ratio is at most two. Integrate $|d\log|\alpha|/d\tau|\le10w$ in monotone time from the initial point or last unit crossing, never multiplying over excursions. Bounded velocities imply smooth continuation. Both complete spacetimes exclude proper connected same-dimensional smooth isometric extensions: a geodesic to an image boundary point in a convex normal neighborhood must by uniqueness and completeness stay in the image. No claim for singular extensions or arbitrary charts.

**R18v5P1, R18v6M1 / .17b, §5 pass.** On the two entire transverse planes, identical axial data require zero comparison loss; control and offset are fixed as above, independent of the cutoff. This isolates the pair and arc; flat collars supply the geodesic disks. In [3, (9)] insert a complementary null vector in both outer slots and transverse vectors in the other free slots. A nonzero tidal entry survives up to sign and normalization. This is path genericity only. Rotational symmetry makes the symmetric tidal operator $\mathcal P\mathbf1_2/2$ in a parallel basis. The initially parallel normal congruence has $d_{\rm J}''=-\mathcal P d_{\rm J}/2$, $d_{\rm J}(0)=1$, $d_{\rm J}'(0)=0$. Convexity while positive excludes a first zero. Thus optical shear vanishes even during strict defocusing. This rebuts a genericity-alone inference, not the WEC obstruction of [2].

## 4. Tensor, scales and sourcing

**R18v6P1 / .20 resolved, §4.4 before (12).** In unit lengths write $B_i=\partial_iB$, $Q_\perp=B_2^2+B_3^2$. With $[D_0,D_i]=-B_iD_1$, Koszul gives $\nabla_0D_0=0$, $\nabla_iD_j=(\delta_{1i}B_j+\delta_{1j}B_i)D_0/2$, and $\nabla_iD_0$ with the same spatial coefficients. Torsion gives the remaining entries. The square of the direction sign multiplies $\nabla_1D_1=B_1D_0$. In frame components I obtain separately
$$
 \nabla_{N_+}N_+=(B_1,B_1,B_2,B_3),\qquad
 \nabla_{N_-}N_-=(B_1,-B_1,-B_2,-B_3).
$$
V6's first minus on the reverse longitudinal term failed whenever $B_1\ne0$. For transverse $i$, $\nabla_iN_\varepsilon=\varepsilon B_iN_\varepsilon/2$; differentiating the longitudinal error pairs to zero with $D_i$. The three curvature terms give $\varepsilon B_{ii},-B_i^2/2,-B_i^2/2$ (bracket $B_iD_1$). Contracting with inverse null metric for complement $N_{-\varepsilon}/2$ kills both longitudinal terms by antisymmetry; the sum is $-Q_\perp+\varepsilon(B_{22}+B_{33})$. The spatial sectional sum gives $G_{00}=-Q_\perp/4$, so $G_{01}=(B_{22}+B_{33})/2$ and $G_{11}=-3Q_\perp/4$. On axis the forward sign is negative during a drop and reverse positive. These are local directions, not two line averages. §9 obtains both accelerations, both individual screen entries and Ricci separately from the coordinate metric, including differentiation of the moving vectors.

**R18v4C1/P1, R3 pass.** One distributional derivative per box costs its inverse half-width through four. Differentiating the radial normal and projector gives radius bounds $1,1/y,3/y^2,15/y^3$. The fourth Cartesian allowance $17420<32^4$ suffices. At output order $i$, products cost $2^i$; frame differentiation costs at most $32(1+6\cdot8)=1568$. Bracket and connection jets at most $64,96$ yield $2(1600)96+48(96)^2=749568$. Ranks and remaining orders $(4,1),(5,0)$ cost $4672,3520$ separately, not the rejected $5440$. Scaling by $L_0^{-2-i}$ gives all three abstract bounds. A transverse unit-drop mean-value point gives sectional component $-1/L_0^2$, hence at least Planckian at $L_0=\ell_P$ and global Planck derivative/supremum ratios at most $5\cdot10^{-7},2.5\cdot10^{-19}$ at the large scale. Flat control passes absolute bounds; its ratios are undefined. These are fixed-frame results.

**R18v4P2 and R18v5E1 derivative check pass.** Since $1\le\alpha\le r$, $L_0/r\le\ell\le L_0$. From the nearer end the constant, linear and half-quadratic envelopes integrate to $\ell,\ell^2/4,\ell^3/24$ times the respective suprema. The strict integral forces floors $1/(18L_0^2),2/(9L_0^3),4/(3L_0^4)$ for $\mathcal P$ and derivatives. A finite pointwise bound of $|\mathcal P''|$ by a constant times $|\mathcal P|$ propagates zero Cauchy data by double integration over sufficiently short successive intervals. Continuity includes zero-set boundaries. Dilation never passes that test. No common derivative cap follows for the narrowing or smoothed extremizing sequences.

**R18P1.4, R18M4.1, R18v3P1, R18v4P3 pass.** For $G+\Lambda g=\kappa\mathcal T$ with all other terms included, fixed $\kappa=8\pi G_N$ gives stress integral $\mathcal I/\kappa$ in $(-1/(96\pi G_N L_0),-1/(144\pi G_N L_0))$. Stress bumps $-1,+2$ with weights $3,1$ give weighted $-1$, unweighted $+1$; stress integrals $-2,+1$ would not work. On this nonpositive ray continuous positive coupling instead bounds the integral between $\mathcal I/\kappa_{\min}$ and $\mathcal I/\kappa_{\max}$, without a universal floor. With separately conserved stress, constant $\Lambda$ and smooth time-only coupling, Bianchi at nonzero derivative requires a vanishing Eulerian row on the slice. The exterior rules this out for nonzero $\Lambda$ and the active transverse wall rules it out for zero $\Lambda$ on each active interval.

**R2/S10b, R5/S01d.** Light speed and reduced Planck constant one, $G_N=\ell_P^2$. Minimum normalized coupling one by assumption. Zero real scalars, spinors (Weyl or Dirac) and vectors in either convention, no state term, zero finite counterterms, $\Lambda=0$. Physical modeled stress enters $\mathcal Q$ positively multiplied by $8\pi\ell_P^2$; left-side local terms reverse sign on transfer. $\mathcal D=G-\mathcal Q$ is a residual in inverse length squared, not matter. Density witness $-10^{-32}\ell_P^{-4}/(8\pi)$, stress integral in inverse length cubed. No nonzero anomaly prescription inferred. Negative null contraction already inside the slab defeats WEC and SEC by limits and DEC via WEC. Entries are global conditions, not pointwise signs everywhere.

| Object | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar examples | undefined | undefined | undefined | undefined |
| Zero model; flat Einstein, vacuum stress and zero-model residual | saturated | saturated | saturated | saturated |
| Isolated left-side $\Lambda g$ | saturated | iff $\Lambda\le0$ | iff $\Lambda\le0$ | iff $\Lambda\ge0$ |
| Pulse $G$, $G+\Lambda g$, zero-model residual | fails | fails | fails | fails |
| Required pulse total under positive law | fails | fails | fails | fails |
| Restricted local residual below the stated global threshold | fails | fails | fails | fails |
| Unspecified model, its residual, independent physical source | unknown | unknown | unknown | unknown |

**R18v5P2/E3, §4.5 pass; realization held.** On an active axial drop $j=w\chi'(y)/(yL_0^2)<0$. Rotations decouple the transverse block $p\mathbf1_2$. The axial mixed block has off-diagonals $-j,j$ and zero diagonal. Its simple pair $\pm\mathrm i j$ persists locally, also after real scalar shift and positive scaling. A timelike eigenvector would leave an invariant positive-definite complement. Boosted density $(j\sinh(2\vartheta)-\Lambda)/\kappa$ at rapidity $\vartheta$ has no lower bound. No single perfect fluid. Complex bilinear self-adjointness forces conjugate orthogonality, not fine tuning.

For a Euclidean-unit timelike trial vector $z>1/2$ and the necessary correction squared on that vector is
$$ j^2z+p^2z(1-z)+(\lambda_*-p(1-z))^2. $$
The minimizing eigenvalue kills the square. At each allowed $z$ use $(\sqrt z,0,\sqrt{1-z},0)$ and a scaled symmetric reflection onto the normalized required correction. Its norm equals the vector cost. Concavity gives (14): for $p^2<2j^2$ only the null limit minimizes, otherwise $z=1$ attains it, tie included. No conservation constraint or dynamical stability follows.

**R18v5E4 passes conditionally.** Residual NEC needs $\mathcal Q(N_+,N_+)\le G(N_+,N_+)$, not just a large norm. For only the stated fully expanded local curvature products and second covariant derivatives times $\ell_P^2$, $D_{\rm loc}=12326975569920>749568^2$. Support width $26/32$ and $\int\beta=\log r$ give $B_{\rm loc}>2(32/26)\log(r)10^{32}/(3D_{\rm loc})>5.32\cdot10^{17}$ at the large scale. Inclusion-exclusion for the four boxes on the relevant half gives density $(32-12v^2+3|v|^3)/96$ for $|v|\le1$. Its mollifier average $m_{\rm pk}>115/384$ by strict positive covariance on $[0,1]$. Centered averaging preserves even decrease. Thus $\min L_0^2G_{00}=-100m_{\rm pk}^2$ is attained on the peak transverse equator. On axis instead $-L_0^2G(N_+,N_+)=16m_{\rm pk}>115/24$, requiring $B_{\rm loc}>3.88\cdot10^{19}$ globally. Neither coefficient is a species count or a sufficiency bound.

## 5. Wall gaps: manuscript and journal distinguished

**R18v5C2/P3/E2, §4.6 pass.** Angular integration gives $8\pi/3$, so signed peak slice energy is $-L_0(\max w)^2J/(12G_N)$, not ADM mass. On $x=1/y\in[l,1/2]$, $l=1/3$, $D=1/6$, $c(x)=\chi(1/x)$, $J=\int(c')^2dx>6$ by smooth flat joins and unit rise. For peak two this energy is below $-2L_0/G_N$. On the incoming wall $\dot x=x^2(1+wc)$, $P=r-\alpha$ extends constantly from 0 to $u$ without jumps; use zero pulse on unvisited portions. For peak or cap $W$,
$$ P'=\alpha wc'/(1+wc),\quad I=-2\int x\,dP,\quad [\alpha(1+Wc)]'=\alpha(W-w)c'/(1+wc)\ge0. $$
Thus $c\ge P/(W\alpha)$ and $1-c\ge(1+W)(u-P)/(W\alpha)$. Integration by parts gives $g_o=-2u/3-I=2\int(u-P)dx$, $g_i=u+I=2\int Pdx$. Cauchy against $c'$ is strict for each square root: the corresponding weight is nonzero at a flat join. Integrate the decreasing weight against $dc$ using the first bound, the increasing one against $-d(1-c)$ using the second. Since $d(P/\alpha)=r\,dP/\alpha^2$, $-d((u-P)/\alpha)=dP/\alpha^2$, the substitutions $\sqrt{u-P}$ and $\sqrt P$ yield (15)'s arctangent and inverse hyperbolic tangent respectively. No division by a vanishing slope. Each controls only its own edge; divide by $L_0$ physically. Without a common budget concentrate the drop at either edge; at $u=1/12$ interiority persists and the reciprocal moment is squeezed to that edge.

**Journal [16] only, .14d–e pass.** Assume $0<u<W$, $6<J_0<\infty$, $J\le J_0$, interior winner. Monotonicity above gives $u-P\ge h_o(c)=[(u-Wc)/(1+Wc)]_+$ and $P\ge h_i(c)=[r-(1+W)/(1+Wc)]_+$. Their zero sets in profile value have lengths $1-u/W,(W-u)/(rW)$. For either length $m_0$ the passive rise costs at least $6m_0^2$; Cauchy on the rest gives .14d. With $A=\int_0^1\sqrt{h+t}$, $B_t=\int_0^1(h+t)^{-1/2}$, strict Cauchy makes $AB_t$ decrease from infinity to one. Its unique crossing of $J_0D$ maximizes $2(A^2/J_0-tD)=V$. Equality requires spent budget and $c'=k\sqrt{h(c)+t}$ with $k=J_0/A$. Separation gives exactly width $D$ and cost $J_0$, unique absolutely continuous optimum. Its positive minimum slope $\mu=k\sqrt t$ precludes smooth joins; the passive rise uses less than the full width, improving .14d strictly.

**R18v6M2 / .14h passes, proving .14f without a limit argument.** Set $u=1/12,W=2$, $E=g_o-V$ for $h_o$. Expansion and the cost cap give
$$ 2\int(u-P-h_o(c))dx\le E,\qquad \int(c'-k\sqrt{h_o(c)+t})^2dx\le k^2E/2. $$
If $E<t/240$, then $c(l+v)\ge\mu v-k\sqrt{vE/2}\ge\mu v/2$ for $v\ge1/120$. At $s\le20/7$, $1/120\le v\le1/60$ is unvisited; there $P=0$, $u-h_o(c)\ge uc$. Integrating gives **at least** $u\mu/14400$. Otherwise remaining core time is at most wall gain plus $1/7$. Competition with depth two requires $H\ge1-u(s-2)>5/6$. Unit mass limits the part at $c\le1/12$ to $1/12$, so the higher wall must give more than $(5/6-2/7)/3-1/12=25/252$. The preceding rise from $1/24$ to $1/12$ needs width at least $1/(576J_0)$, throughout which $h_o=0$. By monotonicity the loss remaining **at the upper crossing** is at most $288J_0E$ (not a pointwise upper bound throughout the rise). For $c'\ge\mu/2$, $w\,d\tau=dP/(\alpha c'x^2)$ costs at most $18/\mu$ times that remainder. Elsewhere the square estimate gives width at most $2E/t$, gain at most $36E/t$. Thus
$$ E\ge\min\{t/240,\ u\mu/14400,\ 25/[252(5184J_0/\mu+36/t)]\}>0. $$
This is not optimality. §9 reproduces the illustrative third alternative near $7.44\cdot10^{-8}$, not an enclosure or a certified budget for (6).

**.14g passes separately.** For the inner relaxation the slope is nondecreasing so $\chi(y)\le6/y-2$. With the ideal first-half rectangle at height two, $\chi(s_*)=23/26$ gives $2<s_*\le52/25$, hence early core entry. From three entry takes at least $(4\log2-1)/3>1/2$. For entrants from $s\ge2$ the derivative of gain plus tilt is $r-3/(1+2\chi(s))$, changing sign once. Shallower than two loses by unit gain cap. Nonentrants through three gain at most $1/2$; between three and $7/2$ the maximum of $\min(s-5/2,7-2s)$ is $2/3$, insufficient even with $7u/2$ added. Beyond that gain vanishes. Thus the ideal global depth is unique. On the visited wall $\alpha(1+2c)=3$ by core matching and on the unvisited part $P=h_i(c)=0$. For budgets tending up to $J_0$, continuous inversion gives uniform profile convergence. Compress within the budget slack, extend constantly and mollify inside spare margins (slope norm contracts); shift and mollify the rectangle with smaller smoothing radius. Uniform profile and $L^1$ pulse errors give uniform trajectory convergence by Grönwall with the limiting Lipschitz profile. Maximizing depths converge to $s_*$. Each fixed interior visited radius eventually crosses at peak through core entry; larger radii are eventually unvisited. Dominated convergence for $P$ proves an infimum over varying smooth shapes, not attainment or a fixed-profile result.

## 6. Journal-only axial tests and new finding

**R18v6E1 / [16] .18b–c pass.** The spatial trace term of [7, (3.22)] on axis gives $L_0^2p=-D_0 B_1-B_1^2$; the symmetric gradient is diagonal there and its 22 entry vanishes identically. §9 derives this without the ADM reduction. At peak time on the incoming axis at radius $5/2$, $B_1=20m_{\rm pk}$, $D_0B_1=0$ by symmetry. Thus $(L_0^2p,L_0^2j)=(-400m_{\rm pk}^2,-8m_{\rm pk})$ and $b/a=50m_{\rm pk}>\sqrt2$ for $a=|j|, b=|p|$. Cancelling flux attains (14). At any fixed maximal-slope radius $y$ with $m=-\chi'(y)>0$, $\chi''(y)=0$, so $B_1=mw$, $D_0B_1=m\dot w$ and
$$ p/j=y(\dot w/w+mw). $$
On any positive component, an upper bound for the log derivative near the left zero, or a lower bound near the right zero, would bound $\log w$ below there by integration. Thus it is unbounded with the required signs, not necessarily monotone or converging at the ends. The bounded second term and continuity give every real ratio: both regimes of (14), the tie, and an actual pure-flux [13, (23)] event. Fixed spatial coordinates do not imply a causal worldline or the maximizing ray.

**[17] .21 passes; direct prior overlap.** Here corrections are arbitrary real symmetric covariant matrices in the Eulerian Euclidean operator norm, single event, no $\Lambda$. For normalized future null vectors the least contraction at absolute axial component $X$ is $-2aX+p(1-X^2)$. A correction of norm $d$ adds at most $2d$. Thus
$$ d_N=\max_{0\le X\le1}\{aX-p(1-X^2)/2\}=\begin{cases}a&p\ge-a,\\(b^2+a^2)/(2b)&p<-a.\end{cases} $$
This NEC distance is an immediate specialization of [10, Appendix E, Corollary 2 (58) **and its proof**], not an independent general margin theorem. The optimized minimum eigenvalue of $G+\sigma\mathsf g$ is $-d_N$: maximize $\min(-\sqrt{a^2+\sigma^2},p+\sigma)$ at zero or, when $p<-a$, at $(b^2-a^2)/(2b)$. The multiplier is **nonnegative in this family**, so $G+d_N\mathbf1_4$ meets WEC by [10, Theorem 1(ii)] as well as NEC. Trace reversal gives diagonal $(p+2d_N,-p,0,0)$ with flux unchanged, reducing SEC to the same null inequality for the axial entry, independently of transverse speed. Both WEC and SEC imply NEC, proving equality of all three distances and their intersection distance. Equality of distances is not a general consequence of [10].

**.21a passes, including simultaneous attainment.** DEC tests pairs of future null vectors by cone generation and self-duality. With equal worst axial entries and parallel transverse entries for negative pressure, opposite for positive, the lower bound is the previous maximum with $p$ replaced by $-b$. Hence $d_D=a$ for $b\le a$, otherwise $d_D=(b^2+a^2)/(2b)$. Use [17]'s diagonal correction: entries $d_D,d_D$ and twice $-\operatorname{sgn}(p)\min(b,d_D)$. The remaining transverse pressure $p'$ obeys $(p')^2=d_D^2-a^2$. The corrected covariant tensor $T'$ is Euclidean positive semidefinite for $p'\ge0$; for either sign WEC follows from the axial boost to density and pressure $\sqrt{d_D^2-a^2}$ with $|p'|$ equal to that density, or a positive null square at $d_D=a$. **Independent DEC check:** $T'\mathsf g T'=(d_D^2-a^2)\mathsf g$, so the WEC test on the negative square in [10, Theorem 1(iv)] holds identically on null vectors and nonnegatively on timelike ones. SEC holds too: in the diagonal frame the density plus pressure sum is $2(|p'|+p')\ge0$ and each density plus principal pressure is nonnegative; the null square is trace free. Thus the minimum is attained for all four. The NEC/WEC/SEC correction need not restore DEC (take $p>a$). No general DEC distance formula is supplied by the decision test of [10].

**.21b passes.** For $p/a\to+\infty$ the ratio $d_D/d_N\sim p/(2a)$ diverges, whereas for negative $p$ the distances coincide. The actual pulse realizes these ratios by .18c since $j<0$. Absolute corrections remain bounded. At pure flux both costs equal $a$ versus the nonattained $a/\sqrt2$ rest-frame infimum. At the peak both exceed $a$. Divide geometric costs by $8\pi G_N$ for the zero-cosmological-term constant-law stress. A correction is not by itself a realized stress, nor is there a claim of a smooth conserved repair.

**R18v7C1 · new conditional strengthening, not a v7 requirement.** At that same peak event take the future null direction with time one, axial component $X=a/b=1/(50m_{\rm pk})$ and transverse component $\sqrt{1-X^2}$. This is the oblique minimizing direction, not $N_+$. Its negative Einstein contraction in cut units is
$$ 2L_0^2d_N=400m_{\rm pk}^2+4/25>400(115/384)^2+4/25. $$
Consequently **if the fully expanded coefficient cap also holds for this direction**, global residual NEC at $10^{16}\ell_P$ requires
$$ B_{\rm loc}>[400(115/384)^2+4/25]10^{32}/D_{\rm loc}>2.92\cdot10^{20}. $$
The v7 budget controls only the specified $N_+$ contraction. Do not replace its threshold without the extra hypothesis. Seek a separate physics check before transferring this observation.

## 7. Primary passages and request map

Numbering [1]–[15] follows v7. I opened the passages below, not only abstracts. The comparisons do not supply the missing field theory or imply priority.

* [1] [Crandall–Ishii–Lions](https://arxiv.org/pdf/math/9207212#page=17), §3 before (3.9): identity and minus-identity blocks for the half-square at coefficient one on $(r\xi,\eta)$; no viscosity theorem needed.
* [2] [Olum](https://arxiv.org/pdf/gr-qc/9805003#page=4), pp. 4–6 Condition 1(i–ii), (3)–(8): geodesically generated surfaces, isolated pair, negative Ricci sign, opposing expansion tests. See §3 above on the step between (3) and (4).
* [3] [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021), (2),(9), §2 Theorem 1 p. 6, §3 (16)–(17), Theorem 2 pp. 12–13: null convergence and global genericity. First adds null completeness and both events outside the enlarged compact set, causally but not chronologically related. Second uses smooth conformal completion, timelike boundary, strong causality, compact diamonds and relative boundary of interior-reachable arrivals. Neither applies.
* [4] [Graham–Olum](https://arxiv.org/html/0705.3193v2), §I Condition 1, §IV.1 Theorem 1, proof and wormhole, §IV.4 closing paragraphs: conjectural self-consistent complete achronal ANEC, simple connectivity, asymptotic flatness, global hyperbolicity and genericity. Null-infinity order, not class-restricted fastest or partial integrals.
* [5] [Fewster–Kontou](https://arxiv.org/html/1907.13604v1#S2.SS2), conventions after §1 and §2.2 (18)–(22): $+---$, $G=-8\pi\mathcal T$, affine normal geodesic, fixed final point and parallel arms weighted one to zero. Opposite transverse kinetic sign.
* [6] [Piccione–Tausk](https://arxiv.org/pdf/math/9905136), §2 pp. 3, 9–10 (1),(11), Theorem 2.7: same commutator, reversed curvature arguments, initial minus and final plus shapes, normal incidence, terminal tangent coverage and Jacobi-subspace inclusion for decomposition. Neither [5] nor [6] supplies the moving families.
* [7] [Santiago–Schuster–Visser](https://arxiv.org/html/2105.03079v2), (2.1) and following text, (2.3),(3.2),(3.19)–(3.22),(4.1): smooth bounded flow and derivatives, unit lapse, Euclidean slices, symmetric gradient, Eulerian density divided by $8\pi$ from geometry. **R18v4C2 resolved:** flow is negative ADM shift.
* [8] [009:49–53](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) `c0b8a1438a65`, [041:45–51](../../logs/041-hourly-findings-posts-38453871.md#L45-L51) `b73a219a9371`: prior weighted comparison and projected control construction with matched ends; see E5 below.
* [9] [Lobo–Visser](https://arxiv.org/html/gr-qc/0406083v2#S2.E13), II (1)–(2) and velocity definition, II.1 (4)–(5),(10)–(13),(15)–(16): moving center tied to velocity, same local spatial signs after axis relabeling and $8\pi$ conversion. Slice integral not ADM mass, directional mean not line average. **R18v4P4a passes.**
* [10] [Le v6](https://arxiv.org/html/2602.18023v6#S3.SS5), (8), §3.5 (35), window paragraph and Table 8(a–b): $G=8\pi\mathcal T$, initial-unit finite numerical geodesic segments without tail bounds versus null projections on coordinate paths. Initial normalization here divides the integral by $r$. **R18v4P4b passes.** For [17] also §2.2 paragraph on the 1-Lipschitz margin, §2.3 (21)–(22), [Theorem 1(i–iv)](https://arxiv.org/html/2602.18023v6#Thmtheorem1), Appendix E proof and [Corollary 2 (58)](https://arxiv.org/html/2602.18023v6#Thmcorollary2): real symmetric tensor at one event, tetrad $-+++$, their flux vector is minus our covariant time-space row, free NEC versus nonnegative WEC multiplier, trace-reversed WEC for SEC, WEC plus negative-square WEC for DEC. The half comes from Euclidean squared norm two. A pointwise multiplier is not a common spatial certificate.
* [11] [Dec 28](../../logs/20261228T160002Z.md#which-line-is-selected) `5e068d10cadf`, .7–13, .11a, .15, early 52-line cut `cd67aa53860a`. **R18v4E1:** separate 2048-step narrow-wall runs disclosed, not the full-width sequence. Surrogate extrema, historical scans and .16 depth uniqueness unchecked, not premises.
* [12] [Dec 29](../../logs/20261229T070002Z.md#further-checks-on-the-selected-line) `a1250712b5c0`, .14a–b, .9b/.10c/.14c, .17–19a and [08:00 assessment](../../logs/20261229T080002Z.md#incoming-endpoint-evidence) `e923e3f7dac6`; 29-line cut `f97f5f5bc3f4`. Analytical tests above, not receipt extensions.
* [13] [Martín–Moruno–Visser](https://arxiv.org/html/1802.00865v2), §2 (21)–(24), §5 after perturbations: upper flux $-j$, nonreal pair, no causal eigenvector, stable Type IV. Only when both transverse pressures vanish here is this the pure stripped block.
* [14] [Rodal v1](https://arxiv.org/html/2512.18008v1), §3 (8),(11)–(12), §4.1.2 “Structural stability”, §4.2.1 axial paragraph and Fig. 6(a,c) caption/discussion: minus-flow convention, numerical axial Type IV precedent. All-radii claim does not transfer to flat regions; the inference from supposed loss of conjugate orthogonality conflicts with self-adjointness. No plot data used.
* [15] [Bobrick–Martire](https://arxiv.org/html/2102.06824#A1.SS3), Appendix A.3 (27)–(29) and following solution: same radial cost, decay at infinity and inverse-radius extremal tail, not smooth finite joins or a selected affine line.

**R18v6M3/P2, R18P2 / P07f-P2, S10e pass on the text.** The two-column notation table separates flux $t$, boost $\vartheta$, loss $p_{\rm loss}$, endpoint velocity $\eta$ and the summed frame index $\mathsf l$; the exchange in curvature acts only on its first two terms. No extra Markdown column in the key. Numerical regimes and numbered comparisons are distinct. **R7/S10a, R9/S10c:** exclude from FRW synthesis, stationary P05, propulsion or pipeline claims. S10.1–10 correspond respectively to R3, R7, R9, R1, S12/R8, R2, S10d, S10e, S11 and S10c. R10a–d, R11a–c, R12a–e, R13a–e, R14a–c, R15a–e, R16a–d, R17a–b, R19a–f and S01a–c, S02a–d/d.1, S03a–e/e.1, S04a–d, S05a–d/c.1–2, S08a–e are sibling-specific; no disposition changed. S11a/a.1, b/b.1/b.2 including a–e, b.3–4 concern other source models and order reduction; unchecked here, no sibling hold lifted.

## 8. Formal perimeter and pending actions

**R1/S12b partial.** Read-only status for `achronal-endpoint-deficit`: intact challenge lock. After removing status line prefixes and restoring final LF, [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/63f9dcbb3f2f5e30d6006ee4e5a8b92ddae38715/research/proofs/achronal-endpoint-deficit/Challenge.lean) `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617` and [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/63f9dcbb3f2f5e30d6006ee4e5a8b92ddae38715/research/proofs/achronal-endpoint-deficit/src/Main.lean) `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61` matched the anonymous public bytes; the proved lemma code also matched Main. Lines 1–46 identical: 7–12 Euclidean triples and closed-start truncation; 16–18 support on all pairs; 22–43 local feasibility, everywhere first derivatives, unit speeds and second derivatives at zero, two-sided flux derivatives including endpoints, continuous density and weighted boundary values; 45–46 orthogonality at both ends. Challenge 51–65 equals Main 106–120. Main 48–101 proves second derivative and single-screen bound using reverse triangle inequality and FTC. Lines 121–174 use all-tilt, all-qualifying-maxima existence at the chosen scale, then any common-interval pair for the **weak product inequality**. Arithmetic strict negativity follows; the root does not prove examples, curvature, sharpness, achronality or any journal extension. The placeholder is Challenge 66 only.

12 Dec 2026 UTC: creation 05:56:51 → proved attempt 186 at 06:00:47, zero errors/sorries → plain [receipt 149](../proofs/achronal-endpoint-deficit/receipts.json) `2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e` at 06:00:52–06:01:52, accepted exit 0, reported nanoda and lean-default. Run-file config and matched sidecar reported. I matched seven hashes to receipt and [checksums](../proofs/achronal-endpoint-deficit/SHA256SUMS), including Mathlib-only Statements. [Comparator](../proofs/achronal-endpoint-deficit/comparator.json) `ce3552647dda`: Challenge/Main, only `Arrival.advance`, nanoda enabled, `propext`, `Classical.choice`, `Quot.sound`. Lean `leanprover/lean4:v4.35.0`. [Manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) `51a793214f20` resolves Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matching Lake and export HEAD despite `inputRev` tag `v4.35.0`. Preserve the recorded “manifest out of date: git revision of dependency 'mathlib' changed” warning. Resolved plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. All nine pinned public package configurations accessible.

Anonymous public commit times and manuscript hashes checked (December UTC; report SHA prefixes in parentheses):

* 12th [06:17:31](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) v1 `a7f5001c` (1 `b548110d`) → [08:25:07](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) v1 (2–3 `184693d1`, `9b030a90`) → [09:11:40 joint backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) → [11:11:33](https://github.com/benbromhead/alcubierre_metric/commit/224102343a2c39b59572ab8c65d300fd08bbb081) still v1 → [19:14:16](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) v2 `8dc0118a`, missing both reviews per 029.
* [13th 06:19:18](https://github.com/benbromhead/alcubierre_metric/commit/eb79c1fb37feda5a49d209203fc367d55c52df20) v3 `cdbfa91a` (4–5 `d7fe9ccc`, `ef10f134`) → [28th 16:28:42](https://github.com/benbromhead/alcubierre_metric/commit/6fc3975a895d0803188042586b14d4a786ed36bb) v4 `4727c47b` (6–7 `59cf82ad`, `c1fad151`) → [29th 07:23:17](https://github.com/benbromhead/alcubierre_metric/commit/78c05c7447f9f5e2a3af2891193a6b5d389963e4) v5 `8e0acb88` (8–9 `9401db96`, `68c65e06`) → [30th 03:22:54](https://github.com/benbromhead/alcubierre_metric/commit/63f9dcbb3f2f5e30d6006ee4e5a8b92ddae38715) v6 `68517157` (10–11 above) → local v7. I compared the nine public [export files](https://github.com/benbromhead/alcubierre_metric/tree/63f9dcbb3f2f5e30d6006ee4e5a8b92ddae38715/research/proofs/achronal-endpoint-deficit) at every listed pin from backfill through v6: unchanged. No public v7 assertion.

**R18v5E5 partial.** [16] records matching internal revised notes for 235/1094 `48ee7fa4`, 236/1099 `e737f68c` (not initial `7e2458dc`) and completion evidence for 237. Private attachments and an authenticated standalone 237/1127 audit unchecked/unavailable. Obtain originals before claiming direct provenance. Public inputs do not prove challenge-first order. Historical run logs, exact historical imports, checker builds and pre-backfill records are internal-only or unavailable; not independently replayable from the extract. Obtain them and retain a clean pinned replay before release. I ran no proof job.

**S12a:** this is only the correctness half. Require independent physical-relevance review and calculation on the same bytes, checking the separate additions before transfer; reopen affected checks on changed inputs, evidence or text. **R8/S12c: HOLD. Human QFT-on-curved-spacetime specialist review is required before submission.**

## 9. Independent runnable calculation

I wrote and ran this standalone JavaScript in isolated eval. Save as `r12.js` and run §bun r12.js§. No packages, evidence code, files or network input. In unit coordinates the code differentiates the metric and constructs the coordinate connection and curvature before transforming to the frame. Monomials use B for flow, a–d for its time and three spatial derivatives; e, f, j, o, t denote second partials 00, 01, 11, 22, 33. Coefficients are small dyadics. The axis restriction sets the two transverse gradients to zero. The flat check counts surviving monomials involving only time jets. This is symbolic algebra, **not Lean**.

The numerical part uses two-point Gauss cells on the positive mollifier half and on the active outer comparison via $h=uv^2$, $|dc/dv|=ruv/(1+uv^2)^2$ in profile value, passive contribution exact, bisection on $(0,1)$ for the single illustrative budget. For the cone tests reverse the axis if needed and scale flux to $+1$. Sample axial velocity and transverse squared speed over the closed unit ball. Check both lower-bound witnesses, WEC and SEC for the first repair, WEC, SEC and causal current for the second. Samples and decimal quadrature are not proofs or interval enclosures.

~~~js
// A sorted string is a monomial. B = flow, a..d = first partials,
// e..t at symmetric row-major positions = second partials.
const I=[0,1,2,3], names='abcdefghijklmnopqrst', zero={};
const symbol=x=>({[x]:1}), one=symbol(''), B=symbol('B');
function add(...terms){
  const p={};
  for(const t of terms) for(const key in t){
    const c=(p[key]||0)+t[key];
    if(c) p[key]=c; else delete p[key];
  }
  return p;
}
function mul(...terms){
  return terms.reduce((p,q)=>{
    let z={};
    for(const k in p) for(const j in q){
      const v=[...(k+j)].sort().join('');
      z[v]=(z[v]||0)+p[k]*q[j];
    }
    return z;
  },one);
}
const scale=(a,p)=>mul({'':a},p), neg=p=>scale(-1,p);
const sum=f=>add(...I.map(f)), mat=f=>I.map(i=>I.map(j=>f(i,j)));
function D(i,p){
  let z={};
  for(const k in p) for(let n=0;n<k.length;n++){
    const j=names.indexOf(k[n]);
    if(j>3)throw Error('order');
    const h=names[j<0?i:4+4*Math.min(i,j)+Math.max(i,j)];
    z=add(z,scale(p[k],mul(symbol(k.slice(0,n)+k.slice(n+1)),symbol(h))));
  }
  return z;
}
const diag=(i,j)=>i===j?one:zero;
const g=mat((i,j)=>i+j===0?add(mul(B,B),neg(one)):i+j===1?neg(B):diag(i,j));
const inv=mat((i,j)=>i+j===0?neg(one):i+j===1?neg(B):i===1&&j===1?neg(g[0][0]):diag(i,j));
const C=I.map(k=>mat((i,j)=>scale(.5,sum(l=>mul(inv[k][l],
  add(D(i,g[j][l]),D(j,g[i][l]),neg(D(l,g[i][j]))))))));
const R=(k,l,i,j)=>add(D(i,C[k][j][l]),neg(D(j,C[k][i][l])),
  sum(h=>add(mul(C[k][i][h],C[h][j][l]),neg(mul(C[k][j][h],C[h][i][l])))));
const ric=mat((i,j)=>sum(k=>R(k,i,k,j)));
const sc=sum(i=>sum(j=>mul(inv[i][j],ric[i][j])));
const frame=mat((i,j)=>i===0&&j===1?B:diag(i,j));
const G=mat((i,j)=>sum(h=>sum(k=>mul(frame[i][h],frame[j][k],
  add(ric[h][k],scale(-.5,mul(sc,g[h][k])))))));
for(const s of [1,-1]){
  const V=[one,add(B,scale(s,one)),zero,zero];
  const A=I.map(k=>sum(i=>mul(V[i],add(D(i,V[k]),sum(j=>mul(C[k][i][j],V[j]))))));
  A[1]=add(A[1],neg(mul(B,A[0])));
  const tidal=[2,3].map(h=>sum(i=>sum(j=>mul(V[i],V[j],R(h,i,h,j)))));
  console.log(JSON.stringify([s,A,tidal,sum(i=>sum(j=>mul(V[i],V[j],ric[i][j])))]));
}
const axis=p=>Object.fromEntries(Object.entries(p).filter(([k])=>!/[cd]/.test(k)));
console.log(JSON.stringify([G[0][0],G[0][1],G[1][1],axis(G[2][2])]));
let flat=0;
for(const k of I)for(const l of I)for(const i of I)for(const j of I)
  flat+=Object.keys(R(k,l,i,j)).filter(v=>/^[Bae]*$/.test(v)).length;
console.log('flat monomials',flat);
// Passive sector integrated exactly, active sector by 2-point Gauss cells
// in h = u v^2. Peak m by independent positive-half mollifier quadrature.
const u=1/12,r=1+u,J=14.226877;
for(const N of [128,1024]){
  function integral(F){
    let z=0;
    for(let i=0;i<N;i++) for(const sign of [-1,1])
      z+=F((i+.5+sign/Math.sqrt(12))/N);
    return z/(2*N);
  }
  const bump=x=>Math.exp(-1/(1-x*x));
  const m=integral(x=>bump(x)*(32-12*x*x+3*x**3))/(96*integral(bump));
  const a=8*m,b=400*m*m;
  const show=(...xs)=>console.log(N,xs.map(x=>x.toPrecision(10)).join(' '));
  show(m,-b,-a,(a*a+b*b)/(2*b));
  function power(t,p){
    return 23/24*t**p+integral(v=>r*u*v*(t+u*v*v)**p/(1+u*v*v)**2);
  }
  let l=0,h=1;
  for(let i=0;i<65;i++){
    const t=(l+h)/2;
    if(power(t,.5)*power(t,-.5)>J/6)l=t;else h=t;
  }
  const A=power(h,.5),mu=J*Math.sqrt(h)/A;
  show(h,mu,2*(A*A/J-h/6),h/240,u*mu/14400,25/(252*(5184*J/mu+36/h)));
}
// Scale flux to +1; test the two optimizer witnesses and four cone tests.
let worst=0,count=0;
for(const p of [-40,-2,-1,-.5,0,.5,1,2,40]){
  const cost=b=>b>1?(b+1/b)/2:1;
  const d=cost(-p),e=cost(Math.abs(p)),P=Math.sign(p)*Math.max(0,Math.abs(p)-e);
  const witness=q=>{const x=q<-1? -1/q:1;return -2*x+q*(1-x*x)};
  worst=Math.max(worst,Math.abs(witness(p)+2*d),Math.abs(witness(-Math.abs(p))+2*e));
  for(let i=-64;i<=64;i++) for(let j=0;j<=32;j++){
    const x=i/64,y=(1-x*x)*j/32,v=x*x+y;
    const A=e*(1+x*x)+2*x+P*y;
    worst=Math.max(worst,-2*x-p*y-d*(1+v),-2*x-p*(1-x*x)-2*d,
      -A,-A-P*(1-v),(1+e*x)**2+P*P*y-(e+x)**2);
    count++;
  }
}
console.log(count,worst<1e-11);
~~~

Observed: sign, frame acceleration, two tidal entries, Ricci; then Einstein 00, 01, 11 and axial 22; time-only count. For each mesh: kernel peak, axial pressure, flux, all-condition cost in cut units; then multiplier, slope floor, relaxed value and three excess alternatives. Last line: cone sample count and whether the largest discrepancy or violation was below $10^{-11}$.

~~~text
[1,[{"b":1},{"b":1},{"c":1},{"d":1}],[{"cc":-1,"o":1},{"dd":-1,"t":1}],{"cc":-1,"dd":-1,"o":1,"t":1}]
[-1,[{"b":1},{"b":-1},{"c":-1},{"d":-1}],[{"cc":-1,"o":-1},{"dd":-1,"t":-1}],{"cc":-1,"dd":-1,"o":-1,"t":-1}]
[{"cc":-0.25,"dd":-0.25},{"o":0.5,"t":0.5},{"cc":-0.75,"dd":-0.75},{"f":-1,"bb":-1,"Bj":-1}]
flat monomials 0
128 0.3163002718 -40.01834478 -2.530402175 20.08917239
128 0.00002725579965 5.759114355 0.00001429702634 1.135658319e-7 0.00003332820808 7.438843564e-8
1024 0.3163002718 -40.01834478 -2.530402175 20.08917239
1024 0.00002725579970 5.759114360 0.00001429702633 1.135658321e-7 0.00003332820810 7.438843577e-8
38313 true
~~~
