# A03 / R12 · Physical-relevance review 16 · v9

<!-- review: physics 8434816b555f46919ac970d08affb7be584c73cbbfadc0950b8c9b1f542e477a -->

## Abstract and decision

**Independent physics agent: retain the exact-law examples as technical evidence; hold external submission. Not peer review.** I computed the SHA-256 in the marker on [the draft](positive-coupling.md). The negative total integral is that of the Einstein tensor on a complete achronal null line. The open hemisphere and static Poincaré charts are incomplete. Both lines survive their natural complete extensions, only the round extension being globally hyperbolic. The chart records stop at $7\le r\le28$ and do not certify the extensions or the varying continuation. The three original round rows have residual DEC, $.006575\le\inf F<.040$, $\mathcal B>1.8$, $D_1>1.29$, $D_2>3.86$. Neither joint smallness test survives. For 12 scalars and one vector at $-18$, $c\ell_P\simeq1.9814$ and $R(0)\ell_P^2\simeq113.13$. On 667 at ten the unweighted **residual plus assigned field** crosses zero near $u=.02546480504$; neither the total nor the inverse and inverse-square diagnostics cross there. This is not evidence of a change of state in a fixed semiclassical theory. The varying family's expanding equilibrium has a growing homogeneous mode; the fixed rows behave differently even at fixed reconstructed potential. No vector state, controlled effective expansion or counterexample to [1] follows.

**Evidence locks.** I hashed the original checkout's v8 `be56af70e3856b158054116a3579d439e9fe5b2e0f1d7e493212eb14eed4db5a`. SHA-256 prefixes: [13](positive-coupling.review13.md) `2cc6b062467a`, [14](positive-coupling.review14.md) `1d38e706ab53`, [six-draft](../../logs/002-six-draft-review.md) `4003a69e8c58`, [requests](../../logs/003-review-requests.md) `f7b883ed0645`, [numbered requests](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L65-L79) `ce2380317a57`, December 31 [closeout](../../logs/20261231T000002Z.md#positive-coupling-review) `08020b5274b7`, [01](../../logs/20261231T010002Z.md#rechecking-the-incoming-coupling-evidence) `046747f87902`, [14](../../logs/20261231T140003Z.md#independent-synthesis-checks) `74377d4ef4e8`. Earlier reports 1–12: `f84e690d6f5d dc0461a864ee 26cae60d36f4 dc2acfd5097b 021cdc38de1c bfa33865fb5e 75aadba55640 49d1f61e72e6 48cdd048d95a 0362d8485a32 eafcf8546253 b10a35768c70`. I retrieved [synthesis v8](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md), same digest as the local synthesis `dc0da7d800c5387e2a4bcbc645ca560edd12b947db093a6e75e4d6fb396ea96a`. Its §4.3 half-floor, §5.1 profiles, §6.1 assignment, App. A reversal and App. B v8 lock are the relevant comparison, not the wider phase map. Its $U,D$ are $W,S_{\rm cl}$ below.

| Symbol | Meaning in this review |
|---|---|
| $G_N,\ell_P;G,T^Q,S_{\rm cl}$ | Newton constant, Planck length; Einstein total, specified local term, residual $G-T^Q$ |
| $e,\xi,b_0;\alpha,\beta$ | Normal sign, proper coordinate, warp $(-1,t,a)$ or $(+1,s,b)$; closed pair, actual pair $-e(\alpha,\beta)$ |
| $H,U,X,Y,W$ | Normal logarithmic rate, $b_0^{-2},H^2+U,\partial_\xi H-U,Y+2X$; bars divide curvatures by $c^2$ |
| $P,\mu;f,F,f_g$ | Schouten and metric part; scalar, net null-Ricci and gravity-only multipliers |
| $\rho,p,N;\varphi,\pi_\varphi,V,n_\varphi$ | Closed residual density, pressure and sum; realizing scalar, proper velocity, potential and squared velocity |
| $c,u,B,r;K,q,x,z$ | Rate, $-\alpha c^2,\beta c^2,B/u$; profile constant, polynomial, $\tanh^2(c\xi),1-x$ |
| $\ell,k,\eta,L,v;\mathcal B,D_j$ | Affine parameter and tangent, conformal coordinate and width, reciprocal warp; joint amplitude and normal variation ratios |
| $C_\star,S_X;\sigma_H,\lambda_+$ | $2\beta+4\alpha$, supremum of $X$; exponent in $ct$, positive metric root when present |
| $C_r,C_{r,\max},C_Q,w$ | Radiation loading, residual limit, model onset, right fractional interpolation weight |
| $a_q,p_q,Q_q,\mathcal M,\mathcal H,h_Q,\Delta$ | Field box coefficient, $-a_q/\beta$, assigned tensor, residual plus field, residual box response, $\mathcal H/c^4,Bp_q-u$ |
| $d_q,n_q,y_e;C_N,C_D$ | Unloaded assigned density and null sum, leading tail of $\bar Y/z$; assigned NEC and DEC thresholds |
| $I_{\mathsf T},m_Y,m_{XY},m_{WY};\Delta_*,\Delta_f,\Delta_{1/2}$ | Integral in $\pi c^2$ units, three means of §6.6; matter zero, field zero and gravity half-floor shift |
| $\omega_g,\tau_g,\psi_g;\mathbf c,\mathbf h,\mathbf y,\mathbf j$ | Positive weight, negative logarithmic slope and screen factor; §6.6 cleared columns at two probes |
| $n_s,n_D,n_M,n_v,E_{\rm list},\lambda_g,\alpha_{\rm KM}$ | Scalar, Dirac, Majorana, vector counts, Euler weight, full gravitational action coefficient, [19] per-copy stress freedom |

## 1. New findings and physical interpretation

**R12v9P1 · §6.2, stability depends on what is varied.** The limiting calculation is right. It should be compared also with [27], not presented as a new instability mechanism. At the expanding end $H=c,U=0$, the scalar rests at $V=3c^2(1-B)$, $V_{,\varphi}=0$, $V_{,\varphi\varphi}=2c^2$. In the $\delta U=0$ subspace $\delta X=2c\delta H$, $\delta Y=c\sigma_H\delta H$. The two terms of the box variation in $\delta\rho/(6c\delta H)$ are $-u\sigma_H$ and $u\sigma_H(4+\sigma_H)$. Conservation gives $\delta N=-\sigma_H\delta\rho/3$. Scalar stress has zero linear variation. Thus the constrained metric factor is
$$
 \sigma_H^2+3\sigma_H+(1-2B)/u=0.
$$
The $U$ equation adds a triangular $-2$ mode, the scalar adds $-1,-2$. The trace mass $-1/\alpha$ for zero Euler coefficient and fixed trace is a different calculation. In [27, (2), (24)–(26), (54)–(57)] put $\beta=-16\pi G_N b'$, $\alpha=8\pi G_N(b''-2b'/3)$ in their notation. The square root in (56b,c), divided by $c$, has square $9/4-(1-2B)/u$ by (57). Their extra barotropic root is not the reconstructed scalar. The same quadratic follows directly from [3, (32)] with $\beta=-16\pi G_N b_{\rm CS}$, $\alpha=8\pi G_N c_{\rm CS}$. Neither source proves the closed bounce result.

**Independent strengthening, analytical only.** There is a way to test actual homogeneous data rather than infer behavior from an endpoint mass. Restrict to the unforced reconstructed closed scalar, no load, one smooth potential extension fixed for one profile. Use variables $(H,\dot H,\ddot H,U,\varphi,\pi_\varphi)$ with $\dot U=-2HU$, $\dot\pi_\varphi=-3H\pi_\varphi-V_{,\varphi}$. Solve $N=\pi_\varphi^2$ for $\partial_t^3 H$ (coefficient $2\alpha\ne0$), including at $H=0$. The constraint $\rho-\pi_\varphi^2/2-V=0$ propagates because its derivative is $-3H(N-\pi_\varphi^2)$. On either tail solve that constraint for $\ddot H$ (coefficient $-6\alpha H$); conversely differentiation there recovers the null equation. The reduced five-variable vector field is smooth across $U=0$ locally; only $U>0$ gives finite radius. This removes the spurious freedom to change the integration constant.

* On each of the five rows and the strict 667 examples $2B<1$. At the future equilibrium all five exponents have negative real parts; likewise at the past end in reflected time. Locally the constant linear flow in each outward direction has bound $M e^{-\kappa t}$ for some positive constants (absorb any Jordan polynomial); the nonlinear remainder is quadratic. Variation of constants on a small ball bounds the solution by $2M$ times the initial displacement times $e^{-\kappa t/2}$, by a first-exit estimate with sufficiently small initial data. Start far enough out on the two tails. Continuous dependence of the **undivided** system through the compact middle then gives a relatively open neighborhood in constrained homogeneous data reaching both attracting neighborhoods. The constraint is regular there and remains so under the finite-time flow. Positive $U$ persists. In each tail $|H|>c/2$ with outward expansion, so the width tails are bounded by $2\sqrt{U_{\rm entry}}/c$ apiece. Hence $L<\pi$ persists by taking the tails small first, then shrinking the neighborhood. So do $F,f>0$ and $V>0$ by strict compact and end margins. Canonical DEC, a positive scale floor, bounded curvatures and the negative line integral follow; center conformal time anew, not necessarily at the minimum. This is a homogeneous robustness argument at fixed potential, **not** a proof that the two explicit rates lie on one nearby branch, or stability to spatial perturbations.
* On §6.1 the positive exponent runs from $.5460632933$ to a limit $.6095023110$. On the actual expanding orbit the constrained variational matrix in $ct$ differs from its limit by $O(e^{-ct})$ from the analytic ends. Factor out $e^{\lambda_+ ct}$. The shifted constant matrix has one simple zero and all other eigenvalues strictly stable, hence bounded forward exponential. Start on its normalized zero eigenvector late enough that the integral norm of the remainder is arbitrarily small. Duhamel's formula bounds the rescaled solution uniformly by twice the constant-flow bound and keeps its zero-mode projection within $1/2$ of its initial value. Stable components tend to zero by convolution with an exponentially decaying kernel. This gives a growing **linearized constrained** direction on the tail with nonzero metric component. Continue back to any finite slice with the undivided variational system. A time translation of the original orbit instead decays at future infinity. This does not establish nonlinear blow-up or a growing solution bounded at the other infinity. Neither statement covers order reduction or replaces a state-response calculation. Generic metric perturbations need not preserve conformal flatness or the rank restriction.

