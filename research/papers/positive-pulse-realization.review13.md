<!-- review: correctness bddbaf85d87ff993d898a6a8776b5c884763ac9110a776b2adef9bc2df9b9535 -->
# R21 · Independent correctness review of *One positive kinetic law for a pulsed shift and four signed loadings*

## Abstract

**Agent verdict: the scoped mathematics passes; hold submission.** I obtained SHA-256 `bddbaf85d87ff993d898a6a8776b5c884763ac9110a776b2adef9bc2df9b9535` for v8 [1]. This is a classical six-field result on $(-1,121)\times\mathbb R^3$, slope $-10^{-3}$, $\rho=\mu/10^4$. The necessary $\mu<7.2\cdot10^{-8}$ is not the constructive range $0<\mu\le1.9\cdot10^{-12}$. At $\mu=5\cdot10^{-13}$, (20b) gives about $7.73\cdot10^{-42}$ on point. Radius 15 Planck lengths passes (21) at 1% and fails **both** additional plane tests. The replacements in §5.5 pass at the specified mark, not throughout the packet. At one drift the forward atom is the unique first contact; the delay claim needs the small aperture. The attempt attribution is now properly qualified. Public history checked through v7 only. No new root, replay, human review or submission approval here.

| Symbol | Meaning in this report |
|---|---|
| $j,g,b,N,\Omega,F,a$ | operational and Einstein metrics, shift, operational normal, conformal scale, $\Omega^{-2}$ and positive slope magnitude |
| $A,B,e_1,t,m,\mu,\rho$ | sender, receiver, forward unit vector, chart time, generic and on drift, packet radius |
| $U,q,h,\epsilon,\chi,\psi$ | flat wave, unsigned selector, selector weight, probe loading, selector and probe coordinates |
| $L,\ell_P,\mathscr L,M_*,P$ | physical chart unit, Planck length, $L/\ell_P$, reduced Planck mass, $\rho\mathscr L$ |
| $u,V,V',D,c$ | fractional launch radius, dimensionless launch profile, derivative in $u$, material time entry and $a^2/D$ |
| $E_0,E_r,\mathcal A,\mathcal B,\mathcal K$ | unit material time and radial vectors, two target curvature coefficients, sectional curvature |
| $Q,\kappa,M$ | permitted absolute target curvature, trial $\epsilon/\rho$, peak $\lvert V'\rvert$ |
| $R,R_\mu,\mathbf y,d_-,d_+,k,f_k$ | aperture budget, first contact radius, receiver offset, off/on distances, $20\pi$, $f_k(x)=\sin(kx)/x$ |

Equation numbers and other local symbols follow [1]. Request suffixes M/P/E have prefix R21. I treated [2–8] as claims to test, not approvals.

## 1. Formal scope, propagation and arrival

**M3, v2M1 — pass, §§1–4, 6.** Public [9–10] have matching definitions from `Pulse` through `Loaded` after stripping comments and whitespace; the two respective root declarations agree with their submitted headers. In [9] Challenge 8–48, 65–135, 140–185, 198–240 the longitudinal inverse is $(-1,-b; -b,1-b^2)$, determinant $-1$. Ricci has the contraction of §1. The two density fluxes reduce to $h\Omega^2 j^{-1}$ and $j^{-1}$. The selector derivative holds the material argument fixed; the gate interpolates squares, not amplitudes. Pulse permits a nonmonotone radial cutoff. Comparison is for nonnegative drift, equal displacement and time derivative, strict intermediate time and closed reach. Independent linear existence allows **real** drift but zero displacement, smooth compact velocity, equation on the open slab only. The third conjunct produces one tuple before both Booleans, positive for all material and selector arguments. It exports the data, plateau and calibration, clock, point minima and off exclusion, (9) on $0<t\le120$, signs, **lower** (10) and silence from launch. Not a detector, numerical loading, upper bound, normalized average, full Euler–Lagrange system, or continuation theorem.

I located the named Main declarations in §6. In particular 4242–72 define a cap, 6126–49 build the wave and data, 6443–44 and 6520ff. concern trimming, 7097–7152 take a smaller drift, solve afresh and choose the loadings after the gradient bounds; 7170–7238 assemble the root. The preliminary invocation at the cap extracts pulse and scale facts, not final-width estimates. [10] Challenge 266–310, Main 1842ff. require Inputs and positive loadings for the mission, not for comparison. Altering an extension is not nonuniqueness on the slab. The general mixed bound is exported there but only intermediate in [9].

**v6E1, v7M1, v7P1 / P12t.27 — resolved, (5)–(5a).** Along the transport the left endpoint, observation variable and right endpoint have velocities $mI',b,0$. The active outward derivatives are $mI'-b,b$; along the current multiply by the energy and add $+V_{\rm wave}Z_1,-V_{\rm wave}Z_1$ respectively, as in [9] Main 227–231, 678–708. The inward offsets have the opposite signs. Squared positive parts have zero derivative on the seams, also at coincidence. Substitution of normal and gradient evolution in the current cancels the free couplings, leaving the forcing with a minus sign and the coefficient costs bounded by three spatial-derivative bounds times the energy. The gradient of the positive gap has norm twice the distance; shrinking time dominates spatial flux. Damping leaves a strict bulk loss, zero initial data and side/top weights kill boundary terms, and interior vanishing reaches the tip vertically. This gives an enclosure, not a path.

For (6), projection commutes with differentiation, not products. The exact gradient constraint and real pairing cancel free derivatives; the displacement coupling is bounded. One evolution derivative plus one tail derivative explains the two spare grades. Smooth compact data supply summable differentiated Fourier bounds. Main 3124–42 and 3183–3201 use the wide time cutoff **before** flat comparison. The collar satisfies $r-|t|>R_0$ and $r+|t|<2D_{\rm box}-R_0$; dilation at negative times also squares the residual factor. Spatial truncation comes after the limit.

