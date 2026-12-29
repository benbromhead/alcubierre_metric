# A04 / R13 · Independent physical-relevance review of v5

<!-- review: physics 5cce8daa84b40cfee5511d3669b72a677986a9d9f7bd851879cd703fd9a0b61f -->

## Abstract and verdict

**Retain as an analytical companion; HOLD external submission.** Agent assessment, not peer review. I find no failure of the scoped open-FRW construction or (22)–(25). In the unreduced law with $\alpha,\beta<0$ the tuned witness has $\Lambda|\alpha|=3r$, $|\alpha R_b|=6$, $|\alpha\ddot R_b/R_b|=1+2r$, central metric and null coefficients $-1,-1-2r$, and a finite negative total affine average. No turn passes the joint unit test. The exceptional $0<r<1$ profile permits a positive Euler coefficient **only as a trace match with extra negative radiation** in this comparison. Even there the shifted active scalar amplitude has supremum at least 3 and the central relative second derivative exceeds one. The radiation cost overlaps a known scalar coefficient after finite subtraction; this is not a state construction or a semiclassical ANEC counterexample. The separate journal arguments extending attainment to all $r,d>0$ and optimizing a common floor survive, but the exceptional branch never attains that turn optimum. Neither journal range belongs to v5 or the formal root.

## 1. Evidence lock and notation

I assessed [v5](open-vacuum-bounce.md), 68,717 bytes, 728 LF-terminated lines, SHA-256 `5cce8daa84b40cfee5511d3669b72a677986a9d9f7bd851879cd703fd9a0b61f`. The original checkout still has **v4**. Public path history and raw manuscript revisions, in order, and hashes of the reports in that checkout:

| Revision | SHA-256 / evidence |
|---|---|
| `09bb91e` | v1 `1e4a20e6f53ef1f902da5275b3144ae36ef29e8f0a5f4e437727c2c690f913d8`; [first report](open-vacuum-bounce.review.md) `6c0f8804cedf5267663331471f28e3cb2bf9b0001c28f6d77ee94500e4f49bc0` |
| `73387c7` | [2](open-vacuum-bounce.review2.md) `f341cee9da64a818c27567c47545360ddc7f5723935239605418e1c779c1abd0` and [3](open-vacuum-bounce.review3.md) `0292149c277638521db21f66899a4998c1a377274c8ebd67e323cb9bee6a2af9`, also v1 |
| `8c403a4` → `fdf8f32` | Public proof backfill before v2 `2961811dc472d5985c9c7f9f94b2e80f0f11606fde88226c03e5fe549e51c66d`; no review reassignment to v2 |
| `eebfdfa` | v3 `6b332b04241da63c7152398fed076ef56bcf11ca26a8478c66e0e29fdbc85125`; [4](open-vacuum-bounce.review4.md) `358b51159ce5f3e6714a51125cf7b77bf55c2bad9a0d0c1c10e47abc1e7bf556`, [5](open-vacuum-bounce.review5.md) `a4d6e9dd2cff96188f2383a7fea999f9dff9227d048e05bb8f71f496f59f9531` |
| `f278be8` | v4 `271442bb4c894edaa16460421fe5723609585413359c4b5594bc8b872f2c989b`; [6, correctness](open-vacuum-bounce.review6.md) `8b5ba57a4a542b2886b69f9e55be4a0c3d5cfbc5a19e8adf643cf4411b23826c`, [7, physics](open-vacuum-bounce.review7.md) `4a1d3f187780ea96c8c266f41d7bf3890fc66569c8495709c5e8279ad43eb900` |

I read reports 6 and 7, including their calculations and requests. Both held submission. Report 7's second variation predates the exceptional-family analysis. Its current bytes, not a pre-navigation hash, are identified above. Request records: [002](../../logs/002-six-draft-review.md) `4003a69e`, [003](../../logs/003-review-requests.md) `f7b883ed`, [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L70-L80), [012](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L71), [029](../../logs/029-draft-and-request-reconciliation.md#L8), [v3](../../logs/20261228T060002Z.md#L46-L56) and [v4 lines 211–266](../../logs/20261228T200002Z.md#L211-L266) (that LF-inclusive range `d99c1fc4a54e459c14382290d38052670b4d2714364a1453eb7f34f20b3a6c4d`). No blanket closeout carried over. Equations and references [1]–[17] below follow v5; [18]–[20] are additional primary comparisons.

| Symbol | Meaning here |
|---|---|
| $G,S_{\rm res},T^Q$ | Total Einstein tensor, residual $G-T^Q$, model term (1); $\rho,P$ are geometric rest density and pressure |
| $G_N,\ell_P,\zeta$ | Newton constant, $\sqrt{G_N}$, full Lorentzian $R^2$ source-action coefficient; $c_{\rm light}=\hbar=1$ |
| $\sigma,r,d,K,m,\mathcal M$ | $\sqrt{-\alpha},\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r),m\sigma^2$ |
| $s,h,p,q,j,U,b$ | $t/\sigma,\sigma H,h',p',q',\sigma^2/a^2,U_b$; prime means $d/ds$, dot $d/dt$ |
| $D,E,A,\mathcal W,\mathcal J$ | $h^2-U,p+U,2D+E,D(A-D),2hA'-AE$; first three equal $\sigma^2(X,Y,R/6)$ |
| $L,F,V$ | $\sigma^2\rho_{\rm res}/3$, evolution RHS, auxiliary quantity of (9) |
| $f,F_c,B_T$ | Metric derivative $1+2A$, null coefficient $f+2rD$ (v5 $F_{\rm eff}$), mixed amplitude at a turn |
| $\eta,\lambda,I$ | Conformal time, affine parameter $d\lambda=a\,dt$, corresponding null integral |
| $\kappa,U_c,N_c,Z_c$ | Squared limiting scaled rate, central $U$, sum of those two, $\operatorname{sech}^2(\sqrt\kappa s)$ in (22) |
| $\widetilde\alpha,\widetilde\beta,\widetilde\Lambda;\bar\alpha,\bar\beta,\bar d$ | Alternative constants; respectively $\widetilde\alpha/\sigma^2,\widetilde\beta/\sigma^2,\widetilde\Lambda\sigma^2/3$ in **original** units |
| $\omega,t_B,\bar m,C_{\rm rad},m_{\rm both}$ | $\widetilde\alpha/\widetilde\beta,\bar\beta/(1-r),\max(\lvert\bar\alpha\rvert,\bar\beta)$, signed geometric radiation coefficient, common shifted floor |

## 2. Geometry, signs and physical control

**From the metric to the average.** In signature $(-+++)$ the slice contributes $-a^{-2}$, giving sectional entries $R_{0i0i}=-(X+Y), R_{ijij}=X$ in an orthonormal frame, distinct spatial indices. Mixed Ricci is $(3(X+Y),3X+Y,3X+Y,3X+Y)$; the mixed scalar Hessian is $(-\ddot R,-H\dot R,-H\dot R,-H\dot R)$. The coordinate calculation in §8 starts instead with (3), not those entries. It yields $\sigma^2(\rho_{\rm res},\rho_{\rm res}+P_{\rm res})=(3L,-2(j-F))$ off shell. Propagation $L'=2h(j-F)$ alone would allow a spurious static tuned solution $U=1,h=p=q=0$, inconsistent with $j=1+2r$. Neither $h$ nor the two coefficients may be canceled through a zero. The residual is exactly $-\Lambda g$, conserved by metric compatibility. Bianchi suffices for $G$; spatially constant pressure and geodesic comoving flow with isotropy also explain the spatial divergence.

