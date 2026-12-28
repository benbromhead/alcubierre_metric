# A07d v4 · independent correctness referee report

<!-- review: correctness f9e16e1238c04ea9aff7caf3fb89ec7b4ca3b6e60adf238838527db00c0483f8 -->

**Agent verdict: mathematical argument supported; minor clarifications; HOLD external submission.** I found no counterexample to the three scalar clauses, or to the new whole-axis results with their stated signs, geometry and split. The new bounds are analytical, **not** new comparator conclusions. I independently obtained the WEC ceiling even using just the density inequality for that step (§3 below). The signed radiation example changes the law. This is not peer review, a priority determination, a clean Lean replay or a state construction. Require a separate physical-relevance report and calculation on these same bytes and **independent human review by a QFT-on-curved-spacetime specialist before submission**.

## 1. Revision lock and new observations

I measured the [draft](closed-frw-rigidity.md) at 50,416 bytes, SHA-256 as in the marker. I read the five prior reports, not a new co-review. Revisions checked, SHA-256:

| Evidence | Digest |
|---|---|
| v1, subject of reports 1–3 | `4e1524e1be2763b73382406f0decedd0758e1c27c6bfd7ce13f094160efabeb7` |
| [1](closed-frw-rigidity.review.md) | `ea1aff1f01c0790e439e6f6831b90be22cfaf52f9eefa7f037eb5a3ca9df0021` |
| [2](closed-frw-rigidity.review2.md) | `4741c07948f23c78d2e0a7adafe28f1f2459e1bda0f47e774f2be17fdd45fca1` |
| [3](closed-frw-rigidity.review3.md) | `d4d68bfae0ad02bb969d132cb481a71bf3b9b98cfdc6fb5662a5a5b8ae93815e` |
| v2, intervening revision | `410906ff82525a26350dec7e8b19b077cc27db8bab2dba06b206f6235fec5406` |
| v3, original checkout and public copy | `6d64882e35691862b11a75adb4efcab3ea05eb1eed143bfe08a6930b365c44be` |
| [4](closed-frw-rigidity.review4.md) | `f269a9e6c0b4a0c3fd898da582b6ebd0e5193b0a00ec9c06a87c257115cfa407` |
| [5](closed-frw-rigidity.review5.md) | `9ac6fdd052e88c6ea2530ae4b0568a60ba6f64dcc2873f2e37194405c27a1493` |
| [Prior closeout](../../logs/048-review-closed-frw-rigidity.md) | `8f73585756e92000d50e9e8dbfb7e7f013c76128bb5cb45c9051f31432a11717` |
| [Six-draft review](../../logs/002-six-draft-review.md) | `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b` |
| [Request ledger](../../logs/003-review-requests.md) | `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc` |
| [13:00, A09b.7–12](../../logs/20261228T130002Z.md) | `a8eb3c70f38d6469ce681b8cbb6a0a69ef70d4ece83f2e7f378f53a6f7e75c94` |
| [14:00, closed cases and state restrictions](../../logs/20261228T140002Z.md) | `cbd9c963ef993ce8516bf92fa4c548f31f3f0663f542d25e65dff3fe6902c3c7` |
| [15:00, separate lead](../../logs/20261228T150002Z.md) at inspection | `f2dd895d3ef1a8c604f1b1ce397428b3e58f024aa53d33558e9a04c10090513f` |

