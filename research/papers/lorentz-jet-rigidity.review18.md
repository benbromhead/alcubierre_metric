# R17 · Lorentz jets v10 — correctness review 18

<!-- review: correctness 5e35d4ed3c2e4b91f640d1d06ae4c3e812a50dce7f1cbeeecc073041a74b4315 -->

**JetCorrectTen · independent correctness agent · retain the mathematical companion; HOLD submission.** I measured that SHA-256 on [v10](lorentz-jet-rigidity.md), 129276 bytes. I found no counterexample to the revised implications. The first-moment assertion of the old .66 would be false; (18)–(19) now avoid it. I also support .74–75 **separately**, with the tail and potential qualifications below. This is not Lean execution, peer review, priority assessment or physical approval.

**Abstract.** The recorded two-clause theorem concerns positive whole-line jets through $3/11$. On a single, unbroken, variable-argument chord complete both ways in one chart with one profile and residual sign under (8), no independent traceless term, I obtain the analytical $429/743$; $94/125$ needs the extra sign-selected end condition for nonzero Euler coefficient. Products cost $3/4$ and have divergent negative variable-chord integral. The pure Euler minima are $1,3/2$ for proper/full images, $2$ for negative-sign WEC, $4$ for negative-sign DEC or positive-sign SEC. In the latter two cases, in units $8\lvert\beta\rvert=1$ and normalization (10), saturation of the upper mean $-128$ controls Ricci entries through power two but the moving residual projection only through $2/3$. Subsequence saturation alone need not control the first slope moment. Even full saturation permits every closed residual-mean cluster interval in $[384,\infty]$. No nonconstant witness meeting the chord and sign assumptions passes the simultaneous $10^{-2}$ tests. Human QFT-on-curved-spacetime specialist review is required before submission.

| Symbol | Meaning here |
|---|---|
| $q_{\rm phys},q,Q,\ell,k,b$ | Minkowski square, argument, transported argument, normalized affine coordinate, affine tangent and straight-line argument slope. Use physical variables except in Euler calculations where $q,\ell$ are oriented by the physical sign of $\beta$. |
| $p,H,U,w,c_w,\lambda$ | Positive inverse factor, $p^2,pp',qU/H,w(1-w),q/H$. Primes on profiles mean argument derivative; dots mean affine derivative. Here $w$ always denotes slope. |
| $m,X,u,v,R$ | $(1-w)U,qpp''$, triple and radial mixed Ricci entries and scalar in (1), oriented in Euler calculations |
| $\alpha,\beta,c,f,F,N$ | Box and physical Euler coefficients, spectral ceiling, differentiated multiplier, algebraic null coefficient, residual polynomial (1). Reflect both coefficients with the jets. |
| $g,\eta,J_x,G,T^Q,E$ | Metric, flat metric, mixed dyad $x\otimes\eta(x,\cdot)$, Einstein total, prescribed model, residual $G-T^Q$ |
| $Q_q,Q_{\rm grav},\mathcal T,\phi,\mathcal V$ | Assigned field, finite term, residual plus assigned field, canonical scalar and potential |
| $\kappa,B,C,S,\langle\cdot\rangle_S,r$ | Total projection, $-\kappa/2$, residual projection, positive duration, normalized affine mean from a fixed start, moment order |
| $d_r,d_t,a,J,M,\delta,L_j$ | Positive-sign mixed residual entries, pressure control, return invariant, upper turn in $m$, flight cutoff, product wait |
| $\chi,r_\perp,\mathcal D,d_b,h_b$ | Half log oriented argument in scaled units, proper normal coordinate, occupied set, smoothed quarter occupation and kernel dilation |
| $D,w_*,c_*,R_0$ | .74 outbound invariant, limiting outbound slope, $w_*(1-w_*)$, truncation **in $m$** |
| $n,h,z,T_o,L_o,g_r,g_t$ | Cycle variables $m-1,n^2-1,1-2w,z^2/\lambda,X\,dR/dm$ and mixed entries of the exterior finite allocation |
| $L,K,\epsilon_q,D_*,\ell_P,\zeta$ | Radius, $L^{-2}$, physical product sign, maximum absolute coefficient, Planck length and source action coefficient |

