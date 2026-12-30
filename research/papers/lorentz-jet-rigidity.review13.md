# R17 / A08e v7 · independent physics review

<!-- review: physics 75eba34d03431dbd61aa77ce923af6c3e2969676a9f0a5bd61e34e47b9962a63 -->

**Agent verdict: retain as a mathematical companion; HOLD submission.** I measured SHA-256 `75eba34d03431dbd61aa77ce923af6c3e2969676a9f0a5bd61e34e47b9962a63` for [the reviewed manuscript](lorentz-jet-rigidity.md). This is the physics role only, not peer review or a human sign-off. No fatal counterexample to the stated implications found. The most important physical limitations are the fixed split, the normalization and domain of the chord, and the large local corrections on the nonconstant branches. My additional results below are **analytical review leads**, not additions to v7 or to any proof target.

**Abstract.** One positive inverse conformal factor of Minkowski square, one variable-argument chord complete both ways **inside the chart**, and no freely added traceless tensor are essential to the application. The recorded jet cutoff is $3/11$; the unconditional analytical sufficient bound is $429/743$, not $94/125$. The latter needs an extra test on the end selected by the Euler sign when nonzero; products at $3/4$ miss it. With zero box coefficient, the proper/full costs $1,3/2$ and negative-sign WEC/DEC costs $2,4$ survive my tests. These are dimensionless spectral numbers. In particular the smooth positive-sign example has $R_{\max}\ell_P^2=2160\pi/n_s$ for the compensated scalar prescription and fails the $10^{-2}$ amplitude **and** derivative regime. Its total affine integral is not finite. The residual is not automatically matter. I give a less regular scalar realization below, not a well-posed matter theory. The separate .49–54 pressure, cycle and mean leads withstand the stated tests, with substantial prior overlap for the open static solution.

| Symbol | Meaning in this report |
|---|---|
| $q_{\rm ph},q,Q,\ell$ | Physical Minkowski square; argument after orientation (physical unless reflected); value of that argument on the chord; corresponding affine variable, $\dot Q=p^2$ |
| $p,p_j,H,U,w$ | Inverse factor, its argument jets, $p^2,pp',qU/H$; prime in $q$, dot in $\ell$ except explicitly named literature clocks |
| $m,X,u,v,R$ | $U-qp'^2,qpp'',12m+4X,12m+12X,3u+v$; use oriented values in the Euler analysis |
| $\alpha,\beta,c,D_*,b_E$ | Box and Euler coefficients, spectral ceiling, $\max(\lvert\alpha\rvert,\lvert\beta\rvert)$, $1/(8\lvert\beta\rvert)$ for nonzero Euler coefficient |
| $f,F,\theta,N,\kappa,T$ | $1-\alpha R/3,f-8\beta m,-U$, polynomial (1), $G_{kk},E_{kk}=HN$ |
| $g,\eta,k,\mathsf J$ | Physical metric, flat metric, normalized affine tangent, covariant flat position dyad |
| $G,T^Q,E,Q_q,Q_{\rm grav},\mathcal T$ | Einstein tensor, prescribed local tensor, residual, assigned field, assigned finite term, field plus residual |
| $d_r,d_t,\rho,P,\phi,\mathcal V$ | Positive-sign mixed residual entries (radial, tangential), physical density and pressure, canonical field and potential |
| $C_a,D_a,P_a,I_a,J_a$ | Tail slope parameter and intercept magnitude, transition mass, first moment and $-pp''$ of §3.6 |
| $L,K,\epsilon,\ell_P,n_s,n_M,n_v,\zeta$ | Radius, $L^{-2}$, tolerance, Planck length, scalar/Majorana/vector counts, Lorentzian finite action coefficient |
| $s,a,J,B,A_c$ | Half log of oriented positive argument in fixed units, warp, pressure first integral, $-\kappa/2$, bounded primitive in .54 |

## 1. Evidence and dispositions

I used the [six-draft requests](../../logs/002-six-draft-review.md) `4003a69e8c58`, [register](../../logs/003-review-requests.md) `f7b883ed0645`, [05 ledger](../../logs/20261230T050002Z.md) `8d56a596c326153a2f57f617963e9a4766fecc5ddafb4fe7b36a3996656dbd7c`, and [06 ledger](../../logs/20261230T060002Z.md) `9cec53d71298e774bd2cdfa4baca4f94bb1cc7891635910a350794782f24d93a`. Both timed ledger files matched the originals. The original evidence tree's **manuscript** hashes to **v6**, `4dbeffcb87f9b21326572783b770375a5d5ab5b0f80dd27e9d27003810fa9e98`, not the v7 reviewed here. [Correctness 10](lorentz-jet-rigidity.review10.md) `52ac81125db9e482f4ff8bb935b49ad60bf1269f81ffeae9c8c0c1bbc7cdb27a` and [physics 11](lorentz-jet-rigidity.review11.md) `b913fdd440fb6f33caf23089c48d968ec007119ffa7036566681821c94bd339c` concern that v6. They did not review the integrated proofs. The earlier pair described at 06 checked .39–45, **not** .46–48. See §6 below for the two exact separate journal targets.

| Request | Disposition on these bytes |
|---|---|
| R17v6M1, S10e | Addressed: $T^{\rm src}_{ab}$ and $r_\alpha$ in §3.4 and the key; no change of contraction. See notation caution below. |
| R17v6L1, R17v5L1, S10.8 | Both explicit `\cdot` operators survive my `markdown_it` CommonMark parse without a link or comma. **Open** downstream math/typeset rendering; no installed TeX/KaTeX/MathJax renderer found. |
| R17v6E1 | .30–30a integrated as a sufficient estimate only. .29b–c, .31–32a, .33 remain delimited as in §§2–3 below. No uniqueness of a state or shift. |
| R17v6E2 | .34, .34a, .35–38 checked in §2 including zeros, joins, both orientations and finite ends. Accept conditional reading only. |
| R17v6E3 | .39–45, .43a, .44a–b, .45a–b checked in §§3–5, including all-geodesic continuation and separate finite term. Accept analytical scope, subject to clarifications. |
| R17v6E4 | .46–48 pass the full-tensor and equality tests in §4. Not a statement about an arbitrary conformal chart or ordinary free-field counts. |
| R17a, R7, S10a, S10.2 | Met: keep plane provenance and A08a/Track B comparison, not a second general FRW classification. |
| R17b | Optional weighted comparison met; decline global splitting, §7. |
| R17c, c.1 | Met: five laws, positivity, joint sign and bounds, degenerating fourth derivative, exact second clause; §§2,8. |
| R17v3E1, E2; R17v4E1, E2 | Half-range form and corner; outer bound and corrected polytope: checked §2. Analytical only. |
| R17v5M1, M2, M3, P1 | Weighted expansion, old symbol collisions, proof-specific stopping point and floors addressed. No estimate of bare expansion from zero weights. |
| R17v5M4, P3; A08e-P5, R24e, R24v3E12, R24v4E5, R24v5E8 | Comparison identified and checked in §8, no sibling review conveyed. |
| R17v5E1 | Do not merge .25–27 (extra end rates and signed support test) or .28 (absolute ratio restriction) into the uniform claim or the strict bounded-flux root. |
| R17v4E3, E4; R17v5E2 | Throat, coupling minima and prescription changes distinguished, §3. State/boundary question open. |
| A08e-P1, R4, R6, R17v3C1 | Addressed: transport, cuts, extension, antipodal comparison, §3. |
| A08e-P2, R2, R3, R17v4P1, R17v5P2, S01d, S10b/1/6 | Physical dictionary, observer and simultaneous tests supplied. No transfer to the general small-and-slow question. |
| R5, S10d/7 | Full tensor signs and limits rechecked in §5; unknowns retained. |
| A08e-P3, P4, R17v3C2/L1, R17v5E3, S11b/b.2, S10.9 | Narrow comparisons supported at the primary locations in §7. S11a remains open. |
| R9, S10c/3/10 | Retain mathematical framing, separate from warp work and from any claim to a verified physics pipeline. |
| R1, S12b, S10.4 | Public export matched; historical replay and complete order unresolved, §8. |
| S12a | This role's independent run attached in §9. Require separate correctness review on the same digest. |
| R8, S12c, S10.5 | HOLD: human QFT-on-curved-spacetime specialist still required. No agent closes that gate. |

