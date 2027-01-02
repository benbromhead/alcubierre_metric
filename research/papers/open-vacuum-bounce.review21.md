# A04 / R13 · Independent physical-relevance review of v11

<!-- review: physics 14fa1440d15231d9101ffc0eb04df1e9bb0f208ea1c90c2e1af9a234ace3e52c -->

## Abstract and agent verdict

**Keep the mathematical companion. Hold submission and do not claim a controlled semiclassical violation.** The full open solution at $\alpha,\beta<0$, $\Lambda|\alpha|=3r$ violates the total affine condition, but costs $|\alpha R_b|=6$, $|\alpha\ddot R_b/R_b|=1+2r$, and starts with coefficients $-1,-1-2r$. No positive-constant vacuum turn passes both unit tests. Small symmetric radii for fixed $r>3$ give incomplete, not complete, lines. A positive-Euler trace match needs **negative radiation**. Even the joint window (28), requiring $1/5<r<1/2$, does not fix that residual. The scalar calibration works under its stated prescription. It supports a conditional mean equation for a different split, not a response or validity theorem.

For four equal Gaussian product marginals at frequency $1/2$ I get the stated smooth concentration minima $13/6$ versus $1/2$. For one occupied species at $(r,\bar\beta)=(1/3,1/12)$ the test radius is below $0.01684\sqrt{n_s}\,\ell_P$. I support the paper's three lower bounds. **Separately**, the journal's finite-ball infimum $8.41086028$ for radius $1/5$ survives; my refinement gives infima approximately $7.38807219$ and $14.30959217$ relative to the two other squared means when $|\eta|<1/20$. These are smooth displacement variances, not point quantum noise. This is a physics **agent** assessment, not peer review, Lean replay or sign-off.

## 1. Evidence and notation

