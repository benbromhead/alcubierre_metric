<!-- review: physics 939c8f749dc31a66d266e2c33c00bb84009ae1f65a7710eeb26467333257ef71 -->
# R21 · Physical relevance of *One positive kinetic law for a pulsed shift and four signed loadings*

**Role:** physics, independent adversarial agent report 6. **[Manuscript v3](positive-pulse-realization.md) SHA-256:** `939c8f749dc31a66d266e2c33c00bb84009ae1f65a7710eeb26467333257ef71`. **Verdict: retain the scoped classical result; revise the prior-art comparison; hold submission.** Not peer review, a new formal verification, or specialist clearance.

## Abstract

On $(-1,121)\times\mathbb R^3$ with six real classical fields, slope $-10^{-3}$ and $\rho=\mu/10^4$, the four prepared graphs solve the same Einstein-frame equations. They do not demonstrate a localized switch or a working detector. For the specified selector the receiver already has the setting sign by time **11**. The whole-target cost in (12) is real: even the **final trim** alone forces $C>1430$ at one off-slab event, sharpening the stated $615$ test without contradicting it. The analytical example $\mu=5\times10^{-13}$, $h\simeq3.125\times10^{-44}$, $\epsilon=\sqrt h$, $L/\ell_P=3\times10^{17}$ survives that test and the listed 1% simultaneous tests; neither relative edge test is uniformly small. The complete natural continuation loses null convergence. An earlier **unconstrained** four-coordinate construction [8] should be distinguished from the joint result. Separately, the journal's untied loading, $h=10^{-22},\epsilon=10^{-5}$, and small-drift order pass as analytical statements about a family of laws, not v3 or comparator results.

## 1. Scope and priority

Equation numbers refer to v3. Bracketed numbers below refer to this report's sources.

| Symbol | Meaning |
|---|---|
| $t,\mathbf x=(x,y,z),r$ | time, spatial position, distance from spatial origin |
| $A,B,e_1$ | launch center, receiver, positive longitudinal unit vector |
| $S,I,f,m,\mu,b$ | transition, cumulative pulse, wall profile, setting drift, on drift, shift $m I'f$ |
| $s,\sigma,\rho,v,t_+$ | setting sign, polarity, launch radius, launch velocity profile, $120-\mu$ |
| $a,\Omega,F,j,g,G$ | slope magnitude, scale, $\Omega^{-2}$, operational metric, Einstein metric, Einstein tensor operator |
| $N,K,O,\omega,k_+$ | $\partial_t+b\partial_x$, deformation, frame rotation, $\log\Omega$, $N+e_1$ |
| $\Phi,\chi,\psi,q,\widetilde q,u_s$ | identity fields, signed selector and probe, trimmed and pre-trim unsigned selector, unsigned probe in setting $s$ |
| $P_a,H,h,\epsilon,C$ | selector primitive, material block, selector weight, probe loading, common derivative bound |
| $\mathcal P,T_E,\mathcal B_E$ | kinetic pullback, Einstein kinetic stress, $G[g]-T_E/M_*^2$ |
| $L,\ell_P,M_*,\mathscr L$ | chart length unit, Planck length, reduced Planck mass, $L/\ell_P$ |
| $T,\mathbf X,\delta_{\rm obs},d_m$ | sample time, sample location, aperture radius, translated distance $\|\mathbf X-A-me_1\|$ |
| $t_c,t_b,y_b,d_b,c_b$ | origin taper time, final-trim sample time and ordinate, lower and effective upper polar endpoints at that sample |
| $V,Z,Y,M,\lambda,E_\lambda$ | normal derivative and spatial gradient of the pre-trim probe, their pair, coefficient derivative bound, Sobolev weight scale, weighted norm |
| $\lambda_{\rm aff},U_{\rm inv}$ | null affine parameter, reciprocal conformal factor along a base ray |

**R21v3P1 — substantive literature revision, §5.7.** The closest single-geometry comparison I found is not the constrained model alone. Vasilić [8], end of §I and §II (1)–(6), starts with the chosen coordinate Ricci tensor, replaces the coordinates in its components by four scalars, uses the identity graph, derives the matter equations from Bianchi in the nonsingular coordinate sector and gives the action with **no multipliers**. Signature and curvature order agree; setting his inverse gravitational coefficient $1/\kappa=M_*^2$ gives the same kinetic sign and normalization as §5.2. The PDF has an overprinted negation on the determinant condition before (4), unlike the degenerate sector after (6); plain-text extraction can lose it. In any case (6) has identity Jacobian. His later potential and one-field cosmology (7)–(14) are not assumptions here. Cite (1)–(6) directly: neither unconstrained reconstruction nor the four-equation Bianchi step alone distinguishes this work. The positive target **for all material and selector arguments**, two different shifts in one law, matched gradient subtractions, and signed wave comparison do distinguish it from those equations. I found no refutation of that narrower contribution. No priority or stability conclusion.

The existing comparison with Nashed–Nojiri [2] is sound: v1 §II (3) has plus, v2 minus the lower-metric variation. Their v2 (14) has a plus kinetic term. With zero multipliers and potential, twice (16) reads $M_*^2G=g\,\mathrm{tr}_g\mathsf A/2-\mathsf A$ on the identity graph; trace reversal gives $\mathsf A=-M_*^2\operatorname{Ric}$, as in (20). Opposite coefficients, same action sign after substitution. Equation (15) uses inverse diagonal entries, nonzero here since $|b|<1$; (18) suffices without evaluating an off-diagonal quotient in (19). No reliance on (21)–(22) or on an interpretation of their ghost terminology. Alcubierre [4] has the same ADM shift sign and normal but opposite extrinsic curvature, a moving tanh profile and stress rather than $G$ in (19), with the $1/(8\pi)$ factor. The negative operational density below is not a new propulsion result.

## 2. Sender, receiver and support

