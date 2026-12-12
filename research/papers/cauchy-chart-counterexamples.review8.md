# R20 · Independent physical-relevance review, cycle 4

<!-- review: physics 94d748ebf8d8bbc941fe668a43d652d08b6409822d2f6b6fe1fccf61414adbd7 -->

**Agent verdict: minor revision; hold submission.** I matched [v4](cauchy-chart-counterexamples.md), SHA-256 `94d748ebf8d8bbc941fe668a43d652d08b6409822d2f6b6fe1fccf61414adbd7`. The three local-law counterexamples and the sign reversal in §4.4 survive. The comparison with the **revised A02** is misleading. Its formal result is NEC-only, but its paper already gives analytical WEC and DEC in the wedge. Also, the positive matter average in §4.4 depends on the tuning, not just on the prescription: at $\beta=4\alpha>0$ I obtain a **negative matter average on the very same axis**, even with the finite gravitational term removed. Neither sign establishes a controlled semiclassical result. This is not human QFT-on-curved-spacetime review or clean replay.

## Requests on this digest

- **R20v4P1 — minor, open, §5 A01/A02 row.** Replace “A07i adds WEC” by “A07i adds a **certified** WEC witness with a spacelike-normal throat; A02's **root** gives NEC at arbitrarily small amplitude, and its revised §7 also derives WEC and DEC analytically.” See the check below. The distinction matters to novelty and to the proposed synthesis. The throat's full-slice continuation, DEC threshold, and scalar reconstruction are also worthwhile distinctions. No change to the theorem.
- **R20v4P2 — optional physical strengthening, §§4.3–4.4.** Retain the words “for that tuning.” Preferably contrast $\alpha=0$ with $\alpha=\beta/4$ using the short identity below. If adding the latter, explicitly retain the unbounded potential, large curvature, and failure of control. The shift is a specified gravitational coupling; the same state at fixed metric is not being assigned two signs for the same observable. The throat comparison below is another option, not a requirement to change the scope of the roots.
- **R20v4P3 — minor, §3.4.** Write “an isometric embedding **onto a proper open subset**” rather than “a proper isometric embedding as an open subset.” A proper map would have closed image in this setting and could not describe a nontrivial open extension. The proof actually handles the stronger intended statement. Use the same distinction as in §3.1. In the abstract “each chart also has incomplete null geodesics” would avoid implying that *all* other lines are incomplete.
- **R20v4P4 — submission gates, open.** Retain missing pre-backfill proof history, independent clean replay, separate same-digest roles and human specialist sign-off as distinct items. Do not infer that receipt matching certifies the analytic refinements, quantum interpretation, or a reproducible discovery pipeline. Rebind reviews if the bytes change.

## Stress, state and regime

Notation and equation numbers follow v4. I use $I[T]=\int T(k,k)\,d\lambda$ in curvature units, $Q_{\rm vac}=8\pi G_{\rm N}\langle\mathsf T\rangle$, $Q_{\rm grav}$ for the finite gravitational term moved to the right, and $T_{\rm mat}=D+Q_{\rm vac}=G-Q_{\rm grav}$ **only with the stated realization**. Otherwise $D=G-Q$ is the residual. The abstract specifies the law, sectors, restricted waves, line versus chart, numerical regimes and lack of control. The title makes no propulsion claim. A conformal image is not a causal shortcut.

### Field dictionary

Tracing (1) gives $\operatorname{tr}H^{(1)}=-6\Box R$ and $\operatorname{tr}H^{(3)}=R^2/3-\mathrm{Ric}^2=E_4/2$ in conformal flatness. With light speed and $\hbar$ set to one, physical stress is the curvature-normalized source divided by $8\pi G_{\rm N}$ and $\ell_P^2=G_{\rm N}$. Thus a single scalar coefficient $1/(2880\pi^2)$ in stress gives $\ell_P^2/(360\pi)$ in (1). In [5] the density uses $+3H^4=-H^{(3)}_{tt}$, not $+H^{(3)}_{tt}$; $+\alpha_0 H^{(1)}$ on the stress side comes from $\alpha_0 R^2/2$ in the action. Consequently the count vectors for real conformal scalars, Dirac fields and vectors are $(1,6,12)$ and $(1,11,62)$ over $360\pi$ in Planck units, with **$-48\pi\alpha_0$ in the first coefficient only**. The Dirac normalization corresponds to two of [1]'s Majoranas. Changing $12$ to $-18$ in the box coefficient emulates *raising* $\alpha_0$ by $n_1/(576\pi^2)$; compensating the change to hold $\alpha$ fixed requires *lowering* it by that amount. A trace or flat-FRW density alone would not give the state-dependent tensor here.

- Throat: scalar-only $\alpha_0=n_0(1+1/r)/(17280\pi^2)$ gives $A=n_0\ell_P^2/(360\pi r)$. Then $b(0)^2/\ell_P^2=n_0/(1280\pi r)$ and $\mu^{-2}/\ell_P^2=n_0/(2880\pi r)$. The two central magnitudes are $3840\pi r/n_0$ and $5760\pi r/n_0$ in Planck units. Thus $n_0>5760\pi r$ merely puts both below **one there**, not well below it or in a small-correction regime. The density decays to zero; WEC is not a positive uniform floor.
- Corner: $L^2=2|\beta|$ gives $|R|\ell_P^2=6\ell_P^2/|\beta|$ on the AdS side. Nonnegative counts cannot give negative $\beta$ here, even with the finite box shift.
- Shifted wave: $\alpha_0=n_0/(17280\pi^2)$ gives $\alpha=0$, $\kappa^{-2}/\ell_P^2=n_0/(180\pi)$ and $R\ell_P^2=1080\pi/n_0$ at $\chi=0$. Neither end is uniformly sub-Planckian for any finite count. This is a local scale, not a fixed proper width of the pulse in all frames.

