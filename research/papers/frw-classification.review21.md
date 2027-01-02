<!-- review: correctness 007069c10aa8f58df959d9dc93c75696ef1fc96648dd6b59fe0810028385ed12 -->
# R19 v11 · Independent correctness review

**FRWMathXI · GPT-6.3 Astra · agent review. Verdict: retain the scoped mathematical claims, minor clarification; HOLD submission.** [Manuscript](frw-classification.md), 194462 bytes, SHA-256 `007069c10aa8f58df959d9dc93c75696ef1fc96648dd6b59fe0810028385ed12`. This is neither human review nor fresh proof replay. I used static exports and primary texts, not live proof projects. I executed only my own calculations, not the evidence or its commands.

## Abstract

For the four-dimensional prescribed, unreduced local law I find no counterexample to I with signs conditional on positive $Y$, II with **global residual NEC**, or the separate full-flat end arguments. On the whole flat chart with global residual NEC and both affine tails, the analytical bracket $261/127<c_{\rm flat}<2.47975$ survives; my separate lower comparison gives $657/319$. For positive coefficients, the small-drive translation works uniformly through two rate derivatives, but at $(1,9/4)$ unit-height spikes can give any limiting second variation in $[5/2,19/6]$. The slow equal-coefficient example passes $.08,.0016$ but costs $A=1.2\cdot10^{13}$. On zero-residual A every constant assignment passing **all** past portions loses positive remaining action derivative. In the [separate six-field note](../../logs/20270102T040003Z.md) a **whole-line** pass is different: I confirm the minimum under the stated two prescriptions, with $f_g\ge169/17900$ but $\inf F<-3.682$, $A>26.81$ and $\ell_P^2 H_\infty^2>12$. No quantum state or viability inference follows.

## 1. Findings and evidence lock

* **R19v11M1 · precision, abstract L11 versus §3.1.** Repeat “on the full flat chart, for fixed $\alpha,\beta>0$” in the new paragraph; specify one active side and the weighted translation for the small-mass limit. The adjacent paragraph and body support this reading, but these hypotheses matter. At the zero pair the same prescription gives $\dot H=-N/2$, so already a smooth positive pulse supported in $(1,2)$ leaves a *negative* constant future rate and a missing affine tail. Translating by the log of the unweighted mass misses the entire delay for a translated trigger. This is not a counterexample to the body.
* **R19v11M2 · quantitative finding outside the draft.** In §3.2 all five **unchanged** bands work at $T_0=219/100$, including the cap at one and the clipped product. Thus $c_{\rm flat}>657/319$ analytically (§3 below). No new search, sharpness, required retuning or formal upgrade implied.
* **R19v11M3 · separate R19v11E1–3, A08a.41j–l.** Supported as a fixed-dictionary, free-gravitational-compensation result, not a contradiction to v11. Independent $K=12$ enclosure and joint cost bounds in §4. Do not present this as a state, a Dirac-count optimum or a result in the manuscript.
* **R19v11M4 · open release gates.** Require reconciliation with independent physics review on these exact bytes, authenticated missing editions and ordered build evidence, independent clean replay, and a **human QFT-on-curved-spacetime specialist before submission**. Include continuation of one state, subtraction, compensation, order selection, fluctuations and validity. Missing evidence or a disputed result keeps the hold.

