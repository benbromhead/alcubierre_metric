# A04 / R13 · Correctness review of v10

<!-- review: correctness 22173563dcaff2b22e81ab99e8d6ce62cc3d3f30d2d33fde8211447b47d8d71e -->

## Abstract and agent verdict

**Retain the analytical companion; hold submission.** I found no counterexample to the tuned open chart result for $\alpha,\beta<0$, or to the newly restricted minimum in (28). The tuned example has $d=r>0$, $|\alpha R_b|=6$, $|\alpha\ddot R_b/R_b|=1+2r$, central coefficients $-1,-1-2r$, and no turn in the positive-$d$ vacuum family passes both unit tests. For fixed $r>3$ the small-radius trapped examples are incomplete. Positive Euler trace matches require negative radiation; the joint window needs $1/5<r<1/2$. The scalar results concern a **positive whole-load increment**, not arbitrary states. At frequency $1/2$ the one-field finite-resolution bound in Appendix A is about $1.96046$ in units of the squared mean change, versus $26/3$ for the smooth concentration limit. I support both separate species claims and obtain a sharp concentration formula also for two, three and five species below. None is a quantum point variance or a gravitational response. This is an independent correctness **agent** report, not peer review, clean Lean replay or human QFT approval.

## 1. Evidence and notation

