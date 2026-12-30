<!-- review: correctness 68517157310cd5499a3b7c4cd560c0cadf606ab04d6a37c181bd7c2735cd69c4 -->
# P07f · Independent correctness review 10 · revision 6

**Agent verdict: accept the Euclidean implication and the stated analytical geometry; retain as an internal helper. HOLD submission and source realization.** This is not peer review, proof replay, or a certificate for the spacetime. The separate journal comparisons .14d–g pass under their stated hypotheses. I obtain a positive explicit extra outer gap below; the inner value is an infimum, not an attained smooth minimum.

**Abstract.** The sharp $-1/8$ at $\delta/R=1/2$ bounds a **product**. The application instead has unit cuts, $T=\delta=1$, $R=6$, travel ceiling $M=2$, $r=13/12$. With final affine time speed one the complete achronal line satisfies $-1/12<L_0\mathcal I<-1/18$, stronger than $L_0\mathcal I\le-1/180$. The entire transverse planes isolate one causal pair. At $L_0=10^{16}\ell_P$ the three simultaneous Eulerian curvature bounds through derivative order two are $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$ in Planck units; the affine pointwise relative second-derivative bound fails. The required stress has a Type IV region, not a demonstrated matter source.

## 1. Evidence and notation

I hashed the [draft](endpoint-deficit.md) at SHA-256 `68517157310cd5499a3b7c4cd560c0cadf606ab04d6a37c181bd7c2735cd69c4` and compared actual v5 `8e0acb887453dcc76d1d29b1020a6b4eee29ee887a9465a39aa0b3dc78781cd3`, including [report 8](endpoint-deficit.review8.md) §§2–5 and [report 9](endpoint-deficit.review9.md) §§2–4,7. Separate [journal](../../logs/20261230T030002Z.md) cuts including LF: lines 1–34 `5f493d5709a4d35e0c30be65cfab4155af3f785465c693c80ecdc8af79290ee9`, lines 1–46 including .14g `643f77000624b8972f6270a6fa7a7aaf1567cd86f7b8fbf1a38fdf4503c9b075`. Neither cut is v6 or receipt 149.

