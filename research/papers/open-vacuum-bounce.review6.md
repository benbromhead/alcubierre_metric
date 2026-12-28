# A04 · Independent correctness review of the open vacuum bounce, v4

<!-- review: correctness 271442bb4c894edaa16460421fe5723609585413359c4b5594bc8b872f2c989b -->

## Abstract and verdict

**Retain as a mathematical companion; HOLD external submission.** I found no counterexample to the scoped existence, causality or integral claims. In the unreduced open tensor law with $\alpha,\beta<0$, the tuned witness has $\Lambda|\alpha|=3r$, $|\alpha R_b|=6$, $|\alpha\ddot R_b/R_b|=1+2r$, and central coefficients $-1,-1-2r$, where $r=\beta/\alpha$. Neither this witness nor **any turn** at $r,d>0$ passes the joint unit test (19). The prescribed-constant extension, one- versus three-turn result, exponential equivalents and trace identifiability hold analytically, not by receipt. The two separate log arguments also survive: the sharp turn coefficient is realized globally for $r\ge200$, and the mixed-amplitude turn infimum is $12/11$, not attained. Neither is an extremum theorem along an entire trajectory. Minor citation and notation cautions below; no state, stability, priority or replay claim. Independent clean replay, old primary equations and **human specialist review in quantum field theory on curved spacetime** remain outstanding. This is agent review, not peer review.

## 1. Evidence lock and notation

[Reviewed v4](open-vacuum-bounce.md): 51,148 bytes, 543 lines, SHA-256 `271442bb4c894edaa16460421fe5723609585413359c4b5594bc8b872f2c989b`. I compared it with the original checkout (v3), checked the public revision records and fetched the earlier bytes. References [1]–[17] and equation numbers follow v4. Only the two specified ranges of the later journal are assessed separately in §4. I did not consult another fresh review.

