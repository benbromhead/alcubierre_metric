<!-- review: physics 72fc34e6dbdf549cdc2945d0ecaee3d99ce2a9e093bc98d4feaa06b74767dd66 -->
# P07f · Independent physical-relevance review 17 · v9

**Agent verdict: HOLD for submission.** The finite-cut application follows for the specified metric and *full* relation, not from the scalar theorem alone. With $T=\delta=1$, $R=6$, $r=13/12$, final frequency one and $L_0=10^{16}\ell_P$, the geometry has $-1/12<L_0\mathcal I<-1/18$ despite small simultaneous **absolute** Eulerian jets. It fails the stated pointwise **relative** test. The revised $4.21\times10^{20}$ exclusion is a necessary expanded-coefficient test for one contraction, not a count of fields or evidence of a state. I find no physical source or self-consistent semiclassical counterexample here. Retain as an internal helper and analytical example. Separate below: a stronger witness, the two launch regimes, switch-on and patching checks, and a new algebraic candidate **P07f.19n**, not in v9 or receipt 149. This is an independent agent calculation, not peer review.

## 1. Evidence and notation

I SHA-256 hashed [v9](endpoint-deficit.md) as `72fc34e6dbdf549cdc2945d0ecaee3d99ce2a9e093bc98d4feaa06b74767dd66` and the original v8 as `23c1720c3737dcb2b5ee5ddd85dfd0b16c1d06b8be2c74ad19d89a0cb6835c1c`. The changes concern the abstract/key, §4.5, conditions table, provenance and references, not the metric or root. Evidence revisions (SHA-256, whole files):

