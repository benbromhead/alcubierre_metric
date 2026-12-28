# A04 · Independent physical-relevance review of v4

<!-- review: physics 271442bb4c894edaa16460421fe5723609585413359c4b5594bc8b872f2c989b -->

## Abstract

**HOLD external submission. Retain the mathematical ODE companion.** For the unreduced tensor law with $\alpha,\beta<0$, the tuned solution has $\Lambda|\alpha|=3r$, $|\alpha R_b|=6$, $|\alpha\ddot R_b/R_b|=1+2r$, and central metric and null coefficients $-1,-1-2r$. I find the global construction and negative, absolutely convergent achronal average convincing. **No turn** at positive $r,d$ passes the simultaneous unit test (19). Even allowing a different cosmological constant, ordinary unitary conformal matter in the stated class cannot give the required trace on the quartic geometry. There is no semiclassical ANEC counterexample here. I also support **separately**, analytically, the sharp turn in A15.7 for $r\ge200$ and A15.8's unattained mixed-amplitude infimum $12/11$. Neither is in v4 or the formal result. Independent clean replay, historical source gaps and **human specialist review in quantum field theory on curved spacetime** remain outstanding. This is an agent assessment, not submission clearance.

## 1. Evidence and scope

I reviewed [v4](open-vacuum-bounce.md), 51,148 bytes, SHA-256 `271442bb4c894edaa16460421fe5723609585413359c4b5594bc8b872f2c989b`. The original evidence checkout's same-named file was **v3**; I used the assigned v4 bytes, including the changed abstract, §§2, 6–7 and references. I checked the earlier texts' bindings against public raw files at the indicated revisions, the five report hashes against the original checkout, and the [R13 history](../../logs/20261228T060002Z.md#bounce-review). Order below is the recorded revision order, not a reconstruction of the original build environment.

| Evidence | Revision / role | SHA-256 |
|---|---|---|
| Original | `09bb91e` | `1e4a20e6f53ef1f902da5275b3144ae36ef29e8f0a5f4e437727c2c690f913d8` |
| [1st report](open-vacuum-bounce.review.md) | `09bb91e`, original | `6c0f8804cedf5267663331471f28e3cb2bf9b0001c28f6d77ee94500e4f49bc0` |
| [2nd](open-vacuum-bounce.review2.md) | `73387c7`, original, correctness | `f341cee9da64a818c27567c47545360ddc7f5723935239605418e1c779c1abd0` |
| [3rd](open-vacuum-bounce.review3.md) | `73387c7`, original, physics | `0292149c277638521db21f66899a4998c1a377274c8ebd67e323cb9bee6a2af9` |
| v2 | `fdf8f32`, after proof backfill `8c403a4` | `2961811dc472d5985c9c7f9f94b2e80f0f11606fde88226c03e5fe549e51c66d` |
| v3 | prior draft, 43,891 bytes | `6b332b04241da63c7152398fed076ef56bcf11ca26a8478c66e0e29fdbc85125` |
| [4th](open-vacuum-bounce.review4.md) | v3, correctness | `358b51159ce5f3e6714a51125cf7b77bf55c2bad9a0d0c1c10e47abc1e7bf556` |
| [5th](open-vacuum-bounce.review5.md) | v3, physics | `a4d6e9dd2cff96188f2383a7fea999f9dff9227d048e05bb8f71f496f59f9531` |

Neither the initial recommendation nor a register's mass closeout transfers. Request sources: [002](../../logs/002-six-draft-review.md) `4003a69e`, [003](../../logs/003-review-requests.md) `f7b883ed`, [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) lines 70–80, [012](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md) line 71, [029](../../logs/029-draft-and-request-reconciliation.md) line 8 and [v3 closeout](../../logs/20261228T060002Z.md) `038a019e`, R13 and A15.1–6. Reference numbers below are v4's.

| Symbol | Meaning in this report |
|---|---|
| $S,B,T^Q$ | Total $G$, residual $G-T^Q$, prescribed local term in gravitational units |
| $\kappa,\ell_P,\sigma$ | $8\pi G_N$, $\sqrt{G_N}$, $\sqrt{-\alpha}$ with $c_{\rm light}=\hbar=1$ |
| $r,d,K,m,\mathcal M$ | $\beta/\alpha$, $\Lambda\sigma^2/3$, $1+r$, $\max(1,r)$, $m\sigma^2$ |
| $s,h,p,q,U,b$ | $t/\sigma,\sigma H,h',p',\sigma^2/a^2,U_b$; prime means $d/ds$, dot means $d/dt$ |
| $D,E,A$ | $h^2-U,p+U,2D+E$, respectively $\sigma^2X,\sigma^2Y,\sigma^2R/6$ |
| $L,F,V$ | Scaled residual density divided by three, ODE right side in (7), auxiliary function in (9) |
| $f,F_c,B_T$ | $1+2A$, $f+2rD$ (v4's $F_{\rm eff}$), mixed scalar/Ricci test in §6.3 |
| $E_4,\zeta,\zeta_E$ | Euler density, full Lorentzian and Euclidean source-action coefficients of the $R^2$ integral |

## 2. What the physics does and does not imply

**Reduction and sign (§§2–3).** With $(-+++)$, the unit hyperbolic slice contributes $-a^{-2}$ to the spatial sectional curvature. In an orthonormal frame $R_{0i0i}=-(X+Y)$ and $R_{ijij}=X$ for distinct spatial indices: the first follows from $-\ddot a/a$, the second from the slice curvature plus $H^2$. Thus the mixed Ricci eigenvalues are $3(X+Y)$ and $3X+Y$ (triple); the mixed scalar Hessian entries are $-\ddot R,-H\dot R$ (spatial triple). Off-diagonals vanish by isotropy. The independent contraction in §8 checks both Einstein equations and both traces before imposing dynamics. In particular $\sigma^2(\rho_B,\rho_B+P_B)=(3L,-2(q'-F))$. Conserving $L$ alone would allow the false static tuned solution: $h=p=q=0,U=1$ gives $L=r$ but $F=1+2r$. No division by $h,f$ or $F_c$ at a turn is justified.

**Trace and state (§6.2).** The two traces are $-6\Box R,E_4/2$ with $\sigma^4E_4=24D(D+E)$. At the quartic center only $\Box R=-6(2d+b)/\sigma^4$ survives in this pair; at infinity only $E_4\to24h_*^4/\sigma^4$ survives. At fixed constants this identifies the two coefficients. Allowing $\Lambda$ to vary does not repair the sign: the leading differences of $\sigma^2 R,\sigma^4 E_4$ from their central values are $(3,-12b)(2d+b)s^2$ but both differences are positive late. Thus $1,R,E_4$ are independent and (15) with $\alpha\ne0$ gives independence of $1,\Box R,E_4$. This fixes the triple **on the same metric**, not the Newton constant independently, and excludes neither extra traceful sources nor arbitrary nonconformal theories. A homogeneous isotropic traceless conserved difference leaves $a^4\rho$ constant, not an automatically vanishing state contribution.

**Dictionary (§§2, 6.2).** Physical stress has dimension length$^{-4}$ and enters multiplied by $\kappa$; both coefficients have dimension length squared. With real conformal scalars, massless Dirac fermions (half per Weyl/Majorana) and Maxwell fields counted by $n_s,n_D,n_v$,

$$
N_E=n_s+11n_D+62n_v,\quad
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+6n_D+\chi n_v,N_E)+(-12\kappa\zeta,0).
$$

Here $\chi=-18$ for the quoted zeta/point-splitting prescription and $+12$ for dimensional regularization. The full Lorentzian $+\zeta\int\sqrt{-g}R^2$ varies with respect to the inverse metric to $-\zeta H^{(1)}$ per unit volume, so stress shifts by $2\zeta H^{(1)}$ and $\Delta\alpha=-96\pi G_N\zeta$ (half this for half the action). The two factors $-i$ from the volume continuation and $I_E=-iI_L$ give $\zeta_E=-\zeta$, consistent with [14]'s $+12\zeta_E$. The left metric action has **positive** $R^2$ coefficient $-\alpha/6$; the Euler tensor is not a second such local variation. None of these operations changes $\beta=2\kappa a_4/(4\pi)^2$. The collider bound with positive stress two-point normalization excludes the required sign for the precise class in v4, not for every theory called quantum matter.

Ignoring the sign and matching the magnitude alone gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$, $\ell_P^2(|R_b|,\Lambda)=1080\pi r(2b,d)/N_E$. At $r=d=N_E=1$ this is $0.0297$ Planck lengths and approximately $(6786,3393)$ in inverse squared Planck lengths. Even hypothetical simultaneous Planck suppression of these two numbers needs $N_E\gg1080\pi r\max(2b,d)$; it does not suppress the coefficient-scale ratios. The actual sign is impossible for any nonempty such list.

**Residual and energy (§6.4).** $B=-\Lambda g$ is a genuine cosmological term; equivalently a constant minimally coupled scalar at a stationary potential with value $\Lambda/\kappa$ could supply **only that part**. No dynamical material origin of the model term, renormalized state, fluctuation test or control of higher orders follows. Global pointwise tests below; “no” means a violation somewhere. Pairs are $\sigma^2(\rho,\rho+P)$ at the tuned center.

| Tensor | Pair | NEC | WEC | DEC | SEC |
|---|---|---|---|---|---|
| Residual $B$ | $(3r,0)$ | saturated | yes | yes | no |
| Total $S$ | $(-3,-2)$ | no | no | no | no |
| Local $T^Q$ | $(-3-3r,-2)$ | no | no | no | no |
| $-\alpha H^{(1)}/6$ | $(-3,4r-2)$ | no | no | no | no |
| $-\beta H^{(3)}$ | $(-3r,-4r)$ | no | no | no | no |
| Independent quantum stress | unspecified | unknown | unknown | unknown | unknown |

The residual has $\rho+3P=-2\Lambda$. At any minimum $E>0$, so $S,T^Q$ have scaled null sum $-2E$ and the third correction $-4rUE$. For the first correction it is $-2(1+2rD)E$: on the final expanding branch pass between two positive levels of $D$ below its limit, taking the last lower level before the upper one. Somewhere $D>0$ and $D'=2hE>0$. This defeats all four conditions even for $r\ge1/2$. Positive multipliers preserve the verdicts for the unscaled tensors. The verdicts, not the tuned pairs, extend to the displaced, three-turn and supplementary examples; in general $\sigma^2\rho_B=3d$.

**Order reduction (§6.4).** At fixed $\Lambda$ the vacuum zeroth order has $X_0=\Lambda/3,Y_0=0,H^{(1)}=0,\rho_3=-3X_0^2$. Thus $H^2=a^{-2}+X_0+\beta X_0^2$ through first order. It cannot vanish for $|\beta|X_0=rd\ll1$. This argument never divides by $\dot a$; the tuned family itself does not hold $\Lambda$ fixed in a common coupling rescaling. In particular small $rd$ is not sufficient for the exact fourth-order orbit to be perturbative. A sign crossing of $f$ rules out a globally regular positive-derivative transformation, not by itself a proof of a propagating ghost or a PDE instability.

## 3. Scales, turns and global domain

**Floors versus samples (§6.3).** At a quartic center $\sigma^2R_b=-6b$, $\dot R_b=0$, $\sigma^4\ddot R_b=6(2d+b)$; the relative length is $\sigma/\sqrt{1+2d/b}$. The frame curvature maximum there is $b/\sigma^2$. Since $Kb^2-b=d>0$, $\mathcal M|R_b|=6mb>3$ and $\mathcal M|\ddot R_b/R_b|=m(1+2d/b)>1$. If $C_P$ bounds $|p|$, then

$$
1-2b-2C_P\le\min f\le1-2b,\qquad
1-2Kb-2C_P\le\min F_c\le1-2Kb.
$$

These are attained minima because the limits exceed the central values. Both cross zero for $b=1$; for $r>1,\ d<(r-1)/4$, $f_b>0$ and this argument does **not** show a crossing of $f$. For displaced data use $\sup U$ in the lower estimates. At a turn put $z=p-U$; $F_c=-rU-(d+z^2)/U$. Maximizing $2p-\sqrt{1+4K(d+p^2)}$ gives $p=\sqrt{(1+4Kd)/(4Kr)}$ and $F_c\le-\sqrt{4rd+r/K}$, not a lower bound over time. Section 8 reproduces the sampled $r=1$ ratios and the $r=100$ dip to $f\simeq-15.190$ at $s=0.4485$ with a different integrator. Its drift is not the draft's RK4 drift. Neither computation encloses extrema. A smaller central denominator for $E$ does not compare two ratios when their numerators also change.

**All-turn attack.** At $h=0$, $K U^2=U+p^2+d$ implies $mU>1/2$ and $rU=1+2z+(z^2+d)/U$. Passing the unit scalar amplitude would force $m|z|\le1/6$, $mE>5/6$, $-F_c\ge rU>2/3$. But (6) gives $m|A''|=m|F_c E|>5/9>|A|$. Hence not even a simple turn or maximum can pass both tests. Separately $2rU\le4B_T/3$, $2|z|\le B_T/3$ imply $B_T\ge rU-2z>1$. This mixed-eigenvalue result is not (19). On the quartic orbits the sign change of $R$ alone excludes every finite global relative first-derivative cutoff by Grönwall; (15) at zero also requires $A''+3hA'=2d+2rD^2>0$. No assumption about division at a zero is needed for the nonzero-center test.

**Escape and return (§§4, 6.1).** At a quartic datum $q'=2d+b>0$ gives the relative quartic coefficient $(2d+b)/24$. Once $h>0$ and $U\le U_0<b$, (14) gives $hV\ge(b-U_0)d/b=:m_b>0$, preventing a return. The upper bound $V'\le Cb^2$ controls $h,p$ on finite intervals, then $q$ via $V$ and $\ell$ by integration. Before assuming any decay, $(\log V)'\le-CbU'/(2m_b)$ makes $V$ bounded above, $h$ bounded below. The square in (10) then gives $p\in L^2$ and bounded $q,q'$ exclude nondecaying $p,q$. Thus $h_*^2+rh_*^4=d$. Solving the constraint for $q$ **only on that tail** gives the printed second row of $M_*$; the positive coefficients of its quadratic factor and $-2h_*<0$ ensure exponential linear decay. Absorbing the quadratic remainder on the converged tail by variation of constants gives integrable $h-h_*$, genuinely enough for positive finite asymptotic prefactors. Reflect the past. No uniform $d\downarrow0$ estimate.

The strict entries survive compact-time perturbations within the regular constraint ($L_U=2Kb-1>0$). Near displaced $p(0)=+\epsilon$, $q(0)=h(0)=0$, $KU^2-U=d+\epsilon^2$, positive $q'$ gives $p\ge\epsilon$ on the short interval and $p>\epsilon/2$ on a smaller neighborhood. Opposite endpoint signs give one simple crossing. With $-\epsilon$ the central crossing reverses, requiring two more; four contradict $h'''>0$ by Rolle. The outer crossings have positive slope by strict decrease then increase of $p$. This tests openness, not stability of a quartic bounce.

**Domain, achronality, extension (§5).** $w=e^{-x}$ covers the entire upper half-space. Adding the rest of the auxiliary Minkowski wedge is conformal, not an isometric extension. Along any AC future timelike competitor $\eta-x$ strictly increases, even allowing transverse motion. On the line $d\lambda=a\,dt$, $G_{kk}=-2Y/a^2$, $B_{kk}=0$; $a$ has a positive floor, both affine ends are infinite, and (13) bounds the absolute integral by $4(C_P+1)e^c/(c\sigma^2)$. Both $H/a$ boundary terms vanish separately; the strictly negative bulk in (4) follows without a principal value. The coordinate endpoint argument is valid: bounded time controls $x$ and then $e^{-x}$ on a tail.

Separately, full hyperbolic distance bounds causal reach in the conformal product, with minimizing arcs, so diamonds are closed in compact strips times compact balls. Time is temporal. For any affine geodesic with spatial projection $Z$, $a^2dZ/d\lambda$ is spatially parallel of norm $P_0$. Writing $v_\lambda=d\gamma/d\lambda$, the constant geodesic norm gives $(dt/d\lambda)^2=P_0^2/a^2-g(v_\lambda,v_\lambda)$. Both speeds stay bounded, including at spacelike turns, and compact tangent-bundle containment on finite intervals permits continuation. Thus **all** geodesics are complete; ordinary global hyperbolicity and timelike completeness give same-dimensional Lorentzian $C^0$-inextendibility by [9]. This is not inferred from one complete line or from (5).

## 4. Independent supplement checks — outside v4 and outside Lean

**A15.7.** [Journal lines 1–38](../../logs/20261228T200002Z.md#L1-L38), 2,704 bytes including final LF, SHA-256 `d93f300c7b269db19a914f506751a1a86d152672e1d4c0a0a7ae22bd277934df`. **Supported** for every $r\ge200,d>0$. With the optimizing $p_0$ above and $U_0=p_0+1/(2K)$, $rp_0^2=d+1/(4K)$, so the turn satisfies the constraint, is simple, and gives equality. Local equality allows any $q$; the global argument takes $q=0$. In particular it must actually escape $U_0>b$, not invoke (14) at zero.

Using the journal's $x=\sqrt{rb}\,s$, $w=\sqrt{r/b}\,h$, $P=p/b$, $Q=q/(\sqrt r\,b^{3/2})$, $u=U/b$, I get $dw/dx=P$, $dP/dx=Q$, $d\log u/dx=-2w/r$ and $dQ/dx=F/(rb^2)$, exactly the displayed rescaling (including the $2w^2u/r^2$ term). Since $0<1/b<K$, $1/2<P_0^{\rm sc}=p_0/b<1.01$ and $u_0-1=P_0^{\rm sc}(1-\sqrt{r/K})<P_0^{\rm sc}/(2r)$. On the proposed box my rational lower and upper bounds on $dQ/dx$ are $0.36175$ and $10.1308555$. Positive slope initiates the zero faces. Through $x=3/4$, $Q\le7.65$, $P\le1.01+5.1(3/4)^2<4$, $P_0^{\rm sc}x\le w<4x$ for $x>0$, and $u\ge e^{-4.5/200}>.97$. Smooth continuation closes the box strictly. Integrating the lower bound on $w$ improves $\log u$ to less than $-P_0^{\rm sc}/(16r)$ there. Now (14), reflection and §5 apply. Strict entry persists near these data, equality need not. This proves sharpness **at a turn among global one-bounce orbits**, not a time minimum, not a necessary threshold of 200.

At this turn $f=r/K>0$ but $F_c<0$, $\mathcal M|R|=3r/K>1$, $\dot R=0$, and $\mathcal M|\ddot R/R|=2rK(-F_c)E$. The latter exceeds one since $-F_c\ge\sqrt{r/K}$ and $E>1/(2K)$. Optimizing the null coefficient does not rescue perturbativity.

**A15.8.** [Journal lines 58–82](../../logs/20261228T200002Z.md#L58-L82), 2,394 bytes including final LF, SHA-256 `135e046ebabeaaf23fdfd5db163f0a872814b8f87d88380ae14b970d95670c43`. **Supported.** For $y=p/U$, the positive denominator $1+r-y^2$ gives a strict lower bound $B_T>\max(6|1-y|,r\max(3|y|,|y-2|))/(1+r-y^2)$. Outside $(-1,1)$ the quotient is at least three; inside, its reciprocal is at most $(1+y)/6+1/\max(3|y|,2-y)$, increasing to $11/12$ at $1/2$ then decreasing. Strictness uses $d>0$.

For $r=2,y=1/2$ the finite-interval $d=0$ test is legitimate: substituting in (7) gives exactly the stated damped $q$ equation for $r=2$. My upper forcing bound is $20084/75625<.27$; the lower constant is positive and the quadratic loss $716193/1375000<.53$. With nonamplifying integrating factor these give $.16<2/11-.53(3/4)^4/12\le p\le2/11+.135(3/4)^2<.26$. No hit would give $U(3/4)\le(4/11)e^{-.09}<1/3$. At the hit $U'<0$, so a short strict exit persists for small positive $d$ with $p>0$ on the compact interval. Only then use (14) and reflection. Thus $B_T=3U\downarrow12/11$ on global single-bounce solutions as $d\downarrow0$, not attained and not optimized over all times. At the minimum $f=1-U$, $F_c=1-5U$; $\mathcal M|R|=6U\to24/11$, $\dot R=0$ and $\mathcal M|\ddot R/R|=6(5U-1)\to54/11$. Both tests remain expensive even as $\Lambda\sigma^2\to0$.

**New physical scope check (analytical only).** Neither supplement offers a trace-sign loophole even with a constant shift. At either symmetric simple minimum $A<0$, $D(D+E)=-Up<0$, $A''=-F_cE>0$ and
$$
[D(D+E)]''=D''E+D A''=E(4pU-U-2d).
$$
Here $D''=2pE$ and (17) eliminates $U^2$. The last factor for A15.7 is $(4-2r)p^2+(2/K-1)p<0$; for A15.8 it tends to $-12/121<0$. Both invariants tend to positive values on the tail. Hence the same independence argument as in §2 applies to these supplementary families (small positive $d$ for A15.8). It is not a claim about arbitrary nonsymmetric turns.

## 5. Prior art and limits of the application

- [1, v2 p. 2, Flat/Open theorem, (4), (6)](https://arxiv.org/pdf/2510.13971v2#page=2) assumes nonstaticity, positive $C^2$ scale factor, bounded invariants and null completeness. [Publication metadata](https://api.crossref.org/works/10.1103/mn3v-myzc) confirms *Phys. Rev. D* **113**, 083530 (2026). [2, v2 §2 (2.1)–(2.6), Theorem 1 (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=4) uses complete spatial slices, both affine ends, independent limits and the same affine weight. The general liminf obstruction is not absolute convergence. Neither solves this prescribed source problem.
- [3, scan pp. 10–11 (1)–(6), (12)–(15), (18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2): I opened the image pages directly (PDF SHA-256 `5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74`). $+---$, conformal time, negative RHS in (2), finite removal of the fourth derivatives after (5), $J_{00}=a^{-2}$ giving comoving $a^{-4}$, positive quadratic minimum and asymptotically Milne expanding branch (15), (18). Not a duplicate. V4's caveat about its author's scan access need not be mistaken for a failed comparison here.
- [5, v1 (2.1), (2.12)–(2.14), §III (3.1), (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9): $G_N=1$, same first tensor, opposite third with positive multiplier, $+3X^2$ temporal entry in their curvature convention, and a radiation-free exact **closed** $\cosh$ solution as well as reduction of order. [14, v4 pp. 6–8 footnote 2, (2.3)–(2.11), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=6) fixes the positive sphere curvature, field counts, both vector prescriptions, Euclidean shift and closed continuation. A de Sitter open slicing has $X>0$, impossible at an open turn. No state transports by changing that sign.
- [6, v3 (1)–(2) and following text, (7), (23)](https://arxiv.org/pdf/1301.5002v3#page=2) uses removable type D, zero flat stress, and a bracket twice the raised $H^{(3)}$. [7, v2 pp. 3–4 (1.1), App. C.3 (C.27)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=3) gives $1/3\le a_4/c_4\le31/18$ for the parity-preserving unitary unique-stress class, with $c_4=\pi^4 C_T/40>0$ by stress two-point positivity. Effective structures in (C.27) need not be literal free species. [8, v2 Condition 1, pp. 2–3](https://arxiv.org/pdf/0705.3193v2#page=2) requires induced quantum plus classical stress self-consistently in the semiclassical regime; a conserved tensor of the right shape is insufficient.
- [9, v4 p. 1 Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1) requires smooth (at least $C^2$), time-oriented, globally hyperbolic and timelike geodesically complete; verified separately above. [16, v2 (6)–(9), text following (9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=2) assumes a positive metric derivative, uses the opposite flat scalar sign, and has no additional Euler tensor. Its focusing conditions are not simply residual NEC.
- [15, scan p. 3730, end of §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) (PDF `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`) distinguishes a perturbative selection from unconstrained quantum-origin higher derivatives. [10, v1 (2.3)–(2.5) and after, (3.2)–(3.11), (3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7) has the opposite third tensor on the left, $\hbar\alpha_3=-\beta$, divides by $\dot a$ after (3.8), and shifts the constant in (3.17) consistently. **S11b.1**: expanding that preprint's separate flat-radiation (3.12)–(3.13) gives a *minus* on $\tilde\alpha_3/\tilde a_0^6$, unlike (3.14). Not used in the vacuum comparison; no assertion about the journal printing.
- **Unchecked primary equations, no priority finding:** [4, Anderson II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [12, Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [17, Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271) returned 401. [11, Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) and [13, Azuma–Wada](https://doi.org/10.1143/PTP.75.845) gave metadata only; [alternative scan listing for 11](https://www.researchgate.net/publication/222625284_A_New_Type_of_Isotropic_Cosmological_Models_Without_Singularity) was blocked. Obtain lawful texts and compare curvature, radiation, derivative selection and end conditions before claiming novelty. Abstracts do not resolve these questions.

## 6. Formal scope and provenance

I matched all nine [public files at `ac594619384a5e967345031d24b2ecf6b5ba4809`](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) to the original checkout, including [checksums](../proofs/anec-m2gh-u3-all/SHA256SUMS), `src/Statements.lean` (imports Mathlib), [receipts](../proofs/anec-m2gh-u3-all/receipts.json) and the seven bound input hashes. Public raw source at `8c403a4` already has these two hashes:

1. [Challenge.lean](../proofs/anec-m2gh-u3-all/Challenge.lean), 285 lines: `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`.
2. [src/Main.lean](../proofs/anec-m2gh-u3-all/src/Main.lean), 3,185 lines: `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`.

First 271 lines agree. Challenge 26–64 fixes curvature and tensors (comments are not a state construction); 103–134 requires the full affine real line, nonzero null tangent, AC future timelike competitors and the total contraction. Lines 158–191 fix chart signature/time, conservation, all components and separate integrability. Lines 199–237 and 245–271 impose the smooth conformal map, residual NEC/WEC, chart causal endpoints and **existential** nonnegative $\Lambda$. Lines 279–282 match Main 3162–3183: three negations for each strict negative pair, by law inclusion; the specification's `sorry` is not the proof.

Main 746–747, 852, 925, 951, 1099 reduce the horospheric metric; 1938–1973, 2035–2044, 2744–2748, 2863–2867 give the tuned field, estimates and true global solution. Lines 2961–2973 and 3090–3103 use $3r/\sigma^2$, not an independently fixed $\Lambda$. Lines 1805–1815 and 3060–3075 supply integrability and strict negativity for the actual geodesic. Not exported: parity, Taylor jet, exact (4), whole-space inextendibility, asymptotics, free-$d$ extensions, energy table, QFT interpretation or either supplement.

[Toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) `leanprover/lean4:v4.35.0`; [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) disables both implicit options. [Resolved manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake and export HEAD despite input tag `v4.35.0`; other resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) targets only `MasterConjecture.m2gh_open_neg_all`, nanoda enabled, permits `propext`, `Classical.choice`, `Quot.sound`.

Read-only status for `anec-m2gh-u3-all`: intact challenge, created 2026-12-12 04:21:22 UTC → proved submission 181 at 04:22:32, zero errors/sorries and those three axioms → 141 plain accepted/0 at 04:24:15 → 142 paranoid accepted/0 at 04:31:15. Both bind both hashes and report nanoda and default Lean; 142 adds leanchecker-paranoid, lean4lean, con-leche and con-ron. These are historical unsigned records, **not** independent verification by me. Per the [guide](../proofs.md), historical manifest warning, actual dependency cache, original raw logs and ordered pre-export changes cannot be resolved by snapshot comparison. Missing build artifacts/history are internal-only, not replayable from this bundle. Require an independent pinned clean replay recording actual revisions, warnings, modes and logs. No proof job run.

## 7. Individual dispositions on v4

| Request | Recheck and disposition (A04 only) |
|---|---|
| R13a | Met §5: isotropy, spatially constant pressure and geodesic comoving flow; Bianchi suffices. |
| R13b | Met §§4, 7: evenness and quartic jet analytical. |
| R13b.1 | Met §§2, 5, 7: exact integral explicitly separate from (5). |
| R13c | Met ref. 1: publication and preprint equation version both identified. |
| R13d / R1 | Public archive met; replay and historical provenance partial, §6 above. |
| R13e | Optional strengthening met analytically §6.1, not certified. |
| R13M1 / A04-M1 | Met §6.3 for both radii and now all turns. |
| R13P1 / A04-P1 | Met §§6.2, 6.4: fixed-constant trace and order reduction. |
| R13P2 / A04-P2 | Met §6.3: separate floors, turn ceiling and finite grids. |
| R13v3M1 / A15.2 | Met abstract and §6.1: explicit lower bounds, limiting rates and separate prefactor proof. |
| R13v3M2 / A15.3 | Met §6.1: three-turn guard; open set displaced. |
| R13v3M3 / R13v3P4 / A04-P4 | Met §6.2: explicit Euclidean sign and full-action factor. |
| R13v3M4 / A15.4 | Met §6.3: scalar zeros and distinct mixed-amplitude test. |
| R13v3P3 / A04-P3 | Met title, abstract, §2: tensor parameters, action sign, restricted unitary class. |
| R13v3P5 / A04-P5 | Met locally. **Open cross-paper R23v3E4:** [synthesis](frw-anec-classification.md) `3ad5d4b8`, lines 602–608, 634, 684 and Table B.2 still need the analytical identity label, grid scope, ratio qualification and explicit historical `2961811d` versus current binding. No sibling clearance. |
| A15.1 / .5 / .6 | Met analytically: §6.3 local optimizer and arbitrary-turn unit exclusion; §6.2 constant-shift independence. A15.7–8 reviewed separately above. |
| S04a (.1, .4, .5) | Met abstract and §§3–5: ODE, signs, numbers, completeness and credit for inextendibility. |
| S04b (.2) / S04c (.3) | Met §6.1: independent positive constant versus tuned witness; constrained persistence, not stability. |
| S04d (.6) / 029 | Heading and former raw table-header bar fixed; R13 items separated above. |
| R2 / S10b (.6) | Met locally: species, units, scheme and numerical regime. |
| R3 / S10.1 | A02-specific; joint test here fails. No general slow-variation resolution. |
| R4 / R6 | A02 cut/proper-map and A01 sphere not applicable. Full hyperbolic domain and extensions checked. |
| R5 | Met §§2, 6.4: residual versus total, model, individual corrections and unknown state. |
| R7 / S10a (.2) | Detailed continuation merits a companion, not a second classification. Keep shared reduction and synthesis map. |
| R8 / S10.5 | Open: mandatory independent human QFT-on-curved-spacetime review of actual submission revision. |
| R9 / S10c (.3, .10) | Met locally: cosmology, not propulsion, pipeline reproducibility or a physical-state theorem. Keep P05 separate. |
| S10d (.7) / S10e (.8) | Met locally: tests, source and completeness differentiated; heading, notation crosswalk to $U_s,D_s,\mathcal F_{\rm ode}$ and numbered sources. |
| S11a (.9) | Open: [4, 11–13, 17] full equations inaccessible. |
| S11b (.9), S11b.1 | Comparisons met for the identified texts; radiation journal sign unchecked, not relied upon. |
| S12a / S12b (.4–5) | Independent physics calculation below; no attestation of another fresh review. Tensor reduction and available chronology checked, replay limits as above. |
| S12c | Individual findings here, hold remains; no automatic transfer or human signoff. |

**New minor A04-P6 (§6.2).** Add [7, App. C.3 immediately after (C.31)](https://arxiv.org/pdf/1603.03771v2#page=37) alongside (1.1): the ratio alone cannot determine a sign. The needed positive normalization is present there; the conclusion survives. **A04-P7 (scope guard, §6.3).** If incorporating the supplements, keep “turn among complete orbits” distinct from an orbit-wide optimum, retain the sufficient $r\ge200$ and limiting $d\downarrow0$ qualifiers, and include the failing physical scales in §4 above. No new fatal objection to the scoped v4 theorem.

## 8. Standalone independent calculation and observed output

Command: `python3 -` with this block on stdin, assertions enabled (ran in isolated Python eval, standard library). No evidence code used. At $\sigma=1$, code `H,P,T,J,u` are $h,p,q,q',U$; `b,n` here are **mixed Ricci entries**. The orthonormal geometry in §2 implies the Kretschmann scalar $12(X^2+(X+Y)^2)$. The divisions are exact by parity and $6\mid R$. The off-shell differences have separate degrees at most $(4,2,1,1,2,1)$ in loop order; the grid suffices by polynomial interpolation, conditional on that geometry.

Independently evolve the trace (15), **not** the draft's RK4 system. With $v=A'$ and $U=h^2-D$, use $h'=A-D-h^2$, $D'=2h(A-2D)$, $v'=2d-A-2rD(A-D)-3hv$. The tuned $d=r$ initial constraint is monitored, not imposed at each step. `conv` multiplies Taylor series in the fractional step through order eight. Columns: $r$, steps/unit, sampled peak $|E|$, sampled active $D_1,D_2$, sampled minimum $f$, its time, sampled minimum $F_c$, maximum sampled constraint drift. Only $r\ge1$ here, hence the $r^{j/2}$ factors. Last line checks rational box margins for A15.7 and A15.8. This is neither interval integration nor a Lean certificate.

```python
from itertools import product
from fractions import Fraction as Q
N=0
for H,P,T,J,u,r in product(range(-2,3),range(-1,2),(0,2),(-1,1),(1,2,4),(1,5)):
    X=H*H-u; Y=P+u; Z=X+Y
    b=3*Z; n=Z+2*X; R=b+3*n; rr=b*b+3*n*n
    GB=12*(X*X+Z*Z)-4*rr+R*R
    v=6*(T+4*H*P+2*H*u); w=6*(J+4*(P*P+H*T)+2*u*(P-2*H*H))
    box=-w-3*H*v
    def mixed(B,C):
        one=2*C-2*box+R*R//2-2*R*B
        three=B*B-2*(R//3)*B-rr//2+R*R//4
        return 6*B-3*R-one-6*r*three,one,three
    t,e,g=mixed(b,-w); x,i,k=mixed(n,-H*v)
    L=X+r*X*X+u*u+2*u*H*H+6*H*H*P+2*H*T-P*P
    F=-(1+2*r*X)*Y-3*H*T-6*P*P-2*P*u+2*u*(H*H+u)
    assert (t,x-t,e+3*i,2*(g+3*k),GB)==(-18*L,-12*(J-F),-6*box,GB,24*X*Z)
    N+=1
print('jets',N)

def trace_run(r,end,m):
    state=(0.,-1.,-1.,0.); peak=[0.]*3; fmin=(1.,0); floor=1.; drift=0.
    for step in range(m*end+1):
        h,D,A,v=state; E=A-2*D; Ep=v-4*h*E; hp=A-D-h*h
        vp=2*r-A-2*r*D*(A-D)-3*h*v
        Epp=vp-4*(hp*E+h*Ep)
        peak=list(map(max,peak,map(abs,(E,Ep,Epp))))
        fmin=min(fmin,(1+2*A,step/m)); floor=min(floor,1+2*A+2*r*D)
        drift=max(drift,abs(D+r*D*D+2*h*v-A*E-r))
        if step==m*end: break
        a,b,c,d=([y] for y in state)
        for j in range(8):
            def conv(x,y):return sum(x[i]*y[j-i] for i in range(j+1))
            z=(j+1)*m
            a.append((c[j]-b[j]-conv(a,a))/z)
            b.append((2*conv(a,c)-4*conv(a,b))/z)
            c.append(d[j]/z)
            d.append((2*r*(j==0)-c[j]-2*r*(conv(b,c)-conv(b,b))-3*conv(a,d))/z)
        state=tuple(map(sum,(a,b,c,d)))
    print(r,m,'%.6f %.6f %.6f %.6f %.4f %.6f %.2e'%(peak[0],r**.5*peak[1]/peak[0],r*peak[2]/peak[0],*fmin,floor,drift))
for m in (2000,4000):
    trace_run(1,10,m);trace_run(100,2,m)
lo=(2*(Q('.97')-Q(9,200))-Q('1.005'))*Q('1.47')-Q('176.08')/200
hi=2*Q('1.01')*(Q('5.01')+(Q(9,200)+Q('1.01'))/200)
S=Q(3,4); Jmax=Q(56,121)-Q(3,11)*Q('.16')-6*Q('.16')**2
loss=Q('.135')*(Q(1,3)+6*Q('.44'))+(4*Q('.26')+Q(8,11))*Q('.26')**2
assert Q(1,3)-Q('.182')/3-6*Q('.182')**2>0
assert Q(4,11)+Q('.135')*S**2<Q('.44')
print('box',lo,hi,Jmax,loss,Q(2,11)-Q('.53')*S**4/12,Q(2,11)+Q('.135')*S**2)
```

Observed:

```text
jets 360
1 2000 1.736528 1.132347 3.486693 -1.000000 0.0000 -3.000000 1.05e-14
100 2000 16.158651 215.725213 44322.987115 -15.190282 0.4485 -201.000000 1.79e-12
1 4000 1.736528 1.132347 3.486693 -1.000000 0.0000 -3.000000 1.52e-14
100 4000 16.158651 215.728470 44322.987115 -15.190282 0.4485 -201.000000 4.09e-12
box 1447/4000 20261711/2000000 20084/75625 716193/1375000 189059/1126400 9073/35200
```