SHA-256 prefixes matched between working and original evidence: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [049](../../logs/049-review-endpoint-deficit.md) `b1d276cde115`, [28 Dec](../../logs/20261228T160002Z.md#endpoint-review) `5e068d10cadf`, [29 Dec 07](../../logs/20261229T070002Z.md#endpoint-review) `a1250712b5c0`, [08](../../logs/20261229T080002Z.md#incoming-endpoint-evidence) `e923e3f7dac6`. The two early journal cuts were `cd67aa53860a` (52 lines), `f97f5f5bc3f4` (29 lines). Reports 1–9 in order: `b548110d11d3`, `184693d16c1c`, `9b030a909527`, `d7fe9ccc3f58`, `ef10f134f3af`, `59cf82ad044b`, `c1fad151f785`, `9401db9608b3`, `68c65e06cb6f`. No verdict transferred.

| Symbol | Meaning in this review |
|---|---|
| $S,K_R,T,\delta,R,M$ | Relation, closed-start truncation, reference length, excess, cutoff, travel ceiling |
| $r,u,L,e,n,\gamma$ | Tilt, $r-1$, selected scaled norm, projection direction, flow axis, coefficient $uR/\delta$ |
| $\xi,\eta,A_0,B_0,F,k_0,q,C$ | Endpoint velocities, accelerations, flux primitive and derivative, quartic tilt and size |
| $\tau,\lambda,K,a,\ell,f,O$ | Coordinate time, affine parameter, tangent, time speed, affine cut length, common weight, screen transport |
| $w,W,\chi,b,\nu,\pi,\mathsf B$ | Pulse, peak or its cap, radial profile, axial flow component, control, adjoint, flow Jacobian |
| $s,H,y,\beta$ | Launch depth, extra axial travel, incoming radius, longitudinal flow derivative |
| $D_\mu,N_\pm,\mathcal R,\mathcal P,\mathcal I,I$ | Eulerian frame, axial null directions, curvature, affine Ricci contraction, complete integral, $L_0\mathcal I$ |
| $L_0,\ell_P,G_N,G,\Lambda,\kappa,\mathcal T,\mathcal Q,\mathcal D$ | Cut unit, Planck length, Newton constant, Einstein tensor, cosmological constant, coupling, total stress, geometric model term, residual |
| $j_{\rm ax},p,z,\lambda_*,B_{\rm loc},D_{\rm loc}$ | Covariant axial flux, transverse pressure, axial-plane squared weight, candidate eigenvalue, coefficient budget, component factor |
| $x,l,b_1,D,c,P,J,J_0$ | Reciprocal radius, $1/3$, $1/2$, width $1/6$, profile in this coordinate, cumulative speed loss, slope cost, cost cap |
| $g_o,g_i,h_o,h_i,m,t,A,B,k,\mu,V,E$ | Two edge gaps, their integrand bounds, passive fraction in profile value, multiplier, two dual integrals, slope multiplier, least relaxed slope, relaxed value, excess above outer value |

## 2. Scalar attacks · §§1–4

* **R18c passes.** Positive data and compactness give $L\ge T+\delta$. The maximizer and any projected dominator have displacement projection $\ge L-uR\ge T+\delta/2$, beating the inclusive cap. Thus all are inside; the final improvement plus $r$ times the launch saving is nonpositive there, so both vanish. This is support on $S$, not norm maximality there. The diagonal tail makes the latter impossible. A singleton witness meets 1–3 but fails 4.
* Locally feasible two-sided variations stay inside. A positive second derivative with stationary first derivative makes the first derivative positive immediately to the right, contradicting maximality by the mean value theorem. The half-square gives $0\ge\|\eta-r\xi\|^2+Le\cdot(B_0-rA_0)$; the projection is $\int k_0$ by FTC, and the unit square is $u^2+r\|\eta-\xi\|^2$. One-sided feasibility would fail: move the leftmost ball start inward along $n$ with unit speed and translate the end identically; both accelerations vanish.
* **R18a passes.** The circle at the extreme of each translated ball has unit matched velocities and accelerations $n$ divided by its radius. A winning branch must maximize on itself, even at ties. $2+u=2u$ at $r=3$: still an interior obligation there, none above. At $5/4$ the unit ball gives $-9/8$.
* **R18b passes analytically.** Off $q$ the quartic radial derivative gives $\min(1,(|q-r|/4)^{1/3})$; both rotations preserve their radii even at saturation. The velocity coefficients add to $q+(1-q)=1$. At $q$ the zero-start quartic loss has zero second jet in every transverse direction, leaving $-(q-1)^2/C$ per arm. At $5/4$ the product is $-1/8$ for arbitrarily large $C$, excluding an unscaled uniform deficit.
* **R18b.1 passes.** At $\gamma=3/4$ the boundary upper bound equals the witness lower bound: a boundary win forces a tie; an interior choice beats the escape cap strictly. The extra boundary pair at $q=11/8$ attains 2. At $\gamma=2/3$, offset $19/10$, radius $1/20$, translation $7/5$, the second ball beats the centered one by $1/30$ but projects below $3/2$. Taking the offset to 2 with shrinking radius gives the unattained interior infimum $2-\gamma$. Above $3/4$ a centered radius below $2-3/(2\gamma)$ loses outright to the boundary.
* **R18d passes:** negative on some open subinterval per arm, not necessarily a common one; endpoint-zero changes of $F$ move local values. **R18d.1 passes:** duplicating a screen is legal but does not trace curvature. In translated Minkowski space the only possible connection is $\Gamma^i_{00}=-H_{\rm flat}''n^i$ for translation profile $H_{\rm flat}$, hence zero curvature. The true clocks are $1,1$. Full competition retains support by projection ceiling two but breaks escape everywhere and beats $9/4$ with $5/2$.

## 3. Geometry, selection and isolation · analytical only

**R18P1 / P07f-P1 passes for this application.** I get the following independently of any general ADM claim.

1. **R18P1.1.** Support spreads by five half-widths: pulse in $[3/32,29/32]$, peak two, mass one; flat core through two and exterior from three. All causal graphs have $\dot{\mathbf x}=bn+\nu$, $\|\nu\|\le1$ a.e., since time is temporal. Speed at most three, travel at most two. Launches at six stay beyond three; the origin reaches two. After subtracting integrated drift the remainder is 1-Lipschitz, preserved under uniform limits, giving compactness with the closed bounded launch constraint. The central core ray is flat and is beaten by starting at depth two.
2. **R18P1.2.** For any interior maximizer, transport $\pi(1)=e$ by $\dot\pi=-\mathsf B^T\pi$. Free launches of both signs give $\pi(0)=re$, including longitudinal response $r$. Convex control variation toward the normalized nonvanishing adjoint forces equality a.e., hence a smooth representative. Spatial momentum equals $\pi$; differentiating time momentum $-a-bn\cdot\pi$ cancels explicit time dependence and gives $da/d\lambda=-\pi^T\mathsf B\pi$. This checks the affine speeds $r,1$, not their inverse.
3. **R18P1.3.** Projecting parallel fields modulo $K$ preserves their Gram matrix; the adjoint differentiates $\pi\cdot Z=0$ to $\pi\cdot(\dot Z-\mathsf BZ)=0$ for each spatial field $Z$. Thus normalizing the perturbed control realizes precisely this linearization, with smooth two-sided solutions and fixed time map. Commutation in the zero action gives minus tidal curvature, final minus initial acceleration weighted $1,r$, hence **plus** tidal curvature in the flux. Parallel null terms vanish. For one common $f$ the two columns give $\|f(\ell)O-rf(0)\mathrm{Id}\|_{\rm HS}^2$ by the pre-unit Hessian; constant one supplies the orthogonal instance. $L\le5/2$ gives $2u^2/L\ge1/180$ at the stated tilt, with exactly zero tails. R18P1.4 below.

**R18v5C1 resolved, R18v5E1 selection passes.** V5 §4.4's fixed-direction reading fails at $e=-n,s=2$: at most $1+2u$. V6 explicitly changes to $e=n$ for attainment. The scalar comparison loss obeys a bounded linear divided-difference equation with nonnegative forcing. Any positive-measure loss stays strict. Joint maximization therefore gives $1+\max(H(s)+us)$. $H(2)=1$, $H'(2)=0$, and $H=0$ from four onward. The boundary value is $1+6u$; $H/(6-s)$ on $[2,4]$ increases at two and is zero at four, giving a transition strictly between $1/4$ and $1/2$, coexistence at equality, no interior winner above. Every interior winner has $2<s<4$ and $H\ge u(6-s)>0$ **even at a tie**. Projection $1+H$ excludes every exterior dominator; inside use maximality. The boundary winner itself need not have such support.

Equality forces $e=\nu=n$ a.e. and constant transverse offset. Travel at most two keeps the comparison coordinate negative. Differentiating the terminal scalar flow in launch depth gives $r=\exp\int\beta\,d\tau$, $\beta=-w\chi'(y)$. A strict drop on an open interval then eliminates every nonzero offset. $\dot a=-a\beta$, so $\int a\beta\,d\tau=u$ and $I=-2\int a\beta/y\,d\tau$ lies strictly between $-u$ and $-2u/3$. This does not assume unique depth.

**R18v5P1 passes for entire planes (§5).** A connector with the same two axial projections starts on the same scalar trajectory and must saturate the terminal comparison. The preceding no-loss and offset argument needs **no transverse cutoff**, and fixes the arc up to reparametrization. Straight radii lie in the collar disks. Nonzero Ricci trace gives a nonzero screen component; contracting the antisymmetrized generic tensor [3, (9)] against a complementary null vector in both outer slots and screen vectors in the other two recovers that component up to sign and normalization. This is path genericity, not global: there are wholly flat exterior lines.

**R18v6M1 · source caution, not a failure of v6.** Do not import the step in [2] between (3) and (4) as “genericity alone forces shear.” Here axial rotational symmetry makes the screen tidal operator $\mathcal P\,\mathrm{Id}/2$ in a parallel basis. The initially parallel normal congruence has scalar Jacobi factor $d$ with $d''=-\mathcal P d/2$, $d(0)=1$, $d'(0)=0$; it stays positive by convexity while positive, and has zero shear on axis even though the path is generic. The negative Ricci sign alone defocuses it. V6 uses the isolation test, not that shear inference; the pulse does not satisfy WEC.

**R4, R6 pass in scope.** A timelike bypass, even crossing the cuts, permits strict slack on flat legs outside both bypass and cuts by continuity of propagation and openness at the bypass endpoints. Distances to the outer fixed points then strictly improve both cut projections, impossible by support. Infinite affine tails give line completeness, not spacetime completeness. An open slab truncates the line and extends. In the whole chart bounded travel at finite time gives Cauchy slices. For arbitrary normalized geodesics the squared momentum/time-speed ratio is at most two on each $|a|>1$ excursion. Integrate $10w$ in monotone time from the last unit crossing or initial point, never multiplying across excursions. Bounded velocities give continuation. Full geodesic completeness in either metric precludes a connected proper same-dimensional smooth extension by uniqueness on a short geodesic to a boundary point in a convex neighborhood. No rough-extension or round-sphere conclusion.

## 4. Tensor, scales and sources · §§4.4–4.5

**Reduction.** Put $b_i=\partial_i b$ and $Q_\perp=b_2^2+b_3^2$. In the frame $[D_0,D_i]=-b_iD_1$. Koszul gives $\nabla_0D_0=0$, $\nabla_iD_j=\Theta_{ij}D_0$, $\nabla_iD_0=\sum_j\Theta_{ij}D_j$ with $\Theta_{ij}=(\delta_{1i}b_j+\delta_{1j}b_i)/2$; torsion fixes the remaining entries. The spatial sectional sum is $-Q_\perp/4$. For each transverse $i$, differentiating the acceleration of $N_\pm$ gives $\pm b_{ii}$ in direction $i$; the subtracted derivative and bracket each remove $b_i^2/2$. Thus in cut units
$$
 (G_{00},G_{01},G_{11})=(-Q_\perp/4,(b_{22}+b_{33})/2,-3Q_\perp/4),\qquad
 G(N_\pm,N_\pm)=-Q_\perp\pm(b_{22}+b_{33}).
$$
On axis the forward sign is negative at an active drop, the reverse positive; not two line integrals. The independent coordinate calculation below uses no frame connection as input.

**R18v4C1, R18v4P1, R3 pass.** V4's $5440<5000$ was false. One derivative per box through four costs an inverse half-width each. Radius derivatives follow by differentiating the unit normal and its transverse projector, bounded by $1,1/y,3/y^2,15/y^3$ in the wall. The fourth Cartesian chain-rule estimate $17420<32^4$ suffices. With output jet Leibniz cost $2^i$ at order $i$, frame differentiation costs at most $32(1+6\cdot8)=1568$. Bracket/connection bounds $64,96$ give $2(1600)96+48(96)^2=749568$. Rank/order $(4,1),(5,0)$ cost $4672,3520$ separately. Scaling by $L_0^{-2-i}$ proves the abstract bounds. The transverse unit-drop mean-value witness gives a sectional component $-1/L_0^2$: at Planck size at least Planckian; global derivative/supremum ratios with Planck factors at the large scale at most $5\cdot10^{-7},2.5\cdot10^{-19}$. Not all boosts. Flat control passes absolute bounds (zero-denominator ratios undefined), scalar stretching allows small amplitude and zero positive-order derivatives together.

**R18v4P2 and R18v5E1 derivative test pass.** With $1\le a\le r$, $L_0/r\le\ell\le L_0$. Nearest-end Taylor envelopes integrate to $\ell,\ell^2/4,\ell^3/24$ times the respective suprema. The strict integral gives floors $1/(18L_0^2),2/(9L_0^3),4/(3L_0^4)$. Any finite pointwise bound of $|\mathcal P''|$ by a constant times $|\mathcal P|$ propagates zero initial data by two integrations on successive sufficiently short intervals. Continuity includes zero-set boundaries. This test fails at every dilation, not the absolute or global-ratio tests.

**R18P1.4, R18M4.1, R18v3P1, R18v4P3 pass.** With all other terms included, $G+\Lambda g=\kappa\mathcal T$ at fixed $\kappa=8\pi G_N$ gives unweighted integral $\mathcal I/\kappa$. Stress bumps $-1,+2$ with weights $3,1$ give $-1$ weighted but $+1$ unweighted; report 5's $-2,+1$ would already sum negative. The signed-ray exception works: continuous positive coupling bounds the integral between $\mathcal I/\kappa_{\min}$ and $\mathcal I/\kappa_{\max}$. No universal variable-coupling minimum. For separately conserved total stress, constant $\Lambda$ and smooth time-only coupling, Bianchi at nonzero derivative forces a zero Eulerian row everywhere on that slice, impossible for nonzero $\Lambda$ in the exterior or for zero $\Lambda$ at an active wall.

**R18v5P2, R18v5E3 pass; realization held.** Axial rotational symmetry decouples the transverse plane. The mixed axial block has off-diagonals $-j_{\rm ax},j_{\rm ax}$ with $j_{\rm ax}=w\chi'(y)/(yL_0^2)<0$ and zero diagonal. Its simple pair $\pm i j_{\rm ax}$ persists under small real perturbations and nearby; shifting by $\Lambda$ and dividing by positive coupling preserves nonreality. A timelike eigenvector would give an invariant positive-definite complement. Boosts give $(j_{\rm ax}\sinh(2t_{\rm boost})-\Lambda)/\kappa$, unbounded below. No single perfect fluid. Complex bilinear self-adjointness forces conjugate orthogonality, not a tuning condition [13,14].

For a Euclidean-unit timelike candidate the axial-plane squared weight is $z>1/2$. The necessary squared correction on this vector is
$$
 j_{\rm ax}^2 z+p^2z(1-z)+(\lambda_*-p(1-z))^2.
$$
This is a lower bound on the required squared operator norm in the fixed frame. At the minimizing eigenvalue take $(\sqrt z,0,\sqrt{1-z},0)$ and a scaled symmetric reflection onto the normalized correction; its norm is exactly the correction length. Concavity gives (14). If $p^2<2j_{\rm ax}^2$, the cheaper endpoint $1/2$ is a null limit, **not attained** by a timelike vector; otherwise $z=1$ attains the infimum, including the tie. This is not distance to a fluid or a dynamical stability criterion.

**R18v5E4 passes conditionally.** Residual NEC needs $\mathcal Q(N_+,N_+)\le G(N_+,N_+)$, not just large norm. For only the specified fully expanded local quadratic and second-derivative terms, $D_{\rm loc}=12326975569920>749568^2$ bounds component factors. On the line, support width $26/32$ and $\int\beta=\log r$ give the strict lower requirement $B_{\rm loc}>2(32/26)\log(r)10^{32}/(3D_{\rm loc})$. For the global test, inclusion-exclusion for four uniforms gives density $(32-12v^2+3|v|^3)/96$ on $[-1,1]$. Its unit mollifier average $m_{\rm pk}$ exceeds $115/384$ by strict positive covariance on $[0,1]$; centered box convolution preserves even decrease. Hence the **attained** minimum of $L_0^2G_{00}$ is $-100m_{\rm pk}^2$ on the peak transverse equator. On axis instead $-L_0^2 G(N_+,N_+)=16m_{\rm pk}$ at central time and radius $5/2$. This yields $B_{\rm loc}>115\cdot10^{32}/(24D_{\rm loc})$. The displayed $5.32\cdot10^{17}$ and $3.88\cdot10^{19}$ round down. Neither sufficiency nor field counts nor nonlocal bounds follow.

**R2/S10b, R5/S01d.** With light speed and $\hbar$ one, $G_N=\ell_P^2$; minimum normalized constant coupling one by assumption. The benchmark has zero scalars, spinors and vectors in either normalization, no finite curvature counterterms, $\Lambda=0$. No nonzero anomaly sign or state inferred. Density witness $-10^{-32}\ell_P^{-4}/(8\pi)$, stress integral in inverse length cubed. $\mathcal D=G-\mathcal Q$ is a residual. One negative null contraction rules out WEC and SEC by limits and DEC via WEC.

| Object (conditions on full domain) | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar relations, fluxes | undefined | undefined | undefined | undefined |
| Zero model in either metric; flat Einstein, zero stress and zero-model residual | saturated | saturated | saturated | saturated |
| Isolated left-side $\Lambda g$ | saturated | iff $\Lambda\le0$ | iff $\Lambda\le0$ | iff $\Lambda\ge0$ |
| Pulse $G$, $G+\Lambda g$, zero-model residual | fails | fails | fails | fails |
| Required pulse total under positive law | fails | fails | fails | fails |
| Unspecified model, corresponding residual, independent physical source | unknown | unknown | unknown | unknown |

## 5. Wall costs · v6 §4.6 versus the separate journal

**R18v5C2, R18v5P3, R18v5E2 pass.** In the zero benchmark the angular integral $8\pi/3$ gives signed peak slice integral $-L_0W^2J/(12G_N)$ at actual peak $W$. Here $J=\int_2^3 y^2\chi'(y)^2dy=\int_l^{b_1}(c')^2dx>6$ by unit rise and smooth flat joins. For $W=2$ this is below $-2L_0/G_N$, not ADM mass. Along an interior winner, $\dot x=x^2(1+wc)$ and $P=r-a$ rises from zero to $u$; constant extension and $w=0$ on unvisited wall portions introduce no jump. Then
$$
 P'=awc'/(1+wc),\quad I=-2\int x\,dP,\quad [a(1+Wc)]'=a(W-w)c'/(1+wc)\ge0.
