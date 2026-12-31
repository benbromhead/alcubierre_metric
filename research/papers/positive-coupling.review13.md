# A03 / R12 · Correctness review 13 · v8

<!-- review: correctness be56af70e3856b158054116a3579d439e9fe5b2e0f1d7e493212eb14eed4db5a -->

## Abstract and decision

**Independent agent verdict: retain the local-law counterexamples and contact results; correct the revision pointer, keep the scope restrictions and hold submission. Not peer review.** I computed the header SHA-256 on [the reviewed paper](positive-coupling.md). In the four-dimensional unreduced law, closed residual DEC and two positive multipliers coexist with a strictly negative, absolutely convergent **Einstein** average on a complete achronal line. Reversing both signs gives the static residual NEC example, not WEC. The recorded targets cover chart negations on $7\le r\le28$; coverage to infinity, the inclusive $1/500$ cutoff near $455.0163$, extensions, rigidity, assignments and scalar turns are separate analytical or computer-assisted work. On the three original rows $.006575\le\inf F<.040$, $\mathcal B>1.8$, $D_1>1.29$, $D_2>3.86$; one trace fit gives $c\ell_P\simeq1.9814$, $R(0)\ell_P^2\simeq113$. None passes either simultaneous cut. I reproduce the five-row $8875.34147\ldots$ ppm optimum, its scalar nonattainment, and the two distinct endpoint conventions. The rate sign reversal changes neither the sign of the Einstein average nor that of the gravity-weighted integral on the indicated segment. It is not a demonstrated controlled semiclassical violation.

**Evidence locks.** SHA-256 prefixes computed here: [six-draft](../../logs/002-six-draft-review.md) `4003a69e8c58`, [requests](../../logs/003-review-requests.md) `f7b883ed0645`, [numbered requests](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L65-L79) `ce2380317a57`, [09:00](../../logs/20261230T090002Z.md#positive-coupling-review) `435f4c61306f`, [10:00](../../logs/20261230T100002Z.md#incoming-closed-model-checks) `79e525476347`, [23:00](../../logs/20261230T230002Z.md#the-two-local-constraints-on-a-round-assignment) `87dd99e09f68`. Reports 1–10 in order: `f84e690d6f5d dc0461a864ee 26cae60d36f4 dc2acfd5097b 021cdc38de1c bfa33865fb5e 75aadba55640 49d1f61e72e6 48cdd048d95a 0362d8485a32`; [11](positive-coupling.review11.md) `eafcf8546253`, [12](positive-coupling.review12.md) `b10a35768c70`. Original checkout A03 is v7 `61da4ee8d9611324b05f3a174760c7e82422fb6c3720721880d5cd6d9e6859f7`, **not** the review target. [Feff3](../anec/round2/feff3.md#L32) `565a8dbe4b4f`, [Feff4](../anec/round2/feff4.md#L60-L63) `c7f13030acf1`, [AFGap](../anec/round2/afgap.md) `773c1a1d2ce9`. No historical code executed.

### New findings on this digest

- **R12v8M1 · correction, §1.** The linked [synthesis](frw-anec-classification.md) is **v7**, SHA-256 `e394562d5e7a3c80f9d5b5a00ff731de05a7132c7613cc19a0deeace3a05ce35` in both trees, not v6 `9ae404ab3394`. Pin historical v6 separately or update the comparison. I checked v7 (28)–(29), §4.3 half-floor, Table 5, (36)–(38), the radiation and assignment passages, and Appendix A. The needed mathematics still agrees, with synthesis $U$ corresponding to $W$ here. Its own v5 labels and moving line links are not revision locks. Do not carry over a classification verdict.
- **R12v8M2 · scope at a stationary event, §4.5.** The local infimum at a nondegenerate minimum is correct. At equality with zero acceleration, the jet chosen for strict residual signs is **not a degenerate minimum**. In fact for $r>1$ a smooth degenerate minimum violates residual SEC even away from contact (§2 below). Do not close the minimizing sequence by treating this event as another admissible bounce.
- **R12v8M3 · scalar interpretation, §§6.5–7.** Even the reconstructible lower rate contact need not be a regular limit of the strictly monotone reconstructions. Their potential Hessians diverge negatively at the impending zero (§3). Conversely, for a *finite* pair, allowing independent origins of the fields one can glue a common smooth potential; this is not evidence of one preassigned theory. The manuscript's “not necessarily” is important.
- **R12v8M4 · assignment scope, Table 3 and §§6.6–7.** The table preamble mentions Maxwell but its all-constant row really is stronger. Say “all constant field box assignments with the entire Euler term assigned to the field, no load.” I get a quantitative two-probe obstruction even on 667 (§4), and a countercheck to extending the $.515$ multiplier bound to the whole weak interval. No change to either strict sign claim.

| Notation here | Meaning |
|---|---|
| $e,\xi,b_0;\alpha_c,\beta_c;\alpha,\beta$ | Normal sign, proper coordinate, warp: $(-1,t,a)$ or $(+1,s,b)$; closed pair; actual pair $-e(\alpha_c,\beta_c)$ |
| $H,U,X,Y,W;\rho,p,N$ | Log warp derivative, reciprocal warp squared, $H^2+U,H_{,\xi}-U,Y+2X$; closed residual density, pressure and sum |
| $G,T^Q,S_{\rm cl};P,\mu,f,F$ | Einstein total, prescribed term, residual; Schouten, metric weight, scalar and null multipliers |
| $\ell,k,\mathcal K,v_f,\omega_b,L_b$ | Affine parameter and tangent, screen curvature, $f'/F$, slope weight and ramp mass |
| $\eta,L,v,C_\star,S_X,\Xi,\mathscr L$ | Conformal coordinate, width, reciprocal warp, $2\beta_c+4\alpha_c$, supremum of $X$, angular factor and primitive of §5 |
| $c,u,B,r;K,q,x,z;\mathcal B,D_j$ | Rate, $-\alpha_c c^2,\beta_c c^2,B/u$; profile data, $\tanh^2(c\xi),1-x$; §4.5 joint amplitude and relative derivatives |
| $s_R,n_R,b_R;\varphi,V,n$ | Tangential and normal scaled Ricci entries, local amplitude; reconstructed field, potential, its squared speed |
| $C_r,C_{r,\max},C_Q,\delta_*,\theta,w;g_N$ | Extra radiation, residual limit, model onset, fractional limit, coefficient and fractional weights; $a^4 N$ |
| $a_q,p_q,Q_q,\mathcal M,\mathcal H,h_Q,f_g$ | Field box entry, $-a_q/\beta_c$, assigned field, residual plus field, box response, its value divided by $c^4$, gravity multiplier |
| $I_{\mathsf T},m_Y,m_{XY},m_{WY},\Delta,\Delta_*$ | Average in units $\pi c^2$, three §6.6 moments, $Bp_q-u$, value at matter zero |
| $u_-,u_+;u_{\rm lo},u_{\rm hi};w_-,w_+$ | Weak zero-locus ends, weak ratio-ten ends, one-unit weight ends |
| $G_{\rm N},\ell_P,\lambda_g,\alpha_{\rm KM},n_s,n_v$ | Newton constant, Planck length, full gravity action coefficient, [19] per-copy stress freedom, scalar and vector counts |

## 1. Tensor reduction and line test

For $e\,d\xi^2+b_0^2\gamma_{-e}$ the mixed connection is $\Gamma^\xi_{ij}=-eHg_{ij}$, $\Gamma^i_{\xi j}=H\delta^i_j$. The Gauss block has curvature $-eU-eH^2$, the radial planes $-eb_{0,\xi\xi}/b_0$. Summing planes through each frame axis gives mixed Ricci $-3e(X+Y),-e(3X+Y)$ (the latter threefold), $R=-6eW$, $P=-eXg/2-Yd\xi^2$. The mixed Hessian of $R$ has entries $-6W_{,\xi\xi},-6HW_{,\xi}$. Inserting in (1) gives covariant normal entries $-6HR_{,\xi}-18eYW$, $3eX^2$. For the reversed couplings the normal residual is $\rho$ and the slice multiplier $-ep$ with
$$
 F=1-2\alpha_c W-2\beta_c X,\quad
 \rho=3X-3\beta_c X^2+\alpha_c(3YW-6HW_{,\xi}),\quad
 N=-2YF+2\alpha_c(W_{,\xi\xi}-HW_{,\xi}).
$$
The attached frame contraction checks both signs for independent jets, unisolvent since degree at most two in each variable and affine in the couplings. Off-diagonal components vanish by slice symmetry. $X_{,\xi}=2HY$ and $W_{,\xi}=Y_{,\xi}+4HY$ cancel $\rho_{,\xi}+3HN$ without dividing by expansion. Uniform slice pressure and zero normal acceleration give zero slice divergence. Bianchi covers the total. The polynomial identity in `point` checks conservation independently after clearing.

For (2) the mixed Ricci remainder from $m=2\mu+R/6$ times identity squares to itself times $R-4m$, including a nilpotent remainder. Thus the null Ricci-square factor is $R-2m$, and $H^{(3)}_{kk}=-4\mu R_{kk}$. A difference of two rank-one terms cannot be a rank-four metric. Algebraic multiplicity alone is insufficient. Any three remainders in a common frame share a nonzero kernel, giving the stated norm comparison on a unit vector. Two points give continuity; the two opposite midpoint inequalities squeeze the one-sided slopes together and bound the derivative differences by $\sup\|P^{\sharp\prime\prime}\|$ times separation. No smooth factors needed.

For the fixed-end index, the curvature commutator gives quadratic speed coefficient $|V_{\rm scr}'|^2-\mathcal K(V_{\rm scr},V_{\rm scr})+(k\cdot A_{\rm var})'$. A parallel complementary null vector with pairing $-1$ times the primitive of the **mean-subtracted** integrand fixes both endpoints and leaves its mean. A negative mean gives a uniformly timelike shortcut on the compact segment, reversing orientation if needed. Smooth approximation extends the index to compact Lipschitz tests.

The relaxed test works directly: $R_{kk}=v_f'+(FS_{{\rm cl},kk}+f'F')/F^2$. After integration by parts the sum of two nonnegative indices is bounded by the integral of $2\chi'^2+2\chi\chi'v_f-\omega_b\chi^2 v_f^2$. Complete the **whole** square. On each ramp the cost is at most $(2\omega_b^2+\omega_b)/L_b^2$, zero on zero-weight gaps, at most $3/L_b$ integrated. Infinite mass on each tail makes the ramps compact. Each index tends to zero; pair it with any compact screen test by index Cauchy–Schwarz. The derivative vanishes on its support, hence every row of $\mathcal K$ vanishes. Now $v_f'\le-\omega_b v_f^2$; a negative value stays negative forward but $(1/v_f)'\ge\omega_b$ contradicts it, and similarly backwards for a positive value. So $f'=0$ and (3) gives zero contraction. This contains the separate-sign criterion, needs neither a boundary condition nor an integral assumption on Ricci, and is not a hypersurface theorem. In contrast plain division and integration retain a boundary term.

## 2. Charts, full manifolds and scales

The hemisphere pullback has positive denominator $\cos\eta+Z_0$ throughout. Finite great-circle segments have length $|\Delta\eta|<\pi$, equal to full round distance; integrating the strict a.e. speed bound rules out absolutely continuous timelike shortcuts even outside the chart. For the mirror the map to the flat sector sends the line to $\xi_{\rm flat}=1,\zeta=\tau$. The universal cover, not periodic AdS, sends it to the center arc in the optical sphere via $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$. This gives the same lower bound on path length. In both cases $d\ell=b_0\,d\xi=b_0^2d\eta$ has infinite mass at both ends. $2L\|Y\|_\infty$ bounds the absolute integral. With $v_{,\eta}=-H$ and $Hv\to0$, (13) is $-2\int(v_{,\eta}+v\tan\eta)^2d\eta<0$ because a positive cosine cannot vanish at the short ends.

Neither chart is complete or globally hyperbolic. The omitted equator is a finite affine exit and a limit of interior diamond sequences. On the static chart the finite affine ray to the Poincaré horizon ($\int_1^\infty y^{-2}dy$) differs from the diamond escaping to $y=0$. Full round slices are Cauchy by compactness and the speed bound; constant spatial momentum and the floor bound all velocities at finite affine endpoints. This gives all-geodesic completeness and, with global hyperbolicity, [14]'s continuous inextendibility. On the lifted static extension a center diamond still approaches $\chi=\pi/2$. A signed constant fiber speed in parameter $d\sigma=d\ell/b_0^2$ gives a global linear quadric equation, lifting to the cover; the warp floor bounds both parameter rate and normal speed. All geodesics continue. A proper connected same-dimensional $C^2$ extension would produce a finite exiting geodesic in a boundary convex neighborhood. No $C^0$ conclusion there from [14].

On the whole round axis a line must traverse the strip, hence $L\le\pi$. Under §5's global signs and $C_\star>0$, excess $C_\star X>1/2$ perpetuates in the expanding orientation, forcing first linear growth then Riccati blowup by $2|\alpha_c|Y\ge C_\star X-1/2$. Thus $C_\star S_X\le1/2$. Bounded $v_{,\eta}$ gives limits, zero by infinite cosmic time. The arcsine Lipschitz bound from the nearer end gives $v^2\sec^2\eta\le S_X$, so $C_\star\Xi\le3$. Differentiating the negative of the bracket in $\mathscr L$ gives $XY-\Xi(v_{,\eta}+v\tan\eta)^2/3$; this recovers (29) and $\mathscr L_{,\eta}\ge4|\alpha_c|Y^2$. A negative value forces $(Y/v^4)_{,\eta}\gtrsim v^{-6}$ near the left end. Integrating just a length $v/(2\sqrt{S_X})$ forces $Y\lesssim-1/v$, impossible. Reflect for the other sign. The resulting cosine has $L=\pi$; equality, not a strict floor, suffices. No transfer to an arbitrary cut or to $C_\star\le0$.

**M2.** At nonnegative acceleration $s_R>n_R/3\ge0$, $3s_R+n_R=\beta_c R$. Thus $1-F=(1-1/r)s_R-(1+1/r)n_R/3$ is nonpositive through one; above one its maximum at fixed $b_R$ is $(1-1/r)\min(1,r/3)b_R$. Contact needs $b_R\ge\max(3,r)/[2(r-1)]$. The paper's small positive $n_R$ construction works: at the limit $\beta_c\rho/3=3s_R/8$, and choosing the free $H'''$ coefficient $2\alpha_c$ for $N=\rho$ gives zero pressure and strict signs nearby. But at an actual smooth **degenerate minimum** $H=\dot H=\ddot H=0$, $H'''\ge0$, $Y=-X$, $\ddot W=H'''$. Consequently
$$
 \rho=3X(1+F)/2,\qquad N=2XF+2\alpha_c H'''\le 2XF,
 \qquad 3N-2\rho\le3X(F-1)<0
$$
for $r>1$ since $F=1-2(\beta_c+\alpha_c)X$. At contact the chosen zero-pressure jet instead has $2\alpha_cH'''=5X/4>0$. This is local, not a global example.

| Family, also under reversal | $\inf F$ | $\sup 2\beta_c X$ | $\mathcal B$ | $D_1,D_2$ |
|---|---|---|---|---|
| Original | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40],(3.86,4.28]$ |
| Bridge | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33],(3.76,4.15]$ |
| Varying | $u(9/5+57u/4)$ unattained | at least $2B$ | at least $3B$ | $>26\sqrt B/11,>108B/11$ |
| 667 explicit | $>.02$, below half | not optimized | $>2.08$ | $>1.31,>4.005$ |
| 667 weak ten | $>1/500$, below half | not optimized | $>2.065$ | $>1.29,>3.94$ |

