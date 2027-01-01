# R24 v9 · Independent physics review 16

<!-- review: physics 874b93c3015d0fb91a7c6025b6142089c34cce49726b79bfd82dfa50d4699293 -->

## Abstract and verdict

**Conditional pass for the unreduced local equation; minor revision and HOLD submission.** This is an AI agent review, not peer review. I computed the SHA-256 above from [revision 9](non-frw-anec-counterexamples.md), 269759 bytes. I found no physical contradiction in the six claims **about the Einstein tensor**. I do not endorse a self-consistent quantum-gravity counterexample. At $c=0.01$ the scalar lens ($r=q=1$) can have both a positive net factor (infimum $299/300$) and a positive finite-action factor (infimum $149/150$), and still give negative averages of both the total and the assigned sum. It uses the unreduced mode at length $\sqrt A$, a coordinate gap about $0.0112$ and completeness of a sheet, not of the chart. None of the six passes the simultaneous $c=\delta_{\rm rel}=0.01$ test. The all-null bag instead pays $(803/75,801r/50)$ in curvature amplitude and has a negative minimum null multiplier. At fixed net law a change of allocation can reverse the **sum** without reversing the effective total or field integral. My independent interval calculation below covers the actual switch and both adjacent layers; it is not a Lean certificate. The separate journal result in §7 is **not draft content**.

| Symbol | Meaning in this report |
|---|---|
| $G,G_{\rm N},\ell_P$ | Einstein tensor, Newton constant, Planck length ($\ell_P^2=G_{\rm N}$ in natural units) |
| $Q,D,Q_q,Q_{\rm grav},\mathcal T$ | net correction; residual $G-Q$; assigned field; finite gravitational term on the right; $D+Q_q$ |
| $\alpha,\beta,a_q,\kappa,\alpha_0$ | net box and Euler coefficients, field box coefficient, coefficient of the positive-sign action monomial $R^2$, twice that coefficient |
| $A,r,q$ | $-\alpha,\beta/A,a_q/A$, used only when $\alpha<0$ |
| $f,F,f_g,B_*$ | $1-\alpha R/3$, rank-one Schouten null coefficient where defined, $1+(a_q-\alpha)R/3$, larger absolute net coefficient |
| $k,\lambda,\mathcal I$ | null tangent, affine clock, integrated null contraction in that clock |
| $s,v,\xi,y,h,\varepsilon,F_p$ | flat null pair, transverse coordinates, smooth pulse, amplitude, $\varepsilon h e^\xi$ |
| $L,z,u,S,e,Y,\chi_i$ | $\sqrt{A/8}$, dimensionless slice radius, one minus squared radial speed, bag baseline (22), branch coefficient, $u-zu'/2$, $z^iu^{(i)}$ |
| $\Pi,N_0,\Phi_N,\Phi_E,\Delta$ | pressure, polynomial null gap at ratio zero, residual gap, density and density minus pressure, all scaled by $L^2z^4$ |
| $M_b,B_b,C_b$ | mass, negative scalar and Euler moments per active visit of the bag |
| $w,m,U_J,X_J,\lambda_J,\ell,B_J,C_J,J,M_J$ | journal oriented logarithmic slope, curvature variable, slope $m/(1-w)$, $\dot w-m$, $w/U_J$, oriented affine time, minus half the total projection, residual projection, return invariant, peak of $m$ |

Equation, section and bracketed source numbers below refer to the draft unless marked otherwise. Program variables are local to the attachment.

## 1. Requests and revision evidence

