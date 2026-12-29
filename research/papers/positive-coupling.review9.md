# A03 / R12 · Correctness review 9

<!-- review: correctness 98cf6154de67b966e0fe285cef586981edb86e92a0b212f446fb4582ccc1f9cc -->

## Abstract and decision

**Agent verdict: the local-law mathematics survives; hold external submission.** I computed the SHA-256 above from [v6](positive-coupling.md). My subject is the exact, unreduced law (1), not a quantum state or every anomaly prescription. I get the advertised negative **Einstein** integral with positive multipliers on both signed families, chart roots only on $7\le r\le28$, analytical continuation in parameter through all $r\ge7$, and the inclusive recipe cutoff $455.016<r_*<455.017$ for $F\ge1/500$. The three original rows have $\inf F\in[.006575,.040)$, $\mathcal B>1.8$, $D_2>3.86$. The single-copy trace example gives $c\ell_P=1.98142$ and $R(0)\ell_P^2=113.131$ approximately. No simultaneous small-and-slow example. The $8875.34147$ ppm optimum is real and is **not attainable by the specified scalar**. I get opposite conditional matter signs at the fixed net law, and independently confirm the later, external single-shape rate zero. No new false theorem found. Clean independent replay, source access and **human specialist review in quantum field theory on curved spacetime** are outstanding; an agent report cannot supply that approval.

**Evidence locks.** SHA-256 prefixes from my reads: [six-draft requests](../../logs/002-six-draft-review.md) `4003a69e8c58`, [individual requests](../../logs/003-review-requests.md) `f7b883ed0645`, [R12 dispositions](../../logs/20261228T220002Z.md#r12-disposition) `072d1eef3c70`, [one-quantum interval](../../logs/20261228T230002Z.md#one-quantum-mixture-interval) `c0e7ce1bbae4`, [synthesis findings](../../logs/20261229T120003Z.md#new-mathematical-findings-on-v5) `4914ca75e9b1`, [synthesis v5](frw-anec-classification.md) `eef5da26470d`, [review 7](positive-coupling.review7.md) `75aadba55640`, [review 8](positive-coupling.review8.md) `49d1f61e72e6`. The [new outside journal](../../logs/20261229T130002Z.md) was `9a8ec6c15972` through line 50, then `aa663a60258b` through line 71 (including the added tests); my findings there are in §5, **not** a revision of the paper. I used no prior review code, proof jobs or other new report.

### New comments on these bytes

* **C9.1 · scope of Table 3, minor.** The printed rows are correct, but the model *above* the residual ceiling is not classified there. Do not extend its `0000` row to all transfers. On the finite families there is a much larger second threshold, with `1110` starting at that threshold. The varying family behaves differently (§3). If reporting all splits, add this row or mark the omitted regime explicitly. This is the previously external A03h.8 distinction, not a counterexample to v6.
* **C9.2 · scale of the fixed-field example, minor.** §6.6's signs do not require a particular $\beta$ in Planck units. If “Maxwell” is read as one vector, explicitly state the compensating box coefficient and two inverse lengths (§4). Otherwise it is easy to read the two rate-one computations as holding the wrong quantity fixed. The existing formulas already give the right comparison.
* **C9.3 · interpretation of the optimum, minor.** In the abstract qualify “a smooth unforced canonical scalar can approach” by “allowing the potential to vary.” §§6.2, 6.5 do this in substance. Nothing proves a sequence in a single fixed scalar theory. Likewise the integer test is for a prescribed increment, not quantization of expectation values.

| Symbol | Meaning in this report |
|---|---|
| $e,\xi,b_0$ | Normal sign, proper normal coordinate and warp: $(-1,t,a)$ closed or $(+1,s,b)$ static |
| $G,T^Q,S_{\rm cl}$ | Total, local model tensor and residual $G-T^Q$, in gravitational units |
| $\alpha_c,\beta_c;\alpha,\beta$ | Closed pair; actual pair $-e(\alpha_c,\beta_c)$ |
| $H,U,X,Y,W$ | $(\log b_0)_{,\xi},b_0^{-2},H^2+U,H_{,\xi}-U,Y+2X$ |
| $P,\mu,f,F$ | Schouten, metric coefficient in (2), scalar multiplier and null-Ricci multiplier |
| $\rho,p,N$ | Closed residual density, pressure and sum; profile data for the static branch |
| $c,u,B,r,K,q,x,z$ | Inverse length, $-\alpha_c c^2,\beta_c c^2,B/u$, shape constant, polynomial, $\tanh^2(c\xi),1-x$ |
| $\eta,L,\ell,v,C_\star$ | Conformal normal coordinate, total width, affine parameter, $1/b_0,2\beta_c+4\alpha_c$ |
| $\mathcal B,D_j$ | Mixed-Ricci/scalar amplitude and global normal derivative tests of §4.5 |
| $C_r,C_{r,\max},C_Q,\delta_*$ | Extra radiation coefficient, residual ceiling, model NEC onset, $C_{r,\max}/\beta_c$ |
| $\theta,w,D_{\rm rad},J_{\rm turn}$ | Pair weight, right weight in the fractional test, stationary and turn polynomials |
| $a_q,Q_q,\mathcal M$ | Assigned box coefficient, assigned tensor at unchanged Euler coefficient and $S_{\rm cl}+Q_q$ |
| $G_{\rm N},\ell_P,\lambda$ | Newton constant, $\sqrt{G_{\rm N}}$ in natural units and coefficient of the full matter-action $R^2$ addition |

## 1. What the reductions prove

At a slice normal frame the mixed Christoffels are $\Gamma^\xi_{ij}=-eH g_{ij}$ and $\Gamma^i_{\xi j}=H\delta^i_j$. Slice sectional curvature $-e$ gives ambient sectional blocks $-eX$ and $-e(X+Y)$ (normal planes). Contraction gives mixed Ricci entries $-3e(X+Y),-e(3X+Y)$, the second repeated three times. Hence $R=-6eW$, $P=-eXg/2-Y\,d\xi^2$. For general (2) the metric coefficient is unique by the rank-two bound on a difference, but the covector need not be smooth or non-null. Squaring mixed Ricci $m\,1+2d w^\sharp\otimes w$ with $m=2\mu+R/6$ gives coefficient $R-2m$ on its nonmetric part, hence $H^{(3)}_{kk}=-4\mu R_{kk}$, including a nilpotent null block. No eigenvalue-multiplicity converse. The Hessian in the residual is $-f''$ in affine parameter; the product in the integration by parts is **plus** $f'F'/F^2$ and an endpoint hypothesis is still needed.

The mixed Hessian of $R$ has diagonal $-6(W_{,\xi\xi},HW_{,\xi},HW_{,\xi},HW_{,\xi})$. Substitution gives covariant normal entries $H^{(1)}_{\xi\xi}=-6HR_{,\xi}-18eYW$, $H^{(3)}_{\xi\xi}=3eX^2$. With both signs changed the residual mixed diagonal is $(e\rho,-ep,-ep,-ep)$; the closed functions are exactly (4). In particular the mirror slice energy is **$p$**, not $\rho$. The null coefficient is $N$ times the squared normal component. The conservation combination is $\rho_{,\xi}+3HN$, zero using $X_{,\xi}=2HY$, not division by $H$. Equivalently for a cleared density $D/(Kq)^4$ and cleared null sum $Z/(Kq)^4$ in rate units, $2z(qD_x-4q_xD)+3(q-2zq_x)Z=0$ exactly. My attachment checks both signatures on a tensor-product jet grid, and the latter identity as a polynomial. Each separate jet degree is at most two and the couplings enter linearly; off-diagonal components vanish by slice symmetry.

**Geometry.** The charts are proper open regions, not maximal spacetimes. The closed conformal factor is positive since $\cos\eta+Z_0>0$; $d\ell=b_0^2d\eta=b_0\,d\xi$ has divergent ends. Every designated segment has angular separation strictly below $\pi$, equal to full round distance. The integral of the strict speed bound for absolutely continuous timelike competitors contradicts that distance. In the mirror sector the image is a straight null segment; on the **cover** the optical spatial immersion $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$ in the round sphere gives the same lower distance bound at $\chi=0$. Periodic AdS time would invalidate this argument. Bounded $Y$ and finite height imply absolute convergence; $v'= -H$ and $Hv\to0$ yield (13), strictly negative by the square with $v\tan\eta$ and the two zero ends. No pointwise one-sign assumption on $Y$ works: integrating (4) also gives $\int FY\,d\eta\le0$.

Other rays hit the equator in finite affine length, and diamonds leak through it. In the sector, $\int_1^\infty y^{-2}dy<\infty$ loses a null fiber ray at the Poincaré horizon; the missing $y=0$ spoils compact diamonds independently. The energy tests need neither cut. On full round slices finite conformal speed and spatial compactness give Cauchy slices, and the conserved scaled spatial speed and positive warp floor bound both velocities over bounded affine intervals, even spacelike. Thus all geodesics extend; [14] applies to give $C^0$-inextendibility. In the static cover the ambient quadric equation $Z_{\rm fib}''=J_{\rm fib}Z_{\rm fib}$ has global lifts; $b^{-2}$ and $|ds/d\ell|$ are bounded by the floor and first integral. All geodesics continue, so a same-dimensional proper connected $C^2$ extension is excluded by an exiting geodesic in a convex normal neighborhood. A diamond still approaches $\chi=\pi/2$; no GH or $C^0$ conclusion there. Neither larger domain is the chart root.

**Attempted half-floor escape.** The full round line must traverse the strip: two-sided continuation and the positive smooth scale on compact cosmic-time intervals preclude an interior stop. A segment longer than $\pi$ would have a timelike shortcut. For $\alpha_c<0$, $C_\star>0$, violating $C_\star X\le1/2$ under the floor forces persistent positive $Y$, after orienting $H\ge0$, then Riccati blowup. With $S_X=\sup X$, the arcsine argument bounds $v\sec\eta$ by $\sqrt{S_X}$ even at width $\pi$. In (28) of the synthesis $Q_{\rm cl}$ is the **negative** of the square bracket in v6's primitive. I get $3(XY-Q_{\rm cl}')=\Xi(v'+v\tan\eta)^2$. Together with $(v(v'+v\tan\eta))'=(v'+v\tan\eta)^2-Y$ this yields §5's derivative with $+4|\alpha_c|Y^2$. No strict gap is needed. If the primitive is negative on a left tail, $(Y/v^4)'\ge c_0/v^6$ there for $c_0>0$. Over length $v/(2\sqrt{S_X})$ the denominator grows by at most $(3/2)^6$; multiplying the resulting integral by $v^4$ forces an impossible negative $1/v$ term. Reflection kills the opposite sign. Thus $Y=0$ and only the full centered cosine survives. Do not remove global residual NEC, all cosmic time, the full sphere or $C_\star>0$.