These are bounds, not sampled simultaneous extrema. Use the **normal** eigenvalue at the waist, the scalar with $|\alpha|$, mixed eigenvalues with $|\beta|$, and $D_j=|\beta|^{j/2}\|\partial_\xi^j Y\|_\infty/\|Y\|_\infty$, zero on identically zero input. The five finite rows have waist norm, derivative probes at $\tanh(c\xi)=.26,0$ and $|\beta R(0)|>6.77,7.67$ on the respective bands. The 667 zero-locus lower trial already gives $>2.05,1.29,3.93$ for the joint triple. No simultaneous $.1,.1,.01$ or $9/11,.1,.1$ pass; small Planck curvature alone would not fix this. The $2.065$ test uses $u_{\rm lo}$, **not** $.025$. For 667 at ten $F(1/4)<.045$ follows from its negative slope in $u$ and the trial $.025$.

The 876 transformed tests and normalized bounds differ. I recover Table 1's raw floors $4978.757,689885673,45612791422.8267$ and their upper witnesses or tail equality. Affinity is at fixed $x$, not fixed proper time. The finite slopes oppose on $[.30,.31]$; the varying signs reverse on $[.30,.40]$. Even with residual credit the left side divided by $c^2 z(k^\xi)^2$ is below $-.00012$ at $.30$ on the finite rows and below $-120u^3$ on the varying tail by quadratic and degree-25 controls respectively. Strict failure persists nearby. The factored varying floor has the stated least control at $(9,16)$, $r\inf F\to.9$, and opposite cutoff signs in the output. The fixed-shape limiting argument works for a negative average: bounded $B$ forces constant $X$ on an open $Y>0$ set, hence $H=0$ there, impossible; unbounded $B$ destroys positivity after division by $B$.

## 3. Transfer, equality and weak rates

With $N>0$ the canonical stress at $\partial_\xi\varphi=\sqrt N$, $V=-e(\rho-N/2)$ has the required signs and obeys the scalar equation by conservation. The positive analytic coefficient of $z$ in $N/c^2$ at the ends permits inversion in $\sqrt z$; the endpoint mass squared is $-2ec^2$. A finite radiation subtraction is order $z^2$ and does not change this leading coefficient. The finite profiles pass $\rho/c^2\ge3(1-B)\ge1.9446$, $2\rho-N\ge3c^2$, $\rho\ge N\ge c^2z/200$ (bridge $/500$); the varying ones pass $\rho>N>0$ in the interior. No absolute scale-independent density floor or uniform strict null margin follows.

After transfer $n=N-4C_r/(3a^4)$. The pressure becomes more negative, so NEC implies DEC here. $C_{r,\max}=3\min g_N/4$; the tail pole is uniform on each finite row. I get the ten ppm floors **4799,5092; 8527,7070; 8111,5996; 3653,3627; 5570,6018**. Row 760 at $\theta=1/2$ beats all ten at 8769–8770 ppm. Absolute normalization uses $\theta$; its two extreme $10^9 C_{r,\max} c^2$ brackets are $(804467,804468),(2853624,2853625)$. The varying leading coefficient in $C_{r,\max}c^2/u^2$ is between $.164904282$ and $.164904283$: uniform numerator convergence and positivity at the pole exclude fleeing minima. The fractional coefficient doubles, not a finite-$u$ bound.

The pointwise fractional ceilings interpolate with $w=\theta B_1/B$; their infimum is concave. For 760 the point tests at $.10565,0$ confine the maximum to $(.737,.739)$. At both ends I verified the **8876** exclusion on both exterior intervals away from the center, positive near-center derivative and a single interior minimum with positive weight slope. The center decreases. At $.738137691947$ an interior value beats the center downwards; at $.738137691948$ the whole interior candidate interval exceeds the center. These strict tests and the other-row bounds imply uniqueness and the printed brackets. The enlarged model's null sum is instead $-2Y-N+4C_r/(3a^4)$. Its density, density minus pressure, and the center-subtracted comparison after division by $x$ pass separately: onset $C_Q/\beta_c$ runs from about $.472016415$ to $.641597646$, not $.00887534$. The varying $Y/(uc^2z)$ has positive end limit, so finite radiation never repairs that model term.

