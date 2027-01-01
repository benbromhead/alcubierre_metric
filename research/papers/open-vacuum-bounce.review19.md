# A04 / R13 · Independent physical-relevance review of v10

<!-- review: physics 22173563dcaff2b22e81ab99e8d6ce62cc3d3f30d2d33fde8211447b47d8d71e -->

## Abstract and agent verdict

**Retain the mathematical companion; hold external submission and physical promotion.** The complete open solution with both coefficients negative has $\Lambda|\alpha|=3r$, $|\alpha R_b|=6$, $|\alpha\ddot R_b/R_b|=1+2r$ and central coefficients $-1,-1-2r$. No vacuum turn passes the joint unit test. The positive-Euler comparison instead needs negative radiation; even in (28), $1/5<r<1/2$, it is not the certified law. The new covariance and finite-smearing arguments survive my checks. At the paper's example the one-occupied-species smooth variance alone exceeds **1.72 times the squared smeared Einstein density** in matching physical units. That is a noise warning, not a computation of metric response. I support the two separate species claims below and obtain a sharper concentration result when cross-species invariance is dropped. This is an agent review, not peer review. Require independent clean replay and documented human QFT-on-curved-spacetime specialist review before submission.

## 1. Target, evidence and notation

I hashed the [target](open-vacuum-bounce.md) (marker above) and compared the changed text against original [v9](https://github.com/benbromhead/alcubierre_metric/blob/789d0ada847509e72808d17879b536822416f6b7/research/papers/open-vacuum-bounce.md) a874912c093a57f217c9153157ebc306600facfc6759a0ac802397bea96664e3. [Report 16](open-vacuum-bounce.review16.md) 28870e100b544e53e63c21f939b5b1def9bacdfdef32c4ead6996413b06322da and [17](open-vacuum-bounce.review17.md) e54dfb3c833fe2fde37d1c985cecc2da2430313e26329deabb76ec367a868eb3 match their public v9 bytes. Other evidence, SHA-256 prefixes: [first report](open-vacuum-bounce.review.md) 6c0f8804cedf, [002](../../logs/002-six-draft-review.md) 4003a69e8c58, [003](../../logs/003-review-requests.md) f7b883ed0645, [029](../../logs/029-draft-and-request-reconciliation.md) a9dff10fb9e9, [calibration](../../logs/20261230T070002Z.md#L38-L40) d88f7d9969f5, [05:00 including closeout](../../logs/20270101T050003Z.md#bounce-review) 24fdb63c84d5, [06:00 branch and noise checks](../../logs/20270101T060003Z.md) 2901bfcddaae, [synthesis](frw-anec-classification.md#L973-L988) 68c3dd8a1174. The [20:00 candidates](../../logs/20270101T200003Z.md#correlations-between-species) mean **only the first 5,448 bytes**, SHA-256 c3e65acd76cbee8c80c563453da2d750e1593f3296f75b8151b01d413daacef2, not a manuscript appendix. Equations and references 1–26 follow v10; 27–31 are additional primary comparisons.

| Symbols | Meanings, in order |
|:--|:--|
| $G,G_N,\ell_P,T^Q,S_{\rm cl}$ | Einstein tensor, Newton constant, Planck length, prescribed local term, residual tensor $G-T^Q$ |
| $a,t,H,\eta,\lambda$ | Radius, cosmic time, $\dot a/a$, conformal time, affine clock $d\lambda=a\,dt$ |
| $\sigma,s,r,d,K_r,m_r$ | $\sqrt{-\alpha},t/\sigma,\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r)$ |
| $h,p,q,j_0,U$ | $\sigma H$, its first three $s$ derivatives respectively, $\sigma^2/a^2$ |
| $D,E,A,L,F$ | $h^2-U,p+U,2D+E$, constraint and evolution in (7) |
| $f,F_{\rm eff},\mathcal M$ | $1+2A,1+2A+2rD$, active squared length $\sigma^2m_r$ in the original law |
| $Z_a,w_a,v_a,I_a$ | $1/U,(\log a)_\eta,(w_a)_\eta$, bias (20) |
| $\kappa,U_c,N_c,Z_c,u_\chi$ | (22) end $h^2$, central $U$, their sum, squared sech, $\kappa/U_c$ |
| $z,\bar\alpha,\bar d,\bar m,\omega$ | $\widetilde\beta/\sigma^2,\widetilde\alpha/\sigma^2,\widetilde\Lambda\sigma^2/3,\max(\lvert\bar\alpha\rvert,\lvert z\rvert),\bar\alpha/z$ (ratio only for $z>0$) |
| $V_\chi,T_\chi,J_\chi,L_\chi$ | Summed added variances for $\chi=a\varphi$, its conformal derivative, traced gradient, and load $V_\chi-T_\chi-J_\chi$ |
| $b_\chi,g_\chi,P_\chi$ | $8(z+r)/[K_r(3-r)]$, gravity derivative minus Wick increment, $3\sec^2(\sqrt{u_\chi}\eta)-4/K_r$ |
| $\xi,\delta,w_\chi,v,\Phi_v$ | Unit hyperbolic separation, spatial decay exponent, cap $1-\delta$, product frequency, $\sinh(v\xi)/(v\sinh\xi)$ |
| $n,M_\chi,Q_0,Q_1,Q_2$ | Number of scalars in a fluctuation comparison, unit smeared mean change, reference, linear and quadratic variance coefficients |

**R13v10P1 — minor editorial correction.** The class, rescaling and (28) restriction at lines 9–11 are now clear. Say “with no decay requirement or prescribed exponential rate $0<\delta<1$ in unit-slice distance”: mere decay has no maximizer and a fixed proper-distance rate is impossible. Lines 85–88 supply the missing key, but $\xi,\mu$ at 393–401 still mean displacement vector and characteristic root, not spatial distance and kernel parameter; $\delta$ at 265 and 387–391 is a time step or interval, not decay. Subscript these local variables. No change to the mathematics.

## 2. Which equation, scales and energy conditions?

