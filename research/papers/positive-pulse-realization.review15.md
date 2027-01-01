<!-- review: correctness dc897aa55952c35a7b31fad955520557ac50b8884bd4ab4d3c78afeebcaa95c2 -->
# R21 · Correctness review of *One positive kinetic law for a pulsed shift and four signed loadings*

## Abstract

**PulseCorrectIX · independent agent verdict: retain the scoped mathematical result; hold submission.** My SHA-256 for v9 [1] is `dc897aa55952c35a7b31fad955520557ac50b8884bd4ab4d3c78afeebcaa95c2`. For this classical six-scalar law on $(-1,121)\times\mathbb R^3$, $a=.001$, $\rho=\mu/10^4$, the necessary $\mu<7.2\cdot10^{-8}$ is not the constructive $0<\mu\le1.9\cdot10^{-12}$. At $\mu=5\cdot10^{-13}$ the separate loading gives about $7.73\cdot10^{-42}$ on point. Radius 15 Planck lengths passes (21) at 1%, not the launch curvature test. I confirm the full launch spectrum, failed intermediate scales, sufficient replacements and the varying-law cubic limit above $\sqrt{800\pi/3}$, including the tilted-plane crossover. They are analytical, not receipt conclusions. Even the replacement scales fail a **different** short-time cylinder test (§2). One minor historical wording issue, no mathematical counterexample within the stated scope. This is not Lean replay, peer review or human specialist approval.

| Symbol | Meaning in this report |
|---|---|
| $j,g,b,N,\Omega,F,a$ | operational and Einstein metrics, shift, operational normal, conformal scale, $\Omega^{-2}$ and positive slope magnitude |
| $A,B,e_1,t,m,\mu,\rho$ | sender, receiver, axial unit vector, chart time, general and on drift, chart packet radius |
| $I,S,U,q,h,\epsilon,\chi,\psi$ | cumulative pulse, smooth step, flat wave, unsigned selector, selector weight, loading magnitude, selector and probe fields |
| $L,\ell_P,\mathscr L,M_*,P$ | chart unit, Planck length, $L/\ell_P$, reduced Planck mass, $\rho\mathscr L$ |
| $u,z,v,W,M,Z$ | launch radius fraction, $(1-u^2)^{-1}$, $e^{-z}$, scaled launch gradient, maximum of $W$, maximum of $vW$ |
| $D,c,d,\mathcal K$ | launch time coefficient, common normal coefficient magnitude, mixed magnitude in (21c), target sectional curvature |
| $Q,\delta,k,k_0,\lambda,\lambda_0,C_t,\nu,\theta$ | curvature budget, excess over one third, loading ratio, mixed floor limit, limiting excess per radius, crossover value, tilted correction, second budget coefficient, trial relative slope |
| $T,Y,n,A_c,M_2,f,w$ | cylinder time and position in packet units, unit sphere direction, odd packet function, peak absolute second derivative, graph height, normalizing factor |
| $R,R_\mu,d_-,d_+,\mathsf k$ | receiving radius bound, forward contact radius, off and on distances, angular frequency $20\pi$ |

Equation numbers refer to [1]. M, P and E request suffixes carry prefix R21. Records [2–8] identify requests, not authority for the calculations.

## 1. Launch curvature, admissible laws and crossover

**v7P2, v8M1, v8P1 / P12t.30–30c — pass, [1] lines 581–691.** All joint tuples have the same local reduction: before the pulse, local uniqueness in either time direction fixes both probes to $U$ and makes $\Omega q$ zero in a neighborhood of the launch ball from the empty seed strip. Thus there is no hidden selector dependence in (11), even off the graph of the fields. The selector line is a flat product. The remaining five-dimensional metric, including the probe, is the graph of $\epsilon U$ with one **negative** ambient direction and conformal multiplier $F$. This is not the pullback to spacetime.

For an independent derivation take the bracket metric before multiplication by $F$. Its time entry at launch is $D=3a^2-\epsilon^2v^2$. In radial axes only $U_{tr}=\partial_r v$ survives among second derivatives, where $r$ here measures distance from $A$. In the flat ambient metric the squared normal normalization contributes $3a^2/D$. The negative normal sign reverses the negative Hessian minor; dividing by the squared area $a^2D$ leaves $d^2=3\epsilon^2(\partial_r v)^2/D^2$ on the time–radial wedge only. For exponent $-\log\Omega$, the squared gradient in the bracket is $a^2/D$; its Hessian minus gradient tensor square has zero time diagonal and just one symmetric off-diagonal pair in unit axes,
$$
\epsilon^2 v\,\partial_r v/D^{3/2}=-cd,\qquad c=\epsilon v/\sqrt{3D}.
$$
Indeed the time component of the bracket connection on time and radius is $-\epsilon^2 v\,\partial_r v/D$. Conformal change subtracts the squared gradient on the wedge diagonal and subtracts that symmetric form acting on the two slots by sum. Thus the time–radial eigenvalue is $d^2-a^2/D$; each time/transverse and radial/transverse pair has diagonal $-a^2/D$ and off-diagonal $cd$, including the probe as transverse. Other nonselector wedges give $-a^2/D$; selector wedges give zero. Eigenvectors may all be chosen simple, so the operator bound is attained on actual planes. This recovers (21a,c,d), including $a^2/D=1/3+c^2$, the center and flat edge. In particular the tilt cannot be omitted even though the half-radius samples give (21a) exactly. §7 also differentiates the six-metric directly.

The canonical metric is $M_*^2$ times the dimensionless one, so the extra test is $8\pi|\mathcal K|/P^2$, not $|\mathcal K|/P^2$. At $u=1/2$, $\rho\partial_r v=-16v/9$; at $P=15$ the two mixed tests are about .06497 and $3.271\cdot10^{32}$ and the spatial ones exceed .0372. Maximizing $W^2=4z^3(z-1)e^{-2z}$ gives $z=(3+\sqrt3)/2$, not necessarily the worst section. Evaluating there already gives .03649 and .02374 at the two-sample replacements, versus .009137 and .008177 at half radius. For all radii, bound every positive term with $D\ge3a^2-\epsilon^2/e^2$, $W\le M$, $v\le1/e$ and subtract only $1/3$ in the radial term. The exponential series tail after degree 26 is below twice term 27 on $[1,2.37]$; the resulting lower and upper tests agree with the brackets $(2.32287,2.32288)$ and $(8.49987,8.49995)10^{33}$. At $P=85,5\cdot10^{18}$ these upper bounds give less than .0081 and .0086. Not least scales. For fixed loading the mixed term needs $\mathscr L$ of at least order $\rho^{-2}$, and the bound suffices in order.

