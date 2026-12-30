# R17 / A08e v7 · correctness review

<!-- review: correctness 75eba34d03431dbd61aa77ce923af6c3e2969676a9f0a5bd61e34e47b9962a63 -->

**Abstract — JetCheckSeven, independent correctness agent. Retain the mathematical companion; hold external submission.** I independently hashed [v7](lorentz-jet-rigidity.md) to the exact SHA-256 above. I found no failed implication in the fixed, unreduced residual model with a single positive transported profile, pointwise sign and **two** infinite affine ends of one variable-argument chord in the chart. The recorded jet target stops at $3/11$. The unconditional analytical range reaches $429/743$; the $94/125$ argument needs the stated extra end hypothesis for nonzero Euler coefficient. Mixed products at $3/4$ have integral $-\infty$. With **zero box coefficient** the uncapped selected upper mean is at most $-1/(8\beta^2)$ for nonconstant data; costs $1,3/2$ distinguish proper from full argument images, and negative-sign residual WEC/DEC raise the proper thresholds to $2,4$. None of these numbers asserts small Planck curvature, small derivatives, a state or a general ANEC result. I also checked **separate** A08e.49–54, including the stronger $-2/\beta^2$ mean under the additional pressure condition; these are not v7 or receipt claims. Two wording qualifications below, no claim of optimal mixed cutoff. This is neither peer review nor human sign-off.