$$
Thus $c\ge P/(Wa)$ and $1-c\ge(1+W)(u-P)/(Wa)$. Integration by parts gives $g_o=-2u/3-I=2\int(u-P)$ and $g_i=u+I=2\int P$ over the reciprocal wall. In each Cauchy estimate equality requires slope proportional to a continuous weight nonzero at a flat edge. Strictness follows. Integrating the decreasing square root against $dc$ uses the first lower bound; the increasing one uses the second via $-d(1-c)$. Since $d(P/a)=r\,dP/a^2$ and $-d((u-P)/a)=dP/a^2$, substituting $u-P$ or $P$ equal to a square gives exactly the arctangent and inverse hyperbolic tangent factors (15). No division by a vanishing slope. **Each excludes only its edge**; divide gaps by $L_0$ physically. Narrowing the smooth drop squeezes the reciprocal moment to either edge at $u=1/12$, not with a shared derivative budget.

### Journal only · P07f.14d–g

**.14d–e pass.** Use $0<u<W$, finite $J_0>6$, $J\le J_0$, and an interior winner. Solving $r\le a(1+Wc)\le1+W$ gives exactly the clipped lower integrands $h_o,h_i$ of lines 13–15. The passive lengths in profile value are $1-u/W,(W-u)/(rW)$. Their squared slope cost is at least $m^2/D$ even with flat intervals. Cauchy on the active set yields .14d; substituting the comparison losses $rWc/(1+Wc)$ and $r-(1+W)/(1+Wc)$ in the two comparison integrals recovers (15)'s numerators after including $1/W$.

