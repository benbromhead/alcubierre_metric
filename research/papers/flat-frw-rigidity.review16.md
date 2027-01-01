<!-- review: correctness ee15213f6569ebd22bd94722ece6c334e167de8147f81ce643208656ec7ede18 -->
# Complete flat Friedmann charts v9 — independent correctness report

**FlatMathIX · GPT-6.3 Astra · agent review, not human peer review. Verdict: retain the scoped results; hold submission.** I find no counterexample to the partition or strict bracket. The new zero-data qualification is necessary and now correct. The separate forced problem passes analytically, with a zero-input qualification below. Neither result is a new comparator verification. Require independent pinned replay and a **human QFT-on-curved-spacetime specialist before submission**.

**Abstract.** I checked the unreduced law on the whole smooth positive flat chart with full Euclidean sections, one two-ended affine null geodesic, global NEC on the residual and no additional radiation. The $9/11$ test gives $F\ge2/11$; the positive-coupling chart record needs $\beta\ge0$. Analytically, strict positivity alone works for all signs. Without either test, universal staticity occurs exactly for $\alpha=0$ or $\beta+9\alpha\le0$; under residual WEC or DEC replace equality on $\alpha$ by $\alpha\le0$. I reproduce $117819/59273<c_{\rm flat}<2.47975$ over variable pairs, not sharpness. Strict III gives $\inf F=-.76230742$ and shorter-length $D_2=1.14429136\ldots$; unshifted scalar A has $c_*=12$, $\inf F=-5$, both variations above $.1$. **Separately**, the positive-pair pulse from three zero jets has negative residual density after onset, $c_*>3$, and a discontinuous total average at zero drive; the logistic limiting magnitude is $6/(5\sqrt\beta)$ at unit pre-pulse frequency.

**Bindings.** I hashed [D, all 1,101 lines](flat-frw-rigidity.md) as in the marker. The original evidence tree has [v8](https://github.com/benbromhead/alcubierre_metric/blob/433293c83b710065463c944826c033557bd17207/research/papers/flat-frw-rigidity.md) `33e7cb84a8ed`, not D. [14](flat-frw-rigidity.review14.md) `9491ee928d25` and [15](flat-frw-rigidity.review15.md) `758d8eabd29e` agree across trees and assess **v8**. I used the [original objections](flat-frw-rigidity.review.md#L17-L25), [six-draft register](../../logs/002-six-draft-review.md), [request history](../../logs/003-review-requests.md), [v8 closeout and later zero-jet tests](../../logs/20261231T100002Z.md#flat-review) and the subsequent items linked below as leads, not verification. [J](../../logs/20270101T020003Z.md#L1-L59) means **only the first 59 LF-terminated lines**, independently hashed `8c444c85df427f3c1787c08d5be2b6d31d318102e20ce66f54c5080b3208f7ea`. J is outside D. Reference numbers below follow [D §6](flat-frw-rigidity.md#6-comparison-and-primary-sources), adding [25] only for J.

| Notation | Meaning in this report |
|---|---|
| $t,a,H,U,A,B,R$ | cosmic time, scale, $\dot a/a$, $\dot H+2H^2$, temporal and spatial mixed Ricci entries, trace |
| $G,T^Q,S_{\rm cl}$ | total, assigned model, residual $G-T^Q$; a transfer changes both assignments |
| $\rho,p,N,f,F$ | residual density, pressure, their sum, $1-2\alpha U$, $f-2\beta H^2$ |
| $q,\ell,c_*,D_j^{(\gamma)}$ | future conserved null momentum, affine clock at $q=1$, joint cost (4), $\lvert\gamma\rvert^{j/2}\Vert\partial_t^j\dot H\Vert_\infty/\Vert\dot H\Vert_\infty$ |
| $b_9,\Psi,J_H,\Omega$ | $\beta+9\alpha$, primitive (12), numerator (13), $J_H/a^3$ |
| $M,K_c,s_m,Z_K,J_K$ | §4.2 amplitude parameter, capped coefficient ratio, constant exponent, scaled cubic coefficient, scaled junction determinant |
| $h,L,E,x,P,g,w,r$ | profile rate unit, reference $\alpha h^2,\beta h^2$, polynomial squared rate, speed factor, $(1-x)P$, reference $N/(2\dot H),\rho/h^2$ |
| $K,y,b,v,z$ | on A: $\sqrt{\beta/\alpha},\sqrt\beta H,dy/d(t/\sqrt\alpha),b/y,\log a$ |
| $d,\mathscr E,u,h_f,\lambda,C,\epsilon$ | J: $-\rho/3$, half-primitive, square root of outward rate, limiting outward rate, $1/\sqrt\alpha$, growing-mode coefficient, drive amplitude |
| $\ell_P,\kappa,C_r$ | Planck length, full source-action coefficient of $R^2$, transferred absorbed radiation coefficient |

Other indexed quantities have D's meanings at the cited displays. A zero profile gets zero ratios; an absent coefficient provides no ruler. The simultaneous test uses both active lengths, equivalently the longer one.

## 1. D: reduction and rigidity

**Independent metric calculation.** In conformal time $\eta$, write $m=\operatorname{diag}(-1,1,1,1)$ and $g_{ij}^{\rm metric}=a^2m_{ij}$. The connection divided by $aH$ (as a factorization, even at zero) has entries $\delta^i_k\delta^0_j+\delta^i_j\delta^0_k+m_{jk}\delta^i_0$. Use $\partial_\eta(aH)=a^2(\dot H+H^2)$. Contraction gives $A=3(\dot H+H^2), B=\dot H+3H^2, R=A+3B=6U$. The covariant Hessian entries of $R$ divided by $a^2$ are $\ddot R,-H\dot R,-H\dot R,-H\dot R$; the time connection removes the apparent extra $H\dot R$. In cosmic orthonormal components I obtain
$$
 (H^{(1)}_{00}, H^{(1)}_{00}+H^{(1)}_{11})=(-6H\dot R+3R\dot H,\ 2\ddot R-2H\dot R+4R\dot H),\qquad
 (H^{(3)}_{00}, H^{(3)}_{00}+H^{(3)}_{11})=(-3H^4,4H^2\dot H).
$$
Adding the positive multiples to $G$ for the **residual** yields
$$
 \rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H),\qquad N=-2F\dot H-\ddot f+H\dot f.
$$
The derivative of the parenthesis is $-2H(6\dot H^2+3H\ddot H+\dddot H)$, proving conservation also at a zero. The code below checks every component. Schouten is $H^2g^{\rm metric}/2-\dot H\,dt^2$; a second distinct metric coefficient would give rank four as the difference of two rank-one-or-less tensors. Its repeated coefficient is **not** $B$. No choice of state or radiation follows.

**Focusing and overlap.** The time equation conserves signed $a\,dt/ds$; nonvanishing null tangent makes it nonzero. Surjectivity of $\ell=\int_0^t a$ follows from affine completeness, not the reverse of a conformal-time argument. Differentiating $f$ twice gives $(\ddot f-H\dot f)/a^2$. Differentiating the cubic in (8) cancels $4\beta H^2\dot H$; the remaining derivative is $-N+3H\dot f$. The quotient then gives exactly the negative mixed coefficient in (9). At $9/11$ I get $f\ge8/11$, absolute cubic weight at most one, and coercivity $1/20$. For $\beta\ge0,F>0$ I get $11/36$ from (10). Reciprocal escape forward for negative corrected expansion, backward for positive, forces zero. From $\dot H\le d_0(b_0^2-H^2)$ an excursion outside either barrier blows up in finite oriented time by integrating the reciprocal quadratic. Applied separately to $B$ and $R$, this gives (11) and $F\ge1-c_*$, before imposing NEC. The $.1,.05$ exponential distinguishes the metric tests, not the static conclusions.

For $\beta\ge0,F\ge0$ the integrated inequality for nonnegative $f$ contracts its local supremum at a zero in either direction. If positive, the completed square leaves at least $11/9$ on the pure expansion term even at equality. Identical vanishing is impossible except at zero beta; separating the remaining Riccati equation excludes poles and missing ends and leaves the half power. For positive alpha, on a rising interval orient the time derivative of $U$ nonnegative. The two monotone quantities $\dot U/a,a^4\dot H$ then propagate the rise, first forcing expansion and then $\dot a^3\gtrsim a^4$ by the product estimate in D §4. In the weak negative-beta case equality throughout would require constant $U$ **and** constant $H^2$ on a rise. The other negative signs need the end proof, not the chart record.

**Trying to evade the end proof.** I find no missing boundedness premise in §4.1.

