<!-- review: correctness a84048f442dd4f98f7e1923b2f2ef83df3cd02813e0b7f0e53f8b69ba1105933 -->
# R21 v10 · Independent correctness review

## Abstract

**Agent verdict: retain the finite-slab theorem and the analytical cylinder results; minor revision, hold submission.** I independently obtained the digest above for [1]. For six classical scalars, $a=10^{-3}$, $-1<t<121$, $\rho=\mu/10^4$, I find no counterexample to the scoped claims. Necessary $\mu<7.2\cdot10^{-8}$ is not the sufficient range $0<\mu\le1.9\cdot10^{-12}$. At $\mu=5\cdot10^{-13}$ radius 15 in Planck units passes (21) at 1% but not (21b). At radius 40 the limiting optimal loading ratio changes from $2.13648\cdot10^{-6}$ at launch to $2.57713\cdot10^{-7}$ on the short cylinder. The cubic relative expansion survives vanishing positive slack. Separate notes [4] on exact localization, fourth order and selector curvature pass at their stated analytical scope; **not part of v10**. No proof replay, detector claim, peer review or human specialist clearance.

**R21v10M1 — minor, open.** In [1] lines 397, 403 $\alpha_*=2(1-p_*)$ is the wall shift ratio; lines 810–813, 839 use $\alpha_*$ for the center square root, a different number. Rename the latter e.g. $\alpha_{\rm ctr}$ throughout (21m) and its inversion and add it to the key. The expressions are locally unambiguous; no numerical change. **R21v10M2 — evidence hold.** Preserve the internal/public distinction in §5 below, particularly H1. The exact v10 publication transition, counterpart assessment, independent clean replays and human decision are not established by this report.

| Symbol | Meaning in this report |
|---|---|
| $t,\mathbf x,A,B,\mu,\rho,a$ | chart time, position, sender, receiver, on drift, chart launch radius, positive slope magnitude |
| $j,g,\Omega,F,H,h,c,\epsilon$ | operational and Einstein metrics, scale, inverse squared scale, material block, selector coefficient and argument, probe loading |
| $q,U,\psi,L,\ell_P,M_*$ | unsigned selector, flat velocity solution, signed probe, chart length unit, Planck length, reduced Planck mass |
| $P,\delta,k,k_c$ | physical radius in Planck lengths, $P^2/(800\pi)-1/3$, $\epsilon/\rho$, leading optimal cylinder ratio |
| $s,y,n,J,s_*,M,V,L_4$ | scaled time and spatial offset from $A$, uniform unit direction, odd unit packet, positive outer peak time and $J'',J',J^{(4)}$ there |
| $\sigma,r,z,C,Q,D,b$ | time orientation of selected center (not polarity), signed radius $\sigma\rho$, reflected time $\sigma s$, three expansion constants below and $Qk_c^2$ |
| $S_g,X,T,R,\eta$ | scaled shape matrix (21i), its spatial and time eigenvalues after sign reflection but before division by $M$ at the spatial center, $\sqrt{TX}/M$, distance of the time unit vector to a plane |
| $S,d,B_{\rm w}$ | smooth transition, fractional axial loss at the gate, wall coefficient of (20) |

## 1. Current objections and cylinder test

IDs without the R21 prefix retain that prefix. Sections and equation numbers refer to [1] unless marked otherwise. I used the pair and closeout [2–3] as claims to test, not as clearance.

- **R21v9M1 addressed**, §6. Report 4 line 84 did estimate the seed taper for an upper cost; the omitted result was the origin **lower** bound above 615. V10 now says exactly that.
- **R21v9E5 addressed**, abstract line 9: maximum **absolute** curvature at points of the **launch ball**. At its center the signed maximum is zero on selector planes. The seed argument does not cover the whole launch slice.
- **R21v9M2 addressed**, §5.5 (21i–j): an explicit future countertest is now included. **R21v9P1 addressed**: neither launch pass implies control for even one packet time. **R21v9E1 passes**: the same failure applies to the fixed-ratio rebuild. These are not failures of (21d).
- **R21v9E2 passes**, (21i–k) and the increased scales. **R21v9P2 passes**, (21l), with fixed inverse launch radius and bounded positive excess. **R21v9E3 passes**, including uniformity as the excess tends to zero. **R21v9E4 passes**: reversing the eligible time side reverses the linear coefficient. **R21v9E6 passes**: use the time–space product for the quadratic term. **R21v9E7 passes**: inversion includes the cubic contribution from the varying loading. Details follow.
- **R21v9M3**: predecessor publication, parent, receipts and both v9 roles checked, not the release chain through v10. **R21v9P3**: same predecessor closure only; the short-cylinder interpretation and release still require the new independent physics role and human assessment. Both remain partial under M2.

**Reduction.** Every joint tuple has the same flat germs on this cylinder by local uniqueness in both time directions for $\Omega q$ and the two waves. In Euclidean base axes $(\sqrt3 at,a(\mathbf x-A),\psi)$ let $p$ be the gradient of $\epsilon U$ and $G_0=I-pp^t$. The auxiliary graph has a timelike normal. Its covariant second form in these axes is
$$
-\frac{\Omega^{-1}\partial^2(\epsilon U)+(p_0/\sqrt3)\Omega^{-2}G_0}{\sqrt{1-p^tp}}.
$$
Raising in $\Omega^{-2}G_0$ by symmetric orthonormalization yields $-k S_g/(3a^2)$. In particular the trace term has the same overall minus as the Hessian. The ambient sectional curvature is $-1/3$ (spacelike conformal coordinate); subtract principal products and append zero selector wedges. The coordinate computation in §6 tests this **without** using Gauss on the metric side, including generic noncentral jets.

The normalized angular second moment of $(1/\sqrt3,n)$ is $I/3$. With $J(s)=s\exp[-1/(1-s^2)]$ inside the unit interval and zero outside, $U=\rho\langle J(s+n\cdot y)\rangle$. Hence the scaled material Hessian has norm at most $M$ and $|p|\le.553\epsilon/(\sqrt3 a)$. At $s=\sqrt{4/5}$ on axis $J'=-39e^{-5}$ and $J''=1050\sqrt{4/5}\,e^{-5}$; the common spatial coefficient has magnitude greater than $2k/a^2$. This gives lower tests $>.17508,.16084,.06806$ at $P=85,5\cdot10^{18},40$; actual samples and conservative upper tests at $400,2.2\cdot10^{19},120$ are in §6. The upper tests use $M<6.411$, $1+a\rho<1.000001$ and the inverse metric bound twice plus normal factor. For $u=(1-s^2)^{-1}$, differentiation gives $J'''=2u^2 e^{-u}p_4(u)$ with $p_4=-4u^4+32u^3-64u^2+36u-3$. Opposite signs across each of the four brackets in [1] exhaust the degree; the two physical extrema have magnitudes below 2.38 and in $(6.4107,6.411)$ respectively by endpoint products, bounding the exponential tail by twice term 33. This distinguishes a proof of sufficiency from the sampled failures.

