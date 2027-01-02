# R17 · Lorentz jets v11 — independent correctness review 20

<!-- review: correctness ab4455ccee0ef558b89f1e1e353793f9e41da6b11f96663c53b07f8d12e39824 -->

**JetCorrectEleven · agent verdict: retain the mathematical companion; HOLD external submission.** I measured [v11](lorentz-jet-rigidity.md), 150159 bytes, SHA-256 `ab4455ccee0ef558b89f1e1e353793f9e41da6b11f96663c53b07f8d12e39824`. I found no blocking mathematical error in the two clauses or the new analytical theorem. In particular the old uniform switch estimate was false; (28), **with the rational factor retained**, repairs it. This is an agent review, not peer review, an independent Lean replay, or a state or priority assessment. A human QFT-on-curved-spacetime specialist is required before submission.

**Abstract.** For positive whole-line transported jets the recorded joint cutoff is $3/11$; the analytical one is $429/743$, or $94/125$ with a selected-end condition for nonzero Euler coefficient. The geometry needs one unbroken variable-argument chord complete both ways, one profile, and residual sign under (8), without extra traceless stress. No nonconstant sign-and-chord witness passes the joint $10^{-2}$ test. With $8\beta=1$, zero box coefficient, positive exterior and residual SEC, full means $-128,384+e$ of total and residual, $0\le e<\infty$, permit **limits** of the compensated finite term exactly in $[512+e/2,512+e]$. Arbitrary stops need not stay in that interval. I support the separate journal's zero-excess construction and two-field claim under their specified hypotheses. I give a further cluster-set test below, **not** a manuscript result.

| Symbol here | Meaning |
|---|---|
| $q_{\rm phys},q,Q,\ell,k$ | Minkowski square, argument, transported argument, normalized affine parameter and tangent. In Euler calculations orient $q,\ell$ by the physical sign of $\beta$. Dots are affine derivatives. |
| $p,H,U,w,c_w,z,\lambda$ | Inverse factor, $p^2,pp',qU/H,w(1-w),2w-1,q/H$. Here $w$ means the paper's **slope** $w_q$, not its product sign; profile prime means argument derivative. |
| $\alpha,\beta,c,m,X,u,v,R,N,f,F$ | Physical couplings, spectral ceiling, combinations, Ricci entries, scalar and residual polynomial of (1); differentiated and algebraic factors of §2, transformed with the jets on reflection. |
| $G,T^Q,E,Q_q,Q_{\rm grav},\mathcal T$ | Einstein total, net prescribed model, residual, assigned field, finite curvature term, assigned field plus residual. |
| $\kappa,B,C,P,S,e$ | Total projection, $-\kappa/2$, residual projection, $RB/12$, duration from fixed start and residual excess; these abbreviate $B_E,T,P_g,S,e_f$ in §§3.7–10. Bars denote means. |
| $a,J,M,\delta,h,j,\Delta_j$ | Control (20), equality invariant, upper turn in $m$, flight cutoff, departure duration, excursion index and non-wait integrated residual excess. |
| $g_w,A_g,D_g,K_g,d_g,\nu_g,\Pi$ | Log odds, outward/return half costs, full leading cost, switch time coefficient and exponent, smooth step in §3.10. |
| $d_r,d_t,r_\perp,D_*,\ell_P,\zeta$ | Positive-sign radial and tangential residual entries, proper normal coordinate, largest coefficient modulus, Planck length, source counterterm coefficient. |
| $d,\eta,t_j,D_j$ | Journal background deficit, its small amplitude, narrow bump center and signed excursion size. |
| $A,L,u_N,P_N,x,b_\phi,\Phi,\mathbf e,W,\mathsf M$ | Flat cubic height, width, squared fraction and polynomial, field arclength, angular speed in arclength, plane curve, unit tangent, required gradient and potential Hessian. |

