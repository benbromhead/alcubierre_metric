# R21 · Positive pulse — independent physical-relevance review
<!-- review: physics f6cfc38a83a7075674c3ece7cc96abb81bb031197c577fab7b2dbfa3c6041a5b -->

**Role:** fresh physics agent, not a human referee. **Reviewed [revision](positive-pulse-realization.md):** SHA-256 `f6cfc38a83a7075674c3ece7cc96abb81bb031197c577fab7b2dbfa3c6041a5b`. **Verdict: pass the stated classical, finite-slab interpretation; hold external submission.** No defect found that overturns the new bounds. No public-replay or specialist clearance.

## Abstract

With six classical scalars, $-1<t<121$, $a=10^{-3}$ and $\rho=10^{-4}\mu$, the common law realizes a signed field comparison, not a local switch, detector or passenger signal. I recover the necessary drift ceilings $7.2\times10^{-8}$ (joint data) and $2.25\times10^{-9}$ (recipe), the corresponding point ceilings $1.9\times10^{-28}$ and $3.14\times10^{-33}$, and the sufficient curvature choice $5\times10^{-13}$. The last choice needs at least $2.8284\times10^{17}$ Planck times at a mark for the 1% central resolution test. No finite rescaling passes the analogous uniform relative test. The slab is extendible; its specified causally complete continuation cannot retain this source. Separate analytical checks below of P12t.8 and P12t.11 are **not manuscript claims or comparator outputs**.

## 1. Dictionary and source audit

Equation and section numbers refer to the reviewed revision; reference numbers follow its bibliography.

| Symbol | Meaning |
|---|---|
| $j,g,\Omega,F,G$ | operational metric, Einstein metric, conformal scale, $\Omega^{-2}$, Einstein tensor operator |
| $m,\mu,I,f,b,N$ | selected drift, on drift, accumulated profile, radial taper, $mI'f$, $\partial_t+b\partial_x$ |
| $A,B,t_+,\rho$ | sender, receiver, $120-\mu$, launch radius |
| $s,\sigma,\Phi,\chi,\psi$ | setting sign, probe sign, identity material chart, selector, probe |
| $H,h,\epsilon,C,\mathcal P$ | material block, selector weight, probe magnitude coefficient, gradient budget, kinetic pullback |
| $a,L,\ell_P,M_*,\mathscr L,\zeta$ | positive slope magnitude, chart length, Planck length, reduced Planck mass, $L/\ell_P$, tolerance |
| $\delta,\mathbf X,T$ | receiver neighborhood radius (§4 here only), spatial sample position, sample time |

**R21v2P1 — source passes, application limited.** In $(-+++)$ and $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$ and $M_*^2=1/(8\pi\ell_P^2)$. Four real material coordinates, one selector and one probe give a nonlinear sigma model with kinetic coefficient $-M_*^2\operatorname{diag}(H,h,F)/2$ in the action. No potential, cosmological term, anomaly, finite curvature counterterm, specified quantum field content, state, subtraction prescription or order reduction. Counting six free conformal species would be wrong. A unit frame brings curvature $L^{-2}$ and stress $M_*^2/L^2$; multiply dimensionless frame $G$ by $1/(8\pi\mathscr L^2)$ for Planck densities. The probe's local normalization is $M_*\sqrt F$, not a sensitivity measurement.

I obtain $T_E/M_*^2=\mathcal P-g\operatorname{tr}_g\mathcal P/2$ and hence $\operatorname{Ric}(g)=\mathcal P$ in four dimensions. Differentiate the stress **before** identifying coordinates with fields: each scalar Hessian acting on the last gradient cancels the corresponding half-trace pair. The derivative of the target matrix in the trace contributes $-\partial^{\rm tar}_{\mathsf a}\mathcal H_{\mathsf b\mathsf c}\,\partial\mathcal Z^{\mathsf b}\cdot\partial\mathcal Z^{\mathsf c}/2$ to the coefficient of $d\mathcal Z^{\mathsf a}$, including the $-F'(\partial\psi)^2/2$ term for $\Phi^0$. This gives (15). On the plateau the gate is flat at each selected value; off its influence the two curvature arrays and probe squares coincide locally. Thus (4) eliminates the selector force and both auxiliary equations, using $\Omega^2 F=1$ for the probe. Contracted Bianchi then gives four remaining equations because $d\Phi$ is invertible. This is an **on-shell** classical realization in $g$, not a stability, well-posedness or matter-coupling theorem in $j$. It addresses P12t.1 without adding clauses to [6].