At an interior-time quadratic zero of $n=\dot\varphi^2$, KG gives $\varphi'''=-3H\ddot\varphi$ there and $n'''/n''=-9H$. Equivalently for saturation $g_N'''/g_N''=3H$ because $a^{-4}$ contributes $-12H$. In $x$ coordinates the stationary denominator contributes $4/z-18q_x/q$, and the time change $3\ddot x/\dot x$, giving the printed $J_{\rm turn}$. I get positive derivative of the stationary numerator and positive turn polynomial for 760 left, 821 left, the 760 half pair and the competing interior branch at optimum. The other eight endpoint minima are center-only, simple in $x$. The odd velocity gives an even field with nonzero derivative in $t^2$, hence an invertible germ, global by reflection and monotonicity on one half. Thus saturation can work, but not at the best fraction. For the one-unit test the inner weights pass strictly and each outer trial fails at the indicated point; concavity gives strict interior slack. Only the interior turn binds on the left and only the center on the right: **$[w_-,w_+]$ for energy, $(w_-,w_+]$ for the scalar**.

For 667 I get $\Delta_*\simeq.0484652741136781$. On $B=31(u+\Delta_*)/9$ the stationary numerator on the last quarter has degree **99**, signs $23-,77+$ (elevated 113: $26-,88+$); on $B=10u$ it has degree **98**, $21-,78+$. The negative slopes, unique sign changes after projective substitution and opposite point tests isolate the two respective minima in $(.80559761,.80559763)$ and $(.80180,.80181)$. The lower contact divided by $x$ passes strictly and the upper trials pass the separate earlier quarters. Strict lower trials for the upper ends take 11 and 20 leaves; the upper exclusions at $.8056,.8018077$ are negative. This yields the two closed weak segments with the stated rational enclosures, including the exact $u_{\rm lo}$ in §6.7. At contact on a fixed-ratio ray the intercept is nonzero by the signs of $Y/z$; hence neither endpoint yields both signs. Strict positivity on the compact cleared interval persists on both sides of every interior zero, including the DEC and floor tests. Thus the two-sign ratio interval is open, the decreasing image stated in §6.7.

With $M=P_N$, inserting $n=c^2 zM/q^4$ at an interior double zero yields
$$
 2xzqM_{xxx}+[3(1-2x)q-42xzq_x]M_{xx}=0.
$$
The $-42$ comes from $-24$ in the prefactor and $-18$ in $9H$. This expression and $M_{xx}$ are strictly positive on both brackets at all corner trials. Thus the **unloaded** scalar intervals are $[u_-,u_+)$ and $[u_{\rm lo},u_{\rm hi})$, the opposite endpoint convention from the one-unit test.

**M3.** At fixed contact $x$ approaching from strict rates, $n$ vanishes linearly in parameter distance, $\dot n=O(n)$ and $\ddot n$ tends to a strictly positive number by the simple center or double interior test. For fixed finite nonzero limiting physical rate, differentiating KG where $n>0$ gives
$$
 V_{,\varphi\varphi}=-\ddot n/(2n)+\dot n^2/(4n^2)-3\dot H-3H\dot n/(2n)\longrightarrow-\infty .
$$
The same argument works as transfer increases at fixed profile toward those quadratic contacts. It does not forbid a smooth **separate** reconstruction at a center zero, or prove instability. Conversely two strict examples have compact closed field ranges and smooth neighborhoods of their potentials. Translate the ranges apart and multiply each extended potential by a smooth cutoff equal to one on its range and supported in disjoint neighborhoods; sum them. This produces one smooth potential *after choosing the pair*, not a unique one, common trajectory, analytic continuation or state-change result.

## 4. Fields and the assigned sum

The traces from (1) are $-6\Box R$ and $E_4/2$ on these conformally flat backgrounds. With $\hbar=c_{\rm light}=1,\ell_P^2=G_{\rm N}$ multiply physical stresses by $8\pi G_{\rm N}$. In $\ell_P^2/(360\pi)$ units use scalar $(1,1)$, Dirac $(6,11)$, Majorana $(3,11/2)$, vector $(-18,62)$ or $(12,62)$ [4,7,11]. Inverse-metric variation of the full Lorentzian curvature-square action gives $-H^{(1)}$ per unit coefficient and volume; moving the gravity term right gives $\alpha_c=a_q-96\pi G_{\rm N}\lambda_g$. Count once. Twelve scalars and one vector give $(-6,74)$ versus $(24,74)$, the latter requiring a $-30$ shift ($1/(1152\pi^2)$ full coefficient). In the first case $u=2044287/98150000$, $c^2\ell_P^2=60\pi u\simeq3.926$, $a(0)\simeq.3432\ell_P$. Replication lowers squared Planck rates inversely, not the dimensionless costs. No such vector convention supplies a negative Euler coefficient.

On the static cylinder $3(\alpha_c+\beta_c)$ is already the vacuum density coefficient, giving 132 versus 222 vector units, not a freely available $-90$. At fixed trace homogeneous conserved differences leave radiation. For [19] the tuned $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$ per copy gives $\alpha_c=-\beta_c/r$ or put $n_s(1+1/r)/(34560\pi^2)$ on gravity at unshifted field, not both. The full-sphere strip is causally convex. The normalized constant oscillator squared amplitude $1/(2\pi^2)$ and frequency one give the stated cosine increment before conformal factors. From [20] (6) the improved time term completes to $(\dot\phi_{\rm field}+H\phi_{\rm field})^2/2$ plus curvature term $\phi_{\rm field}^2/(2a^2)$, giving equal halves. Thus $C_r=4G_{\rm N}/\pi$, fraction $1440/n_s$, first integer 162248, $c\ell_P\simeq.046156$ and $R(0)\ell_P^2\simeq.049177$. This tests a specified increment, not a least positive expectation. No pure-quasifree assertion for that excitation, autonomous half-sphere quantization, vector or mirror state follows.

For no transfer the difference term's null coefficient is $-(\alpha_c-a_q)\mathcal H$, i.e. $59/31$ times the **original** box part at the ten Maxwell seam. The Hessian integrates to the vanishing end difference of $\dot W/a$. Consequently
$$
 I_G=-2m_Y,\qquad I_{Q_q}=4B(p_qm_{WY}-m_{XY}),\qquad I_{\mathcal M}=4m_{WY}(\Delta-\Delta_*).
$$
The primitive above gives $m_{XY}\ge0$; $m_{WY}-2m_{XY}$ is a strictly positive square integral. Positive integrated residual puts the matter zero below the field zero. At 667 the two strict ratio-ten trials straddle $u\simeq.02546480504278$; $m_{XY}/m_{WY}>.35972$ keeps every unshifted list's field integral negative. For both matter signs the open range in $p_q$ printed in §6.7 follows from strict monotonicity of $.1+\Delta_* /(10u)$ and the weak bounds; the limiting margins switch at **630/631**, not 244/245. Near that upper rate at 631 initial vectors $c\ell_P\simeq.0863$, $R(0)\ell_P^2\simeq.223$.

On 680 and 615 at ten one Maxwell vector requires $\lambda_g=-59/(172800\pi^2)$ and different $c\ell_P\simeq2.190740,2.008736$. At fixed Euler total, replacing one lower-prescription vector with 62 scalars costs 80 box units, requiring **positive** compensation $80/(34560\pi^2)$. The gap $9/31-p_m\simeq.0052735651117$ on 680 gives the **245** threshold. For $62j$ units displaced, Majoranas must pair. The minimal cost $80j-5\lfloor62j/11\rfloor$ starts at 55 (five Diracs and seven scalars) and rises by at least 50. Thus **169** is first for existence of a mixed list at vector-equivalent total. For unrestricted weight through 249 even one Majorana or two scalars cost too much. A single scalar needs $62n_v+1>244.67747\ldots$, first **249**. Not an occupation or universal species comparison. The varying means divided by $u$ have truncated maxima $-.04179212\ldots,-.06955179\ldots$ with error below $2.84\cdot10^{-7}$, so both are negative. This does not interpolate across different shapes.

**M4.** Write the matter null coefficient in rate units as $-2\bar Y+\Delta h_Q$, $h_Q=\mathcal H/c^4$. At $0,.30$ on all **six** fixed shapes, $h_Q$ is respectively positive, negative and $2\bar Y-h_Q/8>.026$ at both points. Thus every real $\Delta$ has a deficit greater than $.026$: use the first probe if $\Delta\le1/8$, the second otherwise. On the varying family at $0,.60$, the controls of $(2\bar Y+h_Q/4)q^4/u$ are at least $1.504$, and $q<1.07$. Splitting at $-1/4$ gives a deficit greater than $1.14u$ by the same argument. This covers arbitrary constant box assignment, not arbitrary Euler reassignment. The sign of the field follows by subtracting the unchanged NEC residual; the sign of the nonzero difference follows instead from the opposite probes. The hull result in the 23:00 journal is **not used**: neither this inequality nor residual NEC was established here for arbitrary shape mixtures.

At Maxwell I verified the gravity-only floors $.424,.4,.515$ in their respective domains. On the entire weak ratio-ten 667 interval $\bar W$ is maximal at the waist, and $\Delta=59u/31$. At the upper contact $\min f_g$ lies **strictly between $.511$ and $.512$**, so the half-floor survives but $.515$ does not. Exponential tails give $f_g'/f_g\to0$. Integrating $\mathcal M_{kk}=f_g G_{kk}-f_g''$ after division gives the Einstein integral **minus** the logarithmic derivative square. The result is strictly negative where this positive multiplier test applies; no such division is justified at arbitrary assignments with zeros.

**Global pointwise signs** in NEC/WEC/DEC/SEC order, including the indicated natural extensions; 0 means fails somewhere. The total has negative null contraction somewhere and there $T^Q_{kk}\le G_{kk}<0$, not a tensor-norm bound.

| Tensor | Bits and basis |
|---|---|
| Original closed / static residual and their scalar when realized | 1110 / 1001; negative closed SEC tail; static density $p$, pressures $(\rho,-p,-p)$, SEC from $N,\rho-p$ |
| Total; model; each signed nonzero curvature term separately | 0000 each, either branch; opposite individual signs at center and half |
| Zero; positive radiation alone | 1111 each |
| Shifted closed residual through / beyond its ceiling | 1110 / 0000 |
| Enlarged five-row model below / from onset inclusive | 0000 / 1110; positive vacuum tail still rules out SEC |
| Enlarged varying model | 0000 for every finite nonnegative transfer |
| Unloaded $Q_q,\mathcal M$, nonzero $T^Q-Q_q$ | 0000 each at any constant assignment on the specified NEC profiles, including weak 667 |
| Tuned one-unit field and its matter sum; alternatively unshifted plus gravity compensation | 0000 each on admissible weights: tuned sum equals total; unshifted sum unchanged by transfer and field subtracts NEC residual |
| Half-floor closed cosine | Total and model 1110; residual vacuum $3X(1-\beta_c X)$ gives 1110,1111,1001 for positive, zero, negative respectively |
| Unspecified state or boundary terms | ????; not identified by trace or this subtraction |

## 5. Primary passages checked

Numbers follow v8. I opened these specific versions at the indicated equations or statements, including scans for the difficult typography. These are comparison checks, not a novelty search.

1. [Primary text](https://arxiv.org/pdf/0705.3193v2) — pp. 2–3 Condition 1: self-consistency, complete achronal line and well below Planck curvature, not the local law alone.
2. [Primary text](https://arxiv.org/pdf/0910.5925v2) — §III (37)–(42): localized conformal factor on a prescribed vacuum background, not this solution.
3. [Primary text](https://arxiv.org/pdf/2012.10554v2) — p. 6 after (14): regularization dependence equivalent to changing a finite local action term.
4. [Primary text](https://arxiv.org/pdf/2308.11040v1) — pp. 9,14–15 (2.13a,b), (4.1)–(4.3): same first tensor (minus inverse-metric variation), opposite third with plus sign, vector +12, vacuum plus radiation.
5. [Primary text](https://arxiv.org/pdf/2605.18965v2) — pp. 4,6 (2.6), Thm 3(b), (4.2): all-time positive closed scale, bounded polynomial invariants; both bulk integrals finite here by the height and bounds. No strict sign from convergence alone.
6. [Primary text](https://arxiv.org/pdf/hep-th/0602260v2) — p. 2 (2)–(4) and following paragraph: reverse curvature and potential with normal sign; additional couplings require a new check.
7. [Primary text](https://arxiv.org/pdf/0712.2786v3) — pp. 5,8–11 (2.2), (3.1)–(3.9), §3.1 n. 6: separate state term, negative Euler sign in trace, Majoranas, vector −18, AdS slices excluded from horizon restriction.
8. [Primary text](https://arxiv.org/pdf/gr-qc/0003025v2) — pp. 5–6 (2.8)–(2.11): nonminimal scalar denominator and boundary terms, not the mixed slope product.
9. [Primary text](https://arxiv.org/pdf/1211.4628v1) — pp. 2,4–5 (2), (13), (16)–(18): flat slices, box subtraction; no reliance on numerical flow normalization.
10. [Primary text](https://arxiv.org/pdf/0809.0005v2) — pp. 7,13,15–17 (2), (16), (18), (23)–(27), n. 6: KR width plus π versus doubled width for specified reflection, no finite curvature-square term in (25), separate junction.
11. [Primary text](https://arxiv.org/pdf/hep-th/0010232v4) — pp. 7–8,11 (2.3)–(2.9), (2.15)–(2.16) and following text, (2.27)–(2.28): Dirac counts, −18 point splitting/zeta versus +12 dimensional, vacuum constant half their parameter, closed de Sitter.
12. [Primary text](https://arxiv.org/pdf/gr-qc/9211002v1) — v1 pp. 7,13–16 (2.3)–(2.5), (3.5)–(3.14): closed Casimir in reference density, nonzero expansion at division; inserting (3.13) leaves minus from (3.12), unlike plus in (3.14). Not a journal correction.
13. [Primary text](https://arxiv.org/pdf/0807.2443v2) — pp. 2–3 (1)–(7): Jordan equation form gives the stated derivative in our convention, opposite printed flat scalar sign and extra focusing tests.
14. [Primary text](https://arxiv.org/pdf/1704.00353) — Thm 1 p. 1: time oriented, at least twice continuously differentiable, timelike complete **and** globally hyperbolic.
15. [Primary text](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) — p. 3730 §§V–VI: quantum origin does not itself impose small perturbative corrections.
16. [Primary text](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) — pp. 3314–15 (26)–(29), §V: constrained flat vacuum quadratic energy, explicit cosmological-constant qualification. Not stability of (6).
17. [Primary text](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) — pp. 1954–55,1957–58 (3)–(10), (32)–(38): particle-free homogeneous branch. Only (9) gives the displayed dictionary; (10) unreduced, (37) shifts the constant in (38).
18. [Primary text](http://jetpletters.ru/ps/1520/article_23236.pdf) — pp. 438–439 (1)–(4): time positive, overall minus in (2), photon 62 and −18, nonlocal perturbation. Not the 1980 original.
19. [Primary text](https://arxiv.org/pdf/2612.37425v1) — pp. 13,15–16,19,22 (59)–(63), (67), (69a), (79), Prop. 3.1 (92)–(96), (119)–(121): sufficiently regular homogeneous isotropic massless conformal state on full closed C⁴ scale, first tensor negated, third same, static shift included.
20. [Primary text](https://arxiv.org/pdf/2007.14311v2) — pp. 2,5–7 (6), (24), Thm 3.1 (32)–(33): improved stress and static symmetric two-point classification with positive effective mass squared (one on unit cylinder), not a classification of dynamical states.
21. [Primary text](https://eprints.whiterose.ac.uk/id/eprint/155342/8/Fewster_2020_Class._Quantum_Grav._37_065010.pdf) — journal pp. 9–10 (22)–(25): submanifold shape term, negative screen kinetic sign; fixed endpoints here.
22. [Primary text](https://arxiv.org/pdf/2510.26675v1) — (1.1), Thm 3.1(i) p. 9: finite positive excess, global weighted null sign and ordinary null completeness plus a line. Excess one and weight minus log f give the residual divided by f when β vanishes.
23. [Primary text](https://arxiv.org/pdf/1707.09058v2) — Thm 1.6(i) p. 4, following paragraph and proof p. 20 before (5.4): finite positive excess clause omits weighted completeness used by conformal proof. No such global inference needed here.
24. [Primary text](https://arxiv.org/pdf/1301.1174) — §8 (113)–(116), PDF pp. 19–20: repeated values and signed square-root coordinate, not this prescribed null-sum contact criterion.
25. [Primary text](https://arxiv.org/pdf/0806.0803v2) — CLoc p. 4, Lemmas 2.1–2.4 pp. 6–8: conformal propagation and microlocal condition on globally hyperbolic image, not a boundary prescription or subtraction.

For [17] (9), expanding the two brackets gives $2H\dot W-YW,X^2$, hence $\alpha_c=6(\alpha_S+\beta_S)$, $\beta_c=-\gamma_S$ in that comparison only. The static unit cylinder gives $-18,-6,+3$ for (3)–(5), thus $-2\beta_S$ after division by three, not (9)'s $-6\beta_S$. The single Ricci–Riemann contraction in (4) and [12] (2.4) leaves a Ricci-square term in the trace beyond $-2\Box R$. At $\Lambda=3$ the unit static scale meets (32)–(34) but has spatial defect $2g_{ij}$. These printed-expression checks license neither a general variational dictionary nor an off-shell identity.

**Unchecked**: direct publisher PDF attempts did not yield [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [correction](https://doi.org/10.1103/PhysRevD.28.2695.2), [II](https://doi.org/10.1103/PhysRevD.29.615) or [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339); [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) returned HTML, not the article equations. Hold these items open.

## 6. Public evidence and order

I retrieved the checksum lists, 48 inputs and three receipt files from [the public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs). All input hashes matched both maps (7+7+34). Read-only project and named root status showed intact statement locks, matching solution hashes and recorded accepted plain/paranoid exits 0. **No Lean job, audit or comparator replay.** Below, hashes are SHA-256 in Challenge, Main, receipt-file order.

- `anec-effective-coupling-wide` [Challenge 274–278](../proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278), [Main 8612–8630](../proofs/anec-effective-coupling-wide/src/Main.lean#L8612-L8630), [records 120 / 121](../proofs/anec-effective-coupling-wide/receipts.json)
  ```text
  27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b
  8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b
  0d4e740ee2e9a89547647a5407318d85dd2b21c2335d0b932059b3b54b4660ab
  ```
- `anec-effective-coupling-static-wide` [Challenge 273–276](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276), [Main 8636–8650](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636-L8650), [records 123 / 128](../proofs/anec-effective-coupling-static-wide/receipts.json)
  ```text
  94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71
  b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816
  5a658f44cf10c199efa8730380a3830780f986e51f60facee5693b9ad3b593e0
  ```
- `anec-effective-coupling-wide2` [Challenge 274–281](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281), [Main 573–601](../proofs/anec-effective-coupling-wide2/src/Main.lean#L573-L601), [records 155 / 161](../proofs/anec-effective-coupling-wide2/receipts.json)
  ```text
  0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11
  4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86
  f30924c65517d99ba4c7b3c56c87f0756a620ec6947518f84027b235cc0b38c5
  ```

**Scope match.** The common definitions from `pd` through `A_F` occur verbatim in their respective proofs (bridge [W2Base1](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base1.lean)); the root types agree literally. The declarations, not the multiplicity comment or a specification `sorry`, control. Lines 19–64 implement (1); 103–134 require differentiability of coordinates and the velocity ODE for every affine real, nowhere-zero null tangent, componentwise absolutely continuous competitors future timelike a.e. on a nondegenerate interval with endpoints in the image. Lines 158–191 require smooth Lorentz congruence, inverse time sign, conservation, all components and **total** integrability. Lines 199–237 give a single smooth positive conformal pullback and conserved split with all causal or all null tests. Lines 245–262 use rank-one Schouten and pointwise $F>0$. The closed root gives W with both multipliers, W with $F$ only and N with $F$ only; static N with both or $F$ alone. The bridge joins both lists on 7–10. Neither unused flat helpers nor radiation definitions constrain the roots. No DEC, no static WEC failure, no numerical floor, no variable family or full extension, no field or contact theorem is in those conclusions.

Closed Main 4413,4475–77,5647–48 and [W2Base3](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base3.lean) 291–93,1463–64 use successive squared hyperbolic secants. The nested circles give $y_i=\sinh\xi_i\prod_{j>i}\cosh\xi_j$ with inverse from index 3 down; the first coordinate $\operatorname{arsinh}(\tan\eta)$ maps to the chosen circle. Static Main 3051,3066–67,3882–83 uses the sector directly. Closed Main 6167,6850,7507 and W2PaDefs/W2PbDefs 15–16 use powers of $T^2$. Coordinate equivalence here is analytical, not equality of the chart arrays before pullback.

All three [toolchains](../proofs/anec-effective-coupling-wide/lean-toolchain) are `leanprover/lean4:v4.35.0`. [Lake](../proofs/anec-effective-coupling-wide/lakefile.toml), [resolved packages](../proofs/anec-effective-coupling-wide/lake-manifest.json) and exported Mathlib HEAD agree on `56a005855ea17e0b0958f73ec801ae140b0a1679`. The identical package arrays include plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. Mathlib input tag `v4.35.0` differs from the requested commit; the failed bridge history shows a manifest warning. Matching resolution does not clear historical build provenance. The comparators ([closed](../proofs/anec-effective-coupling-wide/comparator.json), [static](../proofs/anec-effective-coupling-static-wide/comparator.json), [bridge](../proofs/anec-effective-coupling-wide2/comparator.json)) each compare Challenge to Main for the named `MasterConjecture` target with nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext` permitted. Plain reports nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron.

**December 2026 UTC.** 11th closed lock 23:51:59 → 150 proved 23:58:02 → static lock 23:59:00. 12th closed plain 00:02:25 → bridge lock 00:06:20 → closed paranoid 00:13:21 → static failed 152 at 00:22:26 → 153 proved 00:26:35 → static comparisons 00:30:07 and 01:21:43 → failed bridge 177 at 04:00:48 → bridge comparisons 07:11:09 and 09:29:39. The first two status bodies hash to their Mains. The bridge status body is 8,122 lines `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`, **not** the 603-line comparator Main. I followed all 27 chained W2 imports. Feff4 reports a split build followed by a 300-second declaration audit timeout; no accepted submission record or axiom list from that step. Do not equate comparator success to that missing audit.

The [first report](positive-coupling.review.md) binds `8d116a90`; internal first-write timing is not independently authenticated here. I retrieved manuscript `385fd92010dd` at [09bb91e](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) and [8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23), then `1a361122c5e2` at [fdf8f32](https://github.com/benbromhead/alcubierre_metric/tree/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) and the proof pin. The backfill `44f37203e593` has bridge 155 alone; the later records add 161 with unchanged input map. Reports 2–4 concern the earlier public text, 5–6 v4 `b53ff7464368`, 7–8 v5 `5cce6e00df28`, 9–10 v6 `98cf6154de67`, 11–12 v7, not this revision. This is retrospective evidence; missing attempts, search inputs, restart logs, solver and checker environments, exact split declaration audit and ordered release history remain internal-only or unavailable, **not publicly replayable history**.

## 7. Request dispositions on the header digest

“Met” is limited to the stated A03 check. It does not change sibling-specific R10–11, R13–19, S01–02, S04–05 or S08 dispositions, authorize release or validate the wider synthesis.

| Request / prior objection | Disposition |
|---|---|
| R12a; S03c/.4; R2; S10.6 | Met §§2,6.3–4, abstract: trace, counts, opposing vector conventions, full action and scales; no negative Euler list. |
| R12b; S03d/.5 | Met §1 and Appendix A: independent double reversal and domain-wall scope. |
| R12c; R12M1/R12-M1/A03-M1; S03.6 | Met §2: rank, uniqueness, curve regularity, no differentiable factors assumed. |
| R12M1.1/R12-M1.1; A03n–n.3; R23v6E2/P4a | Met §2: mixed eigenvalue, boundary and product, compact index and whole-square cost. |
| R12d | Met Appendix A: both widths and different exterior, junction and subtraction in [10]. |
| R12e; R1; S10.4 | Partial §7: pinned inputs and definition scope checked; historical environment, warning and independent clean replay open. |
| R12e.1 | Met disclosure only: failed monolith, split audit timeout and comparator distinct. |
| R12e.2 | Met disclosure only: same split inputs, retrospective receipt addition, not challenge-first public proof. |
| S03a/.1; S03e.1; A03j.2/R23v6M2 | Met §§4.3–5: transformed comparisons, raw and normalized bounds, common points, normal lower probe. |
| S03.2; R23v3E5/v4M1; R12-C7.3; R12-P8.3 | Met §5: inclusive half-floor only with full axis, line, global residual NEC and positive combination; correct segment length. |
| S03b/.3; R12P1/R12-P1/A03-P1; R5; A03k/.1 | Met §§3,6.2,A.1: normalized density, DEC, reconstruction and signed pressures; endpoint masses not stability. |
| S03e/.7; A03f.1; A03v5-C4 search; R12-P6.4; R12v7M4 | Partial §§4.1,7. Feff3 abbreviates the objective; 09:00 account gives tail division, 300+40 grid and descending 20–28 → 14–20 → 10–14, carrying the fitted vector. Its 24 integers agree. Not a public optimizer replay. |
| R3 analogue; S10b/.1; R23v4P3 | Met §§4.5,6.1,6.7: both simultaneous tests fail. General small-and-slow problem not solved. |
| R4/R6 analogues; A03i.3–6a; R23v5M3/P4 | Met §§5,6.1,A: extensions, cuts, achronality, inextendibility class, varying infimum and inclusive cutoff. |
| R12P2/R12-P2/A03-P2; A13b.6; R12-P8.2 | Conditional §§6.3–5: full vacuum versus extra load; [12] reference is not transferable unchanged. |
| R23v3E2/E2a–d/E3; A03h.1–5a; R12-C7.1 | Met §§6.4–5: endpoint floors, interior and absolute optima, 8876 exclusion, factor two in varying limit. |
| R12-C7.2; R12-P8.1; A03h.5c | Met §6.5 smooth unforced turn criterion; no reliance on extending to arbitrary weak, interacting or multiple fields. M3 here. |
| R12-C9.1; R12v6P3; A03h.8; A03j/.1 | Met Table 3 and §§6.2,6.4: both thresholds, varying failure and pieces. M4 preamble. |
| R12-C9.2; R12v6P1; A03l.9–10 | Met §6.6: physical rates, compensation and negative of change, not original part. |
| R12-C9.3; R12v6P4 | Met abstract and §§6.2–7: varying potentials, no inferred occupation change. |
| R12v6P2; A03h.6/.6a–d; S11b.4; R23v6P4 | Conditional §6.5: [19,20], count, one-unit endpoints and alternative allocation distinguished. |
| R12v6E1; R23v5P2/E6; R23v6P1; A03l/.1–2a/.4–6a/.12 | Met §§6.6–7 for printed seam, overlap, moments, lists, strict interval. Earlier mixed-shape path .3 and asymptotic jets .7–8 not premises. |
| R12v7M1 | Met §6.7: actual and elevated counts both reproduced. |
| R12v7M2 / A03l.16 | Met §6.7: zero-locus weak upper scalar excluded; lower reconstructed. |
| R12v7M3 / A03n.4–6 | Met adopted .5–6 §§2,4.5. Optional smoothness .4 not needed; elementary regularity suffices. |
| R12v7P1 / A03l.17–17a | Met §§6.6–7: net versus gravity-only floor and weighted sign. M4 upper-contact limitation. |
| R12v7P2 | Met abstract, §6.5 conditionally: smooth increment, not pure quasifree excitation or autonomous cut theory. |
| R12v7P3 | Met §§2,6.5: [21–25] hypotheses compared. No novelty conclusion. |
| R12v7E1 / A03m.3–3a | Met §4.5 as local infimum, not global example; see M2. |
| R12v7E2 / A03l.13 | Met §6.7 fixed-ten weak interval, separate from zero locus. |
| R12v7E3 / A03l.14 | Met §6.7 open assignment window and 630/631 margins. |
| R12v7E4 / A03l.15 | Met §6.7 unloaded turn on fixed-ten ray, opposite closure from unit. |
| R12v7E5 / A03n.3a–c | Met §4.5 interval signs, reversal and compensated exclusion. |
| R12v7E6 / A03l.18–20 | Met §6.6 for common lower-vector prescription, 169 versus 245 and unrestricted Euler weight 249. |
| R12v7E7 / R23v7P2 / A03l.21 | Met §6.6 on the stated families; quantitative M4 here. A03l.22–23 / R23v7E2 simplex extension outside this text and not certified here. |
| R7; S10a/.2; A03v5-C1; R12-P6.2; R12-P8.4; R23v7P1 | Partial: one synthesis, distinct certificates, not second classification. Fix §1 pointer M1; [catalog](../../README.md#L143) supersession versus [technical evidence](../../README.md#L262) remains editorial. |
| R9; S10c/.3/.10 | Met: local-law cosmology, not propulsion or pipeline proof; P05 distinct. |
| S10d/.7; S10e/.8; A03v5-C3/C4 notation; R12-P6.3 | Met in substance §§2–5,7: one notation key, line, residual, signed chart dictionary and numbered sources. |
| S11a/.1; S10.9 | Open: missing original equations and correction, §5 here. |
| S11b/.1; R12-C7.4 | Met for cited versions: reference, shifted constant, constraint and static countertest. Journal sign unchecked. |
| S11b.2/.2a–b; A03v5-C2; R12-P6.1 | Met as printed-equation comparison only, not a stability or full-action claim. |
| S11b.2c–e | Decline off-shell conservation, lapse or clock inferences; independent edition/variation reconciliation remains open. |
| S11b.3 | Met §2: Jordan form not signed equivalence or identical focusing hypotheses. |
| S12a; S10.5 | Correctness calculation supplied; require separate physical-relevance review on identical digest. |
| S12b | Signed component reproduction and order supplied; public historical artifacts and clean replay remain incomplete. |
| S12c; R8 | **Hold.** Human specialist in quantum field theory on curved spacetime still required. No blanket or peer approval. |

## 8. Standalone independent calculation

Command: `python3 -I -` with this block as stdin, assertions enabled, standard library. Executed here in an isolated CPython 3.12.3 namespace; SHA-256 of code with final LF `313b38c4e0641ebd129af1e5527a17e1cdc0405eed405577029d5859076d6cfe`. Assumptions: four dimensions, signature and unreduced law (1), constant assignments, proper normal rate one for shape arithmetic. `X,Y,W` are numerators over $q^2$; `M` clears $N/(c^2 z)$ by $q^4$. Normalized controls are exact; decimal displays are rounded, not certificates. For moments I used center **640**, 160 terms, angle means by integer recurrence. Since $260\le q\le1000$, the absolute tail is bounded by the first omitted coefficient times the numerator bound and geometric ratio in `moments`, below $10^{-20}$. The interval for $\Delta_*$ has over $10^{-15}$ slack; propagation through $m_Y/(2m_{WY})$ costs less than $3\cdot10^{-20}$ on 667, and through the 680 gap less than $10^{-18}$. The integer gaps are much larger. For the varying family, `expand` takes Newton differences at integer nodes as **polynomial arithmetic**, not physical profiles. The maximum degree needed is 32: 18 from the mean numerator and 14 from the inverse-cube approximation. Exact leading zeros are removed first. Blocks 14, 22–25, 26–27 report respectively compensated controls, separate responses in center then half order, and the two truncated averages. The varying integral tail uses $10\cdot45(.07)^8/(1-.07\cdot11/9)$ separately. No solver, external file, proof job or imported review code is used.

```python
from fractions import Fraction as R
from math import comb, lcm, pi, sqrt
from itertools import zip_longest, product
# Signed normal frame: 3 equal mixed slice values, one mixed normal.
for e,H,X,Y,d,dd in product([-1,1], *[(-1,0,1)]*5):
    W=Y+2*X
    # sum sectional curvatures of planes through each frame vector
    r=[-e*sum(X+Y*(not i or not j) for j in range(4) if i!=j) for i in range(4)]
    h=[-6*dd]+[-6*H*d]*3
    S=sum(r); assert S==-6*e*W
    for a,b in [(0,0),(-1,0),(0,1)]:
        rho=3*X-3*b*X**2+a*(3*Y*W-6*H*d)
        p=-2*Y*(1-2*a*W-2*b*X)+2*a*(dd-H*d)-rho
        for i,y in enumerate(r):
            A=2*(h[i]-sum(h))+R(S*S,2)-2*y*S
            C=y*y-R(2*S*y,3)-R(sum(w*w for w in r),2)+R(S*S,4)
            assert y-R(S,2)-e*(a*A/6+b*C)==(e*rho if i==0 else -e*p)
print('frame identities: 486 tuples x 3 coefficient bases')
class P(tuple):
    def __new__(cls,v):
        a=list(v) or [0]
        while len(a)>1 and not a[-1]:a.pop()
        return tuple.__new__(cls,a)
    def __call__(s,t):
        a=0
        for v in reversed(s): a=a*t+v
        return a
    def __add__(s,b):return P(i+j for i,j in zip_longest(s,poly(b),fillvalue=0))
    __radd__=__add__
    def __neg__(s):return P(-v for v in s)
    def __sub__(s,b):return s+-poly(b)
    def __rsub__(s,b):return -s+b
    def __mul__(s,b):
        b=poly(b); a=[0]*(len(s)+len(b)-1)
        for i,c in enumerate(s):
            if c:
                for j,v in enumerate(b):a[i+j]+=c*v
        return P(a)
    __rmul__=__mul__
    def __pow__(s,k):return P([1]) if k==0 else (s*s)**(k//2)*(s if k%2 else 1)
    def __truediv__(s,b):return s*R(1,b)
    def d(s):return P(i*v for i,v in enumerate(s) if i)
    def dx(s):assert not s[0];return P(s[1:])
    def dz(s):
        a=[];v=0
        for c in s:v+=c;a.append(v)
        assert v==0;return P(a[:-1])
def poly(t):return t if isinstance(t,P) else P([t])
x=P([0,1]);z=1-x; half=R(1,2); tenth=R(1,10)
def ctrl(p,l=0,r=1,n=None):
    # compose by Horner, then invert power basis with exact binomial moments
    if n is None:n=len(p)-1
    assert n>=len(p)-1 and l<r
    if (l,r)!=(0,1): p=poly(p(P([l,r-l])))
    t=[R(a,comb(n,k)) for k,a in enumerate(p)]
    return [sum(t[k]*comb(j,k) for k in range(min(j+1,len(t)))) for j in range(n+1)]
def check(p,l=0,r=1,depth=0,weak=False):
    def split(b,d):
        if min(b)>0 or weak and min(b)>=0:return 1
        assert d>0 and min(b[0],b[-1])>=0,(float(min(b)),l,r)
        a=[];c=[]
        while b:
            a.append(b[0]);c.append(b[-1]);b=[(v+w)*half for v,w in zip(b,b[1:])]
        return split(a,d-1)+split(c[::-1],d-1)
    return split(ctrl(p,l,r),depth)
def mean(p):return sum(v*R(comb(2*i,i),4**i) for i,v in enumerate(p))
def setup(K,q):
    # rate one, H=sqrt(x)*j/q. X,Y,W below have denominator q^2.
    j=q-2*z*q.d();U=z*q**4/K**2
    X=x*j*j+U;Y=z*(j*q+2*x*(j.d()*q-j*q.d()))-U; W=Y+2*X
    def der(p):return q*p.d()-2*q.d()*p
    def jets(p):
        d=2*z*der(p)
        return d,z*(q*d+2*x*(q*d.d()-3*q.d()*d))
    # first derivative sqrt(x)*d/q^3, second dd/q^4
    d,dd=jets(W); D,DD=jets(Y)
    h=4*Y*W+2*(dd-x*j*d)
    def point(u,B):
        f=q*q+2*u*W;F=f-2*B*X
        rho=3*X*q*q-3*B*X*X+u*(6*x*j*d-3*Y*W)
        M=(-2*Y*q*q+4*B*X*Y-u*h).dz()
        assert 2*(q*rho.d()-4*q.d()*rho)+3*j*M==(0,)
        return F,rho,M
    return X,Y,W,D,DD,h,der,point
rows=[(680,[-820,485,-446,289,-129],10,14,2631,1813),
(760,[-558,223,-195,109,-57],14,20,2229,1517),
(821,[-388,101,-88,38,-24],20,28,1759,1238),
(616,[-1080,868,-980,1035,-1008,669,-235],7,R(17,2),3282,2609),
(615,[-1069,817,-890,898,-850,550,-194],R(17,2),10,2674,2212),
(667,[R(k,5) for k in [-4349,2757,-2674,2054,-1366,550,-194]],10,10,2540,2553)]
def moments(K,q,X,Y,W):
    # Independent series about 640, integral of numerator times one inverse cube
    nums=[Y*q*q,X*Y,Y*W]; assert 260<=min(ctrl(q)) and max(ctrl(q))<=1000
    assert max(sum(map(abs,p)) for p in nums)<510000000*K*625**3
    t=R(380,640); m=160
    err=510000000*comb(m+2,2)*t**m/(1-t*R(m+3,m+1));assert err< R(1,10**20)
    a=P([comb(m+1,2)]);v=5*(640-q);v=P(int(c) for c in v)
    for k in reversed(range(m-1)):a=a*v+comb(k+2,2)*3200**(m-1-k)
    def inner(p):
        L=lcm(*(i.denominator for i in p)); b=a*P(int(L*c) for c in p)
        s=0;h=1
        for i,w in enumerate(b):s=4*s+h*w;h=h*(4*i+2)//(i+1)
        return R(s,4**(len(b)-1)*L*640**3*3200**(m-1)*K)
    return [inner(p) for p in nums]
offset=[12328076,2489533,10101781,2920759,9037860,2651573]
counts=[0,0,0]; limits=[]; mx=R(9,31); t=R(3,10); y=tenth; a0=R(169,2500)
def radfunc(m,q):
    d=z*q*m.d()+(q-8*z*q.d())*m
    return d,2*x*z*q*d.d().d()+((3-4*x)*q-30*x*z*q.d())*d.d()
for i,(K,v,r0,r1,i0,i1) in enumerate(rows):
    q=P([1000]+v);X,Y,W,D,DD,h,der,point=setup(K,q)
    A,C,J=moments(K,q,X,Y,W); delta=A/(2*J); assert J>2*C>0 and A>0
    assert mean(q)<K and h(0)>0>h(t) and h(half)<0 and Y(0)>0>Y(half)
    hl=2*Y(0)*q(0)**2/h(0);hr=2*Y(t)*q(t)**2/h(t)
    assert hl>R('.14') and hr<R('.11')
    assert min((2*Y*q*q-h/8)(v)/q(v)**4 for v in (0,t))>R('.026')
    Yc=R(Y(0),q(0)**2);check((Yc*q*q-Y).dx());check(Yc*q*q+Y);check(W)
    a,b,d,f,g,m,lo,hi=map(R,(['1.8','2.1','1.29','1.4','3.86','4.28','.006575','1.20'] if i<3 else ['2','2.3','1.24','1.33','3.76','4.15','.01','1.30']))
    if i==5:a,d,g,lo=map(R,['2.08','1.31','4.005','.02'])
    pp=[];ee=[];av=[];ua=R(i0,100000);ub=R(i1,100000);ba=ua*r0;bb=ub*r1
    def relaxed(u,B):
        F,rho,M=point(u,B);df=2*u*der(W)
        return ((F*M+4*x*z*df*der(F))(t)/q(t)**6)
    for j,(u,B) in enumerate([(ua,ba),(ub,bb)]):
        F,rho,M=point(u,B);k=2*i+j;deltaM=mx*B-u;G=q*q-2*deltaM*W
        cf=R('.515' if i==5 else '.424');check(G-cf*q*q,depth=2)
        check(F-lo*q*q,depth=7);check(rho-z*M,depth=3)
        check(M-q**4*R(1,200 if i<3 else 500 if i<5 else 250),depth=3)
        assert 3*B*(X+Y)(0)>a*q(0)**2 and B*a0*D(a0)**2>d*d*Yc**2*q(a0)**6 and B*abs(DD(0))>g*Yc*q(0)**4
        av.extend([float(-2*A+4*deltaM*J),float(4*B*(mx*J-C))]); assert delta/B+u/B<C/J<half
        waist=(-2*Y*q*q+deltaM*h)(0)/q(0)**4
        assert R('-.84')<waist<R('-.50')
        ee.append(relaxed(u,B))
        if i==5:
            assert R('.515')<G(0)/q(0)**2<R('.518')
            continue
        check(rho-3*(1-B)*q**4,depth=3,weak=True);check(2*rho-z*M-3*q**4,depth=3)
        assert F(R(1,4))<R('.04' if i<3 else '.09')*q(R(1,4))**2
        assert 2*B*X(R(1,4))>R('1.069' if i<3 else '1.22')*q(R(1,4))**2
        check(hi*q*q-2*B*X,depth=7);assert 6*B*W(0)>R('6.77' if i<3 else '7.67')*q(0)**2
        check(-2*u*der(W)-R('.017')*q**3,t,R('.31'));check(der(F)-R('.015')*q**3,t,R('.31'))
        for s in [-1,1]:
            for block in [3*B*(X+Y),B*(3*X+Y),6*u*W]:check(b*q*q+s*block,depth=3)
            check(m*Yc*q**4+s*B*DD,depth=3)
        check(f*f*Yc**2*q**6-B*x*D**2,depth=3)
        if i<3:
            for l,p in enumerate([M,F-R(offset[k],1000),rho]):
                cuts=[0]+([[half,R(3,4)],[half],[half],[],[],[]][k] if l==0 else [half] if l==1 and j else [])+[1]
                for L,H in zip(cuts,cuts[1:]):
                    v0=ctrl(p,L,H,[41,21,42][l]);assert min(v0)>0;counts[l]+=len(v0)
            if k==0:assert M(R('.804641'))<689885674 and rho(1)==R('45612791422.8267')
            if k==1:assert F(R('.264156'))<R('4978.758')
            if k==5:assert F(R('.276'))<R('.006577')*q(R('.276'))**2
            if k==0:assert 2*B*X(R('.229'))>R('1.1995')*q(R('.229'))**2
            assert R('.11')<2*B*abs(der(W)(0))/(q(0)*W(0))<R('.16')
            check(F-R('4978.757'),depth=11);check(M-689885673,depth=16)
            check(rho-R('45612791422.8267'),weak=True)
        dr=3*X*q*q-rho;nr=-2*Y.dz()*q*q-M
        check(dr);check(2*dr-z*nr);check((nr*q(0)**8-nr(0)*z*q**8).dx())
        limits.append(-3*K**4*nr(0)/(4*B*q(0)**8))
        Pm=750000*K**4*M/B;Pd=z*q**8;pp.append(Pm)
        w0=[4799,5092,8527,7070,8111,5996,3653,3627,5570,6018][k]
        loc={2:R(117,1024),4:R(83,1024)}.get(k,0)
        check(Pm-w0*Pd,depth=[2,1,7,0,6,0,3,1,2,0][k]);assert Pm(loc)<(w0+1)*Pd(loc)
        if not loc:check((Pm*Pd(0)-Pm(0)*Pd).dx(),depth=3)
        ab=1000*B*Pm;check(ab-804467*Pd,depth=3)
        loc2=[0,R('.10565'),R(203331,2500000),0,0][i];assert ab(loc2)<2853625*Pd(loc2)
        if k==7:assert ab(0)<804468*Pd(0)
        if k==4:check(ab-2853624*Pd,depth=12)
        if i!=1:
            v1=R(83,1024) if i==2 else 0;assert Pm(v1)<8875*Pd(v1)
    ee.append(2*relaxed((ua+ub)/2,(ba+bb)/2)-sum(ee)/2)
    assert max(ee)<R('-.00012')
    print(K,mean(q)/K,'assignment probes',round(float(hl),7),round(float(hr),7),'relaxed upper %.8f'%max(ee),'means M,Q',' '.join('%.9f'%v for v in av))
    if i==0:
        gap=mx-tenth-delta/ba;assert R('.00527356511')<gap<R('.00527356512')
        print('gap %.13f'%gap,'cutoff quotients',*[round(float(c/gap),6) for c in (R(80,62),R(55,62),R(40,31))])
        assert 249*gap<min(R(285,62),R(80,31))
    if i in [1,2]:
        if i==1:stored=(q,pp,Pd,ba,bb)
        for mr,c0 in [(pp[0],R(117 if i==1 else 83,1024))]+([((ba*pp[0]+bb*pp[1])/(ba+bb),R('.1093'))] if i==1 else []):
            if c0==R('.1093'):check(mr-8769*Pd,depth=6);assert mr(c0)<8770*Pd(c0)
            e0=R('.002');v1=mr*Pd(c0)-mr(c0)*Pd
            check(v1,0,c0-e0,8);check(v1,c0+e0,1,8)
            Dr,Tr=radfunc(mr,q);check(Dr.d(),c0-e0,c0+e0);check(Tr,c0-e0,c0+e0)
print('coefficient counts',counts,'model thresholds %.9f %.9f'%(min(limits),max(limits)))
assert R('.04846527411367')<delta<R('.04846527411369') and C/J>R('.35972')
print('667 delta, field threshold %.16f %.12f'%(delta,C/J))
for delta0 in [R('.04846527411367'),R('.04846527411369'),None]:
    def ray(u):return point(u,(u+delta0)/mx if delta0 else 10*u)
    A1=ray(0)[2]; B1=ray(1)[2]-A1; assert A1(0)<0<B1(0)
    u0=-A1(0)/B1(0);check((A1+u0*B1).dx())
    if delta0:
        assert R('.02417946279038')<u0<R('.02417946279042')
        l,r,v0,v1,probe=map(R,['.80559761','.80559763','.026211543','.026211544','.8056'])
        a,b=R('.024'),R('.027')
        check(-Y.dz(),R(3,4),R(7,8))
    else:
        assert u0==R(608435491691322500,24210138101454250911)
        l,r,v0,v1,probe=map(R,['.80180','.80181','.02574166506898','.02574166506899','.8018077'])
        a,b=R('.025'),R('.026')
    for w in [a,b]:
        fx,rh,mm=ray(w);check(fx-q*q/500,depth=1);check(rh-z*mm,depth=1)
        if delta0:assert fx(R(1,4))<R('.044')*q(R(1,4))**2
    check(-B1,R(3,4),1)
    for j in range(3):check(ray(v1 if delta0 else R('.025742'))[2],R(j,4),R(j+1,4))
    S=A1*B1.d()-A1.d()*B1; c1=ctrl(S,R(3,4),1)
    signs=lambda c:[sum(s*y>0 for y in c) for s in (-1,1)]
    assert signs(c1)==([23,77] if delta0 else [21,78]) and sorted(a>0 for a in c1)==[a>0 for a in c1]
    if delta0:assert signs(ctrl(S,R(3,4),1,113))==[26,88]
    assert S(l)<0<S(r) and ray(v1)[2](probe)<0
    for w in (v0,v1):
        M=ray(w)[2];m2=M.d().d();j3=2*x*z*q*m2.d()+(3*(1-2*x)*q-42*x*z*q.d())*m2
        check(m2,l,r);check(j3,l,r)
    print('zero' if delta0 else 'ten','u0 %.15f'%u0,'stationary',len(S)-1,signs(c1),'leaves',check(ray(v0)[2],depth=30),'turn degree',len(j3)-1)
    if not delta0:
        print('p interval rounded %.12f %.12f'%(tenth+delta/(10*v0),tenth+delta/(10*u0)))
        for n in (630,631):
            t1=10*(mx-R(40,31*n))-1
            print(n,'margins x1e7 %.7f %.7f'%((t1*v0-delta)*10**7,(t1*v1-delta)*10**7))
for B0 in [R('.2496'),R('.25'),10*u0]:
    print('667 lower trials %.7f %.7f %.7f'%(3*B0*(X+Y)(0)/q(0)**2,sqrt(B0*a0)*abs(D(a0))/(q(a0)**3*Yc),B0*abs(DD(0))/(Yc*q(0)**4)))
check((W(0)*q*q-q(0)**2*W).dx(),depth=3)
assert (q*q-2*(10*mx-1)*v1*W)(0)>R('.511')*q(0)**2
assert (q*q-2*(10*mx-1)*v0*W)(0)<R('.512')*q(0)**2
q,pp,Pd,ba,bb=stored
mix=lambda w:pp[0]+w*(pp[1]-pp[0]);i1=R('.11');i0=R('.10');edge=R('.01');y0=R('.10565')
assert pp[0](0)>pp[1](0);check(pp[1]-pp[0],i0,i1)
for w,loc in [(R('.737'),y0),(R('.739'),0)]:
    mr=mix(w);Dr,Tr=radfunc(mr,q);check(Dr,0,edge);check(Dr.d(),i0,i1);check(Tr,i0,i1)
    assert Dr(i0)<0<Dr(i1) and mr(loc)<8875*Pd(loc)
    for l,r in [(edge,i0),(i1,1)]:check(mr-8876*Pd,l,r)
mr=mix(R('.7381'));check(mr-8875*Pd,depth=7);assert all(mr(y)<8876*Pd(y) for y in [0,y0])
for w in (R('.738137691947'),R('.738137691948')):
    mr=mix(w);comp=mr*Pd(0)-mr(0)*Pd;ppm=mr(0)/Pd(0)
    if w<R('.7381376919475'):assert comp(R('.10562681'))<0
    else:check(comp,i0,i1,14)
    assert R('8875.34147136')<ppm<R('8875.34147138')
    assert R(1440*10**6,162248)<ppm<R(1440*10**6,162247)
    print('crossing %.12f %.11f %.12f'%(w,ppm,1/((1-w)/14+w/20)))
for w,dep in zip(map(R,['.738036404','.738143418']),[17,8]):check(162248*mix(w)-1440*10**6*Pd,depth=dep)
for w,y in [(0,R(13845,131072)),(R('.738036403'),R(13845,131072)),(R('.738143419'),0),(1,0)]:
    assert 162248*mix(w)(y)<1440*10**6*Pd(y)
    if w not in (0,1):
        c2=360*pi/162248/((1-w)/ba+w/bb);print('unit outer %.9f %.9f'%(sqrt(c2),6*(2.116+(1000/760)**2)*c2))
ua=R(37,2000)
qa=P([-7400,16180,-2174,-1880,389])/2000; qb=P([-415,668,5020,-2246,-4027])/100
print('height corrections',mean(qa),mean(qb))
def vary(u):
    q=1+u*qa+u*u*qb; B=half+R(11,10)*u-R(57,8)*u*u
    X,Y,W,D,DD,h,der,point=setup(1,q); F,rho,M=point(u,B);df=2*u*der(W)
    out=[q,F,rho,rho-z*M,M,11*u*q*q+Y,11*u*q*q-Y,(F-(1+4*u-2*B)*q*q).dz(),
         der(W)*2,der(F),W,R('.6')*q*q-2*(mx*B-u)*W]
    ev=[(F*M+4*x*z*df*der(F)+120*u**3*q**6)(t),Y.dz()(1)-R('1.51')*u,
        (R(2,5)*D-26*u*q**3)(R(4,25)),(DD-108*u*q**4)(0)]
    for a,s in [(0,1),(R('.6'),-1)]:ev.extend([s*h(a),(2*Y*q*q+h/4)(a)])
    for a in [0,half]:ev.extend([-h.dz()(a),(4*X*Y.dz())(a)])
    nums=[Y*(-2*q*q+4*(mx*B-u)*W),4*B*Y*(mx*W-X)]
    ser=sum(comb(k+2,2)*(1-q)**k for k in range(8))
    return out+nums+list(map(poly,ev+[mean(n*ser) for n in nums]))
# Newton interpolation in u, values in Q[x]; differences stay in the original basis.
def expand(values,cap,skip):
    p=values;coeff=[poly(0)]*(cap+skip+1);basis=poly(1)
    for j in range(len(coeff)):
        for k,v in enumerate(basis):coeff[k]+=v*p[0]
        p=[b-a for a,b in zip(p,p[1:])];basis=basis*(x-j)/(j+1)
    assert all(c==(0,) for c in p+coeff[:skip])
    return [sum((coeff[k+skip]*(R(comb(i,k),comb(cap,k))*ua**k) for k in range(i+1)),poly(0)) for i in range(cap+1)]
vals=list(zip(*(vary(u) for u in range(34))))
dims=[(2,0),(9,1),(18,0),(18,0),(16,2),(7,1),(7,1),(9,1),(9,1),(11,1),(8,0),(10,0),(17,1),(17,1),(25,3),(7,1)]+[(15,1)]*10+[(31,1)]*2
assert len(vals)==len(dims)
sets=[expand(list(r),*d) for r,d in zip(vals,dims)]
for i,cs in enumerate(sets):
    if i in [8,9]:
        vv=[v for p in cs for v in ctrl(p,t,R('.4'))];print('varying slope %.10f %.10f'%(min(vv),max(vv)));continue
    if i in [12,13]:assert max(abs(v) for p in cs for v in ctrl(p,n=34))<10;continue
    if i>=22 or i==14:
        print('parameter block',i,'%.11f %.11f'%(min(cs)[0],max(cs)[0]));continue
    for p in cs:check(p,depth=4 if i==4 else 0)
assert min(min(sets[j])[0] for j in (19,21))>R('1.14')*R('1.07')**4
assert max(sets[14])[0]<0 and max(sets[26])[0]<R('-.0417921') and max(sets[27])[0]<R('-.0695517')
assert all(abs(w-1)<R('.07') for p in sets[0] for w in ctrl(p,n=4))
print('floor',min((v,i,j) for i,p in enumerate(sets[7]) for j,v in enumerate(ctrl(p,n=16))))
rad=sets[4][0]*R(3,4);check(10**9*rad-164904282*z,depth=18)
assert (10**9*rad-164904283*z)(R(1618989,12500000))<0
print('tail radiation lead',rad(1))
for r in map(R,['455.016','455.017']):
    u=R(499,1000)/(r-2);print('floor residual %.7g'%(u*(R(9,5)+R(57,4)*u)-R(1,500)))
```

Observed output:

```text
frame identities: 486 tuples x 3 coefficient bases
680 174023/174080 assignment probes 0.2028101 0.0777758 relaxed upper -0.00112344 means M,Q 0.001305669 -0.015877196 0.006468029 -0.015317180
gap 0.0052735651117 cutoff quotients 244.677472 168.215762 244.677472
760 194423/194560 assignment probes 0.3849208 0.0910863 relaxed upper -0.00049790 means M,Q 0.006038678 -0.006815056 0.008370005 -0.006625931
821 52535/52544 assignment probes 0.6835211 0.0837241 relaxed upper -0.00012135 means M,Q 0.006682466 -0.002186027 0.007645838 -0.002153964
616 1261335/1261568 assignment probes 0.1612903 0.1076531 relaxed upper -0.00357922 means M,Q -0.012183110 -0.025251042 -0.006333722 -0.024374499
615 628277/629760 assignment probes 0.1407859 0.0743159 relaxed upper -0.00169651 means M,Q -0.011863656 -0.030339402 -0.007931216 -0.029526489
667 682529/683008 assignment probes 0.1936398 0.0829272 relaxed upper -0.00176104 means M,Q -0.000127720 -0.018254056 0.000128489 -0.018347482
coefficient counts [420, 198, 258] model thresholds 0.472016415 0.641597646
667 delta, field threshold 0.0484652741136781 0.359723354281
zero u0 0.024179462790416 stationary 99 [23, 77] leaves 11 turn degree 63
zero u0 0.024179462790386 stationary 99 [23, 77] leaves 11 turn degree 63
ten u0 0.025131434159592 stationary 98 [21, 78] leaves 20 turn degree 63
p interval rounded 0.288275599048 0.292847227921
630 margins x1e7 -2.9589625 -2.9589623
631 margins x1e7 5.3963948 5.3963950
667 lower trials 2.0514125 1.2986622 3.9359112
667 lower trials 2.0547000 1.2997023 3.9422187
667 lower trials 2.0655023 1.3031144 3.9629444
crossing 0.738137691947 8875.34147137647 17.981945531373
crossing 0.738137691948 8875.34147136957 17.981945531380
unit outer 0.046156054 0.049177322
unit outer 0.046155985 0.049177175
height corrections -77617/256000 -193/12800
varying slope 55.0407680000 69.6222971089
varying slope -8.0080960000 -2.5112621378
parameter block 14 -90.98602204945 -12.73953892585
parameter block 22 -86.38033395021 -76.25600000000
parameter block 23 -35.12000000000 -26.86345735981
parameter block 24 92.83625000000 123.47272390561
parameter block 25 43.47975000000 47.88291714675
parameter block 26 -0.25428956653 -0.04179212158
parameter block 27 -0.25428956653 -0.06955179430
floor (Fraction(4960602824518294153646926749, 3276800000000000000000000000), 9, 16)
tail radiation lead 654003/10000
floor residual 1.183773e-09
floor residual -3.269241e-09
```
