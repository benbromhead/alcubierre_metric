# A03 / R12 · Physical-relevance review 12 · v7

<!-- review: physics 61da4ee8d9611324b05f3a174760c7e82422fb6c3720721880d5cd6d9e6859f7 -->

## Abstract and decision

**Independent agent verdict: retain the local-law result as a technical companion; clarify the state and gravity assignments; hold external submission.** I computed the SHA-256 above on [v7](positive-coupling.md). The negative integral is that of the Einstein tensor on a complete achronal line, not automatically that of every assignment of matter. The hemisphere and Poincaré charts are incomplete. Both lines survive the complete natural extensions; only the round extension is globally hyperbolic. The recorded chart targets span $7\le r\le28$; the varying family to infinity is additional. On the original three rows $.006575\le\inf F<.040$, $\mathcal B>1.8$, $D_1>1.29$, $D_2>3.86$. One trace match has $c\ell_P\simeq1.98142$ and $R(0)\ell_P^2\simeq113.13$. None of the constructions supplies small **and** slow corrections. I reproduce the nonattained scalar supremum of about 8875.34147 ppm on the five rows with variable potential, the distinct onset of model NEC, and the conditional matter sign switch at fixed shape. Even there the matter integral **weighted by the inverse gravitational multiplier** remains negative. No controlled semiclassical counterexample, stability result, independent kernel replay or human approval follows. **Human review by a specialist in quantum field theory on curved spacetime remains mandatory.**