Inputs (SHA-256 prefixes): [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [original findings](frw-classification.review.md); v10 [correctness 19](frw-classification.review19.md) `1ee3629e78871e94`, [physics 20](frw-classification.review20.md) `cf12b561ea4da88b`, [closeout and E1–3](../../logs/20270101T130003Z.md) `22c44cff4b48d601`; [E4](../../logs/20270101T140003Z.md) `a41b855f84c3`, [phase check](../../logs/20270101T150003Z.md) `59afba69ec97`; [E5](../../logs/20270101T170003Z.md) `d5fc92bbbf6a`, [four-band variant](../../logs/20270101T180003Z.md) `cd16cf824021`, [E6](../../logs/20270101T190003Z.md) `aa85e241da35`, [E7](../../logs/20270101T200003Z.md) `20ce28d3d399`, [E8 and domain qualification](../../logs/20270101T210003Z.md) `b1ded23d146d`. For the separate [Jan 2 note](../../logs/20270102T040003Z.md) **only bytes 1–5015**, SHA-256 `841537fc52dad47a5ca4f605a97efd83aae1d51c2cc803d89c90f63bce85918d`. Earlier reports are leads, not verification of v11. Reference numbers below follow the paper.

| Symbols | Meaning here |
|---|---|
| $G,T^Q,D$ | Einstein total, local prescription, residual $G-T^Q$; subscript $r$ for reassignment |
| $a,t,H,k,X,Y,U$ | Scale, cosmic time, logarithmic rate, reference spatial curvature, $H^2+k/a^2,\dot H-k/a^2,Y+2X$ |
| $\epsilon,R,\rho,p,N,f,F$ | Normal sign, scalar curvature, cosmic residual density, pressure, sum, $1-2\alpha U,f-2\beta X$ |
| $\eta,\ell,\mathcal I,A,D_j$ | Conformal time, chart affine parameter, total geometric integral, joint product amplitude, relative normal derivative ratios on the first coefficient length |
| $x,\Omega,Q,b_9,\Psi$ | Inverse scale, (5) brackets with their cubic weight, $\beta+9\alpha$, negative-first primitive of §3.1 |
| $p_N,d_N,E_N,M_N,H_+,h_N$ | Outward derivative of rate, negative third of density, forced energy, drive mass, rate ceiling, active limiting rate |
| $m_N,C_N,s_N,\lambda_N,P_{\rm pk},g_N$ | Active mass, growing coefficient, shift, growth rate, limiting peak, $\alpha H_A'''$ |
| $T_0,b_0,k_m,K_0,h_0,v_0,y_0$ | Budget parameter, reciprocal of $1+T_0$, coefficient ratio divided by four, its cap at one, normalized squared rate and derivative, $b_0/f$ |
| $q_m,t_m,n_m,p_m,\mathcal J_m,s_m,B_m$ | Band coordinate, normalized excess, $h_0/y_0$, two band parameters, logarithmic slope, speed coefficient in §3.2 |
| $K,y,s,S,W,Y_*,R_*,R_{\rm line},c,q$ | A only: $\sqrt{\beta/\alpha},\sqrt\beta H,dy/d(t/\sqrt\alpha),s^2/y,1/a$, first terminal height, maximal past and whole Euler shares, box multiplier, negative field ratio $-c/K^2$ |
| $h_\circ,g_\circ,v_\circ,m_\circ,M_j$ | On A: $y/K,s/K,s/y,\sup\lvert g_\circ\rvert$, weighted moments of $h_\circ$ |
| $Q_1,Q_3,f_g,\ell_P,\kappa,n_s,n_M,n_v$ | Box and Euler terms, remaining action derivative, Planck length, full matter-action coefficient, scalar, Majorana, vector counts |
| $h,\nu_b,y_b,g_b,r_b,w_b,C_r$ | Positive limiting bounce rate, reciprocal power, squared rate fraction, normalized speed, density and reduced sum, transferred radiation constant |
| $v,W_c,C,\Xi,\chi,\sigma,K_q,q_c,\xi$ | Closed inverse scale, $v'+v\tan\eta$, $2\beta+4\alpha$, calibration factor, $\beta/\lvert\alpha\rvert$, row frequency, row constant, polynomial, squared hyperbolic tangent |

## 2. Reduction, scalar clauses and reaching the ends

**Reconstruction, §§1, 4.2.** At a point use $g_{nn}=\epsilon$, spatial units with $a=1$ there and tangential reference metric $m/(1-\epsilon k m(x_{\rm tan},x_{\rm tan})/4)^2$, $m=\operatorname{diag}(-\epsilon,1,1)$. The normal connection slots are $-\epsilon H g_{ij},H\delta^i_j$; the tangential slots vanish at the origin but their derivatives do not. Contracting gives mixed Ricci $-\epsilon(3(X+Y),3X+Y)$ with weights 1 and 3, scalar $-6\epsilon U$, mixed scalar Hessian $-6(\ddot U,H\dot U)$. Schouten metric coefficient $-\epsilon X/2$ is unique by the rank of a difference of two rank-one terms; the corresponding Ricci eigenvalue is twice the coefficient plus $R/6$. No smooth eigenframe or derivative of the rank witnesses is used.

Applying both polynomials with **actual** coefficients $(-\epsilon\alpha,-\epsilon\beta)$ gives mixed residual $\epsilon(\rho,\rho-N)$ where
$$
 \rho/3=X-\beta X^2+\alpha(YU-2H\dot U),\qquad N=-2YF+2\alpha(\ddot U-H\dot U).
$$
The squared-Ricci difference on the cosmological side yields $H^{(3)}_{ll}=-2XR_{ll}$; only $f$ is differentiated. Since $\dot X=2HY$, the remaining conservation term is $3\alpha U(\dot Y+4HY-\dot U)=0$, also at a turn. Tangential divergence vanishes by symmetry. §8 starts with the connection, not a fitted fluid.

**I.** Both signs are required **only** when $Y>0$. Reverse time to arrange $\dot U/a\ge0$ at such a point. Strict growth of this quantity keeps $a^4Y$ positive on the forward component, ruling out a finite endpoint. Persistent $U<0$ would give $0<\mathrm{const}\le a^4Y<-2ka^2$ and thus a scale floor contradicting increasing $U$ with slope bounded below. Once $U\ge0$, $\ddot a\ge a^4Y/(2a^3)$ forces expansion. The two product comparisons work for the first constant at most $\dot U/(6a)$ and the second at most $3/8$ times the first, with the initial constraints included. They force $a^{-1/3}$ through zero. Pointwise derivatives and the mean value theorem suffice; strictness matters by the half-power with $F=0$.

**II.** Apply $\partial_t-3H$ to the inner brackets. The cube in $\dot Q$ is $(-Hx)^3$. Nonincrease of $\Omega$ is equivalent to $N_0\ge-6H^2+4b_9H^4$. With **global** residual $N_0\ge0$ and $b_9\le0$, $\dot\Omega\le-6H^2x^3$; constancy implies staticity, not automatic constancy. For $H=-t^3,(\alpha,\beta)=(1,-9)$ the rise set is empty while $(N_0,\dot\Omega/x^3)=(-12,12),(246,-252)$ at 0 and 1. At the zero pair $2+\sin t$ disproves necessity of global NEC, positive constant rate disproves automatic constancy and rate $-1$ permits increasing $Q$.

**Ends are analytical.** Affine length is proportional to $\int a\,dt$; one complete nonzero null geodesic requires both tails. With $Y\le0$, for $k<0$ orient toward expansion; monotone $X$ and past exponential collapse give $\dot a^2\ge-k/2$ eventually, impossible. A nonzero flat rate loses one tail. On the full sphere a line bounds duration by $\pi$. Convexity of $v/\cos\eta$ in $\tan\eta$ excludes shorter strips by endpoint sequences $v\to0$, and any nonzero slope at full width by infinite cosmic times.

For the wedge, the weighted argument requires integrable forcing in the affine Riccati equation for $Hx$; after proving both limits zero its positive term of order $L_0^{-3}$ beats the $O(L_0^{-4})$ boundary. The unrestricted proof instead clips a small rate interval at $\alpha=0$, or orients nonzero $\Omega$ uniformly negative for the future. If $H\to0$ and $a$ has a floor, translated unit averages of $a^3\Omega$ tend to zero after moving derivatives, a contradiction.

* Positive first coefficient: a nonnegative local maximum conflicts with the strict derivative of $\dot H+3H^2$; persistent nonnegativity yields summable doubling times of $a^3$. On the eventual negative tail minima of $-H$ tending to zero or upward crossings of small negative derivative levels yield nonpositive density limsup along a sequence. Conservation gives $\rho\le0$ there. The increasing primitive of the contraction derivative minus $3H^2/2$ must stay negative to avoid quadratic blowup. It yields integrable, bounded contraction with bounded derivative, hence the impossible zero rate and scale floor.
* Negative first coefficient: $\dot\Psi=N-6\alpha\dot H^2$. A finite limit gives vanishing unit oscillations. Bump averages exclude unbounded starting values and confine the connected cluster set to a finite polynomial level. Bounded scale ratios and bounded averages force an upper scale bound, hence zero limiting rate. Integrating the lower rate inequality costs bounded boundary terms and $O(\int\dot H^2)$, giving the contradictory lower bound. For divergent $\Psi$ I recover the rescaled energy derivative $u_fn_f/(2|\alpha|)-4p_fE_f/3$ in the paper's variables. The speed ceiling on $u_f>0$ gives $E_f\ge v_f^2/8$ above $12|\alpha|u_f^3=1$, and the elementary bound suffices below. Thus the positive energy part controls fourth powers there. Restriction of $\log R_f$ to that set by zero is locally Lipschitz since all internal boundary values match. Vanishing translated unit mass of $|u_f|+I_f'$ would force uniform smallness of $u_f$ on the latter half by the upper derivative bound on its square, then $v_f\to0$ in local square mean by integration by parts, contradicting the nonzero distributional forcing. Choose the growth cutoff **after** the positive-set estimates: either the denominator grows exponentially or the scale decays exponentially. Arbitrary switching still loses an affine end.

For $\alpha\ne0,b_9>0$ the two affine endpoint values of $w_b$ are positive for $\nu_b$ close to three with $\alpha(3-\nu_b)>0$, then large $h$. For negative first and positive second, density alone excludes $\beta H^2>1$ by growth of the oriented absolute rate past a quadratic derivative barrier; the bounded-rate primitive then gives staticity with NEC. For $-9<\beta/\alpha<0$ with positive first coefficient the dominant gap is decreasing or concave with positive endpoints. At zero ratio use the half-power; above it use A. Thus the universal NEC region is $\alpha=0$ or $b_9\le0$, WEC and DEC $\alpha\le0$ or $b_9\le0$. No unconditional statement about endpoints is hidden inside II.

## 3. Forced continuation and amplitude attack

**Onset and continuation, §3.1.** Prescribe smooth integrable $N\ge0$, not a fixed matter law. Restrict to each outward side **before** finding the infimum of positive times of the input (include time zero); the empty set leaves a static side. The negative-side flat-contact example in the text distinguishes this from intersecting global support. With zero rate jets through order two, $H'''(0)=N(0)/(2\alpha)$. The linear displacement kernel for $p_N$ with coefficients frozen along the local solution starts at zero with unit velocity, hence is positive just above the diagonal uniformly near onset. Every initial post-onset interval sees positive mass. Thus $p_N,H,d_N>0$ immediately there. While $H>0$, $d_N'=HN\ge0$; a later zero would have $d_N=-\alpha p_N^2$. No singular division is needed.

I get $2HE_N=\alpha p_N^2+d_N-H^2+\beta H^4/3$ and $\dot E_N=N/2-3\alpha p_N^2$. The upper energy bound $M_N/2$ gives $H\le H_+$ from $\beta H_+^3-3H_+=3M_N$ and $\alpha p_N^2+d_N\le H(M_N+H)$. Hence the stated lower estimate for $F$, a late rate floor and a bound on $\dot p_N$ from the regular energy. This excludes finite escape even for unbounded smooth integrable drives. The cubic floor gives finite squared-speed integral, so uniform continuity gives $p_N\to0$. Limiting energy and positive limiting $d_N$ restrict the connected rate cluster set to finitely many roots; the regular expression then gives a limit of $\dot p_N$, necessarily zero. Thus $\beta h_N^4-h_N^2=d_{N,\infty}>0$, $A\ge\max(12\alpha,3\beta)h_N^2>3$ and $\inf F<-1-4\alpha/\beta$. $D_1$ is finite, $D_2$ finite iff the drive is bounded (disjoint height-$j$ bumps of width $j^{-4}$ defeat finiteness). Static or exponentially growing ends give absolute convergence and zero $H/a$ limits. For nonzero drive the total is $-2\int H^2dt/a<0$, the residual integral positive and the model still more negative. A delayed launch from a static interval cannot be an autonomous smooth canonical scalar at its critical point.

**Weak pulses, E1–4 of v10.** Linear response from rest is convolution with $(\cosh(\lambda_N t)-1)/2$. In all three entries the omitted future growing integral, constant and decaying terms cost $O(m_N)$ uniformly; each full linear entry is also $O(C_N e^{\lambda_N t})$. The latter estimate, not division by $C_N$, closes the early bootstrap: convolution of the quadratic remainder with the propagator costs $O((C_N e^{\lambda_N t})^2)$. This works for arbitrarily delayed, split or narrow pulses. Subtracting the integrated input from the highest entry restores compact equicontinuity. The unforced limit is unique: a difference $O(e^{-2\lambda_N L'})$ at $-L'$ amplifies by only $O(e^{\lambda_N L'})$ to fixed early time because the variable linearization error is integrable. Later compact convergence follows by continuous dependence with small forcing primitive. The early integrable envelope fixes the past scale to one.

Energy can rise after $s_N+L'$ by at most $m_N/2$. First decrease mass, then increase $L'$: the unique cubic minimum confines rate and speed, the regular energy also confines acceleration. Hence translated uniform convergence through order two, not global uniform scale convergence. Early and late total tails cost $O(e^{-2\lambda_N L'})$ and at most $2\sup H/a(s_N+L')$. Add one copy per active side at unit frequency at zero; moving the observer or alternating the number of sides need not preserve this limit.

In $\alpha H'''$ the unforced background tends uniformly to $g_N$, the extra term is $N/2$. Near either signed extremum one can choose small-drive points on every fixed interval by the mass bound. Near-peak points add the lower bound $P_{\rm pk}/2+\min g_N$; nonnegativity bounds the norm by the larger of the background norm and $P_{\rm pk}/2+\max g_N$ in the limit. A height-$P_{\rm pk}$ spike of width $\delta^2$ at fixed phase relative to a trigger of mass $\delta$ changes its weighted mass relatively by only $O(\delta^2)$. On the spike the background is asymptotically constant; extreme absolute values occur at either endpoint of the added range. This fills the interval. At the logistic seam $g_N=u(1-3u/2)/6$, $u=\operatorname{sech}^2(t/2)$, so endpoints $-1/12,1/36$ and speed norm $1/6$ give $[5/2,19/6]$ for unit peak. A spike fixed early gives 3. Vanishing peak recovers $1/2$; peak tending to infinity gives divergence.

**Slow countertest.** For $\sqrt\alpha H=(L_N\tanh(t/(L_N\sqrt\alpha)))^3$, equal positive coefficients, the residual polynomial follows by the chain rule (§8). On the first half in squared tangent the lower polynomial $2-1.5y_N^2+9y_N^4$ is positive; above half $y_N^2\ge18$ makes the eighth power dominate. The positive periodic angular derivative, not its primitive, extends analytically; invert the increasing primitive for the negative potential and use conservation. The speed maximum $3L_N^2/4$ and bounds $6L_N,12$ on the next derivatives give $D_1\le8/L_N,D_2\le16/L_N^2$. The tail saturates the quadratic product envelopes, giving $A=12L_N^6$, $\inf F=1-6L_N^6$. This does not approximate a weak drive or perturb a fixed scalar law.

**Five bands, E5–8 of v10.** On the full time axis a spatial Ricci or scalar upper excess would force quadratic blowup in one orientation. Thus $3|\beta|H^2,12|\alpha|H^2\le A$ and $F\ge1-A$ in flat space. Negative or zero first coefficient uses the bounded-rate primitive at these budgets (zero pair directly), positive first with nonpositive second uses $F\ge f>0$. For positive coefficients let $T_0$ be the budget parameter as in §3.2. The derivative of the numerator contributes $-N+3H\dot f+\beta H^2\dot H B_m$ with $B_m=1+3p_m+\mathcal J_m(3q_m-5n_m)$, because $n_m$ is a fixed multiple of $H^2$. No extra differentiation of the slope when $\log g_m$ is an integral. After elimination of the pivot the lower Schur complement is
$$
 2-T_0y_0[n_m(1-P_m)+(1+t_m-2n_m)B_m]
 -\frac{T_0^2y_0^2[n_m(1-P_m)-t_m(1-p_m)]^2}{4[1-T_0y_0t_m(1-p_m)/2]} .
$$
The sign of $B_m$ justifies using the upper speed. At $k_m>1$ one may replace $k_m$ by one only as a lower bound for $2h_0+v_0$ when the defining bracket is nonnegative; otherwise $y_0<b_0$ suffices. Hence $0\le t_m\le q_m$, $t_m\le n_m\le K_0$, $y_0\le(1+q_m)/[1+q_m+T_0(q_m-t_m)]$. Clip **$y_0t_m$** to $[0,q_m]$ off-range: clipping $t_m$ alone could leave a pole at $y_0=2/[T_0(1-p_m)]$ in the final band. The resulting slope is continuous and the integrating factor positive $C^1$. On the comparison interval the complement is concave in $y_0$; zero gives 2, the upper edge gives exactly the polynomial in the paper after positive multiplication.

The earlier constant obstruction at $189/95$ has discriminant $400-4(59)(7)<0$ in the combined identity; it is not a dynamical obstruction. For .18k,n the earlier middle perturbation gives $\epsilon T_0$ times the contact gain, with losses in $1-y_0$ and distance from contact. Substitution gives the positive `early` margins below. For .18o,p set $p_m=0,\mathcal J_m=T_0/[5(1+T_0)]$ on $[1/3,.87]$; `mid` and `outer` reproduce both middle minima and outer edge tests. No need to rely on these weaker searches: .18q proves all their claimed exclusions directly in the same class. In particular the 875 controls, five pivot reciprocals, five speed margins and the small-band endpoints $3/4,839/4096$ agree. **M2:** keeping all rows, substitute $219/100$ instead of $87/40$. Small endpoint $3359/25600$, least edge control $98401607633/40000000000000$, all signs strict. Compactness allows a further common increase. Bounded $g_m/f$ and inverse then give $dV_m/d\ell\le-\mathrm{const}\, V_m^2$; either strict sign loses one complete end. Vanishing forces $H=0$. This proves the strict strengthened bound, not optimality.

At the upper end III needs a separate scalar bound, not just the center time product. §8 verifies both and the dominant gap. A fixed-speed optimum exists by compactness and must touch $w_b=0$ since strict slack permits a common reduction. Even endpoint contact excludes a positive transfer if the speed factor tends to two with finite nonzero $a^4(1-y_b)$. No attainment over free profiles follows. For the fixed large-ratio limit, orient the **signed** rate and start at arbitrarily small positive rising heights: a transverse crossing preserves speed but reverses acceleration; otherwise the start has zero speed or finite integrated past speed. Strict growth of $a^3\partial_Ap_A$ maintains the rise up to $1/2$. Integrating the density identity forward and backward bounds the loss by the integral of the undamped speed to the required order. The initial square absorbs the term linear in initial speed. Send the starting height to zero **first**, then take large ratio. At $\sqrt{3/2}$ the correction is $9(1-\sqrt2)$; the nondegenerate first-visit maximum on A permits only $O(K^{-1})$ improvement locally, with a fixed leading gap outside. No zero-jet launch of A.

## 4. First visits, assigned integrals and the independent six-field test

**A, §§3.1, 5.1, 5.3.** In $t/\sqrt\alpha$, $\sqrt y$ moves in potential $(y^3-3y)/24$ with drag $3y/K$. The positive unstable arm loses energy strictly between distinct finite visits. A negative sublevel traps it in a compact positive well; only the unit equilibrium can be invariant at constant limiting energy. Zero density and conservation give $D=0$ since $H>0$. Past exponential decay permits normalization at scale one, the future scale grows exponentially, $H/a$ vanishes at both ends, and the total integral is negative and absolutely convergent. This is the arm approaching zero only at infinite past time. The substitution and potential are **already** in [25] (see §6); the seam is not a newly discovered exact solution.

First visits maximize absolute speed at fixed positive height. Comparing $v_\circ^2$ with $(1-d_\circ h_\circ)^2$ gives a linear difference equation with integrating factor asymptotic to a positive multiple of $h_\circ$ at zero. The forcing has sign given by $(d_\circ^2-K^2)h_\circ^2+(4d_\circ-6)h_\circ(1-d_\circ h_\circ)$. Thus $d_\circ=\max(3/2,K)$ gives the lower barrier, slope $K$ the upper one below the seam. No first stop below one in $y$ is possible; a stop at one would be equilibrium. Above the seam the equilibrium in real focus coordinates has limiting angular speed magnitude $\sqrt{1-9/(4K^2)}$, hence a finite first peak, never revisited.

At the speed maximum $m_\circ\le\min(1/3,\sqrt3/(2K))$. The quarter probe with drag gives $(3/4-9/(16d_\circ))/(4d_\circ m_\circ)\ge\sqrt3/8-1/16>.154$ as a lower bound for $D_1$. For $K\ge3/2$ the half probe gives $K m_\circ\ge1/4$, so the maximum gives $D_2\ge2K m_\circ\ge1/2$. Otherwise $h_\circ=1/3$ gives $-3\partial_\circ^2 g_\circ\ge1/8$, enough for $D_2\ge1/8$. For $K\ge10$ the hit at $y=1/\sqrt2$ improves the first bound to $2(\sqrt2/3-9/40)/\sqrt3>.2845$. Below the seam the increasing envelopes $h_\circ+(j-K)h_\circ^2$ give $A=12/K^2$, $\inf F=-1-4/K^2$. The reciprocal-scale barriers integrate to $.8<-\sqrt\alpha\,\mathcal I<1$ at one and equality at $.8$ at the seam. Second-length ratios may both pass at $K\le1/60$ but then $A\ge43200$.

**Shares.** Integrate in $\log a$ with weight $1/a$. The derivatives of $2h_\circ^2 v_\circ$ and $h_\circ v_\circ^2$ have zero weighted boundary terms and eliminate the common weighted $h_\circ v_\circ^2$ moment, giving $M_3/M_1=15/(12K^2+28)$. This clock survives turns but not a stopped branch. The Euler integral is $-(4\beta/3)\int H^4dt/a$ by parts, hence $R_{\rm line}=5K^2/(6K^2+14)$. Both Euler and box integrals are negative.

For past portions retain the finite endpoints. Both $\int W\,dy$ and $\int 2y^2W\,dy$ from the infinite past are positive by parts **before** multiplication by $-2/\sqrt\beta$. The running share increases on the first rise. Decreasing weight gives $R_*<2Y_*^2/3$ by strict negative covariance, so $2y^3/3-R_* y$ has its unique maximum on the visited interval at $Y_*$. Subtract that maximum and integrate by parts from the first peak: the endpoint term is nonpositive and the bulk strictly negative, including for infinite final time. Later descents need not define positive measures. All past portions pass iff $R_*<1$ and $c\le-R_* /(1-R_*)$, since the past limit forces $c\le0$ and the sign of the total is negative. This is not a future-ray or connected-window result.

The four printed mesh results agree exactly. My integrated mesh gives $[.53356,.53444],[.74032,.74113]$ at $K=2,3$, respectively below $36/67$ and above $81/112$. Both lower-vector **whole** integrals are positive: ratios to the negative total $-14/589,-117/527$. Yet $f_g=1-(1-c)\alpha R/3$ starts at one and tends to $-5/31-4/K^2$, namely $-36/31,-169/279$. Generally a whole-line pass forces $f_g(+\infty)\le (K^2-14)(K^2+4)/(K^2(K^2+14))$. For $K^2\ge14$ use the stronger past test at the finite peak. On common rises the difference of $S$ at increasing $K$ has positive source $6s_1(1/K_1-1/K_2)$ and coefficient $6y/[K_2(s_1+s_2)]$, bounded at zero and integrable even at a common simple terminal zero of squared speed. Hence higher peak and increasing weight ratio, so strict covariance and the extra interval increase $R_*$. From $\sqrt{14}$ to 4 use $K^2(1-R_*)<16(.261)<4(1.15)^2$; to 5 use $25(.1)<4$; thereafter $R_*>1$. Thus all-past success indeed forces an action derivative sign change.

**Separate Jan 2 E1–3.** Keep only A, no extra load, assign $Q_3-qK^2Q_1$ with $q$ determined by the chosen field list and give the balance to gravity. A **whole-line** pass needs $q\ge5/(K^2+14)$; positivity tests $f_g=1-2(1/K+qK)(s+2y^2/K)$, not $F$.

1. For $K^2<14$ the late bound already excludes positivity. Otherwise on the rise to one, $S'=1-y^2-6\sqrt{yS}/K$ in height. The supersolution $y(1-3y/(2K))^2$ has excess $(1-9/(4K^2))y^2$ and nonnegative square root factor. Integrating the resulting speed upper bound gives $s(1)^2\ge2/3-3/K+3/K^2$. Subtract $(407/500-2/K)^2$; the concave difference at reciprocal arguments 0 and $67/250$ is $3053/750000,641/750000$. So $s(1)+2/K>407/500$. For $q\ge1/17$ the lower envelope of $1/K+qK$ falls to $88/(17\sqrt{71})$ at the crossing $K^2=71$ and rises thereafter (differentiate on both branches). The squared margin $(176\cdot407/500)^2-17^2\cdot71=87089/15625>0$ proves strict failure already at one.
2. At $K=12$, $q=6/179$, the undamped bound $s^2\le y^2-y^4/3$ controls the rise to one and gives $Y_*\le\sqrt3$. The lower graph $y(1-y/2)^2$ has RHS minus derivative $3y(1-y)/2$ up to one. Damping therefore costs at least $1/6$ in $S$ by unit height. Above one subtract $y^2-y^4/3-y/6$ from $(51/50-y^2/6)^2$. Second derivative at least $124/75$ on $[1,2]$; tangent at $4/3$ has slope $209/12150$ and value $359/22500$ at one. Thus $s+y^2/6\le51/50$ throughout, also after the turn by energy loss. Consequently $f_g\ge169/17900$ while the assigned fraction is $-3816/78581$.
3. No vector or the upper prescription cannot give $q>0$. Enumerating all 56 nonnegative triples with a vector and total count at most six in the lower convention gives **only** $(0,5,1)$ below $1/17$; runner-up $(1,4,1)$ equals the excluded endpoint. Two or more vectors cost at least $12/73$. This proves uniqueness of the minimizing **list**, not the net ratio. Weights $(-3,179/2)$ give $\beta=179\ell_P^2/(720\pi)$, net $\alpha=\beta/144$, so $\ell_P^2 H_\infty^2\simeq12.63657$. No further freedom to reassign the field coefficient is allowed.

**Independent cost check.** At 12 my enclosure gives $36470/24000\le Y_*\le36472/24000$ and $1.46870\le R_*\le1.46926$. Unit height gives $s(1)\ge\sqrt7/4$. Combining that hit with $|s|\le\sqrt3/2$ and the peak bracket gives $3+9\sqrt7\le A<38.106$, $-3.828<\inf F<-3.682$ by $F=1-2s/K-(2+4/K^2)y^2$ (test the upper bound at the peak). Both variation cuts fail even on the shorter length. At $y^2=1/2$ the box contraction vanishes and the assigned NEC fails. This distinguishes action positivity plus whole-integral positivity from every-past positivity, net coupling, and stability.

## 5. Geometry, scales and tensor ledger

**Closed calibration.** $(vW_c)'=W_c^2-Y$ and the cubic bracket in (6) has derivative $W_c^2\Xi/3-XY$. Completing the shifted square uses $W_c'=W_c\tan\eta-Y/v$ for positive profiles. Both primitive limits are essential. Bounded $X$ gives Lipschitz $v$ with zero ends; separated unit means and the upper derivative bound on $a^3\dot Y$, then reflection, control the remaining jets for negative first coefficient. Passing to the two-point arcsine inequality forces the full cosine if the maximum of $X$ occurs at zero rate. Escaping maxima instead have $Y\to0,\limsup H\dot U\le0$. Under WEC an excess $\beta X>1$ with $Y\ge0$ would force oriented blowup, otherwise contraction forces a turn uniformly separated from the ends by the sine kernel. At $17/6,51/2$ the positive interior $|\alpha|v^2/2$ survives; this is not the strict exported sufficient test. For $F\ge1/2,C>0$ a strict excess $CX>1/2$ gives quadratic blowup after orientation. Thus $C\sup X\le1/2$; the sign comparison on $Y/v^4$ excludes nonzero primitive even without initially assuming its limits.

The five row calculations in §8 use **paired** endpoints. All computed heights are below $\pi$; center minima are $7893/1445,20061/3610,3799440/674041,123075/23716,139048/25215$. The fourth defeats the stronger $27/5$ across the widening, not the bound five. Integrating (6) gives (7) by Cauchy with $\int Y=\int W_c^2>0$; $\int FY\le0$ forces sign change of $Y$. For originals and widening respectively I recover

| Profiles | $\inf F$ | $\sup 2\beta X$ | $A$ | $D_1,D_2$ lower tests |
|---|---|---|---|---|
| 10–28 | $[.0065,.04)$ | $(1.06,1.20]$ | $(1.8,2.1]$ | $>.24,>.15$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $>.30,>.37$ |

These bounds carry to the mirrors by reversal; the second length worsens both variation ratios. They are inequalities, not optimizer output.

**Domains.** Full Euclidean and spherical examples with a scale floor have Cauchy slices by conformal speed. Conserved spatial momentum bounds both speeds at finite affine length even for spacelike geodesics; compact sphere or bounded Euclidean travel then gives continuation. Full Euclidean straight arcs minimize; the selected hemisphere segments still minimize in the full sphere since every segment is shorter than $\pi$. Absolutely continuous future timelike competitors would travel strictly less spatial distance. Other rays can hit the omitted equator at finite length, and diamonds can approach the cut. Compact flat quotients of A lose achronality by the infinite past conformal duration. The exponential patch has a finite past affine tail but embeds in the complete de Sitter hyperboloid; the short $H=t$ cut extends, losing $F>0$ and WEC. The cubic example has two finite affine ends and diverging scalar.

For wall distance $s_w$ and Poincaré height $y_w$, the sector line $\tau=\tan\eta,y_w=\sec\eta$ is straight, $d\ell=b\,ds_w$. A different ray on the central totally geodesic slice reaches the Poincaré horizon in finite $\int_1^\infty dy_w/y_w^2$; the timelike edge at zero separately spoils compact diamonds. On the unwrapped AdS fiber the designated projection remains distance-minimizing in the conformal spherical spatial metric. The signed conserved fiber norm bounds normal speed and $b^{-2}$ bounds the reparametrization into a complete quadric geodesic. The extension is complete but still lacks compact diamonds at the fiber boundary. For these **all-geodesic complete extensions**, a proper connected same-dimensional smooth extension would admit a short geodesic crossing the boundary in a convex normal neighborhood, impossible. One complete line alone would not suffice.

**Global NEC/WEC/DEC/SEC**, 0 fails somewhere, ? unknown. For isotropy check $N$, then $\rho,2\rho-N,3N-2\rho$ respectively. Set $V_g(d)=(1,[d\ge0],[d\ge0],[d\le0])$.

| Case | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Flat static including zero drive from zero jets |1111|1111|1111|
| Cosine or exponential |1110|$V_g(1-\beta h^2)$|$V_g(\beta)$|
| Einstein static, $d_s=(\alpha+\beta)/a^2$ |1111|first three iff $2d_s\le1$, last iff $d_s\le0$|all iff $d_s\ge0$|
| A including six-field geometry |0000|1111|0000|
| Nonzero forced from zero jets including slow example |0000|1001|0000|
| Zero-sum powers, accepted polynomial bounces, round recipes |0000|1110|0000|
| Mirrors |0000|1001|0000|
| Other NEC powers |0000|$1,[\beta h^2\le1],[\min(r_b-g_bw_b)\ge0],[\min(3g_bw_b-r_b)\ge0]$|0000|
| Outer reduced orbit tested under equal unreduced coefficients |1110|1110|1110|
| $H=t$ short cut / full extension |0000|1101 / 1001|0000|
| $H=-t^3$ |1100|0000|0000|
| Zero-coefficient cosh or sinusoidal control |0000|0000|1111|
| Whole-axis smooth I only |11??|????|????|

I uses exclusion of negative curvature before total WEC. Forced $\rho<0$ after onset with $3N-2\rho\ge0$ contrasts with A. Closed $\rho\ge1.9\sigma^2,2\rho-N\ge3\sigma^2$ and positive tail density exclude SEC there; mirror density $p$ and pressures $(\rho,-p,-p)$ give negative tail density but SEC sum $\rho-p$. Reverse the potential on the wall. For A, $Q_3$, every assigned sum here, and nonzero multiples of $Q_1$ are 0000; zero multiple 1111. Negative total contraction under residual NEC means $T^Q_{ll}\le G_{ll}<0$, not dominance in tensor norm. Unspecified quantum states remain ????.

**Joint cuts.** Use ratios of suprema, zero on identically zero $Y$, undefined at infinite denominator. Multiply by $|\beta/\alpha|^{j/2}$ for the other active length. Degenerate lengths do not show slowness. Static flat $(A,F)=(0,1)$, static round $(\max(6|\alpha|,2|\beta|)/a^2,1-2d_s)$, exponential/cosine $(h^2\max(12|\alpha|,3|\beta|),1-(4\alpha+2\beta)h^2)$, zero variation. Short cut $9/4,1/4$ with zero variation; cubic unbounded amplitude, $\inf F=1$, undefined ratios. For powers $A=h^2\max(6|\alpha|\max(2,\nu_b),3|\beta|\max(1,\nu_b))$, $\inf F=1-h^2\max(2\alpha\nu_b,4\alpha+2\beta)$ and ratios $4d_b/(3\sqrt3),2d_b^2$ with $d_b=\nu_b h\sqrt{|\alpha|}$. Half and two-thirds cost $3,8/3$ with coupling infima $0,-8/9$ and $D_2=2,1$. Strict large-rate converses fail both cuts. General A has $A\ge\max(3,12/K^2)$ and $-5-(\sqrt3 K+12)/K^2\le\inf F\le-1-4/K^2$.

Original/.12/.15 unit-scale costs are in $(2.4929,2.493)$, equal to $2.489523609375,2.4842169$ respectively; subtract $1.753125,1.751371875,1.77436$ from one for the coupling infima. Common scaling multiplies the costs, subtractions and lower probes $D_1^2>.32,D_2\ge1.16$ before scaling. III second gives $\inf F=-.76230742,D_1^2>.31957,D_2>1.14429$. At .30 cost $5.3946$, $-1.886\le\inf F<-1.645$, $D_1^2>.227,D_2>.746$. No such joint pass.

**Reassignments.** Positive radiation alone is 1111, negative 0000. A transfer subtracts $4C_r/(3a^4)$ from the residual sum. Positive transfer fails immediately on A, cosine and zero-sum powers and eventually on the original polynomial ($4.486h>4h$). My log-loss bounds imply $a^4(1-y_b)>4/5,4/5,3/5$ on .12, .15, III. The stated sufficient allowances are 150; 80,30,2,.2; 6,.075 ppm of $h^2$, not optima. The allowed strict transfers here and positive closed transfers through their ceiling give residual 1110, changed model 0000. Endpoint scalar curvature of the potential in units $h^2$ is $p_e(3-p_e)$ at endpoint speed factor $p_e$, not an interior lower bound. The negative interior probes are samples. At III saturation, differentiating the canonical equations at common rest gives jerk $-3H$ times acceleration, hence the $-9H$ relation for derivatives of squared speed; the positive defect on both reported cells excludes such smooth turns. At .30 the $40/19$ term obstructs $C^3$ after positive transfer. I did not independently enclose the fine digits of the optimal transfer integrals or certify a global search.

Signed flat and round small examples: $G,D$ and changed model 0000, changed residual 1110; the average-only changed residual is 0000. For the flat original model with products $A_f,B_\omega$ in §5.3, NEC iff $A_f\le0,2A_f+B_\omega\le0$, WEC/DEC add $B_\omega\ge0$, SEC iff both nonpositive. Round original model 1111 only at zero pair, otherwise 0000 by testing $0,1,5/6$. A signed square root at threshold reverses smoothly; the strict-slack monotone limit instead joins opposite slopes. Small signed examples pass both diagnostics (flat $A\le.003,\inf F\ge.9985,D_j\le.0244,.002$ respectively; round $A<1.3\cdot10^{-5},\inf F\ge.999993,D_j\le.058,.00036$ on active lengths), **not original NEC**. Reduced outer Casimir: positive radiation 1111, cosmological term 1110. At $\beta h^2=10^{-8}$, $A=1.2\cdot10^{-7},\inf F>1-8\cdot10^{-8}$, ratios at most $.0004,2\cdot10^{-7}$, but $Y<0$ and duration above $\pi$; no full-sphere line. Restoring the unreduced model adds an $a^{-8}$ term, not just radiation.

## 6. Primary texts, conventions and splitting

I opened the following use sites in the linked versions, not abstracts. Page numbers count PDF pages except for journal scans. This verifies specific comparisons, not the entirety of external proofs or any priority claim.

**R19b, §5.4.** Smooth positive scale on the entire cosmic axis, full Euclidean slices, $\beta=0$, **global** $f>0,N\ge0$ and one nonzero two-sided complete null geodesic imply divergence of both affine tails in every direction. Straight minimizing projections give null lines, the conformal speed bound Cauchy slices. With weight $-\log f$ and excess one (synthetic dimension five) the gradient square cancels, leaving $D_{ll}/f$; the extra $2\beta XR_{ll}/f$ otherwise has no prescribed sign. Directly the derivative of $2H/a+\partial_\ell\log f$ in affine time is $-N/(a^2 f)-2(H/a)^2-(\partial_\ell\log f)^2$, at most minus one third the square of the sum. Reciprocal comparison on both ends gives zero, then $H=0$. This does not construct a hypersurface. Neither (3) nor one complete generator on an incomplete cut supplies these hypotheses.

* [1](https://arxiv.org/pdf/1707.09058v2) pp. 2,4,15–16,20 (1.1), Thm 1.6(i) and following paragraph, (4.5),(4.7), proof before (5.4): printed finite exception but the proof invokes weighted completeness, here divergence of $\int f\,d\ell$ on both ends, not from positivity alone. [2](https://arxiv.org/pdf/gr-qc/9503020v1) pp. 14–15 (25)–(27): modified horizon expansion with positive action derivative and matter NEC. [24](https://arxiv.org/pdf/2510.26675v1) pp. 2,7,9–12 (1.1),(2.8), Thm 3.1(i), Lemma 3.4(i), reversal before (3.4), (3.8)–(3.11): ordinary completeness suffices at positive finite excess. Substitute modified expansion in **both** reciprocal displays; forward derivative at least $1/3$ is backward derivative at most $-1/3$, yielding $-3/r_{\rm aff}$. No backward sign change needed. Constancy along the generator covers every cosmic time.
* [3](https://arxiv.org/pdf/2605.18965v2) pp. 4–5 (2.6), Thm 1 (3.4)–(3.5): complete flat/open total Einstein stress, retain boundary, joint lower limit versus independent endpoints. [4](https://arxiv.org/pdf/2608.29556v4) p. 11 §VI Thm 1: convergence along generator **and** a transverse momentum-kernel direction at every time. [5](https://arxiv.org/pdf/hep-th/0202094v3) p. 16 Fig. 6 square and tall diagrams. [6](https://arxiv.org/pdf/gr-qc/0007021v2) p. 11 Cor. 1: compact Cauchy, global hyperbolicity, null completeness, convergence and genericity (missing on de Sitter). [7](https://arxiv.org/pdf/gr-qc/0703131v1) p. 3 Thm 1.2: four-dimensional globally hyperbolic asymptotically de Sitter vacuum, positive cosmological constant, line joining infinities, **open subset** containing a Cauchy surface. [8](https://arxiv.org/pdf/2106.09037v1) p. 6 Thm 1: connected complete zero-null-curvature base, bounded twice differentiable log, rescaled geometric convergence. These are not residual-to-total implications.
* [9](https://arxiv.org/pdf/hep-th/0602260v2) p. 2 following (4): reverse potential and curvature. [10](https://arxiv.org/pdf/0809.0005v2) pp. 10,15,17 (10),(21)–(22),(24)–(25), n. 6: AdS fiber, interval-dependent Casimir term and no finite square. [11](https://arxiv.org/pdf/1211.4628v1) pp. 4–5 counterterm discussion, (16)–(18): spatial warp, derivative anomaly removed. No allegation about (15).
* [12](https://arxiv.org/pdf/0712.2786v3) pp. 9–11 (3.2),(3.4),(3.6)–(3.9): separate state term, negative Euler sign, Majorana. [13](https://arxiv.org/pdf/hep-th/0010232v4) pp. 7–8 (2.3)–(2.11),(2.13)–(2.16) and following: Dirac, both vector prescriptions, Euclidean vacuum constant half their parameter. [14](https://arxiv.org/pdf/2308.11040v1) pp. 9,12,14–16 (2.13a,b),(3.2a–d),(4.1)–(4.6b) and next paragraph: same expanded first, opposite third with compensated sign; upper vector convention, separate radiation, plus root rejected because singular at vanishing quantum coupling.
* [15](https://arxiv.org/pdf/gr-qc/9211002v1) pp. 7,11,13–16 (2.3)–(2.6),(2.10)–(2.13),(3.5),(3.8),(3.12),(3.14): perturbative substitution and branch selection, closed radiation already includes offset, nonzero speed at division, different displayed forcing signs not used here. [16](https://arxiv.org/pdf/0705.3193v2) pp. 2–3 Condition 1 and well-below-Planck qualification. [17](https://arxiv.org/pdf/0708.0411v2) pp. 2–3 (6)–(8),(15a) Jordan Hessian, separate inequalities and opposite scalar sign.
* [18](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) p. 3730 §§V–VI and [19](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) pp. 3313–14 (18)–(24) and cosmological-constant qualification: perturbative constraints, flat vacuum limitations. [20](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) pp. 1954–55 (1)–(10), 1957–58 (32)–(39), scan `c57d14a515a0`: visually checked (9), giving $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ **at that component**. Matterless (37) removes the high branch at zero source. The printed unit-cylinder (3)–(5) give time slots $-18,-6,+3$, hence second coefficient $-2$ after division rather than $-6$ in (9). The single last contraction also appears in [15] (2.4); tracing leaves a Ricci square beyond the proportional-variation identity. The mixed lapse denominator in (39) looks cubed rather than fourth power required by squaring proper acceleration. Do not assert action equivalence or an authenticated journal correction.
* [21](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) p. 2695 **lower notice**, (3.3) and second following paragraph. I visually checked the PDF `2d27ae1a6216`: the last glyph is **$>3$** for his $\beta/\alpha$. Lower limit at beginning; finite probability restricted to the symmetric bounce among asymptotically classical solutions. Not ANEC, no map to our ratio without the main equations.
* [22](https://arxiv.org/pdf/2604.27103v2) pp. 13–14 (B22)–(B23),(B30)–(B31) reversal with negative potential curvature. [23](https://arxiv.org/pdf/2612.37425v1) pp. 15,19,21–22,37–40 (69a), Prop. 3.1 (90)–(96),(111)–(119),(186)–(189), Thm 5.2 (196)–(201),(210): opposite first, same third, chosen reference modes, tuned zero derivative coefficient and positive subunit scaled load; future stellar half-line with conformal duration bounded by angular radius. [26](https://arxiv.org/pdf/2612.15761v1) pp. 9–12 (4.1),(4.4)–(4.6),(4.10)–(4.15): outer plus branch and free trace integration constant, not restored dynamics.
* [25](https://arxiv.org/pdf/gr-qc/0505103v1) pp. 3–4 (4),(7)–(9) and parameter choice, [p. 6 (15)](https://arxiv.org/pdf/gr-qc/0505103v1#page=6). Multiplying (7) by $K_3$ gives the zero-density equation at $K_3=\beta,-6K_1=\alpha$. Their $H=\varphi_A^2$ gives potential $-\varphi_A^2/(8\alpha)+\beta\varphi_A^6/(24\alpha)$, not a realization of $D$. Their special $K_1=-2K_3/27$ gives $K=3/2$; normalize the additive constant in (8) to one before using (9). No use of (4)'s doubled contraction. V11 correctly credits the reduction as well as the orbit.
* [27](https://arxiv.org/pdf/2112.15050v2) pp. 3–6 (1)–(4),(8)–(10),(14), pp. 8–10 (18)–(23), Thm 1(i)–(iii) and proof, `e0620ece5640`: same signature, opposite wave operator. Zero mass, conformal coupling, zero moments give $k_2=0,k_3=1/(240\pi^2),k_4=6/(8\pi G_{\rm N})$. The (21) higher bracket divided by $a^2$ is $H\ddot H+3H^2\dot H-\dot H^2/2$; multiply (21) by $-2/(k_4a^2)$ to get $\rho/3=0$, $\alpha=k_1/k_4,\beta=k_3/(2k_4)$. Equation (19) gives zero residual trace. Positive scale, three derivatives, regular $k_1\ne0$ and initial constraint are needed here. Choose finite earlier switch times with vacuum **before** switching, not the $t_f$ in p. 10's vacuum sentence, then propagate back on the actual metric. An interval existence theorem is not the end argument.

**Physical normalization.** $G_{\rm N}=\ell_P^2$ in natural units. Physical stresses are absorbed with $8\pi G_{\rm N}$; unit comoving energy multiplies the chart integral by $a_o$ (central wall $b(0)$), then divide by $8\pi G_{\rm N}$ for inverse length cubed. The full Lorentzian matter addition $\kappa\int\sqrt{-g}R^2$ gives $+2\kappa H^{(1)}$ physically by inverse-metric variation, trace shift $-12\kappa\Box R$, $\Delta\alpha=-96\pi G_{\rm N}\kappa$, $\Delta\beta=0$. In $\ell_P^2/(360\pi)$ units the scalar, Majorana, vector weights are $(1,1),(3,11/2),(-18,62)$ or $(12,62)$ for the last. Static vector density numerators 132 and 222 differ by a prescription, not extra radiation. No nonempty list supplies nonpositive second coefficient. Negative first without a shift needs the lower prescription and $\chi\ge31/9$. Lists $(12,0,1),(8,0,1)$ give $(-6,74),(-10,70)$ or $(24,74),(20,70)$; compensating from upper to lower needs $\kappa=1/(1152\pi^2)$ per list. Central Planck scalars about $113.1314,129.0690$ divided by list copies require at least 114,130 copies just for subunit centers. The $2/3$ power matches $(28,0,1)$ upper or $(82,0,1)$ lower; first-list $\ell_P^2\sup R=24\pi$ for one copy. III second needs $h^2\Delta\alpha=-.26823037$ for scalar-only matching.

In [27] the corresponding full action coefficient is $-(3c_3+c_4)/6$. With fixed one-field normalization, subtraction scales, zero shifts, one geometry and an auxiliary gravitational multiplier $8\pi n_sG_{\rm N}$, independent centered copies have diagonal two-point and Hadamard matrices. Additivity with no extra common term gives the asserted conditional mean. Whole-line conclusions require **one state on the continuation**, not independent local choices. Each copy then shares the total's 0000; $\ell_P^2 H_\infty^2=360\pi/n_s$, $\ell_P^2\sup R=4320\pi/n_s$ but $A=12,\inf F=-5$. No fluctuation estimate or order selection follows.

**Unavailable originals, unchecked:** publisher PDF requests for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339), [Simon 1992](https://doi.org/10.1103/PhysRevD.45.1953) returned 401; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) yielded no PDF. I draw no priority or original-equation conclusions from metadata.

## 7. Static export and request dispositions

I matched **99/99** text files from the [public pin](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs) to both local exports, all 83 payloads against both SHA-256 lists and receipt maps, 17 accepted/exit-zero records against their challenge and Main hashes, and root types modulo whitespace. [Target](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c` matches the v11 fence including LF. [Solution](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. The target hole is not the solution.

| `anec-` export | Challenge / Main SHA-256 prefixes | Plain / paranoid |
|---|---|---|
| [frw-rigidity-kernels](../proofs/anec-frw-rigidity-kernels/receipts.json) |7073ea57295c / 163415add80a|150 / 152|
| [small-curvature](../proofs/anec-small-curvature/receipts.json) |3d5bbc73cff9 / f66adb512774|79 / 91|
| [effective-coupling](../proofs/anec-effective-coupling/receipts.json) |1407629e2791 / c8a4109196d2|57 / 58,60|
| [m2-gh-6](../proofs/anec-m2-gh-6/receipts.json) |33f2db47a6c6 / 42e3159deaa4|146 / 148|
| [m2-gh-7](../proofs/anec-m2-gh-7/receipts.json) |2df5523797ad / d695ff73807c|160 / 167|
| [effective-coupling-wide](../proofs/anec-effective-coupling-wide/receipts.json) |27848f7b387b / 8afe4e9689c0|120 / 121|
| [effective-coupling-static-wide](../proofs/anec-effective-coupling-static-wide/receipts.json) |94eebbe78717 / b9125fd73d71|123 / 128|
| [effective-coupling-wide2](../proofs/anec-effective-coupling-wide2/receipts.json) |0af3d1e8e98b / 4f6b9ac3bd18|155 / 161|

* A09b Challenge 10–29,39–61 and Main 578–608: two independently quantified real-function clauses with pointwise `HasDerivAt`, both signs conditional in I, unconditional identities in II before global signs and conditional constancy. No spacetime, endpoint, forcing, state or quantitative theorem in the conjunction.
* Flat targets 291–305 and 277–285: three products or coupling (nonnegative second for coupling staticity), full smooth positive chart, law, field equation and nonzero two-sided affine geodesic. No achronality or integrability needed in the staticity clauses. Strip targets 49–72 and 62–95: interior jets and two one-sided limits; shifted clause 5 requires both upper bounds and strict last inequality.
* Wide Challenge 48–64,103–134,158–237,246–262: all components, smooth chart, timelike time gradient, smooth conserved symmetric split, single positive conformal pullback, pointwise rank-one Schouten remainder, nonzero tangent on the full affine axis, absolutely continuous a.e. timelike competitors and integrable **total**. Roots 274ff (static 273ff) negate three closed implications (WEC with both signs, WEC or NEC with $F$), two reversed NEC implications, or both groups. Hemisphere Main 4475/5647 uses successive squared sech factors and $\operatorname{arsinh}(\tan\eta)$; wall Main 3066/3882 uses **log** height $-\log\cos\eta$. The 603-line wide2 Main imports `Lemmas.W2PbLayer`, with 27 extra mapped modules; not the reported failed monolith. The roots do not certify the extensions, DEC refinements or reconstructed potentials.
* Lean `v4.35.0`, both implicit flags off. [Comparator](../proofs/anec-frw-rigidity-kernels/comparator.json): Challenge/Main, `FRWRigid.frw_rigidity_kernels`, nanoda, permitted `Classical.choice`, `Quot.sound`, `propext`. Plain reports nanoda, lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. Common [resolved graph](../proofs/anec-frw-rigidity-kernels/lake-manifest.json): Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. Preserve the [manifest warning](../proofs.md): tag input versus explicit resolved hash in Lake. Re-resolution would test different inputs.

**History.** Reported 2026-12-12 UTC creation 06:13:09 and attempt 187 at 06:13:37 are internal only. Record finishes 06:14:28/06:16:59 precede the [first paper fence](https://github.com/benbromhead/alcubierre_metric/blob/993b318494bd0dfc29cdbd22353eda5d8ad858e5/research/papers/frw-classification.md#L243) at 07:22:02. The [target](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/Challenge.lean) and [proof](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/src/Main.lean) first appear together **as separate files** `8c403a4e258f` at 09:11:40. All ten [observed paper revisions](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md) contain identical target bytes. Commit → paper SHA-256 prefixes, oldest first:

```text
993b318494bd 0be3e7357931 2026-12-12T07:22:02Z
fdf8f323260f 6e2bf00142ab 2026-12-12T19:14:16Z
cdb6fd77ed6a e26a754dad89 2026-12-13T03:30:07Z
4264879b2963 02662d37bf56 2026-12-28T13:31:27Z
87e3f27df462 ea87cbb8423f 2026-12-29T04:34:05Z
ab624b097dfe 5953222a30ed 2026-12-30T00:36:22Z
b6f0ba6f18d0 8ba4a7acba89 2026-12-30T15:33:35Z
a92111a0293a e5e22e0da114 2026-12-31T06:26:12Z
237a178c5a70 fa63a0578c0a 2026-12-31T22:22:06Z
8d01b5e1e280 cd46a5b3f3ba 2027-01-01T13:23:09Z
```

Latest observed history and original project copy were v10, SHA-256 `cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad`, **not** these v11 working bytes. Commit dates do not establish public availability then or pre-proof freeze. Missing report 10 is not a vote. Ordered attempts and failures, exact historical package contents, checker and comparator builds, axiom audit and raw logs are missing or **internal-only, not independently replayable** from these files.

| Request | Disposition on this digest only |
|---|---|
| R19a/a.1 | Met, abstract and §2; strict conditional I versus **global** NEC for II. |
| R19b | Met §5.4; §6 above checks completeness, line, weight, excess and support orientation. |
| R19c | Met §§3–5; transverse kernel, genericity, vacuum open subset, bounded log, temporal versus spatial. |
| R19d | Met §4 and abstract, $27/5$ only uniformly for originals; five throughout. |
| R19e | Partial §6; public static bytes and chronology agree. M4 open, no replay. |
| R19f | Open; human specialist mandatory. |
| Original M1–3/P1–4; v3 M1–4/P1–4; v4 M1–4/P1–4.1/E1 | Preserved global qualifications, two tails, full action, total WEC, isolated rays and scheme. Historical authentication open. |
| v5 M1–4/P1–4/E1–5; v6 M1–3/P1–3/E1–7 | Scaling, signed changes, ends, domain maps, reconstruction, contact versus slack, fixed ratio and reduced versus restored orbit retained. Not certification of free optimization. |
| v7 M1–2/P1–3/E1–5; v8 M1/M1.1/P1–2/E1–5 | Signed starts, two clocks, copies, exponent, drag, both rulers, observer, moments and allocation retained. No backward sign flip, stopped clock, variable-load optimum, action equivalence or unrelated multiplet extension. |
| v9 M1/P1/E1,M2,P2 | Past enclosures reproduced; bands superseded; product only conditional. |
| v10 M1/P1, M2, M3, P2, P3 | Smooth outward onset now explicit (M1 above concerns the separate coefficient qualification); earlier fence correctly dated; older retuning superseded; action and slow example checked. |
| v10 E1, E2, E3, E4 | §3: shape-free shift, observer-dependent totals, uniform jets versus spikes, full phase interval supported. |
| v10 E5, E6, E7, E8 | §3: transfer in the same full flat class only; stronger five-band proof supersedes smaller exclusions, including clipped-product qualification. |
| v11 E1, E2, E3 | §4 M3: continuous exclusion, witness, unique least list supported separately. |
| R2–6,R9,R12a–d,R14a–c,R16b–f,S03a–e,S08a–d | In-scope checks §§2–6. Recipe verification only, not search provenance. No general small-and-slow or nonhomogeneous extension. |
| R7,S10a–c | Supporting analysis for one wider synthesis; not a pipeline or propulsion result. |
| R10a–c,R11a–b,R13a–c/e,R15,R17–18,S01–02,S04–05 | No sibling decisions: other covers, massive nonhomogeneous probes, tuned open stability, stationary, jet and screen hypotheses are not consequences. |
| R1,R8,R10d,R11c,R12e,R13d,R16a,S11a–b,S12a–c; v6 M4,v7 M3,v8 M2/P3,v9 M3/P3,v10 M4/P4 | This role's derivation, accessible use sites and static checks only. Preserve M4 hold. |

## 8. Independent executable calculation

Save as `review21.py`; run `python3 -I - < review21.py` with assertions enabled. I ran the block in a fresh namespace in isolated Python 3.12.3 eval, standard library only, no file, network, external code or Lean input. Actual output follows. Local names in code are independent of prose.

* `band` encodes the three unit variables by exponents 1,8,64. Multidegree at most $(6,4,4)$ by direct products of the affine-interpolated factors, so no carries. It converts one power axis at a time to Bernstein, printing reciprocal pivot floor, speed coefficient floor, least control and index. `early` and `outer` are the predecessor constant and edge margins, not sampled determinant values.
* `tensor` differentiates the warped metric connection in §2 with $k$ in local scale units. The identity degrees in rate, curvature offset and three $Y$ jets are at most $(4,2,2,1,1)$, affine in the pair. Thus the grid suffices by interpolation; the flat tests restrict curvature offset to zero. Integer and half-integer contractions here are exact within binary64. `unit`, `tangent`, `lists`, `six`, `spike`, `slow` give the margins and cases in §§3–4.
* `peak` stores $S$ in units $1/(3m^3)$, speed in $1/m^2$ and weight in $10^{-12}$. Use the positive-part continuation of the square root. Order holds by the decreasing RHS, so estimate endpoint solutions separately. Bound partial growth by the undamped positive part, then speed above, partial drop, speed below. At zero $S\ge y-y^3/3-3y^2/K\ge y/4$. Later use $1-r\le e^{-r}\le1/(1+r)$ on the log decrement, lower right and upper left weights, exact integral of $2y^2$. The first mesh uses rectangular bounds rounded to paper units; on the second integrate the undamped term exactly, $3(m^2-i^2-i)-1$. Stop before possible loss of positivity. After the stop $S'\le1-y^2$ bounds the remaining height, weight between zero and the last upper bound. Output $K,m$, stop and ceiling indices, outward share bounds in $10^{-5}$.
* `certify` clears denominators of power coefficients divided by degree binomials, then uses binomial sums and midpoint de Casteljau with positive common factors. Passing early implies passing all descendants. Round numerators $X,Y,U$ clear $q_c^2$, the first derivative factor clears $q_c^3$, density and sum clear $q_c^4$; cancel $1-\xi$ before the lower test. Printed center minima and heights are exact. `flat` uses $r_b/3$ and its negative derivative. The final loss displays are upper bounds rounded for printing. The contact search isolates one variation per surviving cell, selects by midpoint **of the polynomial factor**, and encloses the defect on that whole cell; selection alone does not prove the global transcendental minimum.

```python
from fractions import Fraction as R
from math import comb,isqrt,pi
from itertools import product
# Exact power arithmetic. Integer exponent encodes X^i Y^j Z^k as i+8j+64k.
class P(dict):
    def __init__(self,u):
        if isinstance(u,list):u=dict(enumerate(u))
        if not isinstance(u,dict):u={0:u}
        super().__init__((k,R(v)) for k,v in u.items() if v)
    def __add__(a,b):
        d=a.copy()
        for j,v in P(b).items(): d[j]=d.get(j,0)+v
        return P(d)
    __radd__=__add__
    def __neg__(a):return a*(-1)
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return b+-a
    def __mul__(a,b):
        d={};b=P(b)
        for i,u in a.items():
            for j,v in b.items(): d[i+j]=d.get(i+j,0)+u*v
        return P(d)
    __rmul__=__mul__
    def __truediv__(a,b):return a*R(1,b)
    def __pow__(a,n):return P(1) if n==0 else a*a**(n-1)
    def d(a):return P({i-1:i*u for i,u in a.items() if i})
    def at(a,x):return sum(u*x**i for i,u in a.items())
x,y,z=[P({i:1}) for i in [1,8,64]]

def band(T,a,b,p,J):
    q=a+(b-a)*x;t=q*y;n=t+((1+q)/2-t)*z
    W=T*(1+q);L=1+q+T*(q-t);M=n*(1-p-J*(q-n))
    B=1+3*p+J*(3*q-5*n)
    poly=(2*L-W*(M+(1+t-2*n)*B))*(L-W*t*(1-p)/2)-(W*(M-t*(1-p)))**2/4
    deg=(6,4,4);indices=list(product(*(range(i+1) for i in deg)))
    powers={(h%8,h//8%8,h//64):v for h,v in poly.items()};assert powers.keys()<=set(indices)
    for d,k in enumerate(deg):
        powers={i:sum(powers.get(i[:d]+(j,)+i[d+1:],0)*R(comb(i[d],j),comb(k,j)) for j in range(i[d]+1)) for i in indices}
    return (1-T*b*(1-p)/2,1+3*p+J*(a-5)/2,*min((v,i) for i,v in powers.items()))
rows=[(25,45,-3,16),(45,60,4,30),(60,75,6,26),(75,85,7,24),(85,100,26,2)]
def low(T):
    v=R(7,2)*(2-5*T/6);return 2*v-1-v*v/4
for T in (R(41,20),R(103,50)):
    print('mid',T,*band(T,R(1,3),R(87,100),0,T/(5*(1+T))))
for T in (R(87,40),R(219,100)):
    print('budget',T,3*T/(1+T),low(T))
    for row in rows: print(*band(T,*(R(j,100) for j in row)))

for T,eps,S,G,M1,M2,D0,C0 in [(R(2501,1250),R(1,120),[11],[R(1,10)],52,16,25,12),(R(2003,1000),R(1,50),[4,5,6,11],list(map(R,['.2','.136','.16','.28'])),28,9,23,None)]:
    print('early',T,*(2-T+2*eps*g-(C0 or s*T*T/4)*eps*eps for s,g in zip(S,G)),2-M1*eps*T,1-(M2*T+D0)*eps)
for T in (R(41,20),R(103,50)):
    def delta(i,j):
        v=R(3,2)*(2-R(31,20)*i)
        return 2*v-1-v*v/4-R(9,2)*(4*T/3-R(31,20))*j
    v=R(13,4)*(2-8*T/9)
    print('outer',T,2*v-1-v*v/4,delta(0,1/(1+87*T/187)),delta(R(87,100),R(13,100)),delta(1,0))

def tensor():
    I=range(4);count=0
    for E,H,k,Y,J,Z in product((-1,1),range(-2,3),range(-1,2),range(-1,2),range(2),range(2)):
        # a=1 in local spatial units, reference metric eta/(1-E*k*eta(x,x)/4)^2
        g=[E,-E,1,1];m=[g[i] if i else 0 for i in I]
        def gam(a,b,c):
            if not a:return -E*H*m[b]*(b==c)
            return H*((b==0 and c==a)+(c==0 and b==a))
        def dg(a,b,c,d):
            if not d:
                if not a:return -E*(Y+k+2*H**2)*m[b]*(b==c)
                return (Y+k)*((b==0 and c==a)+(c==0 and b==a))
            if a*b*c==0:return 0
            return E*k*((a==b)*(c==d)*m[c]+(a==c)*(b==d)*m[b]-(a==d)*(b==c)*m[b])/2
        ric=[sum(dg(a,b,b,a)-dg(a,b,a,b)+sum(gam(a,a,j)*gam(j,b,b)-gam(a,b,j)*gam(j,a,b) for j in I) for a in I)*g[b] for b in I]
        X=H*H+k;U=2*X+Y;du=4*H*Y+J;dd=4*((Y+k)*Y+H*J)+Z
        r=sum(ric);assert r==-6*E*U
        hes=[-6*E*g[b]*((b==0)*dd-gam(0,b,b)*du) for b in I]
        for a,b in ((0,0),(1,0),(0,1)):
            rho=3*(X-b*X*X+a*(Y*U-2*H*du));N=-2*Y*(1-2*a*U-2*b*X)+2*a*(dd-H*du)
            for i,(l,w) in enumerate(zip(ric,hes)):
                one=2*(w-sum(hes)-r*l)+r*r/2
                six=6*l*l-4*r*l-3*sum(z*z for z in ric)+3*r*r/2
                assert 6*l-3*r-E*(a*one+b*six)==6*E*(rho-(i>0)*N)
            assert 2*H*Y*(1-2*b*X)+a*(J*U+Y*du-2*(Y+k)*du-2*H*dd)+H*N==0
            if not k:
                m3=6*H-6*a*(J+6*H*Y)-4*(b+9*a)*H**3
                dm=6*Y-6*a*(Z+6*Y*Y+6*H*J)-12*(b+9*a)*H**2*Y
                q2=2+3*a*(2*Y+9*H*H)
                assert dm-3*H*m3==3*(-N-6*H**2+4*(b+9*a)*H**4)
                assert 3*a*(2*J+18*H*Y)-3*H*q2==-m3-(117*a+4*b)*H**3
                assert 6*H*(a*(J+3*H*Y)-H)+4*b*H**4==3*a*Y**2-rho-3*H**2+b*H**4
                assert 2*a*(Z+3*Y*Y+3*H*J)-2*Y+4*b*H*H*Y==N-6*a*Y*Y
            count+=1
    print('tensor',count)
tensor()

u=R(407,500);e=R(67,250);d=R(2,3)-u*u+(4*u-3)*x-x**2
print('unit',d.at(0),d.at(e),(176*u)**2-17**2*71)
E=(R(51,50)-x*x/6)**2-x*x+x**4/3+x/6;t=R(4,3)
print('tangent',E.d().d().at(1),E.d().at(t),E.at(t)+(1-t)*E.d().at(t))
lists=[]
for v,s,m in product(range(1,7),range(7),range(7)):
    if s+m+v>6:continue
    q=R(18*v-s-3*m,1)/(62*v+s+R(11*m,2))
    lists.append((q,s,m,v))
print('lists',len(lists),*[str(q)+':'+str((s,m,v)) for q,s,m,v in sorted(lists)[:2]],min(q for q,s,m,v in lists if v>=2))
q=R(6,179);K=12
print('six',(5-q*(K*K+14))*K*K/(6*K*K+14),1-2*(R(1,K)+q*K)*R(51,50),720*pi/179)
X=P([0,1]);V=X/6;jerk=V*(1-3*X/2)
print('spike',*((R(1,2)+jerk.at(j))*6 for j in (1,R(1,3))))
for L in (6,100):
    Z=x*x/(L*L);h=x**3;der=lambda f:(1-Z)*f.d();v=der(h);w=der(v);j=der(w)
    assert not (j+3*h*w+(6*v-1+2*h*h)*v-3*(1-Z)*(2*(1-9*Z+10*Z**2)-x**2+6*x**4*(4-5*Z)+2*x**8))
    print('slow',L,R(8,L),R(16,L*L),12*L**6,1-6*L**6)

def peak(K,m,exact):
    def up(a,b):return -(-a//b)
    l=h=f0=f1=g0=g1=0;L=U=10**12
    for i in range(2*m):
        a=m*m-i*i;b=a-2*i-1;inc=3*(a-i)-1
        def bound(S):
            hi=1+isqrt((i+1)*(S+3*max(a,0))//3)
            drop=3*b-up(18*hi,K)
            bot=S+min(drop,0)
            lo=isqrt(i*max(0,bot)//3)
            floor=S+(inc-up(18*hi,K) if exact else drop)
            ceil=S+(inc-18*lo//K if exact else 3*(a-6*lo//K))
            return bot,lo,hi,floor,ceil
        bot,u,_,ll,_=bound(l);_,_,v,_,hh=bound(h)
        if i and bot<=0:break
        l,h=ll,hh
        L-=up(L*(i+1),K*u) if i else up(2*L,K*m)
        assert 0<L<=U and 0<l<=h
        f0+=L;f1+=U;g0+=L*(1+3*i*(i+1));g1+=U*(1+3*i*(i+1))
        U=up(U*K*v,K*v+i)
    assert m<i<2*m-1
    j=i+up(h,-3*a);f1+=U*(j-i);g1+=U*(j**3-i**3)
    print(K,m,i,j,200000*g0//(3*m*m*f1),up(200000*g1,3*m*m*f0))
for K in [2,3,4,5]:peak(K,12000,False)
for K in [2,3,4,5,12]:peak(K,24000,True)

from math import lcm
def certify(poly,depth,strict=True):
    n=max(poly);c=[v/comb(n,j) for j,v in sorted(poly.items())]
    d=lcm(*(u.denominator for u in c))
    a=[int(d*poly.get(i,R(0))/comb(n,i)) for i in range(n+1)]
    def check(v,k):
        if min(v)>=int(strict):return
        assert k>0
        left=[];right=[]
        while v:
            left.append(v[0]<<(len(v)-1));right.append(v[-1]<<(len(v)-1))
            v=[i+j for i,j in zip(v,v[1:])]
        check(left,k-1);check(right[::-1],k-1)
    check([sum(comb(i,j)*a[j] for j in range(i+1)) for i in range(n+1)],depth)
e=1-x
F3=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102]
def flat(C,L,B,j,d):
    g=e*C;r=x-B*x*x+L*g*(g-6*x-4*x*g.d());w=-r.d()
    for test in [C-R(174,100),g.d()+3,-g.d()-1,w,3*r-g*w-1,2*C*w-j]:certify(test,d)
    assert C.at(1)==2
    if d==10:
        certify(R('2.47975')-6*L*(g+2*x)-R('.000000510'),d)
        certify(w-R('.0000000386'),d)
        print('III',float(3*B*g[0]),float(1-4*L-2*B),float(-2*L*g[0]*g[1]))
flat(P(F3)/10**6,R('.20430778'),R('.47253815'),R('.000000176'),10)
for den,j in [(1,'.000146'),(R(40001,40000),'.00005094'),(R(80003,80000),'.000003378'),(R(10000383,10**7),'.00000033406')]:
    flat(P([1745,134,93,92,-35,181]+[0]*14+[-210])/1000,R('.20632')/den,R('.47454')/den,R(j),8)
rounds=[(680,[-820,485,-446,289,-129],2631,10,1813,14),(760,[-558,223,-195,109,-57],2229,14,1517,20),(821,[-388,101,-88,38,-24],1759,20,1238,28),(616,[-1080,868,-980,1035,-1008,669,-235],3282,7,2609,R(17,2)),(615,[-1069,817,-890,898,-850,550,-194],2674,R(17,2),2212,10)]
for k,row,a0,b0,a1,b1 in rounds:
    q=P([1000]+row);D=q*q;h=q-2*e*q.d()
    X=x*h*h+e*D*D/(k*k);Y=e*(h*q+2*x*(h.d()*q-h*q.d())-D*D/(k*k));U=Y+2*X
    J=lambda w:2*e*(w.d()*q-2*w*q.d());j=J(U);Hj=x*h*j
    dd=e*j*q+2*x*e*(j.d()*q-3*j*q.d());y0=Y[0]/D[0];ln=3*(X+Y);lt=3*X+Y
    wide=k<650
    f0,f1,x0,x1,A0,A1,d1,d2=map(R,('0.01','0.09','1.22','1.30','2','2.3','.30','.37') if wide else ('.0065','.04','1.06','1.2','1.8','2.1','.24','.15'))
    centers=[]
    for a,b in [(a0,b0),(a1,b1)]:
        a=R(a,100000);b*=a;centers.append(12*(b-2*a)*10**6/k**2)
        F=D+2*a*U-2*b*X;N=-2*Y*F-2*a*(dd-Hj);rho=3*(D*X-b*X*X-a*(Y*U-2*Hj))
        assert not N.at(1)
        ne=P([sum(N.get(i,0) for i in range(j+1)) for j in range(max(N))])
        for test in [q-100,1001-q,y0*D+Y,y0*D-Y,F-f0*D,x1*D-2*b*X,U,(R('1.2') if wide else R('.77'))*D-6*a*U,ln,lt,A1*D-b*ln,A1*D-b*lt,ne-D*D/10**6,rho-R('1.9')*D*D,2*rho-N-3*D*D,rho-N]:certify(test,3,False)
        t=R(27,100);r=R(4,25)
        assert F.at(t)<f1*D.at(t) and 2*b*X.at(t)>x0*D.at(t) and b*ln[0]>A0*D[0]
        assert a*r*(J(Y).at(r)/q.at(r)**3)**2>(d1*y0)**2 and a*abs(J(Y)[0])/q[0]**3>d2*y0
    print('round',k,min(centers),sum(v*comb(2*i,i)/4**i for i,v in q.items())/k)

def controls(p):
    n=max(p);return [sum(p.get(j,0)*R(comb(i,j),comb(n,j)) for j in range(i+1)) for i in range(n+1)]
def split(b):
    L=[];U=[]
    while b:
        L.append(b[0]);U.append(b[-1]);b=[(i+j)/2 for i,j in zip(b,b[1:])]
    return L,U[::-1]
def divide(p):
    assert p.at(1)==0
    return P([sum(p.get(i,0) for i in range(j+1)) for j in range(max(p))])
for C in (P([1790,146,103,63,66,75]+[0]*14+[-243])/1000,P([1745,134,93,92,-35,181]+[0]*14+[-210])/1000,P(F3)/10**6):
    Q=divide(C-2);cells=[controls(Q)]
    for _ in range(6):cells=[v for b in cells for v in split(b)]
    print('log loss bound',float(sum(max(0,max(v)) for v in cells)/128))
for L,B in [(R('.20431'),R('.47254')),(R('.20430778'),R('.47253815'))]:
    g=e*C;w=-(x-B*x*x+L*g*(g-6*x-4*x*g.d())).d();D=(C*w).d()-Q*w
    defect=2*x*g*D.d().d()+(5*x-4*x*C+3*g+6*x*g.d())*D.d()
    stack=[(0,controls(D))]
    for _ in range(22):
        stack=[(2*i+j,v) for i,b in stack for j,v in enumerate(split(b)) if min(v)<=0<=max(v)]
    assert all(b[0]*b[-1]<0 and sum(a*c<0 for a,c in zip(b,b[1:]))==1 for i,b in stack)
    def window(p,i):
        b=controls(p)
        for r in range(21,-1,-1):b=split(b)[(i>>r)&1]
        return min(b),max(b)
    i=min(stack,key=lambda t:(C*w).at(R(t[0],2**22)))[0]
    print('contact',len(stack),i,*map(float,window(defect,i)))
```

Observed output:

```text
mid 41/20 433/4000 628/915 5696427824747/1220000000000000 (6, 4, 0)
mid 103/50 1039/10000 1574/2295 277510382627699639/324000000000000000000 (6, 4, 4)
budget 87/40 261/127 839/4096
79351/160000 53/100 74307883493219/1024000000000000 (6, 4, 4)
467/1250 7/16 400343/9765625 (6, 4, 4)
3733/16000 76/125 7013831/390625000 (0, 4, 0)
22453/160000 7/10 58433236457/6400000000000 (6, 4, 0)
781/4000 3477/2000 862233175321/12800000000000 (0, 4, 0)
budget 219/100 657/319 3359/25600
196987/400000 53/100 350816841802811/6400000000000000 (6, 4, 4)
1154/3125 7/16 5986268/244140625 (6, 4, 4)
9121/40000 76/125 10688639/2441406250 (0, 4, 0)
53761/400000 7/10 98401607633/40000000000000 (6, 4, 0)
1897/10000 3477/2000 69828161/4000000000 (0, 0, 0)
early 2501/1250 1/30000 42487/37500 39367/75000
early 2003/1000 8487991/2500000000 867991/2000000000 4963973/5000000000 37867901/10000000000 10979/12500 8973/50000
outer 41/20 146/2025 715/29228 1503719/64000000 1511/6400
outer 103/50 18191/810000 11/36622 1004519/64000000 1511/6400
tensor 1080
unit 3053/750000 641/750000 87089/15625
tangent 124/75 209/12150 359/22500
lists 56 6/179:(0, 5, 1) 1/17:(1, 4, 1) 12/73
six -3816/78581 169/17900 12.636573802148888
spike 5/2 19/6
slow 6 4/3 4/9 559872 -279935
slow 100 2/25 1/625 12000000000000 -5999999999999
2 12000 12471 12476 53309 53490
3 12000 13880 13884 73988 74161
4 12000 14955 14959 90117 90291
5 12000 15754 15757 102815 102968
2 24000 24945 24949 53356 53444
3 24000 27762 27765 74032 74113
4 24000 29913 29916 90167 90246
5 24000 31511 31513 102863 102931
12 24000 36470 36472 146870 146926
III 2.47974931813245 -0.76230742 1.14429136389128
round 680 7893/1445 174023/174080
round 760 20061/3610 194423/194560
round 821 3799440/674041 52535/52544
round 616 123075/23716 1261335/1261568
round 615 139048/25215 628277/629760
log loss bound 0.15671010992958725
log loss bound 0.10183769891415445
log loss bound 0.39741382084593624
contact 14 3429329 575.0028667457913 575.0095977972629
contact 14 3429325 574.9697481520135 574.9764789738402
```
