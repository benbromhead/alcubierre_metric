<!-- review: physics 007069c10aa8f58df959d9dc93c75696ef1fc96648dd6b59fe0810028385ed12 -->
# R19 v11 · Independent physics review

**FRWPhysicsXI · GPT-6.3 Astra · agent review. Verdict: retain the scoped mathematical physics; HOLD submission.** [Manuscript](frw-classification.md), 194462 bytes, SHA-256 `007069c10aa8f58df959d9dc93c75696ef1fc96648dd6b59fe0810028385ed12`. References and line numbers refer to this revision. I inspected exported sources, not a live proof workspace. I ran only my own calculation. This is neither human review nor comparator replay.

## Abstract

Under the prescribed unreduced law, conditional I and global-sign II survive, as does the additional complete-flat exclusion $261/127<c_{\rm flat}<2.47975$. This is not a small-correction counterexample. A smooth positive drive from zero rate jets can make both variation ratios at most $.08$ at $A=1.2\cdot10^{13}$; weak drives instead approach the zero-residual orbit after translation, except that a unit spike can give $D_2\to[5/2,19/6]$ at $(1,9/4)$. The two lower-vector tests have positive assigned integrals but lose the remaining positive action derivative. **Separately**, the proposed six-field calculation passes its two *whole-line* tests: at $K=12$ I get $f_g\ge169/17900$ yet $\inf F<-3.68$, $A>26.8$, and a strictly **negative** integral for the same source weighted by $f_g^{-2}$. This last diagnostic is my additional analytical check, not a v11 claim. No state, perturbative control or stability for this list follows.

## 1. Findings and evidence boundary

* **R19v11P1 · physical qualification, L1117–1203 and separate E1–3.** Preserve the distinction between the three couplings, and name the measure if the six-field result is ever included. Whole-line positivity in the chart affine measure coexists with negative weighted source, negative total, failed pointwise NEC, and failed all-past test. I would add the short identity in §3 to any application. No conflict with the sign-change theorem.
* **R19v11P2 · matter and weak limit, L312–388.** The revised claims survive for prescribed sums. Do not read “weak” as a small perturbation in a fixed matter model, or “approaches A” as convergence of all curvature derivatives, observer-independent integrals or a uniform relative scale-factor estimate. For example, the late logarithmic scale slope is strictly *larger* than A's for every nonzero input, so the scale ratio to translated A is unbounded on that end. The text correctly restricts scale convergence to compact sets. I would repeat “on the same full flat model, fixed $\alpha,\beta>0$, $a(0)=1$” explicitly at L11 rather than rely on paragraph inheritance from L7–9. For example at $\alpha=0$ a zero first jet already forces $N(0)=0$; the prescribed-input assertion is not pair-free.
* **R19v11P3 · release conditions, L852–874, 1205–1301.** Require independent clean replay and historical records, authenticated missing editions, reconciliation of the separate same-digest correctness report, and a **human specialist in quantum field theory on curved spacetime before submission**, including propagation on the continued geometry, subtraction, stress fluctuations, action allocation and branch/validity checks. No sign-off from the existence of a previous pair. A gap or dispute keeps the hold.

I checked the original [requests](frw-classification.review.md) `4eb767a99628`, [002](../../logs/002-six-draft-review.md) `4003a69e8c58` and [003](../../logs/003-review-requests.md) `f7b883ed0645`. The original-project manuscript was **v10** `cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad`, matching public v10. [Report 19](frw-classification.review19.md) `1ee3629e7887`, [20](frw-classification.review20.md) `cf12b561ea4d` and [closeout](../../logs/20270101T130003Z.md) `22c44cff4b48` concern that earlier revision. Jan 1 UTC journal inputs (SHA-256 prefixes, also compared with original project): [14](../../logs/20270101T140003Z.md) `a41b855f84c3`, [15](../../logs/20270101T150003Z.md) `59afba69ec97`, [17](../../logs/20270101T170003Z.md) `d5fc92bbbf6a`, [18](../../logs/20270101T180003Z.md) `cd16cf824021`, [19](../../logs/20270101T190003Z.md) `aa85e241da35`, [20](../../logs/20270101T200003Z.md) `20ce28d3d399`, [21](../../logs/20270101T210003Z.md) `b1ded23d146d` (first 11288 bytes `a94fa5d8f4ec`, **plus** correction L319), [22](../../logs/20270101T220003Z.md) `96589e6e95c7`. I used **only the first 5015 bytes** of [Jan 2, 04 UTC](../../logs/20270102T040003Z.md), SHA-256 `841537fc52dad47a5ca4f605a97efd83aae1d51c2cc803d89c90f63bce85918d`, for R19v11E1–3 / A08a.41j–l. Those candidates are attributed to the review lead, not the paper or a formal root.

| Symbols | Meaning in this report |
|---|---|
| $G,T^Q,D,Q_1,Q_3,T_c$ | Einstein total, prescribed curvature model, residual, model box and Euler terms, assigned $Q_3+cQ_1$ |
| $a,t,k,H,X,Y,U,R$ | Scale, cosmic time, spatial curvature, log rate, $H^2+k/a^2$, $\dot H-k/a^2$, $Y+2X$, scalar curvature |
| $\epsilon,\alpha,\beta,\rho,p,N$ | Normal sign, cosmic-side coefficients, cosmic residual density, pressure and sum |
| $f,F,f_g,c,q$ | $1-2\alpha U$, $f-2\beta X$, remaining gravitational derivative, assigned box multiplier, $-c/K^2$ |
| $\eta,\ell,l,\mathcal I,b,x,\Omega,Q$ | Conformal time, chart affine parameter and tangent, total integral, wall scale, inverse scale and two quantities of (5) |
| $A,D_j,\ell_P,G_{\rm N},\kappa$ | Joint amplitude, normal variation tests on first length, Planck length, Newton constant, full matter action coefficient |
| $d_N,E_N,h_N,H_+,m_N,C_N,\lambda_N,s_N$ | Minus third residual density, forced energy, terminal outward rate, upper barrier, side mass, weighted mass, growth rate, delay |
| $L_N,y_N,u_N,g_N,P_{\rm pk}$ | Slow width, scaled tangent, squared fraction; translated A third rate derivative times $\alpha$ and limiting drive height |
| $K,y,s,S,W,Y_*,R_*,R_{\rm line}$ | On A: $\sqrt{\beta/\alpha}$, $\sqrt\beta H$, derivative in $t/\sqrt\alpha$, $s^2/y$, reciprocal scale, first peak height, maximal past and whole Euler shares |
| $h_\circ,v_\circ,M_j,\theta,w$ | On A: $\sqrt\alpha H$, its log-scale derivative, exponential moments of that rate, $H/a$, affine log derivative of $f_g$ |
| $T_0,k_m,K_0,h_0,v_0,y_0,q_m,t_m,n_m,P_m,p_m,\mathcal J_m,s_m,g_m,V_m$ | L397–457 budget, ratio and cap, two normalized jets, reciprocal $f$ variable, band coordinate, excess, normalized squared rate, cubic adjustment and parameters, log slope, integrating factor, modified expansion |
| $h,\nu_b,y_b,g_b,r_b,w_b,C_r,\phi,V$ | Bounce limiting rate, reciprocal exponent, squared rate fraction, speed, normalized density, reduced sum, transferred radiation constant, absorbed canonical scalar and potential |
| $\sigma,K_q,\xi,\chi,C\Xi$ | Round frequency, row constant, squared hyperbolic tangent, pre-reversal $\beta/\lvert\alpha\rvert$, central-test product of (6) |

## 2. From the metric to the two different implications

For $\epsilon\,dn^2+a^2\gamma_{-\epsilon k}$ the mixed connections are $-\epsilon H g_{ij},H\delta^i_j$. The normal and tangential sectional curvatures are $-\epsilon(\dot H+H^2),-\epsilon X$. Summing incident planes gives mixed Ricci $-\epsilon(3X+3Y,3X+Y)$ with multiplicities $1,3$, scalar $-6\epsilon U$ and Schouten metric coefficient $-\epsilon X/2$. A difference of two rank-one remainders cannot have rank four. This fixes the coefficient without differentiating witnesses; the corresponding Ricci eigenvalue is twice that coefficient plus $R/6$. The mixed Hessian of $R$ is $-6(\ddot U,H\dot U)$. Writing $\mathcal R$ for mixed Ricci, $I_4$ for the identity, the tensors are
$$
 H^{(1)}=2\nabla^2R-2(\Box R)I_4+R^2 I_4/2-2R\mathcal R,\qquad
 H^{(3)}=\mathcal R^2-2R\mathcal R/3-\operatorname{tr}(\mathcal R^2)I_4/2+R^2I_4/4.
$$
With actual pair $(-\epsilon\alpha,-\epsilon\beta)$, $T^Q=\epsilon(\alpha H^{(1)}/6+\beta H^{(3)})$. Substitution in $D=G-T^Q$ makes the two tensor polynomials give mixed residual $\epsilon(\rho,\rho-N)$, where
$$
 \rho/3=X-\beta X^2+\alpha(YU-2H\dot U),\qquad N=-2YF+2\alpha(\ddot U-H\dot U).
$$
Only $f$ is differentiated. With $\dot X=2HY$, $\dot U=\dot Y+4HY$ the divergence vanishes including at a turn, by $\dot\rho+3HN=0$ and fiber symmetry. §8 checks both signs. In absence of a realization this is a **residual**, not a matter stress derived from an action.

**R19a/a.1.** I needs $\alpha>0$ and both $F>0,N\ge0$ **only when** $Y>0$. Orient $\dot U/a\ge0$ at a positive point; strict increase on that component keeps $a^4Y$ bounded below there. Persistent $U<0$ would give $0<\mathrm{const}\le a^4Y<-2ka^2$, forcing a scale floor and eventually positive $U$. Then $\ddot a\ge aY/2$ forces expansion, and the two barriers of §2 force $a^{-1/3}$ through zero in finite time. No global sign follows. II instead differentiates the two brackets by $\partial_t-3H$ before imposing any signs. **Global residual NEC** and $\beta+9\alpha\le0$ give $\dot\Omega\le-6x^3 H^2$. Hence constancy implies zero rate; constancy is not a premise-free conclusion. With $H=-t^3,(\alpha,\beta)=(1,-9)$ I is vacuous but $(N,\dot\Omega/x^3)=(-12,12),(246,-252)$ at zero and one. At zero coefficients $2+\sin t$ shows global NEC is not necessary, constant positive rate shows nonconstancy, and $-1$ permits increasing $Q$.

