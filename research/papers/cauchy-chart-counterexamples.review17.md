# R20 · Independent correctness review 17

<!-- review: correctness 20f98017e6050f8c4167fbe2cd5adf7ac245d7ebd13d50b0cf25efb1795c5403 -->

## Abstract and decision

**Agent verdict: the three chart theorems and the new analytic tests pass. Hold submission.** This is a correctness review of [v9](cauchy-chart-counterexamples.md), not peer review. I computed the SHA-256 in the marker. The counterexamples have strictly negative **Einstein-total** averages, with residual WEC for $\alpha<0,\ r=\beta/|\alpha|\ge1$ and for $\alpha\ge0,\ \beta>0,\ 15\alpha^2\le\beta^2+\alpha\beta$, and residual NEC only on the AdS lens at $\alpha=0,\ \beta<0$. None passes the $9/11$ amplitude and $10^{-2}$ relative scalar-Hessian tests; in fact each fails both. The compensated vector example changes the assigned sum, not the total, at $r=31/9$.

**Separate result, not in v9:** both off-neck contacts and the two average thresholds in A07i.3m–q pass independent outward arithmetic. At $r=76/5$, $a_q/A=-76/795$ I obtain residual DEC on both metrics, assigned-sum NEC on the cap only, and positive sum averages on both crossings. I checked the cap signs uniformly over its allowed parameter interval, not just at one small cap. No quantum state follows. See §§5, 8 below.

1. **R20v9M1 — open, §6, release hold.** Public inputs and local receipts are not a clean independent replay. Resolve the historical manifest warning, actual dependency contents, checker versions and missing pre-backfill sequence; preserve gaps explicitly. Reconcile an independent physical-relevance report and calculation on **these bytes**. Obtain an actual **human specialist in quantum field theory on curved spacetime before submission**, particularly for state transport, finite prescription, matter and validity. No prior recommendation transfers.
2. **R20v9M2 — optional strengthening, §3.4 last paragraph.** The timelike-completeness hypothesis of [12] is not merely unverified for the full shifted wave: it is false. See §3 below. This does not settle continuous extendibility. No change to the stated $C^2$ conclusion.
3. **R20v9M3 — scope guard for any transfer of A07i.3m–q.** Distinguish a contact radius, the two leaves at that radius, an average zero and the first zero of the subtracted coefficient. Keep the field threshold in $a_q/\beta$, not $a_q/A$. At the compensator's zero it passes all four tests. Use distinct moment and allocation letters rather than overloading the draft's mixed Ricci and cap function. These are not objections to (20) or requests to add the journal to the theorem.

## 1. Evidence and notation

