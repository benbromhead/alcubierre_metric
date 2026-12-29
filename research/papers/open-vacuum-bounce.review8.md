# A04 · Independent correctness review of the open vacuum bounce, v5

<!-- review: correctness 5cce8daa84b40cfee5511d3669b72a677986a9d9f7bd851879cd703fd9a0b61f -->

## Abstract and verdict

**Retain the mathematical companion; HOLD external submission.** I find no fatal mathematical defect in the unreduced open tensor law for $\alpha,\beta<0$. Tuning $\Lambda|\alpha|=3r$ costs $|\alpha R_b|=6$, $|\alpha\ddot R_b/R_b|=1+2r$ and central coefficients $-1,-1-2r$. No turn at $r,d>0$ passes the joint unit test. The fourth-order continuation, three-turn countertest, $r\ge200$ sharp turn, unattained $12/11$ infimum, exceptional $0<r<1$ trace classification and signed radiation cost survive independent attack. **Separately**, I support the journal's all-ratio optimizer and its coupling/average tests. The optimizer never belongs to the exceptional family. The latter's positive-Euler alternative needs negative radiation even when both coefficients have a positive floor. There is no quantum-state or perturbative example here. The chart receipts do not certify the analytical extensions. Clean replay, unavailable historical comparisons and human specialist review remain open. This is agent review, not peer review.

## 1. Evidence lock and notation

[Manuscript](open-vacuum-bounce.md): 68,717 bytes, 728 lines, SHA-256 `5cce8daa84b40cfee5511d3669b72a677986a9d9f7bd851879cd703fd9a0b61f`. The original checkout instead contains **v4**. I checked the public path histories and fetched the four earlier drafts and seven reports at their recorded revisions; the reports match both copies. SHA-256 in order:

- `09bb91e` v1 `1e4a20e6f53ef1f902da5275b3144ae36ef29e8f0a5f4e437727c2c690f913d8`.
  - `09bb91e` [report 1](open-vacuum-bounce.review.md) `6c0f8804cedf5267663331471f28e3cb2bf9b0001c28f6d77ee94500e4f49bc0`.
  - `73387c7` [report 2](open-vacuum-bounce.review2.md) `f341cee9da64a818c27567c47545360ddc7f5723935239605418e1c779c1abd0`.
  - `73387c7` [report 3](open-vacuum-bounce.review3.md) `0292149c277638521db21f66899a4998c1a377274c8ebd67e323cb9bee6a2af9`.
- `8c403a4` nine-file proof backfill at 09:11:40 UTC on Dec 12, not proof-edit order.
- `fdf8f32` v2 `2961811dc472d5985c9c7f9f94b2e80f0f11606fde88226c03e5fe549e51c66d` (no report among 1–7).
- `eebfdfa` v3 `6b332b04241da63c7152398fed076ef56bcf11ca26a8478c66e0e29fdbc85125`.
  - `eebfdfa` [report 4](open-vacuum-bounce.review4.md) `358b51159ce5f3e6714a51125cf7b77bf55c2bad9a0d0c1c10e47abc1e7bf556`.
  - `eebfdfa` [report 5](open-vacuum-bounce.review5.md) `a4d6e9dd2cff96188f2383a7fea999f9dff9227d048e05bb8f71f496f59f9531`.
- `f278be8` v4 `271442bb4c894edaa16460421fe5723609585413359c4b5594bc8b872f2c989b`.
  - `f278be8` [report 6](open-vacuum-bounce.review6.md) `8b5ba57a4a542b2886b69f9e55be4a0c3d5cfbc5a19e8adf643cf4411b23826c`.
  - `f278be8` [report 7](open-vacuum-bounce.review7.md) `4a1d3f187780ea96c8c266f41d7bf3890fc66569c8495709c5e8279ad43eb900`.

Report 1's favorable mathematical recommendation does not override the later holds. I read the two v4 reports including their different calculations and checked the [v4 closeout, lines 211–266](../../logs/20261228T200002Z.md#L211-L266), LF-inclusive `d99c1fc4a54e459c14382290d38052670b4d2714364a1453eb7f34f20b3a6c4d`. Equations and numbered references follow v5.

| Symbol | Meaning here |
|:--|:--|
| $G,T^Q,S_{\rm cl}$ | Total Einstein source, local model, residual $G-T^Q$; $\rho,P$ are isotropic density and pressure |
| $\ell_P,\sigma,r,d,K,m_r,\mathcal M$ | $\sqrt{G_N},\sqrt{-\alpha},\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r),m_r\sigma^2$ |
| $s,\ell,h,p,q,j$ | $t/\sigma,\log(a/\sigma),\ell',h',p',q'$; prime denotes $d/ds$, dot $d/dt$ |
| $H,X,Y$ | $\dot a/a,H^2-a^{-2},\dot H+a^{-2}$ |
| $U,D,E,A,b$ | $\sigma^2(a^{-2},X,Y,R/6)$ for the first four; $b=U_b$ solves $Kb^2-b=d$ on the positive branch |
| $L,F,V,C$ | Scaled residual density divided by three, ODE right side, auxiliary function and square bound in (6)–(10) |
| $f,F_c,z_T,B_T$ | $1+2A$, null coefficient $F_{\rm eff}=f+2rD$, $p-U$ at a turn, mixed test of §6.3 |
| $\eta,\lambda,k,I$ | Conformal time, affine parameter $d\lambda=a\,dt$, line tangent, affine contraction integral |
| $\mathcal W,\mathcal J,\kappa,U_c,N_c,Z_c$ | $D(A-D),2hA'-AE$, exceptional squared rate, central $U$, $\kappa+U_c$, $\operatorname{sech}^2(\sqrt\kappa s)$ |
| $\bar\alpha,\bar\beta,\bar d,\omega,t_B,m$ | Alternative coefficients in original units (23), $\widetilde\alpha/\widetilde\beta$, $\bar\beta/(1-r)$, common alternative floor |
| $a_0,z,w,y,N,B,Z$ | Journal bridge: $1/(2K),e^\ell,z',p_0/U_0,\tfrac12\log(U_0/b),A+a_0,z^2$; $p_0,U_0$ are optimizing data |

## 2. Reconstructing the dynamics and trying to lose the ends

**Reduction (§3).** At a point rescale the three spatial coordinates by constants so the metric there is Minkowskian. At $\sigma=1$ the spatial diagonal entries have first derivatives $2h$ in time and, only on the two transverse entries, $2/a$ along the normalized first axis. Differentiating the inverse metric as well gives the curvature computation in §9. It yields $R_{0i0i}=-(D+E)$, $R_{ijij}=D$ for distinct spatial indices, and no other independent entries. Mixed Ricci eigenvalues are $3(D+E),3D+E$ (latter triple), mixed scalar Hessian entries $-R'',-hR'$ (latter triple). The covariant temporal Ricci product has a minus sign. I find

$$
(\rho_1,\rho_1+P_1)=(-6hR'+3RE,2(R''-hR')+4RE),\qquad
(\rho_3,\rho_3+P_3)=(-3D^2,4DE).
$$