**v8M2, v8P2 / P12t.31–31a — pass, lines 692–713.** Put $Q=P^2/(800\pi)$, $\delta=Q-1/3$, $k=\epsilon/\rho$. At $\delta\le0$ the center alone excludes positive loading. For fixed $Q>1/3$, multiplying the mixed upper test by $D^2$ gives $3k^2M^2\le9Qa^4+3a^4$ at the gradient peak. Every fixed positive ratio below this ceiling on $k$ works eventually: $D=3a^2+O(\rho^2)$ uniformly and $cd=O(\rho)$. Keep $h=10^{-22}$ and the unsigned fields from (20b), shrink the probe subtraction and rebuild (11) before either sign. This preserves positivity, the slab minimum and exact cancellation. In (21) only $2/P^2$ persists, below .01. The point formula gives the limiting supremum divided by $\mu^3$ as $\mathcal I_v a^2\sqrt{3Q+1}/(480\cdot10^{12}M)$. At $P=40$ I get $6.60954\cdot10^{-22}$ in these units, not the coefficient per $\rho^3$ in [5]. The trial $k=10^{-6}$ passes: $D>2.99\cdot10^{-6}$ gives $d^2<.22$ and $a^2/D+cd<.335$. Its point signal is about $3.87\cdot10^{-59}$. Inequality (10a) and $d_+>119$ give the same order uniformly for any shrinking-aperture probability, not the same constant. Without these extra constraints the launch ceiling and fixed (20b) give quadratic order. Neither limit concerns one fixed law or proves attainment.

**v8E1, v8E2 / P12t.31b–c — pass, lines 714–740.** For $0<\delta\le1$ the mixed shell bounds $k$ uniformly; an interior tilted shell bounds $k^2\rho$ by a constant times $\delta$. A small constant times $\min(1,\sqrt{\delta/\rho})$ satisfies both inequalities since $D\ge2a^2$ eventually and both positive tilted costs fit. For $\delta/\rho\to\lambda>0$ finite, divide the tilted test by $\rho$: its leading maximum is $k^2Z/(3\sqrt3 a^3)$ where $Z=3\sqrt3 e^{-3}/2$ occurs at $z=3/2$ by $3/z+1/(z-1)=4$. Intersect with $k_0=\sqrt2 a^2/M$. This also shows why simply sending $Q$ down to the floor in the fixed-budget limit is invalid.

At $\lambda_0=k_0^2 e^{-3}/(2a^3)$ write $k=k_0(1+\theta\rho)$, $\delta=\lambda_0\rho+\nu\rho^2+o(\rho^2)$. The first radial term has limiting maximum $2/3$ before subtraction, hence radial slope $4\theta/3$. In the tilted cost divided by $\rho$, the only linear terms are twice $\theta$ times the leading function and $k_0^2 v^2/(9a^2)$. The maximizer tends to $z=3/2$: use compact $u\in[0,1]$, uniform expansion and the unique separated leading maximum. Bounding the correction between evaluation at the old and perturbed maximizers gives $2\theta\lambda_0+C_t$, $C_t=k_0^2e^{-3}/(9a^2)$. Strict inner slopes work and larger slopes cannot regain feasibility since the two tests in (21e) tighten with $k$. Thus the limiting relative slope is $\min(3\lambda_0/4,(\nu-C_t)/(2\lambda_0))$. At zero second coefficient this is $-a/9$; equality of the two slopes at $\nu=C_t+3\lambda_0^2/2$ does not order higher terms. §7 tests both contacts separately at $\rho=10^{-16}$, avoiding binary cancellation. The expansions, not these samples, establish (21h).

## 2. R21v9M2 · separate journal test, not an error in v9