I recomputed SHA-256 of the [reviewed draft](open-vacuum-bounce.md): `14fa1440d15231d9101ffc0eb04df1e9bb0f208ea1c90c2e1af9a234ace3e52c`. I compared it to [v10](https://github.com/benbromhead/alcubierre_metric/blob/3c80fb89f8410e48864890b175584f54508b2a8c/research/papers/open-vacuum-bounce.md) `22173563dcaff2b22e81ab99e8d6ce62cc3d3f30d2d33fde8211447b47d8d71e` in the original checkout. The changes affect scope, notation, §6.9, archive chronology, Appendix A and sources. Equation numbers and [1]–[29] below refer to **v11**, not earlier report numbering. Evidence hashes below are SHA-256, shortened only where shown.

* [Original recommendations](open-vacuum-bounce.review.md#recommendations) `6c0f8804cedf`; [16](open-vacuum-bounce.review16.md) `28870e100b54`, [17](open-vacuum-bounce.review17.md) `e54dfb3c833f`; v10 [correctness 18](open-vacuum-bounce.review18.md) `356eb0efe6d8cafbc869ec63daac99fc5ea8ae00ce0c1f7e4bb88ee6e6e6500e`, [physics 19](open-vacuum-bounce.review19.md) `a1ea8cfdd5be86693f82876b10137eb7336b920ad36ff6211245e44e53a1b182`. Earlier judgments are not transferred.
* [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [011:70–80](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L70-L80) `ce2380317a57`, [029:8](../../logs/029-draft-and-request-reconciliation.md#L8) `a9dff10fb9e9`, [calibration](../../logs/20261230T070002Z.md#L38-L40) `d88f7d9969f5`. [Synthesis §§5.2, references](frw-anec-classification.md#L972-L1030) `a7f81d166be31ac018728535757980ee09623545ade3f9910b605ed7576ce682`, unlike the earlier `68c3dd8a` in the v10 closeout.
* [1 Jan 20:00, R13 closeout](../../logs/20270101T200003Z.md#bounce-review) `20ce28d3d3996c8cc0f91ad23d9e252f239732168a39dccf1eb87de7a09aa5d8`; [21:00, A15.17ao–aq](../../logs/20270101T210003Z.md#finite-resolution-with-arbitrary-correlations) and [ar](../../logs/20270101T210003Z.md#L309-L315) `b1ded23d146d90b6ad36dd28908b0892b296569f03650bad1544a4d77650e0a1`.
* **Only** bytes 1–4514 of [2 Jan 11:00](../../logs/20270102T110003Z.md#sharp-noise-floor-for-a-finite-ball), recomputed `7aeeed21c5e175e324df4b3ad18cf1518e4dce8f3851de1081224e28f12883e8`: A15.17as–au, reviewed in §5 below. Not the draft. Neither my additional calculations nor the log is an exported theorem.

| Symbols | Meaning in this report, in order |
|:--|:--|
| $G,G_N,\ell_P,T^Q,S_{\rm cl}$ | Einstein tensor (total), Newton constant, Planck length, local model (1), residual $G-T^Q$ |
| $a,t,H,\eta,\lambda,X,Y$ | Radius, cosmic time, $\dot a/a$, conformal time, affine parameter $d\lambda=a\,dt$, $H^2-a^{-2}$, $\dot H+a^{-2}$ |
| $\sigma,s,r,d,K_r,m_r$ | $\sqrt{-\alpha},t/\sigma,\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r)$ |
| $h,p,q,j_0,U$ | $\sigma H$, its first three $s$ derivatives respectively, $\sigma^2/a^2$ |
| $D,E,A,L,F,V$ | $h^2-U,p+U,2D+E$, constraint and evolution RHS (7), auxiliary (9) |
| $f,F_{\rm eff},\mathcal M$ | Metric derivative, null coefficient, active squared length $\max(\lvert\alpha\rvert,\lvert\beta\rvert)$ using the indicated coefficients |
| $U_b,Z_a,w_a,v_a,I_a$ | Quartic central $U$, $1/U$, $(\log a)_\eta$, $(w_a)_\eta$, bias (20) |
| $\kappa,U_c,N_c,Z_c$ | Squared limiting $h$ in (22), central $U$ there, their sum, $\operatorname{sech}^2(\sqrt\kappa s)$ |
| $z,\bar\alpha,\bar d,\bar m,\omega$ | $\widetilde\beta/\sigma^2=\bar\beta$, $\widetilde\alpha/\sigma^2$, $\widetilde\Lambda\sigma^2/3$, $\max(\lvert\bar\alpha\rvert,\lvert z\rvert)$, $\bar\alpha/z$ for $z>0$ |
| $Q_s,T_{\rm rad},C_{\rm rad},f_g,W_\varphi,W_{\rm ref}$ | Equal-weight local scalar term, radiation, its geometric density coefficient, derivative with only finite square on gravity side, dimensionless Wick increment and reference contribution |
| $\chi,V_\chi,T_\chi,J_\chi,L_\chi$ | $a\varphi$, summed incremental variances of field, conformal derivative, traced gradient, $V_\chi-T_\chi-J_\chi$ |
| $u_\chi,b_\chi,\xi,\delta,w_\chi,\Phi_v$ | $\kappa/U_c$, $8(z+r)/[K_r(3-r)]$, unit hyperbolic distance, required decay exponent, $1-\delta$, $\sinh(v\xi)/(v\sinh\xi)$ at frequency $v$ |
| $n_s,P_{\rm sp},M_\chi,M_G,M_s$ | Number of scalars, species matrix, smeared changes or means of $a^4$ times physical displacement, Einstein and assigned scalar-plus-radiation density respectively |
| $Q_0,Q_1,Q_2,\mathsf B_\chi,d_-,p_j^+$ | Reference, linear and quadratic coefficients of variance in covariance strength, single-species full-load operator, magnitude of its negative eigenvalue, decreasing positive eigenvalues padded by zeros |
| $R_*,T_1,T_2,x,A_*,u_*,y$ | Sampling radius, two values of $\cosh^2(\eta/2)$, $\operatorname{sech}^2(\xi/2)$, $\sinh^2R_*$, $(1+A_*)^{-1}$, $\tan^2(\eta/\sqrt2)$ |

**R13v11P1 — minor scope precision.** The v10 conflicts in the key and the missing “increment”, unit-distance, mere-decay and window restrictions are repaired. In the abstract's last paragraph specify **centered jointly Gaussian**, fixed equal *product marginals* and the same nonnegative normalized sampling on all fields. Joint invariance means simultaneous **spatial** isometries, not a species symmetry. At line 1245 carry “nonnegative” through to “unit-mass tests shrinking”. It follows from the preceding test class, but unit signed integral and shrinking support alone do not imply concentration: add the derivative of an approximate identity, of integral zero. Even smooth moments then probe derivatives. This does not invalidate the results for the stated probability tests.

## 2. Equation, regime, residual and global domain

### Off-shell and on-shell checks

I used the Poincaré ball at a fixed event, not the paper's horospherical frame grid (§8). For $-+++$ and $\sigma=1$ the covariant Ricci entries are $-3(D+E),3D+E$ (last repeated three times); the scalar Hessian entries are $6A'',-6hA'$, primes in $s$. Hence the respective density and null-sum pairs are

$$
H^{(1)}:\ (-36hA'+18AE,12(A''-hA')+24AE),\qquad
H^{(3)}:\ (-3D^2,4DE).
$$

The time sign in the single-index Ricci product matters. With $A'=q+4hp+2hU$, $A''=j_0+4hq+4p^2+2U(p-2h^2)$, I get $\sigma^2(\rho_{\rm cl},\rho_{\rm cl}+P_{\rm cl})=(3L,-2(j_0-F))$ and $L'=2h(j_0-F)$. The residual is exactly $-\Lambda g$ when $L=d,j_0=F$. The constraint alone would admit a static solution at $K_rU_b^2-U_b=d$; the spatial equation forces $j_0=2d+U_b$. There is no valid division by expansion at a turn. At the quartic minimum the relative coefficient of $s^4$ is $(2d+U_b)/24$ by reversal and uniqueness, with $U_b=1$ iff $d=r$.

Once $h>0$, $U\le U_0<U_b$, (9) dominates $p^2+h^2+rh^4/3+(U_b-U_0)d/U_b$. This kills recollapse, (10) bounds $V$ on finite intervals and then $q$ from its definition. Clamping before exit is valid on every finite horizon. The bound for $(\log V)'$ integrates against $-U'$ without assuming decay. The resulting positive lower bound for $h$ makes $U$ integrable; the completed square gives $p\in L^2$. Bounded $q,q'$ imply $p,q\to0$; $h_*^2+rh_*^4=d$. Late elimination of $q$ is regular. The roots of $\mu_*^2+3h_*\mu_*+1+2rh_*^2$ and $-2h_*$ are stable, giving integrable rate error, not just a limiting rate. Both entries persist since $L_U=2K_rU_b-1>0$ initially. Small positive displacement of $p$ with $q=0$ gives an open neighborhood of one simple bounce; the opposite displacement gives three turns by the signs and $h'''>0$. This is homogeneous constraint openness, not quartic or inhomogeneous stability.

In (20), $Z_a^{-2}(I_a)_\eta=2L+U+h^2+j_0-F$ gives $(L-d)'=-4h(L-d)$ on reconstruction. Before entry, bounded $U$ and (9) using $h\max(V,0)$ suffice on bounded intervals. Through $r=3$, reaching $w_a=1$ suffices by (20a), $Z_a<K_r\le4$. Through one, the forcing of $A+U_b$ is bounded below by $2d+U_b-rU_b^2/2>0$ while that variable is nonnegative; the cosine comparison protects its sign, and the sine propagator forces entry or the speed event. From one through three the required log-radius gain for $y_T=p_T/U_T<1$ is below $2y_T/3$, the first sine half-wave integral. For $y_T\ge1$, $(I_a-Z_a)_\eta\ge0$ gives $v_a^2\ge y_T^2+(2r-2-Z_a(0))w_a^2+(1-r/3)w_a^4>0$ to the stop. Above three the symmetric optimizer needs gain below $1/(4r)$ while the speed event costs at least $1/(1+\sqrt{1+6K_r})>1/(4r)$. At any ratio adverse skew $q(0)=-1/\epsilon$ instead has $h(\epsilon\theta)/\epsilon\to p_T\theta-\theta^2/2$ with a transverse recollapse. This regular segment extends; the limit does not classify its maximal ends.

### Curvature, derivatives and minimum coupling

Take $\hbar=c_{\rm light}=1,\ell_P^2=G_N$, multiply physical stress by $8\pi G_N$. The coefficients are areas. For real conformal scalars, massless Dirac fields (half per Weyl or Majorana) and Maxwell fields,

$$
 N_E=n_s+11n_D+62n_v,\qquad
 (\alpha,\beta)=\frac{G_N}{360\pi}(n_s+6n_D+\chi_{\rm vec}n_v,N_E)+(-96\pi G_N\zeta,0).
$$

Here $\chi_{\rm vec}=-18$ in the quoted point-splitting/zeta prescription or $12$ dimensional. Inverse-metric variation of the **full** Lorentzian $+\zeta\int\sqrt{-g}R^2$ gives $-\zeta H^{(1)}$ before the stress factor $-2$; trace shift $-12\zeta\Box R$ in physical units. Halve that for half the action. The two continuation factors $-i$ give $\zeta_E=-\zeta$. On the left the normalized square has coefficient $-\alpha/6>0$ originally. Neither this shift nor a traceless state changes $\beta$. No nonempty such inventory realizes the tuned sign. Matching **magnitude only** gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$ and $\ell_P^2(|R_b|,\Lambda)=(2160\pi rU_b,1080\pi rd)/N_E$, about $.0297$ Planck lengths and $6786$ Planck scalar units at $r=d=N_E=1$. At fixed $X_0=\Lambda/3$, first-order reduction gives $H^2=a^{-2}+X_0+\beta X_0^2>0$ for $|\beta|X_0\ll1$: no vacuum turn there.

In (19) the comoving frame maximum times $\sigma^2$ is $\max(|D|,|D+E|)$. At a turn $A=p-U$, $A'=q$, $A''=-F_{\rm eff}E$. If $6m_r|A|\le1$, then $m_rU>1/2$, $m_rE>5/6$, $-F_{\rm eff}\ge rU=1+2A+(A^2+d)/U>2/3$. Hence $m_r|A''|>5/9>|A|$, including at a scalar zero. The undivided first-rate bound alone propagates every zero identically by Grönwall. The following costs use the scalar amplitude and relative second derivative on the active scale. Symmetric first rates vanish centrally.

| Case | Costs | Coefficient control |
|:--|:--|:--|
| Quartic | $6m_rU_b>3$, $m_r(1+2d/U_b)$; variation time $\sigma/\sqrt{1+2d/U_b}$ | Both minima attained between central $1-2U_b,1-2K_rU_b$ and those minus $2\sup\lvert p\rvert$. Both cross on the tuned orbit; not necessarily the first for general $d$. |
| Simple, displaced, multiple, skew | $6m_r\lvert p-U\rvert$, $m_r\lvert F_{\rm eff}E/(p-U)\rvert$ when defined; first numerator $q$ unbounded in the skew limit | Use $\sup U$ in lower estimates. On the skew strip ending at $\theta_1$ the limiting minima are $1+2(p_T-\theta_1-U_T)$ and that minus $2rU_T$, only on the strip. |
| Optimizing symmetric turn | $3m_r/K_r$, $2m_r(1+4K_rd+rp_T)$ | Completing the square gives turn ceiling $-\sqrt{4rd+r/K_r}=-2rp_T$ at $U_T-p_T=1/(2K_r)$, $rp_T^2=d+1/(4K_r)$; $f=r/K_r$. Not a lower bound. |
| Mixed curve $r=2,p=U/2$ | $24/11,54/11$ in the limit $d\downarrow0$ | Turn pair $1-U,1-5U$. Distinct mixed amplitude $3U\downarrow12/11$; the reciprocal bound $(1+y_T)/6+1/\max(3\lvert y_T\rvert,\lvert y_T-2\rvert)$ peaks at $1/2$ for $\lvert y_T\rvert<1$, and the cost exceeds three outside. No equality at positive $d$. |
| Shrinking symmetric minima at fixed $r>3$ | $6m_rU_T(y_T-1)$, $m_r(-F_{\rm eff})(1+y_T)/(y_T-1)$ diverge as $y_T\to\sqrt{K_r}$, $U_T\to\infty$ | Neither coefficient bounded below along trapped orbits. |
| Original (22) | $6/K_r,8\kappa^2$ centrally | Minima $((r-1)/K_r,-2\kappa)$ at the center. |
| Positive matches including the scalar assignment | $6\bar m/K_r$ centrally, supremum $12\bar m\kappa\ge3$, central second $8\bar m\kappa^2\ge1/(1-r)>1$ | See §3; the mixed tail alone costs at least $6/5$. No scalar zeros are removed by the split. |
| Einstein negative radiation plus positive constant | Constant $R=4\Lambda$, no active higher-derivative scale | Both coefficients one; nonvacuum residual fails NEC. |

The separate global $Y$ ratios on (22) are $4\sqrt{\bar m\kappa}/(3\sqrt3),2\bar m\kappa$ from the extrema of the first two derivatives of $Z_c$ (use one for $\bar m$ originally). For quartic data the center is a **local minimum** of $E$ and cannot supply that global denominator. My grids (§8) agree to the quoted precision with §6.3's $1.737,(1.132,3.487),-3$ at one and $-15.190$ at 100. These are samples, not error bounds or proof of global minima.

### Domains, lines and extensions

* $e^{-x}$ in (3) covers every positive upper-half-space height. The vertical geodesic minimizes every finite segment, and $\eta-x$ strictly increases on absolutely continuous future timelike competitors. No lens or antipodal cut. Complete unit slices and the conformal speed bound give interior endpoints and compact diamonds. The larger Minkowski wedge only extends the **conformal image**. On the controlled whole products the positive radius floor makes both affine ends infinite. Parallel transport of $a^2$ times spatial velocity bounds spatial and temporal speeds on finite affine intervals, including spacelike turning points. Compactness and smooth ODE continuation give all-geodesic completeness. Only then use [9]. The full cosh and Einstein comparisons qualify too. Regular time cuts extend; segment achronality does not make them complete or inextendible.
* $G(k,k)=-2Y/a^2$. Bounded $Y$ and exponential radius bounds give absolute convergence. The derivative of $H/a$ leaves $-2\int (H^2+a^{-2})dt/a$ with independent zero endpoints. This is not an inference from a liminf. In (22) I get $-\pi N_c\sqrt{U_c/\kappa}/\sigma^2$.
* For $r>3$ the $Z_a=0$ oval is a polynomial limit, not a metric. Finite-window returns alone do not prove trapping. In (32) both real roots translate at rate $1/D_0$; differentiating after centering gives numerator $b_0-\ell_0^2\sin^2\vartheta$. For the resulting elliptic sign the first three terms at $.93$ already sum above one. Thus log gain decreases with bias. The weighted section estimate bounds $\sum i_n x_n$ **through the possible exit step**; $i_j^2-i_0^2\le C_1 x_0(1+i_j)$ and the radius bound prevent exit. Both orientations reach strict positive bias by the first return and contraction thereafter gives summable timing and gain errors. Within-return bounds imply $a\asymp e^{-\nu_{\rm ret}\eta}$ outward, $0<\nu_{\rm ret}<1$. Remaining proper and affine clocks are comparable to $a,a^2$: both finite, conformal length infinite. Opposite crossing neighborhoods contribute infinite masses of both signs. A fixed long block of previous returns beats the last boundary term after shrinking the gain bound. Running $-\infty$ is not signed integrability.
* Uniform curvature divergence follows since $w_a^2=1$ on the limit oval requires $v_a^2=8r/3$; it excludes $C^2$ only. A continuous strict open extension in a connected target admits a timelike exit by broken timelike connectivity; no interior escape is possible. At either end $ae^\eta\to\infty$ and there is no particle horizon. For [24]'s half-line prolong **away** from the exit. Reversing Proposition 2.1 puts the open upper side of the graph before the chosen interior Cauchy slice, and the graph outside the original image. Glue the entire chart along just that open side. A double limit at the graph and at positive product time would already be a double limit in the original extension. Thus the glued extension is Hausdorff and would contradict Theorem 1.6. This argument needs neither a proper map nor a symmetric extension.

## 3. Trace, radiation and which source is realized

At fixed Newton normalization and constant, the nonzero asymptotic Euler scalar and nonzero central box term fix both parameters of (15) on the quartic solution. With a free constant the early changes in scalar and Euler density from the center have opposite signs, late both positive. Three finite rows suffice and persist under displacement. This sign shortcut fails at some simple minima. A second triple on a solution with a minimum forces $D(A-D)=\kappa A+\kappa_0$ since $D$ varies and constant $A$ is impossible. For $y_c=D-\kappa$, $k_c=\kappa^2+\kappa_0$, differentiation fixes $(y_c^2-k_c)/U^2$ to a nonzero constant without division at zero. In $A''+3hA'$ I obtain coefficient $12k_c(y_c^2-k_c)^2/y_c^5$ of $U$ on a varying interval. Nonzero $k_c$ would make $U$ rational in $y_c$ although its square has simple complex zeros. Thus $D+E=\kappa$, and the two nonconstant coefficients of $L$ force (22), $0<r<1$, $\kappa=1/[2(1-r)]$, $U_c=\kappa(3-r)/K_r$. The offset $U_c-p=1/K_r$ excludes the optimizer.

I recover $\bar\alpha=z+r-1$, $\bar d=\kappa-z\kappa^2$, and the extra density $-3(1-r)(z+r)E^2/\sigma^2$. Only $z=-r$ removes it. The ratio of fifth to third sech moments is $3/4$, giving (27), $(1-2r-3z)/K_r$. For $z>0$ the common floor is the lesser of $(3r-1+2z)/K_r$ and $3(1-z/(1-r))$, optimized at $z/(1-r)=4/(5+r)$ with value $3K_r/(5+r)$. Positive floor and negative local average require exactly $\max(0,(1-3r)/2)<z<(1-2r)/3$, implying $1/5<r<1/2$ and floor below $1/3$. At zero Euler the center values coincide and the two tests hold for $1/3<r<1/2$. Negative sign reverses the center ordering: $(r,z)=(1/2,-1/20)$ gives $(4/15,1/10)$ and integral ratio $1/10$, tail scalar cost $33/5$, central second $22/5$. No general signed extension of (28).

For $z>0$, nonnegative constant requires $\omega\le1/2$: unshifted $n_s+n_D\le98n_v$ or $38n_v$. In Planck units $G_N H_\infty^2=180\pi/[N_E(1-\omega)]$, $G_N\widetilde\Lambda=270\pi(1-2\omega)/[N_E(1-\omega)^2]$, first cost $9\pi/4$ for one $-18$ vector. The cost $-C_{\rm rad}/\widetilde\beta=48(1-r\omega)/(3-r)^2$ increases strictly from $16/3$ to $12(1-\omega)$, endpoints excluded. Six at zero box matches only $r=3-2\sqrt2$ **with added** $\widetilde\Lambda=3/(4\widetilde\beta)$. Keeping six and retuning the full square fixes $\omega=(6r-r^2-1)/(8r)$, $\zeta=n_s(1-\omega)/(34560\pi^2)$. The additive cost $(6n_s+51n_D)/(n_s+11n_D)$ exceeds $16/3$ iff $2n_s>23n_D$, never exceeds six, and therefore misses the strict $480/49$ threshold in (28). This tests the two inputs, not arbitrary states.

### Conditional reference and Wick square

The future cone is a future set; Milne time increases along future causal curves there, so the slab is causally convex. With complete slices it is globally hyperbolic. The massless conformal identification has field factor $a_{\rm M}/a$ in each slot and weight three on tests, preserving positivity, the commutator, spatial invariance and Hadamard property [26]. This is not a homogeneous stress transformation. With the **one** prescription in §6.9, [27]'s trace at zero mass, coupling $1/6$, vanishing finite $I$ coefficient and zero Weyl variation gives $8\pi G_N[v_1]/(4\pi^2)=G_N(\Box R+R_{ab}R^{ab}-R^2/3)/(360\pi)$ per real scalar. I used $\mathrm{Riem}^2=2\mathrm{Ric}^2-R^2/3$. The difference from $Q_s$ is conserved traceless radiation. Smoothly splice $\log(a/a_{\rm M})$ to zero on one interior time patch while keeping it on another, transporting the same vacuum on the same conformal interval. The first patch has zero difference by flat normalization. Conservation fixes the integration constant on the whole interpolated slab, then matching metric and two-point germs transfer the result on the second patch. This step would be false for independently chosen states.

Thus given the prescription, an independent product of these transported references **plus** a full smooth positive Gaussian addition furnishing the whole load gives a conditional Hadamard mean stress $Q_s+T_{\rm rad}$, in geometric units. Its averaged null share is $3r/K_r$. It solves the corresponding mean equation with $\widetilde\Lambda$ and the finite square on gravity's side. It does not realize (2), nor restore NEC of $G-\widetilde T^Q$. The distinction matters even for the mean, before asking about noise, unitary implementation in a chosen sector, stability, omitted terms or retarded metric response.

**R13v11P2 — additional check, not v11.** One can quantify the Wick ambiguity without assigning the reference square by fiat. I choose the bare subtraction of [27, (64)–(66)], no finite Wick shift, and compute on a comoving geodesic between times $t_\pm=t\pm\epsilon/2$, radii $a_\pm^{\rm split}=a(t_\pm)$. The massless flat positive-frequency integral along an inertial line gives $-1/(4\pi^2(\Delta t_{\rm M}-i0)^2)$ (integrate $k e^{-ik(\Delta t_{\rm M}-i0)}dk/(4\pi^2)$ for positive momentum magnitude). Away from coincidence the transported value is

$$
 -[16\pi^2 a_+^{\rm split}a_-^{\rm split}\sinh^2(\Delta\eta/2)]^{-1}.
$$

Four times the radius product times that squared sinh is $\epsilon^2[1+(2\dot H+H^2+a^{-2})\epsilon^2/12+O(\epsilon^4)]$ by integrating $1/a$. Each normalized transverse Jacobi length is $a_+^{\rm split}a_-^{\rm split}\int_{t_-}^{t_+}a^{-2}dt'=\epsilon[1+(\dot H+H^2)\epsilon^2/6+O(\epsilon^4)]$ (vary the conserved spatial momentum at zero). Thus the inverse square root of the relative volume Jacobian is $1-(\dot H+H^2)\epsilon^2/4+O(\epsilon^4)$. The parametrix has this numerator over $-4\pi^2\epsilon^2$; the log term has vanishing coincidence coefficient since the conformal operator annihilates the leading numerator at coincidence ($[\Box\Delta^{1/2}]=R/6$ from the same Jacobi expansion in each direction). Subtracting gives **$-R/(288\pi^2)$ per real scalar**. This is a computation in the specified signs, not an identification of finite Wick conventions across publications. A local shift by $+R/(288\pi^2)$ would instead give zero here.

Consequently $W_{\rm ref}=-10zA$ in this bare convention. The illustrative isolated coefficient becomes $f_g-W_\varphi+10zA$. At the example and product of Appendix A its minimum is $-35/8$ rather than $-15/4$ since both summands minimize at the center; the tail becomes $17/4$. Even here two crossings persist: with $T_c=1/Z_c$, the added term after division by $Z_c$ is $10z(2\kappa T_c-N_c)$. Applying $\partial_\eta^2-4$ and dividing by $20z\kappa$ gives $6u_\chi T_c^2-4(1+u_\chi)T_c+2N_c/\kappa$, whose minimum over real $T_c$ is $2(1+u_\chi)(2-u_\chi)/(3u_\chi)>0$. The center becomes more negative and the ends more positive. This checks **one** explicit absolute convention only; it is not the response kernel. Changes in an isolated Wick term must be compensated elsewhere to keep the stress fixed.

### Global pointwise ledger

S saturates NEC, Y holds, N fails somewhere on the specified domain, ? not fixed. For isotropic tensors test $\rho+P$, also $\rho$ for WEC, $\rho\ge|P|$ for DEC, both null sum and $\rho+3P$ for SEC.

| Tensor, each separately | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Original residual or isolated positive constant | S | Y | Y | N |
| Zero constant, zero correction or invariant zero-load stress difference | S | Y | Y | Y |
| Original $G,T^Q$, each signed correction and each raw tensor on the claimed bounces, recrossing and trapped examples and specified skew strips | N | N | N | N |
| Einstein comparison total, negative radiation or residual against zero model | N | N | N | N |
| Positive match $G$, radiation, residual, local term with or without radiation, signed third | N | N | N | N |
| Matched first at $\bar\alpha<0$, or $\bar\alpha>0,r>1/3$ | N | N | N | N |
| Matched first at $\bar\alpha>0,r\le1/3$; $Q_s$ (calibrated reference if assumed) | Y | Y | Y | N |
| Zero-Euler comparison apart from constant and absent third; negative example's total, local, both corrections, radiation and residual | N | N | N | N |
| Whole-load difference, $Q_s+T_{\rm rad}$, transferred square as source, residual against that assignment, isolated $W_\varphi G$ | N | N | N | N |
| Unspecified absolute state, uncalibrated reference, unsupplied mixture components | ? | ? | ? | ? |

The original first null sum times $\sigma^2$ is $-2(1+2rD)E$, negative between rising positive $D$ levels or on the skew strip by the sign change of $E$ (at $2rU_T=1$, use $D'>0$ just after the minimum). The other original failures occur at a minimum. The matched residual sum is $-4(1-r)(z+r)E^2$, the local term fails late, the third gives $-4zDE$. The first has null and strong sums $4\bar\alpha E(\kappa-rE),-6\bar\alpha rE^2$, with $0\le\rho+P\le2\rho$ on its passing branch. $Q_s$ is a positive constant plus positive radiation; with the assigned load the null sum becomes $-4r(1-r)E^2$. The isolated increment multiple of $G$ fails at the minimum and is not assumed separately conserved.

## 4. Appendix A: what the correlation bounds test

**Whole-load class.** The $+G_{ab}$ improvement sign follows by varying $-R\varphi^2/12$; the expansion terms cancel for $\chi=a\varphi$. The term $-\Delta(\chi^2)/6$ in $a^4\rho$ vanishes in the spatially invariant **mean**, not before smearing. Positive compact-test increments give positive derivative minors by smooth approximation. The invariant diagonal and both wave equations give

$$
 L_\chi=-2C_{\rm rad}/(8\pi G_N)>0,\quad
 \partial_\eta^2 V_\chi=4T_\chi+2L_\chi,\quad
 (\partial_\eta V_\chi)^2\le4V_\chi T_\chi,\quad
 (\partial_\eta^2-4)V_\chi=-4J_\chi-2L_\chi.
$$

Hence $|\partial_\eta V_\chi|\le2V_\chi$ bounds the increment on the finite slab. $W_\varphi=b_\chi Z_c V_\chi/L_\chi$ is at least $b_\chi$ centrally and vanishes at both ends. Equation (30) follows since $(\partial_\eta^2-4)(3T_c-4/K_r)\ge2/u_\chi-2u_\chi>0$. The quotient $(f_g-W_\varphi)/Z_c$ is initially negative, positive on both tails and strictly convex wherever nonnegative. A horizontal first contact would be a strict local minimum, impossible. Exactly two simple zeros follow, without time symmetry. Positive **states** need not have a positive **difference**.

For the radial argument an even primitive removes the absolute-value cusp in the double sphere mean. The mixed derivatives at equal radii add the zero-separation first derivative and subtract the third, respectively. This gives $N_\chi''=4\|Y_\chi''\|^2+2c_\chi$ with $c_\chi=V_\chi-J_\chi=T_\chi+L_\chi$ fixed on that slice, using v11's radial Gram notation. The derivative of $[(N_\chi')^2+4c_\chi N_\chi]/N_\chi^2$ is nonnegative by the minor inequality. Separation gives $N_\chi\ge V_\chi\cosh^2(\mu\varrho)$, $\mu^2=c_\chi/V_\chi$, and integrating the resulting derivative bound gives $C_\eta\ge V_\chi\Phi_\mu$. The hyperbolic volume cancels the squared sinh denominator, excluding spatial $L^2$. Thus $\mu\le w_\chi$ is necessary for the stated decay; a fixed proper-distance exponent fails on expanding slices.

For the product the sphere pairing has total weight $1+v-2+1-v=0$ at each endpoint and integrable order $2(1-v)<2$; the series for positive regularizations gives positive Gram forms. The normalized rest-frame integral gives $\Phi_v$, constant at one. The spatial eigenvalue $v^2-1$ and time factor $\cosh(v\eta)$ give exactly the required load. In (28) the right-hand side of the center test is bounded by $(2/7)\sinh^2|\eta|$ via convexity and $b_\chi<16/15$. Integrating $\sqrt{u_\chi}T_c$ using $T_c\ge(6/7)\cosh\eta$ gives squared factor at least $108/343>2/7$. The best minimum is therefore $3-4/K_r-b_\chi/w_\chi^2$. Mere vanishing loses attainment since equality at cap one requires constant spatial covariance centrally. A zero-load exponential mode removes any uniform lower bound. Outside (28), $(r,z)=(1/3,7/6)$ gives the symmetric-average upper test with quadratic coefficient $-3/16$ below $-27/8$, even for asymmetric increments. Neither deadline optimization nor a full minimax branch rule is needed for these statements.

**Variance and normalization.** A full smooth positive symmetric bisolution matrix defines a smooth centered Gaussian displacement: local Sobolev moments of every order are finite on compact subpatches; countably many dense tests impose the wave equation. Independent addition preserves commutator and Hadamard singularities. The integrated symmetrized Gram derivative products are trace class by the integral of products of norms. In an eigenbasis the mean is the trace and variance twice the squared Hilbert–Schmidt norm. Conditioning on the shift gives $Q_1\ge0$ by vanishing odd reference moments. A mixture of strengths zero and $h_{\rm mix}\ge1$ with mean strength one has the same two-point matrix but excess $(h_{\rm mix}-1)(Q_2+M_\chi^2)$, and common-label covariance $(h_{\rm mix}-1)M_\chi^2$ even if the conditional connected correlations cluster. This argument is not a quasifree unboundedness theorem.

For one occupied product project on the field at the spatial center. The remaining derivative bracket is nonpositive since $0\le-\partial_\xi\log\Phi_v\le1-v$; hence $Q_2/M_\chi^2\ge2\Phi_v(R_*)^4$. At $(r,z,v)=(1/3,1/12,1/2)$ I get

$$
 \omega=-7,\quad \zeta=\frac{n_s}{4320\pi^2},\quad
 \sigma^2=\frac{n_sG_N}{30\pi},\quad a(0)^2=\frac{n_sG_N}{45\pi},\quad
 C_{\rm rad}=-\frac{15}{8}\sigma^2,\qquad M_\chi=-\frac{n_s}{128\pi^2}.
$$

Here the net floor, local affine share, gravity-only minimum and assigned share are $1/8,1/16,0,3/4$, respectively; the product gives $\min(f_g-W_\varphi)=-15/4$. The scalar costs are $G_N|R_b|=135\pi/n_s$ and $G_N\sup|R|=270\pi/n_s$, but active tail amplitude and central second cost are $21/4,21/8$ **independent** of species count. Proper radius and duration upper bounds for the stated test are about $0.0168314\sqrt{n_s}\ell_P$ and half that, respectively. These are not fixed macroscopic resolutions as $n_s$ varies.

Dividing the two integrands by $M_\chi$ using $U=3/[2(1+y)]$, $E=3U/2$, $D=3/4-E$ gives

$$
 g_G(y)=\tfrac{16}{15}(1+y/2-y^2/2),\qquad g_s(y)=\tfrac45-(1+y)^2/30.
$$

They are both positive; the first rises and second falls on $0\le y<.00126$. The **same** nonnegative normalized test preserves their upper bounds. The conditional-mean variance bound at $R_*=1/5$ yields $2\operatorname{sech}^4(.1)$ and, after division by squared maxima, about $1.720912,3.335380$. The conservative printed inequalities follow even with $\cosh(.1)<1.00501$ and $g_G\le16(1+.00126/2)/15$. These compare to geometry and conditional assignment, not reference noise.

**A15.17ak–aq.** With the summed product fixed, the sums of variances of the temporal factor defect and spatial eigen-equation defect vanish. Each therefore vanishes and pairs to zero with every field. Joint spatial invariance makes every entry radial; multiplying by $\sinh\xi$ gives the unique regular radial shape. Thus the product multiplies $P_{\rm sp}\succeq0$, real symmetric of trace one. Species rotation preserves the summed stress. Gaussian independence of the eigencomponents gives multiplier $\operatorname{tr}P_{\rm sp}^2\in[1/n_s,1]$, both endpoints possible even with equal diagonals. With identical independent references $Q_1$ contracts only diagonal increments, not arbitrary cross terms.

With equal fixed product marginals but unrestricted Gaussian cross entries the joint operator is an average of isometric copies of $\mathsf B_\chi$. If its single-species negative index is one, the lower endpoint is

$$
 \frac2{n_s}\left[(d_--\textstyle\sum_{j<n_s}p_j^+)^2+\sum_{j\ge n_s}(p_j^+)^2\right].
$$

Compress to the $k_\chi\le n_s$ dimensional span of the negative directions. Each copy puts trace at most $\sum_{j<k_\chi}p_j^+$ there since its own negative vector is in the span. Cauchy–Schwarz costs at least $(d_--\sum_{j<k_\chi}p_j^+)^2/k_\chi$ in squared norm, using $d_->\sum p_j^+$. The other block loses at most $k_\chi-1$ positive directions per copy by dimension counting. Cross traces of positive operators are nonnegative, so that block costs at least $\sum_{j\ge k_\chi}(p_j^+)^2/n_s$. Dropping off-block costs and increasing $k_\chi$ to $n_s$ proves the bound. Cyclic placement of each copy's first $n_s-1$ available positive directions on the other negatives and private orthogonal spaces for the rest attains it. Identical copies attain the upper triangle bound. Isometries preserve every marginal kernel, smooth vector derivative and equation, not just four jets. Gaussian superposition with square-root weights interpolates **covariances**, not states, continuously giving the entire variance interval.

For rotational tests, orthogonality to the center evaluation kills the spherical mean by the regular radial ODE. The unit-sphere gap two then makes the form positive on this complement when $2/\sinh^2 R_*>1+2v^2$, since the negative coefficient relative to $\cosh^2(v\eta)$ is at most $1+2v^2$. Vanishing on an open shell would kill every radial harmonic coefficient. Negative trace gives exactly one negative direction. A finite-dimensional evaluation space would make the kernel restricted to two different positive radii a zonal polynomial; analyticity, positivity and decay of $\Phi_v(\operatorname{arcosh} x_0)$ for $x_0>1$ preclude that. Thus an infinite positive tail remains. With $m_-=d_--\sum p_j^+$ and $s_+=\sum_{j\ge n_s}p_j^+$ the gap over $2/n_s$ after dividing by $M_\chi^2$ is $2(2m_-s_++s_+^2+\sum_{j\ge n_s}(p_j^+)^2)/(n_sm_-^2)>0$. No uniform gap as supports shrink follows.

At the event the standardized spectrum is proportional to $(-(1+2v^2),(1-v^2)/3,(1-v^2)/3,(1-v^2)/3)$ by the radial expansion. The same formula gives v11's answer with $\min(n_s,4)$, no divisibility condition. At $v=1/2$ the first four ratios are $26/3,3,34/27,1/2$ rather than $26/(3n_s)$ under joint invariance. Gaussian pairing gives continuity of the smooth moments. For $n_s>1$ strict improvement at the event therefore persists for sufficiently small nonzero resolution with that fixed coupling. Only for identical independent references does the stated comparison immediately extend to the full variance by common $Q_0,Q_1$.

**A15.17ar — separate large-shell check.** For $0<v<1$ on a fixed compact time interval, differentiated spatial covariances decay as $O(e^{-(1-v)\xi})$ including the transverse mixed term. Pairing squares this decay. On rotational shells of inner radius $R_*$, $\cosh\xi\ge1+A_*(1-\cos\theta)$; the angular average is bounded up to a constant by $\int_0^1(1+2A_*t_*)^{-2(1-v)}dt_*\to0$. The mean stays fixed. Thus no positive uniform lower ratio over all shell radii, even without using cross correlations. This does not contradict the small-ball spectral theorem.

## 5. Off-paper attack only: A15.17as–au

**R13v11E1 / as — supported.** One occupied centered Gaussian product, frequency $1/2$, covariance $4L_\chi\operatorname{sech}(\xi/2)$ at the center time, equal sampling of the improved $a^4$ density. Normalizing the spatial field to a unit-variance field $g_0$, the density divided by $|M_\chi|$ at time factor $T_i$ is $\tfrac43 T_i|\nabla g_0|^2-(1+T_i)g_0^2$. I get longitudinal derivative covariance $-\Phi_{1/2}''$ and transverse values $-\Phi_{1/2}'/\sinh\xi$ in parallel frames. Squared norms of the mixed and single derivatives are $x[(1-2x)^2+2x^2]/16$ and $x(1-x)/4$. The two connected Gaussian pairings give

$$
 K_{12}=\frac{2x}{9}[9+(6+3x)(T_1+T_2)+(4+2x+6x^2)T_1T_2].
$$

It is increasing in either time factor, so projection to time zero lowers the energy of any probability test, no angular symmetry needed. The coincidence check at time zero is $26/3$.

**R13v11E2 / at — supported.** After projection $k_0=2(25x+8x^2+6x^3)/9$ is a covariance. Rotational averaging contracts the norm of the centered random variable. The radial Laplacian gives $\Delta x^j=jx^j[(j-2)-(j-1/2)x]$, so $9\Delta k_0/2=-25x-25x^2/2-6x^3-45x^4$. Smoothness at zero gives zero initial flux. For fixed second point the spherical mean in the first variable strictly decreases by integrating this negative Laplacian over the ball. Push the two radial probability measures out successively. Two independent uniform sphere points give $x=(1+A_*t_*)^{-1}$ with $t_*$ uniform on $[0,1]$. Their first three moments are $\log(1+A_*)/A_*,u_*,u_*(1+u_*)/2$. Hence the infimum is

$$
 B(1)=\frac29[25\log(1+A_*)/A_*+8u_*+3u_*(1+u_*)].
$$

Attainable in the probability closure, not by a smooth spacetime density. Thin inner shells and temporal bumps approach it. Limits are $26/3$ at zero radius and asymptotic $(400/9)R_*e^{-2R_*}$ at infinity, confirming ar in this case. Signed smearing invalidates the reduction.

**R13v11E3 / au — supported as bounds.** At radius $.2$, $B(1)\simeq8.410860284$; separate squared denominator maxima give $7.383129737$ and $14.309592165$. Independent equal shares divide by $n_s$; unrestricted cross covariance need not. This is neither the finite spectral infimum for arbitrary joint matrices nor a computation of $Q_0+Q_1+Q_2$.

**R13v11P3 — further refinement, not in the submitted prefix.** In fact the second normalization is sharp and the first can be improved. For equal time factors $T$ the sphere energy is

$$
 B(T)=\frac29\left[(9+12T+4T^2)\frac{\log(1+A_*)}{A_*}+(6T+2T^2)u_*+3T^2u_*(1+u_*)\right].
$$

To minimize a normalized ratio reweight the probability measure by $g_G$ or $g_s$ and divide by its mean. This is invertible since both functions are positive. Optimize the kernel $K_{12}$ divided by the two pointwise factors of that function. For $g_s$ the result increases with each $|\eta|$, so time zero and the same shells give the exact infimum $B(1)/(23/30)^2$.

For $g_G$ it **decreases** with each $|\eta|$ on $0<|\eta|<.05$. Indeed, as a function of $T_1$ the bracket has intercept at least 15 and slope below 22 ($1\le T_i<1.001$), giving $\partial_{T_1}\log K_{12}<.6$. Also $dT_1/d|\eta|=\sinh|\eta|/2<.501|\eta|$, while $dy/d|\eta|\ge|\eta|$ and $\partial_y\log g_G>.49$. Project to the time boundary in the closure. At $T=\cosh^2(.025)$ the spatial kernel remains a covariance with negative Laplacian: the cubic coefficient of $9\Delta K_{12}/2$ is $12T^2-18T<0$ and the other nonzero coefficients are negative. Rotation and shell pushing therefore still apply. The exact infimum is $B(T)/g_G(\tan^2(.05/\sqrt2))^2\simeq7.388072194$, approached by time bumps just inside either edge and inner shells. Thus optimizing the denominator separately does lose something for geometry. No pointwise or quantum variance limit is needed.

## 6. Primary text and prior-art limits

I opened the equations or theorem text below. References use v11 numbering; page numbers for preprints are PDF pages. These comparisons provide no priority inference.

* [1, v2 p. 2](https://arxiv.org/pdf/2510.13971v2#page=2), [published p. 083530-2](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2), theorem and (6): nonstatic flat/open, positive $C^2$ radius, bounded invariants, null completeness. [2, pp. 4–6 (2.6), Thm 1 (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=4): complete slices, full cosmic axis and both affine ends, independent-endpoint liminf. Neither constructs this source or proves absolute integrability in general. [8, Condition 1 pp. 2–3](https://arxiv.org/pdf/0705.3193v2#page=2) requires self-consistency in a regime well below Planck curvature and discusses divergent gravitational coupling.
* [9, Thm 1 p. 1](https://arxiv.org/pdf/1704.00353v4#page=1): time oriented, at least $C^2$, timelike complete and globally hyperbolic. [24, pp. 2–3 (1.1), Definitions 1.2–1.4 and Thm 1.6](https://arxiv.org/pdf/2312.07443v2#page=2), [p. 6 Prop. 2.1 (2.2)–(2.3)](https://arxiv.org/pdf/2312.07443v2#page=6): half-line, dimension at least two spatially, complete simply connected negative slices, vanishing scale, no particle horizon, divergent exponential product. The boundary-chart inclusions suffice; equality with the entire boundary is not assumed.
* [3, printed pp. 10–11 (1)–(6),(8),(10),(12)–(15),(18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), scan `5658d2830fc7`, inspected as images. $+---$, negative Einstein source sign, conformal time; after (5) they remove fourth derivatives. Reading $180\pi a^2/G_N$ as scaled squared radius and the left of (12) as $a^2 X$ gives $(\widetilde\beta,C_{\rm rad})=G_N(1,-6)/(180\pi)$ for the complex scalar, $G_N(11/2,-51/2)/(180\pi)$ for the spinor from (5),(12). I also see $11/(960\pi^2)$ in (8), with no scalar-like $a^{-2}$. **Unresolved**, not repaired by inference. The branch in (15),(18) approaches Milne; adding the constant in §3 changes it.
* [18, pp. 11–12,14 (65),(74),(83)–(84)](https://arxiv.org/pdf/2110.06662v2#page=11) and [19, pp. 2–4 (1),(4),(6)–(8)](https://arxiv.org/pdf/1406.3360v2#page=4): hyperbolic minus Bunch–Davies and Milne conformal thermal limit at infinite inverse temperature give $-1/(480\pi^2a^4)$ per real scalar, not the Minkowski value at $2\pi$. [20, pp. 2–3 (1),(4)–(6), pp. 5–9 (15)–(16),(21)–(26)](https://arxiv.org/pdf/2205.01619v3#page=9): $+---$, three spatial dimensions, $k=-1$, negative radiation, positive constant. Their signed $b$ is minus the draft's positive magnitude; substituting the cosh of twice the scaled time for the squared radius solves the stated Einstein problem. Use the specific p. 9 case, not the broad p. 10 sentence. No vacuum residual.
* [5, pp. 6,9,12,14–16 (2.1),(2.13a,b),(2.14e), M1, (4.1)–(4.4),(4.8)–(4.9)](https://arxiv.org/pdf/2308.11040v1#page=9): expanded first agrees, third opposite with positive density, vector 12, closed de Sitter. [10, pp. 7,12,14–16,18 (2.3)–(2.5),(3.3),(3.8),(3.12)–(3.14),(3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7): same expanded comparison despite opposite inverse-variation prefactor, $\hbar\alpha_3=-\beta$ on left. Nonzero speed explicitly assumed; inverse-sixth minus in (3.12) becomes plus in (3.14). [15, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes perturbative Taylor selection from unrestricted dynamics. [16, pp. 2–3 (6)–(9),(15a)](https://arxiv.org/pdf/0708.0411v2#page=3) assumes positive derivative, opposite flat scalar sign, no extra Euler tensor. None justifies dividing through the zeros here.
* [6, pp. 2,4,7 (1)–(2),(7),(23)](https://arxiv.org/pdf/1301.5002v3#page=7): flat stress zero, type D removed, raised bracket twice $H^{(3)}$, $\beta=G_Na_4/\pi$. [7, pp. 3–4 (1.1), p. 10 after (3.24), pp. 18–19 (5.9),(5.11),(5.13), pp. 36–37 (C.31)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=36): $c_4=\pi^4C_T/40>0$ is needed with $1/3\le a_4/c_4\le31/18$; unitary, parity preserving, unique stress; finite central charge and clustering in the separate higher-spin free-structure argument. [14, pp. 6–8 n. 2, (2.3)–(2.16), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): Euclidean sign, Dirac counts, vector prescriptions, $+12\zeta_E$, closed continuation. Expanding (2.15) requires $3b'/b$, not the reciprocal in (2.14).
* [22, v1 pp. 5,7–8](https://arxiv.org/pdf/2502.02281v1#page=7) and [v2 pp. 7,9–10](https://arxiv.org/pdf/2502.02281v2#page=9), (9),(14)–(21): $+---$, proper time, open, mass and gauge forcing off. $\alpha=8\pi G_N c_{\rm an}$, $\beta=-16\pi G_N b_{\rm an}$. Expand (16) before setting $c_{\rm an}=0$ (18 scalars and one Maxwell, Euler count 80). The higher trace gives Euler part $-24 b_{\rm an}X(\dot H+H^2)$. Completing (20) adds $3(2b_{\rm an}-c_{\rm an})/a^4$, requiring $\rho_{r0}=12(c_{\rm an}-2b_{\rm an})$ for zero additional radiation. Direct $\partial_t+4H$ on the gravitational densities gives **minus** $HT_j$, unlike (18); the curvature cross term contributes $-12(2b_{\rm an}+c_{\rm an})H(\dot H+H^2)/a^2$. The volume clock stalls at a turn. [23, v2 pp. 7–8](https://arxiv.org/pdf/2012.10554v2#page=7) and [journal pp. 5–6](https://inspirehep.net/files/26a6c50eda60a68ddd4797b3d57fda63#page=5), (17)–(26): opposite trace, no radiation quarter, first versus last line of (24) changes $2b_{\rm an}+c_{\rm an}$ to $b_{\rm an}+c_{\rm an}$, not a pure radiation offset. These are off-shell checks, not general-lapse identities.
* [21, pp. 3–5 n. 2, (5)–(9),(14)](https://arxiv.org/pdf/0708.2450v2#page=4) uses positive timelike norm and minus Einstein tensor in (7); smooth difference, not absolute stress. [26, pp. 3–4 Defs. 1.1–1.2, pp. 6–9 Lemmas 2.1–2.4, p. 14 (9)](https://arxiv.org/pdf/0806.0803v2#page=6) gives orientation-preserving conformal transport and finite Wick freedom before imposing conformal covariance. [27, pp. 5–6 (2),(8), p. 12 field operator, pp. 14–16 (64)–(69),(76)–(78)](https://arxiv.org/pdf/2612.37425v1#page=14): same metric and curvature sign; $I=-H^{(1)}$, Weyl variation vanishes; no closed-mode or stellar half-geodesic result transferred. My bare Wick calculation uses (65), **not** import of the numerical finite choice following [26, (9)].
* [25, §II p. 3 (2)–(3)](https://arxiv.org/pdf/1901.11181v2#page=3) has the same spatial factor but different field dynamics. [28, pp. 10–11 (9)](https://arxiv.org/pdf/1304.5645v1#page=10) includes supplementary $iv$ and trivial $i$ in the positive spherical representation; principal modes alone miss the product. [29, pp. 9–10 (3.12)–(3.17)](https://arxiv.org/pdf/gr-qc/0010019v2#page=9) has centered anticommutator eight times its noise kernel, so identical real smeared variance is four times that smeared kernel. Wick pairing is used only inside Gaussian components.
* **Unchecked originals:** APS full text HTTP 401 for [4](https://doi.org/10.1103/PhysRevD.29.615), [12](https://doi.org/10.1103/PhysRevD.20.1757), [17](https://doi.org/10.1103/PhysRevD.28.271), [10 journal](https://doi.org/10.1103/PhysRevD.47.1339) and [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712). [11](https://doi.org/10.1016/0370-2693%2880%2990670-X) and [13](https://doi.org/10.1143/PTP.75.845) metadata or blocked full text; [22 chapter](https://doi.org/10.1007/978-3-032-15703-4_6) landing page only. [17 erratum, p. 2695 lower notice](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) **was** accessible: start-time lower limit in (3.3) and finite **probability** claim among asymptotically classical solutions. No identification with this ODE threshold. No abstract substituted for equations.

## 7. Formal boundary and individual dispositions

I fetched all nine [public files at ac594619](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) anonymously. They matched original checkout bytes, including the seven inputs in [SHA256SUMS](../proofs/anec-m2gh-u3-all/SHA256SUMS) and the map in [receipts](../proofs/anec-m2gh-u3-all/receipts.json) `436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe`.

* [Challenge](../proofs/anec-m2gh-u3-all/Challenge.lean) 285 lines `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`, specification with placeholder at 283. Lines 18–64 match derivatives, signs, contractions and (1); comments do not fix an action or field state. Lines 103–134: real affine domain, nonzero null velocity, absolutely continuous timelike competitors, **total** integral. Lines 158–191: smooth Lorentz signature and inverse time sign, conservation, all components, separate integrability. Lines 199–237,245–271: positive factor on domain, no surjectivity, conserved residual on null/causal vectors, bounded-time limits at both ends, weak law plus **some** nonnegative constant. No extra flat ansatz.
* [Main](../proofs/anec-m2gh-u3-all/src/Main.lean) 3185 lines `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`; first 272 lines identical. Lines 746–747,1805–1815,1938–1973,2035–2044,2744ff,2863–2867,2961–2972,2984ff,3065–3070,3079–3084,3090–3104,3135 implement metric, integrable negative line, tuned estimates, smooth global solution, residual lift with $3r/\sigma^2$ and sufficient floor $\sigma e^{-c}$. Challenge 279–282 and Main 3162–3183 agree on three separately quantified **negations**, vacuum, weak, null by inclusion. The root exports neither a prescribed constant, Taylor parity, (4)'s equality, all-geodesic completeness or extensions, nor trace alternatives, noise, trapping or a state.
* [Toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) Lean 4.35.0; [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) both implicit options off, Statements imports Mathlib. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) `93672605fa63` targets only `MasterConjecture.m2gh_open_neg_all`, nanoda on, `Classical.choice`, `Quot.sound`, `propext`. [Manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) `01d5da5b76a3` resolves Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, matching Lake and export HEAD despite input tag `v4.35.0`. I compared inherited names, URLs and revisions with [upstream](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json): plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607.
* 12 Dec 2026 UTC: creation 04:21:22 → submission 181 at 04:22:32 **reported** by the earlier closeout, not reconstructed from unsigned extracts. I decoded accepted exit-zero receipts 141 plain 04:24:15 and 142 paranoid 04:31:15, same bindings, nanoda and lean-default; 142 also leanchecker-paranoid, lean4lean, con-leche and con-ron. [Archive limits](../proofs.md#what-the-archive-establishes) `75d5b37ce8ae`: historical manifest warning, export-time pins, not historical cache contents. Raw logs, pre-export edits and historical dependency cache internal-only, not replayable from the bundle. No private source or proof tool used; an independent clean pinned comparator replay remains outstanding.
* I fetched [public manuscript history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/open-vacuum-bounce.md) and hashed the ordered raw revisions (commit:content prefixes): `09bb91e9:1e4a20e6` 05:42:53 → [both proof paths](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) 09:11:40 → `fdf8f323:2961811d` 19:14:16 (no exact report pair) → `eebfdfab:6b332b04` → `f278be8b:271442bb` → `99c279d4:5cce8daa` → `1ff1d006:cb5e0e4a` → `b4031ad3:d7e0f38b` → `2a9181dc:f373b894` → `789d0ada:a874912c` → `3c80fb89:22173563` (1 Jan 2027 20:22:53). The public listing I saw ended at v10. The reviewed v11 is the separately hashed supplied artifact, not a claimed public commit.

### Request ledger on the marker digest

Versioned suffixes inherit R13 unless otherwise identified. “Met” means the specific check, not clearance.

| Requests | Disposition |
|:--|:--|
| R13a; b; b.1; c; d; e | a met isotropy §5; b analytical parity and Taylor §§4,7; b.1 independent-end identity §§2,5; c published [1] checked; d partial §7 above; e met prescribed positive constant §6.1, not the root. |
| S04a/.1/.4/.5; b/.2; c/.3; d/.6; 029 | a met ODE, signs, costs, credit and whole product; b tuned versus prescribed distinguished; c relatively open displaced data only; d heading and old table bar fixed. |
| R13M1/A04-M1; R13P1/A04-P1; R13P2/A04-P2 | Met joint turn exclusion; fixed-constant identifiability and reduction; floors versus samples. |
| v3M1; M2; M3; M4; P3; P4 | Met integrable rate error; three turns; Euclidean convention; undivided zeros; gravity square sign; full/half action. |
| v4M1; M1a; M1b; M2; P6; v5P4 | Met expanded sign, variation prefactor, independent conservation, key disambiguation, positive two-point normalization and higher-spin scope respectively. |
| v4E1,P7,v5M1; v4E2; E3; E4; E5,v5M2; E6 | Met symmetric optimizer for every ratio; strict mixed infimum; nonuniform short test replaced; exceptional family; converse and flank zeros; radiation cost. |
| v4L1,v5L1; v5P1; P2; P3; E1 | Scalar normalization and (12) checked, spinor (8) resolution open. Mixture and retuning algebra, active costs, named gap and joint window met conditional on those inputs. |
| v5E2; E2a; v6E1; P3; v6L1; L1a | Decline importing A06d fixed-radius, fixed-load, first-correction or interpolation tests for a different law. Negative residual radiation fails NEC. Einstein precedent and its limitations checked [20]. |
| v6P1; P2; v7M2; P3 | Split versus response and smooth versus absolute noise distinctions met; actual response and full noise open. Finite slab and both simple crossings met. |
| v7M1; M3; M4; P1; P2; E1; E2 | Met adverse skew; strict open image; running truncations; uniform curvature; both infinite parts; two-ended trap; optical criterion with half-line gluing. |
| v7P4; E3; v8M2 | Met specified edition density offset, cross term, clock and polynomial continuation (§6 above); chapter open. |
| v3P5/A04-P5, v6P4, v7M5,P5, v8M3; R23v2P4,v3E4,v3E15,v4E8,v5E11,v6E12,v7E15,v8E9 | Method and reverse pin met in synthesis 972–1030,1200: cosine, slope cases, separate optimizer, finite versus trapped, sign and state limits. Immutable **v8**, not adoption of v11. |
| v8M1; E3; M4; E1; M5; E2 | Signed boundary checked; full signed frontier unnecessary. Decline importing finer clock-error expansions and deadline optimization; no threshold promotion. |
| v8P1; P2; P3; P4; E4; E5 | Met spatial obstruction, fixed-window depth, subtraction, noise distinction and fixed decay. No need for cross-ratio optimization or quantitative rigidity here. |
| v9M1; M2; P1; P2; P3; E1; E2; E3; E4 | Met window, zero boundary and notation, whole-load class, matrix/clustering caveat, finite smearing. Deadlines separate; outside countertest checked, general minimax not required; trace-class and Gaussian displacement met; branch rule not imported. |
| v10M1; P1; P2; P3; M2; P4 | Increment, decay scope and key repaired. Conditional calibration met, absolute interpretation still gated (§3). Three denominators checked. Both independent point refinements verified by compression and global isometries. |
| v10E1; E2; E3; E4/R23v10E4 | Supported respectively joint invariance, broken cross-invariance, finite one-negative spectrum and strict tail, large-shell failure of unrestricted extension (§4). Last is separate. |
| v11E1; E2; E3; v11P1; P2; P3 | Log kernel, sharp ball and normalization supported separately §5. Minor sampling clarification §1. Bare Wick example §3 and sharper denominators §5 are my analytical checks, not v11 claims; review independently before adoption. |
| R1,S10.4,S12b; S10.5,S12a | Partial: input map, ordered public history and runnable reduction, not independent replay. Physics role only; require separate correctness report on identical bytes. |
| R2,S10b/.6; R3,S10.1; R4; R5; R6 | Units and costs met; no joint turn witness here, broader question open; no lens; ledger above; no sphere cut, full hyperbolic domain and extensions checked. |
| R7,S10a/.2; R9,S10c/.3/.10; S10d/.7; S10e/.8 | One flat-first synthesis with this technical companion, not a second classification. Cosmology not propulsion; P05 separate, no pipeline claim. Diagnostics and key met; minor v11P1 above. |
| S11a/.1,S10.9; S11b/.1–4 | Historical originals open as itemized. Simon, preprint reduction, Jordan and closed comparison checked. Decline .2a–c unused second tensor, divergence and 1992 dictionary; .2d–e no finite-lapse inference; .3–4 no flat linearization or closed-state transfer. |
| R10–12,R14–19; S01–03,S05,S08 | Other manuscripts' own requests not adjudicated or transferred. |
| R8,S12c | **Hold for documented human specialist review in quantum field theory on curved spacetime before submission**, alongside the source and replay gaps. |

## 8. Independent runnable calculations

Command: `python3 -` with each Python block separately on standard input, assertions enabled. I ran the blocks in isolated Python evaluation with fresh namespaces, standard library only. No code from the evidence was run. The following are observed outputs, not Lean certificates.

**Metric to residual and clock.** At a fixed event use ball coordinates $x^i=2a_0 y^i$ with $a_0$ the event radius held fixed in the coordinate change. Spatial metric $(a/a_0)^2(1-|x|^2/(4a_0^2))^{-2}\delta_{ij}$, evaluated at $x=0$, $U=1/a_0^2$, $\sigma=1$. Differentiate the connection including the inverse metric, compute Ricci and Riemann square, then use homogeneity and $U'=-2hU$ for scalar derivatives. Free `j` means $j_0=q'$. Small integer and dyadic operations; after contraction separate degrees in $h,p,U,q,j_0,r$ are at most $4,2,2,1,1,1$. The two basis vectors `b,c` in [22] check both independent weights including zero box. Output: jets, component comparisons, clock/offset pairs.

```python
from itertools import product
I=range(4); e=(-1,1,1,1)
count=0
for h,p,U in product(range(-2,3),(-2,0,3),(1,3,7)):
    def g(i,j): return e[i]*(i==j)
    def dg(i,j,k): return 2*h*(i==j!=0 and k==0)
    def dd(i,j,k,l): return (i==j!=0 and k==l)*(U if k else 4*h*h+2*p)
    def low(i,j,k,*a):
        f=dd if a else dg
        return (f(i,j,k,*a)+f(i,k,j,*a)-f(j,k,i,*a))/2
    def con(i,j,k): return e[i]*low(i,j,k)
    def dc(i,j,k,l): return e[i]*(low(i,j,k,l)-dg(i,i,l)*con(i,j,k))
    def ri(i,j,k,l):
        return dc(i,j,l,k)-dc(i,j,k,l)+sum(con(i,k,m)*con(m,j,l)-con(i,l,m)*con(m,j,k) for m in I)
    B={(j,k):sum(ri(i,j,i,k) for i in I) for j,k in product(I,repeat=2)}
    D=h*h-U; E=p+U; A=2*D+E
    R=sum(e[i]*B[i,i] for i in I)
    C=sum(e[i]*e[j]*B[i,j]**2 for i,j in B)
    W=sum(e[i]*e[j]*e[k]*e[l]*ri(i,j,k,l)**2 for i,j,k,l in product(I,repeat=4))
    assert R==6*A and W-4*C+R**2==24*D*(D+E)
    for q,j,r in product((0,3),(-2,4),(1,4)):
        da=4*h*p+q+2*h*U; dda=4*p*p+4*h*q+j+2*U*(p-2*h*h)
        K={(i,k):6*((i==k==0)*dda-con(0,i,k)*da) for i,k in B}
        box=sum(e[i]*K[i,i] for i in I)
        L=D+r*D**2+U**2+2*U*h*h+6*h*h*p+2*h*q-p*p
        err=j+(1+2*r*D)*E+3*h*q+6*p*p+2*U*(p-h*h-U)
        assert 2*h*E*(1+2*r*D)+2*p*da+2*h*dda-da*E-A*(q-2*h*U)==2*h*err
        for i,k in B:
            y=g(i,k); z=B[i,k]
            a1=2*K[i,k]-2*y*box+y*R*R/2-2*R*z
            a3=6*sum(e[t]*B[i,t]*B[t,k] for t in I)-4*R*z+y*(1.5*R*R-3*C)
            assert 6*z-3*y*R-a1-r*a3==y*(-18*L-(12*err if i else 0))
        for b,c in ((1,0),(0,1)):
            rho=6*b*h**4-6*(2*b+c)*U*h*h+3*c*(p*p-2*h*q-6*p*h*h)
            dr=24*b*h**3*p-12*(2*b+c)*U*h*(p-h*h)-6*c*h*(j+3*h*q+6*p*p)
            assert dr+4*h*rho==h*(c*box+24*b*D*(D+E))
            assert rho+3*(2*b-c)*U**2==6*b*D**2+3*c*(2*h*da-A*E)*(-1)
        count+=1
print(count,16*count,2*count)
```

Observed:

```text
360 5760 720
```

**Sampled dynamics.** Start with $(h,p,q,U)=(0,0,0,1)$ and compute the evolution via the on-shell $A''$ equation, evolving $U$ directly rather than the log radius. RK4, step $1/m$, finite horizons 10 and 2. Rows: $r,m$, sampled maximum absolute $E$, sampled first and second global-style ratios for $Y$, sampled minima of $f,F_{\rm eff}$ and maximum absolute constraint drift. No enclosure.

```python
from math import sqrt
for r,end in ((1,10),(100,2)):
    def field(z):
        h,p,q,u=z
        D=h*h-u; E=p+u; A=2*D+E
        a1=4*h*p+q+2*h*u
        a2=h*a1-(1+2*A+2*r*D)*E
        return p,q,a2-4*(p*p+h*q)-2*u*(p-2*h*h),-2*h*u
    for m in (800,1600):
        z=(0.,0.,0.,1.); m0=m1=m2=err=0.; f=ff=1.
        for i in range(m*end+1):
            h,p,q,u=z; D=h*h-u; E=p+u; A=2*D+E
            k=field(z); m0=max(m0,abs(E));m1=max(m1,abs(q+k[3]))
            m2=max(m2,abs(k[2]-2*(p*u+h*k[3])))
            err=max(err,abs(D+r*D**2+2*h*(4*h*p+q+2*h*u)-A*E-r))
            f=min(f,1+2*A); ff=min(ff,1+2*A+2*r*D)
            if i==m*end: break
            def step(c,b): return tuple(x+c*y/m for x,y in zip(z,b))
            l=field(step(.5,k));v=field(step(.5,l));w=field(step(1,v))
            z=step(1/6,[a+2*b+2*c+d for a,b,c,d in zip(k,l,v,w)])
        print(r,m,*(f'{x:.5f}' for x in (m0,sqrt(r)*m1/m0,r*m2/m0,f,ff)),f'{err:.2g}')
```

Observed:

```text
1 800 1.73653 1.13235 3.48668 -1.00000 -3.00000 1.4e-12
1 1600 1.73653 1.13235 3.48669 -1.00000 -3.00000 8.2e-14
100 800 16.15855 215.71259 44318.52840 -15.18997 -201.00000 4.5e-06
100 1600 16.15855 215.72743 44322.38426 -15.19009 -201.00000 2.8e-07
```

**Noise and reference split.** Frequency $1/2$, equal marginal products. Merge common standard-normal indices before squaring weights. Check the connected pairing on an exact rational grid (degree at most three in $x$ and one in each time factor). Next: three conditional bounds using the actual denominator maxima, three journal bounds, then my refined geometric infimum. The support radius is in $\sqrt{n_s}\ell_P$ units. Last rows: central timelike split on (22) at $\sigma=1$, $\kappa=3/4,U_c=3/2$. Here the Jacobi length is $\sinh(\sqrt\kappa\epsilon)/\sqrt\kappa$; I subtract only the singular leading term including its volume factor. The rescaled remainder $288\pi^2$ times the difference should approach $-R_b=9/2$; these finite separations are illustrative, not a proof of the limit. Floating outputs may vary in the last digits.

```python
from math import tan,cosh,cos,sinh,log1p,sqrt,pi,asin,tanh
from fractions import Fraction as F
from collections import Counter
for n in range(1,8):
    weights=Counter()
    for i in range(n):
        jets=[(i+j)%n if j<n else (i,j) for j in range(4)]
        assert len(set(jets))==4
        for u,v in zip(jets,(-6,1,1,1)): weights[u]+=v
    print(n,F(2*sum(u*u for u in weights.values()),sum(weights.values())**2))
for x in map(F,['1','1/4','2/3','1/2']):
    for t in (1,3):
        for u in (1,5):
            # derivative squares from transverse and radial entries
            dy=x*(1-x)/4; mix=x*(1-2*x)**2/16+2*x**3/16
            pair=2*((1+t)*(1+u)*x-F(4,3)*(t+u+2*t*u)*dy+F(16,9)*t*u*mix)
            assert pair==2*x*(9+(6+3*x)*(t+u)+(4+2*x+6*x*x)*t*u)/9
R=.2; b=.05; A=sinh(R)**2; u=1/(1+A)
T=cosh(b/2)**2; y=tan(b/sqrt(2))**2
U=1.5/(1+y); E=1.5*U; D=.75-E
G=3*D/(-15*U*U/8); S=1-(.75**2+2*2.25**2/3)/(4*15*1.5**2/8)
def shell(t):
    return 2/9*((9+12*t+4*t*t)*log1p(A)/A+(6*t+2*t*t)*u+3*t*t*u*(1+u))
B=2/cosh(.1)**4
print(*(f'{v:.9f}' for v in (B,B/G**2,B/S**2,shell(1),shell(1)/G**2,shell(1)/S**2,shell(T)/G**2)))
print('radius',R/cos(b/sqrt(2))/sqrt(45*pi))
for dt in (.1,.01,.001):
    z=sqrt(.75)*dt; da=2*sqrt(2)*asin(tanh(z/2))
    fourPi2W=-1.5/(4*cosh(z/2)**2*sinh(da/2)**2)
    fourPi2H=-(z/sinh(z))**1.5/dt**2
    print(dt,round(72*(fourPi2W-fourPi2H),6))
```

Observed:

```text
1 26/3
2 3
3 34/27
4 1/2
5 2/5
6 1/3
7 2/7
1.960462521 1.720911850 3.335380470 8.410860284 7.383129737 14.309592165 7.388072194
radius 0.01683140201064231
0.1 4.484002
0.01 4.49984
0.001 4.499998
```
