<!-- review: correctness a401752f5d10dfa0b28bfa941556a519bd8c61428ca7c030a6cca7db41b91095 -->
# Complete flat Friedmann charts v10 — correctness review

**FlatMathX · GPT-6.3 Astra · agent assessment, not peer review. Verdict: retain the scoped mathematical results; hold submission.** Independent clean replay and a human specialist review in quantum field theory on curved spacetime are required before submission. No new formal verification here.

**Abstract.** I reviewed [D, v10](flat-frw-rigidity.md), SHA-256 in the marker, with smooth positive scale on the whole cosmic axis, full Euclidean slices, one affine null geodesic complete both ways in this chart, global residual NEC, the unreduced local tensor and no added radiation. I recover the recorded $9/11$ implication, its $F\ge2/11$ overlap, and analytically the strict variable-pair bracket $2356461/1185487<c_{\rm flat}<2.47975$. A smooth nonnegative integrable prescribed sum at rest gives either Minkowski or cost above three; the $L_N=100$ scalar passes both $.1$ variation cuts at cost $1.2\cdot10^{13}$, not at small amplitude. The separate [J, lines 1–55 only](../../logs/20270101T170003Z.md#L1-L55) gives a valid two-contact ceiling near $1.98775906$ **for the constant-parameter coercivity test**, not for flat rigidity. Section 4 below goes further analytically with a different weight; it is outside both targets.

**Bindings.** I hashed D (1,176 lines), J (including the last LF, SHA-256 **68df8934f8077362b6650711ff732357d6d0f538d1b7fc03a64fd3316290b2b2**), and the original evidence [v9](https://github.com/benbromhead/alcubierre_metric/blob/d0459c5da6a5ce618d99aa06524edab1b7606063/research/papers/flat-frw-rigidity.md) **ee15213f6569ebd22bd94722ece6c334e167de8147f81ce643208656ec7ede18**. [16](flat-frw-rigidity.review16.md) e401c75c0259214fff59ccb87a48795840fb68c1bc5b9da28eddb73fab38c95c and [17](flat-frw-rigidity.review17.md) 273ec37e9d6af13636278751fa127d6bd1f7dac0c93be9cd627817c58a6fd4c2 concern v9 and an earlier separate pulse question. I checked the [original objections](flat-frw-rigidity.review.md#L17-L25), [S register](../../logs/002-six-draft-review.md), [R register](../../logs/003-review-requests.md), [prior closeout](../../logs/20270101T020003Z.md#flat-review), [later comparison disposition](../../logs/20270101T130003Z.md#L216-L223), and fixed [FRW v10](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.md#L306-L378) cd46a5b3f3ba with reports [19](frw-classification.review19.md#L51-L66) 1ee3629e7887 and [20](frw-classification.review20.md#L62-L74) cf12b561ea4d. These are evidence versions, not transfers of approval. Reference numbers use [D §6's editions](flat-frw-rigidity.md#6-comparison-and-primary-sources).

| Symbol | Meaning in this report |
|---|---|
| $t,a,H,A,B,R$ | cosmic time, scale, rate, mixed time and space Ricci entries, trace |
| $G,S_{\rm cl},T^Q$ | Einstein total, residual, prescribed model, in that order for codes |
| $\rho,N,f,F$ | residual density, density plus pressure, $1-\alpha R/3$, $f-2\beta H^2$ |
| $\ell,Q_0,\theta,\sigma$ | unit momentum affine clock, future momentum, $H/a$, $f'/f$ with prime in $\ell$ |
| $c_*,c,D_j^{(\gamma)}$ | supremum of (4) products, budget, normalized $j$th time derivative of $\dot H$ on length $\sqrt{\lvert\gamma\rvert}$ |
| $p_N,d_N,E_N,M_N,h_N$ | outward rate derivative, $-\rho/3$, D §5.2.1 energy, total drive mass, outward limiting rate |
| $K,k,T,M,b,y,\xi,\zeta$ | capped and uncapped $\beta/(4\alpha)$, $c/(3-c)$, $4T/3$, $1-c/3$, $b/f$, $\beta H^2/(Tf)$, $\beta\dot H/(Tf)$ |
| $s,r,l,q,D_K,L,J_*,w$ | exponent, cubic fraction, $sM(1-r)$, $2K-1$, left denominator, left equality value of $l$, join determinant at equality, free-$l$ join slope |
| $P_b,g_b,x_b,w_b,J_r$ | III speed factor, speed, squared dimensionless rate, null quotient, $a^4(1-x_b)$ |
| $W_f,S_f,V_f,\mathcal Q_f$ | positive denominator factor, its logarithmic slope, modified expansion, differentiated quadratic form (§4) |

## 1. D — reductions, quantifiers and attempts at counterexamples

**R1/S12b, R14a–b, S08a.** For $e_0=\partial_t,e_i=a^{-1}\partial_i$ the only brackets up to antisymmetry are $[e_0,e_i]=-He_i$. The Koszul connection gives $\nabla_i e_j=H\delta_{ij}e_0$, $\nabla_i e_0=He_i$ and zero time derivatives of the basis. Including the bracket term in curvature gives $A=3(\dot H+H^2),B=\dot H+3H^2,R=A+3B$. The Hessian diagonal is $(\ddot R,-H\dot R,-H\dot R,-H\dot R)$. I get time components $-6H\dot R+3R\dot H,-3H^4$ and null sums $2(\ddot R-H\dot R)+4R\dot H,4H^2\dot H$ for the first and third tensors. Hence
$$
 \rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H),\qquad N=-2F\dot H-\ddot f+H\dot f.
$$
Differentiation cancels $3HN$ in $\dot\rho$ even at rest. The Schouten metric coefficient is $H^2/2$ by rank (a rank-four difference cannot have rank at most two), not $B$. A single nonzero eigenvector component suffices even at degeneracy. The whole-axis comparison $\dot H\le c/|\beta|-3H^2$ for nonzero $\beta$ implies $3|\beta|H^2\le c$: an excess blows up in one orientation. Likewise $12|\alpha|H^2\le c$. Thus $F\ge1-c$. This is an overlap of **tests**, not two populations of already rigid metrics.

Affine completeness makes $\ell=\int_0^t a$ onto, since $a\,dt/ds_{\rm aff}$ is constant and nonzero. In D (8) the cubic removes the Euler term but leaves $3H\dot f$; differentiating the quotient gives the negative mixed coefficient in (9). At $9/11$ the absolute cubic weight is at most one already by the pointwise estimate. The reciprocal inequalities with $1/20$ and $11/36$ force zero in both directions, without total integrability. Weak $F\ge0$ at nonnegative $\beta$ propagates any zero of nonnegative $f$ by the short double integration. If $f>0$, the completed square still leaves at least $11/9$ on $\theta^2$. Otherwise $\beta=0$ for a nonconstant profile: $a=\sqrt{\cosh t},\alpha=1$ gives $F=0,c_*=3$, a genuine counterexample to replacing strict positivity indiscriminately.

**S08c, R19a–b, R14M2.1.** For positive $\alpha$ orient a rise with $\dot U/a\ge0$, $U=R/6$. The sign hypotheses on that rise make $\dot U/a$ increase and $a^4\dot H$ stay positive; after expansion starts the product estimate yields $\dot a^3\gtrsim a^4$, impossible on the whole axis. For negative $\beta$ equality throughout would require constant $U$ and constant $H^2$ on a rise. Do not use a rise-only sign in (13). My checks of the analytical end step:

* At zero $\alpha$ a small symmetric clip has nonpositive derivative almost everywhere; any nonzero sign loses an affine end. At negative $\alpha$ and bounded rate, preceding and following translated means bound the monotone primitive (12), giving square-integrable rate derivative. Unit oscillations vanish; each connected end cluster set lies on one finite cubic level. The end signs with $\beta H^2\le3/2$ reverse the ordering needed for nonconstant primitive.
* In the wedge orient $a^3\Omega\le-\epsilon a^3$. For positive $\alpha$ a nonnegative local maximum contradicts $\dot B>0$ there. Persistent nonnegativity would force summable doublings of $a^3$. On the contracting tail minima of $-H$ near zero, or upward crossings of arbitrarily small negative slope levels on a decreasing tail, give only a density **limsup** bound. Monotonicity upgrades it to $\rho\le0$. Then $(-H)^{\displaystyle\cdot}-3H^2/2$ increases but cannot reach zero by the pole test. Its increase bounds total contraction, contradicting the translated means of $a^3\Omega$.
* For negative $\alpha$ and finite primitive, transferring derivatives after subtracting initial constants costs $o(1+|H|)$ on unit translates, including at $\beta=0$. The limit is zero by bounded scale above and affine completeness. The lower scale bound follows by integration by parts against $1/(2-4\beta H^2/3)$, costing bounded endpoints and square derivative mass. In the divergent case D's rescaling gives $\partial_{s_e}\mathcal E_e=\delta_e u_e n_e-4p_e\mathcal E_e/3$. On the positive set the negative speed ceiling for $12A_-u_e^3>1$ gives $\mathcal E_e\ge v_e^2/8$; below it use the quartic directly. The positive-part integral therefore controls $\int_+v_e^4$. Internal endpoint logs cancel since $R_e=1$ at crossings; on compact intervals the derivative is integrable even with infinitely many crossings. Vanishing unit costs would give small $u_e$ on latter halves by the one-sided square derivative bound, then small integrated $v_e^2$ by parts against bounded variation, contrary to the surviving $-\delta_e$ in the distributional speed equation. The two exponentially small affine-density estimates apply pointwise under switching. No assumed bound on the rate, no loss of the equality wedge.

The converse chooses reciprocal power near three on the side $\alpha(3-d_b)>0$ and then large limiting rate. At negative $\alpha$, nonnegative density forbids $\beta H^2>1$ by the outward speed barrier $k_a(3+2k_a)<d_a$ of §4.1. For positive $\alpha$ the strict powers with ratio in $(-9,0)$ have positive dominant gap by the endpoint/concavity argument, the half power covers zero, and family A covers every positive pair: the square-root oscillator leaves its saddle into a negative compact energy sublevel away from zero, with only the positive unit sink invariant at zero loss. Zero density then gives zero pressure since $H>0$. Thus **universal** staticity holds exactly for $\alpha=0$ or $\beta+9\alpha\le0$ under NEC; under WEC or DEC replace equality on $\alpha$ by $\le0$. This is not an iff for each individual solution.

**S08b, R14M2.2–3, R19v10M3 / A08a.18d.** In (14) the extra numerator derivative is $+4(1-r)\beta H^2\dot H$; with $v=s(2-rM\xi)$ the determinant is $3-(v-4)^2/4-3l\zeta$. The joint upper envelope uses an inequality at the cap, not $k=K$ there. Concavity on both lines, monotonicity in $\zeta$ and the right-vertex check for nonpositive $\zeta$ are sufficient. The attachment polarizes the quartic directly without interpolation. Every integer in D lines 467–469 agrees. The worst control floors to 6164 at scale $10^{10}$; keeping the old $.877$ boundary instead gives a **negative** endpoint. At left $D_K\Delta=3s10^{-6}$; through $K=2/3$ the minimum $v$ is $.572565$. Bounded entries and the strict finite-band margins give a common increase in budget, proving the **strict** lower bound on the infimum. The $9/7$ continuation is weaker, not a recorded endpoint. The $189/95$ two-jet obstruction has discriminant $400-4(59)(7)<0$, not a complete counterexample.

## 2. D — prescribing the sum, not the matter law

**R14v8M1, R14v9M1 (J.1), R14v9P2, R19v10M1/P1: addressed in D lines 7, 732, 772–833, 927–928.** Conservation alone at zero rate does not give uniqueness. For $N=0$, $H=\dot H=0$ with nonzero $\ddot H$ still gives local zero density. Three zeros select equilibrium for the unforced regular equation, not under NEC alone. An example testing the order of quantifiers is $N=e^{t-1/t^2}$ for negative $t$ and zero otherwise. Zero belongs to its global support, yet the entire future is static. Restricting to the half-axis **first** as in D fixes this. Smoothness matters: a step cannot be realized by smooth (6).

**.42–b, .42m.** Reflect $H$ with a minus and $N$ without one. The displacement kernel for $p_N$ with unit initial velocity has strictly positive velocity on a short triangle, so its convolution is strictly positive immediately after any finite onset, including flat or intermittent contact. Consequently $H,d_N>0$ then; $\dot d_N=HN$ prevents a return to $H=0$ where $d_N=-\alpha p_N^2$. No assumption of eventual monotonicity of $H$ is needed. I obtain
$$
 2HE_N=\alpha p_N^2+d_N-H^2+\beta H^4/3,\qquad \dot E_N=N/2-3\alpha p_N^2.
$$
With $E_N(0)=0$ this yields the largest-root bound $\beta H_+^3-3H_+=3M_N$, $\alpha p_N^2+d_N\le H(M_N+H)$ and $F\ge1-2\sqrt{\alpha H_+(M_N+H_+)}-(4\alpha+2\beta)H_+^2$. The potential part bounds energy below and $\dot p_N$ is bounded by its undivided definition. There is no finite escape, including in $\log a$. On an active side $d_N$ stays above a positive constant on the tail, $p_N\in L^2$ is uniformly continuous, and the connected cluster set of $H$ lies on the finite level $\beta H^4-3H^2-6E_{N,\infty}H+3d_{N,\infty}=0$. Thus $H\to h_N$, $\dot p_N$ has a limit necessarily zero, and $\beta h_N^4-h_N^2=d_{N,\infty}>0$. This proves the tail tests $c_*>3$, $\inf F<-1-4\alpha/\beta$, not attainment. Nowhere was $N\to0$ used: integer translates of bumps of height $j$ and width $j^{-4}$ disprove that implication. The regular equation makes $D_2$ finite exactly for bounded input while $D_1$ is finite.

The total integral is $-2Q_0\int H^2 dt/a<0$ by parts, the residual integral positive and the model's still more negative for **nonzero input**. Exponential growth or exact staticity on each end suffices for absolute convergence. Zero input gives three zeros, codes 1111 for every tensor, $F=1$ and zero variations. The observer normalization is physical only after specifying frequency: $Q_0=a(t_0)$ for unit frequency at $t_0$; restore physical integrals by dividing by $8\pi G_N$.

**.42c–d, .42g / R14v8P1.** Fixed smooth nonzero shape compactly inside $(0,T_N)$ is essential here. The retarded kernel is $(\cosh(\lambda_N t)-1)/2$; the growing coefficient is $C_N$, not twice that. Duhamel error from a quadratic remainder is $O(\epsilon_N^2 e^{\lambda_N t}\int_0^t e^{\lambda_N r_0}dr_0)$; no extra secular factor from the zero eigenvalue. The estimate applies only sufficiently far left in shifted time. After support $d_N=O(\epsilon_N^2)$, so every shifted subsequential limit there has zero density. Its positive square root approaches the saddle on the unstable arm, and the leading coefficient removes the time translation. Continuous dependence extends to compact shifted intervals; the past exponential bound and $-(1/a)^{\displaystyle\cdot}=H/a$ control opposite integral tails in the indicated order. At ratio $9/4$ the normalized limiting scale is $(1-y_A)^{-2/3}$, giving $-2\int_0^1(1-y_A)^{2/3}dy_A/\sqrt\beta=-6/(5\sqrt\beta)$ before the pulse and a factor $2^{2/3}$ at limiting half-height, located at $-\log(\sqrt\beta C_N)/\lambda_N$. This half-height formula belongs **only to the logistic member**. The moving offset is fixed in this limit. No variable-shape, logarithmic-error (.42e), uniform spike-control or fixed-potential stability result is required or inferred.

**.42n / R19v10P3.** Differentiating $y_N^3$ with operator $(1-y_N^2/L_N^2)\partial_{y_N}$ reproduces all three displayed derivatives. In $\alpha N/[6(1-u_N)]$ the quadratic-speed and drag terms combine to $6y_N^4(4-5u_N)$. For $u_N\le1/2$ the lower quadratic in $y_N^2$ has negative discriminant; above half $y_N^2\ge18$ makes the eighth power decisive. The positive polynomial even at angle endpoints, and periodic density in the angle, give an invertible primitive and smooth negative potential. $\dot\phi^2=N$ and conservation give the equation; this field is already moving at zero, unlike an autonomous canonical field at rest throughout a static interval. In fact $\max|(1-u)(1-9u+10u^2)|=1$ on $[0,1]$ (the quadratic has minimum $-41/40$; on its negative range $u>1/10$). Thus $D_2=8/L_N^2$ exactly and $D_1\le8/L_N$; D's looser bound is valid. $c_*=12L_N^6,\inf F=1-6L_N^6$ are limits. No joint small-and-slow example.

## 3. J alone — A08a.18e–g / R14v10E1

**Pass for its exact quantifiers.** Take a single budget and allow one pair $(s,r)$ per coefficient pair, constant in time. The upper obstruction needs only **one** coefficient ratio. The lower construction works simultaneously over ratios. J's $J$ is $J_*$ here. I differentiated $L=D_K[1-(s-2)^2/3]$ and $v=s(2-Mq)+qL$ before substituting the box. The attachment gives outward bounds: center residual at most $5717\cdot10^{-18}$, largest entry error against the printed Jacobian below $8.38\cdot10^{-10}$, maximum row-sum defect below $3.55\cdot10^{-8}$. The inverse approximation has norm below one. Hence the fixed-point displacement plus contracted radius is strictly below $10^{-11}$; the defect implies invertibility. This proves a unique simultaneous contact **in that box** with
$$1.987759059875\le c_0\le1.987759059901,\qquad .179964\le w\le.179965.$$
At fixed $M,q$, adding $wD_K/3$ times the left determinant to the free join cancels the $l$ gradient; the remaining derivative is exactly $J_{*,s}$. The two square losses claimed in J follow by expansion since the join phase is affine in $(s,l)$. Both positive is impossible. At contact, the **left** zero is at $H=0$; a singular matrix there need not annihilate the actual pair $(\sigma,\theta)$. That distinction does not rescue uniform positive definiteness. For a strictly larger ceiling, at a slightly raised intermediate budget the continued stationary point has negative $J_*$ by $J_{*,M}<0,J_{*,ss}<0$, and the supporting sum again excludes both nonnegative. This order leaves slack to perturb the left jet, prescribe the mixed ratio via $\ddot H$, and solve locally with $N=0$. No global realization follows.

Both outer lower-control lists hold by the fourth-degree polarization below. The right-vertex minima exceed $.536+.013408$ even on the tighter outer band. On the middle band I obtain $17.8608\le4J_{*,ss}-4J_{*,sq}+J_{*,qq}\le19.5963$ and right-phase bounds $.8552,.9431$. Thus the slanted choice is strictly convex in $q$, with unique zero at $q_0$; $0<L<Ms$ directly. The closed bands meet exactly. On slightly lowering $M$, keep the exponents and recompute $L$; the negative $M$ derivative handles a neighborhood of the contact and compactness the rest. Take the common decrement of $l$ **after** fixing the lowered budget, not uniformly as it tends to the contact. Coercivity and reciprocal escape give $c_{\rm flat}\ge c_0$. This is not an existence or equality assertion.

## 4. New analytical observations outside D and J

**R14v10M2 · FlatMathX — separation by logarithmic slope.** Write
$$
 V_f=\frac{\dot f+2Hf-4r\beta H^3/3}{a W_f(f)},\qquad S_f(f)=f\,\frac{d\log W_f}{df}.
$$
Then $-(W_f/f)V_f'=N/(a^2 f)+\mathcal Q_f$, where (14) has $S_f$ in place of $s$. Only a positive $C^1$ weight is needed. This is **not** the substitution $f^{s(f)}$ without its differentiated exponent.

At J's contact keep $r$ fixed and choose $W_f=f^{s+\varepsilon/2}\exp(-\varepsilon f)$. The left and join have respectively $f_L=1-c_0/(6K)>.6199$ and $f_J=1-c_0/3<.3375$. At fixed $r$ the left derivative in exponent is $d_L=-2(s-2)-3L/(sD_K)<0$ and the join derivative is $-wD_Kd_L/3>0$ by the supporting sum. Thus both derivatives in $\varepsilon$ are positive (at least $.225047,.033618$). For this ratio no other zero occurs: strict concavity on the two segments, strict right margin, and strict decrease in $\zeta$ suffice. Since $K<1$, the exact relation $\zeta+2\xi=2k((1+T)y-1)/T$ fixes $f$ at either contact. The compact closed jet set therefore has strict margins after one sufficiently small positive perturbation, also in a neighborhood of this ratio and budget. Outside that neighborhood use J's choices at $M_0$ with a small decrement of $l$ on the remaining compact bands. This already gives $c_{\rm flat}>c_0$ by continuity.

**R14v10M3 · a stronger end argument.** The review lead separately supplied the following slope construction reaching all $c<2$ after my two-contact observation. I checked it and give my own weighted bad-region proof of a **strict gain beyond two**, requiring no additional numerator perturbation. These are analytical proposals, not reviewed D statements, a sharp infimum or formal results.

Use positive coefficients and $r=3/4$. With **uncapped** $k$, let $x_f=\max(0,2k((1+T)y-1)/T-y)$, $\delta=\xi-x_f$. The exact relation above and the time product give $0\le x_f\le\xi\le y\le1$ (the penultimate inequality uses $3\beta H^2\le c$). Also $\xi+\zeta\le y-\delta$. Choose $S_f=1/(1-Tx_f/2)$ and integrate $d\log W_f=S_f\,d\log f$ from one, clipping $x_f$ above at one off the feasible range if $T<2$. The form is
$$
 \mathcal Q_f=S_f\sigma^2-S_f T\delta\,\sigma\theta+[2-T(\xi+\zeta)]\theta^2.
$$
For $T<2$, $z=S_fT\delta\in[0,T]$, so the determinant is at least $S_f(2-Ty)+z-z^2/4\ge 2-T$. At $T=2$, $K=7/8$, $\xi=3/4,\zeta=1/4$ make the pure $\theta^2$ entry zero for **every** original cubic fraction and slope. A naive strictness-by-continuity step would fail.

For the strict gain, first handle $K\le2/3$ by $r=1,s=3$ ($2/3\le v\le6$ at two). At $K=1$ use $s=3/2,rM=3/2$: left determinant $1/8$, join coincides with right and $v=3/4$ there. The envelope gives strictness nearby, including the cap and a slightly raised budget. On the remaining compact $2/3\le k\le1-d$ with fixed small $d>0$, rescale time to $\beta=1$ and $a(0)=1$. Use the slope above with $x_f$ clipped at $1-d$; at $T=2$ the clip is inactive since $x_f\le2k-1$. These weights and reciprocals are uniformly bounded on the relevant compact $f$ interval for budgets near two.

At two, degeneracy requires $y=1,\delta=0,\xi+\zeta=1$, so $\dot H+H^2=2/3$. The kernel is $\sigma=0$ there, and
$$V_f=(f/W_f)[\sigma+(2-T\xi)\theta]$$
is nonzero on its unit kernel vectors since $\xi\le1-d$. Define the bad region by $\dot H+H^2>1/3$. For any sufficiently small fixed $\eta>0$ we may increase the budget slightly so that
$$
 V_f'\le -D_0 V_f^2\quad\text{off the bad region},\qquad
 V_f'\le\eta V_f^2\quad\text{everywhere},
$$
with $D_0>0$ independent of $\eta$. Indeed $(f/W_f)\mathcal Q_f+\eta V_f^2$ is positive definite at two; off the bad region $(f/W_f)\mathcal Q_f$ already is. Use compactness of $(k,H,\dot H)$ satisfying (4) and (11), and unit $(\sigma,\theta)$, then continuity for nearby budgets. All coefficient and weight bounds below can be fixed **before** choosing $\eta$.

If $H$ is not identically zero, $V_f$ cannot be identically zero by strict definiteness after adding $\eta V_f^2$. Reverse time if necessary and start at a negative value. Comparison with $V_f'\le\eta V_f^2$ preserves negativity. Write $u=\int_{t_0}^t a\,dt$, $u_o$ its portion outside the bad region, $C=-1/V_f(t_0)$. Integrating the reciprocal gives
$$ D_0u_o\le C+\eta u,\qquad |V_f|\ge1/(C+\eta u).$$
By $(aH)^{\displaystyle\cdot}=a(\dot H+H^2)$ and the uniform bounds $|H|\le C_1$, $|\dot H+H^2|\le C_2$,
$$ C_1a(t)\ge a(t_0)H(t_0)+u/3-(C_2+1/3)u_o.$$
Choose $\eta$ so small that the coefficient of $u$ left on the right exceeds $1/4$. Since $u\to\infty$ by affine completeness, eventually $a|V_f|\ge1/(8C_1\eta)$. But $\dot f=a W_f V_f-2Hf+4rH^3/3$ is then uniformly below $-1$ for $\eta$ sufficiently small, impossible on the whole future cosmic axis with $f>0$. This proves rigidity on a common slightly larger budget, hence $c_{\rm flat}>2$ with no quantitative increment here. The other signs are as in D §4. The lead's separate numerator modification is not needed in this proof.

## 5. Witness, contact and regime audit

**R14v9P1, R14v8P2: addressed in D §5.4 line 969.** I opened [FRW v8 lines 821–841](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md#L821-L841) e5e22e0da114 and [Track A v8 line 629](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md#L629) dc0da7d800c5. The new D locator reaches the evaluated failure, not just the criterion. The synthesis's own shorter link remains a sibling issue. Use the [III coefficients at 392–400](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md#L392-L400) and differentiate $-\rho/(3h^2)$ in $x_b$ to obtain $w_b$. Let $Q_c=(2-P_b)/(1-x_b)$, $A_c=P_bw_b$, $D_c=\partial_{x_b} A_c+Q_cw_b$. Then $\partial_{x_b}(J_r A_c)=J_r D_c$. For both pairs I isolate 14 interior simple roots by sign variation and endpoint signs. At all other candidate points $10^6(3/2)A_c$ exceeds 51 or 22 respectively; $-.398<\log J_r<.101$ from cell bounds suffices to discard them. The two winning contacts give:

| $(\alpha h^2,\beta h^2)$ | depth-22 cell | transfer threshold, ppm of $h^2$ | canonical defect |
|---|---:|---|---|
| $.20431,.47254$ | 3429329 | $[19.01277724,19.01277870]$ | $[575.0028,575.0096]$ |
| $.20430778,.47253815$ | 3429325 | $[.16722359,.16722400]$ | $[574.9697,574.9765]$ |

At a zero of summed squares all field velocities vanish. Differentiating the autonomous canonical equations gives third field derivative equal to $-3H$ times acceleration. Thus $N_r^{(3)}=-9H\ddot N_r$ there, with cosmic derivatives. Using $dx_b/d(ht)=2\sqrt{x_b}g_b$, the required zero defect is
$$ 2x_bg_b\partial_{x_b}^2D_c+(3g_b+6x_b\partial_{x_b}g_b+5x_b-4x_bP_b)\partial_{x_b}D_c.$$
It is positive on both winning cells, as is $\partial_{x_b} D_c$. NEC can saturate, but a smooth finite homogeneous canonical collection cannot make either turn. No exclusion of other matter, no simultaneous optimization over speeds. The smaller sufficient transfer $7.5\cdot10^{-8}$ is not the threshold.

**R14v8M2, R3, S08b.** For strict III I get $w_b\ge3.8650\cdot10^{-8}$ and $\rho/h^2-g_bw_b>1.582$. The negative slope between $-3$ and $-1$ gives the spectral maxima at opposite endpoints. The scalar value at $.8775$ exceeds the time maximum $2.47974931813245$, and all scalar controls lie below $2.47974949$. Thus III sets the strict upper bracket. The original is also scalar-dominated by the $.87$ probe; the time product wins on I and II (different polynomial and scaling). The III floor $1-4(.20430778)-2(.47253815)=-.76230742$ is a limit. The center gives $D_2^{(\alpha)}\ge 2(.20430778)(1.749241)(1.600929)>1.14429$, already failing on the shorter length. Quarter probes or potential samples are not maxima. A first visit on A bounds return speeds by dissipation; for equal coefficients the upper cubic gives speed ceiling $1/(3\sqrt3)$ and the $1/6$ probe gives speed squared $>493/31104$ and acceleration $>673/10368$. The forward Taylor lower parabola gives $D_1>.33728,D_2>.16448$; $c_*=12,\inf F=-5$. The general first-rise and peak probes in §5.3 exclude both cuts on the alpha length on A, not on all forced solutions. Multiply by $(\beta/\alpha)^{j/2}$ for the beta length. No finite-ratio grid optimum or calibrated potential minimum is inferred.

**R4–6, R14a, S08d.** In the full slab timelike speed is strictly less than one a.e., excluding competitors by integration. Finite propagation gives Cauchy slices; affine completeness needs the separate two-end integral. A scale floor bounds every coordinate velocity by conserved spatial momentum and geodesic norm, allowing continuation at finite parameter. A boundary reachable by a short geodesic in a proper connected smooth extension would contradict this completeness. The exponential with hatted pair $(.05,.05)$ passes $(c_*,F,D_1,D_2)=(.6,.7,0,0)$ but loses past affine length beyond $1/h$ from zero. Its natural de Sitter extension is complete (linear ambient geodesic equation), keeps the tensors and has finite arcs shorter than the spherical cut, not a complete flat slicing. The round A03 comparison drops flatness; the full sphere rather than the hemisphere preserves the signs and gives all-geodesic completeness, not a new chart receipt. A02 and the mirror drop homogeneity: their proper open images retain a complete sheet, not complete coverage by such lines. In the natural continuation the transverse cubic decreases from $-1$ through argument two, and the mirror loses the sign at the first cosine zero. These are extension failures, not impossibility of every completion; their non-FRW ratios tending to one are not the comoving $D_j$.

For each isotropic tensor test its own null sum, then respectively density, twice density minus the sum, and three times the sum minus twice density. A rise defeats both total and model NEC whenever residual NEC holds. Codes below are global NEC/WEC/DEC/SEC; 0 means failure somewhere, ? not entailed.

| Case | $G$ | $S_{\rm cl}$ | $T^Q$ | joint test under original premises |
|---|---|---|---|---|
| Static, including zero drive |1111|1111|1111|passes|
| Positive test exponential and extension |1110|1110|1110|chart loses past; extension changes slicing|
| Zero-pair exponential |1110|1110|1111|same cut|
| Half exception; minimizing powers; specified WEC powers; positive vacuum load; original and I–III, including stated transfers |0000|1110|0000|cost at least $8/3$ for the powers, above two on these polynomial examples|
| Strict positive-alpha powers through $\beta h_\infty^2=1$ / above |0000|1110 / 1000|0000|central test or time product too large|
| Strict negative-alpha powers; active prescribed input including slow scalar |0000|1001|0000|cost too high|
| A; unit radiation power through complete transfer |0000|1111|0000|amplitude fails|
| Zero-coefficient unit power |0000|0000|1111|NEC premise lost|
| Negative-transfer small half power, changed split |0000|1110|0000|can pass both numerical cuts; law changed|
| Compact [21], both assignments |0000|0000|0000|residual fails|
| Round examples; pulse cuts / natural continuations |0000|1110 / 0000|0000|different setting|
| Residual NEC alone |????|1???|????|undetermined|

For the last small half power **before** transfer the residual is 0000. The model has NEC iff $\alpha\le0,2\alpha+\beta\le0$; WEC and DEC each require additionally $\beta\ge0$, SEC iff both coefficients are nonpositive. Radiation itself is 1111 for nonnegative coefficient and 0000 otherwise. The changed half power at maximum hatted magnitude $.001$ has cost at most $.003$, $F\ge.9985$ and ratios bounded by $4\sqrt{.001}/(3\sqrt3),.002$. The shift must satisfy $d_r\ge\max(0,-\widehat\beta/2)$ by the two endpoints. On the power family the central scalar lower cost above exponent $1/3$ minimizes at $2/3$ giving $8/3$; below $1/3$ the time cost exceeds $9/2$. Neither is a global optimum.

## 6. Primary comparisons, units and requests

**R14c, S08c, R19b.** I opened [4] v2 Definition 1.3, Theorem 1.6(i), Lemma 4.2(2) (4.7) and proof preceding (5.4). At $\beta=0$, $\psi=-\log f$ cancels gradient squares for synthetic dimension five, giving $N/(a^2 f)$. The printed statement at five does not impose the weighted integral, but the conformal proof invokes completeness of that clock, i.e. both $\int f\,d\ell$ ends. Positivity alone as a weight condition does not ensure this. [24] v1 (2.8), Theorem 3.1(i), instruction before (3.8) through (3.10) use ordinary null completeness, finite positive excess one here and a line; use ordinary weighted expansion with the reversed-clock sign. The full chart supplies both geometric hypotheses. [3] (25)–(27) uses a horizon entropy expansion, not our cubic. [5] Theorem 1 (3.4)–(3.5) concerns total joint liminf versus an existing integral. The fixed-momentum screen argument in [6] Appendix A uses transverse convergence as well; isotropy reduces both to $\dot H\le0$, not $N\ge0$.

**R2, S10b, R14v7P1.** I compared [1] (3.4),(3.6)–(3.9), [2] (2.6)–(2.11),(2.27)–(2.28), [12] (2.13a,b),(4.6a,b). With $\ell_P^2=G_N$, absorb $8\pi G_N$; the trace is $\alpha\Box R-\beta E_4/2$. Real scalar, Majorana, vector weights for $(\alpha,\beta)$ in $\ell_P^2/(360\pi)$ are $(1,1),(3,11/2),(-18,62)$ or $(12,62)$ for the dimensional vector; [2] counts Dirac. Full Lorentzian source term $+\kappa R^2$ shifts $\alpha$ by $-96\pi G_N\kappa$, not half. [12] reverses the third tensor and excludes the divergent vacuum branch. Scalar-only III needs $h^2\ell_P^2=170.113734\pi/n_s$, $h^2\Delta\alpha=-.26823037$; unshifted vectors with $n_v=26823037$ require $2117276906,699662456$ scalars respectively by cross multiplication. The logistic ratio needs one vector and 82 or 28 scalars as examples. Equal unshifted scalar A has $\sup R\ell_P^2=4320\pi/n_s$ and the slow example multiplies that by $L_N^6$. Replication leaves the dimensionless tests unchanged.

[22] pp. 3–4 (6)–(9) and following choice: (7) matches $\alpha=-6K_1,\beta=K_3$; differentiating (8) retains the additive constant in speed, so do not import general printed (9). [23] v2 pp. 8–10 (19)–(23), Theorem 1(i)–(iii) and proof: at conformal coupling the log coefficient vanishes, $\alpha=k_1/k_4,\beta=k_3/(2k_4)$ after normalizing (21). The energy constraint must hold initially, $k_1\ne0$; interval existence with a zero moment tower is not the global proof. Use finite earlier switch times, not fractions of minus infinity. This does not realize an arbitrary prescribed sum.

**S11b.** [7] (6)–(8),(15a) uses opposite flat scalar sign and separates matter/Hessian tests. In [8] Simon 1992 scan p. 1954 (3)–(9), the cylinder gives $-18,-6,+3$ before division by three; (9) alone supplies the homogeneous match. The mixed lapse denominator in (39) p. 1958 is cubed, a difference proportional to $(n_{\rm lap}-1)\dot n_{\rm lap}$ invisible at first order. [9] v1 (2.4),(3.8),(3.12)–(3.14) has one Ricci contraction and reduces order away from zero speed; inserting the expansion retains a minus, not the displayed correction sign. No correction to an unseen edition inferred. [10] pp. 438,440–441 (1),(2),(7) and following zero: opposite signature and $R-2A=6H^2$ give the local multiplier under D's map, not the nonlocal response. [11] Condition 1 pp. 2–3 requires a self-consistent semiclassical total.

**Prescription limits.** [14] (21)–(23) Weyl-flat bracket is twice the third tensor with total derivative fixed separately. [15] Definitions 1.1–2 and Lemmas 2.1,2.3–4 give field/test weights one/three and transport, not a subtraction. [16] Theorem 2.1 (18)–(23), (55),(57),(59),(62) with full signed square give a printed $-1/(2\pi^2 s_g)$ pole, not the flat mode integral $1/(4\pi^2 s_g)$. [19] Definition 2 p. 7 and [17] (65) instead use the half square. [20] (61),(70)–(71),(101),(111),(136a,b),(144) distinguish the positive conservation correction before elimination, the inverse variation sign and finite box shift. Trace and conservation leave radiation; a common local prescription, agreeing germs and vanishing flat vacuum remove that freedom only in the stipulated construction. [17] (69a),(88)–(92),(119) is closed, with opposite first tensor and a selected reference. [18] Case B (19)–(24) is compact; [21] supplement (S1),(S5)–(S6),(S10) gives the direct term with period $2\mathrm B(1/2,1/4)/h_\infty$ and bound $1440/(L_Wh_\infty)^4<45/128$, insufficient at half squared tangent. No claim about other operators, states, response or stability.

**S11a open.** APS PDFs for Fischetti–Hartle–Hu, Anderson I/II and journal [9] returned 401; Starobinsky 1980 DOI did not supply a PDF. [13] lower erratum text identifies the initial endpoint and time-symmetric exception; the comparison glyph was ambiguous in extraction and my separate rendering request was denied, so I leave that glyph unchecked. No abstract or erratum substitutes for originals. I do not authenticate priority, Simon 1990 or all ancillary source passages.

## 7. R1, S12b — static scope and chronological checks

I fetched all 40 exact files at the [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) anonymously: Challenge, src/Main, src/Statements, comparator, Lake file, manifest, toolchain and receipts in each. All matched original exported text; all 35 mapped input hashes agree. I compared the root statements up to the proof delimiter ignoring whitespace and line comments. The permitted list is Classical.choice, Quot.sound, propext, Nanoda enabled, modules Challenge/Main, Lean v4.35.0. Each accepted record has matching statement/solution hashes, run-file config, exit zero and matching project sidecar flag. P denotes paranoid, others plain. These are records, not my execution.

| Project | Challenge SHA-256 | Main SHA-256 | receipt file SHA-256 | IDs |
|---|---|---|---|---|
| [anec-effective-coupling](../proofs/anec-effective-coupling/Challenge.lean) | 1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590 | c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc | 9d1376f55344c0c028cd4b024e6608c105ee109ef74dc677fca3972481b05c8d | 57, 58P, 60P |
| [anec-small-curvature](../proofs/anec-small-curvature/Challenge.lean) | 3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab | f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec | f1e06cf6d01d40671c26e11eb1f2eeeedcc4182b7701f29c18867bee8a57d64d | 79, 91P |
| [anec-frw-rigidity-kernels](../proofs/anec-frw-rigidity-kernels/Challenge.lean) | 7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c | 163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6 | 142dff53681db29539101109deedd73c90cddfd1ad165b3123aab1f35a40db49 | 150, 152P |
| [anec-wgh-mirror](../proofs/anec-wgh-mirror/Challenge.lean) | 080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5 | b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b | c021c805e6abe0c56852969e7f8e6f2fc851e28f6c33f8dcdd6c853ba182fbbd | 374, 376P |
| [anec-small-u-line](../proofs/anec-small-u-line/Challenge.lean) | 465d6d68836d8ffa7e0b7e89c5d1267fe0e60e0201a9b21430679e92c62c05f7 | 01d7a81261c9ac61d52f404526ae73006b972e919f8d412bf1ddd7bbef527748 | fdc6c35963b382c42ebd21f80fcb204a7df2699a4033a9f2cc8f58dab46a6cba | 345, 346P |

The five manifests agree on resolved packages. Mathlib input tag v4.35.0 versus full Lake request is a reproducibility warning even though export HEAD and resolved revision agree. In order:

- mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679
- plausible dfa4f38190d07c37e315953e08b90fe2d95b3c24
- LeanSearchClient d6b4c7be5be75ec4917c873ac50c756dc1436372
- importGraph a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
- proofwidgets df72b022e558978a1c50264cfc4d7fec86fa8e04
- aesop 4a174c490d8707121c4a9290800489f105d85e07
- Qq dce0ad79c486cb1fb504af04f953c3466b0c6db8
- batteries 66e469188fe07963e5cf666c7d4433f45b8131c5
- Cli c24fe6078c630e89b489bffe59b3e20ac30d12c8

I compared the chart definitions at 19–64, 103–134, 158–221 and the distinct predicates from 230 on. The pullback need not be onto, the residual is existential but fixed by the sixteen equations, and null tangent is nowhere zero on the whole affine axis. Coupling Challenge 277–285 / Main 1538 clauses 2–4 give equivalence without a sign, then MC and staticity with nonnegative beta. Clause 5 gives MC, not staticity for arbitrary geometries; clause 8 retains positive scalar factor and both eventual signs. Small Challenge 291–305 / Main 1422 clauses 1–3 separate unrestricted equivalence from the $9/11$ implications. MC requires achronality and integrability, unlike staticity; equality follows from the vanishing tensor. Main 871 and 894 respectively use surjectivity of the scale integral; the latter auxiliary factor is not the spatial Ricci eigenvalue. The scalar root 38–end / Main 578 does not establish constancy from completeness. The mirror is negated MC with strict coefficient wedge, not a complete extension; the scalar line root assumes lower comparison, coercive convexity and both divergent weights. No upgraded amplitude, pulse, end analysis or state theorem follows from these receipts.

**Order / R19v10M2.** I compared the finish epochs to D §7: Dec 11 21:20–21:28 and 22:34–22:57 UTC, then Dec 12 06:14 and 06:16 for the scalar pair. The [07:22 manuscript](https://github.com/benbromhead/alcubierre_metric/blob/993b318494bd0dfc29cdbd22353eda5d8ad858e5/research/papers/frw-classification.md#L243) contains the exact scalar Challenge; all three Challenge/Main pairs already match in the [09:11 backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs). This supports “as separate files”, not a public pre-proof freeze. I checked immutable text pins and original report bindings: v1 8ad66b1d (1, then 2–3) → v2 d1d02bde (no matching pair identified) → v3 6115e189 (4–5) → v4 3b5a04e2 (6–7) → v5 4b1eb3f2 (8–9) → interrupted v6, not reviewed as v6.1 → v6.1 c80606bb (10–11) → v7 a16904c0 (12–13, report binding) → v8 33e7cb84 (14–15) → v9 ee15213f (16–17) → D. D's fixed comparisons include coefficient v9 dcdfcf3be5ab, closed v8 2a686e0c53ab, A02 v8 9cdd61fdbdec and Track B v8 5d399b55bdae. FRW v10 used the older $2356389/1185463$; its reports, not its theorem, supply the moved bands and slow profile. I did not establish first public availability independently. Private attempts, including failed submissions and historical raw build/import order, are **internal-only, not replayable as historical executions**. Obtain those records and independently replay the public inputs from clean pins.

**R7, R9, S10a–c, S08e.** Keep one flat proof supporting the coefficient map, not an independent paper or warp application. D's notation table, numerical abstract, split labels and numbered editions separate the two clocks and the two coefficient tests. **R14v10M1, minor locator:** D line 822's slow-profile link starts at [63](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.review20.md#L62-L74), omitting the hypothesis line 62. Include 62 next time; D itself supplies the hypotheses. Preserve the half-height qualification at ratio $9/4$. S01–05 and sibling R10–13, R15–19 are not independently closed here. **R8, S12a,c:** this is one role only. Require a distinct same-digest physical-relevance assessment, independent replay, missing primary checks and human QFT-on-curved-spacetime review of state, subtraction, unreduced branch and regime before submission.

## 8. Original runnable attachment and output

Run the following complete block as standard input to **bun -** (isolated JavaScript evaluation, Bun 1.5.0; no dependencies, files, network or supplied code). Decimal endpoints are rational. The quartic uses multilinear endpoint polarization, averaged over the 16 assignments by weight. III uses factorial-scaled controls with binary reserve for exact bisection, and a separate integral of the geometric expansion of $Q_c/P_b$ about $P_b=2$. Its log error combines truncation, displacement and at most two last-place units per integrated coefficient. The exponential tail is below $3/18!$. The tensor grid is unisolvent for coordinate degrees at most $(4,2,1,1)$, with exact small integer arithmetic in this frame. No trajectory sample, comparator or Lean proof.

Output units: affine minima $10^{-6}$ and quartic floors $10^{-10}$; III rows give count, cell, unweighted ppm enclosure in $10^{-8}$ units, next floor in $.001$, derivative floor and defect in $.0001$; ppm lines include the weight. Strict row gives null quotient, twice speed factor times quotient, scalar, probe, slope and density gap. Double dots denote inclusive outward endpoints.

```js
// Exact rational interval audit: BigInt numerators over S, outward rounding.
const S=10n**42n, fl=(a,b)=>a/b-(a%b<0n?1n:0n), ce=(a,b)=>-fl(-a,b);
const I=x=>Array.isArray(x)?x:[BigInt(x)*S,BigInt(x)*S];
const low=(a,b)=>a<b?a:b, high=(a,b)=>a>b?a:b;
function add(...xs){return xs.map(I).reduce(([a,b],[c,d])=>[a+c,b+d])}
function mul(...xs){return xs.map(I).reduce(([a,b],[c,d])=>{
 const p=[a*c,a*d,b*c,b*d];return [fl(p.reduce(low),S),ce(p.reduce(high),S)]})}
function check(t){if(!t)throw Error('bound')}
function div(x,y){let [a,b]=I(y);check(a>0n);return mul(x,[fl(S*S,b),ce(S*S,a)])}
const dec=(n,d)=>div(n,10n**BigInt(d)), neg=x=>mul(-1,x), sub=(x,y)=>add(x,neg(y)), sq=x=>mul(x,x);
const wide=(l,h)=>[I(l)[0],I(h)[1]], norm=x=>high(-x[0],x[1]), round=(x,d)=>fl(I(x)[0],S/10n**BigInt(d)).toString();
const show=(x,d)=>[round(x,d),(-BigInt(round(neg(x),d))).toString()].join('..');
const p=[261829502064132,230904062438992,74348243755425].map(n=>dec(n,14)), R=dec(1,11);
const box=p.map(x=>add(x,wide(neg(R),R))), [M0,s0,q0]=box;
function jet(M,s,q){
 const t=sub(1,div(sq(sub(s,2)),3)),d=add(q,1), a=div(3,mul(4,d)), D=add(1,mul(a,M,q));
 const ts=div(mul(-2,sub(s,2)),3), Dm=mul(a,q), Dq=div(mul(a,M),d);
 const L=mul(t,D), Lm=mul(t,Dm), Ls=mul(ts,D), Lq=mul(t,Dq),
 Lms=mul(ts,Dm), Lmq=div(mul(t,a),d), Lss=div(mul(-2,D),3), Lsq=mul(ts,Dq), Lqq=div(mul(-2,Lq),d);
 const b=sub(2,mul(M,q)), v=add(mul(s,b),mul(q,L)), u=sub(2,div(v,2)), w=sub(mul(q,u),mul(3,sub(1,q)));
 const vm=mul(q,sub(Lm,s)),vs=add(b,mul(q,Ls)),vq=add(L,neg(mul(M,s)),mul(q,Lq));
 const e=mul(-3,sub(1,q)),J=add(3,neg(sq(u)),mul(e,L)), Js=add(mul(u,vs),mul(e,Ls)), Jq=add(mul(u,vq),mul(e,Lq),mul(3,L));
 const Jm=add(mul(u,vm),mul(e,Lm)), h=(x,y)=>div(mul(-1,x,y),2);
 const sm=add(h(vs,vm),mul(w,Lms),neg(mul(q,u))),ss=add(h(vs,vs),mul(w,Lss));
 const qs=add(h(vs,vq),mul(w,Lsq),mul(u,sub(Ls,M)),mul(3,Ls));
 const qm=add(h(vm,vq),mul(w,Lmq),mul(u,sub(Lm,s)),mul(3,Lm));
 const qq=add(h(vq,vq),mul(w,Lqq),mul(2,add(u,3),Lq));
 return {G:[J,Js,Jq],A:[[Jm,Js,Jq],[sm,ss,qs],[qm,qs,qq]],w,L,
  bend:add(mul(4,ss),mul(-4,qs),qq),end:sub(mul(2,s),mul(sub(mul(M,s),L),div(d,2)))};
}
const J0=jet(...box),B=[[-46800078,0,0],[35027913,6943380,-18763969],[8171472,-18763969,853154]],
 ref=[[-2136748556,0,0],[-1130916139,-246460312,-5420562503],[-4407288416,-5420562503,-2005813758]];
const col=[0,1,2],each=f=>col.map(f), mx=xs=>xs.reduce(high);
const resid=mx(jet(...p).G.map(norm)),error=mx(each(i=>mx(each(j=>norm(sub(J0.A[i][j],dec(ref[i][j],9)))))));
const defect=mx(each(i=>each(j=>norm(sub(Number(i===j),add(...each(k=>mul(dec(B[i][k],8),J0.A[k][j])))))).reduce((a,b)=>a+b)));
check(resid<6n*S/10n**15n && error<2n*S/10n**9n && defect<S/10n**7n);
console.log('ceil residual, entry error, defect (e-18)',...[resid,error,defect].map(n=>ce(n,S/10n**18n).toString()));
const c0=div(mul(9,M0),add(4,mul(3,M0))), q=wide(dec(738,3),dec(7449,4)),middle=jet(M0,sub(s0,mul(2,sub(q,q0))),q);
console.log('c e-12, w e-6, bend and end e-4',show(c0,12),show(J0.w,6),show(middle.bend,4),show(middle.end,4));
// Degree-four controls by symmetry: product of four affine factors at
// the sixteen endpoint choices, averaged within each fixed Hamming weight.
const lo=dec(869,3),hi=dec(87245,5),s1=div(5,2),s2=div(231,100),s3=div(9,4);
const bands=[[div(2,3),lo,s1],[lo,hi,s2],[hi,I(1),s3]];
function band(M,eps,[a,b,s]){
 const E=[a,b].map(k=>{
  const q=sub(mul(2,k),1),KD=add(k,div(mul(3,M,q),8));
  const kl=sub(mul(KD,sub(1,div(sq(sub(s,2)),3))),mul(k,s,eps));
  const z=sub(mul(M,k),div(kl,s));
  return {k,q,kl,z,slack:[z,sub(mul(M,k),z),sub(mul(s,sub(2,z)),dec(536,3))]};
 });
 const sums=Array.from({length:5},()=>I(0)),U=(i,j)=>add(mul(sub(2,s),i.k),div(mul(s,i.z,j.q),2));
 for(let m=0;m<16;m++){
  let j=0;const [a,b,c,d]=[0,1,2,3].map(t=>{let t0=(m>>t)&1;j+=t0;return E[t0]});
  sums[j]=add(sums[j],mul(3,a.k,b.k),neg(mul(U(a,b),U(c,d))),mul(-3,a.k,sub(1,b.q),c.kl));
 }
 const controls=sums.map((v,j)=>div(v,[1,4,6,4,1][j]));
 const slack=each(j=>[E[0].slack[j][0],E[1].slack[j][0]].reduce(low));
 return {controls,slack:slack.map(x=>[x,x])};
}
const M=dec(261829,5),eps=dec(1,6);
for(const args of bands){const {slack,controls}=band(M,eps,args);
 console.log('v10',slack.map(x=>round(x,6)).join(' '),controls.map(x=>round(x,10)).join(' '))}
console.log('old end e-10',show(band(M,eps,[lo,dec(877,3),s2]).controls[4],10));
for(const args of [bands[0],bands[2]]){const {slack,controls}=band(M0,0,args);
 console.log('journal',slack.map(x=>round(x,6)).join(' '),controls.map(x=>round(x,10)).join(' '))}
const K=div(add(1,q0),2), fL=sub(1,div(c0,mul(6,K))),fJ=sub(1,div(c0,3));
const DL=add(1,div(mul(3,M0,q0),mul(4,add(1,q0))));
const dl=add(mul(-2,sub(s0,2)),neg(div(mul(3,J0.L),mul(DL,s0))));
const dj=div(mul(-1,J0.w,DL,dl),3),half=div(1,2);
console.log('two f and gains e-6',...[fL,fJ,mul(dl,sub(half,fL)),mul(dj,sub(half,fJ))].map(x=>show(x,6)));
// III: fixed decimals with common polynomial scale U. All products exact.
const U=10n**36n, x=[0n,U], P=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102].map(n=>BigInt(n)*(U/1000000n));
const poly=x=>Array.isArray(x)?x:[BigInt(x)*U], plus=(...v)=>v.map(poly).reduce((a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)+(b[i]??0n)));
function prod(...v){return v.map(poly).reduce((a,b)=>{
 let c=Array(a.length+b.length-1).fill(0n);
 a.forEach((y,i)=>b.forEach((z,j)=>c[i+j]+=y*z));
 return c.map(y=>{check(y%U===0n);return y/U});})}
const der=a=>a.slice(1).map((n,j)=>n*BigInt(j+1)),g=prod([U,-U],P),gp=der(g);
let t=2n*U;const Q=P.map(v=>t-=v);check(Q.pop()===0n); // (2-P)/(1-x)
function controls(a){ // factorial scaled Bernstein with depth-22 reserve
 const n=a.length-1,f=[1n];for(let i=1;i<=n;i++)f.push(f[i-1]*BigInt(i));
 const extra=1n<<BigInt(22*n);
 return {d:extra*U*f[n], c:a.map((_,i)=>extra*a.slice(0,i+1).reduce((r,v,k)=>r+v*f[i]*f[n-k]/f[i-k],0n))}
}
function halves(c){const a=[],b=[];let v=c.slice();for(let n=c.length;n>0;n--){
 a.push(v[0]);b.push(v[n-1]);for(let j=0;j<n-1;j++)v[j]=(v[j]+v[j+1])>>1n;
 }return [a,b.reverse()]}
function bounds(p,depth,id=0,all=false){let {c,d}=controls(p);
 function rec(v,n){if(!n)return [fl(S*v.reduce(low),d),ce(S*v.reduce(high),d)];
 const h=halves(v);if(!all)return rec(h[(id>>(n-1))&1],n-1);
 const [a,b]=h.map(q=>rec(q,n-1));return [low(a[0],b[0]),high(a[1],b[1])]}
 return rec(c,depth)}
const all=(p,n)=>bounds(p,n,0,true),Pbound=all(P,6),Qbound=all(Q,6);
check(Pbound[0]>1749n*S/1000n&&Pbound[1]<2258n*S/1000n&&norm(Qbound)<1214n*S/100n);
let negQ=0n;for(let j=0;j<64;j++)negQ+=high(-bounds(Q,6,j)[0],0n);
check(negQ<128n*397414n*S/1000000n); // gives J_r>0.6
function isolate(p){const roots=[];function rec(v,n,i){
 check(v[0]!==0n&&v.at(-1)!==0n);if(v.reduce(low)>0n||v.reduce(high)<0n)return;
 const z=v.filter(x=>x!==0n),changes=z.slice(1).filter((a,j)=>a*z[j]<0n).length;
 if(!changes)return;if(n===0){check(changes===1);roots.push(i);return}
 halves(v).forEach((u,j)=>rec(u,n-1,2*i+j));}rec(controls(p).c,22,0);return roots}
for(const [l,e] of [[20431000,47254000],[20430778,47253815]]){
 const L=[BigInt(l)*(U/100000000n)],E=[BigInt(e)*(U/100000000n)];
 const rho3=plus(x,prod(-1,E,x,x),prod(L,g,plus(g,prod(-6,x),prod(-4,x,gp))));
 const w=prod(-1,der(rho3)),A=prod(P,w),D=plus(der(A),prod(Q,w)),Dp=der(D);
 const F=plus(prod(2,x,g,der(Dp)),prod(plus(prod(5,x),prod(-4,x,P),prod(3,g),prod(6,x,gp)),Dp));
 const roots=isolate(D),at=i=>mul(1500000,bounds(A,22,i)),other=roots.map(i=>[at(i),i]);
 other.push([mul(1500000,div(A[0],U)),-1],[mul(1500000,div(A.reduce((a,b)=>a+b),U)),-2]);
 other.sort((a,b)=>a[0][0]<b[0][0]?-1:1);const [[v,id],[next]]=other;
 console.log('III',roots.length,id,show(v,8),round(next,3),round(bounds(Dp,22,id),4),show(bounds(F,22,id),4));
 // Enclose the logarithm at the contact, not just the minimizing cell.
 let cell=id;const T=10n**210n, Fm=T/U, Rv=P.map((a,i)=>((i===0?2n*U:0n)-a)*Fm/2n);
 function value(a,j,n){const t=BigInt(j)*T/(1n<<BigInt(n));return a.reduceRight((y,r)=>fl(y*t,T)+r,0n)}
 const highD=D.map(c=>c*Fm); // floor errors <= number of coefficients on [0,1]
 for(let n=22;n<32;n++){
  const v=value(highD,2*cell+1,n+1);check(v>0n||v< -100n);
  cell=2*cell+(v<0n?1:0);
 }
 let f=Q.map(v=>v*Fm/2n),z=0n;
 for(let i=0;i<=16;i++){
  z+=value([0n,...f.map((a,k)=>fl(a,BigInt(k+1)))],2*cell+1,33);
  const g=Array(f.length+20).fill(0n);
  f.forEach((a,k)=>Rv.forEach((r,j)=>g[k+j]+=a*r));
  f=g.map(a=>{check(a%T===0n);return a/T});
 }
 // 8(.13)^17 + 8/2^33 + 20000/T < 1e-9
 const arg=add([fl(z*S,T),ce(z*S,T)],wide(dec(-1,9),dec(1,9)));check(norm(arg)<S);
 let ex=I(1);for(let i=17;i>0;i--)ex=add(1,div(mul(ex,arg),i));
 ex=add(ex,wide(dec(-1,15),dec(1,15)));
 console.log('ppm e-8',show(mul(ex,v),8));
 if(l===20430778){let a=prod(6,L,plus(g,prod(2,x))),t=dec(8775,4);
 let test=a.reduceRight((z,n)=>add(mul(z,t),div(n,U)),I(0));
 console.log('strict e-12',...[all(w,10),all(prod(2,A),10),all(a,10),test,all(gp,6),all(plus(prod(3,rho3),prod(-1,g,w)),6)].map(z=>show(z,12)));}
}
let pQ=0n;for(let i=0;i<64;i++)pQ+=high(0n,bounds(Q,6,i)[1]);
console.log('log upper e-6',ce(pQ*1000000n,64n*Pbound[0]).toString());
// Cosmic metric at a=1 after spatial rescaling. Orthonormal derivatives
// via Koszul in the noncoordinate frame. Test jet-polynomial coefficients
// by tensor-grid interpolation over H,H',H'',H''' (degrees <= 4,2,1,1).
const ids=[0,1,2,3],sum=f=>ids.reduce((v,i)=>v+f(i),0),sg=i=>i?1:-1;
const bracket=(i,j,k)=>(j===k&&i===0? -1:0)+(i===k&&j===0?1:0);
const C=(i,j,k)=>(bracket(i,j,k)-sg(i)*sg(k)*bracket(j,k,i)+sg(j)*sg(k)*bracket(k,i,j))/2;
let count=0;
for(let h=-2;h<=2;h++)for(let v=-1;v<=1;v++)for(let w=0;w<=1;w++)for(let j=0;j<=1;j++){
 const ric=(i,b)=>sum(a=>v*((a===0?C(b,i,a):0)-(b===0?C(a,i,a):0))+
 h*h*sum(d=>C(b,i,d)*C(a,d,a)-C(a,i,d)*C(b,d,a)-bracket(a,b,d)*C(d,i,a)));
 const tr=f=>sum(i=>sg(i)*f(i,i)),R=tr(ric);check(R===6*v+12*h*h);
 const R1=6*w+24*h*v,R2=6*j+24*(v*v+h*w);
 const Hess=(i,k)=>(i+k===0?R2:0)-C(i,k,0)*h*R1;
 const RR=(i,k)=>sum(m=>sg(m)*ric(i,m)*ric(m,k));
 for(const i of ids)for(const k of ids){const g=i===k?sg(i):0,r=ric(i,k),
 G=r-R*g/2,A=(2*Hess(i,k)-2*g*tr(Hess)+g*R*R/2-2*R*r)/6,
 B=RR(i,k)-2*R*r/3+g*(R*R/4-tr(RR)/2);
 const test=(u,d,n)=>check(u===(i!==k?0:i? n-d:d));
 test(G,3*h*h,-2*v);test(A,3*(v*v-6*h*h*v-2*h*w),12*v*v+6*h*w+2*j);
 test(B,-3*h**4,4*h*h*v);count+=3;
 }
 for(let a of [-1,1])for(let b of [-1,1]){
 let N=-2*v+4*b*h*h*v+a*(12*v*v+6*h*w+2*j),d=-h*h+b*h**4-a*(v*v-6*h*h*v-2*h*w);
 check(-2*h*v+4*b*h**3*v+a*(12*h*v*v+6*h*h*w+2*h*j)===h*N);
 check(2*h*(3*a*(w+3*h*v)-3*h+2*b*h**3)===3*a*v*v+3*d-3*h*h+b*h**4);
 check(2*(a*(j+3*v*v+3*h*w)-v+2*b*h*h*v)===N-6*a*v*v);
 }
}
console.log('tensor entries and forced identities',count,'OK');
```

Observed:

```text
ceil residual, entry error, defect (e-18) 5717 837820998 35480605258
c e-12, w e-6, bend and end e-4 1987759059875..1987759059901 179964..179965 178608..195963 8552..9431
v10 1381077 364448 236573 598841502 832090397 1007466995 893075265 11300934
v10 1607518 667775 359662 64116 139737 156101 111988 6164
v10 1586362 697965 13415 182428 148187994 271809454 323899893 233662656
old end e-10 -1207503..-1207502
journal 1381080 364449 236566 598806665 832048336 1007415146 893009679 11215425
journal 1586364 697966 13408 106186 148102343 271712894 323790596 233538384
two f and gains e-6 619963..619964 337413..337414 225047..225048 33618..33619
III 14 3429329 1746866340..1746866471 51275 97470 5750028..5750096
ppm e-8 1901277724..1901277870
III 14 3429325 15364256..15364294 22871 97459 5749697..5749765
ppm e-8 16722359..16722400
strict e-12 38650..1583973312639 176770..6914839462537 2144301272369..2479749489755 2479749467029..2479749467030 -2320633380504..-1600929000000 1582385550000..1875434548730
log upper e-6 100362
tensor entries and forced identities 2880 OK
```