SHA-256, recomputed; short entries are prefixes. Equations and references [1]–[26] use [v10](open-vacuum-bounce.md) numbering throughout. Target digest is the marker above, compared to [v9](https://github.com/benbromhead/alcubierre_metric/blob/789d0ada847509e72808d17879b536822416f6b7/research/papers/open-vacuum-bounce.md) `a874912c093a57f217c9153157ebc306600facfc6759a0ac802397bea96664e3` in the original checkout. The changes concern the abstract, notation, signed boundary, covariance hypotheses and scope, archive and Appendix A. I did not import a verdict from the preceding pair.

* [First report](open-vacuum-bounce.review.md) `6c0f8804cedf`; [16](open-vacuum-bounce.review16.md) `28870e100b544e53e63c21f939b5b1def9bacdfdef32c4ead6996413b06322da`; [17](open-vacuum-bounce.review17.md) `e54dfb3c833fe2fde37d1c985cecc2da2430313e26329deabb76ec367a868eb3`.
* [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [029:8](../../logs/029-draft-and-request-reconciliation.md#L8) `a9dff10fb9e9`; [synthesis](frw-anec-classification.md#L970-L988) `68c3dd8a1174`, [archive limits](../proofs.md#what-the-archive-establishes) `75d5b37ce8ae`.
* 1 January [05:00, including v9 closeout](../../logs/20270101T050003Z.md#bounce-review) `24fdb63c84d542605ea7364ace630ff1189e84fe31f928bf894cccca80ccbc76`, first 5,071 bytes `d12d4c689faa`; [06:00](../../logs/20270101T060003Z.md) `2901bfcddaaea48d5bf9e4533323675c89d1f58f1313c6618e1f6dc6c72de9ee`, first 12,465 bytes `3cc28ce12406`; [20:00](../../logs/20270101T200003Z.md) **first 5,448 bytes only** `c3e65acd76cbee8c80c563453da2d750e1593f3296f75b8151b01d413daacef2` for A15.17ak–al. The latter is not part of v10.

| Symbols | Meanings in this report, in order |
|:--|:--|
| $G,T^Q,S_{\rm cl}$ | Einstein tensor (total), local model, residual $G-T^Q$ |
| $G_N,\ell_P,t,a,H,\eta,\lambda$ | Newton constant, Planck length, cosmic time, radius, $\dot a/a$, conformal time, affine clock $d\lambda=a\,dt$ |
| $\sigma,s,r,d,K_r,m_r$ | $\sqrt{-\alpha},t/\sigma,\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r)$ |
| $h,p,q,j_0,U$ | $\sigma H$, its first three $s$ derivatives, $\sigma^2/a^2$ |
| $D,E,A,L,F,V$ | $h^2-U,p+U,2D+E$, constraint (6), evolution (7), function (9) |
| $f,F_{\rm eff},U_b,Z_a,w_a,v_a,I_a$ | metric derivative, null multiplier, quartic central $U$, $1/U$, $(\log a)_\eta$, $(w_a)_\eta$, bias (20) |
| $\kappa,U_c,N_c,Z_c$ | squared end rate in (22), central $U$ there, their sum, $\operatorname{sech}^2(\sqrt\kappa s)$ |
| $z,\bar\alpha,\bar d,\bar m,\omega,\mathcal Q$ | alternative Euler weight $\bar\beta$, first weight, constant in original units, $\max(\lvert\bar\alpha\rvert,\lvert z\rvert)$, $\bar\alpha/z$ for $z>0$, integral ratio (27) |
| $\chi,V_\chi,T_\chi,J_\chi,L_\chi$ | $a\varphi$, added variances of field, conformal derivative and traced gradient, $V_\chi-T_\chi-J_\chi$ |
| $u,b,w,v,\xi,\Phi_v$ | $K_r/(3-r)$, $8(z+r)/[K_r(3-r)]$, frequency cap $1-\delta$, product frequency, hyperbolic distance, $\sinh(v\xi)/(v\sinh\xi)$ |
| $g_\chi,P_\chi,M_\chi,Q_0,Q_1,Q_2$ | $f_g-W_\varphi$, $3\sec^2(\sqrt u\eta)-4/K_r$, unit smeared mean change, constant, linear and quadratic variance coefficients |
| $n,P_s,X,Y_j,B$ | species count, normalized species matrix, value vector and three spatial derivative vectors at the origin, smooth scaled density there |

**R13v10M1 — small notation/scope repair, not a failed theorem.** The new key describes $\xi,\mu,\delta$ as distance, spatial rate and required decay. In §6.1 $\xi$ is also a displacement vector, $\mu$ a characteristic root and $\delta$ a time half-width. Label those three as local to §6.1 or subscript them. In the abstract say “summed equal-time **increment** kernel” to exclude a reading about the full singular two-point function. The explicit hypotheses in §6.9 and Appendix A resolve the mathematics. Keep the “only in (28)” qualifier on depth, not on the two simple crossings.

## 2. Reduction, continuation and domain attacks

**Off shell.** The unit-slice connection has $\Gamma^x_{yy}=\Gamma^x_{zz}=-e^{2x}$ and $\Gamma^y_{xy}=\Gamma^z_{xz}=1$ with lower-index swaps. At $\sigma=1$ the covariant orthonormal Ricci entries are $-3(D+E),3D+E$ with spatial multiplicity three; the temporal entry changes sign in the mixed tensor. The scalar Hessian entries are $6A'',-6hA'$ in the same order. I obtain, in density and null-sum order,

$$
 H^{(1)}:\ (-36hA'+18AE,\ 12(A''-hA')+24AE),\qquad
 H^{(3)}:\ (-3D^2,\ 4DE).
$$

Here primes on jets are in $s$, $A'=q+4hp+2hU$, $A''=j_0+4hq+4p^2+2pU-4h^2U$. Hence $6S_{\rm cl}$ has entries $18L,-18L-12(j_0-F)$, $L'=2h(j_0-F)$ and the off-shell correction to (10) is $2(j_0-F)$. At a static $U_b$ the constraint alone holds forever, but the evolution requires $j_0=2d+U_b$; dividing away the turn would accept a false solution. My runnable coordinate calculation in §8 leaves this jet free. The paper's 540-point interpolation is also sufficient: degrees at most $(4,2,1,1,2,1)$ in its stated order.

**Existence.** $K_rU_b^2-U_b=d>0$ gives $K_rU_b>1$. Reversing $s,h,q$ preserves the system. At zero slope and skew the cubic leading $h$ term gives relative quartic coefficient $(2d+U_b)/24$. In particular $U_b=1$ requires $d=r$. Once $h>0$ and $U\le U_0<U_b$, the right side of (14) dominates $p^2+h^2+rh^4/3+(U_b-U_0)d/U_b$. A first recollapse contradicts that bound. The completed square in (10) controls $V$ from above on bounded horizons; solving back for $q$ controls all jets without an inverse power of $h$. The clamp is Lipschitz and the horizon bound precedes any possible exit. The log estimate integrates against $-U'$ **before** assuming exponential decay. It gives a lower bound for $h$; the integrated square then gives $p\in L^2$. Bounded $q,q'$ exclude shrinking spikes of $p$ and sustained slopes after $p\to0$, hence $q\to0$. The constraint gives $h_*^2+rh_*^4=d$ at the outward end. Only there eliminate $q$: $-2h_*$ and the roots of $x^2+3h_*x+1+2rh_*^2$ are stable, so the quadratic remainder gives integrable $h-h_*$ by variation of constants. This proves an exponential equivalent, not just a logarithmic rate.

The two strict outward entries persist on the smooth constraint since $L_U=2K_rU_b-1>0$. Move to $p=+\epsilon,h=q=0$ before taking the one-bounce neighborhood; $q'>0$ protects positive $p$ centrally. The opposite displacement forces two extra crossings, and $h'''>0$ excludes four by Rolle. The quartic degeneracy itself is not stable. Even at the sharp turn, $q=-1/\epsilon$ yields the fast limit $h/\epsilon=p_T\theta-\theta^2/2$ with a transverse second zero. Its regular strip extends, and its endpoints say nothing about the maximal ends.

**Theorem 2.** Substitution gives $Z_a^{-2}(w_a)_{\eta\eta\eta}=j_0+7hq+4p^2+18h^2p+6h^4$, $Z_a^{-2}(I_a)_\eta=2L+U+h^2+j_0-F$ and (20a) with $L$ off shell. Reconstruction therefore transports $L-d$ with derivative $-4h(L-d)$; it does not divide by a crossing speed. Before reaching $1/U_b$, bounded $U$ and (9) with $h\max(V,0)$ prevent finite escape. Through $r=3$, $Z_a<K_r\le4$ makes reaching $w_a=1$ sufficient by (20a). Through one, the lower forcing for $A+U_b$ is $2d+U_b-rU_b^2/2>0$; the derivative of the cosine-weighted comparison at its first possible zero is positive. The positive sine kernel for $Z_a$ gives entry before $\pi/(2\sqrt{2U_b})<\pi/2$ or the speed stop. For $1\le r\le3$ and $y_T=p_T/U_T<1$, the chord gives required gain $\le y_T^2\log(2)/2<2y_T/3$, supplied by the half-wave. For $y_T\ge1$, $(I_a-Z_a)_\eta=2dZ_a^2+Z_a(1-w_a)^2$ and $2r-2-Z_0>r-3+y_T^2\ge-1$ keep speed squared positive to the stop. A favorable skew buys **one** orientation.

Completing the square gives the sharp turn ceiling $-\sqrt{4rd+r/K_r}$ at $U_T=p_T+1/(2K_r)$ and $rp_T^2=d+1/(4K_r)$. Above three the symmetric optimizer has $v_a\ge y_T>1/2$, $v_a^2\le1+6K_rw_a^2$ before the stop, so attaining speed one costs at least $1/(1+\sqrt{1+6K_r})>1/(4r)$, more than needed for entry. The separate mixed amplitude has strict infimum $12/11$: the reciprocal bound $(1+y_T)/6+1/\max(3|y_T|,|y_T-2|)$ peaks at $1/2$ for $|y_T|<1$ and the amplitude exceeds three outside. The $r=2,y_T=1/2,d\downarrow0$ family realizes the limit, not an orbit at zero constant.

**Geometry.** $e^{-x}$ ranges over the whole upper half-space height. Every finite line segment minimizes in the unit slice; on absolutely continuous future timelike competitors $\eta-x$ strictly increases. Complete slices and the unit conformal speed bound give interior endpoints and compact diamonds. A larger Minkowski wedge extends the conformal image only. On the controlled orbits the radius floor gives both infinite affine ends, and conservation of the norm of $a^2dZ/d\lambda$ in the spatial metric bounds both velocities on finite affine intervals, including spacelike turns. Compactness and ODE continuation give all-geodesic completeness; **then** apply [9]. Regular time cuts preserve segment achronality, not completeness or inextendibility. There is no extra hemisphere, lens or quotient in (3). For $Y=\dot H+a^{-2}$, $G(k,k)=-2Y/a^2$ with $d\lambda=a\,dt$. Bounded $Y$ and integrable $1/a$ give absolute convergence. Integrating $(H/a)^{\cdot}=(\dot H-H^2)/a$ gives (4) with **independent** vanishing boundary terms. Isotropy, spatially constant pressure and geodesic comoving flow, not homogeneity alone, justify the spatial conservation check.

**Theorem 3.** The boundary $Z_a=0$ is a polynomial flow, not a metric. Its simple amplitude root and $v_a^2=8r/3$ at $w_a^2=1$ support finite-window recrossing but do not prove trapping. In the centered quartic both extreme roots translate with derivative $1/D_0$; differentiating the regularized integral gives numerator $b_0-\ell_0^2\sin^2\vartheta$. Reflection and integration of the stated total derivative give $2(2E_e-K_e)/\sqrt{b_0+\ell_0^2}$. The first three positive terms of the series exceed one already at $.93$, below $t_e$, so the tilt derivative is negative. The weighted section variable bounds $\sum i_nx_n$ **including the exit step**. The bias-square estimate and radius bound then forbid exit. Strict positive bias after one return in both orientations gives the relative neighborhood; geometric decay makes the summed error in the symmetric bias-square law $O(x_0^{3/2})$.

The duration and log-gain errors are summable, with bounded variation within a return. Thus $a\asymp e^{-\nu_{\rm ret}\eta}$ outward with $0<\nu_{\rm ret}<1$, remaining cosmic and affine clocks comparable to $a,a^2$. The optical factor $ae^\eta$ diverges even between sections. The curvature bracket in §6.10 stays uniformly positive by compactness of the oval, enough only for $C^2$. For $C^0$, a broken timelike path to the exterior gives a timelike exit on some piece; an interior-time escape contradicts spatial completeness. [24] requires a half-line. Reversing Proposition 2.1 puts the whole open side above the graph before the chosen Cauchy slice and the graph outside. Gluing just that side of the **whole** chart to the prolongation away from the exit preserves Hausdorffness: a double limit would already identify the graph point with an interior point in the original extension. The auxiliary product meets Theorem 1.6; the timelike entrance contradicts it. Both ends are covered. Crossing neighborhoods contribute opposite masses $\gtrsim1/x_n$ per return; selecting the number of completed returns **before** shrinking the gain bound makes their bulk dominate every terminal boundary term. Running divergence to $-\infty$ is neither signed Lebesgue integrability nor a complete-line example.

## 3. Trace, units, coefficients and energy ledger

At fixed constant the nonzero end Euler density and central box term distinguish the coefficients on the quartic solution. For a variable constant, early $R-R_b$ and Euler increments have opposite signs, late both positive, giving three independent rows at finite times, stable under small displacements. This sign shortcut fails at some simple minima. For a second trace triple, $D$ varies, constant $A$ is impossible and $D(A-D)=\kappa A+\kappa_0$. With $y_c=D-\kappa$, $k_c=\kappa^2+\kappa_0$, differentiation gives $(y_c^2-k_c)/U^2$ constant nonzero without dividing at zero. On a varying interval the coefficient of $U$ in $A''+3hA'$ is $12k_c(y_c^2-k_c)^2/y_c^5$. If $k_c\ne0$, rationality of $U$ contradicts simple complex zeros of its square. Thus $D+E=\kappa$; the two nonconstant coefficients of $L$ on the resulting cosh profile give exactly (22). Conversely the constraint implies evolution off the waist, hence there by continuity. Its offset $U_c-p=1/K_r$ is not the optimizer's $1/(2K_r)$.

For alternatives I obtain $\bar\alpha=z+r-1$, $\bar d=\kappa-z\kappa^2$, radiation proportional to $-(1-r)(z+r)E^2$, and $\mathcal Q=(1-2r-3z)/K_r$ using the fifth/third sech moment ratio $3/4$. Only $z=-r$ removes radiation. For $z>0$ the smaller endpoint bound in (26) peaks at $3K_r/(5+r)$; simultaneous positive floor and positive ratio give exactly (28). At zero both central values equal $(3r-1)/K_r$; (26) still works. At negative sign the central null value is smaller. For $r=1/2,z=-1/20$ I find $(\bar d,\widetilde f(0),\widetilde F_{\rm eff}(0),\mathcal Q)=(21/20,4/15,1/10,1/10)$. More generally the negative branch has $(1-3r)(1-r)/(5-3r)<z<\min(0,(1-2r)/3)$ for $1/3<r<2/3$. With both tests passing and common floor $m$, $1-3m-4\mathcal Q$ equals $6z/K_r$ for $z\ge0$, $-3z/(1-r)$ otherwise. Both leave $z+r=K_r(1-\mathcal Q)/3>0$. No signed rescue of residual NEC.

**Dictionary.** Use $-+++$, $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$; multiply physical stress by $8\pi G_N$. The two squared lengths are

$$
 (\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+6n_D+\chi_{\rm vec}n_v,N_E)+(-96\pi G_N\zeta,0),\quad N_E=n_s+11n_D+62n_v.
$$

Real conformal scalars, Dirac (half per Weyl/Majorana), Maxwell; vector box weight $-18$ point splitting/zeta, $+12$ dimensional. Inverse-metric variation of the full Lorentzian $+\zeta\int\sqrt{-g}R^2$ gives $-\zeta H^{(1)}$ before multiplying by $-2$, a physical trace shift $-12\zeta\Box R$; halve for a half-action, $\zeta_E=-\zeta$ after the two continuation factors. The gravity-side square coefficient is $-\alpha/6>0$ originally. No nonempty such list gives negative Euler sign. Matching **magnitude only** gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$, $\ell_P^2(|R_b|,\Lambda)=(2160\pi rU_b,1080\pi rd)/N_E$, hence $.0297$ Planck lengths and curvature about $6786$ in Planck units for $N_E=r=d=1$. At fixed $\Lambda$ the first-order reduced vacuum equation has $H^2=a^{-2}+\Lambda/3+\beta(\Lambda/3)^2>0$ perturbatively. It loses the bounce.

On positive matches $\omega\le1/2$, i.e. unshifted $n_s+n_D\le98n_v$ or $38n_v$. The Planck values of $H_\infty^2,\widetilde\Lambda$ are $180\pi/[N_E(1-\omega)]$, $270\pi(1-2\omega)/[N_E(1-\omega)^2]$. A single $-18$ vector costs $9\pi/4$ in the first. The cost in (25) rises strictly between $16/3$ and $12(1-\omega)$. Given the two stated radiation coefficients, the mixture $(6n_s+51n_D)/(n_s+11n_D)$ exceeds $16/3$ iff $2n_s>23n_D$, never reaches the strict $480/49$ threshold of (28). At zero box, six gives $r=3-2\sqrt2$ only with added $3/(4\widetilde\beta)$ constant. With a finite square it fixes $\omega=(6r-r^2-1)/(8r)$ and $\zeta=n_s(1-\omega)/(34560\pi^2)$. This algebra does not verify the inaccessible spinor original.

**Simultaneous tests.** In the comoving frame the sectional maximum is $\max(|D|,|D+E|)/\sigma^2$. At any turn $A=p-U$, $A'=q$, $A''=-F_{\rm eff}E$. If $6m_r|A|\le1$, then $m_rU>1/2$, $m_r E>5/6$ and $-F_{\rm eff}\ge rU=1+2A+(A^2+d)/U>2/3$. Thus $m_r|A''|>5/9>|A|$, even at zero. Independently the undivided first-rate inequality propagates zeros globally by Grönwall. The following costs are analytical; a turn value only bounds an orbit minimum from above.

| Witness | Scalar amplitude and second-rate cost in active units | Coefficient control |
|:--|:--|:--|
| Quartic | $6m_rU_b>3$, $m_r(1+2d/U_b)$; variation time $\sigma/\sqrt{1+2d/U_b}$ | attained minima between respective central $1-2U_b,1-2K_rU_b$ and those minus $2\sup\lvert p\rvert$ |
| Displaced, simple, multiple, adverse skew | $6m_r\lvert p-U\rvert$, $m_r\lvert F_{\rm eff}E/(p-U)\rvert$ when defined; first numerator $q$, unbounded in the skew limit | (18) lower estimates with $\sup U$ on controlled intervals; skew strip limits $1+2(p_T-\theta_1-U_T)$ and that minus $2rU_T$, not global |
| Optimizer; mixed limiting sequence | $3m_r/K_r,2m_r(1+4K_rd+rp_T)$; $24/11,54/11$ in limit | turn pairs $(r/K_r,-2rp_T)$; $(1-U,1-5U)$, not necessarily minima |
| Small-radius many turns | $6m_rU_T(y_T-1)$, $m_r(-F_{\rm eff})(1+y_T)/(y_T-1)$ both diverge at initial symmetric minima | neither coefficient bounded below on trapped orbits |
| Original (22) | $6/K_r,8\kappa^2$ centrally | minima $((r-1)/K_r,-2\kappa)$ |
| Alternative (22), including scalar split | $6\bar m/K_r$ centrally, $12\bar m\kappa\ge3$ in tail, central second $8\bar m\kappa^2>1$; signed example $33/5,22/5$ for latter two | (26) or signed test; $r=1/3,z=1/12$ gives common $1/8$, $\mathcal Q=1/16$, but $\min f_g=0$, assigned ratio $3/4$ |
| Einstein plus negative radiation | constant $R=4\Lambda$, no nonzero active correction scale | both one; residual NEC fails |

Symmetric first rates vanish at the center. For (22) the separate global $Y$ ratios are $4\sqrt{\bar m\kappa}/(3\sqrt3),2\bar m\kappa$ from the extrema of $Z_c',Z_c''$ (original: replace $\bar m$ by one). In contrast §6.3's $1.737,(1.132,3.487),-3$ at ratio one and $-15.190$ at 100 are **reported samples**, not my bounds. A strict local minimum of $E$ centrally cannot supply the global denominator. None of the increments changes this metric test.

**Pointwise signs.** “No” means fails somewhere on the indicated product or strip. For isotropic tensors test $\rho+P$, also $\rho$, then $\rho\ge|P|$, and for SEC both null sum and $\rho+3P$.

| Tensor | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Positive constant, including original residual | saturated | yes | yes | no |
| Zero constant, zero correction or invariant zero-load difference | saturated | yes | yes | yes |
| Total $G$; original $T^Q$; either original correction; either bare tensor | no | no | no | no |
| Einstein radiation or residual; alternative negative radiation or residual; whole-load stress difference | no | no | no | no |
| Alternative local, with or without radiation; nonzero signed third correction | no | no | no | no |
| Alternative first for $\bar\alpha<0$, or $\bar\alpha>0,r>1/3$ | no | no | no | no |
| Alternative first for $\bar\alpha>0,r\le1/3$; scalar $Q_s$ | yes | yes | yes | no |
| $Q_s+$ radiation; finite square as source; residual against that assignment; isolated $W_\varphi G$ | no | no | no | no |
| Uncalibrated absolute state, reference or individual mixture stress | unknown | unknown | unknown | unknown |

Original failures include displaced, finite recrossing, trapped and specified skew strips: the first term's scaled null sum $-2(1+2rD)E$ is negative between increasing positive $D$ levels, or on the skew strip by the change in $E$ (at equality use $D'>0$ just after the turn). Others fail at a minimum. Alternatives here cover positive sign, zero and the negative countertest, not all signed loads. The residual sum is $-4(1-r)(z+r)E^2$; the local difference fails late. The third has $-4zDE$; the first has null and strong sums $4\bar\alpha E(\kappa-rE),-6\bar\alpha rE^2$, density $3\bar\alpha E(2\kappa-rE)$. For $Q_s$ the null sum is $4z(1-r)E^2$, after radiation $-4r(1-r)E^2$. The isolated positive multiple $W_\varphi G$ is not separately assumed conserved. Absolute calibration is not implied by an increment.

## 4. Covariance, sharpness and finite smearing

The conformal equation and both slots of the constant spatial diagonal give $L_\chi=-2C_{\rm rad}/(8\pi G_N)>0$, $V_\chi''=4T_\chi+2L_\chi$, $(V_\chi')^2\le4V_\chi T_\chi$ and $V_\chi''-4V_\chi=-4J_\chi-2L_\chi$ in conformal time. The improvement cancels the expansion terms; it does **not** remove the spatial Laplacian before taking the expectation. $|V_\chi'|\le2V_\chi$ bounds the variance on the finite slab. Since $P_\chi''-4P_\chi\ge2/u-2u>0$, $g_\chi/Z_c=P_\chi-bV_\chi/L_\chi$ has positive second derivative wherever nonnegative. It starts negative and ends positive in both directions; a horizontal first contact would be a strict local minimum, impossible. Exactly two simple crossings, with no reflection assumption.

For the odd $j=C_\eta\sinh\xi$, $j'''(0)=V_\chi-J_\chi$. The even primitive removes the apparent cusp in the sphere-pair integral. Differentiating in both radii once adds $j'(0)$; twice subtracts $j'''(0)$. Thus $N_\chi''=4\|Y_\chi''\|^2+2c_\chi$ with $c_\chi=T_\chi+L_\chi$, initially positive $N_\chi$ with zero slope. For this radial norm, or outward time variance from a minimum with constant $L_\chi$ replacing $c_\chi$, the derivative of $(N'^2+4cN)/N^2$ is $2N'(NN''-N'^2-2cN)/N^3\ge0$ by the derivative minor. Separation yields the stated cosh square and hence $C_\eta\ge V_\chi\Phi_\mu$ for $\mu^2=c_\chi/V_\chi$. Hyperbolic volume cancels the squared denominator, leaving divergent mass. Exponential decay requires $0<\mu\le w$; a fixed positive proper-distance rate cannot hold as $a\to\infty$.

For the positive product the boundary pairing transforms with weight $1+v-2+1-v=0$ at each point. The singularity order $2(1-v)<2$ allows domination on the sphere; on negative dot products a constant majorant suffices. The rest-frame integral gives $\Phi_v$, separately constant at one. The radial eigenvalue $v^2-1$ fixes the load. In (28), convexity gives the upper comparison coefficient $bw^2/(4w^2/K_r+b)<2/7$ while integrating $\sqrt u\sec^2(\sqrt u\eta)$ from zero gives squared factor at least $108/343$. Thus the best minimum is $3-4/K_r-b/w^2$. Mere vanishing at infinity loses attainment at $w=1$; a positive zero-load exponential mode destroys any uniform lower bound. At $r=1/3,z=7/6,w=1$, the even average satisfies $V_{\chi,\rm even}/L_\chi\ge1+\eta^2$, forcing the worse coefficient at $\pm\eta$ below $-27/8-3\eta^2/16+O(\eta^4)$ in the sense of the displayed upper bound. One fixed small radius defeats even the central supremum. The subtraction $3A/(2\kappa)$ cancels in differences, not in an uncompensated absolute split.

**R13v9P2, P3, E3.** For a fixed full real smooth positive matrix addition, local Sobolev bounds of every order and countably many compact tests justify a smooth Gaussian solution. In the common Gram space each integrated symmetrized derivative product has trace norm bounded by an integral of products of derivative norms on compact support. The sum is self-adjoint trace class; with eigenvalues $\lambda_i^\chi$, the change is $M_\chi=\sum\lambda_i^\chi$, $Q_2=2\sum(\lambda_i^\chi)^2>0$ if the change is nonzero. Conditioning leaves a linear reference observable uncorrelated with the quadratic by vanishing odd moments, giving $Q_1\ge0$ for this displacement. With random scale of mean one, total variance adds $(Q_2+M_\chi^2)\operatorname{Var}(\text{scale})$. The two-level mixture realizes every nonnegative excess. It preserves the entire two-point function, **not** Gaussianity or stress clustering: even clustering components leave $M_\chi^2\operatorname{Var}(\text{scale})$ for separated congruent samples with shared label. No minimum over all states follows.

For one scalar put $\chi=\cosh(v\eta)\psi$. Project on $\psi(o)$ before smearing; retain $-\Delta(\chi^2)/6$. The coefficient of $\psi(o)^2$ is

$$-v^2\Phi_v^2/2+\cosh^2(v\eta)[(\partial_\xi\Phi_v)^2-(1-v^2)\Phi_v^2]/6.$$

Since $\coth\xi-v\coth(v\xi)$ increases from zero to $1-v$, the bracket is nonpositive. Nonnegative unit mass and radius $\xi_*$ give $Q_2/M_\chi^2\ge2\Phi_v(\xi_*)^4$ by conditional variance. At $r=1/3,z=1/12$, $U_c=3/2$, $\sigma^2/\ell_P^2=n_s/(30\pi)$ for the scalar match; $a(0)/\ell_P=\sqrt{n_s/(45\pi)}$. With $v=1/2$ the bound at $.2$ is $2\operatorname{sech}^4(.1)$, support radius $\le a(0)\sec(1/(20\sqrt2))/5$, duration $\le$ half this bound. Equal independent shares divide the smooth variance by $n$, not $n^2$. The point limit is only for the smooth coefficient. Actual reference noise, admissibility and response remain open.

## 5. Separate candidate tests — not v10 or Lean results

**R13v10E1 / A15.17ak — supported.** Fixed summed diagonal product, $0<v<1$, identical smearing of the sum of the free stresses. Positivity makes each species' defect from $\chi(\eta,x)=\cosh(v\eta)\chi(0,x)$ have zero norm: the sum of squared defects is zero. Likewise for $(\Delta+1-v^2)\chi(0,x)$ by differentiating both slots. Cauchy–Schwarz kills cross pairings with either defect. Under **joint** spatial invariance every entry at time zero is radial; multiplying by $\sinh\xi$ reduces its eigen-equation to $j''=v^2j$ with $j(0)=0$. Hence the species factor is a constant symmetric $P_s\succeq0$, $\operatorname{tr}P_s=1$. Conversely tensor products realize every such factor. Orthogonal diagonalization preserves the summed quadratic observable; independent normal components give $Q_2=\operatorname{tr}(P_s^2)Q_{2,1}$ where the second factor denotes one occupied scalar. The extrema $1/n,1$ of the trace factor are attained, even with equal diagonals by the constant rank-one projector for the upper end. A reference contraction proportional to the species identity fixes $Q_1$ by the trace, not otherwise.

**R13v10E2 / A15.17al — supported.** Now only the individual diagonal kernels are fixed to equal shares. At the center the spatial eigen-equation and the improvement give

$$ B=\frac{\sum_{j=1}^3\|Y_j\|^2-(1+2v^2)\|X\|^2}{6},\qquad \mathbb EB=-L_\chi/2.$$

The form on independent standard normals is nonnegative on the kernel of the map to $X$, so at most $n$ eigenvalues are negative. Their magnitudes sum to at least $L_\chi/2$; twice the sum of squares gives relative variance at least $2/n$. For four fields the three quaternion matrices are signed permutations with zero diagonal and mutually orthogonal rows at each fixed species. Thus each field really has the required joint value–gradient law; the cross value–gradient entries break full isotropy. Regression on the four jets has invertible covariance for $0<v<1$. Subtract the projections, keep independent residual fields independent of all replacement jets, and rebuild with the same coefficient functions. The new Gaussian fields have the entire original marginal kernels; those coefficient functions are derivatives in the other slot of smooth eigenkernels. Multiplying by the time factor gives global bisolutions. Then $B=-v^2\|X\|^2/2$. At $v=1/2$ I obtain $1/2$ versus independent $13/6$. Smooth two-point derivatives give continuous classical quadratic covariances; averaging over shrinking unit masses preserves the strict improvement at sufficiently small **nonzero** resolution. With identical independent references the linear coefficient cancels in the difference there. This does not pass to a point limit of either full noise.

**R13v10M2 — additional analytical check: no divisibility condition is needed; small counts are different.** This is my own extension of the concentration test only, not a correction to the stated sufficient example. With equal fixed diagonal products and unrestricted Gaussian cross kernels put $a_J=(1-v^2)/3$, $b_J=1+2v^2$, $k_J=\min(n,4)$. I obtain the sharp point ratio for the smooth term

$$
 \min\frac{\operatorname{Var}B}{(\mathbb EB)^2}
 =\frac{2\{[b_J-(k_J-1)a_J]^2+(4-k_J)a_J^2\}}{n(b_J-3a_J)^2}.
$$

To see the missing restriction for $n<4$, normalize the four Gram rows for each species to unit length. They are orthonormal within each species. Up to $L_\chi/(6nv^2)$ the quadratic operator is $a_J$ times the sum of the three-gradient projections minus $b_J$ times the sum of the value projections. Compress to the span of the values, dimension $m_J\le n$. Each gradient projection contributes trace at most $m_J-1$ there because its own value row is orthogonal. For $n<4$ the trace is therefore at most $-n[b_J-(n-1)a_J]<0$, so this block costs at least $n[b_J-(n-1)a_J]^2$ in squared Hilbert–Schmidt norm. In the perpendicular block each gradient subspace has at least $4-m_J$ dimensions entirely in the complement. Its compressed projection has that many eigenvalues one, and pairwise traces of products of positive compressions are nonnegative. This costs at least $n(4-n)a_J^2$ more; off-block squares cannot help. For $n\ge4$ use the inertia bound above. To attain both bounds choose orthonormal value rows. For species $i$ use the next $k_J-1$ cyclically distinct value rows as gradient rows; fill the remaining $4-k_J$ slots by fresh mutually orthogonal directions outside the value span. Every value direction is reused exactly $k_J-1$ times. Regression as above realizes these rows. Thus all $n\ge4$ attain $2/n$, while $n=2,3$ at $v=1/2$ give $3,34/27$. This argument assumes Gaussianity and the stated equal diagonals, **not** joint invariance, and is not a finite-radius optimum. Independently review before any transfer.

**R13v9E1 / A15.17v–w.** For two positive outward deadlines $x_-,x_+$ inside the slab write $A_\pm=\sqrt{P_\chi(x_\pm)/b}$, requiring positive radicands. Minimize the unsymmetrized variance on that interval and take $v^2=L_\chi/V_{\chi,\min}$. Even at an endpoint the initial outward derivative is nonnegative. The monotone time comparison in §4 yields the shifted cosh lower bound. Feasibility is exactly a nonempty interval $[\max(1/A_-,1/A_+),w]$ on which the maximum of $\sum_\pm\operatorname{arcosh}(vA_\pm)-v(x_-+x_+)$ is nonnegative. Split the length within these two allowances for sufficiency. At zero maximum strict concavity or a singleton fixes $v$ and both distances bind; equality forces the comparison on every nonempty segment, hence zero initial slope and saturation of the derivative minor. Gram-vector separation, radial regularity and Cauchy uniqueness fix the summed product, not each species. A singleton alone need not mean both bind.

**R13v9E2, E4 / A15.17z–ac, ah–aj.** Reflection averaging cannot worsen the minimum; the time comparison replaces the even increment by the centered product with no larger variance. Thus minimize over $0<v\le w$ the maximum of $\cos^2(\sqrt u x)[4/K_r+b\cosh^2(vx)/v^2]$ on the closed half slab. The far edge is never active. At an active point of an interpolated frequency the variable term is strictly log convex, proving strict convexity of the maximum and uniqueness; divergence at zero gives existence. Positive-radius equality fixes both components in the reflected Gram direct sum; a sole active center has negative partial slope and requires the cap. At central saturation $T_\chi=0$, and any strict gain of the radial monotone quantity would increase its growth exponent beyond the cap. This proves summed, not state, rigidity.

For the 06:00 rule put $t_f=v/\sqrt u$, $z_f=\sqrt u x$, $y_f=t_fz_f$ and $A_f=4u/(K_rb)$. Comparing with the center gives exactly its threshold $C(t_f)$; for $t_f^2\le2$, comparing speeds at equal height gives $C=1-1/t_f^2$. Otherwise $\sin(2z_f)/2-\tanh(t_fz_f)/t_f$ has a single positive zero: on the first half the log derivative of $\cos(2z_f)\cosh^2(t_fz_f)$ divided by $2z_f$ strictly decreases, and on the second half the difference decreases. The tied radius increases with frequency. Independently differentiating the loss gives the stated $G_{t_f}(y_f)-A_ft_f^2$ sign. With $q_f=2z_f$, $p_f=\tan(q_f/2)$ the derivative comparison for $G$ reduces to the log derivative divided by $2q_f$ equal to $t_f\tanh(t_f q_f)/q_f-4p_f/[q_f(1-9p_f^4)]$ before $\pi/3$; the first term decreases and the subtracted term increases, with negative derivative of the underlying difference thereafter. Thus at most one positive **maximum**, not one stationary point. At a tie the positive maximum is on the decreasing branch. The partial frequency slope changes sign at $y_f\tanh y_f=1$. Before this radius is reached by the tie, the stationary active maximum at that radius lies beyond the prospective tie and gives the $J_0^{-1}$ branch (strict monotonicity from $z_f\cot z_f$ decreasing). Afterwards the two tied slopes bracket zero, giving $C^{-1}$. Clip to the cap by convexity. Direct numerical checks below are samples, not proof of the branch count. Do not import this larger optimization into (28).

## 6. Primary-source checks and gaps

These are equation-level comparisons, not evidence of priority. Numbers refer to the paper unless added here.

* [1] [v2 p. 2](https://arxiv.org/pdf/2510.13971v2#page=2), [published p. 083530-2](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2), theorem, n. 1, (6): nonstatic flat/open, bounded invariants, null completeness, open negative bulk. [2] [pp. 4–6 (2.1)–(2.6), Thm 1 (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=4): positive $C^2$ radius on the real axis, complete slices and both affine ends, independent-end liminf, not a prescribed source or absolute convergence. [8] [Condition 1 pp. 2–3](https://arxiv.org/pdf/0705.3193v2#page=2) requires semiclassical self-consistency in its physical regime.
* [9] [Theorem 1 p. 1](https://arxiv.org/pdf/1704.00353v4#page=1): time oriented, at least $C^2$, timelike complete and globally hyperbolic. [24] [§1.1 pp. 2–3 (1.1), Definitions 1.2–1.4, Thm 1.6](https://arxiv.org/pdf/2312.07443v2#page=2), [Prop. 2.1 p. 6 (2.2)–(2.3)](https://arxiv.org/pdf/2312.07443v2#page=6): simply connected complete negative slices, dimension at least two, vanishing scale at zero, no horizon, divergent exponential product. The inclusions suffice; boundary equality on the entire chart is unnecessary.
* [5] [pp. 6, 9, 12, 14–16 (2.1), (2.13a,b), (2.14e), §III, (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9): same expanded first, opposite third with density $+3X^2$, vector 12, closed de Sitter. [10] [v1 pp. 7, 12–16, 18 (2.3)–(2.5), (3.3)–(3.14), (3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7): same expanded comparison despite opposite inverse-variation prefactor; $\hbar\alpha_3=-\beta$ on the left. Explicit division by speed after (3.8); inverse-sixth minus in (3.12) becomes plus in (3.14). Journal unchecked. [15] [p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) contrasts perturbative selection with unrestricted dynamics. [16] [pp. 2–3 (6)–(9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=3) assumes positive metric derivative, opposite flat scalar sign and no Euler term.
* [6] [pp. 2, 4, 7 (1)–(2), (7), (23)](https://arxiv.org/pdf/1301.5002v3#page=7): flat subtraction, type D removed, raised bracket twice $H^{(3)}$, $\beta=G_Na_4/\pi$. [7] [pp. 3–4 (1.1), p. 10 after (3.24), (5.9), (5.11), (5.13), pp. 36–37 (C.31)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=37): $c_4=\pi^4C_T/40>0$ and $1/3\le a_4/c_4\le31/18$ under unitarity, parity and stress uniqueness. Higher spins require the separate free-structure argument with finite central charge and clustering. [14] [pp. 6–8 n. 2, (2.3)–(2.16), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): Euclidean counts, schemes and $+12\zeta_E$, closed continuation. Expanding (2.15) needs $3b'/b$, not the reciprocal in (2.14).
* [20] [§4 pp. 7–9 (21)–(26), also (1), (4)–(5), (15)–(16)](https://arxiv.org/pdf/2205.01619v3#page=9): $+---$, three space dimensions, negative radiation and positive constant; their signed coefficient is minus the positive magnitude here. Substituting the cosh of twice scaled time for the squared radius solves the open Einstein comparison. Use the specific p. 9 case, not the general p. 10 sentence. [18] [pp. 11–12,14 (65),(74),(83)–(84)](https://arxiv.org/pdf/2110.06662v2#page=12) and [19] [pp. 2–4 (1)–(4),(6)–(8)](https://arxiv.org/pdf/1406.3360v2#page=4): hyperbolic minus Bunch–Davies, Milne limit and infinite inverse-temperature limit respectively yield $-1/(480\pi^2a^4)$ per real conformal scalar; Minkowski at inverse temperature $2\pi$ is different. No absolute bounce reference follows.
* [22] [v1 pp. 5–8](https://arxiv.org/pdf/2502.02281v1#page=7) and [v2 pp. 7–10](https://arxiv.org/pdf/2502.02281v2#page=9), (8)–(9),(13)–(21): unit lapse, $+---$, open, mass and gauge forcing off. $\alpha=8\pi G_Nc_{\rm an}$, $\beta=-16\pi G_Nb_{\rm an}$. Multiply out (16) before taking $c_{\rm an}=0$ (18 scalars and one vector, Euler count 80). The Euler terms give $-24b_{\rm an}X(\dot H+H^2)$. Completing (20) adds $3(2b_{\rm an}-c_{\rm an})/a^4$, so zero extra radiation needs $\rho_{r0}=12(c_{\rm an}-2b_{\rm an})$. Direct $\partial_t+4H$ gives **minus** $HT_j$ for the gravity sectors, unlike (18); the cross term gives $-12(2b_{\rm an}+c_{\rm an})H(\dot H+H^2)/a^2$. Volume fails as clock at a turn. [23] [v2 p. 7](https://arxiv.org/pdf/2012.10554v2#page=7) and [journal pp. 5–6](https://inspirehep.net/files/26a6c50eda60a68ddd4797b3d57fda63#page=5) (17)–(25) instead use $\rho-3P$, consistent plus in (22); (24) starts with twice the curvature term in the Euler bracket but ends with $b_{\rm an}+c_{\rm an}$ rather than $2b_{\rm an}+c_{\rm an}$. This is not a radiation offset.
* [21] [pp. 3–5 n. 2, (5)–(9), after (14)](https://arxiv.org/pdf/0708.2450v2#page=4): smooth differences, positive timelike norm and minus Einstein tensor in the improvement there versus plus here. [25] [§II (2)–(3) p. 3](https://arxiv.org/pdf/1901.11181v2#page=3): same hyperbolic factor, different time dynamics. [26] [§3.3 p. 14 (9)](https://arxiv.org/pdf/0806.0803v2#page=14): curvature ambiguity before imposing conformal covariance. Additional [27] [Malyarenko pp. 10–11 (9)](https://arxiv.org/pdf/1304.5645v1#page=10): supplementary $iv$ and trivial $i$ in the positive spherical measure, not just principal modes. [28] [Phillips–Hu pp. 9–10 (3.12)–(3.17)](https://arxiv.org/pdf/gr-qc/0010019v2#page=9): centered anticommutator is eight times their noise kernel, hence identical-test variance four times its smearing. Wick pairing in the components, not the mixture.
* **Unchecked / hold.** [3] [JETP original](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2) and www and HTTP variants timed out; neither (8)'s apparent spinor factor nor the transcription of (12),(15),(18) is independently verified here. [17] [erratum lower notice p. 2695](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) corrects the lower integration limit and finite **probability** claim, not this ODE threshold. APS full-text requests returned 401 for [17 original](https://doi.org/10.1103/PhysRevD.28.271), [4](https://doi.org/10.1103/PhysRevD.29.615), [12](https://doi.org/10.1103/PhysRevD.20.1757), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [10 journal](https://doi.org/10.1103/PhysRevD.47.1339); [11](https://www.sciencedirect.com/science/article/pii/037026938090670X), [13](https://academic.oup.com/ptp/article-pdf/75/4/845/5259103/75-4-845.pdf) 403, [22 chapter](https://doi.org/10.1007/978-3-032-15703-4_6) HTML not chapter equations. No conclusions from abstracts.

## 7. Formal audit and request dispositions

I used only read-only project status for `anec-m2gh-u3-all` and anonymous public records. I reconstructed the numbered pages by removing line prefixes and restoring final LF. [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all/Challenge.lean) 285 lines `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`, [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all/src/Main.lean) 3,185 lines `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422` match both public and live source hashes; lock intact. First 272 lines identical. Challenge is a specification, not the proof.

* Challenge 18–64 match derivatives, curvature, contractions and (1); descriptive comments do not establish an action sign or state. Lines 103–134 require a real affine line with nowhere-zero null tangent, absolutely continuous timelike competitors and total integral. Lines 158–191 give smooth Lorentz signature and negative inverse time entry, conservation, every component and explicit integrability. Lines 199–237,245–271 put the positive factor on the domain, require both bounded-time causal endpoint properties and test the conserved **residual** on null/causal vectors. Vacuum retains WEC and asks for **some** nonnegative constant. No extra flat ansatz.
* Main 746–747,1805–1815,1938–1973,2035–2044,2744ff,2863–2867,2961–2977,2984ff,3060–3069,3090–3104 give the metric, actual integrability/negativity, tuned dynamics and estimates, global smooth solution and residual lift with $3r/\sigma^2$, sufficient floor $\sigma e^{-c}$. Challenge 279–282 and Main 3162–3183 agree on three separately universally quantified **negations** in vacuum, weak, null order by inclusion. Neither all lines nor freely prescribed constant, (4)'s equality, parity/Taylor, all-geodesic or extension claims, sharpness, trapping, Appendix A or a field state is exported.
* All nine [pinned public files](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) accessible; seven input hashes agree with both `SHA256SUMS` and [receipt map](../proofs/anec-m2gh-u3-all/receipts.json) `436431f32af8`. Status also matches Statements (imports Mathlib), Lake and toolchain; it does not expose comparator or manifest, checked publicly. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) `93672605fa63` targets only `MasterConjecture.m2gh_open_neg_all`, nanoda on, `Classical.choice`, `Quot.sound`, `propext`. Both implicit options off. [Manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) `01d5da5b76a3` resolves Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matching Lake and reported export HEAD despite `inputRev` tag `v4.35.0`. [Upstream graph](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) matches all eight names, URLs and full pins: plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607. Both toolchains Lean 4.35.0.
* 12 Dec 2026 UTC: creation 04:21:22 → proved submission 181 at 04:22:32 → plain 141 finished 04:24:15 → paranoid 142 at 04:31:15. Both accepted exit zero, same bindings, nanoda and lean-default; 142 also leanchecker-paranoid, lean4lean, con-leche, con-ron. Tails include unused tactic warnings; the historical manifest warning is documented by the archive. [Public paper history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/open-vacuum-bounce.md), raw bytes independently hashed in order (commit:content): `09bb91e9:1e4a20e6` 05:42:53 → [both proof paths first public](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) 09:11:40 → `fdf8f323:2961811d` 19:14:16 → `eebfdfab:6b332b04` → `f278be8b:271442bb` → `99c279d4:5cce8daa` → `1ff1d006:cb5e0e4a` → `b4031ad3:d7e0f38b` → `2a9181dc:f373b894` → `789d0ada:a874912c` → local v10. The receipts are unsigned extracts. Historical package contents/cache, complete raw logs and pre-export edit sequence are internal-only, not replayable from this evidence. I did not run a proof or comparator.

### Ledger on the marker digest

Suffixes inherit R13 where indicated. “Met” means the identified concern only, not clearance of another draft or physical interpretation.

| IDs | Disposition |
|:--|:--|
| R13a; b; b.1; c; d; e | a met isotropy §5; b analytical parity and quartic jet §§4,7; b.1 analytical identity §§2,5; c published [1] checked; d partial archive above; e met analytical prescribed positive constant §6.1. |
| S04a/.1/.4/.5; b/.2; c/.3; d/.6, 029 | a met signs, costs, geometry and credit; b tuned versus prescribed distinguished; c relative displaced neighborhood only; d heading and old bar repaired. |
| R13M1/A04-M1, v3M4; P1/A04-P1; P2/A04-P2 | Met undivided joint test and zeros; fixed trace and reduction; minima versus samples, respectively. |
| v3M1; M2; M3; P3; P4 | Met integrable rate error; three turns; Euclidean shift; positive gravity square; full/half variation. |
| v4M1; M1a; M1b; M2; P6; v5P4 | Expanded sign, prefactor and conservation met; notation improved with v10M1 caveat; positive two-point normalization and higher-spin qualification met. |
| v4E1, P7, v5M1; v4E2; E3; E4; E5, v5M2; E6 | Met all-ratio symmetric attainment versus local ceiling; mixed infimum; nonuniform short sign test; trace exception; converse and flank zeros; radiation distinction. |
| v4L1, v5L1; v5P1; P2; P3; E1 | Scalar subtraction checked; [3] original and spinor factor open. Mixture and retuning algebra, Planck costs, coefficient gap and positive-sign window met conditional on stated inputs. |
| v5E2; E2a; v6E1; P3; v6L1; L1a | Decline importing A06d fixed-radius, fixed-load, first-correction and interpolation thresholds for another law. Negative residual load fails NEC. Einstein precedent checked [20], not a vacuum example. |
| v6P1; P2; v7M2; P3 | Increment versus absolute split met, actual response open; noise distinction met, actual fluctuations open; finite-slab control and two crossings met. A15.15–16 conditional only: no transport of absolute calibration without a common conserved prescription and matched reference. |
| v7M1; M3; M4; P1; P2; E1; E2 | Met adverse skew; strict open image; arbitrary truncations; curvature through returns; two infinite parts; actual two-ended trap; optical test and half-line localization. |
| v7P4; E3; v8M2 | Met density offset, cross-term and conservation comparison for specified preprints, proper clock and polynomial continuation. Chapter open. |
| v3P5/A04-P5, v6P4, v7M5, P5, v8M3; R23v2P4, v3E4, v3E15, v4E8, v5E11, v6E12, v7E15, v8E9 | Method and pin met in synthesis 970–988,1148: cosine, two slope cases and separate optimizer; finite and trapped not complete. Links now immutable **v8**, not adoption of v10. |
| v8M1; E3; M4; E1; M5; E2 | Signed boundary met and frontier supported §3. Keep finer signed return-clock remainders off paper; not needed for Theorem 3 and not certified here. Deadline comparison supported §5, no numerical timing threshold promoted. |
| v8P1; P2; P3; P4; E4; E5 | Spatial obstruction, fixed-window depth, difference subtraction, variance distinction and prescribed-decay optimizer met. Summed rigidity supported separately; cross-ratio extremization and quantitative stability not asserted here. |
| v9M1, P1; M2; P2; P3; E1; E2; E3; E4 | Abstract restriction and full-load class met; zero ordering and key fixed subject to v10M1; species and clustering caveat met; finite physical resolution and equal shares met; contact, outside counterexample/minimax, trace/displacement and branch rule checked separately §§4–5. |
| R13v10M1; M2; E1; E2 | Minor notation/abstract clarification open; extra sharp count formula requires independent review; joint-invariance and broken-cross-invariance candidates supported in their distinct scopes. No automatic manuscript or certificate transfer. |
| R1, S12b, S10.4; S12a, S10.5 | Partial: source, graph, status and runnable calculation provided, not independent clean replay. This report covers correctness only; require separate physical relevance on identical bytes. |
| R2, S10b/.6; R3, S10.1; R4; R5; R6 | Scales met; no joint witness in this vacuum class, general question open; lens and sphere cuts inapplicable, full hyperbolic domain and regular restrictions checked; residual ledger above. |
| R7, S10a/.2; R9, S10c/.3/.10; S10d/.7; S10e/.8 | Retain technical ODE companion under one FRW synthesis; cosmology, not propulsion, P05 separate, no reproducibility claim from receipts alone; diagnostics separate; notation caveat v10M1. |
| S11a/.1, S10.9; S11b/.1–4 | Historical originals open as in §6. Preprint, fixed-constant reduction and Jordan comparison checked; journal printing open. .2a–c unused second tensor, divergence and 1992 dictionary not imported; .2d–e no finite-lapse inference; .3–4 no flat or closed-state transfer. |
| R10–12, R14–19; S01–03, S05, S08 | Other drafts' requests not adjudicated by this report. |
| R8, S12c | **Hold for documented human specialist review in quantum field theory on curved spacetime before submission**, in addition to resolving source gaps and obtaining independent pinned replay. |

## 8. Original runnable checks and observed outputs

I ran the following independent JavaScript functions in isolated Bun evaluation. Reproduce each with `bun -` and the block on standard input. No imports, file accesses, manuscript code, proof jobs or dependencies. No symbolic test here is a Lean certificate.

**Metric to residual.** Set $\sigma=1$; evaluate at the spatial origin using fixed spatial coordinates scaled by the event radius $a_0$. The spatial metric is $(a/a_0)^2\operatorname{diag}(1,e^{2b_m x},e^{2b_m x})$, $b_m=1/a_0$ (`b` below), not a time-dependent coordinate change. Differentiate the connection including the inverse derivative, contract, then use homogeneity to differentiate the resulting trace with $U'=-2hU$. Compare every component and independently differentiate the unexpanded constraint using free $j_0$. Integer/dyadic arithmetic, no tolerance; enough nodes for separate degrees $(4,2,2,1,1,1)$ in $h,p,U,q,j_0,r$ after contraction.

```js
function metricAudit(){
 const I=[0,1,2,3],sum=fn=>I.reduce((s,u)=>s+fn(u),0),sg=i=>i?1:-1
 let jets=0, entries=0
 function zero(n){if(n!==0)throw Error('residual '+n)}
 for(const h of [-2,-1,0,1,2])for(const p of [-3,0,2])for(const b of [1,2,3]){
  const U=b*b,D=h*h-U,E=p+U,A=2*D+E
  const dg=(m,i,k)=>+(i==k&&i>0)*2*(m==0?h:m==1&&i>1?b:0)
  const dd=(m,n,i,k)=>dg(m,i,k)*dg(n,i,k)+2*p*+(m==0&&n==0&&i==k&&i>0)
  const connection=(i,j,k,op)=>sg(i)*(op(j,i,k)+op(k,i,j)-op(i,j,k))/2
  const G=(i,j,k)=>connection(i,j,k,dg)
  const dG=(m,i,j,k)=>connection(i,j,k,(n,x,y)=>dd(m,n,x,y))-sg(i)*dg(m,i,i)*G(i,j,k)
  const R=I.map(j=>I.map(k=>sum(i=>dG(i,i,j,k)-dG(k,i,j,i)+sum(l=>G(i,i,l)*G(l,j,k)-G(i,k,l)*G(l,j,i)))))
  const tr=M=>sum(i=>sg(i)*M[i][i]),mul=(i,k)=>sum(j=>R[i][j]*sg(j)*R[j][k])
  const scalar=tr(R),ric2=sum(i=>sg(i)*mul(i,i));zero(scalar-6*A)
  for(const q of [-2,1])for(const j of [0,3])for(const r of [1,5]){
   const da=q+4*h*p+2*h*U,dda=j+4*(h*q+p*p)+2*U*(p-2*h*h)
   const K=I.map(x=>I.map(y=>6*((x+y===0?dda:0)-G(0,x,y)*da)))
   const L=D+r*D*D+U*U+2*U*h*h+6*h*h*p+2*h*q-p*p
   const err=j+(1+2*r*D)*E+3*h*q+6*p*p+2*p*U-2*U*(h*h+U)
   zero(2*h*E*(1+2*r*D)+2*p*da+2*h*dda-da*E-A*(q-2*h*U)-2*h*err)
   for(const x of I)for(const y of I){
    const g=x===y?sg(x):0,z=R[x][y]
    const h1=2*K[x][y]-2*g*tr(K)+g*scalar**2/2-2*scalar*z
    const h36=6*mul(x,y)-4*scalar*z+g*(3*scalar**2/2-3*ric2)
    zero(6*z-3*g*scalar-h1-r*h36+18*g*L+(x?12*g*err:0));entries++
   }
   jets++
  }
 }
 console.log('jets, components',jets,entries)
}
metricAudit()
```

Observed:

```text
jets, components 360 5760
```

**Species attack.** At $v=1/2$ the four signed jet weights after dropping a common factor are $-6,1,1,1$. Collapse repeated independent normal indices **before** squaring weights. Rows: count, independent ratio, cyclic ratio, then the quaternion ratio. This tests finite-dimensional moments; the argument in §5 supplies the global extension.

```js
function noiseAudit(){
 // v=1/2: signed jet indices are 1-based; common factor drops in ratio.
 const ham=[[1,2,3,4],[-2,1,-4,3],[-3,4,1,-2],[-4,-3,2,1]]
 const gcd=(a,b)=>b?gcd(b,a%b):a
 function moments(rows){
  let weights=new Map()
  for(const row of rows){
   if(new Set(row.map(Math.abs)).size!==4)throw Error('changed marginal')
   row.forEach((s,j)=>{let i=Math.abs(s);weights.set(i,(weights.get(i)||0)+(j?1:-6))})
  }
  let m=0,q=0;for(const a of weights.values()){m+=a;q+=2*a*a}
  if(m!==-3*rows.length)throw Error('load')
  const d=gcd(q,m*m);return `${q/d}/${m*m/d}`
 }
 for(let n=1;n<=6;n++){
  const rows=(entry)=>Array.from({length:n},(_,i)=>[0,1,2,3].map(j=>entry(i,j)))
  const iid=rows((i,j)=>1+4*i+j),cyclic=rows((i,j)=>j<n?1+(i+j)%n:n+1+(4-n)*i+j-n)
  console.log(n,moments(iid),moments(cyclic))
 }
 console.log('quaternion',moments(ham.map((_,i)=>ham.map(row=>row[i]))))
}
noiseAudit()
```

Observed:

```text
1 26/3 26/3
2 13/3 3/1
3 26/9 34/27
4 13/6 1/2
5 26/15 2/5
6 13/9 1/3
quaternion 1/2
```

**Depth samples.** $w=1$. Search the frequency interval $[.1,1]$ directly, refining sampled spatial peaks without using either branch formula. Rows give frequency, center loss, sampled worst loss. Floating comparisons only; near a transition the spatial grid can miss a peak. No enclosure or statement about arbitrary parameters follows from these samples.

```js
function depthAudit(){
 const {sqrt,cos,cosh,PI}=Math
 function low(fn,l,h){for(let k=0;k<65;k++){let a=(2*l+h)/3,b=(l+2*h)/3;if(fn(a)<fn(b))h=b;else l=a}return (l+h)/2}
 for(let [r,z] of [[1/3,1/12],[.1,1],[.01,.66],[1/3,7/6]]){
  let a=sqrt((1+r)/(3-r)),b=8*(z+r)/((1+r)*(3-r)),d=4/(1+r),dx=PI/(2*a*128)
  function loss(v){
   let f=x=>cos(a*x)**2*(d+b*(cosh(v*x)/v)**2),best=f(0)
   for(let j=1;j<128;j++)if(f(j*dx)>=f((j-1)*dx)&&f(j*dx)>=f((j+1)*dx))best=Math.max(best,f(low(x=>-f(x),(j-1)*dx,(j+1)*dx)))
   return best
  }
  let v=low(loss,.1,1);console.log([v,d+b/v**2,loss(v)].map(x=>x.toFixed(6)).join(' '))
 }
}
depthAudit()
```

Observed:

```text
1.000000 3.937500 3.937500
0.970701 6.564028 6.935257
0.996305 5.748479 5.748479
1.000000 6.375000 6.442244
```