I compared the supplied revision with [v8](https://github.com/benbromhead/alcubierre_metric/blob/09422c6ca6397c0f983e9f381effc772b9cb1c61/research/papers/cauchy-chart-counterexamples.md), also the original checkout, SHA-256 **d6c474055ddca6370a8f8cfd910b84dbcdbbab8c4f0a77fa5797d9b7c5f456c6**. Public v2–v7 texts at the §6 pins 73387c73, a1d557c7, c1b15f5d, e0714ad1, fd14648b, e640c811 hash in order to 8d43cbdf2bfc, 31ceb7f62550, 94d748ebf8d8, 1593bded85df, 5044d0a0b4fa, e5a502844497 (SHA-256 prefixes hereafter). The earlier becb7dc8d90a is reported, not an independently recovered v1 here. I started with [5](cauchy-chart-counterexamples.review5.md)/[6](cauchy-chart-counterexamples.review6.md) then tracked the requests through [15](cauchy-chart-counterexamples.review15.md)/[16](cauchy-chart-counterexamples.review16.md). These six pairs match the originals, in order: b8c73adef0/5af7e2dc8f, e1f7b3bd59/f3619a0451, 515d5da8cf/428f552d12, b7a3729fd4/29ce2ad4ca, 4dae21ceee/0ecd9f4ee0, d9decd8ae2/27f722682c.

Request records: [002](../../logs/002-six-draft-review.md) 4003a69e8c58, [003](../../logs/003-review-requests.md) f7b883ed0645, [v8 closeout](../../logs/20261230T130002Z.md#cauchy-chart-review) 847eb39d3684, [E4](../../logs/20261230T140002Z.md#L65) 250f80149ec7 and [E5](../../logs/20261231T030002Z.md#L283) 9df1f7644748. I treated these as leads, not validation. Equations and [1]–[13] use v9 numbering; [14]–[15] below are additional primary comparisons. The signature is $(-+++)$.

| Symbol | Meaning here |
|---|---|
| $G,Q,D$ | Einstein total, prescribed model correction, residual $G-Q$ |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | (17) scalar vacuum prescription, finite gravity term on the right, $D+Q_{\rm vac}$ |
| $A,r,\mu,b,w,Z,S$ | $-\alpha,\beta/A,\sqrt{8/A}$, throat radius, $\log\cosh(\mu x),3/2+w,e^{-2w}$ |
| $q_A,Q_q,T_q$ | allocation $a_q/A$, field polynomial (20), assigned sum $D+Q_q$ |
| $g_+,B_+,k_+$ | positive throat magnitudes $8(Z+1)Z^2,B_+,128(Z+1)S$ called $g,B,k$ in the journal; no metric meaning |
| $M_t,J_t,C_t$ | three positive half-crossing moments of A07i.3o |
| $a_D,d_D,y_D,z_h,J_D$ | $\alpha/\beta,1-3a_D,\cosh^2\chi,\sinh^2\chi,\tanh\chi\,h''$ on (12) |
| $\mathfrak z,w_c,b_c,e_c$ | variable cap radius (not the cutoff), its excess over $3/2$, $20-w_c$, cap-profile parameter (zero on exit) |

## 2. Request dispositions on v9

| Request | Disposition, limited to R20 |
|---|---|
| R20M2/P4, v2M2/P2, v3M2/P3, v5M1, v8E3; S08e/S10e | Local fixes pass: §1 key and numbered references, $t,z,z_P,\tau_F,\xi_{\rm int}$ distinct, $V$ not $\tilde v$; $d\tilde v$ need not be null. L672 inserts the thin space preventing a Markdown link. Source checked, not two rendering engines or series-wide typography. |
| R20M3/P3, v3M1, v4M3/a, v5M2; R2–3, S10b | Pass abstract, §§4.2–3. Three dimensionless regimes, unit choices, joint test including scalar zeros. No arbitrary-boost, all-orders or other-family bound. |
| R20M4/P5, v4P3/a/b, v6P1, v7M2 geometry, v8E4; R4, R6, R11b, S01b, S02a | Pass §§2–3.5. Proper open image, some incomplete rays, enlargements and two regularity levels distinct. A07h.1c–i and A07l.12/15d/16 concern these fixed metrics only. Full Lorentzian de Sitter fibers do not resolve a spatial hemisphere problem. |
| R20P2/E1, v2M1/P1/P2.1, v3P1/P2, v5P1; R5, R11a, S02b, S03c/d | Pass §§4–5 under the stated convention: [1] (3.8), not (3.9); wall operator, scalar obstructions, physical quartic, state versus stress versus control. |
| v3M3, v4P2b, v5P2/P2.1 | Pass §§4.1, 4.4. DEC threshold includes equality. Reject report 8's two linear terms. Vacuum upper bound and traceless pressure sensitivity rechecked below. |
| v4M3b, v4P2/a, v6M2, v7M2 stress, v7P1/P2, v7E2, v8E1/E2 | Pass (17a)–(19), including A07l.17g–j. Five, not six, simultaneous tests. Actual tangent, exceptional generator, observer field and weighted integral distinct. No stronger off-threshold counts inferred. |
| v7E3, C13.1–4 | Plane, proper time and exceptional sign incorporated. Keep projected trapping and the separate shooting precision outside the claims; I did not certify that numerical enclosure. |
| v8P1 | Incorporated, pass (20) and §5; same net law, not a measured flux or vector state. |
| R20M1/P1, v3P3, v4M1, v8P2; R14a–c, R19a/a.1/b, S08a–d | Pass §5: Om defined **before** (5), first derivative there, not Qf. No use of insufficient weighted-splitting premises. |
| v4P1, v7E1, v8E5; R7, R9, S02c/d/d.1, S10a/c | Pass §5. Pinned A02 v7, tilt and clock qualification. Cauchy product independent of AdS. Preserve non-FRW work with Track B, not a fourth wave, new WEC priority, optimized general ceiling, propulsion result or discovery method. Keep P05 separate. |
| R22v4M1/P1, R24v5P3/E6, R24v6E6; R20v9E1/R22v6E3/R24v7E3 | Neck obstruction and assignment checks pass, with the new contacts **separate** below. No transfer of cap threshold or formal completeness. |
| v3M4, v4M2/P4, v5P3, v6M1/P2, v7M1/P3, v8M1/P3; R1, R8, R11c, S11–12 | Partial/open per M1. S12b gains a real metric reduction; no independent execution of the manuscript block, comparator or historical chain. S12a/c: only this role. Other sibling requests including R19c–f, S01/03–05 and S10 consolidation remain with their owners. |

## 3. Mathematical attacks on the three charts

**Throat.** Contraction of the warped connection gives mixed normal and common tangential Ricci entries $-3b''/b,\ 2(1-b'^2)/b^2-b''/b$. The Hessian entries are $R'',KR'$. Thus the normal-minus-slice differences of $G,H^{(1)},H^{(3)}$ are $-2Y,2(R''-KR')+4RY,-4XY$. The normal $H^{(3)}$ entry is $3X^2$. This reproduces (3) with density minus the slice entry and $p'=-3K(p+E)$. In (4) the pressure bracket stays positive even discarding $rS$ and the nonnegative last term. The two cases at $r=1$ use $B(0.27)>0>B(0.28)$: the cubic tangent gives discriminant $-3762767559/10^8$, and clearing the upper exponential bound on the negative-$B$ side gives positive shifted coefficients. Larger $r$ adds nonnegative density. Conservation alone gives $3(\widehat E-\widehat p)=(2Z-2)\widehat p-Z\widehat p_w$; the sign of the derivative of the required $r$ reverses exactly once since $A_*/w^2$ increases from negative to positive infinity. The displayed geometric tail factor $16/210$ exceeds $(1.46/21)/(1-1.46/22)$. I accept the resulting $8.450481829<r_*<8.450481834$ as a bracket, not the rounded extremum; $r=2,w=1/2$ refutes the neck-only test.

The bounded-speed argument uses $\zeta$ onto, not bounded $x$ at fixed coordinate time on the whole slice. Comoving crossings have $d\lambda=b\,dx$ for unit positive normal momentum, negative integral $-2\int Y\,dx/b$ and exponential integrability. Nonzero planar transverse momentum gives finite past product time and bounded $\zeta$, hence finite physical cost. On the full fiber the straight conformal images are achronal; zero normal momentum gives zero contractions, other signs give the same integral times the magnitude of the momentum. At bounded global time both the sphere direction and $\zeta$ converge. The positive radius floor bounds the normal speed and fiber parameter change on any finite affine segment, even timelike, by the two first integrals of §2. Fiber completeness and smooth normal continuation now give [12]'s hypotheses, not merely a null line. This proves the full-slice $C^0$ claim only.

**Waves.** The cap derivative inequality for negative $j$ follows from $2j^2a_c\le2m_cd^2$; for positive $j$ use $a_c\ge2j$. Squaring the transverse chain term costs at most $4d C_d^2$. Both signed cap differences increase weakly, bounding the log ratio on a bounded-clock tail and keeping both clearances positive there. Cauchy–Schwarz gives transverse variation at most $\sqrt{2\Delta s\Delta v}$, so the limit is interior, also in the reverse direction. Every complete image must be a whole straight line by the floor on $U$. Bounded lens $v$ and the two shrinking caps select precisely the $v=0,\xi<\log 2$ sheet. Strict timelike increase of $v$ protects it even in the full space. The affine integrand times $ds$ is $2UU_{ss}ds$, compactly supported; nonconstant $U$ gives the strict negative square in (9). A vertical null segment instead exits regularly at finite length. No timelike path has infinite proper time both ways in the lens: otherwise both $s$ tails are unbounded and the cap limits contradict strict increase of $v$.

The nilpotent block must be retained. In (10) the derivative of the mixed algebraic polynomial at $UB_0''-3B_0'^2$ gives the overlap term $-4\beta h'' B_0''$. The transverse divided difference gives $2(1-L^2B_0'^2)UB_0''$. On the AdS side $D=3g/(2L^2)$ has negative density. Outside the lens an open sign-preserving enlargement can lose compact diamonds, whereas the full continuation fails NEC precisely for $|s|<3^{-1/4},\xi>\log2$. Cap crossing alone does not fail it. The past ray $t=\xi=s$ has finite cost in the exact AdS tail and a regular local horizon limit; no all-null or further achronality result follows. In (12) the raised $\ell^2$ squares to $Z_D$ times itself and annihilates the null block. Its trace and Hessian give $R=12b_D-6Z_D$, $\Box R=-12b_D Z_D$. The $ds^2$ coefficient of $D$ is $2J_D[1-(4\alpha+2\beta)b_D]$. The remaining terms satisfy $d\rho_D=Z_D dN_D-N_D dZ_D/2$ and (15) including equality. Just below the sector, $3<\beta/\alpha<(\sqrt{61}-1)/2$, the negative vertex is reached on a static slice, not an excluded coordinate value.

On either full wave any nonconstant $\xi$ reaches the negative end at finite affine length; on (12) both ends have $R\to-\infty$. Constant-$\xi$ lines are complete, including vertical generators. Four short signed steps with independent null initial directions give open broken-null classes by the inverse function theorem at $C^2$ metric regularity. A first exiting segment in a connected equidimensional extension of full (12) contradicts the curvature divergence. **M2:** start instead in $s=t>1$, $z=y=0$, $\xi>0$ on (12). In the static region take unit timelike data with conserved $E_t=\dot t/U^2>1/\kappa$, zero longitudinal and $y$ momenta, $\dot\xi>0$. Normalization gives $\dot\xi=U\sqrt{E_t^2U^2-1}$. The geodesic remains on this static side and reaches $\xi=+\infty$ in finite proper time since the reciprocal is $O(e^{-2\xi})$. This countertest to timelike completeness does not rule out other complete timelike orbits, nor does it imply a continuous extension.

**Recuts.** Convex interpolation at fixed Minkowski time closes inside one compact intrinsic diamond **only for internally joined endpoints**. A null rotation removes $y$ tilt and preserves $U$. The short vertical step forces both transverse excursions of order $\sqrt{a_w\varepsilon_w}$ on the static ends, not large curvature on a particular retained line. For (10) a timelike link between two such lines leaves strictly positive spare $v$ even charging the original $y$ motion. The central forbidden detour costs $O(a_w^{-1})$, a contradiction. Locally, any positive rotated height in the intrinsic neighborhood is timelike from a sufficiently early line point via a diamond; reverse for negative height. Thus local parallelism rather than equal offsets or a global plane. Removing the two causal shadows of $K_w$ attains the envelopes: the source is closed and transverse displacement bounded for bounded targets; causal convexity gives compact diamonds. The largest connected central width is $(\log2-\xi_0)^2 3^{1/4}$, not a proper length. A changing-$s$ line surviving residual NEC at the corner necessarily samples the negative density. Changing the metric, as in the product, evades that argument.

**Static audit of §6.1.** I did not run any supplied code. Reading L876–1004, the reciprocal-letter derivative includes the needed minus sign and square; the connection uses the inverse metric, Ricci contracts first/third curvature slots, the second scalar derivative subtracts the connection, and the divergence is $\partial_iD^i{}_j+\Gamma^i_{ik}D^k{}_j-\Gamma^k_{ij}D^i{}_k$. The two arrays called h1 and h3 represent $2H^{(1)}$ and $12H^{(3)}$ with an index raised. Thus the target is $12q$ times the mixed residual with the **local code multiplier**, not $12$ times an unscaled target. Throat $q=4$, $W=2w$, $A=8$ gives $4E$ from the integer coefficients. Corner $q=2$ restores $p_\xi-N_\xi$ and retains $(D^v{}_s)=-2Uh''$ on the right join, not zero on a general extension. Shift $q=2U^2(1-t_D^2)$ is constant under both chain derivatives, $q\beta=1-4\alpha b_D$; setting the pulse jets to zero leaves precisely the static transverse projector. These jet identities do not certify signs, smooth gluing of arbitrary profiles or causal charts. The printed execution remains the author's record.

## 4. Signs, scales and sources

Global tests in NEC/WEC/DEC/SEC order. 1 means everywhere, 0 failure somewhere; “?” means not identified by this model. In all three cases the negative average gives a negative total event and $Q_{kk}\le G_{kk}$ there on the original chart, so the failures persist on enlargement. SEC also implies NEC by a null limit.

| Geometry | $G$ | $Q$ | $D$ | $Q_{\rm vac}$ | $Q_{\rm grav}$ | $\mathcal M$ |
|---|---|---|---|---|---|---|
| Throat, planar or full | 0000 | 0000 | 11(iff $r\ge r_*$)0 | 0000 | 0000 | 1000 |
| AdS lens / larger sign-preserving chart region | 0000 | 0000 | 1000 | ? | ? | ? |
| AdS full | 0000 | 0000 | 0000 | ? | ? | ? |
| Shifted lens or full | 0000 | 0000 | 1100 | 0000 | 0000 | 0000 |
| Separate product in §5 | 0000 | 0000 | 1101 | ? | ? | ? |

The last three columns use only the specified scalar allocation where available; actual independent quantum matter remains unknown. The throat has cubic density versus quadratic pressure in the tails; the AdS switch has $N_\xi>2p_\xi$ near its flat end; the shifted residual pressure minus density is negative at $\chi=0$ and positive for sufficiently negative $\chi$. This checks the non-NEC rows independently of the integrals. The forced static excursions preserve the two residual countertests even on recuts retaining a changing-$s$ line. With independent traceless pressure $p_c/b^4$, the added tensor has 1101 for positive $p_c$, 0000 for negative, 1111 for zero. The compensating residual fails NEC for positive $p_c$ by tail dominance; for negative $p_c$ it keeps WEC but fails DEC, SEC exactly when $2|p_c|/3\ge\sup b^4(E-p)$. This is not a state-existence result.

**Simultaneous tests (L555–628).** Subtracting the connection from the scalar second derivative gives the $H^{(1)}$ coefficients on $e_D^2,ds^2$ equal to $24Z_D(b_D-3Z_D),-48b_DJ_D$. In particular $\mathcal M$ still has dust $12\beta b_DJ_D$, not zero. Necessity of the two null inequalities follows by setting $ds(n)=1$ and varying the transverse slope from cancellation to arbitrarily large absolute value. Boosts fixing the unit spacelike axis send the dust to zero as a limit in the closed cones. Thus given NEC the WEC test is the sign of the dust-free density and DEC/SEC compare twice that density with the spacelike coefficient in opposite directions. The finite term's spacelike coefficient is always negative; it is **not** one of the following five.

For $G,D,Q,Q_{\rm vac},\mathcal M$, common NEC is $J_D\ge0,\ z_h\le2a_D/d_D$. Common WEC is equivalent to WEC of $Q$ since the other independent summands already pass on that region. In particular the density of $Q$ at $z_h=2$ is $33a_D-12<0$. The model DEC polynomial decreases up to its NEC limit (derivative there $-2+2a_D$) and at $1/5$ equals $(12a_D-9)/25<0$. Thus its allowed $y_D$ is below $6/5$, before the vacuum endpoint $\sqrt{3/2}$. For the sum the polynomial takes $-1/2+a_D(4\sqrt{3/2}-11/2)$ there and $(1-a_D)/4$ at $3/2$, the total endpoint; for the residual it takes $-3(1+a_D)/4$ at $3/2$ and 1 at 2. These increasing polynomials establish the strict order. Hence common DEC iff model DEC, including $a_D=z_h=0$ where $Q=0$. Common SEC needs $J_D\ge0$ and the interval from the residual threshold to $(1-a_D)/d_D$; substituting the latter gives $(25a_D^2+7a_D-2)/d_D$. There is exactly one permitted $y_D$ at $a_D=(\sqrt{249}-7)/50$, none below; the static lens realizes all necessary radii. A single $y_D$ is not a single event.

Equation (17b) separates general directions from line tangents. On the tangent, $P_n=h'^2$, simultaneous positivity for total, vacuum and sum follows at $s_c$; for negative signs use zero for $\xi>-1/e$, otherwise $s\to1^-$ where $h'^2/h''\to0$ and $\tanh\xi<0$. For $Q$ the exceptional $\alpha=0,\xi=-h(s_c)$ gives $J_D\le0$ and nonpositive slope coefficient everywhere; moving a zero of $\chi$ away from the inflection restores a simple sign change there at zero $\alpha$. At the endpoint offsets the positive dust sign near the edge or the center beats the quadratic vanishing of the negative coefficient. This verifies the exception rather than transferring a three-tensor sign test to $Q$.

**Averages.** On a fixed-offset generator $k=U^2l_w$; changing to unit incident energy divides the integral **once** by $U_{\rm in}(1+m_y^2)/2$. The field $U\partial_t$ sees energy $U/U_{\rm in}$, with log derivative $UU_s/\mathcal E_{\rm in}$; the squared rate integrates to minus half the normalized total, not a net frequency shift. Integrating $2(12b_D-6U^2)UU_{ss}$ gives $(36U^2-24b_D)U_s^2$ under the integral. Subtracting the residual from (18) leaves the vacuum kernel $2z_h^2-2z_h-1$, negative at zero offset, positive at $-2$. At $\beta=4\alpha$ the sum kernel is proportional to $z_h(3z_h-1)$; the band $15/16\le-\xi\le19/20$ stays in $1/3<z_h<1.21$ and $f_{\rm shift}>0.895$. At $-1$ its minimum exceeds $0.809$. A positive linewise floor suffices for the log-square subtraction, making the divided sum negative even there. No positive global floor survives. The variance bound in §4.4 uses a positive lower weight on squared deviations **before** taking the infimum, not a difference of separately lower-bounded moments. The two exponential integrals give $L_4^*-(L_3^*)^2/L_2^*$; even the stated coarse estimates give variance $>1/160$. At the minimizing ratio the second derivative is bounded below by $12/160-14/200>0$. This proves uniqueness at threshold only, not a zero count at other tunings.

On the throat I recover the linear terms $1586,-1824$ in (19) independently in §8: subtract $g_+$ from $B_+$. The exponential-series initial quadratic has negative discriminant and positive leading coefficient; all subsequent coefficients are positive. Thus the scalar-assigned sum is null-positive on crossings. In the vacuum integral, replacing $(Z+1)/Z^5$ by its value at 2 raises the integrand on **both** sign intervals. The integrals of $S,S^2$ are $2,4/3$ on the full $\mu x$ axis, giving the stated upper bound $-\beta\mu^4/8$. A negative vacuum integral with positive sum and negative total is consistent: the finite term is negative on average.

**Regime.** $B_*=\max(|\alpha|,|\beta|)$ in the specified orthonormal frames, including the Hessian-zero rule. In (2), scalar/spectral amplitudes $32/3,16r$, normalized second derivative $32r/3$ at zero, width $\sqrt{A/8}$, minima $-23/9,1-64(r+1/2)/9$ for $f,F$. In (10) on the lens $f=1,\min F=0$, wave spectral amplitude $3/2$. The frame pulse $-4U/e$ at zero and rate $6U^2-2U/e$ do not measure the scalar Hessian. Rather $R_{\varrho\varrho}/R\sim(\xi_*-\xi)^{-4}$ on the static transition, also forced on cuts. In (12), simple amplitude $3\beta b_D>9/11$, derivative ratio $2\beta b_D$ at zero argument and nonzero box at $Z_D=2b_D$ where $R=0$. Width scale $1/\kappa$ at the center; $\min f=\min F_\ell=1-2\alpha b_D$, $\min F_s=2\alpha b_D$. Generic rank two after subtraction of the only triple eigenvalue excludes the restricted single $F$. No propagator test is implicit.

**Dictionary.** In $\hbar=c_{\rm light}=1$, $\ell_P^2=G_{\rm N}$, physical stress equals the normalized tensor divided by $8\pi G_{\rm N}$. Tracing gives $\alpha\Box R-\beta E_4/2$. Per $\ell_P^2/(360\pi)$, real/Dirac/vector weights are $(1,6,12)$ or $(1,6,-18)$ for the field box coefficient, $(1,11,62)$ for Euler; two Majoranas per Dirac. The $\alpha_0R^2/2$ term adds $+\alpha_0H^{(1)}$ on the physical stress side, so net $\alpha=a_q-48\pi\ell_P^2\alpha_0$. Emulation and compensation have opposite signs. For scalars alone, throat tuning $n_0(1+1/r)/(17280\pi^2)$ gives squared radius and squared width in Planck units $n_0/(1280\pi r)$ and $n_0/(2880\pi r)$; both quoted central curvatures are below Planck iff $n_0>5760\pi r$. No nonnegative list gives negative $\beta$. On (12), $(1-a_D)n_0/(17280\pi^2)$ gives central $R\ell_P^2=1080\pi/n_0$ at zero $\alpha$, $720\pi/n_0$ at $\beta=4\alpha$, without controlling the ends.

At fixed pure vector count and $r=31/9$, $A=n_1\ell_P^2/(20\pi)$. Both throat neck curvatures are sub-Planck iff $n_1>320\pi$. Switching $-18\to+12$ adds $n_1/(576\pi^2)$ to $\alpha_0$ to keep the law fixed. In (20) $q_A=-1\to2/3$, the sum neck difference $-45/32\to185/96$, new density $-167/48$, $\min f_q=1\to1-160/27$. Global rows for the sums 0000 then 1000; finite term 1111 then 0000; fields 0000 both, still negative on average (second field weights $6/31,25/31$ on the scalar polynomial and pure Euler). $G,Q,D$ unchanged. This is not switching physical states. Uncompensated $+12$ instead gives the shifted-wave ratio $31/6$ where the finite term vanishes and the sum is the total.

The classical reconstruction for (2) has $\mathcal V_{,\psi\psi}/\mu^2=1-2/w+O(w^{-2})$ against an exponentially closing field gap; $C^2$ but not $C^3$ extension follows. For (12) the field spans the real axis, $\mathcal V\sim-\psi^4/(16\delta)$ and physical quartic $-\pi G_{\rm N}/(2\delta)$. For (10), vanishing contractions on the tangential null cone force a single canonical gradient transverse; uniqueness from the flat constant data would contradict the positive switch margin. These tests concern $D$. Scalar vacuum transport instead uses the causally convex exterior of the origin's double cone, then the expanding half-space, or the full shifted space then the causally convex lens. The time-reversing planar coordinates are not a second vacuum prescription. Inverse test weight three gives the two-point multiplier $\Omega^{-1}$ per argument. The local cutoff extension of $\log\Omega$ preserves the point-split input near the point. This supports the conditional use of [4] before projection; neither a trace nor the existence of a transported two-point function fixes finite gravitational terms.

## 5. Journal only: A07i.3m–q

[First 59 lines, including final LF](../../logs/20261231T040002Z.md#L1-L59) SHA-256 **8012ef2b6a6ff90e18624aad6a7572047e23a8957575cc850d86006c955a60e1** (matched). No extra traceless load. The following is not a revision of v9 or a Lean result.

**.3m–n.** Multiply mixed normal-minus-slice entries by $32b^4/(AS)$. The entries of $G,-AH^{(1)}/6,AH^{(3)}$ are $-g_+,B_+,k_+$, respectively. I used $R=-6\mu^2 S(Z-1)/Z^2$ and differentiated before any substitutions. For $a_1=Z-2(Z^2-1)$, $a_2=Za_1'-(2Z+3)a_1$, I get
$$
B_+=64\{(1-S)(a_2-a_1)+SZ a_1+2S(Z^2-1)\}.
$$
The assigned sum, field, compensator have differences $(1+q_A)B_+-g_+$, $q_A B_+-rk_+$, $-(1+q_A)B_+$. As $B_+-g_+>0$, the two quotient minima really do determine the global NEC thresholds. The derivative numerators in §8 have combined constants $-20832,-624$ and all higher coefficients positive: only degree one in row one and degrees one to three in row two even require checking negative contributions. Each stationary point is unique and simple. The two positive $w$ values lie respectively in $(65416236650,65416236651)10^{-12}$ and $(38389302813,38389302814)10^{-12}$. Thus, with equality allowed,

* $T_q$ passes NEC iff $q_A\ge q_N$, $-0.095458175077\le q_N\le-0.095458175014$;
* $Q_q$ passes NEC iff $q_A/r\ge p_N$, $5.417004353948\le p_N\le5.417004354315$.

Each gives two opposite normal leaves. Neither assigned tensor has global WEC, DEC or SEC: below contact NEC fails, otherwise neck densities $-(37+28q_A)/16,-28q_A/16-7r$ are negative and the pressure-minus-density cubic coefficients $-(31+32q_A)/4,-8q_A$ are negative. The compensator is 1000 for $q_A<-1$, 1111 at $-1$, 0000 above. Both free-list conventions give $q_A/r\le1$ for nonempty lists.

**.3o.** On each half use $y=|\tanh(\mu x)|$. In units of the common positive normalization the magnitudes for total, integrated box and integrated Euler have densities
$$
m_t=(Z+1)/(4Z^3),\qquad c_t=16(1-y^2)m_t/Z^2,\qquad j_t=(Z-1)c_t .
$$
The Hessian boundary term vanishes at each end, including the symmetric center. The second replacement uses $AR/3=-16(Z-1)S/Z^2$ **under integration only**. All three decrease to zero; for the only nontrivial one, $2Z/(Z^2-1)-5/Z-2<0$ for $Z\ge3/2$. §8's independent left/right bounds give $-0.6467359546\le M_t/J_t-1\le-0.6466697112$ and $1.7165856211\le C_t/J_t\le1.7169736327$. The sum integral $(1+q_A)J_t-M_t$ and field integral $q_AJ_t-rC_t$ each increase through zero, separately from NEC. The subtracted coefficient loses its positive floor already at $q_A=-23/32$; for $q_A<-1$ its infimum is one, not attained. Noncrossing full-slice lines vanish identically.

**.3p.** For the physical null difference $N=\psi_x^2$ a quadratic contact requires $\psi_x=0,\ \psi_{xx}\ne0$. Differentiating the smooth scalar equation gives $N_{xxx}/N_{xx}=3\psi_{xxx}/\psi_{xx}=-9K$. For $N\propto SW/Z^4$ the normalized defect is $W'''/W''-6-3/Z+3S/(1-S)$ in $w$ derivatives, keeping the allocation constant. I obtain $W''$ near 5954.59 and 35989.31, defects enclosed in $[13.005694,13.005695]$ and $[29.143464,29.143465]$. The field computation divides out $r$. The defect survives reflection; neither contact admits this smooth one-field realization, even locally. This says nothing adverse about the residual scalar.

**.3q.** The list gives $35-36=-1,\ 35+124=159$, $A=795/76$ field units and $\alpha_0=(795/76-1)/(17280\pi^2)$. Thus $q_A=-76/795<q_N$ but above the throat average transition. On the cap $76/719<0.106$ and $(719/795)1.18450>1.071$. I independently find $0.106<\inf\rho_N\le0.10629047$ using all active radii, with a point upper bound rather than a sampled minimum, and verify cap DEC at $r=76/5$ throughout $0<\epsilon\le1/50000$. The cap sum is 1000 (negative turn density, SEC fails on the pure cap); throat sum 0000. Both residuals 1110; fields, compensators, model terms and effective totals 0000 on both. Each crossing gives positive assigned sum, negative total and field. Zero-invariant-rate lines remain separate. No gluing or physical realization follows.

## 6. Comparisons and primary passages

**R19.** [A09b v7](frw-classification.md) 8ba4a7acba89, L99–115, 154–177, 926–934: I requires the two signs only on $Y_F>0$, with $\alpha>0$ on the whole axis. II uses $\beta+9\alpha\le0$ and global residual NEC for its monotonicity implication. At $H=-t^3$, $(\alpha,\beta)=(1,-9)$ the conditional test is empty but $N_0(0)=-12$, so Om increases there. At $H=-1$, both coefficients zero, Qf increases while Om decreases. Constancy, not monotonicity, implies staticity. For the independent splitting comparison one needs smooth full Euclidean slices, whole cosmic time, $\beta=0$, global $f>0,D_{nn}\ge0$, and two-sided completeness. All null geodesics then share $\int a\,d\tau_F$ up to scale and straight projections minimize on every segment, giving spacetime null completeness and a null line. Setting $v_f=(\log f)'$ in affine time, $\Theta=2H/a$, direct differentiation gives $(\Theta+v_f)'=-D_{kk}/f-\Theta^2/2-v_f^2$. The square estimate is exact up to $(\Theta-2v_f)^2/6$. The reciprocal contradiction on either infinite affine tail suffices; no inference that $\int f\,d\lambda$ diverges from positivity. One complete line on an incomplete chart would not establish splitting.

**Pinned companion checks.** I compared the five texts of R11/19/22/23/24 to the public files at [d1e9625](https://github.com/benbromhead/alcubierre_metric/tree/d1e9625b53fe7fa72f54e428a84e1256e0a23a9e/research/papers), matching the originals. [R11 v7](small-curvature.md) 852acfa7821e L476–516, 541–582, 643, 733–759: integrated divergence gives $H_\eta<-P$, with positive dust preserving DEC, unlike an NEC-only formal premise. The relative derivatives tend to one. At $31/6-10^{-4}$, $0.0008$, ceiling $0.01$, the target excess between 0.000058 and 0.000059 lies between the two analytic bounds $6\cdot10^{-5}/e$ and $2.5(0.0008)(0.109)$. Compensation removes the sign switch. At the two optima the distinct width 1.951676 is rounded. In the tilted cut the projected inversion is spacelike reflection times positive scale, preserving causality; the slope derivative is fixed by the cone square. The clock slope at fixed labels is positive. A $y$ tilt gives the negative quadratic tail in $q_{\rm cut}$; these complete directions are not open. At label 2.34 the two $v$ intercepts differ; multiplying the chart clock by $\sqrt{|\alpha|}(1+m_{\rm cut}^2)/2$ for incident normalization divides the average once. E5 resolved.

[R22 v6](null-complete-bag.md) c41d074e0bb6, (2)–(5), (7)–(10), (12)–(15), §§5.3–4, and [R24 v7](non-frw-anec-counterexamples.md) 4269cb3878d7 L590–596, 968–970. A neck isometry would preserve the unique spacelike Ricci line and thus its orthogonal leaf curvatures, radius and stationarity. Pure cap and exterior lack the line. The active turn has radius-squared times scalar $6+(9/2)(-801/400)=-2409/800$, versus $-3$ here. Thus even a neighborhood fails, independently of units. On both active branches use the absolute Jacobian; scalar derivative vanishes also at the turn. In R22's notation $M\le220679/299538$, retaining $0<w\le1/9$ in the positive piece gives $B/M>1.18450$ after subtracting $128M/50000$, and $(C-B)/8>0.081-0.036$. Thus the signs of $-M,q_A B-r C,(1+q_A)B-M$ follow, not the throat's numerical bounds. At the vector switch the finite piece goes from zero to $-5B/3$. The $r=8.5$ comparison uses R22's separate switch certificate (L427–462), not a sharp cap curve; I did not reproduce all those subdivisions. §8 independently tests the different ratio needed for .3q.

[R23 v7](frw-anec-classification.md) e394562d5e7a L384–410 and [normalized block](../../logs/20261229T120003Z.md#L214) 4914ca75e9b1: $u_P=C_Pv_P(1-v_P)$ loses the uniform floor, giving divergent reciprocal-square lengths at both ends but $-2C_P^2/3$ after integrating $2u_Pu_P''$. Inserting $g^{-1}\mathcal P=E_P-I/4$ yields trace $3-8e_2$. The model margins stay positive away from the null degeneracy; even near zero the $1/z$ frame growth is paired with $O(z)$ factors. At the horizon the $vv$ correction is proportional to $-e_L^P\lambda_P(1+W_Ph_P^2/(2C_P))>0$ while the Schur loss is quadratic. The boost bound is required before shrinking the diamonds. This and the compact middle justify the analytical WEC transfer, not the axis inequalities alone. Positive trace gives SEC, limiting transverse pressure exceeds density, midpoint Ricci amplitude $C_P(2+15\sqrt2/4)>11$. Projection from the spacelike Cauchy surface along vertical intervals gives the star-shaped spatial domain; [11] alone does not identify its topology. A transverse exit is regular and finite. No such WEC result follows by recutting (10).

Other checked hypotheses: [A08a](flat-frw-rigidity.md) a16904c0e739 L81–106 requires the common ceiling or $\beta\ge0,F_{\rm flat}=f-2\beta H^2>0$, not just $f>0$. [A07d](closed-frw-rigidity.md) fee2c88a4ead L37–52 requires its calibrated strip and both limits. [A01](anomaly-classification.md) c2f337d4b3e4 (2)–(3) has no Cauchy premise; [A03](positive-coupling.md) be56af70e385 Theorem 1 uses the closed case on ratios 10–28; [A04](open-vacuum-bounce.md) d7e0f38b0fc8 (2)–(3) tunes $\Lambda=-3\beta/\alpha^2$. G3 is open FRW. None supplies a classification of the spacelike or Jordan cases here.

**Primary texts opened at the following passages**, not abstract evidence:

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=5), pp. 5, 7–11 (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): same slicing and normal pressure conservation. Horizon regularity kills the state constant there; no such vanishing-radius argument here. Cutoff warning for negative integration constant neglecting the anomaly. Majorana counts; box weight in (3.8).
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4 (5): static areal shape function, not this dynamical slice radius.
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16)–(20): AdS coordinate change gives their profile $-2C_0''Y_0$ without their nonminimal equations.
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 7–8 (28)–(35), (37)–(38), p. 10 §V: mixed law $\bar H=-H^{(3)},\bar I=H^{(1)},\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$; do not use the already projected integrand as a tensor. Small localized example on prescribed geometry.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5)–(2.15): conformal vacuum on flat RW, $3H^4=-H^{(3)}_{tt}$ here, half-action and stress-side plus sign. Their effective parameters are not this draft's namesakes.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 (1), Condition 1 and discussion: printed strict positivity, complete achronal line, full ordinary plus induced stress, self-consistency and well below Planck. Not the tested local premise.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), pp. 9–11 following (2.9), (2.10)–(2.13): iterative reduction plus branch selection; the fixed-ratio singular scaling is not a regular perturbation.
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), §VII pp. 29–31 (VII.2)–(VII.7): opposite signature and $\bar R\bar g/2-\overline{\rm Ric}$. Here $b_H^2=x^2+a_H^2$ gives $Y=-2X$, $R=0$ and $D_{kk}=(1+2\beta X)G_{kk}<0$ far out.
9. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=3), pp. 3–4 Definitions 1.1–1.2, CLoc; pp. 6–9 (1)–(3), Lemmas 2.1–2.4: oriented globally hyperbolic domains, weights one and three, propagator and microlocal spectrum. Use the onto transformation after restriction, not a stress theorem.
10. [Chamblin–Gibbons v3](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2 (2.1)–(2.4), (3.1)–(3.2): with their second null coordinate $2V_w$, applying the homogeneous operator to $2\chi h''$ gives $-4Z_DJ_D$, not identically zero.
11. [Bernal–Sánchez](https://arxiv.org/pdf/gr-qc/0401112#page=2), p. 2 Theorem 1.1: smooth temporal splitting of a globally hyperbolic spacetime, not spatial topology by itself.
12. [Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4#page=1), p. 1 definition and Theorem 1: smooth time-oriented, globally hyperbolic and timelike geodesically complete. This is exactly the full throat comparison.
13. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), p. 7 (2.3)–(2.9): Dirac convention, $62$ Euler weight, $-18$ zeta/point splitting versus $+12$ dimensional regularization; use neither their Euclidean state nor their counterterm normalization.
14. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2#page=4), pp. 2, 4, 15–16, 20 (1.1), Theorem 1.6(i) and next paragraph, (4.5), Lemma 4.2(2), (4.7), proof before (5.4): printed finite $N=5$ clause versus conformal proof using weighted completeness. Do not silently assume the latter.
15. [Ling–Ohanyan–Woolgar v1](https://arxiv.org/pdf/2510.26675v1#page=9), (1.1), (2.8), pp. 9–12 Theorem 3.1(i), Lemma 3.4(i), discussion before (3.8) through (3.10): excess one, weight $-\log f$, ordinary affine completeness and a line, support bound $-3/r_{\rm aff}$. Full flat comparison only. The direct calculation does not depend on either proof.

S11a **unchecked**: original Fischetti–Hartle–Hu and Anderson I/II PDF endpoints returned 401, Starobinsky DOI yielded HTML rather than verified equations. No historical priority, disputed radiation formula or general stability conclusion. S11b partial only for the passages above; separate Simon, Jordan and historical cosmology comparisons are not premises of v9.

## 7. Static formal evidence and order

Compared the exact public files against the read-only exports: [8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) already has the same four Challenge/Main pairs and only G3 has both modes there. [7fb3248](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs) matches all four pairs and current receipts. At [7e939fc](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs) all 36 named files match. [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) matches those and the three ancillary sets. I also obtained matching contents at [09422c6](https://github.com/benbromhead/alcubierre_metric/tree/09422c6ca6397c0f983e9f381effc772b9cb1c61/research/proofs) for every receipt input plus sums and receipts in the following four, the three ancillary, corner-cert, wedge-bag and wgh-full exports. Byte comparisons do not require trusting a mutable branch. This is **not** proof or comparator execution.

| Project, Challenge → Main SHA-256 prefixes | Recorded submission → plain/paranoid | Source check |
|---|---|---|
| [wedge](../proofs/anec-m2gh-wedge/receipts.json) 2387a736db02 → 4e6f1ddd360e | 198 → 164/184 | Challenge 270; Main 1149,1387,1724,1828,2050,2265,2352,2451: density pO at both negated inputs, inclusive WEC wedge. |
| [corner](../proofs/anec-corner-nec-gh/receipts.json) 14219635c5a5 → 9a5b4b525536 | 200 → 166/185 | Challenge 269; Main 2076,2357,2848,3352,3536,3714,3771,3833,3879,3918: step primitive derivative $T_0-1$, pulled-back NEC only. |
| [G3](../proofs/anec-m2gh-wec-gap/receipts.json) ce41afa25f19 → ca9d8488a2b1 | 201 → 170/171 | Challenge 272; Main 1878,2049,2078–2099: horospheric WEC, first null coefficient proportional to $\beta$; denominator excludes $\beta=-\alpha$. |
| [shifted](../proofs/anec-m2gh-dswave/receipts.json) 085230d891ef → cf13a5464fc9 | 207 → 176/186 | Challenge 273; Main 1615,2126,2407,2898,3402,3576,3615–18,3852–61,4249,4285,4317,4404,4446–88: LD multiplies $\eta$, equals $-\rho_D/Z_D$ at tuning; same pulled-back witness for both negations. |

I checked the common L1–221 including L19–64 curvature and (1), L103–134 everywhere nonzero affine tangent on the real axis, AC timelike exclusion and integral, L158–191 smooth metric, $g^{00}<0$, all components and integrable **total**, L199–221 residual null positivity, stress conditions and one smooth pullback without surjectivity. WEC files agree through L265 including causal-vector positivity; both bounded-time endpoint clauses for locally AC causal curves with positive time derivative a.e. occur at L247–265 (corner L242–260). WEC implies NEC, but the wedge/G3 conclusions formally negate only the WEC version. The chart theorem does not include general cuts, extra lines, extensions, DEC, sources, smallness, contacts or states.

[Corner certificate](../proofs/anec-corner-cert/Challenge.lean#L31-L57) 352/355: scalar signs, integral and nonintegrability on the **whole** interval, not two end tests or spacetime WEC. Plane 234/248 L22, symmetry 250/257 L17 and interface 266/267 L58 give inequalities, endpoint tests and conditional algebra; a nonzero finite-order term is not guaranteed at flat joins. [Bag](../proofs/anec-wedge-bag/Challenge.lean#L267) 188/190 uses every null datum, not a Cauchy-time conjunct. [Small pulse](../proofs/anec-wgh-full/Challenge.lean#L271) 139/140 gives positive-ceiling NEC, not analytic DEC.

The input SHA-256 lists, receipt maps, Challenge and Main digests agree. All ten recorded pairs report accepted, exit zero. The chart plain finishes on 12 December UTC were 07:37:48, 07:48:20, 08:21:20, 08:39:33 in table order; paranoid G3 08:27:17 then wedge 09:33:59, corner 09:38:15, shifted 09:43:14. Creation/submission order is reported, not authenticated by those times. Configurations compare Challenge against Main, one root, nanoda enabled, permitted axioms Classical.choice, Quot.sound, propext. Plain lists nanoda and lean-default, paranoid additionally leanchecker-paranoid, lean4lean, con-leche, con-ron. Lean v4.35.0, Mathlib input v4.35.0, Lake requirement, resolved revision and reported export HEAD **56a005855ea17e0b0958f73ec801ae140b0a1679** agree; all eight transitive revisions match the [upstream manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json). The [manifest warning](../proofs.md#L48) remains. Earlier proof drafts, failed attempts and pre-backfill statement history are internal-only where recorded, otherwise unavailable, not publicly replayable. Neither these comparisons nor the calculation below is Lean verification.

## 8. Independent runnable calculation

I ran my own block in isolated JavaScript (Bun 1.5.0), without any project code, files or packages. Reproduce with `bun -` and the whole block on standard input. The first lines use exact dyadic polynomial coefficients well below the integer precision limit; subsequent interval endpoints use BigInt in $10^{-30}$ units. Output intervals read “label, decimal places, lower integer, upper integer”. Polynomial order is ascending, $g_+,P,H,L,J,l,j$ with $B_+=P+SH$, $k_+=128(Z+1)S$; derivative rows correspond to sum then field. A degree-18 exponential through argument $1/5$ costs less than one final tick in omitted tail; larger negative arguments use a reciprocal after nine squarings. For half-logs reduce to $[1,2]$, use the odd atanh series with ratio argument at most $1/3$, tail at most $(1/3)^{61}9/(8\cdot61)<10^{-30}$. Moment bounds include the unknown endpoint cell via monotonicity; the omitted right endpoint values are zero. The DEC-deriv rows are the scaled numerator $A_*$ (opposite sign to the derivative of the threshold function). The last DEC enclosure uses monotonicity of the two polynomials on the short bracket, as in §4.1.

**Extra cap check for .3q.** This uses R22 (3)–(5), (13)–(14), not a replay of its subdivisions. In the cap routine only, z is $\mathfrak z$, b is $b_c$ and E ranges from zero through $1/50000$. Use jets $\chi_i=z^iu^{(i)}$ with $\chi_0=u$, $u=S_c+e_c z^2\theta(z-2)$, $S_c=\exp[-2w_c-w_c/(20b_c)]$. X contains $b_c^{2i}z^i S_c^{(i)}/S_c$ and A contains $b_c^{2i}$ times the added jets. The linear and quadratic monomials in val are multiplied by $b_c^6/S_c$. Off the switch I remove the pure quadratic-profile contribution before dividing: it is zero in the null differences, $6e_c z^4(1-8re_c)\ge0$ in the DEC margin. The last region needs only $0\le S_c\le e^{-2w_c}$; the endpoint $b_c=0$ is tested by clearance, and the pure regions separately. On the switch use the full products. For $0<t\le1/16$ the logistic value is bounded by $\exp(16/15-1/t)$, below $1/3000000$ at the right end. Multipliers bounding derivatives are $2/t^2,2/t^3+4/t^4,12/t^4+12/t^5+8/t^6$; multiplied by that exponential each increases on this interval. This gives the near-end constants; reflect for the opposite end.

Thus g is scaled $z^2(2u-zu')$, positive analytically off-switch before cutoff, n is scaled $\mathcal N_0-0.106 z^2(2u-zu')$ (the $-1.106$ includes the linear term of (13)), d the scaled DEC margin at $r=76/5$. Positivity of n gives the shifted NEC and, adding $32ruY$, residual NEC. Positive d then gives residual DEC. On the pure cap $D=-3\epsilon(1-8r\epsilon)g_{\rm metric}/L^2$, and outside it on the flat side $D=0$. “cap” outputs count accepted covering cells on $[0,1/2],[1/2,3/2],[3/2,20]$ in $w_c$; a failed covering throws. The separate point $w_c=129/2000$ bounds the infimum from above, not a proof of uniqueness of R22's minimizer. This specializes the DEC check to the ratio used here, not every R22 parameter.

```js
const log=(...a)=>console.log(a.map(String).join(' '))
const add=(x,y)=>Array.from({length:Math.max(x.length,y.length)},(_,i)=>(x[i]||0)+(y[i]||0))
const times=(x,c)=>x.map(a=>a*c), mul=(x,y)=>x.reduce((s,c,i)=>add(s,Array(i).fill(0).concat(times(y,c))),[])
const diff=x=>x.slice(1).map((v,i)=>v*(i+1)), sub=(x,y)=>add(x,times(y,-1)), dz=(x,n)=>add(diff(x),times(x,n))
const z=[1.5,1], b=[2.5,1], g=times(mul(b,mul(z,z)),8), k=times(b,128)
// R=-6 mu² S (Z-1)/Z²; R_w=-6 mu² S a/Z³, R_ww=-6 mu² S c/Z^4
const a=sub(z,mul([.5,1],times(b,2))),c=sub(mul(z,diff(a)),mul([6,2],a))
// -A H1/6 on null differences in 32 b_throat^4/(AS) units
const P=times(sub(c,a),64),H=times(add(add(sub(a,c),mul(z,a)),times(mul([.5,1],b),2)),64)
const wr=(x,y,n)=>sub(mul(dz(x,n),y),mul(x,diff(y)))
const L=wr(P,g,0),J=wr(H,g,-2),l=wr(P,b,2),j=wr(H,b,0)
log([g,P,H,L,J,l,j].map(x=>x.join(',')).join('\n'))
// Intervals: endpoints in 10^-30 units, floor lower, ceil upper.
const U=10n**30n, lo=(a,b)=>a/b-(a%b<0n?1n:0n)
const I=(n,d=1)=>[lo(BigInt(n)*U,BigInt(d)),-lo(-BigInt(n)*U,BigInt(d))]
const plus=([a,b],[c,d])=>[a+c,b+d],minus=(x,[c,d])=>plus(x,[-d,-c])
const prod=(x,y)=>{const p=x.flatMap(a=>y.map(b=>a*b));
 return [lo(p.reduce((a,b)=>a<b?a:b),U),-lo(-p.reduce((a,b)=>a>b?a:b),U)]}
const div=(x,[c,d])=>{if(c<=0n)throw Error('denominator');return prod(x,[U*U/d,-lo(-U*U,c)])}
const val=(p,x)=>p.reduceRight((s,a)=>plus(prod(x,s),I(a)),I(0))
function exp2(x){let s=I(1);for(let i=18;i;i--)s=plus(I(1),prod(div(prod(I(2),x),I(i)),s));return plus(s,[0n,1n])}
const show=(label,[a,b],n=12)=>{let d=10n**BigInt(30-n);log(label,n,lo(a,d),-lo(-b,d))}
for(let [base,F,G,A,B,t] of [[65416236650,L,J,g,[0],1],[38389302813,l,j,[0],k,0]]){
 let left=I(base,1e12),right=I(base+1,1e12),x=[left[0],right[1]]
 for(const y of [left,right])show('deriv',plus(prod(exp2(y),val(F,y)),val(G,y)),13)
 let S=div(I(1),exp2(x)),Z=plus(I(3,2),x)
 function jet(f,h,n){while(n--){f=diff(f);h=dz(h,-2)}return plus(val(f,x),prod(S,val(h,x)))}
 let ratio=div(jet(A,B,0),jet(P,H,0));show('contact',minus(ratio,I(t)))
 let W=n=>minus(prod(ratio,jet(P,H,n)),jet(A,B,n))
 show('second',W(2),5)
 show('defect',plus(minus(minus(div(W(3),W(2)),I(6)),div(I(3),Z)),div(prod(I(3),S),minus(I(1),S))),6)
}
function logA(t){ // 1 <= t <= 2
 const r=div(minus(t,I(1)),plus(t,I(1))),s=prod(r,r)
 let y=I(0)
 for(let d=59;d>=1;d-=2)y=plus(I(1,d),prod(s,y))
 return plus(prod(r,y),[0n,1n]) // log(t)/2
}
const N=16384, ln=logA(I(2)), out=[I(0),I(0),I(0)]
for(let n=0;n<N;n++){
 let u=I(N*N-n*n,N*N),v=u,h=I(3,2)
 while(v[0]<U){v=plus(v,v);h=plus(h,ln)}
 const Z=minus(h,logA(v)), ZZ=prod(Z,Z), m=div(plus(Z,I(1)),prod(I(4),prod(Z,ZZ))),c=div(prod(I(16),prod(m,u)),ZZ)
 ;[m,prod(minus(Z,I(1)),c),c].forEach((f,i)=>out[i]=plus(out[i],n?f:[0n,f[1]]))
}
const [M,V,C]=out.map((x,i)=>{let t=div(x,I(N));show('MJC'[i],t,10);return t})
show('sum-zero',minus(div(M,V),I(1)),10);show('field-zero',div(C,V),10)
const addI=(...x)=>x.reduce(plus), mulI=(...x)=>x.reduce(prod), sq=x=>prod(x,x)
const O=I(1), E=[0n,U/50000n], hull=(a,b)=>[a[0],b[1]], neg=x=>minus(I(0),x)
function decay(x){let y=exp2(div(x,I(1024)));for(let i=0;i<9;i++)y=sq(y);return div(O,y)}
function step(t){
 if(t[0]>=U/2n){const [h,a,b,c]=step(minus(O,t));return [minus(O,h),a,neg(b),c]}
 if(t[1]<=U/16n)return [hull(I(0),I(1,3000000)),hull(I(0),I(1,5000)),hull(I(-1,10),I(1,10)),hull(I(-60),I(60))]
 const m=div(O,t),n=div(O,minus(O,t)),q=decay(minus(m,n)),h=div(q,plus(O,q)),g=prod(h,minus(O,h)),d=minus(O,prod(I(2),h))
 const a=plus(sq(m),sq(n)),b=prod(I(2),minus(prod(sq(n),n),prod(sq(m),m))),c=prod(I(6),plus(sq(sq(n)),sq(sq(m))))
 return [h,prod(g,a),prod(g,plus(b,prod(d,sq(a)))),prod(g,addI(c,mulI(I(3),d,a,b),mulI(minus(O,prod(I(6),g)),a,sq(a))))]
}
function check(w,part){
 const z=plus(I(3,2),w), Z=sq(z), b=minus(I(20),w), p=sq(b),L=minus(I(-1),prod(I(2),p))
 const X=[O,prod(z,L),prod(Z,minus(sq(L),prod(I(2),b))),mulI(z,Z,addI(prod(sq(L),L),mulI(I(-6),L,b),prod(I(-6),p)))]
 const S=part===2?[0n,decay(prod(I(2),w))[1]]:decay(plus(prod(I(2),w),div(w,prod(I(20),b))))
 let Y=[O,I(2),I(2),I(0)].map(v=>mulI(part===0?I(0):E,Z,v))
 if(part===1){const [h,a,c,d]=step(minus(z,I(2)))
 Y=[h,plus(prod(I(2),h),prod(z,a)),addI(prod(I(2),h),mulI(I(4),z,a),prod(Z,c)),prod(z,addI(prod(I(6),a),mulI(I(6),z,c),prod(Z,d)))].map(v=>mulI(E,Z,v))}
 const powers=[O,p,sq(p),prod(p,sq(p))], A=Y.map((v,i)=>prod(v,powers[i]))
 const val=(i,j)=>{let r= j<0?X[i]:addI(mulI(X[i],X[j],S),prod(X[i],A[j]),prod(X[j],A[i]));
 if(part===1)r=plus(r,div(j<0?A[i]:prod(A[i],A[j]),S));
 return prod(powers[3-i-Math.max(0,j)],r)}
 const V=(c,i,j=-1)=>prod(typeof c==='number'?I(c):c,val(i,j))
 const g=prod(Z,plus(V(2,0),V(-1,1)))
 const n=addI(V(96,0,0),V(-72,0,1),V(-8,0,2),V(8,0,3),V(-128,0),V(12,1,1),V(4,1,2),V(56,1),V(8,2),V(-8,3),prod(I(-553,500),g))
 const d=addI(V(I(-1456,5),0,0),V(I(-1336,5),0,1),V(-40,2),V(-8,3),V(40,0,2),V(8,0,3),V(plus(prod(I(4),Z),I(64)),0),V(plus(Z,I(8)),1),V(4,1,2))
 if(part===0&&w[0]===w[1])show('rho',plus(I(53,500),div(n,g)),8)
 return [part===1?g:O,n,d].every(v=>v[0]>0n)
}
function verify(w,i,h){if(check(w,i))return 1;if(h===0)throw Error(String(w));let m=(w[0]+w[1])/2n;return verify([w[0],m],i,h-1)+verify([m,w[1]],i,h-1)}
for(let i of [0,1,2]){let cells=0;for(let k=0;k<16;k++){let x=[0,16,48][i],d=[1,2,37][i];cells+=verify(hull(I(x+k*d,32),I(x+(k+1)*d,32)),i,24)}log('cap',i,cells)}
check(I(129,2000),0)
// DEC bracket by an independent 10^-30 interval exponential
const rL=I(7294867957,1e10),rH=I(7294867958,1e10)
for(const x of [rL,rH])show('DEC-deriv',minus(div(val([-669,-354,1696,1976,496],x),decay(prod(I(2),x))),val([720,2176,2240,768],x)),12)
function dBound(x,y){return minus(O,div(plus(div(val([-407,-262,492,248],y),decay(prod(I(2),x))),val([368,-352,-1088,-384],x)),prod(I(128),plus(O,y))))}
show('DEC',hull(dBound(rL,rH),dBound(rH,rL)),12)
```

Observed output:

```text
45,78,44,8
-32,1664,1280,256
96,-1824,-1664,-384
77376,118016,61952,13312,1024,0,0
-98208,-9024,322176,422400,231936,60416,6144
4032,14656,12928,4352,512
-4656,-8320,-4544,-768,0
deriv 13 -3522105 -3522104
deriv 13 251450 251451
contact 12 -95458175077 -95458175014
second 5 595459181 595459182
defect 6 13005694 13005695
deriv 13 -70097 -70096
deriv 13 112006 112007
contact 12 5417004353948 5417004354315
second 5 3598931261 3598931262
defect 6 29143464 29143465
M 10 1359997529 1360110558
J 10 3849402671 3849804549
C 10 6608519132 6609322888
sum-zero 10 -6467359546 -6466697112
field-zero 10 17165856211 17169736327
cap 0 4447
cap 1 54
cap 2 135
rho 8 10629046 10629047
DEC-deriv 12 -83600 -83599
DEC-deriv 12 2609251 2609252
DEC 12 8450481829344 8450481833516
```
