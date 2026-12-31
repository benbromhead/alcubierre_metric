# A04 / R13 · Independent physical-relevance agent review of v8

<!-- review: physics f373b894fdec2d415943bd57c119f48b45a9917f1c109ad8b1a5193a17014a3d -->

## Abstract and agent verdict

**Retain as a mathematical companion; hold for submission and for any field-theory application.** I reviewed [v8](open-vacuum-bounce.md), SHA-256 `f373b894fdec2d415943bd57c119f48b45a9917f1c109ad8b1a5193a17014a3d`. The unreduced open equation with both tensor parameters negative gives a complete negative-average example at every positive ratio. The tuned waist costs $6$ in $|\alpha R|$, $1+2r$ in $|\alpha\ddot R/R|$, with coefficients $-1,-1-2r$. No vacuum turn passes the joint unit cut. For fixed $r>3,d>0$ the small symmetric turns of §6.10 lead instead to two incomplete, continuously inextendible ends. These and the conditional two crossings in §6.9 are analytical, not new chart certificates. I found no physical realization of the original sign, no residual-NEC example from the alternate radiation assignment and no implication for a measured gravitational response.

My strongest additional check: **the stipulated positive addition cannot have square-integrable equal-time spatial correlations**, even when these decay. I give a sharp tail bound, the best possible minimum of the rearranged coefficient in (28), and tests of the two separate journal proposals below. These are agent calculations, not peer review, publication claims or additions to the manuscript. Independent clean replay, missing primary evidence and an independent **human QFT-on-curved-spacetime specialist** remain required before submission.

## 1. Evidence and notation

I used the original [002](../../logs/002-six-draft-review.md) and [003](../../logs/003-review-requests.md) requests, [first report](open-vacuum-bounce.review.md), v7 `d7e0f38b0fc8` [reports 12](open-vacuum-bounce.review12.md) `24918cb80d58` and [13](open-vacuum-bounce.review13.md) `dbf4c28fb7e8`, [Dec 30 22:00](../../logs/20261230T220002Z.md) `20db7cf51802` (return, request and transfer records) and [23:00](../../logs/20261230T230002Z.md) `87dd99e09f68` (boundary chart, printed traces and synthesis). Digests here and below are SHA-256, abbreviated where unambiguous. For the independent [Dec 31 13:00 leads](../../logs/20261231T130002Z.md) I used **only bytes 1–11790**, digest `654c98fb636b24185a89d3fb83f961b4efa797d7ab670b897544fcc8c33d0d7d`. I did not consult a same-version review. Equation numbers without a source are v8's; [1]–[24] follow its [bibliography](open-vacuum-bounce.md#references), [25]–[28] are linked at use.

| Symbol | Meaning in this report |
|:--|:--|
| $G,G_N,\ell_P$ | Einstein tensor, Newton constant, Planck length ($\ell_P^2=G_N$, $\hbar=c_{\rm light}=1$) |
| $\sigma,r,d,K,m$ | $\sqrt{-\alpha},\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r)$ |
| $s,h,p,q,U$ | $t/\sigma,\sigma H,dh/ds,dp/ds,\sigma^2/a^2$ |
| $D,E,A,L$ | $h^2-U,p+U,2D+E$, constraint density (6) |
| $f,F_{\rm eff}$ | Metric derivative and null coefficient of the original law |
| $\kappa,Z_c,\bar\beta,u$ | (22)'s limiting $h^2$, squared sech, alternative Euler coefficient in $\sigma^2$ units, $K/(3-r)$ |
| $\eta,\lambda,x$ | Conformal time, affine parameter $d\lambda=a^2d\eta$, outward distance $\lvert\eta\rvert$ from the cosh waist |
| $V,T,J,\mathcal D$ | §6.9's $V_\chi,T_\chi,J_\chi$, and positive load $-2C_{\rm rad}/(8\pi G_N)$ |
| $b,P_*,g_*$ | $8(\bar\beta+r)/[K(3-r)]$, $3\sec^2(\sqrt u x)-4/K$, $f_g-W_\varphi$ |
| $R_s,C_s,\mu$ | Unit hyperbolic separation, summed equal-time added covariance, $\sqrt{(V-J)/V}$ |
| $w,v,Z,i,\xi$ | §6.10's $w_a,v_a,Z_a,I_a$, and $Z$ on the upward return section |
| $k_r,B_r,J_r,C_r$ | Minus log-gain bias derivative, bias drift weight, radius and squared-radius return integrals at the boundary oval |

## 2. Which counterexample, and at what cost?

**Source and units.** With signature $-+++$, (1) gives trace $\alpha\Box R-\beta E_4/2$. The inverse-metric derivative of the full curvature square is $-H^{(1)}$, so transferring that term to gravity gives $R-\alpha R^2/6$, **positive** square coefficient here. A full source action $+\zeta\int\sqrt{-g}R^2$ shifts $\alpha$ by $-96\pi G_N\zeta$, half that for half the action. The Euclidean coefficient changes sign on the stated continuation. It does not change the Euler weight. For real scalars, Dirac fields (half for Weyl) and Maxwell fields the box and Euler counts are $(n_s+6n_D+\chi_{\rm vec}n_v,N_E)$ times $G_N/(360\pi)$, $N_E=n_s+11n_D+62n_v$, with $\chi_{\rm vec}=-18$ or $12$. Neither finite choice nor nonempty positive counts give negative $\beta$. Matching **magnitude only** gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$, $\ell_P^2(|R_b|,\Lambda)=(2160\pi rU_b,1080\pi rd)/N_E$: for one scalar at $r=d=1$, about $0.0297,6786,3393$ respectively. Reducing Planck curvature with many fields does not suppress terms in their own units.

**Turn and derivative attack.** Equation (6) supplies evolution even at $h=0$. There $KU^2=U+p^2+d$, $A''=-F_{\rm eff}E$ (cosmic $s$ derivatives), $-F_{\rm eff}=rU+[d+(p-U)^2]/U$. If $6m|p-U|\le1$, then $mE>5/6$ and $rU=1+2(p-U)+[(p-U)^2+d]/U>2/3$. Thus $m|A''|>5/9>|A|$, including scalar zero. This kills **every** turn in (19), not just the central jet. On a sign-changing orbit even the first undivided rate bound propagates zero. It is not a bound on ratios of separate suprema of $Y$.