**M1, v3M1, v2M4 — pass, §3.** Integrating the angular Laplacian gives zero and the plateau primitive gives $1-at$. Oddness in (8) yields an even primitive and a smooth lift at the center; (8) is not an all-time identity after trim. Cancel the sample's time factor only for positive time and distance. Incoming plus outgoing reach forces $r^2\le 134<289$ even at the closed aperture boundary. Launch velocity alone is radial: the equal-radius point at $x=-220$ is silent at the on center time. First-contact value is zero; response infima from launch precede point minima by $\rho$. The latest central sample saturates both tests: strict on throughout iff radius $<\rho$, off silent throughout iff radius $\le\mu-\rho$. The restricted moment $3\rho^2/32$ gives (10a). Path projection uses reverse triangle inequality for transverse radii and $m\ge0$; $m=-1/2$ defeats the increment test. Unsquaring requires nonnegative launch radius: $-1$ would wrongly force the flat axial arrival to take at least 121.

## 2. Source, scales and extensions

**P3, v2P1, v3P3, R2, R5, S10b/.6 — pass, §§4–5.3.** Locally either the selector gate is constant at the chosen branch or both shifts and wave germs agree: flat residuals from radius 18 have less than 21 units to propagate. Neither subtraction in (11) is windowed. The pullback equals Ricci, not the Einstein tensor. Vary before substituting the identity material graph. In (15) Hessian symmetry cancels differentiated gradients against the trace derivative, leaving the target derivative, including $-F'(\partial\psi)^2/2$. Both auxiliary equations vanish, then Bianchi and the invertible material Jacobian kill the other four forces. This is not nonlinear well-posedness.

With $(-+++)$, light speed and $\hbar$ one, $G_N=\ell_P^2$, the four material fields, one selector and one probe have positive target and kinetic action sign $-M_*^2/2$, $M_*^2=1/(8\pi\ell_P^2)$. No potential, cosmological term, free conformal-species model, quantum state, anomaly, finite curvature counterterm or reduction of order. Orthonormal curvature scales as $L^{-2}$; frame stress in Planck densities is dimensionless frame Einstein tensor divided by $8\pi\mathscr L^2$. The exterior density $3M_*^2a^2/(L^2\Omega^4)$ integrates to infinity on each loaded slice; this is not ADM mass. Subtracting an assigned model term from $G$ without realizing the difference gives a **residual**, not additional matter.

| Tensor and scope | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Each kinetic block and total in $g$, including off shell | yes | yes | yes | yes |
| Both slab $G[g]$ and zero Einstein residuals | yes | yes | yes | yes |
| Off $G[j]$, slab and natural continuation | yes | yes | yes | yes |
| On $G[j]$, both domains | no | no | no | no |
| Both naturally continued $G[g]$ and prescribed $G[g]-T_E/M_*^2$ there | no | no | no | no |
| Unspecified operational matter, quantum split or corresponding residual | unknown | unknown | unknown | unknown |

Positive target diagonalization gives null and trace-reversed timelike squares and observer density bounding flux by the half-sum-of-squares inequality. One negative null sample rules out all four global tests by timelike limits. Subtracting positive kinetic null stress cannot repair it.

**M2, v2M2, v3M2 — pass, §§5.3–5.4.** §7 below uses lowered curvature, not a fitted stress formula. The mid-wall operational density and forward null samples are $-4\mu^2,-16\mu^2-8\mu/35$. The latter gains $4a^2/\Omega^2$ for the same vector in $g$. At quarter time the transverse correction is $\omega'b_y$; at quarter radius the unshifted background on the moving normal and axial vector contributes $ba^2/\Omega^2$ **before** subtraction. The axial spatial correction is $a^2/\Omega^2+3\omega'b_x$. Peak $2\mu<1$ excludes the large branch in (20); first $\mu<2\cdot10^{-7}$, then $B_{\rm w}>13.89$, giving necessary $7.2\cdot10^{-8}$ or $2.25\cdot10^{-9}$ under the entry budget. Not maxima. Projection on $1,\sqrt3\nu$ gives the sharp off gradient bound attained at the center at reciprocal argument $(3+\sqrt7)/2$. The inverse-background rank-one test forces $\epsilon<.003137$. Reciprocal Taylor truncation, increasing right sum and upward integer ceilings bound the integral by .14887 and the universal point ceiling by $5.05\cdot10^{-29}$.

**v2E1, v3P4, v3P5, v3M3 — pass, §5.4.** The launch lower bound $C\ge1.9785$ strengthens to $C>615$ at the origin taper. At ordinate 332.6 the cap transition starts above 11.04; reflection replaces it by its midpoint. At fixed ordinate the derivative of the untrimmed selector is $a(t/332.6-1)/2$, so the final sample costs about 1454.67. Thus (12) gives $\epsilon<1.216\cdot10^{-7}$ and point magnitude below $4.72\cdot10^{-36}$ under those extension and budget choices. The gains above 34 and 82 compare that recipe, not arbitrary tied weights.

