# R24 v8 · Independent correctness review 13

<!-- review: correctness 5d399b55bdaee944b558333d437a7b5e3d8fa3c8afc6d3b798cd2f2a1929652a -->

## Abstract and agent verdict

**Minor revision; HOLD external submission.** I hashed [1] to SHA-256 `5d399b55bdaee944b558333d437a7b5e3d8fa3c8afc6d3b798cd2f2a1929652a`. This is a mathematical agent review, not peer review. I find no overturned counterexample for the specified unreduced local law. The negative integrable affine contraction is the **Einstein total**, not necessarily a matter average. Both pulse wedges permit arbitrarily small spectral amplitude on cuts; none of the six passes the joint $.01$ amplitude and $.01$ relative component tests. The bag has all-null completeness at strong curvature. I find a necessary **path qualification** in the abstract, with an explicit countertest below. My independent interval calculation supports the actual switched inequalities and the distinction at $r=9.058$: the assigned-sum zero is in $(-.64672,-.64668)$ on the throat and $(-.64807,-.64765)$ on the bag. I also support the separate journal mean-square implication at $8|\beta|=1$, not as a result of v8 or a finite ANEC example.

| Notation | Meaning in this review |
|---|---|
| $G,Q,D$ | Einstein total, net model correction, conserved residual $G-Q$ |
| $Q_q,Q_g,\mathcal T$ | assigned field term, finite gravitational term on RHS, $D+Q_q=G-Q_g$ |
| $A,r,q$ | $-\alpha,\beta/A,a_q/A$ only for $\alpha<0$; $a_q$ is the field box coefficient |
| $f,F,f_g$ | $1-\alpha R/3$, rank-one algebraic null coefficient when defined, $1+(a_q-\alpha)R/3$ |
| $s,v,\xi,y;w$ | wave coordinates and exponential-pulse log factor |
| $z,b,S,e,u,\chi_i$ | bag radius, $43/2-z$, baseline (22), cap coefficient, actual potential, $z^iu^{(i)}$ |
| $\Pi,\mathcal N_0,\Delta$ | scaled normal pressure, scaled residual null gap evaluated at polynomial ratio zero, scaled density minus normal pressure; scale $L^2z^4$ |
| $(M_b,B_b,C_b),(M_t,B_t,C_t)$ | positive mass, box and Euler moments of one active bag visit and one throat half, respectively |
| $U_j,w_j,m_j,\lambda_j,B_j,X_j$ | oriented journal slope, logarithmic slope, $(1-w_j)U_j$, $w_j/U_j$, minus half affine total, $\dot w_j-m_j$ |

Equations numbered without a source refer to [1]. The attachment has local program identifiers only. I used the original checkout for evidence, not its v7 as the review target. I matched SHA-256 prefixes v7 `4269cb3878d7`, reports 11/12 `4864328310d0` / `f4dd4a4bac9b` [2], R11 v7 `852acfa7821e`, R17 v8 `1de26af26f63`, R19 v8 `e5e22e0da114`, R20 v9 `20f98017e605` and R22 v7 `44d653667550` to the current comparisons [3–7].

## 1. New request and v7 dispositions

**R24v8M1 — abstract line 9, first bullet.** Insert “parallel transported along future causal paths” in place of “transported”. The bound on the initial boost is not by itself enough. At $s=0$, choose a small rectangle in $(v,\xi)$ through the origin inside the tilted cut, holding $y$ fixed. In the frame $E_i=e^{-w}\partial_i/\sqrt A$ (null pair $s,v$), $w_s=0$ and the conformal connection gives
$$
 \nabla_\xi E_i=0,\qquad \nabla_v E_s=w_\xi E_\xi,\quad
 \nabla_v E_\xi=w_\xi E_v,\qquad \nabla_v E_v=\nabla_v E_y=0.
$$
Hence one circuit transports $E_s$ to $E_s+\tau E_\xi+\tau^2 E_v/2$ with $|\tau|=|\Delta v|\,|w_\xi(\xi_2)-w_\xi(\xi_1)|>0$ by $B_p>0$ in (8)–(9). After $n$ circuits replace $\tau$ by $n\tau$. At the base $E_sR=E_vR=0$ and $E_\xi R\ne0$ for small positive amplitude. Thus the new component of $dR$ grows linearly without bound, starting even with the standard Cartesian tetrad (take its constant null combination). The null Ricci component acquires $-2e^{-2w} C_p(n\tau)^2/A$. Neither arbitrary transport nor unrestricted boosts admit the uniform claim. **This does not contradict §6.2**: the loops are not future causal. On future causal paths $s,v$ are monotone, giving the stated connection budget $e^{5/8}+e^{11/16}/4$ by integrating the two separate bounds on $e^\xi$ against $ds/2,dv$. This is also why an initially bounded boost and fixed finite order suffice there.