**R21v3P2 — stronger control diagnostic, §§3, 5.1.** For (7) at $B$, every sampled sphere for $0\le t<121$ stays inside the untapered seed radius since $20+t<141<\sqrt{190^2-1}$. The final trim is one too. With polar axis $y$ the mean gives
$$
\Omega q(t,B)=\tfrac12[P_a(t)-P_a(-t)]=(1-at)S(t-10),\qquad \chi(t,B)=s S(t-10).
$$
This includes launch by continuity. The receiver's **selector field itself**, not just its causal past, distinguishes the preparations for $10<t<11$ and equals the setting sign from 11 through the rest of the slab. The same calculation works at $A$ for at least $0\le t\le89$. This uses the chosen seed, not all `Inputs`. The switch changes data even at $(0,20,0)$, only $20\sqrt2$ pre-pulse travel units from $B$. Low [5] holds the causal evolution system fixed and considers a decision in the past of the data slice with changes confined to its future intersection. Equal initial constraint projections are **not** equality of scalar Cauchy data. Here even the two settings can share initial stress: the signs square away and the law on that slice is gate independent. They are not localized alternative decisions near $A$ at launch. No maximal-development theorem is being applied.

At fixed setting, polarity does change only the probe velocity in the launch ball; it preserves the stress and geometry. It is a signed scalar alternative, not an intervention after a common past. There is no stress-only discrimination or specified polarity reference, probe–reader coupling, error rate, bandwidth, or storage. The clock difference at $B$ is $L\mu$ in $j$, $L\mu(0.88+a\mu/2)$ in $g$. The pulse duration $L$ is at a mark or on a $j$-normal, not at every fixed point ($L\sqrt{1-b^2}\,dt$ there; multiply by $\Omega$ in $g$). Neither conformality nor the probe's wave equation establishes the coupling of laboratory clocks.

**Support audit.** In [3] use all-time $j$, Cauchy time $t$ with past timelike gradient, the covector component containing $dt$, and the five real rows of §5.4. Their principal matrices are symmetric, with minimum eigenvalue $\xi_0+b\xi_1-|\boldsymbol\xi|>0$ on that component. The homogeneous transport equation for the gradient defect has zero data. Theorems 5.3 and 5.6 and Corollaries 5.4–5.5 therefore apply. With equal data the difference rows initially vanish; the sole forcing is minus the scalar residual difference. Vanishing throughout the strictly intervening true past makes every earlier positive slice energy there zero. Approach the tip from its chronological past. This explains a strict witness, stronger than just closed support in [3, (12)]. Integrating the speed bound gives (2), not a converse. The comparisons in §2 need the first wide smooth extension before applying (2); the second cutoff and flat collar restore support **after** taking the limit. Negative query-time dilation is flat and squares the scale. No Fourier projection itself preserves compact support.

The seed plateau follows since $r+t<165$ and $y\pm t$ are beyond the opposite steps. The discrepancy of the two cutoff probes has remaining reach $<21$ from radius 18 by time 121, so the 41/43 and 100/99 buffers cover the disagreement of **germs**, not just values. The smooth trim is one wherever needed ($121^2+400^2<500^2-1$), also through the extra plateau before 122. This does not justify a homogeneous equation after trimming outside the slab.

At a putative receiver mismatch in the pulse, $\|B-\mathbf Y-Je_1\|\le T-w+\|\mathbf X-B\|\le120-w$ for the whole closed aperture. The incoming bound then gives $-1\le x\le5/2$, $20-x-J\ge33/2$, $r^2\le25/4+400-(33/2)^2=134<17^2$: the operators agree locally. This proves the transfer, not a global translation. The signed value is positive iff $|d_m-T|<\rho$. At $B,t_++\delta_{\rm obs}$ the on mismatch is $\delta_{\rm obs}$ and the off mismatch $\mu-\delta_{\rm obs}$. Thus strict on throughout requires and suffices that $\delta_{\rm obs}<\rho$; off silence throughout that $\delta_{\rm obs}\le\mu-\rho$. At contact the value is **zero**. For $\delta_{\rm obs}\le\rho/4$, $2d_\mu\le240$ and the moment on $[\rho/4,\rho/2]$ is $3\rho^2/32$, giving (10a) for every nonnegative unit-mass measure there, including a point mass. Signed weights can cancel; a smooth normalized volume test cannot have radius zero. At the explicit scale the aperture radius is $3.75\ell_P$ operationally; the Einstein local scale is about $0.88$ times that. A mathematical smearing is not a detector.

The point competitor saturates the longitudinal bound; projecting a causal curve uses the transverse reverse triangle inequality, and the squared launch condition needs nonnegative radius. The field onset **infima** from launch are $120-m-\rho$, not the point minima $120-m$. The on field is not radial: the equally distant opposite point at $x=-220$ stays silent at $t_+$. The example rider covers 120 because $V_{\rm r}(120-\mu/2)=120-\mu$ and is in the core during the pulse. Its factor $(240-\mu)/\sqrt{\mu(480-3\mu)}>40000$ follows even from the universal ceiling below. At arrival both mismatches are $\mu/2>\rho$: no direct reading of either word then. Neither a rider bound for every path nor a return protocol follows.

## 3. Realized stress, residual and extension

**R21v3P3 — passes with the stated domains, §§4–5.3, 5.6.** Signature $(-+++)$, $c_{\rm light}=\hbar=1$, $\ell_P^2=G_N$, $M_*^2=1/(8\pi\ell_P^2)$. Four material coordinates plus one selector and one probe; kinetic sign $-M_*^2/2$ multiplying the contracted positive target. No potential, cosmological term, anomaly, finite curvature counterterm, quantum state, renormalization scheme or order reduction. No count of free conformal quantum species is specified. Frame curvature scales as $L^{-2}$; stress as $M_*^2/L^2$, so multiply dimensionless frame $G$ by $1/(8\pi\mathscr L^2)$ in Planck density units. Probe and selector increments at fixed other coordinates have local canonical factors $M_*\sqrt F$ and $M_*\sqrt h$.

