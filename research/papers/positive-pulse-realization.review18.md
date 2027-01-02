<!-- review: physics a84048f442dd4f98f7e1923b2f2ef83df3cd02813e0b7f0e53f8b69ba1105933 -->
# R21 · Independent physical relevance review, v10

## Abstract and verdict

**Retain the classical slab construction; minor revision and hold submission.** I rehashed [the manuscript](positive-pulse-realization.md) to the marker above. A single prepared positive six-field law supports the four configurations on $-1<t<121$; no negative-energy source is needed for the *Einstein* metric there. This does not implement a local setting switch, detector, passenger signal, finite-energy apparatus or complete coupled spacetime. At $a=.001$, $\mu=5\times10^{-13}$, $\rho=5\times10^{-17}$, radius 15 passes (21) but fails (21b); even the later launch passes fail the short-cylinder test. The enlarged cylinder passes and the bounded-slack cubic comparison survive my checks. **A new on-solution wall test** gives $\mathcal K_{tx}>241.34$ at one event: even the enlarged radii 400 and 120 fail if the same test is required throughout the slab. This is independent of the separate off-graph objection. No change to the coordinate theorem or refutation of a stated cylinder bound.

Agent assessment, not peer review or release approval. I used the [six-draft requests](../../logs/002-six-draft-review.md), [request register](../../logs/003-review-requests.md), [R21 closeout](../../logs/20270101T230003Z.md#pulse-review), [correctness 15](positive-pulse-realization.review15.md) and [physics 16](positive-pulse-realization.review16.md) as evidence about earlier requests, not authority for the results. Below, unprefixed M/P and versioned IDs belong to R21; (numbers) are manuscript equations, [numbers] its reference numbers, with direct source links below. “Pass” means checked within the stated scope only.

| Notation here | Meaning |
|---|---|
| $t,\mathbf x,A,B$ | Chart event coordinates, launch and receiver marks of §1 |
| $j,g,\Omega,L,\ell_P,M_*$ | Operational and Einstein metrics before physical scaling, conformal scale, chart length, Planck length, reduced Planck mass |
| $G[\cdot],T_E,\mathcal B_E$ | Einstein tensor, kinetic stress, prescribed Einstein residual |
| $H,h,F,c$ | Material block, selector weight, probe coefficient, selector argument |
| $a,\mu,\rho,\epsilon$ | Positive slope magnitude, on drift, chart packet radius, positive probe loading |
| $P,k,\delta$ | $\rho L/\ell_P$, $\epsilon/\rho$, $P^2/(800\pi)-1/3$ |
| $\mathcal K,\Xi$ | Dimensionless target sectional curvature and $8\pi|\mathcal K|/P^2$ |
| $s,\mathbf y,J,s_*,M,V,L_4$ | Scaled packet time, scaled offset, $uE(1-u^2)$, positive outer maximum time of $J''$, and $J'',J',J^{(4)}$ there |
| $\varsigma,r,z$ | Selected time sign (+ future, − two-sided), signed radius $\varsigma\rho$, reflected time $\varsigma s$ |
| $X,T,R$ | Unnormalized spatial and time eigenvalues of the dimensionless shape matrix at the spatial center, $\sqrt{TX}/M$ |
| $C,Q,D,k_c,b,Y,G_4$ | $a(s_*-V/M)$, $V^2/(3a^2)$, $(C+a s_*)/2$, $3a^2\sqrt\delta/M$, $Qk_c^2$, $k/k_c$, fourth-order displacement gain |
| $d$ | Fractional axial entry drop of the gate comparison, not a distance |

## 1. New objections and application tests

**R21v10P1 — physical scope, analytical addition recommended, not a v10 error.** Test the same inverse *launch* radius and 1% tolerance on the actual on solution at $(100.1,17.5,0,0)$. The selector is locally +1 by the plateau. Both probe germs vanish: even allowing the whole drift, the distance 117.5 to the launch center exceeds the available time plus drift and support radius. This follows from (2) by comparison to time times launch velocity; the trial forcing stays in the launch ball. The gate and window are locally one and the gradient subtractions vanish. Thus $H=\operatorname{Ric}(g)$ locally, independent of the auxiliary arguments, for **any** joint tuple at this drift. No small-$h$ amplification, no interpolation through unvisited selector values.

The material slice at fixed auxiliary fields is totally geodesic because the cross blocks and auxiliary derivatives of $H$ vanish. On the axis, transverse reflections preserve the local Ricci metric, making the fixed two-surface totally geodesic as well (a tangent geodesic is reflection invariant by uniqueness). **First** compute four-dimensional Ricci, **then** restrict its metric to $t,x$ and compute its intrinsic curvature. Pulling back spacetime before computing Ricci would drop the transverse derivatives. Section 7 evaluates this directly, without the frame formulas. I obtain $241.34183445<\mathcal K_{tx}<241.34183447$ on, versus $-1/3$ off. At time 100.25 the on value is instead about $-82.48723$. These are samples, not a maximum. At the first event $\Xi>0.0379$ at 400 for (20a) and $>0.421$ at 120 for the rebuild. A whole-slab pass at this drift would require **$P>778.8$**, even as the loading is reduced. This sample does not exclude (20b) at $2.2\times10^{19}$, prove sufficiency anywhere or constrain the limit as drift tends to zero. Consider giving this concrete limitation alongside the existing disclaimer after (21k), following independent recheck. It is a diagnostic of material geometry, not a scattering or instability claim.

**R21v10P2 — minor, open.** In §5.4's second transverse check $\alpha_*=2(1-p_*)$ is the shift multiplier. Just before (21m) the same symbol is the center graph normalization $\sqrt{1-Qk^2\rho^2}$. Keep the former, rename the latter e.g. $\alpha_{\rm ctr}$ in the definition, (21m) and following expansion, and add it to the key. The two expressions do not agree. The old M4/P5/v2E2, S08e/S10e/.8 distinctions themselves pass: intermediate time vs field, increment vs path, block vs box, indices, transverse operators, profile vs deformation, metric vs tolerance and the two clocks. One template, numerical abstract, numbered references and scope section are retained.

**R21v10P3 — release blocker, not a calculation objection.** See §6 for the distinction between public v9, internal diagnostics, unrecovered evidence and this exact candidate. Human review, independent clean runs and same-revision reconciliation remain open.

## 2. New draft vs v9 requests

I compared the revised abstract, §5.5 (21i–n) and §6 to [the initial packet check][49], [localization][50], [cubic comparison][51] and [recheck][52].

| ID | Disposition on v10 |
|---|---|
| v9M1 | Repaired. §6 now says the omitted **origin lower bound**, not the taper generally. [Report 4 line 84](positive-pulse-realization.review4.md#L84) bounds differentiated averages from above. |
| v9M2 | Incorporated. (21j) exhibits a future countertest, not an error in the launch theorem. |
| v9M3 | Public v9 transition and the old pair checked. Candidate publication, exact pair, replay and specialist gates not discharged. |
| v9P1 | Pass. At $s=\sqrt{4/5}$ the spatial pair alone exceeds $1/3+4k^2/a^4$ in magnitude at the given scales. |
| v9P2 | Pass. (21l) is relative to positive excess even for slack tending to zero; the lower trials rebuild the law before either sign. |
| v9P3 | Partial. Public v9 bytes and history pass; the failed check and routine build are not publicly reproducible. See P3 above. |
| v9E1 | Confirmed separately from v9P1: I obtain .19462046, .17891308 and .07512375 at the earlier sample, not maxima or the slightly later outer-peak samples. |
| v9E2 | Pass. Angular operator bound (21k) gives .00901923, .00948591 and .00855233 rounded upward using the indicated conservative constants at radii 400, $2.2\times10^{19}$ and 120. |
| v9E3 | Pass. $k_c$ at 40 is $2.57713\times10^{-7}$. Cylinder point and positive shrinking-average orders are $\rho^3\sqrt\delta$, hence $\rho^{7/2}$ at linear slack. |
| v9E4 | Pass. The perturbation at the two centers has opposite signed first variation. The past wins on the two-sided domain; the loading correction is positive on the future domain. |
| v9E5 | Repaired. Abstract now says **absolute** and **of the launch ball**; signed maximum at its center is zero on a selector wedge. |
| v9E6 | Pass. The dominant pair is time–space at the test center, not two spatial directions. Uniform localization costs fourth order after removing the common prefactor. Quadratic switch at slack 240.33446. |
| v9E7 | Pass. Inverting the changing load, not just the geometry at a fixed load, gives cubic coefficient $C^3-(4C-D)b$ in signed radius. Switch at slack 79.61730. |

**Derivation.** In the flat seed strip the full nonselector metric is the graph of the loaded unsigned wave with timelike normal in the conformally scaled auxiliary space. In the scaled base axes, using the angular vector of (21i), the first and second jets follow by differentiating $\rho\langle J\rangle$. The normalized second moment is identity on the four material directions and zero on the probe. Consequently the dimensionless Hessian norm is at most $M$, and the base gradient norm at most $.553\epsilon/(\sqrt3a)$. Two inverse square roots of the induced metric and the normal factor give the third inverse power in (21k); the conformal normal derivative is scalar and takes only one inverse power. Negative normal square means *subtract* the product in Gauss. At the center $J''$ attains its fourfold material bound simultaneously. The stationary polynomial in reciprocal argument has four distinct roots by the four sign brackets in §5.5; only the last two exceed one, giving approximately $-2.37512,6.41079$ for positive time. At the earlier sample $J'=-39e^{-5}$ and $J''=42\sqrt{500}e^{-5}$. No singular division by a vanishing signal is needed.

Equality of the leading norm requires a constant signed extremal $J''$ almost everywhere under a nonzero affine-square angular weight. A noncentral event covers an interval; hence only the two stated centers remain on the compact domain. Near either, all material eigenvalues share a sign and dominate the decoupled probe; the selector is flat. The signed directional Hessian at each is strictly negative uniformly: a strictly negative prefactor times the average of two nonzero affine squares, with a positive minimum by compactness. The linear-in-radius gradient vanishes because the derivative of the conformal factor cancels that of the scalar term and the angular mean of direction is zero. The remaining gradient is $O(k^2\rho^2)$, so completing the square bounds the gain by $O(k^4\rho^4)$ for every unit material direction. Eigenvalue order bounds both factors without assuming differentiable eigenvectors. Thus at the required accuracy
$$
R=1-Cr+Qk^2r^2(1-Dr)+O(\rho^4),\qquad 1=Y(1-Cr)+br^2Y^3(1-Dr)+O(\rho^4).
$$
The cubic contribution from $Y^3$ is $3Cb$ in the constraint. For bounded slack (21e) bounds $k$ first; derivative in $Y$ of the polynomial constraint is uniformly near one on $[1/2,2]$. Bracket with fixed relative allowances, not absolute loading errors divided by shrinking slack. (20b) permits the smaller trials, with (21) uniformly slack. This argument uses different laws along the limit, not a tunable single fixed action.

[49]: ../../logs/20270101T230003Z.md#the-first-packet-time
[50]: ../../logs/20270102T000003Z.md#which-time-and-plane-set-the-correction
[51]: ../../logs/20270102T010003Z.md#L218-L234
[52]: ../../logs/20270102T020003Z.md#L216

## 3. Separate analytical candidates, **not** in the manuscript

I separately hashed the [journal prefix](../../logs/20270102T140003Z.md) through byte 8329 inclusive (one-based), SHA-256 920397a0302f6c3825b51c1fcb2116fe209e3b8ca748a31056dc93758656209e; through byte 11395 including the gate tests, 273c8666b47f07f8f57927ac58cbf7b66e96a79af5c1e74c19a01592a619c969. All six survive within their hypotheses. They do not change either receipt.

**R21v10E1 / P12t.37 — supported.** Use the determinant of the compression to each fixed Euclidean material two-plane in (21i)'s orthonormalization, not derivatives of a sorted eigenvalue. At zero perturbation the center matrix is scalar and stationary; the determinant Hessian is the signed scalar times the sum of the two compressed directional Hessians, uniformly negative as in §2. This persists in fixed convex neighborhoods. On the axis the time–space product has a unique local maximum in each eligible neighborhood by concavity and continuity of the derivative signs at its ends. At zero loading its time derivative vanishes at the original peak for every small radius since $[(1-arz)J''+arJ']'=(1-arz)J'''$. The displacement is therefore $O(\epsilon^2)$ by smooth dependence.

Let $\eta$ be the distance of the time unit vector from the plane. At the displaced axis optimum the compression loses $X(T-X)\eta^2\gtrsim\epsilon^2\eta^2$, as $V\ne0$. For a plane containing time, reflection through the center preserves the plane and reverses all spatial derivatives of its determinant; the temporal derivative vanishes by optimality. Every projector gives zero event gradient at zero loading there. Smooth mixed derivatives in projector and **squared** loading now give gradient $O(\epsilon^2\eta)$: project time into the plane, rotate that direction to time, keep a spatial complement; for $\eta=1$ any such comparison is bounded. One may use the polynomial trace formula on ambient matrices to take differences. The maximal gain $O(\epsilon^4\eta^2)$ cannot bridge the loss, even for planes approaching a time-containing one. This proves exact spatial localization, with freedom of the spatial partner, not a unique plane. Reflection ties the two optimizers at zero radius; at zero loading the derivative of past minus future in positive radius is $2C$ in normalized units. Continuity selects the past for both parameters sufficiently small, without requiring a lower bound on loading.

**R21v10E2 / P12t.38 — supported.** For $t>-1$, $|t|+|x_2|<10$, both probes have the same flat germ, selector zero and the conformal factor bounded. For $|\mathbf y|>1$ the angular layer has probability at most $1/|\mathbf y|$ by uniform polar cosine. For $|s|>1+|\mathbf y|$ it is empty. The normalized Hessian, gradient and scalar correction therefore decay uniformly at scaled infinity, and the inverse factors stay bounded for small loading. The background magnitude there tends to $1/3$, not zero. Compare the product after factoring out $k^2$: even for small $k$ there is a fixed gap outside a compact set, and the eligible maxima are inside the strip. No inference about the selector front or the wall of §1.

**R21v10E3 / P12t.39 — supported.** Write $A_1=(1-arz)J''(z)+arJ'(z)$, $B_1=(1-arz)J''(z)$ and $p_1=\epsilon^2 J'(z)^2/(3a^2)$. Direct multiplication gives
$$
M^2R^2=\frac{A_1[A_1(1-p_1)+B_1p_1]}{(1-p_1)^2}.
$$
At $z=s_*$, taking the positive root gives the linear-in-$p_1$ coefficient $1-Dr$ and pure quadratic coefficient one at $r=0$. The $z$ derivative of $R$ starts with $2VM\epsilon^2/(3a^2)$ and its unperturbed second derivative is $L_4/M$. Hence the inward shift is $-2VM^2\epsilon^2/(3a^2 L_4)$ to leading order, and the optimized gain over freezing time is $G_4Q^2\epsilon^4$, $G_4=-2M^3/(L_4V^2)$. I obtain displacement coefficient $-1325.482318$ independently by minimizing the fourth-order loading cost in §7. This displacement in packet units is not an operational timing precision.

**R21v10E4 / P12t.40 — supported.** The new term in the constraint is $(1+G_4)b^2r^4Y^5$. Matching fourth degree yields $C^4-(10C^2-4CD)b+(2-G_4)b^2$. Since $D<C$, the linear term is negative. For the sign of $2-G_4$, factor $J''=W_v(Z)(2Z^2-6Z+1)$ at reciprocal argument $Z$. At the peak $L_4/M$ is the second derivative of its log in $Z$ times $4Z^3(Z-1)$; the log derivative is $3/(2Z)+1/[2(Z-1)]-1+(4Z-6)/(2Z^2-6Z+1)$. Using §5.5's outer-root bracket gives $-721<L_4/M<-719$ and $28.6<|M/V|<28.8$ (exponential cancels), so $G_4>2$. Exactly one positive slack root follows, about 39.26014, **not** physical radius 39.26014. The implicit derivative for normalized $Y$ stays near one, including as slack tends to zero, since the corrected center is smooth in $r,\epsilon^2$ and $k$ is bounded. The numerical coefficients below were extracted from the squared constraint, not by subtracting nearly equal floating-point physical values. This verifies the series argument, not all higher terms or finite-drift thresholds.

**R21v10E5 / P12t.41 — supported off graph.** At $(100.25,17.5,0,0)$ the plateau and probe exclusion still hold. The axial Ricci drop from (20) is $d=\mu B_{\rm w}/a^2\in(0,1)$; §7 gives $7.458632\times10^{-6}<d<7.458633\times10^{-6}$ in the example. The sectional numerator for $c,x$ is $-H''_{xx}/2+(H'H^{-1}H')_{xx}/4$ since the selector line is constant, with no cross terms (primes in $c$). No projection onto a diagonal Ricci approximation is valid or needed. The probe block drops out. Dividing by $hH_{xx}$ and using the positive square at $c=-1/4$ gives the stated lower bound with $S''(1/4)>8$. Even using $B_{\rm w}>13.89$ requires $P>1.49\times10^{21}$ in (20a), $>2.64\times10^{10}$ in (20b) and the rebuild. This excludes 400 and 120 but not by itself $2.2\times10^{19}$. Neither setting visits this selector value here; §1 tests a different plane on a visited graph.

**R21v10E6 / P12t.42 — supported with fixed selector length and orthogonal block form in a neighborhood.** The inverse-matrix Cauchy inequality gives $h\mathcal K_{cx}\ge-f''/f$, $f=\sqrt{H_{xx}}$. Hence for $m_1=h\sup\mathcal K_{cx}$, $f''+m_1 f\ge0$; $m_1\le0$ contradicts the lower endpoint value at the right with zero initial derivative. For $0<m_1<\pi^2/4$, subtract the homogeneous cosine with the initial data. The solution for the difference is a convolution with a nonnegative sine kernel over the unit interval. Thus $\sqrt{1-d}\ge\cos\sqrt{m_1}$, giving $m_1\ge(\arcsin\sqrt d)^2\ge d$, automatic for larger $m_1$. These weaker shape-independent necessary radii exceed $7.74\times10^{20}$ and $1.36\times10^{10}$ respectively. A matrix path specified only at one material point must retain the block and constant selector assumptions locally; no new on-shell family, optimum or quantum obstruction is established.

## 4. Physical realization, scales and inherited requests

**P3, v2P1, v3P3, R2, R5, S10b/.6 — pass, §§4–5.3.** In mostly-plus signature, $\hbar=c_{\rm light}=1$, $G_N=\ell_P^2$, $M_*^2=1/(8\pi\ell_P^2)$. Four real coordinate scalars, one selector and one probe have a joint **minus** kinetic term with prefactor $M_*^2/2$. No potential, cosmological term, anomaly species count, finite curvature subtraction, quantum state or order reduction. These are not six free conformal fields. Physical orthonormal curvature scales as $L^{-2}$, stress as $M_*^2/L^2$, i.e. multiply dimensionless frame Einstein components by $1/[8\pi(L/\ell_P)^2]$ in Planck densities. Local canonical field increments use the positive square root of the target times $M_*$, not just the chart field.

Flat comparison from the shift support allows less than 21 remaining units beyond radius 18. Thus locally either the selector is on a constant gate or the two Ricci and wave germs coincide. The interpolation is between squares; neither gradient subtraction carries the time window. This gives (4) and zero selector force. Varying the full law first gives (15): differentiating the kinetic trace cancels the second derivatives in the divergence of the pullback, leaving the explicit coefficient force, including $-F'(\partial\psi)^2/2$ in material time. The two auxiliary equations, Bianchi and the identity material Jacobian imply the four remaining equations. Thus **realized classical stress on the slab**, not merely a residual there. Outside this argument $G$ minus an assigned model term is just a residual. The specified complete extension fails the coupled equations. The homogeneous exterior normal density $3M_*^2 a^2/(L^2\Omega^4)$ integrates to infinity against $L^3\Omega^3d^3\mathbf x$, not an ADM mass.

| Tensor and domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Material, selector, probe separately and $T_E$, slab and evaluated off shell on continuation | yes | yes | yes | yes |
| Both $G[g]$ on slab and both zero $\mathcal B_E=G[g]-T_E/M_*^2$ there | yes | yes | yes | yes |
| Off $G[j]$, slab and continuation | yes | yes | yes | yes |
| On $G[j]$, slab and continuation | no | no | no | no |
| Both continued $G[g]$ and both prescribed $\mathcal B_E$ there | no | no | no | no |
| Separate operational matter, quantum stress or corresponding unspecified residual | unknown | unknown | unknown | unknown |

Diagonalize pointwise: each kinetic square has nonnegative null and trace-reversed timelike contractions; the half-sum of squares bounds the flux. No separate conservation needed. “No” means a negative null test somewhere, excluding the others by timelike limits. Trace reversal leaves a null contraction unchanged, but the *metric change* does alter the Einstein tensor.

**M2, v2M2/P2, v3M2 — pass, (16)–(20).** With the normal-frame bracket $[N,e_i]=-(\partial_i b_m)e_1$, the spatial Ricci includes the rotation commutator. The normal constraint is half the squared-trace minus half the trace of the square, giving $-|\nabla_\perp b_m|^2/4$; the mixed constraint gives $\Delta_\perp b_m/2$ in direction one. At the transverse midpoint these give normal $-4\mu^2$ and forward null $-16\mu^2-8\mu/35$; the affine conformal correction adds $4a^2/\Omega^2$ to the latter before frame rescaling. Changing normal slots in the second transverse comparison costs the extra $b_m a^2/\Omega^2$ in magnitude. At the axial check the term $-3a\partial_x b_m/\Omega$ matters. Peak core speed $2\mu<1$ removes the large branch in (20), then $B_{\rm w}>13.89$. Necessary drift ceilings $7.2\times10^{-8}$ and $2.25\times10^{-9}$ for all tuples and the entry budget respectively are not sufficient. The off-wave projection onto constant and linear angular modes gives the sharp isolated rank-one limit $\epsilon<\sqrt3 a/M_v<.003137$; other subtractions need not allow it. The resulting universal point ceiling is below $5.05\times10^{-29}$.

**v2E1, v3P4 — pass, selector samples.** At the spatial origin the taper contribution $4t_c(1-at_c)$ exceeds 615. At ordinate 332.6 the transition lies wholly above 11; symmetry replaces its integral by the midpoint step. At fixed ordinate the midpoint moves at $-t/332.6$, giving the positive small pretrim derivative against the negative final trim derivative, net magnitude above 1454. Only the specified extension and (12) give the $4.72\times10^{-36}$ ceiling.

**v2M4, v3M3/P5 — pass, sufficient laws.** The coordinate budget $9(1700)1.002^2+6a^2<16000$ includes the frame change. Two weighted spatial grades absorb the first-order transport commutators since a hit on the shift saves a state derivative; $1/2+\sqrt{10}(3+4\sqrt3)<33$. Inversion gives the row bound $4(6.4)/\sqrt\pi<15$, with displacement and trim cost yielding 17. The selector bound $10^7$ includes the outer taper and quotient. At $\mu=1.9\times10^{-12}$ the three entry costs are bounded by $(3.04,1,2.89)\times10^{-8}$ separately. The slab target minima in these coordinates are $h\simeq3.125\times10^{-44}$ or $10^{-22}$, since (13) and $F$ dominate it; whole-target infimum zero. This is neither a coordinate-invariant coupling floor nor a changed Newton constant. Common-bound and separate choices are different *laws*. At fixed small drift (20b) gives the $\mu^2$ unconstrained lower order, not a single-law limiting experiment.

**P1, v5P1, R3, S10d/.1 — pass, (21).** At $L/\ell_P=3\times10^{17}$ and the example drift, the resolution ratio is $2/225$. The off normal curvature is below $6\times10^{-41}$; the two wall samples below $1.3\times10^{-48}$ in magnitude. The velocity and its axial second derivative in Planck units are bounded by $2.2\times10^{-40},2\times10^{-42}$ and $1.23\times10^{-23},1.10\times10^{-25}$ respectively. All these tests hold simultaneously, **not** a uniform slowly varying expansion. The packet and operational normal-stress relative second derivatives diverge as inverse fourth powers of edge variables even excluding zeros. At the same radius the (20b) point interval $[3.43\times10^{-42},1.92\times10^{-41}]$ is in field units; probe-only launch energy below $4.23\times10^{-44}$ Planck energies follows from the factor $\epsilon^2(L/\ell_P)\rho^3/(12e^2)$. It cancels against the material subtraction in the total, does not count quanta, and grows linearly with $L$ at fixed law.

**v7P2, v8M1/P1 — pass, (21a–d).** Canonical target curvature is $\mathcal K/M_*^2$. The selector alone splits off. At launch the common shape shift acts on the probe too, with a single time–radial pair from the velocity gradient. Gauss gives the maximum of the outward tilted magnitude and the signed radial term in (21d); the negative radial part cannot exceed the untilted spatial magnitude. Diagonal principal wedges are simple and exhaust possible extrema by convex weighting. The radial-gradient peak at reciprocal argument $(3+\sqrt3)/2$ provides a lower test, not necessarily the optimizer. At the intermediate radii 40 and $3\times10^{18}$ it gives violations above .0364 and .0237; using the minimum time entry instead gives sufficient launch radii 85 and $5\times10^{18}$. Testing a single momentum is a choice even for a smooth packet; compact support is not band limitation.

**v8M2/P2, v8E1, v8E2 — pass, (21e–h).** The spatial center excludes $P\le\sqrt{800\pi/3}$. Above it, at fixed radius, the radial inequality with time entry at most $3a^2$ gives limiting ratio $a^2\sqrt{3(\delta+1/3)+1}/W_{\rm pk}$; strict smaller ratios work by rebuilding. This is $2.13648\times10^{-6}$ at 40. For moving slack, one interior tilted shell requires $k^2\rho=O(\delta)$, the radial peak bounds $k$, and a sufficiently small multiple of the smaller cap satisfies both. The tilted leading maximum is at reciprocal argument $3/2$, not the radial peak. At the crossing, uniform expansions on compact fractional radius and isolated leading maximizers permit evaluating first variations at those shells. The radial slope cap is $3\lambda_0/4$ and tilted $(\nu_{\rm K}-C_{\rm tilt})/(2\lambda_0)$ in (21h), giving $-a/9$ at zero second budget coefficient. Equality of slopes does not resolve higher contact.

**P2, v2M3/P3, R4, S10.7 — pass, §5.6.** No spatial cut. Every axial subinterval saturates the longitudinal causal bound; strict timelike improvement is impossible. The affine elements are $dt$ and $\Omega^2dt$, both finite to both slab cuts. The slab is globally hyperbolic but incomplete and smoothly extendible. On the natural continuation the line remains achronal and complete. For the full metrics finite speed gives spatial limits at finite times; the logarithmic geodesic time-speed bound prevents blowup or vanishing there. Conserved momenta in the two tails and a positive lower scale yield **causal** completeness, not by themselves inextendibility. Global hyperbolicity and timelike completeness together supply the latter by [7]; no assertion about spacelike completeness.

At 123.25 the two Einstein forward null contractions are about $-2.48352$ before affine rescaling, and the prescribed residual is no greater. Along the complete axis integration by parts leaves $-2\int (\Omega')^2/\Omega^4\,dt<0$ with vanishing endpoints; no on-shell negative average. Retaining flat future cones and null convergence forces the reciprocal scale above its tangent and leaves at most 679.151439 further affine units **in that chart**. Independently the radius-2000 sphere has future expansions $-.001,-.003$ and positive pairings with averaged mean curvature. Under [12]'s achronality, noncompact Cauchy and null convergence assumptions a time-oriented $C^2$ extension is future null incomplete somewhere, not necessarily on this generator. Neither argument excludes every extension.

## 5. Operational interpretation, inherited comparisons and originals

**M3, v2M1, v6E1, v7M1/P1 — pass, §§1–3, 6.** Positive overshoots grow along the normal at left-endpoint speed minus observation speed and observation speed minus right-endpoint speed, respectively. The inward signed offsets have opposite signs. Squared positive parts have derivative zero at switches, and opposite longitudinal flux corrections agree with [6] Main 227–231. Shrinking support and damping control the weighted current. Earlier slice energies, not just closed support, force an intermediate witness. Projection commutes with derivatives, not products, and the two extra grades control the operator then the tail. The first smooth time extension precedes comparison; the collar is recovered after the Fourier limit. These are not proofs that every enclosed drift is realized by a path.

**M1, v3M1, v2M4, v2P4, v3P2 — pass, §§3 and 5.1.** Nonnegative drift is essential for projecting future causal curves into the path definition; the negative half-drift core example violates it. A nonnegative launch radius is needed to unsquare the launch bound. Mismatch would require squared radius at most 134 inside the cutoff core. Only launch velocity is radial, as the equidistant opposite point shows. Cancel the sample's time quotient only for positive time and distance. The from-launch infima precede point arrivals by $\rho$ and contact is silent. Throughout a closed aperture strict on positivity requires radius below $\rho$; off silence extends through $\mu-\rho$. The moment $3\rho^2/32$ gives the uniform lower bound for positive unit measures in (10a), not arbitrary signed weights.

At the receiver the primitive of the seed gives a selector step starting at 10, saturated by 11. The setting changes distant data. Polarity is local at launch but invisible to stress; neither is a late decision after identical histories. The operational mark gap $L\mu$ is 150000 Planck times at the initial scale; the Einstein gap is $L\mu(.88+a\mu/2)$. Fixed interior operational clocks require the additional square root in §5.1. The rider arrives halfway between the point times, outside both packets since $\mu/2>\rho$. No measurement, recording, synchronization or transport mechanism is supplied.

**v5M1/P2 — pass, §5.8.** Extension of comparison to 120.5 is analytical (mismatch radius squared at most 158.36). Time integration contributes one packet width, setting subtraction another factor of drift. Constant, linear and quadratic plateau windows respectively give positive, zero and negative polarity-corrected setting contrast; first and last attain order $\epsilon\mu^4$. Changing only the clock measure replaces the linear weight by time minus $a$ times its square and makes that contrast positive. Uniform derivative convergence and all longitudinal distances force proportionality for the little-oh conclusion; a single central mark does not. The right-sided flat perturbation indeed misses the earlier packet. Fixed chart windows are not fixed physical windows when $L$ varies.

**v5M2/P3, v6M1/P1 — pass, §5.9.** The positive cosine moment leaves the sinc comparison. Uniform spheres convolved with small radial bumps preserve the three predicted signs. For one law and accumulating drifts the entire distance function is constant and decays, hence vanishes. Positivity inside .05 forces boundary support at equality. The recurrence (27) makes the highest longitudinal coefficient nonzero in each positive order; moment determinacy fixes the projection, not azimuth. No volume density attains equality.

**v6M2/P2, v7M2/P3 — pass, (28)–(29).** The forward slope decreases in the narrow concave band, with complementary-angle products above 1.04 and below .982 at the two bracket ends. Compare the **normalized** chords by both endpoints; the inequality is strict off the forward tip. Hence the first zero in $(.0249978,.024998)$ requires the single forward atom at minimal radius, with smooth mixtures approaching it. Within .024998 every cancelling probability puts positive mass beyond off-distance 120.0249. Its new on-center data cannot all return before $120.0498-\mu$; the center plus rear point at offset $-.0255$ defeats an unrestricted delay claim. This is not an acquisition protocol.

**v7E1, v7E2, v7E3 — retain outside the draft.** For the distinct [critical two-stream comparison](../../logs/20261231T170003Z.md#at-the-spectral-return-threshold), assuming first Dirichlet eigenvalue equals frequency squared, rotational averaging and uniform approximation annihilate the first mode. Its positivity excludes interior mass. Removing the constant making the test forcing orthogonal to that mode and solving on the complement fixes the normalized negative flux. A supporting-plane barrier with bounded forcing gives linear boundary decay; half-distance interior estimates give bounded gradient, permitting the approximation below even at the rim. Cutoff cost in a boundary ball of radius $r_1$ is $O(r_1^3 r_1/r_1^2)$. Covering the lifted circle by $O(1/r_1)$ balls, including at the poles, yields [projected mass](../../logs/20261231T180003Z.md#critical-aperture) $O(r_1)$ and the one-dimensional lower bound attained on a meridian. On a band away from poles a separated azimuth law of dimension $d_1$ multiplies this bound by $O(r_1^{d_1})$; product covers give [matching dimension](../../logs/20261231T200004Z.md#azimuth-and-dimension-at-the-critical-budget). Conditional comparison only; no computed threshold, priority or one-drift implication.

**M5, P4, v3P1 — pass with limited novelty, §§5.5–5.9.** I opened these original texts at the indicated equations/theorems, not just abstracts:

- [21, Vasilić v6](https://arxiv.org/pdf/1507.03093v6#page=3), end §I, §II (1)–(6), (7)–(14) and Ricci after (10): same signature, curvature order and cosmic-time Ricci sign. The unconstrained four-coordinate reconstruction, action and invertible Bianchi inference already exist. The simultaneous positive law with two auxiliary equations and two prepared geometries is the distinction, not the potential specialization or a stability theorem.
- [2, Nashed–Nojiri v1 §II (3)](https://arxiv.org/html/2402.12860v1#S2.E3) vs [v2 §II (3), §III (14)–(22)](https://arxiv.org/html/2402.12860v2#S3): the variation in the covariant metric changes plus to minus. With their plus kinetic sign, zero multipliers and zero potential in (16) before tracing give coefficient $-M_*^2\operatorname{Ric}$ for the Einstein normalization. No need to divide by off-diagonal entries of (19). The inverse diagonal entries in (15) are nonzero. Do not infer constrained perturbation results for this unconstrained model.
- [3, Bär v2](https://arxiv.org/pdf/1310.0738v2#page=19), §1.1, Def. 5.1, Ex. 5.2, Thm. 5.3, Cor. 5.4 (12), 5.5, Thm. 5.6: temporal gradient past-directed, positive symbol on the covector cone of $dt$; the least eigenvalue here is $\xi_0+b_m\xi_1-|\boldsymbol\xi|$. Smooth globally hyperbolic all-time operational metric, spacelike Cauchy slice, symmetric five-row reduction and homogeneous gradient defect suffice. The true causal-past energy estimate is stronger than the enclosure. No new propagation principle or nonlinear Cauchy result.
- [4, Alcubierre](https://arxiv.org/pdf/gr-qc/0009013#page=4), (2)–(10), (18)–(19): same ADM sign and normal, opposite extrinsic curvature, moving tanh profile and physical stress factor $1/(8\pi)$ in gravitational units. [5, Low v1](https://arxiv.org/html/gr-qc/9812067v1#S4), (2.2)–(2.3), Thm. 2.4, discussion following Cor. 2.5 and Cor. 4.1: fixed causal matter equations and maximal developments agreeing outside $J^+(p)\cap\Sigma$ in the initial comparison. The printed density and momentum are not complete scalar data; equal constraint sources need not identify reflections. No evasion of a local-decision restriction follows.
- [7, Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4#page=1), Thm. 1 requires global hyperbolicity and timelike completeness of an at least $C^2$ time-oriented spacetime for continuous inextendibility. [12, Kunzinger–Steinbauer–Vickers v2](https://arxiv.org/pdf/1502.00287v2#page=2), §1 Thm. 1.1, Rem. 1.2(a,b), pp. 2–4: both curvature operator and contraction reverse, preserving Ricci; pointwise null sign suffices at $C^2$. Averaged mean curvature pairs with each future normal as minus half the expansion. The global premises in §4 matter.
- [23, Kuchment–Kunyansky v1](https://arxiv.org/pdf/0912.2022v1#page=5), §2.2 (5)–(7) differentiates time times normalized spherical mean for displacement, unlike velocity here. [27, Kuznetsov v1](https://arxiv.org/pdf/2004.03433v1#page=2), §1 (1)–(5): use the undivided three-dimensional multiplier at zeros, not (2). [28, Kow et al. v2](https://arxiv.org/html/2204.13934v2#S2.Thmthm3), Ex. 2.3 uses volume integrals over all congruent copies, unlike axial translation of a probability. For v7E1 only, [Kow–Salo–Shahgholian v2 §2.2](https://arxiv.org/html/2301.04965v2#S2.SS2), Def. 2.1 and Prop. 2.2 allow Sobolev order one and exponent four on a bounded convex Lipschitz interior with connected exterior. Their Thm. 1.1 excludes the eigenvalue in question.
- [45, Helset–Jenkins–Manohar v2](https://arxiv.org/pdf/2210.08000v2#page=1), (1), p. 2 assumptions and (20)–(23): plus kinetic term, same curvature derivative order, massless particles, linear gauge symmetry, vacuum expansion. The amplitude involves two different curvature contractions and two momentum invariants. No universal 1% criterion, Fourier cutoff or scattering statement on this evolving background.

**R6, R7, S10a/.2:** decline spherical completion or cosmology merger on full Euclidean slices with a different classical law. **R9, S10c/.3/.10:** title, abstract and limitations separate stationary trace, cosmology and pipeline claims. **S11a,b, S10.9:** no vacuum, Jordan matter or reduction-of-order hypothesis to import; sibling historical originals and errata unchecked. No new disposition for R10–20, R22–24, S01–04, S05b–d or S08a–d. The P12l–s cutoff, preparation and finite-resource concerns are scoped, not solved for an apparatus.

## 6. Formal scope, publication and open gates

**M3, M6, P6, v3M4, S05a analogue, S12b/S10.4 — static checks pass; replay not established.** I compared anonymous public bytes and both exported copies, not private proof workspaces. After stripping comments and whitespace the Pulse-through-Loaded definitions agree in both Challenges and both Mains; the named theorem headers agree with their respective submitted Mains. I located all 45 named §6 anchors and inspected selected steps, not a line-by-line re-elaboration. In particular the inverse block and determinant, Ricci contraction, density flux, fixed-argument selector derivative, unwindowed subtractions and literal transition match. No monotonicity of the spatial taper in general. No retrospective register endorsement.

- [8, 162](https://github.com/benbromhead/alcubierre_metric/tree/861f6210099fe295dfac4dc439baa490b6e6c58f/research/proofs/intrinsic-causal-mission), Mission.one, Challenge 266–310 and Main 1842ff.: independent comparison but mission **assumes** Inputs and positive magnitudes. The general mixed bound is explicit; exterior nonuniqueness is not slab nonuniqueness.
- [6, 177](https://github.com/benbromhead/alcubierre_metric/tree/861f6210099fe295dfac4dc439baa490b6e6c58f/research/proofs/positive-pulse-realization), Mission.positive_realized, Challenge 8–48, 65–135, 140–185, 198–240: comparison for nonnegative drift, global smooth pairs with equal data, strict intermediate forcing and closed reach through 120. Independent smooth compact-velocity evolution permits real drift and requires zero displacement and only an open-slab equation. Main 6126–49 constructs waves and inputs; 7125–48 uses a preliminary cap, chooses a smaller drift, obtains data again, trims and fixes loadings. Main 7170–7238 assembles **one** tuple before both Boolean choices. Global material positivity, slab Loaded equalities, plateau extending to 122, mark calibrations, clock, projected arrivals, samples and lower bound only. Not all-time (8), general mixed bound as a root clause, upper (10), (10a), (15)–(29), numerical examples, target optimization, extensions, operational detector or stability. The challenge hole is not the proof.

Recomputed SHA-256 in Challenge / Main / receipt order:

- 162: c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0 / c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c / 657195baa586f30cb4abafb035beb5fcc9fea7d7753a491b664412da7a640b70.
- 177: 8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679 / 95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66 / ed9b4faa457d8650df3ffcb63c30e7b1f6c526de678da2debc87e0722b3d04ce.

At v9 all nine files per export agree, each of seven inputs against both SHA256SUMS and receipt map. Both plain records: accepted, exit 0, nanoda and lean-default, run file, matched build sidecar. Both configurations compare Challenge to Main for the single indicated theorem with Classical.choice, Quot.sound and propext. These are unsigned local records made public, not independent executions. The [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) already has both matching Challenge/Main pairs.

**v5M3, v8M3, v9M3/P3 — publication through v9 confirmed.** I checked [pinned path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?sha=861f6210099fe295dfac4dc439baa490b6e6c58f&path=research/papers/positive-pulse-realization.md), raw manuscript revisions, all immediate parent manuscripts from v2, report additions and original report bytes against the historical files. Every such parent carried the preceding digest. Prefixes, oldest first:

| Version | Commit / parent | Manuscript SHA-256 | Reports added |
|---|---|---|---|
| 1 | a1d557c7 / 8c403a4e | 3edc85796c34 | 1–2, requested revision |
| 2 | 765f4876 / 1e9312c8 | f6cfc38a83a7 | 3–4 |
| 3 | 39b544fb / adfb82e9 | 939c8f749dc3 | 5–6 |
| 4 | e86e4b11 / eab1c140 | 0929bb01ef70 | none; interruption |
| 5 | 87deb285 / 47f542b5 | 8b9dbe44f972 | 7–8 |
| 6 | d0988fe5 / 9865df7e | 0e823e30e2a1 | 9–10 |
| 7 | bb2b9a66 / 44bd2609 | f0b4004bce5d | 11–12 |
| 8 | dc8537a9 / 782528a4 | bddbaf85d87f | 13–14 |
| 9 | 861f6210 / f6debd56 | dc897aa55952 | 15–16 |

Public main and the original read-only manuscript gave **v9**, dc897aa55952c35a7b31fad955520557ac50b8884bd4ab4d3c78afeebcaa95c2. Public v9 reports 1–16 matched the historical copies; 15 d9482c20cb7745f020727de9e07ac67857dec415a16bacafedee441cb517de85, 16 d2dbcf0d9c445c5a61159797e709ece4c6c2a387f47f3804e2a1dc45e548871e. No public v10 or companion assessment inferred.

**v7M3/P4 and R21v10H1 — attribution repaired; internal diagnostic distinguished.** [The internal account](../../logs/20261231T160003Z.md#L209-L219) distinguishes a recorded check error 195, proved submissions 196 and 208, and plain verifications 162 and 177. I independently checked the time-limited original archive metadata including subagents. On 12 December 2026 UTC a check at 07:17:58 returned at 07:18:12 with one error at 901 and sorry count two; the separate record 195 at 07:18:23 has one error but sorry count zero. **An internal diagnostic exists**; the record is not that diagnostic or a rejected comparator, and its lesson hash is not the failed source. The later check returned zero errors and zero sorries. Submission calls at 07:18:55 and 08:47:13 and verification calls at 07:19:33 and 08:48:09 are distinct from recorded submission times 07:19:19 and 08:48:04 and receipt starts 07:19:42 and 08:48:09. No transcript or failed-source reconstruction here. Preserve that distinction if revising “internal-only or unavailable”; recover the exact failed input and authentic logs separately.

**v2P5, v3P6, v6E2, R1 — warning mechanism checked, historical imports and replay open.** Both toolchains Lean v4.35.0. Package arrays match; I matched all nine resolved revisions to public commit metadata (prefixes Mathlib 56a005855e, plausible dfa4f38190, LeanSearchClient d6b4c7be5b, importGraph a41f0e9a4d, proofwidgets df72b022e5, aesop 4a174c490d, Qq dce0ad79c4, batteries 66e469188f, Cli c24fe6078c; full pins [6,8]). The [Mathlib tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0), requests, resolved revision and export heads give 56a005855ea17e0b0958f73ec801ae140b0a1679. [1, SmoothTransition lines 34–43, 135–150](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L150) give the zero branch and quotient in (3). [34, Lake at the Lean tag, Resolve lines 566–613](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/lake/Lake/Load/Resolve.lean#L566-L613) compares requested revision to inputRev v4.35.0 before overrides, enough to warn. Actual historical trees, overrides, caches and complete build/checker logs are not replayable from these exports. Require separately authorized independent clean runs of **both** pinned comparisons with verified inputs, actual dependencies, tool/checker versions, options, logs, exits and warning reconciliation; even a clean replay cannot establish historical imports. No proof jobs here.

**P7, v2M5, S12a,c/S10.5, R8 and v10P3 — open.** Reconcile both independent role reports and calculations on the exact candidate without transferring v9 opinions. Match public manuscript, reports, parent, path and proof records through release when available. Resolve objections individually and reassess changed claims. Require a dated **human QFT-on-curved-spacetime specialist** review before submission of the matter interpretation, scales and diagnostic choices, acquisition, extensions and release evidence.

## 7. Independent runnable calculations

I ran the following two standalone JavaScript blocks in isolated Bun 1.5.0 evaluation, without repository imports or executing any supplied code. Command for each: save the block separately as review.js and run **bun review.js**. Calculations are analytical checks, not comparator results.

**Wall tensor reduction.** Inputs are chart coordinates on the positive axis, affine conformal band, unshifted or specified drift, flat selector plateau and vanishing probe germs as in §1. Use coordinate connection and curvature twice, first on the spacetime, then on its Ricci metric restricted by symmetry. Multi-indices have total degree at most five. The axial radial expansion through transverse degree four omits order six; one derivative for shift and two each for Ricci and target curvature suffice. Reciprocal and exponential series in increments with zero constant terminate at degree five. For the constant exponential the absolute argument is below nine; degree 100 plus or minus one fixed-point unit encloses the tail since $2\cdot9^{101}/101!<10^{-48}$. Products, positive reciprocals and final bins use outward endpoint arithmetic. Output: numerator and denominator of time minus 100, two endpoint displays for the sectional curvature and for fractional axial drop. The code's local F denotes the spacetime multiplier, not the manuscript probe coefficient.

~~~js
// Taylor coefficients in dt,dx,dy,dz (radix 8); interval endpoints scaled by 10^48.
const U=10n**48n, w=[1,8,64,512], I=[0,1,2,3];
const lo=(a,b)=>a/b-(a%b<0n?1n:0n), hi=(a,b)=>-lo(-a,b);
const times=(a,b,c,d)=>{let q=[a*c,a*d,b*c,b*d].sort((x,y)=>x<y?-1:x>y?1:0);return [lo(q[0],U),hi(q[3],U)]};
const C=(a,b=1,j=0)=>new Map([[j,[lo(BigInt(a)*U,BigInt(b)),hi(BigInt(a)*U,BigInt(b))]]]);
const pair=(P,j=0)=>P.get(j)||[0n,0n];
const add=(...terms)=>{const S=new Map;for(const P of terms)for(const [j,[a,b]] of P){let [c,d]=pair(S,j);S.set(j,[a+c,b+d])}return S};
const grade=i=>w.reduce((s,v)=>s+((i/v)&7),0);
const mul=(...ps)=>ps.reduce((P,Q)=>{const S=new Map;for(const [i,[a,b]] of P)for(const [j,[c,d]] of Q){if(grade(i)+grade(j)>5)continue;let [l,h]=pair(S,i+j),[x,y]=times(a,b,c,d);S.set(i+j,[x+l,y+h])}return S});
const neg=P=>mul(C(-1),P), sub=(P,Q)=>add(P,neg(Q)), one=C(1), half=C(1,2), sq=P=>mul(P,P);
function series(x,n){let y=one; for(let i=n;i>0;i--)y=add(one,mul(x,y,C(1,i)));return y}
function inv(P){let [l,h]=pair(P);if(l<=0n)throw Error('nonpositive'); const R=new Map([[0,[lo(U*U,h),hi(U*U,l)]]]);let z=new Map(P);z.delete(0);z=neg(mul(z,R));let y=one;for(let i=0;i<5;i++)y=add(one,mul(z,y));return mul(y,R)}
function step(x){let z=sub(inv(sub(one,x)),inv(x)),c=z.get(0);z.delete(0);let e=series(new Map([[0,c]]),100); // |c| < 9, 2*9^101/101! < 10^-48
 let [l,h]=pair(e);e.set(0,[l-1n,h+1n]);return sub(one,inv(add(one,mul(e,series(z,5)))))}
const D=(P,i)=>{let S=new Map;for(const [j,[l,h]] of P){let d=BigInt((j/w[i])&7);if(d)S.set(j-w[i],[d*l,d*h])}return S};
const varAt=(i,a,b)=>add(C(a,b),C(1,1,w[i]));
const mat=(n,f)=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>f(i,j)));
function gamma(g,h){const idx=g.map((_,i)=>i);return idx.map(k=>mat(idx.length,(i,j)=>mul(half,add(...idx.map(m=>mul(h[k][m],sub(add(D(g[j][m],i),D(g[i][m],j)),D(g[i][j],m))))))))}
const R=(G,k,i,j,l)=>sub(add(D(G[k][l][i],j),...G.map((r,m)=>mul(G[k][j][m],r[l][i]))),add(D(G[k][j][i],l),...G.map((r,m)=>mul(G[k][l][m],r[j][i]))));
const show=P=>pair(P).map((x,i)=>Number((i?hi:lo)(x,10n**36n))/1e12);
function wall(num,den,mu){const x=varAt(1,35,2), t=varAt(0,num,den), u=add(sq(C(1,1,64)),sq(C(1,1,512))),ix=inv(x);
 const r=add(x,mul(half,u,ix),mul(C(-1,8),sq(u),ix,ix,ix));
 const b=mul(mu,D(step(t),0),sub(one,step(sub(r,C(17))))), F=sq(sub(C(9,10),mul(C(1,1000),t)));
 const base=(i,j)=>i===j?C(i?1:-1):i+j===1?neg(b):C(0);
 const g=mat(4,(i,j)=>mul(F,i===0&&j===0?add(base(i,j),sq(b)):base(i,j))),fi=inv(F);
 const h=mat(4,(i,j)=>mul(fi,i===1&&j===1?sub(one,sq(b)):base(i,j)));
 const A=gamma(g,h), H=mat(2,(i,j)=>add(...I.map(k=>R(A,k,i,k,j))));
 const [[E,B],[,G]]=H, det=sub(mul(E,G),sq(B)), id=inv(det);
 const V=gamma(H,[[mul(G,id),neg(mul(B,id))],[neg(mul(B,id)),mul(E,id)]]);
 const K=mul(id,add(mul(E,R(V,0,1,0,1)),mul(B,R(V,1,1,0,1))));
 console.log([num,den,...show(K),...show(sub(one,mul(G,F,C(1000000))))].join(" "))
}
wall(1,10,C(0));wall(1,10,C(1,2000000000000));wall(1,4,C(1,2000000000000));
~~~

Observed output:

~~~text
1 10 -0.333333333334 -0.333333333333 -1e-12 1e-12
1 10 241.341834456416 241.341834456417 9.20922e-7 9.20923e-7
1 4 -82.487227702522 -82.487227702521 0.000007458632 0.000007458633
~~~

**Center optimization, gate and wall scales.** Double-precision series in signed radius, not high-precision subtraction at tiny physical radius. Take $z=s_*+\text{shift}\,k_c^2 r^2$; higher displacements do not change degree four by stationarity and the cancellation of the degree-one gradient. Solve the denominator-cleared $Y^2R^2=1$ one coefficient at a time: a fresh coefficient of $Y$ enters with derivative $2M^2$. The fourth loading coefficient is quadratic in shift with positive leading coefficient, so three values locate its minimum. This is independent of the input value of $G_4$. Newton iteration starts in the outer lobe. The first two rows show $s_*,V,M,L_4$, then displacement coefficient, $G_4$, $k_c$ at 40. Next: slack and radius at each switch (degrees two through four), then four relative loading coefficients at slacks 1, 40, 240. Next three rows: future center samples at the launch passes and conservative upper estimates at the enlarged durations. Next two: necessary radii from the specified gate's coarse lower bound versus the shape-independent bound, common then separate. Last row uses $241.34$ for the two on-wall ratios and radius floor. Floating values are illustrative; the extrema and inequalities require the arguments above.

~~~js
// Ordinary real approximations; coefficient arrays ascending in signed radius.
const L=5, z0=()=>Array(L).fill(0), one=[1,0,0,0,0], r=[0,1,0,0,0];
const sum=(...ps)=>ps.reduce((p,q)=>p.map((v,i)=>v+q[i]),z0());
const prod=(...ps)=>ps.reduce((p,q)=>p.map((_,i)=>p.slice(0,i+1).reduce((v,t,j)=>v+t*q[i-j],0)),one);
const scale=(x,p=one)=>p.map(t=>x*t);
function J(x){ // Taylor jet at x: exponential of -1/(1-x^2)
 const u=[1/(x*x-1)],f=[Math.exp(u[0])];
 for(let i=1;i<L;i++){
   u[i]=-u[0]*(2*x*u[i-1]+(u[i-2]||0));
   f[i]=0;for(let j=1;j<=i;j++)f[i]+=j*u[j]*f[i-j]/i;
 }return prod(f,sum(scale(x),r)).map((c,i)=>c*[1,1,2,6,24][i]);
}
let s=.9;for(let i=0;i<8;i++){const d=J(s);s-=d[3]/d[4]}
const [,V,M,,L4]=J(s),a=.001, pi=Math.PI;
const log=(...vals)=>console.log(vals.map(x=>x.toPrecision(10)).join(' '));
log(s,V,M,L4);
function coeff(delta,shift){ // z = s + shift*k0^2*r^2. Clear TX denominators first.
 const k0=3*a*a*Math.sqrt(delta)/M, dz=scale(shift*k0*k0,prod(r,r));
 const v=sum(scale(V),scale(M,dz)), m=sum(scale(M),scale(L4/2,prod(dz,dz)));
 const B=prod(m,sum(one,scale(-a,prod(r,sum(scale(s),dz))))), A=sum(B,scale(a,prod(r,v)));
 const Y=one.slice();
 for(let n=1;n<L;n++){
   const p=scale(k0*k0/(3*a*a),prod(Y,Y,r,r,v,v)), G=sum(one,scale(-1,p));
   const R=sum(prod(Y,Y,A,sum(prod(A,G),prod(B,p))),scale(-M*M,prod(G,G)));
   Y[n]=-R[n]/(2*M*M);
 }return Y;
}
// Minimize the fourth loading coefficient over displacement, with no input G4.
const c=d=>coeff(100,d)[4];const shift=500*(c(-1000)-c(1000))/(c(-1000)+c(1000)-2*c(0));
log(shift,-2*M**3/(L4*V*V),3*a*a*Math.sqrt(40**2/(800*pi)-1/3)/M);
for(let n=2;n<=4;n++){
 let x=0,y=500;for(let i=0;i<60;i++){let z=(x+y)/2;if(coeff(z,shift)[n]>0)x=z;else y=z}
 log(x,Math.sqrt(800*pi*(x+1/3)));
}
for(let delta of [1,40,240])log(...coeff(delta,shift).slice(1));
const rho=5e-17, eA=Math.sqrt(1e-6/(32*(1+1e36))), eB=1e-5;
for(let [e,P,P2] of [[eA,85,400],[eB,5e18,2.2e19],[1e-6*rho,40,120]]){
 const [,v,m]=J(Math.sqrt(.8)),k=e/rho, g=Math.sqrt(1-e**2*.553**2/(3*a*a));
 const b=k*((1-a*rho*Math.sqrt(.8))*m+a*rho*v)/(3*a*a*Math.sqrt(1-e*e*v*v/(3*a*a)));
 const bound=1.000001*k*6.411/(3*a*a*g**3)+.553*e/(3*a*g);
 log(8*pi*(1/3+b*b)/P**2,8*3.1416*(1/3+bound**2)/P2**2);
}
for(let h of [eA**2,1e-22])log(Math.sqrt(800*pi*4*13.89*5e-7/h),Math.sqrt(800*pi*7.458632e-6/h));
log(8*pi*241.34/400**2,8*pi*241.34/120**2,Math.sqrt(800*pi*241.34));
~~~

Observed output:

~~~text
0.9006068231 -0.2233370570 6.410787804 -4616.559054
-1325.482318 2.288359372 2.577130131e-7
240.3344557 777.7301115
79.61730249 448.2609331
39.26014216 315.4508795
0.0009354445161 8.714154481e-7 8.082854834e-10 7.463661898e-13
0.0009354445161 7.294166607e-7 4.073160676e-10 -1.454320473e-14
0.0009354445161 1.217751237e-9 -1.648937347e-9 -4.099369369e-12
0.1946204597 0.009019228865
0.1789130827 0.009485903430
0.07512374981 0.008552327880
1.494724110e+21 7.745055052e+20
2.642323885e+10 1.369145237e+10
0.03790959855 0.4212177617 778.8154960
~~~
