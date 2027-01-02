<!-- review: physics b8af4d0b5aba466195544c42e30e6b2add7b0bd6f0db9bac2f9f9573b119f2de -->
# P07f · Independent physical-relevance review 21 · v11

**Agent verdict: retain the internal endpoint lemma and the specified analytical example. HOLD submission, matter realization and replay claims.** This is not peer review. No defect found in the v11 physical conclusions at their stated scope. I find a convention issue in a separate journal calculation, not in the paper. I would reject inferring global residual NEC, a field count or an allowed signal from any of the deficit bounds.

**Abstract.** The sharp Euclidean product is $-1/8$ at $\delta/R=1/2$. For (6) on all of $\mathbb R^4$, $T=\delta=1$, $R=6$, $M=2$, $r=13/12$, the final-unit complete achronal line has $-1/12<L_0\mathcal I<-1/18$. At $L_0=10^{16}\ell_P$ the simultaneous Eulerian Planck jet caps are $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$, not a pointwise relative estimate. My coordinate-tensor calculation confirms the necessary expanded coefficient sum $>4.018196763357\cdot10^{30}$ on axis 2 at radius $12L_0/5$. The launch proof excludes every finite constant list and the stated power-rate class at every fixed finite dilation. **Separately**, the diagonal at the same radius needs $>7.88546988\cdot10^{30}$. Smooth weights of order $s^4$ in elapsed time can even give all four residual inequalities if allowed to assign a nonconserved tensor. This does not produce matter. These supplements are neither v11 claims nor Lean results.

## 1. Evidence and notation

I get SHA-256 **b8af4d0b5aba466195544c42e30e6b2add7b0bd6f0db9bac2f9f9573b119f2de** for [v11](endpoint-deficit.md). I compared the public predecessor v10 **6c8dd7b9c99dcff1e4e072232cef0345f22c7a9a63a68ae80968ffeb63bb0bb0** and its actual two agent reports. Neither report covers v11. Equations and references [1]–[24] below use the manuscript numbering. My review uses one key, with lengths in cut units unless restored explicitly.

| Symbol | Meaning |
|---|---|
| $L,L_0,\ell_P,r,\Delta$ | Selected norm, cut unit, Planck length, tilt, tilt excess $r-1$ |
| $D_0,D_i,n,N_\pm,K,\alpha,\ell$ | Eulerian normal, spatial frame, axis 1, $D_0\pm D_1$, affine tangent, time speed, affine cut length |
| $\mathcal P,\mathcal I,G,\mathcal Q,\mathcal D,\mathcal T$ | Affine Ricci contraction, its line integral, Einstein tensor, geometric model, residual, required total stress |
| $b,w,\chi,y,H,m,d,Y$ | Scalar flow, pulse, cutoff, radius, radial unit vector, $-\chi'$, distance inside wall to nearer edge, $d^{-2}$ |
| $\mathsf T^{[j]},F,D,B_{\rm loc},\ell_B$ | Output-last curvature with $j$ prepended covariant derivatives, negative scaled forward Einstein contraction, largest scaled allowed monomial, coefficient cap, diagnostic aggregate length |
| $x,u,v,m_1,m_{\rm pk}$ | Inward kernel argument, unit mollifier second and fourth moments, smoothed density, central value |
| $s,T_c,a_t,a_x,\sigma,\lambda_0$ | Time from onset (distance to shutoff for reverse test), coordinate time vector, two edge constants, smooth collar sign selector, positive multiplier |
| $C_{ij},Z,U,V,E_i,S_d$ | Mixed curvature entries, frozen unit spatial tangent, radial and temporal tangent averages, rescaled electric entries, dust amplitude |
| $A,B$ | Output-last slots $20;2010$ and $22;2020$ of $\mathsf T^{[2]}$ |
| $W,J,P,X,\mathcal C$ | Pulse cap, wall cost, speed loss, reciprocal radius, cutoff in reciprocal radius |

| Request or evidence revision | SHA-256 |
|---|---|
| [002-six-draft-review.md](../../logs/002-six-draft-review.md) | `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b` |
| [003-review-requests.md](../../logs/003-review-requests.md) | `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc` |
| [049-review-endpoint-deficit.md](../../logs/049-review-endpoint-deficit.md) | `b1d276cde115ff9f73b5032329bc8c202a786f498f798d70a0a1a2b3b1c8f5f7` |
| [endpoint-deficit.review18.md](endpoint-deficit.review18.md) | `271bef8a1f89f7163bb95351bdd10845ca70743e6fa8da244a4b7a89e126416b` |
| [endpoint-deficit.review19.md](endpoint-deficit.review19.md) | `86d68c89bb3fa7a04466857c3a32f2c818fa6f1f09c3541434ad768df0465f6e` |
| [20270101T160003Z.md](../../logs/20270101T160003Z.md) | `94ab71e0541ba8b9fd4dfe3fb3a5dc249c4035b9ef08fa5012543eddcffcc7c7` |
| [20270101T170003Z.md](../../logs/20270101T170003Z.md) | `d5fc92bbbf6adabc1da3c237d96fc3917c433f489801e1ea164516537b707e54` |
| [20270101T180003Z.md](../../logs/20270101T180003Z.md) | `cd16cf82402173528d0eb6a4f3ef39eab0e0add2ec1500e8fa9a2a889ae0b465` |
| [20270101T190003Z.md](../../logs/20270101T190003Z.md) | `aa85e241da359479c8bcc11a83628db9e20241ddbd8d4f1f8befd6654687b1c5` |
| [20270101T200003Z.md](../../logs/20270101T200003Z.md) | `20ce28d3d3996c8cc0f91ad23d9e252f239732168a39dccf1eb87de7a09aa5d8` |
| [20270101T210003Z.md](../../logs/20270101T210003Z.md) | `b1ded23d146d90b6ad36dd28908b0892b296569f03650bad1544a4d77650e0a1` |
| [20270101T220003Z.md](../../logs/20270101T220003Z.md) | `96589e6e95c7465cb7e12feb9ff83177b15f7387c2db6a723d2d9aae31db6b30` |

For the separate [2 January journal](../../logs/20270102T070003Z.md), lines 1–31 (first 5881 bytes) hash to 6ee1ebd97fc702722514257f02d9810857571ad4d32f66eb40a1ae19a4539db6; later lines 112–148 including final LF to 10b77c342489b2142d87c7377d53cfc783f58ef92b604a33a951a6becb683e82. I kept these independent of the manuscript verdict. SHA-256 prefixes of the earlier local reports 1–17, in order: b548110d, 184693d1, 9b030a90, d7fe9ccc, ef10f134, 59cf82ad, c1fad151, 9401db96, 68c65e06, a928ef83, b00738e7, 29eb259c, 110963c2, 82ddcbb2, 86df3938, fd2beafb, 2fa36206. Earlier objections are tests, not approvals.

## 2. What follows from the application

**R18a, b, b.1, c, d, d.1 — pass.** The [first report](endpoint-deficit.review.md) correctly distinguishes a tie at three, needing interior screens, from no interior winner above three. The quartic family has both velocities the same unit vector because the two velocity factors add to one. At $q=5/4$ the sum is $-1/(8C)$ for size $C$, hence product $-1/8$, versus $-9/8$ for the translated ball. There is no uniform integral gap. At tilt coefficient $3/4$ a winning boundary forces an interior witness tie; above it the small ball can lose outright. At $5/8$ the offset ball with offset $15/8$, radius $1/16$ and displacement $23/16$ wins $523/256>517/256$ but misses the half-margin.

Here $T$ is the free span, $R$ the start cutoff, $\delta$ the extra span and $M$ the drift cap. At the selected scale the origin value minus $(r-1)R$ beats the escape cap. Every projected dominator is therefore inside, and its two improvements must vanish by the positive weighted sum. The squared-distance Hessian costs $(r-1)^2+r\|\eta-\xi\|^2$ at unit speeds, even with identical velocities. Summing a repeated arm is legal but does not produce a Ricci trace. Continuity forces a negative value somewhere; endpoint-zero primitive changes redistribute the integrand, and lengthening a constant-flux-derivative example permits small amplitude and zero higher derivatives together. In the translated flat control only $\Gamma^i_{\tau\tau}=-H_{\rm flat}''n^i$ survives the inertial coordinate change for translation $H_{\rm flat}n$. Curvature and jets vanish. The actual frequencies are $1,1$; full competition gives $5/2>9/4$ while projection support survives. The displacement cap fails even arbitrarily far out.

**R18P1 / P07f-P1, R18P1.1–3 — pass for (6).** The lapse-one cone gives exactly the measurable control ball. The integrated drift-subtracted bound persists in uniform limits; bounded starts and speed at most three give compact truncation. Any subarc travels at most two, so starts at six remain beyond the wall. The origin witness stays in the flat core and does not incur the deficit. At *any* interior maximizer the free initial variation in both signs gives adjoint $re$ from terminal $e$, hence terminal longitudinal projection $r$ for unit longitudinal input. The adjoint never vanishes and its unit direction uniquely maximizes the linear control objective almost everywhere. The smooth representative solves (8); differentiating the time momentum cancels the explicit time derivative of the flow.

Taking out the null component preserves the transported Gram matrix. Differentiating the adjoint pairing gives control tangency. Normalizing these control variations produces actual two-sided null families with the **same** weight and time map. The zero-action second variation has final minus initial boundary term with weights $1,r$ and kinetic minus tidal integrand. Only the two transverse terms survive in the null trace. General weights use the pre-unit Hessian, not the formal theorem. For weight one $L\le5/2$ gives $-2(1/12)^2/(5/2)=-1/180$. A positive affine rescaling multiplies the integral by one power of the scale; initial-unit would divide by $r$.

**R18v5C1/E1/P1, v6M1; R4, R6, S10d/.7 — pass.** The negative fixed projection cannot attain the upper drift envelope; attainment changes to $n$ in the joint problem. A bounded divided-difference integrating factor propagates strict loss. Depth two has unit gain with zero derivative; from four onward gain vanishes. Comparison with six puts each interior winner strictly between two and four with positive gain; the transition lies in $(1/4,1/2)$ by comparing the gain divided by six minus depth at both ends and differentiating at two. Equality requires forward control and constant offset; stationarity gives $\int\beta=\log r>0$, excluding any offset on an open drop. Thus even the full planes isolate this pair, not necessarily a unique optimizing depth. The speed loss $\alpha\beta\,d\tau$ has mass $\Delta$ on $2<y<3$, giving (13), with $\mathcal P\le0$ through the strip and zero tails. Axial rotations make the optical tidal matrix scalar; a unit, zero-slope normal Jacobi scale stays convex until any first future zero, excluding it. The selected path is generic by a nonzero transverse component (contract [3] (9) with a complementary null vector twice), with zero shear. Exterior null lines disprove all-line genericity.