| Request [2,8] | Disposition on v8 |
|---|---|
| M1, P1 | Repaired §6.2. Both relative component inequalities apply also at zeros. Along a compact regular path piece the first gives a two-sided Grönwall inequality; zeros propagate. No such argument for absolute jets. Preserve separate GH, all-null and inextendibility questions; narrow the abstract as above. |
| M2, E1 | Repaired §6.2: $0<s<1$ **before** boost. Stationary case is not inferred by continuity of a nonzero slope. Calculation below. |
| M3 | Partial. My uniform cap and allocation tests in §§3,7 below go beyond point samples. Still hold the full component and auxiliary smoothing audits, independent replay and historical reconstruction. |
| P2 | Repaired §3.2 item 5. Expanding $e^{-2w}(D_p B_p/A_p-B_p-3A_p^2)$ gives $1+(6\gamma-3)F_p+O(F_p^2)$. At $r=31/6$, $q=-3/2$, $\gamma=71/72$ the weight perturbation cancels out of the constant mean. The residual linear coefficient $35/12$ in that mean yields **positive** raw $+(35/6)\varepsilon^3\int h(h')^2$ for the sum whereas the total starts negative quadratically. Not a finite transition rule. |
| P3a, P3b | Repaired §§4.2,7.1. The wall operator is not identically zero, not nowhere zero. $3(1-.998062645)20\pi\simeq.3652$ per vector is the optimized $.01$ lens supremum, not the whole family. |
| S1 | Repaired A.3. I could open the scan at p. 3730; qualification in §6 below. |
| E2 | Rebound [3] lines 595–622, 651–661, 759–793, 960–1019; v6 retained as historical. Tilt quadrature and discrete thresholds are not chart certificates. |
| E3 | Supported §7.1, first common list. Different pointwise answers despite identical crossing signs. |
| E4 | Rebound [6] 154–164, 496–506. Full-slice timelike completeness is essential. |
| E5 | Rebound [7] 232–307, 495–537, 656–658. The zero of radial speed at the turn is not a zero derivative of the primitive in radius. |
| E6 | Supported §7.1, second common list, by different outward sums below. Do not use the earlier rounded rows as directed bounds. |
| E7 | Rebound [4] 311–316, 469–653 (including 538–549), 693–744. The selected-end rate for $94/125$ and the two-ended $L^1$ test through $3/4$ are distinct. |

## 2. Reduction, resonant expansion and causal domains

Raising (1) gives (2) since the scalar term of $H^{(1)}/6$ is $R^2/12-\Box R/3$ and the Ricci-polynomial linear multiplier is $1-(\alpha+2\beta)R/3$. The Hessian commutator cancels the contracted Bianchi terms in the first divergence; conformal Codazzi is needed for the second. With the given curvature sign the trace is $\alpha\Box R-\beta E_4/2$. Restriction before differentiation would lose important terms, especially in [3].

**Two-null comparison, not (8) or (10).** On the symmetry axis write $p=w^{(2)}_v$, $d=p_v$, $L_x=w^{(2)}_{\xi\xi}$, $C=L_x-2p_s-2w^{(2)}_sp$ for the other exponent $w^{(2)}$ in [3], using its pre-boost opposite null coordinate. Parity kills the transverse first derivative, not $L_x$. Equation (3) gives $R_{vv}=2(p^2-d)$, $R_{sv}=C-2p_s$ and scalar $-6e^{-2w^{(2)}}C$. The square contributes $-2e^{-2w^{(2)}}R_{sv}R_{vv}$. The polynomial in $e^{2w^{(2)}}D_{vv}/2$ is therefore
$$
 -\hat a(C_{vv}-6p C_v+6p^2 C)+2\hat b(C+2p_s)(p^2-d).
$$
Now $[v^3]C=-d_s d$ and the fifth coefficient is $2(3\hat a-\hat b)d_s d^3$. At resonance substitution leaves $\hat a[4dp_s-10d_sp+6(p\partial_v L_x-dL_x)]$: the last parenthesis is constant since both factors are affine in $v$. This proves the stated nonzero slope for $0<s<1$. At zero the slope vanishes. With $d=-C_u\theta_J^2$ in [3]'s notation the remainder polynomial there is $-3K_J^2\theta_J^2/2-(32 C_u^2+6\hat a C_u C_x)\theta_J^4$; off resonance the ratio of $ss$ to $vv$ leading quartics is $64-2/(C_u\theta_J^2)$, negative under the stated guard. Gaussian decay eliminates the Einstein part and gives finite opposite-null affine cost, with scalar divergence. No conclusion about all possible extensions or the old divided remainder estimate follows.

**Pulses.** In (9) the spacelike projector kills the null dyad on either side. The actual eigenvalue gap is $2e^{-2w}C_p$ in magnitude, simple branch $3e^{-2w}B_p$ while $C_p>0$. At $r=1,31/9$ I get binary64 first contacts $.001666212,.000967002$ respectively by bisecting $e^{-2w}\max(6N_p,3rB_p)=.01$ on $[0,.002]$; trace then **simple** branch. These are diagnostics; monotonicity and interval slack in §3.2, not a search over samples, justify the first-contact construction. The nondust normal pressure is negative by integrating the divergence equation from zero. For (10) complete the square only inside support: the positive transverse coefficient and the sign of $D_{yy}$ have slack there after removing $F_h^2$; at the edges use zero jets. The contracted first derivative of (10) can be small while the normalized transverse Hessian tends to $-1$; (8) tends to $+1$. In both, relative time derivatives diverge at the joins. The larger coefficient scale cannot rescue either.

**Geometry.** The graph inequalities make $v-h_\pm$ nondecreasing; a bounded future clock bounds $s$ and the log ratio separately. A finite limit cannot pinch both gaps, because the lower gap keeps its initial positive lower bound; the log ratio then keeps the other positive too. Reverse for the past. Thus the lens is a proper open image (not a proper map), Cauchy but extendible. Bounded conformal weight excludes a complete null end at a finite flat cut. Bounded $v$ forces a whole straight null line to have constant transverse coordinates, then the caps force $v=0$. All such lines are achronal by the flat cones, and integration by parts gives (7). In the tilted cut positivity of the quadratic radius for all $s$ kills the $y$ slope, then its linear coefficient. The slope at zero fixes the unique fibre; constant-$s$ lines lose an end. In any GH open restriction the diamond deformation works **only with an internal connecting curve**. At an intersection this works in both orders; the two supporting planes must agree on the forbidden $C_p=0$ surface for every $y$, forcing equal slopes by its unbounded transverse location. A vertical line paired with a changing line reaches that surface in one order. No angular openness or freely translatable pair. At tilt $.12$ the central $v$ changes by $-.2808$; offset alignment is an ambient isometry only. The negative/positive tilt samples concern the sum, not $G$.

Ambient pulses are GH and null complete by their lower conformal floors but lose residual NEC, by $P<0$ at the exponential root and the mirror phase $\pi/2$ for small pulses. In (11) the coefficient $2+4\beta B_0'^2$ vanishes on the wave, but $h''(0)<0$ makes the extended $ss$ contraction negative past $\log2$. The left horizon has finite cost and permits local AdS continuation, not global achronality in arbitrary extensions. The translated generator is null, its coordinate differential need not be. In (13) the $ds^2$ residual coefficient vanishes by $(4\alpha+2\beta)b_D=1$; (16) is a square plus the nonnegative sector remainder. The **full** shifted wave is GH, WEC, null incomplete but $C^2$-inextendible: a first broken-null exit in any connected extension would have finite cost with bounded scalar, impossible for a transverse ray. Null completeness alone also forbids such a regular exit, not necessarily a continuous one. Null rotations at fixed offset preserve raw costs on these full domains but divide incident-normalized magnitudes by $1+m_y^2$. The diamond with nonzero vertical allowance forces unbounded transverse ranges on static tails in either GH cut with a changing-$s$ line. In (11) this includes the singular relative rate of the join; in (13) even a scalar zero with nonzero box.

**Throat versus bag.** The planar throat loses slice-null curves in finite past clock. On full slices, $|d\zeta|\le dT_{\rm dS}$ rules out timelike shortcuts to the unit-slope crossing, and compact sphere plus bounded spatial speeds give endpoints for bounded time. The warp floor bounds the normal speed and de Sitter geodesic clock on finite affine intervals, hence continuation for all types. In (21) the cap pole costs $\int(1+\sigma)^{-2}d\sigma$, not a finite cut; constant-argument lines have zero contraction, not strict negativity. The equations for $P_{\rm geo},X$ are linear with bounded coefficients once $\sigma$ stays in a compact interior range; the first integral excludes reaching either end in finite parameter. The two monotone boundary functions give GH. Thus [9] applies to the full throat and bag only here, analytically. The active stationary leaf has squared intrinsic radius times scalar $-2409/800$ versus $-3$; **R22 is not an extension of R20**. Only the descending cutoff-to-turn and returning turn-to-cutoff visits are active. A smooth positive-kinetic scalar multiplet with locally Lipschitz force cannot leave constant data at the flat join, by ODE uniqueness. Smooth fields with the separate continuous non-Lipschitz force are not excluded.

## 3. Uniform signs and allocations

**Independent reduction.** In $L$-units the radial and slice sectional curvatures are $u'/(2z),u/z^2$ by (23). Thus $\mathcal R=3u'/z+6u/z^2$, and the Hessian eigenvalues are $(1-u)\mathcal R''-u'\mathcal R'/2,(1-u)\mathcal R'/z$. Inserting the normal entry of (2), eliminating the radial Hessian against its trace, gives
$$
 \Pi=-3uz^2+24(1-u)(\chi_2+\chi_1-4u)+6\chi_1^2+24(r-1)u^2.
$$
Differentiating via $z\chi_i'=i\chi_i+\chi_{i+1}$ and using conservation gives $\Phi_N=(4\Pi-z\Pi')/3=\mathcal N_0+16ru(2u-\chi_1)$, $\Phi_E=\Phi_N-\Pi$, $\Delta=\Phi_N-2\Pi$. This reproduces the cubic-jet polynomial in §5.2 item 5 and [7] (14); continuity gives the turn values. For (18) instead use $u=\exp[-2(z-3/2)]$ with $z$ here replaced by $Z_{\rm th}$ and divide by $8u$ for hats. This recovers $32N_0$ with linear terms $1586,-1824$, not the older conflicting pair. At the neck $N_G=-45/32$, $N_0=19/32$; $r=2$ passes DEC there but fails at $w_{\rm th}=1/2$. The increasing normalized derivative numerator in (20) has only one sign change after division by $w_{\rm th}^2$ (negative inverse powers, then positive higher coefficients); use the global maximum, not that neck test.

