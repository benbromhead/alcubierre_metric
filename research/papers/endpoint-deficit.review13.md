<!-- review: physics 83f004d50b2b9bb3c2051a54f8664bb8a81b30179484fb194311917abcb9c110 -->
# P07f · Physical-relevance review 13 · revision 7

**Independent agent verdict: accept the scoped analytical application; retain the Euclidean result as an internal helper. HOLD matter realization and submission.** The reverse acceleration is now right, independently of whether the error would affect the trace. This is not peer review, a Lean check of the geometry or an independent replay.

**Abstract.** The illustrative $\delta/R=1/2$ gives a sharp product $-1/8$. The full compact pulse instead uses $T=\delta=1$, $R=6$, $M=2$, $r=13/12$. For final-unit affine time speed I find $-1/12<L_0\mathcal I<-1/18$ on a complete achronal line, stronger than $L_0\mathcal I\le-1/180$. At $L_0=10^{16}\ell_P$ the simultaneous Eulerian Planck bounds through two derivatives are $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$; the pointwise relative affine test fails. Required stress is locally Type IV. **New:** a transverse point raises the global necessary coefficient floor of §4.5 to $3.10\cdot10^{20}$ under exactly its contraction ansatz. **Journal only:** the outer separation and local repair costs pass. The pressure ratio can sweep the real line on a single timelike curve. The NEC distance has direct prior overlap with Le [10]. None of these tests constructs matter.

## 1. Evidence and scope

I hashed [v7](endpoint-deficit.md) at SHA-256 `83f004d50b2b9bb3c2051a54f8664bb8a81b30179484fb194311917abcb9c110` and compared the actual original v6 `68517157310cd5499a3b7c4cd560c0cadf606ab04d6a37c181bd7c2735cd69c4`, [report 10](endpoint-deficit.review10.md) `a928ef83324c94a99884b24e34089a5bf4fb9b08ed55e22270ef27080ece9591` and [report 11](endpoint-deficit.review11.md) `b00738e7d3f6e9e1c312cec27e1f1bae2d4346f5de2e0b7ab76bd8f77edcbc93`. Report 11's objection outweighs report 10's contracted test on v6; neither verdict transfers. I used no other v7 report.

