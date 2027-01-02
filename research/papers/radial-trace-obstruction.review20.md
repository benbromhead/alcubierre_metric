<!-- review: correctness 7ce3a7616798f4db06f054b339ac8097aed3c9da6baf4116feb489bd7de6fd38 -->
# P05 / R15 · v12 · independent adversarial correctness review

## Abstract

**Support the scoped mathematical results, including the new sphere and signed-area bounds. HOLD external submission.** Agent review, not peer review. I find no counterexample for a four-dimensional flat-slice, unit-lapse, constant-velocity stationary comoving wall with one axial shift radial in squared distance, §1's endpoints and four derivatives (only the first three decay). The sign occurs somewhere after the coefficient choice. It excludes a prescribed exact trace with nonzero constant Weyl coefficient and affine extras, not general sources or approximate dynamics.

At $`b=\sigma/(1+\sigma)`$, $`\sigma=1`$, $`\ell=10^6\ell_P`$, one real conformal scalar and zero net box, I get a projected $`5.52621\times10^{-29}\ell_P^{-2}`$ but a constant-source endpoint floor of $`3.125\times10^{-13}\ell_P^{-2}`$. All three global frame tests are below .002. The unconstrained constant-and-box optimum $`1.43495\times10^{-14}\ell_P^{-2}`$ fails even the one-percent amplitude test. I recover $`19N_s+24N_D>672N_v`$ for exact one-sphere fits, a cost of at least $`135/152`$ in amplitude, and the simultaneous one-percent all-radii floors $`.61576/\ell^2`$ or $`.92898/\ell^2`$ with tail decay, even for independent signed areas. These are not the global optima. The stronger log results and independent computation below are not Lean results.

## 1. Evidence, notation and revision boundaries

