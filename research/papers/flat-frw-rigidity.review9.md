# Complete flat FRW charts v5 — physical relevance
<!-- review: physics 4b1eb3f2e1b7e12a2bb99ed30db3937895e37bff3bedd2096f7f3316ea5e9d4e -->

**Agent verdict: retain the conditional theorems; revise physical interpretation and cross-references; hold submission. Not peer review.**

**Abstract.** I tested the prescribed, unreduced, no-radiation law on a whole flat Euclidean slicing, global residual NEC and at least one null geodesic with **both** affine ends in that chart. I find no physical counterexample to the recorded $9/11$ all-sign or $F>0,\beta\ge0$ criteria. The hand bracket $117819/59273<c_{\rm flat}<8280723/3333461$ survives my tests, including the last scaling. That witness has $\inf F\simeq-0.774292$, $D_2^{(\alpha)}>1.15996$, and, more seriously for a matter interpretation, at one interior field value $-5987302<\mathcal V_{\phi\phi}/h^2<-5987301$. Positive endpoint masses give no bound of that kind. This is not a perturbation spectrum. No nonconstant complete example in the stated model passes both $9/11$ and the two $0.1$ cuts. Allowing negative radiation changes the model; the state construction does not supply it. The later journal optimizations and end arguments below are **not** in these bytes or their Lean records.

**Evidence boundary.** SHA-256 of [reviewed file](flat-frw-rigidity.md) `4b1eb3f2e1b7e12a2bb99ed30db3937895e37bff3bedd2096f7f3316ea5e9d4e`; [journal through Arithmetic certificate](../../logs/20261229T080002Z.md) initial `057246761c0ebda50e019e6ce4039060f4926a38461b6777cb350e3b04d8b936`. I hashed both before analysis. I used original-repository copies for other evidence. SHA-256 prefixes: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [050](../../logs/050-review-flat-frw-rigidity.md) `9a9407a1e157`, [28 Dec 17:00](../../logs/20261228T170002Z.md) `d8b415e2425b`, [29 Dec 04:00](../../logs/20261229T040002Z.md) `0551046fa15b`. The [v4 correctness](flat-frw-rigidity.review6.md) `ae5d59354882144866ba3e0b7bbb974a2aa48b42576b23aa276268daa3bc7bc0` and [v4 physics](flat-frw-rigidity.review7.md) `29ec0323ac35d7178b3830180614a940499bb66fe4dce5cbac1138e5f7390042` objections concern `3b5a04e28c5f585781ac644a860b1024303c0a70c4f24ebfd9df38f460c1be24`, not v5. I checked those objections against the equations, not by adopting either verdict. [R19](frw-classification.md) `ea87cbb8423f`, [R23](frw-anec-classification.md) `26bc6e2ce28d`, [closed](closed-frw-rigidity.md) `67f5df157249`, [A02](small-curvature.md) `9ec42c65e46e`, [mirror comparison](non-frw-anec-counterexamples.md) `cbe9a2a26bdf`. No inspection of the other new review. New .23, .24, .26, .27, .29 and .30 below refer to the separate review-lead statements communicated during this audit, not a later hash of the journal.

| Notation in this report | Meaning |
|---|---|
| $G,T^Q,S_{\rm cl}$ | Einstein total, prescribed local source, residual $G-T^Q$; subscript $r$ denotes a radiation transfer |
| $a,H,t,h,\tau$ | scale factor, expansion, cosmic time, positive inverse-time unit, $ht$ |
| $A,B,R,U$ | mixed Ricci time and spatial eigenvalues, scalar curvature, $\dot H+2H^2$ |
| $f,F,N,\rho,p$ | $1-\alpha R/3$, $f-2\beta H^2$, residual null sum, density, pressure |
| $c_*,c_{\rm flat},D_j^{(\gamma)},D_j$ | three-product cost, infimum over coefficients and nonstatic complete admissible profiles, coefficient-length variation, largest-length variation |
| $y,x,P,g,p_0$ | $H/h,y^2$, speed factor, $dy/d\tau=(1-x)P(x)$, $P(0)$ |
| $L,E,\lambda$ | actual $\alpha h^2,\beta h^2$, common multiplier on the specified reference pair |
| $q,w,V_0,\phi$ | $\rho/h^2,N/(2h^2g),\mathcal V/h^2=q-gw$, absorbed canonical field |
| $c_r,J_r,b_r,T_r,D_r$ | $C_r/h^2,a^4(1-x),(2-P)/(1-x)$, radiation threshold function and derivative factor |
| $U_g,C_g,m_g$ | $-[g^2-6xg-4xgg_x]_x$, maximum of $2(g+2x)$, minimum of $U_g+2xC_g/p_0$ |
| $J,\Omega,\Psi$ | (13) numerator, $a^{-3}J$, (12) primitive |
| $A_-,B_-,s,u,v,n,p_s,\mathcal E,R_s$ | absolute values of negative coefficients, rescaled time, rates, rescaled null sum, logarithmic growth, energy, $-J/\Psi$ in §5 |

## 1. Findings requiring attention

**R14v5P1 / A08a.25 — add an interior scale to §§5.2–5.4 before drawing physical conclusions from the scalar completion.** For the actual smooth *single canonical* residual in §5.2, zero transfer, $x\in(0,1)$ on the expanding branch, $dx/d\tau=2\sqrt{x}\,g$, $(d\phi/d\tau)^2=2gw$. Hence

$$
 \frac{\mathcal V_{\phi\phi}}{h^2}=\frac{2xg}{w}\left[V_{0,xx}+V_{0,x}\left(\frac1{2x}+\frac{g_x}{2g}-\frac{w_x}{2w}\right)\right].
$$

Take $x=678486463/1073741824$ on .15 and $(L,E)=\lambda(20632,47454)/10^5$. Exact floors at $\lambda=1,40000/40001,80000/80003,10000000/10000383$ are respectively $-17566,-50307,-739301,-5987302$ (§6). These are **samples**, not minima; the last ratio has magnitude **at least** 5.987 million. The narrow region in which $w$ nearly vanishes is compressed in field distance. Neither the smooth continuation nor the $+2h^2$ endpoint value prevents a large negative second derivative here. For the tightest pair, in Planck units the magnitude at that point is $>3.2132\cdot10^9/n_s$ in the shifted scalar-only realization, and $>1692$ or $>2708$ with one copy of the two unshifted .15 lists. This compares the *potential curvature* with a mass scale, not a claim of a growing coupled mode, a cutoff theorem or a no-go for other matter. It does not invalidate the amplitude comparison or imply large scalar spacetime curvature. A stability or EFT interpretation would require, among other things, the duration, mixing with metric modes and renormalized linear response. Do not count the canonical field as one of the conformal fields.

**R14v5P2 — provenance correction, minor.** §7 line 694 links “earlier synthesis table” to a moving `#L733`. On the R23 bytes available here this is an open-example row; the relevant table is line 785, which **already says** chart ANEC, not metric rigidity. Line 812 still credits flat v3; §4.1 still carries the earlier $(4617/2339,2.493)$ bracket. Anchor the historical criticism to its actual revision and separate that from the updated comparison. The newer R19 already has $(2349/1183,2.48416)$ and the full counterterm factor. Neither comparison is a review of this text. Synchronization remains a merger action, not license to recast those historical results.

**R14v5P3 — qualify the open-end statement when incorporating later work.** §§4.1,6 delimit what their proof does not decide correctly. The both-negative corner now has a separate analytical route (§5 below), requiring independent editorial review. Do not represent that as a receipt or an objection to the bounded-rate proof. The competing fixed-speed minima and smooth perturbation in the journal also must not be substituted silently in v5.

## 2. Geometry, stress and physical scales on the reviewed bytes