Launch bounds $k$ uniformly for bounded slack. After factoring $k^2/(9a^4)$ from the excess over $1/3$, the center test and operator upper bound agree to relative $O(\rho)$, even for arbitrarily small $k>0$. Thus $k_c=3a^2\sqrt\delta/M$. This is a supremum over **varying** laws: shrinking (20b)'s subtraction and rebuilding (11) before either sign gives the inner trials, with $h$ unchanged and (21) satisfied uniformly. The point multiplier is $\rho^3\mathcal I_v/[4(120-\mu)]$ per unit $k$. The positive small-aperture moment in (10a) and its upper counterpart give the same order for every such normalized average, not the same coefficient.

**Localization and inversion.** Only the two spatial centers at $s=\pm s_*$ can saturate the limiting norm: away from $y=0$ the affine-square weight is positive almost everywhere and samples an interval of arguments. Compactness excludes all other regions up to small neighborhoods. In each, the four signed material eigenvalues dominate the probe; no opposite product can increase the absolute maximum. The signed directional Hessian at the peak equals $3\sigma J^{(4)}(\sigma s_*)$ times the angular average of the product of two squared nonzero affine functions, one from the unit direction, one from the unit displacement. The average has a positive minimum by compactness. The first-order perturbation has zero event gradient there: the time term differentiating $\Omega$ cancels that differentiating the angular mean of $J'$, and the first moment of $n$ is zero. The remaining gradient and second derivatives of the correction are $O(k^2\rho^2)$ uniformly by smooth dependence on $pp^t$. Completing the square loses at most $O(k^4\rho^4)$ in the normalized quadratic form. Min–max transfers this **one-sided** estimate to each ordered eigenvalue; the center gives the other side for the optimal product. No derivative across a closing eigenvalue gap is needed.

Use $\sigma=+1$ for future only and $-1$ for two-sided, $C=a(s_*-V/M)>0$, $Q=V^2/(3a^2)$, $D=(C+a s_*)/2$. At the unshifted peak put $g_c^2=1-Q\epsilon^2$. Then $X/M=(1-Cr)/g_c$ and $(T-X)/M=(1-a s_*r)Q\epsilon^2/g_c^3$. Thus $R=1-Cr+Q\epsilon^2(1-Dr)+O(\epsilon^4)$ there. The past sign wins on the two-sided test. Setting $Y=k/k_c$, the boundary obeys $1=Y(1-Cr)+br^2Y^3(1-Dr)+O(\rho^4)$. Inverting gives coefficients $C,C^2-b,C^3-(4C-D)b$ in signed powers. The $3Cb$ term from $Y^3$ cannot be dropped. The polynomial derivative in $Y$ tends uniformly to one on $[1/2,2]$; comparing at offsets $\pm\mathrm{const.}\,\rho^4$ proves (21n), not merely a formal substitution. The quadratic and cubic zeros occur at slacks 240.33446 and 79.61730, not at those physical radii.

## 2. Separate journal candidates [4]

I independently hashed bytes 1–8329 as `920397a0302f6c3825b51c1fcb2116fe209e3b8ca748a31056dc93758656209e` and bytes 1–11395 as `273c8666b47f07f8f57927ac58cbf7b66e96a79af5c1e74c19a01592a619c969`. No result here is attributed to [1] or either comparator.

**R21v10E1 / P12t.37 — passes for sufficiently small positive $\epsilon,\rho$.** Fix an orthonormal two-frame $U_2$ in the symmetrically normalized material axes. For $f=\det(U_2^t S_g U_2)$ the peak Hessian at zero parameters is the sum of the two directional second derivatives above times the signed peak eigenvalue (equivalently use the signed form and $M$). Gradient squares vanish. This gives a **uniform** concavity constant on fixed convex neighborhoods for every plane. At the on-axis optimum of $TX$, a plane loses $X(T-X)\eta^2\ge c_1\epsilon^2\eta^2$ for some fixed $c_1>0$, since $V\ne0$. Its gradient is zero for time-containing planes by spatial inversion symmetry and axial stationarity; it is zero for every plane at $\epsilon=0$ since the axial optimizer then remains at the old time. The determinant is polynomial in the projector by the two-trace identity. Differentiate the gradient in $\epsilon^2$ along the smooth optimum and compare projectors to a time-containing one at distance $\sqrt2\eta$ in Frobenius norm (retain a spatial line). This gives $O(\epsilon^2\eta)$, even near $\eta=0$. The spatial or temporal gain $O(\epsilon^4\eta^2)$ cannot pay the loss. Strong concavity pins the event for $\eta=0$; spatial direction remains free. Reflection ties the two local optimal values at $\rho=0$ even when $\epsilon\ne0$; the past-minus-future derivative at zero parameters is $2C$ in $R$, positive by continuity for small loading.

**R21v10E2 / P12t.38 — passes.** In $t>-1$, $|t|+|x_2|<10$ the seed-free domain gives the same local product; $\Omega$ is uniformly bounded. The active angular fraction is at most $1/|y|$ for $|y|>1$ and zero when $|s|>1+|y|$. Both the Hessian and scalar normal term vanish uniformly at scaled infinity, while the inverse factors stay bounded for small loading. Thus a compact localization works even on this open region, whose relevant centers are interior. No statement through the selector front.

