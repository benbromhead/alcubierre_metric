# A04 / R13 · Mathematical correctness · v8 agent review

<!-- review: correctness f373b894fdec2d415943bd57c119f48b45a9917f1c109ad8b1a5193a17014a3d -->

## Abstract and verdict

**Retain the mathematical companion; clarify the scope and hold external submission.** I find no counterexample to Theorems 1–3 or the conditional crossing theorem as qualified in the body. For the unreduced law with $\alpha,\beta<0$ the chart witness uses $d=r>0$, costs $|\alpha R|=6$, $|\alpha\ddot R/R|=1+2r$ centrally, and starts at $f=-1,F_{\rm eff}=-1-2r$. No vacuum turn meets the simultaneous unit tests. The analytic extension to prescribed $d>0$ is not in the exported statement. Above $r=3$ the small symmetric minima give **incomplete** singular products, not new complete null lines. The common-floor window $1/5<r<1/2$ needs the positive alternative Euler sign: I give a countertest if read without it. I also find a removable denominator in the source comparison and a stale synthesis proof outline. The two later journal calculations survive my attacks under their stated hypotheses; §5 gives additional analytical deductions, not claims of this version. No state, priority, independent proof replay or specialist approval follows.

## 1. Evidence and conventions

Object: [v8](open-vacuum-bounce.md), SHA-256 `f373b894fdec2d415943bd57c119f48b45a9917f1c109ad8b1a5193a17014a3d`. I hashed the isolated revision and compared with the source checkout's v7 `d7e0f38b0fc82628e1a690cc198587043e9fc55570c9e2f522b265186e36af3f`. Paper section, equation and [numbered reference](open-vacuum-bounce.md#references) labels below are v8's. Request evidence: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [011:70,73,80](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L70), [012:71](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L71), [029:8](../../logs/029-draft-and-request-reconciliation.md#L8), [prior correctness](open-vacuum-bounce.review12.md#8-request-dispositions-on-this-digest) `24918cb80d58`, [prior relevance](open-vacuum-bounce.review13.md#8-individual-dispositions-on-this-digest) `dbf4c28fb7e8`, [30 Dec 22:00](../../logs/20261230T220002Z.md#bounce-review) `20db7cf51802` and [23:00](../../logs/20261230T230002Z.md) `87dd99e09f68`. These are leads, not certificates. Only the specified 11,790-byte [31 Dec prefix](../../logs/20261231T130002Z.md) `654c98fb636b24185a89d3fb83f961b4efa797d7ab670b897544fcc8c33d0d7d` enters §5. I did not consult the other v8 review.

| Symbol | Meaning here |
|:--|:--|
| $\sigma,s,r,d,K_r,m_r$ | $\sqrt{-\alpha},t/\sigma,\beta/\alpha,\Lambda\sigma^2/3,1+r,\max(1,r)$ |
| $h,p,q,U,D,E,A$ | $\sigma H,h',p',\sigma^2/a^2,h^2-U,p+U,2D+E$; prime denotes $d/ds$ unless a variable is indicated |
| $L,F,V$ | Constraint, evolution right side, and auxiliary function of (7)–(10); $G-T^Q$ is the residual |
| $f,F_{\rm eff}$ | Metric derivative $1+2A$ and null coefficient $f+2rD$ of the original model |
| $Z,w,v,I,\eta$ | $Z_a,w_a,v_a,I_a$ of (31), outward conformal clock on each end |
| $x,i,k,B,J,C_a$ | Return-section $Z,I$, minus bias derivative of log gain, and boundary integrals of $(Z/x)(1+w^2),\sqrt{Z/x},Z/x$ |
| $\bar\alpha,\bar\beta,\bar d,\kappa,U_c,Z_c$ | Alternative parameters in original units and the rate squared, central $U$ and squared sech of (22) |
| $L_\chi,V_\chi,T_\chi,J_\chi$ | Positive load $-2C_{\rm rad}/(8\pi G_N)$ and added variances in §6.9 |
| $X_\chi,u_\chi,b_\chi,P_\chi$ | $\lvert\eta\rvert,K_r/(3-r),8(\bar\beta+r)/(K_r(3-r)),3\sec^2(\sqrt{u_\chi}X_\chi)-4/K_r$ on the exceptional orbit |

## 2. Findings requiring action

**R13v8M1 — keep $\bar\beta>0$ explicit in the abstract's joint-window sentence.** The previous sentence suggests it; (26)–(28) do require it. Without it take (22) at $r=1/2$, $\kappa=1,U_c=5/3$, and $(\bar\alpha,\bar\beta,\bar d)=(-11/20,-1/20,21/20)$. Directly from the two affine functions **before** (26), the center values are $4/15,1/10$ and the end limits $16/5,33/10$. The moment calculation gives local/total integral ratio $1/10>0$, hence a **negative** local integral. More generally for $\bar\beta<0$ both slopes are negative and the central null value is the smaller one. The floor and integral tests become
$$
 \frac{(1-3r)(1-r)}{5-3r}<\bar\beta<\min\{0,(1-2r)/3\}.
$$
This is nonempty precisely for $1/3<r<2/3$ (compare using $2-r-3r^2>0$). The example does not challenge the positive-sign result, supply a pure cosmological residual, or pass a smallness test. Suggested wording: “For these **positive-Euler matches on the full orbit**, with nonnegative matched constant …”.

**R13v8M2 — §6.9, (29), removable source singularity.** In [22] **both** versions print $6c_{\rm an}$ times a bracket with $b_{\rm an}/c_{\rm an}$ in (16). Even an unshifted list $(n_s,n_D,n_v)=(18,0,1)$ gives $c_{\rm an}=0$, $b_{\rm an}\ne0$. Say “expand for $c_{\rm an}\ne0$, then use the polynomial continuation at zero”; the density and (29) themselves need no division. Likewise (17)'s volume variable is not a regular clock through a turn; use (18) or differentiate (20) in time. Neither point reverses the homogeneous trace equation.

**R13v8M3 — transfer only.** The [synthesis](frw-anec-classification.md#L919-L927) `e394562d5e7a3c80f9d5b5a00ff731de05a7132c7613cc19a0deeace3a05ce35` lines 919–927 and 1053 now name v7 and mostly locate the right arguments. But line 921 still ascribes the $1/12$ split and $19\pi^2/216$ loss to the companion. Neither v7 nor v8 uses them. Replace with the $r=1,3$ and $y_T=1$ comparisons below, or explicitly link the [historical v6 proof](https://github.com/benbromhead/alcubierre_metric/blob/1ff1d0066d3c903852a5dc2b9bd65e3b59ae2c4b/research/papers/open-vacuum-bounce.md). Pin the version rather than assuming a moving link denotes v7. Preserve the finite-window versus trapped-end distinction; no new complete-line cell.

## 3. Mathematical attack on the manuscript

**Free jets and tails (§§3–6.1).** In §8 I recompute the frame connection from its brackets rather than posit diagonal Ricci. With $j=q'$ independent, the residual pair in $\sigma=1$ units is $(3L,-2(j-F))$ in density/null-sum coordinates. $D'=2hE$ and the $2pq$ cancellation give $L'=2h(j-F)$, not an evolution equation at a zero. In conformal variables the constraint error instead propagates by $(L-d)'=-4h(L-d)$ after (20), so even accumulating crossings on successive finite intervals introduce no spurious branch.

The positive root $K_rU_b^2-U_b=d$ gives $h'''(0)=2d+U_b$ at zero jets, hence the quartic Taylor coefficient $(2d+U_b)/24$ by reversal. The last term of (14) after strict entry is at least $(U_b-U_0)d/U_b>0$. This excludes a further zero before using any upper bound on $V$. The completed square in (10) gives finite-interval bounds on $V,h,p,q,\ell$ and then $(\log V)'\le-CU_b U'/(2m_b)$; integrating first prevents finite escape, then bounds $h$ away from zero. Integrability of $p^2$ and bounds on $q,q'$ force $p,q\to0$ by fixed-length excursions. The positive solution of $h_*^2+rh_*^4=d$ is selected on each outward end. The reduced linearization has factors $\mu+2h_*$ and $\mu^2+3h_*\mu+1+2rh_*^2$; exponential stability gives the **integrable** rate error needed for the equivalent, not merely the Hubble limit. Small positive displacement gives a compact interval with $p>0$ and strict entries both ways; negative displacement forces three crossings and $h'''>0$ excludes a fourth by Rolle. The quartic degeneracy is not open.

**Sharpness and counterexamples (§§6.3–6.6).** Before reaching $U_b$, (9) with bounded $U$ and an upper bound for $V$ controls $h,p$ by the positive quartic term, then (10) bounds $V$ below. This matters when the entrance estimate is not yet available. For $r\le1$, at a possible zero of $B_a'\cos s+B_a\sin s$ with $B_a>0$, $B_a'\le0$ and $2d+U_b-rU_b^2/2>0$ give strictly positive derivative. The $Z_a$ comparison before $\pi/(2\sqrt{2U_b})$ forces the hit or $w=1$. For $1\le r\le3$, $y_T<1$ costs at most $y_T^2\log(2)/2<2y_T/3$, within the sine gain. At $y_T\ge1$, $I-Z$ is nondecreasing and $2r-2-Z_0>r-3+y_T^2\ge-1$; even $r=y_T=1$ leaves strict positivity in the speed square. At and above $w=1$, (20a) has positive numerator through $r=3$ because $d>0$. These proofs use the favorable orientation. For $q(0)=-1/\epsilon$ the scaled field is smooth, $h/\epsilon\to p_T\theta-\theta^2/2$ with derivative $-p_T$ at the second zero. A maximum persists at **every** ratio without deciding the ends. On the specified rescaled strip $E$ crosses zero, and if $1-2rU_T=0$, $D$ increases immediately; thus the first correction fails NEC there too.

The equality data $rp_T^2=d+1/(4K_r),\ U_T=p_T+1/(2K_r)$ give the ceiling $-2rp_T$, not an orbit floor. Above three, $v\ge y_T>1/2$ and $v^2\le1+6K_rw^2$ up to the stop make reaching one cost at least $1/(1+\sqrt{1+6K_r})>1/(4r)>N_T$. This proves attainment with zero skew. For the different mixed amplitude, on $-1<y_T<1$ the reciprocal comparison increases to $11/12$ at $1/2$ and then decreases, while $|y_T|\ge1$ already costs more than three. The $r=2$ family approaches $12/11$ only as $d\downarrow0$; (21) gives continuation for every positive $d$.

The fixed-constant trace test uses the vanishing box at infinity and nonzero box at the quartic turn. Varying the constant, the early/late sign determinant persists at three finite times nearby, not at all minima. In §6.6 a varying $D$ excludes constant $A$; differentiation gives $(y_c^2-k_c)/U^2$ constant without dividing by $y_c$. On a varying subinterval the coefficient of $U$ is $12k_c(y_c^2-k_c)^2/y_c^5$. A nonzero $k_c$ forces a rational square with simple complex zeros. The remaining branch $D+E=\kappa$ gives the cosh orbit; setting the linear and quadratic density coefficients to zero recovers (22), including $0<r<1$. Continuity at the isolated center restores evolution. The offset $U_c-p=1/K_r$ excludes the optimizer even for arbitrary skew. This avoids assuming a universal early Euler sign.

**Full versus truncated geometry (§5).** The upper half-space covers all of $\mathbb H^3$. A finite interior time limit bounds projected length on a tail and yields an endpoint. Minimizing arcs characterize reachability; closed diamonds in a compact strip and spatial ball give global hyperbolicity. The conformal wedge is not an isometric extension. Timelike competitors strictly increase $\eta-x_{\rm chart}$. Every affine geodesic has constant spatial momentum norm $P_0$ and $\dot t_\lambda^2=P_0^2/a^2-g(c',c')$ with affine derivatives. A radius floor bounds positions and velocities **on finite affine intervals**, including spacelike turns. Thus [9, Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1) applies to these smooth time-oriented, globally hyperbolic, timelike complete products. On the null line $d\lambda=a\,dt$, $-2Y/a$ is absolutely integrable in $dt$ by (13); differentiating $H/a$ gives (4) with both boundary limits zero. Cutting at regular times preserves segment achronality but loses completeness and admits local continuation. This applies to the asymmetric strips and the finite examples of Theorem 2.

**Theorem 3 (§6.10).** Compact-time dependence alone proves only the finite result. The section speed at $Z=0$ is $\sqrt{K_r}$; a full period is transverse and has a strict sign gap away from the two zeros and the start. Thus the smooth return extends across the boundary **of the ODE**, not of the metric. For a separate sign check, at root midpoint $m$ put $t_0=\ell_0^2-m^2$; matching coefficients gives $t_0(t_0+4m^2-a_0/c_{\rm osc})=K_r/c_{\rm osc}$ and $i=mc_{\rm osc}(\ell_0^2+b_0)$. Hence $dm/di=1/D_0$ at zero. Changing angle first gives exactly the derivative integrand in §6.10 with the factor four. Its sign reduces to $2E_e-K_e$: the first three positive terms at $t_e=.93$ exceed one, and $4c_{\rm osc}K_r/a_0^2<1/3$ puts $t_e$ strictly higher. No sign conclusion comes merely from increasing $I$.

The weighted $Y_n$ estimate bounds $\sum i_nx_n$ by a multiple of $x_0$ **including** a possible exit step; only starting points need the rectangle estimates. Then $\sum x_n^2\le C x_0 i_j$ closes the exit inequality. The first increment is positive, giving geometric decay for fixed data and summed Taylor remainder $O(x_0^{3/2})$ for a symmetric start. Reversal negates $w,I$ but preserves the upward section. Each orientation of a small symmetric datum reaches a strict interior point after one cycle; transverse section projection and $L_U>0$ give the claimed relative openness. The neighborhood is not uniform in $r$ or a claim about all data.

For either orientation the period errors and log-gain errors are summable by geometric convergence of $x_n,i_\infty-i_n$. The positive lower bound on $\mathcal T_{\rm ret}+\mathcal L_{\rm ret}/2$ yields $0<\nu_{\rm ret}<1$. Bounded within-cycle ratios extend the comparisons to all times: $a\asymp e^{-\nu_{\rm ret}\eta}$, remaining comoving time $\asymp a$, affine length $\asymp a^2$. Noncomoving timelike proper time satisfies $d\tau=a^2 d\eta/\sqrt{a^2+P_0^2}$ and thus has the latter order for $P_0\ne0$. The log derivative of $a/\tau_{\rm end}$ stays uniformly positive on short postminimum intervals, ruling out a positive equivalent. Optical size grows as stated. The line remains achronal but incomplete. Near the two simple crossings $v+1-w^2$ has opposite signs uniformly, so both null masses diverge. The derivative $(w/Z)_\eta=(v-2w^2)/Z$ gives the boundary plus positive bulk in the paper. **First** fix $N_0>2M_0/b_1$, **then** shrink the log gains; the last $N_0$ full returns outweigh the worst terminal boundary on every partial cycle. The negative running limit is not a signed Lebesgue value.

**Extension attack.** The invariant bracket in §6.10 is bounded below on the entire reference oval since $w^2=1$ forces $v^2=8r/3$; compactness transfers this to every small return. A first timelike exit would have to approach an end, ruling out $C^2$ but not $C^0$. I checked [24, §1.1, (1.1), Definitions 1.2–1.4 and Theorem 1.6](https://arxiv.org/html/2312.07443v2#S1.SS1) and [Proposition 2.1, (2.2)–(2.3)](https://arxiv.org/html/2312.07443v2#S2.E1). The latter needs a time-oriented globally hyperbolic $C^2$ interior with a Cauchy surface, not an already extended half-line. Any nonempty image boundary permits a smooth timelike last leg in some orientation by local timelike zigzags. Reverse time as necessary. The reversed graph chart has its open upper side in the original past of $t_0$ and the graph outside the image. Gluing that side alone to the prolonged product cannot double a limit point: a simultaneous product limit has $0<t\le t_0$ and would map to the excluded graph in the old Hausdorff extension. Points below it are not limits. The overlap is open with smooth transition and coinciding metrics; the vertical segment is timelike by the chart cone bound. This would give a past extension of a positive, smooth half-line scale with full simply connected dimension-three slices, $a\to0$, infinite conformal duration and $ae^\eta\to\infty$ throughout the end, exactly the forbidden case. Changing the upper integration limit to 1 costs a fixed factor. No proper-map, monotonicity, Milne or symmetric-extension assumption is needed.

## 4. Regime, tensor assignments and conditional crossings

At a turn put $z_T=p-U$. Then $m_rU>1/2$, $rU=1+2z_T+(z_T^2+d)/U$. Passing the scalar part at one forces $m_rE>5/6$, $-F_{\rm eff}>2/3$ and $m_r|A''|>5/9>|A|$, even at zero. A global first-rate bound propagates any scalar zero by Grönwall. At quartic centers the active amplitude and relative second cost are $6m_rU_b>3$ and $m_r(1+2d/U_b)>1$, giving variation length $\sigma/\sqrt{1+2d/U_b}$. The sharp optimizer costs $3m_r/K_r$ and more than $2m_r$; the mixed curve tends to $24/11,54/11$. Trapped maxima send both coefficients to $-\infty$, and successive turns have diverging scalar amplitude and relative second cost. On complete quartic orbits (18) bounds attained minima; central values are not proved lower floors. The $r=1,100$ grids, including $f\simeq-15.190$, are samples, not enclosures or global extrema.

For (22) the central minima are $(r-1)/K_r,-2\kappa$; original costs $6/K_r,8\kappa^2$. In the positive alternative split the scalar supremum costs $12\bar m\kappa\ge3$, central second cost $8\bar m\kappa^2>1$, and the mixed end costs at least $6/5$. Differentiating $Z_c$ gives the derivative extrema at $2/3,1$ in $Z_c$ and (not pointwise rates) $D_1=4\sqrt{\bar m\kappa}/(3\sqrt3)$, $D_2=2\bar m\kappa$. The endpoint lines in (26) meet at $t_B=4/(5+r)$; the fifth/third sech moment ratio $3/4$ gives (27) and the exact open window (28). The benchmark $r=1/3,\bar\beta=1/12$ has common floor $1/8$ and ratio $1/16$, versus gravity-only floor zero and reassigned ratio $3/4$. The alternative residual is never NEC here. The Einstein-fluid comparison solves $(\partial_{\tau_{\rm fl}}x_{\rm fl}^2)^2=4(x_{\rm fl}^4+x_{\rm fl}^2-b_{\rm fl})$; it has the §5 complete geometry but no nonzero active scale, both coefficients one. Independent zero-box radiation branches are not vacuum tests.

**Energy ledger.** Order NEC/WEC/DEC/SEC; `S` means saturated NEC, `N` failure somewhere, `?` not determined. These are global verdicts, not signs on every slice.

| Tensor or assignment | Verdict | Deciding check |
|:--|:--|:--|
| Positive cosmological residual or constant alone | SYYN | $\rho+3P=-2\rho$; zero constant SYYY |
| Original total, local, signed third (also unscaled third) | NNNN each | $-2E,-2E,-4rUE$ at a minimum in scaled units |
| Original signed first and unscaled first | NNNN | $-2(1+2rD)E<0$ somewhere on increasing positive $D$; asymmetric strip argument above |
| Matched total, negative radiation, residual, alternative local, local plus radiation, signed third | NNNN each | Negative null sum at the center or late by $D\to\kappa>0,E\downarrow0$ |
| Alternative signed first | NNNN if $\bar\alpha<0$ or if positive with $r>1/3$; SYYY at zero; YYYN otherwise | $4\bar\alpha E(\kappa-rE)$, $\rho+P\le2\rho$ on the passing branch, strong sum $-6\bar\alpha rE^2$ |
| Equal scalar $Q_s$; $Q_s+$ radiation; transferred square; residual against the assigned sum | YYYN; NNNN; NNNN; NNNN | $Q_s$ is positive radiation plus positive constant; assigned null sum $-4r(1-r)E^2$; square and residual fail late |
| Einstein comparison total and radiation; absent local correction | NNNN each; SYYY | $4C_{\rm rad}/(3a^4)<0$ |
| Independent absolute state stress | ???? | No such tensor specified |

**§6.9.** The improvement cancels the $\mathcal H\partial_\eta V_\chi$ and $\mathcal H^2V_\chi$ terms, leaving $V_\chi=T_\chi+J_\chi+L_\chi$. Compact-test positivity passes to differentiated diagonal minors by smooth approximation. Thus $|\partial_\eta V_\chi|\le2V_\chi$ bounds the variance on the finite conformal slab, while the central Wick increment is at least $b_\chi$ ($15/16$ at the benchmark), larger than even the net central derivative. Spatial invariance removes the diagonal Laplacian, not the individual slot Laplacians. The wave equations give $\partial_\eta^2 V_\chi=4T_\chi+2L_\chi$, hence $(\partial_\eta^2-4)V_\chi=-4J_\chi-2L_\chi<0$. Completing the other quadratic in (30) gives $2/u_\chi-2u_\chi>0$. The difference starts negative and ends positive after division by $Z_c$. A first outward stationary contact would be a strict local minimum, impossible from below; thereafter the outward derivative increases. Each zero is simple also in cosmic time. This checks the strengthened result, not absolute Wick calibration or arbitrary state differences.

## 5. Separate journal tests — **outside v8**

**R13v8E1 / A15.19l–o.** For fixed $r>3,d>0$ put $V_0=\sqrt{2B/k}$, $y=V_0\sqrt x$, $H_0=\sqrt{y_0^2+i_0^2}$, $H_n=\sqrt{y_n^2+i_n^2}$ (section radii, not Hubble rates), $a_1=k/2$. The rescaling makes the leading increments $(-a_1yi,a_1y^2)$. For either sign of $i$, $|\Delta\log H_n|\le C\Delta i$ since the cross terms cancel and $\Delta i\ge a_1y^2/2$. The first exit estimate includes the exit step; telescoping first on a fixed disk and then using $H_n=O(H_0)$ proves uniform control even for $y_0\ll|i_0|$. Summability of $y_n^2$ and a nonzero limiting modulus exclude zero limiting bias; negative limiting bias would make $y$ grow. Reversal changes the initial angle $\theta_0=\arctan(i_0/y_0)$ to its negative. The determinant estimate for $\Delta\theta$ has a factor $y$, essential near vertical directions. The cosmic clock is proportional to angle increments and the affine clock to bias increments. This confirms the claimed both-sign trap, total $2\pi J/(kV_0)$ limit independent of $d$, affine leading term $2C_aH_0/B$ and sine envelope **at minima only**. Dividing by the initial radius for unit initial energy can even make the total affine length diverge across the family when $|i_0|/y_0\to\infty$, never for a fixed member.

**R13v8M4 — stronger remainder from reversal (new analytical deduction).** Let $\mathcal P$ be the smooth section return in $(y,i)$ and $\mathcal R(y,i)=(y,-i)$. First returns, not arbitrary stopping times, give $\mathcal R\mathcal P\mathcal R=\mathcal P^{-1}$ near zero by (31). Extend $y$ by odd reflection in its update and even reflection in the bias update via (32). Write $H_n=H_s$ on a starting step. The quadratic part $Q=(-a_1yi,a_1y^2)$ changes sign under conjugation by $\mathcal R$; the cubic part is invariant by the factors $y,y^2$ and smooth dependence on $y^2,i$. Comparing inverses makes it $DQ\,Q/2$. Consequently
$$
 \Delta y=y[-a_1i+a_1^2(i^2-y^2)/2+O(H_s^3)],\qquad
 \Delta i=y^2[a_1-a_1^2 i+O(H_s^2)].
$$
Thus $\Delta(H_s^2)=O(y^2H_s^3)$ and the oriented angle increment is $a_1y[1-a_1 i/2+O(H_s^2)]$. Summing $|\Delta\log H_s|\le C H_s\Delta i$ improves $H_n/H_0$ to $1+O(H_0^2)$. For the two dimensionless elapsed clocks write a step as $y^j(c_j+e_j i+O(H_s^2))$, $j=1,2$, $c_1=J/V_0,c_2=C_a/V_0^2$. The elapsed time is identical on the reversed step starting at $(y_+,-i_+)$, forcing $e_j=-j a_1 c_j/2$. Division by $\Delta\theta$ and $\Delta i$, respectively, now has relative error $O(H_0^2)$ uniformly. This improves the total cosmic and minima-envelope errors to $O(H_0^2)$ and the total affine error to $O(H_0^3)$. No uniformity at $r=3$ or continuous rescaled-metric limit is used. Independently recheck before transfer.

**R13v8E2 / A15.17f–i.** On one side $P_\chi\ge b_\chi$ at a zero is sharp by the shifted constant spatial cosh; $V_\chi''\ge2L_\chi$ excludes simultaneous equality, while independent $e^\eta$ data add zero load and displace both zeros to the edge in the limit. For the symmetrized variance $W$ the two-by-two minor yields $WW''-(W')^2\ge2L_\chi W$ in conformal time. Since $W'>0$ outward, $((W')^2+4L_\chi W)/W^2$ increases weakly. Separation from the minimum gives $W/L_\chi\ge\cosh^2(\omega_\chi X_\chi)/\omega_\chi^2$ with $\omega_\chi=\sqrt{L_\chi/W(0)}$. The maximum of the two original values is at least this average. Minimization gives $\omega_\chi=\min(1,s_*/X_\chi)$, $s_*\tanh s_*=1$. At the first intersection the fixed minimizing profile has both roots there by (30); its later strict positivity in the sign test rules out any further intersection with the lower envelope.

I checked attainment without a square-integrable spatial mode: the regular radial eigenfunction $\sinh(\omega_\chi D_{\rm hyp})/(\omega_\chi\sinh D_{\rm hyp})$ has eigenvalue $\omega_\chi^2-1$ and diagonal gradient trace $1-\omega_\chi^2$. In the sphere pairing the exponents of the conformal weight at each argument sum to $(1+\omega_\chi)-2+(1-\omega_\chi)=0$. Positive-coefficient Gram expansions converge under an integrable bound: use the limiting kernel on nonnegative dot products and a constant otherwise. Rest-frame averaging gives the stated normalized radial function. At one use the constant directly. With time factor $\sqrt{L_\chi}\cosh(\omega_\chi\eta)/\omega_\chi$, $V_\chi-T_\chi-J_\chi=L_\chi$ identically. This is compact-test positivity, not a reference-state prescription.

**R13v8M5 — optimizer under the additional paper cuts (new).** The switch occurs at $b_*(r)=P_\chi(s_*)/\cosh^2s_*$, with spatial decay for $b_\chi>b_*$. With $\bar d\ge0$, $b_\chi\le b_{\max}=8(2-r)/(K_r(3-r))$. The threshold is increasing and this cap decreasing; they meet near $r=.689599$. More restrictively, in (28) the upper edge is $8/[3(3-r)]$ and the lower edge for $r<1/3$ is $4(1-r)/[K_r(3-r)]$. The latter decreases, and $b_*'$ exceeds even the upper-edge derivative since $4/(K_r^2\cosh^2s_*)>8/[3(3-r)^2]$ there and through $1/2$. At $1/5$ the threshold is below both edges; at $1/3$ above both (use $1.19<s_*<1.20$, $3.2<\cosh^2s_*<10/3$ and the alternating quadratic/quartic bounds on cosine). Thus **within the joint window** only the decaying optimizer occurs below the first intersection, both regimes are available in between, and only the constant optimizer above the second. Sampled transition ratios $.232974,.260790$ are not interval enclosures. The journal's second example at $r=1/3,\bar\beta=1$ has $\bar d=3/16$ but is outside (28), as it may be.

## 6. Source comparison and physical limits

I opened the following primary passages, retaining paper numbers. These checks concern printed equations, not claims of priority.

* [1, published p. 083530-2, theorem, n. 1, (6)](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext#page=2) and [v2 p. 2](https://arxiv.org/pdf/2510.13971v2#page=2) use nonstatic null-complete bounded-invariant models. [2, (2.1)–(2.6), Theorem 1, (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=5) uses complete slices and independent endpoints; its liminf is not absolute convergence. [8, Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2) asks for self-consistency.
* [5, pp. 9,14–16, (2.13a,b), (2.14e), (4.1)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9) and [10, pp. 7,14–18, (2.3)–(2.5), (3.8), (3.12)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7) have the same expanded first and opposite third; compare the opposite inverse-variation prefactors. The first is a closed-state comparison, the second divides by $\dot a$ at (3.8); its radiation sign changes between (3.12) and (3.14). Direct substitution at fixed $X_0=\Lambda/3$ gives $H^2=a^{-2}+X_0+\beta X_0^2>0$ perturbatively; no bounce survives this test. Compare [15, p. 3730, §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) on perturbative selection, [16, (6)–(9),(15a)](https://arxiv.org/pdf/0708.0411v2#page=3) on positive derivative, opposite scalar sign and no Euler term.
* [6, (1)–(2),(7),(23)](https://arxiv.org/pdf/1301.5002v3#page=7) removes the box term; its bracket is twice the raised third. [7, (1.1), after (3.24), App. C.3 after (C.31), (C.32)](https://arxiv.org/pdf/1603.03771v2#page=37) needs $c_4=\pi^4C_T/40>0$ as well as the ratio; retain parity, unitarity, uniqueness and the finite-charge/clustering qualification for higher-spin structures. [14, pp. 6–8 n. 2, (2.3)–(2.15), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) has Euclidean positive signature, closed continuation and a reciprocal in (2.14) inconsistent with expanding (2.15); use conservation directly.
* In $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, multiply physical stress by $8\pi G_N$. The counts in [14] and [5] give $(\alpha,\beta)=\ell_P^2(n_s+6n_D+\chi_{\rm vec}n_v,N_E)/(360\pi)+(-96\pi G_N\zeta,0)$, $N_E=n_s+11n_D+62n_v$ (real, Dirac, Maxwell; half Dirac per Weyl/Majorana), $\chi_{\rm vec}=-18$ point splitting/zeta or $+12$ dimensional. Full Lorentzian $+\zeta\int\sqrt{-g}R^2$ gives $+2\zeta H^{(1)}$ by inverse variation, half for half, $\zeta_E=-\zeta$ by the two Wick factors. No ordinary list gives the required Euler sign. Even magnitude matching gives $\sigma/\ell_P=\sqrt{N_E/(360\pi r)}$, $\ell_P^2(|R_b|,\Lambda)=(2160\pi rU_b,1080\pi rd)/N_E$ (unit tuned list: $.0297$, curvature $\sim6786$). Alternative $\ell_P^2 H_\infty^2=180\pi/[N_E(1-\widetilde\alpha/\widetilde\beta)]$, e.g. $9\pi/4$ for one $-18$ Maxwell. Large counts do not improve the active tests.
* [3, scan pp. 10–11, (1)–(6),(8),(10),(12)–(15),(18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2) removes fourth derivatives, uses $+---$ and Milne expansion. The spinor prefactor in (8) remains suspect; use (12), not an emendation. [18, (65),(74),(83)–(84)](https://arxiv.org/pdf/2110.06662v2#page=12) and [19, (6)–(8)](https://arxiv.org/pdf/1406.3360v2#page=4) give the Milne difference $-1/(480\pi^2a^4)$ per real conformal scalar, not absolute bounce stress. Scalar and spinor costs $6,51/11$ and positive mixtures miss the strict $480/49$ comparison in (28); the zero-box scalar coincidence requires $r=3-2\sqrt2$ and **added** $3/(4\widetilde\beta)$. [20, (16),(21)–(26), pp. 7–10](https://arxiv.org/pdf/2205.01619v3#page=9) supports the specific negative-matter positive-constant case on p. 9, not the broad p. 10 sentence. [21, pp. 3–5 n. 2, (6)–(9), after (14)](https://arxiv.org/pdf/0708.2450v2#page=4) has positive timelike norm, $-G_{ab}$ in its convention and a difference relative to a fixed Hadamard reference.
* [22 v1 §3.1](https://arxiv.org/html/2502.02281v1#S3.SS1) and [v2 §4.1](https://arxiv.org/html/2502.02281v2#S4.SS1), (8)–(10),(13)–(21): at unit lapse, $k_{\rm slice}=-1,M_P^2=1/G_N$, no running or gauge forcing, $\alpha=8\pi G_N c_{\rm an},\beta=-16\pi G_N b_{\rm an}$. Expanding the gravitational trace gives (29). The density cross coefficient is $-6(2b_{\rm an}+c_{\rm an})H^2/a^2$; completing squares adds $3(2b_{\rm an}-c_{\rm an})/a^4$, so zero extra load needs $\rho_{r0}=12(c_{\rm an}-2b_{\rm an})$. Applying $\partial_t+4H$ kills that offset and yields **minus** $HT_j$ from (20), versus plus in (18). [23 v2 pp. 6–8](https://arxiv.org/pdf/2012.10554v2#page=7) and [journal pp. 5–6](https://inspirehep.net/files/26a6c50eda60a68ddd4797b3d57fda63#page=5), (16)–(26): substituting $a_{\eta\eta}/a^3=2H^2+\dot H$ gives the opposite traces, consistent with $\rho-3P$. The $2k$ in the first line of (24) produces $12kb_{\rm an}$, not the last line's $6kb_{\rm an}$; this cannot be hidden in a constant radiation offset. No quarter in (25).
* **Unchecked:** APS returned 401 for [12], [17] original, [4], [10] journal and [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712); [11] and [22] book endpoints yielded HTML, [13] 403. [17, erratum p. 2695, lower notice](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) changes the lower limit at (3.3) and addresses finite **probability** for the symmetric asymptotically classical solution at its ratio above three, not an identified version of our threshold. No priority conclusion.

## 7. Formal boundary and individual dispositions

I fetched all nine [public snapshot files](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) anonymously. Their SHA-256 values matched the checkout, the seven [checksum entries](../proofs/anec-m2gh-u3-all/SHA256SUMS) and corresponding [receipt map](../proofs/anec-m2gh-u3-all/receipts.json) where applicable. Receipt file `436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe`. Lean 4.35.0, `Statements` imports Mathlib; [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) disables both implicit options. Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` agrees across Lake, resolved [manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) and export HEAD despite input tag `v4.35.0`; [upstream](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) agrees on all eight transitive revisions and the upstream toolchain matches. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) targets only `MasterConjecture.m2gh_open_neg_all`, nanoda on, permits `Classical.choice`, `Quot.sound`, `propext`.

* [Challenge](../proofs/anec-m2gh-u3-all/Challenge.lean) `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`: 18–64 signs and contractions; 103–134 affine real line, nowhere-zero null velocity, absolutely continuous competitors and total contraction; 158–191 chart signature, conservation, all components and separate integrability; 199–237,245–271 positive **domain** factor and smooth map, conserved residual null/causal tests, both bounded-time endpoints, weak law plus existential nonnegative constant. Specification, not proof.
* [Main](../proofs/anec-m2gh-u3-all/src/Main.lean) `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`: first 272 lines agree. 746–747,1805–1815,1938–1973,2035–2044,2744ff,2863–2867,2961–2977,2984ff,3060–3103 give the open metric, integrability and negativity, tuned estimates and actual existence, residual components, all-component lift and chosen $3r/\sigma^2$ with sufficient floor $\sigma e^{-c}$. Challenge 279–282 and Main 3162–3183 agree: **three separately quantified chart negations**, not parity, (4), spacetime extension, free $d$, sharp bounds, (30)–(32), journal extensions or a field interpretation.
* Reported 12 Dec 2026 UTC lock 04:21:22 → submission 181 at 04:22:32 (historical record, not timestamps in the receipt file) → plain 141 finished 04:24:15 and paranoid 142 at 04:31:15, accepted exit zero on both hashes; both report nanoda and lean-default, 142 adds leanchecker-paranoid, lean4lean, con-leche, con-ron. [Public history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/open-vacuum-bounce.md) and raw hashes: v1 `1e4a20e6` with report 1, then 2/3, [both proof paths](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) first at 09:11:40, v2 `2961811d`, then `6b332b04` 4/5 → `271442bb` 6/7 → `5cce8daa` 8/9 → `cb5e0e4a` 10/11 → `d7e0f38b` 12/13. I checked these thirteen public report hashes against local files. Public response ended at v7 `b4031ad3e4e1`; v8 here is local. [Export limits](../proofs.md#L46-L55): unsigned extracts, manifest warning, historical cache, raw logs and ordered pre-export edits internal-only or absent, **not replayable from this bundle**. No proof job or clean replay.

**v7 requests on v8.** “Met” refers only to the identified change, not release.

| Request | Disposition |
|:--|:--|
| R13v7M1 / A15.18f | Met §6.10: wrong-way skew forces a second turn, even at equality. |
| R13v7M2 / A15.17d | Met §6.9: finite slab and covariance minor remove the extra decay assumption. |
| R13v7M3 / A15.19f | Met: strict open image, not a proper map; both time directions. |
| R13v7M4 / A15.19h | Met: arbitrary running truncation by fixed block before shrinking. |
| R13v7M5 | Partial: correct comparison locations, stale method; M3 above. |
| R13v7P1 | Met: uniform curvature divergence plus first-exit argument, not a subsequence test. |
| R13v7P2 / A15.19g | Met: two divergent masses distinguished from improper limit. |
| R13v7P3 / A15.17d–e | Met: explicit bisolution, invariant diagonal and positivity; simple roots, not a measured coupling. |
| R13v7P4 / A15.20–20a | Met for the named editions: radiation offset and differing (24); clarify zero box per M2. |
| R13v7P5 | Partial: signed split, samples and attainment transferred; version repair still due. |
| R13v7E1 / A15.19–19e | Met analytically: transverse map, sign, trap, rate, finite clocks and two strict entries. |
| R13v7E2 / A15.19i–k | Met analytically: all-time optical bound, no equivalent, localized half-line theorem. |
| R13v7E3 / A15.20b–c | Met: expanded trace and off-shell conservation comparison; book unchecked. |

**Inherited items, grouped by the calculation rechecked.**

* R13a isotropy and geodesic flow met §5; b Taylor/parity met §4; b.1 identity met §§2,5,7; c published citation met [1]; d/R1 partial above; e prescribed positive constant met §6.1. S04a (.1,.4,.5) equation, regime and inextendibility credit met; b (.2) tuned distinction met; c (.3) displaced openness met; d (.6, 029) heading and bar repair met.
* R13M1/A04-M1 and v3M4 (A15.4–5): derivative, mixed and scalar-zero distinctions met. R13P1/A04-P1 (A15.6,.6a): fixed constants, changed constant and reduction met. R13P2/A04-P2 (A15.1): floors versus samples met. v3M1/.2 and v3M2/.3: equivalent and three-turn test met. v3M3/P4, v3P3, v4M1/M1a/M1b/M2 and v4P6: Euclidean bridge, action sign, expanded variations, conservation, notation and two-point sign met. v3P5/A04-P5, v6P4, R23v2P4/v3E4/v3E15/v4E8/v5E11/v6E12: partial per M3.
* v4P7/E1, v5M1 (A15.7,.11–11e): all-ratio symmetric proof supersedes restricted bound. v4E2 (.8,.8a) mixed curve met; E3 (.9) sign-test replacement met; E4/E5 and v5M2 (.10,.10a) classification, converse and flank zeros met; E6 (.10b–d) density versus trace met. v5E1 (.12–12b) common floor and window met subject to M1. A15.18–18e: comparisons, equality cases, finite turns, changing signs and open neighborhood met.
* v4L1/v5L1 (.13a): subtraction and scan warning met; authoritative spinor reading open. v5P1 (.13,.13c–d) mixtures, constant and shift met; P2 (.14–14b) Planck and derivative scales met; P3 (.13b) two-prescription gap met; P4 higher-spin caveat met. v6L1/L1a (A06d.8) Einstein precedent met. v5E2/E2a, v6E1/P3 (A06d–.6b): decline transfer of separate fixed-radius, fixed-load, correction and cut results; negative residual null sum suffices here. A15.15–15b, .16 and .17–17a: conditional additions and algebra only. v6P1 (.17b/A06d.7) distinction met, absolute calibration open; v6P2 (.17c) caveat met, smeared total fluctuations and response open.
* R2/S10b/.6 units met; R3/S10.1 no joint witness here, general question open; R4/R6 sibling cuts inapplicable; R5 tensor ledger met; R7/S10a/.2 retain as archive companion; R9/S10c/.3/.10 cosmology not propulsion or pipeline, P05 separate. S10d/.7 and e/.8 distinct diagnostics, notation and citations met locally. S11a/.1/S10.9 primary gaps open; S11b/.2 direct comparisons met; .1 journal sign open; .2a–c decline importing the unused second tensor or separate 1992 dictionary; .2d–e no finite-lapse inference; .3–4 no transfer from flat linearization or closed state constants. No sibling request closed.
* S12a/S10.5: this correctness role and attached run only; require separate relevance review of identical bytes. S12b/S10.4: reduction and public chronology supplied, historical materials and independent pinned replay open. **R8/S12c: hold for documented independent human QFT-on-curved-spacetime specialist review before submission.** This is agent work, not peer review.

## 8. Independent runnable calculation

Command: `bun -` with the following block on standard input. I ran these self-contained blocks in isolated Bun JavaScript evaluation, no repository code or imported packages. First block: $\sigma=1$, orthonormal frame of (3), `u` is $1/a$, `[e0,ei]=-h ei`, `[e1,ej]=-u ej` for transverse $j$. Koszul connection, noncoordinate curvature (including the bracket), scalar Hessian from the differentiated trace, free jets through $j=q'$. `W,V,Q,J` in code are $w/z_a,v/z_a^2,w_{\eta\eta}/z_a^3,w_{\eta\eta\eta}/z_a^4$; `I3` is $3I/z_a^3$. Compare (7), (31) with $L$ replacing $d$, and the off-shell derivative in (20). Integer comparisons after clearing factors, not an ODE sample. Second block: floating-point periodic quadrature at $r=4$ with root midpoint perturbation and centered Richardson estimate, then bisection; **diagnostics**, not interval bounds or Lean.

```js
{
const ix=[0,1,2,3],sg=[-1,1,1,1],sum=f=>ix.reduce((z,a)=>z+f(a),0)
function eq(x,y){if(x!==y)throw Error(`${x} != ${y}`)}
function C(a,b,c,H,u){return a<b?(b===c?(a===0?-H:a===1?-u:0):0):a===b?0:-C(b,a,c,H,u)}
function G(a,b,c,H,u){return (C(a,b,c,H,u)-sg[a]*sg[c]*C(b,c,a,H,u)+sg[b]*sg[c]*C(c,a,b,H,u))/2}
let frames=0,jets=0
for(const h of [-2,-1,0,1,2])for(const p of [-1,0,2])for(const u of [1,2,3]){
 const U=u*u,D=h*h-U,E=p+U,A=2*D+E
 const g=(a,b,c)=>G(a,b,c,h,u), dg=(a,b,c,d)=>a?0:G(b,c,d,p,-h*u)
 const R=(a,b,c,d)=>dg(a,b,c,d)-dg(b,a,c,d)+sum(m=>g(b,c,m)*g(a,m,d)-g(a,c,m)*g(b,m,d)-C(a,b,m,h,u)*g(m,c,d))
 const B=(a,b)=>sum(m=>R(m,b,a,m)),tr=sum(a=>sg[a]*B(a,a)),sq=sum(a=>sum(b=>sg[a]*sg[b]*B(a,b)**2))
 eq(tr,6*A);eq(sum(a=>sum(b=>sum(c=>sum(d=>sg[a]*sg[b]*sg[c]*sg[d]*R(a,b,c,d)**2)))),12*(D**2+(D+E)**2));frames++
 for(const q of [-2,1])for(const j of [0,3])for(const r of [1,3,4]){
  const dA=4*h*p+q+2*h*U,ddA=j+4*p*p+4*h*q+2*p*U-4*h*h*U
  const Hess=(a,b)=>6*((a||b?0:ddA)-g(a,b,0)*dA),box=sum(a=>sg[a]*Hess(a,a))
  const L=D+r*D*D+U*U+2*U*h*h+6*h*h*p+2*h*q-p*p
  const F=-(1+2*r*D)*E-3*h*q-6*p*p-2*p*U+2*h*h*U+2*U*U
  for(const a of ix)for(const b of ix){
   const m=a===b?sg[a]:0, e=B(a,b)-m*tr/2
   const t=2*Hess(a,b)-2*m*box+m*tr*tr/2-2*tr*B(a,b)
   const v=sum(c=>sg[c]*B(a,c)*B(c,b))-2*tr*B(a,b)/3+m*(tr*tr/4-sq/2)
   eq(6*e-t-6*r*v,a!==b?0:a?-18*L-12*(j-F):18*L)
  }
  const W=h,V=p+h*h,Q=q+4*h*p+2*h**3,J=j+7*h*q+4*p*p+18*h*h*p+6*h**4
  const M=2*(r-1)*U-1, I3=3*(Q-M*W)+2*(r-3)*W**3
  eq(3*V*V,3*((1+r)*U*U-U-L+M*W*W)-(r-3)*W**4+2*I3*W)
  eq(J-M*V+2*W*W+2*(r-3)*W*W*V,2*L+j-F+U+W*W)
  jets++
 }
}
console.log(frames,jets,16*jets)
}
{
const {PI,sin,cos,sqrt,exp,atan,cosh,tanh,min}=Math
const fmt=(...a)=>console.log(a.map(v=>v.toPrecision(9)).join(' '))
const c=1/3,A=6,K=5
for(const n of [512,2048]){
 function oval(m){
  const t=A/c-4*m*m,z=(t+sqrt(t*t+4*K/c))/2,l=sqrt(z+m*m),b=K/(c*z)-m*m
  let gain=0,J=0,Ca=0,B=0
  for(let j=0;j<n;j++){
   const a=2*PI*j/n,w=m+l*sin(a),dt=2*PI/n/sqrt(c*(b+(w+m)**2))
   gain+=2*w*dt
   if(!m){
    const R=exp((atan(l/sqrt(b))-atan(l*cos(a)/sqrt(b+w*w)))/sqrt(c))
    J+=R*dt;Ca+=R*R*dt;B+=R*R*(1+w*w)*dt
   }
  }
  return [gain,m*c*(l*l+b),J,Ca,B]
 }
 const [, ,J,Ca,B]=oval(0),f=m=>{const [a,i]=oval(m),[b]=oval(-m);return (b-a)/(2*i)}
 const k=(4*f(.0005)-f(.001))/3
 fmt(k,J,Ca,B,2*PI*J/sqrt(2*k*B),2*Ca/B)
}
function zero(f,l,u){if(!(f(l)<0&&f(u)>0))throw Error();for(let j=0;j<60;j++){const m=(l+u)/2;if(f(m)>0)u=m;else l=m}return (l+u)/2}
const s=zero(x=>x*tanh(x)-1,0,2),P=(r,x)=>3/cos(x*sqrt((1+r)/(3-r)))**2-4/(1+r)
const b=(r,t)=>8*(t+r)/((1+r)*(3-r)),om=x=>min(1,s/x)
for(const t of [1/12,1]){
 const r=1/3,H=x=>P(r,x)/b(r,t),X=zero(x=>H(x)-(cosh(x*om(x))/om(x))**2,0,2)
 fmt(zero(x=>H(x)-1,0,2),X,om(X))
}
fmt(s,zero(r=>P(r,s)/cosh(s)**2-b(r,2*(1-r)),0,1))
const star=r=>P(r,s)/cosh(s)**2
fmt(star(.2),star(1/3),zero(r=>star(r)-b(r,(1-3*r)/2),.2,1/3),zero(r=>star(r)-b(r,(1-2*r)/3),.2,1/3))
}
```

Observed output, in order: frame/jet/component counts; $k,J,C_a,B$ and total cosmic/affine leading coefficients at two meshes; earliest individual and minimax crossing and minimizing frequency at the two loads; $s_*$ and nonnegative-constant switch; two threshold values and the two joint-window switches.

```text
45 540 8640
0.433677521 167.260042 13956.9843 36000.0355 5.94733155 0.775387250
0.433677521 167.260042 13956.9843 36000.0355 5.94733155 0.775387250
0.720880767 1.01418320 1.00000000
1.11072073 1.69406767 0.708164532
1.19967864 0.689599195
0.813734172 1.17827019 0.232974025 0.260789862
```
