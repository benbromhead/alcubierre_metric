# A04 / R13 · Independent mathematical correctness review of v7

<!-- review: correctness d7e0f38b0fc82628e1a690cc198587043e9fc55570c9e2f522b265186e36af3f -->

## Abstract and verdict

**Agent verdict: retain the mathematical companion; hold external submission.** I found no counterexample to the stated theorems on these bytes. In the prescribed fourth-order law $\alpha,\beta<0$, the chart proof uses $d=r>0$, whereas the analytic argument works for every $r,d>0$. The tuned center costs $|\alpha R|=6$, $|\alpha\ddot R/R|=1+2r$ and starts with coefficients $-1,-1-2r$. No vacuum turn passes the simultaneous unit tests. For symmetric simple minima the single-bounce result includes both $r=1$ and $r=3$; the paper proves only finite many-turn intervals beyond 3. The shift to a positive Euler coefficient on the exceptional metric requires a **negative radiation residual**, not an ordinary-field realization of the theorem.

I separately support the journal's small-radius infinite-return argument for each fixed $r>3,d>0$, including the open-set, invariant and signed-integral extensions, with an embedding terminology qualification. These are **not** results of the reviewed paper or the certificate. I obtain extra tests below: large wrong-sign asymmetry destroys the single-bounce conclusion, and the conditional positive-addition hypothesis actually forces decay of the Wick increment on the full exceptional orbit. Independent calculations include 540 exact free jets, variational return derivatives at $r=3.1,4,10,100$, and 120 biased or unbiased returns at $r=4,d=1,Z_0=10^{-7}$. Samples are not certificates. This is one correctness assessment, not physical or human sign-off.

## 1. Evidence and conventions