The four-dimensional trace reversal of $T_E/M_*^2=\mathcal P-g\operatorname{tr}_g\mathcal P/2$ gives (4). In its divergence, the derivative on the last scalar gradient cancels the two half-trace Hessian terms. Differentiating the target in the trace leaves the minus half force of (15), including $-F'(\Phi^0)(\partial\psi)^2/2$. Vary first. Flat gate or identical curvature and wave-gradient branches give $\partial_cH=0$; (4) kills the two auxiliary equations since $\Omega^2F=1$. Bianchi and invertible $d\Phi$ now suffice for the other four. This proves on-graph dynamics, not nonlinear stability or separately conserved sectors. The homogeneous exterior density $3M_*^2a^2/(L^2\Omega^4)$ times $L^3\Omega^3d^3\mathbf x$ integrates to infinity on every slab slice; not an ADM mass.

| Tensor in its indicated metric | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Each material, selector and probe stress in $g$, and $T_E$, slab or off shell on the natural continuation | yes | yes | yes | yes |
| $G[g]$, both loaded slabs | yes | yes | yes | yes |
| $G[j_0]$, slab and natural continuation | yes | yes | yes | yes |
| $G[j_\mu]$, slab and natural continuation | no | no | no | no |
| $G[g]$, either natural continuation | no | no | no | no |
| $\mathcal B_E$, loaded slabs (zero) | yes | yes | yes | yes |
| $\mathcal B_E$, either prescribed continuation | no | no | no | no |
| Independent operational matter, quantum stress, or residual of an unspecified subtraction | unknown | unknown | unknown | unknown |

Diagonalize the target pointwise. For each kinetic square the observer density $(v_0^2+|\mathbf v|^2)/2$ bounds the flux $|v_0\mathbf v|$; trace-reversed timelike and null contractions are squares. The future flux cone is convex. A single negative null contraction rules out all four tests somewhere by timelike limits and null trace invariance. In §7 I independently reduce curvature in the conformally orthonormal frame. At the transverse midpoint, $G[j](N,N)=-4\mu^2$, $G[j](k_+,k_+)=-16\mu^2-8\mu/35$; $G[g]$ adds $4a^2/0.8995^2$ to the latter before dividing by $0.8995^2$ for Einstein unit time. These are events, not extrema. Subtracting a model from $G$ yields a **residual**, not realized extra matter without equations.

**Cuts and causality.** Full spatial slices, no diamond excision or sphere cover. The time covector is timelike; bounded speed on finite time strips implies spatial limits and Cauchy slices, not geodesic completeness. Every axis subsegment saturates $\Delta x\le\Delta t+m\Delta I$, impossible for a timelike competitor. The shift is locally a translation there when active. The null affine elements $dt$ and $\Omega^2dt$ both end at finite parameters at both slab cuts. The slab is smoothly extendible. The same line is complete and achronal in the natural continuations. For general causal geodesics the bounded connection and coordinate speed bound $|d\log(dt/d\lambda_{\rm aff})/dt|$ on compact time strips (use proper time for timelike). Thus no finite interior endpoint obstructs the geodesic ODE. On the shift-free tails the scale $A_{\rm tail}=1$ or $\Omega$ is bounded below, so $A_{\rm tail}^2/\sqrt{|\mathbf P_{\rm tail}|^2+\kappa_{\rm tail}A_{\rm tail}^2}$ is bounded below for each conserved momentum, $\kappa_{\rm tail}=0,1$ for null (nonzero momentum), unit timelike. Both ends are causally complete. Only then does [6] give same-dimensional $C^0$ inextendibility. No claim about spacelike completeness or a maximal coupled development.

At $123.25$, $4(\Omega'/\Omega)^2-2\Omega''/\Omega\simeq-2.483516$ (strict sign already from $\Omega>0.87, |\Omega'|<0.25, \Omega''>1$). Subtracting the kinetic null stress only worsens it. Beyond 124 even the flat tail outside the trim disagrees with the nonzero material block. On the whole axis $G[j]=0$ locally, while using $\Omega^{-2}k_+$ and integrating by parts leaves $-2\int_{\mathbb R}(\Omega')^2/\Omega^4\,dt<0$; $[-2\Omega'/\Omega^3]$ vanishes at both ends. Not a negative average on a complete **loaded** line.

Holding the full flat future cones, null convergence gives $2U_{\rm inv}''/U_{\rm inv}\ge0$ on the base ray, so its tangent at 121 bounds remaining affine length by $0.879^3/a=679.151439$ **in that chart**. Separately the launch sphere of radius 2000 has Einstein expansions $-0.001,-0.003$ in chart units, hence mean-curvature pairings $0.0005,0.0015$ in [7]. The curvature operator and Ricci contraction there both reverse sign, leaving the Ricci convention unchanged. With a compact achronal spacelike codimension-two sphere, noncompact Cauchy surface, time orientation, $C^2$ metric and pointwise null convergence, [7] implies future null incompleteness, not necessarily of this ray. Keeping the launch slice Cauchy suffices for the global hypotheses. The natural continuation fails the sign, $j$ lacks the trapping, and neither argument excludes all extensions.

## 4. Loading and scale audit

**R21v3P4 — R21v2E1 passes; stronger off-slab test.** The speed ceiling uses $\max S'=2$ (the hyperbolic cosine bound reduces to $(1-z^2)^2+4z^2=(1+z^2)^2$). At quarter pulse on the axial midpoint wall I get
$$
\operatorname{Ric}(g)_{xx}=b_{tx}+b_x^2+a^2/\Omega^2-3ab_x/\Omega,
$$
since $b_{xx}=0$ and the transverse gradient vanishes. The exponential bracket in §5.4 gives a linear coefficient above $14.19$ even using $0.899$ and subtracting $0.012$. Thus $B_{\rm w}>13.9-16\mu$. Bootstrapping from $\mu<1/2$ with positive spatial pullback gives $B_{\rm w}>13.89$. The universal and entry-budget ceilings are respectively $10^{-6}/13.89<7.2\times10^{-8}$ and $10^{-6}/(32\cdot13.89)<2.25\times10^{-9}$. The transverse coefficient $7.45960439$ and second transverse recipe ceiling $4.16219430\times10^{-9}$ agree; the mixed difference must subtract the unshifted tensor evaluated on the **moving** normal. These are necessary tests, not optimized extrema. Launch positivity gives $\epsilon/e<\sqrt3a$, and the specified seed at $y=10.5$ forces $C\ge1.9785$. With (10) and $120-\mu>119$ these imply the first two point ceilings $1.9\times10^{-28}$ and $3.14\times10^{-33}$.

