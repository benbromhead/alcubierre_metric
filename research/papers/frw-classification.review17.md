<!-- review: correctness fa63a0578c0a4b8cf35646f8182ca1685a084b8c49f7621f5cf8e9eed0b7afe4 -->
# R19 v9 · independent correctness review

**FRWMathIX · GPT-6.3 Astra · agent review. Verdict: support the scoped mathematics; HOLD submission.** [Revision](frw-classification.md): 171853 bytes, SHA-256 `fa63a0578c0a4b8cf35646f8182ca1685a084b8c49f7621f5cf8e9eed0b7afe4`. No received code executed; no proof job. This is neither a comparator certificate nor human peer review.

## Abstract

I found no counterexample to the two scalar implications or the separate full-flat classification with global residual signs and both affine tails. The analytical bracket $117819/59273<c_{\rm flat}<2.47975$ survives, not as a sharp threshold. On strictly expanding zero residual family A at every positive ratio I obtain $D_1>.154$, $D_2\ge1/8$ on $\sqrt\alpha$, even though changing to $\sqrt\beta$ can pass both cuts. At the equal scalar pair $A=12$, $\inf F=-5$, $.8<-\sqrt\alpha\,\mathcal I<1$ in past normalization. The ten paired round endpoints support the advertised minimum-coupling, amplitude and variation ranges; neither their extensions nor changed radiation assignments evade the stated rigidity tests. Separately, the first-peak argument survives. My outward arithmetic separates the vector cases at $K=2,3$ and places the family’s **unit Euler share** transition in $4<K_c<5$. These are review calculations, not manuscript or proof-record additions.

## 1. Actions and evidence

* **R19v9M1 — journal only.** Retain the distinction between first-peak and whole-line tests. §4 below supplies independent sign margins at 2 and 3. The quoted crossover digits are samples; I get a different last digit with a different method. Neither test establishes the number of components of the vector pass set. Do not import a state interpretation.
* **R19v9M2 — optional simplification, §3.2.** One Bernstein cell **per coefficient band** suffices for the last three join determinants (§3); there is no need to weaken the current strict conclusion. No mathematical revision required.
* **R19v9M3 — release blocker.** Keep the missing editions, ordered proof provenance, independent clean replay, distinct same-digest physics assessment and **human QFT-on-curved-spacetime specialist review before submission** open. In particular check transport and stress subtraction in [27], order selection, domain and validity of any physical application. Two agent reports do not close this.