**Interval attack.** The attachment tests $\mathcal N_0>.106z^2(2u-\chi_1)$, $\Phi_E|_{r=1}>0$ and $\Delta>0$ at the indicated sufficient ratios, not just the two optimally chosen amplitudes. On the switch it encloses all $e$ simultaneously and requires $u+\chi_1<0$, giving positive slopes for both the density and DEC tests. On each constant-step layer I subtract the pure quadratic profile *first*, then divide the difference by $S$. This is exact by the directional derivative at the midpoint of the jet segment, since every polynomial is at most quadratic. Below 2 use $e=0$. Above 3 the subtracted DEC slope is $-16[(1+zl)S+(4+zl)ez^2]$ with $l=-2-b^{-2}$; it is positive, as are the subtracted density and null slopes in §5.1. Restore the pure contribution, nonnegative by $8re\le1$, **not** by a nonnegative unsubtracted slope. The cutoff itself is pure. The result covers WEC for all allowed caps and DEC from $8.6$ (from $8.5$ if $e\le10^{-6}$). The outgoing $89/40$ and incoming $11/5$ point exclusions agree respectively at $8.43$ and $8.55$. The latter excludes $8.5$ at the largest cap too. The inner $z=1.565$ ratio below $.107$ and the global $.106$ test suffice for the signed switch; no uniqueness of the minimizer is needed.

**Allocation checks.** When the affine scalar derivative vanishes at the endpoints, $\int\mathcal T_{kk}=\int f_g G_{kk}$ in the same affine measure, not pointwise. At the turn the radial speed, not the radius derivative of the primitive, vanishes. With the positive factors removed the signs for $G,Q_q,\mathcal T$ come from $-M_i,qB_i-rC_i,(1+q)B_i-M_i$ for $i=b,t$, summing both visits on the bag. The two independent normalizations cancel only in each geometry's own ratios. My integers imply $1.7100<C_b/B_b<1.7122$ and $1.71668<C_t/B_t<1.71688$, both outside the species range. At $q=-76/795$, $r=76/5$ the first list in §7.1 has weights $(-1,159)$ and $-q/(1+q)=76/719<.106$. Thus the bag sum passes NEC; the throat test at $13/200$ gives $(-.00723,-.00722)$ at each of two leaves. Both sum integrals are positive. For two Dirac and one vector, $(-6,84)$, $q=-.647$, $r=9.058$, the last row for each geometry in §7 bounds $.353B_i-M_i$: **negative on the throat, positive on each bag visit**; both sums fail NEC and both residuals pass DEC. Changing only $q$ cannot change $G,D,Q$. No claim about a measured flux or any Maxwell state.

## 4. Rigidity, coefficients, and the separate journal

**R19 and R17.** R19 [5] (5) differentiates $a^{-3}$ as well as the bracket. II needs global residual NEC in the stated sufficient criterion and $\beta+9\alpha\le0$ for monotonicity of $\Omega_{\rm fl}$, not $Q_{\rm fl}$. With $H=-t_{\rm fl}^3,\alpha=1,\beta=-9$ one gets $N_{\rm fl}(0)=-12$ and derivative $12$ despite the vacuous conditional sign of I. The direct zero-Euler comparison needs full Euclidean slices, a positive smooth scale on the whole cosmic axis, global $f>0$ and residual NEC, both affine ends, hence ordinary null completeness and achronal straight projections. For expansion $\theta_{\rm fl}$ and logarithmic slope $v_{\log}$ the square left after comparison is $(\theta_{\rm fl}-2v_{\log})^2/2$; no floor is needed for this proof. A lone chord is insufficient for the splitting comparison below. Neither the closed $10\le r\le28$ floor $1/500$ nor any proposed $9/7$ threshold transfers to these non-FRW charts.