**Evidence.** Besides v7, my SHA-256 prefixes are [six-draft requests](../../logs/002-six-draft-review.md) `4003a69e8c58`, [individual requests](../../logs/003-review-requests.md) `f7b883ed0645`, [numbered minor items](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L65-L79) `ce2380317a57`, [v6 disposition](../../logs/20261229T130002Z.md#positive-coupling-review) `3213cac175ac`, [9](positive-coupling.review9.md) `48cdd048d95a`, [10](positive-coupling.review10.md) `0362d8485a32`, [synthesis v6](frw-anec-classification.md) `9ae404ab3394`, [synthesis review and external calculations](../../logs/20261230T080002Z.md) `2518270b463b`. I used the 09:00 journal's [search provenance](../../logs/20261230T090002Z.md#search-provenance), [mixed shape](../../logs/20261230T090002Z.md#the-substitution-threshold-on-a-single-shape), [Casimir comparison](../../logs/20261230T090002Z.md#a-reduced-closed-casimir-orbit) and [primary checks](../../logs/20261230T090002Z.md#primary-checks), not a digest of that mutable file. No other v7 assessment or prior calculation code was used.

| Symbol | Meaning in this review |
|---|---|
| $G_{\rm N},\ell_P;G,T^Q,S_{\rm cl}$ | Newton constant, Planck length; Einstein total, specified model, residual $G-T^Q$ in gravitational units |
| $e,\xi,b_0;\alpha_c,\beta_c;\alpha,\beta$ | Normal sign, proper coordinate and warp: $(-1,t,a)$ or $(+1,s,b)$; closed pair; actual pair $-e(\alpha_c,\beta_c)$ |
| $H,U,X,Y,W$ | Logarithmic warp rate, inverse squared warp, $H^2+U,\partial_\xi H-U,Y+2X$ |
| $P,\mu;f,F,f_g$ | Schouten and metric coefficient; net scalar, net null-Ricci and gravity-only scalar multipliers |
| $\rho,p,N;\varphi,V$ | Closed residual density, pressure and sum (profile data for mirror); reconstructed canonical scalar and potential |
| $c,u,B,r;K,q,x,z$ | Inverse length, $-\alpha_c c^2,\beta_c c^2,B/u$; shape constant, polynomial, $\tanh^2(c\xi),1-x$ |
| $\eta,L,\ell,k,v;C_\star$ | Conformal coordinate, width, physical affine parameter, tangent, reciprocal warp; $2\beta_c+4\alpha_c$ |
| $\mathcal B,D_j$ | Scalar/spectral amplitude and global proper-normal variation diagnostics of §4.5 |
| $C_r,C_{r,\max},C_Q;g_N,n_*,w$ | Extra radiation constant, residual ceiling, model onset; $a^4N$, saturated null sum, fractional weight $w_{\rm mix}$ |
| $a_q,p_q,\Delta,Q_q,\mathcal M,\mathcal H$ | Assigned box coefficient, $-a_q/\beta_c$, $Bp_q-u$, assigned field, residual plus field, null response per box unit |
| $m_Y,m_{XY},m_{WY},\Delta_*$ | Conformal means in end units and $m_Y/(2m_{WY})$; $I$ with tensor subscript uses §6.6 normalization |
| $n_s,n_v,\lambda_g,\alpha_{\rm KM}$ | Real scalar and vector counts, full gravitational $R^2$ action coefficient and per-scalar stress freedom of [19] |

## 1. New issues on these bytes

* **R12v7P1 · §§6.3, 6.6–7, recommended physical clarification.** The printed $F$ is the coefficient after subtracting the **whole** model. It is not the multiplier on the gravity side of the assigned-matter equation. The distinction can be tested, not just named. The result below survives with a gravity-only half-floor on the explicit mixed-rate segment. It does **not** evade the net half-floor theorem. Specify which average changes and which multiplier stays positive if this is used as an application. No falsified sign in v7.
* **R12v7P2 · abstract and §§6.4–5, scope.** “No quantum-state construction” is too broad if read literally. Section 6.5 specifies a reference and an explicit number-state increment on a full-slice conformal strip. Say instead that the scalar calculation is conditional on the full-slice reference, subtraction and field dynamics; no independent hemisphere quantization, Maxwell or mirror state, or controlled backreaction is established. [19] (60)–(63) concern the **pure quasifree** mode representation, not a proof that a one-particle number state belongs to that subclass. Its smooth two-point **difference** suffices; the text's no-factorization proviso matters. This is a qualification, not a change to 162248. At the stated reference the unit increment itself is smooth relative to the vacuum two-point function; [22] supports conformal transport, not a renormalization prescription.
* **R12v7P3 · §2 and §6.5, minor prior-art request.** In any priority discussion cite the fixed/variable endpoint distinction in [24], the global finite-excess comparison [25,26], and a turning-field precedent such as [23]. The direct weighted line proof and off-center obstruction are stronger in specific directions, not blanket replacements for those results. Do not claim a new splitting theorem or novelty of scalar inversion.

### A test of the compensation, outside the manuscript

At zero extra radiation $\mathcal M=G-(T^Q-Q_q)$. With the Euler term assigned entirely to the field,
$$
f_g=1-(\alpha_c-a_q)R/3=1-2\Delta W/c^2,\qquad
\mathcal M_{kk}=f_g R_{kk}-d^2 f_g/d\ell^2.
$$
On all five finite rows the supplement checks $f_g>.424$ at the Maxwell value by testing $576D-2000\Delta W_{\rm num}>0$ with $D=(Kq)^2$, $W_{\rm num}=DW/c^2$. On the varying family $f_g>.4$ by the last bivariate test. Both have $W>0$, so lower $p_q$ from any matched unshifted list only helps. On the §6.7 $r=10$ segment, $f_g>.515$ by endpoint tests, not merely positive at the center. With affine derivatives and exponential ends, $f_g'/f_g\to0$; thus
$$
\int\frac{\mathcal M_{kk}}{f_g}\,d\ell=\int G_{kk}\,d\ell-\int(f_g'/f_g)^2\,d\ell<0.
$$
This explains why even **positive unweighted** assigned matter ANEC there is compatible with pointwise matter NEC failure. This weighted diagnostic is not [1]'s condition. The net $F$ remains small. The sign of a local multiplier is not a perturbation spectrum or a measured Newton constant.

## 2. Metric, extension and scale audit

The supplement starts with a stereographic fiber, metric $e\,d\xi^2+b_0^2 h_{ij}dy^i dy^j/(1-e h_{ij}y^iy^j/4)^2$, $h=\mathrm{diag}(-e,1,1)$. At the fiber origin the tangential metric Hessian is $e g_{ii}h_{jj}$ for two $j$ derivatives, and normal derivatives are $2Hg_{ii}$ and $(2\partial_\xi H+4H^2)g_{ii}$. Substitution into Christoffel and curvature gives $R_{\xi\xi}=-3(X+Y)$, slice multiplier $-e(3X+Y)$, $R=-6eW$, $\mu=-eX/2$. The normal Hessian is $R_{,\xi\xi}$ and the slice Hessian multiplier $eHR_{,\xi}$. Hence $H^{(1)}_{\xi\xi}=-6H R_{,\xi}-18eYW$ and $H^{(3)}_{\xi\xi}=3eX^2$. The signed reversal gives residual normal component $\rho$ and slice multiplier $-ep$; the mirror energy density measured **in** a slice is $p$, not $\rho$. Differentiating $X$ gives $2HY$; conservation $\partial_\xi\rho=-3HN$ holds even at zero expansion. The attached jets are exact spot checks, not a proof by sampling; the polynomial conservation test is an identity by coefficients.

A rank-one remainder admits null and zero directions. The mixed Ricci eigenvalue is $2\mu+R/6$; squaring the endomorphism gives $H^{(3)}_{kk}=-4\mu R_{kk}$. The common kernel of any three remainders has dimension at least one in four dimensions, so a unit vector there bounds the centered second difference of $\mu$ by the matrix bound. Two-point continuity and both midpoint inequalities imply local $C^{1,1}$ on curves, not smooth factors. The product correction is **plus** $f'F'/F^2$. For the weighted line argument, subtract the mean index integrand before taking the primitive; this fixes both endpoints. The parallel complementary null vector has pairing $-1$, so the quadratic speed coefficient is the strictly negative interval mean when the index is negative. For the cutoff use the **whole** square: each ramp costs at most $3/L_b$ because $\omega_b^2\le\omega_b$; using half would cost up to $4/L_b$. Nonnegative screen indices, polarization on the plateau and positive $F$ then suffice without end data. At $x=.3$ my ten rational tests give $f_x<-.017$, $F_x>.015$; none satisfies even the weak slope premise. This is not a rate-norm test.

For either line $d\ell=b_0\,d\xi$ and $G_{kk}=-2Y/b_0^2$. Bounded $Y$ and finite width ensure absolute convergence. The integral is $2\int(v^2-v_{,\eta}^2)d\eta$ by the vanishing $H/b_0$ endpoint term. Completing the square with $v\tan\eta$ makes it strictly negative: the equality cosine cannot vanish at both short ends. On the round extension every segment subtends less than $\pi$ and realizes round distance; a timelike absolutely continuous competitor is too short. Near the missing equator a diamond contains a sequence tending to the cut, and other rays cross in finite affine time. The full compact round slices are Cauchy by the speed bound. Conserved $a^2$ times spatial speed and the positive scale floor bound **all** geodesic velocities; finite affine endpoints continue. This is the globally hyperbolic, timelike complete case of [14], including $C^0$ inextendibility. Local signs do not fail outside the chart.

On the mirror $y=\exp\omega$ the designated ray is straight in the conformal sector. A diamond approaches $y=0$; a different null fiber ray at $s=0$ reaches $y=\infty$ in finite affine length proportional to $\int_1^\infty y^{-2}dy$. On the universal cover the optical embedding into $S^3$ gives the same short minimizing arcs, whereas a fixed-normal diamond from center times $-2$ to 2 approaches the missing optical edge. The affine fiber speed constant is **signed**; the positive warp floor bounds $ds/d\ell$ and $d\sigma/d\ell=b^{-2}$. The ambient quadric equation is linear with constant coefficients in $\sigma$ and lifts globally. All geodesics therefore continue, ruling out a connected same-dimensional proper $C^2$ extension by a short exiting geodesic in a convex normal neighborhood. No global hyperbolicity or $C^0$ conclusion from [14] here. Neither chart is maximal and neither open inclusion should be called proper in the compact-preimage sense.

For the full-round half-floor use exactly global $N\ge0$, all cosmic time, a line, $\alpha_c<0$, $C_\star>0$ and $F\ge1/2$. Strict excess of $C_\star X$ above $1/2$ persists in the expanding orientation, driving $\partial_t H$ to a positive quadratic lower bound and finite-time blowup. Hence $C_\star\sup X\le1/2$. The endpoint angular comparison bounds $\Xi$ by $6\sup X$, not $6X$ locally. The nonstrict monotone inequality retains $4|\alpha_c|Y^2$; the end segment $v/(2\sqrt{\sup X})$ gives the divergent negative $1/v$ bound on $Y$ if the primitive is negative, and reflection excludes positive values. Only de Sitter remains. In fact the strong amplitude cut $.1$ alone enforces this floor here: $2\beta_c X=\beta_c(3X+Y)-\beta_c(X+Y)\le4\mathcal B/3$, so $F\ge1-5\mathcal B/3$. This estimate does **not** suffice at $9/11$.

| Family, including reversal | $\inf F$ | $\sup 2\beta_c X$ | $\mathcal B$ | $D_1,D_2$ lower tests |
|---|---|---|---|---|
| Original | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $>1.29,>3.86$ |
| Bridge | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $>1.24,>3.76$ |
| Varying | $u(9/5+57u/4)$ unattained | at least $2B>1$ | at least $3B>1.5$ | $>26\sqrt B/11,>108B/11$ |
| Mixed §6.7 explicit segment | $>.02$, below half | not optimized | $>2.08$ | $>1.31,>4.005$ |

These are memberwise bounds, not claims of optimized simultaneous equality. $D_j$ uses global sup norms of normal derivatives of $Y$ divided by its global norm, times $|\beta|^{j/2}$, zero for identically zero $Y$. The normal waist eigenvalue proves the band lower tests; the tangential shortcut in the [synthesis](frw-anec-classification.md#L795) gives only 1.864 at 615 right and 1.669 at 821 left. The varying floor is certified by positive controls after dividing the excess by $uz$; $r\inf F\to.9$. The $1/500$ cutoff is inclusive between 455.016 and 455.017 on that recipe, not a universal threshold. Its $|\alpha|$-only derivative costs can vanish while the active-scale ones stay large. Neither the $.1,.1,.01$ cut nor the $9/11,.1,.1$ cut passes.

## 3. Sources, transfer and scalar regularity

With $\hbar=c_{\rm light}=1$ and $\ell_P^2=G_{\rm N}$ multiply physical stresses by $8\pi G_{\rm N}$. Since the traces of the first and third tensors are $-6\Box R$ and $E_4/2$ here, the pair is $8\pi G_{\rm N}(d_{\rm GP},2a_{\rm E})$. In units $\ell_P^2/(360\pi)$ use $(1,1)$ for a real conformal scalar, $(6,11)$ Dirac, half those Dirac weights for Majorana, and $(-18,62)$ or $(12,62)$ Maxwell [4,7,11]. Inverse-metric variation of the full Lorentzian $R^2$ integral gives $-H^{(1)}$ after division by the volume density. A source action addition of coefficient $\lambda$ therefore shifts the box entry by $-96\pi G_{\rm N}\lambda$. Equivalently $\alpha_c=a_q-96\pi G_{\rm N}\lambda_g$; count the term **once**. Twelve scalars plus one vector give $(-6,74)$ versus $(24,74)$, requiring $\lambda=1/(1152\pi^2)$ to convert the latter. The first gives $r=37/3$, $a(0)/\ell_P\simeq.34319$ and the abstract scales. Replication by $m$ divides the rate by $\sqrt m$ and curvature by $m$, not the dimensionless costs. Neither list yields the mirror Euler sign. Static-cylinder vacuum entries $3(\alpha_c+\beta_c)$ divided by the common coefficient unit are $6,51/2,132$ or $222$ for scalar, Majorana and vector respectively. A consistent shift changes the comparison on **both** sides, not an extra $-90$ radiation offset.

**Global pointwise tests** (one failure anywhere means no). For either original sign choice use the full extensions as well as the charts. Changed radiation splits below are closed only. The assigned rows use the stated Maxwell prescription with no extra radiation, not an arbitrary quantum state.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Original closed residual and realizing scalar | yes | yes | yes | no |
| Mirror residual and realizing scalar | yes | no | no | yes |
| Either Einstein total | no | no | no | no |
| Either local model | no | no | no | no |
| Each nonzero signed term separately | no | no | no | no |
| Positive radiation separately, or zero tensor | yes | yes | yes | yes |
| Residual after transfer at or below ceiling | yes | yes | yes | no |
| Residual over ceiling | no | no | no | no |
| Finite-row enlarged model below onset | no | no | no | no |
| Finite-row enlarged model at or above onset | yes | yes | yes | no |
| Varying enlarged model for finite nonnegative load | no | no | no | no |
| $Q_q$, $\mathcal M$, nonzero $T^Q-Q_q$ separately, including explicit mixed pair | no | no | no | no |
| Independent unspecified quantum stress | unknown | unknown | unknown | unknown |

The negative total contraction forces $T^Q_{kk}\le G_{kk}<0$ there, not a tensor-norm estimate. Signed pieces change null sign at the two test locations, including on the varying family. On the ten ends $\rho/c^2\ge3(1-B)\ge1.9446$, $0<N\le\rho$ at finite time, $2\rho-N\ge3c^2$. Affinity is at fixed $x$, not fixed proper time. No scale-independent dimensional density floor or uniform strict null margin follows. The varying family has $0<N<\rho$. The closed SEC tail is negative; the static SEC sums are controlled by $N,\rho-p$. The assigned field and matter signs use negative central contractions on the finite rows, negative averages on the varying family, and the nonzero box difference's sign change. These tests do not establish a vector vacuum.

**Two thresholds.** With $n_*=N-4C_r/(3a^4)$ at saturation, residual NEC ends at $C_{r,\max}=3\min g_N/4$; pressure becomes more negative, so NEC suffices for DEC. In contrast, positive model density and density-minus-pressure and the strictly centered minimum of $a^4(-2Y-N)$ give $C_Q=-3a(0)^4(-2Y(0)-N(0))/4$. I obtain $.472016415$ to $.641597646$ rounded for $C_Q/\beta_c$, far above all residual ceilings. Radiation cannot fix the SEC tail. On the varying family $Y/(uc^2z)>1.51$ in the end limit; a finite radiation term of order $z^2$ cannot fix model NEC. No simultaneous NEC transfer.

The minimum of affine pointwise ppm ceilings is concave in $w=\theta B_1/B$. At 760 the half-pair example beats all ten endpoint fractions. My checks isolate the two competing minima on $w\in(.737,.739)$: positive derivative near zero, both exterior tests above **8876**, unique interior minimum in $(.10,.11)$ with strictly positive weight derivative versus decreasing center. The center comparison changes sign between $.738137691947$ and $.738137691948$, yielding the §6.5 bracket $8875.34147136$–$8875.34147138$ ppm. The distinct absolute extrema of $10^9 C_{r,\max}c^2$ lie between 804467 and 804468, and 2853624 and 2853625. The varying-family leading absolute coefficient lies between .164904282 and .164904283; positivity at the pole keeps minimizing points away from it and $B\to1/2$ doubles the fractional coefficient. No finite-parameter optimum follows from the limit.

**Turn check.** At strict positivity integrate $\partial_\xi\varphi=\sqrt N$ and use $V=-e(\rho-N/2)$. Conservation gives the scalar equation where the velocity is nonzero. Analytic inversion in $\sqrt z$ works at both ends because $N/(c^2z)$ has positive finite limits; the endpoint mass squared is $-2ec^2$. Subcritical transfers leave this leading term unchanged. For a turn write $\tau_0=t-t_*$ and $n_*=a_2\tau_0^2+a_3\tau_0^3+O(\tau_0^4)$, $a_2>0$. A differentiable velocity must change sign. With initial sign convention $\epsilon=\pm1$,
$$
\varphi-\varphi_* =\epsilon\sqrt{a_2}\left(\tau_0^2/2+a_3\tau_0^3/(6a_2)\right)+O(\tau_0^4),\qquad
V-V_*+\epsilon\sqrt{a_2}(\varphi-\varphi_*)=-(a_3/3+H_*a_2)\tau_0^3+O(\tau_0^4).
$$
The second identity uses conservation for the transferred density. Equal nearby field values on opposite branches require the cubic coefficient to vanish **even for single-valuedness**, independent of differentiating the potential. This yields $n_*'''/n_*''=-9H_*$, or $g_N'''/g_N''=3H_*$ with radiation removed from the comparison. The strictly positive turn polynomial excludes an unforced smooth canonical scalar at the simultaneous optimum and at the three off-center controls. The other eight endpoint controls have only the center zero, simple in $x$; the odd signed velocity is smooth, the even field locally invertible in $t^2$ and monotone on the positive half. Reflection gives one potential, and the equation extends by continuity. Thus the supremum is approachable, not attained by that class. No exclusion of forced or noncanonical sectors. A fixed smooth potential cannot reproduce a **continuum of distinct rates** in this reconstruction: the finite end values with $V''=2c^2>0$ are isolated critical points, hence at most countable. This does not rule out a fixed potential for a specific pair of disjoint field ranges.

**One unit.** [19] gives per copy $-H^{(3)}/(2880\pi^2)+(6\alpha_{\rm KM}+1/(2880\pi^2))(-H^{(1)})/6$ plus radiation. Fix the lower couplings. Use $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$, or zero and $\lambda_g=n_s(1+1/r)/(34560\pi^2)$, not both. Only the former assigns all of the net curvature stress to the field. With the reference of [19] (119) and static normalization (121), modes carry the conformal factor at each point. The full-slice time strip is causally convex in the unit cylinder, unlike an autonomous half-sphere theory. The $k_{\rm mode}=1$ harmonic is constant $1/\sqrt{2\pi^2}$; the two ladder contributions give increment $\cos(\eta-\eta')/(2\pi^2)$ before rescaling. In [20] (6) the time terms for this mode complete to $(\dot\phi+H\phi)^2/2$ and spatial curvature adds $\phi^2/(2a^2)$. This gives $1/(2\pi^2a^4)$ in physical density, $C_r=4G_{\rm N}/\pi$, fraction $1440/n_s$ for one quantum **in one copy**. Convex mixtures allow smaller expectations. The threshold 162248 and interval enclosures in v7 survive. Only the off-center obstruction binds at $w_-$, only the regular center at $w_+$; strict inner trials and concavity yield the scalar interval $(w_-,w_+]$. At $.7381$ I obtain $c\ell_P\simeq.046156$, waist $16.466\ell_P$, $R(0)\ell_P^2\simeq.04918$. No universal species floor, matched Maxwell state or calculation of stress fluctuations follows.

## 4. Rate, assignment and new external tests

**R12v6P1 / A03l.10.** With $\mathcal H=4WY+2(\ddot W-H\dot W)$ the residual box contribution is $\alpha_c\mathcal H$. The assigned difference has null sum $-(\alpha_c-a_q)\mathcal H=(59/31)\alpha_c\mathcal H$ for $r=10,p_q=9/31$. It is the negative of the **change**, not of the original term. The appendix reproduces both pairs in v7. Since the integrated Hessian has vanishing boundary term,
$$
I_G=-2m_Y,\qquad I_{Q_q}=4B(p_q m_{WY}-m_{XY}),\qquad I_{\mathcal M}=4m_{WY}(\Delta-\Delta_*).
$$
The $\beta_c$ coefficient of the integrated §5 primitive gives $m_{XY}\ge0$; $m_{WY}-2m_{XY}$ is the positive mean of $(Y/c^2)^2$. Strict residual NEC puts the matter zero below the field zero. Only among nonempty matched unshifted lists is $9/31$ maximal by Euler-weighted averaging. At $r=10$ the 680 and 615 waists have distinct rates $2.190740,2.008736$ in inverse Planck lengths for one vector, with $\lambda_g=-59/(172800\pi^2)$. The matter signs differ while both field and total signs stay negative. Replacement of one of $n_v$ vectors by 62 scalars adds 80 box units, requiring $+80/(34560\pi^2)$ compensation; $p_q=9/31-40/(31n_v)$. I get the 680 transition at 244/245; 615 remains negative. This changes content and allocation at fixed geometry **for each count**, not the state in one theory. The varying family has negative assigned averages even at the maximum: my divided truncated-mean controls are below $-.0417921,-.0695517$; error below $2.84\cdot10^{-7}$ by the first omitted term and geometric bound. The overlap with 821 is real, not a discontinuity of a single recipe.

**Mixed shape in v7 (§6.7, A03l.11–11a).** Multiplying $K,q$ by five leaves the geometry unchanged. Independent moments give $.04846527411367811<\Delta_*<.04846527411367813$, negative/positive $I_{\mathcal M}$ at $.02540,.02553$ with the same fixed net coefficients, unique zero near $.025464805042780$. The dimensional integral is not affine. On the zero locus $B=31(u+\Delta_*)/9$ my cleared affine null numerator has lower limit $u_-\simeq.024179462790404$ from the waist. In the last quarter the upper-envelope derivative numerator has 23 negative then 77 positive controls (26/88 at elevated degree 113), a single simple root in $(.80559761,.80559763)$. Tests at $.026211543,.026211544$ bracket the upper limit. First three quarters clear the upper trial, lower quotient positive; the intercept does not vanish at either contact, excluding both endpoints at fixed ratio. Interior slack persists, giving precisely the **open** ratio range near $(9.8132393,10.3484830)$ for both signs, not just a scan. The $1/500$ floor and DEC corner controls suffice. The $-.7374$ waist upper bound is on the zero-locus corners, **not** the whole explicit rate interval (right end $-.73686104$); v7's pointwise failures still hold there.

**Outside v7, [09:00 journal](../../logs/20261230T090002Z.md#the-substitution-threshold-on-a-single-shape).** These are separate analytical checks, not receipt targets.

* **A03l.13 upheld.** At fixed $r=10$ I get exactly the stated rational $u_0\simeq.025131434159592$ and $.02574166506898<u_1<.02574166506899$. The divided lower contact is positive, the last-quarter slope is strictly negative, and 21 negative then 78 positive derivative controls isolate the upper contact in $(.80180,.80181)$. Strict lower trial in 20 leaves, upper trial negative at .8018077. Affinity gives the full closed NEC range, also DEC and the floor. Height $682529\pi/683008$, normal cost $>2.065$, derivative witnesses $>1.29,3.94$. Same domain limits.
* **A03l.14 upheld.** Both signs iff $.1+\Delta_* /(10u_1)<p_q<.1+\Delta_* /(10u_0)$. The edges round to $.2882755990484,.2928472279215$. For one substitution the upper-rate crossing margins at 630/631 have opposite signs in the attached bounds. Thus **631**, not 245, for this different test. Strict interior rates work at 631; $m_{XY}/m_{WY}>.35972$ keeps the field average negative for these lists. Near the upper trial at 631 I get $c\ell_P\simeq.086265$, $R(0)\ell_P^2\simeq.22268$; neither is a validity certificate.
* **A03l.15 upheld.** Write $N/c^2=zM/D^2$ without transfer. At a double interior zero the cubic condition becomes $2xzqM'''+[3(1-2x)q-42xzq']M''=0$ (here derivatives in $x$). Positive controls for the left side and $M''$ at both upper trials exclude the upper contact. Lower simple center and strict interior reconstruct as before. Thus **$[u_0,u_1)$**, opposite endpoint convention from the prescribed one-unit test.
* **A09b.14d–e upheld for the fixed orbit only.** In [21] (4.1) put $h=1/L_{\rm dS}$, $d_C=G_{\rm N}/(180\pi)$ and $y_C=d_C/a^4$. The outer bounce $2h^2 a^2=1+\sqrt{1-4h^2d_C}\cosh(2ht)$ for $0<4h^2d_C<1$ is pointwise smaller than the full de Sitter scale, hence taller than $\pi$ in conformal time. $X=h^2+y_C$, $Y=-2y_C$, $W=2h^2$; positive null contraction, no complete achronal great circle. The original model density from (4) is $3\beta_c h^4+6(\beta_c+2\alpha_c)h^2 y_C+3\beta_c y_C^2$. Dividing by $8\pi G_{\rm N}$ at one-scalar Euler weight yields [21] (4.15) with radiation coefficient $(\beta_c+2\alpha_c)h^2/(240\pi^2)$ before added radiation. A constant and radiation span only $1,y_C$; no signed retuning cancels the quadratic on an interval at nonzero Euler coefficient. This holds for either nonzero load sign on a varying orbit, not constant radius or zero load. The reduced Casimir energy $1/(240a)$ is not a unit quantum. No new dynamical solution or refutation of the reduced WKB calculation.

## 5. Primary-text check

I opened the following versions at the indicated equations, using page images for the difficult scans. Numbers 1–20 follow v7; 21–26 are comparisons in this review.

1. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2#page=2): Condition 1 and following discussion, pp. 2–3: full stress, self-consistency, achronality and a semiclassical regime well below Planck curvature. Neither assignment algebra nor small Planck curvature alone checks all of this.
2. [Urban–Olum](https://arxiv.org/pdf/0910.5925v2#page=8): §III (37)–(42): prescribed localized conformal perturbation and a negative integral, not a residual satisfying these backreaction tests.
3. [Cesar e Silva–Shapiro](https://arxiv.org/pdf/2012.10554v2#page=6): After (14): regularization dependence of the local curvature-square action, not a tunable Euler sign.
4. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1#page=9): (2.13a,b), pp. 14–15 (4.1)–(4.3b): identical first tensor, opposite third with a plus sign, closed homogeneous isotropic vacuum plus radiation. Vector box weight +12. This is a tensor comparison in a specified prescription.
5. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2#page=6): (2.6), Theorem 3(b), (4.2)–(4.3), PDF pp. 4, 6–7: positive all-time closed scale, Einstein equation, bounded scalar polynomial invariants, finite expansion and curvature integrals. Twice their signed difference does not itself determine negativity or the cut locus.
6. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2#page=2): (2)–(4) and next paragraph: reverse normal sign, potential and slice curvature. The extra two coefficient flips here need the separate component calculation.
7. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3#page=9): (2.2), (3.1)–(3.9), §3.1 n. 6 and following counterterm discussion, pp. 5, 8–11: trace-free state term, Majorana counts and −18 vector; the horizon argument excludes AdS slices.
8. [Barceló–Visser](https://arxiv.org/pdf/gr-qc/0003025v2#page=5): §2.3 (2.8)–(2.11): nonminimal scalar integration by parts, including possible internal boundary terms. Not positivity of a product of two different derivatives.
9. [Nakayama](https://arxiv.org/pdf/1211.4628v1#page=4): (2), (13) with adjacent text, (16)–(18), pp. 2, 4–5: flat slicing and box subtraction, not this AdS exterior. No published-error inference.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2#page=13): (2), (16), (18), (23)–(27), n. 6, pp. 7, 13, 15–17: KR width plus π versus twice the width for the specified reflection, no finite curvature-square addition to (25), separate thin-wall condition.
11. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4#page=7): (2.3)–(2.9), (2.15)–(2.16) with following text, (2.27)–(2.28), pp. 7–8, 11: Dirac, −18 in zeta/point-splitting versus +12 dimensional, vacuum constant half their counterterm parameter. Closed de Sitter after continuation, not a short strip.
12. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=13): (2.3)–(2.5), (3.5)–(3.14), pp. 7, 13–16: closed Casimir already in reference radiation; first-order reduction divides by nonzero expansion at (3.8). Expanding the minus term of (3.12) using (3.13) retains minus, unlike the plus in (3.14); not relying on that discrepancy or asserting a journal error.
13. [Santos–Rebouças–Alcaniz](https://arxiv.org/pdf/0807.2443v2#page=2): (1)–(7): inserting $R-\alpha R^2/6$ into the *form* of (2) in our convention gives $f$. Their printed flat scalar has opposite sign; their focusing conditions are not residual inequalities.
14. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353#page=1): Theorem 1: smooth time-oriented spacetime, timelike completeness **and** global hyperbolicity. Not applicable to the lifted static wall.
15. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11): p. 3730 §§V–VI: quantum origin alone versus genuinely small corrections and perturbative selection.
16. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7): pp. 3314–15 (26)–(29), §V: the first-order constrained flat vacuum has nonnegative quadratic energy; explicit cosmological-constant qualification. No stability result for these profiles.
17. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2): pp. 1954–55 (3)–(10), pp. 1957–58 (32)–(39): no particles or nonlocal polarization in the homogeneous comparison. (9) alone gives $\alpha_c=6(\alpha_S+\beta_S),\beta_c=-\gamma_S$ from brackets $2H\dot W-YW,X^2$. (10) is unreduced, (37)–(38) uses $\Lambda(1-\gamma_S\Lambda/3)$. At static unit radius, printed tensor time entries $-18,-6,+3$ yield $-2\beta_S$ rather than $-6\beta_S$ after division by three. The single Ricci–Riemann contraction in (4) and [12] (2.4) leaves a Ricci-square trace term. Differentiating the leading constraint at $\Lambda=3$ misses the spatial defect $2g_{ij}$. Do not infer an off-shell tensor/action dictionary from these comparisons.
18. [Starobinskiĭ 1981](http://jetpletters.ru/ps/1520/article_23236.pdf#page=1): Printed pp. 438–439 (1)–(4): +−−−, photon weights 62 and −18, nonlocal perturbation included. Not the 1980 original.
19. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1#page=19): pp. 13–16, 19–22 (59)–(63), (67), (69a), (79), Prop. 3.1 (92)–(96), (119)–(121): full closed $C^4$ FLRW interval, sufficiently regular homogeneous isotropic state, zero mass, conformal coupling; $I=-H^{(1)}$, static coefficient $1/(480\pi^2)+18\alpha_{\rm KM}$.
20. [Sanders v2](https://arxiv.org/pdf/2007.14311v2#page=6): (6), (24), Theorem 3.1 (32)–(33), pp. 2, 5–7: improved stress and symmetric static two-point functions, $m^2+\xi_{\rm conf}R>0$ (one here). Not general nonstationary dynamics.
21. [Jalalzadeh v1](https://arxiv.org/pdf/2612.15761v1#page=9): (3.25), (4.1)–(4.3), (4.13)–(4.15), (5.1), PDF pp. 8–12. The paragraph below (4.15) expressly requires a state, counterterms and a new solution for dynamical stress. The ordering-dependent WKB polynomial is a separate test.
22. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=6): Definition of CLoc p. 4 and Lemmas 2.1–2.4 pp. 6–8: conformal embeddings and microlocal transport on the image; no fixation of finite stress ambiguities or autonomous boundary theory.
23. [van Holten](https://arxiv.org/pdf/1301.1174#page=19): §8 (113)–(116), PDF pp. 19–20: repeated field values and branching of the Hubble function in single-scalar cosmology, not the radiation-subtracted cubic compatibility test.
24. [Fewster–Kontou](https://eprints.whiterose.ac.uk/id/eprint/155342/8/Fewster_2020_Class._Quantum_Grav._37_065010.pdf#page=11): Journal pp. 9–10 (22)–(25): an initial submanifold gives a shape term and the screen sign convention differs. With both endpoints fixed that term is absent; §2 uses the spacelike-positive index.
25. [Ling–Ohanyan–Woolgar](https://arxiv.org/pdf/2510.26675v1#page=9): (1.1), (2.8), Theorem 3.1(i), (3.9)–(3.11): for $\beta=0$, positive $f$, weight $-\log f$, excess one, weighted Ricci on nulls is the residual divided by $f$. Their global sign and ordinary null completeness plus a line give a hypersurface, not a result on an incomplete chart under only a line hypothesis.
26. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2#page=4): Theorem 1.6(i), following paragraph and proof before (5.4) p. 20: distinguish the printed finite-dimension clause from the weighted completeness used in the conformal proof. See [25] for the other argument.

**Unchecked:** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339) (publisher PDF 403, full-text endpoint 401), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) (HTML, no article equations). No exhaustive priority clearance. [12] and [18] do not fill these gaps.

## 6. Statement, archive and provenance audit

I compared all **54** public files at [ac594619384a5e967345031d24b2ecf6b5ba4809](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) byte-for-byte to the local export and hashed 7 + 7 + 34 inputs against both the checksum files and receipt maps. I used read-only `proof_status` for these existing projects and their named roots, no proof jobs. The following are **recorded** plain / paranoid acceptances with exit 0. Digests are SHA-256 prefixes of statement, Main and receipt file in that order.

| Project and targets | Hashes | Records |
|---|---|---|
| Closed [Challenge 274–278](../proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278) / [Main 8612–8630](../proofs/anec-effective-coupling-wide/src/Main.lean#L8612-L8630) | `27848f7b387b`, `8afe4e9689c0`, `0d4e740ee2e9` | [120 / 121](../proofs/anec-effective-coupling-wide/receipts.json) |
| Static [273–276](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276) / [8636–8650](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636-L8650) | `94eebbe78717`, `b9125fd73d71`, `5a658f44cf10` | [123 / 128](../proofs/anec-effective-coupling-static-wide/receipts.json) |
| Bridge [274–281](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281) / [573–601](../proofs/anec-effective-coupling-wide2/src/Main.lean#L573-L601) | `0af3d1e8e98b`, `4f6b9ac3bd18`, `f30924c65517` | [155 / 161](../proofs/anec-effective-coupling-wide2/receipts.json) |

The statements agree through line 262 apart from a heading. Lines 19–64 define the coordinate curvature, Hessian and both signed tensors; 103–134 the affine solution on all real parameters, nonzero null tangent, componentwise absolutely continuous competitors future timelike a.e., and range-based achronality. Lines 158–191 require the smooth Lorentzian congruence, inverse time sign, smooth symmetric conservation, every Einstein component and integrability of the **total** contraction. Lines 199–237 require a single positive smooth conformal representation and the conserved decomposition with the residual tested on all causal or all null vectors; 245–262 impose the actual pointwise Schouten equation and $F>0$, not the frozen multiplicity gloss. Unused flat and radiation definitions are not premises. Closed roots negate W with both positive multipliers, W with $F$, N with $F$ for $10$–$28$; reversed static roots negate N with both and with $F$ only. Bridge clauses 1–3 and 4–5 repeat those on $7$–$10$. These are separate quantified negations, not a common-witness conjunct. The specification `sorry` is not a proof. No DEC, numerical floor, mirror WEC failure, other ratios, extensions, line lemma, scalar, transfer, assignment or state is asserted by these targets.

I compared the nested diagonal factors and `gamH` at closed Main 4475–77, 5647–48 and [W2Base3](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base3.lean#L291-L293) 291–93, 1463–64. Successive circles give products of squared hyperbolic secants, and the triangular inverse solves from index three downward; the line maps to the selected great circle, not the gnomonic components in unchanged coordinates. Static Main 3066–67, 3882–83 uses the sector directly. Closed Main 6167–68, 6850–51, 7507–08 and bridge W2PaDefs/W2PbDefs 15–16 use powers of $T^2$. This matches the analytical dictionary, not a formal equivalence theorem.

All three [toolchains](../proofs/anec-effective-coupling-wide/lean-toolchain) use Lean 4.35.0. [Lake](../proofs/anec-effective-coupling-wide/lakefile.toml), [resolved manifest](../proofs/anec-effective-coupling-wide/lake-manifest.json) and exported Mathlib HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. The `inputRev` tag is `v4.35.0`, not that literal commit; I saw a manifest-out-of-date warning in the failed bridge lemma record. The identical package arrays include plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. [Closed](../proofs/anec-effective-coupling-wide/comparator.json), [static](../proofs/anec-effective-coupling-static-wide/comparator.json), [bridge](../proofs/anec-effective-coupling-wide2/comparator.json) each compare Challenge to Main on one corresponding `MasterConjecture` target, enable nanoda and permit `Classical.choice`, `Quot.sound`, `propext`. The records report nanoda and lean-default, paranoid adding leanchecker-paranoid, lean4lean, con-leche and con-ron. Locks intact; IDs, modes, hashes, finish times and outcomes match the status entries.

**Order (December 2026 UTC).** I inspected historical Feff3 records only for the search, not to run their code. On 11th the 23:30:23 definition used the 300 + 40 grid and tail-divided objective; the 23:35:11 paired solver used height weight 10, the two lower constraints, 600 steps and tolerance $10^{-12}$. The 23:35:41 degree-five continuation returned and reused the entire fitted vector from the §4.1 seed, descending 20–28 → 14–20 → 10–14. I rescaled the 23:35:45 numerical output by 1000 and −100000 respectively, recovering all **24** integers, largest distance to nearest integer .474210 rounded. Thus [Feff3](../anec/round2/feff3.md#L32) `565a8dbe4b4f` abbreviates the objective; [earlier recovery](../../logs/20261228T070002Z.md#L98) `e658bee1f356` and the 09:00 account agree. No rerun, completeness of restarts or public archive of the fits. The varying [profile](../anec/round2/afgap.md) `773c1a1d2ce9` is separate.

On 11th closed lock 23:51:59, proved 150 at 23:58:02, static lock 23:59:00. On 12th closed plain 00:02:25, bridge lock 00:06:20, closed paranoid 00:13:21, failed static 152 at 00:22:26, proved 153 at 00:26:35, static finishes 00:30:07 and 01:21:43. Failed 177 at 04:00:48 is the 8,122-line monolith `0bd6ae7bd9e2`, unlike the first two lemma bodies that hash to their exported Mains. The [first report](positive-coupling.review.md) digest `8d116a90` matches my hash of the **internal** 04:50:08 manuscript write, before bridge finishes 07:11:09 and 09:29:39. Those comparisons instead bind a 603-line Main with 27 reachable W2 imports. The [split note](../anec/round2/feff4.md#L60-L63) reports build success and a 300-second declaration audit timeout; no successful submission or axiom list from that stage. Comparator acceptance is separate.

The v2 hash `385fd920` from reports 2–4 matches my public downloads at [09bb91e](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) and [8c403a4](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23), then `1a361122` at [fdf8f32](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) and the proof pin. The backfill has bridge 155 alone (`44f37203`); both later records add 161 with all 34 input hashes unchanged. Reports 5–6 bind v4 `b53ff746`, 7–8 v5 `5cce6e00`; I also hashed the original checkout's v6 `98cf6154de67`, matching 9–10, not this revision. Historical files and local status do not demonstrate contemporaneous publication, full edit order, original resolution/cache/binaries, successful split submission or a clean replay. Missing history is **internal-only, not replayable**; see [archive limits](../proofs.md).

## 7. Disposition ledger on the header digest

“Met” concerns only v7 within this review's scope. It neither revises a sibling disposition nor clears submission. Manuscript sections below are on the header digest.

| ID | Recheck and disposition |
|---|---|
| R12a, S03c/.4, R2, S10.6 | Met §§2, 6.3–4: both prescriptions, Majorana/Dirac, full-action sign, third tensor, static vacuum and one-copy units. |
| R12b, S03d/.5 | Met §1, Appendix A: domain-wall comparison, both coefficients reversed, no physical Euler transfer. |
| R12c, R12M1/R12-M1/A03-M1, S03.6 | Met §2: pointwise rank, unique metric coefficient and curve regularity; no choice of smooth factors. |
| R12M1.1/R12-M1.1, A03n–n.3, R23v6E2/P4a | Met §2, §4.5: mixed eigenvalue and product sign, whole-square constant and opposed slopes; R12v7P3 for comparison. |
| R12d | Met Appendix A: [10] boundary choices, exterior and junction distinct. |
| R12e, R1, S10.4 | Partial §7: public sources, maps and target scope checked; independent clean replay, manifest provenance and full original sequence **open**. |
| R12e.1 | Met disclosure: failed monolith and timeout distinguished from split comparisons. No reconstructed audit. |
| R12e.2 | Met retrospective-publication distinction: both receipt versions and maps compared. |
| S03a/.1, A03j.2, R23v6M2 | Met §§4.4–5: common $x=1/4$ bounds, raw tests, normal lower witness. Synthesis alternative not endorsed. |
| S03.2, R23v3E5/v4M1, R12-C7.3, R12-P8.3 | Met §5: nonstrict half-floor for positive $C_\star$ only, corrected end length and separate causal vector. |
| S03b/.3, R5, R12P1/R12-P1/A03-P1, A03k | Met §§3, 6.2, A.1: DEC, normalized density, conserved inversion, mirror SEC, no stability inference. |
| S03e/.7, A03f.1, R12-P6.4, A03v5-C4 search | Met §4.1 for recipe and one historical continuation, independently recovered. Public restart trail still open. |
| S03e.1 | Met §§4.3–4: all 876, raw minima and normalized bounds distinguished, no profile optimality claim. |
| R3 analogue, S10.1/b, A03i.3–5, R23v4P3 | Met §§4.5, 6.1, 6.7: simultaneous tests fail even where Planck scales decrease. Unrestricted question open. |
| R4/R6 analogues, A03i.6/.6a, R23v5M3/P4 | Met §5, Appendix A: domain cuts, global signs, achronality, completeness, extension class and inclusive varying cutoff separately. |
| R12P2/R12-P2/A03-P2, A13b.6, R12-P8.2 | Conditional §§6.3–5: full vacuum comparison and reference change checked; autonomous chart or vector states and physical control not established. |
| R12-C7.1, R12-C7.2, R12-P8.1 | Met §6.5: stronger 8876 exclusion, nonattainment and both equality outcomes. |
| A03h.1/.2/.2a/.3/.4/.5/.5a/.6/.6a–c, R23v3E2/E2a–d/E3 | Met as scoped §§6.2, 6.4–5: endpoint versus interpolant, absolute versus fractional and limiting coefficients, integer interval and saturation. No general multi-field claim: .5b/.7 are not additional chart targets. |
| R12v6P3, R12-C9.1/C9.1, A03h.8 | Met Table 3, §6.4: both sides of both thresholds, variable tail, separate pieces and unknown state. |
| R12v6P1, A03l.10 | Met §6.6: coefficient baseline and both signed pairs; see new P1 for a different multiplier. |
| R12v6P2, A03h.6b–c, R23v6P4, S11b.4 | Met conditional mathematics §6.5, [19,20]; new P2 for abstract scope. |
| R12-C9.2/C9.2, A03l.9 | Met §6.6: physical rates and compensation, not a common radius. |
| R12-C9.3/C9.3, R12v6P4 | Met abstract, §§6.2–7: changing potential allowed, no identification of assignment, occupation and net-law changes. |
| R23v5P2, A03l/.1–2a/.4–6a/.12, R23v6P1 | Met §§6.6–7 for printed moments, two thresholds, matched-list maximum, 244/245 and seam signs. Continuous path .3/.3a–b not required by the fixed-shape proof; not recertified here. |
| R12v6E1, A03l.11–11a | Met §6.7: fixed assignment, both signs, open ratio window and derivative costs. Separate external .13–15 and A09b.14d–e in §4 above. |
| R7, S10a/.2, A03v5-C1, R12-P6.2, R12-P8.4 | Met §1 locally: one flat-first synthesis; independent value in contact, certificates and assignment. [Catalog supersession label](../../README.md#L143) still needs separate reconciliation. No endorsement of unrelated synthesis cells. |
| A03v5-C3 | Met §7: coordinate dictionary, not equality of components before pullback. |
| S10d/.7, S10e/.8, R12-P6.3, A03v5-C4 notation | Met §§1–5: line, residual, chart, common notation and numbered sources. Distinguish gravity-only multiplier as above. |
| R9, S10c/.3/.10 | Met: local-law cosmology, not propulsion, P05 or a publicly verified workflow. |
| S11a/.1, S10.9 | Open: original equations listed in §5 above, no priority clearance. |
| S11b/.1, R12-C7.4 | Met for cited editions: vacuum integration constant, frequency, static control and reduction. Journal sign unchecked. |
| S11b.2/.2a–b, A03v5-C2, R12-P6.1 | Met §6.3 as an equation comparison only; three distinct Simon regimes. |
| S11b.2c–e | Decline off-shell conservation, lapse/action or differentiated-clock inference from [17]; independent edition/action audit remains open. |
| S11b.3 | Met §2: Jordan form, not identity of signs or energy conditions. |
| S12a, S10.5 | This physics report and independent calculation supplied. Require a separate correctness report on identical bytes. |
| S12b | Signed derivations, calculation and chronology supplied; missing historical artifacts and clean replay remain open. |
| S12c, R8 | Individual dispositions here. **Hold** for clarifications, unresolved evidence and human QFT-on-curved-spacetime specialist assessment. Neither peer nor human sign-off. |

## 8. Self-contained independent calculation

Save the Python block as `r12_physics.py`; command: `python3 r12_physics.py` (standard library, assertions enabled). I executed this block in an isolated CPython 3.12.3 namespace. Source SHA-256 with LF and final newline: `04696156e6b0a193eafc971853227fd2bad75209fa8cc720c44c6934e64beb20`. No proof engine, archived code, optimizer or external file required. Observed output follows the code.

Assumptions: four dimensions, the curvature sign and unreduced law of (1), normal rate one in shape calculations, $8\pi G_{\rm N}$ absorbed, exponential ends, and the stated field split. In `data`, $X,Y,W$ are **numerators** over $D=(Kq)^2$; `M` is the numerator of $N/(c^2z)$ over $D^2$, `T` is the response to **$u$**, hence the negative box response after scaling. The exact conservation identity independently tests that sign. `ctrl` uses unnormalized coefficients after projective substitution, scaled by a common positive integer; the two child lists implement its left and right half restrictions. `ctrl0` instead returns normalized controls. For the moments the radius bound on $1-q/L$ in the code uses its own series center `L`; the first omitted term times the decreasing ratio bound is less than $10^{-19}$ per mean. For the varying family, degrees after extraction follow from quadratic $q$, degree at most eight for $X,Y,W$ numerators and 18 for the stress numerator; division by $u$ and seven powers of $1-q$ give at most 31 for the truncated means. Interpolation at positive integers is polynomial reconstruction, **not** testing large $u$ as physics. `check` is for exact signs, printed decimals are rounded diagnostics. The last scale line uses the lower decimal trial for the upper mixed endpoint. Neither those decimals nor finite jet evaluations constitute an interval or global proof.

```python
from fractions import Fraction as Q
from math import comb, pi, sqrt, lcm
from itertools import zip_longest

# Slice stereographic coordinates centered at the evaluation point:
# g=diag(e, b^2 h/(1-e h_ij y^i y^j/4)^2), h=diag(-e,1,1).
def jet(e,b,H,U1,U2,U3):
    # U1,U2,U3 are successive derivatives of H. Only normal derivatives survive.
    I=range(4); h=[e,-e,1,1]; g=[Q(e)]+[b*b*a for a in h[1:]]
    def dg(i,j): return 2*H*g[i] if i and j==0 else 0
    def dd(i,j,k):
        if not i or j!=k:return 0
        return g[i]*(e*h[j] if j else 2*U1+4*H**2)
    def chr(i,j,k,a=None):
        d=lambda m,n: dg(m,n) if a is None else dd(m,n,a)
        top=(i==j)*d(i,k)+(i==k)*d(i,j)-(j==k)*d(j,i)
        if a is not None:top-=2*dg(i,a)*chr(i,j,k)
        return top/(2*g[i])
    def ric(j,k):
        return sum(chr(i,j,k,i)-chr(i,j,i,k)+sum(
            chr(i,i,m)*chr(m,j,k)-chr(i,k,m)*chr(m,j,i) for m in I) for i in I)
    assert all(ric(i,j)==0 for i in I for j in I if i!=j)
    r=[ric(i,i) for i in I]; s=sum(a/d for a,d in zip(r,g)); rr=sum((a/d)**2 for a,d in zip(r,g))
    U=1/b**2; X=H**2+U; Y=U1-U; W=2*X+Y
    Wp=U2+4*H*U1-2*H*U; Wpp=U3+4*(U1**2+H*U2)+(4*H**2-2*U1)*U
    assert s==-6*e*W and r[0]==-3*(X+Y)
    hs=[-6*e*(Wpp*(i==0)-chr(0,i,i)*Wp) for i in I]; box=sum(a/d for a,d in zip(hs,g))
    for al,be in [(0,0),(-1,0),(0,1)]:
        rho=3*X-3*be*X**2+al*(3*Y*W-6*H*Wp)
        N=-2*Y*(1-2*al*W-2*be*X)+2*al*(Wpp-H*Wp)
        for i in I:
            A=2*hs[i]-2*g[i]*box+g[i]*s*s/2-2*s*r[i]
            C=r[i]**2/g[i]-2*s*r[i]/3+g[i]*(s*s/4-rr/2)
            T=r[i]-s*g[i]/2-e*(al*A/6+be*C)
            assert T==(rho if i==0 else -e*(N-rho)*g[i])
for e in (-1,1):
    for H in (-2,0,3):
        for m in (-1,0,1):jet(e,Q(3,2),Q(H,3),Q(m,2),Q(5,7),Q(-2,9))
print('signed metric jets',18,'separate coefficient checks',54)

class P(list):
    def __init__(self,c):
        super().__init__(c)
        while len(self)>1 and not self[-1]:self.pop()
    def __add__(self,a):return P(b+c for b,c in zip_longest(self,poly(a),fillvalue=0))
    __radd__=__add__
    def __neg__(self):return P(-c for c in self)
    def __sub__(self,a):return self+-poly(a)
    def __rsub__(self,a):return -self+a
    def __mul__(self,a):
        a=poly(a); out=[0]*(len(self)+len(a)-1)
        for i,b in enumerate(self):
            if b:
                for j,c in enumerate(a):out[i+j]+=b*c
        return P(out)
    __rmul__=__mul__
    def __pow__(self,n):
        if n==0:return P([1])
        t=self**(n//2);return t*t if n%2==0 else t*t*self
    def d(self):return P(i*self[i] for i in range(1,len(self))) if len(self)>1 else P([0])
    def at(self,t):
        v=0
        for c in self[::-1]:v=v*t+c
        return v
    def stripx(self):
        assert not self[0];return P(self[1:])
def poly(a):return a if isinstance(a,P) else P([a])
x=P([0,1]);z=1-x

def ctrl(f,l=0,r=1,n=None):
    if n is None:n=len(f)-1
    assert n>=len(f)-1
    v=lcm(l.denominator,r.denominator);a=int(l*v);d=int((r-l)*v)
    scale=lcm(*(c.denominator for c in f)); b=[0]*(n+1)
    for i,c in enumerate(f):
        m=int(c*scale)*v**(n-i)
        for j in range(i+1):b[j]+=m*comb(i,j)*a**(i-j)*d**j
    return [sum(b[j]*comb(n-j,i-j) for j in range(i+1)) for i in range(n+1)]
def check(f,l=0,r=1,depth=0,weak=False,n=None):
    def go(b,k):
        if min(b)>0 or weak and min(b)>=0:return 1
        assert k>0 and b[0]>=0 and b[-1]>=0
        left=[];right=[];m=len(b)-1
        for j in range(m+1):
            left.append(sum(b[i]*comb(m-i,j-i)*2**(m-j) for i in range(j+1)))
            right.append(sum(b[i]*comb(i,j)*2**j for i in range(j,m+1)))
        return go(left,k-1)+go(right,k-1)
    return go(ctrl(f,l,r,n),depth)

# A different reduction: first form density and compare its derivative
# coefficient by coefficient against the Hessian null law, without dividing by H.
def data(K,q):
    j=q-2*z*q.d();D=(K*q)**2; X=K*K*x*j*j+z*q**4
    Yz=K*K*(q*j+2*x*(q*j.d()-j*q.d()))-q**4; Y=z*Yz; W=2*X+Y
    def derivatives(m):
        V=2*(q*m.d()-2*q.d()*m)
        return V,q*(z*V+2*x*(z*V).d())-6*x*z*q.d()*V
    V,J=derivatives(W)
    R=(3*X*D,-3*X*X,6*K*K*x*j*z*V-3*Y*W)
    A=-2*Yz*D;E=4*X*Yz;T=-4*W*Yz-2*K*K*(J-x*j*V)
    for m,t in zip(R,(A,E,T)):
        assert 2*(q*m.d()-4*q.d()*m)+3*j*t==[0]
    return D,X,Yz,W,R,A,E,T,derivatives(Y)
def mean(f):
    m=len(f)-1
    return Q(sum(c*comb(2*i,i)*4**(m-i) for i,c in enumerate(f)),4**m)
def moments(K,q,X,Yz,W):
    # Integer comparison via q^-3 = sum (j+2 choose 2) (1-q/L)^j / L^3.
    a=q.at(1);b=q[0];check(q-a,weak=True);check(b-q,weak=True)
    L=(a+b+1)//2;h=Q(L-a,L); n=166; t=P([1]); series=P([0]);Y=z*Yz
    for i in range(n):
        series=series+comb(i+2,2)*L**(n-1-i)*t;t=t*(L-q)
    out=[]
    for f in [K**2*q*q*Y,X*Y,W*Y]:
        tail=Q(sum(map(abs,f))*comb(n+2,2),L**3*K**5)*h**n/(1-h*Q(n+3,n+1))
        assert tail<Q(1,10**19)
        out.append(mean(series*f)/(K**5*L**(n+2)))
    return out

rows=[(680,[-820,485,-446,289,-129],10,14,2631,1813),
      (760,[-558,223,-195,109,-57],14,20,2229,1517),
      (821,[-388,101,-88,38,-24],20,28,1759,1238),
      (616,[-1080,868,-980,1035,-1008,669,-235],7,Q(17,2),3282,2609),
      (615,[-1069,817,-890,898,-850,550,-194],Q(17,2),10,2674,2212)]
half=Q(1,2);quarter=half/2;three=3*quarter;tests=0;ons=[];br=[]
for i,(K,co,r0,r1,s0,s1) in enumerate(rows):
    q=P([1000]+co); assert mean(q)<K
    D,X,Yz,W,R,A,E,T,(Yp,Ypp)=data(K,q);Y=z*Yz
    check(W);y=Q(Y[0],D[0]);assert y>0;check(y*D-Y,weak=True);check(y*D+Y)
    a,b,d=moments(K,q,X,Yz,W); assert a>0 and 0<2*b<d
    for o,(r,s) in enumerate(((r0,s0),(r1,s1))):
        u=Q(s,100000);B=r*u; M=A+B*E+u*T;F=D-2*B*X+2*u*W
        S=R[0]+B*R[1]+u*R[2]; wide=i<3
        if wide:
            idx=2*i+o; eps=Q([12328076,2489533,10101781,2920759,9037860,2651573][idx],1000)
            for pol,n,cuts in [(M,41,[[half,three],[half],[half],[],[],[]][idx]),
                               (F-K*K*eps,21,[half] if o else []),(S,42,[])]:
                for l,h in zip([0]+cuts,cuts+[1]):
                    assert min(ctrl(pol,l,h,n))>=0;tests+=n+1
            for f,v,dep in [(F,K*K*Q('4978.757'),11),(M,K**4*689885673,16),
                            (S,K**4*Q('45612791422.8267'),0)]:check(f-v,depth=dep,weak=True)
        lo,hi,cap,at=(6575,40,1200,1069) if wide else (10000,90,1300,1220)
        check(10**6*F-lo*D,depth=7);check(cap*D-2000*B*X,depth=7)
        assert (1000*F-hi*D).at(quarter)<0 and (2000*B*X-at*D).at(quarter)>0
        for f in (S-3*(1-B)*D**2,S-z*M,2*S-z*M-3*D**2,M-Q(1,200 if wide else 500)*D**2):check(f,depth=3,weak=True)
        for sg in (1,-1):
            for f in (6*u*W,3*B*(X+Y),B*(3*X+Y)):check((21 if wide else 23)*D+10*sg*f,depth=3)
        assert 3*B*(X[0]+Y[0])>Q(18 if wide else 20,10)*D[0]
        def first(n):return 10000*B*x*z**2*Yp**2-(n*y*K*K)**2*q**6
        def second(n,sg):return n*y*K*K*q**4+sg*100*B*z*Ypp
        assert first(129 if wide else 124).at(Q(13,50)**2)>0 and second(386 if wide else 376,1)[0]<0
        check(-first(140 if wide else 133),depth=3)
        for sg in (1,-1):check(second(428 if wide else 415,sg),depth=3)
        def dx(p):return ((p.d()*D-p*D.d()).at(Q(3,10))/D.at(Q(3,10))**2)
        assert dx(2*u*W)<Q('-.017') and dx(F)>Q('.015')
        G=3*X*D-S; O=A-M
        for f in [G,2*G-z*O,(O*q[0]**8-O[0]*z*q**8).stripx()]:check(f)
        onset=-3*O[0]/(4*B*q[0]**8);ons.append(onset); assert Q('.472')<onset<Q('.642')
        assert E[0]>0>E.at(half) and T[0]<0<T.at(half)
        delta=B*Q(9,31)-u; im=-2*a+4*delta*d; iq=4*B*(Q(9,31)*d-b)
        check(576*D-2000*delta*W,depth=2)
        assert iq<0 and (im>0)==wide and (A-delta*T)[0]<-D[0]**2*half
        ppm=750000*M*(1/B);den=z*q**8
        j=[4799,5092,8527,7070,8111,5996,3653,3627,5570,6018][2*i+o]
        check(ppm-j*den,depth=8);assert (ppm-(j+1)*den).at({2:Q(117,1024),4:Q(83,1024)}.get(2*i+o,0))<0
        raw=1000*B*ppm; vx=[0,Q('.10565'),Q(203331,2500000),0,0][i]
        check(raw-804467*den,depth=3);assert (raw-2853625*den).at(vx)<0
        if i==3 and o:assert (raw-804468*den)[0]<0
        if i==2 and not o:check(raw-2853624*den,depth=12)
        if i*2+o not in (2,4):check((ppm*den[0]-den*ppm[0]).stripx(),depth=3)
        if i!=1:assert (ppm-8875*den).at(Q(83,1024) if i==2 else 0)<0
        else:br.append(ppm)
        if i==0 and o==0:
            assert M.at(Q('.804641'))<689885674*K**4
            assert (2*B*X-Q('1.1995')*D).at(Q('.229'))>0
        if i==0 and o:assert F.at(Q('.264156'))<Q('4978.758')*K**2
        if i==2 and o:assert (F-Q('.006577')*D).at(Q('.276'))<0
        if i==0 and o==0:
            for n in (244,245):print('680',n,'%.11g'%float(im-4*B*Q(40,31*n)*d))
        if r==10:
            print('r10',K,'c lp %.6f, IM %.9f, IQ %.9f'%(sqrt(360*pi*B/62),im,iq))
            print('box original/difference',[(round(float((u*T*z).at(v)/D.at(v)**2),6),round(float((delta*T*z).at(v)/D.at(v)**2),6)) for v in (0,half)])
print('comparisons',tests,'model onset range %.9f %.9f'%(min(ons),max(ons)))

q=P([1000]+rows[1][1]); den=z*q**8; mix=lambda w:br[0]+w*(br[1]-br[0]);
def offcenter(p,q,w):
    den=z*q**8; lo=w-Q('.002');hi=w+Q('.002')
    exc=p*den.at(w)-den*p.at(w)
    check(exc,0,lo,8);check(exc,hi,1,8)
    st=z*q*p.d()+(q-8*z*q.d())*p
    check(st.d(),lo,hi)
    check(2*x*z*q*st.d().d()+((3-4*x)*q-30*x*z*q.d())*st.d(),lo,hi)
offcenter(br[0],q,Q(117,1024))
pair=mix(Q(30340,30340+31206));offcenter(pair,q,Q('.1093'))
check(pair-8769*den,depth=6);assert (pair-8770*den).at(Q('.1093'))<0
q8=P([1000]+rows[2][1]);d8=data(821,q8)
offcenter(d8[5]+Q('.3518')*d8[6]+Q('.01759')*d8[7],q8,Q(83,1024))
L=Q('.1');U=Q('.11');pts=(Q('.10565'),0)
for i,w in enumerate((Q('.737'),Q('.739'))):
    p=mix(w); st=z*q*p.d()+(q-8*z*q.d())*p
    turn=2*x*z*q*st.d().d()+((3-4*x)*q-30*x*z*q.d())*st.d()
    assert (p-8875*den).at(pts[i])<0 and st.at(L)<0<st.at(U)
    check(st,0,Q('.01'));check(p-8876*den,Q('.01'),L);check(p-8876*den,U,1)
    for obj in (turn,st.d(),br[1]-br[0]):check(obj,L,U)
assert br[0][0]>br[1][0];p=mix(Q('.7381'));check(p-8875*den,depth=7)
assert all((p-8876*den).at(v)<0 for v in pts)
for i,w in enumerate([Q('.738137691947'),Q('.738137691948')]):
    p=mix(w); comp=p*den[0]-den*p[0]
    if i:check(comp,L,U,14)
    else:assert comp.at(Q('.10562681'))<0
    print('center ppm %.11f, r %.12f'%(p[0]/den[0],1/((1-w)/14+w/20)))
need=Q(1440*10**6,162248)
for w in (Q('.738036404'),Q('.738143418')):check(mix(w)-need*den,depth=17)
for w,v in [(Q('.738036403'),Q(13845,131072)),(Q('.738143419'),0)]:assert (mix(w)-need*den).at(v)<0
print('unit ppm %.8f %.8f'%(1440e6/162247,need))
K=3335;q=P([5000,-4349,2757,-2674,2054,-1366,550,-194])
D,X,Yz,W,R,A,E,T,(Yp,Ypp)=data(K,q);Y=z*Yz
ma,mb,md=moments(K,q,X,Yz,W);error=Q(1,10**19)
lo=Q('.04846527411367811');hi=Q('.04846527411367813')
assert 2*lo*(md+error)<ma-error and ma+error<2*hi*(md-error)
assert mb-error>Q('.35972')*(md+error)
print('mixed',mean(q)/K,'moments %.15f %.15f %.15f'%(ma,mb,md))
print('rate zero %.15f'%(31*ma/(118*md)))
y=Q(Y[0],D[0]);check((y*D-Y).stripx());check(y*D+Y)
v=Q(13,50)**2
for B in (Q('.2496'),Q('.25'),Q('.254')):
    print('D witnesses',float(B),'%.8f %.8f'%(sqrt(B*v)*abs((z*Yp).at(v))/(K**2*q.at(v)**3*y),B*abs(Ypp[0])/(K**2*q[0]**4*y)))
for u in [Q('.02540'),Q('.02553')]:
    B=10*u;delta=B*Q(9,31)-u; M=A+B*E+u*T; F=D-2*B*X+2*u*W
    check(F-D*Q('.02'));check(M-Q('.004')*D**2,depth=1);check(R[0]+B*R[1]+u*R[2]-z*M)
    check(Q('.485')*D-2*delta*W)
    print('mixed',float(u),'IM %.12f, gravity %.8f, waist %.8f'%(-2*ma+4*delta*md,1-2*delta*W[0]/D[0],(A-delta*T)[0]/D[0]**2))
# Tighter than needed; use a second independent contact certificate at fixed r=10.
for fix in [False,True]:
    for de in ([lo,hi] if not fix else [0]):
        ratio=10 if fix else Q(31,9); C=A+ratio*de*E; J=T+ratio*E
        u0=-Q(C[0],J[0]); assert J[0]>0>C[0]
        check((C+u0*J).stripx()); check(-J,three,1); check(-Yz,three,Q(7,8))
        y0,y1=map(Q,['.80180','.80181'] if fix else ['.80559761','.80559763'])
        t0,t1=map(Q,['.02574166506898','.02574166506899'] if fix else ['.026211543','.026211544'])
        n=C*J.d()-J*C.d(); h=ctrl(n,three,1); assert n.at(y0)<0<n.at(y1)
        assert all(h) and sorted(a>0 for a in h)==[a>0 for a in h]
        if not fix:assert sum(v<0 for v in ctrl(n,three,1,113))==26
        for a in range(3):check(C+t1*J,a*quarter,(a+1)*quarter)
        assert (C+t1*J).at(Q('.8018077' if fix else '.8056'))<0
        leaves=check(C+t0*J,depth=28)
        for u in ([Q('.025'),Q('.026')] if fix else [Q('.024'),Q('.027')]):
            B=ratio*(u+de);check(Q('.998')*D-2*B*X+2*u*W,depth=1);check(R[0]+B*R[1]+u*R[2]-z*(C+u*J),depth=1)
            if not fix:
                assert ((Q('.956')*D-2*B*X+2*u*W).at(quarter)<0 and 3*B*(X[0]+Y[0])>Q('2.05')*D[0])
                assert (A-de*T)[0]<-Q('.7374')*D[0]**2
        print('fixed ratio' if fix else 'zero locus','u0 %.15f, variations %d/%d, leaves %d'%(u0,sum(i<0 for i in h),sum(i>0 for i in h),leaves))
        if fix:
            assert u0==Q(608435491691322500,24210138101454250911)
            for t in (t0,t1):
                dd=(C+t*J).d().d();check(dd,y0,y1)
                check(2*x*z*q*dd.d()+(3*(1-2*x)*q-42*x*z*q.d())*dd,y0,y1)
for n in [630,631]:
    c=10*(Q(9,31)-Q(40,31*n))-1
    print(n,'cross margin %.12g %.12g'%(c*t0-hi,c*t1-lo))
    assert (c*t1-lo<0 if n==630 else c*t0-hi>0)
print('p edges %.13f %.13f'%(Q(1,10)+lo/(10*t1),Q(1,10)+hi/(10*u0)))

# Varying-family checks.  Interpolation nodes u=1,...,n+1 are algebra only.
from functools import lru_cache
@lru_cache(None)
def weights(n):
    rows=[];end=Q(37,2000)
    for i in range(1,n+2):
        a=P([1]);b=1
        for j in range(1,n+2):
            if i!=j:a=a*(x-j);b*=i-j
        rows.append([v/b for v in ctrl0(a,end)])
    return list(zip(*rows))
def ctrl0(a,t):
    n=len(a)-1
    return [sum(Q(comb(i,j),comb(n,j))*t**j*a[j] for j in range(i+1)) for i in range(n+1)]
def variable(u):
    k=2000;q=P([k])+u*P([-7400,16180,-2174,-1880,389])+20*u*u*P([-415,668,5020,-2246,-4027])
    D,X,Yz,W,R,A,E,T,(v,j)=data(k,q);B=(1+Q(11,5)*u-Q(57,4)*u*u)/2
    F=D+2*u*W-2*B*X; M=A+B*E+u*T; S=R[0]+B*R[1]+u*R[2]
    def stripz(f):
        out=[];b=0
        for c in f:b+=c;out.append(b)
        assert not b;return P(out)
    g=stripz(F-(1+4*u-2*B)*D)*Q(1,k**4*u)
    J=M*Q(1,k**8*u**2);Y=z*Yz; delta=Q(9,31)*B-u
    f=Y*(-2*D+4*delta*W)*Q(1,u*k**8);h=4*B*Y*(Q(9,31)*W-X)*Q(1,u*k**8)
    t=sum((comb(i+2,2)*(k-q)**i*k**(7-i) for i in range(8)),P([0]))
    R0=lambda f:P([mean(t*f)/k**7])
    return [q-1860,2140-q,F*Q(1,u),S-z*M,J,g,11*u*D-Y,11*u*D+Y,
            P([(2*z*v-130*k*k*u*q**3).at(Q(4,25))]),P([(j-108*k*k*u*q**4)[0]]),
            P([Yz.at(1)*Q(1,u*k**4)]),f,h,R0(f),R0(h),
            P([T[0]*Q(1,u*k**8)]),P([T.at(half)*Q(1,u*k**8)]),
            P([E[0]*Q(1,u*k**8)]),P([E.at(half)*Q(1,u*k**8)]),W,3*D-10*delta*W]
# Y,Y1,Y2 tests need their common factor u removed before strict comparisons.
vals=[variable(i) for i in range(1,34)]
for j,n in enumerate([2,2,9,18,16,9,7,7,9,11,7,17,17,31,31,15,15,15,15,8,10]):
    series=[v[j]*Q(1,i if j in (6,7,8,9) else 1) for i,v in enumerate(vals[:n+1],1)]
    assert sum((((-1)**(n-i))*comb(n+1,i)*f for i,f in enumerate(series)),P([0]))==vals[n+1][j]*Q(1,n+2 if j in (6,7,8,9) else 1)
    controls=[sum((f*w for f,w in zip(series,row)),P([0])) for row in weights(n)]
    if j==4:
        lead=controls[0]*Q(3,4);check(lead-Q('.164904282')*z,depth=18)
        assert (lead-Q('.164904283')*z).at(Q(1618989,12500000))<0
    if j==5:print('tail floor control',min(min(ctrl0(f,Q(1))) for f in controls))
    if j in [13,14]:print('tail moment upper %.10f'%max(v[0] for v in controls))
    for f in controls:
        if j in (11,12):check(10+f);check(10-f)
        elif j==10:assert f[0]>Q('1.51')
        elif j in (13,14,15,17):check(-f)
        else:check(f,depth=4 if j==4 else 0)
print('leading radiation tail',lead.at(1))

for r in (Q('455.016'),Q('455.017')):
    t=Q(499,1000)/(r-2);print('floor excess %.9g'%(Q(9,5)*t+Q(57,4)*t*t-Q(1,500)))
for k,H1,B,n in [(680,2.64,Q(37,3)*Q(2044287,98150000),74),
                  (760,2.116,1/(.2619/.31206+.7381/.30340),162248),
                  (667,2.7396,10*t0,62*631)]:
    rate=sqrt(360*pi*B/n)
    print(k,'c lp, radius/lp, R lp^2: %.8f %.8f %.8f'%(rate,k/1000/rate,6*(H1+(1000/k)**2)*rate**2))
```

Observed output:

```text
signed metric jets 18 separate coefficient checks 54
680 244 -3.6252218549e-06
680 245 1.7188348312e-06
r10 680 c lp 2.190740, IM 0.001305669, IQ -0.015877196
box original/difference [(-0.123856, -0.235726), (0.062486, 0.118925)]
r10 615 c lp 2.008736, IM -0.007931216, IQ -0.029526489
box original/difference [(-0.155255, -0.295485), (0.071125, 0.135368)]
comparisons 876 model onset range 0.472016415 0.641597646
center ppm 8875.34147137647, r 17.981945531373
center ppm 8875.34147136957, r 17.981945531380
unit ppm 8875.35670921 8875.30200680
mixed 682529/683008 moments 0.025093545473872 0.093125794847412 0.258881703784590
rate zero 0.025464805042780
D witnesses 0.2496 1.29866217 3.93591115
D witnesses 0.25 1.29970235 3.94221870
D witnesses 0.254 1.31005871 4.00529420
mixed 0.0254 IM -0.000127720459, gravity 0.51780353, waist -0.73811794
mixed 0.02553 IM 0.000128488918, gravity 0.51533560, waist -0.73686104
zero locus u0 0.024179462790404, variations 23/77, leaves 11
zero locus u0 0.024179462790404, variations 23/77, leaves 11
fixed ratio u0 0.025131434159592, variations 21/78, leaves 20
630 cross margin -2.95896248811e-07 -2.95896229964e-07
631 cross margin 5.39639476843e-07 5.3963949569e-07
p edges 0.2882755990484 0.2928472279215
tail floor control 4960602824518294153646926749/3276800000000000000000000000
tail moment upper -0.0417921216
tail moment upper -0.0695517943
leading radiation tail 654003/10000
floor excess 1.18377284e-09
floor excess -3.26924085e-09
680 c lp, radius/lp, R lp^2: 1.98141909 0.34318838 113.13136935
760 c lp, radius/lp, R lp^2: 0.04615601 16.46589352 0.04917723
667 c lp, radius/lp, R lp^2: 0.08626487 7.73200015 0.22268410
```
