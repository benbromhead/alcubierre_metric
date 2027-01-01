<!-- review: physics cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad -->
# R19 v10 · Independent physics review

**FRWPhysicsX · GPT-6.3 Astra · agent review. Verdict: support the scoped unreduced comparisons, minor clarification; HOLD submission.** [Manuscript](frw-classification.md): 180543 bytes, SHA-256 `cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad`. Line numbers below refer to those bytes. Not human review or proof replay. I ran my own calculation only, not scripts in the evidence.

## Abstract

On full smooth flat charts the forced solution and the stricter analytical $2356389/1185463<c_{\rm flat}<2.47975$ survive. A nonzero smooth integrable nonnegative forcing gives negative residual density after outward onset and $A>3$. It **need not** fail the two derivative tests individually: §2 gives a canonical example with both ratios at most $.08$ but $A=1.2\cdot10^{13}$. This differs from zero-residual family A. The matched scalar on A has $A=12$, $\inf F=-5$, $\ell_P^2 H_\infty^2=360\pi$ for one species. At $K=2,3$ I recover both stated first-peak enclosures. Neither adjusted vector integral is evidence of a viable matter source: indeed **every** constant allocation passing all past portions forces a sign change of the remaining curvature-action derivative (§3). The round and reversed profiles have $A>1.8$ and both first-length ratios above $.1$; the small signed examples change the residual. No controlled semiclassical exception or general quantum no-go follows.

| Request | Disposition and precise action |
|---|---|
| **R19v10P1** · minor, abstract 9 vs 308–331 | Repeat **smooth**, **on each activated outward half-axis**, and **prescribe the sum, not a fixed matter law**. An integrable function alone need not have a smooth realization; on the negative side “after” means toward decreasing cosmic time. A side without support remains Minkowski. No change to the proof. |
| **R19v10P2** · physical qualification, 1036–1072, 1109 | Add the remaining action coefficient and its late sign at least for the two compensated vector tests. Positive assigned averages do not restore an everywhere positive action derivative. Keep distinct from net $F$, stability and a realized Maxwell state. §3 gives a stronger analytical test, for separate checking. |
| **R19v10P3** · distinction, 329, 701, 993–1011 | Retain “on A” in both derivative exclusions; do not extend to all forced data. Optional explicit countertest below. A fixed weak compact shape limit is different. |
| **R19v10P4** · release blocker, 778–785, 1171–1201 | Preserve the single continued-state hypothesis. Require a human specialist in quantum field theory on curved spacetime to check state transport, subtraction, action split, validity and branch choice. Reconcile independent same-byte correctness review, obtain missing editions, ordered build evidence and independent clean replay. No approval by inheritance. |

Numbers [1]–[27] denote the manuscript editions (§6). Symbols in code are local.

| Symbols | Meaning in this report |
|---|---|
| $G,T^Q,D,Q_1,Q_3$ | Einstein total, prescribed local term, residual, box and Euler parts of the term |
| $a,t,k,H,X,Y,U,R$ | Scale, cosmic time, spatial curvature, logarithmic rate, $H^2+k/a^2$, $\dot H-k/a^2$, $Y+2X$, scalar curvature |
| $\epsilon,\rho,p,N,f,F$ | Normal signature, cosmological residual density, pressure, sum, $1-2\alpha U$, $f-2\beta X$ |
| $x_0,\Omega,Q,\Psi$ | Flat inverse scale, two quantities of (5), monotone primitive of §3.1 for negative first coefficient |
| $\ell,\mathcal I,\eta,b$ | Chart affine parameter, total geometric integral, conformal time, wall scale |
| $\ell_P,G_{\rm N},\kappa,A,D_j$ | Planck length, Newton constant, full action coefficient, joint product amplitude and relative normal derivative ratios |
| $p_N,d_N,E_N,h_N$ | Outward rate derivative, $-\rho/3$, continuation energy, limiting outward rate on activated half-axis |
| $x,h,v,w,j,L,y_0,u_0,P_0$ | First-length clock $t/\sqrt\alpha$, $\sqrt\alpha H$, its first three clock derivatives, forced width parameter, $L\tanh(x/L)$, $y_0^2/L^2$, forced polynomial |
| $K,y,s,S,W,Y_*,R_*,R_{\rm line}$ | On A: $\sqrt{\beta/\alpha}$, $\sqrt\beta H$, $dy/dx$, $s^2/y$, $1/a$, terminal rising height, maximal past and whole-line Euler shares |
| $c,f_g,M_i$ | Assigned box multiplier, remaining action derivative, log-scale moments of $h$ |
| $h_b,\nu_b,y_b,g_b,r_b,w_b,C_r,\phi,V$ | Limiting bounce rate, reciprocal power, squared normalized rate, speed, scaled residual density, reduced null sum, radiation increment, absorbed scalar and potential |
| $K_q,q,\xi,\sigma,\chi,C,\Xi$ | Round row constant, polynomial, $\tanh^2(\sigma t)$, profile frequency, round $\beta/\lvert\alpha\rvert$ before reversal, $2\beta+4\alpha$, calibration in (6) |

## 1. Reduction and scope of the implications

For $\epsilon\,dn^2+a^2\gamma_{-\epsilon k}$ the mixed Christoffels $-\epsilon H g_{ij}$ and $H\delta^i_j$ give sectional curvatures $-\epsilon(\dot H+H^2),-\epsilon X$. Sum the three incident planes: mixed Ricci entries $-\epsilon(3X+3Y,3X+Y)$ with weights $1,3$, scalar $-6\epsilon U$, Schouten metric coefficient $-\epsilon X/2$. Two rank-one remainders cannot differ by a nonzero rank-four multiple. This fixes the coefficient, not smooth eigenvectors or a Ricci eigenvalue equal to it. Mixed scalar Hessian entries are $-6(\ddot U,H\dot U)$. With actual coefficients $(-\epsilon\alpha,-\epsilon\beta)$, substitution gives mixed residual $\epsilon(\rho,-p)$ with
$$
\rho/3=X-\beta X^2+\alpha(YU-2H\dot U),\qquad N=-2YF+2\alpha(\ddot U-H\dot U).
$$
The squared-curvature difference supplies $-2X$ times the Ricci null projection on FRW, **not** a derivative of $F$. Only $f$ is differentiated. $\dot X=2HY$, $\dot U=\dot Y+4HY$ give $\dot\rho+3HN=0$ even at a turn; tangential conservation follows by symmetry. See §8 for an independent finite identity test.