For the jets, the derivative of $m_L$ in argument is $(p_0-2Q_{\rm jet}p_1)p_2$. It cancels the Euler contribution via (29). At $3/11$, $|e_L|,|h_L|\le1$ suffice by completing squares. At $1/2$ the zero-determinant corner cannot just be dropped. At $3/4$ equality of the flux coefficient on a nonzero-slope interval forces $\beta u_L=-\beta v_L=3/4$ and constant $m_L$ with nonzero $X_L$; the derivative above would give a square-root profile with $v_L=0$. Infinite negative product averages do not meet the $L^1$ premise. The metric transfer needs an unbroken chord of nonzero argument speed, a single-valued positive profile and two infinite ends in that domain, not a prior surjectivity assumption. With zero box, $F^2$ is nondecreasing when $w_{\rm or}\ge1/2$ on the oriented branch. A new positive component after $F\le0$ must start there; the convexity inequality for $q_{\rm or}w_{\rm or}'$ prevents a downward crossing and the positive tangent then precludes completeness. The nonconstant tail has $0<w_{\rm or}<1$. The smoothing bound follows from $I_a\le P_a/12$ and $(1+q_{\rm or})\ge9/4$ on the positive transition in [4]: $U_J^2/H_J\ge1-2P_a/27$, giving $25P_a/27\le-p_0p_2\le P_a$. I did not independently certify every companion slope enclosure, exceptional profile or proposed restart estimate. The distinction between the jet root, analytical thresholds, and hand-only whole-plane claims is appropriate.

**A08e.66–66b [10], journal only.** I hashed exactly the first 6,405 bytes to `5fd7d698dfee7d500ea7cd543e433e6500ddb7dff9bc4e80feaf2c6e079172ba`. This is not part of [1]. Take [4] §3.7: two-ended nonconstant single profile, no independent traceless stress, zero box, $8|\beta|=1$, negative physical sign with residual DEC or positive sign with residual SEC. Orient argument and affine variable by the sign and use positive measure from a fixed positive-tail event. The causal role reverses, but $d_r+d_t\ge0$ gives the same $m_j\ge2$ and $m_j(4-m_j)/(2(m_j-1))\le\dot w_j\le m_j$ in both cases.

I checked the prerequisite rather than assuming mean-square control. In [4] (16)–(17), subtract $256w_j-64-96w_j\dot w_j$ from $B_j+\dot A_c(U_j)$. Above 100 the gap is at least 208: through 200 use $-\dot w_j\le100$; beyond, $3B_j/4$ dominates $96w_j(-\dot w_j)$ on a fall. Below 100 the difference is exactly
$$
 (U_j-8)^2+16U_j(1-2w_j)^2+16w_j[4(m_j-4)+6\dot w_j].
$$
The bracket is at least $(m_j-4)^2/(m_j-1)$. The boundary errors are bounded since $0<\lambda_j\le1/8$, the clip has bounded primitive, and $0<w_j<1$. Thus on durations tending to infinity with $\langle B_j\rangle\to64$ the high set has vanishing relative measure; on the complement $U_j\to8,w_j\to1/2,m_j\to4$, then $\dot w_j\to0$ in normalized measure. This proves convergence of $B_j$ in measure, not yet control of $U_j^2$.

For $P(w_j)=-(1-w_j)^2(1+2w_j)/6$ I obtain
$$
 \lambda_j^2\{w_j(1-w_j)B_j+(P/\lambda_j)^{\displaystyle\cdot}\}
 =w_j^2(1-w_j)^2-P(1-2w_j)=(1-w_j)^2(1+2w_j^2)/6.
$$
The sign of the **final** endpoint matters. The nonpositive primitive gives a limsup of 16 for the mean of $W_j=(1+2w_j^2)U_j^2/6$, and $\min(W_j,16)$ tends to 16 in mean, so $\langle|W_j-16|\rangle\to0$. Multiplying by a bounded factor tending in measure to four yields $U_j^2\to64$ in mean absolute error, hence $U_j\to8$ in mean square. Conversely the latter gives $\langle U_j^2\rangle\to64$, and $B_j=U_j^2-\dot U_j$ gives the required limsup since $U_j\ge2$. Equation (17) gives the liminf and hence the terminal slope divided by duration tends to zero. No bounded terminal slope or interchanging different sequences is needed.

Multiplication by bounded $1-w_j$ gives $m_j\to4$ in mean square. Then $\dot w_j^2\le m_j^2$ and truncation at 16 controls the excess by $|m_j^2-16|$, whose mean vanishes. Thus $X_j\to-4$ in mean square. Taking the threefold and radial Ricci entries $8m_j+4\dot w_j,12\dot w_j$ gives $(32,0)$ and scalar 96. The Ricci square and $2\,\mathrm{Ric}^2-R^2/3$ converge in mean absolute error to 3072 by Cauchy–Schwarz. In radial-first order $6m_j(m_j-2)$ and that entry plus $8X_j(m_j-1)$ give residual $(48,-48)$, total $(-48,-16)$ and net Euler $(-96,32)$. Negate all mixed entries and exchange causal roles on the reflected geometry. **Support .66, .66a, .66b** in precisely this sequence sense, not pointwise convergence, arbitrary boosted flux, a separate Hessian term, or a finite total integral.

## 5. Energy ledger and scale checks

The entries below are **global** NEC/WEC/DEC/SEC, not claims at every event. A failure of NEC forces all four failures. For each of the six $G,Q$ are both NNNN because a negative total contraction occurs with nonnegative residual. For **any unshifted** example $Q_q=Q, Q_g=0,\mathcal T=G$ (NNNN, YYYY, NNNN). Question marks mean not established for that assignment.

| Domain and allocation | $D$ | $Q_q$ | $Q_g$ | $\mathcal T$ |
|---|---|---|---|---|
| Exponential lens or tilt, small pulse, nonzero finite shift | YYYN | NNNN | NNNN | NNNN |
| Exponential ambient, same split | NNNN | NNNN | NNNN | NNNN |
| Mirror small lens / ambient, no physical list | YYYN / NNNN | ???? | ???? | ???? |
| AdS lens / ambient, no physical list | YNNN / NNNN | ???? | ???? | ???? |
| Shifted wave, scalar prescription, lens or full | YYNN | NNNN | NNNN | NNNN |
| Throat planar / full, $0\le q\le r$ | YY(iff (20))N | NNNN | NNNN | YNNN |
| Bag, $0\le q\le r$ | YY(cap test)N | NNNN | NNNN | YNNN |
| First common list, throat / bag | YYYN | NNNN | NNNN | NNNN / YNNN |
| Second common list, both | YYYN | NNNN | NNNN | NNNN |

