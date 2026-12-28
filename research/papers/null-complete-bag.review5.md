<!-- review: correctness 6b1f88e012c20ae3128ea559bc3e0ce48549ada6974db2e910b7211b28cdb50b -->
# R22 · Correctness review, cycle 3

**Independent agent review · hold submission.** [A07i.4 v3](null-complete-bag.md), SHA-256 `6b1f88e012c20ae3128ea559bc3e0ce48549ada6974db2e910b7211b28cdb50b` (recomputed). Not peer review or a comparator replay.

## Abstract

I found no counterexample to the chart theorem for $\alpha<0$, $r=\beta/(-\alpha)\ge1$. The chart covers $\sigma>-1$, including the cone. The **effective total** has negative integral on every crossing, not every null line. Independently, the field term has negative integral for $0\le\kappa\le r$; the conditional matter sum has positive integral and satisfies NEC for $\kappa\ge0$, despite negative density at the neck. I checked both the shifted Bernstein tests and the **actual switch**, and both signs in the new field-only bound. These are analytical conclusions. The amplitudes $803/75,801r/50$ and relative normal Hessian $10.7369\ldots r$ violate the simultaneous small-and-slow test. No matter realization follows.

**New analytical finding:** the WEC estimate can use the full $1/50000$ ceiling; the residual violates DEC through $r=8.43$ and satisfies it from $8.6$ for every permitted cap. At $r=8.5$ the cap choice can change the DEC verdict. These refinements require independent review before incorporation. The theorem does not need them. Original provenance, independent clean replay and human specialist review remain open.

## 1. Dispositions and scope

| Request | Recheck on this digest |
|---|---|
| R22M1 | Addressed, abstract and §§1–3: proper open image, de Sitter slice radius versus sphere radius, $L^2$ scaling of the entries, existential threshold and derivative conventions. |
| R22M2 | Addressed, §4: time orientation, absolute crossing factor, zero lines and formal affine conversion verified. |
| R22M3 | Addressed as stated, §5.3. Failure through 8 is sound; the earlier sufficiency argument was conditional on possibly shrinking the threshold. See R22v3M1, not a retroactive upgrade. |
| R22M4 | Partial. Final inputs now public; history and independent audit still incomplete. |
| R22P1 | Addressed, abstract and §§4–5.1. Three distinct averages, correct signs and normalization. |
| R22P2 | Addressed conditionally, §§5.1–2. Both directions of retuning and scalar transport check; not a state construction for other spins. |
| R22P3 | Addressed, §5.4. Planck thresholds local only, divergent relative rates and negative coupling minima confirmed. |
| R22P4 | Addressed, §5.3. No positive density floor; canonical on-shell obstruction, not general non-realizability. |
| R22P5 | Addressed, §§1, 4. Not the planar completion. Cauchy time, full completeness and extension tests independently justified outside the root. |
| R22P6 | Addressed, §§1, 3, 6. Precedents, units, notation key and numbered references. Minor reference locator below. |
| R22P7 | Partial as R22M4; this report supplies only the correctness role. |
| R22v2M1 | Addressed, §5.3. Recovered (11)–(13); global shifted NEC passes, including the switched jet. |
| R22v2M2 | Addressed, §§1, 3. Speed, tangents, Bernstein coordinate/degree/index, Taylor index and margin are distinguished. |
| R22v2M3 | Open release conditions as R22M4. Do not transfer a prior review or sibling disposition. |
| R22v2P1 | Addressed by (11); the earlier physics review did not decide NEC. |
| R22v2P2 | Addressed, §§1, 5.4. Arbitrary test vector and the three distinct factors now clear. |

* **R22v3M1 — optional strengthening, §§3, 5.3.** State the cap quantifier explicitly if extending the DEC row. The new interval proof in §§2, 4, 6 below goes beyond the prior reports; above 8 is “not decided here” in v3, not a false claim.
* **R22v3M2 — minor locator, reference [10].** The target starts at PDF p. 2; the defining action and field equations (1)–(2) are on **p. 1** of v2, with (19)–(20) on p. 3. The comparison itself is sound.
* **R22v3M3 — hold, §6.** Require the separate physical assessment of this digest, missing historical evidence, clean replay and human review (§8 below). No automatic sign-off.

Notation follows v3. Primes on profiles mean $d/dz$; the affine derivative is written out. I use the following key throughout.

| Symbol | Meaning |
|---|---|
| $A,r,L,\kappa$ | $-\alpha,\beta/A,\sqrt{A/8},a_q/A$ |
| $G,Q,D,Q_q,\mathcal T,Q_g$ | Einstein tensor, prescribed correction, residual $G-Q$, field prescription, shifted $D+Q_q$, finite term $Q-Q_q$ |
| $X,\eta,\sigma,t,T,W$ | Minkowski point, flat metric, $\eta(X,X)$, chart time, image time, logarithmic factor excluding $L$ |
| $x,\zeta,Z,V,z$ | dimensionless normal distance, log conformal radius, slice radius in $L$ units, $dZ/dx$, independent radius variable |
| $z_0,z_c,w,b,y,l,S,\theta,e,u$ | $3/2,43/2,z-z_0,z_c-z,-\log S,S'/S$, exponential profile, switch, branch parameter and potential (3) |
| $\chi_i,Y,\mathcal R,J_R,K_R$ | $z^iu^{(i)},u-\chi_1/2,L^2R,z^3\mathcal R',z^4\mathcal R''$ |
| $m_x,m_\parallel,h_x,h_\parallel$ | mixed Ricci entries scaled by $L^2$, then mixed scalar Hessian entries scaled by $L^4$ |
| $E,p,N;\Phi_E,\Pi,\Phi_N,\Delta_D$ | $L^2$ times residual density, normal pressure, sum; those three times $z^4$, then $\Phi_E-\Pi$ |
| $\mathcal N_0,\mathcal E_0$ | scaled normal null and density entries for $G-AH^{(1)}/6$ at the same geometry |
| $s,n,a_*,\lambda,k,\ell$ | Minkowski line parameter, tangent, $\eta(X_0,n)$, paper affine parameter, its velocity, formal affine parameter |
| $P,h,C_*$ | rescaled geodesic momentum, constant signed squared speed in $g/L^2$, first integral |
| $v,\mu,M,B,C$ | $\sqrt{1-u}$, layer measure, its mass and two comparison moments as in (9)–(10) |
| $f,F,f_g$ | residual scalar, residual null Ricci multiplier, shifted action derivative |

## 2. Tensor, cutoff and sign audit

