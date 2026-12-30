# A04 / R13 · Independent correctness review of v6

<!-- review: correctness cb5e0e4accc1762efc110fada37c7c9f49e02c6aae22c2bf4055e49b1c5c400a -->

## Abstract and verdict

**Retain as a mathematical companion; HOLD external submission.** Agent assessment, not human peer review. I find no counterexample to the scoped results of [v6](open-vacuum-bounce.md). For negative tensor parameters the tuned open solution has $\Lambda|\alpha|=3r$, central scalar and relative second derivative $6,1+2r$ in $|\alpha|$ units and central coefficients $-1,-1-2r$. No turn at $r,d>0$ passes (19) at one. The all-ratio optimizer and the **all-positive-$d$** mixed curve in (21) both reach the controlled region. The $12/11$ infimum is strict, not an orbit-wide norm. On the exceptional $0<r<1$ geometry the shifted positive-Euler comparison needs negative radiation. Its positive-floor, negative-local-integral window $1/5<r<1/2$ excludes two specific costs, not arbitrary states.

**Separate journal verdict.** A15.15–17a survives as an algebraic state-difference construction and a **conditional** absolute calibration. At $r=1/3,\bar\beta=1/12$ I get local and assigned-scalar integral ratios $1/16,3/4$, respectively; even the *least* positive-addition Wick cost $15/16$ exceeds the local floor $1/8$. This does not supply the original negative Euler coefficient or establish semiclassical control. Missing primary comparisons, historical and replay gaps, a separate same-digest physical assessment and independent human QFT-on-curved-spacetime review remain gates.

## 1. Evidence and notation

I measured 81,411 bytes, 863 lines, SHA-256 `cb5e0e4accc1762efc110fada37c7c9f49e02c6aae22c2bf4055e49b1c5c400a`. The original comparison checkout has **v5**. I checked [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/open-vacuum-bounce.md), fetched the five prior drafts and each prior report at its recorded revision and matched all nine reports to original-checkout bytes. In order (SHA-256 prefixes):

| Revision | Draft / evidence |
|:--|:--|
| `09bb91e` | v1 `1e4a20e6f53e`; [1](open-vacuum-bounce.review.md) `6c0f8804cedf` |
| `73387c7` | [2](open-vacuum-bounce.review2.md) `f341cee9da64`, [3](open-vacuum-bounce.review3.md) `0292149c2776` also v1 |
| `8c403a4` → `fdf8f32` | proof backfill before v2 `2961811dc472`; no relabeling of reports as v2 |
| `eebfdfa` | v3 `6b332b04241d`; [4](open-vacuum-bounce.review4.md) `358b51159ce5`, [5](open-vacuum-bounce.review5.md) `a4d6e9dd2cff` |
| `f278be8` | v4 `271442bb4c89`; [6](open-vacuum-bounce.review6.md) `8b5ba57a4a54`, [7](open-vacuum-bounce.review7.md) `4a1d3f187780` |
| `99c279d` | v5 `5cce8daa84b40cfee5511d3669b72a677986a9d9f7bd851879cd703fd9a0b61f`; [8, correctness](open-vacuum-bounce.review8.md) `550f20c02690878d74cd6c55119e7530108470fd2c8a81bde4d735a04c231668`, [9, physics](open-vacuum-bounce.review9.md) `9c12789159c5d84d1b4cc28efd55938fd626a5d95ba80922a64b27df840b7b40` |

I used the two v5 reports as objections, not endorsements; the early favorable recommendation does not override later holds. [29 Dec 11:00](../../logs/20261229T110003Z.md) `398c234ad3762b79` (especially lines 1–121, 191–261) and [12:00](../../logs/20261229T120003Z.md) `4914ca75e9b152b2` (7–57, 128, 282–308) are distinct evidence. [30 Dec 07:00, lines 1–59](../../logs/20261230T070002Z.md#L1-L59) only, 10,104 bytes **including last LF**, SHA-256 `81a1e7a7567edcbb3b67e824345d48b9ca6dd933cf446e5414a20a95d9259b57`. Equation numbers and [1]–[19] follow v6; [20]–[26] below are journal sources.

| Symbol | Meaning in this review |
|:--|:--|
| $G,T^Q,S_{\rm res}$ | Total Einstein source, (1), residual $G-T^Q$; $\rho,P$ denote rest density and pressure |
| $\ell_P,\sigma,r,d,K,m,\mathcal M$ | $\sqrt{G_N},\sqrt{-\alpha},\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r),m\sigma^2$ |
| $a,t,s,\ell,h,p,q,j$ | Radius, cosmic time, $t/\sigma,\log(a/\sigma),\ell',h',p',q'$; prime is $d/ds$, dot is $d/dt$ |
| $H,X,Y,U,D,E,A$ | $\dot a/a,H^2-a^{-2},\dot H+a^{-2}$; last four are $\sigma^2(a^{-2},X,Y,R/6)$ |
| $L,F,V,C,b$ | Constraint, evolution RHS, auxiliary function and square constant (6)–(10); $b=U_b$ solves $Kb^2-b=d$ |
| $f,F_c,B_T,z_T$ | $1+2A$, null multiplier $f+2rD$, mixed turn amplitude, turn difference $p-U$ |
| $p_T,U_T,y,N,\Delta,z,w,Z,B_a$ | Initial turn values, $p_T/U_T,\log(U_T/b)/2,1/(2K),e^\ell,z',z^2,A+\Delta$ |
| $\eta,\lambda,I$ | Conformal time, affine parameter $d\lambda=a\,dt$, integral on §5's null line |
| $\mathcal W,\mathcal J,\kappa,U_c,N_c,Z_c$ | $D(A-D),2hA'-AE$, (22)'s squared end rate, central $U$, their sum, $\operatorname{sech}^2(\sqrt\kappa s)$ |
| $\bar\alpha,\bar\beta,\bar d,\omega,t_B,\bar m$ | $\widetilde\alpha/\sigma^2,\widetilde\beta/\sigma^2,\widetilde\Lambda\sigma^2/3,\widetilde\alpha/\widetilde\beta,\bar\beta/(1-r),\max(\lvert\bar\alpha\rvert,\bar\beta)$ in original units |
| $C_{\rm rad},\mathcal C,B,c_R,p_R,\lambda_R$ | Signed geometric radiation constant, $-C_{\rm rad}/\widetilde\beta$, positive Euler coefficient, $\mathcal C/3,B/a_{\min}^2,B\widetilde\Lambda/3$ in A06d |
| $\chi,V_\chi,T_\chi,J_\chi,W$ | $a\phi$, added variances of $\chi,\partial_\eta\chi,\nabla\chi$ (last traced), $8\pi G_N V_\chi/(6a^2)$ |

## 2. Reduction, continuation and global geometry

**Metric check.** In the orthonormal frame dual to $dt,a\,dx,ae^xdy,ae^xdz$ the only nonzero brackets up to antisymmetry are $[e_0,e_i]=-He_i$ for spatial $i$, $[e_1,e_A]=-e_A/a$ for transverse $A$. The Koszul calculation in §9 includes the noncoordinate bracket term. It yields $R_{0i0i}=-(X+Y), R_{ijij}=X$ for distinct spatial indices; mixed Ricci eigenvalues $3(X+Y),3X+Y$ (spatial triple). The time sign in the covariant Ricci product is negative. The covariant Hessian has diagonal $(\ddot R,-H\dot R,-H\dot R,-H\dot R)$. I get
$$
(\rho_1,\rho_1+P_1)=(-6H\dot R+3RY,2(\ddot R-H\dot R)+4RY),\quad
(\rho_3,\rho_3+P_3)=(-3X^2,4XY).
$$
Thus $\sigma^2(\rho_{\rm res},\rho_{\rm res}+P_{\rm res})=(3L,-2(j-F))$. Independently $D'=2hE$ gives $L'=2h(j-F)$. Enforcing only $L=r$ allows a false static solution $U=1,h=p=q=0$ with $j=0$ instead of $1+2r$. The actual evolution does not cancel $h$, $f$ or $F_c$ at a zero. Conservation follows by Bianchi and metric compatibility; the spatial fluid argument needs zero acceleration and spatially constant pressure, as given.

**Finite and infinite times.** Reversal negates $h,q$. The quartic datum has $j=2d+b$, so uniqueness gives even radius and relative quartic coefficient $(2d+b)/24$. Exactly $d=r$ gives $b=1$. After strict entry on an outward end, $U\le U_e<b$, the remainder of $hV$ after removing $p^2+h^2+rh^4/3$ is $(b-U)(d/b+KU)\ge(b-U_e)d/b=:m_e>0$. No first return of $h$. I obtain $V'=4KU^2-2U+2(r-1)Up-6p^2$, hence the square in (10). Finite-time linear growth above bounds $h^3,p^2$, then $q$ from $V$ and $\ell$ by integration. In the tuned clamp proof the cubic term costs at most $4CT$ and $V$ at most $CT$ before any putative first exit; hence the bound is independent of that exit. Reversal and local uniqueness suffice to glue the true solutions.