## 2. Polynomial and scale checks

I formed $j=q-2zq_x$, $H/c=\sqrt{x}\,j/q$ on the positive half and differentiated with $2\sqrt x\,z\partial_x$ in rate units. I retained $(Kq)^2$ in the curvature denominators and $(Kq)^4$ for stress, removed exactly one $z$ in the null sum, and used normalized Bernstein controls (positive binomial rescaling of (10)). No interpolation at fixed physical time. Results:

* The three published cut lists collectively give **420 + 198 + 258 = 876** tests. The minimum raw $P_F$ is in $(4978.757,4978.758)$ and $P_N$ in $(689885673,689885674)$; $P_\rho$ reaches $456127914228267/10000$ at the compactified end. These are not extrema of the normalized tensors. I got all five heights in the attachment, $250\le q\le1000$ on these rows, $\rho/c^2\ge3(1-B)\ge1.9446$, $2\rho-N\ge3c^2$, and $\rho\ge N\ge c^2 z/200$ (bridge $/500$). No positive global null floor, nor a dimensionful density floor under arbitrary rescaling.
* Per member, original rows: $(\inf F,\sup2\beta_c X)\in[.006575,.040)\times(1.069,1.20]$; bridge $[.01,.09)\times(1.22,1.30]$. Opposite inequalities use a single $x=1/4$ per pair. The $.276$ and $.229$ evaluations really are one-sided witnesses, not fitted minima or maxima. The simultaneous diagnostic triples $(\mathcal B,D_1,D_2)$ lie in $(1.8,2.1]\times(1.29,1.40]\times(3.86,4.28]$ and $(2,2.3]\times(1.24,1.33]\times(3.76,4.15]$. The $Y$ norm is the center value. I squared only the nonnegative first-derivative comparison, tested both signs for the second, and used the **active** scale $\beta_c$. All finite rows and their mirrors fail each of the two joint tests, also after a change of matter split. The central $\beta_c|R|$ exceeds $6.77$ and $7.67$ respectively.
* Varying shape: $u$-degrees before removing factors are printed below. The $u^2$ in $P_N$ and both $u,z$ factors in the subtracted floor divide exactly. The least of the **170** floor controls is the stated rational at $(9,16)$. Thus $F_\infty=u(9/5+57u/4)$ is the infimum, **never attained** at finite normal distance; $r\inf F\to.9$. The floor-test differences at $455.016,455.017$ have opposite signs. Monotonicity gives the inclusive cutoff, not a nonexistence result. No fixed finite shape list can cover the infinite tail: a bounded limiting $B$ forces constant $X$ on an open positive-$Y$ set and then $H=0$, impossible; unbounded $B$ loses positivity. On the varying branch the exact controls give $0<N<\rho$, $\mathcal B\ge3B>1.5$, $D_1>26\sqrt B/11$, $D_2>108B/11$. Using only $|\alpha_c|$ would miss this. Signed reversal preserves all these costs.

## 3. Radiation, saturation and tensor status

The new null sum is $N-4C_r/(3a^4)$. Since the pressure only becomes more negative and the original $p\le0$, residual NEC implies DEC here, not generally. The leading tail survives each fixed finite transfer. Strict subcriticality gives a monotone scalar; analytic inversion in $\sqrt z$ at the ends works because $P_N/q^4$ has a positive end value. Conservation gives $V''\to 2c^2$ closed and $-2c^2$ static in the original reconstruction. No stability implication.

The ten ppm floors in Table 4 order are **4799, 5092; 8527, 7070; 8111, 5996; 3653, 3627; 5570, 6018**. Hence 4000 ppm works on four rows; 3900 fails at the common center throughout 616. In row 760, $\theta=1/2$ gives 8769–8770, beating all endpoints. Taking the pointwise infimum after mixing $P_N/B$ with $w=\theta B_1/B$ is essential. At $.737,.739$ the two test points bound the candidate window. The bounds against **8876** hold on both excluded intervals at both weights. No third active point remains: $D_{\rm rad}>0$ next to zero, $D_{\rm rad}$ strictly increases through zero inside $[.10,.11]$, and the weight slope of the ceiling there is uniformly positive. Hence its minimum increases strictly against a strictly decreasing center. My crossing enclosure is $.738137691947<w<.738137691948$, yielding $17.981945531<r<17.981945532$ and $8875.34147136<10^6\max\delta_*<8875.34147138$. The absolute dimensionless min/max brackets in $10^{-9}$ units are $(804467,804468)$ and $(2853624,2853625)$. Separately, the external A03h.7 uniqueness checks pass: 616 right beats all other endpoints at the bottom; 821 left has its minimum in $[.08,.083]$ where the right ceiling lies strictly below it, and the other rows fail at common test points. In the varying limit the positive end coefficient $654003/10000$ keeps the minimizers away from the singular endpoint by uniform convergence before division by $z$. I obtain $.164904282$–$.164904283$ for $C_{r,\max}c^2/u^2$ in the limit, twice that for $\delta_*/u^2$; neither is a finite-$u$ uniform allowance.

**Turn obstruction.** At a nondegenerate zero of $n_*=\dot\varphi^2$, $n_*'''/n_*''=3\varphi'''/\varphi''=-9H$ from the unforced equation. But multiplication by $a^{-4}$ changes $g_N'''/g_N''$ by $-12H$; equality requires $g_N'''/g_N''=3H$. The stationary conversion is $\dot x\,g_{N,xxx}/g_{N,xx}+3\ddot x/\dot x$, yielding precisely $J_{\rm turn}$ including $-30xzq_x$. My controls give $J_{\rm turn}>0$ at the simultaneous interior minimum and in all three off-center controls (760 left, 821 left, 760 equal pair weight). Therefore even a signed square root cannot repair those zeros. The eight remaining endpoints have only a simple center zero in $x$. Odd velocity gives an even field and potential, locally invertible in $t^2$, with the field equation continuing by continuity. Thus the scalar optimum is a supremum, not a maximum. Outside v6, A03h.5b's necessary condition also follows for smooth positive-definite sigma-model kinetics: the spatial trace gives a sum of nonnegative time and spatial squares, so at saturation both vanish on the whole slice; the spatial tension and its first time derivative vanish there. The covariant jerk is $-3H$ times the acceleration and the squared spatial gradient is fourth order. This does not cover exchange or indefinite kinetics.

**Global pointwise tests.** Bits in order NEC/WEC/DEC/SEC, `0` = fails somewhere; the changing splits below are closed only. These tests are on the specified tensors, not on an unknown quantum state.

| Tensor | Bits | Reason |
|---|---|---|
| Either total $G$; either original $T^Q$ | `0000` each | Negative integrated total implies a negative null test, made no better by subtracting the residual |
| Closed residual, or scalar when realized | `1110` | DEC bounds above; negative $\rho+3p$ in the ends |
| Static residual, or its scalar | `1001` | Density $p<0$ in tails; pressures $(\rho,-p,-p)$; SEC uses $N,\rho-p$ |
| Positive radiation alone | `1111` | Nonnegative density, pressure one third |
| Transferred residual through / above its ceiling | `1110` / `0000` | Respectively DEC with the same tails / negative null somewhere |
| Enlarged model through that ceiling | `0000` | Same negative-total point test |
| Assigned $Q_q$, $\mathcal M$, $T^Q-Q_q$ in the two Maxwell comparisons | `0000` each | Negative field average, negative central matter test, signed box term changes sign |
| Nonzero individual box and Euler pieces on the five rows and varying family, either original sign | `0000` each | Independent sign changes at $x=0,1/2$, including after varying-shape factor removal |
| Unspecified state or unproved boundary prescription | `????` | No assigned stress |

