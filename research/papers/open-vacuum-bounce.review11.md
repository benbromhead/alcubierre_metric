# A04 / R13 · Independent physical-relevance review, v6

<!-- review: physics cb5e0e4accc1762efc110fada37c7c9f49e02c6aae22c2bf4055e49b1c5c400a -->

## Abstract and verdict

**Retain the mathematical companion; HOLD external submission. Agent assessment, not peer review.** The prescribed, unreduced open-FRW law with $\alpha,\beta<0$ survives my checks. Tuning $\Lambda|\alpha|=3r$ costs $|\alpha R_b|=6$, $|\alpha\ddot R_b/R_b|=1+2r$ and central coefficients $-1,-1-2r$. No turn passes the simultaneous unit test. I support the all-ratio optimizing bounce and (21) for **every** $d>0$; $12/11$ is an unattained turn infimum, not a whole-orbit estimate. On (22) the positive-Euler alternative needs negative radiation. The two quoted loads miss the joint window $1/5<r<1/2$, which costs more than $480/49$ Euler units. This does **not** exclude more general states.

**Separately**, A15.15–17a gives a credible construction on the compact-test algebra under the stated absolute-stress hypotheses. It changes the assignment of terms, not the sign theorem. At $r=1/3,\bar\beta=1/12$ I obtain local and assigned-field affine ratios $1/16$ and $3/4$ and a Wick increment at least $15/16$, not a controlled weak-field example. Below I distinguish the actual gravity-only derivative from the net local derivative and give a fluctuation diagnostic. I also support the finite-turn comparison A15.18a–c, not a conclusion about the final ends of the oscillating examples. Missing primary comparisons, historical evidence, independent clean replay and human specialist review remain gates.

## 1. Evidence and notation

I hashed [v6](open-vacuum-bounce.md), 81,411 bytes, 863 LF-terminated lines, SHA-256 `cb5e0e4accc1762efc110fada37c7c9f49e02c6aae22c2bf4055e49b1c5c400a`. The original checkout contains **v5**. I checked public path history and retrieved the following earlier manuscript bytes; reports stay with their own versions. Report IDs link to the prior record, with SHA-256 prefixes from the original checkout.

| Revision | Manuscript SHA-256 | Earlier reports |
|---|---|---|
| `09bb91e` | `1e4a20e6f53ef1f902da5275b3144ae36ef29e8f0a5f4e437727c2c690f913d8` | [1](open-vacuum-bounce.review.md) `6c0f8804cedf`; then `73387c7` [2](open-vacuum-bounce.review2.md) `f341cee9da64`, [3](open-vacuum-bounce.review3.md) `0292149c2776` |
| `8c403a4` → `fdf8f32` | proof backfill, then v2 `2961811dc472d5985c9c7f9f94b2e80f0f11606fde88226c03e5fe549e51c66d` | No reassignment of earlier or later reports to v2 |
| `eebfdfa` | `6b332b04241da63c7152398fed076ef56bcf11ca26a8478c66e0e29fdbc85125` | [4](open-vacuum-bounce.review4.md) `358b51159ce5`, [5](open-vacuum-bounce.review5.md) `a4d6e9dd2cff` |
| `f278be8` | `271442bb4c894edaa16460421fe5723609585413359c4b5594bc8b872f2c989b` | [6](open-vacuum-bounce.review6.md) `8b5ba57a4a54`, [7](open-vacuum-bounce.review7.md) `4a1d3f187780` |
| `99c279d` | `5cce8daa84b40cfee5511d3669b72a677986a9d9f7bd851879cd703fd9a0b61f` | [8](open-vacuum-bounce.review8.md) `550f20c02690878d74cd6c55119e7530108470fd2c8a81bde4d735a04c231668`, [9](open-vacuum-bounce.review9.md) `9c12789159c5d84d1b4cc28efd55938fd626a5d95ba80922a64b27df840b7b40` |

I read 8 and 9 including their different methods and outcomes, not an endorsement inferred from the first report. I used the original [29 Dec 11:00 journal](../../logs/20261229T110003Z.md) `398c234ad3762b79336778c0b78106013f24dd48e018c355cad74c091be3d8bb` (1–89 `82a058ea0e187ad9a91a99c0345fadd5835750e6c28b9f376e47c57c5fe904fd`, radiation discussion and v5 closeout) and [12:00 journal](../../logs/20261229T120003Z.md) `4914ca75e9b152b24dfce4cab357ff3997cd57b1eff2c65125e1703732bae567`, especially 1–51, 128 and 282–308. The separately hashed 30 Dec claims below are **not** v6 or Lean. Equations and references [1]–[19] use v6 numbering.

| Symbol | Meaning here |
|---|---|
| $G,T^Q,S_{\rm res},\rho,P$ | Total Einstein tensor, model (1), residual $G-T^Q$, density and isotropic pressure (geometric unless stated) |
| $G_N,\ell_P,\zeta$ | Newton constant, $\sqrt{G_N}$, full Lorentzian $R^2$ coefficient; $\hbar=c_{\rm light}=1$ |
| $\sigma,r,d,K,m,\mathcal M$ | $\sqrt{-\alpha},\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r),m\sigma^2$ |
| $s,h,p,q,j,U,b$ | $t/\sigma,\sigma H,h',p',q',\sigma^2/a^2,U_b$; prime means $d/ds$, dot $d/dt$ |
| $D,E,A,\mathcal W,\mathcal J$ | $h^2-U,p+U,2D+E,D(A-D),2hA'-AE$; first three equal $\sigma^2(X,Y,R/6)$ |
| $L,F,V,f,F_c$ | (7) constraint and evolution RHS, (9) auxiliary, $1+2A$, $F_{\rm eff}=f+2rD$ |
| $z,Z,w,v,I_a,y,N$ | $a/\sigma,z^2,z',w_\eta$, remainder in (20), turn ratio $p_T/U_T$, entry cost $\tfrac12\log(U_T/b)$ |
| $\eta,\lambda,I$ | Conformal time, affine parameter $d\lambda=a\,dt$, weighted null integral |
| $\kappa,U_c,N_c,Z_c$ | (22) squared scaled end rate, central $U$, their sum, $\operatorname{sech}^2(\sqrt\kappa s)$ |
| $\bar\alpha,\bar\beta,\bar d,\omega,t_B,\bar m$ | Tilded alternative constants in (23)'s original units, $\bar\alpha/\bar\beta,\bar\beta/(1-r),\max(\lvert\bar\alpha\rvert,\bar\beta)$ |
| $C_{\rm rad},B,Q_s,\Delta,W$ | Geometric radiation coefficient, positive alternative Euler coefficient $\widetilde\beta$, scalar reference $T^Q[B,B]$, state increment tensor and its $8\pi G_N\Delta\langle\phi^2\rangle/6$ (summed over fields) |
| $p_0,\lambda_0,c,z_0,w_0,h_0$ | A06d only: $B/a_{\min}^2,B\widetilde\Lambda/3,-C_{\rm rad}/(3B),a_{\min}/a,1-2BX,BH^2$ |

## 2. Does the prescribed solution give the claimed physical counterexample?

**To the chart implication, yes; to a semiclassical state conjecture, not established.** The coordinate calculation in §9 uses (3), not a solved Friedmann equation. In original units the sectional entries are $-(X+Y),X$; the mixed Ricci eigenvalues are $3(X+Y),3X+Y$ (latter triple). The mixed scalar Hessian has entries $-\ddot R,-H\dot R$ (latter triple). Contracting gives $(\rho_1,\rho_1+P_1)=(-6H\dot R+3RY,2(\ddot R-H\dot R)+4RY)$ and $(-3X^2,4XY)$ for the third. Thus $\sigma^2(\rho_{\rm res},\rho_{\rm res}+P_{\rm res})=(3L,-2(j-F))$ even off shell. Differentiation gives $L'=2h(j-F)$. Static tuned data maintained forever pass the constraint but miss $j=1+2r$; evolution at a turn cannot be obtained by cancellation. Isotropy, spatial constancy and geodesic comoving flow give spatial conservation; Bianchi and metric compatibility already suffice on shell. The residual can be left as a cosmological constant, or **alone** modeled by a constant minimally coupled scalar at a stationary potential of value $\Lambda/(8\pi G_N)$. Neither supplies the rest of the source.

**Continuation.** The quartic data have $Kb^2-b=d$, $j(0)=2d+b$; time reversal flips $h,q$, giving relative quartic coefficient $(2d+b)/24$. On outward entry $h>0,U\le U_e<b$, the non-square part of (14) beyond $h^2+rh^4/3$ is $(b-U)(d/b+KU)\ge(b-U_e)d/b>0$. No return. Differentiating $V$ gives $4KU^2+2(r-1)Up-2U-6p^2$; the completed square bounds growth on finite intervals, hence $h,p$, then $q$ from $V$ and the logarithm of radius by integration. Using $1/V\le hb/[(b-U_e)d]$ bounds $\log V$ by an integral of $-U'$ **before** assuming decay. Thus $h$ stays away from zero and $U$ decays exponentially. Integrating the square gives $p\in L^2$; bounded $q,j$ preclude fixed-height excursions first of $p$, then of $q$. The constraint selects $h_*^2+rh_*^4=d$. Only now solve for $q$ on the tail. The constrained characteristic polynomial is $(\mu+2h_*)(\mu^2+3h_*\mu+1+2rh_*^2)$; all roots have negative real part. Decrease the exponent to absorb any Jordan polynomial, then absorb the small quadratic remainder by Grönwall. Integrability of $h-h_*$, not just convergence, gives the exponential equivalents.