For either $h$, define $A=\int_0^1\sqrt{h+t}$ and $B=\int_0^1(h+t)^{-1/2}$. The derivative of $A^2/J_0-tD$ is $AB/J_0-D$; strict Cauchy makes $AB$ decrease from infinity (positive passive length) to one. At its unique crossing of $J_0D$, $k=J_0/A$, equality needs $c'=k\sqrt{h(c)+t}$. Integrating its reciprocal gives length $D$, cost $J_0$, unique absolutely continuous minimizer and value $V=2(A^2/J_0-tD)$. Its positive minimum slope $\mu=k\sqrt t$ makes the passive cost strictly larger than $m^2/D$. Thus .14d is weaker; smooth flat equality is impossible.

**.14f passes, including compactness.** Now $u=1/12,W=2$. For the outer comparison set $E=g_o-V$. Expansion gives
$$
 2\int (u-P-h_o(c))\le E,\qquad \int(c'-k\sqrt{h_o(c)+t})^2\le k^2E/2.
$$
The first integrand is nonnegative. $P'\le rWc'$ and the common cost bound give uniform square-root moduli for both functions; no compactness of the pulses is needed. If $E\to0$, uniform subsequential convergence and the square estimate give strong slope convergence, the unique limiting profile and $P=u-h_o(c)$ everywhere. Positive loss at each $x>l$ forces $\liminf s\ge3$. On $c\ge u/W+\epsilon$ the remaining loss vanishes in the limit. Where $c'\ge\mu/2$ use $w\,d\tau=dP/(ac'x^2)$; elsewhere the length tends to zero and $d\tau/dx\le9$ on visited portions. The low-profile gain costs at most $u/W+\epsilon$ by unit pulse mass. Core time is bounded above by wall gain plus $(3-s)_+$; no exterior gain. Thus $\limsup H\le1/8$, contradicting $H\ge1-u(s-2)>5/6$.