| Tensor and domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Material, selector and probe stresses individually in $g$, and $T_E$ (also evaluated off shell) | yes | yes | yes | yes |
| $G[g]$, either loaded slab | yes | yes | yes | yes |
| $G[j_0]$, slab and full continuation | yes | yes | yes | yes |
| $G[j_\mu]$, slab and full continuation | no | no | no | no |
| $G[g]$, either specified full continuation | no | no | no | no |
| $G[g]-T_E/M_*^2$ on slab (zero residual) | yes | yes | yes | yes |
| Same residual with continued prescribed fields and metrics | no | no | no | no |
| Separate operational matter, quantum tensor or unspecified quantum residual | unknown | unknown | unknown | unknown |

A positive kinetic square has density $(v_0^2+|\mathbf v|^2)/2\ge |v_0\mathbf v|$ in every observer frame and trace-reversed timelike contraction a square. Diagonalize the target pointwise; sums preserve the future flux cone. Separate conservation does not follow. “No” means somewhere: one negative null contraction rules out the other three by timelike limits, also after subtracting any nonnegative kinetic null stress. A subtraction from $G$ is a **residual**, not additional realized matter. The affine exterior of $g$ has homogeneous density $3M_*^2a^2/(L^2\Omega^4)$: integrating with $L^3\Omega^3d^3\mathbf x$ diverges on every slab slice. This is not ADM mass and does not disappear when the operational wall ends.

## 2. Bounds, frames and resolution

**R21v2P2 — pass, including sufficient versus necessary.** The coordinate check in §6 below compares all 16 Ricci components with (16)–(18). In the moving frame the temporal conformal addition is $-3\omega''-b_x\omega'$, spatial addition $2\omega'K+(\omega''+b_x\omega'+2\omega'^2)\mathrm{Id}$ for $\omega=\log\Omega$; mixed correction zero. At the transverse midpoint $G[j](N,N)=-4\mu^2$ and $G[j](N+e_1,N+e_1)=-16\mu^2-8\mu/35$; $G[g]$ adds $4a^2/\Omega^2$ to the latter in this normalization. In Einstein unit-time normalization divide again by $\Omega^2$. Thus the P12t.4 bound is weak, not a competing feasible drift. At quarter pulse on the transverse midpoint wall, $\Omega^2\operatorname{Ric}_{xy}=-\mu(o^2d_*-2aov_*)$ as in P12t.2. At pulse midpoint and transverse radius 17.25 the moving-frame difference in the mixed slot is $-\mu(d_*+v_*/17.25)-ba^2/0.8995^2$, where the last term comes from comparing **the same** vectors. The two previous tests [9,10] survive. These are events, not extrema.

On the positive $x$ axis at 17.5 and time 100.25, $b_{xx}=0$, $b_x=-2\mu v_*$, $b_{tx}=-2\mu d_*$. Thus $\operatorname{Ric}_{xx}=b_{tx}+b_x^2+a^2/o^2-3ab_x/o$ with $o=0.89975$. The draft's degree-six exponential bracket is valid (tail ratio at most $1/3$); its lower estimate gives
$$
2(0.899)^2(14/240)\big[(13/15)(160/9)^2-3328/27\big]-0.012>14.19.
$$
Hence (20)'s $B_{\rm w}>13.9-16\mu$. The transition slope peaks at 2: after using $\cosh^2 z\ge1+z^2$ the denominator is bounded below by $(1+(2u-1)^2)^2$ in the rationalized derivative formula. Thus $\mu<1/2$ and the first bound $B_{\rm w}>5.9$ bootstraps via $\mu B_{\rm w}<a^2$ to $B_{\rm w}>13.89$. Strict Ricci positivity on a spatial vector requires the invertible material loading, not NEC alone. The recipe instead budgets $a^2/32$ entrywise. The two strict ceilings in the abstract follow. At $A$, $(\epsilon/e)^2<3a^2$; at $y=10.5$ the specified seed costs $C\ge1.9785$, giving $h<6.36\times10^{-9}$, $\epsilon<8\times10^{-5}$ for (12). With $4(120-\mu)>476$, the upper half of (10) yields the quoted point ceilings. They are not estimates of actual maxima or universal lower guarantees.

