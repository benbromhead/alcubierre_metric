# A04 / R13 · Independent correctness review of v11

<!-- review: correctness 14fa1440d15231d9101ffc0eb04df1e9bb0f208ea1c90c2e1af9a234ace3e52c -->

## Abstract and agent verdict

**Retain as an analytical companion; hold submission.** I find no counterexample to the negative-coefficient open chart construction or to the sharp Gaussian variance interval **under its one-negative-eigenvalue hypothesis**. The tuned solution has $d=r>0$, $|\alpha R_b|=6$, $|\alpha\ddot R_b/R_b|=1+2r$ and central coefficients $-1,-1-2r$. No vacuum turn passes the joint unit cuts. Above three the small-radius trapped examples are incomplete. The positive Euler comparison is a different split requiring negative radiation. Its joint window requires $1/5<r<1/2$. Conditional calibration fixes a reference mean, not a response. For four equal product marginals at frequency $1/2$ the smooth concentration minimum falls from $13/6$ to $1/2$ on dropping joint spatial invariance. I give a two-spot counterexample to dropping the angular restriction from the finite-resolution sufficient condition. Separately, the **off-paper** one-species infimum in a ball of radius $.2$ is $8.41086028$ times the squared displacement mean. The historical source [3] has another sign ambiguity (§6). This is an agent assessment, not peer review, a quantum point-variance calculation or independent Lean replay. Human specialist review in quantum field theory on curved spacetime remains mandatory.

## 1. Evidence and notation