**Evidence boundary.** I used [S requests](../../logs/002-six-draft-review.md) `4003a69e8c58`, [R requests](../../logs/003-review-requests.md) `f7b883ed0645`, [number mapping](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L84), historical R17 reports, [29 December](../../logs/20261229T090002Z.md#lorentz-jet-review) `39a3cb959859`, and especially [10](lorentz-jet-rigidity.review10.md) `52ac81125db9e482f4ff8bb935b49ad60bf1269f81ffeae9c8c0c1bbc7cdb27a` and [11](lorentz-jet-rigidity.review11.md) `b913fdd440fb6f33caf23089c48d968ec007119ffa7036566681821c94bd339c` on **v6**, not v7. The original evidence tree's manuscript is v6 `4dbeffcb87f9b21326572783b770375a5d5ab5b0f80dd27e9d27003810fa9e98`. The [05:00](../../logs/20261230T050002Z.md) and [06:00](../../logs/20261230T060002Z.md) evidence hashes agree in the two trees: `8d56a596c326153a2f57f617963e9a4766fecc5ddafb4fe7b36a3996656dbd7c` and `9cec53d71298e774bd2cdfa4baca4f94bb1cc7891635910a350794782f24d93a`. The separate [20:00 journal](../../logs/20261230T200002Z.md) evidence is restricted to the first **8,599 bytes** `1a7a3edea3242654637c0f4fe818dc4e04e9052dea746fc13b590802a981301d` and the **1,769 bytes** starting at the LF before “## A sharp mean without a spectral cap” `94000fb7be239eaf8a90fca43e23f83140772985d8dad30d77d6bfbe74583f9a` (both independently matched). Hashes are SHA-256 or indicated prefixes. Equation numbers refer to v7 unless prefixed by a source number. The numbered primary-source list below follows v7 through [13].

| Notation | Meaning here |
|---|---|
| $q,Q,\ell,D,p,p_j,H,U,w$ | Argument (oriented where indicated), transported argument, normalized affine parameter, argument derivative, inverse conformal factor, argument jets, $p^2,pp_1,qU/H$; $w$ is **slope**, not product sign |
| $m,X,R,u,v,N,\theta,\kappa,T$ | (1), (4); $\theta=-U$, $\kappa=2p^3p_2$, $T=HN$ |
| $\alpha,\beta,c,D_*,f,F$ | Box and Euler coefficients, spectral ceiling, maximum absolute coefficient, $1-\alpha R/3,f-8\beta m$ |
| $g,\eta,J_x,G,T^Q,E,H^{(1)},H^{(3)}$ | Metric, flat metric, flat-lowered position dyad, Einstein tensor, local model, residual, two tensors of (8) |
| $W,Z,Y,\sigma,e,h,y,z,t,d,\nu,e_d,h_d,Y_d,B_c$ | (6)–(7e); $t=\beta\theta/f$, $B_c=c/(1-c/3)$ |
| $\Phi,\Psi_s,g_s,V_0,M_d,V_d$ | Original flux, corrected flux, slope weight, $\beta U/c,\beta m/f,\beta U/f$ where defined |
| $L,K,\epsilon_q,C_s,\epsilon,\zeta,\ell_P$ | Example length, $L^{-2}$, sign of physical argument on a product, traceless constant, joint tolerance, finite-action coefficient, Planck length |
| $b_E,\mu_E,d_r,d_t,\rho_E,P_E$ | $1/(8\lvert\beta\rvert)$, oriented lower bound on $m$, positive-sign radial/tangent entries, physical density and pressure |
| $P_a,I_a,J_a,C_a,D_a,Q_q,Q_{\rm grav},\mathcal T$ | Smooth cumulative mass, first truncated moment, $-pp''$ in transition, two tail constants and three split tensors of §3.6 |
| $J_*,m_+,s_*,a,\phi,B_*,A_c$ | Oval invariant, upper turning value, half log argument in fixed units, warp, canonical field, $-\kappa/2$, clipped primitive |
| $\alpha_{GB},C_{GB},\omega_{GB},\mathscr H,t_{\rm cos},\lambda_{\rm FRW}$ | [16] coupling, dark-radiation parameter, equation-of-state ratio, cosmic Hubble rate, proper cosmic time, open-chart photon clock |

Primes and dots denote $D$ and $d/d\ell$ unless the argument of the differentiated function is written explicitly. In the Euler pressure calculations I first reflect the argument for negative physical sign and then measure length in $\sqrt{8|\beta|}$, as in §3.6. This is not a time orientation convention for physical observers.

## 1. Dispositions and objections

- **R17v6M1 — met.** Source variation is now $T^{\rm src}_{ab}$, not the contraction $T$. The key includes the coefficient ratio. **R17v6L1 — textual change met, visual check open.** In both targeted inequalities `markdown_it` CommonMark preserves the explicit `\cdot` between the two factors with neither spurious link nor comma. I found no local TeX math renderer; this is not visual verification of final typesetting.
- **R17v6E1 — accept the transferred mathematics only.** The retuned exponent, coefficient-weighted expansion, fixed versus shifted products and scope of the shifted throat comparison survive (§§2,4 below). Nonuniqueness of a shift does not establish admissible boundary data. **E2 — met conditionally**, including finite endpoints, reflection, slope joins and the actual improper-integral dichotomy (§2). Not a global improvement over the product obstruction.
- **R17v6E3 — accept analytically** after checking .39–45, .43a, .44a–b, .45a–b, the additional geodesic continuation and the sign of the gravitational term (§3). **E4 — accept analytically** after independently examining .46–48, including pressure saturation, the causal swap and first contact. The two earlier journal checks did not cover E4. **R17v7E1 — separate** .54 checked in §5; no transfer of v7 review to a later integrated text.
- **New clarification C1, §3.6.** The derivative witness “at time zero” at $q=4/3$ uses the positive-sign chart. For the reflection $q_{\rm phys}=-4/3$ is timelike: use zero spatial position and coordinate time $\pm\sqrt{4/3}$ instead. The same unsigned component lower bound then holds. This matters if the sentence is read for both signs. **C2, abstract/§3.5.** “On proper argument intervals” means an infimum over the class of proper images, not attainment for each prescribed subinterval. At cost one the image must be exactly the oriented positive half-axis; a bounded image cannot even support the required nonconstant Euler tail. Consider making this explicit in the abstract. Neither point changes the theorem.
- **R17a, R7, S10a/2, R9, S10c/3/10 — retain as a companion.** [Flat v7](flat-frw-rigidity.md) `a16904c0e7394bc586535147a11c545895bda8b1d0515f5e4a49453465a5dba8` needs the full flat FRW chart, global residual NEC and an in-chart complete geodesic. Its $9/11$ or positive-coefficient-factor test and zero-box staticity do not transfer: the Hubble correction and single coefficient differ from (5), with $h-e=-8\beta X/f$ here. No second classification, warp-drive, pipeline or priority claim. **R17b**: analogy supported, splitting declined (§6).
- **R17v5M1–3, P1, L1, S10e/8 — met to the textual extent above.** The abstract bounds only $|\beta\theta|$; the key separates exponent, coercivity, sphere point and test field; the proof limit is not stated as sharp. **R17v5P2, S01d**: fixed split explicit; a projection inequality gives no norm bound. **R17v5M4/P3, A08e-P5, R24e/v3E12/v4E5/v5E8:** [Track B v6](non-frw-anec-counterexamples.md) `27b568b424d14708008a7add9dfd10c979bb311f8de6525554726021dec29160`, abstract, §1.3, §6.1 and Appendix A distinguish $3/11$, the half proof, R17 **v6** through $15/26$ and a separate $3/4$ with whole-line $L^1$ total. Its $Q,D$ are our $T^Q,E$; $U=-\theta_L$ gives the **difference** in (7e). Its §6.2 scalar-component $10^{-2}$ at both orders differs from v7's joint norms. No sibling review or inherited verdict.
- **R17v5E1**: keep signed-ratio and extra endpoint variants separate; not needed for this proof. **R17v4E3/v5E2**: changed throat boundary freedom does not give a competing witness in (8). **R17v5E3, R17v3C2/L1, A08e-P3/P4, S11b/b.2/S10.9**: narrow comparisons supported in §6, not an order-reduction argument. R1, R8, S11a and S12 gate decisions below. Other papers' requests are not closed here.

## 2. Attack on the bounds

**R17c/c.1, R17v3E1–2.** $D=p^{-2}d/d\ell$ works locally because $p>0$. No onto premise or integration of the last jet. Independently, $Dm=(p-2qp_1)p_2$ gives $\theta\dot m=-m\kappa/2+X\theta^2$. Subtracting $D(HDf)$ from $2Fpp_2$ gives (1); the $p_4$ coefficient vanishes at $Q=0$, so division by it there would be invalid. The derivative of $-8\beta m\theta$ cancels $-8\beta m\kappa$ and gives the $8\beta(m-X)\theta^2$ correction. In (7) $|e|\le2/5, |h|\le1$ suffice. At a negative value the nonincreasing quotient would force its reciprocal through zero on the right; a positive value fails on the left. Allowing $p=0$ admits the spurious constant zero profile with $p_1=1$.

At $9/20$ the crude determinant lower bound is $32/289$. The four (7a) determinants in print order are reproduced below. At half only $y=-z=3/5$ loses rank. In the strip about $Q/H=0$ the derivative has fixed sign and magnitude at least $1/2$ per component; all visits cross zero, hence at most one. Off this strip (7b) bounds $\theta,\dot\theta,\dot m$. A nonzero monotone tail cannot escape to infinity because $\log f$ is bounded. Then $\sigma$ is bounded, $X$ Lipschitz for $\alpha\ne0$, and the finite limit of $Y$ gives uniform continuity of the quadratic form. Primitive comparison and disjoint intervals force decay without integrating $p_4$. Any nonzero limiting quotient would now require $f=5/6,\sigma\to0$, unique nonzero $\theta$ limit and $\beta(m+X)\to-1/24$. The bounded reciprocal $H/Q=-\theta^2/(m+\theta)$ then has a finite limit; the two convergent derivatives in (7b) must vanish there and force $m+X\to0$. Zero coefficients avoid the corner.

**R17v4E1–2, .30–.33.** Integrate $(U/q)'=(X-m)/q^2$ outward on each side. A nonzero limiting ratio at infinity makes $H/q^2$ approach the same value, violating positivity or affine divergence. At finite nonzero outer endpoints bounded slope forces $H\to0$, then $qU^2=H(U-m)$ forces $U\to0$. This gives $|\beta U|\le5c/12$ without bounding the profile. Above half slope the increasing normalized square $|\beta|H/(c|q|)$ cannot end at a finite outer zero. If there is no hit it stays bounded by $5/6$ and its logarithmic derivative $2w-1$ has a sequence tending to zero; the $m$ bound gives limiting square at most $2/3$. Differentiating the reciprocal minus $12(w-1/2)^2$ in log radius gives the nonpositive derivative in §2. The resulting denominator $12w^2-12w+9/2$ gives the first optimum at $\sqrt{3/8}$; both signed quadratic discriminants for the other clip are negative. Below half slope use $1/3+1/12$. At $c=0$ the coarse estimate suffices for $\beta\ne0$; at $\beta=0$ no bare expansion bound follows (remove sign and use $2+\sin(q^2)$).

The derivative of $(Q\theta/H)\theta^2$ is $(m+2\theta-3X)\theta^2$. At $d=3$ I obtain $e_d=5(3y-z)/24-3t$, $h_d=y/2-z/12-6t$. All triples of signed faces give **12** feasible vertices. Minimum determinants in order $(B_c,\nu)=(5/7,12/5),(143/200,12/5),(143/200,73/30)$ are $29279/12250000$, $-749997529/250000000000$, $259202907551/144000000000000$. The middle failure is a box test, not a counterexample. Positive pivot and trace below seven give a uniform floor where the determinants pass, by convexity of the **matrix**. The bounded reweighting then admits the same reciprocal comparison. Pre-rigidity lower bounds $(f,F)$ at $3/11,1/2,15/26,429/743$ are respectively $(10/11,6/11),(5/6,1/6),(21/26,1/26),(600/743,28/743)$; they are not claimed optimal. No minimum nonzero coupling; on rigid solutions both factors are one.

**Selected end, .34–38 including .34a.** With finite spectral cut and $\beta\ne0$, $\int\kappa=2\Delta U-2\int U^2$ and bounded $U$ imply that failure to diverge to $-\infty$ requires $U\in L^2$ on that end. Bounded slope gives bounded $H/|q|$ even at a finite endpoint zero, since $H$ tends to zero there. Thus $\dot U=U^2+(H/q)X$ is bounded on the tail; square integrability forces $U\to0$ and hence ordinary convergence (not absolute convergence by this reasoning). Averaging $H'=2U$ gives sublinear growth at an infinite argument end. Conversely the rate alone implies $U\to0$ there by $qU^2=H(U-m)$; square integrability is not needed for the flux proof. The end is selected by increasing $Q$ for positive sign, decreasing for negative, integrating with **positive measure**. Two complete affine ends are still essential.

I get $D\Phi=HN+[6-2\alpha R-\beta(4u-2v)]U^2$, not strict at $3/4$ on the relaxed box. For the new correction, $H Dw=v/12$ and $qDU=U+X-m$ give the term $-w g_s' z_0/12$ in the scaled bracket without dividing by $U$. Slopes match at $0,3/5,13/20$; final value $1637/2500$. Holding $V_0$ fixed when comparing to the corner leaves coefficients at least $3,1$ for $1-y_0,1+z_0$. Below zero $V_0\le1/6$. Up to $11/20$ the exact controls below prove positivity after subtracting $11/500$ and multiplying by $1-w$; the slightly larger last interval works too. From there to $3/5$ the clip $371/1000$ gives at least $1479509/60000000$. To one the slack $4-24(2/5)(371/1000)$ more than absorbs the loss $0.234(4/5)$; above one use either $V_0\le0$ or slack above four. Thus the slope-flux coefficient is at least $17/31250$.

Flipping argument, odd jets, affine direction and **both** coefficients negates $\Psi_s$ but preserves sign, slope and the selected-end rule. A positive future flux floor contradicts bounded $f$ at a finite argument end because $qU^3=HU(U-m)\to0$ and $\dot f=(2f-8\beta m)U-\Phi/H$. At positive infinity for negative sign, $V_d\le M_d$; the worst enlarged rectangle determinant is $22195/315844$. For positive sign this is the selected end and $U\to0$ gives $\limsup\max(|e_d|,|h_d|)\le(8/9)(282/281)<1$. Both cases force $Y_d\ge0$ eventually, so $(d-g_s)\beta qU^3\ge\Psi_s>0$ with $d=8/3$. Integrating a signed $q^{-1/3}$ slope either destroys positivity or sends $H$ to infinity while $\dot{\log f}\ge\dot{\log H}/4$, also impossible. Hence zero flux and $U=0$. At $94/125$ only $f\ge281/375$ is required, not a positive $F$ (crude floor $-19/75$); $\beta=0$ needs no end premise. The mixed product's positive limiting $H/|q|$ fails this test exactly where required.

## 3. The Euler arguments and smooth example

**Barrier and sharp mean.** Set $\alpha=0$, orient to positive sign. If $F>0$ everywhere then $p''\ge0$; any nonzero tangent gives an affine-integrable inverse-square majorant towards the growing end, including if that argument end is finite. Otherwise, $F\le0$ implies $m\ge b_E$. If $U<0$ there then $q<0,w>1$. Since $(F^2)'=-(1-2w)N/b_E$, on that component nonpositivity persists **backwards** (an earlier zero forces zero still earlier). A left interior endpoint $w=1$ is impossible. Integration of $p'/p<1/q$ backwards gives at least linear growth in $|q|$ and a finite past affine end. Thus $U>0,w<1$. A subsequent positive component would have to start at $w\ge1/2$, hence $q>0,p'>0$; convexity and $qw'=w(1-w)+q^2p''/p$ forbid a downward crossing. The nondecreasing square then prevents another zero and the growing tangent is fatal. This handles even zero intervals, without dividing by $F$. At their interior points with nonzero $p''$, $m'=0$ forces $w=1/2$ locally, so $p''<0$; boundary limits follow by continuity. Consequently on the selected tail $p''\le0$ and increasing $p$ forces the upper endpoint to be $+\infty$.

For $q>0$ there, $0<w<1$, $U=m/(1-w)$, $0<q/H\le1/(4\mu_E)$ when $m\ge\mu_E>0$. The derivative $1-2w$ of $q/H$ forces mean slope $1/2$. The tangent $16w-4$ to $(1-w)^{-2}$ is bounded above by 12. Multiply $B_*=U^2-\dot U\ge0$ by $\min(1,12\mu_E^2/U^2)$: the clipped square still dominates $\mu_E^2(16w-4)$ and the derivative now has a bounded primitive. This gives $\limsup\operatorname{mean}\kappa\le-8\mu_E^2$ without any endpoint slope bound. Taking $\mu_E=b_E$ gives (11); $H=4b_E q$ attains it, $L^2=2|\beta|$. Not the mixed tuning, not convergence of every mean, not invariant in magnitude under arbitrary affine rescaling.

**Proper versus full.** At $c\le8|\beta|\mu_E$, $u=8m+4\dot w$ forces $\dot w\le2(\mu_E-m)$. Thus $w$ decreases weakly to half; both $H/q$ and $w(1-w)$ increase weakly. Any strict $m>\mu_E$ then persists and is impossible. Constant product of these positive nondecreasing factors forces both constant. At $c\le1$, every zero of $F$ has $X\le-b_E$; at positive argument that prevents adjacent convex positive-coupling points. Thus the product fills the entire positive part. A positive lower cutoff loses affine divergence; crossing zero loses positivity. For full argument at $c<3/2$, $X(0)=0$ gives $F(0)>0$, excluding all earlier nonpositive points. A first later zero would have $X<0$ against convexity from the left. These are genuinely distinct threshold problems.

**Physical signs and stronger tests.** Using (8), radial entries of $G,H^{(3)}$ are respectively $(v-3u)/2=-12m$ and $(v-3u)^2/12=48m^2$. The difference of the two residual entries is $8X(1-m)$ in Euler units. Negative physical sign negates **both** entries and reverses which eigenspace contains the time axis. At $F=0$ the dyad vanishes identically even at the cone; $+6g$ fails WEC. Thus negative-sign WEC forces $F<0$ everywhere for a nonconstant profile. The concave positive-slope tangent precludes extension to $-\infty$ in oriented argument irrespective of amplitude. On the positive part the physical radial direction is timelike, $\rho_E=6m(m-2)$, $P_E=-\rho_E+8X(1-m)$. WEC gives $m\ge2$; the previous mean and contact proofs give $-32$ in these units and $H=8q$ at first cost two. DEC adds $2\rho_E\ge-8X(m-1)$, i.e.

$$\dot w\ge\frac{m(4-m)}{2(m-1)},\qquad u\ge\frac{6m^2}{m-1}.$$

With $c\le4$, monotonicity of the last expression on $m\ge2$ gives $m\le4$. Hence $w$ is nondecreasing, so $w\le1/2$ by its mean; $m'=(1-2w)pp''\le0$. One value below four would keep $\dot w$ uniformly positive thereafter. Equality therefore forces $m=4,\dot w=0,H=16q$. Neither argument needs an attained spectral extremum. Both images must again be $(0,\infty)$, i.e. physical timelike cones for negative sign. At $m=1,2,3,4$ the exact physical pairs below show directly why WEC equality is not DEC, and why a cost-three product still fails DEC.

**Smooth full-axis attainment.** The negative-side slope deficit relative to one is flat at zero, its slope integral bounded by $\int_0^\infty(3/4+2x)^{-2}dx=2/3$. The logarithmic slope inequality $0<(-q)p''/p'<2$ yields $0<m<1$, $-2m<X<0$. On the transition the smooth cumulative has $H''=2(1-P_a)$. With $I_a\le P_a/12$, the subtracted second moment is at most $I_a/12$, so $U^2\le H$ and $J_a\ge P_a-2I_a/(1+q)\ge25P_a/27$. Even the independent extreme bounds give $w\ge(5/4)(9/4)/(7/3)^2>1/2$ and $w\le(4/3)(7/3)/(9/4)^2<1$. Integrating $0\le m'\le P_a$ gives $1\le m\le1+P_a/12$. Thus the $-4qJ_a$ and $-24qJ_a$ terms absorb the possible excesses in $u$ and $R$; $v\ge-4$. In the linear region $m'=C_a^2D_a/H^2>0$, $X=m-C_a$, $m\uparrow C_a/2$. The global cost $3/2$ and $R=48$ maximum are attained on the plateau; $\inf F=1-C_a/2$ is negative and **not** attained, $f=1$. No grid is needed. On $q>0$, $d_t\le d_r<0$ gives positive-sign DEC; on $q<0$, $0\le d_t-d_r\le16m(1-m)\le-2d_r$ does the same. Reflection gives SEC by $d_r-3d_t>0$ or $-d_r-d_t\ge0$ respectively and continuity, not WEC. The plateau is exactly $\mp6g$, not an eigenvalue-only test.

**All geodesics and source terms.** Along an affine geodesic let $V$ be its velocity and $s_g=g(V,V)$. Directly $d(V/H)/d\tau=-2s_g(p'/p)x$. Thus $x\wedge V/H$ is fixed; its signed square gives $(dq/d\tau)^2=4(s_gqH-\text{signed square}\,H^2)$. Since $H=O(1+|q|)$, no finite-time escape of $q$ is possible. Then $H,p'/p$ stay bounded on the attained compact argument range and the linear system for $x,V/H$ continues. This applies to either reflection. Full Minkowski conformal structure gives global hyperbolicity and achronality separately. Both null integrals of $1/H$ diverge, while the **total contraction** has finite contribution from the $p''=O(|q|^{-3})$ end and $\kappa=-2C_a^2$ on the other. Cutting a variable line at finite argument loses completeness. The opposite-end finiteness is a useful countertest to choosing the wrong end in (11).

For positive-sign scalar assignment, $Q_{\rm grav}=\beta H^{(1)}/6$, $Q_q=T^Q-Q_{\rm grav}$ and $\mathcal T=G-Q_{\rm grav}$. I obtain $Q_{{\rm grav},kk}=\beta(\ddot R-R\kappa)/3$. On $q<0$ the strict scalar deficit and $\dot R(0)=0$ imply a positive derivative somewhere and a **negative second derivative** somewhere later before zero. There $\kappa>0$; hence this separate tensor fails NEC, not just an averaged test. Conversely on the linear tail $R\to12C_a$, $\ddot R\to0$ by applying $HD$ twice to a rational remainder of order $1/q$. Dividing the limits of $E_{kk},\mathcal T_{kk},Q_{q,kk}$ by $-2C_a^2$ gives $1-C_a/2,1+C_a/2,C_a$. The latter two integrate to $-\infty$. On the plateau, vanishing all-null contractions force zero gradients of any finite positive-kinetic canonical scalar multiplet. On adjacent Lorentzian slices the null tangents span, so slice saturation forces radial dependence. Since $4qH\ne0$ at the join, regular locally Lipschitz radial equations continue constant critical data uniquely; $N>0$ just inside rules that model out. This is not exclusion of all matter.

## 4. Geometric and physical countertests

**A08e-P1, R4/R6, R17v3C1.** The independent exact reduction in §7 starts with diagonal $g$ in Cartesian coordinates, not the asserted connection or eigenvalue formulas. Raising the dyad gives a rank-one part squaring to $8X$ times itself, hence the third null coefficient $-8m$. The full residual is
$$E=\tfrac14(\operatorname{tr}_g E-4qN)g+4NJ_x/H,\qquad \operatorname{tr}_g E=-R-\alpha\Box R+\beta(R^2/3-3u^2-v^2).$$
For a straight null tangent $n$ the projection is $[2\eta(x,n)]^2N/H$. After slope normalization $k=Hn$ gives $E_{kk}=HN$ and $G_{kk}=\kappa$. The zero slope tests neither profile nor sign. A common single-valued function and an unbroken two-ended chord are needed before constancy extends by surjectivity. The missing-sheet bump and off-chord puncture defeat stronger statements. In an open flat conformal chart a timelike shortcut would be a flat shortcut. This does not imply achronality in arbitrary extensions. Four short null flows in independent directions give a locally open reachable class by the inverse function theorem; reversibility and connectedness force all points reachable. In a proper connected same-dimensional $C^2$ extension a first exit therefore gives an incomplete null segment with a regular endpoint. This is a separate test from global hyperbolicity or timelike completeness.

- Inversion on a cone is flat, $f=F=1$, extends into Minkowski, and has only one infinite end for the displayed variable chord. The zero-coefficient sine and sheet bump fail residual sign while extending every geodesic in the full charts by the bounded linear-growth estimate. Their null lines are achronal and null completeness excludes such extensions.
- The de Sitter test gives amplitudes $(1/4,1/16,1/16)$, $f=11/12,F=7/8$. Only **maximal** variable chords have the named lower and upper ends of $-4L^2/p$; a shorter cut may lose both. The complete line through zero has constant argument. The hyperboloid extension satisfies a constant-coefficient geodesic equation, hence is complete and inextendible; each finite null segment travels less than the round-sphere cut length $\pi$. It does not fix the missing affine end within the patch.
- At a nonvertex cone point of the polynomial, $R=u=v=0$, $R_q=-72$, $\nabla^2R=-144g+384J_x$. Thus $G=-8J_x,T^Q=-144g-128J_x,E=144g+120J_x$. Small boosts of the **dyad contribution** (arbitrarily large rapidity along the null direction) defeat WEC; the reversed metric coefficient stays negative on a thin slab, proving SEC. The $10^{-3}$ slab estimates imply $N/p>29$ with two artificial affine ends. Evaluating $f,F$ at the excluded lower boundary gives infima $731987996996999/750000000000000,362992496996749/375000000000000$; monotone derivatives on the slab suffice. At the negative root of the full component the limits $1-16m,1-24m$ are negative, smaller than the competing Bernstein lower bounds $-247/5,-421/5$ on $[0,3]$ and the positive translated polynomials thereafter. That end is infinitely far but $N/p\to2(q_--1)<0$. Infinity is a finite null exit with $R\sim-4q^5$, ruling out a regular extension. Hence incomplete yet inextendible. Constant-argument chords, where present, remain complete. Local scalar reconstruction on the slab uses $\phi'=\sqrt N/p$, potential $-A_E-2qN$ with $A_E$ the residual metric coefficient, and conservation; it cannot extend into the lost-sign region.
- Products have $m=-X=\epsilon_q K/4$, $G_{kk}=-K^2/2$ and $F=1-2\epsilon_q K(\alpha+\beta)$. NEC demands $\epsilon_q(\alpha+\beta)\ge L^2/2$, hence $c\ge3/4$ on this family alone. At the mixed optimum $f=3/4,F=0$; the adapted component optimum instead has $\alpha=\beta=\epsilon_q L^2/4$, $f=1/2,F=0$, cost $3/2$. The hyperquadric product equations give complete geodesics; the domains are achronal along straight null chords and inextendible. The integral is infinite negative on variable lines, zero on any constant ones. No constant-argument null direction exists at a timelike position.

**R2/R3, S10b/1/6, A08e-P2, R17v4P1/E4.** With light speed one and $\ell_P^2=G_N\hbar$, multiply physical stress by $8\pi G_N$. $q,\ell,\alpha,\beta$ have squared-length units, normalized contractions inverse fourth-power units, orthonormal stress entries inverse-square units. Trace matching [1–3] gives
$$360\pi(\alpha,\beta)/\ell_P^2=(n_s+3n_M-18n_v,\ n_s+11n_M/2+62n_v),$$
with real scalars, Majoranas and vectors, or $+12n_v$ in the first entry for dimensional subtraction and $n_M=2n_D$ for Dirac counting. The Lorentzian source convention $-2\delta S/(\sqrt{-g}\,\delta g^{ab})$ and [2] (2.13a) send $+\hbar\zeta\int\sqrt{-g}R^2$ to $+2\hbar\zeta H^{(1)}$ before conversion: $\Delta\alpha/\ell_P^2=-96\pi\zeta$, unchanged $\beta$. No nonempty such list gives negative $\beta$. For one scalar $|R|\ell_P^2\le360\pi c$ from the scalar cut alone; the de Sitter example has $R\ell_P^2=90\pi$. At positive mixed optimum 58 or 13 scalars respectively plus one vector give pairs $(40,120),(25,75)$ in numerator units, so $R\ell_P^2=27\pi/4,54\pi/5$. The equal-pair product for one scalar has $L^2/\ell_P^2=1/(90\pi)$. Cancelling the scalar box requires $\zeta=n_s/(34560\pi^2)$; plateau $R\ell_P^2=2160\pi/n_s$ first falls strictly below one at 6786. Replication changes radii, not dimensionless costs. No claim of a controlled expansion in $\hbar$.

For the joint test impose the spectral bounds, $D_*\|\mathrm{Riem}\|\le\epsilon$ and $D_*^{j/2}\|\nabla^j\mathcal C\|\le\epsilon^j\|\mathcal C\|$ for scalar and Riemann curvature, $j=1,2$, unsigned orthonormal norms at fixed observer. Variation lengths must be at least $\sqrt{D_*}/\epsilon$ where defined. Zeros are tested without division: the pathwise first inequality propagates a scalar zero for $D_*>0$, ruling out the polynomial even before using the unbounded boosted components. Spatial rotations preserve norms, not boosts. In full Cartesian orbits the $8pp_2 x_0^2$ term forces $p_2=0$ under a finite uniform component bound; a cut need not. On the products use adapted observers and local angular legs, not a global angular frame. Parallel de Sitter and mixed products still cost $\sqrt{24}/48,3\sqrt{12}/8$; even the component optimum $\sqrt{12}/4$ fails $10^{-2}$. Euler products cost $\sqrt{12}\,m/2$ with oriented $m$ in Euler units. The smooth example already fails the gradient criterion: the squared ratio at the specified axis is bounded **below** by the fraction in §7, greater than $0.16$. Smaller de Sitter curvature can pass but still misses the chord. Zero coefficients trivialize the extra tests. No small-and-slow counterexample here.

**R5, S10d/7.** In order NEC/WEC/DEC/SEC, Y holds, N fails somewhere, ? undetermined. These are full-domain statements except for the stated point; a negative null projection defeats all four by continuity. $E$ is the **residual**, not assumed realized matter.

| Domain or test | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| Only all-null residual sign given | ???? | ???? | Y??? |
| Constant, inversion and flat continuation | YYYY | YYYY | YYYY |
| Sine or sheet bump at zero coefficients | NNNN | YYYY | NNNN |
| Stated de Sitter patch and extension | YYYN | YYYN | YYYN |
| Cone point / sufficiently thin polynomial slab | NNNN | NNNN | YNNY |
| Full positive polynomial component | NNNN | NNNN | NNNN |
| Tuned mixed products, positive / negative argument | NNNN | NNNN | YYYN / YNNY |
| Euler cost-one products or full-axis example, positive / negative sign | NNNN | NNNN | YYYN / YNNY |
| Negative Euler products at costs two / four | NNNN | NNNN | YYNY / YYYY |
| Separate pressure ovals and stationary $m=4$, either sign | NNNN | NNNN | YYYY |

For the smooth positive scalar assignment $Q_q,Q_{\rm grav},\mathcal T$ each give NNNN by §3 above. An unspecified state's four entries are ????; the field count alone does not fix them. On the tuned products $H^{(1)}/6=H^{(3)}=K^2\operatorname{diag}(3,-1,-1,-1)$ radial first; both originally weighted pieces give NNNN. Shifting the negative product to $\beta>0$, $\alpha=-L^2/2-\beta$ leaves the sum unchanged, the first piece NNNN and the third YYYY, with $|\alpha R|>3$. Bare tensors are not the weighted pieces. For either tuned sign both $G$ and the model have the negative radial null projection, contrary to the positive-product entry in report 3.

**Changed prescription.** For a radial traceless addition with dyad coefficient $B_0/H$, conservation gives $q(B_0/p^4)'+3B_0/p^4=0$. A regular nonvertex cone kills the integration constant; products need not. There the addition $(C_s/4)H^{(3)}$ restores the tuned result for $C_s=4(\alpha+\beta)-2\epsilon_qL^2$, not a fixed small term ($|C_s|/L^2\to2$). Its own signs for positive/negative $C_s$ are YYNY/NNNN on the exterior and NNNN/YYYY on a timelike cone; zero passes all. Reducing the displayed metric costs this way changes (9). Likewise in [report 11 §4](lorentz-jet-rigidity.review11.md#4-separate-earlier-analytical-evidence), with inverse-square throat scale $\mu$, the two endpoint inequalities are $\mu(\alpha-\beta)\ge3/2$, $\mu\beta\ge3/4+\mu C_s/6$. They imply unshifted cost at least nine; allowing either sign and the shift gives $\max(4\mu|\alpha|,\mu|\beta|)\ge6/5$, attained at $(\mu\alpha,\mu\beta)=(3/10,-6/5)$ for **every** $\mu C_s\le-117/10$. Only equality annuls the crossing. This does not make the shift unique, free-field sourced or admissible; the scalar zero with nonzero derivative still defeats the relative test.

## 5. Separate journal review, not v7

**.49 — positive-sign SEC.** At $F=0$, $-6g$ fails SEC; convexity excludes the everywhere-positive branch for nonconstant data. Hence $F<0$, so again no full argument line. On the positive tail NEC gives $d_r\ge d_t$; SEC adds $\rho_E+\sum P_i=d_r+d_t\ge0$. Together they imply $d_r\ge0$, so $m\ge2$. This is the negative-sign DEC inequality of §3, not a reflection symmetry of WEC. The necessity and first-contact argument at cost four therefore applies. At $m=4$, $(d_r,d_t)=(48,-48)$: positive-sign spacelike radial pressure is $48$ and the other two pressures are $-48$; DEC and SEC both hold. For the negative sign the physical pressure is instead isotropic $48$. The earlier [A07h.8a–d](../../logs/20261229T120003Z.md#sharp-gaps-on-complete-open-slices) `4914ca75e9b1` already treats open negative-sign costs and nearby periodic perturbations. Do not attribute those thresholds to the new ovals.

**.50 — saturation and reconstruction.** In the positive-sign geometry DEC gives $d_r\le-d_t$; SEC requires the reverse. In the negative geometry equality is stiff pressure. For $m>2$, substitution yields
$$X=-\frac{3m(m-2)}{2(m-1)},\quad \dot w=m+X,\quad \dot m=\frac{(1-2w)mX}{w(1-w)}.$$
Differentiating $\log(m(m-2))$ gives $-3(1-2w)m/[w(1-w)]$, cancelling $3(\log(q/H))^{\displaystyle\cdot}$. Thus $J_*=m(m-2)(q/H)^3=(m-2)[w(1-w)]^3/m^2$. The factors go to zero at the boundary and peak only at $4,1/2$ respectively; their product maximum is $1/512$. Below it each positive level has two simple $m$ turning values joined by the two branches in $w$, with no vector-field zero. A regular compact circle with a nonvanishing smooth flow is periodic. The excluded edge $m=2$ is not a further complete saturation orbit: uniqueness there in $0<w<1$ gives constant $m=2$ and $\dot w=2$, impossible on the whole positive tail.

Integrate $\dot{\log q}=m/[w(1-w)]$; this is bounded above and strictly away from zero on each oval. Then $H=qm/[w(1-w)]$ gives $\dot{\log H}=2m/(1-w)$ by the two flow equations, so $H'=2U$ and differentiation of $w$ recovers the required $X$. The argument covers $(0,\infty)$; the affine origin and scale of $q$ are not identifications of time. Thus these are smooth actual jets, not just formal phase curves.

**.51 — cost, signs and residual realization.** Substitution gives $u=6m^2/(m-1)$ and $v/u=(4-m)/m$. The maximum is at the larger root $m_+$ of $64J_*m^2=m-2$, giving $c=3m_+^2/[4(m_+-1)]>4$ and $\min F=1-m_+$, $f=1$. At $J_*=1/576$ the turning values are 3 and 6 (costs $27/8,27/5$); these rational checks are not the extremum proof. $\kappa=2(H/q)X$ is strictly negative periodic, and $T^Q_{kk}\le\kappa$, so both integrals diverge negatively. With $s_*=\tfrac12\log q$ in the fixed units and $a^2=q/H$, the metrics are $a^2(ds_*^2+g_{\rm dS_3})$ and $a^2(-ds_*^2+g_{\mathbb H^3})$. For $\phi_{s_*}=\sqrt{12J_*}/a^2$ the signed gradient square is $\pm12J_*/a^6$, so the radial mixed canonical entry is $\pm6J_*/a^6=\pm d_r$, the tangent its negative. The wave equation is exactly constancy of $a^2\phi_{s_*}$. This supplies a real massless **residual**, not a state for $T^Q$ or a periodic scalar on a quotient.

**.52 — geometry and slow limit.** The unscaled products have Cauchy slices by finite speed on bounded time intervals and completeness of the spatial metrics (exterior uses global de Sitter time). Positive conformal changes preserve those causal and Cauchy properties. Each full variable chord ranges over all positive oriented arguments; constant-argument lines in the exterior see constant conformal factor. No timelike-cone constant-argument null line is required. Chart achronality follows in Minkowski coordinates. With proper normal coordinate $dr_*=a\,ds_*$ the slice velocity is a slice-geodesic velocity rescaled by $a^{-2}$; its signed square contributes a constant divided by $a^2$ to conserved norm. Since $a$ is bounded above and away from zero, normal speed and slice-parameter speed are bounded, and the complete slices give all-geodesic continuation, hence the same regular inextendibility test. Further cuts need not be complete. As $J_*\uparrow1/512$, smoothness near the equilibrium and $d\ell/ds_*=2a^2$ give decay of any fixed positive-order derivative of $a$ in $s_*$. In adapted frames the warped curvature coefficients depend on $a$ and its first two derivatives; derivatives of factor projectors introduce mixing of order $a_{s_*}/a^2$. Thus the first two relative curvature rates tend uniformly to zero there, since the limiting scalar and curvature norm are nonzero. The amplitude remains at least four. Not a boost-uniform or stability assertion.

**.53 — equation overlap checked, publication correction held.** On the negative cone $dt_{\rm cos}=a\,ds_*$, $\mathscr H=(1-2w)/a$ up to time reversal. Hence $\mathscr H^2-1/a^2=-4m$ and $d\mathscr H/dt_{\rm cos}+1/a^2=-4X$. With $8\pi G_N=1$, $\alpha_{GB}=-\beta=1/8$, $C_{GB}=0$, [16] (6)–(7) give exactly $\rho_E=6m(m-2)$ and $\rho_E+P_E=8X(1-m)$. At a static unit radius retain $C_{GB}$: (25) yields $\rho_E=3[\alpha_{GB}(1-C_{GB}^2)-1]$. Substituting directly into (7) gives
$$1-2\alpha_{GB}+2\alpha_{GB}C_{GB}^2+\tfrac32(1+\omega_{GB})[\alpha_{GB}(1-C_{GB}^2)-1]=0.$$
The bracket has **minus** one, unlike v3 (28). At zero dark radiation and stiff pressure (29) gives $-4$, with defect $-6$ in this equation; $+2$ solves it, i.e. radius squared $|\beta|/2$ before setting radius one. Differentiating a constraint and cancelling a vanishing Hubble rate alone would not establish the static equation; here (7) is separately imposed and agrees with the tensor calculation. This is not theory equivalence, proof of stability, or an erratum assertion about the journal edition.

**.54 — R17v7E1, cap-free strengthening survives.** For either sign-specific pressure condition of .49, $m\ge2$, $U=m/(1-w)$ and $B_*=(U/w)(m-\dot w)\ge0$ on the selected positive tail. Subtracting $2(4-m)/3$ from the pressure lower bound for $\dot w$ gives $(m-4)^2/[6(m-1)]$; also $-\dot w\le m/2$. Thus $U\ge4wm\ge16w-6w\dot w$ and
$$U^2\ge16U-64\ge256w-64-96w\dot w.$$
Use $A_c(U)=U-2$ through 100 and $198-10000/U$ thereafter. It is bounded and $C^1$ on $[2,\infty)$, with derivative $a_c=\min(1,10000/U^2)$. Then $B_*+\dot A_c=a_cU^2+(1-a_c)B_*$. Below 100 this is exactly the square. Between 100 and 200 the target is at most $192+96\cdot100$, leaving margin 208. At $U\ge200$ the positive constant part suffices for $\dot w\ge0$; otherwise $(1-a_c)U/w\ge150/w\ge96w$ supplies the full derivative cost. With $\Delta$ denoting final minus initial on an oriented tail segment of duration $S$,
$$\int B_*\,d\ell\ge64S-128\Delta(q/H)-48\Delta(w^2)-\Delta A_c.$$
All three endpoint errors are bounded, independent of any spectral cap. Discarding a finite initial segment is harmless. This proves the upper mean $-128$ in Euler units or $-128/(8|\beta|)^2=-2/\beta^2$ in (10); past integration uses positive measure. Sharp at $m=4$. In fact the nonstationary saturated ovals give strict inequality: average $U\ge8$ by the slope inequality, and periodic nonconstant $U$ has strictly larger mean square than its squared mean. No general equality classification follows. On the open cone $d\ell=2a^2ds_*$ whereas $d\lambda_{\rm FRW}=a^2ds_*$ for $dt_{\rm cos}/d\lambda_{\rm FRW}=1/a$ up to orientation; the latter mean is four times the former, consistent with A07h.8d at its DEC endpoint. This normalization is essential.

## 6. Primary comparisons and proof scope

I opened the following **full texts** at the locations used. These are checks of the cited versions, not a priority search or a claim about uninspected editions.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), pp. 10–11 (3.4)–(3.9) and adjoining discussion: negative Euler trace, Majorana convention, box shift and regular-horizon qualification on the radiation term. Separate sign domains do not automatically impose that boundary condition.
2. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040), pp. 9,14–15 (2.13a,b),(4.1)–(4.3b): same first tensor, negative of the third, positive third coefficient in their source. Spin-half weights 6,11 correspond to Dirac counts. Their radiation plus conformal vacuum is extra information.
3. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), pp. 7–9,11 (2.3)–(2.10),(2.12)–(2.18),(2.27)–(2.28): explicitly distinguish the vector weights, Euclidean density and finite term. Combining (2.13),(2.15) gives the $3b'/b$ conservation coefficient away from zeros, without relying on (2.14). Pole regularity restricts radiation. Closed cosh continuation does not supply the chart chord.
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), p. 2 (1)–(3): opposite signature and argument, minimal scalar tied to the conformal factor. Shared ansatz only.
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2 (4.1)–(4.2): complete background null geodesic in zero null curvature and rescaled NCC; bounded inverse or factor transfers completeness in opposite directions. Here only the rescaled chord must be complete; the residual sign need not imply NCC.
6. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (24)–(27): positive horizon entropy factor gives the log derivative plus area expansion, analogous to $Z$ at $\beta=0$. No horizon assumptions imported.
7. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Def. 1.3, Thm. 1.6(i) and next paragraph, (4.7), proof after Lemma 5.2. Synthetic five with potential $-\log f$ gives $(T+8\beta m\kappa)/f$, not $Z$. The printed extra completeness clause omits finite five, but the proof invokes weighted completeness. The floor on $f$ gives divergence of $f\,d\ell$ on this line; a single line supplies neither global completeness nor global curvature sign. No splitting inference.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1), (2),(11)–(13),(16)–(18): spatial warp, counterterm removes the derivative anomaly and NEC concerns the non-anomalous contribution. No conclusion about (15).
9. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.5)–(3.11): first-order radiation and cosmological substitution, explicit division by nonzero scale-factor velocity after (3.8), not a general turning-point derivation.
10. [Santos et al.](https://arxiv.org/pdf/0708.0411), (3),(5)–(9): opposite perfect-fluid convention, positive Lagrangian derivative, extra Hessian in the focusing sum. Separate signs in (8) do not follow as necessary conditions on the summands from positivity of the sum alone.
11. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), scan `5618b4f41f52`, p. 3730 §§V–VI: small corrections motivate Taylor selection, not quantum origin alone; matter qualification to the vacuum discussion.
12. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), scan `c57d14a515a0`, pp. 1954,1957–58 (6)–(9),(30)–(38): terms on the left, perturbatively expandable sector; the square in (9) gives $\Lambda^2/9$ to leading order and (37) the quoted shifted constant. Use cosh (38), not the cosine in (31); no identification of the third coefficient with our $\beta$.
13. **S11a open:** [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned 403, APS full-text endpoints 401; [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X) and PDF request returned 403. Full equations unchecked; metadata is insufficient.
14. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), §3 Prop. 2, (3.8), Appendix C: bounded periodic open models give divergent negative **effective total** by the inverse-cubic scale contribution. Not a theorem about this residual or equality pressure.
15. [Blitz v2](https://arxiv.org/pdf/2507.06385v2), (1),(3)–(4): $S^1\times S^3$, radiation integration constant and cosmological term, not an open covering spacetime with stiff residual.
16. [Gohain–Bhuyan v3](https://arxiv.org/pdf/2404.01355v3), pp. 3,5–6 (6)–(7),(25)–(29): comparison in §5 above, not their positive-dark-radiation stability analysis. The [journal PDF](https://iopscience.iop.org/article/10.1088/1402-4896/ad5238/pdf) returned 403; check it and any corrections before attributing a published discrepancy.

### Documentary evidence, R1 / S10.4 / S12b

I compared all **27** raw files in the [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) byte-for-byte with the working exports and the original evidence tree, including statements, proofs, `Statements.lean`, checksums, receipts, toolchain, Lake files and comparator configurations. Both per-project digest lists agree with the files. All eleven records say accepted, exit zero, correct project and both hashes. P = paranoid, others plain; submission numbers are **reported**, not receipt IDs.

| Target · submission → receipts | SHA-256 Challenge / Main |
|---|---|
| [Plane](../proofs/anec-small-plane/receipts.json) 132 → 88, 95P | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5` / `e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/receipts.json) 183 → 144, 145P | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` / `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/receipts.json) 254 → 223, 224, 225, 227, 230, 232, 245P | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497` / `8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