The hyperboloid $X=\exp(\zeta)$ times a unit spacelike point has unit positive slice curvature. With $dx=Z\,d\zeta$, the mixed connections are $\Gamma^x_{ij}=-Vg_{ij}/(L^2Z)$ and $\Gamma^i_{xj}=V\delta^i_j/Z$. The two sectional curvatures in $L$ units are $-Z_{xx}/Z=u'/(2z)$ and $(1-V^2)/Z^2=u/z^2$. Counting one normal and **three** slice directions gives
$$
z^2m_x=3\chi_1/2,\quad z^2m_\parallel=2u+\chi_1/2,\quad z^2\mathcal R=6u+3\chi_1,
$$
$$
J_R=3\chi_2+3\chi_1-12u,\quad K_R=3\chi_3-18\chi_1+36u,\qquad
z^4(h_x,h_\parallel)=((1-u)K_R-\chi_1J_R/2,(1-u)J_R).
$$
There is no extra minus sign in a mixed slice trace. In (1), $z^4L^4(H^{(3)})^x{}_x=3u^2$. The normal component with coefficients $(-8,8r)$ and the normal-minus-slice difference give
$$
\Pi=-3uz^2+8(1-u)J_R+24(r-1)u^2+6\chi_1^2,
$$
$$
\Phi_N=(\chi_1-2u)(z^2+8z^2\mathcal R/3-16ru)
-\tfrac83[(1-u)(K_R-J_R)-\chi_1J_R/2],\qquad \Phi_E=\Phi_N-\Pi .
$$
Using $z\chi_i'=i\chi_i+\chi_{i+1}$ gives $3\Phi_N=4\Pi-z\Pi'$. Thus $dp/dx=-3VN/Z$ even at $V=0$, with no division by $V$. On the cap $W_\sigma=-1/(1+\sigma)$ gives $\mathrm{Ric}=3\epsilon g/L^2$ directly and $D=-3\epsilon(1-8r\epsilon)g/L^2$, also inside and on the cone. Conservation there is immediate. The pure quadratic profile has $Y=\Phi_N=0$ and $\Phi_E=3ez^4(1-8er)$; **its $r$ slope is negative for $e>0$**. Only after subtracting it do the linear and quadratic slopes in $S$ become $(16ez^2(2-zl),16(2-zl))$ for $\Phi_N$ and $(-16ez^2(1+zl),8(1-2zl))$ for $\Phi_E$.

At the match $\epsilon z_c^2<1$ permits the descending quadratic overlap. Before the turn, $u<1$ above $z_0$ up to $z_c$ by $S<1$ below 2 and $S\le\exp(-1)$, $ez_c^2<1/100$ thereafter. At $z_0$, $u=1$, $u'=-801/400$ gives a finite inverse-square-root integral and positive $V_\zeta$; the potentials agree in a neighborhood. Flat cutoff jets and $V=1$ on the outgoing tail give exact constant $W$ without a surface source. The neck is a local slice-radius minimum $3L/2$, not a global minimum through the cap and not the sphere radius except at $\tau=0$.

**Off the switch.** In §6 I differentiate $S$ formally in a Laurent ring, substitute the mixed entries directly, check the pressure identity and both coefficients in (12), and independently recover (13). Differentiating $P_i(b)$ requires $dz/db=-1$; omitting this would not pass. The Taylor enclosures in §3 have the correct orientation, including $T_4(3)>16$. After denominator clearance, strict Bernstein positivity reproduces all sixteen WEC and all eight shifted degree/count tests. Closing $b=0$ is legitimate only for the cleared polynomials; at the cutoff use the quadratic directly. In particular $\mathcal N_0[S]>4z^5S$ on $[2,3]$. V3's compactness argument for residual WEC is valid even without the extra calculation below.

**Actual switch, two checks.** In (13) the final two differentiated terms combine with their $u$ terms to give $8(1-u)(\chi_2-\chi_3)$. For $0<t_s=z-2\le1/2$ the derivative of the log odds is $p_s=t_s^{-2}+(1-t_s)^{-2}$, with $-2t_s^{-3}\le p_s'\le0$ and $p_s''=6(t_s^{-4}+(1-t_s)^{-4})$. Differentiating $\theta'=\theta(1-\theta)p_s$ gives the three expressions in v3. The mixed term in the third derivative is nonpositive, while $1-6\theta(1-\theta)\in[-1/2,1]$; the two-sided maximum is justified. On the first cell maximize $\exp(-1/t_s)t_s^{-i}$ at $1/t_s=i$ for $i=4,5,6$; on the other four, bound the decreasing factors at the left and the increasing logistic variance at the right. The exact ceilings of the resulting third-derivative bounds are $836,777,750,677,515$ (first cell uses the rounded-up moments). Reflection gives the other half.

With $(4,32,850)$, the four product-rule losses divided by $ez^5$ are bounded by $(1/8,5/4,81/4,952)$; e.g. the third radial jet adds $ez^3(6\theta'+6z\theta''+z^2\theta''')$. The factors $z^i\exp(-2w)$ decrease here for $0\le i\le3$, $|l|<2.01$, $b\ge18.5$. Adding the losses gives magnitudes below $(0.4,2,8,32)$ along the interpolation. Absolute partials in (13) are bounded by $(700,180,16,8)$; use $8(1-u)$ rather than summing its two absolute terms. The resulting normalized loss $0.16505<4/22$ is covered since $S>1/22$. This proves the claimed switched NEC estimate. **Independently**, the interval calculation in §6 encloses the actual derivatives, not just baseline margins. It proves simultaneously on the entire switch for $0\le e\le1/50000$
$$
\mathcal N_0>0,\qquad \Phi_E|_{r=1}>0,\qquad u+\chi_1<0,\qquad \Delta_D|_{r=43/5}>0 .
$$
Consequently $Y>0$, $u-2\chi_1>0$ and both WEC slopes $32uY,8u(u-2\chi_1)$ are positive. Since $\Phi_N=\mathcal N_0+32ruY$, this certifies WEC up to the full ceiling, with $er\le1/8$ as always on the tail. It does **not** change the existential statement or identify an extracted Lean parameter.

## 3. Geometry and crossing moments

The image is open, not all Minkowski space or a proper map into it. The positive $dt$ coefficient and spatial norm below one in $dT$ make $dt$ timelike with the same orientation. Absolute continuity on compact segments survives this smooth change. Integrating $dT>|d\mathbf x|$ almost everywhere between endpoints rules out any timelike shortcut, even in the ambient flat geometry. There is no angular identification or antipodal cut. For every nonzero null initial datum choose $n$ to be $L\exp(2W_0)$ times the image velocity. Then $X=X_0+sn$, $\sigma=\sigma_0+2a_*s$, $d\lambda=L\exp(2W)ds$. At $a_*=0$ the entire line has constant conformal factor, zero contractions and infinite length in each affine direction. Otherwise the finite coordinate endpoint has divergent cost $\int (1+\sigma)^{-2}|d\sigma|$; the flat end costs infinity. A cut at zero would instead lose regular continuation at finite cost with cap WEC intact.

The boundary functions $T\pm\sqrt{1+|\mathbf x|^2}$ increase on future causal curves, so diamonds equal the compact ambient diamonds; strong causality is inherited. If $T$ grows without bound, the speed bound implies $\tanh t\to1$. Finite limiting $T$ gives a spatial limit, and bounded future $t$ and monotonicity exclude the respective two boundary sheets. Time reversal gives the past statement: Cauchy time, analytically. For arbitrary geodesics $P=\exp(2W)\dot X$, $h=\eta(P,\dot X)$ give $\dot P=2hW_\sigma X$. Thus $C_*=\eta(P,X)^2-h\sigma\exp(2W)$ is constant, and $\dot\sigma^2=4\exp(-4W)(C_*+h\sigma\exp(2W))$. Bounds $O(1+\sigma)$ and $O(1+\sqrt{\sigma})$ on absolute radial speed at the two ends exclude finite escape, even without monotonicity. On a compact invariant range, coefficients of the linear $(X,P)$ system are bounded, preventing boost escape by Grönwall. Smooth continuation proves **spacetime** completeness for all types. A first finite exit along a geodesic in a convex normal neighborhood contradicts intrinsic completeness and uniqueness in a connected same-dimensional $C^2$ extension. Timelike completeness **and** global hyperbolicity supply the extra hypotheses for [8] and $C^0$-inextendibility. None is inferred just from one complete line.

The conformal Ricci projection $-8a_*^2(W_{\sigma\sigma}-W_\sigma^2)=-2a_*^2Y/\sigma^2$ on layers vanishes off them. With $|ds|=\sigma|d\zeta|/|a_*|$, general crossings give $|a_*|$ times (6). The displayed $a_*=1$ witness runs to decreasing $T$; reversal does not change the sign. The compact affine support gives absolute integrability. With $W_{\rm Lean}=W+\log L$, the same $n$ gives $d\ell=L\,d\lambda$ and the formal integral is divided by $L$.