A timelike bypass anywhere allows slower pieces on both outer flat tails. Openness preserves the middle timelike connection under small endpoint perturbations; the two cut crossings improve strictly, contrary to support against *all* arcs. The slab alone truncates the line and extends. Restoring both tails makes it affinely complete; removing the wall or the switch changes the problem. Finite coordinate-time limits give spatial limits and causal continuation, hence Cauchy slices on the full chart. For **all** geodesics, including spacelike ones, the normalized momentum square divided by $\alpha^2$ is at most two on each $|\alpha|>1$ excursion. Thus log-speed variation costs at most $10\int w$ starting at the datum or a unit crossing; bounded velocities prevent finite-affine blowup. The full translated flat chart is globally inertial after translation. In both full cases a short convex-neighborhood geodesic to a proposed boundary would remain in the open image by completeness and uniqueness. This excludes proper connected smooth same-dimensional extensions, not every weaker notion. No round-sphere or antipodal inference is involved.

## 3. Stress, energy conditions and joint scales

**R18v4C2/P4a/P4b, v6P1.** In signature $-+++$ the plus-sign ADM shift is minus the flow. The bracket $[D_0,D_i]=-b_iD_1$ gives $\nabla_iD_j=\Theta_{ij}D_0$, $\nabla_iD_0=\sum_j\Theta_{ij}D_j$ with $2\Theta_{ij}=b_i n_j+b_j n_i$. Torsion gives $\nabla_0D_i=\nabla_iD_0-b_iD_1$. Thus both axial accelerations have time component $+b_1$ and spatial components $\pm\nabla b$; reversing the old longitudinal minus sign was necessary. Summing the spatial sectional determinants gives $4G_{00}=-|\nabla_\perp b|^2$; Codazzi gives $2G_{01}=\Delta_\perp b$. In [7] (3.22) the material terms cancel in $G_{11}=3G_{00}$, not in the transverse pressure. This yields (12). The attachment independently computes the tensor through two derivatives from the **coordinate metric**, with no frame curvature identity as input.

**R2, R3, S10.1/b/.6; R18v4C1/P1/P2/E1.** One distributional derivative per box costs the inverse half-width, through four orders. The radial projector over radius and its derivatives give the component caps $1,1/y,3/y^2,15/y^3$, so Cartesian derivatives fit the $32^j$ scaling. Product cost is $2^j$ at output order. The curvature bound is $2(1600)96+48(96)^2=749568$; rank/order pairs $(4,1),(5,0)$ cost 4672 and 3520, not a common $5440<5000$. Thus the three absolute bounds in the abstract hold **together** in this fixed frame, with temporal/spatial smoothing half-widths $3.125\cdot10^{14},10^{15}$ in Planck lengths. The sectional witness of magnitude $L_0^{-2}$ is Planckian at $L_0=\ell_P$ and gives global-sup derivative ratios in Planck units at most $5\cdot10^{-7},2.5\cdot10^{-19}$ at the stated dilation. This is neither small flow (peak two) nor uniform over boosts or a narrowing sequence.

Integrating nearest-end Taylor envelopes gives factors $\ell,\ell^2/4,\ell^3/24$; (13) and $\ell\le L_0$ force strict affine sup floors $1/(18L_0^2),2/(9L_0^3),4/(3L_0^4)$. Any finite pointwise $|\mathcal P''|\le C_*|\mathcal P|$ would propagate the zero data in steps of length less than $\sqrt{2/C_*}$ (trivial for $C_*=0$), by two integrations. Excluding zeros does not help by continuity. The flat example passes the absolute tests and the zero inequality but has undefined ratios of zero suprema and no escape. No example here gives global residual NEC **and** a negative line integral under that relative test.

**R18P1.4/M4.1/v3P1/v4P3.** With $c_{\rm light}=\hbar=1$, $G_N=\ell_P^2$, constant $\kappa=8\pi\ell_P^2$, the minimum $\kappa/(8\pi\ell_P^2)=1$ is stipulated. At $\Lambda=0$ the benchmark has zero real scalars, zero spinors counted as Weyl or Dirac, zero vectors under either counting, no independent state and zero finite curvature coefficients. Right-side stress enters $\mathcal Q$ with **plus** $8\pi\ell_P^2$, left counterterms moved right reverse sign. Both $\mathcal Q$ and the **residual** $G-\mathcal Q$ have dimension length$^{-2}$. The required transverse density witness is $-10^{-32}\ell_P^{-4}/(8\pi)$, with attained minimum $100m_{\rm pk}^2$ times that signed value. The complete stress integral lies in $(-1/(96\pi\ell_P^2 L_0),-1/(144\pi\ell_P^2 L_0))$, dimension length$^{-3}$. This does not make the zero model a vacuum solution.

Positive weights $3,1$ change masses $-1,2$ from positive to negative in sum; a negative average alone does not transfer. Here pointwise nonpositivity gives the stated sandwich between $\mathcal I/\kappa_{\min}$ and $\mathcal I/\kappa_{\max}$ under a continuous positive line law, without a universal numerical minimum. With a separately conserved full stress and time-only varying coupling, Bianchi would demand a zero Eulerian row wherever the coupling changes. The flat exterior forces $\Lambda=0$ on such a slice and the active wall contradicts (11).

**R18v5P2/E3, v6E1, v7P4/E3/P2.** On an active axial drop the covariant flux $f_{\rm ax}<0$ gives mixed eigenvalues $\pm i f_{\rm ax}$. Adding a metric term or positive rescaling preserves nonreality. Boosted energy has no lower bound. A single perfect fluid is impossible. The isolated pair persists locally and conjugate orthogonality follows from Lorentz self-adjointness; this is not dynamical stability. Eliminating the real candidate eigenvalue in (14) leaves squared cost $f_{\rm ax}^2 z_*+p_\perp^2 z_*(1-z_*)$. A scaled symmetric reflection realizes each directional cost; concavity gives the endpoint infimum, only a null limit if $p_\perp^2<2f_{\rm ax}^2$. For $0<\chi<1/2$ and strict slope the fixed incoming position is timelike on the full chart. The convective term inside $D_0 b_1$ is $+w^2\chi\chi''$; the bounded contribution in the ratio cannot prevent the log derivative from forcing both regimes. At pure flux the axial diagonal repair gives null dust. The isotropic repair has a nonnegative trace-reversed timelike test but fails DEC already on paired nulls of axial cosine $1/2$ and opposite transverse components.

For a smooth separately conserved spacetime-compact symmetric residual, the geodesic normal and unit volume determinant give the negative spatial work term in §4.5. Paired causal inequalities bound every spatial component by the density under DEC. Grönwall from the inactive past forces zero slice energy, then zero density and causal flux, hence the zero tensor. This is not an NEC theorem.

| Object (global except designated events) | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar relations and flux | undefined | undefined | undefined | undefined |
| Flat $G$, vacuum total and zero-model residual; either zero model | saturated | saturated | saturated | saturated |
| Left $\Lambda g$ or positive multiple | saturated | iff $\Lambda\le0$ | iff $\Lambda\le0$ | iff $\Lambda\ge0$ |
| Pulse $G$, $G+\Lambda g$, prescribed total, zero-model residual | fails | fails | fails | fails |
| Residual at excluded event cap, with launch hypotheses, or separate little-oh test below | fails | fails | fails | fails |
| Model if residual passes a negative witness; direct assignment or .19al $\mathcal Q=G$ on pulse | fails | fails | fails | fails |
| Residual in that equality or .19al | saturated | saturated | saturated | saturated |
| Unspecified model, unrestricted residual, one repaired component alone, stress without law | unknown | unknown | unknown | unknown |
| Pure flux only: axial corrected result | holds | holds | holds | holds |
| Pure flux only: isotropic corrected result | holds | holds | fails | holds |
| Separate artificial dust completion: residual / model | holds / fails | holds / fails | holds / fails | holds / fails |

A strict negative null value contradicts WEC and SEC by limits and DEC via WEC. A failed global condition is not negativity everywhere.

## 4. Two different local questions

**R18v5E4, v7C1/P1/E1/E2, v8C1/C2/E4, v9E1, S01d — pass.** Residual NEC implies $\mathcal Q_{++}\le G_{++}$ in the chosen direction. Here $++$ always means two $N_+$ slots. The support duration $26/32$, $\int\beta=\log r$ and strict wall radius $<3$ at a positive maximum give the weaker $5.32\cdot10^{17}$ exclusion using $N_+$, not $K$. The all-time monomial factor $749568\cdot4672\cdot3520=12326975569920$ exceeds $749568^2$.

For the forward contraction the dependence on squared latitude is affine and on pulse height concave. The minimum is among zero, peak pole and peak equator at each radius. Four-box inclusion–exclusion gives the central cubic; strict positive covariance on $[0,1]$ of two decreasing densities gives $m_{\rm pk}>115/384$. Symmetric box averaging preserves even decrease. Hence the central equator $400m_{\rm pk}^2+8m_{\rm pk}$ beats the polar ceiling $20m_{\rm pk}$, yet $F$ improves just inward because $\chi'''\ge0$ and $\chi'<0$ at the center. The oblique gain $h_{\rm s}^2/A_{\rm s}^2=4/25$ on axis needs a different expansion cap. At the central sphere and peak, the material gradient derivative equals the spatial Hessian applied to $n$. Inserting it into [7] gives the stated Gram remainder. The bounds on $\gamma^2$ and $2(1-\omega_n)\gamma\omega_r$ leave $(A_{\rm s}^2-7h_{\rm s}/2)\omega_r^2$ with strictly positive coefficient; equality requires $\omega_r=0$ then $\omega_n=1$, hence equator. This is not global over the wall and sky.

**R18v9E2 — separate .19m.** In the [1 January calculation](../../logs/20270101T010003Z.md) 2c16994128d8, reflection favors $x>0$. For $F/200=2m_1^2-m_1'+m_1/(25-x)$, primes here in $x$, the positive terms of the second derivative on $[0,1]$ are at most $4(m_1')^2+2/(3\cdot24^3)$. On the first half $|m_1'|\le1/8$, $-96m_1''>11.4$ by the second moment; thereafter $|m_1'|<15/96$, $-m_1''\ge1/16$, $m_1'''\ge3/32$. With $m_1>7/30$ both imply strict concavity. On $[1,3/2]$ the next cubic makes $m_1''$ increasing from $-1/16$; convex $m_1'$ is below $-.13$ at both ends and $m_1>1/8$, sufficient for negative first derivative of $F$. At $3/2$ the truncated correction to $96m_1''$ costs at most $24/16$ against three by central concentration; it stays convex in density through two. Up to $7/3$ use $96m_1''\ge18-6x$, thereafter the arguments are at least $4/3$ on convex pieces. Thus $-m_1'\ge m_1/(5-x)$ keeps $F$ decreasing. Only one maximum in radius for this direction; 2.43424718 is a diagnostic, not its proved location.