**Reduction.** For signature $-+++$, the hyperboloid graph metric in §7 below gives orthonormal covariant Ricci $(-3(D+E),3D+E,3D+E,3D+E)$ at $\sigma=1$. Raising just one temporal index in the Ricci product gives a minus. With primes here in $s$, the scalar Hessian is diagonal with entries $6A'',-6hA'$ (spatial triple). Thus $H^{(1)}$ has density and null sum $-36hA'+18AE,12(A''-hA')+24AE$, and $H^{(3)}$ has $-3D^2,4DE$. I obtain $\sigma^2(\rho_{\rm cl},\rho_{\rm cl}+P_{\rm cl})=(3L,-2(j_0-F))$ and $L'=2h(j_0-F)$. A static trajectory at $U_b$ could satisfy the constraint but not the spatial equation; no division by $h$ is legitimate at a turn. The trace is $-R+4\Lambda=\alpha\Box R-\beta E_4/2$, not a choice of radiation constant.

**Physical dictionary.** Take $\hbar=c_{\rm light}=1,\ell_P^2=G_N$ and multiply physical stress by $8\pi G_N$. The two coefficients are areas. For real scalars, Dirac fermions (half weight per Weyl or Majorana), Maxwell fields, set $N_E=n_s+11n_D+62n_v$. My conversion of [5–7,14,22] is

$$ (\alpha,\beta)=\frac{G_N}{360\pi}(n_s+6n_D+\chi_{\rm vec}n_v,N_E)+(-96\pi G_N\zeta,0),\quad \chi_{\rm vec}=-18\ \text{or}\ +12. $$

Inverse-metric variation of the full Lorentzian $+\zeta\int\sqrt{-g}R^2$ gives $-\zeta H^{(1)}$ before multiplying by $-2$, hence trace shift $-12\zeta\Box R$ in physical units. Half the action halves the shift; continuation gives $\zeta_E=-\zeta$. On the left the normalized action contains $-\alpha R^2/6$, **positive** here. No such shift flips the Euler sign. No nonempty listed inventory supplies $\beta<0$. Matching magnitude alone gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$, $\ell_P^2(|R_b|,\Lambda)=(2160\pi rU_b,1080\pi rd)/N_E$ for quartic data; $r=d=N_E=1$ gives $0.0297\ell_P$ and $|R_b|\ell_P^2\simeq6786$. Species scaling does not reduce the following costs. At fixed $\Lambda$ the classical vacuum substitution gives $H^2=a^{-2}+\Lambda/3+\beta(\Lambda/3)^2>0$ perturbatively: no unreduced turn is thereby justified.

**Joint test.** The comoving frame maximum is $\max(|D|,|D+E|)/\sigma^2$. At a turn $K_rU^2=U+p^2+d$, $A=p-U$, $A'=q$, $A''=-F_{\rm eff}E$. If $6m_r|A|\le1$, then $m_rU>1/2$, $m_r E>5/6$, $-F_{\rm eff}\ge rU=1+2A+(A^2+d)/U>2/3$. Thus $m_r|A''|>5/9>|A|$ even at zero. Moreover the undivided first-rate bound propagates any scalar zero identically by Grönwall. This excludes (19) here, not every low-curvature residual-NEC theory.

* Quartic $K_rU_b^2-U_b=d$: scalar amplitude $6m_rU_b>3$, central slope zero, second cost $m_r(1+2d/U_b)$, variation time $\sigma/\sqrt{1+2d/U_b}$. The two attained minima lie between their central values minus $2\sup|p|$ and their central values $1-2U_b,1-2K_rU_b$. Both cross on the tuned orbit, not necessarily the first for free $d$. Line 510's $1.737,(1.132,3.487),-3$ at one and $-15.190$ at 100 are **reported samples**, not enclosures. The central $E$ is a local minimum, not the denominator in the global rate tests.
* Displaced and multiple turns use $\sup U$ instead of $U_b$ for the lower estimates. The negative **turn ceiling** $-\sqrt{4rd+r/K_r}$ is reached at $U=p+1/(2K_r)$, $rp^2=d+1/(4K_r)$, $p>0$; $f=r/K_r$, costs $3m_r/K_r,2m_r(1+4K_rd+rp)$. It is not the orbit minimum. The different mixed curve $r=2,p=U/2$ has $f=1-U,F_{\rm eff}=1-5U$, mixed amplitude $3U\downarrow12/11$ as $d\downarrow0$, but (19) costs tend to $24/11,54/11$. The first rate vanishes centrally for symmetric data, diverges for the skew family. On the latter's finite strip the limiting minima are $1+2(p_T-\theta_1-U_T),1+2(p_T-\theta_1-K_rU_T)$ only there. At shrinking minima $p/U\to\sqrt{K_r}$; scalar and relative second costs diverge, and both coefficients are unbounded below at successive maxima.
* On (22) the original minima are $((r-1)/K_r,-2\kappa)$, central costs $6/K_r,8\kappa^2$, slope zero. On positive matches $\bar m\ge(1-r)/2$, amplitude supremum $12\bar m\kappa\ge3$, central second cost $8\bar m\kappa^2\ge1/(1-r)>1$; mixed end cost at least $6/5$. Maximizing derivatives of $Z_c$ gives separate global ratios for $Y=E/\sigma^2$ of $4\sqrt{\bar m\kappa}/(3\sqrt3),2\bar m\kappa$ (replace $\bar m$ by one originally). No assignment changes the scalar zeros. In ordinary Einstein plus negative radiation $R=4\Lambda$ and both coefficients are one, with no nonzero higher-derivative scale.

**Trace versus actual source.** Center and tail identify box and Euler separately at fixed constant. For variable constant the early increments of $R,E_4$ have opposite signs and the late increments are both positive, giving three independent finite rows robust to small displacement. For general minima the second triple implies $(D-\kappa)^2-k_c=M_cU^2$ with $M_c\ne0$. The coefficient $12k_c[(D-\kappa)^2-k_c]^2/(D-\kappa)^5$ of $U$ in the box equation would force a rational square with simple zeros unless $k_c=0$. Thus $D+E=\kappa$, and the constant, linear and quadratic constraints recover (22), with $U_c-p=1/K_r$, not the optimum offset. I obtain $\bar\alpha=z+r-1$, $\bar d=\kappa-z\kappa^2$. Only $z=-r$ removes the extra radiation.

For $z>0$, nonnegative matched constant means $\omega\le1/2$, or $n_s+n_D\le98n_v$ or $38n_v$ before finite shifts, respectively. Then $\ell_P^2 H_\infty^2=180\pi/[N_E(1-\omega)]$, $\ell_P^2\widetilde\Lambda=270\pi(1-2\omega)/[N_E(1-\omega)^2]$; one $-18$ vector costs $9\pi/4$ in the former. The ratio of fifth to third sech moments is $3/4$, giving local-to-total integral ratio $(1-2r-3z)/K_r$. The common floor is the smaller of $(3r-1+2z)/K_r$ and $3(1-z/(1-r))$, optimized at $z/(1-r)=4/(5+r)$ with value $3K_r/(5+r)$. Requiring negative local integral as well gives exactly (28), floor below $1/3$. At zero Euler the two central values agree and the joint interval is $1/3<r<1/2$. For negative sign use the smaller central null coefficient; $(r,z)=(1/2,-1/20)$ gives pair $(4/15,1/10)$, ratio $1/10$, costs $33/5,22/5$. Neither signed test restores a positive-Euler vacuum residual.

The dimensionless load $-C_{\rm rad}/\widetilde\beta=48(1-r\omega)/(3-r)^2$ increases strictly between $16/3$ and $12(1-\omega)$, neither attained. Six at zero box requires $r=3-2\sqrt2$ **and added** $\widetilde\Lambda=3/(4\widetilde\beta)$. Keeping six while retuning fixes $\omega=(6r-r^2-1)/(8r)$, $\zeta=n_s(1-\omega)/(34560\pi^2)$. The additive scalar–Dirac cost $(6n_s+51n_D)/(n_s+11n_D)$ exceeds $16/3$ iff $2n_s>23n_D$, never exceeds six, and misses the strict $480/49$ lower bound in (28). This tests those numbers only.

**Global pointwise ledger.** N fails somewhere, Y holds, S saturates the null test, ? unspecified. For isotropic tensors test the null sum, additionally density for WEC, $\rho\ge|P|$ for DEC, and null sum plus $\rho+3P$ for SEC.

| Tensor, each member separately | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Original residual or isolated positive constant | S | Y | Y | N |
| Zero constant, absent correction, zero-load invariant stress increment | S | Y | Y | Y |
| Original $G,T^Q$, each signed correction, each raw tensor on the claimed bounces, skew strips and trapped examples | N | N | N | N |
| Positive matched $G$, negative radiation alone, residual, alternative local, local plus radiation, signed third | N | N | N | N |
| Matched signed first for $\bar\alpha<0$, or $\bar\alpha>0,r>1/3$ | N | N | N | N |
| Matched signed first for $\bar\alpha>0,r\le1/3$; equal-coefficient $Q_s$ | Y | Y | Y | N |
| $Q_s+$ radiation; transferred finite square as source; residual against this assignment | N | N | N | N |
| Zero-Euler comparison except vanishing third and isolated constant; negative signed example's total, local, both terms, radiation and residual | N | N | N | N |
| Einstein comparison total, radiation, residual against zero model; whole-load stress difference | N | N | N | N |
| Absolute state or reference without calibration, individual mixture stresses | ? | ? | ? | ? |

The original first term has scaled null sum $-2(1+2rD)E$, negative between increasing positive $D$ levels or on the skew strip by the change of sign of $E$ (at $2rU_T=1$ use $D'>0$ just after the turn). The other original failures follow at a minimum. In (24) the residual null sum is $-4(1-r)(z+r)E^2$, the local one negative late. The alternative first's null and strong sums are $4\bar\alpha E(\kappa-rE),-6\bar\alpha r E^2$ with $0\le\rho+P\le2\rho$ on its passing branch. $Q_s$ is positive radiation plus a positive constant; adding the load leaves null sum $-4r(1-r)E^2$, integral share $3r/K_r$. At $(r,z)=(1/3,1/12)$ the net floor and local share are $1/8,1/16$, but gravity-only minimum and assigned share are $0,3/4$. These are not interchangeable splits.

## 3. Geometry, endpoints and natural extensions

* Equation (14) after strict entry excludes return; (10) gives finite continuation and then an integrable upper bound on the logarithmic gain against $-U'$. The stable limiting quadratic $x^2+3h_*x+1+2rh_*^2$ and root $-2h_*$ justify an integrable rate error. Both entries persist on the constraint; one simple bounce is open **around the displaced positive slope**, whereas the opposite displacement gives three turns by signs and Rolle. Through one the cosine comparison, through three the first sine half-wave or monotonic $I_a-Z_a$ applies. Above three the optimizer's gain is smaller than the cost of reaching $w_a=1$. These are homogeneous results. At $q(0)=-1/\epsilon$, $h(\epsilon\theta)/\epsilon\to p_T\theta-\theta^2/2$ allows quick recollapse, not a classification of maximal ends.
* $e^{-x}$ covers the full upper half-space. The vertical projection minimizes between every pair; $\eta-x$ strictly increases on timelike competitors. The wedge is a larger **conformal** image, not an isometric continuation. Interior finite-time limits give endpoints by hyperbolic completeness and the conformal speed bound. The radius floor and conserved norm of $a^2dZ/d\lambda$ bound all geodesic velocities on finite affine intervals, even through spacelike turns. Thus the whole smooth product, not just one line, is complete. Apply [9] with global hyperbolicity and timelike completeness. Integrating $-2Y/a$ by parts leaves the negative open bulk in (4) with independently vanishing endpoints and absolute convergence. The full cosh and Einstein-fluid products pass the same geometric tests; negative radiation remains negative on extension. Regular finite cuts and fixed-window examples extend locally; segment achronality is not complete-line ANEC.
* For fixed $r>3$ the boundary oval is not a spacetime. In (32) centering the moving roots gives numerator $b_0-\ell_0^2\sin^2\vartheta$; the first three positive terms already beat one at .93. The weighted contraction includes a possible exit step, then strictly positive bias in both orientations forces geometric decay. Consequently $a\asymp e^{-\nu_{\rm ret}\eta}$, $0<\nu_{\rm ret}<1$ outward: infinite conformal time but finite comoving and affine lengths. Opposite crossing neighborhoods give two infinite sign masses. A fixed long block of preceding complete returns dominates the moving endpoint once the log gain bound is made sufficiently small; improper $-\infty$ is not a signed Lebesgue integral.
* Curvature divergence excludes $C^2$, not $C^0$. A continuous same-dimensional extension onto a strict open image in a connected target would admit a timelike exit by broken timelike connectivity. No interior-time escape is possible. At either end $ae^\eta\to\infty$ and there is no particle horizon. [24] requires a half-line: prolong **away** from the proposed exit, keeping the side before an interior Cauchy slice. The reversed Proposition 2.1 puts the entire open side of the local graph in this unchanged region. Gluing that side to the auxiliary product is Hausdorff since double limits at graph and positive product time would coincide in the original extension. Thus Theorem 1.6 rules out the local exit. No proper-map assumption, excision or inference from blowup alone.

## 4. Covariance, calibration and noise

**R13v9M1, M2, P1 — substantive changes met; P1 editorial point above remains.** The abstract and §§6.8–6.9 now distinguish the whole-load positive summed bisolution, the positive-sign family, and the narrower fixed-parameter optimum. For real massless conformal fields the improvement contributes $(G_{ab}+g_{ab}\Box-\nabla_a\nabla_b)\varphi^2/6$. The expansion terms cancel in the invariant density; $L_\chi=-2C_{\rm rad}/(8\pi G_N)>0$. Differentiating the constant spatial diagonal leaves the two slot Laplacians summing to $-2J_\chi$. In conformal time $V_\chi''=4T_\chi+2L_\chi$, $V_\chi'^2\le4V_\chi T_\chi$, $V_\chi''-4V_\chi=-4J_\chi-2L_\chi$. Thus $V_\chi$ stays bounded on the finite slab; $P_\chi''-4P_\chi\ge2/u_\chi-2u_\chi>0$. The scaled difference $g_\chi/Z_c=P_\chi-b_\chi V_\chi/L_\chi$ starts negative and grows positive at either edge, strictly convex wherever nonnegative. Each first zero must be transverse and cannot recur on that flank.

The mixed sphere derivatives in Appendix A add the zero-separation term for the first derivative in each radius and subtract it for the second. This gives $N_\chi''=4\|Y_\chi''\|^2+2(T_\chi+L_\chi)$ before division by $N_\chi$. Cauchy–Schwarz and separation give $C_\eta\ge V_\chi\Phi_\mu$, $\mu^2=(T_\chi+L_\chi)/V_\chi$. Multiplication by the hyperbolic volume weight excludes spatial $L^2$; decay requires $0<\mu\le w_\chi$. The boundary pairing's powers cancel per point, $1+v-2+1-v=0$, and singular order $2(1-v)<2$ allows the positive kernel limit; at one use the constant. The centered cosh product at $v=w_\chi$ attains $3-4/K_r-b_\chi/w_\chi^2$ in (28): the two comparison factors satisfy $108/343>2/7$. No lower bound uniform over additions survives a positive zero-load exponential. At $r=1/3,z=7/6,w_\chi=1$ the symmetrized lower bound $V_{\chi,\rm even}/L_\chi\ge1+\eta^2$ reduces the upper estimate for the minimum by $3\eta^2/16+O(\eta^4)$ from $-27/8$. This defeats even a supremum claim outside the window.

**R13v9E1, E2, E4 — separate analytical checks, not chart conclusions.** On an interval minimize the unsymmetrized variance at $\eta_0$ and use $v^2=L_\chi/V_\chi(\eta_0)$. The outward derivative of $(V_\chi'^2+4L_\chi V_\chi)/V_\chi^2$ is nonnegative by the same minor, even starting at an endpoint. Hence $V_\chi\ge L_\chi\cosh^2(v(\eta-\eta_0))/v^2$. Deadlines at $-a_-,a_+$ are feasible iff for some $0<v\le w_\chi$ the two real allowances $\operatorname{arcosh}(v\sqrt{P_\chi(a_\pm)/b_\chi})/v$ sum to at least $a_-+a_+$. Split the distance and shift the product. At zero maximal slack after multiplying by $v$, strict concavity or singleton fixes $v$; both sides bind. Equality forces zero initial slope, the Gram derivative proportional to the Gram vector, then the radial equation and Cauchy uniqueness fix the **summed** kernel.

For depth, reflection averaging preserves load and decay and cannot worsen the minimum; the centered comparison dominates pointwise in the desired direction. Loss is the maximum over $x=|\eta|$ of $\cos^2(\sqrt{u_\chi}x)[4/K_r+b_\chi\cosh^2(vx)/v^2]$. The active point is not the edge, so strict log convexity of its variable factor gives strict convexity of the maximum in $v$. For the [06:00 rule](../../logs/20270101T060003Z.md#a-scalar-rule-for-the-optimum), put $t_*=v/\sqrt{u_\chi}$, $y=vx$. The center comparison reduces to the stated supremum $C(t_*)$; it increases strictly by monotonicity of $\sinh(t_*z_*)/t_*$ at fixed $z_*=\sqrt{u_\chi}x$ and of $-1/t_*^2$. For $t_*^2\le2$ the tangent grows faster at equal positive height; otherwise $\sin(2z_*)/2-\tanh(t_*z_*)/t_*$ rises then falls through zero once, since the log derivative of $\cos(2z_*)\cosh^2(t_*z_*)$ divided by $2z_*$ decreases to $-\infty$ on the first half. The derivative test for the off-center maximum gives the separate ratio $(2\cos q_*-1)\cosh^2(t_*q_*)/(2-\cos q_*)^2$ for $q_*=2z_*<\pi/3$. Its log derivative divided by $2q_*$ is $t_*\tanh(t_*q_*)/q_*-4p_*/[q_*(1-9p_*^4)]$, $p_*=\tan(q_*/2)$, strictly decreasing. Beyond $\pi/3$ the difference tested in .17ai is decreasing. Thus at most one positive maximum; its frequency slope changes sign at $y\tanh y=1$. Before the tie radius reaches this value, the stationary branch is on the descending part of the spatial test; afterwards the two tie slopes straddle zero. The inverse on the first branch increases because $z_*\cot z_*$ decreases in $z_*$ and $-1/t_*^2$ increases. This supports .17ah–aj including clipping; no state selection follows.

**R13v10P2 — retain the calibration gate.** The [A15.16 argument](../../logs/20261230T070002Z.md#L38-L40) works conditionally: the Milne slab in the future cone is causally convex by the future-set property and monotone Milne time. [26] transports equation, commutator and Hadamard singularities. With [31]'s general massless conformal trace at zero finite square, the geometric trace is $G_N(\Box R+\mathrm{Ric}^2-R^2/3)/(360\pi)$ per scalar. The difference from $Q_s$ is then conserved isotropic radiation. Interpolate the log scale on the same interval to equal Milne on one patch and the target on another; a **single** local covariant prescription vanishing in the Minkowski vacuum and the same transported two-point germs fix its constant to zero. This does not derive an absolute Wick square or select that prescription experimentally. A multiple of $R$ cancels in differences; an uncompensated added $3A/(2\kappa)$ leaves $2/K_r-b_\chi V_\chi/L_\chi$ after scaling, possibly negative everywhere. Do not infer an absolute sign change or semiclassical validity from the increment.

**R13v9P2, P3, E3 — met as conditional statements.** A full smooth positive symmetric bisolution matrix gives a Gaussian shift, smooth by finite expected local Sobolev norms at every order, satisfying the wave equation by testing on a countable dense family. Compact smearing of Gram derivative products is trace class by the integrated product of norms. The resulting real quadratic form has $M_\chi=\sum\lambda_i^\chi$, $Q_2=2\sum(\lambda_i^\chi)^2>0$ for nonzero mean change. Conditional on the shift the linear term has zero covariance with the centered-reference quadratic by the third moment, hence $Q_1\ge0$. Mixing strengths $0,h_{\rm mix}$ with mean one leaves the entire covariance unchanged but adds $(h_{\rm mix}-1)(Q_2+M_\chi^2)$ to variance. The same shared label leaves limiting covariance $(h_{\rm mix}-1)M_\chi^2$ for component-clustering congruent samples with equal conditional means. This is not an unboundedness theorem inside a fully clustering class or at fixed full quasifree covariance.

**R13v10P3 — normalize the finite-resolution warning to the proposed source.** For the paper's product, retaining $-\Delta(\chi^2)/6$ before averaging gives the projected coefficient in line 1163. Since $0\le-\partial_\xi\log\Phi_v\le1-v$, the gradient bracket is nonpositive, so conditional variance gives $Q_2\ge2M_\chi^2\Phi_v(\xi_*)^4$. The concentration value follows from independent field and gradient variances, not a coincident quantum limit.

At $(r,z,v)=(1/3,1/12,1/2)$, $\omega=-7$, $\zeta=n/(4320\pi^2)$ for scalars, $a(0)^2=nG_N/(45\pi)$, $C_{\rm rad}=-nG_N/(16\pi)$, $M_\chi=-n/(128\pi^2)$, $\min g_\chi=-15/4$. The radius and duration upper bounds are about $0.01683\sqrt n\ell_P$ and $0.00842\sqrt n\ell_P$. A single field example is sub-Planckian in resolution. For the same nonnegative unit-mass tests of line 1174 denote by $M_G$ the smeared $a^4G_{00}/(8\pi G_N)$ in cosmic components, and by $M_s$ the similarly converted $Q_s+T_{\rm rad}$ density. Put $t_\chi=\tan^2(\eta/\sqrt2)$. Direct substitution of $D=3/4-(9/4)Z_c$ and the assigned pair in §6.9 gives the **unsmeared** ratios to $M_\chi$:

$$ \frac{16}{15}(1+t_\chi/2-t_\chi^2/2),\qquad \frac45-\frac{(1+t_\chi)^2}{30}. $$

The first increases on the support, the second decreases and stays positive. Thus for one occupied species the exact bound $2\operatorname{sech}^4(1/10)$ divided by the respective squared maxima gives $Q_2/M_G^2>1.72$ and $Q_2/M_s^2>3.33$ (even $t_\chi<0.00126$, $\cosh(0.1)<1.00501$ suffice). For $n$ independent equal shares divide those bounds by $n$. The former compares to the geometry, the latter to a **conditional assignment**, not an observed reference mean. Neither establishes stability or instability; a physical resolution, full state and retarded gravitational response are still needed.

## 5. Off-paper species tests

**R13v10E1 / A15.17ak — supported.** With the stipulated summed product, the squared norms of the time-factor residual and of the spatial eigen-equation residual sum to zero across species. Thus each vanishes separately; all cross pairings vanish by positivity. Joint spatial invariance makes each initial entry radial. Multiplication by $\sinh\xi$ gives the regular radial solution proportional to $\sinh(v\xi)$; at coincidence the multiplier matrix $P_{\rm sp}$ is real symmetric positive with trace one. Conversely tensoring with any such matrix works. Orthogonal species rotation preserves the sum of identical stress tests; independent eigencomponents give $Q_2=\operatorname{tr}(P_{\rm sp}^2)Q_{2,1}$, from $Q_{2,1}/n$ to $Q_{2,1}$ inclusive. For identical independent references only the species trace contributes to $Q_1$. This needs joint invariance for the matrix conclusion, not merely invariance of the summed mean.

**R13v10E2 / A15.17al — supported, with sharper scope (R13v10P4, independent analytical refinement).** At the central event the classical density times $a^4$ is $[\sum_j\|Y_j\|^2-(1+2v^2)\|X\|^2]/6$ for the three gradients and field vector. Its negative index is at most $n$; the squared eigenvalue sum gives variance/mean squared at least $2/n$. The quaternion construction indeed has orthogonal rows within each species' four jets: the three units are skew orthogonal with pairwise skew relative products. The density becomes $-v^2\|X\|^2/2$. The four-field ratio at $v=1/2$ is $1/2$ rather than $13/6$. Conditioning independent fields on their original nonsingular jets and replacing only those jets retains positive residual covariance and the correct marginal kernels globally. A frame-dependent cross covariance is allowed here but not under E1.

In fact **four need not divide the field count**. For equal individual product marginals and arbitrary Gaussian cross couplings the sharp smooth concentration ratio is, with $m_0=\min(n,4)$, $c_v=(1-v^2)/3$, $d_v=1+2v^2$,

$$ \frac{2}{9nv^4}\left([d_v-(m_0-1)c_v]^2+(4-m_0)c_v^2\right). $$

To see this, whiten the Gaussian input. The standardized field and three standardized gradients for each species are an orthonormal four-frame by the expansion of $\Phi_v$ at zero. Write $P_i$ for the projection onto its field direction and $R_i$ onto its gradient triple. Apart from $L_\chi/(6nv^2)$ the quadratic operator is $B=\sum_i(c_vR_i-d_vP_i)$, trace $-3nv^2$. For $n\le4$ the span of all field directions has dimension $d_0\le n$. Each gradient projection places at most $d_0-1$ trace there, so the squared Hilbert–Schmidt norm of the inner compression is at least $n^2[d_v-(d_0-1)c_v]^2/d_0$. In the orthogonal complement each gradient triple has at least $4-d_0$ whole directions, so the outer compression contributes at least $nc_v^2(4-d_0)$: all cross traces of positive compressions are nonnegative. The omitted off-diagonal blocks only add squares. Both bounds are weakest at $d_0=n$. For $n\ge4$ the negative-index argument suffices.

Attain both by taking independent standardized field directions numbered modulo $n$. For species $i$ use the next $m_0-1$ cyclic directions as its first gradients, and distinct fresh independent directions for any remaining gradients. These are orthonormal **within** each species. Regression on the four jets as above gives full smooth Gaussian bisolutions: the regression functions are derivatives in the other kernel slot, residuals independent across species and of the new inputs, and multiplying by $\cosh(v\eta)$ restores time dependence. For $n\ge4$ every field direction appears three times as a gradient, giving equality $2/n$. Strict improvement over independent shares for $n>1,0<v<1$ persists for sufficiently concentrated nonzero smooth tests by continuity of the two classical moments; identical independent references leave the linear coefficient unchanged. This is **not** a finite-radius sharp bound, a jointly invariant state construction or a Lean claim. Independently review before any import.

## 6. Primary comparisons, formal boundary and dispositions

I opened the cited text at the following locations. The equations, not abstracts or previous reports, support these comparisons.

* [1, published p. 083530-2](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2) and [v2 p. 2](https://arxiv.org/pdf/2510.13971v2#page=2), theorem and (6): nonstatic, bounded invariants, null complete. [2, pp. 4–6 (2.6), Thm 1 (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=4) requires full time axis, positive $C^2$ scale, complete slices, both affine ends. The independent-end liminf does not prove absolute convergence or construct a prescribed source. [8, Condition 1 pp. 2–3](https://arxiv.org/pdf/0705.3193v2#page=2) asks for semiclassical self-consistency well below Planck curvature and discusses divergent coupling, not the chart implication.
* [9, p. 1 Thm 1](https://arxiv.org/pdf/1704.00353v4#page=1) assumes at least $C^2$, time orientation, global hyperbolicity and timelike completeness. [24, pp. 2–3 §1.1, (1.1), Definitions 1.2–1.4, Thm 1.6; p. 6 Prop. 2.1 (2.2)–(2.3)](https://arxiv.org/pdf/2312.07443v2#page=2) uses complete simply connected negative slices of dimension at least two, vanishing radius, divergent conformal integral and exponential product. The boundary chart supplies inclusions, not equality with the whole extension boundary.
* [5, pp. 6,9,12,14–16 (2.1),(2.13a,b),(2.14e), M1, (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9): same expanded first, opposite third with positive density, $+12$ vector, closed de Sitter. [10, pp. 7,12,14–16 (2.3)–(2.5),(3.8),(3.12)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7): same expanded comparison despite the opposite inverse-variation prefactor; $\hbar\alpha_3=-\beta$ on the left. Nonzero speed is assumed and the inverse sixth term changes from minus to plus. [15, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) separates Taylor selection from exact dynamics. [16, pp. 2–3 (6)–(9),(15a)](https://arxiv.org/pdf/0708.0411v2#page=3) assumes positive metric derivative, opposite flat scalar sign and no extra Euler tensor.
* [6, pp. 2,4,7 (1)–(2),(7),(23)](https://arxiv.org/pdf/1301.5002v3#page=7): flat normalization, type D removed, twice the raised third tensor, $\beta=G_Na_4/\pi$. [7, pp. 3–4 (1.1), p. 10 after (3.24), pp. 18–19 (5.9),(5.11),(5.13), pp. 36–37 (C.31)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=37): $1/3\le a_4/c_4\le31/18$ needs $c_4=\pi^4 C_T/40>0$ for sign; unitary parity-preserving class with unique stress tensor, finite central charge and clustering in the higher-spin argument. [14, pp. 7–8 (2.3)–(2.16), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): Dirac counts, $-18$ point splitting/zeta versus $+12$ dimensional, Euclidean $+12\zeta_E$, and closed continuation. Expanding (2.15) requires $3b'/b$ rather than the reciprocal in (2.14).
* [3, printed pp. 10–11 (1)–(6),(8), after (10),(12)–(15),(18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), inspected as enlarged images: $+---$, conformal time, negative Einstein source sign, square removed, scaled radius squared $180\pi a^2/G_N$, expanding branch asymptotically Milne. I see $11/(960\pi^2)$ in (8) without the scalar analogue's $a^{-2}$; use (12), not an inferred repair. [18, pp. 11–12,14 (65),(74),(83)–(84)](https://arxiv.org/pdf/2110.06662v2#page=12) and [19, pp. 2–4 (1)–(4),(6)–(8)](https://arxiv.org/pdf/1406.3360v2#page=4): hyperbolic minus Bunch–Davies and conformal Milne thermal limit at infinite inverse temperature give $-1/(480\pi^2a^4)$ per real scalar, not the Minkowski value at $2\pi$. [20, pp. 3,5–9 (6)–(7),(15)–(16),(21)–(24), p. 9 sign case](https://arxiv.org/pdf/2205.01619v3#page=9): for open radiation use minus their signed parameter as the positive magnitude; direct substitution of the cosh for squared radius works. Not a vacuum state on this geometry.
* [22, v1 pp. 5,7–8](https://arxiv.org/pdf/2502.02281v1#page=7) and [v2 pp. 7,9–10](https://arxiv.org/pdf/2502.02281v2#page=9), (9),(14)–(21): at unit lapse, open, mass and gauge forcing off, $\alpha=8\pi G_Nc_{\rm an}$, $\beta=-16\pi G_Nb_{\rm an}$. Multiply out $6c_{\rm an}$ first (18 scalars plus one vector gives zero box, Euler count 80). Completing the density adds $3(2b_{\rm an}-c_{\rm an})/a^4$ and requires $\rho_{r0}=12(c_{\rm an}-2b_{\rm an})$. Applying $\partial_t+4H$ to (20) yields **minus** $HT_j$, unlike (18); the volume clock stalls at turns. [23, v2 pp. 6–8](https://arxiv.org/pdf/2012.10554v2#page=7) and [journal pp. 5–6](https://inspirehep.net/files/26a6c50eda60a68ddd4797b3d57fda63#page=5), (16)–(26): opposite trace, no radiation quarter; first versus last line of (24) changes $2b_{\rm an}+c_{\rm an}$ to $b_{\rm an}+c_{\rm an}$ in the curvature cross term, not a radiation shift.
* [21, pp. 3–5 n. 2, (5)–(9), after (14)](https://arxiv.org/pdf/0708.2450v2#page=4) uses unit positive timelike norm and $-G$ in (7); smooth normal-order difference, not absolute stress. [26, pp. 3–4 Def. 1.1, pp. 6–8 Lemmas 2.1–2.4, p. 12 Prop. 3.2, p. 14 (9)](https://arxiv.org/pdf/0806.0803v2#page=8): weights one and three, causal image, Wick curvature freedom before conformal covariance. [31, Kontou–Meda pp. 15–16 (67)–(69),(76)–(78)](https://arxiv.org/pdf/2612.37425v1#page=15): conserved point-split trace and finite square; no closed-mode result transferred.
* [25, §II p. 3 (2)–(3)](https://arxiv.org/pdf/1901.11181v2#page=3) uses the same radial factor, different frozen ancestor mode. [27, Malyarenko pp. 10–11 (9)](https://arxiv.org/pdf/1304.5645v1#page=10) includes supplementary $iv$ and trivial $i$; [29, Lyth–Woszczyna p. 10 (43)–(45)](https://arxiv.org/pdf/astro-ph/9501044v1#page=10) includes supercurvature, unlike the real-frequency maximization in [30, Stebbins–Caldwell p. 5 (3.4)](https://arxiv.org/pdf/astro-ph/9412031v1#page=5). [28, Phillips–Hu pp. 9–10 (3.12)–(3.17)](https://arxiv.org/pdf/gr-qc/0010019v2#page=9): centered anticommutator equals eight times their noise kernel, identical real smeared variance four times it. Use Wick pairing in quasifree components only.
* **Unchecked originals:** APS full text and journal PDFs returned 401 for [4](https://doi.org/10.1103/PhysRevD.29.615), [12](https://doi.org/10.1103/PhysRevD.20.1757), [17](https://doi.org/10.1103/PhysRevD.28.271), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [10 journal](https://doi.org/10.1103/PhysRevD.47.1339). [11](https://doi.org/10.1016/0370-2693%2880%2990670-X) and [22 book](https://doi.org/10.1007/978-3-032-15703-4_6) landing pages, not equations; [13](https://doi.org/10.1143/PTP.75.845) PDF 403. [17 erratum, lower notice p. 2695](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) corrects the lower endpoint and **probability** claim after (3.3), not an identification of this ratio. No priority inference.

**Formal boundary.** I fetched all nine [public files](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all), confirmed the seven [input hashes](../proofs/anec-m2gh-u3-all/SHA256SUMS) against the [receipt map](../proofs/anec-m2gh-u3-all/receipts.json) 436431f32af8, and reconstructed both live files from read-only status pages for anec-m2gh-u3-all, removing numbering and restoring final LF. The two public and live SHA-256 values agree:

* [Challenge](../proofs/anec-m2gh-u3-all/Challenge.lean) 3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2. Lines 18–64 fix derivatives, curvature and (1); 103–134 require affine real line, nowhere-zero null tangent, absolutely continuous timelike competitors and total contraction. Lines 158–191 require smooth signature, inverse time sign, conservation, all components and separate integrability. Lines 199–237,245–271 require domain conformal factor, null or causal tests of the conserved residual, both bounded-time endpoint properties, weak law plus **some** nonnegative constant. The placeholder at 283 is specification only; the anomaly comment does not realize matter.
* [Main](../proofs/anec-m2gh-u3-all/src/Main.lean) ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422. First 272 lines match. Lines 746–747,1805–1815,1938–1955,2035–2044,2744ff,2863–2867,2961–2977,2984ff,3060–3069,3090–3103 implement the metric, integrable negative line, tuned dynamics, global solution, two residual combinations and $3r/\sigma^2$ with sufficient floor $\sigma e^{-c}$. Challenge 279–282 vs Main 3162–3183: three separately quantified negations by inclusion. No exported Taylor/parity statement, (4) identity, all-geodesic or extension theorem, free $d$, optimization, state, noise or trapped orbit.

[Toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) Lean 4.35.0, [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) both implicit flags off, Statements imports Mathlib. [Manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) 01d5da5b76a3 matches Lake and export HEAD at Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679 despite input tag v4.35.0. All inherited names, URLs and resolved revisions match [upstream](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json): plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) 93672605fa63 targets only MasterConjecture.m2gh_open_neg_all, nanoda enabled, permitted Classical.choice, Quot.sound, propext.

Live lock intact: 12 Dec 2026 UTC creation 04:21:22 → proved submission 181 at 04:22:32 → plain 141 finished 04:24:15 → paranoid 142 at 04:31:15, both accepted exit 0, same bindings; nanoda and lean-default, 142 additionally leanchecker-paranoid, lean4lean, con-leche and con-ron. [Public history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/open-vacuum-bounce.md) and independently hashed ordered bytes: 1e4a20e6f53e at 05:42:53 (reports 1,2,3; 2/3 published at 08:25:07) → [both proof paths](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) 09:11:40 → 2961811dc472 at 19:14:16 (no matching pair) → 6b332b04241d (4/5) → 271442bb4c89 (6/7) → 5cce8daa84b4 (8/9) → cb5e0e4accc1 (10/11) → d7e0f38b0fc8 (12/13) → f373b894fdec (14/15) → a874912c093a (16/17) → local v10. **Inputs and recorded verdicts, not an independent replay.**

**Individual dispositions on these bytes.** Unprefixed versioned items inherit R13. “Met” is scoped to this paper, not sign-off.

| Requests | Recheck and disposition |
|:--|:--|
| R13a; b; b.1; c; d; e | Met isotropy and geodesic flow; analytical reversal/Taylor; analytical (4); published [1]; d partial R1; e met prescribed positive constant (§6.1, first report recommendation 3). |
| S04a/.1/.4/.5; b/.2; c/.3; d/.6, 029 | Met equation, costs, completeness, credit; tuned versus analytical; relative displaced neighborhood only; heading and old table bar fixed. |
| R13M1/A04-M1; P1/A04-P1; P2/A04-P2 | Met joint obstruction; fixed constants and reduction; samples vs floors. |
| v3M1; M2; M3; M4; P3; P4 | Met exponential equivalent; three turns; Euclidean convention; undivided zero test; gravity sign; full/half shift. |
| v4M1,M1a,M1b; M2; P6; v5P4 | Met expanded signs, variation, conservation; M2 partial v10P1; positivity and higher-spin limitations met. |
| v4E1,P7,v5M1; v4E2; E3; E4,E5,v5M2; E6 | Met all-ratio optimizer; mixed infimum; replace nonuniform local test; exceptional family, converse and flank zeros; radiation cost. |
| v4L1,v5L1; v5P1; P2; P3; E1 | Subtraction met, original (8) resolution open; mixtures and retuning, active scales, named gap and positive window met. |
| v5E2,E2a,v6E1,P3; v6L1,L1a | Decline importing A06d fixed-radius or fixed-load comparisons and paths to a different constraint; residual radiation fails NEC. Einstein precedent met. |
| v6P1,P2; v7M2,P3 | Split and increment distinction met; actual noise and response open. Finite slab and two simple crossings met. |
| v7M1; M3; M4; P1; P2; E1; E2 | Met wrong-way skew; strict open image; running endpoints; uniform curvature; opposite infinite parts; trap in both directions; half-line gluing. |
| v7P4,E3; v8M2 | Met named editions, density offset, cross term, clock and polynomial continuation. Book unchecked. |
| v3P5/A04-P5, v6P4, v7M5,P5, v8M3; R23v2P4,v3E4,v3E15,v4E8,v5E11,v6E12,v7E15,v8E9 | Method and reverse pin met: current synthesis 973–988 explicitly pins v8, gives three comparisons, separate optimizer, finite vs trapped and positive sign. Not adoption of v10. |
| v8M1,E3; M4,E1; M5,E2 | Signed countertest met; decline adding the full signed frontier or signed clock-error refinement, unnecessary to the present window or trap. Single/deadline optimization is separate, not a minimum theorem. |
| v8P1; P2; P3; P4; E4; E5 | Met spatial obstruction, depth in (28), subtraction and variance distinctions, fixed decay. Cross-ratio optimization and quantitative rigidity not needed for fixed-parameter attainment; no promotion. |
| v9M1; M2; P1; P2; P3; E1; E2; E3; E4 | Window, zero boundary, class, matrix and clustering, finite smearing met (§4); key caveat v10P1. Deadlines and general depth supported separately; trace/displacement met; branch rule supported separately. |
| v10P1; P2; P3; P4; E1; E2 | Refine key and decay wording; retain calibration hold; conditional normalized noise warning; new concentration refinement needs independent check. Both journal tests supported off paper. |
| R1,S10.4,S12b; S10.5,S12a | Partial: public bindings, chronology and runnable reduction; independent clean replay open. This is the physics role only; require separate correctness review on identical digest. |
| R2,S10b/.6; R3,S10.1; R4; R5; R6 | Units and costs met; no joint witness here, broader problem open; no lens cut; ledger met; no hemisphere, full hyperbolic extension checked. |
| R7,S10a/.2; R9,S10c/.3/.10; S10d/.7; S10e/.8 | One synthesis plus technical companion; cosmology, not propulsion or pipeline validation; separate diagnostics met; notation partial v10P1. |
| S11a/.1,S10.9; S11b/.1–4 | Originals and journal signs open as listed. Preprint reduction and Jordan comparison met. Decline .2a–c unrelated second tensor, divergence and 1992 dictionary; .2d–e no finite-lapse inference; .3–4 no flat linearization or closed-state transfer. |
| R10–12,R14–19; S01–03,S05,S08 | Other manuscripts' specific requests not adjudicated or transferred. |
| R8,S12c | **Hold for documented human specialist review in quantum field theory on curved spacetime before submission.** |

## 7. Independent runnable calculations

Command: **bun -** with each block separately on standard input. I ran both in isolated JavaScript evaluation, not from any evidence file. These are not Lean certificates.

First, $\sigma=1$. Embed the unit hyperboloid as $(\sqrt{1+|y|^2},y)$, use $x=a_0 y$ near the event, and evaluate at $x=0,a=a_0$. The spatial metric is $(a/a_0)^2[\delta_{ij}-x_ix_j/(a_0^2+|x|^2)]$. Its derivatives below hold $a_0$ fixed, $U=1/a_0^2$. Differentiate the connection including the inverse metric, contract Ricci, then differentiate the homogeneous scalar with $U'=-2hU$; $j=q'$ is free. All numbers are small dyadic or integer. After contraction separate degrees in $h,p,U,q,j,r$ are bounded by $4,2,2,1,1,1$, so these grids test polynomial identities, not orbits.

~~~js
{
const axes=[0,1,2,3], e=[-1,1,1,1],sum=f=>axes.map(f).reduce((a,b)=>a+b),eq=(i,j)=>Number(i===j)
let jets=0
for(let h=-2;h<=2;h++)for(const p of [-3,0,2])for(const U of [1,2,5]){
 const dg=(a,b,i)=>a&&a===b&&!i?2*h:0
 const d2=(a,b,i,j)=>!a||!b?0:!i&&!j?eq(a,b)*(4*h*h+2*p):-U*(eq(a,i)*eq(b,j)+eq(a,j)*eq(b,i))
 const low=(a,b,c)=>(dg(a,c,b)+dg(a,b,c)-dg(b,c,a))/2
 const conn=(a,b,c)=>e[a]*low(a,b,c)
 const dc=(a,b,c,i)=>e[a]*((d2(a,c,b,i)+d2(a,b,c,i)-d2(b,c,a,i))/2-sum(m=>dg(a,m,i)*conn(m,b,c)))
 const Ric=axes.map(b=>axes.map(d=>sum(a=>dc(a,b,d,a)-dc(a,b,a,d)+sum(m=>conn(a,a,m)*conn(m,b,d)-conn(a,d,m)*conn(m,b,a)))))
 const R=sum(a=>e[a]*Ric[a][a]),S=sum(a=>sum(b=>e[a]*e[b]*Ric[a][b]**2))
 if(R!==6*(2*h*h+p-U))throw Error('trace')
 for(const q of [-1,1])for(const j of [-4,2])for(const r of [1,3]){
  const dr=6*(4*h*p+q+2*h*U),ddr=6*(4*p*p+4*h*q+j+2*(p-2*h*h)*U)
  const Hess=(a,b)=>eq(a,0)*eq(b,0)*ddr-conn(0,a,b)*dr,box=sum(a=>e[a]*Hess(a,a))
  const D=h*h-U,L=D+r*D*D+U*U+2*U*h*h+6*h*h*p+2*h*q-p*p
  const F=-(1+2*r*D)*(p+U)-3*h*q-6*p*p-2*p*U+2*U*(h*h+U)
  for(const a of axes)for(const b of axes){
   const g=eq(a,b)*e[a],B=Ric[a][b],C=sum(k=>Ric[a][k]*e[k]*Ric[k][b])
   const lhs=6*B-3*R*g-2*Hess(a,b)+2*g*box-g*R*R/2+2*R*B-r*(6*C-4*R*B-3*g*S+3*g*R*R/2)
   if(lhs!==eq(a,b)*(a?-18*L-12*(j-F):18*L))throw Error('component')
  }
  jets++
 }
}
console.log(jets,16*jets)
}
~~~

Observed jets and component comparisons:

~~~text
360 5760
~~~

Second, at $v=1/2$ label independent standard normals by indices. Each squared jet adds its signed weight; signs of individual quaternion entries disappear in squares. Check within-species orthogonality and compute twice the squared weight norm over squared sum. Columns: $n$, independent, cyclic, quaternion (only four). Last row: finite one-occupied-species lower expressions relative to $M_\chi^2,M_G^2,M_s^2$, floating approximations, not interval enclosures.

~~~js
{
// v=1/2; scale out L/(6 n v^2) and multiply by 4
for(const n of [1,2,3,4,5,8]){
 function ratio(mode){
  let b=Array(4*n).fill(0),next=n
  const quat=[[2,-1,4,-3],[3,-4,-1,2],[4,3,-2,-1]]
  for(let i=0;i<n;i++){
   const ids=[i];b[i]-=6
   for(let k=1;k<=3;k++){
    const z=mode==='quat'?Math.abs(quat[k-1][i])-1:mode==='share'&&k<n?(i+k)%n:next++
    ids.push(z);b[z]++
   }
   if(new Set(ids).size!==4)throw Error('marginal')
  }
  return 2*b.reduce((s,x)=>s+x*x,0)/b.reduce((s,x)=>s+x,0)**2
 }
 console.log(n,ratio('ind'),ratio('share'),...(n===4?[ratio('quat')]:[]))
}
const t=Math.tan(1/(20*Math.SQRT2))**2,B=2/Math.cosh(.1)**4
console.log([B,B*(15/16/(1+t/2-t*t/2))**2,B*(30/23)**2].map(x=>x.toFixed(8)).join(' '))
}
~~~

Observed:

~~~text
1 8.666666666666666 8.666666666666666
2 4.333333333333333 3
3 2.888888888888889 1.2592592592592593
4 2.1666666666666665 0.5 0.5
5 1.7333333333333334 0.4
8 1.0833333333333333 0.25
1.96046252 1.72091185 3.33538047
~~~