Restoring dimensions gives $\sigma^2(\rho_{\rm cl},\rho_{\rm cl}+P_{\rm cl})=(3L,-2(j-F))$. The manuscript's 540-point grid suffices by separate degrees. Differentiation using $D'=2hE$ gives $L'=2h(j-F)$ off shell. The static data $h=p=q=0,U=1$ maintained forever solve $L=r$ but miss $j=1+2r$; (8) is essential. No step at a turn divides by $h,f$ or $F_c$. Spatial conservation uses isotropy, spatially constant pressure and zero comoving acceleration, not homogeneity alone. Bianchi plus metric compatibility suffices after imposing the equations.

**Continuation (§§4, 6.1).** The quartic jet has $j=2d+b>0$. Reversal negates only $h,q$; uniqueness gives even $a$ and relative quartic coefficient $(2d+b)/24$. The constraint puts $b=1$ exactly at $d=r$. After strict outward entry $h>0$, $U\le U_e<b$, the part of $hV$ left after subtracting $p^2+h^2+rh^4/3$ is $(b-U)(d/b+KU)\ge (b-U_e)d/b=:m_e>0$. This excludes a zero even if $p=0$. Differentiating $V$ gives $4KU^2+2(r-1)Up-2U-6p^2$; completing the square gives (10). Linear upper growth $V'\le Cb^2$ bounds $h^3,p^2$ on bounded intervals and the defining equation for $V$ bounds $q$; integrate $h$ from the actual initial $\ell$. In the tuned clamp proof, $V$ and the cubic in $2q$ together cost at most $5CT$ on the target interval, independent of first exit. The Lipschitz truncation commutes with reversal; overlap uniqueness suffices to remove it.

Before assuming decay, $1/V\le h/m_e$ gives $(\log V)'\le-CbU'/(2m_e)$. The uniform upper bound and $hV\ge m_e$ force exponential decay of $U$. Now (10) and $V\ge0$ give square integrability of $(r-1)U-6p$ and hence of $p$. Bounded $q$ excludes persistent narrow spikes in $p$; bounded $F$ excludes fixed-height excursions of $q$ since each would change $p\to0$ by a fixed amount. Then $h^2+rh^4\to d$, with one positive limiting rate $h_*$. Solving for $q$ only on this late tail gives the second row $(-(1+2rh_*^2),-3h_*,[1+2(r-1)h_*^2]/(2h_*))$. The quadratic factor has strictly stable roots and the third root is $-2h_*$. A smaller decay exponent absorbs a repeated-root polynomial; the stated $\nu/K_*$ smallness leaves an integrable exponential after Grönwall. Thus $\ell-h_*|s|$ has finite limits and the radius prefactors are finite and positive. Rate convergence alone would not prove this. No uniformity as $d\downarrow0$ follows.