* Quartic: $KU_b^2-U_b=d$, amplitude $6mU_b>3$, variation length $\sigma/\sqrt{1+2d/U_b}$. Equation (18) encloses the two minima between the central values minus $2C_P$ and those central values $1-2U_b,1-2KU_b$. Positive limits force attainment. The $r=1$ samples $(1.132,3.487)$ and $r=100$ sample $\min f\simeq-15.190$ are **not** enclosures. A first-order fixed-$\Lambda$ vacuum substitution gives $H^2=a^{-2}+\Lambda/3+\beta(\Lambda/3)^2$ to that order, no turn for $|\beta|\Lambda/3\ll1$. It is not the tuned scaling limit.
* Simple and displaced: the sharp **upper** bound on $F_{\rm eff}$ at a turn is $-\sqrt{4rd+r/K}$, attained with $p>0,U-p=1/(2K)$ and globally realizable with zero skew. There $f=r/K$, scalar cost $3m/K$, second rate $2m(1+4Kd+rp)>2m$. The distinct $r=2,p=U/2$ curve has $f=1-U,F_{\rm eff}=1-5U$; the mixed cost tends to $12/11$ from above while the scalar and rate costs tend to $24/11,54/11$. Neither extremizes an orbit norm. For complete displaced orbits use (18)'s lower estimates with $\sup U$; an upper bound on a minimum is not a positive floor. On the shrinking oscillatory branch both coefficients are unbounded below and both curvature and relative second rates at minima diverge. Large negative skew alone gives $A'=-1/\epsilon$ on the initial slice, not a global endpoint diagnosis.
* Cosh: original minima $((r-1)/K,-2\kappa)$; costs $(6/K,8\kappa^2)$. For matched positive Euler sign, $\bar m=\max(|\bar\alpha|,\bar\beta)\ge(1-r)/2$, so the supremal scalar cost $12\bar m\kappa\ge3$ and central rate $8\bar m\kappa^2\ge1/(1-r)$. Even the mixed end cost is at least $6/5$. The global $Y$ ratios are $4\sqrt{\bar m\kappa}/(3\sqrt3),2\bar m\kappa$ by maximizing the sech derivatives. No simultaneous rescue. With $\omega=\widetilde\alpha/\widetilde\beta$, $\ell_P^2H_\infty^2=180\pi/[N_E(1-\omega)]$; one $-18$ vector costs $9\pi/4$. Nonnegative matched constant requires $\omega\le1/2$, i.e. $n_s+n_D\le98n_v$ or $38n_v$ before shifts. The pure Einstein-fluid comparison has both local coefficients one and no active higher-derivative length; treating zero times a norm as a controlled anomaly bounce would be misleading.

**No state by trace matching.** At a quartic minimum the Euler density vanishes but $\Box R\ne0$; the roles reverse in the limit. Even changing the constant fails by the three-time determinant of §6.2, stable under small compact-time displacements. At distant minima the separate §6.6 argument is necessary: the varying-$D$ interval and the simple complex zeros exclude a rational square unless $D+E=\kappa$; density then fixes (22). Its offset $U-p=1/K$ misses the optimizer. On this exceptional orbit (23) does not imply a pure cosmological residual: (24) leaves **negative** radiation for $\bar\beta>0$. At fixed alternative coefficients the cost rises strictly from $16/3$ to $12(1-\omega)$, endpoints excluded. With zero box term six intersects at $3-2\sqrt2$ only with the added $3/(4\widetilde\beta)$ constant; $51/11$ misses. For additive scalar/Dirac costs $(6n_s+51n_D)/(n_s+11n_D)>16/3$ iff $2n_s>23n_D$. Even allowing the independent square, (28) needs more than $480/49$, not six. This is not a lower bound on all state differences.

The two affine moments have ratio $3N_c/4$; the alternative local-to-total ratio is $(1-2r-3\bar\beta)/K$, not the assigned ratio $3r/K$. The common local floor is (26), maximized at $3K/(5+r)$, but requiring also negative local integral forces (28) and floor below $1/3$. At $(r,\bar\beta)=(1/3,1/12)$ the floor, local ratio, assigned ratio, gravity-only minimum and least central Wick cost are $1/8,1/16,3/4,0,15/16$. Neither assignment cures the original sign.

**Pointwise conditions.** Here a failure means somewhere on the stated domain; order is NEC/WEC/DEC/SEC. The original law's constant residual saturates NEC; its total and local null sums coincide. The first signed part need not fail at the waist: take an increasing positive $D$ on expansion so $-2(1+2rD)E<0$. On the short asymmetric strip use the sign change of $E$ with $D$ near $-U_T$ (if $2rU_T=1$, take the initial increase in $D$). The third part fails at the minimum. These arguments do not require a persistent negative total at maxima.

| Tensors (alternatives assume $\widetilde\Lambda\ge0$) | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Positive cosmological term in any split, including original residual | equality | yes | yes | no |
| Zero constant or identically zero correction | equality | yes | yes | yes |
| Original total, local and each signed part (also raw tensors with these positive multipliers) | no | no | no | no |
| Alternative total, radiation, residual including radiation, local, local plus radiation, Euler part | no | no | no | no |
| Alternative first part for $\bar\alpha<0$, or $\bar\alpha>0,r>1/3$ | no | no | no | no |
| Alternative first part for $\bar\alpha>0,r\le1/3$; equal-coefficient $Q_s$ | yes | yes | yes | no |
| $Q_s$ plus radiation, finite square counted as source, residual against the assigned sum | no | no | no | no |
| Einstein comparison's negative radiation and total | no | no | no | no |
| Independent absolute quantum stress without calibration | unknown | unknown | unknown | unknown |