**Sufficiency.** On $0<u\le1/2$ the log-odds derivatives have bounds $2/u^2,2/u^3$. Multiplication by $S(1-S)\le e^{2-1/u}$ yields $|S''|\le5e^2u^{-4}e^{-1/u}\le1280/e^2$; reflect. The tangential radial Hessian costs $2/17$ extra, so the $402,400$ spatial and mixed derivative coefficients stand. For $|m|\le1$ the material derivative of a gradient costs at most $(400+2\cdot402)|m|$. Counting nine products in $\mathrm{tr}(K^2)$, four differentiated terms in the mixed slot and six products in the commutator gives the manuscript's $1348,1608,1316$ bounds. The conformal difference costs $12|\omega'||m|$, $|\omega'|<0.00114$. The frame change relative to the diagonal background costs, after scaling, at most $a^2(|b|+b^2)$ in addition to the transformed error. Consequently $9(1.002)^2\,1700+6a^2<16000$. For $|m|\le10^{-12}$ this suffices for $a^2/32$. Choosing half this drift is consistent with the speed and width restrictions. The recipe minimum eigenvalue in these coordinates on the slab is exactly $h$: (13) bounds the other material directions below by $a^2/(2\cdot1.001^2)$ and $F$ is larger. The all-target infimum is zero in the probe direction as $t\to-\infty$. No invariant lower cutoff on interactions follows; a canonical selector derivative costs $1/(M_*\sqrt h)$.

**Joint test.** At launch, $j$ is flat, $\Omega=1$. Dimensionless field derivatives in Planck units at the center are $\epsilon/(e\mathscr L)$ and $2\epsilon/(e\rho^2\mathscr L^3)$; their ratio is $2/(\rho\mathscr L)^2$. With the off density curvature and the two operational contractions at the midpoint I get exactly the sufficient maximum in (21). At $\zeta=.01$ the ratio requires $\mathscr L\ge\sqrt{200}/\rho$, hence $>1.96\times10^{12}$ for all joint tuples, $>6.28\times10^{13}$ for the recipe. For §4's explicit analytical example below, $\mathscr L=3\times10^{17}$ gives ratio $2/225$ and also passes all the other entries of (21), in both settings and polarities. At fixed witness, any finite prescribed list of bounded *absolute* field and curvature derivatives of positive scaling dimension can be suppressed by increasing $L$. This does not bound dimensionless target interactions. Neither sign in either setting passes the uniform relative test: $v''/v$ diverges like $(\partial_{d_A}u)^2/u^4$ when $u=1-d_A^2/\rho^2\downarrow0$. No division at zero is needed. Even the on operational density on the transverse axis, proportional to $-f'(r)^2$ during the pulse, has an unbounded second-derivative-to-value ratio at its taper edge. This is not a test of a controlled quantum expansion.

## 3. Domain, extension and obstruction

**R21v2P3 — pass under the stated global hypotheses.** All spatial points are included. Finite coordinate speed on bounded time intervals gives spatial limits for causal curves, hence Cauchy slices, not affine completeness. On every subinterval the axis saturates $\Delta x\le\Delta t+m\Delta I$ strictly impossible for a timelike curve. The pulse is locally a uniform translation there, so the null affine increments are $dt$ and $\Omega^2dt$. Both cuts have finite affine distance; the slab extends smoothly. For the natural whole metrics the same line is complete and achronal. For all causal geodesics the log of the time velocity has bounded derivative in coordinate time on a finite interval by the smooth connection and speed bounds. The geodesic cannot escape the tangent bundle there. On the two shift-free tails, scale $A_{\rm tail}$ bounded away from zero implies a positive lower bound on $A_{\rm tail}^2/(|\mathbf P_{\rm tail}|^2+\kappa A_{\rm tail}^2)^{1/2}$ for each conserved spatial momentum (nonzero if null). Thus both metrics are timelike and null complete. [7] then gives $C^0$ inextendibility separately. This is not a proof of spacelike completeness, maximal coupled evolution, or completeness from a single chart line.

At $t=123.25$, $\Omega>0.87$, $|\Omega'|<.25$, $\Omega''>1$, so $4\Omega'^2/\Omega^2-2\Omega''/\Omega<0$. Along the entire axis, integration of the conformal null contraction with the **affine** weighting gives $[-2\Omega'/\Omega^3]_{-\infty}^{\infty}-2\int (\Omega')^2/\Omega^4\,dt<0$ in $g$, versus zero in $j$. The boundary term vanishes by both tails. P12t.3 is an obstruction on the continuation, not a negative average for realized positive matter. Keeping the flat future cones, null convergence makes the reciprocal conformal factor convex on the base ray. Integrating the inverse square of its tangent at 121 gives at most $0.879^3/a=679.151439$ remaining affine units (P12t.5). A chart endpoint need not be a spacetime endpoint.

For the stronger global test, on the launch sphere of radius 2000 the two expansions are $-0.001,-0.003$; the averaged mean curvature pairings are $0.0005,0.0015$. These are the signs of [12], not their negatives. With that sphere achronal, a noncompact Cauchy surface, time orientation, $C^2$ regularity and pointwise null convergence, future null incompleteness follows. It need not be this ray. Retaining the whole launch slice as Cauchy suffices for the two global hypotheses. This does not prohibit an arbitrary extension, nor does it apply to $j$ or to the specified sign-changing $g$.