The bag DEC gap between exclusion through 8.43 and sufficiency from 8.6 is not settled in general; the two different 8.5 verdicts above matter. On the bag at $q=-.1$ both separate terms and the sum fail all four despite a positive sum average. Other untested splits are unknown here. The shifted wave test vector with $\ell(n)=0$ gives $[2+8(\beta-\alpha)b_D]t_Dh''$ in the scalar split, showing why even strictly positive averages need not give NEC. No identified matter source follows from $D$ by subtraction.

In units $\hbar=c_{\rm light}=1$ the species weights for real scalars, Dirac fields and vectors are $(1,6,-18\text{ or }12)$ and $(1,11,62)$ in $\ell_P^2/(360\pi)$. For inverse-metric variation the RHS shift $+2\kappa H^{(1)}$ in physical stress gives $\Delta\alpha=-96\pi\ell_P^2\kappa$; $\alpha_0=2\kappa$. The compensated change from $-18$ to $+12$ adds $n_1/(576\pi^2)$ to $\alpha_0$ and moves $q=-1$ to $2/3$ at $31/9$, not a measurement. Unit-energy averages require dividing first by the fixed reference energy, then by $8\pi G_N$ for integrated physical stress (inverse length cubed). Some independent scale checks:

* At the $.01$ pulse endpoints $\inf f=299/300$ and approximately $.998062645$ respectively. No general rank-one $F$. Mirror $f\ge1-c/3$ and length $\sqrt\alpha\,\sigma_{\rm mir}$, no free-field negative Euler list. The exponential vector length reaches $\ell_P$ from 63 vectors.
* AdS $f=1,\min F=0$, spectral amplitude $3/2$, inverse-fourth relative join divergence. Shifted simple amplitude $3\beta b_D>9/11$, $\min f=1-2\alpha b_D$, no global rank-one factor, transverse scalar and spectral magnitudes unbounded. Unshifted $+12$ vectors give $R\ell_P^2=540\pi/(43n_1)$ at the centre only. At the scalar zero $\Box R=-24 b_D^2$.
* Throat neck $(32/3,16r)$, $\min f=-23/9$, $\min F=-23/9-64r/9$; bag global $(803/75,801r/50)$, minima $-578/225,-578/225-64r/9$. Relative normal Hessian in $A$ units $32/3$ and $344870283/32120000$ respectively. Neither has a positive divisor under nonnegative $q$ at the neck. With pure scalars $L^2/\ell_P^2=n_0/(2880\pi r)$; strict neck curvature thresholds are $n_0>5760\pi r,5767.2\pi r$ respectively. Pure unshifted $-18$ vectors require at least $1006,1007$. These are not stability, operator-truncation or stress bounds.

## 6. Primary comparisons, formal boundary and remaining gates

I opened the following primary texts at the specified displays, not just abstracts. Links below are numbered in this report, not by [1]'s bibliography.

* [9] Theorem 1 requires a smooth time-oriented globally hyperbolic, **timelike complete** metric. Ordinary null completeness alone is not the hypothesis. [11] Theorem 1.6(i) prints the weighted proviso for $N\in[-\infty,2)\cup\{\infty\}$, but its following paragraph and §5 proof via (4.7) use weighted completeness in the conformal step. In four dimensions with weight $-\log f$ the measure is $f\,d\lambda$. Do not infer divergence merely from $f>0$. [12] (1.1), (2.8), Theorem 3.1(i), Lemma 3.4 and (3.8)–(3.11) use finite **excess** one here; use the modified expansion in both reciprocal displays and backward distance for the negative derivative. The support estimate is $-3$ divided by ordinary distance. Global curvature sign, ordinary null completeness and a null line, not a single complete geodesic with residual sign, support the comparison.
* [13] (2.5)–(2.11) and the text after (2.11) distinguish the vector signs by scheme and allow either allocation (they choose matter). [14] (2.7)–(2.15) give the $+12$ flat FRW density and half-action; [15] (3.6)–(3.9) count Majoranas, two per Dirac. [16] (28)–(32) give $\bar H=-H^{(3)},\bar I=H^{(1)}$, equal positive net scalar coefficients before a shift, not a prescription for the residual. [17] Definitions 1.1–1.2 and Lemmas 2.1–2.4 concern conformal embeddings and weights one and three, causal propagation and the microlocal condition, not determination of stress from its trace.
* [18] p. 3730 §§V–VI excludes non-Taylor solutions **when imposing** the perturbative constraint, explicitly leaving a choice for quantum corrections. [19] (2.6), (3.5)–(3.11) count higher derivatives with explicit loop order, differentiating the radiation equation and cancelling scale velocity in reaching (3.8), not justifying a turn by division. Reducing loops alone does not discard a leading classical curvature square. [20] after (9) and (10) uses positive action derivative in FLRW; [21] (19)–(21) and the two cases following reverse the static inequality when that derivative changes sign. Neither identifies the derivative with the Euler-adjusted $F$.
* [22] (2.1)–(2.4), (3.1)–(3.2): $H=2\chi h''$, $\partial_{r_w}=U\partial_\chi$ give $H''+3A_w'H'=-4Z_D t_Dh''$ with no screen Laplacian. Shared coordinates, not their source-free equation. [23] (1), Condition 1 and the following scope impose self-consistency and print strict positivity. [24] §II.A–B (3)–(5), Theorem 1 require a parallel-constructed tube with geometric convergence, transverse curvature bounds and minimally coupled Hadamard stress. The tilted congruence and residual sign do not supply them.
* For [10], [25] (2.1)–(2.6), Theorem 1 and (3.8) use Einstein totals on full flat/open FRW slices, independent endpoint limits and $a\,dt$. For the reflected open cone this is half the positive chord measure, hence four times its contraction, not a residual pressure equality theorem. [26] below (2.3), (2.7), (2.12)–(2.15) give the static stiff solution for curvature $-1$, rescaled coupling $1/8$: radius squared $1/16$, density 48. Their inverse-metric stress prefactor is different. This compares the normalized field equations only. [27] (6)–(7), (25) at zero dark radiation also give coupling two at unit radius; I would not use the different bracket in (28) for that inference.

**S11a open.** APS PDF access gave HTTP 401 for Brown–Cassidy, Fischetti–Hartle–Hu and Anderson I/II [28]. The Starobinsky DOI returned metadata only. Unchecked equations, no priority conclusions. I have not audited every additional background citation or every QFT transport step.