* For zero alpha a small symmetric clip of $H$ is locally absolutely continuous with derivative nonpositive almost everywhere, including the level sets. Either nonzero sign loses an affine end. For bounded $H$ at negative alpha, adjacent translated unit bump averages sandwich monotone $\Psi$, giving square-integrable $\dot H$. Vanishing unit oscillation puts each connected end cluster set in a finite polynomial level set even at zero beta. The affine signs and $\beta H^2\le3/2$ then order the end limits of $\Psi$ opposite to monotonicity.
* Under $b_9\le0$ one may orient a nonzero (13) toward $J_H\le-\varepsilon a^3$. For positive alpha, $\dot B>0$ on $H\ge0$ precludes nonnegative maxima. Eventual nonnegativity gives $(a^3)^{(3)}\gtrsim(a^3)^2$ with summable doubling times, so eventually $z_a=-H>0$, with liminf zero. Either arbitrarily low minima exist or after a low record the function cannot rise again. In the latter case integrability of $-\dot z_a$ gives upward hits of negative derivative levels near zero. Only **limsup** control of density there is available, but monotonicity suffices for $\rho\le0$. The increasing $\dot z_a-3z_a^2/2$ stays negative by a pole comparison. Its bounded increase controls $\int z_a$; its floor excludes large $z_a$ by the same pole test. Hence $\dot z_a$ bounded, $H\to0$ and $a$ bounded below, contradicting the translated means of $J_H$.
* At negative alpha with finite future primitive, derivative terms in the bump mean are $o(1+|H|)$ by transferring derivatives after subtracting initial constants. They cannot hide even the linear case of $P_H$. Boundedness and convergence follow. Bounded means of $J_H$ and comparable unit scales bound $a$ above; completeness forces the rate limit zero. The derivative and means of $\dot H+3H^2/2$ bound $\dot H$. Integration by parts on $\ddot H/(2-4\beta H^2/3)$ costs bounded endpoints and $O(\int\dot H^2)$, giving the missing lower scale bound.
* In the divergent case I get $J_H+\Psi=6A_-HU$ and $(\mathcal E_e)_{s_e}=\delta_e u_en_e-4p_e\mathcal E_e/3$. Positivity of $R_e$ bounds the **positive** part of $u_e$; dissipation bounds energy above. The one-sided square estimate controls polynomial growth. For $12A_-u_e^3>1$, at the negative speed ceiling $v_e=1/(6A_-u_e)-2u_e^2$ twice the energy is at least $(u_e^2+1/(6A_-u_e))^2\ge v_e^2/4$; larger negative speeds help. Below that cutoff the direct quartic bound suffices on the positive side. Thus integrating the positive part of energy gives $\int_+v_e^4=O(1+I_e)$. Summing the logarithmic derivative over positive components is legitimate even with infinitely many: on compact intervals the derivative is absolutely integrable, internal endpoint logs vanish and only an upper estimate for the final log is needed.
* If unit costs tend to zero, the one-sided square estimate makes $u_e$ uniformly small on the latter halves. Bounded $R_e,v_e$ imply small integrated $n_e$ and bounded total variation of $v_e$ there. Integration by parts on $v_e(u_e)_{s_e}$ forces $\int v_e^2\to0$, then $\int p_e\to0$. The second equation contradicts distributional convergence of its derivative to zero because $-\delta_e$ survives. This includes $b_9=0$. Where $I_e\ge\epsilon_e s_e$ the affine density decays exponentially up to polynomial factors. Else positive expansion costs at most $O(\epsilon_e+\sqrt{\epsilon_e})s_e+o(s_e)$ against a fixed linear loss. One small cutoff works even if these cases alternate.

Outside the wedge, choosing reciprocal power near three on the indicated side makes both endpoint coefficients in (15) favorable, then one increases the limiting rate. At negative alpha and positive beta, nonnegative density alone forbids $\beta H^2>1$: orient toward growth of $|H|$, weaken drag to plus, and the barrier $\partial_t|H|=k_a|H|^2$ with $k_a(3+2k_a)<d_a$ must be reached and cannot be crossed back. The bounded test applies with NEC. For positive alpha, the strict DEC powers at negative ratios above $-9$, half power at zero and A for all positive pairs give the strengthened converse. No nonzero matter requirement was imposed.

## 2. D: strictness, loads, scales and domains

**Lower bracket.** In (14) the numerator derivative adds **plus** $4(1-r_m)\beta H^2\dot H$ for cubic fraction $r_m$. With $v_m=s_m(2-r_m M\xi)$ I get $\Delta=2v_m-1-v_m^2/4-3s_m M(1-r_m)\zeta$. For $K_c=1$ one has an inequality, not the uncapped coefficient identity; $\zeta+\xi\le1,\xi\le1$ supply the other edge. The two bounding lines meet at $(2K_c-1,2-2K_c)$. On each piece concavity reduces the check to endpoints. My three minimum junction controls for $K_c^2\Delta$ exceed $.00472850,.000030459,.00225702$. The left determinant times $D_K$ is $3s_m10^{-6}$; at the right $67/125>4-2\sqrt3$. Negative $\zeta$ helps. Through $K_c=2/3$ on the lower branch $v_m>.57$. Uniformly bounded entries, a determinant floor, and two-sided bounds for $f$ transfer coercivity to the square of the corrected expansion. The exponent is **constant along each solution**. Compactness on finitely many closed branches gives one common increase, not merely exclusion of an attained infimum.

**Additional analytical check, not in D:** the same table construction at $M=2.61821$ works (second set of rows below). The middle junction floor still exceeds $.00001365$, the small branch has $v_m\ge.572685$, and the left identity is unchanged. Thus the same continuity argument even gives $c_{\rm flat}>2356389/1185463$. This is a modest check of strictness, not an optimum. At the two test jets for $189/95$, the combined discriminant $400-4\cdot59\cdot7<0$ does obstruct the constant-parameter form. Perturbing inside leaves room to choose $\ddot H$ and solve locally for $\dddot H$; that does not construct a global counterexample.

**Upper bracket.** The code uses $x=(H/h)^2$, evaluates the null polynomial directly and checks $r_x=-3w$ independently. For I include the $.999$ in the reference; III is a **different pair**, not rescaling. Slope signs put the time maximum at zero and spatial one at the end. The original and III have a scalar probe strictly above both; I and II have uniform scalar upper bounds below the time peak, including II's narrow margin $>1.566\cdot10^{-8}$. Hence equality, not strict inequality, in the Planck conversion for III. The III scalar probe and upper controls imply $2.47974946<c_*<2.47974949$ and $w>3.86\cdot10^{-8}$. The negative second ratio reaches its largest absolute value at the center; the first lower probe is not an extremum. The original upper tangent, II slack at its smallest scale and III each justify their **own** strict upper comparisons; the last displayed II scale is not itself below its own cost.

**Zero data and fixed ratios.** The regular equation is
$$
 \dddot H=-3H\ddot H+(1/\alpha-2\beta H^2/\alpha-6\dot H)\dot H+N/(2\alpha).