Before assuming decay, $1/V\le h/m_e$ gives $(\log V)'\le-CbU'/(2m_e)$. Thus $h$ is bounded below away from zero on that end and $U$ decays exponentially. Integrating (10) gives $p\in L^2$; bounded $q$ and then bounded $j$ imply $p,q\to0$ successively (a fixed-height excursion would persist over a fixed length). Hence $h_*^2+rh_*^4=d$. Only here solve the constraint for $q$; the linear second row is $(-(1+2rh_*^2),-3h_*,[1+2(r-1)h_*^2]/(2h_*))$. Both quadratic roots are stable as is $-2h_*$. Decreasing the exponent absorbs Jordan factors and the small remainder estimate leaves an integrable exponential by Grönwall. Thus the prefactors in §6.1 exist, a stronger statement than the limit of $H$.

**Breaking the one-turn claim if centered incorrectly.** Since $L_U=2Kb-1>0$, perturb on the regular constraint keeping a compact interval of $j>0$ and both outward entries. At $h=q=0,p=+\epsilon$, increasing $q$ gives $p\ge\epsilon$ throughout, leaving an open set after shrinking. At $-\epsilon$ instead, the central crossing reverses. Both outer crossings are necessary; four zeros contradict Rolle and $h'''>0$. The outer slopes must be positive since $p$ decreases then increases and its off-center zeros give strict extrema of $h$. This tests homogeneous persistence at displaced data, not stability of the quartic datum or PDE stability.

**Domain.** $e^{-x}$ fills the upper half-space; neither a lens boundary nor an angular identification occurs. On compact time strips the bound on radial coordinate speed first controls $x$, then the transverse speeds. This gives both chart endpoints for bounded monotone time. The conformal Minkowski wedge is larger but not an isometric extension. Independently, hyperbolic distance at most elapsed conformal time characterizes causal reach by minimizing arcs. Diamonds are closed in compact strips times compact balls, and time is temporal. On the selected line the derivatives $-H/a^2,-2H/a^3$ cancel the connection terms; $a$ bounded below gives both affine ends. Strict increase of $\eta-x$ along every absolutely continuous future timelike competitor excludes a shortcut. $G_{kk}=T^Q_{kk}=-2Y/a^2$ in the original split; (13) yields the absolute integral bound $4(C_P+1)e^c/(c\sigma^2)$ and both $H/a$ endpoints vanish separately. Integrating $d(H/a)/dt$ gives (4), not a principal value.

For **any** affine geodesic, spatially parallel $a^2$ times spatial velocity has fixed norm $P_0$; squared time speed equals $P_0^2/a^2$ minus the constant tangent norm. Both speeds remain bounded even at spacelike turns. Compact containment in the tangent bundle on finite affine intervals gives continuation. Only now apply [9] to the time-oriented globally hyperbolic, timelike complete smooth metric. This is same-dimensional Lorentzian $C^0$-inextendibility. A finite restriction of (22) can extend to the full solution; only the latter gets the global conclusion.

## 3. Attacking the two sharpness arguments

**Any turn.** Eliminating $U$ gives $F_c=2p-\sqrt{1+4K(d+p^2)}$, strictly concave. Its unique maximizing slope satisfies $rp_T^2=d+1/(4K)$, $p_T>0$, $U_T=p_T+\Delta$ and $F_c=-2rp_T=-\sqrt{4rd+r/K}$. Free $q$ locally is not free $q$ in the global proof. For both data curves $U_T>b$. Before the hit, (10) bounds $V$ above on bounded expanding intervals; the quartic polynomial in $h$ on the left of $p^2+h^2+rh^4/3\le h\max(V,0)+KU_T^2$ controls $h$ and then $p$. Now (10) bounds $V$ below, hence $q$ is bounded too. Since $1/U_T\le Z\le1/b<K$, a finite conformal comparison cannot conceal an infinite cosmic interval.

**(20).** For the optimizer $b=\Delta+\sqrt{r/K}\,p_T$, $1/2<y<1$. Convexity below the chord gives $N\le y\log(1+1/r)/4$. Independently differentiating the remainder gives $z^{-4}\partial_\eta I_a=2L+U+h^2+j-F$, with zero initial remainder because $q=0$. Thus the forcing is positive. For $1/12\le r\le3$ the bracket is at least $r-3\ge-3$. The positive sine kernel before $\pi/\sqrt3$ excludes an earlier zero and supplies area $2y/3>N$ since $\log13<8/3$. At $r\ge3$ stop also at $w=1$. Until then the bracket is at least $(r-3)(1-2w^2/3)$; $w_\eta\ge y$, $\eta\le2w$. The improved bound $\partial_\eta I_a\le2d/b^2+2/b=2K$ gives $w_{\eta\eta}\le6Kw$. Integrating against $2w_\eta$ shows that reaching one requires area at least $1/(1+\sqrt{1+6K})>1/(4r)>N$, using $16r^2-14r-6>0$. Linear lower growth forces finite entry.

**Small ratios.** The shifted forcing exceeds or equals $2d+\Delta-r\Delta^2/2>0$. Bootstrap $0\le B_a\le6b$ through the hit or $T_b=\pi/(3\sqrt b)$. Then $Z''\ge2-Z/K>1$ rules out recollapse. $D\ge-U_T$, $U_T/b\le\sqrt{K/r}$, and $D'=2h(A-2D)$ points inward at $3b$. For $D\le0$ the upper bound on $(B_a''+3hB_a')/b^2$ is $9K/2+12\sqrt{rK}\le39/8+\sqrt{13}<9$; for $D\ge0$ it is $5K/2+21r<9$. The nonamplifying kernel gives $B_a\le\pi^2 b/2<6b$. At a first return to zero after an interior maximum, the loss from that maximum is at most a fraction $(1+6rb)T_b^2/2\le19\pi^2/216<1$; the kernel bound faces the correct way for a negative lower envelope. Finally $Z''+Z/K\ge2$ gives $Z(T_b)\ge Z(0)\cos x_b+2K(1-\cos x_b)>1/b$ absent a hit: the second term alone suffices by the sine chord on $[0,\pi/6]$. Even a simultaneous stop cannot erase strict expansion. Each hit therefore leads to strict entry, reflection and §2's complete geometry.

**(21), new in v6.** Since $U(K-y^2)>1$, the reciprocal of the lower comparison quotient for $B_T$ is at most $(1+y)/6+1/\max(3|y|,2-y)$ inside $(-1,1)$. This increases through the negative half to $1/2$ and decreases thereafter, peaking at $11/12$; outside this interval the original quotient is at least three. Equality of the turn cost itself would require $d=0$. For $r=2,y=1/2$, positive roots of $cU^2-U=d$ strictly decrease with $c$, giving $U_T>b$ for $c=11/4$ versus $3$. Their ratio is strictly below $12/11$ by the radical quotient for **every** $d>0$. Thus $N<\log(12/11)/2<1/3=2y/3$. The middle-range proof needed neither optimizer slope nor $y>1/2$ once the area inequality was known. No limiting orbit or zero-constant end needs continuation. $B_T=3U_T\downarrow12/11$ on complete single bounces. The optimizer's second-variation sign test would fail for $r\le1$: $\mathcal W''/E=(4-2r)p_T^2+(2/K-1)p_T>0$. The replacement classification below avoids it.

## 4. Trace ambiguity, radiation and floors

The traces are $-6\Box R,E_4/2$, $\sigma^4E_4=24\mathcal W$. At fixed constant on quartics the end fixes $\beta$ (box tends to zero), the center fixes $\alpha$ (Euler zero, box nonzero). With a varying constant the leading changes of $\sigma^2 R,\sigma^4 E_4$ are $(3,-12b)(2d+b)s^2$, both positive changes late. This gives a nonzero determinant at three finite times, persistent under small asymmetric perturbations.

**(22).** At an interior minimum $E>0$; a static segment contradicts $j=2d+U$. Thus $D$ varies locally and constant $A$ would force constant $\mathcal W$, impossible. Since $\alpha\ne0$ a distinct triple needs $\mathcal W=\kappa A+\kappa_0$. Put $y_c=D-\kappa$, $k_c=\kappa^2+\kappa_0$. Then $y_c E=k_c-y_c^2$ implies $y_c^2-k_c=M_cU^2$, without division at zero; $M_c=0$ traps $D$. On a varying interval away from zero $EA_D=-(y_c^2-k_c)^2/y_c^3$; the box coefficient of $U$ is $4E[(EA_D)_D+A_D]=12k_c(y_c^2-k_c)^2/y_c^5$. If $k_c\ne0$, $U$ would be rational there and its square have simple complex zeros, impossible as a rational identity. Thus $k_c=0$, $y_c$ never vanishes, and $h'=\kappa-h^2$ with $\kappa>0$ (zero gives staticity). Inserting the tanh solution in $L$ gives linear and quadratic coefficients divided by $N_c$ equal to $2\kappa(1-r)-1$ and $rN_c+U_c-3\kappa$. Vanishing gives (22), and constant density implies evolution off zero and by continuity at zero. No optimizer can intersect even locally: $U_c-p=1/K$ rather than $1/(2K)$ irrespective of $q$. The mixed curve has $r=2$. This is not de Sitter since $D$ varies.

**(23)–(25).** $\mathcal J=2\kappa E-rE^2$, $A''+3hA'=2\kappa E$. I find $\bar\beta-\bar\alpha=1-r$, $\bar d=\kappa-\bar\beta\kappa^2$. The scaled residual density beyond its constant is $-3(1-r)(\bar\beta+r)E^2$, so only the original law leaves pure cosmological residual. At fixed alternative constants, $\sigma^2=(\widetilde\beta-\widetilde\alpha)/(1-r)$, $H_\infty^2=[2(\widetilde\beta-\widetilde\alpha)]^{-1}$, $\widetilde\Lambda=3(\widetilde\beta-2\widetilde\alpha)/[4(\widetilde\beta-\widetilde\alpha)^2]$. Multiplication by $a^4$ gives $C_{\rm rad}=-48(\widetilde\beta-r\widetilde\alpha)/(3-r)^2$ (length squared). For $\widetilde\beta>0$, the nonnegative constant requires $\omega\le1/2$; the derivative numerator $2-(3+r)\omega>0$ gives the strict cost range $(16/3,12(1-\omega))$.

**(26)–(28).** Now fix geometry instead. The alternative metric and null coefficients are affine on $0<Z_c\le1$. Tail values $3-2t_B,3(1-t_B)$ and central null excess $2\bar\beta U_c$ give common floor $\min((3r-1+2\bar\beta)/K,3(1-t_B))$. A positive slope gives an unattained individual tail infimum. The intersection $t_B=4/(5+r)$ gives maximum $3K/(5+r)$, $\omega=-K/4$; $-9/31$ hits this at $5/31$. Integrating $\operatorname{sech}^3$ gives $I[G]=-\pi N_c\sqrt{U_c/\kappa}/\sigma^2$. The moment quotient $3N_c/4$ gives local-to-total ratio $(1-2r-3\bar\beta)/K$. Unshifted lists have $t_B\ge31/40$, hence **positive** model integral. To reverse it with a positive floor needs $\max(0,(1-3r)/2)<\bar\beta<(1-2r)/3$, nonempty just for $1/5<r<1/2$. The floor is strictly below $(5r-1)/(3K)<1/3$, approaching $1/3$ along $\bar\beta=(1-2r)/6$.

**MM comparison.** Substituting $(d\log a/d\eta)^2-1=a^2X$ into [3] (12) with the normalization after (10) gives $3X=3\widetilde\beta X^2+C_{\rm rad}/a^4$ with $(\widetilde\beta,C_{\rm rad})=G_N(u_M,v_M)/(180\pi)$. Their scalar weight equals **two** real scalars; this is a normalization identification, not a claim about preparation. Costs $6,51/11$ give mixture $(6n_s+51n_D)/(n_s+11n_D)>16/3$ iff $2n_s>23n_D$. At zero box only $r=3-2\sqrt2$ hits six, with added $3/(4\widetilde\beta)$ constant and no positive floor; [3] has no such constant. Spinor misses. At cost six a finite change gives $\omega=(6r-r^2-1)/(8r)$ and full scalar $\zeta=n_s(1-\omega)/(34560\pi^2)$. But (28) needs $\mathcal C>48(1-r^2)/[(1-2r)(3-r)^2]>480/49$ by $\bar\beta$'s upper bound and monotonicity of each factor. This excludes only those prescribed loads and positive mixtures.

## 5. Physical dictionary and failure tests

With $\hbar=c_{\rm light}=1$ multiply physical stress (length$^{-4}$) by $8\pi G_N$. For real conformal scalars, Dirac fermions (half for a Weyl or Majorana) and Maxwell fields, $N_E=n_s+11n_D+62n_v$,
$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+6n_D+\chi_{\rm vec}n_v,N_E)+(-96\pi G_N\zeta,0).
$$
$\chi_{\rm vec}=-18$ in the quoted point-splitting/zeta scheme or $+12$ in dimensional regularization. Varying the full Lorentzian $+\zeta\int\sqrt{-g}R^2$ with respect to inverse metric gives $-\zeta H^{(1)}$ per volume, hence stress $+2\zeta H^{(1)}$ and trace $-12\zeta\Box R$ before rescaling. Half action, half shift. Volume continuation and Euclidean action each give $-i$, hence $\zeta_E=-\zeta$. The metric coefficient $-\alpha/6$ of $R^2$ is positive; the Euler tensor is not a second such variation. $\beta=2(8\pi G_N)a_4/(4\pi)^2>0$ under [6,7]'s assumptions, not the original sign. At fixed $\Lambda$, first-order substitution $X_0=\Lambda/3,Y_0=0$ kills the first tensor and gives $H^2=a^{-2}+X_0+\beta X_0^2>0$ for $|\beta|X_0\ll1$; tuning need not fix $\Lambda$.

Magnitude alone gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$, $\ell_P^2(|R_b|,\Lambda)=1080\pi r(2b,d)/N_E$ for quartics; at unit inputs about $0.0297$ and $(6786,3393)$. Unshifted lists in the alternative law require $n_s+n_D\le(62-2\chi_{\rm vec})n_v$. With finite shifts included, $\sigma^2/\ell_P^2=N_E(1-\omega)/[360\pi(1-r)]$, $\ell_P^2 H_\infty^2=180\pi/[N_E(1-\omega)]$, $\ell_P^2\widetilde\Lambda=270\pi(1-2\omega)/[N_E(1-\omega)^2]$; one $-18$ vector gives $9\pi/4$ for the squared rate. Large multiplicities need not improve any active-unit test.

* At any turn the frame maximum is $\max(U,|p|)/\sigma^2$; the scalar jet in powers $\sigma^2,\sigma^3,\sigma^4$ is $6(z_T,q,-F_c E)$. Passing unit scalar amplitude requires $m|z_T|\le1/6$. Since $mU>1/2$ and $-F_c\ge rU=1+2z_T+(z_T^2+d)/U>2/3$, one has $mE>5/6$ and $m|A''|>5/9>|A|$. This covers both types of displaced extrema and scalar zeros. Independently, the undivided first test would propagate a zero identically; at such a zero the trace gives $A''+3hA'=2d+2rD^2>0$.
* Quartics have central active scalar amplitude $6mb>3$, relative second derivative $m(1+2d/b)>1$, length $\sigma/\sqrt{1+2d/b}$. For the optimizer the corresponding dimensionless pair is $(3m/K,2m(1+4Kd+rp_T))$; mixed curve $(6U_T,6(5U_T-1))\to(24/11,54/11)$. In each case first derivative vanishes centrally. For controlled solutions let $C_P\ge\sup|p|$. Lower bounds on $f,F_c$ are $1-2C_P-2\sup U,1-2C_P-2K\sup U$; use $b$ for quartics and $U_T$ for the sharpness curves. Central values $(1-2b,1-2Kb),(r/K,-2rp_T),(1-U_T,1-5U_T)$ respectively lie below tail limits, giving attained minima but not their locations. Small displacements retain a negative scalar somewhere. Tuned $r=100$ has sampled $f\simeq-15.190$ at $s=0.4485$, not $-1$. Grid values in §9 are not enclosures. A strict local minimum of $Y$ at the quartic turn prevents equating its denominator with the global norm or ordering the two derivative ratios.
* On (22) the original exact minima are $((r-1)/K,-2\kappa)$; central scalar amplitude $6/K$, relative second derivative $8\kappa^2$, first derivative zero. For alternative active length squared $\sigma^2\bar m$, $\bar m\ge(1-r)/2$, the latter two nontrivial tests become $6\bar m/K,8\bar m\kappa^2\ge1/(1-r)$ (inequality on derivative). Supremal amplitude $12\bar m\kappa\ge3$, end mixed test $\max(6|t_B-1|,3t_B/2)\ge6/5$. Maximizing $Z_c\sqrt{1-Z_c}$ and $|Z_c(2-3Z_c)|$ gives global $Y$ ratios $4\sqrt{\bar m\kappa}/(3\sqrt3),2\bar m\kappa\ge1/2$ (last bound on second ratio); replace $\bar m$ by 1 for original. Neither assignment passes (19).

Global pointwise verdicts: “no” means failure somewhere. Original rows cover the full examples including both sharp turns. Shifted rows assume positive Euler and nonnegative matched constant on (22). Journal assignments below are conditional, not independent state claims in v6.

| Tensor | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Original cosmological residual | saturated | yes | yes | no |
| Total $G$ in either split | no | no | no | no |
| Original $T^Q$ | no | no | no | no |
| Original first correction and bare first tensor | no | no | no | no |
| Original third correction and bare third tensor | no | no | no | no |
| Shifted cosmological term | saturated | yes | yes | iff zero |
| Negative radiation | no | no | no | no |
| Shifted residual including radiation | no | no | no | no |
| Shifted local term | no | no | no | no |
| Shifted local term plus assigned radiation | no | no | no | no |
| Shifted third correction | no | no | no | no |
| Shifted first, $\bar\alpha<0$ or $\bar\alpha>0,r>1/3$ | no | no | no | no |
| Shifted first, $\bar\alpha=0$ | saturated | yes | yes | yes |
| Shifted first, $\bar\alpha>0,r\le1/3$ | yes | yes | yes | no |
| Independent state in manuscript | unknown | unknown | unknown | unknown |
| Journal scalar reference | yes | yes | yes | no |
| Journal negative increment / assigned scalar including it | no | no | no | no |
| Positive increment or zero | yes | yes | yes | yes |
| Journal finite term counted on source side | no | no | no | no |

At the tuned center the first five scaled $(\rho,\rho+P)$ pairs are $(3r,0),(-3,-2),(-3-3r,-2),(-3,4r-2),(-3r,-4r)$. Generally on expansion choose the **last** lower positive $D$ level before a higher one below the limiting value: somewhere $D>0,D'=2hE>0$, hence the first null sum $-2(1+2rD)E<0$. At minima the total and model give $-2E$, third correction $-4rUE<0$. Shifted model and third sums $-2E+4(1-r)(\bar\beta+r)E^2,-4\bar\beta DE$ fail late. First-correction scaled density and sum are $3\bar\alpha E(2\kappa-rE),4\bar\alpha E(\kappa-rE)$; strong combination $-6\bar\alpha rE^2$. The transition follows from $rN_c/\kappa=4r/K$; in the positive passing range the sum is at most twice density. The journal finite shift alone has first parameter $r-1<0$.

## 6. Separate analytical assessments, not v6 or Lean

### A06d through .5a: scope of R13v5E2 and E2a

In the linked [zero-box extension](../../logs/20261229T110003Z.md#L107-L121), $u_R=a^2/B$ gives $\dot a^2=1+u_R/2-\sqrt{c_R+(1-4\lambda_R)u_R^2/4}$. Only the lower root turns; the derivative is strictly positive for $0\le\lambda_R\le1/4$, and $u_R+\lambda_R u_R^2=c_R-1$ gives a simple minimum iff $c_R>1$. Use the acceleration equation through the turn, not static gluing. Above criticality the roots meet at finite radius with nonzero speed and divergent acceleration. In the allowed range the Milne or exponential asymptotics give infinite cosmic and affine lengths; §2 applies with the positive floor. The zero-constant null sum decays as $a^{-4}$; otherwise the exponential end suffices. $f=1$, null infimum $\sqrt{1-4\lambda_R}$. Total, radiation and combined residual fail all four, cosmological term passes all except SEC unless zero, and the sole local correction fails all four late at positive constant. At zero constant $X<0$, ratio $(\rho_Q+P_Q)/\rho_Q=8(1-BX)/[3(1-2BX)]$ gives NEC/WEC/SEC, not DEC late.

For [fixed radius](../../logs/20261229T120003Z.md#L7-L53), write $z_R=a_{\min}/a$, $k_R=c_R p_R^2=p_R+p_R^2+\lambda_R$, $w_R=\sqrt{1-4\lambda_R+4k_R z_R^4}$, $h_R=BH^2=p_R z_R^2+(1-w_R)/2$. The model sign is opposite the integral of $z_R^4(1/w_R-1)/\sqrt{h_R}$. Differentiating at fixed $p_R$ leaves the positive bracket $2h_R-w_R(1-w_R)/2$. The endpoint majorant follows from $w_R\ge(1+2p_R)z_R^2$ and the zero-constant lower bound on $h_R$. The critical integral is $\pi\sqrt2(1-6p_R)/[16(1+2p_R)]$; zero constant gives negative integral before reversing sign. At criticality $B|\ddot R/R|=\sqrt{c_R}/|\sqrt{c_R}-2|>1$ or nonzero numerator at a scalar zero. The two MM choices have $p_R\ge1$, so even tangential Ricci magnitude is at least $3/2$ centrally.

For [fixed radiation](../../logs/20261229T120003Z.md#L282-L308) the **rescaled** integral is essential. For $c_R>7$, $q_R=p_R/(1+2p_R)<1/4$, $R_z=w_R/(1+2p_R)$ and $A_z=(1-R_z)/(2q_R)$ satisfy $\partial_{q_R}A_z=A_z/(q_R R_z)$. The normalized derivative bracket is at least $1/2$ if $A_z\ge1$ and exceeds $1-4q_R$ otherwise since $1-A_z\le R_z$. Endpoint integrability and pointwise ordering suffice. Substituting $p_R=1/[2(\sqrt{c_R}-1)]$ gives threshold **16**, not 7; below 7 use $p_R\ge1/6$ directly. For $c_Rp_R$ fixed above one, rationalizing $A_z$ gives the displayed limiting integrand after the sine substitution, bounded denominator away from zero. Its integral increases, starts at $-16/35$ and is positive at five: the decreasing weight relative to $z_R^4/\sqrt{1-z_R^2}$ gives mean $z_R^4\le35/48<4/5$. Bracketing the unique zero gives the claimed limit; §9 finds about $3.46014343$.

**Additional cut check (analytical, only this radiation comparison).** The log's small sequence has mixed amplitude $\le27p_R$, global $Y$ ratios $\le12\sqrt{p_R},180p_R$ by its differentiated formulas. For both signs even (19) can pass here. At $\lambda_R=0,4p_R$ take $0<p_R\le10^{-5}$, $n_R=B(X+Y)=(1-\delta_R/w_R)/2$, $\delta_R=1-4\lambda_R$. Write $x_R=BR/6=1-(w_R+\delta_R/w_R)/2$, $N_R=\log a$ in fixed units. Then
$$
x_{R,N_R}=w_R(1-\delta_R/w_R^2)^2,\quad x_{R,N_RN_R}=-2(1+3\delta_R/w_R^2)x_{R,N_R}.
$$
At zero constant $x_R=-(w_R-1)^2/(2w_R)$, hence $x_{R,N_R}/|x_R|\le8$; at $4p_R$ the center gives $x_R\ge(8p_R-2p_R^2)/(1+2p_R)>7p_R$ while $x_{R,N_R}\le16k_R^2/\delta_R^{3/2}<405p_R^2$. Since $0\le h_R,n_R\le9p_R$, $|BX|\le8p_R$, active amplitude is at most $102p_R$, relative scalar derivatives at most $24\sqrt{p_R},648p_R$. Opposite model signs follow from the negative starting integral and the decreasing-weight/Jensen test $13\lambda_R>35p_R(1+p_R)$ at $4p_R$. One can even take the same large $c_R$ with $p_R=1/(c_R-1),5/(c_R-1)$ respectively. **Residual NEC fails** in both; none of this evades §6.3 or the Wick cost below.

### A15.15–17a: state difference versus absolute calibration

**.15.** On the actual slab the rescaled wave equation is $\partial_\eta^2\chi-\Delta_{\mathbb H^3}\chi-\chi=0$. For distance $d_H$, $P_H=\operatorname{sech}(d_H/2)$, $P_H''/P_H=(2\tanh^2(d_H/2)-1)/4$ in distance derivatives. Adding $2\coth(d_H)P_H'$ gives $-3P_H/4$ including the removable diagonal. The time exponent $1/2$ in the two cosh factors therefore has the right square. The ball identity follows from $\cosh d_H=1+2|x-y|^2/[(1-|x|^2)(1-|y|^2)]$. By [20,21], each angular term is a Gram kernel with radial powers on both sides and positive coefficient; compact subballs give absolute uniform convergence. At the origin positive-degree solid harmonics vanish. Time factors act by congruence, even for sinh. Thus positivity holds on compact smearings, not just pairs of points. Symmetry and bisolution preserve CCR and the field ideal, adding a positive form preserves covariance positivity, and a smooth addition preserves Hadamard wavefront set. This argument neither assumes an $L^2$ oscillator nor proves normality, equilibrium or extension to the tip. Exponential decay does not beat hyperbolic volume growth.

**.15a–b.** The diagonal spatial Laplacian gives $0=-3V_\chi/2+2J_\chi$. Varying $-R\phi^2/12$ gives the positive Einstein improvement in these conventions; time-derivative and squared conformal-rate terms cancel between the minimal and improvement pieces, leaving $a^4\Delta\rho=(T_\chi+J_\chi-V_\chi)/2$. Cosh gives $-b_0/8$, sinh $+b_0/8$, homogeneous cosh at rate one $-b_0/2$, and isotropy plus zero difference trace fixes pressure through a turn. Hence $b_0=-C_{\rm rad}/(\pi G_N)$ for the decaying negative example. For positive smooth covariance additions, the derivative variances are nonnegative by differentiated test smearings; for negative load $e_0=-a^4\Delta\rho$, $V_\chi\ge2e_0$. Equality is possible at a chosen time with homogeneous data, not for the displayed decaying example (factor four at its center). Independently the wave equation gives $\partial_\eta^2 V_\chi=4T_\chi+4e_0$, excluding saturation over an interval. $W\ge |C_{\rm rad}|/(3a^2)$ therefore costs at least $c_Rp_R=1+p_R+\lambda_R/p_R>1$ in A06d. This does not compare arbitrary Hadamard pairs or fix an absolute Wick square.

**.16.** The truncated Milne cone is causally convex since the whole future cone is a future set and Milne time is temporal within it. Under dilation the massless vacuum two-point homogeneity $-2$ cancels both field factors. Restrict and transport as in [22]; [23] permits the smooth difference calculation, not a claim about absolute stress. In [24] (68), $m_{\rm field}=0,\xi=1/6$ gives equal coefficients $1/720$ of $\Box R$ and $\mathrm{Riem}^2-\mathrm{Ric}^2$. Their (69a) is **minus** our first tensor. With zero net finite first term, (78) and conformal flatness give the stated geometric trace $G_N(\Box R+\mathrm{Ric}^2-R^2/3)/(360\pi)$. This matches (1) at $B=B_s=n_sG_N/(360\pi)$ for both parameters after summing copies. Splicing $\log a$ to $\eta$ on a disjoint open interval works because both slab restrictions are causally convex and the transported two-point functions actually agree there with their respective comparison germs. The radiation integration constant then vanishes by conservation on the entire spliced interval. This is conditional on the same conserved, locally covariant flat-normalized prescription for every splice; not a deduction from a closed-slice state or an identification of all schemes. The [earlier calibration](../anec/round2/hadamard2.md#L31-L35) `52b10d6ddd00` concerns Dirac fields.

**.17–17a.** For $B_s/\sigma^2=\bar\beta$, reference scaled density and null sum are $3\bar\beta[\kappa^2+(1-r)E^2],4\bar\beta(1-r)E^2$. Thus DEC holds but SEC fails late. Subtract $(3,4)(1-r)(\bar\beta+r)E^2$ as radiation; the assigned null sum is $-4r(1-r)E^2$, integral ratio $3r/K$, independent of the finite gravity term. Restoring that term gives ratio one instead. At the center $W\ge8(\bar\beta+r)/[K(3-r)]$, so $\widetilde f-W\le(2r-3-3r^2-2K\bar\beta)/[K(3-r)]<0$. At the abstract's split this upper bound is $-13/16$; centering the decaying addition there actually costs $W=15/4$. Only the **increment's** explicit Einstein term has been moved. No conclusion about absolute effective coupling, fluctuations or stability. The branch still fails both global scale requirements. These are not results about the original $\beta<0$ law.

### Additional lock: A15.18a–c

[Lines 60–92 including LF](../../logs/20261230T070002Z.md#L60-L92), 5,172 bytes, `a15ac3376ac1538b275088f0081e3985ee64557ccef844b7107e19d1b19f0992`. **Supported separately.** Subtracting $dZ^2$ in the conformal constraint gives the displayed $(w^2-1)[4-Z+(3-r)(w^2-1)]$ term in $2ww_{\eta\eta}$. For $r\le3$ reaching one makes further acceleration positive until entry since $Z<K\le4$ and $d>0$.

* **.18a:** $K(U_T+b)-1-(U_T-b)=rU_T+(K+1)b-1>0$. Thus $A+b$ starts positive. While $D\le0$ the lower forcing $2d+b-rb^2/2$ is strictly positive. Before the proposed first zero, $Z''>0$ maintains expansion. On the last descent damping only increases the lower bound on $(A+b)''+(A+b)$; cosine comparison from rest works since $b>1/K\ge1/2$. At a tangency strict positive second derivative ensures such a descent. The forced $Z$ comparison at the quarter-period is strict.
* **.18b:** For $y<1$, $N\le-y^2\log(1-1/K)/2\le y^2\log 2/2<2y/3$. Otherwise $\partial_\eta(I_a-Z)=2dZ^2+Z(1-w)^2$ yields the stated quartic lower bound for $w_\eta^2$, strictly positive even at $r=y=1$ since $Z_0<K-y^2$. Nonnegative initial $q$ suffices forward only. The full symmetric orbits inherit §2, the original energy verdicts and the all-turn failure.
* **.18c:** At $Z=I_a=0$ the positive root in $w^2$ is simple with negative derivative of the energy polynomial. Finite travel, reflection and opposite transverse crossings follow. The polynomial flow is regular on any fixed finite number of periods; $Z=Z_0\exp(2\int w\,d\eta)$ stays strictly positive and small for sufficiently small positive $Z_0$. Thus the physical finite segment has the alternating turns, not necessarily controlled ends. §9 integrates only the limiting oscillator. No inference of infinite physical oscillations, global extrema, complete lines or inextendibility for those segments. Their initial scalar amplitude diverges since $p_T/U_T\to\sqrt K>1$.

## 7. Primary texts and formal scope

I opened equation/theorem pages, not just abstracts. Page numbers below refer to PDFs unless journal pagination is indicated.

* [1, v2 p. 2, theorem, (2)–(6)](https://arxiv.org/pdf/2510.13971v2#page=2) and [published p. 083530-2, theorem, n. 1, (6)](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2): positive $C^2$, nonstatic, bounded invariants and null complete; same affine weight. [2, v2 pp. 3–6, (2.1)–(2.6), Theorem 1 (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=5): real cosmic axis, complete boundaryless slices, both affine ends, independent-endpoint lower limit, not automatic convergence. The sign is prior, not prescribed-law existence.
* [3, scan pp. 10–11, (1)–(6), (8), (10), (12)–(15), (18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), SHA-256 `5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74`: $+---$, conformal time, minus source in (2), finite subtraction after (5). $J_{00}=a^{-2}$ hence rest term $a^{-4}$; (15) approaches $e^\eta$ growth, Milne in proper time. The page image really does show $11/(960\pi^2)$ in (8) without the analogous $a^{-2}$ in (6). Use (4)–(5) and (12), not an emendation. [18, v2 pp. 11–12, 14 (65), (74), (83)–(84)](https://arxiv.org/pdf/2110.06662v2#page=12): hyperbolic minus Bunch–Davies, three spatial dimensions, Milne limit with flat vacuum zero. [19, v2 pp. 2–4 (1)–(4), (6)–(8)](https://arxiv.org/pdf/1406.3360v2#page=4): conformal KMS infinite inverse temperature, not $2\pi$. Both give rest density $-1/(480\pi^2 a^4)$ per real scalar, not a mixed-index sign transfer or state transport to the proposed geometry.
* [5, v1 pp. 6, 9–10, 12, 14–16 (2.1), (2.12)–(2.14e), III, (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9): closed, same first and opposite third with plus coefficient, dimensional weights; radiation-free exact closed de Sitter as well as reduction. [14, v4 pp. 6–8 n. 2, (2.1)–(2.16), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): positive sphere scalar, Dirac counts, vector schemes, $192/16=12$ Euclidean shift, free radiation constant, closed continuation. Expanding (2.15) needs $3b'/b$, not the printed $3b/b'$ of (2.14), in their notation. Use $d(a^4\rho)/dt=-a^4 H(-\rho+3P)$ directly. Open de Sitter slicing has $X>0$ and cannot turn.
* [6, v3 pp. 2, 4, 7 (1)–(2), following discussion, (7), (23)](https://arxiv.org/pdf/1301.5002v3#page=7): type D removed, flat stress zero, covariant metric variation, bracket twice our raised third tensor. [7, v2 pp. 3–4 (1.1), p. 10 after (3.24), pp. 18–19 (5.9), (5.11), (5.13), pp. 36–37 (C.31)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=37): unitary parity-preserving unique stress, $1/3\le a_4/c_4\le31/18$ **and** $c_4=\pi^4 C_T/40>0$. Higher-spin case invokes free structures with finite central charge and clustering, not direct application of (3.24).
* [8, v2 pp. 2–3 Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2) asks self-consistency in the semiclassical regime; it explicitly cautions about large fields. [9, v4 p. 1 Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1) requires smoothness (at least $C^2$), time orientation, timelike completeness and global hyperbolicity, verified separately above. [16, v2 pp. 2–3 (6)–(9), text after (9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=3): positive metric derivative, opposite flat scalar convention, no Euler term. Not residual NEC.
* [15, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11): perturbative selection discards non-Taylor branches, not forced by quantum origin alone. [10, v1 pp. 7, 12–16, 18 (2.3)–(2.5), (3.1)–(3.14), (3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7): positive printed inverse-variation prefactor versus [5]'s minus, same expanded first, opposite third on left ($\hbar\alpha_3=-\beta$); division by $\dot a$ explicitly noted after (3.8). Expanding (3.12) gives a negative first-order radiation term where (3.14) prints plus. Not needed for vacuum; no claim about journal printing.
* **Unchecked:** [4](https://doi.org/10.1103/PhysRevD.29.615), [12](https://doi.org/10.1103/PhysRevD.20.1757), [17](https://doi.org/10.1103/PhysRevD.28.271) and [journal 10](https://doi.org/10.1103/PhysRevD.47.1339) returned APS PDF 403, full-text service 401. [11](https://www.sciencedirect.com/science/article/pii/037026938090670X/pdfft) and [13](https://doi.org/10.1143/PTP.75.845) returned 403. Obtain readable originals and compare signs, curvature, finite subtractions, branch selection, radiation and endpoints. No priority conclusion.
* Journal sources: [20, DLMF 18.12.11](https://dlmf.nist.gov/18.12#E11), [21, 14.30.9](https://dlmf.nist.gov/14.30#E9) give the Legendre series for radius product below one and the positive $4\pi/(2l+1)$ addition formula. [22, Pinamonti v2 pp. 4, 6–9 (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=6) gives field weight one, test weight three, propagator and wavefront transport on the image. [23, Fewster–Osterbrink v2 pp. 3–5 n. 2, (5)–(9), after (14)](https://arxiv.org/pdf/0708.2450v2#page=3) gives compact-test algebra and coincidence differences, timelike positive, minus Einstein term in (7) with opposite convention. [24, Kontou–Meda v1 pp. 5, 15–16 (67)–(69), (76)–(78)](https://arxiv.org/pdf/2612.37425v1#page=15) uses $-+++$; Weyl variation vanishes here. [25, Urban–Olum v2 p. 7 (28)–(32)](https://arxiv.org/pdf/0910.5925v2#page=7) has $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\beta_{\rm UO}=-1/(5760\pi^2),\gamma_{\rm UO}=-2\beta_{\rm UO}$, consistent locally, not an identification of all prescriptions. [26, García-Bellido et al. v2 §III p. 4 (20)–(23)](https://arxiv.org/pdf/astro-ph/9608106v2#page=4) explicitly permits $0<k^2<1$ homogeneous random fields without spatial square integrability. Not itself a Hadamard or stress theorem.

**Proof evidence.** I obtained HTTP 200 anonymously for all nine [public files at `ac594619384a5e967345031d24b2ecf6b5ba4809`](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all). Seven input digests match both [checksums](../proofs/anec-m2gh-u3-all/SHA256SUMS) and the [receipt map](../proofs/anec-m2gh-u3-all/receipts.json), extract `436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe`. Read-only status of `anec-m2gh-u3-all` reports challenge intact. I removed line prefixes, restored final LF and hashed the returned specification; hashing stored root code separately reproduces the public files:

* [Challenge](../proofs/anec-m2gh-u3-all/Challenge.lean) 285 lines `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`. Lines 18–64 give coordinate curvature, Hessian and signed tensors, not a variational or state theorem. Lines 103–134 require all-real affine differentiable components, nowhere zero null velocity, no AC future timelike competitor, total contraction. 158–191 give Lorentz congruence, inverse-time sign, conserved symmetric stress, all sixteen equations and separate integrability. 199–237, 245–271 give positive **domain** conformal factor without surjectivity, conserved residual with null or causal signs, both locally AC endpoint implications with positive time derivative a.e., WEC plus **some** nonnegative constant. Lines 279–282 are (5); specification `sorry` is not the proof. Dormant flat FRW and cosh definitions do not restrict `MC`.
* [Main](../proofs/anec-m2gh-u3-all/src/Main.lean) 3,185 lines `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`. First 272 lines identical. 746–747, 852–856, 925–929, 951–956, 1099–1104, 1232–1239 connect horospheric tensors and WEC. 1246, 1328, 1375, 1587, 1805–1815, 3060–3075 give conformal map, line, achronality, chart endpoints, integrability and negativity. 1938–1973, 2035–2044 give tuned dynamics and conditional estimates; 2744–2749 and 2863–2873 supply actual smooth global existence and bounds. 2961–2977, 3079–3104 give the scaled solution with $L=r$, $3r/\sigma^2$, sufficient weaker floor $\sigma e^{-c}$. 3162–3183 prove `MasterConjecture.m2gh_open_neg_all` by inclusion. The root exports **three chart negations**, not parity, jets, (4), all-geodesic completeness, inextendibility, asymptotics, free-$d$ data, sharpness, trace classification, state or energy tables.

[Toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) `leanprover/lean4:v4.35.0`; [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) disables both implicit options; `src/Statements.lean` imports Mathlib. [Manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) `01d5da5b76a31779402ec9dcd5a9d6fec872fcf909c4fefee1985091c6c1aa84`: input tag `v4.35.0`, resolved `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake and export HEAD. Other resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) `93672605fa639bb55004279274bf0f0a3d15b2ae2d00cf5d3e61443405640e8a` targets just that root, nanoda enabled, allows `Classical.choice`, `Quot.sound`, `propext` as recorded.

2026-12-12 UTC: creation 04:21:22 → proved submission 181 at 04:22:32 with zero recorded errors/sorries → plain 141 accepted/0 04:24:15 → paranoid 142 accepted/0 04:31:15. Both bind both hashes, report nanoda and lean-default; 142 adds leanchecker-paranoid, lean4lean, con-leche, con-ron. [Main history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2gh-u3-all/src/Main.lean) begins only at 09:11:40. Preserve the [guide's warning](../proofs.md): unsigned extracts and matched build sidecar do not reconstruct the historical inputs. Original dependency cache, full raw verification logs and pre-export edit order are internal-only or missing, **not replayable** from the bundle. No proof job or independent clean replay performed.

## 8. Request dispositions for this digest

[002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [011 lines 70, 73, 80](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L70-L80), [012 line 71](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L71), [029 line 8](../../logs/029-draft-and-request-reconciliation.md#L8) and §1 journals. “Met” is local to the companion, not submission approval or closure for other papers.

| Request | Disposition |
|:--|:--|
| R13a | Met §5: isotropy, no acceleration, spatially constant pressure. |
| R13b | Met §§4,7: parity and Taylor analytical. |
| R13b.1 | Met §§2,5,7: (4) not the exported theorem. |
| R13c | Met [1], both published and v2 normalization. |
| R13d / R1 | Public artifacts, statement and receipt map met; **partial** pending clean independent replay, manifest and historical evidence. |
| R13e | Optional free positive constant met analytically §6.1. |
| R13M1 / A04-M1 | Met §6.3 for tuned, free and general turns. |
| R13P1 / A04-P1 | Met §§6.2,6.4: fixed constants, direct vacuum reduction. |
| R13P2 / A04-P2 | Met §6.3: lower bounds, turn ceiling, grids distinct. |
| R13v3M1 / A15.2 | Met abstract, §6.1: growth bound, rate, then equivalent. |
| R13v3M2 / A15.3 | Met §6.1: displaced neighborhood and three-turn attack. |
| R13v3M3; R13v3P4 / A04-P4 | Met §6.2: Euclidean sign, full and half variation factors. |
| R13v3M4 / A15.4 | Met §6.3: separate mixed norm and scalar zero. |
| R13v3P3 / A04-P3 | Met title, abstract, §2: tensor parameters, not two action signs. |
| R13v3P5 / A04-P5 / R23v3E4, E15 | Specific transfer met; revision caveat below. |
| A15.1; .5; .6, .6a | Met: square optimum; any-turn exclusion; varying constant and nearby determinant. |
| R13v4M1a | Met §2: explicit expansions and variation, no journal assertion. |
| R13v4M1b | Met §6.2: direct conservation, not [14] (2.14). |
| R13v4M2 | Met: Hessian, propagator and turn factor distinguished. |
| R13v4L1 | Met §1 and §6.9: subtraction, curvature, radiation and Milne limit. |
| R13v4P6 / A04-P6 | Met §6.2: positive stress normalization beyond ratio. |
| R13v4P7 / A04-P7 | Met §6.5: remaining failure costs, sharpness at turn only. |
| R13v4E1 / A15.7 | Superseded by stronger all-ratio proof, no threshold of 200 needed. |
| R13v4E2 / A15.8, .8a | Met and strengthened by (21), all $d>0$. |
| R13v4E3 / A15.9 | Met via classification, not a uniform sign test. |
| R13v4E4 / A15.10 | Met §6.6: varying subinterval, singular cases and converse. |
| R13v4E5 / A15.10a | Met: full continuation and trace-versus-density distinction. |
| R13v4E6 / A15.10b–d | Met §§6.7–6.8: fixed-law open interval, alternative scales, component ledger. |
| R13v5M1 / A15.11, .11a–e | Met §6.5: both bridges, stronger forcing, central derivative, off-shell identity, nonintersection, $q=0$ for continuation. |
| R13v5M2 | Met §6.6: zeros explicitly on flanks, **not** center. |
| R13v5L1 / A15.13a | Text met §6.9; authoritative resolution of printed (8) **open**. |
| R13v5P1 / A15.13, .13c–d | Met §§1,6.9: conditional overlap, scalar count, shifted match, added constant. |
| R13v5P2 / A15.14, .14a–b | Met §6.7: shifted Planck and active costs, exact derivative suprema. |
| R13v5P3 / A15.13b | Met §6.9: strict cost gap, no general negative-state exclusion. |
| R13v5P4 | Met §6.2: higher-spin hypothesis retained. |
| R13v5E1 / A15.12, .12a–b | Met §§6.8–6.9: optimize floor and signed local integral, not reallocated stress. |
| R13v5E2; E2a / A06d–.5a | Correctly excluded from draft, fixed-radius and fixed-load results checked separately above. |
| A15.15, .15a–b, .16, .17, .17a | Journal only; supported subject to stated calibration, admissibility and specialist review. |
| A15.18a, .18b, .18c | Separate addendum only; comparisons and finite many-turn countertest supported. |
| S04a (.1,.4,.5) | Met: ODE, numerical regime, full geometry and [9] credit. |
| S04b (.2) | Met: tuned root versus prescribed positive constant. |
| S04c (.3) | Met: constrained homogeneous persistence only. |
| S04d (.6), 029 | Met: heading, old table delimiter repaired and R13 above. |
| R2 / S10b (.6) | Met locally: Planck dictionary, schemes and costs. |
| R3 / S10.1 | No original witness passes; §6's separate small radiation examples lack residual NEC. General question open. |
| R4; R6 | Proper cut and sphere inapplicable. Full hyperbolic extension checked, no A01/A02 verdict. |
| R5 | Met: residual, total, local terms, radiation and unknown state separate. |
| R7 / S10a (.2) | Retain detailed ODE proof as companion to one flat-first synthesis. All three chart laws refuted here with or without endpoint restriction, not under joint cut or positive null floor. |
| R9 / S10c (.3,.10) | Met locally: cosmology, not propulsion or a pipeline claim. Keep P05 separate. |
| S10d (.7); S10e (.8) | Met: tests and completeness distinguished, notation crosswalk, template and numbered references. |
| S11a / .1 / S10.9 | **Open** [4,11–13,17]; no priority finding. |
| S11b; b.2 | Checked specific order, focusing and closed comparisons. |
| S11b.1; b.2a; b.2b; b.3 | Journal sign unresolved. No separate second tensor, Simon 1992 dictionary or linearized 1991 result imported; separate edition/sibling issues remain there. |
| S12a / S10.5 | This independent correctness assessment and attached calculation only; require separate physics assessment on identical bytes. |
| S12b / S10.4 | Independent metric reduction and chronology supplied. Replay partial. |
| S12c / R8 | **HOLD** for missing primaries, pinned replay and independent human QFT-on-curved-spacetime review of the actual candidate, including state class, finite terms and fluctuations. |

**Transfer guard.** Current [R23 v5](frw-anec-classification.md#L730-L782) `eef5da26470dff11a2ff7c7c174384e8dbd83c6467d71a647f16b99a24680a37`, not the v4 cited by the v5 pair. Lines 734–739 separate the root and identity, 766–773 give limits, denominators, windows, steps and displaced openness. Lines 775–781 compare **A04 v5** and separate later proposals. [926–930](frw-anec-classification.md#L926-L930) preserve historical `2961811d`, v3/v4 and later v5 inputs. If updating that synthesis, pin v5 links or retarget the lines and large-ratio sentence: the relative link will now open v6, which proves all ratios and all $d$ on the second curve. Do not retroactively upgrade its evidence.

## 9. Standalone independent calculation

Command: `python3 -I -` with this block on stdin and assertions enabled. I ran my own code in isolated Python eval (CPython 3.12.3, standard library; independent blocks concatenated below), not a supplied script. Frame check at $\sigma=1$, `v` is $1/a$; `g[i,j,k]` is the $k$ component of the connection acting along $i$ on $j$. Only time differentiates its coefficients. The jet differences have separate degrees at most $(4,2,2,1,1,1)$ in $(h,p,U,q,j,r)$ after frame reduction, so interpolation suffices; the frame entries themselves have degrees at most two in $h,v$ and one in $p$. The split checks are rational samples; `avg` uses the exact moments for a quadratic vanishing at zero. The grid columns are $r$, steps per unit, sampled $\max|E|,D_1,D_2,\min f$, its time, $\min F_c$, maximum density drift on $[0,10]$ or $[0,2]$. Separate trace evolution tests entry only. Radiation quadrature uses $z_R=\sin\theta$; limiting return times are for **zero** initial $Z$, not physical orbits. Numerical results are diagnostics, not bounds or formal certificates.

```python
from fractions import Fraction as Q
from itertools import product
from math import sqrt, exp, log, pi, sin, cosh, sinh, tanh
I = range(4); e = (-1,1,1,1)
def frame(h,v):
    def C(i,j,k):
        if i>j: return -C(j,i,k)
        return -(i<j==k)*(h if i==0 else v if i==1 else 0)
    g = {}
    for i,j,k in product(I,repeat=3):
        a=e[k]*C(i,j,k)-e[i]*C(j,k,i)+e[j]*C(k,i,j)
        assert a%2==0
        g[i,j,k]=e[k]*a//2
    return C,g
cnt=0
for h,p,v in product(range(-2,3),(-2,0,2),(1,2,4)):
    C,g=frame(h,v); dg=frame(p,-h*v)[1]; U=v*v; D=h*h-U; E=p+U
    ric=[[0]*4 for _ in I]; kre=0
    for a,b,c,d in product(I,repeat=4):
        t=(c==0)*dg[d,b,a]-(d==0)*dg[c,b,a]
        t+=sum(g[d,b,k]*g[c,k,a]-g[c,b,k]*g[d,k,a]-C(c,d,k)*g[k,b,a] for k in I)
        if a==c: ric[b][d]+=t
        kre+=e[a]*e[b]*e[c]*e[d]*t*t
        assert t==e[b]*(D+E*(0 in (a,b,c,d)))*((a==c and b==d)-(a==d and b==c))
    R=sum(e[i]*ric[i][i] for i in I)
    rr=sum(e[i]*e[k]*ric[i][k]**2 for i,k in product(I,repeat=2))
    assert R==6*(2*D+E) and kre-4*rr+R*R==24*D*(D+E)
    for q,j,r in product((-1,2),(-3,1),(1,3)):
        u1=-2*h*U; R1=6*(4*h*p+q-u1); R2=6*(4*p*p+4*h*q+j+2*p*U+2*h*u1)
        box=-R2-3*h*R1
        L=D+r*D**2+U**2+2*U*h*h+6*h*h*p+2*h*q-p*p
        F=-(1+2*r*D)*E-3*h*q-6*p*p+2*U*(h*h+U-p)
        for i,k in product(I,repeat=2):
            m=e[i]*(i==k); H=R2*(i==k==0)-g[i,k,0]*R1
            B1=2*H-2*m*box+Q(m*R*R,2)-2*R*ric[i][k]
            B3=sum(e[z]*ric[i][z]*ric[z][k] for z in I)-Q(2*R*ric[i][k],3)+Q(m*(R*R-2*rr),4)
            res=6*ric[i][k]-3*m*R-B1-6*r*B3
            assert res==(i==k)*(18*L if i==0 else -18*L-12*(j-F))
        L1=2*h*E*(1+2*r*D)+2*u1*(U+h*h)+4*U*h*p+12*h*p*p+6*h*h*q+2*h*j
        V1=2*F+6*(p*p+h*q)+2*p-2*(r-1)*(U*p+u1*h)+4*r*h*h*p
        assert L1==2*h*(j-F) and V1==4*(1+r)*U*U+2*(r-1)*U*p-2*U-6*p*p
        assert -box==12*L-R-12*r*D*(D+E)+6*(j-F)
        w3=j+7*h*q+4*p*p+18*h*h*p+6*h**4
        assert w3+2*h*h-(2*(r-1)*U-1+2*(3-r)*h*h)*(p+h*h)==2*L+U+h*h+j-F
        cnt+=1
print('frame jets, tensor components',cnt,16*cnt)

def grid(r,steps,end):
    def rhs(state):
        h,p,q,l=state; u=exp(-2*l)
        return p,q,-(1+2*r*(h*h-u))*(p+u)-3*h*q-6*p*p+2*u*(h*h+u-p),h
    state=(0.,)*4; top=one=two=err=0; mf=mc=1
    for i in range(steps*end+1):
        h,p,q,l=state; u=exp(-2*l); D=h*h-u; E=p+u; f=1+4*D+2*E
        if f<mf: mf,when=f,i/steps
        mc=min(mc,f+2*r*D); top=max(top,abs(E)); one=max(one,abs(q-2*h*u))
        a=rhs(state); two=max(two,abs(a[2]+(4*h*h-2*p)*u))
        err=max(err,abs(D+r*D**2+u*u+2*u*h*h+6*h*h*p+2*h*q-p*p-r))
        if i==steps*end: break
        def step(v,j): return rhs(tuple(x+t/(steps*j) for x,t in zip(state,v)))
        b=step(a,2); c=step(b,2); d=step(c,1)
        state=tuple(x+(v+2*w+2*y+z)/(6*steps) for x,v,w,y,z in zip(state,a,b,c,d))
    print('grid',r,steps,*(f'{x:.6g}' for x in (top,sqrt(r)*one/top,r*two/top,mf,when,mc,err)))
for r,end in ((1,10),(100,2)):
    for steps in (2000,4000): grid(r,steps,end)

def entry(r,d,mixed):
    K=1+r; b=(1+sqrt(1+4*K*d))/(2*K)
    p=(1+sqrt(1+11*d))/11 if mixed else sqrt((d+1/(4*K))/r)
    u=2*p if mixed else p+1/(2*K); n=log(u/b)/2
    assert 0<n<((2*p/u)/3 if mixed else p*log(1+1/r)/(4*u)+1e-13)
    # Integrate the trace in cosmic time; U reconstructed from log expansion.
    def rhs(x):
        h,l,A,v=x; U=u*exp(-2*l); D=h*h-U
        return A+U-2*h*h,h,v,2*d-A-2*r*D*(A-D)-3*h*v
    x=(0,0,p-u,0); dt=1/(400*sqrt(K*u)); i=0
    while x[1]<=n:
        def at(y,t): return rhs(tuple(a+t*dt*b for a,b in zip(x,y)))
        a=rhs(x); c=at(a,.5); e=at(c,.5); f=at(e,1)
        x=tuple(y+dt*(v+2*w+2*z+l)/6 for y,v,w,z,l in zip(x,a,c,e,f))
        i+=1; assert x[0]>0 and i<100000
    return x[0]
print('positive entry samples',sum(entry(r,d,mix)>0 for d in (1e-5,1,1e3)
       for r,mix in [(1e-4,0),(1/12,0),(1,0),(3,0),(200,0),(2,1)]))

from fractions import Fraction as Q
from math import pi, sin, sqrt, cosh, sinh, tanh
cases=0
for i in range(1,24):
    r=Q(i,24); K=1+r; k=1/(2-2*r); u=k*(3-r)/K; N=k+u; d=k+r*k*k
    for t in [Q(j,16) for j in range(1,33)]+[4/(5+r),Q(31,40)]:
        b=t*(1-r); a=b+r-1; vals=[]; sums=[]; field=[]
        for z in (Q(0),Q(1,2),Q(1)):
            h2=k*(1-z); p=k*z; U=u*z; hq=-2*h2*p; j=4*h2*p-2*p*p
            D=h2-U; E=p+U; A=2*D+E
            ha=4*h2*p+hq+2*h2*U; a2=j+4*p*p+4*hq+2*p*U-4*h2*U
            J=2*ha-A*E; L=D+r*D*D+J
            assert L==d and (1+2*r*D+2*A)*E+a2-ha==0
            assert -A+2*(k-b*k*k)==-a*(a2+3*ha)-2*b*D*(A-D)
            rad=-48*(b-r*a)*U**2/(3-r)**2
            assert 3*(D-b*D*D-a*J-k+b*k*k)==rad
            # Model null sums from the two curvature tensors separately.
            def null(x): return -2*x*(a2-ha+2*A*E)-4*b*D*E
            assert 3*b*(J+D*D)==3*b*(k*k+(1-r)*E*E)
            assert null(b)==4*b*(1-r)*E*E and null(a)+4*rad/3==-2*E
            assert 3*b*(J+D*D)+rad==3*b*k*k-3*r*(1-r)*E*E
            field.append(null(b)+4*rad/3); sums.append(null(a))
            vals.extend([1-2*a*A,1-2*a*A-2*b*D])
        def avg(x): return (x[1]+x[2]/2)/(-2*N)
        m=min(vals); ratio=avg(sums); cost=48*(1-r*a/b)/(3-r)**2
        assert m==min((3*r-1+2*b)/K,3*(1-t))
        assert (m==3*K/(5+r))==(t==4/(5+r))
        assert ratio==(1-2*r-3*b)/K and avg(field)==3*r/K
        assert (m>0 and ratio>0)==(Q(1,5)<r<Q(1,2) and max(0,(1-3*r)/2)<b<(1-2*r)/3)
        if m>0 and ratio>0: assert cost>Q(480,49)
        W=-rad/(3*u); assert W==8*(b+r)/(K*(3-r)) and vals[-2]<W
        if i==8 and t==Q(1,8): print('split',m,ratio,cost,W,avg(field),vals[-2]-W)
        cases+=1
print('exact splits',cases)
for x in (.01,.5,2.,8.):
    P=1/cosh(x/2); t=tanh(x/2)
    assert abs(P*(2*t*t-1)/4-P*t/tanh(x)+3*P/4)<1e-13
    for u,v,sg in ((cosh(x/2),sinh(x/2)/2,-1),(sinh(x/2),cosh(x/2)/2,1)):
        for H in (-.5,0,.5):
            rho=((v-H*u)**2+3*u*u/4-(1+H*H)*u*u+2*H*u*v)/2
            assert abs(rho-sg/8)<1e-12
print('radial and improved stress samples',4,24)

def J0(p,l,n):
    ans=0.; k=p+p*p+l
    for i in range(n):
        z=sin((i+.5)*pi/(2*n)); w=sqrt(1-4*l+4*k*z**4)
        hnorm=2*(l+(p+l)*z*z)/(1+2*p*z*z+w)
        ans+=z**4*(4*(l-k*z**4))/(w*(1+w)*sqrt(hnorm))
    return ans*pi/(2*n)
def lim(m,n):
    val=0.
    for i in range(n):
        z=sin((i+.5)*pi/(2*n)); val+=z**4*(m*(1-z**4)-1)/sqrt(m*(1+z*z)-1)
    return val*pi/(2*n)
for n in (512,2048):
    lo,hi=1,5
    for i in range(37):
        m=(lo+hi)/2
        if lim(m,n)>0: hi=m
        else: lo=m
    print('radiation',n,*(f'{x:.10g}' for x in (J0(1e-5,0,n),J0(1e-5,4e-5,n),m)))
    for c in (8,16,17,100):
        a=1/(c-1); b=1/(2*sqrt(c)-2); values=[]
        for i in range(11):
            p=a+(b-a)*i/10; l=(c-1)*p*p-p if i<10 else .25
            values.append(J0(p,l,n)*(1+2*p)/(2*sqrt(p)))
        assert all(y>x for x,y in zip(values,values[1:]))
        assert abs(values[-1]-pi*sqrt(2)*(1-6*b)/(32*sqrt(b)))<1e-10

from math import sqrt, pi, sin
for r in (4,10):
    K=1+r; a=(r-3)/3; b=2*(r-1)
    L=(b+sqrt(b*b+4*a*K))/(2*a)
    for cells in (256,1024):
        dt=pi/(2*cells)
        # w=sqrt(L) sin(theta); first return to zero, Z0=0 only.
        t=2*dt*sum(1/sqrt(K/L+a*L*sin(dt*(j+.5))**2) for j in range(cells))
        print('limiting return',r,cells,round(t,9))
```

Observed output:

```text
frame jets, tensor components 360 5760
grid 1 2000 1.73653 1.13235 3.48669 -1 0 -3 5.9841e-14
grid 1 4000 1.73653 1.13235 3.48669 -1 0 -3 1.66533e-14
grid 100 2000 16.1587 215.725 44323 -15.1903 0.4485 -201 1.16644e-07
grid 100 4000 16.1587 215.728 44323 -15.1903 0.4485 -201 7.33053e-09
positive entry samples 18
split 1/8 1/16 45/2 15/16 3/4 -13/16
exact splits 782
radial and improved stress samples 4 24
radiation 512 -0.002891208643 0.0005759831483 3.460143433
radiation 2048 -0.002891208643 0.0005759831483 3.460143433
limiting return 4 256 2.35346964
limiting return 4 1024 2.35346964
limiting return 10 256 1.226745684
limiting return 10 1024 1.226745684
```