For the tuned and prescribed quartics $Kb^2-b=d$, $j(0)=2d+b>0$; reversal flips $h,q$, so the relative quartic coefficient is $(2d+b)/24$. After strict entry $h>0$, $U\le U_0<b$, the non-square term of (14) exceeds or equals $(b-U_0)d/b>0$. No first return. Equation (10) first bounds $V$ above on finite intervals, then (14) controls $h,p$ and $V$ reconstructs $q$. Using $1/V\le hb/[(b-U_0)d]$ before assuming decay bounds $\log V$ by an integral of $-U'$. Thus $h$ has an outward lower bound, $U$ decays, the squared term in (10) implies $p\in L^2$, bounded $q,j$ force $p,q\to0$ and $h_*^2+rh_*^4=d$. The late-tail linearization has characteristic polynomial $(\mu+2h_*)(\mu^2+3h_*\mu+1+2rh_*^2)$. Only after convergence is established can the small remainder be absorbed into exponential decay. This makes $h-h_*$ integrable outward and justifies finite positive radius prefactors.

On $L=d$, $L_U=2Kb-1>0$ at the quartic datum. Compact-time persistence of $j>0$ and both strict end entries does not protect one turn there. Adjust $KU^2-U=d+\epsilon^2$ at $h=q=0$. Positive $p=\epsilon$ yields a displaced neighborhood with $p>\epsilon/2$ on the short interval. Negative $p=-\epsilon$ reverses the central crossing, forces two others and precludes a fourth by Rolle; $q$ increasing through zero gives positive outer slopes. No PDE stability follows.

The height $e^{-x}$ ranges over all positive values: full $\mathbb H^3$, no cut, quotient or spherical shortcut. Bounded monotone chart time controls $x$, hence $e^{-x}$ and transverse displacements, giving chart endpoints. The affine line has tangent $(a^{-1},a^{-2},0,0)$; a positive radius floor gives two infinite affine ends. Every absolutely continuous timelike competitor has strictly increasing $\eta-x$, constant on that line. $G_{kk}=-2Y/a^2$, the cosmological term vanishes on nulls, and the tuned absolute integral is at most $4(C_P+1)e^c/(c\sigma^2)$ with (13)'s constants. Both $H/a$ endpoints vanish separately in (4).

Independently, hyperbolic distance at most elapsed conformal time characterizes causal reachability; minimizing arcs exist. Diamonds are closed in compact strips times compact balls and time is temporal. On **any** geodesic squared time speed equals $P_0^2/a^2$ minus its constant tangent norm, where $P_0$ is the norm of spatially parallel $a^2$ times spatial velocity. Both speeds remain bounded, including at spacelike turns. Finite-parameter compact containment in the tangent bundle implies continuation. Smooth time orientation, global hyperbolicity and timelike completeness now meet [9]. A bigger conformal wedge is not an isometric extension. Artificial restrictions of (22) can extend to (22); only its full continuation gets these conclusions. Its total conformal duration $\pi\sqrt{U_c/\kappa}>\pi$ spoils no minimizing hyperbolic segment.

**Dictionary.** Traces are $-6\Box R,E_4/2$, $\sigma^4 E_4=24\mathcal W$. Multiply physical stress (length$^{-4}$) by $8\pi G_N$; $\alpha,\beta$ have dimension length squared. For $n_s$ real conformal scalars, $n_D$ massless Dirac fields (half per Weyl/Majorana), $n_v$ Maxwell fields, I find
$$
 N_E=n_s+11n_D+62n_v,\quad
 (\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+6n_D+\chi n_v,N_E)+(-96\pi G_N\zeta,0).
$$
Here $\chi=-18$ in [14]'s quoted point-splitting/zeta scheme, $+12$ in dimensional regularization. Inverse-metric variation of the full curvature-squared integral gives $-H^{(1)}$ per unit volume, stress shift $+2\zeta H^{(1)}$, trace shift $-12\zeta\Box R$ before gravitational rescaling; half action, half shift. Two factors $-i$ for volume continuation and Euclidean action give $\zeta_E=-\zeta$. Moving a fixed term across the equation is not changing the net coefficient. The metric-sector $R^2$ coefficient $-\alpha/6$ is positive; $H^{(3)}$ is not another such local variation. With the hypotheses of [6,7], $\beta=2(8\pi G_N)a_4/(4\pi)^2>0$, unaffected by this shift. No unshifted or shifted nonempty list above realizes the original sign.

Matching **magnitude only** gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$, $\ell_P^2(|R_b|,\Lambda)=1080\pi r(2b,d)/N_E$, about $0.0297$ Planck lengths and $(6786,3393)$ for $N_E=r=d=1$. Large multiplicity can reduce these Planck ratios, not the active-scale tests. Fixed-$\Lambda$ vacuum order reduction gives $X_0=\Lambda/3,Y_0=0$, vanishing first tensor and $\rho_3=-3X_0^2$, hence $H^2=a^{-2}+X_0+\beta X_0^2$ through first order, positive for $|\beta|X_0=rd\ll1$. Tuning need not hold $\Lambda$ fixed. Small $rd$ does not make the exact bounce perturbative. No ghost, stability or control-of-omitted-terms verdict follows from coefficient signs alone.

**Simultaneous tests.** At a quartic center $\mathcal M|R_b|=6mb>3$, $\dot R_b=0$, $\mathcal M|\ddot R_b/R_b|=m(1+2d/b)>1$; the corresponding length is $\sigma/\sqrt{1+2d/b}$. At any turn let $z_T=p-U$. Then $\sigma^2 R=6z_T$, $\sigma^3\dot R=6q$, $\sigma^4\ddot R=-6F_c E$ and the frame curvature maximum is $\max(U,|p|)/\sigma^2$. Equation (17) implies $mU>1/2$, $-F_c\ge rU=1+2z_T+(z_T^2+d)/U$. Passing unit scalar amplitude gives $m|z_T|\le1/6$, hence $mE>5/6$, $-F_c>2/3$ and $m|A''|>5/9>|A|$. This excludes (19) even at maxima, asymmetric turns and scalar zeros; not every test must fail separately. At a scalar zero $A''+3hA'=2d+2rD^2>0$; the undivided relative first-derivative inequality alone propagates any zero identically by Grönwall. Thus no finite global relative cutoff works for the sign-changing quartics, sufficiently small displacements, §6.5, (22) or the symmetric optimizer below.

For the quartics the attained minima lie between $1-2b-2C_P$ and $1-2b$ for $f$, $1-2Kb-2C_P$ and $1-2Kb$ for $F_c$; the limits exceed the central values. Tuned central values are upper bounds, not floors, and both signs reverse. A sign change of $f$ is not forced by the center at $b\le1/2$. Use $\sup U$ instead of $b$ for displaced lower bounds. The central $E$ has a smaller denominator than the sup norm: this orders neither ratio of derivatives to amplitudes. Section 8 recovers the reported finite-grid values, not rigorous extrema or error bounds.

## 3. Attainment, identification and alternative law (v5 §§6.5–6.7)