In particular the alternative residual null sum is $-4(1-r)(\bar\beta+r)E^2$ in scaled units; the local part fails late. The signed first part has null sum $4\bar\alpha E(\kappa-rE)$ and strong combination $-6\bar\alpha rE^2$. For $Q_s$, $2\rho\ge\rho+P\ge0$ but the density tends to a positive constant while the null sum vanishes. Once radiation is assigned to it the null sum is $-4r(1-r)E^2$. Calling all these objects the same matter tensor would reverse physical conclusions.

## 3. What §6.9 establishes, and new objections

**R13v7M2, R13v7P3 / A15.17d–e — met.** The improvement from $-R\varphi^2/12$ cancels the two expansion-dependent terms in twice the scaled density. The assumed smooth positive invariant bisolution addition therefore gives $V=T+J+\mathcal D$, $|V'|\le2\sqrt{VT}\le2V$, and $V''=4T+2\mathcal D$ in conformal time. For the last step both single-slot Laplacians sum to $-2J$ because the diagonal is spatially constant. Thus $V$ is bounded on the finite slab and $V''-4V=-4J-2\mathcal D<0$. Since $g_*/Z_c=P_*-bV/\mathcal D$ and $P_*''-4P_*\ge2/u-2u>0$, strict outward crossing from negative to positive is unique and simple on each flank. A first tangency from below would require a nonpositive second derivative. This does not apply to an arbitrary difference, nor does a state-independent trace make such a difference positive.

**R13v8P1 — spatial decay is sharply limited (new analytical check).** Test the extra physical assumption of short-range correlations before using a homogeneous addition. At **each** time in the stipulated class,

$$
 C_s(R_s)\ \ge\ V\,\frac{\sinh(\mu R_s)}{\mu\sinh R_s},\qquad
 \mu^2=\frac{T+\mathcal D}{V}\in(0,1].
$$

In particular $C_s$ cannot be in $L^2(\mathbb H^3)$ about a fixed point, let alone absolutely integrable: the radial volume weight is $4\pi\sinh^2 R_s$. This is a restriction on the **addition**, not a violation of positivity on compact tests or an exclusion of every decaying kernel.

Here is a proof without assuming a normalizable spatial mode. Realize the positive covariance by Gram vectors, taking the direct sum for the summed diagonal. Sphere averages and their derivatives are valid by smoothness (or smooth compact approximations to sphere measures). Write $Y(a_s)$ for the normalized sphere average of these vectors at radius $a_s$, multiplied by $\sinh a_s$. Put $j(t_s)=\sinh(t_s)C_s(t_s)$, extended oddly. The hyperbolic cosine rule and uniform angle cosine on $[-1,1]$ give

$$
 \langle Y(a_s),Y(b_s)\rangle=\tfrac12\int_{|a_s-b_s|}^{a_s+b_s} j(t_s)\,dt_s.
$$

Here $j'(0)=V$, $j'''(0)=V+3C_s''(0)=V-J$ by the constant diagonal. With radius derivatives let $N=\|Y'\|^2$. Mixed differentiation gives $2N=j'(2a_s)+V$, $2\|Y''\|^2=j'''(2a_s)-j'''(0)$. Hence $N''=4\|Y''\|^2+2(V-J)\ge N'^2/N+2(V-J)$, $N(0)=V,N'(0)=0$; strict convexity keeps $N>0$. For any such inequality $N''\ge N'^2/N+2c_0$ with $c_0>0$, differentiating $(N'^2+4c_0N)/N^2$ shows it increases weakly on the outward side. Integration gives $N\ge N(0)\cosh^2(\sqrt{c_0/N(0)}\,a_s)$. Thus $j'(2a_s)\ge V\cosh(2\mu a_s)$, proving the bound. The product kernel in the separate crossing lead below attains it. **Action:** specify compact-test admissibility, not spatial localization or a finite-particle sector; the extra $L^2$ hypothesis would make the load impossible.

**R13v8P2 — how negative must the minimum be?** Within (28), over the assumed additions at fixed parameters, the **largest** possible $\min g_*$ is

$$
 \frac{3r-1}{K}-b=-\frac{3-2r+3r^2+8\bar\beta}{K(3-r)}<1-\sqrt3.
$$

The center gives the upper bound. The difference $3-2r+3r^2-(\sqrt3-1)K(3-r)$ is $(2+\sqrt3)(r-2\sqrt3+3)^2$; the supremum follows as $\bar\beta\downarrow0$ at that interior ratio. For attainment at fixed parameters take the spatial constant rank-one addition with profile $\sqrt{\mathcal D}\cosh\eta$. Then $g_*=3-(4/K+b\cosh^2 x)\cos^2(\sqrt u x)$. The center minimizes iff $\tan^2(\sqrt u x)\ge [b/(4/K+b)]\sinh^2 x$ throughout. Indeed $u>3/7$, $b<16/15$, $K<3/2$, so the bracket is below $2/7$. For $Q=\sec^2(\sqrt u x)$ one has $Q''=2uQ(3Q-2)\ge2u+(Q-1)$; comparison from $1,0$ gives $Q\ge1+2u(\cosh x-1)\ge(6/7)\cosh x$. Integrating the tangent derivative gives squared factor at least $108/343>2/7$. Conversely no lower bound uniform over additions exists: add independent spatial constants proportional to $e^\eta$ with arbitrarily large variance and zero load. This is a sharp **increment** test, not a lower bound on a graviton kinetic term.