$$
For $N=0$, $\rho$ is constant and $\rho|_{H=0}=3\alpha\dot H^2$. Positive load cannot have three zero jets. With three zeros and zero forcing, polynomial uniqueness gives the static solution; **zero density by itself is not that IVP**. Even $H=\dot H=0$ with arbitrary nonzero $\ddot H$ gives a nonstatic local zero-density solution when $N=0$. A has all three limits only at infinite past time. With mere NEC the local cubic gives $N(0)=12\alpha h^4$. The [bounded $3h\tanh^3(ht)$ test](../../logs/20261231T100002Z.md#zero-initial-jets-do-not-specify-the-residual) also has three zeros: $N/[18h^2(1-X_p)]$ has coefficients $(1,-10,46,-45,9)$, positive by quarter subdivision, and conservation makes density strictly negative off center. Its cost is 54, $\inf F=-26$, first probe $\ge3/(2\sqrt2)$, second ratio 4. This is not WEC. Conversely for positive alpha, freezing the coefficients locally at a triple zero along a WEC solution gives a velocity propagator with positive derivative near the diagonal; the two orientation signs cancel backwards. Then $H$ points outward, $\rho\le0$, hence $\rho=N=0$ locally by WEC, conservation and continuity. Propagate by uniqueness. For DEC either sign, $|\dot\rho|\le6|H|\rho$ suffices.

On A, the density constraint on $u_A=\sqrt y$ yields D's damped oscillator. A strictly negative energy sublevel after departure is compact on the positive arm, excludes zero, and the only invariant zero-loss subset is the unit equilibrium. Conservation now forces zero pressure. Squaring the growing saddle mode gives the $\sqrt\alpha$ timescale. On return to any height the absolute speed is strictly smaller; below one a first stop would have positive acceleration and above one a return to the first peak would require regaining energy. I get
$$
 b^2=y^2-y^4/3-(6y/K)\int_0^y b(r_0)\,dr_0.
$$
The damping for the squared-speed comparison divided by height tends to $3/K$, not a singular obstruction. Substitution gives the lower parabola in D and the upper $y(1-y)$ for $K\le3/2$. This proves the unattained extrema there; above the seam, nonzero angular speed near the focus forces crossings of the signed limiting products. At a zero of $T_\circ$ the speed derivative is negative and its height partial at fixed speed is negative, so every zero crosses downward, giving a unique minimum before the peak.

In the competing-profile lower bound, failure implies $0<M_+<K^2/12$. Take the **last** small level before first doubling. On the positive rise back to zero speed or infinite past with finite integrated speed there are earlier smaller speeds; the mean value theorem supplies starts of nonnegative acceleration. At a transverse zero reverse if needed and start just after crossing. Strict increase of $a^3\partial_Ap_A$ persists through height $1/2$. Monotone density then cancels the singular initial square in the integrated lower estimate for $p_A^2/y$; the resulting lower bound stays positive uniformly on $[1/2,\sqrt{3/2}]$ for small starts. Sending starts to zero at **fixed** ratio gives $M_+^2+9M_+\ge3K^2/4$. On the [loaded comparison](../../logs/20261230T150002Z.md#comparing-first-visits), the squared-speed difference has derivative minus the initial square divided by height at a zero; the integrating-factor correction grows logarithmically as the speed tends to zero. Do not infer a uniform exponential optimizer from this or the two-term correction $9(1-\sqrt2)$.

**Regime checks.** At unit ratio the upper cubic defect is $y^4(1-y)(7-5y)/4$; integrating the cubic to $1/6$ gives $b^2>493/31104$ and $db/d(t/\sqrt\alpha)>673/10368$. Its maximum bound $1/(3\sqrt3)$ and the forward Taylor lower parabola give $.33728,.16448$ as strict lower tests. With $d_\circ=\max(3/2,K)$ the quarter probe retains the drag term; the ceilings $m_\circ\le1/3,Km_\circ\le\sqrt3/2$ meet at $3\sqrt3/2$, giving $D_1^{(\alpha)}\ge\sqrt3/8-1/16$. At the speed maximum $-\partial_\circ^2g_\circ/m_\circ=v^2+y^2\ge2Km_\circ\ge1/2$ for $K\ge3/2$; below, $h_\circ=1/3$ gives $-3\partial_\circ^2g_\circ\ge1/8$ and $3m_\circ\le1$. On the monotone regime the comparison with $1/h_\circ$ above one gives the two alternate upper bounds $6K,24K^2$ on $\sqrt\beta$ alone. At large ratio the $3y^3/K$ first-loss estimate gives the $>.2845$ probe through $K\ge10$; all-visit acceleration bounds and the first turn give limiting first ratio 2. Maximizing $(1-2X)^2X(1-X/3)$ at $X=(5+\sqrt{19})/4$ gives second limit $3.04885\ldots$. These are alpha-length limits, not the larger-length values. No grid offset is used.

| Witness | $c_*;\inf F$ | Alpha-length $D_1,D_2$ or stated rule |
|---|---|---|
| Static; exponential at $(.05,.05)$ or $(.1,.05)$ | $0;1$ or $.6;.7$ or $1.2;.5$ | zero profile |
| Half exception; power minimizers | $3;0$ or $8/3;-8(1+\delta_b)/9$ | $(4/(3\sqrt3),2)$ or $(4/(3\sqrt6),1)$ |
| Same limiting-rate pair; unit radiation power | $4.8;-2.4$ or $6;-3$ | all powers: $(4\sqrt{\lvert\gamma\rvert h^2}/(3\sqrt3),2\lvert\gamma\rvert h^2)$ on each active length |
| Original; I; II, at reference scales | $(2.4929,2.493);-.753125$, $2.489523609375;-.751371875$, $2.4842169;-.77436$ | squared first $>.341,.3406,.3254$ respectively; second $\ge1.2138885,1.2126746115,1.1600115048$ |
| III; .30 interpolation | as above; $5.3946;1-4L-1.998$ for .30 | III squared first in $(.3195775,.352722)$, second $1.14429136\ldots$; .30 squared first $>.2277$, second $>.746$ |
| A, $K\le3/2$; logistic | $12/K^2;-1-4/K^2$; $16/3;-25/9$ | logistic $(2/(3\sqrt3),1/2)$; on beta $(1/\sqrt3,9/8)$ |
| A, $K>3/2$ | $>\max(3,12/K^2);<-1-4/K^2$ | lower tests above, beta factors $K,K^2$ |

Scale the polynomial $c_*,1-\inf F$, **squared first** and unsquared second ratios by the common coefficient factor. For the longer length the last two entries multiply by $E/L$, giving III $D_1>.8597,D_2>2.6466$. For other powers take endpoints $(\dot H,H^2)/h^2=(\nu,0),(0,\nu^2)$ in each signed product and multiplier. The central sign costs $12\nu^2/(6\nu-2)\ge8/3$ above $1/3$, fails at $1/3$, and forces time cost $>9/2$ below. Equality fixes $\nu=2/3,L=1/2$ but permits $0\le\delta_b\le5/24$. The signed sech field must reverse; the constant case need not fix its mass. At the shared limiting-rate products $.4,.9$ only the second profile adds $.9h_\infty^2/a^4$ to the common $.3h_\infty^2$. The .30 interpolation is affine in $L$, not in the ratio; $6.17$ is not an existence boundary.

**Assignments.** Global bits in NEC/WEC/DEC/SEC order: 0 fails somewhere, ? undetermined. Along with $N$ test respectively $\rho,2\rho-N,3N-2\rho$ for the last three. On a rise $G$ fails NEC and so does the model if residual NEC holds. For the strict negative-alpha powers density has negative **maximum**. For the specified positive-alpha powers the DEC gap is decreasing or concave with positive central value, so the limiting density decides; the central SEC expression is negative for $5/2<d_b<3$.

| Case | $G$ | residual | model |
|---|---|---|---|
| Constant |1111|1111|1111|
| Both positive exponentials and extensions |1110|1110|1110|
| Zero-pair exponential / unit power |1110 / 0000|1110 / 0000|1111|
| Half exception, minimizing powers, WEC powers, same-rate pair, positive constant loads |0000|1110|0000|
| Strict powers, positive alpha, $\beta h_\infty^2\le1$ / above |0000|1110 / 1000|0000|
| Strict negative-alpha powers; bounded triple-zero example; J nonzero |0000|1001|0000|
| A; unit radiation power through complete transfer |0000|1111|0000|
| Polynomial rows with specified transfers; changed small half power |0000|1110|0000|
| Small half power before transfer |0000|0000|parameter test below|
| Compact [21], both splits |0000|0000|0000|
| Five round witnesses; small pulse cuts / their natural extensions |0000|1110 / 0000|0000|
| Residual NEC alone |????|1???|????|

Original small-half model NEC iff $L\le0,2L+E\le0$ by the affine quotient. Given NEC, WEC and DEC iff $E\ge0$, SEC iff $E\le0$ by endpoint and gap tests. Radiation alone is 1111 if nonnegative, 0000 otherwise; unspecified quantum state ????. Positive transfer subtracts $4C_r/(3a^4)$ from $N$ and $C_r/(3a^4)$ from $\rho-N/2$. A zero or the original tail $2P(1)>4$ precludes it. For I–III use the **scaled** $w_\lambda$ and $J_r=a^4(1-x)$, with $J_r>.8,.8,.6$ respectively. D's sufficient $C_r/h^2$ ceilings are $.00015$ for I; $.00008,.00003,.000002,.0000002$ for II in descending scales; $7.5\cdot10^{-8}$ for III. Not interchangeable or sharp. Strict normalized slack, not a positive endpoint null sum, makes the all-angle field derivative invertible. Endpoint mass $h^2P(1)(3-P(1))$ gives no interior bound. The pressure slopes exclude a single causal differentiable barotrope, not a canonical field. At contact differentiating a sum of velocity squares gives the separate necessary third-derivative condition in D. I did not re-isolate the companion contact optima.

At fixed negative transfer with $h^2\le|C_r|$ and maximum absolute hatted coefficient at most $.001$, I get $c_*\le.003$, $\inf F\ge.9985$, largest-length tests $<.02435,\le.002$ if active. This passes simultaneous smallness **by changing the law**. At zero coefficients $C_r=-3h^2/4$ gives vacuum residual on the half power; no fixed negative amount cures the unit power's tail. For [21], $\alpha=0,\beta=2\alpha_W/M_W^2>0$, cost $6\beta h_\infty^2$, infimum $1-2\beta h_\infty^2$, rates $8h_\infty\sqrt\beta/(3\sqrt3),8\beta h_\infty^2$. Residual fails at the waist. The positive direct term worsens this; $1-\vartheta^3\le6e^{-z_W}$ and $L_Wh_\infty>8$ give $d_W/(12\alpha_Wh_\infty^4)<45/128$, too little to restore model NEC at squared tangent $1/2$.

**Domains.** Full Euclidean slices give a conformal slab with Cauchy slices by finite spatial travel on compact time intervals. Straight null displacements saturate the conformal duration; an absolutely continuous timelike competitor has strictly smaller displacement. The exponential has past affine length $1/h$ from zero despite global hyperbolicity. The hyperboloid extends the patch, preserves the tensors and tests, has linear ambient geodesic equation and duration $\pi$ below the cut for every finite chord, but no global flat slicing. For the floor-bounded complete examples spatial momentum and norm bound every coordinate velocity, then position on a finite affine interval. Smooth continuation holds for all causal types. A short geodesic in a convex normal neighborhood to a boundary point excludes a proper connected smooth same-dimensional extension. This is not a low-regularity theorem. The torus in [21] has duration one fourth of its period, so translated lifts cannot shorten finite chords.

The full round examples drop flatness; the hemisphere permits finite escape, the full sphere retains the homogeneous signs and has a scale floor and conserved spatial momentum norm. Finite arcs are shorter than the antipodal cut, independently of the completeness and smooth inextendibility test. [FRW v8 lines 605–606](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md#L605-L606) report $\inf F$ in $[.01,.09),[.0065,.04)$ for ratios 7–10, 10–28, amplitudes $>2,>1.8$ and alpha-length pairs on $Y_c$ above $(.30,.37),(.24,.15)$. I checked this comparison, not the full round search. Retain the whole-axis, duration, negative-alpha and sign guards on the $17/6,51/2,3/4$ and shifted floor results. The pulse lenses drop homogeneity and are proper open **images**, not proper maps; the complete sheet does not prevent finite escape elsewhere. In the natural ambient continuations the conformal lower bound gives complete achronal straight null lines. Null completeness rules out a smooth boundary by chains of short null segments (independent null directions give open reachability classes). The first transverse cubic decreases from $-1$ on $[1,2]$; a small tilt preserves failure. At the mirror cosine zero the transverse excess has leading coefficient $-12\sigma_{\rm mir}^2$. Wave and transverse ratios of magnitude approaching one are not FRW ratios. These extension failures are not universal completion theorems.

## 3. J alone: A08a.42–.42d

**Pass analytically for the specified drive. Minor precision J.1:** explicitly carry “nonzero input” through the integral comparison and global bits in .42b. The identically zero input allowed in .42 is static, has three zero integrals, all three codes 1111, $c_*=0,F=1$. Also “flat until” means Minkowski, not merely spatially flat. There is no objection to .42c–d, which require a nonzero pulse.

**.42.** Prescribe $N$, not density. The regular equation in §2 has smooth coefficients and is locally Lipschitz in the jets on bounded time intervals. At a support infimum on the outward half-axis, the propagator for $\dot H$ with initial displacement zero, velocity one has positive time derivative on a small square, by continuity in both variables. Every interval just after onset contains positive input on a set of positive measure, even for accumulating disjoint pulses. Thus $\dot H,H>0$ initially, and $d'=HN$ gives $d>0$. It cannot fall while $H>0$. At a first return $d=-\alpha\dot H^2\le0$, impossible. The reverse solution uses $-H(-t)$; forcing need not be even. An unactivated end is static. There is no claim that $\dot H$ stays positive.

**.42a.** Independently, eliminating $\ddot H$ in half of (12) gives
$$
 2H\mathscr E=\alpha\dot H^2-H^2+\beta H^4/3+d,\qquad
 \dot{\mathscr E}=N/2-3\alpha\dot H^2.
$$
Use the undivided formula at onset. Since $\mathscr E(0)=0$, discard nonnegative terms for the upper cubic bound. The positive $d$ after any fixed active time then supplies a lower rate bound; the cubic potential is bounded below. Thus $\dot H,\ddot H$ are bounded, $\dot H\in L^2$ and $d$ increases to a finite positive value. These bounds exclude finite escape also for $a$, since $\log a$ has bounded derivative. For translations, $u=\sqrt H$ is bounded in $C^2$ on the tail. The equation $4\alpha(u''+3u^2u')=u-\beta u^5+d/u^3$ gives convergence of second derivatives along every $C^1$-convergent subsequence. Every such limit is constant by the vanishing local derivative budget. The unique positive square is $h_f^2=(1+\sqrt{1+4\beta d_\infty})/(2\beta)$. This proves full convergence and the displayed energy budget without assuming $N\to0$. For spikes of unbounded height and summable area, $\dddot H$ really is unbounded by the regular equation; $D_1$ is finite for nonzero drive but there is no universal $D_2$ upper bound.

**.42b.** The scale never falls below one. The floor and conformal arguments in §2 apply. Bounded derivatives times exponential inverse scale on active ends give absolute convergence. Integrating $(H/a)'$ gives $I=-2\int H^2dt/a<0$ for nonzero drive. The positive residual integral then makes the model's more negative. A rise and $\rho<0$ after onset give the table. On an active end $\inf F\le1-(4\alpha+2\beta)h_f^2<-1-4\alpha/\beta$ and $c_*\ge\max(12\alpha,3\beta)h_f^2>3$; a tail limit need not be the minimum. For the rational input, the inverse clock $t=T\sinh(\phi/(\nu T))$ is analytic on the entire real field line. Analytic ODE data imply local analyticity at each finite time; bounded density and positive bounded $N$ give a bounded strictly negative potential. No division by zero is used in obtaining the field equation. An unforced smooth canonical scalar at rest throughout an interval has zero potential gradient there; local uniqueness precludes a delayed exit. No quantum realization follows.

**.42c–d.** Linearizing gives $\dddot H-\lambda^2\dot H=\epsilon\lambda^2 n/2$; integrating the retarded velocity kernel once gives $\epsilon(\cosh(\lambda t)-1)/2$ for the rate kernel, fixing the factor $1/4$ in $C$. In the bootstrap the quadratic error costs $O(\epsilon^2e^{\lambda t}\int_0^t e^{\lambda r_0}dr_0)$, so the zero eigenvalue costs no extra logarithm. The bound applies for all shifted times sufficiently negative, not across the nonlinear transition. After the pulse $d=O(\epsilon^2)$ by conservation on its fixed support. On any compact shifted past interval the unforced jets are equicontinuous; a diagonal limit is positive sufficiently far back and has zero density. Its square root and derivative tend to the saddle with leading coefficient $\sqrt C$ and exponent $\lambda/2$. This fixes the unstable orbit **and its translation**. Ordinary continuous dependence extends to arbitrary compact shifted times. The integrated past exponential bound fixes the scale normalization. For $2H^2/a$ the early tail is $O(e^{-2\lambda L_0})$ and the late one at most $2\sup H/a(s_\epsilon+L_0)$ uniformly in the rate bound. First pass to the limit at fixed $L_0$, then let it grow. Thus the average is discontinuous at zero even for pulses tending to zero in every fixed derivative norm with common compact support. The derivative budget tends to $1/(9\alpha\sqrt\beta)$. No interchange of the moving transition with an infinite integral by local convergence alone is justified.

For $\alpha=1,\beta=9/4$ I get $I_A=-.8$, derivative budget $2/27$, and $H_A(0)=C/(1+1.5C)$ in the translated clock. The second attachment probes these values directly. [22] supplies the logistic geometry, not a finite-time launch. [25, anomaly-driven bounce v1](https://arxiv.org/pdf/2502.02281v1#page=7), pp. 7–8 (15)–(18), pp. 11–12 §5 Fig. 1 uses a trace equation with a radiation trace proportional to $e^{-4\sigma}$ in the general case; the vacuum run starts at nonzero $\dot\sigma$. Neither is the prescribed-null-sum experiment. No priority finding.

## 4. Primary text and physical comparison

I inspected these passages of [D's numbered editions](flat-frw-rigidity.md#6-comparison-and-primary-sources) at equation/theorem level (PDF pages unless printed numbers specified). They are comparisons, not premises silently imported into §§1–3.

* **[1] pp. 9–11 (3.2),(3.4),(3.6–9); [2] pp. 7–9,11 (2.6–11),(2.18),(2.27–28); [12] pp. 9,14–16 (2.13),(4.1–6).** Keep the separate state term, Majorana versus Dirac counts, and zeta/point-splitting versus dimensional vector choices. Pole regularity in [2] and closed continuation are not flat affine completeness. [12] reverses the third tensor and compensates its sign; it rejects a divergent de Sitter branch, not a selection made here. For $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, multiply physical stress by $8\pi G_N$. Tracing (1) gives $\alpha\Box R-\beta E_4/2$. With real conformal scalars, Majoranas and vectors, respectively,
$$
 (\alpha,\beta)=\frac{G_N}{360\pi}(n_s+3n_M+\chi_{\rm vec}n_v,\ n_s+11n_M/2+62n_v)+(-96\pi G_N\kappa,0),\qquad \chi_{\rm vec}=-18\ \text{or}\ +12.
$$
  The **full** Lorentzian source action $+\kappa\int\sqrt{-g}R^2$ varies inversely to $-\kappa H^{(1)}$ per volume, so its stress is $+2\kappa H^{(1)}$ before absorption. Halve the shift for a half coefficient. Both coefficients have units of length squared. A nonempty list gives positive beta; negative unshifted alpha needs the first convention and $\beta/|\alpha|\ge31/9$.
* Put $n_E=n_s+11n_M/2+62n_v$. Then $h^2\ell_P^2=360\pi\widehat\beta/n_E$. Scalar-only equal exponential, vacuum power minimum and unit radiation power need shifts $h^2\Delta\alpha=0,-5/8,-1/2$ and peak curvatures $216,2160,4320$ times $\pi/n_s$. One vector plus 82 or 28 scalars gives the logistic ratio. On equal-coefficient A, $\sup R\ell_P^2=4320\pi/n_s$, below one from 13572 copies; 4071505 suffice for both **Planck** derivative tests under additive replication, not a state theorem. III needs scalar shift $-.26823037$ at $h^2\ell_P^2=170.113734\pi/n_s$. Alternatively $n_v=26823037$ with $n_s=2117276906,699662456$ gives $h^2\ell_P^2=(4.5,7.2)10^{-8}\pi$ and $\sup R\ell_P^2<2.75\cdot10^{-6}$. Yet the III field probe below is less than $-3.228,-5.166$ in Planck units. The potential and field scale by $1/(8\pi G_N)$ and $1/\sqrt{8\pi G_N}$, so the mass squared simply takes the rate conversion. Multiplicity does not improve coefficient-length tests.
* **[3] pp. 14–15 (25–27); [4] pp. 2–4,16,20 (1.1), Def. 1.3, Thm 1.6(i) and following paragraph, (4.7) and proof before (5.4); [24] pp. 2,7,9–12 (1.1),(2.8), Thm 3.1(i), Lemma 3.4, (3.4),(3.8–11).** Horizon log focusing is not this cubic estimate. At zero beta the weight $-\log f$ gives synthetic dimension five, excess one; the two gradient squares cancel. The conformal step of [4] invokes weighted completeness despite the printed finite-dimension hypothesis. Do not infer two infinite $\int f\,d\ell$ ends from positivity as a weight condition. [24] uses ordinary completeness for finite positive excess; substitute its $\theta_f$ as directed before (3.8) despite residual $x_f$ notation, and reverse the derivative sign in the backwards clock. Every time is sampled by the null line. Directly D gives $Z'\le-Z^2/3$ here.
* **[5] pp. 4–5 (2.4–6), Thm 1 (3.4–5); [6] p. 11 §VI Thm 1; [7] pp. 2–3 (6–8),(15a); [11] pp. 2–3 Condition 1.** A joint lower limit or existing total integral, directional plus transverse convergence for Bianchi I, separate matter and Hessian signs in the opposite-scalar Jordan convention, and sub-Planckian self-consistent achronal ANEC are different questions. None follows merely by naming the residual matter.
* **[8] 1990 printed p. 3730 §§V–VI; 1992 pp. 1954,1957–58 (3–9),(30–39); [9] v1 p. 7 (2.3–6), pp. 13–16 (3.6,8,12–14).** Perturbative truncation has a matter caveat. The flat homogeneous (9) alone gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. On the static unit cylinder the three time entries are $-18,-6,3$; the second gives $-2$ after division, not $-6$. With a single Ricci–Riemann contraction, trace leaves an extra Ricci square; Weyl-flat decomposition gives the divergence defect $d(R^2/12)$. The mixed lapse power in (39) is three instead of four from proper-time acceleration squared times the measure, a difference proportional to $\dot n_{\rm lap}(n_{\rm lap}-1)$, invisible at first variation about unit lapse. Keep (38)'s cosh, not (31)'s cosine. In [9] the third tensor is reversed, division excludes turns, and the sign of the correction from (3.12) through (3.13) would not flip as in (3.14). No claim about its journal edition.
* **[10] scan pp. 438–441 (1–2), scales and (7); [13] lower notice p. 2695** (rendered SHA-256 prefix `2d27ae1a6216`); **[14] accepted pp. 3,7–8 (1–2),(21–23)**. Opposite signature in [10] gives the local coefficient with $\alpha=-1/M_S^2,\beta=1/H_S^2$ using $R-2A=6H^2$, not equivalence of nonlocal perturbations. [13] indeed prints a strict source ratio $>3$ and changes the lower limit in (3.3); no conversion or original probability argument verified. [14] removes type D; its four-dimensional bracket is $2H^{(3)}$. **Open:** Fischetti–Hartle–Hu, Anderson I/II and Parker–Simon journal PDFs returned 401; Starobinsky 1980 full text denied (403). Do not use abstracts to resolve those gaps.
* **[15] pp. 3,6–8 Defs. 1.1–2, Lemmas 2.1–4; [16] pp. 5–6,8–9,24–25 (6–7), Thm 2.1, (55),(57),(59),(62); [19] p. 7 Def. 2 (5); [17] pp. 14–15,18–19,22 (65),(69a),(88), Prop. 3.1 (92–95),(119).** Field/test weights one/three transport the conformal kernel on a causally convex slab, not stress without anomaly. With full squared separation $s_g$, the printed real-part subtraction in [16] gives $-1/(2\pi^2s_g)$ rather than $+1/(4\pi^2s_g)$, not a finite difference. [19] and [17] use half distance squared. [17] has $I=-H^{(1)}$ and a **closed** reference mode and state constant.
* **[20] pp. 3–4,8–9,11–12,17–18 (3),(6–9),(60–64),(68),(70–71),(101),(107a),(109–111),(136),(144).** Use $-iG^{\rm F}$, the expanded operator and **plus** $2g_{ab}v_1$ within the bracket before eliminating Taylor coefficients. The inverse-variation labels in (6),(136a) require care against (9),(136b). The conformal trace is $(\Box R-E_4/2)/(2880\pi^2)$ before absorption. Trace and conservation leave a radiation constant. With the same coincidence prescription and two-point germ on an auxiliary slab cut off to a flat past, flat vacuum normalization kills it. Both occupation signs contribute to a nonnegative state increment, not a negative transfer.
* **[18] pp. 10–12 Case B (11–12),(18–24); [21] pp. 2–3,5–6 (5),(8–11),(A1),(A3), supplement pp. 2–4 (S1),(S5–6),(S9–14).** The first uses compact flat slices, exponent four and radius $2/h$; the second has antiperiodic modes, positive direct radiation, $+6\alpha_WH^4,-8\alpha_WH^2\dot H$ in physical density and null sum and negative vector enthalpy. The period and signs are checked above, not entropy or response.
* **[22] v1 pp. 3–4 (2–9).** Only (7) gives $\beta=K_3,\alpha=-6K_1$, $K_1=-2K_3/27$. The first Ricci product in (4) is doubled, (6) has $2\dot a/(2a^2)$ and $-3\dot a^2/a^2$, not the expanded (7). Differentiating (8) retains the additive constant in both derivative numerators omitted in (9). Time shift and spatial normalization give $a=(1-y)^{-2/3}$; integrating $-2(1-y)^{2/3}/\sqrt\beta$ in height gives $-6/(5\sqrt\beta)$. Future frequency $q/a$ fixes $q=1$ at the past limit; unit frequency at $t_0$ multiplies the result by $a(t_0)$, since the tangent enters twice and the measure inversely. Divide by $8\pi G_N$ to go from inverse length to inverse length cubed.
* **[23] v2 pp. 3–7 (1),(3),(6),(10–14), pp. 8–10 (18–23), Thm 1(i)–(iii) and proof.** Unit field strength gives coupling $8\pi G_N$, same signature and opposite wave operator. At zero mass and conformal coupling the rescaled potential and $k_2$ vanish. Zero auxiliary moments, propagated homogeneously, are not zero stress. The conformal component after (10) gives $J_{00}/a^2=6(2H\dot U-U\dot H)$. Multiplying (21) by $-2/(k_4a^2)$ yields the zero-density equation with $\alpha=k_1/k_4,\beta=k_3/(2k_4)$, $k_1=12(3c_3+c_4)+1/(480\pi^2)$, $k_3=1/(240\pi^2),k_4=6/(8\pi G_N)$. Thus $\kappa=-(3c_3+c_4)/6$. Trace preserves $a^4\rho$; impose the initial constraint. With positive scale, three derivatives and $k_1\ne0$, the interval theorem supplies the corresponding Hadamard state, not the global orbit. Use two finite earlier switch times and vacuum **before** the switch; p. 10's $t_f$ notation is suspect. Not an arbitrary-pair state theorem.

## 5. Public evidence and chronology

**Static audit, not replay.** I fetched the [public export](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) anonymously. All 40 files equaled the original evidence exports: `Challenge.lean`, `src/Main.lean`, `src/Statements.lean`, `comparator.json`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `receipts.json` per project. Each seven-input map matched and every accepted entry bound both hashes, exit zero, run-file configuration, with a matched build sidecar reported. The named Challenge and Main statements through the proof delimiter matched modulo whitespace and line comments. A Challenge hole is not a proof. Prefixes are SHA-256, P paranoid.

| `anec-` suffix | Challenge → Main → receipts | Accepted records and scope |
|---|---|---|
| effective-coupling | `1407629e2791 / c8a4109196d2 / 9d1376f55344` | 57,58P,60P; equivalence 2 unconditional on beta; 3–4 `MC` and rigidity with nonnegative beta |
| small-curvature | `3d5bbc73cff9 / f66adb512774 / f1e06cf6d01d` | 79,91P; equivalence 1 unrestricted, 2–3 rigidity and `MC` through $9/11$ |
| frw-rigidity-kernels | `7073ea57295c / 163415add80a / 142dff53681d` | 150,152P; scalar I on rises, II global signs for monotonicity and constant case, not ends |
| wgh-mirror | `080fc447c952 / b0a682bc5780 / c021c805e6ab` | 374,376P; negated `MC` with `A_small` and `A_gh` in strict wedge; no DEC or every-ray completeness |
| small-u-line | `465d6d68836d / 01d7a81261c9 / fdc6c35963b3` | 345,346P; scalar coercivity, comparison and both divergent inverse-square weights |

The chart definitions (effective Challenge 19–64,103–134,158–245,277–296; small 230ff,291–305) have the curvature signs, nonvanishing affine tangent on the line, absolutely continuous timelike competitors, smooth Lorentzian metric with negative inverse time component, conformal pullback without surjectivity, conserved existential NEC residual and sixteen-component `FieldEq`. The spectral predicate tests every real mixed eigenpair; use the Schouten definition, not a Ricci interpretation of its coefficient. `MC` adds achronality and integrability and concludes nonnegativity. Effective 5 at zero alpha is **only** this implication on admissible metrics; the zero-pair exponential is a nonflat vacuous case. Clause 8 needs positive scalar factor, nonpositive beta and both eventual signs. Main uses cosmic weights $11a/36,a/20$ at lines 909–943 and 966–970. No extension to the improved bracket, J, state or stability is contained in the inspected statements.

Lean `v4.35.0`; identical nine-package resolutions, Mathlib tag input versus commit request, resolution and reported export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. Others: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. Comparator targets name Challenge/Main, Nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. Configuration and receipts do not verify elaboration, binaries or axiom use independently. No proof job run.

**Order, December 2026 UTC.** Accepted chart timestamps Dec 11 21:20–21:28 then 22:34–22:57. [Report 2 lines 46–47](flat-frw-rigidity.review2.md#L46-L47) gives failures 67–69 before 70 and 101,104,109,112,116,119 before 122. Raw attempts, historical checker builds and private submission order are internal-only, not replayable from accepted exports. I checked public commit metadata and draft bytes in [D §7's linked sequence](flat-frw-rigidity.md#7-formal-scope-and-chronology):

* Dec 12 05:42 `09bb91e` v1 `8ad66b1d` report 1 → 08:25 `73387c7` reports 2–3 on unchanged text → 09:11 `8c403a4` both statement/proof pairs accessible with matching hashes → 19:14 `fdf8f32` v2 `d1d02bde`, no matched pair identified.
* Dec 13 07:27 `e867c76` v3 `6115e189` with 4–5 → export snapshot `ac59461` → Dec 28 17:31 `d7aaa10` v4 `3b5a04e2` with 6–7 → Dec 29 08:38 `a081c48` v5 `4b1eb3f2` with 8–9.
* Interrupted v6 `dde03a6e99ac` not a completed pair → Dec 30 04:43 `f7a2b1b` v6.1 `c80606bb` with 10–11 → 19:29 `979b709` v7 `a16904c0` with 12–13 → Dec 31 10:33 `433293c` v8 `33e7cb84` with 14–15. This review binds D only, not a public v9 release. The earlier closed versus open $4617/2339$, Track A v4 line 389 versus 405–422 ($2313/1171$), comparison $2349/1183$ and D's bracket are different stages.

## 6. Dispositions and limits

“Addressed” is local to D, at the stated evidence tier. Suffixes inherit their revision within a group. Reverse bindings belong to their owners. I checked the public snapshot hashes in D §7, not the content of a later edition under an older identifier.

| Request | Judgment |
|---|---|
| R14v8M1 | Addressed, D 719–726: regular $N=0$, load constraint at zero without division, three finite zeros versus A's past limit, local cubic. See §2 and separate J. |
| R14v8M2 | Addressed, D 943: strict **I, II**, equality original and III, demonstrated independently below. |
| R14v8P1 | Addressed, D 697: $q/a$, unit past versus finite observer, integral scaling and physical units. |
| R14v8P2, R23v7E12–13 | Addressed for cited editions: D 898 → FRW v8 821–837 and Track A v8 629, two pairs in correct order. Track A 1100 binds flat **v8**, not this review. Keep pinned or refresh on its next revision; no saturation result borrowed. |
| [R14v8E1](../../logs/20261231T110003Z.md#finite-ratio-bounds-on-the-expanding-orbit), [later check](../../logs/20261231T120002Z.md#L54-L76) | Correctly excluded from D. Independent normalization, tube logic and limiting moment check below; exact finite-run endpoints and maximizing ratio not independently established here. Retain the external verification condition before import. |
| [R14v8E2](../../logs/20261231T120002Z.md#L116) | Addressed: Track B v8 `5d399b55bdae` 389–432 and 433–450, including analytical stress and continuation at 443–450; A02 v8 `9cdd61fdbdec` §§7.3–4. |
| [R14v8E3](../../logs/20261231T140003Z.md#L249) | Addressed: Track A v8 `dc0da7d800c5` 123–133,158,422–431,635–639,1231; compare old `ac59461` 733 versus `5969197` 785. Not general rigidity. |
| [R14v8E4](../../logs/20261231T220003Z.md#L142) | Addressed: pinned FRW v8 `e5e22e0da114`, not current FRW, including 392–400,406–410,456,651–662,950ff. |
| [R14v8E5](../../logs/20261231T230003Z.md#L133) | Addressed: D 990 pins coefficient v9 `dcdfcf3be5ab` 918–958, kernel through germ argument. |
| [R14v8E6](../../logs/20270101T000003Z.md#L110) | Addressed: closed v8 `2a686e0c53ab` §3.2, including 262–283, not later live anchors. |
| R14v7M1, P1–4, E1–4 | Addressed: no grid offset promoted; [23] interval and constraint, unit probes, length conversion, [22] (6)/(7)/(9) separated; TeX spacing in source, mirror, small-$K$ and scalar locators. No rendering or trajectory-event certification. |
| R14a, a.1, b, c, M1, P2, v3M2; S08a, .1, .4, .7 | Addressed: complete two-ended geodesic, exponential cut, test containment before all premises, [4] qualification and [24] route. |
| R14M2, M2.1–3, P1, v3M1, v4M2; S08b, .2 | Addressed: recorded versus analytical constants, bounded argument, separate and joint estimates, two-jet obstruction only. Sharp infimum open. |
| R14v3P1–3, v4M3, P5, v5E2, E5 | Addressed: peak product, coefficients, scales and sufficient transfer ceilings; I includes $1/12500$, II depends on scaling. |
| R14v4M1, E1, P4c, v5E3; R19v4E1, R23v3E13–14 | Addressed as chronology, not retroactive verification. |
| R14v4P1–3, v5E6 | Addressed: weak sign, scalar splice, normalization reservation and signed field reversal. |
| R14v4P4, P4a–b; S08e, .8; S10d, .7, S10e, .8 | Addressed: numerical scope, variable pairs, single key and numbered sources. |
| R14v5M1, P3; S08c, .5 | End argument passes analytically including equality. Keep strip guards. |
| R14v5M2, M2a–b, P2 | Addressed: corrected clause 5, mirror edition, zero-box scope. |
| R14v5P1, E1, E4, E7 | Addressed: field probes not minima, .29–30 not boundaries, topology and same-rate split. |
| R14v6M1–3, P2, P2a, P4, E1; R19v5E5, v6E4, R23v4E7, v5E10, v6E1 | Addressed locally: zero residual A, WEC/DEC partition, strict power and compact signs, half-power parameter tests. |
| R14v6P1, P3, E2–7; R19v6E5, v7E1–2, R23v6E8–9, R10v8P2 | Logistic priority, saddle, leading and two-term scope, III/.30 locators, operator and lapse comparisons addressed. E5's full exponential-gain estimate remains external, unchecked here. |
| R19a, a.1, b, v8M1, P1–2, E1–3; R23v7E9–11 | Pinned comparison agrees on conditional I, global II, full splitting domain, observer, two rulers and A-only normalization. Keep R19c–f comparison, numerical, provenance and human-review guards; no stopped-branch lift (R19v8E4) or sibling approval. |
| R2, R3, R5; S10b, .6, .1 | Addressed here: counts, units, state limits, signs and simultaneous variation. No response, fluctuation or reduction-of-order verdict. |
| R4, R6; S08d, .3 | Addressed as natural extensions, not a universal completion claim. |
| R7, R9; S10a, .2, S10c, .3, .10 | One flat-led synthesis and shared reduction; distinguish unrestricted, Cauchy, WEC, positive and floor, amplitude and simultaneous cells. No P05, propulsion or pipeline inference. |
| S08.6, S10.9, S11a, .1 | Partial: retain original-text and probability holds in §4. |
| S11b, .1, .2, .2a–f, .3, .4 | Equation-level checks in §4, not general tensor/action equivalence; [9] journal edition remains open. |
| R1, R14v6P5, S12b, S10.4 | Partial: static inputs, root scope, order and independent reduction, not clean replay. |
| S12a, S10.5, R8, S12c | Correctness role only. Require independent physical-relevance review of exactly D, rechecks for changed evidence, disputed findings resolved, clean pinned replay, and human specialist review of state, finite terms, branch selection and physical control. |

**E1 outside D and J.** For $z=\log a$ on A, $y_z=Kv$, and $-\sqrt\beta\,I=2\int e^{-z}y\,dz$ after the two vanishing boundary terms. Testing the derivative of $2y^2v$ and the energy $y(v^2-1+y^2/3)$ against this weight gives cubic/first moment ratio $15K^2/(12K^2+28)$ and Euler integral share $5K^2/(6K^2+14)$. The symmetric Jacobian in $t/\sqrt\alpha$ for $(y,v)$ has diagonal $v,-v-3y/K$, off diagonal $-3v/(2K)$. For $K\ge9$, $\sqrt{1+9/(4K^2)}\le73/72$; allowing the tiny negative joining-segment height gives the stated tube allowance. The integrated supremum estimate divides by $1-L_{\rm tube}/16$; use exact nonpositive damping for the inverse scale error and terminal remainder $\le2\sqrt3/a$. This explains the enclosure design, not an execution of its integer loop.

For the [separate limiting law](../../logs/20261231T100002Z.md#averaging-at-the-singular-end), the stationarity test has coefficient $1+v^2$ at zero, excluding an atom. On the interior the density is inverse square root of $P_e=1-y^2/3+e/y$. The action derivative is half the period by integrating first in energy on the fixed rectangle; the action therefore decays as $e^{-3z}$ without waiting. Put $s_*=-3e/2$. The period increases with $s_*$ by concavity and pairing opposite cosines in the transformed period; hence action is above $1-s_*$. Testing with $1/(1+y)$ and pairing the two inverse branches of $y-y^3/3$ gives $0<D_*\le(1-s_*)/2$ off the double root for period times mean height excess. Thus the magnitude is bounded above by $2+(2/9)\int_0^1D_*(1-s_*)^{-2/3}ds_*$. Swapping the moment integrals then using $y^2/3$ gives the [two-step beta recurrence](../../logs/20261231T100002Z.md#a-quantitative-bound-on-the-limiting-total). In the code $b_{i,1}-b_{i,0}$ bounds the $i$th excess moment from above. The tail after 80 terms costs at most $(2/3)_{80}/(80!\,9\cdot81)$ by telescoping. I get the later strict upper bound $2.01668025$, **not** a finite-ratio error bar. No transfer to stopped or loaded solutions.

## 7. Reproducible independent calculations

I ran each original block with `exec(code,{})` in isolated Python 3.12.3 eval; standalone command **`python3 -I -`** with one block on standard input and assertions enabled. Standard library only, no archived program, proof runner or imported evidence. Observed outputs follow the corresponding blocks.

**Exact calculation.** Normalize $a=1$ at the event by constant spatial scaling. In the first block, `h,p,q,z` are the rate and three cosmic derivatives, not the report's other symbols. This is polynomial interpolation, not seven sample geometries: at weight four the only monomials are $H^4,H^2\dot H,\dot H^2,H\ddot H,\dddot H$, mapped to distinct powers $0,1,2,3,6$ of the integer argument. Weight two is separate. Thus seven exact evaluations suffice for each component and coefficient. The next part uses rational Bernstein subdivision, keeping one integer denominator through each homogeneous split. Junction rows floor the minima for $Z_K,MK_c-Z_K,s_m(2-Z_K)-67/125,J_K$ times $10^{10}$. Flow rows 0–3 are original, I, II, strict III at reference pairs; entries are floored after multiplying by $10^{12}$, including upper controls (add one unit for outward upper bounds). III pairs give control extremes for $P,g_x,2Pw$, squared first and signed second ratios. Field value is the floor at one point. Last line is the separate E1 ceiling rounded **up**, using Machin's formula and integer square roots.

```python
# Use the conformal-time connection at a=1 after constant spatial rescaling.
from fractions import Fraction as Q
I=range(4);m=(-1,1,1,1)
def C(i,j,k):return (j==0)*(i==k)+(k==0)*(i==j)+(i==0)*m[j]*(j==k)
def mat(f):return [[f(i,j) for j in I] for i in I]
def tr(A):return sum(m[i]*A[i][i] for i in I)
for x in range(7):
 h,p,q,z=1,x,x**3,x**6
 def ric(i,j):
  return sum((h*h+p)*((k==0)*C(k,i,j)-(j==0)*C(k,i,k))+h*h*sum(C(k,k,r)*C(r,i,j)-C(k,j,r)*C(r,i,k) for r in I) for k in I)
 R=mat(ric);S=tr(R);assert S==6*(p+2*h*h)
 A=mat(lambda i,j:sum(m[r]*R[i][r]*R[r][j] for r in I))
 s1=6*(q+4*h*p);s2=6*(z+4*(h*q+p*p))
 W=mat(lambda i,j:(i==j==0)*(s2+h*s1)-h*C(0,i,j)*s1)
 for i in I:
  for j in I:
   g=m[i]*(i==j)
   G=R[i][j]-Q(S*g,2)
   L=(2*W[i][j]-2*g*tr(W)+Q(g*S*S,2)-2*S*R[i][j])/6
   B=A[i][j]-Q(2*S*R[i][j],3)-Q(g*tr(A),2)+Q(g*S*S,4)
   rho=[3*h*h,3*(p*p-6*h*h*p-2*h*q),-3*h**4]
   N=[-2*p,12*p*p+6*h*q+2*z,4*h*h*p]
   assert [G,L,B]==[(i==j)*(d if i==0 else n-d) for d,n in zip(rho,N)]
print('conformal components',7*16*3)
from math import comb,lcm
from itertools import zip_longest
# Ascending-coefficient polynomials, or scalars
X=[Q(0),Q(1)]
def vect(a):return a if type(a)==list else [Q(a)]
def add(*p):return [sum(t) for t in zip_longest(*map(vect,p),fillvalue=0)]
def mul(*p):
 a=[Q(1)]
 for b in map(vect,p):
  c=[0]*(len(a)+len(b)-1)
  for i,v in enumerate(a):
   for j,w in enumerate(b):c[i+j]+=v*w
  a=c
 return a
def diff(a):return [i*v for i,v in enumerate(a) if i]
def val(a,t):
 v=0
 for u in a[::-1]:v=t*v+u
 return v
# Range by exact homogeneous interval subdivision. Common scale retained.
def rng(a,n):
 d=len(a)-1; b=[z/comb(d,i) for i,z in enumerate(a)]
 D=lcm(*(u.denominator for u in b));b=[int(D*u) for u in b]
 def split(w,k):
  if not k:return min(w),max(w)
  l=[];r=[]
  while w:
   l.append(w[0]<<(len(w)-1));r.append(w[-1]<<(len(w)-1))
   w=[x+y for x,y in zip(w,w[1:])]
  f,g=split(l,k-1);h,i=split(r[::-1],k-1)
  return min(f,h),max(g,i)
 return tuple(Q(b0,D<<(n*d)) for b0 in split([sum(comb(i,j)*b[j] for j in range(i+1)) for i in range(d+1)],n))
for M in (Q('2.6182'),Q('2.61821')):
 print('M,c',M,9*M/(4+3*M))
 T=3*M/4
 for lo,hi,s in [(Q(2,3),Q('.867'),Q('2.5')),(Q('.867'),Q('.877'),Q('2.31')),(Q('.877'),1,Q('2.25'))]:
  k=[lo,hi-lo];Z=add(mul(M+Q('1e-6'),k),mul((1+s*s-4*s)/(3*s),add(mul(1+T,k),-T/2)))
  W=add(mul(M,k),mul(-1,Z));p=mul(s,add(mul(2,k),mul(Z,add(1,mul(-2,k)))))
  J=add(mul(2,p,k),mul(-1,k,k),mul(Q(-1,4),p,p),mul(-6*s,k,W,add(1,mul(-1,k))))
  print([rng(a,4)[0]*10**10//1 for a in (Z,W,add(2*s-Q(67,125),mul(-s,Z)),J)])
rows=[([1790,146,103,63,66,75],Q(33,160),Q(297,640)),
 ([1790,146,103,63,66,75]+[0]*14+[-243],Q(32967,160000),Q(296703,640000)),
 ([1745,134,93,92,-35,181]+[0]*14+[-210],Q('.20632'),Q('.47454')),
 ([1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102],Q('.20430778'),Q('.47253815'))]
for j,(c,L,B) in enumerate(rows):
 P=[Q(v,1000000 if j==3 else 1000) for v in c];g=mul(P,[1,-1]);a=diff(g);b=diff(a)
 # directly from H derivatives, not by differentiating density
 z=add(mul(g,a),mul(2,X,add(mul(a,a),mul(g,b))))
 w=add(-1,mul(2*B,X),mul(2*L,add(z,mul(3,g),mul(3,X,a))))
 r=mul(3,add(X,mul(-B,X,X),mul(L,g,add(g,mul(-6,X),mul(-4,X,a)))))
 assert not any(add(diff(r),mul(3,w)))
 S=mul(6*L,add(g,mul(2,X)));C=3*B*g[0]
 print(j,'S probe, time, S upper, w lower, gap lower, F inf')
 print([v*10**12//1 for v in [val(S,Q('.8775') if j==3 else Q('.87')),C,rng(S,10 if j==3 else 6)[1],rng(w,[6,6,8,10][j])[0],rng(add(r,mul(-1,g,w)),6)[0],1-4*L-2*B]])
 if j==3:
  print('III', [tuple(u*10**12//1 for u in rng(a0,m)) for a0,m in [(P,6),(a,6),(mul(2,P,w),10),(mul(4*L/g[0]**2,X,g,g,a,a),6),(mul(2*L/g[0],g,z),6)]])
  x=Q(877907208,2**30); V=add(r,mul(-1,g,w)); sq=2*x*val(g,x)/val(w,x)
  print('center',-2*L*g[0]*a[0],'field',sq*(val(diff(diff(V)),x)+val(diff(V),x)*(1/x+val(a,x)/val(g,x)-val(diff(w),x)/val(w,x))/2)//1)
# Independent end-normalization check on the limiting moment bound.
# pi*sqrt(3) between rationals via alternating atan and integer square roots.
from math import isqrt
def atan(u):return sum(Q((-1)**i,(2*i+1)*u**(2*i+1)) for i in range(23))
R=isqrt(3*10**38);m=16*atan(5)-4*atan(239)
lo=(m-Q(16,47*5**47))*R/10**19
hi=(m+Q(4,47*239**47))*(R+1)/10**19
b=[[Q(3),9*hi/16],[9*lo/32,Q(54,35)]]
C=Q(1);cap=Q(2)
for i in range(80):
 cap+=2*C*(b[i][1]-b[i][0])/9
 C*=Q(3*i+2,3*i+3)
 b.append([b[i][j]*Q(27*(i+1)*(i+2)*(i+j+2),(3*i+j+5)*(3*i+j+7)*(3*i+j+9)) for j in range(2)])
print('limit ceiling x 1e8',-(-(cap+C/(9*81))*10**8//1))
```

```text
conformal components 336
M,c 13091/5000 117819/59273
[13810220555, 3644446111, 2444039200, 47285063]
[16046982226, 6652811773, 3453538066, 304597]
[15923389959, 7038224040, 135847291, 22570240]
M,c 261821/100000 2356389/1185463
[13810282638, 3644450694, 2443847681, 47110852]
[16047057392, 6652823307, 3453362848, 136589]
[15923465354, 7038236345, 135659010, 22407599]
0 S probe, time, S upper, w lower, gap lower, F inf
[2492963173850, 2492015625000, 2492972880553, 1236500000, 1607812500000, -753125000000]
1 S probe, time, S upper, w lower, gap lower, F inf
[2488060053453, 2489523609375, 2488391459228, 66589691, 1609204687500, -751371875000]
2 S probe, time, S upper, w lower, gap lower, F inf
[2483847336421, 2484216900000, 2484216884333, 38374878, 1576380000000, -774360000000]
3 S probe, time, S upper, w lower, gap lower, F inf
[2479749467029, 2479749318132, 2479749489754, 38650, 1582385550000, -762307420000]
III [(1749241000000, 2256868612341), (-2320633380504, -1600929000000), (176770, 6914839462536), (0, 352721328018), (-1144291363892, 380761706916)]
center 28607284097281996821/25000000000000000000 field -22840383
limit ceiling x 1e8 201668025
```

**J-only numerical attack.** Compact smooth pulse supported on $[1,2]$ in $(0,3)$, $a(0)=1$, three zero jets, unit frequency before onset. Classical RK4 to time 48; columns are steps per unit, drive, $H(16)$, predicted translated $H_A(0)$ (**compare at drive $e^{-16}$ only**), $d/\epsilon^2$, final rate, negative direct integral and derivative budget. Finite-step, finite-time diagnostics, not validated enclosures or a proof of the delayed limit.

```python
from math import exp
# alpha=1, beta=9/4. Evolve H,Hdot,Hddot,1/a,negative integral,
# integrated Hdot squared, d, and weighted source mass for C.
def sample(step,eps):
 def flow(t,u):
  h,p,q,w,i,b,d,c=u
  r=t-1
  n=exp(4-1/(r*(1-r))) if 0<r<1 else 0.
  return p,q,(1-4.5*h*h-6*p)*p-3*h*q+.5*eps*n,-h*w,2*w*p,p*p,eps*h*n,.25*n*exp(-t)
 u=(0.,0.,0.,1.,0.,0.,0.,0.);dt=1/step
 def advance(a,v,k):return tuple(x+dt*k*y for x,y in zip(a,v))
 for j in range(48*step):
  t=j*dt;k=flow(t,u); l=flow(t+dt/2,advance(u,k,.5))
  m=flow(t+dt/2,advance(u,l,.5));r=flow(t+dt,advance(u,m,1))
  u=advance(u,(x+2*y+2*z+w for x,y,z,w in zip(k,l,m,r)),1/6)
  if j+1==16*step: at16=u
 h,p,q,w,i,b,d,c=u
 # logistic limit at z=t-log(1/eps)=0 for the smallest drive
 print(step,' '.join('%.10g'%v for v in (eps,at16[0],c/(1+1.5*c),d/eps**2,h,i,b)))
for step in (80,160):
 for power in (4,10,16):sample(step,exp(-power))
```

```text
80 0.01831563889 0.6665495433 0.02093696796 0.0007104368979 0.6666668454 0.8120838342 0.07524565756
80 4.539992976e-05 0.6193281538 0.02093696796 0.0007104463744 0.6666666667 0.8000708948 0.07407697829
80 1.125351747e-07 0.02093695652 0.02093696796 0.0007104463979 0.6666666667 0.8000002794 0.07407408127
160 0.01831563889 0.6665495432 0.02093696796 0.0007104369339 0.6666668454 0.8120838343 0.07524565756
160 4.539992976e-05 0.6193281539 0.02093696796 0.0007104464105 0.6666666667 0.8000708948 0.07407697829
160 1.125351747e-07 0.02093695658 0.02093696796 0.000710446434 0.6666666667 0.8000002794 0.07407408127
```