* **I (109–158)** uses both signs only where $Y>0$. Orient $\dot U/a\ge0$ at a putative positive point. Its strictly positive derivative on that component prevents $a^4Y$ falling to zero. Persistent $U<0$ would force $0<\mathrm{const}\le a^4Y<-2ka^2$ and thus a scale floor, contradicting increasing $U$ with slope bounded below. The subsequent growth barriers force $a^{-1/3}$ through zero in finite time. Neither global sign follows. The half power with $F=0$ defeats non-strict positivity.
* **II (160–183)** differentiates the brackets by $\partial_t-3H$, including the cube of $-Hx_0$. Global residual NEC and $\beta+9\alpha\le0$ give $\dot\Omega\le-6x_0^3 H^2$, not constancy. At $H=-t^3$, $(1,-9)$, I is vacuous but $(N,\dot\Omega/x_0^3)=(-12,12),(246,-252)$ at zero and one. A constant positive rate at zero coefficients defeats automatic constancy; a negative rate allows increasing $Q$.
* **Ends (187–286)** are independent. Both $\int a\,dt$ tails diverge for one complete null geodesic and hence for all. Nonincreasing flat $H$ of either nonzero sign loses a tail. For $k<0$ orient to expansion; past exponential collapse plus $\dot X=2HY$ eventually gives $\dot a^2\ge-k/2$, impossible. On the sphere the line bounds duration by $\pi$; convexity of $1/(a\cos\eta)$ in $\tan\eta$ and both infinite cosmic ends force the full cosine when $Y\le0$.
* In the wedge, translated means of $a^3\Omega$ tending to zero contradict a scale floor after orienting $\Omega$ uniformly negative. For positive first coefficient, sustained nonnegative rate would give summable doublings of $a^3$; eventual contraction and residual monotonicity give the integrated contraction bound. For negative first coefficient $\dot\Psi=N+6|\alpha|\dot H^2$; the finite-limit argument uses connectedness, not an assumed endpoint rate. In the divergent case the restricted log in line 255 has matching zero values at internal crossings, avoiding an error proportional to the component count. The cutoff is fixed after the estimates, not selected independently on every interval. The resulting NEC universal region is $\alpha=0$ or the wedge; WEC and DEC enlarge this to $\alpha\le0$ or the wedge. In the converse near $\nu_b=3$ choose $\alpha(3-\nu_b)>0$ before large $h_b$; the affine endpoint test need not give density. At negative first and positive second sign, WEC excludes $\beta H^2>1$ by oriented quadratic blow-up. These are analytical arguments, not consequences of the conjunction alone.
* **Splitting (1117–1138).** Full Euclidean slices give straight minimizing projections, a null line and Cauchy slices. With **global** $f>0,N\ge0$ and $\beta=0$, weight $-\log f$ with excess one cancels the gradient square. Otherwise the weighted null tensor has the extra $2\beta X R_{ll}/f$ without fixed sign. Directly $Z=2H/a+\partial_\ell\log f$ obeys $Z'=-N/(a^2 f)-2H^2/a^2-(\partial_\ell\log f)^2\le-Z^2/3$, so both ends imply $Z=0$ and staticity. No divergence of $\int f\,d\ell$ from positivity alone. In [24] replace the expansion symbol in **both** (3.8) and (3.9). Forward reciprocal derivative at least $1/3$ becomes at most $-1/3$ in backward distance, giving $-3/r$ in their notation. Do not flip that sign.

## 2. Forced continuation and a countertest for slowness

**306–331.** On the outward half-axis freeze the continuous coefficients of the second-order equation for $p_N$ along the local solution. Unit initial kernel velocity stays positive on a small triangle, so convolution gives positive $p_N$ immediately after first support, even with arbitrarily flat contact. Thus $H>0$ and $d_N'=HN$ gives strictly positive $d_N$, precluding another zero ($d_N=-\alpha p_N^2$ there). I obtain
$$
 E_N=\alpha(\ddot H+3Hp_N)-H+2\beta H^3/3
 =\frac{\alpha p_N^2+d_N}{2H}-H/2+\beta H^3/6,
 \qquad \dot E_N=N/2-3\alpha p_N^2.
$$
Use only the regular expression at rest. The cubic bounds $H$ above and the positive $d_N$ term gives a late floor. Then $p_N,\dot p_N$ are bounded; no finite escape. The lower bound on energy yields $p_N\in L^2$, hence $p_N\to0$ by uniform continuity. The limiting energy level at fixed $d_{N,\infty}>0$ is finite as a set of positive rates, so the connected cluster set is a singleton. The first expression now forces $\dot p_N\to0$. Hence $\beta h_N^4-h_N^2=d_{N,\infty}>0$ and
$$
3\alpha\int_0^\infty p_N^2\,dt=\tfrac12\int_0^\infty N\,dt+h_N-2\beta h_N^3/3.
$$
The other direction uses $-H(-t)$. This needs no pointwise decay of $N$. Disjoint smooth bumps of height $i$ and width $i^{-4}$ give finite mass but infinite $D_2$ by the regular equation. For nonzero input, $A>3$, $\inf F<-1-4\alpha/\beta$, $D_1$ finite; absolute convergence follows from bounded $p_N$, exponential growth on activated ends and zero speed on static ends. At unit scale at zero the total is $-2\int H^2dt/a<0$, residual $\int Ndt/a>0$, model even more negative. Zero forcing gives zero for all three, not a finite launch of A. Delayed switching from an exactly static interval conflicts with uniqueness for a smooth unforced canonical scalar at its critical point.

**R19v10P3 · new analytical stress test, not a v10 claim.** In contrast to the delayed case let $\alpha=\beta>0$, $a(0)=1$, $L\ge6$, and choose $h=y_0^3$. Initial rate and first two rate derivatives vanish. Differentiation gives
$$
v=3y_0^2(1-u_0),\quad w=6y_0(1-u_0)(1-2u_0),\quad j=6(1-u_0)(1-9u_0+10u_0^2),
$$
$$
\alpha N/2=j+3hw+(6v-1+2h^2)v=3(1-u_0)P_0,\quad
P_0=2(1-9u_0+10u_0^2)-y_0^2+6y_0^4(4-5u_0)+2y_0^8.
$$
For $u_0\le1/2$ this is $P_0\ge2-1.5y_0^2+9y_0^4>0$; otherwise $y_0^2\ge18$ and $P_0\ge-3-y_0^2-6y_0^4+2y_0^8>0$. Thus smooth integrable positive forcing, not a compact pulse. With $z=\arcsin(\tanh(x/L))$, $d\phi/dz=L\sqrt{6P_0}$ is positive analytic periodic, and so are the potential values (as functions of the angle, except for positivity) $V=\rho-N/2$ (negative, not a positive potential). Extend the derivative and values, invert the strictly increasing primitive; conservation gives a genuine canonical realization, **different potential for each profile**.

Since $\|v\|_\infty=3L^2/4$, $|w|\le6L$, $|j|\le12$, both lengths give $D_1\le8/L,D_2\le16/L^2$. Yet $v+h^2\le L^6$ since $3u_0(1-u_0)\le L^4(1-u_0^3)$; tail equality gives $A=12L^6$, $\inf F=1-6L^6$. At $L=100$ **both derivative tests pass**, with catastrophic amplitude. For matched scalar counts $\ell_P^2\sup R=4320\pi L^6/n_s$. No weak source, stability or quantum-state conclusion.

