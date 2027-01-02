<!-- review: physics 7ce3a7616798f4db06f054b339ac8097aed3c9da6baf4116feb489bd7de6fd38 -->
# P05 / R15 · v12 · Independent physical-relevance review

## Abstract

**Support the conditional trace exclusion; HOLD external submission.** This is an adversarial agent assessment, not peer review. On a smooth four-dimensional constant-speed, comoving time-independent, unit-lapse, flat-slice wall with the specified radial one-axis shift, the prescribed exact free conformal trace plus affine additions cannot satisfy Einstein's equation everywhere. For one real conformal scalar, net box zero, $`b=\sigma/(1+\sigma)`$ and $`\ell=10^6\ell_P`$, I find at $`\sigma=1`$ a difference $`5.5262\times10^{-29}\ell_P^{-2}`$ and constant-source endpoint floor $`3.125\times10^{-13}\ell_P^{-2}`$; all three global frame tests are below 0.002. Varying the net box and constant reduces the sphere optimum to $`1.43495\times10^{-14}\ell_P^{-2}`$ outside even one-percent amplitude control. The new field-count criterion passes **with freely tunable net box**. Neither standard box choice tested below gives such an exact fit by field selection alone. Even with tuning, a single scalar would need $`\ell\simeq0.03864\ell_P`$ for exact cancellation on that sphere. No state, realized residual matter, controlled truncation or propulsion result follows.

## 1. Evidence and notation

[Candidate](radial-trace-obstruction.md): 98,210 bytes, 880 lines, SHA-256 `7ce3a7616798f4db06f054b339ac8097aed3c9da6baf4116feb489bd7de6fd38`. I compared with the original project's v11, `726fe04e0849d63bd7c753f5499547668f9a507e44e7c80ba5455615405b9b96`. Its adverse reports [18](radial-trace-obstruction.review18.md) `23a4bc71c0eddee1ade1d53d1f80346b8d3143e2f15d8af69225a0ff9217198a` and [19](radial-trace-obstruction.review19.md) `80be98cb55b51902ab82f17d5e4ccaad5fed4df8200846f81cee2ed8d8a57453` both held. I used the [initial objections](radial-trace-obstruction.review.md), [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645` and 2 January UTC [00:00:03](../../logs/20270102T000003Z.md) `2a3005104658`, [01:00:03](../../logs/20270102T010003Z.md) `6fd8c18776d2` and [02:00:03](../../logs/20270102T020003Z.md) `f2c4e771123a` (digest prefixes). No new parallel verdict used. Below v-prefixed requests are R15 sub-IDs. References [1]–[24] follow v12.

| Symbol | Meaning here |
|---|---|
| $`s,u,w,z_{\ast},\ell,\sigma,\eta`$ | Squared radius, squared axial position, $`s-u`$, $`u/s`$, dilation length, $`s/\ell^2`$, $`\sigma/(1+\sigma)`$ |
| $`b,L,p,q,j,k`$ | Dimensionless shift, tail, four successive derivatives in $`s`$ |
| $`P,T,U,A,\mathcal F`$ | $`p^2,bq,4bp+2sP,8T+6P,b^2 A'`$ |
| $`R,I,J,C^2,E_4,B`$ | Scalar curvature, Riemann and Ricci contractions, Weyl square, Euler scalar, $`\Box R`$ |
| $`D,D_\gamma,\delta_s,m,n`$ | Trace residual, same plus literal square, endpoint sum minus twice midpoint, affine offset and slope in $`u`$ |
| $`c,e,h,\gamma,r_\gamma,\tau,K`$ | Weyl, Euler, net box and literal square areas; $`\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)`$ |
| $`G_{ab},G_N,\kappa,\ell_P,\alpha`$ | Einstein tensor, Newton constant, $`8\pi G_N,\sqrt{\hbar G_N}`$, finite matter-action square coefficient |
| $`N_s,N_D,N_v,W_C,W_E,d_B`$ | Real scalar, Dirac and Maxwell counts, two integer anomaly weights defined below, dimensionless matter box weight |
| $`\phi,\xi,\mathcal V,N_b`$ | Additional classical scalar, curvature coupling, potential, positive integer profile power |
| $`a_C,a_E,a_H,a_m,r_E`$ | $`c/\ell^2,e/\ell^2,h/\ell^2,m\ell^2,-e/c`$ |
| $`d,\mathcal R_i,M_i,\lambda`$ | Maximum Planck or absolute area square-root length, global frame component norms of curvature derivatives, wall-unit versions, one-percent simultaneous cap |
| $`X,Y,\mathcal I_+,\mathcal I_-`$ | Upper and lower uncentered contact values, corresponding compact radial intervals |
| $`E,\Pi,l,\zeta,F_{\ast},\beta`$ | Killing energy, longitudinal frame momentum, left null tangent, affine parameter, inverse left shift gap, power exponent |

## 2. Geometry-to-trace bridge and meaning

**R15a, S05b, S05b.2, S05.2 — supported.** In [1] put $`x=X_{\mathrm{lab}}-vt`$, giving $`b=v(f-1)`$, not $`vf`$. With signature $`-+++`$ and $`e_0=\partial_t+b\partial_x`$, subtracting the bracket $`[e_0,e_i]=-b_i e_1`$ once in curvature gives, for transverse indices $`a,f_{\perp}`$,

```math
R_{0101}=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4,\quad R_{010a}=-bb_{xa}/2-b_xb_a,\quad
R_{0a0f_{\perp}}=-3b_a b_{f_{\perp}}/4,\quad R_{1a1f_{\perp}}=-b_a b_{f_{\perp}}/4,\quad R_{0i1a}=b_{ia}/2.
```

Differentiate before rotating: $`R_{0313}=p`$ at Cartesian $`z=0`$. Signed bivector squares have multiplicities four and eight on and off the diagonal; odd time parity is negative. I obtain $`R=U+uA`$, $`E_4=16P+32pqw`$, quadratic coefficients of $`I,J`$ respectively $`32T^2+32TP+12P^2`$ and $`24T^2+32TP+12P^2`$. Hence the Weyl coefficient is $`16T^2/3`$, not a sign for the invariant. Unit volume density gives $`B=\Delta R-\partial_x(b^2\partial_xR)`$ and quadratic coefficient $`-4\mathcal F'`$. Section 8 contracts the frame components and differentiates at fixed transverse and fixed longitudinal coordinates separately for the rational profile.