At the quartic data $L_U=2Kb-1>0$. Persistence of $j>0$ and both strict outward tests gives nearby complete ends. At $h=q=0$, $KU^2-U=d+\epsilon^2$, taking $p=\epsilon>0$ yields $p\ge\epsilon$ centrally and a neighborhood retaining $p>\epsilon/2$; taking $p=-\epsilon$ reverses the central crossing, forcing two more. Four zeros contradict $h'''>0$ by Rolle; $q$ increasing through zero gives simple outer crossings. Thus persistence is displaced, homogeneous and constrained, not PDE stability.

**Domain attack.** The height $e^{-x}$ fills the whole upper half-space. No missing pole, quotient, lens or finite-time cut. Bounded future chart time controls $x$ by integrated speed and hence $e^{-x}$, so the transverse coordinates converge too; similarly to the past. Independently, causal reach is exactly hyperbolic distance at most elapsed conformal time by minimizing arcs. Diamonds are closed in compact time strips times compact balls; time is temporal. Along $x=\eta$ with transverse coordinates zero, $k=(1/a,1/a^2,0,0)$ cancels both connection accelerations and has two infinite affine ends by the positive radius floor. Every AC future timelike competitor strictly increases $\eta-x$. With $G_{kk}=T^Q_{kk}=-2Y/a^2$, I get the tuned absolute bound $4(C_P+1)e^{c_*}/(c_*\sigma^2)$ where $c_*$ is (13)'s growth constant. Both $H/a$ endpoints vanish separately; integrating its derivative yields (4), not a principal value.

For any geodesic the spatial vector $a^2$ times spatial velocity is parallel for the unit slice connection, with constant norm $P_0$. Squared time speed equals $P_0^2/a^2$ minus the signed squared tangent norm. Both speeds are bounded even at spacelike turns. Finite affine intervals therefore stay in compact tangent-bundle subsets and the ODE continues. This proves **all** geodesic completeness; smooth time orientation, ordinary global hyperbolicity and timelike completeness then give same-dimensional Lorentzian $C^0$-inextendibility by [9]. The bigger wedge and Milne cone extend conformal images, not the physical metric isometrically. An artificial restriction of (22) extends to (22); only the full solution gets these conclusions.

**Units, signs and order.** Traces are $-6\Box R,E_4/2$ with $\sigma^4 E_4=24\mathcal W$. The local metric-action coefficient $-\alpha/6$ is positive. The third tensor is not another such metric variation. Multiplication by $8\pi G_N$ converts length$^{-4}$ physical stress to geometric units; both coefficients are lengths squared. For real conformal scalars, Dirac fields (half per Weyl/Majorana), Maxwell fields:
$$
 N_E=n_s+11n_D+62n_v,\quad
 (\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+6n_D+\chi n_v,N_E)+(-96\pi G_N\zeta,0).
$$
Here $\chi=-18$ in [14]'s quoted point-splitting/zeta convention, $+12$ in dimensional. Inverse-metric variation of the full $R^2$ action gives $-H^{(1)}$ per volume, stress shift $+2\zeta H^{(1)}$, trace shift $-12\zeta\Box R$ before rescaling; half-action gives half the shift. Volume continuation and $I_E=-iI_L|_{\rm cont}$ each contribute $-i$, hence $\zeta_E=-\zeta$. Moving a fixed term does not change its net coefficient. Under [6,7]'s hypotheses $\beta=2(8\pi G_N)a_4/(4\pi)^2>0$; no such list or shift realizes the original law. Matching magnitude **only** gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$ and $\ell_P^2(|R_b|,\Lambda)=1080\pi r(2b,d)/N_E$ on quartics, about $0.0297$ and $(6786,3393)$ for $N_E=r=d=1$. More species can reduce these Planck ratios, not the active-scale costs. At fixed $\Lambda$, classical vacuum gives $X_0=\Lambda/3,Y_0=0,H^{(1)}=0$; first-order reduction yields $H^2=a^{-2}+X_0+\beta X_0^2>0$ for $|\beta|X_0\ll1$. This treats the corrections as perturbations, not a leading independent metric square, and tuning need not hold $\Lambda$ fixed. The exact orbit says nothing by itself about radiative stability, neglected terms or ghosts.

## 3. Sharpness and joint cuts in v6

**All turns.** Put $z_T=p-U$ at $h=0$. The frame amplitude is $\max(U,|p|)/\sigma^2$, and the scalar jet in successive powers $\sigma^2,\sigma^3,\sigma^4$ is $6(z_T,q,-F_cE)$. On quartics $\mathcal M|R_b|=6mb>3$, $\dot R_b=0$, $\mathcal M|\ddot R_b/R_b|=m(1+2d/b)>1$, variation length $\sigma/\sqrt{1+2d/b}$. More generally $mU>1/2$ and $rU=1+2z_T+(z_T^2+d)/U$. Passing scalar amplitude at one gives $m|z_T|\le1/6$, $mE>5/6$, $-F_c\ge rU>2/3$, whence $m|A''|>5/9>|A|$. This rules out (19) even at maxima, asymmetric data and scalar zeros. A finite global relative first-derivative bound propagates any scalar zero identically, whereas there $A''+3hA'=2d+2rD^2>0$. This separately excludes all the sign-changing examples. It does not order sup ratios using $Y$; a central local minimum changes the denominator.

For controlled orbits lower bounds on $f,F_c$ are $1-2\sup U-2\sup|p|,1-2K\sup U-2\sup|p|$. On quartics, §6.5 and sufficiently small displacements the limits exceed central/nearby respective test values, so minima are attained. Tuned central values are **upper** bounds, not floors. Both signs reverse there; $b\le1/2$ does not by itself force reversal of $f$. My independent trace integration (§9) recovers the two reported sets of sampled observables, including $f\simeq-15.190$ away from zero. Constraint errors depend on variables; no sample locates a global extremum by proof.

**All-ratio optimizer.** At fixed $r,d>0$, $F_c=2p-\sqrt{1+4K(d+p^2)}$ is strictly concave. Maximizing gives $rp_T^2=d+1/(4K)$ with $p_T>0$, $U_T=p_T+1/(2K)$, $F_c=-2rp_T<0$. This is a turn ceiling. Locally $q$ is free, globally choose zero. The cost is $N\le y\log(1+1/r)/4$ by the chord bound with $b=1/(2K)+\sqrt{r/K}p_T$ and $1/2<y<1$. Before entry (10) bounds $V$ above on finite intervals and $p^2+h^2+rh^4/3\le h\max(V,0)+KU_T^2$ bounds $h,p$, then (10) bounds $V$ below, hence $q$ stays bounded. Since $Z\le1/b<K$, finite conformal time implies finite cosmic duration here. My direct check gives $z^{-4}(I_a)_\eta=2L+U+h^2+j-F$ without loss at zero.

* For $1/12\le r\le3$ the linear bracket in (20) is at least $r-3$. The nonnegative sine kernel through $\pi/\sqrt3$ excludes earlier recollapse and supplies area $2y/3>N$ since $\log13<8/3$. For $r\ge3$, through $w=1$ the bracket is at least $(r-3)(1-2w^2/3)$. Hence $v\ge y$, $\eta\le2w$; $(I_a)_\eta\le2d/b^2+2/b=2K$ gives $w_{\eta\eta}\le6Kw$. Multiplication by $2v$ gives $v^2\le1+6Kw^2$; the cost to one is at least $1/(1+\sqrt{1+6K})>1/(4r)>N$. Linear lower growth forces finite entry.
* For $r\le1/12$, the shifted scalar $B_a=A+1/(2K)$ starts at rest at zero with positive forcing by square completion. Up to the proposed stop, $0\le B_a\le6b$ gives $Z''>1$, so expansion persists and $D'=2h(A-2D)$ traps $D$ in $[-U_T,3b]$. I get upper forcing after moving the linear term right, divided by $b^2$, at most $39/8+\sqrt{13}$ or $5K/2+21r$, both below nine. Thus $B_a\le\pi^2 b/2<6b$. From a positive maximum to a putative first zero the loss is at most $19\pi^2/216$ times that maximum, using the nonamplifying damping kernel with the **negative** lower envelope. Finally $Z''+Z/K\ge2$ and $2(1-\cos x)\ge9x^2/\pi^2$ through $\pi/3$ force the hit by $\pi/(3\sqrt b)$, transverse by strict expansion.

Hence entry and reflection give complete single bounces for every fixed pair. At the turn $f=r/K>0$ but $\mathcal M|R|=3m/K\ge3/2$ and $\mathcal M|\ddot R/R|=2m(1+4Kd+rp_T)>2m$. The first derivative vanishes only as a local test.

**Mixed curve (21).** Since $U(K-y^2)>1$, division by $K-y^2$ gives a strict underestimate of $B_T$ from its coefficient in $U$. For $|y|\ge1$ this quotient is at least three. Otherwise its reciprocal is at most $(1+y)/6+1/\max(3|y|,2-y)$, increasing to $11/12$ then decreasing after $1/2$. At $r=2,y=1/2$ the quadratic coefficients for $U_T,b$ are $11/4,3$. The positive root decreases with that coefficient, and multiplying the root by the coefficient increases with it at every $d>0$. Thus $1<U_T/b<12/11$ without any small-$d$ assumption; $N<\tfrac12\log(12/11)<1/3$. The same sine comparison applies with $v(0)=1/2$; it needs **no** strict $y>1/2$. Transversality then permits (14) for all $d>0$. I recover $B_T=3U_T\downarrow12/11$, $f=1-U_T,F_c=1-5U_T$, $\dot R=0$, active scalar and relative second derivative $6U_T,6(5U_T-1)$ tending to $24/11,54/11$. No zero-constant orbit or orbit-wide optimization follows.

## 4. What can be changed on the same metric?

On a quartic orbit the tail of the trace fixes $\beta$ at fixed constant (Euler nonzero, box zero), then the center fixes $\alpha$ (reverse). With varying constant the leading changes of $\sigma^2 R,\sigma^4 E_4$ are $(3,-12b)(2d+b)s^2$, but both changes are positive late. A nonzero determinant at three finite times persists on nearby constrained data. Do **not** use that short test for every optimizer: $\mathcal W''/E=(4-2r)p_T^2+(2/K-1)p_T>0$ for $r\le1$.

I also tested the singular cases in the classification. Near an interior minimum $E>0$, $D$ varies since staticity would miss $j=2d+U$; constant $A$ would force constant $\mathcal W$ and trap $D$ among at most two roots. Elimination of the box thus forces $\mathcal W=\kappa A+\kappa_0$ for any different triple. Writing $y_c=D-\kappa$, $k_c=\kappa^2+\kappa_0$ gives $y_cE=k_c-y_c^2$, $y_c^2-k_c=M_cU^2$ globally without dividing by $y_c$; $M_c\ne0$. On a varying interval off zero, $EA_D=-(y_c^2-k_c)^2/y_c^3$; the coefficient of $U$ in $A''+3hA'$ is $12k_c(y_c^2-k_c)^2/y_c^5$. Nonzero $k_c$ forces a rational square equal to $(y_c^2-k_c)/M_c$, impossible at its simple complex zeros. Thus $k_c=0$, $D+E=\kappa$ everywhere, $\kappa>0$ by uniqueness at a turn. Integration gives the centered cosh. Setting the two nonconstant density coefficients to zero gives $2(1-r)\kappa=1$ and $KU_c=(3-r)\kappa$; evolution extends by continuity. The optimizer has $U_T-p_T=1/(2K)$, not the required $1/K$, even at arbitrary initial $q$. The mixed curve has the wrong ratio. On full (22), $I[G]=-\pi N_c\sqrt{U_c/\kappa}/\sigma^2$; the original minima are $(r-1)/K,-2\kappa$. Scalar zeros are on the flanks.

Since $\mathcal J=2\kappa E-rE^2$, $A''+3hA'=2\kappa E$, I recover (23), and the excess of scaled residual density over its constant is $-3(1-r)(\bar\beta+r)E^2$. Only the original triple leaves pure cosmological residual. Multiplication by $a^4/\sigma^2$ gives $C_{\rm rad}=-48(B-r\widetilde\alpha)/(3-r)^2$ of dimension length squared. For fixed alternative constants with $B>0$ the matched $\widetilde\Lambda\ge0$ requires $\omega\le1/2$ and its value in (25); unshifted this means $n_s+n_D\le98n_v$ or $38n_v$, respectively. The derivative of $-C_{\rm rad}/(48B)$ has numerator $2-(3+r)\omega>0$, so the strict endpoints of the cost are $16/3,12(1-\omega)$. In Planck units
$$
 \sigma^2/\ell_P^2=N_E(1-\omega)/[360\pi(1-r)],\quad
 \ell_P^2 H_\infty^2=180\pi/[N_E(1-\omega)],\quad
 \ell_P^2\widetilde\Lambda=270\pi(1-2\omega)/[N_E(1-\omega)^2].
$$
The $-18$ single Maxwell gives $9\pi/4$ for the middle number. Active central scalar amplitude, first and relative second derivative are $6\bar m/K,0,8\bar m\kappa^2\ge1/(1-r)$ (replace $\bar m$ by one for original). Sup scalar amplitude $12\bar m\kappa\ge3$; the mixed end alone costs $\max(6|t_B-1|,3t_B/2)\ge6/5$. Differentiating $Z_c$ gives global $Y$ ratios $4\sqrt{\bar m\kappa}/(3\sqrt3)$ and $2\bar m\kappa\ge1/2$, attained at $Z_c=2/3,1$. No alternative split passes the joint cuts.

**Change the split instead.** At fixed geometry the alternative coefficients are affine on $0<Z_c\le1$. Center null exceeds center metric by $2\bar\beta U_c$, tail metric exceeds tail null by $t_B$. Thus (26) takes the lesser of center metric and tail null even for $1\le t_B\le2$. Each individual infimum uses its lesser endpoint, unattained at positive slope. The two common-bound candidates intersect at $4/(5+r)$, giving maximum $3K/(5+r)$ and unshifted Maxwell optimum only at $r=5/31$. The affine weight is $dt/a$, so the quadratic-to-linear $E$ moment ratio is $3N_c/4$ by integrating $\partial_x(\tanh x\operatorname{sech}^3 x)$. Hence the model fraction $(1-2r-3\bar\beta)/K$ is negative for $t_B\ge31/40$ (all matched unshifted lists), making its **integral positive**. Requiring the reverse sign and positive floor gives precisely (28); substitution gives the strict ceiling $(5r-1)/(3K)<1/3$, approached as $r\uparrow1/2$, $\bar\beta=(1-2r)/6$.

**Radiation.** In [3] I used (4)–(5), scaling after (10) and (12), not the suspect (8). The conformal rate squared minus one is $a^2 X$. Thus $(B,C_{\rm rad})=G_N(u_M,v_M)/(180\pi)$, with pairs $(1,-6),(11/2,-51/2)$: complex-scalar and Dirac normalizations. The real-scalar difference $-1/(480\pi^2a^4)$ from [18,19] gives half that scalar coefficient after multiplying by $8\pi G_N$. At zero box the required $48/(3-r)^2$ meets six only at $r=3-2\sqrt2$ with **added** $3/(4B)$ cosmological constant, lower root and zero tail floor. The Dirac cost $51/11$ is below $16/3$; additive mixtures exceed that threshold iff $2n_s>23n_D$. Matching six with finite shift gives $\omega=(6r-r^2-1)/(8r)$ and $\zeta=n_s(1-\omega)/(34560\pi^2)$ for scalars. In (28) substitution instead requires
$$
 -C_{\rm rad}/B>48(1-r^2)/[(1-2r)(3-r)^2]>480/49
$$
by strict increase from $1/5$. This excludes the two numbers and positive Euler-weighted mixtures only.

## 5. Separate journal attack: the scalar state and what it costs

[30 Dec lines 1–59](../../logs/20261230T070002Z.md#L1-L59), 10,104 bytes including final LF, SHA-256 `81a1e7a7567edcbb3b67e824345d48b9ca6dd933cf446e5414a20a95d9259b57`. **Supported as conditional algebraic-state and stress claims. Not in v6.**

**A15.15.** For hyperbolic distance $\xi$ and $x=\tanh(\xi/2)$ the radial kernel $P_*=\operatorname{sech}(\xi/2)$ has log derivative $-x/2$, second derivative divided by itself $(2x^2-1)/4$, hence radial Laplacian eigenvalue $-3/4$. It is smooth at coincidence and has no other cut locus. The rescaled equation on the static cylinder is $\partial_\eta^2-\Delta_{\mathbb H^3}-1$, so $u=\cosh((\eta-\eta_0)/2)$ or the corresponding sinh solves the temporal part. In ball coordinates the Legendre series [27,28] is a Gram sum: each feature is a spherical harmonic times the radial power and $\sqrt{1-R_x^2}$, with the time factor $u/a$. Compact supports lie in a smaller ball where absolute uniform convergence follows by the addition theorem and Cauchy–Schwarz. Thus the smooth kernel is positive on complex smearings even for sinh. It vanishes on the equation ideal, preserves the antisymmetric part and increases the Hermitian form. Wick pairing, or Gaussian mixing of coherent shifts of the centered reference, gives a quasifree state with unchanged Hadamard singularities. The spatial function decays but is not square integrable ($P_*^2\sinh^2\xi$ grows exponentially). The $L^2$ spectral gap is not a positivity test on this algebra. No static ground state, global Fock normality, cone-tip extension or finite-volume approximation follows.

**A15.15a–b.** Varying $-R\phi^2/12$ gives $+(G_{ab}+g_{ab}\Box-\nabla_a\nabla_b)\phi^2/6$. For the change in rescaled field $a\phi$, denote the field, time-derivative and spatial-gradient variances by $V_s,T_s,J_s$. The two time-dependent cross terms in the kinetic and improvement densities cancel; the residual curvature gives $-V_s/2$. Constant spatial diagonal implies $J_s=3V_s/4$ for this mode. I get $a^4\Delta\rho_{\rm phys}=(T_s+J_s-V_s)/2=\mp b_0/8$ (cosh then sinh); §9 checks pressure independently including arbitrary conformal acceleration. Thus $C_{\rm rad}=-\pi G_N b_0$ for one cosh addition. The constant-space cosh of unit frequency gives $-b_0/2$ and can equally be a deterministic mean shift. Nonnegative derivative variances for any smooth invariant **positive bisolution addition** yield $V_s\ge2|a^4\Delta\rho_{\rm phys}|$, attained at the centered homogeneous turn; the decaying construction costs four times this there. Not a bound for subtracting unrelated Hadamard states. In particular $W\ge |C_{\rm rad}|/(3a^2)$ when the entire negative load is so supplied to the zero-radiation reference.

**A15.16.** The actual slab maps onto a causally convex subset of the future cone: the future set cannot be exited and Milne time between endpoints stays in the interval. The restricted vacuum retains positivity and the correct commutator; conformal transport gives one inverse conformal factor per argument. A conformal origin shift rescales both Minkowski arguments and cancels the two weights. Spatial invariance follows from Lorentz invariance. This uses [20,21], not a blanket stress transformation. In [22] at zero mass and conformal coupling the two nonzero coefficients of $[v_1]$ are each $1/720$; multiplying by $8\pi G_N/(4\pi^2)$ gives $G_N/(360\pi)$. Its $I=-H^{(1)}$, Weyl variation zero here. With zero finite $I$ coefficient the stated trace agrees with $Q_s$ by conformal flatness. [23] gives the same signs independently. A conserved isotropic traceless difference is $C/a^4$ including through a turn. Choose disjoint time neighborhoods and splice the logarithm of the scale smoothly to $\eta$ in one, unchanged in the other. Each slice neighborhood is itself causally convex; both the state restrictions and local geometry agree there with the respective comparison. The flat patch calibrates $C=0$ and conservation propagates it back. This is a sound **conditional** locality argument adapting [the earlier cone reasoning](../anec/round2/hadamard2.md#L31-L35), not an identification of all subtraction prescriptions or a transport of the closed modes in [22].

**A15.17–17a.** With $B=n_sG_N/(360\pi)$ the change to gravity requires $\zeta=(B-\widetilde\alpha)/(96\pi G_N)$ in (16)'s convention. I obtain
$$
 \sigma^2(\rho_s,\rho_s+P_s)=(3\bar\beta[\kappa^2+(1-r)E^2],4\bar\beta(1-r)E^2),\qquad
 \sigma^2(\rho_{s+\Delta},\rho_{s+\Delta}+P_{s+\Delta})=(3\bar\beta\kappa^2-3r(1-r)E^2,-4r(1-r)E^2).
$$
Thus the field ratio to $I[G]$ is $3r/K$, not (27); restoring the finite local term makes the ratio one. At the center $W\ge8(\bar\beta+r)/[K(3-r)]$. Subtracting from the **net local** derivative leaves at most $(2r-3-3r^2-2K\bar\beta)/[K(3-r)]<0$. At the example after (28) the lower bound is $15/16$, but the centered decaying construction itself costs $15/4$. Its local floor, radiation cost and assigned-field ratio are $1/8,45/2,3/4$.

**R13v6P1 — specify which derivative is moved.** With $Q_s+\Delta$ on the source side the gravity-only square corresponds to $\widetilde\alpha-B$, so its derivative is $f_g=1+2(1-r)A$, not $\widetilde f$. It has minimum $(3r-1)/K$ (zero at the example), tail limit three. Subtracting $W$ makes the center even worse than the journal bound by $2\bar\beta/K$. For both explicit cosh constructions the conformal interval is finite, hence $W\to0$ on both ends; **$f_g-W$ must cross zero on each flank**. This is a rearrangement of the state *difference*, not the full renormalized gravitational response. A conformally covariant Wick square normalized to zero in Minkowski would calibrate the reference to zero by [20, p. 14]; a general finite curvature shift need not. Specify the composite observable before interpreting a coefficient as a measured coupling. For A06d at zero net box the journal's $1-W\le1-cp_0<0$ also survives this distinction: $f_g=1+BR/3$ and at a turn
$$
 f_g-W\le 4(\lambda_0-p_0^2)/(1+2p_0)-p_0-\lambda_0/p_0<0.
$$
Multiply by $1+2p_0$; the numerator is $(2-1/p_0)\lambda_0-p_0-6p_0^2$, negative separately for $p_0\le1/2$ and $p_0>1/2$ using $\lambda_0\le1/4$.

**R13v6P2 — fluctuation check, not a quantum point variance.** For a single Gaussian displacement in the decaying example, write $g_s$ for its rescaled random spatial field at $\eta_0$. Before averaging, retain the spatial improvement $-\Delta_{\mathbb H^3}(g_s^2)/6$. Since $\Delta_{\mathbb H^3}g_s=-3g_s/4$, the classical displacement contribution to $a^4\rho_{\rm phys}$ at the center is $|\nabla g_s|^2/6-g_s^2/4$. The three orthonormal derivatives and value are independent centered normals by isotropy and Gaussianity, of variances $b_0/4,b_0/4,b_0/4,b_0$. The mean is $-b_0/8$, variance $13b_0^2/96$, ratio to squared mean $26/3$. This is finite scatter of the *conditional means* in that mixture. For smooth normalized spacetime smearings tending to that point the mixing part tends to this value by smooth covariance, and contributes nonnegatively to the full smeared variance. Independent equal copies divide that relative mixing contribution by their number. It is neither a pointwise quantum stress variance nor a no-go theorem for other states, smearings or large species number. Quantitative stress noise and backreaction at the proposed physical resolution remain open.

## 6. Separate extension tests and energy conditions

**A15.18a–c.** [Lines 60–92](../../logs/20261230T070002Z.md#L60-L92), LF-inclusive `a15ac3376ac1538b275088f0081e3985ee64557ccef844b7107e19d1b19f0992`. I recover $2w w_{\eta\eta}=v^2+dZ^2+(w^2-1)[4-Z+(3-r)(w^2-1)]$. For $r\le3$ reaching one suffices since $Z\le1/b<K\le4$ before entry. For $r\le1$, $p_T>U_T-b$ follows by squaring, so $A+b$ starts positive. While $w\le1$, $D\le0$ and the lower forcing $2d+b-rb^2/2$ is positive. On any last descent to zero the damping has favorable sign; cosine comparison from the last stationary point excludes contact through $\pi/(2\sqrt{2b})<\pi/2$. A tangency has strict convexity there, so also has such a descent. Until then $Z''+2bZ>2$ gives expansion and forces entry by this time unless one was reached first.

For $1\le r\le3,y<1$, $N\le-y^2\log(1-1/K)/2\le y^2\log2/2<2y/3$. For $y\ge1$, $(I_a-Z)_\eta=2dZ^2+Z(1-w)^2$ gives $I_a\ge w(Z-Z(0))$ up to the stop. On $v>0$ integration gives $v^2\ge y^2+(2r-2-Z(0))w^2+(1-r/3)w^4$, uniformly positive on $[0,1]$ since the quadratic coefficient exceeds $-1$. Nonnegative initial $q$ helps forward only. For symmetric data both ends thus follow. For $r>3$ the limiting polynomial system at $Z=I_a=0$ conserves $v^2-2(r-1)w^2+(r-3)w^4/3=K$; the outer turning root is simple, the interior zero crossings transverse. Continuous dependence on any **fixed finite** number of periods gives physical positive $Z$ examples with arbitrarily many turns below entry, not an infinite oscillating solution or a proof of either final end. At their initial turns $p_T/U_T\to\sqrt K$ and the joint cut fails. Global residual and minimum-point failures still apply on the constructed interval; for the first correction use a positive $D$ crossing on the first expansion ($w$ exceeds one in the limiting oscillation). No global achronal integral or all-geodesic assertion on these unknown maximal ends.

**R13v5E2/E2a, A06d–d.5a.** Separate from (22)–(28). With $k_0=cp_0^2=p_0+p_0^2+\lambda_0$ the lower root gives $w_0=\sqrt{1-4\lambda_0+4k_0z_0^4}$, $h_0=p_0z_0^2+(1-w_0)/2$, $BY=2k_0z_0^4/w_0$. The upper root cannot turn. A simple lower turn with a full expanding end exists exactly for $c>1$, $0\le\lambda_0\le1/4$ among nonnegative constants; above criticality the branches meet at nonzero speed with divergent derivative. The smooth acceleration law preserves the constraint through the minimum, not a static gluing. Milne ends at zero and exponential ends otherwise give infinite cosmic and affine lengths. At zero, $Y=O(a^{-4})$ suffices for absolute convergence; otherwise the exponential estimate works. The same full-slice completeness, achronality and [9] apply. Metric derivative one, null infimum $\sqrt{1-4\lambda_0}$.

The local integral has the opposite sign to $J_0=\int_0^1 z_0^4(1/w_0-1)/\sqrt{h_0}\,dz_0$. At fixed radius the derivative of the parenthesis divided by $\sqrt{h_0}$ has sign $2h_0-w_0(1-w_0)/2>0$ inside. Endpoint domination uses $w_0\ge(1+2p_0)z_0^2$ and the zero-constant lower bound on $h_0$. Critical value $\pi\sqrt2(1-6p_0)/[16(1+2p_0)]$ versus strictly negative initial value gives one interior crossing iff $p_0<1/6$. At fixed $c\le7$ there is none. For $c>7$, use $q_0=p_0/(1+2p_0)<1/4$, $R_z=w_0/(1+2p_0)$ and $A_z=(1-R_z)/(2q_0)$. I obtain $\partial_{q_0}A_z=A_z/(q_0R_z)$ and the derivative bracket for $J_0\sqrt{p_0}/(2q_0)$ in the journal: at least $1/2$ for $A_z\ge1$, greater than $1-4q_0$ otherwise since $1-A_z\le R_z$. Endpoint integrands dominate by monotonicity. At criticality $p_0=1/[2(\sqrt c-1)]$ gives fixed-load threshold **16**, not seven; equality gives a zero only there. At fixed $cp_0>1$ and $c\to\infty$, $(A_z-1+z_0^2)/(1-z_0^2)\to cp_0(1+z_0^2)-1$ uniformly positive, and the limiting integral increases with $cp_0$, from $-16/35$ at one to positive at five by the decreasing-weight estimate. This supports the limiting sign argument, not a certified decimal root.

For $p_0\le10^{-5},\lambda_0\le4p_0$, $0\le h_0,B(X+Y)\le9p_0$, giving mixed amplitude $\le27p_0$. Differentiating $Y$ gives $\dot Y/Y=-2(1+(1-4\lambda_0)/w_0^2)H$, hence $D_1\le12\sqrt{p_0},D_2\le180p_0$. Both signs occur: at zero and at $4p_0$ where concavity of $h_0$ in $z_0^2$ gives a decreasing density ratio relative to $z_0^4/\sqrt{1-z_0^2}$, whence the fourth moment is at most $35/48$ and Jensen gives mean $1/w_0>1$. MM costs have $p_0\ge1$ and fail mixed amplitude already. At criticality $B|\ddot R/R|=\sqrt c/|\sqrt c-2|>1$ when defined; at four the scalar vanishes with nonzero second derivative.

**R13v6P3 — A06d can be small under both definitions and still have the wrong residual sign.** For example, take $\lambda_0=4p_0$. Use $x_0=BX$, $\tau=t/\sqrt B$, $H_0=\sqrt B H$, $R_0=BR=12(\lambda_0-x_0^2)/w_0$. Then $|x_0|\le8p_0$, $.999<w_0<1.001$, $47p_0<R_0<49p_0$, $|H_0|\le3\sqrt{p_0}$, $|\partial_\tau H_0|\le9p_0$. With $g_0=w_0^2-1+4\lambda_0\le21p_0$, $\partial_\tau g_0=-4H_0g_0$ and $\partial_\tau R_0=6H_0g_0^2/w_0^3$, the first and second relative derivatives are below $180p_0^{3/2}$ and $5000p_0^2$ respectively. At zero constant $R_0=-3(w_0-1)^2/w_0$, $\partial_\tau\log|R_0|=-2H_0(1+1/w_0)^2$, so $|R_0|\le12p_0^2$ and relative derivatives are at most $24\sqrt{p_0}$ and $700p_0$ (use $|\partial_\tau w_0|\le126p_0^{3/2}$). Frame amplitude is at most $9p_0$ in both. This is a different law with an enormous signed load and the field cost in §5, **not** a counterexample with residual NEC or a v6 claim. No interpolation through scalar zeros is implied.

**Energy ledger.** Entries are global pointwise tests; “no” means failure somewhere. Original rows cover all the complete original examples. The alternative and scalar rows use full (22), $B>0,\widetilde\Lambda\ge0$. A15.16–17 rows are conditional only.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Original cosmological residual | saturated | yes | yes | no |
| Total $G$, original $T^Q$, each original correction, bare first and third tensors | no | no | no | no |
| Alternative constant alone | saturated | yes | yes | only if zero |
| Negative radiation, combined alternative residual, alternative local term, local plus radiation, alternative third correction | no | no | no | no |
| Alternative first correction, $\bar\alpha<0$ or $\bar\alpha>0,r>1/3$ | no | no | no | no |
| Alternative first, $\bar\alpha=0$ | saturated | yes | yes | yes |
| Alternative first, $\bar\alpha>0,r\le1/3$ | yes | yes | yes | no |
| Scalar reference $Q_s$ | yes | yes | yes | no |
| Cosh increment, scalar plus that load, gravity square transferred to source, residual against assigned scalar | no | no | no | no |
| Sinh increment alone, positive normalization | yes | yes | yes | yes |
| A06d total, negative load, combined residual, local plus load, positive-constant local | no | no | no | no |
| A06d zero-constant local | yes | yes | no | yes |
| Unspecified independent state in v6 | unknown | unknown | unknown | unknown |

Zero increments and zero tensors pass all four. At the tuned center the scaled pairs for residual, total, model and corrections are $(3r,0),(-3,-2),(-3-3r,-2),(-3,4r-2),(-3r,-4r)$. At any minimum $E>0$, total and original model have scaled null sum $-2E$, third $-4rUE$. For the first, $-2(1+2rD)E<0$ somewhere between two increasing positive levels of $D$ on expansion (use the last lower hit). On (22) the alternative local and third sums are $-2E+4(1-r)(\bar\beta+r)E^2,-4\bar\beta DE$, negative late. The first has pair $(3\bar\alpha E(2\kappa-rE),4\bar\alpha E(\kappa-rE))$, strong combination $-6\bar\alpha rE^2$ and $rN_c/\kappa=4r/K$. The finite change has negative first parameter and fails NEC late even with a constant. The reference strong combination becomes negative late. In A06d the local sum is $2BX$ times the total; at zero constant its ratio to positive density is $8(1-BX)/[3(1-2BX)]>4/3$ and exceeds two late. These signs do not follow just from any integral.

## 7. Primary texts and formal record

I opened the equation or theorem pages below; no abstract was used as equation evidence. Numbers through 19 match the manuscript. Later numbers are additional sources for this review.

* [1, v2 p. 2 theorem and (6)](https://arxiv.org/pdf/2510.13971v2#page=2), [published p. 083530-2 including n. 1](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2): nonstatic, positive $C^2$, bounded invariants, null complete; same affine scaling. [2, v2 PDF pp. 3–6, (2.1)–(2.6), Theorem 1 (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=5) instead imposes the full real axis and complete boundaryless slices, both affine ends, a joint independent-endpoint lower limit, not absolute integrability. The sign is prior; prescribed-source existence is different.
* [3, pp. 10–11, (1)–(6), (8), (10), (12)–(15), (18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), scan `5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74`: $+---$, negative source in (2), first tensor removed after (5), $J_{00}=a^{-2}$ in conformal time gives comoving $a^{-4}$, (15) approaches linear proper-time growth. Magnification confirms no visible matching $a^{-2}$ after $960\pi^2$ in (8); I found no authoritative correction. [18, pp. 11–12,14, (65),(74),(83)–(84)](https://arxiv.org/pdf/2110.06662v2#page=12) give hyperbolic minus BD and the Milne limit for three spatial dimensions. The last discussion on p. 14 **anticipates** a general scale-factor replacement, not its proof. [19, pp. 2–4, (1)–(4),(6)–(8)](https://arxiv.org/pdf/1406.3360v2#page=4) gives the same comoving sign at infinite inverse temperature; Minkowski is the zero at $2\pi$.
* [5, v1 pp. 6,9,12,14–16, (2.1),(2.13a,b),(2.14e), §III M1, (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9) same expanded first, reversed third with plus sign, dimensional weights, **closed** radiation-free exact de Sitter as well as reduction. [14, v4 pp. 6–8 n. 2, (2.1)–(2.16), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): positive sphere curvature, Dirac counts, both vector weights, $192/16=12$ Euclidean shift, closed continuation. Expanding (2.15) requires $3b'/b$, not the printed inverse ratio in (2.14) (their radius). Use $d(a^4\rho)/dt=-a^4H(-\rho+3P)$ directly. A de Sitter open patch has $X>0$ and cannot turn.
* [6, v3 pp. 2,4,7, (1)–(2), following discussion, (7),(23)](https://arxiv.org/pdf/1301.5002v3#page=7): type D removed, flat stress zero, covariant metric variation, bracket twice raised third tensor. [7, v2 pp. 3–4 (1.1), p. 10 after (3.24), pp. 18–19 (5.9),(5.11),(5.13), pp. 36–37 (C.31)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=37): unitary, parity preserving, unique stress, $1/3\le a_4/c_4\le31/18$, and $c_4=\pi^4 C_T/40>0$, not merely a ratio. Higher-spin currents require the separate free-structure argument with finite central charge and clustering, not the same analytic step or literal species counts.
* [8, v2 pp. 2–3 Condition 1 and qualifications](https://arxiv.org/pdf/0705.3193v2#page=2) concerns self-consistent matter plus induced quantum stress, well below Planck curvature, and specifically warns of large fields and singular coupling. [9, v4 p. 1 Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1) applies only after §2's separate checks. [16, v2 pp. 2–3 (6)–(9), text after (9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=3) assumes positive metric derivative, opposite flat scalar sign and no extra Euler term; the focusing test includes a Hessian condition.
* [15, scan p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11): perturbative selection excludes non-Taylor branches, not forced solely by quantum origin. [10, v1 pp. 7,12–16,18 (2.3)–(2.5), (3.1)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7): positive printed inverse-variation prefactor conflicts with [5]'s minus but expanded first agrees; opposite third on left, $\hbar\alpha_3=-\beta$. Division by speed acknowledged after (3.8). Radiation (3.12) gives a negative first-order term on expansion, not the plus in (3.14). No claim about journal printing; not used in vacuum.
* [20, Pinamonti pp. 4,6–9,12,14, Def. 1.1 and causal-convexity note, (1)–(3), Lemmas 2.1–2.4, Prop. 3.2, Thm. 3.1](https://arxiv.org/pdf/0806.0803#page=6): solution weight one, test weight three, image propagator and wavefront condition, special Wick-power choice; not stress transport. [21, Fewster–Osterbrink pp. 3–5, (5)–(9), after (14)](https://arxiv.org/pdf/0708.2450#page=4): compact-test algebra and smooth normal-ordered difference, unit timelike norm positive, minus Einstein tensor in (7) in their convention. [22, Kontou–Meda v1 pp. 15–16 (67)–(69),(76)–(79)](https://arxiv.org/pdf/2612.37425v1#page=15), `9171a6f75159ffad363966d76dffb7d1c67135fc2ed3c9656264ae92d690a0aa`: only the general point-splitting and trace input is used; [pp. 19,22 (92),(119), p. 38 Prop. 5.1](https://arxiv.org/pdf/2612.37425v1#page=19) concern closed slices and their mode assignment. [23, Urban–Olum p. 7 (28)–(32)](https://arxiv.org/pdf/0910.5925#page=7): $\bar H=-H^{(3)},\bar I=H^{(1)}$, scalar $\beta_{\rm UO}=-1/(5760\pi^2)$ and $\gamma_{\rm UO}=-2\beta_{\rm UO}$. No integrated derivative discarded here.
* [24, García-Bellido et al. p. 4 (20)–(23)](https://arxiv.org/pdf/astro-ph/9608106#page=4) explicitly distinguishes homogeneous random supercurvature modes $0<k^2<1$ from normalizable modes. [25, Koshelev–Vernov p. 3 §4 (7)](https://arxiv.org/pdf/1202.1289#page=3) flat nonlocal cosh with radiation; [26, Barvinsky et al. p. 5 (3.1)–(3.5)](https://arxiv.org/pdf/0801.2063#page=5) quadratic equation with **positive** spatial curvature and shifted radiation. [27, DLMF 18.12.11](https://dlmf.nist.gov/18.12#E11) and [28, 14.30.9](https://dlmf.nist.gov/14.30#E9) give precisely the generating function and conjugate harmonic sum with factor $4\pi/(2l+1)$.
* **R13v6L1.** Add [29, Saharian et al., *Cosmological evolution with negative energy densities*, v3 pp. 3,5–9 (6),(15)–(16),(21)–(26), p. 9 negative-matter/positive-constant case](https://arxiv.org/pdf/2205.01619v3#page=9) before expanding any priority discussion. They already connect hyperbolic-vacuum radiation to nonsingular cosmology and examine curved models including the open minimum with de Sitter ends. Their (6) uses a barotropic source and constant, not $X-BX^2$, the fourth-order law, or the new covariance calibration. Do not present negative-fluid bounces or this motivation as new.
* [30, Simon 1992 pp. 1954–55 (3)–(10), 1958 (33)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2): compare (9) as a **scalar equation** only. For unit static cylinder the printed first and second time entries are $-18,-6$; weighting the latter by a third does not reproduce (9)'s equal weights after division of the constraint by three. The single last contraction leaves an extra Ricci square in the trace; on conformally flat metrics the excess over one third of the first is $-H^{(3)}+gR^2/12$, divergence $d(R^2/12)$. In (39) the mixed lapse denominator looks cubic, whereas expansion of $na[n^{-1}\partial_t(\dot a/n)]^2$ requires fourth power. The difference includes $(n-1)\dot n$, invisible to first variation at unit lapse. No off-gauge transfer. [31, Simon 1991 p. 3313 (18)–(24)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6) is first-order flat linearization; [32, Starobinsky 1981 pp. 438–439 (1)–(4)](http://jetpletters.ru/ps/1520/article_23236.pdf) uses $+---$, photon weights $62,-18$, perturbations and nonlocal polarization. Neither resolves the earlier open nonlinear problem.
* **Unchecked**: APS journal PDFs for [4,12,17], journal [10] and Anderson erratum returned 403, full-text service 401. Brown–Cassidy PDF unavailable (403). [11] DOI gave redirect HTML, ScienceDirect and alternate listing 403; [13] DOI 403. Obtain readable originals before claims about signs, normalization, state constants, branch selection, global endpoints or priority. Neither an erratum nor another paper replaces them.

**Formal record.** All nine [public files at `ac594619384a5e967345031d24b2ecf6b5ba4809`](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) returned 200 and matched both checkouts. I compared [checksums](../proofs/anec-m2gh-u3-all/SHA256SUMS) with the seven-input [receipt map](../proofs/anec-m2gh-u3-all/receipts.json) `436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe`. Only read-only status of `anec-m2gh-u3-all`; no proof job. Lock intact. Hashing the returned specification after removing line prefixes and restoring LF, and the stored lemma code, gave:

* [Challenge.lean](../proofs/anec-m2gh-u3-all/Challenge.lean) `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`. Lines 18–64 signed coordinate contractions (comments not state or variational theorems); 103–134 all-real affine components, nonzero null tangent, no AC future timelike competitor and total contraction; 158–191 Lorentz congruence, timelike time covector, smooth symmetric conservation, all components, explicit integrability; 199–237 and 245–271 smooth positive factor on the domain, not surjectivity, conserved residual with null/causal tests, both endpoint implications on locally AC curves with positive time speed a.e., weak law plus **some** nonnegative constant. The specification is not proof.
* [src/Main.lean](../proofs/anec-m2gh-u3-all/src/Main.lean) `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`. First 272 lines match. Lines 746–747,852–856,925–929,951–955,1232–1238 give metric, signs and weak bridge; 1938–1973,2035–2044 the tuned IVP and conditional bounds; 2744–2748,2863–2872 global solution and smooth bounds; 1805–1815,2961–2977,3060–3104 supply the line, integrability, strict negativity and $3r/\sigma^2$, using the sufficient weaker floor $\sigma e^{-c_*}$. Challenge 279–282 matches Main 3162–3183: `MasterConjecture.m2gh_open_neg_all` exports the three strict-quadrant chart negations by inclusion. Not exported: (4)'s equality, parity, Taylor jets, all-geodesic completeness, inextendibility, asymptotics, independent $d$, optimizers, trace classification, tables, states or journal claims.

[Toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) `leanprover/lean4:v4.35.0`, [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) both implicit options disabled, [Statements](../proofs/anec-m2gh-u3-all/src/Statements.lean) imports Mathlib. [Manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) `01d5da5b76a31779402ec9dcd5a9d6fec872fcf909c4fefee1985091c6c1aa84`: input tag `v4.35.0`, resolved Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake and export HEAD. Other resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) `93672605fa639bb55004279274bf0f0a3d15b2ae2d00cf5d3e61443405640e8a`: only that root, nanoda enabled, permits `propext`, `Classical.choice`, `Quot.sound`.

2026-12-12 UTC: creation 04:21:22 → proved submission 181 at 04:22:32 with zero recorded errors/sorries → accepted plain 141/exit 0 at 04:24:15 → accepted paranoid 142/exit 0 at 04:31:15. Both bind both hashes and report nanoda and Lean default, 142 adds leanchecker-paranoid, lean4lean, con-leche and con-ron. Public Main history starts at backfill 09:11:40, not proof development. Preserve the [manifest warning](../proofs.md#L46-L55). Unsigned extracts and matched build sidecar do not authenticate historical dependencies. The original cache, raw verification logs and ordered pre-export edits are internal-only or missing, not replayable from the export. No independent clean replay here.

## 8. Individual dispositions for this digest

Requests: [002](../../logs/002-six-draft-review.md) `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`, [003](../../logs/003-review-requests.md) `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`, [011 lines 70,73,80](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L70-L80), [012 line 71](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L71), [029 line 8](../../logs/029-draft-and-request-reconciliation.md#L8), earlier reports and [v5 closeout](../../logs/20261229T110003Z.md#bounce-review). “Met” refers only to this companion, not to siblings or submission clearance.

| Request | Disposition |
|---|---|
| R13a | Met §5: isotropy and comoving flow; Bianchi independently sufficient. |
| R13b | Met §§4,7: parity and Taylor analytical. |
| R13b.1 | Met §§2,5,7: integral identity not an exported conjunct. |
| R13c | Met ref. 1: published theorem, normalization and text checked. |
| R13d / R1 | Inputs, statement comparison and bindings met. **Partial**: historical gaps, warning and clean replay above. |
| R13e | Optional extension met analytically §6.1, not retargeted Lean. |
| R13M1 / A04-M1 | Met §6.3 for prescribed and tuned data and arbitrary turns. |
| R13P1 / A04-P1 | Met §§6.2,6.4: fixed-constant obstruction and direct reduction. |
| R13P2 / A04-P2 | Met §6.3: attained minima, lower estimates, upper turn values and finite samples distinguished. |
| R13v3M1 / A15.2 | Met abstract and §6.1: lower growth versus actual equivalent. |
| R13v3M2 / A15.3 | Met: displaced neighborhood and three-turn test. |
| R13v3M3 / R13v3P4 / A04-P4 | Met: Wick sign and full/half-action factors. |
| R13v3M4 / A15.4 | Met: undivided scalar-zero and separate mixed tests. |
| R13v3P3 / A04-P3 | Met: tensor parameters versus action signs and qualified Euler obstruction. |
| R13v3P5 / A04-P5 / R23v3E4, E15 / R23v4E8 | Earlier transfer met on actual R23 v5; see below. Update links on any next transfer. |
| A15.1, .5, .6, .6a | Supported: local optimum, all-turn unit exclusion, changed constant and nearby determinant persistence. |
| R13v4M1, M1a | Met: use expanded tensors and direct variation. |
| R13v4M1b | Met: conservation direct, not [14] (2.14). |
| R13v4M2 | Met: Hessian tuple, propagator and turn factor disambiguated. |
| R13v4L1 | Met: actual MM branch and asymptotic convention. |
| R13v4P6 / A04-P6 | Met: positive two-point normalization, not ratio alone. |
| R13v4P7 / A04-P7 | Met: all-ratio proof supersedes sufficient threshold; costs and optimization domains explicit. |
| R13v4E1 / A15.7 | Replaced by stronger §6.5 transverse entry proof. |
| R13v4E2 / A15.8, .8a | Met (21), every positive constant; no zero-limit global argument needed. |
| R13v4E3 / A15.9 | Correctly restricted; classification now supplies identification. |
| R13v4E4 / A15.10 | Met: varying intervals and exceptional necessity/sufficiency. |
| R13v4E5 / A15.10a | Met: full continuation and trace versus density. |
| R13v4E6 / A15.10b–d | Met: matched constant, radiation, alternative scales and split signs. |
| R13v5M1 / A15.11, .11a–e | Met: zero initial asymmetry, off-shell identity, tighter forcing, central derivative, nonintersection instead of wrong sign transfer. |
| R13v5M2 | Met: zeros on flanks of full cosh, not center. |
| R13v5L1 / A15.13a | Scan caveat met; **open** authoritative resolution of spinor prefactor. |
| R13v5P1 / A15.13, .13c–d | Comparison met: real versus complex, extra constant, mixture threshold and finite term. Not actual state transport. |
| R13v5P2 / A15.14, .14a–b | Met: Planck ratios, tail lower tests and exact derivative suprema. |
| R13v5P3 / R13v5E1 / A15.12, .12a–b, .13b | Met: local integral, common floor and strict cost exclusion only for two prescriptions and their mixtures. |
| R13v5P4 | Met §6.2: [7]'s higher-spin qualification retained. |
| R13v5E2 / E2a | Correctly outside v6. Fixed-radius and fixed-load comparisons supported separately in §6 above, not promoted. |
| S04a (.1,.4,.5) | Met: quantitative abstract, signs, ODE, full domain and [9] credit. |
| S04b (.2) | Met: chosen versus independently prescribed constant. |
| S04c (.3) | Met: homogeneous constrained persistence only. |
| S04d (.6), 029 | Heading standardized and old raw header bar repaired. R13 items above. |
| R2 / S10b (.6) | Met locally: both vector schemes, units, actual witness scales and open application boundary. |
| R3 / S10.1 | Joint tests fail here. A06d outside this law lacks residual NEC. No A02 or general slow-regime result. |
| R4; R6 | A02 proper-subset/map and A01 sphere not applicable. Hyperbolic domain and extension checked independently. |
| R5 | Met: residual, model, individual terms, total and unknown state differentiated. |
| R7 / S10a (.2) | Keep one flat-first hypothesis map. Detailed ODE comparison warrants an archived companion, not another classification. These witnesses refute unrestricted and Cauchy chart implications for all three laws, not positive-floor or joint-cut versions. |
| R9 / S10c (.3,.10) | Met: mathematical cosmology, not propulsion, state theorem or reproducibility claim; keep P05 separate. |
| S10d (.7); S10e (.8) | Met locally: distinct cuts, coefficient and completeness notions, notation crosswalk and numbered references. |
| S11a / S11a.1 / S10.9 | **Open**: originals and authoritative erratum check in §7. No priority verdict. |
| S11b | Met for the actual Simon, Jordan and closed-slice comparisons. |
| S11b.1 | Preprint radiation sign caveat retained, journal unchecked. |
| S11b.2 | Reduced equation distinguished from nonlinear evolution. |
| S11b.2a, .2b, .2c | Second-tensor factor, trace and divergence discrepancies excluded from dictionary; not resolved in source editions. |
| S11b.2d, .2e | No inference from mixed lapse power to finite-clock covariance; not used. |
| S11b.3, .4 | Flat linearization and closed-state integration constants not applied to open dynamics. |
| S12a / S10.5 | This independent physical assessment only. Require separate same-digest correctness report; no earlier verdict transfers. |
| S12b / S10.4 | Reproducible reduction and observed chronology supplied. Historical limits and replay remain. |
| R8 / S12c | **HOLD** for independent human specialist in quantum field theory on curved spacetime on the actual candidate, especially absolute state calibration, admissible representation, finite gravity term, noise and validity of the approximation. No automated sign-off. |

**R13v6P4, transfer guard.** [R23 v5](frw-anec-classification.md#L732-L781), `eef5da26470dff11a2ff7c7c174384e8dbd83c6467d71a647f16b99a24680a37`, distinguishes the tuned analytical witness, limits, sampling windows and displaced data; [lines 926–930](frw-anec-classification.md#L926-L930) distinguish archived v2 from comparison v5. Lines 775–781 correctly reflect *that* v5 and treat A15.11–13 separately. Their moving A04 line links and “companion treats ... $r_{\rm op}\ge200$” are now stale as guides to v6. Pin v5 or update to v6 on the next transfer, including (21). Do not transfer A15.15–18 as manuscript results or change an NEC cell. New guards P1–3 and L1 above concern physical extrapolation and credit, not defects in the v6 existence theorem.

## 9. Independent runnable calculation

Command: `python3 -I -` with the following block on stdin, assertions enabled. I ran my own code in an isolated CPython 3.12.3 process from eval, standard library only. No supplied program or proof was run. At $\sigma=1$ the coordinate connection and derivatives are evaluated at $e^{2x}=2$ by homogeneity, $u=U$, $j$ free. The metric factors cancel; separate polynomial degrees at most $(4,2,1,1,2,1)$ in $(h,p,q,j,U,r)$ make the tensor interpolation exact. In the state check set $a=b_0=1$ at the event, use conformal $H,H_1$ and $v=e^{(\eta-\eta_0)/2}$. Rational state and split samples cross-check the derivations, not a proof of positivity or the continuum. Code variables are local to each calculation.

The numerical trace system evolves $(h,U,A,A')$, not the manuscript's RK4 variables. Columns: $r$, steps per unit, sampled $\max|E|,D_1,D_2,\min f$, its time, $\min F_c$, maximum constraint drift. Windows $[0,10],[0,2]$ respectively. The conformal runs check strict entry at the first sample beyond $Z=1/b$; the auxiliary quadrature uses midpoint cells and bisection. Last rows are right edges of sign-change cells at $Z(0)=10^{-10}$. None is an error enclosure or certification of unobserved times.

```python
from fractions import Fraction as Q
from itertools import product
from math import sqrt, pi, sin, cos
# Christoffels for the metric at exp(2x)=2; keep their derivatives.
ix=range(4)
def curvature(h,p,u):
    g=(-Q(1),1/u,2/u,2/u)
    # connection as (value, time derivative, x derivative)
    c={}
    for i in range(1,4):
        c[0,i,i]=(g[i]*h,g[i]*(p+2*h*h),2*g[i]*h*(i>1))
        c[i,0,i]=c[i,i,0]=(h,p,0)
        if i>1:
            c[1,i,i]=(-2,0,-4); c[i,1,i]=c[i,i,1]=(1,0,0)
    def G(i,j,k,d=-1):return c.get((i,j,k),(0,0,0))[1+d] if d<2 else 0
    def R(i,j,k,l):return G(i,j,l,k)-G(i,j,k,l)+sum(
        G(i,m,k)*G(m,j,l)-G(i,m,l)*G(m,j,k) for m in ix)
    for i,j in product(ix,repeat=2):
        if i!=j:assert sum(R(k,i,k,j) for k in ix)==0
    return [sum(R(k,i,k,i) for k in ix)/g[i] for i in ix]
count=0
for h,p,u in product(range(-2,3),(-2,0,1),map(Q,(1,2,4))):
    x=curvature(h,p,u); R=sum(x); rr=sum(t*t for t in x)
    D=h*h-u; E=p+u; A=2*D+E
    assert x==[3*(D+E)]+[3*D+E]*3 and R==6*A
    for q,j,r in product((-2,1),(0,2),(Q(1,20),Q(3))):
        v=4*h*p+q+2*h*u; a=4*p*p+4*h*q+j+2*u*(p-2*h*h)
        K=[-6*a]+[-6*h*v]*3; L=D+r*D**2+2*h*v-A*E
        F=-(1+2*r*D)*E-3*h*q-6*p*p+2*u*(h*h+u-p)
        for i,t in enumerate(x):
            H1=2*K[i]-2*sum(K)+R*R/2-2*R*t
            H3=t*t-2*R*t/3-rr/2+R*R/4
            assert t-R/2-H1/6-r*H3==-3*L-2*(i>0)*(j-F)
        assert 2*h*E*(1+2*r*D)+2*p*v+2*h*a-v*E-A*(q-2*h*u)==2*h*(j-F)
        w3=j+7*h*q+4*p*p+18*h*h*p+6*h**4
        assert w3+2*h*h-(2*(r-1)*u-1+2*(3-r)*h*h)*(h*h+p)==2*L+u+h*h+j-F
        count+=1
print('free jets',count)
# State increment: independent diagonal improvement, both density and pressure.
for H,H1,v in product((Q(-2),Q(3)),(Q(-1),Q(2)),(Q(1),Q(2),Q(4))):
    x=(v*v-1)/(v*v+1)
    assert (2*x*x-1)/4-(1+x*x)/2==Q(-3,4)
    for e in (1,-1):
        u=(v+e/v)/2; du=(v-e/v)/4; grad=3*u*u/4
        # phi=u/a, evaluate at a=1 with arbitrary conformal H and H'
        dv=du-H*u; ddv=u/4-2*H*du+(H*H-H1)*u
        g1=2*u*dv; g2=2*dv*dv+2*u*ddv
        rho=(dv*dv+grad)/2+((H*H-1)*u*u+H*g1)/2
        P=dv*dv/2-grad/6+((1-2*H1-H*H)*u*u-g2-H*g1)/6
        assert 3*P==rho==-Q(e,8)
print('cosh, sinh, mixing variance / mean^2',-Q(1,8),Q(1,8),64*2*(Q(1,16)+3*Q(1,24)**2))
n=0
for r in map(lambda i:Q(i,30),range(1,30)):
    k=1/(2*(1-r)); K=1+r; U=k*(3-r)/K; N=k+U
    for t in [Q(i,40) for i in range(1,81)]+[4/(5+r)]:
        b=t*(1-r); a=b+r-1
        floor=min(1+2*a/K,1+2*a/K+2*b*U,1-4*a*k,1-(4*a+2*b)*k)
        assert floor==min((3*r-1+2*b)/K,3*(1-t))
        assert (floor==3*K/(5+r))==(t==4/(5+r))
        C=-48*(b-r*a)/(3-r)**2; W=-C*U/3
        assert W==8*(b+r)/(K*(3-r)) and 1+2*a/K-W<0
        for E in [N,N/3,N/7]:
            D=k-E; J=2*k*E-r*E*E; rad=C*(U*E/N)**2
            assert D+r*D*D+J==k+r*k*k
            assert D-a*J-b*D*D==k-b*k*k+rad/3
            assert 3*b*(J+D*D)+rad==3*b*k*k-3*r*(1-r)*E*E
            assert 4*b*E*(k-r*E-D)+4*rad/3==-4*r*(1-r)*E*E
        model=1+2*C*(U/N)**2*(3*N/4)/3
        field=model+(1-model)-2*(b-a)*(k-r*3*N/4)
        assert model==(1-2*r-3*b)/K and field==3*r/K
        assert (model>0 and floor>0)==(max(0,(1-3*r)/2)<b<(1-2*r)/3)
        if floor>0 and model>0:assert -C/b>Q(480,49)
        if r==Q(1,3) and b==Q(1,12): print('floor, local, field, cost, W',floor,model,field,-C/b,W)
        n+=1
print('splits',n)
# Trace evolution, Y jets evaluated by differentiation without enforcing the density.
def step(y,ds,rhs):
    add=lambda v,c:tuple(a+c*ds*b for a,b in zip(y,v))
    a=rhs(*y); b=rhs(*add(a,.5)); c=rhs(*add(b,.5)); d=rhs(*add(c,1))
    return add([i+2*j+2*k+l for i,j,k,l in zip(a,b,c,d)],1/6)
for r,end in ((1,10),(100,2)):
    def tr(h,u,A,v):
        D=h*h-u;return A-D-h*h,-2*h*u,v,2*r-A-2*r*D*(A-D)-3*h*v
    for n in (2000,4000):
        y=(0.,1.,-1.,0.); m0=m1=m2=err=0; f0=g0=1
        for i in range(end*n+1):
            h,u,A,v=y; D=h*h-u; E=A-2*D; V=v-4*h*E
            a=tr(*y)[3]-4*((E-u)*E+h*V)
            m0=max(m0,abs(E));m1=max(m1,abs(V));m2=max(m2,abs(a))
            if 1+2*A<f0:f0=1+2*A; t0=i/n
            g0=min(g0,1+2*A+2*r*D);err=max(err,abs(D+r*D*D+2*h*v-A*E-r))
            y=step(y,1/n,tr)
        print(r,n,'%.6f %.6f %.6f %.6f %.4f %.6f %.2g'%(m0,sqrt(r)*m1/m0,r*m2/m0,f0,t0,g0,err))
# Independent conformal entry integration (z,w,w_eta,I).
hits=0;worst=0
for r,d in product((1e-5,1/12,1,2,3,200,1e4),(1e-6,1.,1e4)):
    K=1+r; b=(1+sqrt(1+4*K*d))/(2*K); p=sqrt((d+1/(4*K))/r)
    data=[(p,p+1/(2*K))]
    if r==2:
        u=2*(1+sqrt(1+11*d))/11; data.append((u/2,u))
    def flow(z,w,v,I):return z*w,v,(2*r-2-z*z+2*(3-r)*w*w/3)*w+I,2*d*z**4+(1+w*w)*z*z
    for p,u in data:
        y=(1/sqrt(u),0.,p/u,0.)
        for i in range(25000):
            y=step(y,1/(1000*sqrt(K)),flow); z,w,v,I=y; assert w>0
            err=(w*w-1)*z*z+(r-3)*w**4+2*(1-r)*w*w+K+2*w*flow(*y)[2]-v*v-d*z**4
            worst=max(worst,abs(err)/K)
            if z*z>1/b: hits+=1; break
        else:raise AssertionError('no entry')
print('entry samples, worst scaled drift',hits,'%.3g'%worst)
# A06d: z=cos(theta); rationalize h/(1-z^2) and (1/w-1).
def integral(p,l,n=2400):
    k=p+p*p+l; s=0.; dt=pi/(2*n)
    for i in range(n):
        z=cos(dt*(i+.5));w=sqrt(1-4*l+4*k*z**4)
        g=2*(l*(1+z*z)+p*z*z)/(1+2*p*z*z+w)
        s+=z**4*4*(l-k*z**4)/(sqrt(g)*w*(1+w))
    return s*dt
print('small branch','%.10f %.10f'%(integral(1e-5,0),integral(1e-5,4e-5)))
for c in (17,100):
    lo=1/(c-1);hi=1/(2*(sqrt(c)-1))
    for _ in range(36):
        p=(lo+hi)/2;l=(c-1)*p*p-p
        if integral(p,l)<0:lo=p
        else:hi=p
    print(c,'%.8f %.8f'%(p,l))
for r in (4,10):
    d=1;z=1e-5;y=(z,0.,sqrt(1+r-z*z-z**4),0.);times=[]
    for i in range(60000):
        old=y[1];y=step(y,.00025,flow)
        if old*y[1]<0:times.append((i+1)/4000)
        if len(times)==6:break
    print('crossing samples',r,times)
```

Observed output (exit 0):

```text
free jets 360
cosh, sinh, mixing variance / mean^2 -1/8 1/8 26/3
floor, local, field, cost, W 1/8 1/16 3/4 45/2 15/16
splits 2349
1 2000 1.736528 1.132347 3.486693 -1.000000 0.0000 -3.000000 8.4e-14
1 4000 1.736528 1.132347 3.486693 -1.000000 0.0000 -3.000000 1.6e-14
100 2000 16.158651 215.725213 44322.987111 -15.190282 0.4485 -201.000000 1.4e-07
100 4000 16.158651 215.728470 44322.987115 -15.190282 0.4485 -201.000000 8.7e-09
entry samples, worst scaled drift 24 2.62e-13
small branch -0.0028912086 0.0005759831
17 0.15962143 0.24804259
100 0.03322161 0.07604226
crossing samples 4 [2.3535, 4.707, 7.0605, 9.414, 11.7675, 14.121]
crossing samples 10 [1.22675, 2.4535, 3.68025, 4.907, 6.13375, 7.3605]
```