**R1/S12b, static only.** I retrieved the public recursive tree [29], untruncated, and the raw A02 specification, manifest, comparator, digest map and receipt. I matched all **95** published blob IDs against the ten local exported directories using the byte length and blob prefix, and checked all **75** SHA-256 input entries against both maps there. The ten Challenge/Main target headers agreed after whitespace and line-comment removal, at the declaration lines listed in A.1. The seven chart specifications agree through 221: 19–64 fix the sign convention and local tensors; 104–134 require affine derivatives, nowhere-zero null tangent and exclude AC future timelike connections; 158–191 use the smooth chart, timelike time differential, conserved stress, component equation and integrability of **total**; 199–221 give one conformal pullback (not onto) and residual NEC. A02 226–260 test only real eigenpairs and endpoint limits under bounded chart time. Bag 223–272 test WEC on causal vectors and every nonzero null initial datum. Its Main 64ff uses the existential minimum, not the full cap bound. The shifted Main 4446ff uses the same metric and line for both negations. Lorentz Challenge 36ff uses five transport laws and three bounds through $3/11$; the satisfiability conjunct explicitly checks only the three stated subconditions. The plane and bag kernel targets do not state the chart results. No unconditional matter realization, all-profile bridge or DEC certificate follows.

All ten toolchains read Lean v4.35.0. Ordered resolved nine-pair manifest SHA-256 `0644754dbf3754cf5c97bdd8a3ea8557549ac64f2c8c3f7ba1cb51c42966096b` including Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, not the moving input labels. Comparator Challenge/Main, nanoda enabled, only Classical.choice, Quot.sound and propext permitted. Recorded plain/paranoid accepted exit-zero pairs match both target hashes; finish order 88, 95, 139, 140, 144, 145, 164, 166, 170, 171, 174, 175, 176, 184, 185, 186, 188, 190, 374, 376. These are internal receipts, **not independent replay**. I did not execute Lean or any evidence code. I verified the kernel-only then full bag tree distinction [30]. Public v1 and v3 bytes [31] hash to `56685ec5b125` and `14b99da49d2f` prefixes. The reported intermediate v2 `d8e68a63fd1f` remains unauthenticated. The recorded v4–6 targets `cbe9a2a26bdf`, `814701f2c5a4`, `27b568b424d1` precede [2], not independent reviews of [1]. For R20 I started at v3 reports 5/6 (`31ceb7f62550`), then the v4–9 pairs 7/8 through 17/18. The historical off-neck, normal covector, clock, state and global-sign objections are distinct from the formal targets.

**HOLD.** Public static inputs are not an authenticated pre-backfill history. Missing historical run caches, checker identity and complete private revision order remain internal-only, not replayable from the receipts. Require independent clean pinned replay, historical manifest reconciliation, reproducible per-family tensor reductions covering the revised claims (this attachment covers the cap and comparison, not all four-dimensional formulas), remaining uniform checks, display/link review, separate same-digest physics review and **independent human QFT-on-curved-spacetime specialist review before submission** (R8/S12). R2–5, R7, R9 and S02/S10 are addressed for this local-law comparison subject to the path amendment and stated gates. No disposition of sibling-only S01/S03–05/S08 or a warp, priority or production-method claim by inheritance.

## 7. Independent runnable calculation

Command: give the following single block on standard input to **bun -** (plain JavaScript with BigInt, no packages). I ran the block in isolated Bun JS evaluation. It uses no project code. The integer intervals are multiples of $10^{-21}$; multiplication allows one extra unit at each endpoint for truncation. All reciprocals have positive inputs. To enclose $\exp(-x)$ on $[0,64]$ use the degree-20 positive series at $x/64$ with $3/21!<61\cdot10^{-21}$ remainder, six squarings and reciprocal. The logarithm uses $\operatorname{atanh}((1-a)/(1+a))$ after binary rescaling; the ratio is at most $1/3$ up to rounding, the omitted series below 20 grid units. The constant for $\log(2)/2$ can be checked with the same series through degree 49. For step argument $t\le1/32$, bound the four jets by $\exp(32/31-1/t)$ times $1,2t^{-2},2t^{-3}+4t^{-4},12t^{-4}+12t^{-5}+8t^{-6}$, respectively; each power times the exponential increases to the right endpoint. Reflect the other half including the second derivative sign.

Off switch the four input increments are divided by $S$ and scaled by $k^i$ for derivative index $i$, where $k=b^2$ on the last unit and 1 elsewhere. The midpoint derivatives described in §3 give differences scaled by $k^3/S$. The last interval closes only for the scaled polynomial; throughout the last unit $S\le e^{-39.95}<10^{-16}$. On switch use the actual full jet and midpoint from zero, evaluating the expanded DEC difference directly to avoid interval cancellation. The first printed row counts successful dyadic cells below 2, on the switch twice (full and smaller caps), from 3 to 20.5 and on the last unit. Next are the two DEC differences, the inner ratio and the throat common-list test. The two groups of six lines then enclose mass, box, Euler, sum zero, field zero and $.353B_i-M_i$ on a throat half and on **either** bag visit. The latter bounds thus hold for the crossing ratios by positive weighting.

For the throat integrate over $y_t=\tanh(\mu x)\in[0,1]$; the three integrands are decreasing since $Z_{\rm th}\ge1.5$ and $(Z_{\rm th}^2-1)/Z_{\rm th}^5$ decreases. For the baseline bag substitute $z=1.5+16t^2$ and put $d=2+b^{-2}$, $a_b=2+1/(20b)$, $p_b=(1-S)/(a_b(z-1.5))$. The mass integrand is $4(2+zd)S/(z^3\sqrt{a_bp_b})$. **All three full integrands decrease** on the retained interval: $S/\sqrt{p_b}$ decreases by the integral representation $p_b=\int_0^1 S^h dh$, and $zd'/d\le17.5/64$ there. For the box product the logarithmic derivative of $(z^2d^2-4)$ times $z$ is bounded by $2(9/5)(1+17.5/64)<5$, paid by $z^{-5}$. Hence right and left sums suffice without separately enclosing every panel factor. The omitted tail $z>17.5$ costs below $10^{-11}$ by $dS\le(11/4)e^{-2(z-1.5)}$, radial speed $>3/4$. On $z\ge2$ the layer mass is below $.116$ by integrating $(1+11z/8)e^{-2(z-1.5)}/[(3/4)z^3]$. The absolute integrated cap derivative of mass is at most $2/3+(1/2+11/8)\cdot.184/[2(3/4)^3]<1.1$ by the unit step change and the speed derivative. Box and Euler multipliers are bounded by $4.06+128e,1.48+16e$ with derivatives bounded by $128,16$ from $\theta'\le4$. Thus moment changes are below $(1.1,21,6)e$; the code pays $(23,421,121)10^{-6}$ including the omitted tail. These are outward analytical/computational checks, **not a Lean certificate**.