**Ends are a separate argument.** The time equation gives constant nonzero $a\,dt/d\ell$, with $d\ell=a\,dt$ in the chosen orientation and normalization. With $Y\le0$, nonzero flat rate loses an affine tail. For negative curvature orient to expansion; $X$ monotonic to the past gives $\dot a^2\ge-k/2$ eventually, impossible. On the full sphere a line requires conformal duration at most $\pi$ and convexity of $1/(a\cos\eta)$ in $\tan\eta$ forces the cosine by infinite cosmic time at both ends. None follows just by assuming an integral exists.

In the unrestricted flat wedge proof, orient nonzero $\Omega$ uniformly negative toward the future. Bump means of $a^3\Omega$ going to zero are incompatible with a positive scale floor. Positive first coefficient precludes sustained nonnegative rate by summable doublings of $a^3$; on eventual contraction increasing density and the upper limit from near-minima of $-H$ yield the integrated bound. Negative first coefficient gives the monotone primitive with derivative $N-6\alpha\dot H^2$. Its finite-limit case uses connected clusters; in the divergent case the positive-set log has zero crossings, not a boundary cost for every component. The two pointwise affine tail estimates use the same fixed cutoff and cover switching. At zero first coefficient clip to small rates. This supports universal staticity for NEC at $\alpha=0$ or $\beta+9\alpha\le0$; WEC/DEC add negative $\alpha$ by the density bound on $\beta H^2$ when $\beta>0$. Outside, large-rate powers approach reciprocal exponent three from the appropriate side for NEC. For DEC use the dominant gap for negative ratios above $-9$, the zero-coupling half power at zero ratio, and A at positive ratios. The latter has **zero** residual, not a nonzero positive matter density.

**R19b.** Smooth positive whole-axis scale, **full Euclidean slices**, $\beta=0$, **global** $f>0,N\ge0$, and one nonzero two-sided complete null geodesic give both divergent affine tails for *all* null geodesics. Straight conformal projections minimize, giving a line; the conformal speed bound gives Cauchy slices. Weight $-\log f$ at synthetic dimension five (excess one) cancels the gradient square and gives $D_{ll}/f$; otherwise there is an uncontrolled $2\beta X R_{ll}/f$. Positivity alone does not imply divergence of $\int f\,d\ell$. Directly, for $Z_f=2H/a+\partial_\ell\log f$ one gets $\partial_\ell Z_f\le-Z_f^2/3$ with nonpositive terms $-N/(a^2 f),-2(H/a)^2,-(\partial_\ell\log f)^2$. Both complete ends force zero, hence staticity; no hypersurface constructed. [24] gives one with constant weight along its generators, which here sample all cosmic times. Its forward reciprocal derivative bound $\ge1/3$ becomes $\le-1/3$ in backward distance, yielding the stated $-3/r$ support bound at distance $r$. Use modified expansion in *both* reciprocal formulas. Do not reverse this backward sign or import the conclusion into I or a cut.

## 3. Expanding A, first peaks and the separate six-field proposal

On A in the first clock $t/\sqrt\alpha$, $\sqrt y$ has potential $(y^3-3y)/24$ and damping $3y/K$. Strict energy loss between different visits traps the outgoing saddle arm in a compact positive well after any finite time. The only invariant late set of constant energy is the unit equilibrium. Strict expansion turns zero density into $D=0$ by conservation. With $a(-\infty)=1$, exponential past rate decay and exponential future scale growth remove both $H/a$ endpoints. Hence $\mathcal I=-2\int H^2dt/a<0$, absolutely convergent. The original sextic, not just the logistic orbit, is in [25]. Neither $\sqrt y$ nor their oscillator coordinate is a canonical reconstruction of the residual.

At each height the greatest absolute speed is on first rise. The squared-velocity comparison in L1058–1073 bounds $v_\circ$ from below by $1-\max(3/2,K)h_\circ$ while positive, and from above by $1-Kh_\circ$ for $K\le3/2$. The integrating factor vanishes linearly at zero. The upper estimate forbids finite arrival; above the seam focus rotation of limiting angular speed $\sqrt{1-9/(4K^2)}$ yields an actual first peak above one. The speed maximum and quarter-height test with drag retained give $D_1\ge\sqrt3/8-1/16>.154$; the one-third test at small ratios and maximum test above the seam give $D_2\ge1/8$ and $\ge1/2$ respectively. For $K\ge10$, $2(\sqrt2/3-9/40)/\sqrt3>.2845$ applies. At $K=3/2$ the ratios are $2/(3\sqrt3),1/2$, $A=16/3$, $\inf F=-25/9$. For $K\le3/2$ the endpoint bounds $A\ge\max(3,12/K^2),\inf F\le-1-4/K^2$ are exact by the increasing rate envelopes. At $K=1$ the reciprocal-scale bounds integrate to $.8<-\sqrt\alpha\,\mathcal I<1$. At $K\le1/60$ both second-length ratios can pass but $A\ge43200$.

The log scale remains a clock through turns. With normalized measure $e^{-\log a}d\log a$, integrate derivatives of $2h_\circ^2 v_\circ$ and $h_\circ v_\circ^2$. Weighted primitives vanish at both ends; with $B_\circ=\langle h_\circ v_\circ^2\rangle$ this gives $(K^2+8/3)M_3=M_1+3B_\circ$, $7B_\circ=M_1-K^2M_3/3$. Thus $M_3/M_1=15/(12K^2+28)$. By parts the Euler integral is $-(4\beta/3)\int H^4dt/a$, so $R_{\rm line}=5K^2/(6K^2+14)$. Both box and Euler integrals are negative. For past portions keep the finite boundary: $\int W\,dy,\int 2y^2W\,dy$ are positive by parts but their common prefactor is **negative** $-2/\sqrt\beta$. Their ratio increases on the rise. Negative covariance with the decreasing weight gives $R_*<2Y_*^2/3$, hence the cubic $2y^3/3-R_*y$ has its unique maximum at $Y_*$. Subtract that maximum before integrating by parts from the first peak: nonpositive endpoint and strictly negative bulk, even at infinity. No later oriented piece is being treated as a positive measure.

The far-past ratio demands $c\le0$ for every past integral nonnegative, then exactly $R_*<1$, $c\le-R_* /(1-R_*)$. §8 gives $R_*$ in $[.533637,.534341]$ and $[.740408,.741056]$ for $K=2,3$, below $36/67$ and above $81/112$. The assigned lower-vector fractions are $-14/589,-117/527$ of the negative total, so both whole-line integrals pass. But the remaining action $R-(1-c)\alpha R^2/6$ has derivative $f_g=1-(1-c)\alpha R/3$ starting at one and ending at $-36/31,-169/279$. More generally whole-line passage alone forces the late sign negative below $K^2=14$. Beyond that, subtraction of the rising $S$ equations gives positive forcing and an integrable linear coefficient up to the earlier peak, so the larger $K$ gives higher peak and increasing ratio of weights. Covariance increases $R_*$. At any passing finite peak $f_g\le1-4Y_*^2/[K^2(1-R_*)]$. Through four use $16(.261)<4(1.15)^2$ by the row at three, up to five use $25(.1)<4$, thereafter $R_*>1$. The sign obstruction is for **every past** portion, not every whole-line pass.

### A08a.41j–l · not in v11

**R19v11E1.** Hold the field assignment fixed, tune only the compensating gravity coefficient, no other load. The source fraction is $K^2[5-q(K^2+14)]/(6K^2+14)$, so $q\ge5/(K^2+14)$ is necessary. For $K^2\ge14$ the supersolution $y(1-3y/(2K))^2$ for $S_y=1-y^2-6\sqrt{yS}/K$ has excess $(1-9/(4K^2))y^2$. Comparison by positive part and integration of the resulting upper speed give $s(1)^2\ge2/3-3/K+3/K^2$. Subtracting $(407/500-2/K)^2$ leaves a concave quadratic in $1/K$, positive at zero and $67/250>1/\sqrt{14}$ (§8). Thus $s(1)+2/K>407/500$. For $q\ge1/17$, $1/K+K\max(1/17,5/(K^2+14))$ decreases to $\sqrt{71}$ in argument and increases afterwards. Its minimum $88/(17\sqrt{71})$ makes $1-2(1/K+qK)(s+2y^2/K)<0$ already at one. This excludes boundary equality too. Any joint pass therefore needs **$K^2>71$**, and its terminal $1-4(1/K^2+q)$ is strictly positive. With positivity at finite times this gives a uniform floor.

**R19v11E2.** At $K=12,q=6/179$, $S\le y-y^3/3$ gives $y\le\sqrt3$ and $s+y^2/6\le\sqrt{2/3}+1/6$ to height one. The lower trial $y(1-y/2)^2$ has slack $3y(1-y)/2$, so damping has cost at least $1/6$ by one. Thereafter $s^2\le y^2-y^4/3-y/6$. Subtract this upper bound from $(51/50-y^2/6)^2$: the second derivative is $13y^2/3-2(1+17/50)>0$ on $[1,2]$; the tangent at $4/3$ increases and is positive at one (§8). The square root is positive. By energy loss $|s|+y^2/6\le51/50$ throughout, giving $f_g\ge169/17900$. The assigned fraction is $-3816/78581$, strict passage. But $R_*>1$; $Q_1$ has zero contraction at $y^2=1/2$ and $Q_3$ there equals the negative total contraction. Pointwise NEC still fails.