I recomputed SHA-256 of [the draft](open-vacuum-bounce.md), 146,085 bytes: `14fa1440d15231d9101ffc0eb04df1e9bb0f208ea1c90c2e1af9a234ace3e52c`. Equations and references [1]–[29] follow **v11**, not the numbering of past reports. I compared [v10](https://github.com/benbromhead/alcubierre_metric/blob/3c80fb89f8410e48864890b175584f54508b2a8c/research/papers/open-vacuum-bounce.md) `22173563dcaff2b22e81ab99e8d6ce62cc3d3f30d2d33fde8211447b47d8d71e` in the original checkout. Changes concern the abstract, key and local variables, calibration, archive chronology, product assumptions, normalization and correlation tests, and primary references. Evidence hashes below are SHA-256; short ones are prefixes.

* [Correctness 18](open-vacuum-bounce.review18.md) `356eb0efe6d8cafbc869ec63daac99fc5ea8ae00ce0c1f7e4bb88ee6e6e6500e`, [physics 19](open-vacuum-bounce.review19.md) `a1ea8cfdd5be86693f82876b10137eb7336b920ad36ff6211245e44e53a1b182` match the public v10 commit. Earlier objections: [first](open-vacuum-bounce.review.md) `6c0f8804cedf`, [2](open-vacuum-bounce.review2.md) `f341cee9da64`, [16](open-vacuum-bounce.review16.md) `28870e100b54`, [17](open-vacuum-bounce.review17.md) `e54dfb3c833f` and the inherited ledger below. No prior assent transferred.
* [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [011 items 70–80](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L70-L80) `ce2380317a57`, [029:8,30](../../logs/029-draft-and-request-reconciliation.md#L8) `a9dff10fb9e9`; [synthesis](frw-anec-classification.md#L976-L1027) `a7f81d166be3`, [archive limits](../proofs.md#L38-L52) `75d5b37ce8ae`.
* [A15.16](../../logs/20261230T070002Z.md#L38-L40) `d88f7d9969f5`, [1 January 20:00, R13 closeout 153–240](../../logs/20270101T200003Z.md#bounce-review) `20ce28d3d3996c8cc0f91ad23d9e252f239732168a39dccf1eb87de7a09aa5d8`, [21:00, 49–77 and 309–316](../../logs/20270101T210003Z.md#finite-resolution-with-arbitrary-correlations) `b1ded23d146d90b6ad36dd28908b0892b296569f03650bad1544a4d77650e0a1`.
* **Separate evidence:** [2 January 11:00, A15.17as–au](../../logs/20270102T110003Z.md#sharp-noise-floor-for-a-finite-ball), **first 4,514 bytes only**, `7aeeed21c5e175e324df4b3ad18cf1518e4dce8f3851de1081224e28f12883e8`, recomputed from the supplied review copy. This file was absent from the original checkout. No later content, evidence code or private proof service used.

| Symbols | Meaning in this report, in order |
|:--|:--|
| $G,T^Q,S_{\rm cl},G_N,\ell_P$ | Einstein tensor (total), model (1), residual $G-T^Q$, Newton constant, Planck length |
| $t,a,H,\eta,\lambda$ | Cosmic time, radius, $\dot a/a$, conformal time, affine clock $d\lambda=a\,dt$ |
| $\sigma,s,r,d,K_r,m_r$ | $\sqrt{-\alpha},t/\sigma,\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r)$ |
| $h,p,q,j_0,U,D,E,A$ | $\sigma H$, successive three $s$ derivatives, $\sigma^2/a^2,h^2-U,p+U,2D+E$ |
| $L,F,V,f,F_{\rm eff}$ | Constraint and evolution (7), auxiliary function (9), metric derivative $1+2A$, null multiplier $f+2rD$ |
| $U_b,U_T,p_T,y_T,Z_a,w_a,v_a,I_a$ | Quartic central $U$, turn $U,p$, $p_T/U_T$, $1/U,(\log a)_\eta,(w_a)_\eta$, bias (20) |
| $\kappa,U_c,N_c,Z_c$ | Squared limiting $h$ in (22), central $U$ there, their sum, $\operatorname{sech}^2(\sqrt\kappa s)$ |
| $z,\bar\alpha,\bar d,\bar m,\omega,\mathcal Q$ | Alternative $\bar\beta$, first coefficient, constant in original units, $\max(\lvert\bar\alpha\rvert,\lvert z\rvert)$, $\bar\alpha/z$ when $z>0$, integral ratio (27) |
| $\chi,V_\chi,T_\chi,J_\chi,L_\chi,g_\chi$ | $a\varphi$, summed added variances of value, conformal derivative, spatial gradient (traced), $V_\chi-T_\chi-J_\chi$, $f_g-W_\varphi$ |
| $u_\chi,b_\chi,w,\xi,\Phi_w$ | $K_r/(3-r),8(z+r)/[K_r(3-r)]$, product frequency $1-\delta$, unit hyperbolic distance, $\sinh(w\xi)/(w\sinh\xi)$ |
| $n,M_\chi,M_G,M_s,Q_0,Q_1,Q_2$ | Scalar count, smeared displacement, Einstein and assigned density means in Appendix A units, variance coefficients in increasing order of strength |
| $B,\gamma,\pi_i,k$ | One-species quadratic operator for the full load, magnitude of its sole negative eigenvalue, descending positives padded by zeros, span dimension of placed negative directions |
| $R_s,T_1,T_2,x,A_s,u_s$ | Ball radius, two values of $\cosh^2(\eta/2)$, $\operatorname{sech}^2(\xi/2)$, $\sinh^2 R_s$, $1/(1+A_s)$ |

**Editorial check.** The abstract specifies the increment, not a singular total kernel; the fixed-parameter restriction, no decay versus mere decay versus exponential decay in unit distance, and the smooth concentration limit are now explicit. The previous $\xi,\mu,\delta$ conflicts are fixed at lines 70, 271, 393–407. In Appendix A keep the numerical half-frequency example separate from the general spectral result: $0<w<1$ is essential for the infinite-tail assertion and strict improvement. For $w=1$ the evaluation space is one-dimensional and the independent lower bound $2/n$ already holds with equality.

## 2. Dynamics, geometry and failed extensions

**Metric to field equation.** In $-+++$ at $\sigma=1$ the spatial sections have curvature $-U$. The orthonormal covariant Ricci entries are $-3(D+E),3D+E$ (spatial multiplicity three), scalar Hessian entries $6A'',-6hA'$ with primes in $s$. Raising one index flips the temporal sign. In density and null-sum order I get
$$
 H^{(1)}=(-36hA'+18AE,12(A''-hA')+24AE),\qquad H^{(3)}=(-3D^2,4DE).
$$
Thus $\sigma^2(\rho_{\rm cl},\rho_{\rm cl}+P_{\rm cl})=(3L,-2(j_0-F))$. Differentiation gives $L'=2h(j_0-F)$; (10) off shell gains $2(j_0-F)$. Keeping $j_0$ free matters: the static trajectory at $U_b$ solves the constraint but needs $j_0=2d+U_b>0$ in the evolution. §8 starts from a different coordinate metric and checks all components, the invariant and both conformal identities. The paper's 540 substitutions also suffice at its separate degrees.

**Entry and ends.** $K_r U_b^2-U_b=d>0$ gives $K_r U_b>1$. Reversal of $s,h,q$ preserves the flow; uniqueness gives even radius and relative quartic coefficient $(2d+U_b)/24$ in $s$. Only $d=r$ puts $U_b=1$. Once $h>0$ and $U\le U_0<U_b$, (14) gives $hV\ge p^2+h^2+rh^4/3+(U_b-U_0)d/U_b$. A first return to zero is impossible. The completed square in (10) bounds $V$ above on finite horizons, then its definition bounds $q$; the clamp cannot hit its boundary. The log estimate integrates against $-U'$ **before** assuming exponential decay; it bounds $V$ and gives $h$ a positive floor. Integrating the square now yields $p\in L^2$; bounded $q,q'$ give $p,q\to0$ by uniform continuity and the fixed-sign interval test. Thus $h_*^2+rh_*^4=d$ on the outward tail. Eliminating $q$ only there yields the eigenvalue $-2h_*$ and quadratic $\mu_*^2+3h_*\mu_*+1+2rh_*^2$. Exponential stability, allowing Jordan factors, gives integrable rate error and a true radius equivalent.

Both outward entries persist on the smooth constraint ($L_U=2K_r U_b-1>0$). Displace to $p=+\epsilon,h=q=0$ before shrinking to a one-bounce neighborhood: $q'>0$ there keeps $p$ positive centrally. With $p=-\epsilon$ the signs force three zeros, not four by Rolle; the outer slopes are positive. This disproves stability of the degenerate count, not homogeneous openness around displaced data. Even on the optimizer, $q=-1/\epsilon$ gives $h(\epsilon\theta)/\epsilon\to p_T\theta-\theta^2/2$ with a transverse descending zero. This regular strip extends; nothing follows about its maximal ends.

**Theorem 2.** I obtain $Z_a^{-2}(I_a)_\eta=2L+U+h^2+j_0-F$ and (20a) with $L$ instead of $d$. Reconstruction gives $(L-d)'=-4h(L-d)$ with no division by $v_a$ or $w_a$. Until entry, bounded $U$ and $h\max(V,0)$ in (9) prevent finite escape; then (10) bounds $V$ below too. Through three, $Z_a<K_r\le4$ makes $w_a=1$ sufficient by (20a). Through one the lower forcing $2d+U_b-rU_b^2/2$ is positive. At a first zero of the cosine-weighted derivative numerator of $(A+U_b)/\cos s$ its derivative is positive; the forced $Z_a$ oscillator crosses by $\pi/(2\sqrt{2U_b})<\pi/2$ unless speed one intervenes. For $1\le r\le3$, $y_T<1$ requires gain at most $y_T^2\log(2)/2<2y_T/3$, supplied by the sine half-wave. For $y_T\ge1$, $(I_a-Z_a)_\eta\ge0$ gives the polynomial minorant for $v_a^2$ with quadratic coefficient $2r-2-Z_a(0)>r-3+y_T^2\ge-1$. These tests use the favorable orientation $q(0)\ge0$.

The turn square gives the ceiling $-\sqrt{4rd+r/K_r}$ at $U_T=p_T+1/(2K_r)$, $rp_T^2=d+1/(4K_r)$, $p_T>0$. Above three with zero skew, $v_a\ge y_T>1/2$, $v_a^2\le1+6K_rw_a^2$ to the stop; speed one would cost at least $1/(1+\sqrt{1+6K_r})>1/(4r)$, more than required. This proves all-ratio **attainment**, not an orbit floor. The mixed test has strict infimum $12/11$: for $|y_T|<1$ its reciprocal is strictly below $(1+y_T)/6+1/\max(3|y_T|,|2-y_T|)$, maximized at $1/2$; outside, cost exceeds three. $r=2,y_T=1/2,d\downarrow0$ approaches it on complete examples, not by setting $d=0$.

**Whole product.** $e^{-x_{\rm hor}}$ takes every positive height in the half-space. Along the vertical line $\eta-x_{\rm hor}$ is constant, whereas on absolutely continuous future timelike competitors it strictly increases. This tests every segment on the full slice. The conformal speed bound and spatial completeness give interior-time endpoints and compact diamonds. A larger Minkowski wedge extends the conformal image only. The positive radius floor gives infinite null affine lengths and, with the parallel spatial momentum $a^2dZ/d\lambda$, bounded time and spatial speeds on every finite affine interval, including spacelike turns. Compactness and ODE continuation give all-geodesic completeness; only then use [9]. In (4) the integral of $-2(\dot H+a^{-2})/a$ is absolutely convergent and the two boundary terms $H/a$ vanish separately. The same geometry applies to (22) and the Einstein-fluid product. Time cuts at regular endpoints retain segment achronality but not completeness or inextendibility. No lens, hemisphere, extra boundary identification or residual sign repair by excision.

**Theorem 3.** The zero-radius polynomial oval is not a spacetime. Its positive squared-amplitude root is simple and $v_a^2=8r/3$ at unit speed. Fixed-window continuity proves arbitrarily many recrossings, not a trapped orbit. In (32) both moving extreme roots translate with derivative $1/D_0$ at zero bias; after substitution the differentiated numerator is $b_0-\ell_0^2\sin^2\vartheta$. Integration of the stated total derivative gives $2(2E_e-K_e)/\sqrt{b_0+\ell_0^2}$. The first three positive series terms exceed one already at $.93$, below the elliptic parameter. Thus the gain derivative is negative. The weighted section estimate controls $\sum i_n x_n$ **through the possible exit step**, so the bias-square inequality and radius bound preclude exit. For zero starting bias, $\sup i_n=O(\sqrt{x_0})$, $\sum x_n=O(\sqrt{x_0})$, $\sup x_n=O(x_0)$ justify the summed $O(x_0^{3/2})$ error. After one return the bias is strictly positive in each orientation separately; these two strict entries persist. Geometric decay is orbit-dependent.

Summable phase and log-gain errors plus bounded within-return changes give $a\asymp e^{-\nu_{\rm ret}\eta}$ outward, $0<\nu_{\rm ret}<1$. Conformal duration diverges while remaining proper and affine lengths are comparable to $a,a^2$: incomplete even though the null segments are achronal. Opposite crossing neighborhoods contribute two infinite sign masses. Choosing the number of preceding full periods **before** shrinking the gain bound makes their positive bulk dominate the moving boundary in the bracket of §6.10. Thus the running integral tends to $-\infty$ but there is no signed Lebesgue integral.

The curvature bracket stays uniformly positive on small returns by compactness and the speed-one check; this excludes only $C^2$. A continuous extension onto a strict open image in a connected target gives a first timelike exit on a broken timelike path. No interior-time escape is possible. At either end $ae^\eta\to\infty$ throughout. [24] requires a half-line. Prolong **away** from the exit; time-reversed Proposition 2.1 puts the entire open graph side before the retained Cauchy slice and the graph outside. Gluing the chart on that side is Hausdorff: a sequence with both a graph limit and a product limit at positive time at or before the slice would have two different limits in the original extension. The other open side cannot be such a limit. This gives the forbidden past extension of the auxiliary product. No proper-map assumption, monotone radius or global equality of graph and boundary is needed.

## 3. Trace, physical scales and energy conditions

**Identification.** Fixed constant: the end Euler invariant and central box term identify the two coefficients on a quartic geometry. Allowing a changed constant, early increments of scalar and Euler have opposite signs, late both positive; three finite rows stay independent under small perturbations. This shortcut fails at some optimizing simple minima. For a second triple, $D$ varies, constant $A$ is impossible and $D(A-D)=\kappa A+\kappa_0$. With $y_c=D-\kappa,k_c=\kappa^2+\kappa_0$, differentiation gives $y_c^2-k_c=M_c U^2$ with nonzero constant $M_c$ without dividing by $y_c$. On a varying subinterval the coefficient of $U$ in $A''+3hA'$ is $12k_c(y_c^2-k_c)^2/y_c^5$. Nonzero $k_c$ forces a rational square with simple complex roots. Hence $D+E=\kappa$ globally. At the minimum $\kappa=p>0$ (zero would force staticity). Substituting the resulting cosh radius in $L$ gives the two factors $2\kappa(1-r)-1$ and $rN_c+U_c-3\kappa$, recovering (22). Conversely the density is constant and evolution follows away from the center, then by continuity there. Its $U_c-p=1/K_r$ is not the optimizing offset.

I obtain $\bar\alpha=z+r-1$, $\bar d=\kappa-z\kappa^2$, and extra scaled density $-3(1-r)(z+r)E^2$; only $z=-r$ removes it. The fifth/third sech moment ratio is $3/4$, giving $\mathcal Q=(1-2r-3z)/K_r$. For $z>0$ the common floor is $\min((3r-1+2z)/K_r,3(1-z/(1-r)))$, maximized at $z/(1-r)=4/(5+r)$ with value $3K_r/(5+r)$. Positive floor and positive ratio give precisely (28), with floor below $1/3$. At zero Euler the two central values coincide and both tests require $1/3<r<1/2$. For $z<0$ use the smaller central null coefficient; $r=1/2,z=-1/20$ gives $(\bar d,\widetilde f(0),\widetilde F_{\rm eff}(0),\mathcal Q)=(21/20,4/15,1/10,1/10)$. This defeats a sign-free reading.

**Dictionary.** With $\hbar=c_{\rm light}=1,\ell_P^2=G_N$, physical stresses are multiplied by $8\pi G_N$. For real conformal scalars, massless Dirac fermions (half per Weyl/Majorana) and Maxwell fields,
$$
 N_E=n+11n_D+62n_v,\qquad
 (\alpha,\beta)=\frac{G_N}{360\pi}(n+6n_D+\chi_{\rm vec}n_v,N_E)+(-96\pi G_N\zeta,0).
$$
The vector box weight is $-18$ for the quoted point-splitting/zeta convention and $+12$ dimensional. Inverse-metric variation of the full Lorentzian $+\zeta\int\sqrt{-g}R^2$ gives $-\zeta H^{(1)}$ per volume; physical trace shift $-12\zeta\Box R$. Half the action halves the shift; continuation gives $\zeta_E=-\zeta$. The original gravity-side square coefficient $-\alpha/6$ is positive. No nonempty such inventory flips the Euler sign. Matching **magnitude only** gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$, $\ell_P^2(|R_b|,\Lambda)=(2160\pi rU_b,1080\pi rd)/N_E$ for quartic data; $N_E=r=d=1$ gives $0.0297\ell_P$ and curvature about $6786$ in Planck units. At fixed $\Lambda$, substituting the classical vacuum gives $H^2=a^{-2}+\Lambda/3+\beta(\Lambda/3)^2$ to first order, no turn in its small-shift regime.

On positive matches $\omega\le1/2$, or $n+n_D\le98n_v$ or $38n_v$ before shifts. In Planck units $H_\infty^2,\widetilde\Lambda$ are $180\pi/[N_E(1-\omega)]$, $270\pi(1-2\omega)/[N_E(1-\omega)^2]$. One $-18$ vector gives $9\pi/4$ in the first. The radiation cost increases strictly from $16/3$ to $12(1-\omega)$, neither attained. Given [3]'s (12), $(6n+51n_D)/(n+11n_D)>16/3$ iff $2n>23n_D$, and never exceeds six, missing the strict $480/49$ threshold in (28). At zero box six requires $r=3-2\sqrt2$ **plus** $3/(4\widetilde\beta)$ in the cosmological constant. Retuning at fixed six gives $\omega=(6r-r^2-1)/(8r)$ and $\zeta=n(1-\omega)/(34560\pi^2)$. This calculation does not cure the source discrepancy in §6.

**Simultaneous diagnostic.** The comoving frame sectional maximum is $\max(|D|,|D+E|)/\sigma^2$. Use active area $\sigma^2 m_r$ (or $\sigma^2\bar m$ in the alternatives) and compare scalar amplitude and the first and second time derivatives **at once**, without division at zeros. At a turn $A=p-U,A'=q,A''=-F_{\rm eff}E$. If $6m_r|A|\le1$, $m_r U>1/2$, $m_r E>5/6$ and $-F_{\rm eff}\ge rU=1+2A+(A^2+d)/U>2/3$. Thus $m_r|A''|>5/9>|A|$. Independently the first inequality on derivatives would propagate any scalar zero identically by Grönwall. These are local-law exclusions, not a general slow-variation theorem.

| Geometry | Scalar amplitude; second relative cost in active units | Coefficient control |
|:--|:--|:--|
| Quartic | $6m_rU_b>3$; $m_r(1+2d/U_b)$; variation time $\sigma/\sqrt{1+2d/U_b}$ | Minima between respective centers $1-2U_b,1-2K_rU_b$ and these minus $2\sup\lvert p\rvert$; both cross when tuned |
| Simple, displaced, multiple, adverse skew | $6m_r\lvert p-U\rvert$; $m_r\lvert F_{\rm eff}E/(p-U)\rvert$ when defined; first numerator $\sqrt{m_r}\lvert q\rvert$ unbounded in skew limit | Lower estimates use $\sup U$; skew strip limits $1+2(p_T-\theta_1-U_T)$ and that minus $2rU_T$, only there |
| Optimizer; mixed limiting sequence | $3m_r/K_r,2m_r(1+4K_rd+rp_T)$; $24/11,54/11$ in limit | Turn pairs $(r/K_r,-2rp_T)$; $(1-U,1-5U)$, not necessarily orbit minima |
| Shrinking many-turn data | $6m_r U_T(y_T-1)$ and $m_r(-F_{\rm eff})(1+y_T)/(y_T-1)$ diverge at small symmetric starts | Both coefficients unbounded below on trapped orbits |
| Original (22) | $6/K_r$; $8\kappa^2$ centrally | Exact minima $((r-1)/K_r,-2\kappa)$ |
| Alternative (22) | $6\bar m/K_r$ centrally, $12\bar m\kappa\ge3$ in tail; $8\bar m\kappa^2>1$ centrally; signed example $33/5,22/5$ for latter two | (26) or signed test; at $(1/3,1/12)$ floor $1/8$, $\mathcal Q=1/16$, but $\min f_g=0$ and assigned share $3/4$ |
| Einstein plus negative radiation | $R=4\Lambda$ constant, no active correction scale | Both coefficients one |

Symmetric first rates vanish centrally. On (22), maximizing derivatives of $Z_c$ gives separate global $Y$ ratios $4\sqrt{\bar m\kappa}/(3\sqrt3),2\bar m\kappa$ (replace $\bar m$ by one originally). On the quartic branch $E$ has a strict local minimum centrally, not the global denominator. §8 reproduces the scale of §6.3's grid diagnostics in other coordinates: $1.73653,(1.13235,3.48669),-3$ at one and $-15.19030$ at 100 are **samples**, not bounds.

**Pointwise ledger.** N fails somewhere, Y passes, S saturates, ? unspecified. Test $\rho+P$, also $\rho$, then $\rho\ge|P|$ for DEC, and null plus $\rho+3P$ for SEC. Each row applies separately to its listed tensors.

| Tensor | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Original residual or any isolated positive constant | S | Y | Y | N |
| Zero constant, absent correction, invariant zero-load stress difference | S | Y | Y | Y |
| Original $G,T^Q$, either signed correction, either bare tensor on the claimed bounces, strips and traps | N | N | N | N |
| Einstein comparison total, radiation, residual against no model | N | N | N | N |
| Matched $G$, negative radiation, residual, local, local plus radiation, nonzero signed third | N | N | N | N |
| Matched first for $\bar\alpha<0$, or $\bar\alpha>0,r>1/3$ | N | N | N | N |
| Matched first for $\bar\alpha>0,r\le1/3$; equal-weight $Q_s$ including a conditionally calibrated reference | Y | Y | Y | N |
| Assigned $Q_s+$ radiation, whole-load difference, finite square as source, residual against that assignment, isolated $W_\varphi G$ | N | N | N | N |
| Uncalibrated absolute reference/state or unspecified individual mixture stresses | ? | ? | ? | ? |

The original first null sum $-2(1+2rD)E$ in scaled units fails between increasing positive $D$ levels, or by changing $E$ on the skew strip (at equality use $D'>0$ immediately after the turn). Other original failures follow at a minimum. Matched rows cover positive sign, zero and the stated negative countertest, not arbitrary signed loads. Residual and third null sums are $-4(1-r)(z+r)E^2,-4zDE$; the local difference fails late. For the first the density, null and strong sums are $3\bar\alpha E(2\kappa-rE),4\bar\alpha E(\kappa-rE),-6\bar\alpha r E^2$. For $Q_s$ the null sum is $4z(1-r)E^2$ with a positive constant and positive radiation, after adding the load $-4r(1-r)E^2$. $W_\varphi G$ is not asserted separately conserved.

## 4. Calibration and the sharp variance theorem

**R13v10P2.** The Milne slab is causally convex by the future-set property of the cone and monotone Milne time. The multiplier in each field slot is $a_{\rm M}/a$, not its inverse. [26] handles the equation, commutator and singularity, not a stress transformation. With a single conserved local prescription, Minkowski subtraction and zero field-side finite square, [27] gives $[v_1]=(\Box R+\mathrm{Riem}^2-\mathrm{Ric}^2)/720$ and trace $[v_1]/(4\pi^2)$ per scalar. Conformal flatness and $8\pi G_N$ give the trace of $Q_s$. The difference is homogeneous isotropic traceless radiation. Interpolating the log scale on the **same** conformal interval preserves the two transported germs on their matching patches. Thus the constant vanishes first on the flat patch, by conservation on the interpolant, then by locality and conservation on the target. This is sufficient **conditionally**; independent choices of state would break the argument. It does not fix the absolute Wick square, the matter interpretation of (2) or the response.

**Spatial and time tests.** The improvement cancels the expansion terms but the spatial Laplacian vanishes only on the invariant mean. Taking both slot Laplacians on the constant spatial diagonal gives their sum $-2J_\chi$. Hence $L_\chi=-2C_{\rm rad}/(8\pi G_N)>0$, $\partial_\eta^2 V_\chi=4T_\chi+2L_\chi$, $|\partial_\eta V_\chi|\le2\sqrt{T_\chi V_\chi}\le2V_\chi$. It stays bounded on this finite slab. The minimum of the quadratic in (30) is $2/u_\chi-2u_\chi>0$, while $(\partial_\eta^2-4)V_\chi=-4J_\chi-2L_\chi$. Thus $g_\chi/Z_c$ starts negative, ends positive and is strictly convex wherever nonnegative. A horizontal first contact would be a strict local minimum; there are exactly two simple crossings without reflection symmetry.

In the sphere-pair calculation the primitive of the odd radial $j$ is even. One derivative in each radius adds $j'(0)$, two subtract $j'''(0)=V_\chi-J_\chi$. For $N_\chi$ of Appendix A, $N_\chi''=4\|Y_\chi''\|^2+2c_\chi$, $c_\chi=T_\chi+L_\chi$. The derivative of $((N_\chi')^2+4c_\chi N_\chi)/N_\chi^2$ is $2N_\chi'(N_\chi N_\chi''-(N_\chi')^2-2c_\chi N_\chi)/N_\chi^3\ge0$. Separation yields the cosh square and then the claimed kernel minorant. Hyperbolic volume cancels the squared denominator, excluding spatial $L^2$. Exponential decay requires $\sqrt{c_\chi/V_\chi}\le w$; a fixed positive rate per proper distance on all slices is impossible.

The boundary pairing is integrable for $0<w<1$, positive by the tensor-power expansion (bound negative dot products by a constant), invariant by cancellation $1+w-2+1-w=0$ at each point. The rest-frame average gives $\Phi_w$, with constant endpoint at one. Its eigenvalue $w^2-1$ fixes the product load. In (28) the upper comparison factor $b_\chi w^2/(4w^2/K_r+b_\chi)<2/7$ loses to $108/343$ from the integrated secant estimate. This proves the best minimum $3-4/K_r-b_\chi/w^2$, unattained for mere vanishing at infinity because central saturation at one forces a constant kernel. An exponential zero-load mode destroys any uniform lower floor. At $(r,z)=(1/3,7/6)$ the even average of $V_\chi/L_\chi$ is at least $1+\eta^2$, lowering the universal upper estimate by $3\eta^2/16+O(\eta^4)$ from $-27/8$. No transfer outside the joint window.

**Gaussian scope.** Smooth positive definite Gram data yield a smooth Gaussian solution by local Sobolev bounds of every order and a countable test exhaustion. Integrating symmetrized derivative products costs at most the integral of products of their norms in trace norm. For the resulting real trace-class operator, $M_\chi=\operatorname{tr}B$, $Q_2=2\operatorname{tr}(B^2)$ in the single field. Conditional on the displacement, reference odd moments vanish, so $Q_1$ is nonnegative. A random strength of mean one adds its variance times $Q_2+M_\chi^2$ to the variance, at fixed entire two-point function. The shared label can keep separated stresses correlated. This is not a claim for clustering states or a coincident quantum stress.

**R13v10P3.** For $\chi=\cosh(w\eta)\psi$ keep $-\Delta(\chi^2)/6$ in the scaled density. Projection on $\psi(o)$ gives coefficient $-w^2\Phi_w^2/2+\cosh^2(w\eta)[(\partial_\xi\Phi_w)^2-(1-w^2)\Phi_w^2]/6$. The bracket is nonpositive since $0\le-\partial_\xi\log\Phi_w\le1-w$. Total variance gives $Q_2/M_\chi^2\ge2\Phi_w(R_s)^4$ for a nonnegative mass-one test. At $(r,z,w)=(1/3,1/12,1/2)$ I find $\omega=-7$, $\zeta=n/(4320\pi^2)$, $\sigma^2=nG_N/(30\pi)$, $a(0)^2=nG_N/(45\pi)$, $C_{\rm rad}=-nG_N/(16\pi)$, $M_\chi=-n/(128\pi^2)$ and $\min g_\chi=-15/4$. Radius $.2$ and $|\eta|<.05$ give a proper radius bound $0.016832\sqrt n\ell_P$ and duration at most half that bound; sub-Planckian for one. With $x_\chi=\tan^2(\eta/\sqrt2)$, divide $3D$ and $(9/16+2E^2/3)/4-15U^2/8$ by $-15U^2/8$. The density ratios are
$$
 g_G=\tfrac{16}{15}(1+x_\chi/2-x_\chi^2/2),\qquad g_s=\tfrac45-(1+x_\chi)^2/30 .
$$
Both are positive there. Using $x_\chi<.00126$, $\cosh(.1)<1.00501$ gives strict lower bounds $1.72085,3.33530$ against $M_G^2,M_s^2$; the increment normalization gives $1.96046252$ approximately. Identical weights and one occupied species are crucial; divide by $n$ for independent equal shares, not by $n^2$.

**R13v10E1–E3, M2, P4.** At fixed summed two-time product, squared norms of the time-factor and spatial eigen-equation defects separately sum to zero, so every species and every cross pairing obey those equations. Under joint invariance each spatial entry is radial; the regular equation for the entry times $\sinh\xi$ leaves only $\Phi_w$. Coincidence fixes a positive semidefinite species matrix of trace one. Rotation preserves the summed identical stress, giving the full one-species variance times the squared matrix norm, from $1/n$ to one. Equal diagonals still allow both endpoints. Identical independent references reduce the linear term to the summed diagonal even without joint invariance.

With **each** marginal fixed to its equal share, standardizing by $\sqrt n$ realizes any joint Gram kernel by isometric placements of the one-species space and conversely. Smoothness and the equations survive bounded isometries. Assume $-\gamma$ is simple and the only negative eigenvalue. Then $\gamma>\sum_i\pi_i$ by the negative mean. Compress the averaged operator to the span of the negative directions. Each positive part kills its own negative direction and has at most $k-1$ units of projection weight there. Its trace contribution before averaging is at most $\sum_{i<k}\pi_i$. Thus the squared norm of this block costs at least $(\gamma-\sum_{i<k}\pi_i)^2/k$. In the perpendicular block, intersect each copy's first $j+k-1$ positive directions with the complement: loss is at most $k-1$, not $k$. Min-max and nonnegative trace products give cost at least $\sum_{i\ge k}\pi_i^2/n$. Drop off-block squares. Both bounds weaken at $k=n$; multiply by two. The triangle inequality gives the upper endpoint. Cyclically placing positive direction $i<n$ on the negative direction $i$ places ahead, with private tails and kernels, attains the lower endpoint. Identical placements attain the upper. Interpolate **kernels**, taking a centered Gaussian at each interpolation; continuity of the paired variance fills the interval. No mixture argument is needed.

For rotational nonnegative tests, a direction annihilating the central value has zero mean on every sphere by the radial equation. The angular eigenvalue two supplies strict positivity since $2/\sinh^2 R_s>1+2w^2$ and $\cosh^2(w\eta)\ge1$. A mode vanishing throughout an open annulus vanishes by the spherical harmonic ODEs. Negative trace therefore forces exactly one negative direction. Finite dimension would make a covariance section on a sphere a zonal polynomial, impossible by the cosine rule and analytic continuation of the decaying, nonzero $\Phi_w(\operatorname{arcosh} x)$ for $x>1$. With $m_0=\gamma-\sum_i\pi_i>0$, $s_n=\sum_{i\ge n}\pi_i$, the gap above $2/n$ in relative variance is exactly $2(2m_0s_n+s_n^2+\sum_{i\ge n}\pi_i^2)/(nm_0^2)>0$. Not uniform under concentration.

At the event the standardized signed weights are $(-d_w,c_w,c_w,c_w)$ with $d_w=1+2w^2,c_w=(1-w^2)/3$. Their sum is $-3w^2$. Substitution gives $2([d_w-(m_s-1)c_w]^2+(4-m_s)c_w^2)/(9nw^4)$ for $m_s=\min(n,4)$. Isometrically restoring all orthogonal regression remainders preserves whole kernels. At $w=1/2$ my exact cyclic sums give $26/3,3,34/27,1/2$ for counts one through four, and $2/n$ thereafter. Even allowing couplings to vary with resolution cannot exploit a hidden order of limits for this smooth term: the trace-norm difference between the smeared and event operators is bounded by the largest one-copy trace-norm difference on the shrinking support, uniformly over placements. Only $Q_2$ goes to a point.

**R13v11M1 — angular countertest, not a draft error.** Two disjoint tiny smooth spots in an arbitrarily small ball can give at least two negative directions. Take distinct points on a geodesic at time zero, $w=1/2$, and write $c_0=\operatorname{sech}(\xi/2)$. For the unit variance spatial process, take normalized sums/differences of values and opposite-parity sums/differences of longitudinal derivatives. The two Gram blocks have determinants
$$
 (1\pm c_0)(1/4\pm c_0'')-(c_0')^2=(1-c_0^2)(1\pm c_0)^2/4>0
$$
(primes in separation). The two conditioned value representers after removing the longitudinal derivatives span a plane with independent value data and zero longitudinal derivatives at both points. Transverse derivatives vanish by rotations about the geodesic. The average of the two event forms is strictly negative on that plane, persisting for small smooth nonnegative spacetime spots by continuity. Thus even at radius $.2$ the spectral hypothesis is **not** automatic without symmetry. This does not contradict the angularly unrestricted one-species test bound.

## 5. Separate audit of A15.17as–au — not v11 or Lean

**R13v10E4 / A15.17ar.** The earlier large-shell countertest survives: two points in shells beyond $R_s$ have $\cosh\xi\ge1+\sinh^2 R_s(1-\cos\theta)$. At fixed $0<w<1$ the covariance and gradient derivatives are $O(e^{-(1-w)\xi})$ away from coincidence, bounded through coincidence. Pairing squares this decay; the angular average of $(1+A_s(1-\cos\theta))^{-2(1-w)}$ tends to zero, logarithm over $2A_s$ at half frequency. Keep time in a fixed compact interval. The normalized mean stays fixed. Thus no radius-independent positive lower bound follows.

**R13v11E1 / A15.17as — supported.** One centered real Gaussian product only, $w=1/2$, fixed full load and nonnegative smooth mass-one test of $a^4$ times improved density. Write $g$ for the unit-variance spatial field in this section. Dividing by $|M_\chi|$ gives $4T_1|\nabla g|^2/3-(1+T_1)g^2$. In parallel frames the longitudinal gradient covariance is $-\Phi_{1/2}''$, the two transverse ones $-\Phi_{1/2}'/\sinh\xi$ by two endpoint derivatives of the cosine rule. Their squares are $x(1-2x)^2/16,x^3/16,x^3/16$, respectively. Each mixed value-gradient squared norm is $x(1-x)/4$. Twice the weighted sum (connected Gaussian pairing) is
$$
 K(T_1,T_2,\xi)=\tfrac{2x}{9}[9+(6+3x)(T_1+T_2)+(4+2x+6x^2)T_1T_2].
$$
Strict time-factor monotonicity permits projection to time zero even for asymmetric tests, **not** signed tests. At coincident spatial points and zero time the value is $26/3$.

**R13v11E2 / A15.17at — supported.** I used the equilibrium potential instead of assuming the extremizer radial. For the zero-time kernel $K_0=2(25x+8x^2+6x^3)/9$, direct radial differentiation gives $9\Delta K_0/2=-25x-25x^2/2-6x^3-45x^4<0$. There is no contact singularity. Let $\nu$ be uniform measure on the sphere of radius $R_s$. Its potential is radial, has zero central flux and strictly negative Laplacian. Integrating the flux shows it decreases strictly to the boundary. For any probability $\rho$ on the closed ball, the excess energy is the nonnegative kernel energy of $\rho-\nu$ (covariance positivity) plus twice the integral against $\rho$ of the potential above its boundary value. This also proves strict loss for any interior mass without a symmetry hypothesis. Shell pairs have $x=(1+A_s t_s)^{-1}$ with $t_s$ uniform on $[0,1]$. Thus
$$
 \inf Q_2/M_\chi^2=\tfrac29[25\log(1+A_s)/A_s+8u_s+3u_s(1+u_s)].
$$
Smooth interior shells shrinking in time to zero approach it since zero is interior to the allowed interval; smooth tests cannot attain it. Limits are $26/3$ as $R_s\downarrow0$ and equivalent $(400/9)R_s e^{-2R_s}$ at infinity.

**R13v11E3 / A15.17au — supported as stated.** At $.2$ I obtain $8.410860284$, and at the specified $(r,z)$ and time cut, $7.383129737,14.309592165$ using the separate squared maxima of $g_G,g_s$. These are rounded evaluations, not strict inequalities at rounded digits. The second is sharp by the same zero-time shells; the first is conservative. Independent equal shares divide each result by their count, not arbitrary cross couplings.

**R13v11M2 — independent sharpening of the first denominator only.** Reweight the probability by $g_G$ and renormalize. This bijects the smooth test class with itself and replaces $K$ by $K/(g_G(\eta)g_G(\eta'))$. At fixed $T_2,x$, $\partial_{T_1}\log K\le2/3$: compare the coefficients of $1,T_2$ separately using $T_1\ge1$, $6\le6+3x\le9$, $4+2x+6x^2\le12$. In contrast, with $t_g=\tan^2(\eta/\sqrt2)$ and $T_1=\cosh^2(\eta/2)$,
$$
 \partial_{T_1}\log g_G=\frac{(1-2t_g)\sqrt{2t_g}(1+t_g)}{\sinh|\eta|\,(1+t_g/2-t_g^2/2)}>0.99
$$
for $|\eta|\le.05$ by $t_g<.00126$, $\sqrt{2t_g}\ge|\eta|$, $\sinh|\eta|/|\eta|<1.001$, extending at zero. Thus the normalized kernel decreases to the **time boundary**, not zero. At $T_1=T_2=y=\cosh^2(.025)$ its unnormalized polynomial coefficients after dropping $2/9$ are $(3+2y)^2,6y+2y^2,6y^2$ in degrees one through three. The Laplacian has all coefficients negative (the cubic one is $-18y+12y^2<0$). The same potential proof and smooth approximations from inside now give the sharp geometric ratio
$$
 \frac{2}{9g_G(.05)^2}\left[(3+2y)^2\frac{\log(1+A_s)}{A_s}+(6y+2y^2)u_s+3y^2u_s(1+u_s)\right]\simeq7.388072194.
$$
This extra calculation is not a correction to a claimed sharp denominator and does not compare absolute reference noise or metric perturbations.

## 6. Primary equations and source gaps

I opened the following texts at the cited locations. The historical issue below concerns conversion of one printed equation into another, not the all-component reduction.

* **R13v11L1 — qualify the [3] branch citation.** [JETP facsimile pp. 10–11](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2) SHA-256 `5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74`, inspected as images including enlarged crops. (1)–(6) use $+---$, conformal time, negative source sign, remove the first tensor and give $J_{00}=a^{-2}$. (8) indeed shows $11/(960\pi^2)$ without the scalar analogue's $a^{-2}$. The rescaling after (10) and (12) give the draft's coefficient pairs directly. But with $Y_M=180\pi a^2/G_N$, $C_M=\partial_\eta\log a$ and $(u_M,v_M)$ from (5), (12) gives $Y_M(C_M^2-1)=u_M(C_M^2-1)^2+v_M/3$. Its discriminant after division by $u_M^2$ is **$(Y_M/u_M)^2-4v_M/(3u_M)$**. I see a **plus** in (13) and $b_\sigma=4\gamma_\sigma/(3\alpha_\sigma)$ below it. At the squared turns $1,3$ from (12) and (18), the printed radicands would be $-7,-712/121$, instead of $9,784/121$. The substitution after (15) also uses a square root of that parameter. The lower quadratic root of **(12)** itself gives $C_M^2=1+v_M/(3Y_M)+O(Y_M^{-3})$ at large radius and increases from zero, giving the expanding Milne asymptote reported in (18). In §1 and ref. [3], ground the behavior in (12) and cite (18) as reported; do not imply verification of (13)–(15) as printed. Leave authoritative reconciliation of both scan issues open, not a presumed emendation or a priority claim.
* [1] [published p. 083530-2](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2) and [v2 p. 2](https://arxiv.org/pdf/2510.13971v2#page=2), theorem, n. 1, (6): nonstatic flat/open, bounded invariants and null completeness. [2] [pp. 4–6 (2.1)–(2.6), Thm 1 (3.4)–(3.5),(3.8)](https://arxiv.org/pdf/2605.18965v2#page=4) requires positive $C^2$ scale on the real axis, complete slices and both affine ends; independent-endpoint liminf, not construction or absolute convergence. [8] [Condition 1 pp. 2–3](https://arxiv.org/pdf/0705.3193v2#page=2) requires self-consistency well below Planck curvature.
* [9] [Theorem 1 p. 1](https://arxiv.org/pdf/1704.00353v4#page=1) requires time orientation, at least $C^2$, timelike completeness and global hyperbolicity. [24] [pp. 2–3 (1.1), Defs. 1.2–1.4, Thm 1.6](https://arxiv.org/pdf/2312.07443v2#page=2), [p. 6 Prop. 2.1 (2.2)–(2.3)](https://arxiv.org/pdf/2312.07443v2#page=6): complete simply connected negative slices in dimension at least two, half-line, vanishing radius, no horizon and divergent exponential product; graph inclusions suffice (§2 above).
* [5] [pp. 6,9,12,14–16 (2.1),(2.13a,b),(2.14e), M1, (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9): same expanded first, opposite third with positive density, dimensional vector weight, closed de Sitter. [10] [v1 pp. 7,12–16,18 (2.3)–(2.5),(3.3)–(3.14),(3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7): same expanded relation despite opposite inverse-variation prefactor; $\hbar\alpha_3=-\beta$ on the left, division by speed after (3.8), inverse sixth sign changes between (3.12) and (3.14). [15] [p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes Taylor selection. [16] [pp. 2–3 (6)–(9),(15a)](https://arxiv.org/pdf/0708.0411v2#page=3) assumes positive derivative, opposite scalar sign, no extra Euler term.
* [6] [pp. 2,4,7 (1)–(2),(7),(23)](https://arxiv.org/pdf/1301.5002v3#page=7): flat subtraction, type D removed, twice the raised third tensor, $\beta=G_N a_4/\pi$. [7] [pp. 3–4 (1.1), p. 10 after (3.24), pp. 18–19 (5.9),(5.11),(5.13), pp. 36–37 (C.31)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=37): $c_4=\pi^4C_T/40>0$, $1/3\le a_4/c_4\le31/18$ for the unitary parity-preserving unique-stress class; finite central charge and clustering in the higher-spin argument. [14] [pp. 6–8 n. 2, (2.3)–(2.16), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): Euclidean counts, schemes, $+12\zeta_E$ and closed continuation. Expanding (2.15) needs $3b'/b$ rather than the reciprocal in (2.14).
* [20] [pp. 2–3,5–10 (1),(4)–(7),(15)–(16),(21)–(26)](https://arxiv.org/pdf/2205.01619v3#page=9): $+---$, three spatial dimensions, pressure one third of negative density, positive constant, opposite signed radiation parameter. Substituting the cosh expression for the squared radius gives the stated first integral. Use the specific p. 9 case, not the p. 10 generalization. [18] [pp. 11–12,14 (65),(74),(83)–(84)](https://arxiv.org/pdf/2110.06662v2#page=12) and [19] [pp. 2–4 (1)–(4),(6)–(8)](https://arxiv.org/pdf/1406.3360v2#page=4): hyperbolic minus Bunch–Davies and conformal Milne infinite inverse temperature give $-1/(480\pi^2 a^4)$ per real scalar in the Milne limit, not Minkowski at inverse temperature $2\pi$.
* [22] [v1 pp. 5,7–8](https://arxiv.org/pdf/2502.02281v1#page=7) and [v2 pp. 7,9–10](https://arxiv.org/pdf/2502.02281v2#page=9), (8)–(9),(13)–(21): $+---$, unit lapse, open, no running or gauge forcing. $\alpha=8\pi G_N c_{\rm an}$, $\beta=-16\pi G_N b_{\rm an}$. Expand (16) before setting $c_{\rm an}=0$ (18 scalars plus one vector, Euler count 80). Completing (20) adds $3(2b_{\rm an}-c_{\rm an})/a^4$, so $\rho_{r0}=12(c_{\rm an}-2b_{\rm an})$ for zero extra load. Direct $\partial_t+4H$ gives **minus** $HT_j$ for the gravity sectors unlike (18); the cross term contributes $-12(2b_{\rm an}+c_{\rm an})H(\dot H+H^2)/a^2$. Volume is not a clock at a turn. [23] [v2 pp. 6–8](https://arxiv.org/pdf/2012.10554v2#page=7), [journal pp. 5–6](https://inspirehep.net/files/26a6c50eda60a68ddd4797b3d57fda63#page=5), (16)–(26): opposite trace, plus in (22), no radiation quarter. The first line of (24) has twice the curvature factor inside the Euler bracket; the last loses $-6b_{\rm an}H^2/a^2$ in open units, not generally radiation.
* [21] [pp. 3–5 n. 2, (5)–(9), after (14)](https://arxiv.org/pdf/0708.2450v2#page=4): smooth difference, positive timelike norm and minus Einstein term in (7) versus plus here. [26] [pp. 3–4 Def. 1.1, pp. 6–9 (1)–(3), Lemmas 2.1–2.4, p. 14 (9)](https://arxiv.org/pdf/0806.0803v2#page=6): causal image, weights one and three, curvature freedom before conformal covariance. [27] [pp. 15–16 (67)–(69),(76)–(78)](https://arxiv.org/pdf/2612.37425v1#page=15): $I=-H^{(1)}$, Weyl variation zero here, state-dependent trace zero in this limit. No transport of closed-mode dynamics.
* [25] [§II p. 3 (2)–(3)](https://arxiv.org/pdf/1901.11181v2#page=3): same spatial factor, different time dependence. [28] [pp. 10–11 (9)](https://arxiv.org/pdf/1304.5645v1#page=10): supplementary $iw$, trivial $i$, not just principal frequencies. [29] [pp. 9–10 (3.12)–(3.17)](https://arxiv.org/pdf/gr-qc/0010019v2#page=9): centered anticommutator eight times the noise kernel, identical real smeared variance four times it; pair only inside Gaussian components.
* **Unchecked originals.** [17 erratum p. 2695 lower notice](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) is about the lower integration limit and finite **probability** after (3.3), not identification of a turn threshold. Anonymous APS full-text and journal routes returned 401 for [17 original](https://doi.org/10.1103/PhysRevD.28.271), [4](https://doi.org/10.1103/PhysRevD.29.615), [12](https://doi.org/10.1103/PhysRevD.20.1757), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [10 journal](https://doi.org/10.1103/PhysRevD.47.1339). [11](https://doi.org/10.1016/0370-2693%2880%2990670-X) HTML and PDF 403, [13](https://doi.org/10.1143/PTP.75.845) 403, [22 chapter](https://doi.org/10.1007/978-3-032-15703-4_6) HTML even on PDF route. No inference from abstracts or inaccessible originals.

## 7. Public proof audit and request ledger

I fetched all nine [immutable public files](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) anonymously. They equal the original checkout bytes. All seven inputs independently match [SHA256SUMS](../proofs/anec-m2gh-u3-all/SHA256SUMS) and the [receipt map](../proofs/anec-m2gh-u3-all/receipts.json) `436431f32af8`. This is static inspection, not execution or live project status.

* [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all/Challenge.lean) `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`: lines 18–64 fix derivatives, contraction, Hessian and (1); comments prove neither variation sign nor realization. 103–134 require an affine real line, nowhere-zero null tangent, absolutely continuous timelike competitors and total integral. 158–191: smooth Lorentz signature, inverse time sign, conservation, every component, explicit integrability. 199–237,245–271: positive conformal factor on domain, null/causal tests on conserved residual, both bounded-time endpoint properties, weak law plus **some** nonnegative constant. The flat helpers are not assumptions. The placeholder at 283 is a specification.
* [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all/src/Main.lean) `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`: first 272 lines identical; 746–747,1805–1815,1938–1973,2035–2044,2744ff,2863–2867,2961–2977,2984ff,3060–3069,3079–3087,3090–3104 implement the open metric, actual integrability and negativity, tuned dynamics and estimates, global smooth solution, both residual combinations and all-component lift with $3r/\sigma^2$ and sufficient floor $\sigma e^{-c}$. Challenge 279–282 and Main 3162–3183 match: three separately universally quantified **negations** in vacuum, weak, null order, via inclusion. Not a statement about every line, prescribed independent constant, (4)'s exact equality, Taylor parity, all-geodesic or extension properties, optimization, trapping, calibration, state or noise.
* [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) both implicit flags off, Statements imports Mathlib, [toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) Lean 4.35.0. [Manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) `01d5da5b76a3`, Lake and export HEAD agree on Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` despite input tag `v4.35.0`. All transitive names, URLs and resolved revisions agree with [upstream](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json): plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) `93672605fa63` targets only `MasterConjecture.m2gh_open_neg_all`, nanoda on; `Classical.choice`, `Quot.sound`, `propext`.
* 12 Dec 2026 UTC: creation 04:21:22 and submission 181 at 04:22:32 are reported internally in the closeout, not independently witnessed by the public receipt extracts. I decoded plain 141 finished 04:24:15 and paranoid 142 finished 04:31:15, both accepted exit zero with the same two hashes, nanoda and lean-default; 142 adds leanchecker-paranoid, lean4lean, con-leche, con-ron. Unsigned extracts, not raw logs. Historical cache and exact contemporaneous dependency contents, build warning reconciliation, checker logs and ordered pre-export edits are internal-only or missing, **not replayable from this archive**. Independent clean pinned replay remains open.
* [Public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/open-vacuum-bounce.md), raw revisions independently hashed, commit:content prefixes in order: `09bb91e9:1e4a20e6` 05:42:53 → [both proof files](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) 09:11:40 (same hashes) → `fdf8f323:2961811d` 19:14:16 → `eebfdfab:6b332b04` → `f278be8b:271442bb` → `99c279d4:5cce8daa` → `1ff1d006:cb5e0e4a` → `b4031ad3:d7e0f38b` → `2a9181dc:f373b894` → `789d0ada:a874912c` → `3c80fb89:22173563` (1 Jan 20:22:53). Reports 1–3 concern the first text, not the second; pairs 4/5 through 18/19 correspond successively to v3–v10. v11 is the review copy above, not an inferred public revision.

**Dispositions on this digest only.** Versioned short IDs inherit R13 unless marked R23. “Met” is scoped to that request, not submission approval.

| Requests | Individual checks and disposition |
|:--|:--|
| R13a; b; b.1; c; d; e | a met isotropy and geodesic flow §5; b analytical reversal and quartic jet; b.1 analytical (4); c published theorem checked; d partial archive above; e prescribed positive constant met analytically §6.1. |
| S04a/.1/.4/.5; b/.2; c/.3; d/.6, 029 | a met ODE signs, abstract costs, geometry and credit; b tuned vs prescribed separated; c relative homogeneous openness around displaced data only; d heading and raw table bar repaired. |
| R13M1/A04-M1; P1/A04-P1; P2/A04-P2 | Met joint test for free constant; fixed trace and reduction; minima distinguished from samples. |
| v3M1; M2; M3; M4; P3; P4 | Met integrable rate error; three turns; Euclidean shift; undivided zeros; positive gravity square; full vs half variation. |
| v4M1; M1a; M1b; M2; P6; v5P4 | Met expanded signs; variation prefactor; independent conservation; key after v11 renamings; positive normalization; higher-spin qualification. |
| v4E1,P7,v5M1; v4E2; E3; E4; E5,v5M2; E6 | Met symmetric attainment vs local ceiling; mixed infimum; nonuniform short test; trace exception; converse and flank zeros; radiation distinction. |
| v4L1,v5L1; v5P1; P2; P3; E1 | Scalar subtraction checked, (8) resolution open and new v11L1; mixture/retuning algebra, Planck scales, named magnitude gap and positive window met conditional on the stated inputs. |
| v5E2; E2a; v6E1; P3; v6L1; L1a | Decline importing A06d fixed-radius, fixed-load, first-correction or interpolation thresholds under a different constraint. Radiation in the residual fails NEC. Einstein precedent and distinction checked [20]. |
| v6P1; P2; v7M2; P3 | Assignment vs absolute split met; variance distinction met, actual noise/response open; finite-slab control and two simple crossings met. A15.15–16 conditional only. |
| v7M1; M3; M4; P1; P2; E1; E2 | Met adverse skew; strict open image; arbitrary running endpoints; curvature through returns; infinite opposite parts; two-ended trap; optical test and half-line localization. |
| v7P4; E3; v8M2 | Met density and cross-term comparison for named editions, proper clock, conservation and polynomial continuation; book open. |
| v3P5/A04-P5, v6P4, v7M5,P5, v8M3; R23v2P4,v3E4,v3E15,v4E8,v5E11,v6E12,v7E15,v8E9 | Method and reverse pin met in synthesis 976–1027,1200: through-one comparison, two slope cases and separate optimizer, finite vs trapped, matched negative radiation. Immutable **v8** pin, not adoption of v11. |
| v8M1,E3; M4,E1; M5,E2 | Signed boundary met including countertest; decline importing finer signed frontier and return-clock remainders, unnecessary for stated results. One-sided and joint deadlines separate from this depth theorem. |
| v8P1; P2; P3; P4; E4; E5 | Met spatial obstruction, fixed depth, subtraction, variance distinction and prescribed decay. Cross-ratio optimization and quantitative rigidity not needed for fixed-parameter attainment; no promotion. |
| v9M1; M2; P1; P2; P3; E1; E2; E3; E4 | Met abstract window; zero ordering and key; full-load scalar class; matrix and clustering; finite physical resolution. Deadline, general minimax and branch rules remain separate, not re-certified here; outside-window counterexample and trace-class displacement met. |
| v10M1; P1; P2; P3; M2; P4 | Met increment wording and local symbols; decay wording; reference calibration conditional only; three normalizations checked; sharp count formula and full marginal extension independently supported. |
| v10E1/ak; E2/al; E3/ao–aq; E4/ar | Joint invariant range met; broken-cross construction met; sharp spectral interval, rotational criterion and infinite positive tail supported; large shell countertest supported separately. |
| v11E1/as; E2/at; E3/au | Separate only: connected kernel, sharp ball infimum and denominator estimates supported (§5). New M1 angular counterexample and M2 geometric refinement are analytical checks, not manuscript or formal results. L1 source qualification open. |
| R1,S10.4,S12b; S12a,S10.5 | Partial: public bindings, definitions, order and runnable tensor check, not independent clean replay. This report covers correctness only; require independent physical relevance on identical bytes. |
| R2,S10b/.6; R3,S10.1; R4; R5; R6 | Units and scales met; no joint witness here, general question open; no lens cut; residual ledger above; no sphere excision, complete hyperbolic domain vs regular restrictions checked. |
| R7,S10a/.2; R9,S10c/.3/.10; S10d/.7; S10e/.8 | Retain one FRW synthesis with this ODE companion; cosmology, not propulsion, P05 separate, no certified pipeline claim; diagnostic labels distinct; common outline, symbols and numbered references met. |
| S11a/.1,S10.9; S11b/.1–4 | Historical originals open (§6). Preprint and fixed-constant reduction checked; journal printing open. .2a–c decline importing unused second tensor, divergence and 1992 dictionary; .2d–e no finite-lapse inference; .3–4 Jordan and closed-slice scope checked, no flat linearization or closed-state transfer. |
| R10–12,R14–19; S01–03,S05,S08 | Other manuscripts' specific requests not adjudicated or closed by this report. |
| R8,S12c | **Hold for documented human QFT-on-curved-spacetime specialist review before submission**, in addition to resolving source gaps and obtaining independent pinned replay. |

## 8. Reproducible independent calculations

I ran these four original cells in isolated Python 3.12 evaluation. Reproduce the combined block with **`python3 -`**, passing the block on standard input with assertions enabled. Standard library only, no reading files, evidence scripts, Lean, state simulation or private inputs.

1. Set $\sigma=1$ and use the Poincaré ball in spatial coordinates scaled **once** at event radius $a_0$. The spatial metric is $(a/a_0)^2(1-U|x_{\rm ball}|^2/4)^{-2}\delta_{ij}$ with $U=1/a_0^2$ held fixed in this coordinate choice. At the origin its equal spatial second derivatives are $U$; differentiate also the inverse in the connection. Contract the Riemann tensor and then differentiate the resulting homogeneous trace with dynamical $U'=-2hU$. $j_0$ is free. Integer identities; sufficient nodes for degrees $(4,2,2,1,1,1)$ in $h,p,U,q,j_0,r$ after contraction.
2. Sample (15) with $A'$ as an independent variable and step $1/1200$. Columns: ratio, sampled maximum of $|E|$, two sampled global-rate ratios, minimum metric derivative, its time, minimum null multiplier, maximum constraint drift. Floating diagnostics only; no certified extremum.
3. Check the [22] gravitational density derivative on an integer grid including zero box and zero speed, the [3] discriminants, and the two conservative finite-test normalizations.
4. At half frequency compare Wick sums on an exact rational grid (bidegree one in times, cubic in $x$); combine equal normal indices before squaring jet weights. Last rows: old and sharp-ball numbers against the three denominators, sharpened Einstein ratio and support factor, then midpoint shell averages vs formulas at zero and limiting time. Floating values are rounded, not enclosures.

```python
def ball():
 from itertools import product
 I=range(4); sign=(-1,1,1,1); pairs=list(product(I,repeat=2)); jets=entries=0
 for h,p,U in product(range(-2,3),(-2,0,3),(1,2,6)):
  def dg(i,j,t):return 2*h if i==j!=0 and t==0 else 0
  def dd(i,j,t,u):return (4*h*h+2*p if t==0 else U) if i==j!=0 and t==u else 0
  def low(i,j,k,f):return f(i,k,j)+f(i,j,k)-f(j,k,i)
  # twice connection and twice coordinate derivative
  def C(i,j,k):return sign[i]*low(i,j,k,dg)
  def dc(i,j,k,t):return sign[i]*(low(i,j,k,lambda a,b,c:dd(a,b,c,t))-dg(i,i,t)*C(i,j,k))
  def riem(i,j,k,l):
   x=2*(dc(i,j,l,k)-dc(i,j,k,l))+sum(C(i,k,m)*C(m,j,l)-C(i,l,m)*C(m,j,k) for m in I)
   assert x%4==0
   return x//4
  R4={t:riem(*t) for t in product(I,repeat=4)}
  B={(i,j):sum(R4[k,i,k,j] for k in I) for i,j in pairs}
  R=sum(sign[i]*B[i,i] for i in I);S=sum(sign[i]*sign[j]*B[i,j]**2 for i,j in pairs)
  D=h*h-U;E=p+U;A=2*D+E
  assert R==6*A and sum(sign[i]*sign[j]*sign[k]*sign[l]*x*x for (i,j,k,l),x in R4.items())==12*(D*D+(D+E)**2)
  for q,j0,r in product((-3,2),(0,5),(1,4)):
   R1=6*(4*h*p+q+2*h*U);R2=6*(4*p*p+4*h*q+j0+2*p*U-4*h*h*U)
   K={(i,j):R2*(i==j==0)-C(0,i,j)*R1//2 for i,j in pairs};box=sum(sign[i]*K[i,i] for i in I)
   L=D+r*D*D+U*U+2*U*h*h+6*h*h*p+2*h*q-p*p
   F=-(1+2*r*D)*E-3*h*q-6*p*p-2*p*U+2*U*(h*h+U)
   for i,j in pairs:
    g=sign[i]*(i==j);b=B[i,j];sq=sum(B[i,k]*sign[k]*B[k,j] for k in I)
    H1=2*(K[i,j]-g*box)+g*R**2//2-2*R*b
    H36=6*sq-4*R*b+g*(3*R*R//2-3*S)
    assert 6*b-3*R*g-H1-r*H36==(i==j)*(18*L if i==0 else -18*L-12*(j0-F))
    entries+=1
   assert 12*h*E*(1+2*r*D)+2*p*R1+2*h*R2-E*R1-R*(q-2*h*U)==12*h*(j0-F)
   W3=j0+7*h*q+4*p*p+18*h*h*p+6*h**4
   assert W3-(2*(r-1)*U-1+2*(3-r)*h*h)*(p+h*h)+2*h*h==2*L+U+h*h+j0-F
   assert 2*h*(q+4*h*p+2*h**3)==(p+h*h)**2+L+D*(4*U-1+(3-r)*D)
   jets+=1
 print('jets and entries',jets,entries)
ball()

def sample():
 # Coordinates (h,A,B=A',U), evolved by trace (15), not by the constraint
 def add(x,y,k):return tuple(a+k*b for a,b in zip(x,y))
 for r,end in ((1,10),(100,2)):
  def field(x):
   h,A,B,U=x;D=h*h-U
   return A-2*D-U,B,2*r-A-2*r*D*(A-D)-3*h*B,-2*h*U
  x=(0.,-1.,0.,1.);steps=1200;dt=1/steps;worst=0.;ff=(0.,0.);null=0.;env=[0.,0.,0.]
  for j in range(end*steps+1):
   h,A,B,U=x;D=h*h-U;E=A-2*D;v=field(x);E1=B-4*h*E;E2=v[2]-4*v[0]*E-4*h*E1
   worst=max(worst,abs(D+r*D**2+2*h*B-A*E-r));env=[max(z,abs(y)) for z,y in zip(env,(E,E1,E2))]
   ff=min(ff,(1+2*A,j*dt));null=min(null,1+2*A+2*r*D)
   if j<end*steps:
    b=field(add(x,v,dt/2));c=field(add(x,b,dt/2));d=field(add(x,c,dt))
    x=add(x,(a+2*(b0+c0)+d0 for a,b0,c0,d0 in zip(v,b,c,d)),dt/6)
  print(r,'%.5f %.5f %.5f %.5f %.5f %.5f %.3g'%(env[0],r**.5*env[1]/env[0],r*env[2]/env[0],*ff,null,worst))
sample()

def checks():
 from fractions import Fraction as F
 from itertools import product
 n=0
 for h,p,q,j,U,b,c in product(range(-2,3),(-2,0,3),(0,3),(-1,0),(1,3,5),(-1,2),(0,1)):
  rho=6*b*h**4-6*(2*b+c)*U*h*h+3*c*(p*p-2*h*q-6*h*h*p)
  der=24*b*h**3*p-12*(2*b+c)*U*h*(p-h*h)+3*c*(-2*h*j-12*h*p*p-6*h*h*q)
  trace=6*c*(j+7*h*q+4*p*p+12*h*h*p+2*U*(p+h*h))-24*b*(h*h-U)*(p+h*h)
  assert der+4*h*rho==-h*trace
  n+=1
 print('density jets',n)
 for a,g in ((F(1),F(-6)),(F(11,2),F(-51,2))):
  y=-a-g/3
  print('squared turn, discriminants',y,(y/a)**2+4*g/(3*a),(y/a)**2-4*g/(3*a))
 lower=2/F('1.00501')**4
 print('conservative cuts',float(lower/(F(16,15)*(1+F('.00126')/2))**2),float(lower/F(23,30)**2))
checks()

def correlations():
 from fractions import Fraction as F
 from math import sinh,cosh,tan,sqrt,log1p,pi
 from itertools import product
 # Wick pair sum: (field,longitudinal,transverse,transverse)
 def kernel(T,U,x):
  cc=((x,x*(1-x)/4,0,0),(x*(1-x)/4,x*(1-2*x)**2/16,0,0),(0,0,x**3/16,0),(0,0,0,x**3/16))
  def row(t):return [-1-t]+[4*t/3]*3
  return 2*sum(a*b*cc[i][j] for i,a in enumerate(row(T)) for j,b in enumerate(row(U)))
 for T,U,i in product(map(F,[1,2]),map(F,[1,3]),range(1,5)):
  x=F(i,4);assert 9*kernel(T,U,x)==2*x*(9+(6+3*x)*(T+U)+(4+2*x+6*x*x)*T*U)
 print('variance ratios: n, independent, cyclic, rank one')
 for n in range(1,7):
  def moments(mode):
   a=[0]*(4*n)
   for i in range(n):
    idx=[0,1,2,3] if mode==2 else [((i+j)%n if mode==1 and j<n else i+n*j) for j in range(4)]
    assert len(set(idx))==4
    for k,v in zip(idx,[-6,1,1,1]):a[k]+=v
   return F(2*sum(v*v for v in a),sum(a)**2)
  print(n,*(moments(i) for i in range(3)))
 A=sinh(.2)**2;u=1/(1+A);t=tan(.05/sqrt(2))**2;T=cosh(.025)**2
 G=(16/15)*(1+t/2-t*t/2);S=23/30
 def shell(y):return 2/9*((3+2*y)**2*log1p(A)/A+(6*y+2*y*y)*u+3*y*y*u*(1+u))
 def row(*vals):print(' '.join('%.9f'%z for z in vals))
 for b in (2/cosh(.1)**4,shell(1)):row(b,b/G**2,b/S**2)
 row(shell(T)/G**2,1/(5*sqrt(45*pi)*__import__('math').cos(.05/sqrt(2))))
 for y in (1,T):
  n=4096;row(sum(kernel(y,y,1/(1+A*(i+.5)/n)) for i in range(n))/n,shell(y))
correlations()
```

Observed outputs in that order:

```text
jets and entries 360 5760
1 1.73653 1.13235 3.48669 -1.00000 0.00000 -3.00000 6.45e-13
100 16.15854 215.73012 44319.11610 -15.19030 0.44833 -201.00000 1.08e-06
density jets 720
squared turn, discriminants 1 -7 9
squared turn, discriminants 3 -712/121 784/121
conservative cuts 1.7208538088903294 3.335303051268661
variance ratios: n, independent, cyclic, rank one
1 26/3 26/3 26/3
2 13/3 3 26/3
3 26/9 34/27 26/3
4 13/6 1/2 26/3
5 26/15 2/5 26/3
6 13/9 1/3 26/3
1.960462521 1.720911850 3.335380470
8.410860284 7.383129737 14.309592165
7.388072194 0.016831402
8.410860284 8.410860284
8.416490730 8.416490730
```