**Evidence.** SHA-256 prefixes measured on [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [18:00 closeout](../../logs/20270101T180003Z.md#lorentz-jet-review) `cd16cf824021`, [19:00](../../logs/20270101T190003Z.md#separate-mean-disposition) `aa85e241da35` (L1–45 with LF `0de57184171f297da15f1c2563b0868734c80a4356abb10ee75a24c164ae60e1`), [18](lorentz-jet-rigidity.review18.md) `959291244c38`, [19](lorentz-jet-rigidity.review19.md) `4c5452b6a63e`. Those reports address **v10**, not this draft. My separate target is [09:00 L1–65](../../logs/20270102T090004Z.md#L1-L65) including the last LF, 10275 bytes, measured SHA-256 `e1a090bd17d15a2d0c512daa1e4562bbf353e6dbf847adda18bee3ed0c7c00ea`; nothing appended is reviewed.

## 1. The new theorem: necessity at arbitrary stops

**R17v10E3–5, .77–79.** In (8) the metric terms disappear and the affine Hessian gives $Q_{{\rm grav},kk}=\ddot R/24+P$. The **plus** sign of the algebraic part follows from $G_{kk}=-2B$. On the prescribed exterior $0<w<1$, $m\ge2$, $X\in[-3m(m-2)/(2(m-1)),0]$. Thus $P=(4m+2X)B$, $C=2(m-1)B$, and

$$
 0\le P\le4C,\qquad P-C/2\ge(4+3/(m-1))B .
$$

The multiplier on the right is bounded, converges in measure to five, and multiplies an $L^1$-convergent $B$ (§3 below); this gives 320, not 256. For the opposite direction $B=m(m-\dot w)/c_w$, $\dot m=zB$, whence

$$
 2(m^2g_w)^{\displaystyle\cdot}-(P-C-2B)=4mzBg_w+2m\dot w^2/c_w\ge0 .
$$

One cannot drop the first term of this identity at arbitrary endpoints. A fixed small interior box about $(1/2,4)$ is visited at some $S'\ge S$ with $S'-S=o(S)$: otherwise a fixed positive fraction through $2S$ misses the box. At such a visit the log-odds boundary is bounded; $P\ge0$ transfers the upper bound **back** to $S$. For the converse limit argument use also a larger compact box. Both velocities are bounded there from the pressure bounds, independently of derivatives of the control. The fixed distance to its boundary buys a uniform forward interval with bounded $R=24(m+\dot w)$. A secant gives a stop $S''$ there with bounded $\dot R$. Since the full finite residual limit gives $\int_S^{S''}C=o(S)$, the integrated algebraic cost changes by $o(S)$ as well. Every bulk cluster value is therefore a finite-term cluster value. Boundedness of the bulk means then precludes even a unique infinite limit in (24). A unique limit forces bulk convergence **and** $\dot R(S)/S\to0$. This uses more than subsequential saturation, and does not require interchanging an endpoint limit with an integral.

## 2. Attainment, costs and attempted counterexamples

**R17v10E6, .80 — upper endpoint.** In the first ramp, distance to the equilibrium is at most a constant times $\int(1-a)$ by the local Lipschitz estimate. Monotonicity makes this $O(h)(1-a)$ pointwise, including the initially flat part; hence $\dot w=(4+O(h))(1-a)$ and $m$ cannot decrease. The next blend gives exactly $(1-\Pi)m/(m-1)$ for $\dot w$. Integrating the two leading contributions gives $w-1/2\sim4h/3$, independent of the step shape **because the same step is used twice**. Also $m-4=O(h^2)$ and $2/3\le a_H\le1$. On the hold, $d\ell=c_w\,dm/(zm^2)$ and $B\,d\ell=dm/z$. Cutting before the finite pole at $m=j$, the two holds cost $2(j^2+O(j))/z\sim3j^{9/4}/4$ in $C$, $O(j^{5/4})$ in $B$, with $P-C=2B$. Their duration is $O(j^{1/4})$.

During the $j^{-3/2}$ blend, a box at interior slope and $j/2\le m\le2j$ gives shifts $O(j^{-1/2}),O(j^{1/2})$ in slope and mass, small relative to $h=j^{-1/4},j$ respectively. Hence the return starts strictly above half slope; on the large root $m\asymp j$, $-\dot w\asymp j$, so the arc takes $O(h/j)$. The switch and arc cost at most $O(j^{3/2}+hj^2)$ in $C$, negligible. The reflected trajectory solves the same system; the constant-control neighborhood at the turn and flat joins justify smoothness. In the blend $a_H'(m)=O(m^{-2})$, so the largest derivative bound needed for $R$ is $O(j^{5/2})$. Waiting $\Delta_j/e$ for positive excess is noncircular since controls restart at the same state. Elapsed time is of order $j^{13/4}$, cumulative absolute $B$ error $O(j^{9/4})$, any partial excess error $O(j^{9/4})$ by $P\le4C$. This proves the upper endpoint at **all** stops. The exact product is nonconstant in $p$ and handles zero excess.

**R17v9E2–3, v10E7, .69–73b, .81 — lower endpoint and mixing.** The flight departure has $m_o-4=512h^2\int aI_f+O(h^3)>0$ because control and accumulated deficit overlap. Freeze this strict gap. The linear flight gives $\int U=\log((1-w_o)/\delta)$ with $B=0$. Over the $\delta^2$ ramp, $1-w_i=\delta+O(\delta^2)$ and $m_i=m_o+O(\delta)$; always use the **post-ramp** $J$. On equality $J=(m-2)c_w^3/m^2$ is constant. Dividing $B,C$ by $-\dot w$ gives (21)'s two densities, with residuals after subtraction bounded by a constant times $J/c_w^4$ including near the entrance. Its integral is $O(J/\delta^3)=O(1)$. Extending the two leading integrals to both endpoints costs $O(1)$ as well. I obtain

$$
 \int B=1/(10J)+O(1),\qquad \int C=1/(462J^2)-3/(5J)+O(1).
$$

Since $M\sim1/(64J)$, the half costs divided by $M,M^2$ approach $16/5,1024/231$. On equality $P-C/2=(4+3/(m-1))B$; off it the multiplier stays bounded. Thus the integrated remainder is $O(1/J)$, while $|\dot R|=O(J^{-2})$ using $m\le c_w^3/J$ on the arc and ramp rate $O(\delta^{-2})$. At $\delta=1/j$ this derivative loses to elapsed time of order $j^7$ for fixed positive finite excess. For $\delta=b_gj^{-3/8}$ the leading flight excess is $m_o^4 b_g^{-6}j^{9/4}/[462(m_o-2)^2]$; dividing the half-weighted flight plus full-weighted hold by their combined excess gives precisely the interpolation after (26). Both derivative bounds lose to the combined clock. No such assertion is warranted at an arbitrarily chosen earlier flight stop.

**R17v10E1–4, E8, .74–78b, .81-P18 — the other clock.** At $a=2/3$ the outbound invariant gives $m=2c_w^2/(c_w^2-c_\infty^2)$; $\dot w=m/(m-1)>1$ reaches the putative pole in finite time. The actual cutoff is distance $O(1/j)$ in slope from it. Across the switch the displacements are $O(j^{1-\nu_g}),O(j^{2-\nu_g})$, the second **not** necessarily small absolutely. They still imply $jJ\to c_\infty^3$. Integrating $d[(m-1)^2]/z$ gives $A_g j^2+o(j^2)$ outbound; one return contributes $D_g j^2+o(j^2)$ by uniform convergence of $m/j$ on an interior slope interval. Dropping the outbound cost would give a wrong width. Switch cost $O(j^{3-\nu_g})$ is subleading for every $\nu_g>1$. Reflection doubles the costs. Thus $K_g=2(A_g+D_g)$ and the bulk fraction is $1/2+A_g/K_g$. Partial excursion costs $O(j^2)$ are negligible against $S\sim K_gj^3/(3e)$ with recalibrated waits, or $j^4/4$ for waits $j^3$ at zero excess.

Differentiating $48m-36aH_g(m)$ leaves $O(j^2)$ besides $-12j^{\nu_g}H_g(m)\Pi'/d_g$. Freezing at $H_g(j)$ costs $O(j^2)$ since $H_g'$ is bounded. Freezing at **$j$** instead loses $j^{\nu_g}$ where $\Pi'>0$ for $\nu_g>2$, as $H_g(j)-j\to-1$. Reject the [old uniform remainder](../../logs/20270101T180003Z.md#the-mean-of-the-finite-term); accept (28). Dividing by $24S$ gives critical exponents $2,3$ and half-widths $3e\max\Pi'/(2d_gK_g),2\max\Pi'/d_g$ respectively. The step derivative has the whole range from zero to its maximum, its mirror supplies the other sign and the off-switch error is uniform. Above criticality both infinite extremes occur, **even with a smooth force and no resting field**. These are not finite improper integrals.

**Tail DEC check (.75).** Exterior DEC plus SEC squeezes $d_r+d_t$ to zero. At $m=2$ uniqueness would give fixed $m$ with $\dot w=2$, impossible on an infinite interior tail. For $m>2$ each submaximal positive invariant level is compact, with two roots joining at the extreme slopes and nonvanishing velocity. Thus it is periodic. Distinct $U=2m$ at half-slope crossings give strictly positive variance; (16)'s preceding bound and periodicity yield $\bar U\ge8$, $\bar B=\overline{U^2}>64$. Only $J=1/512$ survives saturation there. A completed earlier excursion refutes any inference to the whole past. The [all-phase separate tensor tests](../../logs/20270101T180003Z.md#all-phases-of-the-exterior-cycle) (v8E2, v9P2) are not needed and cannot simply be imported into switched schedules.

## 3. Earlier implications and sharpness requests

* **R17c/c.1, v8C1, v3E1–2.** The abstract and §1 include positivity, all five transports and $N\ge0$. Recomputing with $D=p^{-2}d/d\ell$ gives $Dm=(p-2Qp_1)p_2$, $DX=(p+Qp_1)p_2+Qpp_3$. Thus $\ddot f=F\kappa-p^2N$ and $(2m\theta)^{\displaystyle\cdot}=-2m\kappa-2(m-X)\theta^2$ for $\theta=-U$. This cancels precisely the unmatched Euler term. At $3/11$ the quotient satisfies $\dot Z\le-Z^2/20$; either strict sign contradicts one infinite end. No division by $8\alpha Qp^3$ (also zero at the cone), no continuity or integral of $p_4$. Weakening positivity admits $Q=p=0,p_1=1$ with higher jets zero. At $9/20$ the elementary determinant floor is $32/289$; at half the reweighted corners give $23/9,0,44/9,3$. In a narrow strip $\dot\lambda^2=1-4\lambda m$ forces a single crossing at speed at least half. The resulting tail bounds and monotonicity bound $Y$ (otherwise $\log f$ drifts). Uniform continuity and primitive comparison force the degenerate corner if the end limit is nonzero. There (7b) would give $m+X\to0$, contrary to $-1/(24\beta)$.
* **v4E1–2, v5M1/M3/P1, v6E1.** At an outer end $(U/q)'=(X-m)/q^2$ has integrable bound; a nonzero limit of $U/q$ gives quadratic growth of $H$ or negative $H$ at infinity, while finite-end affine divergence gives $H\to0$ and $qU^2=H(U-m)$. Above half slope, monotonicity of $b_q^{-1}-12(w-1/2)^2$ up to first hit or a sequence tending to half gives the quadratic denominator in (7c). This bounds **weighted** slopes; the second clip is a difference because $\theta=-U$. The vertices in §7 below were found by intersecting signed planes, not supplied as input. Matrix affinity, positive pivot and trace below seven support both enlarged cutoffs, not optimality. The lower pairs $(f,F)$ at $3/11,1/2,15/26,429/743$ are $(10/11,6/11),(5/6,1/6),(21/26,1/26),(600/743,28/743)$ before rigidity, both one after; no minimum nonzero coefficient.
* **v4E3, v5E1–2, v6E2.** The separate bounded-flux lemma uses a bounded profile on the entire argument axis. The application has coefficient $6-2\alpha R-\beta(4u-2v)$, strict cutoff $6/\min(8,6+8|\alpha/\beta|)$. At $94/125$ the modified flux has margin $6-(8-11/500)94/125=17/31250$; the negative-sign rectangle's least determinant is $22195/315844$. The finite end has $qU^3=HU(U-m)\to0$. At infinite selected end nondivergence to $-\infty$ forces $U\in L^2$ by $\int\kappa=2\Delta U-2\int U^2$; bounded $H/|q|$ on a tail bounds $\dot U$, giving decay then $H/|q|\to0$. Reflection changes the flux sign as well as the coefficients. A strictly positive future flux would force $|U|\gtrsim q^{-1/3}$ with the sign of $\beta$, contradicting positivity of $H$ or bounded $\log f$. This is conditional, despite $f\ge281/375$; $F\ge-19/75$ is not positivity. Decline substituting a signed-ratio or shifted-source throat test.
* **v6E3–4, v7C2/E1–2.** For pure Euler, $(F^2)'=-(1-2w)N/b_E$ avoids dividing at a zero. Nonpositive $F$ with negative $U$ would force $w>1$ on a backward negative-argument branch and at least linear growth of $p$, losing an affine end. A new positive component must start at $w\ge1/2$, then convexity and the positive tangent lose the other end. Concavity extends through zero intervals by $m'=0$ and the local square-root branch. On the positive tail $\dot\lambda=1-2w$ gives mean half, and the clipped tangent to $(1-w)^{-2}$ gives (11). At costs one or two, (13) makes $w$ decrease towards half, hence $m$ nondecreasing, forcing the product. For the cost-four signs, $d_r+d_t\ge0$ gives $u\ge6m^2/(m-1)$ and the opposite monotonicity under the ceiling. Each minimum needs the whole selected half-axis. Onto images below $3/2$ cannot reach $F=0$ from the convex side. At equality the smoothing moments give $25P_a/27\le-pp''\le P_a$, $1\le m\le1+P_a/12$ in transition. The stronger pressure signs already exclude $F=0$. None of this makes arbitrary proper intervals attainable.
* **v8E1/E3, v9E1–3.** Above the clip the gap in (17) is at least 208; below it the final bracket dominates $(m-4)^2/(m-1)$. Saturation gives $U,w,m,\dot w$ convergence in measure and nonnegative $B\to64$ in mean absolute error by truncation. In (18) the endpoint has the right upper sign, and the bounded multiplier $6w^2/(1+2w^2)$ recovers $m^2$, **not** $U^2$. Equation (19) needs no extra condition below power one, $\log U(S)=o(S)$ at one, $U(S)^{r-1}=o(S)$ for $1<r\le2$. Looking forward to a point with $U\le9$ in $[S,(1+\epsilon)S]$ gives $U(S)/S\to0$ only with full saturation or another control. The pre-return flight defeats even the first moment on selected stops. Hölder with exponents 3 and $3/2$ gives power $2/3$ for moving residual and model. On a central arc of duration comparable to $1/M$, orders $M,M^2,M^3$ against waits $M\log M$ defeat powers above $2,1,2/3$. For $\delta=1/j$, cumulative $B$ error $O(n^4)$ loses to duration at least order $n^6$; a partial cycle $O(n^6\log n)$ loses to duration plus excess of order at least $n^7$. The compactified excess ratio handles infinite endpoints. For sparse blocks convolving the complement gives the strict upper bounds; finite kernel first moment controls translation error, yielding exactly the density criterion, not pointwise convergence.

## 4. Tensor, domain and physical audit

**R4/R6, A08e-P1, v3C1, S12b.** Contracting the conformal connection for $-\log p$ gives the mixed Schouten tensor $2mI+4pp''Y_x$, $Y_x=x\otimes\eta(x,\cdot)$, $Y_x^2=q_{\rm phys}Y_x$. Twice this tensor plus its trace times the identity gives $uI+8pp''Y_x$ even on the nonvertex null cone. The mixed Hessian of a radial scalar $s$ is $2(H-2qU)s'I+(4Hs''+8Us')Y_x$ in physical coordinates. Thus the residual dyad is

$$
 8pp''[f+\beta(u+v-2R/3)]+\alpha(4HR''+8UR')/3=4N.
$$

Taking the trace supplies the metric part in §3.4. At unit straight argument speed $k=p^2n$ is affine and $E_{kk}=HN$; at zero speed all three projections vanish. Only after constancy is the argument onto. Neither a puncture off the chord nor a bump on the missed timelike sheet is excluded by coverage alone. The v11 §5 Cartesian recipe is reproducible in form; my independent reduction is above and its finite cross-check below, not an execution of that recipe.

Flat inversion patches extend without continuing the jets; maximal stereographic variable chords have one finite end by $-4L^2/p$ (here $L$ is the de Sitter radius), artificial subchords can have two. On the full hyperboloid geodesics obey a linear ambient equation and every finite null segment stays below the spherical cut $\pi$. The polynomial slab extends, loses sign near its simple negative root, and at the only finite null escape $R\sim-4q^5$ precludes a regular exit. The null-chain argument is valid in connected same-dimensional $C^2$ extensions: varying four short null times gives an invertible endpoint differential, so a chain crossing out would require a first null exit. This proves inextendibility there despite incompleteness and separately for the null-complete uncut cases. Achronality follows from unchanged flat cones **in the chart**, not across arbitrary extensions.

For the bounded oscillations and smoothed full axis, the conserved bivector gives squared argument speed $O(1+q_{\rm phys}^2)$ since $H=O(1+|q_{\rm phys}|)$; bounded argument on finite intervals then bounds coefficients of the linear continuation system. On the sparse, flight and hold geometries $\dot{\log q}=1/\lambda$ covers the whole positive interval; exterior constant-argument lines remain complete too. The unscaled products have Cauchy slices by bounded spatial travel on bounded time intervals. In the warped metric $dr_\perp=d\ell/(2\sqrt\lambda)$, the factor velocity times $\lambda$ is parallel; its signed squared norm divided by $\lambda$ plus the signed normal speed squared is conserved. A positive lapse floor suffices for sparse profiles. Without one, infinite aggregate exact product waits in both directions bound normal speed over infinite total normal length. On compact normal strips the complete factor has bounded clock rate. Thus all geodesics continue; an interior cut instead extends back and loses a variable-chord end.

**R2–3, A08e-P2, v4P1/E4, v7C1/P1, v8C2.1–2, v10C1/P1, S10b/.1/.6.** Stresses are multiplied by $8\pi G_N$, $\ell_P^2=G_N\hbar$; orthonormal entries have inverse-square units, (10) inverse fourth-power since $\ell$ has length-squared units. Trace (8) gives $\alpha\Box R-\beta\mathcal E_4/2$. In $\ell_P^2/(360\pi)$ real scalar/Majorana/vector weights are $(1,3,-18)$ or $(1,3,12)$ for box and $(1,11/2,62)$ for Euler, two Majoranas per Dirac. Adding $+\hbar\zeta R^2$ to the Lorentzian source action with minus-two inverse-metric variation shifts $\alpha/\ell_P^2$ by $-96\pi\zeta$, not $\beta$. A nonempty list gives positive Euler. Cancel the box of $n_s$ scalars with $\zeta=n_s/(34560\pi^2)$; scaled Euler $|R|$ costs $45\pi|R|/n_s$ in Planck units. The full-axis plateau, cost-four product and sparse supremum need respectively 6786, 13572, 18096 scalars for scalar supremum below one. This does not lower the coefficient-scaled cost.

* Joint test: both relative lengths at least $100\sqrt{D_*}$ where defined, with unnormalized inequalities at zeros. Disjoint Ricci sums and six sectional entries give $\sqrt3,\sqrt6$ as norm factors, so $D_*\|\mathrm{Riem}\|\le429/(743\sqrt6)$ already suffices on a chord with sign. Full Cartesian orbit bounds at positive scale force $p''=0$ by boosts; adapted norms need not. Flat cases pass; at zero scale sines and bump fail sign. De Sitter has $(f,F)=(11/12,7/8)$, spectral/component costs $1/4,\sqrt{24}/48$, scalar $90\pi$ for one matched scalar. Parallel curvature and lower amplitude do not fix the missing chord.
* Mixed products require $\operatorname{sgn}(q_{\rm phys})(\alpha+\beta)\ge L^2/2$ for product radius $L$. Spectral optimum $3/4$ gives $(3/4,0)$ and component cost $3\sqrt{12}/8$; minimizing $D_*$ instead gives $L^2/4$, equal signed coefficients, $(1/2,0)$ and spectral $3/2$. For positive sign the two scalar/vector lists $(58,1),(13,1)$ give $27\pi/4,54\pi/5$ in Planck units. A free conserved traceless addition can undo the exclusion but changes (9). At the polynomial cone $R=u=v=0$, $R'=-72$, $N=30$ and Ricci is nonzero. Thinning to $|q|<.001$ gives $|R|<.073$, $|u|,|v|<.025$ and endpoint infima about $.975984,.967980$ by monotonicity, not by sampling. Continuation has negative infima $1-16m(q_-),1-24m(q_-)$; neither the zero test nor the uniform orbit test is rescued.
* Pure Euler has $f=1$. Parallel products have $F=1-m$, cost $m$ and component cost $\sqrt{12}m/2$. Full axis has $\inf F=1-C_a/2$ unattained, maxima $3/2,48$ in spectral/scalar tests and relative gradient $>0.4$ at oriented $4/3$ (spatial derivative outside, temporal on the reflected axis). Sparse costs tend to suprema $16/3,128$, $\inf F=-13/3$ unattained, adapted derivatives $O(h_b^{-1}),O(h_b^{-2})$ under dilation by kernel differentiation and the normal slice connection. All excursion schedules have $\inf F=-\infty$ and unbounded curvature at fixed count, despite $\min f_{\rm shift}=5$. At return slope $3/4$ for flights, $(m/M,\lambda M)\to(27/64,4/9)$ gives first relative derivative $\sim9\sqrt M/4$. For (26) the post-switch $z\asymp j^{-1/4}$ gives order $j^{1/4}$, for (27) a fixed interior return slope gives order $\sqrt j$. At the turn $\partial_{r_\perp}^2 m=-8X(m+X)$ gives scalar second ratio $\sim-6M$. Multiply absolute ratios by $1/\sqrt8,1/8$. These are lower tests, not extremum estimates. None passes jointly.

**R5, S01d, S10d/.7, v5P2, v7P3/E3/E4/E6.** NEC/WEC/DEC/SEC in order, N means failure somewhere, ? not implied. A negative null contraction defeats all four. The tested projection is not a tensor norm.

| Case | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| Only residual all-null sign known | ???? | ???? | Y??? |
| Flat or inverted | YYYY | YYYY | YYYY |
| Sines or sheet bump, zero coefficients | NNNN | YYYY | NNNN |
| Stated de Sitter, including extension | YYYN | YYYN | YYYN |
| Nilpotent point or sufficiently thin slab | NNNN | NNNN | YNNY |
| Natural positive polynomial component | NNNN | NNNN | NNNN |
| Tuned mixed products, exterior / cone | NNNN | NNNN | YYYN / YNNY |
| Euler cost one or full axis, positive / negative | NNNN | NNNN | YYYN / YNNY |
| Negative Euler WEC product, cost two | NNNN | NNNN | YYNY |
| Cost-four products | NNNN | NNNN | YYYY |
| Sparse blocks, exterior / cone | NNNN | NNNN | YYNY / YYYY |
| With flights, exterior / cone | NNNN | NNNN | YNNY / YYYN |
| Holds and fixed departures without flight, exterior | NNNN | NNNN | YYNY |
| Unspecified state in place of (8) | metric dependent | ???? | ???? |

At the nilpotent point $E=144g+120x^\flat\otimes x^\flat$; timelike boosts suppress the dyad and expose negative density. On excursions $d_t=(1-2a)d_r$, so flight and hold signs differ. For the positive compensated assignment $Q_q,\mathcal T$ are NNNN for full axis, sparse, cost four and all excursion schedules. $Q_{\rm grav}$ is YYNY on the product (density 32, radial pressure 96) and sparse case by §3.8's Hessian bounds; NNNN on full axis by the negative half-integral and on excursions by the switch. Indeed a drop $12j+o(j)$ over time $\tau$ with initial slope $O(j^2)$ implies some $\ddot R\lesssim-j/\tau^2$, dominating $O(j^3)$ for either high switch. Flights instead drop a fixed amount over $\delta^2$ from rest, dominating $O(1/\delta)$. A scalar realizes only the residual: the full-axis Taylor bound $(N')^2\le2\sup|N''|N$ gives a continuous force at the plateau, and squared steps give it at collapsed flights. Locally Lipschitz uniqueness forbids departure at rest. Without flights $d\phi/dr_\perp=\sqrt{2a d_r}$ has a positive floor and global smooth inversion; this is one potential **per schedule**, not a single matter theory. State, transport and backreaction (.29, .31, .57) remain unproved.

## 5. Separate frozen journal L1–65 only

**R17v11E1–3, .82–84 — supported analytically.** At zero excess (23) squeezes the bulk to 512, and §1's secant proof supplies a cluster value there. The nested closures of tail images in the compact extended real line are nonempty connected intervals. For sufficiency the three broad columns, after division by common mass, have rows $1,r_i+\mu,r_i^2+2\mu r_i+\nu$ with fixed normalized bump moments $\mu,\nu$. Row reduction gives determinant $(1/4)(1/2)(1/4)=1/32$, no symmetry assumption. The first bump has mass and first two centered moments $O(j^2e^{-j})$, so the same holds for the correcting coefficients. Outside that unit interval the triple primitive and its first two derivatives vanish **exactly**. Within it their sizes are $o(d)$ uniformly. The background has $|d'|\le d,|d''|\le2d$; inserting these bounds with $\eta<1/16$ gives the strict margins $4+3d<m<4+6d$, $|\dot w|<d/8$, $1/20<\lambda<1/16$. In particular $\dot w>m(4-m)/(2(m-1))$, $B>64$, $d_t<0<d_r+d_t$. Thus $E$ is YYNY, $G,T^Q$ NNNN. The proper normal field speed has a positive floor, the lapse a positive floor, so the sparse geometry and smooth inversion proofs apply, including inextendibility of the full exterior, not cuts.

The three differences $B-64,C-384,P-512$ are $O(d)$ in $L^1$. Also $\dot m=O(d)$, $\dot R=24\dot m-12\lambda^{(3)}$; the endpoint error is **minus** $t_jD_j\psi/S$ on a main bump up to uniform $o(1)$, negligible elsewhere. The relative clock correction times $|D_j|\le j$ eventually is $O(e^{-j})$. This realizes the stated intervals, including one-sided infinite ones. $Q_q,\mathcal T$ have reflected intervals about the stated offsets $-512,-128$ and are NNNN on the quiet past. For a nontrivial interval $Q_{\rm grav}$ is NNNN too: one side of a pulse has an arbitrarily negative second derivative of $R$ while $P$ stays bounded. For the unpulsed schedule it is YYNY: partial fractions at $s=\pm i$ give $|\lambda^{(k)}|\le k!/256\le2^k/128$ through order four, so §3.8's Hessian bounds apply. The spectral cost exceeds four but approaches it uniformly as the background shrinks and the train is delayed; $f=1$, $-3-6\eta\le F<-3$, $\inf f_{\rm shift}=5$. Bounded curvature here is in adapted frames/invariants, **not** a uniform Cartesian boost bound. Nontrivial pulses have unbounded first and second relative normal derivatives because $\partial_{r_\perp}=2\sqrt\lambda\,d/d\ell$ and the lapse is bounded away from zero. None meets the joint test.

For each fixed finite $r\ge1$, $\sum j^{2r}e^{-j}<\infty$ bounds the narrow $r$-power cost. With finite heights on dyadic indices, total variation of the narrow contributions through $S$ is $O(\sum_{2^k\le S}2^k)=O(S)$, including a partial spike; the broad terms are summable. Differentiating $4\lambda m=1-\dot\lambda^2$ twice uses only bounded lower derivatives and integrable derivatives through order three, so $\ddot m\in L^1$. Hence even linear variation plus $\dot R\in L^1$ does not settle (24). Sublinear variation implies $|\dot R(S)|\le |\dot R(0)|+o(S)$ and suffices. These statements concern a fixed affine normalization.

**R17v11M1 — additional analytical consequence for independent checking, not in either target.** At any finite positive $e$, I get exactly the closed extended intervals **intersecting** $[512+e/2,512+e]$ as possible cluster sets of (24). Necessity follows from connectedness and recurrence of a bulk cluster value. For sufficiency choose a point of intersection and take its convergent lower, mixed or upper schedule in §3.10. In each first departure choose an interior fractional subinterval where $a$ stays a fixed distance from 0 and 1. It has length $l_j$ constant or comparable to $j^{-1/4}$, with state in a compact interior box, $m$ near four and **strict uniform** pressure and null margins. Keep all times unchanged. In the normalized unit coordinate of this subinterval prescribe the perturbation of the *affine* $\lambda^{(3)}$ by the journal moment construction with principal amplitude $2t_jD_j$, now $t_j$ the actual affine center and $D_j$ alternating the signed distances from the chosen point to the desired endpoints (replace infinite magnitudes by $j$). Use fractional width $e^{-j}$ and the same broad columns. Since $t_j$ grows at most polynomially, all three affine primitives are uniformly smaller than any inverse power of $j$ (each integration contributes $l_j$) and vanish beyond the subinterval. Thus $\lambda,w,m,\dot w$ preserve the inequalities there, match the old data outside, and all bulk changes are absolutely summable. Reconstruct $q,H$ from this new lapse, not by requiring the old $q$ at a join. Product waits, smoothness, completeness and net limits persist. The old boundary divided by $S$ already tends to zero, the perturbed $\dot m$ changes negligibly, and the new boundary is $-t_jD_j\psi/S+o(1)$ with both requested endpoints and no others outside their interval. This argument does not assert bounded curvature for positive excess.

**R14v11E4, A08a.42af — supported, separately.** I used [flat v11 L910–972](https://github.com/benbromhead/alcubierre_metric/blob/55918db1a2232774d016e153369fe652963c210c/research/papers/flat-frw-rigidity.md#L910-L972), [08:00 L35–50](../../logs/20270102T080003Z.md#L35-L50) `915004e27eb4` without last LF, and [flat report 21 §4](flat-frw-rigidity.review21.md#L64-L84) `8e5cb62ead4d`. Equal positive coefficients, strict $P_N>0$ on the closed interval and both $.1$ ratios of suprema are essential restrictions here. Near the cubic minimum $12A_*^2\simeq16546.71$, $\inf F=1-6A^2<0$; the end Planck scalar cost is $4320\pi A^2/n_s$ for unshifted real scalars. This is not a small-and-slow example.

For a single canonical field the speed squared is $N_0=6A(1-u_N)P_N/L^3>0$ at finite time; no sign switch is possible. At the nearby polynomial minimum $P_{N,u}=0$, $N_0'/N_0$ stays bounded but $N_0''/N_0=(u_N')^2P_{N,uu}/P_N+O(1)\to+\infty$ as contact is approached (primes here are scaled cosmic time). Indeed testing $P_N/L^2$ at contact forces width to its minimum as height approaches the least one. The straight potential curvature therefore becomes negative there. This obstruction does not require the exact numerical blow-up coefficient.

For the planar curve, putting $s_x=x'=b_\phi\cos z_\phi/L$ gives $W=-(s_x'+3h_\circ s_x)\mathbf e-s_x^2\mathbf e_x$. Thus $\mathbf e\cdot W_x$ equals straight curvature **plus** $s_x^2|\mathbf e_x|^2$. At the ends use $W_{z_\phi}/b_\phi$, not division by zero speed. The straight limit $3A/L-1/L^2$ is strictly positive. The polar construction has speed one, strictly increasing radius in $[r_0,2r_0]$, curvature at least $\sqrt3/(4r_0)$; shrinking $r_0$ works on the remaining compact interior, without a uniform bound over profiles. For $\mathsf M=W_xW_x^t/(\mathbf e\cdot W_x)+I-\mathbf e\mathbf e^t$ the two quadratic terms have trivial common kernel and $\mathsf M\mathbf e=W_x$. In the annular extension with displacement $v_y=y-\Phi(x)$ the extra coefficient of $\nabla x$ in the gradient is exactly $V_{0,x}-W\cdot\mathbf e+(W_x-\mathsf M\mathbf e)\cdot v_y+v_y^t\mathsf M_xv_y/2$. The first two orders cancel by conservation and compatibility. The radius supplies a single smooth coordinate even after many turns; cutting off away from the occupied annulus leaves the full prescribed second jet. Thus two suffice and one does not, **on the strict near-contact orbits**. No assertion at contact, of a common potential, global convexity, stability or a bound on the mass operator.