```js
const K=10n**21n,L=BigInt;
const iv=(a,b=a)=>[L(a)*K,L(b)*K], pt=x=>Array.isArray(x)?x:iv(x);
const add=(...xs)=>xs.map(pt).reduce(([a,b],[c,d])=>[a+c,b+d]);
const mul=(...xs)=>xs.map(pt).reduce(([a,b],[c,d])=>{
 const p=[a*c,a*d,b*c,b*d];return [p.reduce((u,v)=>u<v?u:v)/K-1n,p.reduce((u,v)=>u>v?u:v)/K+1n]});
const sub=(x,y)=>add(x,mul(-1,y)), inv=x=>{const [a,b]=pt(x);if(a<=0n)throw Error('pole');return [K*K/b,K*K/a+1n]};
const f=(a,b)=>mul(a,inv(b)), sq=x=>mul(x,x), cb=x=>mul(x,x,x);
function ex(x){ // decreasing exp(-x); positive Taylor terms on [0,1]
 if(x[0]>50n*K)return [0n,1n];if(x[1]>64n*K)return [0n,K];
 let h=iv(1),y=mul(x,inv(64));if(x[0]<-K/1000000n)throw Error('range');y[0]=y[0]<0n?0n:y[0];
 for(let i=20;i>=1;--i)h=add(1,mul(y,h,inv(i)));
 h[1]+=61n;for(let i=0;i<6;i++)h=sq(h);return inv(h)
}
function step(t){if(t[0]>=K/2n){const [a,b,c,d]=step([K-t[1],K-t[0]]);return [sub(1,a),b,mul(-1,c),d]}
 if(t[1]<=K/32n)return [[0n,K/10n**13n],[0n,K/10n**9n],mul(iv(-1,1),inv(10**5)),mul(iv(-1,1),inv(100))];
 const x=inv(t),y=inv(sub(1,t)),a=inv(add(1,inv(ex(sub(x,y))))),g=mul(a,sub(1,a)),h=sub(1,mul(2,a));
 const p=add(sq(x),sq(y)),q=mul(2,sub(cb(y),cb(x))),d=mul(6,add(sq(sq(x)),sq(sq(y))));
 return [a,mul(g,p),mul(g,add(q,mul(h,sq(p)))),mul(g,add(d,mul(3,h,p,q),mul(sub(1,mul(6,g)),cb(p))))]
}
function test(z,mode,den,r100,point=0){const Z=sq(z),b=sub(f(43,2),z),j=mode===3?b:iv(1),k=sq(j),g=mode===3?iv(1):inv(b);
 const S=mode===3&&b[0]<K/10n?[0n,100000n]:ex(add(mul(2,z),f(-61,20),inv(b)));
 let A=iv(1),B=mul(-1,z,add(mul(2,k),sq(g))),C=sub(sq(B),mul(2,Z,j,cb(g))),D=add(cb(B),mul(-6,Z,B,j,cb(g)),mul(-6,cb(z),k,sq(sq(g))));
 const E=mode?mul(point===1?iv(0):point===2?[K/L(den),K/L(den)]:[0n,K/L(den)],Z):iv(0);
 let u=add(E,mul(S,inv(2))),v=add(mul(2,k,E),mul(S,B,inv(2))),w=add(mul(2,E,sq(k)),mul(S,C,inv(2))),x=mul(S,D,inv(2));
 if(mode===1){const [a,h,c,d]=step([z[0]-2n*K,z[1]-2n*K]);
 A=add(S,mul(E,a));B=add(mul(S,B),mul(E,add(mul(2,a),mul(z,h))));
 C=add(mul(S,C),mul(E,add(mul(2,a),mul(4,z,h),mul(Z,c))));
 D=add(mul(S,D),mul(E,z,add(mul(6,h),mul(6,z,c),mul(Z,d))));
 if(add(A,B)[1]>=0n)return false;[u,v,w,x]=[A,B,C,D].map(t=>mul(t,inv(2)))}
 const N=add(mul(A,add(mul(add(mul(192,u),mul(-2,Z),-128),cb(k)),mul(-72,v,sq(k)),mul(-8,w,k),mul(8,x))),
 mul(B,add(mul(add(mul(-72,u),Z,56),sq(k)),mul(24,v,k),mul(4,w))),mul(C,add(mul(8,sub(1,u),k),mul(4,v))),mul(D,8,sub(u,1)));
 const P=add(mul(A,add(mul(add(mul(-3,Z),-96,mul(192,u)),cb(k)),mul(-24,w,k),mul(-24,v,sq(k)))),mul(B,add(mul(24,sub(1,u),sq(k)),mul(12,v,k))),mul(C,24,sub(1,u),k));
 const Y=mul(16,sq(k),add(mul(4,k,u,A),mul(-1,v,A),mul(-1,u,B)));
 const M=mul(Z,sq(k),sub(mul(2,A,k),B));
 const delta=mode===1?add(mul(f(-4800-16*r100,100),A,A),mul(f(-2400-16*r100,100),A,B),mul(-8,sub(1,A),add(mul(5,C),D)),mul(add(mul(4,Z),64),A),mul(B,add(Z,8,mul(4,C)))):add(N,mul(f(r100,100),Y),mul(-2,P),mul(f(-96*(r100-100),100),u,A,cb(k)));
 if(point)console.log((point===3?mul(N,inv(M)):delta).join(' '));return sub(N,mul(f(106,1000),M))[0]>0n&&sub(add(N,Y),P)[0]>0n&&delta[0]>0n
}
function split(a,b,mode,den,r,n=0){if(n>25)throw Error('failed '+[a,b,mode]);if((mode!==1||n>=5)&&test([a,b],mode,den,10*r))return 1;
 const c=(a+b)/2n;return split(a,c,mode,den,r,n+1)+split(c,b,mode,den,r,n+1)}
console.log(split(3n*K/2n,2n*K,0,50000,85),split(2n*K,3n*K,1,50000,86),split(2n*K,3n*K,1,1000000,85),split(3n*K,41n*K/2n,2,50000,85),split(41n*K/2n,43n*K/2n,3,50000,85));
test(f(89,40),1,50000,843,1);test(f(11,5),1,50000,855,2);test(f(1565,1000),0,50000,850,3);
const q=f(-76,795),a=f(13,200),z=add(f(3,2),a);
const n=add(-77,mul(1586,a),mul(1236,sq(a)),mul(248,cb(a)),mul(ex(mul(2,a)),add(96,mul(-1824,a),mul(-1664,sq(a)),mul(-384,cb(a)))));
console.log(add(mul(add(1,q),n),mul(q,8,add(1,z),sq(z))).join(' '));
function rt([a,b]){function root(x){if(x<=0n)throw Error('sqrt');let v=100n*K;while(true){const w=(v+x*K/v)/2n;if(w>=v)return v;v=w}}
 return [root(a),root(b)+1n]}
function logterm(a){ // -log(s)/2 for s in (0,1]
 let c=0;while(a[1]*2n<K){a=mul(2,a);c++}
 const y=mul(sub(1,a),inv(add(1,a))),d=sq(y);let h=iv(0);
 for(let i=39;i>=1;i-=2)h=add(inv(i),mul(d,h));
 return add(mul(y,h),mul(c,[346573590279972654708n,346573590279972654709n]),[0n,20n])
}
function sums(cap,n){let total=[0,0,0],top;
 for(let i=0;i<=n;i++){
  let z,m,l,c,t=f(i,n);
  if(cap){let w=mul(16,sq(t)),b=sub(20,w),a=add(2,inv(mul(20,b))),d=add(2,sq(inv(b))),y=mul(w,a),s=ex(y),p=i?mul(sub(1,s),inv(y)):iv(1);
   z=add(f(3,2),w);m=mul(4,add(2,mul(z,d)),s,inv(cb(z)),inv(rt(mul(a,p))));l=mul(8,sub(mul(z,d),2),s,inv(sq(z)));c=mul(16,s,inv(sq(z)))
  }else if(i===n){m=l=c=iv(0)}else{let s=sub(1,sq(t));z=add(f(3,2),logterm(s));m=mul(add(z,1),inv(mul(4,cb(z))));l=mul(16,sub(z,1),s,inv(sq(z)));c=mul(16,s,inv(sq(z)))}
  const a=[m,mul(m,l),mul(m,c)];if(!i)top=a;else total=total.map((x,j)=>add(x,a[j]));
  if(i===n){const intervals=total.map((x,j)=>{let d=cap?[23n,421n,121n][j]*K/1000000n:0n;
   return [x[0]/L(n)-d,(x[1]+top[j][1]-a[j][0])/L(n)+1n+d]});
   const [M,B,C]=intervals;for(const pair of [...intervals,sub(mul(M,inv(B)),1),mul(C,inv(B)),sub(mul(353,inv(1000),B),M)])console.log(pair.join(' '))}
 }
}
sums(false,32768);sums(true,32768);
```