**R19v11E3.** In (11)'s two dictionaries one needs a vector and the lower prescription. For at most six fields the numerator of $q$ is then positive; replacing scalars by Majoranas and filling unused places with Majoranas decreases it and increases the denominator. Two vectors already give $q\ge24/146$ even with four Majoranas. The runner-up, one scalar, four Majoranas and one vector, gives $1/17$. §8 enumerates the independent triples. Only **five Majoranas and one vector** work at minimum count. This is not a Dirac-count or scheme-independent result. In units $\ell_P^2/(360\pi)$, field pair $(-3,179/2)$, net first coefficient $179/288$, remaining first coefficient $1043/288$. The late $H^2\ell_P^2=720\pi/179\simeq12.63657$. At one, $s\ge\sqrt7/4$ gives $A\ge3(1+3\sqrt7)>26.8$ from the time eigenvalue. The upper speed bound gives $A\le36.72$ (spatial product at most $12.24+3$, scalar at most $.51$), $f\ge.83$ and $F\ge-5.17$. The enclosed peak height $Y_*\ge45588/30000$ gives $\inf F\le-828565273/225000000<-3.68$. Both derivative cuts fail by the $K\ge10$ bounds. Not a small-effect branch.

**P1 · additional analytical check.** For any joint pass above, primes here mean chart affine derivatives. Set $w=(\log f_g)'$, $\theta=H/a$. Since $T_c(l,l)=f_g G_{ll}-f_g''$ and $G_{ll}=-2(\theta'+\theta^2)$,
$$
 \frac{T_c(l,l)}{f_g^2}=-\left(\frac{2\theta+w}{f_g}\right)'-\frac{(2\theta+w)^2+3w^2}{2f_g}.
$$
On A, bounded rate jets with past exponential decay, future exponential growth of $a$ and the floor remove the derivative boundary and ensure absolute integrability. Strict expansion makes the weighted integral strictly negative. Equivalently under $\widetilde g=f_g g$, $d\widetilde\ell=f_g d\ell$, the assigned covariant source **algebraically** scaled to $T_c/f_g$ has this integral. This is not a transformation rule for a freshly renormalized quantum state. Even a positive assignment integral with $f_g>0$ does not remove this focusing obstruction.

## 4. Prescribed forcing, weak pulses and oscillation tests

**L312–349.** Restrict to the outward side *before* finding the first positive input; the support of $e^{t-1/t^2}$ for $t<0$, extended by zero, touches the future axis but leaves it static. On the past side use $-H(-t)$ and $N(-t)$. Empty positive set gives infinite onset and a static side. The regular equation
$$
 \partial_t^3 H+3H\ddot H+(6\dot H-1/\alpha+2\beta H^2/\alpha)\dot H=N/(2\alpha)