**Three averages.** The endpoint derivative of $R$ vanishes on both constant-curvature ends. Therefore $\int H^{(1)}_{kk}=-2\int RG_{kk}$ with affine measure, and the mixed eigenvalue difference of $H^{(3)}$ gives $H^{(3)}_{kk}=-2uG_{kk}/(L^2z^2)$. No division by a null contraction is needed at zeros. With the positive branch measure $d\mu=Y\,dz/(z^3v)$ (absolute Jacobian even on descent), the integrals of $G,\mathcal T,Q_q$ are respectively $2|a_*|/L$ times the branch sums of
$$
-M,\qquad (1+\kappa)B-M,\qquad \kappa B-rC.
$$
For $M$ the exact differential $d(v/z^2)$ leaves the upper boundary term. Concavity gives $v^2\ge3w/2$ on the first quarter, then $v>3/5$. For $B$, keep the nonnegative curvature contribution just on that quarter, insert $1/v\ge2/(3\sqrt w)$ **before** the possibly negative linear product bound $1-31w/5$. Its weighted integral is $29/60$. On the switch, $z\,d\mu/dz\le4.15/2.4<2$ and $\int\theta' dz=1$, so $8e(4U_M+2)$ covers the subtraction. I get $M<0.758526$, $B>0.847845$ and $B/M>1.11775$.