**R18v10E2–5 — pass, with the following independent checks.** Integrating the derivative of $t^{2j+1}(1-t^2)^2\psi_1(t)$ gives the ratio recurrence. Its increasing maps have denominator $\ge2j+3$. At $x=2/3$ the signed cube underestimates the absolute cube, and the ordinary square overestimates the signed square; the reflected second derivative is $+100m_1'$. Using $u<5914609/37366817$ gives the stated $F>55.03362$ and earlier $>4.46448\cdot10^{20}$ exclusion. For the ratio comparison one can bound $(t-2/3)_+$ by $t_+^2/3$ on the unit support since $(t-1)(t-2)\ge0$ there. Thus $b_{222}>230$ while $5.5<-b_2<5.6$; the signed $B$ is below $-1600$, even though the deficit is larger than at $12/5$.

- **.19t–u:** on the open peak the radial bounds follow from the spline suprema $1/3,1/6,1/4,3/16$ and $|b'''|\le250$ at the off-knot point by $\mathbb E|2/3-V_\psi|\ge2/3$. The binomial product-rule bounds $2d_b*g_b^++12g_b*g_b$, followed by one derivative and 16 then 20 connection terms, give $748,9680,183200$ then $103136,1997040$ and $18433120$ for coefficient bounds $d_b=(2,7,40)$, gradient bounds $g_b=(7,40,600,6000)$; $+$ drops order zero. At axis 2 only one gradient output survives a fixed derivative multi-index by parity. The factors become $3,4,5$ instead of $12,16,20$, giving $249,2654,37998$ then $10953,183751$ and $658981.5$ with $d_b=(3/2,7,34)$, $g_b=(7,34,250,3750)$.
- **.19w–y:** the independent formal-letter pass below gets 9581, then $15775/2$ after collection, then $29200/9$ to the displayed rounding with signs. The raw unsigned method even pays for cancelling Koszul terms. Both derivative slots matter. In the signed pass $b^{(4)}=3750\mathbb E\operatorname{sgn}(2/3-V_\psi)$ and evenness plus $u<.16$ gives the lower bound 2400. These are intermediate majorants, not extrema. The tighter direct coordinate enclosure at $73/30$ gives $55.053368865<F<55.053368874$ and $0.02769302006<F/D<0.02769302016$.
- **.19z, manuscript test:** at $x=1$ integrating the cubic uses the constant $1/2$ and $v=(8u-1)/5$. The radial derivative chain multiplies by $-10$ each time and gives 125, 3750 at orders three and four. No point mass occurs through this order. My coordinate Taylor calculation uses $g_{00}=b^2-1$, $g_{01}=-b$, $g^{00}=-1$, $g^{01}=-b$, $g^{11}=1-b^2$. All time **coordinate** derivatives vanish here. I lower the output, differentiate covariantly twice, and only then project all slots. This avoids mistaking a stationary profile for zero Eulerian derivative. I find $A\in[1300.67104694174,1300.67104694175]$ with eight copies, whereas $02;2010$ is about $1179.248487$. The next class and every curvature product are below 1180. Independent Ricci trace gives $52.26352191014\le F\le52.26352191015$, $0.040181967633580\le F/D\le0.040181967633581$. Depth 96 already brackets the asserted moment; my final pass uses 128. The formal-letter calculation recovers both polynomial representatives and the different $22;2120$ entry.

The triangle inequality now requires $B_{\rm loc}\ge\sum|c_\iota|\ge (L_0/\ell_P)^2F/D$ after **all** expansions including both null slots. One free signed maximizing component could attain the scalar cancellation at that point, not a whole prescribed list or physical source. The required physical total there is $-F\,10^{-32}\ell_P^{-4}/(8\pi)$. **Scale diagnostic, not a field identification:** even taking $\ell_B=\ell_P\sqrt{\sum |c_\iota|}$ just at this point, $\ell_B>0.2004L_0$ exceeds both smoothing widths. The local component maxima in units $\ell_B^{2+j}$ for $j=0,1,2$ then exceed respectively $0.663,2.13,2.09$ (use $0.04018$ and the first axis row of the run). Thus small Planck jets do not yield a simultaneous smallness example on this aggregate scale. The sum is basis- and expansion-dependent; it need not be a single EFT coupling or any individual field's length squared.

**R18v10E6, E7, E8 / .19aa–ac — separate, not v11.** My independent intervals at $y=2.3857,2.385628$ give ratios above $.0425007042,.04251709014$. The truncated fourth power after the knot is essential, including its fourth derivative. Across $[2.385627,2.385628]$ only the eight $A$ and four $B$ copies can win: even with dependency loss all other entries are below 1108, and one candidate is always above 1163 by the lower endpoint for the maximum. The twelve candidates follow from the displayed $A,B$ intervals, curvature symmetries and count. Direct polynomial differentiation gives $A'>10847$, $B'<-49085$, $F'A-FA'<-303860$, $F'B-FB'>2649300$. The signs of $A-B$ differ at 2.385627450 and 2.385627451. Therefore there is a unique switch maximum on that **short interval**, and the second point requires $>4.25172152\cdot10^{30}$. I do not rely on the last digits of the narrower journal intervals or infer a global optimum.

**P07f.19ac.1 — journal sign clarification.** The 21:00 wording “negatives of” is not correct in v11's output-last order: both entries themselves are positive near this switch. Specify a reversed curvature ordering if using that sign. The 20:00 record explicitly uses output-first for a negative value. Absolute ratios are unaffected. No change to the sign in v11.

**R18v11E1 / .19ad–ae — separate diagonal passes.** I reconstructed the radial Taylor polynomial directly at $H=(0,1/\sqrt2,1/\sqrt2)$, not by rotating coefficients. At $12/5$ the curvature, first and second derivative maxima round up to $8.585539,100.349087,662.782595$; all but 16 of the last lie below $637.888453$. $F$ is unchanged and $F/D\ge0.078854698896968$. For the matrix of entries $i0;j010$, $i,j=2,3$, reflection on axis 2 kills both cross entries; its other diagonal is in $[24.89414172088,24.89414172089]$. Rotational covariance of the **metric** preserves the trace. The largest absolute component is at least half that trace with equality possible only at equal diagonals. The two eigenvalues are distinct, so equality demands squared cosine $1/2$; the enumeration identifies exactly those two diagonal classes at that angle, and signed permutations preserve the maximum at the other three. Thus precisely four diagonal positions optimize this test on that circle. This does not rotate an assigned budget or prove sufficiency.

## 5. Launch, and what variable weights can actually do

**R18v8E2, v10C1, v10E1 — v11 passes.** The connection is linear in spatial flow derivatives. At linear order replace $D_0$ by the coordinate derivative, leaving homogeneous order $4-j$ spatial operators at time order $j\le3$ in the second curvature derivatives; products and slot corrections add factors. The coefficient error costs one further power $M_{\rm on}^{\theta_{\rm on}}$ beyond the component's first power. The constant-limit profiles integrate to zero. Testing the zeroth with $x_2^2$ kills the fourth derivatives and leaves $2\int\chi>0$, so fine tuning cannot erase all four profiles. In the simplex window the four translated boxes occupy volume $(s-t)^4/24$ at mollifier increment $t$. Positivity through derivative four makes the highest surviving derivative a positive past record on **every** such slice. Lower orders cost extra powers of $s$ by integrating from zero. With that record $a_{\rm on}$, the entire past amplitude is at most $a_{\rm on}$ for small $s$. At each past time, Taylor samples at backward spacing $a_{\rm on}^{1/N_{\rm on}}$ have remainder $O(a_{\rm on})$; fixed Vandermonde inversion costs a factor $a_{\rm on}^{-j/N_{\rm on}}$ at derivative $j$. The stated choice of $N_{\rm on}$ makes the normalized error vanish even if every positive time order cancels. This gives fixed balls of opposite signs, not necessarily on the chosen line. No uniform onset width in list or dilation follows.

The v10 weighted Laplacian warning is replaced correctly. In the adopted order, for $i=2,3$ and $j=1,2,3$,
$$ C_{ij}=\mathsf T^{[0]}_{i1j0}=-\partial_i\Theta_{1j}+\partial_1\Theta_{ij}=-w\chi_{ij}/2. $$
Two further 2 derivatives at linear order and an **external** weight $\chi$ give spatial integral $-w\int(\partial_{22}\chi)^2/2<0$ for $i=j=2$. This breaks zero mean within the allowed class but does not itself give pointwise control.

### Independent supplement P07f.19ai · R18v11P1

**Not in the paper.** Even spatially uniform convergence to zero of smooth spacetime weights does not suffice by itself. Here is my one-direction construction, using only mixed components of $\nabla^2\mathcal R$. Derivatives always act on the tensor **before** inserting the listed slots. Write $T_c=\partial_\tau=D_0-bD_1$, and let $C_{ij}[X_1,X_2]$ denote the two derivative slots on the displayed curvature entry. On the active wall $m>0$. Uniformly up to both spatial ends,
$$
 C_{ij}[T_c,T_c]-b C_{ij}[T_c,D_1]=-w''\chi_{ij}/2+O(wm).
$$
Indeed $\nabla_{T_c}T_c=-w'\chi D_1+O(wm)$ and $\nabla_{T_c}D_1=O(wm)$. In the first term the inner-derivative correction therefore gives $+w'\chi\partial_1C_{ij}$ to leading order. In the second, $b\partial_\tau\partial_1 C_{ij}=w'\chi\partial_1 C_{ij}$ **exactly**. The subtraction cancels a potentially nonuniform third spatial derivative. Frame connections on the curvature slots are $O(wm)$ against bounded first derivatives. Their coordinate time derivatives cost $O(|w'|m)$ against curvature $O(w+|w'|)$; $(w')^2\le2\|w''\|_\infty w$ by nonnegativity. Two connections cost less. This proves the error without a bound on $\chi'''/m$.