| Revision in order | Evidence and SHA-256 |
|:--|:--|
| [09bb91e](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) | v1 `1e4a20e6f53ef1f902da5275b3144ae36ef29e8f0a5f4e437727c2c690f913d8`; [report 1](open-vacuum-bounce.review.md) `6c0f8804cedf5267663331471f28e3cb2bf9b0001c28f6d77ee94500e4f49bc0` |
| [73387c7](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) | [2](open-vacuum-bounce.review2.md) `f341cee9da64a818c27567c47545360ddc7f5723935239605418e1c779c1abd0`; [3](open-vacuum-bounce.review3.md) `0292149c277638521db21f66899a4998c1a377274c8ebd67e323cb9bee6a2af9` |
| [8c403a4](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) | Nine proof files added together; checksum list `f80490195e32e641e67cd4898bfbf5cd6289225c152c3467b7c60a2d09caa21c` |
| [fdf8f32](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) | v2 `2961811dc472d5985c9c7f9f94b2e80f0f11606fde88226c03e5fe549e51c66d`; none of reports 1–5 targets these bytes |
| [eebfdfa](https://github.com/benbromhead/alcubierre_metric/commit/eebfdfab20feb828d7c1edc7251b0868188ca959) | v3 `6b332b04241da63c7152398fed076ef56bcf11ca26a8478c66e0e29fdbc85125`; [4](open-vacuum-bounce.review4.md) `358b51159ce5f3e6714a51125cf7b77bf55c2bad9a0d0c1c10e47abc1e7bf556`; [5](open-vacuum-bounce.review5.md) `a4d6e9dd2cff96188f2383a7fea999f9dff9227d048e05bb8f71f496f59f9531` |

Report 1 recommended publication on v1 and supplied the optional prescribed-$\Lambda$ mechanism. Reports 2–3 on the **same** text retained the mathematics but sought revision/hold. Reports 4–5 held v3. The sequence is not a chain of approvals. I used [002](../../logs/002-six-draft-review.md) `4003a69e`, [003](../../logs/003-review-requests.md) `f7b883ed`, [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) lines 70, 73, 80, [012](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md) line 71, [029](../../logs/029-draft-and-request-reconciliation.md) lines 8, 30 and the [v3 closeout](../../logs/20261228T060002Z.md#bounce-review) `038a019e`, not the general closure in 003 as evidence of checking v4.

| Symbol | Meaning here |
|:--|:--|
| $G,S_{\rm cl},T^Q$ | Total Einstein source, residual $G-T^Q$, prescribed local term; $\rho,P$ are density and pressure |
| $\kappa,\ell_{\rm P}$ | $8\pi G_N,\sqrt{G_N}$ with $\hbar=c_{\rm light}=1$ |
| $\sigma,r,d,K_r,m_r,\mathcal M$ | $\sqrt{-\alpha},\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r),m_r\sigma^2$ |
| $s,\ell,h,p,q,j$ | $t/\sigma,\log(a/\sigma),\ell',h',p',q'$; prime means $d/ds$, dot means $d/dt$ |
| $H,X,Y$ | $\dot a/a,H^2-a^{-2},\dot H+a^{-2}$ |
| $U,D,E,A$ | $\sigma^2(a^{-2},X,Y,R/6)$ respectively; $A=2D+E$; $b=U_b$ is the quartic central $U$ |
| $L,F,V,C$ | Scaled residual density divided by three, evolution RHS, auxiliary function and square-completion constant of (7)–(10) |
| $f,F_{\rm eff},B_T$ | Metric-action derivative $1+2A$, null coefficient $f+2rD$, mixed test at a turn; not $F$ |
| $\eta,\lambda,k$ | Conformal time, affine parameter with $d\lambda=a\,dt$, chosen tangent |

## 2. Reduction, continuation and attempted counterexamples

**Metric to evolution (§3, lines 114–187).** The frame dual to $dt,a\,dx,ae^xdy,ae^xdz$ has commutators $[e_0,e_i]=-He_i$ for spatial $i$ and $[e_1,e_i]=-a^{-1}e_i$ for $i=2,3$. In §8 I use Koszul and include $-\nabla_{[e_c,e_d]}$ in the curvature; omitting it changes the open sign. With $\sigma=1$ I get $R_{0i0i}=-(D+E)$, $R_{ijij}=D$ for distinct spatial indices, no other independent entries. Thus covariant Ricci is $(-3(D+E),3D+E,3D+E,3D+E)$ on the diagonal. The temporal Ricci product in (1) has a **minus** sign. The diagonal Hessian is $(R'',-hR',-hR',-hR')$. This gives

$$
(\rho_1,\rho_1+P_1)=(-6hR'+3RE,\ 2(R''-hR')+4RE),\qquad
(\rho_3,\rho_3+P_3)=(-3D^2,4DE).
$$

Restoring scale, $\sigma^2(\rho_{\rm cl},\rho_{\rm cl}+P_{\rm cl})=(3L,-2(j-F))$; all off-diagonals vanish. The 540 substitutions in the manuscript suffice by the stated separate degrees (one redundant $r$ level). $L'=2h(j-F)$ is propagation only: $h=p=q=0,U=1$ forever would satisfy $L=r$ but miss $j=1+2r$ at zero. Neither $h$ nor either potentially vanishing coefficient is divided out in (8). The residual is conserved by Bianchi and metric compatibility; vanishing spatial divergence also follows from isotropy, time-only pressure and geodesic comoving flow, not homogeneity alone.

**Escape and recollapse (§§4, 6.1).** At the quartic datum $K_rb^2-b=d$, $j=2d+b>0$. Reversing $h,q$ with time and using uniqueness gives an even radius and relative coefficient $(2d+b)/24$ of $s^4$. Only $d=r$ sets $b=1$. In either outward orientation, from $h>0$, $0<U_0<b$, the non-square remainder in (14) is $(b-U)(d/b+K_rU)\ge (b-U_0)d/b=:m_b>0$ up to a putative first zero. This contradicts a zero even when $p=0$. From (10), whose $Up$ term is $+2(r-1)Up$, $V\le V(s_0)+Cb^2(s-s_0)$. Then $rh^3\le3V$, $p^2\le hV$ control the cubic and reconstruct $q$ from $V$ with linear coefficient bounded by $2+2|r-1|b$; integrate $h$ starting at the actual $\ell(s_0)$. For the tuned clamp the $V$ and cubic terms together cost $5CT$ in $2q$, so the radius uses the target horizon, not a first exit time. Compact convex cube and nonexpansive clamp imply Lipschitz evolution; continuity excludes first hit, reversal commutes with clamping, uniqueness joins intervals. No differentiability of the clamp needed.

Before assuming decay, $1/V\le h/m_b$ gives $(\log V)'\le-CbU'/(2m_b)$. Uniform upper $V$ and lower $h$ follow; on the tuned tail the weaker $m=r(1-U_0)$ suffices. Now $U$ decays, (10) integrates to bound the squared term by $6V(s_0)+6C\int U^2ds$, and $p\in L^2$. Bounded $q$ excludes narrow persistent spikes in $p$; bounded $F$ excludes fixed-size excursions of $q$ since each would give a fixed-length signed change of $p\to0$. Thus $h\to h_*>0$ outward with $h_*^2+rh_*^4=d$. Neither $d=0$ nor uniformity towards the axes follows.

**A15.2–3 (lines 364–378).** On the late tail only, divide $d-[L-2hq]$ by $2h$. At $(h_*,0,0)$ differentiation in $(h,p,U)$ gives $(-(1+2rh_*^2),-3h_*,(1+2(r-1)h_*^2)/(2h_*))$. The other rows give the characteristic polynomial $(\mu+2h_*)(\mu^2+3h_*\mu+1+2rh_*^2)$. Even repeated roots cause only a polynomial loss absorbed by reducing the exponential rate. The stated late-time remainder bound times the semigroup constant is at most $\nu$; Grönwall leaves decay $e^{-\nu(s-s_1)}$. This proves finite limits of $\ell-h_*|s|$, hence **positive finite** prefactors, not necessarily equal. Mere convergence of $h$ would not do this.

Since $L_U=2K_rb-1>0$ and $U_\ell=-2U$, the constraint is locally regular. Both strict entries and $j>0$ on a common compact interval persist. On the adjusted positive branch $p(0)=\epsilon$, $h(0)=q(0)=0$, $K_rU^2-U=d+\epsilon^2$, increasing $q$ forces $p\ge\epsilon$ there. A further shrink preserves $p>\epsilon/2$ and opposite endpoint signs even varying $h,q$. Exactly one simple crossing follows. Taking **negative** $p(0)=-\epsilon$ gives signs $+,-$ immediately left/right instead, hence at least three turns. Four would force $j=0$ by Rolle. The strictly decreasing then increasing $p$ makes the outer crossings simple minima, not tangencies. The tails admit no additional turn. This refutes single-bounce openness **at** the quartic point, not the claim **at displaced data**. No inhomogeneous stability result follows.

**Global tests (§5).** $e^{-x}$ runs over all positive heights; there is no excision, lens, quotient or antipodal cut. The map gives $\Omega^2\phi^*\eta_{\rm M}$ on the whole chart; extending the bounded conformal-time image inside a larger wedge is not an isometric extension. At a finite time limit the radial speed estimate makes $x$ Cauchy and bounds $e^{-x}$, so transverse coordinates converge. This proves the chart endpoint test. Independently, causal reach in the conformal product is exactly distance in complete $\mathbb H^3$ at most elapsed conformal time. Time is temporal; diamonds are closed in a compact strip times a compact ball, giving ordinary global hyperbolicity.

On the line, $k=(a^{-1},a^{-2},0,0)$ has affine derivatives $-H/a^2,-2H/a^3$ canceled by the connection, and the positive radius floor gives both infinite affine ends. On any absolutely continuous future timelike competitor $\eta-x$ increases strictly, even with a transverse detour; it is constant on the line. Thus no shortcut exists. $G_{kk}=T^Q_{kk}=-2Y/a^2$ while the residual vanishes on nulls. The tuned absolute integral is at most $4(C_P+1)e^c/(c\sigma^2)$ by (13). Integrating $(H/a)^{\displaystyle\cdot}=(\dot H-H^2)/a$ leaves two separately vanishing boundary terms and the strict negative bulk (4). This is not principal-value convergence.

For **all** geodesics, $a^2dZ/d\lambda$ is spatially parallel with constant hyperbolic norm $P_0$ and $(dt/d\lambda)^2=P_0^2/a^2-g(k_0,k_0)$ for their own tangent $k_0$. Both speeds stay bounded by the positive floor, including at spacelike turns. Finite affine time keeps the phase point in a compact tangent-bundle subset; the geodesic ODE continues. Only with smoothness, time orientation, timelike completeness and global hyperbolicity now established does [9, Theorem 1, p. 1; §2](https://arxiv.org/pdf/1704.00353v4#page=1) exclude same-dimensional Lorentzian $C^0$ extension. This argument applies also with a different positive floor and the two controlled ends; it is not the content of the chart predicate.

## 3. Physical scope, signs, amplitudes and derivatives

**Trace and units (§6.2, A15.6).** $\operatorname{tr}H^{(1)}=-6\Box R$, $\operatorname{tr}H^{(3)}=E_4/2$ with $E_4=24X(X+Y)$, so (15) has the quoted sign. On the same quartic geometry at fixed constants, $\Box R\to0$ by $U,p,q,F\to0$ but $\sigma^4 E_4\to24h_*^4>0$; centrally $E_4=0$ but $\sigma^4\Box R=-6(2d+b)$. Thus the end fixes $\beta$, then the center fixes $\alpha$. Allowing $\Lambda$ to change, the leading coefficients of $\sigma^2(R-R_b)$ and $\sigma^4 E_4$ in $s^2$ are $3(2d+b)$ and $-12b(2d+b)$; both differences are positive late. Hence $1,R,E_4$ are independent and (15), with original $\alpha\ne0$, exchanges $R$ for $\Box R$. Subtracting two trace laws fixes **all three** scaled constants. This uses one fixed unit and geometry, not a second choice of radius. Extra traceful sources are outside the test; a homogeneous isotropic traceless difference leaves a free $\rho a^4$ constant. No state follows.

Physical stresses are length$^{-4}$, enter with $\kappa$, and $\alpha,\beta$ are length squared. For real conformal scalars, Dirac fermions (half per Weyl/Majorana) and Maxwell vectors, $N_E=n_s+11n_D+62n_v$. In the schemes of [5, 6, 14] I obtain

$$
\beta=\frac{2\kappa a_4}{(4\pi)^2}=\frac{\ell_{\rm P}^2 N_E}{360\pi},\qquad
\alpha=\frac{\ell_{\rm P}^2}{360\pi}(n_s+6n_D+\chi_{\rm vec} n_v)-12\kappa\zeta.
$$

$\chi_{\rm vec}=-18$ for the quoted point-splitting/zeta prescription, $+12$ for dimensional. Inverse-metric variation of the full Lorentzian $+\zeta\int\sqrt{-g}R^2$ divided by $\sqrt{-g}$ gives $-\zeta H^{(1)}$, stress $+2\zeta H^{(1)}$, shift $-96\pi G_N\zeta$; half the action halves the shift. With $t=-i\tau_E$, $I_E=-iI_L|_{\rm cont}$, the two factors $-i$ make $\zeta_E=-\zeta$, reconciling [14]'s $+12\zeta_E$. Moving the term across an equation is not changing its net coefficient. The metric sector's $-\alpha/6$ is **positive**; $H^{(3)}$ is not another such action variation. Neither convention fixes the wrong Euler sign for the class in [7]. Matching only $|\beta|$ would give $\sigma/\ell_{\rm P}=\sqrt{N_E/(360\pi r)}$ and $\ell_{\rm P}^2(|R_b|,\Lambda)=(2160\pi rb,1080\pi rd)/N_E$; unit entries give $0.0297$ and about $6786$ for radius and scalar respectively. Planck smallness via large $\sigma$ does not ensure a hierarchy in the coefficient units.

**Turn tests (§6.3, A15.1, .4, .5).** At $h=0$ put $z_T=p-U$, $B_0^{\rm turn}=2K_rU-1>0$. Then $K_rU^2=U+p^2+d$, $F_{\rm eff}=2p-B_0^{\rm turn}=-rU-(d+z_T^2)/U<0$. Substitution gives

$$
K_r F_{\rm eff}^2-r(1+4K_rd)=(2K_rp-B_0^{\rm turn})^2.
$$

The **upper** bound $-\sqrt{4rd+r/K_r}$ is sharp locally exactly at $p=\sqrt{(1+4K_rd)/(4K_rr)}$, $U=p+1/(2K_r)$, with $q$ free. This does not minimize anything along a trajectory. For quartics the actual attained minima are bounded by

$$
1-2b-2C_P\le\min f\le 1-2b,\quad
1-2K_rb-2C_P\le\min F_{\rm eff}\le1-2K_rb.
$$

The limits exceed the respective central upper bounds. Tuned: $-1,-1-2r$ are upper bounds, not lower floors, and both signs reverse. At general quartic $b\le1/2$ a sign reversal of $f$ is not forced. For other controlled orbits use $\sup U$ in the lower estimates; a negative turn beats the positive end limits for $F_{\rm eff}$. No positive null floor is possible.

At any turn, $\sigma^2R=6z_T$, $\sigma^3\dot R=6q$, $\sigma^4\ddot R=-6F_{\rm eff}E$, frame curvature maximum $\max(U,|p|)/\sigma^2$. At quartic zero time these give $-6b,0,6(2d+b)$, active scalar amplitude $6m_rb>3$, relative second derivative $m_r(1+2d/b)>1$, length $\sigma/\sqrt{1+2d/b}$. Tuned scalar amplitudes are $6,6r$ on the respective scales. More generally if $m_r|z_T|\le1/6$, then $m_rU>1/2$, $m_rE>5/6$, $-F_{\rm eff}\ge rU=1+2z_T+(z_T^2+d)/U>2/3$, so $m_r|A''|>5/9>|A|$. Thus (19) fails at one even for maxima, three-turn solutions and displaced minima, including $A=0$. Not necessarily both failures separately. For the distinct mixed test $B_T=\max(6|z_T|,3r|p|,r|p-2U|)$, $rU\le2B_T/3$, $2|z_T|\le B_T/3$, hence $B_T\ge rU-2z_T>1$.

On each quartic orbit $R$ changes sign, so the first undivided relative derivative bound alone at any finite tolerance would propagate a zero identically by Grönwall. At a zero (15) gives $A''+3hA'=2d+2rD^2>0$, incompatible with both bounds there. The same sign-change argument applies to the specified small displacements by continuity and to both constructions in §4. This is **not** a bound on $D_j=\mathcal M^{j/2}\|\partial_t^jY\|_\infty/\|Y\|_\infty$. The central $E''/E$ uses a smaller denominator and a possibly smaller numerator than the global ratio. Neither ordering follows from that denominator alone. §8 recovers the cited finite-grid values, not global extrema or error enclosures.

**Table 1 recheck (§6.4).** “No” is failure somewhere. The pair is $\sigma^2(\rho,\rho+P)$ at the tuned center.

| Tensor | Pair | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|:--|
| Residual $G-T^Q=-\Lambda g$ | $(3r,0)$ | saturated | yes | yes | no |
| Total $G$ | $(-3,-2)$ | no | no | no | no |
| Model $T^Q$ | $(-3-3r,-2)$ | no | no | no | no |
| $-\alpha H^{(1)}/6$ | $(-3,4r-2)$ | no | no | no | no |
| $-\beta H^{(3)}$ | $(-3r,-4r)$ | no | no | no | no |
| Independent state stress | not supplied | unknown | unknown | unknown | unknown |

Residual $\rho+3P=-2\Lambda$. Negative null sum defeats all four everywhere tests. The first correction's scaled sum is $-2(1+2rD)E$: choose two positive levels below the limit on the expanding side after the last minimum; take the last lower hit before the first upper hit. Somewhere inside, $D>0$, $D'=2hE>0$, even if the central sum is nonnegative. Positive multipliers preserve these verdicts for the bare tensors. This works also for the prescribed and displaced orbits and §4: $D=-U$ at a minimum, $E>0$, total/model sum $-2E$, third correction $-4rUE$, residual density $3d$ in scaled units.

## 4. Separate journal checks, not v4 or Lean

**[A15.7, lines 1–38](../../logs/20261228T200002Z.md#L1-L38), including LF:** `d93f300c7b269db19a914f506751a1a86d152672e1d4c0a0a7ae22bd277934df`. **Supported.** The equality datum has $q=0$, $p_0=(2K_rb-1)/(2\sqrt{K_rr})$, $U_0=p_0+1/(2K_r)>b$ (the increasing quadratic at $b$ must gain $p_0^2$). Thus the tail argument cannot simply start at the turn. For $x=\sqrt{rb}\,s$, $w=\sqrt{r/b}\,h$, write $P_x=p/b$, $Q_x=q/(\sqrt r\,b^{3/2})$, $u_x=U/b$ as scaled variables, not derivatives. Dividing (7) by $rb^2$ gives the log's equation: the linear factor is $2(u_x-w^2/r)-1/(rb)$, multiplying $P_x+u_x$, and in the remaining bracket the positive cross term is $2w^2u_x/r$ before division by $r$. $0<1/b<K_r$ implies $1/2<P_x(0)<1.01$ and $u_x(0)-1=P_x(0)(1-\sqrt{r/K_r})<P_x(0)/(2r)$.

For $r\ge200$ throughout the proposed box I get $0.36175\le dQ_x/dx\le10.1308555$ (§8). Lower estimate drops only positive terms after checking the leading factor is at least $0.845$; upper drops the negative terms. Thus $Q_x>0$, $P_x\le1.01+5.1x^2\le3.87875$, $P_x(0)x\le w<4x$, and $u_x\ge e^{-6x/r}\ge1-6x/r\ge0.9775$. The two initial zero faces point inward, all bounds improve strictly for $0<x\le3/4$, and the smooth bounded orbit continues to that time. Integrating $d\log u_x/dx=-2w/r$ then gives $\log u_x(3/4)<-P_x(0)/(16r)$. This is strict entry. Reversal fixes the initial data, so both ends are controlled and there is exactly one simple minimum. The compact interval even has $p\ge b/2$, sufficient for persistence about these data; equality is not open. **No necessity of 200** follows. At equality $f(0)=r/K_r>0$ yet $F_{\rm eff}(0)<0$, $\mathcal M|R(0)|=3m_r/K_r$ and $\sigma^2|\ddot R/R|=2K_r(-F_{\rm eff})E$ there. The bound is sharp over turns on complete orbits in this range, not a time-infimum formula.

**[A15.8, lines 58–82](../../logs/20261228T200002Z.md#L58-L82), including LF:** `135e046ebabeaaf23fdfd5db163f0a872814b8f87d88380ae14b970d95670c43`. **Supported.** For $y=p/U$, $m(y)=\max(3|y|,|y-2|)$, $T=\max(6|1-y|,rm(y))$, the constraint gives $U(1+r-y^2)>1$. If $|y|\ge1$ the denominator is positive and at most $r$, so $T/(1+r-y^2)\ge3$. Otherwise bound the reciprocal by $(1+y)/6+1/m(y)$. It increases up to $1/2$ (including negative $y$) and decreases after, attaining $11/12$ there. Both contributions saturate at $r=2,y=1/2$, but $d>0$ forces strict $B_T>12/11$.

I get $q'+3hq=(6U-1)U+(2U-1)p-6p^2-(4p+2U)h^2$ at $r=2$. For the compact $d=0$ comparison the proposed box gives upper forcing $20084/75625<.27$, hence $p\le2/11+.135s^2<.258$. The square increment coefficient is valid since $4/11+.135(3/4)^2<.44$. The lower estimate has positive constant and loss coefficient $716193/1375000<.53$. The integrating kernel $e^{-3\int_v^s h}\le1$ works for the positive upper and negative lower envelopes, giving $p\ge2/11-.53s^4/12>.1678$. Thus no slope exit or unbounded $q$. Without a hit, $U(3/4)\le(4/11)e^{-.09}<1/3$; at the hit $U'<0$. Extend slightly to strict entry, then use compact dependence **before** (14), only invoking its infinite-time estimate at $d>0$. Reflection gives complete single bounces with $B_T=3U_0\downarrow12/11$. Here $\mathcal M|R(0)|=6U_0>24/11$ and $\mathcal M|\ddot R/R|(0)=6(5U_0-1)>54/11$. The limiting turn does not give a zero-$d$ global theorem, a supremum over spacetime, or passage of (19).

## 5. Primary equations and new cautions

I opened the following primary material at the indicated locations. These are comparisons of hypotheses and signs, not a priority search by abstract.

- [1, v2 p. 2, (2)–(6), footnote 1](https://arxiv.org/pdf/2510.13971v2#page=2): nonstatic, positive $C^2$, bounded invariants, null complete, same affine normalization. [Publication record](https://api.crossref.org/works/10.1103/mn3v-myzc): *Phys. Rev. D* **113**, 083530 (2026). [2, v2 PDF pp. 3–6, (2.1)–(2.6), Theorem 1, (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=4): same signature and units, complete boundaryless slices, $a>0$ on all cosmic time, both affine ends, joint lower limit; not a proof of absolute convergence. In particular [2, Appendix C.2, (C.4)–(C.10)](https://arxiv.org/pdf/2605.18965v2#page=17) gives a **flat** example with bounded algebraic invariants and nonconverging endpoint integrals. Do not infer a general convergence theorem from [1]; v4's own absolute bound avoids that issue.
- [3, original scan pp. 10–11, (1)–(6), (12)–(15), (18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), SHA-256 `5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74`: I could read the images independently. Signature $+---$, conformal time, negative RHS in (2), fourth derivatives removed in the paragraph after (5), open $J_{00}=a^{-2}$ giving comoving $a^{-4}$. Branch (15) has the quadratic small-time behavior and large-$\eta$ exponential of (18), hence asymptotically Milne in cosmic time, not this unreduced solution. The v4 author's scan-access caveat need not be attributed to this review.
- [5, v1 pp. 6, 9–10, 14–16, (2.1), (2.12)–(2.14e), (3.1), (4.1)–(4.7)](https://arxiv.org/pdf/2308.11040v1#page=9): $G_N=1$, same first tensor, opposite third with plus prefactor, dimensional species weights, closed radiation-free exact cosh branch as well as order reduction. [14, v4 pp. 6–8, footnote 2, (2.1)–(2.11), (2.15)–(2.16); p. 11, (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): positive Euclidean sphere scalar, explicit Dirac and vector counts and scheme change, trace shift $192/16=12$, integration constant for radiation, continuation of the sphere to closed de Sitter. Its open slicing has $X>0$, no turn. No state transfer.
- [6, v3 pp. 2, 4, 7, (1)–(2) and following paragraph, (7), (23)](https://arxiv.org/pdf/1301.5002v3#page=7): type D removed, zero flat-space stress, covariant-metric variation, bracket $2H^{(3)ab}$. [7, v2 pp. 3–4 (1.1), pp. 17–19 §5, (5.9), (5.11), (5.13)](https://arxiv.org/pdf/1603.03771v2#page=3): unitary, parity-preserving, unique conserved stress tensor; with positive two-point normalization, $1/3\le a_4/c_4\le31/18$ excludes $\beta<0$ for this class. [8, v2 pp. 2–3, Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2): full self-consistent classical plus induced quantum stress in the semiclassical regime, not simply a conserved curvature law. [9] applied in §2 above.
- [15, original scan p. 3730, end of §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`: perturbative constraints discard solutions without a Taylor expansion in the small parameter; quantum origin alone does not impose this selection. [10, v1 pp. 7, 12–14, 18, (2.3)–(2.5), (3.1)–(3.11), (3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7): arbitrary curvature with radiation; expanded first tensor agrees, third reversed on the left ($\hbar\alpha_3=-\beta$), division by $\dot a$ in deriving (3.8). Instead directly substitute the classical vacuum at fixed $\Lambda$: $X_0=\Lambda/3$, $Y_0=0$, $H^{(1)}=0$, $\rho_3=-3X_0^2$. To first order $H^2=a^{-2}+X_0+\beta X_0^2>0$ for $|\beta|X_0\ll1$. Tuning changes $\Lambda$ with the couplings. [16, v2 pp. 2–3, (6)–(9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=3): positive metric derivative, opposite flat scalar sign, extra focusing terms but no Euler tensor. Residual NEC is not that test.
- **S11b.1:** [10, v1 pp. 15–16, (3.12)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=15) expands in its rescaled radiation variables to $2\dot{\tilde a}_0\dot{\tilde a}_1=-\tilde a_1/(2\tilde a_0^3)-\tilde\alpha_3/\tilde a_0^6$, unlike the displayed plus. The [journal PDF](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) was inaccessible. Keep the warning preprint-specific and separate; no dependence on this term in v4.
- **S11a unchecked:** [4](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [12](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [17](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271) gave APS PDF 403 / full-text service 401. [11](https://www.sciencedirect.com/science/article/pii/037026938090670X/pdfft) PDF 403, [CERN](https://cds.cern.ch/record/475628) bibliographic only; [13](https://doi.org/10.1143/PTP.75.845) publisher 403 / metadata only. No accessible equation-level substitute located. Obtain the equations before drawing historical conclusions about signs, radiation, branch selection, matching or overlap.

**R13v4M1 (new, minor source guard, lines 48, 409, 498).** In [10, v1 p. 7 (2.3)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7) the prefactor printed on the inverse-metric variation is positive, whereas the expanded tensor matches the **negative** variation in [5, (2.13a)](https://arxiv.org/pdf/2308.11040v1#page=9) and v4. Say explicitly that the comparison is by the **expanded tensors**, not by importing [10]'s variational shorthand. Do not reverse (16) or allege an error in the journal. Likewise if citing [14] for conservation use the directly derived $(a^4\rho)'$ identity, not its printed (2.14), which shows $3b/b'$ rather than the $3b'/b$ required for (2.15). V4 does not rely on that line.

**R13v4M2 (new, editorial, S10e).** Distinguish the scalar semigroup prefactor at line 378 (e.g. $K_*$) from the Hessian tuple $K$ at line 175 and the turn parameter $K_r$. No estimate depends on identifying them.

## 6. Formal statement and provenance

I read the [specification](../proofs/anec-m2gh-u3-all/Challenge.lean) before the [proof](../proofs/anec-m2gh-u3-all/src/Main.lean) and checked the existing project `anec-m2gh-u3-all` by read-only status. Its challenge is intact. Stripping numbered prefixes and restoring LF for the returned challenge, and hashing the stored lemma code directly, gave:

| File | Lines | SHA-256 |
|:--|--:|:--|
| Challenge.lean | 285 | `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2` |
| src/Main.lean | 3185 | `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422` |

Lines 1–271 match. Challenge 18–64 fixes the component derivatives, curvature, contractions and signs, not a variational or state theorem. Lines 103–134 require affine geodesic equations on all $\mathbb R$, nonzero null tangent and no absolutely continuous future timelike competitor. Lines 158–191 give smooth Lorentz congruence, negative inverse time component, conserved symmetric stress, all sixteen equations and separate `Integrable` before the nonnegative integral conclusion. Lines 199–237 and 245–271 give a smooth positive conformal factor on the domain (no surjectivity), conserved residual with null or causal sign, both chart endpoint implications on locally AC curves with positive time velocity a.e., and WEC plus **some** $\Lambda\ge0$ for the narrowest law. Flat/radiation definitions do not enter the root. Lines 279–282 agree with Main 3162–3183; the `sorry` at Challenge 283 belongs to the specification only.

Main 746–747, 852–856, 925–929, 951–956, 1099–1103, 1232–1238 implement the horospheric metric, signed components and weak-law bridge. Lines 1246, 1328, 1375, 1587, 1805–1815 and 3061–3075 implement the conformal map, affine line, achronality, chart endpoints, actual contraction, integrability and strict negativity. Lines 1938–1973 and 2035–2044 give (7)–(8) and conditional forward estimates; 2372, 2406, 2604, 2719, 2744, 2863–2871 also establish **existence** and smooth global bounds. Lines 2961–2977, 2984–2990, 3079–3104 give the scaled density and null equations, use $L=r$, $\Lambda=3r/\sigma^2$ and allow a weaker floor $\sigma e^{-c}$ and $C_P+e^{2c}$ in place of $C_P+1$. Root `MasterConjecture.m2gh_open_neg_all` exports the three strict-quadrant negations in order vacuum, WEC, NEC by inclusion, not three independent constructions. Not exported: all of Theorem 1 as worded, parity/Taylor coefficient, explicit equality (4), all-geodesic completeness, inextendibility, rates/prefactors, A15 and supplements, physical dictionary, energy tests or numerical results.

**Bindings and order.** UTC 2026-12-12: project created 04:21:22, proved submission 181 at 04:22:32 (zero errors/sorries), plain 141 accepted/0 at 04:24:15, paranoid 142 accepted/0 at 04:31:15. Both match both hashes and the [receipt extract](../proofs/anec-m2gh-u3-all/receipts.json) `436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe`. Both report nanoda and Lean default; 142 additionally lists leanchecker-paranoid, lean4lean, con-leche and con-ron. These are historical records, not new runs.

I fetched **all nine files anonymously** at [ac594619384a5e967345031d24b2ecf6b5ba4809](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) (HTTP 200) and compared bytes with the export. They matched, including `src/Statements.lean` (`import Mathlib`), the seven [checksums](../proofs/anec-m2gh-u3-all/SHA256SUMS) and corresponding receipt map. [Toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) `leanprover/lean4:v4.35.0`; [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) sets both implicit options false. [Manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) `01d5da5b76a31779402ec9dcd5a9d6fec872fcf909c4fefee1985091c6c1aa84`: Mathlib input tag `v4.35.0` but resolved revision `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake and export HEAD. Other resolved pins, abbreviated: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json): Challenge versus Main, only the named root, nanoda enabled, permitted and recorded `propext`, `Classical.choice`, `Quot.sound`.

The [replay guide](../proofs.md) was also public. The public source paths start together at the 09:11:40 backfill, **not** in the order of proof development. Preserve the manifest warning. Unsigned extracts, a matched build sidecar and today's resolved pins do not authenticate historical dependency contents. Original cache, complete raw logs and ordered pre-export edits are internal-only or missing, not replayable from this bundle. No proof job or independent clean replay performed.

## 7. Request dispositions on this digest only

| Stable request | Disposition |
|:--|:--|
| R13a; b; b.1; c | Addressed separately: §5 isotropy and comoving argument; §§4, 7 analytic parity/Taylor; §§2, 5, 7 explicit analytic (4); ref. 1 publication and preprint locations. |
| R13d / R1; R13e | Public inputs, checksums and proposition match, **partial** pending independent replay and history limits (§6 above). Optional positive prescribed constant incorporated analytically, §6.1, not retargeted Lean. |
| R13M1 / A04-M1; R13P1 / A04-P1; R13P2 / A04-P2 | Addressed: §§6.2–6.4 both quartic scales and stronger all-turn obstruction; fixed-constant trace and direct vacuum reduction; distinct coefficient bounds versus grids. |
| R13v3M1 / A15.2; R13v3M2 / A15.3 | Addressed: narrower abstract plus stronger proved equivalents on tails; actual three-turn disproof of openness at the quartic datum. |
| R13v3M3; R13v3P4 / A04-P4; R13v3P3 / A04-P3 | Addressed: §6.2 Wick sign and full versus half coefficient; title, abstract and §2 tensor-law signs, positive metric-action coefficient and restricted CFT class. Retain new M1 source caution. |
| R13v3M4 / A15.4; A15.1, .5, .6 | Addressed analytically: mixed amplitude and zero tests distinct from (19); sharp local square, arbitrary-turn unit exclusion, free-constant trace uniqueness. A15.7–8 separate above. |
| R13v3P5 / A04-P5 / R23v3E4 | Local qualifications present at lines 92, 317, 479–481, 510. **Cross-paper open:** preserve historical source row versus v4, mark equality analytical, distinguish finite samples from attainment and denominator logic. No sibling adjudication. |
| S04a (.1, .4, .5); b (.2); c (.3); d (.6) | ODE, signs, abstract ratios, full-space proof and credit present; tuned versus arbitrary quantifiers separated; constrained displaced neighborhood not stability; heading and old v2 line 323 table-bar defect repaired. R13d remains partial. |
| R2; R3; R4; R5; R6 | Local numerical scales, units and counterterms given; joint test fails; no physical cut/proper-map claim; residual and six-row verdicts checked; no sphere here, complete hyperbolic domain tested. No closure of A01/A02. |
| R7 / S10a (.2); R9 / S10c (.3, .10) | Detailed ODE companion to one flat-first classification. Negative pair gives unrestricted and Cauchy vacuum/WEC/NEC counterexamples, not positive-floor or controlled small/slow witnesses. Distinguish chart and scalar results. Mathematical contribution, not propulsion, state or pipeline; keep P05 separate. |
| S10b (.1, .6); d (.7); e (.8) | Local field scales and tests addressed. Distinguish residual, two coefficients, pointwise versus global tests and kinds of completeness. Numbered citations, single table and synthesis crosswalk present; minor M2 above. General coefficient map and slow-variation question not settled here. |
| S11a; b; b.1 / S10.9 | a open at [4, 11–13, 17]; b comparisons checked in §5; b.1 warning retained pending journal comparison. No historical priority claim. |
| S12a / S10.5; S12b / S10.4; S12c / R8 | This role and its calculation only; require separate same-digest physical assessment. Runnable reduction and recorded order below/above, clean replay missing. Individual dispositions do **not** replace mandatory human QFT-on-curved-spacetime review before submission. |

## 8. Independent runnable calculation

Command: `python3 -I -` with the following block on stdin, assertions enabled. I ran my own code in isolated Python eval (CPython 3.12.3, standard library; exact and floating parts separately). No supplied calculation was executed. This is **not** a Lean certificate.

Set $\sigma=1$, $v=1/a$, $u=U$, $j=q'$ free. Frame coefficients are linear in $h,v$, so their time derivatives use $(p,-hv)$. Spatial derivatives of coefficients vanish in this frame. Curvature residuals have degrees at most $(2,2,1)$ in $(h,v,p)$. After that contraction, I differentiate the scalar along second-order Taylor paths and $L,3V$ along the straight tangent using exact centered stencils (polynomials of degree at most four in the stencil variable). Separate jet degrees are at most $(4,2,1,1,2,1)$ in $(h,p,q,j,U,r)$, so interpolation suffices. `h1,h3` are twice and twelve times the respective components; the residual comparison is multiplied by twelve. The rational inequalities concern the two log ranges only.

For the numerical check I re-express the trace with $d$ replaced by the **stage value** $L$, making it algebraically equivalent to (7) even off the constraint. I use tuned data and RK4, recomputing $U$ at each stage. Columns after ratio and steps/unit: for $r=1$ through 10, grid maximum of $|E|$, grid $D_1,D_2$, grid minimum null coefficient; for $r=100$ through 2, grid minimum $f$, its time and maximum constraint drift. Floats are diagnostics only.

```python
from itertools import product
from fractions import Fraction as R
from math import exp

# Orthonormal frame e_0=d/ds, e_1=v*d/dx, e_A=v*exp(-x)*d/dx^A
I=range(4); g=(-1,1,1,1)
def brackets(h,v):
    def C(i,j,k):
        if j==k and j>i: return -h if i==0 else -v if i==1 else 0
        if i>j: return -C(j,i,k)
        return 0
    def G(i,j,k):
        x=C(i,j,k)-g[k]*g[i]*C(j,k,i)+g[k]*g[j]*C(k,i,j)
        assert x%2==0
        return x//2
    return C,G
for h,v,p in product(range(-1,2),range(1,4),(0,1)):
    C,G=brackets(h,v); _,G1=brackets(p,-h*v)
    for a,b,c,d in product(I,repeat=4):
        val=(c==0)*G1(d,b,a)-(d==0)*G1(c,b,a)
        val+=sum(G(d,b,i)*G(c,i,a)-G(c,b,i)*G(d,i,a)-C(c,d,i)*G(i,b,a) for i in I)
        want=(h*h+(p if 0 in (a,b) else -v*v))*g[b]*((a==c and b==d)-(a==d and b==c))
        assert val==want
print('frame:',18*4**4,'curvature entries')

def LV(h,p,q,u,r):
    L=h*h-u+r*(h*h-u)**2+u*u+2*h*h*(u+3*p)+2*h*q-p*p
    V3=6*q+(18*p+6+6*(1-r)*u+4*r*h*h)*h
    return L,V3

def twelve(f):
    return f(-2)-8*f(-1)+8*f(1)-f(2)

count=0
for h,p,q,j,u,r in product(range(-2,3),(-1,0,1),(-2,2),(-2,2),(1,4,9),(1,3)):
    x=h*h-u; y=p+u; b=(-3*(x+y),)+(3*x+y,)*3
    def scalar(z):
        return 6*(2*(h+p*z+q*z*z//2)**2+p+q*z+j*z*z//2-u*(1-2*h*z+(2*h*h-p)*z*z))
    a=scalar(0); assert a==sum(t*m for t,m in zip(b,g))
    da=twelve(scalar)//12
    dda=(-scalar(-2)+16*scalar(-1)-30*a+16*scalar(1)-scalar(2))//12
    H=(dda,)+(-h*da,)*3; box=-dda-3*h*da; b2=sum(t*t for t in b)
    assert 12*(x*x+(x+y)**2)-4*b2+a*a==24*x*(x+y)
    L,V3=LV(h,p,q,u,r)
    rhs=-(1+2*r*x)*y-3*h*q-6*p*p+2*u*(h*h+u-p)
    for t,m,k in zip(b,g,H):
        h1=4*k-4*m*box+m*a*a-4*a*t
        h3=m*(12*t*t-6*b2+3*a*a)-8*a*t
        assert 12*t-6*m*a-h1-r*h3==(36*L if m<0 else -36*L-24*(j-rhs))
    def flow(z): return LV(h+p*z,p+q*z,q+j*z,u-2*h*u*z,r)
    assert twelve(lambda z: flow(z)[0])==24*h*(j-rhs)
    assert 3*(p*p+L+u-(r+1)*u*u+h*h)+r*h**4==h*V3
    assert twelve(lambda z: flow(z)[1])+72*(rhs-j)==6*((24*(r+1)+(r-1)**2)*u*u-12*u-((r-1)*u-6*p)**2)
    count+=1
print('off-shell jets:', count)

# Two supplements, rational margins
end=R(3,4); a=R(97,100); b=R(101,100); n=200
lo=(2*(a-R(9,n))-R(201,n))*(a+R(1,2))-(72+96+8*b)/n
hi=2*b*(4+b)+2*b*(R(9,n)+b)/n
assert lo>0 and hi<R(51,5) and hi*end<8 and b+hi*end**2/2<4 and 1-6*end/n>a
print('A15.7 bounds:',lo,hi)
l=R(16,100); u=R(26,100); b=R(4,11); p=b/2; z=R(135,1000)
Jhi=R(56,121)-3*l/11-6*l*l
assert Jhi<2*z and p+z*end**2<u and 2*p+z*end**2<R(44,100)
assert R(1,3)-R(182,3000)-6*R(182,1000)**2>0
loss=z/3+6*R(44,100)*z+(4*u+2*b)*u*u
assert loss<R(53,100) and p-R(53,100)*end**4/12>l
x=l*end**2
assert 1+x+x*x/2>3*b
print('A15.8 J upper, loss coefficient, limit:',Jhi,loss,3*b)

# Jet-system RK4, computing q' from the trace with d replaced by L
for (r,stop),n in product(((1,10),(100,2)),(2000,4000)):
    def jet(state):
        h,p,q,ell=state; u=exp(-2*ell); x=h*h-u; y=p+u
        a=2*x+y; da=4*h*y+q-2*h*u
        L=LV(h,p,q,u,r)[0]
        dda=2*L-a-3*h*da-2*r*x*(x+y)
        j=dda-4*(p*p+h*q)-2*u*(p-2*h*h)
        return (p,q,j,h),(y,q-2*h*u,j-2*u*(p-2*h*h),1+2*a,1+2*(a+r*x),L-r)
    state=(0.,)*4; m0=m1=m2=err=0.; fmin=(1.,0.); nmin=1.
    for step in range(stop*n+1):
        first,(y,y1,y2,f,fc,diff)=jet(state)
        m0=max(m0,abs(y)); m1=max(m1,abs(y1)); m2=max(m2,abs(y2))
        fmin=min(fmin,(f,step/n)); nmin=min(nmin,fc); err=max(err,abs(diff))
        if step==stop*n: break
        slopes=[first]
        for den in (2*n,2*n,n):
            mid=tuple(a+b/den for a,b in zip(state,slopes[-1]))
            slopes.append(jet(mid)[0])
        state=tuple(a+(k+2*(l+m)+o)/(6*n) for a,k,l,m,o in zip(state,*slopes))
    if r==1: print(r,n,'%.6f %.6f %.6f %.6f'%(m0,m1/m0,m2/m0,nmin))
    else: print(r,n,'%.6f %.6f %.2e'%(*fmin,err))
```

Observed output:

```text
frame: 4608 curvature entries
off-shell jets: 360
A15.7 bounds: 1447/4000 20261711/2000000
A15.8 J upper, loss coefficient, limit: 20084/75625 716193/1375000 12/11
1 2000 1.736528 1.132347 3.486693 -3.000000
1 4000 1.736528 1.132347 3.486693 -3.000000
100 2000 -15.190282 0.448500 1.17e-07
100 4000 -15.190282 0.448500 7.33e-09
```