**Field only, (10).** Subtracting the moments gives $(C-B)/8=\int(4u+zu')Y\,dz/(z^5v)$. Put $d_S=-l$. On the first quarter $4-zd_S>12/25$, $Y\ge5S/2$, and $S^2(z_0/z)^5\ge1-(21/5+10/3)w$ by convexity and the product deficit bound. Apply the reciprocal speed estimate first. This contributes more than $0.0392135$. Through $w=9/20$ the rest is nonnegative. Beyond it the step **raises** $4u+zu'$ by $ez^2(6\theta+z\theta')$ and **lowers** $Y$ by $ez^3\theta'/2$ without making it negative. Hence the negative part of the numerator is bounded by $z^2(d_SS)^2/2$. Maximizing $b^{-2}\exp(-1/b)$ yields $4\exp(-2)$; multiplying $2+4\exp(-2)$ by $20/19$ still gives less than $11/4$. Thus $d_SS\le(11/4)\exp(-2w)$, and $T_6(9/5)>6$ bounds the negative part of the integral by less than $0.0354136$. Using the unrounded enclosures, **$C-B>0.0304$ per branch**. No quadrature or choice of threshold enters this proof. Hence the field-only sign is strictly negative for $0\le\kappa\le r$; shifted positivity needs only $\kappa\ge0$. By subtraction $D$ integrates positively and $Q$ negatively. All these null averages vanish for $a_*=0$.

## 4. Pointwise counterexamples and DEC refinement

| Global tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ | no | no | no | no |
| $Q$ | no | no | no | no |
| $D$ | yes | yes | no through 8.43; yes from 8.6; see below | no |
| $Q_q$, $0\le\kappa\le r$ | no | no | no | no |
| $\mathcal T$, $\kappa\ge0$ | yes | no | no | no |
| $Q_g=(A+a_q)H^{(1)}/6$, $\kappa\ge0$ | no | no | no | no |

The neck crossing has $Q_{kk}\le G_{kk}<0$; each of WEC, DEC and SEC implies NEC by continuity. At the turn $\chi_1=-2403/800$, $\chi_2=(9/4)((801/400)^2-1/4000)$ give $\mathcal N_0=598141853/128000000$ and $\mathcal E_0=-2395148947/128000000$. The scaled $G$ density is $-14427/3200$. Thus $\mathcal T=(1+\kappa)\mathcal T_0-\kappa G$ gives precisely (11), excluding WEC and DEC, while cap $\mathcal T=G=-3\epsilon g/L^2$ excludes SEC. Setting the polynomial parameter to zero to compute $\mathcal T_0$ does **not** change the metric, cap choice or actual ratio. Since all null tests are the normal-minus-slice test times a nonnegative squared normal component, §2 gives shifted NEC, and $Q_g=G-\mathcal T$ violates it. The scaled field null test at the turn is $(2039221853/128000000)\kappa-32rY<0$, since the coefficient is below 17 and $Y>5/2$. A negative average would also suffice.

For $D$, principal pressures $(p,-E,-E)$ reduce the remaining dominant and strong inequalities to $\Delta_D\ge0$ and $\Delta_D\le0$ respectively. The shared outgoing leading term $8z^3S/b^6$ gives $N/E\to1$, violating SEC. Exterior zero forbids a positive density floor. The neck excess $-\Delta_D$ at one is $1284759747/128000000$ with slope $-8015/250$; equality there is not a transition criterion. The outgoing jet at $z=9/4$ gives $\Delta_D/S=(-366394842998257+1489277851638032S)/6669516162848$ at 8; even $S<16/67$ suffices. The positive slope there propagates failure down to 1.

**R22v3M1.** For a stronger test use
$$
\Delta_D=-(48+16r)u^2-(24+16r)u\chi_1-(1-u)(40\chi_2+8\chi_3)
+(4z^2+64)u+\chi_1(z^2+8+4\chi_2).
$$
Its slope is $-16u(u+\chi_1)$. Off the switch, §6 certifies the **subtracted** $\Delta_D$ at $r=17/2$ for $z_0\le z\le2$ with $e=0$ and $3\le z<z_c$ by affinity between the two allowed $e$ endpoints. Indeed the pure term is $6ez^4(1-8er)$, and the remaining slope is $-16[(1+zl)S^2+(4+zl)ez^2S]\ge0$ there. The cap and flat side satisfy DEC separately. On $[2,3]$ the interval tests prove $u+\chi_1<0$ and positive $\Delta_D$ at $r=43/5$ for every $0\le e\le1/50000$, and at $17/2$ for every $0\le e\le10^{-6}$. This proves the two sufficient regimes for larger $r$, subject to the original cap constraint. Conversely:

* Outgoing $z=89/40$, $r=843/100$, $e=0$ gives $-0.016839<\Delta_D<-0.016838$. Every permitted cap therefore fails DEC through 8.43.
* Incoming $z=11/5$, $r=171/20$, $e=1/50000$ gives $-0.057442<\Delta_D<-0.057441$. This cap also fails at $r=17/2$ by the slope. The ceiling is admissible by the **new WEC calculation**, not by compactness alone. By contrast $\epsilon_0=10^{-6}$ gives global DEC at the same ratio. In both cases the minimum with $1/(8r)$ leaves the selected ceiling unchanged.

So an unqualified ratio-only transition for *all* allowed cap choices would be wrong. I do not classify every pair in $(8.43,8.6)$ or claim a sharp threshold. The earlier $r\ge9$ existence result remains distinct from v3's claims and from this stronger sufficient bound. These are rational interval results, not samples. A preliminary floating exploration had an extra $z$ in the switch's third-jet increment; I discarded it. The corrected differentiated-pressure values $-0.0168388507\ldots,-0.0574410679\ldots$ lie inside the two independent enclosures.

**Residual, not a source.** Vanishing slice-null sums of squares force each of finitely many smooth positive canonical scalars to be constant along the connected slices, since the slice null vectors span their tangent spaces. Zero flat-side stress then forces zero normal derivatives. On shell the smooth potential has critical data there; the regular normal ODE has the unique constant continuation through the join. This conflicts with nonzero adjacent residual, not with the possibility of other sources.

## 5. Units, prescriptions and regime

With $\hbar=c=1$, $\ell_P^2=G_{\rm N}$, divide every curvature-unit stress by $8\pi G_{\rm N}$ for physical stress. Traces are $-6\Box R$ and $E_4/2$ in conformal flatness, so $\mathrm{tr}\,Q=\alpha\Box R-\beta E_4/2$. The [1] scalar/Dirac/vector counts $(n_0,n_D,n_1)$ have weights $(1,6,12)$ for $a_q$ and $(1,11,62)$ for $\beta$ in units $\ell_P^2/(360\pi)$. The **half** in $\alpha_0R^2/2$ gives $+8\pi\ell_P^2\alpha_0H^{(1)}$ on the stress side, i.e. $\alpha=a_q-48\pi\ell_P^2\alpha_0$. Going to $-18$ per vector lowers $a_q$ by $n_1\ell_P^2/(12\pi)$; emulate by adding $n_1/(576\pi^2)$ to $\alpha_0$, retune at fixed $\alpha$ by subtracting it. This is a prescription, not a derivation of continuous geometry coefficients from an arbitrary integer spectrum.

For scalars alone with $\alpha_0=0$ one has $\alpha=\beta>0$, outside the wedge. With $\alpha_0=n_0(1+1/r)/(17280\pi^2)$, $L^2/\ell_P^2=n_0/(2880\pi r)$; the strict scalar and normal eigenvalue Planck tests require respectively $n_0>19272\pi r/5$ and $n_0>28836\pi r/5$. At $31/9$ the joint minimum is 62408. In the $-18$ scheme, pure vectors with no counterterm instead give $A=n_1\ell_P^2/(20\pi)$, $r=31/9$, $L^2/\ell_P^2=n_1/(160\pi)$ and $n_1>1602\pi/5$, hence at least 1007. Then $\kappa=-1$: $Q_g=0$ passes all four tests trivially, $Q_q=Q$ and $\mathcal T=G$ fail all four and both have negative crossing integrals. With $+12$ and no counterterm $\alpha>0$. These are local tests, not uniform sub-Planckian control.

For the isotropic-plus-rank-one Schouten form, the residual null multiplier is $F=f-4\beta\nu$ with $f=1-\alpha R/3$, $\nu=u/(2L^2z^2)$ in the layers. For $S$ alone the derivative test is positive: $4z^2-3z-4>0$ for $z\ge3/2$ when $b\ge1$, and $d_S^2-2/b^3>d_S$ with $z>20$ otherwise. The step adds $32e\theta+8ez\theta'\ge0$ to $f$; $(u/z^2)'=-2Y/z^3\le0$. The cap has $f=1+32\epsilon$, $F=f-16r\epsilon\ge-1+32\epsilon$. Thus the minima of $f,F$ are $-578/225,-578/225-64r/9$; the action derivative $f_g=1+(A+a_q)R/3$ has minimum $1-(803/225)(1+\kappa)$ for $\kappa\ge0$. None supplies a positive floor, much less $1/2$. These factors are not propagators.

The turn gives $\mathcal R=-803/600$, $m_x=-801/400$ and $h_x=114956761/64000000$. Both $|\alpha R|=803/75$ and $|\beta R^x{}_x|=801r/50$ exceed $9/11$; the adapted unit normal Hessian ratio at scale $\max(A,\beta)$ is $344870283r/32120000$, exceeding $0.1$ and $10^{-2}$ already at a nonzero scalar value. The variation length is $0.30518\ldots\sqrt A$. At the outgoing join $\mathcal R\sim-3S/(zb^2)$, $V\to1$; the relative first and second normal derivatives in $L$ units grow as $b^{-2},b^{-4}$ before the zero despite smooth absolute decay. Neither more species nor the large cap radius cures the simultaneous coefficient-scale failure. This is an exact fourth-order example, not a controlled branch as $A\to0$ at fixed ratio, a stability result or a disproof of [3].

## 6. Independent runnable calculation

I ran the following self-contained blocks in isolated Bun JS eval: `Function(laurent)()` and `Function(intervalBody)()`, each string the corresponding block exactly. Equivalently concatenate just the two blocks as `check.cjs` and run `node check.cjs` (portable command, not an additional run). No imports, input files, proof jobs or manuscript code. The integer calculations below are analytical checks, not formal certificates.

**A. Differential algebra and Bernstein test.** Keys encode $100\deg_S+\deg_b$, with Laurent exponents in $b$ of magnitude below 50 throughout (jets through order three, at most quadratic in $S$, Taylor denominators through order five). Use $d/dz=-\partial_b+(-2-b^{-2})S\partial_S$. The two mixed Ricci entries in code `x,y` include $z^2$, Hessians `H,I` include $z^4$. `eq` compares rational coefficients. In `test`, endpoint codes $j>0,-j$ mean $T_j(-y),1/T_j(y)$ except $16$ denotes $1/16$; zero denotes zero. After clearing denominators, homogenize each polynomial of actual degree $n_B$ by multiplying its value at $(\mathrm{lo}+\mathrm{hi}\,t_B)/(2+2t_B)$ by $(2+2t_B)^{n_B}$. Dividing coefficients by binomials gives the Bernstein vector up to a common positive factor. De Casteljau half subdivision requires strictly positive coefficients. No grid test.

```js
{
// Laurent dictionary: (100*power of formal S + power of b) -> rational.
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
function Q(x,y=1){x=BigInt(x);y=BigInt(y);const g=gcd(x,y)*(y<0n?-1n:1n);return [x/g,y/g]}
const qadd=([a,b],[c,d])=>Q(a*d+b*c,b*d),qmul=([a,b],[c,d])=>Q(a*c,b*d);
const term=(x,y=1,i=0)=>({[i]:Q(x,y)}),poly=a=>typeof a==='object'?a:term(a);
function put(p,k,c){const v=qadd(p[k]||Q(0),c);if(v[0])p[k]=v;else delete p[k]}
function add(...ps){const r={};for(const p of ps.map(poly))for(const k in p)put(r,k,p[k]);return r}
function mul(...ps){return ps.map(poly).reduce((p,q)=>{const r={};for(const i in p)for(const j in q)put(r,+i + +j,qmul(p[i],q[j]));return r},term(1))}
const pow=(a,n)=>mul(...Array(n).fill(a)),b=i=>term(1,1,i),z=add(term(43,2),mul(-1,b(1))),s=b(100);
// total z-derivative using db/dz=-1 and S'/S=-2-b^-2
function dz(p){const t={};for(const i in p){const j=Math.round(i/100);for(const [k,c] of [[-1,100*j-i],[0,-2*j],[-2,-j]])put(t,+i+k,qmul(Q(c),p[i]))}return t}
function eq(a,c){if(Object.keys(add(a,mul(-1,c))).length)throw Error('identity')}
const z2=pow(z,2),z4=pow(z,4),D=p=>mul(z,dz(p)),third=term(1,3);
function tensor(e,r){
 const h=mul(e,z2),u=add(s,h),i=D(u),j=mul(z2,dz(dz(u))),k=mul(z,z2,dz(dz(dz(u)))),v=add(1,mul(-1,u));
 const x=mul(term(3,2),i),y=add(mul(2,u),mul(term(1,2),i)),t=add(x,mul(3,y));
 const R=add(D(t),mul(-2,t)),H=add(mul(v,add(D(R),mul(-3,R))),mul(term(-1,2),i,R)),I=mul(v,R);
 function entry(m,w){return add(mul(z2,add(m,mul(term(-1,2),t))),
  mul(term(-4,3),add(mul(2,w),mul(-2,H),mul(-6,I),mul(term(1,2),t,t),mul(-2,m,t))),
  mul(r,add(mul(8,m,m),mul(term(-16,3),m,t),mul(2,t,t),mul(-4,x,x),mul(-12,y,y))))}
 const P=entry(x,H),E=mul(-1,entry(y,I)),N=add(P,E),delta=add(E,mul(-1,P));
 eq(N,mul(third,add(mul(4,P),mul(-1,D(P)))));
 eq(N,add(mul(96,u,u),mul(-72,u,i),mul(-8,u,j),mul(8,u,k),mul(-2,z2,u),mul(-128,u),mul(12,i,i),mul(4,i,j),mul(z2,i),mul(56,i),mul(8,j),mul(-8,k),mul(r,u,add(mul(32,u),mul(-16,i)))));
 const L=add(-1,mul(-2,b(2))),B=add(mul(3,z2,add(pow(L,2),mul(-2,b(1)))),mul(3,z,L,b(2)),mul(-12,b(4)));
 const p1=add(mul(-3,z2,b(4)),mul(8,add(1,mul(-1,h)),B),mul(-48,h,b(4)),mul(24,h,z,L,b(2)));
 const p2=add(mul(-8,B),mul(-24,b(4)),mul(6,z2,L,L));
 eq(mul(b(4),add(P,mul(-24,r,u,u))),add(mul(-3,e,z4,b(4)),mul(p1,s),mul(p2,s,s)));
 for(const [a,p] of [[1,p1],[2,p2]]){const U=mul(third,add(mul(p,add(mul(4,b(2)),mul(-4,z,b(1)),mul(-a,z,L))),mul(-1,b(2),D(p))));
  eq(U,coeff(mul(b(6),add(N,mul(-1,r,u,add(mul(32,u),mul(-16,i))))),a))}
 eq(coeff(N,0),0);eq(coeff(E,0),mul(3,e,z4,add(1,mul(-8,e,r))));
 return [N,E,delta,H,t,x]
}
function coeff(p,j){return Object.fromEntries(Object.entries(p).filter(([k])=>Math.round(k/100)===j).map(([k,v])=>[k-j*100,v]))}
const y=mul(add(20,mul(-1,b(1))),add(2,term(1,20,-1)));
function test(p,h,m,lo,hi){let l=0,d=1;
 if(h===16){l=1;d=16}else if(h){let t=term(1);for(let j=Math.abs(h);j>0;--j)t=add(1,mul(t,y,term(h<0?1:-1,j)));
 if(h<0){l=b(-h);d=mul(l,t)}else{d=b(h);l=mul(d,t)}}
 const f=mul(b(6),add(mul(d,add(coeff(p,1),mul(-1,m))),mul(l,coeff(p,2))));
 const n=Math.max(...Object.keys(f));if(Math.min(...Object.keys(f))<0)throw Error('pole');
 // homogeneous polynomial; lo,hi denote twice b. Then de Casteljau at 1/2.
 let g={};const choose=[1n];for(let j=0;j<=n;j++){
  if(j)choose[j]=choose[j-1]*BigInt(n+1-j)/BigInt(j);
  if(f[j])g=add(g,mul({0:f[j]},pow(add(lo,mul(hi,b(1))),j),pow(add(2,mul(2,b(1))),n-j)))}
 const c=choose.map((q,j)=>qmul(g[j]||Q(0),Q(1,q)));
 function rec(row,depth){if(row.every(([v])=>v>0n))return [1,depth];if(depth>12)throw Error('sign');let a=[],d=[];
  while(row.length){a.push(row[0]);d.unshift(row.at(-1));row=row.slice(1).map((v,j)=>qmul(Q(1,2),qadd(v,row[j])))}
  const x=rec(a,depth+1),y=rec(d,depth+1);return [x[0]+y[0],Math.max(x[1],y[1])]}
 return [n,...rec(c,0)].join(':')
}
const E=term(1,50000),rD=term(17,2),base=tensor(0,0);
for(const [lo,hi,h,e] of [[39,40,[3,-4],0],[37,39,[0,-2],0],[0,37,[0,16],0],[0,37,[0,16],E]]){
 const a=tensor(e,1),n=tensor(e,0)[0],d=tensor(e,rD)[2],mid=lo===37;
 const run=(p,m,c=h)=>c.map(t=>test(p,t,m,lo,hi));
 console.log([...run(a[0],+mid),...run(a[1],+mid),...run(n,mid?mul(4,pow(z,5)):0),...(mid?[]:run(d,0,lo?[5,-2]:[0,-2]))].join(' '))}
function at(p){let v=Q(0);for(const k in p){const j=k-100*Math.round(k/100);v=qadd(v,qmul(p[k],j<0?Q(1,20n**BigInt(-j)):Q(20n**BigInt(j))))}return v.join('/')}
console.log([...base.slice(0,2),mul(base[3],term(16,81)),mul(base[4],term(4,9)),mul(base[5],term(4,9))].map(at).join(' '))
}
```

Observed, order as in v3's rows, columns WEC four then shifted two then extra DEC two (omitted on the switch): degree:leaves:maximum depth. Final line $\mathcal N_0,\mathcal E_0,h_x,\mathcal R,m_x$ at the neck.

```text
15:1:0 17:1:0 15:2:1 17:2:1 15:2:1 17:2:1 19:1:0 13:1:0
9:1:0 13:1:0 9:1:0 13:1:0 11:1:0 15:1:0
9:7:6 9:7:6 9:7:6 9:9:8 9:7:6 9:7:6 9:7:6 13:7:6
11:7:6 11:7:6 11:7:6 11:9:8 11:7:6 11:7:6 11:7:6 15:7:6
598141853/128000000 -2395148947/128000000 114956761/64000000 -803/600 -801/400
```

**B. Independent switch enclosure, printed derivative bounds and moments.** Integer endpoints in $10^{-12}$ units round **outward**. For $0\le x_E\le16$, $\exp(x_E/16)$ lies between $T_{16}(x_E/16)$ and that polynomial plus $10^{-12}$ (Taylor remainder $\le3/17!$); power 16 and reciprocal enclose $\exp(-x_E)$. On $0<t_s\le1/16$, both $\theta$ and $\theta(1-\theta)$ are at most $\exp(16/15-1/t_s)$; multiplying by $t_s^{-i}$ for $i\le6$ preserves the maximum at $1/16$. Use the triangle bounds $2t_s^{-2},2t_s^{-3},6(2t_s^{-4})$ on the log-odds derivatives and continuity at zero. Reflect the other end. On interior cells enclose the logistic and its exact derivatives directly. Bisect in $t_s$ only, with the **entire** indicated $e$ interval; every child covers its endpoints. `N` is the shifted baseline at the actual jet, `P` the $r=1$ residual pressure, `E` its density, all scaled. The last checks separately recompute v3's coarser five-cell argument and (9)–(10).

```js
{
// interval endpoints = integer multiples of 10^-12. Input floors/ceilings are exact.
const unit=10n**12n, floor=(a,b)=>a<0n?(a-b+1n)/b:a/b;
function R(a,b=1){const t=BigInt(a)*unit;return [floor(t,BigInt(b)),-floor(-t,BigInt(b))]}
const box=x=>Array.isArray(x)?x:R(x),ng=x=>[-box(x)[1],-box(x)[0]],pos=x=>x[0]>0n,
 plus=(...xs)=>xs.map(box).reduce(([a,b],[c,d])=>[a+c,b+d]),minus=(a,b)=>plus(a,ng(b));
const times=(...xs)=>xs.map(box).reduce(([a,b],[c,d])=>{const v=[a*c,a*d,b*c,b*d];
 return [floor(v.reduce((p,q)=>p<q?p:q),unit),-floor(-v.reduce((p,q)=>p>q?p:q),unit)]});
function inv(x){const [a,b]=box(x);if(a<=0n)throw Error('denominator');return [unit**2n/b,(unit**2n+a-1n)/a]}
const pow=(x,j)=>j?times(x,pow(x,j-1)):R(1),lt=(x,y)=>pos(minus(y,x)),ok=x=>{if(!x)throw Error('inequality')};
function T(x,m){let a=R(1);for(let j=m;j>0;j--)a=plus(1,times(a,x,R(1,j)));return a}
function negExp(x){ok(x[0]>=0n&&x[1]<=16n*unit);return inv(pow(plus(T(times(x,R(1,16)),16),[0n,1n]),16))}
const segment=(a,b)=>[box(a)[0],box(b)[1]],sym=a=>[-a[1],a[1]],Z=R(3,2),ec=R(1,50000),small=R(1,1000000);
function theta(t){
 if(t[0]>=unit/2n){const [h,i,j,k]=left(minus(1,t));return [minus(1,h),i,ng(j),k]}
 return left(t)
}
function left(t){
 if(t[1]<=unit/16n){const a=negExp(R(224,15)),M=j=>times(a,16**j);
  return [segment(0,a),segment(0,times(2,M(2))),sym(plus(times(2,M(3)),times(4,M(4)))),sym(plus(times(12,M(4)),times(12,M(5)),times(8,M(6))))]}
 ok(t[0]>=unit/16n&&t[1]<=unit/2n);
 const v=inv(t),w=inv(minus(1,t)),x=negExp(minus(v,w)),h=times(x,inv(plus(1,x))),g=times(h,minus(1,h)),a=minus(1,times(2,h)),
  p=plus(pow(v,2),pow(w,2)),q=times(2,minus(pow(w,3),pow(v,3))),d=times(6,plus(pow(v,4),pow(w,4)));
 return [h,times(g,p),times(g,plus(q,times(a,p,p))),times(g,plus(d,times(3,a,p,q),times(minus(1,times(6,g)),pow(p,3))))]
}
function jet(t,e){const z=plus(2,t),b=inv(minus(R(43,2),z)),l=minus(-2,pow(b,2)),S=negExp(plus(1,times(2,t),b,R(-1,20))),
 [h,h1,h2,h3]=theta(t),a=times(e,z,z),u=plus(S,times(a,h)),i=plus(times(z,l,S),times(a,plus(times(2,h),times(z,h1)))),
 j=plus(times(z,z,S,minus(pow(l,2),times(2,pow(b,3)))),times(a,plus(times(2,h),times(4,z,h1),times(z,z,h2)))),
 k=plus(times(z,z,z,S,plus(pow(l,3),times(-6,l,pow(b,3)),times(-6,pow(b,4)))),times(a,z,plus(times(6,h1),times(6,z,h2),times(z,z,h3)))),
 r=times(z,z),m=minus(1,u),P=plus(times(-3,u,r),times(8,m,plus(times(3,j),times(3,i),times(-12,u))),times(6,i,i)),
 N=plus(times(96,u,u),times(-72,u,i),times(8,m,minus(j,k)),times(-2,u,plus(r,64)),times(12,i,i),times(4,i,j),times(plus(r,56),i)),
 E=minus(plus(N,times(16,u,minus(times(2,u),i))),P),
 delta=rho=>plus(times(-1,plus(48,times(16,rho)),u,u),times(-1,plus(24,times(16,rho)),u,i),times(m,plus(times(-40,j),times(-8,k))),times(u,plus(times(4,r),64)),times(i,plus(r,8,times(4,j))));
 return {slope:ng(plus(u,i)),N,E,delta}
}
function run(e,r){let count=0,depth=0;
 function cell(a,b,d){const x=jet([a,b],segment(0,e));if([x.N,x.E,x.slope,x.delta(r)].every(pos)){count++;depth=Math.max(depth,d);return}
  if(d>20)throw Error([a,b,x.N,x.E,x.slope,x.delta(r)].join(' '));const c=(a+b)/2n;cell(a,c,d+1);cell(c,b,d+1)}
 for(let i=0n;i<16n;i++)cell(i*unit/16n,(i+1n)*unit/16n,4);console.log(count,depth)}
run(ec,R(43,5));run(small,R(17,2));
for(const [t,e,r] of [[R(9,40),0,R(843,100)],[R(1,5),ec,R(171,20)]]){const d=jet(t,e).delta(r);ok(lt(d,0));console.log(d.join(' '))}
const max=(...xs)=>xs.reduce(([a,b],[c,d])=>[a>c?a:c,b>d?b:d]),out=xs=>console.log(xs.map(q=>q.join(':')).join(' '));
for(const [i,n] of [[4,18],[5,80],[6,440]])ok(lt(times(i**i,inv(T(minus(i,R(4,3)),12))),n));
const c=R(10,9),leftBounds=[times(c,18,R(1,16)),max(R(9),times(c,c,18)),max(plus(times(R(164,27),18),times(pow(c,3),440)),plus(times(6,c,80),times(pow(c,3),220)))];
function bounds(t,b){const v=inv(t),w=inv(minus(1,t)),p=plus(pow(v,2),pow(w,2)),q=times(2,pow(v,3)),d=times(6,plus(pow(v,4),pow(w,4))),
 h=T(minus(inv(b),inv(minus(1,b))),12),g=times(h,inv(pow(plus(1,h),2)));
 return [times(g,p),times(g,max(q,pow(p,2))),times(g,max(plus(d,pow(p,3)),plus(times(3,p,q),times(R(1,2),pow(p,3)))))]}
const cuts=[R(1,4),R(27,100),R(3,10),R(7,20),R(1,2)];
const cells=[leftBounds,...cuts.slice(1).map((v,i)=>bounds(cuts[i],v))];
for(const [j,a] of cells.entries())for(const [k,x] of a.entries())ok(lt(x,[4,32,[836,777,750,677,515][j]][k]));
console.log(cells.map(a=>a.map(x=>(x[1]+unit-1n)/unit).join('/')).join(' '));
const err=times(plus(R(700,8),times(180,R(5,4)),times(16,R(81,4)),times(8,952)),ec);
ok(lt(err,R(4,22))&&lt(R(1,22),negExp(R(61,20))));
const z=R(7,4),a=R(39,20),U=plus(R(4,1849),times(plus(R(5,6),R(1,4)),inv(pow(Z,3))),times(R(8,3),inv(times(2,z,z)))),
 B=minus(times(8,R(4,9),R(5,2),inv(pow(Z,4)),R(29,60)),times(8,ec,plus(times(4,U),2))),
 posC=times(R(12,25),R(5,2),inv(pow(Z,6)),minus(1,times(R(1,12),plus(R(21,5),R(10,3))))),
 negC=times(pow(R(11,4),2),inv(times(2,pow(a,3),R(3,5),24)));
ok(lt(z,R(2))&&lt(times(R(201,100),z),minus(4,R(12,25)))&&lt(times(R(201,100),a),4));
ok(lt(times(R(20,19),plus(2,times(4,pow(R(3,8),2)))),R(11,4))&&lt(6,T(R(9,5),6)));
ok(lt(U,R(7586,10000))&&lt(R(8478,10000),B)&&lt(R(11177,10000),times(B,inv(U)))&&lt(R(39,1000),posC)&&lt(negC,R(36,1000)));
out([err,U,B,times(B,inv(U)),posC,negC,times(8,minus(posC,negC))])
}
```

Observed: accepted cells and maximum depth for the large and small cap rectangles, then scaled lower/upper endpoints for the two DEC counterexamples, five triples of integer derivative ceilings, and scaled enclosures for the jet loss, $U_M$, lower $B$, ratio of bounds, positive lower and negative upper estimates for $(C-B)/8$, and lower $C-B$.

```text
854 13
602 12
-16838862976 -16838838875
-57441085702 -57441050146
2/23/836 2/26/777 2/28/750 3/29/677 3/28/515
165050000000:165050000000 758525135508:758525135515 847845664165:847845664175 1117755529075:1117755529100 39213534520:39213534523 35413517495:35413517504 30400136128:30400136224
```

## 7. Numbered primary comparisons

I opened the following texts at the cited locations. Numbers 1–11 follow v3. These comparisons do not establish priority.

1. Carlson et al., [pp. 11–13, (2.1), (2.5), (2.7)–(2.15)](https://arxiv.org/pdf/1607.01699v5#page=11): MTW conventions, spatially flat Robertson–Walker conformal vacuum. Their $+3H^4$ is minus our $H^{(3)}_{tt}$, (2.9a) agrees with $H^{(1)}$, (2.10)–(2.12) fix the action half and stress sign. Their (2.15) symbols cannot simply be substituted for ours. Density matching does not construct a wall state.
2. Grisa–Pujolàs, [pp. 5, 7, (2.2)–(2.4), (2.11)–(2.12)](https://arxiv.org/pdf/0712.2786v3#page=5), [pp. 9–11, (3.2)–(3.10)](https://arxiv.org/pdf/0712.2786v3#page=9): same maximally symmetric slicing and pressure conservation in proper distance $Lx$ with radius $LZ$. Traceless pressure scales as $(LZ)^{-4}$ before regularity at a horizon eliminates it. Two Majoranas per Dirac, $-18$ vector box weight; reflection symmetry and the zero-box specialization differ from this local prescription.
3. Graham–Olum, [pp. 2–3, Condition 1 and following scope](https://arxiv.org/pdf/0705.3193v2#page=2): full self-consistent stress, well below Planck curvature. Neither an assigned residual nor a negative test-field integral meets these premises.
4. Bachelot, [p. 2](https://arxiv.org/pdf/1601.03682v3#page=2), [pp. 30–31, (VII.2)–(VII.7)](https://arxiv.org/pdf/1601.03682v3#page=30): two asymptotic ends, opposite metric sign and reversed Einstein expression. With our conventions $Z=\sqrt{1+x^2}$, $u=z^{-2}$, $\mathcal R=0$ and the residual null sign is that of $(-4/z^4)(1-16r/z^4)$, negative far out. Not the filled chart.
5. Mehdizadeh–Ziaie–Lobo, [pp. 3–4, (1)–(10)](https://arxiv.org/pdf/2509.04049v2#page=3): static Morris–Thorne ansatz and zero classical part after (8); Euler coefficient $8\pi G_{\rm N}\tilde\alpha=\beta/2$. Their trace does not specify the box term and full local tensor here.
6. Pinamonti, [pp. 3–4, Definitions 1.1–1.2](https://arxiv.org/pdf/0806.0803v2#page=3), [pp. 6–8, Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=6): four-dimensional massless conformally coupled scalar, field/test weights one/three, propagator and microlocal transport. Restrict first to the causally convex globally hyperbolic image. The identity conformal map preserves orientations; the positive factor $\Omega=L\exp W$ is smooth there. The two-point kernel gets one $\Omega^{-1}$ per slot, while compact tests acquire $\Omega^3$ each including volume change. This preserves positivity even with an excluded pole.
7. Urban–Olum, [pp. 3–4, sign convention and (5)–(7)](https://arxiv.org/pdf/0910.5925v2#page=3), [pp. 7–8, (28)–(35)](https://arxiv.org/pdf/0910.5925v2#page=7): compatible Ricci signs, mixed transformation $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$. With zero initial Minkowski stress that local prescription gives $a_q=\beta$ for real scalars after normalization. Their bounded compact deformation is not our cap. No inference of the finite action, residual, vector state or fluctuation bounds.
8. Galloway–Ling–Sbierski, [v4, p. 1, Theorem 1; pp. 4–5, definitions](https://arxiv.org/pdf/1704.00353v4#page=1): smooth (at least $C^2$), time-oriented, timelike geodesically complete and globally hyperbolic, as checked in §3. The extension is proper and same-dimensional.
9. Parker–Simon, [pp. 9–11 after (2.9), example (2.10)–(2.13)](https://arxiv.org/pdf/gr-qc/9211002v1#page=9): perturbative expandability, not mere second order; nonlinear reduced equations can retain a spurious branch. Not the fixed-ratio neck limit. No reliance on the later disputed radiation correction.
10. Lobo–Oliveira, [v2 p. 1, (1)–(2)](https://arxiv.org/pdf/0909.5539v2#page=1), [p. 3, (19)–(20)](https://arxiv.org/pdf/0909.5539v2#page=3): minimally coupled Jordan matter; the action derivative multiplies Ricci, with its own Hessian, not an additional $-4\beta\nu$. The static radial effective null equation divides by that derivative, not valid through a zero.
11. Hawking–Hertog–Reall, [v4 pp. 7–8, (2.3)–(2.11)](https://arxiv.org/pdf/hep-th/0010232v4#page=7), [p. 11, (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=11): Dirac counting, $-18$ versus $+12$ and an adjustable box term in Euclidean conventions. Equatorial continuation gives closed de Sitter, not this spatial interpolation.
12. Simon, [Phys. Rev. D 41 (1990), p. 3730, end of §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), image scan: quantum origin alone does not dictate perturbative constraints. If corrections are intended to be small, radically different branches must be excluded. The vacuum $R^2$ example is not a generic matter theorem.

S11b checked to the extent above. S11b.1's disputed radiation correction and S11a's Fischetti–Hartle–Hu, Anderson and Starobinsky originals are **unchecked** here and not inputs. No extension of the comparisons to an assertion of historical novelty.

## 8. Exact scope, revisions and release gates

**Which evidence changed.** I rehashed [public v1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/papers/null-complete-bag.md) `726fe599f13f7e589e7a2f16f1f331262d0459a50c2c5b15234b04187e10fa07` and the original checkout's v2 `92c06febe012f0f0b0d47de0494b1af9d32c9a033bfc421cc7941460ebaa72f7`. V3 is the separate local digest at the top. I read all four adverse reports: v1 [correctness](null-complete-bag.review.md) `3b28df6a82e77b3438f97e779c15b39f16b87b3591e409041c3dd07fe9addf4c`, [physics](null-complete-bag.review2.md) `7cc2812d2f5dac3aa18b8c5b15d310224fc8a745ac675deb7f40d9002ffde00a`; v2 [correctness](null-complete-bag.review3.md) `9aa7e71d466ae5f36adfb51d46d3d9f7003957683ddaf57f8b451f21bc9c4c2d`, [physics](null-complete-bag.review4.md) `8996a417f0cddb1d5e699db67d9c718f5d0abc4659e017a87a0e6c641a0e5508`. [045](../../logs/045-review-null-complete-bag.md) `2c5af308…` and the [28 December pressure check](../../logs/20261228T080002Z.md#L115) `5aabd6f3…` still concern prior coverage; no other current review is used.

**Definitions against prose.** [Challenge](../proofs/anec-wedge-bag/Challenge.lean#L278) 278–280 is the placeholder, not the proof: `MasterConjecture.wedge_bag_acomplete` negates `MC (T_anomW α β) A_complete` for **every** real $\alpha<0,\beta\ge-\alpha$. Lines 19–64 match the connection, curvature contractions, Hessian and (1) signs. Lines 103–134 give the affine equation everywhere on the real line, nonvanishing null tangent, exclusion of absolutely continuous future curves timelike a.e., contraction and integral. Lines 158–191 impose smooth Lorentz congruence with inverse $00<0$, tensor regularity/symmetry/divergence via the model, all sixteen field components and integrability of the **total** contraction. Lines 209–214, 225–237 require one smooth positive conformal pullback (no bijection clause) and a conserved causal-vector-WEC residual, not a source equation. Lines 270–272 prescribe a global solution with every nonzero null velocity, not a separate `IsNull` for each; metric compatibility conserves the norm and uniqueness forbids a zero velocity. The selected witness separately has `IsNull`. Lines 243–265 define the unused `A_gh`. No formal promotion of Cauchy time, all-causal-type or spacelike completeness, extensions, averaged split, DEC, explicit threshold or QFT.

[Main](../proofs/anec-wedge-bag/src/Main.lean#L64) 64–130 chooses the minimum with $1/(8r)$, joins [BagK1](../proofs/anec-wedge-bag/src/Lemmas/BagK1.lean#L11) 11–46, 1210, 1226, 1258, 1433, 1545 to [BagC1](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L645) 645–668 and applies [BagWb](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L961). `PhiY` is $Y$, not the comment's $z^2Y$. [Pinned Mathlib](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L40) 40–41, 147–148 gives exactly the exponential glue and ratio in (3). [BagBase](../proofs/anec-wedge-bag/src/Lemmas/BagBase.lean#L1353) first 272 lines match the specification bytewise; radial Ricci and WEC 1353, 1725. [BagGeo](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L139) 139, 842, 995–1003, 1081, 1182 matches the chart, inverse-factor affine ODE, initial-data and achronality assertions. BagWb 41–49, 218, 374, 449 matches the layer coefficients $(-\Phi_E/z^4,\Phi_N/(\sigma^2z^2),-2Y/\sigma^2)$ and separate cap; 704, 759–775, 961–1002 give membership, the same $a_*=1$ crossing and rescaling. Imports run Main → BagK1, BagC1, BagWb → BagGeo → BagBase, with Mathlib throughout. `Statements` is an extra Lake library root, not the solution.

**Order and access.** [Attribution 001:137](../../logs/001-discovery-attribution.md#L137) `99b03436…` credits M2Open's cap and SmallC's potential, then SmallC's signs, BagC1's profile, BagC2's tensors and SmallC's chart and assembly. [011:26](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L26) `ce238031…` reports 61-point scans at $1,27/8,10$ for other interpolations, **not** interval proofs. [015:24–26](../../logs/015-complete-charts-and-pulse-sources.md#L24) `e4b2c036…` reports stub 335 superseded by 408, earlier profile `6dca2c13…` replaced by `28e14e76b68fdae14ddc9105d85383084652f900bbdd170939350efe621888a6`; AuditI 1983 is a statement audit, not acceptance.

* At [8c403a4](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag/Challenge.lean) the full Challenge returned 404, as distinct from the [kernel](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) 174/175 accepted exit 0 at 08:32:35 / 08:36:49 UTC, solution `9e21cfa5…` equal to BagK1. The old internal-only observation is time-specific.
* On 12 December 2026 UTC, read-only status for `anec-wedge-bag` reports intact Challenge, creation 09:45:45 → proved submission 216 at 09:49:19 → [plain 188 / paranoid 190](../proofs/anec-wedge-bag/receipts.json) finished 09:51:34 / 09:58:09, accepted exit 0. Both pairs match [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/Challenge.lean) `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6` / [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/src/Main.lean) `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3`. [Path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) showed a single public export at 10:22:01 UTC, not the earlier revision sequence.
* At [7fb3248f41302c46b0f9eca8e2d8ab02288767e6](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag) **all 14 direct public raw files** returned 200 and matched the original export, including the five long proof modules. Twelve SHA-256 inputs match both maps. [SHA256SUMS](../proofs/anec-wedge-bag/SHA256SUMS) `3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02`, receipts `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf`. Each receipt binds **only** the target file pair, not the full historical import graph.
* [Comparator](../proofs/anec-wedge-bag/comparator.json): Challenge vs Main, only this root, nanoda on, permitted `Classical.choice`, `Quot.sound`, `propext`. Both report nanoda and lean-default; 190 additionally reports leanchecker-paranoid, lean4lean, con-leche and con-ron. [Toolchain](../proofs/anec-wedge-bag/lean-toolchain) `leanprover/lean4:v4.35.0`, [Lake](../proofs/anec-wedge-bag/lakefile.toml) full Mathlib commit. [Manifest](../proofs/anec-wedge-bag/lake-manifest.json) `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec`: [input tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0) resolves to `56a005855ea17e0b0958f73ec801ae140b0a1679`, matching Lake, manifest and reported export HEAD. I compared the [upstream manifest](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) and [toolchain](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain): all eight resolved transitives match (plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`). The sidecar is reported matched. [Replay notes](../proofs.md) `75d5b37c…` record the historical manifest warning; today's tag match does not resolve build-time package contents. Historical checker builds, raw logs, ordered replacements and cache/import evidence are internal-only or missing, **not publicly replayable as a historical run**. No proof jobs run here.

**Overlap and request crosswalk.** I used [002](../../logs/002-six-draft-review.md) `4003a69e…` and [003](../../logs/003-review-requests.md) `f7b883ed…` as historical requests, not blanket closures. R2–3/S03a,c,d/S10b: §5 above, both amplitude and derivative parts fail. R4/R6: §3, regular cone vs true boundary, full angular slices; R6's separate hemisphere question stays with A01. R5/S01d/S03b: §4, stress split and realization limits. R7/R9/S10a,c,d,e/S08e: one technical completeness companion with common structure, notation key and numbered sources, not a new coefficient classification, Friedmann or warp claim or reproducibility theorem.

* Current [A02 §§7–8](small-curvature.md) `e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322` already reports analytical DEC/WEC on a lens ([root](../proofs/anec-wgh-full/Challenge.lean#L271) uses NEC, amplitude and Cauchy time). [R20 §2](cauchy-chart-counterexamples.md#2-a-spacelike-normal-and-de-sitter-slices-a07i) `1593bded85dfae38154cf9ed55372237f258020cb141b57c61a96b68eed631b5` has [WEC and Cauchy time](../proofs/anec-m2gh-wedge/Challenge.lean#L270), but fixed-normal planar nulls cost $\int_{-\infty}^0\exp(\tau)d\tau<\infty$. Full slices change topology to $\mathbb R^2\times S^2$. Even $32/3\ne803/75$ at the neck. R22 is a different metric, not that continuation. Older hashes `26d03a1e…` and `94d748eb…` in 045 are not the current comparison drafts.
* Superseded Track B `56685ec5…` had the unsubtracted slope and missing general affine factor objections. Current [R24 §§5, 7.2](non-frw-anec-counterexamples.md) `14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967` separates the pure slope, keeps $|a_*|$ and zero lines, and limits the DEC refinement to a possibly smaller threshold. It still withholds the global shifted NEC conclusion. This check does not revise that table or transfer an approval to any sibling. Other S01–05, S08, R10–21 and synthesis-specific dispositions remain separate.

**Verdict: hold.** S12a: require the independent physics calculation on this same digest, renewing both reviews on material revision. R1/S12b: tensor reduction and public final inputs checked, but recover the original ordered evidence, document the manifest warning and exact checker builds, and require independent clean pinned plain and paranoid replay matching target, axioms, hashes and exit statuses. R8/S12c: require independent **human QFT-on-curved-spacetime specialist review before submission**. Neither archived receipts nor the new analytical bounds lift these gates.