| Record | Digest |
|---|---|
| [Six-draft requests](../../logs/002-six-draft-review.md) | `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b` |
| [Review requests](../../logs/003-review-requests.md) | `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc` |
| [v8 correctness 14](endpoint-deficit.review14.md) | `82ddcbb2bd3347eb856a6b07f96968f0709ad951813e0eabfa857635ca4f0511` |
| [v8 physics 15](endpoint-deficit.review15.md) | `86df3938dd7657f5072dff34762308614a5478f0ec55920abdef9d48db219360` |
| [30 Dec .14d–h](../../logs/20261230T030002Z.md#L5-L53) | `fbb124a052cfa849434a66223187d56952c1928c36e27af1d7c98ac4d194f9d5` |
| [30 Dec .14i, 176–182](../../logs/20261230T180002Z.md#L176-L182) | `6559ec37ae6ad3cf1b2c83b6e4605ab9165c681b74d0d5306370a0884bef41d1` |
| [31 Dec 09:00, 1–45, bindings, witness and closeout](../../logs/20261231T090003Z.md) | `493ade8dbc783b49edc622df455380c123aaaa201bc5da098361629673322f36` |
| [31 Dec 10:00, endpoint evidence](../../logs/20261231T100002Z.md#L113-L121) | `72ae803b191ce3c0f61ab7b468ede34ad2e0bc3061a9be4c404cce7a460d5ef2` |

Numbered sources and equations follow [v9](endpoint-deficit.md#references). Use its §1 key, cut units unless restored, with these auxiliary names:

| Symbol | Meaning |
|---|---|
| $b_1,\mathbf a,H_{ij},Y_i$ | Scalar flow $w\chi$, its spatial gradient, spatial Hessian, and $D_0 a_i$ |
| $y_0,\widehat x,m_c,d_c,s_c$ | Spatial radius, radial unit vector, $-\chi'$, distance inside a spatial join, distance inside a time edge |
| $Z,C_Z,A_Z,U_Z,V_Z$ | Frozen unit tangent, mixed curvature component, angular factor, averaged second spatial and Eulerian-time covariant derivatives of that component |
| $T_c,V_c,B_c,H_c,S_c$ | Coordinate-time vector, corresponding second derivative average, spatial error scale, majorant, sum of squared curvature entries |
| $A_c,Z_c,j_c,t_c,V_o^{\rm sp}$ | Added dust amplitude, auxiliary cross-product tangent, radial-axis and tangent-axis projections, combined spatial-weight test |
| $u,W_0,J,J_0,s_0$ | Tilt excess $r-1$, pulse cap, wall cost, cost cap, launch depth |
| $h_o,h_i,\theta,A_0,B_0,k_0,\mu,V_o,E_o$ | Outer and inner relaxed weights, positive dual parameter, two integrals, slope factor, minimum slope, outer relaxed value and excess |
| $q_c,M_2,r_j$ | Inward kernel argument, second mollifier moment, successive even moment ratio |

## 2. Does the application follow?

**R18a,b,b.1,c,d,d.1; R18P1 / P07f-P1.** The all-scale requirement includes the ball's tie at 3, not interior screens above it. At $\delta/R=1/2$, $r=5/4$, the quartic example has two equal contributions $-1/(16C)$ and product $-1/8$; $C$ can diverge. At tilt coefficient $3/4$ the witness rescues an interior tie, not every winner; just above it a small ball loses to the boundary. Half-margin and mere support differ. Tail exclusion first puts every putative dominator inside, then both weighted projection improvements must vanish. Equal velocities still leave squared mismatch $(r-1)^2$. Repeating an arm is legitimate in (3), not in a Ricci trace. Zero-endpoint modifications of the primitive can change the local sign; a long scalar interval makes density and derivatives arbitrarily small without a spacetime.

**Flat control.** The global translation to inertial space gives only $\Gamma^i_{\tau\tau}=-H''n^i$ in the translated chart, zero curvature and zero jets. The restricted pair extends to a complete achronal line with *equal* affine frequencies and zero true index difference. At full competition $5/2>9/4$, yet support persists; the tail cap fails. The simultaneous bounds hold trivially but there is no negative geometric integral. This is not an escape counterexample.

**R18P1.1–3, R18v5C1,E1.** In (6) the unit-lapse cone gives exactly the measurable control ball. The integrated drift-subtracted Lipschitz inequality survives uniform limits. The speed integral bounds every subarc by two; launches at six stay beyond the wall. The origin witness remains in the flat core, so its own integral is zero. Launch variations of *both* signs at an interior optimizer give initial adjoint $re$ for final $e$; varying controls forces alignment a.e. Uniqueness prevents a vanishing adjoint. The spatial momentum equation and conserved null norm give (8) with $d\tau/d\lambda=\alpha$ in cut units. Parallel transverse representatives modulo $K$ preserve the Gram matrix, and differentiating adjoint orthogonality gives the tangent control perturbations. Normalization gives actual null families on both sides; no varied affine time or Jacobi interpolation is needed. Twice varying zero action gives terminal minus initial acceleration plus kinetic minus tidal index integral. Only a common weight and the two orthonormal representatives give the trace. At unit weight $L\le5/2$ gives $-2(1/12)^2/(5/2)=-1/180$ as an upper bound.

For a fixed projection the scalar comparison is an upper estimate, not necessarily attainable (take $e=-n$). Maximizing jointly allows axial attainment. The integrating factor preserves any strict loss. Interior depth is strictly between two and four, with positive drift gain by comparison to six, even at a boundary tie. Equality forces $e=\nu=n$ and constant transverse offset; stationarity gives $\int\beta=\log r>0$, so a strict drop kills any nonzero offset. This also proves isolation on **entire** transverse planes; collars supply the spacelike disks. The positive measure $\alpha\beta\,d\tau$ has mass $u=1/12$ carried at radii strictly between two and three. Thus (12) integrates to (13) with $d\lambda=L_0d\tau/\alpha$. Changing to initial-unit frequency divides the integral by $r$, not $r^2$. No uniqueness of the optimizing depth follows.

**R4,R6,S10d/.7; R18v5P1,v6M1.** A timelike bypass anywhere can be bracketed by exterior points on the line. Slow short pieces at both flat ends; continuous dependence and openness preserve the middle timelike connection, giving strict gains at both cuts, contrary to full support. The actual unit exterior cap also excludes domination at other interior winners. The nonzero tidal trace yields path genericity by contracting [3] (9) with a complementary null vector in the outer slots and transverse vectors inside. Symmetry forces the screen tidal matrix to be scalar; $d_{\rm J}''=-\mathcal P d_{\rm J}/2$ keeps the initially parallel Jacobi scale at least one to the future. Shear vanishes. Do not use genericity alone to force shear, or infer global genericity on flat exterior lines.

The open time slab is extendible and cuts the line at finite affine length. On the whole chart bounded travel on finite time intervals makes time slices Cauchy. Infinite flat tails suffice for this null line, not for all geodesics. For general normalized geodesics $\|\boldsymbol P\|^2/\alpha^2\le2$ on each $|\alpha|>1$ excursion; log variation costs at most $10\int w=10$ starting anew at a unit crossing. Bounded velocities on finite affine intervals imply continuation, including spacelike geodesics. The flat chart is globally inertial after translation. In either full geometry a convex-neighborhood geodesic from the open image to its boundary contradicts completeness and uniqueness in a proper smooth connected extension of the same dimension. No rough-extension conclusion. Trimming out the violating wall or switch-on events is not the same full causal problem.

## 3. Tensor, regime and matter checks on v9

**R18v4C2,v6P1.** The independent coordinate-jet reduction in §9 gives, with spatial indices and $n$ the unit axis,

$$
4G_{00}=a_1^2-\|\mathbf a\|^2,\quad 2G_{0i}=n_i\operatorname{tr}H-H_{1i},\quad
4G_{ij}=2[n_i(Y_j+a_1a_j)+n_j(Y_i+a_1a_i)+a_i a_j-\|\mathbf a\|^2 n_i n_j]-(4Y_1+3a_1^2+\|\mathbf a\|^2)\delta_{ij}.
$$

Hence $G_{00}+G_{11}=-\|\nabla_\perp b_1\|^2$ and the two cross terms give $\pm\Delta_\perp b_1$. Both null accelerations have time component $\partial_1 b_1$, including the reverse direction. The corrected sign does not affect the transverse trace. Matching spatial jets suffice for (11)–(12), **not** for the whole stress: $Y_i$ contains time and advection terms.

**R2,R3,S10.1,b/.6; R18v4C1,P1,P2,E1.** The pulse peaks at two (coordinate-static curves need not be timelike), smoothed on scales $L_0/32,L_0/10$. At $10^{16}\ell_P$ these are $3.125\times10^{14},10^{15}$ Planck lengths. The derivative-through-four box bounds cost $32^j$ per scaled jet order. The two connection derivative and twelve product terms cost $749568$; the covariant iterations at rank/order $(4,1),(5,0)$ cost 4672 and 3520. In the fixed Eulerian frame the three Planck-normalized caps are $10^{-26},5\times10^{-39},2.5\times10^{-51}$ simultaneously; ratios to the global curvature supremum after the appropriate Planck factors are at most $5\times10^{-7},2.5\times10^{-19}$. A sectional component attains magnitude at least $L_0^{-2}$, so Planck-size dilation fails smallness. These are not all-boost norms. Along the selected line, affine duration $\le L_0$ and the flat-end envelopes give strict sup floors $1/18,2/9,4/3$ after multiplication by $L_0^2,L_0^3,L_0^4$. A finite pointwise $|\mathcal P''|\le C_*|\mathcal P|$ propagates the zero jet from a collar by intervals with $C_*\Delta^2/2<1$, impossible. No shrinking-wall sequence inherits the fixed upper jets. No general coefficient-scale adiabatic theorem follows: for example, assigning a length $\sqrt{B_{\rm loc}}\ell_P$ to a **sum** of expanded weights does not identify a physical coupling or cutoff.

**R18P1.4,M4.1,v3P1,v4P3; R5.** Units $c=\hbar=1$, $G_N=\ell_P^2$. The stipulated constant minimum $\kappa/(8\pi\ell_P^2)=1$ is not inferred. At $\Lambda=0$ the benchmark takes zero real scalars, zero spinors whether counted as Weyl or Dirac, zero vectors, zero finite curvature coefficients and no independent state term. Model stress enters $\mathcal Q$ with $+8\pi\ell_P^2$; terms transferred from the left reverse sign. Both $\mathcal Q$ and the **residual** $\mathcal D=G-\mathcal Q$ have length dimension $-2$, not stress dimension $-4$. The transverse witness density is $-10^{-32}\ell_P^{-4}/(8\pi)$; the attained minimum is $-100m_{\rm pk}^2$ times $10^{-32}\ell_P^{-4}/(8\pi)$. The stress integral has dimension $-3$ and is between $-1/(12\kappa L_0)$ and $-1/(18\kappa L_0)$. A positive variable weight alone can reverse an average (masses $-1,2$ with weights $3,1$); here pointwise sign instead permits the two bounds using $\kappa_{\min},\kappa_{\max}$, with no universal positive floor. Separate conservation forces the Eulerian row to vanish on any slice where a time-only coupling changes; exterior flatness then forces $\Lambda=0$ and an active slice contradicts (11). No field dictionary for a nonzero quantum model is specified. A source would require a renormalization convention, field equations and state, conservation and backreaction, not just matching one component.

**R18v5P2,E3; v6E1; v7P4,E3,P2.** At an active axial drop the mixed axial block has eigenvalues $\pm i f_{\rm ax}$, excluding a single perfect fluid and making observer energies unbounded below under boosts. The pair persists under small real symmetric perturbations; conjugate orthogonality is forced by Lorentz self-adjointness, not tuning. Minimizing the correction cost first over real eigenvalue leaves $f_{\rm ax}^2z_*+p_\perp^2z_*(1-z_*)$, concave on $(1/2,1]$; a scaled symmetric reflection attains each directional cost. Only the null limit minimizes below $p_\perp^2=2f_{\rm ax}^2$. At fixed incoming $0<\chi<1/2$ the curve is timelike with infinite proper tails. $Y_1=m_c\dot w+w^2\chi\chi''$; the bounded second term in the pressure ratio cannot stop $\dot w/w$ taking arbitrarily positive and negative values near opposite zeros. These are Eulerian components, not rest-frame or dynamical stability. At pure flux the two corrections cost $a_{\rm ax}$ by the Euclidean squared norm two of the null vector. Null dust passes all four tests; the isotropic correction passes NEC/WEC/SEC but the opposed pair at axial cosine $1/2$ gives $-a_{\rm ax}/2$, failing DEC. Neither is a field. For a separately conserved, smooth, compact, symmetric residual, geodesic normal and unit volume yield exactly the negative spatial work integral in §4.5. DEC gives $|\mathcal D_{ij}|\le\mathcal D_{00}$ by paired future tests and controls the mixed row. Grönwall from the empty past forces zero. This is not an NEC-only theorem.

| Object (global unless stated) | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar data | undefined | undefined | undefined | undefined |
| Flat $G$, flat zero-law stress/residual, either zero model | saturated | saturated | saturated | saturated |
| Left $\Lambda g$ | saturated | iff $\Lambda\le0$ | iff $\Lambda\le0$ | iff $\Lambda\ge0$ |
| Pulse $G$, $G+\Lambda g$, prescribed positive-law total, zero-model residual | fails | fails | fails | fails |
| Residual under v9 excluded cap or separate constant-list launch hypotheses | fails | fails | fails | fails |
| Model if residual passes NEC at the inward witness, including any completion of .19i there | fails | fails | fails | fails |
| General model, residual with only .19i, unconstrained residual, unsourced physical stress | unknown | unknown | unknown | unknown |
| Pure-flux null-dust correction result, pointwise | holds | holds | holds | holds |
| Pure-flux isotropic correction result, pointwise | holds | holds | fails | holds |
| Separate .19n or .19o algebraic residual / negative-dust model | holds / fails | holds / fails | holds / fails | holds / fails |

One negative null contraction rules out WEC and SEC by continuity and DEC via WEC. The last row is a proposed nonconserved extension below, not part of v9.

## 4. Direction, position and coefficient thresholds

**R18v7C1,P1,E1,E2; v5E4; S01d; v8C2.** At the peak central sphere insert $\mathbf a=-A_{\rm s}\widehat x$, $H=-h_{\rm s}(I-\widehat x\widehat x^T)$, $Y=Hn$ into §3. On axis the vertex is $\omega_n=h_{\rm s}/A_{\rm s}^2$ with gain $4/25$; it needs an extra contraction cap. Moving to the equator instead gains $h_{\rm s}$ in the already controlled direction. In the Gram identity the cross term costs at most $h_{\rm s}[(1-\omega_n)^2+\omega_r^2]/2$; subtracting also $h_{\rm s}[3\omega_r^2+3(1-\omega_n^2)/2]$ cancels the direction-only remainder. The positive coefficient $A_{\rm s}^2-7h_{\rm s}/2$ forces $\omega_r=0$ at equality and then the cross-term square forces $\omega_n=1$, hence $\gamma=0$. Exactly the stated sphere and time, **not** a global direction optimizer.

For fixed $N_+$, affinity in $\gamma^2$ and concavity in $w$ reduce the global minimum to zero or a peak corner. The central equator beats the axial ceiling $20m_{\rm pk}$; $F_{\rm eq}'(5/2)<0$ favors smaller radii. This differs from minimizing density. On the selected ray pulse duration $\le26/32$ and $\int\beta=\log(13/12)$ give a separate $>5.32\times10^{17}$ test using $N_+$, not $K$. Residual NEC requires **signed** $\mathcal Q_{++}\le G_{++}$; with the specified monomials the triangle bound costs $D_{\rm loc}=749568\cdot4672\cdot3520=12326975569920$. This is a bound on an expanded representation at the event, insensitive to derivatives of its weights because they multiply already differentiated tensors.

**R18v8C1 / .19j, in v9.** Integrating the derivatives with odd powers one and three gives $1-8M_2+5M_4^\psi=0$ and $3M_2-12M_4^\psi+7M_6^\psi=0$. Reweighting $5v^4dv$ on $[0,1]$ by strictly decreasing $\psi_1$ lowers the mean of $v^2$ below $5/7$. Thus $M_4^\psi<3M_2/7$ and $M_2<7/41$. At $y_0=12/5$ the reflected argument $1-v$ stays in the cubic. The two positive quantities $-\chi',-\chi''$ exceed $2305/984,575/41$ respectively. Therefore $F_{\rm eq}>6287575/121032$ and the excluded budget includes equality at the stated rational cap. The $4.21\times10^{20}$ abstract is conservative. No radius optimum, field count or sufficient budget.

**R18v8E4 / .19k, separate.** Integrating the derivative with power $2j+1$ gives $r_j=(2j+1)/(4j+8-(2j+5)r_{j+1})$. The raw even moment integral over both signs under $t=v^2/(1-v^2)$ equals $e^{-1}\Gamma(j+1/2)U(j+1/2,0,1)$: [DLMF 13.4.4](https://dlmf.nist.gov/13.4#E4) requires positive real part of the first argument and $|\arg z|<\pi/2$, satisfied. [13.3.7](https://dlmf.nist.gov/13.3#E7) at $a=j+3/2,b=0,z=1$ gives the same recurrence after the gamma factors. Normalization cancels only in ratios. Each map increases on $[0,1]$ into $(0,1)$. The error multiplier is $(2j+5)r_j\widehat r_j/(2j+1)$ for propagated endpoint $\widehat r_j$; telescoping after dropping $\widehat r_j$ gives $(2N+1)(2N+3)M_{2N}^\psi/3$. Flatness bounds the density by every fixed power of $1-v^2$, giving the stated faster-than-polynomial decay. Both $N=128$ endpoints give the same integer floors in §9, confirming $52.26352190<F_{\rm eq}(12/5)<52.26352192$ and $4.23976843<10^{12}F_{\rm eq}/D_{\rm loc}<4.23976844$. The upper endpoint is not a sufficient budget.

**R18v9E1, separate lead checked.** At $q_c=10(5/2-y_0)=2/3$, $y_0=73/30$, $q_c-v\in[-1/3,5/3]$. In the cubic, replacing the absolute cube by the signed cube bounds $m_1$ **below**; replacing the derivative's signed square by its ordinary square bounds $m_1'$ **above**. Thus use

$$
96m_1\ge32-12(q_c^2+M_2)+3(q_c^3+3q_cM_2),\qquad
96m_1'\le-24q_c+9(q_c^2+M_2).
$$

The first lower bound is positive and decreases in $M_2$, the second increases. The $N=8$ upper endpoint therefore gives a lower test in $400m_1^2-200m_1'+200m_1/(25-q_c)$. I obtain **$F_{\rm eq}>55.033620361889>55$**, necessary budget **$>4.464486852410\times10^{20}$** at the same scale by integer division and strictness. Not a sampled extremum or a claim in v9.

## 5. Wall cost and separate .14 relaxation

**R18v5C2,P3,E2, §4.6.** Angular integral $8\pi/3$ in (11) gives signed peak $-L_0 w_{\max}^2 J/(12G_N)$, not ADM mass. Reciprocal width $1/6$ and smooth matching force $J>6$, hence magnitude $>2L_0/\ell_P^2$ at peak two. With zero pulse on unvisited portions, $\mathcal L'=\alpha w\mathcal C'/(1+w\mathcal C)$ and $\alpha(1+W_0\mathcal C)$ is nondecreasing. Thus $\mathcal C\ge\mathcal L/(W_0\alpha)$ and $1-\mathcal C\ge(1+W_0)(u-\mathcal L)/(W_0\alpha)$. Integrating $-2\int\varpi\,d\mathcal L$ by parts gives gaps $2\int(u-\mathcal L)d\varpi,2\int\mathcal L d\varpi$. Weighted Cauchy is strict by the endpoint with positive weight and zero slope. Integrating the square roots against $d\mathcal C$ and $-d(1-\mathcal C)$ respectively gives factors $r/\alpha^2,(1+W_0)/\alpha^2$ against $d\mathcal L/W_0$; the two square-root substitutions give (15), **one edge each**. Thin drops separately approach either edge with no common energy/jet bound. Physical integral gaps divide by $L_0$.

**R18v6M2,v7P3,v8P1: .14d–i passes separately.** Assume smooth radial monotonicity and joins, nonnegative unit-mass pulse compact inside the cuts, $0<u<W_0$, $w\le W_0$, interior winner, $6<J_0<\infty$, $J\le J_0$. The same monotonicity bounds $u-\mathcal L,\mathcal L$ below by

$$h_o(z)=[(u-W_0z)/(1+W_0z)]_+,\qquad h_i(z)=[r-(1+W_0)/(1+W_0z)]_+$$

at $z=\mathcal C$. A passive rise of size $m_0=1-u/W_0$ or $(W_0-u)/(rW_0)$ costs at least $6m_0^2$ by Cauchy, leaving $J_0-6m_0^2$ in the elementary bound. For either weight write $A_0=\int_0^1\sqrt{h+\theta}\,dz$, $B_0=\int_0^1 dz/\sqrt{h+\theta}$. Their product decreases from infinity to one by strict Cauchy on powers $1/4,-3/4$. At the unique $A_0B_0=J_0/6$, $\mathcal C'=k_0\sqrt{h(\mathcal C)+\theta}$, $k_0=J_0/A_0$, has width $1/6$ and cost $J_0$ by inversion. It uniquely attains the relaxed lower value $2(A_0^2/J_0-\theta/6)$ by equality in Cauchy, strictly improving the passive estimate since the passive width is less than the full interval. Its end slopes are not smooth flat joins.

Now $u=1/12,W_0=2$. Let $V_o$ be the outer relaxed value, $E_o=2\int(u-\mathcal L)d\varpi-V_o$, $\mu=k_0\sqrt\theta$. Expanding the slope square and using $\int\mathcal C'\sqrt{h_o(\mathcal C)+\theta}=A_0$ gives

$$2\int(u-\mathcal L-h_o(\mathcal C))\le E_o,\qquad
\int(\mathcal C'-k_0\sqrt{h_o(\mathcal C)+\theta})^2\le k_0^2E_o/2.$$

If $E_o<\theta/240$, then $\mathcal C(1/3+v)\ge\mu v-k_0\sqrt{vE_o/2}\ge\mu v/2$ for $v\ge1/120$ in the wall.

* **Shallow $s_0\le20/7$.** No loss through $\varpi=7/20=1/3+1/60$, including equality. Since $u-h_o(z)\ge uz$, integrating $2u\mu v/2$ on $[1/120,1/60]$ gives $u\mu/9600$.
* **Deep $20/7<s_0<4$.** Comparison with two gives gain $\mathcal H\ge1-u(s_0-2)$. If the core is reached, remaining time is $3-s_0+$ wall gain; otherwise core gain is zero. Thus three times wall gain is at least $\mathcal H-2(3-s_0)_+>9/14$ (increases to depth three then decreases toward $5/6$ for the lower envelope). Low cutoff $\le1/12$ contributes at most $1/12$ by pulse mass. Gain above it exceeds $11/84$. The preceding $1/24$ rise from $1/24$ to $1/12$ has width $\ge1/(576J_0)$ and $h_o=0$. Monotonicity bounds remaining loss at the **upper crossing** by $288J_0E_o$. Where $\mathcal C'\ge\mu/2$, $w\,d\tau=d\mathcal L/(\alpha\mathcal C'\varpi^2)$ bounds further gain by $5184J_0E_o/\mu$. On lower slopes the square estimate bounds width by $2E_o/\theta$; $d\tau/d\varpi\le9$ gives gain at most $36E_o/\theta$. This handles plateaus and ignores no positive-measure part of a visited crossing.

Hence the minimum of $\theta/240,u\mu/9600,11/[84(5184J_0/\mu+36/\theta)]$ is a valid lower bound, implying .14f and .14h. For the illustrative $J_0=14.226877$ I independently bisected using **closed primitives**, not sampled quadrature: on the active piece substitute $y=\sqrt{h+\theta}$ so the absolute Jacobian is $ry/(1-\theta+y^2)^2$ outer and $3y/(r+\theta-y^2)^2$ inner. Add the exact passive piece. §9 gives outer excess floor about $9.81927\times10^{-8}$, a floating evaluation, not an enclosure, a proved budget for (6), or optimality.

**Inner contrast .14g.** The relaxed inner rise is convex, so $\chi(y_0)\le6/y_0-2$. For the ideal first-half height-two pulse, the $23/26$ crossing lies by $52/25$ and enters the core in time; from three the travel time is at least $(4\log2-1)/3>1/2$. For entrants the objective derivative $r-3/(1+2\chi(s_0))$ changes sign once. Nonentrants to three gain at most $1/2$; from three to $7/2$ at most $\min(s_0-5/2,7-2s_0)\le2/3$; deeper launches gain zero. Even with tilt they lose to depth two, as do shallower launches. Thus the unique ideal optimum has $\alpha(1+2\mathcal C)=3$ on the visited rise and $\mathcal L=h_i$ also on the unvisited part. Approach $J_0$ from below to allow slight compression (cost inverse to width factor), constant extension and positive smoothing. Translate and smooth the time rectangle inside the cuts. Uniform convergence of profiles and $L^1$ pulse convergence give uniform objectives by the limiting Lipschitz bound, hence convergence of winning depths. At strict intermediate radii the remaining traversal through core entry is eventually on the plateau. Bounded convergence gives the inner infimum, not smooth attainment or uniform higher jets.

## 6. Separate switch-on and spatial patching evidence

**R18v8E2 / .19f–h.** For the separable flow and a constant expanded list at fixed finite scale, connection is linear in $w\partial_i\chi$. One derivative for curvature and two more give at most $w^{(3)}$, with advection and connection products at least quadratic. The linear profiles multiplying $w^{(j)}$ have homogeneous spatial order $4-j$ plus $\Delta_\perp\chi$ at $j=0$. Each has zero integral on common compact support. The zeroth multiplier cannot vanish identically on a nonzero compact profile: its quadratic part cannot be canceled by degree four on an open frequency set; continuity of the transform suffices. For nonnegative $\chi$, pairing with $x_2^2$ gives $2\int\chi$ directly.

For highest surviving order $k_c$, let $a_T=\max_{[0,T]}|w^{(k_c)}|$ after translating onset to zero. Flat past and immediate activity give $0<a_T\to0$; lower derivatives cost $a_T T^{k_c-j}/(k_c-j)!$. Seven backward samples at spacing $a_T^{1/7}$ may cross into the flat past. Inverting the fixed scaled degree-six Taylor system with bounded seventh derivative bounds derivative order $j\le3$ of $w^{(k_c)}$ by $O(a_T^{1-j/7})$. Thus the uniform quadratic remainder is $O(a_T^{8/7})=o(a_T)$ even after cancellations. At record times divide by the signed derivative: the limit profile has both signs on fixed balls and the negative mass is $a_T$ times half its $L^1$ norm to leading order. For the actual launch, the four-box simplex gives a positive multiple of $\int_0^{s_c}(s_c-v)^4\psi_{1/32}(-1/32+v)dv$ for $0<s_c<1/16$. Derivatives through four are positive; every early active slice is a record, and reflection handles switch-off. Only a sequence for general launches. This excludes global residual NEC for **any fixed constant list**, not a uniform time range across lists, not necessarily on the ray, and not for independent state, lower-order or nonlocal terms.

**R18v8E3,P1 / .19i, full uniform check.** Freeze spatial frame components of $Z\perp\widehat x$ at the event. The curvature slots checked in §9 give

$$C_Z=g(\mathcal R(Z,n)Z,D_0)=-w(\chi_{ZZ}-(n\cdot Z)\chi_{nZ})/2,\qquad
\langle C_Z\rangle=w m_c A_Z/(2y_0),\qquad A_Z=(1+(n\cdot\widehat x)^2)/2.$$

The angular moments are the tangent projector divided by two and the three paired projector products divided by eight. No differentiating a moving plane or choosing a global tangent frame. The average is positive on the open active wall since the convolved density is positive there.

1. **Both spatial collars, uniform even as $w\to0$.** Near each join $m_c$ is proportional to the positive convolution with $(d_c-v)^3$, hence $m_c\le d_c|\chi''|/3$ and $\chi''$ has fixed sign on each side separately. Expanding $\chi(\sqrt{y_0^2+s^2})$ gives $\chi_{ZZZZ}=3(\chi''/y_0^2-\chi'/y_0^3)$; the radial-plus-three-tangent derivative vanishes. The leading averaged $U_Z$ is therefore $-3wA_Z(\chi''/y_0^2-\chi'/y_0^3)/2$. A connection multiplying a bounded first derivative, **including the derivative-slot correction** against $\nabla_0\mathcal R$, costs $O(wm_c)$. A spatially differentiated connection costs $O(w(|\chi''|+m_c))$ times curvature tending uniformly to zero; double products are smaller. Thus the error is $o(w|\chi''|)$ uniformly, using exact vanishing when $w=0$. Since $A_Z\ge1/2$, a fixed positive multiple of $-\operatorname{sgn}(\chi'')U_Z$ dominates $w(|\chi''|+2m_c/y_0+2m_c^2)$ on each sufficiently thin collar.
2. **Both time edges on a closed overlapping subannulus.** The bare two time derivatives act on exact $C_Z$, not a component containing $w'$. Thus $V_Z=m_cA_Z w''/(2y_0)+O(w|w''|+(w')^2+w|w'|+w^2)$: $D_0=\partial_\tau+w\chi\partial_1$, frame connections are $O(w)$, and $\nabla_{D_0}D_0=0$. The coefficient has a uniform positive minimum there. The simplex gives $w''>0$, $|w'|/w''\le s_c/3$, $w/|w'|\le s_c/4$; in particular $(w')^2/w''\to0$. The errors and $|G_{++}|$ are $o(w'')$ uniformly. Neither time estimate needs to remain uniform as the subannulus expands to the joins.
3. **Patching.** On the remaining compact product inside the active region $S_c=\sum_{abcd}\mathcal R_{abcd}^2$ has positive minimum by the mixed average. Adding a fixed sufficiently large positive multiple to $V_Z$ preserves its time-edge inequalities. Choose collars of width $2\varepsilon$ and a closed middle annulus reaching within $\varepsilon$ of each join, with smooth nonnegative radial weights summing to one on the wall and transitions strictly inside the overlaps. Extend the collar coefficients across each flat join, cutting off away from the origin; all curvature jets there vanish. No derivative hits a weight. Negate the patched majorant for $\mathcal Q_{++}$ and multiply dimensionless coefficients by $(L_0/\ell_P)^2$ on restoration. This proves finite **spatial-only** weights at each scale for **one** null inequality. Not a constant list, not a uniform budget under dilation, not conservation or full NEC.

### P07f.19n · new analytical candidate, separate from .19i, v9 and receipt 149

There is a stronger *algebraic* test if arbitrary smooth **spacetime-dependent** frame weights are allowed. I propose the following construction for the specified nonnegative pulse only. It chooses all components of a symmetric tensor, with the same monomial types and some finite cap at fixed scale. V9 bounds only one expanded contraction; it does not require such a completion, dust form, or a cap on every component. Conversely this construction does not meet .19i's spatial-only restriction. It needs independent rechecking before transfer.

Write $B_c=w(m_c+|\chi''|)$. The preceding patch can give a smooth nonnegative majorant $H_c\ge B_c$ with spatial weights: the spatial leading term controls $B_c$, the interior time-edge term dominates $O(w)$, and the middle square sum absorbs any deficit. $B_c$ itself is only a comparison function. By §3 the **whole** matrix satisfies $\|G\|_{\rm op}\le C_1(B_c+|w'|m_c)$ for some fixed constant $C_1$. The last term comes from $Y_i$ and cannot be discarded at a time edge.

Take $T_c=\partial_\tau=D_0-w\chi D_1$, and let $V_c$ be the same mixed average with the first two covariant derivative slots both $T_c$ instead of $D_0$. This is an allowed linear combination with **spacetime** coefficients; it is not two bare time derivatives. Uniformly across the entire closed wall and both time joins,

$$V_c=\frac{m_c A_Z}{2y_0}w''+O(B_c).$$

Here is the corner argument. In the Eulerian frame $\nabla_{T_c}$ on component arrays is $\partial_\tau$ plus slot matrices $O(wm_c)$, whose time derivatives are $O(|w'|m_c)$ since $w,\chi$ are bounded. First derivatives of curvature are bounded. Curvature itself is $O(B_c+|w'|m_c)$ by the connection formula. The differentiated slot matrices times curvature thus cost $O(B_c)$, using $(w')^2\le2\|w''\|_\infty w$ (Taylor's inequality and nonnegativity on the entire time axis). The other products with slot matrices already have a factor $wm_c$. In converting the iterated derivative to the second covariant derivative subtract $\nabla_{\nabla_{T_c}T_c}\mathcal R$. Here $\nabla_{T_c}T_c=-w'\chi D_1+O(wm_c)$, so one must also bound the projected $\nabla_1\mathcal R$. At frozen slots its ordinary part differentiates $C_Z$ in direction 1. Both third derivatives have at least one tangent slot: the $\chi'''\widehat x^{\otimes3}$ term vanishes, and all others are $O(|\chi''|/y_0+m_c/y_0^2)$. This derivative is $O(B_c)$ including connection terms. Thus **no** uncontrolled $w'\chi'''$ or unsuppressed $w'\chi'$ error survives. The remaining bare $\partial_\tau^2 C_Z$ gives the displayed term. This argument does not require taking the spatial limit before the temporal one.

Since $A_Z/(2y_0)\ge1/12$, the simplex inequality gives $V_c\ge |w'|m_c-C_2B_c$ sufficiently near either time edge. On the compact remaining active times $w$ has positive minimum and $w',w''$ are bounded, so the same inequality holds with larger $C_2$ everywhere. Hence a fixed positive multiple of $V_c+(C_2+1)H_c$ can be taken as a smooth scalar $A_c\ge4\|G\|_{\rm op}$, vanishing off the wall and pulse (use an annular cutoff equal to one on the wall). All coefficients are bounded, with the previous scale restoration. Specify the **additional** model choice $\mathcal Q=-A_c D_0^\flat\otimes D_0^\flat$. For any two future time-one causal vectors, the residual's paired value is at least $A_c-2\|G\|_{\rm op}\ge0$, giving DEC, WEC and NEC. Trace reversal of the added dust gives $A_c I_4/2$ in the covariant frame; $\|G-\tfrac12(\operatorname{tr}_g G)\mathsf g\|_{\rm op}\le3\|G\|_{\rm op}$. For SEC choose the multiple to give **$A_c\ge6\|G\|_{\rm op}$** as well. The negative dust itself fails every condition where nonzero. This is an existence argument for an unrestricted algebraic completion, not an optimized cap. The nonzero compact DEC residual **cannot be separately conserved** by §3. Thus this does not supply a physical counterterm, source, residual matter solution, or a cure for the relative derivative failure. In particular do not strengthen v9's necessary bound to a universal impossibility for variable weights.

### P07f.19o · separate spatial-only strengthening proposed by the review lead

I also get the favorable corner sign in this later proposal. It **removes the time dependence of the coefficients** in .19n for this specific profile, without restoring separate conservation. This is an independent analytical check of the lead's candidate, not v9, not part of the .19i proof as circulated, and not a general claim for monotone cutoffs.

Extend $C_Z$ homogeneously to arbitrary spatial tangents. Add to the circle average in $V_Z$ the same contraction with **unnormalized** $Z_c=\widehat x\times n$ in both tangent slots. Denote the sum by $V_o^{\rm sp}$. Freeze all these components when expanding derivatives. Put $j_c=\widehat x\cdot n$, $t_c=n\cdot Z$. This uses only smooth spatial weights, including at $Z_c=0$. For the ordinary second spatial derivative in direction $n$ of $\chi_{ZZ}-t_c\chi_{nZ}$ the fourth radial derivative vanishes because there is a tangent slot. In the fourth derivative of a radial scalar, the coefficient of $\chi'''/y_0$ is the sum over the six choices of one Euclidean pairing with the other two slots projected radially. In $nnZZ$ only the $ZZ$ pairing contributes; in $nnnZ$ the three $nZ$ pairings contribute. Thus the coefficient is $j_c^2(\|Z\|^2-3t_c^2)$, with remainder bounded by a fixed multiple of $|\chi''|+m_c$ on the annulus. The circle average has $\langle t_c^2\rangle=(1-j_c^2)/2$; the extra vector has squared norm $1-j_c^2$ and zero axial projection. The combined coefficient is $j_c^2(1+j_c^2)/2\ge0$, while the undifferentiated angular factor becomes $(3-j_c^2)/2\ge1$.

In $D_0^2 C_Z$ the bare time pair gives the $w''$ term and the double advection gives the only potentially large purely spatial term. The cross derivative costs $O(w|w'|(|\chi''|+m_c))$ and the derivative of the advecting coefficient costs $O((|w'|+w^2m_c)B_c)$ because the first spatial derivative of $C_Z$ retains a tangent slot. For the covariant corrections $\Gamma_0=O(wm_c)$ and $D_0\Gamma_0=O(|w'|m_c+B_c)$; multiplying the latter by curvature costs $O(B_c)$ by $(w')^2\lesssim w$. The derivative-slot term vanishes since $\nabla_{D_0}D_0=0$. Therefore uniformly

$$
V_o^{\rm sp}=\frac{(3-j_c^2)m_c}{4y_0}w''
-\frac{j_c^2(1+j_c^2)}{4y_0} w^3\chi^2\chi'''+O(B_c).
$$

On each sufficiently thin collar $\chi'''<0$ on the active side: twice differentiating the positive edge convolution for $m_c$ gives a positive multiple of $\int_0^{d_c}(d_c-v)\psi_{1/10}(-1/10+v)\,dv$ at **either** edge. The double-advection term is thus nonnegative even in a simultaneous time-edge limit; there is no need to divide by $j_c$ or $\chi$. On the remaining closed subannulus $m_c$ has a positive minimum, so a bounded $\chi'''$ costs only $O(B_c)$ after multiplication by $w^3$. The coefficient of $m_c w''$ is at least $1/6$. The same temporal simplex and compact-remainder argument now gives $V_o^{\rm sp}\ge |w'|m_c-C_3 B_c$ everywhere. Add $(C_3+1)H_c$ and scale up to $A_c\ge6\|G\|_{\rm op}$ as in .19n. Both the direction weights and the patch are spatial only, multiplying frame components, not coordinate components. The same negative-dust model and all-four residual test follow under that **additional choice of all components**. The model is not a covariant counterterm prescription; separate conservation is impossible here. Require a second check before using this later candidate.

## 7. Primary comparisons, including omitted physics checks

I opened the following primary passages, not just abstracts. The comparisons concern the linked versions, not unchecked journal variants or a proof of priority.

* [1] [Crandall–Ishii–Lions §3 p.17, before (3.9)](https://arxiv.org/pdf/math/9207212#page=17): their penalty Hessian is the penalty factor times blocks $I,-I;-I,I$. Set that factor to one and evaluate on $(r\xi,\eta)$. This supplies the quadratic term only; neither viscosity jets nor the matrix inequalities of Theorem 3.2 supply feasible screens.
* [2] [Olum pp.4–6, Condition 1(i–ii), (3)–(8)](https://arxiv.org/pdf/gr-qc/9805003#page=4): spacelike-geodesically generated surfaces, isolated causal pair, genericity on the path; negative Ricci sign in expansion, terminal nonnegative expansion via the endpoint map. Our pulse satisfies the stronger isolation, not just (1). The shear sentence between (3) and (4) is unnecessary here. The pulse violates WEC; not a refutation of the qualitative obstruction.
* [3] [Gao–Wald (2),(9), §2 Theorem 1 p.6](https://arxiv.org/pdf/gr-qc/0007021#page=6), [§3 (16)–(17), Theorem 2 pp.12–13](https://arxiv.org/pdf/gr-qc/0007021#page=12): both use null convergence and null genericity on every null geodesic, both false here. The first adds null completeness and requires **both** endpoints outside a larger compact set, with $q\in J^+(p)\setminus I^+(p)$; *every* causal connection avoids the original compact. The second uses a smooth conformal embedding with timelike boundary, strong causality and compact diamonds in the completion; $q$ is on the relative boundary of the interior-reachable set. Connecting curves then lie on that boundary spacetime. Not a second blanket completeness premise or an estimate on material cuts.
* [4] [Graham–Olum §I Condition 1, §IV.1 Theorem 1, proof and wormhole, §IV.4 final two paragraphs](https://arxiv.org/html/0705.3193v2): conjectural self-consistent **total** achronal ANEC; simply connected, asymptotically flat, globally hyperbolic with genericity for the stated theorem. Ordering is at null infinity; homotopy can miss a bypass. A partial-path integral is not a complete-line integral.
* [5] [Fewster–Kontou end §1; §2.2 (18)–(22)](https://arxiv.org/html/1907.13604v1#S2.SS2): $+---$, $G=-8\pi T$, affine normal critical geodesic from a submanifold to a **fixed** point. (19) has final-minus-initial acceleration; (20) retains only the negative initial shape contraction. (21) uses parallel spacelike vectors of negative norm and weight $1\to0$; (22) traces $n-2$ arms. Do not transplant a Hessian sign or a focal-point criterion across conventions. V9 derives its own action identity with positive transverse kinetic term, both ends moving, and unit weight allowed.
* [6] [Piccione–Tausk §2 p.3 (1), pp.9–10 (11), Theorem 2.7](https://arxiv.org/pdf/math/9905136#page=3): same curvature commutator, $+g(R(K,V)K,W)=-g(R(V,K)K,W)$ and negative initial shape. [Two normal incidences](https://arxiv.org/pdf/math/9905136#page=10) give positive terminal shape; the index decomposition needs terminal tangent coverage by initial-submanifold Jacobi fields and a variation space containing the relevant Jacobi subspace. Not a theorem constructing two admissible moving-cut null families.
* [7] [Santiago–Schuster–Visser (2.1) and following, (2.3),(3.2),(3.19)–(3.22),(4.1)](https://arxiv.org/html/2105.03079v2#S3.E19): smooth bounded flow and derivatives, minus ADM shift, flat slices and unit lapse, $G=8\pi T$. Their normal is $D_0$, their symmetric gradient is $\Theta$. Mixed divergence gives $2G_{01}=\Delta_\perp b_1$; material derivative and antisymmetric terms in (3.22) agree with §3. No line-selection estimate follows from density.
* [8] [Early inventory](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53), [construction](../../logs/041-hourly-findings-posts-38453871.md#L45-L51): broader control route, corrected bindings below. No transfer of general stability, distinct-line or priority claims.
* [9] [Lobo–Visser §II (1)–(2),(4)–(5),(10)–(13),(15)–(16), weak field (50)–(51)](https://arxiv.org/html/gr-qc/0406083v2#S2.E15): moving center tied to speed, axis $z$; multiplying by $8\pi$ recovers our local tests for matching spatial jets and (13) gives the same signed slice cost. Opposite-direction mean cancels the Laplacian; not affine averaging. Weak-field linear signs already occur there. R18v4P4a passes.
* [10] [Le v6 (8), §2.3 (22), Theorem 1, §3.5 (35), Table 8(a,b)](https://arxiv.org/html/2602.18023v6#S3.T8), [Appendix E Corollary 2 (58) and proof](https://arxiv.org/html/2602.18023v6#Thmcorollary2): $G=8\pi T$ effective total, symmetric local matrix criterion, multiplier margin half the time-one minimum because Euclidean square two. Initial unit frequency, finite windows without omitted-tail bounds; projected null directions on coordinate paths need not be tangents. Not our final-unit line. R18v4P4b passes.
* [11,12] [Pulse projection](../../logs/20261228T160002Z.md#which-line-is-selected) and [wall penalties](../../logs/20261229T070002Z.md#two-different-costs-of-approaching-the-wall-limits): analytical precursors, independently derived above, not external verification.
* [13] [Martín–Moruno–Visser §2 (21)–(24), §5 stability conclusion](https://arxiv.org/html/1802.00865v2): contravariant flux $-f_{\rm ax}$; only zero transverse pressures give their stripped core (23). Small perturbation stability of Type IV is algebraic.
* [14] [Rodal §3 (8),(11)–(12), §4.1.2 “Structural stability”, §4.2.1 axial cut, Fig.6(a,c) captions](https://arxiv.org/html/2512.18008v1): minus-flow metric; numerical axial Type IV statement, not a proof on this compact wall. Flat regions exclude all-radii transfer. The proposed conjugate-orthogonality instability does not apply to real symmetric perturbations. I did not reproduce the numerical plots.
* [15] [Bobrick–Martire (3), Appendix A.3 (27)–(29) and solution](https://arxiv.org/html/2102.06824#A1.SS3): same radial energy, but decay at infinity gives $\min(r_0/r,1)$, not smooth matching at finite radii or an affine constraint.
* [16] [Minguzzi §3 Theorem 1 and (6), p.4](https://arxiv.org/pdf/1406.5915#page=4): conserved stress and DEC, relatively compact region swept by timelike segments between locally achronal surfaces. The separate whole-slice proof uses compact tensor support instead.
* [17,18] The dated internal records in §1 supply comparisons and credits, not additional formal results. I do not infer priority from them or from the external comparisons.

## 8. Provenance, dispositions and holds

**R18v8E1 corrected; R18v5E5 partial.** I matched the archived 12 December 05:52:43 UTC lookup SHA-256 `2b2d309cdba1f5b9bdade3eccd7d9277b4bbb87fbb77af3cb684fc8e8afd5627`, sender/task labels and both completion-body digests against the original outgoing bodies. JointEnergy **236/1094** 05:49:43 (`9ebd371c…`), then TimeTransfer **235/1099** 05:50:03 (`e8a0b6b0…`); the separate revised-note and note hashes are `e737f68c…` and `48ee7fa4…`. The construction record and v8 had them reversed; v9 [8] correctly marks this. CheckRoutes 237 at 05:53:28 matches the body-only digest `45c47aef…`, not authentication of 1127 or a standalone blind audit. Original attachments and earliest priority remain unverified. Do not assign the geometry to the later formalizer or handoff checker.

**R1,S10.4,S12b partial.** Existing read-only status for `achronal-endpoint-deficit`: intact [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/9ae7cdae7fb7471a3133e78ca2d929cd4016fc45/research/proofs/achronal-endpoint-deficit/Challenge.lean) `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617`; submitted [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/9ae7cdae7fb7471a3133e78ca2d929cd4016fc45/research/proofs/achronal-endpoint-deficit/src/Main.lean) `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61`. Lines 1–46 identical: real triples, truncation and scaled displacement 7–12, full projected support 16–18, local feasibility but global first derivatives, acceleration at zero, two-sided closed-interval flux derivative and continuous integrand 22–43, both endpoint orthogonalities 45–46. Challenge 51–65 equals Main 106–120: all-tilt aligned interior maximizers in existence premise, every supplied common-interval pair in conclusion. Placeholder at Challenge 66. Main 48–101 uses local maximality, reverse triangle and FTC; 121–174 selects, excludes external competitors and sums. Only the weak product bound; strict sign arithmetic. No metric, construction, moments, energy or supplement certified.

Creation 12 Dec 2026 UTC 05:56:51 → proved attempt 186 06:00:47, no errors/sorries → [receipt 149](../proofs/achronal-endpoint-deficit/receipts.json) `2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e`, 06:00:52–06:01:52 plain accepted exit 0, reported nanoda and lean-default, run-file config and matched sidecar. The recorded Interacting report at 06:01:38 preceded completion; FreshVerify at 06:02:30 followed it. [Comparator](../proofs/achronal-endpoint-deficit/comparator.json) targets `Arrival.advance` only, permits `propext`, `Classical.choice`, `Quot.sound`, enables nanoda. All seven input digests agree including Mathlib-only Statements. Lean `v4.35.0`; [manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) `51a793214f201a59cf2253999aea110893803cf07ecb52b2272995a536cafc25` resolves Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matching Lake request, [tag](https://api.github.com/repos/leanprover-community/mathlib4/commits/v4.35.0) and export HEAD notwithstanding the historical input-revision warning. I obtained package configuration bytes there and at plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`.

I compared public committer timestamps and raw manuscript digest prefixes at the [§6 revision links](endpoint-deficit.md#6-formal-scope-and-provenance). December UTC: 12 06:17:31 v1 `a7f5001c` → 08:25:07 same → 09:11:40 [joint backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit) → 11:11:33 `2241023` still v1 → 19:14:16 v2 `8dc0118a` (no matching review pair, historical HOLD-EXCLUDE) → 13 06:19:18 v3 `cdbfa91a` → 28 16:28:42 v4 `4727c47b` → 29 07:23:17 v5 `8e0acb88` → 30 03:22:54 v6 `68517157` → 18:21:54 v7 `83f004d5` → 31 09:46:33 v8 `23c1720c` → current local v9. The two exact public proof paths returned 404 at the first two snapshots. All nine public files matched v8 at backfill, `2241023` and v3–v7. This is not authenticated challenge-first history. Historical imports, original logs and checker builds remain internal-only or unavailable; the run is not independently replayable from this extract. No new proof job, clean replay or paranoid run. Require an independent clean pinned replay.

**Remaining requests.** R18P2/P07f-P2,v6M3,P2,S10e/.8: distinct regimes, notation and numbered comparisons now adequate in scope including [8]. R7/S10a/.2 and R9/S10c/.3/.10: separate this helper from FRW, stationary P05, propulsion and reproducibility claims. R10–17,R19 and S01a–c,S02a–d,S03a–e,S04a–d,S05a–d,S08a–e are other reductions, not resolved here. S11a,b and their subitems/S10.9: no anomaly, metric-gravity, reduction-of-order or closed-slice law imported; those original-source checks remain unchecked here. R18v8P1: physics gaps in [1],[3],[5],[6], .14i bisection and uniform .19i patching addressed above; no retroactive change to reports 14–15. **S12a** physics role only; require independent correctness on this digest and recheck changed evidence. **R8,S12c,S10.5 HOLD:** require a human specialist in QFT on curved spacetime before submission, including the law, renormalization, state, conservation and scale limits. No blanket sign-off.

## 9. Attached independent calculation

Original isolated JavaScript evaluation. Replay the following blocks in order with `bun -` (stdin, no packages or project files). The first transforms to a constant-velocity translated coordinate frame with $b_1=0$ at the event, so the metric is $\eta$ there, $H_{0i}=Y_i$ in the code. Its first and second coordinate jets come from $g_{01}=-b_1,g_{00}=-1+b_1^2$. `R(i,j,k,l)` is output $i$ of $\mathcal R(D_k,D_l)D_j$ at the event. The expressions are linear in the ten second jets and homogeneous quadratic in four first jets; diagonal and pair polarization span these coefficients exactly in small dyadic arithmetic. The flat translated control is the spatially constant subcase. This is a tensor check, **not Lean**.

```js
{
const I=[0,1,2,3], S=I.slice(1), sum=f=>I.reduce((s,i)=>s+f(i),0);
const eta=i=>i?1:-1, n=i=>+(i===1), del=(i,j)=>+(i===j);
let cases=0, bad=0;
function check(d,H){
  const L=(i,j)=>-del(i,0)*n(j)-del(j,0)*n(i);
  const dg=(i,j,k)=>L(i,j)*d[k];
  const dd=(i,j,k,l)=>L(i,j)*H[k][l]+2*del(i,0)*del(j,0)*d[k]*d[l];
  const C=(i,j,k)=>eta(i)*(dg(i,j,k)+dg(i,k,j)-dg(j,k,i))/2;
  const DC=(i,j,k,l)=>eta(i)*((dd(i,j,k,l)+dd(i,k,j,l)-dd(j,k,i,l))/2-sum(p=>dg(i,p,l)*C(p,j,k)));
  function R(i,j,k,l){return DC(i,l,j,k)-DC(i,k,j,l)+sum(p=>C(i,k,p)*C(p,l,j)-C(i,l,p)*C(p,k,j))}
  const Ric=(i,j)=>sum(p=>R(p,i,p,j)), sc=sum(i=>eta(i)*Ric(i,i));
  const G=(i,j)=>Ric(i,j)-eta(i)*del(i,j)*sc/2;
  const a2=sum(i=>d[i]**2)-d[0]**2,tr=sum(i=>H[i][i])-H[0][0];
  bad+=+(4*G(0,0)!==d[1]**2-a2);
  for(const i of S){
    bad+=+(2*G(0,i)!==n(i)*tr-H[1][i]);
    for(const j of S){
      let F=k=>H[0][k]+d[1]*d[k];
      bad+=+(4*G(i,j)!==2*(n(i)*F(j)+n(j)*F(i)+d[i]*d[j]-a2*n(i)*n(j))-del(i,j)*(4*H[0][1]+3*d[1]**2+a2));
      for(const k of S)bad+=+(2*R(0,k,i,j)!==n(j)*H[i][k]-n(i)*H[j][k]);
    }
  }
  cases++;
}
for(const i of I)for(const j of I)if(i<=j){
  check(I.map(k=>del(i,k)+del(j,k)),I.map(()=>I.map(()=>0)));
  check(I.map(()=>0),I.map(k=>I.map(l=>+(Math.min(k,l)===i&&Math.max(k,l)===j))));
}
console.log(cases,bad);
}
```

Integer columns: depth, terminal ratio endpoint, denominator of $q_c$ (1 or 3), floors of $10^{12}$ times the witness expression and $10^{12}$ times its budget in units $10^{20}$, strict test against 55. For denominator 3 only the lower comparison is evaluated. Larger moment means smaller expression.

```js
{
const D=749568n*4672n*3520n;
for(const N of [2,3,8,128])for(const tail of [0n,1n]){
 let a=tail,b=1n;
 for(let j=BigInt(N-1);j>=0n;j--)[a,b]=[(2n*j+1n)*b,(4n*j+8n)*b-(2n*j+5n)*a];
 for(const [s,t] of [[1n,1n],[2n,3n]]){
  if(t===3n&&(N!==8||tail!==1n))continue;
  const h=s*s*b+a*t*t,q=96n*b*t**3n;
  const m=32n*b*t**3n-12n*h*t+3n*(s**3n*b+3n*s*a*t*t);
  const p=-24n*s*b*t*t+9n*h*t,z=25n*t-s;
  const num=(400n*m*m-200n*p*q)*z+200n*m*t*q,den=q*q*z;
  console.log(N,Number(tail),Number(t),String(num*10n**12n/den),String(num*10n**24n/(den*D)),num>55n*den);
 }
}
}
```

Double-precision bisection for §5: outer then inner $\theta,\mu,$ relaxed value, plus the three outer alternatives in order. Assumed $J_0$ is illustrative.

```js
{
const u=1/12,r=1+u,J=14.226877, {sqrt,atan,atanh}=Math;
for(const outer of [true,false]){
 function pair(t){
  const m=outer?23/24:23/26,c=outer?r:3,a=outer?1-t:r+t;
  const l=sqrt(t),h=sqrt(t+u),f=outer?atan:atanh;
  const z=(f(h/sqrt(a))-f(l/sqrt(a)))/sqrt(a);
  const q=outer?h/r-l:h-l/r;
  return [m*l+c*(outer?z-q:q-z)/2,m/l+c*(z+q)/(2*a)];
 }
 const err=t=>{const [a,b]=pair(t);return a*b-J/6};
 let l=1e-10,h=0.5;
 if(!(err(l)>0&&err(h)<0))throw Error('bracket');
 for(let i=0;i<54;i++){const t=(l+h)/2;if(err(t)>0)l=t;else h=t}
 const t=(l+h)/2,A=pair(t)[0],mu=J*sqrt(t)/A;
 const row=[t,mu,2*(A*A/J-t/6)];
 if(outer)row.push(t/240,u*mu/9600,11/(84*(5184*J/mu+36/t)));
 console.log(row.map(x=>x.toPrecision(10)).join(' '));
}
}
```

Observed outputs in order:

```text
20 0
2 0 1 52511466906721 4259882451203 false
2 1 1 51222222222222 4155295184263 false
3 0 1 52352735889011 4247005730810 false
3 1 1 51949690990812 4214309560049 false
8 0 1 52265364498446 4239917910276 false
8 1 1 52259257417581 4239422486169 false
8 1 3 55033620361889 4464486852410 true
128 0 1 52263521910147 4239768434171 false
128 1 1 52263521910147 4239768434171 false
0.00002725579970 5.759114360 0.00001429702633 1.135658321e-7 0.00004999231215 9.819273522e-8
0.0001638613473 5.365025549 0.0001073636948
```