## 4. What can actually be read?

**R21v2P4 — decision and timing pass; no detector.** The signed velocity at launch is $\sigma\epsilon/e$ in chart units at $A$. A fixed-setting reflection is local in initial data, not an intervention after an identical past. It preserves the stress, so no stress-only reader discriminates it. The setting changes the selector even at spatial $(0,20,0)$, pre-pulse causal distance $20\sqrt2$ from $B$. It is not a decision confined to the emitter. Radial launch does not imply radial on propagation: the opposite point at $x=-220$ stays off-like at $t_+$. The distributed responses have infima $120-m-\rho$ with zero at contact, whereas the point minima differ by $\mu$. At $B$ the proper gap is $L\mu$ in $j$, $L\mu(0.88+a\mu/2)$ in $g$. The pulse lasts $L$ at an operational mark; a fixed interior coordinate instead gets $L\sqrt{1-b^2}\,dt$. These are metric calibrations, not a synchronization protocol.

The rider covers 120 because $V_{\rm r}(120-\mu/2)=120-\mu$. During the pulse its translated path is inside the core. From $1-V_{\rm r}=\mu/(240-\mu)$ and $\mu<7.2\times10^{-8}$ its Lorentz factor exceeds 40000. Its operational duration is below $120L/40000$; multiplying the increments by $\Omega$ reduces it. At that arrival the lower integration limit is $\mu/2>\rho$ for **both** settings. This answers P12t.4 without a universal speed inference or a recorded bit.

### Journal-only cross-check P12t.8

Let $0\le\delta\le\mu$ and $|T-t_+|+\|\mathbf X-B\|\le\delta$. Then $101<T\le120$. At any proposed mismatch point $(w,\mathbf Y)$ of §3 the second enclosure implies
$$
\|B-\mathbf Y-J e_1\|\le\|B-\mathbf X\|+T-w\le120-w.
$$
Thus the same first enclosure and the same $r^2\le134$ contradiction work, **without** increasing the core. In (9) use $d=\|\mathbf X-A-me_1\|$ instead of the mark distance. Both $d,T$ are positive, $d+T>\rho$, so the signed reading is strictly positive exactly when $|d-T|<\rho$. On, $|d-T|\le\delta$; off, $d-T\ge\mu-\delta$. Both worst cases are attained at $\mathbf X=B,T=t_++\delta$. Hence strict signed on throughout iff $\delta<\rho$, off silent throughout iff $\delta\le\mu-\rho$. For $\delta\le\rho/4$, on $d\le120$, and restricting the integral to $[\rho/4,\rho/2]$ yields $\epsilon e^{-4/3}(3\rho^2/32)/240=\epsilon e^{-4/3}\rho^2/2560$. Integration against any nonnegative unit-mass measure supported there preserves the bound. At radius zero a point measure is possible, not a normalized smooth volume test. No detector model is thereby constructed.

### Journal-only cross-check P12t.11

A conservative **analytical** numerical pair is possible with a choice of exterior extension, not by extracting the unspecified formal gradient budget. Take the manuscript's $\mu=5\times10^{-13},\rho=5\times10^{-17}$ and [3] global linear waves before the §4 trim. The argument below checks the suggested constants independently.