**R12v9P2 · Table 3, beyond the residual ceiling.** “Unknown” is reasonable for an unspecified split but is not intrinsic to the stated local field law. Set
$$
 y_e=1+4q_x(1)/q(1)-q(1)^2/K^2 .
$$
Logarithmic differentiation gives $\bar Y=y_e z+O(z^2)$, $\bar X=1-y_e z+O(z^2)$, $\bar W=2-y_e z+O(z^2)$. Using $\dot z=-2c\tanh(ct)z$ gives $h_Q=-4y_e z+O(z^2)$. Therefore
$$
 (n_q+4C_r/(3a^4))/c^2=-4B(1+p_q)y_e z+O(z^2),\qquad d_q\to3Bc^2.
$$
I get $y_e<0$ on **all six** fixed shapes, $y_e>0$ on the varying family (see calculation). A finite transfer can never repair NEC if $(1+p_q)y_e>0$. Thus on §6.1 every unshifted list except the pure scalar list fails for **every** finite transfer. At $p_q=-1$ the leading term cancels; an inference from the net-model row would be wrong.

For the other sign or zero the following thresholds are finite:
$$
 C_N=\max\{0,\sup_t(-3a^4 n_q/4)\},\qquad
 C_D=\max\{C_N,\sup_t[3a^4(n_q-2d_q)/2]\}.
$$
Indeed the first expression inside the supremum tends to $-\infty$ or is bounded by analyticity, the second tends to $-\infty$. These formulas also work with infinite threshold on the obstructed side. Radiation raises $2d_q-n_q$ by $2C_r/(3a^4)$. On these shapes $H>0$ on $t>0$ (tested $q-2zq_x>0$); conservation, reflection and the positive vacuum limit imply WEC whenever NEC holds. Thus for the transferred field the bits in NEC/WEC/DEC/SEC order are **0000** below $C_N$, **1100** on $[C_N,C_D)$ if nonempty and **1110** from finite $C_D$ inclusive. This neither restores the matched sum nor realizes a source with negative residual null energy.

**R12v9P3 · §6.6, weight domain.** Require the weight smooth and positive on a neighborhood of the **closed** multiplier range (or on all positive arguments) for the unrestricted integral identity. If one only assumes smoothness on attained values, a pole at an unattained end can invalidate the boundary step: on §6.1 take $0<\Delta<1/4$, $f_g>1-4\Delta$, and $\omega_g=(f_g-1+4\Delta)^{-3}$. Here $f_g-1+4\Delta\sim2\Delta y_e z$, $d\eta$ is of order $z^{-1/2}|dz|$ and the matter coefficient starts with $-(2+4\Delta)y_e z$. The weighted integral diverges. This is not a counterexample to the bounded-slope conclusion, which controls the weight and its derivative. For regular weights, with $\psi_g=\sqrt{f_g\omega_g}$ and $\tau_g=-d\log\omega_g/d\log f_g$,
$$
 \int\omega_g\mathcal M_{kk}\,d\ell=-2\int[(v\psi_g)_{,\eta}+v\psi_g\tan\eta]^2d\eta+
 \int\frac{\omega_g}{f_g}\left(\tfrac12(1-\tau_g)^2-\tau_g\right)(\partial_\ell f_g)^2d\ell .
$$
The kinetic remainder is $2\int(\partial_\ell\psi_g)^2d\ell$ from completing the square, while integrating the affine Hessian gives $\int (d\omega_g/df_g)(\partial_\ell f_g)^2d\ell$. The square cannot vanish on a short strip. Hence strict negativity throughout $2-\sqrt3\le\tau_g\le2+\sqrt3$, not at power zero by this argument. The general line upper bound follows by applying the two screen indices to cutoff times $\psi_g$; the stated $L^1,L^2$ assumptions remove tails and the cross term is $O(a_b^{-1/2})$ for ramp length $a_b$. For an **independent** multiplier the interval is sharp: choose it smoothly nonconstant in a range with positive bracket, constant near the two ends, and set $v=\cos\eta/\psi_g$ on the width-$\pi$ strip. Infinite time and affine ends, finite arc distances below the cut, vanishing boundary term and zero screen square give a positive integral. This need not obey $f_g=1-2\Delta\bar W$. Under the hypothetical rescaling, $d\tilde\ell=f_g d\ell$, $\tilde k=k/f_g$, $\widetilde{\mathcal M}=\mathcal M/f_g$ yield power **two**. Neither that transformation nor a choice of frame for a renormalized quantum stress is implied by the anomaly trace.

## 2. Reduction, domains and size

With signature $(-+++)$ and curvature as in (1), the mixed Christoffels are $\Gamma^\xi_{ij}=-eHg_{ij}$ and $\Gamma^i_{\xi j}=H\delta^i_j$. Slice curvature $-e$ gives tangential sectional curvature $-eX$ and the normal planes $-e(X+Y)$. Summing planes through each axis gives mixed Ricci entries $-3e(X+Y),-e(3X+Y)$ (latter threefold), $R=-6eW$, $P=-eXg/2-Yd\xi^2$. The mixed Hessian of $R$ is $-6$ times the diagonal with entries $\partial_\xi^2 W,H\partial_\xi W$ (latter threefold). Hence $H^{(1)}_{\xi\xi}=-6H\partial_\xi R-18eYW$, $H^{(3)}_{\xi\xi}=3eX^2$. Reversing both coefficients gives residual normal component $\rho$ and slice multiplier $-ep$ with
$$
 f=1-2\alpha W,\quad F=f-2\beta X,\quad
 \rho=3X-3\beta X^2+\alpha(3YW-6H\partial_\xi W),\quad
 N=-2YF+2\alpha(\partial_\xi^2W-H\partial_\xi W).
$$
Since $\partial_\xi X=2HY$, $\partial_\xi\rho+3HN=0$ without division by $H$. Slice derivatives vanish by symmetry; Bianchi gives total conservation. I independently contract both signed reductions below.

For the general Schouten restriction, the mixed Ricci base is $2\mu+R/6$; its rank-one remainder squares to its trace times itself, including nilpotent cases. Thus $H^{(3)}_{kk}=-4\mu R_{kk}$ and $S_{{\rm cl},kk}=FR_{kk}-\partial_\ell^2f$. Rank four cannot be the difference of two rank-one tensors. Any three remainders in a common frame share a nonzero kernel vector, yielding the centered second-difference estimate on $\mu$ and local $C^{1,1}$ on a smooth curve. No smooth factors or multiplicity-only test. The fixed-end screen variation uses a parallel complementary null direction times the primitive of the mean-subtracted index density, leaving its mean as quadratic squared-speed coefficient. The relaxed estimate has the **plus** product $FS_{{\rm cl},kk}+f'F'$ in $R_{kk}=(f'/F)'+(FS_{{\rm cl},kk}+f'F')/F^2$, primes affine. Completing the full square costs at most $(2\omega_b^2+\omega_b)/L_b^2$ on each accumulated-weight ramp, zero on gaps, hence at most $6/L_b$ total. Polarizing each vanishing index kills the screen curvature. Reciprocal comparison of $f'/F$ on its persistent-sign tail forces zero. This is not a global splitting result. The strict adverse product and compensated probes in §4.5 are consistent with the negative integral; they are sufficient-test failures, not stability calculations.

**Round.** $\cos\eta+Z_0>0$ gives the chart map. Each designated segment realizes round distance $|\Delta\eta|<\pi$ even outside the chart; integrating strict a.e. timelike speed excludes absolutely continuous shortcuts. $d\ell=a^2d\eta=a\,dt$ has infinite length to either end. Other rays hit the omitted equator in finite affine time and diamonds can accumulate there. On full slices compactness and the speed bound give Cauchy slices. Constant $a^2$ times spatial speed and the affine norm bound both velocities on any finite parameter interval by the scale floor, giving all-geodesic completeness. Only **there**, global hyperbolicity and timelike completeness give continuous inextendibility [14].

**Wall.** The flat sector sends the line to $y\cos\eta=1,y\sin\eta=\tau$ and $d\ell=b\,ds$. A different fiber ray escapes through the horizon with finite $\int_1^\infty y^{-2}dy$, not the missing $y=0$ end of the diamond sequence. On the unwrapped AdS fiber the optical spatial embedding $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$ realizes the same center distances, preserving achronality. A center diamond of time span four still approaches $\chi=\pi/2$. With fiber parameter rate $b^{-2}$ the constant signed fiber norm gives a global linear ambient quadric equation lifting to the cover; the warp floor bounds the normal velocity and fiber parameter rate, so every affine geodesic continues. A proper connected equidimensional $C^2$ extension would permit a finite exiting segment in a convex normal neighborhood. No continuous inextendibility inference from [14] in this non-globally-hyperbolic case.

Both integrals are bounded absolutely by $2L\|Y\|_\infty$. With $v_{,\eta}=-H$ and $v=0$ at the ends, they equal $-2\int(v_{,\eta}+v\tan\eta)^2d\eta<0$; a nonzero cosine cannot vanish at both short ends. The half-floor comparison needs **full** round slices, all time, a line, $N\ge0$, $\alpha<0$, $C_\star>0$. Excess $C_\star X>1/2$ would persist in the expanding direction and force first linear growth then Riccati blowup via $2|\alpha|Y\ge C_\star X-1/2$. Thus $C_\star S_X\le1/2$. The angular bound follows by integrating the arcsine derivative from the nearer zero end, giving $v^2\sec^2\eta\le S_X$. In §5 the primitive then has derivative at least $4|\alpha|Y^2$; negativity near the left end forces growth of $(Y/v^4)_{,\eta}$ at least proportional to $v^{-6}$. Integrating over $v/(2\sqrt{S_X})$ contradicts the lower bound on $Y$; reflection gives equality and the cosine. This is a **net** floor, not $f_g$. Locally $n_R\ge0$, $3s_R+n_R=\beta R$ give §4.5's contact threshold $\max(3,r)/(2(r-1))$ for $r>1$. At a smooth degenerate minimum $H=\dot H=\ddot H=0$, $\partial_t^3 H\ge0$, hence $3N-2\rho=3X(F-1)+6\alpha\partial_t^3 H<0$. The limiting zero-pressure contact jet instead needs a quartic maximum.

| Family | $\inf F$ | $\sup 2\beta X$ | $\mathcal B$ | $D_1,D_2$ |
|---|---|---|---|---|
| 10–28 | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40],(3.86,4.28]$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33],(3.76,4.15]$ |
| Varying | $u(9/5+57u/4)$ unattained | at least $2B$ | at least $3B$ | $>26\sqrt B/11,>108B/11$ |
| 667 explicit | $>.02$, below $.045$ | $\le1.30$ | $>2.08$ | $>1.31,>4.005$ |