**A15.7–.9.** I compared [lines 1–38](../../logs/20261228T200002Z.md#L1-L38) `d93f300c`, [58–82](../../logs/20261228T200002Z.md#L58-L82) `135e046e` and [163–206](../../logs/20261228T200002Z.md#L163-L206) `45466247` with v5. At fixed $r,d>0$, $F_c=2p-\sqrt{1+4K(d+p^2)}$ has unique maximizing slope $p_0>0$, $rp_0^2=d+1/(4K)$, $U_0=p_0+1/(2K)$. The maximum is $-2rp_0$, not a lower bound in time. Local $q$ is free. For the symmetric choice $q=0$, $U_0>b$ so (14) cannot start the proof. For $r\ge200$ I obtain the scaled (20) with the positive $2\widehat h^2\widehat U/r^2$ term; bounding each monomial on the stated box gives $0.36175\le d\widehat q/d\theta\le10.1308555$. Thus $\widehat p\le1.01+5.1(3/4)^2<4$, the two zero faces start inward, $\widehat U\ge e^{-4.5/200}>.97$, and $\widehat h\ge\widehat p_0\theta$ forces $\log\widehat U(3/4)<-\widehat p_0/(16r)$. Strict entry, reflection and (14) prove attainment among complete single bounces, not for all asymmetric data.

For $B_T$ divide by $U$ and use $U(1+r-y_T^2)>1$ with $y_T=p/U$. The reciprocal bound $(1+y_T)/6+1/\max(3|y_T|,2-y_T)$ increases to $11/12$ at $1/2$ and decreases until 1. Outside $(-1,1)$ the direct quotient is at least 3. Strictness uses $d>0$. At $r=2$, (21)'s forcing is at most $20084/75625$, then at least $9/121-(716193/1375000)s^2$ by the improved upper slope bound. The nonamplifying integrating kernel gives $.16<2/11-.53(3/4)^4/12\le p\le2/11+.135(3/4)^2<.26$. Without a hit $U(3/4)\le(4/11)e^{-.09}<1/3$; $U'<0$ at the hit. Use only a compact comparison at $d=0$, continue slightly to strict entry, **then** persist to small $d>0$. Thus $B_T=3U_0\downarrow12/11$ is limiting only. Here $f=1-U_0$, $F_c=1-5U_0$, $\dot R=0$, and the active scalar and relative second-derivative values approach $24/11,54/11$. In both constructions (18)'s lower estimates use $U_0$ and both minima are attained, not necessarily centrally.

At these symmetric turns $\mathcal W''=D''E+D A''=E(4pU-U-2d)$. The bracket is $(4-2r)p^2+(2/K-1)p<0$ for the large-ratio optimizer, tends to $-12/121$ in the second construction. $A''=-F_c E>0$; both invariants end positive from negative centers. This excludes an affine dependence, but **the bracket sign does not extend to all ratios**. For the quartics separately, the tail fixes $\beta$ and center fixes $\alpha$ at fixed $\Lambda$. With a free constant the leading changes of $\sigma^2R,\sigma^4E_4$ are $(3,-12b)(2d+b)s^2$, both positive late. Independence with 1 persists on a sufficiently small constrained neighborhood by a three-time determinant; (15) exchanges $R$ and $\Box R$.

**A15.10/.10a.** With varying constants, nonconstant $D$ near an interior minimum follows from $E>0$ and absence of a static interval ($j=2d+U$ there would be positive). Constant $A$ would force constant $\mathcal W$ and then constant $D$. Subtraction therefore needs $\mathcal W=\kappa A+\kappa_0$. For $y_c=D-\kappa$, $k_c=\kappa^2+\kappa_0$, $y_c E=k_c-y_c^2$ gives $y_c^2-k_c=M_cU^2$ on the connected solution even through a putative zero, $M_c\ne0$. On a varying subinterval away from zero, $EA_D=-(y_c^2-k_c)^2/y_c^3$. Thus the trace's coefficient of $U$ is $4E[(EA_D)_D+A_D]=12k_c(y_c^2-k_c)^2/y_c^5$. For $k_c\ne0$ this is nonzero and forces a rational square equal to $(y_c^2-k_c)/M_c$, impossible at its simple complex zeros. Hence $k_c=0$, $y_c\ne0$ throughout, $D+E=\kappa$, and $h'=\kappa-h^2$ gives $\kappa>0$ and the centered hyperbolic tangent. This does not classify metrics without a minimum.

The $Z_c,Z_c^2$ coefficients of $L$, divided by $N_c$, are $2\kappa(1-r)-1,rN_c+U_c-3\kappa$; setting them to zero gives (22). Evolution follows by propagation off zero and continuity. $D$ varies, so this is not de Sitter. With $E=N_c Z_c$, $I[G]=-\pi N_c\sqrt{U_c/\kappa}/\sigma^2$. Exact central minima of $f,F_c$ are $(r-1)/K,-2\kappa$; scalar amplitude $6/K$, relative second derivative $8\kappa^2$, first derivative zero there. Crucially, $U_c-p=1/K$, **twice** the optimum offset $1/(2K)$. Thus (22) never intersects the null optimizer, even with arbitrary initial $q$ or a time translation on the same metric. The mixed example has $r=2$, outside (22). A15.11's full symmetric optimizer family consequently has unique trace triples by §6.6, not by unqualified extrapolation of A15.9.

**A15.10b.** I checked [lines 99–118](../../logs/20261228T210002Z.md#L99-L118) `441a64ad`. Here $\mathcal J=2\kappa E-rE^2$ and $A''+3hA'=2\kappa E$. Comparing constant and linear terms gives $\bar\beta-\bar\alpha=1-r$, $\bar d=\kappa-\bar\beta\kappa^2$; a fixed constant eliminates the freedom. The shifted density minus its constant is $-3(1-r)(\bar\beta+r)E^2/\sigma^2$. Zero trace and conservation fix radiation pressure. Only the original triple has pure cosmological residual. Restoring length units with $a^4=\sigma^4/(U_c Z_c)^2$ reproduces
$$
 H_\infty^2=\frac1{2(\widetilde\beta-\widetilde\alpha)},\quad
 \widetilde\Lambda=\frac{3(\widetilde\beta-2\widetilde\alpha)}{4(\widetilde\beta-\widetilde\alpha)^2},\quad
 C_{\rm rad}=-\frac{48(\widetilde\beta-r\widetilde\alpha)}{(3-r)^2}.
$$
$C_{\rm rad}$ has dimension length squared. For $\widetilde\beta>0$, admissibility of a **nonnegative matched** constant means $\omega\le1/2$, not a free choice of its value. The cost derivative divided by 48 is $[2-(3+r)\omega]/(3-r)^3>0$; neither endpoint $16/3,12(1-\omega)$ of $-C_{\rm rad}/\widetilde\beta$ is attained. Before a finite shift the selection is $n_s+n_D\le(62-2\chi)n_v$, i.e. $98n_v$ or $38n_v$ on the right. With (16),
$$
 \frac{\sigma^2}{\ell_P^2}=\frac{N_E(1-\omega)}{360\pi(1-r)},\quad
 \ell_P^2 H_\infty^2=\frac{180\pi}{N_E(1-\omega)},\quad
 \ell_P^2\widetilde\Lambda=\frac{270\pi(1-2\omega)}{N_E(1-\omega)^2}.
$$
For a single $-18$ Maxwell field $H_\infty^2\ell_P^2=9\pi/4$ already; the scalar tends to twelve times this. Multiple copies lower the Planck scale of curvature, not the dimensionless control ratios.

**R13v5P2 (minor, strengthen the regime statement).** Each shifted coefficient is affine in $Z_c\in(0,1]$ as printed; the lower endpoint is not attained when its slope is positive. At the center $\bar m\sigma^2|R|=6\bar m/K$, $\dot R=0$, $\bar m\sigma^2|\ddot R/R|=8\bar m\kappa^2\ge1/(1-r)$. Even if central scalar amplitude passes, $\sup\bar m\sigma^2|R|=12\bar m\kappa\ge3$ at the limiting end. For the **mixed** test the end alone costs $\max(6|t_B-1|,3t_B/2)\ge6/5$. For the synthesis's $Y$ ratios, differentiating $Z_c$ gives $D_1=4\sqrt{\bar m\kappa}/(3\sqrt3)$ and $D_2=2\bar m\kappa\ge1/2$ (original law: replace $\bar m$ by 1). These are exact suprema, not a scan. No simultaneous small/slow example is recovered.

## 4. Residual versus state, and the two energy ledgers

The original cosmological residual may be left as a constant or supplied **alone** by a constant minimally coupled scalar stationary at potential $\Lambda/(8\pi G_N)$. That does not produce the local term. The following are global pointwise verdicts; “no” means failure somewhere. The pairs are $\sigma^2(\rho,\rho+P)$ at the tuned center only.

| Original tensor | Pair | NEC | WEC | DEC | SEC |
|---|---|---|---|---|---|
| $S_{\rm res}=-\Lambda g$ | $(3r,0)$ | saturated | yes | yes | no |
| Total $G$ | $(-3,-2)$ | no | no | no | no |
| Model $T^Q$ | $(-3-3r,-2)$ | no | no | no | no |
| $-\alpha H^{(1)}/6$ | $(-3,4r-2)$ | no | no | no | no |
| $-\beta H^{(3)}$ | $(-3r,-4r)$ | no | no | no | no |
| Independent state stress | unspecified | unknown | unknown | unknown | unknown |

The residual has $\rho+3P=-2\Lambda$. At a minimum $E>0$, the scaled total and model null sums are $-2E$, and the third correction gives $-4rUE<0$. For the first, $-2(1+2rD)E<0$ somewhere: use the last lower positive level of $D$ before a higher level below the final limit on expansion; $D'=2hE>0$ somewhere in between. Thus the verdicts also hold for the bare tensors (positive multipliers), free-$d$, displaced, three-turn, §6.5, (22) and A15.11 complete examples, not necessarily with the displayed pairs.

| Shifted tensors on full (22), $\widetilde\beta>0$, $\widetilde\Lambda\ge0$ | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ | no | no | no | no |
| $-\widetilde\Lambda g$ | saturated | yes | yes | only if zero |
| Negative radiation | no | no | no | no |
| Combined shifted residual | no | no | no | no |
| Shifted model $\widetilde T^Q$ | no | no | no | no |
| Model plus assigned radiation | no | no | no | no |
| $-\widetilde\beta H^{(3)}$ | no | no | no | no |
| $-\widetilde\alpha H^{(1)}/6$, $\bar\alpha<0$ | no | no | no | no |
| Same, $\bar\alpha=0$ | saturated | yes | yes | yes |
| Same, $\bar\alpha>0$, $r>1/3$ | no | no | no | no |
| Same, $\bar\alpha>0$, $r\le1/3$ | yes | yes | yes | no |
| Independent state stress | unknown | unknown | unknown | unknown |

Adding radiation to the shifted model leaves exactly the cosmological residual, **changing the model**. Its new null sum equals the total's, not the local term's. The local term has scaled sum $-2E+4(1-r)(\bar\beta+r)E^2$, and its third correction $-4\bar\beta DE$; both are negative late. The first correction has scaled pair $(3\bar\alpha E(2\kappa-rE),4\bar\alpha E(\kappa-rE))$. For positive coefficient parameter the null sum becomes negative at the center precisely above $1/3$; otherwise $2\rho-(\rho+P)\ge0$ while $\sigma^2(\rho+3P)=-6\bar\alpha rE^2<0$. The bare tensors retain their original verdicts. Moving the signed constant into a hypothetical state is not a demonstration of state existence or of positivity.

**R13v5P1 (new, substantive comparison for §§1, 6.7).** Do not equate “negative radiation” with “impossible quantum contribution.” There is a precise coefficient overlap worth preserving. In [3, scan pp. 10–11, (4)–(6), (10), (12)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), after the fourth-order subtraction let $a_{\rm MM},g_{\rm MM}$ denote their numerical $\alpha_\sigma,\gamma_\sigma$. With $\tilde a_{\rm MM}^2=180\pi a^2/G_N$, their conformal expansion squared minus one is $a^2X$. Equation (12), divided by $a^2$, becomes
$$
 X=\frac{G_N a_{\rm MM}}{180\pi}X^2+\frac{G_N g_{\rm MM}}{540\pi a^4}.
$$
Thus $\widetilde\beta=G_N a_{\rm MM}/(180\pi)$, $C_{\rm rad}/\widetilde\beta=g_{\rm MM}/a_{\rm MM}$. Scalar $(1,-6)$ gives $-6$ (twice the real-scalar normalization in both coefficients); spinor $(11/2,-51/2)$ gives $-51/11$. The scan's spinor (8) appears to omit the $a^{-2}$ in the prefactor analogous to (6); I use (4)–(5), (10), (12), **not** a silent reading of that factor into (8). No assertion about a different printing.

The spinor magnitude is below $16/3$. But with $\widetilde\alpha=0$, $-C_{\rm rad}/\widetilde\beta=6$ in (25) **exactly at** $r=3-2\sqrt2$ with an **added** $\widetilde\Lambda=3/(4\widetilde\beta)$. Indeed $\widetilde\beta(X-1/(2\widetilde\beta))^2=2\widetilde\beta/a^4$ there, and (22) takes the minus branch. The tail null multiplier tends to zero. This is not [3]'s zero-constant Milne-asymptotic solution. More generally matching magnitude six requires $\omega=(6r-r^2-1)/(8r)$; $1-2\omega=(1-r)^2/(4r)>0$. Pure conformal scalars could match **coefficients** with $\zeta=n_s(1-\omega)/(34560\pi^2)$, not unshifted. This is an algebraic comparison, not a replacement of (1).

Two independent checks of the sign and normalization: [18, Saharian, Petrosyan and Torosyan v2, pp. 11–12, 14, (65), (74), (83)–(84)](https://arxiv.org/pdf/2110.06662v2#page=12) give the hyperbolic-minus-Bunch–Davies difference and its Milne limit in $+---$, $D=3$, massless conformal scalar, Minkowski value zero; [19, Emelyanov v2, pp. 2–4, (1)–(4), (6)–(8)](https://arxiv.org/pdf/1406.3360v2#page=4) gives the Milne conformal vacuum as the infinite inverse-temperature limit, not the Minkowski value at $2\pi$. Both give $-1/(480\pi^2 a^4)$ per scalar, i.e. $C_{\rm rad}=-6\ell_P^2/(360\pi)$. This comparison of **comoving densities** is insensitive to reversing the mixed time-component convention. A proposed transfer needs the state on the actual finite conformal-time slab, its regularity, the transformation of renormalized stress including local terms and matching of the scheme. No such transfer, fluctuation estimate, or controlled solution of [8] is established by these checks. Retain v5's non-realization caveat; require a specialist to examine the overlap before any physical inference.

## 5. Separate journal assessment — neither v5 nor Lean

**A15.11/.11a/.11b: supported analytically for every fixed $r,d>0$**, [29 December, lines 1–65 only](../../logs/20261229T110003Z.md#L1-L65), 5,544 bytes including final LF, SHA-256 `da8338a21ab020bd8a222a138f1447b5c925177e847f5aa352ee9874b3e51e21`. The large-ratio proof in v5 is sufficient, not necessary. These are arbitrary *parameters*, not arbitrary asymmetric data.

Take §3's optimizing $p_0,U_0$, $h=q=0$, offset $a_0=1/(2K)$, $y=p_0/U_0$. Then $p_0>a_0$, $1/2<y<1$, $b=a_0+\sqrt{r/K}\,p_0$. Convexity below the chord gives required log-radius increase $N=\tfrac12\log(U_0/b)\le y\log(1+1/r)/4$. Before entry, expansion bounds $U$ above by $U_0$. On bounded cosmic intervals (10) bounds $V$ above; (9) implies $p^2+h^2+rh^4/3\le h\max(V,0)+KU_0^2$. This controls $h,p$, then (10) gives a lower bound for $V$, hence bounded $q$. Prior to the hit $z=e^\ell\le1/\sqrt b$, so finite conformal time costs finite cosmic time.

For $w=z_s$, $p=(w_\eta-w^2)/z^2$, $q=(w_{\eta\eta}-4ww_\eta+2w^3)/z^3$. In $Lz^4$ the $w^2 w_\eta$ terms cancel; the pure quartic is $(r-3)w^4$ and the derivative pair $2ww_{\eta\eta}-w_\eta^2$. Differentiating, dividing only for $w>0$ and integrating to the initial limit gives
$$
 w_{\eta\eta}=[2(r-1)-z^2+2(3-r)w^2/3]w+I_w,\qquad
 (I_w)_\eta=2dz^4+(1+w^2)z^2,
$$
with $I_w(0)=0$ since $q(0)=0$. For $1/12\le r\le3$, $z^2<K$ gives $w_{\eta\eta}+3w\ge0$. The sine kernel is nonnegative up to $\pi/\sqrt3$, giving $w\ge y\sin(\sqrt3\eta)/\sqrt3$ until entry or a first zero. No earlier zero, and the available area $2y/3>N$ by $\log13<8/3$. For $r\ge3$, through a possible first $w=1$ the lower bound $(r-3)(1-2w^2/3)w$ ensures $w_\eta\ge y$, $\eta\le2w$. In fact $(I_w)_\eta\le 2d/b^2+2/b=2K$, so $w_{\eta\eta}\le6Kw$ suffices for the log's weaker $10Kw$. Reaching one therefore costs at least $1/(1+\sqrt{1+10K})>1/(4r)>N$ (square to check $16r^2-18r-10>0$). Entry must occur first and is at finite time by linear growth.

For $r\le1/12$, put $B=A+a_0$, $Z=z^2$, $T=\pi/(3\sqrt b)$. The forced equation has RHS $2d+a_0+2rD(D+a_0)\ge2d+a_0-ra_0^2/2>0$. Within $0\le B\le6b$ up to $Z=1/b$ or $T$, $Z''=2+2AZ\ge1$, hence strict expansion; $D'=2h(A-2D)$ traps $D$ between $-U_0$ and $3b$. The upper bound on $(B''+3hB')/b^2$ for negative $D$ is at most $39/8+\sqrt{13}<9$ using $U_0/b\le\sqrt{K/r}$; for nonnegative $D$ at most $5K/2+18r+3rK<9$. Hence $B\le\pi^2b/2<6b$. A first return to zero after a positive maximum $B_m$ loses at most $B_m(1+6rb)T^2/2\le B_m(19\pi^2/216)<B_m$ by the nonamplifying damped kernel. This closes both sides, including a possible simultaneous stop. Finally $Z''+Z/K\ge2$ and the positive sine kernel give $Z(T)\ge Z(0)\cos(T/\sqrt K)+2K(1-\cos(T/\sqrt K))>1/b$ absent an earlier hit, since $T/\sqrt K<\pi/3$ and $2(1-\cos x)\ge9x^2/\pi^2$ there. Thus the hit is transverse, and strict entry precedes use of (14).

Reflection, the controlled ends and §2 give exactly one simple minimum, a complete achronal line with finite negative total average, all-geodesic completeness and continuous inextendibility. At the optimizer $f=r/K$, $F_c=-2rp_0<0$, $\dot R=0$, $\mathcal M|R|=3m/K\ge3/2$. I obtain the stronger central relative second derivative
$$
 2Km(-F_c)(p_0+U_0)=m(2+8Kd+2rp_0)>2m.
$$
Both coefficient minima are attained (limits above the turn values), bounded below as in (18) with $U_0$; these turn values are not proved minima.

**A15.12/.12a/.12b: supported separately**, [lines 67–89](../../logs/20261229T110003Z.md#L67-L89), 2,732 bytes including LF, SHA-256 `bd26e00ecc9a2185c018afa5e6ca39131f3f06c4de2d86983d76dd5ed73fba50`. Here the optimization varies the alternative law and matched constant on **fixed** (22), not (25)'s fixed-law range. On $0<t_B\le2$, the end metric and null limits are $3-2t_B$ and $3-3t_B$, and the central null coefficient exceeds the central metric derivative by $2\bar\beta U_c$. Affinity in $Z_c$ thus gives
$$
 m_{\rm both}=\min\{(3r-1+2\bar\beta)/K,\ 3(1-t_B)\}.
$$
The intersection of increasing and decreasing entries is $t_B=4/(5+r)$, $\omega=-K/4$, maximum $3K/(5+r)$. It is attained as a **common bound**; the end limit need not be attained in time. Unshifted $-18$ Maxwell gives $-9/31$, hitting the optimum at $r=5/31$.

The affine measure after contraction is proportional to $\sqrt{Z_c}\,ds$ times the null sum. Thus the ratio of the quadratic to linear $E$ moments is $3N_c/4$ by integrating $\operatorname{sech}^3$ and $\operatorname{sech}^5$. This gives
$$
 I[\widetilde T^Q]/I[G]=1-3(\bar\beta+r)/K=(1-2r-3\bar\beta)/K.
$$
For every matched unshifted list, $t_B\ge31/40$ makes this negative; the **model average is positive**, even though NEC fails late. With arbitrary finite shifts, a negative model average and strictly positive common floor demand $\max(0,(1-3r)/2)<\bar\beta<(1-2r)/3$, possible just for $1/5<r<1/2$. The extra $t_B<1$ is automatic. At $r=1/3,\bar\beta=1/12$ I get $m_{\rm both}=1/8$ and ratio $1/16$. The strict bound $(5r-1)/(3K)<1/3$ approaches $1/3$ along $\bar\beta=(1-2r)/6$, $r\uparrow1/2$; no maximizer.

**R13v5P3 (transfer guard, not a defect in v5).** In this window substitution in (25) gives
$$
 -C_{\rm rad}/\widetilde\beta=\frac{48(1-r)(1+r/\bar\beta)}{(3-r)^2}
 >\frac{48(1-r^2)}{(1-2r)(3-r)^2}>\frac{480}{49}.
$$
The middle expression increases above $r=1/5$ since $1/(1-2r)>r/(1-r^2)$. Neither [3] ratio, nor any positive-weight mixture of those **two prescriptions**, pays this cost. It is $45/2$ at the journal example. No exclusion of arbitrary states follows. A positive floor with negative **local** average in this split still leaves negative radiation in the residual; it is not an example with residual NEC/WEC, small derivatives or semiclassical control.

## 6. Primary texts, formal scope and replay limits

I opened the following equation/theorem pages, not just abstracts. The additional primary references [18,19] and their scope are given in §4.

- [1, v2 p. 2, theorem, (2)–(6)](https://arxiv.org/pdf/2510.13971v2#page=2) and [published p. 083530-2, theorem, footnote 1 and (6)](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2): positive $C^2$, nonstatic, bounded invariants and null complete, same affine weight. [2, v2 PDF pp. 3–6, §2 (2.1)–(2.6), Theorem 1 (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=5) requires complete boundaryless spatial slices and both affine ends, giving the independent-endpoint lower limit. Do not infer absolute convergence from this, or general convergence from bounded invariants alone; compare [2, Appendix C.2 pp. 17–18](https://arxiv.org/pdf/2605.18965v2#page=17). Neither proves prescribed-law existence.
- [3, original scan](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=3) SHA-256 `5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74`, pp. 10–11 (1)–(6), (10), (12)–(15), (18): $+---$, negative RHS in (2), removal of fourth derivatives after (5), comoving density from $J_{00}=a^{-2}$ multiplied by a further $a^{-2}$. The expanding branch grows as $e^\eta$ so approaches Milne rather than an exponential in cosmic time. See §4 for the distinct overlap. [20, Koshelev–Vernov, PDF p. 3 §4 (7)](https://arxiv.org/pdf/1202.1289#page=3) has a **flat**, nonlocal cosh bounce with additional radiation; not (22)'s classification.
- [5, v1 pp. 6, 9, 12, 14–16, (2.1), (2.12)–(2.14), §III M1 and (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9): same first expression, opposite third with positive coefficient and $+3X^2$ density; dimensional weights. Radiation-free exact cosh solution is closed de Sitter. [14, v4 pp. 6–8 footnote 2 and (2.1)–(2.16), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): positive sphere curvature, Dirac and vector conventions, Euclidean shift $192/16=12$ and radiation integration constant. I checked the image of (2.14): $3b/b'$ there conflicts with $3b'/b$ from (2.13),(2.15). Use direct conservation. Closed continuation; an open de Sitter patch has $X>0$ and no turn.
- [6, v3 pp. 2, 4, 7, (1)–(2), following text, (7), (23)](https://arxiv.org/pdf/1301.5002v3#page=7): type D removed, Minkowski stress zero, covariant-metric variation, bracket twice the raised third tensor. [7, v2 pp. 3–4 (1.1), p. 10 after (3.24), §§5.2–5.4 (5.9),(5.11),(5.13), App. C.3 (C.31)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=37) uses unitarity, parity and unique stress; $1/3\le a_4/c_4\le31/18$ **and** $c_4=\pi^4 C_T/40>0$. Preserve [their higher-spin qualification](https://arxiv.org/pdf/1603.03771v2#page=10): not the same direct bootstrap for higher-spin currents; they invoke free structures with finite central charge and clustering. This is no sign theorem for arbitrary matter.
- [8, v2 pp. 2–3, Condition 1 and discussion](https://arxiv.org/pdf/0705.3193v2#page=2) concerns induced quantum plus classical stress self-consistently, well below Planck curvature. [9, v4 p. 1 Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1) used only after §2's global tests. [16, v2 pp. 2–3 (6)–(9), text after (9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=3) assumes positive metric derivative, opposite flat scalar sign and no extra Euler tensor; residual NEC is not their focusing criterion.
- [15, scan p. 3730 end §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11): quantum origin need not itself impose a perturbative selection; the constrained prescription discards non-Taylor branches. [10, v1 pp. 7, 12–14, 18 (2.3)–(2.5) and following text, (3.1)–(3.11), (3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7): the printed positive inverse-variation prefactor conflicts with [5]'s explicit minus; expanded first tensors agree. Third reversed on the left, $\hbar\alpha_3=-\beta$; division by $\dot a$ after (3.8). Separate [pp. 15–16 (3.12)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=15): first expansion gives $-\tilde\alpha_3/\tilde a_0^6$, not printed plus. Not used for vacuum. Journal edition unchecked.
- **Unchecked:** APS PDFs of [4,12,17] and journal [10] returned 403, full-text service 401. [11] ScienceDirect PDF and alternate listing 403; INSPIRE metadata had no document. [13] DOI and publisher PDF 403. Obtain lawful readable originals and compare curvature signs, finite subtractions, state constants, perturbative selection and global endpoints before priority or broader historical conclusions. No abstract or erratum substituted.

**Formal scope.** I compared all nine [public files at `ac594619384a5e967345031d24b2ecf6b5ba4809`](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) fetched anonymously against both checkouts, the seven [checksums](../proofs/anec-m2gh-u3-all/SHA256SUMS) and [receipt map](../proofs/anec-m2gh-u3-all/receipts.json). Match. Statement first:

1. [Challenge.lean](../proofs/anec-m2gh-u3-all/Challenge.lean), 285 lines, `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`. Lines 18–64 give signed contractions, not a state or variation theorem. Lines 103–134: all-real affine parameter, nonzero null tangent, no absolutely continuous future timelike competitor, total contraction. Lines 158–191: smooth Lorentz congruence, inverse-time sign, conservation, all sixteen equations, separate `Integrable` premise. Lines 199–237 and 245–271: smooth positive conformal factor on the **domain**, no surjectivity, conserved residual with null/causal tests, both endpoint implications for locally AC causal curves with strictly positive time derivative a.e., and WEC plus **some** nonnegative constant for the narrowest law. Lines 279–282 match (5); specification is not proof.
2. [Main.lean](../proofs/anec-m2gh-u3-all/src/Main.lean), 3,185 lines, `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`, identical first 271 lines. Lines 746–747, 852–856, 925–929, 951–956, 1099–1103, 1232–1238 give the metric, tensors and WEC bridge. Lines 1938–1973 and 2035–2044 give the tuned system and conditional bounds; 2744–2748, 2863–2871 establish a global smooth solution. Lines 2961–2977, 3079–3104 give the residual and $3r/\sigma^2$, using a sufficient weaker floor $\sigma e^{-c}$. Lines 1805–1815 and 3060–3075 give integrability and negativity for the actual line. The root at 3162–3183 exports three negative-quadrant chart negations by inclusion. Not exported: (4)'s equality, parity, jets, full geodesic completeness, inextendibility, tails, prescribed constant, energy tables, optimizers, trace classification, shifted law, state or journal arguments.

[Toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) `leanprover/lean4:v4.35.0`; [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) disables both implicit options; `src/Statements.lean` imports Mathlib. [Manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) `01d5da5b76a31779402ec9dcd5a9d6fec872fcf909c4fefee1985091c6c1aa84`: input tag `v4.35.0`, resolved Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake and export HEAD. Other resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) `93672605fa639bb55004279274bf0f0a3d15b2ae2d00cf5d3e61443405640e8a` targets only `MasterConjecture.m2gh_open_neg_all`, nanoda enabled, `Classical.choice`, `Quot.sound`, `propext` permitted.

Read-only project status for `anec-m2gh-u3-all`: challenge intact; 2026-12-12 UTC creation 04:21:22 → proved submission 181 at 04:22:32, zero errors/sorries → plain 141 accepted/0 at 04:24:15 → paranoid 142 accepted/0 at 04:31:15. Both bind the hashes above and report nanoda and default Lean, with leanchecker-paranoid, lean4lean, con-leche and con-ron added for 142. Receipt extract `436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe`. Public Main history starts at the 09:11:40 backfill, not proof development. Preserve the [guide's warning](../proofs.md): unsigned extracts, matched build sidecar and today's pins do not establish old dependency contents. Original cache, raw verification logs and ordered pre-export edits are internal-only or missing, not replayable here. No proof job or independent clean replay performed.

## 7. Individual dispositions on this digest

| Request | Assessment (this paper only) |
|---|---|
| R13a | Met §5: spatial conservation and isotropy, not homogeneity alone. |
| R13b | Met §§4, 7: analytical reversal, evenness and quartic jet. |
| R13b.1 | Met §§2, 5, 7: integral equality distinct from the root. |
| R13c | Met: both [1] versions checked, including published normalization. |
| R13d / R1 | Public frozen inputs and bindings met. **Partial**: independent clean replay, warning resolution and historical evidence limits remain. |
| R13e | Optional extension met analytically in §6.1; does not retarget (5). |
| R13M1 / A04-M1 | Met §6.3: both quartic scales and all-turn extension. |
| R13P1 / A04-P1 | Met §§6.2, 6.4: fixed constants and direct first-order reduction. |
| R13P2 / A04-P2 | Met §6.3: coefficient minima versus turn ceiling and finite grids. |
| R13v3M1 / A15.2 | Met: precise abstract and proofs of asymptotic equivalents on controlled ends. |
| R13v3M2 / A15.3 | Met: displaced neighborhood and three-turn countertest. |
| R13v3M3; R13v3P4 / A04-P4 | Met: Euclidean sign and full versus half-action shifts, not a sign reversal of (16). |
| R13v3M4 / A15.4 | Met: mixed amplitude distinct from (19); scalar-zero test undivided. |
| R13v3P3 / A04-P3 | Met title, abstract and §2: tensor signs, positive metric-action coefficient and qualified CFT class; retain [7]'s scope. |
| R13v3P5 / A04-P5 / R23v3E4, E15 | **Specific transfer met**, not the stale v3 objection. [R23 v4](frw-anec-classification.md#L642-L685) `26bc6e2ce28d5569354e2e187965275e271f26870146ac518a39fadf6cb9ca18`, lines 646–654 separate (4); 679–685 prove the limit and qualify denominators, windows, steps and displacement; [737](frw-anec-classification.md#L737) says sampled; [816–818](frw-anec-classification.md#L816-L818) separate historical `2961811d` and later v3/v4 inputs. Not a v5 transfer or general sibling clearance. |
| A15.1; .5; .6 | Met analytically: local square optimum; all-turn joint obstruction; free-constant identification on the same quartic metric. |
| R13v4M1a | Met §2: expanded tensors, direct variation, no claim about journal printing. |
| R13v4M1b | Met §6.2: use integrated conservation, not [14]'s inverted ratio. |
| R13v4M2 | Met: Hessian tuple, propagator $K_*$ and turn factor distinct. |
| R13v4L1 | Scan comparison now present. Add R13v5P1's shifted overlap and (8) caution if extending it. |
| R13v4P6 / A04-P6 | Met: positive stress normalization cited in [7] after (C.31). |
| R13v4P7 / A04-P7 | Met: sufficient threshold, limiting infimum, failure of both physical tests and no orbit-wide optimization inferred. |
| R13v4E1 / A15.7; E2 / .8 | Supported §6.5: strict entry on equality data; small-positive-$d$ approach to $12/11$. |
| R13v4E3 / A15.9 | Supported for the two stated families only, not the small-$r$ sign extension. |
| R13v4E4 / A15.10 | Supported §6.6: local varying interval, rational-square obstruction, global identity, exceptional class. |
| R13v4E5 / A15.10a; .10b | Supported §§6.6–6.7: full equation, radiation factor, species and exact fixed-law cost; no state verdict. |
| A15.11/.11a/.11b; A15.12/.12a/.12b | Supported **separately**, §5 above. Keep R13v5P3 on any transfer. |
| S04a (.1, .4, .5) | Met: ODE and signs, quantitative abstract, full space and [9] credit. |
| S04b (.2); S04c (.3) | Met: independent positive constant versus tuned result; constrained persistence not stability. |
| S04d (.6) / 029 | Heading standardized, old raw table-bar issue fixed; individual items above. |
| R2 / S10b (.6) | Met locally: units, species, subtraction and numerical regime; add shifted scales before application. |
| R3 / S10.1 | No example here passes simultaneous unit bounds. Not a resolution of other profiles or general slow-variation rigidity. |
| R4; R6 | No proper-subset or sphere issue here. Full hyperbolic domain and extension checked; no A01/A02 clearance. |
| R5 | Met: residual, total, local terms, radiation and unknown state distinguished. |
| R7 / S10a (.2) | Keep one flat-first hypothesis map; this detailed continuation argument belongs in a companion, not a duplicate classification. Negative pair: unrestricted and Cauchy chart counterexamples for all three residual laws, not a positive-floor or controlled-regime example. |
| R9 / S10c (.3, .10) | Met locally: mathematical cosmology, not propulsion, pipeline reproducibility or a quantum-state theorem; keep P05 separate. |
| S10d (.7); S10e (.8) | Met locally: distinct tests and kinds of completeness, single terminology table, numbered citations and synthesis crosswalk. |
| S11a/.1 / S10.9 | **Open** for [4,11–13,17]. No priority verdict. |
| S11b; b.1; b.2 | Identified comparisons checked; journal radiation sign unresolved, not used. |
| S11b.2a/.2b; b.3 | Do not import the second-tensor/1992 coefficient dictionary or a linearized 1991 result into this nonlinear proof. Edition checks outside this paper remain open. |
| S12a / S10.5 | This physics assessment and original calculation only; require separate correctness report on the identical digest. |
| S12b / S10.4 | Coordinate reduction below, chronology and pins above. Replay remains partial. |
| S12c / R8 | **HOLD** pending independent clean replay, missing primary checks and independent human QFT-on-curved-spacetime specialist on the actual candidate, especially R13v5P1. Neither old reports nor new calculations are human signoff. |

## 8. Independent runnable calculation

Command: `python3 -I -` with the following block on stdin, assertions enabled. I ran my own block in isolated Python eval (CPython 3.12.3, standard library), not code from any evidence file. At $\sigma=1$ the first check builds Christoffels and their derivatives from diagonal metric logarithmic derivatives at $e^{2x}=3$ (spatial homogeneity); contracts Ricci and the scalar Hessian, using $R=6A$ differentiated twice, keeping $j$ free. Mixed temporal entries convert to **minus** density. The reduced polynomial differences have separate degrees at most $(4,2,1,1,2,1)$ in $h,p,q,j,U,r$; the grid suffices after metric-factor cancellation. The signed $r$ samples are interpolation points, not both physical quadrants of this problem.

The second check uses rational samples of (22), including both endpoints of $Z_c$ as algebraic values, recomputes both alternative stresses directly from the tensors, and integrates the resulting quadratic in $Z_c$ by exact moments. The window output is common floor, average ratio, radiation cost. The last calculation evolves $(h,D,A,A')$ **from the trace** at tuned $d=r$, without enforcing the density constraint. Columns: ratio, steps per unit, grid maximum $|E|$, sampled active $D_1,D_2$, minimum $f$, its time, minimum $F_c$, maximum constraint drift. Windows are $[0,10]$ and $[0,2]$ respectively. Different evolution variables give different drifts than v5. No numerical enclosure or formal certificate is implied.

```python
from fractions import Fraction as Q
from itertools import product
from math import exp

def geometry(h,p,u):
    # point exp(2x)=3; g diagonal; l(i,j)=d_i log|g_jj|
    ix=range(4); g=(-Q(1),1/u,3/u,3/u)
    def l(i,j): return 2*h*(i==0 and j>0)+2*(i==1 and j>1)
    def G(a,b,c):
        return ((c==a)*l(b,a)+(a==b)*l(c,a)-(b==c)*g[b]/g[a]*l(a,b))/2
    def dG(i,a,b,c):
        def dl(k,j): return 2*p*(k==i==0 and j>0)
        return ((c==a)*dl(b,a)+(a==b)*dl(c,a)-(b==c)*g[b]/g[a]*
                (dl(a,b)+l(a,b)*(l(i,b)-l(i,a))))/2
    def T(a,b,c,d):
        return dG(c,a,b,d)-dG(d,a,b,c)+sum(
            G(a,c,k)*G(k,b,d)-G(a,d,k)*G(k,b,c) for k in ix)
    ric=[]
    for i,j in product(ix,repeat=2):
        v=sum(T(k,i,k,j) for k in ix)
        if i==j: ric.append(v/g[i])
        else: assert v==G(0,i,j)==0
    return ric,[G(0,i,i)/g[i] for i in ix]

def tensor(h,p,q,j,u,ric,conn):
    R=sum(ric); R2=sum(v*v for v in ric)
    assert R==6*(2*h*h+p-u)
    v=6*(4*h*p+q+2*h*u); w=6*(4*p*p+4*h*q+j+2*u*(p-2*h*h))
    H=[-v*c-w*(i==0) for i,c in enumerate(conn)]
    B=[2*(c-sum(H))+R**2/2-2*R*v for c,v in zip(H,ric)]
    C=[v*v-2*R*v/3-R2/2+R**2/4 for v in ric]
    assert sum(B)==-6*sum(H) and sum(C)==12*(h*h-u)*(h*h+p)
    def pair(values): return (-values[0],values[1]-values[0])
    return tuple(map(pair,([t-R/2 for t in ric],B,C)))

def residual(data,a,b):
    return tuple(g+a*x/6+b*y for g,x,y in zip(*data))

n=0
for h,p,u in product(map(Q,range(-2,3)),map(Q,(-1,0,1)),map(Q,(1,2,5))):
    frame=geometry(h,p,u)
    for q,j,r in product(map(Q,(-1,1)),repeat=3):
        X=h*h-u; Y=p+u
        L=X+r*X*X+u*u+2*h*h*(u+3*p)+2*h*q-p*p
        F=-(1+2*r*X)*Y-3*h*q-6*p*p+2*u*(h*h+u-p)
        assert residual(tensor(h,p,q,j,u,*frame),-1,-r)==(3*L,-2*(j-F))
        n+=1
print('off-shell',n)

n=0
for r in (Q(1,9),Q(1,3),Q(3,5),Q(9,10)):
    K=1+r; c=1/(2*(1-r)); uc=c*(3-r)/K; N=uc+c
    for t in (Q(1,8),Q(31,40),4/(5+r),Q(1),Q(2)):
        b=t*(1-r); a=b-(1-r); w=a/b
        d=c-b*c*c; C=-48*(b-r*a)/(3-r)**2
        assert Q(16,3)<-C/b<12*(1-w)
        def ends(z):
            D=c-N*z; A=c+D
            return 1-2*a*A,1-2*a*A-2*b*D
        floor=min(*ends(0),*ends(1)); assert floor==min((3*r-1+2*b)/K,3*(1-t))
        if t==4/(5+r): assert floor==3*K/(5+r)
        # Evaluate the even contractions with h^2=c(1-Z); no square root.
        def model(z):
            h2=c*(1-z); u=uc*z; p=c*z; D=h2-u; E=p+u
            ric=[3*(D+E)]+[3*D+E]*3; R=sum(ric)
            hv=12*h2*E; ddR=12*(p-2*h2)*E
            one=[2*(x+ddR+3*hv)+R**2/2-2*R*y for x,y in zip([-ddR]+[-hv]*3,ric)]
            three=[y*y-2*R*y/3-sum(i*i for i in ric)/2+R**2/4 for y in ric]
            def source(i): return -a*one[i]/6-b*three[i]
            rho=-source(0); null=rho+source(1)
            assert 3*D-rho==3*d+C*u*u and -2*E-null==4*C*u*u/3
            assert (a*(one[0]-one[1])/6)==4*a*E*(c-r*E)
            return null
        vals=[model(Q(k,4)) for k in range(5)]
        # model = l Z + m Z^2; exact sech moments with affine weight
        m=2*(vals[4]-2*vals[2]); l=vals[4]-m
        ratio=(l+3*m/4)/(-2*N)
        assert ratio==(1-2*r-3*b)/K
        if r==Q(1,3) and t==Q(1,8): print('window',floor,ratio,-C/b)
        n+=len(vals)
    w=(6*r-r*r-1)/(8*r)
    assert w<Q(1,2) and 48*(1-r*w)/(3-r)**2==6
print('shifted points',n)

# Independent tuned integration of trace and D' (four midpoint/endpoint stages).
def grid(r,n,end):
    def flow(h,D,A,v):
        return A-D-h*h,2*h*(A-2*D),v,2*r-A-2*r*D*(A-D)-3*h*v
    state=(0.,-1.,-1.,0.); peaks=[0.]*3; mf=(1.,0); mn=1.; err=0.
    for i in range(n*end+1):
        h,D,A,v=state; k=flow(*state); E=A-2*D; e1=v-4*h*E
        e2=k[3]-4*(k[0]*E+h*e1)
        peaks=list(map(max,peaks,map(abs,(E,e1,e2))))
        mf=min(mf,(1+2*A,i/n)); mn=min(mn,1+2*A+2*r*D)
        err=max(err,abs(D+r*D**2+2*h*v-A*E-r))
        if i==n*end: break
        stages=[k]
        for z in (2*n,2*n,n):
            stages.append(flow(*(a+b/z for a,b in zip(state,stages[-1]))))
        state=tuple(a+(b+2*c+2*d+e)/(6*n) for a,b,c,d,e in zip(state,*stages))
    x,y,z=peaks
    print(r,n,'%.6f %.6f %.6f %.6f %.4f %.6f %.2e'%(x,r**.5*y/x,r*z/x,*mf,mn,err))
for n in (2000,4000):
    grid(1,n,10);grid(100,n,2)
```

Observed output:

```text
off-shell 360
window 1/8 1/16 45/2
shifted points 100
1 2000 1.736528 1.132347 3.486693 -1.000000 0.0000 -3.000000 2.95e-14
100 2000 16.158651 215.725213 44322.987109 -15.190282 0.4485 -201.000000 7.77e-08
1 4000 1.736528 1.132347 3.486693 -1.000000 0.0000 -3.000000 1.51e-14
100 4000 16.158651 215.728470 44322.987115 -15.190282 0.4485 -201.000000 4.85e-09
```