$$
for the rate (first term its third derivative, not a tensor) has $H'''(0)=N(0)/(2\alpha)$. Freezing the coefficients of the second-order equation for $\dot H$ along a solution gives a displacement kernel with initially positive derivative, so the convolution is positive just after onset even for intermittent contact. Then $H>0$ and $d_N'=HN$ makes $d_N>0$. A further zero of $H$ would give $d_N=-\alpha\dot H^2$. Direct elimination yields
$$
 E_N=\alpha(\ddot H+3H\dot H)-H+2\beta H^3/3,
 \quad 2HE_N=\alpha\dot H^2+d_N-H^2+\beta H^4/3,
 \quad \dot E_N=N/2-3\alpha\dot H^2.
$$
Use the first formula at rest. The upper energy bound $m_N/2$ gives a cubic ceiling $H_+$ and $\alpha\dot H^2+d_N\le H(m_N+H)$. Hence the late rate has a floor, and the energy and first two derivatives are bounded. This excludes finite escape. The energy has a limit and $\dot H\in L^2$ tends to zero by bounded second derivative, without assuming $N\to0$. The connected rate cluster set lies in a finite polynomial level set. Thus $\ddot H$ also has a limit, necessarily zero, and $\beta h_N^4-h_N^2=d_{N,\infty}>0$. Consequently $A>3$ and
$$
 1-2\sqrt{\alpha H_+(m_N+H_+)}-(4\alpha+2\beta)H_+^2\le\inf F<-1-4\alpha/\beta
$$
on that side. $D_1$ is finite, $D_2$ finite exactly for bounded input; disjoint smooth bumps at integers of height $i$ and width $i^{-4}$ give a countertest. The total integral is negative, residual strictly positive, model still more negative; all absolutely convergent. No finite-time launch of A occurs at zero forcing. A delayed nonzero drive cannot come from a smooth autonomous canonical scalar at rest throughout a preceding static interval: the scalar would stay at a critical point by uniqueness.

**L350–365.** For $\alpha=\beta$, $y_N=L_N\tanh(t/(L_N\sqrt\alpha))$, $u_N=y_N^2/L_N^2$, $\sqrt\alpha H=y_N^3$, the forcing divided by $6(1-u_N)/\alpha$ is
$$
 2(1-9u_N+10u_N^2)-y_N^2+6y_N^4(4-5u_N)+2y_N^8.
$$
Up to $u_N=1/2$ this dominates $2-1.5y_N^2+9y_N^4>0$ for $L_N\ge6$; above, $y_N^2\ge18$ suffices. Thus strictly positive, smooth, integrable and not delayed. The first derivative of the scaled rate peaks at $3L_N^2/4$ and absolute second and third derivatives are bounded by $6L_N,12$. Since $3y_N^2(1-u_N)+y_N^6\le L_N^6$, both limiting ends saturate $A=12L_N^6$, $\inf F=1-6L_N^6$. At 100 both variations pass on both lengths. The positive analytic periodic field derivative in the angle, not the field itself, gives an invertible primitive and single-valued negative potential. This construction changes the potential with the profile. Matching $n_s$ scalars would give $\ell_P^2\sup R=4320\pi L_N^6/n_s$ before any state or validity check.

**L367–388, v10E1–4.** For fixed positive coefficients the retarded kernel is $(\cosh(\lambda_N(t-r))-1)/2$ with $\lambda_N=1/\sqrt\alpha$. It has growing weight $C_N=\int e^{-\lambda_N r}N(r)dr/4$. For all three entries the omitted growing tail, constant and decaying pieces are $O(m_N)$; separately the truncated solution is $O(C_N e^{\lambda_N t})$. Never divide an unweighted quadratic error by possibly exponentially small $C_N$. Quadratic nonlinear convolution against the propagator gives $O((C_N e^{\lambda_N t})^2)$ up to a fixed small threshold by bootstrap. Subtracting the forcing primitive in the third entry restores compactness even with height spikes. With $s_N=\log(h_*/C_N)/\lambda_N$ for fixed reference rate $h_*>0$, the backward difference of two limiting triples is quadratic in the growing amplitude, gaining one exponential over the forward amplification. This fixes A's phase uniquely. Local continuous dependence with integrable forcing then suffices on later compact intervals. On the late tail $E_N(t)\le E_N(s_N+L')+m_N/2$, not monotonicity. Send mass to zero then the cutoff $L'$ to infinity. The strict cubic minimum traps the rate and speed; the regular expression traps the next derivative. This gives uniform translated convergence through two rate derivatives, side $A,\inf F,D_1$, but scale only locally. The early integrated cost is $O(e^{-2\lambda_N L'})$; the late cost is bounded by $2\sup H/a(s_N+L')$. At unit frequency at zero one active side contributes one limiting A integral and two contribute two with separate shifts. Residual cost is at most $m_N$ per side. Alternating activity or a moving observer can change the answer.

The background $g_N=\alpha H_A'''$ converges in the sense $\alpha H'''-N/2=g_N(t-s_N)+o(1)$ uniformly. Vanishing mass leaves points of vanishing drive in every fixed translated interval. Near-supremum inputs give the second lower probe. Thus at fixed limiting peak $P_{\rm pk}>0$ the endpoints of the limiting $D_2$ range are $\max(\|g_N\|_\infty,P_{\rm pk}/2+\min g_N)$ and its max-background analogue, divided by $\|H_A'\|_\infty$. A trigger of mass $\delta$ in $(1,2)$ and height $O(\delta)$ followed by a peak of width $\delta^2$ at its shift plus fixed phase changes the weighted mass relatively by $O(\delta^2)$. The absolute maximum on the peak is controlled by the two drive endpoints; continuity of background fills the full range. At $(1,9/4)$, $H_A'=\operatorname{sech}^2(t/2)/6$ gives background extrema $-1/12,1/36$. A unit peak permits $[5/2,19/6]$ versus $1/2$ on A. This is not convergence in a norm controlling the whole local stress pointwise. In fact even at fixed positive height $1/6$ a spike at the background minimum leaves the limiting norm $D_2=1/2$ unchanged, while the sup difference of the scaled third derivatives tends to $1/12$. More generally a bounded peak tending to a positive number with vanishing mass forces $\|N'\|_\infty\to\infty$: integrate the one-sided triangle from a near-maximum toward the infinite end. The bounded triple and bounded drive control the third derivative, so differentiating the regular equation gives $\alpha H^{(4)}=N'/2+O(1)$. Higher variation need not be mild even when a listed norm is unchanged.

### Amplitude versus variation

$A$ is the joint supremum of $\lvert\alpha R\rvert$ and the absolute real Ricci products. $D_j=\lvert\alpha\rvert^{j/2}\|\partial_n^jY\|_\infty/\|Y\|_\infty$ uses the comoving or wall normal, zero for identically zero $Y$, undefined at infinite denominator. On the other active ruler multiply by $\lvert\beta/\alpha\rvert^{j/2}$; inactive is not slow. I tested $A\le9/11$ and both ratios $\le.1$ simultaneously, not as a physical validity criterion.

**L390–459, v10E5–8.** Whole-axis Riccati comparison gives $12|\alpha|H^2,3|\beta|H^2\le A$ and $F\ge1-A$ in flat space. Nonpositive first coefficient uses the bounded-rate primitive through $9/2$ for positive second; positive first and nonpositive second use I below three. For both positive, differentiation of $H^3P_m$ contributes $H^2\dot H(3P_m-2\mathcal J_m n_m)$ without division at zero. Thus the coefficient multiplying $-T_0v_0$ is $1+3P_m-2\mathcal J_m n_m$. I obtain the mixed matrix entry $s_m[2-T_0h_0(1-P_m)]/2-1$. For $k_m>1$ use $K_0=1$ to **bound**, not replace, the identity when the bracket is nonnegative; otherwise $y_0<1/(1+T_0)$ suffices. The slope depends only on $f$ at fixed pair. Integrate $s_m/f$ for $\log g_m$; off range clip **$y_0t_m$**, not $t_m$ (otherwise at $k_m=1,p_m=.26$ the inverse slope can vanish above $y_0=1$). The attained product lies in $[0,q_m]$. Since the speed coefficient is positive, the upper speed is the worst case; the Schur complement is concave in $y_0$ by the nonnegative multiple of a negative quadratic over a positive affine function. At zero it is two. §8 reproduces the other-edge controls and pivot bounds on all five bands, by exact inverse collocation, including the least fourth-band control $58433236457/6400000000000$. Low-band endpoints $3/4,839/4096$. Strict margins on finitely many compact ranges persist under a common increase of $T_0$; bounded $g_m^{\pm1}$ gives a strict Riccati inequality for $V_m$ on both complete ends. This proves **strict** $c_{\rm flat}>261/127$, not an attained optimizer. It subsumes the intermediate .18k/.18n perturbation bounds and .18o/.18p; I also recover both earlier single middle-band minima. The $189/95$ obstruction is to the constant multiplier, not all dynamics. No loaded, nonflat or shortened-domain transfer.

Static flat, static round and de Sitter have $(A,\inf F)=(0,1)$, $(\max(6|\alpha|,2|\beta|)/a^2,1-2(\alpha+\beta)/a^2)$ and $(h^2\max(12|\alpha|,3|\beta|),1-(4\alpha+2\beta)h^2)$ with zero variation. The short $H=t$ test gives $9/4,1/4$ and zero variations; cubic control unbounded amplitude, $\inf F=1$, undefined ratios; zero pairs have no active length. Powers give
$$
 A=h^2\max(6|\alpha|\max(2,\nu_b),3|\beta|\max(1,\nu_b)),\quad
 \inf F=1-h^2\max(2\alpha\nu_b,4\alpha+2\beta),\quad
 (D_1,D_2)=(4d_b/(3\sqrt3),2d_b^2),\quad d_b=\nu_b h\sqrt{|\alpha|}.
$$
Half and two-thirds cost $3,8/3$ with infima $0,-8/9$, $D_1=4/(3\sqrt3),4/(3\sqrt6)$ and $D_2=2,1$; strict large-rate powers fail both cuts. The fixed-ratio asymptotic in L516–550 uses positive *signed* starts (reversal preserves speed, flips acceleration), sends the start down before the ratio limit and does not optimize the free-pair problem.

Original/.12/.15 speed costs before common scaling are $(2.4929,2.493),2.489523609375,2.4842169$, with $1-\inf F=1.753125,1.751371875,1.77436$, $D_1^2>.32,D_2\ge1.16$; all four products scale linearly. For III second I checked a separate scalar bound, time product $2.47974931813245$, spatial slope bound, strict reduced sum and dominant gap (§8). Hence $c_{\rm flat}<2.47975$, $\inf F=-.76230742$, $D_1^2>.31957,D_2>1.14429$. The central time product alone is not proof. At .30 the cost is $5.3946$, $-1.886\le\inf F<-1.645$, $D_1^2>.227,D_2>.746$. Higher second length worsens these. Simple end zeros and a unit scale floor give absolutely convergent negative lines. Minimizing coefficients at fixed feasible speed requires contact by compactness and common downward scaling; no general attainment follows.

## 5. Domains, stress and physical scales

**Round and wall.** $\int Y\,d\eta=\int ( (1/a)' +\tan\eta/a)^2d\eta>0$ on the five recipes (prime here in conformal time), while $\int FY\,d\eta\le0$ by the vanishing derivative boundaries. Thus $Y$ changes sign. Cauchy applied to (6) gives the final factor $3|\alpha||\mathcal I|/L$ in (7), with $L$ the conformal duration. §8 checks the paired endpoints, not independent rectangles. Minima $12(\chi-2)|\alpha|\sigma^2(1000/K_q)^2$ give $C\Xi(0)>27/5$ on the originals, $>5$ on the widening; row four fails the larger uniform bound. I recover $(\inf F,A,D_1,D_2)$ in $[.0065,.04)\times(1.8,2.1]\times(.24,\infty)\times(.15,\infty)$ and $[.01,.09)\times(2,2.3]\times(.30,\infty)\times(.37,\infty)$, with $\sup 2\beta X$ in $(1.06,1.20],(1.22,1.30]$. Both lengths fail, including the reversed walls. No half-floor example: if $CX>1/2$ and $F\ge1/2$, orient to expansion and $\dot H$ eventually dominates a positive multiple of $H^2$. The shifted-strip equality argument at $17/6$ under WEC or $51/2$ with $A\le9/11$ retains the strict interior term $|\alpha|/(2a^2)$; it is not the strict exported clause or a necessity result.

* Flat exponential loses past affine length but embeds in de Sitter. The short $H=t$ cut extends with the same $N=1$ but $F=1/2-t^2$ and density eventually turn negative. The cubic control has finite affine ends and divergent scalar. Compact flat quotients of A lose the line by infinite past conformal duration. Full Euclidean and spherical models here with scale floor have Cauchy slices by conformal speed. Conserved spatial momentum bounds both speeds at finite affine length, including for spacelike geodesics; compact sphere or bounded Euclidean displacement allows continuation.
* A hemisphere loses other rays at finite affine time and diamonds at the equator. The chosen ray has every segment shorter than $\pi$, realizing full round distance; a future absolutely continuous timelike-a.e. competitor has strictly shorter spatial length, impossible even after extension. Isotropy extends signs, not necessarily a single conformal chart.
* The sector line at Poincaré height $\sec\eta$ and time $\tan\eta$ is straight after conformal unwarping, with $d\ell=b\,ds_{\rm wall}$. A different ray in the central geodesic fiber escapes at finite $\int_1^\infty dy_{\rm wall}/y_{\rm wall}^2$; missing timelike edge at height zero separately breaks compact diamonds. In the unwrapped AdS fiber extension the selected path still realizes spherical distance in the conformal spatial metric. Signed parallel fiber norm bounds normal speed and bounded $b^{-2}$ controls reparametrization of complete quadric geodesics. Complete, still not globally hyperbolic because diamonds can approach the timelike edge. For the **all-geodesic complete extensions** a short geodesic to a boundary point in a convex normal neighborhood excludes a proper connected same-dimensional smooth isometric extension. Not from one line, nor a lower-regularity statement.

**Global NEC/WEC/DEC/SEC**, 0 fails somewhere, ? not established. For isotropy test $N$ and then $\rho,2\rho-N,3N-2\rho$ respectively. Put $B_g(d)=(1,[d\ge0],[d\ge0],[d\le0])$.

| Profile | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Static flat including zero drive |1111|1111|1111|
| Cosine or exponential |1110|$B_g(1-\beta h^2)$|$B_g(\beta)$|
| Einstein static, $d_s=(\alpha+\beta)/a^2$ |1111|first three iff $2d_s\le1$, SEC iff $d_s\le0$|all iff $d_s\ge0$|
| A including six-field geometry |0000|1111|0000|
| Nonzero smooth drive from rest |0000|1001|0000|
| Zero-sum powers, polynomial bounces, five closed rows |0000|1110|0000|
| Reversed walls |0000|1001|0000|
| Other NEC powers |0000|$1,[\beta h^2\le1],[\min(r_b-g_bw_b)\ge0],[\min(3g_bw_b-r_b)\ge0]$|0000|
| Outer Casimir tested under equal unreduced pair |1110|1110|1110|
| Short $H=t$ / same formula full |0000|1101 / 1001|0000|
| $H=-t^3$ |1100|0000|0000|
| Zero-pair cosh or sinusoidal rate |0000|0000|1111|
| I alone on whole axis |11??|????|????|

Total WEC under I uses exclusion of open curvature. For nonzero drive $\rho<0$ after onset but $3N-2\rho\ge0$. Round $\rho\ge1.9\sigma^2$, $2\rho-N\ge3\sigma^2$ and positive limiting density exclude SEC; wall density $p$ and pressures $(\rho,-p,-p)$ give negative density in the tails yet SEC sum $\rho-p$. For A, $T_c,Q_3$ and any nonzero multiple of $Q_1$ give 0000, zero multiple 1111. Unspecified quantum states give ????. Under residual NEC a negative total contraction implies $T^Q_{ll}\le G_{ll}<0$, not norm dominance.

**Reconstruction and transfer.** With strict positive sum use $\dot\phi=\sqrt N$, $V=\rho-N/2$. Conservation gives the scalar equation; for the round and polynomial examples invert the primitive of the positive periodic angular derivative through the field ends. Reverse potential on the wall. Divide field and potential by $\sqrt{8\pi G_{\rm N}}$ and $8\pi G_{\rm N}$ respectively; potential curvature in physical field units is unchanged. This realizes particular residuals, not the curvature model.

At fixed homogeneous isotropic trace the conserved difference is radiation. Adding $C_r/a^4$ to the model subtracts $4C_r/(3a^4)$ from the residual sum. Positive radiation 1111, negative 0000. Positive transfer fails on A, cosine and zero-sum powers immediately, and eventually on the original speed ($4.486h>4h$). For round $C_r\sigma^2\le10^{-7}$ suffices when nonnegative. For .12, .15 and III, L909–931 use the lower bounds on $a^4(1-y_b)$ of $4/5,4/5,3/5$; the tabulated products imply sufficient ppm of $h^2$: 150; 80,30,2,.2; 6,.075 respectively. §8 independently checks the product floors on .15 and second III. Allowed tabulated transfers give changed residual 1110, changed model and total 0000. Endpoint curvature in $h^2$ units is $p_e(3-p_e)$ for endpoint speed factor $p_e$, hence $1.697951$ versus 2; not a lower bound. At the *sampled* .15 and III points §8 recovers respectively $-5987301.888464$ at the smallest scale and $-22840382.4426$ at the second pair. Not spectra or extrema. At III saturation a smooth finite canonical collection at rest requires field jerk $-3H$ times acceleration, hence third sum derivative $-9H$ times second; the contact defect matters, not just nonnegativity. At .30 the $40/19$ term excludes a $C^3$ single-field extension under small positive transfer. I did not re-enclose every optimum or contact root.

For the small negative transfers $G,D$ and changed model are 0000, changed residual 1110; in the average-only example even the changed residual is 0000. The original flat model with products $A_f,B_\omega$ of L968 needs $A_f\le0,2A_f+B_\omega\le0$ for NEC, WEC/DEC add $B_\omega\ge0$, SEC needs both nonpositive. The original round model is 1111 only at zero pair, otherwise 0000 by the three-point test. Flat at maximum product $.001$ gives $A\le.003,\inf F\ge.9985$ and ratios $\le.0244,.002$; round gives $A<1.3\cdot10^{-5},\inf F\ge.999993$, ratios $\le.058,.00036$. These pass only with **changed** NEC. A signed scalar velocity can reverse at sharp round contact, unlike the strict-slack monotone limit with a cusp in the limiting potential. No negative-energy state follows. On the reduced outer Casimir solution, radiation is 1111 and cosmological term 1110. At $\beta h^2=10^{-8}$ the equal unreduced test gives $A=1.2\cdot10^{-7},\inf F>1-8\cdot10^{-8}$, ratios $\le.0004,2\cdot10^{-7}$, but $Y<0$, height above $\pi$ and no full-sphere line.

**Units and attribution.** $c_{\rm light}=\hbar=1$, $\ell_P^2=G_{\rm N}$, absorbed stress dimension length$^{-2}$, parameters length$^2$. Divide by $8\pi G_{\rm N}$ for physical stress. At unit frequency at the observation event multiply the displayed integral by $a_o/(8\pi G_{\rm N})$ (wall central $b(0)$ in place of $a_o$) for length$^{-3}$. In the full inverse-metric variation the matter action coefficient $\kappa$ of $\int\sqrt{-g}R^2$ contributes $2\kappa H^{(1)}$, trace $-12\kappa\Box R$, $\Delta\alpha=-96\pi G_{\rm N}\kappa$. Shifting the same local term oppositely in gravity leaves the metric equation unchanged but generally changes assigned stress and $f_g$. Changing the net first coefficient changes the equation itself.

In units $\ell_P^2/(360\pi)$ the field weights are $(1,1),(3,11/2),(-18,62)$ or $(12,62)$ for scalar, Majorana and vector. Dirac counts twice. The upper-to-lower vector move costs $1/(1152\pi^2)$ in this action convention. Static unit-sphere vector densities have weights 132 versus 222 in the common cylinder normalization, not a universal radiation addition. No positive ordinary list gives negative second coefficient, and an unshifted negative first needs $\chi\ge31/9>17/6$; the reversed wall pair is not such a list. At the round examples with 12 and 8 scalars respectively plus one lower vector, $\ell_P^2 R(0)$ is about 113.131 and 129.069 **per single list**, divided by identical-copy count. Fixed-speed polynomial scaling uses $h^2\ell_P^2=360\pi\beta h^2/(\text{total second weight})$; §8's scaled scalar mass products are about $-2708,-1693$ in the two indicated frequency normalizations. Multiplying the count can lower Planck curvature without lowering any coefficient-weighted diagnostic or proving a fluctuation bound.

**What actually follows from [27](https://arxiv.org/pdf/2112.15050v2).** On the zero-moment massless conformal branch with no cosmological load, $k_2=0,k_4=6/(8\pi G_{\rm N}),k_3=1/(240\pi^2),k_1=12(3c_3+c_4)+1/(480\pi^2)$. The clock at p.4 matters: $d\tau=dt/a$, and (19) uses cosmic dots. Multiply (21) by $-2/(k_4 a^2)$; the higher bracket after removing $a^2$ is $H\ddot H+3H^2\dot H-\dot H^2/2$. This recovers $\rho/3=0$ for $\alpha=k_1/k_4,\beta=k_3/(2k_4)$. Equation (19) is the trace, giving full equality by isotropy, not division by $H$. Use the nondegenerate $k_1\ne0$ constrained interval. In the switching proof take a genuinely earlier flat datum $t_i$, not the joined endpoint $t_f$ at which solution jets must match; uniqueness and propagation back are part of the argument. No arbitrary radiation constant, no positive state inferred merely by solving the trace. For identical centered products, fixed diagonal subtraction and additive expectations, auxiliary coupling $8\pi n_sG_{\rm N}$ rescales back only if the **same state** covers the entire continued solution. For scalar copies on $K=1$ this gives $\ell_P^2 H_\infty^2=360\pi/n_s$, $\ell_P^2\sup R=4320\pi/n_s$. This route does not provide the mixed vector/Majorana source, the wall boundary state or the forced residual. The high branch is not perturbatively connected at fixed macroscopic geometry; vacuum order reduction about zero curvature removes it.

## 6. Primary comparison ledger

Numbers match §7. Locations refer to the printed numbers or PDF leaves of the linked versions. I opened primary equations and theorem text, not just abstracts. A comparison is not an imported assumption. [21](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) is partial.

[1](https://arxiv.org/pdf/1707.09058v2) pp.2, 4, 15–16, 20, (1.1), Thm 1.6(i) and following remark, (4.5), (4.7), argument before (5.4): weighted splitting has the printed dimension exception, but the displayed reparametrization proof needs the divergent weighted parameter. Positivity is not a substitute; use [24](https://arxiv.org/pdf/2510.26675v1) or the direct homogeneous calculation.

[2](https://arxiv.org/pdf/gr-qc/9503020v1) pp.14–15 (25)–(27): positive action factor and horizon entropy/focusing calculation; a horizon generator under those hypotheses is not the unrestricted complete-null classification here.

[3](https://arxiv.org/pdf/2605.18965v2) pp.4–5 (2.6), Thm 1 (3.4)–(3.5): keep the liminf boundary argument and flat null normalization separate from an independently existing two-ended integral. [4](https://arxiv.org/pdf/2608.29556v4) p.11 §VI Thm 1: Bianchi I, convergence along the ray and transverse restriction to the kernel of the momentum covector at **each** time; no arbitrary-direction replacement. [5](https://arxiv.org/pdf/hep-th/0202094v3) p.16 Fig.6: square versus tall diagrams, not a proof for the cut.

[6](https://arxiv.org/pdf/gr-qc/0007021v2) p.11 Cor.1: compact Cauchy, global hyperbolicity, null completeness, convergence and genericity. De Sitter lacks genericity. [7](https://arxiv.org/pdf/gr-qc/0703131v1) p.3 Thm 1.2: four-dimensional globally hyperbolic vacuum, positive cosmological constant, asymptotically de Sitter with the prescribed ends and line between infinities. Conclusion an **open subset** containing a Cauchy surface, not unrestricted maximality. [8](https://arxiv.org/pdf/2106.09037v1) p.6 Thm 1: connected complete zero-null-curvature setting, bounded conformal log and differentiability assumptions; not a theorem about these incomplete patches.

[9](https://arxiv.org/pdf/hep-th/0602260v2) p.2 following (4): reverse potential and spatial sign in the domain-wall correspondence. [10](https://arxiv.org/pdf/0809.0005v2) pp.10,15,17 (10), (21)–(22), (24)–(25) and n.6: interval and Casimir comparison, no general fourth-order term. [11](https://arxiv.org/pdf/1211.4628v1) pp.4–5 (16)–(18) and counterterm discussion: elimination of the derivative term, not a universal sign or correction of conventions.

[12](https://arxiv.org/pdf/0712.2786v3) pp.9–11 (3.2), (3.4)–(3.9): Majorana counts and vector coefficients. [13](https://arxiv.org/pdf/hep-th/0010232v4) pp.7–8 (2.3)–(2.11), (2.13)–(2.16) and following paragraph: Dirac and both box schemes, Euclidean cylinder coefficient half their anomaly parameter. Match trace **and** cylinder together. [14](https://arxiv.org/pdf/2308.11040v1) pp.9,12,14–16 (2.13a,b), (3.2a–d), (4.1)–(4.6): same first, opposite third tensor compensated by its coefficient; upper vector prescription. The high root is not thereby the physically selected one.

[15](https://arxiv.org/pdf/gr-qc/9211002v1) pp.7,11,13–16 (2.3)–(2.5), (2.10)–(2.13), (3.5), (3.8), (3.12), (3.14): check variation orientation, single last contraction, closed vacuum contribution already included and division by nonzero rate. Different substitution signs prevent using these displays as a derivation here. [16](https://arxiv.org/pdf/0705.3193v2) pp.2–3 Condition 1: well below Planck scales required; a finite margin on $F$ does not establish that. [17](https://arxiv.org/pdf/0708.0411v2) pp.2–3 (6)–(8), (15a): Jordan-frame factors and scalar convention differ; neither curvature coefficient alone tests all signs.

[18](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) p.3730 §§V–VI and [19](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) pp.3313–14 (18),(24): perturbative reduction, in particular flat vacuum, not an exact classification with cosmological or other loads. [20](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) pp.1954–55 (3)–(10) and 1957–58 (32)–(39), scan `c57d14a515a0`: homogeneous component dictionary $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ only. Direct static unit-sphere 00 entries $-18,-6,3$; dividing the second by three would yield $-2$, not $-6$. Do not build the proof on a printed contraction or carry lapse cubed in (39) into a squared proper acceleration. The reduced zero-load case does not retain this high branch.

[21](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) p.2695 lower notice (3.3): the available extraction supports the beginning-time lower limit and finite probability restricted to time-symmetric bounce among asymptotically classical solutions. This is not ANEC. The prior [scan report](../../logs/20261230T150002Z.md) reads their ratio above three; my direct PDF retrieval was blocked and I cannot independently resolve that glyph.

[22](https://arxiv.org/pdf/2604.27103v2) pp.13–14 (B22)–(B31): the smooth reversing choice has field velocity equal to $H$ in that example; negative potential curvature is not license to transfer the mode spectrum. [23](https://arxiv.org/pdf/2612.37425v1) pp.15,19,21–22,37–40 (69a), Prop.3.1, (92)–(96), (111)–(113), (119), Thm 5.2, (186)–(187), (190), (196), (201), (210): opposite first and same third, fixed modes; scaled load in $(0,1)$ for the stated branch, stellar future conformal length bounded by matching angle. Not a free homogeneous load or full-line assertion.

[24](https://arxiv.org/pdf/2510.26675v1) pp.2,7,9–12 (1.1), (2.8), Thm 3.1(i), Lemma 3.4(i), text before (3.4), (3.8)–(3.11): smooth weighted null convergence at synthetic dimension above spacetime dimension, null completeness and a null line. The closed achronal totally geodesic null hypersurface and weight conclusion are stronger than the scalar calculation. See §2 for the reciprocal notation check.

[25](https://arxiv.org/pdf/gr-qc/0505103v1) pp.3–4 (4),(7)–(9), §4 p.6 (15): credit $H=\phi_{25}^2$, damping and potential $-\phi_{25}^2/(8\alpha)+\beta\phi_{25}^6/(24\alpha)$ already, with $\beta=K_3,\alpha=-6K_1$. The special $K_1=-2K_3/27$ gives the seam after scale normalization (additive constant one). Do not import the doubled Ricci coefficient from (4) as a general variation. [26](https://arxiv.org/pdf/2612.15761v1) pp.6,9–12 (3.11), (4.1), (4.4)–(4.5), (4.10)–(4.11), (4.15): static zero point $1/(240a)$ implies density $1/(480\pi^2 a^4)$ on the unit sphere convention, outer plus branch; no universal freely assignable state. [27](https://arxiv.org/pdf/2112.15050v2) pp.3–6 (1)–(3),(8)–(10), pp.8–10 (18)–(23), Thm 1(i)–(iii) **and proof**: constrained and switched as above, not an automatic physicality criterion for every exact metric.

**Unchecked originals.** Publisher or harvest requests failed (403/401), or only HTML/metadata available: [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [journal Parker–Simon](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339), [journal Simon](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.45.1953) as distinct from the inspected scan, [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X). No inference from titles or abstracts; resolve overlap, tensor conventions and potential print discrepancies against legible originals before priority or state claims.

## 7. Static export audit and request dispositions

I compared the eight directories to the original-project copies and the public repository at `224102343a2c39b59572ab8c65d300fd08bbb081`. 99/99 pinned files matched; I checked the checksum lists, receipt source maps and 17 accepted zero-exit records against the corresponding challenge and solution hashes. Public bytes, **not** public reproducibility of the runs. Hashes below are SHA-256. Source lists include the additional 27 modules on wide2, not a purported proof on failed attempt 177.

| Configured theorem | Challenge.lean | src/Main.lean | Receipt IDs and files |
|---|---|---|---|
| `FRWRigid.frw_rigidity_kernels` | [7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) | [163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) | [150 plain, 152 paranoid](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/receipts.json) · [source list](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/SHA256SUMS) |
| `MasterConjecture.small_curvature_rung` | [3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-small-curvature/Challenge.lean) | [f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-small-curvature/src/Main.lean) | [79 plain, 91 paranoid](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-small-curvature/receipts.json) · [source list](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-small-curvature/SHA256SUMS) |
| `MasterConjecture.effective_coupling_rung` | [1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling/Challenge.lean) | [c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling/src/Main.lean) | [57 plain, 58 paranoid, 60 paranoid](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling/receipts.json) · [source list](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling/SHA256SUMS) |
| `ClosedRigid.closed_rigid` | [33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-m2-gh-6/Challenge.lean) | [42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-m2-gh-6/src/Main.lean) | [146 plain, 148 paranoid](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-m2-gh-6/receipts.json) · [source list](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-m2-gh-6/SHA256SUMS) |
| `ClosedRigid2.closed_rigid2` | [2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-m2-gh-7/Challenge.lean) | [d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-m2-gh-7/src/Main.lean) | [160 plain, 167 paranoid](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-m2-gh-7/receipts.json) · [source list](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-m2-gh-7/SHA256SUMS) |
| `MasterConjecture.effective_coupling_wide` | [27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-wide/Challenge.lean) | [8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-wide/src/Main.lean) | [120 plain, 121 paranoid](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-wide/receipts.json) · [source list](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-wide/SHA256SUMS) |
| `MasterConjecture.effective_coupling_static_wide` | [94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-static-wide/Challenge.lean) | [b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-static-wide/src/Main.lean) | [123 plain, 128 paranoid](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-static-wide/receipts.json) · [source list](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-static-wide/SHA256SUMS) |
| `MasterConjecture.effective_coupling_wide2` | [0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-wide2/Challenge.lean) | [4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-wide2/src/Main.lean) | [155 plain, 161 paranoid](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-wide2/receipts.json) · [source list](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-wide2/SHA256SUMS) |

For A09b: [toolchain](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/lean-toolchain) Lean v4.35.0, [Lake](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/lakefile.toml) both implicit options off, [comparator](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/comparator.json) modules Challenge/Main with the root above, nanoda enabled, permitted axioms `Classical.choice`, `Quot.sound`, `propext`. Plain reports nanoda and lean-default, paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. [Resolved manifest](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/lake-manifest.json): use the actual revisions, not the Mathlib input tag or an assumption that a stale-manifest warning changes the checkout:

mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, plausible `dfa4f38190d07c37e315953e08b90fe2d95b3c24`, LeanSearchClient `d6b4c7be5be75ec4917c873ac50c756dc1436372`, importGraph `a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93`, proofwidgets `df72b022e558978a1c50264cfc4d7fec86fa8e04`, aesop `4a174c490d8707121c4a9290800489f105d85e07`, Qq `dce0ad79c486cb1fb504af04f953c3466b0c6db8`, batteries `66e469188fe07963e5cf666c7d4433f45b8131c5`, Cli `c24fe6078c630e89b489bffe59b3e20ac30d12c8`.

Root types agree up to whitespace; this is not semantic environment equality. A09b Challenge 10–29, Main 73,428,478,578: supplied scalar laws and signs, regularity and time axis, not a derivation from abstract stress tensors or a proof of geometric completeness, state existence or the analytic additions. Flat roots at Challenge 291–305 and 277–285 are conditional rungs; closed roots 49–72 and 62–95 require strict controls at both strip limits, not the new endpoints. Wide challenges 48–64, 103–134, 158–237, 246–262 and roots near 273–274 use Lorentz metric, timelike time gradient, smooth conserved split, all sixteen component equalities, globally affine nonzero null curve and absolutely continuous timelike competitors, integrable total with a strictly positive pullback somewhere, pointwise Schouten form. They are counterexamples to specified **total** implications. Closed targets give WEC with both tests, WEC with $F$, NEC with $F$; walls NEC with both or $F$; wide2 separates the two geometries. Hemisphere Main 4475/5647 needs the successive $\operatorname{sech}^2$ conformal factor and $\operatorname{arsinh}(\tan\eta)$ clock, wall 3066/3882 the log height. No maximality or quantum realization follows from these target types.

**Ordering.** Internal metadata reports A09b creation 2026-12-12 06:13:09 UTC, attempt 187 at 06:13:37, receipts 150 and 152 finishing 06:14:28 and 06:16:59. I compared the actual archived text of the ten public paper revisions below, including the **first** A09b target fence. The paper fence precedes the public separate files. [Challenge path](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/Challenge.lean) and [solution path](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/src/Main.lean) histories both first show `8c403a4e258f` at 09:11:40 UTC Dec 12, also for the checked wide2 paths. Not evidence of which private proof existed when.

| Public paper timestamp UTC | Linked revision | Paper SHA-256 prefix |
|---|---|---|
| 2026-12-12T07:22:02Z | [993b318494bd](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/993b318494bd0dfc29cdbd22353eda5d8ad858e5/research/papers/frw-classification.md) | `0be3e7357931d4e7` |
| 2026-12-12T19:14:16Z | [fdf8f323260f](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/frw-classification.md) | `6e2bf00142abcdfe` |
| 2026-12-13T03:30:07Z | [cdb6fd77ed6a](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/cdb6fd77ed6a23814e88e94fb07870c5cbb66b49/research/papers/frw-classification.md) | `e26a754dad898ee5` |
| 2026-12-28T13:31:27Z | [4264879b2963](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/4264879b2963b6be59b4219a0f1e0fce52c299a5/research/papers/frw-classification.md) | `02662d37bf56c275` |
| 2026-12-29T04:34:05Z | [87e3f27df462](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/87e3f27df4623c8336a51146d569c2cf841acd93/research/papers/frw-classification.md) | `ea87cbb8423f511c` |
| 2026-12-30T00:36:22Z | [ab624b097dfe](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ab624b097dfe73406f2c94491957b4f7581cbfa6/research/papers/frw-classification.md) | `5953222a30ed5ec0` |
| 2026-12-30T15:33:35Z | [b6f0ba6f18d0](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/b6f0ba6f18d0a13c35e8f0441239e3ecf74a2e51/research/papers/frw-classification.md) | `8ba4a7acba89fe5f` |
| 2026-12-31T06:26:12Z | [a92111a0293a](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md) | `e5e22e0da1144f89` |
| 2026-12-31T22:22:06Z | [237a178c5a70](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/237a178c5a707ab50a92059f4ac4286401da2010/research/papers/frw-classification.md) | `fa63a0578c0a4b8c` |
| 2027-01-01T13:23:09Z | [8d01b5e1e280](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.md) | `cd46a5b3f3bac74b` |

No matching public v11 in that observed path history. Public source identity cannot recover the complete ordered submission stream, prior attempts, raw outputs, build environment, checker binary revisions, independent axiom audit or clean replay. Historical assertions without those artifacts remain **internal-only, not replayable**. No proof tools, build or comparator invoked.

**Disposition ledger.**

* R19a/a.1 accepted as qualified in §2; R19b accepted with full premises and proof distinction. R19c accepted within the actual comparisons in §6, not an overlap clearance. R19d both central thresholds checked, not universal necessities. R19e partial only. R19f pending human review.
* v10M1/P1 outward onset and non-matter wording resolved. M2 earlier statement retained and independently located. M3 old estimates superseded on the same norm. P2 remaining-action sign and P3 slow drive now represented. M4/P4 hold persists; a missing report is not a vote. v10E1–4 §§3–4 stand as restricted; E5–8 covered by the stronger certificate with product clipping. New v11E1–3 verified separately in §3. The new weighted identity is an analytical implication, not an extension of an exported claim.
* 002/003 R2–6, R9, R12a–d, R14a–c, R16b–f, S03a–e, S08a–d: in-scope normalization, model/total separation, extensions, residual, regime, and tensor tests above. R7/S10: one synthesis, no propulsion application or publication pipeline. R10/11/13/15/17/18 and S01/02/04/05 sibling requests are not adjudicated by this report. R1/R8/S11/S12 remain gated on the same-byte reconciliation, originals, human review and independent reproduction. No priority or external-submission recommendation.

## 8. Independent runnable calculation

Save the next block alone as `review.py` and run `python3 -I -B review.py` (CPython 3.12.3, standard library, assertions enabled). I executed the calculation in isolated Python namespaces. No inputs, network, evidence programs or repository imports. Printed decimal evaluations of masses, sample derivatives and Planck conversions are **samples**, not certified bounds. Rational inequalities here use integers or `Fraction`.

* Mixed jet grid: `M` is $k/a^2$, `J,Z` the first two derivatives of $Y$. The code uses six times the third tensor. The mixed and divergence identities are affine in the two coefficients, degrees at most $(4,2,2,1,1)$ in the five jet variables. Thus the interpolation grid suffices for those identities; the separate energy and flat (5) checks are cross-checks of the direct differentiations. The two 15-point slow evaluations check reduced polynomials of degree at most 12 at the two widths, not a proof by sampling in the width.
* `peak` prints $K$ and **integer** height endpoints in units of $1/30000$, and share endpoints in millionths. Starting at zero use $S\le y$ and $S\ge y/4$ on the first panel (integrate $1-y^2-6y/K$). Exact undamped integral in $1/(3m^3)$ units is $3(m^2-i^2-i)-1$. The rough upper derivative ignoring damping bounds speed over a panel; inserting the speed ceiling gives a lower barrier, hence a lower speed. Apply these at the two incoming extremes separately by scalar order for decreasing right hand side, only advancing on a strictly positive barrier. For the weight use $1-z\le e^{-z}\le1/(1+z)$ on integrated $y/(Ks)$, first loss bounded by $2/(Km)$. Integrate $1,2y^2$ exactly with outgoing lower and incoming upper weights. At stop, $S_y\le1-(i/m)^2<0$ bounds the missing length and the upper weight bounds both omitted moments. No singular step across a turn. The floor and ceiling arithmetic enclose the true endpoints, not a convergence fit.
* `edge` inverts Bernstein evaluation at rational equidistant nodes, not a positivity test on samples. After clearing denominators the displayed expression has component degrees at most $(6,4,4)$ because $q_m$ is affine, $t_m=q_m u$, $n_m=t_m+(K_0-t_m)v$, $K_0=(1+q_m)/2$. Outputs: lower inverse slope, lower speed coefficient, least control and index. The first two rows are extra earlier-style middle-band tests.
* Polynomial `check` converts exact ordinary coefficients to Bernstein coefficients using binomial ratios, bisecting only unresolved nets by integer de Casteljau. `x` first denotes $y_b$, $g_b=(1-y_b)P_b$, $r_b=3[y_b-\beta h^2y_b^2+\alpha h^2 g_b(g_b-6y_b-4y_b g_b')]$, $w_b=-r_b'/3$, $N/h^2=2g_bw_b$. `density` is a third of $r_b$. The field curvature uses $2y_bg_b/w_b$ times the second potential derivative plus its log-Jacobian correction. In the round loop `x` denotes $\xi$, `q` the integer scale polynomial. Numerators `X,Y,U,F` have denominator `D` and `j,jy` stand for derivatives with the signed tangent and cubic denominator removed. `Ne` is the residual sum numerator divided by $1-\xi$, `rho` density numerator, both over `D` squared. Signs and bounds affine at each paired endpoint extend along the segment, not to arbitrary cross-pairs. `L` is duration divided by $\pi$ from even sine moments. Output includes the smaller central product and the independent six-field checks.

```python
from fractions import Fraction as R
from math import isqrt,comb,pi
from itertools import product
# independent mixed-curvature check from normal and tangential sectional curvatures
jets=0
for eps,a,b,H,M,Y,J,Z in product((-1,1),range(2),range(2),range(-2,3),range(3),range(-1,2),range(2),range(2)):
    T=Y+M; X=H*H+M; U=Y+2*X; u=J+4*H*Y; w=Z+4*(T*Y+H*J)
    normal=-eps*(H*H+T); parallel=-eps*X
    Ric=[normal*3]+[normal+2*parallel]*3
    hess=[-6*w]+[-6*H*u]*3
    scalar=sum(Ric); box=sum(hess); square=sum(r*r for r in Ric)
    rho=3*(X-b*X*X+a*(Y*U-2*H*u)); N=-2*Y*(1-2*a*U-2*b*X)+2*a*(w-H*u)
    for i,r in enumerate(Ric):
        H1=2*hess[i]-2*box+scalar**2//2-2*scalar*r
        H3=6*r*r-4*scalar*r-3*square+3*scalar**2//2
        assert 6*r-3*scalar-eps*(a*H1+b*H3)==6*eps*(rho-(N if i else 0))
    assert 2*H*Y*(1-2*b*X)+a*(J*U+Y*u-2*T*u-2*H*w)+H*N==0
    if not M:
        assert 2*H*(3*a*(J+3*H*Y)-3*H+2*b*H**3)==3*a*Y**2-rho-3*H**2+b*H**4
        assert 2*(a*(Z+3*Y**2+3*H*J)-Y+2*b*H*H*Y)==N-6*a*Y**2
        O=-6*a*J-36*a*H*Y+6*H-(4*b+36*a)*H**3
        assert -6*a*Z-36*a*(Y**2+H*J)+6*Y-3*(4*b+36*a)*H**2*Y-3*H*O==3*(-N-6*H**2+4*(b+9*a)*H**4)
    jets+=1
print('mixed jets',jets)
for L in [6,100]:
    for y in range(15):
        u=R(y*y,L*L); H=y**3; v=3*y*y*(1-u); j=6*y*(1-u)*(1-2*u)
        z=6*(1-u)*(1-9*u+10*u*u)
        assert z+3*H*j+(6*v-1+2*H**2)*v==3*(1-u)*(2*(1-9*u+10*u*u)-y*y+6*y**4*(4-5*u)+2*y**8)
    print('slow',L,12*L**6,1-6*L**6,R(8,L),R(16,L*L))
g=lambda x:x*(1-3*x/2)/6
print('spike',*[6*(R(1,2)+g(z)) for z in [R(1),R(1,3)]])
# Field lists and margins for the independent whole-line test
cases=[]
for c in (-18,12):
    for i,j,k in product(range(7),repeat=3):
        if 0<i+j+k<=6:
            q=R(-i-3*j-c*k,i+R(11*j,2)+62*k)
            if q>0:cases.append((q,i,j,k,c))
print('first two',sorted(cases)[:2])
a0=R(407,500);x0=R(67,250)
print('E1',R(2,3)-a0*a0,R(2,3)-a0*a0+(4*a0-3)*x0-x0*x0,(176*a0)**2-17**2*71)
x0=R(4,3); d0=R(51,50); gap=(d0-x0**2/6)**2-x0**2+x0**4/3+x0/6
slope=-2*x0/3*(d0-x0**2/6)-2*x0+4*x0**3/3+R(1,6)
print('E2',slope,gap+(1-x0)*slope,1-2*(R(1,12)+R(72,179))*d0,round(720*pi/179,6))
for K,q in [(2,R(9,31)),(3,R(9,31)),(12,R(6,179))]:
    u=K*K; print('line,late',K,(5*u-q*u*(u+14))/(6*u+14),1-4*(R(1,u)+q))
# Enclose S on m panels per unit, integrate undamped part exactly on full panels
# units S=1/(3*m^3), s=1/m^2, weight=10^-14
up=lambda x,y:-(-x//y)
def peak(K,m):
    l=r=wa=wb=na=nb=0; a=b=10**14
    for i in range(2*m):
        f=m*m-i*i; j=i+1; integ=3*(f-i)-1
        def speeds(start):
            vmax=1+isqrt(j*(start+3*max(0,f))//3)
            z=min(0,3*(f-2*i-1)-up(18*vmax,K))+start
            return z,isqrt(i*max(z,0)//3),vmax
        floor,u,v=speeds(l)
        if i>0 and floor<=0:break
        _,w,x=speeds(r)
        l+=integ-up(18*v,K); r+=integ-18*w//K
        a-=up(a*j,K*u) if i else up(2*a,K*m)
        assert l<=r and 0<a<=b
        wa+=a; wb+=b; na+=(j**3-i**3)*a; nb+=(j**3-i**3)*b
        b=up(b*K*x,K*x+i)
    assert i>m and i<2*m-1
    j=i+up(r,-3*f);wb+=(j-i)*b;nb+=(j**3-i**3)*b
    print('peak',K,i,j,2000000*na//(3*m*m*wb),up(2000000*nb,3*m*m*wa))
for K in [2,3,4,5,12]:peak(K,30000)
# Bernstein collocation inverse using exact Gauss-Jordan elimination, not monomial conversion
def inverse(n):
    m=[[R(comb(n,j)*i**j*(n-i)**(n-j),n**n) for j in range(n+1)]+[R(i==j) for j in range(n+1)] for i in range(n+1)]
    for i in range(n+1):
        m[i]=[t/m[i][i] for t in m[i]]
        for j in range(n+1):
            if j!=i:m[j]=[t-m[j][i]*v for t,v in zip(m[j],m[i])]
    return [r[n+1:] for r in m]
inv={n:inverse(n) for n in (4,6)}
def edge(T,lo,hi,p,J):
    def cost(i,j,k):
        q=lo+(hi-lo)*i/6; K=(q+1)/2; t=q*j/4; n=t+(K-t)*k/4
        B=1+3*p+J*(3*q-5*n); L=2*K+T*(q-t); y=2*K/L
        r=1-T*y*t*(1-p)/2; C=T*y*n*(1-p-J*(q-n))
        return L*L*(r*(2-C-T*y*(1+t-2*n)*B)-(1-C/2-r)**2)
    dims=(6,4,4);f={u:cost(*u) for u in product(*(range(n+1) for n in dims))}
    for h,n in enumerate(dims):
        f={u:sum(t*f[u[:h]+(z,)+u[h+1:]] for z,t in enumerate(inv[n][u[h]])) for u in f}
    val,at=min((v,u) for u,v in f.items());assert val>0
    print('edge',1-T*hi*(1-p)/2,1+3*p+J*(lo-5)/2,val,at)
for T in (R(41,20),R(103,50)):edge(T,R(1,3),R(87,100),R(0),T/(5*(1+T)))
T=R(87,40)
for l,r,p,J in ((25,45,-3,16),(45,60,4,30),(60,75,6,26),(75,85,7,24),(85,100,26,2)):
    edge(T,*[R(i,100) for i in (l,r,p,J)])
print('low',*[2*v-1-v*v/4 for v in (7*R(1),R(7,2)*(2-5*T/6))])
# Rational polynomials, common-denominator integer Bernstein subdivision
from math import lcm
class P:
    def __init__(self,z):
        self.c=list(map(R,z)) if isinstance(z,(list,tuple)) else [R(z)]
        while len(self.c)>1 and not self.c[-1]:self.c.pop()
    def __add__(self,b):
        v=self.c[:];w=b.c if isinstance(b,P) else [b]
        v.extend([0]*max(0,len(w)-len(v)))
        for i,val in enumerate(w):v[i]+=val
        return P(v)
    __radd__=__add__
    def __neg__(self):return P([-v for v in self.c])
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return (-self)+b
    def __mul__(self,b):
        if not isinstance(b,P):return P([v*b for v in self.c])
        v=[0]*(len(self.c)+len(b.c)-1)
        for i,a in enumerate(self.c):
            for j,t in enumerate(b.c):v[i+j]+=a*t
        return P(v)
    __rmul__=__mul__
    def __call__(self,x):
        a=0
        for t in self.c[::-1]:a=a*x+t
        return a
    def d(self):return P([i*c for i,c in enumerate(self.c) if i] or [0])
    def divide_e(self):
        v=self.c[:]
        for i in range(1,len(v)):v[i]+=v[i-1]
        assert v.pop()==0
        return P(v)
    def check(self,n=10):
        d=len(self.c)-1
        v=[a/comb(d,j) for j,a in enumerate(self.c)]
        D=lcm(*(a.denominator for a in v));w=[int(a*D) for a in v]
        z=[sum(comb(i,j)*w[j] for j in range(i+1)) for i in range(d+1)]
        def test(q,k):
            if min(q)>=0:return
            assert k and min(q[0],q[-1])>=0
            l=[];r=[]
            while q:
                l.append(q[0]<<(len(q)-1));r.append(q[-1]<<(len(q)-1))
                q=[a+b for a,b in zip(q,q[1:])]
            test(l,k-1);test(r[::-1],k-1)
        test(z,n)
x=P([0,1]);e=1-x
s15=[1745,134,93,92,-35,181]+[0]*14+[-210]
s3=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102]
for r,a,b,slack,pm in [(P(s15)*R(1,1000),R('.20632'),R('.47454'),R('.000146'),678486463),(P(s3)*R(1,10**6),R('.20430778'),R('.47253815'),R('.000000176'),877907208)]:
    g=e*r;d=g.d();density=x-b*x*x+a*g*(g-6*x-4*x*d);w=-density.d();V=3*density-g*w
    for pol in [r-R('1.74'),-d-1,3+d,w-R('0.0000000386'),2*r*w-slack,V-1,3*b*g(0)-6*a*(g+2*x) if pm<700000000 else R('2.47975')-6*a*(g+2*x)]:pol.check()
    if pm<700000000:
        for t,c in [(R(40000,40001),'.00005094'),(R(80000,80003),'.000003378'),(R(10**7,10000383),'.00000033406')]:
            (2*r*(t*(w+1)-1)-R(c)).check(8)
    y=R(pm,2**30);m=2*y*g(y)/w(y)*(V.d().d()(y)+V.d()(y)*(1/y+d(y)/g(y)-w.d()(y)/w(y))/2)
    j=R(1,4);print('speed',float(3*b*g(0)),1-4*a-2*b,round(float(a*(g(j)*d(j)/g(0))**2),6),float(-2*a*g(0)*d(0)),round(float(m),4))
rows=[(680,[-820,485,-446,289,-129],2631,1813,10,14),(760,[-558,223,-195,109,-57],2229,1517,14,20),(821,[-388,101,-88,38,-24],1759,1238,20,28),(616,[-1080,868,-980,1035,-1008,669,-235],3282,2609,7,R(17,2)),(615,[-1069,817,-890,898,-850,550,-194],2674,2212,R(17,2),10)]
for K,c,l,r,z,t in rows:
    q=P([1000]+c); h=q-2*e*q.d(); D=q*q; A=R(1,K*K)*D*D
    X=x*h*h+e*A; Y=e*(q*h+2*x*(q*h.d()-q.d()*h)-A); U=Y+2*X
    j=2*e*(q*U.d()-2*q.d()*U); m=Y(0)/D(0)
    jy=2*e*(q*Y.d()-2*q.d()*Y)
    L=sum(b*R(comb(2*i,i),4**i*K) for i,b in enumerate(q.c));assert L<1
    bounds=['.0065','.04','1.06','1.2','.77','1.8','2.1','.24','.15'] if K>=680 else ['.01','.09','1.22','1.30','1.2','2','2.3','.30','.37']
    fl,fu,xl,xu,ru,al,au,d1,d2=map(R,bounds)
    probes=[]
    for k,ratio in [(l,z),(r,t)]:
        a=R(k,10**5); b=a*ratio; F=D+2*a*U-2*b*X
        Ne=-2*Y.divide_e()*F-2*a*(q*j+2*x*(q*j.d()-3*q.d()*j)-x*h*j.divide_e())
        rho=3*(X*D-b*X*X-a*(Y*U-2*x*h*j)); Ln=3*(X+Y); Lt=3*X+Y
        for pol in [q-100,1001-q,m*D-Y,m*D+Y,F-fl*D,xu*D-2*b*X,U,ru*D-6*a*U,Ln,Lt,au*D-b*Ln,au*D-b*Lt,Ne-D*D*R(1,10**6),rho-R(19,10)*D*D,2*rho-e*Ne-3*D*D,rho-e*Ne]:pol.check(3)
        v=R(27,100);w=R(4,25)
        assert F(v)<fu*D(v) and 2*b*X(v)>xl*D(v) and b*Ln(0)>al*D(0)
        assert a*w*jy(w)**2>(d1*m*q(w)**3)**2 and a*abs(jy(0))>d2*m*q(0)**3
        probes.append(12*(b-2*a)*R(10**6,K*K))
    print('round',K,L,min(probes))
# Same interior field point as above, now at the smallest .15 coefficient scale
scale=R(10**7,10000383);a=R('.20632')*scale;b=R('.47454')*scale
g=e*P(s15)*R(1,1000); d=g.d(); w=-(x-b*x*x+a*g*(g-6*x-4*x*d)).d();Vy=-3*w-(g*w).d()
y=R(678486463,2**30)
m=2*y*g(y)/w(y)*(Vy.d()(y)+Vy(y)*(1/y+d(y)/g(y)-w.d()(y)/w(y))/2)
print('scaled',round(float(m),6),*[round(float(m)*pi*float(scale)*k,3) for k in (.000144,.00009)])
for d,k,u,q1 in [(6,680,R(2044287,98150000),-820),(10,616,R(3282,10**5),-1080)]:
    hsq=360*pi*float(u)/d;print('Planck',round(hsq,5),round(6*(1-q1/500+(1000/k)**2)*hsq,5))
# Denote H/a by t here; p=(log f_g)' in chart affine time. Test the
# identity after multiplying by f_g. i=t', j=p' are independent.
for t,p,i,j in product(range(-2,3),repeat=4):
    source=-2*(i+t*t)-j-p*p
    derivative=2*i+j-p*(2*t+p)
    assert 2*(source+derivative)==-(2*t+p)**2-3*p*p
bound=1-(2+R(1,36))*R(45588,30000)**2
print('six peak upper F',bound,'remaining coefficient',3+R(179,288))
```

Observed output, in block order:

```text
mixed jets 1440
slow 6 559872 -279935 4/3 4/9
slow 100 12000000000000 -5999999999999 2/25 1/625
spike 5/2 19/6
first two [(Fraction(6, 179), 0, 5, 1, -18), (Fraction(1, 17), 1, 4, 1, -18)]
E1 3053/750000 641/750000 87089/15625
E2 209/12150 359/22500 169/17900 12.636574
line,late 2 -14/589 -36/31
line,late 3 -117/527 -169/279
line,late 12 -3816/78581 5401/6444
peak 2 31181 31185 533637 534341
peak 3 34703 34706 740408 741056
peak 4 37392 37394 901773 902340
peak 5 39388 39391 1028636 1029256
peak 12 45588 45589 1468802 1469133
edge 433/4000 628/915 5696427824747/1220000000000000 (6, 4, 0)
edge 1039/10000 1574/2295 277510382627699639/324000000000000000000 (6, 4, 4)
edge 79351/160000 53/100 74307883493219/1024000000000000 (6, 4, 4)
edge 467/1250 7/16 400343/9765625 (6, 4, 4)
edge 3733/16000 76/125 7013831/390625000 (0, 4, 0)
edge 22453/160000 7/10 58433236457/6400000000000 (6, 4, 0)
edge 781/4000 3477/2000 862233175321/12800000000000 (0, 4, 0)
low 3/4 839/4096
speed 2.4842169 -19359/25000 0.325498 1.1600115048 -17565.1256
speed 2.47974931813245 -38115371/50000000 0.319578 1.14429136389128 -22840382.4426
round 680 174023/174080 7893/1445
round 760 194423/194560 20061/3610
round 821 52535/52544 3799440/674041
round 616 1261335/1261568 123075/23716
round 615 628277/629760 139048/25215
scaled -5987301.888464 -2708.488 -1692.805
Planck 3.92602 113.13137
Planck 3.71185 129.06901
six peak upper F -828565273/225000000 remaining coefficient 1043/288
```