Each configuration selects one named theorem, Challenge → Main, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext` permitted. Lean `v4.35.0`; all nine [resolved package records](../proofs/anec-small-lorentz/lake-manifest.json) agree, including Mathlib input tag `v4.35.0`, resolution = Lake request = export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; other revision prefixes `dfa4f38190`, `d6b4c7be5b`, `a41f0e9a4d`, `df72b022e5`, `4a174c490d`, `dce0ad79c4`, `66e469188f`, `c24fe6078c` in manifest order. The [export warning](../proofs.md#L48) still matters.

[Jet Challenge](../proofs/anec-small-lorentz/Challenge.lean) 9–18,36–56 equal [Main](../proofs/anec-small-lorentz/src/Main.lean) 9–18,215–235. `LorentzClass.lorentz_class_rigid` has the three polynomials (1), six real-line functions, cutoff, strict positivity, five pointwise derivative laws, all three absolute tests and $N\ge0$, yielding simultaneous vanishing. The other conjunct checks only identity derivative, scalar bound and sign, not full feasibility despite the comment. The `sorry` belongs to the specification. Main 238–340 uses $p^2\mathrm{dfL}$, kernel parameter $4m$, weight one, primitive of **one**, not surjectivity of $Q$. [Plane Main](../proofs/anec-small-plane/src/Main.lean) 11–181 equals jet 22–192; the reused kernel needs only an upper bound on the first correction and an absolute bound on the second. `SmallCurvaturePlane.small_curvature_plane` has separate plane and Liouville conclusions.

[Flux Challenge](../proofs/anec-small-lorentz-rigid/Challenge.lean) 12–23 equals [Main](../proofs/anec-small-lorentz-rigid/src/Main.lean) 80–91. `LorentzRigid.lorentz_rigid` needs positive bounded profile on the entire **argument** line, bounded corrections and profile-times-slope, three derivative hypotheses, exact flux, strictly positive coercivity and both divergent primitives. The [Small16 §9.3](../anec/round2/small16.md#L224) `8341f24f82bf` reduction follows from $D\Phi$ in §2 and $R=3u+v$ with lower coefficient $6-c\min(8,6+8|\alpha/\beta|)$, strictly positive only below the stated sufficient cutoff. That application and the metric bridge are analytical. [Small6](../anec/round2/small6.md#L8) `b34b73fd3065` requires the **entire** inverse image before one can infer all Minkowski coordinates. [H9](../anec/round2/audit-G.md#L98) `9f51da970cef` (101-line prefix `88931b2a4d59`) separates algebra, hand bridge and one-dimensional proof.

**Order.** Receipt start times in UTC: plane 11 December 22:45–23:01, jets 12 December 05:28–05:30, flux 19:14–19:39. Public file histories for Challenge/Main/receipts each show only [one backfill for plane and jet](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258f) and [one for flux](https://github.com/benbromhead/alcubierre_metric/commit/c1b15f5dd0b1), not within-project proof history. I obtained the [public manuscript history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/lorentz-jet-rigidity.md&per_page=30) and hashed each raw version, oldest first:

| Revision | Public file revision → draft SHA-256 prefix | Applicable historical reports |
|---|---|---|
| v1 | `6d93a11d64c2` → `02ceaf872afd` | 1–3; report 1 already present there, within-revision order unknown |
| v2 | `fdf8f323260f` → `bcb61a880f45` | no established pair |
| v3 | `08faa4f87c1c` → `7184aa9efc8b` | 4–5 |
| v4 | `9827897ea98e` → `657291567e29` | 6–7 |
| v5 | `681e4c23d9fc` → `edeae4361416` | 8–9 |
| v6 | `78aa572c6a80` → `4dbeffcb87f9` | 10–11 |

V7 is the supplied target, not among those six public revisions. Public source access is not replay. Historical comparator environments, raw logs, dependencies/caches at run time and ordered pre-backfill statement/submission history were not recovered. **Internal-only, not replayable as run** from this export. I ran no proof tools, supplied code or build. Require independent clean pinned replay and complete provenance before promoting this evidence.

## 7. Independent runnable calculation · S12a/b

My own code, executed in isolated Python 3.12.3, standard library only. Command: `python3 -I -B -` with the following block on standard input. Assumptions: smooth radial inverse factor $p>0$, Cartesian signature $-+++$, (8) and no independent addition. Integer Laurent arithmetic uses independent coordinate, jet and coefficient symbols, differentiating through the metric and connection; the trace test and the **full** residual identity are symbolic, not sample checks. Cramer's rule intersects all bounding planes. The degree-five polynomial is recovered exactly from six values by solving for its Bernstein controls, so positivity of the controls bounds the whole interval. The two control rows use last endpoints $11/20$ and $551/1000$. The squared derivative value is a lower bound, not an observed extremum. Integer product substitutions, oval turning values and cone specialization are examples; the inequalities and completeness proofs above do not rest on those samples.

```python
# Exact integer Laurent polynomials in x^0..x^3, p,p1..p4, alpha,beta
from itertools import product
from functools import cache
I = range(4)
def power(i,n=1):
    return tuple(n*int(j==i) for j in range(11))