- **R16v4M1 — affine normalization, §4, “Why negative transfer matters.”** Repeat “future directed, $J=1$” beside the exact integral, or include $J$ as below. The earlier normalization suffices if retained; after the intervening arbitrary-geodesic discussion the equality is not normalization-independent. The sign and zero tests are invariant. I get exactly $-7\pi J\varepsilon^2h^2/8$.
- **R16v4M2 — small formal-scope clarification, §§3, 7.** The first algebraic A07j test (conjunct 4) is actually universally quantified without an $\alpha\le0$ guard, unlike the rigidity implication and conjunct 5. Its use here with $b\ge0$ is correct; distinguish the restricted application from the full exported type when listing the five parts. No extension of rigidity to the other sign follows.
- **R16v4M3 — chronology, §7.** Add the now-verifiable [public v3 revision](https://github.com/benbromhead/alcubierre_metric/commit/166bb14813eb0c821f8282ddf7916bece1e9a740) to the dated sequence. It includes both adverse reports, not prior evidence for v4. No assertion that v4 was publicly available. R1 remains open independently.
- **R16v4M4 — Simon 1992, §6 [15], S11b.2a.** The match is to the **printed (9) only**. The printed upstream coefficient of the Ricci-squared term does not reproduce it off shell; add that warning to prevent a false action or tensor dictionary. This is a concrete comparison issue, not a defect in (1)–(4) of this paper. See §5 below.

## 2. Scalar, reduction and endpoint attacks

**R16f, A07d.1.** The abstract gives the strip, both one-sided limits, global sign, strict pointwise test, automatic range, possible cut and a numerical witness. On the interior the fourth derivative need not be continuous. The coefficient of $z$ in $Q'$ is $-vX$, cancelling the same coefficient in $XY$. The remainder is $-W^2[(u-vT)^2+2v^2T^2+6v^2]/3$. Thus $(vW)'=W^2-Y$ gives (2) with **minus** $4\alpha Y^2$. Compact-interval MVT and the limits squeeze $B$ to zero. No integration of $j'$, positive uniform gap, division by $v$ or sign of $v$ is needed. Strictness gives $W=0$; $W'=z+v+TW$ handles both zeros and $\alpha=0$. Divide by positive cosine. A cosine has $r\equiv0$ globally and $N=0$ even at the poles; $B=0$ where cosine is nonzero. $\Xi=6h^2$ in the strip, so equality $Ch^2=1/2$ is not strictly admitted. The separate $C\le0$ conjunct is immediate. Negative and zero $h$ are not positive metrics.

With weak inequality, a nonzero-$W$ patch gives $C\Xi=3$ and $\alpha r=0$ (for negative $\alpha$, $Y$ vanishes on the patch, not just at a point). A smaller patch with $vT\ne0$ exists. The $B=0$ factor there gives $C(u^2-uvT+v^2T^2+3v^2)=3$. Thus $u/v=2T+3/T$, $v=c_0\sin^3\eta/\cos^2\eta$, contradicting constant $\Xi$ since $3c_0^2 T^4(T^2+3)$ varies there. This is analytical, not a claim that the weak endpoint is optimal. The static cuts refute omitting one limit (reflect to exchange ends) or omitting the bound entirely.

**R16P1, R1/S12b.** For $(-+++)$ the round spatial curvature and time connection give $R_{titj}=-(\dot H+H^2)g_{ij}$ and $R_{ijkl}=X(g_{ik}g_{jl}-g_{il}g_{jk})$. Hence the mixed time and spatial entries are $E=3(\dot H+H^2)$ and $L=\dot H+3H^2+2v^2$; $R=E+3L$. The mixed scalar Hessian entries are $-\ddot R,-H\dot R$. Subtract temporal from spatial mixed entries for a null direction divided by $(l^t)^2$: the third tensor gives $(L-E)(L+E-2R/3)=4XY$ and the first $2(\ddot R-H\dot R+2RY)$. The covariant time entries are $-3X^2$ and $18YU-6H\dot R$. Adding them to $G$ with weights $\beta,\alpha/6$ recovers (4), $r=v\dot U$ and $\dot\rho_D=-3HN$ without dividing by $H$. The draft's coordinate recipe starts from the metric, includes off-diagonal and all spatial checks and is distinct from my frame calculation in §8. I did not execute supplied code. $D=G-T^Q$ is a residual, not a realized source by definition.

**R16e, R16P3, A07d.2–4.** Bounded $H$ at a zero end gives $v=O(d)$ by MVT, so $vT$ stays bounded, $vW,Q,v^2W^2T\to0$ and $r=v(\dot Y+4HY)\to0$ with the other regularity assumptions. Both time and null tails diverge. Conversely $S_X<\infty$ gives finite limits by Lipschitz continuity, and infinite affine (or cosmic) tails exclude positive limits, not unbounded $\dot Y$ by themselves. The angle estimate for $m>\sqrt{S_X}$ uses the right end for $\eta\ge0$, left otherwise. Each relevant distance is $\le\pi/2-|\eta|$. The two-point Lipschitz inequality survives passage to $m=\sqrt{S_X}$ on the closed interval. A turn with $X=S_X$ reaches angle $\pi/2$, needs at least $\pi/2$ on **each** side, and the lower cone from the peak equals the upper cones from the ends. Hence full centered cosine, without differentiating at the peak or counting bounces. With $|u|,|vT|\le\sqrt{S_X-v^2}$ one gets $\Xi\le6S_X$, sharp, not $6X$ pointwise (take $u=0,vT\ne0$). Also $2X=L-E/3$ gives $C\Xi\le8c_1$ under the stated signs.

## 3. Whole-axis analysis, including a separate density check

Here $a>0$ is smooth on the whole cosmic axis, spatial sections full unit spheres, conformal height at most $\pi$, $b=-\alpha>0$, $K=0$, and the manuscript imposes $N\ge0$ everywhere. These are not generic four-jet claims.

- **A09b.8, .8a.** Expanding $\ddot U-H\dot U$ gives $\ddot Y+3H\dot Y+4Y(Y+v^2-H^2)$. The remaining $2Y^2$ from $F$ makes the displayed $-6Y^2$ correct. Bounded $X$ therefore supplies a uniform upper bound $M_1$ by completing the square. A bound on the **signed** unit integral of continuous $Y$ supplies a point attaining its mean, not an absolute-integral bound. The two intervals are separated by at least one and span at most three. MVT gives a point with $|\dot Y|\le2M_2$; integrating the $a^3$ inequality forward gives the stated upper bound since the cubed ratio is $\le e^{9\sqrt{S_X}}$. Time reversal preserves $N$ and changes the sign of $\dot Y$. Returning to a unit-mean point bounds $Y$. This gives both shifted and unshifted end limits, **not** slow variation. An upper bound $U\le M$ gives $\dot H\le M-2H^2$; orienting a putative $|H|>\sqrt M$ toward negative $H$ contradicts forward existence by reciprocation. Then $v(t)e^{-\sqrt M}\le\int_t^{t+1}v\,dt\le\pi$. This proves applicable end control from finite $A$.
- **A09b.7, .9.** For $C>0$, strict excess $CX>1-\delta$ under $F\ge\delta$ persists in the orientation $H\ge0$ because $Y$ stays bounded below by a positive constant. Then $\dot H>0$ and eventually $\dot H\ge CH^2/(4b)$, impossible. This includes a stationary start. Thus $CS_X\le1-\delta$; $\delta\ge1$ is impossible. At a half floor use weak (2), not strictness. For $c_*=C/b\le9/8$ positive, completing the $vT$ square gives the printed $d_s/b$ and $k_*$; the gap $k_*-(2c_*-2s)$ has numerator $c_*(162+63c_*+32c_*^2)$ over $(81-18c_*)(9+c_*)$. The threshold is $1-c_*/k_*$. For $c_*\ge9/8$ it is $1-c_* /(2c_*-1/2)$. Both give $5/14$ at the join. The $v^2$ remainder is positive inside even at equality. The $11/9$ infimum is a joint limiting statement about **one algebraic coefficient**, not a fixed-ratio minimum or a physical floor.
- **A09b.10a, all $\beta>0$.** The manuscript's bound on $\dot w_0$ follows from $H\le\sqrt X$ and the positive density forcing. A uniform positive lower derivative in the small band prevents downward re-entry and forces finite exit upward. At $Y=0$ one has $\dot Y=\dot U>0$; $H=0$ is impossible on that branch. In contraction with $X>2/\beta$ the sign $Y<0$ makes $X$ nondecreasing; no turn would contradict finite conformal duration. The kernel $\sin(d-\xi)$ stays nonnegative through $\pi/4$, and $v_0^2\cos^2d>1/\beta$ prevents first exit on **both** sides. A nearby end would have finite cosmic length. Thus the turns needed to bound high $X$ are in a compact interior interval.

**Independent strengthening of that intermediate step, not a v4 or Lean claim.** In this geometry $\rho_D\ge0$ alone implies $\beta S_X\le1$ for $b,\beta>0$. Suppose $X_0>1/\beta$ is reached. At any such starting value with $Y\ge0$ orient toward $H\ge0$. As long as $X\ge X_0,Y\ge0$, put $\mu=(\beta-1/X_0)/b>0$. Then
$$2H\dot U\ge Y(Y+2X)+\mu X^2\ge \min(1/2,\mu/4)U^2.$$
Thus $H>0$, $\dot X\ge0$, $\dot Y>0$ at $Y=0$ and the region persists; $H\le\sqrt{U/2}$ forces $\dot U\gtrsim U^{3/2}$ with a fixed positive constant, impossible on a half-line. So $Y<0$ wherever $X>1/\beta$. From every point with $X\ge X_0$ the contracting orientation reaches a turn at least as high as that point. Now fix **any** $0<d_*<\arccos((\beta X_0)^{-1/2})$. The same sine-kernel argument puts *all* turns with $X\ge X_0$ in $[p+d_*,q-d_*]$. Their set is closed there and nonempty. Its maximum therefore controls every $X$ and is an attained global maximum at $H=0$. Bounded $X$ and infinite cosmic tails supply zero ends. The two-point cone equality forces a cosine, whose density $3S_X(1-\beta S_X)$ would be negative. Contradiction. This does **not** dispense with NEC for the calibration.

**A07j.1–3, maxima and inclusions.** At an attained nonturn maximum $Y=0$ and $H\dot U=\ddot X/2\le0$. In the unattained case the coercive penalty gives maximizers escaping both-sided compact sets, $X\to S_X$, $|\dot X|\le\epsilon$, $\ddot X\le\epsilon$. Then $v\to0$, $H^2\to S_X>0$, $Y\to0$ and $\limsup H\dot U\le0$ by differentiating $2HY$ and using bounded $\dot H$. In (4) this term enters the density with **positive** multiplier $6b$, so $\beta S_X\le1$ under WEC. Either way $3\beta S_X\le A$ for $\beta>0$. Cosines satisfy the same applicable inequalities directly.

For $\chi\le2$ use (2); for $2<\chi<41/16$, even $12(1-2/\chi)<3$. For $\chi\ge41/16$, $C\ge9b/8$ and the two slacks and $W^2$ in the half-shift expansion are nonnegative. At $17/6$ the product coefficient $4-17/(2\chi)$ is 1; at $51/2$ it is $11/3$. The respective ceilings $1,3/11$ suffice **inclusively** because of $bv^2/2>0$. For $A\le3/4$, $\beta S_X\le1/4$ works at every positive ratio. No relaxation of the exported strict algebraic test, no replacement of $S_X$ by a smaller profile supremum, no classification of the positive-$F$ gap.

## 4. Domain, energy, scales and old objections

**R4, R6, R16c.** A round null segment travels its conformal duration, less than the antipodal distance $\pi$ on the stated strip. A timelike competitor cannot; for greater height, sufficiently long arcs do have shortcuts. A complete null geodesic covers the strip (a finite interior end has finite affine distance and extends). The bounded conformal speed and compact sphere give Cauchy slices even for cuts. The symmetric cosine cut has affine span $2/h^2$ at $J=1$ and the half cut just one infinite tail. Both have zero $B$ limits. Each interior-end exclusion needs its **own** zero profile limit. These are proper open images, not proper inclusion maps. They extend through the missing times. On the full strip conserved $J$ and norm bound temporal and spatial velocities since $a\ge1/h$; compactness over finite time slabs gives continuation for every causal character. A short boundary geodesic in a connected same-dimensional $C^2$ extension contradicts completeness and uniqueness. The static products likewise complete and inextendible lose long-arc achronality. This is about full spheres, not incomplete polar charts. No $C^0$ conclusion inferred.

**R5, S10d.** Entries below are NEC/WEC/DEC/SEC, `1` pass including equality, `0` fail somewhere on the domain; before applying rigidity, unspecified signs or states are unknown, not failures.

| Domain | $G$ | $T^Q$ | $D$ |
|---|---|---|---|
| Positive cosine, $K=0$, any cut or full | `1110` | $1,\ \beta\ge0,\ \beta\ge0,\ \beta\le0$ | $1,\ y\le1,\ y\le1,\ y\ge1$ |
| One-limit static and extension | `1111` | `1111` | `1111` |
| No-bracket static and extension | `1111` | `1111` | `1110` |
| Polynomial cut | `0000` | `0000` | `1001` |
| Polynomial natural full cylinder | `0000` | `0000` | `0000` |
| Deformed cosine, original zero model | `0000` | `1111` | `0000` |
| Same, new negative radiation split | `0000` | `0000` | `1110` |

- **R16P1, R16v3P3, A07d.6, A09b.11.** Isotropic trace-free conservation gives $w=\pm K/a^4$. Added to a vacuum density $d_0$, the tests use $\rho+P=4w/3$, $\rho=d_0+w$, $\rho-P=2(d_0+w/3)$, $\rho+3P=2(w-d_0)$. Positive model $K$ makes residual NEC impossible after rigidity, not conversely for negative $K$. At $K=-12/h^2$, $\alpha=\beta=0$, shifted residual SEC holds on the symmetric cut but fails on extension; only formulas transfer in general. On the deformed profile $X\ge h^2$ and $(1+\varepsilon z_c^4)^3\ge6z_c^2-5$ give DEC as stated. The SEC fails in the tails. Both affine and cosmic tails diverge and the lower scale-factor bound gives full geodesic completeness and smooth inextendibility. For future null momentum $J$, $d\lambda=a^2d\eta/J$, $l^t=J/a$. Integrating the printed $Y$ by cosine moments gives $-2J\int Y=-7\pi J\varepsilon^2h^2/8=-2J\int W^2$. The original $N$ is negative at zero; this is **not** a counterexample at fixed split or an established state. The 13:00 example uses different coefficients and $K$.
- **R16v3M1/P1, M2/P2, A07d.5.** In §5 the six center entries are respectively minima, minima, minima, maxima, maxima, minima (density then pressure, table order). My absolute remainder bounds in §8 confirm the printed upper bounds on the entire cut, not a sample. At 1, $Y=-11$, $r'=560$, $R=-6$, $N=-1582$, $F=-21$, $f=-1$. The full polynomial has $R\sim+6\eta^8$, $F\to-\infty$ but $f\to+\infty$. Its $f$ derivative in $x$ has the stated cubic, exactly one positive root by sign changes and bracketing. The cut extends; the full metric is GH but has finite cosmic and affine tails and no complete line. Escape from every compact full-sphere slab at a new regular boundary contradicts scalar divergence, giving $C^2$ inextendibility **despite** incompleteness. **A07d.8:** $\dot\phi=\sqrt N$, $V=\rho_D-N/2$ and conservation give the scalar equation on each positive-$N$ interval. The two static potentials and central $-25$ check; no common potential, no continuation through negative $N$, no realization of the model tensor.
- **R2, R3, R16P2, R16v3M3/P4, A07d.7, A09b.4/.12.** With $\ell_P^2=G_N$, $8\pi G_N$ absorbed, $\alpha,\beta,K$ have area units. The two weight vectors in units $G_N/(360\pi)$ are $(1,3,-18)$ and $(1,11/2,62)$ for real scalar, Majorana, vector; double the fermion for Dirac. The full Lorentzian source $+\kappa I_2$ gives $+2\kappa H^{(1)}$ before absorption, $\Delta\alpha=-96\pi G_N\kappa$, or $-48\pi G_N\alpha_0$ for the half coefficient. Changing $-18$ to $+12$ is offset by $\kappa=n_v/(1152\pi^2)$. Without compensation the sign admission is lost, **not** the fixed-$\beta,h,K=0$ cosine stress. For negative unshifted $\alpha$, $\chi\ge31/9$ exceeds the WEC range. For nonempty strictly admitted unshifted lists $C\ge26\beta/31$, $y<31/52$, $\rho_D/\rho_G>21/52$. Pure local $y=1$ would need $\alpha/\beta<-3/8$, $A>9/2$ and can have small Planck curvature only via a large denominator in $4320\pi/(n_s+11n_M/2+62n_v)$. At $\beta\Lambda=297/400$ the roots $9/20,11/20$ give $F=193/310,167/310$ and $A=243/155,297/155$; both strictly calibrated, neither small. Positive coupling does not select a branch. At $\beta=0$, $-1/\alpha$ in the homogeneous trace operator presumes fixed trace source, not stability of arbitrary residuals.
- **Simultaneous test.** On each cosine $A=h^2\max(12|\alpha|,3|\beta|)$, $\min f=1-4\alpha h^2$, $\min F=1-Ch^2>1/2$ under strict admission. Curvature derivatives vanish, $D_i=0$ by convention. For the unshifted vector the lengths are $\sqrt{18/(360\pi)}\ell_P,\sqrt{62/(360\pi)}\ell_P$; at $h\ell_P=10^{-3}$ see §8, $R\ell_P^2=1.2\cdot10^{-5}$, $2\beta X\simeq1.0964\cdot10^{-7}$. At $10^{-2}$ multiply these, $A$, $f-1$ and $F-1$ by 100. For static cuts and extensions $(A,\min F)=(0,1),(3/4,1/4)$, $D_i=0$. The second pair from $n$ copies of $(18,0,1)$ indeed requires $L_0^2=16n\ell_P^2/(27\pi)$. Polynomial: $A=18$, $\inf F=1+2Y(10^{-4})>2.996$, $\inf f>6.99$ (neither attained); $\dot Y/\eta=-24+68x-128x^2+96x^3-52x^4-8x^5$ in example units, end magnitude of $\dot Y$ about $0.2399320$ and absolute coefficient bound on $\ddot Y+24$ below $0.02281$. Both $L_0,\sqrt2 L_0$ fail, regardless of a small Planck ratio. The asserted vector realization by trace at $L_0^2=31n\ell_P^2/(360\pi)$ needs the indicated $-13n$ shift in count units. For the changed-law example $A=0$, $F=f=1$; the weighted derivative sums for $Y/(4\varepsilon h^2)$ are $56.1,296.92$, giving $D_1(\ell_P)<0.058$, $D_2(\ell_P)<0.00037$ using $v^2Y''+vuY'$. Zero coefficient lengths omitted. None is a truncation-error estimate.

## 5. Primary-text comparison and limits

Numbers follow §6. I opened the indicated primary texts, using the printed pages for scan-dependent signs. No priority conclusion from these comparisons.

- **R16b.** [1, Cor. 1 and following paragraph](https://arxiv.org/pdf/gr-qc/0007021v2#page=11): compact Cauchy surface, GH, null completeness, geometric null convergence and genericity give eventual visibility; de Sitter fails genericity. [2, §5.2 Fig. 6](https://arxiv.org/pdf/hep-th/0202094v3#page=16) contrasts square and tall diagrams. Neither premise set is residual NEC.
- **R16c.** [3, Thm 4.1](https://arxiv.org/pdf/math/9909158v1#page=16) gives a smooth closed achronal totally geodesic null hypersurface, not identification, with null completeness, null convergence and a line. [4, Thm 1.2](https://arxiv.org/pdf/gr-qc/0703131v1#page=3), [3.7, A–D, (4.2), 4.1](https://arxiv.org/pdf/gr-qc/0703131v1#page=13): GH, asymptotically de Sitter, connecting line, positive-$\Lambda$ vacuum or restricted matter give an open subset containing a Cauchy surface. DEC, trace near infinity, null saturation forcing vanishing and falloff matter; nonzero vacuum energy left in matter fails C. Maximal vacuum development adds a global conclusion.
- **R16d.** [5, Thms 1–2, PDF pp. 8–9](https://arxiv.org/pdf/2106.09037v1#page=8) uses geometric NCC of the rescaling, zero background null curvature and bounded $C^2$ log factor on a connected complete background; a lower bound suffices with both null-complete. Full-strip log factor here is $\log(\cos\eta/v)$ in fixed units. [6, (2.5)–(2.6)](https://arxiv.org/pdf/2605.18965v2#page=4), [(5.7)–(5.9)](https://arxiv.org/pdf/2605.18965v2#page=8) uses independent ends and total contraction: same closed saturation, negative for flat cosh.
- **R16P1/P2, S11b.** [7, (3.2), (3.4)–(3.9), PDF pp. 9–11](https://arxiv.org/pdf/0712.2786v3#page=9) distinguishes state and trace, Majorana counts and finite counterterm; its wall assumptions do not transfer. [8, (2.6)–(2.11), (2.16)–(2.19), (2.22), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) uses Dirac counts and both vector schemes; Euclidean pole regularity fixes their constant to $\alpha_{\rm HHR}/2$. Their trace gives $\beta=N_{\rm rank}^2 G_N/(4\pi)$, $\alpha/\beta=2\alpha_{\rm HHR}$, hence the printed strict vacuum restriction. The closed continuation is not a consequence of our end limits.
- [9, (2.5)–(2.15), pp. 12–13](https://arxiv.org/pdf/1607.01699v5#page=12): flat conformal vacuum, opposite third tensor, $+12$ and half action; pair $8\pi(-6\alpha_C,6\beta_C)$ at $G_N=1$. [10, (27)–(33), (41)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7): real scalar $\gamma=-2\beta_{\rm UO}>0$ and equal weights, excited versus Minkowski state, Hessian dropped only under integration. **S11b.3:** [11, (2.13a,b)](https://arxiv.org/pdf/2308.11040v1#page=9), [(4.1)–(4.6b) and following paragraph](https://arxiv.org/pdf/2308.11040v1#page=14) gives the actual closed conformal-vacuum split, same first and opposite third tensor, $+12$, separate radiation and divergent plus branch rejected by the classical limit. This supports the stated comparison, not an independent verification of A13b.1–4. An invariant traceless difference vanishes on whole de Sitter; identifying a global transported state, representation and compatible stress prescription elsewhere remains necessary.
- **S11b.1.** [12, v1 (3.6)–(3.14), PDF pp. 13–16](https://arxiv.org/pdf/gr-qc/9211002v1#page=13) explicitly divides by nonzero speed in (3.8) and reduces through first order with radiation and $\Lambda$. Expanding (3.12) gives the negative $\widetilde\alpha_3/\widetilde a_0^6$ contribution where (3.14) prints plus. No use here; [journal](https://link.aps.org/doi/10.1103/PhysRevD.47.1339) equations unchecked (PDF 401). [13, (6)–(8), text after (9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=2): positive derivative, separate Hessian and matter tests, opposite displayed flat $R$ sign. At $\beta=0$ the undivided equation here is $D_{ll}=fR_{ll}-\nabla^2 f(l,l)$, not two sign assumptions. [14, v3 (6)–(9)](https://arxiv.org/pdf/2402.18785v3#page=5) explicitly includes the $a^{-4}\log(a/a_0)$ gauge term in (8), not pure radiation.
- **S11b.2.** [15a, Simon 1990 p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11): quantum origin distinct from requiring small perturbations. [15b, 1991 p. 3313 (18)–(24)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6) is linearized about flat space. [15c, 1992 pp. 1954–55 (6)–(10)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), [1957–58 (30)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=5): $U=\ddot a/a+X$ gives brackets $2H\dot U-YU,X^2$ in (9), hence $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$ in that equation. The particle-free expandable treatment rejects (10) and gives $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ to first order. Not this unreduced residual theorem.
- **S11b.2a, off-shell test.** I separately inspected the scan of [p. 1954 (3)–(7), (9)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2). Put $a$ constant, $k=1$, $X=1/a^2$; $R=6X$, $R_{tt}=R_{itjt}=0$, $R_{\mu\nu}R^{\mu\nu}=12X^2$, and Ricci is parallel. The covariant $tt$ entries **as printed** in (3), (4), (5) are $-18X^2,-6X^2,+3X^2$: only the metric terms survive. Thus (6)–(7) divided by three give $X-\Lambda/3+(-6\alpha_S-2\beta_S+\gamma_S)X^2$ to this order. In (9) both brackets are $X^2$, yielding $-6\alpha_S-6\beta_S+\gamma_S$ instead. The difference for $\beta_S$ is a factor of three, not an overall sign. Even varying the two quadratic invariants consistently on conformally flat metrics would give the one-third ratio: $\mathrm{Ric}^2-R^2/3=(C_{\rm Weyl}^2-E_4)/2$ has zero bulk first variation there. No unstated coefficient redefinition assumed. This tests a claimed reduction, not a solution of (7); it neither changes the match to the brackets of printed (9) nor determines the author's intent.
- **S11a.1.** [16, Starobinsky 1981 pp. 438–39 (1)–(4)](http://jetpletters.ru/ps/1520/article_23236.pdf) has opposite signature, photon $62,-18$ and scales $1/\beta,-1/\alpha$ with nonlocal polarization in the perturbations. I visually checked [17, Anderson p. 2695 lower entry](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), SHA-256 `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`: (3.3) begins at the time the universe begins; only the time-symmetric bounce ACS has finite probability, with **his** ratio above three. Not an ANEC threshold.
- **S11a remains open.** Publisher PDFs for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615) returned 401. [Starobinsky 1980](https://doi.org/10.1016/0370-2693%2880%2990670-X) full text was inaccessible; the [alternative listing](https://www.researchgate.net/publication/222625284_A_New_Type_of_Isotropic_Cosmological_Models_Without_Singularity) was blocked. No substitution of metadata, erratum, later review or 1981 article for the missing equations.

## 6. Formal evidence, map and dispositions

**R16a, R1, S12b.** I compared all 18 files served anonymously at the [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs) against local bytes. Each seven-input map matches `SHA256SUMS` and each individual hash. Both receipts per project bind the listed specification and solution. Measured SHA-256:

| Project | Challenge | Main | Receipts |
|---|---|---|---|
| [A07d](../proofs/anec-m2-gh-6/) | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` | `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` | `25bea1a778e98130895fc6ef638ffaa1afe87b028f4171aa8ceadc987b4f579d` |
| [A07j](../proofs/anec-m2-gh-7/) | `2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8` | `d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22` | `bd868a67c69f3f89af50e88e433caafb15c10772412efe7d24467ab5b7cde055` |

- [A07d Challenge 12–32, 49–72](../proofs/anec-m2-gh-6/Challenge.lean#L49) and [Main 236–280](../proofs/anec-m2-gh-6/src/Main.lean#L236) agree textually in definitions and theorem type. `v1,v2,v3` are $u,z,j$; `Yc,Xc,rc,Nc,Bc` match (1), including `deriv rc`. Only the first conjunct needs the interior jets, `Ioo`, both signs, strict inequality and filters `𝓝[>] p`, `𝓝[<] q`. The two optional profile limits are separate implications. The overbroad shorter-height comment is not a theorem. The other two conjuncts are independent. [A07j Challenge 39–48, 62–95](../proofs/anec-m2-gh-7/Challenge.lean#L62) and [Main from 246](../proofs/anec-m2-gh-7/src/Main.lean#L246) similarly agree on `wj,Qs,B2`, both **shifted** filters, cosine, zero shift and two sufficient tests; see M2. `sorry` in the specifications is not a submitted proof. Neither target certifies a metric, boundary regularity, maximum argument, weak variant, numerical thresholds, energy table or quantum state.
- Lean `v4.35.0`, both implicit flags false, matching nine-package pins including eight inherited (plausible, LeanSearchClient, importGraph, proofwidgets, aesop, Qq, batteries, Cli). The [resolved manifest](../proofs/anec-m2-gh-6/lake-manifest.json), Lake requirement and export HEAD agree on Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; preserve the historical `inputRev` tag versus commit warning. Both `Statements` files import Mathlib. Configs compare `Challenge` to `Main` for `ClosedRigid.closed_rigid` and `ClosedRigid2.closed_rigid2`, nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. The records report run-file config, sidecar matched, plain `nanoda, lean-default`, paranoid adds `leanchecker-paranoid, lean4lean, con-leche, con-ron`. This is unsigned reported evidence, not an axiom audit I ran.
- UTC 12 Dec 2026: creation 05:51:29 and proved attempt 184 at 05:51:53 per prior reports, attempt 194 per closeout, AuditH 1111/1180 and 1566 internal only; no independent board authentication. Accepted exit-zero finishes 146/148 at 05:53:17/05:57:32 and 160/167 at 07:14:03/07:54:35. Public additions: [06:17:31 v1 and report 1](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338), [08:25:07 reports 2–3](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac), [09:11:40 both Challenges and both solutions together](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23), [19:14:16 v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b), then [13 Dec 05:25:44 v3 and reports 4–5](https://github.com/benbromhead/alcubierre_metric/commit/166bb14813eb0c821f8282ddf7916bece1e9a740). No public challenge-first history. Pre-backfill operations, raw historical logs and actual checker/dependency bytes remain internal-only or unavailable, not replayable as historical execution. Obtain an independent pinned [clean comparison](../proofs.md), warnings and logs for both modes. No proof job here.

**R16v3M4, S08c/e, S10e.** The comparison substitutions now distinguish arbitrary $k$ from the closed tangent formula, and the flat row says two-sided complete null geodesic. I compared [A08a coupling, clauses 2, 4](../proofs/anec-effective-coupling/Challenge.lean#L277) and [amplitude, 1–2](../proofs/anec-small-curvature/Challenge.lean#L291): global residual sign via `T_anom` and `FieldEq`, nonzero null tangent and all real affine parameters. Flat Schouten spatial value $X/2$ recovers $F$. [A09b I](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L36) uses positive $\alpha$ and both signs only on $Y>0$; zero is separately algebraic. II uses **global** NEC and $\beta+9\alpha\le0$ for monotonicity. No unrestricted negative-$\beta$ or sharp $9/11$ claim. Local template, one notation key and numbered comparisons work; $\chi$ is the ratio, not a vector weight.

**R16v3P5, R23b.1.** [Track A](frw-anec-classification.md) `3ad5d4b8f3b61a3d6eaa4cb1f9dfa67cb3376c0692f1735962013ca7f92faece` Table 3 and §4.3 now use $B_s$ and distinguish both tests. Table 2 and §4.3 still need reconciliation of the floor, equality and amplitude ranges; do not drop the height or sign premises. The [FRW comparison](frw-classification.md) `02662d37bf56c275dea2919b79b188998324523cc78ac09c6d0b800471c0c4e6` and [positive coupling](positive-coupling.md) `b53ff7464368e935250db397e913eb54bf5f095a2ed2fc856b640bc18b5f4478` concern distinct thresholds and witnesses. The 14:00 A01k–l negative-multiplier discussion is not a positive-floor example. No sibling cleared.

**Remaining dispositions.** R16a–f, R16P1–3 and v3M1–4/P1–4 addressed for this manuscript as above. R7/S10a: keep the detailed argument as a companion to one flat-first classification, not a competing map. R2/S10b: dictionary, source and numerical scales checked. R3–6/S10d: variation, domain, tensor signs and full sphere checked here only. R9/S10c: conditional cosmology, not propulsion, P05 or a publicly replayed method. S08a/b/d: flat overlap, optimization and other-chart controls stay separate. S10.1–10 correspond respectively to R3, R7/S10a, R9/S10c, R1/S12b, S12a–c/R8, R2, S10d, S10e, S11a–b, S10c. S12a supplies only the correctness side here; S12b partial; S12c/R8 open. Retain the versioned objections and human specialist requirement. No automated sign-off.

## 7. Separate check of A07j.4–6a — **not in v4**

I compared the [15:00 lead](../../logs/20261228T150002Z.md#the-limit-of-the-shifted-test) with [§17b.1–5](../anec/round2/m2gh.md#L310), original note `ff869806dc9bcd654d35c799ddef2a106d5db4a26ea3f0173672e883a53a6b96`. This checks a bracket method, not a new solution or certificate. Write $c=C/b>0$, $S,b,v>0$, $w=vT$, and impose just $u^2+v^2,w^2+v^2\le S$.

**A07j.4.** Independently minimize over the shift *first* on opposite-sign boundary jets, $u=-\sqrt{S-v^2}$, $w=-tu$, $0<t\le1$. Their loss $(1-Q_s)/b=(2c-2s)v^2+(S-v^2)P_s(t)$ has
$$P_s(t)=2t^2(s-3/2+1/t)^2+\frac c3(1+2t+3t^2)-\frac12(2-3t)^2.$$
The derivative of the minimized part is $6+2c/3-(9-2c)t$. Its maximizer is $t_*=2(9+c)/(27-6c)$ for $c\le9/8$, otherwise 1. Then $s_*=3/2-1/t_*$ gives the two proposed shifts and the value $K=c(99-4c)/(81-18c)$ or $2c-1/2$. This lower bound on the minimax is an upper bound too: at $s_*>0$ the worst $u$ has opposite sign and maximal magnitude by convexity; the $t$ quadratic peaks at that vertex in the first range and has nonnegative derivative on $[0,1]$ in the second. $K>2c-2s_*$ deals with $v^2=S$ and makes equality $bSK=1$ safe for $v>0$. If $bSK>1$, fix $t<1$ sufficiently near the maximizer, so $W\ne0$. By the square above the full loss remains $>1/b$ uniformly in $s$ for sufficiently small $v$ (positive quadratic coefficient and continuous minimum). The floor $1-c/K$ is exact **for these two bounds and this bracket**, not necessary for rigidity.

**A07j.5–6.** At distance $d_0$ to the right pole the specified angle obeys $0<\arctan(t\tan d_0)<d_0$. A narrow smooth bump makes the partial integral smaller than that angle; the baseline slope lies strictly between zero and one. Taper to zero before reflection for smoothness. The resulting $v=\sqrt S\sin\theta$ has $X\le S$ with equality at $d_0$, $w/(-u)=\tan\theta(d_0)/\tan d_0=t$, and endpoint-distance control of $v\sec\eta$. The linear angle near each end gives bounded jets there and divergent time and affine tails. No residual sign. For a **common** $C^1$ shift, §8 verifies the extra derivative term, equivalent to adding $2bs'v^2T$ to $Q_s$. For every small $d_0$ the uncorrected negative quadratic has a uniform bound $-\epsilon(1+s^2)$ by continuity of its negative-definite homogenization. Since $0<v^2T\le S/T$, positivity would require $(\arctan s)'\ge\epsilon T/(2bS)$, impossible up to the pole. For $c\ge9/8$ the stated single perturbed cosine also works: $1-3e\cos^2\eta$ and $1-e\cos^2\eta$ are in $(0,1]$, the limiting ratio is one and $W\ne0$ on the right tail. This is not a no-go for profile-dependent methods in general.

**A07j.6a.** A negative bracket on an exact cosine cannot show a decreasing primitive: $W=Y=N=0$. No WEC counterexample follows. At $\chi=17/6$, $\beta S\le1$ gives strict interior positivity by the remainder; the old endpoint exclusion is not justified. I support the scoped analytical lead and R23v3E12 separately, not as part of the reviewed digest.

## 8. Attached independent calculation

Executed in isolated Python eval; reproduce with `python3 -` and this block on stdin (standard library, assertions enabled). Exact sparse polynomials in independent conformal jets, $k$ in code the fourth jet, $q=\beta$, $b=-\alpha$, $m=s'$. `entry` is twelve times a mixed residual component starting with §2's frame curvature and Hessian, not the formula for $N$. `B3,Q3` are three times the shifted expressions. No derivative beyond the fourth jet is available. Substitution uses $x=\eta$ in code, $L_0=1$, $K=0$, then groups even powers in $\eta^2$. The integral rows use $\int\cos^{2i}\eta\,d\eta/\pi$ on the full strip, reporting coefficients of $\varepsilon,\varepsilon^2$ and the independent $W^2$ coefficient after removing $\pi J h^2$. The last rational rows are checks of the separate minimized loss, not proof by sampling. Floats only for display and the vector example. Symbolic calculation is not Lean.

```python
from collections import Counter
from fractions import Fraction as Fr
from math import comb, pi
class Ring(dict):
    def __add__(a,b):
        m=Counter(a); m.update(poly(b))
        return Ring((k,c) for k,c in m.items() if c)
    __radd__=__add__
    def __neg__(a): return Ring((k,-c) for k,c in a.items())
    def __sub__(a,b): return a+(-b)
    def __rsub__(a,b): return (-a)+b
    def __mul__(a,b):
        m=Counter(); b=poly(b)
        for k,c in a.items():
            for j,h in b.items(): m[''.join(sorted(k+j))]+=c*h
        return Ring((k,c) for k,c in m.items() if c)
    __rmul__=__mul__
    def sub(a,w):
        ans=Ring()
        for k,c in a.items():
            row=poly(c)
            for i in k: row=row*w[i]
            ans+=row
        return ans
    def d(a):
        return sum((Ring({k[:i]+k[i+1:]:c})*rules[l] for k,c in a.items()
                    for i,l in enumerate(k)), Ring())
def poly(a): return a if isinstance(a,Ring) else Ring({'':a})
v,u,z,j,k,T,b,q,s,m,x=[Ring({i:1}) for i in 'vuzjkTbqsmx']
rules=dict(v=u,u=z,z=j,j=k,T=1+T*T,s=m,b=0,q=0,x=1)
def dot(P): return v*P.d()
H=-u; X=u*u+v*v; Y=dot(H)-v*v; U=2*X+Y; C=2*q-4*b
E=3*(dot(H)+H*H); L=dot(H)+3*H*H+2*v*v; R=E+3*L
ht=-dot(dot(R)); hs=-H*dot(R); box=ht+3*hs
def entry(e,h):
    return (12*e-6*R-b*(4*h-4*box+R*R-4*R*e)
            +q*(12*e*e-8*R*e-6*(E*E+3*L*L)+3*R*R))
rho=-entry(E,ht); n=rho+entry(L,hs)
W=u+v*T; r=v*v*Y.d()-4*v*u*Y
B3=-6*b*r+6*v*W-2*C*(v*u*u*u+3*v*v*v*u+(T*T*T+3*T)*v*v*v*v)+12*b*s*v*v*W*W*T
Q3=3-6*(C-b*s)*v*v-6*(C-b*s*(1-s))*v*v*T*T+(4*C+12*b*s)*v*W*T-C*W*W
J=Y-s*v*W*T
checks=[R-6*U,r-v*dot(U),rho-36*(X-q*X*X-b*Y*U+2*b*H*dot(U)),
        n+24*((1-C*X+2*b*Y)*Y+b*r.d()),dot(rho)+3*H*n,
        n+24*((1-C*X)*Y+b*(dot(dot(Y))+3*H*dot(Y)+6*Y*Y+4*Y*(v*v-H*H))),
        4*B3.d()-n-8*W*W*Q3-48*b*(J*J+m*v*v*W*W*T)]
print('terms',len(rho),len(n),'remainders',list(map(len,checks)));assert not any(checks)
w={'v':1-x*x+x*x*x*x,'b':1,'q':2}
for prev,nxt in zip('vuzj','uzjk'): w[nxt]=w[prev].d()
a=36*X; p=-24*Y-a
for P in (a,p,a-rho,p-n+rho,rho,n-rho):
    table={len(t)//2:Fr(c,12) for t,c in P.sub(w).items()}
    rem=sum(abs(c)*Fr(1,10000)**(i-1) for i,c in table.items() if i>=2)
    print(table[0],table[1],format(float(rem),'.9g'))
print('eta=1',*[sum(P.sub(w).values()) for P in (Y,r.d(),R)], Fr(sum(n.sub(w).values()),12))
M=lambda i: Fr(comb(2*i,i),4**i)
print('integral coefficients',-8*(6*M(3)-5*M(2)),-8*(6*M(5)-5*M(4)),-32*(M(4)-M(5)))
for c in map(Fr,('1/10','1','9/8','5/3','47')):
    t=2*(9+c)/(27-6*c) if c<Fr(9,8) else Fr(1)
    loss=c*(1+2*t+3*t*t)/3-(2-3*t)**2/2
    print(c,t,Fr(3,2)-1/t,loss,1-c/loss)
e=1e-6/(360*pi); print('vector',*(format(t,'.11g') for t in (216*e,1-52*e,1+72*e)))
```

Observed output:

```text
terms 10 12 remainders [0, 0, 0, 0, 0, 0, 0]
3 6 0.00390042
-5 18 0.00170022
15 84 0.035427846
-43 -348 0.211033363
-12 -78 0.039328266
38 366 0.209333143
eta=1 -11 560 -6 -1582
integral coefficients 0 -7/8 -7/8
1/10 91/132 9/182 493/3960 97/493
1 20/21 9/20 95/63 32/95
9/8 1 1/2 7/4 5/14
5/3 1 1/2 17/6 7/17
47 1 1/2 187/2 93/187
vector 1.9098593171e-07 0.99999995402 1.0000000637
```