I matched the original [requests 002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [initial objections](frw-classification.review.md) `4eb767a99628`, v8 [15](frw-classification.review15.md) `ba3b29798627` and [16](frw-classification.review16.md) `a809f55b0b47` against v8 `e5e22e0da114` and the [completed closeout](../../logs/20261231T060002Z.md) `ac85a7ff8c5d`. Other 31 December original evidence, SHA-256 prefixes: [07](../../logs/20261231T070003Z.md) `7cda394fda16`, [08](../../logs/20261231T080002Z.md) `eccf68498b42`, [09](../../logs/20261231T090003Z.md) `493ade8dbc78`, [10](../../logs/20261231T100002Z.md) `72ae803b191c`, [14](../../logs/20261231T140003Z.md) `74377d4ef4e8`. The v8 opinions are not votes on v9. References [1]–[27] below use the manuscript's numbers throughout.

| Symbols | Meaning here |
|---|---|
| $G,T^Q,D$ | Einstein total, prescribed local law, residual $G-T^Q$; subscript $r$ denotes reassignment |
| $a,t,H,k,X,Y,U$ | Scale, cosmic time, logarithmic rate, spatial curvature, $H^2+k/a^2,\dot H-k/a^2,Y+2X$ |
| $\epsilon,\rho,p,N,f,F$ | Normal sign; cosmological residual density, pressure, sum; $1-2\alpha U,f-2\beta X$ |
| $A,D_j,\ell,\mathcal I,\ell_P,\kappa$ | Joint amplitude, relative normal variations on first length, affine coordinate, geometric total integral, Planck length, full finite action coefficient |
| $x,\Omega,Q,b_9,\Psi$ | Inverse scale, two flat primitives (5), $\beta+9\alpha$, negative-first primitive of §3.1 |
| $\eta,v,W,C,\Xi$ | Conformal time, round inverse scale, $v'+v\tan\eta$, $2\beta+4\alpha$, calibration factor (6) |
| $h,\nu_b,y_b,g_b,w_b,r_b,C_r$ | Limiting bounce rate, reciprocal exponent, squared rate fraction, speed, reduced null sum, scaled density, radiation constant |
| $K,\tau,y,s,V,w$ | On A only: $\sqrt{\beta/\alpha},t/\sqrt\alpha,\sqrt\beta H,dy/d\tau,s/y,1/a$ |
| $u,g,m,d,Z,M_j,J$ | $y/K$, its $\tau$ derivative, supremum absolute speed of $u$, comparison slope, $\log a$, weighted moments of $u$, $-\sqrt\alpha\,\mathcal I$ |
| $Q_1,Q_3,c,L,B,Y_*,R_*$ | Box and Euler tensors, assigned multiple of first, past total and Euler integrals in units $-2/\sqrt\beta$, terminal rising height and share |
| $\chi,\sigma,K_q,q,\xi$ | Round $\beta/\lvert\alpha\rvert$, profile rate, row constant, denominator polynomial, $\tanh^2(\sigma t)$ |

## 2. Reduction, quantifiers and endpoints

From $\Gamma^n_{ij}=-\epsilon Hg_{ij},\Gamma^i_{nj}=H\delta^i_j$ and slice curvature $-\epsilon k$ before warping, the normal and tangential sectional curvatures are $-\epsilon(\dot H+H^2),-\epsilon X$. Summing the three incident planes yields mixed Ricci $-\epsilon(3X+3Y,3X+Y)$, second entry triple. Thus scalar $-6\epsilon U$, mixed Hessian of scalar $-6(\ddot U,H\dot U)$ and Schouten coefficient $-\epsilon X/2$. A nonzero metric multiple has rank four and cannot equal a difference of two rank-one terms; no smooth witness needed. The corresponding Ricci eigenvalue is **not** the Schouten coefficient. Applying the tensor polynomials with pair $(-\epsilon\alpha,-\epsilon\beta)$ yields mixed residual $\epsilon(\rho,\rho-N)$, with
$$
\rho/3=X-\beta X^2+\alpha(YU-2H\dot U),\qquad N=-2YF+2\alpha(\ddot U-H\dot U).
$$
The third tensor supplies the Euler factor, not its derivative. Null projection differentiates $f$. The normal conservation remainder is $3\alpha U(\dot Y+4HY-\dot U)=0$ without dividing by $H$; tangential conservation by symmetry. §8 checks both signs by interpolation (degrees at most $4,2,2,1,1$ in the five jets, affine in the pair).

**I.** Reflect at putative $Y>0$ to orient $\dot U/a$ nonnegative. Its derivative is strictly positive there by (3), so $a^4Y$ cannot return to zero. On the resulting future tail $\dot U/a$ has a positive lower bound. Persistent $U<0$ gives $0<p_*\le a^4Y<-2ka^2$, forcing a scale floor, impossible. Now $\ddot a\ge p_*/(2a^3)$ forces eventual expansion. The barriers need $6b_{\rm bar}\le\dot U/a$ and the cubic coefficient at most $3b_{\rm bar}/8$; then $a^{-1/3}$ decreases at least linearly. Pointwise derivatives and compact mean values suffice. The cut $H=t$ extends past both finite affine ends: $N=1$ survives but $F=1/2-t^2$ does not. Equality $F=0$ on the complete half-power invalidates a weak-sign replacement.

**II.** Apply $\partial_t-3H$ to the two brackets. I obtain (5) with **negative** cube $(-Hx)^3$, monotonicity exactly for $N_0\ge-6H^2+4b_9H^4$, and conditional staticity under the global signs since $\dot\Omega\le-6x^3H^2$. At $H=-t^3,(\alpha,\beta)=(1,-9)$ I is vacuous; $(N_0,\dot\Omega/x^3)=(-12,12),(246,-252)$ at zero and one. Both tails are finite with divergent scalar. At zero coefficients $2+\sin t$ violates NEC at zero despite decrease; constant positive rate disproves automatic constancy and $H=-1$ gives increasing $Q$.

For a null geodesic $a\,dt/d\ell$ is nonzero constant. Complete in both directions means both $\int a\,dt$ tails diverge. With $Y\le0$, negative spatial curvature leads after orientation to past exponential collapse with $\dot a^2\ge-k/2$ eventually by $\dot X=2HY$. In flat space nonincreasing $H$ of either nonzero sign loses a tail; the exponential patch embeds in de Sitter. On the sphere a line requires height at most $\pi$. The slope of $v/\cos\eta$ in $\tan\eta$ is nondecreasing. Sequences $v\to0$ at both ends rule out a shorter strip; any nonzero slope on the full one forces a scale collapse incompatible with infinite cosmic time.

**Flat end removal, not II.** In the integrable case subtract the bounded forcing primitive from $Hx$ in affine time. The remainder decreases, cannot diverge negatively by square blowup, and finite limit forces $Hx\to0$ by square integrability. In the weighted proof the double integral contributes $\frac13\int(t+L_0)^{-3}[(x^{3/2})']^2$; the completed-square boundary is $-2x(0)^3/(3L_0^4)$. Linear growth removes the other end; the positive order $L_0^{-3}$ cannot be absorbed. This does not exclude nonintegrable tails.

* At $\alpha=0$ the small clip is nonincreasing. Otherwise in the wedge orient nonzero $\Omega$ uniformly negative on a future tail. If $H\to0$ with a scale floor the translated bump means of $a^3\Omega$ give a contradiction by moving derivatives off $H,H^2$.
* At positive first coefficient, a nonnegative local maximum contradicts the positive derivative of $\dot H+3H^2$. A persistent nonnegative tail forces summable doublings of $a^3$. Thus eventually $z_f=-H>0$ has liminf zero. Absent minima tending to zero there must be a monotone tail (a rise after a new low forces a minimum). Integrability of its negative derivative supplies arbitrarily late upward crossings or stationary points; hence the density has nonpositive limsup along the required sequence. Its monotonicity gives $\rho\le0$. The increasing $\dot z_f-3z_f^2/2$ must stay negative by blowup, giving finite accumulated contraction and a lower derivative barrier excluding unbounded $z_f$. Bounded derivative gives convergence, hence the bump contradiction.
* At $\alpha=-a_H<0$, $\dot\Psi=N+6a_H\dot H^2$. Finite future limit gives vanishing unit oscillations. Bump means of derivative terms are $o(1+|H|)$ and cannot cancel polynomial escape even at $\beta=0$. The connected cluster set in a finite level set gives convergence. Bounded means of $a^3\Omega$ and scale ratios bound $a$ above, so by completeness $H\to0$, $\Psi\uparrow0$. The primitive $\dot H+3H^2/2$ has bounded means and derivative; integration of the displayed lower bound on $H$ costs bounded endpoints and $O(\int\dot H^2)$, giving the missing scale floor.
* For divergent $\Psi$, in §3.1 notation I recover $E_f'=u_fn_f/(2a_H)-4p_f E_f/3$. Positive $R_f$ bounds positive $u_f$, hence energy above. At $12a_Hu_f^3>1$ substitute the negative upper bound on $v_f$ into $v_f^2-3u_f^4+u_f/a_H$: the result is $(u_f^2+1/(6a_Hu_f))^2\ge v_f^2/4$. This persists for larger speed square. Thus $E_f\ge v_f^2/8$ on the positive set, yielding fourth-power control by integrating positive energy part. The restricted log of $R_f$ has a locally Lipschitz zero extension as $R_f=1$ at every internal crossing. Its integral costs just endpoints. A vanishing sequence of unit masses of $|u_f|+I_f'$ forces uniform smallness on the last halves by the upper derivative bound on $u_f^2$. Bounded variation of $v_f$ there permits integration by parts to get $\int v_f^2\to0$, contradicting the nonzero constant in its distributional derivative. Fix the positive-set constant **before** choosing the small cutoff. Either large $I_f$ beats polynomial $R_f$ or signed accumulated rate gives exponential decay pointwise. Switching cannot save affine divergence.

The converse powers have affine $w_b$ with leading endpoint coefficients $2\alpha\nu_b(3-\nu_b)$ and $2[\beta+\alpha\nu_b(2\nu_b-3)]$. Choose the side of three first, then large $h$. At negative first and positive second, a density-compatible strict excess $\beta H^2>1$ would maintain increasing absolute rate after orientation; subtract a small multiple of its square from its speed and the difference grows uniformly while nonpositive, then quadratic blowup. The resulting bounded rate permits both-end bump limits of $\Psi$, zero by the cluster sign and completeness. For positive first and negative ratio above $-9$ the dominant gap is decreasing or concave with positive endpoints; at zero ratio use the half-power, at positive ratio A. Thus the two universal regions in the abstract differ exactly as stated.

## 3. Quantitative challenges

Whole-axis scalar and spatial Riccati comparisons bound $12|\alpha|H^2,3|\beta|H^2$ by $A$, so $F\ge1-A$. I get cross coefficient $p_m-2$ and determinant $2p_m-1-p_m^2/4-3s_m(M_0-z_{\rm mult})v_0$. At clipped $K_0=1$ use $v_0+h_0\le1$ instead of substituting an unclipped coefficient identity. Concavity on the two upper edges reduces the test to the three vertices. The left product is $3s_m10^{-6}$; the right and nonpositive-speed tests use $4-2\sqrt3<.536<p_m\le5$. For the scaled join the minima of the five controls on **whole bands**, multiplied by $10^8$ and floored, are 472850, 3045 and 225702. Strictness persists on each compact branch under a small common increase, so the infimum inequality is strict. The two-jet obstruction at $189/95$ concerns this form only.

At III the slope controls locate both mixed extrema, but the second central time cost $2.47974931813245$ alone would not bound the scalar. I separately tested the latter and positive $2P_{b,0}w_b$ using exact subdivision (§8). Simple zeros at signed limiting rates, scale floor one and finite total variation give complete negative lines. Fixed-speed compact coefficient minimization forces contact by scaling down, even endpoint contact excluding positive radiation when $P_{b,0}(1)=2$; this does not prove free attainment. At saturation the jerk of a smooth canonical collection must be $-3H$ times acceleration where all velocities vanish, hence third time derivative of squared speed equals $-9H$ times its second; the draft tests precisely this constraint, not general matter. I have not independently isolated all III critical cells or the optimized interpolated round ceilings.

For the fixed-ratio expansion use a **signed** rate before dividing. The regular third-order equation with zero initial jets gives staticity, not A. At an upward zero reversal preserves speed but flips acceleration. Increasing $a^3\partial_Ap_A$ on small rises supplies positive starts after the crossing; otherwise earlier smaller speeds follow from a zero-speed start or finite integrated speed. Integrating the squared-speed quotient from positive $s_A$ using nonincreasing density gives the draft's $+4\zeta s_A^3/3-s_A^4$ correction. Backwards, the density cost is at most $W_A(s_A)+K^2s_A^2$; rationalize against $K\sqrt{V_A}\ge K\zeta/\sqrt2$ and complete the square on initial speed. Take the start to zero at fixed ratio before taking the large-ratio limit. The first-visit loss $\le3K\zeta^3$ on A controls passage beyond $\sqrt{3/2}$, where the leading maximum is nondegenerate. I get the same second term $9(1-\sqrt2)$, not a minimizer claim.

## 4. Family A and the independent peak challenge

Substituting $\sqrt y$ in the constraint cancels the velocity squares. In clock $\tau$ the oscillator potential is $(y^3-3y)/24$ and dissipation $-3y[(\sqrt y)']^2/K$. The positive unstable arm decays exponentially backwards; after any finite strict loss it stays in a compact positive well and only the unit equilibrium can remain in the zero-loss set. Thus $H>0$ and conservation really forces $D=0$. Absolute convergence follows from past decay and future exponential growth; integrating both zero $H/a$ boundaries gives $\mathcal I=-2\int H^2dt/a<0$. At fixed height energy loss strictly lowers absolute speed. First turn, if finite, is above one, never revisited. This justifies taking the speed maximum on the first rise without assuming monotonicity.

**R19v8M1/M1.1, E1, P2.** In the $u$ graph, $u(V^2)_u=1-V^2-K^2u^2-6uV$. Subtract the operator on $(1-du)^2$; forcing $(d^2-K^2)u^2+(4d-6)u(1-du)$, integrating factor asymptotic to a positive multiple of $u$. Thus $d=\max(3/2,K)$ gives a lower barrier up to $1/d$ excluding limiting stalls. For $K\le3/2$ slope $K$ gives an upper barrier excluding finite arrival at one in $y$. A speed zero below one would have positive acceleration. The upper barrier gives the exact $A=12/K^2,\inf F=-1-4/K^2$ from increasing quadratic majorants. Integrating the reciprocal-scale bounds from $d\log a/du=1/V$ gives $4/5\le J\le2/(1+K)$, strict below the seam.

At $u=1/(4d)$ keep the drag dependence. Dividing by $m\le\min(1/3,\sqrt3/(2K))$ gives decreasing then increasing lower estimates meeting at $d=3\sqrt3/2$ at $\sqrt3/8-1/16$. For $K\ge3/2$ the half-height probe gives $Km\ge1/4$, so at peak speed $-g''/m=V^2+K^2u^2\ge1/2$. Below the seam $u=1/3$ gives $-3g''=5V^2/2-2V+1/2+(2V-1/2)K^2/9\ge1/8$. The large-ratio first derivative bound $2(\sqrt2/3-9/40)/\sqrt3>.2845$ remains stronger for $K\ge10$. In the monotone regime compare either sign of $g'$ to $1/u$ above one, where the forcing has magnitude at most one and $(\partial_\tau+3u)(1/u)$ gives $3-g/u^2>1$. Thus $|g'|\le1,|g''|\le4$. Multiply ratios by $K^j$ for the second ruler: $6K,24K^2$ pass at $1/60$ but $A\ge43200$. At the seam I get $(A,\inf F,D_1,D_2)=(16/3,-25/9,2/(3\sqrt3),1/2)$.

**E2–3.** Since $u>0$, $Z$ survives turns with $u_Z=V$. With normalized exponential weight $\langle u^j V\rangle=M_{j+1}/(j+1)$; every primitive used has a positive power of $u$ at entry, bounded exit and $uV_Z$ bounded. Put $B_u=\langle uV^2\rangle$. Integrating the derivatives of $2u^2V$ and $uV^2$ gives $(K^2+8/3)M_3=M_1+3B_u$, $7B_u=M_1-K^2M_3/3$. Thus $J=2M_1$ and $M_3/M_1=15/(12K^2+28)$. The $2uV$ identity and variance of $V-u/2$ give $(K^2+15/4)M_2\ge1+M_1^2/4$. Cauchy is strict since $u$ is nonconstant and positive; both strict bounds follow, not a limiting value. The Euler null sum $-4\beta H^2\dot H$ integrates by parts to $-(4\beta/3)\int H^4dt/a$. Its share is $5K^2/(6K^2+14)$; the complement is positive too. Both integrals are negative. At $y^2=1/2$ the box sum vanishes and changes sign, so no constant allocation repairs NEC. The compensated lower vector assignment flips the whole integral at $K^2=29/9$, the upper never does.

**A08a.41–d, outside v9.** `20261231T220003Z.md`, first 8259 checkout bytes only, SHA-256 `7831744d4cc1f0e4977b5fd6c8080edd3a2367003270d5b36adc076afe17931d`.

1. Here $s$ is **not** the draft speed: $p_A=Ks$ because the draft graph uses $t/\sqrt\beta$. On past portions $L=wy+\int(-w')y>0$, similarly $B$ with $2y^3/3$. The share grows strictly during the rise. Its terminal value is strictly less than $2Y_*^2/3$ by decreasing weight. Hence $2y^3/3-R_*y$ has unique maximum at $Y_*$ on the visited range. Subtract this maximum before integrating by parts over the rest: both terms nonpositive, bulk strictly negative. This excludes a larger later share **including at infinity**. For $K>3/2$ the stable focus has limiting angular speed $\sqrt{1-9/(4K^2)}$, so there really is a finite transverse first turn. Below or at the seam only the limit attains the supremum.
2. For $K_2>K_1$, the difference of squared speeds divided by $y$ solves a linear equation with coefficient $6y/[K_2(s_1+s_2)]$ and right side $6s_1(1/K_1-1/K_2)$, with strictly positive forcing and bounded coefficient at zero. Thus $s_2>s_1$ on the common rise and $w_2/w_1$ increases strictly. Positive covariance with $2y^2$ increases the share; extra height only helps. The integrated lower bound on $s^2/y$ controls the singular start uniformly locally in $K$. Compact-interior dependence plus transverse turns, or energy trapping near the seam's limiting equilibrium, gives continuity by zero extension and domination. At large $K$ the bound gives $Y_*\to\sqrt3,w\to1$ at interior levels, hence share two. The monotone formula tends to zero at small $K$ and gives $9/22$ at the seam. Exactly one unit-share threshold follows.
3. The negative common sign reverses the inequality: require $c+(1-c)B/L\le0$. Early times force $c\le0$, then **all past** iff $K<K_c$ and $c\le-R_* /(1-R_*)$. At equality in unit share no finite assignment works. Whole line alone requires $c\le-5K^2/(K^2+14)$. Future portions cannot all pass: the monotone tail would require $2-c\le0$, incompatible with the whole line. In the focus, successive record extrema give opposite signs relative to the future weighted mean of $cy+2(1-c)y^3/3$ when $c\ne2$. For $c=2$, use late crossings of the strict maximum at one and a minimum on the remaining future, attained since the limit is that maximum. No monotonicity through a turn is needed.
4. My §8 enclosures for $R_*$ are $[.533990,.533999]$ and $[.740682,.740787]$ at 2 and 3. For $c=-9K^2/31$ the assigned-to-total ratios at the peak are therefore **negative then positive**, while both whole-line ratios are negative. Thus by continuity there are open neighborhoods of both behaviors. At 4 and 5 the enclosures straddle unity **between** the cases. The separate floating probe gives $K_c\simeq4.75080652$, not an enclosure of that last digit.

**E4, separate stopped orbit.** For $b=-\alpha>0,r_s=\beta/b$, write $\sqrt b H=q_s^2$ in $t/\sqrt b$. The constraint is proportional to $q_s^3[q_s''+3q_s^2q_s'+(q_s-r_sq_s^5)/4]$. No division at a stop: $\dot H=0$ there and nonconstant lifted solutions have transverse $q_s$ zeros. The inward saddle loses energy, trapped below both barriers. The only invariant zero-loss point in the well is zero. In polar coordinates $(q_s,2q_s')=(R_s\cos\theta,-R_s\sin\theta)$, $\theta'\to1/2$ and $(R_s^{-2})'=6\cos^2\theta\sin^2\theta+O(R_s^2)$, giving infinitely many stops, inverse square $3t/(4\sqrt b)+O(\log t)$ by bounded periodic primitives, and scale asymptotic to a multiple of $t^{2/3}$. Past affine length is finite. For $s_h(s_h+3)=r_s$, tidal contraction behaves as positive constant times $\ell^{s_h-2}$ from the past cut; integral finite iff $r_s>4$, then positive by subtracting $1/\sqrt\beta$ before integration by parts. Continuous extension is not a line. For $s_h\ge2$ the null radial metric of [29] has $a/\ell,a\eta$ analytic in $\ell^{s_h}$ after choosing the conformal constant (series denominators $ns_h-1$). The saddle series converges via bounded inverses at integer multiples $n\ge2$ of the unstable exponent and polynomial majorization. Integer powers continue analytically; otherwise the de Sitter match has $\lfloor s_h\rfloor$ derivatives and differentiating the contraction $\lfloor s_h\rfloor-1$ times obstructs one more. Thus local $C^2$ through the ray for $r_s\ge10$ and local classical $C^4$ matching at $10,18$ or $\ge28$, not a global completion, state or A claim.

## 5. Curved geometry, energy and scale

For (6), $(vW)'=W^2-Y$ and the cubic bracket derivative is $W^2\Xi/3-XY$. Completing the shifted square uses $W'=W\tan\eta-Y/v$ on positive profiles. Both primitive ends matter; a shorter cosine lacks infinite cosmic duration. For bounded $X$ the inverse scale is Lipschitz and vanishes at both ends; separated unit means and the upper derivative bound on $a^3\dot Y$ followed by reflection control both derivative signs. The limiting two-point arcsine inequality at $X=\sup X,H=0$ forces the full cosine. Otherwise the escaping approximate maxima have $Y\to0,\limsup H\dot U\le0$. Under WEC an excess $\beta X>1$ with nonnegative $Y$ blows up after orientation; negative $Y$ instead leads to a turn, separated from the ends by the sine-kernel bound. At the shifted thresholds $17/6,51/2$ the residual interior term $|\alpha|v^2/2$ is strict. With $F\ge1/2,C>0$, Riccati escape forbids $CX>1/2$; $\Xi\le6\sup X$ gives monotonicity. Negative left primitive would force $(Y/v^4)'\gtrsim v^{-6}$, violating the lower bound on $Y$ by integration over length comparable to $v$; reflect for the other sign.

For each band the normalized coefficient pair varies on the line segment between paired endpoints (ratio monotone); the signed tests are affine there. The paired tests in §8 yield, in recipe order groups, $(\inf F,A,D_1,D_2)$ in $[.0065,.04)\times(1.8,2.1]\times(.24,\infty)\times(.15,\infty)$ and $[.01,.09)\times(2,2.3]\times(.30,\infty)\times(.37,\infty)$. Peak $2|\beta|X$ lies in $(1.06,1.20]$ and $(1.22,1.30]$. Center $C\Xi>27/5$ and $>5$ respectively. The latter uniform claim must not be raised to the former. Integrating (6), $\int Y=\int W^2>0$ and Cauchy give (7)'s $3|\alpha||\mathcal I|$ divided by duration. Since $\int FY\le0$, $Y$ changes sign.

* Successive latitude sines $\tanh x_i$ yield a hemisphere. Every designated arc has conformal duration less than $\pi$, equal to distance even on the sphere. The strict integrated speed bound excludes absolutely continuous timelike competitors. Other arcs can leave near the equator with bounded scale; diamonds can approach the cut. Full sphere and complete Euclidean slices with a scale floor have Cauchy slices and bounded geodesic speeds at finite affine length by conserved spatial momentum, including spacelike directions. Bounded Euclidean displacement or compact sphere then gives continuation. A loses the line on compact flat quotients by infinite past conformal duration.
* Wall $x_2=\log y_m$ gives sector line $y_m=\sec\eta,\tau_m=\tan\eta$. It is complete with $d\ell=b_m\,ds_m$ for wall scale and distance $b_m,s_m$. Central fiber horizon escape costs finite $\int_1^\infty dy_m/y_m^2$; missing timelike boundary is at zero instead. In unwrapped AdS the central arc still realizes spherical distance; the signed conserved fiber norm bounds normal speed and $b_m^{-2}$ bounds reparametrization into a complete quadric geodesic. The extended spacetime is complete, not globally hyperbolic by diamonds approaching its timelike edge. For both smooth complete extensions a short geodesic to a boundary in a convex normal neighborhood forbids a proper connected same-dimensional smooth isometric extension. This proves neither maximality of the cuts nor low-regularity inextendibility.

Global **NEC/WEC/DEC/SEC**, 0 = failure somewhere, ? = not determined, $V_g(z)=(1,[z\ge0],[z\ge0],[z\le0])$. Isotropic tests use $N$ with $\rho,2\rho-N,3N-2\rho$ respectively. A negative total contraction under residual NEC implies $T^Q_{ll}\le G_{ll}<0$, not norm dominance.

| Profile | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Flat static |1111|1111|1111|
| Exponential or cosine |1110|$V_g(1-\beta h^2)$|$V_g(\beta)$|
| Static sphere, $d_s=(\alpha+\beta)/a^2$ |1111|first three iff $2d_s\le1$, last iff $d_s\le0$|all iff $d_s\ge0$|
| A; separate stopped solution |0000|1111|0000|
| Zero-sum powers, strict polynomial bounces, round recipes |0000|1110|0000|
| Reversed walls |0000|1001|0000|
| Other NEC powers |0000|$1,[\beta h^2\le1],[\min(r_b-g_bw_b)\ge0],[\min(3g_bw_b-r_b)\ge0]$|0000|
| Outer reduced orbit under equal unreduced law |1110|1110|1110|
| Short $H=t$ / full continuation |0000|1101 / 1001|0000|
| $H=-t^3$ |1100|0000|0000|
| Zero-pair cosh or sinusoidal rate |0000|0000|1111|
| I alone |11??|????|????|

Round $\rho\ge1.9\sigma^2,2\rho-N\ge3\sigma^2$; positive limiting vacuum excludes SEC. Mirror density $p$ becomes negative but pressures $(\rho,-p,-p)$ give SEC sum $\rho-p$. A's $Q_3$, assigned sum and nonzero multiples of $Q_1$ each give 0000; zero multiple 1111. Unspecified quantum states remain ????. The periodic analytic derivative of the reconstructing round field has a strictly increasing **nonperiodic** primitive; the wall potential reverses sign.

**Units and transfers.** In natural units $G_N=\ell_P^2$. The inverse-metric variation of the full $R^2$ action per volume is $-H^{(1)}$, so $-2$ times variation and absorption give $\Delta\alpha=-96\pi G_N\kappa$ (trace shift $-12\kappa\Box R$ physically). In $\ell_P^2/(360\pi)$ units per real scalar, Majorana and vector the pairs are $(1,1),(3,11/2),(-18,62)$ or $(12,62)$. The static vector numerators are 132 and 222; compensate the 30-unit first change for fixed net law. No such positive counts supply negative second coefficient. Lists $(12,0,1),(8,0,1)$ give $(-6,74),(-10,70)$ or $(24,74),(20,70)$; compensation $\kappa=1/(1152\pi^2)$ per copy. Central Planck scalar about $113.1314,129.0690$ divided by copies requires at least 114,130 just there. At one matched scalar A has $H_\infty^2\ell_P^2=360\pi$. Multiplicity does not reduce the coefficient diagnostics. Unit observer energy multiplies the bare integral by $a_o/(8\pi G_N)$ or central $b_m(0)/(8\pi G_N)$; bare affine length versus area both become physical integrals of dimension length to minus three.

$D_j$ divides suprema, zero by convention at identically zero $Y$; inactive length is not slow variation. Exponential/cosine have $A=h^2\max(12|\alpha|,3|\beta|),F=1-(4\alpha+2\beta)h^2$, no variation. The short cut gives $9/4,1/4$ and no variation; cubic gives unbounded amplitude, $\inf F=1$, ratios undefined. Half and two-thirds powers give $(3,0,4/(3\sqrt3),2)$ and $(8/3,-8/9,4/(3\sqrt6),1)$; second ruler inactive or $(2/\sqrt6,9/4)$. For III second pair I get $\inf F=-.76230742$, $D_2\ge2\alpha h^2g_b(0)|g_b'(0)|>1.14429$. The quarter test gives $D_1^2>.31957$ for both III pairs. The original polynomial has $2.4929<A<2.493$, $\inf F=-241/320$, $D_2\ge1.2138885$; shifted .15 has $A=2.4842169\lambda_b$, $\inf F=1-1.77436\lambda_b$, $D_2\ge1.1600115048\lambda_b$.

Adding radiation subtracts $4C_r/(3a^4)$ from residual sum. Positive radiation 1111, negative 0000. A and zero-sum powers lose residual NEC immediately; original speed loses in the tails ($4.486h>4h$). For .15, the $4/5$ lower factor and printed strict controls give sufficient $80,30,2,.2$ ppm at the four scales. For III §8 and $J_r>3/5$ give $6,.075$ ppm. Allowed positive transfers here and on round recipes give changed residual 1110 and changed model 0000. The endpoint curvature $p_e(3-p_e)h^2$ assumes strictly positive reduced sum; interior mass probes are not extrema. At .30 the nonzero $40/19$ power precludes $C^3$ after positive transfer. At round equality signed velocity reverses, while positive slack forces negative divergent central curvature as slack vanishes. The local analytic sign test has leading terms proportional to slack and negative fourth power in $z_c$, supporting the width law only at small slack.

The small negative-transfer flat and round examples give original $G,D$ and changed model 0000, changed residual 1110; in the average-only round example even the latter is 0000. Original round model 1111 only at the zero pair by the three-point test, 0000 otherwise. Original flat model with $A_f,B_\omega$ as in §5.3 has NEC iff $A_f\le0,2A_f+B_\omega\le0$, WEC/DEC add $B_\omega\ge0$, SEC iff both nonpositive. The flat changed example passes at products $\le.001$; round $A<1.3\cdot10^{-5}$, $\inf F\ge.999993$, ratios $\le.058,.00036$ on either active length. Neither meets **original** NEC. Outer Casimir $A=12\lambda_J$, ratios at most $4\sqrt{\lambda_J},20\lambda_J$ pass at $10^{-8}$ but total convergence is positive and height exceeds $\pi$. Its reduced radiation and cosmological pieces give 1111 and 1110; constant plus radiation cannot absorb $3\beta y_J^2$.

## 6. Primary comparisons

I opened the linked primary texts at these loci, not their abstracts. Locations are PDF pages except for journal pagination. This checks use sites, not the full source proofs.

* [1](https://arxiv.org/pdf/1707.09058v2) pp. 2,4,15–16,20 (1.1), Thm 1.6(i) and following paragraph, (4.5),(4.7), proof before (5.4): finite-dimension exception in statement versus use of weighted completeness in proof. [2](https://arxiv.org/pdf/gr-qc/9503020v1) pp. 14–15 (25)–(27): horizon expansion with positive action derivative and matter NEC. [24](https://arxiv.org/pdf/2510.26675v1) pp. 2,7,9–12 (1.1),(2.8), Thm 3.1(i), Lemma 3.4(i), before (3.4), (3.8)–(3.11): excess one needs ordinary completeness. In **both** (3.8),(3.9) use modified expansion; reciprocal derivative at least $1/3$ forward, at most $-1/3$ backwards, giving $-3/r$ support bound in source notation. Do not reverse the printed backward sign. For $\beta=0$ and global $f>0,N\ge0$ weight $-\log f$ cancels the gradient square. Full Euclidean projections give all null completeness and a line from one complete generator. Directly $Z_f=2H/a+\partial_\ell\log f$ satisfies $Z_f'\le-Z_f^2/3$; a nonzero sign fails at one end. No weighted length inferred from positivity or from I.
* [3](https://arxiv.org/pdf/2605.18965v2) pp. 4–5 (2.1)–(2.6), Thm 1 (3.4)–(3.5): total with boundary term, joint liminf versus independent endpoints, not assigned fractions. [4](https://arxiv.org/pdf/2608.29556v4) p. 11 Thm 1 requires a transverse momentum-kernel direction too. [5](https://arxiv.org/pdf/hep-th/0202094v3) p. 16 §5.2 Fig. 6 compares diagram heights; [6](https://arxiv.org/pdf/gr-qc/0007021v2) p. 11 Cor. 1 requires compact Cauchy surface, global hyperbolicity, null completeness, convergence and genericity, absent in de Sitter for genericity. [7](https://arxiv.org/pdf/gr-qc/0703131v1) p. 3 Thm 1.2: four-dimensional globally hyperbolic asymptotically de Sitter vacuum, positive cosmological constant, line between infinities, **open subset** containing a Cauchy surface. [8](https://arxiv.org/pdf/2106.09037v1) p. 6 Thm 1 needs bounded twice differentiable logarithm on connected complete zero-null-curvature base.
* [9](https://arxiv.org/pdf/hep-th/0602260v2) p. 2 after (4) changes both potential and curvature. [10](https://arxiv.org/pdf/0809.0005v2) pp. 10,15,17 (10),(21)–(22),(24)–(25), n. 6 has interval-dependent Casimir term without finite square; [11](https://arxiv.org/pdf/1211.4628v1) pp. 4–5 counterterm discussion and (16)–(18) removes derivative sector on spatial warp. No error allegation about (15).
* [12](https://arxiv.org/pdf/0712.2786v3) pp. 9–11 (3.2),(3.4),(3.6)–(3.9) separates state and uses negative Euler sign and Majoranas. [13](https://arxiv.org/pdf/hep-th/0010232v4) pp. 7–8 (2.6)–(2.10),(2.13)–(2.16) counts Dirac, distinguishes both vector schemes, Euclidean vacuum constant half its own parameter. [14](https://arxiv.org/pdf/2308.11040v1) pp. 9,12,14–16 (2.13),(3.2),(4.1)–(4.6b) same first and opposite third with compensation; $+12$, separate radiation, upper branch rejected in perturbative limit. [15](https://arxiv.org/pdf/gr-qc/9211002v1) pp. 7,11,13–16 (2.3)–(2.6),(2.10)–(2.13),(3.5),(3.8),(3.12)–(3.15) absorbs closed vacuum offset, divides by nonzero speed, unlike a turn; differing forcing signs not used. [16](https://arxiv.org/pdf/0705.3193v2) pp. 2–3 Condition 1 concerns self-consistent sub-Planckian curvature. [17](https://arxiv.org/pdf/0708.0411v2) pp. 2–3 (6)–(8),(15a) gives Jordan Hessian and opposite flat scalar sign.
* [18](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) p. 3730 end §V–VI, [19](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) pp. 3313–14 (18)–(24) and following analysis: perturbative vacuum reasoning, not arbitrary matter or cosmological constant. [20](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) pp. 1954–55 (3)–(10), 1957–58 (30)–(39), scan `c57d14a515a0`: (9) gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$; (37) drops the high zero-source branch. Unit static cylinder yields $-18,-6,3$ from (3)–(5), not the second weight of (9). The mixed lapse denominator in (39) appears cubed; a square of proper acceleration needs the fourth power there. Keep the component-only dictionary. [21](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) rendered lower notice p. 2695 (3.3) and following, `2d27ae1a6216`: strict $\beta/\alpha>3$ for his time-symmetric finite-probability case, **not ANEC**. Publisher PDF attempts for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339) returned 401 and [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) 403. Full historical editions unchecked; no priority conclusion.
* [22](https://arxiv.org/pdf/2604.27103v2) pp. 13–14 (B22)–(B31): signed reversal but negative toy curvature. [23](https://arxiv.org/pdf/2612.37425v1) pp. 15,19–22,37–40 (69a), Prop. 3.1 (90)–(96),(111)–(119), Thm 5.2 (186)–(210): opposite first, same third, chosen reference modes; tuned zero derivative coefficient, positive load below one in their units, bounded-duration future stellar half-line. [26](https://arxiv.org/pdf/2612.15761v1) pp. 9–12 (4.1)–(4.5),(4.10)–(4.15): outer plus branch and trace integration freedom, not unreduced dynamics.
* [25](https://arxiv.org/pdf/gr-qc/0505103v1) pp. 3–4 (4),(7)–(9) and following: multiply (7) by $K_3$, set $\beta=K_3,\alpha=-6K_1$, $K_1=-2K_3/27$. Normalize additive constant in (8) to one before (9); do not import (4)'s double contraction. [27](https://arxiv.org/pdf/2112.15050v2) pp. 3–6 (1)–(6),(8)–(10),(14), pp. 8–10 (18)–(23), Thm 1 and proof, `e0620ece5640`: same signature, opposite wave operator; massless conformal zero tower gives $k_2=0,k_4=6/(8\pi G_N)$. The (21) bracket divided by $a^2$ equals $H\ddot H+3H^2\dot H-\dot H^2/2$, its equation gives $\rho=0$ for $\alpha=k_1/k_4,\beta=k_3/(2k_4)$; (19) gives the trace and (23) the constant roots. Thus $\kappa=-(3c_3+c_4)/6$. Positive initial scale, three jets, nonzero $k_1$ here, (21) initially for propagation. This is interval Hadamard existence, not an independent global solution estimate. Two finite negative slices for switching, vacuum **before** the switch, not the printed positive final-time cutoff; forward auxiliary and backward physical propagation still merit specialist review.
* For E4 only, [28](https://arxiv.org/pdf/2305.01676v2) Geshnizjani–Ling–Quintin pp. 20,24–25 Thms 3.5,3.8: full Euclidean asymptotic de Sitter, for $C^2$ both exponentially improved scale and speed and finite $\dot H/a^2$, not maximality. [29](https://arxiv.org/pdf/1803.07085v2) Yoshida–Quintin p. 5 (4.1)–(4.8) give radial affine coordinates and tidal term. No other proposed extension is assumed.

## 7. Formal limits and request ledger

I compared all **99** files at the [public pin](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs) to both original and checkout exports, including the 83 payloads checked against checksum lists and receipt maps. The [A09b target](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) equals the v9 fence with final LF, SHA-256 `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`; [solution](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. Target propositions matched Main ignoring whitespace; 5,53,51,5,8,52,52,52 definition/abbreviation/structure bodies matched after comment and whitespace removal, no missing local imports. This is textual, not elaboration. In order, both hashes agree for each reported accepted exit-zero record:

| anec- export | Challenge / Main SHA-256 prefixes | plain / paranoid |
|---|---|---|
| [frw-rigidity-kernels](../proofs/anec-frw-rigidity-kernels/receipts.json) |7073ea57295c / 163415add80a|150 / 152|
| [small-curvature](../proofs/anec-small-curvature/receipts.json) |3d5bbc73cff9 / f66adb512774|79 / 91|
| [effective-coupling](../proofs/anec-effective-coupling/receipts.json) |1407629e2791 / c8a4109196d2|57 / 58,60|
| [m2-gh-6](../proofs/anec-m2-gh-6/receipts.json) |33f2db47a6c6 / 42e3159deaa4|146 / 148|
| [m2-gh-7](../proofs/anec-m2-gh-7/receipts.json) |2df5523797ad / d695ff73807c|160 / 167|
| [effective-coupling-wide](../proofs/anec-effective-coupling-wide/receipts.json) |27848f7b387b / 8afe4e9689c0|120 / 121|
| [effective-coupling-static-wide](../proofs/anec-effective-coupling-static-wide/receipts.json) |94eebbe78717 / b9125fd73d71|123 / 128|
| [effective-coupling-wide2](../proofs/anec-effective-coupling-wide2/receipts.json) |0af3d1e8e98b / 4f6b9ac3bd18|155 / 161|

* A09b Challenge 10–29,39–61, Main 73,428,478,492–577,578 onward: independent real quantifiers, pointwise `HasDerivAt`, both signs conditional in I; unconditional differentiated identities, global sign implications and conditional constancy consequence in II. No chart, ends, transfer, extension or orbit theorem. Challenge hole is not the solution.
* Flat targets 291–305 and 277–285 use smooth positive scale, component law and all-real nonzero affine geodesic for staticity, not achronality or integrability. Strip 49–72 and 62–95 uses interior jets and two one-sided limits; shifted clause 5 is strict with **both** bounds. Wide 48–64,103–134,158–237,246–262,274 onward: chart time gradient, single positive conformal pullback, symmetric smooth conserved split and all components, pointwise Schouten, nonzero affine tangent, absolutely continuous future timelike competitors a.e., integrable **total**. Three closed negations (WEC both floors, WEC or NEC with $F$), two reversed NEC negations. Hemisphere Main 4475/5647 and wall Main 3066/3882 agree with the cuts above. Wide2 has 603-line Main and 27 modules; not failed monolith 177.
* Lean v4.35.0, both implicit flags false, [comparator](../proofs/anec-frw-rigidity-kernels/comparator.json) Challenge/Main, `FRWRigid.frw_rigidity_kernels`, nanoda, allowed Classical.choice, Quot.sound, propext. Plain reports nanoda, lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. Common [manifest](../proofs/anec-frw-rigidity-kernels/lake-manifest.json): Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. Mathlib input tag versus Lake resolved hash: retain [stale-manifest warning](../proofs.md), do not re-resolve.
* Internal creation/attempt 187 at 06:13:09/37 on Dec 12, 2026 is reported only. Comparator finishes 06:14:28/06:16:59 precede first public [target](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/Challenge.lean) and [solution](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/src/Main.lean) together `8c403a4e258f` 09:11:40 UTC, likewise split project. Historical ordering, actual packages and checker builds, audit trail and raw logs internal-only or missing, not publicly replayable. I fetched and hashed the [paper versions](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md) oldest first (commit:SHA-256 prefixes): `993b318494bd:0be3e7357931`, `fdf8f323260f:6e2bf00142ab`, `cdb6fd77ed6a:e26a754dad89`, `4264879b2963:02662d37bf56`, `87e3f27df462:ea87cbb8423f`, `ab624b097dfe:5953222a30ed`, `b6f0ba6f18d0:8ba4a7acba89`, `a92111a0293a:e5e22e0da114` (Dec 31 06:26:12 UTC). Last observed v8, not v9. Missing review 10 is not a vote.

| Requests | Disposition only for this digest |
|---|---|
| R19a/a.1,b,c,d; original M1–3/P1–4 | Met §§2,5–6, including global/conditional split, comparisons, cuts and both center bounds. |
| v3 M1–4/P1–4; v4 M1–4/P1–4.1/E1 | Full action, tails, total WEC, scheme, diagnostic and isolated-ray qualifiers retained. Historical authentication held. |
| v5 M1–4/P1–4/E1–5; v6 M1–3/P1–3 | Scaling, changed signs, coordinate dictionary, end arguments, separate interior probes and reconstruction scope retained. |
| v6 E1–3/E4–7 | Signed slack, saturation and round bounds analytical; no optimization certification. Zero residual, fixed-ratio expansion and reduced/unreduced distinction supported. |
| v7 M1–2/P1–3 | Positive starts, both clocks, two derivative lengths, power exponent and list copies addressed. Reject backward sign flip. |
| v7 E1–5 | No import of variable-load optimum, lapse action equivalence or multiplet regularity to these profiles; [27] interval comparison supported. |
| v8 M1/M1.1/P1/P2/E1–3 | Met §§4–5; observer scaling, two rulers, sharp small-ratio amplitude, moments and split not field-list state theorems. |
| v8 E4/E5 | Stopped branch separate (§4); corrected [synthesis pin](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md#L528-L575) `dc0da7d800c5` includes (24); no sibling correction inferred. |
| R2–6,R9,R12a–d,R14a–c,R16b–f,S03a–d,S08a–d | In-scope checks above. Not an A02 extension, optimized search, or sharp general threshold. S03e recipe validation only. |
| R7,S10a–c | Supporting comparison complements broader synthesis, not a new publication decision, warp result or pipeline endorsement. |
| R10a–c,S01; R11a–b,S02; R13a–c/e,S04; R15,S05; R17–18 | Outside this remit: different covers, nonhomogeneous cuts, tuned open bounce, stationary, jet and screen requests retain their own dispositions. |
| R19e/f,v6 M4,v7 M3,v8 M2/P3,R1,R8,R10d,R11c,R12e,R13d,R16a,S11a–b,S12a–c | Public source match and this role's calculation only. Full historical sources, provenance, independent replay and human review held under M3. |

## 8. Independent executable calculation

Python 3.12 standard library, `python3 -I - < review17.py` after saving the block. I ran the components in isolated eval namespaces. No network, manuscript input, external code or proof checker in this calculation. The finite coefficient tests use exact fractions and integer de Casteljau subdivision; printed depths are deepest needed, not measured extrema. The first-rise event tests start away from the saddle with analytical bounds, not a truncated Taylor seed.

For the round block the polynomials are in $\xi$, with $q$ in thousandths **before** dividing by 1000. The integer constants in `rows` are correspondingly scaled. `X,Y,U` there are multiplied by $q^2/\sigma^2$ relative to the physical quantities; `J` on a numerator removes the time factor $\tanh(\sigma t)$ from the first derivative, leaving denominator $q^3$. `rho,n` clear $q^4$ and `pr` removes $1-\xi$ from `n`. Thus the positive last subdivision with `ppm` tests the actual radiation inequality after clearing only positive denominators. In `III`, the two central Ricci tests also use the slope argument of §3. The `band` tests certify positivity, not necessarily every rounded lower column on one cell.

For the outward calculation use $K=2,3,4,5$. Evolve $(y,V,w,L,B)$ with derivatives $(yV,(1-V^2-y^2)/2-3yV/K,-yw/K,wyV,2y^3wV)$. At the small starting $y$, $y(1-y)\le s\le y$ gives $1-y^2/3-3y/K\le V^2\le1-y^2/3-3y/K+2y^2/K$ by integrating $(s^2/y)_y$. Also $1-y\le w\le1$, hence the initial integral intervals. Each Taylor step uses outward integers in units $2^{-170}$; combine the monotone map $V\mapsto V-V^2/128$ before interval addition. From any real center $y<\sqrt3,|V|\le1,w\le1$ and the two averages by parts bound $L,B$ by $\sqrt3,2\sqrt3$. On complex time radius $1/16$ the first three moduli stay below $3,2,2$ by continuation: derivative bounds $6,16,3$ respectively (use any strictly smaller radius first). Then $|L'|\le12,|B'|\le216$, all five moduli below 20. Cauchy gives step tail below $100\cdot4^{-41}$. Two crossings cannot hide in a step: $(y-1,V)$ never vanishes, its speed is at most six times its norm by the equations, and consecutive speed zeros are on opposite sides of equilibrium, requiring angle at least $\pi$. Enclose the entire crossing step by allowing every nonconstant term a factor in $[0,1]$. Columns: $K$, zero-based step, lower/upper millionths of $R_*$, lower/upper millionths of **31 times** the vector ratio. Last two rows are separate floating diagnostics with approximate initial data, not bounds. No formal certification is inferred.

```python
from fractions import Fraction as R
from itertools import product
count=0
for eps,h,m,y,j,k,(a,b) in product((-1,1),range(5),range(3),range(3),range(2),range(2),[(0,0),(1,0),(0,1)]):
 x=h*h+m; u=y+2*x; dh=y+m; dx=2*h*y; du=j+4*h*y; ddu=k+4*dh*y+4*h*j
 # normal and slice sectional curvatures
 q=-eps*(dh+h*h); z=-eps*x; r=6*(q+z); rr=(3*q)**2+3*(q+2*z)**2
 box=-6*(ddu+3*h*du)
 def entry(l,t):
  i=2*t-2*box+r*r//2-2*r*l
  e=l*l-2*r*l//3-rr//2+r*r//4
  return l-r//2-eps*(a*R(i,6)+b*e)
 rho=3*(x-b*x*x+a*(y*u-2*h*du)); N=-2*y*(1-2*a*u-2*b*x)+2*a*(ddu-h*du)
 assert entry(3*q,-6*ddu)==eps*rho and entry(q+2*z,-6*h*du)==eps*(rho-N)
 assert dx*(1-2*b*x)+a*(j*u+y*du-2*dh*du-2*h*ddu)+h*N==0
 count+=1
print('mixed and conserved',count)

from fractions import Fraction as F
from math import comb,lcm
class P(tuple):
 def __new__(cls,p):
  if not isinstance(p,(list,tuple)):p=[p]
  p=list(map(F,p)) or [F(0)]
  while len(p)>1 and not p[-1]:p.pop()
  return super().__new__(cls,p)
 def __neg__(p):return P([-a for a in p])
 def __add__(p,b):
  b=P(b);r=list(p)+[0]*max(0,len(b)-len(p))
  for i,z in enumerate(b):r[i]+=z
  return P(r)
 __radd__=__add__
 def __sub__(p,b):return p+(-P(b))
 def __rsub__(p,b):return -p+b
 def __mul__(p,b):
  b=P(b);r=[F(0)]*(len(p)+len(b)-1)
  for i,x in enumerate(p):
   for j,y in enumerate(b):r[i+j]+=x*y
  return P(r)
 __rmul__=__mul__
 def d(p):return P([i*p[i] for i in range(1,len(p))])
 def __call__(p,x):
  a=0
  for z in reversed(p):a=x*a+z
  return a
 def rem(p):
  assert sum(p)==0
  from itertools import accumulate
  return P(list(accumulate(p[:-1])))
def check(p,depth=10,strict=True):
 d=len(p)-1; b=[c/comb(d,i) for i,c in enumerate(p)];den=lcm(*(s.denominator for s in b));b=[int(c*den) for c in b]
 q=[sum(b[i]*comb(k,i) for i in range(k+1)) for k in range(d+1)]
 def rec(q,left):
  if min(q)>=int(strict):return depth-left
  assert left>0 and min(q[0],q[-1])>=int(strict)
  a=[];b=[]
  for j in range(d,-1,-1):
   a.append(q[0]<<j);b.append(q[-1]<<j);q=[x+y for x,y in zip(q,q[1:])]
  return max(rec(a,left-1),rec(b[::-1],left-1))
 return rec(q,depth)
x=P([0,1]); e=1-x
for lo,hi,s in [(F(2,3),F('.867'),F(5,2)),(F('.867'),F('.877'),F('2.31')),(F('.877'),F(1),F(9,4))]:
 k=lo+x*(hi-lo);m=F(13091,5000);t=3*m/4;z=(m+F('1e-6'))*k-(4*s-1-s*s)*(k*(1+t)-t/2)*(1/(3*s));j=s*(2*k-z*(2*k-1))
 det=2*j*k-k*k-j*j*F(1,4)-6*s*k*(m*k-z)*(1-k)
 print('band',max(check(a,4) for a in [z,m*k-z,s*(2-z)-F('0.536'),det]))
III=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102]
for p,A,B,target,bench in [(P(III)*F('1e-6'),'.20431','.47254','2.4798','.00001461'),(P(III)*F('1e-6'),'.20430778','.47253815','2.47975','.000000176')]:
 a,b=F(A),F(B);g=e*p;r=3*(x-b*x*x+a*(g*g-6*x*g-4*x*g*g.d()));w=-r.d()*F(1,3)
 print('III',max(check(y) for y in [p-F('1.749'),-g.d()-F('1.600'),g.d()+F('2.321'),r-g*w-F('1.58'),2*p*w-F(bench),F(target)-6*a*(g+2*x)]))
rows=[(680,[-820,485,-446,289,-129],(10,2631,4799),(14,1813,5092)),(760,[-558,223,-195,109,-57],(14,2229,8527),(20,1517,7070)),(821,[-388,101,-88,38,-24],(20,1759,8111),(28,1238,5996)),(616,[-1080,868,-980,1035,-1008,669,-235],(7,3282,3653),(F('8.5'),2609,3627)),(615,[-1069,817,-890,898,-850,550,-194],(F('8.5'),2674,5570),(10,2212,6018))]
for i,(k,qs,*ends) in enumerate(rows):
 q=P([1000]+qs);a=q-2*e*q.d();q2=q*q;q4=q2*q2;X=x*a*a+e*q4*F(1,k*k);Y=e*(a*q+2*x*(a.d()*q-a*q.d()))-e*q4*F(1,k*k);U=Y+2*X
 def J(p):return 2*e*(p.d()*q-2*p*q.d())
 j=J(U); hdu=x*a*j; ddu=e*j*q+2*x*e*(j.d()*q-3*j*q.d());l=3*(X+Y);w=3*X+Y
 assert sum(v*comb(2*n,n)/4**n for n,v in enumerate(q))<k
 f,c,r,d,t,u,cap,low,fl,xl=map(F,('0.0065 1.20 .77 2.1 .24 .15 5.4 1.8 .04 1.06' if i<3 else '.01 1.30 1.2 2.3 .30 .37 5 2 .09 1.22').split())
 for ratio,h,ppm in ends:
  z=F(h,100000);b=ratio*z;M=Y(0)/q2(0);coupling=q2+2*z*U-2*b*X
  n=-2*Y*coupling-2*z*(ddu-hdu);rho=3*(X*q2-b*X*X-z*(Y*U-2*hdu));pr=n.rem()
  polys=[q-100,1001-q,M*q2-Y,M*q2+Y,coupling-f*q2,c*q2-2*b*X,U,r*q2-6*z*U,l,w,d*q2-b*l,d*q2-b*w,pr-F('1e-6')*q4,rho-F('1.9')*q4,2*rho-n-3*q4,rho-n]
  for test in polys:check(test,3,False)
  check(3000000*k**4*pr-4*ppm*b*e*q4*q4,7)
  point=F('.27');probe=F('.16')
  assert coupling(point)<fl*q2(point) and 2*b*X(point)>xl*q2(point) and b*l(0)>low*q2(0)
  assert z*probe*J(Y)(probe)**2>(t*M*q(probe)**3)**2 and z*abs(J(Y)(0))>u*M*q(0)**3
  assert 12*(b-2*z)*F(1000,k)**2>cap
 print('round',k,'passed')

from math import isqrt
S=1<<170
one=(S,S)
def add(*xs):return tuple(map(sum,zip(*xs)))
def mul(n,x):return (n*x[0],n*x[1]) if n>=0 else (n*x[1],n*x[0])
def div(x,n):return x[0]//n,-(-x[1]//n)
def prod(x,y):
 a,b=x;c,d=y; z=a*c,a*d,b*c,b*d
 return min(z)//S,-(-max(z)//S)
def dot(a,b,i):return add(*(prod(a[j],b[i-j]) for j in range(i+1)))
def hit(k):
 n=40; stride=64; t=S//10**10
 # initial y=t/S, v^2 via integral bounds
 y=t,t; Y=prod(y,y)
 V=add(one,div(mul(-1,Y),3),div(mul(-3,y),k))
 v=isqrt(V[0]*S),isqrt((V[1]+div(mul(2,Y),k)[1])*S)+1
 init=[y,v,(S-t,S),(t-Y[1],t),(0,prod(y,Y)[1])]
 E=100*S//4**(n+1)+1
 def poly(X,partial):
  return add(X[0],(-E,E),*((min(a,0),max(b,0)) if partial else (a,b) for a,b in X[1:]))
 for step in range(2400):
  y,v,w,l,b=([x] for x in init);yy=[];dy=[];dl=[]
  for i in range(n):
   d=(i+1)*stride
   yy.append(dot(y,y,i));dy.append(dot(y,v,i));dl.append(dot(w,dy,i))
   rhs=add(one if not i else (0,0),mul(-1,yy[i]),mul(-1,dot(v,v,i)),div(mul(-6,dy[i]),k))
   b.append(div(mul(2,dot(yy,dl,i)),d));l.append(div(dl[i],d))
   w.append(div(mul(-1,dot(y,w,i)),d*k));v.append(div(rhs,2*d));y.append(div(dy[i],d))
  init=[poly(X,False) for X in (y,v,w,l,b)]
  # combine v with its Euler update before enclosing
  def base(r):return div((2*stride*S*r-r*r,)*2,2*stride*S)
  assert -2*S<v[0][0]<=v[0][1]<2*S
  v0=base(v[0][0])[0],base(v[0][1])[1]
  v1=div(add(one,mul(-1,yy[0]),div(mul(-6,dy[0]),k)),2*stride)
  init[1]=poly([v0,v1]+v[2:],False)
  if init[1][0]<=0:
   assert init[1][1]<0
   a,c=poly(l,True);f,g=poly(b,True);assert a>0
   low,up=10**6*f//c,-(-10**6*g//a)
   print(k,step,low,up,(31+9*k*k)*low-9000000*k*k,(31+9*k*k)*up-9000000*k*k)
   return
 raise ValueError('no turn')
for k in (2,3,4,5):hit(k)

def peak(k,dt):
 # y, v, W, L, B; ninth-order Taylor jet plus lower-order history at a small rate
 y=1e-7; state=(y,1-1.5*y/k,1-y/k,y,2*y**3/3)
 def advance(state,dt):
  jet=[[s] for s in state];y,v,w,l,b=jet; dy=[];dl=[];yy=[]
  for i in range(9):
   def dot(a,b):return sum(a[j]*b[i-j] for j in range(i+1))
   dy.append(dot(y,v));dl.append(dot(w,dy));yy.append(dot(y,y));r=dt/(i+1)
   v.append(r*((int(i==0)-dot(v,v)-yy[i])/2-3*dy[i]/k))
   w.append(-r*dot(y,w)/k);y.append(r*dy[i]);l.append(r*dl[i]);b.append(2*r*dot(yy,dl))
  return [sum(a) for a in jet]
 while state[1]>0:
  prev=state;state=advance(state,dt)
 lo=0;hi=dt
 for _ in range(28):
  t=(lo+hi)/2;state=advance(prev,t)
  if state[1]>0:lo=t
  else:hi=t
 return state[4]/state[3],state[0]
for dt in (.12,.06):
 lo=4;hi=5
 for _ in range(29):
  k=(lo+hi)/2;r,y=peak(k,dt)
  if r<1:lo=k
  else:hi=k
 print('sample',dt,round(k,8),round(y,8))
```

Observed stdout, in block order:

```text
mixed and conserved 1080
band 0
band 0
band 0
III 6
III 10
round 680 passed
round 760 passed
round 821 passed
round 616 passed
round 615 passed
2 1666 533990 533999 -222670 -222067
3 1605 740682 740787 1956384 1968144
4 1588 901970 902117 13844750 13870475
5 1579 1028759 1029093 38362304 38447808
sample 0.12 4.75080652 1.29810873
sample 0.06 4.75080652 1.29810873
```

**Disposition:** no correctness veto on retaining the scoped revision. Keep the release hold in R19v9M3.