The frame costs $1348,1608,1316$ plus conformal variation fit 1700, and $9(1700)1.002^2+6a^2<16000$ after converting both slots. Third shift partials cost at most $2\mu(20000+600/17+12/17^2)<10^{-6}$ on the sufficient range. With $j'$ coefficient hits, advection commutators leave $(\rho/4)^{j'-1}$; zero-order terms leave $(\rho/4)^{j'}$. The ten-row growth coefficient $1/2+\sqrt{10}(3+4\sqrt3)<33$ acts for one unit. Twice the squared Fourier weight minus the isotropic squared weight is $1+\sum_i(\rho\xi_i/4)^4$; the inverse displacement pole is integrable. The energy coefficient below 6.4 gives rows below 15 and displacement below $4\rho$. Trim adds at most $8000\rho$, allowing 17; the differentiated selector quotient with trim costs below $9\cdot10^6$. Hence through $1.9\cdot10^{-12}$ the three separate costs in (20b) are at most $(3.04,1,2.89)10^{-8}$ each below $a^2/32$. The slab full-matrix minima are $h\simeq3.125\cdot10^{-44}$ and $10^{-22}$, respectively; $\inf F=1/1.001^2$ there, whole-target infimum zero. The uniform launch ceiling and (20b) prove the varying-law supremum order $\mu^2$ also in (10a).

**P1, v2P2, v5P1, R3, S10d/.1 — pass, §5.5.** At $\mu=5\cdot10^{-13}$ and $\mathscr L=3\cdot10^{17}$, $P=15$, (21) has central ratio $2/225$, off normal bound $5.59\cdot10^{-41}$ and operational null magnitude below $1.28\cdot10^{-48}$ in Planck units, the density smaller still. Both absolute derivative pairs pass simultaneously (§7). Launch normal half-square times proper volume gives $\epsilon^2\mathscr L\rho^3/4$ times the squared-profile moment. Material subtraction compensates the probe; no excess total energy or particle number follows. Uniform relative control fails even excluding zeros: the squared logarithmic slopes dominate with inverse fourth powers near both edges. No ratio assigned at zero.

**v2P4, v3P2 — pass, §5.1.** The untapered polar integral gives $sS(t-10)$ at $B$, saturated at 11. The polarity flip is local and stress-invisible; switching changes distant initial fields. The operational mark gap is $L\mu$, 150000 Planck times here. Fixed interior clocks include $\sqrt{1-b^2}$; Einstein increments add $\Omega$. The rider misses both packets by $\mu/2>\rho$. No late command or reader.

**P2, v2M3, v2P3, R4, S10.7 — pass, §5.6.** Longitudinal saturation excludes timelike competition on every axial subinterval. Both affine elements $dt,\Omega^2dt$ reach both slab cuts finitely; the slab is extendible. Bounded speeds give Cauchy slices; bounded logarithmic time-speed derivative on compact time intervals precludes an interior geodesic end. Tail momentum and positive scale floor give causal completeness on the stated all-time metrics. Only then use [11] for same-dimensional continuous inextendibility, not spacelike completeness. At 123.25 the continued Einstein null sample is about $-2.48352$. The complete axial integral leaves $-2\int(\Omega')^2/\Omega^4\,dt$ after a vanishing endpoint term, not an on-shell ANEC violation. Reciprocal convexity gives remaining length at most $.879^3/a=679.151439$ **within the retained-cone chart**. Independently the launch sphere at 2000 has expansions $-.001,-.003$, positive pairings with averaged mean curvature. [12] reverses curvature operator and contraction together. Pointwise null convergence in a time-oriented $C^2$ continuation with noncompact Cauchy surface and that sphere still achronal forces future null incompleteness, not necessarily along the axis. Neither argument decides unrestricted extensions.

## 3. R21v7P2 / P12t.30–30a — the two planes

**Mathematical request addressed in (21a–b); physical interpretation still open.** On the launch ball and in a neighborhood the seed wave vanishes and the two probes coincide. Even for another joint tuple local flat uniqueness for $\Omega q$ gives the same zero germ from the velocity strip. With constant auxiliary coordinates the slice is totally geodesic; it is not the spacetime solution graph. In fact the local target is the product of $h\,d\chi^2$ with
$$
 F\left[a^2(3\,dt^2+d\mathbf x^2)+d\psi^2-\epsilon^2 dU^2\right].
$$
At launch put $u=d_A/\rho$, $V=e^{-1/(1-u^2)}$ inside and zero at the boundary, $D=3a^2-\epsilon^2V^2$. Rotate the spatial basis radially. Before the factor $F$, the five-dimensional metric is a graph in a flat space with one negative normal. The only nonzero Hessian entries of $\epsilon U$ are the time/radial pair $\epsilon V'/\rho$; the negative determinant times negative normal sign gives a positive numerator with normal-normalization factor $3a^2/D$. Divide by $Da^2$. For the conformal exponent $-\log\Omega$ the gradient has square $c=a^2/D$, the unit time Hessian is $c$, and spatial diagonal Hessians vanish. Thus the two sections are
$$
 \mathcal K_{0r}=\mathcal A-c,\qquad \mathcal K_{yz}=-c,\qquad
 \mathcal A=3\epsilon^2(V')^2/(\rho^2D^2).
$$
At $u=1/2$, $V'=-16V/9$, exactly (21a). The $M_*^2$ metric scaling divides curvature by $M_*^2$; multiplying by $1/(\rho L)^2$ gives $8\pi|\mathcal K|/P^2$. Since $c>1/3$ there, even tuning the mixed plane cannot avoid $P>\sqrt{800\pi/3}$. For (20a,b) at 15 the two mixed results are .064974 and $3.27065\cdot10^{32}$; both spatial results exceed .0372. At the replacement scales the mixed tests are .009137 and .008177, the spatial ones smaller. All (21) tests decrease with scale. No scattering, cutoff or quantum validity inference.

**R21v8M1 — counterexample to a possible extrapolation, not to v8.** Neither law passes throughout the launch ball at its own advertised replacement. At $u=3/4$, $|V'|=(384/49)e^{-16/7}>.78$ (e.g. exponential series through degree ten with geometric tail). Use $D\le3a^2$, $c<.334$ and $\epsilon^2>3.12\cdot10^{-44}$ in (20a). Then $\mathcal A>2.53$ or $>8.11\cdot10^{33}$ respectively. Even just this radial plane exceeds .01 at $P=40$ or $3\cdot10^{18}$ respectively. Retain **sampled** in the abstract.

### Separate journal calculation — R21v8M2, not requested of the manuscript

Fix finite $P>\sqrt{800\pi/3}$ and require (21b) at 1% on **every** target plane over the common launch ball. Then the varying-law point supremum is indeed $\Theta(\mu^3)$. Here is the full-plane check; checking only the two named planes would not prove the lower bound.

In the orthonormal frame before conformal change (the factor is one here), the only additional Hessian entry of the exponent is
$$
 \mathcal B=\frac{\epsilon^2 V V'}{\rho D^{3/2}}.
$$
Indeed the unscaled time component of the time/radial connection is $-\epsilon^2 V V'/(\rho D)$. In the conformal curvature formula the Hessian minus gradient square therefore has only this symmetric off-diagonal pair. Equivalently, for orthonormal vectors the correction is minus its trace on their plane minus $c$, obtained by substituting the connection difference in (18) before contraction. On five-dimensional bivectors the operator is $-c$ times identity plus $\mathcal A$ times projection on $E_0\wedge E_r$, minus the induced **sum** of the off-diagonal endomorphism acting on each slot. That sum kills $E_0\wedge E_r$ and pairs $E_0\wedge e$ with $E_r\wedge e$ for each remaining direction $e$ (including probe). Eigenvalues there are $-c\pm\mathcal B$, with simple-bivector eigenvectors; other pairs have $-c$. Selector wedges have zero curvature by the product. The largest absolute sectional value is exactly $\max(|\mathcal A-c|,c+|\mathcal B|)$, also by continuity at the center and edge.

Write $Q=P^2/(800\pi)>1/3$. At half radius $c\le Q$ and $\mathcal A\le 2Q$ force $\epsilon=O(\rho)$. Uniformly for bounded $\kappa=\epsilon/\rho$, $c=1/3+O(\rho^2)$, $\mathcal B=O(\rho)$ and $\mathcal A=\kappa^2(V')^2/(3a^4)+O(\rho^2)$. With $z=(1-u^2)^{-1}$ the squared derivative is $4z^3(z-1)e^{-2z}$, maximal at $z=(3+\sqrt3)/2$; call its square root $M$. Hence the limiting supremum of $\epsilon/\rho$ is
$$
 \frac{\sqrt{3a^4(Q+1/3)}}{M}.
$$
The maximizing-radius plane gives the limsup; any strictly smaller positive constant works eventually by the uniform bounds. Take the (20b) construction with $h$ unchanged, reducing $\epsilon$ to $\kappa\rho$ and updating (11): the subtraction budget decreases and loaded identities persist. (21) also holds eventually since $2/P^2<.01$ and the other tests tend to zero. The exact point formula in §5.4 now gives the cubic order. This changes the family of admissible laws and lengths, not the unconstrained result. It neither tests the whole target nor repairs relative edge failures.

## 4. Averages and causal return

**v5M1, v5P2 — pass, §5.8.** The analytical box misses the sides through 120.5, outside the formal cutoff. The untrimmed translate gives a putative forcing radius squared at most $2.5^2+20.6^2-16.5^2=158.36<289$. Time rescaling adds a power of $\rho$. The distance drop lies in $(.99\mu,\mu]$. The bounded derivative of (23) gives $O(\epsilon\mu^4)$, attained in order for constant and quadratic plateaus with opposite signs. The linear moment cancels under operational averaging; changing just the measure gives $T-aT^2$ and positive contrast. Derivative convergence on the whole diameter forces linearity through the origin on that interval under the pointwise little-oh hypothesis. At one center the leading jet has integral sign $(-1)^n$ by modulus dominance; a right-supported flat perturbation meets only off. No uniqueness from one average.

**v5M2, v5P3, v6M1, v6P1 — pass, (24)–(27).** Evenness leaves a positive cosine moment. The absolute lower distance endpoint gives (25); the small bump contributes a positive multiplier. Smooth annuli at .04,.05,.06 give negative, zero and positive contrasts with positivity of density only on the open annuli. For one probability along accumulating drifts, the averaged entire function is constant by analytic continuation and zero by decay. At zero translation positivity forces boundary concentration at radius .05. Differentiating the ODE gives coefficient $4n+6$ and (27), propagating strictly alternating derivatives at $\pi^2$ from order one. Triangular moment determination fixes uniform longitudinal projection but no azimuth. Smooth densities approach from larger radii only.

**v6M2, v6P2 / P12t.24g–i — pass, (28)–(29).** For $0<\mu<7.2\cdot10^{-8}$ the derivative numerator $kx\cos(kx)-\sin(kx)$ is positive from offset $-.025$ through $.0249$. Strict concavity on $[.0248,.025]$ in offsets makes the final forward mean strictly decreasing. Over each whole bracketing chord, complementary-angle bounds give the lower-end sine product above 1.042, upper below .982 with cosine above .999. When $d_->120.0249$, both endpoints lie in the concave band for $R\le.024998$ and both are bounded above by their corresponding forward endpoints, strictly off the tip. Interpolate, then integrate the decreasing derivative over unit parameter: compare **normalized slopes**, not raw drops. All other slopes are positive. Contrast has opposite sign. At contact only the forward atom works; just above, small interior bumps there and at the center give opposite signs. Their mixture depends on the drift. The larger-range rear construction needs no assumption of realizability throughout that range.

**v7M2, v7P3 / P12t.24j–m — addressed at the claimed strength.** A cancelling probability within .024998 must have positive mass at $d_->120.0249$. There $d_+>120.0249-\mu$ and $\|\mathbf y\|>.0249$; a fresh on-center result returns after $120.0498-\mu$. Both metrics have flat cones by then. At first contact the exact time is $120-\mu+2R_\mu$. The rear point at $-.0255e_1$ and the center have opposite slopes but identical on-center collection time $120-\mu$, refuting a radius-free delay claim. This times collection, not precomputation.

Separately [5–6], the derivative numerator increases to offset zero then decreases. At offsets $-.024998072,.0249,.024998$ its lower bounds are $1.90,46,-.053$ by the same sine bounds. Including the actual drop ratio forces delayed fraction above .972. For the sharper rear comparison write $d_t=\|(120-t)e_1+\mathbf y\|$, $s_t=d_t-120+t$, $0\le t\le\mu$. The directional loss $1-(120-t+y_1)/d_t=(\|\mathbf y\|^2-s_t^2)/(2(120-t)d_t)$ is at most $.025(R+s_t)/119^2$; on the rear band this is beaten by derivative gain $>30(R+s_t)$ off equality, and in the middle by the numerator margin $40$ versus $2.1$. This supports .24l's two-tip formula, not a v8 claim. For .24m bounding $d_+$ by the on contact distance bounds $d_-$ by the off contact distance, giving strict loss away from the tip for $R\le.025-\mu$. **P12t.28–28c** instead time both streams: use $120+\rho+\max(d_-+\|\mathbf y\|-120)$ for full packets. The rationalized distance gap gives $s_t\le(\|\mathbf y\|+s_0)/2$ strictly off the forward ray. Rear convexity and forward concavity then leave only the axial contacts under the two-contact excess budget; the first rear atom can attain zero excess, a density cannot at that threshold. Do not import that protocol into (29).

**v7E1–E3 / P12t.29–29g — separate journal scope, not release evidence.** For the critical delay body in [5–8], rotation averaging, not individual azimuth, is fixed by axial data. [21] allows $s=1,p=4$ on its convex Lipschitz interior with connected exterior; approximation controls continuous tests by embedding. At the assumed first eigenvalue threshold the supporting-plane barrier has negative Laplacian equal to the forcing bound and gives linear boundary decay. The half-distance interior gradient estimate then supplies the required regularity even at the rim. Subtracting the first-mode weighted mean of $(\Delta+k^2)f$ divided by $k^2$ gives orthogonal forcing; zero-trace inversion off that mode fixes the averaged boundary functional and gives one on constants. A boundary bump costs $O(r^3 r/r^2)=O(r^2)$. A projected disk lifts within $O(r)$ of one circle, coverable by $O(1/r)$ balls even when the circle degenerates to a pole. Thus meridian mass is $O(r)$; a fixed azimuth achieves dimension one. Independent Cantor azimuth of dimension $d$ gives upper covering exponent $1+d$ and the reverse mass bound on positive mass bounded away from the poles. These conditional checks do not identify a numerical spectral threshold or establish an instrument model. Keep the separate spectral optimization outside this paper and receipts.

## 5. Primary comparisons and editorial requests

**M5, P4, v3P1 — pass.** I opened the primary locations below. [13] already has the same Ricci sign, unconstrained target, negative kinetic sign, $1/\kappa_{\rm grav}=M_*^2$, identity and invertible Bianchi inference. [14] changes the lower-metric variation from plus to minus in v2 (3). Setting multipliers and potential to zero in (16) before tracing gives $-M_*^2\operatorname{Ric}$ in the plus action convention, avoiding off-diagonal division in (19). No stability reliance on (21)–(22). [15] uses a past timelike gradient and positive symbol on the covector cone of $dt$; the five-row least eigenvalue is $\xi_0+b\xi_1-|\boldsymbol\xi|$. Flow along $N$ gives orthogonal time coordinates if needed. Smooth globally hyperbolic base and spacelike Cauchy data suffice. Earlier-slice energy, not just closed supports, extracts strict intermediate forcing. [16] has moving center, negative ADM shift, opposite extrinsic curvature, density with $1/(8\pi)$ in gravitational units. [17] fixes causal equations and changes data in the decision region; projected constraint sources do not specify all scalar data. [18] differentiates time times spherical mean for displacement, unlike velocity here. [19] gives the forward Helmholtz multiplier, not division at a zero. [20] compares congruent copies of a domain, not weighted axial translates. No priority inference.

**M4, P5, v2E2, S08e/S10e/.8 — pass.** One key and numbered references distinguish flat metric, tolerance, intermediate time, drift increment versus path, grade, radial variable, transverse derivatives, box and material block, coordinate and mark clocks. **R6, R7, S10a/.2:** decline round completion and cosmology merger for full Euclidean slices and a distinct classical system. **R9, S10c/.3/.10:** title, abstract and §5.7 correctly separate this from stationary-wall, cosmology and pipeline claims. **S11a,b/S10.9:** no vacuum prescription, order reduction or Jordan dynamics here; cosmology texts unchecked. No change to sibling R10–20, S01–04, S05b–d or S08a–d.

## 6. Public verification history and open release gates

**M6, P6, v3M4, v5M3, S05a analogue, S12b/S10.4 — attribution correction and static mapping pass; replay open.** Unsupported register endorsement absent. I checked public HTTP bytes and commit metadata [22]. Draft SHA-256 prefixes and report additions in order:

| v | Commit / immediate parent | Draft digest prefix | Reports added |
|---|---|---|---|
| 1 | a1d557c7 / 8c403a4e | 3edc85796c347a6e | 1–2 |
| 2 | 765f4876 / 1e9312c8 | f6cfc38a83a70756 | 3–4 |
| 3 | 39b544fb / adfb82e9 | 939c8f749dc31a66 | 5–6 |
| 4 | e86e4b11 / eab1c140 | 0929bb01ef70c825 | none |
| 5 | 87deb285 / 47f542b5 | 8b9dbe44f9723e4c | 7–8 |
| 6 | d0988fe5 / 9865df7e | 0e823e30e2a19ec1 | 9–10 |
| 7 | bb2b9a66 / 44bd2609 | f0b4004bce5d8b26 | 11–12 |

Each parent from v2 onward carried the preceding manuscript. All twelve public report hashes at v7 agree with the local reports and [1]. Public main and the read-only original returned v7, **not v8**. Backfill Challenge/Main pairs and all 18 export files per snapshot at v3–6 matched v7. At v7 seven inputs per project matched both SHA256SUMS and receipt maps; these two record files per project matched candidate and original copies. Challenge / Main / receipt SHA-256:

- 162 `Mission.one`: `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0` / `c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c` / `657195baa586f30cb4abafb035beb5fcc9fea7d7753a491b664412da7a640b70`.
- 177 `Mission.positive_realized`: `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679` / `95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66` / `ed9b4faa457d8650df3ffcb63c30e7b1f6c526de678da2debc87e0722b3d04ce`.

Both plain receipts record accepted, exit zero, nanoda and lean-default, run-file configuration and matching build sidecar. Challenge versus Main, only the respective root, permitting Classical.choice, Quot.sound and propext. Not signed attestations or a historical import inventory [23].

**v7M3, v7P4 — citation objection resolved, §6.** The original reports [24] give outcomes, not operation types. V8 now cites [5] lines 209–219 expressly as **internal**. It reports 12 December 2026 UTC 07:18:23.223 check 195 with one error, 07:19:19.921 submission 196 proved, 08:48:04.821 submission 208 proved. Receipt starts 07:19:42.429 and 08:48:09.975 respectively are consistent, not independent evidence of attempt kinds. Main 901's inequality symmetry does not recover a failed proof. No rejected submission inferred. The lesson hash is not a failed-source hash.

**v2P5, v3P6, v6E2, R1 — warning explained, hold.** Both toolchains v4.35.0; identical package arrays, all nine full resolved revisions matched public commit metadata (prefixes Mathlib 56a00585, plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607). The Mathlib tag, requests, resolutions and reported export heads agree. At Lean tag eb6cafb7 [25] validation compares requested hash with **inputRev** `v4.35.0` before overrides, enough to warn. The pinned smooth transition agrees with (3). Historical check source and full diagnostic, actual checkouts, overrides, caches and build/checker logs remain unavailable or internal-only, not replayable. Require separately authorized independent clean replay of both roots with input hashes, actual checkouts, overrides, versions, configurations, logs, exits and warning analysis. This cannot establish past imports.

**R21v8M3, v2M5, P7, S12a,c/S10.5, R8 — open release hold.** Check public candidate, reports and parent through release; reconcile a distinct same-digest physics assessment and independent calculation. Obtain a dated **human QFT-on-curved-spacetime specialist assessment before submission**, including the interpretation of (21b), and dispose of all objections. This is only the correctness role. No peer or specialist signoff.

## 7. Independent runnable calculation

Save the block as `review.js` and run `bun review.js`. Executed as isolated JavaScript (Bun 1.5.0), no imports or external data. The first routine computes fully lowered curvature from metric derivatives and first-kind Christoffels, then contracts. Constant shear sets shift value zero at the point, constant rescaling sets $\Omega=1$. Inputs: four shift first jets, log-scale rate and acceleration, ten symmetric shift second jets. Singles and distinct pair sums polarize the five quadratic variables; the eleven linear variables need singles only. This compares every Ricci entry in (16)–(18), including (17) for zero scale jets, using exact dyadic arithmetic. The target test uses ordered coordinates time, radial, two transverse, probe, selector, slope 2, loaded velocity 2, selector coefficient 4, mixed Hessian `w` and compatible nonzero third derivatives (trace 12). It compares every bivector entry with §3, not just diagonal sections. These three dyadic jet tests are not a universal proof.

Next: peak derivative position and magnitude, radius floor, central ratio and two curvature bounds. Per law: point and launch-energy integrals by Simpson quadrature (endpoint integrands zero), absolute derivatives, then mixed and spatial curvatures, two tests at radius 15 and mixed test at replacement scale for half and peak-derivative radius. Two-point Gauss integration of the derivative and bisection give front/rear roots, on-return excess over 120, two-tip mass and two slopes at the example and excluded drift ceiling. Last row: exact integer right-sum enclosure numerator. Floating rows illustrate, not certify, the inequalities. Neither these reductions nor the journal calculation are Lean verification.

~~~js
const {exp,sqrt,cos,sin,PI,abs}=Math;
const ids=n=>Array.from({length:n},(_,i)=>i), sum=(X,f)=>X.reduce((r,i)=>r+f(i),0);
function eq(x,y){if(x!==y) throw Error(x+' != '+y)}
function curvature(inv,P,Q){
  const J=ids(inv.length), C=(p,i,j)=>(P(i,p,j)+P(j,p,i)-P(p,i,j))/2;
  return (i,j,k,l)=>(Q(j,k,i,l)+Q(i,l,j,k)-Q(j,l,i,k)-Q(i,k,j,l))/2+
    sum(J,p=>inv[p]*(C(p,i,l)*C(p,j,k)-C(p,i,k)*C(p,j,l)));
}
const I=ids(4), S=[1,2,3], eta=[-1,1,1,1], d=(i,j)=>+(i===j);
function space(u){
  const [r,p,q,s,w,W]=u, b=[r,p,q,s], B=I.map(()=>I.map(()=>0));
  let m=6; for(const i of I) for(const j of I) if(i<=j) B[i][j]=B[j][i]=u[m++];
  const t=i=>d(i,0), h=(i,j)=>d(i+j,1), base=(i,j)=>eta[i]*d(i,j);
  const R=curvature(eta,(a,i,j)=>2*w*t(a)*base(i,j)-b[a]*h(i,j),
    (a,c,i,j)=>(2*W+4*w*w)*t(a)*t(c)*base(i,j)+2*b[a]*b[c]*t(i)*t(j)
      -(B[a][c]+2*w*(t(a)*b[c]+t(c)*b[a]))*h(i,j));
  const ric=(i,j)=>sum(I,k=>eta[k]*R(k,i,k,j));
  const T=q*q+s*s, A=W+p*w+2*w*w, U=B[0][1]+p*p;
  const M=[[-U-T/2-3*W-p*w,(B[2][2]+B[3][3])/2,-B[1][2]/2,-B[1][3]/2],
   [0,U-T/2+A+2*w*p,B[0][2]/2+(p+w)*q,B[0][3]/2+(p+w)*s],
   [0,0,A+q*q/2,q*s/2],[0,0,0,A+s*s/2]];
  for(const i of I) for(const j of I) eq(ric(i,j),i<=j?M[i][j]:M[j][i]);
  if(!w&&!W){eq((ric(0,0)+sum(S,i=>ric(i,i)))/2,-T/4);
    for(const z of [-1,1]) eq(ric(0,0)+ric(1,1)+2*z*ric(0,1),-T+z*(B[2][2]+B[3][3]))}
}
for(let i=0;i<16;i++)for(let j=i;j<(i<5?5:16);j++)if(i<5||j===i)
  space(ids(16).map(k=>+(i===k||j===k)));
console.log('Ricci',26*16);
function target(w){
  const a=2,v=2,D=3*a*a-v*v,g=[D,a*a,a*a,a*a,1,4],t=i=>d(i,0);
  const b=i=>v*t(i), H=(i,j)=>w*d(i+j,1);
  function J(i,j,k){const z=[i,j,k].sort();if(z[0]||z[2]>3)return 0;
    if(!z[2])return 12;return z[1]?z[1]+z[2]:0}
  const h=(i,j)=>g[i]*d(i,j), dh=(r,i,j)=>-H(r,i)*b(j)-b(i)*H(r,j);
  const R=curvature(g.map(x=>1/x),(r,i,j)=>i===5||j===5?0:2*a*t(r)*h(i,j)+dh(r,i,j),
    (r,s,i,j)=>i===5||j===5?0:6*a*a*t(r)*t(s)*h(i,j)+2*a*(t(r)*dh(s,i,j)+t(s)*dh(r,i,j))
    -J(r,s,i)*b(j)-b(i)*J(r,s,j)-H(r,i)*H(s,j)-H(s,i)*H(r,j));
  const L=(i,j)=>a*v*H(i,j)/D, pairs=ids(6).flatMap(i=>ids(i).map(j=>[j,i]));
  for(const [i,j] of pairs)for(const [k,l] of pairs){
    const pred=j===5||l===5?0:-a*a/D*(h(i,k)*h(j,l)-h(i,l)*h(j,k))
      -L(i,k)*h(j,l)-L(j,l)*h(i,k)+L(i,l)*h(j,k)+L(j,k)*h(i,l)
      +3*a*a/D*w*w*d(i+j,1)*d(k+l,1);
    eq(R(i,j,k,l),pred)
  }
}
for(const w of [-3,0,5]) target(w); console.log('target',3*225);
const a=.001,mu=5e-13,rho=mu/10000,L=3e17,k=20*PI;
const out=(...z)=>console.log(z.map(x=>x.toPrecision(10)).join(' '));
const sim=f=>sum(ids(2047),i=>(4-2*(i%2))*f((i+1)/2048))/6144;
const V=u=>exp(-1/(1-u*u)), slope=u=>2*u*V(u)/(1-u*u)**2;
const z=(3+sqrt(3))/2, peak=sqrt(1-1/z);
out(peak,slope(peak),sqrt(800*PI/3),2/(L*rho)**2,3*a*a/.879**4/L**2,(16*mu*mu+8*mu/35)/L**2);
for(const [e,big] of [[a/sqrt(32*(1+1e36)),8e17],[1e-5,6e34]]){
  out(e*rho**2*sim(u=>u*V(u))/(2*(120-mu)),e*e*L*rho**3*sim(u=>(u*V(u))**2)/4,e/Math.E/L,2*e/Math.E/L**3/rho**2);
  for(const u of [.5,peak]){const D=3*a*a-(e*V(u))**2,c=a*a/D,K=3*(e*slope(u)/rho/D)**2-c;
    out(K,-c,8*PI*abs(K)/(L*rho)**2,8*PI*c/(L*rho)**2,8*PI*abs(K)/(big*rho)**2)}
}
const slopeAt=x=>(k*cos(k*x)-sin(k*x)/(120+x))/(120+x);
for(const m of [mu,7.2e-8]){
  const Q=x=>sum([-1,1],j=>slopeAt(x-m*(1+j/sqrt(3))/2))/2;
  const root=sign=>{let l=.02499,h=.02501;for(let i=0;i<42;i++){let x=(l+h)/2;if(Q(sign*x)>0)l=x;else h=x}return l};
  const y=root(1),r=.024998;
  out(y,root(-1),2*y-m,Q(-r)/(Q(-r)-Q(r)),Q(0),Q(-.0255));
}
let fac=1n,total=0n;for(let i=2n;i<=14n;i++)fac*=i;
for(let i=1n;i<=500n;i++){let t=fac*i**14n,p=t;for(let j=1n;j<=14n;j++){t=t*500n/(i*j);p+=t}
  total+=(10n**12n*fac*i**14n+p-1n)/p}
console.log(total.toString());
~~~

Observed output:

~~~text
Ricci 416
target 675
0.7598356857 0.7984297518 28.94405018 0.008888888889 5.583715023e-41 1.269841270e-48
1.367215883e-58 2.240510937e-78 2.167750396e-40 1.926889241e-42
0.5816750778 -0.3333333333 0.06497372982 0.03723369071 0.009136930756
2.322875286 -0.3333333333 0.2594676599 0.03723369071 0.03648763967
7.734140978e-42 7.169634998e-45 1.226264804e-23 1.090013159e-25
2.928040479e+33 -0.3333341054 3.270652607e+32 0.03723377695 0.008176631519
8.499872573e+33 -0.3333334312 9.494448793e+32 0.03723370164 0.02373612198
0.02499788958 0.02500211130 0.04999577916 0.9738558175 0.5235987756 -0.01638069097
0.02499792558 0.02500207530 0.04999577916 0.9820739779 0.5235987759 -0.01638187499
74432024105890
~~~

## 8. References and evidence revisions

1. [V8 candidate](positive-pulse-realization.md), exact digest in abstract and marker.
2. [Six-draft review](../../logs/002-six-draft-review.md) `4003a69e8c5803a2` and [requests](../../logs/003-review-requests.md) `f7b883ed06451fad`. Evidence strings here are SHA-256 prefixes.
3. [V7 correctness §§1–5](positive-pulse-realization.review11.md) `698235a55dcb67dc`.
4. [V7 physics §§1–7](positive-pulse-realization.review12.md) `8c1c6f60af3d6176`.
5. [31 December 16:00:03](../../logs/20261231T160003Z.md) `530e4d5e01b77aea`, lines 19–110, 209–219, 232–278.
6. [17:00:03](../../logs/20261231T170003Z.md#L75-L108) `3d397339ddb792ac`.
7. [18:00:03](../../logs/20261231T180003Z.md#L109-L115) `45d3681099bbcf16`.
8. [20:00:04](../../logs/20261231T200004Z.md#L121-L125) `d1b83140b3007b74`.
9. [177 public export](https://github.com/benbromhead/alcubierre_metric/tree/bb2b9a669f047d98537fd69a1c664a0b3a091d0c/research/proofs/positive-pulse-realization), [Challenge](../proofs/positive-pulse-realization/Challenge.lean), [Main](../proofs/positive-pulse-realization/src/Main.lean), [pins](../proofs/positive-pulse-realization/lake-manifest.json).
10. [162 public export](https://github.com/benbromhead/alcubierre_metric/tree/bb2b9a669f047d98537fd69a1c664a0b3a091d0c/research/proofs/intrinsic-causal-mission), [Challenge](../proofs/intrinsic-causal-mission/Challenge.lean), [Main](../proofs/intrinsic-causal-mission/src/Main.lean), [pins](../proofs/intrinsic-causal-mission/lake-manifest.json).
11. [Galloway–Ling–Sbierski v4](https://arxiv.org/html/1704.00353v4#S1), §1 definition and Theorem 1.
12. [Kunzinger–Steinbauer–Vickers v2](https://arxiv.org/html/1502.00287v2#S1), §1 Theorem 1.1, Remark 1.2(a,b), curvature and Ricci conventions.
13. [Vasilić v6](https://arxiv.org/html/1507.03093v6#S2), end I, II (1)–(6), Ricci following (10).
14. Nashed–Nojiri [v1](https://arxiv.org/html/2402.12860v1#S2.E3), [v2](https://arxiv.org/html/2402.12860v2#S3), II (3), v2 III (14)–(22).
15. [Bär v2](https://arxiv.org/html/1310.0738v2#S5), §1.1, Definition 5.1, Example 5.2, Theorem 5.3, Corollaries 5.4 (12), 5.5, Theorem 5.6.
16. [Alcubierre](https://arxiv.org/html/gr-qc/0009013), (2)–(10), (18)–(19).
17. [Low v1](https://arxiv.org/html/gr-qc/9812067v1#S2), (2.2)–(2.3), Theorem 2.4, text after Corollary 2.5, §4 through Corollary 4.1.
18. [Kuchment–Kunyansky v1](https://arxiv.org/html/0912.2022v1#S2.SS2), §2.2 (5)–(7).
19. [Kuznetsov v1](https://arxiv.org/html/2004.03433v1#S1), §1 (1)–(5).
20. [Kow–Larson–Salo–Shahgholian v2](https://arxiv.org/html/2204.13934v2#S2), Example 2.3.
21. [Kow–Salo–Shahgholian v2](https://arxiv.org/html/2301.04965v2#S2), Definition 2.1 and Proposition 2.2.
22. [Public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/positive-pulse-realization.md&per_page=10), [proof backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs), [v7 update](https://github.com/benbromhead/alcubierre_metric/commit/bb2b9a669f047d98537fd69a1c664a0b3a091d0c).
23. [Archive limits](../proofs.md#what-the-archive-establishes), lines 36–52.
24. V1 [correctness 120–123](positive-pulse-realization.review.md#L120-L123), [physics 95–100](positive-pulse-realization.review2.md#L95-L100), SHA-256 prefixes `a20f52a8b7ca03b5`, `f53eff67ff6e94e6`.
25. [Lean release tag](https://api.github.com/repos/leanprover/lean4/git/ref/tags/v4.35.0), [Lake Resolve 566–613](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/lake/Lake/Load/Resolve.lean#L566-L613), [Mathlib tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0), [smooth transition 34–150](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L150).