### What the conformal state actually yields

On full (12), the identity from Minkowski space is onto, conformal, orientation and time-orientation preserving, with positive smooth conformal factor at each point. Global hyperbolicity follows from the unchanged causal structure; null completeness is **not** a hypothesis of [9]. For the massless conformally coupled real scalar the field multiplier is $U$, whereas smearing in the physical volume gives $U^{-3}$ on each Minkowski test function. Positivity follows from positivity of the flat vacuum; [9] supplies the intertwiner, causal propagator and microlocal spectrum. No boundary data at infinity are used. With zero flat vacuum stress, the undropped mixed-tensor law [4] gives exactly $(-H^{(1)}/6-H^{(3)})/(2880\pi^2)$ per scalar in that prescription. This is not an inference from the trace, uniqueness of the state or a test of effective-field-theory control.

**Independent split test.** For scalars alone set $\beta=n_0\ell_P^2/(360\pi)$ and $\alpha_0=(1-\alpha/\beta)n_0/(17280\pi^2)$. At any allowed shifted-wave ratio, $Q_{\rm grav}=(\beta-\alpha)H^{(1)}/6$. On a fixed-offset line, $k=U^2\partial_s$, $G_{kk}d\lambda=2UU_{ss}ds$, and $dR/d\lambda$ vanishes outside the pulse. Thus

$$
I[T_{\rm mat}]=I[G]+\frac{\beta-\alpha}{3}\int RG_{kk}\,d\lambda
=12\int\big[(\beta-\alpha)(Z_D-b_D)-\alpha b_D\big]U_s^2\,ds.
$$

Indeed differentiating $(12b_D-6U^2)U$ in the integration by parts gives $\int RG_{kk}d\lambda=\int(36Z_D-24b_D)U_s^2ds$, and $(4\alpha+2\beta)b_D=1$. Each integral here is absolutely convergent. At zero $\alpha$ this is **strictly positive**, as in §4.4. The effective total is always **strictly negative**. In contrast at $\beta=4\alpha>0$ (inside the theorem since $15<20$), the bracket on $\xi=0$ is $\alpha b_D(3\sinh^2h-1)<0$: $0\le h\le1/e<1/2<\operatorname{arsinh}(1/\sqrt3)=\log(3)/2$. The derivative is not identically zero. At $\xi=-1$ the bracket is strictly positive since $1-1/e>\log(3)/2$. Both offsets are in the lens. This is an analytic sign change with **offset** even holding the coefficients fixed, not a quadrature inference. For $\beta=4\alpha$ the finite coupling is $n_0/(23040\pi^2)$; the extra negative sign still comes with the same divergent ends, unstable-looking potential and uncontrolled corrections. No conclusion about all states or all schemes follows.

**Additional throat check, analytical only.** The full-slice image $e^\zeta n_H$ is the exterior of the double light cone, $|\mathbf X|>|X^0|$. This is causally convex in Minkowski space: a causal segment entering the causal future of the origin cannot end in the exterior, and one entering the causal past cannot have started there. The exterior is globally hyperbolic by §2's product argument. Restricting the flat vacuum to that region and transporting by the conformal factor $b e^{-\zeta}$ therefore gives another candidate under [9]; locality of [4]'s flat-vacuum formula here can also be seen by extending the positive multiplier smoothly to all Minkowski space **near each test point**, using a cutoff on its logarithm. This is not asserted by the paper or receipts. For the scalar tuning above $Q_{\rm grav}=(A+\beta)H^{(1)}/6$. Even without assuming that state, the corresponding algebraic subtraction has a useful sign test:

Let $N_0$ denote the normalized $\widehat p+\widehat E$ from (4) **formally at $r=0$**; this is polynomial evaluation, not use of the wedge theorem outside its domain. Let $N_G=-(1+Z)Z^2/4$ be the same normalization of the Einstein normal-minus-slice entry. Then the subtracted tensor has null coefficient $(1+r)N_0-rN_G$. Direct collection gives

$$
32e^{2w}N_0=e^{2w}(-77+1509w+1236w^2+248w^3)
+96-1728w-1664w^2-384w^3.
$$

The quadratic truncation $19-373w+2436w^2$ is positive (negative discriminant), the cubic coefficient is $15754/3>0$, and at degree $j\ge4$ the coefficient scaled by $j!/2^j$ is at least $-77+1509j/2>0$. Thus the subtracted tensor obeys NEC, strictly on crossing directions; its crossing average is positive by exponential decay. At the neck its normalized density is $(1+r)(-37/16)-r(-9/16)<0$, so not WEC or DEC; its cubic density versus quadratic pressure in the tail violates SEC. This is a separate calculation, not an inference from R22. On the neck the normal-minus-slice entries of $H^{(1)},H^{(3)}$ are $-64\mu^4/27,160\mu^4/81$ respectively, so both the scalar vacuum part and finite term fail NEC there. This conditional split does not identify a state for the negative-$\beta$ corner.

### Tensor, matter and pointwise checks

For a spacelike simple direction with principal pressures $(p_\perp,-\rho,-\rho)$, NEC requires $p_\perp+\rho\ge0$, WEC additionally $\rho\ge0$, DEC also $p_\perp\le\rho$, and SEC requires NEC and $p_\perp\ge\rho$. These are **global** verdicts in order NEC/WEC/DEC/SEC; “no” needs just one failure. Failure of NEC rules out even SEC by taking a timelike limit. On every original chart $Q_{kk}\le G_{kk}<0$ somewhere; those points remain in the stated extensions.