**New objections and editorial actions.** **R17v7P1:** qualify §3.6's “at time zero” as the positive-sign event. After reflection $q_{\rm ph}=-4/3$ is inaccessible at time zero. Use spatial origin and $|x^0|=\sqrt{4/3}$ instead; the norm and failure persist. **R17v7P2:** in §§3.5–3.7 distinguish $q_{\rm ph}$ from the oriented coordinate in the key too; $v$ changes sign and the radial direction changes causal character, not just time orientation. In §3.5 the tangent bound is on $0<w<1$, not on the primitive's interval $U\ge\mu_E$. **R17v7P3:** keep “locally Lipschitz” attached to the scalar exclusion; dropping it changes the answer (§5). For any .53 transfer add the earlier static radius in [17] below before discussing a possible sign discrepancy. None changes the fixed jet implication.

## 2. Which cutoff applies?

With $D=p^{-2}d/d\ell$ I get $Dm=(p-2Qp_1)p_2$, $DX=(p+Qp_1)p_2+Qpp_3$, $\ddot f=F\kappa-T$. The identity $(2m\theta)^{\displaystyle\cdot}=-2m\kappa-2(m-X)\theta^2$ is what cancels the extra Euler term. The formal-range estimates $|8\beta m|\le4c/3$, $|8\beta(m-X)|\le10c/3$ give the Riccati comparison on **both** ends. No division by $Q$, no continuity of $p_4$; $8\alpha Qp^3$ can vanish. Setting $p=Q=0,p_1=1$ and the rest zero would break rigidity without strict positivity.

At $9/20$ the simple determinant bound is $32/289$. At half the reweighted matrix has corner determinants $23/9,0,44/9,3$. A visit by $Q/H$ to a sufficiently narrow strip crosses zero because its derivative squared is $1-4mQ/H$; it cannot recur. Thus bounded expansion on the remote tails follows before taking the monotone limit. Bounded log excludes an infinite limit; uniform continuity and comparison with a primitive of the continuous quadratic form force that form to vanish asymptotically. A nonzero limit would select the exceptional corner, $\beta m\to1/12,\ \beta X\to-1/8$. Then the finite limits of the derivatives from (7b) must vanish, forcing $m+X\to0$, impossible. This is not integration of an uncontrolled last jet.

For the second correction, integrate $(U/q)'=(X-m)/q^2$ back from the outer end. A nonzero limit there either contradicts affine divergence or positivity at infinity; at a finite nonzero endpoint $H\to0$ and $qU^2=H(U-m)$ force $U\to0$. Above slope half, $b_q^{-1}-12(w-1/2)^2$ cannot increase outwards. Without a hit, bounded increasing $b_q$ gives a sequence of slopes tending to half at infinity. The resulting quadratic denominator yields the two correlated estimates (7c), not independent maximization of $m,U$. Since $\theta=-U$, the last clip in (7e) uses a **difference**. I enumerated intersections of all bounding planes (§9). At $15/26$ the minimum is $29279/12250000$. At $429/743$ the old exponent fails the box test, but $73/30$ gives $259202907551/144000000000000>0$. Matrix affinity, positive pivot and trace below seven suffice. A negative determinant of an enclosure is not an example. For $\beta=0$ use (7) directly; without the sign $2+\sin(q^2)$ has $U=4q$ along $q^2=2\pi j$ for positive integers $j$ even with zero cost at zero coefficients.

**End condition.** For $\beta\ne0$, bounded $U$ gives $\int\kappa=2\Delta U-2\int U^2$ on finite segments with increasing affine variable. Failure to diverge negatively on either half forces square integrability there. Even at a finite argument endpoint zero, $H\to0$ and bounded slope give $H=O(|q|)$; the same ratio is bounded at the other possible ends. Thus $\dot U=U^2+HX/q$ is bounded on a tail, yielding $U\to0$ and an ordinary convergent integral (.34a), not necessarily absolute convergence from this argument. Averaging $H'=2U$ gives the rate at infinite argument. The converse rate-to-integrability implication is not used.

I get $D(qg_sU^3)/U^2=g_s(4U+3X-3m)+wg_s'v/12$ where the quotient exists, with the multiplied identity also at zero. The slopes at $0,3/5,13/20$ are $0,432/125,0$ from both sides; the last constant is $1637/2500$. The slack coefficients $4-3g_s/4$ and $2-g_s/2-wg_s'/12$ exceed 3 and 1. For $w\le0$ one has $7/240$; for $0\le w\le11/20$ I get the three strictly positive Bernstein lower controls by subdivision (§9). From $11/20$ to $3/5$ the quartic bound starts at $1479509/60000000>11/500$ and increases. Through one, $4-24(2/5)(371/1000)$ covers both the possible loss $0.234(4/5)$ and the claimed excess; above one use the sign of $\beta U$. Thus the **modified** flux increases at least by $(17/31250)U^2$ per argument in addition to $HN$ through $94/125$.

Reflection reverses argument, affine variable, odd jets, **both coefficients** and flux, preserving slope and the selected-end rule. At a finite end $qU^3=HU(U-m)\to0$ and positive limiting lower flux forces unbounded drift of $f$. At positive infinity for negative coefficient, $m\le U$ gives the enlarged rectangle with determinant at least $22195/315844$; for positive coefficient this is the selected end, $H/q\to0$ implies $U\to0$, and both correction moduli ultimately stay below one. Future completeness forces $Y_d\ge0$ on these tails. The cubic lower bound on $|U|$ with sign of $\beta$ then drives $H$ negative or drives $\log f$ unbounded. This proves the conditional claim only. Products have constant nonzero $H/|q|$ at the relevant infinity and $\int\kappa=-\infty$. They do not disprove the conditional result or locate a sharp general threshold.

## 3. Tensor, domains and physical scales