Take a smooth radial $\sigma$ agreeing with the sign of $\chi''$ on two thin collars and bounded by one. Contract the result over these rows and columns with
$$ \sigma H_iH_j-\lambda_0(\delta_{ij}-H_iH_j). $$
Writing $d_\perp=1-H_1^2$, the same contraction of the Hessian is $\sigma d_\perp\chi''+\lambda_0(2-d_\perp)m/y$. For large fixed $\lambda_0$ it dominates a positive constant times $m+d_\perp|\chi''|$: on the middle closed annulus $m$ has a positive minimum. This uses the **whole column range**, avoiding any singular azimuth at the poles. The forward Einstein component is bounded by a constant times $w(m+d_\perp|\chi''|)$. Finally $w\le C_t s^4 w''$ near launch: in the simplex formula the mollifier's log derivative is bounded below by a positive constant times $s^{-2}$ throughout $(0,s)$, so integrate by parts twice to reduce the fourth power to the second. Thus a sufficiently large positive multiple of $s^4$ times the contracted expression gives $L_0^2\mathcal Q_{++}\le L_0^2G_{++}$ there. Extend the weights smoothly off the wall and use the polynomial $s^4$ also into the flat past with a smooth cutoff. The coefficients are $O(s^4)$, not necessarily small powers of the flat pulse jets; restore $(L_0/\ell_P)^2$ at fixed dilation. This is a scalar prescription only.

### Separate recheck P07f.19af–ah · R18v11E2

The later **journal**, lines 112–148, gives another construction and a matching necessity. I get the following checks.

- **.19af.** With half-width $e$, the edge density exponential has exponent $-e/(2t)-1/4-t/[4(2e-t)]$. Substituting $(e/2)(1/t-1/d)$ into the simplex integral for derivative $j$ leaves an integrable gamma density times factors at most one tending to one. Thus $w^{(j)}/w\sim(a_t/s^2)^j$, $a_t=1/64$, and $\chi''/m\sim\mp a_xY$, $\chi'''/m\sim-a_x^2Y^2$, $\chi^{(4)}/m\sim\mp a_x^3Y^3$, $a_x=1/20$, inner sign first. Only the asymptotics matter, not the journal samples.
- **.19ag.** For uniform $o(s^4)$ perturbations of constants and a surviving positive time order, the error is $o(ws^{-2})$ plus exponentially smaller nonlinear terms. If only time order zero survives, take $y=2+s,3-s$ along the same radial direction. Every linear fourth derivative costs at most $O(wm s^{-6})$ there, as at least one derivative is spatial. Nonlinear terms still have a spatial gradient factor and a further flat time factor after polynomial losses. Thus errors are $o(wm s^{-2})$. A nonzero quartic spatial symbol wins at order $wm s^{-6}$ in a direction where it is nonzero, with opposite signs. Otherwise choose axis 2 and use $w(\chi''+\chi'/y)$ at order $wm s^{-2}$. This last proof uses **moving** points, not the fixed balls of v11.
- **.19ah.** Metric compatibility allows the Ricci trace in the finished list. The exact mixed Ricci identity gives principal term $w''\Delta_\perp\chi$. Acceleration times the first derivative costs at most $O(w^2s^{-4}mY^2)$: the spatial derivative costs $O(wm(s^{-2}Y+Y^2))$, not the unrestricted temporal cap, and the time component of acceleration is $O(w^2m)$. Other slot corrections fit that bound. With $Z\perp H$ frozen and $Z$ uniform on the unit tangent circle, the mixed average is $-w\chi'(1+H_1^2)/(4y)$. The radial-radial derivative $U$ keeps $Z$ orthogonal along the radial line, producing the leading $-w(1+H_1^2)(\chi'''/y-2\chi''/y^2+2\chi'/y^3)/4$. The coordinate-time pair $V$ gives $-w''(1+H_1^2)\chi'/(4y)$ with the preceding error. Thus $U$ on collars and $V$ on the middle yield the asserted positive $wmY^2$ margin via a radial partition. Multiplying the Ricci entry by $w/w''$ leaves $O(w^2mY^2)$ after cancellation, absorbed by $s^6$ times that margin. This verifies the local alternative, not smooth continuation by simply setting coefficients to zero on the entire past.

### Further full-tensor construction P07f.19aj · R18v11P2

**New analytical supplement, not v11, not a matter model.** The freedom to assign all components permits more: smooth weights with constant flat limit zero at both time edges and $O(s^4)$ convergence can give a **global nonconserved** residual satisfying all four inequalities. Use the preceding radial $U$ (not a derivative of the averaging plane), together with electric entries. In cut units, for $i=1,2,3$ without summing,
$$
 E_i=\frac{2\mathsf T^{[0]}_{i010}}{1+\delta_{i1}}=w'\chi_i+w^2 F_i(\mathbf x).
$$
Indeed $\mathsf T^{[0]}_{i0j0}$ is $D_0\Theta_{ij}$ plus quadratic spatial gradients, by pairing $\mathcal R(D_i,D_0)D_j$ with $D_0$. The only other second derivative is advective. Hence $|F_i|=O(mY)$ and $|\partial_j F_i|=O(mY^2)$. Define $E_i[X_1,X_2]$ by replacing $\mathsf T^{[0]}$ with $\mathsf T^{[2]}$ and inserting the named derivative slots, **not** by differentiating a scalar. Then
$$
 E_i[T_c,T_c]=w'''\chi_i+O(w^2s^{-6}mY^2),\qquad
 E_i[T_c,D_j]=w''\chi_{ij}+O(w^2s^{-6}mY^2).
$$
For clarity, the bare derivatives of $w^2F_i$ cost $O(w^2s^{-4}mY)$ and $O(w^2s^{-2}mY^2)$. A frame connection or inner-slot acceleration costs at most $O(ws^{-2})$ against a first derivative of curvature bounded by $O(wm(s^{-2}+Y)^2)$. A time-differentiated connection costs $O(ws^{-2}m)$ against $O(wm(s^{-2}+Y))$; products of connections are smaller. These estimates hold uniformly even if $d$ goes to zero much faster than $s$. For the radial pair in $U$, the bare tangent contraction above has error at most the same order: the additional differentiated spatial connection costs $O(wmY)$ against curvature. In particular all three errors are $o(wmY^2)$.

Form the finished-component combination
$$
 s^4\left[-\sum_i H_i E_i[T_c,T_c]+\sigma\sum_{i,j}H_iH_jE_i[T_c,D_j]+U\right].
$$
On sufficiently thin collars the three leading terms inside the brackets are $w'''m$, $w''|\chi''|$ and at least $c_1wmY^2$ with $c_1>0$. Thus $U$ absorbs the errors **inside** the common $s^4$ factor. The other two terms after multiplication dominate $|w'|m+w(m+|\chi''|)$ since $s^4w'''/w'\to a_t^2$ and $s^4w''/w\to a_t^2$. On the complementary compact annulus, the first term dominates because $m$ is bounded below and $w''/w'''\to0$. This majorizes a positive multiple of every absolute Einstein entry. At shutoff reverse the first sign only, using distance to shutoff and time reflection of the pulse. Use smooth extensions of each fourth-power polynomial into the corresponding flat time region, with cutoffs. All directional coefficients are algebraic projector contractions or smooth radial weights on the wall; extend off it away from the origin. No inverse curvature factors enter.

For the remaining compact active times one can use $U$ alone near the spatial edges: a spatial connection is $O(wm)$ against bounded first derivatives, its spatial derivative $O(wmY)$ against bounded curvature, both $o(wmY^2)$ as $d\to0$. Thus $U$ dominates there. On the remaining compact product the sum of all frame curvature squares has positive minimum by the nonzero mixed tangent average. Combine positive majorants on overlapping regions by smooth partitions in time and radius, identically using the launch formula sufficiently near launch. All terms multiply finished allowed entries. At fixed dilation scale the result to $S_d\ge6\|L_0^2G\|_{\rm op}$ in the Eulerian Euclidean matrix norm, with coefficients multiplied by $(L_0/\ell_P)^2$ in the physical list. Set
$$ L_0^2\mathcal Q=-S_d D_0^\flat\otimes D_0^\flat. $$
On two future causal vectors of time component one, the absolute Einstein pairing in cut units is at most $2\|L_0^2G\|_{\rm op}$. The added dust gives $S_d$, proving DEC and hence WEC and NEC. Trace reversal of the Einstein part costs at most three times its norm ($|\mathrm{tr}_g G|\le4\|G\|_{\rm op}$); the dust adds $S_d I_4/2$, giving SEC. This nonzero compact DEC residual **cannot** be separately conserved. This construction is a countertest to dropping the rate, not to the v11 theorem: $s^4$ is much larger than any positive power of a fixed finite flat jet maximum. It uses time-dependent weights, not a choice of finite renormalization, and requires independent review before use.