**Extra check for C9.1, not a v6 claim.** Write $d_Q=3X-\rho$, $n_Q=-2Y-N$ in rate units. I get $d_Q,2d_Q-n_Q>0$ and $a^4 n_Q$ strictly above its central value elsewhere on all five finite rows, by dividing out $x$ in the center comparison. Thus $C_Q=-3a(0)^4n_Q(0)/4$ with $.472<C_Q/\beta_c<.642$. The enlarged model has `0000` below this threshold, `1110` from it on; the residual already fails there. On the varying shape, $Y_0/(uz)$ at the end exceeds $1.51$ by parameter controls. The resulting negative model null tail of order $z$ cannot be repaired by any finite order-$z^2$ transfer: `0000` throughout. No simultaneous NEC.

## 4. What is being assigned to a field

The traces are $-6\Box R$ and $E_4/2$ on this conformally flat class. In units $\ell_P^2/(360\pi)$ the coefficient pair is $(1,1)$ per real conformal scalar, $(6,11)$ per Dirac, half per Majorana, $(-18,62)$ or $(12,62)$ per vector. With $T=-2\,\delta S/(\sqrt{-g}\,\delta g^{-1})$ and multiplication by $8\pi G_{\rm N}$, the full matter-action shift gives $\Delta\alpha=-96\pi G_{\rm N}\lambda$ and leaves $\beta$ alone. Twelve scalars and one vector give $(-6,74)$ or $(24,74)$, with $\lambda=1/(1152\pi^2)$ taking the latter to the former. At $r=37/3$ my interpolation gives $u=2044287/98150000$, $c^2\ell_P^2=3.92602161$, $a(0)/\ell_P=.34318838$, $R(0)\ell_P^2=113.131369$. Replication divides the squared inverse scales by copy count, not the dimensionless costs. Neither vector convention yields the mirror Euler sign. The static-vacuum density coefficient $3(\alpha+\beta)$ gives $6,51/2,132$ or $222$ in the corresponding $a^{-4}$ units; no $-90$ state offset survives changing both sides consistently.