**Countertest to openness.** $L_U=2Kb-1>0$ makes the local constraint regular. Fix a compact central interval retaining $j>0$ and both strict outward tests. At $h=q=0$, $p=+\epsilon$, $KU^2-U=d+\epsilon^2$, increasing $q$ gives $p\ge\epsilon$ there. Shrinking about this displaced datum allows $h,q$ to vary while keeping $p>\epsilon/2$ and opposite endpoint signs. Exactly one simple crossing follows. Taking $p=-\epsilon$ instead reverses the central signs, forcing two additional crossings. Four would give a zero of $h'''$ by Rolle. The outer slopes are positive because $p$ decreases then increases, with any zero away from the center giving a strict extremum of $h$. No turns on the controlled tails. This defeats openness **at** the quartic point, not §6.1.

**Domain and affine integral (§5).** The height $e^{-x}$ covers the full upper half-space. Filling out the bounded conformal-time image in a Minkowski wedge would be conformal, not isometric. At finite time limits, the radial speed bound makes $x$ Cauchy and bounds $e^{-x}$, hence both transverse coordinates converge. This checks the chart predicate. Independently, hyperbolic distance at most elapsed conformal time characterizes causal reach by minimizing arcs; diamonds are closed in compact time strips times compact balls, and time is temporal. There is no spherical cut, truncated lens or quotient. On the chosen line $k=(1/a,1/a^2,0,0)$ the accelerations $-H/a^2,-2H/a^3$ cancel the connection terms. The positive floor ensures two infinite affine ends. On any AC future timelike competitor $\eta-x$ increases strictly, even with a transverse detour, whereas it is constant on the line.

Here $G_{kk}=T^Q_{kk}=-2Y/a^2$ and the cosmological residual contracts to zero. I recover the absolute bound $4(C_P+1)e^c/(c\sigma^2)$ from (13). Integrating $d(H/a)/dt=(\dot H-H^2)/a$ leaves separately zero endpoints and strictly negative (4), not a principal value. For an arbitrary affine geodesic with spatial projection $Z_g$ and tangent $v_g$, spatial parallel transport preserves $P_0=|a^2 dZ_g/d\lambda|_{\mathbb H^3}$. Then $(dt/d\lambda)^2=P_0^2/a^2-g(v_g,v_g)$ bounds time speed even through spacelike turns; spatial speed is bounded too. Finite affine length keeps the phase point in a compact tangent-bundle subset so the ODE continues. This proves all-geodesic completeness; **only then** use [9] with ordinary global hyperbolicity for same-dimensional Lorentzian $C^0$-inextendibility. The same tests apply to the full controlled extensions below with their own floors, not to arbitrary restrictions of them.

## 3. Sharpness, cost and the exceptional trace (§§6.2–6.7)

**All turns.** At $h=0$, $KU^2=U+p^2+d$ and
$$
 F_c=2p-\sqrt{1+4K(d+p^2)}=-rU-(z_T^2+d)/U.
$$
The first expression is strictly concave in $p$. Its maximum is $-\sqrt{4rd+r/K}$ at $rp_0^2=d+1/(4K)$, $p_0>0$, $U_0=p_0+1/(2K)$. $q$ is locally free. This is not a minimum over time. For any of the controlled solutions put $U_{\max}=\sup U$, $C_P\ge\sup|p|$. Lower bounds on $f,F_c$ are $1-2U_{\max}-2C_P,1-2KU_{\max}-2C_P$ respectively. The quartic upper bounds $1-2b,1-2Kb$ on the minima lie below the respective limiting values, so the minima are attained. Both signs reverse when tuned; no reversal of $f$ follows merely from $b\le1/2$. For the small perturbations a negative central $A$ persists, and for §6.5 both turn values lie below their end limits. The negative turn bound always excludes a positive null floor in the original law.

The frame curvature maximum at a turn is $\max(U,|p|)/\sigma^2$; the scalar jet in successive powers $\sigma^2,\sigma^3,\sigma^4$ is $6(z_T,q,-F_c E)$. Quartics have active scalar amplitude $6m_rb>3$, zero first derivative and relative second derivative $m_r(1+2d/b)>1$, length $\sigma/\sqrt{1+2d/b}$. For **any** turn passing scalar amplitude at one, $m_r|z_T|\le1/6$ and $m_rU>1/2$, hence $m_rE>5/6$ and $-F_c\ge rU=1+2z_T+(z_T^2+d)/U>2/3$. Thus $m_r|A''|>5/9>|A|$ even if $A=0$. This includes maxima and displaced minima. Separately, on orbits changing scalar sign, any global finite first-derivative cutoff in (19) would propagate a zero identically. At a zero the trace gives $A''+3hA'=2d+2rD^2>0$. None of this estimates the global $Y$ ratios just by replacing their denominator with the smaller central value. §9 reproduces the finite-window samples, not a supremum, enclosure or error estimate.

**A15.7, v5 lines 515–559** ([original, 1–38](../../logs/20261228T200002Z.md#L1-L38), `d93f300c7b269db19a914f506751a1a86d152672e1d4c0a0a7ae22bd277934df`). At equality $U_0>b$, so (14) alone fails to prove continuation. Dividing $F$ by $rb^2$ gives (20), in particular $+2\widehat h^2\widehat U/r^2$. On the proposed box the leading factor is at least $.845$; dropping terms of known sign gives lower and upper derivatives $1447/4000,20261711/2000000$. Both zero faces point inward. At $\theta\le3/4$ I obtain $\widehat q\le7.65$, $\widehat p\le3.87875$, $\widehat h<4\theta$ for $\theta>0$, $\widehat U\ge1-4.5/200>.97$ and $\widehat U(0)<1.01$. These preclude first exit. Integrating $\widehat h\ge\widehat p_0\theta$ gives $\log\widehat U(3/4)<-\widehat p_0/(16r)$; hence entry for $r\ge200$. Reflection uses $q(0)=0$. At this turn $f=r/K$, $F_c=-2rp_0$, $\dot R=0$. Even for **all** positive ratios the amplitude is $3m_r/K\ge3/2$ and the relative second derivative simplifies to $2m_r(1+4Kd+rp_0)>2$.

**A15.8, lines 561–591** ([original, 58–82](../../logs/20261228T200002Z.md#L58-L82), `135e046ebabeaaf23fdfd5db163f0a872814b8f87d88380ae14b970d95670c43`). Put $y_T=p/U$, $m_T=\max(3|y_T|,|y_T-2|)$. Since $U(K-y_T^2)>1$, dividing $\max(6|1-y_T|,rm_T)$ by $K-y_T^2$ strictly underestimates $B_T$. Outside $(-1,1)$ the quotient is at least three; inside, its reciprocal is at most $(1+y_T)/6+1/m_T$. The latter increases up to $1/2$ ($m_T=2-y_T$ even for negative $y_T$), then decreases, giving $11/12$. Both contributions saturate at $r=2,y_T=1/2$, but equality of $B_T$ would require $d=0$.

At $r=2$ substitution gives (21). For the compact $d=0$ bridge the right side is at most $20084/75625<.27$. This bounds $p\le2/11+.135s^2$ and $p+2/11<.44$. The lower estimate is then $9/121-(716193/1375000)s^2\ge-.53s^2$. The damping kernel is at most one for the positive upper and negative lower envelopes; $.16<2/11-.53(3/4)^4/12\le p<.26$ and $q$ stays bounded. No hit would imply $U(3/4)\le(4/11)e^{-.09}<1/3$. At the hit $U'<0$; extend slightly and perturb to small positive $d$ **before** invoking (14). Thus global single bounces approach $B_T=3U\downarrow12/11$. Here $f=1-U,F_c=1-5U$, active amplitude $6U\to24/11$, first derivative zero and relative second derivative $6(5U-1)\to54/11$. Neither sharpness result is an orbit-wide optimization.

**Trace tests.** From the two traces $-6\Box R,E_4/2$, $\sigma^4 E_4=24\mathcal W$, I obtain $A''+3hA'=2d-A-2r\mathcal W$. On the quartic solution the end fixes $\beta$ and the center fixes $\alpha$ at fixed $\Lambda$: the box tends to zero while Euler stays positive at the end; centrally Euler vanishes but the box does not. With free constant, the changes of $\sigma^2R,\sigma^4 E_4$ begin with $(3,-12b)(2d+b)s^2$ but both are positive late. A nonzero three-row determinant at finite times persists for nearby constrained data. For [A15.9–10a, lines 165–203](../../logs/20261228T200002Z.md#L165-L203) I also checked the new arguments in v5 lines 593–681:

- **A15.9.** At the two symmetric minima $D''=2pE$ and $A''=-F_cE$, so $\mathcal W''=E(2pE+UF_c)=E(4pU-U-2d)$. The bracket is $(4-2r)p_0^2+(2/K-1)p_0<0$ for $r\ge200$ and tends to $-12/121$ in A15.8. Opposite signs of changes near zero and common positive changes late again imply independence. **R13v5M1 (scope guard):** this test does not transfer unchanged to the new all-ratio optimizer: the bracket is strictly **positive** for $0<r\le1$. Instead use the classification and nonintersection below.
- **A15.10.** Near a minimum $E>0$, and a static segment would violate $j=2d+U$. Thus $D$ varies. Constant $A$ forces constant $\mathcal W$ and traps $D$ among at most two roots, impossible. Elimination of the box is invertible in the original trace since $\alpha\ne0$. Any distinct matching triple thus forces $\mathcal W=\kappa A+\kappa_0$. With $y_c=D-\kappa$, $k_c=\kappa^2+\kappa_0$, one obtains $y_c E=k_c-y_c^2$ and $(y_c^2-k_c)/U^2=M_c$ constant on the connected interval, without dividing by $y_c$. Zero $M_c$ again traps $D$. On an interval of variation avoiding $y_c=0$, $EA_D=-y_c+2k_c/y_c-k_c^2/y_c^3$. The coefficient of $U$ in the box combination is $4E[(EA_D)_D+A_D]=12k_c(y_c^2-k_c)^2/y_c^5$. If $k_c\ne0$ this is nonzero there and makes $U$ rational in $y_c$. An equality on an interval gives a rational identity upon squaring and clearing denominators. Even negative $k_c$ gives simple complex roots of $(y_c^2-k_c)/M_c$, impossible for a rational square. Thus $k_c=0$, $y_c$ never vanishes and $D+E=\kappa$ globally. At the minimum $\kappa=p\ge0$; zero would give the forbidden static solution by uniqueness of $h'=\kappa-h^2$.
- **A15.10a.** Integrating gives the centered tanh and $U=U_c Z_c$. Substitution gives $\mathcal J=2\kappa E+(U_c-3\kappa)E^2/N_c$; setting the linear and quadratic density terms to zero gives $2\kappa(1-r)=1$ and $KU_c=(3-r)\kappa$. Thus (22), necessarily $0<r<1$. Conversely constant density implies evolution off zero and then at zero by continuity. **No intersection**: $U_c-p=1/K$, whereas the optimizer has $U_0-p_0=1/(2K)$, independent of $q$. This excludes trace degeneracy even at nonsymmetric optimizing turns. The full cosh continuation has $E=N_c Z_c$, variable $D$, and $I[G]=-\pi N_c\sqrt{U_c/\kappa}/\sigma^2$ from the $\operatorname{sech}^3$ integral. The exact minima are $(r-1)/K,-2\kappa$ for $f,F_c$; the central amplitude and relative second derivative are $6/K,8\kappa^2$, with first derivative zero. **R13v5M2 (editorial, line 640):** replace “The center and both §6.5 examples” by “The full cosh orbit and both §6.5 examples”; the center itself has nonzero scalar and the zeros are on the flanks.
- **[A15.10b, lines 99–117](../../logs/20261228T210002Z.md#L99-L117).** In the fixed original unit, $A''+3hA'=2\kappa E$ gives (23). The shifted density divided by three in scaled units is $\bar d-(1-r)(\bar\beta+r)E^2$. Only the original triple leaves pure cosmological residual. Fixing the constant also fixes the trace coefficients. With $\widetilde\beta>0$, multiplying the difference by $3a^4/\sigma^2$ gives $C_{\rm rad}=-48(\widetilde\beta-r\widetilde\alpha)/(3-r)^2$, including the factor three. $\sigma^2=(\widetilde\beta-\widetilde\alpha)/(1-r)$ gives (25), $\omega\le1/2$ for a nonnegative constant. The derivative numerator $2-(3+r)\omega>0$ gives the exact **open** range $(16/3,12(1-\omega))$ for $-C_{\rm rad}/\widetilde\beta$. In alternative active units with $\bar m=\max(|\bar\alpha|,\bar\beta)\ge(1-r)/2$, scalar amplitude $6\bar m/K$ may pass but $8\bar m\kappa^2\ge1/(1-r)>1$ cannot. The first derivative still vanishes centrally only as a local test.

## 4. Separate journal assessments — neither v5 nor Lean

**[A15.11/.11a/.11b, lines 1–65](../../logs/20261229T110003Z.md#L1-L65)**, 5,544 bytes including final LF, `da8338a21ab020bd8a222a138f1447b5c925177e847f5aa352ee9874b3e51e21`. **Supported for every fixed $r,d>0$ and the specified symmetric optimizer.** No general claim for arbitrary $q$.

**Entry cost and possible blowup.** $b=a_0+\sqrt{r/K}p_0$, $p_0>a_0$ imply $1/2<y<1$. Convexity of $-\log(1-c_y y)$ for $c_y=1-\sqrt{r/K}$ gives $N\le(y/4)\log(1+1/r)$. Until the hit while expanding, $1/U_0\le Z\le1/b<K$. On any bounded cosmic interval (10) bounds $V$ above, and $p^2+h^2+rh^4/3\le h\max(V,0)+KU_0^2$ bounds $h,p$ without assuming positive $V$. Equation (10) then bounds $V$ below, hence $q$ is bounded. Bounded conformal intervals here imply bounded cosmic length. At the hit $h>0$ is enough for strict entry a little later. Reflection and §2 then give both ends, a single simple bounce and the full geometry. The turn costs in §3 still fail.

**A15.11a.** $w_\eta=z^2(p+h^2)$, $w_{\eta\eta}=z^3(q+4hp+2h^3)$. These give the displayed constraint with $(r-3)w^4$ and $-w_\eta^2$. For the integrated remainder $I_w=w_{\eta\eta}-[2(r-1)-z^2+2(3-r)w^2/3]w$, my independent off-shell check gives
$$
z^{-4}(I_w)_\eta=2L+U+h^2+j-F.
$$
Thus the journal's positive forcing and zero initial remainder are correct, with no lost constant at the turn. For $1/12\le r\le3$ the coefficient of $w$ is at least $r-3\ge-3$; convolution with the sine kernel excludes an earlier zero up to the comparison half-period. Its integrated lower bound $2y/3$ exceeds $N$ since $e^{8/3}>13$. For $r\ge3$ stop also at $w=1$. Before it the coefficient is at least $(r-3)(1-2w^2/3)\ge0$. Hence $w_\eta\ge y$, $\eta\le2w$, $0\le(I_w)_\eta\le4K$, $w_{\eta\eta}\le10Kw$. Multiplying by the positive $2w_\eta$ gives $w_\eta^2\le1+10Kw^2$. The cost to one is at least $1/(1+\sqrt{1+10K})>1/(4r)>N$ since $(4r-1)^2-(1+10K)=16r^2-18r-10>0$. Linear lower growth forces finite entry.

**A15.11b.** For $0<r\le1/12$, $B(0)=B'(0)=0$ and its shifted forcing is at least $2d+a_0-ra_0^2/2>0$. Until $Z=1/b$ or $T=\pi/(3\sqrt b)$, bootstrap $0\le B\le6b$, $h\ge0$. Then $Z''\ge2-Z/K>1$ keeps $h>0$ off zero. $D\ge-U_0$, and $D'=2h(A-2D)$ points inward at $D=3b$; $U_0\le\sqrt{K/r}b$. The upper bounds for $(B''+3hB')/b^2$ are $4.5K+12\sqrt{rK}\le39/8+\sqrt{13}<9$ when $D\le0$, and $2.5K+18r+3rK<9$ otherwise. Integrating against the nonamplifying kernel gives $B\le\pi^2 b/2<6b$. At a proposed first return to zero, take a preceding interior maximum $B_m>0$. The lower forcing $-(1+6rb)B_m$ implies a loss at most $(1+6rb)T^2 B_m/2\le19\pi^2 B_m/216<B_m$. The sign of the kernel estimate is correct for this **negative** lower bound. Thus no return. Comparing $Z''+Z/K\ge2$ by the sine kernel at $T$ gives $Z(T)\ge Z(0)\cos(T/\sqrt K)+2K(1-\cos(T/\sqrt K))>1/b$ absent an earlier hit: $T/\sqrt K<\pi/3$, the second summand alone is at least $9T^2/\pi^2$, and the first is positive. This closes the bootstrap without assuming asymptotic expansion.

**[A15.12/.12a/.12b, lines 67–89](../../logs/20261229T110003Z.md#L67-L89)**, 2,732 bytes including LF, `bd26e00ecc9a2185c018afa5e6ca39131f3f06c4de2d86983d76dd5ed73fba50`. **Supported, on (22) with the alternative law only.**

- **.12:** Both alternative coefficients are affine on $0<Z_c\le1$. Metric endpoint values (tail, center) are $3-2t_B,(3r-1+2\bar\beta)/K$; null values are $3(1-t_B)$ and the metric center plus $2\bar\beta U_c$. The lesser endpoint for each gives its individual infimum, not attained for strictly positive slope. The common floor is the lesser of the metric center and null tail even for $1\le t_B\le2$. Their strictly increasing/decreasing intersection gives $t_B=4/(5+r)$, $m=3K/(5+r)$, $\omega=-K/4$. Unshifted point-split Maxwell has $\omega=-9/31$, hence is optimal only at $r=5/31$.
- **.12a:** The affine density weight is proportional to $\sqrt{Z_c}\,ds$. Integration of the derivative of $\tanh x\operatorname{sech}^3 x$ gives the $3/4$ quotient. Thus $I[\widetilde T^Q]/I[G]=1-3(1-r)(\bar\beta+r)N_c/2=(1-2r-3\bar\beta)/K$. Unshifted lists are $\beta$-weighted mixtures with $\omega\ge-9/31$; $t_B\ge31/40$ makes this ratio **negative**, hence the local integral **positive** despite late NEC failure.
- **.12b:** Negative model integral needs $\bar\beta<(1-2r)/3$; positive common floor then requires $\bar\beta>\max(0,(1-3r)/2)$. These intersect exactly at $1/5<r<1/2$. I recover $m=1/8$, ratio $1/16$ at $r=1/3,\bar\beta=1/12$. The strict ceiling $(5r-1)/(3K)<1/3$ follows by substitution, approached with $\bar\beta=(1-2r)/6$ as $r\uparrow1/2$. The residual still violates NEC. See §6 for an independent radiation comparison.

## 5. Physical checks and energy verdicts

Physical stresses have units length$^{-4}$ and enter multiplied by $8\pi G_N$ in $\hbar=c_{\rm light}=1$ units. Both coefficients have units length squared. For real conformal scalars, Dirac fermions (half per Weyl/Majorana) and Maxwell fields,
$$
 N_E=n_s+11n_D+62n_v,\qquad
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+6n_D+\chi_{\rm vec}n_v,N_E)+(-96\pi G_N\zeta,0).
$$
The vector weight is $-18$ for the quoted point-splitting/zeta convention and $+12$ for dimensional. Full Lorentzian source action $+\zeta\int\sqrt{-g}R^2$ varies per volume with respect to inverse metric to $-\zeta H^{(1)}$, stress $+2\zeta H^{(1)}$, hence the stated shift, half for a half action. Two factors $-i$ under continuation and $I_E=-iI_L|_{\rm cont}$ give $\zeta_E=-\zeta$. On the metric side $-\alpha/6$ is **positive**, not a second negative action coefficient. No such shift changes the Euler sign. Even magnitude-only matching gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$, $\ell_P^2(|R_b|,\Lambda)=1080\pi r(2b,d)/N_E$ for quartics; $r=d=N_E=1$ gives $.0297$ and $(6786,3393)$. Increasing species at fixed ratios does not suppress the active-unit tests. The alternative unshifted selection $n_s+n_D\le(62-2\chi_{\rm vec})n_v$ follows by doubling the box weight and comparing to $N_E$. It is not state existence.

Global pointwise tests: “no” means failure somewhere. Original verdicts cover the tuned, prescribed, small displacements, three turns, both sharpness families including the all-ratio extension, and full (22). Alternative rows take $\widetilde\beta>0,\widetilde\Lambda\ge0$.

| Tensor or split | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Original residual $-\Lambda g$ | saturated | yes | yes | no |
| Total $G$ in either split | no | no | no | no |
| Original $T^Q$ | no | no | no | no |
| Original first correction | no | no | no | no |
| Original third correction | no | no | no | no |
| Alternative cosmological term alone | saturated | yes | yes | only if zero |
| Negative radiation alone | no | no | no | no |
| Alternative combined residual | no | no | no | no |
| Alternative model | no | no | no | no |
| Alternative third correction | no | no | no | no |
| Alternative first, $\bar\alpha<0$ or $\bar\alpha>0,r>1/3$ | no | no | no | no |
| Alternative first, $\bar\alpha=0$ | yes | yes | yes | yes |
| Alternative first, $\bar\alpha>0,r\le1/3$ | yes | yes | yes | no |
| Independent state stress | unknown | unknown | unknown | unknown |

At the tuned center the scaled pairs $(\rho,\rho+P)$ in the first five rows are $(3r,0),(-3,-2),(-3-3r,-2),(-3,4r-2),(-3r,-4r)$. Generally total/model and third correction have scaled sums $-2E,-4rUE$ at an original minimum. For the first correction take the last lower positive $D$ level before a higher one on the final expanding branch: somewhere $D>0$, $D'=2hE>0$, so $-2(1+2rD)E<0$. The bare first and third tensors have the original verdicts by positive scaling. For the alternative model and third correction the sums $-2E+4(1-r)(\bar\beta+r)E^2,-4\bar\beta DE$ are negative late. The first correction has scaled density $3\bar\alpha E(2\kappa-rE)$, sum $4\bar\alpha E(\kappa-rE)$ and strong combination $-6\bar\alpha rE^2$. Since $rN_c/\kappa=4r/K$, the positive case with $r\le1/3$ gives $0\le\rho+P\le2\rho$ even at equality. All other nonzero cases have a negative null sum somewhere. No residual is identified with a realized material system.

## 6. Primary-text audit and a new normalization caution

I opened the original equations or theorem pages below, not just metadata. Numbers refer to the manuscript bibliography.

- [1, v2 p. 2, flat/open theorem, footnote 1, (2)–(6)](https://arxiv.org/pdf/2510.13971v2#page=2) and [published p. 083530-2](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2): *Phys. Rev. D* **113**, 083530 (2026), nonstatic positive $C^2$, bounded invariants, null complete, same affine normalization. [2, v2 PDF pp. 3–6, (2.1)–(2.6), Theorem 1 (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=5): whole real time, complete boundaryless slices, both affine ends, joint independent-endpoint liminf, not automatic absolute convergence. The sign is prior; the source construction is distinct.
- [3, scan pp. 10–11, (1)–(6), (8), (10), (12)–(15), (18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), `5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74`: $+---$, conformal time, negative source in (2); after (5) they eliminate the first tensor by finite renormalization. $J_{00}=a^{-2}$ gives comoving $a^{-4}$. Branch (15) has quadratic start then $a\sim\mathrm{const}\,e^\eta$ by (18), hence Milne growth in proper time. Not the unreduced quartic solution.
- [5, v1 pp. 6, 9–10, 12–16, (2.1), (2.12)–(2.14e), §III (3.1)–(3.2), (4.1)–(4.7)](https://arxiv.org/pdf/2308.11040v1#page=9): $G_N=1$, same expanded first and opposite third entering with plus sign, dimensional weights; both order reduction and radiation-free exact **closed** de Sitter. [14, v4 pp. 6–8, footnote 2, (2.1)–(2.16), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): positive Euclidean sphere scalar, Dirac counts, both vector weights, $192/16=12$ for the Euclidean shift, radiation integration constant and closed continuation. Expanding (2.15) requires $3b'/b$, not the image's $3b/b'$ in (2.14), where $b$ here denotes their radius. Use directly $d(a^4\rho)/dt=-a^4H(-\rho+3P)$. Open de Sitter slicing has $X>0$, no turn.
- [6, v3 pp. 2, 4, 7, (1)–(2) and following text, (7), (23)](https://arxiv.org/pdf/1301.5002v3#page=7): type D removed, covariant-metric variation, zero flat stress, bracket twice the raised third tensor. Thus $\beta=2(8\pi G_N)a_4/(4\pi)^2$. [7, v2 pp. 3–4 (1.1), §5 (5.9), (5.11), (5.13), App. C.3 pp. 36–37 (C.27)–(C.32)](https://arxiv.org/pdf/1603.03771v2#page=37): unitary, parity preserving, unique conserved stress, $1/3\le a_4/c_4\le31/18$. The needed positive sign uses $c_4=\pi^4 C_T/40>0$ after (C.31), not just that ratio. The effective structures need not be actual free species.
- [8, v2 pp. 2–3, Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2) requires self-consistent total classical and induced quantum stress in the semiclassical regime. [9, v4 p. 1, Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1) requires time orientation, smoothness (at least $C^2$), timelike completeness and global hyperbolicity, verified separately in §2. [16, v2 pp. 2–3 (6)–(9), text below (9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=3): positive metric derivative, opposite flat scalar convention, no Euler tensor. Its focusing test is not residual NEC.
- [15, scan p. 3730, end of §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11): perturbative selection excludes non-Taylor branches; quantum origin alone does not impose it. [10, v1 pp. 7, 12–14, 18 (2.3)–(2.5) and following text, (3.1)–(3.11), (3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7) uses the same expanded first tensor despite opposite variational prefactor to [5], and opposite third tensor on the left ($\hbar\alpha_3=-\beta$). Their radiation reduction divides by $\dot a$ at (3.8). At fixed $\Lambda$ substitute $X_0=\Lambda/3,Y_0=0$ directly: $H^{(1)}=0,\rho_3=-3X_0^2$ gives $H^2=a^{-2}+X_0+\beta X_0^2$ to first order, positive for $|\beta|X_0\ll1$. The tuned scaling does not hold $\Lambda$ fixed. Separately [10, v1 pp. 15–16 (3.12)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=15): the first-order radiation expansion retains the minus on $\widetilde\alpha_3/\widetilde a_0^6$, unlike the printed plus in (3.14). Not used here; journal version unchecked.
- **Unchecked:** APS journal PDFs for [4], [12], [17] and journal [10] returned 403 and full-text service 401. [11] ScienceDirect PDF and [13] OUP PDF returned 403; bibliographic data do not settle equations, signs, curvature, radiation, branch selection or overlap. No priority inference.

**R13v5L1 (new source guard, [3] and proposed radiation comparison; not a v5 theorem defect).** I checked the page images at high magnification. Unlike (6), the spinor prefactor in (8) appears as $11/(960\pi^2)$ **without** $a^{-2}$. Do not report that dividing both printed equations by $a^2$ suffices. Use (4)–(5) and the explicit massless open (12), with the normalization below (10). In their notation $C_{\rm MM}=d\log a/d\eta$, $C_{\rm MM}^2-1=a^2X$, $\widetilde a^2=180\pi a^2/G_N$. Denote their $(\alpha_\sigma,\gamma_\sigma)$ by $(u_M,v_M)$, respectively $(1,-6)$ and $(11/2,-51/2)$. Equation (12) gives
$$
3X=3\widetilde\beta X^2+C_{\rm rad}/a^4,\qquad
(\widetilde\beta,C_{\rm rad})=\frac{G_N}{180\pi}(u_M,v_M).
$$
Thus $-C_{\rm rad}/\widetilde\beta=6,51/11$, respectively. The first $\widetilde\beta$ equals twice the single-real-scalar weight in (16); do not silently identify the scalar normalizations. For $\widetilde\alpha=0$, (25) gives $48/(3-r)^2$: scalar cost agrees only at $r=3-2\sqrt2$, spinor below range. Even the scalar coincidence needs $\widetilde\Lambda=3/(4\widetilde\beta)>0$, absent in (12); $t_B=1$ excludes a positive common floor. No state is transported.

**R13v5E1 (additional analytical separation).** Even allowing a finite shift while keeping such radiation costs, A15.12b would require
$$
-\frac{C_{\rm rad}}{\widetilde\beta}=\frac{48(1-r)}{(3-r)^2}\left(1+\frac r{\bar\beta}\right)
>\frac{48(1-r^2)}{(1-2r)(3-r)^2}>\frac{480}{49}.
$$
The first inequality uses $\bar\beta<(1-2r)/3$; both $(1-r^2)/(1-2r)$ and $(3-r)^{-2}$ increase for $1/5<r<1/2$. Thus neither ratio nor a positive Euler-weighted mixture enters that window. This is conditional algebra, not a general state exclusion.

## 7. Formal scope, access and history

I checked the [public archive](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) through anonymous raw requests at that revision. All nine returned 200, byte-identical to both exports. I matched the seven [checksums](../proofs/anec-m2gh-u3-all/SHA256SUMS) against the [receipt map](../proofs/anec-m2gh-u3-all/receipts.json), extract SHA-256 `436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe`. On read-only status for `anec-m2gh-u3-all`, challenge intact; stripping numbered prefixes and restoring LF to the returned specification and hashing the stored lemma code gave respectively:

- [Challenge.lean](../proofs/anec-m2gh-u3-all/Challenge.lean), 285 lines, `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`.
- [src/Main.lean](../proofs/anec-m2gh-u3-all/src/Main.lean), 3,185 lines, `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`.

First 272 lines agree including the blank. Challenge 18–64 defines the signed coordinate contractions; comments are not a state theorem. Lines 103–134 require differentiable affine components for all real parameters, nonzero null tangent, no AC future timelike connection and the total integral. Lines 158–191 require Lorentz congruence, timelike time covector, conserved symmetric stress, all components and explicit integrability. Lines 199–237, 245–271 require a smooth domain conformal factor, not surjectivity, conserved residual with null or causal signs, both chart endpoint implications on locally AC curves with positive time speed a.e., and WEC plus **some** $\Lambda\ge0$ for the narrow law. Lines 279–282 agree with Main 3162–3183. The specification's `sorry` is not the submitted proof; the flat helpers and cosh definitions in the preamble are not the exceptional result.

Main 746–747, 852–856, 925–929, 951–955, 1099–1104, 1232–1238 give the horospheric metric, signs and weak-law bridge. Lines 1246, 1328, 1375, 1587, 1805–1815, 3060–3075 give the conformal map, line, achronality, endpoints, integrability and strict negativity. Lines 1938–1973, 2035–2044 give the tuned ODE and conditional estimates; 2372, 2406, 2604, 2719, 2744, 2863–2872 prove global existence and smooth bounds. Lines 2961–2977, 2984–2990, 3079–3104 recover the scaled equations with $L=r$ and $3r/\sigma^2$, using the weaker floor $\sigma e^{-c}$. `MasterConjecture.m2gh_open_neg_all` exports three strict-quadrant chart negations by inclusion, **not** parity, Taylor coefficient, (4), all-geodesic completeness, inextendibility, asymptotics, free-$d$ families, extrema, trace classification, energy or QFT results.

[Toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) `leanprover/lean4:v4.35.0`; [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) disables both implicit options; [Statements](../proofs/anec-m2gh-u3-all/src/Statements.lean) imports Mathlib. [Manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) `01d5da5b76a31779402ec9dcd5a9d6fec872fcf909c4fefee1985091c6c1aa84`: input tag `v4.35.0`, resolved Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake and export HEAD. Other resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) targets that root only, nanoda enabled, permits `propext`, `Classical.choice`, `Quot.sound`.

2026-12-12 UTC: creation 04:21:22 → proved submission 181 at 04:22:32 with zero recorded errors/sorries → plain 141 accepted/0 at 04:24:15 → paranoid 142 accepted/0 at 04:31:15. Both bind both hashes and report nanoda and Lean default; 142 adds leanchecker-paranoid, lean4lean, con-leche and con-ron. The [guide](../proofs.md) and unsigned extracts report a matched build sidecar, not an authenticated historical cache. Preserve the manifest warning. Ordered pre-export changes, original dependencies as built and full raw logs are internal-only or missing, not replayable from this bundle. No proof job or clean replay performed.

## 8. Individual request dispositions on this digest

I used [002](../../logs/002-six-draft-review.md) `4003a69e`, [003](../../logs/003-review-requests.md) `f7b883ed`, [011 lines 70, 73, 80](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L70-L80), [012 line 71](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L71), [029 line 8](../../logs/029-draft-and-request-reconciliation.md#L8), the [v3 ledger](../../logs/20261228T060002Z.md#L16-L56) and the v4 records above. “Met” is local to this mathematical companion, not clearance of a sibling.

| Request | Disposition |
|:--|:--|
| R13a | Met §5: isotropy and comoving flow; Bianchi suffices. |
| R13b | Met §§4, 7: parity and Taylor explicitly analytical. |
| R13b.1 | Met §§2, 5, 7: exact integral separate from (5). |
| R13c | Met ref. 1: published theorem and preprint locations checked. |
| R13d / R1 | Public inputs and definition audit met; **partial** pending independent pinned replay and historical limits in §7 above. |
| R13e | Optional prescribed-positive-constant construction met analytically §6.1. |
| R13M1 / A04-M1 | Met §6.3: derivative and amplitude costs for both radii and arbitrary turns. |
| R13P1 / A04-P1 | Met §§6.2, 6.4: fixed-constant trace and order reduction. |
| R13P2 / A04-P2 | Met §6.3: lower estimates, negative ceiling and finite samples separated. |
| R13v3M1 / A15.2 | Met abstract and §6.1: lower growth versus actual equivalent with a tail proof. |
| R13v3M2 / A15.3 | Met §6.1: three-turn countertest and displaced neighborhood. |
| R13v3M3 / R13v3P4 / A04-P4 | Met §6.2: Wick and full/half-action factors. |
| R13v3M4 / A15.4 | Met §6.3: separate mixed test and scalar zero obstruction. |
| R13v3P3 / A04-P3 | Met title, abstract and §2: tensor parameters, not two action signs; restricted CFT class. |
| R13v3P5 / A04-P5 / R23v3E4, E15 | **Met on actual R23 v4** as detailed below. No retroactive transfer of new claims. |
| A15.1 / .5 / .6 | Met analytically: local square, arbitrary-turn failure at one and varying-constant quartic identifiability. |
| R13v4M1a | Met §§2, 6.2, 6.4: expanded tensor convention, no reliance on [10]'s shorthand. |
| R13v4M1b | Met §6.2: direct conservation, not [14] (2.14). |
| R13v4M2 | Met §§2, 3, 6.1: $K_*$ propagator distinguished from Hessian and turn constant. |
| R13v4L1 | Met §1 and ref. 3 for the actual comparison; new R13v5L1 for any spinor transfer. |
| R13v4P6 / A04-P6 | Met §6.2: [7] positive two-point normalization included. |
| R13v4P7 / A04-P7 | Met §6.5: sufficient range, limiting regime, failed scales, turn versus orbit. |
| R13v4E1 / A15.7 | Met (20) and strict finite entry; stronger A15.11 separate. |
| R13v4E2 / A15.8 | Met (21): compact zero-constant comparison only, unattained infimum. |
| R13v4E3 / A15.9 | Met lines 593–597 **only** for stated families; R13v5M1 above. |
| R13v4E4 / A15.10 | Met §6.6: necessity includes singular cases, sufficiency includes turn. R13v5M2 editorial only. |
| R13v4E5 / A15.10a | Met §§6.6–6.7: full extension, trace versus density and radiation sign. |
| A15.10b | Met (25): fixed alternative, nonnegative constant and unattained endpoints. |
| S04a (.1, .4, .5) | Met abstract and §§3–5: ODE/signs, numerical regime, independent global geometry and credit. |
| S04b (.2) | Met §§2, 6.1, 7: tuned proof versus arbitrary positive constant. |
| S04c (.3) | Met §6.1: constrained homogeneous persistence, not PDE stability. |
| S04d (.6), 029 | Met: common heading and old raw table-header bar repaired; R13 items above. |
| R2 / S10b (.6) | Met locally: Planck dictionary, both vector schemes and witness costs. |
| R3 / S10.1 | Joint regime fails here. No general slow-variation decision or A02 result. |
| R4; R6 | A02 cut/proper-map and A01 sphere inapplicable; full hyperbolic domain tested separately. |
| R5 | Met §§2, 6.4–6.7: residual, model, individual corrections, total and unknown state. |
| R7 / S10a (.2) | Keep the detailed ODE argument as companion to the flat-first synthesis, not a second classification. These witnesses refute unrestricted and Cauchy implications for all three laws here, not a positive-floor or joint small/slow implication. |
| R9 / S10c (.3, .10) | Met locally: cosmology, not propulsion, state theorem or pipeline claim. Keep P05 separate. |
| S10d (.7); S10e (.8) | Met locally: distinct tests, completeness notions, ODE crosswalk, common format and numbered sources. |
| S11a / S11a.1 (.9) | **Open**: [4, 11–13, 17] primary equations inaccessible. |
| S11b / S11b.2 | Checked the cited Simon, Parker–Simon, metric focusing and closed anomaly comparisons. |
| S11b.1; .2a; .2b; .3 | Preprint radiation sign unresolved against journal; no second-tensor, Simon 1992 or linearized 1991 dictionary imported. Those separate edition/sibling issues remain open there. |
| S12a (.5) | This independent correctness assessment and calculation only; require separate same-digest physical review. |
| S12b (.4) | Reproducible reduction below and observed chronology above; historical gaps and clean replay remain. |
| S12c / R8 | No automated sign-off. Require an independent human QFT-on-curved-spacetime specialist on the actual candidate before submission. |

**P5 transfer check.** [R23 v4](frw-anec-classification.md#L642-L685), SHA-256 `26bc6e2ce28d5569354e2e187965275e271f26870146ac518a39fadf6cb9ca18`, not `3ad5d4b8`. Lines 646–654 separate analytical equality from the three negations; 679–685 use tail control, distinguish the changed denominator from disproof of a bound, give both finite windows/steps and locate the open set at displaced data. Lines 737 and 792 qualify samples and proof; [816–818](frw-anec-classification.md#L816-L818) separate historical `2961811d` from comparisons `6b332b04` and `271442bb`. This agrees with the [later ledger](../../logs/20261228T210002Z.md#L315). Preserve that order; v5 and the two separate journal checks are not those inputs.

## 9. Standalone independent calculation

Command: `python3 -I -` with this block on stdin, assertions enabled. I ran my original code in isolated Python eval (CPython 3.12.3, standard library). No supplied script was run. In the coordinate and tensor checks $\sigma=1$, code `v` is $1/a$ at the event, `u` is $U$, `j` is free. The coordinate rescaling is **constant**, not a time-dependent frame. Curvature differences have separate degrees at most $(2,2,1)$ in $(h,v,p)$, and the jet checks at most $(4,2,1,1,2,1)$ in loop order: these grids suffice by interpolation. Divisions by two, three and four in the integer checks are exact by the metric derivatives, even Ricci square and $6\mid R$. `w2,w3` are the second and third conformal derivatives multiplied by $v^3,v^4$. The cosh rational cases are independent spot checks, not a proof by sampling; `a,B,k,t,z` there denote $\bar\alpha,\bar\beta,\kappa,t_B,Z_c$. The last block integrates the tuned null equation, not the constraint. Columns: $r$, steps/unit, grid peak $|E|$, grid $D_1,D_2$, grid minimum $f$, its time, grid minimum $F_c$, maximum sampled $|L-r|$. Floating diagnostics only, not interval integration or a formal certificate.

```python
from itertools import product
from fractions import Fraction as Q
I=range(4); sign=(-1,1,1,1)
# Constant rescaling about a point to diag(-1,1,1,1) there.
# G0 = value of Gamma, G1 = coordinate derivative; v=1/a at that point.
for h,v,p in product((-2,0,2),(1,2,3),(-1,1)):
    def dg(c,i): return 2*(h*(c==0 and i>0)+v*(c==1 and i>1))
    def dd(c,d,i): return dg(c,i)*dg(d,i)+2*p*(c==d==0 and i>0)
    def con(f,i,j,k):
        return sign[i]*((i==k)*f(j,i)+(i==j)*f(k,i)-(j==k)*f(i,j))//2
    G0={(i,j,k):con(dg,i,j,k) for i,j,k in product(I,repeat=3)}
    def G1(c,i,j,k):
        return con(lambda d,m:dd(c,d,m),i,j,k)-sign[i]*dg(c,i)*G0[i,j,k]
    for i,j,c,d in product(I,repeat=4):
        R=G1(c,i,j,d)-G1(d,i,j,c)
        R+=sum(G0[i,c,k]*G0[k,j,d]-G0[i,d,k]*G0[k,j,c] for k in I)
        sx=h*h+(p if 0 in (i,j,c,d) else -v*v)
        assert R==sign[j]*sx*((i==c and j==d)-(i==d and j==c))
print('curvature entries',18*4**4)

count=0
for h,p,q,j,u,r in product(range(-2,3),(-1,1,3),(-1,1),(-1,1),(1,2,3),(1,3)):
    D=h*h-u; E=p+u; Z=D+E
    eig=(3*Z,)+(2*D+Z,)*3
    R=sum(eig); rr=sum(x*x for x in eig)
    assert 12*(D*D+Z*Z)-4*rr+R*R==24*D*Z
    dR=6*(4*h*p+q+2*h*u)
    ddR=6*(4*p*p+4*h*q+j+2*u*(p-2*h*h))
    Hess=(-ddR,)+(-h*dR,)*3
    L=D+r*D*D+u*u+2*u*h*h+6*h*h*p+2*h*q-p*p
    F=-(1+2*r*D)*E-3*h*q-6*p*p+2*u*(Z+u-2*p)
    for i,x in enumerate(eig):
        H1=2*(Hess[i]-sum(Hess))+R*R//2-2*R*x
        H3=x*x-2*(R//3)*x-rr//2+R*R//4
        assert 6*x-3*R-H1-6*r*H3==-18*L-12*(i>0)*(j-F)
    # Conformal jet multiplied by powers of v. No division at h=0.
    w2=q+4*h*p+2*h**3
    w3=j+4*p*p+7*h*q+18*h*h*p+6*h**4
    assert L==D+(r-3)*h**4+2*(1-r)*h*h*u+(1+r)*u*u+2*h*w2-Z*Z
    assert w3+2*h*h-(2*(r-1)*u-1+2*(3-r)*h*h)*Z==2*L+u+h*h+j-F
    count+=1
print('off-shell jets',count)

# Exceptional family; t is t_B, B is alternative beta in old units.
count=0
for r in (Q(1,10),Q(1,5),Q(1,3),Q(2,5),Q(1,2),Q(9,10)):
    K=1+r; k=1/(2*(1-r)); u=k*(3-r)/K; N=k+u; d=k+r*k*k
    assert u-k==1/K and d==K*u*u-u-k*k
    for t in (Q(1,8),Q(31,40),4/(5+r),Q(1),Q(2)):
        B=t*(1-r); a=B+r-1; db=k-B*k*k
        floor=min(1-4*a*k,1-(4*a+2*B)*k,1+2*a/K,1+2*a/K+2*B*u)
        assert floor==min((3*r-1+2*B)/K,3*(1-t))
        assert (floor==3*K/(5+r))==(t==4/(5+r))
        ratio=1-2*(1-r)*(B+r)*N*Q(3,4)
        assert ratio==(1-2*r-3*B)/K
        assert (ratio>0 and floor>0)==(Q(1,5)<r<Q(1,2) and max(0,(1-3*r)/2)<B<(1-2*r)/3)
        if t>=Q(31,40): assert ratio<0
        if r==Q(1,3) and t==Q(1,8): print('floor, model/total',floor,ratio)
        for z in (Q(1,7),Q(2,3),Q(1)):
            h2=k*(1-z); p=k*z; U=u*z; D=h2-U; E=p+U; A=2*D+E
            j=4*h2*p-2*p*p; hq=-2*h2*p
            J=U*U+2*U*h2+6*h2*p+2*hq-p*p
            assert D+r*D*D+J==d
            assert j==-(1+2*r*D)*E-3*hq-6*p*p+2*U*(h2+U-p)
            box=j+4*p*p+4*hq+2*U*(p-2*h2)+3*(4*h2*p+hq+2*h2*U)
            assert -A+2*db==-a*box-2*B*D*(D+E)
            assert 3*(D-B*D*D-a*J-db)/U**2==-48*(B-r*a)/(3-r)**2
            count+=1
print('cosh checks',count)
from math import exp
# Tuned RK4 from the null equation, keeping the first integral out of the evolution.
def evaluate(x):
    h,p,q,l=x; u=exp(-2*l); D=h*h-u; E=p+u; A=2*D+E
    v=q+4*h*p+2*h*u; f=1+2*A; F=f+2*r*D
    j=h*v-F*E-4*p*p-4*h*q+2*u*(2*h*h-p)
    return (p,q,j,h),(E,q-2*h*u,j+(4*h*h-2*p)*u),f,F,D+r*D*D+2*h*v-A*E-r
for (r,T),n in product(((1,10),(100,2)),(2000,4000)):
    x=(0.,)*4; peak=[0.,0.,0.]; drift=0.; low=(1.,0.); null=1.
    for i in range(n*T+1):
        k,e,f,F,err=evaluate(x)
        peak=list(map(max,peak,map(abs,e))); drift=max(drift,abs(err))
        low=min(low,(f,i/n)); null=min(null,F)
        if i==n*T: break
        def step(v,scale):return evaluate(tuple(y+z/scale for y,z in zip(x,v)))[0]
        b=step(k,2*n); c=step(b,2*n); g=step(c,n)
        x=tuple(y+(j+2*(m+o)+t)/(6*n) for y,j,m,o,t in zip(x,k,b,c,g))
    print(r,n,'%.6f %.6f %.6f %.6f %.4f %.6f %.2e'%(peak[0],r**.5*peak[1]/peak[0],r*peak[2]/peak[0],*low,null,drift))
```

Observed output:

```text
curvature entries 4608
off-shell jets 360
floor, model/total 1/8 1/16
cosh checks 90
1 2000 1.736528 1.132347 3.486693 -1.000000 0.0000 -3.000000 5.95e-14
1 4000 1.736528 1.132347 3.486693 -1.000000 0.0000 -3.000000 1.69e-14
100 2000 16.158651 215.725213 44322.987108 -15.190282 0.4485 -201.000000 1.17e-07
100 4000 16.158651 215.728470 44322.987115 -15.190282 0.4485 -201.000000 7.33e-09
```