**R13v8P3 — do not transfer the zero count to an absolute coefficient.** For massless conformal scalars [26, Pinamonti v2 p. 14 (9), Thm 3.1](https://arxiv.org/pdf/0806.0803v2#page=14) allows a finite multiple of $R$ in the Wick square. It cancels in the difference. In an *uncompensated absolute split*, a change by $\gamma A$ in the dimensionless subtrahend with $\gamma=3/(2\kappa)$ would give $(g_*-\gamma A)/Z_c=2/K-bV/\mathcal D$. This can be strictly negative everywhere, e.g. $r=1/3,\bar\beta=1$, or even in (28) with the zero-load addition just described. It is not a prescription to alter gravity: the remaining renormalized terms must be treated consistently. It demonstrates why two measured zeros do not follow.

I separately considered the [A15.16 splice](../../logs/20261230T070002Z.md#L38-L40). The slab in the future cone $e^\eta\mathbb H^3$ is causally convex by monotone Milne time and the future-set property. [26, pp. 4, 6–9, (1)–(3), Lemmas 2.1–2.4 and p. 12 Prop. 3.2](https://arxiv.org/pdf/0806.0803v2#page=6) supports field weight one, test weight three, the causal propagator and Hadamard transport on the image, **not** an automatic absolute stress transformation. With a locally covariant conserved flat-vacuum-zero prescription, the massless $\xi=1/6$ trace at zero finite square in [27, Kontou–Meda v1 pp. 15–16 (67)–(69),(76)–(78)](https://arxiv.org/pdf/2612.37425v1#page=15) yields $G_N(\Box R+\mathrm{Ric}^2-R^2/3)/(360\pi)$ per scalar in geometric units, not their closed mode expansion. Compare [28, Urban–Olum v2 p. 7 (28)–(32)](https://arxiv.org/pdf/0910.5925v2#page=7) from flat space, mixed weight $-4$, barred tensors $-H^{(3)},H^{(1)}$. Under those assumptions the transported reference minus $Q_s$ is conserved isotropic traceless, hence one radiation constant. A smooth splice to Milne on another time patch fixes that constant to zero by locality if both state germs are kept. This is a plausible **conditional** calibration, not certification of a shared subtraction prescription or realization of negative Euler weight. The manuscript correctly refrains from claiming either.

**R13v8P4 — even the added two-point function need not fix noise.** For a centered reference, displace by the same smooth classical solution times a random amplitude of mean zero and variance one. Symmetric signs and a standard Gaussian give identical two-point additions, hence identical crossings. For a compact smooth stress smearing whose classical contribution is $M$, the conditional mean changes by amplitude squared times $M$. Scatter of that mean is zero versus $2M^2$; the averaged within-state variance is the same because the random part of the field shift in a quadratic observable is linear in amplitude after subtracting its conditional mean. Thus even a fixed addition need not determine the full smeared variance without higher-state assumptions. Neither scatter is pointwise stress noise. Specify the state class, physical smearing, full connected stress correlator and response before any backreaction claim. R13v6P1–P2 remain physical holds, not errors in v8's conditional theorem.

## 4. Natural extensions, trapped ends and synthesis transfer

* **R13v7M1 / A15.18f — met.** With $s=\epsilon\theta,q(0)=-1/\epsilon$, $h/\epsilon\to p_T\theta-\theta^2/2$ with first derivative on the fixed strip. The downward crossing persists even at the optimum. No verdict about the maximal endpoint follows. Conversely strict entry $U<U_b,h>0$ in both outward orientations, not quartic degeneracy, is what persists near the displaced positive slope. A negative displacement makes three turns. Through $r=3$ the comparison uses the favorable forward skew and its reverse; the opposite skew is not covered on that end.
* **R13v7E1 / A15.19–19e — met.** Differentiating (31)'s constraint is regular at $v=0$; reconstruction gives $(L-d)'=-4h(L-d)$. A fixed-window sequence would not suffice. Here the period is transverse, $\mathcal B_{\rm ret}>0$ and the tilt derivative is negative: the roots translate by $1/D_0$, and in the fixed-angle integral $2E_e-K_e<0$ already from the first three positive terms against the unit constant at $0.93$. The weighted radius contraction controls $\sum i_n\xi_n$ including a first exit; monotonicity controls $\sum\xi_n$ and bounds the bias square. Shrinking first, then taking a strict positive bias entry after one cycle **in each orientation**, supports the two-ended neighborhood. No uniformity at three or classification of all larger-ratio data follows.
* **R13v7M3, R13v7P1, R13v7E2 / A15.19f,i–k — met.** For complete examples the full upper half-space is present. The conformal wedge extension is not isometric. Bounded causal speed yields Cauchy slices; $\eta-x_{\rm hor}$ increases strictly on timelike competitors. Conserved spatial momentum and the radius floor bound position and velocity on finite affine intervals for all causal types. [9, Thm 1 p. 1](https://arxiv.org/pdf/1704.00353v4#page=1) then applies (smooth, time-oriented, globally hyperbolic, timelike complete). Regular finite strips extend, preserving segment achronality. On the trapped solution the comoving and null lengths instead converge; $w^2=1$ forces $v^2=8r/3$ on the boundary oval, excluding cancellation in the scaled Kretschmann invariant. That alone only rules out $C^2$. For $C^0$ the limiting log gain and duration imply $a\asymp e^{-\nu_{\rm ret}\eta}$ with $0<\nu_{\rm ret}<1$ on either outward end, hence no particle horizon and $ae^\eta\to\infty$, not just along minima. [24, v2 pp. 2–3 (1.1), Defs 1.2–1.4, Thm 1.6; p. 6 Prop. 2.1 (2.2)–(2.3)](https://arxiv.org/pdf/2312.07443v2#page=3) requires the complete simply connected negative-curvature spatial factor, dimension at least two and a half-line. Prolonging the *other* end is essential. A broken timelike exit gives a boundary in one orientation; the reversed graph chart's identified open side is below the chosen product time $t_0$. A double limit on the graph and at $0<t\le t_0$ would contradict uniqueness of limits in the original extension. The quotient therefore transfers a timelike boundary to the auxiliary product, contradicting [24]. Strict open image is correct, not a proper map. Neither [9] nor [24] proves the chart root.
* **R13v7M4, R13v7P2 / A15.19g–h — met.** On the complete examples the two endpoint terms vanish separately and $-2Y/a$ is absolutely integrable. On the trapped ends the two signs each cost order at least $1/\xi_n$ near opposite crossings. Yet differentiating $w/Z$ leaves bulk $(1+w^2)/Z$; first choosing enough preceding whole cycles and only then bounding their log gains makes that bulk dominate the worst endpoint term on every partial cycle. Improper limit $-\infty$ in either orientation, no signed Lebesgue integral, no affine completeness, no new witness for (5).
* **R13v7M5, R13v7P5 — partial, outside this file.** The actual [synthesis](frw-anec-classification.md#L914-L927) `e394562d5e7a` identifies v7 at line 1053 and now locates the curves and trace comparison. **Line 921 still assigns the old split at $1/12$ and loss $19\pi^2/216$ to that companion.** This is [v6](https://github.com/benbromhead/alcubierre_metric/blob/1ff1d0066d3c/research/papers/open-vacuum-bounce.md), not [v7](https://github.com/benbromhead/alcubierre_metric/blob/b4031ad3e4e144b20feca814a72183dcb2949882/research/papers/open-vacuum-bounce.md) or v8. Replace by the cosine barrier through one, the two $y_T$ comparisons through three and the stopping cost above three, or pin the old argument explicitly. The line-927 finite statement remains true; the stronger endpoint analysis is separate. This also addresses R13v3P5/A04-P5, R13v6P4 and R23v2P4, v3E4/E15, v4E8, v5E11, v6E12. No map cell changes.

## 5. Primary comparisons and open sources

**R13v7P4, R13v7E3 / A15.20–20c — met for the named editions.** I opened [22 v1 pp. 5–8](https://arxiv.org/pdf/2502.02281v1#page=5) and [v2 pp. 7–10](https://arxiv.org/pdf/2502.02281v2#page=7), (8)–(10),(13)–(21). In $+---$, $k=-1,N=1,M_P^2=1/G_N$, no running masses or gauge forcing, $\alpha=8\pi G_N c_{\rm an},\beta=-16\pi G_N b_{\rm an}$. Expand products before any zero-box limit. Completing $X^2$ and the first tensor adds $3(2b_{\rm an}-c_{\rm an})a^{-4}$ to their gravitational density; (19)–(20) require $\rho_{r0}=12(c_{\rm an}-2b_{\rm an})$ here. This cannot be read from the trace. Differentiation gives **minus** $HT_j$ for $\dot\rho_j+4H\rho_j$, not (17)–(18)'s plus, already in EH and independently in HD below. Their (21) assumes flat constant rate. In [23 v2 pp. 6–8](https://arxiv.org/pdf/2012.10554v2#page=7) and [journal pp. 5–6](https://inspirehep.net/files/26a6c50eda60a68ddd4797b3d57fda63#page=5), (16)–(26), $\partial_\eta=a\partial_t$ gives opposite gravitational traces, consistent with $\rho-3P$ and the plus in (22). The first line of (24) gives $12kb_{\rm an}H^2/a^2$, the last only $6kb_{\rm an}H^2/a^2$ in the Euler piece; that mismatch is not a radiation constant. No overall quarter in (25). Do not infer an erratum or apply this reading to the unchecked chapter.

* **R13c / geometric precedent.** [1, published p. 083530-2 theorem, n. 1, (3),(6)](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2) and [v2 p. 2](https://arxiv.org/pdf/2510.13971v2#page=2): nonstatic bounded-invariant null-complete case, $d\lambda=a\,dt$. [2, pp. 4–6 (2.1)–(2.6), Thm 1 (3.4)–(3.5),(3.8)](https://arxiv.org/pdf/2605.18965v2#page=4) needs full slices, positive $C^2$ radius on the real line and two complete affine ends for its lower limit. Not a source existence result. [8, Condition 1 pp. 2–3](https://arxiv.org/pdf/0705.3193v2#page=2) requires semiclassical self-consistency in its regime, not just a chart identity.
* **Dictionary.** [6, pp. 2,4,7 (1)–(2),(7),(23)](https://arxiv.org/pdf/1301.5002v3#page=7): flat normalization, type D removed, twice the raised third tensor. [7, pp. 3–4 (1.1), p. 10 after (3.24), pp. 18–19 (5.9),(5.11),(5.13), pp. 36–37 (C.31)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=37): $c_4=\pi^4 C_T/40>0$ in addition to $1/3\le a_4/c_4\le31/18$; unitary parity-preserving unique stress, finite central charge and clustering in the higher-spin route. [14, pp. 6–8 n. 2, (2.3)–(2.16), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): both vector choices, Euclidean $+12\zeta_E$, closed continuation. (2.15) needs $3b'/b$ rather than the printed reciprocal in (2.14). [5, pp. 6,9,12,14–16 (2.1),(2.13a,b),(2.14e), M1, (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9): dimensional counts, same first, opposite third, exact closed radiation-free de Sitter, not an open minimum.
* **Dynamics.** [15, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes Taylor selection from exact evolution. [10, pp. 7,12–16,18 (2.3)–(2.5),(3.3)–(3.14),(3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7): compare expanded first, not positive variation prefactor; opposite third on left, $\hbar\alpha_3=-\beta$. Nonzero speed assumed after (3.8); the minus in (3.12) becomes a plus in (3.14). [16, pp. 2–3 (6)–(9),(15a)](https://arxiv.org/pdf/0708.0411v2#page=3) uses positive metric derivative and opposite flat scalar sign, no Euler correction. [25, Koksma pp. 2–3 (6)–(12)](https://arxiv.org/pdf/0911.2997v1#page=2) uses flat slices, and the quasi-de Sitter truncation divides by $H^2$; not a lifetime theorem here.
* **Radiation.** [3, scan pp. 10–11 (1)–(6),(8), after (10),(12)–(15),(18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2): $+---$, negative source sign, remove first term, rescale $a^2$ by $180\pi/G_N$. (12) gives the two costs above; (18) is asymptotically linear in proper time. I too see no scalar-like $a^{-2}$ in the first spinor prefactor of (8); authoritative resolution open. [18, pp. 11–12,14 (65),(74),(83)–(84)](https://arxiv.org/pdf/2110.06662v2#page=12) and [19, pp. 2–4 (1)–(4),(6)–(8)](https://arxiv.org/pdf/1406.3360v2#page=4) give $-1/(480\pi^2a^4)$ per real scalar in the specified difference/Milne limit, not the Minkowski value at inverse temperature $2\pi$. [20, pp. 2–3 (1)–(7), pp. 5–7 (15)–(16), pp. 7–10 (21)–(26) and discussion](https://arxiv.org/pdf/2205.01619v3#page=9): negative density, positive constant, three-dimensional open radiation gives $x_{\rm fl}'{}^2=x_{\rm fl}^2+1-b_{\rm fl}/x_{\rm fl}^2$ and a positive minimum, consistent with p. 9 not the blanket p. 10 sentence. [21, pp. 3–5 n. 2, (5)–(9), after (14)](https://arxiv.org/pdf/0708.2450v2#page=4) uses positive timelike norm, opposite Einstein convention and a fixed Hadamard reference for differences, not arbitrary absolute subtraction.
* **Unchecked, no priority inference.** APS full-text requests for [4](https://doi.org/10.1103/PhysRevD.29.615), [12](https://doi.org/10.1103/PhysRevD.20.1757), [17](https://doi.org/10.1103/PhysRevD.28.271), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712) and [10 journal](https://doi.org/10.1103/PhysRevD.47.1339) returned access errors; [17 erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) also inaccessible in this pass. Earlier readings are not my verification. [11](https://doi.org/10.1016/0370-2693(80)90670-X), [13](https://doi.org/10.1143/PTP.75.845) and [22 chapter](https://doi.org/10.1007/978-3-032-15703-4_6) gave HTML or denied access, not checked equation text. Do not identify Anderson's ratio with three in (31) on this evidence.

## 6. Archive boundary and inherited dispositions

I retrieved all nine [public snapshot files](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) anonymously and compared bytes with the original archive. All matched; all seven input hashes match the [receipt map](../proofs/anec-m2gh-u3-all/receipts.json) `436431f32af8`. [Challenge](../proofs/anec-m2gh-u3-all/Challenge.lean) `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2` and [Main](../proofs/anec-m2gh-u3-all/src/Main.lean) `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422` share the first 272 lines. Challenge 18–64 fixes tensor signs; 103–134 complete nonzero null tangent and AC timelike competitors; 158–191 Lorentz chart, negative inverse time entry, conservation, all components and separate **total** integrability; 199–237,245–271 domain factor, NEC/WEC, both chart endpoints and existential nonnegative constant retaining WEC. Flat and cosh helpers are not premises. Challenge 279–282 and Main 3162–3183 agree: three separate universal chart negations. Main 1938–1973,2863–2867,3090–3103 uses tuned $L=r$ and $3r/\sigma^2$. No parity, exact (4), all-geodesic extension result, arbitrary $d$, Table 2, crossing or return claim in that exported proposition.

[Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) and [manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) resolve Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` despite input `v4.35.0`; all eight other revisions agree with the [pinned upstream manifest](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) and toolchain Lean 4.35.0. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) targets only `MasterConjecture.m2gh_open_neg_all`, enables nanoda, permits `Classical.choice`, `Quot.sound`, `propext`. [Prior record](../../logs/20261230T220002Z.md#frozen-scope-and-checks), not independently authenticated: Dec 12 UTC lock 04:21:22 → proved submission 181 at 04:22:32. Receipts 141 plain and 142 paranoid finish 04:24:15 and 04:31:15, accepted exit 0 on both hashes; named kernels nanoda and Lean default, additionally leanchecker-paranoid, lean4lean, con-leche, con-ron for 142.

I hashed the seven earlier raw drafts in [public path order](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/open-vacuum-bounce.md): `1e4a20e6` → `2961811d` → `6b332b04` → `271442bb` → `5cce8daa` → `cb5e0e4a` → `d7e0f38b` → assigned v8, not present in that response. [First public proof files](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) match the hashes above and fall between v1 and v2. [Export warning](../proofs.md#L42-L55): historical dependency/cache contents, raw logs and ordered pre-export edits internal-only or missing, **not replayable from this bundle**. No proof job or clean independent replay here.

The following compact dispositions refer only to this digest. “Met” means the requested distinction or argument is present, not a release vote. The v7 items are resolved individually in §§3–5 above.

* **R13a** met §5 isotropy, constant pressure on slices and geodesic flow; **b** met §§4,7 analytic reversal and quartic Taylor; **b.1** met §§2,5,7 analytic identity; **c** met published [1]; **d / R1** partial public evidence, replay open; **e / S04b,.2** met §6.1 independently positive constant, not zero. **S04a,.1,.4,.5** met signs, numbers and separate geometry; **c,.3 / A15.18e** met displaced relative neighborhoods, not inhomogeneous stability; **d,.6 / 029** met heading, notation and table rendering.
* **R13M1/A04-M1; R13P1/A04-P1; R13P2/A04-P2/A15.1** met respectively by all-turn costs, fixed-law trace/reduction and distinction of sampled, enclosed and optimized values. **R13v3M1–M4 / A15.2–5** met: integrable late rate error, three-turn perturbation, Wick-rotation factors and distinct undivided cuts. **R13v3P3–P4 / A04-P3–4** met tensor/action signs and full/half counterterm. **A15.6,.6a** met changed constant and finite determinant. **v3P5** partial §4 above.
* **R13v4M1,.M1a,.M1b,M2** met expanded versus variational signs, direct conservation and separate Hessian/propagator/turn symbols. **L1** met [3] subtraction. **P6–P7/A04-P6–7** met two-point positivity and local versus orbit optimum. **E1–E6 / A15.7–10d** respectively superseded by all-ratio attainment; met mixed curve for all positive constants, replacement of nonuniform sign test, rational obstruction, cosh converse and conditional radiation range.
* **R13v5M1–M2 / A15.11–11e** met reverse constraint, entry and flank zeros; **L1 / A15.13a** caveat met, spinor original open. **P1–P4 / A15.13–14b** met respectively coefficient intersection, Planck and derivative tests, strict gap for only the named loads, higher-spin qualification. **E1 / A15.12–12b** met joint window. **E2,E2a; R13v6E1,P3 / A06d–.6b** separate lower-root law: decline transfer of fixed-radius, fixed-load threshold, asymptotic and interpolated-cut results. Its negative residual null sum survives even passing cuts; (17) is unavailable. No recertification of that other problem.
* **A15.15–15b** conditional addition supported, not a localized sector; **A15.16** conditional only; **A15.17,.17a** algebra met. **R13v6P1–P2 / A15.17b–c,A06d.7** caveats met, absolute response and noise open; **P4** partial §4. **L1,L1a / A06d.8** met [20]'s sign-specific case. **A15.18–18d** met directional comparison through three, fixed-window recollapse and both energy signs, distinct from new infinite-return proof.
* **R2/S10b,.6** met units, counts and finite shift; **R3/S10.1** joint failure here, general question open; **R4,R6** lens/sphere not applicable, full product and cuts checked; **R5** met §2 ledger; **R7/S10a,.2** retain one synthesis and archived ODE detail; **R9/S10c,.3,.10** mathematical cosmology, not propulsion or a process claim. **S10d,.7; S10e,.8** met distinct tests, notation and numbered sources. **S11a,.1/S10.9** open originals; **S11b,.2** actual reduction, Jordan and closed comparisons met; **.1** journal sign unchecked; **.2a–c** decline second-tensor, separate 1992 and divergence transfer absent from (1); **.2d–e** no finite-lapse conclusion from unit lapse; **.3–4** no flat linearization or closed-state transfer. Sibling requests unchanged.
* **S12a/S10.5** this role and its own run only, require independent correctness on identical bytes. **S12b/S10.4** reduction below, archive partial. **R8/S12c** hold for documented human specialist review.

## 7. Separate journal attacks — outside v8 and outside Lean

**R13v8E1 / A15.19l–o — supported at fixed $r>3,d>0$.** I tried highly skew approaches $\xi\ll i^2$, where dividing by the angle to the endpoint would be dangerous. With $v_r=\sqrt{2B_r/k_r}$, $y=v_r\sqrt\xi$, $h_r^2=i^2+y^2$, the increments $\Delta y/y=-k_r i/2+O(h_r^2)$ and $\Delta i/y^2=k_r/2+O(h_r)$ cancel to $\Delta h_r^2=O(y^2 h_r^2)$. Thus $|\Delta\log h_r|\le C\Delta i$ through first exit; the small disk bound first gives comparability, then relative error $O(h_{r,0})$ uniformly. A negative limiting bias would force increasing $y$, impossible. Reversal changes the initial bias sign. The determinant divided by the dot product gives $\Delta\theta=y[k_r/2+O(h_{r,0})]$ with $\theta=\arctan(i/y)$, retaining the factor $y$ even near the poles. Consequently the proper clock sum is proportional to the **angle**, the affine sum to the **bias**. Both sides together give $2\pi J_r/(k_r v_r)+O(h_{r,0})$ in $\sigma$ and $2C_r h_{r,0}/B_r+O(h_{r,0}^2)$ in $\sigma^2$. The partial sums have uniformly bounded accumulated errors and mesh $O(h_{r,0})$, sufficient for the sine envelope of minima only. This does not imply a limiting metric or a universal observer clock. Indeed for conserved nonzero spatial momentum $P_0$ fixed, timelike duration is $\int a^2d\eta/\sqrt{P_0^2+a^2}=(\Delta\lambda/|P_0|)[1+O(\sigma^2 h_{r,0}^2/P_0^2)]$ by the uniform within-cycle bound. It vanishes unlike comoving time. Waist-unit null energy divides by $\sigma\sqrt{\xi_0}$ and can even give diverging lengths across the family. None of these normalizations completes a member.

**R13v8E2 / A15.17f–i — supported for compact-test additions.** The one-sided bound $P_*^{-1}(b)$ follows from $V\ge\mathcal D$, attained by a shifted constant cosh mode, not on both sides by strict convexity. A zero-load exponential addition delays both zeros toward but not to the edge. For the later zero, the time-symmetrized variance obeys the comparison in §3 with $c_0=\mathcal D$; the inequality uses Cauchy–Schwarz for the **averaged covariance**, not averages of quotients. Minimize $\cosh^2(\omega_s x)/\omega_s^2$ over $0<\omega_s\le1$ by $\omega_s=\min(1,s_*/x)$, $s_*\tanh s_*=1$. Before the first intersection with $P_*/b$ both flanks cannot have crossed. Fixing the optimizer **at** that intersection gives equality there; uniqueness for that single addition precludes later intersections with the lower envelope.

I checked the proposed product kernel: radial eigenvalue $\omega_s^2-1$, $J=(1-\omega_s^2)V$, $\omega_s^2V-T=\mathcal D$. The boundary chord kernel is locally integrable since the radial power with measure is $2\omega_s-1>-1$. Positive tensor powers at damping below one pass by domination (split the two signs of the dot product). Invariance cancels each boundary scale by $1+\omega_s-2+1-\omega_s=0$; averaging at rest gives $\sinh(\omega_s R_s)/(\omega_s\sinh R_s)$. Constant limit at one. No $L^2$ eigenmode was used.

**Extra consequence of R13v8P1.** Requiring $C_s(R_s)=O(e^{-\delta R_s})$ on each slice, $0<\delta<1$, forces $\mu\le1-\delta$ and $V\ge\mathcal D/(1-\delta)^2$. The sharp one-sided bound becomes $P_*^{-1}(b/(1-\delta)^2)$; the later optimizer replaces the cap one by $1-\delta$. Use the same product kernel, time-shifted to the chosen zero for one side and even for the later one. At $\delta\ge1$ there is no such addition. An unspecified decaying profile is not the same restriction as a prescribed decay exponent.

## 8. Original reproducible calculation and observed output

I ran the following independent Python standard-library calculations in isolated eval, not code from any artifact. Each block runs separately with `python3 -I -` and the block on standard input (assertions enabled). This is not Lean or independent proof replay.

**Off-shell check of §§3 and 6.9.** Set $\sigma=8\pi G_N=1$, $\Lambda=0$ just for comparing gravitational sectors, $b_{\rm an}=r/2,c_{\rm an}=-1$. Rescale spatial coordinates by the instantaneous radius, evaluate at spatial origin with $B=1/a$. The spatial metric there comes from $(a(t)B)^2\operatorname{diag}(1,e^{2BX},e^{2BX})$ in these coordinates. `g,dg` store Christoffels and coordinate derivatives, not an assumed Ricci pair. `j` is free $q'$. The trace sign is tested before imposing any field equation. Exact integer divisions use even Ricci norm and $6\mid R$. The separate degrees after substitution in $(h,p,q,j,U,r)$ are bounded by $(4,2,1,1,2,1)$ for the tensor identities; density differentiation is an extra check, not a degree claim about arbitrary time evolution.

```python
from itertools import product
J4=range(4); sg=(-1,1,1,1); count=0
for h,p,q,j,B,r in product(range(-2,3),(-1,0,2),(0,-2),(0,3),(1,2,3),(1,3,4)):
    U=B*B
    g={}; dg={}
    for i in range(1,4):
        g[0,i,i]=g[i,i,0]=g[i,0,i]=h
        dg[0,0,i,i]=p+2*h*h
        dg[0,i,i,0]=dg[0,i,0,i]=p
        if i>1:
            g[1,i,i]=-B; g[i,1,i]=g[i,i,1]=B
            dg[1,1,i,i]=-2*U; dg[1,0,i,i]=2*B*h
    def ric(i,k):
        return sum(dg.get((a,a,i,k),0)-dg.get((k,a,i,a),0)+sum(
            g.get((a,a,t),0)*g.get((t,i,k),0)-g.get((a,k,t),0)*g.get((t,i,a),0)
            for t in J4) for a in J4)
    assert all(ric(i,k)==0 for i in J4 for k in J4 if i!=k)
    b=[ric(i,i) for i in J4]; R=sum(s*v for s,v in zip(sg,b))
    X=h*h-U; Y=p+U
    assert b==[-3*(X+Y)]+[3*X+Y]*3 and R==6*(2*X+Y)
    Rt=6*(4*h*p+q+2*h*U); Rtt=6*(4*p*p+4*h*q+j+2*p*U-4*h*h*U)
    K=[Rtt]+[-h*Rt]*3; box=sum(s*v for s,v in zip(sg,K))
    L=X+r*X**2+U**2+2*U*h*h+6*p*h*h+2*h*q-p*p
    F=-(1+2*r*X)*Y-3*h*q-6*p*p-2*p*U+2*h*h*U+2*U**2
    for s,v,k in zip(sg,b,K):
        H1=2*k-2*s*box+s*R**2//2-2*R*v
        H3=s*(v*v-sum(z*z for z in b)//2+R**2//4)-2*R*v//3
        assert 6*v-3*s*R-H1-6*r*H3==(18*L if s<0 else -18*L-12*(j-F))
    rho=3*r*h**4-6*(r-1)*U*h*h-3*(p*p-2*h*q-6*p*h*h)
    drho=12*r*h**3*p-12*(r-1)*U*h*(p-h*h)+6*h*j+18*q*h*h+36*h*p*p
    trace=-6*(j+7*h*q+4*p*p+12*h*h*p+2*U*(p+h*h))-12*r*X*(p+h*h)
    assert 3*L==3*X+rho+3*(r+1)*U**2 and drho+4*h*rho==-h*trace
    assert -R+trace==-12*L-6*(j-F)
    count+=1
print('metric, tensor, open density and trace:',count)
```

```text
metric, tensor, open density and trace: 540
```

**Outside-paper numerical attack.** Instead of the lead's quadrature I integrated the $r=4$ boundary oscillator and its tilt variation $z''=(6-2w^2)z+1$ with zero variation data. The moving return boundary contributes zero to $\partial_i\int w$ since $w=0$ there. The two RK4 spacings and bisection of the final step give samples of $k_r,J_r,C_r,B_r$, then proper and affine coefficients. Last two rows: $b$, one-sided and later distances and optimal frequency for $r=1/3$. No interval enclosure, uniform remainder or $r\downarrow3$ claim.

```python
from math import pi,exp,tanh,tan,atan,sqrt,cosh
# reference r=4; z is the response to a constant tilt, l is log radius ratio
def rhs(y):
    w,v,z,m,l,*_=y
    return (v,6*w-2*w**3/3,m,1+(6-2*w*w)*z,w,-2*z,exp(l),exp(2*l),exp(2*l)*(1+w*w))
def step(y,dt):
    def add(v,u):return [p+u*q for p,q in zip(y,v)]
    a=rhs(y);b=rhs(add(a,dt/2));c=rhs(add(b,dt/2));e=rhs(add(c,dt))
    return add((i+2*j+2*k+n for i,j,k,n in zip(a,b,c,e)),dt/6)
def solve(f,lo,hi):
    for _ in range(55):
        mid=(lo+hi)/2
        if f(mid)<0:lo=mid
        else:hi=mid
    return (lo+hi)/2
for n in [512,2048]:
    y=[0,sqrt(5)]+[0]*7
    for _ in range(20*n):
        t=step(y,1/n)
        if y[0]<0<=t[0]:break
        y=t
    else:raise ValueError('missing return')
    k,J,C,B=step(y,solve(lambda d:step(y,d)[0],0,1/n))[5:]
    print(n,*(round(i,8) for i in [k,J,C,B,2*pi*J/sqrt(2*k*B),2*C/B]))
star=solve(lambda t:t*tanh(t)-1,0,2)
for b in [15/16,3]:
    def f(x):
        w=star/max(x,star)
        return 3*tan(x/sqrt(2))**2-b*(cosh(w*x)/w)**2
    x=solve(f,0,2)
    print(b,*(round(z,8) for z in [sqrt(2)*atan(sqrt(b/3)),x,star/max(x,star)]))
```

```text
512 0.43367752 167.26004169 13956.98427793 36000.03554709 5.94733156 0.77538725
2048 0.43367752 167.26004166 13956.98427295 36000.03553463 5.94733155 0.77538725
0.9375 0.72088077 1.0141832 1.0
3 1.11072073 1.69406767 0.70816453
```