**Independent reduction.** For $g=e^{2\omega}\eta$ with $\omega=-\log p$, put $t=\omega'$. Contracting the connection $\delta^i_j\omega_k+\delta^i_k\omega_j-\eta_{jk}\omega^i$ gives $-2\partial^2\omega+2d\omega^2-\eta(\Box_\eta\omega+2|d\omega|_\eta^2)$. In mixed indices use the identity and the flat-raised dyad $M=\eta^{-1}\mathsf J$, $M^2=qM$. The two coefficients of Ricci are $-H(12t+4qt'+8qt^2)$ and $8H(t^2-t')$, i.e. $u,8pp''$. The Hessian of $R$ has coefficients $H(2+4qt)R'$ and $4H(R''-2tR')$. Hence the third tensor's dyad coefficient is $(u+v-2R/3)8pp''=-64mpp''$. The residual's is
$$
8pp''F+4\alpha H(R''-2tR')/3=4N.
$$
Its trace is $-R-\alpha\Box R+\beta(R^2/3-3u^2-v^2)$. This proves (9) even when $q=0$ and $M$ is nonzero nilpotent; no eigenbasis or division by the slope was assumed. The computation in §9 tests both coefficients, not just the trace. The manuscript's symbolic recipe also retains the dyad by subtracting **only** the metric trace; I did not execute supplied code.

**Chord and extension attacks.** For straight tangent $n$, $2\eta(x,n)$ is constant. Only a nonzero value allows normalization to one and $k=Hn$, $d\ell=dq/H$, $G_{kk}=2p^3p''$, $E_{kk}=HN$. These projections have units length$^{-4}$; an arbitrary affine rescaling changes the mean. A negative $G_{kk}$ gives $T^Q_{kk}\le G_{kk}<0$ under the sign, not an inequality of tensor norms. Timelike shortcuts within the chart would be Minkowski shortcuts. This does not prove extension achronality. A hole off the line can leave that entire test unchanged; changing sheets can even destroy the single-profile inference (the line $x=(t_0,t_0-1,0,0)$ meets the negative-square shell only in the future). Only the **full inverse image** in Small6 would force all Minkowski coordinates after surjectivity.

* The two inversion patches extend flatly, not through the missing affine endpoint as the same jets. The bounded sine and sheet bump and their bounded logarithmic slopes give at most linear growth for $(x,V/H)$ with velocity $V$, since $(V/H)'_{\tau}=-2g(V,V)(p'/p)x$; hence full geodesic continuation. Both fail global sign at zero coefficients.
* De Sitter at $\alpha=\beta=L^2/48$ has $(c,f,F)=(1/4,11/12,7/8)$. Constant-square lines through zero are complete but carry no transport. The primitive $-4L^2/p$ diverges at only one maximal variable-chord end; both ends of a compactly contained argument cut are finite. The full hyperboloid has constant curvature, linear ambient geodesic equation, unchanged stress signs and all geodesics complete. Every finite null segment on its conformal cylinder travels less than the antipodal distance $\pi$ on the full sphere. This checks achronality anew, not by extending a chart conclusion.
* The polynomial slab has finite variable ends. At its center the spectral cost vanishes despite $N=30$ and nonzero dyad. Substituting $q=-10^{-3}$ gives the lower-limit values $731987996996999/750000000000000$ and $362992496996749/375000000000000$ of $f,F$; derivatives on the slab are positive. At the negative simple root $p=0$, $m=-qp'^2$, the full-component infima $1-16m,1-24m$ are negative (not attained); comparison on $[0,3]$ by the stated Bernstein controls and positive shifted powers beyond 3 excludes a lower interior value. Near that root $N/p\to2(q_--1)<0$. At $+\infty$, $p\sim q^3/6$ makes affine length finite but $R\sim-4q^5$. There is no regular finite null exit: constant-square lines are complete, every remaining possible finite exit has divergent scalar. This is an incomplete **inextendible** domain, unlike its thin cut.
* On either sign product, separated motion on a line and the complete de Sitter or hyperbolic factor gives all-geodesic completeness, with Cauchy time by the finite spatial travel bound on each finite time slab. On a connected same-dimensional $C^2$ extension, finite chains of local null segments have open reachability classes (four independent initial null vectors give an invertible endpoint differential at zero times). A chain out would have a first finite null exit. This excludes such extensions for the null-complete examples, not singular boundaries or all possible weaker regularities.

**Field and scale dictionary.** In curvature units multiply physical stresses by $8\pi G_{\rm N}$ with $\ell_P^2=G_{\rm N}\hbar$. The trace in conformally flat geometry is $\alpha\Box R-\beta\mathcal E_4/2$, $\mathcal E_4=2R^2/3-2\mathrm{Ric}_{ab}\mathrm{Ric}^{ab}$. Equations [1–3] below imply
$$
360\pi(\alpha,\beta)/\ell_P^2=(n_s+3n_M+v_1n_v,\ n_s+11n_M/2+62n_v),
$$
with $v_1=-18$ for the quoted zeta/point-split choice, $+12$ for dimensional regularization, two Majoranas per Dirac. Varying $+\hbar\zeta\int\sqrt{-g}R^2$ with $-2\delta/\delta g^{ab}$ divided by $\sqrt{-g}$ adds $2\hbar\zeta H^{(1)}$, so $\Delta\alpha=-96\pi\zeta\ell_P^2$, no change to $\beta$. A nonempty list has positive Euler sign. No nonzero minimum coefficient is required by the theorem. One scalar without the finite term allows $|R|\ell_P^2\le360\pi c$ from the scalar test, not a Planck-small bound. The stated de Sitter radius squared is $2\ell_P^2/(15\pi)$, $R\ell_P^2=90\pi$.

For products write $\varsigma=\operatorname{sgn}q_{\rm ph}$. Since $\kappa=-1/(2L^4)$ the sign requires $\varsigma(\alpha+\beta)\ge L^2/2$; spectral cost is at least $3/4$, with equality at $\varsigma L^2(1,3)/8$ and $f=3/4,F=0$. Positive lists $(n_s,n_v)=(58,1),(13,1)$ without spinors give numerators $(40,120),(25,75)$ respectively, $R\ell_P^2=27\pi/4,54\pi/5$. At fixed $r_\alpha=\alpha/\beta>-1$, $\beta>0$, the minimum is $\max(3|r_\alpha|,1)/(1+r_\alpha)$. A different optimum $D_*K=1/4$ needs equal coefficients $\varsigma L^2/4$, $c=3/2,f=1/2,F=0$. Shifting $\alpha=-L^2/2-\beta$ on the negative product reproduces the **sum**, with $|\alpha R|>3$, not the negative pair of field coefficients. Before rigidity lower floors for $(f,F)$ are $(10/11,6/11),(5/6,1/6),(21/26,1/26),(600/743,28/743)$ at $3/11,1/2,15/26,429/743$; at $94/125$ the elementary pair is $(281/375,-19/75)$. Only $f$ is needed for the weighted end. After rigidity both are one.

**Simultaneous amplitude and rates.** Fix the observer and take Euclidean component norms in adapted orthonormal frames; local spatial rotations preserve them, boosts need not. The extra conditions are $D_*\|\mathrm{Riem}\|\le\epsilon$ and $D_*^{j/2}\|\nabla^j\mathcal C\|\le\epsilon^j\|\mathcal C\|$ for $j=1,2$ and both $R,\mathrm{Riem}$. Nonzero variations need lengths at least $\sqrt{D_*}/\epsilon$. At a scalar zero the undivided first inequality propagates that zero along compact paths when $D_*>0$; $R_q=-72$ on the nonvertex cone breaks the test no matter how thin the cut. A Cartesian component ceiling on whole noncompact Lorentz orbits implies $p''=0$ from the time-time component; one chord does not give those orbits. Parallel curvature gives infinite variation lengths but costs $\sqrt{24}/48,3\sqrt{12}/8$ in the specified de Sitter and mixed-product examples. Spatial frames on the de Sitter factor need only be local; no global tangent pair on $S^2$. Zero coefficient scale makes the extra tests vacuous.

**Further bound (review only).** Even on a cut, $|R|\le\sqrt6\|\mathrm{Riem}\|$: in the double trace there are six sectional components with weight two, each counted at least four times in the full squared norm. Each Ricci component sums at most three entries; Cauchy–Schwarz and summing give $\|\mathrm{Ric}\|\le\sqrt3\|\mathrm{Riem}\|$. Raising one index only changes signs, and spectral radius is bounded by Frobenius norm even at a Jordan block. Hence $c\le\sqrt6\epsilon$ can be used on the chord. At $\epsilon\le429/(743\sqrt6)$ the **component bound alone** suffices with the other §2 premises. This does not need orbit coverage or derivative control and does not remove the profile, chord or residual assumptions.

**Changed laws.** For a radial traceless conserved addition with mixed dyad coefficient $B_0$, the metric coefficient is $-qB_0/4$ and conservation gives $q(B_0/p^4)'+3B_0/p^4=0$. Smoothness at a nonvertex cone kills the constant, not on separate products. There the addition is $(C_s/4)H^{(3)}$ and restoring the tuned residual requires $C_s=4(\alpha+\beta)-2\varsigma L^2$. Its size divided by $L^2$ tends to two; the disappearing original costs omit this new stress. On the distinct cosh throat of reports 10–11, in their dimensionless notation $A_t,B_t,S_t$, checking the two endpoints of the affine-in-$Z$ crossing ratio gives $A_t\ge B_t+3/2$, $B_t\ge3/4+S_t/6$. Unshifted cost at least nine; with both signs allowed $3/2\le A_t-B_t\le5\max(4|A_t|,|B_t|)/4$. At $(3/10,-6/5)$ **all** $S_t\le-117/10$ work; only equality cancels the whole crossing ratio. The scalar crosses zero with nonzero derivative. The complete cosh warp does not supply Cauchy evolution through missing timelike conformal edges. No free-field negative weight, boundary condition or state inferred.

## 4. Zero box: attacks on the sign, mean and first contact

Reflect for physical negative sign so the selected end is increasing in $q$ and $\ell$, negating odd jets, $m,X,u,v,R$, not $N,\kappa,F$. Use length unit $\sqrt{8|\beta|}$ below; mixed entries are in $b_E$, affine projections in $b_E^2$. This is not a symmetry of WEC.

**.39–41.** In these units $F=1-m$, $N=2Fpp''$, $(F^2)'=-(1-2w)N$. A positive branch throughout is convex; any nonzero tangent bounds $p$ below in one direction by a positive line and gives finite affine length, even at a finite endpoint. At a nonpositive point $m\ge1$. If $U<0$, then $q<0,w>1$. Monotonicity of $F^2$ on this component prevents a backwards sign escape even through a zero interval. The component cannot end on the left at $w=1$; integrating $p'/p<1/q$ backwards gives a linear lower bound, again impossible. Thus $U>0,w<1$. A later positive component would have to enter at $w\ge1/2$ and $q>0$; convexity gives $qw'=w(1-w)+q^2p''/p$, forbidding a downward crossing of half. Then $F^2$ cannot return to zero and affine divergence fails by the tangent argument. Concavity on the nonpositive tail includes interiors of zero sets: if $p''\ne0$ there, $m'=0$ forces $w=1/2$ locally, hence strict concavity. Continuity handles remaining boundaries. No division through $F=0$.

The increasing tail reaches positive infinity, $0<w<1$. If $m\ge\mu>0$ there, $0<q/H\le1/(4\mu)$ and $(q/H)^{\displaystyle\cdot}=1-2w$ imply mean slope $1/2$. Since $U\ge\mu/(1-w)$, $\min(U^2,12\mu^2)$ dominates the tangent $\mu^2(16w-4)$ by convexity and the tangent's supremum on this slope range. Multiply $B=U^2-\dot U\ge0$ by $\min(1,12\mu^2/U^2)$; its derivative term has bounded primitive in $U$, unlike $U$ itself. This gives upper mean $-8\mu^2$ for $\kappa$. At $\mu=1$ it is $-1/(8\beta^2)$ in (10), sharp for $H=4q$, $L^2=2|\beta|$. The integral uses positive measure, not a signed reversal or principal value. A finite selected integral excludes every nonconstant case without a cap.

At $c\le1$, any zero of $F$ has $X\le-1$, excluding nearby convex positive coupling at positive $q$. The nonpositive branch thus fills the positive part. More generally $u=8m+4\dot w\le8\mu$ gives $\dot w\le2(\mu-m)$, so $w\downarrow1/2$, $H/q$ and $w(1-w)$ both nondecreasing. Their product $m$ cannot ever exceed $\mu$, else $w$ would decrease at least linearly. Equality forces $w=1/2,H=4\mu q$; a positive lower endpoint has finite cost and crossing zero would violate positivity. This is a profile classification, not uniqueness of the spacetime. If the argument is full and $c<3/2$, $X(0)=0$ gives $F(0)>0$; the barrier excludes an earlier crossing, and a first positive-argument zero requires $X<0$ contrary to convexity from the left. Both costs and the strictness at the thresholds are justified.

**.42–45: full-axis attainment.** On $q=-t_E<0$, $1+2t_E e^{-1/(8t_E)}\ge3/4+2t_E$ bounds the slope integral by $2/3$. The exponential correction is flat at zero, $0<t_Ep''/p'<2$, $0<m<1$, $-2m<X<0$. On the positive side $H''=2(1-P_a)$ matches all derivatives. In the transition $H-U^2=2(1+q)I_a-I_a^2-\mathbb E[(q-a_E)_+^2]\ge0$, and $1-U^2/H\le2I_a/(1+q)\le2P_a/27$. Hence $25P_a/27\le J_a\le P_a$. The endpoint bounds give $qU/H\ge(5/4)(9/4)/(7/3)^2>1/2$ and $qU/H<1$; $0\le m'\le P_a$ implies $m\le1+P_a/12$. Thus $X=-qJ_a$ offsets the increase of $12m$ in $u$ and of $48m$ in $R$; $v\ge-4$. Past the transition $H=2C_a q-D_a$, $m=C_a/2-C_a D_a/(2H)$, $X=m-C_a$. This proves the global maxima $c=3/2,R=48$, reached on the plateau, $f=1$, $\inf F=1-C_a/2<0$ **not attained**, without a grid. At $4/3$, $R'=72 C_a^2D_a/H^2$; using the transition bounds gives $2\sqrt{|\beta|qH}R'/R>0.4$ in these units. See P1 above. At the plateau even the adapted component cost is $\sqrt{24}/2$.

Every variable chord has divergent affine ends (bounded square at one end, linear at the other), constant-argument lines are complete, and full Minkowski causal structure gives global hyperbolicity and achronality. To test non-null escape, conserve $x\wedge V/H$ by the velocity equation above. If its signed square is $j_*$ and $g(V,V)=s_g$, $(dq/d\tau)^2=4(s_g qH-j_*H^2)$ in physical coordinates is bounded by a constant times $(1+|q|)^2$, also for the reflected metric. Thus no finite-time escape in argument, then none in $(x,V/H)$ by bounded coefficients. This proves **all-geodesic** completeness, not just null completeness, and the chain argument gives regular inextendibility. A finite-argument cut has a regular finite end, not this property.

**.46–48: pressures.** Direct mixed substitution gives $G_r=-12m$, $H^{(3)}_r=(v-3u)^2/12=48m^2$, $d_r=6m(m-2)$, $d_r-d_t=8X(1-m)$. Reflection negates both entries and switches radial signature. At $m=1$ the dyad vanishes **even on the cone**, so the physical negative-sign tensor is $+6g$, violating WEC. A nonconstant solution with that WEC must have $F<0$ everywhere, hence a positive-slope concave profile, impossible on an argument line unbounded below. On positive oriented arguments the radial direction is now timelike, $\rho=d_r$, $P=-d_t$. WEC requires $m\ge2$; taking $\mu=2$ above gives mean at most $-32$ and cost-two equality $H=8q$. DEC also requires $d_r+d_t\ge0$, equivalently
$$
\dot w\ge m(4-m)/(2(m-1)),\qquad u\ge6m^2/(m-1).
$$
For $c\le4$, $2\le m\le4$, so $w$ increases weakly to half from below by the mean, and $m'=(1-2w)pp''\le0$. Any value below four would force a positive lower bound on $\dot w$ forever. Thus $m=4,w=1/2,H=16q$. As before only the full oriented positive interval works. The open static products give $(\rho,P)=(-6,6),(0,16),(48,48)$ at $m=1,2,4$ and $F=0,-1,-3$. The adapted curvature costs $\sqrt{12}m/2$ exclude a small regime, though rates vanish. These negative signs are not ordinary free-field prescriptions.

## 5. Residual versus realization

These are **global pointwise** verdicts unless a point is named. Order NEC/WEC/DEC/SEC, Y holds, N fails somewhere, ? not determined. A negative null projection rules out all four by continuity. The table concerns (8), not an arbitrary state.

| Case | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| Only residual all-null sign given | ???? | ???? | Y??? |
| Constant and inverted flat cases, flat extensions | YYYY | YYYY | YYYY |
| Sine or sheet bump, zero coefficients | NNNN | YYYY | NNNN |
| Tuned de Sitter and extension | YYYN | YYYN | YYYN |
| Nilpotent point or sufficiently thin slab | NNNN | NNNN | YNNY |
| Full positive polynomial component | NNNN | NNNN | NNNN |
| Mixed tuned products, exterior / timelike | NNNN | NNNN | YYYN / YNNY |
| Pure Euler cost one and smooth full axis, positive / reflected | NNNN | NNNN | YYYN / YNNY |
| Negative Euler WEC / DEC first contacts | NNNN | NNNN | YYNY / YYYY |
| .49 positive SEC product and .50–52 ovals, either reading where applicable | NNNN | NNNN | YYYY |
| Unspecified state replacing the model | geometry dependent | ???? | ???? |

For de Sitter the three tensors are negative multiples of $g$ and $H^{(1)}=0$. At the nilpotent point $G=-8\mathsf J$, $T^Q=-144g-128\mathsf J$, $E=144g+120\mathsf J$: a boost suppresses the null dyad on timelike unit vectors, defeating WEC. Strictly negative trace-reversed metric coefficient and nonnegative dyad give SEC nearby. On the original tuned products $E=-3\varsigma g/(2L^2)$. The radial-first bare $H^{(1)}/6=H^{(3)}=K^2\operatorname{diag}(3,-1,-1,-1)$ is YYNY on the exterior, NNNN on the timelike cone. Both weighted pieces are NNNN at the original mixed tunings. With the negative-product compensation the first piece stays NNNN but $-\beta H^{(3)}$ is YYYY. The independent product addition for $C_s>0$ has the bare signs, for $C_s<0$ gives NNNN / YYYY, at zero YYYY. A restored sum has the tuned table, not an admissibility proof.

For the smooth example $q>0$ has spacelike radial direction, $d_t\le d_r<0$, so $-d_t$ dominates pressures. At $q<0$, $0\le d_t-d_r\le16m(1-m)\le-2d_r$, giving DEC there too. The plateau $-6g$ defeats SEC. After reflection $+6g$ defeats WEC, but $d_r-3d_t>0$ on oriented $q>0$ and $-d_r-d_t\ge0$ on oriented $q<0$ give the SEC sums with the null sign. Use continuity at zero. The table's $G,T^Q$ columns on both examples follow already from the negative tail.

**Field split.** Positive $\beta=n_s\ell_P^2/(360\pi)$ with $\zeta=n_s/(34560\pi^2)$ cancels the box term. $R_{\max}=6/\beta$ needs at least 6786 scalars to put the scalar strictly below one Planck unit; replication leaves the cost unchanged. For Track B's assignment $Q_q=-\beta H^{(1)}/6-\beta H^{(3)}$, $Q_{\rm grav}=\beta H^{(1)}/6$, $\mathcal T=G-Q_{\rm grav}$, the pointwise projection is $(1+\beta R/3)\kappa-\beta\ddot R/3$ for $\mathcal T$, **not** just the first term. On the linear tail $R=12C_a-36 C_aD_a/H$, so $\ddot R=O(H^{-1})$, $\kappa=-2C_a^2$. Dividing the limiting projections of $E,\mathcal T,Q_q,Q_{\rm grav}$ by that constant gives respectively $1-C_a/2,1+C_a/2,C_a,-C_a/2$. Thus the first and last integrals diverge positively there, the middle two negatively. The other end has finite total contribution since $p''=O(|q|^{-3})$. Even $Q_{\rm grav}$ is **NNNN**: on $q<0$, $\kappa,R>0$ and $R$ must increase somewhere then reach zero slope at zero, hence $\ddot R<0$ somewhere, making $\beta(\ddot R-R\kappa)/3<0$. $Q_q,\mathcal T$ are both NNNN. On positive-sign Euler products, the same assignment gives $Q_{\rm grav}$ YYNY, $Q_q,\mathcal T$ NNNN. The canonical **residual** below does not realize any of these assigned quantum tensors.

**Classical scalar.** Write $E=A_Eg+4N\mathsf J/H$. Bianchi, the contracted Hessian commutator and vanishing Cotton tensor give conservation. Where $N>0$, $\phi'=\sqrt N/p$, $\mathcal V=-A_E-2qN$ give $|d\phi|^2=4qN$ and the exact canonical stress; the scalar equation follows from conservation and extends through an isolated vertex by continuity. The slab construction fails into $N<0$. For a finite positive-kinetic canonical multiplet on the smooth example's plateau, every null contraction is a sum of nonnegative squares and zero, so all gradients vanish and the constant field value is critical. On adjacent positive-square Lorentzian slices the null tangents span the slice; saturation forces locally radial fields. At $5/4$ the coefficient $4qH$ of the radial second derivative is nonzero. Locally Lipschitz force and regular kinetic terms imply constant continuation by ODE uniqueness, contrary to $N>0$ in the transition interior. This does not use a Cauchy theorem on a timelike hypersurface.

**New analytical boundary case, not in v7: one $C^2$ canonical scalar does work with a $C^1$ potential and non-Lipschitz force.** Use the positive-sign smooth example. $N$ is smooth nonnegative, zero on $[0,5/4]$, strictly positive on both complementary intervals. Set $\phi(q)=\int_0^q\sqrt{N(r)}/p(r)\,dr$. The square root is $C^1$ with derivative tending to zero at each join: on a small symmetric neighborhood bound $|N''|\le M_0$. For points sufficiently near the join, the displacement $-N'/M_0$ stays inside (use $N'=0$ at the join); Taylor and nonnegativity give $|N'|^2\le2M_0N$. Shrink the neighborhood so $M_0\to0$. Thus $\phi''$ extends by zero. The plateau has a single potential value **6**, so define $\mathcal V(\phi(q))=-A_E-2qN$ consistently, using monotonicity on both sides. Off the plateau
$$
\mathcal V_{,\phi}=\Box\phi=4qH\phi''+(8H-8qU)\phi'.
$$
Both one-sided limits are zero. Continuity of the potential and the mean value theorem in field space give a $C^1$ join with derivative zero. The equation then holds on the plateau as well. At $q=-t_E\to-\infty$, $p\to p_->0$, $p'\sim1/(4t_E^2)$, $p''\sim1/(2t_E^3)$; the explicit slope has a differentiable power expansion in $1/t_E$ there. Hence $\phi'=O(t_E^{-3/2})$, $\phi''=O(t_E^{-5/2})$, $\mathcal V,\Box\phi\to0$ and the potential extends by zero below the finite lower field endpoint. At positive infinity $\phi'\sim\sqrt{(C_a/2-1)/2}/q$, so no finite upper field endpoint. This realizes the **residual only**, with a nonnegative potential by the pressure bounds ($\mathcal V=-(d_r+d_t)/2$ off the cone). The force cannot be locally Lipschitz at the plateau value by the preceding uniqueness argument. It is not evidence of stability, uniqueness or a fundamental matter model.

**Quantum qualification.** A more specific conditional candidate for $Q_q$ is available than trace matching. For a conformally coupled massless scalar use the Minkowski vacuum and $\Omega=1/p$, $W_g(x,y)=W_\eta(x,y)/(\Omega(x)\Omega(y))$ on the full chart. On the exterior or cone restrict first to the causally convex globally hyperbolic flat domain (a causal curve cannot leave into the future cone and return, or enter the past cone from outside). The physical tests acquire weight $\Omega^3$, retaining positivity, commutator and microlocal spectrum by [18]. **Additionally** adopt the local stress transformation of [19], zero flat stress and the same finite terms. This yields $Q_q$ for the positive-sign scalar split, not the net $T^Q$, without invoking the compact-support hypothesis of an excited-state ANEC example. No such argument picks an arbitrary $C_s$, a negative free-field Euler sign, a boundary state on the cosh throat or a spinor/vector state. Specialist review of renormalization, domain and self-consistency is outstanding. This is not a quantization of $E$.

## 6. Separately commissioned journal tests — not manuscript claims

I isolated the [20 journal](../../logs/20261230T200002Z.md) first **8599 bytes**, SHA-256 `1a7a3edea3242654637c0f4fe818dc4e04e9052dea746fc13b590802a981301d` (.49–53), and separately **1769 bytes** beginning at the LF before “A sharp mean without a spectral cap”, zero-based byte 23503, SHA-256 `94000fb7be239eaf8a90fca43e23f83140772985d8dad30d77d6bfbe74583f9a` (.54). Findings here have no receipt. The [earlier .8a–d](../../logs/20261229T120003Z.md#sharp-gaps-on-complete-open-slices) `4914ca75e9b1` already gives the open negative-sign costs 1, 2, 4, static stiff endpoint and nearby periodic metric perturbations. Its dimensionless open variable is $m/2$, not $q$ here. Do not claim these as discoveries of .49–54.

**.49 — accept the pressure dual, not a WEC dual.** Positive-sign SEC excludes $m=1$ since $-6g$ fails SEC. The sign barrier and convex alternative therefore force $F<0$ throughout a nonconstant solution. Concavity excludes the full argument axis. On positive arguments SEC adds $\rho+\sum_i P_i=d_r+d_t\ge0$ to $d_r\ge d_t$, hence $d_r\ge0$. This is precisely the pressure bound in §4 for reflected DEC. It proves the cost-four lower bound and unique first profile, with $d_r=48,d_t=-48$ attaining all four tests. Positive DEC alone would give the **opposite** upper inequality $d_r+d_t\le0$; imposing both explains saturation.

**.50–51 — ovals and matter.** At saturation $X=-3m(m-2)/(2(m-1))$. Put $\lambda=q/H=w(1-w)/m$. Directly $\dot\lambda=1-2w$, $\dot w=m+X$, $\dot m=(1-2w)X/\lambda$, giving $d[m(m-2)\lambda^3]/d\ell=0$. Thus $J=(m-2)[w(1-w)]^3/m^2$. Both positive factors vanish at their outer limits and peak uniquely at $4,1/2$ respectively. Each $0<J<1/512$ cuts out a single compact regular oval: two slope branches meet at simple roots of $64Jm^2=m-2$. The vector field has no zero there, giving finite affine period. At the maximum it is stationary. The missing edge $m=2$ would be invariant by local uniqueness at $0<w<1$ and force $\dot w=2$ forever, impossible. Reconstruct $\dot{\log q}=1/\lambda$, $H=q/\lambda$: $\dot{\log p}=(1-\dot\lambda)/(2\lambda)=m/(1-w)$ and $X=\dot w-m$ verify the original jets. Bounded positive $\lambda$ gives the whole positive interval; a period dilates $q$, not an identification of events.

I get $u=6m^2/(m-1)$, $v/u=(4-m)/m$, $c=3m_+^2/[4(m_+-1)]$, $\min F=1-m_+$, $f=1$, with larger root $m_+>4$. At $J=1/576$ the turning values $3,6$ give cost $27/5$, not four. $\kappa=2X/\lambda$ is strictly negative periodic and $T^Q_{kk}\le\kappa$; neither integral is finite. The residual has $d_r=-d_t=6J/a^6$ for $a^2=\lambda$, $s=\tfrac12\log q$. With $\phi_s=\sqrt{12J}/a^2$ the absolute squared gradient is $12J/a^6$, spacelike outside or timelike inside, and $\partial_s(a^2\phi_s)=0$ proves the wave equation. This is a genuine massless canonical **residual**, no scalar monodromy condition on a covering coordinate. It is unlike the smooth plateau. For positive compensated scalars $R=12m(m+2)/(m-1)$ in oriented units reaches its maximum at $m_+$ (on $[2,4]$ it is at most 96). Thus even the limiting product needs $n_s>4320\pi$ for a strictly sub-Planckian scalar. For this split, period integration makes $\int Q_{{\rm grav},kk}=-\beta\int R\kappa/3>0$, so $\mathcal T,Q_q$ are NNNN. This alone does **not** decide all pointwise tests of $Q_{\rm grav}$ on general ovals (???? here).

**.52 — accept with domain qualification.** The reference products have complete factors. On the exterior, de Sitter time bounds both radial and spherical travel over finite time; in the timelike cone, $s$ bounds hyperbolic travel. Thus the slices are Cauchy, preserved by the positive rescaling. Chords are achronal by the flat chart; bounded positive $a$ and inverse imply two affine ends. For all geodesics use proper normal coordinate $dr=a\,ds$. The projected slice velocity multiplied by $a^2$ is parallel in the slice. Its conserved signed square $j_f$ gives $\pm\dot r_\tau^2=g(V,V)-j_f/a^2$ with the normal sign, bounding normal speed; slice parameter grows at bounded rate $a^{-2}$. Complete slice motion and regular coefficients then exclude finite exits. Thus no regular extension as above; cutting away finite arguments can destroy completeness. As $J\uparrow1/512$, periodic data shrink uniformly to the equilibrium. The smooth autonomous vector field, also after multiplication by $2\lambda$ to use $s$, makes all fixed positive-order derivatives of $a$ uniformly small. The slice curvature is parallel intrinsically; derivatives of the normal projector in adapted frames are controlled by $a_s/a^2$ and its derivatives. This controls first and second curvature rates relative to nonzero limiting norms, **not** over arbitrary boosts. The component cost tends to $2\sqrt{12}$, not zero. No stability inference.

**.53 — equation overlap, add [17].** In physical cosmic time $t_c$ put $h=(da/dt_c)/a$, $Y_o=h^2-a^{-2}$, $b=|\beta|$ for the negative sign. Inserting open FRW Ricci in (8) gives
$$
\rho=3(Y_o+bY_o^2),\qquad \rho+P=-2(1+2bY_o)(dh/dt_c+a^{-2}).
$$
This is [16] (6)–(7) with $8\pi G=1$, dark radiation zero and $\alpha_{GB}=b$; the pressure equation follows directly, not by dividing at a turning point. For $k=-1,a_s=1$, keeping their $C$, their (25) inserted into (7) gives $1-2\alpha_{GB}+2\alpha_{GB}C^2+3(1+\omega)[\alpha_{GB}(1-C^2)-1]/2=0$. The displayed (28) instead has plus one inside. At $C=0,\omega=1$ the former gives 2 while (29) gives $-4$. More importantly **[17] (2.12)–(2.15) already give** $a_0^2=\widetilde\alpha k(1-3\omega)/(3\omega+1)$ and $\rho=6(3\omega+1)/[\widetilde\alpha(1-3\omega)^2]$: here $a_0^2=b/2$, $\rho=6/b=48b_E$. Compare background equations only. Neither that paper's perturbation analysis nor [16]'s positive-$C$ discussion proves these exact ovals; no publication error, theory equivalence, stability or novelty claim warranted.

**.54 / R17v7E1 — accept selected-end mean without cap.** The pressure bound exceeds $2(4-m)/3$ by $(m-4)^2/[6(m-1)]$ and gives $-\dot w\le m/2\le U/2$. Since $U\ge4wm$, $U^2\ge16U-64\ge L_w=256w-64-96w\dot w$. For $U\ge2$ use $a_c=\min(1,10000/U^2)$ with integrable tail and bounded primitive $A_c$. Then $B+\dot A_c=a_cU^2+(1-a_c)B$. Up to 100 this dominates $L_w$. Above 100, $B=(U/w)(m-\dot w)\ge U\max(0,-\dot w)$ since $0<w<1$. The margin over $L_w$ is therefore at least
$$
10000-192-\max(0,96-U+10000/U)U/2.
$$
Where the maximum is positive this is $4808+U^2/2-48U$, increasing from 5008; elsewhere it is 9808. This alternative continuous estimate checks both ranges, including arbitrarily large isolated endpoint slopes. Integrate to obtain $\int B\,d\ell\ge64\Delta\ell-128\Delta\lambda-48\Delta(w^2)-\Delta A_c$. All three errors are bounded; $\lambda\le1/8$. Hence upper mean $\le-128$ or **$-2/\beta^2$** with (10), on the selected end with positive measure. The $m=4$ product attains it. On each nonstationary oval the bound is strict: average over a period without clipping and retain the positive average of $(U-8)^2$ (at the two turns $U=2m$ differs). This does not classify all equality profiles. No spectral cap, arbitrary affine rescaling or identification with cosmic/conformal time used.

## 7. Primary texts checked

Numbers 1–13 follow v7. I opened the primary PDFs at these locations, except the four explicitly unchecked items in 13. I did not infer historical priority from a search or an abstract.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), (3.4)–(3.9) and paragraph after: $-a\mathcal E_4+c_{\rm W}C^2+d\Box R$, Majorana counts and freedom to shift $d$. Their wall state is not selected by the trace on this chart.
2. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1), (2.13a,b), (4.2)–(4.3): first tensor equals ours, third is minus ours. Their conformal-vacuum coefficient numerators use spin-half weights 6 and 11. Homogeneous radiation is additional data.
3. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), (2.5)–(2.10), (2.13), (2.15)–(2.18), (2.27)–(2.28): Dirac convention, explicit vector scheme switch, Euclidean finite action and radiation constant, closed de Sitter continuation. Do not import a Lorentzian variation sign from that action or rely on the printed factor in (2.14).
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), §2 (1)–(3): the Lorentz-invariant metric and scalar ansatz already occur, with opposite signature and argument; minimally coupled Einstein-scalar problem, not (8).
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2 and (4.2): zero background null curvature and complete **background** geodesic for the constant/decay/violation alternative; bounded factor or reciprocal for completeness transfer. Rescaled completeness alone is different, and $F\kappa\ge0$ on a nonpositive branch is not null convergence.
6. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), (24)–(27): positive horizon entropy weight, logarithmic derivative added to area expansion. At $\beta=0$ identify $e^{\rho_{\rm hor}}=f$, area expansion $2\theta$; no event horizon follows.
7. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Definitions 1.2–1.3, Theorem 1.6(i) and following paragraph, (4.7), proof after Lemma 5.2. For potential $-\log f$ and synthetic dimension five the weighted Ricci projection is $\kappa-\ddot f/f=(T+8\beta m\kappa)/f$, not the expansion. Printed weighted-completeness proviso excludes finite five; the proof uses weighted completeness to pass to the conformal metric. The measure here is $f\,d\ell$. A floor controls this chord, not the theorem's global curvature or null completeness.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1), (2), (11)–(13), (16)–(18): spatial flat warp, derivative term removed, non-anomalous sign in a flow argument. No assertion of an erratum or numerical identification of anomaly coefficients.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.5)–(3.11): radiation, cosmological constant, first-order substitution and division by nonzero scale velocity at (3.8); not a passage through a stationary point of an exact branch.
10. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2), (3), (6)–(9): opposite fluid convention, metric $f(R)$ with Hessian in focusing distinct from the matter sign. Not a criterion for the extra Euler polynomial.
11. [Simon 1990, author scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf), p. 3730, end §V and §VI: small corrections motivate perturbative constraints and excluding non-Taylor branches; quantum origin alone does not. Vacuum discussion qualified for matter.
12. [Simon 1992, author scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf), pp. 1954, 1957–58, (6)–(9), (32)–(38): first-order left-side local corrections, closed matterless reduced solution with shifted cosmological constant, not an identification of his third coefficient with $\beta$. At fixed counts and $G_{\rm N}$ the tuned radii squared here shrink with $\hbar$; the high-correction branch is not justified by that expansion.
13. **Unchecked, S11a:** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson 1983](https://doi.org/10.1103/PhysRevD.28.271), [Anderson 1984](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X). APS and ScienceDirect PDF requests returned 403; metadata/landing pages do not check the equations or corrections. Hold historical comparison.
14. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), §3 Proposition 2, (3.8), Appendix C proof using Proposition 7: positive periodic scale, or bounded open oscillations with regularity bounds, already imply negative-infinite effective total. Not a residual pressure or normalized jet mean theorem.
15. [Blitz v2](https://arxiv.org/pdf/2507.06385v2), (1), (3)–(4), §§II–III: round space and periodic time, anomalous density plus $C/a^4$ and cosmological constant, not stiff open covering evolution.
16. [Gohain–Bhuyan v3](https://arxiv.org/pdf/2404.01355v3), (6)–(7), (25)–(29): regularized 4D Gauss–Bonnet background with dark radiation. See §6 for the direct substitution and the restriction of the stability discussion.
17. [Li–Wu–Yu v2](https://arxiv.org/pdf/2004.02080v2), (2.12)–(2.15), (3.29): rescaled dimensional-limit equations and explicit static solution. Their open perturbative criterion $\omega>1/3$ is not a perturbation analysis of (8).
18. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2), Definitions 1.1–1.2, Lemmas 2.1–2.4: oriented globally hyperbolic conformal embeddings, wave and propagator weights one and three, microlocal transport. Not itself a renormalized stress formula.
19. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2), (5)–(7) versus (28)–(35). Before discarding derivatives their scalar coefficient is $-1/(5760\pi^2)$, their $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$; the zero-flat-stress term gives equal positive field coefficients after conversion. Their bounded compact-deformation example is not the present global factor. The local formula in §5 is an additional prescription, not endpoint cancellation by analogy.

## 8. Public evidence, chronology and applications

I compared raw files at [ac594619384a5e967345031d24b2ecf6b5ba4809](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) byte-for-byte against the local exports. For **each** project I obtained `Challenge.lean`, `src/Main.lean`, `src/Statements.lean`, `comparator.json`, `lake-manifest.json`, `lakefile.toml`, `lean-toolchain`, `SHA256SUMS`, `receipts.json`; all 27 match. I checked the seven named hashes per project and all accepted rows against the Challenge/Main pairs. Here P means paranoid, others plain; submission numbers are **reported**, not authenticated job records.

| Project · reported submission → receipts | SHA-256 Challenge / Main |
|---|---|
| [plane](../proofs/anec-small-plane/) · 132 → 88, 95P | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5` / `e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [jets](../proofs/anec-small-lorentz/) · 183 → 144, 145P | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` / `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [bounded flux](../proofs/anec-small-lorentz-rigid/) · 254 → 223, 224, 225, 227, 230, 232, 245P | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497` / `8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

The timestamps order the groups as shown, each record `accepted`, exit zero. Comparator configurations select `SmallCurvaturePlane.small_curvature_plane`, `LorentzClass.lorentz_class_rigid`, `LorentzRigid.lorentz_rigid` respectively, Challenge versus Main, Nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. Lean `v4.35.0`; nine resolutions agree: Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607` (short IDs for transitive pins; full in the matched manifests). Mathlib input tag `v4.35.0`, resolved commit, Lake commit request and recorded export HEAD are consistent. That does **not** recover the historical manifest warnings, dependencies, build cache or comparator environment. No formal job or supplied script executed. The [provenance limits](../proofs.md) stand: raw run logs and complete ordered pre-backfill evidence missing, **internal-only, not replayable as run**. Independent clean replay remains necessary.

* Jet Challenge 9–18 matches Main and (1) for `mL,XL,NL`; declaration 36–56 matches Main 215–235. Quantifiers: three real parameters and six functions on the whole line, upper cutoff, positivity, five pointwise `HasDerivAt` laws, three weighted absolute tests and sign, simultaneous pointwise vanishing. No onto primitive of $H$ assumed. The other conjunct checks just identity derivative, scalar bound and sign on the fixed constants; the stronger witness is analytical. Challenge's specification `sorry` is not the submitted proof. Main 238–340 uses $p^2\,\mathrm{dfL}$ and the compensator with unit weight and parameter $4m$; plane Main 11–181 matches jet Main 22–192. Plane Challenge 25–51 has two other conjuncts; no plane metric theorem is imported.
* Bounded flux Challenge 12–23 matches Main 80–91. Its argument is **not affine time**; its profile is positive bounded on all real arguments, with bounded correction, auxiliary coefficient and product with slope, differentiable profile, correction and flux, strict positive coercivity and two divergent primitives. [Small16 §9](../anec/round2/small16.md) `8341f24f82bf` uses a gradient square distinct from $N$. In §9.3 the hand coefficient is $-6+(6\alpha+4\beta)u+2(\alpha-\beta)v=-6+2\alpha R+\beta(4u-2v)$. The original strict $6/(6+8|\alpha/\beta|)$ cut can use the extra scalar bound to give v7's strict $6/\min(8,6+8|\alpha/\beta|)$; this improvement and the bounded-profile application are not in that root. [Small6](../anec/round2/small6.md) `b34b73fd3065`, [H9](../anec/round2/audit-G.md#L98-L101) `9f51da970cef` (first 101 lines `88931b2a4d59`) also matched the public snapshot. The old temporary calculations are not a replayable tensor job.
* The [early draft](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/6d93a11/research/papers/lorentz-jet-rigidity.md) `02ceaf872afd` and [first report](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/6d93a11/research/papers/lorentz-jet-rigidity.review.md) `347fde697cc2` coexist; order within that snapshot unknown. The [early bindings](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) and [later ledger](../../logs/029-draft-and-request-reconciliation.md) distinguish v1 reports 1–3 from the snapshot v2 `bcb61a880f45` with no established pair. The v1 positive-product verdict in report 3 is superseded by the negative radial null projection. The reported order then is v3 `7184aa9efc8b` (4–5), v4 `657291567e29` (6–7), v5 `edeae4361416` (8–9), v6 (10–11), v7 here. These are revision bindings, not complete public chronological proof history or transferable approvals.
* [Track B v6](non-frw-anec-counterexamples.md) measured `27b568b424d14708008a7add9dfd10c979bb311f8de6525554726021dec29160`: abstract, §1.3, §§6.1–6.2, Appendix A distinguish $3/11$, reproduced half proof, **v6** $15/26$ comparison and $3/4$ with full $L^1$ total. $U=-\theta_L$ there; their model/residual are $Q,D$. Scalar component cuts $10^{-2}$ at both orders are not the present norm test. The general Euler discussion is not restricted to transported profiles. [Flat v7](flat-frw-rigidity.md) measured `a16904c0e7394bc586535147a11c545895bda8b1d0515f5e4a49453465a5dba8`: global flat-chart sign and one complete null geodesic, Hubble cubic in (7)–(9), $9/11$ and positive-coupling comparison. A full argument line is not a full flat FRW slicing. Decline transfer in either direction without redoing the reduction.

## 9. Independent runnable calculation · S12a/b

I wrote and ran the following in isolation with **Python 3.12.3**, standard library only, command `python3 -I -` with the block on stdin. No repository imports or supplied code. Assumptions: four dimensions, v7 signs, real argument jets with positive inverse factor, oriented Euler units for pressure, normalized (7e) planes. The mixed reduction uses the logarithmic conformal connection of §3 above. The 384 rational jets, selected phase points and clip margins are **samples**, not proofs. The plane-intersection extrema and Bernstein controls are exact finite checks of the specified enclosures; the analytical arguments supply coverage, end limits and differential inequalities.

```python
from fractions import Fraction as F
from itertools import product, combinations
from math import comb

def eigen(l,r,s):
    return l*l-2*r*l/3-s/2+r*r/4

def pressure(m,x):
    u,v=12*m+4*x,12*(m+x)
    r,s=3*u+v,3*u*u+v*v
    return tuple(l-r/2+eigen(l,r,s)/8 for l in [v,u])
for n in (1,2,4):
    dr,dt=pressure(F(n),-F(n));print(n,dr,-dt)

# Mixed I and rank-one coefficients from omega=-log p.
# J^a_b=x^a x_b (flat lowering), J^2=qJ. Jets are q derivatives.
def check(q,p,h,j,l,z,A,B):
    H=p*p; t=-h/p; tt=t*t-j/p
    u=-H*(12*t+4*q*tt+8*q*t*t); c=8*H*(t*t-tt)
    v=u+q*c; R=3*u+v; S=3*u*u+v*v
    # R/24=2p h+q(p j-2h^2)
    g0=p*j-2*h*h; g1=p*l-3*h*j; g2=p*z-2*h*l-3*j*j
    R1=24*(2*(h*h+p*j)+g0+q*g1)
    R2=24*(2*(3*h*j+p*l)+2*g1+q*g2)
    a=H*(2+4*q*t)*R1; b=4*H*(R2-2*t*R1)
    box=4*a+q*b
    h1=2*a-2*box+R*R/2-2*R*u; k1=2*b-2*R*c
    h3=eigen(u,R,S); k3=c*(u+v-2*R/3)
    et=u-R/2+A*h1/6+B*h3; ej=c+A*k1/6+B*k3
    m=p*h-q*h*h; X=q*p*j
    N=p*j*(2+16*(A-B)*m-40*A*X)+8*A*p**3*(4*l+q*z)
    assert (R,u,v,ej)==(48*m+24*X,12*m+4*X,12*m+12*X,4*N)
    assert 4*et+q*ej==-R-A*box+B*(R*R/3-S)
    return et,ej,N
print('cone',*check(*map(F,[0,1,0,-1,1,0,1,1])))
for data in product([-2,0,3],[1,2],[-2,1],[-1,3],[-2,1],[0,1],[-2,1],[-1,2]):
    check(*map(F,data))
print('tensor grid ok')

# J on a pressure-equality oval and wave normalization.
# The two m roots at w=1/2 are 3 and 6.
for m,w in product(map(F,[3,4,6]),[F(1,3),F(1,2),F(3,4)]):
    X=-3*m*(m-2)/(2*(m-1)); lam=w*(1-w)/m
    dw=m+X; dm=(1-2*w)*X/lam
    dl=(1-2*w)*dw/m-lam*dm/m
    J=m*(m-2)*lam**3
    assert dl==1-2*w and (2*m-2)*dm*lam+3*m*(m-2)*dl==0
    assert (1-dl)/(2*lam)==m/(1-w)
    dr,dt=pressure(m,X);assert dr==-dt==6*J/lam**3
    if w==F(1,2):print('turn',m,J,(12*m+4*X)/8,2*X/lam)
# Mean clip: independent worst-case lower bound on B + dA/dell - L.
# When U>100 it suffices to keep the negative slope part of B.
for U in map(F,[100,101,150,199,200,300,100000]):
    print('clip margin',U,10000-192-max(0,96-(1-F(10000,U**2))*U)*U/2)

# All 3-plane intersections of inequalities in normalized y,z,t.
planes=[(1,0,0,1),(0,1,0,1),(0,0,1,F(371,1000)),(3,-1,-48,48*F(223,500))]
planes += [(-i,-j,-k,r) for i,j,k,r in planes]
def det(M):
    (a,b,c),(d,e,f),(g,h,i)=M
    return a*(e*i-h*f)+b*(f*g-d*i)+c*(d*h-e*g)
vertices=set()
for rows in combinations(planes,3):
    cols=list(zip(*rows));den=det(cols[:3])
    if not den: continue
    point=tuple(F(det(cols[:k]+[cols[3]]+cols[k+1:3]),den) for k in range(3))
    if all(sum(x*y for x,y in zip(line,point))<=line[3] for line in planes):vertices.add(point)
def minor(radius,nu,point):
    y,z,t=[radius*x for x in point]; M=(3*y-z)/24
    E=5*M-3*t; H=5*M+(z-y)/8-6*t
    return nu*(2-H)-(nu*(2-E)-2)**2/4
for r,n in [(F(5,7),F(12,5)),(F(143,200),F(12,5)),(F(143,200),F(73,30))]:
    print(len(vertices),min(minor(r,n,x) for x in vertices))
# Bernstein coefficients via de Casteljau subdivision, no function samples.
p=[F(43,6000),-F(81,2000),0,0,F(11,3),-F(19,3)]
b=[sum(p[i]*F(comb(k,i),comb(5,i)) for i in range(k+1)) for k in range(6)]
left=0
for right in [F(1,5),F(2,5),F(551,1000)]:
    t=(right-left)/(1-left); c=[b]
    while len(c[-1])>1:
        c.append([(1-t)*x+t*y for x,y in zip(c[-1],c[-1][1:])])
    print('control',min(r[0] for r in c)); b=[r[-1] for r in c[::-1]];left=right
dets=[]
for i,j in product([-2,2],[-5,2]):
    M,V=[F(282,281)*k/12 for k in (i,j)]
    dets.append(F(3,2)*(2-16*(M+V)/3)-(1-4*(2*M+V))**2/4)
print('end',6-(8-F(11,500))*F(94,125),min(dets))
```

**Observed stdout** (exit 0):

```text
1 -6 6
2 0 16
4 48 48
cone 144 120 30
tensor grid ok
turn 3 1/576 27/8 -54
turn 4 1/512 4 -128
turn 6 1/576 27/5 -1728/5
clip margin 100 5008
clip margin 101 10121/2
clip margin 150 8858
clip margin 199 9808
clip margin 200 9808
clip margin 300 9808
clip margin 100000 9808
12 29279/12250000
12 -749997529/250000000000
12 259202907551/144000000000000
control 93/50000
control 109/37500
control 3497664183731/3000000000000000
end 17/31250 22195/315844
```

**Disposition:** retain the scoped companion and the distinct analytical leads, not a general ANEC, state or stability claim. Keep R1/S12b, S11a, downstream rendering and R8/S12c open. No submission or human approval.