Observed output:

```text
3306 854 601 18 100
-16838850715106499373 -16838850715104371689
-57441067903831441182 -57441067903829324376
106308121829940414083 106308121829940988378
-7224506363621863053 -7224506363621698921
136002679471950169901 136008330875306658240
384950314052056725236 384970407930657573560
660872007132375370193 660912194889577041538
-646719133028927453482 -646686011387655891058
1716682616424414388346 1716876622161170823086
-120870014930634235 -108125472428046297
543824206495649548804 543998099155582744221
1543955698269755743682 1545254132962761754987
2642396151949154119034 2643547610864234475356
-648068110678365113473 -647659515253437748101
1710007496878723311703 1712191362632194528812
1018262333641033295 1650502440205351255
```

## References

1. [R24 v8](non-frw-anec-counterexamples.md), exact digest above.
2. [R24 v7 correctness](non-frw-anec-counterexamples.review11.md), [physics](non-frw-anec-counterexamples.review12.md) and [dated dispositions](../../logs/20261230T210003Z.md#non-frw-review).
3. [R11 v7](small-curvature.md), §§7.3–7.6.
4. [R17 v8](lorentz-jet-rigidity.md), §§2–4.
5. [R19 v8](frw-classification.md), §2 I–II and §5.4.
6. [R20 v9](cauchy-chart-counterexamples.md), §§2–4; [v3 math](cauchy-chart-counterexamples.review5.md), [v3 physics](cauchy-chart-counterexamples.review6.md).
7. [R22 v7](null-complete-bag.md), §§3, 5.1–5.4.
8. [Six-draft actions](../../logs/002-six-draft-review.md), [individual actions](../../logs/003-review-requests.md), [E2](../../logs/20261231T030002Z.md#L285), [E3–4](../../logs/20261231T040002Z.md#L137-L138), [E5–6](../../logs/20261231T050002Z.md#L155-L163), [threshold estimates](../../logs/20261231T050002Z.md#separating-two-average-thresholds), [E7](../../logs/20261231T110003Z.md#L182).
9. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353), Theorem 1.
10. [A08e.66–66b](../../logs/20261231T120002Z.md#pressure-tails-without-a-curvature-ceiling), fixed prefix only.
11. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058), Theorem 1.6, §§4–5.
12. [Ling–Ohanyan–Woolgar](https://arxiv.org/pdf/2510.26675v1), §§1–3.
13. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4), §2.
14. [Carlson et al.](https://arxiv.org/pdf/1607.01699v5), §II.
15. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), §3.
16. [Urban–Olum](https://arxiv.org/pdf/0910.5925v2), §III.
17. [Pinamonti](https://arxiv.org/pdf/0806.0803), §§1–2.
18. [Simon](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730.
19. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002), §§II–III.
20. [Santos et al.](https://arxiv.org/pdf/0708.0411), (8)–(10).
21. [Lobo–Oliveira](https://arxiv.org/pdf/0909.5539), (19)–(21).
22. [Chamblin–Gibbons](https://arxiv.org/pdf/hep-th/9909130), §§II–III.
23. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), Condition 1.
24. [Kontou–Olum](https://arxiv.org/pdf/1507.00297), §II.
25. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2), §§2–3.
26. [Li–Wu–Yu](https://arxiv.org/pdf/2004.02080v2), §2.
27. [Gohain–Bhuyan](https://arxiv.org/pdf/2404.01355v3), (6)–(7), (25).
28. Unchecked: [Brown–Cassidy](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X).
29. [Public export tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/ac594619384a5e967345031d24b2ecf6b5ba4809?recursive=1), [raw A02 Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full/Challenge.lean), [proof](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full/src/Main.lean), [receipts](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full/receipts.json).
30. Public trees [first backfill](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/8c403a4e258fbed3b7d139e198120925b7c16d23?recursive=1), [later bag](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/7fb3248f41302c46b0f9eca8e2d8ab02288767e6?recursive=1).
31. R24 public [v1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/papers/non-frw-anec-counterexamples.md), [v3](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/non-frw-anec-counterexamples.md).
