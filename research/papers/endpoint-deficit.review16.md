<!-- review: correctness 72fc34e6dbdf549cdc2945d0ecaee3d99ce2a9e093bc98d4feaa06b74767dd66 -->
# Endpoint deficit v9 — independent correctness review 16

**Agent verdict: retain the internal helper and scoped analytical example; HOLD submission.** I found no counterexample to (1)–(15) under their stated hypotheses. The strengthened fixed-direction floor, sphere equality and correction to [8] check out. A separate, simpler-to-use test at radius $73/30$ gives a forward magnitude **above 55**; it is not in v9. No new formal result, matter realization, priority or release approval.

**Scope.** I hashed [v9](endpoint-deficit.md) as **72fc34e6dbdf549cdc2945d0ecaee3d99ce2a9e093bc98d4feaa06b74767dd66** and the read-only original v8 as **23c1720c3737dcb2b5ee5ddd85dfd0b16c1d06b8be2c74ad19d89a0cb6835c1c**. The illustrative Euclidean ratio is $1/2$; the smooth full-chart example has $T=\delta=1$, $R=6$, $r=13/12$. Its final-unit complete-line integral lies strictly between $-1/12$ and $-1/18$ in cut units. At $L_0/\ell_P=10^{16}$, residual NEC at the v9 equatorial witness requires an expanded absolute coefficient sum above $4.21\cdot10^{20}$, not that many fields. The abstract distinguishes these regimes and the analytical boundary. Only the Euclidean root is covered by receipt 149.