At $t_c=\sqrt{190^2-1/2}$ the radial factor is common to the origin's sphere and $\Omega$ and trim are one. Thus $q(t,0)=(1-at)S(190^2-t^2)$ locally, with derivative magnitude $a/2+4t_c(1-at_c)>615$. The band in (11) does not turn off the gradient subtractions. This indeed forces $\epsilon<2.875\times10^{-7}$ and the $1.13\times10^{-35}$ ceiling for (12) with this extension, **not** for all slab data.

A different cost occurs where the final trim itself varies. At $(0,y_b,0)$ in space choose
$$
t_b=(30+\sqrt{499099})/2,\quad y_b=t_b-30,\quad t_b^2+y_b^2=500^2-1/2.
$$
Near this event put $d=y-t$ and $c_{\rm cap}=(190^2+y^2-t^2-1/2)/(2y)$; at the event $d_b=-30$, $21<c_b=c_{\rm cap}<23$. The polar substitution $z_{\rm pol}=y+t\cos\vartheta$ gives
$$
\widetilde q(t,0,y,0)=\frac12\int_{d}^{y+t}P_a'(z_{\rm pol}) S(190^2+y^2-t^2-2y z_{\rm pol})\,dz_{\rm pol}.
$$
Here $\Omega=1$. The transition is centered at $c_{\rm cap}$, half-width $1/(4y)$, strictly inside the integration interval and entirely above 11, where $P_a'=-a$. By $S(u)+S(1-u)=1$ its integral against this constant equals that of a sharp cutoff at its center. Hence locally $\widetilde q=[P_a(c_{\rm cap})-P_a(d)]/2=1-a(c_{\rm cap}-d)/2$. Differentiate at **fixed** $y$, not along $y=t-30$: $\widetilde q_t=a(t/y-1)/2$. The trim has value $1/2$ and time derivative $-4t_b$. Thus
$$
|q_t|=4t_b\widetilde q-a(t_b/y_b-1)/4>1430
$$
using $368<t_b<369$, $338<y_b<339$, $\widetilde q>0.9735$. Even the weighted derivative obeys this lower bound. For exactly this trim and (12), $\epsilon<1.237\times10^{-7}$ and (10) gives **$|\psi(t_+,B)|<4.86\times10^{-36}$** using $e>2.71$. This is an optional sharpening, not an error in the v3 inequality. Even without tying the probe, positivity of $H_{00}$ there requires $h<3a^2/1430^2$ for this selector extension. Neither result fixes an intrinsic slab cost or a global maximum.