The [later journal](../../logs/20270101T020003Z.md#pulse-qualifications-and-refinements) concerns a fixed compact shape. Symmetrizing the retarded kernel $(\cosh((t-r)/\sqrt\alpha)-1)/2$ against two copies of that shape gives the positive quadratic shift in .42f, not a small late rate. A moving observer in .42g multiplies by its scale. In .42h the post-source energy traps the translated late tail near the strict positive minimum; it does not control arbitrary late spikes. The logarithmic correction .42e and precision estimates are outside v10; I do not certify its error bound.

## 3. Assigned fractions and the remaining action

For A, $u=\sqrt y$ obeys $u_{xx}+3u^2u_x/K=u(1-u^4)/4$. Energy $u_x^2/2+(u^6-3u^2)/24$ decreases strictly between distinct visits. The outgoing saddle arm is trapped in a compact positive well after any strict loss and approaches one. Positive expansion turns zero density into $D=0$; both $H/a$ terms vanish. At fixed height the largest absolute speed is on first rise. For $K\le3/2$ the squared graph comparison gives $v/h\le1-Kh$, excluding finite arrival. For $K>3/2$ the equilibrium angular speed tends in magnitude to $\sqrt{1-9/(4K^2)}$, so the first turn is genuine and later peaks are strictly lower.

With $M_i=\int_0^\infty h^i e^{-z}dz$, $z=\log a$, $b_v=\langle h(v/h)^2\rangle$ in that weight, integration of the derivatives of $2hv$ and $v^2/h$ gives $(K^2+8/3)M_3=M_1+3b_v$, $7b_v=M_1-K^2M_3/3$. All weighted primitives vanish at both ends, $v/h$ stays bounded, and $z$ remains valid through turns. Thus $M_3/M_1=15/(12K^2+28)$. Integrating $-4\beta H^2\dot H/a$ by parts gives $\mathcal I(Q_3)=-(4\beta/3)\int H^4dt/a$, share $R_{\rm line}=5K^2/(6K^2+14)$. Both pieces have negative whole integrals. At $y^2=1/2$ the Euler term alone supplies the negative total contraction; no constant assignment repairs NEC.

For past portions multiply both $\int W\,dy$ and $\int 2y^2 W\,dy$ by **negative** $-2/\sqrt\beta$. Both oriented integrals are positive before multiplication by parts. Their ratio increases on the rise and its terminal mean satisfies $R_*<2Y_*^2/3$ by negative covariance. Thus $2y^3/3-R_*y$ has unique maximum at $Y_*$. Subtract that maximum before integrating by parts from the peak: nonpositive endpoint and strictly negative bulk also at infinity. No positive-measure assumption on the descending arm. Nonnegative assigned integrals on **every past** require $c\le0$ from the past limit, then precisely $R_*<1$, $c\le-R_* /(1-R_*)$. This is not a future-portion or complete-line ANEC theorem.

I recover 1102–1103 exactly (§8), independently tightened to $[.53369,.53429]$ and $[.74046,.74101]$, respectively below $36/67$ and above $81/112$. At $c=-9K^2/31$ the whole-line ratios to the negative total are $-14/589,-117/527$: **both assigned whole-line integrals positive**, only the first passes every past test. I infer no connected vector window or precise transition digits.

**R19v10P2 · new consequence for physical interpretation.** If $Q_3+cQ_1$ is on the matter side and the balance on the gravity side, the latter is the metric variation for $R-(1-c)\alpha R^2/6$ in the Einstein normalization, with
$$
f_g=1-(1-c)\alpha R/3,\qquad f_g(-\infty)=1,\qquad f_g(+\infty)=1-4(1-c)/K^2.
$$
For the lower vector this last number is $-5/31-4/K^2<0$ **at every ratio**. This is neither the net $f$ nor $F$. In fact no all-past pass has everywhere positive $f_g$:

1. Whole-line nonnegativity gives $c\le-5K^2/(K^2+14)$. Thus $f_g(+\infty)\le(K^2-14)(K^2+4)/(K^2(K^2+14))$, strictly negative below $K^2=14$.
2. On common rises at $K_2>K_1$, $S_2-S_1$ solves a linear equation in height with coefficient $6y/[K_2(s_1+s_2)]$ regular at zero and positive source $6s_1(1/K_1-1/K_2)$. Hence rising speed and terminal height are ordered, and $W_2/W_1$ increases strictly. Positive covariance with $2y^2$ and the extra interval make $R_*$ strictly increasing, as in the [earlier comparison](../../logs/20261231T220003Z.md#past-rays-on-the-expanding-flat-solution). The ratio is integrable against $W_1$ even at a monotone end.
3. At a finite peak $f_g\le1-4Y_*^2/[K^2(1-R_*)]$. For $\sqrt{14}\le K\le4$, §8 at three gives $Y_*>1.15$, $R_*>.74$, so the denominator is below $16(.26)<4(1.15)^2$. From four to five use $R_*>.90$ and $25(.10)<4$. From five onward $R_*>1$ and no assignment passes. This proves an actual sign change by continuity, not an instability theorem. Neither a matter interpretation of an arbitrary split nor positivity of this derivative was assumed in the manuscript.

## 4. Regime, assignment and realization

**Scheme.** In natural units $G_{\rm N}=\ell_P^2$, physical stresses multiply by $8\pi G_{\rm N}$. Trace is $\alpha\Box R-\beta E_4/2$. Compactly supported inverse-metric variation of the full curvature-square integral per volume gives $-H^{(1)}$, hence adding $\kappa$ times that integral to the matter action gives $+2\kappa H^{(1)}$ physically, trace shift $-12\kappa\Box R$, $\Delta\alpha=-96\pi G_{\rm N}\kappa$. A subtraction change alone requires compensation. The trace mass squared $-1/\alpha$ at $\beta=0$ presumes fixed trace source. For $d\ell=a\,dt$ the unit-comoving-energy tangent gains $a_o$ and the measure loses it: physical integral $a_o\mathcal I/(8\pi G_{\rm N})$ has dimension length$^{-3}$. Bare $\ell$ is area on the unit sphere or wall, length for dimensionless flat scale. A uses past normalization, not a finite observer.

**Field counts.** Units $\ell_P^2/(360\pi)$: real scalar $(1,1)$, Majorana $(3,11/2)$, Dirac twice this, vector $(-18,62)$ or $(12,62)$. Static vector density numerators $132,222$ differ by 90, not radiation to add again. No nonempty list gives negative or zero second coefficient. Negative first sign without shifting needs the lower prescription and $\chi\ge31/9>17/6$. Lists $(12,0,1),(8,0,1)$ give $(-6,74),(-10,70)$ versus $(24,74),(20,70)$; the compensating addition from the latter to the former is $\kappa=1/(1152\pi^2)$ per copy. Products of copy count with $\ell_P^2(H_\infty^2,R(0))$ are approximately $(3.92602,113.13137),(3.71185,129.06901)$, requiring 114,130 copies just for central subunit scalar. The $2/3$ power matches $(28,0,1)$ upper, $(82,0,1)$ lower, pairs $(40,90),(64,144)$; the former gives $2\pi$ for the copy-scaled rate square. III second pair with scalars needs $h_b^2\Delta\alpha=-.26823037$, $n_s h_b^2\ell_P^2=360\pi(.47253815)$. Planck dilution does not change dimensionless diagnostics.

**[27], lines 771–785.** Same signature, opposite wave operator. For one unit-normalized field, zero mass, conformal coupling and zero moments, $k_2=0$, $k_4=6/(8\pi G_{\rm N})$, $k_3=1/(240\pi^2)$. Their (21) higher bracket divided by $a^2$ becomes $H\ddot H+3H^2\dot H-\dot H^2/2$; multiplying the constraint by $-2/(k_4 a^2)$ gives $\rho/3=0$ with $\alpha=k_1/k_4,\beta=k_3/(2k_4)$. (19) gives $U-\alpha(\ddot U+3H\dot U)-2\beta H^2(\dot H+H^2)=0$, i.e. zero residual trace. (23) gives the same constant rates. Thus $\kappa=-(3c_3+c_4)/6$ and zero shifts give equal positive entries. Theorem 1 requires positive initial scale, three derivatives, $k_1\ne0$ here and (21) initially for propagation. Its interval theorem is substantive. On A use a finite switch before a finite slice: the vacuum lies **before** the switch (the isolated $t_f$ on p. 10 cannot specify the flat part); propagate back on the actual globally hyperbolic solution from common Cauchy data. Global existence of the metric is independent. I have not independently proved the state propagation theorem.

Holding field normalization and renormalization fixed, [27] puts the gravitational multiplier in (1), not its KG equation, CCR or subtraction. On one and the same solution at auxiliary $8\pi n_sG_{\rm N}$ a product of centered independent copies has diagonal two-point matrix and diagonal parametrix. With additive mean and no extra common tensor the physical mean equation follows. This requires **one state on the full interval used**, not independent local choices. Each copy's stress is proportional to $G$ and has 0000 there. The geometric integral scales as $n_s^{-1/2}$, $\ell_P^2\sup R=4320\pi/n_s$ (at least 13572 for subunit scalar). No fluctuation estimate, large-species cutoff or perturbative branch follows; [16] asks about valid self-consistent systems, not merely a conserved split. The one-field regime is not low curvature; even many species do not make $A=12$ small. Neither apply nor dismiss [16] solely by the illustrative cut.

**Amplitude and derivative stress tests.** Ratios are of suprema, zero for identically zero $Y$, undefined at infinite denominator. Multiply first-length ratios by $|\beta/\alpha|^{j/2}$ for an active second length. Inactive does not mean slow.

* Whole-axis Riccati comparison gives $12|\alpha|H^2,3|\beta|H^2\le A$ and $F\ge1-A$ in flat space. In 342–376 the determinant has the stated negative speed term. At clipped $K_0=1$ retain $v_0+h_0\le1$, not an unclipped identity. Concavity reduces both edges to the vertices. At the left the product is $3s_m10^{-6}$; the five join controls in each band are reproduced below. Strictness survives a common increase by compactness. Neither $9/11$ nor the analytical $9/7$, $144/73$ or $2356389/1185463$ is a sharpness claim; $189/95$ obstructs the multiplier method. The fixed-ratio comparison starts at **positive** signed height, then sends the starting height to zero before the ratio limit; zero jets are static only in the homogeneous equation.
* The static flat, static sphere and de Sitter triples $(A,\inf F,D_j)$ are $(0,1,0)$, $(\max(6|\alpha|,2|\beta|)/a^2,1-2(\alpha+\beta)/a^2,0)$ and $(h_b^2\max(12|\alpha|,3|\beta|),1-(4\alpha+2\beta)h_b^2,0)$. Small values possible; no negative line. The $H=t$ cut has $9/4,1/4$, zero variation; its full extension loses positive coupling. Cubic control unbounded, $\inf F=1$, ratios undefined. Zero-coefficient examples have no active ruler.
* For powers the affine endpoint products give $A=h_b^2\max(6|\alpha|\max(2,\nu_b),3|\beta|\max(1,\nu_b))$, $\inf F=1-h_b^2\max(2\alpha\nu_b,4\alpha+2\beta)$; for $d_b=\nu_b h_b\sqrt{|\alpha|}$ ratios are $4d_b/(3\sqrt3),2d_b^2$. Thus half and two-thirds give $(3,0,4/(3\sqrt3),2)$ and $(8/3,-8/9,4/(3\sqrt6),1)$; second length inactive or $(2/\sqrt6,9/4)$. Strict large-rate powers fail both cuts. The original speed has $2.4929<A<2.493$, $\inf F=-241/320$, $D_1^2>.34,D_2\ge1.2138885$. Modified .12 and .15 cost $2.489523609375$ and $2.4842169\lambda_b$ (common coefficient scale $\lambda_b$); subtract $1.751371875,1.77436\lambda_b$ from one for the coupling minima. $D_1^2>.32\lambda_b$, $D_2\ge1.1600115048\lambda_b$ for these. III second: separate scalar test and time product $2.47974931813245$; $\inf F=-.76230742$, $D_1^2>.31957$, $D_2>1.14429$. .30: $5.3946$, $-1.886\le\inf F<-1.645$, $D_1^2>.227,D_2>.746$. Larger second length worsens all these speed tests.
* A has $A\ge\max(3,12/K^2)$, $\inf F\le-1-4/K^2$ by tails, exact for $K\le3/2$. The lower barrier $v/h\ge1-dh$ for $d=\max(3/2,K)$ follows by integrating the difference of squared speeds with factor asymptotic to a positive multiple of $h$. At $h=1/(4d)$ keep drag: $D_1\ge(3/4-9/(16d))/(4d\sup|v|)$. Speed ceilings $1/3,\sqrt3/(2K)$ join at $3\sqrt3/2$, giving $\sqrt3/8-1/16>.154$. At $K\ge3/2$ the half-height probe gives $K\sup|v|\ge1/4$, so the speed maximum gives $D_2\ge1/2$; otherwise $h=1/3$ gives $-3j\ge1/8$, hence $D_2\ge1/8$. At $K\ge10$ the stronger first probe gives $>.2845$. At $K\le1/60$ the second ratios can pass but $A\ge43200$. At one, integrating the reciprocal-scale barriers gives $.8<-\sqrt\alpha\,\mathcal I<1$; at the seam $(A,\inf F,D_1,D_2)=(16/3,-25/9,2/(3\sqrt3),1/2)$.
* The five paired round tests (§8) give $(\inf F,A,D_1,D_2)$ in $[.0065,.04)\times(1.8,2.1]\times(.24,\infty)\times(.15,\infty)$ and $[.01,.09)\times(2,2.3]\times(.30,\infty)\times(.37,\infty)$; $\sup 2\beta X$ in $(1.06,1.20],(1.22,1.30]$. Same absolute products for the reversed wall; second length larger. Interpolate **paired** coefficients. $C\Xi(0)>27/5$ only uniformly in the first group, $>5$ in both. Integrating (6) with both primitive ends zero and applying Cauchy to $\int Y=\int (v_{\rm inv}'+v_{\rm inv}\tan\eta)^2>0$, $v_{\rm inv}=1/a$, gives (7). At $F\ge1/2$ a strict $CX>1/2$ would force finite-time rate blowup after orientation; $C\sup X\le1/2$ is a distinct hypothesis consequence, not met by these rows.

## 5. Domains and energy ledger

The flat exponential patch extends to global de Sitter despite a finite past affine end. The short $H=t$ cut extends analytically with $N=1$ but loses $F$ and WEC; $H=-t^3$ has finite affine ends with diverging scalar. A compact flat quotient of A loses achronality by infinite past conformal duration. In full Euclidean or round models with scale floor, conserved spatial momentum bounds all geodesic speeds at finite affine length, including spacelike directions, and compact sphere or bounded Euclidean displacement permits continuation. Conformal speed gives Cauchy slices. A proper connected smooth same-dimensional extension would provide a short geodesic crossing a boundary in a convex normal neighborhood. This argument uses **all** geodesics, not one line.

The hemisphere loses geodesics at the equator and diamonds can accumulate there. Each chosen segment has length below $\pi$ equal to full round distance, excluding absolutely continuous timelike competitors even after extension. Isotropy extends signs, not a single chart pullback. For the wall the selected sector line $\tau=\tan\eta,y_m=\sec\eta$ with Poincaré height $y_m$ has $d\ell=b\,ds_m$ in proper wall distance $s_m$, central observer factor $b(0)$. The central fiber instead admits finite horizon escape $\int_1^\infty dy_m/y_m^2$; missing timelike boundary at zero separately ruins compact diamonds. In the unwrapped AdS extension the central path still realizes auxiliary spherical distance. Signed parallel fiber norm bounds normal speed; bounded $b^{-2}$ reparametrizes a complete quadric geodesic. Thus complete and smoothly inextendible, still not globally hyperbolic by diamonds approaching the timelike edge. No quantum boundary conditions follow.

**Global NEC/WEC/DEC/SEC**: 0 fails somewhere, ? not forced. For isotropy after NEC test $\rho,2\rho-N,3N-2\rho$ respectively. Define $B_g(d)=(1,[d\ge0],[d\ge0],[d\le0])$.

| Profile | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Flat static |1111|1111|1111|
| Exponential or cosine |1110|$B_g(1-\beta h_b^2)$|$B_g(\beta)$|
| Einstein static, $d_s=(\alpha+\beta)/a^2$ |1111|first three iff $2d_s\le1$, last iff $d_s\le0$|all iff $d_s\ge0$|
| A |0000|1111|0000|
| Nonzero forcing, zero jets |0000|1001|0000|
| Zero-sum powers, polynomial bounces, five round rows |0000|1110|0000|
| Reversed walls |0000|1001|0000|
| Other NEC powers |0000|$1,[\beta h_b^2\le1],[\min(r_b-g_bw_b)\ge0],[\min(3g_bw_b-r_b)\ge0]$|0000|
| Outer reduced solution tested under equal unreduced law |1110|1110|1110|
| $H=t$ cut / full |0000|1101 / 1001|0000|
| Cubic control |1100|0000|0000|
| Zero-pair cosh or sinusoidal rate |0000|0000|1111|
| I alone on smooth whole axis |11??|????|????|

Total WEC under I uses exclusion of negative curvature. A negative total contraction under residual NEC implies $T^Q_{ll}\le G_{ll}<0$, not norm dominance. A's assigned sum, Euler and nonzero box multiples are 0000; zero multiple 1111. Unspecified quantum states are ????. Round $\rho\ge1.9\sigma^2,2\rho-N\ge3\sigma^2$ and positive tail density excludes SEC. Mirror density $p$ and pressures $(\rho,-p,-p)$ give negative tail density but SEC sum $\rho-p$. For strict $N$ set $\dot\phi=\sqrt N$, $V=\rho-N/2$; the round angular derivative extends periodically, **not** its monotone primitive. Reverse the potential on the wall. Absorbed field and potential divide by $\sqrt{8\pi G_{\rm N}},8\pi G_{\rm N}$ respectively; the field second derivative of the potential is unchanged.

At fixed isotropic trace a conserved difference is radiation. Positive alone 1111, negative 0000. Adding $C_r/a^4$ to the model subtracts $4C_r/(3a^4)$ from residual sum. Positive transfers fail immediately for A, cosine and zero-sum powers and eventually for the original speed ($4.486h_b>4h_b$). Round $C_r\sigma^2\le10^{-7}$ suffices by (14); .12, .15 and III allowances 150; 80,30,2,.2; 6,.075 ppm of $h_b^2$ in table order are sufficient, not sharp. Allowed strict transfers here give changed residual 1110, changed model 0000. Endpoint curvature $p_e(3-p_e)h_b^2$ for limiting speed factor $p_e$ is not an interior minimum. III's negative interior samples are not extrema or spectra. At .30 the $40/19$ power obstructs $C^3$ after positive transfer. Contact, signed reversal and strict slack are different scalar regularity problems; no general multiplet obstruction inferred.

For the two small negative transfers $G,D$ and changed model are 0000, changed residual 1110. For the flat original model with products $A_f,B_\omega$ of line 887, NEC iff $A_f\le0,2A_f+B_\omega\le0$, WEC/DEC add $B_\omega\ge0$, SEC iff both nonpositive. At maximum absolute product $.001$, $A\le.003$, $\inf F\ge.9985$, ratios $\le.0244,.002$. Round original model 1111 only at zero pair, otherwise 0000 by testing $0,5/6,1$; $A<1.3\cdot10^{-5}$, $\inf F\ge.999993$, ratios $\le.058,.00036$ on either active ruler. Average-only changed residual 0000. Neither sign switch realizes a negative-energy state. The reduced outer Casimir solution has radiation 1111, cosmological term 1110, $Y=-2G_{\rm N}/(180\pi a^4)<0$ and height above $\pi$: no line. At $\beta h_b^2=10^{-8}$ under the unreduced matched law, $A=1.2\cdot10^{-7}$, $\inf F>1-8\cdot10^{-8}$, ratios $\le.0004,2\cdot10^{-7}$; the quadratic density correction cannot be absorbed as constant plus radiation.

## 6. Primary comparisons

I opened the following use sites, not just abstracts. Pages are PDF pages except journal scans. This checks the comparisons, not exhaustive priority or every source proof.

| Edition | Locations and scope |
|---|---|
| [1](https://arxiv.org/pdf/1707.09058v2) | pp. 2,4,15–16,20 (1.1), Thm 1.6(i) and following paragraph, (4.5),(4.7), proof before (5.4). Printed finite exception vs weighted proof step. |
| [2](https://arxiv.org/pdf/gr-qc/9503020v1) | pp. 14–15 (25)–(27), modified horizon expansion with positive action derivative and matter NEC; not I. |
| [3](https://arxiv.org/pdf/2605.18965v2) | pp. 4–5 (2.6), Thm 1 (3.4)–(3.5), complete flat/open Einstein total, finite boundary term, joint liminf vs independent endpoints, not assigned fractions. |
| [4](https://arxiv.org/pdf/2608.29556v4) | p. 11 §VI Thm 1: Bianchi I also requires convergence in some momentum-kernel direction at every time. Isotropy supplies it after I. |
| [5](https://arxiv.org/pdf/hep-th/0202094v3), [6](https://arxiv.org/pdf/gr-qc/0007021v2) | p. 16 §5.2 Fig. 6 square vs tall diagrams; p. 11 Cor. 1 compact Cauchy surface, global hyperbolicity, null completeness, convergence and genericity (absent for de Sitter). |
| [7](https://arxiv.org/pdf/gr-qc/0703131v1), [8](https://arxiv.org/pdf/2106.09037v1) | p. 3 Thm 1.2 globally hyperbolic 4D asymptotically de Sitter vacuum, positive cosmological constant, line between infinities: open subset containing a Cauchy surface. p. 6 Thm 1 connected complete zero-null-curvature base, bounded twice differentiable log, full rescaled convergence. |
| [9](https://arxiv.org/pdf/hep-th/0602260v2), [10](https://arxiv.org/pdf/0809.0005v2), [11](https://arxiv.org/pdf/1211.4628v1) | p. 2 after (4) both curvature and potential reverse. pp. 10,15,17 (10),(21)–(22),(24)–(25) n. 6 interval Casimir term, no finite square. pp. 4–5 counterterm and (16)–(18) spatial derivative anomaly removed; no claim of a published error. |
| [12](https://arxiv.org/pdf/0712.2786v3), [13](https://arxiv.org/pdf/hep-th/0010232v4) | pp. 9–11 (3.2),(3.4),(3.6)–(3.9) tracefree state, negative Euler, Majorana. pp. 7–8 (2.6)–(2.11),(2.13)–(2.16) and following: Dirac, two vector prescriptions, Euclidean vacuum constant half their own parameter. |
| [14](https://arxiv.org/pdf/2308.11040v1) | pp. 9,12,14–16 (2.13a,b),(3.2a–d),(4.1)–(4.6b) and below. Same first, opposite third with compensated sign; +12, separate radiation, plus root rejected as correction vanishes. |
| [15](https://arxiv.org/pdf/gr-qc/9211002v1) | pp. 7,11,13–16 (2.3)–(2.4),(2.10)–(2.13),(3.5),(3.8),(3.12),(3.14): perturbative branches, closed vacuum offset included, division by nonzero speed, differing forcing signs. |
| [16](https://arxiv.org/pdf/0705.3193v2), [17](https://arxiv.org/pdf/0708.0411v2) | pp. 2–3 Condition 1 and explicit well-below-Planck qualification; pp. 2–3 (6)–(8),(15a), Jordan Hessian, separate inequalities and opposite displayed flat scalar sign. |
| [18](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf), [19](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) | p. 3730 §§V–VI, pp. 3313–14 (18)–(24) and subsequent restrictions: perturbative constraints for small corrections, flat vacuum conclusions not transferable to matter or cosmological constant. |
| [20](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) | pp. 1954–55 (3)–(10), 1957–58 (32)–(39), scan `c57d14a515a0`. (9) alone maps $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$; matterless (37) drops high branch at zero cosmological term. |
| [21](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) | p. 2695 lower erratum, (3.3) and second paragraph following: lower limit at beginning, finite probability confined to symmetric bounce among asymptotically classical solutions. Reader extraction lost inequality glyph; direct PDF 403. I do **not** authenticate the printed ratio direction or conventions. |
| [22](https://arxiv.org/pdf/2604.27103v2) | pp. 13–14 (B22)–(B31) signed reversal already present; toy potential curvature negative. |
| [23](https://arxiv.org/pdf/2612.37425v1) | pp. 15,19–22,37–40 (69a), Prop. 3.1 (90)–(96),(111)–(119), (186)–(188),(192)–(194), Thm 5.2 (196),(201),(210): opposite first, same third, chosen reference modes. Tuned zero derivative coefficient, positive subunit scaled load and restricted future stellar half-line, not full-sphere ANEC. |
| [24](https://arxiv.org/pdf/2510.26675v1) | pp. 2,7,9–12 (1.1),(2.8), Thm 3.1(i), Lemma 3.4(i), reversal before (3.4), (3.8)–(3.11); ordinary completeness for positive finite excess; §1. |
| [25](https://arxiv.org/pdf/gr-qc/0505103v1) | pp. 3–4 (4),(7)–(9) and choice below. Multiply (7) by $K_3$, use $\beta=K_3,\alpha=-6K_1,K_1=-2K_3/27$, normalize additive constant in (8) to one before (9). Seam orbit is prior work; do not import doubled contraction in (4). |
| [26](https://arxiv.org/pdf/2612.15761v1) | pp. 9–12 (4.1),(4.4)–(4.5),(4.9)–(4.15) outer positive branch, reduced model and trace integration freedom. |
| [27](https://arxiv.org/pdf/2112.15050v2) | pp. 3–6 (1)–(4),(6),(8)–(10),(14); pp. 8–10 (18)–(23), Thm 1(i)–(iii) and proof, `e0620ece5640`. See §4. |

I checked [20] visually: on the unit cylinder (3)–(5) give time entries $-18,-6,3$, hence second coefficient $-2$ after dividing by three, not $-6$ in (9). The single final contraction also appears in [15] (2.4), leaving a Ricci square in the trace unlike the stated conformally flat variation identity. The mixed lapse term in [20] (39) appears over the cube rather than the fourth power required by squaring proper acceleration. Preserve the component-only dictionary, not an erratum or conclusion from lapse variation. Removing a term at fixed profile is not order reduction.

**Unchecked original editions:** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339), [Simon 1992](https://doi.org/10.1103/PhysRevD.45.1953) publisher PDFs returned 401/403; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) redirect and blocked PDF. No original-equation or priority inference from metadata.

## 7. Evidence and requests

I matched all 99 raw [public files at this pin](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs) bytewise to the checkout, all 83 mapped payloads to both checksum lists and receipt maps. Root theorem types matched modulo whitespace. The [target](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) equals the fenced text including final LF, SHA-256 `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`; [solution](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. Reported accepted, exit 0, both digests match; no proof job or replay by me.

| `anec-` project | Challenge / Main prefixes | Plain / paranoid |
|---|---|---|
| [frw-rigidity-kernels](../proofs/anec-frw-rigidity-kernels/receipts.json) |7073ea57295c / 163415add80a|150 / 152|
| [small-curvature](../proofs/anec-small-curvature/receipts.json) |3d5bbc73cff9 / f66adb512774|79 / 91|
| [effective-coupling](../proofs/anec-effective-coupling/receipts.json) |1407629e2791 / c8a4109196d2|57 / 58,60|
| [m2-gh-6](../proofs/anec-m2-gh-6/receipts.json) |33f2db47a6c6 / 42e3159deaa4|146 / 148|
| [m2-gh-7](../proofs/anec-m2-gh-7/receipts.json) |2df5523797ad / d695ff73807c|160 / 167|
| [effective-coupling-wide](../proofs/anec-effective-coupling-wide/receipts.json) |27848f7b387b / 8afe4e9689c0|120 / 121|
| [effective-coupling-static-wide](../proofs/anec-effective-coupling-static-wide/receipts.json) |94eebbe78717 / b9125fd73d71|123 / 128|
| [effective-coupling-wide2](../proofs/anec-effective-coupling-wide2/receipts.json) |0af3d1e8e98b / 4f6b9ac3bd18|155 / 161|

* A09b Challenge 10–29,39–61; Main 73,428,478,578. Independent real quantifiers, pointwise `HasDerivAt`, I conditional, II identities then global signs then conditional constancy. No forcing, geometry, ends, bounds or state theorem. Challenge hole is not the proof.
* Flat targets 291–305,277–285: three products or Schouten condition plus nonnegative second coefficient for the latter staticity, smooth full chart, law, field equation, nonzero complete null geodesic. No achronality/integrability in the staticity clauses. Strip targets 49–72,62–95 require interior jets and both limits; shifted clause 5 strict with **both** bounds.
* Wide Challenge 48–64,108–134,158–237,246–262, roots 274ff (static 273ff): all components, smooth Lorentzian chart with timelike time gradient, conserved smooth split, single positive conformal pullback, rank-one Schouten form, nonzero all-real affine tangent, absolutely continuous a.e. timelike competitors, integrable **total**. Closed negates WEC with both tests, WEC or NEC with $F$; wall negates two NEC implications only. Hemisphere Main 4475/5647 uses successive squared sech factors and $\operatorname{arsinh}(\tan\eta)$; wall Main 3066/3882 uses **log** height $-\log\cos\eta$. Wide2 includes 27 modules beyond the common seven inputs. Neither extended domain nor DEC is an extra root.
* Lean 4.35.0, both implicit flags false. [Comparator](../proofs/anec-frw-rigidity-kernels/comparator.json) Challenge/Main, `FRWRigid.frw_rigidity_kernels`, nanoda; allowed Classical.choice, Quot.sound, propext. Plain reports nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. Common resolved [packages](../proofs/anec-frw-rigidity-kernels/lake-manifest.json): Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. Mathlib input tag vs requested resolved hash: preserve [manifest warning](../proofs.md#L48-L51), do not refresh away.
* Dec 12 2026 UTC reported creation 06:13:09 and attempt 187 at 06:13:37, receipts finish 06:14:28/06:16:59. First [target](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/Challenge.lean) and [solution](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/src/Main.lean) public entries together `8c403a4e258f` 09:11:40. Backfill does not establish freeze before proof. Ordered attempts, historical packages, build and checker versions, audit trails and raw logs are internal-only or absent, not independently replayable from these exports.

I retrieved the [paper history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md) and hashed each file, oldest first, commit → SHA-256 prefixes:

```text
993b318494bd 0be3e7357931
fdf8f323260f 6e2bf00142ab
cdb6fd77ed6a e26a754dad89
4264879b2963 02662d37bf56
87e3f27df462 ea87cbb8423f
ab624b097dfe 5953222a30ed
b6f0ba6f18d0 8ba4a7acba89
a92111a0293a e5e22e0da114
237a178c5a70 fa63a0578c0a
```

Last observed public v9 Dec 31 22:22:06 UTC, SHA-256 `fa63a0578c0a4b8cf35646f8182ca1685a084b8c49f7621f5cf8e9eed0b7afe4`. Evidence SHA-256 prefixes: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [initial](frw-classification.review.md) `4eb767a99628`, v9 [17](frw-classification.review17.md) `e63f832e170c`, [18](frw-classification.review18.md) `ff5e2bfc5efd`, [closeout and peak leads](../../logs/20261231T220003Z.md) `62436fb89234`, [later .18c/.42 leads](../../logs/20270101T020003Z.md) `59613fc36501`. Missing report 10 is not a vote.

| Requests | Disposition on these bytes only |
|---|---|
| R19a/a.1,b,c,d; original M1–3/P1–4 | Met: implications vs global signs, both affine tails, splitting, directional/genericity/open-subset restrictions, separate central bounds. P1 here concerns the new forced sentence. |
| v3 M1–4/P1–4; v4 M1–4/P1–4.1/E1 | Full action, chart vs extension, total WEC, isolated rays and signed comparison retained. Historical authentication still open. |
| v5 M1–4/P1–4/E1–5; v6 M1–3/P1–3/E1–7 | Scaling, coordinates, positive-set truncation, change of residual, contact/slack and reversal, fixed vs free ratio, reduced Casimir and endpoint/sample distinctions retained. Not a replay of all optimizations. |
| v7 M1–2/P1–3/E1–5 | Signed starts, two clocks, derivative probes, exponent and list copies addressed. No importing variable loads, lapse-action equivalence or multiplet regularity. |
| v8 M1/M1.1/P1–2/E1–5 | Drag retained; positive pair not positive $F$; observer, two rulers, moments and allocation supported. Stopped orbit and pin history separate; synthesis citation 407 explicitly pinned. |
| v9 M1/P1/E1, M2, P2 | Enclosures reproduced, no transition digits or unique window inferred. One cell per band survives stronger parameter. Conditional replication only. P2–3 above are new checks, not changes to prior verdicts. |
| R2–6,R9,R12a–d,R14a–c,R16b–f,S03a–e,S08a–d | Within FRW remit, see §§1–6. Recipe verification, not search history; A02 nonhomogeneous and A03 nonflat. No sharp general joint threshold. |
| R7,S10a–c | Supporting comparison for the wider synthesis; no separate publication, propulsion or pipeline endorsement. |
| R10a–c,R11a–b,R13a–c/e,R15,R17–18,S01–02,S04–05 | No sibling disposition: different covers, nonhomogeneous cuts, tuned open-bounce stability, stationary trace, jet and screen questions are not corollaries. |
| R19e/f, v6 M4, v7 M3, v8 M2/P3, v9 M3/P3, R1,R8,R10d,R11c,R12e,R13d,R16a,S11a–b,S12a–c | Public static match, accessible comparisons and this role’s calculation only. P4 open: missing editions, ordering, clean replay, same-revision reconciliation and human review. |

## 8. Independent executable calculation

Python 3.12.3 standard library. Save the block as `physics20.py` and run `python3 -I - < physics20.py` with assertions enabled. I ran the components in isolated eval, no manuscript inputs or external code. This is arithmetic and interpolation, **not Lean**.

For integer $K$, $m$ panels per unit $y$, store $S$ in units $1/(qm^3)$ and $s$ in $1/m^2$. Integrate $S_y=1-y^2-6s/K$. At $q=1$ use panel extremes for the undamped part; at $q=3$ the exact increment is $3(m^2-i^2-i)-1$. For partial drops and rises still use extremes. Bound growth first, then speed above, then partial drop, then speed below. Apply separately to endpoint starts since the positive-part continuation has decreasing right side and preserves order. At zero $S\ge y-y^3/3-3y^2/K\ge y/4$. Later bound weight using $1-r\le e^{-r}\le1/(1+r)$ on the integrated log decrement. Stop before a possible zero and use $S_y\le1-y^2$ for the remaining height. Bound the missing weight by zero and the last upper value. Integrate the polynomial factors exactly. Output: last included index, upper peak index, lower/upper shares in $10^{-5}$. For the band test the five values determine the quartic uniquely; use the symmetric sum and difference of its internal controls.

The tensor grid has degrees at most $4,2,2,1,1$ in rate, curvature offset and three $Y$ jets, affine in the pair. The forced polynomial check uses 15 distinct values (degree at most 14, including the energy check). Round probes use $\xi$ with $q$ in thousandths before normalization. Evaluate the quotient by a local Taylor jet. Clearing by $q^2,q^4$ gives degree at most $8\deg q+2$ since $X,Y$ numerator degrees are at most $4\deg q+1$, and the null numerator vanishes at one. III uses degree at most 62 by the speed equation. Integer negative nodes are interpolation inputs **not physical samples**; Newton products raise the Bernstein degree one step at a time. De Casteljau subdivision preserves a common positive integer scaling. The two slope tests on III make the central normal and limiting spatial Ricci products sufficient, not the scalar test. Displayed floating values are diagnostics, not interval endpoints.

```python
from math import isqrt,pi
from fractions import Fraction as F

def ceil(n,d):return -(-n//d)
# q=1 uses rectangular undamped terms; q=3 their exact panel integral.
def peak(K,m,q):
    low=high=den0=den1=num0=num1=0
    a=b=10**15 if q==3 else 10**12
    for i in range(2*m):
        left=m*m-i*i; right=left-2*i-1
        def step(z):
            smax=1+isqrt((i+1)*(z+q*max(left,0))//q)
            bottom=z+min(0,q*right-ceil(q*6*smax,K))
            smin=isqrt(i*max(0,bottom)//q)
            ceilA,floorA=(left,right) if q==1 else (3*(left-i)-1,)*2
            return bottom,smin,smax,z+floorA-ceil(q*6*smax,K),z+ceilA-q*6*smin//K
        floor,u,_,ln,_=step(low)
        if i and floor<=0:break
        _,_,v,_,hn=step(high)
        low,high=ln,hn
        if i:a-=ceil(a*(i+1),K*u)
        else:a-=ceil(2*a,K*m)
        assert 0<a<=b and low<=high
        den0+=a;den1+=b
        delta=(i+1)**3-i**3
        num0+=delta*a;num1+=delta*b
        b=ceil(b*K*v,K*v+i)
    assert m<i<2*m-1
    j=i+ceil(high,q*(i*i-m*m))
    num1+=b*(j**3-i**3);den1+=b*(j-i)
    return i,j,200000*num0//(3*m*m*den1),ceil(200000*num1,3*m*m*den0)
for k in (2,3):print('standard',k,peak(k,12000,1))
for k in (2,3,4,5):print('integrated',k,peak(k,36000,3))

def band(a,b,s):
    M=F(261821,100000); T=3*M/4
    def jet(k):
        Z=(M+F(1,10**6))*k-(4*s-1-s*s)*(k*(1+T)-T/2)/(3*s)
        j=s*(2*k-(2*k-1)*Z)
        return Z,M*k-Z,s*(2-Z)-F(67,125),2*k*j-k*k-j*j/4-6*s*k*(M*k-Z)*(1-k)
    # interpolate at 0,1,1/2,1/3,2/3 by solving for end slopes and central value
    r,t,u,v,w=[jet(a+(b-a)*x) for x in (0,1,F(1,2),F(1,3),F(2,3))]
    e,f=r[3],t[3]; mid=16*u[3]-e-f
    # 81*v=16e+32B1+24B2+8B3+f; 81*w=e+8B1+24B2+32B3+16f
    S=(81*(v[3]+w[3])-17*(e+f)-8*mid)/8
    D=(81*(v[3]-w[3])-15*(e-f))/24
    print('band',[int(min(r[i],t[i])*10**6) for i in range(3)], [int(x*10**10) for x in [e,(S+D)/2,(mid-4*S)/6,(S-D)/2,f]])
for a,b,s in [('2/3','.867','5/2'),('.867','.877','2.31'),('.877','1','9/4')]:band(F(a),F(b),F(s))
from itertools import product
from math import comb
# Evaluate polynomials on an unisolvent jet grid using the two sectional curvatures.
runs=0
for eps,H,x,Y,J,T,(a,b) in product((-1,1), range(-2,3), range(3), range(-1,2), range(2), range(2), [(0,0),(1,0),(0,1)]):
    X=H**2+x; U=2*X+Y; dh=Y+x; du=4*H*Y+J; ddu=4*dh*Y+4*H*J+T
    plane=-eps*(dh+H**2); orbit=-eps*X
    lamb=(3*plane,)+(plane+2*orbit,)*3; hess=(-6*ddu,)+(-6*H*du,)*3
    r=sum(lamb); r2=sum(z*z for z in lamb); box=sum(hess)
    rho=3*(X-b*X**2+a*(Y*U-2*H*du)); n=-2*Y*(1-2*a*U-2*b*X)+2*a*(ddu-H*du)
    for index,(z,t) in enumerate(zip(lamb,hess)):
        first=2*(t-box-r*z)+r**2//2
        third=z*z-2*r*z//3-r2//2+r**2//4
        assert 6*z-3*r-eps*(a*first+6*b*third)==6*eps*(rho-(index!=0)*n)
    assert 2*H*Y*(1-2*b*X)+a*(J*U+Y*du-2*dh*du-2*H*ddu)+H*n==0
    runs+=1
print('jet tuples',runs)
# h=(L tanh(x/L))^3. Check the forcing polynomial and energy identity.
for L in [6,100]:
    for y in range(-7,8):
        u=F(y*y,L*L);r=1-u;h=y**3;v=3*y*y*r;w=6*y*r*(1-2*u);j=6*r*(1-9*u+10*u*u)
        n=j+3*h*w+(6*v-1+2*h*h)*v
        d=h**4-h*h-v*v+6*h*h*v+2*h*w
        assert n==3*r*(2*(1-9*u+10*u*u)-y*y+6*y**4*(4-5*u)+2*y**8)
        assert 2*h*(w+3*h*v-h)+F(4,3)*h**4==v*v+d-h*h+F(1,3)*h**4
    print('forced',L,12*L**6,1-6*L**6,8/L,16/L**2)
for k,first,num,ratio in [(680,-820,6,F(2044287,98150000)),(616,-1080,10,F(3282,100000))]:
    scale=360*pi*float(ratio)/num
    print('round',k,round(scale,5),round(6*(1-first/500+(1000/k)**2)*scale,5))
from math import lcm
# Input: polynomial values at 0,-1,...,-d. Newton basis -> Bernstein by degree raising.
def certify(vals,levels,cut=0):
    a=list(map(F,vals));c=[];fac=1
    while a:
        c.append(a[0]/fac);fac*=-len(c);a=[y-x for x,y in zip(a,a[1:])]
    while c and not c[-1]:c.pop()
    if not c:assert not cut;return
    t=[c.pop()]
    while c:
        b=c.pop();k=len(c);n=len(t)
        t=[b+((n-j)*k*t[j%n]+j*(k+1)*t[j-1])/n for j in range(n+1)]
    den=lcm(*(x.denominator for x in t))
    def visit(t,h):
        if min(t)>=cut:return
        assert h>0
        l=[];r=[]
        while t:
            l.append(t[0]<<(len(t)-1));r.append(t[-1]<<(len(t)-1));t=[x+y for x,y in zip(t,t[1:])]
        visit(l,h-1);visit(r[::-1],h-1)
    visit([int(x*den) for x in t],levels)
def value(cs,x):return sum(c*x**i for i,c in enumerate(cs))
def der(cs):return [i*c for i,c in enumerate(cs) if i]
rows=[(680,[-820,485,-446,289,-129],10,14,2631,1813),(760,[-558,223,-195,109,-57],14,20,2229,1517),(821,[-388,101,-88,38,-24],20,28,1759,1238),(616,[-1080,868,-980,1035,-1008,669,-235],7,F(17,2),3282,2609),(615,[-1069,817,-890,898,-850,550,-194],F(17,2),10,2674,2212)]
for K,cs,l,r,a,b in rows:
    coeff=[1000]+cs
    assert sum(F(c*comb(2*i,i),4**i*K) for i,c in enumerate(coeff))<1
    f0,f1,A,d1,d2,xc=map(F,('.0065','.04','2.1','.24','.15','1.20') if K>620 else ('.01','.09','2.3','.30','.37','1.30'))
    def quantities(x):
        # third order Taylor coefficients in xi, evaluated around x
        q=[F(value(coeff,x))];z=coeff
        for i in (1,2,3,4):z=der(z);q.append(F(value(z,x),[1,1,2,6,24][i]))
        e=1-x;B=[1-2*e*q[1]/q[0]]
        for i in (1,2,3):B.append(((1+2*i)*q[i]-2*e*(i+1)*q[i+1]-sum(q[j]*B[i-j] for j in range(1,i+1)))/q[0])
        X=x*B[0]**2+e*q[0]**2/K**2
        G=[(1+2*i)*B[i]+2*x*(i+1)*B[i+1] for i in range(3)]
        Y=e*(G[0]-q[0]**2/K**2)
        Q=G[1]-2*q[0]*q[1]/K**2; Y1=e*Q-G[0]+q[0]**2/K**2
        Y2=2*(e*(G[2]-(q[1]**2+2*q[0]*q[2])/K**2)-Q)
        J=2*e*Y1
        HJ=x*B[0]*J
        DD=e*J+4*x*e*(e*Y2-Y1)+3*HJ+4*Y*(e*G[0]-x*B[0]**2)
        return q[0],X,Y,J,DD,HJ+4*x*B[0]**2*Y
    m=quantities(0)[2];qq=quantities(F('.27')); jj=quantities(F('.16'))[3]
    vals=[quantities(-i) for i in range(8*len(cs)+3)]
    for alpha,chi in [(F(a,100000),l),(F(b,100000),r)]:
        beta=alpha*chi
        def tests(i,values):
            q,X,Y,J,DD,hd=values;U=Y+2*X;f=1+2*alpha*U-2*beta*X
            N=-2*(Y*f+alpha*DD);rho=3*(X-beta*X*X-alpha*(Y*U-2*hd))
            return [q-100,1001-q]+[z*q**2 for z in (m-Y,m+Y,f-f0,xc-2*beta*X,U,F('.77' if K>620 else '1.2')-6*alpha*U,X+Y,3*X+Y,A-3*beta*(X+Y),A-beta*(3*X+Y))]+[z*q**4 for z in (N/(1+i)-F('1e-6'),rho-F('1.9'),2*rho-N-3,rho-N)]
        for v in zip(*(tests(i,col) for i,col in enumerate(vals))):certify(v,3)
        X,Y=qq[1:3];assert 1+2*alpha*(Y+2*X)-2*beta*X<f1 and 2*beta*X>xc-F('.14' if K>620 else '.08')
        assert 3*beta*(vals[0][1]+m)>A-F('.3')
        assert alpha*F('.16')*jj*jj>(d1*m)**2 and alpha*abs(vals[0][3])>d2*m
    print('row',K,min((l-2)*a,(r-2)*b)*F(120,K**2))
P=[F(n,10**6) for n in (1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102)]
A0,B0=F('.20430778'),F('.47253815')
g=[x-y for x,y in zip(P+[0],[0]+P)]
def flat(x):
    G,H,J=(value(z,x) for z in [g,der(g),der(der(g))]);p=value(P,x)
    n=-1+2*B0*x+A0*(6*G+6*x*H+2*G*H+4*x*(H*H+G*J))
    r=3*(x-B0*x*x+A0*(G*G-6*x*G-4*x*G*H))
    return p-F('1.749'),-H-F('1.6'),H+F('2.321'),n-F('3.86e-8'),r-G*n-F('1.58'),2*p*n-F('.000000176'),F('2.47975')-6*A0*(G+2*x)-F('5.10e-7')
for col in zip(*(flat(-i) for i in range(63))):certify(col,10,1)
x=F(1,4);print('III',float(3*B0*g[0]),float(1-4*A0-2*B0),float(A0*(value(g,x)*value(der(g),x)/g[0])**2),float(-2*A0*g[0]*g[1]))
```

Observed stdout, in block order:

```text
standard 2 (12471, 12476, 53309, 53490)
standard 3 (13880, 13884, 73988, 74161)
integrated 2 (37418, 37422, 53369, 53429)
integrated 3 (41644, 41647, 74046, 74101)
integrated 4 (44870, 44873, 90178, 90232)
integrated 5 (47266, 47268, 102870, 102916)
band [1381028, 364445, 244384] [599063929, 830145185, 1004568101, 897282682, 47110852]
band [1604705, 665282, 345336] [1030747, 1565499, 1614570, 1148443, 136589]
band [1592346, 703823, 13565] [22407599, 162689899, 277186156, 322869023, 236261321]
jet tuples 1080
forced 6 559872 -279935 1.3333333333333333 0.4444444444444444
forced 100 12000000000000 -5999999999999 0.08 0.0016
round 680 3.92602 113.13137
round 616 3.71185 129.06901
row 680 7893/1445
row 760 20061/3610
row 821 3799440/674041
row 616 123075/23716
row 615 139048/25215
III 2.47974931813245 -0.76230742 0.31957758477022685 1.14429136389128
```

**Disposition:** no physics veto on the scoped analytical comparison. Preserve the release hold; independent human review is still necessary.