**The proposed cylinder limit holds; none of the three explicit launch passes survives this stronger test.** Retain the same momentum and budget but require all planes throughout $|t|\le\rho$, $d_A\le\rho$. Write $T=t/\rho$, $Y=(\mathbf x-A)/\rho$, $A_c(s)=sE(1-s^2)$ using (3), $M_2=\max|A_c''|$. Equation (8) is $U=\rho\langle A_c(T+n\cdot Y)\rangle$ for uniform $n$ on the unit sphere. In Euclidean base coordinates $(\sqrt3 at,a\mathbf x,\psi)$ the Hessian is $\langle A_c''\,l l^\top\rangle/(a^2\rho)$, $l=(1/\sqrt3,n,0)$. Since $\langle l l^\top\rangle=\operatorname{diag}(1,1,1,1,0)/3$, its operator norm is at most $M_2/(3a^2\rho)$, attained at $Y=0$. Put $f=\epsilon U$, $w=\sqrt{1-|\nabla f|^2}$ in these coordinates. With $\partial_0$ along the rescaled time coordinate, the conformal graph shape operator is
$$
-w^{-1}\left[\Omega(\mathrm{Id}-df\otimes df)^{-1}\operatorname{Hess} f+(\partial_0 f/\sqrt3)\mathrm{Id}\right].
$$
At the center the spatial eigenvalue is repeated three times and equals $-\epsilon(\Omega A_c''+a\rho A_c')/(3a^2\rho w)$. Its plane costs $1/3$ plus its square. Testing a maximizer of $|A_c''|$ therefore forces $\epsilon\le(3a^2\rho\sqrt\delta/M_2)(1+O(\rho))$. Conversely on this scale $|\nabla f|=O(\epsilon)$, $w=1+O(\epsilon^2)$ and all principal magnitudes are bounded by $\epsilon M_2(1+O(\rho))/(3a^2\rho)$ by the Hessian estimate. Reducing the trial ratio by a sufficiently large constant times $\rho$ in relative terms puts **every** product within $\delta$; rebuild as in §1. Thus $\sup\epsilon\sim3a^2\rho\sqrt\delta/M_2$ uniformly for $0<\delta\le\delta_{\max}$ with any fixed finite upper bound, even with (21). For a concrete countertest take $T=\sqrt{4/5}$ at $Y=0$: $A_c''=42\sqrt{500}\,e^{-5}$ and $A_c'=-39e^{-5}$. At the example drift $|\Omega A_c''+a\rho A_c'|>6$ using $e<2.72$. The necessary $\delta>(2k/a^2)^2$ fails for (20a) at 85, (20b) at $5\cdot10^{18}$ and the rebuilt $k=10^{-6}$ at 40. This concerns a stronger classical diagnostic only.

## 3. Scope, propagation and the source

**M3, v2M1, v6E1, v7M1, v7P1 / P12t.27 — pass, §§1–4, 6.** In [9] Challenge 8–48, 65–135, 140–185, 198–240 the cutoff need not be monotone. Comparison takes nonnegative drift, equal displacement and time derivative for arbitrary smooth global pairs, strict intermediate time and closed reach. The independent evolution takes any **real** drift but zero displacement and smooth compact velocity, requiring the equation only on the open slab. The third conjunct has one choice before both Boolean signs; positivity holds everywhere, the equations only on the slab. It includes the seed, plateau through $t<122$, launch and mark data, (14), point minima, off exclusion, positive-time reading through 120, signs, lower (10) and silence from launch. Not the upper estimate, response infimum, all-plane test, numerical loading, full Euler–Lagrange system, extension or detector. [10] Challenge 266–310, Main 1842–1960 exports comparison separately but assumes Inputs and positive magnitudes for the mission; it includes the general mixed bound and changes an exterior extension, not the solution on the slab.

I located all 45 named Main anchors in [1] §6. In particular [9] Main 4242–72 defines a cap, 6126–49 constructs the wave and data, 6443–44 and 6520ff. concern the final trim. Lines 7097–7152 use the preliminary cap instance for hypotheses, then choose the smaller drift, solve again and fix both loadings after bounding derivatives. Lines 7170–7238 assemble the root. The inverse longitudinal entries are $-1,-b,1-b^2$ and determinant $-1$; coordinate Ricci contracts as in §1. The flux multipliers simplify to $h\Omega^2$ and 1 against the operational inverse.

In (5) the spatial commutation subtracts the longitudinal derivative times $\nabla b$; the normal equation contributes minus the forcing and $-b_x$ times the normal derivative. The active positive overshoots change at $mI'-b,b$, not the inward signs. The current adds opposite longitudinal fluxes as in Main 227–231, 678–708. Squaring the positive part kills the derivative at a switch even at coincidence. Twice the spatial distance bounds the gap gradient, so contraction with the current is nonpositive on the active weight. Damping leaves strict bulk loss and the side and tip weights vanish. Continuity then gives comparison, not construction of a path. In (6) projection commutes with derivatives, not multiplication. Preserve the exact gradient row to cancel the free derivatives in the real pairing. One derivative for evolution and one for projection tail require two spare grades. Main 3124–42 and 3183–3201 extend in time before comparison. The collar cone stays between radii $R_0$ and $2D_{\rm box}-R_0$, including under negative-time dilation with squared residual factor. No support assertion for a Fourier projection is needed.

**M1, v3M1, v2M4 — pass.** Angular integration cancels the spherical Laplacian; the plateau primitive gives $1-at$. The odd integrand in (8) gives an even primitive and smooth lift; this formula need not persist outside the slab after trimming. Cancel the time factor in the formal sample only at positive time and radius. Incoming plus outgoing reach bounds mismatch radius squared by $134<289$ even on the aperture boundary. Only the launch velocity is radial: the opposite equal-radius mark at $x=-220$ is silent at the on center. Contact value is zero; first response infima from launch precede point arrivals by $\rho$. The latest central sample saturates both pointwise tests (strict on below $\rho$, off silent through $\mu-\rho$); the restricted moment $3\rho^2/32$ gives (10a). Projecting causal curves uses the reverse triangle inequality and $m\ge0$; the axial $m=-1/2$ would violate the increment condition. Unsquaring the launch bound needs nonnegative radius: $-1$ would falsely give 121 for flat point travel.

**P3, v3P3, v2P1, R2, R5, S10b/.6 — pass, §§4–5.3.** A flat residual from radius 18 has less than 21 remaining reach. Thus either both branches agree locally or the selector gate picks the required branch with zero derivative at fixed material argument. Both unwindowed subtractions in (11) cancel on the graphs. The probe subtraction interpolates squares, not amplitudes. The pullback is Ricci, not Einstein. In (15), vary before identifying material coordinates; Hessian symmetry cancels last-gradient derivatives against trace differentiation, leaving the target derivative including $-F'(\partial\psi)^2/2$. Both auxiliary forces vanish by (4); the Bianchi identity and invertible material Jacobian kill the other four. No nonlinear well-posedness follows.

With $(-+++)$, light speed and $\hbar$ one, $\ell_P^2=G_N$, four material scalars, one selector and one probe have coefficient $-M_*^2/2$ multiplying the kinetic contraction, $M_*^2=1/(8\pi\ell_P^2)$. No potential, cosmological term, free conformal species prescription, state, anomaly, finite curvature counterterm or reduction of order. Frame curvature scales as $L^{-2}$, stress in Planck densities as frame Einstein components divided by $8\pi\mathscr L^2$. The exterior density $3M_*^2 a^2/(L^2\Omega^4)$ has infinite proper-volume integral on each loaded slice, not finite ADM cost. Absent a matter realization, $G$ minus an assigned model term is a **residual**.

| Tensor and domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Each kinetic block and their sum in $g$, including off shell | yes | yes | yes | yes |
| Both slab $G[g]$ and zero Einstein residuals | yes | yes | yes | yes |
| Off $G[j]$, slab and natural continuation | yes | yes | yes | yes |
| On $G[j]$, both domains | no | no | no | no |
| Both continued $G[g]$ and prescribed $G[g]-T_E/M_*^2$ there | no | no | no | no |
| Unspecified operational matter, quantum split or associated residual | unknown | unknown | unknown | unknown |

Positive-target diagonalization gives null and trace-reversed timelike squares; observer density bounds flux by the half-sum-of-squares inequality. Separate conservation is unnecessary. A negative null sample excludes all four everywhere-valid tests by timelike limits; subtracting kinetic null stress cannot repair it.

## 4. Scales, cuts and collection

**M2, v2M2, v3M2 — pass, §§5.3–5.4.** The metric-jet calculation below includes the rotation terms. At mid-wall $b_y=-4\mu$ and $\Delta_\perp b=-8\mu/35$, giving $-4\mu^2,-16\mu^2-8\mu/35$ operationally and an additional $4a^2/\Omega^2$ for the same Einstein null vector. At quarter time the transverse conformal correction is $(\log\Omega)'b_y$. At quarter wall radius the unshifted Ricci evaluated on the moving normal and axial vector costs $ba^2/\Omega^2$ before subtraction. The axial correction is $a^2/\Omega^2-3ab_x/\Omega$. Peak $2\mu<1$ removes the large branch of (20); first $\mu<2\cdot10^{-7}$, then $B_{\rm w}>13.89$. Thus $\mu<7.2\cdot10^{-8}$ necessarily, $<2.25\cdot10^{-9}$ with the entry budget. Not global wall extrema. Projection onto the constant and normalized first angular moment in (8) gives the exact off norm, attained at the center at reciprocal argument $(3+\sqrt7)/2$. Rank-one subtraction forces $\epsilon<.003137$; the upward-rounded right sum bounds $\mathcal I_v<.14887$, hence the universal $5.05\cdot10^{-29}$ ceiling, not claimed attainable.

**v2E1, v3P4, v3P5, v3M3 — pass.** The launch cost $1.9785$ strengthens to $>615$ at the origin taper. At fixed ordinate 332.6 the cap transition is above 11, where reflection permits sharp midpoint replacement. The pre-trim time derivative is $a(t/332.6-1)/2$ and the final derivative magnitude about 1454.67. Thus the $4.72\cdot10^{-36}$ point ceiling and gains above 34 and 82 concern (12) with the specified extension, not equality of loadings alone.

The frame costs $1348,1608,1316$ plus conformal variation fit 1700; converting both slots gives $9(1700)1.002^2+6a^2<16000$. The third shift partial estimate $2\mu(20000+600/17+12/17^2)<10^{-6}$ holds throughout the sufficient range. Each differentiated advection coefficient repays the extra derivative with the spatial weight. Orthogonal zero-order outputs give $\sqrt3$; ten indices give growth factor $1/2+\sqrt{10}(3+4\sqrt3)<33$ for one unit. Twice the squared Fourier weight minus the isotropic squared weight is $1+\sum_i(\rho\xi_i/4)^4$; the reciprocal gradient pole is integrable. Thus the energy coefficient below 6.4 gives row bound $4(6.4)/\sqrt\pi<15$, displacement below $4\rho$, and trim cost $8000\rho$, allowing 17. The differentiated selector quotient and trim cost below $10^7$. The (20b) entry costs $(3.04,1,2.89)10^{-8}$ each fit $a^2/32$. Slab minima are $h\simeq3.125\cdot10^{-44}$ and $10^{-22}$; probe infimum $1/1.001^2$, whole-target infimum zero. No small Newton coupling follows.

**P1, v2P2, v5P1, R3, S10d/.1 — pass.** At $\mathscr L=3\cdot10^{17}$ both laws simultaneously pass (21): central $2/225$, off normal below $5.59\cdot10^{-41}$, mid-wall operational null magnitude below $1.28\cdot10^{-48}$ and density smaller; absolute derivatives and point values in §7. They still fail both uniform relative tests since squared logarithmic slopes dominate with inverse fourth powers near the respective edges. No ratio at zero. Launch normal half-square integrated against proper spherical volume gives the stated probe energy; material subtraction compensates it. Not a particle count or a detector threshold.

**v2P4, v3P2 — pass, §5.1.** At $B$ the untapered polar primitive gives $sS(t-10)$, saturated at 11 before the pulse. Changing setting also changes distant initial data. Local polarity reflection preserves stress. The operational gap $L\mu$ is 150000 Planck times here; Einstein clocks multiply increments by $\Omega$, fixed interior coordinates also require $\sqrt{1-b^2}$. The timelike rider misses both centers by $\mu/2>\rho$. No late decision or recording mechanism.

**P2, v2M3, v2P3, R4, S10.7 — pass, §5.6.** Longitudinal saturation excludes timelike competitors on every axial subinterval. Both affine elements $dt,\Omega^2dt$ reach finite cuts on the slab: incomplete, smoothly extendible. Bounded speed gives Cauchy slices; the finite-time logarithmic time-speed estimate excludes interior geodesic ends. Conserved tail momenta and positive scale floor give two-sided causal completeness of the natural metrics. Only then use [11] for same-dimensional continuous inextendibility, not spacelike completeness. At 123.25 the continued Einstein null sample is about $-2.48352$. The complete axial integral leaves $-2\int(\Omega')^2/\Omega^4\,dt$ after the vanishing boundary term, not an on-shell ANEC violation. Reciprocal convexity bounds remaining length by $679.151439$ **within the retained-cone chart**. Separately the radius-2000 sphere has future expansions $-.001,-.003$, positive pairings with averaged mean curvature. [12] reverses both operator and contraction, preserving Ricci; for a time-oriented $C^2$ continuation require pointwise null convergence, a noncompact Cauchy surface and continuing achronality of that compact spacelike sphere. Future null incompleteness then need not concern the axis. Neither test rules out arbitrary extensions.

**v5M1, v5P2 — pass, §5.8.** The analytical box still clears its sides at 120.5 beyond the formal cutoff, forcing squared mismatch radius at most $158.36<289$ for the untrimmed translate. Time integration adds a radius factor; the distance drop lies in $(.99\mu,\mu]$. The bounded derivative in (23) gives $O(\epsilon\mu^4)$ contrast, attained in order for constant and quadratic plateaus with opposite signs. Linear weighting cancels under operational averaging, not under Einstein weighting $T_{\rm sample}-aT_{\rm sample}^2$. Uniform derivative convergence forces proportionality to time on the open diameter under pointwise little-oh there. At one mark the shifted Taylor base dominates in modulus, but a smooth flat addition supported on the right still meets only the off packet.

**v5M2, v5P3, v6M1, v6P1 — pass, (24)–(27).** The positive cosine moment leaves the sine-over-distance factor. The absolute lower endpoint gives sinc in (25), so a small smooth radial bump multiplies by a positive number; signs at .04,.05,.06 are negative, zero, positive. One probability along accumulating drifts forces an entire axial function constant and hence zero by real decay. Positivity at zero translation forces boundary concentration at .05. Differentiating the ODE gives coefficient $4j_d+6$ at derivative order $j_d$; integrating (27) propagates strict alternating signs through $\pi^2$ for positive orders. Triangular moments fix uniform longitudinal projection but not azimuth. Smooth densities approach only from larger radii.

**v6M2, v6P2, v7M2, v7P3 — pass, (28)–(29).** The derivative numerator $\mathsf k x\cos(\mathsf k x)-\sin(\mathsf k x)$ is positive for offsets $[-.025,.0249]$. Strict concavity on $[.0248,.025]$ makes the last forward mean strictly decreasing. The complementary sine product exceeds 1.04 on the lower bracketing chord and is below .982 on the upper against cosine above .999. For $R\le.024998$, if $d_->120.0249$, both distance endpoints are bounded by the forward ones, strictly off the tip. Interpolate and average the decreasing derivative: compare **normalized slopes**, not unequal drops. Only the forward atom cancels at contact; just above, smooth interior bumps mix to zero. Within that radius cap positive mass must have $d_->120.0249$ and $d_+>120.0249-\mu$, delaying fresh on-center return past $120.0498-\mu$. At contact the return is $120-\mu+2R_\mu$. Outside the cap the center and $-.0255e_1$ give opposite signs yet both returns equal $120-\mu$.

**v7E1–E3 — keep separate.** The two-stream cost and critical delay body [3–5] are not v9 results. At the assumed first-eigenvalue threshold only the rotational average is fixed. [22] permits $s=1,p=4$ on the bounded convex Lipschitz interior with connected exterior; its positivity theorem excludes resonance. Linear boundary decay via the supporting-plane parabola and interior gradient bounds justify the flux argument for bounded forcing. Boundary bumps cost $O(r_b^2)$ at radius $r_b$; a projected disk lifts near a circle covered by $O(1/r_b)$ balls. Thus the meridian mass bound is linear. Independent separated angular distributions of dimension $d_a$ give dimension $1+d_a$ by the product cover and reverse mass bound away from the poles. No computed spectral threshold or transfer to a single drift inferred.

## 5. Primary comparisons and editorial requests

**M5, P4, v3P1 — pass.** I opened the primary editions at the locations in [11–22]. Vasilić [13] already has the same signature, Ricci sign (including the time entry following (10)), identity solution, unconstrained four-field Ricci target, negative kinetic action sign with $1/\kappa=M_*^2$, and invertible Bianchi inference. Nashed–Nojiri [14] v2 (3) changes the sign of the covariant variation from v1; v2 (14)–(15) uses four multipliers. Trace (16) with zero multipliers and potential and $2\mathcal G=M_*^2G$: the **plus** action coefficient is $-M_*^2\operatorname{Ric}$ without off-diagonal division in (19). No stability reliance on (21)–(22). The contribution is simultaneous positive reconstruction, not the one-metric device. Helset et al. [21] use a plus scalar kinetic sign, the same curvature order and massless external particles; (23) pairs curvature with momentum invariants, not a 1% threshold on a curved background.

Bär [15] uses past-directed time gradient and positive symbol on the covector cone of $dt$. The five-row least eigenvalue is $\xi_0+b\xi_1-|\boldsymbol\xi|$; flowing with $N$ gives orthogonal time coordinates if needed. Smooth global hyperbolicity and spacelike Cauchy data suffice for linear evolution. Earlier-slice energies give the strict intermediate forcing inference, not closed support alone. Alcubierre [16] has moving center, ADM shift $-b$, opposite extrinsic curvature and stress factor $1/(8\pi)$ in gravitational units. Low [17] fixes causal equations and compares maximal developments outside the decision region; projected constraint sources do not give full scalar Cauchy data. Kuchment–Kunyansky [18] differentiate time times normalized mean for displacement, unlike velocity data. Kuznetsov [19] gives the undivided Helmholtz multiplier; do not divide at zero. Kow et al. [20] discuss congruent copies of a domain, not weighted axial translates. No priority inference.

**M4, P5, v2E2, S08e/S10e/.8 — pass.** One key, numbered references, explicit scope and scales; separate drift increment and path, intermediate time and field, chart and clock measures, box and material block. **R6, R7, S10a/.2:** decline round completion and a cosmology merger on full Euclidean slices with distinct classical matter. **R9, S10c/.3/.10:** title, abstract and §5.7 distinguish this from stationary walls, cosmology and pipeline claims. **S11a,b/S10.9:** no anomaly prescription, reduction of order or Jordan-matter premise here; sibling cosmology editions unchecked. No disposition change to R10–20, R22–24, S01–04, S05b–d or S08a–d.

## 6. Ordered evidence and release holds

**R21v9M1 — minor historical clarification, not a mathematical objection.** At [1] line 1024, “the selector taper not assessed by the v2 physics report” is too broad. [23] line 84 explicitly bounds the taper slope and differentiated average for the sufficient upper estimate. What that report did **not** assess is the origin **lower** bound $|q_t|>615$ and consequent recipe ceiling (P12t.13), precisely the distinction in [23] journal lines 95–99, 202. Name that bound instead of the taper generally. Preserve both historical reports.

**M3, M6, P6, v3M4, v5M3, v8M3, S05a analogue, S12b/S10.4 — static pass through v8, no register endorsement.** I compared anonymous HTTP bytes and commit metadata [24]. In publication order, SHA-256 prefixes:

| Version | Commit / immediate parent | Draft digest | Reports added |
|---|---|---|---|
| 1 | a1d557c7 / 8c403a4e | 3edc85796c347a6e | 1–2 |
| 2 | 765f4876 / 1e9312c8 | f6cfc38a83a70756 | 3–4 |
| 3 | 39b544fb / adfb82e9 | 939c8f749dc31a66 | 5–6 |
| 4 | e86e4b11 / eab1c140 | 0929bb01ef70c825 | none |
| 5 | 87deb285 / 47f542b5 | 8b9dbe44f9723e4c | 7–8 |
| 6 | d0988fe5 / 9865df7e | 0e823e30e2a19ec1 | 9–10 |
| 7 | bb2b9a66 / 44bd2609 | f0b4004bce5d8b26 | 11–12 |
| 8 | dc8537a9 / 782528a4 | bddbaf85d87ff993 | 13–14 |

From v2 each immediate parent held the prior draft. Public main and the original read-only draft returned v8, **not v9**. The fourteen v8 report hashes match [1] and both local sets. Both Challenge/Main pairs match backfill. I compared all 18 raw public export files per revision v3–8 to v8 (directory API requests partly denied, raw files available); v8 matches both local sets. Seven inputs per project matched both checksum and receipt maps. The definitions from Pulse through Loaded match across both Challenges and Mains after comment and whitespace removal, and each root header matches its Main. SHA-256 in Challenge, Main, receipt order:

- 162 `Mission.one`: `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0`, `c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c`, `657195baa586f30cb4abafb035beb5fcc9fea7d7753a491b664412da7a640b70`.
- 177 `Mission.positive_realized`: `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679`, `95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66`, `ed9b4faa457d8650df3ffcb63c30e7b1f6c526de678da2debc87e0722b3d04ce`.

Both plain receipts record accepted exit 0, nanoda and lean-default, run file and matched build sidecar. Comparator Challenge vs Main for only the named root, permitting Classical.choice, Quot.sound and propext. The Challenge hole is a specification, not a proof. The receipts are unsigned, not historical import inventories [25].

**v7M3, v7P4 — attribution repaired, not replayed.** The v1 reports [26] give outcomes, not operation types. [8] records 12 December 2026 UTC 07:18:23.223 as check error 195, 07:19:19.921 and 08:48:04.821 as proved submissions 196 and 208. Receipt starts 07:19:42.429 and 08:48:09.975 are consistent, not evidence of the attempt types. Main 901 in [10] uses symmetry; this neither recovers a failed input nor indicates a rejected submission. The lesson digest is not a source digest.

**v2P5, v3P6, v6E2, R1 — open.** Both toolchains Lean v4.35.0; identical package arrays. All nine full resolved pins matched public commit metadata: Mathlib 56a005855e, plausible dfa4f38190, LeanSearchClient d6b4c7be5b, importGraph a41f0e9a4d, proofwidgets df72b022e5, aesop 4a174c490d, Qq dce0ad79c4, batteries 66e469188f, Cli c24fe6078c (full pins [9–10]). Mathlib tag, requested SHA, resolved rev and reported export heads agree. Lake at the release tag [27] compares requested hash to inputRev v4.35.0 before overrides, enough to warn. The pinned Mathlib transition matches (3). Check 195 source and full diagnostic, original logs, checkouts, overrides and caches are internal-only or unavailable, not replayable from these exports. Obtain those records separately. Require authorized independent clean replay of both exact roots with hashes, actual checkouts, overrides, tool and checker versions, configurations, logs, exits and warning analysis. This would not prove historical imports.

**R21v9M3, v2M5, P7, S12a,c/S10.5, R8 — release hold.** Check public v9 and both report hashes against the published parent and history through release. Reconcile a distinct same-digest physical-relevance assessment and independently run calculation; no such clearance is claimed here. Require dated **human QFT-on-curved-spacetime specialist assessment before submission**, including kinetic interpretation, scope of (21b–h), acquisition and extensions. Dispose of objections individually. Reassess changed bytes, without transferring earlier approvals.

## 7. Independent runnable calculation

Save the block as `pulse.js`; command `bun pulse.js`. Executed as isolated JavaScript in Bun 1.5.0 without imports, external inputs or evidence code. The spacetime test sets the shift to zero by a constant shear and scale to one by constant rescaling at the evaluation event. Its jet vector is four shift first derivatives, log-scale rate and acceleration, then ten symmetric shift second derivatives. The code differentiates the lowered connection, including the term from lowering **after** differentiation. Singles and pair sums span the linear second-jet and quadratic first-jet tests by polarization, with exact small dyadics. The target test uses time, three spatial axes, probe, selector. Loaded speed equals slope magnitude in the six examples, with arbitrary mixed spatial jets and symmetric third jets obeying the wave trace. It compares all bivector entries, not just diagonal sections; these samples do not prove the general identity.

Floating output: radius floor, $M,Z$, central ratio and off and wall bounds. Then two rows per law (20a), (20b), rebuilt $k=10^{-6}$ at 40: point estimate, launch energy and absolute derivative pair at the common reference $\mathscr L=3\cdot10^{17}$; signed mixed and absolute spatial half-radius tests at the intermediate scale, signed mixed curvature at the gradient peak, overall upper estimate, signed peak-shell test at the intermediate scale and overall test bound at the sufficient scale. Use 40 for both test radii of the rebuilt law. Next: limiting ratio and point coefficient per $\mu^3$ at 40, $k_0,\lambda_0,C_t$, crossing coefficient and two slopes at zero. Next: two lobe maxima of $|A_c''|$ and cylinder ratio coefficients per $\sqrt\delta$ and at 40. Last three rows: second budget coefficient, radial and tilt contact slopes for $\rho=10^{-16}$ using 74-place fixed point, ternary search on $1\le z\le5$ and bisection. For the cylinder search use $A_c''=W(z)(2z^2-6z+1)$ on the positive half with $z=(1-s^2)^{-1}$. Its stationary polynomial in $x=z-1$ is $-4x^4+16x^3+8x^2-12x-3$: at most two positive roots by sign changes, one in each lobe by the endpoint zeros and decay. Decimal searches, midpoint quadrature and printed floats are illustrative, **not** certified enclosures.

~~~js
const rng=n=>Array.from({length:n},(_,i)=>i), eq=(a,b)=>{if(a!==b)throw Error([a,b])};
const d=(i,j)=>+(i===j), sum=(X,f)=>X.reduce((s,x)=>s+f(x),0);
// g at the point is diagonal; p and q take the derivative slots first.
function curvature(g,p,q){
  const I=rng(g.length);
  const C=(l,i,j)=>(p(i,l,j)+p(j,l,i)-p(l,i,j))/2;
  const D=(x,l,i,j)=>(q(x,i,l,j)+q(x,j,l,i)-q(x,l,i,j))/2;
  function part(l,i,j,k){
    return D(j,l,k,i)+sum(I,m=>(C(l,j,m)-p(j,l,m))*C(m,k,i)/g[m]);
  }
  return (l,i,j,k)=>part(l,i,j,k)-part(l,i,k,j);
}
function spacetime(z){
  const I=rng(4),S=[1,2,3],g=[-1,1,1,1],T=i=>d(i,0),X=i=>d(i,1);
  const b=z.slice(0,4), w=z[4],w2=z[5],H=I.map(()=>I.map(()=>0));
  let n=6;for(const i of I)for(const j of I)if(i<=j)H[i][j]=H[j][i]=z[n++];
  const p=(r,i,j)=>-b[r]*(X(i)*T(j)+T(i)*X(j));
  const R=curvature(g,(r,i,j)=>p(r,i,j)+2*w*T(r)*g[i]*d(i,j),
    (r,s,i,j)=>(2*w2+4*w*w)*T(r)*T(s)*g[i]*d(i,j)+2*w*(T(r)*p(s,i,j)+T(s)*p(r,i,j))
      +2*b[r]*b[s]*T(i)*T(j)-H[r][s]*(X(i)*T(j)+T(i)*X(j)));
  const Ric=(i,j)=>sum(I,k=>R(k,i,k,j)/g[k]);
  const K=(i,j)=>(b[i]*X(j)+b[j]*X(i))/2, O=(i,j)=>K(i,j)-b[i]*X(j);
  eq(Ric(0,0),-H[0][1]-sum(S,i=>sum(S,j=>K(i,j)**2))-3*w2-b[1]*w);
  for (const i of S){
    eq(Ric(0,i),(sum(S,j=>H[j][j])*X(i)-H[i][1])/2); eq(Ric(i,0),Ric(0,i));
    for(const j of S)eq(Ric(i,j),(H[0][i]*X(j)+H[0][j]*X(i))/2+
      sum(S,k=>K(i,k)*O(k,j)-O(i,k)*K(k,j))+(b[1]+2*w)*K(i,j)+d(i,j)*(w2+b[1]*w+2*w*w));
  }
  if(!w&&!w2){const A=b[2]**2+b[3]**2;
    eq(Ric(0,0)+sum(I,i=>Ric(i,i)*g[i])/2,-A/4);
    for(const s of [-1,1])eq(Ric(0,0)+Ric(1,1)+2*s*Ric(0,1),-A+s*(H[2][2]+H[3][3]));}
}
for(let i=0;i<16;i++)for(let j=i;j<Math.max(5,i+1);j++)
  spacetime(rng(16).map(k=>+(i===k||j===k)));
console.log('26 x 16 Ricci');
function target(a,p,r){
  const D=3*a*a-p*p,g=[D,a*a,a*a,a*a,1,8],T=i=>d(i,0),
    h=(i,j)=>g[i]*d(i,j)*(i!==5),H=(i,j)=>T(i)*r[j]+T(j)*r[i];
  function J(i,j,k){const [x,y,z]=[i,j,k].sort();
    if(x||z>3)return 0;if(!z)return 12;return y?y+z:0}
  const B=(x,i,j)=>-p*(H(i,x)*T(j)+H(j,x)*T(i));
  const R=curvature(g,(x,i,j)=>B(x,i,j)+2*a*T(x)*h(i,j),
    (x,y,i,j)=>6*a*a*T(x)*T(y)*h(i,j)+2*a*(T(x)*B(y,i,j)+T(y)*B(x,i,j))
      -p*(T(i)*J(x,y,j)+T(j)*J(x,y,i))-H(i,x)*H(j,y)-H(i,y)*H(j,x));
  const wedges=rng(6).flatMap(j=>rng(j).map(i=>[i,j]));
  const L=(i,j)=>a*p*H(i,j)/D;
  for(const [i,j] of wedges)for(const [k,l] of wedges)
    eq(R(i,j,k,l),-a*a/D*(h(i,k)*h(j,l)-h(i,l)*h(j,k))+3*a*a/D*H(i,j)*H(k,l)
      -L(i,k)*h(j,l)+L(i,l)*h(j,k)+L(j,k)*h(i,l)-L(j,l)*h(i,k));
}
for(const a of [1,2])for(const r of [[0,0,0],[3,0,0],[-1,3,-5]])target(a,a,[0,...r,0,0]);
console.log('6 x 225 target');
const {PI,sqrt,exp,abs}=Math, out=(...xs)=>console.log(xs.map(x=>x.toPrecision(11)).join(' '));
const a=.001,m=5e-13,rho=m/10000,L=3e17,zp=(3+sqrt(3))/2,
  W=z=>2*sqrt(z**3*(z-1))*exp(-z), M=W(zp), Z=W(1.5)*exp(-1.5);
const avg=f=>sum(rng(8192),i=>f((i+.5)/8192))/8192;
const I=avg(u=>exp(-1/u)), E=avg(u=>u*u*exp(-2/(1-u*u)));
out(sqrt(800*PI/3),M,Z,2/(rho*L)**2,3*a*a/.879**4/L**2,(16*m*m+8*m/35)/L**2);
for(const [e,Y,X] of [[a/sqrt(32*(1+1e36)),8e17,1.7e18],[1e-5,6e34,1e35],[1e-6*rho,8e17,8e17]]){
  const D=z=>3*a*a-(e*exp(-z))**2, K=z=>3*(e*W(z)/rho/D(z))**2-a*a/D(z);
  const hi=Math.max(a*a/D(1)+e*e*M/Math.E/rho/D(1)**1.5,3*(e*M/rho/D(1))**2-1/3);
  const scale=t=>8*PI/(t*rho)**2;
  out(e*rho*rho*I/(4*(120-m)),e*e*L*rho**3*E/4,e/Math.E/L,2*e/Math.E/rho**2/L**3);
  out(K(4/3)*scale(Y),a*a/D(4/3)*scale(Y),K(zp),hi,K(zp)*scale(Y),hi*scale(X));
}
const k0=sqrt(2)*a*a/M, lambda=k0*k0*Z/(3*sqrt(3)*a**3), C=k0*k0*exp(-3)/(9*a*a),
  k40=a*a*sqrt(1+3*40**2/(800*PI))/M;
out(k40,k40*I/480e12,k0,lambda,C,C+1.5*lambda**2,3*lambda/4,-C/(2*lambda));
// For the separate cylinder: maximize abs(A'') on its two nonzero lobes.
const A2=z=>2*sqrt(z**3*(z-1))*(2*z*z-6*z+1)*exp(-z);
function peak(l,r){for(let i=0;i<100;i++){
  const x=(2*l+r)/3,y=(2*r+l)/3;if(abs(A2(x))>abs(A2(y)))r=y;else l=x;
}return abs(A2((l+r)/2))}
const z0=(3+sqrt(7))/2, M2=Math.max(peak(1,z0),peak(z0,32));
out(peak(1,z0),peak(z0,32),3*a*a/M2,3*a*a*sqrt(40**2/(800*PI)-1/3)/M2);

// Independent finite-rho contact estimates in decimal fixed point.
const Q=10n**74n, mul=(x,y)=>x*y/Q, div=(x,y)=>x*Q/y;
const square=x=>mul(x,x), N=x=>Number(x)/Number(Q);
function root(x){let y=x+Q;for(;;){let z=(y+div(x,y))/2n;if(z>=y)return y;y=z}}
function negExp(z){let s=Q,u=Q;for(let i=1n;u;i++){u=mul(u,z)/i;s+=u}return div(Q,s)}
function shell(z){const v=negExp(z),w=2n*mul(mul(z,root(mul(z,z-Q))),v);return [v,w]}
const af=Q/1000n,rf=Q/10n**16n,af2=square(af),D0=3n*af2,wp=shell((3n*Q+root(3n*Q))/2n)[1];
const ratio=div(mul(root(2n*Q),af2),wp),l0=div(mul(square(ratio),negExp(3n*Q)),2n*mul(af,af2)),
      ct=div(mul(square(ratio),negExp(3n*Q)),9n*af2),cross=ct+3n*square(l0)/2n;
function contact(nu,tilt){
  const delta=mul(rf,l0+mul(nu,rf));
  function cost(q,z){const [v,w]=shell(z), k=mul(ratio,Q+mul(q,rf)), D=D0-square(mul(mul(k,rf),v));
    const b=div(af2,D),c=div(mul(mul(k,rf),v),root(3n*D)),d=div(mul(mul(root(3n*Q),k),w),D);
    return (tilt?b+mul(c,d):square(d)-b)-Q/3n-delta}
  let lo=-Q/1000n,hi=-lo;
  for(let i=0;i<65;i++){
    let q=(lo+hi)/2n,l=Q,r=5n*Q;
    for(let j=0;j<130;j++){let x=(2n*l+r)/3n,y=(l+2n*r)/3n;
      if(cost(q,x)<cost(q,y))l=x;else r=y}
    if(cost(q,(l+r)/2n)>0n)hi=q;else lo=q;
  }
  return N((lo+hi)/2n)
}
for(const nu of [0n,cross,2n*cross])out(N(nu),contact(nu,false),contact(nu,true));
~~~

Observed output:

~~~text
26 x 16 Ricci
6 x 225 target
28.944050182 0.79842975183 0.12935059796 0.0088888888889 5.5837150225e-41 1.2698412699e-48
1.3672158809e-58 2.2405109369e-78 2.1677503959e-40 1.9268892408e-42
0.0091369307565 0.0052359877560 2.3228752859 2.3228752859 0.036487639667 0.0080803077463
7.7341409660e-42 7.1696349980e-45 1.2262648039e-23 1.0900131590e-25
0.0081766315186 9.3084442367e-37 8.4998725729e+33 8.4999442708e+33 0.023736121983 0.0085450759927
3.8670704830e-59 1.7924087495e-79 6.1313240195e-41 5.4500657951e-43
-0.0040861542750 0.0052359877560 -0.12083664380 0.33333333333 -0.0018980975622 0.0052359877560
0.0000021364822285 6.6095418908e-22 0.0000017712435679 0.000078098578816 1.7355239737e-8 2.6504321756e-8 0.000058573934112 -0.00011111111111
2.3751199462 6.4107878036 4.6796120725e-7 2.5771301315e-7
0.0000000000 0.000058573934112 -0.00011111111111
2.6504321756e-8 0.000058573934112 0.000058573934112
5.3008643513e-8 0.000058573934112 0.00022825897933
~~~

## 8. References and evidence revisions

1. [Candidate v9](positive-pulse-realization.md), exact SHA-256 in marker and abstract. Remaining short digests below are SHA-256 prefixes.
2. [Six-draft review](../../logs/002-six-draft-review.md) 4003a69e8c5803a2 and [request register](../../logs/003-review-requests.md) f7b883ed06451fad.
3. [V8 correctness](positive-pulse-realization.review13.md), §§1–7, cc615afd2bc50f23dd206a6e5be31d59d63a6dd4304ff7d400ea8ff6a664b450.
4. [V8 physics](positive-pulse-realization.review14.md), §§1–6, c2c46491662c4498c811555e43ff2f40b9708f35ade377d625cd051a5740e7d0.
5. [1 January 08:00:03](../../logs/20270101T080003Z.md), lines 21–78, 177–245, ef528eecff1c75bb.
6. [09:00:03](../../logs/20270101T090003Z.md), lines 12–20, 105–138, 886583138e147344.
7. [10:00:03](../../logs/20270101T100003Z.md#pulse-crossover), lines 140–142, 16fbb71e04f851fc.
8. [31 December internal reconciliation](../../logs/20261231T160003Z.md#L209-L219), lines 209–219, 530e4d5e01b77aea.
9. [177 public export](https://github.com/benbromhead/alcubierre_metric/tree/dc8537a9c0754a6eb188a0e3c7d9fe8cf676eb85/research/proofs/positive-pulse-realization): [Challenge](../proofs/positive-pulse-realization/Challenge.lean), [Main](../proofs/positive-pulse-realization/src/Main.lean), [pins](../proofs/positive-pulse-realization/lake-manifest.json), [receipt](../proofs/positive-pulse-realization/receipts.json).
10. [162 public export](https://github.com/benbromhead/alcubierre_metric/tree/dc8537a9c0754a6eb188a0e3c7d9fe8cf676eb85/research/proofs/intrinsic-causal-mission): [Challenge](../proofs/intrinsic-causal-mission/Challenge.lean), [Main](../proofs/intrinsic-causal-mission/src/Main.lean), [pins](../proofs/intrinsic-causal-mission/lake-manifest.json), [receipt](../proofs/intrinsic-causal-mission/receipts.json).
11. [Galloway–Ling–Sbierski v4](https://arxiv.org/html/1704.00353v4#S1), §1 Theorem 1 and extension definition before Definition 3.1.
12. [Kunzinger–Steinbauer–Vickers v2](https://arxiv.org/html/1502.00287v2#S1), Theorem 1.1, Remark 1.2(a,b), curvature conventions at end of §1.
13. [Vasilić v6](https://arxiv.org/html/1507.03093v6#S2), end I, II (1)–(6), Ricci after (10).
14. Nashed–Nojiri [v1](https://arxiv.org/html/2402.12860v1#S2.E3), [v2](https://arxiv.org/html/2402.12860v2#S3), II (3), v2 III (14)–(22).
15. [Bär v2](https://arxiv.org/html/1310.0738v2#S5), §1.1, Definition 5.1, Example 5.2, Theorem 5.3, Corollaries 5.4 (12), 5.5, Theorem 5.6.
16. [Alcubierre](https://arxiv.org/html/gr-qc/0009013), (2)–(10), (18)–(19).
17. [Low v1](https://arxiv.org/html/gr-qc/9812067v1#S2), (2.2)–(2.3), Theorem 2.4, after Corollary 2.5, §4 Corollary 4.1.
18. [Kuchment–Kunyansky v1](https://arxiv.org/html/0912.2022v1#S2.SS2), §2.2 (5)–(7).
19. [Kuznetsov v1](https://arxiv.org/html/2004.03433v1#S1), §1 (1)–(5).
20. [Kow–Larson–Salo–Shahgholian v2](https://arxiv.org/html/2204.13934v2#S2), Example 2.3.
21. [Helset–Jenkins–Manohar v2](https://arxiv.org/html/2210.08000v2#S3), (1), assumptions following the gauge transformations, (22)–(23) and text immediately following.
22. [Kow–Salo–Shahgholian v2](https://arxiv.org/html/2301.04965v2#S2.SS2), Theorem 1.1, Definition 2.1 and Proposition 2.2.
23. [V2 physics](positive-pulse-realization.review4.md#L84), 4bc41c86a84a08b3, §4 line 84; [28 December journal](../../logs/20261228T080002Z.md#selector-cost), 5aabd6f3c3e7f9fe, lines 95–99, 202.
24. [Pinned path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?sha=dc8537a9c0754a6eb188a0e3c7d9fe8cf676eb85&path=research/papers/positive-pulse-realization.md), [proof backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs), [v8 commit](https://github.com/benbromhead/alcubierre_metric/commit/dc8537a9c0754a6eb188a0e3c7d9fe8cf676eb85).
25. [Archive limits](../proofs.md#what-the-archive-establishes), lines 36–52.
26. V1 [correctness](positive-pulse-realization.review.md#L120-L123), a20f52a8b7ca03b5, lines 120–123; [physics](positive-pulse-realization.review2.md#L95-L100), f53eff67ff6e94e6, lines 95–100.
27. [Lean release tag](https://api.github.com/repos/leanprover/lean4/git/ref/tags/v4.35.0), [Lake Resolve lines 566–613](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/lake/Lake/Load/Resolve.lean#L566-L613), [Mathlib tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0), [SmoothTransition lines 34–41, 138–150](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L150).