**Sufficiency is a separate direction.** The reflected log-odds estimates yield $|S''|\le1280/e^2<200$ and $|S'''|\le17\cdot6^6/e^4<20000$. The radial Hessian adds at most $2/17$ to the second derivative cost. For $|m|\le1$, $400+2\cdot402=1204$ bounds the transported shift-gradient coefficient per $|m|$. The normal, mixed and spatial Ricci counts $1348,1608,1316$ leave room for $12|\omega'|$; changing both frame slots and correcting for the background basis gives $9\cdot1700\cdot1.002^2+6a^2<16000$. Hence the stated $\mu=5\times10^{-13}$ costs at most $8\times10^{-9}$ scaled per entry. No drift is extracted from the comparator.

For the two homogeneous all-time linear probes before trimming, compact strip support justifies integration by parts. The unscaled ten-index energy is bounded by $230e^{33M}/\sqrt\rho<3.3\times10^{10}$ (derivation with weights below). Fourier inversion costs at most $1/(2\sqrt\pi)$; allowing $2\times10^{11}$ per derivative and integrating to time magnitude 500 permits $10^{14}$ for the field. A trim derivative costs at most 2000, so $C=10^{18}$ covers the probes. The selector seed and its spatial derivatives cost at most 3 and 2580. On the trim support $\Omega\ge0.876$, $\Omega\le1.5$, $|\Omega'|\le0.249$; the quotient and trim estimate in §5 below covers both selector costs by $10^7$. Thus $C$ is sufficient **and** consistent with both off-slab lower tests. The three scaled changes together cost at most $3a^2/32<a^2/8$ per entry; the quadratic loss is at most four times $a^2/8$. Equation (13) follows. The full matrix minimum in these coordinates is $h$ on the slab, below $a^2/(2\cdot1.001^2)$; target infimum zero from $F\to0$ to the past, never a finite zero. Canonical selector differentiation costs $1/(M_*\sqrt h)$; a large $L$ does not bound target interactions or alter Newton's constant.

The tied point interval $6.06\times10^{-59}$ to $3.39\times10^{-58}$ and signed aperture lower bound $4.54\times10^{-59}$ survive. At fixed drift one can still inflate $C$, losing any uniform positive signal floor. With $\mathscr L=3\times10^{17}$, $\rho\mathscr L=15$, point gap $150000$ Planck times. Section 7 evaluates the off normal supremum, operational midpoint null magnitude (dominating the normal), absolute launch velocity and its second spatial derivative, and their relative ratio. The latter is $2/225$; all pass 1% simultaneously. The required $\mathscr L\ge\sqrt{200}/\rho$ exceeds $1.96\times10^{12}$ universally, $6.28\times10^{13}$ for this entry budget. The off supremum uses an open endpoint; the two operational values are only samples. At the packet edge $v''/v$ grows as $(\partial_{d_A}u)^2/u^4$ for $u=1-d_A^2/\rho^2\downarrow0$. At the on wall, the log derivative of $|G[j](N,N)|$ in $18-y$ grows as $2/(18-y)^2$, its derivative only of order $(18-y)^{-3}$, giving the second-derivative ratio asymptotic $4/(18-y)^4$. Excluding zeros does not help. No uniform relative control or quantum effective regime follows.

## 5. Separate journal assessment — not part of v3

**R21v3P5 — P12t.14, .15 and .15a pass with their fixed-extension and varying-law qualifications.** Only [14], lines 41–80, is assessed here. SHA-256 `990de9729da6b4c1ff89602b630c606581dea43841864865844fcb6ca521eeb0` of those UTF-8 lines joined by LF with a terminal LF; no binding to the rest of the growing journal.

**.14.** Take $0<\mu\le1.9\times10^{-12}$, $\lambda=\rho/4$, $Y=(V,Z)$ before trim. Third radial composition derivatives cost at most $20000+6\cdot200/17+12/17^2$; times $2\mu$ this is below $M=10^{-6}$, as are first and second costs. In the differentiated system the free gradient/divergence terms cancel. Advection contributes at most $M/2$ in the norm estimate. When $j_{\rm hit}\ge1$ derivatives hit the transport coefficient, the spare weight is $\lambda^{j_{\rm hit}-1}\le1$; for the order-zero block it is $\lambda^{j_{\rm hit}}\le1$. The latter block and its coefficient derivatives have operator norm at most $\sqrt3 M$ because the scalar and vector outputs are orthogonal. Total Leibniz weights at most 3 and 4 and Cauchy–Schwarz over ten indices give $1/2+\sqrt{10}(3+4\sqrt3)<33$. Growth only over one time unit. The same estimate works at weight one for v3.

Only $V$ is nonzero initially. Scaled point costs through order two are at most $1/e$, $2(2/e)^2<1.1$, $4(4/e)^4+2(2/e)^2<20$ from the bump Hessian and $|1-2u|\le1$. Multiplicities $1,3,6$ on volume $4\pi\rho^3/3$ give $E_\lambda<6.4\rho^{3/2}$. Unscaled, the looser $32/\rho^2$ over ten terms gives the $230/\sqrt\rho$ used above. For unitary Fourier inversion the inverse squared-weight majorant for $Y$ integrates to $2\pi^2/\lambda^3$. For displacement use just $Z$ through order one: radial volume cancels the apparent zero-frequency pole, giving $4\pi\int_0^\infty(1+\lambda^2 k^2)^{-1}dk=2\pi^2/\lambda$. Compact support excludes a spatial constant. The resulting bounds are $14.45$ and $3.62\rho$ respectively. Passing to coordinate time adds at most $2\mu\cdot15$; trimming adds at most $8000\rho$. Thus 17 works uniformly for every first partial, **not** higher orders.

**.15.** Even allowing 2600 in the seed gradient, the weighted trimmed selector cost is bounded by
$$
1.5\left[\frac{3+500\sqrt3\,2600}{0.876}+\frac{1500}{0.876}\left(\frac{0.249}{0.876}+2000\right)\right]<10^7.
$$
For $h=10^{-22},\epsilon=10^{-5}$, the scaled curvature, selector and convex probe costs are at most $(3.04,1,2.89)\times10^{-8}$ each below $3.125\times10^{-8}$. The squares cancel separately on the graphs; neither the law nor the frozen conclusion requires tying. Same energy table and target-infimum argument, slab floor now $10^{-22}$, not $\epsilon^2$. At $5\times10^{-13}$ the point interval $3.43\times10^{-42}$ to $1.92\times10^{-41}$ passes. At identical unsigned data the improvement factor exceeds 34 against (12) with the 615 test, even **80** for the specified final trim by §4. This changes the action, not an accessible dial in the same experiment.

**.15a.** For each small drift the positive fixed $10^{-5}$ loading gives a lower constant times $\mu^2$ by (10) or (10a). For every admissible tuple the launch bound gives the upper $\sqrt3a\rho^2/(4d_\mu)$; on the $\rho/4$ aperture $d_\mu\ge120-\mu-\rho/4>119$ here. This proves the stated order of the **supremum** for the point and nonnegative normalized readings, not an attained constant, an infimum over loadings, or a fixed-area detector law. Both the aperture and pulse family change with drift. At fixed $L$ the relative center test diverges as $\mu^{-2}$; at fixed central resolution one needs $L$ at least of order $1/\mu$. The untied example passes all listed tests at the same numerical scale (§7); no finite rescaling cures either edge.

## 6. Evidence and request dispositions

**R21v3P6 — static match, release hold.** I compared public HTTP bytes without credentials to the local exports. [Proof backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) has both exact Challenge/Main pairs. Its [direct child](https://github.com/benbromhead/alcubierre_metric/commit/a1d557c745da75adde325e13337354989fd598c7) adds v1 and both adverse reports together. The [later snapshot](https://github.com/benbromhead/alcubierre_metric/tree/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research) still has those bytes; its [direct child](https://github.com/benbromhead/alcubierre_metric/commit/765f487609875dcc4dee51ec59e087584bc4f439) changes v1 to v2 and adds reports 3–4 together. I checked public parent metadata, ancestry, manuscript path history and the following hashes; the latest public manuscript revision returned was v2, **not verified public v3**.

| Revision | Manuscript SHA-256 | Correctness then physics report SHA-256 |
|---|---|---|
| v1, revise and hold [11] | `3edc85796c347a6e3c17412667193720b86e650f07895fade71eb963547475dc` | `a20f52a8b7ca03b53771706d54b82ce0ab43ec35cd1434d4ba81993fc128c9a6` · `f53eff67ff6e94e6a1ab8d662388c8c34a7b5980524f1602e6f698b589fa8e14` |
| v2, scoped passes with hold [12] | `f6cfc38a83a7075674c3ece7cc96abb81bb031197c577fab7b2dbfa3c6041a5b` | `904e9723e1da9416ddbd6f6d7aae6407ccb495c2eb6e4ec0d2bfe2bfe1612bf8` · `4bc41c86a84a08b39ec0d105f6db2f7ce4021e88a28f3ee2d80a71ce2b0ced49` |

| Root · reported attempts → plain receipt | Challenge then Main SHA-256 |
|---|---|
| [9] `Mission.one` · 195 error, 196 proved → 162 | `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0` · `c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c` |
| [10] `Mission.positive_realized` · 208 proved → 177 | `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679` · `95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66` |

At the [v2 proof snapshot](https://github.com/benbromhead/alcubierre_metric/tree/765f487609875dcc4dee51ec59e087584bc4f439/research/proofs), all seven inputs per project, checksum lists and receipts matched locally by SHA-256. Each input matched both maps. Both receipts say accepted, plain, exit 0, `nanoda` and `lean-default`, sidecar match, run-file config. Comparators target only the indicated root, `Challenge` versus `Main`, permitting `Classical.choice`, `Quot.sound`, `propext`; a specification `sorry` is not a proof. Lean `v4.35.0`; both package arrays identical. Mathlib `inputRev` is `v4.35.0`; Lake requests, resolution and recorded export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. Resolved transitives (prefixes, full pins [9,10]): plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`.

The four `Pulse` through `Loaded` blocks match after comment and whitespace removal (`f207237ce24be186ffceba549797cc84c4b7a48a2063b92732c64c241364c077`); each statement header agrees with its Main. [9] Challenge 266–310, Main 1842–1960 give independent comparison but conditional mission, not joint existence. [10] Challenge 8–48: projected arcs on all subintervals, core equality, drift derivative for `arrivals`, sample time canceled only for positive radii and times. Lines 65–135: inverse, Ricci ordering, density factors, band placement and convex combination of **squares** match. Lines 140–185, 198–240: smooth equal-data pairs for nonnegative drift, real-drift compact smooth velocity with zero displacement and only slab PDE, then one tuple before both Booleans, positive material block everywhere, selector force at fixed material arguments, plateau beyond the cut, mark and clock conditions, lower point estimate and from-launch silence. No upper estimate, aperture, material variation, numerical choice or extension theorem. Main 2721–23, 2912, 3124–42, 3183–3201, 6126–54, 6443–44, 6520ff., 7097–7150 and 7170–7238 distinguish the seed, first extension, wave, trim, adaptive choice, and final specialization of the conditional result. `compact_inputs` preserves slab values, not a specified all-time selector in the conclusion. This is a static definition and bridge audit, not line-by-line elaboration.

[13] is the request baseline. Log SHA-256 prefixes: 002 `4003a69e8c58`, 003 `f7b883ed0645`, 080002Z `5aabd6f3c3e7`. Attempts are historical reports, not public failed runs. The failed submissions, original build environment, checker logs and actual historical dependency trees are **internal-only or unavailable, not replayable from the exports** [15]. Require a separately authorized independent clean replay of both roots with all checkout IDs, checker versions, logs, comparator outputs and manifest-warning reconciliation; export HEAD does not attest the historical cache. No proof job, board check or execution of evidence code. Require a matching independent correctness role and calculation on these exact bytes, a new pair for changed bytes, and **human QFT-on-curved-spacetime specialist review before submission**. No automated report grants that clearance.

| Request | Disposition for v3 only |
|---|---|
| R21M1, v2M1 | Pass §§1–3: launch radiality, contact and time range, signed projected radius convention, strict forcing and collar (§2 here). |
| R21M2, v2M2, R21P1, v2P2, v2E1 | Pass abstract, §§4–5.5: necessary vs sufficient, peak, linear null cost, both edge failures, explicit common budget vs off-slab selector and aperture; stronger sample in §4 here. |
| R21M3 | Pass §§1–3, 6: nonnegative launch radius, wide cutoff before comparison, (8) pre-trim, only lower (10) exported; general path bound intermediate. |
| R21M4, R21P5, v2E2 | Pass §§1–3, 5: $w$ vs field, $J$ vs accumulated drift, flat metric vs tolerance, index ranges, box vs background, transverse derivatives, radial profile vs frame matrix, clock frames and extension signs. Grade $l$ and integration variable $\varpi$ now distinct in (8)–(9). |
| R21M5, R21P4 | Requested comparisons pass §5.7: v1/v2 action convention, constraint data, Bär energy vs support and Alcubierre normalization. **Additional omission R21v3P1 open.** |
| R21P2, v2M3, v2P3 | Pass §§5.3, 5.6: cuts, line, whole metrics, two conditional obstructions and continuation sign separately. |
| R21P3, v2P1 | Pass §§5.1–5.3: force, invertible material graph, stress vs residual, switch vs bit and infinite exterior. |
| v2M4, v2P4 | Pass §§3, 5.1, 5.4: closed thresholds, unit mass, loading extension and silent rider. No physical detector. |
| R21M6, R21P6, v2M5, v2P5 | Partial §6: old unsupported register attribution removed; static history through v2 and reduction checked, replay and release history open. |
| R21P7, R8, S12a,c | Hold: this role and item dispositions only; no substitution for paired review or human specialist. |

**Shared requests.** R1/S12b/S10.4 partial as above; S05a's analogous pulse reduction below, not the stationary one. R2/S10b/.6 pass normalization and scales; R3/S10.1 selected tests pass, stronger ones fail; R4/R6/S10d/.7 pass domain and extension distinctions, no hemisphere or proper-map premise. R5 passes the explicit split. R7/S10a/.2 decline cosmology merger: one finite-slab construction, not an anomaly classification. R9/S10c/.3/.10 pass separate title and non-device, non-pipeline framing. S08e/S10e/.8 pass notation and numbering. S10.5 hold as S12. S10.9 primary comparisons checked here with P1 revision requested. S01–04, S05b–d, S08a–d, S11a–b's anomaly-cosmology, Jordan and order-reduction comparisons, R10–20 and R22 belong to other texts or laws; those sources and sibling dispositions are not checked or cleared here.

## 7. Independent runnable calculation

Executed in isolated JavaScript, Bun 1.4.5, no imports. Save the block as `audit.js`; command `bun audit.js`. In the frame $\Omega^{-1}(N,e_1,e_2,e_3)$ the only independent brackets, multiplied by $\Omega$, have spatial entries $-b_i\delta_{k1}-\omega'\delta_{ki}$. `comm` also supplies their frame derivatives with the full bracket differentiated and multiplied by $\Omega^2$. `G` in code is the scaled Koszul connection, not the Einstein tensor. Contract the noncoordinate curvature including the bracket term, compare all 16 Ricci entries with (16)–(18) in the $j$ frame, and test the operational contractions at zero scale derivatives. Inputs are $\omega',\omega'',b_i,Nb_i,b_{ij}$ (spatial indices). Linear second jets and homogeneous quadratic first jets are disjoint; twice each basis vector and each distinct pair sum recover every coefficient by polarization. Small dyadics are exact. The following decimal rows are floating-point diagnostics, not interval proofs. The midpoint quadrature rescales the integral to $[0,1]$ rather than trying to resolve a $5\times10^{-17}$ increment next to 120. It is not used to prove the bounds. Neither calculation is a Lean certificate.

```js
{
const ids=[0,1,2,3], sp=ids.slice(1), sig=[-1,1,1,1];
const sum=(xs,f)=>xs.reduce((z,x)=>z+f(x),0), eq=(i,j)=>+(i===j);
function compare(q){
  const [w,p,x,y,z,X,Y,Z,xx,xy,xz,yy,yz,zz]=q;
  const B=[0,x,y,z], D=[[0,X,Y,Z],[0,xx,xy,xz],[0,xy,yy,yz],[0,xz,yz,zz]];
  function comm(i,j,k,d){ // scaled bracket or scaled frame derivative of bracket
    if(i)return j?0:-comm(0,i,k,d);
    if(!j)return 0;
    const c=-B[j]*eq(k,1)-w*eq(k,j);
    return d===undefined?c:-D[d][j]*eq(k,1)-eq(d,0)*(p*eq(k,j)+w*c);
  }
  const G=(i,j,k,d)=>(comm(i,j,k,d)-sig[i]*sig[k]*comm(j,k,i,d)+sig[j]*sig[k]*comm(k,i,j,d))/2;
  const ric=(j,k)=>sum(ids,i=>G(j,k,i,i)-G(i,k,i,j)+sum(ids,l=>
    G(j,k,l)*G(i,l,i)-G(i,k,l)*G(j,l,i)-comm(i,j,l)*G(l,k,i)));
  const K=(i,j,b=B)=>(b[i]*eq(j,1)+b[j]*eq(i,1))/2, O=(i,j)=>K(i,j)-B[i]*eq(j,1);
  function model(i,j){
    if(i>j)return model(j,i);
    if(!j)return -X-x*x-(y*y+z*z)/2-3*p-x*w;
    if(!i)return [0,(yy+zz)/2,-xy/2,-xz/2][j];
    return K(i,j,D[0])+(x+2*w)*K(i,j)+eq(i,j)*(p+x*w+2*w*w)+sum(sp,l=>K(i,l)*O(l,j)-O(i,l)*K(l,j));
  }
  for(const i of ids)for(const j of ids)if(ric(i,j)!==model(i,j))throw Error('Ricci');
  if(!w&&!p){
    if((ric(0,0)+sum(sp,i=>ric(i,i)))/2!==-(y*y+z*z)/4)throw Error('density');
    for(const s of [-1,1])if(ric(0,0)+ric(1,1)+2*s*ric(0,1)!==-(y*y+z*z)+s*(yy+zz))throw Error('null');
  }
}
let tests=0;
for(let i=0;i<14;i++)for(let j=0;j<=i;j++){
  const q=Array(14).fill(0);q[i]++;q[j]++;compare(q);tests++;
}
console.log('jet inputs',tests,'OK');
const {sqrt,exp,PI,E}=Math, out=(...x)=>console.log(x.map(v=>v.toExponential(8)).join(' '));
const a=.001,mu=5e-13,r=mu/1e4,L=3e17,t=Math.sqrt(190**2-.5),T=(30+sqrt(499099))/2,Y=T-30;
const c=(190**2+Y*Y-T*T-.5)/(2*Y),Q=1-a*(c+30)/2;
const tied=C=>a/sqrt(32*(1+C*C));
out(a/2+4*t*(1-a*t),T,Y,c,Q,4*T*Q-a*(T/Y-1)/4);
out(tied(615),tied(1430),tied(1430)*(2.25e-13)**2/(476*2.71),1e-5/tied(1430));
const F=exp(33e-6)*sqrt(4*PI/3*(exp(-2)+3*(1.1/4)**2+6*(20/16)**2));
out(4*(4/E)**4+2*(2/E)**2,F,6.4*4/sqrt(PI),6.4/sqrt(PI),1.5*((3+500*sqrt(3)*2600)/.876+1500/.876*(.249/.876+2000)));
let D=0;const n=8192;
for(let i=0;i<n;i++){const u=(i+.5)/n;D+=u*exp(-1/(1-u*u))/n;}
for(const e of [tied(1e18),1e-5]){
  out(e,e*e,e*exp(-4/3)*r*r/1920,e*r*r*D/(2*(120-mu)),e*r*r/(4*E*(120-mu)),e*exp(-4/3)*r*r/2560);
  out(3*a*a/(.879**4*L*L),(16*mu*mu+8*mu/35)/(L*L),e/(E*L),2*e/(E*L*(r*L)**2),2/(r*L)**2);
}
const U=1/(1+exp(8/3)),v=160*U*(1-U)/9,d=U*(1-U)*((1-2*U)*(160/9)**2-3328/27);
const o=.89975,l=123.25,scale=1-a*l*(1-U);
out(o*o*d-2*a*o*v,1e-6/(32*.8995**2*(d+v/17.25)+62*(1-U)*1e-6),2*o*o*d-6*a*o*v,4*(a*(U-1+l*v)/scale)**2-2*a*(2*v+l*d)/scale);
}
```

Observed output:

```text
jet inputs 105 OK
6.15597237e+2 3.68234695e+2 3.38234695e+2 2.20341356e+1 9.73982932e-1 1.43461721e+3
2.87441401e-7 1.23620036e-7 4.85151814e-36 8.08930355e+1
1.98378965e+1 6.38669109e+0 1.44432533e+1 3.61081333e+0 8.99331407e+6
1.76776695e-22 3.12500000e-44 6.06742591e-59 1.36721589e-58 3.38710999e-58 4.55056943e-59
5.58371502e-41 1.26984127e-48 2.16775040e-40 1.92688924e-42 8.88888889e-3
1.00000000e-5 1.00000000e-10 3.43225440e-42 7.73414100e-42 1.91603876e-41 2.57419080e-42
5.58371502e-41 1.26984127e-48 1.22626480e-23 1.09001316e-25 8.88888889e-3
7.45960439e+0 4.16219430e-9 1.49172654e+1 -2.48351587e+0
```

Rows after the jet check: origin cost and final-trim sample; two tied ceilings, tightened point bound and untied gain; Hessian, energy, derivative, displacement and selector constants; then for each loading $\epsilon,\epsilon^2$ (**not** necessarily $h$), point lower, quadrature, upper and aperture lower, followed by the five simultaneous magnitudes of §4. Last row: transverse coefficient, transverse recipe ceiling, axial linear coefficient and continued null contraction.

## 8. Numbered sources

1. [Mathlib at the resolved revision, SmoothTransition lines 34–41 and 138–148](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L148): zero branch, glue smoothness and quotient match (3), including reflection used in §4.
2. Nashed–Nojiri [v1 §II (3)](https://arxiv.org/html/2402.12860v1#S2.E3), [v2 §II (3)](https://arxiv.org/html/2402.12860v2#S2.E3), [v2 §III (14)–(22)](https://arxiv.org/html/2402.12860v2#S3); signs compared in §1.
3. Bär [v2 §1.1 p. 2](https://arxiv.org/pdf/1310.0738v2#page=2), [Def. 5.1, Example 5.2, Thm. 5.3, Cor. 5.4 (12), Cor. 5.5, Thm. 5.6, pp. 19–23](https://arxiv.org/pdf/1310.0738v2#page=19); hypotheses in §2.
4. [Alcubierre, pp. 4–5, 8, (2)–(10), (18)–(19)](https://arxiv.org/pdf/gr-qc/0009013#page=4); frame comparison in §1.
5. [Low v1 §§2, 4, pp. 2–5, (2.2)–(2.3), Thm. 2.4, Cor. 2.5 and following paragraph, Cor. 4.1](https://arxiv.org/pdf/gr-qc/9812067v1#page=2); comparison in §2, not a theorem about these four graphs.
6. [Galloway–Ling–Sbierski v4 §1, definition and Theorem 1](https://arxiv.org/html/1704.00353v4#S1); smooth time-oriented globally hyperbolic, timelike complete natural metrics only.
7. [Kunzinger–Steinbauer–Vickers v2 §1 Theorem 1.1, Remark 1.2(a,b) and following conventions](https://arxiv.org/html/1502.00287v2#S1.Thmdefinition1); application in §3.
8. [M. Vasilić, *Geometric sigma model of the Universe*, v6, pp. 3–5, end §I and §II (1)–(6)](https://arxiv.org/pdf/1507.03093v6#page=3), [pp. 5–6 (7)–(14)](https://arxiv.org/pdf/1507.03093v6#page=5); direct unconstrained precedent. Compare also [higher-dimensional v1 §2, pp. 4–5 (1)–(5)](https://arxiv.org/pdf/gr-qc/9807027#page=4): compact internal coordinates and product vacuum, not the four-dimensional joint pulse.
9. [162 Challenge](../proofs/intrinsic-causal-mission/Challenge.lean#L266-L310), [Main](../proofs/intrinsic-causal-mission/src/Main.lean#L1842-L1960), [receipt](../proofs/intrinsic-causal-mission/receipts.json), [manifest](../proofs/intrinsic-causal-mission/lake-manifest.json), [Lake](../proofs/intrinsic-causal-mission/lakefile.toml), [toolchain](../proofs/intrinsic-causal-mission/lean-toolchain), [config](../proofs/intrinsic-causal-mission/comparator.json).
10. [177 Challenge](../proofs/positive-pulse-realization/Challenge.lean#L8-L240), [Main](../proofs/positive-pulse-realization/src/Main.lean#L7097-L7238), [receipt](../proofs/positive-pulse-realization/receipts.json), [manifest](../proofs/positive-pulse-realization/lake-manifest.json), [Lake](../proofs/positive-pulse-realization/lakefile.toml), [toolchain](../proofs/positive-pulse-realization/lean-toolchain), [config](../proofs/positive-pulse-realization/comparator.json).
11. v1 [correctness M1–6](positive-pulse-realization.review.md) and [physics P1–7](positive-pulse-realization.review2.md).
12. v2 [correctness §§1, 3, 5–7](positive-pulse-realization.review3.md) and [physics §§1–6](positive-pulse-realization.review4.md).
13. [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md), [numbered crosswalk](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#re-screen-and-request-register), [original R21](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L117-L128), [P12t.4–5](../../logs/027-finite-shifts-and-transported-clocks.md#L25), [P12t.6–13 and R21 v2, especially E1–2](../../logs/20261228T080002Z.md#L151-L206).
14. [Separate loading budgets, P12t.14, .15, .15a only](../../logs/20261228T230002Z.md#separate-loading-budgets).
15. [Archive limits](../proofs.md#what-the-archive-establishes), SHA-256 `75d5b37ce8ae017bdc341d4c5e8752beaecf1e82f9f700b032d427611f9038eb`. Static provenance is not an independent replay.
