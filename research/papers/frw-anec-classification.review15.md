# R23 · Track A · v9 · independent correctness review 15
<!-- review: correctness 68c3dd8a117480827c1e2430670a3feacbfbb1691529266425d2a681e07d03cd -->

## Abstract and decision

**Minor revision on correctness; keep external release on hold.** Independent agent review, not peer review. I found no counterexample to the claimed flat classification with smooth positive scale on the entire cosmic axis, two infinite affine ends and the stated global residual sign. I would not remove any of these side conditions. I independently obtain the large-ratio small-load coupling limit $-5$, derivative limits $2,3.04885\ldots$ on the shorter length, both distinct speed-III allowances, and the two-probe obstruction for all five-shape convex combinations. The five finite round rows ($7$–$28$) fail the joint $9/11,0.1$ test by wide margins even with positive coupling. These results are about an exact local law, not a perturbative or state-selected theory. My computations below are not Lean certificates. No human sign-off or independent proof replay.

### Decision items

* **R23v9M1 — disambiguate a bound from a norm.** [L110,615,677–692](frw-anec-classification.md#L615) use $m_A$ for the actual speed norm in the loaded analysis, but for $\sqrt{3\chi_A}/2$ as an energy envelope on A. The latter is not the norm: at $\chi_A=9/4$, the displayed logistic gives $\max |p_A|=3/8$, not $3\sqrt3/4$. Call the L615 bound $m_{\rm env}$ in **both** occurrences or substitute its value. The inequalities survive. Even if L110 is read as local to small positive loads, the change is needed for the promised single meaning and to prevent misnormalizing the derivatives.
* **R23v9M2 — narrow the introduction to §4.** [L429](frw-anec-classification.md#L429) groups bounded expansion among conditions “violated by Theorem 1”. The explicit flat cosmological powers have $|H|\le h$; the radiation example at $(\alpha h^2,\beta h^2)=(1/2,1)$ even has two complete ends, DEC residual and a negative finite average. A specified *small* cap on $H^2$ is different from boundedness. Say “additional hypotheses used in the following implications, in the indicated combinations and coefficient ranges.” Similarly qualify the last sentence of L334 as about the present warped-product FRW construction, not arbitrary charts. No change to the quantified theorems requested.
* **R23v9M3 — reproducibility hold.** Public source snapshots and aggregate acceptance records are real evidence, but not the missing ordered edits, unsuccessful runs, all raw checks, branch-by-branch tensor and interval artifacts, or an independent clean replay. Details in §5. Historical companion contents not authenticated by checking a URL.
* **R23v9M4 — source and interpretation hold.** Retain the separate human curved-spacetime QFT review, primary-edition and prior-art checks, and a same-digest physics assessment. Not satisfied by this review or the earlier pair. No general endorsement of state realization, novelty, or archival completeness.

### Record and notation

I hashed the actual [draft](frw-anec-classification.md) to the marker above. Reported manuscript sequence (SHA-256 prefixes, not proof history): `81a63e38 → 57a6261f → 3ad5d4b8 → 26bc6e2c → eef5da26 → 9ae404ab → e394562d → dc0da7d8 → 68c3dd8a`. The v5 interruption and subsequent reports are provenance, not acceptances. Inputs on v8 `dc0da7d800c5387e2a4bcbc645ca560edd12b947db093a6e75e4d6fb396ea96a`: [correctness 13](frw-anec-classification.review13.md) `e9bccc6c349ba8982451f5b01276594ff1b14c26801a2dcd69cc702268e5457d`; [physics 14](frw-anec-classification.review14.md) `ce86217946cdd25645fe52f0d90a74056ee5851aa52d72be6b151064af59d4f8`. Also [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645` and [closeout L253–355](../../logs/20261231T140003Z.md#L253-L355) `74377d4ef4e8`. I treated these as claims to test. No concurrent report used.

| Symbol | Meaning in this review |
|---|---|
| $G,Q,D$ | Einstein total, prescribed net local term, residual $G-Q$ |
| $Q_q,\mathcal M$ | assigned local field and conditional sum $D+Q_q$ |
| $\alpha,\beta,a_q,\kappa$ | net box, Euler, assigned box, full action square coefficient |
| $a,H,k,\varepsilon$ | metric scale, logarithmic rate, signed slice parameter of (4), base sign ($+1$ in cosmology) |
| $X,Y,U$ | $H^2+k/a^2$, $H'-k/a^2$, $2X+Y$ |
| $\rho,N,\Pi$ | cosmological residual density, normalized residual null contraction, signed normal block of (9) |
| $F,f,c_*,D_j$ | effective coupling, box-only coupling, amplitude, normalized derivative on the active length |
| $K_A,y_A,p_A,d,M_A$ | loaded square-root ratio, normalized rate, its speed, turn speed, first maximum of the rate |
| $P,g,w,J,D_{\rm stat}$ | III speed polynomial, $(1-x)P$, null factor (23), $a^4(1-x)$ at $a(0)=1$, stationarity polynomial |
| $x$ | squared normalized rate coordinate in polynomial tests (squared tanh in Table 5) |
| $K,q,\sigma_0,b_*$ | round shape numerator, denominator polynomial, rate scale, $\beta\sigma_0^2$ |
| `NWDS` | pointwise NEC, WEC, DEC, SEC in this order; 1 global pass, 0 some failure, ? unverified |

Numbers in brackets retain [the manuscript bibliography](frw-anec-classification.md#references); code uses local variables and the outside problem explicitly uses its own letters.

## 1. Reductions and attempted escapes

**Signs and rank.** I get $\Gamma^r_{ij}=\varepsilon H g_{ij}$, $R_{rirj}=-(X+Y)g_{ij}$, sectional coefficient $\varepsilon X$ in the fiber, mixed Ricci values $3\varepsilon(X+Y),\varepsilon(3X+Y)$. Thus $R=6\varepsilon U$ and the two mixed Hessian entries of $R$ are $-6U''$ and $-6HU'$. These give $H^{(1)}_{rr}=18\varepsilon(YU-2HU')$, $H^{(3)}_{rr}=-3\varepsilon X^2$, $H^{(3)}_{ll}=-2\varepsilon X R_{ll}$ for null $l$. In particular in cosmology

$$\rho=3[X-\beta X^2+\alpha(YU-2H\dot U)],\qquad N=-2Y+4\beta XY+2\alpha(2UY+\ddot U-H\dot U).$$

Using $\dot X=2HY$ gives $\dot\rho=-3HN$ including turns; do not divide by $H$ to infer a missing spatial equation on a static interval. The static mirror changes both effective coefficient signs; the normal pressure is not the energy density. Testing the separate tangential and normal pressures is necessary for DEC and SEC. The static N transfer does not transfer W. For the general Schouten argument a real repeated eigenvalue alone is insufficient: one needs the rank premise, or zero Euler. In the corrected mixed-matrix proof at L601, the difference of two rank-one parts has a common kernel of dimension at least two; this bounds the difference of scalar parts in a fixed smooth frame. No positivity of an indefinite norm is used. The pointwise problem in §6.3 is not a spacetime existence argument: substituting eigenvalues $x_0,x_0+j,x_0+k_0$ in the three transverse slots and writing $u=t_0-3x_0-j-k_0$ gives $u(6-u)/12+[j^2+k_0^2+(j-k_0)^2]/6$ at the indicated threshold. Keeping the strict smallness hypothesis matters.

**Coverage.** In (13), $L_0\ge0$ forces $\widetilde\alpha(3-\kappa_{\rm f})>0$; the gap to $\widetilde b_9$ is then strictly positive, so the seam cannot be filled by taking a limit at finite rate. The stated choices give slack. In (14) the $C_0=2K_0$ choice leaves the factors $\widetilde\beta+5\widetilde\alpha$ and $\widetilde\beta-\widetilde\alpha$, both positive with the prescribed orientation on the two missing nonzero lines. This proves neither a W statement for the same parameters nor a Cauchy-chart union. In the exported proof source I found W1, W2, W3 at Main 2636,2660,2673, A1/A2 at 4295/4323 and HW1/HW2 at 5983/6019; in particular W2 is **below** the negative seam, W3 is the negative pair, A2 the seam, A1 negative Euler alone. HW3 in the other union is not an additional conjunct of this target. U1 includes zero Euler; a density check at the center misses both the tail DEC failure and the off-center SEC test. The HW3 SEC transition and U4's approach to one from above should not be replaced by a central diagnostic. I did not independently isolate every HW3/U4 root.

**Flat quantifiers.** For zero box the forbidden crossing in $|H|<(2\beta)^{-1/2}$ at positive Euler traps the exterior sign toward an incomplete end. For nonpositive Euler simple monotonicity suffices. Constant nonzero $H$ shows why one complete half is inadequate. For the small-amplitude implication the Riccati cross term and the time and fiber bounds must both be kept: the $9/11$ coercive test is sufficient, not a sharp threshold. A bound just on the scalar trace is not the test. With $\beta\ge0$ the separate $F$ argument overlaps it. For the flat monotone kernel I recover

$$\Omega'=a^{-3}(-N-6H^2+4(\beta+9\alpha)H^4).$$

At equality on the seam the quadratic term still forces rigidity if $\Omega$ is constant. $H=-t^3$ has $Y\le0$ but $N(0)=-12$ at $(1,-9)$; both affine lengths are finite. It disproves the weakened sign premise for monotonicity, **not** Theorem 3 or a complete two-end result.

The difficult step is going from a strictly signed tail to incompleteness, not this derivative. Reversing time gives the negative tail with a fixed margin. On the positive-box expanding branch the lower bound on the third derivative of $a^3$ by a positive multiple of $(a^3)^2$ gives summable doubling times. On the contracting branch one needs the upcrossing/local-minimum selection for $-H$, then the increasing density and its nonpositive upper limit; the resulting derivative bound on $(-H)'-3H^2/2$ excludes an infinite positive tail. For negative box, a finite limiting Lyapunov quantity allows translated $L^2$ control; the divergent case needs the rescaled clock, not convergence in cosmic time. I checked the roles of the $-4pE/3$ damping term, the positive-excursion fourth-power bound and the zero internal boundary term for the log ratio. A sequence of low unit gains would force the nonzero constant drift in the weak derivative while the translated velocity vanishes. Alternating large/small gains cannot remove the exponential affine loss if each block pays the stated bound. These are analytical end arguments, not part of kernel II. With W the extra density bound excludes the large-$|H|$ branch by a quadratic escape trap. The flat regions in L7 distinguish **all** N laws from W/DEC; a negative average for one nonstatic witness suffices for each converse. No vacuum-only converse at arbitrary signs or sharp non-power infimum follows.

**Closed and open attacks.** The line condition on complete round slices bounds conformal duration by $\pi$: a longer interval contains a segment admitting a shorter spatial arc and hence a timelike shortcut. Equality is permitted with endpoints absent. The completion of the square in (27) needs the shifted flux at *both* ends; bounded $X$ controls $|v'|$ and $v$ for $v=1/a$, giving the normalized end shift $v/(2\sqrt{S_X})$, not division by $S_X$. I retain the interior $17/6$, $51/2$ comparisons only with their strictness and boundary hypotheses. The positive-$C_\star$ half-floor result does not extend by continuity to arbitrary $C_\star\le0$. The fixed-profile claim L894 passes: bounded Euler subsequence would require $X$ constant on an open $Y>0$ set, hence $H=0$ there, impossible; unbounded Euler subsequence gives $-2X\ge0$. This says nothing against a varying family. In open FRW at zero box and negative Euler the exceptional regime forces a bounded scale ($a\le\sqrt{2|\beta|}$ in the trapped branch); with finite null integral the required infinite affine ends cannot both survive there. The static exception with negative divergent average is not finite ANEC. I find no basis to shrink the all-FRW open intervals at L1092–93 from these arguments.

## 2. Loaded branch and scales

I tested loss of monotonicity after the first turn and the singular limit $d\downarrow0$. The positive connected rising piece, *first* upcrossing and then speed choice matter. On this piece $p_A^2=d^2+K_A^2 V_A-6y_A\int_0^{y_A}p_A(z)\,dz$ with $V_A(y)=y^2-y^4/3$. The integrating constant is fixed by the regular constraint, not an arbitrary solution of the differentiated equation. Later visits to the same rate have smaller speed magnitude by dissipation. The small-load inner barrier near $d/K_A$ compared with energy already lost by rate one prevents a return through zero. The unloaded unstable branch takes infinite past time; initializing at the zero jet is not that branch. The fixed-$K_A$ infimum comparison cannot be deduced merely from a shared asymptotic series.

For $0<d\le1/32$, $K_A$ sufficiently large, the lower loss estimate through $y_A^2=3-36/K_A$ and a negative limiting derivative of $p_A^2/K_A^2$ on the terminal strip give a genuine finite first stop below $\sqrt3$. Using $|p_A|\le K_A$ and evaluating once at the stop yields $-5-2/K_A-17/K_A^2\le\inf F\le-5+72/K_A$. At rate $1/2$ the constraint gives $\dot p_A\ge3K_A^2/16-3K_A/2-d^2$ in normalized time. At the first speed maximum, in $[1,7/5]$, $-\ddot p_A/\|p_A\|_\infty=K_A^2(2y_A^2-1)+6\|p_A\|_\infty$. Thus both displayed finite lower tests at L1076 follow.

The nonuniform endpoint in the next expansion is harmless: extend the first-rise integrals only up to the stop, bound the omitted unperturbed area by $O(K_A^{-3/2})$, and use the integrable majorant proportional to $(1-y_A^2/3)^{-1/2}$ for the negative part of the scaled difference. With $y_A=\sqrt3\sin\theta$ my first correction is $-3\sqrt3\int_0^{\pi/2}(1-\cos^3\theta)d\theta=\sqrt3(2-3\pi/2)$. Substitution in the stop identity gives

$$M_A^2=3-6\sqrt3/K_A+(27\pi-54+d^2)/K_A^2+o(K_A^{-2}).$$

In $F=1-2y_A^2-(2p_A+4y_A^2)/K_A^2$ improving upon the stop costs a distance $O(K_A^{-2})$ since the speed is at most a constant times $K_A\sqrt{M_A-y_A}$. There $p_A^2=2\sqrt3 K_A^2(M_A-y_A)+o(1)$; the correction $2p_A^2-2p_A$ reaches $-1/2$, not zero. This reproduces $191/2-54\pi-2d^2$ in L685. No uniform ordering of exponentially close loads follows. The short-time first derivative envelopes have absolute maximum $\sqrt3$, approached at the stop, while the speed norm divided by $K_A$ tends to $\sqrt3/2$. Maximizing $(1-2z)^2z(1-z/3)$ on $[0,3]$ gives $z=(5+\sqrt{19})/4$. The limits $D_1/K_A\to2$, $D_2/K_A^2\to3.048852971\ldots$ exclude even short-scale slowness. No analogous asymptotic for arbitrary competitors established.

## 3. Independent finite comparisons

**Speed III, L638.** I used the degree-20 polynomial data, not any search or proof code. In dimensionless units $x=H^2/h^2$, $\dot H/h^2=g$, $L=\alpha h^2$, $B=\beta h^2$. Substituting directly into §1,

$$N/(2h^2)=g w,\quad w=-1+2Bx+L[6g+6xg'+2gg'+2x(g^2)''],\quad J'/J=S/P,\quad S=(2-P)/(1-x).$$

The ppm tolerance is the minimum of $1.5\cdot10^6 JP w$; $D_{\rm stat}=(Pw)'+Sw$ has its sign of derivative. In §8 the integer Bernstein controls are scaled by degree factorial. Halving multiplies both children's scale by $2^{\rm degree}$. Prune only boxes of strict common sign, exclude boundary roots, require exactly one variation in every remaining depth-22 cell; endpoints are separate candidates. Both pairs give **14** interior simple roots. The best cells are 3429329 and 3429325 (zero-based); next lower bounds for the factor without $J$ exceed 51 and 22. On 64 cells $1.74<P<2.26$, $|S|<12.15$, and integrating the cellwise lower estimates gives $\log J>-.372$ everywhere, so $J>.6$ suffices to discard other candidates. The display of integer quotients truncates toward zero by less than $10^{-12}$; the comparisons use slack larger than that.

For each winning midpoint I integrate the polynomial $\frac S2\sum_{i=0}^{14}(1-P/2)^i$ exactly before converting. The truncation error is at most $12.15(.13)^{15}/1.74$, and the cell shift at most $7/2^{23}$. Thus the printed midpoint log plus or minus $10^{-6}$ is conservative. The exponentials below are floating diagnostics; to enclose them on this range one can use the series through degree 9 with remainder below $2(.09)^{10}/10!$, far below the rounding margins. I obtain the two windows $(19.01275,19.01280)$ and $(.1672234,.1672242)$, **not** 19 ppm for the stricter pair. The latter also passes the amplitude upper test $2.47975$, positive density and DEC, but $F$ decreases to $-.76230742$ and the center alone gives $D_2^{(\alpha)}>1.144291$.

At exact transfer contact $N_{\rm rem}$ is proportional to $(1-x)(JPw-\min JPw)/J$. A regular canonical turning scalar with a smooth potential must have $N_{\rm rem}'''=-9H N_{\rm rem}''$ in cosmic time (differentiate the scalar equation at zero velocity). Using $dx/d(ht)=2\sqrt{x}g$ on the outgoing side and $D_{\rm stat}=0$ reduces this to vanishing of

$$2xgD_{\rm stat}''+(5x-4xP+3g+6xg')D_{\rm stat}'.$$

The two winning-cell enclosures lie respectively in $(575.00,575.02)$ and $(574.96,574.99)$, with strictly positive stationarity slope. NEC at the limiting transfer does not give smooth scalar continuation. This is a local obstruction, not a claim about arbitrary actions or other profiles.

**Finite round rows, L831–917.** I obtained these directly with $s=1-x$, $J_q=q-2sq'$, $H/\sigma_0=\sqrt x J_q/q$ on the positive half. Multiply $X,Y,U$ in units $\sigma_0^2$ by $K^2q^2$; the scaled $X$ is $K^2xJ_q^2+sq^4$, the scaled $Y$ is $s[K^2(J_qq+2x(J_q'q-J_qq'))-q^4]$. The numerator derivative operator for a $q^2$ denominator is $T(Z)=qZ'-2q'Z$. For scaled quantities the box column over $(K^2q^2)^2$ has numerator $4[UY+K^2s(1-4x)qT(U)+2K^2xs^2T(T(U))]$. This recovers the residual combination $-2Y-u_*h_Q+b_*j_Q$ with denominators restored. The two half-integer coefficients require an integer scale of 200000, not premature division by two.

The endpoint tests in §8 check the common $\rho/\sigma_0^2>1.9$, $(2\rho-N)/\sigma_0^2>3$ and strict positive tolerance; the SEC failure follows at the continuous limit $x=1$ and hence nearby. They also check both bands of L909–910 including $|Y|\le Y(0)$, using $x=169/2500,0$ for derivative lower probes, and the **normal** eigenvalue at zero for the amplitude lower test. Common witnesses for the upper bound on $\inf F$ and lower bound on $\sup 2\beta X$ are respectively $(235,0),(144,21),(105,126),(233,120),(26,123)$ in thousandths, Table 5 order. These work before coefficient interpolation; the extremizer need not interpolate. Result:

| Band | Amplitude | $\inf F$ | $D_1$ | $D_2$ |
|---|---|---|---|---|
| $[10,28]$ | $(1.8,2.1]$ | $[.0065,.04)$ | $(1.29,1.40]$ | $(3.86,4.28]$ |
| $[7,10]$ | $(2,2.3]$ | $[.01,.09)$ | $(1.24,1.33]$ | $(3.76,4.15]$ |

I reproduce all ten relative floors and the absolute $[.000804,.002854]$ enclosure using the stronger thresholds 804467 and 2853625 in billionths. For the interior maximum on row 2 the **relative** affine weight gives a lower witness at .7381 for 8875 ppm. At 8876 the two probe-value lines in weight at $x=0,.10565$ have disjoint nonnegative intervals (cross multiply their opposite endpoint signs). Hence the interior effect is real; the minimum of affine functions does not generally attain its maximum at a vertex. This is not a DEC transfer. I did not regenerate the continuous A03i search, all its subdivisions or the asymptotic radiation coefficient. Solving its stated floor polynomial at $499/[1000(\varrho-2)]$ puts the cutoff between 455.016 and 455.017, inclusive at equality for this recipe only. Degenerating box length is not active slowness; sampled rates at one deformation are not a uniform bound.

**Five-shape hull, L1039–47.** In §8 I instead form multivariate polynomials in the five barycentric weights, packing exponent vectors in base 20 (maximum degree 16). At $.01$ and $.31$ or $.40$ all 495 degree-eight controls for the first box coefficient and the negated second are positive. With columns $H,Y_Q,J_Q,C$ denoting cleared $h_Q,g_Q,j_Q,1$, respectively, let $[H,Z]=H_1Z_2-H_2Z_1$. There are 4845 positive degree-16 coefficients each for $[H,Y_Q],[H,J_Q],[H,C]$. Coefficientwise ratio minima rounded down in units $10^{-10}$ are printed below. Dividing corresponding coefficients cancels the multinomial basis factors. This covers vertices and faces, **not** just blends in a sample. The weights $(-h_Q(x_2),h_Q(x_1))$ annihilate each box column. Thus for the entire hull the sum has a deficit $>.04828$ and the field independently a deficit $>.203 b_*$ at one of the probes when $b_*>0$, without presupposing residual NEC. The ratio requires $b_*>.19829$ even for residual NEC. These are lower, not sharp, tests. At zero Euler a zero assigned field is an immediate counterexample to a broader field claim. A matched radiation redistribution preserves the sum but can alter the field test.

## 4. Geometry, signs and units

* For full FRW the projection of a causal curve with a finite cosmic endpoint is Cauchy by $|d\ell/dt|\le1/a$. Complete slices then force an endpoint. Null affine length is proportional to $\int a\,dt$; for timelike geodesics use $\int dt/\sqrt{1+p^2/a^2}$ with conserved spatial momentum magnitude $p$. A global positive lower bound on $a$ suffices for both, not merely a coordinate ranging over $\mathbb R$. For the five round rows the full sphere keeps the negative line: every segment has angular length less than $\pi$, equal to sphere distance. The full metric is GH, causally geodesically complete and $C^0$-inextendible by [48]. On the open hemisphere, other rays hit the missing equator at finite affine length and diamonds can escape. Its single certified line is not a proof of GH, all-null completeness, or inextendibility. The full sphere is not that single chart. The flat exponential patch has a regular de Sitter extension and an incomplete past. A selected line integral alone implies none of these extension conclusions.
* The wall conformal change preserves causal order on its actual image. The Poincaré chart is not the complete universal AdS fiber. A normal ray with fixed transverse coordinates remains minimizing in the product conformal metric on unwrapped time; a shortcut would project to less time than its normal displacement. Completing a fiber is not a Cauchy-chart proof. Neither a periodic time quotient nor an untested larger domain is admissible by notation. For §3.3 the cut retains entire Minkowski diamonds; on the axis $u=C_Pv_P(1-v_P)$ gives the negative integral $-2C_P^2/3$ and both affine divergences. I checked why a strictly positive first-order horizon term is needed against quadratic loss and why estimates in a degenerating link frame must pair the growing components with the vanishing factor. The axis alone is not a transverse W proof. Neither the larger product nor an optimal aperture is established by the scalar corner root. The related A02 spacelike cut is a **proper open image**, not a proper map; pushing through a regular cut does not preserve the residual inequality by fiat. A selected complete line, extension of every null initial datum, Cauchy time, and maximality remain separate questions (also for R22).
* The open vacuum turn equation $(1+r_{\rm op})U_s^2=U_s+p_s^2+d_\Lambda$ and completing the square give the negative coupling bound of L1084. At a tuned turn a local minimum of $Y$ is not its norm. Do not use the sample $(1.132,3.487)$ as a certified global bound. The prescribed/displaced global pair remains unknown; the pointwise failure and amplitude obstruction are enough. The turn and Taylor/parity results are analytical, not a corollary of a root for the entire negative quadrant. Isotropy is additional to homogeneity.

**Stress audit.** I get the following grouping of the local tests using $N,\rho,2\rho-N,3N-2\rho$ for isotropic matter and separate normal/tangent tests on walls. Negative total null average implies some total NEC failure, not by itself failure of the local term. On a negative-total probe with residual NEC, subtraction gives the latter failure. A zero tensor passes all four; for $-\Lambda g$ the code is 1110 for positive $\Lambda$, 1111 at zero, 1001 for negative $\Lambda$.

| Cases | $G$ | $D$ | $Q$ |
|---|---|---|---|
| Minkowski | 1111 | 1111 | 1111 |
| de Sitter with rate $h$ | 1110 | vacuum sign $1-\beta h^2$ | vacuum sign $\beta$ |
| $H=-t^3$ at $(1,-9)$ | 1100 | 0000 | 0000 |
| Family A; radiation power | 0000 | 1111 | 0000 |
| Small loads; strict III; closed finite rows; tuned positive vacuum; listed constant-residual positive examples | 0000 | 1110 | 0000 |
| U1 | 0000 | 1100 or 1101 by full SEC threshold | 0000 |
| G3; round W recipe | 0000 | 1110 | 0000 |
| HW3 | 0000 | 1111 or 1110 by SEC threshold | 0000 |
| Round N recipe; static mirror | 0000 | 1001 | 0000 |
| U4; narrow product, respectively | 0000 | 1000; 1101 | 0000 |
| General strict recipe | 0000 | 1??? until the separate §3.1 tests | 0000 |
| Untested hull member, positive Euler | 0000 | ???? | 0000 |

For the hull $Q_q,\mathcal M$ are each 0000 under the stated split and $Q-Q_q$ is 0000 unless zero (1111). Outside a specified assignment, $Q_q$ and $\mathcal M$ are ????; no rule for $Q$ alone can replace their tests. The mirror, product, HW3 and continuous-tail classifications retain the analytical qualifications of Table 6; I did not independently certify every inequality in them. Strict $N>0$ permits a profile-dependent canonical residual scalar via $\dot\phi=\sqrt N$, $V=\rho-N/2$ in absorbed units. A double zero is not enough (§3). No prescribed universal matter or Hadamard source is inferred.

**Scale checks.** With $\hbar=c=1$, $\ell_P^2=G_N$, geometric stress is physical stress times $8\pi G_N$. In $\ell_P^2/(360\pi)$ units the scalar, Majorana and vector pairs are $(1,1),(3,11/2),(\chi_{\rm vec},62)$, Dirac twice Majorana. $\chi_{\rm vec}=12$ or $-18$ is a box convention. A full $+\kappa I_2$ shifts $\alpha$ by $-96\pi G_N\kappa$, half the coefficient gives half the shift; $+12\to-18$ costs $+1/(1152\pi^2)$ per vector in the action if uncompensated. Moving a term and changing the net theory are different operations. At 18 scalars plus one lower-convention vector the pair is $(0,80)$, no finite ratio. A lone lower-convention vector has $\beta+9\alpha=-100$ in these units; at $h\ell_P=10^{-3}$ closed de Sitter has amplitude $216\cdot10^{-6}/(360\pi)$, $F=1-52\cdot10^{-6}/(360\pi)$ and zero derivative pair. Conversely the upper-convention vector vacuum example has $\alpha C_0=3/25$, $C_0\ell_P^2=18\pi/5$, amplitude $93/50$, $\inf f=13/25$ but $\inf F=-18/25$ and $D_2=31/25$. Equal Euler weight after replacing a vector by 62 scalars does not fix the box or the state constant.

No listed negative-average family here establishes survival of **both** small amplitude and slow variation: the slow flat powers trade one for the other; the non-power and strict III improvements still fail both; positive F alone on the round rows is insufficient. At the radiation power the amplitude is 6 and $D_2=2$; the shorter test equal to one is not zero. At the static/open controls one must distinguish finite from divergent averages. Undefined norms or absence of a distinguished FRW rate for the cut products are not passes. Small nonsymmetric examples without the derivative condition cannot decide the general joint question.

## 5. Formal record and primary checks

**Static public evidence.** I retrieved files from the public [ac594619384a5e967345031d24b2ecf6b5ba4809 proof snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) and compared the [earlier 8c403a4e258fbed3b7d139e198120925b7c16d23 snapshot](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs). For the 21 B.1 projects plus corner-cert, 186/186 receipt-listed file hashes matched, including split proof sources, Challenge and Main. I checked the hash pairs in the text and requested names against targets and proof exports, not just a declaration in a statement file. All 22 current summaries report a matched build sidecar. At the earlier pin bag, mirror and corner-cert receipt lookups returned 404; wide2, m2gh-wedge, corner-nec-gh and m2gh-dswave did not yet expose both acceptances there. Do not conflate snapshots.

Toolchain Lean v4.35.0; Lake `autoImplicit=false` on both sides; the input tag alone is not the resolved Mathlib commit `56a005855ea17e0b0958f73ec801ae140b0a1679`. I found the same nine revision pins across the exported manifests (see the list at L1138), not a justification to delete the tag-versus-resolved warning. Comparator configuration targets Challenge against Main with nanoda enabled and `Classical.choice`, `Quot.sound`, `propext` allowed. A target with `sorry` is not its proof. The 45 recorded zero exits (plain and paranoid, effective-coupling has a second paranoid result) in start order are

`57 58 60 67 71 79 82 85 90 91 92 93 98 110 112 120 121 123 128 139 140 141 142 146 148 150 152 155 160 161 164 166 167 170 171 176 184 185 186 188 190 352 355 374 376`.

This is **not** revision history. In particular failed attempt 177 is not a new comparator receipt replacing 155/161. I did not download or run executable evidence or a prover. The export does not establish the entire chronological sequence of attempted and accepted edits, raw warnings, private runs, search traces, transitive build inputs and independent clean replay. Those missing parts are **internal-only, not replayable here**. The appendix's metric derivatives (including derivative of inverse metric), Ricci and conservation tests and transverse probes can be inspected, but cut-region samples are not a uniform proof. Require a runnable reduction and all domain/interval/tail checks for each family claimed as reproduced. The checks in §8 close just their stated subproblems.

Selected definition-level comparisons (paths relative to the current snapshot above, `anec-` prefix, `Challenge.lean` unless noted):

* `m2gh-open` L50–64,108–126,158–192,209–265: the sign and coordinate conventions, smooth Lorentzian time-oriented chart, tensor and all-component field equation, global residual distinction, nonzero all-real affine velocity, AC competitor test, integrability rather than a default integral, and coordinate-endpoint Cauchy criterion matter. One conformal representation is not an atlas theorem. `m2-globally-hyperbolic` L296–306: a negative infinite version is not a finite integrable counterexample.
* `small-curvature` L229–240 and `effective-coupling` L239–246 use the indicated real-eigenvalue and pointwise rank tests, not a component/operator bound for arbitrary Lorentz boosts. `frw-rigidity-kernels` L10–61: I has whole-axis jets and conditional signs; II has global NEC and a monotone identity, not its analytic end closure. `m2-gh-6/7` require the zero end limits; no automatic transfer from the scalar statements to every complete metric.
* `effective-coupling-wide2` L274–281 and the static version: distinguish W vs N and strict sign from the numerical floor or DEC. `m2gh-u3-all` L266–282 gives a negative-quadrant chart with a nonnegative cosmological constant, not uniqueness, the new displaced family or all of §5.2. `m2gh-wedge` L265–275 and `wedge-bag` L270–279 do not have interchangeable Cauchy/all-initial-data hypotheses. `corner-cert` L23–58 contains discriminant/pressure, horizon coefficient, model polynomial and axis integral/divergence clauses; it does not certify the whole narrow-domain W metric.

**Primary text.** These are spot comparisons at the actual cited passages, not abstract matches. I use the editions linked below. A later paper's bibliography or a companion's account is not a substitute for an unchecked original.

* [6, Thm 1, (3.3)–(3.5)](https://arxiv.org/pdf/2605.18965v2) assumes $C^2$ positive whole-axis, complete slices and null completeness, flat/open. The independent-endpoint conclusion permits $-\infty$ and is about Einstein ANEC, not the residual. [48, Thm 1](https://arxiv.org/pdf/1704.00353v4) requires smooth time-oriented GH and timelike geodesic completeness, not one line. [49, Thm 1.1](https://arxiv.org/pdf/gr-qc/0401112) supplies the temporal splitting, not the spatial topology. [43, Thms 1.2,4.1](https://arxiv.org/pdf/gr-qc/0703131v1) uses asymptotic de Sitter, endpoints, Einstein vacuum or A–D and GH; [44, Thms 1–2](https://arxiv.org/pdf/2106.09037v1) concerns conformal changes of zero-null-curvature backgrounds under boundedness/completeness conditions. Neither directly proves these residual rigidity results.
* [40, Thm 1.6(i), paragraph following, Lemma 4.2 (4.7), proof before (5.4)](https://arxiv.org/pdf/1707.09058v2): the printed finite $n<N<\infty$ clause and the proof's weighted-completeness usage should not be collapsed into a claim that this extra hypothesis is printed there. [50, Thm 3.1(i), (3.8)–(3.10)](https://arxiv.org/pdf/2510.26675v1) instead has the positive-excess case, ordinary affine parameter, support estimate $-3/r$ for excess one in dimension four. At zero Euler and global $f>0$, the log substitution cancels the gradient square for that excess; a sign imposed only on one geodesic does not license a global splitting theorem.
* [11, (3.6)–(3.8)](https://arxiv.org/pdf/0712.2786v3) and [12, (2.6)–(2.9)](https://arxiv.org/pdf/hep-th/0010232v4): Majorana versus Dirac and the box-scheme distinction matter. [21, (2.9a)–(2.12)](https://arxiv.org/pdf/1607.01699v5) has minus inverse-metric variation and a **half** square coefficient. [25, (2.13a,b), (4.1)–(4.3b)](https://arxiv.org/pdf/2308.11040v1) agrees on the first tensor but reverses the third; keep the closed radiation split. [29, (28)–(35)](https://arxiv.org/pdf/0910.5925v2) has real-scalar $\beta_{\rm UO}=-1/(5760\pi^2)$, $\gamma_{\rm UO}=-2\beta_{\rm UO}$, opposite algebraic tensor and a null-projection/integration step. Do not delete that derivative pointwise. [30, (10)–(15a)](https://arxiv.org/pdf/0708.0411v2) uses $R=-6H^2(1-q_{\rm dec})$; an effective-fluid test is not automatically a residual test here.
* [19, p. 2695, lower correction to (3.3)](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2): the corrected lower endpoint is the beginning of the universe, retracting the two finite-probability statements but not the time-symmetric bounce observation. I used extracted text; the comparison glyphs in the ratio are **not** independently verified here. [26, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) selects a Taylor branch, not every solution of a higher-order law.
* I checked the facsimile of [27, p. 1954 (3)–(9)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) and [pp. 1957–58 (30)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6). The expanded first tensor, sign attached to inverse variation, missing factor two needed for trace cancellation in (4), and opposite trace of (5) justify working from (9). Its bracket reduces to $2H\dot U-YU$, giving $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$. In (39) the mixed lapse term really is printed with power **three**, rather than four from squaring the properly reparametrized acceleration. The difference is $O((N_{\rm lapse}-1)\dot N_{\rm lapse})$ and does not change first variation at unit lapse. Dropping the lapse derivative before variation would. [28 preprint, (3.8),(3.12),(3.14)](https://arxiv.org/pdf/gr-qc/9211002) divides away from a turn and has the minus/plus distinction between the last two equations. Journal text unchecked. No finite-lapse or all-branch equivalence follows.
* [46, (24)–(26)](https://arxiv.org/pdf/0809.0005) treats a wall exterior with a state-dependent term and its own Planck scale. [47, (12),(16)](https://arxiv.org/pdf/1211.4628) has a reduced warp equation for a non-anomalous matter difference and an Euler normalization of its own. Matching after removal of the box term does not establish identical absolute stress assignments or a mistake in that work. [51, pp. 3–4 (6)–(9)](https://arxiv.org/pdf/gr-qc/0505103v1) gives the logistic case via $K_3=\beta$, $-6K_1=\alpha$, $K_1=-2K_3/27$ retaining the numerator constant before translation. [56, (19)–(21), Thm 1(i)–(iii)](https://arxiv.org/pdf/2112.15050v2) is an interval initial-value comparison in the relevant $k_2=0,k_1\ne0$ case; propagation presupposes the initial constraint/state, not two global affine ends.
* [53, (23)–(24)](https://arxiv.org/pdf/2007.14311v2) specializes the ground two-point function at $m^2a^2+6\xi=1$. [54, Prop. 3.1 (92)–(97),(114)–(118)](https://arxiv.org/pdf/2612.37425v1) assumes closed $C^4$ FLRW and a sufficiently regular homogeneous **and isotropic** conformal scalar state, with a radiation integration constant. [57, Lemmas 2.1,2.3,2.4 and Props. 3.1–2](https://arxiv.org/pdf/0806.0803v2) distinguish field weight one from test weight three and transport the commutator and wavefront condition on the appropriate image. This permits the restricted comparison, not automatic vanishing of a radiation constant on an arbitrary quotient or global state realization.

I leave [8], [13]–[18], [20], other editions including the journal of [28], uninspected equations, and the remaining historical/priority comparisons unchecked. In particular no certification of every Anderson correction, state subtraction, massive-field extension or action prescription.

## 6. Individual dispositions

* **R23v8M1/P1** addressed: the independent field column now survives without residual NEC, subject to the radiation and positive Euler restrictions (§3). **M2/E1** addressed: L675–693,1076 supply the finite estimates and the stronger expansion (§2). **M3** addressed on each requested detail: L638 now reaches L841 for the III obstruction; L601 uses mixed matrices; L982 identifies cosmic $\tau_s$ for that derivative; $d_{\rm ang}$ vs $d$ and $\xi_E$ vs $a_E$ are separated. See distinct v9M1. **P2** substantially repaired for [19], [26]–[28] with the remaining edition checks above. **P4** both fixes present (L1011 zero axis, L1061 weakened test only). **M4/M5/P3** still open as v9M3–4.
* **R23v8E2** [Dec 31 15:00 L225](../../logs/20261231T150003Z.md#L225) and [16:00 L170](../../logs/20261231T160003Z.md#L170): R12 v8 `a5dc24e9` including §§4.4–5,6.1,6.5–6.6, all nine links; reverse identification historical. **E3** [21:00 L208](../../logs/20261231T210003Z.md#L208) R22 v7 `be06095d` bag. **E4** [22:00 L142](../../logs/20261231T220003Z.md#L142) R19 v8 `a92111a0`. **E5** [Jan 1 00:00 L110](../../logs/20270101T000003Z.md#L110) R16 v8 `cfa9410d`. **E6** [02:00 L164](../../logs/20270101T020003Z.md#L164) R14 v8 `433293c8`. **E7** [02:00 L281](../../logs/20270101T020003Z.md#L281) and [03:00 L108](../../logs/20270101T030003Z.md#L108) III range repaired. **E8** [04:00 L214](../../logs/20270101T040003Z.md#L214) R24 v8 `cbb01ab8`. **E9** [05:00 L171](../../logs/20270101T050003Z.md#L171) R13 v8 `2a9181dc`. Together with R20 v9 `3c3deef7` these are structurally addressed. All eight current local companion files differ from the historical digests L1144–51; they are not valid byte substitutes. I checked pin references, not remote companion manuscript bodies. Historical byte verification remains open.
* **v7M1/M2, A01q.4** retained: upcrossing and ordered low-load comparison, flat two ends, zero-box integral scope, U1 normal/tangential and HW3 attribution. **v7P1/E1/E3/E11** handled by versioned references above. **P2/E2/E4** sign probes strengthened; no sharper optimizer or all-list floor imported. **P3** conditional scalar transfer only. **E5** corrected end scale. **E6** zero-Euler scalaron comparison requires fixed trace, not stability. **E7/E8** bag version and sign distinction retained. **E9/E10** short length and hypothesis columns retained. **E12/E13** local vs global and III scope pass. **E14/E15** method limits and open-turn/extension qualifications retained. **M3/M4/P4** partial as v9M3–4. The v2–6 issues grouped at [closeout L306–338](../../logs/20261231T140003Z.md#L306-L338) on the chart union, chain rule, scheme, frame signs, transfer, first visits, seam, ends, floor, static recipe, root scopes and sampled extrema remain resolved **only within the qualifications above**. I do not treat the prior search, analytical tail, failed runs or citation ledger as replayed.
* **R23a/b/b.1/c/d, R1–9, S10a–e/.1–10.** One classification and shared lemma preferable (R7); chart/full sphere and cuts differentiated (R4,R6); scales and residual signs present (R2,R5); R3 general simultaneous bound unresolved; R9 no propulsion interpretation. R1 partial, R8 open, notation partial. S10.4/.5 remain replay and human gates, not textual fixes.
* **R10a–d/S01a–d/.1–7:** reduced equation, scheme, explicit cover and strict recipe signs addressed; archival evidence partial. **R11a–c/S02a–d/.1–7:** scalar sign, proper open image and derivative normalization retained; sharp aperture and universal extension unproved. **R12a–e/S03a–e/.1–7:** mirror sign, round endpoints, floors and field tests addressed; replay open. **R13a–e/b.1, A04-P5, S04a–d/.1–6:** isotropy, analytic Taylor labels, coupling/turn and global limitations retained; literature and best rates not closed. **R14a–c/a.1, S08a–e/.1–8:** both ends, overlap, monotone kernel, weighted vs ordinary and novelty caution retained. **R16a–f, R19a–f/a.1:** separate receipts from audits, conditional vs global, range and two-end caveats retained; R16a/R19e partial and R19f open. **R20/R22/R24:** scope comparisons only, no transfer of certificates. **R15/S05, R17, R18 and other-track requests** not adjudicated by this synthesis. **S11a/a.1,b/b.1–4 including b.2a–e** partial as §5. **S12a** this digest and role only; **S12b** independent replay outstanding; **S12c** human assessment outstanding.

## 7. Separate check outside R23 — A15.17ah–aj

This is **not** a condition on the classification. I hashed exactly the first 12465 bytes of [the Jan 1 06:00 log](../../logs/20270101T060003Z.md#L7-L52) to `3cc28ce124069f5e74a527571e9542ede2ea15818358c49bc730dfba554c8414`. I tested the scalar optimization, not a converse for general states.

Use the log's local notation only here: $0<r<1$, $0<\bar\beta\le2(1-r)$, $a=\sqrt{(1+r)/(3-r)}$ a frequency, $D=4/(1+r)$ a constant, $b=8(\bar\beta+r)/[(1+r)(3-r)]$, $A=Da^2/b$, $0<v\le w\le1$. The premise is a smooth, real symmetric, positive, spatially invariant bisolution **increment**, carrying the entire negative radiation relative to the fixed reference, with the prescribed decay. It does not follow for an arbitrary difference of states. For the supplied variance inequalities $V\ge(T+L)/w^2$, $V''=4T+2L$, $V'^2\le4VT$ with $L>0$ the load, reflection about the center preserves the restrictions. Outwards from the reflected minimum $[(V'^2+4LV)/V^2]'=2V'(VV''-V'^2-2LV)/V^3\ge0$. Integration gives $V(x)\ge L\cosh^2(vx)/v^2$ for $v^2=L/V(0)\le w^2$. The centered saturating spatial factor is $\sinh(vR)/(v\sinh R)$, consistent with the complementary parameter in [58, §3.2 pp. 10–11 (9)](https://arxiv.org/pdf/1304.5645v1). I condition the application on the stated spatial minor, decay and realization assumptions; no general uniqueness theorem for unspecified reference states.

**ah.** For $t=v/a$, $z=ax$, $y=tz$ the maximand after removing $b/a^2$ is $\cos^2 z[A+\cosh^2(tz)/t^2]$. Comparison with zero gives precisely $A\ge C(t)=\sup_z[(\sinh(tz)/\tan z)^2-1]/t^2$. It is strictly increasing (uniform contribution from $-1/t^2$). At $t^2\le2$ compare growth at equal heights, $1+h^2\ge\sqrt{1+t^2h^2}$, to get the limiting center value $1-1/t^2$. Above this, the tie maximizer solves $t\sin(2z)=2\tanh(tz)$. The derivative of the difference changes sign once: on $0<z<\pi/4$ the sign is that of $\cos(2z)\cosh^2(tz)-1$, whose log derivative divided by $2z$ decreases from $t^2-2$ to negative infinity. Beyond $\pi/4$ it is strictly decreasing as a difference. This gives one positive tie and $y_c=tz_c$ increasing (at fixed $z$ the term $\tanh(tz)/t$ decreases).

**ai.** Interior radial derivative has sign $G_t(y)-At^2$, with $G_t=t\sinh y\cosh y\cot(y/t)-\cosh^2 y$. Its derivative has sign $t\sin q_0/(2-\cos q_0)-\tanh(tq_0)$, $q_0=2y/t$. The derivative of this difference is negative after $\pi/3$. Before it, log differentiation of the ratio of the two positive slopes and division by $2q_0$ gives $t\tanh(tq_0)/q_0-4p/[q_0(1-9p^4)]$ with $p=\tan(q_0/2)$. The first term decreases, the subtracted positive term increases, proving the asserted monotone or single-hump structure. There is at most one positive maximum competing with the center, not necessarily only one stationary point.

**aj.** The envelope is strictly convex in frequency: use an active, non-edge radius at the interpolated frequency and strict log convexity of $\cosh^2(vx)/v^2$. It diverges at zero. Partial frequency slope has sign $y\tanh y-1$. For $y_0\tanh y_0=1$ and $y_c(t_0)=y_0$, $J_0(t)=G_t(y_0)/t^2$ increases on $t>2y_0/\pi$ by monotonicity of $z\cot z$ and $-1/t^2$. Below $A_0=C(t_0)$, solve $J_0(t)=A$ on that interval up to $t_0$. The essential sign check is $J_0(t)<C(t)$ before $t_0$: at the center tie the positive maximizing radius has $y_c<y_0$, hence $G_t(y_0)<t^2 C(t)$ on the descending branch; when $t^2\le2$ use decreasing $G_t$ directly. Thus the zero-slope candidate is active. At and above $A_0$ solve $C(t)=A$; the two active slopes bracket zero. Clip the unique unconstrained minimizer by $w$. This supports the rule under its premises. At $w=1$ my floating values agree for the two interior frequencies and the clipped example. The second has equal center and off-center maxima; a grid returning only the center would miss a tie. The third reaches loss $6.44224\ldots>6.375$ near .75427, so center-only optimization fails. These numbers are not interval bounds or results on the full class of physical states.

## 8. Independent runnable calculation

I wrote and ran the following from scratch in isolated JS evaluation (Bun 1.5.0), with only the stated polynomial coefficients and parameter values as data. No manuscript, log or repository script was executed. Save the block as `review.js` and run `bun review.js`; no imports or files required. Integer controls use BigInt. `check` allows early pruning by strict positivity. `lim` is a decimal display with the truncation allowance of §3. The logarithm integral is rational; exponentials and §7's bisection and independent radius scan are floating diagnostics. The last scalar is the §2 derivative limit. The 31 and 40 rows print the three hull floors scaled by $10^{10}$. The printed SEC check is **failure** at the end, not passage. First superseded scratch trials had a duplicated normalization, wrong residual signs and a half-integer truncation in my local calculation; the code here uses the reduction above and the output is from this block.

```js
const P=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102].map(BigInt)
const B=BigInt,u=1000000n,c=100000000n,x=[0n,1n], one=[1n]
function add(...ps){return Array.from({length:Math.max(...ps.map(p=>p.length))},(_,i)=>ps.reduce((s,p)=>s+(p[i]||0n),0n))}
function times(...ps){return ps.reduce((a,p)=>{if(typeof p=='bigint')return a.map(t=>t*p);const w=Array(a.length+p.length-1).fill(0n);a.forEach((t,i)=>p.forEach((v,j)=>w[i+j]+=t*v));return w},one)}
const der=p=>p.slice(1).map((v,i)=>v*B(i+1)),g=times([1n,-1n],P),S=P.slice(0,-1).map((_,i)=>2n*u-P.slice(0,i+1).reduce((a,b)=>a+b)),fac=[1n]
for(let i=1;i<=80;i++)fac[i]=B(i)*fac[i-1]
function ctrl(p){let n=p.length-1;return p.map((_,k)=>p.slice(0,k+1).reduce((s,t,i)=>s+t*fac[k]*fac[n-i]/fac[k-i],0n))}
function split(a){let l=[],r=[];for(let i=a.length-1;i>=0;i--){l.push(a[0]<<B(i));r.unshift(a[i]<<B(i));a=a.slice(1).map((v,j)=>v+a[j])}return [l,r]}
function at(p,d,i){let a=ctrl(p);while(d)a=split(a)[i>>--d&1];return a}
function cert(test){if(!test)throw Error('failed')}
const min=a=>a.reduce((v,t)=>t<v?t:v),max=a=>-min(a.map(t=>-t))
function lim(p,d,i,s){let a=at(p,d,i),n=B(p.length-1),m=(s*fac[Number(n)])<<(n*B(d));return [min(a),max(a)].map(v=>Number(v*10n**12n/m)/1e12)}
function isolate(p){const cells=[];function visit(a,d,i){cert(a[0]*a.at(-1)!=0n);if(min(a)>0n||max(a)<0n)return;if(d==22){let q=a.filter(Boolean);cert(q.slice(1).filter((v,j)=>v*q[j]<0n).length==1);cells.push(i);return}split(a).forEach((v,j)=>visit(v,d+1,2*i+j))}visit(ctrl(p),0,0);return cells}
const rows=[[680,-820,485,-446,289,-129],[760,-558,223,-195,109,-57],[821,-388,101,-88,38,-24],[616,-1080,868,-980,1035,-1008,669,-235],[615,-1069,817,-890,898,-850,550,-194]]
{
cert(P.reduce((s,t)=>s+t)==2n*u)
const sumneg=Array.from({length:64},(_,i)=>{let A=lim(P,6,i,u),T=lim(S,6,i,u);cert(A[0]>1.741&&A[1]<2.259&&T[0]>-12.149&&T[1]<12.149);return Math.min(0,T[0]/A[0])}).reduce((s,t)=>s+t)/64
console.log('log lower',sumneg)
function logJ(i){let R=add([2n*u],times(-1n,P)),Z=2n*u,poly=one
 for(let j=1;j<=14;j++)poly=add([Z**B(j)],times(R,poly));poly=times(poly,S)
 let a=2n*B(i)+1n,b=2n**23n,n=poly.length,lcm=1n
 for(let j=1;j<=n;j++)lcm*=B(j)
 let z=poly.reduce((s,v,j)=>s+v*a**B(j+1)*b**B(n-j-1)*(lcm/B(j+1)),0n)
 return Number(z*10n**13n/(b**B(n)*lcm*Z**15n))/1e13}
for(const [L,V] of [[20431000n,47254000n],[20430778n,47253815n]]){
 const unit=c*u*u*u,w=add([-c*u*u,2n*V*u*u],times(6n*L*u,g),times(6n*L*u,x,der(g)),times(2n*L,g,der(g)),times(2n*L,x,der(der(times(g,g)))))
 if(L===20430778n){
 let U=add(g,times(2n*u,x)),j=times(3n,V,add(g,times(u,x))),k=times(V,add(g,times(3n*u,x))),m=times(6n*L,U)
 let rho=times(3n,add(times(c*u*u,x),times(-V*u*u,x,x),times(L,g,add(U,times(-4n,x,der(U))))))
 for(let a of [j,k,m])for(let s of [-1n,1n])check(add([247975n*c*u/100000n],times(s,a)),8)
 check(rho,8);check(add(times(2n*u,rho),times(-2n,g,w)),8);cert(-2n*L*g[0]*g[1]*1000000n>1144291n*c*u*u)
 console.log('strict pair amplitude, rho, DEC and D2 passed')
 }
 const W=times(P,w),D=add(der(W),times(S,w)),O=add(times(2n,x,g,der(der(D))),times(der(D),add(times(5n*u,x),times(-4n,x,P),times(3n,g),times(6n,x,der(g)))))
 let cells=isolate(D),v=times(1500000n,W),bounds=cells.map(i=>[...lim(v,22,i,unit),i]);bounds.push(...[0,-1].map(k=>[Number(ctrl(v).at(k)/fac[v.length-1])/Number(unit)]));bounds.sort((a,b)=>a[0]-b[0]);let [lo,hi,i]=bounds[0];console.log(cells.length,i,lo,hi,bounds[1][0]);let j=logJ(i);console.log('Jlog',j,'slope',...lim(der(D),22,i,unit),'contact',...lim(O,22,i,u*unit));console.log('ppm',lo*Math.exp(j-1e-6),hi*Math.exp(j+1e-6))
 let F=add([c*u],times(-2n*L,g),times(-4n*L-2n*V,x,u));let z=Array.from({length:64},(_,i)=>lim(der(F),6,i,c*u)[1]);console.log('F slope upper',Math.max(...z))
}
}
const s=[1n,-1n],E=200000n,neg=a=>times(-1n,a)
function divs(a){let v=0n,b=a.map(i=>v+=i);cert(b.pop()==0n);return b}
function val(p,i,j){let d=1n,r=0n;for(let k=p.length-1;k>=0;k--){r=r*i+p[k]*d;d*=j}return r}
function check(p,count){let step=(a,b)=>{if(min(a)>0n)return;cert(b>0);split(a).forEach(t=>step(t,b-1))};step(ctrl(p),count)}
const ep=[[2631,1813,20,28,4799,5092],[2229,1517,28,40,8527,7070],[1759,1238,40,56,8111,5996],[3282,2609,14,17,3653,3627],[2674,2212,17,20,5570,6018]]
for(let i=0;i<5;i++){
 const [K,...r]=rows[i],q=[1000,...r].map(B),k=B(K)**2n,d=der(q),q2=times(q,q),q4=times(q2,q2),L=times(k,q2),J=add(q,times(-2n,s,d)),W=times(k,add(times(q,J),times(2n,x,add(times(der(J),q),times(-1n,J,d)))))
 const Y=times(s,add(W,neg(q4))),X=add(times(k,x,J,J),times(s,q4)),U=add(Y,times(2n,X)),T=t=>add(times(q,der(t)),times(-2n,d,t)),w=T(U)
 const h=times(4n,add(times(U,Y),times(k,s,[1n,-4n],q,w),times(2n,k,x,s,s,T(w)))),j=times(4n,X,Y),den=times(4n,s,q4,q4),witness=[]
 for(let t=0;t<2;t++){
 let u=2n*B(ep[i][t]),b=B(ep[i][t+2])*u/2n,f=add(times(E,L),times(2n*u,U),times(-2n*b,X)),rho=times(3n,add(times(E,X,L),times(-b,X,X),times(u,add(times(4n,k,x,s,J,w),times(-1n,Y,U))))),N=add(times(-2n*E,Y,L),times(-u,h),times(b,j)),base=times(3n,divs(N))
 {const [fl,fh,al,ah,jl,jh,ml,mh,cl,ch,rh]=(i<3?[65,400,180,210,129,140,386,428,106,120,77]:[100,900,200,230,124,133,376,415,122,130,120]).map(B)
 const C=p=>check(p,7), ev=(p,z)=>val(p,B(z),1000n)
 C(add(times(10000n,f),times(-fl*E,L)));C(add(times(10n,rho),times(-19n*E,L,L)));C(add(times(2n,rho),neg(N),times(-3n*E,L,L)))
 let amp=times(3n,b,add(X,Y)),A=times(3n,b,X),R=times(6n,u,U),cy=times(2n,b,X)
 cert(100n*amp[0]>al*E*L[0]);C(add(times(ch*E,L),times(-100n,cy)))
 const Fhi=add(times(10000n,f),times(-fh*E,L)),Clo=add(times(100n,cy),times(-cl*E,L));if(!t)witness[2]=[Fhi,Clo];else [Fhi,Clo].forEach((p,j)=>{let z=[[235,0],[144,21],[105,126],[233,120],[26,123]][i][j];cert((j?1n:-1n)*ev(p,z)>0n&&(j?1n:-1n)*ev(witness[2][j],z)>0n)})
 let a=T(Y),m=Y[0],n=L[0],b2=times(2n,s,add(times([1n,-3n],q,a),times(2n,x,s,add(times(q,der(a)),times(-3n,d,a)))))
 let test1=l=>add(times(E*l*l*m*m*k*k,q2,q4),times(-40000n*b*n*n,x,s,s,a,a)),test2=(l,e)=>add(times(E*l*m*k,q4),times(e*100n*b*n,b2))
 check(test1(jh),3);cert(val(test1(jl),169n,2500n)<0n&&test2(ml,1n)[0]<0n)
 for(let z of [1n,-1n]){check(test2(mh,z),3);let norm=add(times(m,L),times(z*n,Y));check(z<0n?norm.slice(1):norm,3);for(let p of [amp,add(A,times(b,Y)),R])C(add(times((p===R?rh:ah)*E,L),times(100n*z,p)))}
 }cert(val(add(times(-2n,rho),times(3n,N)),1n,1n)<0n)
 let ppm=v=>add(times(1000000n,base),times(-B(v)*b,den)),abs=v=>add(times(1000000000n,base),times(-B(v)*E,den)),m=ep[i][t+4]
 check(ppm(m),7);let p=t?0:[0,117,83,0,0][i];cert(val(ppm(m+1),B(p),1024n)<0n);check(abs(804467),3);cert(val(abs(2853625),B([0,264125,203331,0,0][i]),2500000n)<0n)
 witness[t]=[ppm,b];console.log(K,t,m,'F/DEC/SEC/abs passed')
 }
 if(i==1){let mix=(m,w)=>add(times(witness[1][1]*(10000n-w),witness[0][0](m)),times(witness[0][1]*w,witness[1][0](m)));check(mix(8875,7381n),7)
 let [a,b]=[0n,10000n].map(w=>mix(8876,w)),[p,z]=[a,b].map(o=>val(o,2113n,20000n));cert(a[0]>0n&&b[0]<0n&&p<0n&&z>0n&&a[0]*z<b[0]*p);console.log('8875 yes, 8876 no')}
}
{
function A(...f){let t=new Map;for(let p of f)for(let [k,x]of p)t.set(k,(t.get(k)||0n)+x);return t}
function M(n,...f){return f.reduce((a,b)=>{let t=new Map;for(let [i,x] of a)for(let [j,y] of b)t.set(i+j,(t.get(i+j)||0n)+x*y);return t},new Map([[0,BigInt(n)]]))}
// h=4[UY + (1-4x)s U' + 2xs^2 ((q U')'/q)]
function probe(x){let s=100-x,jet=r=>new Map(rows.map(([k,...a],i)=>{let z=0n;a.unshift(1000);if(r<0)z=BigInt(k)*100n**7n;else for(let j=r;j<a.length;j++){
 let b=BigInt(a[j])*BigInt(x)**BigInt(j-r)*100n**BigInt(7-j+r);for(let v=0;v<r;v++)b*=BigInt(j-v);z+=b}return [20**i,z]}))
 let [K,q,d,e,f,g]=[-1,0,1,2,3,4].map(jet),k=M(1,K,K),q2=M(1,q,q),q4=M(1,q2,q2),L=M(1,k,q2)
 // B= K^2 J^2, C=K^2 Jq, P=K^2(J'q-Jq'), J=q-2s q' (fractional s)
 let J=A(q,M(-2*s,jetD(d))),j=A(M(3,d),M(-2*s,jetD(e))),l=A(M(5,e),M(-2*s,jetD(f))),m=A(M(7,f),M(-2*s,jetD(g)))
 function jetD(t){return new Map([...t].map(([i,v])=>{if(v%100n)throw Error('scale');return [i,v/100n]}))}
 let B=M(1,k,J,J),b=M(2,k,J,j),bb=A(M(2,k,J,l),M(2,k,j,j))
 let P=M(1,k,A(M(1,j,q),M(-1,J,d))),p=M(1,k,A(M(1,l,q),M(-1,J,e))),pp=M(1,k,A(M(1,m,q),M(1,l,d),M(-1,j,e),M(-1,J,f)))
 let W=A(M(100,k,J,q),M(2*x,P)),a=A(M(100,k,j,q),M(100,k,J,d),M(200,P),M(2*x,p)),aa=A(M(100,k,l,q),M(200,k,j,d),M(100,k,J,e),M(400,p),M(2*x,pp))
 let Y=M(s,A(W,M(-100,q4))),U=A(M(s,W),M(100*s,q4),M(200*x,B)),T=A(M(s,a),M(-100,W),M(400*s,q2,q,d),M(-10000,q4),M(200*x,b),M(20000,B))
 let V=A(M(s,aa),M(-200,a),M(1200*s,q2,d,d),M(400*s,q2,q,e),M(-80000,q2,q,d),M(200*x,bb),M(40000,b))
 let u=A(M(1,q,T),M(-2,d,U)),v=A(M(1,q2,V),M(-3,q,d,T),M(-2,q,e,U),M(4,d,d,U))
 return [A(M(4,U,Y),M(4*(100-4*x)*s,k,q,u),M(8*x*s*s,k,jetD(v))),M(20000,Y,L),M(2,Y,A(U,M(-1,Y))),M(100000000,L,L)]}
let [h,Y,J,C]=probe(1)
for(let x of [31,40]){let [t,y,j,c]=probe(x),pair=(p,q)=>A(M(1,h,q),M(-1,t,p)),a=pair(Y,y),b=pair(J,j),d=pair(C,c)
 for(let [ix,p] of [h,M(-1,t),a,b,d].entries())if(p.size!=(ix<2?495:4845)||[...p.values()].some(v=>v<=0n))throw Error('control')
 function floor(p,q){let z=10n**12n;for(let [i,v]of p){let f=v*10n**10n/q.get(i);if(f<z)z=f}return String(z)}
 console.log(x,floor(a,d),floor(b,d),floor(a,b))}
}
{
const {cos,sin,cosh,sinh,tanh,PI,sqrt}=Math
function zero(f,l,h){if(f(l)*f(h)>0)throw Error('bracket');for(let k=0;k<60;k++){let c=(l+h)/2;if(f(l)*f(c)<=0)h=c;else l=c}return(l+h)/2}
const y=zero(s=>s*tanh(s)-1,1,2), c=t=>zero(z=>t*sin(2*z)-2*tanh(t*z),.01,PI/2), tie=t=>((sinh(t*c(t))/Math.tan(c(t)))**2-1)/t**2
const t0=zero(t=>t*c(t)-y,1.5,2),cut=tie(t0),J=t=>(t*sinh(y)*cosh(y)/Math.tan(y/t)-cosh(y)**2)/t**2
console.log([y,t0,cut].map(s=>s.toFixed(8)).join(' '))
for(const [r,beta] of [[.10,1],[.01,.66],[1/3,7/6]]){
 let a=sqrt((1+r)/(3-r)),b=8*(beta+r)/((1+r)*(3-r)),A=(1+r)/(2*(beta+r)),t=A<cut?zero(t=>J(t)-A,.9,t0):zero(t=>tie(t)-A,t0,2)
 let v=Math.min(a*t,1),H=x=>cos(a*x)**2*(4/(1+r)+b*(cosh(v*x)/v)**2),E=PI/(2*a),X=0
 for(let i=1;i<4096;i++){let x=E*i/4096;if(H(x)>H(X))X=x}
 let l=Math.max(X-E/4096,0),h=X+E/4096
 for(let i=0;i<60;i++){let u=(2*l+h)/3,q=(l+2*h)/3;if(H(u)>H(q))h=q;else l=u}
 let p=a*t>1?l:t<=t0?y/v:c(t)/a;console.log([a*t,v,H(0),H(l),p,H(p)].map(s=>s.toFixed(8)).join(' '))
}
const e=(5+sqrt(19))/4;console.log((2*(2*e-1)*sqrt(e*(1-e/3)/3)).toFixed(9))
}
```

**Observed output:**

```text
log lower -0.37116668849348877
14 3429329 17.468663403298 17.468664702365 51.275633825999
Jlog 0.0847026123091 slope 9.7470476312 9.747306433037 contact 575.002866745791 575.009597797262
ppm 19.012757960148218 19.012797399599453
F slope upper -0.814062788058
strict pair amplitude, rho, DEC and D2 passed
14 3429325 0.153642566315 0.153642935362 22.871444037344
Jlog 0.0847028630429 slope 9.745945238909 9.746204022608 contact 574.969748152013 574.97647897384
ppm 0.16722342120390796 0.16722415731988552
F slope upper -0.81406051167
680 0 4799 F/DEC/SEC/abs passed
680 1 5092 F/DEC/SEC/abs passed
760 0 8527 F/DEC/SEC/abs passed
760 1 7070 F/DEC/SEC/abs passed
8875 yes, 8876 no
821 0 8111 F/DEC/SEC/abs passed
821 1 5996 F/DEC/SEC/abs passed
616 0 3653 F/DEC/SEC/abs passed
616 1 3627 F/DEC/SEC/abs passed
615 0 5570 F/DEC/SEC/abs passed
615 1 6018 F/DEC/SEC/abs passed
31 79024085 21414841 1979176157
40 482877419 2030127114 1982982083
1.19967864 1.68531742 0.72486117
0.97070076 0.97070076 6.56402776 6.93525716 1.23588926 6.93525716
0.99630483 0.99630483 5.74847936 5.74847936 1.27424376 5.74847936
1.09763812 1.00000000 6.37500000 6.44224370 0.75426751 6.44224370
3.048852971
```