Memberwise bounds, not fitted extrema; same absolute tests under reversal. Use $|\alpha R|$ and absolute mixed Ricci spectrum times $\beta$, normal eigenvalue at the waist, and $D_j=\beta^{j/2}\|\partial_\xi^jY\|_\infty/\|Y\|_\infty$, zero if identically zero, not divided locally at zeros. $\beta|R(0)|>6.77,7.67$ respectively on the first two bands. On weak 667 the draft's lower triples are $(2.05,1.29,3.93)$ along the zero and $(2.065,1.29,3.94)$ at ten; the latter uses the actual lower contact, not $.025$. Neither simultaneous cut $(.1,.1,.01)$ nor $(9/11,.1,.1)$ passes. This does not solve the unrestricted small-and-slow question. The varying divided gap is positive and $r\inf F\to.9$; solving $9u/5+57u^2/4=1/500$ and using decreasing $B/u$ gives the inclusive cutoff between $455.016$ and $455.017$ for this recipe, not a universal ceiling.

## 3. State, signs, assignments and contacts

**Units and subtraction.** With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, stresses multiply by $8\pi G_N$. Traces $-6\Box R,E_4/2$ give $\alpha\Box R-\beta E_4/2$. In $\ell_P^2/(360\pi)$ units real conformal scalar, Dirac, Majorana and vector pairs are $(1,1),(6,11),(3,11/2),(-18,62)$ or $(12,62)$ [4,7,11]. Inverse-metric variation of the full $R^2$ action gives $-H^{(1)}$ per coefficient per volume, hence $\alpha=a_q-96\pi G_N\lambda_g$. Count once. Twelve scalars plus one vector give $(-6,74)$ or $(24,74)$, the latter needing $-30$ units, full action $+1/(1152\pi^2)$. At $37/3$ I get $u=2044287/98150000$, $c^2\ell_P^2=60\pi u$, radius $.3432\ell_P$. Replication divides Planck rate by square root count and Planck curvature by count, not the joint tests. Neither convention gives negative Euler weight for ordinary fields.

For fixed trace, homogeneous isotropic conserved differences have density proportional to $a^{-4}$. The static reference coefficient $3(\alpha+\beta)$ already contains the vacuum: scalar 6, Majorana $51/2$, vector 132 versus 222 in the same units. The 90 difference is local, not a negative radiation budget. The Parker–Simon constant includes a closed Casimir contribution. [19] gives $I_{\rm KM}=-H^{(1)}$, the same third tensor and box coefficient $6\alpha_{\rm KM}+1/(2880\pi^2)$ per scalar. Use $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$ or leave it zero and set $\lambda_g=n_s(1+1/r)/(34560\pi^2)$, not both. Only the former assigns all of (1) to the field.