Twice the difference extracts the quadratic coefficient in **squared** cosine: $`s^2(16cT^2/3-4h\mathcal F')`$. Nonnegative $`A`$ would pin $`bp`$ to zero at both ends with derivative at least $`P/4`$, contradicting nonzero tail. Thus some $`T<-3P/4`$. Failure of the signed claim would pin $`ch\mathcal F`$ similarly with derivative at least $`4c^2T^2/3`$. No integral of the fourth jet required. The witness follows the coefficients: at unit rational radius $`\delta_1D=(2c-27h)/48`$ is negative for either unit sign of $`c`$ at $`h=1`$, and zero at $`h=2c/27`$ despite the scalar drop. At $`c=e=h=0`$ affine terms can erase the trace; a free quadratic can defeat this projection even for nonzero $`c`$.

**S05c, S05.4, S05c.1, v4C2 — analytical scope supported.** Adding a literal trace square shifts $`K`$ by $`r_\gamma A^2`$. Same sign preserves the witness. Removing 32 or 40 times $`(bp^3)'`$ from $`A^2`$ leaves $`64T^2+4P^2`$ or $`100T^2-36(T+P/3)^2`$, giving negative somewhere through $`-1/12`$ from below and positive from $`-4/75`$ upward, including equality. Zero box permits an interior positive maximum of $`\lvert b\rvert^{3/4}\lvert p\rvert`$, hence $`A=0`$ there. In the gap the weight is differentiated only after the last shift zero. The logarithmic derivative cancels the first derivative of $`A`$; at negative $`\tau`$ power $`1/8`$ gives two positive diagonals. At positive $`\tau`$ cancel the first; double cancellation and a fixed weak sign would pin the flux and the matrix integrating factor then forces zero slope by its finite invertible tail limit. The bump changes the fourth jet by $`-24`$ at $`3/8`$ without moving the only zero of $`A`$; it shifts $`4\mathcal F'`$ by $`-768(3/11)^3`$. The unchanged tail numerator is negative from two; use a positive minimum of $`A^2`$ only on the remaining compact set. Thus noncancellation, not universal positivity. No classification of nonconformal matter.

**S05c.2, R15P1.1, v4C3/P6, v4C4/P7.** Absolute weight sum four and the alternating $`8z_{\ast}^2-8z_{\ast}+1`$ give free-affine cost $`\lvert\delta_sD_\gamma\rvert/4`$ on nodes and continuum. Keep a supremum for arbitrary offsets: one can center the largest base sample at a large increasing value reset at the endpoint. No general attainment follows from a fourth zonal moment (odd cosine has zero moment but mean square $`1/3`$). Flat joins remove both fluxes; the reciprocal squared-radius weight integrates to $`1/(s_1s_2)`$ in transition coordinates. For nonnegative ratio the two compact examples cost at least $`64\lvert c\rvert/(3\ell^4)`$. At the terminal hit the normalized angular slope coefficient has magnitude at least three thresholds; the quadratic allowance after two integrations costs at most one. At zero box integrate the derivative of the absolute shift to power $`7/4`$ instead. These are necessary error bounds, not estimates of omitted QFT terms.

**R2, R15P1, v4P4, S05.3/.8, S10b/.6.** Light speed one, $`G_N>0`$. Negating the Einstein trace gives $`R-4\Lambda+\kappa\mathrm{tr}(T^Q+T^{\mathrm{add}})=0`$. For the gravitational anomaly of the smooth free massless model without background gauge fields [2–4,25],

```math
W_C=N_s+6N_D+12N_v,\quad W_E=N_s+11N_D+62N_v,\quad
(c,e,h_{\mathrm{matter}})/\ell_P^2=(W_C/120,-W_E/360,d_B)/(2\pi).
```