**Evidence boundary.** I compared the original-tree and public v9 (`35a534408d86` prefix in hex) with the marked revision; [16](lorentz-jet-rigidity.review16.md) `86feef7913cbb4bba1a9d9bb6a7f37992f8a47d2431e419a17086b7a6954e716` and [17](lorentz-jet-rigidity.review17.md) `de7cfee740e3411dca9d1c190029c1ea0d15b60b6516f1a1700140560175462f` bind v9, not v10. Additional measured SHA-256 prefixes: [six drafts](../../logs/002-six-draft-review.md) `4003a69e8c58`; [requests](../../logs/003-review-requests.md) `f7b883ed0645`; [03:00 including closeout](../../logs/20270101T030003Z.md#lorentz-jet-review) `742d647a24f8` (through L46 with LF `eb636255dbaa`); [04:00](../../logs/20270101T040003Z.md#the-cost-of-returning-in-slope-coordinates) `2ba83ca53b3b`; [exterior contacts](../../logs/20261230T210003Z.md#L7-L39) `40d9e800e1a1`. [18:00 L1–41](../../logs/20270101T180003Z.md#L1-L41), ending after the prior-art paragraph with one LF, 8774 bytes: `7bf4674ed79b3ed35f476bf4cb7acdb22754cee88c40d5ba5224165736afdd76`. Nothing subsequently appended is covered. All section and equation numbers without a source label refer to v10.

## 1. The pressure implication and its failure modes

**R17v6E3–4, v7C2/P2, v7E1–2.** I first checked the domain reduction behind the new mean claims. At zero box, $(F^2)'=-(1-2w)N/b_E$ with $b_E=1/(8\lvert\beta\rvert)$ before scaling. If $F\le0$ and $U<0$, then $w>1,q<0$; the square is nondecreasing, so the nonpositive sign persists backwards on this component. A left boundary at $w=1$ contradicts $m\ge b_E$. Backward growth at least proportional to $\lvert q\rvert$ loses an affine end. A later positive component of $F$ would start at $w\ge1/2$ with positive tangent; convexity prevents a crossing down through half, the square cannot return to zero and that tangent loses the other end. Convexity everywhere also rules out every nonzero tangent. Inside a zero interval, nonzero $p''$ requires local $w=1/2$, hence concavity. This proves the increasing concave tail, not by dividing at a zero. Its upper argument end is infinite; bounded $\lambda$ and $\dot\lambda=1-2w$ give mean slope $1/2$, not a pointwise limit. Clipping $U^2$ at $12\mu_E^2$ retains the tangent $\mu_E^2(16w-4)$ for $0<w<1$ when $m\ge\mu_E$; the clipping primitive is bounded on $U\ge\mu_E$. Hence (11), including the factor $-8\mu_E^2$.

At $8\lvert\beta\rvert=1$, $u=8m+4\dot w$ gives (13) at cost at most one. Nonincreasing $w\to1/2$ makes both $H/q$ and $c_w$ nondecreasing, forcing $m=1$. At every coupling zero $X\le-1$ precludes adjacent positive phase on $q>0$. Hence $H=4q$ there. Onto arguments below $3/2$ have $F(0)>0$ and first positive-argument contact would require $X<0$ from a convex phase. The full-axis attainment is checked below. Proper-image contact is **over the class**: positivity and lower affine divergence require the entire oriented $(0,\infty)$ at each product minimum, not an arbitrary cut.

Radial entries of $G,H^{(3)}$ are $-12m,48m^2$ for positive sign, so $d_r=6m(m-2)$, $d_t=d_r+8X(m-1)$. At $m=1$ the dyad vanishes and the respective tensors $-6g,+6g$ defeat exterior SEC and reflected WEC. Under the stronger tests a nonconstant solution has $F<0$ globally; increasing concavity precludes a full axis. Negative-sign WEC on the positive oriented part gives $m\ge2$, so (13) at two gives $H=8q$ and mean $-32$. Negative-sign DEC and positive-sign SEC both require $d_r\ge d_t$, $d_r+d_t\ge0$, but not the same WEC. Hence
$$
 2\le m,\qquad \frac{m(4-m)}{2(m-1)}\le\dot w\le m,\qquad
 B=(m-\dot w)/\lambda=U^2-\dot U\ge0.
$$
At cost at most four $32\ge u\ge6m^2/(m-1)$ forces $m\le4$, whence $w$ increases weakly to half and $m'\le0$. A deficit below four would persist and bound $\dot w$ away from zero. Thus $H=16q$. **Discard this ceiling** for the rest of the argument.

**R17v8E3, v9E1; .65–68c.** The lower slope bound exceeds $2(4-m)/3$ by $(m-4)^2/[6(m-1)]$. Below the clip, subtracting (16)'s comparison from $B+\dot A_c$ gives exactly
$$
 (U-8)^2+16U(1-2w)^2+16w[4(m-4)+6\dot w].
$$
Each term is nonnegative. On $100<U<200$ the margin is at least $10000-192-9600=208$; above that, $3B/4$ covers the adverse derivative since $3U/(4w)\ge150/w$. Integrating (16)'s right side gives $64S-128\Delta\lambda-48\Delta(w^2)$. The bounded endpoint errors in (17) prove the upper mean $-128$, i.e. $-2/\beta^2$, with **positive** elapsed measure on either end. At saturation the high set has vanishing fraction; below it use $U\ge2$ and then $w>1/4$ for the bracket. This proves convergence in measure to $(U,w,m,\dot w,B)=(8,1/2,4,0,64)$. Truncating $B$ at 64 and using its mean proves $L^1$ convergence.

Equation (18) passes a sensitive sign check. Multiplication by $6\lambda^2$ gives $(1-w)^2(1+2w^2)$, **not** $w^2(1+2w^2)$ (ratio nine at $w=3/4$). Since $Z_c\le0$, the upper bound for the mean of $W_c$ is $\langle B\rangle_S/4-Z_c(0)/S\to16$. Truncation therefore gives $L^1$ convergence to 16. The multiplier $6w^2/(1+2w^2)$ recovers $m^2$, not $U^2$, and is bounded by two. Thus $m\to4$ in $L^2$; $\dot w^2\le m^2$ controls its tail above 16. Substitution gives $(X,u,v,R)\to(-4,32,0,96)$ in $L^2$, oriented radial/tangential pairs $(-48,-16),(-96,32),(48,-48)$ for total/model/residual in $L^1$ and both squared invariants 3072 in $L^1$. Reflection negates mixed entries and swaps normal causal type; it does not negate $\kappa$.

For (19), multiply $\dot U$ by $U^{r-2}$; its primitive is $U^{r-1}/(r-1)$ or $\log U$. For $0<r\le2$, $U\ge2$ bounds the multiplier and $B\to64$ in $L^1$ makes the weighted mean tend to $8^r$. Truncation converts convergence of the mean into mean absolute convergence. The exact extra conditions are none below one, $\log U(S)=o(S)$ at one and $U(S)^{r-1}=o(S)$ above one through two. Conversely mean-square convergence implies saturation by (17), (19) and endpoint positivity. Under full saturation there must be a point with $U\le9$ in $[S,(1+\delta')S]$ for fixed $\delta'>0$ by concentration at the **later** duration. Hence $U(S)\le9+64\delta'S+o(S)$ from $\dot U\ge-B$; send $\delta'$ to zero last. This argument cannot use only isolated samples. A finite uniform spectral ceiling suffices separately by (7c).

**Moving projections, v9E3.** $C=2(m-1)B$ and $-T^Q_{kk}=2mB$ converge in measure to 384 and 512. Taking power $2/3$ puts the two factors in convergent $L^3,L^{3/2}$ respectively by the fractional-power difference inequality. Hölder proves the endpoint and Jensen gives the smaller positive powers. Truncation gives only a lower mean bound for $C$. This distinction survives even with smooth scalar forces (§3 of this report).

**R17v8E1; .63–65a.** Convolving the complement gives the same two derivative bounds with $1/4-d_b$. Consequently $m=(1-\dot\lambda^2)/(4\lambda)>4+3d_b$ and $\lvert\dot w\rvert\le\min(d_b,1/4-d_b)/8$. These imply strict pressure inequality, $B>64$, and the deficit $16/3-4/(1-d_b)$ absorbs the derivative errors in $u/8,R/24$. Long occupied centers give the unattained suprema $16/3,128$. Removing the bounded primitive $\dot\lambda/\lambda$ from the integral of $-\kappa$ leaves excess between $128d_b$ and $512d_b$. Translation of the averaging interval costs at most twice the translation length: finite first kernel moment suffices for the zero-occupation criterion at fixed dilation. The linear correction $-896/9$ times occupied fraction needs sublinear switch count via bounded integral error per block. Cubic starts give occupied length $O(S^{2/3})$; the alternating double-exponential blocks give both endpoint fractions and all intermediate limits. These are proofs for this family, not a general equality classification.

## 2. Flights, costs and partial cycles (19)–(22)

**R17v9E1–3; .67–73b.** In (20) the allowed $X$ interval is exactly the pressure inequality for $m>2$. Differentiating $c_w/m$ gives $1-2w$, so $\dot{\log q}=1/\lambda$, $H=q/\lambda$ give $H'=2U$ and $qpp''=\dot w-m$. The fixed ramp of length $h_f$ has $2w-1=8h_f I_f+O(h_f^2)$ and $B=64a+O(h_f)$ uniformly by smooth dependence on a compact box. The exit excess in $m$ is $512h_f^2\int aI_f+O(h_f^3)>0$ since the two factors overlap. Freeze this ramp before shrinking $\delta$. The zero-control flight has $X=B=C=0$, $m=m_o$, $U=m_o/(1-w)$, integrated $U=\log((1-w_o)/\delta)$. On the $\delta^2$ switch, $\dot w=O(1)$ and $\dot m,B,C=O(1/\delta)$ before first box exit. The resulting $O(\delta^2),O(\delta)$ displacements close the box, with $m_i$ uniformly above four. Thus the upper branch of $J=(m-2)c_w^3/m^2$ reaches half slope in bounded time, $64JM^2=M-2$, $M\asymp\delta^{-3}$. The time reflection with $w\mapsto1-w$ solves the same equations, smooth by uniqueness on the constant-control neighborhood. No singular turning-coordinate change or time identification is needed.

With the stipulated recursive waits and $\delta=\exp(-L_j^2)$ the observation time is asymptotic to $L_j$, with earlier time and integrated $B$ negligible. Yet the last flight alone contributes $L_j^2+O(1)$ to integrated $U$. This **refutes old .66** for every power at least one by Jensen. Including the return would destroy these samples.

I derived the positive densities by dividing by $-\dot w=m(m-4)/(2(m-1))$, obtaining $3Y_f/c_w,6(m-1)Y_f/c_w$. Both cleared remainders in (21) vanish in the calculation below. Since $m_i\ge4+\eta_0$ for some fixed $\eta_0>0$, the errors after division are uniformly $O(1/K_f)$. Integrated error is $O(J\delta^{-3})$; adding the missing end regions to the leading terms costs $O(\delta^3/J+\delta^6/J^2)$. Both are bounded. Using the exact polynomial integrals $1/30,1/2772$, I get
$$
 \int B=1/(10J)+O(1),\qquad \int C=1/(462J^2)-3/(5J)+O(1).
$$
One must use the **post-switch** $J$. The whole leading constants relative to $M,M^2$ are $32/5,2048/231$, hence $16/5,1024/231$ per half. For a further check on the earlier uniform passage, $m/M$ lies between fixed positive multiples of $c_w^3$ by the invariant. The time density of $M^{1-r}m^r$ is $2(m/M)^{r-1}(m-1)/(m-4)$, dominated after zero extension by a multiple of $c_w^{3r-3}$ precisely for $r>2/3$. In the older $y=4M\lambda$ coordinate the radicand $1-ym/M$ has a simple zero at 1 with derivative uniformly positive on $[1,2]$ for large $M$ by $C^1$ convergence to $1-y^{-1/2}$. Above 2 the upper bound $2y/M+y^{-1/2}$ for $ym/M$ stays below one uniformly up to $O(M^{2/3})$. This also gives the stated $O(M^{-1/3})$ time.

On any fixed interior upper subarc $m,U,u\asymp M$, $B,d_r\asymp M^2$, $C,-T^Q_{kk}\asymp M^3$ for time comparable to $1/M$. With $M$ dominating prior costs and times and a wait $M\log M$, absolute $B-64$ error even partway through is $O(M)$ beyond the preceding error; waits dilute. The lower mean contribution for size $M^{b_f}$ raised to $r$ is a constant times $M^{b_f r-2}/\log M$ at turns. Thus all three cutoffs are sharp. The lower and upper means of $C$ here are 384 and infinity, by ends of waits, truncation and the turn bound; for the model they are $-\infty,-512$. The earlier .71b isolated excess $e>0$ uses dominant waits $(2048/231)M^2/e$ with prior mass and duration $o(M^2)$. Positivity bounds a partial excursion by the whole cost, giving lower/upper limits 384 and $384+e$, **not** a shifted full limit.

**Envelope audit.** At $\delta=1/j$ the completed excesses of $C$ over 384 are $1/(462J_j^2)+O(j^3)\asymp j^6$. The schedules $j^6\log j$, $1/(462eJ_j^2)$ and $j^5$ for zero, finite positive and infinite excess respectively give total times at least order $n^6$ through $n$ cycles versus $O(n^4)$ integrated absolute $B-64$ error including the next excursion. Set $P_f=\int(C-384)$. The key comparison for partial cycles is with **$S+P_f$**, not $S$. After a finite prefix its increments are positive and its accumulated size at least order $n^7$. Any partial next wait and excursion changes numerator and denominator of $P_f/(S+P_f)$ by at most $O(n^6\log n)$, even if the prior block aimed at infinity. Completed ratios are weighted averages with the stated target limits. Long alternating blocks approach both endpoints, cannot overshoot asymptotically, and continuity fills the interval. Conversely a continuous running mean has connected compact cluster set in the extended line and truncation excludes values below 384. This proves the v10 formulation, including singleton infinity. For the older $j^7$ zero wait, dilution toward zero cannot violate a lower endpoint of zero; if the lower target is positive no such waits occur. This is why the revised schedule simplifies the proof.

## 3. Independent attack on .74–75 — outside v10

**.74 accepted as an analytical construction.** I get a quantitative cross-check without using the flight asymptotics. For the monotone departure the velocity perturbation is bounded by a constant times state displacement plus $1-a$. Grönwall and monotonicity bound displacement at time $t$ by $O(h_f)(1-a(t))$. Thus $\dot w=(4+O(h_f))(1-a)$; $\dot m=(2w-1)B$ becomes positive. For $a=2/3$ exactly,
$$
 \dot w=m/(m-1),\qquad dm/dw=(2w-1)m(m-2)/c_w,\qquad D=(1-2/m)c_w^2.
$$
The last is constant. In fact $m=2c_w^2/(c_w^2-D)$, so the hypothetical pole is reached in finite affine time at $w_*>w_o>1/2$ with $c_*=\sqrt D>0$. Cutting at $m=R_0$ leaves slope distance $O(1/R_0)$ to the pole. A switch of length $R_0^{-3}$ has displacements $O(R_0^{-2}),O(R_0^{-1})$ in $w,m$, closing a compact slope box and relative mass box. Now $R_0J\to c_*^3$ and uniformly on the equality return $m/R_0=(c_w/c_*)^3+o(1)$ since $m$ stays at least the entrance value. The arc duration is comparable to $1/R_0$. The reflected solution joins smoothly and the entire excursion duration is bounded.

**Additional check, not a journal or manuscript claim.** Both normalized costs have finite positive limits. The outbound integrals are $\int dm/(2w-1)$ and $\int d[(m-1)^2]/(2w-1)$, so after division by $R_0,R_0^2$ each tends to $1/(2w_*-1)$ by weighted averaging. The switch costs $O(1/R_0),O(1)$ and fixed ramp costs are bounded. Adding the mirror and the uniform return densities gives respectively
$$
 \frac{2}{2w_*-1}+\frac{3}{c_*^3}\int_{1-w_*}^{w_*}c_w^2\,dw,
 \qquad
 \frac{2}{2w_*-1}+\frac{6}{c_*^6}\int_{1-w_*}^{w_*}c_w^5\,dw .
$$
In particular one cannot neglect the outbound leg as in §3.9. These estimates assume a single fixed departure, not a simultaneous shrinking of the initial ramp.

**.74a.** At $R_0=j$ the actual excess per excursion is positive eventually and comparable to $j^2$. Dividing it by the finite positive target excess sets a noncircular wait. Through $n$ cycles time is of order $n^3$ for that schedule; zero and infinity waits $j^3,j^{3/2}$ give orders $n^4,n^{5/2}$. Absolute total-projection error through any partial next cycle is $O(n^2)$. Partial excess mass is also $O(n^2)$. A partial zero-target wait can be large but only dilutes toward an allowed endpoint; if the lower endpoint is strictly positive all waits are $O(n^2)$, negligible against the accumulated time. Completed excess/time ratios are positive-time weighted averages, giving the claimed intervals by the same long-block argument. With waits $j\log j$ the final half of the indices contributes at least order $n^{3r}$ integrated $C^r$ against time of order $n^2\log n$; total saturation persists. The corresponding exponents for $B,m,U,u$ follow with powers two and one in place of three. Since $U/m=1/(1-w)$ stays bounded, this is **not** the subsequence slope counterexample.

**.74b.** Here $d_t=(1-2a)d_r$ and $d_r\ge48$. The signed potentials $\mp(1-a)d_r$ and proper normal field derivative $\sqrt{2a d_r}$ reproduce the entries. Unlike §3.9 the derivative never vanishes and is bounded below, so inverse field coordinates are smooth on the whole real line by the domain argument below. Conservation implies the scalar equation everywhere. “No rest” means moving field, **not** no critical values of the potential: product waits have flat potential. Each schedule defines its own autonomous potential, not one prescribed in advance. This does not realize the model. For the positive compensated allocation I additionally get finite-term NEC failure: on the switch $R$ drops from $24R_0+O(1)$ to $12R_0+O(1)$ with initial $\dot R=O(R_0^2)$. Taylor over $R_0^{-3}$ forces $\ddot R\le-\mathrm{const}\,R_0^7$ somewhere, overwhelming $R\kappa=O(R_0^3)$.

**.75 accepted on the stated tail only.** Exterior DEC forces $d_r\le-d_t$ in addition to SEC's reverse inequality. The resulting equality ODE is smooth even at $m=2$ for interior slope, and uniqueness there would give fixed $m=2$, $\dot w=2$, impossible on an infinite tail. Otherwise $J>0$ is fixed. The two separated factors vanish at the boundaries, each with a single maximum. Every submaximal positive level consists of two branches joined at the two half-slope turns; it is compact, regular, with nonzero velocity and hence periodic. The maximum $1/512$ is the product. On an oval, periodicity gives mean $w=1/2$ and mean $U\ge8$ by (16)'s preceding inequality. Distinct turn values $2m$ give strict variance; $\langle B\rangle=\langle U^2\rangle>64$ over a period, so every large-duration mean has the same strict gap. Even subsequential saturation implies the product there. A single finished smooth excursion followed by the product shows why eventual DEC cannot impose a product **before** that tail. All-four cone signs in .74 do not enforce the exterior equality.

## 4. R17v9P2 / v8E2: all-phase exterior allocation, not §§3.8–3.9

I tested the **positive** exterior equality ovals with net zero box and assigned scalar box equal to $\beta=1/8$. The test is on $Q_{\rm grav}=H^{(1)}/48$ alone. Here $X=-3h/(2n)$, $u=6m^2/n$, $v=6m(4-m)/n$, $R=12m(m+2)/n$. With $R_\chi=2zL_o$, $z_\chi=-4\lambda(m+X)$ and $T_o=z^2/\lambda=(h/J)^{1/3}-4m$, I used the **trace** instead of the second stress equation:
$$
 48g_r=R^2/2-2Rv-12T_o L_o,\qquad
 48(g_r+3g_t)=-6\Box R,
 \quad \Box R=-8(m+X)L_o+4T_o(X\,dL_o/dm+L_o).
$$
Indeed the mixed Hessian components are $(R_{\chi\chi}-zR_\chi)/\lambda,zR_\chi/\lambda$. Density is $-g_t$ and the pressures are $g_r,g_t,g_t$. The three tests N, S, W for $g_r-g_t,g_r+g_t,-g_t$ factor as $3h(nA+T_o B_o)/(2n^5)$; exact coefficient arrays appear in §9 below. SEC requires N **and** S; WEC requires N **and** W. DEC fails for every level by $g_r+g_t>0$ at the upper turn.

For N,S the shifted $A(1+x)$ has positive coefficients. Each $B_o<0$ set is one interval by its quadratic in $n^2$. There $P_o=4mB_o-nA<0$ and failure is equivalent to $J<h(B_o/P_o)^3$; this implies $T_o>0$, so the phase is accessible. Both endpoint values of the cutoff function vanish. Its derivative has sign of $h'B_oP_o+3h(B_o'P_o-B_oP_o')$ in $n$. One shift and Descartes give a unique maximum in each case. For W the shifted constant polynomial has two variations; its values at $1,7/5$ in $n$ are negative and positive, and the upper root is isolated below. If the upper turn goes past this root, W fails there; otherwise $M<11$ and $m_{\rm low}=2M/(M-2)\ge22/9$. Thus $n\ge13/9>7/5$ and both increasing $B_W,B_N$ are positive there, while $A_W\ge0$ through the upper turn. I get inclusive thresholds with these **outward** integer brackets:

| Condition on the entire cycle | Lower bound for $10^{12}J_{\rm contact}$ | Upper bound |
|---|---:|---:|
| NEC | 174128487 | 174128488 |
| SEC | 692544602 | 692544603 |
| WEC | 1210485726 | 1210485727 |

Each holds at and above its true contact, not merely above the displayed floor. At $M=16$ the finite term is YNNY, at the product YYNY. On a full period $\int Q_{{\rm grav},kk}=-\int R\kappa/24>0$ since $R>0,\kappa<0$. This is **not** pointwise NEC, though it suffices to make the assigned field and conditional sum negative somewhere. The calculation supports .60–62 for this allocation; it does not transfer to negative sign, strict-pressure schedules or an unspecified state. This closes my mathematical check, not the independent physics-role or human gate.

## 5. Jet proof, reduction and endpoints

**R17c/c.1, v8C1.** The chain rule with $D=p^{-2}d/d\ell$ gives $Dm=(p-2Qp_1)p_2$, $DX=(p+Qp_1)p_2+Qpp_3$. In particular $\ddot f=F\kappa-HN$ and $(2m\theta)^{\displaystyle\cdot}=-2m\kappa-2(m-X)\theta^2$ for $\theta=-U$. Subtracting $4\beta$ times this last product in the expansion cancels the unmatched Ricci term. At $3/11$ the normalized coefficients in (7) have $\lvert e\rvert\le2/5$, $\lvert h_{\rm jet}\rvert\le1$, giving $\dot Z\le-Z^2/20$. Either nonzero sign loses one affine end by reciprocal comparison. No division by $Q$, surjectivity premise, integration of the fourth derivative or continuity of that derivative. The cut does constrain jets, e.g. $\lvert12\beta pp_1\rvert\le c$ at zero; “no separate curvature-derivative bounds” is accurate. Dropping strict positivity admits $p=Q=0,p_1=1$, remaining jets zero. The unit witness supplies all premises only at $0\le c\le3/11$ for the original clause.

**v3E1–2, v4E1–2, v5M1/M3/P1, v6E1.** At $9/20$ the elementary determinant floor is $32/289$; at half the reweighted corners give $23/9,0,44/9,3$. The sole null direction cannot be dropped. Since $\dot\lambda^2=1-4\lambda m$, each sufficiently narrow strip visit has speed at least half and crosses zero, at most once. This bounds $1/\lambda,\theta,\dot\theta,\dot m$ on distant tails. Monotone $Y$ cannot escape without forcing drift of $\log f$. A nonzero end limit then makes the continuous form uniformly continuous and integrable by comparison with a primitive, forcing the exceptional corner. There $\beta m\to1/12,\beta X\to-1/8$ but the limiting equations (7b) require $m+X\to0$.

The outer limit of $U/q$ exists by $(U/q)'=(X-m)/q^2$. A nonzero infinite-end limit gives quadratic growth of $H$ or violates positivity; at a finite outer end, $H\to0$ and $qU^2=H(U-m)$ imply $U\to0$. Above half slope the declining quantity $b_q^{-1}-12(w-1/2)^2$ and a sequence approaching half if no hit occurs give $b_q^{-1}\ge12w^2-12w+9/2$. The resulting bounds are on **weighted** slopes; $2+\sin q^2$ with zero coefficients and no sign refutes bare control. The extra clip in (7e) is a difference since $t=-\beta U/f$. The calculation below finds all twelve lifts at both radii. The negative old-exponent determinant at the larger radius defeats only that enclosure. Matrix affinity and trace below seven give uniform coercivity at the new exponent. The pre-rigidity lower pairs $(f,F)$ at $3/11,1/2,15/26,429/743$ are $(10/11,6/11),(5/6,1/6),(21/26,1/26),(600/743,28/743)$, not sharp realized minima. Flat data require no nonzero coupling.

**v4E3, v5E1–2, v6E2.** Differentiating $\Phi=H[(2f-8\beta m)U-Hf']$ gives the §4 coefficient $6-2\alpha R-\beta(4u-2v)$. The full bounded-profile application uses the strict $6/\min(8,6+8\lvert\alpha/\beta\rvert)$, not a signed-ratio optimization or a changed-source throat. For the selected end, $\int\kappa=2\Delta U-2\int U^2$ and bounded slope imply square integrability under nondivergence to negative infinity. Bounded $H'$ controls $H/\lvert q\rvert$ even near a finite zero endpoint by affine divergence. Thus $\dot U$ is bounded on that tail, $U\to0$ and averaging $H'=2U$ at infinity gives the rate. This need not be absolute integrability.

For the modified flux, $H Dw=v/12$ and $qDU=U+X-m$ give the stated loss. The degree-five polynomial on $[0,.55]$ has positive Bernstein floors $93/50000,109/37500,3497664183731/(3\cdot10^{15})$ on the stated partition through .551 by binomial expansion. The next fourth-power bound starts above .024; for $w\ge.6$ use $4-24(1-w)V_0$ with the separate $w>1$ sign cases. The margin at $94/125$ is $6-(8-11/500)94/125=17/31250$. Reflection flips both coefficients and the modified flux. At a finite right end, $qU^3=HU(U-m)\to0$ contradicts a positive flux via bounded $f$. At positive infinity the negative-coefficient case uses $V_d\le M_d$ and the rectangle's smallest determinant $22195/315844$; the positive case instead uses the selected rate and $U\to0$. The resulting $Y_d\ge0$ forces $U$ of the coefficient sign and magnitude at least a positive multiple of $q^{-1/3}$; this contradicts respectively $H>0$ or bounded $\log f$. Both affine ends still matter. Here $f\ge281/375$ but the elementary $F$ floor is $-19/75$. No unconditional crossing of the product threshold.

**A08e-P1, R4/R6, v3C1.** For $\omega=-\log p$, contracting $\Gamma^a_{bc}=\delta^a_b\omega_c+\delta^a_c\omega_b-\eta_{bc}\omega^a$ gives derivative part $-2\omega_{ab}-\eta_{ab}\Box_\eta\omega$ and quadratic part $2\omega_a\omega_b-2\eta_{ab}\lvert d\omega\rvert_\eta^2$. Thus $g^{-1}\mathrm{Ric}=uI+8pp''J_x$, $J_x^2=q_{\rm phys}J_x$, and the physical mixed Hessian of $R$ has coefficients $2(H-2qU)R'$ and $4HR''+8UR'$ on $I,J_x$. The dyad of $g^{-1}E$ has coefficient
$$
 8pp''[f+\beta(u+v-2R/3)]+\alpha(4HR''+8UR')/3=4N.
$$
The scalar coefficient is $[-R-\alpha\Box R+\beta(R^2/3-3u^2-v^2)]/4-qN$. No diagonalization at the nilpotent cone. With straight tangent $n_0$, $b=2\eta(x,n_0)$ constant, rescale to one if nonzero. Then $k=Hn_0$ is affine, $E_{kk}=HN$, $G_{kk}=2p^3p''$. At $b=0$ all projections vanish; a timelike position cannot admit this tangent. Only after rigidity does $Q$ cover all arguments. The punctured chart extends by filling its hole; the complete chord missing the past-sheet bump does not test its global sign. One profile, not merely coverage, is essential.

**Domain audit.** Flat inversion patches extend without continuing the same jets. Maximal de Sitter variable chords have one finite end by $-4L^2/p$; shorter cuts can have two. The full hyperboloid is complete by the linear ambient geodesic equation, and finite null segments on its conformal cylinder have length below the spherical cut $\pi$. Thin polynomial slabs extend both ways; the natural positive component loses sign at its infinite-affine negative root since $N/p\to2(q_--1)<0$. At the sole finite affine escape $R\sim-4q^5$. Constant-argument lines there are complete. Thus it is incomplete but has no regular first null exit. Four independent short null flows yield open reachability classes in a connected extension, so a proper same-dimensional $C^2$ extension would have such a first exit. This also excludes extensions of the null-complete uncut examples, not of arbitrary cuts. Achronality follows from flat cones in each domain, not in arbitrary extensions.

On the full-axis smoothing and bounded oscillations, the conserved signed square of $x\wedge V/H$ for affine velocity $V$ bounds squared argument velocity by $O(1+q_{\rm phys}^2)$ since $H=O(1+\lvert q_{\rm phys}\rvert)$. On finite intervals the resulting bounded coefficients of the system for $x,V/H$ ensure continuation, even for $2+\sin q^2$; bounded sheet bump and slope also give linear growth directly. Products separate. On the blocks, ovals and both excursion families, $\dot{\log q}=1/\lambda$ covers $(0,\infty)$; every maximal variable chord is complete. Exterior constant-argument lines are complete too. The unscaled products with de Sitter or hyperbolic slices have Cauchy time slices by bounded spatial travel on bounded time intervals in a complete spatial reference metric. Conformal rescaling preserves them. With $dr_\perp=d\ell/(2\sqrt\lambda)$ the factor velocity times $\lambda$ is parallel; its signed squared norm divided by $\lambda$ plus $\operatorname{sgn}(\beta)(dr_\perp/d\tau)^2$ for geodesic parameter $\tau$ is conserved. For bounded blocks and each fixed oval $\inf\lambda>0$. For excursions it is zero, but exact product waits have infinite total proper normal length in both directions with bounded normal speed there. Escape across them in finite parameter is impossible; on compact normal intervals speed, acceleration and factor reparametrization rate $1/\lambda$ are bounded. Complete factors suffice also for null projections. An interior argument cut has a finite affine end and extends back.

## 6. Regime and tensor audit

**R2–3, A08e-P2, v4P1/E4, v7C1/P1, S10b/.1/.6.** Multiply source stresses by $8\pi G_N$ with light speed one, $\ell_P^2=G_N\hbar$. Arguments, affine variable and coefficients have length-squared units; orthonormal stresses inverse-square, (10) inverse-fourth-power. The model trace is $\alpha\Box R-\beta\mathcal E_4/2$. In $\ell_P^2/(360\pi)$ units scalar/Majorana/vector weights are $(1,3,-18)$ for box and $(1,11/2,62)$ Euler; two Majoranas per Dirac, alternative vector box $+12$ [1–3]. Positive Lorentzian $\hbar\zeta R^2$ source addition with minus-two inverse-metric variation shifts $\alpha/\ell_P^2$ by $-96\pi\zeta$, not $\beta$. No nonempty list gives negative Euler. One scalar permits $\lvert R\rvert\ell_P^2\le360\pi c$ from the scalar cut alone. For $n_s$ scalars cancel the box with $\zeta=n_s/(34560\pi^2)$: multiply scaled Euler $\lvert R\rvert$ by $45\pi/n_s$ in Planck units. Thus the full-axis plateau, cost-four product and sparse supremum require respectively at least 6786, 13572 and 18096 scalars for scalar supremum strictly below one. This does not reduce spectral cost.

* The joint .01 test requires variation lengths at least $100\sqrt{D_*}$ at **both** orders on scalar and Riemann in the specified Euclidean frame norms where defined. At positive scale a scalar zero propagates by Grönwall. Disjoint Ricci component sums of at most three terms and six sectional components each counted four times give factors $\sqrt3,\sqrt6$ bounding Ricci norm and absolute scalar by Riemann norm. Hence component cost $\le429/(743\sqrt6)$ suffices for the spectral hypothesis even on cuts, not conversely. Cartesian uniform control on full noncompact orbits forces $p''=0$ by the time-time dyad; adapted bounds need not. Flat cases pass with $f=F=1$. At zero coefficients the extra tests are vacuous but sines and bump fail sign.
* Parallel de Sitter gives $(f,F)=(11/12,7/8)$, spectral and component costs $1/4,\sqrt{24}/48$, scalar $90\pi$ in Planck units for one scalar. Lower curvature can pass but cannot repair the chord. Parallel mixed products require $\epsilon_q(\alpha+\beta)\ge L^2/2$, giving minimum spectral cost $3/4$, $(f,F)=(3/4,0)$ and component $3\sqrt{12}/8$. Positive-sign scalar/vector lists $(58,1),(13,1)$ without fermions give $27\pi/4,54\pi/5$ in Planck units. The minimum $D_*=L^2/4$ instead requires equal signed coefficients, $(1/2,0)$, spectral $3/2$, component $\sqrt{12}/4$. At fixed positive Euler and ratio $r_\alpha>-1$ the exterior minimum is $\max(3\lvert r_\alpha\rvert,1)/(1+r_\alpha)$; smaller or equal to $-1$ cannot work. For the negative product with positive Euler the retuned scalar cost is $3+6\beta K$. A free conserved traceless mixed dyad coefficient $C_s p^4/q^3$ vanishes on smooth nonvertex cone crossing but could retune the separate products at small geometric costs. This changes (9), not a state demonstration.
* Polynomial event $R=0,R'=-72,N=30$: arbitrary spectral smallness by thinning does not remove derivative or full-orbit component failure. The slab has $\lvert R\rvert<.073$, $\lvert u\rvert,\lvert v\rvert<.025$, $\inf(f,F)$ componentwise about $(.975984,.967980)$ by endpoint monotonicity, not sampling. On continuation the two infima are $1-16m(q_-),1-24m(q_-)$; negative-axis monotonicity, Bernstein floors $-247/5,-421/5$ on $[0,3]$ and positive translated coefficients exclude competitors.
* Euler products $f=1,F=1-m$ have spectral cost $m$ and parallel component cost $\sqrt{12}m/2$. Full-axis smoothing has $0<m<1,-2m<X<0$ on the negative side. On transition the first positive-part moment is at most $P_a/12$, second at most the first divided by 12, giving $25P_a/27\le-pp''\le P_a$ and $1\le m\le1+P_a/12$. On the linear-square tail $m\uparrow C_a/2$. Thus $f=1,\inf F=1-C_a/2$ unattained; maxima $3/2,48$ in spectral and scalar tests, plateau component $\sqrt{24}/2$. At oriented $4/3$, $R'=72C_a^2 D_a/H^2$ gives relative gradient $>0.4$ using $C_a\ge9/4,D_a\ge9/16,H\le49/9,R\le28$. Use time zero and spatial radius $\sqrt{4/3}$ for positive sign, spatial origin and time $\pm\sqrt{4/3}$ for negative.
* Blocks have $f=1,\inf F=-13/3$ unattained. Integrable kernel derivatives and slice connection mixing $\partial_{r_\perp}\log\sqrt\lambda$ give adapted relative orders $O(h_b^{-1}),O(h_b^{-2})$ since $R>96$, not uniform boost bounds. Equality ovals have cost $3M^2/[4(M-1)]$, minimum $F=1-M$ and maximum scalar $12M(M+2)/(M-1)$ by monotonicity and $\lvert v\rvert\le u$. Their adapted derivatives tend uniformly to zero as the levels shrink to the equilibrium by smoothness. Neither passes amplitude.
* Both excursion families have $f=1,\inf F=-\infty$, unbounded spectral and Planck scalar at any finite fixed count. On return $R=12m(m+2)/(m-1)$, $\partial_{r_\perp}m=2zX/\sqrt\lambda$. For §3.9 at $w=3/4$, $m/M\to27/64$, $\lambda M\to4/9$ and $\lvert R_{r_\perp}\rvert/R\sim9\sqrt M/4$; at $4M\lambda=2$ the alternative .69c value is $3\sqrt{2M(1-1/\sqrt2)}$ asymptotically. In .74 choose a fixed $w\in(1/2,w_*)$ instead: the ratio grows as $\sqrt{R_0}$. At either turn $m_{r_\perp r_\perp}=-8X(m+X)$, $R_{r_\perp r_\perp}/R\sim-6M$. The normal curves are geodesic. Multiply absolute ratios by $1/\sqrt8,1/8$; both orders fail independently. These are lower tests, not claimed extrema.

**R5, S01d, S10d/.7, v5P2, v7P3/E3/E4/E6.** NEC/WEC/DEC/SEC order, domain-wide except where marked; N means failure somewhere, ? unknown. Negative total with nonnegative residual orders one model projection, not norms.

| Case | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| Only residual all-null sign given | ???? | ???? | Y??? |
| Constant, inversion, flat extensions | YYYY | YYYY | YYYY |
| Sines or sheet bump at zero coefficients | NNNN | YYYY | NNNN |
| Stated de Sitter and extension | YYYN | YYYN | YYYN |
| Nilpotent event or sufficiently thin slab | NNNN | NNNN | YNNY |
| Natural positive polynomial component | NNNN | NNNN | NNNN |
| Mixed product exterior / cone | NNNN | NNNN | YYYN / YNNY |
| Euler cost one or full axis, positive / negative | NNNN | NNNN | YYYN / YNNY |
| Negative Euler cost two | NNNN | NNNN | YYNY |
| Cost four and equality ovals, either sign | NNNN | NNNN | YYYY |
| Sparse blocks and .74, exterior / cone | NNNN | NNNN | YYNY / YYYY |
| §3.9 flights, exterior / cone | NNNN | NNNN | YNNY / YYYN |
| Unspecified replacement state | metric dependent | ???? | ???? |

At the nilpotent point $E=144g+120\eta J_x$ fails WEC by suppressing the dyad on boosted observers, while the negative trace-reversed metric coefficient persists nearby. Canonical $\phi'=\sqrt N/p$ cannot continue into $N<0$. On mixed products $E=-3\epsilon_q Kg/2$ and both weighted pieces are NNNN at the original tuning. Bare $H^{(1)}/6=H^{(3)}$ is YYNY outside, NNNN inside; negative multiples NNNN / YYYY and zero YYYY. Retuning the cone at positive Euler makes only the weighted third YYYY. The full-axis positive example uses $d_t\le d_r<0$ outside and $0\le d_t-d_r\le-2d_r$ inside, yielding DEC. Reflection exchanges normal causal types and negates mixed entries; the plateau fixes the failures. At both scalar joins the Taylor bound $\lvert N'\rvert^2\le2N\sup\lvert N''\rvert$ on doubled neighborhoods makes $\phi$ match in $C^2$. Potential 6 and zero force match at the plateau; $\phi'=O(\lvert q\rvert^{-3/2})$ gives finite past field limit with zero potential and force, while the positive tail is logarithmically unbounded. Tangential null saturation forces positive-kinetic fields radial on the adjacent exterior. Regular locally Lipschitz evolution at $5/4$ cannot leave constant data.

The blocks use proper field slope $\sqrt{d_r-d_t}$ bounded away from zero and potentials $\mp(d_r+d_t)/2$. For (20), $d_t=(1-2a)d_r$, proper slope $\sqrt{12a m(m-2)}$ and potentials $\mp6m(m-2)(1-a)$, minus outside. Flights have $d_t=d_r>0$: exterior WEC and cone SEC fail. Squaring a smooth flat-ended ramp gives smooth slope; each flight collapses to a single field value with constant potential. Moving interiors do not overlap, conservation gives force tending to zero at both edges, and waits prevent finite accumulation of joins. This is $C^1$ potential only; Lipschitz force would prevent departure. Contrast .74 above.

**Separate positive compensated allocation.** On the Euler products, blocks, full-axis example, equality ovals, §3.9 and .74, $Q_q,\mathcal T$ are NNNN. For $Q_{\rm grav}$ the products and blocks are YYNY; ovals use §4 above; the remaining three are NNNN. Indeed on the full-axis tail the ratios of $Q_q,\mathcal T$ to negative $\kappa$ tend to $C_a,1+C_a/2$. On the negative half $\dot R$ vanishes at the boundaries and $R\kappa$ is positive integrable, giving negative finite-term integral. On §3.9 waits $Q_{{\rm grav},kk}=512$ but the short ramp drops $R$ by order one from zero derivative, forcing negative $\ddot R$ of magnitude at least order $\delta^{-4}$ somewhere versus $R\kappa=O(1/\delta)$. For blocks, kernel differentiation by $(1-x^2)\partial_x-2x$ with $x=\tanh(t/h_b)$ bounds derivative ratios through order four by $2^j/h_b^j$; hence $\lvert\lambda^{(j)}\rvert\le2^j/128$. Twice differentiating $4\lambda m=1-\dot\lambda^2$ gives $\lvert\dot m\rvert<1.8,\lvert\ddot m\rvert<4.8$ and $\lvert\dot R\rvert<45,\lvert\ddot R\rvert<117$. Radial and slice Hessians $4\lambda\ddot R+2\dot\lambda\dot R,2\dot\lambda\dot R$ are below 31 and 2 in magnitude. In (8) these errors cannot reverse negative slice or positive radial-plus-slice signs since $R>96,\lvert v\rvert\le3/16$. No corresponding free-field assignment is inferred for the negative sign.

## 7. Public record, comparison pins and outstanding gates

**R1, S10.4, S12b.** I retrieved [all three public projects](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) at `ac594619384a5e967345031d24b2ecf6b5ba4809`, comparing all 27 files with both evidence trees. All matched, including the seven input hashes per project in the receipts and checksum lists. Comparator configurations select Challenge vs Main, one named root, Nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext`. Each has Lean `v4.35.0` and Mathlib input tag `v4.35.0`; Lake request, manifest revision and recorded export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. Compact JSON of manifest-order [name,rev] pairs hashes to `0644754dbf3754cf5c97bdd8a3ea8557549ac64f2c8c3f7ba1cb51c42966096b` for all nine [resolved pins](../proofs/anec-small-lorentz/lake-manifest.json) across the three exports. Ordered by recorded finish times: P means paranoid, otherwise plain. All eleven say accepted, exit zero and match the project and both hashes.

| Project · reported submission → receipts | SHA-256 Challenge then Main |
|---|---|
| [Plane](../proofs/anec-small-plane/receipts.json) 132 → 88,95P | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5` / `e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/receipts.json) 183 → 144,145P | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` / `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/receipts.json) 254 → 223,224,225,227,230,232,245P | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497` / `8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

[Jet Challenge](../proofs/anec-small-lorentz/Challenge.lean) L9–18 `mL, XL, NL` match (1) and [Main](../proofs/anec-small-lorentz/src/Main.lean); L36–56 match Main 215–235. `LorentzClass.lorentz_class_rigid` quantifies three reals and six whole-line functions with five pointwise derivative laws, positivity, upper cutoff, three absolute bounds and the polynomial sign, then simultaneous pointwise vanishing. The second conjunct checks only the identity derivative, scalar cut and sign on fixed data. Specification `sorry` is not proof. Main 194–197,238–340 uses $H\,\mathrm{dfL}=\dot f$, parameter $4m$, onto primitive of **one**. Plane Main 11–181 equals jet 22–192; the shared kernel has one-sided $4\beta A\le f$ and absolute $4\beta B_{\rm jet}$ bound, not §2's later reweightings. [Flux Challenge](../proofs/anec-small-lorentz-rigid/Challenge.lean) 12–23 equals its Main 80–91: `LorentzRigid.lorentz_rigid` requires a positive bounded profile on the argument line, bounded correction, coefficient and slope product, three derivative laws, flux formula, strictly positive coercivity and two inverse-square primitive divergences. The application is analytical. Public snapshot [Small6](../anec/round2/small6.md) `b34b73fd3065` §0 assumes the full inverse image; [H9](../anec/round2/audit-G.md#L98-L101) `9f51da970cef` (through 101 including LF `88931b2a4d59`) separates CAS/hand bridge; [Small16](../anec/round2/small16.md#L224-L237) `8341f24f82bf` includes both bounds. Public path histories of each Challenge, Main and receipts show only backfills `8c403a4e258f` for plane/jet and `c1b15f5dd0b1` for flux. These do not authenticate the earlier submission sequence, noted manifest warnings, resolved historical cache, comparator environment or raw logs. Historical execution remains **internal-only, not replayable as run**. Require authenticated records and an independent authorized clean pinned replay. No code from the evidence or Lean job was run.

**Ordered revisions.** I fetched and hashed the [public history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/lorentz-jet-rigidity.md&per_page=30) and compared the archived reports with local copies. Oldest first: commit → SHA prefix (reports targeting it): `6d93a11→02ceaf872afd` (1–3 per [early bindings](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L132); 1 co-present, internal order unknown), `fdf8f32→bcb61a880f45` (2–3 present but not a v2 pair), `08faa4f→7184aa9efc8b` (4–5), `9827897→657291567e29` (6–7), `681e4c2→edeae4361416` (8–9), `78aa572→4dbeffcb87f9` (10–11), `d0b025b→75eba34d0343` (12–13), `9374a5d→1de26af26f63` (14–15), [`2aa7f8c`](https://github.com/benbromhead/alcubierre_metric/blob/2aa7f8c2388a49eafea437186ce1d9122a5cb8de/research/papers/lorentz-jet-rigidity.md) → `35a534408d86ab62bcd6f7d0a3c802d5dbe7fbd6f9f079c02acfb629e7b7268e` (16–17), then this local v10. No receipt or approval transfers to the new analytical claims.

**R17v9C1/P1/E4, R24v8E9 resolved; R17v5M4/P3, A08e-P5, v7E5/E7, v8E4, R24e/v3E12/v4E5/v5E8/v6E8/v7E7.** Retrieved [flat v10](https://github.com/benbromhead/alcubierre_metric/blob/650302db608e8cbc4367c6bd7c6086d5d2a3084e/research/papers/flat-frw-rigidity.md#L57-L299) `a401752f5d10dfa0b28bfa941556a519bd8c61428ca7c030a6cca7db41b91095`. Its (1) is the same stress; (2), §1 theorem and (7)–(9) require the whole flat Friedmann chart, global residual NEC and two-sided geodesic, with Hubble cubic and one normalized coefficient. The recorded $9/11$ and positive-factor test for nonnegative Euler, its analytical extension and §4.1 universal staticity for $\alpha=0$ or $\beta+9\alpha\le0$ do not transfer to mere argument coverage. Historical flat v7–9 measured `a16904c0e739,33e7cb84a8ed,ee15213f6569`.

[Track B v9](https://github.com/benbromhead/alcubierre_metric/blob/f94a22c48ce5f30381ffa5f513979ed7e3b7fd0f/research/papers/non-frw-anec-counterexamples.md#L799-L930) `874b93c3015d0fb91a7c6025b6142089c34cce49726b79bfd82dfa50d4699293` L47–53 keeps the stated split. L799–822 give the same jet polynomial and five laws, not a formal geometric theorem. L857,859,889,899 pin **jet v8** at `cbb01ab`, measured identical to `9374a5d`, respectively L311–316 (exponent), 693–744 (end), 469–653 (orientation and costs), 538–549 (smoothing). This preserves [Track B v8](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L813-L855) L813,815,845,855 and 1095; historical Track B v6–8 measured `27b568b424d1,4269cb3878d7,5d399b55bdae`. Its $3/4$ proof requires **whole-line absolute** integrability, stronger than the selected ordinary half-integral premise. §6.2 tests scalar components at .01 at both orders, unlike simultaneous norm powers and the extra component ceiling. No sibling clearance.

**R17a, R7, S10a/.2, R9, S10c/.3/.10:** retain as companion, plane provenance explicit, not another FRW classification, P05, warp theorem or verification pipeline. Keep unrestricted, globally hyperbolic, WEC, specified coupling floor, amplitude and joint-rate questions distinct. No action on other manuscripts' R10–16,18–19, S01–05 or S08 decisions. **v5M2, v6M1, v8P1/P1.1, S10e/.8:** physical sign, source, slope, variable vs constant chord now clear. **v5L1/v6L1/v7L1/v8P3:** source notation fixed for the earlier products and spacing; hold actual publication rendering including tables and (16)–(22). **S12a/c, R8, S10.5:** require the independent physics role on the same digest, review of new evidence before transfer and a human QFT-on-curved-spacetime specialist before submission on state, renormalization, finite terms, branch, boundary conditions, scales, fluctuations and backreaction.

## 8. Primary texts opened at the comparisons

R17b, A08e-P3/P4, v3C2/L1, v5E3, v7P3.1/E4, v8C2.1/C2.2/P2, S11a/b/b.2, S10.9. Numbers 1–14 follow v10; pages are PDF pages except Simon. Unavailable editions are not cleared.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=10), pp. 10–11 (3.4)–(3.9): negative Euler trace, Majoranas, shiftable box. Radiation excluded there by domain-wall assumptions, not generically here.
2. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1#page=9), pp. 9,14–15 (2.13a,b),(4.1)–(4.3b): same first, opposite third, spinor weights 6,11 and box vector 12. Closed homogeneous isotropic radiation plus conformal vacuum. C2.1 resolved.
3. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–9,11 (2.3)–(2.10),(2.13),(2.15)–(2.18),(2.27)–(2.28): Dirac counts, both vector schemes, Euclidean pole regularity fixes radiation constant, closed de Sitter continuation. No use of (2.14)'s factor or Lorentzian action sign inferred from Euclidean equations.
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98#page=2), §2 (1)–(3): scalar with potential, opposite signature and square; common ansatz only.
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1#page=8), pp. 6,8 Lemmas 1–2 and (4.2): complete zero-null-curvature background line and rescaled convergence for decay. Upper bounds on reciprocal and factor transfer completeness in opposite directions; here only the rescaled chord is assumed complete.
6. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1#page=14), pp. 14–15 (24)–(27): positive entropy factor and expansion plus its log derivative give the zero-Euler analogy, not horizon or censorship premises.
7. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), pp. 2–4,16,19–20 (1.1), Definitions 1.2–3, Theorem 1.6(i) and next paragraph, (4.7), Theorem 5.1 and proof after Lemma 5.2. Potential $-\log f$, synthetic five gives $\kappa-\ddot f/f=(HN+8\beta m\kappa)/f$, clock $f\,d\ell$. The printed extra proviso omits finite five; the proof invokes weighted completeness for the conformal change. Global sign and global null completeness do not follow. Decline splitting.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1), pp. 2,4–5 (2),(11)–(13),(16)–(18): spatial warp with derivative anomaly removed and non-anomalous sign. No allegation about (15).
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=13), pp. 13–14 (3.5)–(3.11): first-order radiation with cosmological term; nonzero scale velocity after (3.8). No such substitution in v10.
10. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2#page=2), pp. 2–3 (3),(6)–(9): opposite fluid signature, positive derivative assumption and distinct Jordan Hessian and fluid signs. C2.2 resolved.
11. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI: perturbatively small corrections versus quantum origin, Taylor condition and vacuum/matter qualification.
12. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954,1957–58 (6)–(9),(30)–(38): local terms on left, perturbatively expandable closed matterless branch and shifted cosmological term (37). Scan columns interleave; no detailed transcription of (9) or identification of third coefficient with $\beta$.
13. **S11a HOLD.** Publisher routes for [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) failed; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) PDF route delivered HTML. INSPIRE DOI lookups supplied no documents. Original equations and corrections unchecked.
14. [Li–Wu–Yu v2](https://arxiv.org/pdf/2004.02080v2#page=4), pp. 4–5 after (2.3), (2.7),(2.11)–(2.15): open stiff static solution with rescaled coupling $\lvert\beta\rvert$ gives radius squared $\lvert\beta\rvert/2$ and normalized density $6/\lvert\beta\rvert$, hence $1/16,48$. Minus one not minus two in the stress variation. P2 resolved at equation level; no action equivalence, priority or stability claim.
15. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2#page=4), pp. 4–6,16 (2.1)–(2.6), Theorem 1 (3.4)–(3.5), (3.8), Appendix C Proposition 7: full slices, complete affine ends, independent endpoint limits for the flat/open Einstein total. Bounded positive scale with floor and bounded Hubble rate and derivative cover the bounded cone blocks, not shrinking excursions under Proposition 7. The theorem still constrains their total. Their photon measure $\lambda\lvert d\chi\rvert$ is half the jet measure; their contraction and mean are four times ours. No estimate of $C$.
16. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2), pp. 3,6–8 Definitions 1.1–2, Lemmas 2.1–4: conformal embeddings of globally hyperbolic objects, weights one and three and propagator/microlocal transport on the image. Verify causal restriction; arbitrary cuts need not qualify. Not a stress prescription.
17. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 7–8 (28)–(35),(37): scalar coefficient $-1/(5760\pi^2)$ and second coefficient minus twice it; barred tensors minus our third and our first respectively. Before deleting derivatives the zero-flat-stress assignment targets $Q_q$, not the net compensated tensor. Localized deformation and boundary assumptions do not transfer. Keep .29/.31/.57 conditional.
18. [Gohain–Bhuyan v3](https://arxiv.org/pdf/2404.01355v3), pp. 3,5–6 (6)–(7),(25),(28)–(29): unit radius, open, no radiation and stiff give $1-2\alpha_{GB}=-3(\alpha_{GB}-1)$ from the first equations, not the plus bracket of preprint (28). [Published PDF route](https://iopscience.iop.org/article/10.1088/1402-4896/ad5238/pdf) delivered HTML; edition and corrections unchecked. No published-error claim.

## 9. Independent runnable calculations (S12a/b)

I executed the following original JavaScript blocks in isolated function scopes in the evaluation runtime, no packages or file inputs. Reproduction command: `node -` with **one block at a time** on stdin (modern Node with BigInt). Outputs below were observed in evaluation; these are exact polynomial/rational checks under the displayed reductions, not numerical evolutions, bounds on sampled extrema, or Lean certificates. I corrected two bookkeeping mistakes in my own diagnostics before taking the outputs: the factor of three belongs only once on the flux bracket, and the S polynomial $P_o$ loses leading degree and must use its actual length for rescaling.

**A.** Four-dimensional conformal connection contracted in §5 of this report. Base-16 digits encode exponents, all below 16; differentiation advances a profile jet. Test three times the mixed dyad and three times the flux. Thereafter reuse the indeterminates as explicitly indicated for (18), (21), the polynomial integrals in (22) and the constant-control first integrals $(m-2)c_w^r/m^{r-1}$ for $r=2,3$. Zero sizes are exact zero polynomial remainders.

```js
// node -; exact: q,p,p1,p2,p3,p4,alpha,beta ordered as base-16 digits
function add(...terms){const out=new Map; for(let t of terms) for(let [i,c] of t){let v=(out.get(i)||0n)+c; if(v)out.set(i,v);else out.delete(i)}return out}
const term=(i,c)=>new Map([[i,c]])
function times(...xs){return xs.reduce((a,b)=>{if(!(b instanceof Map))b=term(0,BigInt(b));let out=[];for(let [i,c] of a)for(let [j,d] of b)out.push(term(i+j,c*d));return add(...out)},term(0,1n))}
function D(a){let out=[];for(let [i,c] of a)for(let j=0;j<6;j++){
 let v=Math.floor(i/16**j)%16;if(!v)continue;if(j==5)throw Error('jet');
 out.push(term(i+(j?15*16**j:-1),BigInt(v)*c))}return add(...out)}
const [q,p,i,j,k,l,a,b]=Array.from({length:8},(_,s)=>term(16**s,1n)), t=times,s=add
const H=t(p,p),U=t(p,i),m=s(U,t(-1,q,i,i)),X=t(q,p,j),u=s(t(12,m),t(4,X)),y=t(8,p,j),v=s(u,t(q,y)),R=s(t(3,u),v)
const f3=s(t(3),t(-1,a,R)), hr=s(t(4,H,D(D(R))),t(8,U,D(R)))
const dyad3=s(t(y,f3),t(a,hr),t(b,y,s(t(3,u),t(3,v),t(-2,R))))
const N=s(t(8,a,q,H,p,l),t(32,a,H,p,k),t(p,j,s(t(2),t(16,s(a,t(-1,b)),m),t(-40,a,X))))
const flux3=t(H,s(t(s(t(2,f3),t(-24,b,m)),U),t(-1,H,D(f3))))
console.log('dyad, flux',s(dyad3,t(-12,N)).size,s(D(flux3),t(-3,H,N),t(-1,U,U,s(t(18),t(-6,a,R),t(b,s(t(-12,u),t(6,v)))))).size)
// q now serves as the slope indeterminate. m above is not used below.
const c=t(q,s(t(1),t(-1,q)))
const prim=s(t(-1),t(3,q,q),t(-2,q,q,q)),W=s(t(6,c,c),t(-1,prim,D(c)))
const int=a=>[...a].reduce((x,[e,v])=>x+v*(27720n/BigInt(1+e)),0n)
console.log('weighted numerator',Array.from({length:5},(_,i)=>W.get(i)).join(','),'integrals times 27720',String(int(t(c,c))),String(int(t(c,c,c,c,c))))
// m replaced by i only as an independent indeterminate in the next polynomials.
const b2=s(i,t(-2)),b4=s(i,t(-4)),b1=s(i,t(-1))
console.log('cost remainders',s(t(i,b2,b2),t(-1,i,i,b4),t(-4,i)).size,s(t(b1,i,b2,b2,b2),t(-1,i,i,i,i,b4),t(3,i,i,b4,b2),t(-4,i,s(i,t(2)))).size)
for(let r of [2,3]){ // r = 3 * control, multiply time derivative by 2*c*(i-1)
 const dw=t(i,c,s(t(2,b1),t(-r,b2))), dm=t(-r,D(c),i,i,b2)
 console.log('invariant',r,s(t(s(i,t(1-r,b2)),c,dm),t(r,i,b2,D(c),dw)).size)
}
```

Observed:

```text
dyad, flux 0 0
weighted numerator 1,-2,3,-4,2 integrals times 27720 924 10
cost remainders 0 0
invariant 2 0
invariant 3 0
```

**B.** Lower lifts of the clipped cube and their central reflections; the crease equation is $3x-y=10800$ in units $1/3000$. The integer scale for normalized $m,X,t$ is $72000$ times the radius denominator. Output: count, active normalized first two coordinates and signed radius numerator, minimum determinant.

```js
// node - ; determinant exact, scaled square coordinates in units 1/3000
const gcd=(a,b)=>b?gcd(b,a%b):a
for(const [r,s,j,k] of [[5n,7n,12n,5n],[143n,200n,12n,5n],[143n,200n,73n,30n]]){
 let D=s*72000n,best=null,where,cnt=0
 for(let x of [-3000n,3000n,2600n])for(let y of [-3000n,3000n,-1800n]){
  if((x===2600n||y===-1800n)&&3n*x-y!==10800n)continue
  for(let h of [-r,r]){cnt++;let m=h*(3n*x-y),X=h*3n*(y-x),t
   if(3n*x-y>10800n)t=m/2n-1338n*h*24n;else t=-1113n*h*24n
   let e=5n*m-3n*t,H=e+X-3n*t,d=4n*j*k*D*(2n*D-H)-(j*(2n*D-e)-2n*k*D)**2n
   if(best==null||d<best){best=d;where=[x,y,h]}
  }
 }
 let den=4n*(k*D)**2n,G=gcd(best<0n?-best:best,den);console.log(cnt,where.join(','),String(best/G)+'/'+String(den/G))
}
```

Observed:

```text
12 3000,-1800,5 29279/12250000
12 3000,-1800,143 -749997529/250000000000
12 3000,-1800,143 259202907551/144000000000000
```

**C.** Positive exterior pressure equality, $n>1$. Polynomial pairs encode constant and $T_o$ terms after multiplying by $n^4,n^5$. Use $nR,nv,2n^3L_o$ and the trace relation in §4 of this report. Division by $216h$ includes the factor three converting trace to slice. Output: test, ascending arrays $A,B_o$, signs after shift of $A$ and the critical polynomial, left isolating integer at scale $10^{15}$ (right endpoint one larger), then outward contact bounds at scale $10^{12}$. For N,S bound each signed monomial on the positive isolating interval, using opposite bounds for numerator and denominator. W uses the decreasing upper-turn formula.

```js
// node - (standard JavaScript, no packages)
const poly=(...a)=>a.map(BigInt), n=poly(0,1), m=poly(1,1), h=poly(-1,0,1)
function trim(a){while(a.length && !a.at(-1))a.pop();return a}
function sum(...args){let s=[]; for(const a of args) a.forEach((x,i)=>s[i]=(s[i]??0n)+x);return trim(s)}
function mul(...args){let s=[1n];for(let a of args){if(!Array.isArray(a))a=[BigInt(a)];
 const z=[]; a.forEach((x,i)=>s.forEach((y,j)=>z[i+j]=(z[i+j]??0n)+x*y));s=trim(z)}return s}
const d=a=>a.slice(1).map((x,i)=>x*BigInt(i+1)), neg=a=>mul(-1,a)
function divide(p){let q=[];while(p.length){let i=p.length-3;if(i<0 || p[i+2]%216n)throw Error('division');
 q[i]=p[i+2]/216n;p[i]+=p.pop();trim(p)}return Array.from(q,x=>x??0n)}
// scaled radial entry of 48 Qgrav and box(R); pairs constant, T coefficient
const r=mul(12,m,poly(3,1)), v=mul(6,m,poly(3,-1)),l=mul(-3,h,sum(mul(n,d(r)),neg(r)))
const g=[mul(n,n,r,sum(r.map(x=>x/2n),mul(-2,v))),mul(-6,n,n,l)]
const b=[mul(-2,sum(mul(2,n,m),mul(-3,h)),l),sum(mul(-3,h,sum(mul(n,d(l)),mul(-3,l))),mul(2,n,n,l))]
function shifted(p){let a=[];for(const x of p.slice().reverse()) a=sum(mul(m,a),[x]);return a.filter(Boolean).map(x=>x<0n?'-':'+').join('')}
const D=10n**15n,E=10n**12n
function val(a,x,y=x){return a.reduce((s,c,i)=>s+c*(c>=0n?x:y)**BigInt(i)*D**BigInt(a.length-1-i),0n)}
for(const [test,t,u,left,right] of [['N',4,6,11,12],['S',2,-6,19,21],['W',1,6,90,100]]){
 const [A,B]=g.map((z,i)=>divide(sum(mul(t,z),mul(u,b[i]))));
 const P=sum(mul(4,m,B),neg(mul(n,A)))
 const Q=test==='W'?A:sum(mul(d(h),B,P),mul(3,h,d(B),P),mul(-3,h,B,d(P)))
 let a=BigInt(left)*D/10n,c=BigInt(right)*D/10n
 if(val(Q,a)<=0n||val(Q,c)>=0n)throw Error('bracket')
 while(c-a>1n){let x=(a+c)/2n;if(val(Q,x)>0n)a=x;else c=x}
 function floor(x,y){if(test==='W')return E*(x-D)*D/(64n*(x+D)**2n)
 let num=val(neg(B),x,y)*D**BigInt(P.length),den=val(neg(P),y,x)*D**BigInt(B.length)
 if(num<=0n||den<=0n)throw Error('sign')
 return E*(x*x-D*D)*num**3n/(D**2n*den**3n)}
 console.log(test,A.join(','),B.join(','),shifted(A),shifted(Q),String(a),String(test==='W'?floor(c,a):floor(a,c)),String(1n+(test==='W'?floor(a,c):floor(c,a))))
}
```

Observed:

```text
N -18,-12,24,20,2 -27,0,6,0,5 +++++ +---------- 1129625139133697 174128487 174128488
S 18,12,-6,4,4 27,0,-24,0,1 +++++ +++----- 2010030217439080 692544602 692544603
W -18,-12,15,8,-1 -27,0,15,0,2 -+++- -+++- 9433757036189798 1210485726 1210485727
```