**R18v6M2 · independent quantitative strengthening, not a v6 claim.** With $t,\mu$ for the outer relaxed problem, I obtain
$$
 E\ \ge\ \min\left\{\frac{t}{240},\ \frac{u\mu}{14400},\ \frac{25}{252(5184J_0/\mu+36/t)}\right\}>0.
$$
If $E<t/240$, the square estimate gives $c(l+v)\ge\mu v-k\sqrt{vE/2}\ge\mu v/2$ for $v\ge1/120$. If $s\le20/7$, the interval $1/120\le v\le1/60$ is unvisited ($l+1/60=7/20$). There $P=0$ and $u-h_o(c)\ge uc$, giving the second bound. Otherwise $(3-s)_+\le1/7$. Wall gain must exceed $(5/6-2/7)/3$ by the core-time bound. The part with $c\le1/12$ gives at most $1/12$, so the rest must give more than $25/252$. Crossing $1/24\le c\le1/12$ takes reciprocal width at least $1/(576J_0)$, and $h_o=0$ there. Hence the loss remaining at the upper crossing is at most $288J_0 E$ by monotonicity and the first estimate. On the remaining wall, where $c'\ge\mu/2$, gain is at most $18/\mu$ times this loss. The exceptional set has length at most $2E/t$ by the square estimate and gain at most $36E/t$. This proves the third alternative. No optimality asserted.

**.14g passes separately.** The inner relaxed slope is nondecreasing, so $c$ lies below its chord and $\chi(y)\le6/y-2$. For the ideal height-two first half pulse, the unique $\chi(s_*)=23/26$ gives $2<s_*\le52/25$; core entry takes at most $s_*-2$. From three it takes at least $(4\log2-1)/3>1/2$. For depths reaching two during the pulse, writing $T_*(s)=\int_2^s dy/(1+2\chi(y))$, shutoff radius is $1/2+3T_*(s)$ and $H+us=rs-1-3T_*(s)$, with derivative changing strictly from positive to negative at $s_*$. Shallower than two loses by $H\le1$. For nonentrants up to three gain is at most $1/2$; from three to $7/2$ it is at most $\min(s-5/2,7-2s)\le2/3$. Even adding $7u/2$ loses to $1+2u$. Beyond that gain is zero and $6u$ loses. Thus this selects the **global** depth, not a spurious stationary branch.

At peak throughout the visited wall, $a(1+2c)=3$ by matching to the core; the unvisited part has $P=h_i(c)=0$. The ideal rectangle and nonsmooth wall are not admissible examples. Taking interior budgets up to $J_0$ gives uniform convergence by continuous inversion. Compress with width fraction greater than the budget ratio to retain slack; mollify the constantly extended rise within the free margins (convolution contracts the slope in $L^2$). Translate and mollify the rectangle with smaller support radius than translation; mass and peak persist. Uniform profile and $L^1$ pulse errors bound the trajectory error uniformly by Grönwall with the **limiting** Lipschitz profile. Unique ideal depth then forces convergence of every maximizing depth. At fixed radii in $(2,s_*)$ arrival is strictly after zero and before shutoff, with convergent times by inward speed at least one. From there to core entry the approximants are eventually at peak, hence have exactly $P=r-3/(1+2c)$. Larger radii are eventually unvisited. Bounded convergence (ignore the single threshold radius) proves the inner infimum. Nonattainment follows from the relaxed nonzero edge slopes. No uniform higher-jet bounds or conclusion for the fixed recipe (6).

## 6. Formal perimeter, chronology and holds