This uses $`\kappa\hbar/(4\pi)^2`$. The least ordinary nonempty list is one real scalar with coupling $`1/6`$, $`c/\ell_P^2=1/(240\pi)`$ and $`e=-c/3`$. No mathematical positive threshold beyond nonzero $`\lvert c\rvert`$ or nonzero tail. The two box choices of [25] have $`180d_B=W_C`$ or $`W_C-30N_v`$. The former gives [2]'s $`2c/3`$; [3] packages the coefficient as $`\kappa(b''_{\mathrm{MV}}-2b'_{\mathrm{MV}}/3)`$ with $`\hbar`$ restored. Do not sum prescriptions.

With minus twice **inverse** metric variation, a covariant Weyl variation by $`2\psi g`$ cancels homogeneous square terms and leaves $`-12\alpha\int\sqrt{-g}R\Box\psi`$. Thus $`\Delta h=-12\kappa\alpha`$ for an added matter action. The scalar choice $`\alpha=\hbar/[2160(4\pi)^2]`$ removes $`\ell_P^2/(360\pi)`$ from [2], giving net zero only absent another box term. A compensated transfer between sides cannot change net $`h`$. The variation does not add a literal trace square. Admissible state and smoothness matter: state-dependent traceless freedom cannot repair the exclusion, but the trace neither provides a state nor bounds that freedom.

## 3. General field lists and physical solution limits

**v8P1, v9M1/P1/P2, v10C1/C2, v11E1 · P05g.24–25, .31–33.** The abstract identifies the benchmark, sphere and order of decay. Take $`n=\gamma=0`$, one free constant. At $`\sigma=1`$ my independent triples of samples in column order $`\ell^2 R,\ell^4 C^2,\ell^4 E_4,\ell^4 B`$ times 96 are $`(60,-88,-96,-240),(30,-46,0,81),(0,0,96,348)`$. A constant saturates the affine bound iff endpoints agree, including the zero-error case, since the errors must alternate; conversely centering the common endpoint against the midpoint works throughout. The gap in wall units is $`[5-(22/3-16r_E)a_C-49a_H]/8`$. Pure scalars at zero box would need $`a_C=5/2`$. The weights $`(-89,196,-107)`$ kill both box and constant and give $`(45/8,-37/3,-18,0)`$; equalize then center to attain $`\lvert45/8+(18r_E-37/3)a_C\rvert/392`$. At the benchmark this needs $`a_H>0.10`$. This is a change of equation.

Exact cancellation also needs $`27a_H=2a_C`$, hence $`a_C=135/(296-432r_E)`$ and $`a_m=(r_E-29/108)a_C>0`$. Since $`3r_E=W_E/W_C`$, the denominator times $`W_C`$ is $`8(19N_s+24N_D-672N_v)`$. Strict positivity is necessary and sufficient; zero leaves a nonzero constant in the gap equation. One vector plus 28 Dirac fields fails, 29 succeeds. Pure scalar areas and offset are $`135/152,5/76,35/608`$. Every fit fails the amplitude test and the zero-tail condition. With a single scalar the Planck floor actually gives amplitude $`135\cdot240\pi/152\simeq669.66`$, first rate above 58.5 and second above 8035 by the probes below. Many species cannot lower the coefficient-scale amplitude below $`135/152`$. For constant scalar extras and $`\Lambda=0`$, the exact fit demands **negative** potential, not a positive-energy source. None solves the all-radii equation.

**R15v12P1 — optional clarification, not a counterexample.** The count test is not field selection in a fixed unadjusted prescription. In [25]'s first-listed (point-splitting/zeta) choice $`h_{\mathrm{matter}}/c=(2/3)(1-30N_v/W_C)`$, and in the other it is $`2/3`$. At any listed exact fit, the smaller starting coefficient already satisfies

```math
\frac{h_{\mathrm{matter}}-h_{\mathrm{fit}}}{\ell^2}
=\frac{5(16W_C-540N_v)}{8(19N_s+24N_D-672N_v)}\ge\frac{10}{19}.
```

Indeed $`19(16W_C-540N_v)-16(19N_s+24N_D-672N_v)=1440N_D+4140N_v`$. Thus **neither choice alone** works for any list. If only an uncompensated matter subtraction supplies the change, $`\alpha/\hbar\ge(10/19)(\ell/\ell_P)^2/(96\pi)`$, with equality for pure scalars. This is a conditional cost in specified schemes, not a universal lower bound on a renormalized observable.

**Sharp price and simultaneous sphere optimum.** Since $`r_E\ge1/3`$, equalization requires $`5\le2a_C+49\lvert a_H\rvert\le51d^2/\ell^2`$. Equality forces pure scalars and $`a_C=a_H=5/51`$, attainable with $`N_s\ge754`$ because $`c\ge\ell_P^2`$ is then possible. Instead imposing all three one-percent limits gives exactly $`d^2/\ell^2\le\lambda=\min(0.01,(0.01/M_1)^2,0.01/M_2)`$ for this fixed shape. The positive half-gap is at least $`(5-51\lambda)/16`$. The same scalar count floor with $`h=c`$, $`\ell^2=c/\lambda`$ realizes the endpoint gap. The angular derivative is at most $`-5/8+\lambda(1+29/4)<0`$, so centering the two endpoint **values** attains the optimum. This is dimensionless, not an optimizer in fixed Planck units or over the entire wall.

## 4. Simultaneous scale and all-radii tests

**R3 analogue, S10.1/.7, v9E1/E3/E4, v10E1/E3/P1, v11P1.** Compare $`d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0`$ together; $`d`$ includes $`\ell_P`$ and the square roots of all absolute areas. These are stationary orthonormal-frame component suprema, neither local ratios at zeros nor all-boost bounds. The rational mixed Hessian block has eigenvalue magnitudes bounded by one in wall units. The other slots cost at most $`6\eta(1-\eta)^2`$ or $`3\sigma/(1+\sigma)^4`$. The center attains one. Spatial caps $`1,2,10,72,696`$ give ordinary curvature caps $`26,252,3036`$; counting four then five connection slots and the derivative of the frame multiplier gives $`M_1\le1084,M_2\le59124`$. At the benchmark for either zero or Duff box the tests are $`10^{-12},\le0.001084,\le5.9124\times10^{-8}`$. The zero-box projected maximum is at one by $`(1+\sigma)^2\ge4\sigma`$; at Duff box the difference in $`c/\ell^4`$ units is $`-1/3`$ there and $`5632/19683`$ at two. Not residual maxima.

On the transverse axis the frame slot exchanges contribute $`+4y^3p^3`$ to $`\partial_y(p+2y^2q)`$ in unit lengths. At $`63/200`$ the sum is below $`-2.26130664`$. At zero the frame connection vanishes and differentiating the sum gives $`-12`$. Thus $`M_1>2.26130664`$, $`M_2\ge12`$, so **each** area fraction has magnitude below 0.000019556048 under joint control. Necessary only. I do not elevate the prior sharp component enumerations (P05g.20–23, .27–30) to v12 claims. The rational tail gives uniform rates $`O(\sigma^{-2}),O(\sigma^{-4}),O(\sigma^{-3})`$ for scalar, squared invariants and box. Decay forces only net $`m=0`$. At the two axial fractions 0.18 and 0.695 and third probe 0.17981635 my exact integer checks give the following lower floors on $`\sup\ell^2\lvert D\rvert`$:

| Scope | One constant, half-gap | Zero tail, one event |
|---|---:|---:|
| Scalar ratio, $`0\le a_C\le10^{-12}`$ (P05g.26) | 0.615836664138 | 0.929133543100 |
| Independent signed areas (P05g.34/.34a) | 0.615764766534 | 0.928986316619 |

I checked each outward rounding in v12, including equality for the Euler difference. These probes justify the weaker reported strict bounds, not a measured maximum. The wider result does not allow a free radial intercept.

**v11E4 — P05g.35–36 independently supported as log-only analysis.** For the same tests and constant, use $`\mathcal I_+=[.15,.21]`$, $`\mathcal I_-=[.66,.73]`$ in $`\eta`$. For listed fields propose $`(a_C,a_E,a_H)=(18\lambda/31,-\lambda,\lambda)`$; for arbitrary signs propose $`(-\lambda,-\lambda,\lambda)`$. Section 8 verifies both for $`0\le\lambda\le1/50000`$, covering the actual cap. For each candidate, outside the intervals all angular controls are between $`-.30`$ and $`.92`$, whereas the axial trials exceed $`.928`$ and fall below $`-.302`$. Inside, the controls are strictly ordered toward the axial maximum or minimum, and the axis has the corresponding strict second derivative sign and one critical point by endpoint slope brackets. Its value exceeds $`-.5`$ there, so $`X>\lvert Y\rvert`$. The affine dependence on the budget suffices to test both endpoints.

Freeze these two contacts. At the upper one, and in upper minus lower, the Weyl column is positive below .31, the Euler column above $`6-.24`$, and the box negative. Minimizing either linear expression forces maximal box and the least allowed Weyl fraction: $`a_C\ge-18a_E/31`$ for lists, $`a_C\ge-\lambda`$ otherwise. The remaining Euler coefficient is strictly positive even after that substitution; take $`a_E=-\lambda`$. These strict choices prove uniqueness of the areas. Pure Maxwell fields realize the listed ratios, and the Planck floor requires and permits $`N_v\ge\lceil720\pi/62\rceil=37`$ at $`\ell^2=-e/\lambda`$. Centering gives $`(X-Y)/2`$ or take $`X`$ for decay. The numerical lines in §8 use the **assumed** budget 0.00001955604196, not an independent sharp determination of the frame norms. This favors vectors globally, scalars locally. Both are errors, not solutions, and neither choice of positive optimal box follows from mere bookkeeping.

**Other profiles.** For both compact $`-2`$ transitions at $`3/2`$, the slopes in wall units are $`-4,-315/64`$ and $`q=0`$; no projected signal there at zero box and square. Smooth axial scalar 208, equatorial $`G_{00}=-24`$, and amplitude floor 104 for both. The switch circle has reciprocal real part at least two thirds of the inverse transition coordinate; quotient induction starts with $`3\exp(2)<32`$. Fourth spatial chain sum 172 is below 256. With v12's $`6,118,3010`$ caps times $`8192^{2+i}`$, the three costs at $`10^{18}d`$ are below $`4.03\times10^{-28},6.24\times10^{-7},1.31\times10^{-19}`$. Polynomial joins are only $`C^4`$. Subunit rescalings need their own positive slope floor. Fixed rational powers give $`\lvert L\rvert N_b/2^{N_b+1}`$ at one. Small bump, tangency and cut chirp have central floors 1,5,1; power and log gaps give $`\beta,2`$, exponential gives $`2/\exp(1)`$ at one. Their bounded jets permit simultaneous smallness by dilation $`\mathcal R_i\propto\ell^{-2-i}`$ for fixed parameters. Sine and uncut chirp instead have unbounded axial scalar derivatives with leading terms $`16\sqrt{s}\cos s`$ and $`128\pi^3s\sin(\pi s^2)`$, respectively, at unit scale. Dilation neither repairs them nor removes finite unit contact.

## 5. Realization, energy and global domain

**v7E1 (field), v8E2/E5 — supported with the stated restrictions.** In [17] inverse variation gives the improvement trace $`\xi[3\Box(\phi^2)-R\phi^2]`$. The kinetic square $`4(s-b^2u)\phi'^2`$ and radial box angular term $`-4u(b^2\phi')'`$ are affine even off shell, also for sums. This does not imply conservation. In (8) minimal coupling gives zero angular flux by regularity, a constant on the nonzero tail, then a critical constant everywhere by equatorial uniqueness. Positive coupling gives zero initial value and derivative for $`\lvert b\rvert^{7/4}`$ at the final shift zero. A nonzero field there implies regular uniqueness; at a simple field zero the weighted flux derivative is bounded by distance to power $`1/\xi-1>-1`$ times the running supremum. Integrate, remove the weight and integrate again to force local zero. A quadratic zero gives decreasing flux from zero. Thus all three field jets must vanish, requiring $`\mathcal V'(0)=0`$; the central integrating factor behaves as $`s^{3/2}`$ and restores uniqueness there. The effective factor $`1-\kappa\xi\phi^2`$ equals one in these on-shell cases, but at positive coupling has no positive floor off shell (zero at $`1/\sqrt{\kappa\xi}`$).

For negative coupling take only one field and one $`C^2`$ potential on $`L\eta^{N_b}`$. Regularity in squared radius kills the central value and a nontrivial solution needs nonzero slope. The pole of the angular equation selects $`\xi=-4/(7N_b-4)`$; the constant term and differentiated equator require $`\ell^2\mathcal V''(0)=-20N_b(7N_b+4)/[(N_b+1)(7N_b-4)]`$. Orient field and potential together. The flux derivative carries $`\xi/2-4\xi^2<0`$ while the field is positive. Its outer multiplier is bounded above; integrating after any strictly negative flux forces a return. Angular uniqueness makes that return simple and allows the third derivative there. The return value of the same potential curvature exceeds $`-76/3`$ for power one or $`-52N_b/[5(1+N_b)^2]`$ for larger powers, both incompatible with the center. The effective factor is at least one even off shell. No result on arbitrary profiles at exceptional negative couplings, coupled fields or nonradial sources follows.

**R5, S10d.** Tests below are separate, where defined, on each full nontrivial example. A changing axial point gives $`G(e_0\pm e_1,e_0\pm e_1)=\pm4p`$. The cosmological term vanishes there; WEC and SEC imply NEC by timelike limits and DEC implies WEC. “Fails” means somewhere.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $`G/\kappa`$ or $`(G+\Lambda g)/\kappa`$ | fails | fails | fails | fails |
| $`T^Q`$ specified by trace | unknown | unknown | unknown | unknown |
| Residual $`(G+\Lambda g)/\kappa-T^Q`$ | unknown | unknown | unknown | unknown |
| Independently assumed extra with affine trace | unknown | unknown | unknown | unknown |
| Minimal classical scalar off shell | holds | depends | depends | depends |
| Minimal scalar on shell $`-\mathcal V g`$ | saturated | iff $`\mathcal V\ge0`$ | iff $`\mathcal V\ge0`$ | iff $`\mathcal V\le0`$ |
| Improved scalar with unspecified data | unknown | unknown | unknown | unknown |
| Positive on shell, or negative on these powers on shell $`-\mathcal V(0)g`$ | saturated | iff $`\mathcal V(0)\ge0`$ | iff $`\mathcal V(0)\ge0`$ | iff $`\mathcal V(0)\le0`$ |

Minimal null stress is a square; constant potentials of either sign distinguish the other tests. Even a conserved $`G-\kappa T^Q`$ at zero cosmological term is a geometrized **residual tensor**, not realized matter. On the rational complete achronal left line, residual NEC would require $`\kappa T^Q_{ll}\le-4E^2/\ell^2`$ throughout, hence a negatively divergent quantum integral if defined. This compares one contraction, not norms. A trace alone supplies no such state or global residual NEC. The question in 002 is not settled.

**R4/R6 analogues, v8M1, v7E1 (geometry), v8E3.** Temporal $`t`$ and bounded causal speeds yield spatial limits at finite time ends, hence full Cauchy slices for bounded shift. Under the relaxed hypotheses $`b=s`$ has $`x=\tan t`$ escaping at $`\pi/2`$; $`b=0`$ gives zero integral. Neither is a §1 wall. A time cut truncates the central timelike geodesic and extends naturally. Flat plateaus with zero additions have $`D=G=0`$ and pass all non-strict geometric tests, not so on the full wall. Two angular probes permit interpolation by the affine extras. Neither a proper map nor a hemisphere restriction enters.

For strict subunit shifts (9) bounds axial speed and position in finite affine time and bounds transverse speed squared by a constant times $`1+\lvert\Pi\rvert`$. Outside the transverse core subtract $`x\mathbf y_{\perp}\cdot\dot{\mathbf y}_{\perp}/\lvert\mathbf y_{\perp}\rvert^2`$ from $`\Pi`$: the radial force cancels. Inside, compactness gives a uniform gap and bounded accelerations. The cutoff correction grows as a square root and the corrected derivative at most linearly. Absorb half the momentum and apply Grönwall both ways; phase-space continuation includes spacelike and zero-energy data. Completeness excludes a short exiting geodesic in a regular extension. Time orientation, at least $`C^2`$, global hyperbolicity **and timelike completeness** give continuous inextendibility by [22].

Reflect first contact to $`+1`$. On the totally geodesic axis $`dx/d\zeta=-E`$, $`dt/d\zeta=E/(1-b)`$ reaches its limiting radius at infinite time in finite affine length by local Lipschitz control. For unit timelike center launches $`E>1`$, axial speed magnitude is between $`\sqrt{E^2-1}`$ and $`E`$ and $`(1-b)\dot t\to E`$ at both ends. The contractions are $`-4E^2p/(1-b)^2`$ and $`-2[bp+2s(T+P)]+4p\dot t\Pi`$ with $`\Pi/\dot t\to-1`$. A divergent reciprocal on a finite interval cannot have bounded derivative. This blocks $`C^2`$ continuation of those geodesics even for tangency, **not** every spacetime extension, a signed limit or every launch. A constant unit shift without centering is flat.

**v8P2, v7E3, v8E1.** The tangency Killing orbit is complete; the approaching left ray is achronal in the cut by $`dx/dt>b(s)-1\ge b(x^2)-1`$. In the full chart a semicircle of radius two at speed $`1/20<9/125`$ with two axial legs at $`b+1/2`$ costs at most $`40\pi+8`$, beating the divergent null time. The cut extends at finite times and achronality is lost. The compact $`-2`$ transitions instead enforce decreasing timelike crossings of the midpoint plane, hence an achronal null orbit, with future integrable affine increment proportional to $`\exp(b_xt)dt`$ and diverging affine curvature. The sine orbit has past incompleteness and admits timelike return via squared radius $`5\pi/2`$ in wall units.

For monotone nonnegative subunit shifts the left calibration works globally; reflect for decreasing compact examples. On the right, integrating the shift gain by parts against the even ramp gives a fixed positive contribution against inverse-width cost; no monotonicity needed. For the chirp the cubic ramp costs $`3/20`$, gain at least $`7/40`$, Taylor allowance $`.0096`$ and slope delay $`32\times10^{-10}`$ give $`1.22\times10^{-8}`$ to wait. The displaced-radius inverse Jacobian instead gives excess at least $`10^{-6}/(2r_{\ast}^2)`$ on $`[1,8]`$, central loss at most $`10^{-9}/3`$ per side, improving to $`2.11333\ldots\times10^{-8}`$. A cutoff beyond 257 preserves the segment and dilation scales the time margin. No claim on the chirp's left line.

**v4P5, v5P1.** For a complete calibrated left line and dimensionless cutoff $`X_{\mathrm{cut}}=E a_{\zeta}/\ell`$, integrate $`F_{\ast}'(v^2)`$ from zero to $`X_{\mathrm{cut}}`$ and multiply by $`-8E/\ell`$ for the geometric integral, then divide by $`2a_{\zeta}`$ for the mean. Affine stretching scales them inversely and inversely squared. Subtract the central gap reciprocal before parts. Monotonicity bounds the boundary term by the weighted tail over $`[S,4S]`$; integrating back against $`2v`$ proves the finite mean criterion independently. Powers have integral threshold $`1/2`$ (logarithm there), mean threshold one (constant negative there); the bump changes only a bounded integral. Log modulation has bounded contraction but no limiting mean. Exponential gap gives both divergences even with weak frame bounds: the affine boost is uncontrolled. Divide by $`\kappa`$ for total stress only.