**Evidence revisions.** SHA-256 prefixes below identify the files I used, not new endorsements. The change from v8 is concentrated in the abstract/key, §4.5 and the formal history and references. [Request ledger](../../logs/003-review-requests.md) f7b883ed0645; [six-draft review](../../logs/002-six-draft-review.md) 4003a69e8c58; [earlier helper disposition](../../logs/049-review-endpoint-deficit.md); [review 14](endpoint-deficit.review14.md) 82ddcbb2bd33 and [review 15](endpoint-deficit.review15.md) 86df3938dd76 on v8; [31 Dec 09:00](../../logs/20261231T090003Z.md) 493ade8dbc78, especially lines 1–45, corrected bindings, Bounding the witness and Endpoint review; [10:00](../../logs/20261231T100002Z.md#endpoint-evidence) 72ae803b191c; [30 Dec 18:00](../../logs/20261230T180002Z.md#L176-L180) 6559ec37ae6a; [03:00](../../logs/20261230T030002Z.md#L7-L53) fbb124a052cf. Numbered sources and equations below use v9's numbering. Supplemental claims are separated in §4.

| Review notation | Meaning |
|---|---|
| $L,L_0,\ell_P$ | Selected scaled distance, cut unit, Planck length |
| $n,D_0,D_i,N_\pm$ | Flow axis 1, Eulerian normal, spatial frame, $D_0\pm D_1$ |
| $b,a,S,Y$ | Scalar flow component $w\chi$, its spatial gradient and Hessian, $D_0a$ on components |
| $y,\chi,\alpha,\beta$ | Radius in cut units, radial cutoff, affine time speed, incoming axial derivative of $b$ |
| $G,\mathcal Q,\mathcal D,\mathcal T$ | Einstein, geometric model, residual and prescribed total stress tensors |
| $F_{\rm eq},m,M_j,z$ | Negative forward contraction in peak equatorial cut units, unit smoothed kernel, normalized mollifier moments, $M_2$ |
| $A_{\rm s},h_{\rm s},\gamma,\omega_n,\omega_r$ | Sphere gradient and tangential Hessian magnitudes; axis–radius, axis–direction, radius–direction cosines |
| $f_{\rm ax},p_\perp$ | Covariant axial flux and common transverse pressure |
| $u,W,x,C,P,J,J_0$ | Tilt excess, pulse cap, reciprocal radius, $\chi(1/x)$, speed loss $r-\alpha$, wall slope cost and its budget |
| $s,t,A,B,k,\mu,E$ | Launch depth, dual parameter, two relaxation integrals, slope multiplier, slope floor, outer excess |

## 1. Scalar theorem and causal reduction

**R18a–d, b.1, d.1 — pass.** The origin makes $L\ge T+\delta$. Subtracting $(r-1)R$ leaves more than the escape cap, for the maximizer and for any putative dominator. Hence both are inside; the sum of improvements weighted by $r,1$ is nonpositive by the aligned objective. Both vanish. Without escape, adding $(-3n,3n)$ to the ball example leaves the truncation and destroys support. The singleton has no unit variation. Local feasibility plus interiority suffices for the squared-norm Hessian; a positive second derivative would make the right derivative positive nearby, contradicting the mean value theorem. The endpoint difference equals the integral, and the squared velocity mismatch is $(r-1)^2+r\|\eta- \xi\|^2$. Two copies work, even identical. Endpoint-zero perturbations preclude pointwise conclusions; stretching allows small constant flux density with zero derivatives, not a geometric example.

At the ball tie $r=3$ the interior arm is still required; above it none is. On the quartic branch maximizing $C_{\rm size}-\rho^4+|q-r|\rho$ gives the stated capped cubic root. Both angular terms together give transverse speed $q+1-q=1$ even at the cap. At $q=r=5/4$ and zero launch radius, each integral is $-1/(16C_{\rm size})$. The product is $-1/8$ versus the ball's $-9/8$, while the integral can approach zero. Tilt coefficient $3/4$ permits a boundary tie but the origin then ties too. At $5/8$ the translated offset, radius and length $(15/8,1/16,23/16)$ give $523/256>517/256$ but projection below $3/2$. Above $3/4$ taking the witness radius below $2-3/(2c)$ leaves only the boundary. Sharpness, alternate scales and these tests are analytical.

**R18P1 / P07f-P1, P1.1–3; R4, R6, S10d/7 — pass for (6).** Translation to inertial coordinates in the flat control gives only the spatial time-time Christoffel $-H''n$ and zero curvature at every order. True frequencies are $1,1$; full competition reaches $5/2>9/4$ while retaining support, but violates escape. No scalar-to-curvature inference. In (6), the four boxes plus mollifier give time support $[3/32,29/32]$, peak two, mass one. The cone gives the entire control ball. Subarc travel at most two keeps starts at six outside the wall. Integrated drift-subtracted increments are stable under uniform limits of the bounded 3-Lipschitz graphs. This gives compactness, not a smoothness assumption on an optimizer.

Both launch signs at fixed control force initial adjoint $re$ from terminal $e$; the longitudinal launch has terminal projection $r$. Nonvanishing adjoint and strict unit-ball maximization recover a smooth null representative. Differentiating the spatial and time momenta cancels the explicit time derivative of the shift in (8). Thus $d\lambda=L_0\,d\tau/\alpha$ on the normalized line. A timelike bypass, even across a cut, permits slightly slower short outer flat legs and propagation to nearby timelike-related endpoints by continuous dependence and openness. Both cut projections then strictly improve. This uses full competition, not endpoint uniqueness. The slab truncates the line and extends. In the full chart bounded coordinate speed supplies a limit at any finite time endpoint of a causal curve. Separately, for normalized spacelike as well as causal geodesics, each excursion $|\alpha|>1$ costs at most $10\int w$ in log absolute speed, restarting at the unit crossing; momentum and all coordinate velocities stay bounded. Finite affine endpoints continue. In either full geometry a short boundary-reaching geodesic in a hypothetical smooth connected same-dimensional extension contradicts uniqueness and completeness. No rough extension claim.

Subtracting the null multiple from each parallel transverse vector preserves its screen Gram matrix. Differentiating adjoint orthogonality makes the control variation tangent to the unit sphere, so normalization realizes both signs with a common affine time map. Commuting the two action derivatives pairs $\mathcal R(J_i,K)J_i$ with $K$, giving minus the tidal term. The boundary is final minus initial with frequencies $1,r$. Modulo $K$, the kinetic integral is that of the squared weight derivative per arm. The pre-unit Hessian gives (9) for arbitrary common weight; only unit weight needs the two unit screens. $L\le 5/2$ gives (10), not a lower bound on $L$ in the denominator.

**R18v5C1/E1/P1, v6M1 — pass.** Fixed projection $-n$ cannot attain the scalar drift envelope at depth two. Joint optimization can, switching to $n$. A divided-difference integrating factor preserves any strict positive-measure loss. Depth two has gain one and zero gain derivative; depths at least four have zero gain. An interior winner beats or ties six, so $2<s<4$ and gain is positive. The ratio of gain to $6-s$ increases at two and vanishes at four; its maximum lies strictly between $1/4$ and $1/2$. Even at a tie a positive-gain winner excludes all exterior dominators. Equality forces direction and control $n$, then constant transverse offset. Stationarity gives $\int\beta=\log r>0$, so an interval of strict radial drop kills any offset. This isolates the causal pair even between entire planes, not necessarily the maximizing depth. Straight small disks in the cut collars satisfy [2]. The transverse tidal matrix is scalar by rotations. Its trace is nonzero somewhere, implying path genericity by contraction in [3, (9)] with a complementary null vector and screen vectors. The normal Jacobi scale starts at one with zero slope, remains convex up to any prospective first zero and never reaches zero to the future: no shear inference. Entirely exterior rays fail global genericity.

Since $\dot\alpha=-\alpha\beta$, the positive measure $\alpha\beta\,d\tau$ has mass $u=1/12$ supported at drops in $2<y<3$ up to zero mass. The dimensionless integral is its $-2/y$ moment, yielding (13), not the zero-curvature origin trajectory. Initial-unit normalization divides the integral by $r$, not $r^2$.

## 2. Tensor, scales and new inequalities

**R18v4C2/P4a/P4b, v6P1 — pass.** My independent coordinate reduction (attachment) gives, in cut units,
$$
 G_{00}=(a_1^2-a^Ta)/4,\quad 2G_{0i}=n_i\operatorname{tr}S-S_{i1},
$$
$$
 2G_{ij}=Y_i n_j+n_iY_j+a_1(n_i a_j+a_i n_j)+a_i a_j-(a^Ta)n_i n_j
 -\delta_{ij}\left[2Y_1+(3a_1^2+a^Ta)/2\right].
$$
Thus both longitudinal accelerations have time component $a_1$, spatial parts $\pm a$, and $G_{++},G_{--}=-|a_\perp|^2\pm\operatorname{tr}_\perp S$. Their average is not the line integral. The flat limit, pressure and general direction checks use these same entries.

**R18v4C1/P1/P2/E1, R3, S10.1.** Four independent box differentiations give the stated one-dimensional costs. For the Cartesian radius differentiate its Hessian (tangent projector divided by radius); the projector has first and second derivative component bounds $2/y,8/y^2$, sufficient for the fourth-order bound $15/y^3$. The product loss at output order $j$ is $2^j$, so the curvature bound is $2(1600)(96)+48(96)^2=749568$; subsequent factors at rank/order $(4,1),(5,0)$ are 4672 and 3520. Their product with 749568 is $D_{\rm loc}=12326975569920$, larger than $749568^2$. Scaling each order by $L_0^{-2-j}$ gives simultaneous Eulerian Planck bounds $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$ and derivative/max-curvature ratios at most $5\cdot10^{-7},2.5\cdot10^{-19}$ in Planck units. At one Planck length the transverse mean-value sectional witness already has magnitude one. These tests are not boost-uniform. Flat joins and affine cut length at most $L_0$ give strict lower bounds $1/18,2/9,4/3$ for the affine contraction and its first two derivatives in cut units by integrating the nearest-end envelopes. A pointwise finite relative second-derivative constant forces identically zero from zero data on successive short intervals, even if zeros are initially omitted. Thus fixed-shape dilation passes joint absolute smallness but not this relative test. Narrowing a wall does not inherit the fixed-profile bounds.

**R18v7C1/P1/E1, v8C2 — pass with radius/time restriction.** At peak on $y=5/2$, $a=-A_{\rm s}\widehat{\mathbf x}$, $S=-h_{\rm s}(I-\widehat{\mathbf x}\widehat{\mathbf x}^T)$ and $Y=Sn$. On axis minimizing over time-one directions gives $\omega_n=h_{\rm s}/A_{\rm s}^2$ and gain $h_{\rm s}^2/A_{\rm s}^2=4/25$, requiring an additional expansion cap. On the equator the original $N_+$ gives gain $h_{\rm s}$. In the displayed matrix the quadratic part after adding $A_{\rm s}^2$ is $A_{\rm s}^2(\omega_r^2+\Delta_{\rm G}/2)$; derivative terms after adding $h_{\rm s}$ give $h_{\rm s}[(1-\omega_n)(2+\omega_n-\gamma\omega_r)-\gamma^2]$. Use $\gamma^2\le3\omega_r^2+3(1-\omega_n^2)/2$ and $2(1-\omega_n)\gamma\omega_r\le(1-\omega_n)^2+\omega_r^2$. Direction-only terms cancel; the coefficient remaining on $\omega_r^2$ is $A_{\rm s}^2-7h_{\rm s}/2>0$. Equality forces $\omega_r=0$ and equality in the second estimate then forces $\omega_n=1$. Thus exactly the equatorial forward tests minimize here, including the Gram-degenerate cases in the argument. Not a global all-direction extremum.

**R18v5E4, v7E2, v8C1, S01d — pass.** For fixed $N_+$ the contraction is affine in $\gamma^2$ and concave in pulse height, so compare attainable corners. Inclusion–exclusion for four boxes gives $(32-12v^2+3|v|^3)/96$ on $|v|\le2$. Centered averages preserve even decrease; strict concordance with the mollifier on $[0,1]$ gives $m(0)>115/384$. The attained density minimum is $-100m(0)^2$. The central equator forward magnitude $400m(0)^2+8m(0)$ beats every axial value $\le20m(0)$, and its radial derivative is strictly negative because $\chi'''\ge0$ and $\chi'<0$ there. Thus the fixed-direction search reduces to the peak equator, not the density-minimizing radius alone.

Integrating the derivatives of $v^{1,3}(1-v^2)^2\psi_1$ separately gives $1-8z+5M_4=0$ and $3z-12M_4+7M_6=0$. The decreasing weight lowers the $5v^4\,dv$ mean of $v^2$ strictly below $5/7$, hence $7M_4<3z$ and $z<7/41$. Reflection at $y=12/5$ gives $-\chi'=10(23-3z)/96>2305/984$, $-\chi''=100(15-9z)/96>575/41$; reversing the derivative sign would break the test. The forward magnitude exceeds $6287575/121032$, improving v8's $461/9$. NEC of $G-\mathcal Q$ requires $\mathcal Q_{++}\le G_{++}<0$ at that event. The local expansion therefore needs absolute sum strictly above $6287575(L_0/\ell_P)^2/(121032D_{\rm loc})$, including exclusion of equality at the cap. This uses **no** variation bound or constancy of the coefficients multiplying already differentiated entries. The weaker line test uses duration $26/32$, $\int\beta=\log r$, $N_+$ not $K$, and yields $>5.32\cdot10^{17}$ at the same scale. No bound on absent state, lower-order or nonlocal terms; no sufficient budget or field-count inference.

## 3. Physical scope and failure tests

**R18P1.4/M4.1/v3P1/v4P3, R2/R5/S10b/6.** With $c_{\rm light}=\hbar=1$, $G_N=\ell_P^2$ and $G+\Lambda g=\kappa\mathcal T$, the benchmark sets the normalized coupling $\kappa/(8\pi\ell_P^2)$ identically one, including its minimum. The zero model sets real scalars, Weyl or Dirac spinors and vectors all to zero, no state term and zero finite curvature counterterms. Modeled stress on the right contributes with plus sign times $8\pi\ell_P^2$; a term moved from the left changes sign. $G-\mathcal Q$ is a **residual**, not matter. At zero cosmological term the transverse density witness is $-10^{-32}\ell_P^{-4}/(8\pi)$ and the peak negative density has $100m(0)^2$ times this magnitude. The physical stress integral has dimension length$^{-3}$. Positive weights $3,1$ on signed masses $-1,2$ reverse the average. Here pointwise nonpositivity instead sandwiches the stress integral between $\mathcal I/\kappa_{\min}$ and $\mathcal I/\kappa_{\max}$ for continuous positive coupling, with no universal floor. If the full source is separately conserved and coupling time-only, Bianchi kills its entire normal row wherever coupling changes: the exterior then forces $\Lambda=0$, the active wall contradicts zero density. No conservation inference from a contraction alone.

**R18v5P2/E3, v6E1, v7P4/E3.** The mixed block has a simple nonreal pair $\pm i f_{\rm ax}$; adding a metric term and positive rescaling cannot make a perfect fluid. Conjugate orthogonality follows from Lorentz self-adjointness, and the nonreal pair persists locally, not a dynamical claim. Minimizing the Euclidean correction at fixed timelike axial-plane weight $z_*>1/2$ over real eigenvalues leaves $f_{\rm ax}^2z_*+p_\perp^2z_*(1-z_*)$. A scaled symmetric reflection realizes the directional cost. Concavity gives (14); the null endpoint alone minimizes for $p_\perp^2<2f_{\rm ax}^2$. On the fixed incoming worldline choose a strict slope between cutoff levels in $(0,1/2)$, not the central peak where coordinate time can be null. This gives infinite proper tails. The convective term in $D_0 a_1$ is $+w^2\chi\chi''$; in the Eulerian pressure/flux ratio it adds a bounded term. The log pulse derivative is unbounded above at launch and below at shutoff in the sense of one-sided neighborhoods, sufficient by continuity for both regimes.

At pure flux the forward test needs a norm at least $|f_{\rm ax}|$ (time-one null square two). An axial diagonal addition of this size gives positive null dust; isotropic addition passes WEC/NEC and trace-reversed timelike positivity, but opposed transverse entries at axial cosine $1/2$ give $-|f_{\rm ax}|/2$, violating DEC. For [17]'s more general correction the remaining transverse magnitude is $\sqrt{d_D^2-f_{\rm ax}^2}$ with $d_D$ the DEC cost; direct axial multiplication gives the corrected matrix times the frame metric times itself equal to $(d_D^2-f_{\rm ax}^2)$ times that metric. Not a statement that all minimizing repairs coincide.

**R18v7P2.** For a smooth symmetric separately conserved spacetime-compact residual, the current $-\mathcal D^\sharp(D_0)$ has time component $\mathcal D_{00}$. Unit volume determinant and geodesic normal leave the negative spatial work integral $-\int\Theta_{ij}\mathcal D_{ij}$ after spatial integration. Paired future-null inequalities with simultaneous sign reversal give $|\mathcal D_{ij}|\le\mathcal D_{00}$. Grönwall from zero past energy gives zero density, then causal flux gives the zero tensor. No NEC-only result or automatic compact conservation.

| Object (global unless event specified) | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Bare relations/fluxes | undefined | undefined | undefined | undefined |
| Flat $G$, vacuum stress, flat zero-model residual, either zero model | saturated | saturated | saturated | saturated |
| Isolated left $\Lambda g$ | saturated | $\Lambda\le0$ | $\Lambda\le0$ | $\Lambda\ge0$ |
| Compact pulse $G$, $G+\Lambda g$, prescribed total and zero-model residual | fails | fails | fails | fails |
| Residual at/below v9 cap, or separately under §4's constant-list obstruction | fails | fails | fails | fails |
| Model if residual passes NEC at the v9 witness | fails | fails | fails | fails |
| General model, unrestricted residual, unsourced stress, or residual known only by §4's one-component repair | unknown | unknown | unknown | unknown |
| Pure-flux event, axial repair | holds | holds | holds | holds |
| Pure-flux event, isotropic repair | holds | holds | fails | holds |

One negative null test defeats WEC and SEC by limits and DEC via WEC. No semiclassical solution with residual NEC follows.

## 4. Wall and supplementary evidence — not extensions of receipt 149

**In v9: R18v5C2/P3/E2, §4.6.** The angular factor $8\pi/3$ gives signed slice minimum $-L_0w_{\max}^2J/(12G_N)$, not ADM mass. Smooth flat joins forbid equality in $J\ge6$. For the increasing reciprocal coordinate, $P'=\alpha w C'/(1+wC)$ and $[\alpha(1+WC)]'=\alpha(W-w)C'/(1+wC)\ge0$ even with zero pulse on the unvisited wall. Endpoint comparison gives $C\ge P/(W\alpha)$ and $1-C\ge(1+W)(u-P)/(W\alpha)$. The outer and inner gaps are $2\int(u-P)dx$ and $2\int Pdx$. Weighted Cauchy is strict since the slope vanishes at the endpoint with positive weight. Integrating against $dC$ with decreasing weight or $-d(1-C)$ with increasing weight gives measures $r\,dP/(W\alpha^2)$ and $(1+W)dP/(W\alpha^2)$ respectively, allowing plateaus. Substitution of $\sqrt{u-P}$ or $\sqrt P$ gives the arctangent and artanh in (15). Each excludes only its own limit; without uniform budget, concentration at either edge squeezes the moment separately. Physical gaps divide by $L_0$.

### Outside v9: R18v6M2, v7P3, v8P1 — .14d–i

I checked the [original relaxation](../../logs/20261230T030002Z.md#L7-L53) and [sharpened branches](../../logs/20261230T180002Z.md#L176-L181) independently. Unit cuts, smooth nonnegative pulse of mass one, peak at most $W=2$, smooth monotone matched cutoff, interior winner, $u=1/12$, $6<J_0<\infty$, $J\le J_0$. Use $h_o(z_0)=[(u-2z_0)/(1+2z_0)]_+$ below $u-P$ and $h_i(z_0)=[r-3/(1+2z_0)]_+$ below $P$, evaluated at $z_0=C$. For either weight $h$, its passive portion of profile length $m_{\rm pass}$ costs at least $6m_{\rm pass}^2$ by Cauchy. This gives .14d by Cauchy again on the active part. Let $A=\int_0^1\sqrt{h+t}$ and $B=\int_0^1(h+t)^{-1/2}$ in profile values. $AB$ falls strictly from infinity to one by positive passive length and strict Cauchy applied to its derivative. At $AB=J_0/6$ the inverse profile $dx/dC=1/(k\sqrt{h+t})$, $k=J_0/A$, has the correct length and spends exactly $J_0$. It alone attains $2(A^2/J_0-t/6)$ for the relaxed functional, not with smooth flat joins.

For the outer excess $E$ over this value, expansion of the square gives
$$2\int(u-P-h_o(C))\,dx+2k^{-2}\int(C'-k\sqrt{h_o(C)+t})^2dx\le E.$$
Set $\mu=k\sqrt t$. Unless $E\ge t/240$, $C(1/3+v)\ge\mu v-k\sqrt{vE/2}\ge\mu v/2$ for $v\ge1/120$ within the wall.

* $s\le20/7$: no loss before $x=7/20$. Since $u-h_o(C)\ge uC$, integration from $v=1/120$ to $1/60$ gives $E\ge u\mu/9600$, including the launch tie.
* $20/7<s<4$: competition with depth two gives gain at least $1-u(s-2)$. Core time is at most wall gain plus $(3-s)_+$. Subtracting $2(3-s)_+$ leaves strictly more than $9/14$ on both sides of three. Dividing by three then removing at most $1/12$ gain on the low wall leaves more than $11/84$. The rise from $1/24$ to $1/12$ costs width at least $1/(576J_0)$; monotonicity and the integral bound give remaining loss at most $288J_0 E$ **at the upper crossing**, not throughout the rise. On the subsequent high wall with $C'\ge\mu/2$ use $w\,d\tau=dP/(\alpha x^2 C')$ to charge at most $18/\mu$ times this loss. Where $C'<\mu/2$ the square bounds width by $2E/t$, hence gain by $36E/t$ since $d\tau/dx\le9$. Thus the third alternative is $11/[84(5184J_0/\mu+36/t)]$.

The minimum of the three is a positive separation, already implying .14f. For .14g the ideal inner inverse is convex, so $\chi(y)\le6/y-2$. Under the half-duration height-two rectangle the depth with $\chi=23/26$ is at most $52/25$, enters the core before shutoff and is the unique optimum: derivative $r-3/(1+2\chi)$ switches sign there on the entering branch. Crossing from three takes at least $(4\log 2-1)/3>1/2$. Nonentering depths in $[2,3]$ have gain at most $1/2$, those in $[3,7/2]$ at most $2/3$ by also accounting for delay, deeper ones zero; with tilt each loses to depth two. Shallower launches cannot improve it. Thus $P=h_i(C)$ for the ideal matched crossing. Approach from lower budgets, compress within the spare slope cost and mollify the rise and slightly delayed rectangle. Uniform cutoff and $L^1$ pulse convergence give uniform objective convergence by the limiting Lipschitz bound. Maximizing depths converge; at fixed intermediate radii speed at least one gives convergence of crossing times, eventually inside the height-two plateau through entry. Dominated convergence of loss gives the inner infimum only for this varying class, without uniform higher jets. The attachment bisects both dual equations; $J_0=14.226877$ is illustrative, **not** an enclosure for (6), and $9.81927\cdot10^{-8}$ is a numerical outer diagnostic, not an optimal constant.

### Outside v9: R18v8E2/E3/P1 — .19f–i

**[Constant list](../../logs/20261231T090003Z.md#L1-L26).** At first order frame connections carry one spatial derivative. Each curvature derivative adds one differentiation; advection and connection products are nonlinear. Thus the forward residual has linear terms $w^{(j)} f_j$, $0\le j\le3$, each from a homogeneous spatial operator of degree $4-j$ on the compact profile, plus $\Delta_\perp\chi$ in $f_0$. No fourth time derivative. All have zero integral; the nonzero quadratic Fourier part cannot cancel identically against a quartic, and a continuous transform vanishing on the dense nonzero set forces zero profile. With nonnegative profile, testing against $x_2^2$ also gives $2\int\chi$. For highest surviving index $j_*$ let $a_T$ be its absolute derivative maximum from flat launch to $T$. Lower derivatives are $O(Ta_T)$; seven backward nodes of spacing $a_T^{1/7}$ give derivative order $i\le3$ of $w^{(j_*)}$ bounded by $O(a_T^{1-i/7})$ by Taylor through six with bounded seventh remainder, using the zero past. Thus squared jet errors are uniformly $O(a_T^{8/7})$ even with high linear cancellations. At records the normalized residual has both signs; common compact support and zero mean give negative-part integral asymptotic $a_T\|f_{j_*}\|_1/2$. Only the actual pulse's positive simplex fourth-power integral gives increasing launch derivatives through order three and thus every sufficiently early active slice, with the reflected argument at shutoff. No uniform onset time over lists or guarantee on the selected line.

**[Spatial weights](../../logs/20261231T090003Z.md#L28-L45).** This is a genuine distinction. For a unit tangent $Z$ to the sphere freeze all frame slots before differentiating. My coordinate check gives $g(\mathcal R(Z,n)Z,D_0)=-(S_{ZZ}-Z_1 S_{1Z})/2$. Its circle mean is $-w\chi' A_{\rm tan}/(2y)>0$ on the open active wall, $A_{\rm tan}=(1+\gamma^2)/2$. In $\chi(\sqrt{y^2+v^2})$ the fourth derivative at zero is $3(\chi''/y^2-\chi'/y^3)$; the mixed term with three tangent and one radial slot vanishes. The averaged double tangent covariant derivative therefore leads with $-3wA_{\rm tan}(\chi''/y^2-\chi'/y^3)/2$. Differentiating the averaging plane instead would not prove this.

At distance $d$ from either spatial edge the cubic simplex gives $|\chi'|\le d|\chi''|/3$ with fixed second-derivative sign per collar. The connection is $O(w|\chi'|)$ times bounded first curvature derivatives in the error, including the time derivative from the derivative slot. Its spatial derivative is $O(w(|\chi''|+|\chi'|))$ times curvature tending to zero uniformly in time. Two-connection terms are smaller still. Hence the remainder is $o(w|\chi''|)$ uniformly even at simultaneous time joins, interpreting zero slices separately. A signed multiple on each collar dominates the absolute forward component. On a closed interior annulus overlapping both collars, the second normal derivative average leads with $-A_{\rm tan}\chi'w''/(2y)$, uniformly positive relative to $w''$ near either temporal edge. Remaining terms are bounded by a constant times $w|w''|+(w')^2+w|w'|+w^2$: curvature consists of $w',w,w^2$ times bounded spatial jets and the exact mixed entry cancels bare higher derivatives. With edge distance $d_t$, $|w'|/w''\le d_t/3$ and $w/|w'|\le d_t/4$, so even $(w')^2/w''\to0$; this controls the other simultaneous limit without a pointwise lower bound on $w$.

On the remaining compact **active** time interval times that annulus the Euclidean sum of curvature-entry squares has positive minimum by the mixed mean. A constant multiple added to the normal derivative average fills the gap. Tangential second/fourth moments use the smooth projector divided by two and paired projectors divided by eight. A nonnegative radial partition subordinate to the overlapping collars and annulus therefore gives smooth bounded spatial coefficients, extended across flat joins and cut off away from the origin. It multiplies already differentiated entries; no derivative of a weight enters. Negate the resulting majorant for $\mathcal Q_{++}$ and restore $(L_0/\ell_P)^2$ in coefficients. This can repair **one** direction at some finite scale-dependent budget, not a covariant prescription, conserved field or full NEC. These checks address the missing mathematical and physical tests in review 15; they do not substitute for a separate physics role.

### Outside v9: R18v8E4 and new R18v9E1

**[Moment enclosure](../../logs/20261231T090003Z.md#bounding-the-witness-without-quadrature).** Taking the integrated derivative with power $2j+1$ gives $r_j=(2j+1)/(4j+8-(2j+5)r_{j+1})$ for $r_j=M_{2j+2}/M_{2j}$. On $[0,1]$ the denominator is at least $2j+3$ and the map is increasing into $(0,1)$. Thus propagate both endpoints backwards from depth $N$, reversing for the decreasing witness. The error factor $(2j+5)r_j\widehat r_j/(2j+1)$ telescopes to an upper bound $(2N+1)(2N+3)M_{2N}/3$; endpoint flatness gives arbitrarily high algebraic decay by comparison to powers of $1-v^2$. At $N=128$ the exact integer floors below imply $52.26352190<F_{\rm eq}(12/5)<52.26352192$ and $4.23976843<10^{12}F_{\rm eq}/D_{\rm loc}<4.23976844$. The [10:00 endpoint evidence](../../logs/20261231T100002Z.md#endpoint-evidence) agrees. Independent check of the classical identity: substituting $v^2/(1-v^2)$ in the unnormalized even integral gives $e^{-1}\Gamma(j+1/2)U(j+1/2,0,1)$ by [DLMF 13.4.4](https://dlmf.nist.gov/13.4#E4) (positive first argument, phase zero); [13.3.7](https://dlmf.nist.gov/13.3#E7) at $(j+3/2,0,1)$ gives the same recurrence.

**New witness, separate from the draft.** Put $\xi_0=10(5/2-y)=2/3$, so $y=73/30$. The whole convolution lies in the central piece, since $\xi_0-v\in[-1/3,5/3]$. Replacing the absolute cube by the signed cube lowers the density. Replacing $(\xi_0-v)|\xi_0-v|$ by its unsigned square raises the derivative. Both changes are strict on positive mollifier mass. Evenness gives
$$ m(\xi_0)>\frac{248-54z}{864}>0,\qquad -m'(\xi_0)>\frac{108-81z}{864}.$$
Insert these in $400m^2-200m'+200m/(25-\xi_0)$. The resulting lower polynomial decreases in $z$ on $[0,1]$. Depth eight gives $z<5914609/37366817$, so
$$F_{\rm eq}(73/30)>\frac{65429057588674113076525}{1188892483511476961808}>55.03362.$$
Thus **$B_{\rm loc}>4.46448\cdot10^{20}$** is necessary at the same large scale for residual NEC there. The attachment's last two integer columns evaluate the **lower polynomial**, not an upper enclosure for the true new witness. No optimizing-radius claim.

## 5. Provenance and formal boundary

**R18v5E5, v8E1 — correction supported, authentication still open.** I independently recovered the original-project 12 December 05:52:43 UTC lookup, SHA-256 2b2d309cdba1f5b9bdade3eccd7d9277b4bbb87fbb77af3cb684fc8e8afd5627. I compared the sender, task and post in each header and exact following UTF-8 body to the outgoing completion, not the order of a later inventory. The note digests below also match the 06:02:13 reads.

| Completion UTC | Task / post | Body SHA-256 without final LF | Longer note SHA-256 |
|---|---|---|---|
| 05:49:43 JointEnergy | 236 / 1094 | 9ebd371c649b3b92e1bc13ae655abb611c9f945a936eb4a375dbaaffdd6bdc85 | e737f68ccbff4dbbe91fc54c8529f123b8c98991d545e5e972e4e0eec908c971 |
| 05:50:03 TimeTransfer | 235 / 1099 | e8a0b6b089dedebac2c5ddb90859abf80fc6f0b4e2975ef5384aa489f7cb3422 | 48ee7fa4b56cc7c618079f1ff68853870698fa45f6e3d65d3e0f210350c9f5ea |

Thus [8] now corrects the [reversed construction attribution](../../logs/041-hourly-findings-posts-38453871.md#L45-L51); the [earlier inventory](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) alone would not bind these. Task 237 CheckRoutes at 05:53:28 has body 45c47aefdde64fe842db489d7737c050032737bd76a9f551f87f2419b786b88c. A later abbreviated result associating the identifiers does not contain that full body. I did not authenticate a standalone post 1127 or independent blind audit. Keep the earlier digest unbound. These are internal correspondences, not public attachments, authorship priority or certification of the broader ADM claim. The proof in the draft specializes to one shift.

**R1, S10.4, S12b — partial.** I compared the named project's read-only status with the [public export](https://github.com/benbromhead/alcubierre_metric/tree/9ae7cdae7fb7471a3133e78ca2d929cd4016fc45/research/proofs/achronal-endpoint-deficit). [Challenge](../proofs/achronal-endpoint-deficit/Challenge.lean) 7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617, [Main](../proofs/achronal-endpoint-deficit/src/Main.lean) 6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61, [receipt file](../proofs/achronal-endpoint-deficit/receipts.json) 2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e. Lock intact; status lemma source matches Main. I compared the numbered status text after removing number prefixes and restoring final LF for both Lean files, Mathlib-only Statements, Lake request and toolchain. Status disallows live comparator and manifest reads; I checked those **public** files via both seven-input checksum lists, not as independently authenticated historical run files.

* Lines 1–46 identical: Euclidean Fin 3 triples, ordered pairs, scaled displacement, inclusive starts, whole-relation support with projection ties. Screen has local feasibility, everywhere endpoint derivatives, unit speeds only at zero, acceleration derivatives there, continuous tidal function on the closed interval and ordinary primitive derivatives even at its ends. Orthogonality is between arms at each endpoint, not with the support direction.
* Challenge 51–65 equals Main 106–120. Positive parameters; compact truncation; existential origin gain; inclusive tail; every tilt above one, qualifying interior maximum and aligned unit direction require existence on some nondegenerate common interval. At the selected tilt the output includes support, attainment, alignment, gain and one orthogonal pair; the weak product bound quantifies over **every** common interval and pair, not just orthogonal ones. Challenge 66 is the placeholder. Main 48–101 proves the local second-derivative and single-arm bounds, 121–174 selection, support, existence and addition. Strict negativity follows arithmetically. No metric, derivative estimate, examples, comparisons or supplement in the root.
* Status on 12 Dec UTC: creation 05:56:51 → submission 186 proved 06:00:47, zero errors/sorries → verification **149**, 06:00:52–06:01:52, plain accepted exit 0, kernels reported nanoda and lean-default. Interacting 247 at 06:01:38 precedes completion; FreshVerify 248 at 06:02:30 follows. Neither originated the earlier control argument. Comparator ce3552647dda targets only Arrival.advance in Challenge/Main; propext, Classical.choice, Quot.sound; nanoda enabled. Export records run-file config and matched build sidecar. Not a paranoid run.
* Lean v4.35.0; [manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) 51a793214f20. Mathlib input tag v4.35.0 differs from Lake's SHA request; the [tag](https://api.github.com/repos/leanprover-community/mathlib4/commits/v4.35.0), resolved revision, Lake and export HEAD agree at 56a005855ea17e0b0958f73ec801ae140b0a1679. The historical warning is real. I obtained the configurations at this and all eight inherited revisions: plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607. Resolution metadata does not establish the historical import tree.
* I checked the public revision metadata and manuscript SHA prefixes in §6 order (December UTC). [v1](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) a7f5001c, 12th 06:17:31 committer time (author time 06:17:27), report 1 → 08:25:07 reports 2–3 → 09:11:40 [joint backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit) → 11:11:33 revision 2241023 still v1 → 19:14:16 v2 8dc0118a **missing paired reports** → 13th 06:19:18 v3 cdbfa91a reports 4–5 → 28th 16:28:42 v4 4727c47b reports 6–7 → 29th 07:23:17 v5 8e0acb88 reports 8–9 → 30th 03:22:54 v6 68517157 reports 10–11 → 18:21:54 v7 83f004d5 reports 12–13 → 31st 09:46:33 v8 23c1720c reports 14–15 → this local v9. The nine archive files match across backfill, 2241023, v3–5, v7 and v8. No separate public challenge-first record follows from a joint backfill after v1.

**Hold.** Recover authenticated ordered historical inputs, logs, imports and checker builds. Those missing artifacts remain internal-only or unavailable, not independently replayable from this export. No verification job or clean replay run here. Require an independent clean pinned replay and record warnings, axioms and exits. No earlier approval transfers to v9.

## 6. Primary passages and remaining requests

I used the linked full texts at these locations, not abstracts. This does not check a different journal edition.

* [1, §3 p.17 before (3.9)](https://arxiv.org/pdf/math/9207212): the block Hessian has opposite off-diagonal identities. Apply it to the scaled first velocity; no viscosity theorem needed. [2, Condition 1 and (3)–(8), pp.4–6](https://arxiv.org/pdf/gr-qc/9805003): geodesically generated surfaces, isolated pair and path genericity; minus Ricci in expansion. The inference about shear between (3) and (4) is not used. [3, (2), (9), Thms 1–2 and (16)–(17)](https://arxiv.org/pdf/gr-qc/0007021): convergence and genericity in both; null completeness with both events outside the larger compact set in Thm 1; smooth conformal embedding, timelike boundary, strong causality and compact diamonds in completion for Thm 2. Neither gives this finite-cut deficit.
* [4, I Condition 1, IV.1 Theorem 1 and example, IV.4 end](https://arxiv.org/html/0705.3193v2): conjectural self-consistency, simple connectedness, asymptotic flatness, global hyperbolicity and genericity for the theorem; null-infinity ordering, homotopy bypass and partial integrals differ from this line. [5, end §1 and §2.2 (18)–(22)](https://arxiv.org/html/1907.13604v1#S2.SS2): signature $+---$, $G=-8\pi T$, affine normal, fixed final point, weight one to zero. [6, §2 (1), (11), Thm 2.7](https://arxiv.org/pdf/math/9905136): same connection commutator, initial minus and final plus shape terms; normal incidence at both ends, terminal tangent coverage and variation subspace containing the corresponding Jacobi fields. Neither constructs the two moving families here.
* [7, (2.1), (2.3), (3.2), (3.19)–(3.22), (4.1)](https://arxiv.org/html/2105.03079v2#S3.E19): smooth bounded flow minus ADM shift, unit lapse, flat slices, symmetric gradient and $G=8\pi T$. The spatial antisymmetric-gradient terms give the $aa^T-(a^Ta)nn^T$ term of §2. [9, II (1)–(2), (4)–(5), (10)–(13), (15)–(16), III (50)–(51)](https://arxiv.org/html/gr-qc/0406083v2#S2.E15): moving center and axis $z$, matching instantaneous spatial jets after absorbing $8\pi$; direction average cancels Laplacian, weak-field sign not the constant-list onset proof. [15, App. A.3 (27)–(29) and solution](https://arxiv.org/html/2102.06824#A1.SS3): same radial cost, infinite decaying inverse-radius tail, not the constrained finite wall.
* [10, (8), §2.3 (22), Thm 1, §3.5 (35), Table 8 and App. E Cor. 2 (58)](https://arxiv.org/html/2602.18023v6#Thmcorollary2): real symmetric tetrad test, Euclidean-unit null representative divided by $\sqrt2$, DEC needs WEC also for the negative square. Initial frequency one; finite affine windows without tail bounds vs coordinate-path null projections. Neither a global minimum nor a complete-line result. [13, §2 (21)–(24), §5 conclusion](https://arxiv.org/html/1802.00865v2) uses contravariant flux $-f_{\rm ax}$, stripped core only at zero transverse pressure, and local stability. [14, §3 (8), (11)–(12), §§4.1.2, 4.2.1, Fig.6(a,c)](https://arxiv.org/html/2512.18008v1): minus-flow convention and numerical axial Type IV; do not import all-radii coverage into flat collars or the claimed instability from conjugate orthogonality. [16, §3 Thm 1, (6) p.4](https://arxiv.org/pdf/1406.5915#page=4): DEC and conservation in a relatively compact flow region between locally achronal surfaces; §3 above integrates on full noncompact slices using compact tensor support instead.
* Internal [8] is discussed in §5 above. [11, projection](../../logs/20261228T160002Z.md#which-line-is-selected), [12, two penalties](../../logs/20261229T070002Z.md#two-different-costs-of-approaching-the-wall-limits), [17, further findings](../../logs/20261230T180002Z.md#L141-L193) and [18, binding and moment corrections](../../logs/20261231T090003Z.md#corrected-report-bindings) are analytical records only. The checks above do not rely on an inaccessible standalone audit.

**R18P2 / P07f-P2, v6M3/P2, S10e/8:** retain one key and the numbered comparisons. **R7/9, S10a/c/2/3/10:** exclude from FRW synthesis and P05; neither propulsion nor a reproducibility demonstration. **S01–05, S08, R10–17/19** concern sibling metrics except the local contraction caution addressed above. **S11a/b and subdivisions, S10.9:** anomaly, order-reduction and closed-slice comparisons are not premises; those originals are unchecked here, not closed for their home papers. **S12a–c, R8, S10.5:** this is only the correctness role. Require separate independent physics review with its own calculation on these bytes and human QFT-on-curved-spacetime specialist review of the final assumptions, state and subtraction before submission. Reopen affected checks if evidence or text changes.

## 7. Attached independent calculation

Run the single block with **node -** and the code as stdin (standard JavaScript with BigInt, no packages). I evaluated the two parts in isolated JS function scopes; output concatenated below. These are my own calculations, not supplied code, Lean or a historical replay.

First part: $g_{00}=b^2-1$, $g_{01}=-b$, spatial identity. Indices start at zero; frame rows in the code are named g. Differentiate the inverse by $-g^{-1}(\partial g)g^{-1}$, form curvature and contract before substituting any radial data. Include the mixed component used for frozen tangent slots. The expressions are linear in second jets and homogeneous quadratic in first jets; diagonal and pair sums polarize the latter. For fixed jets these are polynomials in $b$: inverse degree two, connection at most three, curvature at most six, scalar and frame Einstein at most eight. The thirteen integer abscissae overdetermine that degree, with small dyadic arithmetic. First output: comparisons and largest absolute error.

Second part: exact integer floors for depth, ratio tail, $10^{12}$ times each of (moment endpoint, v9 witness at that endpoint, associated budget in units $10^{20}$, new lower polynomial, associated budget in units $10^{20}$). Then floating Simpson integration on the active profile portion after the substitution of a squared parameter measured from its zero, passive portion exact, 65 bisections. Columns: panels, edge, relaxed value, dual parameter, slope floor, then three outer alternatives if applicable. Only the integer calculations give rational enclosures.

```js
// Dimensionless coordinates 0..3. b has the single spatial component 1.
const idx=[0,1,2,3],sum=f=>idx.reduce((s,i)=>s+f(i),0);
const box=(k,f)=>k?idx.map(i=>box(k-1,(...a)=>f(i,...a))):f();
let tests=0,err=0;
function eq(a,b){tests++;err=Math.max(err,Math.abs(a-b))}
function metric(b,d,H){
 const g=[[1,b,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]; // frame rows
 const inv=[[-1,-b,0,0],[-b,1-b*b,0,0],[0,0,1,0],[0,0,0,1]];
 const D=(i,j)=>i===0&&j===0?2*b:i+j===1?-1:0;
 const u=box(3,(i,j,k)=>D(i,j)*d[k]);
 const v=box(4,(i,j,k,l)=>D(i,j)*H[k][l]+(i+j===0?2*d[k]*d[l]:0));
 const iv=box(3,(i,j,k)=>-sum(a=>sum(c=>inv[i][a]*u[a][c][k]*inv[c][j])));
 const low=box(3,(l,i,j)=>(u[l][j][i]+u[l][i][j]-u[i][j][l])/2);
 const C=box(3,(a,i,j)=>sum(l=>inv[a][l]*low[l][i][j]));
 const dc=box(4,(a,i,j,k)=>sum(l=>iv[a][l][k]*low[l][i][j]+inv[a][l]*(v[l][j][i][k]+v[l][i][j][k]-v[i][j][l][k])/2));
 const R=box(4,(a,i,j,k)=>dc[a][j][k][i]-dc[a][i][k][j]+sum(l=>C[l][j][k]*C[a][i][l]-C[l][i][k]*C[a][j][l]));
 const ric=box(2,(i,j)=>sum(a=>R[a][a][i][j]));
 const sc=sum(i=>sum(j=>inv[i][j]*ric[i][j]));
 const G=box(2,(i,j)=>sum(a=>sum(c=>g[i][a]*g[j][c]*ric[a][c]))-(i===j?(i?1:-1)*sc/2:0));
 const I=[1,2,3],Y=i=>H[0][i]+b*H[1][i],n=i=>+(i===1),A=I.reduce((s,i)=>s+d[i]**2,0);
 eq(G[0][0],(d[1]**2-A)/4);
 for(const i of I){
  eq(G[0][i],(n(i)*(H[1][1]+H[2][2]+H[3][3])-H[i][1])/2);
  for(const j of I){
   eq(G[i][j],(Y(i)*n(j)+Y(j)*n(i)+d[1]*(n(i)*d[j]+d[i]*n(j))+d[i]*d[j]-A*n(i)*n(j))/2-(i===j?Y(1)+(3*d[1]**2+A)/4:0));
   eq(-R[0][i][1][j],-(H[i][j]-n(i)*H[1][j])/2);
  }
 }
}
for(let b=-6;b<=6;b++)for(let i=0;i<4;i++)for(let j=0;j<=i;j++){
 const z=box(1,()=>0),h=box(2,()=>0);
 h[i][j]=h[j][i]=1;metric(b,z,h);
 z[i]=z[j]=1;metric(b,z,box(2,()=>0));
}
console.log(tests,err);
// Run as JavaScript, no imports. BigInt rational bounds, then floating diagnostics.
const D=749568n*4672n*3520n;
for(const N of [2,3,8,128])for(const tail of [0n,1n]){
 let a=tail,b=1n;
 for(let j=BigInt(N-1);j>=0n;j--){
  [a,b]=[(2n*j+1n)*b,(4n*j+8n)*b-(2n*j+5n)*a];
  if(!(0n<a&&a<b))throw Error('ratio');
 }
 const p=10n*(23n*b-3n*a),q=96n*b,h=100n*(15n*b-9n*a);
 const f=24n*p*p+12n*h*q+5n*p*q,g=6n*q*q;
 const l=248n*b-54n*a,d=864n*b,j=108n*b-81n*a;
 const e=29200n*l*l+(14600n*j+600n*l)*d,z=73n*d*d;
 console.log([N,tail,a*10n**12n/b,f*10n**12n/g,f*10n**24n/(g*D),e*10n**12n/z,e*10n**24n/(z*D)].join(' '));
}
const u=1/12,J=14.226877;
for(const n of [256,2048]) for(const outer of [true,false]){
 const q=outer?u/2:3*u/(2*(1+u));
 function AB(t){
  let a=0,b=0;
  for(let i=0;i<=n;i++){
   const v=i/n,s=2*q*v*v,h=outer?s/(1+u-s):(1+u)*s/(3/(1+u)+s);
   const m=Math.sqrt(t+h),c=(i===0||i===n?1:i%2?4:2)*2*q*v/(3*n);
   a+=c*m;b+=c/m;
  }
  return [a+(1-q)*Math.sqrt(t),b+(1-q)/Math.sqrt(t)];
 }
 let lo=0,hi=1;
 for(let i=0;i<65;i++){
  const mid=(lo+hi)/2,[a,b]=AB(mid);
  if(a*b>J/6)lo=mid;else hi=mid;
 }
 const A=AB(hi)[0],mu=J*Math.sqrt(hi)/A;
 const vals=[2*(A*A/J-hi/6),hi,mu];
 if(outer)vals.push(hi/240,u*mu/9600,11/(84*(5184*J/mu+36/hi)));
 console.log(n,outer?'out':'in',vals.map(x=>x.toPrecision(10)).join(' '));
}
```

Observed:

```text
5720 0
2 0 148148148148 52511466906721 4259882451203 55369524775917 4491736392422
2 1 200000000000 51222222222222 4155295184263 53654702679594 4352625051883
3 0 154527559055 52352735889011 4247005730810 55158094386384 4474584546186
3 1 170731707317 51949690990812 4214309560049 54621618255867 4431064046979
8 0 158039566836 52265364498446 4239917910276 55041751527412 4465146476133
8 1 158285063456 52259257417581 4239422486169 55033620361889 4464486852410
128 0 158113636263 52263521910147 4239768434171 55039298232358 4464947457725
128 1 158113636263 52263521910147 4239768434171 55039298232358 4464947457725
256 out 0.00001429702631 0.00002725579976 5.759114366 1.135658323e-7 0.00004999231221 9.819273543e-8
256 in 0.0001073636947 0.0001638613475 5.365025552
2048 out 0.00001429702633 0.00002725579970 5.759114360 1.135658321e-7 0.00004999231215 9.819273522e-8
2048 in 0.0001073636948 0.0001638613473 5.365025549
```