**Fixed law, no extra radiation (§6.6).** Put $a_1,b_1,d_1$ equal to the means of $Y/c^2,XY/c^4,WY/c^4$ in $d\eta/\pi$. The vanishing endpoint term is $\dot W/a$, not $W$ itself. Extracting the Euler coefficient in the primitive gives $\int XY=\int\Xi(v'+v\tan\eta)^2/3$ in conformal measure, so $d_1>0$. With $p_q=-a_q/\beta_c$, in units $\pi c^2$ the three averages are
$$
-2a_1,\qquad 4B(p_q d_1-b_1),\qquad -2a_1+4(Bp_q-u)d_1
$$
for $G,Q_q,\mathcal M$ respectively. At $a_q\ge\alpha_c$ the last one cannot exceed the first, and residual NEC forces the field average negative too. At $p_q=9/31$, $r=10$, $\alpha_c-a_q=59\beta_c/310$, the two geometries require **different** $B=.2631,.2212$. For one vector this is a net extra $+59/5$ coefficient units, i.e. $\lambda=-59/(172800\pi^2)$ if implemented as the full matter-action shift above, and $c\ell_P\simeq2.19074,2.00874$. This is bookkeeping, not evidence of a prepared vector state.

| $K$ | $G$ | $Q_q$ | $\mathcal M$ | $\mathcal M$ central null coefficient divided by $c^2$ |
|---|---:|---:|---:|---:|
| 680 | −.0458158184 | −.0158771963 | +.0013056687 | −.7190147384 |
| 615 | −.0659806297 | −.0295264893 | −.0079312162 | −.6926570992 |

The table is rounded, **the sign tests are enclosed**. My independent polynomial inverse cube is centered at 640, not the paper's cubed geometric sum. Each of the three true moment integrands has absolute bound 10 by signed polynomial controls; $|1-q/640|\le39/64$. The tail after 116 terms is below $10^{-17}$ per mean (attachment). I also get the paper's magnitude tests and $400(451/551)^{128}=2.94614\cdot10^{-9}$ approximately. Since the local box contribution changes sign at fixed shape, it is not a positive source to be silently added back.

**Conditional one-unit calculation.** For $n_s$ identical massless conformal scalars assume a reference with the adjusted local tensor and one unit of **total** cylinder energy. On the unit sphere $Y_{1}=1/\sqrt{2\pi^2}$ for the normalized constant harmonic (frequency 1 in [19]). The smooth number-state two-point increment is $\cos(\eta-\eta')/(2\pi^2)$; the time-derivative and improved curvature halves of the energy add, spatial gradients vanish, and the conformally transported density increment is $1/(2\pi^2 a^4)$. Thus $C_r/\beta_c=1440/n_s$. The adjustment per field in [19]'s unscaled convention is $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$; it is a tuning. The ppm bracket puts $1440\cdot10^6/\max(10^6\delta_*)$ strictly between 162247 and 162248. For 162248 I independently obtain
$$[.738036404,.738143418]\subseteq I_{\rm mix}\subset(.738036403,.738143419).$$
The two inner tests passed at depths 17 and 8 (18 and 9 leaves); $13845/131072$ and zero give the outer exclusions by affinity. At these weights $B\simeq.30562$, $c\ell_P\simeq.046156$, $R(0)\ell_P^2\simeq.04918$; the large dimensionless diagnostics persist. This checks the indicated increment, not a least positive expectation or the existence of a controlled solution, and not the scalar/vector example.

## 5. Outside v6: independent attacks on the later journal

* **A03l.2 upheld.** The five endpoint pairs of $\mathcal I[\mathcal M]/(\pi c^2)$ in Table 4 order are $(+.001305669,+.006468029)$, $(+.006038678,+.008370005)$, $(+.006682466,+.007645838)$, $(-.012183110,-.006333722)$, $(-.011863656,-.007931216)$. The field averages are negative at both ends in every row. The rescaled expressions are affine in $(u,B)$, not in the physical ratio itself. I obtain a largest numerator absolute sum scaled as in the journal of about $502309115.35<510000000$ and the stated series bound $4.3913\cdot10^{-16}$; the independent 640 calculation also settles all signs. The criterion $p_q>1/r+a_1/(2Bd_1)$ for strictly positive matter average follows since $Bd_1>0$. Every unshifted nonempty list has $p_q\le9/31$ by Euler-weighted averaging. This excludes positivity on both bridge rows for those assignments only.
* **A03l.3 upheld.** I used Newton differences at integer nodes with an extra consistency node, not the quoted interpolation basis. In the new shape parameter from 615 to 680 the cleared degrees are bounded by nine: $K,q,u$ are affine, the two curvature numerators have degree at most four, and each normal derivative adds at most one power of $q$ after clearing. I get the same positive control leaves **14,17,10,10,10**. The affine height numerator stays below the affine $K$, and $q$ stays uniformly positive. Thus continuity of the integrals on a compact arcsine domain gives at least one zero at fixed dimensional law; no uniqueness inference for this interpolation. **Additional check:** on the entire segment the center is the $|Y|$ maximum, $F(1/4)<1/2$, $D_1>1$, $D_2>3$ by the degree-14 tests below, in addition to $\mathcal B>1.5$. The new zero cannot evade the joint cuts.
* **A03l.4–5 upheld.** At four-fifths shape I get $K=667$, $L/\pi=682529/683008$. The signed rescaled matter mean is $-2a_1+(236/31)u d_1$; hence one zero at $31a_1/(118d_1)$, strictly in $(.02546480504277,.02546480504279)$. Multiplication by the rate squared does not introduce a zero here. Endpoint signs and central null sums are printed below. I get $F>.02$, $N/c^2>.004z$, $\rho>N$, $\mathcal B>2.0875$, $D_1>1.31$, $D_2>4.005$ over the entire rate interval, not just endpoint samples (clear denominators, then use affinity). $G,S_{\rm cl},T^Q,Q_q,\mathcal M$ have `0000,1110,0000,0000,0000` on this interval and the mixed-shape segment: at the center the assigned field null coefficient is the already negative matter coefficient minus a positive residual: $N_{Q_q}=N_{\mathcal M}-N<0$ there. The round-extension and tail arguments of §§1–3 require only the already verified width, scale, and signs.
* **A03l.6/.6a upheld.** In $t_u=u/(37/2000)$, $q-1$ is divisible by $t_u$ and both mean numerators by $u$. The latter have degree at most 18 before division, and the order-seven inverse-cube polynomial adds at most 14, leaving degree at most 31. I get the displayed extrema below: the integrated-control maxima are $-.04179212157\ldots$ and $-.06955179430\ldots$ before the error, which is $<2.84\cdot10^{-7}$ (first omitted coefficient 45 and ratio bounded by $.07\cdot11/9$). Thus both signs remain negative for every positive parameter. Monotonicity in $p_q$ extends both signs to the stated free lists, not arbitrary shifts. The 821 comparison is opposite in matter sign throughout $[16573167/592000,28]$, not a discontinuity or a controlled state. Negative averages give `0000` for both additional tensors.
* **A03h.6b upheld.** The admissible fraction interval has both endpoints strictly inside the tested weight window and straddles the unique crossing. At its true lower end only the interior minimum binds and $J_{\rm turn}>0$ excludes the scalar. At its upper end only the center binds, $D_{\rm rad}(0)>0$, and the odd-root construction works. Strict slack inside gives a monotone scalar. Thus the scalar-compatible interval is open left and closed right; the numerical enclosure endpoints are **not** the true endpoints.

## 6. Primary texts and convention checks

Numbers [1]–[18] are [v6's references](positive-coupling.md#references); [19]–[20] here concern the conditional increment. I consulted the equations or theorem texts, including the scans, not just abstracts.

| Source and exact location | Comparison and limit |
|---|---|
| [1](https://arxiv.org/pdf/0705.3193v2#page=2) Condition 1 and pp. 2–3; [2](https://arxiv.org/pdf/0910.5925v2#page=8) §III (37)–(42) | Self-consistency and sub-Planck domain versus a prescribed localized conformal factor. Neither is a counterexample with this particular residual and curvature law. |
| [3](https://arxiv.org/pdf/2012.10554v2#page=6) after (14); [4](https://arxiv.org/pdf/2308.11040v1#page=9) (2.13a,b), pp. 14–15 (4.1)–(4.3) | Finite $R^2$ ambiguity. Gao et al. have the same first tensor, opposite third, plus sign on their third, and vector $+12$. Their conformal vacuum plus radiation is stronger than a mere trace comparison but not a boundary prescription for the mirror. |
| [5](https://arxiv.org/pdf/2605.18965v2#page=4) (2.6), p. 6 Theorem 3(b)/(4.2) | On full closed slices bounded polynomial curvature invariants, $C^2$ scale and finite curvature and expansion integrals give $2(C-P_{\rm exp})$ in their integral convention. The strict sign needs a separate inequality. |
| [6](https://arxiv.org/pdf/hep-th/0602260v2#page=2) (2)–(4) and following paragraph; [7](https://arxiv.org/pdf/0712.2786v3#page=5) (2.2), pp. 8–11 (3.1)–(3.9), §3.1 n. 6 | Potential and slice-curvature flip in the first; the second excludes AdS walls from the horizon argument. Its trace is $-a E_4+cI_4+d\Box R$ with Majorana counts and finite box ambiguity, and (3.2) retains a state part. Neither supplies the signed local-model transfer by itself. |
| [8](https://arxiv.org/pdf/gr-qc/0003025v2#page=5) §2.3 (2.8)–(2.11); [9](https://arxiv.org/pdf/1211.4628v1#page=2) (2), pp. 4–5 (13), (16)–(18); [10](https://arxiv.org/pdf/0809.0005v2#page=13) p. 7 (2), (16), (18), pp. 15–17 (23)–(27), n. 6 | Nonminimal scalar boundary and denominator terms, not automatic positivity here. Nakayama uses flat slices without a retained box term; no erratum inferred. Pujolàs uses distinct KR and reflecting widths, a Casimir function and no finite $R^2$ term, not this unforced split. |
| [11](https://arxiv.org/pdf/hep-th/0010232v4#page=7) (2.3)–(2.9), p. 8 (2.15)–(2.16) and following, p. 11 (2.27)–(2.28) | Dirac counts and $-18$ zeta/point-splitting versus $+12$ dimensional; their vacuum constant is half their counterterm parameter. Their closed cosh has $Y=0$, width $\pi$. |
| [12](https://arxiv.org/pdf/gr-qc/9211002v1#page=7) v1 (2.4) and following; pp. 13–16 (3.5)–(3.14) | Printed single cross-curvature term gives trace $R_{ab}R^{ab}-2\Box R$, not the stated conformally flat one-third relation. Immediately after (3.5) the closed reference density already includes an order-$\hbar$ Casimir shift. (3.8) assumes nonzero expansion. Substitution of (3.13) into (3.12) keeps a minus, unlike the last term of (3.14); no reliance on the disputed sign or extrapolation to journal printing. |
| [13](https://arxiv.org/pdf/0807.2443v2#page=2) (1)–(7); [14](https://arxiv.org/pdf/1704.00353#page=1) Theorem 1 | Equation form only: their flat $R=-6H^2(1-q_{\rm dec})$ and added focusing tests differ. The inextendibility theorem requires both timelike completeness and global hyperbolicity, not just a line. |
| [15](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) p. 3730 §§V–VI; [16](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) pp. 3314–15 (26)–(29) and §V | Perturbative constraints when corrections must be small; flat vacuum first-order energy, expressly distinct from nonzero cosmological constant. Not a control proof here. |
| [17](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) pp. 1954–55 (3)–(10), pp. 1957–58 (32)–(38) | I obtain $2H\dot W-YW,X^2$ from **(9) alone**, hence $\alpha_c=6(\alpha_{\rm S}+\beta_{\rm S}),\ \beta_c=-\gamma_{\rm S}$. On the static unit cylinder the three printed time components are $-18,-6,3$, so (7) divided by three uses $-2\beta_{\rm S}$, not (9)'s $-6\beta_{\rm S}$. With $\Lambda=3$ the leading differentiated constraint admits the constant scale but its spatial equation fails. (38) uses the shifted $\widetilde\Lambda$ in (37). No tensor-normalization claim or inference about author intent. |
| [18](http://jetpletters.ru/ps/1520/article_23236.pdf) pp. 438–439 (1)–(4) | Scan shows $(+---)$, photons $k_2=62,k_3=-18$ and nonlocal perturbation terms. Not the 1980 paper or stability of these shapes. |
| [19](https://arxiv.org/pdf/2612.37425v1#page=19) Kontou–Meda v1 (59)–(62), (67), (69a), (79), Prop. 3.1 (92)–(95), (119)–(121); [20](https://arxiv.org/pdf/2007.14311v2#page=6) Sanders v2 (6), Thm. 3.1 (32)–(33) | Closed FLRW $C^4$, regular homogeneous isotropic massless conformal scalar; $I=-H^{(1)}$, same third tensor, $\gamma=6\alpha_{\rm KM}+1/(2880\pi^2)$. Positive-frequency reference and $C_\omega=0$ as specified there. Improved stress and symmetric cylinder two-point differences apply to the unit static reference, not by themselves to arbitrary states on an incomplete sector. |

**Unchecked originals.** APS PDF access returned 403 for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) and [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339); [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) returned a landing page, not original equations. No correction/erratum or priority clearance. Neither later literature nor [12] replaces those checks.

## 7. Formal scope, archive and chronology

I retrieved `SHA256SUMS`, every listed input and `receipts.json` from the [public pinned snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs), compared all **54 files** byte-for-byte with the export, and rehashed **7 + 7 + 34** inputs against both maps. I used read-only project and lemma `proof_status` on the three named projects. No fresh verifier invocation. Hashes below are prefixes of my SHA-256 results, in statement / Main / receipt-file order; project names share prefix `anec-effective-coupling-`.

| Project and frozen extent | Hashes | Recorded plain / paranoid, both accepted exit 0 |
|---|---|---|
| `wide` [Challenge 274–278](../proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278), [Main 8612–8630](../proofs/anec-effective-coupling-wide/src/Main.lean#L8612-L8630) | `27848f7b387b` / `8afe4e9689c0` / `0d4e740ee2e9` | [120 / 121](../proofs/anec-effective-coupling-wide/receipts.json) |
| `static-wide` [273–276](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276), [8636–8650](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636-L8650) | `94eebbe78717` / `b9125fd73d71` / `5a658f44cf10` | [123 / 128](../proofs/anec-effective-coupling-static-wide/receipts.json) |
| `wide2` [274–281](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281), [573–601](../proofs/anec-effective-coupling-wide2/src/Main.lean#L573-L601) | `0af3d1e8e98b` / `4f6b9ac3bd18` / `f30924c65517` | [155 / 161](../proofs/anec-effective-coupling-wide2/receipts.json) |

The prefix through line 262 occurs in each proof (bridge `W2Base1`); only a static heading differs across specs. Lines 19–64 give the Levi-Civita, Ricci, Hessian and both stress signs of (1); 103–134 all-real differentiable affine solution, nonzero null velocity, absolute continuity componentwise, future timelike a.e. on a nondegenerate interval and range-based exclusion; 158–191 smooth congruence signature, inverse-time sign, divergence, all components and integrable **total** contraction; 199–237 global smooth positive conformal representation and the two stress predicates, with causal W versus null N. The unused flat radiation definitions impose no root premise. Lines 245–262 are pointwise rank equations, not a multiplicity condition despite the frozen comment. `A_F` alone does not include $f>0$. Closed three negations use W with both, W with F, N with F for negative alpha and inclusive $10$–$28$; static two use N only with both or F for reversed signs. Bridge clauses 1–3 and 4–5 are the same two sets for $7$–$10$. The roots quantify negations separately, not a classification or an explicit common-witness conjunct. The spec `sorry` is not a solution. **None** certifies the additional numerical claims, radiation, matter physics, extensions, half-floor theorem, varying family or outside results.

The diagonal metrics and lines at closed Main 4475–4477, 5647–5648; `W2Base3` 291–293, 1463–1464; static Main 3066–3067, 3882–3883 agree after the triangular coordinate substitution in §7. In the closed chart each squared differential acquires successive $\operatorname{sech}^2$ factors, inverse solved from index 3 down, and the line maps to $Z_1=\sin\eta$. These are not the gnomonic entries in unchanged coordinates. I matched $q(T^2)$ in closed Main 6167, 6850, 7507 and `W2PaDefs`, `W2PbDefs` 15–16. That dictionary is an analytical check.

The [toolchain](../proofs/anec-effective-coupling-wide/lean-toolchain) is `leanprover/lean4:v4.35.0`. [Lake](../proofs/anec-effective-coupling-wide/lakefile.toml), resolved [manifest](../proofs/anec-effective-coupling-wide/lake-manifest.json) and export Mathlib HEAD agree on `56a005855ea17e0b0958f73ec801ae140b0a1679`; `inputRev` is the tag `v4.35.0`, not the requested literal commit. The three package arrays agree, including plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. The [closed](../proofs/anec-effective-coupling-wide/comparator.json), [static](../proofs/anec-effective-coupling-static-wide/comparator.json) and [bridge](../proofs/anec-effective-coupling-wide2/comparator.json) configurations compare Challenge to Main with the single corresponding `MasterConjecture` target, nanoda enabled and `Classical.choice`, `Quot.sound`, `propext` permitted. Records agree with status on IDs, digests, times, modes, exit codes and reported kernels (nanoda, lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron). This is **public replay input plus local records**, not independent replay of the dependency tree, cache or checker binaries. Keep the reported manifest-warning issue open; I did not see that warning in the abbreviated status tails.

**Order, UTC December 2026.** On 11th closed lock 23:51:59, proved attempt 150 23:58:02, static lock 23:59:00. On 12th closed plain 00:02:25, bridge lock 00:06:20, closed paranoid 00:13:21, static failure 152 00:22:26, proved 153 00:26:35, finishes 00:30:07 and 01:21:43; failed bridge 177 04:00:48, finishes 07:11:09 and 09:29:39. Status lemma bodies for the first two hash to their public Mains; the bridge body is the **8,122-line** `0bd6ae7bd9e2` monolith, not the verified **603-line** Main. I traversed the latter's chain of 27 public W2 imports. The [contemporaneous account](../anec/round2/feff4.md#L60-L63) reports submission-stage 300-second audit timeout; the bridge ledger has no successful submit attempt or submit axiom list. Do not treat its `verified` status as the missing historical submission. That audit and the exact initial editing trail are **internal-only, not replayable** from the publication.

I matched the first [review](positive-coupling.review.md) identifier `8d116a90` (first public bytes not established), reports 2–4's `385fd920` at [09bb91e](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/positive-coupling.md) and [8c403a4](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/papers/positive-coupling.md), then `1a361122` at [fdf8f32](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/positive-coupling.md) and the proof pin. The backfilled [bridge record](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-effective-coupling-wide2/receipts.json) `44f37203` contains 155 only; the [later record](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/proofs/anec-effective-coupling-wide2/receipts.json) `f30924c6` contains 155 and 161 with the *same* 34 inputs. This is retrospective publication, not evidence of simultaneous public locking. [Reports 5](positive-coupling.review5.md) and [6](positive-coupling.review6.md) identify `b53ff746`; 7 and 8 identify `5cce6e00` (also my hash of the original v5), not v6.

## 8. Disposition ledger on the review digest

“Met” is scoped to this paper on these bytes; it does not close other manuscripts' requests or imply submission clearance.

| Request | Disposition and recheck |
|---|---|
| R12a; S03c/.4; R2; S10.6 | Met §§2, 6.3–4 and abstract: both schemes, full-action factor, opposite Gao third tensor, Planck frequency and curvature. C9.2 is a further clarification. |
| R12b; S03d/.5 | Met §1, Appendix A: independent sign-transfer use and comparisons [6,7,9]; no positive-Euler mirror claim. |
| R12c; R12M1 / R12-M1 / A03-M1; S03.6 | Met (2)–(3): pointwise rank including zero and null, uniqueness not smoothness. |
| R12M1.1 / R12-M1.1 | Met: mixed eigenvalue $2\mu+R/6$, product sign and endpoint caveat checked in §1 here. |
| R12d | Met Appendix A, [10] width and boundary comparison. |
| R12e; R12e.1; R1; S10.4 | Partial §7. Public files, bindings, split and submission distinction checked. Original trail, warning resolution and independent clean replay open. |
| R12e.2 | Met §7: I independently compared both published bridge receipt sets and hashes, not contemporaneous access. |
| R12P1 / R12-P1 / A03-P1; R5 | Met for printed regimes, (4), (15), §6.2 and Table 3. Conservation at a turn, scalar and static pressure signs checked. C9.1 records the extra regime. |
| R12P2 / R12-P2 / A03-P2; A13b.6; S11b.4 | Met as conditional normalization and sensitivity in §§6.4–5. See [19,20]; state, boundary and semiclassical control not established here. |
| S03a/.1 | Met §4.4: memberwise bounds and common-point tests distinguished from family witnesses. |
| S03.2; R23v3E5; R23v4M1 qualifier | Met for full round, all-time, $C_\star>0$ only, §5. No shifted-cosine or larger-map endorsement. |
| S03b/.3 | Met §§4.4, 6.2: normalized density floor and DEC, not an absolute or uniform null floor. |
| S03e/.7; A03v5-C4 search; R12-P6.4 | Partial §4.1: [Feff3 §2](../anec/round2/feff3.md#L32) `565a8dbe` sampled $N$; [recovery](../../logs/20261228T070002Z.md#L98) `e658bee1` tail-scaled variant, seed, grid, objective and rounding match the text. The restart/continuation history is not recoverable here. No optimality claim. |
| S03e.1 | Met §§4.3–4: all 876 and sharper raw tests independently reproduced. |
| R3 analogue; S10.1/b; A03i.3–5; R23v4P3 | Met §§4.5, 6.1: both cuts fail, exact unattained tail floor checked; unrestricted small-and-slow question open. |
| R4/R6 analogues | Met §§5, A.2–3: charts, line, full tests, all-geodesic completeness and regularity-specific extension claims separated. |
| R7; S10a/.2; A03v5-C1; R12-P6.2 | Met locally §1: distinct technical evidence, one classification in synthesis v5. [Catalog](../../README.md#L143) still labels supersession; separate editorial reconciliation remains. |
| R23v3E2, E2a, E2b, E2c, E2d, E3 | Met §§6.4–5: endpoints vs interpolants, 760 midpoint, fractional maximum, distinct absolute maximum, factor two in the limit, consistent vacuum shift. |
| A03h.1/.2/.2a/.3/.4/.5/.5a/.6/.6a; A03k | Met §§6.2, 6.4–5 as checked in §§3–4 here. A03h.5b/.7/.8, A03j and A03h.6b are separate analytical comparisons, not extra receipt clauses. |
| R23v5M3, R23v5P4; A03i.6/.6a | Met analytically §§6.1, A.1–3: varying mirror, complete lifted fiber, inclusive cutoff, no W or GH. Synthesis §5.1 line 695 expressly did not audit it; its Table 2b and formal Appendix A are not upgraded by implication. |
| R23v5P2; A03l/.1 | Met §6.6 at fixed Euler and net box coefficients, no transfer; signed averages and local tests reproduced. A03l.2–6a outside, §5 here. |
| A03v5-C2; R12-P6.1; S11b.2/.2a/.2b/.3 | Met §§2, 6.3 at equation level: Jordan and three distinct Simon comparisons, including branch restriction and cylinder. No inference from a differentiated static constraint alone. |
| A03v5-C3 | Met §7: coordinate inverse and line, not equality in unchanged coordinates. |
| A03v5-C4 notation; R12-P6.3; S10d/.7; S10e/.8 | Met §§2–5: two-sided line, residual terms, test and derivative symbols, causal vector, numbered references and notation key. |
| R9; S10c/.3/.10 | Met: local-law cosmology, not propulsion or public validation of a workflow; P05 separate. |
| S11a/.1; S10.9 | Open: original equations and correction/access checks, §6 here. |
| S11b/.1 | Partial: [11,12] vacuum and perturbative comparisons checked; journal printing unchecked. |
| R12-C7.1 | Met: 8876 rather than 8875 in the exclusion; strict crossing controls pass. |
| R12-C7.2 | Met Table 3 and §6.5: equality tests inequalities only; both turn outcomes proved for controls. |
| R12-C7.3 | Met §5: dimensionless length $v/(2\sqrt{S_X})$ works. |
| R12-C7.4 | Met abstract and §6.3: explicit frequency, Friedmann-only dictionary, shifted constant and static control. |
| R12-P8.1 | Met §§6.2, 6.5: new split distinct; interior obstruction and center sign choice, stronger exclusion. |
| R12-P8.2 | Met §6.4: [12] p. 13 Casimir in the reference, no duplicate energy. |
| R12-P8.3 | Met §§3, 5: causal test vector separated from reciprocal scale and endpoint units fixed. |
| R12-P8.4 | Met §1 on synthesis v5 positive-$C_\star$ paragraph and §5.1, not whole map; catalog caveat above. |
| S12a; S10.5 | This independent correctness calculation is attached. Require a separate physical-relevance report on the identical digest; no inference about that report. |
| S12b | Tensor and polynomial reproduction below, chronology above; historical gaps and independent replay remain. |
| S12c; R8 | Individual dispositions supplied. **Human QFT-on-curved-spacetime specialist still mandatory before submission.** No agent sign-off. |

## 9. Standalone independent calculation

**Command:** `python3 -` with the following single block on standard input, no optimization flag. I ran the sections in order in an isolated Python 3.12 evaluator using only the standard library, not project code. No input files. Assumptions: exact rational shape data from Tables 1–2 and §§4.4, 6.1; unit rate until restoring dimensions; global coefficient tests on the compactified domain; $q>0$ verified separately; endpoint factors removed only by exact division. The tensor test starts from the two sectional blocks derived in §1 here. The primitive grid uses separate degree at most four. In `shape`, `H` denotes the **denominator** $(Kq)^2$ in code, not the expansion rate; `X,Y,W,F` are cleared by it; `D,N,M` are cleared by its square, `A` is the null numerator divided by $z$. `M` uses the Maxwell assignment. For degree bounds the shape dependence enters to fourth power in the curvature numerators, eighth in their products; differentiation can add one power of $q$ per derivative. `grid` recovers coefficient polynomials by forward differences and checks one extra node. `certify` uses integer-scaled interval controls with no tolerance. Displayed floating-point values only summarize exact comparisons. The rows for 667, the shape path, extra model threshold, two-overlap and separate-sign tests concern **outside** results.

```python
from fractions import Fraction as R
from math import comb as C, lcm, pi, sqrt
from itertools import product,accumulate
from functools import reduce
from operator import mul

# Diagonal warped jet in a unit frame; h is normal log derivative.
for e,(X,Y,h,d,dd),a,b in product([-1,1],product(range(-1,2),repeat=5),[0,1],[0,1]):
    W=Y+2*X; sig=[e,-e,1,1]
    # Sectional curvatures: -e(X+Y) on normal planes, -e X otherwise
    ric=[-e*sum(X+(Y if i*j==0 else 0) for j in range(4) if i!=j) for i in range(4)]
    S=sum(ric); SS=sum(y*y for y in ric)
    L=[-6*dd]+[-6*h*d]*3 # mixed Hessian of R
    rho=3*X-3*b*X*X+a*(3*Y*W-6*h*d)
    N=-2*Y*(1-2*a*W-2*b*X)+2*a*(dd-h*d)
    for i,r in enumerate(ric):
        h1=2*(L[i]-sum(L))+R(S*S,2)-2*S*r
        h3=r*r-R(2*S*r,3)-R(SS,2)+R(S*S,4)
        mix=r-R(S,2)-e*(a*h1/6+b*h3)
        assert mix==(e*rho if not i else e*(rho-N))
# Primitive cancellation as a polynomial identity of degree <=4 in each jet
for v,l,y,t in product(range(5),repeat=4):
    X=v*v+l*l; Y=-v*(y+v); w=l+v*t; Xi=(l-v*t)**2+2*v*v*t*t+6*v*v
    threeQprime=l**4+3*v*l*l*y+9*v*v*l*l+3*v**3*y+3*(1+t*t)**2*v**4+4*(t**3+3*t)*v**3*l
    assert 3*X*Y+threeQprime==w*w*Xi
print('warped jets and primitive OK')

class P(list):
    def __init__(self,p):
        super().__init__(p if isinstance(p,(list,tuple)) else [p])
        while len(self)>1 and not self[-1]: self.pop()
    def __add__(self,b):
        b=P(b); a=P(self); a.extend([0]*(len(b)-len(a)))
        for i,v in enumerate(b): a[i]+=v
        return P(a)
    __radd__=__add__
    def __neg__(self): return P([-v for v in self])
    def __sub__(self,b): return self+-P(b)
    def __rsub__(self,b): return -self+b
    def __mul__(self,b):
        b=P(b); h=[0]*(len(self)+len(b)-1)
        for i,y in enumerate(b):
            if y:
                for k,z in enumerate(self): h[i+k]+=y*z
        return P(h)
    __rmul__=__mul__
    def __pow__(self,n): return reduce(mul,[self]*n,P(1))
    def __truediv__(self,b): return self*R(1,b)
    def __call__(self,v):
        ans=0
        for y in reversed(self): ans=v*ans+y
        return ans
    def d(self): return P([i*y for i,y in enumerate(self)][1:] or [0])
    def dz(self):
        a=list(accumulate(self)); assert a.pop()==0; return P(a)
    def dx(self): assert self[0]==0; return P(self[1:])
    def integer(self):
        k=lcm(*(b.denominator for b in self)); return P([int(k*b) for b in self]),k
x=P([0,1]); z=1-x

def controls(p,n=None):
    if n==None: n=len(p)-1
    h=[R(v,C(n,j)) for j,v in enumerate(p)]
    return [sum(C(i,j)*h[j] for j in range(min(len(h),i+1))) for i in range(n+1)]
def certify(p,depth=0,a=0,b=1,strict=True,n=None):
    if a!=0 or b!=1: p=p(a+(b-a)*x)
    c=controls(p,n)
    m=lcm(*(v.denominator for v in c))
    def split(h,d):
        if min(h)>=int(strict): return 1
        assert d>0 and min(h[0],h[-1])>=int(strict),(a,b,depth)
        l=[]; r=[]
        while h:
            l.append(h[0]<<(len(h)-1)); r.append(h[-1]<<(len(h)-1))
            h=[v+w for v,w in zip(h,h[1:])]
        return split(l,d-1)+split(r[::-1],d-1)
    return split([int(v*m) for v in c],depth)

def shape(K,q,u,B):
    # X,Y,W have common denominator (K q)^2. Differentiate with x=T^2.
    j=q-2*z*q.d(); k2=K*K; den=k2*q*q
    X=k2*x*j*j+z*q**4; Y=z*(k2*(q*j+2*x*(q*j.d()-j*q.d()))-q**4)
    W=Y+2*X
    def jets(g):
        a=2*z*(q*g.d()-2*q.d()*g)
        return a,z*(q*(a+2*x*a.d())-6*x*q.d()*a)
    h1,h2=jets(W); y1,y2=jets(Y)
    F=den+2*u*W-2*B*X
    D=3*X*(den-B*X)-3*u*(Y*W-2*k2*x*j*h1)
    E=4*W*Y+2*k2*(h2-x*j*h1)
    N=-2*Y*(den-2*B*X)-u*E
    M=-2*Y*den+(9*B/31-u)*E
    assert (q*D.d()-4*q.d()*D)*2*z+3*j*N==[0]
    return den,X,Y,W,F,D,N,N.dz(),M,E,y1,y2
rows=[(680,[-820,485,-446,289,-129],2631,1813,10,14),
      (760,[-558,223,-195,109,-57],2229,1517,14,20),
      (821,[-388,101,-88,38,-24],1759,1238,20,28),
      (616,[-1080,868,-980,1035,-1008,669,-235],3282,2609,7,R(17,2)),
      (615,[-1069,817,-890,898,-850,550,-194],2674,2212,R(17,2),10)]
def arc(q): return sum(y*R(C(2*i,i),4**i) for i,y in enumerate(q))

h=R(1,2); f=R(1,4)
counts=[0,0,0]; data={}; heights=[]
for i,(K,co,s0,s1,r0,r1) in enumerate(rows):
    q=P([1000]+co); data[K]=[]; heights.append(arc(q)/K)
    assert heights[-1]<1 and min(controls(q))>=250 and max(controls(q))<=1000
    for k,(s,r) in enumerate([(s0,r0),(s1,r1)]):
        u=R(s,100000); B=r*u; n=2*i+k
        H,X,Y,W,F,D,N,A,M,E,y1,y2=shape(K,q,u,B)
        PF,PN,PD=F/K**2,A/K**4,D/K**4
        if i<3:
            ep=R([12328076,2489533,10101781,2920759,9037860,2651573][n],1000)
            for col,(g,m,cuts) in enumerate([(PN,41,[[h,3*f],[h],[h],[],[],[]][n]),
                    (PF-ep,21,[h] if k else []),(PD,42,[])]):
                for a,b in zip([0]+cuts,cuts+[1]):
                    certify(g,0,a,b,False,m); counts[col]+=m+1
            certify(PF-R('4978.757'),11); certify(PN-689885673,16)
            certify(PD-R(456127914228267,10000),strict=False)
            if n==0: assert PN(R('.804641'))<689885674 and PD(1)==R(456127914228267,10000)
            if n==1: assert PF(R('.264156'))<R('4978.758')
            if n==5: assert F(R('.276'))<R('.006577')*H(R('.276'))
            if n==0: assert 2*B*X(R('.229'))>R('1.1995')*H(R('.229'))
            assert R('.11')<B*abs(2*(W.d()[0]*q[0]-2*W[0]*q.d()[0]))/(q[0]*W[0])<R('.16')
        for g in [D-3*(1-B)*H**2,D-N,2*D-N-3*H**2,A-H**2/(200 if i<3 else 500)]:
            certify(g,3,strict=False)
        assert 3*(1-B)>=R('1.9446')
        fl,fh,ml,mh,al,ah,ll,lh,sl,sh,rl=map(R,('.006575 .040 1.069 1.20 1.8 2.1 1.29 1.40 3.86 4.28 6.77' if i<3 else '.01 .09 1.22 1.30 2 2.3 1.24 1.33 3.76 4.15 7.67').split())
        certify(F-fl*H,7); certify(mh*H-2*B*X,7)
        assert F(f)<fh*H(f) and 2*B*X(f)>ml*H(f)
        Yc=R(Y[0],H[0]); Wc=R(W[0],H[0]); assert Yc>0
        for g in [Yc*H-Y,Yc*H+Y,W,Wc*H-W]: certify(g,strict=False)
        assert 3*B*(X[0]+Y[0])>al*H[0] and 6*B*Wc>rl
        certify(ah*H-6*u*W,3)
        for sign in [-1,1]:
            certify(ah*H+sign*3*B*(X+Y),3); certify(ah*H+sign*B*(3*X+Y),3)
            certify(sh*Yc*H*q**2+sign*B*y2,3)
        certify((lh*Yc)**2*(H*q)**2-B*x*y1**2,3)
        assert (((ll*Yc)**2*(H*q)**2-B*x*y1**2)(R(13,50)**2)<0 and B*abs(y2[0])>sl*Yc*H[0]*q[0]**2)
        den=z*q**8; num=750000*A/B
        j=[4799,5092,8527,7070,8111,5996,3653,3627,5570,6018][n]
        certify(num-j*den,[2,1,7,0,6,0,3,1,2,0][n])
        x0={2:R(117,1024),4:R(83,1024)}.get(n,0)
        assert num(x0)<(j+1)*den(x0)
        absnum=num*B*1000; certify(absnum-804467*den,3)
        if n==7: assert absnum(0)<804468*den(0)
        if n==4: certify(absnum-2853624*den,12)
        assert (absnum-2853625*den)([0,R(2113,20000),R(203331,2500000),0,0][i])<0
        if i in (0,4): assert E(0)*E(h)<0
        data[K].append((num,B,x0))
print('certificates',counts,'heights',*heights)


def stationary(q,num):
    d=z*q*num.d()+(q-8*z*q.d())*num
    return d,2*x*z*q*d.d().d()+((3-4*x)*q-30*x*z*q.d())*d.d()
def testturn(q,num,x0):
    den=z*q**8; comp=num*den(x0)-den*num(x0)
    if not x0:
        certify(comp.dx(),3); return
    a,b=x0-R('.002'),x0+R('.002')
    certify(comp,8,0,a); certify(comp,8,b,1)
    d,j=stationary(q,num); certify(d.d(),0,a,b); certify(j,0,a,b)
for K,co,*_ in rows:
    q=P([1000]+co); den=z*q**8
    for num,B,x0 in data[K]:
        testturn(q,num,x0)
        if K!=760: assert (num-8876*den)(R(83,1024) if K==821 else 0)<0
q=P([1000]+rows[1][1]); den=z*q**8
(l,bl,_),(r,br,_)=data[760]; mix=lambda w:l+w*(r-l)
mid=mix(br/(bl+br)); testturn(q,mid,R('.1093')); certify(mid-8769*den,6)
assert (mid-8770*den)(R('.1093'))<0
x1=R(2113,20000); low=R('.737'); high=R('.739'); best=R('.7381')
assert (r-l)(x1)>0>(r-l)(0); certify(mix(best)-8875*den,7)
for w,t in [(low,x1),(high,0)]:
    p=mix(w); d,j=stationary(q,p)
    assert (p-8875*den)(t)<0 and (mix(best)-8876*den)(t)<0
    a,b=R('.10'),R('.11'); assert d(a)<0<d(b)
    certify(d,0,0,R('.01')); certify(p-8876*den,0,R('.01'),a); certify(p-8876*den,0,b,1)
    for g in [d.d(),j,r-l]: certify(g,0,a,b)
for i,w in enumerate(map(R,['.738137691947','.738137691948'])):
    p=mix(w); comp=p*den[0]-den*p[0]
    if i: certify(comp,14,a,b)
    else: assert comp(R('.10562681'))<0
    ppm=p[0]/den[0]; rr=1/((1-w)/14+w/20)
    assert R('17.981945531')<rr<R('17.981945532') and R('8875.34147136')<ppm<R('8875.34147138')
    assert 162247<1440*10**6/ppm<162248
    print('crossing endpoint',float(rr),float(ppm))
margin=lambda w:162248*mix(w)-1440*10**6*den
print('interval leaves',certify(margin(R('.738036404')),17),certify(margin(R('.738143418')),8))
for w in [0,R('.738036403')]: assert margin(w)(R(13845,131072))<0
for w in [1,R('.738143419')]: assert margin(w)(0)<0


def grid(fun,n):
    # Invert forward differences at integer nodes; extra node for check.
    vals=[fun(i) for i in range(n+2)]
    for vs in zip(*vals):
        col=[P(v) for v in vs]; terms=[P(0)]*(n+1); basis=P(1)
        for i in range(n+1):
            for j,b in enumerate(basis): terms[j]=terms[j]+col[0]*b
            basis=basis*(x-i)/(i+1); col=[g-f for f,g in zip(col,col[1:])]
        assert col==[[0]]
        while terms[-1]==[0]: terms.pop()
        yield terms

def cross(terms,size=1,n=None):
    if n==None: n=len(terms)-1
    return [sum((g*R(C(i,j),C(n,j))*size**j for j,g in enumerate(terms[:i+1])),P(0)) for i in range(n+1)]
qa=P([-7400,16180,-2174,-1880,389])/2000; qb=P([-415,668,5020,-2246,-4027])/100
um=R(37,2000)
def vary(u):
    u=R(u); q=1+u*qa+u*u*qb; B=(1+11*u/5-57*u*u/4)/2
    H,X,Y,W,F,D,N,A,M,E,y1,y2=shape(1,q,u,B)
    return q,F,D,D-N,A,Y,(F-(1+4*u-2*B)*H).dz(),(R(2,5)*y1-26*u*q**3)(R(4,25)),y2[0]-108*u*q[0]**4
print('means',arc(qa),arc(qb))
cols=list(grid(vary,18)); print('degrees',[(len(c)-1,max(map(len,c))-1) for c in cols])
for t,(col,j,depth) in enumerate(zip(cols,[0,1,0,0,2,1,1,1,1],[0,0,0,0,4,0,0,0,0])):
    assert col[:j]==[[0]]*j; col=col[j:]
    if t==5:
        for sign in [-1,1]:
            hq=list(grid(lambda u:[(1+u*qa+u*u*qb)**2],4))[0]
            for g in cross([sign*m+(11*hq[i] if i<len(hq) else 0) for i,m in enumerate(col)],um): certify(g)
    else:
        gs=cross(col,um)
        for g in gs: certify(g,depth)
        if t==6: print('floor minimum',min((v,i,j) for i,g in enumerate(gs) for j,v in enumerate(controls(g,16))))
J=cols[4][2]*R(3,4); certify(10**9*J-164904282*z,18)
assert (10**9*J-164904283*z)(R(1618989,12500000))<0
print('end',J(1));
for r0 in [R('455.016'),R('455.017')]:
    u=R(499,1000)/(r0-2); print('cut',float(9*u/5+57*u*u/4-R(1,500)))


def joint(t):
    K=615+65*t; q=P([1000]+rows[-1][1])*(1-t)+t*P([1000]+rows[0][1]); u=R(2212+419*t,10**5)
    H,X,Y,W,F,D,N,A,M,*_=shape(K,q,u,10*u)
    return F-R('.015')*H,A-R('.005')*H**2,D-N,-M[0]-H[0]**2*h,30*u*(X[0]+Y[0])-3*h*H[0]
print('shape segment leaves',[sum(certify(g,d,n=m) for g in cross(c,n=9)) for c,d,m in zip(grid(joint,9),[2,2,0,0,0],[29,57,58,0,0])])
q667=(P([1000]+rows[-1][1])+4*P([1000]+rows[0][1]))/5
print('fixed height',arc(q667)/667)
for u in [R('.02540'),R('.02553')]:
    B=10*u; q=q667; H,X,Y,W,F,D,N,A,M,E,y1,y2=shape(667,q,u,B)
    certify(F-R('.02')*H); certify(A-R('.004')*H**2,1); certify(D-N)
    yc=R(Y[0],H[0]); certify((yc*H-Y).dx()); certify(yc*H+Y)
    t=R(13,50); d1sq=B*(t*y1(t*t)/(H*q)(t*t)/yc)**2; d2=B*abs(y2[0])/(yc*H[0]*q[0]**2)
    assert d1sq>R('1.31')**2 and d2>R('4.005') and M[0]<0 and E[0]*E(h)<0
    print('rate waist M amplitude D1test D2test',*(round(float(a),10) for a in [u,M[0]/H[0]**2,3*B*(X[0]+Y[0])/H[0],sqrt(d1sq),d2]))


# Invert q^3 about 640. Error via polynomial controls on the integrands.
def moments(K,q):
    H,X,Y,W,*_=shape(K,q,R(0),R(0)); powers=[H*Y,X*Y,W*Y]
    assert min(controls(q))>=250 and max(controls(q))<=1000
    for g in powers:
        for s in [1,-1]: certify(10*K**5*q**3+s*g,5)
    n=116; delta=R(39,64)
    # Relative error <= (1+delta)^3 sum_{j>=n} C(j+2,2)*delta^j
    err=10*(1+delta)**3*C(n+2,2)*delta**n/(1-delta*R(n+3,n+1))
    assert err<R(1,10**17)
    # Integer Horner polynomial for sum with common denominator d^(n-1).
    g,d=(1-q/640).integer(); h=P(0)
    for j in range(n-1,-1,-1): h=h*g+C(j+2,2)*d**(n-1-j)
    m=len(h)+max(map(len,powers)); moms=[4**m]
    for j in range(1,m): moms.append(moms[-1]*(2*j-1)//(2*j))
    out=[]
    for p0 in powers:
        pn,k=p0.integer(); out.append(R(sum(a*b for a,b in zip(h*pn,moms)),4**m*k*K**5*640**3*d**(n-1)))
    return out
for i,(K,co,s0,s1,r0,r1) in enumerate(rows+[(667,q667[1:],2540,2553,10,10)]):
    q=P([1000]+co); aa,bb,dd=moments(K,q); out=[aa,bb,dd]
    for s,r in [(s0,r0),(s1,r1)]:
        u=R(s,10**5); B=r*u
        im=-2*aa+4*(9*B/31-u)*dd; iq=4*B*(9*dd/31-bb)
        H,X,Y,W,F,D,N,A,M,E,*_=shape(K,q,u,B)
        out.extend([im,iq]); assert iq<-R(1,100000) and M[0]<0
        if r==10 and K in (615,680):
            assert -R('.73')<M[0]/H[0]**2<-R('.68')
            for g in [(-2*H+4*(9*B/31-u)*W)*Y,4*B*(9*W/31-X)*Y]:
                for sign in [-1,1]: certify(100*K**5*q**3+sign*g,8)
    print(K,*('%.15f'%v for v in out))
    if K==667:
        ep=R(1,10**17); lo=31*(aa-ep)/(118*(dd+ep)); hi=31*(aa+ep)/(118*(dd-ep))
        assert R('.02546480504277')<lo<hi<R('.02546480504279')
        print('rate zero',float(lo),float(hi))
print('Maxwell paper error',float(400*R(451,551)**128))


# Additional checks of earlier external sharpenings. A transfer to the model
# changes its density and null sum by +C/a^4 and +4C/(3a^4).
for i,(K,co,s0,s1,r0,r1) in enumerate(rows):
    q=P([1000]+co); den=z*q**8
    for k,(s,r) in enumerate([(s0,r0),(s1,r1)]):
        u=R(s,10**5); B=r*u; H,X,Y,W,F,D,N,A,M,E,*_=shape(K,q,u,B)
        assert E(0)>0>E(h) and Y(0)>0>Y(h)
        dQ=3*X*H-D; nQ=-2*Y*H-N; bQ=nQ.dz()
        certify(dQ); certify(2*dQ-nQ); certify((bQ*den[0]-den*bQ[0]).dx())
        assert R('.472')<-3*bQ[0]/(4*den[0]*B)<R('.642')
        upper=750000000*A
        if not(i==3 and k==1): certify(upper-804468*den,12)
        if i!=2: assert (upper-2853624*den)(R(2113,20000) if i==1 else 0)<0
        elif not k:
            certify(upper-2853625*den,0,0,R('.08')); certify(upper-2853625*den,0,R('.083'),1)
        else: certify(2853624*den-upper,0,R('.08'),R('.083'))
assert min(g.dz()(1) for g in cross(cols[5][1:],um))>R('1.51')
print('absolute extrema and separate model onset OK')

# Externally proposed tail comparison. Use nonzero Newton nodes t=(i+1)/32.
def overlap(i):
    t=R(i+1,32); u=um*t; q=1+qa*u+qb*u*u; B=(1+11*u/5-57*u*u/4)/2
    H,X,Y,W,*_=shape(1,q,u,B)
    m=Y*(-2*H+4*(9*B/31-u)*W)/u; f=4*B*Y*(9*W/31-X)/u
    S=sum((C(i+2,2)*(1-q)**i for i in range(8)),P(0))
    return (q-1)/t,m,f,arc(m*S),arc(f*S)
for c,d in zip(grid(overlap,31),[4,34,34,0,0]):
    # Horner change of variable i=32t-1
    a=[P(0)]
    for g in c[::-1]: a=[g-a[0]]+[32*l-r for l,r in zip(a,a[1:])]+[32*a[-1]]
    vals=[v for poly in cross(a[:-1],n=31) for v in controls(poly,d)]
    print('overlap',float(min(vals)),float(max(vals)))
print('discarded',float(450*R('.07')**8/(1-R('.07')*R(11,9))))


# Additional uniform exclusions on continuously mixed shapes, not just the rate slice.
def slowtest(t):
    K=615+65*t; q=P([1000]+rows[-1][1])*(1-t)+t*P([1000]+rows[0][1]); u=R(2212+419*t,10**5)
    H,X,Y,W,F,D,N,A,M,E,y1,y2=shape(K,q,u,10*u); s=R(13,50)**2
    c0=(Y[0]*q**2-Y*q[0]**2).dx(); c1=Y[0]*q**2+Y*q[0]**2
    return [c0,c1,10*u*s*y1(s)**2*q[0]**4-q(s)**6*Y[0]**2,
            -10*u*y2[0]-3*Y[0]*q[0]**2,(H-2*F)(R(1,4)),E[0],-E(h)]
for a in grid(slowtest,14):
    for g in cross(a): certify(g,3)
print('external shape segment D1>1 D2>3 and F(1/4)<1/2')
# Box and Euler null pieces on varying shapes at two times.
def splitshape(u):
    q=1+qa*u+qb*u*u
    H,X,Y,W,F,D,N,A,M,E,*_=shape(1,q,R(0),R(0))
    return E(0),E(h),(X*Y)(0),(X*Y)(h)
for a in grid(splitshape,16):
    assert a[0]==[0]
    print('split controls',tuple(round(float(v),4) for v in (min(g[0] for g in cross(a[1:],um)),max(g[0] for g in cross(a[1:],um)))))
```

**Observed output** (sections in order; absence of assertion failures is supplemented by the numerical and exact controls shown):

```text
warped jets and primitive OK
certificates [420, 198, 258] heights 174023/174080 194423/194560 52535/52544 1261335/1261568 628277/629760
crossing endpoint 17.981945531373388 8875.341471376465
crossing endpoint 17.981945531380315 8875.341471369573
interval leaves 18 9
means -77617/256000 -193/12800
degrees [(2, 4), (10, 17), (18, 34), (18, 34), (18, 33), (8, 17), (10, 16), (10, 0), (12, 0)]
floor minimum (Fraction(4960602824518294153646926749, 3276800000000000000000000000), 9, 16)
end 654003/10000
cut 1.1837728351384978e-09
cut -3.2692408530209257e-09
shape segment leaves [14, 17, 10, 10, 10]
fixed height 682529/683008
rate waist M amplitude D1test D2test 0.0254 -0.7381179405 2.0875752 1.3100587052 4.0052942002
rate waist M amplitude D1test D2test 0.02553 -0.7368610417 2.09825964 1.313406939 4.0257937374
680 0.022907909183318 0.083387904596751 0.235259857697245 0.001305668666250 -0.015877196340678 0.006468028846894 -0.015317179685257
760 0.014268454780485 0.042197977455131 0.126542845683469 0.006038677907035 -0.006815055789451 0.008370005327252 -0.006625930675253
821 0.007629969522948 0.020390584514195 0.064883432598728 0.006682465771179 -0.002186027393654 0.007645838234294 -0.002153964001524
616 0.028535971372090 0.123646221214069 0.331246621894467 -0.012183110205026 -0.025251042385421 -0.006333722277365 -0.024374499062431
615 0.032990314870623 0.133449866795979 0.344716764352965 -0.011863656104429 -0.030339402144223 -0.007931216215856 -0.029526489305742
667 0.025093545473872 0.093125794847412 0.258881703784590 -0.000127720458508 -0.018254055971220 0.000128488918012 -0.018347482241938
rate zero 0.02546480504278002 0.02546480504278004
Maxwell paper error 2.9461353741191148e-09
absolute extrema and separate model onset OK
overlap -0.0698703375 0.04731375
overlap -7.340343477294937 9.22657686050686
overlap -5.175912022649811 7.363870967741936
overlap -0.25428956653225804 -0.04179212157822545
overlap -0.25428956653225804 -0.06955179430438449
discarded 2.8368704799513973e-07
external shape segment D1>1 D2>3 and F(1/4)<1/2
split controls (76.256, 86.3803)
split controls (-61.7364, -46.4181)
split controls (-8.78, -6.7159)
split controls (5.435, 5.9854)
```

The six unlabelled moment lines are $K,a_1,b_1,d_1$, then paired matter and field means at the left and right rates. The last four lines refer to the fixed-shape null box coefficient (opposite sign if using the magnitude $u$ rather than the signed $A$) and the $XY$ product, respectively at $0,1/2$, divided by the varying-shape parameter after clearing. They are not measured state energies.