I used [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md), the [history and objections](../../logs/20261231T120002Z.md#track-b-review), the earlier R24 reports including [13](non-frw-anec-counterexamples.review13.md) and [14](non-frw-anec-counterexamples.review14.md), and the later dated entries linked below. Reports 13/14 hash to `cbe389fdf51b…` and `6d14560b90f5…`; their target was **v8**, not v9. I disagree with their old auxiliary slope-square inference (see §7), not with the six chart conclusions on that account.

| Request | Disposition for these bytes |
|---|---|
| R24v8M1 | Repaired in abstract, §1.3 and §6.2. Future causal transport, bounded initial boosts, fixed finite order. The rectangle is a genuine restriction, not an example of future transport. |
| R24v8P1 | Repaired §4. The throat wedge lies inside A02. The **certified WEC** and geometry differ; only the two wave sectors add coefficients outside the pulse wedges. |
| R24v8P2 | Repaired §3.2 items 2–3. Two equal mass squares, different orders of stress; calculation in §2 below. |
| R24v8P3 | Repaired §§3.2, 7.1. The two scalar infima are different and unattained. The general lower bound is not that optimum. |
| R24v8E1 | Repaired §§1.3, 6.1. No *separate* variation ceiling on amplitude rows; the transport equations, both ends, and any additional integral/rate assumptions remain. |
| [R24v8E2](../../logs/20261231T130002Z.md) | Supported §7.1. Equality is impossible under interior residual WEC, but strict nearby local germs prevent a uniform gain, even with DEC and SEC. |
| [R24v8E3](../../logs/20261231T130002Z.md) | Supported. A complex pair evades the trace estimate; varying the tuning is essential. Not a global solution or a chart counterexample. |
| [R24v8E4](../../logs/20261231T180003Z.md) | Supported §7.2 at the geometric level. Wen's nonlocal state term cannot come from (1); I have not authenticated the proposed state. |
| [R24v8E5](../../logs/20261231T180003Z.md) | R11 v7 pinned, including 595–622, 651–661, 759–793, 960–1019. No transfer of tilted transport to the sharp cut, nor of the failed general barrier or old jet box. R11 v8 comparison only. |
| [R24v8E6](../../logs/20261231T200004Z.md) | R20 v9 pinned; v10 static escape and local field signs checked separately. The two-sided wording and everywhere Hessian test in §4.2 work. Keep the continuous-extension question open there. |
| [R24v8E7](../../logs/20261231T210003Z.md) | R22 v7 pinned; compared v8 §§5.1–5.4. Separate cap, two visits, not an extension. Path length need not be multiplet displacement. |
| [R24v8E8](../../logs/20261231T220003Z.md) | R19 v8 §5.4 at 948–971, not moving lines; v9 1023–1046 checked. Conditional I is not global II. |
| [R24v8E9](../../logs/20270101T030003Z.md) | R17 v8 at 311–316, 469–653, 538–549 and 693–744 pinned. V9 pressure correction is separate. No conversion of the selected-end criterion to whole-line integrability. |
| R24v7M3 | **Substantial analytical progress, partial overall.** §§5.1–5.2 now give the missing regular turn, no-return and density calculation. I independently derived the pressures and checked actual switched and off-switch inequalities below, not just sample jets. I did not replicate every Bernstein count, the supplied 256-panel intermediate margins, every smoothing lemma in the formal imports, or sharp DEC loci. R1/S12b remain open. |

**Older objections retained by scope.** On v9, R24v7M1/P1 are resolved by the undivided relative inequalities; M2/E1 by the *pre-boost* $0<s<1$ restriction (the pulse derivative vanishes at the crest); P2 by the cubic cancellation test; P3a/b by the nonidentical wall defect and the amplitude-specific Maxwell supremum; S1 by Simon's actual qualification. E2–E7 respectively retain the distinct tilt events, two-leaf point test, full-slice rather than planar completion, two cap visits, signed average thresholds, and jet end hypotheses. R24v6M1/P1, M2, M3, P2, P3 and E1–8 survive respectively as direction count, cutoff primitive, divisor not continuation criterion, common derivative scale, geometric precedents, tilt sign, oriented ends, intrinsic diamonds, causal transport, allocation, full slices, global flat sign and jet scope. No verdict for unrestricted extensions.

R24a–f, v2M1–6/P1–6, v3M1/E1–13, v4M1–4/P1–5/E1–5/D1 and v5M1–4/P1–4/E1–8 are carried by the [individual crosswalk](../../logs/20261231T120002Z.md#inherited-requests-checked-scope-and-residual-work), subject to these checks: retain the mirror affine weight and zeroth jet, pulse-only divisions and simple eigenvalue contact; the two distinct flat invariants and global hypotheses; spacelike pressure versus density, not an eigenvalue sign rule; proper open image, absolute clock factors and separate full-domain lines; the corrected finite term, power counting, off-neck DEC, actual switch and header locations. Reject the old triple-contact reading, unsupported full-component remainder and any blanket sector, state, replay or priority claim. §6.2 correctly quarantines the historical third-derivative box (also needs the mixed second derivative), later two-null attempt and held planar restart estimates. I have not certified their full constants or a general coefficient classification.

**R20 chain.** I started at [5](cauchy-chart-counterexamples.review5.md)/[6](cauchy-chart-counterexamples.review6.md) on v3, not v4. Consecutive pairs through [19](cauchy-chart-counterexamples.review19.md)/[20](cauchy-chart-counterexamples.review20.md) target v3–10 respectively: `31ceb7f6`, `94d748eb`, `1593bded`, `5044d0a0`, `e5a50284`, `d6c47405`, `20f98017`, `1569533a`. V3 M1–3/P1–3: dimensionless test, generator versus covector, off-neck DEC, state/finite term/unstable potential, wall equation, clocks and global premise now distinguished. V4–6: overlap, domain, pressure signs, scalar normalization and full-family cut restrictions supported. V7–9: unit energy, offset bands, allocation and radius versus leaves supported; not an all-state statement. V10 M1/P1 and M2: both ends and everywhere Hessian incorporated. P2–3 below; M3/P4 and predecessor release objections open. Neither interruptions nor missing R19 report 10 are approvals.

**Remaining objections, stable IDs.**

* **R24v9P1 (minor; R20v10P2), §§4.3, 5.2.** Give the target/embedding convention explicitly with [20]: a smooth isometric embedding onto a proper open subset of a connected time-orientable target with continuous Lorentz metric. For a connected non-time-orientable candidate lift using the chosen time cone to the orientation double cover; the lift still misses all lifts of an exterior point. This is not topological properness. No change to either obstruction.
* **R24v9P2 (physical precision; R20v10P3), §7.1.** Add the same-event residual density test below. It defeats the inference from sub-Planck neck eigenvalues even within residual DEC and applies also to the bag. This is stronger than a warning about high boosts.
* **R24v9P3 (scope; R19a), abstract.** Say “the separate flat monotonicity **criterion assumes** global residual NEC …” rather than suggesting these are necessary conditions for monotonicity itself. The text of §1.2 is already appropriately sufficient.
* **R24v9P4 (release), A.1–3.** Keep R1/R8/S11a/S12 open as specified below. In particular the conditional local scalar prescription and any counterterm reallocation need specialist review. No sign inference for omitted traceless terms.

## 2. Physical assignment, scalar mass and coupling

**R2, R5, R11a, S02b, S03c, S10b.** With $(-+++)$ and the draft Riemann sign I obtain $\operatorname{tr}H^{(1)}=-6\Box R$, $\operatorname{tr}H^{(3)}=R^2/3-\mathrm{Ric}_{ab}\mathrm{Ric}^{ab}=E_4/2$ in the conformally flat case. For inverse-metric variation the Euler derivative of $\int\sqrt{-g}R^2$ is $-H^{(1)}$ after removing the volume density. Thus $+\kappa$ in the Lorentzian action gives $+2\kappa H^{(1)}$ on the physical stress side. Multiplying by $8\pi G_{\rm N}$ gives
$$
(a_q,\beta)=\frac{\ell_P^2}{360\pi}(n_0+6n_D+v_1 n_1,\ n_0+11n_D+62n_1),\qquad
\alpha=a_q-96\pi\ell_P^2\kappa,
$$
for real conformal scalars, massless Dirac fields (two Majoranas) and Maxwell fields. These are lengths squared, not the coefficients of physical stress itself. The $+12$ dimensional prescription to $-18$ point-split/zeta prescription shifts $a_q$ down by $n_1\ell_P^2/(12\pi)$; **at fixed net law** reduce $\kappa$ by $n_1/(1152\pi^2)$. Emulating the change at fixed field prescription instead increases it by that amount. No finite term means $a_q=\alpha$, not zero. Neither negative-Euler example is in these lists. No sign classification of arbitrary quantum theories follows.

In any affine clock $H^{(1)}_{kk}=2R''-2RG_{kk}$. Only with vanishing integrated derivative boundary do I get $\mathcal I[\mathcal T]=\mathcal I[f_gG]$, **not** pointwise equality. Reference normalization divides by $-g(k,o)$ once for a unit future observer $o$ and future $k$, then by $8\pi G_{\rm N}$ for a physical integral of dimension length$^{-3}$. For raw exponential tracks with slope $j=d\xi/ds$ this energy is $\sqrt A(1+j^2)/2$. Reversing a past-directed crossing requires reversing the integration limits too.

**Mass.** The traced law for $\alpha<0$ is $(\Box-1/A)R=(\operatorname{tr}D-\beta E_4/2)/A$. In (8) $\Box_\eta F_p=F_p$; the $O(\varepsilon)$ curvature mode cancels without $O(\varepsilon)$ matter. Independently, from (9) $P=(4r-3)F_p^2+O(F_p^3)$; integrating the normal pressure conservation law from zero gives $H_\eta+P=O(F_p^3)$. Hence $\varphi=\sqrt{4r-3}F_p+O(F_p^2)$ and $\mathcal V=\varphi^2/(2A)+O(\varphi^3)$. Canonical normalization rescales the potential and field square equally. The mass squared **is** $1/A$, yet the stress is quadratic. The other block is separately conserved nonnegative null dust transported by the affine null gradient. This is an engineered realization of $D$ alone. The mirror has scalaron mass squared $-1/\alpha$ and no such inferred source. A regular Einstein-leading expansion treating the whole correction as first loop order eliminates the free higher-derivative branch. Holding the finite square in a leading classical action instead leaves its fourth-order equation. Neither counting is justified merely by small spectral data.

**Most favorable scalar reading.** For tuned scalars $\kappa=n_0(1+1/r)/(34560\pi^2)$. On the original exponential lens both gaps are controlled by monotone $v-h_\pm$ along ambient future causal curves; endpoints inside imply the path stays inside. Thus the scalar restriction argument of §7.1 also applies here. Pull back the flat vacuum with inverse conformal weights one at both points; the volume form gives weight three on each test. Positivity, propagator and Hadamard condition are distinct from an *absolute* renormalized stress. With zero flat stress and the specified local transformation **before discarding derivatives**, this gives a conditional field candidate $a_q=\beta$; adding the reconstructed scalar and dust gives the strongest conditional source comparison. On the throat use the oriented exterior then the monotone planar null cut, not a time-reversed choice of vacuum. The cap pole is outside the bag domain. These statements neither select a Maxwell/Dirac state nor exclude a further conserved traceless contribution (e.g. the throat slice-symmetric $b^{-4}$ term); no horizon regularity eliminates it here. The chosen local law sets it to zero. Neither stability, small fluctuations nor controlled backreaction has been shown.

**Floor checks.** Real spectrum with multiplicity gives $|\beta R|\le4c$ by trace, including Jordan blocks. Since $|a_q|\le\beta$, $f_g\ge1-5c/3=59/60$ at $.01$. Saturation requires scalars, $\alpha=-\beta/4$ and all roots $-c/\beta$. At an interior minimum of $R$, $\alpha/3$ times the spatial Hessian trace is nonpositive. Boost into the last nonzero image of the nilpotent remainder, a null line annihilated by that remainder; both extra polynomial contractions decay quadratically in inverse boost. The constant-curvature residual has density $-(c+c^2/3)/\beta$. Thus no WEC equality. The quadratic conformal jet prescribes Ricci and the quartic independently prescribes the scalar Hessian by the flat wave operator. Trace reversal of that Hessian in (2) is invertible for nonzero $\alpha$; positive rest dust at the center gives strict margins on normalized causal directions. Simple diagonal roots just inside the bound therefore suffice locally. Conversely the complex block of §7.1 has trace $-2m_{\rm loc}/\beta$, only the transverse roots tested, $|\alpha R|=c/2$, $f_g=1-2m_{\rm loc}/3-c/6$. Its real-root predicate is no universal floor across tunings. Neither germ tests a complete line.

## 3. Scale, cut and extension attacks

**R3–4, R11b, S02a/c/d.** For $g=C_{\rm met}U^{-2}\eta$ I get $C_{\rm met}R=6U\Box_\eta U-12(\partial U)^2$; the mixed matrices must include the null and off-diagonal entries and the Hessian must be formed *before* pulling back to a chord. The null test is
$$
D_{kk}=[1-(\alpha+2\beta)R/3]G_{kk}+\beta(\mathrm{Ric}^2)_{kk}+\alpha\nabla^2_{kk}R/3.
$$
On a flat null track in the raw clock $d\lambda=U^{-2}ds$, $\mathcal I[G]=2\int UU''ds=-2\int (U')^2ds$ for compactly supported derivative. In particular the mirror integral contains $e^{-2w_{\rm mir}}$. All these straight chords are achronal by the strict flat timelike speed bound. This does not imply achronality after arbitrary extension.

* Original lenses: a finite smooth cut costs finite affine time, including vertical rays; bounded $v$ forces a whole straight null image to have constant transverse coordinates and constant $v$, which the two tails force to zero. This gives the sheet, not global completeness. The embedding is onto a proper open subset, not a proper map. Increasing the graphs or taking the optimized central width $1.95168$ on the alternative GH restriction is not an invariant thickness or a uniform width. Compact intrinsic diamonds require an existing internal causal connection. For the tilted cut, the quadratic radius along a whole line has leading coefficient minus the squared $y$ slope, then the linear term must vanish. The event fixes the remaining slope. This is one direction per event, not an angular neighborhood. The compared tilts do not pass through the same event.
* Exponential: $3B_p-J_p=2C_p>0$ at both first contacts; the **simple** branch dominates the triple one. For $r=1$ the trace controls first; at $31/9$ the simple eigenvalue controls first. The unattained upper profile argument is $2\varepsilon/\mathrm e$. The strict small-argument estimates in §3.2 and continuity, not quadrature, make these maxima within the fixed recipe. Bisection estimates $0.002264617,0.001314292$ below. For the scalar $f_g=2f-1$; for unshifted vectors $f_g=1$, $\inf f\simeq.998062645$. No generic rank-one $F$. The shifted ratio is $3+2q+O(\varepsilon)$; at $r=31/6$, $q=-3/2$ the integrand correction $6\gamma-3=35/12$ leaves $+(35/6)\varepsilon^3\int h(h')^2$ for the sum. No finite threshold follows from the limit. The sign change at $31/6-10^{-4}$, amplitude $.0008$, relies on the companion's offset bounds, not this expansion. The ambient metric is GH, null complete by its floor, timelike complete by bounded $\dot s$ and concavity of $\xi(s)$ on finite intervals; it loses NEC at $C_p=0$ where the cubic in §3.2 decreases from $-1$. At fixed transverse contraction, a small nonzero $n^s$ then exposes $P<0$. These facts do not exclude every other extension.
* Mirror: $\sqrt{\alpha}\,\sigma_{\rm mir}$ per coordinate unit, $\sigma_{\rm mir}<1/3200$, $f\ge1-c/3$. The bounded ambient exponent gives GH and null completeness, hence no connected $C^2$ extension by the broken-null test, but phase $\pi/2$ gives negative transverse residual coefficient for small pulses. In both lenses the relative transverse Hessian in $|\alpha|$ units tends to $+1,-1$ respectively, even though the mirror contracted first derivative can be tiny. In $B_*$ units multiply by $B_*/|\alpha|$. The first component test alone propagates a zero of $R$ along any compact regular path by Grönwall. It does not see traceless curvature for $R\equiv0$. Absolute jets are different: for the tilt, monotonicity of $s,v$ and $\xi\le11/16-8|v|$ during the pulse bound the connection integral by a constant times $\varepsilon(e^{5/8}+e^{11/16}/4)$. On noncausal rectangles the null rotation adds on each loop; the nonzero transverse derivative gives no such bound.
* AdS: $f=1$, $\min F=0$, spectral test $3/2$, unbounded frame pulse, static join Hessian ratio of inverse fourth order in distance to the cutoff in the specified coordinate. Equation (12) gives NEC in the lens but negative $ss$ at the crest for **every** $\xi>\log2$. The larger sign-preserving union lacks compact diamonds. The full GH continuation has finite affine escape on the AdS side; local continuation of a static horizon does not establish global achronality or an NEC completion. The static flat join excludes a single canonical scalar with smooth force by ODE uniqueness.
* Shifted wave: completing the square in (16) controls WEC even on full Minkowski coordinates. $\min f=1-2\alpha b_D$, no global rank-one $F$; the two coefficient minima are $1-2\alpha b_D,2\alpha b_D$. Simple amplitude $3\beta b_D>9/11$, unbounded negative scalar and triple eigenvalue at both ends. For $y_D\ge1$, $y_D(3y_D-2)\ge|2-y_D|$ gives transverse Hessian ratio at least $2\beta b_D>3/5$ away from the scalar zero and nonvanishing Hessian there. Constant-$\xi$ lines survive with arbitrary $y$ slope on the full chart; a null rotation preserves the raw sign but the incident energy grows by $1+m_y^2$. Changing $\xi$ gives finite affine escape, and the outgoing static timelike proper-time tail costs $O(\int e^{-2\xi}d\xi)$. A finite null first exit in a connected $C^2$ extension would have bounded scalar, impossible. No $C^0$ verdict. On either fixed wave the static-side diamond test needs a retained **two-ended** changing-$s$ line; the AdS outgoing flat half-line in $s>1$ defeats a one-sided reading.
* The translated generator coordinates of §§4.1–2 need not have null differentials. The wall operator gives $-4Z_Dt_Dh''$, not identically zero. With $\delta_D=\beta-3\alpha$, the inverse canonical potential is asymptotic to $-\pi G_{\rm N}\Phi_{\rm can}^4/(2\delta_D)$, unbounded below. Substituting $U_s^2=(Z_D-b_D)h'^2$ into (17) gives positive scalar sum at $\alpha=0$, opposite signs at offsets $0,-1$ when $\beta=4\alpha$. Subtracting the residual instead gives the field integrand proportional to $2\sinh^4\chi-2\sinh^2\chi-1$, negative centrally and positive at $-2$. The direction annihilating $d\chi$ detects local failure even when the average is positive.
* Throat: past planar slice rays have finite $\int e^\tau d\tau$; the complete crossing is different. Full $\mathrm{dS}_3$ gives topology $\mathbb R^2\times S^2$, a Cauchy global slice clock and $|d\zeta|<dT_{\rm dS}$ for timelike paths, so no shortcut. Positive lower radius bounds both the normal velocity and the complete fibre reparametrization on finite affine intervals. Thus all geodesics continue, and [20] applies. At the throat the amplitude pair is $(32/3,16r)$, $\min f=-23/9$, $\min F=-23/9-64r/9$, $\min f_g=1-32(1+q)/9$ for $q\ge0$. The bag gives $(803/75,801r/50)$, $\min f=-578/225$, $\min F=-578/225-64r/9$, $\min f_g=1-803(1+q)/225$ there. The proper normal relative Hessian lengths at the respective necks are $\sqrt{3A/32}$ and about $.3052\sqrt A$, and the flat bag join defeats every finite relative tolerance. No positive-divisor argument crosses these zeros merely by conservation.

**R24v9P2, Planck attack.** At $-18$ with zero finite term, $r=31/9$, $\sqrt A/\ell_P=\sqrt{n_1/(20\pi)}$ first exceeds one at 63. The optimized pulse scalar and eigenvalue suprema in Planck units are approximately $(.3652,.1824)/n_1$ versus $(11.31,5.645)/n_0$ at the tuned scalar optimum. Throat and bag neck tests need respectively at least 1006 and 1007 such vectors, or $n_0>5760\pi r$ and $n_0>(28836/5)\pi r$ tuned scalars. With unshifted $+12$ vectors $\beta/\alpha=31/6$ and the wave center has $R\ell_P^2=540\pi/(43n_1)$, not a bound on its ends. No count fixes negative Euler in (30).

More sharply, at fixed throat and bag neck $z=3/2$, respectively, I find
$$
L^2z^4 D(o,o)=8(7r-37/16),\qquad
L^2z^4 D(o,o)=(2803/50)r-2395148947/128000000
$$
for a unit slice observer. The second slope follows from $8u(u-2zu')$ at the turn. Physical density in Planck units is $\ell_P^2 D(o,o)/(8\pi)$. With tuned scalars $r=j^2$, $n_0=20000j^3$ for integers $j\ge10$, $A/\ell_P^2=20000j/(360\pi)$: both curvature tests in Planck units go to zero like $1/j$, **both residual densities grow like $j$**, and both residuals obey DEC. The bag must use the allowed cap at each $r$. This is a cancellation cost in the assigned equation, not a species cutoff or a measured density without realizing $D$.

## 4. R22 and R24v7M3: independent reconstruction

The intrinsic stationary slice diagnostic $b^2R=-3$ versus $-2409/800$ already distinguishes the necks. In (21) the graph gradients have magnitude below one, giving causal convexity. Unbounded future $T$ forces $T/\sqrt{1+|\mathbf x|^2}\to1$; bounded $T$ bounds spatial displacement and gives endpoints when chart time stays bounded. The smooth cap crosses the light cone, not the missing pole. Its ascending visits are pure cap. At the descending cutoff the speed magnitude is $\sqrt{1-ez_c^2}$, not one. From (23) speed squared plus $u$ is conserved without division. Above 2 the active gap exceeds $3/5$; below 2 the two potentials agree and $(1-u)/(z-3/2)$ is smooth positive with limit $801/400$. The signed square root of $z-3/2$ therefore has smooth strictly positive speed in log-radius time. This rules out sticking or an extra turn; both joins have flat matching jets. On exit the speed is one and remains so. The radial primitive vanishes at the turn, **not** its singular radial derivative.

The flat chord invariant is affine; cap cost diverges as $\int (1+\sigma)^{-2}d\sigma$, exterior cost by a constant integrand. Constant invariant gives zero projection. For arbitrary geodesics, taking the derivative of $P_{\rm geo}\cdot X$ gives $h_g(1+2\sigma W_\sigma)$, conserving the stated quadratic first integral. The resulting growth bounds for $\dot\sigma$ exclude both finite-time boundaries and the remaining first-order system has bounded coefficients on compact invariant ranges. Hence all types continue; GH plus **timelike** completeness gives [20], not null completeness alone.

In $L$ units, radial connections $-ZZ'g_{\mathrm{dS}}$ and $Z'/Z$ and the unit slice curvature give sectional curvatures $u'/(2z),u/z^2$. Thus the scaled normal and slice Ricci entries are $3\chi_1/2,2u+\chi_1/2$. For the scaled scalar and derivatives I get $3(2u+\chi_1,\chi_2+\chi_1-4u,\chi_3-6\chi_1+12u)$. In the code `hx,ht` are the Hessian entries multiplied by $z^4$; `entry` is (2) at $(-8,8)$, with trace of the Hessian subtracted. For clarity, `entry` uses the **density** test ratio one, not the DEC test ratio. The pressure reduces to
$$
\Pi=-3uz^2+24(1-u)(\chi_2+\chi_1-4u)+6\chi_1^2+24(r-1)u^2.
$$
Using conservation $3\Phi_N=4\Pi-z\Pi'$ gives the same null gap as subtracting slice from normal (equivalently differentiate the pressure to form the right side). Then $\Delta=\Phi_N-2\Pi$. The slopes in $r$ of gap, density and $\Delta$ are $16u(2u-\chi_1),8u(u-2\chi_1),-16u(u+\chi_1)$. On the actual switch I checked $-u-\chi_1>0$, $N_0>.106z^2(2u-\chi_1)$, $\Phi_E(1)>0$ and $\Delta>0$ at the two sufficient parameters. The latter two signs refer to **different** polynomial ratios. No interpolation in the cap size is needed.

Off switch first subtract the exact pure quadratic cap with $p=ez^2$ (zero below 2), whose density contributes $3ez^4(1-8er)$ and whose gap vanishes. The unsubtracted density slope can be negative. In `off`, the last unit uses $t=(43/2-z)^2$, elsewhere $t=1$; `i,j,k` are the baseline jet quotients $t^a z^a S^{(a)}/S$ for orders $a=1,2,3$. Each returned expression is multiplied by $t^3/S$ **after pure subtraction**. The common null-ratio test, density at one, and density-minus-pressure at $8.5$ are strictly positive. For example the latter slope after division by $S$ but before clearing is $-16[p(4+zS'/S)+S(1+zS'/S)]>0$ since $p=0$ or $z\ge3$; the corresponding density slope is $-16p(1+zS'/S)+8S(1-2zS'/S)>0$. Use continuity only on the cleared expressions and test the pure regions separately. The cap has zero null gap and the flat exterior has zero tensor. This independently supports the full stated WEC range, DEC sufficient bands, exclusion through 8.43, and distinct verdicts at 8.5. The value at $313/200$ gives the other side of $.106<\rho_*<.107$ (or use the infimum; no uniqueness claim here).

For the canonical inverse, saturation on every slice null direction kills the slice derivatives by positivity of each squared derivative. The regular join with a constant critical exterior would force the constant solution for locally Lipschitz force. The smooth on-shell profile with non-Lipschitz force is a different claim: $\sqrt{N_\star}$ scales like $\sqrt S/(z_c-z)^3$, giving endpoint field distance proportional to $\sqrt S/(z_c-z)$ and force of order distance times the fourth power of its log. This is path length for a multiplet. No single fixed potential across a cap continuum follows: varying $3e(1-8er)$ over an interval of critical values is already impossible for one $C^1$ real potential, by covering its critical set on compact intervals by small cells with uniformly small derivative.

## 5. Energy ledger and crossings

Global tests in order **NEC/WEC/DEC/SEC**, Y pass, N fail somewhere, ? unclassified. On every listed domain $G$ and net $Q$ are both **NNNN**: on a sign-preserving chart $Q_{kk}\le G_{kk}<0$ somewhere, and inclusion retains the failure on the ambient extension. This compares one contraction, not norms. The table is for the named guards and allocations only.

| Domain and allocation | $D$ | $Q_q$ | $Q_{\rm grav}$ | $\mathcal T$ |
|---|---|---|---|---|
| Exponential lens or tilted cut, named nonzero shifts | YYYN | NNNN | NNNN | NNNN |
| Exponential ambient, same shifts | NNNN | NNNN | NNNN | NNNN |
| Small mirror lens / ambient, unspecified split | YYYN / NNNN | ???? | ???? | ???? |
| AdS lens / ambient, unspecified split | YNNN / NNNN | ???? | ???? | ???? |
| Shifted wave lens or full, scalar choice | YYNN | NNNN | NNNN | NNNN |
| Planar or full throat, $0\le q\le r$ | YY(20)N | NNNN | NNNN | YNNN |
| Bag, $0\le q\le r$ | YY(cap)N | NNNN | NNNN | YNNN |
| Bag $q=-1/10$ | YY(cap)N | NNNN | NNNN | NNNN |
| 35 scalars, two $-18$ vectors at $r=76/5$, throat / bag | YYYN | NNNN | NNNN | NNNN / YNNN |
| Two Dirac, one $-18$ vector at $r=9.058$, both geometries | YYYN | NNNN | NNNN | NNNN |
| Any unshifted assignment (overrides above) | unchanged | NNNN | YYYY | NNNN |
| Other untested allocations | unchanged | ???? | ???? | ???? |

In the table, YY(20)N means NEC/WEC yes, DEC by (20), SEC no; YY(cap)N uses the cap-dependent DEC test instead. In (20) the residual DEC threshold is about 8.45048, not the central $167/128$; the pressure and density difference at $w_{\rm th}=1/2$ already defeats $r=2$. Bag DEC fails through 8.43 and passes from 8.6; at 8.5 it passes through $10^{-6}$ and fails for $1/50000$, not an interpolation rule. Other intermediate pairs remain partly unknown. The throat sum has hatted (§4.3 normalization) neck density $-(37+28q)/16$; the bag sum also fails WEC at the neck for nonnegative $q$ and fails SEC on the cap. In particular an average is not a pointwise test.

With positive measure $Y dz/(z^3\sqrt{1-u})$ in **increasing radius** on both visits the bag signs reduce, up to a common positive factor, to
$$
(G,D,Q,Q_q,Q_{\rm grav},\mathcal T):\quad
(-M_b,\ B_b-M_b+rC_b,\ -B_b-rC_b,\ qB_b-rC_b,\ -(1+q)B_b,\ (1+q)B_b-M_b).
$$
The core bound integrates $1-15(z-3/2)/2$ against inverse square root to $13/27$; with the actual incoming boundary value the mass bound is $220679/299538$. The stated tail subtraction leaves $C_b>B_b>M_b>0$. There is no third pure-cap mass. At $r=31/9$, reallocating $q=-1\to2/3$ thus reverses the sum but not the field or total. At the throat the corresponding normalized gap changes $-45/32\to185/96$. For weights $(-1,159)$, $q=-76/795$, $76/719<.106$ but the throat at $w_{\rm th}=13/200$ gives a negative sum test on two leaves, despite positive crossing sums. For $(-6,84)$, $q=-.647$ lies between the two [outer moment boxes](../../logs/20261231T050002Z.md#separating-two-average-thresholds), giving negative throat and positive bag sums despite negative totals and fields. I checked that implication, not a new directed quadrature proof for the two boxes. A choice of allocation is not an observer measuring a different flux.

## 6. FRW, jets, splitting and comparison with external physics

**R19a/a.1, R19b/c, R14a–c, S08, R20M1/P1.** In I the two tests need hold only where $\dot H-k_{\rm FRW}/a^2>0$, with $\alpha>0$ on the whole cosmic axis. In flat II, the derivative is $a^{-3}[-N_{\rm fl}-6H^2+4(\beta+9\alpha)H^4]$. At $H=-t^3,\alpha=1,\beta=-9$ I's point set is empty, but $N_{\rm fl}(0)=-12$ and the derivative is positive. Conversely at zero coefficients $H=2+\sin t$, $a=\exp(2t-\cos t)$ gives $N_{\rm fl}=-2\cos t$ yet the derivative stays negative. This last example tests only the word “requires”, not the hypotheses of a complete-line theorem. Do not replace the global premise. With smooth positive $a$ on the whole cosmic axis and full Euclidean slices, translational momentum makes every null affine end cost a positive multiple of $\int a\,dt$; completeness of one gives completeness of all, and straight spatial tracks in conformal coordinates exclude shortcuts. This is not automatic on a quotient, a cut, or closed slices. The stated $9/11$ and separate $(F>0,\beta\ge0)$ criteria require global residual NEC. No promotion of the larger tentative threshold. The closed $10\le r\le28$ comparison with $f>F\ge1/500$ cannot supply a null line merely by divergent affine cost.

For $\beta=0$, smooth positive $f$ on this full flat spacetime and $D_{kk}\ge0$ globally give a weight $-\log f$ with excess dimension one. Directly with $\theta=2H/a$, $v_f=(\log f)'$ and $d\lambda=a\,dt$,
$$
(\theta+v_f)'=-D_{kk}/f-\theta^2/2-v_f^2\le-(\theta+v_f)^2/3.
$$
Any nonzero value blows up in one direction on the complete smooth line by reciprocal comparison. Thus both squares vanish and the scale is constant. This avoids imposing a floor for this proof. [23] needs scrutiny beyond its printed dimension proviso; a **global** floor supplies the conformal completeness step. [30] avoids that step. A floor only on a jet supplies neither spacetime completeness nor global curvature-dimension sign; $\beta\ne0$ leaves additional terms. Neither the horizon expansion of [22] nor an assumed positivity of a different $f'(R)$ furnishes these missing inputs.

**R17a–c, R24v7E7, R24v8E9.** Positive profile, transport including the derivative of argument, two affine ends and the particular $N_L$ matter. Changing argument along one unbroken chord, not a patched profile or constant-argument generator, is essential. Separate $3/11$ formal from $1/2$ and $429/743$ analytical. At $3/4$ the product has nonintegrable constant negative projection, so does not defeat the added $L^1$ theorem. The $94/125$ comparison uses the selected-end rate at infinite argument (if $\beta\ne0$), not an unconditional improvement. The pure Euler argument reflects the negative sign to the other end and needs only an ordinary finite integral on the selected end, with both affine ends retained. This does not apply to the constant-end product with divergent integral. The costs one over proper argument images, $3/2$ over the full axis, and four in the pressure subproblem are not general lower bounds for non-FRW charts. The pure-Euler positive-sign continuation needs a real-spectrum point on a connected chart; no elimination of the everywhere complex-pair branch by fiat.

**R5–7, R9, S01, S10.** A negative effective integral is not by itself the quantum stress average of [1]. The four differently scoped precedents [3–6] do not include a residual-plus-field existence theorem for these backgrounds. For [33] with null-only conformal dependence I find $R=0$, the mixed Ricci square zero, both correction tensors zero, hence $D=G$ in this local model. The open finite Maxwell rectangle and the complete periodic transverse construction must not be conflated. A nonlocal Casimir or excited-mode stress is new input, not an adjustment of $a_q$. The exact parallel null one-form gives a path-independent coordinate increment; this does not make all frame transport path-independent. Neither that example nor these charts supply an asymptotically flat wall-engineering proposal. The separate stationary and restart problems are not solved by an ANEC sign.


**Scope of the residual and derivative tests.** In the favorable pulse the two positive leading coefficients $4r-3$ and $2r-3/2$ control the normal and null terms, while the subleading slice sum is fixed by conservation; a sufficiently small uniform Taylor remainder is needed for DEC, not only a central sample. The mirror has an independent small-amplitude guard, not the scalar pulse's numerical threshold. On the pulse tails an undivided bound $\sqrt{B_*}|\nabla R|_{\rm components}\le\delta_{\rm rel}|R|$ already precludes nonzero scalar adjoining an exact flat patch, and $B_*|\nabla^2 R|_{\rm components}\le\delta_{\rm rel}|R|$ is a separate constraint. An amplitude-only negative answer therefore does not decide the joint relative question. Neither a vanishing contraction of a null jet nor small absolute data on one bounded-boost family prove both tests in every frame.

## 7. Auxiliary journal-only check: A08e.72–73b

I isolated the [opening group](../../logs/20270101T040003Z.md) before “Independent check of the switched metric”. Through “No paper commission.” after trimming trailing space it is 8859 bytes, SHA-256 `8f24ea37018fbcb927b2e2179d36d4312068be599094857d094101e2ec6c2131`; **with one LF** it is 8860 bytes, `04e8d4f5d71d4fc63f1bf3b96b2169853009f933c6aa1a29933a07bc767c0f51`. I get analytical support, conditional on the [smooth mirrored excursion](../../logs/20270101T030003Z.md#excursions-at-the-observation-time) and the corrected pressure hypotheses in [R17 v9 §3.8](lorentz-jet-rigidity.md). Not an R24 result, replay or priority finding.

Take pure Euler $8|\beta|=1$, positive exterior with residual SEC or negative cone with DEC, both complete affine ends of one changing-argument profile and no amplitude cap. In positive affine measure $B_J=U_J^2-\dot U_J$, $C_J=2(m-1)B_J$. Differentiating $P_c/\lambda_J$, $P_c=-(1-w)^2(1+2w)/6$, gives $w(1-w)B_J+(P_c/\lambda_J)^{\displaystyle\cdot}=(1-w)^2(1+2w^2)/(6\lambda_J^2)$. The multiplier back to $m^2$ is $6w^2/(1+2w^2)$, bounded; the one back to $U_J^2$ diverges. Thus the old A08e.66 inference, including its endorsement in the v8 review trail, fails. The corrected concentration gives $B_J\to64$ in mean absolute error and $m\to4$ in mean square. Along saturating durations $T$, integrating the Riccati identity requires $U_J(T)=o(T)$ for slope-square convergence. Hölder with 3 and $3/2$ gives mean absolute convergence of $C_J^{2/3}$ to $384^{2/3}$, not of $C_J$ itself.

For ramp control $a_c$, $X_J=-3a_c m(m-2)/(2(m-1))$, $\dot m=(1-2w)X_J/\lambda_J$. Expanding from $w=1/2,m=4$ on a short smooth ramp of length $h_c$ gives $m_0-4=512 h_c^2\int_0^1 a_c(x)\int_0^x(1-a_c(y))dy\,dx+O(h_c^3)>0$. Fix the ramp. Zero control freezes $m$ to the flight end $1-\delta$; the next $\delta^2$ ramp changes $w$ by $O(\delta^2)$ and $m$ by $O(\delta)$ since $1-w\ge\delta/2$. Thus $m_i>4+\eta$ uniformly for small $\delta$. On return $a_c=1$, $J=m(m-2)\lambda_J^3\asymp\delta^3$ is constant and $-\dot w=m(m-4)/(2(m-1))>0$. Reflection works since $1-2w$ changes sign while the slope velocity is invariant. No singular time division at $1/2$.

Let $c_w=w(1-w)$, $K_w=c_w^3/J=m^2/(m-2)$, $Y_w=m(m-2)/(m-4)$. The positive-order return densities are $3Y_w/c_w$ and $6(m-1)Y_w/c_w$. Subtraction gives $Y_w-K_w=4m/[(m-4)(m-2)]$ and $(m-1)Y_w-K_w^2+3K_w=4m(m+2)/[(m-4)(m-2)^2]$, uniformly $O(1/K_w)$. The integrated remainder is $O(J\delta^{-3})$; missing ends of the leading integrals cost $O(\delta^3/J+\delta^6/J^2)$. Using $\int_0^1 c_w^2dw=1/30$, $\int_0^1 c_w^5dw=1/2772$ gives
$$
\int B_Jd\ell=1/(10J)+O(1),\qquad \int C_Jd\ell=1/(462J^2)-3/(5J)+O(1).
$$
Here $J$ must be measured **after** the short ramp. Other pieces have bounded integrated cost (zero on free flight, bounded slopes on fixed ramps, at worst $O(1/\delta)$ for duration $\delta^2$). At the maximum $64JM_J^2=M_J-2$, hence the central fixed $w$ interval lasts order $1/M_J$. The normalized $m^p$ density is dominated by a multiple of $c_w^{3p-3}$ for $p>2/3$; central powers with the earlier $M_J\log M_J$ waits defeat gains above two for $m,U_J$, one for $B_J$, two thirds for $C_J$. No uniform derivative control follows at the turn.

Take $\delta=1/j$ and product waits $1/(462dJ_j^2)$ for finite excess $d>0$. The first $n$ waits have order $n^7$ duration; accumulated total excess is $O(n^4)$, residual excess is $d$ times wait duration plus $O(n^4)$, a partial excursion costs $O(n^6)$ and partial waits change the target comparison by at most that order. Thus full means are $-128,384+d,-512-d$ for total, residual and net correction, respectively. $j^7$ waits give zero excess, $j^5$ yield infinite excess even between completions. Conversely truncation at 384 excludes smaller residual limits by convergence in measure. Alternating sufficiently long blocks for any two prescribed endpoints realize the closed interval: for bounded upper excess total time dominates $n^6$, while near any finite accumulation value the previous residual mass alone forces elapsed time $\gtrsim n^7$. Thus a partial wait cannot spoil a positive lower bound there. For zero lower excess use truncation. Continuity in duration fills intermediate values. This establishes the cluster argument in the extended half-line, not an ordinary finite total integral. [34] does not provide these pressure constraints.

## 8. Exact evidence boundary

The [R24 ledger](../../logs/20261231T120002Z.md#r24-history) agrees with my public byte checks at [v1](https://github.com/benbromhead/alcubierre_metric/tree/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd), v3–8 in order `ac594619`, `314c24ce`, `ef2cc7b9`, `94804654`, `c608b370`, `cbb01ab8`. Target digest prefixes and report pairs: `56685ec5` (no pair), `d8e68a63` (1/2, **missing draft**, records only), `14b99da4` (3/4), `cbe9a2a2` (5/6), `814701f2` (7/8), `27b568b4` (9/10), `4269cb38` (11/12), `5d399b55` (13/14), current target above. I checked the historical report digests against the ledger. Pairings are not transferable. [Frozen companion set](https://github.com/benbromhead/alcubierre_metric/tree/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers) R11/20/22/19/17: `852acfa7821e`, `20f98017e605`, `44d653667550`, `e5e22e0da114`, `1de26af26f63`. Later local comparison copies: `9cdd61fdbdec`, `1569533a7ea2`, `02d83a59b4b7`, `fa63a0578c0a`, `35a534408d86`. Keep the held R23 v7 restart `e394562d5e7a` separate.

I matched [public tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/ac594619384a5e967345031d24b2ecf6b5ba4809?recursive=1) blob IDs to 95 local path payloads, checked 75 listed hashes against the manifests/receipt records and the 20 Challenge/Main hashes against A.1. The wider file check includes the five imported bag files. [Source root](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs): each `Challenge.lean` is a statement, **not** the proof; compare `src/Main.lean` and `src/Statements.lean` where present, and for the bag `src/Lemmas/{BagBase,BagC1,BagGeo,BagK1,BagWb}.lean`. I compared theorem statements modulo line comments/whitespace. The earlier `8c403a4e` export has the kernel before the `7fb3248f` bag bundle. Public access is not reconstruction of historical jobs.

| A.1 order, directory suffix after `anec-` | Challenge : Main physical lines | normal / paranoid receipt IDs |
|---|---:|---:|
| `wgh-full` | 271:4509 | 139/140 |
| `wgh-mirror` | 271:4435 | 374/376 |
| `corner-nec-gh` | 269:3918 | 166/185 |
| `m2gh-dswave` | 273:4446 | 176/186 |
| `m2gh-wedge` | 270:2451 | 164/184 |
| `m2gh-wec-gap` | 272:2078 | 170/171 |
| `wedge-bag` | 278:64 | 188/190 |
| `wedge-bag-k1` | 63:1545 | 174/175 |
| `small-lorentz` | 36:215 | 144/145 |
| `small-plane` | 25:306 | 88/95 |

Receipt finish order is 88, 95, 139, 140, 144, 145, 164, 166, 170, 171, 174, 175, 176, 184, 185, 186, 188, 190, 374, 376. Recorded accepted, exit zero and matched build sidecar; not independently replayed. `leanprover/lean4:v4.35.0`, Mathlib resolved `56a005855ea17e0b0958f73ec801ae140b0a1679`, ordered compact JSON of nine `[name,rev]` pairs SHA-256 `0644754dbf3754cf5c97bdd8a3ea8557549ac64f2c8c3f7ba1cb51c42966096b`. Use resolved `rev`, not manifest `inputRev`. Preserve the [manifest warning](../proofs.md). The comparator's `nanoda` check and `propext`, `Quot.sound`, `Classical.choice` allowance are configuration/receipt evidence, not independent checker-build or cache provenance.

The first seven challenges share 221 lines: 19–64 curvature sign and contractions, 104–134 an affine nonzero null geodesic over the real axis and exclusion of future timelike AC links, 158–221 smooth positive conformal representation in one chart, symmetric conserved Einstein total and component integrability on the selected line. It is not a promise of an onto conformal chart, an integral of $D$ or a field theory. The pulse rows then test real eigenpairs and bounded chart time endpoints, not all spectral magnitudes (226–260). The four GH sectors that follow are the negative Euler wall, positive shifted WEC **and** NEC, negative-box throat WEC, then open-FRW WEC gap, not another non-FRW example. Bag lines 223–272 add the causal WEC test and global affine initial-value completeness, not a separate GH conclusion. Its main theorem assembles `D.not_MC`; the K1 challenge is an auxiliary inequality, not the complete solution. The Lorentz challenge checks the real-line derivative data, including argument speed and the polynomial residual test, not metric realization. Its flat conjunct only has the derivative/unit-speed condition on the argument, scalar amplitude and sign assumptions. The plane kernel is a different compensator statement. None supplies formal certification of the other analytical tables.

**Hold R1/S12a–b, R8/S12c, S11a.** No proof tools or historical jobs run. Missing v2 and private intermediates/build state are internal-only and not replayable here. Require independent clean replay with pinned dependencies and comparator, reproducible full tensor reductions (inverse, connection, Ricci, Hessian, divergence, null pullback, domain and sign estimates for **each** chart), first-hand review of remaining interval bounds and formal imports, and refreshed paired reports on any changed digest. Public formulas and the switched reduction below aid this, not a complete external reproducibility package. Also require the outstanding primary checks and an independent **human specialist in quantum field theory on curved spacetime** before release.

## 9. Isolated reproducible calculation

Original code, executed via `python3 -I -` (Python 3.12.3, standard library, block on stdin). No repository code, imported proof, solver, or external input. Bounds assume exactly (22) with $0\le e\le1/50000$ and the smaller cap set shown. Integer enclosing endpoints use $10^{-22}$ units. After the 69th term the exponential ratios are at most $32/70<1/2$; beyond 32 bound by the value at 32. For $x=1/t_s\ge32$ logistic odds are at most $\exp(2-x)$; differentiating gives bounds $(1,2,6,32)_j x^{2j}\exp(2-x)$ for orders zero to three (use $p\le 2x^2, |p'|\le2x^3, p''\le12x^4$). These decrease there. Reflection fixes odd signs. The initial switch mesh contains the endpoint-box boundaries. Counts are accepted covering cells, **not** the draft's cell counts. Signed upper/lower outputs in millionths test the two failure points and the contact bound. The final three loops instead use binary64: bisection for the two profile cutoffs, Planck tests $16\ell_P^2/A$ and physical throat density, and midpoint diagnostics for $J(\int C_J-1/(462J^2))$ with $m_i=5$, no ramps. These are samples, not outward enclosures.

```python
from math import pi, exp, sqrt, fsum
K=10**22
class I:
    def __init__(self,l,h):self.l,self.h=l,h
    def __add__(a,b):
        b=iv(b);return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        b=iv(b);v=[x*y for x in (a.l,a.h) for y in (b.l,b.h)]
        return I(min(v)//K,-(-max(v)//K))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b);assert b.l>0
        return a*I(K*K//b.h,-(-K*K//b.l))
    def __rtruediv__(a,b):return iv(b)/a
    def __pow__(a,n):
        y=iv(1)
        for j in range(n):y=y*a
        return y
def iv(a):return a if isinstance(a,I) else I(a*K,a*K)
def dec(y):
    assert 0<=y.l and y.h<=32*K
    # exp(-y) by reciprocal Taylor with geometric tail
    term=S=iv(1)
    for j in range(1,70):
        term=term*y/j;S=S+term
    return 1/I(S.l,S.h+term.h)
def step(t):
    if t.l>=K//2:
        h,a,b,c=step(1-t);return 1-h,a,-b,c
    if t.h<=K//32:
        # for x=1/t>=32, |theta^(j)|<= (1,2,6,32)_j*x^(2j)*exp(2-x)
        v=dec(iv(30)).h
        return [I(-v*m,v*m) for m in (1,2*32**2,6*32**4,32**7)]
    y=1/t;w=1/(1-t);f=dec(y-w);h=f/(1+f);g=h*(1-h)
    p=y**2+w**2;q=2*(w**3-y**3);d=6*(w**4+y**4)
    return h,g*p,g*((1-2*h)*p**2+q),g*((1-6*g)*p**3+3*(1-2*h)*p*q+d)
def stress(z,e,r):
    b=iv(43)/2-z;S=dec(2*z-3+1/b-iv(1)/20);l=-2-1/b**2
    h,a,c,d=step(z-2)
    u=S+e*z**2*h
    i=z*(S*l+e*(2*z*h+z**2*a))
    j=z**2*(S*(l**2-2/b**3)+e*(2*h+4*z*a+z**2*c))
    k=z**3*(S*(l**3-6*l/b**3-6/b**4)+e*(6*a+6*z*c+z**2*d))
    # scaled R, R', R'' and normal/slice curvature
    m=3*i/2;n=2*u+i/2;R=m+3*n;R1=3*(j+i-4*u);R2=3*(k-6*i+12*u)
    ht=(1-u)*R1;hx=(1-u)*R2-i*R1/2
    def entry(v,H):
        return ((v-R/2)*z**2-8*(H-hx-3*ht+R**2/4-R*v)/3
                +8*(v*v-2*R*v/3+R**2/4-(m*m+3*n*n)/2))
    D0=entry(n,ht)
    gap=(m-n)*(z**2+8*R/3)-8*(hx-ht)/3
    Delta=(z**2*(4*u+i)-24*u*i-(1-u)*(40*j+8*k)+8*i+64*u-48*u*u+4*i*j-16*r*u*(u+i))
    return -u-i,gap-iv(106)/1000*z**2*(2*u-i),-D0,Delta

def visit(a,b,e,r,depth=0):
    w=stress(I(a.l,b.h),e,r)
    if min(y.l for y in w)>0:return 1
    assert depth<19
    m=(a+b)/2
    return visit(a,m,e,r,depth+1)+visit(m,b,e,r,depth+1)
for den,r in [(50000,iv(43)/5),(1000000,iv(17)/2)]:
    print('switch',den,sum(visit(2+iv(i)/32,2+iv(i+1)/32,I(0,K//den),r) for i in range(32)))
for z,e,r in [(iv(89)/40,iv(0),iv(843)/100),(iv(11)/5,iv(1)/50000,iv(17)/2)]:
    val=stress(z,e,r)[-1];print('Delta x10^6',val.l*10**6//K,-(-val.h*10**6//K))
def off(z,e,edge,bound=106):
    b=iv(43)/2-z
    if b.l>=K//4:
        arg=2*z-3+1/b-iv(1)/20
        S=dec(I(min(arg.l,32*K),min(arg.h,32*K)))
        if arg.h>32*K:S=I(0,S.h)
    else:S=I(0,dec(iv(32)).h)
    t=b**2 if edge else iv(1)
    l=-(2*t+1) if edge else -2-1/b**2
    v=b if edge else 1/b**3
    d=b**2 if edge else 1/b**4
    i=z*l;j=z**2*(l*l-2*v);k=z**3*(l**3-6*l*v-6*d)
    p=e*z**2;u=p+S
    R=12*p*t+3*S*(2*t+i);R1=3*(j+t*i-4*t**2);R2=3*(k-6*t**2*i+12*t**3)
    H=(1-u)*(R2-t*R1)-(2*p*t+S*i)*R1/2
    gap=(i-2*t)*t*(z**2*t+8*R/3)-8*H/3
    inc=16*u*(2*t-i)*t**2
    P=-3*z**2*t**3+8*(1-u)*t*R1+6*(4*p*t+S*i)*i*t
    return gap-iv(bound)/1000*z**2*(2*t-i)*t**2,gap+inc-P,gap+iv(17)/2*inc-2*P-360*(2*p+S)*t**3

def count(a,b,e,edge,depth=0):
    z=I(a.l,b.h)
    if min(y.l for y in off(z,e,edge))>0:return 1
    assert depth<18
    m=(a+b)/2
    return count(a,m,e,edge,depth+1)+count(m,b,e,edge,depth+1)
print('off:',count(iv(3)/2,iv(2),iv(0),False),count(iv(3),iv(41)/2,I(0,K//50000),False),count(iv(41)/2,iv(43)/2,I(0,K//50000),True))
v=off(iv(313)/200,iv(0),False,107)[0]
print('contact upper x10^6',-(-v.h*10**6//K))
for r in (1,31/9):
    g=1/8+r/6; lo=0;hi=.002
    for _ in range(60):
        x=(lo+hi)/2;t=x*(1+2*g*x);u=x*(1+4*g*x);y=exp(-2*x*(1+g*x))
        R=6*(u+t*t)*y; eigen=3*u*y
        if max(R,r*eigen)<.01:lo=x
        else:hi=x
    print('pulse:',*(f'{a:.10g}' for a in (exp(1)*x/2,R,eigen,1-R/3,1-2*R/3 if r==1 else 1)))
for j in (10,100,1000):
    # tuned scalars r=j^2, n0=20000*j^3; L^2=A/8; density in physical Planck units
    r=j*j;A=20000*j/(360*pi)
    print('neck:',j,*(f'{a:.7g}' for a in (16/A,64*(7*r-37/16)/(8*pi*A*1.5**4))))
for j in (20,50,100):
    # equality arc, endpoint m_i=5; integrate the raw C density
    a=1/j;J=3*(a*(1-a))**3/25;N=8192
    def terms(i):
        w=a+(1-2*a)*(i+.5)/N;c=w*(1-w);k=c**3/J;m=k*(1+sqrt(1-8/k))/2
        return 6*(m-1)*m*(m-2)/(m-4)/c
    total=(1-2*a)*fsum(map(terms,range(N)))/N
    print('arc:',j,f'{J*(total-1/(462*J**2)):.8f}')
```

Observed stdout:

```text
switch 50000 833
switch 1000000 587
Delta x10^6 -16839 -16838
Delta x10^6 -222508 -222507
off: 796 18 98
contact upper x10^6 -8699
pulse: 0.002264616961 0.01 0.00499168279 0.9966666667 0.9933333333
pulse: 0.001314291758 0.005812066473 0.002903225806 0.9980626445 1
neck: 10 0.09047787 1.984533
neck: 100 0.009047787 19.91045
neck: 1000 0.0009047787 199.111
arc: 20 -0.60043289
arc: 50 -0.60002837
arc: 100 -0.60000358
```

## 10. Numbered primary comparisons

Numbers 1–33 match the manuscript; 34 is for §7 only. Page numbers are PDF positions except where indicated. Locations specify the scope checked, not validation of entire papers.

1. [Graham–Olum](https://arxiv.org/pdf/0705.3193) — p. 2 (1) and Condition 1: strict negative integral, complete achronal geodesic and self-consistent sourcing. Do not replace their stress by a formal total silently.
2. [Flanagan–Wald](https://arxiv.org/pdf/gr-qc/9602052) — p. 10 (2.8)–(2.9): the box tensor $B$ is our $H^{(1)}$ in the indicated variation; the independent Weyl variation drops out here.
3. [Urban–Olum](https://arxiv.org/pdf/0910.5925) — pp. 7–8 (28)–(35): mixed flat term transforms with fourth inverse power, $\beta_{\rm UO}=-1/(5760\pi^2)$, $\gamma_{\rm UO}=-2\beta_{\rm UO}$; $I=H^{(1)}$, $H=-H^{(3)}$. Before null/derivative omissions this yields the scalar row, not a theorem for all species or states.
4. [Urban–Olum](https://arxiv.org/pdf/1002.4689) — p. 6 (22): null simplification is not an identity for the full tensor or a solution of the residual equation.
5. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037) — (2.3), (3.1), Lemmas 1–2: zero-null-curvature reference and appropriate completeness, not arbitrary ambient extension or residual NEC.
6. [Kontou–Olum](https://arxiv.org/pdf/1507.00297) — p. 3 §II (3)–(5), Theorem 1: isolated parallel tube, geometric null convergence and curvature derivative bounds, free minimally coupled massless Hadamard scalar, uniform negative test. None follows from these spectral caps.
7. [Brown–Cassidy](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712) — **Unchecked**: APS returned 401. I also lack equation-level checks for Fischetti–Hartle–Hu, Starobinsky and Anderson I/II. No use of abstracts as evidence.
8. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) — pp. 5–6 (12)–(15): dimensional $+12$ row and local variation ambiguity. Convert action/trace sign before comparing a Lorentzian stress.
9. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4) — pp. 6–8 (2.2)–(2.11): Dirac normalization, vector prescription and finite action ambiguity. A different regularization does not change the Euler weight.
10. [Simon](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) — scan, journal p. 3730 §§V–VI: non-Taylor modes are discarded with the perturbative constraint, not under every possible classical assignment.
11. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002) — pp. 7, 13–14 (2.6), (3.6)–(3.11): reduced radiation FRW equations assume the order counting, not a theorem for large independent classical couplings.
12. [Santos et al.](https://arxiv.org/pdf/0708.0411) — pp. 2–3 (3), (5), (8)–(10): effective-fluid inequalities divide using a positive derivative assumption; translate signature, do not infer that floor here.
13. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786) — p. 5 (2.2), pp. 9–11 (3.3)–(3.9): Majorana count and horizon regularity fixing slice radiation, unlike this positive-radius throat.
14. [Ayón-Beato–Hassaïne](https://arxiv.org/pdf/hep-th/0612068) — p. 5 (16)–(17): wall-coordinate precedent after aligning null cross term, not the shifted local source.
15. [Bachelot](https://arxiv.org/pdf/1601.03682) — pp. 30–31 VII.2–7: opposite signature and scalar-flat bubble comparison, not our nonzero throat scalar.
16. [Mehdizadeh et al.](https://arxiv.org/pdf/2509.04049) — pp. 3–4 (8)–(11): static spherical, vanishing classical source, not a dynamical de Sitter slice realization.
17. [Pinamonti](https://arxiv.org/pdf/0806.0803) — pp. 3–4, 6–8 Definitions 1.1–2, Lemmas 2.1–4: orientation/time-orientation preserving causally convex conformal embeddings of globally hyperbolic regions; conformal Klein–Gordon propagator and Hadamard transport, not absolute stress transport.
18. [Chamblin–Gibbons](https://arxiv.org/pdf/hep-th/9909130) — p. 2 (3.2): wave geometry, no identification of the anomaly or shifted matter.
19. [Carlson et al.](https://arxiv.org/pdf/1607.01699) — pp. 12–13 (2.5)–(2.15): their cubic-label tensor has $tt$ entry $+3H^4$ in flat FRW, opposite our $H^{(3)}_{tt}$; retain independent radiation data in general.
20. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353) — p. 1 Theorem 1, pp. 4, 8 conventions and proof: timelike geodesic completeness and GH of the smooth spacetime, not a single complete congruence.
21. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98) — p. 2 (1)–(3): Lorentz-invariant conformal coordinate precedent with opposite signature.
22. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020) — p. 14 (24)–(25): formal entropy expansion comparison, not a null splitting theorem.
23. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058) — p. 4 Theorem 1.6(i), p. 16 (4.7), pp. 19–20 proof: printed weighted-completeness proviso does not name finite five; proof passes through conformal completeness with measure $f\,d\lambda$ here.
24. [Galloway](https://arxiv.org/pdf/math/9909158) — p. 16 Theorem 4.1: complete null spacetime, global geometric null convergence and a null line. No replacement of Ricci by $D$.
25. [Kontou–Sanders](https://arxiv.org/pdf/2003.01815) — p. 28 (83): energy inequalities for the assigned tensor; improvement terms matter, not a guarantee for arbitrary splits.
26. [Lobo–Oliveira](https://arxiv.org/pdf/0909.5539) — pp. 3–4 (19)–(21): derivative sign matters under division; these are static wormhole equations.
27. [Martín-Moruno–Visser](https://arxiv.org/pdf/1702.05915) — pp. 5–7 (2.9), (2.11), (2.16), (2.18): type-I/II tests require the causal assignment of the normal and the flux sign. A nilpotent wave cannot be tested by eigenvalues alone.
28. [Podolský–Beláň](https://arxiv.org/pdf/gr-qc/0404068) — p. 3 (8), (11): Kundt coordinate precedent, not a completeness proof for these cuts.
29. [Podolský–Prikryl](https://arxiv.org/pdf/0812.4944v2) — p. 6 (33)–(35): conformal wave coordinate change, not the shifted stress law.
30. [Ling–Ohanyan–Woolgar](https://arxiv.org/pdf/2510.26675v1) — pp. 9–12 Theorem 3.1(i), (3.8)–(3.11): finite positive excess one here, ordinary null completeness; in backward reciprocal comparison use the weighted expansion consistently rather than mixing its rescaling.
31. [Li–Wu–Yu](https://arxiv.org/pdf/2004.02080v2) — p. 5 (2.12)–(2.15): static comparison after coefficient conversion, not stability in this fourth-order equation.
32. [Gohain–Bhuyan](https://arxiv.org/pdf/2404.01355v3) — pp. 3, 5–6 (6), (7), (25) versus (28): use the static lapse/Friedmann equations for the stiff $|\beta|/2$ radius squared and $6/|\beta|$ density, not a perturbative stability inference.
33. [Wen](https://www.alphaxiv.org/abs/2612.negative-energy-self-consistent-null-lines.pdf) — version 1.2.0, pp. 1–5 (1)–(7), (9)–(13), (19)–(20), A1, B1–2; pp. 13–14 S27, S29–32. Fixed $\bar G$ scaling, finite Maxwell rectangle versus periodic complete family with two Maxwell and one Dirac field per copy, transverse area $3\bar G$ at the flat ends, changed zero modes. These are not just different box conventions.
34. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2) — v2 p. 16 Proposition 7 and pp. 17–18 (C.4)–(C.5): bounded positive scale above and below and bounded Hubble data, and a separate spike example; no A08e residual limit.