1. Set $Y=(V,Z)=(N u,\nabla u)$, $E_2^2=\sum_{|\alpha|\le2}\|\partial_{\mathbf x}^\alpha Y\|_2^2$ (ten spatial multiindices). Smooth global solutions have spatially compact support on bounded time strips by [3] and bounded speed. The gradient constraint is preserved: $N(Z-\nabla u)=-\nabla b\,(Z_1-\partial_x u)$. For $0<u_0\le1/2$ the third log-odds derivative is at most $12/u_0^4$; differentiating the logistic three times and using $|1-6S+6S^2|\le1$ gives $|S'''|\le(8+12u_0+12u_0^2)e^2 u_0^{-6}e^{-1/u_0}\le17e^2(6/e)^6<20000$. Reflect. Third spatial derivatives of $f$ cost at most $20000+600/17+12/17^2$ by differentiating the radial Hessian. Thus every spatial derivative of $b$ of orders 1–3 is bounded by $M=10^{-6}$ during the unit pulse and zero outside.
2. In $NY=(\operatorname{div}Z,\nabla V)-(b_xV,\nabla b\,Z_1)$ the free terms cancel by integration by parts. Transport costs $M/2$ in the norm inequality. Each differentiated transport commutator costs at most $3ME_2$ (sum of nonzero Leibniz weights), and the differentiated zeroth-order term at most $4\sqrt3 ME_2$ by the block operator norm. Combining ten rows of multiindices gives $|E_2'|\le[1/2+\sqrt{10}(3+4\sqrt3)]ME_2<33ME_2$ during the pulse, constant energy outside. No growth over a spurious 500-unit pulse.
3. For the initial bump use $\sup_{y>0}y^n e^{-y}=(n/e)^n$. Each first derivative is bounded by $2/\rho$, each second by $[4((4/e)^4+2(3/e)^3)+2(2/e)^2]/\rho^2<31/\rho^2$. Integrating over volume $4\pi\rho^3/3$ gives $E_2(0)<230/\sqrt\rho$. With unitary Fourier normalization the multiindex weight dominates $(1+|\xi|^2)^2/2$; the embedding constant is at most $[2\pi^2/(2\pi)^3]^{1/2}<1$ by radial integration. Thus $\|Y\|_\infty\le E_2<3.26\times10^{10}$. Since $\partial_tu=V-bZ_1$, every coordinate first derivative is below $2\times10^{11}$ and $|u|<10^{14}$ for $|t|\le500$.
4. On that strip $0.876\le\Omega\le1.5$, $|\Omega'|<.25$. In (7) the seed has magnitude below 3 and each first derivative below 2600 by $|S'|\le2$, $|S''|<200$ and the radial argument slope at most 380 on the taper. Thus $|q|<1800$ and each first derivative is below $3\times10^6$ by differentiation under the average. Each trim derivative is at most 2000. The trim preserves all required germs by the slab support and plateau bounds. It follows that $C=10^{18}$ covers all three gradient families, including the $\Omega$ weight on the selector.

This gives $h=10^{-6}/[32(1+10^{36})]\simeq3.125\times10^{-44}$, $\epsilon=\sqrt h\simeq1.768\times10^{-22}$, slab floor $h$, and by (10) $6.06\times10^{-59}<\sigma\psi(t_+,B)<3.42\times10^{-58}$. These are bounds for one analytical choice, **not** sampled extrema, a bound for every extension, a revision of [6], or evidence of observability. The manuscript's claim that its own chosen pair remains existential is accurate.

## 5. Primary texts, public evidence and dispositions

I opened these passages, not just abstracts. Numbers match the revision; no priority inference.

1. [Mathlib at the resolved commit, lines 40–41 and 147–148](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L40-L148): nonpositive branch zero, positive exponential and transition quotient as in (3).
2. Nashed–Nojiri [v1 II (3)](https://arxiv.org/html/2402.12860v1#S2.E3) versus [v2 II (3)](https://arxiv.org/html/2402.12860v2#S2.E3), [v2 III (14)–(22)](https://arxiv.org/html/2402.12860v2#S3). The covariant-metric variation changes from plus to minus. With $2\mathcal G=M_*^2G$, zero potential and multipliers, (16)–(20) give $A=-M_*^2\operatorname{Ric}$ for their **plus** kinetic term. Same energy sign after accounting for the action sign. Their (15) divides by inverse diagonal entries, nonzero here. This argument needs only the diagonal multiplier prescription in (18), not division by off-diagonal zeros in a literal reading of (19). Their constrained fluctuation claim (21)–(22) is not an input to this unconstrained joint construction.
3. [Bär v2 §1.1, pp. 19–23, Def. 5.1, Ex. 5.2, Thm. 5.3, Cor. 5.4 (12), Thm. 5.6](https://arxiv.org/pdf/1310.0738v2#page=19). On the all-time $j$ take the cone containing $dt$; the five-row system has symmetric principal part with least eigenvalue $\xi_0+b\xi_1-|\boldsymbol\xi|$. The smooth Cauchy problem meets 5.6. For zero data, 5.3 on earlier slices of the actual causal past excludes a discrepancy if the forcing vanishes at all intermediate points. Closed support in (12) alone would not locate a nonzero value strictly before the tip. The work here is synthesis, not new propagation physics.
4. [Alcubierre pp. 4–5, 8, (2)–(10), (18)–(19)](https://arxiv.org/pdf/gr-qc/0009013#page=4). Negative ADM shift and Eulerian normal agree, extrinsic curvature convention is opposite, stress carries $1/(8\pi)$ for $G_N=1$. Moving tanh wall versus compact stationary taper; no transfer of passenger claims.
5. [Low v1 §§2,4, (2.2), Thm. 2.4, Cor. 2.5 and following paragraph, Cor. 4.1](https://arxiv.org/pdf/gr-qc/9812067v1#page=5). Fixed causal matter system, maximal developments and agreement outside $J^+(p)\cap\Sigma$. The printed density and momentum projections need not determine full scalar data. No localized setting command or maximal development follows here.
6. [177 public project](https://github.com/benbromhead/alcubierre_metric/tree/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research/proofs/positive-pulse-realization), specification 8–48, 65–135, 140–185, 198–240; proof 6126–6152, 6520ff., 6913ff., 7026ff., 7097–7238. Projected arrivals include a drift derivative, not a forcing path. The sample time cancels only at positive times and radii here. The coordinate Ricci contraction, band on curvature but not gradient subtractions, both squared probe gradients, selector derivative at fixed material arguments and the two fluxes agree. Arbitrary-pair comparison requires nonnegative drift; smooth linear existence allows real drift with zero displacement and compact smooth velocity, equation only on slab. One tuple precedes all four Boolean choices. Only the lower sample bound is exported; neither (15)–(21) nor the continuation is a verified root.
7. [Galloway–Ling–Sbierski v4 §1 Thm. 1](https://arxiv.org/html/1704.00353v4#S1): smooth (at least $C^2$), time-oriented, globally hyperbolic and timelike geodesically complete. Applies to the whole natural metrics, not the slab.
8. [162 public project](https://github.com/benbromhead/alcubierre_metric/tree/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research/proofs/intrinsic-causal-mission), specification 266–310 and proof 1842–1960: comparison independent, mission conditional on inputs and positive magnitudes; the general mixed bound requires $R\ge0$. No packet existence or joint positivity follows from 162 alone. The Pulse-through-Loaded blocks in both specifications and submissions matched after stripping comments and whitespace.
9. [v1 correctness](positive-pulse-realization.review.md), requests M1–6 and additional necessary bounds, SHA-256 `a20f52a8b7ca03b53771706d54b82ce0ab43ec35cd1434d4ba81993fc128c9a6`.
10. [v1 physics](positive-pulse-realization.review2.md), requests P1–7, scales and cuts, SHA-256 `f53eff67ff6e94e6a1ab8d662388c8c34a7b5980524f1602e6f698b589fa8e14`. Neither old report clears this revision. I did not run either old calculation.
11. [Archive limitations](https://github.com/benbromhead/alcubierre_metric/blob/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research/proofs.md#what-the-archive-establishes), SHA-256 `75d5b37ce8ae017bdc341d4c5e8752beaecf1e82f9f700b032d427611f9038eb`. Unsigned selected exports, not historical caches.
12. [Kunzinger–Steinbauer–Vickers v2 §1 Thm. 1.1 and Remark 1.2(a,b)](https://arxiv.org/html/1502.00287v2#S1.Thmdefinition1). The Lipschitz-local-null condition reduces to pointwise for $C^2$; the averaged normal trace is past timelike with the positive pairings computed above. Compact achronal codimension two and noncompact Cauchy surface matter.

**R21v2P5 — provenance hold.** Public [proof backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) is the direct parent of the [v1 and both reports commit](https://github.com/benbromhead/alcubierre_metric/commit/a1d557c745da75adde325e13337354989fd598c7) per public commit metadata. I matched both submitted Main files at backfill, all three paper files at the child, and all three plus both projects' seven inputs each, SHA256SUMS, receipts and [11] at the linked snapshot in [6,8] by public HTTP and local SHA-256. Both seven-entry lists and receipt maps match the input bytes. Public v1 hash `3edc85796c347a6e3c17412667193720b86e650f07895fade71eb963547475dc`, followed by the different reviewed bytes above. I have not established public availability of this new revision.

| Root · reported attempt order → receipt | Challenge then Main SHA-256 |
|---|---|
| Mission.one · 195 error, 196 proved → 162 | `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0`<br>`c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c` |
| Mission.positive_realized · 208 proved → 177 | `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679`<br>`95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66` |

Both plain receipts record accepted, exit 0, nanoda and lean-default; comparator Challenge → Main on only the indicated root, permitted Classical.choice, Quot.sound and propext. Lean 4.35.0; Lake request, resolved Mathlib and recorded export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679` vs inputRev v4.35.0. I compared all eight transitive revisions too: plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607 (prefixes; full hashes in [6,8]). The two manifest files have different project names, matching package records. Attempt order as reported in [9,10]; failed attempts, original workspaces and build caches are internal-only, not replayable from the exports. Static inspection, not re-elaboration. No independent clean replay or warning reconciliation with actual checked-out dependencies here.

**Request ledger.** Local evidence revisions, SHA-256 prefixes by log: 002 `4003a69e8c58`, 003 `f7b883ed0645`, 011 crosswalk `ce2380317a57`, 012 `ac0b5d6157f2` (P12t.1–3), 027 `20f1da460f3a` (P12t.4–5), 029 `a9dff10fb9e9`. I checked the claims, not the provenance of internal scratch posts. Dispositions apply only to this digest.

| Request | Recheck |
|---|---|
| R21M1 | Pass abstract, §§1,3: radial launch only, from-launch times. |
| R21M2 | Pass §§4–5.5: peak speed, stronger axial ceilings, resolution. |
| R21M3 | Pass §§1–3,6: nonnegative radius, extension before comparison, trim and lower-only root. |
| R21M4 | Pass §§1,5: time, increment, tolerance, clocks and extension stress separated. |
| R21M5 | Pass §5.7: (3) version/sign, (16) normalization, Low projections. |
| R21M6 | Partial §6: unversioned scope attribution removed; replay and human gates open. |
| R21P1 | Pass abstract, §§5.4–5.5: existential pair, linear term, simultaneous and edge tests. |
| R21P2 | Pass §5.6: cuts, line, causal completeness, inextendibility, sign obstruction. |
| R21P3 | Pass §§5.1–5.3: divergence, bit versus setting, infinite cost. |
| R21P4 | Pass §5.7: [2] v2, [3] 5.3, common-law scope. |
| R21P5 | Pass §§1–5: old collisions distinguished, transverse operators and time frames explicit. |
| R21P6 | Partial §6: static provenance and runnable reduction available; clean replay outstanding. |
| R21P7 | Hold: this is one role only; require same-digest correctness check and human specialist. |

R1 partial [6,8,11]; R2 pass dictionary and scales; R3 finite test passes, uniform test fails; R4 open slab and conditional obstructions explicit; R5 source and energy table pass; R6 full-space analogue checked, no sphere-cover premise; R7 distinct finite-slab note; R8 open; R9 appropriate non-device framing. R10–19 concern other drafts, R20 and R22 different geometries: no disposition transferred. S01a–d, S02a–d, S03a–e, S04a–d, S08a–d and S11a,b concern other cosmologies, fields or schemes; no use or clearance of those texts. S05a reduction analogue below, replay open; S05b–d stationary hypotheses absent. S08e and S10e numbered template and notation pass. S10a no cosmology merger; S10b source and scales pass; S10c separate from P05 and not a verified pipeline; S10d calibrated limits pass. S12a partial pending paired review; S12b static history and reduction supplied, replay open; S12c dispositions given, **human QFT-on-curved-spacetime specialist review required before submission**.

## 6. Independently executed calculation

Save as `pulse-jet.js` and run `bun pulse-jet.js`. I ran the block in an isolated Bun 1.4.5 JS evaluation, no imports. For the tensor test, a constant rescaling sets $\Omega=1$ at the evaluation event without changing coordinate Ricci. Arbitrary shift two-jet, time-only log-scale two-jet. Differentiate the lowered Christoffel formula and raise after subtracting the metric derivative term. Compare four times coordinate Ricci pulled into the moving frame with (16)–(18) over sparse integer polynomials. The later rows use floating point: unit drift extracts the axial coefficient at that test value, **not** an allowed solution. Rows: mismatch count; axial test two ways and two drift ceilings; two signal ceilings and sufficient budget comparison; energy coefficient, derivative bound and minimum duration for the small drift; analytical loading pair, lower and conservative upper point bounds, smear lower bound. Symbolic and numerical checks are not Lean.

```js
// Exact sparse polynomials in commuting single-character variables.
const J=[0,1,2,3], A=[1,2,3], d=(i,j)=>+(i===j), grid=f=>J.map(i=>J.map(j=>f(i,j)));
const poly=x=>typeof x==='string'?{[x]:1}:typeof x==='number'?(x?{'':x}:{}):x;
function add(...xs){const p={};for(const x of xs)for(const [k,v] of Object.entries(poly(x))){
  p[k]=(p[k]||0)+v; if(!Number.isSafeInteger(p[k]))throw Error('overflow');if(!p[k])delete p[k];}return p;}
function mul(...xs){return xs.reduce((p,x)=>{const terms=[];
  for(const [s,a] of Object.entries(poly(p)))for(const [t,b] of Object.entries(poly(x)))
    terms.push({[[...s,...t].sort().join('')]:a*b});return add(...terms)},1)}
const sum=f=>add(...J.map(f)), neg=x=>mul(-1,x), sub=(x,y)=>add(x,neg(y));
const b='b', w='w', h='h', B=[...'TXYZ'], D=grid((i,j)=>'ABCDEFGHIJKLMNOP'[4*Math.min(i,j)+Math.max(i,j)]);
// g=e^(2 omega) j; omega=0 at event, w=omega', h=omega''.
const j=grid((i,k)=>i+k===0?add(-1,mul(b,b)):i+k===1?neg(b):d(i,k));
const inv=grid((i,k)=>i+k===0?-1:i+k===1?neg(b):i===1&&k===1?sub(1,mul(b,b)):d(i,k));
function dg(i,k,r,s){const z=i+k===0?mul(2,b):i+k===1?-1:0;
  if(s===undefined)return add(mul(z,B[r]),mul(2,d(r,0),w,j[i][k]));
  return add(mul(z,D[r][s]),mul(2,d(i+k,0),B[r],B[s]),
    mul(2,w,z,add(mul(d(r,0),B[s]),mul(d(s,0),B[r]))),
    mul(d(r+s,0),add(mul(2,h),mul(4,w,w)),j[i][k]));}
const c=(l,i,k,s)=>add(dg(l,k,i,s),dg(l,i,k,s),neg(dg(i,k,l,s)));
const G=J.map(r=>grid((i,k)=>sum(l=>mul(inv[r][l],c(l,i,k))))); // twice Gamma
const der=(r,i,k,s)=>sum(l=>mul(inv[r][l],sub(c(l,i,k,s),sum(z=>mul(dg(l,z,s),G[z][i][k])))));
const R=grid((i,k)=>sum(r=>add(mul(2,sub(der(r,i,k,r),der(r,i,r,k))),
  sum(l=>sub(mul(G[r][i][k],G[l][r][l]),mul(G[r][i][l],G[l][k][r])))))); // four Ricci
const frame=grid((i,k)=>add(d(i,k),mul(d(i,0),d(k,1),b)));
const F=grid((i,k)=>sum(r=>sum(l=>mul(frame[i][r],frame[k][l],R[r][l]))));
const K=(i,k,Y=B)=>add(mul(d(i,1),Y[k]),mul(d(k,1),Y[i])); // twice K
const O=(i,k)=>sub(K(i,k),mul(2,B[i],d(k,1)));
const NB=J.map(i=>add(D[0][i],mul(b,D[1][i]))), sp=f=>add(...A.map(f));
function expected(i,k){if(i>k)return expected(k,i);
  if(!k)return add(mul(-4,NB[1]),neg(sp(l=>sp(r=>mul(K(l,r),K(r,l))))),mul(-12,h),mul(-4,w,B[1]));
  if(!i)return sub(mul(2,sp(l=>K(l,k,D[l]))),mul(4,D[1][k]));
  return add(mul(2,K(i,k,NB)),sp(l=>sub(mul(K(i,l),O(l,k)),mul(O(i,l),K(l,k)))),
    mul(2,B[1],K(i,k)),mul(4,w,K(i,k)),mul(4,d(i,k),add(h,mul(B[1],w),mul(2,w,w))));}
console.log('unmatched monomials',grid((i,k)=>Object.keys(sub(F[i][k],expected(i,k))).length).flat().reduce((x,y)=>x+y));
// Floating-point evaluations of coordinate xx and field scales.
const a=.001,o=1-100.25*a,p=1/(1+Math.exp(8/3)),v=p*(1-p)*160/9,
  u=p*(1-p)*((1-2*p)*(160/9)**2-3328/27),m=5e-13,r=m/10000;
function xx(t){const val={b:t*v/2,X:-2*t*v,B:-2*t*u,w:-a/o,h:-((a/o)**2)};
  return o*o/4*Object.entries(R[1][1]).reduce((n,[s,c])=>n+[...s].reduce((x,z)=>x*(val[z]??0),c),0);}
const out=(...ys)=>console.log(ys.map(y=>y.toExponential(7)).join(' '));
out(a*a-xx(1),2*o*o*u-6*a*o*v-4*o*o*v*v,1e-6/13.89,1e-6/(32*13.89));
out(Math.sqrt(3)*a*(7.2e-12)**2/476,8e-5*(2.25e-13)**2/(476*Math.E),16000*m,a*a/32);
const H=a*a/(32*(1+1e36)), E=Math.sqrt(H);
out((.5+Math.sqrt(10)*(3+4*Math.sqrt(3))),230/Math.sqrt(r)*Math.exp(33e-6),Math.sqrt(200)/r);
out(H,E,E*Math.exp(-4/3)*r*r/1920,E*r*r/(476*Math.E),E*Math.exp(-4/3)*r*r/2560);
```

Observed output:

```text
unmatched monomials 0
1.1140455e+1 1.1140455e+1 7.1994240e-8 2.2498200e-9
1.8863343e-28 3.1300667e-33 8.0000000e-9 3.1250000e-8
3.1895735e+1 3.2527985e+10 2.8284271e+17
3.1250000e-44 1.7677670e-22 6.0674259e-59 3.4155731e-58 4.5505694e-59
```