I read [v12](radial-trace-obstruction.md), 98,210 bytes, SHA-256 `7ce3a7616798f4db06f054b339ac8097aed3c9da6baf4116feb489bd7de6fd38`, and compared 88,530-byte [public v11](https://github.com/benbromhead/alcubierre_metric/blob/2c2159ef9fdb3dbe1d5778747c4c17c7ee0b3ef3/research/papers/radial-trace-obstruction.md), matching the original project's `726fe04e0849d63bd7c753f5499547668f9a507e44e7c80ba5455615405b9b96`. Prior [correctness 18](radial-trace-obstruction.review18.md) `23a4bc71c0eddee1ade1d53d1f80346b8d3143e2f15d8af69225a0ff9217198a` and [physics 19](radial-trace-obstruction.review19.md) `80be98cb55b51902ab82f17d5e4ccaad5fed4df8200846f81cee2ed8d8a57453` held submission. Original evidence, SHA-256 prefixes: [002](../../logs/002-six-draft-review.md) `4003a69e8c5803a2`, [003](../../logs/003-review-requests.md) `f7b883ed06451fad`, 2 January [00 UTC](../../logs/20270102T000003Z.md#radial-review) `2a30051046589857`, [01 UTC](../../logs/20270102T010003Z.md#which-field-list-minimizes-the-global-error) `6fd8c18776d24dc0`, [02 UTC](../../logs/20270102T020003Z.md#incoming-companion-calculations) `f2c4e771123a3b09`. These are evidence, not authority for the mathematics.

**R15v8E4, v9E2, v10E2, v11E3.** I queried the [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md), hashed each raw manuscript, checked direct parents for the last four and compared all 19 historical reports at v11 to the originals. UTC sequence, revision → SHA-256 prefix:

- 12 December 2026: 05:42:53 `09bb91e9` → `8156af88ce9a` ([initial](radial-trace-obstruction.review.md), then holds 2–3); 19:14:16 `fdf8f323` → `a7debb750657`; 21:11:06 `916d338a` → `176cf8248485`. No pair inferred for v2/v3.
- 28 December 09:23:30 `a7c6805a` → `8ef1579d79e3` (4–5); 29 December 00:18:35 `b9f894f9` → `25c607d4403c` (6–7), 19:19:31 `b3d5cd40` → `4f92fd7a2468` (8–9); 30 December 11:21:38 `a9265d9a` → `076731c38459` (10–11).
- 31 December 02:23:09 `c4791a83` → `178eda6beb7c` (12–13), 17:46:12 `257141fc` → `ab351795deb1` (14–15); 1 January 2027 09:19:25 `30e801a9` → `890e812636c6` (16–17); 2 January 00:20:32 `2c2159ef` → `726fe04e0849` (18–19). Parents `d0988fe5`, `bb2b9a66`, `dc8537a9`, `861f6210` still have v7–10 respectively. Holds throughout v4–11. **V12 is local**; require public byte, parent and report-pair checks after publication.

| Symbol | Meaning in this report |
|---|---|
| $`s,u,w,z_{\ast},\ell,\sigma,\eta`$ | Squared radius, squared axial distance, $`s-u`$, $`u/s`$, wall length, $`s/\ell^2`$, $`\sigma/(1+\sigma)`$ |
| $`b,L,p,q,j,k`$ | Shift, limit and four successive derivatives in $`s`$ |
| $`P,T,F,U,A,\mathcal F`$ | $`p^2,bq,bp+2(T+P)u,4bp+2sP,8T+6P,b^2A'`$ |
| $`R,I,J,C^2,E_4,B`$ | Scalar, Riemann and Ricci squares, Weyl square, Euler scalar, $`\Box R`$ |
| $`D,D_\gamma,m,n,\delta_s`$ | Residual, residual with literal square, affine intercept and slope, endpoint sum minus twice midpoint |
| $`c,e,h,\gamma;r_\gamma,\tau,K`$ | Areas multiplying Weyl, Euler, box and literal square; $`\gamma/c,h/c,2\delta_s D_\gamma/(cs^2)`$ |
| $`W,Y,\eta_{\mathrm{hit}}`$ | Squared-radius transition width, unit shift profile and terminal hit threshold |
| $`G_{ab},G_N,\kappa,\ell_P,\alpha`$ | Einstein tensor, Newton constant, $`8\pi G_N,\sqrt{\hbar G_N}`$, matter-action square coefficient |
| $`N_s,N_D,N_v,d_B,S_C,S_E`$ | Real scalar, Dirac and Maxwell counts, box weight, two weighted sums in §3 |
| $`\phi_{\ast},\xi_{\ast},\mathcal V,N_b,Z_b`$ | Classical scalar, improvement coupling, potential, positive integer power, $`\lvert b\rvert^{7/4}`$ |
| $`c_\ell,e_\ell,h_\ell,m_\ell,\rho_E`$ | $`c/\ell^2,e/\ell^2,h/\ell^2,m\ell^2,-e/c`$ (ratio only for nonzero $`c`$) |
| $`R_0,C_0,E_0,B_0`$ | $`\ell^2R,\ell^4 C^2,\ell^4 E_4,\ell^4 B`$ |
| $`d,\mathcal R_i,M_i,\lambda_{\mathrm{cap}}`$ | Largest Planck or absolute area-root length, frame curvature derivative suprema, $`\ell^{2+i}\mathcal R_i`$, joint area ceiling |
| $`E_{\mathrm{geo}},\lambda,l,\Pi_x,\mathbf y_\perp`$ | Killing energy, affine parameter, left null tangent, longitudinal frame momentum, transverse position |
| $`F_{\ast},H_{\ast},A_{\ast},X_{\ast},\beta`$ | Reciprocal left gap, increment from center, integrated derivative, dimensionless axial cutoff, power exponent |

**R15v11E2, v6E1 — source repaired, target open.** The 01 UTC evidence records six disallowed operator-name commands and thirteen subscript failures among 1,037 v11 article renderers. I normalized fencing, roman labels, star subscripts and aligned-row openings and compared the underlying v11/v12 lines, then checked changed equations independently. V12 has 74 math fences (opening count), 1,145 inline opening tokens, matched inline counts line by line, tags (1)–(9) and no `\operatorname` or `_*`. The added empty groups before bracketed coefficients are not factors. The trace, positive-coupling proof, return-node sign, corrected momentum, detour and inverse-gap identities retain their mathematical content. Unit exponents are now inside math. The material change is §5.2, not a change to the endpoint proof. **R15M2, v4C5/P8, v10M1/P2, S08e analogue, S10e/.8:** hit threshold and shift fraction, polar angle and mode phase, caps and numbered references distinguished. **v5C1/E1, v7E2:** parenthesized bounds and separated displays retained. Source counts cannot check visible alignment, swallowed neighbors, table structure or math errors on the publication renderer. Inspect actual immutable v12 preview, especially (8) and return, (9), detours and integral/mean; no private upload or claim of render success.

## 2. Independent reduction, sign tests and counterexamples

**R15a, S05b, S05b.2, S05.2.** Translating [1] by $`x=X-vt`$ gives $`b=v(f-1)`$, not $`vf`$. With signature $`-+++`$ the coframe is $`dt,dx-bdt,dy,dz`$. Koszul gives symmetric spatial coefficients $`S_{ij}`$ and time rotation $`S_{ij}-b_i\delta_{1j}`$ because $`[e_0,e_i]=-b_i e_1`$. Subtract that bracket once in curvature. With transverse indices $`a,f`$ and spatial $`i`$ my unrotated independent component families are

```math
\begin{aligned}
R_{0101}&=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4, &R_{010a}&=-bb_{xa}/2-b_xb_a,\\
R_{0a0f}&=-3b_ab_f/4, &R_{1a1f}&=-b_ab_f/4, &R_{0i1a}&=b_{ia}/2.
\end{aligned}
```

Thus even at Cartesian $`z=0`$ the entry $`R_{0313}=p`$ remains. Bivector summation multiplies diagonal squares by four, off-diagonal by eight, odd-time ones negatively. Trace gives $`R=4F+2Pw=U+uA`$ and $`G_{00}=-wP`$. Expanding with $`w=s-u`$ gives $`[u^2]I=32T^2+32TP+12P^2`$, $`[u^2]J=24T^2+32TP+12P^2`$: bare $`q^2`$ cancels, leaving $`[u^2]C^2=16T^2/3`$ and $`E_4=16P+32pqw`$. The Weyl scalar itself can be negative ($`-11/12`$ on the unit equator). Stationarity and unit volume give $`B=\Delta R-\partial_x(b^2\partial_xR)`$, including $`8uA'`$ in the Laplacian and $`-4\mathcal F'`$ at quadratic order. Section 7 instead uses first-kind Christoffels, coordinate contractions and the Hessian trace, with general radial jets before restriction.

The difference of $`u^2`$ is $`s^2/2`$. Thus the squared-cosine quadratic coefficient is $`2\delta_s D`$, not $`\delta_s D`$. If $`A\ge0`$ everywhere then $`(bp)'=A/8+P/4\ge P/4`$; both endpoints pin $`bp`$ to zero. This forces a constant zero shift, impossible. At a negative $`A`$, $`T<-3P/4`$. Failure everywhere of (1) forces $`(ch\mathcal F)'\ge4c^2T^2/3`$, contradicting the same endpoint pinning there. No integration of $`k`$, no nonzero $`h`$ assumption. At unit rational radius $`A=-5/8`$ yet $`\delta_1D=(2c-27h)/48`$ is negative for either unit sign of $`c`$ at $`h=1`$ and zero at $`h=2c/27`$. A plateau defeats strictness on every sphere. Setting $`c=e=h=0`$ permits $`m=-U,n=-A`$; free quadratic trace data defeat the projection even for nonzero $`c`$. The chirp's fourth derivative grows like $`16\pi^4\sqrt{s}`$ on even integers while jets one through three decay, so imposing a hidden bounded fourth jet would weaken the result.

**S05c, S05.4, S05c.1, R15v4C2.** The literal term adds $`r_\gamma A^2`$ to $`K`$. Removing 32 or 40 times $`(bp^3)'`$ from $`A^2`$ leaves $`64T^2+4P^2`$ or $`100T^2-36(T+P/3)^2`$. Hence a negative witness for $`r_\gamma\le-1/12`$, positive for $`r_\gamma\ge-4/75`$ including both equalities. At zero box, maximizing $`|b|^{3/4}|p|`$ forces $`A=0,K=3P^2>0`$. In the remaining gap differentiate the weight only after the last shift zero. The logarithmic derivative $`\mu p/b`$ cancels the $`A'`$ terms, and eliminating the mixed term leaves the second diagonal $`36r_\gamma-24\tau\mu(1+\mu)-(1+\mu)J_\mu`$ in (6). For negative $`\tau`$, $`\mu=1/8`$ gives two positive diagonals. For positive $`\tau`$ set the first to zero. If both vanish a weak sign pins the weighted flux; the resulting first-order matrix system has constant matrix times $`(\log|b|)'`$. Its exponential integrating factor is invertible with finite invertible tail limit; both $`T,P`$ vanish there, contradicting the changing component. No division by $`p`$. At $`\mu=5/4`$ the shifted square leaves $`3P^2`$ as claimed.

The localized quartic perturbation preserves the unique simple zero of $`A`$ by smallness through order three; it changes the base there by $`-768(3/11)^3`$, giving $`36(8/11)^8-768(3/11)^3<0`$. On the unaffected tail $`s\ge2`$ the numerator divided by $`s^2`$ is $`-768s+1376+64/3-320/s<0`$. Use a positive minimum of $`A^2`$ only on the remaining compact set and the jet expression at zero. This disproves a universal positive sign, not noncancellation.

**S05c.2, R15P1.1, v4C3/P6, v4C4/P7.** The norm-four difference lower bound is attained on the continuum by the alternating $`8z_{\ast}^2-8z_{\ast}+1`$, including zero cost. For flat $`C^4`$ joins $`K`$ scales by $`L^4/W^4`$ and the reciprocal weight integrates to $`1/(s_1s_2)`$, giving (7) without integrating the offsets. Use a supremum, not a maximizer for arbitrary discontinuous data. A fourth zonal moment alone cannot ensure attainment: an odd cosine has zero such moment but cannot be cancelled by even fits. The mean $`\int\bar T=-\int\bar P\le-1`$ gives the $`64/75`$ endpoint, slope 84 to $`16/3`$, and the other branch retains $`4r_\gamma\int\bar P^2`$. The compact $`-2`$ floor for nonnegative ratio is $`64|c|/(3\ell^4)`$. Without a terminal hit the displacement would be at most $`\eta_{\mathrm{hit}}/2`$. At the hit $`|\bar A|\ge3\eta_{\mathrm{hit}}`$; $`Y^{-2}\le4`$ throughout that segment and the two integrations lose at most one threshold to the quadratic terms, leaving $`2|\tau|\eta_{\mathrm{hit}}`$. At zero box the derivative of $`|Y|^{7/4}`$ gives the interior slope floor $`4\max|Y|/7`$ instead.

## 3. Physical law and quantitative challenges to §5.2

**R2, R15P1, v4P4, v9P1, S05.3/.8, S10b/.6.** Negating the Einstein trace gives $`R-4\Lambda+\kappa\mathrm{tr}\,(T^Q+T^{\mathrm{add}})=0`$. For a smooth wall and admissible state in the specified free massless gravitational prescription, no other gauge terms [2–4,25],

```math
S_C=N_s+6N_D+12N_v,\quad S_E=N_s+11N_D+62N_v,\qquad
(c,e,h_{\mathrm{matter}})/\ell_P^2=(S_C/120,-S_E/360,d_B)/(2\pi).
```

This uses $`\kappa\hbar/(4\pi)^2=\ell_P^2/(2\pi)`$, light speed one and positive Newton constant. Least nonempty ordinary content: one real scalar at coupling $`1/6`$, $`c=\ell_P^2/(240\pi)`$, $`e=-c/3`$. No mathematical positive speed or coefficient threshold apart from the nonzero requirements. In [25], $`180d_B=N_s+6N_D-18N_v`$ or $`S_C`$; the latter corresponds to $`2c/3`$ in [2]. These are alternatives; [3] packages the box as $`\kappa(b''_{\mathrm{MV}}-2b'_{\mathrm{MV}}/3)`$ with $`\hbar`$ restored. Under covariant Weyl variation the volume and homogeneous square cancel; the remaining term is $`-12\alpha R\Box\psi`$ in the action integrand. With minus twice **inverse** metric variation and two integrations by parts this gives $`\Delta h=-12\kappa\alpha`$. Thus $`\alpha=\hbar/[2160(4\pi)^2]`$ removes $`\ell_P^2/(360\pi)`$ for the scalar in [2], giving net zero only absent another contribution. A compensated transfer cannot vary net $`h`$; a literal trace square is different. No existence of the state, reduction of order or control on omitted terms follows.

### One sphere: R15v8P1, v9M1/P2, v10C1/C2, v11E1 · P05g.24–25, .31–33

**Supported.** Hold $`n=\gamma=0`$ and one constant. My independent polynomial coefficients of $`1,z_{\ast},z_{\ast}^2`$ at $`\sigma=1`$ are $`(5,-5,0)/8`$, $`(-11,10,1)/12`$, $`(-1,2,0)`$ and $`(-20,58,-9)/8`$ in $`R_0,C_0,E_0,B_0`$. In particular the Euler pole is **one**, not zero. The two endpoints of the angular interval need not be the extrema before fitting. But equality in the norm-four projection bound requires equal endpoint errors opposite the midpoint error. Conversely, a common endpoint value allows centering this quadratic about its midpoint value, including the constant case. The condition is

```math
5=(22/3-16\rho_E)c_\ell+49h_\ell.
```

For the scalar ratio and zero box this costs $`c_\ell=5/2`$. At the benchmark the fixed-box endpoint half-gap is $`|5-2c_\ell-49h_\ell|/(16\ell^2)`$, quite different from the free-affine $`|2c_\ell-27h_\ell|/(192\ell^2)`$.

An alternative derivation of the unrestricted minimax: at fixed length and list the quadratic and linear coefficients vary in direction $`(-9,58)/8`$ with the box. Nine times the linear plus 58 times the quadratic is invariant. Its sample functional is $`(89,-196,107)`$, the **negative** of the draft's choice, of total variation 392. It annihilates the constant and the box and gives $`-45/8+(37/3-18\rho_E)c_\ell`$. The zero-gap fit saturates the absolute lower bound on all angles by alternation, so there is no hidden off-node maximum. In physical units divide by $`392\ell^2`$. For the one-scalar benchmark the optimizer has $`h_\ell>.10`$ and is not small.

- **.31.** Zero quadratic coefficient additionally needs $`27h_\ell=2c_\ell`$. Solving gives $`c_\ell=135S_C/(296S_C-144S_E)`$ and $`m_\ell=(\rho_E-29/108)c_\ell`$. The denominator is $`8(19N_s+24N_D-672N_v)`$. It must be strictly positive: at equality the gap equation would require $`5=0`$. One Maxwell with 28 Dirac fails, with 29 works. Pure scalar and pure Dirac triples are respectively $`(135/152,5/76,35/608)`$ and $`(135/32,5/16,185/128)`$ in Weyl, box, offset order. My program checks the whole coefficient vector, not only the endpoints. Since $`\rho_E\ge1/3`$, every exact fit needs positive net offset and amplitude at least $`135/152`$; exact fit is local to this sphere.
- **.32.** The zero-gap right side is at most $`2c_\ell+49|h_\ell|\le51d^2/\ell^2`$. Equality needs pure scalars and positive equal areas $`c_\ell=h_\ell=5/51`$. Taking $`\ell^2=51c/5`$ respects the Planck floor iff $`N_s\ge\lceil240\pi\rceil=754`$. No smaller count can attain equality by adding fermions or vectors, since that increases the ratio. Not a joint pass.
- **.33.** With $`M_0=1`$, simultaneous tests give $`d^2/\ell^2\le\lambda_{\mathrm{cap}}=\min(.01,(.01/M_1)^2,.01/M_2)`$. The gap remains at least $`(5-51\lambda_{\mathrm{cap}})/8`$. Pure scalars as above with $`h=c`$, $`\ell^2=c/\lambda_{\mathrm{cap}}`$ attain it. The angular derivative is at most $`-5/8+.01(1+29/4)<0`$; centering the two endpoint values thus attains the half-gap on the continuum. This is a sharp **dimensionless** cost only. Comparing unscaled errors while varying length would send their infimum to zero by dilation.

### Three simultaneous tests and axial costs

**R3 analogue, S10.1/.7, R15v9E1/E3/E4, v10P1, P05g.26.** Test $`d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0`$ in the fixed frame using the largest Planck or absolute area-root scale, not pointwise division through zeros or a supremum over boosts. In wall units the Hessian block has eigenvalues $`p,(1-3s)/(1+s)^3`$ of modulus at most one. The longitudinal electric entry interpolates between endpoints of magnitude at most $`6\eta(1-\eta)^2\le8/9`$, and remaining electric/spatial entries are bounded by $`2\eta(1-\eta)^2`$ or $`3sp^2`$. The center attains one. Ordinary spatial caps $`(1,2,10,72,696)`$ give $`(26,252,3036)`$ for curvature and two ordinary derivatives. The 16 then 20 connection terms, including the derivative slot, give $`1084,59124`$ as covariant caps. For one scalar at a million Planck lengths, $`d=\ell_P`$ for either box prescription above, so $`(10^{-12},\le.001084,\le6\times10^{-8})`$ pass. At $`\sigma=1`$, $`b=1/2`$, $`p=1/(4\ell^2)`$. Project before subtracting nearly equal values. The zero-box absolute projection peaks there by $`(1+\sigma)^2\ge4\sigma`$; at $`h=2c/3`$ the signed samples at one and two in $`c/\ell^4`$ units are $`-1/3`$ and $`5632/19683`$. These are not extrema of the absolute residual.

On the transverse meridian the 0 and 1 slot corrections add **positive** $`4y^3p^3`$. The derivative component is $`12y(y^2-1)/(1+y^2)^4+4y^3/(1+y^2)^6`$, with derivative $`-12`$ at zero (connection zero there), hence $`M_2\ge12`$. At $`y=63/200`$ its value is below $`-2.26130664`$, so each absolute scaled area is strictly below $`.000019556048`$ under the joint tests. A necessary, not sufficient, test. On axis $`R_0=12\eta(1-\eta)^2(1-2\eta)`$, $`C_0=R_0^2/3`$, $`E_0=16(1-\eta)^4`$. For an independent box check take $`f=R_0`$ on the axis in unit lengths and differentiate in $`\sigma`$: the two transverse second derivatives together add $`4(f'-A)`$ to $`(1-b^2)(2f'+4\sigma f'')-8\sigma bpf'`$. My coordinate computation below reproduces this polynomial.

- For $`e=-c/3`$ and $`0\le c_\ell\le10^{-12}`$, the difference at $`.18`$ minus $`.695`$ in $`\eta`$ has scalar $`1.232098875`$, $`|\Delta(C_0-E_0/3)|<2.108`$, $`|\Delta B_0|<21.761`$. Halve after subtraction, giving $`>.61583`$. The uniform rational decay powers are $`-2,-4,-4,-3`$ for the four channels because $`u,w\le s`$ and each positive shift derivative gains an inverse squared radius. Requiring tail decay therefore fixes **net** $`m=0`$. Now the single event $`.17981635`$ gives $`>.92952652-3\times10^{-12}-20.09501\cdot.000019556048>.92913354`$. No such tail premise follows from §1: the sine wall has axial $`8\sin s+o(1)`$.
- **R15v11P1, .34 and .34a — supported.** With independent signed areas even the coarser change $`(e_\ell+c_\ell/3)E_0`$ costs at most $`32/3`$ times the cap at either probe since the positive Euler values are below eight. This recovers $`.61571,.92886`$. Separating the columns, I checked the eight one-sided roundings by integer comparison, including $`\Delta E_0=7.09548975`$ exactly. Both box values in the table represent **magnitudes of negative numbers**. The actual differences or values appear with signs below. The rounded costs are $`(1.232098875-.000019556048(.257489217+7.09548975+21.760363885))/2>.61576`$ and $`.929526521-.000019556048(.288006519+7.240430897+20.095001855)>.92898`$. Halving the latter would lose information; not halving the former would be unjustified. Both require one constant, no slope or literal square. Both apply also at $`c=0`$ without dividing by it.

**Other profiles.** For the two compact $`-2`$ walls the midpoint slopes in wall units are $`-4,-315/64`$ with $`q=0`$, zero projection for zero box and square, and curvature floor 104; the smooth axial $`R_0=208`$ and equatorial $`\ell^2G_{00}=-24`$. The switch derivative estimate uses $`\Re(1/\zeta)\ge2/(3\xi)`$ on the indicated circle, $`3\exp(2)<32`$ for the quotient induction and fourth chain sum $`172<256`$. With caps $`6,118,3010`$ times $`8192^{2+i}`$ respectively, all three tests are below $`10^{-5}`$ at $`10^{18}d`$. The polynomial is only $`C^4`$; a subunit rescaling needs its own positive floor. For fixed rational powers the floor is $`|L|N_b/2^{N_b+1}`$. Small bump, tangency and cut chirp have central floors 1, 5 and 1; inverse-gap powers and the log modulation have $`\beta,2`$, and the exponential gives $`2/\exp(1)`$ at one. Bounded first four spatial jets then allow simultaneous smallness by dilation for each fixed shape, not uniformly. For sine and uncut chirp the axial spatial derivatives of the scalar have leading terms $`16\sqrt s\cos s`$ and $`128\pi^3s\sin(\pi s^2)`$; no fixed dilation works. Smallness neither resolves finite contact nor supplies a truncation-error estimate.

### R15v11E4 · .35–36 are log-only, not v12 claims

**Independent analytical support for the restricted optima.** I tested for hidden nonaxial extrema without assuming that one of the three sampled angles controls them. Section 7 derives all angular coefficients directly from the metric, not from interpolation of the logs. For each candidate $`(c_\ell,e_\ell,h_\ell)=\lambda_{\mathrm{cap}}(18/31,-1,1)`$ or $`\lambda_{\mathrm{cap}}(-1,-1,1)`$, check the two budgets $`0,1/50000`$. They bracket the entire needed interval by the meridian test. All inequalities extend by affinity. On a cell $`[l_0,h_0]/1000`$ substitute $`\eta=(l_0+h_0 v)/(1000(1+v))`$, multiply by $`[1000(1+v)]^8`$ and check every coefficient strictly positive for each claimed strict lower bound after subtraction. This includes both endpoints, by constant and leading coefficients. For quadratic $`a_0+a_1z_{\ast}+a_2z_{\ast}^2`$ the three convex controls are $`a_0,a_0+a_1/2,a_0+a_1+a_2`$; successive differences control the derivative.

- Outside $`[.15,.21]`$ and $`[.66,.73]`$ all controls lie in $`(-.30,.92)`$ but the axial trials at $`.18,.695`$ exceed $`.928`$ and fall below $`-.302`$. On the two closed cells the equator is in $`(0,.74)`$ and the control differences are respectively above $`.09`$ and below $`-.09`$. Thus maxima and minima must be axial. Signed axial second derivatives are below $`-13`$ for the first function and the negative of the second. The four endpoint slope tests isolate unique contacts in $`(.179,.181)`$ and $`(.694,.696)`$.
- Freeze those contacts for each candidate. Both the first value and first minus second have a positive Weyl slope below $`.30`$, Euler slope above 6 and negative box slope, as checked on the whole cells. Thus choose the largest allowed box. For lists $`c_\ell\ge-18e_\ell/31`$ and $`e_\ell\ge-\lambda_{\mathrm{cap}}`$; after taking the least Weyl allowed at fixed Euler, the effective Euler slope still exceeds $`6-.30(18/31)>0`$. Only pure vectors attain this ratio, and $`62N_v/(720\pi)\ge1`$ requires at least 37. Taking $`\ell^2=-e/\lambda_{\mathrm{cap}}`$ works. For independent signs just take both lower endpoints; choose $`\ell^2\ge\ell_P^2/\lambda_{\mathrm{cap}}`$ and prescribe the three areas. The strict inequalities give uniqueness of the **areas**, not the list multiplicity or length. Center the two actual extrema for free constant; at zero tail offset the positive maximum dominates. This proves sharpness for those domains; it does not supply a state.
- **R15v9E1, v10E1/E3.** Keep .20–23 and .27–30 distinct: the older restricted global fits and sharp all-slot norm enumeration are not needed here. I did not recertify those stronger numerical supremum values. The last two lines of output use $`.00001955604196`$ as a supplied illustrative budget only. The exact contact argument above does not require that decimal or the older optimum. The one-sphere scalar optimizer must not be transferred to the whole wall.

## 4. Sources, energy tests, geometry and extrapolation attempts

**R15v7E1 (field), v8E2/E5.** In [17]'s convention the improvement traces to $`\xi_{\ast}(3\Box\phi_{\ast}^2-R\phi_{\ast}^2)`$. The kinetic square $`4(s-b^2u)(\phi_{\ast}')^2`$ and angular box term $`-4u(b^2\phi_{\ast}')'`$ preserve affinity even off shell, including finite sums. No conservation or state follows. In (8) minimal flux $`b^2\phi_{\ast}'`$ is pinned to zero; equatorial uniqueness propagates the critical constant through any flat interval. For positive coupling I obtain $`\xi_{\ast}\phi_{\ast}Z_b''+\phi_{\ast}'Z_b'+7\phi_{\ast}''Z_b/8=0`$ after the last shift zero. Both initial shift-power data vanish. A nonzero field gives regular uniqueness. At a simple field zero the weighted source is bounded by a constant times distance to power $`1/\xi_{\ast}-1>-1`$ times the running maximum of $`Z_b`$; integrate, divide by the weight, then integrate again to force local vanishing. At a quadratic zero the flux decreases from zero, impossible. Three zero field jets force $`\mathcal V'(0)=0`$; at the center the equatorial integrating factor comparable to $`s^{3/2}`$ gives the same local uniqueness by integration.

For negative coupling keep one squared-radius $`C^2`$ field, one $`C^2`$ potential and $`b=L\eta^{N_b}`$. The leading angular term forces zero central value, nontriviality requires nonzero slope. Expanding the logarithmic shift derivative $`N_b/[\sigma(1+\sigma)]`$ gives $`\xi_{\ast}=-4/(7N_b-4)`$ and the center value $`\ell^2\mathcal V''(0)=-20N_b(7N_b+4)/[(N_b+1)(7N_b-4)]`$. Reflect field and potential together for positive central slope. The expanded flux starts at zero; its derivative has factor $`\xi_{\ast}/2-4\xi_{\ast}^2<0`$ while the field is positive. The bounded outer multiplier forces a return, simple by angular uniqueness. At that node differentiate the equator using the smooth angular equation. The $`4\widehat b^2 r_b`$ and $`4\widehat b\widehat b'`$ terms cancel. The return value exceeds $`-76/3`$ at power one, or $`-52N_b/[5(1+N_b)^2]`$ at higher powers, incompatible with the center. No analogous conclusion for arbitrary negative-coupling profiles. The effective factor $`1-\kappa\xi_{\ast}\phi_{\ast}^2`$ is one for the proved on-shell cases, at least one for negative improvement off shell, but can vanish at amplitude $`1/\sqrt{\kappa\xi_{\ast}}`$ for positive improvement off shell.

**R5, S10d/.7.** Axial null totals are $`\pm4p/\kappa`$. WEC and SEC imply NEC by a limit, and DEC implies WEC. “Fails” means somewhere on every full nontrivial example, not every point. The rows concern separate tensors when defined.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $`G/\kappa`$ or $`(G+\Lambda g)/\kappa`$ | fails | fails | fails | fails |
| Quantum $`T^Q`$ known only by trace | unknown | unknown | unknown | unknown |
| Residual $`(G+\Lambda g)/\kappa-T^Q`$ | unknown | unknown | unknown | unknown |
| Additional unspecified affine-trace stress | unknown | unknown | unknown | unknown |
| Minimal scalar off shell | holds | dependent | dependent | dependent |
| Minimal on shell $`-\mathcal V g`$ | saturated | iff $`\mathcal V\ge0`$ | iff $`\mathcal V\ge0`$ | iff $`\mathcal V\le0`$ |
| Improved scalar otherwise unspecified | unknown | unknown | unknown | unknown |
| Positive on shell, or negative on shell on these powers, $`-\mathcal V(0)g`$ | saturated | iff $`\mathcal V(0)\ge0`$ | iff $`\mathcal V(0)\ge0`$ | iff $`\mathcal V(0)\le0`$ |

Minimal null stress is a square; opposite constant potentials separate the remaining conditions. Even conserved $`G-\kappa T^Q`$ at zero cosmological term is a geometrized **residual tensor**, not realized matter. On the rational left line residual NEC would require $`\kappa T^Q_{ll}\le-4E_{\mathrm{geo}}^2/\ell^2`$ throughout. This compares a contraction, not norms; no such state is constructed. The general residual-NEC/achronal-ANEC question in 002 stays open.

**R4/R6 analogues, v8M1, v7E1 (geometry), v8E3.** Temporal $`t`$ and a bounded shift give a uniform causal coordinate speed bound and a spatial limit at any finite time end. Hence the full slices are Cauchy. Relaxing boundedness allows $`b=s`$, $`x=\tan t`$ escaping at $`\pi/2`$; relaxing nontriviality allows the flat zero-integral wall. A finite time cut is naturally extendible yet can truncate the central timelike geodesic. A plateau alone passes all four non-strict total tests and the zero-extra trace; its full wall does not. Two angular points can always be fitted by affine data. No proper-map or hemisphere result follows.

With strict subunit shift, (9) bounds $`\dot x,x`$ on any finite affine interval and $`|\dot{\mathbf y}_\perp|^2=O(1+|\Pi_x|)`$. The two momentum equations share the force multiplier $`-2p\dot t\Pi_x`$. Outside the core subtract $`x\mathbf y_\perp\cdot\dot{\mathbf y}_\perp/|\mathbf y_\perp|^2`$ to cancel it; the correction grows only as the square root, and the corrected derivative at most linearly. The core is spatially compact along the interval with a strict gap, hence bounded velocities and accelerations. Absorb half the momentum and apply Grönwall both ways, then compact phase-space continuation. This includes spacelike and zero-energy data. A short exiting geodesic in a convex normal neighborhood contradicts a proper connected same-dimensional $`C^2`$ extension. For continuous extensions use global hyperbolicity **and** timelike completeness with [22].

Reflect first contact to $`+1`$. The rotation-fixed axis is totally geodesic. Left null $`\dot x=-E_{\mathrm{geo}}`$, $`\dot t=E_{\mathrm{geo}}/(1-b)`$ reaches infinite time at finite affine length by local Lipschitz control. For unit timelike center launch $`E_{\mathrm{geo}}>1`$ the speed magnitude lies between $`\sqrt{E_{\mathrm{geo}}^2-1}`$ and $`E_{\mathrm{geo}}`$ at both ends, $`(1-b)\dot t\to E_{\mathrm{geo}}`$, $`\Pi_x/\dot t\to-1`$. Ricci contracts to $`-2F+4p\dot t\Pi_x`$ versus null $`-4E_{\mathrm{geo}}^2p/(1-b)^2`$. A divergent reciprocal cannot have bounded derivative on a finite interval. Thus no regular $`C^2`$ continuation of **those geodesics**, including tangency, not every spacetime extension, every launch or a signed limit. Center rest at energy one persists. Constant unit shift without centering is flat. **v10P3:** [24] explicitly reverts to the intrinsic two-dimensional metric, whose null Ricci contraction vanishes, not the ambient four-dimensional problem.

**v8P2, v7E3, v8E1.** For monotone nonnegative subunit walls the left calibration uses $`dx/dt>b(s)-1\ge b(x^2)-1`$ on timelike curves. Reflect for decreasing examples. Small bumps preserve monotonicity. At tangency $`p=(1-s)(5-s)/(1+s)^4`$ the contact orbit has zero nonaffinity and is complete, unlike the approaching ray. Inside the unit ball the latter is achronal; on the full chart axial legs at $`b+1/2`$ cost at most eight, the radius-two semicircle at speed $`1/20<9/125`$ costs $`40\pi`$, and waiting beats the divergent direct time. Thus extending the cut destroys achronality. At the compact $`-2`$ midpoint the entire plane forces decreasing timelike crossings. The positive-pole null Killing orbit is achronal but $`e^{b_xt}dt`$ is future integrable and affine curvature diverges. At the sine contact $`s=\pi`$ in unit lengths the sign reverses incompleteness direction; the subunit sphere at $`5\pi/2`$ permits timelike return.

For the right-going detour, integrating by parts on the two half-axes gives the nonnegative weight $`f_{\ast}^2/(2x^2)-f_{\ast}\partial_x f_{\ast}/x`$ against $`b/(1+b)`$, with central boundary zero. A fixed positive gain beats the inverse-width ramp cost before shrinking displacement. The chirp loss through one is at most $`\pi^2/2^{7/2}`$ relative to the rational shift; beyond one $`b>1/4`$. The cubic ramp of width eight costs $`3/20`$ against $`7/40`$, Taylor allowance $`.0096`$. After delay $`32\times10^{-10}`$ the margin is $`1.22\times10^{-8}`$. The displaced-radius inverse Jacobian gains at least $`10^{-6}/(2r_{\ast}^2)`$ on $`[1,8]`$, losing at most $`10^{-9}/3`$ per side at the center; the improved margin is $`2.11333\ldots\times10^{-8}`$. Cutting only the oscillation from 257 to 258 preserves this segment. Neither calculation decides the chirp's left line.

**v4P5, v5P1.** With $`X_{\ast}=E_{\mathrm{geo}}a_\lambda/\ell`$ the left integral and mean are $`-8E_{\mathrm{geo}}A_{\ast}/\ell`$ and $`-4E_{\mathrm{geo}}^2 A_{\ast}/(\ell^2X_{\ast})`$, scaling inversely and inversely squared under affine stretch. Divide by $`\kappa`$ for total stress only. Subtract the center before parts. Monotonicity makes the weighted integral on $`[S,4S]`$ dominate $`H_{\ast}(S)/\sqrt S`$, controlling the boundary term for finite integral. Necessity follows by positivity. The mean equivalence follows independently from $`H_{\ast}(X_{\ast}^2)=2X_{\ast}A_{\ast}(X_{\ast})-2\int_0^{X_{\ast}} A_{\ast}(v)dv`$; the reverse parts formula contributes half the slope from each term. Powers have thresholds $`1/2`$ for the integral (logarithmic there) and one for finite mean (constant negative there). Compact perturbation changes the integral by a bounded amount. The log modulation has bounded derivative but oscillating ratio; the exponential has divergent integral and mean despite completeness. A frame cap is not a boost cap.

## 5. Primary equation checks and individual comparison dispositions

Numbers [1]–[24] follow the manuscript. I opened these primary passages, not abstracts. This is a limited comparison, not a priority assessment.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013) (6)–(8): moving tanh profile, laboratory minus shift; translation here requires constant velocity.
2. [Duff](https://arxiv.org/pdf/hep-th/9308075) (21)–(25), (30)–(31) and labels after (31); [HTML (21)](https://arxiv.org/html/hep-th/9308075v1#S3.E21): Weyl plus two-thirds box, negative Euler, separate gauge term, Dirac counting.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b), pp. 19–20: Euler minus two-thirds box and separate box freedom; state-independent gravitational coefficients, not the whole stress.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) (6), (9)–(15): minus variation against the covariant metric gives their positive 12. Compare the action variation, not a blanket reversal of anomaly signs.
5. **R15b — accessible comparison supported, journal body open.** [Rodal, GRG 55, 134, published 18 November 2023](https://link.springer.com/article/10.1007/s10714-023-03182-9), Appendix A (A1)–(A5); [preprint](https://arxiv.org/pdf/2512.20738v1) (3), (9)–(12), (16), (18). His trace, traceless Ricci contraction and Weyl invariant are $`-R,J-R^2/4,C^2`$ without extra quarter. Retain the time derivative $`f_{ti}=-vf_{Xi}`$ in the laboratory. With the $`v_s^2/3`$ prefactor the last two Hessian groups in (A5) reduce to $`-16(w^2+uw)q^2`$, affine. The tanh example has no compact joins. Zero-box projection is close algebra; arbitrary-box endpoint flux is additional. Subscription preview, **journal body unchecked**; require authorized edition comparison.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693) §4 (15)–(18), invariant plot discussion: constant-speed specific profiles; no reliance on plotted extrema.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706) (3)–(9): Weyl action and fourth-order Bach equation, not the prescribed trace term.
8. **S05d, S05.5/.7, v4P9.** [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12), (A11)–(A14): relabel travel axis. $`vf'/\sqrt s=2p`$ gives covariant axial $`G_{01}=2p`$, mixed $`-2p`$. A changing interval's mean-value slope gives equatorial density $`-sp^2`$, not an axial density or necessarily the trace witness.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079) §7.1 after (7.6), §7.4 (7.30)–(7.34) and following observer argument: NEC precedent; broader localization and falloff not needed by this axis test.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1) §4.2, Fig. 6a,c and “Axis of motion cut”: example-specific type IV, not plateaus.
11. **R15c.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41), (3.50)–(3.53): diagonal conclusion starts with circular blocks. Here the pair is $`\pm2ip`$ and the real equations imply $`2p[(v^0)^2+(v^1)^2]=0`$, excluding timelike eigenvectors where $`p\ne0`$.
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3) (1a)–(1b) and following sentence: the first wedge in Appendix A order is $`\varrho^2(1+b^2)b_\varrho=2\varrho^3(1+b^2)p`$, nonzero nearby. Vanishing on the axis does not suffice.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026) (21)–(23), (25)–(29): short sampling and approximate thickness and energy; not the projection.
14. **R15d.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24): stationary asymptotically empty two-dimensional state; singular coordinates in (21)–(22) versus freely falling divergence at (23)–(24).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and ensuing discussion: leading cancellation then dynamical white-horizon growth, reduced dimension.
16. **R15e, R15M1/P2.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML (18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18): intermediate numerator $`K_{00}^{\mathrm{KF}}\epsilon(4\epsilon-2\sqrt2\cos2\theta_{\mathrm{KF}})`$ is twice the final one. At $`\epsilon=a/\sqrt2`$, $`2\theta_{\mathrm{KF}}=\vartheta-\varphi`$, both prefactors preserve opposite signs $`a^2\mp a`$ at the same phase for $`0<a<1`$. Continuity gives neighborhoods, direct integration gives $`2\pi a^2/(1+a^2/2)>0`$. No absolute normalization or wall state inferred.
17. [Sanders](https://arxiv.org/pdf/2007.14311#page=2) (3)–(6): inverse variation and Klein–Gordon sign. Generalizing the mass potential leaves the improvement term, not an Einstein-static state.
18. **R15v7P1, [18–21].** [Natário](https://arxiv.org/pdf/gr-qc/0110086v3#page=6) §3 pp. 6,8, speed relation and energy below Fig. 2: Eulerian energy times $`1+\mathbf X\cdot\mathbf n`$ conserved, giving $`E_{\mathrm{geo}}/(1-b)`$ on the left; timelike stationarity is stronger.
19. [Müller–Weiskopf](https://arxiv.org/pdf/1107.5650v1#page=3) §2 (1)–(7) and following paragraph: comoving tetrad regular, laboratory static requires $`|vf|<1`$, not $`|b|<1`$.
20. [Barceló et al.](https://arxiv.org/pdf/2207.06458#page=3) III (4)–(9): reflection-symmetric $`2+1`$, their velocity $`-b`$ and energy $`-E_{\mathrm{geo}}`$. Log time at finite affine simple crossing already present, not the full transverse or degenerate-contact proof.
21. [Choquet-Bruhat–Cotsakis](https://arxiv.org/pdf/gr-qc/0201057) (2.1)–(2.3), Theorems 2.1 and 3.2 pp. 2,6: bounded shift, lapse bounded above and away from zero, complete uniformly lower-controlled slices. Additional integrable lapse-gradient and extrinsic-curvature majorants suffice for future causal completeness. Nonzero stationary extrinsic curvature fails that sufficient test, not necessarily completeness.
22. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4#page=1) definition and Theorem 1: at least $`C^2`$, time-oriented, globally hyperbolic and timelike complete for continuous inextendibility of the same dimension. Not a time cut or first contact.
23. [McMonigal–Lewis–O’Byrne](https://arxiv.org/pdf/1202.5708) pp. 1–2 shape after (2), “Horizons” (14) and following massive normalization: quartic gives $`R_{\mathrm{wall}}/v^{1/4}`$; laboratory speed and specific incident particles, not every launch.
24. [González-Díaz](https://arxiv.org/pdf/gr-qc/9907026v2#page=2) §II (2.4)–(2.6), text after (2.10), (2.14)–(2.15): same static factor $`1-v_0^2(1-f)^2`$, explicitly back to (2.6) for Kruskal extension; see §4 above.
25. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4#page=7) pp. 7–8 (2.3)–(2.11), scheme paragraph: real scalars, Dirac fields, vector alternatives; compare counts, not Euclidean sign or cosmological state.

## 6. Formal scope, artifacts and outstanding requests

**R1, S05a.6, S05.6, S10.4, S12b — public inputs checked; independent replay OPEN.** I retrieved all nine [pinned files](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) anonymously. The seven computed input digests agree with both `SHA256SUMS` and the receipt map.

- [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd`, [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab`. First 73 lines match; Challenge 75–88 and Main 260–273 agree through the proof introducer. `Wall` has ordinary two-sided `HasDerivAt` through zero and decay only through jet three. `riemSq`, `ricSq`, `scalar` and `boxR` agree with (2)–(4), including the negative odd-time squares, $`8uA'`$ and both subtractions. `residual` adds arbitrary affine data. `density` is geometric, `restPossible` tests just two real equations and `mode` is scalar. Challenge has specification `sorry`; Main assembles the same-phase neighborhoods and positive integral, existence of unit zero and $`-2`$ plateaus, each changing interval's common radius for the density and block, a separate scalar drop, then for each coefficient/function choice an angular witness. The final obstruction uses a reduced ring identity and pinning. No formal metric bridge, type classification, mode normalization, literal square, source, geodesic or optimization theorem.
- [Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f5293266ff4` selects only `WarpSource.subvacuum_and_source_obstruction`, Challenge → Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib and is a library root. Toolchain `leanprover/lean4:v4.35.0`. [Lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607c6aa` resolves Mathlib to `56a005855ea17e0b0958f73ec801ae140b0a1679`, matching Lake request and export HEAD despite the `inputRev` tag `v4.35.0`. I checked the nine commit IDs against their anonymous repository APIs, and the upstream [lock](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) and toolchain agree. Other resolved prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.
- Read-only `proof_status` on `alcubierre-mode-trace`: intact challenge, verified; 11 December 2026 UTC creation 23:38:52 → partial 144–145 → strategy refuted 146 → proved 147 at 23:42:16. [Receipt](../proofs/alcubierre-mode-trace/receipts.json) `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa`: plain 114, 23:42:25–23:43:40, accepted/0, `nanoda`, `lean-default`, matching source bindings and build sidecar indicator. The live tail warns of a changed Mathlib dependency revision. Both public source histories begin together at [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace) 12 December 09:11:40 after v1; both had the same bytes. Not a separate prior public statement commitment. As the [guide](../proofs.md) explains, export records are unsigned. Raw attempts, original dependency trees, caches and checker environment are internal-only, not replayable from these files. Require independent clean comparison on unchanged pins with package and checker revisions, output, warning analysis and exit. No proof job, fresh comparison or paranoid verification here.

**S05a, S05.1, v4C1/P3 — derivation supplied, artifact safeguards OPEN.** [Companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches public v11. Static inspection only: 169–479 coordinate jets, Christoffels before meridian restriction, four-slot transformation, contractions, divergence box and projection; 480–517 include floating benchmark and phase substitution; 520–628 algebra and a perturbed jet, not endpoint or uniqueness proofs; 631–736 exact polynomial integrals but floating chirp probes. Disabled assertions remove comparisons including the 739–752 digest tests without removing success prints. V12's warning is accurate, not a fix. Require a fail-closed guard, accurate scope and exact-versus-sample labels, removal of the “macroscopic” and mode-integral overstatements, and independent normal and disabled-assertion evidence. The script does not test the new optimizations. The calculation below provides separate runnable tensor evidence, not an execution of that script.

**R7/S10a/.2:** decline merger; different reduction from FRW. **R9/S10c/.3/.10:** a separate conditional mathematical-physics result, neither propulsion nor a replayed pipeline. **S10.9, S11a/a.1, b/b.1–3:** early cosmology, Jordan-frame inequalities and reduction of order are not premises, unchecked here; [25] checks only the field dictionary. No sibling clearance. **S12a/S10.5:** this is correctness only; require independent physics review of the identical digest with its own executed calculation. **R8/S12c:** recover and authenticate the original external assessment, not only 002. Require a **human QFT-on-curved-spacetime specialist before submission** to evaluate admissible states, finite subtractions, scales, residual realization, omissions and literature. No agent verdict substitutes.

## 7. Original independent runnable calculation

I executed the following complete JavaScript block in isolated Bun 1.5.0 eval, without imports, files, Lean or supplied code. Standalone command: `bun -` with the block on stdin. An initial subprocess attempt timed out because the evaluation executable was the host wrapper; the observations below are from executing the standalone body directly in isolated eval. SHA-256 of the block with final LF: `c22fd6946c1f31669abd8c8e17dabbb9b72d2a3edcdb3fd534b1446c1432476d`.

Assumptions: stationary §1 metric, free shift jets through order four, signature $`-+++`$. The initial calculation uses the lower-index Riemann formula (second metric derivatives plus products of first-kind connections contracted by the inverse), raises indices in coordinates, and traces the scalar Hessian. Only then rotate and substitute the rational unit wall. No tensor components from §2 are hard-coded as inputs. Variables `t,a` inside the wall computation denote $`\eta,z_{\ast}`$, not time or mode amplitude. The four sphere rows are **power coefficients**, multiplied by 256, in order $`R_0,3C_0,E_0,B_0`$. List rows give counts followed by $`296S_C-144S_E`$. Probe rows show signed $`R_0,C_0,E_0,B_0`$ truncated toward zero at $`10^{-12}`$; exact inequalities operate on untruncated integers. The two global candidate ratios are given as numerator and denominator with the endpoint-budget switch. Integer polynomial tests use BigInt; Planck values and final bisections (maximum location, minimum location, centered cost, zero-tail cost) are floating illustrations, not certified enclosures.

```js
const requireTrue=x=>{if(!x)throw Error('comparison failed')}
// Polynomial represented by counts on sorted strings of variables.
function inc(a,key,n){let k=[...key].sort().join(''),v=(a[k]??0n)+n;if(v)a[k]=v;else delete a[k]}
function sum(...terms){let a={};for(let p of terms)for(let k in p)inc(a,k,p[k]);return a}
function mul(...terms){let a={'':1n};for(let p of terms){if(typeof p==='string')p={[p]:1n};if(typeof p!=='object')p={'':BigInt(p)};let b={};for(let j in a)for(let k in p)inc(b,j+k,a[j]*p[k]);a=b}return a}
const minus=p=>mul(-1,p),square=p=>mul(p,p),eq=(a,b)=>requireTrue(!Object.keys(sum(a,minus(b))).length)
function chain(p,d){let out={};for(let k in p)for(let j=0;j<k.length;j++){let v=d[k[j]];if(v)inc(out,k.slice(0,j)+k.slice(j+1)+v[0],p[k]*BigInt(v[1]))}return out}
const flow={b:['p',1],p:['q',1],q:['j',1],j:['k',1]},ds=p=>chain(p,flow)
function dx(i,p){let x='-xyz'[i];return i?sum(chain(p,{[x]:['',1]}),mul(2,x,ds(p))):{}}
function div(p,n){let r={};for(let k in p){requireTrue(p[k]%n===0n);r[k]=p[k]/n}return r}
const ids=[0,1,2,3],tr=f=>sum(...ids.map(f)),pair=f=>tr(i=>tr(j=>f(i,j)))
function metric(i,j,inv=false){if(i===j){let a=mul(i?1:-1);return i===Number(inv)?sum(a,mul(inv?-1:1,'bb')):a}return i+j===1?mul(-1,'b'):{}}
const gup=(i,j)=>metric(i,j,true)
function lower(i,j,k){return div(sum(dx(j,metric(i,k)),dx(k,metric(i,j)),minus(dx(i,metric(j,k)))),2n)}
const upper=(i,j,k)=>tr(m=>mul(gup(i,m),lower(m,j,k)))
function side(a,b,c,d){return sum(div(sum(dx(c,dx(b,metric(a,d))),dx(d,dx(a,metric(b,c)))),2n),tr(m=>mul(lower(m,b,c),upper(m,a,d))))}
const tuples=n=>n?tuples(n-1).flatMap(v=>ids.map(i=>[...v,i])):[[]]
function tensor(n,f){return Object.fromEntries(tuples(n).map(v=>[v.join(''),f(...v)]))}
const cur=tensor(4,(a,b,c,d)=>sum(side(a,b,c,d),minus(side(a,b,d,c))))
const ric=tensor(2,(b,d)=>pair((a,c)=>mul(gup(a,c),cur[''+a+b+c+d])))
const R=pair((i,j)=>mul(gup(i,j),ric[''+i+j]))
function norm2(n,a){let b=a;for(let i=0;i<n;i++){let prev=b;b=tensor(n,(...v)=>tr(m=>mul(gup(v[i],m),prev[v.with(i,m).join('')])))}return sum(...Object.keys(a).map(k=>mul(a[k],b[k])))}
const I=norm2(4,cur),J=norm2(2,ric)
const B=pair((i,j)=>mul(gup(i,j),sum(dx(i,dx(j,R)),minus(tr(m=>mul(upper(m,i,j),dx(m,R)))))))
const Q=sum(mul(3,I),mul(-6,J),square(R)),Euler=sum(I,mul(-4,J),square(R))
const U=mul('xx'),W=sum(mul('yy'),mul('zz')),P=mul('pp'),T=mul('bq'),A=sum(mul(8,T),mul(6,P))
eq(R,sum(mul(4,'bp'),mul(2,W,P),mul(8,U,sum(T,P))))
eq(Euler,sum(mul(16,P),mul(32,W,'pq')))
function angular(a){let r={};for(let k in a)if(!k.includes('z')){let p=mul(a[k]);for(let v of ['x','y']){while(k.includes(v+v)){k=k.replace(v+v,'');p=mul(p,v==='x'?'u':sum(mul('s'),minus('u')))}requireTrue(!k.includes(v))}r=sum(r,mul(p,k))}return r}
const coeff=(p,x,i)=>Object.fromEntries(Object.entries(p).filter(([k])=>k.split(x).length===i+1).map(([k,v])=>[k.replaceAll(x,''),v]))
const polys=[R,Q,Euler,B].map(angular)
for(let p of polys)for(let k in p)requireTrue(!k.includes('uuu'))
eq(coeff(polys[1],'u',2),mul(16,T,T));eq(coeff(polys[3],'u',2),mul(-4,ds(mul('bb',ds(A)))))
console.log('general jets: scalar, Euler, 3 Weyl and box projections OK')
// t is eta, a is squared cosine. No interpolation in either variable.
const oneLess=sum(mul(1),minus('t'))
function wall(poly){let out={};for(let key in poly){let m=0,v=mul(poly[key]);for(let h of key){let i='bpqjk'.indexOf(h);if(i<0){m--;if(h==='u')v=mul(v,'a');else requireTrue(h==='s');v=mul(v,'t')}else if(!i)v=mul(v,'t');else{v=mul(v,[0,1,-2,6,-24][i]);m+=i+1}}
requireTrue(m>=0);out=sum(out,mul(v,...Array(m).fill(oneLess)))}return out}
const rows=polys.map(wall)
function val(p,n,d=1000n){let out=0n;for(let k in p){requireTrue(/^t{0,8}$/.test(k));out+=p[k]*n**BigInt(k.length)*d**BigInt(8-k.length)}return out}
const controls=p=>{let [a,b,c]=[0,1,2].map(i=>coeff(p,'a',i));return [a,sum(a,div(b,2n)),sum(a,b,c)]}
const axis=rows.map(p=>controls(p)[2]);console.log('axial B',Array.from({length:9},(_,i)=>axis[3]['t'.repeat(i)]??0n).join(' '))
const sphere=rows.map(p=>[0,1,2].map(i=>val(coeff(p,'a',i),1n,2n)))
for(let v of sphere)console.log('sphere x256',v.join(' '))
for(let [s,f,v] of [[1,0,0],[0,1,0],[0,0,1],[0,28,1],[0,29,1]]){
let W=BigInt(s+6*f+12*v),Y=BigInt(s+11*f+62*v),den=296n*W-144n*Y
if(den>0n){let weights=[8n*den,360n*W,-360n*Y,80n*W],offset=360n*Y-290n*W
for(let i=0;i<=2;i++)requireTrue(sphere.reduce((a,q,j)=>a+q[i]*weights[j],i?0n:256n*offset)===0n)}
console.log('list',s,f,v,'den',String(den))}
const mag=x=>x<0n?-x:x,N=10n**8n,sd=N**8n,unit=10n**12n
const diff=axis.map(a=>val(a,18000000n,N)-val(a,69500000n,N)),single=axis.map(a=>val(a,17981635n,N))
for(let [row,half,target,scalar] of [[diff,2n,61576n,61583000n],[single,1n,92898n,92913354n]]){
let [r,q,e,h]=row,loss=mag(q)+3n*(mag(e)+mag(h));console.log('probe x1e12',row.map((v,i)=>v*unit/sd/(i===1?3n:1n)).join(' '))
requireTrue(3n*r*unit-19556048n*loss>half*target*3n*sd*10000000n)
requireTrue(3n*r*unit-mag(q-e)-3n*19556048n*mag(h)>half*scalar*3n*sd*10000n)}
const y=63n,d=200n,g=d*d+y*y,Y=12n*y*(y*y-d*d)*g*g*d**5n+4n*y**3n*d**9n
requireTrue(-Y*N>226130664n*g**6n && unit*N*N<19556048n*10000n*226130664n**2n)
// Global: strict interval tests after projective substitution on each closed cell.
function pos(p,l,h){let v=sum(mul(l),mul(h,'z')),w=sum(mul(1),mul('z')),a={}
for(let k in p)a=sum(a,mul(p[k],...Array(k.length).fill(v),...Array(8-k.length).fill(mul(1000,w))))
for(let i=0;i<=8;i++)requireTrue(a['z'.repeat(i)]>0n)}
const grad=p=>chain(p,{t:['',1]})
for(let [factor,weight] of [[18,31],[-1,1]])for(let active of [0,1]){
let den=3*weight*50000,pol=sum(mul(den,rows[0]),mul(factor*active,rows[1]),mul(3*weight*active,sum(rows[3],minus(rows[2])))),[p,m,a]=controls(pol)
const test=(f,l,h,low,high)=>{if(low!=null)pos(sum(mul(1000,f),mul(-low,den)),l,h);if(high!=null)pos(sum(mul(-1000,f),mul(high,den)),l,h)}
for(let [l,h] of [[0,150],[210,660],[730,1000]])for(let v of [p,m,a])test(v,l,h,-300,920)
for(let [l,h,sg] of [[150,210,1],[660,730,-1]]){test(p,l,h,0,740);for(let f of [sum(m,minus(p)),sum(a,minus(m))])test(mul(sg,f),l,h,90);test(mul(-sg,grad(grad(a))),l,h,13000)}
for(let [x,s] of [[179n,1n],[181n,-1n],[694n,-1n],[696n,1n]])requireTrue(val(grad(a),x)*s>0n)
requireTrue(val(a,180n)>928n*BigInt(den)*1000n**7n && val(a,695n)<-302n*BigInt(den)*1000n**7n)
console.log('global controls OK',factor,weight,active)}
for(let [l,h,bounds] of [[150,210,[[276,290],[6230,8360],[-20340,-18610]]],[660,730,[[28,31],[85,214],[1180,2230]]]])bounds.forEach(([a,b],i)=>{let f=mul(1000,axis[i+1]),scale=i?1:3;pos(sum(f,mul(-a,scale)),l,h);pos(sum(minus(f),mul(b,scale)),l,h)})
console.log('contact slopes OK')
const bc=1/(240*Math.PI*1e12);console.log('Planck samples',...[bc/24,(5-2*bc)/16,(45/8-19*bc/3)/392].map(v=>(v/1e12).toExponential(8)))
const clamp0=[1232098875n,257489217n,7095489750n,21760363885n],clamp1=[929526521n,288006519n,7240430897n,20095001855n]
for(let [data,lim] of [[diff,clamp0],[single,clamp1]]){
requireTrue(data[0]*1000000000n>=lim[0]*sd)
for(let i=1;i<=3;i++)requireTrue(mag(data[i])*1000000000n<=lim[i]*sd*(i===1?3n:1n))}
console.log('outward bounds OK')
// Floating illustrations only: illustrative input, not an exact norm calculation.
for(let c of [18/31,-1]){
const budget=.00001955604196
const poly=Array.from({length:9},(_,i)=>axis.reduce((s,row,k)=>s+Number(row['t'.repeat(i)]??0n)*[1,budget*c/3,-budget,budget][k],0))
const at=(x,d=0)=>poly.reduce((s,v,i)=>i<d?s:s+v*(d?i:1)*x**(i-d),0)
function root(l,h){for(let i=0;i<48;i++){let t=(l+h)/2;if(at(t,1)*at(l,1)>0)l=t;else h=t}return (l+h)/2}
const x=root(.179,.181),y=root(.694,.696)
console.log('contacts',...[x,y,(at(x)-at(y))/2,at(x)].map(v=>v.toFixed(10)))}
```

Actual observed output:

```text
general jets: scalar, Euler, 3 Weyl and box projections OK
axial B 48 -1040 5400 -10944 6368 9840 -18792 11808 -2688
sphere x256 160 -160 0
sphere x256 -704 640 64
sphere x256 -256 512 0
sphere x256 -640 1856 -288
list 1 0 0 den 152
list 0 1 0 den 192
list 0 0 1 den -5376
list 0 28 1 den 0
list 0 29 1 den 192
probe x1e12 1232098875000 257489216194 7095489750000 -21760363884117
probe x1e12 929526521923 288006518319 7240430896362 -20095001854085
global controls OK 18 31 0
global controls OK 18 31 1
global controls OK -1 1 0
global controls OK -1 1 1
contact slopes OK
Planck samples 5.52621330e-29 3.12500000e-13 1.43494898e-14
outward bounds OK
contacts 0.1798332615 0.6952111350 0.6157691960 0.9289952252
contacts 0.1798332620 0.6952111349 0.6157652164 0.9289863226
```