Matching original/working request and evidence files (SHA-256 prefixes): [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [011:67–73](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L67-L73) `ce2380317a57`, [029:13](../../logs/029-draft-and-request-reconciliation.md#L13) `a9dff10fb9e9`, [049](../../logs/049-review-endpoint-deficit.md) `b1d276cde115`, [11] `5e068d10cadf`, [12] `a1250712b5c0` and `e923e3f7dac6`, [16] through the R18 closeout `fbb124a052cf`. Early journal cuts [11] first 52 and [12] first 29 lines `cd67aa53860a` and `f97f5f5bc3f4`. Supplemental cuts below include terminating LF. All journal claims remain outside receipt 149.

| Symbol | Meaning here |
|---|---|
| $S,K_R,T,\delta,R,M,r,u,L,e,n,\gamma$ | Relation, closed-start truncation, cut duration, excess, cutoff, travel ceiling, tilt, tilt excess, scaled norm, aligned direction, flow axis, coefficient $uR/\delta$ |
| $\xi,\eta,A,B,F,k,C,q$ | Endpoint velocities, accelerations, primitive, density, quartic size and equality tilt |
| $g,\tau,b,w,W,\chi,\nu,\pi_*,\mathsf B$ | Metric, coordinate time, axial flow component, pulse, peak or upper cap, radial profile, control, adjoint, spatial flow derivative |
| $\lambda,K,\alpha,\ell,\mathcal R,\mathcal P,\mathcal I,I$ | Affine parameter, tangent, time speed, cut length, curvature, null Ricci contraction, complete physical integral, $L_0\mathcal I$ |
| $D_i,N_\pm,\Theta,E_i,Z_i,f,O,d_{\rm J}$ | Eulerian frame, axial null vectors, symmetric flow gradient, parallel vectors, spatial variations, common weight, transverse transport, Jacobi scale |
| $s,H,y,\beta,x,c,P,J,J_0$ | Launch depth, drift gain, incoming radius, incoming longitudinal flow derivative, reciprocal radius, reciprocal profile, speed loss, slope cost, budget |
| $G,G_N,L_0,\ell_P,\Lambda,\kappa,\mathcal T,\mathcal Q,\mathcal D$ | Einstein tensor, Newton constant, cut unit, Planck length, cosmological coefficient, coupling, required total, geometric model, residual |
| $j,p,a,b_p,z,\lambda_*,\vartheta,m_0,m,B_{\rm loc},D_{\rm loc}$ | Covariant axial flux, transverse pressure, their magnitudes, squared axial weight, candidate eigenvalue, rapidity, unit kernel peak, maximal radial slope magnitude, coefficient budget, jet factor |
| $g_o,g_i,h_o,h_i,t,\mathcal A,\mathcal B,k_*,\mu,V,E$ | Outer/inner gaps, comparison weights, positive multiplier, two dual integrals, slope coefficient, least relaxed slope, outer relaxed value, excess |
| $d_N,d_D,d,\sigma$ | NEC and DEC repair distances, trial correction norm, Le multiplier |

**R18P2 / P07f-P2, R18v6M3, R18v6P2, S10d–e pass.** The abstract separates example from application. In v7 $t$ is the flux parameter and $\eta$ the endpoint velocity; $\vartheta,p_{\rm loss},\upsilon,\mathsf l$ replace competing uses. Coordinate versus frame connections and flux duration versus affine length are separate. Bun Markdown yielded two tables with 2 and 5 headings and 58 and 45 body cells respectively, no split rows. This checks structure, not a journal's TeX renderer. References follow the manuscript through [15].

## 2. Does the line follow?

* **R18c (§§1–2): yes for the actual quantifiers.** Positive $T,\delta,R$ and compactness give $L\ge T+\delta$. The projection is at least $L-uR\ge T+\delta/2$, so even a weak projected dominator must start inside by the inclusive tail cap. Inside, the final improvement plus $r$ times the start saving is nonpositive, hence both vanish. This is global support, not global norm maximality. Local two-sided feasibility and interiority suffice for the squared Hessian. Stationarity and a positive second derivative would make the first derivative positive immediately to the right, contradicting maximality. The velocity square is $u^2+r\|\eta-\xi\|^2$ at unit speeds. The weak product upper bound is strictly negative, not a strict inequality against its sharp value.
* **R18a (§3):** heading and branch obligations pass. At the translated ball extreme both accelerations equal the axis divided by radius. The unit ball gives $2+u=2u$ at $r=3$, a live interior obligation even at equality, none above. The singleton admits no unit variation. **R18b:** at $5/4$ the ball gives $-9/8$, the quartic gives $-2(q-1)^2/C$ before multiplication by $C$, hence $-1/8$ after. Off $q$ the optimal positive radius is $\min(1,(|q-r|/4)^{1/3})$; both rotations stay on their spheres and their velocity coefficients add to one even at saturation. Arbitrary $C$ precludes an unscaled uniform deficit.
* **R18b.1:** $\gamma=3/4$ allows a boundary win only in a tie with the origin; the interior choice then beats the escape cap strictly. At $\gamma=5/8$, offset $15/8$, radius $1/16$, translation $23/16$, the translated branch beats the centered one by $3/128$ but loses the half-margin. The limiting interior projection $2-\gamma$ is not attained. Above $3/4$, radius below $2-3/(2\gamma)$ permits a boundary-only win.
* **R18d, d.1 (§4):** continuity forces some negative open interval per arm, not a predetermined point. Stretching the linear primitive makes amplitude small and all positive-order density derivatives zero; endpoint-zero oscillations permit large derivatives. Repetition is legal but not a tensor trace. A global translation of Minkowski space gives only the negative second translation derivative in the spatial time-time connection; antisymmetrization and connection products give zero curvature and jets. Full competition beats $9/4$ with $5/2$ despite retaining support, and violates escape everywhere. True affine speeds $1,1$ give zero acceleration difference, not the artificial $-1/4$. No contradiction to the theorem.

**R18P1 / P07f-P1 passes for (6), not as a general ADM transfer.**

1. **R18P1.1 (§4.1).** Five half-widths give pulse support $[3/32,29/32]$, mass one, height two, core through two and exterior from three. Time is temporal even where $b>1$. All future causal arcs are graphs with measurable unit-ball control up to parametrization. Speed at most three and travel at most two place starts at six outside the support. The core ray reaches two but translation by $-2n$ improves the objective. Uniform limits preserve the 1-Lipschitz remainder after subtracting drift, so the uniformly bounded equicontinuous family with closed launch bound is compact. Not a finite search.
2. **R18P1.2 (§4.2).** At every required maximum, free signed launch variation at fixed control gives $\pi_*(0)=re$ for $\pi_*(1)=e$, $\dot\pi_*=-\mathsf B^T\pi_*$. In particular the longitudinal response projects to $r$. Convex variation toward the normalized nonvanishing adjoint forces that control a.e. The smooth representative has spatial momentum $\pi_*$; differentiating the time momentum cancels explicit time dependence and gives $d\alpha/d\lambda=-\pi_*^T\mathsf B\pi_*$. Thus $\alpha=\|\pi_*\|$ and the matched infinite tails have speeds $r,1$, not reversed.
3. **R18P1.3 (§4.3).** Projection modulo $K$ preserves the Gram matrix. Differentiating $\pi_*\cdot Z_i=0$ makes $\dot Z_i-\mathsf B Z_i$ transverse to the control; normalizing the perturbed control realizes exactly this first variation. The common central time map permits both moving endpoints. Twice varying zero action gives final minus initial boundary term $e\cdot(B-rA)$ equal to integrated tidal curvature times $f^2$ **minus** $(f')^2$ per arm. Null additions vanish by parallelism and curvature symmetries. One common weight and the pre-unit Hessian give the column sum $\|f(\ell)O-rf(0)\mathrm{Id}\|_{\rm HS}^2$; only weight one is needed for the orthogonal unit instance. With $L\le5/2$, $2u^2/L\ge1/180$ in cut units and flat tails add zero. A lower bound on $L$ would not suffice. No $r<1$ conclusion from the root. R18P1.4 below.

**R18v5C1, E1 (§4.4).** At $e=-n,s=2$ the fixed direction gives at most $1+2u$, so attaining $2+2u$ indeed needs a new direction. The bounded divided-difference integrating factor propagates any positive-measure deficit to a strict terminal loss. Maximizing jointly gives $1+\max(H+us)$. Unit gain with derivative zero at two, zero gain from four, and comparison with six give $2<s<4$, $H\ge u(6-s)>0$ for every interior winner, **including a tie**. Hence no external dominator. The ratio $H/(6-s)$ increases at two and vanishes at four; its maximum lies strictly between $1/4$ and $1/2$. At the transition both kinds win; above it only boundary winners remain.

Equality forces direction and control $n$, hence a constant transverse offset. Travel at most two keeps the comparison coordinate negative. Differentiating in launch depth gives $\int\beta\,d\tau=\log r$, $\beta=-w\chi'(y)$. Thus there is an open active drop, excluding nonzero offset. On axis $\dot\alpha=-\alpha\beta$; the loss has mass $u$ entirely in $2<y<3$. Therefore $I=-2\int\alpha\beta/y\,d\tau\in(-u,-2u/3)$ without assuming a unique depth. This also shows $\mathcal P\le0$ with strict inequality somewhere.

**R4, R6, R18v5P1 (§§4.2, 5).** An arbitrary timelike bypass extends along the line beyond both cuts and the bypass. Small inward velocity changes on both outer flat pieces persist by continuous propagation and openness of the bypass relation; strict flat-leg slack improves both cut projections, impossible by support. Independently, on whole transverse planes the axial endpoint coordinates force equality in the comparison above: the only pair and arc up to parametrization survive even without a start cutoff. Collar disks contain straight spacelike radial geodesics. The nonzero tidal trace implies path genericity by contracting [3, (9)] with two complementary null and two transverse vectors. Entirely exterior rays defeat global genericity.

An open slab is an extendible proper subset, cutting the line at finite affine parameters; its inclusion is not proper (approach a cut inside a compact coordinate box). The pulse's local energy failures already occur inside. In the full chart bounded travel at finite time gives causal continuation and Cauchy slices. For a nonconstant geodesic normalized to squared norm $0,\pm1$, on each $|\alpha|>1$ excursion the squared momentum ratio is at most two. Integrate $|d\log|\alpha|/d\tau|\le10w$ from the last unit crossing or initial datum; the uniform bound does not compound across excursions. Velocities stay bounded, giving smooth continuation including turning spacelike geodesics. The translated flat control is complete by straightening. For either full spacetime an extension boundary would admit a short geodesic from the image in a convex normal neighborhood; completeness and uniqueness keep its endpoint in the image. This excludes proper connected smooth same-dimensional extensions, not arbitrary low-regularity extensions. No round-sphere hypothesis here.

**R18v6M1 / .17b passes.** Rotational equivariance makes the symmetric axial screen tidal operator $\mathcal P\mathrm{Id}/2$. The normal plane congruence starts with unit Jacobi scale and zero derivative, so $d_{\rm J}''=-\mathcal P d_{\rm J}/2$ keeps the scale convex and at least one before any putative future zero. The optical matrix is scalar. Shear vanishes despite path genericity. This rejects a shear inference from genericity alone, not [2]'s WEC obstruction: negative Ricci already violates the energy hypothesis.

## 3. Tensor, simultaneous regime and source

**R18v6P1 / P07f.20 resolved (§4.4).** Write $b_i=\partial_i b$, $b_{ij}=\partial_i\partial_j b$ in unit lengths. The only independent frame brackets are $[D_0,D_i]=-b_iD_1$. Koszul gives $\nabla_0D_0=0$, $\nabla_iD_j=\Theta_{ij}D_0$, $\nabla_iD_0=\sum_j\Theta_{ij}D_j$, $\Theta_{ij}=(\delta_{i1}b_j+\delta_{j1}b_i)/2$. Torsion fixes $\nabla_0D_1=\sum_{i=2,3} b_iD_i/2$. Consequently in **frame** components

$$
\nabla_{N_+}N_+=(b_1,b_1,b_2,b_3),\qquad
\nabla_{N_-}N_-=(b_1,-b_1,-b_2,-b_3).
$$

Both time components come from $\nabla_1D_1$, with squared coefficient one. For transverse $i$, $\nabla_i N_\pm=\pm b_iN_\pm/2$; the disputed longitudinal term contributes nothing in the differentiated transverse pairing. The first derivative, subtracted derivative and bracket contribute $\pm b_{ii},-b_i^2/2,-b_i^2/2$ respectively. The two longitudinal null-frame trace terms vanish by antisymmetry. With $Q_\perp=b_2^2+b_3^2$, $H_\perp=b_{22}+b_{33}$, summing the spatial sections and using the two null traces gives

$$
(G_{00},G_{01},G_{11})=(-Q_\perp/4,H_\perp/2,-3Q_\perp/4),\qquad G(N_\pm,N_\pm)=-Q_\perp\pm H_\perp.
$$

Thus opposite signs on the active axis, not opposite line integrals. The code in §7 contracts all frame curvature entries via Ricci without assuming these reductions.

**R3, R18v4C1/P1/P2.** One derivative per box through four costs one inverse half-width each. On the wall radius jets are bounded by $1,1/y,3/y^2,15/y^3$ from the radial projector; the Cartesian fourth-order allowance $17420<32^4$ suffices. Leibniz at remaining order three gives frame-differentiation cost at most $32(1+6\cdot8)=1568$. With bracket/connection bounds $64,96$, curvature costs $2(1600)96+48(96)^2=749568$. Rank/output-order pairs $(4,1),(5,0)$ cost $4672,3520$ separately, not a common $5440<5000$. Scaling by $L_0^{-2-j_0}$ for derivative order $j_0=0,1,2$ gives the abstract bounds. The unit-drop transverse witness has spatial sectional component $-L_0^{-2}$, at least Planckian at $L_0=\ell_P$. At large scale this lower bound on the denominator gives global ratios at most $5\cdot10^{-7},2.5\cdot10^{-19}$ with Planck factors. This is not uniform in boosts. Flat control passes absolute joint tests, with undefined zero-denominator ratios.

Here $1\le\alpha\le r$ gives $L_0/r\le\ell\le L_0$. Integrate from the nearer zero-data end: the envelopes have integrals $\ell,\ell^2/4,\ell^3/24$ times the respective suprema. The strict line bound gives strict floors $1/(18L_0^2),2/(9L_0^3),4/(3L_0^4)$ for $|\mathcal P|,|\mathcal P'|,|\mathcal P''|$ in supremum. Conversely $|\mathcal P''|\le C_*|\mathcal P|$ with finite $C_*$ propagates zero data by two integrations on intervals with $C_*\Delta^2/2<1$; continuity covers boundaries of the zero set. No dilation passes that pointwise test. Smooth narrowing sequences need not preserve any common upper jet bounds.

**R18P1.4, R18M4.1, R18v3P1, R18v4P3, R2/S10b (§4.5).** With light speed and $\hbar$ one, $G_N=\ell_P^2$. For $G+\Lambda g=\kappa\mathcal T$ including all other terms on the right, fixed $\kappa=8\pi\ell_P^2$ has normalized minimum one by stipulation. The metric term drops out. The stress integral lies between $-1/(96\pi\ell_P^2 L_0)$ and $-1/(144\pi\ell_P^2 L_0)$, in inverse length cubed. At $\Lambda=0$, modeled stress enters $\mathcal Q$ multiplied by positive $\kappa$; moving finite curvature terms from the left reverses their sign. The benchmark has zero real scalars, zero spinors under either counting, zero vectors, zero finite counterterms and no state term. No nonzero anomaly sign or subtraction prescription inferred. $\mathcal D=G-\mathcal Q$ is a **residual** in inverse length squared. The mean-value density witness is $-10^{-32}\ell_P^{-4}/(8\pi)$, not an extremum.

Stress bumps $-1,+2$ with weights $3,1$ give weighted $-1$ but unweighted $+1$. This line has a stronger nonpositive sign, so continuous positive coupling brackets its stress integral between $\mathcal I/\kappa_{\min}$ and $\mathcal I/\kappa_{\max}$ without a universal coupling floor. Separately conserved total stress with smooth time-only coupling and constant $\Lambda$ demands a zero Eulerian row wherever the coupling changes, by Bianchi. The exterior forbids this for nonzero $\Lambda$; the active transverse wall forbids it for zero $\Lambda$ on active slices.

**R18v5P2/E3.** Axial rotations leave the transverse block $p\mathrm{Id}$, and the mixed axial block has off-diagonals $-j,j$, $j=w\chi'(y)/(yL_0^2)<0$, zero diagonal. Its nonreal pair survives identity shift and positive scaling. Boosted density $(j\sinh(2\vartheta)-\Lambda)/\kappa$ is unbounded below; no single perfect fluid can source this. A timelike eigenvector would have an invariant positive definite complement. Small real symmetric perturbations preserve the simple pair, and complex bilinear self-adjointness forces conjugate orthogonality by the eigenvalue difference. This is local algebra, not dynamical stability.

For Euclidean-unit timelike trial vectors $z>1/2$. The squared correction on such a vector is $j^2z+p^2z(1-z)+(\lambda_*-p(1-z))^2$. At the optimizing eigenvalue, a scaled symmetric reflection sends $(\sqrt z,0,\sqrt{1-z},0)$ to its required correction with operator norm exactly that length. Concavity gives (14): if $p^2<2j^2$ only the null limit minimizes, otherwise $z=1$ attains it including equality. These are not constrained field perturbations.

**R18v5E4 / S01d.** Residual NEC requires $\mathcal Q(N_+,N_+)\le G(N_+,N_+)$, not a tensor norm ordering. Only for the specified $\ell_P^2$ times quadratic curvature or second covariant derivative terms with absolute coefficient budget after full expansion, $D_{\rm loc}=12326975569920>749568^2$ gives the stated upper bound. The support width $26/32$ and $\int\beta=\log r$ give the line threshold $>5.32\cdot10^{17}$. The central four-box density on $[-1,1]$ is $(32-12v^2+3|v|^3)/96$ by single-face subtraction and reflection. Its even mollifier average $m_0>115/384$ by strict positive covariance on $[0,1]$. Centered box averaging preserves even decrease. Hence the **attained** minimum $L_0^2G_{00}=-100m_0^2$ is equatorial; on axis instead $-L_0^2G(N_+,N_+)=16m_0$, confirming the draft's global necessary bound $>3.88\cdot10^{19}$.

**R18v7P1 · stronger global test, not an error in v7.** Keep exactly $N_+$ and the same coefficient hypothesis. At peak time and $(0,5/2,0)$ in spatial cut units, $b_2=-20m_0$, $b_3=b_{22}=0$, $b_{33}=-8m_0$. Equation (12) therefore gives

$$
-L_0^2G(N_+,N_+)=400m_0^2+8m_0,\qquad
 B_{\rm loc}>\frac{400(115/384)^2+8(115/384)}{D_{\rm loc}}10^{32}>3.10\cdot10^{20}.
$$

This is a point witness, **not** the minimum of the null contraction. Indeed along this equatorial radius the magnitude with sign reversed is $4(\chi')^2-2(\chi''+\chi'/y)$; its derivative at the center is $-2(\chi'''-\chi'/y^2)<0$ since $\chi'$ is minimal there. Slightly smaller radii do better. No species bound or sufficient condition follows, and no such estimate for lower-order, nonlocal or independent state terms.

**R18v7P2 · separate conservation obstruction.** Even an arbitrary pointwise repair below cannot simply be assembled into a nonzero compactly supported, separately conserved DEC residual. Assume additionally the **entire** smooth $\mathcal D$ has compact spacetime support and zero divergence, not just a bound on one null entry. For $J^\mu_{\rm en}=-\mathcal D^\mu{}_\nu D_0^\nu$ one has $J^\tau_{\rm en}=\mathcal D_{00}$ in the frame notation for the density, and $\nabla\cdot J_{\rm en}=-\sum_{i,j=1}^3\Theta_{ij}\mathcal D_{ij}$. DEC on pairs $D_0\pm D_i,D_0\pm D_j$ gives $|\mathcal D_{ij}|\le\mathcal D_{00}$ by adding equal or opposite sign choices; causal flux bounds the mixed row too. Since $\sqrt{-\det g}=1$, the nonnegative slice integral of the density has derivative bounded in magnitude by itself times $\sup_{\mathbf x}\sum|\Theta_{ij}|$. It starts at zero and stays zero by Grönwall. Hence $\mathcal D=0$ everywhere. This is not an NEC-only theorem; compactness and conservation of the residual were **not** stipulated by the single-contraction ansatz.

**R5 · global conditions.** WEC and SEC imply NEC by null limits, DEC implies WEC. Negative somewhere suffices. The last pointwise constructions are discussed separately in §5.

| Object | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar relations and fluxes | undefined | undefined | undefined | undefined |
| Stipulated zero model, flat Einstein, flat vacuum stress and flat zero-model residual | saturated | saturated | saturated | saturated |
| Left-side $\Lambda g$ alone, either metric | saturated | iff $\Lambda\le0$ | iff $\Lambda\le0$ | iff $\Lambda\ge0$ |
| Pulse $G$, $G+\Lambda g$, zero-model residual | fails | fails | fails | fails |
| Required pulse total for the stated positive law | fails | fails | fails | fails |
| Pulse residual under §4.5 ansatz, $B_{\rm loc}\le3.10\cdot10^{20}$ at $10^{16}\ell_P$ | fails | fails | fails | fails |
| Unspecified model, including the local term given only a magnitude cap | unknown | unknown | unknown | unknown |
| Corresponding residual outside proved exclusions | unknown | unknown | unknown | unknown |
| Actual physical stress without a sourcing law | unknown | unknown | unknown | unknown |

## 4. Wall costs: manuscript versus journal

**R18v5C2, P3, E2 pass (§4.6).** The angular integral $8\pi/3$ yields signed peak slice cost $-L_0W^2J/(12G_N)$ for actual peak $W$, not ADM mass. With $x=1/y$, $J=\int(c')^2dx>6$ because constant slope cannot join smoothly to constants. At peak two the signed integral is below $-2\cdot10^{16}\ell_P^{-1}$ at the large scale. On an interior winner $\dot x=x^2(1+wc)$ and $P=r-\alpha$ changes from zero to $u$. Extend it constantly at unvisited ends, setting $w=0$ there. Then

$$P'=\alpha wc'/(1+wc),\quad I=-2\int x\,dP,\quad [\alpha(1+Wc)]'=\alpha c'(W-w)/(1+wc)\ge0.$$

The endpoint values give $c\ge P/(W\alpha)$ and $1-c\ge(1+W)(u-P)/(W\alpha)$. Integration by parts gives $g_o=-2u/3-I=2\int(u-P)dx$ and $g_i=u+I=2\int Pdx$. Cauchy with $c'$ is strict by continuity at the edge with positive weight and zero slope. Integrate the decreasing square root against $dc$, the increasing one against $-d(1-c)$, using the corresponding lower bounds. Differentiating $P/\alpha$ and $-(u-P)/\alpha$ gives $r/\alpha^2,1/\alpha^2$ against $dP$; substituting square roots gives precisely (15), without division by a possibly zero slope. Each excludes **one edge**. Physical gaps divide by $L_0$. At $u=1/12$ a narrowing drop squeezes the reciprocal moment to either chosen edge, not at a common slope budget.

**Journal [16] only, .14d–g.** I checked the first 34 and 46 lines (`5f493d5709a4`, `643f77000624`) as background to .14h. For $0<u<W$, $6<J_0<\infty$, $J\le J_0$, use the upper cap $W$. The two lower integrands are $h_o(c)=[(u-Wc)/(1+Wc)]_+$ and $h_i(c)=[r-(1+W)/(1+Wc)]_+$. The zero regions have rise lengths $1-u/W,(W-u)/(rW)$; crossing either costs at least six times the squared length. Cauchy on the remainder gives .14d. For either weight define $\mathcal A=\int_0^1\sqrt{h+t}$, $\mathcal B=\int_0^1(h+t)^{-1/2}$. Strict Cauchy on powers $1/4,-3/4$ makes their product decrease from infinity to one. The unique $\mathcal A\mathcal B=J_0/6$ maximizes $2(\mathcal A^2/J_0-t/6)$. Separation of $c'=k_*\sqrt{h(c)+t}$ with $k_*=J_0/\mathcal A$ gives exactly width $1/6$, cost $J_0$, unique relaxed minimizer and strict improvement over .14d since the passive rise occupies less than the whole width. It has nonzero endpoint slopes, not smooth matching.

For $u=1/12,W=2$ the outer non-approach .14f follows quantitatively below. In .14g the convex inner relaxed graph lies below its chord, so $\chi(y)\le6/y-2$. For an ideal height-two first half, $\chi(s_*)=23/26$ gives $s_*\le52/25$, hence core entry before shutoff. From three the travel time is at least $(4\log2-1)/3>1/2$. The core-entering objective derivative $r-3/(1+2\chi(s))$ changes sign once. Nonentrants up to three have gain at most $1/2$; from three to $7/2$ at most $\min(s-5/2,7-2s)\le2/3$; deeper ones get zero. Even with tilt they lose to depth two, as do shallower launches. Thus this is the global ideal winner. On the visited wall $\alpha(1+2c)=3$, elsewhere $P=h_i=0$. Budgets approaching from below allow slight width compression at cost inverse to the width factor and mollification inside free margins, contracting the slope norm. Translate and smooth the rectangle inside the strip. Grönwall with the limiting Lipschitz profile gives uniform objective convergence, hence convergence of all winning depths. At each interior visited radius the approximating pulse is eventually at peak through core entry; bounded convergence yields the inner infimum. Not attainment, the fixed recipe (6), or a uniform higher-jet result.

**R18v6M2 / .14h passes; R18v7P3 · slight strengthening.** [16], lines 47–63 SHA-256 `84df6ae4a9a68bc63432bacf61132e539b680e62473d3d2a9076f50ac4c6d670`. For the outer relaxed value $V$ put $E=g_o-V$, $\mu=k_*\sqrt t$. Expanding the square and using $J\le J_0$ gives

$$2\int(u-P-h_o(c))\le E,\qquad \int(c'-k_*\sqrt{h_o(c)+t})^2\le k_*^2E/2.$$

If $E<t/240$, then $c(1/3+v)\ge\mu v-k_*\sqrt{vE/2}\ge\mu v/2$ on $[1/120,1/60]$. For $s\le20/7$ this interval is unvisited, so $P=0$ and $u-h_o(c)\ge uc$. Integrating **the linear envelope** gives $E\ge u\mu/9600$. Otherwise core time is at most wall gain plus $(3-s)_+$, by distance to radius two. Keep the depth dependence: $H-2(3-s)_+\ge1-u(s-2)-2(3-s)_+>9/14$ for $20/7<s<4$. Thus wall gain above $c=1/12$ exceeds $3/14-1/12=11/84$ by unit pulse mass. Traversing $1/24\le c\le1/12$ costs width at least $1/(576J_0)$; $h_o=0$ there, so monotonicity leaves at most $288J_0E$ further loss. Where $c'\ge\mu/2$, $w\,d\tau=dP/(\alpha c'x^2)$ bounds further gain by $18/\mu$ times this loss. The exceptional set has width at most $2E/t$ by the square estimate and contributes at most $36E/t$. Consequently

$$E\ge\min\{t/240,\ u\mu/9600,\ 11/[84(5184J_0/\mu+36/t)]\}.$$

This implies the journal's $14400$ and $25/252$ alternatives. It is a necessary separation, not the optimal outer cost. The numerical example in §7 is not a certified budget for (6).

## 5. Journal-only pressure and repairs

**R18v6E1 / .18b–c pass [16].** From the frame reduction on axis, or [7, (3.20)–(3.22)] with zero antisymmetric gradient and only $\Theta_{11}=b_1$ nonzero, $L_0^2p=-D_0b_1-b_1^2$. At peak time and incoming radius $5/2$, $b=1$, $b_1=20m_0$, $D_0 b_1=0$ by plateau and evenness. Thus $L_0^2(p,j)=(-400m_0^2,-8m_0)$ and $|p/j|=50m_0>\sqrt2$; flux cancellation attains (14). Not necessarily a selected-ray event.

At any fixed incoming maximum-slope radius $m=-\chi'(y)>0$, $\chi''=0$ and $D_0b_1=m\dot w$. Hence $p/j=y(\dot w/w+mw)$. A finite upper bound on the log derivative near the left end of a positive pulse component would bound $\log w$ below there by integration backwards, impossible; similarly for a lower bound at the right. These are unboundedness statements, not monotone limits. Continuity gives every ratio, including the timelike-cost tie, both regimes and an actual pure-flux Type IV core [13] with $p=0$.

**R18v7P4 · a timelike version.** The maximal-slope point need not define a timelike observer ($b=1$ on the specified plateau). Instead fix any incoming wall radius with $0<\chi<1/W$ and $m_y=-\chi'(y)>0$, available by the unit drop and mean value theorem. Now $D_0b_1=m_y\dot w+w^2\chi\chi''$ and

$$\frac p j=y\left(\frac{\dot w}{w}+w\left[m_y+\frac{\chi\chi''}{m_y}\right]\right).$$

The extra bounded term preserves the full range. The fixed-coordinate curve is future timelike since $g_{\tau\tau}=-1+w^2\chi^2<0$, with infinite proper duration on both flat tails. Thus the sweep occurs along even one timelike curve, not necessarily a geodesic; the components still refer to the Eulerian frame, not the observer's rest frame.

**[17] checked only lines 1–19 including LF**, SHA-256 `78fc2056ee737e59fd936ebbfd0ddc6cf3d104bbbc6f5a1761ce07c9a5c5c8d2`. This is a separate local working cut, not in original v6. At one active axial event use unshifted covariant $G$, fixed orthonormal frame and ordinary Euclidean operator norm of arbitrary real symmetric corrections. Put $a=|j|>0$, $b_p=|p|$. Divide by $8\pi G_N$ for stress at zero cosmological term, not for arbitrary residuals.

* **.21 passes.** For time-one null vectors with absolute axial component $X\in[0,1]$, the worst sign gives $-2aX+p(1-X^2)$ and the correction contributes at most $2d$. Maximizing $aX-p(1-X^2)/2$ gives $d_N=a$ for $p\ge-a$ and $(p^2+a^2)/(2b_p)$ otherwise. For $d_N\mathrm{Id}$ the WEC contraction at fixed signed axial speed, minimized over transverse speeds, is minimized on the null boundary if $p+d_N<0$, otherwise on the axis where $d_N(1+X^2)\ge2aX$. Trace reversal yields diagonal $(p+2d_N,-p,0,0)$ and unchanged flux, exactly the null test at the same axial speed. Thus NEC, WEC, SEC and their intersection have this attained distance.
* **.21a passes.** DEC implies nonnegative contraction on any pair of future null vectors, and conversely by cone generation and duality. Match the two axial entries and orient transverse parts to contribute $-b_p(1-X^2)$. The bilinear correction is at most $2d$. This gives $d_D=a$ for $b_p\le a$ and $(b_p^2+a^2)/(2b_p)$ otherwise. Add $(d_D,d_D,-\operatorname{sgn}(p)\min(b_p,d_D),-\operatorname{sgn}(p)\min(b_p,d_D))$ diagonally. For $d_D>a$, boosting with $\tanh(2\vartheta)=-j/d_D$ gives positive density and equal longitudinal pressure $\sqrt{d_D^2-a^2}$, exactly the remaining absolute transverse pressure. Hence DEC and SEC, also WEC and NEC. At equality $d_D=a$ one has a positive null square and no transverse block: all four again. So the distance to all four is attained at $d_D$. For comparison the specific isotropic **.21** correction satisfies DEC iff $p\le-a$: above that, opposite transverse components give $a(1-X)^2-(p+a)(1-X^2)<0$ close to one. Equal costs do not make the corrections interchangeable.
* **.21b passes.** Since $j<0$, take $p/a\to+\infty$, not negative infinity: $d_D/d_N=(b_p/a+a/b_p)/2$ then diverges. This is a ratio of bounded costs; along a sequence approaching the smooth zero all components here tend to zero. At pure flux the costs are $a$ versus the rest-frame infimum $a/\sqrt2$. At the central peak both are $(b_p^2+a^2)/(2b_p)>a$, whereas (14) is $a$. These are pointwise corrections, not conserved fields, feasible metric variations or an ANEC result.

**Prior overlap requiring citation before transfer.** [10, §2.2, §2.3 (22), Theorem 1 and Appendix E, Corollary 2 (58) and proof] treats a fixed orthonormal tetrad with $-+++$, time-one null vectors, and $M(\sigma)=\widehat T+\sigma\operatorname{diag}(-1,1,1,1)$; its flux vector has first component $-j$ for our geometric matrix. Twice the optimized least eigenvalue equals the minimum normalized null contraction. The paper explicitly gives operator-norm Lipschitz control and the identity shift in the proof. Therefore **the NEC distance is already an immediate consequence**, the negative part of that margin, not a new general repair principle. Here the least eigenvalue is $\min(-\sqrt{a^2+\sigma^2},p+\sigma)$, maximized at zero for $p\ge-a$, otherwise at $(b_p^2-a^2)/(2b_p)>0$, independently reproducing .21. Theorem 1 gives free multiplier for NEC, nonnegative for WEC, WEC of trace reversal for SEC, and WEC plus WEC of $-Tg^{-1}T$ for DEC, without type restriction. It decides a **given** tensor; the shared SEC optimum and different paired DEC minimization above need separate arguments. I found no such repair formulas in those passages. No priority inference.

## 6. Primary comparisons, provenance and open actions

I opened the following passages at their equations or hypotheses. The manuscript's [10] comparison is narrower than the journal comparison above.

1. [Crandall–Ishii–Lions](https://arxiv.org/pdf/math/9207212#page=17), §3 before (3.9): identity/negative-identity Hessian blocks at unit coefficient applied to $(r\xi,\eta)$; no viscosity-jet theorem needed.
2. [Olum](https://arxiv.org/pdf/gr-qc/9805003#page=4), pp. 4–6 Condition 1(i–ii), (3)–(8): geodesic surfaces, isolated pair, path genericity, negative Ricci sign and opposing endpoint expansion. See §2 on shear, not a new qualitative obstruction.
3. [Gao–Wald](https://arxiv.org/html/gr-qc/0007021v2), (2), (9), §2 Theorem 1, §3 (16)–(17), Theorem 2: null convergence and global genericity. First requires null completeness and both events outside the enlarged compact set, causal but not chronological. Second concerns relative boundary of interior arrival with smooth completion, timelike boundary, strong causality and compact diamonds. Neither theorem applies here.
4. [Graham–Olum](https://arxiv.org/html/0705.3193v2), §I Condition 1 and regime paragraph, IV.1 Theorem 1 and wormhole, IV.4 closing discussion: conjectural self-consistent complete achronal ANEC at sub-Planckian curvature. Simply connected asymptotically flat globally hyperbolic and generic setting; null-infinity order. Homotopy restrictions can hide bypasses. No transfer from a segment or an assigned stress.
5. [Fewster–Kontou](https://arxiv.org/html/1907.13604v1#S2.SS2), end §1 and §2.2 (18)–(22): $+---$, $G=-8\pi\mathcal T$, affine normal geodesic, fixed final point, initial shape, weight one to zero. Different kinetic sign and boundary data.
6. [Piccione–Tausk](https://arxiv.org/pdf/math/9905136), §2 pp. 3, 9–10 (1), (11), Theorem 2.7: same commutator, reversed curvature arguments, initial minus/final plus shapes; normal incidences, terminal Jacobi coverage and containment of the Jacobi space for decomposition, not a construction of (9).
7. [Santiago–Schuster–Visser](https://arxiv.org/html/2105.03079v2), (2.1) and ensuing ADM paragraph, (2.3), (3.2), (3.19)–(3.22), (4.1): smooth bounded flow and derivatives, flat slices and unit lapse; flow is **minus** ADM shift, $G_{00}/(8\pi)$ in their units. R18v4C2 passes; see §5 for pressure.
8. [009:49–53](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) `c0b8a1438a65`; [041:45–51](../../logs/041-hourly-findings-posts-38453871.md#L45-L51) `b73a219a9371`: earlier conditional weighted bound and control construction, not certification of this pulse.
9. [Lobo–Visser](https://arxiv.org/html/gr-qc/0406083v2#S2.E13), §II (1)–(2) and velocity definition, II.1 (4)–(5), (10)–(13), (15)–(16): translating center tied to speed, matching spatial jets after axis relabeling. Slice cost, not mass; directional cancellation, not affine averaging. R18v4P4a passes.
10. [Le v6](https://arxiv.org/html/2602.18023v6), (8), §3.5 (35) through [Table 8(a–b)](https://arxiv.org/html/2602.18023v6#S3.T8): effective $G/(8\pi)$, finite geodesic windows, neither tail bounded, versus projected directions not necessarily tangent to coordinate paths. Initial-unit frequency here divides (13) by $r$, including measure change. No minima transfer. R18v4P4b passes. For .21 see also [Theorem 1](https://arxiv.org/html/2602.18023v6#Thmtheorem1) and [Corollary 2](https://arxiv.org/html/2602.18023v6#Thmcorollary2).
11. [28 December](../../logs/20261228T160002Z.md#which-line-is-selected), .7–.15 and endpoint review: analytical pulse, axial projection, kernel, conservation, direction and scales. R18v4E1: separate narrow-wall 2048-step samples distinguished; those old samples and depth-uniqueness diagnostics not reproduced or used as bounds.
12. [29 December](../../logs/20261229T070002Z.md#two-different-costs-of-approaching-the-wall-limits), .14a–b and lines 185–215, [assessment](../../logs/20261229T080002Z.md#incoming-endpoint-evidence) lines 274–278: .9b, .10c, .14c, .17–.19a checked analytically above.
13. [Martín–Moruno–Visser](https://arxiv.org/html/1802.00865v2), §2 (21)–(24), §5 after the perturbation examples: contravariant flux $-j$, nonreal pair and stability, arbitrary transverse pressures distinguished from the stripped core.
14. [Rodal v1](https://arxiv.org/html/2512.18008v1), §3 (8), (11)–(12), §4.1.2 “Structural stability”, §4.2.1 axis and Fig. 6(a,c): minus-flow form, numerical axial Type IV precedent. All-radii language cannot transfer to flat regions. The perturbation argument treats forced conjugate orthogonality as fine tuning; §3 explains why I disagree.
15. [Bobrick–Martire](https://arxiv.org/html/2102.06824#A1.SS3), Appendix A.3 (27)–(29) and next solution: same radial quadratic functional with decay to infinity and inverse-radius tail, not flat finite joins or the affine constraint.
16. [30 December 03:00](../../logs/20261230T030002Z.md#additional-analytical-findings), lines 1–46, 47–63 and [R18 closeout](../../logs/20261230T030002Z.md#endpoint-review): separately assessed above.
17. [30 December 18:00](../../logs/20261230T180002Z.md#L1-L19), lines 1–19 only: local algebra, not a revision of the manuscript.

**R1 / S12b partial.** I used only read-only status for `achronal-endpoint-deficit`. Intact lock and one root. Public [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/63f9dcbb3f2f5e30d6006ee4e5a8b92ddae38715/research/proofs/achronal-endpoint-deficit/Challenge.lean) `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617` and [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/63f9dcbb3f2f5e30d6006ee4e5a8b92ddae38715/research/proofs/achronal-endpoint-deficit/src/Main.lean) `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61` match status, the latter also the submitted root. Matching lines 1–46: triples, closed truncation, support over all supplied pairs, local feasibility, global derivatives, unit velocities and second jets at zero, two-sided flux derivatives through both endpoints, continuous density, orthogonality at both cuts for existence. Challenge 51–65 matches Main 106–120 including every qualifying interior maximum at every tilt above one and **any** common-interval pair at the selected point. The placeholder is Challenge 66. Main 48–101 gives the one-screen proof and 121–174 selection and addition. Strict negativity is arithmetic after the weak bound; no spacetime, tensor or journal claim is verified.

On 12 December 2026 UTC: creation 05:56:51 → submission 186 at 06:00:47, zero errors/sorries → [receipt 149](../proofs/achronal-endpoint-deficit/receipts.json) `2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e` 06:00:52–06:01:52, plain accepted exit 0, reported nanoda and lean-default, run file and matched build sidecar. I matched seven public inputs against receipt and checksums including Mathlib-only Statements. The public [archive](https://github.com/benbromhead/alcubierre_metric/tree/63f9dcbb3f2f5e30d6006ee4e5a8b92ddae38715/research/proofs/achronal-endpoint-deficit) has [comparator](../proofs/achronal-endpoint-deficit/comparator.json) Challenge/Main, only `Arrival.advance`, nanoda enabled, `propext`, `Classical.choice`, `Quot.sound`, Lean `leanprover/lean4:v4.35.0`. [Manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json): Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake pin and export HEAD despite `inputRev` tag `v4.35.0`; preserve historical warning “manifest out of date: git revision of dependency 'mathlib' changed”. Resolved plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Anonymous reads succeeded for all nine pinned package configurations. Public archive, not access to private build settings through status.

**Public order checked by anonymous commit metadata and raw bytes** (December 2026 UTC, prefixes of manuscript SHA-256 after revision links): 12th [06:17:31 v1](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) `a7f5001c` and report 1 → [08:25:07](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) reports 2–3 still on v1 → [09:11:40](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) joint proof/statement backfill → [11:11:33](https://github.com/benbromhead/alcubierre_metric/commit/224102343a2c39b59572ab8c65d300fd08bbb081) → [19:14:16 v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) `8dc0118a` unpaired, HOLD-EXCLUDE → 13th [06:19:18 v3](https://github.com/benbromhead/alcubierre_metric/commit/eb79c1fb37feda5a49d209203fc367d55c52df20) `cdbfa91a` reports 4–5 application held → 28th [16:28:42 v4](https://github.com/benbromhead/alcubierre_metric/commit/6fc3975a895d0803188042586b14d4a786ed36bb) `4727c47b` reports 6–7 derivative error → 29th [07:23:17 v5](https://github.com/benbromhead/alcubierre_metric/commit/78c05c7447f9f5e2a3af2891193a6b5d389963e4) `8e0acb88` reports 8–9 projection and source issues → 30th [03:22:54 v6](https://github.com/benbromhead/alcubierre_metric/commit/63f9dcbb3f2f5e30d6006ee4e5a8b92ddae38715) `68517157` reports 10–11 sign correction required → local v7. All nine archive files agree at backfill, `2241023`, v3–6. Public v6 reports 1–11 matched original and working copies; prefixes for 1–9: `b548110d`, `184693d1`, `9b030a90`, `d7fe9ccc`, `ef10f134`, `59cf82ad`, `c1fad151`, `9401db96`, `68c65e06`. No public v7 check claimed.

**R18v5E5 partial.** [16] records internal copies of 235/1094 `48ee7fa4` and revised 236/1099 `e737f68c`, distinct from `7e2458dc`, and completion of 237. Original attachments and a standalone authenticated 237/1127 audit remain unchecked. No priority or generalization from that record. Preserve Interacting 247/1209 → FreshVerify 248/1222 as reported sequence, not independently authenticated challenge-first order. Obtain authenticated earlier artifacts, original logs, historical imports, checker builds and pre-backfill history; independently replay with pinned inputs and retain output. Internal-only or missing historical artifacts are not independently replayable from this extract.

**Remaining requests.** R7/S10a and R9/S10c: exclude from FRW synthesis, P05 stationary trace, propulsion and verified-pipeline claims. S10.1–10 map respectively to R3, R7, R9, R1, S12/R8, R2, S10d, S10e, S11, S10c. S01a–c/1–7 (R10), S02a–d/d.1/1–7 (R11), S03a–e/e.1/1–7 (R12), S04a–d/1–6 (R13), S08a–e/1–8 (R14), S05a–d/c.1–2/1–8 (R15), R16–17 and R19 onward concern other examples; no sibling hold lifted. S01d's contraction logic is applied here only. S11a/a.1, b/b.1/b.2 including a–e, b.3–4 concern cosmological sources and order reduction, not premises here; those access and equation checks remain with their papers.

**S12a:** physics half only. Require an independent correctness calculation on identical bytes including separate supplemental checks; recheck any transferred or changed evidence. **R8/S12c: HOLD. A human QFT-on-curved-spacetime specialist must review the final text, physical interpretation and evidence before submission.**

## 7. Independent executable diagnostic

I wrote and ran this self-contained JavaScript in isolated JS eval. Save as `physics13.js` and run `bun physics13.js`. No imports, files, manuscript code or prior diagnostic used. Unit lengths, signature $-+++$, input spatial gradient and frame derivatives of that gradient; each differentiated connection is reconstructed from the differentiated bracket because the frame metric is constant. The first row gives both frame accelerations then $G_{00},G_{01},G_{11},G_{22},G_{33}$. The 90-jet maximum tests both signs and the block, including axial pressures on jets with zero transverse gradient. Next are line, axial and equatorial conservative coefficient floors. Midpoints integrate the central kernel; rows give mesh, $m_0,j,p$, common peak repair cost and equatorial $-G(N_+,N_+)$. For .14h, $J_0=14.226877$ illustrative, use $\sqrt{h_o}=\sqrt t\sinh v$ on the active part and integrate the passive part exactly. Simpson quadrature and bisection give $t,\mu,V$, journal and strengthened excess bounds. Last test uses a grid of signed axial components, minimizing over transverse angles for DEC and over remaining transverse speed for WEC; SEC is already independent of that speed. Samples and floating-point diagnostics, **not** enclosures, proofs of extrema or Lean checks.

~~~js
{
const ids=[0,1,2,3], sign=[-1,1,1,1];
const sum=f=>ids.reduce((s,i)=>s+f(i),0);
function trial(v,H){
  function gamma(d){
    const C=(c,i,j)=>c!=1?0:(j==0?d[i]:0)-(i==0?d[j]:0);
    return (c,i,j)=>(C(c,i,j)-sign[c]*sign[i]*C(i,j,c)+sign[c]*sign[j]*C(j,c,i))/2;
  }
  const g=gamma(v), dg=H.map(gamma);
  const R=(c,d,i,j)=>dg[i](c,j,d)-dg[j](c,i,d)+sum(l=>g(c,i,l)*g(l,j,d)-g(c,j,l)*g(l,i,d))-
    ((j==0?v[i]:0)-(i==0?v[j]:0))*g(c,1,d);
  const ric=(i,j)=>sum(l=>R(l,i,l,j)), sc=sum(i=>sign[i]*ric(i,i));
  const G=(i,j)=>ric(i,j)-(i==j?sign[i]*sc/2:0);
  const acc=s=>ids.map(c=>g(c,0,0)+g(c,1,1)+s*(g(c,0,1)+g(c,1,0)));
  return [...acc(1),...acc(-1),G(0,0),G(0,1),G(1,1),G(2,2),G(3,3)];
}
console.log(trial([0,2,3,5],ids.map(i=>ids.map(j=>i==j?[0,0,-4,1][j]:0))).join(' '));
let err=0;
for(let l=0;l<90;l++){
  const v=[0,l%7-3,l%3?l%5-2:0,l%3?l%11-5:0];
  const H=ids.map(i=>ids.map(j=>!(l%3)&&j!=i&&j>=2?0:((i+j)*l+3*i*j)%17-8));
  const [_,x,y,z]=v,Q=y*y+z*z,F=(H[2][2]+H[3][3])/2,P=-H[0][1]-x*x;
  const want=[x,x,y,z,x,-x,-y,-z,-Q/4,F,-3*Q/4];
  if(!y&&!z)want.push(P,P);
  const got=trial(v,H);
  want.forEach((value,i)=>err=Math.max(err,Math.abs(value-got[i])));
}
console.log('jet error',err);
const fmt=x=>x.toPrecision(10), m0=115/384, D=749568*4672*3520;
console.log('floors',...[2*32*Math.log(13/12)/(3*26),16*m0,400*m0*m0+8*m0].map(x=>fmt(x*1e32/D)));
function diagnostics(N){
  let mass=0,M=0;
  for(let i=0;i<N;i++){
    const x=(i+.5)/N,v=Math.exp(-1/(1-x*x));
    mass+=v; M+=v*(32-12*x*x+3*x**3)/96;
  }
  const m=M/mass,a=8*m,b=400*m*m;
  console.log(N,...[m,-a,-b,(b*b+a*a)/(2*b),b+a].map(fmt));
  const u=1/12,J=14.226877;
  function AB(t){
    let B=(1-u/2)/Math.sqrt(t),A=B*t;
    const step=Math.asinh(Math.sqrt(u/t))/N;
    for(let i=0;i<=N;i++){
      const q=Math.sqrt(t)*Math.sinh(i*step), dB=step*(i==0||i==N?1:i%2?4:2)*q*(1+u)/(3*(1+q*q)**2);
      B+=dB; A+=dB*(q*q+t);
    }
    return [A,B];
  }
  let lo=0,hi=.1;
  for(let i=0;i<60;i++){
    const t=(lo+hi)/2,[A,B]=AB(t);
    if(A*B>J/6)lo=t;else hi=t;
  }
  const t=hi,A=AB(t)[0],mu=J*Math.sqrt(t)/A,den=5184*J/mu+36/t;
  console.log('outer',...[t,mu,2*(A*A/J-t/6),Math.min(t/240,u*mu/14400,25/(252*den)),Math.min(t/240,u*mu/9600,11/(84*den))].map(fmt));
}
diagnostics(512);diagnostics(2048);
let worst=0;
for(const f of [-2,2])for(const p of [-8,-3,-2,-1,0,1,2,3,8]){
  const a=Math.abs(f),b=Math.abs(p),d=b<=a?a:(b*b+a*a)/(2*b),n=p<0?d:a;
  for(let i=-128;i<=128;i++)for(let j=-128;j<=128;j++){
    const x=i/128,y=j/128,h=Math.sqrt((1-x*x)*(1-y*y));
    const pair=d*(1+x*y)+f*(x+y)-Math.max(b-d,0)*h;
    const wec=n*(1+x*x)+2*f*x+Math.min(p+n,0)*(1-x*x);
    const sec=2*n+p*(1-x*x)+2*f*x;
    worst=Math.min(worst,pair,wec,sec);
  }
}
console.log('sampled violations within tolerance',worst>=-1e-12);
}
~~~

Observed:

~~~text
2 2 3 5 2 -2 -3 -5 -8.5 -1.5 -25.5 -8 0
jet error 0
floors 5.327833049e+17 3.887138933e+19 3.104649768e+20
512 0.3163002718 -2.530402175 -40.01834478 20.08917239 42.54874696
outer 0.00002725579978 5.759114360 0.00001429702638 7.438843600e-8 9.819273552e-8
2048 0.3163002718 -2.530402175 -40.01834478 20.08917239 42.54874696
outer 0.00002725579970 5.759114360 0.00001429702633 7.438843577e-8 9.819273522e-8
sampled violations within tolerance true
~~~