The full strip is causally convex in the unit cylinder. With the [19] reference and subtraction, [20] ground-state modes and [25] conformal transport, the constant harmonic has frequency one and squared amplitude $1/(2\pi^2)$. One number excitation adds $\cos(\eta-\eta')/(2\pi^2)$ before the two conformal factors. The improved density [20, (6)] completes the time square with $H\phi_{\rm field}$ and adds the curvature term. Equal position and momentum increments give physical density $1/(2\pi^2a^4)$, total energy $1/a$, $C_r=4G_N/\pi$, $C_r/\beta=1440/n_s$. This smooth difference uses no pure quasifree assumption for the excitation. A mixture permits arbitrarily small expectation. Restriction of observables is not autonomous quantization of the cut. There is no comparable state construction here for the vector or wall, or control of fluctuations and omitted corrections.

**Residual.** Where $N>0$, $\partial_\xi\varphi=\sqrt N$, $V=-e(\rho-N/2)$ give the stress and conservation implies the scalar equation. Inverting in $\sqrt z$ gives regular field ends and limiting Hessian $-2ec^2$. On the five rows $\rho/c^2\ge3(1-B)\ge1.9446$, $\rho\ge N>0$ at finite times, but no uniform strict null margin or absolute density floor. Transfer subtracts $4C_r/(3a^4)$ from $N$ and lowers pressure, so NEC still suffices for DEC. The ceiling is $3\min a^4N/4$; the model instead first passes at $-3a(0)^4(-2Y-N)(0)/4$ on those rows, fractions $.4720164$ to $.6415977$ rounded outward. I checked the density, density-minus-pressure and center-subtracted polynomial tests. There is no common NEC interval.

For relative ceilings use $w=\theta B_1/B$, not the absolute interpolation weight $\theta$. An infimum of affine functions is concave. The 760 interior controls: the two competitor slopes have opposite signs, the **8876** rather than 8875 exclusion removes extra candidates, and the controlling values cross near $.738137691947$. My independent two-point upper and whole-profile lower tests suffice to distinguish 162247 from **162248** for the stated unit (not a universal bound). At the latter $c\ell_P\simeq.046156$, $R(0)\ell_P^2\simeq.049177$. At a nondegenerate zero of $n_\varphi$ the differentiated scalar equation requires $\dddot n_\varphi/\ddot n_\varphi=-9H$, or $3H$ for the corresponding ratio of $a^4N$ at saturation. Substituting $\dot x=2c\sqrt{x}\,z$ gives §6.5's turn test. The nonzero interior discrepancy blocks attainment at the fractional optimum, not approach with varying potentials. A center-only simple zero in $x$ admits the analytic odd velocity and even field. Thus the scalar keeps only the **right** endpoint of the unit interval, but only the **left** contacts of both unloaded 667 weak segments. The latter use $2xzqM'''+[3(1-2x)q-42xzq_x]M''$ with $M=P_N$, derivatives in $x$; the $-42$ includes both prefactor and friction. These conclusions use the printed strict interval controls, not a new full contact isolation here.

At fixed limiting $x$, $\dot n_\varphi=O(n_\varphi)$ and $\ddot n_\varphi$ tends to a positive value at the tested quadratic contacts. Differentiating KG yields the divergent term $-\ddot n_\varphi/(2n_\varphi)$ with remaining terms bounded. My lower-contact coefficient at ten is $-.0153259947$. A separately smooth odd-velocity solution is not a regular compact-field-range limit. Finitely many strict trajectories can instead be translated apart with disjoint smooth cutoff extensions, a potential selected **afterwards**, not a preassigned matter model.

**Global tests**, in NEC/WEC/DEC/SEC order; 0 means fails somewhere. Same signs in natural extensions. A negative null contraction excludes all four by continuity.

| Tensor | Bits and reason |
|---|---|
| $G,T^Q$ and each nonzero signed curvature piece separately | 0000 each on either branch. $T^Q_{kk}\le G_{kk}<0$ somewhere; pieces change sign on separate probes. Not a norm comparison. |
| Closed / static residual, scalar where realized | 1110 / 1001. Negative closed SEC tail; wall density $p$, pressures $(\rho,-p,-p)$, SEC uses $N,\rho-p$. |
| Zero tensor, positive radiation | 1111 each, nonstrict. |
| Transferred residual through / above ceiling | 1110 / 0000. Equality need not give a scalar. |
| Enlarged model below / from onset | 0000 / 1110 on five rows. Varying model 0000 for every finite transfer. |
| Unloaded assigned field, sum and nonzero compensation | 0000 each including weak 667; $a_q$ constant, entire Euler assigned. |
| Matched sum / transferred field | 0000 at any load / 0000 through residual ceiling, including both feasible unit allocations. Above: ???0 without specifying assignment and loading; P2 gives the rule. Compensation unchanged. |
| De Sitter comparison | Total and model 1110. Residual vacuum $3X(1-\beta X)$ gives 1110, 1111 or 1001 for positive, zero or negative. |
| Independent state, boundary source or omitted corrections | ????; no sign from this subtraction. |

**Allocations.** $\mathcal H=4WY+2(\ddot W-H\dot W)$. The difference tensor's null coefficient is $-(\alpha-a_q)\mathcal H$, i.e. $59\alpha\mathcal H/31$ for Maxwell at ten, not minus the original part. $\mathcal M_{kk}=f_gG_{kk}-\partial_\ell^2f_g$. The integrated Hessian of $W$ leaves the vanishing difference of $\dot W/a$, so in $d\eta/\pi$ means of $\bar Y,\bar X\bar Y,\bar W\bar Y$,
$$
 I_G=-2m_Y,\qquad I_{Q_q}=4B(p_qm_{WY}-m_{XY}),\qquad I_{\mathcal M}=4m_{WY}(\Delta-\Delta_*),\qquad \Delta_*=m_Y/(2m_{WY}).
$$
The calibration gives $m_{XY}\ge0$ and $m_{WY}-2m_{XY}$ integrates $\bar Y^2$. Strict integrated residual orders the two zeros. Matched radiation transfer leaves $\mathcal M$ identical, not necessarily the field's sign above the residual ceiling. Independent addition and Euler reallocation are different problems.

The calculation below gives $\Delta_{1/2}=1/(4\sup\bar W)$ and checks $\Delta_f=Bm_{XY}/m_{WY}-u>\Delta_{1/2}$ for the six stated segments. The gravity half-floor thus excludes positive field; it permits positive matter even on 616 with free shifts, not on 615. On 760 and 821 together my intersection is approximately $(.25209241554,.25697201559]$, first list two vectors plus one Majorana, $p_q=66/259$, Euler weight $259/2$. This already gives $c\ell_P=\sqrt{720\pi B/259}$ of order 1.6–1.8 with retuned gravity. On the varying family $\sup\bar W=2$ at infinity; the §6.6 integrated estimate for $m_{WY}/2-2m_Y$ has a tail error far smaller than its reported margin. It gives $1/8<\Delta_*<\Delta_f<B/2-u<1/4$: mere positivity is weaker, not access via an ordinary unshifted free list. I did not re-integrate that entire bivariate series.

One Maxwell at ten on 680 versus 615 gives $c\ell_P\simeq2.190740,2.008736$, $\lambda_g=-59/(172800\pi^2)$. On 667 at ten my explicit endpoint values are $I_{\mathcal M}\simeq-.000127720,+.000128489$, $\min f_g\simeq.517804,.515336$; near the weak upper endpoint the latter falls to $.511317325$. The normalized sign is affine, not the dimensional integral. Intersecting the two strict endpoint signs requires $.1+\Delta_* /(10u_{\rm hi})<p_q<.1+\Delta_* /(10u_{\rm lo})$. For Euler weight $62n$, displacing $j$ vectors requires paired Majoranas, cost $80j-5n_D$ in box units, hence add the cost divided by $34560\pi^2$ to $\lambda_g$. The cheapest costs 55 (five Dirac plus seven scalars), increasing at least 50 per additional displacement. Dividing by the allowed gaps gives **169 / 434** for 680 / 667 versus **245 / 631** for cost 80. Without divisibility by 62 the individual costs $40/31,285/62$ for scalar and Majorana leave room for just one scalar through the first mixed weights **249 / 683**. None is an occupation-number result.

**Hull check.** I independently extracted the homogeneous degree-eight coefficients using finite differences and convolved the degree-sixteen brackets below. At $.01,.40$ the opposite signs of $\mathbf h$ permit positive normalized weights canceling the box response. The minimum coefficient ratios exceed $.04828$ and $.203$ for $[\mathbf h,\mathbf y]$ and $[\mathbf h,\mathbf j]$ over $[\mathbf h,\mathbf c]$. Thus a matter deficit exceeds $.04828$ and a field deficit exceeds $.203B$, not necessarily at the same point, even without residual NEC. The $0,.30$ test should not be extended to that hull. Width and scale conclusions use the $K$-reweighted mean of $q/K$; no residual or $F$ interpolation. Independently at $0,.4082063$ opposite $\mathbf y$ signs give from residual NEC $u[\mathbf h,\mathbf y]\ge B[\mathbf j,\mathbf y]$ with both brackets positive. My coefficient bound gives $r<55.335357$ and a pure 821 feasible **NEC** trial at $55.3353568$, $F(1/4)\simeq-.01131065$. This checks the scale of the reported optimization and its exclusion from this application; **not** the exact optimizing root or uniqueness. No threshold for positive coupling follows. On the disjoint varying family cancel the shape parameter in all three response columns before taking brackets. The two minimizing shifts equalize the competing deficits separately; my exact lower tests and rational upper probes reproduce the narrow $2.1433460348,4.2870891628$ brackets in units $u,uB$, not whole-profile optima.

## 4. Primary comparisons

I opened the following primary passages. Numbering follows v9; [27–28] are additional. Page numbers are PDF pages unless journal pages are specified. These comparisons do not clear priority.

1. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 Condition 1 and restriction: self-consistent semiclassical system, complete achronal line and curvature well below Planck, not the assigned sum alone.
2. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=8), §III (37)–(42): prescribed localized conformal transformation, small parameters and negative anomaly contribution; not this backreaction problem.
3. [Cesar e Silva–Shapiro v2](https://arxiv.org/pdf/2012.10554v2#page=8), (6)–(8), after (14), (27)–(35) pp. 4,6,8–9: finite local freedom, flat and radiation-free constant-rate comparison; (32) does not require the small-$\Lambda$ approximations in (30).
4. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1#page=9), (2.13a,b), (4.1)–(4.3b) pp. 9,14–15: same first tensor, opposite third with plus sign, +12, conformal vacuum plus homogeneous radiation.
5. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2#page=6), (2.6), Thm 3(b), (4.2) pp. 4,6: positive all-time twice differentiable scale, Einstein equations, bounded scalar polynomial invariants. Both bulk integrals converge here; no strict sign from that alone.
6. [Skenderis–Townsend v2](https://arxiv.org/pdf/hep-th/0602260v2#page=2), (2)–(4) and following text: reverse slice curvature and potential with signature, not a derivation of the extra coupling flips.
7. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=9), (2.2), (3.1)–(3.9), n. 6 pp. 5,8–11: separate traceless piece, negative Euler sign, Majorana and −18 weights, finite shift; AdS slices excluded from the horizon argument.
8. [Barceló–Visser v2](https://arxiv.org/pdf/gr-qc/0003025v2#page=5), (2.8)–(2.11) pp. 5–6: nonminimal scalar divisor and boundary terms; distinct from mixing the two slopes.
9. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1#page=4), (2), (13) and adjacent text, (16)–(18) pp. 2,4–5: flat wall, higher derivative subtraction. No published-error inference.
10. [Pujolàs v2](https://arxiv.org/pdf/0809.0005v2#page=13), (2), (16), (18), (23)–(27), n. 6 pp. 7,13,15–17: KR width plus $\pi$ versus doubled reflected width, no finite $R^2$ addition in (25), distinct junction.
11. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), (2.3)–(2.9), (2.16) and following text, (2.27)–(2.28) pp. 7–8,11: Dirac, zeta/point splitting −18 versus dimensional +12, constant half their parameter for vacuum, closed de Sitter.
12. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=13), (2.3)–(2.5), (3.5)–(3.14) pp. 7,13–16: static contribution inside reference, nonzero expansion at division; expansion of (3.12) leaves minus unlike (3.14). No journal inference.
13. [Santos–Rebouças–Alcaniz v2](https://arxiv.org/pdf/0807.2443v2#page=2), (1)–(7) pp. 2–3: Jordan equation form for $R-\alpha R^2/6$ in our conventions; opposite printed flat scalar sign and extra focusing requirements.
14. [Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4#page=1), Theorem 1: time oriented, at least $C^2$, timelike complete **and** globally hyperbolic.
15. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI: quantum origin does not force perturbative selection.
16. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), pp. 3314–15 (26)–(29), §V: nonnegative quadratic energy in constrained first-order flat vacuum, explicit cosmological-constant qualification.
17. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954–55 (3)–(10), 1957–58 (32)–(39): particle-free, (10) unreduced versus shifted (37) in (38); see below.
18. [Starobinskiĭ 1981](http://jetpletters.ru/ps/1520/article_23236.pdf), pp. 438–439 (1)–(4), scan: time positive, overall minus in (2), photon 62 and −18, nonlocal perturbation. Not the 1980 text.
19. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1#page=19), (59)–(63), (67), (69a), (79), Prop. 3.1 (92)–(96), (119)–(121), pp. 13,15–16,19,22: closed full $C^4$ scale interval, sufficiently regular homogeneous isotropic massless conformal state, static shift included. Pure quasifree mode formula not for a number state.
20. [Sanders v2](https://arxiv.org/pdf/2007.14311v2#page=6), (6), (24), Thm 3.1 (32)–(33), pp. 2,5–6: improved stress and static symmetric two-point functions, positive effective squared mass (one here). Not a dynamical stability theorem.
21. [Fewster–Kontou](https://eprints.whiterose.ac.uk/id/eprint/155342/8/Fewster_2020_Class._Quantum_Grav._37_065010.pdf#page=11), journal pp. 9–10 (22)–(25): shape term with initial submanifold and opposite kinetic sign, unlike fixed endpoints here.
22. [Ling–Ohanyan–Woolgar v1](https://arxiv.org/pdf/2510.26675v1#page=9), (1.1), Theorem 3.1(i), pp. 2,9: finite positive excess, global weighted null sign, ordinary null completeness and a line. At excess one, weight $-\log f$ gives residual divided by $f$ for zero Euler term.
23. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2#page=4), Theorem 1.6(i), following paragraph and proof p. 20 before (5.4): finite positive excess clause versus weighted completeness used at conformal step. No splitting premise here.
24. [van Holten v2](https://arxiv.org/pdf/1301.1174v2#page=19), §8 (113)–(116), pp. 19–20: repeated field values and signed square root, not the prescribed radiation contact.
25. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=6), CLoc p. 4, Lemmas 2.1–2.4 pp. 6–8: oriented globally hyperbolic image, equation, propagator and microlocal condition, not subtraction or boundary conditions.
26. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 **lower** notice: beginning-of-universe lower limit in (3.3), two finiteness claims withdrawn. Retrieved text supports v9; inequality glyphs unreliable in conversion. No ratio translation.
27. [Koksma–Prokopec v2](https://arxiv.org/pdf/0803.4000v2#page=14), pp. 3,6,13–14 (2)–(3), (24)–(26), (54)–(57): full higher-derivative flat trace equation with barotropic fluid, constant-rate perturbation. Overlap in P1, not the same constraint data.
28. [Cesar e Silva–Bertini–Shapiro v1](https://arxiv.org/pdf/2608.09720v1#page=9), pp. 9–10 (31)–(37), §4.2: local Taylor conditions for an auxiliary-field model, even auxiliary data imposed on the symmetric branch, numerical evolution. Not a proof about the $R^2$-plus-Euler residual class.

In [17] the two brackets of (9) expand to $2H\dot W-YW,X^2$, so $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ **only for this equation**. Static unit radius gives time entries $-18,-6,3$ from (3)–(5), hence $-2\beta_S$ not $-6\beta_S$ after division. The single Ricci–Riemann contraction in (4) and [12, (2.4)] leaves a Ricci-square trace term. With $\Lambda=3$ the static scale satisfies (32)–(34) but has leading spatial defect $2g_{ij}$. The mixed term of the scanned (39) has lapse denominator cubed; the acceleration/lapse-derivative quadratic block has diagonal entries proportional to lapse powers $-3,-5$, so the cross term with power $-3$ cannot make it rank one for general nonunit lapse. No off-shell, clock or variational equivalence established.

**Access gaps.** Publisher PDFs and APS full text failed for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339). [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) yielded HTML and blocked publisher access, not the article equations. These remain unchecked; [12], [18], [26] are not substitutes.

## 5. Public proof evidence and chronology

I retrieved the three lists, all **48** inputs and three receipt files from the [public proof pin](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs). All 7+7+34 hashes matched **both** maps. I compared read-only named project and root status with the public targets, locks, solution hashes and records. No proof job, build, audit or comparator execution. SHA-256 below in Challenge, Main, receipt order; all listed plain/paranoid records say accepted exit 0.

- **Round 10–28** · `MasterConjecture.effective_coupling_wide` · [Challenge](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278) · [Main](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/src/Main.lean#L8612-L8630) · [120 / 121](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/receipts.json)
  ```text
  27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b
  8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b
  0d4e740ee2e9a89547647a5407318d85dd2b21c2335d0b932059b3b54b4660ab
  ```
- **Static 10–28** · `MasterConjecture.effective_coupling_static_wide` · [Challenge](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276) · [Main](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636-L8650) · [123 / 128](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/receipts.json)
  ```text
  94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71
  b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816
  5a658f44cf10c199efa8730380a3830780f986e51f60facee5693b9ad3b593e0
  ```
- **Bridge 7–10** · `MasterConjecture.effective_coupling_wide2` · [Challenge](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281) · [Main](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Main.lean#L573-L601) · [155 / 161](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/receipts.json)
  ```text
  0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11
  4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86
  f30924c65517d99ba4c7b3c56c87f0756a620ec6947518f84027b235cc0b38c5
  ```

The definitions from `pd` through `A_F` match verbatim in Main or bridge W2Base1; the common specifications differ there only by a heading. Each target type matches its proof. Lines 19–64 implement the signed curvature and Hessian law. Lines 103–134 require the all-real componentwise velocity ODE, nowhere-zero null velocity and exclusion of absolutely continuous competitors future timelike a.e. on nondegenerate intervals with both endpoints in the image. Lines 158–191 impose smooth Lorentz congruence, inverse time sign, smooth symmetric conserved stress, all components and **total** integrability. Lines 199–237 require one smooth positive conformal presentation and conserved residual causal/null tests. Lines 245–262 impose pointwise rank form, not a multiplicity gloss. Closed clauses are W with both multipliers or $F$ alone and N with $F$; static N with both or $F$ alone; bridge repeats all five with the signed 7–10 bounds. Neither the flat-radiation helpers nor the specification `sorry` are proof evidence. No root for DEC, numerical margins, stability, assignments, scalar contact, varying continuation or global extensions.

I checked closed Main 4413,4475–77,5647–48 and bridge W2Base3 291–93,1463–64. Nested unit circles have successive squared-sech weights; dividing by the polar coordinate gives $y_i=\sinh\xi_i\prod_{j>i}\cosh\xi_j$, invertible from index three downwards. $\xi_1=\operatorname{arsinh}(\tan\eta)$ gives the designated line. Static Main 3051,3066–67,3882–83 uses the sector directly. Closed 6167,6850,7507 and bridge W2PaDefs/W2PbDefs 15–16 use $q(T^2)$. The chart change is analytical, not equality of component arrays before pullback.

All toolchains `leanprover/lean4:v4.35.0`; Lake request, resolved Mathlib and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. Identical manifest package arrays: plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. Mathlib `inputRev` is the tag `v4.35.0`, unlike the commit requested; the bridge diagnostic actually contains the out-of-date manifest warning. All three comparators pair Challenge/Main, one target each, nanoda on, permitting `Classical.choice`, `Quot.sound`, `propext`. Plain reports nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. Export agreement is not historical binary or cache attestation.

**December 2026 UTC, recorded.** 11th round lock 23:51:59 → proved 150 23:58:02 → static lock 23:59:00. 12th round plain 00:02:25 → bridge lock 00:06:20 → round paranoid 00:13:21 → static failed 152 00:22:26 → proved 153 00:26:35 → static finishes 00:30:07, 01:21:43 → failed bridge 177 04:00:48 → bridge finishes 07:11:09, 09:29:39. The first two status bodies hash to their respective Mains. Bridge status has an 8,122-line body `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`, no listed axioms, **not** the 603-line comparator Main with 27 reachable W2 modules I traced. The [split account](../anec/round2/feff4.md#L60-L63) reports a separate declaration-audit timeout. No accepted split submission or successful monolith inferred.

I downloaded manuscript snapshots from the [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/positive-coupling.md) and the intervening pins. The [first report](positive-coupling.review.md) names `8d116a90` (internal only). Reports 2–4: `385fd92010dd` at `09bb91e9` and [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23); `1a361122c5e2` at [next revision](https://github.com/benbromhead/alcubierre_metric/tree/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) and proof pin. The backfill's bridge file `44f37203e593` has 155 alone, next `f30924c65517` adds 161 with the same 34-input map. Then v4–8 at `1e9312c8 adfb82e9 eab1c140 47f542b5 9865df7e` give `b53ff7464368 5cce6e00df28 98cf6154de67 61da4ee8d961 be56af70e385`, corresponding to reports 5–6, 7–8, 9–10, 11–12, 13–14. Retrospective publication is not a contemporaneous public challenge-first trail. Missing original optimizer, restart, import, declaration-audit and execution artifacts remain internal evidence only, not publicly replayable.

## 6. Individual dispositions on the marker digest

“Met” is confined to the stated R12 comparison; it transfers no approval to other papers, the wider classification, or other evidence revisions. R10–11, R13–19 and S01–02/S04–05/S08 remain sibling-specific.

| Request | Disposition on v9 |
|---|---|
| R12v8M1 | Met §1: public v8 synthesis digest and reverse v8 citation agree, $U\leftrightarrow W$ explicit. |
| R12v8M2 | Met §4.5: actual degenerate minimum excluded by SEC, contact jet a maximum. |
| R12v8M3 | Met §§6.5–7: negative Hessian divergence and finite disjoint gluing both qualified. |
| R12v8M4 | Met Table 3, §§6.6–7: constant box with full Euler, 667 probes and weak-end floor below .515. |
| R12v8P1 | Met §6.2 for the limiting metric sector; distinguish the additional constrained argument and prior art in P1 above. |
| R12v8P2 | Met §6.6: power two under the conditional transformation; no claim about a renormalized state's frame. See P3 for general domains. |
| R12v8P3 | Met §§6.4–7: matched transfer, unchanged sum, separate 631, 434, 683. Above-ceiling refinement P2. |
| R12v8P4 | Met §1, Table 3, [21–25] titles and [24] v2; reverse target is explicitly historical. |
| R12v8E1 / A03l.24–27 | Met within §§6.6–7: fixed-shape thresholds, common list, variable half-floor argument. Integrated variable controls not independently regenerated in full. |
| R12v8E2 / A03l.28 | Met §6.6: homogeneous coefficients, signs and both determinant margins rederived. No interpolated residual claim. |
| R12v8E3 / A03o–o.3 | Met nontransfer only: narrow NEC-only bracket and negative coupling checked. Exact uniqueness and separate hull-wide scale optimizer outside v9; do not import as certified here. |
| R12v8E4 / A03l.29 | Met §6.6: two distinct scaled two-probe minima, not global residual optima. |
| R12v8E5 / A03l.32–33 | Met for regular weights; independent multiplier sharpness only. Make domain explicit, P3. |
| R12a, S03c/.4, R2, S10.6 | Met abstract, §§2,6.3–4: units, prescriptions, action sign and Planck products. |
| R12b, S03d/.5 | Met §1, App. A: both sign changes required; no ordinary mirror list. |
| R12c, R12M1/R12-M1/A03-M1, S03.6 | Met §2: rank, null and zero remainders, unique coefficient. |
| R12M1.1/R12-M1.1, A03n–n.3, R23v6E2/P4a | Met §2: actual mixed base, slope sign, boundary and index conditions. |
| R12d | Met App. A: distinct widths, exterior subtraction and thin-wall junction [10]. |
| R12e, R1, S10.4 | Partial §7: public files, policies and definitions checked; warning reconciliation and independent clean replay remain open. |
| R12e.1 | Met disclosure only: split comparator versus failed 177 and timeout. Declaration audit open. |
| R12e.2 | Met disclosure only: unchanged map, retrospective 155 → 155/161; original full history open. |
| S03a/.1, S03e.1, A03j.2, R23v6M2 | Met §§4.3–5: 876 transformed checks, raw offsets and normalized bounds distinguished. I reproduced the physical bounds, not all historical raw minima. |
| S03.2, R12-C7.3, R12-P8.3, R23v3E5/v4M1/v7E5 | Met §5: full round, global NEC, positive combination, dimensionally consistent end segment, inclusive floor. |
| S03b/.3, R5, R12P1/R12-P1/A03-P1, A03k/.1 | Met §§3,6.2,A: normalized density, DEC, scalar and signed wall pressures. No absolute density floor. |
| S03e/.7, A03f.1, A03v5-C4 search, R12-P6.4 | Partial §§4.1,7: divided tail objective, 300+40 grid and descending 20–28 → 14–20 → 10–14 whole-vector continuation explicit. Original solver metadata and restart trail unavailable. |
| R3 analogue, S10b/.1, R23v4P3 | Met §§4.5,6.1,6.7: neither simultaneous diagnostic passes. No general small-and-slow result. |
| R4/R6 analogues, A03i.3–6a, R23v5M3/P4 | Met §§5,6.1,A: domain cuts, extended signs and lines, separate completeness and inextendibility classes, inclusive varying cutoff. |
| R12P2/R12-P2/A03-P2, A13b.6, R12-P8.2 | Conditional §§6.3–5: vacuum versus extra load, full tensor with matched prescription, no vector or wall state. |
| R12-C7.1, A03h.1–5a, R23v3E2/E2a–d/E3 | Met §§6.4–5 for relative normalization, competing minima and exclusion; absolute uses original weight, varying ratio doubles as $B\to1/2$. No new absolute optimization here. |
| R12-C7.2, R12-P8.1, A03h.5b–c/.7 | Met §6.5: cubic turn and equality distinction, not a universal matter obstruction. |
| R12-C7.4, S11b/.1 | Met for cited versions §§6.3–4: static reference, shifted constant, division at a turn; journal sign unchecked. |
| R12-C9.1, R12v6P3, A03h.8, A03j/.1 | Met Table 3, §6.4: both onsets, vacuum tails and separate terms. P2 adds a conditional classification. |
| R12-C9.2, R12v6P1, A03l.9–10 | Met §6.6: different rates, compensated assignment, minus the change. |
| R12-C9.3, R12v6P4 | Met abstract and §§6.2–7: varying potentials and content, not occupations. |
| R12v6P2, A03h.6/.6a–d, S11b.4, R23v6P4 | Conditional §6.5: static reference, one-unit count, endpoint convention and alternative assignment. |
| R12v6E1, R23v5P2/E6, R23v6P1, A03l.1–12 | Met for printed seam, overlap, rate and moment arguments. Earlier mixed paths and asymptotic jet leads not premises. |
| R12v7M1 | Met §6.7: actual 99 versus elevated 113 clearly separated, not the fixed-ten 98. |
| R12v7M2 / A03l.16 | Met §6.7: weak zero-locus lower contact allowed, upper excluded for scalar. |
| R12v7M3 / A03n.4–6 | Met §§2,4.5: relaxed index estimate; stronger factor regularity unnecessary. |
| R12v7M4 | Partial §§4.1,7: search and split history qualifications kept, original artifacts open. |
| R12v7P1 / A03l.17–17a | Met §§6.6–7: gravity-only diagnostic, distinct floors and weights. |
| R12v7P2 | Met conditionally §6.5: smooth increment, not pure quasifree excitation. |
| R12v7P3 | Met §§2,6.5: precedents [21–25], no priority conclusion. |
| R12v7E1 / A03m.3–3a | Met §4.5: local infimum, not a degenerate minimizing construction. |
| R12v7E2 / A03l.13 | Met §6.7: fixed-ten weak bracket separate from zero locus. |
| R12v7E3 / A03l.14 | Met §6.7: open assignment window and restricted 630/631 threshold. |
| R12v7E4 / A03l.15 | Met §6.7: fixed-ten scalar keeps lower contact only. |
| R12v7E5 / A03n.3a–c | Met §4.5 as sufficient-test exclusions, not a perturbation theorem. |
| R12v7E6 / A03l.18–20 | Met §6.6: 245, 169 and 249 concern different feasible sets. |
| R12v7E7 / A03l.21–23, R23v7P2/E2 | Met §6.6: hull uses replacement probes, no Euler variation. |
| R7, S10a/.2, A03v5-C1, R12-P6.2, R12-P8.4, R23v7P1/E3 | Met technical scope: one synthesis with separate reproducible contacts and assignment evidence, not a competing classification. Catalog status is separate. |
| A03v5-C3 | Met §7: nested coordinate change, not identical arrays before pullback. |
| R9, S10c/.3/.10 | Met: cosmology, no propulsion, P05 or pipeline validation. |
| S10d/.7, S10e/.8, A03v5-C4 notation, R12-P6.3 | Met in substance: residual, line, chart, key and numbered sources. |
| S11a/.1, S10.9 | Open except for text of lower erratum [26]; missing original equations above. |
| S11b.2/.2a–b, A03v5-C2, R12-P6.1 | Met as displayed-equation comparisons only, [15–17]. |
| S11b.2c–f | Decline off-shell, action and clock inference; authoritative edition and variation reconciliation open. |
| S11b.3 | Met §2: Jordan form, not equal signed curvature or focusing tests. |
| S12a, S10.5 | Physics report and independent calculation supplied. Require separate correctness report on these exact bytes. |
| S12b | Signed reduction and recorded order supplied. Clean replay and missing historical artifacts remain open. |
| S12c, R8 | **Hold.** Require independent clean proof replay and a human specialist in quantum field theory on curved spacetime on the state, subtraction, control and inference. No agent approval is peer review. |

## 7. Self-contained independent calculation

Command: `python3 -I -B -` with the following block on stdin, assertions enabled; I executed it in an isolated process, standard library only. Source SHA-256 including final LF `151f7c1ac4b996a07141072c01c1a564e6c1bbecece26717fe832ed70edba68f`. Not a Lean certificate. Assumptions: four dimensions, conventions (1), normal sectional blocks derived above, full Euler assigned, rate one for shape calculations. The mixed frame grid is unisolvent (degrees at most one in $H$ and each derivative of $W$, two in $X,Y$, affine coefficient bases). `geometry` differentiates in hyperbolic tangent, with denominator powers of $Kq$; `d,C` are its square and fourth power. `pos` converts to Bernstein controls multiplied by a common factorial and clears denominators before integer subdivision. Controls certify inequalities, not fitted extrema. Arithmetic is rational except displayed decimals and the two illustrative roots.

`moments` pushes multiplication by the inverse-cube series remainder polynomial onto the arcsine moments. It includes order 142; $|1-q/h|\le3/5$ and the absolute numerator sum times the geometric tail gives error below $10^{-17}$ per mean. The indicated sign and integer comparisons are insensitive to that error (the smallest quoted list gap is above $.002$ and the integer decisions have far more slack). The two 760 upper probes exclude 162247 even at the best weight by their opposite slopes; the other rows use a common point at both ends. The 667 `load` is only the center expression, **not** a certified onset for an extra family. The high rate used for the list test is the lower trial within $10^{-14}$ of the end. The code checks this with an upper exclusion, not a rounded root.

For the simplex, mixed forward differences of total order eight divided by the multi-index factorial recover the top homogeneous coefficients exactly; zero weight contributes zero. Base 32 packs monomials without carry. For varying shape the integer scaling is $4\cdot10^8$ for $K,q$, normalized parameter $2000u/37$. Nineteen nodes suffice for degree at most 18 after cancellation; the squared first-derivative numerator has degree at most 18 before division by $u^2$. The tests on the tail derivative use its square and absolute second derivative through a positive lower witness. Interpolation nodes outside the interval are algebra only. The two probe ratios have degree 26 over 23, so polynomial positivity plus a rational trial gives the brackets; no sampling argument.

```python
from math import comb, factorial, lcm, sqrt, pi, ceil
from fractions import Fraction as F
from itertools import product
# Mixed-frame polynomial identity; varied jet W derivatives independent.
for e,H,X,Y,d,dd in product((-1,1),(-1,1),(-1,0,2),(-2,0,1),(0,1),(0,1)):
    R=[sum(-e*(X+(Y if i*j==0 else 0)) for j in range(4) if j!=i) for i in range(4)]
    D=[-6*dd]+[-6*H*d]*3
    W=Y+2*X; S=sum(R); assert S==-6*e*W
    for a,b in ((0,0),(-1,0),(0,1)):
        rho=3*X-3*b*X**2+a*(3*Y*W-6*H*d)
        N=-2*Y*(1-2*a*W-2*b*X)+2*a*(dd-H*d)
        for i,y in enumerate(R):
            J=2*(D[i]-sum(D))+F(S*S,2)-2*S*y
            K=y*y-F(2*S*y,3)+F(S*S,4)-F(sum(v*v for v in R),2)
            assert y-F(S,2)-e*(a*J/6+b*K)==e*(rho if not i else rho-N)
print('frame: both signs, Einstein and two curvature bases')
# Increasing powers. Keep integer coefficients until a final division.
def plus(*terms):
    v=[0]*max(len(p) for w,p in terms)
    for w,p in terms:
        for i,a in enumerate(p):v[i]+=a*w
    while len(v)>1 and not v[-1]:v.pop()
    return v
def mul(*args):
    v=[1]
    for p in args:
        v2=[0]*(len(p)+len(v)-1)
        for i,a in enumerate(p):
            if a:
                for j,b in enumerate(v):v2[i+j]+=a*b
        v=v2
    return v
def der(p):return [i*p[i] for i in range(1,len(p))]
def ev(p,x):
    y=0
    for j in reversed(p):y=x*y+j
    return y
def divz(p):
    assert sum(p)==0
    return [sum(p[:j]) for j in range(1,len(p))]
def even(p):
    assert not any(p[1::2]);return p[::2]
def pos(p):
    n=len(p)-1
    a=[sum(p[j]*comb(i,j)*factorial(j)*factorial(n-j) for j in range(i+1)) for i in range(n+1)]
    den=lcm(*(x.denominator for x in a));a=[int(x*den) for x in a]
    def test(b,h):
        if min(b)>=0:return
        assert h and min(b[0],b[-1])>=0
        L=[];R=[]
        while b:
            L.append(b[0]<<(len(b)-1));R.append(b[-1]<<(len(b)-1));b=[j+k for j,k in zip(b,b[1:])]
        test(L,h-1);test(R[::-1],h-1)
    test(a,22)
rows=[(680,[1000,-820,485,-446,289,-129],[(2631,26310),(1813,25382)]),
 (760,[1000,-558,223,-195,109,-57],[(2229,31206),(1517,30340)]),
 (821,[1000,-388,101,-88,38,-24],[(1759,35180),(1238,34664)]),
 (616,[1000,-1080,868,-980,1035,-1008,669,-235],[(3282,22974),(2609,F(44353,2))]),
 (615,[1000,-1069,817,-890,898,-850,550,-194],[(2674,22729),(2212,22120)]),
 (3335,[5000,-4349,2757,-2674,2054,-1366,550,-194],[(2540,25400),(2553,25530)])]
def geometry(k,q):
    # T=tanh(ct), all rational denominators powers of d=k*q
    t=[0,1];z=[1,0,-1];Q=[0]*(2*len(q)-1);Q[::2]=q
    D=[k*v for v in Q];D2=mul(D,D);C=mul(D2,D2)
    def dot(p,j):return mul(z,plus((1,mul(D,der(p))),(-j,mul(der(D),p))))
    H=plus((1,mul(t,D)),(-1,mul(z,der(D))))
    U=mul(z,Q,Q,Q,Q);X=plus((1,mul(H,H)),(1,U));Y=plus((1,dot(H,1)),(-1,U));W=plus((1,Y),(2,X))
    Wd=dot(W,2);Yd=dot(Y,2)
    h=plus((4,mul(W,Y)),(2,dot(Wd,3)),(-2,mul(H,Wd)))
    R=plus((3,mul(Y,W)),(-6,mul(H,Wd)))
    assert plus((1,dot(R,4)),(3,mul(H,h)))==[0]
    return tuple(map(even,(D2,C,X,Y,W,h,R,mul(Yd,Yd),dot(Yd,3))))
def moments(k,q,d,X,Y,W):
    # Integrate powers of x against arcsine; push multiplication onto the moments.
    P=[mul(Y,p) for p in (d,X,W)];m=142; deg=max(map(len,P))-1+m*(len(q)-1)
    a=[comb(2*i,i)<<(2*(deg-i)) for i in range(deg+1)]
    h=q[0]*5//8; rem=plus((h,[1]),(-1,q));den=k**5*h**3
    pos(plus((3*h,[1]),(5,rem)));pos(plus((3*h,[1]),(-5,rem)))
    err=F(max(sum(map(abs,p)) for p in P),den)*comb(m+3,2)*F(3,5)**(m+1)/(1-F(3*(m+4),5*(m+2)))
    assert err<F(1,10**17)
    accum=[0,0,0]
    for j in range(m+1):
        for i,p in enumerate(P):accum[i]=h*accum[i]+comb(j+2,2)*sum(v*w for v,w in zip(p,a))
        if j<m:a=[sum(c*a[i+l] for l,c in enumerate(rem)) for i in range(len(a)-len(q)+1)]
    return [F(v,(den*h**m)<<(2*deg)) for v in accum]
left=[];right=[]
for i,(k,q,pairs) in enumerate(rows):
    d,C,X,Y,W,h,R,Y12,Y2=geometry(k,q)
    w=F(W[0],d[0]);y=F(Y[0],d[0]);b=F(sum(divz(Y)),sum(d))
    pos(plus((w,d),(-1,W)));pos(W);pos(plus((y,d),(1,Y)));pos(plus((y,d),(-1,Y)))
    assert b<0 and sum(divz(h))==-4*b*sum(C)
    A,J,D=moments(k,q,d,X,Y,W);M=A/(2*D);L=1/(4*w);pf=J/D
    assert A>0 and D>2*J>0
    a0,a1,a2=(180,129,386) if i<3 else ((200,124,376) if i<5 else (208,131,F(801,2)))
    N0=mul(d,Y);N1=mul(X,Y);lo,hi,cap=(6575,40000,120) if i<3 else ((10000,90000,130) if i<5 else (20000,45000,130))
    P=[];FG=[];loads=[]
    for ui,bi in pairs:
        u=F(ui,100000);B=F(bi)/100000;delta=B*F(9,31)-u
        Fnum=plus((1,d),(2*u,W),(-2*B,X));N=plus((-2,N0),(4*B,N1),(-u,h))
        rho=plus((3,mul(X,d)),(-3*B,mul(X,X)),(-u,R))
        pos(plus((1,Fnum),(-F(lo,10**6),d)));pos(plus((cap,d),(-200*B,X)))
        pos(plus((1,rho),(-1,N)));pos(plus((1,divz(N)),(-F(1,500),C)))
        if i<5:pos(plus((1,rho),(-3*(1-B),C)))
        point=F(1,4);assert ev(Fnum,point)<F(hi,10**6)*ev(d,point)
        assert 300*B*(X[0]+Y[0])>a0*d[0]
        t=F(13,50)**2;assert B*ev(Y12,t)>(y*a1/100)**2*ev(d,t)**3
        assert 100*B*abs(Y2[0])>a2*y*C[0]
        if i<5:
            amax,d1,d2=(210,140,428) if i<3 else (230,133,415)
            assert 200*B*ev(X,point)>(F('106.9') if i<3 else 122)*ev(d,point)
            assert 6*B*w>(F('6.77') if i<3 else F('7.67'))
            pos(plus((d1**2*y*y,mul(d,d,d)),(-10000*B,Y12)))
            for sig in [1,-1]:
                pos(plus((d2*y,C),(sig*100*B,Y2)))
                for m,p in [(6*u,W),(3*B,plus((1,X),(1,Y))),(B,plus((3,X),(1,Y)))]:
                    pos(plus((amax,d),(sig*100*m,p)))
        assert B*pf-u>L and 2*B<1
        P.append(float(4*D*(delta-M)));FG.append(float(1-2*w*delta))
        loads.append(float(F(3*k**4,4*q[0]**4)*(2*y+F(N[0],C[0]))/B))
        if i in (1,2):left.append((u+M)/B);right.append((u+L)/B)
    print(k if i<5 else 667,'tail %.5f zeros %.9f %.9f matter %+.9f %+.9f fg %.6f %.6f load %.6f %.6f'%(b,M,L,*P,*FG,*loads))
    turn=plus((1,q),(-2,mul([1,-1],der(q))))
    pos(plus((1,turn),(-1,[1])))
    if i<5:
        zq=mul([1,-1],*[q]*8);per=[]
        for ui,bi in pairs:
            u=F(ui,100000);B=F(bi)/100000
            null=plus((-2,N0),(4*B,N1),(-u,h));per.append(plus((750000/B,divz(null))))
            nd=plus((-4*B,N1),(u,h));dd=plus((3*B,mul(X,X)),(u,R))
            pos(dd);pos(plus((2,dd),(-1,nd)))
            v=divz(nd);pos(plus((zq[0],v),(-v[0],zq))[1:])
        goal=F(1440000000,162247)
        if i!=1:
            t=F(81,1000) if i==2 else F(0)
            for p in per:assert ev(p,t)<goal*ev(zq,t)
        else:
            def ppm(w):return plus((1-w,per[0]),(w,per[1]))
            mid=F('.738137691947');x0=F('.10562681');w1=F('.738036404');w2=F('.738143418')
            assert ev(per[0],x0)<ev(per[1],x0) and per[0][0]>per[1][0]
            assert ev(ppm(mid),x0)<goal*ev(zq,x0) and ppm(mid)[0]<goal*zq[0]
            for w in (w1,w2):pos(plus((1,ppm(w)),(-F(1440000000,162248),zq)))
            print('760 ppm at trial %.11f %.11f unit 162248'%(ppm(mid)[0]/zq[0],ev(ppm(mid),x0)/ev(zq,x0)))
    if i==0:gap=F(9,31)-F(1,10)-M/F(2631,10000)
    if i==2:
        r=F('55.3353568');u=F(2*N0[0],4*r*N1[0]-h[0]);B=r*u
        pos(divz(plus((-2,N0),(4*B,N1),(-u,h)))[1:])
        print('NEC near trial B %.11f F %.10f'%(B,1+2*(u*ev(W,point)-B*ev(X,point))/ev(d,point)))
        B=F('0.34005052');u=B/F('55.33536');print('821 trial F(1/4) %.9f'%(1+2*(u*ev(W,point)-B*ev(X,point))/ev(d,point)))
    if i==5:
        a=divz(plus((-2,N0)));s=divz(plus((40,N1),(-1,h)));low=-F(a[0],s[0]);high=F('.02574166506898')
        pos(plus((1,a),(high,s)));assert ev(plus((1,a),(high+F(1,10**14),s)),F('.8018077'))<0
        pos(plus((1,a),(low,s))[1:]);print('667 lower %.12f Hessian %.10f upper fg %.9f zero %.14f'%(low,-(a[1]+low*s[1])/s[0],1-2*w*59*high/31,M*31/59))
        for g in [gap,F(9,31)-F(1,10)-M/(10*high)]:
            print('gap %.12f'%g,ceil(80/(62*g)),ceil(55/(62*g)),62*ceil((40/(31*g)-1)/62)+1)
print('joint %.11f %.11f'%(max(left),min(right)),[(v,m,s) for v,m,s in product(range(3),range(24),range(130)) if 0<(n:=124*v+11*m+2*s)<=259 and max(left)<F(36*v-6*m-2*s,n)<=min(right)])
for u in [F(37,2000),0]:print('growing %.10f'%((sqrt(9+4*(F(11,5)-F(57,4)*u))-3)/2))
# Homogeneous degree eight in K,q; joint probing with denominator 100^58.
def cols(k,q,i,divider=100):
    d,C,X,Y,W,h,*_=geometry(k,q)
    def at(p):return tuple(sum(a*x**j*divider**(58-j) for j,a in enumerate(p) if a) for x in i)
    return tuple(at(p) for p in (C,h,plus((2,mul(d,Y))),plus((4,mul(X,Y)))))
def grid(n,d):
    if n==1:yield (d,)
    else:
        for i in range(d+1):
            for sub in grid(n-1,d-i):yield (i,)+sub
orig=[(a,b+[0]*(8-len(b))) for a,b,_ in rows[:5]]
V={}
for j in range(1,9):
    for wts in grid(5,j):
        k=sum(w*v[0] for w,v in zip(wts,orig))
        q=[sum(w*v[1][l] for w,v in zip(wts,orig)) for l in range(8)]
        V[wts]=[x+y for x,y in zip(cols(k,q,[1,40]),cols(k,q,[0,4082063],10**7))]
pol={}
for t in grid(5,8):
    pack=sum(j<<(5*i) for i,j in enumerate(t));a=[0]*16
    for s in product(*(range(n+1) for n in t)):
        if not sum(s):continue
        f=(-1)**sum(s)
        for i,j in zip(t,s):f*=comb(i,j)
        for j,z in enumerate(V[s]):
            for l,v in enumerate(z):a[4*j+l]+=v*f
    for i in t:
        for j in range(16):a[j]//=factorial(i)
    assert a[4]>0>a[5] and a[10]>0>a[11];pol[pack]=a
rat={}
for n,h0 in pol.items():
    for m,g0 in pol.items():
        v=rat.setdefault(n+m,[0]*5);a,b=h0[4:6]
        for i,j in enumerate((0,8,12)):v[i]+=a*g0[j+1]-b*g0[j]
        for i,j in enumerate((6,14)):v[i+3]+=h0[j]*g0[11]-h0[j+1]*g0[10]
assert all(c>0 and 100000*y>4828*c and 1000*j>203*c and s>0 and p>0 and 1000000*s<55335357*p for c,y,j,s,p in rat.values())
print('simplex',len(pol),len(rat),*(min(10**12*a[i]//a[0] for a in rat.values()) for i in [1,2]))
def interp(ys):
    out=[0];base=[1]
    for j in range(1,len(ys)+1):
        out=plus((1,out),(F(ys[0],factorial(j-1)),base));base=mul(base,[-j,1]);ys=[b-a for a,b in zip(ys,ys[1:])]
    return out
P=[];T=[];Z=[];Biv=[];Jts=[]
for n in range(1,20):
    a=37*n;k=400000000
    q=[k,0,0,0,0]
    for j,(l,r) in enumerate(zip([-7400,16180,-2174,-1880,389],[-415,668,5020,-2246,-4027])):q[j]+=100*a*l+a*a*r
    Z.append(plus((1,q),(-2,mul([1,-1],der(q)))))
    u=F(a,2000);B=(1+11*u/5-57*u*u/4)/2
    d,C,X,Y,W,h,R,Y12,Y2=geometry(k,q)
    null=plus((-2,mul(Y,d)),(4*B,mul(Y,X)),(-u,h))
    rho=plus((3,mul(X,d)),(-3*B,mul(X,X)),(-u,R))
    diff=plus((2*u,W),(-2*B,X),(2*B-4*u,d))
    Biv.append([q,plus((1,rho),(-1,null)),plus((1/u**2,divz(null))),plus((1/u,divz(diff))),plus((11,d),(1/u,Y)),plus((11,d),(-1/u,Y)),plus((1/u,divz(plus((2,d),(-1,W))))),W])
    t=F(4,25)
    Jts.append([ev(Y12,t)/u**2-676*ev(d,t)**3,Y2[0]/u-108*C[0]])
    v=cols(k,q,[0,60]);P.append([F(b*2000,a) if i else b for i,p in enumerate(v) for b in p])
    T.append(F((k*k-sum(q)**2)*sum(q)+4*k*k*sum(der(q)),a))
C1,C2,H1,H2,Y1,Y2,J1,J2=map(interp,zip(*P))
for ctrl in (0,F(1,2),1):
    values=[interp(p) for p in zip(*Z)]
    pos(plus((1,[p[0]+ctrl*p[1]+(ctrl==1)*p[2] for p in values]),(-1,[1])))
pos(H1);pos(plus((-1,H2)));pos(interp(T))
def det(a,b):return plus((1,mul(H1,b)),(-1,mul(H2,a)))
den=det(C1,C2);pos(den)
for pair,bar,probe in [((Y1,Y2),'2.1433460348','.058652982448'),((J1,J2),'4.2870891628','.056394980405')]:
    v=det(*pair);f=plus((1,v),(-F(bar),den));pos(f);t=F(probe)
    assert ev(f,t)*10**10<ev(den,t); print('varying degrees',len(v)-1,len(den)-1,'trial %.12f'%(ev(v,t)/ev(den,t)))
for v in zip(*Jts):pos(plus((1,interp(v)),(-1,[1])))
from itertools import zip_longest
for col in zip(*Biv):
    byx=[interp(v) for v in zip_longest(*col,fillvalue=0)]
    d=max(map(len,byx))-1
    for i in range(d+1):
        a=[sum(c*F(comb(i,j),comb(d,j)) for j,c in enumerate(p[:i+1])) for p in byx]
        pos(plus((1,a),(-1,[1])))
print('varying strict blocks',len(Biv[0]))
```

Actual stdout:

```text
frame: both signs, Einstein and two curvature bases
680 tail -6.45576 zeros 0.048686396 0.052054814 matter +0.001305669 +0.006468029 fg 0.519027 0.466335 load 0.586717 0.608286
760 tail -3.65566 zeros 0.056377959 0.064980603 matter +0.006038678 +0.008370005 fg 0.474397 0.438957 load 0.630880 0.641598
760 ppm at trial 8875.34147137647 8875.34147137181 unit 162248
821 tail -2.22237 zeros 0.058797517 0.076696779 matter +0.006682466 +0.007645838 fg 0.448833 0.424634 load 0.576713 0.580878
NEC near trial B 0.34005051752 F -0.0113106470
821 trial F(1/4) -0.011310657
616 tail -11.30966 zeros 0.043073604 0.043138021 matter -0.012183110 -0.006333722 fg 0.607322 0.556153 load 0.496879 0.514591
615 tail -11.71584 zeros 0.047851335 0.043238166 matter -0.011863656 -0.007931216 fg 0.546148 0.513169 load 0.472016 0.485305
667 tail -7.22349 zeros 0.048465274 0.050126804 matter -0.000127720 +0.000128489 fg 0.517804 0.515336 load 0.581043 0.581043
667 lower 0.025131434160 Hessian -0.0153259947 upper fg 0.511317325 zero 0.02546480504278
gap 0.005273565112 245 169 249
gap 0.002046981597 631 434 683
joint 0.25209241554 0.25697201559 [(2, 1, 0)]
growing 0.5460632933
growing 0.6095023110
simplex 495 4845 48287741982 203012711457
varying degrees 26 23 trial 2.143346034852
varying degrees 26 23 trial 4.287089162819
varying strict blocks 8
```