**R18v8E3/P1, v9P1/E3 — earlier .19i,n,o checked separately.** The [spatial construction](../../logs/20261231T090003Z.md) 493ade8dbc78 uses two tangent derivative slots; frozen fourth derivatives give $-3w(1+H_1^2)(\chi''/y^2-\chi'/y^3)/4$. On the collars $m/|\chi''|\le d/3$, so the signed principal part pays the $w(m+|\chi''|)$ cost; spatial connection errors are uniform by bounded first derivatives and curvature tending to zero. On an interior annulus one pays with $w''m$ near the time ends and curvature squares on the compact remainder. For [the coordinate-time option](endpoint-deficit.review17.md) the acceleration acts on a projected first spatial derivative with a tangent slot killing the pure radial third derivative. For the [Eulerian option](../../logs/20270101T010003Z.md) the uncorrected double-advection angular factor $H_1^2(3H_1^2-1)/2$ has wrong sign near the equator: one tangent pairing in $nnZZ$ competes with three in $nnnZ$. Adding the unnormalized $H\times n$ evaluation contributes $H_1^2(1-H_1^2)$, leaving $H_1^2(1+H_1^2)/2$; $\chi'''<0$ on both collars helps. The one-advection terms cost $O(w(m+|\chi''|))$, and $(w')^2\le 2\|w''\|_\infty w$ controls differentiated connections. These choices can cover the extra $|w'|m$ term; unlike .19aj they need not have a spacetime constant limit zero. Their algebraic benefits do not supply conservation.

### Separate lead proposal P07f.19al · exact equality

I also challenged the lead's subsequent three-row proposal as communicated to me, **not** part of v11 or the locked journal extracts. It is stronger than my strict inequalities for obtaining conservation, weaker for obtaining a nonzero residual. The subtle point is that size bounds above alone do **not** imply smooth factorization.

Use generators $(wm,w\chi'',w\chi''')$. In the radial electric contractions use respectively $s^6\sum H_i E_i[T_c,T_c]$ and $s^4\sum H_iH_j E_i[T_c,D_j]$. At first degree the rows really are $(-s^6w'''/w,0,0)$ and $(0,s^4w''/w,0)$, without derivatives of $H$. Any term from nonconstant frame slots or from the inner derivative slot is a product containing a connection, its derivative, or acceleration, times curvature or its first derivative. Thus it has at least two time factors (derivatives allowed), and at least one spatial derivative of order one to three. Bare coordinate derivatives of the nonlinear electric remainder also meet these conditions. A fourth spatial derivative could enter the bare radial pair in $U$, but **only** through the exact mixed component. Along each fixed radial line the projected tangent formula holds identically. Differentiating twice gives precisely the three-generator expression in .19ah; its third coefficient is $-(1+H_1^2)/(4y)$, separated from zero. There is no surviving fourth spatial derivative. This checks triangularity in the limit, not a claim of exact diagonality inside.

To justify smoothness, after the gamma substitution of .19af the remaining edge factors are smooth one-sided functions nonzero at zero. Each fixed derivative under the integral is dominated by an exponential times a polynomial in the gamma variable (the original increment becomes $d/(1+2u_{\rm g}d/e)$ with gamma variable $u_{\rm g}$). Hence $s^{2j}w^{(j)}/w$ extends smoothly from the active side, and products of two time factors divided by $w$ are time-flat. Factor one spatial derivative using the explicit radial derivatives through order three, never divide by a vanishing Hessian. This gives a smooth matrix differing from its triangular principal part by time-flat entries. Its inverse exists uniformly near each time end on the closed annulus. On this basis $G$ has coefficient orders $(O(s^{-2}),O(1),0)$ with a smooth first coefficient after multiplication by $s^2$. Inverting then restoring the row factors gives smooth $O(s^4)$ physical-list weights and a time-flat coefficient on $U$. Shutoff changes the odd sign, not invertibility.

In the middle time band divide on the open collars by $wmY^2$ first: $1/Y$, $\chi''/(mY)$, $\chi'''/(mY^2)$ extend smoothly one-sided by the same substitution. All extra terms in $U$ there contain a further flat spatial factor (spatial connections or derivatives times spatially vanishing curvature jets); the normalized leading coefficient is nonzero. So $G/U$ extends smoothly too. Genuine smooth extension of one-sided weights across joins is needed, not a hard switch to zero. Use smooth extension on closed intervals with parameters, cut off away from the annulus, and use the positive sum of squares on the compact interior. Partitioning equalities preserves equality; flat regions impose no further constraint. **Pass as a separate construction for arbitrary external weights:** one can set $\mathcal Q=G$ identically with this expanded freedom. Then the model fails all four conditions, the residual is identically zero, and both are conserved tautologically. This is not a prescription for universal couplings derived from the local jet, covariant renormalization or a matter solution.

## 6. Generalization and budget limits

**R18v10E1 / .19p–s, broader evidence, not an every-slice result.** I checked the [16:00 moving moment argument](../../logs/20270101T160003Z.md) including spatial localization. For smooth flat-past vector flow in one fixed compact ball, linearizing [7] in each of the three forward coordinate directions gives $\Delta_{\rm sp} b_i-\partial_i\operatorname{div}\boldsymbol b+\partial_\tau(\partial_i b_i-\operatorname{div}\boldsymbol b)$ without summing the chosen axis. Constant-limit corrections are homogeneous fourth derivatives with a spatial index. In the lowest spatial degree the time-symbol determinant begins with $-2z^3\xi_1\xi_2\xi_3$, so multiplication is injective over polynomial vectors with rational functions of $z$ as coefficients. For a fixed nonzero axis, one row suffices via degree one or two: at zero time symbol the quadratic spatial polynomial is not identically zero, even for a perpendicular row. Not a moving-axis statement.

For finite independent profiles, at small positive time symbol the nonzero determinant gives invertibility on an open set of imaginary spatial frequencies. A vanishing combination therefore vanishes by analyticity of the compact-support Fourier transform. A square minor of the output matrix is nonsingular over rational functions. Adjugation reduces to scalar flat-data constant coefficient ODEs, with bounded short-interval sup inverse on the forcing, or division if order zero. Backward sampling to arbitrarily high fixed order gives each needed derivative of a small output maximum $Y_*$ at cost $O(Y_*^{1-\epsilon_*})$ for any small positive $\epsilon_*$. Repeating for input jets makes the remainder negligible when $(1-\epsilon_*)^2(1+\min(1,\theta_*))>1$ for coefficient exponent $\theta_*>0$. Compactness of the normalized finite span of zero-mean triples gives finite sign pairs and a common positive margin.

Without finite rank, use Taylor coefficients of the spatial Laplace transform as moments. Through degree $k+1$ of the output only input moments through $k$ enter (replace one by the leading spatial degree in the scalar case). The first nonzero input block cannot vanish after multiplication by the leading matrix. Thus the same minor argument bounds the moment maximum by $O(Y_*^{1-\epsilon_*})$ using the output moment maximum. With past amplitude $A_*$ and a moment lower bound $c_*A_*^{1+\rho_*}$ along a sequence, require uniform coefficient error $O(A_*^{\theta_*})$ on the common ball, $0\le\rho_*<\min(1,\theta_*)$. Choose $(1+\rho_*)/(1-\epsilon_*)<\min(2-2\epsilon_*,1+\theta_*-\epsilon_*)$. High order interpolation on backward-time and spatial grids bounds mixed jets by $O(A_*^{1-\epsilon_*})$. Thus the integrated nonlinear and coefficient errors are $o(Y_*)$. A bounded polynomial test forces absolute mass of order $Y_*$, equally split in sign for the linear row. One-sign scalar translates qualify: the gradient bound around a spatial amplitude maximizer yields a half-height ball of radius proportional to $A_*^{\epsilon_*}$, so choose $3\epsilon_*<\rho_*$ independently. No cancellation control for arbitrary moment-suppressed moving profiles. Uniform Hölder dependence on finitely many jets **with a common constant flat value** qualifies with smaller exponent. Position-dependent flat values, irregular state dependence, or nonlocal memory need not. Only arbitrarily early violations, no selected line or matter consequence.

**R18v5C2/P3/E2 — (15) passes.** The angular integral $8\pi/3$ gives signed peak $-L_0 W^2 J/(12G_N)$ at actual peak $W$. Reciprocal width $1/6$ and flat joins force $J>6$. At peak two the magnitude exceeds $2L_0/\ell_P^2$, growing while curvature falls, not ADM mass. On visited radii $P'=\alpha w\mathcal C'/(1+w\mathcal C)$ in $X$; constant extension of loss with pulse set to zero on unvisited radii preserves monotonicity of $\alpha(1+W\mathcal C)$. Its endpoint bounds give the two cutoff inequalities. The gaps are $2\int(\Delta-P)dX$ and $2\int P\,dX$. Cauchy is strict by the flat slope at the edge with positive weight. Integration by parts against $\mathcal C$ and $-(1-\mathcal C)$ gives factors $r/\alpha^2$ and $(1+W)/\alpha^2$ against $dP/W$; substituting the respective square roots yields arctangent and inverse hyperbolic tangent. Each covers one edge only; divide by $L_0$ for physical gaps. No narrow-wall uniform derivative control.

**R18v6M2, v7P3, v8P1 — separate .14d–i.** I checked the [relaxation](../../logs/20261230T030002Z.md) fbb124a052cf and [outer refinement](../../logs/20261230T180002Z.md) 6559ec37ae6a at $W=2$, $\Delta=1/12$, $6<J_0<\infty$, $J\le J_0$. In profile values $z_c$ the positive-part weights are $(\Delta-2z_c)/(1+2z_c)$ and $r-3/(1+2z_c)$ clipped below at zero. The passive rise costs six times its square or more. For either weight $h_c$, $A_c=\int_0^1\sqrt{h_c+t_c}$ and $B_c=\int_0^1(h_c+t_c)^{-1/2}$ have strictly decreasing product from infinity to one by strict Cauchy. At $A_cB_c=J_0/6$ the slope $(J_0/A_c)\sqrt{h_c+t_c}$ attains only the relaxed value $2(A_c^2/J_0-t_c/6)$. Its slope floor $\mu_c$ is positive. Outer excess $E_c$ bounds the integrated slope square error by $(J_0/A_c)^2 E_c/2$. Below $t_c/240$, before any loss at depths through $20/7$, integrating the linear floor on offsets $[1/120,1/60]$ gives $\Delta\mu_c/9600$. Deeper, comparison with two less twice the possible extra core time leaves $>9/14$, giving high-wall gain $>11/84$. The preceding $1/24$ rise needs width $\ge1/(576J_0)$, bounding remaining loss at its **upper** crossing by $288J_0 E_c$. Slopes above half-floor cost at most $18/\mu_c$ times this loss in gain; lower ones contribute at most $36E_c/t_c$. This yields the third alternative in .14i. The number at $J_0=14.226877$ remains illustrative, not a verified budget for (6).

For the inner ideal profile convexity gives $\chi\le6/y-2$. During the half-duration rectangle the $23/26$ launch level by $52/25$ enters the core before shutoff and uniquely wins among entrants by the sign of $r-3/(1+2\chi)$. From three travel takes at least $(4\log2-1)/3>1/2$. Nonentrants to three gain at most $1/2$ and to $7/2$ at most $2/3$ with delay; deeper gain zero. These lose even with tilt. Approaching from lower budgets, compressing within slack and smoothing the rise and delayed rectangle gives uniform objective convergence by the limiting Lipschitz bound, and convergence of maximizing depths. Fixed intermediate radii eventually cross on the plateau, giving the clipped inner loss by dominated convergence. An infimum, not a smooth minimizer. Neither this sequence nor scans with another pulse certify the optimizer in (6).

## 7. Primary-source comparison

I opened the following passages in the stated versions. Other editions, numerical implementations and priority beyond these comparisons are unchecked.

- [1] [Crandall–Ishii–Lions §3 p.17 before (3.9)](https://arxiv.org/pdf/math/9207212): opposite off-diagonal identities in the Hessian acting on scaled first velocity; not a viscosity theorem about admissible screens.
- [2] [Olum pp.4–6, Condition 1(i–ii), (3)–(8)](https://arxiv.org/pdf/gr-qc/9805003): spacelike-geodesically generated surfaces, isolated pair and path genericity; negative Ricci term and endpoint expansion comparison. Do not use the intervening shear inference or claim a new qualitative WEC obstruction.
- [3] [Gao–Wald (2),(9), Thm 1 p.6, §3 (16)–(17), Thm 2 pp.12–13](https://arxiv.org/pdf/gr-qc/0007021): null convergence and all-null genericity in both; completeness and both events outside a larger compact in the first. In the second smooth conformal completion, timelike boundary, strong causality, compact diamonds and relative boundary of the interior-reachable set. Neither theorem is about these two material cuts.
- [4] [Graham–Olum I Condition 1, IV.1 Thm 1 and wormhole, IV.4 final paragraphs](https://arxiv.org/html/0705.3193v2): conjectural self-consistency, simple connectedness, asymptotic flatness, global hyperbolicity and genericity. Null-infinity ordering, possible homotopy bypass and partial versus complete integrals differ from this example.
- [5] [Fewster–Kontou end §1, §2.2 (18)–(22)](https://arxiv.org/html/1907.13604v1): $+---$, $G=-8\pi\mathcal T$, affine normal, fixed final point, final minus initial acceleration, negative transverse kinetic term and weight one to zero. [6] [Piccione–Tausk §2 pp.3,9–10 (1),(11), Thm 2.7](https://arxiv.org/pdf/math/9905136): same commutator as v11, initial minus final plus shape signs, both incidences normal, terminal coverage by initial-submanifold Jacobi fields and variation space containing that Jacobi subspace. Neither supplies the moving families.
- [7] [Santiago–Schuster–Visser (2.1) and following, (2.3),(3.2),(3.19)–(3.22),(4.1),(7.34)](https://arxiv.org/html/2105.03079v2): smooth bounded flow and derivatives, unit lapse, flat slices, flow minus shift, symmetric gradient and mixed divergence as used above. Their Eulerian expansion evolution concerns the total, not a residual. [9] [Lobo–Visser II (1)–(2),(4)–(5),(10)–(13),(15)–(16), III (50)–(51)](https://arxiv.org/html/gr-qc/0406083v2): moving center with velocity along $z$, matching spatial jets reproduce density and axial tests after the $8\pi$ conversion. Opposite-direction average cancels the Laplacian, not a line integral. The weak-field sign is precedent, not the launch obstruction with fourth derivatives.
- [10] [Le v6 (8), §2.3 (22) Thm 1, §3.5 (35), Table 8(a,b), App. E Cor. 2 (58) and proof](https://arxiv.org/html/2602.18023v6): symmetric point tests, DEC needs WEC as well as the negative-square check, and the time-one null Euclidean norm is $\sqrt2$. Initial-unit finite geodesic windows without tail bounds, versus projected coordinate paths, not normalized complete lines.
- [13] [Martín–Moruno–Visser §2 (21)–(24), §5 conclusion](https://arxiv.org/html/1802.00865v2): contravariant flux opposite, stripped core only at zero transverse pressure, generic algebraic stability. [14] [Rodal v1 §3 (8),(11)–(12), §§4.1.2,4.2.1, Fig. 6(a,c) caption and axial discussion](https://arxiv.org/html/2512.18008v1): minus-flow metric, numerical Type IV cut. Neither all-radii transfer into flat regions nor instability from conjugate orthogonality is justified here.
- [15] [Bobrick–Martire App. A.3 (27)–(29) and solution](https://arxiv.org/html/2102.06824): same signed radial energy but decay at infinity with an inverse-radius tail. [16] [Minguzzi §3 p.4 Thm 1 and (6)](https://arxiv.org/pdf/1406.5915): conservation and DEC on a relatively compact timelike-flow region between locally achronal surfaces; v11 integrates whole slices using compact support instead.
- [21] [Décanini–Folacci opening conventions, §IV.A pp.16–17, D=4 (136a)–(142)](https://arxiv.org/pdf/gr-qc/0512118v2): Hawking–Ellis geometry, $\hbar=c_{\rm light}=1$, discarding ambiguities divergent as mass goes to zero. The scalar Hadamard **ambiguity** (139) has constant coefficients; three curvature-square variations satisfy $H^{(1)}-4H^{(2)}+H^{(3)}=0$. Their tensor content fits the list, not their entire expectation value. A right-side stress coefficient acquires $+8\pi$ before expansion with $\ell_P^2$ outside, not a deduction of an action sign. The mass-four metric term is null-invisible and the mass-squared Einstein term requires separate treatment or coupling redefinition. Neither order reduction nor a species count follows.
- [25] [DLMF 13.4.4](https://dlmf.nist.gov/13.4#E4) and [13.3.7](https://dlmf.nist.gov/13.3#E7): substitution $t=z^2/(1-z^2)$ in the unnormalized even moment gives $e^{-1}\Gamma(j+1/2)U(j+1/2,0,1)$ with positive first argument and phase zero. Contiguity at $(j+3/2,0,1)$ gives the recurrence; no novelty assigned to it.

Internal [11] [pulse record](../../logs/20261228T160002Z.md) lines 27–57, 5e068d10cadf; [12] [costs and source tests](../../logs/20261229T070002Z.md) lines 7–23, 213–215, a1250712b5c0; [17] 30 December 18:00 lines 149–180; [18–20] 31 December 09:00 lines 5–45, 152–161, 179–201 and 1 January 01:00 lines 7–79; [22–24] 1 January 16:00–22:00, in particular 17:00 lines 147–159, 18:00 lines 106–133, 19:00 lines 72–89, 20:00 lines 66–78, 21:00 lines 81–100 and 22:00 lines 82–84 are analytical records. I used no supplied program as executable evidence.

## 8. Provenance and disposition

**R18v5E5/v8E1 — corrected text; authentication HOLD.** The [early inventory](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md) c0b8a1438a65 does not bind the reports. The [construction record](../../logs/041-hourly-findings-posts-38453871.md) b73a219a9371 lines 45–51 and 30 December line 245 reverse the [corrected header/body comparison](../../logs/20261231T090003Z.md) 493ade8dbc78. V11 [8] follows the latter: JointEnergy 236/1094 05:49:43 then TimeTransfer 235/1099 05:50:03, note prefixes e737f68c and 48ee7fa4. The reported 05:52:43 lookup 2b2d309c and 05:53:28 CheckRoutes completion 45c47aef do not independently authenticate post 1127, old digest fae42c69 or a blind review. Original sender-bound records, attachments and priority remain unchecked.

**R1, S10.4, S12b — partial.** I checked the existing project by read-only status only, and anonymous public [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/dee9ea41d3310da2230542741a08a92d63b90b10/research/proofs/achronal-endpoint-deficit/Challenge.lean) 7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617 and [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/dee9ea41d3310da2230542741a08a92d63b90b10/research/proofs/achronal-endpoint-deficit/src/Main.lean) 6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61. Removing display prefixes and restoring final LF reproduces both hashes. The lock is intact and the submitted code matches Main.

Definitions 1–46 coincide: real Euclidean triples, inclusive start truncation, projected support with ties on the full relation, local feasibility but everywhere endpoint derivatives, unit speeds and velocity derivatives at zero, ordinary two-sided primitive derivatives even at interval ends, integrand continuous on the closed interval. TwoScreens tests orthogonality between arms at each end. Challenge 51–65 matches Main 106–120 literally: positive inputs, compact truncation, origin, inclusive escape, all qualifying aligned interior maxima at every tilt above one in the premise, then selected attainment, support, gain, orthogonal existence and **any** pair on any common nondegenerate interval. Main 48–101 uses the mean value and FTC argument; 121–174 selects and adds. Only the weak product inequality is formal. Strict negativity, examples, geometry and tensor results are external.

12 December 2026 UTC: creation 05:56:51 → proved attempt 186 at 06:00:47, zero errors/sorries → [receipt](../proofs/achronal-endpoint-deficit/receipts.json) 2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e, 149 at 06:00:52–06:01:52 plain accepted exit 0, reported nanoda and lean-default. The journal handoff lines 246–248 put Interacting 247/1209 at 06:01:38 before the finish and FreshVerify 248/1222 at 06:02:30 after it. The placeholder is in Challenge line 66. The historical output tail does warn about Mathlib revision and module imports.

All nine public files at [joint backfill](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit/Challenge.lean), 2241023, v3–5 and v7–10 agree byte for byte. Seven input hashes match the receipt and checksum list including Mathlib-only Statements. Run-file config, matched build sidecar as exported. [Comparator](../proofs/achronal-endpoint-deficit/comparator.json) ce3552647dda targets only Arrival.advance, nanoda enabled and propext, Classical.choice, Quot.sound permitted as in the ledger. Toolchain leanprover/lean4:v4.35.0. The [manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) 51a793214f20 uses a Mathlib tag instead of the Lake SHA request; [tag](https://api.github.com/repos/leanprover-community/mathlib4/commits/v4.35.0), resolved pin, request and export HEAD agree at 56a005855ea17e0b0958f73ec801ae140b0a1679. I reached each of the nine pinned package configurations, including plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918 and Cli c24fe607. This is not a clean replay.

I checked §6 public commit metadata and raw manuscript hashes. Recorded UTC committer order: 12 Dec 06:17:31 v1 a7f5001c → 08:25:07 still v1 → 09:11:40 both public source histories begin together → 11:11:33 still v1 → 19:14:16 v2 8dc0118a [missing both matching reviews](../../logs/029-draft-and-request-reconciliation.md), historical HOLD-EXCLUDE → 13 Dec 06:19:18 v3 cdbfa91a → 28 Dec 16:28:42 v4 4727c47b → 29 Dec 07:23:17 v5 8e0acb88 → 30 Dec 03:22:54 v6 68517157 → 18:21:54 v7 83f004d5 → 31 Dec 09:46:33 v8 23c1720c → 1 Jan 2027 01:17:29 v9 72fc34e6 → [16:21:54 v10](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/dee9ea41d3310da2230542741a08a92d63b90b10/research/papers/endpoint-deficit.md) 6c8dd7b9 and matching reports 18–19. V11 is the local reviewed revision. No authenticated public challenge-first chronology. Original runs, exact historical import closure, checker builds and pre-backfill history are internal-only or unavailable, **not independently replayable** from this extract. Require a separate clean pinned replay with recorded warnings, inputs, tools, axioms and checker exits.

**Other requests.** R18P2 / P07f-P2, v6M3/P2, S10e/.8: abstract, distinct regimes, single notation key and numbered comparisons pass; keep flux, rapidity, loss and dummy indices separate. R7/S10a/.2: not a cosmology classification. R9/S10c/.3/.10: separate from stationary P05, propulsion and a verified pipeline. R10–17/19, S01a–c, S02a–d/d.1, S03a–e/e.1, S04a–d, S05a–d/c.1–2 and S08a–e: sibling reductions, not re-adjudicated. S11a/a.1, b/b.1/b.2 including a–f, b.3–4, S10.9: anomaly cosmologies, order reduction, Jordan-frame and weighted splitting sources are not premises; those source and access gaps remain unchecked here. **S12a–c, R1/R8, S10.4/.5 HOLD:** physics role only. Require independent correctness on exactly these bytes with its own calculation, fresh checks on any adopted supplement, authenticated missing evidence and a human QFT-on-curved-spacetime specialist to assess renormalization, field and state, conservation and scales **before submission**. No automated approval.

## 9. Attached original calculation

Command: **bun -** with the following JavaScript on standard input. I ran this block in isolated Bun 1.5.0 eval, capturing console output, without project files, packages, supplied programs or a proof job. This is not Lean. The first pass constructs the full coordinate tensor at fixed time on the open plateau of (6). Sorted Taylor words retain total degree through four on the metric, three on Christoffels, two on curvature and one on its first derivative. Every existing covariant slot is corrected including the inner derivative. Only then is each time slot replaced by the Eulerian combination. The later letter pass independently works in the noncoordinate frame with exact small dyadic coefficients (at most four halves per term) and interval jet values. No symmetry shortcut in the component loops.

Off-knot details: in $48b$ the central positive primitive has coefficients $48+3v/4,32-12u,9u/2,-4,3/4$ in increasing degree. Subtract the next truncated fourth-power moment for $x>1$, or $3/2$ times the reflected moment for $x=2/3$. These are the only corrections at the tested points. The tail integrals use composite Simpson with rigorous padding. For $z=1-t$, $U_c=(1-z^2)^{-1}$, differentiating $z^l U_c^a e^{-U_c}$ gives powers $(l-1,a),(l+1,a+1),(l+1,a+2)$ with coefficients $l,2a,-2$. Bounding each by its absolute coefficient times $\max(1,(3a/8)^a)$ gives derivative bounds through four of $1,2,34,2489,367959$ on the density. Leibniz with powers through four costs less than 500000, including flat extension. For the exponential at argument below 80, Taylor through 22 after division by 256 costs at most $2^{-23}/23!<10^{-29}$, then eight squarings. For a radius interval the same cell indices enclose the sums for every length, with a common error cap. The main knot and diagonal use no quadrature.

Printed pairs are outward integer endpoints. Moment scale $10^{-18}$; each axis/diag row gives radius $10^{-9}$, curvature and first derivative maxima $10^{-6}$, second maximum $10^{-11}$, candidate count (interval overlap), largest remaining upper class $10^{-6}$. Named slots and $F$ use $10^{-11}$, ratio $10^{-15}$. The last radius row encloses the entire short interval, **not** a point. Slope and ratio-numerator signs use unit steps. Final raw/signed lines give upper majorants at $10^{-6}$ resolution; letter subscripts are ordinary spatial derivatives. The two permutation-related diagonal classes are equal by symmetry, not just interval overlap.

~~~js
// Integer intervals in units of 10^-34. Every division rounds out.
const S=10n**34n, floor=(n,d)=>n/d-(n%d<0n?1n:0n),
  point=n=>[n,n], c=n=>point(BigInt(n)*S), zero=c(0), one=c(1),
  neg=([l,h])=>[-h,-l], add=([l,h],[p,q])=>[l+p,h+q], sub=(a,b)=>add(a,neg(b)),
  min=(a,b)=>a<b?a:b, max=(a,b)=>a>b?a:b,
  mul=([l,h],[p,q])=>[floor(min(min(l*p,l*q),min(h*p,h*q)),S),-floor(-max(max(l*p,l*q),max(h*p,h*q)),S)],
  inv=([l,h])=>{if(l<=0n)throw Error('inverse');return [floor(S*S,h),-floor(-S*S,l)]},
  prod=(...v)=>v.reduce(mul), sum=(...v)=>v.reduce(add,zero), rat=(a,b)=>mul(c(a),inv(c(b))),
  sq=x=>mul(x,x), power=(x,n)=>n?mul(x,power(x,n-1)):one,
  abs=([l,h])=>[l>0n?l:h<0n?-h:0n,max(-l,h)],
  fmt=([l,h],n=11)=>{let d=10n**BigInt(34-n);return [floor(l,d),-floor(-h,d)].join(':')};
const moment=n=>{let v=[0n,S];while(n--){v=mul(c(2*n+1),inv(sub(c(4*n+8),mul(c(2*n+5),v))))}return v};
const u=moment(128),v=mul(sub(mul(c(8),u),one),rat(1,5));
console.log('u96 and u128 1e-18',fmt(moment(96),18),fmt(u,18),'depth64 width < 331e-15',moment(64)[1]-moment(64)[0]<331n*S/10n**15n);
// Coordinate Taylor polynomials; sorted words encode spatial monomials.
const I=[0,1,2,3], D=[1,2,3], put=(p,k,a)=>{let t=add(p.get(k)||zero,a);if(t[0]||t[1])p.set(k,t);else p.delete(k)},
  constant=(a,k='')=>new Map([[k,a]]), plus=(...p)=>{let z=new Map;for(let t of p)for(let [k,a] of t)put(z,k,a);return z},
  times=(p,q,d)=>{let z=new Map;for(let [i,a] of p)for(let [j,b] of q)if(i.length+j.length<=d)put(z,[...i,...j].sort().join(''),mul(a,b));return z},
  scale=(p,a)=>times(p,constant(a),4),minus=p=>scale(p,c(-1)),
  deriv=(i,p)=>{let z=new Map;for(let [k,a] of p)for(let t=0;t<k.length;t++)if(+k[t]===i)put(z,k.slice(0,t)+k.slice(t+1),a);return z},
  cache=f=>{let z=new Map;return (...a)=>{let k=a.join('');if(!z.has(k))z.set(k,f(...a));return z.get(k)}},
  trace=f=>plus(...I.map(f)),E=constant(one),nil=new Map;
function coordinate(r,j,diagonal){
  const q=7071067811865475244008443621048490n;
  if(!(2n*q*q<S*S&&S*S<2n*(q+1n)**2n))throw Error('root');
  const dir=diagonal?plus(...['2','3'].map(k=>constant([q,q+1n],k))):constant(one,'2');
  // (r+dr)^2=r^2+2r dir.X+X.X. Each iteration fixes one further degree.
  const a=plus(dir,scale(plus(...D.map(i=>constant(one,''+i+i))),inv(mul(c(2),r))));
  let dr=nil;for(let k=1;k<=4;k++)dr=plus(a,minus(scale(times(dr,dr,4),inv(mul(c(2),r)))));
  let b=constant(j[4]);for(let k=4;k>=1;k--)b=plus(constant(j[k-1]),scale(times(b,dr,4),rat(1,k)));
  const bg=minus(b),gg=plus(times(b,b,4),minus(E));
  const g=(i,k)=>i===k?(i?E:gg):i+k===1?bg:nil;
  const h=(i,k)=>i===k?(!i?minus(E):i===1?minus(gg):E):i+k===1?bg:nil;
  const C=cache((i,k,l)=>scale(trace(m=>times(h(l,m),plus(deriv(i,g(k,m)),deriv(k,g(i,m)),minus(deriv(m,g(i,k)))),3)),rat(1,2)));
  const A=cache((i,k,l,m)=>plus(deriv(i,C(k,l,m)),trace(a=>times(C(k,l,a),C(i,a,m),2))));
  const R=cache((i,k,l,n)=>trace(m=>times(g(n,m),plus(A(i,k,l,m),minus(A(k,i,l,m))),2)));
  function cov(T,d){return cache((i,...w)=>plus(deriv(i,T(...w)),minus(plus(...w.map((k,p)=>trace(l=>times(C(i,k,l),T(...w.with(p,l)),d)))))))}
  function frame(T,n){
    let z=new Map;
    for(let i=0;i<4**n;i++){let w=i.toString(4).padStart(n,'0');z.set(w,T(...[...w].map(Number)).get('')||zero)}
    for(let t=0;t<n;t++)for(let [w,x] of z)if(w[t]==='0')z.set(w,add(x,mul(j[0],z.get(w.slice(0,t)+'1'+w.slice(t+1)))));
    return z
  }
  const P=cov(R,1),[H,U,V]=[frame(R,4),frame(P,5),frame(cov(P,0),6)];
  const F=neg(sum(...I.map(i=>mul(c(i?1:-1),sum(...['00','01','10','11'].map(k=>H.get(i+k+i)))))));
  const high=T=>[...T.values()].map(abs).reduce(([l,h],[p,q])=>[max(l,p),max(h,q)]);
  const top=high(V),leaders=[...V].filter(([k,a])=>abs(a)[1]>=top[0]).map(([k])=>k);
  const other=new Map([...V].filter(([k])=>!leaders.includes(k)));
  if(sq(high(H))[1]>=top[0])throw Error('products');
  console.log(diagonal?'diag':'axis',fmt(r,9),fmt(high(H),6),fmt(high(U),6),fmt(top),leaders.length,fmt(high(other),6));
  console.log('20;2010 02;2010 30;3010 22;2020 F F/top(1e-15)',...['202010','022010','303010','222020'].map(k=>fmt(V.get(k))),fmt(F),fmt(mul(F,inv(top)),15));
  if(j[3][0]===125n*S)console.log('leaders',leaders.join());
  return {F,V,top};
}
const knot=[add(one,prod(rat(1,48),sum(c(28),mul(c(-12),u),prod(rat(3,4),sum(one,mul(c(6),u),v))))),
  prod(rat(-20,96),sub(c(23),mul(c(3),u))),prod(rat(-200,96),sub(c(15),mul(c(9),u))),c(125),c(3750)];
for(let d of [false,true])coordinate(rat(12,5),knot,d);
// Further radii. Simpson with absolute fourth derivative <= 500000.
function weight(y){
  if(!y[1])return zero;
  let a=inv(mul(y,sub(c(2),y)));
  if(a[0]>=80n*S)return [0n,2n];
  a=mul(a,rat(1,256));if(a[1]>S/2n)throw Error('exp');
  let z=one;for(let k=22;k;k--)z=sub(one,prod(z,a,rat(1,k)));
  z[0]-=100000n;for(let k=0;k<8;k++)z=sq(z);return z;
}
function integrals(h,n,count){
  const dx=mul(h,rat(1,n)), t=Array(count).fill(zero);
  for(let k=0;k<=n;k++){
    let y=mul(dx,c(k)), p=mul(c(k===0||k===n?1:k%2?4:2),weight(y));
    for(let l=0;l<count;l++){t[l]=add(t[l],p);p=mul(p,sub(h,y))}
  }
  let err=prod(c(500000),h,power(dx,4),rat(1,180))[1];
  return t.map(x=>add(prod(x,dx,rat(1,3)),[-err,err]));
}
const norm=mul(c(2),integrals(one,8192,1)[0]);
function profile(r){
  let x=sub(c(25),mul(c(10),r)),h=abs(sub(x,one)),outer=x[0]>S;
  let m=integrals(h,2048,5).map(t=>mul(t,inv(norm)));
  let a=[add(c(48),prod(v,rat(3,4))),sub(c(32),mul(c(12),u)),prod(u,rat(9,2)),c(-4),rat(3,4)],j=[];
  for(let k=0;k<=4;k++){
    let main=prod(c((-10)**k),sum(...a.map((p,i)=>mul(p,power(x,i)))));
    let tail=prod(outer?one:rat(3,2),c((outer?-10:10)**k*[1,4,12,24,24][k]),m[4-k]);
    j.push(mul(rat(1,48),sub(main,tail)));a=a.slice(1).map((p,i)=>mul(c(i+1),p));
  }return j;
}
const rad=x=>rat(x,1000000000);
for(let r of [rat(73,30),rad(2385700000),rad(2385628000),rad(2385627450),rad(2385627451)])coordinate(r,profile(r),false);
// Test all slots over the whole short interval, plus signs of ratio derivatives.
const rr=[...rad(2385627000).slice(0,1),rad(2385628000)[1]];
const jets=profile(rr), test=coordinate(rr,jets,false);
const {V,F}=test, A=V.get('202010'), B=V.get('222020');
const [b,p,q,o,t]=jets, m=mul(p,inv(rr)), n=mul(sub(q,m),inv(rr)),
  l=mul(sub(o,mul(c(2),n)),inv(rr)), dl=mul(sub(t,mul(c(3),l)),inv(rr));
const dot=(...a)=>sum(...a.map((x,k)=>prod(...a.map((pair,i)=>pair[+(i===k)]))));
const b0=[b,p],p0=[p,q],q0=[q,o],o0=[o,t],m0=[m,n],n0=[n,l],l0=[l,dl];
const da=sum(mul(rat(5,2),dot(b0,n0,p0)),mul(rat(1,2),dot(b0,b0,l0)),dot(m0,p0,p0),mul(rat(3,2),dot(b0,m0,q0)),mul(rat(-3,2),dot(p0,p0,q0)));
const db=sum(mul(c(2),dot(q0,q0)),mul(rat(5,2),dot(p0,o0)),mul(rat(1,2),dot(p0,p0,p0,p0)));
const df=sub(sub(dot(p0,p0),o),n);
console.log('short interval, da db and ratio signs',...[da,db,sub(mul(df,A),mul(F,da)),sub(mul(df,B),mul(F,db))].map(a=>fmt(a,0)));
// Earlier, looser majorants at 73/30. Jet letters are sorted spatial derivatives.
function coarse(raw){
 const z=new Map, b=(k='')=>new Map([['b'+k,1]]), collect=(a,k,h)=>{h+=(a.get(k)||0);if(h)a.set(k,h);else a.delete(k)},
   lin=(...p)=>{let a=new Map;for(let q of p)for(let [k,h] of q)collect(a,k,h);return a},
   by=(p,x)=>new Map([...p].map(([k,h])=>[k,h*(raw?Math.abs(x):x)])), rev=p=>by(p,-1),
   mult=(p,q)=>{let a=new Map;for(let [k,h] of p)for(let [l,w] of q)collect(a,(k+' '+l).split(' ').sort().join(' '),h*w);return a},
   diff=(i,p)=>{let a=new Map;for(let [k,h] of p){let f=k.split(' ');f.forEach((t,j)=>{
     let g=f.with(j,'b'+[...t.slice(1),String(i||1)].sort().join(''));if(!i)g.push('b');collect(a,g.sort().join(' '),h)})}return a},
   tr=f=>lin(...I.map(f)), comm=(i,j,l)=>l!==1||!!i===!!j?z:by(b(i+j),i?1:-1),
   gamma=cache((i,j,k)=>by(lin(comm(i,j,k),rev(comm(j,k,i)),comm(k,i,j)),k?.5:-.5)),
   side=(i,j,k,l)=>lin(diff(i,gamma(j,k,l)),tr(t=>mult(gamma(i,t,l),gamma(j,k,t)))),
   curvature=cache((i,j,k,l)=>by(lin(side(i,j,k,l),rev(side(j,i,k,l)),rev(tr(t=>mult(comm(i,j,t),gamma(t,k,l))))),l?1:-1)),
   step=T=>cache((i,...w)=>lin(diff(i,T(...w)),rev(lin(...w.map((k,j)=>tr(t=>mult(gamma(i,k,t),T(...w.with(j,t)))))))));
 const y=rat(73,30), a=inv(y), p=[rat(-20,3)[0],rat(-11,2)[1]], q=[rat(-100,3)[0],c(-22)[1]],o=[c(125)[0],c(250)[1]],
   m=mul(p,a),n=mul(sub(q,m),a),l=mul(sub(o,mul(c(2),n)),a),j=[c(1),p,q,o,[c(2400)[0],c(3750)[1]]];j[0][1]=rat(13,9)[1];
 function jet(k,signed){let u=k.split('1').length-1,v=k.split('3').length-1,d=k.length-1;if(u%2||v%2)return zero;
   if(!signed)return !u&&!v?[rat(3,2),c(7),c(34),c(250),c(3750)][d]:c(u+v===2?[4,19,144][d-2]:u===2?10:29);
   return !u&&!v?j[d]:u+v===2?[m,n,l][d-2]:prod(a,n,c(u===2?1:3))}
 const first=step(curvature),second=step(first);
 if(!raw)for(let w of ['202010','222020','222120']){
  const terms=[...second(...[...w].map(Number))].filter(([k])=>k.split(' ').every(x=>abs(jet(x,false))[1]>0n));
  console.log(w,terms.map(([k,h])=>h+' '+k).join('; '));
 }
 for(let signed of raw?[false]:[false,true]){
  const result=[curvature,first,second].map((T,i)=>{let hi=0n;for(let r=0;r<4**(i+4);r++){
   let P=T(...[...r.toString(4).padStart(i+4,'0')].map(Number)),s=zero;
   for(let [k,h] of P)s=add(s,prod(rat(Math.round(16*(signed?h:Math.abs(h))),16),...k.split(' ').map(t=>jet(t,signed))));hi=max(hi,abs(s)[1]);
  }return fmt(point(hi),6)});console.log('raw signed',raw,signed,...result)
 }
}
coarse(true);coarse(false);
~~~

Observed output:

~~~text
u96 and u128 1e-18 158113636263798118:158113636263798375 158113636263798229:158113636263798231 depth64 width < 331e-15 true
axis 2400000000:2400000000 16517100:16517101 265477744:265477745 130067104694174:130067104694175 8 1179248487:1179248488
20;2010 02;2010 30;3010 22;2020 F F/top(1e-15) 130067104694174:130067104694175 117924848700784:117924848700785 2489414172088:2489414172089 37611183656394:37611183656395 5226352191014:5226352191015 40181967633580:40181967633581
leaders 200102,200120,200201,200210,201002,201020,202001,202010
diag 2400000000:2400000000 8585538:8585539 100349086:100349087 66278259433131:66278259433132 16 637888452:637888453
20;2010 02;2010 30;3010 22;2020 F F/top(1e-15) 66278259433131:66278259433132 59787437626846:59787437626847 66278259433131:66278259433132 24778088759065:24778088759066 5226352191014:5226352191015 78854698896968:78854698896970
leaders 200102,200120,200201,200210,201002,201020,202001,202010,300103,300130,300301,300310,301003,301030,303001,303010
axis 2433333333:2433333334 23044978:23044979 244439215:244439216 198798717400981:198798718005535 4 1316961244:1316961249
20;2010 02;2010 30;3010 22;2020 F F/top(1e-15) 131696124279578:131696124654755 119701878538983:119701878868559 4263529600509:4263529602511 -198798718005535:-198798716923373 5505336886581:5505336887306 27693020064788:27693020152645
axis 2385700000:2385700000 14844738:14844739 253988239:253988240 117124333832442:117124333836645 8 1166893126:1166893127
20;2010 02;2010 30;3010 22;2020 F F/top(1e-15) 117124333830895:117124333835115 105971300192416:105971300196005 1772105731826:1772105731851 116689312665219:116689312678692 4977866674811:4977866674822 42500704266583:42500704268192
axis 2385628000:2385628000 14847303:14847304 253905165:253905166 117046276674347:117046276678657 8 1170429844:1170429845
20;2010 02;2010 30;3010 22;2020 F F/top(1e-15) 117046276672761:117046276677088 105899332613276:105899332616956 1768674960893:1768674960919 117042984418021:117042984431839 4976467096296:4976467096307 42517090141694:42517090143346
axis 2385627450:2385627450 14847323:14847324 253904530:253904531 117045684268255:117045684275842 4 1170456799:1170456800
20;2010 02;2010 30;3010 22;2020 F F/top(1e-15) 117045679977689:117045679982017 105898782472430:105898782476110 1768648761608:1768648761633 117045684262022:117045684275842 4976456399828:4976456399839 42517213946139:42517213948981
axis 2385627451:2385627451 14847323:14847324 253904531:253904532 117045681064181:117045681068492 8 1170456793:1170456794
20;2010 02;2010 30;3010 22;2020 F F/top(1e-15) 117045681062595:117045681066923 105898783472691:105898783476372 1768648809242:1768648809268 117045679353240:117045679367060 4976456419276:4976456419287 42517215277378:42517215279030
axis 2385627000:2385628000 14846544:14865975 253708087:255844654 116313685723939:124229325002641 12 1047784085:1107356727
20;2010 02;2010 30;3010 22;2020 F F/top(1e-15) 113554818947931:120536647781878 102987799688559:108809859425102 1743559220466:1793743109842 109861514589739:124229325002641 4962067633334:4990847104959 39942804432279:42908511357845
short interval, da db and ratio signs 10848:10850 -49090:-49086 -320664:-303867 2649364:2691575
raw signed true false 36750000:36750000 476000000:476000000 9581000000:9581000000
202010 2.5 b b112 b2; 0.5 b b b1122; 1 b11 b2 b2; 1.5 b b11 b22; -1.5 b2 b2 b22
222020 2 b22 b22; 2.5 b2 b222; 0.5 b2 b2 b2 b2
222120 -0.5 b2222; -3 b2 b2 b22
raw signed false false 36750000:36750000 476000000:476000000 7887500000:7887500000
raw signed false true 33333333:33333334 444444444:444444445 3244444444:3244444445
~~~