class Poly(dict):
    def __add__(a,b):
        c = Poly(a)
        for k,v in cast(b).items():
            c[k]=c.get(k,0)+v
            if not c[k]: del c[k]
        return c
    __radd__=__add__
    def __mul__(a,b):
        c=Poly()
        for k,v in cast(b).items():
            for l,z in a.items():
                h=tuple(i+j for i,j in zip(k,l))
                c[h]=c.get(h,0)+v*z
                if not c[h]: del c[h]
        return c
    __rmul__=__mul__
    def __neg__(a): return a*(-1)
    def __sub__(a,b): return a+(-b)
    def __rsub__(a,b): return (-a)+b
    def partial(a,i):
        c=Poly()
        for k,v in a.items():
            if k[i]:
                h=list(k); h[i]-=1
                c[tuple(h)]=v*k[i]
        return c
def cast(z): return z if isinstance(z,Poly) else Poly({power(0,0):z}) if z else Poly()
x=[Poly({power(i):1}) for i in range(11)]
p,d,j,h,l,A,B=x[4:]
s=(-1,1,1,1)
y=[s[i]*x[i] for i in I]
q=sum(x[i]*y[i] for i in I)
g=[t*Poly({power(4,-2):1}) for t in s]
gi=[t*p*p for t in s]
def dx(z,i):
    assert not z.partial(8)
    return z.partial(i)+2*y[i]*sum(z.partial(k)*x[k+1] for k in range(4,8))