| Domain | $G$ | $Q$ | $D$ |
|---|---|---|---|
| (2), planar and full | no/no/no/no | no/no/no/no | yes/yes/iff $r\ge r_*$ /no |
| (10), lens and larger sign domain | no/no/no/no | no/no/no/no | yes/no/no/no |
| (10), full | no/no/no/no | no/no/no/no | no/no/no/no |
| (12), lens and full | no/no/no/no | no/no/no/no | yes/yes/no/no |

For (12) in the §4.4 split, $Q_{\rm grav},Q_{\rm vac},T_{\rm mat}$ each fail all four globally. The first has negative integral; at $s=\xi=0$, $D_{ss}=0$, $H^{(1)}_{ss}=-48b_Dt_Dh''$, so the latter two give $6t_Dh''<0$. More generally the same point gives $[2+8(\beta-\alpha)b_D]t_Dh''<0$ for both, while $I[Q_{\rm grav}]<0$ by the positive $RG_{kk}$ integral. For (2) the **additional conditional split above** gives no/no/no/no for each of its two $Q$ parts, yes/no/no/no for their matter sum with $D$ excluding the gravitational term. No separately realized vacuum/finite/matter classification for (10), nor for arbitrary unspecified prescriptions: **unknown/not supplied**, not inferred violations.

