# R20 · Independent physical-relevance review 22

<!-- review: physics 236eff816ee2045b507f820b81a071d916f6ad2d6d5eeba4236f14563039acd2 -->

## Abstract and decision

**Agent physics verdict: retain the three local-law counterexamples; hold submission.** I hashed [v11](cauchy-chart-counterexamples.md), 136,609 bytes, to the SHA-256 in the marker. The negative integral is of the Einstein total, not necessarily of matter. The throat has residual WEC for $\alpha<0,r\ge1$, the restricted AdS wave residual NEC but not WEC at $\alpha=0,\beta<0$, and the shifted wave residual WEC for $\alpha\ge0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$. The corresponding Ricci witnesses $16r,3/2,3\beta/(4\alpha+2\beta)$ exceed $9/11$; each geometry separately fails the $10^{-2}$ relative Hessian test. I find no controlled violation of self-consistent achronal ANEC. In particular, a positive assigned matter average on the restored, complete throat is consistent with the negative total and negative scalar vacuum averages. This is not peer review.

- **R20v11P1 — optional physical qualification, §§4.3–4.4; separate from the manuscript.** Even a *global* strict sub-unit test on scalar curvature, Ricci spectrum and principal residual stresses would not test the separately assigned vacuum density. For $r=9,n_0=360000$ the residual satisfies DEC everywhere, passes that size test, yet the scalar vacuum density at the neck is $-28/25$ in Planck units in (17). If importing the proposed global threshold, name the tensors it excludes. Calculation in §§3, 7 below; no correction required to v11's local claim.
- **R20v11P2 — open release objection, §6.** Reconcile the independent correctness calculation on these same bytes. Require independent clean pinned replay, actual dependency and checker provenance, the historical warning resolved, and **a human specialist in quantum field theory on curved spacetime before submission**, specifically on the transported prescription, inverse matter, finite terms and validity regime. Rebind after material changes. No comparator or previous pair clears these gates.

## 1. Evidence and notation