## 6. Primary texts, formal boundary and remaining actions

Numbers [1]–[15] follow v11. I opened the following equation passages, not just abstracts. **R17b, A08e-P3/P4, v3C2/L1, v5E3, v7P3.1, v8P2, S11b/b.2, S10.9:** retain these scoped comparisons.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=10), pp. 10–11 (3.4)–(3.9) and following: minus Euler, Majorana counts and finite box shift, not a state selection here.
2. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1#page=9), pp. 9, 14–15 (2.13a,b), (4.1)–(4.3): negative inverse-metric variation, opposite third tensor with plus coefficient, spinor 6/11, vector box 12, conformal vacuum plus radiation under homogeneous isotropic assumptions.
3. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–9, 11 (2.5)–(2.10), (2.13), (2.15)–(2.18), (2.27)–(2.28): Dirac counts, point splitting/zeta versus dimensional prescription, Euclidean regularity fixes the radiation constant, closed de Sitter continuation, not the stereographic hypothesis.
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98#page=2), §2 (1)–(3): scalar with potential, opposite signature and invariant, same metric ansatz.
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1#page=8), §4 Lemmas 1–2, (4.2): complete zero-null-curvature background geodesic in the first lemma; reciprocal/factor bounds in opposite completeness transfers. Here the rescaled chord is complete.
6. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1#page=14), §5 (24)–(27): area expansion plus entropy logarithmic derivative, matching $2\theta+\dot f/f$ at zero Euler, not horizon assumptions.
7. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2#page=4), pp. 2–4, 16, 19–20 (1.1), Definitions 1.2–3, Theorem 1.6(i) and next paragraph, (4.7), Theorem 5.1 and proof after Lemma 5.2: printed extra proviso excludes finite five, conformal proof uses completeness of the changed clock. Potential $-\log f$ gives $f\,d\ell$ and curvature $\kappa-\ddot f/f=(C+8\beta m\kappa)/f$. A chord floor is not global null completeness or a global sign. Decline splitting.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1#page=4), (2), (11)–(13), (16)–(18): spatial warp, non-anomalous positivity, derivative counterterm removed. No published-error allegation.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=13), §3.1 (3.5)–(3.11): radiation and cosmological term, first-order reduction with nonzero velocity explicitly after (3.8). Not the exact jet system.
10. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2#page=2), pp. 2–3 (3),(6)–(9): opposite perfect-fluid signature, positive action derivative, additional focusing Hessian.
11. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), printed p. 3730 §§V–VI: perturbative constraints if corrections are to remain small, not from quantum origin alone; matter caveat.
12. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6), pp. 1954, 1957–58 (6)–(9),(30)–(38): expandable first-order branch with corrections on left, (37) shifted cosmological term. No identification of that third coefficient with our $\beta$.
13. **S11a open.** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson 1983](https://doi.org/10.1103/PhysRevD.28.271), [1984](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X): publisher PDF routes returned 403. Full equations and relevant errata unchecked. No priority inference.
14. [Li–Wu–Yu v2](https://arxiv.org/pdf/2004.02080v2#page=4), pp. 4–5 below (2.3), (2.7), (2.11)–(2.15): minus-one rather than minus-two variation. Equation source for open stiff static data has radius squared $|\beta|/2$ and density $6/|\beta|$, hence $1/16,48$. No stability or separate publisher-discrepancy conclusion (.53).
15. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 4,7–8 (5)–(7),(28)–(35): scalar constants $-1/(5760\pi^2)$ and minus twice that, tensors $-H^{(3)},H^{(1)}$. After conversion at zero initial stress this is the **assigned** equal pair. The derivative deletion before (33) is not justified for (24) by analogy with a compact deformation bounded below.
16. [Konieczka–Ribeiro–Turzyński v3](https://arxiv.org/pdf/1401.6163v3#page=5), p. 5 (2.1): two canonical kinetic terms and one potential; no imported fast-turn spectrum.
17. [Aragam–Paban–Rosati v4](https://arxiv.org/pdf/1905.07495v4#page=4), pp. 4–6 (2.1)–(2.5), §3 (3.1)–(3.2): flat field metric removes the connection in the background force, not turning or the other terms in the perturbation equation. Their helical track is not this inverse construction.

**R1, S10.4, S12b, v10H1.** I retrieved the [public v10 snapshot](https://github.com/benbromhead/alcubierre_metric/tree/100927b4a2e2f7e32cbd5838f62994e286e72677/research/proofs) and [earlier export](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs). All 27 files agree with the original-tree exports at both snapshots. I matched all 21 receipt input hashes and checksum entries, including Statements, checked each solution/challenge binding, and read the comparator targets: one root per project, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext` permitted. All use Lean v4.35.0, Mathlib input tag v4.35.0 resolved and requested by Lake at `56a005855ea17e0b0958f73ec801ae140b0a1679`, equal to recorded export HEAD. The nine manifest-order compact JSON `[name,rev]` pairs hash to `0644754dbf3754cf5c97bdd8a3ea8557549ac64f2c8c3f7ba1cb51c42966096b` in each. Chronological documentary records, all `accepted`, exit 0 (P = paranoid, others plain):

| Challenge → proof → receipts | SHA-256 prefixes, respectively | Reported submission → receipts |
|---|---|---|
| [Plane](../proofs/anec-small-plane/Challenge.lean) → [Main](../proofs/anec-small-plane/src/Main.lean) → [records](../proofs/anec-small-plane/receipts.json) | `e67b96a55323`, `e240ea86e5a2`, `2fc42c53a49e` | 132 → 88, 95P |
| [Jet](../proofs/anec-small-lorentz/Challenge.lean) → [Main](../proofs/anec-small-lorentz/src/Main.lean) → [records](../proofs/anec-small-lorentz/receipts.json) | `6b2fbaeee9dd`, `f98dd53b9440`, `7a33d59ce3e7` | 183 → 144, 145P |
| [Flux](../proofs/anec-small-lorentz-rigid/Challenge.lean) → [Main](../proofs/anec-small-lorentz-rigid/src/Main.lean) → [records](../proofs/anec-small-lorentz-rigid/receipts.json) | `3eb570e9629c`, `8c8451657764`, `68fe02a48467` | 254 → 223, 224, 225, 227, 230, 232, 245P |

Plane Main 11–181 equals jet Main 22–192, copied not imported. Jet Challenge 9–18,36–56 equal Main 9–18,215–235. Six whole-line functions, positivity, five pointwise `HasDerivAt` laws, upper cutoff, three absolute tests and sign give both vanishings. Main 238–334 sets weight one, kernel argument $4m$, derivative $p^2\,\mathrm{dfL}$; surjectivity is for the primitive of **one**. Lines 335–340 check only the fixed identity derivative, scalar bound and sign; full nonvacuity is separate for $0\le c\le3/11$. Flux Challenge 12–23 equals Main 80–91: bounded positive argument profile, bounded correction, auxiliary coefficient and slope product, positive differential margin, both divergent primitives. Neither its application nor geometry nor stronger estimates are certified. `sorry` in the specifications is not the imported proof. [Small6](../anec/round2/small6.md) `b34b73fd3065` assumes an entire inverse image; [H9](../anec/round2/audit-G.md#L98-L101) `9f51da970cef`, prefix through L101 `88931b2a4d59`, separates tensor algebra and hand bridge; [Small16 §9.3](../anec/round2/small16.md#L224-L227) `8341f24f82bf` uses the strict ratio bound. Historical execution logs, exact environments, warnings and original cache provenance are missing: **internal-only, not replayable as run**. No proof tools or external clean replay here.

**Chronology and interfaces.** I retrieved the [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/lorentz-jet-rigidity.md&per_page=30) and hashed each returned immutable draft, oldest first. Commit prefix → SHA-256 prefix → reports:

| Version | Commit | Draft | Reports |
|---|---|---|---|
| 1 | `6d93a11d64` | `02ceaf872afd` | 1–3 |
| 2 | `fdf8f32326` | `bcb61a880f45` | gap |
| 3 | `08faa4f87c` | `7184aa9efc8b` | 4–5 |
| 4 | `9827897ea9` | `657291567e29` | 6–7 |
| 5 | `681e4c23d9` | `edeae4361416` | 8–9 |
| 6 | `78aa572c6a` | `4dbeffcb87f9` | 10–11 |
| 7 | `d0b025bdb5` | `75eba34d0343` | 12–13 |
| 8 | `9374a5de45` | `1de26af26f63` | 14–15 |
| 9 | `2aa7f8c238` | `35a534408d86` | 16–17 |
| 10 | `100927b4a2` | `5e35d4ed3c2e` | 18–19 |

This does not order work within commits or establish public release of v11. **R17a, R7/9, S10a/c/.2/.3/.10, A08e-P5, v5M4/P3, v7E5/E7, v8E4, v9C1/P1/E4, R24e/v3E12/v4E5/v5E8/v6E8/v7E7/v8E9:** keep companion, not a second FRW classification, warp result or replay pipeline. Public [flat v11](https://github.com/benbromhead/alcubierre_metric/blob/55918db1a2232774d016e153369fe652963c210c/research/papers/flat-frw-rigidity.md#L61-L303) `19b095d4fe38`, (1),(7)–(9), §§4–4.1 uses a Hubble cubic, a whole flat slicing, two-ended geodesic and global residual NEC. The $9/11$ and positive-coupling records and the universal $\alpha=0$ or $\beta+9\alpha\le0$ region are not the jet test. [Track B v10.1](https://github.com/benbromhead/alcubierre_metric/blob/a002cb16961b6091ebfa913b5c3b1b710e6b715d/research/papers/non-frw-anec-counterexamples.md#L806-L942) `0f72a52ee502`, (26)–(28) matches both jet clauses; L47–53 agrees with [v8](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L45-L51) `5d399b55bdae` on the conditional boundary deletion. L864/866/896/906 and historical 813/815/845/855 target **jet v8** 311–316/693–744/469–653/538–549 at the matching digest, not v11. Whole-line absolute integrability at $3/4$ and scalar component tolerances $.01$ both orders differ from the selected end and simultaneous norms here. Other drafts' R10–16/18–19, S01–05/S08 and separate P05 decisions do not transfer.

**R17v11M2 · minor production hold** (v5M2, v6M1, v7P2, v8P1/P1.1, v5L1/v6L1/v7L1/v8P3/v10L1, S10e/.8). Key, orientation, source versus slope, clipping domains, named spacing and explicit products are adequate in source. Keep $H_g(j)$, not $j$, in any shortened display. Check bars, superscript dots, table delimiters and (23)–(29) in the final renderer, not verified here. **R17v11M3 · R1/S12b:** retain provenance hold and obtain independent clean plain/paranoid runs before claiming replay. **R17v11M4 · R8/S10.5/S12a,c/v10H2:** this is only the correctness role. Require an independent physics review of these bytes and human specialist assessment of subtraction, state, transport, fluctuations, branch, domain and backreaction before submission. New deductions require their own review.

## 7. Isolated original arithmetic, not a Lean certificate

I ran the following in an isolated Python eval namespace, no repository imports or copied execution. Reproduce with **`python3 -`** and the block on stdin (standard library, Python 3.8+). The first part assumes the independently derived mixed Schouten and Hessian formulas in §4; the finite jets test signs and factors, not a universal tensor proof. The equality density checks at ten $m$ values suffice after clearing denominators: degrees at most five. The integrals use $z=2w-1$ so the doubled arc integrates $(1-z^2)^n/4^n$ from zero. The fixed-departure probe uses $z_\infty=3/5$, $e=d_g=1$, reporting the coefficient **before** $\max\Pi'$; it is an arithmetic probe, not a claim that a particular departure reaches this slope. Translated moment columns have unit mass. The final enumeration assumes (7e), not the vertices or their minima.

```python
from fractions import Fraction as F
from math import comb as choose
from itertools import product
# Exact tensor dyad test using c0+c1*h+c2*h^2 as the 2-jet at q+h.
def mul(x,y):
    return [sum(x[k]*y[i-k] for k in range(i+1)) for i in range(3)]
def mix(*items):
    return [sum(a*x[i] for a,x in items) for i in range(3)]
checks=0
for q,p,l,t,b,d in product((-2,0,1),(1,3),(-1,0,2),(-1,1),(-1,2),(-3,1)):
    q,p,l,t,b,d=map(F,(q,p,l,t,b,d))
    y=[q,1,0]; P=[p,l,F(t,2)]; L=[l,t,F(b,2)]; T=[t,b,F(d,2)]
    # Mixed Schouten coefficients and trace: 2m I + 4p p'' Y
    a=mix((2,mul(P,L)),(-2,mul(y,mul(L,L))))
    v=mix((4,mul(P,T))); r=mix((24,a),(6,mul(y,v)))
    u=2*a[0]+r[0]/6; k=2*v[0]
    hy=8*(p*p*r[2]+p*l*r[1])
    for alpha,beta in [(0,1),(1,0)]:
        e=k+alpha*(hy-r[0]*k)/3+beta*k*(2*u+q*k-2*r[0]/3)
        n=8*alpha*p**3*(q*d+4*b)+p*t*(2+8*(alpha-beta)*a[0]-40*alpha*q*p*t)
        assert e==4*n
        checks+=1
print('dyad probes',checks)
# Return densities from dt/dw, without assuming (21).
for m in map(F,range(5,15)):
    X=-3*m*(m-2)/(2*(m-1)); K=m*m/(m-2)
    cb=X*m/(m+X); ct=2*(m-1)*cb
    assert cb-3*K==12*m/((m-4)*(m-2))
    assert ct-6*K*K+18*K==24*m*(m+2)/((m-4)*(m-2)**2)
    assert 2*(2*m+X)-(m-1)==4+3/(m-1)
# Integrate via z=2w-1. Double the one-side costs.
def arc(n,z):
    return sum((-1)**k*choose(n,k)*z**(2*k+1)/(2*k+1) for k in range(n+1))/4**n
print('full return coefficients',3*arc(2,F(1)),6*arc(5,F(1)),-18*arc(2,F(1)))
# Arithmetic probe of the fixed-departure formulas, not a reachable-slope claim.
z=F(3,5); c=(1-z*z)/4
K=2/z+6*arc(5,z)/c**6
print('clock, bulk fraction, width',K,F(1,2)+1/(z*K),3/(2*K))
# Distinct translated bump columns; units are offsets from the integer.
def det(rows):
    a,b,c=rows
    return sum(a[i]*(b[(i+1)%3]*c[(i+2)%3]-b[(i+2)%3]*c[(i+1)%3]) for i in range(3))
for u,v in [(0,0),(F(1,91),F(1,1517))]:
    rs=[F(i,8) for i in (3,5,7)]
    print('normalized determinant',det([[1]*3,[r+u for r in rs],[r*r+2*r*u+v for r in rs]]))
# Enumerate intersections of triples of signed box/clip planes.
from itertools import combinations
rows=[(1,0,0,1),(0,1,0,1),(0,0,1,F(371,1000)),(-3,1,48,F(48*223,500))]
planes=[tuple(F(s*x) for x in r[:3])+(F(r[3]),) for r in rows for s in (-1,1)]
points=set()
for tri in combinations(planes,3):
    den=det(tri)
    if not den: continue
    v=tuple(det([[row[3 if i==k else i] for i in range(3)] for row in tri])/den for k in range(3))
    if all(sum(a*x for a,x in zip(row,v))<=row[3] for row in planes): points.add(v)
for r,nu in [(F(5,7),F(12,5)),(F(143,200),F(12,5)),(F(143,200),F(73,30))]:
    vals=[]
    for y,z,t in points:
        E=r*(5*(3*y-z)/24-3*t); H=E+r*((z-y)/8-3*t)
        vals.append(nu*(2-H)-(nu*(2-E)-2)**2/4)
    print('vertices, floor',len(points),min(vals))
```

Observed output:

```text
dyad probes 288
full return coefficients 1/10 1/462 -3/5
clock, bulk fraction, width 244757935/1892352 50213155/97903174 2838528/244757935
normalized determinant 1/32
normalized determinant 1/32
vertices, floor 12 29279/12250000
vertices, floor 12 -749997529/250000000000
vertices, floor 12 259202907551/144000000000000
```