**R1/S12b partial.** Read-only status on `achronal-endpoint-deficit`: intact lock, one root. I matched the live statement, proof and submission source to the [public archive](https://github.com/benbromhead/alcubierre_metric/tree/78c05c7447f9f5e2a3af2891193a6b5d389963e4/research/proofs/achronal-endpoint-deficit/). SHA-256: [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/78c05c7447f9f5e2a3af2891193a6b5d389963e4/research/proofs/achronal-endpoint-deficit/Challenge.lean) `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617`; [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/78c05c7447f9f5e2a3af2891193a6b5d389963e4/research/proofs/achronal-endpoint-deficit/src/Main.lean) `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61`; [receipt](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/78c05c7447f9f5e2a3af2891193a6b5d389963e4/research/proofs/achronal-endpoint-deficit/receipts.json) `2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e`. Lines 1–46 identical: triples, displacement, closed launch bound (7–12), global support (16–18), neighborhood feasibility, everywhere derivatives, unit speeds and derivative at zero, two-sided primitive derivatives and continuity (22–43), orthogonal existence (45–46). Challenge 51–65 equals Main 106–120: **every** qualifying maximum and direction at **every** $r>1$ in the premise; orthogonal instance plus **any** common-interval pair at the selected point. Main 48–101 gives second derivative, reverse triangle and FTC; 121–174 selects and sums. Only the weak product inequality is in `Arrival.advance`; strict negativity is arithmetic. Frozen line 66 is the placeholder, not the proof. No example, other tilt, tensor or journal result certified.

12 December 2026 UTC: creation 05:56:51 → submission 186 at 06:00:47 (zero errors/sorries) → receipt 149 at 06:00:52–06:01:52, plain accepted exit 0, reported nanoda and lean-default. Run-file configuration and matched sidecar reported. I checked the seven input hashes against the receipt and checksum list, including Mathlib-only Statements. [Comparator](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/78c05c7447f9f5e2a3af2891193a6b5d389963e4/research/proofs/achronal-endpoint-deficit/comparator.json): Challenge/Main, only `Arrival.advance`, nanoda enabled, propext, Classical.choice, Quot.sound. Lean `leanprover/lean4:v4.35.0`. [Manifest](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/78c05c7447f9f5e2a3af2891193a6b5d389963e4/research/proofs/achronal-endpoint-deficit/lake-manifest.json) `51a793214f20`: Mathlib resolved `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake and export HEAD, **input tag** `v4.35.0` differs; historical warning retained. Other resolved pins plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Public package configurations returned at all nine full pins.

Anonymous public metadata and raw bytes checked, times UTC: 12 Dec 06:17:31 [6d93a11d](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) v1 `a7f5001c` and report 1 → 08:25:07 [73387c73](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) reports 2–3 → 09:11:40 [8c403a4e](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) joint proof/statement backfill → 11:11:33 [22410234](https://github.com/benbromhead/alcubierre_metric/commit/224102343a2c39b59572ab8c65d300fd08bbb081) → 19:14:16 [fdf8f323](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) v2 `8dc0118a` [missing both roles](../../logs/029-draft-and-request-reconciliation.md#L13) → 13 Dec 06:19:18 [eb79c1fb](https://github.com/benbromhead/alcubierre_metric/commit/eb79c1fb37feda5a49d209203fc367d55c52df20) v3 `cdbfa91a` reports 4–5 → 28 Dec 16:28:42 [6fc3975a](https://github.com/benbromhead/alcubierre_metric/commit/6fc3975a895d0803188042586b14d4a786ed36bb) v4 `4727c47b` reports 6–7 → 29 Dec 07:23:17 [78c05c74](https://github.com/benbromhead/alcubierre_metric/commit/78c05c7447f9f5e2a3af2891193a6b5d389963e4) v5 `8e0acb88` reports 8–9 → local v6. All nine archive files matched at backfill, `22410234` and v3–5. Prior reports matched their public revisions. **HOLD:** public bytes do not authenticate challenge-first publication, exact historical imports, checker builds or full logs. Missing historical artifacts are internal-only or unavailable, **not independently replayable from this extract**. No clean pinned replay or paranoid check run here; [instructions](../proofs.md) are not evidence of one.

**R18v5E5 partial.** V4–5 pins pass. For [8] the lead's archive audit reports matching internal copies for 235/1094 `48ee7fa4` and 236/1099 `e737f68c` and completion evidence for 237/1127. I checked the cited records, not private attachments. No authenticated standalone 237 audit or public authentication of that sequence; HOLD direct provenance and any generalization. Reopen affected checks for changed evidence.

## 7. Primary comparisons and request dispositions

Numbering follows v6. I opened the texts at the following passages, not just abstracts.

* [1] [Crandall–Ishii–Lions](https://arxiv.org/pdf/math/9207212), §3 p. 17 before (3.9): identity/negative-identity blocks on $(r\xi,\eta)$ at unit coefficient; no viscosity theorem needed.
* [2] [Olum](https://arxiv.org/pdf/gr-qc/9805003), pp. 4–6 Condition 1(i–ii), (3)–(8): geodesic surfaces and one causal pair, path genericity, negative Ricci term and opposing final expansion tests. See M1; not the quantitative complete-line estimate.
* [3] [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021), (2),(9), §2 Theorem 1 p. 6, §3 (16)–(17), Theorem 2 pp. 12–13: null convergence and global genericity. First adds null completeness and both events outside the enlarged compact set with causal but not chronological relation; second uses smooth completion, timelike boundary, strong causality, compact diamonds and relative boundary of interior-reachable arrivals. Neither applies here.
* [4] [Graham–Olum](https://arxiv.org/html/0705.3193v2), §I Condition 1, IV.1 Theorem 1, proof and wormhole example, IV.4 last two paragraphs: conjectural self-consistent complete achronal ANEC. Simply connected, asymptotically flat, globally hyperbolic and generic setting; order at null infinity, no inference from fastest in a homotopy class or partial integral alone.
* [5] [Fewster–Kontou](https://arxiv.org/html/1907.13604v1), conventions after §1, §2.2 (18)–(22): $+---$, $G=-8\pi\mathcal T$, affine normal curve, fixed final point, parallel arms weighted one to zero. Not the moving endpoint construction.
* [6] [Piccione–Tausk](https://arxiv.org/pdf/math/9905136), §2 pp. 3, 9–10 (1),(11), Theorem 2.7: same commutator, reversed curvature arguments, initial minus/final plus shapes; normal incidence, terminal Jacobi coverage and inclusion of the Jacobi subspace for their decomposition.
* [7] [Santiago–Schuster–Visser](https://arxiv.org/html/2105.03079v2), (2.1) and following text, (2.3),(3.2),(3.19),(4.1): smooth bounded flow and derivatives, unit lapse, Euclidean slices; symmetric gradient and Eulerian $G_{00}/(8\pi)$. **R18v4C2 resolved:** flow is minus their ADM shift.
* [8] [009:49–53](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) `c0b8a1438a65` and [041:45–51](../../logs/041-hourly-findings-posts-38453871.md#L45-L51) `b73a219a9371`: prior common-weight bound and projected control construction. See E5.
* [9] [Lobo–Visser](https://arxiv.org/html/gr-qc/0406083v2), II (1)–(2) and following velocity definition, II.1 (4)–(5),(10)–(13),(15)–(16): moving center tied to velocity, matching local jets and $8\pi$ conversion. Slice cost and directional mean, not a line average. **R18v4P4a passes.**
* [10] [Le v6](https://arxiv.org/html/2602.18023v6), (8), §3.5 (35), Table 8(a–b): geometric $8\pi$, initial-unit finite geodesic windows without tail bounds versus projected directions along coordinate paths. Initial normalization here divides $I$ by $r$. **R18v4P4b passes.**
* [11] [28 December](../../logs/20261228T160002Z.md#which-line-is-selected), .7–15 and .11a; [12] [29 December](../../logs/20261229T070002Z.md#two-different-costs-of-approaching-the-wall-limits), .9b/.10c/.14a–c/.17–19a and [assessment](../../logs/20261229T080002Z.md#incoming-endpoint-evidence): analytical records, checked above. **R18v4E1** journal clarification present: separate 2048-step narrow-wall runs, not the full-width sequence. Those old surrogate samples and depth-uniqueness diagnostics unchecked, not premises.
* [13] [Martín–Moruno–Visser](https://arxiv.org/html/1802.00865v2), §2 (21)–(24), §5 closing stability paragraph: contravariant flux $-j_{\rm ax}$, no causal eigenvector, transverse pressure allowed, stable Type IV; not necessarily the stripped core.
* [14] [Rodal v1](https://arxiv.org/html/2512.18008v1), §3 (8),(11)–(12), §4.1.2 “Structural stability,” §4.2.1 Alcubierre cut and Fig. 6(a,c) caption/discussion: minus-flow sign and numerical axial precedent. “All radii” cannot transfer to flat parts; the claim that conjugate orthogonality is generically lost conflicts with self-adjointness. No numerical data taken from the plot.
* [15] [Bobrick–Martire](https://arxiv.org/html/2102.06824), Appendix A.3 (27)–(29) and next solution: same radial cost with decay at infinity and inverse-radius extremal tail, not smooth finite joins or an affine selection constraint.

**R18P2/P07f-P2, S10d–e:** scoped abstract, regimes, table and numbered comparisons present. **R18v6M3 · minor notation:** reserve $t$ for the flux coordinate in §1; denote boost rapidity separately in §4.5, and use a dummy frame index other than endpoint velocity $\eta$ in §4.4. No numerical change. **R7/S10a, R9/S10c:** outside FRW synthesis, not P05, a propulsion claim or a verified pipeline. S10.1–10 correspond here to R3, R7, R9, R1, S12/R8, R2, S10d, S10e, S11 and S10c. R10–17, R19, S01a–c, S02a–d/d.1, S03a–e/e.1, S04a–d, S05a–d/c.1–2, S08a–e concern other examples. S11a/a.1, b/b.1/b.2 including a–e, b.3–4 concern other source models and order reduction; unchecked here, no sibling hold lifted.

**S12a:** correctness half only; require independent physical-relevance review and calculation on the same bytes, including separate checks of additions. **R8/S12c: HOLD. Human QFT-on-curved-spacetime specialist review required before submission.**

## 8. Independent runnable diagnostics

I ran my own code in isolated JS eval. Save as `r10.js`; run `bun r10.js`. No packages, files or project code used as input. The coordinate calculation differentiates $g_{00}=b^2-1$, $g_{01}=-b$, spatial identity and their inverse directly on integer two-jets. It constructs the connection, differentiates it and contracts curvature before transforming to the Eulerian frame; time-only cases also test every curvature component. The spectral check tests the eigenvector equation and scaled orthogonality of symmetric corrections, including a null endpoint. For the journal I use Simpson quadrature with $h=uv^2$ and the **inverse** rational profiles on the active sets, passive length integrated exactly, bisection in $(0,1)$ for the displayed budgets only. $14.226877$ is illustrative, not a bound on (6). No finite test or symbolic reduction is a certificate.

~~~js
function reductions() {
  const U = [0, 1, 2, 3], S = (f) => U.reduce((x, i) => x + f(i), 0), M = (f) => U.map((i) => U.map((j) => f(i, j)));
  let err = 0, flat = 0, events = 0;
  for (let b = -2;b <= 2; b++)
    for (let t = 0;t <= 30; t++) {
      const d = U.map((i) => t ? (t * (i + 2) + 3 * i * i) % 11 - 5 : i ? 0 : 3);
      const h = M((i, j) => t ? (t * (i + j + 1) + 2 * i * j) % 7 - 3 : i + j ? 0 : 2);
      const inv = M((i, j) => i + j === 1 ? -b : i !== j ? 0 : i === 0 ? -1 : i === 1 ? 1 - b * b : 1);
      function dg(i, j, m, n) {
        let v = n == null ? d[m] : h[m][n];
        return i + j === 1 ? -v : i + j ? 0 : 2 * (b * v + (n == null ? 0 : d[m] * d[n]));
      }
      const dinv = (i, j, m) => i + j === 1 ? -d[m] : i === 1 && j === 1 ? -2 * b * d[m] : 0;
      const low = (p, i, j, n) => (dg(j, p, i, n) + dg(i, p, j, n) - dg(i, j, p, n)) / 2;
      const G = U.map((a) => M((i, j) => S((p) => inv[a][p] * low(p, i, j))));
      const D = (m, a, i, j) => S((p) => dinv(a, p, m) * low(p, i, j) + inv[a][p] * low(p, i, j, m));
      const R = (a, i, m, n) => D(m, a, n, i) - D(n, a, m, i) + S((p) => G[a][m][p] * G[p][n][i] - G[a][n][p] * G[p][m][i]);
      const r = M((i, j) => S((a) => R(a, i, a, j))), sc = S((i) => S((j) => inv[i][j] * r[i][j]));
      let q = d[2] ** 2 + d[3] ** 2;
      err = Math.max(err, Math.abs(r[0][0] + 2 * b * r[0][1] + b * b * r[1][1] + sc / 2 + q / 4), Math.abs(r[0][1] + b * r[1][1] - (h[2][2] + h[3][3]) / 2), Math.abs(r[1][1] - sc / 2 + 3 * q / 4));
      if (!t)
        for (let a of U)
          for (let i of U)
            for (let m of U)
              for (let n of U)
                flat = Math.max(flat, Math.abs(R(a, i, m, n)));
      events++;
    }
  console.log(events, err, flat);
  let res = 0;
  for (let f of [-3, 1])
    for (let p of [-5, 0, 1, 2, 6])
      for (let z of [0.5, 0.5001, 0.63, 0.98, 1]) {
        let v = [Math.sqrt(z), 0, Math.sqrt(1 - z), 0], l = p * (1 - z), g = [-1, 1, 1, 1];
        let A = [[0, -f, 0, 0], [f, 0, 0, 0], [0, 0, p, 0], [0, 0, 0, p]];
        let d = Math.sqrt(f * f * z + p * p * z * (1 - z)), w = v.map((x, i) => x - g[i] * (l * x - S((j) => A[i][j] * v[j])) / d);
        let E = M((i, j) => d * (+(i === j) - 2 * w[i] * w[j] / S((a) => w[a] * w[a])));
        for (let i of U) {
          res = Math.max(res, Math.abs(S((j) => (A[i][j] + g[i] * E[i][j]) * v[j]) - l * v[i]));
          for (let j of U)
            res = Math.max(res, Math.abs(S((a) => E[a][i] * E[a][j]) - (i === j ? d * d : 0)));
        }
      }
  let C = 749568 * 4672 * 3520;
  console.log(res < 1e-12, C, (2 * 32 * Math.log(13 / 12) * 1e32 / (26 * 3 * C)).toPrecision(7), (1.15e34 / (24 * C)).toPrecision(7));
}
function gaps(N, J) {
  const u = 1 / 12, W = 2, r = 1 + u;
  for (let inner of [false, true]) {
    const m = inner ? 23 / 26 : 23 / 24;
    function AB(t) {
      let A = m * Math.sqrt(t), B = m / Math.sqrt(t), sum = 0, A0 = 0;
      for (let i = 0;i <= N; i++) {
        let v = i / N, h = u * v * v, dz = (inner ? (1 + W) / (r - h) ** 2 : r / (1 + h) ** 2) * 2 * u * v / W;
        let wt = (i === 0 || i === N ? 1 : i % 2 ? 4 : 2) * dz / (3 * N), s = Math.sqrt(h + t);
        A += wt * s;
        B += wt / s;
        sum += wt * h / s;
        A0 += wt * Math.sqrt(h);
      }
      return [A, B, sum, A0];
    }
    let lo = 0, hi = 1;
    for (let i = 0;i < 64; i++) {
      let t = (lo + hi) / 2, [A, B] = AB(t);
      if (A * B > J / 6)
        lo = t;
      else
        hi = t;
    }
    let t = hi, [A, B, F, A0] = AB(t), k = J / A, a = k * Math.sqrt(t), V = 2 * (A * A / J - t / 6);
    let test = inner ? 1 / (1 / 3 + m / a) : Math.min(t / 240, u * a / 14400, 25 / (252 * (5184 * J / a + 36 / t)));
    console.log(inner ? "inner" : "outer", N, J, [2 * A0 * A0 / J, 2 * A0 * A0 / (J - 6 * m * m), V, test].map((x) => x.toPrecision(10)).join(" "), Math.abs(2 * F / k - V) < 1e-13 && Math.abs(B / k - 1 / 6) < 1e-12);
  }
}
reductions();gaps(512,14.226877);gaps(2048,14.226877);gaps(2048,6.1);
~~~

Observed: jet count, maximum frame error and time-only curvature; spectral errors below $10^{-12}$, component factor, ray/global thresholds. Remaining rows: edge, subdivisions, budget, (15) bound at budget, .14d, .14e, M2 extra bound (outer) or ideal depth (inner), agreement of direct relaxed integral and width with the formulas. Decimals are **not enclosures**.

~~~text
155 0 0
true 12326975569920 5.327833e+17 3.887139e+19
outer 512 14.226877 0.000008750607565 0.00001428261160 0.00001429702633 7.438843578e-8 true
inner 512 14.226877 0.00007154295402 0.0001067849743 0.0001073636948 2.007149789 true
outer 2048 14.226877 0.000008750607565 0.00001428261160 0.00001429702633 7.438843577e-8 true
inner 2048 14.226877 0.00007154295402 0.0001067849743 0.0001073636948 2.007149789 true
outer 2048 6.1 0.00002040882254 0.0002111555915 0.0002829524966 0.00001300734160 true
inner 2048 6.1 0.0001668578372 0.0007245734810 0.001092031537 2.057927583 true
~~~