I started with [5](cauchy-chart-counterexamples.review5.md) and [6](cauchy-chart-counterexamples.review6.md), checked intervening requests and the [v4 correction](../../logs/029-draft-and-request-reconciliation.md#L40-L50), then [19](cauchy-chart-counterexamples.review19.md) and [20](cauchy-chart-counterexamples.review20.md). Evidence SHA-256 prefixes: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [20:00 closeout](../../logs/20261231T200004Z.md#cauchy-chart-review) `d1b83140b300`, [21:00](../../logs/20261231T210003Z.md#L183-L207) `093c2ebd2fc5`, [22:00](../../logs/20261231T220003Z.md#L113-L115) `62436fb89234`, [R11 latest](../../logs/20270101T100003Z.md#small-curvature-review) `16fbb71e04f8`. These are records of requests, not validation of their answers.

I fetched the manuscript at the §6 public revisions and compared the public report files 5–20 at [intake](https://github.com/benbromhead/alcubierre_metric/tree/70115021407ca2fe25ea69b602308cf72bdfece2/research/papers) with the local hashes and respective draft bindings. v1 `becb7dc8d90a` is reported/reconstructed, not independently recovered here. v2 `73387c73` → `8d43cbdf2bfc`. Subsequent order (public revision prefix → manuscript / correctness / physics SHA-256 prefixes):

| Version | Revision | Manuscript | Reports |
|---|---|---|---|
| 3 | `a1d557c7` | `31ceb7f62550` | 5/6 `b8c73adef09d` / `5af7e2dc8f4b` |
| 4 | `c1b15f5d` | `94d748ebf8d8` | 7/8 `e1f7b3bd59b4` / `f3619a045167` |
| 5 | `e0714ad1` | `1593bded85df` | 9/10 `515d5da8cfb3` / `428f552d12f6` |
| 6 | `fd14648b` | `5044d0a0b4fa` | 11/12 `b7a3729fd4f1` / `29ce2ad4ca55` |
| 7 | `e640c811` | `e5a502844497` | 13/14 `4dae21ceeea4` / `0ecd9f4ee094` |
| 8 | `09422c6c` | `d6c474055ddc` | 15/16 `d9decd8ae246` / `27f722682c05` |
| 9 | `d7af7017` | `20f98017e605` | 17/18 `c66c96822437` / `d9a370ea7731` |
| 10 | `259d9117` | `1569533a7ea2` | 19/20 `4b5c60ee3d6a` / `9fcfe96b3a64` |

The read-only original and intake `70115021407ca2fe25ea69b602308cf72bdfece2` both give **v10** `1569533a7ea266130f808df1674cb2448b0904acca76671ea6ceb50a1e96c1cd`. **v11 is local only.** No report transferred to it. Equation numbers and references 1–13 follow v11.

| Symbol | Meaning here |
|---|---|
| $G,Q,D$ | Einstein total, local correction, residual $G-Q$ |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | (17) scalar field, finite term on the right, residual plus scalar field |
| $Q_q,Q_{{\rm fin},q},\mathcal M_q,q$ | (20) assigned field, compensator, sum, and $a_q/A$ |
| $A,r,b,\mu,w,Z,S$ | Throat $-\alpha,\beta/A$, slice radius, inverse width, $\log\cosh(\mu x),3/2+w,e^{-2w}$ |
| $E,p,\widehat E,\widehat p$ | Residual density and normal pressure in curvature units, then divided by $AS/b^4$ |
| $f,F,f_{\rm shift},f_q$ | Scalar, restricted Schouten, scalar-subtracted and general subtracted coefficients |
| $U,h,s,\xi,\chi$ | Inverse wave conformal factor, pulse, changing null coordinate, transverse coordinate and shifted argument |
| $b_D,Z_D,y_D,z_h,J_D$ | $\kappa^2,U^2,Z_D/b_D,y_D-1,\tanh\chi\,h''$ on (12) |
| $n_0,n_D,n_1,\ell_P,\alpha_0$ | Real conformal scalar, Dirac and vector counts, Planck length, finite half-action coupling |
| $M_c,B_c,C_c$ | R22 mass, box and Euler moments per active visit, not throat moments |

## 2. What the field equation measures

With $(-+++)$ and (1), the two traces are $-6\Box R$ and $R^2/3-\mathrm{tr}[(g^{-1}\mathrm{Ric})^2]=E_4/2$ in conformal flatness. Thus $\mathrm{tr}Q=\alpha\Box R-\beta E_4/2$. Set $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$; divide curvature stress by $8\pi G_N$ for physical stress. From [1,4,5,13] in the specific conventions below,
$$
 (a_q,\beta)=\frac{\ell_P^2}{360\pi}(n_0+6n_D+v_1n_1,\ n_0+11n_D+62n_1),\quad
 \alpha=a_q-48\pi\ell_P^2\alpha_0,
$$
where $v_1=12$ or $-18$. The $+\alpha_0R^2/2$ term in the Lorentzian gravitational action contributes $+8\pi G_N\alpha_0 H^{(1)}$ on the right. Increasing $\alpha_0$ by $n_1/(576\pi^2)$ **emulates** $12\to-18$ or **compensates** the reverse change. Neither changes the Euler weight. A trace match alone never selects a state.

On the full throat the spacelike exterior of the Minkowski cone is causally convex: a future curve cannot leave the future cone or enter the past cone from outside it. The planar cut $X^0+X^3>0$ is preserved to the future. Restrict the flat vacuum first and transport with $\Omega=b e^{-\zeta}$, not the time-reversing planar parametrization. On (12) use the full conformal image and restrict by monotone cap clearances. Compact tests extend by zero; causal convexity preserves the Green support property. Two factors of $\Omega^{-1}$ on the two-point kernel correspond to $\Omega^3$ on each test with the changed volume. [9] then supports positivity-preserving conformal transport of the commutator and Hadamard singularity, not a stress prescription. With zero flat stress, the **unprojected** [4] transformation gives (17) for the same finite choices locally: a cutoff on $\log\Omega$ preserves both local jets and the transported kernel near the point. This is a credible conditional realization for free conformal scalars. It does not require analyticity at a join or imply a Maxwell state, transport on arbitrary cuts, or semiclassical control.

The inverse **classical** source is different. On (2), $\psi'=\sqrt{E+p}$ fixes the gradient up to sign; conservation gives its field equation. The endpoint gap is of order $e^{-w}/\sqrt w$, while the normalized second derivative of the potential approaches one as $1-2/w+O(w^{-2})$. Hence a quadratic attachment is $C^2$ but cannot be $C^3$. On (12) the spacelike gradient squared is $Z_DN_D$; subtracting half this from $\rho_D$ gives a potential with tail $-\psi^4/[16(\beta-3\alpha)]$ on the **whole** field range. With $\Phi=\psi/\sqrt{8\pi G_N}$ the physical quartic is $-\pi G_N/[2(\beta-3\alpha)]$, respectively $-180\pi^2/n_0,-720\pi^2/n_0$ at the two scalar tunings. No stable theory is thereby selected. On (10), vanishing tangential null squares force a single canonical gradient to be normal near the static join. The flat region gives constant data at a critical potential value. Regular ODE uniqueness forbids the adjacent nonzero normal stress difference for a smooth one-field potential. Other matter remains open. No listed nonnegative counts give this negative $\beta$.

### Global tests

In order NEC/WEC/DEC/SEC, 1 means everywhere, 0 means at least one failure, ? no identified split. Entries for (17) are conditional tensors, not universal quantum inequalities.

| Domain | $G$ | $Q$ | $D$ | $Q_{\rm vac}$ | $Q_{\rm grav}$ | $\mathcal M$ |
|---|---|---|---|---|---|---|
| Throat, planar or restored | 0000 | 0000 | 11[$r\ge r_*$]0 | 0000 | 0000 | 1000 |
| AdS lens or §3.2 NEC enlargement | 0000 | 0000 | 1000 | ???? | ???? | ???? |
| Full AdS profile | 0000 | 0000 | 0000 | ???? | ???? | ???? |
| Shifted lens or full | 0000 | 0000 | 1100 | 0000 | 0000 | 0000 |

A negative null direction excludes all four, SEC by a timelike limit. In the charts $Q_{kk}\le G_{kk}<0$ somewhere. With pressures $(p,-E,-E)$ under WEC, DEC and SEC require $p\le E$ and $p\ge E$ respectively. At $r=2$ the neck passes DEC but $w=1/2$ gives $-12+2/e<0$ in the normalized difference. In §4.1 the signs of the Taylor coefficients make $A_*/w^2$ strictly increasing; the unique maximizing radius and inclusive $8.450481829<r_*<8.450481834$ use the stated series remainder, not a grid. The cubic density tail beats the quadratic pressure. For a separate traceless load $C_c$ with pressure $p_c/b^4$ the tests are 1101 for $p_c>0$, 0000 for $p_c<0$, 1111 for zero. Then $D-C_c$ is 0000 for positive load; negative load gives 110 plus SEC iff $2|p_c|/3\ge\sup b^4(E-p)$. This is conservation freedom, not state existence.

On (10) the left-hand density is $-3/(2L^2)$ and $N_\xi>2p_\xi$ near the static flat join defeats SEC. On (12) the transverse pressure less density is negative at $\chi=0$ and positive in the tail. The raised $\ell^2$ squares to $Z_D$ times itself and annihilates the nilpotent raised $ds^2$. The $H^{(1)}$ dust coefficient is $-24Z_DJ_D-4RJ_D=-48b_DJ_D$, so $D$ has coefficient $2J_D[1-(4\alpha+2\beta)b_D]=0$ whereas $\mathcal M$ retains $12\beta b_DJ_D$. Equation (15) allows zero density at the endpoint. At fixed $ds(n)=1$ a free transverse slope tests the two nonmetric terms independently; boosts in the orthogonal three-plane remove the dust in the limit. This recovers the tests in (17a), including failure of $Q_{\rm grav}$ everywhere and common SEC for the other five somewhere iff $\alpha/\beta\ge(\sqrt{249}-7)/50$. The zero tensor passes DEC.

**Averages.** The normal-minus-slice Ricci difference is $-2Y$, that of $H^{(3)}$ is $-4XY$ and that of $H^{(1)}$ is $2(R''-KR')+4RY$. Thus the density is minus the slice entry. Adding (4) at formal $r=0$ gives linear coefficients $924+662=1586,-672-1152=-1824$ in (19); reject the earlier 1509 and −1728. The exponential-series quadratic has negative discriminant, giving $N_{\rm th}>0$. Thus (17)'s sum is NEC-positive on crossings even though its neck density is negative. Integrating away the affine Hessian uses vanishing endpoint derivative. Replacing $(Z+1)/Z^5$ by its value at 2 increases the signed integrand on both sides, and $2w\le\sinh^2 u_T$ gives the negative vacuum bound $-\beta\mu^4/8$. At $r=31/9$ the two vector rows have $D$ 1100, assigned fields 0000, finite terms 1111 then 0000, sums 0000 then 1000. The second field is a $6/31,25/31$ mixture of negative-integral constituents but has a positive normalized $16w^3/3$ tail. Only the sum switches its integral sign. Unshifted $+12$ vectors at $\beta/\alpha=31/6$ on (12) instead have zero finite term 1111, field and sum 0000. Actual unspecified field signs are unknown.

On (12), $h''=0$ but $h'\ne0$ at $s=3^{-1/4}$. At the center for $\xi>-1/e$, or the positive edge otherwise, $J_D$ dominates negatively; $h'^2/h''\to0$ at the edge. This tests the actual tilted tangent in (17b), not just an available null direction. Do not extend the positive test to $Q$ at $\alpha=0,\xi=-h(3^{-1/4})$. Integrating $2RU U_{ss}$ by parts gives $(36Z_D-24b_D)U_s^2$ under the integral; subtracting $D$ from (18) leaves the vacuum polynomial $2z_h^2-2z_h-1$. The variance argument minimizes the lower-weight squared deviation **before** dividing by the upper mass; $12(1+\vartheta_c)m_1>2\vartheta_c$ follows from $1/160,7/200$. One critical offset need not mean one line. At $\beta=4\alpha>0$ the band $15/16\le-\xi\le19/20$ gives negative vacuum and positive sum. Dividing by positive $f_{\rm shift}$ subtracts the integrated square of its logarithmic derivative from the negative total; this is not affine renormalization.

## 3. Regime and the separate proposed R20v11E1 (A07i.3w–x)

Throat $\min f=-23/9$, $\min F=1-64(r+1/2)/9$, $\min f_{\rm shift}=1-32(1+r)/9$; each changes sign. At the vector switch $\min f_q$ changes from one to $1-160/27$. The proper width is $\sqrt{A/8}$ and neck costs are $|\alpha R|=32/3$, $|\beta R^x{}_x|=16r$, $\beta|R''/R|=32r/3$. Scalar-only tuning $\alpha_0=n_0(1+1/r)/(17280\pi^2)$ yields $b(0)^2/\ell_P^2=n_0/(1280\pi r)$, squared width $n_0/(2880\pi r)$ in Planck units. For pure vectors $A=n_1\ell_P^2/(20\pi)$, both neck curvature tests pass strictly iff $n_1>320\pi$; neither relative cost shrinks.

On the AdS lens $f=1,\min F=0$, $L^2=-2\beta$, $|R|\ell_P^2=6\ell_P^2/|\beta|$. The spectral cost $3/2$ misses the unbounded $2Uh''$ frame term and center rate $6U^2-2U/e$. A uniform relative transverse Hessian bound across the finite static join would propagate zero scalar and zero derivative backwards from the flat side; in fact the ratio grows as $(\xi_*-\xi)^{-4}$. On (12) $\min f=\min F_\ell=1-2\alpha b_D$, $\min F_s=2\alpha b_D$; subtracting the repeated eigenvalue leaves rank two when $J_D\ne0$, not a single Schouten factor. The scalar tuning is $(1-\alpha/\beta)n_0/(17280\pi^2)$; central $R\ell_P^2=1080\pi/n_0,720\pi/n_0$ at $\alpha=0,\beta=4\alpha>0$ respectively. No finite list controls both ends, where $f_{\rm shift}\to-\infty$.

**v10M2/E1 checked.** Applying $U^2(\partial_\xi^2-2\tanh\chi\,\partial_\xi)$ to $R$ gives $-12b_D Z_D$. At nonzeros the largest absolute diagonal Hessian cost in **any** orthonormal frame is at least $\beta b_D y_D/(2|2-y_D|)>3/20$ by the trace. At $y_D=2$ the trace is $-24b_D^2$, so the zero rule fails too. **v10E3** separately: remove the time component of $d\chi/U$ by subtracting a multiple of $ds/U$. The result is spatial unit, orthogonal to the null covector, with Hessian contraction $-12Z_D^2(1+2\tanh^2\chi)$. Spatial component maximum costs at least a third of its magnitude, giving relative lower bound $2\beta b_D/3\ge10/(32+2\sqrt{61})$ away from zeros. Equality is attainable at $y_D=1$ with equal spatial components and the coefficient endpoint. The weaker v11 trace estimate suffices. None of the examples passes the simultaneous test; no derivative-only universal exclusion follows.

**R20v11E1 — independently supported, not in v11 or Lean.** On the uncapped throat $p'=-3K(E+p)<0$ for $x>0$. For density at $r=1$, multiply the proposed bound $E(w)\le E(0)$ by the positive scaling in (4). It is equivalent to
$$
 75e^{2w}(1+2w/3)^4-16P(w)\ \ge\ 16e^{-2w}B(w).
$$
The left has coefficients $196,19,318,7784/9$ through degree three, positive thereafter. The right is at most 196 since $B$ decreases from $49/4$. Strict for $w>0$. The increment proportional to $r-1$ in **unscaled** density is proportional to $e^{-4w}(7+4w)/Z^4$, strictly decreasing. Both principal magnitudes therefore peak only at the neck, not necessarily their hatted values. The spectral maximum is $3\mu^2 S/Z$ since $|2-Z|\le Z$; $|R|=6\mu^2 S(Z-1)/Z^2$ also decreases. In scalar Planck units the two curvature maxima are $3840\pi r/n_0,5760\pi r/n_0$. The stress scale is $5120r/(9n_0)$ multiplying $(7r-37/16,3r+93/32)$. Below the density-pressure crossover $167/128$ the larger pressure still lies below the Ricci cost. Thus strict sub-unit scalar, Ricci spectrum and principal residual stresses everywhere are equivalent to
$$
 n_0>\max\{5760\pi r,\ (5120r/9)(7r-37/16)\},
 \qquad r_{\rm cross}=(81\pi/8+37/16)/7.
$$
At $r=j^2,n_0=j^3$ the curvatures decay but the stresses grow linearly with $j$ even in the DEC regime. Conversely P1's $r=9,n_0=360000$ passes the displayed test but $\widehat E[Q_{\rm vac}]=-35r/4$ at the neck, giving $-28/25$ there after conversion. More generally $n_0=4500r^2$ for integer $r\ge9$ makes the curvature maxima tend to zero, keeps both principal residual stresses below one, and keeps this assigned vacuum magnitude at $448/405>1$. This is not a species cutoff, a bound for boosted observers or derivatives, a claim about the cap, or instability within one fixed theory.

## 4. Causal attacks and applications

- **Throat.** $d\lambda=b^2d\zeta=b\,dx$ on the normalized crossing. Nonzero planar momentum bounds the past product length, hence $\zeta,b$ and physical length. Zero planar momentum leaves both crossing orientations. Restoring the entire de Sitter hyperboloid keeps the chosen line achronal; all null images are straight portions in the exterior. Zero-normal lines have zero contractions. The radius floor bounds normal velocity and accumulated fiber parameter on finite intervals of **any** causal type. Compact angular sections and the speed bounds give global hyperbolicity. Thus [12, Theorem 1] applies on $\mathbb R^2\times S^2$, not in the planar patch. The future-cone lift to the connected orientation cover still omits both lifts of every missing point. Smooth embedding with strict open image, not a proper map.
- **Lenses.** Monotone cap differences, the clock ratio and transverse variation at most $\sqrt{2\Delta s\Delta v}$ force interior endpoints at bounded chart time. A vertical ray exits at finite affine cost. Bounded $v$, the positive $U$ floor and opposite cap limits give exactly the complete sheet $v=0,\xi<\log2$; strict timelike increase of $v$ preserves achronality even on the full profile. No timelike path spans both infinite proper tails in the lens. The full domains also allow $y$ slopes. Incident normalization divides (9) once by $U_{\rm in}(1+m_y^2)/2$; returning frequency of a field of observers is not a measurement by one observer.
- **AdS.** The derivative of the mixed polynomial on its nilpotent block gives (11)'s $-4\beta h''B_0''$. The forbidden interior is $|s|<3^{-1/4},\xi>\log2$. Crossing an artificial cap need not enter it; the proposed larger NEC region loses compact diamonds. The full smooth profile loses NEC, retains achronality but has a finite-affine negative end with a local AdS horizon continuation, not a globally verified completion. For $s\ge2,\xi=s,v=s/2$ one has $U=1$: future completeness is insufficient. The open $s>1$ cut is globally hyperbolic and NEC but admits no two-sided complete changing-$s$ line. **v10M1/P1 fixed.**
- **Shift.** Full Minkowski causal structure preserves WEC and global hyperbolicity. Nonconstant $\xi$ null images have finite-affine ends with $R\to-\infty$. In a connected $C^2$ extension, four independent short signed null steps have invertible endpoint derivative at zero; an exiting broken chain contradicts this curvature behavior. Static timelike escape costs asymptotically $4e^{-2\xi}d\xi/(\mathcal E_g\kappa^2)$, so [12, Theorem 1] cannot be invoked. **v10E2** remains separate. [12, Theorem 2] supplies a boundary-ending timelike geodesic, not endpoints for all incomplete geodesics. In the journal argument the nonzero conserved $U^{-2}\dot s$ and bounded $\xi_{ss}$ force a static tail. Translation transport acts in the order return times outbound, leaving a nonzero limiting null rotation. The stopped-prefix frame bound converts $O(R_L^{-2})$ integrated tangent components into the same coordinate-length order at loop level $U=R_L$; bounded connection and bounded base conjugation would force identity for a locally Lipschitz target. This supports the separate argument under smooth embedding, not continuous inextendibility; see [14].
- **Cuts.** For internally linked endpoints the interpolation stays causal by convexity of the flat speed ball; compactness of one intrinsic diamond closes the allowed interpolation parameters. A short null step then buys static intervals of half-width $\sqrt{a_w\varepsilon_w}$ at both ends after removing the $y$ slope. They force the static transition or both divergent ends, not high curvature along every selected line. In the AdS case spare $v$ on a timelike connection buys an $O(1/a_w)$ detour to the forbidden region. Hence the union is achronal and nearby lines lie in a common null plane, not necessarily a single global plane. Removing the causal shadows attains the connected central width $3^{1/4}\log^2 2$, a coordinate interval only. No recut retaining that kind of line gives WEC on (10).

**Companions.** I opened the [pinned v8-era sources](https://github.com/benbromhead/alcubierre_metric/tree/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers) and [later revisions](https://github.com/benbromhead/alcubierre_metric/tree/30e801a931a2c962c4bb5ad8d4ccc3c8819a7b0a/research/papers), not just the comparison table.

- R11 `9cdd61fdbdec` §§7.2–5, especially lines 509–520, 564–583, 647–671, 751–795; [v9](small-curvature.md#L603-L605) `e855eae7b7bf`. The exponential pulse's flat tails allow $\xi$ tilts, at most one complete direction per event on globally hyperbolic NEC cuts by the forbidden surface and linked diamonds. At 2.34 the .12 tilt changes central $v$ by $-.2808$; it is not the fixed-event comparison. The rounded 1.951676 width, absolute causal transport with bounded initial boost and relative transverse limit one do not transfer. At $31/6-10^{-4}$ and .0008 the compensated switch removes the sum sign split, unlike (20); no field sign switch or mirror inference. Analytic DEC there is not the NEC root.
- R19 `e5e22e0da114` lines 99–114, 154–173, 950–955; [v9](frw-classification.md#L154-L177) `fa63a0578c0a`, also 1023–1046. Part I assumes both signs only at positive $Y_F$. Flat II requires **global** residual NEC and $\beta+9\alpha\le0$ for monotonicity of `Om`, not `Qf`; $H=-\tau_F^3$ gives $N_0(0)=-12$ at $(1,-9)$. The separate splitting comparison needs full Euclidean slices, whole proper-time axis, $\beta=0$, global $f>0$ and residual NEC, one nonzero two-sided complete null geodesic. The common affine primitive gives all-null completeness; straight minimizing projections supply a line. The reciprocal blowup follows from $3(\Theta^2/2+v_f^2)-(\Theta+v_f)^2=(\Theta-2v_f)^2/2$, not weighted completeness from positivity.
- [Flat](flat-frw-rigidity.md#L101-L111) `ee15213f6569` needs the stated complete line, global NEC and either the common ceiling or nonnegative $\beta$ and positive $F_{\rm flat}$, not just $f$. [Closed](closed-frw-rigidity.md#L52-L66) `1e3794dc8745` needs the strict calibrated strip and both endpoint limits. [A03](positive-coupling.md#L171-L177) `171bab2beec6` has positive factors, not positive $\alpha$; [A04](open-vacuum-bounce.md#L87-L109) `a874912c093a` chooses $\Lambda=-3\beta/\alpha^2$. [A01](anomaly-classification.md#L5-L11) `260521d8424e` drops the chart Cauchy requirement. G3 is open FRW.
- R22 v7 `44d653667550` lines 82–111, 213–306, 656–658; [v8](null-complete-bag.md#L300-L317) `02d83a59b4b7`, also 477–479. **Not an extension.** The simple normal and intrinsic leaf curvature identify a stationary radius; its squared radius times scalar is $-2409/800$ there versus $-3$ here. On each active visit $C_c>B_c>M_c>0$ (positive core versus controlled tail in §5.1), giving total $-M_c$, field $qB_c-rC_c$, residual $B_c-M_c+rC_c$ and sum $(1+q)B_c-M_c$. Sum both visits. For $0\le q\le r$ signs are −, −, +, +; $q=-1$ is outside and makes the sum equal to the total. Constant-invariant lines give zero. No DEC transfer at 8.5. R24 `5d399b55bdae` lines 529–603, 977–979 and `874b93c3015d` lines 1035–1041 preserve the integral distinction. I did not rerun cap subdivisions or certify journal threshold searches.
- R23 `dc0da7d800c5` lines 390–414: the other product has no positive inverse-factor floor. The axis gives separate reciprocal-square divergences and $-2C_P^2/3$. The shifted Schouten polynomial has trace $3-8e_2$; the vertex argument needs the bounded scale times boost and positive reflected correction linear in distance versus quadratic Schur loss. Its analytical row is $G,Q$ 0000 and residual 1101 with midpoint amplitude above 11. [11] supplies smooth temporal splitting, not the spatial topology. I have not independently enclosed all uniform vertex remainders; that bridge remains analytic, not a four-dimensional WEC certificate.

## 5. Primary comparisons

I checked the texts at these locations. No priority inference.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=9), pp. 5, 7, 9–11 (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): same slicing, conservation and quadratic pressure. The horizon argument eliminates $p_c/b^4$ where the radius vanishes, not here. The cutoff discussion neglects the anomaly for negative state constant. Majorana counts double Dirac counts; −18 in (3.8), not (3.9).
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), p. 3 (5): static spherical areal coordinate, not a de Sitter slice radius.
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16)–(20): the translation gives their profile $-2C_0''Y_0$, not their nonminimal scalar dynamics.
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 7–8 (28)–(35), (37)–(38), p. 10 §V: mixed weight −4, $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$. Use (28) before omitting Hessians. Their localized example is perturbative; neither example imposes backreaction.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5a–c), (2.7)–(2.15): flat RW conformal vacuum, $3H^4=-H^{(3)}_{tt}$ here. Their (2.15) combines the field coefficient with $\alpha_0$, not our namesake parameters. The massive (2.4) is not this identification.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 (1), Condition 1 and discussion: printed strict positivity versus formal nonnegativity; full ordinary plus induced stress, self-consistent and well below Planck curvature. Neither a residual sign nor tuning an allocation proves this antecedent.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), pp. 9–11 after (2.9), (2.10)–(2.13): iterative substitution and branch selection even after reduction. Shrinking these coefficients at fixed ratios drives characteristic curvature up, not toward a regular fixed-background perturbation.
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), pp. 29–31 §VII (VII.2)–(VII.7): reverse signature, note $\bar T=\bar R\bar g/2-\overline{\rm Ric}$. In v11 signs $b_H^2=x^2+a_H^2$ gives $Y=-2X=2a_H^2/b_H^4$, $R=0$ and $D_{kk}=(1+2\beta X)G_{kk}<0$ sufficiently far out. Same topology, not residual WEC.
9. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=6), pp. 3–4 Definitions 1.1–1.2, CLoc; pp. 6–9 (1)–(3), Lemmas 2.1–2.4: $-\Box+R/6$, weights one and three, oriented conformal embeddings. I use explicit causal convexity for restriction.
10. [Chamblin–Gibbons v3](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2 (2.1)–(2.4), (3.1)–(3.2): with $v_{\rm CG}=2V_w$ their homogeneous operator on $2\chi h''$ gives $-4Z_DJ_D$, not zero generally. The mechanism here is extra local stress, not new coordinates.
11. [Bernal–Sánchez v3](https://arxiv.org/pdf/gr-qc/0401112#page=2), p. 2 Theorem 1.1: globally hyperbolic spacetime, smooth product with a spacelike Cauchy surface.
12. [Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4#page=1), pp. 1–2 Theorems 1–2, pp. 4, 8 conventions: smooth time-oriented source, global hyperbolicity and timelike completeness for Theorem 1; smooth isometric embedding, same dimension, time-orientable continuous target.
13. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–8 (2.3)–(2.11) and next paragraph: Dirac counts, −18 versus +12, fixed Euler coefficient; they explicitly choose matter for the finite action. Do not import their Euclidean normalization or state.
14. [Sbierski](https://arxiv.org/pdf/2007.12049#page=10), pp. 10–11 Proposition 2.11 and Lemma 2.13: boundary geodesic under the indicated future chart conditions and a bounded transport estimate for a $C^1$ metric with component and derivative bounds. The stopped-loop convergence argument uses the smooth image and bounded inverse separately.

**Unchecked:** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [Anderson II](https://doi.org/10.1103/PhysRevD.29.615) (APS PDFs returned 401) and [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) (metadata only). No historical conclusion from abstracts or corrections.

## 6. Formal evidence and request ledger

At [public intake](https://github.com/benbromhead/alcubierre_metric/tree/70115021407ca2fe25ea69b602308cf72bdfece2/research/proofs) I matched raw inputs to SHA256SUMS and receipt metadata and checked length-prefixed blob hashes against the public tree. Named read-only status pages, removing line labels and restoring final LF, gave intact challenges and matching Challenge/Main hashes. Recorded plain/paranoid results accepted, exit 0. Times UTC on 2026-12-12, truncated; times are internal records, not signed attestations.

| Project; Challenge/Main root lines | SHA-256 prefixes | Creation → proved attempt → plain/paranoid finish |
|---|---|---|
| [wedge](../proofs/anec-m2gh-wedge/) 270/2451 | `2387a736db02` / `4e6f1ddd360e` | 07:35:28 → 198 07:36:07 → 164 07:37:48 / 184 09:33:59 |
| [corner](../proofs/anec-corner-nec-gh/) 269/3918 | `14219635c5a5` / `9a5b4b525536` | 07:44:59 → 200 07:46:00 → 166 07:48:20 / 185 09:38:15 |
| [G3](../proofs/anec-m2gh-wec-gap/) 272/2078 | `ce41afa25f19` / `ca9d8488a2b1` | 08:19:15 → 201 08:19:46 → 170 08:21:20 / 171 08:27:17 |
| [shift](../proofs/anec-m2gh-dswave/) 273/4446 | `085230d891ef` / `cf13a5464fc9` | 08:36:30 → 207 08:37:44 → 176 08:39:33 / 186 09:43:14 |

Challenge 1–221 identical: curvature and (1) at 19–64, all-real affine nonzero null line, AC future timelike exclusion and integral at 103–134, smooth Lorentzian metric with timelike clock differential, smooth symmetric conserved stress and componentwise equation, integrable **total** at 158–191, all-direction residual NEC and one smooth conformal map without surjectivity at 199–221. WEC includes null at 225–237; both bounded-time endpoint tests for locally AC causal curves with positive clock speed a.e. at 247–265 (corner 242–260). Wedge Main 1149/1387/1724/2352 swaps roles, density `pO` at negated coefficients. Corner 2357/2848/3352/3714/3771/3833 uses the pullback, overlap term and NEC only. G3 2078–93 includes $\beta=0$ with zero first endpoint but excludes $\beta=-\alpha$. Wedge/G3 state WEC negations only. Shift 3618/3852–62/4317/4446–87 uses `LD` multiplying Minkowski metric and the same axis for both negations at the inclusive bound. No complete-spacetime, sheet, matter, cutoff or stability clause.

Each comparator targets one named theorem, `Challenge` versus `Main`, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext`. Plain reports nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. Lean `v4.35.0`, Mathlib input `v4.35.0`; resolved revision, Lake pin and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; all eight transitive pins agree with [upstream](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json). [Backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) already has the inputs; [update](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs) changes the three non-Friedmann receipts, not G3. Core trees match at `7e939fc1`, `ac594619`, `09422c6c` and intake. Public availability is **not replay**. Pre-backfill drafts and attempts remain internal-only where recorded, otherwise unavailable and not replayable. [Historical manifest warning](../proofs.md), actual package contents, caches and checker binaries remain open.

I also checked the named inputs and records for `anec-corner-{cert,plane,sym,interface}` 352/355, 234/248, 250/257, 266/267; `anec-wgh-full` 139/140; `anec-wedge-bag` 188/190. Cert Challenge 31–57 states scalar inequalities, integral and whole-interval nonintegrability, not separate end tests or spacetime WEC. The three other corner roots concern algebra/one-variable or conditional interface tests. R11 uses `A_small` and `A_gh` with NEC, R22 `A_complete` for every nonzero null datum, not this chart hypothesis. I inspected §6.1's Laurent metric reduction, including $12q$ clearing local to that code, mixed square before projection, divergence and joins ($d[2U^2(1-\tanh^2\chi)]=0$ on the shift). It supplies reproducible tensor work; I did not execute supplied scripts or run proof jobs. Symbolic work is not a Lean certificate.

**Dispositions on this digest only** (R20 prefix implicit for historical manuscript IDs):

| Requests | Disposition |
|---|---|
| v10M1/P1, v10P2 | Fixed §§2, 3.4, 5: two-sided line, one-sided countertest and embedding convention, §4 above. |
| v10M2/E1, v10P3 | Incorporated correctly §§4.2–3; independent trace and stress checks above. v10E2/E3 separate, not needed or promoted. v11E1 separate, §3. |
| v9M2, v9P1/P2, v9E2, v8P1 | Pass §§3.4, 4.3–4: timelike escape, neck versus integrals, positive tail and finite assignment. |
| v9M3/E1/E3/E4, R22v6E3/v7E1, R24v7E3/E6 | Keep separate. Contact radius versus two leaves, field ratio $q/r$ versus sum ratio $q$, zero compensator 1111, floor versus integral. No transfer of cap thresholds or Jacobi collapse to continuous inextendibility. Precise separate searches not certified here. |
| M2/P4, v2M2/P2, v3M2/P3, v5M1, v8E3, S08e/S10e | Local pass: one key, scoped numerical abstract, numbered sources. Distinct planar and wave coordinates, $\tau_F,\xi_{\rm int}$; null generator need not have null coordinate differential. Not a series-wide rendering sign-off. |
| M3/P3, v3M1, v4M3/M3a, v5M2, R2/R3, S10b/10.1/10.6 | Pass for these witnesses only: scales, minima, relative versus absolute tests and zeros, §3. |
| M4/P5, v4P3/P3a/P3b, v6P1, v7M2, v8E4, C13.1–2, R4/R11b, S02a, R24v6E6 | Pass §§2–3.5 as fixed-profile claims. R6/R16c/S01b: not the spatial hemisphere question. |
| P2/E1, v2M1/P1/P2.1, v3P1/P2, v5P1, R5/R11a, S02b/S03c–d/S10d/10.7 | Pass for the conditional dictionary, residual and inverse-source limits; no Maxwell identification or general exclusion. |
| v3M3, v4P2b, v5P2/P2.1 | Pass §§4.1, 4.4: inclusive DEC, corrected polynomial, negative vacuum and independent traceless mode. |
| v4M3b/P2/P2a, v6M2, v7M2/P1/P2/E2, C13.3–4, v8E1/E2, R24v6E5 | Pass (17a)–(20), clock and weighted distinction. v7E3 shooting and stronger zero counts not imported or independently enclosed. |
| M1/P1, v3P3, v4M1, v8P2, R14a–c, R19a/a.1/b, S08a–d | Restricted comparisons pass §5; preserve full hypotheses in §4 above. No sharp universal ceiling inferred. |
| v4P1, v7E1, v8E5, R7/R9, S02c/d/d.1, A02-N1, S10a/c/10.2/10.3/10.8/10.10 | Distinct spacelike and null mechanisms justify companion evidence within R24, not an independent priority claim. Product bridge qualified above. Keep FRW synthesis and stationary P05 separate; no propulsion or pipeline inference. |
| R22v4M1/P1, R22v5M1, R24v5P3/E6 | Cap geometry and signed matter comparison distinct, §4 above. No completeness transfer. |
| R1/R11c, v3M4, v4M2/P4, v5P3, v6M1/P2, v7M1/P3, v8M1/P3, v9M1/P3, v10M3/P4, R8, S10.4/10.5, S12a–c | Partial/open per v11P2. Inputs and local reduction present; no independent replay, full prehistory or human approval. |
| S11a/a.1, S10.9, S11b/b.1/b.2/b.2a–f/b.3/b.4 | Partial/open. No early-source, full homogeneous branch, radiation, nonunit-lapse, Jordan focusing or stability sign-off. R10, R12–13, R15–18, R19c–f, S01a/c/d, S03a/b/e, S04a–d, S05a–d and other sibling-specific items retain their own records. |

## 7. Independent runnable calculation

Run `python3 -` with the following block on stdin (standard library, exact rationals). I ran it in isolated Python. For (2) set $\mu=1$, so $A=8$; at the neck the first four radius derivatives are $0,1,0,-2$. From $R=6(1-b'^2)/b^2-6b''/b$ obtain the normal Hessian entry `j[0]`; the slice entries vanish. Construct (1), (20) in mixed normal-first order. Each triple is normalized density, pressure, null difference for $G,D,Q_q,Q_{{\rm fin},q},\mathcal M_q$ in that order. The last case is (17), $n_0=360000$ for conversion; the polynomial coefficients check §3's analytic envelope. Neck calculations alone are not crossing integrals or global bounds.

```python
from fractions import Fraction as F
from math import comb, factorial
# mu=1, normal then three slice entries; neck b'=b'''=0, b''=1, b''''=-2
b=F(3,2); A=F(8)
ric=[-3/b]+[2/b**2-1/b]*3
R=sum(ric); j=[12/b-6/b**2-12/b**3]+[F(0)]*3
G=[v-R/2 for v in ric]
h1=[2*(h-sum(j))+R**2/2-2*R*v for v,h in zip(ric,j)]
h3=[v*v-2*R*v/3+R**2/4-sum(t*t for t in ric)/2 for v in ric]
def stress(x):
    p,e=x[0]*b**4/A,-x[1]*b**4/A
    return e,p,e+p
def calc(r,q):
    field=[-A*(q*h/6+r*k) for h,k in zip(h1,h3)]
    grav=[A*(q+1)*h/6 for h in h1]
    M=[v-g for v,g in zip(G,grav)]
    D=[v-f for v,f in zip(M,field)]
    return [stress(x) for x in (G,D,field,grav,M)]
print('R,Rxx,Hess xx:',R,ric[0],j[0])
for r,q in [(F(31,9),-1),(F(31,9),F(2,3)),(F(9),9)]:
    rows=calc(r,q)
    print(r,q,' '.join(','.join(map(str,row)) for row in rows))
print('Planck densities:',*[F(5120*9,9*360000)*v[0] for v in rows])
for i,p in enumerate([-121,331,432,124]):
    print(i,sum(75*comb(4,k)*F(2,3)**k*F(2**(i-k),factorial(i-k)) for k in range(i+1))-p)
```

Observed:

```text
R,Rxx,Hess xx: -4/3 -2 16/9
31/9 -1 -9/16,-27/32,-45/32 3139/144,1271/96,10091/288 -805/36,-169/12,-328/9 0,0,0 -9/16,-27/32,-45/32
31/9 2/3 -9/16,-27/32,-45/32 3139/144,1271/96,10091/288 -455/18,-47/6,-298/9 35/12,-25/4,-10/3 -167/48,173/32,185/96
9 9 -9/16,-27/32,-45/32 971/16,957/32,2899/32 -315/4,27/4,-72 35/2,-75/2,-20 -289/16,1173/32,595/32
Planck densities: -1/125 971/1125 -28/25 56/225 -289/1125
0 196
1 19
2 318
3 7784/9
```