**Independent reduction.** For $(-+++)$, the only connection types are $\Gamma^0_{ij}=Hg_{ij}$ and $\Gamma^i_{0j}=H\delta^i_j$. Differentiating gives $R_{00}=-3(\dot H+H^2)=-A$, $R_{ij}=(\dot H+3H^2)g_{ij}=Bg_{ij}$. The Schouten spatial coefficient is $H^2/2$, unique since two rank-one remainders cannot differ by a nonzero multiple of a rank-four metric. For a null direction with time component one, the Hessian of $R$ is $\ddot R-H\dot R$, $R_{nn}=B-A$ and $(R^2_{\rm mixed})_{nn}=(A+B)(B-A)$. With $R=A+3B$, this gives $H^{(3)}_{nn}=-2H^2(B-A)$ and $H^{(3)}_{00}=-3H^4$. For the first tensor I get $H^{(1)}_{00}=-6H\dot R-R^2/2+2RA$, $H^{(1)}_{nn}=2(\ddot R-H\dot R)-2R(B-A)$. Thus (6) has the displayed signs; $N=-2\dot HF-\ddot f+H\dot f$, **not** a Hessian of $F$. Direct differentiation gives $\dot\rho+3HN=0$ including $H=0$. Zero off-diagonals and equal normalized spatial components mean these two projections determine all components. §6 recomputes the two projections polynomially on both modified flows. For a general-metric-to-FRW runnable reduction see [report 2 §5](flat-frw-rigidity.review2.md#5-attached-independent-calculation); I did not execute that code.

**Focusing and bounds.** For conserved spatial momentum normalized to one, $d\ell=a\,dt$ up to orientation; all null curves solving the geodesic equation with nonzero momentum share the affine end test. The time projection in (7) gives $N/a^2=F R_{kk}-f''$ with affine derivatives. In (9) the cubic term cancels the $\beta H^2\dot H$ contribution; $m=0$ gives a square remainder $2(\sigma-\theta)^2/3$ after subtracting $Z^2/3$. For $\beta\ge0,F\ge0$, $0\le F\le f$. Integrating $(\dot f/a)^{\cdot}\le 2|\dot H|f/a$ twice each way from a zero of $f$ gives a local supremum bounded by itself times $O(d^2)$; thus either $f>0$ or $f\equiv0$. In the positive case $0\le m\le2/3$, so (10) still forces $Z=0$ by the two-sided reciprocal argument; the leftover completed-square coefficient $2-m-m^2/4\ge11/9$ kills $H$. At positive $\beta$ identically zero $f$ would force $H=0$, impossible. At zero $\beta$, only positive $\alpha$ and the interior tanh orbit of $\dot H=1/(2\alpha)-2H^2$ avoid a finite pole or truncated affine end. This checks the precise exceptional power, not a general negative-$\beta$ conclusion.

The spatial and scalar upper differential inequalities in (11) rule out the two signs of runaway in opposite time directions. Thus $F\ge1-c$ on the whole time axis, omitting inactive lengths; at $9/11$ the overlap is among **metric tests**, not two distinct sets of already-rigid solutions. In §4.1 the translated averages must act on $J$, not $\Omega$. Bounded $H$ controls ratios of $a$ on unit intervals; bounded averages then control the signed monotone numerator there, and bounded primitive averages plus bounded derivative control $\dot H+3H^2$. The negative-$\alpha$ branch uses the finite $\int\dot H^2dt$ from (12); the positive branch uses conservation on the contracting end, not a global WEC assumption. A09b I needs signs on $\dot H>0$ only, II needs global NEC. At $M=1$ the earlier estimate yields $9/7$ inclusively; for the quotient one needs $M<\sqrt3$. For the final estimate I reproduced the three control rows of §4.2, including $J_K>0.000030459$ on the middle branch. The cap at $K=1$ supplies an inequality, not a fixed ratio. The determinant decreases with positive normalized derivative and is concave along each linear edge. Positive left margin $3s_m10^{-6}/D_K$, right and join margins plus compactness on each fixed-coefficient branch justify a common small increment. The two limiting jets at $189/95$ obstruct that constant-parameter pointwise method (negative discriminant $400-4\cdot59\cdot7$); the perturbation off $H=0$ and local $N=0$ ODE do not supply a global solution.

**Domain tests.** Flat conformal time need not be infinite: straight null segments have equal conformal duration and spatial separation, while every AC timelike competitor has strictly smaller displacement. Full Euclidean sections give globally hyperbolic slabs. $a=e^{ht}$ has one missing affine end ($-1/h$), even with $F=.7,c_*=.6$ at $(L,E)=(.05,.05)$. The hyperboloid continuation preserves Einstein curvature and the invariant tests, but is not a whole flat chart. Full closed de Sitter has duration $\pi$, so every finite arc is shorter than the cut distance. The powers and flows have $a\ge1$: the norm equation and fixed momenta bound all coordinate velocities on finite affine intervals, including spacelike ones. Standard continuation gives completeness, then a short geodesic across a putative boundary rules out proper connected smooth same-dimensional isometric extension. The hyperboloid has all geodesics by its linear ambient acceleration equation. None of this proves a low-regularity assertion. For powers the total affine average is $-2\int\dot H\,dt/a$, finite negative ($-\pi h$ at unit power); for the flows $-2h\int_{-1}^1dy/a<0$ and finite. A compact quotient can lose achronality, so [18] is not a state or causal argument for the cover.

**Matter and signs.** The following are global NEC/WEC/DEC/SEC in that order: 0 fails somewhere, 1 holds, ? not determined. For isotropic sources check $N$, $\rho$, $2\rho-N$, $3N-2\rho$, with the requisite NEC. A negative null test also rules out SEC. At $\nu=2/3$ the central and limiting tests fix $L=1/2$ and $9/8\le E\le4/3$ at cost $8/3$; below $\nu=1/3$ central $L<0$ and the limiting null sign force a time product above $9/2$. The proposed scalar $\phi=\sqrt{32(E-9/8)/27}\operatorname{sech}\tau$ reverses velocity and satisfies $\ddot\phi+3H\dot\phi=-h^2\phi$ at the center too. A fixed-sign square root would not. At the vacuum endpoint the mass is a choice.

| Case | $G$ | residual | model | $c_*;\inf F$ | variation or exclusion |
|---|---|---|---|---|---|
| Constant |1111|1111|1111|$0;1$| zero |
| Exponential and global de Sitter, $.05,.05$ |1110|1110|1110|$.6;.7$| zero profile, missing flat end; closed uses $\dot H-1/a^2$ |
| Exponential $.1,.05$ |1110|1110|1110|$1.2;.5$| zero, fails ceiling and past end |
| Exponential $0,0$ |1110|1110|1111|$0;1$| no scale, same cut |
| Half power $1,0$ |0000|1110|0000|$3;0$| $D_2=2$ |
| Minimizing powers, excess $\delta_b=E-9/8$ |0000|1110|0000|$8/3;-8(1+\delta_b)/9$| $D_2=2E$ |
| Unit power $.5,1$, also transferred through $c_r=1.5$ |0000|1111|0000|$6;-3$| $D_2=2$ |
| Unit power $0,0$ |0000|0000|1111|$0;1$| no length; fails residual premise |
| Original / .12 / .15 incl. allowed positive transfers |0000|1110|0000| below | both cuts fail |
| Changed half power, strict small regime or exact vacuum at zero coefficients |0000|1110|0000| below | jointly small possible **only with changed law** here |
| Residual NEC alone |????|1???|????| unknown | unknown |

Pure radiation is 1111 for nonnegative density, 0000 for negative. The specified scalar conformal state, **conditional on §5.5**, has the model column at matching coefficients, not an independent second copy of that stress; unspecified states are ????. Any extrapolation of these columns to arbitrary transfers is unwarranted. For powers, $D_1^{(\gamma)}=4\sqrt{|\gamma|h^2}/(3\sqrt3)$ and $D_2^{(\gamma)}=2|\gamma|h^2$ by extremizing the two sech derivatives before dividing by the norm. Do not switch to the A01i pointwise quotient. Nonzero profiles require a finite nonzero denominator; a zero coefficient does not define a length.

| Flow at reference scale | $c_*/\lambda$ | $(1-\inf F)/\lambda$ | lower tests for $(D_1^{(\alpha)})^2/\lambda,D_2^{(\alpha)}/\lambda$ |
|---|---:|---:|---:|
| Original | $(2.4929,2.493)$ | 1.753125 | $.341,1.2138885$ |
| .12, taking its built-in .999 as part of reference | 2.489523609375 | 1.751371875 | $.3406,1.2126746115$ |
| .15 | 2.4842169 | 1.77436 | $.3254,1.1600115048$ |

The derivative numbers are lower tests at $x=1/4,0$, **not extrema**; multiply both columns of tests by $E/L$ for the squared first and unsquared second on the longer length. For the original the negative second derivative bound and tangent at .87 put the scalar maximum above the central $2.492015625$. For the modified rows $-3<g_x<-1$ and $3Ep_0-6L(g+2x)>0$ certify central dominance, not an inference from plotting. $F_x<0$ gives an end infimum. §6 uses the original unscaled reference for .12 with multiplier .999, exactly once. On .15 at the new scale the 256-cell least controls of $w,2Pw$ exceed $74875\cdot10^{-12},334068\cdot10^{-12}$ respectively. Thus $3Ep_0=8280723/3333461$ is attained, yet there is room to shrink the pair with the **same** speed. Positive normalized slack, not a uniform lower bound for $N$, proves strictness of the upper comparison. At $x=1$ the angular construction gives $\mathcal V_{\phi\phi}/h^2=P(1)(3-P(1))$ by $q_x=-3w$, $g_x(1)=-P(1)$ and $x_{zz}=-2$. Positive periodic $d\phi/dz$ permits a smooth global potential with values $V_0>1$. The numbers $1.697951,2,2$ are endpoint values only.

**Transfers.** A homogeneous isotropic traceless difference satisfies $\dot\rho_r^{\rm add}+4H\rho_r^{\rm add}=0$. Moving its density $C_r/a^4$ into the model subtracts $4C_r/(3a^4)$ from the residual null sum. Positive transfers preserve the implication to original NEC, not conversely: one original zero suffices to fail. On the original flow $P(1)=2.243$ implies $a^4N\to0$; the altered rows have $P(1)=2$ and $(\log J_r)_x=b_r/P$ regular at one. Integrating only the negative monomials of $b_r$ where $P>2$ gives $\log J_r>-1/5$, hence $J_r>4/5$. Thus $c_r<(3/5)\min(2Pw)$ suffices. §6 supports v5's **inclusive sufficient choices** $.00015,.00008,.00003,.000002,.0000002$ in order, not a scale-independent margin. $w_r=w-2c_r/(3PJ_r)$ stays positive, $N_r\to0$, $(q_r)_x=-3w_r$ since $(a^{-4})_x=-2/(PJ_r)$. The density gap loses only $c_r/(3a^4)$; the same scalar construction therefore works separately at each such split. It need not work at the true boundary.

For $a=\sqrt{\cosh(ht)}$, write $X=\tanh^2\tau$, $d=-4c_r/3-1+L$. I obtain $N_r/h^2=(1-X)(d+EX/2)$, so $d\ge\max(0,-E/2)$ is exact, including the limiting test. At $h^2\le|C_r|$, $C_r<0$, $m_p=\max(|L|,|E|)\le.001$, one has $d>.33$, positive potential, endpoint mass squared $h^2/2$, $c_*=\max(3|L|,1.5|E|)\le.003$, $\inf F=1-L-\max(E,0)/2\ge.9985$ and $D_1\le.02435,D_2\le.002$ when active. The original residual fails all four tests centrally. For the original model the endpoint signs give NEC iff $L\le0,2L+E\le0$; with NEC, WEC and DEC each additionally need $E\ge0$, SEC needs $E\le0$. A fixed negative transfer can be large in $h^2$ units even at very small curvature. The exact zero-coefficient half-power cancellation uses $c_r=-3/4$; a unit power cannot be repaired at both ends since $a^4\dot H$ diverges there.

**Other geometries.** In [closed §3.2](closed-frw-rigidity.md#32-sufficient-tests-on-the-whole-axis-analytical), the positive interior $bv^2/2$ in the shifted square handles equality: $(4-17/(2\chi))\beta\sup X_c\le1$ follows at $17/6$ with WEC or $51/2$ with $c_*\le9/11$, and for every positive ratio at $3/4$ under the stated earlier branch split. Both sufficient floors meet at $5/14$ at $2\chi-4=9/8$, below $1/2$. Keep negative $\alpha$, full sphere, whole cosmic axis, duration at most $\pi$ and global NEC; this is not an arbitrary strip without boundary controls. Hemisphere escapes need not persist on the sphere. [R19 §5.1](frw-classification.md#51-a-joint-diagnostic-and-reproducible-bounds) reports for the five recipes, in order $7$–$10$ and $10$–$28$, $\inf F\in[.01,.09),[.0065,.04)$, $c_*>2,1.8$ and shorter-length derivative pairs above $(.30,.37),(.24,.15)$; they fail both cuts, not just one. The sign triples are 0000,1110,0000 in total/residual/model order. I checked the comparison limits against their specified enclosures, not a new proof for varying recipes. For [A02 §7](small-curvature.md#L521) the tilted contraction at the continued zero is negative because $2z^3-12z^2+15z-6$ decreases from $-1$ for $1\le z\le2$. In the [opposite wedge](non-frw-anec-counterexamples.md#L381) $9\cos(2\sigma_{\rm mir}\xi)-3=-12$ at the first cosine zero, so the transverse violation survives for small amplitude. In both: 0000,1110,0000 on the indicated small lenses versus 0000 for all three in those continuations. Proper open images are not proper maps; a complete sheet is not ambient null completeness. Near-unit second ratios in magnitude are not slow FRW tests. Failure of the natural continuations proves no universal completion theorem.

## 3. State, units and primary comparisons

Numbers below follow [v5 §6](flat-frw-rigidity.md#6-comparison-and-primary-sources); [19] is for the journal only. Locations refer to the equations or theorem text I inspected, not abstracts. No priority claim.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), (3.2),(3.4)–(3.9): state term separate, Euler minus sign, $11/2$ and 3 per Majorana. On a Weyl-flat metric $\mathrm{tr}H^{(1)}=-6\Box R$, $\mathrm{tr}H^{(3)}=R^2/3-R_{ab}R^{ab}=E_4/2$. Multiplying physical stress by $8\pi G_N$ gives (16), not an identification of the wall state.
2. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), (2.6)–(2.11),(2.16)–(2.19),(2.27)–(2.28): Dirac weights twice Majorana, $-18$ for zeta/point splitting and $+12$ dimensional in that comparison. Pole regularity fixes their $C=\alpha_{\rm HHR}/2$ in their variables; closed continuation, not the flat vacuum proof.
3. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (25)–(27): area expansion plus log entropy-density derivative gives $2\theta+(\log f)'$ in the $\beta=0$ analogue. Their horizon argument does not supply the cubic correction.
4. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Def. 1.3, Thm 1.6(i) and next paragraph, Lemma 4.2(2) (4.7), proof at (5.4): $\psi=-\log f$ at synthetic five cancels the gradient square. At $\beta=0$, $\mathrm{Ric}^5_\psi(k,k)=N/(a^2f)$. Full flat slices supply all null geodesics complete and an achronal line. The printed exemption at five does not explain the conformal proof's use of both divergent weighted tails $\int f\,d\ell$. Do not infer that extra condition merely from $f>0$. Direct (9) avoids the issue. At nonzero $\beta$ the extra term is $2\beta H^2R_{kk}/f$.
5. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), Thm 1 (3.4)–(3.5): flat/open joint lower limit and existing integral concern the **total**, with both affine ends; not a residual-NEC theorem.
6. [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4), §VI Thm 1(i),(ii): one complete direction and a unit transverse direction in the momentum kernel each require null convergence. Isotropy reduces both to $\dot H\le0$; that is precisely what the nonstatic witnesses violate.
7. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2), (6)–(8),(15a): opposite flat scalar sign and separate matter and Hessian inequalities with positive action derivative. Here $\beta=0$ corresponds to $R-\alpha R^2/6$; no Hessian sign is assumed.
8. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p.3730 end §V–§VI and [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp.1954,1957–58 (3)–(9),(30)–(38), page images: small perturbative corrections with a matter caveat; in (9) the flat bracket is $2H\ddot H+6H^2\dot H-\dot H^2$. Thus $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ for that **equation**. On a static unit cylinder the second tensor gives $-6$ in time, hence $-2\beta_S$ after division, versus $-6\beta_S$ in (9). The expandable branch has $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ at first order; (38) cosh, not (31)'s printed cosine, fits (30). These are off-shell checks of the displayed expressions, not an authenticated erratum or a branch condition on (1).
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), (2.3)–(2.6),(3.4)–(3.15): reversed third tensor, perturbative radiation and $\Lambda$, division by nonzero $\dot a$ at (3.8). The single contraction in (2.4) leaves $R_{ab}R^{ab}-2\Box R$ on tracing; doubling removes that extra term, not the preceding static-cylinder discrepancy. The (3.12) minus does not turn into the (3.14) plus by substitution. [Journal](https://doi.org/10.1103/PhysRevD.47.1339) equations unchecked; import neither disputed sign.
10. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf), pp.438–441 (1)–(2), scales on p.439, (6)–(7), zero on p.441, page images: $H_S^{-2}=G_N k_2/(360\pi)$, $-M_S^{-2}=G_N k_3/(360\pi)$, $R_*=-R$, $(R_*)^0{}_0=-A$. Thus $R-2A=6H^2$ gives precisely $F$ as a **local coefficient**; the other terms in (7) preclude importing a stability result.
11. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2), Condition 1 and text before Lemma 1: self-consistent semiclassical total source well below Planck curvature. Reducing $H\ell_P$ by changing species does not establish these hypotheses or a refutation.
12. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1), (2.13a,b),(4.1)–(4.6b) and next paragraph: negative inverse-metric variation for first tensor; reversed third with compensating sign; $+12$; prescribed closed conformal vacuum and separate radiation. They reject the no-classical-limit branch. With a full Lorentzian **source** coefficient $+\kappa\int R^2\sqrt{-g}$, multiplying $2\kappa H^{(1)}$ by $8\pi G_N$ gives $\Delta\alpha=-96\pi G_N\kappa$. A half coefficient halves it. An uncompensated shift changes the law.
13. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2): **unchecked here**. Text extraction reported only an image, alternate retrieval returned HTML/denial. I did not use it or an earlier report to infer the original equation. [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) and [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) remain unchecked (PDF 401 or blocked text).
14. [Herzog–Huang accepted manuscript](https://link.aps.org/accepted/10.1103/PhysRevD.87.081901), (1)–(2),(5)–(11),(21)–(23), discussion after (2): zero flat vacuum and removed total derivative. The four-dimensional bracket is $2H^{(3)}$, giving $-H^{(3)}/(2880\pi^2)$ for $a_4=1/360$. Not a proof of the chosen $\Box R$ coefficient.
15. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2), Defs 1.1–1.2, Lemmas 2.1,2.3–2.4, Props 3.1–3.2: causal conformal embedding, propagator and microlocal condition, test weight three and field weight one. Restrict the vacuum to the causally convex slab, then transport, not an arbitrary extension of states or homogeneous transformation law for renormalized stress.
16. [Moretti v2](https://arxiv.org/pdf/gr-qc/0109048v2), (2)–(4),(10), Thm 2.1 (18)–(23) especially (a),(b),(e): smooth globally hyperbolic spacetime, no external potential, local symmetric subtraction, $\eta_4=1/3$, massless Minkowski normalization for every subtraction length. A geometric trace is not a license for arbitrary state-dependent finite terms.
17. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1), (69a),(88)–(90), Prop.3.1 (92)–(95),(111)–(119): $I=-H^{(1)}$, $\alpha=8\pi G_N\gamma$, $\beta=G_N/(360\pi)$ and absorbed radiation $8\pi G_N C_\omega$. Sufficiently regular homogeneous isotropic **closed** scalar, specific reference modes. No theorem of arbitrary signed state freedom on the flat cover.
18. [Medved](https://arxiv.org/pdf/hep-th/0203191), Case B (11)–(12),(18)–(24): $n=3$, exponent four and radius $2/h$ give $a=\sqrt{\cosh(ht)}$ up to scaling, absorbed negative density $-3h^2/(4a^4)$ on compact slices. Prior geometry, not a quantum realization for (1).
19. [van Holten §2](https://arxiv.org/html/2305.17413#S2), (1)–(7) and turning-point text: the scalar equation applies componentwise, not the total-source Einstein relation (2) or its consequence (5) for the residual.

**State attack.** The §5.5 splice works conditionally. Choose the cutoff equal to one on a neighborhood of the two coincidence arguments, supported inside the original conformal interval. The new full conformal axis has a flat past and the same two-point germ near the event. Conservation, symmetry and the **assumed** trace make the absorbed difference a single radiation constant on that connected axis. Flat vacuum normalization makes it zero there; locality carries the value back. This requires the same finite terms, not chart-dependent subtraction scales. Compact nonnegative radial occupations change the flat coincidence stress by the two frequency contributions $\int k^3 n(k)\,dk/(2\pi^2)$; the smooth bisolution keeps the commutator and positivity. Even adding translation-invariant smooth shell-supported squeezed correlations between opposite momenta would not produce negative density by that route: the two annihilation modes give $(-ik)^2+ (i\mathbf k)\cdot(-i\mathbf k)=0$ in the flat kinetic-plus-gradient density and the improvement is a spatial Laplacian of a homogeneous coincidence value. This observation assumes such a positive covariance and ordinary smooth modes, not a classification of all Hadamard states. Nothing here constructs a vector state or validates a fixed $C_r<0$.

**Planck dictionary.** With $\ell_P^2=G_N$, $\hbar=c_{\rm light}=1$, multiply $(n_s+3n_M+\chi_{\rm vec}n_v, n_s+11n_M/2+62n_v)$ by $\ell_P^2/(360\pi)$ and add $(\Delta\alpha,0)$. Both coefficients are lengths squared. A nonempty list always has positive $\beta$; unshifted negative $\alpha$ needs $\chi_{\rm vec}=-18$ and $\beta/|\alpha|\ge31/9$. A lone such vector has $62-162<0$ for the $b_9$ test; a scalar alone has equal positive coefficients, not the .15 ratio. For scalars alone $h^2\ell_P^2=360\pi E/n_s$, $h^2\Delta\alpha=L-E$; the exponential, vacuum minimizer and unit radiation power give $18,405,360$ times $\pi/n_s$ respectively and curvature suprema $216,2160,4320$ times $\pi/n_s$. The original requires $(2673/16)\lambda\pi/n_s$ and shift $-33\lambda/128$; include .999 for .12. For .15 these are $170.8344\lambda\pi/n_s,-.26822\lambda$. The maximum of $R\ell_P^2$ is $6h^2\ell_P^2\max(g+2x)$, not the central time cost divided by $L$ alone. Unshifted one-vector mixtures with $82,28$ scalars respectively yield $9/4$; $98,38$ yield 2. The former give $h^2\ell_P^2=(297/256,297/160)\lambda\pi$ for the original, not small for one copy. With 13411 vectors, zero fermions and respectively 1066678 or 354868 scalars the .15 rate squared is $(.00009,.000144)\lambda\pi$; these same coefficients give the large interior scale in §1. Physical field and potential are $\phi/\sqrt{8\pi G_N}$ and $\mathcal V/(8\pi G_N)$, so the field second derivative is unchanged. No loop error estimate follows from multiplicity.

## 4. Formal boundary, chronology and individual decisions

I read the [public source snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) as static evidence. For each project I compared the seven named SHA-256 inputs and `receipts.json` against the original export (40/40), and the Challenge/Main root signatures through the proof delimiter after line comments and whitespace. The frozen Challenge placeholder is not the submitted proof. These sources and configs are available for **fresh** verification; I did not run Lean or a comparator. The following prefixes are Challenge / Main / receipts, followed by reported accepted exit-zero plain / paranoid IDs. The reported matching build sidecars and allowed axioms are not independent replay.

| Project and checked sites | SHA-256 prefixes | IDs | Meaning |
|---|---|---|---|
| [effective](../proofs/anec-effective-coupling/Challenge.lean#L277), Main 871–943,1538 | `1407629e2791 / c8a4109196d2 / 9d1376f55344` | 57 / 58,60 | clauses 2–4: equivalence, `MC`, rigidity; latter two with nonnegative beta; weight $11a/36$ |
| [small](../proofs/anec-small-curvature/Challenge.lean#L291), Main 894ff.,1422 | `3d5bbc73cff9 / f66adb512774 / f1e06cf6d01d` | 79 / 91 | 1–3: equivalence any ceiling, rigidity and `MC` through $9/11$; weight $a/20$ |
| [FRW kernels](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L38), Main 578 | `7073ea57295c / 163415add80a / 142dff53681d` | 150 / 152 | conditional signs I, global monotonicity and constant case II, not end arguments |
| [mirror](../proofs/anec-wgh-mirror/Challenge.lean), Main 4435 | `080fc447c952 / b0a682bc5780 / c021c805e6ab` | 374 / 376 | $\neg$`MC` with Cauchy time, smallness, $\alpha>0,\beta<-3\alpha/2$; no DEC or slow clause |
| [line](../proofs/anec-small-u-line/Challenge.lean#L10), Main 10 | `465d6d68836d / 01d7a81261c9 / fdc6c35963b3` | 345 / 346 | positive comparison, coercive second derivative, two divergent half-line weights; not from amplitude alone |

Shared definitions 19–64,103–134,158–221: coordinate curvature signs, full field equality for every pair, positive smooth conformal factor and smooth pullback (no onto requirement), smooth symmetric conserved existential NEC residual, nowhere-zero null velocity for every real affine parameter. `MC` adds AC timelike exclusion and integrability; the rigidity clauses do not. The Schouten rank-one condition at 230ff. is not merely an eigenvalue count, and the small test is on real generalized eigenvalues. Effective clause 5 at zero alpha asserts `MC`, not universal staticity; the exponential countercheck is admissible with no complete generator. Clause 8 asks for positive $f$, $\beta\le0$ and both eventual signs. No receipt here for the weak-sign, sharpness, end, transfer, state or field-reconstruction results.

Public configs target `Challenge` versus `Main` for `MasterConjecture.effective_coupling_rung`, `MasterConjecture.small_curvature_rung`, `FRWRigid.frw_rigidity_kernels`, `MasterConjecture.wgh_mirror`, `u_line_rigid`, respectively. Nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`; toolchain `leanprover/lean4:v4.35.0`. [Manifest](../proofs/anec-effective-coupling/lake-manifest.json) `inputRev` v4.35.0 versus Lake commit request; resolved and export Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. The nine resolved name/revision pairs match across exports, including plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. These are not pins for the historical checker binaries.

**Public order rechecked** against commit metadata and manuscript bytes (UTC, December 2026): [12th 05:42](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) v1 `8ad66b1d` and report 1 → [08:25](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) reports 2–3, same v1 → [09:11](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) both chart Challenges and Main files available → [19:14](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) v2 `d1d02bde5979`, no pair identified → [13th 07:27](https://github.com/benbromhead/alcubierre_metric/commit/e867c76955e3b9449f9cdb2de7fed9a7157cdcf7) v3 `6115e189b5a5` → [19:54](https://github.com/benbromhead/alcubierre_metric/commit/ac594619384a5e967345031d24b2ecf6b5ba4809) same v3 with reports 4–5. Original report 1–5 digests `9e686da355e1, bffb97a5b47c, 547c6c1af1a1, 5472f7706a5b, a6d765cb9c61`. Then the v4 pair, R19 journal updates, and the present v5; the older snapshot cannot authenticate those later bytes. Attempts 67–69 → 70 and 101,104,109,112,116,119 → 122 are reported internal history, **not publicly replayable** historical executions. No public certification of v5 is inferred.

| Request | Decision on reviewed digest |
|---|---|
| R14a; R14a.1; S08a/.1/.4 | Addressed: chart and two-sided geodesic, past failure of exponential, no ray ambiguity (§§1,3,5). |
| R14b; S08.7 | Addressed: comparison and overlap before imposing all premises (§4). |
| R14c; R14M1; R14P2 | Addressed with the precise [4] caveat (§6), no weighted completeness inference. |
| R14M2; R14P1; S08b/.2 | Receipt versus hand improvements and family optimum separated (§§4–5); global sharpness open. |
| R14M2.1; M2.2; M2.3 | Respectively: separated optimization and end proof pass; joint cap and margin pass; two-jet scope limited correctly to pointwise multipliers. |
| R14v3M1; M2 | Corrected strict gap; staticity implies the tests, not necessary coefficient signs. |
| R14v3P1; P2; P3 | Original flow and limits assessed; split sensitivity explicit; trace mixtures and full counterterm reconciled. |
| R14v4M1; R14v4E1 | Historical open/closed left endpoints and earlier v3 commit distinguished; current link issue R14v5P2. |
| R14v4M2 | $2349/1183$ assessed and superseded by the fixed-coefficient piecewise exponent, not a receipt. |
| R14v4M3 | .15 included and rechecked, including scaling **beyond .19b**, time rather than scalar peak; R14v5P1. |
| R14v4P1 | Pass §3 analytical weak-sign proof and sole zero-beta escape. |
| R14v4P2 | Pass **conditional** state argument in §5.5, not an unconditional quantum interpretation; specialist review open. |
| R14v4P3 | Pass §5.1 smooth turn and vacuum endpoint. |
| R14v4P4 | Partial: historical synchronization and strict test versus static-solution comparison handled locally, not a completed merger. |
| R14v4P4a | Abstract explicitly varies coefficients and nonstatic profiles under initial hypotheses. |
| R14v4P4b; S08e/.8; S10e/.8 | Rate, square, scalar product, angle and length choices separated; one local table and numbered sources. Preserve at merger. |
| R14v4P4c; R19v4E1; R23v3E13–14 | Successive brackets, masses, tolerances and closed qualification now separated. R23 already fixes clause 5; v3 pointer remains historical. See R14v5P2. |
| R14v4P5 | Pass: $1/12500$ for .12 included in stronger guarantee. Positive normalized endpoint margin, not positive limiting NEC sum. |
| S08c/.5 | Conditional/global, sign and tail-premise distinctions pass; later extensions separate. |
| S08d/.3; R4; R6 | Cuts, sphere, continuations and signs pass as comparisons, not a universal inextendible non-FRW example. |
| R2; S10b/.6 | Units, field weights, numerical regime and scheme pass; include interior scale before using endpoint masses as physical evidence. |
| R3; S10.1 | Joint test meaningful for the stated profile and frame only; original nonstatic examples fail, changed negative law can pass. |
| R5 | Residual terminology, actual realizations and three tensor columns pass. No generic WEC/DEC/SEC inferred. |
| R7; S10a/.2 | Use as a flat component of one comparison, not another classification submission. Shared map synchronization open. |
| R9; S10c/.3/.10; S10d/.7 | Conditional cosmology, not propulsion, P05 or a reproducibility theorem; terms sufficiently scoped. |
| S11a; S08.6; S10.9; S11a.1 | Partial: [10] available; originals and my independent [13] image check missing. No priority assertion. |
| S11b; .1; .2; .2a; .2b; .3; .4 | Comparisons [1,2,7–9,12,17] support scoped use. Parker–Simon journal and authoritative tensor/sign corrections remain unchecked. No stellar half-ray inference. |
| R1; S12b; S10.4 | Partial: definitions, reduction, public files and order checked; independent pinned replay and internal records missing. |
| S12a; S10.5 | Physics role and independent calculation below only. Require a separate correctness report on this same digest. |
| S12c; R8 | Itemized decisions, not approval. Human QFT-on-curved-spacetime specialist required before submission. |

Other-paper R10–13, R15–19, S01–05 are not closed by this flat audit. In particular no change to another frozen challenge or comparison verdict follows.

## 5. Separate journal attacks — not v5, not Lean

**A08a.20 and .20a.** On I (.12) and II (.15), $U_g>0$, $-3<g_x<-1$ and $w=LU_g+2Ex-1$. The exact cost is $3\max(C_g|L|,p_0|E|)$. At fixed budget both positive caps maximize every null sum. An interior zero with both weights positive forces the unique optimum $(1/m_g,C_g/(p_0m_g))$. My independent enclosures for the cost are $(2.488795505567,2.488795505568)$ and $(2.484120741325,2.484120741326)$ up to outward endpoint inclusion. The minimum cells are below $4/5$ and all scalar maxima above it. The compactly supported quadratic speed changes proposed there increase $U_g$ by $8xg$ at each contact to first order without changing product maxima. Compact slack elsewhere and unchanged end behavior justify a subsequent common shrink. This is a strict improvement over each fixed-speed optimum, not attainment of a global optimum. The optimized pairs keep 0000,1110,0000, end $F$ near $-.75124,-.77429$ and central second tests above $1.21,1.15$ respectively. No positive transfer at contact.

**Additional equality obstruction.** Even at these **untransferred** optima the residual is not a finite set of smooth canonical homogeneous fields with a smooth potential. In dimensionless time the null sum divided by $h^2$ is $n_0=\sum_i(\phi_{i,\tau})^2$. At zero velocity the field equations give $n_{0,\tau\tau\tau}+9y n_{0,\tau\tau}=0$. At $w=w_x=0$, $n_0=2gw$, conversion by $x_\tau=2\sqrt x\,g$ requires
$$2xgU_{g,xxx}+(3g+12xg_x+9x)U_{g,xx}=0.$$
The §6 controls on the whole minimizing cells put the left side in $(59,60)$ and $(82,83)$ respectively, with $U_{g,xx}>0$. This is a distinct matter issue from optimizing amplitudes. Positive slack after the local variation restores the inverse-field construction. No exclusion of arbitrary matter.

**A08a.21, .21a and .22.** With fixed coefficients, $T_r=3PwJ_r/2$, $T_{r,x}=3J_rD_r/2$, $D_r=(Pw)_x+b_rw$. NEC is equivalent to $c_r\le\min T_r$. The potential gap stays positive through the ceiling, so WEC and DEC give the same threshold. Unique minimizing cells and certified bounds in millionths for I then II at the four v5 scales are $[205.032367,205.032369]$, $[121.075301,121.075303]$, $[42.275307,42.275308]$, $[2.876687,2.876688]$, **$[.355206,.355207]$**. The last is my extension to the new v5 scale, not one of the initial journal rows. At equality the two opposite contact times give the same necessary turn equation as the journal after inserting $T_{r,xxx}/T_{r,xx}=D_{r,xx}/D_{r,x}+2b_r/P$. Its left side is in $(23,24)$ for I, $(32,33)$ for every II case, excluding smooth finite canonical homogeneous matter there. Below equality the normalized square root stays regular. In all rows at $x=1/2$ the pressure derivative minus density derivative is negative and transferring nonnegative radiation only lowers that difference. At $3/4$ the pressure derivative remains positive. Density derivative stays negative at these samples even at equality since the unique contacts are elsewhere. Thus the slopes are respectively greater than one and negative: no single differentiable barotrope with the stipulated causal nonnegative slope. These are **not** canonical scalar sound speeds. The tensor signs and variation costs through the ceiling are as in §2.

**A08a.23, .26 — late analytical statements received separately.** Choose fixed time units. For $\alpha=-A_-<0$, $\beta\le9A_-$ and global $N\ge0$, orient time so $\Omega<0$ on a future tail unless identically zero. Time reflection flips $\Omega,\Psi$ and preserves the sign assumptions. A finite limit of rising $\Psi$ gives $\dot H\in L^2$ there. If $|H|$ were unbounded, unit translates about an unbounded sequence differ from their central value by $o(1)$ uniformly. Bump averaging (12) leaves the cubic leading term (linear if $\beta=0$); derivative errors are $o(1)+o(|H|)$ after integration by parts. Contradiction, then §4.1's bounded argument on that tail applies.

For $\psi=\Psi\to+\infty$ set $ds=\psi^{1/3}dt$, $u=H\psi^{-1/3}, v=\dot H\psi^{-2/3}, n=N\psi^{-4/3}, p_s=(\log\psi)_s=n+6A_-v^2$; $s\to\infty$. I get
$$u_s=v-up_s/3,\quad v_s=-\frac{1+2u\psi^{-2/3}-4\beta u^3/3}{2A_-}-3uv-2p_sv/3,$$
$$\mathcal E=v^2/2-\beta u^4/(6A_-)+u^2/(2A_-\psi^{2/3})+u/(2A_-),\quad
\mathcal E_s=un/(2A_-)-4p_s\mathcal E/3,$$
$$R_s=-J/\psi=1-6A_-u(v+2u^2),\quad a\,dt=(R_s/(-\Omega))^{1/3}ds.$$
Here $R_s$ names the ratio, not a derivative. For .23 with $\beta=-B_-<0$, coercivity and $\mathcal E_s\le p_s(\max(u,0)/(2A_-)-4\mathcal E/3)$ bound $u,v$. If instead one starts from a divergent primitive without orienting $\Omega$, persistent $\Omega\ge0$ implies $|u|$ bounded below and fixed sign. Positive $H$ is impossible by $(\dot H+3H^2/2)^{\cdot}\le-\psi/(2A_-)$; negative $H$ loses the affine end. On the negative-$\Omega$ tail $\mathfrak h=(\log(-\Omega))_s\ge(n+4(B_-+9A_-)u^4)/\sup R_s$. A sequence of unit intervals with vanishing integral on the right would force uniform limits $u=0,v=0$ there, impossible by $v_s$ in integral form. Indeed bounded variables and vanishing $L^1$ perturbations from $n$ give equicontinuity along that sequence. Exponential growth of $-\Omega$ loses the affine end.

The .26 modification also survives my checks **including equality** $\beta=9A_-$. For positive $u$, $R_s>0$ gives $u_s\le1/(6A_-u)-2u^2$, so $u_+$ is bounded. In either sign $(u^2)_s\le2uv-4A_-u^2v^2\le1/(4A_-)$. Thus $\mathcal E$ is bounded above, $v^2\le C(1+u^4)$, $R_s$ at most polynomial. On $u>0$, $\mathcal E-v^2/8\ge(3/8)(v^2-4u^4+4u/(3A_-))\ge0$: small $u$ is immediate, otherwise square the negative upper bound $v<1/(6A_-u)-2u^2$. Integrate $(\mathcal E_+)_s$ globally; outside $u>0$ no positive forcing, inside $R_s$ is bounded and $n\le R_s\mathfrak h$. Hence $\int_{u>0}v^4\le C(1+\int\mathfrak h)$. Summing $(\log R_s)_s=\mathfrak h+3u-p_s$ over positive components uses $R_s=1$ at zeros and only an upper endpoint bound on a final partial component. With $I=\int\mathfrak h$ this gives $\int u_+\le C(1+I+\sqrt{s(1+I)})$. A vanishing sequence of unit integrals of $|u|+\mathfrak h$ would force $u\to0$ uniformly on the last three quarters by the one-sided $u^2$ bound. There $v,R_s$ are bounded, $n\to0$ in $L^1$, and the preceding compactness contradiction applies. Thus $\int|u|+I\ge\epsilon s-O(1)$. At each late $s$, either $I\ge\delta s$ gives exponentially small affine density times a polynomial, or $\log a=\int u+O(1)\le-\epsilon s/2$ for small enough fixed $\delta$, giving exponential decay since $\psi\ge1$. No uniform branch choice needed. This contradicts completeness.

**A08a.27.** For positive $\alpha$, $\beta+9\alpha\le0$, orient $J\le-\epsilon a^3$ unless the constant case already applies. On $H\ge0$ one has $\dot B\ge c a^3+H/\alpha$ for some $c>0$, excluding a nonnegative local maximum. A nonnegative tail would give $B\to\infty$; $b_a=a^3$ then has $b_a''=3Bb_a$ and $b_a'''\ge3c b_a^2$. Doubling times are at most $(2/(cb_a))^{1/3}$, summable. Hence eventually $z=-H>0$ with $\liminf z=0$. Take small local minima, or on a nonincreasing tail take upward crossings of small negative derivative levels (the derivative is integrable) to get $z,\dot z\to0$, $\ddot z\ge0$ along a sequence. Without arbitrarily small minima, any later rise after a sufficiently low value would itself give such a minimum. Equation (6) yields $\limsup\rho\le0$ there, so monotonicity gives $\rho\le0$. The primitive $\dot z-3z^2/2$ has derivative at least $z/(2\alpha)$ and stays negative to avoid a pole. Hence $\int z<\infty$, and $\dot z\ge1.5z^2-C$ bounds $z$, then $\dot z$ is bounded and $z\to0$. Translated $J$ averages tend to zero while $a$ stays bounded below. This contradicts the strict negative bound. These extensions are my hand checks of the leads, not a frozen result.

**A08a.24, .29, .30.** The separate .24 speed (III in §6) has $P(1)=2$, $w>2\cdot10^{-6}$, $q-gw>1.58$, all products $<2.4798$ by 64 cells. The slope bounds give $\inf F=-9529/12500$, central $D_2^{(\alpha)}>1.14$. In .29, if $\alpha=-A_-<0,\beta>0$ and residual density is nonnegative, start at $z_0=|H(t_0)|>1/\sqrt\beta$, orient for nondecreasing $|H|$ initially. Writing $z=|H|$, density gives $2z\ddot z+6\operatorname{sgn}(H)z^2\dot z\ge(\beta-1/z_0^2)z^4/A_-+\dot z^2$. The derivative cannot cross below zero. Then $\ddot z+3z\dot z\ge d z^3$ for fixed $d>0$ and $\dot z-kz^2$ must cross upward and stay positive for small $k>0$. Impossible on the whole axis. Thus $\beta H^2\le1$ and with NEC and completeness (12) forces staticity. In .30 (IV), $E=.999$, $E/L\in[4.5,6.17]$: affine interpolation in **$L$**, not the ratio, gives $w>.00129$ and $q-gw\ge.003$. Here $3Ep_0=5.3946$ dominates since $g+2x\le p_0+x$ and $L\le.222$; $\inf F=1-4L-2E$, central $D_2^{(\alpha)}\ge2(1.8)(1.28)(.999/6.17)>.74$. Positive .24 and .30 flows thus have the same complete geometry argument and 0000,1110,0000 pattern, not small or slow. Pure vector $+12$ gives $31/6$ and $h^2\ell_P^2=.999\cdot360\pi/62$ for one vector, not sub-Planckian; trace only. These later statements were communicated separately, not in the initial journal bytes.

## 6. Attached independent calculation

**Command:** save the block alone as `flat_physics.py` and run `python3 -I flat_physics.py` (standard library, assertions enabled). I ran the code in isolated eval namespaces, including the final IV block separately with the same definitions. No prior calculation, imported project code, or proof job used. Assumptions: $h=1$, $a(0)=1$, $x\in[0,1]$, ascending exact polynomial coefficients, $g=(1-x)P$; physical rays have $x<1$ and endpoint tests use limits. I, II are the two modified speeds, III and IV the later proposals. In code `H` is a polynomial helper, `w` the actual scaled null quotient. The coefficient transformation uses a common integer denominator for Bernstein controls. Sign variation isolates roots: after $x=t/(1+t)$ the Bernstein signs are ordinary polynomial signs up to positive factors, so zero variations exclude and one with opposite endpoint signs gives exactly one root. For $C_g$ I bound the value at the unique interior stationary point directly. For $m_g$ I isolate all extrema at the lower $C_g$ bound and use the uniform Lipschitz error $2\Delta C_g/p_0$. The density gap is affine in the two parameters. For the radiation threshold I enclose all critical cells and both endpoints, integrating a degree-13 geometric expansion in $1-P/2$ at the midpoint. $|1-P/2|\le.13$, $|b_r|\le4.228$, $|b_r/P|<3$ bound tail and displacement; $3/18!<10^{-15}$ bounds the exponential remainder on $[-1,1]$. `bracket` rounds outwards; printed floors are not global extrema of the underlying profiles. The mass sample uses the left endpoint of the listed zero-transfer contact cell with denominator $2^{30}$ **at the v5 coefficients**, not at the optimizer. In IV the power and slope bounds are endpoint controls and apply by interpolation.

```python
from fractions import Fraction as R
from math import comb,lcm
class A(tuple):
    def __new__(cls,a):
        t=list(map(R,a)) if isinstance(a,(list,tuple)) else [R(a)]
        while len(t)>1 and t[-1]==0:t.pop()
        return tuple.__new__(cls,t or [R(0)])
    def __add__(s,t):
        t=A(t); z=[R(0)]*max(len(s),len(t))
        for u in (s,t):
            for i,a in enumerate(u):z[i]+=a
        return A(z)
    __radd__=__add__
    def __neg__(s):return A([-v for v in s])
    def __sub__(s,t):return s+(-A(t))
    def __rsub__(s,t):return -s+t
    def __mul__(s,t):
        t=A(t);z=[R(0)]*(len(s)+len(t)-1)
        for i,a in enumerate(s):
            for j,b in enumerate(t):z[i+j]+=a*b
        return A(z)
    __rmul__=__mul__
    def d(s):return A([i*a for i,a in enumerate(s) if i])
    def __call__(s,x):
        z=0
        for a in s[::-1]:z=z*x+a
        return z
# Control row scaled by one positive integer, subdividing at midpoints
# without normalizing every interior entry.
def row(p):
    d=len(p)-1; t=[p[i]/comb(d,i) for i in range(d+1)]
    den=lcm(*(v.denominator for v in t));c=[int(v*den) for v in t]
    return [sum(comb(j,i)*c[i] for i in range(j+1)) for j in range(d+1)],den
def half(B):
    a,d=B;n=len(a)-1;l=[];r=[]
    for k in range(n,-1,-1):
        l.append(a[0]<<k);r.append(a[-1]<<k);a=[x+y for x,y in zip(a,a[1:])]
    return (l,d<<n),(r[::-1],d<<n)
def low(p,h):
    def f(a,d):
        if d==0:return min(a[0])
        return min(f(b,d-1) for b in half(a))
    a=row(p);return R(f(a,h),a[1]<<((len(p)-1)*h))
def roots(p,k=30):
    def visit(B,h,j):
        a=B[0];assert a[0]*a[-1]!=0
        v=[x>0 for x in a if x];n=sum(x!=y for x,y in zip(v,v[1:]))
        if n==0:return []
        if h==k:
            assert n==1 and a[0]*a[-1]<0
            return [j]
        l,r=half(B);return visit(l,h+1,2*j)+visit(r,h+1,2*j+1)
    return visit(row(p),0,0)
def box(p,j,k=30):
    B=row(p)
    for h in reversed(range(k)): B=half(B)[(j>>h)&1]
    v,D=B;return R(min(v),D),R(max(v),D)
def div1(p):
    assert p(1)==0
    return A([sum(p[:i]) for i in range(1,len(p))])
def bracket(a,b,k):
    return (a*10**k//1,-((-b)*10**k//1))
x=A([0,1]);unit=2**30
for name,co,L,E,scales in [
 ('I',[1790,146,103,63,66,75,-243],R(33,160),R(297,640),[(R(999,1000),150)]),
 ('II',[1745,134,93,92,-35,181,-210],R(20632,100000),R(47454,100000),
 [(R(1),80),(R(40000,40001),30),(R(80000,80003),2),(R(10000000,10000383),R(1,5))])]:
    P=A(co[:6]+[0]*14+co[6:])*R(1,1000);p=P(0);g=P*(1-x);b=div1(2-P)
    S=2*g+4*x;H=g*g-6*x*g-4*x*g*g.d();U=-H.d()
    assert U==6*g+6*x*g.d()+2*g*g.d()+4*x*(g.d()*g.d()+g*g.d().d())
    # In units h=1, x=H^2, dot f(x)=H*2g*f_x, dot(H*a)=g*(a+2x*a_x).
    a0=3*(g+x);a1=g+3*x;r=a0+3*a1;r1=2*g*r.d();r2=g*(r1+2*x*r1.d())
    h10=2*r2-2*(r2+3*x*r1)-r*r*R(1,2)+2*r*a0
    h30=-a0*a0+R(2,3)*r*a0+(a0*a0+3*a1*a1)*R(1,2)-r*r*R(1,4)
    h1n=2*(r2-x*r1)-2*r*(a1-a0)
    h3n=a1*a1-a0*a0-R(2,3)*r*(a1-a0)
    assert 3*x+L*R(1,6)*h10+E*h30==3*(x-E*x*x+L*H)
    assert a1-a0+L*R(1,6)*h1n+E*h3n==2*g*(-1+2*E*x+L*U)
    assert all(low(v,6)>0 for v in [P-R('1.74'),R('2.26')-P,U,-1-g.d(),3+g.d(),3*E*p-3*L*S])
    d2=2*g*(g*g.d()+2*x*(g.d()*g.d()+g*g.d().d()))
    assert min(low(v,6) for v in [4*p*p-4*x*g*g*g.d()*g.d()-6,8*p+d2-3,8*p-d2-10])>0
    assert sum(max(-v,0)/(i+1) for i,v in enumerate(b))/2<R(1,5)
    j,=roots(div1(S.d()));c0,c1=box(S,j);assert c0>max(S(0),S(1)) and 5*j>4*unit
    V=U+2*x*(c0/p);T=roots(V.d());B=[box(V,i) for i in T]+[(V(t),V(t)) for t in (0,1)]
    m0=min(a for a,b0 in B);m1=min(b0 for a,b0 in B)+2*(c1-c0)/p
    i,=[i for i,(lo,hi) in zip(T,B) if lo<=m1];assert min(V(0),V(1))>m1 and 5*i<4*unit
    print(name,'optimal cost x1e12',bracket(3*c0/m1,3*c1/m0,12),'cells',j>>10,i>>10)
    crit=2*x*g*U.d().d().d()+(3*g+12*x*g.d()+9*x)*U.d().d()
    print('zero transfer contact',i,'m times turn',bracket(*box(crit,i),0))
    assert box(U.d().d(),i)[0]>0
    for l in [1/m0,1/m1]:
        for e in [c0/(p*m1),c1/(p*m0)]:
            q=3*(x-e*x*x+l*H);assert low(q+g*q.d()*R(1,3)-1,6)>0
    assert sum(map(abs,b))<=R('4.228')
    # Integrate b/P by a polynomial; |1-P/2| <= .13
    geom=A(1)
    for _ in range(13):geom=1+(1-P*R(1,2))*geom
    integ=A([0]+[v/(2*i+2) for i,v in enumerate(geom*b)])
    assert R('4.228')*R('.13')**14/R('1.74')+R(3,2*unit)<R(2,10**9)
    def expBd(t,sign):
        a=integ(t)+sign*R(2,10**9);assert abs(a)<1
        y=R(a*10**14//1+(sign>0),10**14);z=1
        for k in range(17,0,-1):z=1+y*z/k
        return z+sign*R(1,10**15)
    for lam,allowed in scales:
        l=L*lam;e=E*lam;q=3*(x-e*x*x+l*H);w=-q.d()*R(1,3);pot=q-g*w
        assert low(pot-1,6)>0 and low(q-R(3,2),6)>0
        wp=low(w,8);margin=low(2*P*w,8);assert wp>0 and 3*margin/5>allowed/10**6
        D=(P*w).d()+b*w;I=roots(D);cand=[]
        for j0 in I+[None,-1]:
            if j0 in (None,-1):t=R(int(j0==-1));lo=hi=(P*w)(t)
            else:t=R(2*j0+1,2*unit);lo,hi=box(P*w,j0)
            cand.append((3*lo*expBd(t,-1)/2,3*hi*expBd(t,1)/2,j0))
        (a0,a1,j0),other,*_=sorted(cand);assert a1<other[0] and j0 in I and box(D.d(),j0)[0]>R('1.4')
        turn=2*x*g*D.d().d()+(5*x-4*x*P+3*g+6*x*g.d())*D.d()
        assert box(turn,j0)[0]>0
        press=2*g*w-q
        assert (press.d()-q.d())(R(1,2))<R('-.015') and press.d()(R(3,4))>R('.48')
        t=R(i,unit);v=2*t*g(t)/w(t)*(pot.d().d()(t)+pot.d()(t)*(1/(2*t)+g.d()(t)/(2*g(t))-w.d()(t)/(2*w(t))))
        print(lam,'w,2Pw floors x1e12',int(wp*10**12),int(margin*10**12),'cmax x1e12',bracket(a0,a1,12),'turn',bracket(*box(turn,j0),0),'cell',j0>>10,'sample Vpp/h2 floor',v//1)
co=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102]
P=A(co)*R(1,10**6);g=(1-x)*P;L=R(20431,100000);E=R(47254,100000)
q=3*(x-E*x*x+L*(g*g-6*x*g-4*x*g*g.d()));w=-q.d()*R(1,3)
c=R('2.4798');vs=[P,w,q,q-g*w,-g.d()-1,3+g.d(),c-6*L*(g+2*x),c-3*E*(g+x),c-E*(g+3*x)]
print('III floors x1e9',*[low(v,6)*10**9//1 for v in vs]);print('III endpoint P, center product, F end, center D2',P(1),3*E*P(0),1-4*L-2*E,-2*L*g(0)*g.d()(0))
M=R(13091,5000);t0=3*M/4
for a,b,s in [(R(2,3),R('.867'),R('2.5')),(R('.867'),R('.877'),R('2.31')),(R('.877'),R(1),R('2.25'))]:
    K=a+(b-a)*x; Z=(M+R(1,10**6))*K-(4*s-1-s*s)/(3*s)*((1+t0)*K-t0/2)
    p=s*(2*K-Z*(2*K-1));J=2*p*K-K*K-p*p*R(1,4)-3*s*K*(M*K-Z)*(2-2*K)
    print('K floors x1e9',*[low(v,4)*10**9//1 for v in (Z,M*K-Z,s*(2-Z)-R(67,125),J)])
P=A([1800,520,200,35,300,0,-955])*R(1,1000);g=(1-x)*P
E=R(999,1000)
for ratio in [R('4.5'),R('6.17')]:
    L=E/ratio;q=3*(x-E*x*x+L*(g*g-6*x*g-4*x*g*g.d()));w=-q.d()*R(1,3)
    print('IV',ratio,'floors x1e9',*[low(v,6)*10**9//1 for v in (P,w,q-g*w,3+g.d(),-1-g.d(),L*(g.d()+2)+E)])
```

**Observed output:**

```text
I optimal cost x1e12 (2488795505567, 2488795505568) cells 893579 571789
zero transfer contact 585512114 m times turn (59, 60)
999/1000 w,2Pw floors x1e12 66828257 256619201 cmax x1e12 (205032367, 205032369) turn (23, 24) cell 571158 sample Vpp/h2 floor -9168
II optimal cost x1e12 (2484120741325, 2484120741326) cells 931299 662584
zero transfer contact 678486463 m times turn (82, 83)
1 w,2Pw floors x1e12 38374878 146075798 cmax x1e12 (121075301, 121075303) turn (32, 33) cell 662569 sample Vpp/h2 floor -17566
40000/40001 w,2Pw floors x1e12 13374543 50942855 cmax x1e12 (42275307, 42275308) turn (32, 33) cell 662578 sample Vpp/h2 floor -50307
80000/80003 w,2Pw floors x1e12 874845 3378168 cmax x1e12 (2876687, 2876688) turn (32, 33) cell 662583 sample Vpp/h2 floor -739301
10000000/10000383 w,2Pw floors x1e12 74875 334068 cmax x1e12 (355206, 355207) turn (32, 33) cell 662583 sample Vpp/h2 floor -5987302
III floors x1e9 1749241000 2432 1582380000 1582380000 600929000 679366619 20380 40973 1062180000
III endpoint P, center product, F end, center D2 2 123987951321/50000000000 -9529/12500 57215189885727159/50000000000000000
K floors x1e9 1381022055 364444611 244403920 4728506
K floors x1e9 1604698222 665281177 345353806 30459
K floors x1e9 1592338995 703822404 13584729 2257024
IV 9/2 floors x1e9 1800000000 19807209 3000000 664968739 280000000 924623060
IV 617/100 floors x1e9 1800000000 1295391 3000000 664968739 280000000 944754257
```