- **Throat.** Mixed Ricci entries $-3b''/b,2(1-b'^2)/b^2-b''/b$ differ by $-2Y$; the Hessian entries are $R'',KR'$. The normal $H^{(3)}$ entry is $3X^2$, the differences for $H^{(1)},H^{(3)}$ are $2(R''-KR')+4RY,-4XY$. These give (3) with the density **minus** the mixed slice entry and $p'=-3K(p+E)$. The positive pressure and the two bounds on $S$ for the sign of $B(w)$ in (4) give WEC, not from a sampled minimum. The cubic density tail excludes SEC. For DEC the conservation reduction gives $3(\widehat E-\widehat p)=(2Z-2)\widehat p-Z\widehat p_w$; the first four coefficients of $A_*$ and strict positivity from degree four give one zero of $A_*/w^2$. I checked the enclosure with integer denominators $210\,20!\,10^{200}$ for the two exponential bounds and $10^{40}$ for the polynomials. At the two endpoints the $A_*$ bounds lie respectively in $(-8.361,-8.359)10^{-8}$ and $(2.6092,2.6093)10^{-6}$; both outer rational inequalities for $8.450481829<r_*<8.450481834$ hold. Equality passes; $r=2$ fails off center. This is not a root clause.
- **Corner.** Squaring the mixed operator in (10) keeps the nilpotent summand, with derivative multiplier $1+\beta(2m_B-2R/3)$, hence the overlap term $-4\beta h''B_0''$ in (11). The wave has $D=3g/(2L^2)$, negative density. The static difference $N_\xi$ is nonnegative but exceeds $2p_\xi$ near $\xi_*^-$ since $B_0''/B_0'^2\to\infty$; SEC fails there. The ODE uniqueness argument across $\xi_*$ works: tangent null directions span the tangent three-plane, their squares vanish, the field depends only on $\xi$, and a smooth potential at the constant flat-tail value gives unique constant continuation. This excludes a **single smooth on-shell minimally coupled canonical scalar** for this entire residual, not all matter or WEC on other geometries.
- **Shifted wave.** The raised $\ell^2$ squares to $Z_D$ times itself and annihilates the nilpotent raised $ds^2$. The trace is $12b_D-6Z_D$; contracting the Hessian gives $-12b_D Z_D$. The $ds^2$ coefficient after including the Hessian is $2t_Dh''[1-(4\alpha+2\beta)b_D]=0$. The remainder obeys $d\rho_D=Z_D\,dN_D-N_D\,dZ_D/2$. Completing the square in (15) works at equality; the vertex is attained even in the lens and gives negative density for $3<\beta/\alpha<(\sqrt{61}-1)/2$. This is profile-specific. $Z_DN_D-2\rho_D$ is negative at $\chi=0$, positive far out, excluding SEC and DEC respectively.
- **Realization limits.** For (2) and (12), the canonical scalar prescriptions have nonzero spacelike gradient, so conservation implies the scalar equation. In (2) only the attained open interval is covered. In (12) $\psi\sim2\sqrt{\beta-3\alpha}\,\operatorname{sgn}(\chi)\sqrt{Z_D}$, so $\mathcal V\sim-\psi^4/[16(\beta-3\alpha)]$ on the entire field axis. These are inverse constructions, not independent stable matter choices. The extra quantum fields are **conformally**, not minimally, coupled.

### Amplitudes, derivatives and coupling minima

The §4.2 joint test uses $c\le9/11$ and $B_*|\nabla^2 R(e_i,e_j)|\le10^{-2}|R|$ in named frames, $B_*=\max(|\alpha|,|\beta|)$. It is neither boost invariant nor a sufficient EFT test. All three fail by amplitude **alone**; all three also fail this specific derivative test somewhere:

1. In (2) differentiating $(Z-1+u)e^{-2w}/Z^2$ for $u=0,r$ gives $f_{\min}=-23/9$, $F_{\min}=1-64(r+1/2)/9$. Both factors cross zero. The proper width is $\sqrt{A/8}$, $A|R(0)|=A|R''/R|(0)=32/3$, $|\beta R^x{}_x(0)|=16r$.
2. In (10) $f=1$, $F_{\min}=0$ on the lens, $|\beta\lambda_{\rm Ric}|=3/2$ on the wave. The unit-frame addition at pulse center is $-4U/e$, and $h^{(4)}(0)/h''(0)=6$ yields the rate $6U^2-2U/e$, not a scalar derivative. **Independent derivative witness:** take $s>3/2$ and approach $\xi_*^-$ inside the lens with $d_*=\xi_*-\xi\downarrow0$ (local distance variable only). From the step, $1-T_0\sim e^{1-1/d_*}$ and $R\sim6e^{1-1/d_*}/(L d_*^2)$; the omitted factor is smooth up to the join with nonzero limit, by the explicit formula. Thus $(U^2 R''+UU_\xi R')/R\sim d_*^{-4}$ in the unit transverse direction. The constant scalar on the wave itself would miss this failure.
3. In (12), $f_{\min}=F_{\ell,\min}=1-2\alpha b_D$ and $F_{s,\min}=2\alpha b_D$, the latter identically zero if $\alpha=0$. At generic pulse points subtracting the only possible triple eigenvalue leaves rank two; there is no single restricted $F$. Since $\beta>3\alpha$, $3\beta b_D>9/11$ everywhere. The other eigenvalue is unbounded. The transverse Hessian is $Z_D(24b_D-36Z_D)$, giving $2\beta b_D$ in the central relative test; where $Z_D=2b_D$, $R=0$ but $\Box R=-24b_D^2$. The gradient ratio grows as $2\sqrt{Z_D}$ in the tails.

No claim about every derivative definition, ghost content, or all other witnesses follows. Fixed-ratio scaling to zero sends characteristic curvatures to infinity; high multiplicity is not order reduction.

## Causality and extensions

- **Throat.** The two-sided unbounded conformal coordinate follows from the linear upper bound on $b$. The causal speed bounds give endpoints, and strict $|d\zeta|<d\tau$ excludes absolutely continuous timelike shortcuts. $d\lambda=b\,dx$ yields the negative finite (5). Fixed-$x$ slice null geodesics have finite planar past length. Restoring full $\mathrm{dS}_3$ preserves local signs and $T=\zeta$ at fixed angle on the line; $|d\zeta|<dT$ defeats shortcuts. On finite affine intervals the positive radius floor bounds the normal speed and change of fiber parameter; the normal ODE continues and the de Sitter geodesic is complete. This gives **all-geodesic** completeness on $\mathbb R^2\times S^2$, not on the root chart. R22 is a different cap and interpolation with $|\alpha R|=803/75$ at its neck, not an extension proof.
- **Lens.** For negative $j$ the cap bound follows from $a_c=d^2/(m_c-j)$; for positive $j$ use $a_c\ge2j$. The sign of the chain term and $d_\xi^2\le4d$ give the stated slope inequality. Both $v-h_\pm$ are nondecreasing. Bounded $\sigma$ bounds the two monotone summands in the appropriate direction; $\sqrt{2\Delta s\Delta v}$ controls transverse variation, and the clearance ratio prevents an excluded endpoint. The image is open and proper. $v=0$, fixed $\xi<\log2,y$ gives the entire family of complete lines; timelike curves strictly change $v$ even after full continuation. A changing pulse makes (9) strictly negative, with compactly supported integrand and $U^{\pm1}$ bounded on each line. Fixed-$s$ generators hit caps at finite affine length.
- **Corner continuation.** Mere cap crossing can preserve NEC. In the larger sign domain the stated two timelike segments have squared interval $\xi_j^2-1<0$ but missing limit, so the diamond is not compact. In the full GH domain the bracket multiplying $-2/e$ at $s=0$ is positive for every $\xi>\log2$. NEC really fails immediately there. The escape $t=s, z=0,\xi=s$ costs finite past affine length; $Y_0=C-s$ gives $W'\to2C$, $Z^0\to-L$. A one-sided neighborhood is exact AdS, permitting local continuation. This proves neither achronality in all further extensions nor a general no-go for sign-preserving GH extensions.
- **Full shifted domain.** Minkowski causal structure gives GH. Constant-$\xi$ null lines are complete, while nonconstant-$\xi$ straight null images reach both ends at finite affine cost and $R\to-\infty$. In a connected same-dimensional $C^2$ extension the geodesic flow is $C^1$; signed steps in four independent null directions have nonsingular derivative at zero. Broken-null equivalence classes are open, so a first finite null exit would exist. This contradicts scalar divergence for full (12) and null completeness for full (2). Hence both are $C^2$-inextendible in this sense, but only one is null complete. No lower regularity inference. All three original charts extend.

## Comparisons and previous objections

**A02 cross-check.** I used [A02](small-curvature.md) SHA-256 `26d03a1e43ed0aa77a81154fd30f0199c86032e8f02f043d6c900cba174cc098`, §§3.1–3.3, 4.1, 5, 7 (especially line 386), 8 (420), and [the actual root](../proofs/anec-wgh-full/Challenge.lean). Its lens agrees with (6). In A02's local notation $P=(24\gamma-6)F^2+O(F^3)$, $Q=-(4d-12\gamma)F^2+O(F^3)$, $1/4<\gamma<d/3$, $L<0$. For its sufficiently small pulse $P,QL\ge0$. The missing metric term is controlled by conservation: with $p=dx+(\log f)'ds$, $\ell=ds$, $p^2=1$, $p\cdot\ell=0$ in the flat metric, the mixed $x$-column of $H_\eta\eta+Pp^2+QL\ell^2$ gives

$$
 F\partial_F[e^{-2W}(H_\eta+P)]=-3e^{-2W}(F\partial_FW)P\le0 .
$$

The left bracket starts at zero, so $H_\eta\le-P\le0$. The diagonal part thus obeys DEC and adding nonnegative null dust preserves it. This gives analytical WEC and DEC across the wedge, not just a repeated assertion in the abstract. The `wgh_full` conclusion still uses `T_anom`, not `T_anomW`. This distinction was absent from the old comparison and changes the disposition of the overlap request.

**Revision trail.** [Register](../../DISCOVERIES.md) SHA-256 `b5ffe62f9fcc0358f144a614b7bd8c7de1d95def041b382b9c5564afdc110b44`, especially lines 84–151, 578–596, 619–674, 700–723, 758–815, 938–961, 1023–1027, 1084–1129, 1193–1284, 1376–1386. I applied the register's historical replacement **data** to the public v2 LF bytes and matched v1. I checked the public v2/v3 bytes, local v3 and all six report digests, in order (report hashes abbreviated):

| Draft SHA-256 | Prior correctness / physics reports |
|---|---|
| `becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4` | [1](cauchy-chart-counterexamples.review.md) `81fc5bf7e923` / [2](cauchy-chart-counterexamples.review2.md) `072ca015155a` |
| [v2](https://github.com/benbromhead/alcubierre_metric/blob/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers/cauchy-chart-counterexamples.md) `8d43cbdf2bfc5751709e1381e56886f1652d6246d5a47fcd6ecadf8af666dea0` | [3](cauchy-chart-counterexamples.review3.md) `aa04dc490927` / [4](cauchy-chart-counterexamples.review4.md) `e8750fcd35f5` |
| [v3](https://github.com/benbromhead/alcubierre_metric/blob/a1d557c745da75adde325e13337354989fd598c7/research/papers/cauchy-chart-counterexamples.md) `31ceb7f625509d19ea33c53f8e61342cf1b472acf48f8a4b0ec0d433d3cc34a4` | [5](cauchy-chart-counterexamples.review5.md) `b8c73adef09d` / [6](cauchy-chart-counterexamples.review6.md) `5af7e2dc8f4b` |

| Request | Disposition for this digest only |
|---|---|
| R20M1 / R20P1 | Closed §5. [A08a](flat-frw-rigidity.md) `d1d02bde5979` lines 44–75: $c\le9/11$ or $\beta\ge0$ and $F_{\rm flat}=f-2\beta H^2>0$. Both old examples cross zero in $F_{\rm flat}$ despite positive $f$. No transfer of later analytic flat bounds to this root. |
| R20M2 / R20P4 | Local symbols, effective factors, table bars, root map, non-Friedmann Ricci types and reported chronology fixed. Common series template still not uniform: compare A08a's inline abstract. |
| R20M3 / R20P3 / R20v3M1 | Closed abstract, §§4.2–4.3: minimum radius, amplitudes, chart widths, frame, joint threshold and species factors. |
| R20M4 / R20P5 | Closed §§2–3: central sign cut, larger domain, sheet and extension scope; wording refinement P3 above. |
| R20P2 | Closed §§4–5: finite-width precedent, state constant, scheme and horizon limits; no effective propagator, stability or perturbative claim. |
| R20E1 / R20v2M1 / R20v2P1 | Closed §4.3: [1] (3.8), not (3.9), and the Majorana conversion. |
| R20v2M2 / R20v2P2 | $\tilde v$, $c$ and reported provenance fixed. **Reopen overlap only**, P1 above, because the linked A02 changed. |
| R20v2P2.1 | Closed §4.1 for one smooth on-shell canonical scalar only. |
| R20v3M2 / R20v3P3 | Local repair verified: $z_P,z$, $t,\tau_F$, generator versus level function, A09b I versus II. Numbered references and one local key. Series-wide template remains separate. |
| R20v3M3 | Incorporated; independent sign and enclosure checks above. |
| R20v3M4 | Public four-project bundle checked; ordered internal records not a complete historical chain. Replay and human gates remain open, P4. |
| R20v3P1 / R20v3P2 | Closed §§4.1, 4.4, 5: state versus finite term versus validity, potential asymptotics, wall wave comparison. P2 above extends, not refutes, the example. |

**Other rows and R/S scope.** [A09b](frw-classification.md) `6e2bf00142abcdfe8bdb9d10dffb82f6674022f233f89b5da7017025d37d0f9d`, 61–76, 114–133: I requires the two signs only where $Y_F>0$, II global NEC and $\beta+9\alpha\le0$ for monotonicity; it is **$\Omega$** in (5) that is nonincreasing, not both quantities there. Constancy, not monotonicity, forces $H=0$. [A07d](closed-frw-rigidity.md) `410906ff8252` 7–37 needs its strip, strict calibration and both endpoint limits; A07j's refinements are separate. [A01](anomaly-classification.md) `fd5c12dc243b` 85–110 drops Cauchy time; [A03](positive-coupling.md) `1a361122c5e2` §2 has both factors positive for the stated closed range; [A04](open-vacuum-bounce.md) `2961811dc472` 44–50 uses $\Lambda=-3\beta/\alpha^2$. [R22](null-complete-bag.md) `726fe599f13f` §§1,3,5 is a different metric. Its split and DEC estimates do not transfer.

R1 partial, R8 open; R2, R5, R9 pass locally. R3 is a joint exclusion for these witnesses only; R4 separates domain and extension here, not a resolution of other lenses. R6 is not the round-hemisphere problem. R7/S10a support using these as distinct examples in the non-FRW synthesis, correcting P1 and keeping G3 and the flat-first rigidity map separate. S10b–d: dictionary, open negative-corner WEC, actual coupling tests and mathematical not pipeline scope present; keep P05 separate. S10e local key and ten numbered sources, series template partial. S01–05/S08 and sibling R10–19, R21–22 not cleared by this review. S11a unchecked, S11b partial below. S12a this role only; S12b component calculations and partial history below; S12c preserve adverse reports and R8. No transfer of an older verdict or of the analytical $144/73$ flat bound or $189/95$ method limitation to a new certificate.

## Primary-text comparisons

Numbers match v4. I opened the following primary versions at the specified passages; this checks comparisons, not priority.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=5), pp. 5, 7–11, (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10). Same de Sitter slicing, transverse pressure conservation and quadratic term. Their regular horizon removes a traceless $p_0/b^4$ term; our positive minimum does not. Their cutoff warning concerns negative-$p_0$ bounces neglecting the anomaly, not this profile. (3.6)–(3.8) use Majoranas and $-18$ in the box term; their supersymmetric (3.9) sets it to zero before a finite shift.
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4 (5). Static areal coordinate and shape function, not the de Sitter radius.
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16)–(20). The transverse translation cancels cross and squared first-derivative terms, leaving their profile $-2C_0''Y_0$ with their minus sign. Their nonminimal scalar equations do not follow. The translated generator is null but its coordinate differential generally is not.
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 3–4 (2)–(3), 7–8 (28)–(35), (37)–(38), p. 10 §V; [rendered signs](https://ar5iv.labs.arxiv.org/html/0910.5925#S3.E28). Mixed stress scales as $\Omega^{-4}$ plus $-2\beta_{\rm UO}\bar H-\gamma_{\rm UO}\bar I/6$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$, $\bar H=-H^{(3)},\bar I=H^{(1)}$. With $\log\Omega=-\log U$ the Ricci signs agree. The transformation precedes their dropped derivatives and small localized deformation. They explicitly do not impose self-consistency.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5a–c), (2.7)–(2.15). Conformal vacuum in flat RW, not these waves. The action, source sign, weights and distinction from their effective coefficients (2.15) were checked above.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 (1), Condition 1 and following discussion. Complete achronal geodesic, ordinary plus induced stress, self-consistency and curvature well below Planck. Strictly negative averages avoid any zero-case convention. A local-law effective source or uncontrolled split is insufficient.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), §2 pp. 9–11 after (2.9), (2.10)–(2.13). Iterative order reduction and further perturbative branch selection even in a reduced equation. No use of their later radiation correction or assertion about its published sign (S11b.1).
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), §VII pp. 29–31 (VII.2)–(VII.7). Reverse line-element sign; $b_H^2=x^2+a_H^2$, $\zeta_H=\operatorname{arsinh}(x/a_H)$. He uses $\bar R\bar g/2-\overline{\mathrm{Ric}}$. In v4 signs $Y=-2X=2a_H^2/b_H^4$ and $R=0$ imply $G_{kk}=-4a_H^2/b_H^6$ and $D_{kk}=(1+2\beta X)G_{kk}<0$ sufficiently far out. A close full-slice precedent, not the residual sign theorem.
9. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=3), pp. 3–4 Definitions 1.1–1.2 and CLoc, pp. 6–9 (1)–(3), Lemmas 2.1–2.4. $-\Box+R/6$, weights one and three, propagator and microlocal spectrum on the conformal image. No renormalized-stress theorem used from this source.
10. [Chamblin–Gibbons v3](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2 (2.1)–(2.4), (3.1)–(3.2). Their $-du\,dv$ gives $v_{\rm CG}=2V_w$. With $H_w=2\chi h''$, $\partial_{r_w}=U\partial_\chi$ and $A_{w,r_w}=-Ut_D$, the homogeneous four-dimensional wave operator gives $-4Z_Dt_Dh''$, generally not zero. Same wall-wave form, different equations; (14) uses the extra local tensor.

S11 limits: direct APS PDF requests for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757) and [Anderson](https://doi.org/10.1103/PhysRevD.28.271) [continuation](https://doi.org/10.1103/PhysRevD.29.615) returned 401; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) yielded metadata only. [Simon](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) yielded no usable extracted equations here. These, the wider Jordan-frame and Hawking–Hertog–Reall comparisons, and journal-version sign reconciliation are not independent checks in this report. I do not rely on them.

## Formal scope and provenance

Read-only records, not proof jobs. Common `Challenge.lean` lines 1–221 agree: 19–64 match curvature and (1), 103–134 require the complete affine axis, nonzero null tangent and exclude absolutely continuous future timelike connections; 158–191 impose smooth Lorentzian signature, timelike time covector, conservation, componentwise equation and integrable **total**; 199–221 give null-positive conserved residual and one smooth pullback without surjectivity. WEC files 225–237 test every causal vector. Lines 247–265 (corner 242–260) require the bounded-time endpoint implications in both directions on locally AC curves with positive time speed almost everywhere. The roots neither model a quantum state nor require smallness, all-geodesic completeness, a sheet, maximality, scalar dynamics, DEC or SEC.

I matched all four intact locks, eight accepted exit-zero status records, export input hashes and raw public statement/proof pairs. SHA-256 prefixes below identify the full matching hashes printed in v4 §6. Times UTC on 2026-12-12 are creation → proved submission → plain/paranoid finish, fractional seconds dropped.

| Project | Challenge / Main | Order and checked proof locations |
|---|---|---|
| [A07i](../proofs/anec-m2gh-wedge/receipts.json) | `2387a736db02` / `4e6f1ddd360e` | 07:35:28 → 198 07:36:07 → 164 07:37:48 / 184 09:33:59. Challenge 270, Main 1149, 1387, 1724, 1828, 2050, 2265, 2352, 2451. `pO` with negated inputs is density; WEC including equality. |
| [A07h.1](../proofs/anec-corner-nec-gh/receipts.json) | `14219635c5a5` / `9a5b4b525536` | 07:44:59 → 200 07:46:00 → 166 07:48:20 / 185 09:38:15. Challenge 269, Main 2076, 2357, 2848, 3352, 3536, 3714, 3771, 3833, 3879, 3918. Integrated step, overlap and restricted NEC, not WEC. |
| [G3](../proofs/anec-m2gh-wec-gap/receipts.json) | `ce41afa25f19` / `ca9d8488a2b1` | 08:19:15 → 201 08:19:46 → 170 08:21:20 / 171 08:27:17. Challenge 272, Main 1878, 2049, 2078–98. Open horospheric WEC, $a_0^{-2}=5/[2(-\alpha-\beta)]$, $\omega_0^2=1/(\beta-\alpha)$. Null endpoint zero at $\beta=0$, denominator excludes $\beta=-\alpha$. |
| [A07l](../proofs/anec-m2gh-dswave/receipts.json) | `085230d891ef` / `cf13a5464fc9` | 08:36:30 → 207 08:37:44 → 176 08:39:33 / 186 09:43:14. Challenge 273, Main 2126, 2407, 2898, 3402, 3618, 3852–62, 4249, 4285, 4317, 4404, 4446–88. `LD` multiplies $\eta$, hence $-\rho_D/Z_D$. WEC before pullback; both negations use the same pulled-back axis and total. |

[Public history](https://github.com/benbromhead/alcubierre_metric/commits/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs/anec-m2gh-wedge): no proofs directory in [899f254](https://github.com/benbromhead/alcubierre_metric/tree/899f25485cbeac8072c2596927489be03e62fe7b/research); the four directory histories start at [8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs), then [7fb3248](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs) for the three non-Friedmann directories. I checked raw Challenge/Main bytes and receipts at those two snapshots and [2241023](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs): same pairs, three paranoid records added after backfill. At [7e939fc](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs) I matched **all 36** raw files, including seven inputs, checksums and receipts per project. Recursive API access became unavailable (403); the raw-file check is not a complete recursive tree audit at all revisions.

[Export](../proofs/README.md) `c67d6c56de3d`, [replay limits](../proofs.md) `8b8e85ae4a1e`. All four report matched sidecars. `Challenge` versus `Main`, one matching named root, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext`; statement holes are not submitted proofs. Plain records list `nanoda`, `lean-default`, paranoid also `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. Lean `v4.35.0`; Mathlib `inputRev` `v4.35.0`, resolved revision, Lake pin and reported export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. I compared the upstream [toolchain](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain) and all eight transitive revisions in its [manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json). No authentication of historical package contents, caches, executables, pre-backfill attempts or discussion priority; the historical manifest warning is not cleared.

**Internal only:** `anec-corner-plane` 22–37 `c717e3d1bd9f` 269 → 234/248; `anec-corner-sym` 17–32 `8494967d9f35` 287 → 250/257; `anec-corner-interface` 58–73 `1e60b94cd01c` 296 → 266/267. Status Challenge hashes matched intact locks, reported accepted exit zero. Direct public Challenge requests at 7e939fc returned 404 for all three. Their inequalities, trapping/endpoint and conditional interface identities are not a four-dimensional WEC classification; a leading cubic cannot be presumed at a flat join. No independent geometric bridge, public replay or transfer of those records to the chart claims.

## Independent runnable calculations

Both blocks executed as isolated JavaScript, no dependencies, no evidence code. Reproduce each with `bun -` and the block on standard input. Numerical checks are **samples**, not sign proofs, validated quadrature bounds or Lean certification.

### Affine split

Take $\beta=1$ in fixed length units, $a=\alpha$, $x=\xi$, $B=b_D$, $z=U^2$, $y=z-B$, pulse exactly (6)'s preceding definition. The unintegrated check uses $G_{kk}d\lambda/ds=z''-(z')^2/(2z)$ and $H^{(1)}_{kk}d\lambda/ds=2(zR_s)' -2RG_{kk}d\lambda/ds$. Endpoints are flat to all orders. Columns: $a,x,I[G],I[T_{\rm mat}]$ directly, same after integration by parts, $I[D]$.

```js
{
const {exp,cosh,sinh}=Math;
for(const a of [0,0.25]) for(const x of [0,-1]) {
  const B=1/(4*a+2), n=32768;
  let g=0,m=0,j=0,d=0;
  for(let i=1;i<n;i++) {
    const s=2*i/n-1, p=1/(1-s*s), h=exp(-p);
    const u=-2*s*p*p, hp=h*u, hpp=h*(u*u-2*p*p-8*s*s*p**3);
    const z=B*cosh(x+h)**2, y=B*sinh(x+h)**2;
    const v=2*B*sinh(x+h)*cosh(x+h), zs=v*hp;
    const zss=2*(z+y)*hp**2+v*hpp;
    const G=zss-zs*zs/(2*z), R=12*B-6*z;
    const H=-12*(zs*zs+z*zss)-2*R*G;
    g+=G; m+=G-(1-a)*H/6;
    j+=12*((1-a)*y-a*B)*y*hp**2;
    d+=z*(4*(1-3*a)*z+12*a*B)*hp**2;
  }
  console.log(a,x,[g,m,j,d].map(q=>(2*q/n).toFixed(8)).join(' '));
}
}
```

Observed:

```text
0 0 -0.01360213 0.00267154 0.00267154 0.43768182
0 -1 -0.37671453 1.10511302 1.10511302 1.53138712
0.25 0 -0.00906808 -0.00364353 -0.00364353 0.18969438
0.25 -1 -0.25114302 0.24279950 0.24279950 0.43225465
```

### Metric to residual

Bivariate Taylor jets through degree four, index $i+5j$ for powers of time argument and normal coordinate. Mode 0: $(\tau,x,y_P,z_P)$, $\mu=1,r=1$, $\tau=1/3,x=0.65$. Modes 1,2: $(t,z,\xi,y)$, $s=t+z=1/3,\xi=0$, $L=1$ or $\kappa=1,\alpha=0$. In mode 1 the complementary step has integral $1/2$ by reflection, so the local linear $B_0=1.5+\log2-\xi$ is exact. Both time and longitudinal derivatives act on $s$. Columns: mode, $R,\Box R,D_{00},D_{02},D_{11},D_{22}$. The residual entries also agree separately with (4) after lowering, $3g/2$, and (14) respectively. This samples the pulse, not the static step or its excluded overlap.

```js
{
const I=[0,1,2,3], J=Array.from({length:25},(_,i)=>i).filter(i=>i%5+(i/5|0)<=4);
const c=x=>[x,...Array(24).fill(0)], add=(...xs)=>xs.reduce((u,v)=>u.map((x,i)=>x+v[i]),c(0));
function mul(...xs){return xs.reduce((u,v)=>{let w=c(0);
  for(let i of J)for(let j of J)if(i%5+j%5+(i/5|0)+(j/5|0)<=4)w[i+j]+=u[i]*v[j];
  return w;});}
const scale=(a,u)=>u.map(x=>x*a), sq=u=>mul(u,u), sum=f=>add(...I.map(f));
function series(u,cs){const d=u.slice();d[0]=0;return cs.reduceRight((v,a)=>add(c(a),mul(d,v)),c(0));}
const inv=u=>series(u,J.slice(0,5).map(i=>(-1)**i/u[0]**(i+1)));
const exp=u=>series(u,[1,1,.5,1/6,1/24].map(v=>Math.exp(u[0])*v));
const ch=u=>scale(.5,add(exp(u),exp(scale(-1,u))));
const log=u=>series(u,[Math.log(u[0]),1/u[0],-.5/u[0]**2,1/(3*u[0]**3),-.25/u[0]**4]);
function run(mode){
 const t=c(1/3), x=c(mode===0?.65:0); t[1]=x[5]=1;
 const h=exp(scale(-1,inv(add(c(1),scale(-1,sq(t))))));
 const b=add(c(1.5),log(ch(x))), U=mode===1?add(c(1.5+Math.log(2)),scale(-1,x),h):ch(add(x,h));
 const g=mode?[c(-1),inv(sq(U))]:[c(1),sq(b),sq(exp(t))];
 const ds=mode?[scale(-1,g[1]),g[1],g[1],g[1]]:[scale(-1,g[1]),g[0],mul(g[1],g[2]),mul(g[1],g[2])];
 const cov=(i,j)=>i===j?ds[i]:c(0), di=ds.map(inv), mat=f=>I.map(i=>I.map(j=>f(i,j)));
 function pd(i,u){const v=c(0);for(let k of J){if((i===0||(mode&&i===1))&&k%5)v[k-1]=k%5*u[k];if(i===(mode?2:1)&&k>=5)v[k-5]=(k/5|0)*u[k];}return v;}
 const C=I.map(a=>mat((i,j)=>scale(.5,mul(di[a],add(pd(i,cov(a,j)),pd(j,cov(a,i)),scale(-1,pd(a,cov(i,j))))))));
 const ric=mat((i,j)=>sum(a=>add(pd(a,C[a][i][j]),scale(-1,pd(j,C[a][i][a])),sum(k=>add(mul(C[a][a][k],C[k][i][j]),scale(-1,mul(C[a][j][k],C[k][i][a])))))));
 const tr=A=>sum(i=>mul(di[i],A[i][i]));const R=tr(ric);
 const Hess=mat((i,j)=>add(pd(i,pd(j,R)),scale(-1,sum(a=>mul(C[a][i][j],pd(a,R))))));
 const rr=mat((i,j)=>sum(k=>mul(ric[i][k],di[k],ric[k][j])));
 const a=[-8,0,0][mode], q=[8,-.5,.5][mode], r=R[0], box=tr(Hess)[0], m=tr(rr)[0];
 const D=mat((i,j)=>{const g=cov(i,j)[0],y=ric[i][j][0];
   return y-r*g/2+a/6*(2*Hess[i][j][0]-2*g*box+r*r*g/2-2*r*y)+q*(rr[i][j][0]-2*r*y/3+(r*r/4-m/2)*g);});
 console.log(mode,[r,box,D[0][0],D[0][2],D[1][1],D[2][2]].map(x=>x.toFixed(6)).join(' '));
}
for(let i of [0,1,2])run(i);
}
```

Observed:

```text
0 -0.977813 1.595342 0.814970 0.000000 5.699846 -1.587345
1 -12.000000 0.000000 -0.236619 0.000000 0.236619 0.236619
2 5.345072 -13.309856 2.073410 -0.607652 -1.740507 0.311351
```