[Manuscript](open-vacuum-bounce.md), SHA-256 `d7e0f38b0fc82628e1a690cc198587043e9fc55570c9e2f522b265186e36af3f`. Equation numbers and references [1]–[21] retain **its** numbering. Later evidence is not read back into it. Request locks (SHA-256 prefixes): [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [011:70,73,80](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L70), [012:71](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L71), [029:8](../../logs/029-draft-and-request-reconciliation.md#L8), [07:00 closeout](../../logs/20261230T070002Z.md#bounce-review) `d88f7d9969f5` and [08:00 comparison](../../logs/20261230T080002Z.md#open-radiation-comparison) `2518270b463b`. The 22:00 locks are specified separately in §5 below.

| Symbols | Meaning in this report |
|---|---|
| $a,t,H,\eta,\lambda$ | radius, cosmic time, $\dot a/a$, conformal time, affine parameter with $d\lambda=a\,dt$ |
| $\sigma,r,d,K,m$ | $\sqrt{-\alpha},\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r)$ |
| $s,h,p,q,U$ | $t/\sigma,\sigma H,h',p',(\sigma/a)^2$; prime denotes $s$ differentiation |
| $D,E,A,\mathcal W$ | $h^2-U,p+U,2D+E=\sigma^2 R/6,D(A-D)$ |
| $L,F,V,f,F_{\rm eff}$ | constraint, evolution RHS, auxiliary function (9), $1+2A$, $f+2rD$ |
| $Z,w,v,I$ | $1/U,(\log a)_\eta,w_\eta,I_a$ in (20); $Z_b=1/U_b$; $y=p_T/U_T$ |
| $x,i,\mathcal L,\mathcal B,k_0$ | return-section $Z,I$, log squared-radius increment, scaled increment of $I$, $-\mathcal L_i(0,0)$ |
| $\kappa,U_c,N_c,Z_c,b,t_B$ | exceptional rate squared, central $U$, their sum, squared sech in (22), $\widetilde\beta/\sigma^2$, $b/(1-r)$ |
| $\mathscr I, C_{\rm rad}, W_\varphi$ | affine null functional, geometric radiation coefficient, scaled Wick-square increment |
| $G,T^Q,Q_s$ | total, prescribed local tensor, equal positive scalar-coefficient tensor; difference of total and chosen term is a **residual** |

## 2. Off-shell reduction, tails and full geometry

**Free jets, not a Friedmann equation differentiated through zero.** At a point rescale spatial coordinates by constants giving unit metric there. In units $\sigma=1$ let $u_0=\sqrt U$. Apart from symmetry the connection is $\Gamma^0_{jj}=h,\Gamma^j_{0j}=h$ (spatial $j$), $\Gamma^1_{aa}=-u_0,\Gamma^a_{1a}=u_0$ for transverse indices $a=2,3$. Spatial derivatives of the transverse metric factors do not disappear in these coordinates. The calculation in §9 retains them, contracts all 16 entries and checks the full curvature square. Independently the mixed Ricci eigenvalues are $3(D+E),3D+E$ (latter triple); the scalar Hessian has mixed diagonal $-6A'',-6hA'$ with the latter triple. In particular the third tensor's **covariant** density is $-3D^2$, not $+3D^2$. For free $j_0=q'$ I get residual density $3L$ and spatial pressure $-3L-2(j_0-F)$, $L'=2h(j_0-F)$. Thus no branch can be selected from $L'=0$ at a turn alone. Evolution comes from the null sum, equivalent there to $A''=-F_{\rm eff}E$. All coordinate checks in §9 use exact small integers (divisions are exact); after substitution the separate degrees in $(h,p,q,j_0,\sqrt U,r)$ are bounded by $(4,2,1,1,4,1)$. Only three values of $\sqrt U$ are used for the final identities, whose dependence is even, of degree at most two in $U$ after the connection contraction. No claim of a formal differential-geometric proof by sampling.

**Attempt to lose the tails.** The positive solution of $KU_b^2-U_b=d$ obeys $KU_b>1$. At the zero jets $h'''=2d+U_b$, so reversal gives a quartic minimum with relative coefficient $(2d+U_b)/24$. Taking $U_b=1$ forces $d=r$. On strict outward entry $h>0,U\le U_0<U_b$, the extra term in (14) is at least $(U_b-U_0)d/U_b>0$. This forbids the first zero. Differentiating $V$ cancels the $hq$ and $h^2p$ terms, leaving (10) with square $((r-1)U-6p)^2/6$, including at $r=1$. On finite intervals the linear upper bound controls $rh^3,p^2/h$ and hence $q,\ell$ through $V$ and integration; the clamped Picard bound uses the chosen horizon, not a circular exit time. For uniform control, $1/V\le h/[(U_b-U_0)d/U_b]$ and $U'=-2hU$ make the positive part of $(\log V)'$ integrable. Hence $h$ stays away from zero, $U$ decays exponentially, and (10) gives $p\in L^2$. Bounded $q,q'$ force $p,q\to0$ in that order. The unique positive limiting magnitude solves $h_*^2+rh_*^4=d$. Solving for $q$ only on this late tail gives characteristic polynomial $(\mu+2h_*)(\mu^2+3h_*\mu+1+2rh_*^2)$, stable even with repeated roots; shrinking the exponent absorbs Jordan factors. This supplies integrability of the rate error and positive exponential prefactors, not merely a limit of $H$. No $d=0$ continuation follows.

At the quartic point $L_U=2KU_b-1>0$. The two strict entries and $q'>0$ persist on a compact central interval. For $h=q=0,p=+\epsilon$ with $KU^2-U=d+\epsilon^2$, $p$ is minimized there at zero; a relative tube around the displaced datum has a unique transverse crossing. Replacing the slope by $-\epsilon$ reverses the central crossing, forcing two others; a fourth zero would force $h'''=0$. Thus openness is neither centered on the degenerate datum nor an inhomogeneous stability theorem.

**Extension tests.** $e^{-x_{\rm hyp}}$ ranges over the entire positive half-line. The map of §5 pulls back Minkowski to the conformal product times the squared half-space height, but its larger wedge is not an isometric extension. On full $\mathbb H^3$, causal projections have unit conformal speed bound; finite interior time gives an endpoint, and compact closed balls give compact diamonds. The chosen null generator travels a minimizing spatial geodesic; $\eta-x_{\rm hyp}$ increases strictly for every absolutely continuous future timelike competitor. On the complete branches $a$ has a positive floor. Conserved norm $P_0$ of $a^2$ times spatial velocity bounds spatial speed by $P_0/a^2$ and $\dot t_{\rm aff}^2=P_0^2/a^2-g(c',c')$ bounds time speed (here velocities are affine). This prevents finite affine escape of position **and** velocity, including spacelike turns. Only now does [9] give same-dimensional $C^0$-inextendibility. Any artificial time restriction with regular endpoints can be continued, and excising spatial points can destroy the endpoint argument. Neither implies a conclusion for a hemisphere or a non-FRW proper subset.

Finally the null element is $-2E\,d\eta/\sigma^2$; bounded $E$ and finite conformal duration give absolute convergence on the complete orbits. Integration of $d(H/a)/dt$ with the endpoints vanishing independently yields (4); the open $a^{-3}$ bulk term is strictly positive before multiplication by $-2$. No principal value, no pointwise replacement, and no use of a general convergence claim in [1].

## 3. Theorem 2, failure attempts and both sharp constants

With $w=h/\sqrt U$, $v=(p+h^2)/U$, $w_{\eta\eta}=(q+4hp+2h^3)/U^{3/2}$, differentiating the remainder gives $U^2 I_\eta=2L+U+h^2+q'-F$. The off-shell (20a) is checked independently below. Consequently the reverse transformation has $(L-d)'=-4h(L-d)$ and hence preserves all equations, including at repeated turns. Before $Z_b$ on an expanding segment, $U_b\le U\le U_T$, $V$ is bounded above on bounded time intervals and $p^2+h^2+rh^4/3\le h\max(V,0)+KU_T^2$. This bounds $h,p$; (10) then bounds $V$ below and controls $q$. Finite conformal time here costs bounded cosmic time. A hit of $Z_b$ must have **positive** expansion to invoke (14) a moment later.

* $0<r\le1$: before $w=1$, $D\le0$. Set $B_a=A+U_b$. The difference $p_T^2-(U_T-U_b)^2=(U_T-U_b)[rU_T+(K+1)U_b-1]$ is positive, so $B_a(0)>0$. While $B_a\ge0$, $B_a''+3hB_a'+B_a\ge2d+U_b-rU_b^2/2>0$. With $q(0)\ge0$ the comparison $B_a'\cos s+B_a\sin s$ starts nonnegative and has positive derivative at a zero, since there $B_a'\le0$ and $h\ge0$. Thus $B_a/\cos s$ cannot decrease before $T_b=\pi/(2\sqrt{2U_b})<\pi/2$, **still strict at 1** because $d>0$. Then $Z''=2+2(B_a-U_b)Z>0$ below the target. The positive sine kernel for $Z''+2U_b Z$ forces a hit by $T_b$ or a prior $w=1$.
* $1\le r\le3$, $y<1$: the convex chord gives $\tfrac12\log(Z_b/Z_0)\le y^2\log 2/2<2y/3$. Up to the first event $w_{\eta\eta}+3w\ge0$; the sine lower bound remains positive before its first zero and contributes $2y/3$ by then. For $y\ge1$, $(I-Z)_\eta=Z(1-w)^2+2dZ^2$ yields the integrated lower polynomial $y^2+(2r-2-Z_0)w^2+(1-r/3)w^4$ for $v^2$ **only while $v>0$**. Even at $y=1$ the quadratic coefficient exceeds $-1$ because $dZ_0^2>0$. Thus no first stall on $[0,1]$ in $w$. At $r=3$ the quartic vanishes but is unnecessary. For all $r\le3$ a first hit of one from below gives $v\ge0$ and (20a) forces $v_\eta>0$ thereafter up to the radius hit since $Z_b<K\le4$ and $dZ^2>0$. Reversal supplies the other end with reversed asymmetry sign.
* $r>3$: at $Z=I=0$ the even oscillator's squared speed at $w=1$ is $8r/3$ and its positive root is simple. Turning time is finite, the force reverses the motion, and the successive crossings are transverse. Smooth dependence on any **fixed** number of periods preserves alternating extrema with $0<Z<Z_b$ for small positive $Z_0$. This proves exactly the finite assertion in v7, not a uniform-in-time statement. See §5 for the separate result.

**R13v7M1 — keep the asymmetry qualification (counterexample to strengthening).** For *any* fixed $r,d,p_T>0$ take $q(0)=-1/\epsilon$ on the same turn section. In time $\tau=s/\epsilon$ set $H_0=h/\epsilon,Q_0=\epsilon q$. Then $dH_0/d\tau=p$, $dp/d\tau=Q_0$, $dQ_0/d\tau=\epsilon^2 F$, $dU/d\tau=-2\epsilon^2 H_0U$. The RHS is smooth through $\epsilon=0$ because $hq=H_0 Q_0$. The limiting $H_0=p_T\tau-\tau^2/2$ has a transverse downward zero at $2p_T$. It persists for sufficiently small positive $\epsilon$. This includes optimizing turns at both threshold ratios: arbitrary local $q$ cannot yield an unconditional single-bounce theorem. It says nothing about the later fate of that asymmetric orbit. No change required to v7.

**Sharpness.** Since $F_{\rm eff}=2p-\sqrt{1+4K(d+p^2)}<0$, maximizing gives $rp_T^2=d+1/(4K)$, $U_T-p_T=1/(2K)$, value $-\sqrt{4rd+r/K}$ and $f=r/K$. For $r>3$ on these data $1/2<y<1$ and the required gain is at most $y\log(1+1/r)/4$. Before $w=1$ or the hit, $v\ge y$ by the nonnegative bracket and $I\ge0$ for zero asymmetry; $I_\eta\le2K$ gives $v_\eta\le6Kw$. Thus reaching one costs at least $1/(1+\sqrt{1+6K})>1/(4r)$, too much. This proves symmetric global attainment for every ratio, not that the optimum locates an orbit minimum. The active scalar and second derivative there are $3m/K$ and $2m(1+4Kd+rp_T)$.

For the mixed amplitude divide by $U$ and write $T_T=\max(6|1-y|,3r|y|,r|y-2|)$. Since $U(K-y^2)>1$, the case $|y|\ge1$ costs more than three. Otherwise $(K-y^2)/T_T\le(1+y)/6+1/\max(3|y|,|y-2|)$; the RHS increases up to $1/2$ then decreases, maximum $11/12$. For $r=2,y=1/2$ the turn cost is $3U_T\to12/11$ as $d\downarrow0$. For every $d>0$, (21) gives $1<U_T/U_b<12/11$ and entry follows also from the sine argument. Active scalar and second-derivative limits are $24/11,54/11$. No zero-constant orbit, orbit supremum or joint smallness is supplied by this infimum.

## 4. Trace, energy and the assignment comparison

**Cutoffs.** In active squared length $m\sigma^2$ a quartic center has scalar amplitude $6mU_b>3$, first derivative zero and relative second cost $m(1+2d/U_b)>1$. The tuned scalar variation length is $\sigma/\sqrt{1+2r}$. At *any* turn, passing even the scalar unit amplitude forces $m|p-U|\le1/6$; $mU>1/2$ and $rU=1+2(p-U)+[(p-U)^2+d]/U$ imply $mE>5/6$ and $-F_{\rm eff}\ge rU>2/3$. Therefore $m|A''|>5/9>|A|$, including a scalar zero. On any full sign-changing orbit a finite relative first derivative bound would propagate a zero identically. This is not a claim that each test fails independently at every turn. At the tuned center $E$ is a strict local minimum, so using it in place of the global denominator does not prove an estimate for $D_2$. With $C_P\ge\sup|p|$ the quartic minima obey $1-2U_b-2C_P\le\min f\le1-2U_b$ and $1-2KU_b-2C_P\le\min F_{\rm eff}\le1-2KU_b$; tail limits imply attainment. At $r=100$ I sample $f\simeq-15.1903$ despite center $-1$. At $r=1$ I recover the reported grid ratios on $[0,10]$; my trace evolution and its constraint drifts are not the manuscript's integrator.

**Identification.** At fixed constant, tail $\Box R\to0$ and nonzero Euler limit fix $\beta$, central zero Euler and nonzero box then fix $\alpha$ on the quartic orbit. With a changed constant, the opposite early versus like late signs of the differences in $(R,E_4)$ give a nonzero finite three-time determinant persisting near that datum. At a symmetric optimizer $\mathcal W''/E=(4-2r)p_T^2+(2/K-1)p_T>0$ for $r\le1$, so the early test cannot simply be copied.

For an arbitrary interior minimum, $E>0$ nearby and a static interval contradicts $q'=2d+U$. Hence $D$ varies and constant $A$ is incompatible with the original trace. Any second triple gives $\mathcal W=\kappa A+\kappa_0$ since the trace expresses the box through $1,A,\mathcal W$. Put $y_c=D-\kappa$, $k_c=\kappa^2+\kappa_0$. Integration gives $y_c^2-k_c=M_c U^2$ without dividing by $y_c$, and $M_c=0$ would make $D$ constant. Where $y_c\ne0$ varies, $E=-y_c+k_c/y_c$; the term multiplying $U$ in the trace is $4E[(EA_D)_D+A_D]=12k_c(y_c^2-k_c)^2/y_c^5$. Nonzero $k_c$ would make $(y_c^2-k_c)/M_c$ a rational square on an interval and hence identically, impossible even for negative $k_c$ by complex simple zeros. Thus $k_c=0$, $y_c$ never vanishes, $p+h^2=\kappa>0$ by uniqueness at the minimum. The cosh solution follows. In $L$ the two nonconstant coefficients divided by $N_c$ are $2(1-r)\kappa-1$ and $rN_c+U_c-3\kappa$; their vanishing gives exactly (22), and continuity through the isolated zero of $h$ proves the converse. The offset $U_c-p=1/K$ is not the optimizer's; the mixed curve has wrong ratio. The cosh scalar has flank zeros, central active amplitude $6/K$, second cost $8\kappa^2$, and exact minima $(\min f,\min F_{\rm eff})=((r-1)/K,-2\kappa)$.

**Changing the split.** The trace fixes $\bar\alpha=b+r-1$ and $\bar d=\kappa-b\kappa^2$, but the residual density divided by $3/\sigma^2$ retains $-(1-r)(b+r)E^2$. Only $b=-r$ pays zero radiation. For $b>0$ the cost is $48(1-r\omega)/(3-r)^2$ with $\omega=\bar\alpha/b\le1/2$ for nonnegative matched constant. Its derivative at fixed dimensional coefficients has sign $2-(3+r)\omega>0$, giving the **open** interval $(16/3,12(1-\omega))$. At fixed original geometry instead, minimizing the two affine coefficients over center and tails gives (26), the smaller of $(3r-1+2b)/K$ and $3(1-t_B)$; maximization gives $3K/(5+r)$ at $4/(5+r)$ in $t_B$. A tail infimum need not be attained. With null weight $\sqrt{U_c Z_c}\,ds$, the quadratic-to-linear $E$ moment is $3N_c/4$. Thus $\mathscr I[G]=-\pi N_c\sqrt{U_c/\kappa}/\sigma^2$ and the alternative **local** ratio is $(1-2r-3b)/K$. It is negative for the unshifted matched lists, making the local integral positive. Requiring a negative integral and a positive floor yields exactly (28): $1/5<r<1/2$, $\max(0,(1-3r)/2)<b<(1-2r)/3$. The floor is strictly below $(5r-1)/(3K)$, with supremum $1/3$ approached along $b=(1-2r)/6$. Cost is strictly above $48(1-r^2)/[(1-2r)(3-r)^2]>480/49$; the endpoint is approached by taking $r\downarrow1/5$ and the midpoint of the allowed $b$ interval. Neither 6 nor $51/11$ nor a positive weighted mixture suffices.

**Fields and units.** In $\hbar=c_{\rm light}=1$, geometric stress is $8\pi G_N$ times physical stress, $\ell_P^2=G_N$. The inverse variation of the full square is $-H^{(1)}$, giving $+2\zeta H^{(1)}$ in physical stress, $\Delta\alpha=-96\pi G_N\zeta$ (half for half action); Euclidean $\zeta_E=-\zeta$ from both factors of $-i$. Metric action coefficient $-\alpha/6$ is positive in the original law. Per $\ell_P^2/(360\pi)$ the box/Euler weights for real scalar, Dirac and Maxwell are $(1,1),(6,11),(-18,62)$ or $(12,62)$ in the dimensional vector scheme. Weyl counts half a Dirac. Neither this shift nor a traceless difference reverses Euler sign. Matching only the magnitude with $N_E=n_s+11n_D+62n_v$ gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$, $\ell_P^2(|R_b|,\Lambda)=(2160\pi r U_b,1080\pi rd)/N_E$; at unit tuned inputs about $0.0297$ Planck lengths and $6786$ Planck scalar units. At fixed $\Lambda$ the first-order vacuum reduction instead gives $H^2=a^{-2}+\Lambda/3+\beta(\Lambda/3)^2>0$ at weak correction. It cannot produce this turn.

For positive Euler matching the unshifted count condition becomes $n_s+n_D\le98n_v$ or $38n_v$. In Planck units the alternative $\sigma^2$, limiting $H^2$, and matched $\Lambda$ are respectively $N_E(1-\omega)/[360\pi(1-r)]$, $180\pi/[N_E(1-\omega)]$, $270\pi(1-2\omega)/[N_E(1-\omega)^2]$. One $-18$ Maxwell gives $9\pi/4$ for the second. For $\bar m=\max(|\bar\alpha|,b)\ge(1-r)/2$ the scalar supremum is $12\bar m\kappa\ge3$, center relative second cost $8\bar m\kappa^2>1$, end mixed cost $\max(6|t_B-1|,3t_B/2)\ge6/5$ with equality at $4/5$. Differentiating $Z_c$ gives absolute derivative maxima at $2/3$ and 1 in $Z_c$, hence exact $D_1=4\sqrt{\bar m\kappa}/(3\sqrt3), D_2=2\bar m\kappa$. Large counts do not remove these costs.

**Assignments and energy ledger.** Entries apply globally (failure somewhere suffices); “sat” includes equality. For an isotropic tensor test $\rho+P$, then also $\rho$, $\rho-|P|$, and for SEC both $\rho+P$ and $\rho+3P$. No sign of a residual by itself identifies quantum matter.

| Tensor and regime | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Original $-\Lambda g$; matched positive constant alone | sat | yes | yes | no |
| Zero constant; zero first correction | sat | yes | yes | yes |
| Original total, local term, signed first and third corrections, each (also finite-turn examples and §5 below) | no | no | no | no |
| Alternative total, negative radiation, residual including it, local term, local plus radiation, signed third, each | no | no | no | no |
| Alternative signed first, $\bar\alpha<0$ or $\bar\alpha>0,r>1/3$ | no | no | no | no |
| Alternative signed first, $\bar\alpha>0,r\le1/3$ | yes | yes | yes | no |
| Equal scalar $Q_s$ | yes | yes | yes | no |
| $Q_s+T_{\rm rad}$, finite square on RHS, residual against that assigned sum, each | no | no | no | no |
| Comparison Einstein negative radiation and its total, each | no | no | no | no |
| Independently realized quantum-state stress on the witness | unknown | unknown | unknown | unknown |

In scaled units the original tuned center gives $(\rho,\rho+P)=(-3,-2)$ for total and $(-3-3r,-2)$ for local. Third correction has $-4rUE$ null sum at minima. The first has $-2(1+2rD)E$, negative where $D>0$ rises during expansion; no inference from the center alone. In finite recollapse examples $v<-1$ at successive fixed maxima for small enough data, so $E<0$ there. Alternative residual null sum is $-4(1-r)(b+r)E^2$, local and third are negative late, and the first has null and strong combinations $4\bar\alpha E(\kappa-rE),-6\bar\alpha r E^2$; where $\bar\alpha>0,r\le1/3$, its density $3\bar\alpha E(2\kappa-rE)$ gives $0\le\rho+P\le2\rho$. For $Q_s$, the scaled pair is $(3b[\kappa^2+(1-r)E^2],4b(1-r)E^2)$; adding radiation leaves $-4r(1-r)E^2$ as null sum, ratio $3r/K$ rather than (27). Moving the finite term to gravity changes the derivative to $f_g=1+2(1-r)A$, minimum $(3r-1)/K$, limit 3. At $r=1/3,b=1/12$ the net floor is $1/8$, local ratio $1/16$, assigned ratio $3/4$, gravity minimum zero, radiation cost $45/2$, and central Wick increment at least $15/16$ under the stated positive-addition hypothesis.

**R13v7M2 — optional strengthening of §6.9, not a state theorem.** Direct variation of $-R\varphi^2/12$ gives the sign in §6.9. The two $\mathcal H\partial_\eta V_\chi$ and $\mathcal H^2V_\chi$ pairs cancel, so $T_\chi+J_\chi-V_\chi=2C_{\rm rad}/(8\pi G_N)<0$. Positivity gives $V_\chi\ge2|C_{\rm rad}|/(8\pi G_N)$, $W_\varphi\ge|C_{\rm rad}|/(3a^2)$, and at the center the excess over $\widetilde f$ has numerator $3-2r+3r^2+2Kb>0$ over $K(3-r)$. In fact smooth positive covariance also implies $|\partial_\eta V_\chi|\le2\sqrt{V_\chi T_\chi}\le2V_\chi$ by the field/derivative two-by-two minor (or Cauchy–Schwarz across fields). The full cosh orbit has **finite** conformal duration, so $V_\chi$ is bounded from any interior value and $W_\varphi\propto V_\chi/a^2\to0$ at both ends. Thus both zero crossings of $f_g-W_\varphi$ follow without an extra tail assumption in exactly this class. Not true by this argument for an arbitrary difference, absolute Wick value or response kernel. The weaker conditional statement in v7 is correct.

## 5. Separate journal attack: R13v7E1, A15.19–19g

[22:00 journal](../../logs/20261230T220002Z.md#infinitely-many-turns-in-finite-proper-time), **only bytes 1–7223** SHA-256 `ec64818d36541b12557830a161c509c6b4a66dba2545ec8a29f8cda03d6a65d3` and **7224–10090** `a102cf48216f636a8bc6a0043a7ba97a8ae7380b13af285aa8940f319234c164`, inclusive. No later material or manuscript incorporation assumed.

**.19 / .19a — section and drift.** Write $A_0=2(r-1),c_0=(r-3)/3>0$. Differentiating $v^2-K+Z+dZ^2-(A_0-Z)w^2+c_0w^4-2Iw$ cancels first the $v$ terms and then $2w[Z(1+2dZ+w^2)-I_\eta]$, without dividing. Section speed is positive $\sqrt{K-x-dx^2}$, independent of $i$. Thus the section remains regular at the formal boundary $x=0$, not a spacetime. The base oval has two simple real roots and no separatrix. Compact continuous dependence and transverse implicit hitting times on the first downward and next upward sections give a smooth return map, with no extra zeros by separation on the complement. Extending the polynomial flow to slightly negative $x$ justifies ordinary smooth Taylor estimates. The exponential and integral formulas yield $x_+=x e^{\mathcal L}$ and $i_+=i+x\mathcal B$ with $\mathcal B(0,0)>0$.

I checked the drift both by analytic factorization and by varying the actual oscillator, not finite differencing the journal's elliptic expression. Put $\Delta=\sqrt{A_0^2+4c_0 K}$ and let the real roots be $m_0\pm l_0$. Both root derivatives at zero equal $1/\Delta$; reflection changes $m_0$ to $-m_0$ and leaves $l_0$ and the positive quadratic offset unchanged. With $b_0=(\Delta-A_0)/(2c_0)$ at zero, $w=m_0+l_0\sin\theta$ differentiates the integrand to $(b_0-l_0^2\sin^2\theta)/[\Delta(b_0+l_0^2\sin^2\theta)^{3/2}]$. Both legs and the log **squared** radius give the factor four. Reflecting and integrating the derivative of $\sin\theta\cos\theta/\sqrt{1-t_0\sin^2\theta}$ reduces the sign to $2E_{\rm ell}-K_{\rm ell}$ at $t_0=(1+A_0/\Delta)/2>(2+\sqrt3)/4>0.93$. The normalized opposite difference starts at $-1$ with positive coefficients; $3t_0/4+15t_0^2/64+35t_0^3/256>1$ already at $.93$. Hence $k_0>0$ for every fixed $r>3$. As a check, the variational solution $\xi_{\eta\eta}=(A_0-6c_0w^2)\xi+1$ from zero jets gives $\mathcal L_i=2\int\xi\,d\eta$ (zero boundary term). Results in §9 reproduce the signs and magnitudes, with $\mathcal B(0,0)$ extremely large near 3. There is no uniform usable small-radius threshold in this calculation.

**.19b / .19c — no unproved passage from finite to infinite time.** On a single sufficiently small rectangle let $B_-\le\mathcal B\le B_+$ with $B_->0$ and $\mathcal L\le-k_0i/2+C x$. Then $Y_0=x e^{-Ci/B_-}$ decreases by at least a constant times $ix$ per step since $1-e^{-k_0i/2}\gtrsim i$ there. For a prefix **including a putative first exit as endpoint**, the starting $x$'s are $O(x_0)$, $\sum ix=O(x_0)$ and $\sum x\le(i_{\rm end}-i_0)/B_-$. Therefore $i_{\rm end}^2\le i_0^2+C_1 x_0(1+i_{\rm end})$. This controls even the exit value, which bounds $x_{\rm end}$ by the exponential undoing of $Y_0$. Small initial data exclude exit; after the first return $i\ge i_1>0$ gives geometric decay (data-dependent). For $i_0=0$, $\sum(i^2x+x^2)=O(x_0^{3/2})$ from $\sup i=O(\sqrt{x_0})$ and the prefix bounds. Telescoping both increments gives $i_\infty^2=2\mathcal B(0,0)x_0/k_0+O(x_0^{3/2})$ and $x_+/x\to\exp\mathcal L(0,i_\infty)<1$. A large constant in this asymptotic is consistent with the observed bias. No basin boundary or phase stability follows.

**.19d / .19e.** Return times stay above and below positive constants and $Z/x$ is uniformly comparable to one within each. Thus conformal time is infinite but cosmic and affine lengths, proportional to $\int\sqrt Z\,d\eta$ and $\int Z\,d\eta$, are finite. The two extreme subsequences have $\sigma^2 R=6(v-1)/Z$ with $v\to\pm\sqrt K$, so scalar amplitude diverges along extrema, not uniformly through scalar zeros; both coefficients go to $-\infty$ along maxima. The first-rate obstruction and energy failures in §4 apply. The null geodesic remains achronal on every segment but is incomplete. Reversal maps $(w,v,Z,I)$ to $(-w,v,Z,-I)$. For each fixed sufficiently small symmetric datum the **first** return in each outward orientation enters the strict $i>0$ trapping region. Both strict tests persist for either sign of a sufficiently small initial perturbation. Off-section data reach the section by the implicit function theorem since $p_T>0$ and $L_U=2KU_T-1>0$ gives regular constraint coordinates. This is relative openness, not a uniform tube as $x_0\to0$.

**R13v7M3 — .19f terminology, not a dispute of the invariant test.** Say “a same-dimensional smooth isometric embedding **onto a proper open subset** of a connected $C^2$ Lorentzian spacetime”, not “a proper smooth isometric embedding” if proper could mean inverse images of compact sets are compact. The latter already has closed image. Indeed $\sigma^4 Z^2 R_{abcd}R^{abcd}=12[(w^2-1)^2+v^2]$ since $D+E=v/Z$. On the reference period $w^2=1$ forces $v^2=8r/3$; compactness and continuous dependence (normalize time by the positive return duration) give a uniform positive lower bound on nearby full periods. Uniform divergence follows. Broken timelike reachability allowing either time orientation is an open equivalence class by local common futures, so connectedness supplies a finite broken timelike path to an exterior point. Its first exit has a final interior timelike piece. A finite conformal limit there gives a spatial Cauchy limit in full hyperbolic space and hence an interior endpoint, a contradiction. An infinite limit contradicts curvature continuity. This establishes the scoped $C^2$ obstruction, not a $C^0$ result by [9].

**.19g — signed truncations.** The integrand is $-2(v+1-w^2)/(\sigma^2 Z)$ against $d\eta$. Uniformly bounded derivatives give fixed-length windows of opposite strict signs about the two crossings; each sign contributes at least a constant times $1/x$ in absolute value per return. Both masses diverge. Since $(w/Z)_\eta=(v-2w^2)/Z$, complete cycles give the strictly negative bulk stated there. No signed Lebesgue integral or complete-line violation follows.

**R13v7M4 — independent strengthening, not needed in .19g.** Even the arbitrary one-sided improper truncation tends to $-\infty$ after shrinking the small-data range, despite both masses being infinite. On cycle $n$, $|w/Z|\le M_0/x_n$ and $\int_{\text{cycle }n}(1+w^2)d\eta/Z\ge a_0/x_n$ for fixed $M_0,a_0>0$ on a preliminary rectangle. Choose an integer $N>2M_0/a_0$, then shrink the rectangle so $|\mathcal L|<(\log2)/N$ and apply trapping there. On every late cycle the previous $N$ full cycles each contribute at least $a_0/(2x_n)$, dominating even the worst boundary term $w/Z$. The remaining partial-cycle bulk is nonnegative. Multiplying by $-2/\sigma^2$ proves the assertion for any late cutoff; reverse for the past. This additional estimate is not asserted by the journal and should be checked separately before transfer.

## 6. Primary equations and adjacent comparisons

I opened the primary texts at the indicated equations. Numbers below link to those editions, not to summaries. The sign conventions that matter are the actual contractions, not the names of the tensors.

* [1, published p. 083530-2, theorem, n. 1 and (6)](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2) and [v2 p. 2](https://arxiv.org/pdf/2510.13971v2#page=2) use positive $C^2$ nonstatic, bounded-invariant, null-complete flat/open FRW and $d\lambda=a\,dt$ up to scaling. [2, v2 pp. 4–6, (2.1)–(2.6), Theorem 1, (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=5) uses complete slices, $a>0$ on $\mathbb R$ and both affine ends; a joint lower limit need not give an integral. [9, v4 p. 1 Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1) requires time orientation, smoothness (at least $C^2$), global hyperbolicity and timelike completeness. [8, v2 pp. 2–3 Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2) concerns *self-consistency*, sub-Planck curvature and a complete achronal line, not every conserved tensor with the same trace.
* [5, v1 pp. 6,9,14–16, (2.1), (2.13a,b), (2.14e), (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9) has our expanded first, opposite third and positive third weight in the stress. Closed de Sitter has no open turning slice. [10, v1 pp. 7,12–16,18, (2.3)–(2.5), (3.3)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=13) has a positive printed variation prefactor versus [5]'s minus; use expansions. Opposite third on the left implies $\hbar\alpha_3=-\beta$. Their (3.8) assumes nonzero speed; the minus radiation correction in (3.12) does not expand to the plus in (3.14). No journal erratum inferred or used. [15, scan p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes perturbatively selected and unrestricted dynamics. [16, v2 pp. 2–3, (6)–(9), text after (9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=3) uses a positive derivative, a Hessian test, opposite flat scalar sign and no extra Euler tensor. Do not import that focusing theorem through a zero of $f$.
* [6, v3 pp. 2,4,7, (1)–(2), (7), (23)](https://arxiv.org/pdf/1301.5002v3#page=7) normalizes flat stress to zero and removes type D; the bracket in (23) is twice raised $H^{(3)}$. Hence $\beta=2(8\pi G_N)a_4/(4\pi)^2$. [7, v2 pp. 3–4,10, §5 and pp. 36–37, (1.1), after (3.24), (C.31)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=37) supplies $1/3\le a_4/c_4\le31/18$ and $c_4=\pi^4 C_T/40$; positivity needs the nonzero two-point normalization. Use the unitary parity-preserving unique-stress class, and finite central charge and clustering for the cited free structures with higher spins, not (3.24) for infinitely many currents.
* [14, v4 pp. 6–8 n. 2, (2.3)–(2.16), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): positive Euclidean signature and sphere curvature, real scalar/Dirac/vector weights and $+12$ rather than $-18$ explicitly in the dimensional prescription. Their full Euclidean term shifts the Laplacian coefficient by $+12\zeta_E$. I inspected the typeset (2.14): the printed $3b_{\rm E}/b'_{\rm E}$ for Euclidean radius $b_{\rm E}$ does not follow from (2.15); expansion gives $3b'_{\rm E}/b_{\rm E}$. Use direct conservation. Equatorial continuation is closed.
* [3, scan pp. 10–11, (1)–(6), (8), (10), (12)–(15), (18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2) SHA-256 `5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74`, visually checked. Signature $+---$, opposite source sign, conformal time, fourth derivatives removed. With $\bar a^2=180\pi a^2/G_N$ and $C^2-1=a^2X$ in their variables, (12) gives $3X=3\widetilde\beta X^2+C_{\rm rad}/a^4$ and pairs $(1,-6),(11/2,-51/2)$ in $G_N/(180\pi)$, not a vacuum residual. (18) is Milne asymptotic. The printed spinor prefactor in (8) appears to omit the scalar's radius denominator. Do not silently supply it; authoritative resolution **unchecked**.
* [18, v2 pp. 11–12,14, (65),(74),(83)–(84)](https://arxiv.org/pdf/2110.06662v2#page=12) gives the $+---$ comoving hyperbolic-minus-Bunch–Davies and Milne difference; [19, v2 pp. 2–4, (1)–(4),(6)–(8)](https://arxiv.org/pdf/1406.3360v2#page=4) distinguishes inverse temperature infinity from Minkowski at $2\pi$. Per real scalar $-1/(480\pi^2a^4)$ gives $-6G_N/(360\pi)$ geometrically. Thus the scalar in [3] corresponds to two real scalars, the spinor to a Dirac field. At zero box, cost six forces $r=3-2\sqrt2$ **and added** $3/(4\widetilde\beta)$ in the constant, lower quadratic root. $51/11<16/3$ misses. The mixture cost exceeds $16/3$ precisely at $2n_s>23n_D$; a scalar-only shift gives $\omega=(6r-r^2-1)/(8r)$, $\zeta=n_s(1-\omega)/(34560\pi^2)$. None transports a state.
* [20, v3 pp. 2–3,5–10, (1)–(7),(15)–(16),(21)–(26), `4 p. 9 versus `5 p. 10](https://arxiv.org/pdf/2205.01619v3#page=9): (15) is flat, (16) concerns de Sitter, curved equation (21) at three spatial dimensions, $k_{\rm spatial}=-1$, negative radiation and positive constant gives $(dx_{\rm fl}/d\tau_{\rm fl})^2=x_{\rm fl}^2+1-b_{\rm fl}/x_{\rm fl}^2$ with $b_{\rm fl}>0$. Multiplying by $4x_{\rm fl}^2$ gives the square of the derivative of $x_{\rm fl}^2$; substituting $(\sqrt{1+4b_{\rm fl}}\cosh(2\tau_{\rm fl})-1)/2$ verifies a positive minimum. The sign-specific p. 9 passage, not the broad conclusion about negative curvature, applies. This is an Einstein precedent, not (1).
* [21, v2 pp. 3–5 n. 2, (6)–(9) and after (14)](https://arxiv.org/pdf/0708.2450v2#page=4): smooth differences and diagonal differentiation; their timelike norm is positive and (7) uses the opposite Einstein-tensor convention. The $+G_{ab}$ improvement in §6.9 follows in the manuscript's convention from the action, not by copying their sign.
* **Unchecked originals:** [4](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [12](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [17](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [10, journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) and [Brown–Cassidy](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712) returned 401 on direct and full-text service attempts. [11](https://doi.org/10.1016/0370-2693(80)90670-X) and [13](https://doi.org/10.1143/PTP.75.845) returned metadata, not equations. I did visually obtain [22, Anderson erratum, PRD 28 p. 2695, second notice](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), SHA-256 `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`. It qualifies the lower integration limit and finite probability after their (3.3), mentioning a time-symmetric asymptotically classical bounce for their ratio greater than three. **Do not equate this ratio or solution with (20b)** absent the original conventions and equation. No novelty finding.

**Separate [07:00](../../logs/20261230T070002Z.md#the-scalar-assignment-on-the-exceptional-orbit) A15.15–17c.** For the rescaled scalar the separated profile $\cosh((\eta-\eta_0)/2)$ and hyperbolic kernel $\operatorname{sech}(\operatorname{dist}/2)$ solve the wave equation since the radial Laplacian eigenvalue is $-3/4$. [23, DLMF 18.12.11](https://dlmf.nist.gov/18.12#E11) at product of ball radii strictly below one and [24, 14.30.9](https://dlmf.nist.gov/14.30#E9) give a positive harmonic sum, locally uniformly convergent. Cross derivatives give $J_\chi=3V_\chi/4$ and the density increment times $a^4$ is minus one eighth the covariance amplitude (plus for sinh, minus one half for the spatially constant cosh). Positive radiation passes all four tests, negative fails all. [25, Pinamonti pp. 6–9 (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803#page=6) supports weights one and three, propagation and microlocal transport in the causally convex image, not full stress transport. [26, Kontou–Meda v1 pp. 15–16 (67)–(68),(76)–(79)](https://arxiv.org/pdf/2612.37425v1#page=15) at mass zero, conformal coupling and zero finite square ambiguity gives the general trace $G_N(\Box R+\mathrm{Ric}^2-R^2/3)/(360\pi)$ on conformally flat metrics after rescaling. Only under the stipulated locality and Minkowski normalization does splicing to $a=e^\eta$ on another open patch fix the traceless radiation constant to zero by conservation. No closed-state prescription was transported. For the Gaussian mixing contribution the variance in squared amplitude units is $2[3/(16\cdot36)+1/16]=13/96$, relative variance $26/3$ for one copy. This is **not** the full stress noise. Absolute calibration, permissible class and finite-resolution response still need a specialist.

**Separate fixed-load tests R13v5E2/E2a, R13v6P3/E1.** In [A06d.3–5a](../../logs/20261229T120003Z.md#holding-radiation-fixed) use $B=\widetilde\beta>0$, $P_B=B/a_{\min}^2$, $c_B=-C_{\rm rad}/(3B)$, $\lambda_B=B\widetilde\Lambda/3$, $u_B=(a_{\min}/a)^2$, $k_B=c_BP_B^2=P_B+P_B^2+\lambda_B$, $w_B^2=1-4\lambda_B+4k_Bu_B^2$, $h_B=BH^2=P_Bu_B+(1-w_B)/2$. This is a **different law**. At fixed $P_B$ the sign-controlling integral with integrand $z^4(1/w_B-1)/\sqrt{h_B}$, $z=\sqrt{u_B}$, increases with $\lambda_B$ by the positive bracket $2h_B-w_B(1-w_B)/2$, and its critical sign is $1-6P_B$. The local integral has the opposite sign. At fixed $c_B>7$, rescale by $\sqrt{P_B}/(2q_B)$ with $q_B=P_B/(1+2P_B)<1/4$. For $R_B=w_B/(1+2P_B)$ and $A_B=(1-R_B)/(2q_B)$, differentiation gives $\partial_{q_B}A_B=A_B/(q_BR_B)$ and a remaining sign factor at least $1/2$ if $A_B\ge1$ and above $1-4q_B$ otherwise, using $1-A_B\le R_B$. The critical $P_B=1/[2(\sqrt{c_B}-1)]$ gives threshold **16**, not 7. The $c_B\le7$ case already has $P_B\ge1/6$.

For [A06d.6a](../../logs/20261230T070002Z.md#crossing-with-relative-scalar-control) and [A06d.5b–c](../../logs/20261230T080002Z.md#where-the-open-sign-change-moves), use $e=1/(c_B-1)$ and $Q=\lambda_B/(P_B+\lambda_B)\in[1/2,4/5]$. Then $P_B=e/(1-Q)$, $c_B P_B=(1+e)/(1-Q)$, and $1-w_B^2=4e[Q-(1+e)u_B^2]/(1-Q)^2$. For $c_B\ge500001$ the scalar $BR/6$ exceeds $P_B$ and its log-radius derivative is $16k_B^2u_B^4/w_B^3<405P_B^2$. The logarithmic derivative of this last expression is $-8+24k_Bu_B^2/w_B^2$. With $BH^2,B(X+Y)\in[0,9P_B]$ this gives the stated simultaneous bounds $102P_B,24\sqrt{P_B},648P_B$, each below $0.1$. At zero constant instead the scalar is $-(w_B-1)^2/(2w_B)$, relative first log derivative $2(1+1/w_B)^2\le8$. On the fixed-load path the model sign changes: the lower endpoint mean exceeds $24/(35\cdot1.001)>1/2$ by the increasing weight relative to $\sin^3\theta$, and at the upper endpoint the decreasing relative weight gives at most $35/48<0.8/(1+e)$, $u_B=\sin^2\theta$. The cosmological-plus-negative-radiation residual fails all four tests, with positive-addition cost at least $c_BP_B>1$. No transfer to (17).

I also checked the new expansion, not used by v7. Normalize expectation with weight $u_B^2/\sqrt{Q_*+u_B}$ at the limiting zero $Q_*=\mathbb E u_B^2$. In the transformed integral of §9 the derivative of the last weight factor at $e=0$ is $u_B/[2(1-Q_*)]+5(Q_*-u_B^2)/[2(1-Q_*)^2]$. Integrating the derivative of $\sin^{5+2n}\theta\cos\theta\sqrt{Q_*+u_B}$ gives $(7+2n)M_{n+2}=(5+2n)Q_*M_n+(6+2n)(1-Q_*)M_{n+1}$ for $M_j=\mathbb E u_B^j$. Using $M_0=1,M_2=Q_*$ gives $M_1=Q_*/[3(1-Q_*)]$, then $M_3,M_4$ from $n=1,2$. Substitution gives normalized $e$ derivative $P_*=19Q_*/33+17Q_*^2/[99(1-Q_*)^2]$. The normalized $Q$ derivative $D_*=1-\mathbb E[(Q_*-u_B^2)/(2(Q_*+u_B))]$ is at least $1/2$. Thus the linear term for $\lambda_B/P_B$ is $-P_*/[D_*(1-Q_*)^2]$ times $e$, matching a finite difference near $-17.59$. For $c_BP_B$ the sign also stays negative since $Q_*\ge24/35$ gives $P_*>1>D_*(1-Q_*)$. No moderate-load monotonicity follows.

## 7. Formal boundary, public access and order

I obtained all nine [snapshot files](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) anonymously at `ac594619384a5e967345031d24b2ecf6b5ba4809` and compared their bytes to this checkout. All matched. I checked the [seven checksums](../proofs/anec-m2gh-u3-all/SHA256SUMS) against the raw bodies and [receipts](../proofs/anec-m2gh-u3-all/receipts.json) SHA-256 `436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe`. Read-only status on the existing project `anec-m2gh-u3-all` gave an intact lock and the same two hashes after stripping returned line prefixes and restoring final LF. No proof job.

* [Challenge.lean](../proofs/anec-m2gh-u3-all/Challenge.lean) `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`: 18–64 coordinate sign and contractions; 103–134 real-line geodesic, nonzero null velocity, absolutely continuous future timelike competitors and integral of the **total**; 158–191 Lorentz congruence, negative inverse time entry, covariant conservation, all-component equation and explicit Integrable premise; 199–237 and 245–271 conformal pullback with positive domain factor, smooth conserved residual, null versus causal inequalities, both bounded-time endpoint implications and weak law plus **some** nonnegative constant. Neither the flat helpers nor the cosh helpers impose an ansatz on the root. The challenge's placeholder is specification, not proof.
* [src/Main.lean](../proofs/anec-m2gh-u3-all/src/Main.lean) `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`: first 272 lines identical. 746–747 horospheric metric; 1805–1815 and 3060–3077 absolute integrability and negative affine integral; 1938–1973 and 2035–2044 (7)–(12) for tuned data; 2744ff and 2863–2867 global existence and bounds, not a conditional-only statement. 2961–2977, 2984ff and 3079–3103 lift the null sum and density to all components and choose $3r/\sigma^2$, with the sufficient weaker floor $\sigma e^{-c}$. Challenge 279–282 and Main 3162–3183 match: §MasterConjecture.m2gh_open_neg_all§ exports three separately universally quantified strict-quadrant **chart negations**, using weak membership and inclusion, not a general theorem about arbitrary GH coordinates. No exported parity, Taylor coefficient, integral equality (4), all-geodesic result, $C^0$ extension test, general $d$, continuation thresholds, sharp constants, physical assignments or journal results.
* [Toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) Lean 4.35.0; [Statements](../proofs/anec-m2gh-u3-all/src/Statements.lean) imports Mathlib. [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) disables both implicit options and requests `56a005855ea17e0b0958f73ec801ae140b0a1679`, matching [manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) resolved rev and reported export HEAD despite input tag `v4.35.0`. I compared the [upstream pinned manifest](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) and [toolchain](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain); all eight transitive revisions agree (plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`). [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) targets only that root, nanoda enabled, permits `Classical.choice`, `Quot.sound`, `propext`.
* 2026-12-12 UTC lock 04:21:22 → proved submission 181 at 04:22:32, zero recorded errors/sorries → plain 141 at 04:24:15 → paranoid 142 at 04:31:15. Both accepted, exit 0, both hashes bound; both report nanoda and Lean default, 142 additionally leanchecker-paranoid, lean4lean, con-leche and con-ron. [Historical warning](../proofs.md#L46-L55) remains: unsigned extracts, not independent authentication. Raw historical logs, cache and ordered pre-export edits are internal-only or missing, **not replayable from this bundle**. Independent clean pinned replay remains open.

I checked [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/open-vacuum-bounce.md) and hashed historical raw bodies. Draft/report SHA-256 prefixes below are evidence locks, not a transfer of old verdicts. Public order starts after the project record; [both proof files](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) first appear together with the checked hashes at 09:11:40 on Dec 12, **after** 1–3 and **before** v2.

| Draft / public path revision | Earlier reports in order, with report digest prefixes |
|---|---|
| v1 `1e4a20e6f53e` / `09bb91e90f41` | [1](open-vacuum-bounce.review.md) `6c0f8804cedf` at draft; [2](open-vacuum-bounce.review2.md) `f341cee9da64`, [3](open-vacuum-bounce.review3.md) `0292149c2776` at `73387c733b90` |
| v2 `2961811dc472` / `fdf8f323260f` | intermediate, not the object of 4/5 |
| v3 `6b332b04241d` / `eebfdfab20fe` | [4](open-vacuum-bounce.review4.md) `358b51159ce5`, [5](open-vacuum-bounce.review5.md) `a4d6e9dd2cff` |
| v4 `271442bb4c89` / `f278be8b7a52` | [6](open-vacuum-bounce.review6.md) `8b5ba57a4a54`, [7](open-vacuum-bounce.review7.md) `4a1d3f187780` |
| v5 `5cce8daa84b4` / `99c279d4eaae` | [8](open-vacuum-bounce.review8.md) `550f20c02690`, [9](open-vacuum-bounce.review9.md) `9c12789159c5` |
| v6 `cb5e0e4accc1` / `1ff1d0066d3c` | [10](open-vacuum-bounce.review10.md) `7a1c61ddf0f6`, [11](open-vacuum-bounce.review11.md) `94976115ba70` |
| v7 `d7e0f38b0fc8` | local text reviewed here; public path response ended at v6 |

## 8. Request dispositions on this digest

“Met” below means the specific issue in this companion was addressed, not a sibling disposition or publication approval. The substantive rechecks are above and in §9.

| Stable request | Result and location in v7 unless stated otherwise |
|---|---|
| R13a | Met §5: spatial isotropy, geodesic comoving flow and spatially constant pressure; Bianchi suffices. |
| R13b | Met §§4,7: reversal, parity and Taylor labeled analytical. |
| R13b.1 | Met §§2,5,7: (4) analytical, not the root. |
| R13c | Met [1]: published theorem, qualifications and normalization. |
| R13d / R1 | Partial: public inputs and statement/receipt binding checked; historical artifacts and clean independent replay open. |
| R13e | Optional extension met §6.1 for every independently prescribed positive constant, not zero. |
| R13M1 / A04-M1 | Met §6.3: scale and rate for tuned, prescribed and general turns. |
| R13P1 / A04-P1 | Met §§6.2,6.4: fixed constants and direct first-order reduction. |
| R13P2 / A04-P2 | Met §§6.3,6.5: lower estimates, ceiling, sampled and exact minima distinguished. |
| A15.1 | Met (17) plus square identity; no orbit-wide optimum asserted. |
| R13v3M1 / A15.2 | Met §6.1: limits versus actual equivalent via integrable rate error. |
| R13v3M2 / A15.3 | Met §6.1: displaced relative tube, counter-perturbation with three turns. |
| R13v3M3; R13v3P4 / A04-P4 | Met §6.2: explicit Wick continuation and full/half variation factors. |
| R13v3M4 / A15.4; A15.5 | Met §6.3: mixed norm separate, undivided scalar-zero test, any-turn unit obstruction. |
| R13v3P3 / A04-P3 | Met title, abstract and §2: parameters of tensor law, not action signs. |
| R13v3P5 / A04-P5; R23v3E4, R23v3E15 | Identity and sample qualifications transferred; moving references below. |
| A15.6, A15.6a | Met §6.2: changed constant and nearby finite determinant. |
| R13v4M1 / R13v4M1a | Met §2: compare expansions and derive inverse variation. |
| R13v4M1b | Met §6.2: direct conservation, not literal [14] (2.14). |
| R13v4M2 | Met §2: Hessian tuple, propagator and turn factor distinguished. |
| R13v4L1 | Met §§1,6.9: subtraction, open term and Milne limit. |
| R13v4P6 / A04-P6 | Met §6.2: two-point sign plus collider ratio. |
| R13v4P7 / A04-P7 | Met §6.5: symmetric realization versus local turn and costs. |
| R13v4E1 / A15.7 | Superseded by all-ratio proof, no ratio-200 condition needed. |
| R13v4E2 / A15.8, A15.8a | Met (21) for all $d>0$; strict infimum. |
| R13v4E3 / A15.9 | Met: invalid uniform short sign test replaced by offset exclusion. |
| R13v4E4 / A15.10 | Met §6.6: varying interval, singular cases and cosh necessity. |
| R13v4E5 / A15.10a | Met: converse, full orbit and distinct trace versus density. |
| R13v4E6 / A15.10b–d | Met §§6.7–6.8: fixed-law radiation range, changed constants, energy split. |
| R13v5M1 / A15.11, .11a–e | Met §6.5: off-shell transport, entry, symmetric optimum, costs and nonintersection; old small-ratio proof replaced. |
| R13v5M2 | Met §6.6: zeros on flanks, not at center. |
| R13v5L1 / A15.13a | Caveat met; [3] (8) authoritative reading still open. |
| R13v5P1 / A15.13, .13c–d | Met §6.9: scalar, spinor and mixtures, added constant and permitted shift. |
| R13v5P2 / A15.14, .14a–b | Met §6.7: shifted Planck scales and exact active derivative suprema. |
| R13v5P3 / A15.13b | Met §6.9: strict cost gap, not a ban on arbitrary states. |
| R13v5P4 | Met §6.2: higher-spin caveat, not finite-current reasoning at infinity. |
| R13v5E1 / A15.12, .12a–b | Met §6.8: common floor, signed moments and exact joint window. |
| R13v5E2 / A06d–.4a | Separate fixed-radius test supported; excluded from vacuum law. |
| R13v5E2a / A06d.5–5a | Separate fixed-load rescaling and threshold 16 supported, not 7. |
| R13v6E1 / A06d.5b–c | Large-load expansion supported separately in review §6; not a v7 claim. |
| A15.15, .15a, .15b | Separate positivity, increment and lower cost supported under stated smooth covariance assumptions. |
| A15.16 | Conditional splice only; no absolute state calibration inferred. |
| A15.17, .17a | §6.9 algebra supported, not adoption of a state. |
| R13v6P1 / A15.17b / A06d.7 | Distinction met §6.9; see R13v7M2 for both crossings. Absolute Wick and gravity prescription open. |
| R13v6P2 / A15.17c | Mixing statistic is not full noise. Physical scale, smeared variance and response **open**; appropriate nonclaim. |
| R13v6P3 / A06d.6, .6a | Separate endpoints and interpolating cut supported, negative residual fails NEC. No transfer. |
| R13v6P4 / R23v4E8 / R23v5E11 | Partial: actual synthesis now has all ratios and both curves, but links and proof outline need version control; see R13v7M5. |
| R13v6L1 | Met §§1,6.9: explicit negative-fluid precedent credited. |
| R13v6L1a / A06d.8 | Met: correct signs in [20] (21) and p. 9 rather than the broad p. 10 statement. |
| A15.18, .18a, .18b | Met Theorem 2 and (20a): both forward comparisons, equality cases and reverse transformation. |
| A15.18c | Met (20b): finite many-turn examples, not limit metric or endpoint claim. |
| A15.18d | Met: first-correction failure and maxima's changed sign on finite windows. |
| R13v7E1 / A15.19–19g | Separate analytical support, individual tests §5 above; R13v7M3 clarification. No promotion into v7. |
| S04a / S04.1, .4, .5 | Met: ODE and quantitative regime in abstract, full geometry and [9] credit. |
| S04b / S04.2 | Met: tuned versus prescribed positive constant. |
| S04c / S04.3 | Met: relative homogeneous data, no PDE assertion. |
| S04d / S04.6 / 029 | Met: heading, table delimiter and R13 scope. |
| R2 / S10b / S10.6 | Met locally: units, counts, scheme and witness costs. |
| R3 / S10.1 | No witness here passes the joint test. General small-and-slow question not settled. |
| R4; R6 | A02 subset/map and A01 spherical cut not applicable. Full product and finite restrictions checked separately. |
| R5 | Met: residual, total, local, individual and unknown stresses separated. |
| R7 / S10a / S10.2 | Retain archived ODE proof behind one synthesis. These three chart negations also rule out removing the chart restriction; not positive-floor or joint-cut witnesses. |
| R9 / S10c / S10.3, .10 | Met: mathematical cosmology, not a warp, pipeline or state result. Keep P05 separate. |
| S10d / S10.7; S10e / S10.8 | Met locally: tests, completeness and crosswalk separated, numbered references. |
| S11a / S11a.1 / S10.9 | **Open** older primary equations; [22] alone insufficient. |
| S11b; S11b.2 | Actual Simon, Jordan and closed comparisons supported, not borrowed existence theorems. |
| S11b.1 | Preprint radiation discrepancy not used; journal unchecked. |
| S11b.2a, .2b, .2c | No second-tensor convention or separate Simon 1992 dictionary needed; no resolution of those edition issues here. |
| S11b.2d, .2e | Decline mixed-lapse or off-gauge transfer: unit lapse throughout. |
| S11b.3, .4 | No flat linearization or closed state constant used for nonlinear open evolution. |
| S12a / S10.5 | This independent correctness role and computation only; require a separate physical-relevance report on identical bytes. |
| S12b / S10.4 | Tensor reconstruction and ordered history supplied, historical inputs and clean replay incomplete. |
| S12c / R8 | **Hold:** independent human specialist in quantum field theory on curved spacetime required before submission. |

**R13v7M5 — synthesis transfer, not a defect in Theorem 2.** [Current synthesis §5.2, lines 810–861](frw-anec-classification.md#L810-L861), digest `9ae404ab3394373fc7ad57b4b87b8e0442d337f27e56bbddd5fa794598c320c3`, distinguishes the root, identity, grid, all-ratio symmetric optimizer and (21). Its description of the companion's sine proof from $1/12$ and the $19\pi^2/216$ loss is a **v6** description. The moving links for (21) and the trace comparison now lead to other passages. Pin those references to [v6](https://github.com/benbromhead/alcubierre_metric/blob/1ff1d0066d3c903852a5dc2b9bd65e3b59ae2c4b/research/papers/open-vacuum-bounce.md) or update to the $r=1,3$ comparison and new locations with explicit revision history. Do not insert the journal endpoint or state proposals as manuscript results. No residual-NEC cell changes. Other papers' R10–12, R14–19 and S01–03, S05, S08 requests are not closed by this review.

## 9. Standalone independent calculation and observed output

I ran the following original, dependency-free JavaScript in isolated Bun 1.5.0 eval, with no evidence code or input files. Reproduce as a single stdin script: `bun run -` with the JavaScript block below as stdin. All equalities in the first part use small exactly represented integers, $\sigma=1$, free jets, constant coordinate rescaling at the event, and $a$ in that loop denotes $\sqrt U$ only. The other parts are double-precision diagnostics, **not enclosures**.

* `oval`: $x=i=0$, $d=1$, RK4 conformal step $.0001$, return time, variational $\mathcal L_i$, $\mathcal B$, $2\mathcal B/k_0$. Bias sensitivity is integrated directly, not by an elliptic-integral library. Physical runs track log radius ratio, locate the upward section by linear fraction and one fractional RK step, and print $x_n/x_0,i_n,i_n^2/x_0$, sampled minimum of $(w^2-1)^2+v^2$, maximum sampled absolute constraint defect. Biases $0,\pm.001$ at $10^{-7}$ and zero at $10^{-8}$; $r=4,d=1$. Only the final crossing is interpolated. The 350th return is not the infinite-time limit.
* `trace`: tuned $d=r$ using $(h,U,A,A')$ and the independent trace evolution, not the manuscript's $q'$ RHS. Steps $1/2000,1/4000$, windows $[0,10]$ and $[0,2]$. Outputs grid $\max|E|$, **unscaled** first and second derivative maximum ratios (multiply by $\sqrt m,m$ for active units), grid minima of $f,F_{\rm eff}$ and maximum constraint drift. Different floating-point evolution explains different drift.
* `load`: limiting and shifted roots at $e=0,2\cdot10^{-6}$ by 4096 angle midpoints and 48 bisections, then finite-difference slope of $\lambda_B/P_B$. `split`: common floor, local and assigned affine ratios, gravity-only center, Wick lower bound. Roundoff near zero is not a negative center at $r=1/3$.

```js
const eq=(a,b)=>{if(!Number.isSafeInteger(a)||a!==b)throw Error(a+' != '+b)};
const ix=[0,1,2,3],sg=[-1,1,1,1],sum=f=>ix.reduce((a,i)=>a+f(i),0);
let count=0;
for(let h=-2;h<=2;h++)for(let p of [-2,0,3])for(let q of [-1,2])
for(let j of [-3,1])for(let a of [1,2,3])for(let r of [1,3,5]){
 const u=a*a,D=h*h-u,E=p+u,A=2*D+E,B=4*h*p+q+2*h*u,
 C=4*p*p+4*h*q+j+2*p*u-4*h*h*u,L=D+r*D*D+2*h*B-A*E,
 F=-(1+2*r*D)*E-3*h*q-6*p*p-2*p*u+2*h*h*u+2*u*u;
 // Constant spatial coordinate rescaling to unit metric at event.
 function g(i,b,d,n=-1){ // n=-1: Gamma; otherwise its n derivative
  if(b>d)return g(i,d,b,n);
  if(!i&&b===d&&b)return n<0?h:n===0?p+2*h*h:n===1&&b>1?2*a*h:0;
  if(i===d&&!b&&d)return n<0?h:n===0?p:0;
  if(i===1&&b===d&&b>1)return n<0?-a:n===1?-2*u:0;
  return i===d&&b===1&&d>1&&n<0?a:0;
 }
 const ri=(i,b,c,d)=>g(i,b,d,c)-g(i,b,c,d)+sum(e=>g(i,c,e)*g(e,b,d)-g(i,d,e)*g(e,b,c)),
 ric=(b,d)=>sum(i=>ri(i,b,i,d)),hes=(b,d)=>6*((!b&&!d?C:0)-B*g(0,b,d)),
 tr=f=>sum(i=>sg[i]*f(i,i)),R=tr(ric),box=tr(hes),
 rr=(b,d)=>sum(i=>sg[i]*ric(b,i)*ric(i,d)),sq=tr(rr);
 eq(R,6*A);
 eq(sum(i=>sum(b=>sum(c=>sum(d=>sg[i]*sg[b]*sg[c]*sg[d]*ri(i,b,c,d)**2)))),12*((D+E)**2+D*D));
 for(let b of ix)for(let d of ix){const m=b===d?sg[b]:0,
 t1=2*hes(b,d)-2*m*box+m*R*R/2-2*R*ric(b,d),
 t3=rr(b,d)-2*R*ric(b,d)/3+m*(R*R/4-sq/2);
 eq(6*ric(b,d)-3*R*m-t1-6*r*t3,b!==d?0:b===0?18*L:-18*L-12*(j-F));}
 eq(2*h*E*(1+2*r*D)+2*p*B+2*h*C-B*E-A*(q-2*h*u),2*h*(j-F));
 const Q=q+4*h*p+2*h**3,N=3*Q-6*(r-1)*h*u+3*h+2*(r-3)*h**3,
 Ns=3*(j+4*p*p+4*h*q+6*h*h*p)-6*(r-1)*(p-2*h*h)*u+3*p+6*(r-3)*h*h*p;
 eq(Ns+3*h*N,3*(2*L+u+h*h+j-F));
 eq(2*h*Q,(p+h*h)**2+L+D*(4*u-1+(3-r)*D));count++;
}
console.log('jets/components',count,count*16);
const out=(label,...a)=>console.log(label,a.map(x=>x.toPrecision(8)).join(' '));
function step(y,dt,f){
 const add=(k,t)=>y.map((x,i)=>x+t*k[i]),a=f(y),b=f(add(a,dt/2)),c=f(add(b,dt/2)),d=f(add(c,dt));
 return y.map((x,i)=>x+dt*(a[i]+2*b[i]+2*c[i]+d[i])/6);
}
function cycle(r,x,asym,n,dt){ // d=1; l=log(Z/x), a,b variational jets at x=0
 const K=r+1,A=2*(r-1),c=(r-3)/3;
 function rhs([w,v,l,I,a,b]){
  const u=Math.exp(l),z=x*u;
  return [v,(A-z-2*c*w*w)*w+I,2*w,z*(1+w*w+2*z),b,1+(A-6*c*w*w)*a,2*a,u*(1+w*w+2*z)];
 }
 let y=[0,Math.sqrt(K-x-x*x),0,asym,0,0,0,0],def=0,low=Infinity,turn=0;
 for(let j=0;j<10*n/dt;j++){
  const [w,v,l,I]=y,z=x*Math.exp(l);
  def=Math.max(def,Math.abs(v*v-K+z+z*z-(A-z)*w*w+c*w**4-2*I*w));
  low=Math.min(low,(w*w-1)**2+v*v);
  const next=step(y,dt,rhs);
  if(w<0&&next[0]>=0&&++turn===n){
   const t=dt*w/(w-next[0]),q=step(y,t,rhs);
   if(!x)return [(j*dt+t),q[6],q[7],-2*q[7]/q[6]];
   return [Math.exp(q[2]),q[3],q[3]**2/x,low,def];
  }
  y=next;
  if(x)y[4]=y[5]=y[6]=y[7]=0;
 }
 throw Error('no return');
}
for(let r of [3.1,4,10,100])out('oval '+r,...cycle(r,0,0,1,.0001));
for(let a of [0,-.001,.001])out('120 '+a,...cycle(4,1e-7,a,120,.0008));
out('350',...cycle(4,1e-8,0,350,.001));
function traceRun(r,T,dt){ // independent trace ODE (not q'=F), tuned d=r
 function rhs([h,u,A,B]){const D=h*h-u;return [A-2*h*h+u,-2*h*u,B,2*r-A-2*r*D*(A-D)-3*h*B]}
 let y=[0,1,-1,0],a=0,b=0,c=0,f=1,g=1,def=0;
 for(let j=0;j<=T/dt;j++){
  const [h,u,A,B]=y,[p,,,C]=rhs(y),D=h*h-u,E=A-2*D,Ep=B-4*h*E;
  a=Math.max(a,Math.abs(E));b=Math.max(b,Math.abs(Ep));c=Math.max(c,Math.abs(C-4*p*E-4*h*Ep));
  f=Math.min(f,1+2*A);g=Math.min(g,1+2*A+2*r*D);
  def=Math.max(def,Math.abs(D+r*D*D+2*h*B-A*E-r));y=step(y,dt,rhs);
 }
 out('trace '+r,a,b/a,c/a,f,g,def);
}
for(const dt of [1/2000,1/4000]){traceRun(1,10,dt);traceRun(100,2,dt)}
function root(e){
 let lo=.5,hi=.8,q;
 for(let j=0;j<48;j++){
  q=(lo+hi)/2;let s=0;
  for(let n=0;n<4096;n++){
   const u=Math.sin(Math.PI*(n+.5)/8192)**2,p=e/(1-q),X=q-(1+e)*u*u,w=Math.sqrt(1-4*e*X/(1-q)**2);
   s+=u*u*X*Math.sqrt(2*(1+2*p*u+w)/(q+u))/(w*(1+w));
  }
  if(s<0)lo=q;else hi=q;
 }
 return q;
}
const q0=root(0),q1=root(2e-6);out('load',q0,q1,(q1-q0)/((1-q0)*(1-q1)*2e-6));
for(let r of [1/3,5/31,.49]){
 const K=1+r,b=r===1/3?1/12:r===5/31?31*(1-r)/40:(1-2*r)/6,t=b/(1-r),k=.5/(1-r),N=4*k/K;
 const fm=1-2*(b+r-1)*(2*k-N),Fg=1+2*(1-r)*(2*k-N),M=3*N/4;
 out('split '+r,Math.min(fm,3*(1-t)),1-2*(1-r)*(b+r)*M,2*r*(1-r)*M,Fg,8*(b+r)/(K*(3-r)));
}
```

Observed output:

```text
jets/components 540 8640
oval 3.1 7.4250025 -1.6424342 3.6386411e+14 4.4307907e+14
oval 4 4.7069393 -0.43367752 36000.036 166022.14
oval 10 2.4534914 -0.054522377 80.927170 2968.5855
oval 100 0.73232607 -0.0014243427 3.9348004 5525.0755
120 0 0.0048674205 0.12855577 165265.86 5.9958648 3.2136793e-10
120 -0.001 0.0049426378 0.12855480 165263.37 5.9958647 3.1640479e-10
120 0.001 0.0047919893 0.12856453 165288.38 5.9958643 3.1778791e-10
350 0.0082063964 0.040578920 164664.88 5.9995883 2.7989736e-9
trace 1 1.7365283 1.1323471 3.4866928 -1.0000000 -3.0000000 8.5043084e-14
trace 100 16.158651 21.572521 443.22987 -15.190282 -201.00000 1.3985029e-7
trace 1 1.7365283 1.1323471 3.4866928 -1.0000000 -3.0000000 1.6431301e-14
trace 100 16.158651 21.572847 443.22987 -15.190282 -201.00000 8.7148919e-9
load 0.71099464 0.71099170 -17.589931
split 0.3333333333333333 0.12500000 0.062500000 0.75000000 -4.4408921e-16 0.93750000
split 0.16129032258064516 0.67500000 -1.0958333 0.41666667 -0.44444444 1.9688131
split 0.49 0.31991051 0.0067114094 0.98657718 0.31543624 1.0552867
```