**R21v10E3 / P12t.39 — passes.** At $r=0$, $R=J''(z)/[M(1-\epsilon^2J'(z)^2/(3a^2))]$ near the positive center. At $\epsilon=0$ the first derivative at $s_*$ vanishes for every small $r$. Hence at that point $R_z=2VM\epsilon^2/(3a^2)+O(\epsilon^2|r|+\epsilon^4)$, $R_{zz}\to L_4/M<0$. The implicit optimum moves by $-2VM^2\epsilon^2/(3a^2L_4)+O(\epsilon^2|r|+\epsilon^4)$, inward. The quadratic gain $-R_z^2/(2R_{zz})$ adds $G_4Q^2\epsilon^4$, $G_4=-2M^3/(L_4V^2)$. Independently, at the outer root of $p_4$, this ratio is
$$
\frac{4u(u-1)(2u^2-6u+1)^3}{(-p_4'(u))(1+2u-2u^2)^2}.
$$
Inserting lower numerator and upper denominator endpoint products for $5.2936002<u<5.2936003$ gives $G_4>2.2883$; no exponential rounding is needed.

**R21v10E4 / P12t.40 — passes.** The unshifted fourth term is $Q^2\epsilon^4$ at $r=0$; the coefficient of $\epsilon^2$ above is exactly affine in $r$. Add $(1+G_4)b^2r^4Y^5$ to the normalized equation with remainder $O(\rho^5)$, uniformly for bounded slack. The inverse fourth coefficient is $C^4-(10C^2-4CD)b+(2-G_4)b^2$. Its linear and quadratic coefficients are negative, so it has one positive zero, slack $39.26014216$ ($P\simeq315.451$). “Negative at 40” means **slack**, not radius. Freezing the time gives a different leading sign for large slack. §6 solves the squared equation coefficient by coefficient rather than subtracting almost equal finite-drift values. This verifies coefficients, not an accuracy claim about the journal's decimal iteration.

**R21v10E5 / P12t.41 — passes off graph.** At $(100.25,17.5,0,0)$, $117.5-100.25-\mu-\rho>17$ and the selector plateau holds, so both gradient subtractions vanish locally. With $d=\mu B_{\rm w}/a^2\in(0,1)$ the axial entry is proportional to $1-dS(c+1/2)$. The selector–axial numerator is $-H''_{xx}/2+(H'H^{-1}H')_{xx}/4$, derivatives in $c$. The inverse term is nonnegative, not diagonal-only; probe slots vanish. Dividing by $hH_{xx}$ at $c=-1/4$ gives the stated bound. Even $B_{\rm w}>13.89$, $S''(1/4)>8$ force the quoted $P>1.49\cdot10^{21},2.64\cdot10^{10}$ at the example drift. This excludes 400 for (20a) and 120 for the rebuild, **not** $2.2\cdot10^{19}$ for (20b) by this lower bound. The actual selector values are $\pm1$.

**R21v10E6 / P12t.42 — passes with constant selector block and no cross block.** Matrix Cauchy–Schwarz yields $h\mathcal K_{cx}\ge-f''/f$ for $f=\sqrt{H_{xx}}$. Here derivatives are in the selector argument with $h$ fixed in the ambient metric. A nonpositive supremum would force convexity and contradict $f'(-1/2)=0$ and the strict drop. For $m_g=h\sup\mathcal K_{cx}\in(0,\pi^2/4)$, variation of constants over length one with nonnegative sine kernel gives $\sqrt{1-d}\ge\cos\sqrt{m_g}$. Larger $m_g$ satisfies the result directly. Thus $m_g\ge(\arcsin\sqrt d)^2\ge d$. This is not a lower bound on all loaded solutions with arbitrary selector metric.

## 3. Inherited requests rechecked against v10

**M3, v2M1, v6E1, v7M1, v7P1 — addressed (§§1–3, 6).** For the left and right positive overshoots the material rates are $mI'-b_m,b_m$, respectively, with **opposite** longitudinal flux corrections. The negatives in the earlier disagreement describe inward offsets. The derivative of a squared positive part vanishes at its switch, even at coincidence. The distance gradient costs at most twice the remaining time on positive weight. In (5) the longitudinal energy difference costs at most one energy, as do each mixed product and the field–velocity term; damping leaves a strict negative energy term. A source at the tip alone cannot defeat the weighted estimate. In (6) projection commutes with spatial differentiation, not multiplication; the gradient constraint yields the indicated transported rows. Taking one grade for the tail and another for the operator controls the forced comparison, not uniformly in shrinking data. The wide time cutoff precedes the flat collar test; $R_0+|t|<D_{\rm box}$ leaves clearance even for negative time by dilation. Only after the limit is support recovered. See §5 for exact quantifiers.

**M1, v3M1, v2M4 — addressed (§§3–4).** Transverse projection contracts differences, and integrating the continuous drift gives the interior derivative; require $m\ge0$ (the half-negative axial example breaks the bound). Unsquaring requires nonnegative launch radius (at radius $-1$ the zero-drift point path would contradict 121). The mismatch enclosure gives squared radius at most $6.25+400-16.5^2=134$ including the closed aperture. Positive distance and time are essential to cancel the sample quotient. Radial launch only: at the on point time the opposite equal-radius point is silent by local agreement. Nonzero response infima from launch precede the two point minima by $\rho$; contact is silent. Latest central time realizes both aperture cutoffs: strict on below $\rho$, off silence through $\mu-\rho$. The restricted unweighted moment $3\rho^2/32$ yields (10a); it needs nonnegative unit mass.

**P3, v2P1, v3P3, R2, R5, S10b/.6 — addressed (§§4–5.3).** The discrepancy support can travel less than 21 from radius 18 before the upper cut. Thus either the selector is constant or both curvatures and wave gradients agree locally. Interpolate squares, not waves; neither gradient subtraction is windowed. The time material equation includes $-F'(\partial\psi)^2/2$. Varying first, the scalar Hessians cancel in the divergence; only after both auxiliary equations vanish does Bianchi plus invertible material differential give the other four. In $(-+++)$ the four material fields, selector and probe have kinetic sign $-M_*^2/2$ with positive target, $M_*^2=1/(8\pi\ell_P^2)$, $\hbar=c_{\rm light}=1$. No potential, anomaly, free quantum species count, state, finite curvature counterterm or order reduction. Frame curvature scales as $L^{-2}$; dimensionless frame Einstein components give densities in Planck units after division by $8\pi(L/\ell_P)^2$. Exterior $3M_*^2a^2/(L^2\Omega^4)$ integrates to infinity, not an ADM mass.

For **each of NEC, WEC, DEC, SEC**: every kinetic block and sum (also evaluated off shell), both slab Einstein tensors, both zero slab residuals and the off operational tensor pass. Each positive square has nonnegative null stress, trace-reversed timelike value and density dominating flux. The on operational tensor, both naturally continued Einstein tensors and their prescribed residuals fail all four somewhere by negative null contractions and timelike limits. Unspecified operational matter, quantum terms and associated residuals are unknown for each. Subtraction from $G$ alone defines a residual, not a matter realization.

**M2, v2M2, v3M2 — addressed (§§5.3–5.4).** With the rotation commutator in (16), the mid-wall operational contractions are $-4\mu^2$ and $-16\mu^2-8\mu/35$; add $4a^2/\Omega^2$ for the same Einstein null vector. At the second transverse point subtract also $b_m a^2/\Omega^2$ in the moving slot. Axially the correction is $a^2/\Omega^2-3a\partial_x b_m/\Omega$. Peak speed $2\mu<1$ removes the large branch, then $B_{\rm w}>13.89$ yields the two strict ceilings $7.2\cdot10^{-8}$ and $2.25\cdot10^{-9}$, not feasibility. The orthogonal angular moments $1,\sqrt3\nu$ give the rank-one test attained at the center at reciprocal argument $(3+\sqrt7)/2$; $\epsilon<.003137$. My integer upper sum matches §5.4, hence $5.05\cdot10^{-29}$ bounds all joint point readings, not sharply.

**v2E1, v3P4, v3M3, v3P5 — addressed.** Launch requires common bound at least 1.9785; the specified extension costs $>615$ at the origin taper. At fixed ordinate 332.6 the cap slope is constant through its transition, so reflection replaces it by a sharp midpoint. Differentiating at fixed ordinate gives $a(t/332.6-1)/2$ before the trim and magnitude $>1454$ after. Thus the $4.72\cdot10^{-36}$ ceiling and gains above 34 and 82 concern (12) with its extensions, not $h=\epsilon^2$ alone. Both-slot conversion $9(1700)1.002^2+6a^2<16000$ suffices. In the ten weighted rows each transport commutator repays the lost derivative, growth coefficient $1/2+\sqrt{10}(3+4\sqrt3)<33$ for one unit. Twice the squared Fourier weight minus the isotropic squared weight is $1+\sum_i(\rho\xi_i/4)^4$; the displacement pole is integrable. Initial coefficient including growth below 6.387 gives row bound $4(6.4)/\sqrt\pi<15$, trimmed partials below 17; selector estimate below $9\cdot10^6$. Separate entry costs $(3.04,1,2.89)10^{-8}$ each fit $a^2/32$. Slab minima $h\simeq3.125\cdot10^{-44},10^{-22}$; probe infimum $1/1.001^2$, full target infimum zero. Varying laws, (20b) and the launch ceiling sandwich the unconstrained supremum at order $\mu^2$.

**P1, v2P2, v5P1, R3, S10d/.1 — addressed (§5.5).** At $L/\ell_P=3\cdot10^{17}$ and example drift the central test is $2/225$. In Planck units the separate law has launch derivatives below $1.23\cdot10^{-23}$ and $1.10\cdot10^{-25}$, common smaller; off normal curvature below $6\cdot10^{-41}$, both wall samples below $1.3\cdot10^{-48}$ including the linear null term. The separate point range $[3.43\cdot10^{-42},1.92\cdot10^{-41}]$ is outward. Integrating the launch half-square gives energy bounded by $\epsilon^2(L/\ell_P)\rho^3/(12e^2)$ in Planck energies, compensated by the material subtraction. Neither packet nor on-wall relative second derivatives admit a finite uniform scale: squared log slopes diverge at fourth inverse order approaching the edges, even excluding the zeros.

**v7P2, v8M1, v8P1 — addressed (21a–d).** At launch (21i) has the common normal shift and only a mixed radial Hessian pair. Subtract products of $-c_{\rm L},-c_{\rm L}\pm d_{\rm L}$ from $-1/3$, retaining the probe among the three common directions. Simple principal wedges attain both extrema; arbitrary unit wedges only mix their values. This gives exactly (21d). The peak scaled gradient at reciprocal argument $(3+\sqrt3)/2$ suffices to defeat the two sampled scales; taking the minimum time entry instead gives the upper passes at 85 and $5\cdot10^{18}$. **v8M2, v8P2**: at fixed $P>\sqrt{800\pi/3}$ the first (21e) inequality bounds $k$ by $a^2\sqrt{3\delta+2}/W_{\rm pk}$; every strict inner ratio works eventually by rebuilding. The center excludes equality at the floor. **v8E1, v8E2**: tilt also requires $k^2\rho=O(\delta)$; a small multiple of the smaller cap fits both. The product peak is at $3/2$, not the gradient peak. Uniform expansion and uniqueness there and on the radial shell give the two slope constraints in (21h); at zero second budget coefficient the tilted slope is $-a/9$. No inference of higher contact.

**v2P4, v3P2, M4, P5, v2E2, S08e, S10e/.8**: addressed except the new M1 collision. The key separates integration variables, grade, field, time, frame indices, radial profile, box, drift increment/path, tolerance and flat metric. At a mark $L\,dt$ is operational; fixed interior coordinates add $\sqrt{1-b_m^2}$ and Einstein increments also multiply by $\Omega$. The gap is 150000 operational Planck times at the example scale. With (7) the polar primitive gives signed selector $\pm S(t-10)$ at $B$, saturated by 11. A setting change alters distant launch data; polarity alone preserves stress. At the rider time both miss by $\mu/2>\rho$. No late localized command or recorded bit.

**P2, v2M3, v2P3, R4, S10.7 — addressed (§5.6).** Saturation excludes timelike competitors on every axial subinterval. Affine increments $dt,\Omega^2dt$ reach both slab cuts finitely; full spatial slices do not prevent incompleteness and smooth extendibility. Bounded speed gives Cauchy slices, the log time-speed bound excludes interior causal geodesic ends, and positive scale floor plus conserved momenta give divergent tails. Only the specified continuations are thereby causally complete and continuously inextendible [8]. No spacelike completeness inference. At 123.25 the Einstein null contraction is negative, about $-2.48$; the complete axis integral leaves $-2\int(\Omega')^2/\Omega^4\,dt$ after the vanishing boundary term. Not a loaded violation. Reciprocal convexity gives 679.151439 remaining affine units at most **within** the retained-cone chart. Independently the radius-2000 sphere has expansions $-.001,-.003$ and positive averaged mean-curvature pairings. With continuing achronality, noncompact Cauchy surface and null convergence, [9] gives future null incompleteness, not necessarily of the axis. No universal extension exclusion.

**v5M1, v5P2 — addressed (§5.8).** Extending the proof, not the formal cutoff, to 120.5 gives squared mismatch radius $\le158.36<289$. Integration supplies one extra radius factor, distance differencing another drift factor. Constant, linear and quadratic plateaus give positive, zero and negative contrast respectively, sharp $O(\epsilon\mu^4)$ in general. Einstein weighting replaces the linear plateau by $T_{\rm obs}-aT_{\rm obs}^2$ and restores positive contrast. Uniform derivative convergence forces proportionality on the diameter under pointwise little-oh there, not at one mark. The right-sided flat remainder affects only the off packet.

**v5M2, v5P3, v6M1, v6P1 — addressed (§5.9).** The spherical multiplier uses absolute lower distance; the bump convolution is positive on the open annulus with closed support. Accumulating cancellations force an entire function constant, then zero by real decay. Positivity forces boundary support at .05, and (27) propagates strict alternating derivative signs through $\pi^2$ in positive orders. Triangular moments fix longitudinal projection only. **v6M2, v6P2**: normalized chords compare by both endpoint inequalities on the concave band, strict off the forward tip. The bracket signs in §6 illustrate the uniform trigonometric bounds. Unique atom at contact, smooth infimum above. **v7M2, v7P3**: at radius $\le.024998$ positive mass must lie above distance 120.0249, delaying new on-center returns past $120.0498-\mu$; even the stronger historical .972 fraction follows by balancing $.99(1.90)/(120.0249)^2$ against $.053/120^2$. The rear point and center defeat unrestricted delay. No need to import sharper optimization.

**v7E1, v7E2, v7E3 — keep separate [14].** Conditional on the critical two-stream eigenvalue: supporting-plane quadratic barriers give linear boundary decay for bounded forcing, then half-distance balls bound gradients, so [15] gives uniform approximation and first-mode orthogonality fixes normalized flux. Boundary cutoffs cost $O(\text{radius}^2)$. Projected disks lift near circles covered by inverse-radius many balls even at poles, giving linear marginal mass. Separated angular laws of dimension $d_{\rm az}$ on a positive-mass band away from poles give the matching lower dimension $1+d_{\rm az}$ by product mass and upper by covers. No spectral threshold numerically determined here; these are not single-drift or manuscript claims.

## 4. Primary comparisons

**M5, P4, v3P1 — addressed (§§5.5–5.9).** I opened the full primary editions at the equations and theorem statements listed below, not just abstracts. Bär [7] uses the covector cone containing $dt$ (past-directed time gradient); least eigenvalue $\xi_0+b_m\xi_1-|\boldsymbol\xi|$ is positive there. Smooth globally hyperbolic geometry and spacelike Cauchy data suffice for the five **linear** rows. Earlier slice energies, not closed supports alone, yield strict intermediate forcing. The gradient defect has homogeneous transport. Galloway et al. [8] need a smooth time-oriented globally hyperbolic, timelike complete source for same-dimensional continuous inextendibility. Kunzinger et al. [9] reverse both curvature and contraction; Ricci agrees, pointwise null convergence suffices in the $C^2$ case, and their mean curvature is averaged.

Vasilić [10] already has the same signature and Ricci sign, identity graph, unconstrained four-scalar target, action with $1/\kappa=M_*^2$ and invertible Bianchi inference. Nashed–Nojiri [11] v2 changes the covariant variation sign from plus to minus. With zero multipliers and potential, tracing (16) and taking $2\mathcal G=M_*^2G$ gives the **plus** action coefficient $-M_*^2\operatorname{Ric}$ without off-diagonal division. No use of constrained stability. Alcubierre [12] moves the center, uses ADM shift $-b_m$ in this notation, opposite extrinsic curvature and a stress factor $1/(8\pi)$ in gravitational units. Low [13] fixes matter equations and compares maximal developments outside a decision region. Printed normal density and momentum do not specify full scalar Cauchy data. The contribution here is simultaneous positive reconstruction, not priority for propagation or the one-metric trick.

Kuchment–Kunyansky [16] differentiate time times the normalized spherical mean for displacement data, unlike the velocity formula here. Kuznetsov [17] gives the undivided Helmholtz multiplier, valid at a zero where division fails. Kow et al. [18] discuss volume on congruent copies, not weighted axial translates. Helset et al. [19] use a plus kinetic term, the same curvature order and massless, linearly realized setting; (23) combines two curvatures with different momentum invariants at the vacuum. No 1% threshold or scattering result on this evolving solution follows.

**R6, R7, S10a/.2**: decline round completion and cosmology merger for full Euclidean slices with a distinct classical law. **R9, S10c/.3/.10**: abstract and §5.7 distinguish stationary trace, cosmology, engineering and public-pipeline claims. **S11a, S11a.1, S11b, S11b.1–2, S10.9**: no anomaly, Jordan matter or reduction-of-order hypothesis here. Historical cosmology editions and corrections unchecked here, not closed. No transfer to sibling R10–20, R22–24, S01–04, S05b–d or S08a–d [20].

## 5. Evidence, quantifiers and release

**M3, M6, P6, v3M4, S05a analogue, S12b/S10.4 — static pass, not replay.** I fetched anonymous pinned public sources [5–6]. The normalized definition block from Pulse through Loaded agrees across both specifications and both proofs, and each theorem header occurs in its Main. I located the 45 named anchors in §6, including the opposing flux signs at 227, wave construction 6126–49, adaptive order 7125–48 and assembly 7213–38. Determinant $-1$, inverse longitudinal block $(-1,-b_m;-b_m,1-b_m^2)$, density factors $h\Omega^2,1$, coordinate Ricci contraction, fixed-argument selector derivative and unwindowed subtractions agree. No unsupported register endorsement is needed.

- 162, Challenge 266–310, Main 1842–1960: independent comparison, **conditional** mission given Inputs and positive magnitudes. Its extension example does not imply slab nonuniqueness.
- 177, Challenge 8–48, 65–185, 198–240: no cutoff monotonicity assumption. Comparison for global smooth pairs and nonnegative drift, $0<T_{\rm obs}\le120$, strict intermediate forcing and closed reach. Evolution for every **real** drift, compact smooth velocity, zero displacement, global smooth extension but equation only on the open slab. A **single** existential tuple before both Booleans, global material positivity and positive auxiliary coefficients, plateau even past the slab, loaded identities only within. The reference sample requires positive distance and time. Clock, point minima, off-ball exclusion, (9), lower (10), signs and silence are root clauses. The general mixed inequality is intermediate here; (8) is not an all-time formula after trim. No upper loading, numerical diagnostic, (10a), full variational system, rider, continuation, optimization or detector certified.

**v2P5, v3P6, v6E2, R1 — partial.** Both nine-file public sets matched the local SHA-256 values; all seven inputs each matched both checksum list and receipt map. My digest prefixes (full values in §6 of [1]):

| Receipt / named comparator target | Challenge | Main | Receipt file |
|---|---|---|---|
| 162 Mission.one | c02b3df80d7a41e5 | c2758a1f5813f5a7 | 657195baa586f30c |
| 177 Mission.positive_realized | 8e6c30a2d229137e | 95b9f521d5d4aa88 | ed9b4faa457d8650 |

Both plain records: accepted exit 0, nanoda and lean-default, reported sidecar match, run-file configuration; Challenge versus Main, named target only, permitted Classical.choice, Quot.sound, propext. Challenge holes are not proofs. Both Lean v4.35.0. I checked identical package records and public commit SHAs: Mathlib 56a005855ea1, plausible dfa4f38190d0, LeanSearchClient d6b4c7be5be7, importGraph a41f0e9a4dea, proofwidgets df72b022e558, aesop 4a174c490d87, Qq dce0ad79c486, batteries 66e469188fe0, Cli c24fe6078c63. The full Mathlib request, resolution, tag and reported export head agree. Lake [21] compares the request with **inputRev** v4.35.0 before overrides, explaining the warning without proving historical imports. The transition definitions [21] match (3).

**v7M3, v7P4, H1 — labels supported internally, unavailable publicly.** I checked historical call/result metadata in the original-project archive, not just [22]. On 12 December 2026 UTC the 07:17:58 check returned at 07:18:12 with one error at line 901 and sorry count 2. The **separate** 07:18:23 record 195 has one error and sorry count 0. The diagnostic exists internally; the ledger count does not replace the raw check count. In §6 separate that internal diagnostic from the unavailable failed-source snapshot rather than inferring that both are lost. Neither identifies the full failed source, and the lesson digest is not its hash. After editing, the 07:18:35 check returned zero errors and zero sorries. Submission calls 07:18:55 and 08:47:13 precede verification requests 07:19:33 and 08:48:09 respectively. Distinguish reported proved attempts 196 and 208 [22] from comparator receipts 162 and 177. No rejection inferred; no transcript or failed source exported here.

**v5M3, v8M3, v9M3, v9P3 — order through v9 checked.** I matched the backfill Challenge/Main pairs, pinned path history [23], each previous manuscript in the immediate parent from v2, and all sixteen public v9 report hashes. Commit file changes checked via metadata or public commit HTML where the API returned 403. Prefixes in publication order:

| Revision | Commit / parent | Draft SHA-256 | Reports added |
|---|---|---|---|
| 1 | a1d557c7 / 8c403a4e | 3edc85796c34 | 1–2, both revise |
| 2 | 765f4876 / 1e9312c8 | f6cfc38a83a7 | 3–4 |
| 3 | 39b544fb / adfb82e9 | 939c8f749dc3 | 5–6 |
| 4 | e86e4b11 / eab1c140 | 0929bb01ef70 | none; interrupted [22] |
| 5 | 87deb285 / 47f542b5 | 8b9dbe44f972 | 7–8 |
| 6 | d0988fe5 / 9865df7e | 0e823e30e2a1 | 9–10 |
| 7 | bb2b9a66 / 44bd2609 | f0b4004bce5d | 11–12 |
| 8 | dc8537a9 / 782528a4 | bddbaf85d87f | 13–14 |
| 9 | 861f6210 / f6debd56 | dc897aa55952 | 15–16, d9482c20cb77 / d2dbcf0d9c44 |

**R21v10M2, v2M5, P7, S12a,c/S10.5, R8 — hold.** Check the public release candidate, parent, exports and both roles with separately executed calculations on identical bytes. I did not access the other current assessment. Obtain the missing historical input and original build/checker evidence from the custodian; internal-only or absent records are not publicly replayable. Independently replay both exact roots with actual checkouts, overrides, caches, warning resolution, configurations, checker versions, logs and exits. A clean replay cannot establish historical imports. Require a dated **human QFT-on-curved-spacetime specialist review before submission** of these equations, diagnostics, acquisition and extension limits, and disposition of each objection. Reassess changed bytes.

## 6. Independently executed calculation

Command: `node -` with the first block on standard input. I ran this original program via isolated JS eval, exit 0; no evidence code executed. Assumptions: binary64 except the BigInt upper sum, §1 sign, eight smooth local shift/log-scale jets (scale normalized to one), six smooth spacelike graph jets in rescaled axes and six constant-selector-block path jets. I form lowered connections and curvature from coordinate metric derivatives, contract for the moving-frame comparison and compare **all** 225 target wedge entries per graph, plus one selector–axial entry per path. Tolerance $2\cdot10^{-11}(1+|\text{expected}|)$. These are sampled reduction checks, not polynomial identities by sampling. The series uses Taylor recursion for the exponential and solves the squared center equation through order four including motion; no subtraction of order-one values at tiny radii. The printed rows are comparison counts; peak data and displacement; gate derivatives, loss and two radii from the lower bound; three center samples and upper tests; three slack/radius zeros; signed-power coefficients at slacks 1, 40, 240; a ratio lower check; exponential, loading and trim margins; integer sum; and endpoint signs and roots at the example drift and excluded ceiling. Last floating digits may vary.

```js
// Arbitrary 2-jets of the metric; differentiate in a coordinate basis.
const list=(n,f)=>Array.from({length:n},(_,i)=>f(i)), mat=(n,f)=>list(n,i=>list(n,j=>f(i,j)));
const dot=(x,y)=>x.reduce((s,v,i)=>s+v*y[i],0), id=(i,j)=>+(i===j);
let n, axes, count=0;
function dim(m){n=m;axes=list(n,i=>i)}
const zero=()=>0, jet=(v,d=zero,h=zero)=>({v,d,h});
const add=(x,y)=>jet(x.v+y.v,i=>x.d(i)+y.d(i),(i,j)=>x.h(i,j)+y.h(i,j));
const mul=(x,y)=>jet(x.v*y.v,i=>x.d(i)*y.v+y.d(i)*x.v,(i,j)=>
 x.h(i,j)*y.v+y.h(i,j)*x.v+x.d(i)*y.d(j)+x.d(j)*y.d(i));
const times=(c,x)=>mul(jet(c),x);
function check(x,y){if(!(Math.abs(x-y)<2e-11*(1+Math.abs(y))))throw Error([x,y]);count++}
function curvature(m){
 const g=mat(n,(i,j)=>m[i][j].v), a=list(n,i=>g[i].concat(axes.map(j=>id(i,j))));
 for(const k of axes){let pivot=a[k][k]; if(Math.abs(pivot)<1e-9)throw Error('pivot');
  a[k]=a[k].map(v=>v/pivot);
  for(const i of axes)if(i!==k){let c=a[i][k];a[i]=a[i].map((v,j)=>v-c*a[k][j])}}
 const inv=a.map(row=>row.slice(n)), inner=(x,y)=>dot(x,inv.map(row=>dot(row,y)));
 const c=mat(n,(i,j)=>axes.map(k=>(m[k][j].d(i)+m[k][i].d(j)-m[i][j].d(k))/2));
 const R=(i,j,k,l)=>(m[i][l].h(j,k)+m[j][k].h(i,l)-m[i][k].h(j,l)-m[j][l].h(i,k))/2
    +inner(c[i][l],c[j][k])-inner(c[i][k],c[j][l]);
 return {R,g,inv};
}
const wedge=(g,i,j,k,l)=>g[i][k]*g[j][l]-g[i][l]*g[j][k];
const {sin,cos,sqrt,exp,PI}=Math;
for(let z=1;z<=8;z++){
 dim(4);
 let b=jet(.4*sin(z),i=>cos(5*z+3*i),(i,j)=>sin(2*z+i*j+i+j));
 let u=cos(4*z), w=sin(7*z); // log conformal scale jets, scale 1 here
 let A=jet(1,i=>i?0:2*u,(i,j)=>i+j?0:2*w+4*u*u);
 let {R,inv}=curvature(mat(n,(i,j)=>mul(A,i+j===0?add(mul(b,b),jet(-1)):i+j===1?times(-1,b):jet(id(i,j)))));
 let ric=mat(n,(i,j)=>axes.reduce((s,k)=>s+dot(inv[k],axes.map(l=>R(k,i,l,j))),0));
 let e=mat(n,(i,j)=>id(i,j)+(i===0&&j===1?b.v:0));
 let a=(f,i,j)=>(f(i)*id(j,1)+f(j)*id(i,1))/2;
 let K=mat(n,(i,j)=>a(b.d,i,j)), O=mat(n,(i,j)=>K[i][j]-b.d(i)*id(j,1));
 let B=i=>b.h(i,0)+b.v*b.h(i,1), tr=b.d(1), space=[1,2,3], sum=f=>space.reduce((s,i)=>s+f(i),0);
 for(const i of axes)for(const j of axes){
  let l=i||j;
  let y=!l?-B(1)-sum(k=>sum(t=>K[k][t]**2))-3*w-tr*u:
   !i||!j?(id(l,1)*sum(k=>b.h(k,k))-b.h(1,l))/2:
   a(B,i,j)+sum(k=>K[i][k]*O[k][j]-O[i][k]*K[k][j])+(tr+2*u)*K[i][j]+id(i,j)*(w+2*u*u+tr*u);
  check(dot(e[i],ric.map(row=>dot(row,e[j]))),y);
 }
}
console.log('Ricci',count);count=0;
for(let z=1;z<=6;z++){
 dim(6); // rescaled material axes, probe, selector
 let o=1+cos(z)/5, h=.7, F=jet(o**-2,i=>i?0:2/(sqrt(3)*o**3),(i,j)=>i+j?0:2/o**4);
 let P=axes.map(i=>i>=4?jet(0):jet(.22*sin(i+z),j=>j>=4?0:cos(i*j+i+j+z),
  (j,k)=>j>=4||k>=4?0:sin(i+j+k+z)));
 let p=P.map(x=>x.v), g0=sqrt(1-dot(p,p));
 let {R,g}=curvature(mat(n,(i,j)=>i===5||j===5?jet(h*id(i,j)):
   mul(F,add(jet(id(i,j)),times(-1,mul(P[i],P[j]))))));
 let L=mat(n,(i,j)=>-(P[i].d(j)/o+g[i][j]*p[0]/sqrt(3))/g0);
 for(let i=0;i<n;i++)for(let j=0;j<i;j++)for(let k=0;k<n;k++)for(let l=0;l<k;l++)
   check(R(i,j,k,l),i===5||k===5?0:-wedge(g,i,j,k,l)/3-wedge(L,i,j,k,l));
 let J=mat(n,(i,j)=>jet(i===j?(i===5?h:2):i+j===1?.3:0,
  u=>i===5||j===5||((i===4||j===4)&&(i!==j||u===5))?0:sin(z+i+j+u),
  (u,v)=>i===5||j===5||((i===4||j===4)&&(i!==j||u===5||v===5))?0:cos(i*j+u*v+z)));
 let gate=curvature(J), col=J[1].map(x=>x.d(5));
 check(gate.R(5,1,5,1),-J[1][1].h(5,5)/2+dot(col,gate.inv.map(row=>dot(row,col)))/4);
}
console.log('graph+gate',count);
// Taylor coefficients at s: (1-(s+x)^2)u=-1, dv=v du, J=(s+x)v.
function deriv(s){let d=1-s*s,u=[-1/d],v=[exp(u[0])],out=[],f=1;
 for(let i=1;i<=4;i++){
  u[i]=(2*s*u[i-1]+(u[i-2]??0))/d;
  v[i]=v.reduce((t,c,j)=>t+c*(i-j)*u[i-j],0)/i;
  f*=i;out.push(f*(s*v[i]+v[i-1]));
 }return out}
let s=.9;for(let j=0;j<7;j++){let [,,p,q]=deriv(s);s-=p/q}
let [V,M,,L]=deriv(s),a=.001,C=a*(s-V/M),A=-2*V*M*M/(3*a*a*L);
let format=(...x)=>console.log(x.map(t=>t.toPrecision(10)).join(' '));
format(s,V,M,L,A,-2*M**3/(L*V**2));
let rho=5e-17,mu=1e4*rho,ha=1e-6/(32*(1+1e36)),hb=1e-22;
let p=1/(1+exp(8/3)),v=p*(1-p)*160/9,d=p*(1-p)*((1-2*p)*(160/9)**2-3328/27),o=1-100.25*a;
let B=2*o*o*d-6*a*o*v-4*o*o*mu*v*v,loss=mu*B/(a*a);
format(d,B,loss,...[ha,hb].map(h=>sqrt(400*PI*d*loss/h/(1-p*loss))));
for(let [e,P,U] of [[sqrt(ha),85,400],[1e-5,5e18,2.2e19],[1e-6*rho,40,120]]){
 let k=e/rho, t=sqrt(.8),[l,j]=deriv(t),g=sqrt(1-(.553*e/a)**2/3);
 let x=k*((1-a*rho*t)*j+a*rho*l)/(3*a*a*sqrt(1-(l*e/a)**2/3));
 let y=1.000001*k*6.411/(3*a*a*g**3)+.553*e/(3*a*g);
 format(8*PI*(1/3+x*x)/P**2,8*3.14160*(1/3+y*y)/U**2);
}
// Solve the unexpanded squared product in truncated series in signed radius r.
const ts=x=>[x,0,0,0,0], plus=(x,y)=>x.map((v,i)=>v+y[i]), sc=(c,x)=>x.map(v=>v*c);
const prod=(x,y)=>x.map((_,i)=>x.slice(0,i+1).reduce((t,v,j)=>t+v*y[i-j],0));
const one=ts(1),r=[0,1,0,0,0];
function series(delta){let k2=9*a**4*delta/(M*M),Y=ts(1);
 for(let order=1;order<=4;order++){
  let e2=sc(k2,prod(prod(r,r),prod(Y,Y))), dz=sc(A,e2);
  let j=plus(ts(M),sc(L/2,prod(dz,dz))),v=plus(ts(V),sc(M,dz));
  let O=plus(one,sc(-a,prod(r,plus(ts(s),dz))));
  let g2=plus(one,sc(-1/(3*a*a),prod(e2,prod(v,v))));
  let f=prod(O,j),t=sc(a,prod(r,v));
  let lhs=prod(prod(Y,Y),prod(plus(f,t),plus(f,prod(g2,t))));
  let rhs=sc(M*M,prod(g2,g2));
  Y[order]=(rhs[order]-lhs[order])/(2*M*M);
 }return Y}
for(let j=2;j<=4;j++){let lo=0,hi=300;for(let i=0;i<55;i++){let mid=(lo+hi)/2;
 if(series(mid)[j]>0)lo=mid;else hi=mid}format(lo,sqrt(800*PI*(lo+1/3)))}
for(let delta of [1,40,240])format(...series(delta).slice(1));
{let u=5.2936002,w=5.2936003;console.log('G4 lower',4*u*(u-1)*(2*u*u-6*w+1)**3/(16*w**3-96*u*u+128*w-36)/(2*w*w-2*u-1)**2);
console.log('other',exp(2.822876),sqrt(3)/.5522*.001,2.25e-13**2*1.216e-7/4/119.99/2.718,Math.pow(10,-6)/(32*(1+1454**2)),sqrt(1e-6/(32*(1+1454**2))));
let total=0n;for(let n=1n;n<=500n;n++){let denom=0n,numer=1n;for(let j=0n;j<=14n;j++){if(j)numer*=j;denom+=500n**j*n**(14n-j)*(87178291200n/numer)}total+=(87178291200n*n**14n*10n**12n+denom-1n)/denom}console.log(String(total));
for(let m of [5e-13,7.2e-8]){let k=20*PI,z=k*m/2;let B=r=>k*(120+r-m/2)*Math.cos(k*r-z)*Math.sin(z)/z-Math.sin(k*r-z)*Math.cos(z);let l=.0249978,h=.024998;console.log(B(l),B(h));for(let i=0;i<60;i++){let x=(l+h)/2;if(B(x)>0)l=x;else h=x}console.log(l)}
}
```

Observed output:

```text
Ricci 128
graph+gate 1356
0.9006068231 -0.2233370570 6.410787804 -4616.559054 -1325.482318 2.288359372
9.216907191 14.91726538 0.000007458632690 1.662655387e+21 2.939187247e+10
0.1946204597 0.009019228865
0.1789130827 0.009485903430
0.07512374981 0.008552327880
240.3344557 777.7301115
79.61730249 448.2609331
39.26014216 315.4508795
0.0009354445161 8.714154481e-7 8.082854834e-10 7.463661898e-13
0.0009354445161 7.294166607e-7 4.073160676e-10 -1.454320473e-14
0.0009354445161 1.217751237e-9 -1.648937347e-9 -4.099369369e-12
G4 lower 2.288357960477245
other 16.82517034505676 0.0031366367395307443 4.718936291048537e-36 1.4781584935933062e-14 1.2157954160109776e-7
74432024105890
0.04244746163722446 -0.05232047733798284
0.024997889581903195
0.05950557216150809 -0.03526236675666805
0.024997925581653202
```

## References and evidence locations

1. [Reviewed v10](positive-pulse-realization.md), digest in first line; section, line and equation references above are to these bytes.
2. [v9 correctness §§1–7](positive-pulse-realization.review15.md), [physics §§1–7](positive-pulse-realization.review16.md), [v2 physics line 84](positive-pulse-realization.review4.md#L84), [v1 objections](positive-pulse-realization.review.md#L7-L12), [v1 physics](positive-pulse-realization.review2.md#L104-L110).
3. [v9 closeout and first packet time](../../logs/20270101T230003Z.md#pulse-review); [second order](../../logs/20270102T000003Z.md#which-time-and-plane-set-the-correction), [cubic](../../logs/20270102T010003Z.md#L218-L234), [inversion](../../logs/20270102T020003Z.md#L216).
4. [Separate analytical candidates P12t.37–42](../../logs/20270102T140003Z.md), prefix limits in §2.
5. [Public 162 inputs, proof and receipt](https://github.com/benbromhead/alcubierre_metric/tree/861f6210099fe295dfac4dc439baa490b6e6c58f/research/proofs/intrinsic-causal-mission), [Challenge](../proofs/intrinsic-causal-mission/Challenge.lean#L266-L310), [Main](../proofs/intrinsic-causal-mission/src/Main.lean#L1842-L1960).
6. [Public 177 inputs, proof and receipt](https://github.com/benbromhead/alcubierre_metric/tree/861f6210099fe295dfac4dc439baa490b6e6c58f/research/proofs/positive-pulse-realization), [Challenge](../proofs/positive-pulse-realization/Challenge.lean#L8-L240), [Main](../proofs/positive-pulse-realization/src/Main.lean#L7125-L7238), [export limits](../proofs.md#what-the-archive-establishes).
7. [Bär v2](https://arxiv.org/pdf/1310.0738v2#page=19), §1.1, Definition 5.1, Example 5.2, Theorem 5.3, Corollaries 5.4 (12), 5.5, Theorem 5.6.
8. [Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4#page=1), definition and Theorem 1.
9. [Kunzinger–Steinbauer–Vickers v2](https://arxiv.org/pdf/1502.00287v2#page=2), Theorem 1.1, Remark 1.2(a,b), §1 curvature conventions pp. 3–4.
10. [Vasilić v6](https://arxiv.org/pdf/1507.03093v6#page=3), end §I, §II (1)–(14), Ricci after (10).
11. Nashed–Nojiri [v1 (3)](https://arxiv.org/pdf/2402.12860v1#page=2), [v2 (3), (14)–(22)](https://arxiv.org/pdf/2402.12860v2#page=3).
12. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013#page=4), (2)–(10), (18)–(19).
13. [Low v1](https://arxiv.org/pdf/gr-qc/9812067v1#page=3), (2.2)–(2.3), Theorem 2.4, Corollary 2.5 and following text, §4 Corollary 4.1.
14. [Critical flux](../../logs/20261231T170003Z.md#L94-L106), [meridian](../../logs/20261231T180003Z.md#L111-L115), [dimensions](../../logs/20261231T200004Z.md#L123-L125), [delayed mass](positive-pulse-realization.review11.md#L37).
15. [Kow–Salo–Shahgholian v2](https://arxiv.org/pdf/2301.04965v2#page=3), §2.2 Definition 2.1, Proposition 2.2 ($s=1,p=4$, bounded Lipschitz interior, connected exterior), **not** Theorem 1.1 which excludes resonance.
16. [Kuchment–Kunyansky v1](https://arxiv.org/pdf/0912.2022v1#page=5), §2.2 (5)–(7).
17. [Kuznetsov v1](https://arxiv.org/pdf/2004.03433v1#page=2), §1 (1)–(5).
18. [Kow–Larson–Salo–Shahgholian v2](https://arxiv.org/pdf/2204.13934v2#page=7), Example 2.3.
19. [Helset–Jenkins–Manohar v2](https://arxiv.org/pdf/2210.08000v2#page=2), pp. 1–3 (1), opening assumptions p. 2 and (20)–(23).
20. [Six-draft requests](../../logs/002-six-draft-review.md), [numbered register](../../logs/003-review-requests.md).
21. [Mathlib transition](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L150); [Lake validation and materialization](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/lake/Lake/Load/Resolve.lean#L566-L613); [resolved packages](../proofs/positive-pulse-realization/lake-manifest.json).
22. [Reported operation records](../../logs/20261231T160003Z.md#L209-L219), [v4 missing pair](../../logs/20261229T140002Z.md#L252-L254). Historical archive metadata independently inspected as described in §5; private contents not reproduced.
23. [Pinned manuscript path](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?sha=861f6210099fe295dfac4dc439baa490b6e6c58f&path=research/papers/positive-pulse-realization.md), [proof backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs), [v9 publication](https://github.com/benbromhead/alcubierre_metric/commit/861f6210099fe295dfac4dc439baa490b6e6c58f).