## 6. Primary comparisons and individual dispositions

I opened the following passages. Targeted concept searches are not an exhaustive priority assessment. No abstract was used as equation evidence.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013) (5)–(8): flat slices, tanh profile, lab minus shift; specialize to constant speed.
2. [Duff](https://arxiv.org/pdf/hep-th/9308075) (21)–(25), (30)–(31) and following count sentence; [HTML (21)](https://arxiv.org/html/hep-th/9308075v1#S3.E21): Weyl plus two-thirds box, negative Euler, separate gauge invariant, Dirac counts.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b), [HTML (42)](https://arxiv.org/html/gr-qc/0604051v1#S3.E42): Euler minus two-thirds box plus separate double-prime term, gravitational versus additional gauge sources, state-independent weights not a full state prescription.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) (6), (9)–(10), (12)–(15); [HTML (6),(17)](https://arxiv.org/html/hep-th/0307187v1#S2.E17): minus **covariant** variation gives positive 12, distinct from §2 above.
5. **R15b, partly open.** [Rodal, GRG 55, 134 (18 November 2023)](https://link.springer.com/article/10.1007/s10714-023-03182-9), published Appendix A (A1)–(A5); [preprint](https://arxiv.org/pdf/2512.20738v1) (3), (9)–(12), (16), (18). Their trace, traceless Ricci and Weyl invariants are $`-R,J-R^2/4,C^2`$ with **no extra quarter**. Use $`f_{ti}=-vf_{Xi}`$, hence $`v(vff_{Xi}+f_{ti})=bb_{xi}`$. The final two Hessian groups in (A5) give $`-16(w^2+uw)q^2`$ with prefactor, affine; the tanh example lacks compact joins. Zero-box projection is close algebra, arbitrary-box endpoint flux distinct. Journal body behind subscription preview **unchecked**; obtain authorized comparison before claiming edition equivalence.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693) §4 (15)–(18), §4.1: profile-specific constant-speed invariants and plots; no plot extrema assumed.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706) (3)–(9): Weyl action and Bach tensor equation, not this trace prescription.
8. **S05d, S05.5/.7, v4P9 addressed.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12), (A11)–(A14): relabel travel direction; $`vf'/\sqrt{s}=2p`$ gives covariant axial $`G_{01}=2p`$, mixed $`-2p`$. The interval slope gives negative equatorial $`-sp^2`$ and axial pair $`\pm2ip`$ at that radius, not necessarily the projection witness. Appendix A separates claims.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079) §7.1 after (7.6), §7.4 (7.30)–(7.34) and observer discussion: NEC precedent and broader localization argument; v12's axial test needs no curvature falloff.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1) §4.2 Fig. 6a,c and “Axis of motion cut”: type IV on that profile, not on flat plateaus.
11. **R15c addressed.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41), (3.50)–(3.53): the type-I calculation begins in a circular block neighborhood.
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3) (1a)–(1b) and next sentence: the first wedge in Appendix A order has coefficient $`2\varrho^3(1+b^2)p`$, nonzero nearby. Vanishing on the axis alone does not suffice.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026) (20)–(23), (25)–(29): short sampling, thin wall and piecewise profile behind approximate thickness and energy estimates, not premises here.
14. **R15d addressed.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24): stationary asymptotically empty two-dimensional state. Singular coordinates at (21)–(22) versus falling-frame divergence at (23)–(24).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and following discussion: leading cancellation then white-horizon growth in a dynamical reduced-dimensional model.
16. **R15e, R15M1/P2 addressed for signs.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML (18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18): intermediate numerator $`K_{00}^{\mathrm{KF}}\epsilon(4\epsilon-2\sqrt2\cos 2\theta_{\mathrm{KF}})`$ is twice the final one. Setting $`\epsilon=a/\sqrt2`$, twice the travelling phase equal to the mode-phase difference, gives signs of $`a^2\mp a`$ near the same point for $`0<a<1`$. The scalar period integral is $`2\pi a^2/(1+a^2/2)`$. No normalization or curved state inferred.
17. [Sanders](https://arxiv.org/pdf/2007.14311) (3)–(6): inverse variation and $`(-\Box+m_{\mathrm{KG}}^2+\xi R)\phi=0`$; general potential changes algebraic terms, not improvement. No transfer of an Einstein-static state.
18. **v7P1 addressed in [18–23].** [Natário](https://arxiv.org/pdf/gr-qc/0110086v3) §3 pp. 6,8 and energy below Fig. 2: Eulerian energy times $`1+\mathbf X\cdot\mathbf n`$ conserved, giving $`E/(1-b)`$ on the left. Timelike stationarity is stronger than time independence.
19. [Müller–Weiskopf](https://arxiv.org/pdf/1107.5650v1) §2 (1)–(7) and following text: comoving tetrad regular, laboratory static requires $`\lvert vf\rvert<1`$, not the comoving shift bound.
20. [Barceló et al.](https://arxiv.org/pdf/2207.06458) III (4)–(9): reflection-symmetric $`2+1`$, flow $`-b`$, conserved energy $`-E`$. Log time at finite affine simple crossing precedes the more general contact test.
21. [Choquet-Bruhat–Cotsakis](https://arxiv.org/pdf/gr-qc/0201057) (2.1)–(2.3), Theorems 2.1 and 3.2 pp. 2,6: bounded lapse away from zero, bounded shift, complete lower-controlled slices on a time interval; sufficient future causal completeness also uses integrable lapse-gradient and extrinsic-curvature majorants. Nonzero stationary extrinsic curvature fails the latter, not proof of incompleteness.
22. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4) definition and Theorem 1 p. 1: same dimension; at least $`C^2`$, time-oriented, globally hyperbolic and timelike complete. No application to first contact or finite time cuts.
23. [McMonigal–Lewis–O’Byrne](https://arxiv.org/pdf/1202.5708) pp. 1–2 shape after (2), “Horizons” (14) and following timelike normalization: interior quartic gives radius divided by $`v^{1/4}`$; massive incident trajectories and lab velocity, not every launch.
24. **v10P3 addressed.** [González-Díaz](https://arxiv.org/pdf/gr-qc/9907026v2) §II (2.4)–(2.6), text after (2.10), (2.14)–(2.15): same factor $`1-b^2`$; explicit return to two-dimensional (2.6) for Kruskal extension. Intrinsic null Ricci contraction vanishes, no four-dimensional continuation follows.
25. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4) pp. 7–8 (2.3)–(2.11), scheme paragraph: real scalars, Dirac fields and both vector box choices. I use their weights, not the Euclidean action sign, strong-coupling state or cosmological conclusions.
26. [Calzà–Casalino–Sebastiani](https://arxiv.org/pdf/2205.03329) (3)–(4), (8)–(12): static radial lapse and radial metric function, no independent box in their anomaly constraint. Their stress reconstruction needs further information; not the one-axis shift.

## 7. Provenance, presentation and remaining gates

**v8E4, v9E2, v10E2, v11E3 — checked through v11.** I fetched the anonymous [path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md) and hashed all eleven raw versions. UTC order, commit → SHA-256 prefixes:

- 12 Dec 2026: 05:42:53 `09bb91e9` → `8156af88ce9a` (reports 1–3); 19:14:16 `fdf8f323` → `a7debb750657`; 21:11:06 `916d338a` → `176cf8248485`. No v2/v3 role pair inferred.
- 28 Dec 09:23:30 `a7c6805a` → `8ef1579d79e3`; 29 Dec 00:18:35 `b9f894f9` → `25c607d4403c`, 19:19:31 `b3d5cd40` → `4f92fd7a2468`; 30 Dec 11:21:38 `a9265d9a` → `076731c38459` (reports 4–11 in pairs).
- 31 Dec 02:23:09 `c4791a83` → `178eda6beb7c`, 17:46:12 `257141fc` → `ab351795deb1`; 1 Jan 2027 09:19:25 `30e801a9` → `890e812636c6`; 2 Jan 00:20:32 `2c2159ef` → `726fe04e0849` (reports 12–19 in pairs). Direct parents `d0988fe5`, `bb2b9a66`, `dc8537a9`, `861f6210` retain v7 through v10 respectively. All 19 [public reports at v11](https://github.com/benbromhead/alcubierre_metric/tree/2c2159ef9fdb3dbe1d5778747c4c17c7ee0b3ef3/research/papers) contain the corresponding candidate digest; v11 both role markers and full report hashes match. Check v12 immutable bytes, direct parent and same-byte pair separately once available.

**R1, S05a.6, S05.6, S10.4, S12b — public inputs checked, replay OPEN.** I retrieved all nine [pinned files](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) anonymously. Seven input hashes match both checksum and receipt maps. [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` and [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` first appear together at [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace), 12 December 09:11:40 after v1, same source bytes, not an earlier public statement commitment.

First 73 lines agree. `Wall` uses two-sided `HasDerivAt` including zero and decay only through order three. `riemSq`, `ricSq`, `scalar`, `boxR` and `residual` match (2)–(4), including odd-time signs, the mixed $`8uA'`$ and both box subtractions. `density` is geometrized, `restPossible` only real block equations, `mode` only a scalar. Challenge 75–88 has specification `sorry`. Main 260–277 assembles same-phase neighborhoods and positive integral, existence of unit plateaus, then for every wall each changing interval's consequences, separate scalar drop and a witness **after** coefficient and affine choices. `angularObstruction` pins the flux using the reduced ring identity. No certified metric bridge, mode normalization, tensor type, extensions, field-count optimization, causality or QFT solution.

[Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f5293266ff4`: Challenge → Main, only `WarpSource.subvacuum_and_source_obstruction`, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib and is a Lake root. Toolchain `leanprover/lean4:v4.35.0`. [Lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607c6aa`: Mathlib resolved, requested and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679` despite input tag `v4.35.0`. I compared [upstream lock](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) and toolchain: all eight inherited revisions agree (plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`).

Read-only `proof_status` on `alcubierre-mode-trace`: intact, verified. 11 December UTC creation 23:38:52 → partial 144–145 → strategy refuted 146 → proved 147 at 23:42:16, zero errors/sorries. [Receipt](../proofs/alcubierre-mode-trace/receipts.json) `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa`: plain 114, 23:42:25–23:43:40, accepted/0, `nanoda` and `lean-default`, matching sources, sidecar reported matched. The historical warning says Mathlib dependency revision changed. Raw attempts, historical caches, actual dependency trees and checker environment are internal-only, not replayable from the export. Require independent clean comparison on unchanged pins, versions, warnings, full logs and exit. No new proof job or paranoid check.

**S05a, S05.1, v4C1/P3.** [Companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches public v11. Inspected, not executed. Lines 169–479 differentiate before restriction and compare coordinate Christoffels, transformed curvature, contractions, divergence box and projection; 480–516 include floating benchmark/phase samples, 520–628 selected algebra and bump jet, 631–736 polynomial checks and floating chirp probes. Neither mode integration nor asymptotics nor new fits are certified. Success prints survive disabled assertions, even digest checks at 739–752. Reproducible derivation supplied, artifact safeguards still **open**: require fail-closed execution, correct the “macroscopic” and blanket “EXACT” descriptions and document normal and disabled-assertion behavior. A warning is not a repair.

**R15M2, v4C5/P8, v10M1/P2, S08e analogue, S10e/.8:** single key, phase, polar angle, first-hit and radial variables distinguished. **v5C1/E1, v7E2:** parenthesized caps, display separation and no former nested cases. **v6E1, v11E2: source repair supported, target preview OPEN.** The [v11 evidence](../../logs/20270102T010003Z.md#incoming-wall-and-packet-checks) reports six forbidden operator-name and thirteen subscript errors, not a v12 count. I found no old operator-name, raw underscore-star or double-dollar syntax; 1,145 inline pairs consume all dollar delimiters and 74 math fences have 74 closers. Braced stars, roman labels, units and the node, detour and mean displays address the reported patterns. No actual v12 target preview available here; inspect equations, neighboring prose, tables and anchors on the immutable target. No upload.

**R7/S10a/.2:** decline FRW merger; no common reduction. **R9/S10c/.3/.10:** separate conditional mathematical physics note, not a propulsion theorem or replayed pipeline. **S10.9, S11a/a.1, S11b/b.1–3:** historical cosmology, Jordan-frame and reduction-of-order comparisons not premises; [25] only for weights. No sibling clearance. **S12a/S10.5:** physics role only, require independent correctness on these exact bytes with its own executed calculation. **R8/S12c:** recover and authenticate the underlying external assessment, not just 002. Require dated review by a **human QFT-on-curved-spacetime specialist before submission**, covering states, subtractions, residual realization, omitted terms, physical scales and prior work. No agent verdict substitutes.

## 8. Independent runnable calculation

I ran this original standalone JavaScript in isolated Bun 1.5.0 eval. Command: `bun -` with the block on stdin. No imports, project code, files, network or proof engine in the calculation. Assume the full unit rational profile, signature and frame of §2, $`n=\gamma=0`$ for fits. Coefficients are BigInt arrays ascending in $`t=\eta`$; `sTimes` multiplies by $`t/(1-t)`$ with exact divisibility. `I,J` are four times contractions from doubled components; `R,B` twice the scalar and box. The box uses the Hessian of $`R`$ written as axial scalar minus $`wA`$ for longitudinal derivatives and $`U+uA`$ transversely. Channels are twelve times the physical wall-unit columns. `sphere` is in 96ths. Counts lines show $`a_C,a_H,a_m`$ for feasible lists. `floors` are integer lower truncations times $`10^{12}`$, independent signed then scalar ratio. Other decimals are illustrative.

The angular middle control doubled is four times the midpoint minus the endpoint sum. For interval endpoints in hundredths, `sign` substitutes $`t=(l_0+h_0 x)/(100+100x)`$, clears a positive denominator and checks strictly positive coefficients; $`x\ge0`$ covers the interval with endpoint by the leading coefficient. The three controls bound each angular quadratic by convexity of the Bernstein weights. Lines `global` use rational slope bisection at the stated input budget; labels 18 and −31 specify 31 times the Weyl fraction relative to budget, then radial contacts, centered and zero-tail errors. The inequalities, not these decimal locations, support §4. This is neither a full independent enumeration of all derivative maxima nor a formal replay.

```js
const ok=(x,msg)=>{if(!x)throw Error(msg)}
// Coefficients in t=s/(1+s); never divide by a vanishing endpoint value.
function plus(...v){return Array.from({length:Math.max(...v.map(p=>p.length))},(_,i)=>v.reduce((n,p)=>n+(p[i]??0n),0n))}
const by=(k,p)=>p.map(x=>BigInt(k)*x), sub=(p,q)=>plus(p,by(-1,q))
function mul(...v){return v.reduce((p,q)=>{let r=Array(p.length+q.length-1).fill(0n);p.forEach((x,i)=>q.forEach((y,j)=>r[i+j]+=x*y));return r})}
const sq=p=>mul(p,p),t=[0n,1n],a=[1n,-1n],p=sq(a),q=by(-2,mul(a,p)),T=mul(t,q),P=sq(p)
const dt=f=>f.slice(1).map((x,i)=>BigInt(i+1)*x),ds=f=>mul(p,dt(f))
function sTimes(f){let r=[0n];for(let c of f)r.push(r.at(-1)+c);ok(r.pop()===0n,'pole');return r}
function channels(Z){ // Z=twice the squared cosine, components doubled
 let W=2-Z, F=plus(mul(t,p),by(Z,sTimes(plus(T,P)))),V=by(W,sTimes(P)),D=by(-4,F)
 let N=by(4*Z*W,sub(sq(sTimes(plus(T,by(2,P)))),sq(sTimes(q))))
 let I=by(4,plus(sq(plus(D,V)),by(10,sq(V)),by(2,sub(N,plus(sq(by(2,plus(p,by(W,sTimes(q))))),by(4,P))))))
 let J=plus(by(2,sq(D)),by(12,sq(V)),by(2,sub(N,sq(plus(by(4,p),by(2*W,sTimes(q)))))))
 let U=plus(by(4,mul(t,p)),by(2,sTimes(P))),A=plus(by(8,T),by(6,P)),f=plus(U,sTimes(A)),R=sub(by(2,f),by(W,sTimes(A)))
 // x derivatives at fixed w; two transverse derivatives at fixed u
 const X=g=>sub(by(2,g(f)),by(W,sTimes(g(A)))),Y=g=>plus(by(2,g(U)),by(Z,sTimes(g(A)))),ss=v=>ds(ds(v))
 let B=plus(mul(sub([1n],sq(t)),plus(by(2,X(ds)),by(2*Z,sTimes(X(ss))))),by(-4*Z,sTimes(mul(t,p,X(ds)))),by(4,Y(ds)),by(2*W,sTimes(Y(ss))))
 return [by(6,R),plus(by(3,I),by(-6,J),sq(R)),by(3,plus(I,by(-4,J),sq(R))),by(6,B)].map(v=>{ok(v.slice(9).every(x=>!x),'degree');return plus(v.slice(0,9),Array(9).fill(0n))})
}
const rows=[0,1,2].map(channels), axis=rows[2]
const val=(v,x,d)=>v.reduce((n,c,i)=>n+c*BigInt(x)**BigInt(i)*BigInt(d)**BigInt(v.length-1-i),0n)
const sphere=rows.map(row=>row.map(v=>{let a=val(v,1,2);ok(a%32n===0n,"nodes");return a/32n}));console.log('sphere x96',sphere.map(r=>r.join(',')).join(';'))
for(let [S,D,V] of [[1,0,0],[0,1,0],[0,0,1],[0,28,1],[0,29,1]]){
 let W=BigInt(S+6*D+12*V),L=BigInt(S+11*D+62*V),k=296n*W-144n*L
 ok(k===BigInt(8*(19*S+24*D-672*V)),'threshold')
 let c=135n*W,h=10n*W,m8=360n*L-290n*W
 if(k>0n)for(let [r,x,y,b] of sphere)ok(k*r+c*x-45n*L*y+h*b+12n*m8===0n,'fit')
 console.log('counts',S,D,V,k>0n?[c,h,m8].map((v,i)=>Number(v)/Number(k)/(i===2?8:1)).join(','):'excluded')
}
const dec=(v,x,d)=>Number(val(v,x,d))/d**(v.length-1)/12
const probe=(x,d)=>axis.map(v=>dec(v,x,d)),g1=probe(18,100),g2=probe(695,1000),g3=probe(17981635,1e8)
for(let v of [g1.map((y,i)=>y-g2[i]),g3])console.log('probe',v.map(y=>y.toFixed(12)).join(' '))
let y=.315,rate=12*y*(y*y-1)/(1+y*y)**4+4*y**3/(1+y*y)**6
let u=63n,v=200n,w=u*u+v*v,rn=12n*u*(u*u-v*v)*v**5n*w*w+4n*u**3n*v**9n
ok(-rn*10n**8n>226130664n*w**6n && 19556048n*226130664n**2n>10n**24n,'rate cap')
const cap=19556048n,scale=10n**12n,abs=x=>x<0n?-x:x
for(let [x,d,z,lo] of [[180,1000,695,61576],[17981635,1e8,0,92898]]){
 let [r,c,e,b]=axis.map(v=>val(v,x,d)-(z?val(v,z,d):0n)),den=12n*BigInt(d)**8n*(z?2n:1n)
  let unit=den/(z?2n:1n),table=z?[1232098875,257489217,7095489750,21760363885]:[929526521,288006519,7240430897,20095001855]
 ;[r,c,e,b].forEach((v,i)=>ok((i?-1n:1n)*(10n**9n*abs(v)-unit*BigInt(table[i]))>=0n,'rounding'))
 let bound=r*scale-cap*(abs(c)+abs(e)+abs(b)),scalar=r*scale-(abs(3n*c-e)+2n)/3n-cap*abs(b)
 ok(bound*100000n>BigInt(lo)*den*scale && scalar*10n**8n>BigInt(z?61583000:92913354)*den*scale,'floors')
 console.log('floors x1e12',String(bound/den),String(scalar/den))
}
// Homogeneous Bernstein numerators on t=(l+h*x)/(100+x*100).
function sign(v,l,h){let f=[1n],w=[0n],u=[BigInt(l),BigInt(h)],d=[100n,100n];for(let c of v.slice().reverse()){w=plus(mul(w,u),by(c,f));f=mul(f,d)}return w.slice(0,v.length).every(x=>x>0n)}
function pos(v,l,h){ok(sign(v,l,h),'interval '+l+'..'+h)}
for(let [l,h,sg] of [[15,21,1],[66,73,-1]]){
 let [r,c,e,b]=axis;pos(by(-sg,b),l,h)
 for(let [v,lo,hi] of [[c,sg>0?26:2,sg>0?31:4],[e,sg>0?600:8,sg>0?850:24]]){
 pos(sub(by(100,v),[BigInt(12*lo)]),l,h);pos(sub([BigInt(12*hi)],by(100,v)),l,h)}
}
for(let k of [18,-31]){
 function uncentered(n,d){return rows.map(([r,c,e,b])=>plus(by(31n*d,r),by(n,plus(by(k,c),by(31,sub(b,e))))))}
 for(let n of [0n,1n]){
  const [a0,a1,a2]=uncentered(n,50000n),mid=sub(by(4,a1),plus(a0,a2)),den=12n*31n*50000n
  for(let v of [by(2,a0),mid,by(2,a2)])for(let [l,h] of [[0,15],[21,66],[73,100]]){
    pos(plus(by(100,v),[60n*den]),l,h);pos(sub([184n*den],by(100,v)),l,h)}
  for(let [l,h,sg] of [[15,21,1],[66,73,-1]]){
    pos(by(sg,sub(mid,by(2,a0))),l,h);pos(by(sg,sub(by(2,a2),mid)),l,h);pos(by(-sg,dt(dt(a2))),l,h)
    pos(plus(by(2,a2),[den]),l,h)
  }
  for(let [x,s] of [[179,1],[181,-1],[694,-1],[696,1]])ok(BigInt(s)*val(dt(a2),x,1000)>0n,'slope')
  ok(val(a2,180,1000)>928n*den*10n**21n && val(a2,695,1000)< -302n*den*10n**21n,'contacts')
 }
 let d=10n**14n,poly=uncentered(1955604196n,d)[2],g=dt(poly),root=(l,h,sg)=>{
   while(h-l>1){let m=Math.floor((h+l)/2);if(BigInt(sg)*val(g,m,1e13)>0n)l=m;else h=m}
   return [l/1e13,dec(poly,l,1e13)/(31*Number(d))]}
 let [x,X]=root(179e10,181e10,1),[y,Y]=root(694e10,696e10,-1)
 console.log('global',k,...[x,y,(X-Y)/2,X].map(n=>n.toFixed(11)))
}
let c=1/(240*Math.PI*1e12)
console.log('rate',rate.toFixed(12),'scales',...[c/24,(5-2*c)/16,(45/8-19*c/3)/392].map(x=>(1e-12*x).toExponential(7)))
```

Actual observed output:

```text
sphere x96 60,-88,-96,-240;30,-46,0,81;0,0,96,348
counts 1 0 0 0.8881578947368421,0.06578947368421052,0.05756578947368421
counts 0 1 0 4.21875,0.3125,1.4453125
counts 0 0 1 excluded
counts 0 28 1 excluded
counts 0 29 1 130.78125,9.6875,54.1796875
probe 1.232098875000 0.257489216194 7.095489750000 -21.760363884118
probe 0.929526521924 0.288006518320 7.240430896362 -20.095001854086
floors x1e12 615764766534 615836664138
floors x1e12 928986316619 929133543100
global 18 0.17983326145 0.69521113498 0.61576919601 0.92899522520
global -31 0.17983326198 0.69521113487 0.61576521636 0.92898632258
rate -2.261306649993 scales 5.5262133e-29 3.1250000e-13 1.4349490e-14
```