@cache
def dg(i,a,b): return dx(g[a],i) if a==b else Poly()
@cache
def C(k,a,b):
    z=gi[k]*(dg(a,k,b)+dg(b,a,k)-dg(k,a,b))
    assert all(t%2==0 for t in z.values())
    return Poly({key:t//2 for key,t in z.items()})
@cache
def ric(a,b):
    return sum(dx(C(k,a,b),k)-dx(C(k,k,b),a)+sum(
        C(k,k,r)*C(r,a,b)-C(k,a,r)*C(r,k,b) for r in I) for k in I)
R=sum(gi[a]*ric(a,a) for a in I)
m=p*d-q*d*d; X=q*p*j; u=12*m+4*X; v=u+8*X
assert R==3*u+v
@cache
def Hess(a,b): return dx(dx(R,b),a)-sum(C(k,a,b)*dx(R,k) for k in I)
box=sum(gi[a]*Hess(a,a) for a in I)
@cache
def sq(a,b): return sum(ric(a,k)*gi[k]*ric(k,b) for k in I)
S=sum(gi[a]*sq(a,a) for a in I)
assert S==3*u*u+v*v
N=8*A*q*p*p*p*l+32*A*p*p*p*h+p*(2+16*(A-B)*m-40*A*X)*j
tr3=R*R-3*S
# Compare 12 E with its trace and dyad representation, including cone.
for a,b in product(I,repeat=2):
    z=g[a] if a==b else Poly()
    r=ric(a,b)
    assert p*(r-u*z)==8*j*y[a]*y[b]
    twice1=4*(Hess(a,b)-z*box)+z*R*R-4*R*r
    twelve3=12*sq(a,b)-8*R*r+z*(3*R*R-6*S)
    twelveE=12*r-6*R*z+A*twice1+B*twelve3
    assert p*p*(twelveE-z*(-3*R-3*A*box+B*tr3-12*q*N))==48*N*y[a]*y[b]
print('Ric, trace, square, E: all 16 entries OK')
RicTrace,nullpoly=R,N
from fractions import Fraction as F
from itertools import product, combinations
from math import comb
# Cramer on all triples of actual planes; no preselected corners
slabs=[((1,0,0),1),((0,1,0),1),((0,0,1000),371),((-375,125,6000),2676)]
def det(M):
    (a,b,c),(d,e,f),(g,h,i)=M
    return a*(e*i-f*h)+b*(f*g-d*i)+c*(d*h-e*g)
pts=set()
for faces in combinations(slabs,3):
    L,h=zip(*faces)
    if not det(L): continue
    for S in product((-1,1),repeat=3):
        b=[a*s for a,s in zip(h,S)]
        x=tuple(F(det([b if j==i else r for j,r in enumerate(zip(*L))]),det(L)) for i in range(3))
        if all(abs(sum(t*z for t,z in zip(r,x)))<=k for r,k in slabs): pts.add(x)
print('vertices',len(pts))
def d2(n,e,h): return n*(2-h)-(n*(2-e)-2)**2/4
for B,n in [(F(5,7),F(12,5)),(F(143,200),F(12,5)),(F(143,200),F(73,30))]:
    print('min',min(d2(n,B*(F(5,24)*(3*y-z)-3*t),B*(y/2-z/12-6*t)) for y,z,t in pts))
B=F(282,281)
print('rectangle',*(d2(F(3,2),8*B*(2*m+v)/3,16*B*(m+v)/3) for m,v in
      product([F(-1,6),F(1,6)],[F(-5,12),F(1,6)])))
# Recover Bernstein controls by solving for them from six exact evaluations
def excess(w):
    g=F(1,20)+4*w**4
    return (1-w)*(g*F(5,4)+F(4,3)*w**4-F(11,500))-F(2,3)*g
def control(lo,hi):
    rows=[[comb(5,j)*z**j*(1-z)**(5-j) for j in range(6)]+[excess(lo+(hi-lo)*z)]
          for z in [F(i,5) for i in range(6)]]
    for i in range(6):
        v=rows[i][i]; rows[i]=[t/v for t in rows[i]]
        for k in range(6):
            if k!=i: rows[k]=[a-rows[k][i]*b for a,b in zip(rows[k],rows[i])]
    return min(r[-1] for r in rows)
for right in (F(11,20),F(551,1000)):
    cuts=[0,F(1,5),F(2,5),right]
    print('controls',*(control(l,r) for l,r in zip(cuts,cuts[1:])))
print('flux',6-F(94,125)*(8-F(11,500)))
# Squared lower bound for the transition derivative using independent extrema
print('rate squared',F(1,2)*F(4,3)*F(9,4)**2*(72*F(9,4)**2*F(9,16)/F(7,3)**4/28)**2)
# Mixed stresses computed from the third tensor, physical beta=-1/8
for m in [1,2,3,4]:
    u,v=-8*m,0; R=3*u+v
    def stress(t):
        return t-F(R,2)-F(12*t*t-8*R*t-6*(3*u*u+v*v)+3*R*R,96)
    print('rho P',-stress(v),stress(u))
# Exact sample at an oval turning point and the fixed point, not a bound
for m in (F(3),F(4),F(6)):
    w=F(1,2); X=-3*m*(m-2)/(2*(m-1)); a2=w*(1-w)/m
    J=m*(m-2)*a2**3; D=6*J/a2**3
    assert D-8*X*(1-m)==-D
    print('m J cost kappa',m,J,3*m*m/(4*(m-1)),2*X/a2)
# Static residual of Eq. (7) with density from Eq. (6), stiff and C=0
print('static defects',*(1-2*a+3*(a-1) for a in (2,-4)))
print('clip slack',10000-(192+96*100),F(3,4)*200-96)
# Cone from computed tensor components, x=(1,1,0,0) and n=(-1/4,1/4,0,0)
# (a,b)=(3,3) above gives the metric coefficient directly there.
def at(z):
    values=[1,1,0,0,1,0,-1,1,0,1,1]
    return sum(v*prod(F(t)**e for t,e in zip(values,k)) for k,v in z.items())
from math import prod
print('cone R,N,E33',at(RicTrace),at(nullpoly),at(twelveE)/12)
# Smoothing and barrier polynomial checks
print('slope discriminants',*((-12*446+1500*s)**2-4*(12*446-500*s)*(446*9//2) for s in [-1,1]))
print('half',*(d2(F(5,3),y-z/3,2*y-4*z/3) for y,z in product((F(3,5),F(-3,5)),repeat=2)))
```

Observed output (exit 0):

```text
Ric, trace, square, E: all 16 entries OK
vertices 12
min 29279/12250000
min -749997529/250000000000
min 259202907551/144000000000000
rectangle 1156587/315844 727571/315844 1440843/315844 22195/315844
controls 93/50000 109/37500 5337/3200000
controls 93/50000 109/37500 3497664183731/3000000000000000
flux 17/31250
rate squared 7625597484987/37024595836928
rho P -6 6
rho P 0 16
rho P 18 30
rho P 48 48
m J cost kappa 3 1/576 27/8 -54
m J cost kappa 4 1/512 4 -128
m J cost kappa 6 1/576 27/5 -1728/5
static defects 0 -6
clip slack 208 54
cone R,N,E33 0 30 144
slope discriminants -29952 -24113952
half 23/9 0 44/9 3
```

**Decision.** Retain the v7 implications with their stated assumptions; clarify C1–C2. Keep .49–54 separate and the journal-edition comparison open. S12a here is only the correctness half: require an independent physical-relevance calculation on the identical digest. R1/S12b clean replay and ordered historical evidence, S11a full equations, final math rendering, and **R8/S10.5/S12c human review by a QFT-on-curved-spacetime specialist** remain outstanding. No submission recommendation or certification of an analytical extension.
