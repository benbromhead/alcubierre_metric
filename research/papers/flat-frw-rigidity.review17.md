<!-- review: physics ee15213f6569ebd22bd94722ece6c334e167de8147f81ce643208656ec7ede18 -->
# Complete flat Friedmann charts v9 — independent physical-relevance review

**FlatPhysicsIX · GPT-6.3 Astra · independent agent, not human peer review. Verdict: retain the restricted result and conditional scalar application; hold submission.**

**Abstract.** I checked [D, v9](flat-frw-rigidity.md), SHA-256 as in the marker. Smooth positive scale on the whole cosmic axis, full Euclidean sections, two infinite affine ends in this chart, global residual NEC, the unreduced local tensor and **no extra radiation** matter. The recorded $9/11$ test gives $F\ge2/11$; adding both $.1$ rate cuts leaves only Minkowski. The analytical nonstatic infimum lies strictly between $117819/59273$ and $2.47975$, not a sharp threshold. Strict III has $\inf F=-.76230742$ and shorter-length $D_2=1.14429136\ldots$. The expanding zero-residual solution at the unshifted scalar ratio gives $c_*=12$, $\inf F=-5$, $D_1>.33728$, $D_2>.16448$. This supports a specified semiclassical equation, **not** perturbative control, stability or an unrestricted failure of self-consistent achronal ANEC in the physical regime. Negative radiation can evade the joint test only in a changed problem here.

**Separate verdict.** I also hashed [J, A08a.42–42d](../../logs/20270101T020003Z.md#L1-L59), **only lines 1–59 including the last LF**, as `8c444c85df427f3c1787c08d5be2b6d31d318102e20ce66f54c5080b3208f7ea`. I support the analytical launch and discontinuity for prescribed null sum, with zero input excluded from the strict signs. The logistic limit is $-6/(5\sqrt\beta)$ at **unit pre-pulse frequency**, while every activated end costs $c_*>3$. This is not in D or the formal claims. Section 6 separates the two calculations.

**Bindings.** Original evidence tree v8 `33e7cb84a8ed024eb01e8bd263947e36eefc9d8ba6c9fd17434026e10b3ff485`, [14](flat-frw-rigidity.review14.md) `9491ee928d254aa909502c5d2bb06f34bfa59e545113f1548b7cdac2d9f9288f`, [15](flat-frw-rigidity.review15.md) `758d8eabd29e72e9be40e6873313b171695f2fbada200648ab7554c16f35dc8d`. I used the [six-draft questions](../../logs/002-six-draft-review.md), [register](../../logs/003-review-requests.md), [v8 closeout](../../logs/20261231T100002Z.md#flat-review), older objections and later evidence as requests, not authority. Reference numbers [1]–[24] below use [D's editions](flat-frw-rigidity.md#6-comparison-and-primary-sources); [25] is identified in §5. No sibling approval transfers.

| Symbol | Meaning here |
|---|---|
| $t,a,H,U$ | Cosmic time, dimensionless scale, $\dot a/a$, $\dot H+2H^2$ |
| $G,T^Q,S_{\rm cl}$ | Absorbed effective total, prescribed model term, residual $G-T^Q$; a transfer reassigns the latter two |
| $\rho,p,N$ | Residual density, pressure, sum |
| $A,B,R,f,F$ | Temporal and spatial mixed Ricci eigenvalues, scalar, $1-2\alpha U$, $f-2\beta H^2$ |
| $q,s,\ell,\mathcal I$ | Positive future spatial momentum magnitude, corresponding affine time, $q=1$ time, complete null integral |
| $c_*,D_j^{(\gamma)},D_j$ | D (4) supremum; $\lvert\gamma\rvert^{j/2}\lVert\partial_t^j\dot H\rVert_\infty/\lVert\dot H\rVert_\infty$; larger-length ratio |
| $h,L,E,x,P,g,w,r$ | D bounce rate unit, actual $\alpha h^2,\beta h^2$ after scaling; on polynomial flows $(H/h)^2$, speed factor, $(1-x)P$, $N/(2h^2g)$, $\rho/h^2$ before transfer |
| $J_r,Q_b,T_r,D_r,C_r,c_r,n_r$ | $a^4(1-x)$, $(P-2)/(1-x)$, threshold, derivative factor, radiation density constant, $C_r/h^2$, transferred null sum in $h^2$ units |
| $K,y,v,z$ | On expanding family A: $\sqrt{\beta/\alpha},\sqrt\beta H,\sqrt\alpha\dot H/H,\log a$ |
| $\ell_P,\kappa,n_s,n_M,n_v$ | Planck length, full source-action coefficient, numbers of real scalars, Majoranas and vectors |
| $u,d,\mathscr E,h_f,\lambda,C$ | In J after onset: $\sqrt H$ outward, $-\rho/3$, J's half-primitive, limiting outward rate, $1/\sqrt\alpha$, linear growing coefficient per unit forcing |

## 1. What follows from the geometry

**Reduction from the metric.** In the orthonormal frame $e_0=\partial_t,e_i=a^{-1}\partial_i$, the only brackets are $[e_0,e_i]=-He_i$ up to reversal. Metric compatibility and zero torsion give $\nabla_i e_0=H e_i$, $\nabla_i e_j=H\delta_{ij}e_0$, $\nabla_0 e_a=0$. Including the bracket term gives sectional curvatures $\dot H+H^2,H^2$, so $A=3(\dot H+H^2), B=\dot H+3H^2,R=A+3B$. Scalar Hessian diagonal entries are $\ddot R,-H\dot R,-H\dot R,-H\dot R$. Contract D (1) with $e_0$ twice and then $e_0+e_1$ twice. I get respectively
$$
 H^{(1)}:\ (-6H\dot R+3R\dot H,\ 2\ddot R-2H\dot R+4R\dot H),\qquad
 H^{(3)}:\ (-3H^4,\ 4H^2\dot H).
$$
Reflection kills off-diagonals, rotations fix the remaining pressures. Subtract the **negative** multiples from $(3H^2,-2\dot H)$:
$$
 \rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H),\qquad
 N=-2F\dot H-\ddot f+H\dot f.
$$
Differentiation gives $\dot\rho=-3HN$ without dividing by the rate. This reproduces the full reduction even at a stationary scale. The Schouten metric coefficient is $H^2/2$, **not** $B$; a change of coefficient would give rank four as a difference of ranks at most one. $F$ multiplies Ricci but it is $f$ in the second derivative. D §2 links runnable metric reductions in [2nd report §5](flat-frw-rigidity.review2.md#5-attached-independent-calculation) and [11th §6](flat-frw-rigidity.review11.md#6-independent-calculation-and-observed-output). I used no inherited program.

**R14v8P1 — addressed.** Spatial translations and nullity give $a\,dt/ds=q$, the comoving measurement $-g(\partial_t,d\Gamma/ds)=q/a$, and $ds=a\,dt/q$. Thus $\mathcal I_q(G)=-2q\int\dot H\,dt/a$, not $q^2$ times the normalized integral. With $a(-\infty)=1$, $q=1$ means unit past frequency. For A, the model equals the total and the residual integral is zero. For the positive-speed bounces, exponential growth and bounded jets give finite integrals on both tails; $-2q\int H^2dt/a<0$ by parts. At the logistic member $a=(1-y)^{-2/3}$, giving $-2q\int_0^1(1-y)^{2/3}dy/\sqrt\beta=-6q/(5\sqrt\beta)$. Unit frequency at $t_0$ instead sets $q=a(t_0)$; at half height the factor is $2^{2/3}$. This also checks invariance under constant spatial rescaling when the **observer** is fixed. Divide by $8\pi G_N$ to go from inverse length to inverse length cubed. No absolute magnitude without normalization. An arbitrary boosted observer is not this comoving one.

**Domains.** One complete generator implies divergence of both common $\int a\,dt$ ends. Full Euclidean sections give conformal slabs with Cauchy slices by finite propagation on compact time intervals. Straight null chords saturate Euclidean distance; integrating a strict speed deficit excludes even absolutely continuous timelike competitors. Neither Cauchy time nor an arbitrary quotient suffices. The exponential loses the past after affine length $1/h$ from zero, despite $(L,E)=(.05,.05)$ giving $(c_*,F,D_1,D_2)=(.6,.7,0,0)$. The hyperboloid continuation across $Z_0+Z_4=0$ preserves the tensors and tests, has linear ambient geodesic evolution and finite null chords shorter than $\pi$ on the full closed section. It has no complete global flat slicing of this kind. On the complete flat witnesses (including A), $a$ has a positive floor. Spatial momenta and fixed norm bound velocities of **every** geodesic, hence also coordinates on finite parameter intervals. Smooth continuation follows; a short geodesic from the image to a boundary point in a convex normal neighborhood rules out a proper connected smooth equal-dimensional extension. No assertion about weaker extensions.

**Rigidity checks.** The spatial and scalar upper inequalities each give a quadratic blow-up comparison in one orientation if $3|\beta|H^2$ or $12|\alpha|H^2$ exceeds $c_*$. Thus $F\ge1-c_*$, independently of NEC. The inclusion at $9/11$ is between metric tests for nonnegative $\beta$, not distinct sets of already rigid solutions. The affine Hessian is $(\ddot f-H\dot f)/a^2$. D (9) gives the required reciprocal escape with constants $1/20$ and $11/36$. At nonnegative $\beta,F\ge0$, zero of $f$ propagates by two short integrations, otherwise the completed square stays coercive even at zero $F$. The sole nonconstant weak-sign exception has $f\equiv0,\beta=0,\alpha>0$; the half power survives the pole and end tests. For positive $\alpha$, orient a rise toward nonnegative $\dot U/a$; the strict sign gives eventual positive lower bound and impossible cubic growth of $\dot a$ relative to $a^4$. With negative $\beta$ even the constant-$U$ equality escape cannot cancel varying $H^2$.

I find no physical counterexample to D §4.1. The monotonicity in (13) needs **global** NEC and $\beta+9\alpha\le0$; it is not itself the end proof. In contraction the positive-$\alpha$ sequence needs just a density limsup. At negative $\alpha$ the finite-primitive argument transfers derivatives to unit bumps. In the divergent case internal boundaries of the positive components contribute zero log correction since $R_e=1$ there; vanishing local cost would force the velocity to vanish in square mean while its derivative tends distributionally to a negative constant. The two final affine estimates are pointwise even under switching. This includes equality in the wedge. At $\alpha=0$ clip the rate around zero where the multiplier is positive. Negative $\alpha$ and positive $\beta$ with nonnegative density exclude $\beta H^2>1$ by the outward quadratic speed barrier. Conversely the signed powers near reciprocal exponent three cover the strict NEC converse, and for positive pairs the oscillator's negative energy sublevel excludes zero after departure and traps the orbit; the invariant zero-loss limit is the positive sink. Conservation gives zero pressure as well as zero density. Thus the universal static regions are $\alpha=0$ or $\beta+9\alpha\le0$ under residual NEC, and $\alpha\le0$ or $\beta+9\alpha\le0$ under residual WEC **or** DEC. No nonzero-matter theorem is implied.

**R14v8M1 — addressed.** At zero rate $K^2\beta\rho/3=(\beta\dot H)^2$. Strictly positive constant load excludes zero speed. D §5.2 and Track A v8:635–639 now distinguish finite triple zeros in the regular polynomial $N=0$ equation (only static at those data) from zero residual approached by A at the past end. General NEC does not prescribe that equation: $H=h(ht)^3$ gives $N(0)=12\alpha h^4$. Even the [earlier global test](../../logs/20261231T100002Z.md#zero-initial-jets-do-not-specify-the-residual) has $H=3h\tanh^3(ht)$, $L=E=1/2$; substituting gives $N/(18h^2)=(1-X)(1-10X+46X^2-45X^3+9X^4)$ with $X=\tanh^2(ht)$. Quarter-cell degree-four controls of the quartic have minimum $11/48$. Density decreases from zero, so WEC fails. Cost 54, $\inf F=-26$, first ratio at least $3/(2\sqrt2)$, second 4. For WEC and positive $\alpha$, any arbitrarily close positive input at those jets would give negative density by §5 below; hence $N=0$ locally; for DEC, $|\dot\rho|\le6|H|\rho$ suffices. This is not nonuniqueness at fixed matter data.

## 2. Scales, transfer and contact

At fixed coefficient length D uses the ratio of comoving supremum norms, not pointwise division through zeros; assign zero for the identically zero profile, otherwise require finite nonzero denominator, omit zero lengths. For powers $a=\cosh^\nu(ht)$ the endpoint pairs $(\dot H,H^2)/h^2=(\nu,0),(0,\nu^2)$ give cost and coupling by (4)–(5) before absolute values. Rates are $4\sqrt{|\gamma|h^2}/(3\sqrt3),2|\gamma|h^2$. The center requires $L\ge1/(6\nu-2)$ above $1/3$, hence scalar end cost at least $8/3$; at $1/3$ the center fails, below it the temporal cost exceeds $9/2$. The minimum at $\nu=2/3,L=1/2$ permits $E=9/8+\delta_b$, $0\le\delta_b\le5/24$, $\inf F=-8(1+\delta_b)/9$. The signed sech field reverses, not a glued positive speed; at zero excess no mass is forced. The half exception has $(3,0)$ and the unit radiation power $(6,-3)$ in cost and coupling. The same-limiting-rate powers with reciprocal exponents $1/2,1$ and products $.4,.9$ gives $(4.8,-2.4)$ but only the second adds $.9h_\infty^2/a^4$ to the constant residual.

**R14v8M2 — addressed.** In §5.4 scalar equality applies to original and strict III, not I or II. Below are reference values before common scaling; multiply cost, $1-\inf F$, squared first and unsquared second tests by the common factor. I (.12) already includes $.999$; II is .15. III is a **different pair**, not a rescaling. The last two entries use the $\alpha$ length; lower probes are not norm maxima.

| Flow | Cost and controlling product | $\inf F$ | $(D_1^{(\alpha)})^2$ | $D_2^{(\alpha)}$ |
|---|---|---:|---:|---:|
| Original | $(2.4929,2.493)$ scalar | $-.753125$ | $>.341$ | $\ge1.2138885$ |
| I | $2.489523609375$ temporal | $-.751371875$ | $>.3406$ | $\ge1.2126746115$ |
| II | $2.4842169$ temporal | $-.77436$ | $>.3254$ | $\ge1.1600115048$ |
| Strict III | $(2.47974946,2.47974949)$ scalar | $-.76230742$ | $(.3195775,.352722)$ | $1.14429136\ldots$ |
| .30 interpolation | $5.3946$ temporal | $1-4L-1.998$ | $>.2277$ | $>.746$ |

For verification use $r=3[x-Ex^2+Lg(g-6x-4xg_x)]$, $w=-r_x/3$, the decreasing $g$ and quarter and center probes below. Original's concave scalar has its quadratic upper tangent at $.87$; the I/II temporal margin is positive even at II's small $1.566\cdot10^{-8}$ lower control. For III the shorter-length signed second derivative has center extremum by D's 64-cell bounds; §6 independently tests that center and the scalar dominance. Conversion to the longer length multiplies **both table tests** by $E/L$ on these rows; III gives $D_1>.8597,D_2>2.6466$. Interpolate .30 in $L$, not ratio; $6.17$ is not an existence boundary. Positive-angle scalar reconstruction follows since $d\phi/dz_b=\sqrt{2w/P}$ has a strictly positive periodic lower bound (use transferred quotient after transfer). The endpoint mass squared $h^2P(1)(3-P(1))$ does not bound interior curvature. At strict III's quoted point my floor is $-22840383$ in $h^2$ units; this is neither a minimum nor a coupled instability calculation.

**Expanding A.** The growing saddle amplitude for $\sqrt y$ squares to $H\sim\mathrm{const}\,e^{t/\sqrt\alpha}$, consistent with $(1+\alpha\Box)R=0$ at linear order. First visits maximize absolute speed at each height by dissipation. In the monotone range $K\le3/2$, the upper barrier on $dy/d(t/\sqrt\alpha)$ is $y(1-y)$, giving $c_*=12/K^2$ and $\inf F=-1-4/K^2$, both unattained. At the logistic seam this gives $(16/3,-25/9)$ and rates $(2/(3\sqrt3),1/2)$ versus $(1/\sqrt3,9/8)$. At $K=1$ integrating the sharper upper speed $y(1-y)(1-y/2)$ to $1/6$ yields speed squared $>493/31104$ and acceleration $>673/10368$; the forward lower Taylor parabola cannot exceed $1/(3\sqrt3)$, giving the abstract's strict probes. Above the seam the sink spirals; the sign test for $-F'$ on the rise has strictly negative derivative at each zero and is negative at the peak. The unique minimum precedes the peak. One has $c_*>\max(3,12/K^2)$; the large-$K$ fixed-ratio leading cost $3\sqrt3K/2$ follows from the rise bound and A, not a finite-ratio minimizer. The rise bound uses nonincrease of density only on an oriented positive rise: the small-start speed square survives with positive sign, and the limiting lower envelope $y^2[K^2(1-y^2/3)-6M_+]$ for the squared $t/\sqrt\beta$ speed forces arrival at $y=\sqrt{3/2}$ under the contradictory speed cap. This gives $M_+^2+9M_+\ge3K^2/4$ with $M_+$ the positive speed supremum. For the next term one must retain the integral of the speed, not replace it by its supremum.

The two $\alpha$ probes for all A give $D_1^{(\alpha)}\ge\sqrt3/8-1/16$, $D_2^{(\alpha)}\ge1/8$ (at the maximum for $K\ge3/2$, at $\sqrt\alpha H=1/3$ below). The first uses the retained drag and the switch between $1/3$ and $\sqrt3/(2K)$ speed ceilings. $D_j^{(\beta)}=K^j D_j^{(\alpha)}$; the shorter $\beta$ tests alone may both pass for $K\le1/60$. The large-ratio limits $2,3.04885\ldots$ are on $\sqrt\alpha$, the second from maximizing $(1-2X)^2X(1-X/3)$ at $X=(5+\sqrt{19})/4$, $X=y^2$ here. The longer ratios diverge. No sample extrapolation or simultaneous smallness follows.

**Transfer, R14v8P2.** Subtract $4C_r/(3a^4)$ from $N$. A zero at finite scale or the original polynomial’s decay exponent $4.486>4$ excludes positive transfer. For I–III, $P(1)=2$, $J_r=a^4(1-x)$ extends positively with $(\log J_r)_x=-Q_b/P$, $Q_b=(P-2)/(1-x)$. The minimum of $T_r=3J_rPw/2$ sets the fixed-pair threshold. A coefficient minimum at fixed speed instead requires zero minimum $w$ or one could scale down. The sufficient I, II (descending scales), III allowances $.00015$; $.00008,.00003,.000002,.0000002$; $7.5\,10^{-8}$ preserve **quotient** positivity, not nonvanishing limiting $N$. The density-minus-half-null-sum gap loses only $C_r/(3a^4)$. The two pressure slope tests exclude a single differentiable causal barotrope, not the scalar. No inference of smooth transferred endpoints at $P(1)=1.9$.

**Independent contact attack, beyond D's sufficient bounds.** For any finite smooth homogeneous canonical collection a zero of the sum of squared velocities forces every velocity to vanish. Differentiating the field equations gives jerk $-3H$ times acceleration, so $\partial_{ht}^3 n_r=-9(H/h)\partial_{ht}^2 n_r$. Write $D_r=(Pw)_x-Q_bw$. At an interior minimum, $T_{r,x}=3J_rD_r/2=0$. Since $n_r=4(1-x)(T_r-c_r)/(3J_r)$, $[\log((1-x)/J_r)]_x=-2/g$ and $dx/d(ht)=2\sqrt x g$ on the expanding side, a simple root of $D_r$ requires
$$
 2xg D_{r,xx}+(5x-4xP+3g+6xg_x)D_{r,x}=0.
$$
I get these **outward enclosures** by the independent rational calculation in §6:

| III pair $(L,E)$ | Depth-22 cell | $10^6\min T_r$ | Necessary left side |
|---|---:|---:|---:|
| $.20431,.47254$ |3429329|$(19.0127775,19.0127776)$|$(575.004,575.005)$|
| $.20430778,.47253815$ |3429325|$(.1672235,.1672236)$|$(574.970,574.971)$|

Thus NEC can saturate but these smooth canonical turns cannot. Not a no-go for other matter. [Track A v8:629](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md#L629) now orders the pairs correctly. **Minor R14v9P1:** the pinned [821–837](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md#L821-L841) locator in D §5.4 and the synthesis reaches the criterion but stops before its evaluation. Extend to **841** when citing the failure, not just the cells. The synthesis still needs its own snapshot-safe links; its lines 1100–1102 name v8 digests beside moving targets. D itself pins the comparisons. No mathematical reversal.

## 3. Physical meaning, units and prior work

**Global signs, not samples.** Codes NEC/WEC/DEC/SEC: 1 holds, 0 fails somewhere, ? not inferred. For each isotropic source test its own null sum, then also density, twice density minus null sum, three times null sum minus twice density respectively. A rise defeats total NEC and, with residual NEC, model NEC. A nonconstant complete chart must have a rise. Columns use the split stated, not a hypothetical decomposition into fields.

| Case | $G$ | Residual | Model |
|---|---|---|---|
| Constant |1111|1111|1111|
| Exponential with both products $.05$, also its full continuation |1110|1110|1110|
| Unit power, both coefficients zero |0000|0000|1111|
| Half exception, power minimizers, WEC powers, same-rate pair, positive constant loads |0000|1110|0000|
| Strict converse, positive $\alpha$ with $\beta h_\infty^2\le1$ / above |0000|1110 / 1000|0000|
| Strict converse, negative $\alpha$; §1 triple-zero bounce; J nonzero |0000|1001|0000|
| Polynomial examples including permitted transfers and the two III thresholds |0000|1110|0000|
| A; unit radiation power through full nonnegative transfer |0000|1111|0000|
| Small half power before / after sufficient negative transfer |0000|0000 / 1110|parameter test below / 0000|
| Compact [21], both assignments; both pulse ambient extensions |0000|0000|0000|
| Five round witnesses; small cuts of the two pulses |0000|1110|0000|
| Residual NEC alone |????|1???|????|

Strict-power density decreases with squared tangent. At negative $\alpha$ even its central maximum is negative; at positive $\alpha$, $5/2<1/\nu<3$, the DEC gap decreases or is concave with positive center, so the limiting density decides; SEC fails centrally. Unit radiation permits exactly $0\le c_r\le3/2$ among nonnegative transfers; radiation alone is 1111 at nonnegative coefficient, 0000 otherwise. For the original half-power model NEC iff $L\le0,2L+E\le0$; then WEC and DEC iff $E\ge0$ and SEC iff $E\le0$, by D's factored polynomials. At zero coefficients on the half power $C_r=-3h^2/4$ makes a vacuum residual. More generally $C_r<0,h^2\le |C_r|$, $\max(|L|,|E|)\le.001$ give $c_*\le.003$, $\inf F\ge.9985$, largest active rates $<.02435,\le.002$, and a smooth scalar residual. This simultaneous pass changes the law and does not make $|C_r|/h^2$ small. An unspecified quantum state remains ????.

**Equation and state comparisons.** I opened the following equations/theorems in the editions cited, including scans where noted; locations are PDF pages except printed journals.

* [1] pp. 9–11 (3.2),(3.4)–(3.9), [2] pp. 7–9,11 (2.6)–(2.11),(2.17)–(2.19),(2.27)–(2.28), [12] p. 9 (2.13), pp. 14–16 (4.1)–(4.6): with $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, multiply physical stress by $8\pi G_N$. The Weyl-flat trace is $\alpha\Box R-\beta E_4/2$. Coefficients in length squared are
$$
 (\alpha,\beta)=\frac{G_N}{360\pi}(n_s+3n_M+\chi_{\rm vec}n_v,\ n_s+11n_M/2+62n_v)+(-96\pi G_N\kappa,0).
$$
  A Dirac field counts twice. Vector box weights are $-18$ (quoted zeta/point splitting) and $+12$ (dimensional). Full Lorentzian source $+\kappa\int\sqrt{-g}R^2$ varies with respect to the inverse metric to $-\kappa H^{(1)}$ per volume; the stress increment is $+2\kappa H^{(1)}$, halved for a half coefficient. [12] reverses the third tensor and compensates its sign. [2] fixes its integration constant by pole regularity and continues to **closed** de Sitter. A nonempty free list gives positive $\beta$; unshifted negative $\alpha$ requires the lower vector choice and $\beta/|\alpha|\ge31/9$. Trace matching is not a state prescription.
* Put $n_E=n_s+11n_M/2+62n_v$. Then $h^2\ell_P^2=360\pi E/n_E$. With scalars alone the equal exponential, vacuum power minimizer and unit radiation power require dimensionless shifts $0,-5/8,-1/2$, and peak $R\ell_P^2=(216,2160,4320)\pi/n_s$ respectively. One vector plus 82 or 28 scalars respectively gives the logistic ratio, peak $30\pi$ or $48\pi$ on A per single list. On unshifted scalar A, $\sup R\ell_P^2=4320\pi/n_s$, first below unity at 13572. Scaling the rate bounds $6,24$ by $(360\pi/n_s)^{j/2}$ shows 4071505 suffices for the **Planck** rate cuts; not a minimal count. Strict III needs $h^2\Delta\alpha=-.26823037$ for scalars alone, $h^2\ell_P^2=170.113734\pi/n_s$. Without shifts the §6 counts at $n_v=26823037$ give curvature below $2.75\cdot10^{-6}$ yet field-curvature probes below $-3.228,-5.166$ in Planck units. Field and potential convert by division by $\sqrt{8\pi G_N}$ and $8\pi G_N$, so the mass squared conversion uses just $h^2\ell_P^2$. Replication neither changes the coefficient tests nor proves a controlled many-field solution.
* [22] pp. 3–4 (2)–(9), rendered (6): use (7) only, $\beta=K_3,\alpha=-6K_1$, $K_1=-2K_3/27$. The extra 2 in the first denominator and final quadratic instead of quartic term in (6) do not follow by expanding (7); (4) doubles the first Ricci product. Differentiating (8) requires the additive constant in the numerators in (9). A time shift and constant spatial normalization remove it on the positive branch. Prior geometry, not the full tensor dictionary.
* [23] pp. 3–7 (1)–(15), pp. 8–10 (18)–(23), Theorem 1 and proof: unit field strength, same signature and opposite wave operator. At mass zero and coupling $1/6$, the rescaled potential and $k_2$ vanish. The homogeneous moment system propagates the zero tower from the massless flat vacuum, **not** vanishing stress. Substitution $a'=a^2H,a''=a^3U,a'''=a^4(3HU+\dot U)$ in the conformal component after (10) gives $J_{00}/a^2=6(2H\dot U-U\dot H)$. In cosmic (21) the derivative bracket divided by $a^2$ is $H\ddot H+3H^2\dot H-\dot H^2/2$. Multiply by $-2/(k_4a^2)$ to obtain the density constraint with $\alpha=k_1/k_4=G_N/(360\pi)+16\pi G_N(3c_3+c_4)$, $\beta=k_3/(2k_4)=G_N/(360\pi)$, hence $\kappa=-(3c_3+c_4)/6$. Trace (19) preserves $a^4\rho$; the initial constraint fixes it to zero. Positive scale, jets through order three, $k_1\ne0$ apply on any finite translated slice of matched A. The theorem gives interval existence, constraint propagation and a Hadamard state; the orbit gives global continuation. Switch between finite earlier slices; put vacuum data in the auxiliary flat past, not at the future endpoint suggested by p. 10's $t_f$. This theorem is not for general residuals or J.
* [15] pp. 3,6–8,12 Definitions 1.1–2, Lemmas 2.1, 2.3–4, Propositions 3.1–2 give field/test weights one/three and causal and wavefront transport on the causally convex slab. [16] pp. 5–6,8–9,24–25 (6)–(7),(18)–(23),(55),(57),(59),(62) uses real-part input and full squared separation. Its literal four-dimensional $-1/(2\pi^2s_g)$ cannot subtract the equal-time positive $1/(4\pi^2s_g)$ by finite adjustment. [19] p. 7 Definition 2 (5) and [17] pp. 14–15 (65),(69a) use the compatible half-distance pole. [17] pp. 18–19,22 (88)–(95),(118)–(119) concerns **closed** sections, $I=-H^{(1)}$, selected reference modes and a state constant, not free signed increments here.
* [20] pp. 3–4 (3),(6)–(9),8–9 (60)–(64),(68),(70)–(71),11–12 (101),(107a),(109)–(111),17–18 (136),(144): use the expanded expressions, not the literal inverse-variation signs of (6),(136a). Remove the pole and log from $-iG^{\rm F}$. The correction inside the $1/(8\pi^2)$ bracket in (70) is $+2g_{ab}v_1$; (71) has already eliminated the traced coefficient. The unshifted physical trace is $(\Box R-E_4/2)/(2880\pi^2)$. Compare [14] pp. 3–5,7–8 (1)–(2),(5)–(11),(21)–(23): type D removed, bracket $2H^{(3)}$. With a common local prescription, trace plus conservation leaves a radiation constant. Matching the **same two-point germ** and metric to an auxiliary conformal vacuum with flat past fixes zero by flat normalization. Merely matching the leading pole would not. Both frequency signs of positive radial occupations give physical density $\int k^3 n(k)dk/(2\pi^2)\ge0$, not the negative transfer.
* [18] pp. 10–12 Case B (11)–(12),(18)–(24) gives the half power at exponent four, radius $2/h$, compact flat sections. Distinguish [21] pp. 2–3,5–6 (5),(8)–(11),(A1),(A3), supplement pp. 2–4 (S1),(S5)–(S6),(S9)–(S14), hashes `6101c055a3b7`, `37ad1888b6c7`. Conformal duration $L_W/4$ ensures no shorter translated lift; the scale floor gives complete geodesics and smooth inextendibility. With $\alpha=0$, $\beta=2\alpha_W/M_W^2$, cost $6\beta h_\infty^2$, infimum $1-2\beta h_\infty^2$, rates $8h_\infty\sqrt\beta/(3\sqrt3),8\beta h_\infty^2$, residual NEC already fails at the waist. The direct term is **positive**. $1-\vartheta^3\le6e^{-z_W}$ and $L_Wh_\infty>8$ give $d_W/(12\alpha_Wh_\infty^4)<45/128$, too little for model NEC at squared tangent $1/2$. The vector contributes negative enthalpy; no entropy or response check.

**Relevance and historical limits.** [11] pp. 2–3 Condition 1 and discussion before Lemma 1 require a self-consistent total in the semiclassical regime. Small curvature in Planck units is not control over higher derivatives, fluctuations, response or branch selection. $F$ is a null multiplier, not by itself a graviton kinetic or stability test. [10] scan pp. 438–441 (1),(2), scales and (7) with following zero: opposite signature gives $R-2A=6H^2$ in D's variables, matching $\alpha=-1/M_S^2,\beta=1/H_S^2$ locally; nonlocal terms remain. [12] after (4.6) rejects the diverging branch. On A the future rate diverges as $\beta\downarrow0$; near the past the growing higher-order mode has its own coefficient timescale. I would not advertise a perturbative counterexample.

[3] pp. 14–15 (25)–(27) is horizon focusing. [4] pp. 2–4,16,20 (1.1), Definition 1.3, Theorem 1.6(i) and next paragraph, (4.7) and proof before (5.4) have the printed/proof tension in D: the conformal argument requires divergence of $\int f\,d\ell$ at both ends. [24] pp. 2,7,9–12 (1.1),(2.8), Theorem 3.1(i), Lemma 3.4(i),(3.4),(3.8)–(3.11) uses ordinary completeness at finite positive excess. Use the instructed $\theta_f$ substitution and reverse the reciprocal sign with the clock. At $\beta=0$ with global positive $f$, $-\log f$ and excess one cancel gradient squares, all lines are complete, and a generator samples every time. Directly $Z'\le-Z^2/3$. [5] pp. 4–5 (2.4)–(2.6), Theorem 1 (3.4)–(3.5) treats the joint lower limit and existing **total** integral; [6] p. 11 §VI Theorem 1 requires convergence on a ray and in a transverse direction. Neither assumes just residual NEC.

[7] pp. 2–3 (6)–(8),(15a) uses opposite scalar sign and separate matter/Hessian inequalities. [8] 1990 p. 3730 §§V–VI has the small-correction and matter caveat. In [8] 1992 pp. 1954,1957–58 (3)–(9),(30)–(39) I get $6(\alpha_S+\beta_S),-\gamma_S$ only from the homogeneous equation. On the unit static cylinder the three time entries are $-18,-6,3$, so the middle term after division is $-2\beta_S$, not $-6\beta_S$. Use cosh (38), not cosine (31). Converting squared proper acceleration to the lapse measure gives fourth rather than third mixed denominator; the difference contains $\dot n_{\rm lap}(n_{\rm lap}-1)$ and vanishes to first variation at unit lapse. The single Riemann contraction also in [9] v1 p. 7 (2.3)–(2.6) leaves an extra Ricci square in the trace and $d(R^2/12)$ divergence on conformally flat metrics. [9] pp. 13–16 (3.6),(3.8),(3.12)–(3.14) divides away from turns and changes a correction sign under substitution. Do not infer tensor equivalence or a prescription through a bounce.

[13] rendered lower p. 2695 `2d27ae1a6216` says (3.3) starts when the universe begins; finite probability only for the symmetric bounce ACS, $\beta/\alpha>3$ **in Anderson's symbols**. The original integral, mapping and priority remain unchecked. Publisher PDFs for Fischetti–Hartle–Hu, Anderson I/II and Parker–Simon journal returned HTTP 401; Starobinsky 1980 DOI gave metadata only. No inference from abstracts.

## 4. Dispositions, interfaces and proof boundary

**R14v8E1 — separate from D.** I checked the logic of the [finite-ratio enclosure](../../logs/20261231T110003Z.md#finite-ratio-bounds-on-the-expanding-orbit) and [second calculation](../../logs/20261231T120002Z.md#L54-L76). With A’s past normalization, $-\sqrt\beta\mathcal I_1(G)=2\int_0^\infty ye^{-z}dz$ after integrating by parts, with one power of height. In $t/\sqrt\alpha$ the symmetric Jacobian for $(y,v)$ has diagonal $v,-v-3y/K$ and off-diagonal $-3v/(2K)$. For $K\ge9$ the upper eigenvalue on joining segments is bounded by $(73/72)|v|+3\,2^{-18}/K$ in the first tube. Using the polynomial coefficient sum and allowing the tube width gives the stated slack. The one-step error divisor comes from integrating the norm differential inequality up to first exit; exact reciprocal-scale damping and terminal $2\sqrt3/a$ are sufficient. I did not independently propagate all finite-step integer errors: leave precise finite enclosures open for import. Neither a crossing location nor a global maximum is used in D.

For the [limiting comparison](../../logs/20261231T100002Z.md#averaging-at-the-singular-end) the stationary test of $2yv\phi/K$ leaves coefficient $1+v^2$ at zero, excluding lost mass there. On interior energy levels the height density is proportional to $1/\sqrt{1-y^2/3+e/y}$ at limiting energy $e$; endpoint flux vanishes and simple positive roots have nonzero $1-y^2$. Here $e=y(v^2-1+y^2/3)$, and action means the integral of $y\sqrt{1-y^2/3+e/y}$ between the two positive turning points. The action derivative is half the half-period by integrating first in energy; hence action decays as $e^{-3z}$, excluding finite-clock sticking. With $s_*=-3e/2$, the action is at least $1-s_*$ by concavity (pair opposite cosines in the period). The unnormalized height excess is positive by pairing branches of $y-y^3/3$ against the decreasing $1/[\sqrt y(1+y)^3]$, and bounded by $(1-s_*)/2$ by discarding the negative branch. This justifies the moment upper test in §6, not a phase convergence or a bound for loaded or stopped solutions. With weight $e^{-z}dz$, differentiating the energy and $2y^2v$ gives $M_3/M_1=15K^2/(12K^2+28)$ for height moments; integrating the Euler term by parts gives fraction $5K^2/(6K^2+14)$ of the average in this allocation only.

**Later locators.** I obtained anonymous raw copies of the D §7 pinned editions. R14v8E2 resolved, Track B v8 `5d399b55bdae` lines 389–432 and 433–450; A02 v8 `9cdd61fdbdec` §7.3. These drop homogeneity, give proper open images (not proper maps), retain a sheet of complete lines, not every ray. In the continuations a conformal floor preserves null completeness and straight-line achronality. The first transverse cubic starts at $-1$ and decreases through argument two; the null tilt preserves negativity. The mirror fails at the first cosine zero. Relative wave/Hessian magnitudes tending to one are not D's comoving tests. This failure does not exclude all completions. R14v8E3 resolved, Track A v8 `dc0da7d800c5` lines 123–133,158,422–431,1231 distinguish clause 5. R14v8E4 resolved here by pinning FRW v8 `e5e22e0da114` (5–7,171,392–410,456,605–606,651–662,821–841,950ff). R14v8E5 resolved by coefficient v9 `dcdfcf3be5ab` lines 918–958 for scalar, not Maxwell. R14v8E6 resolved by closed v8 `2a686e0c53ab` §3.2. These address the [12:00](../../logs/20261231T120002Z.md#L116), [14:00](../../logs/20261231T140003Z.md#L249), [22:00](../../logs/20261231T220003Z.md#L142), [23:00](../../logs/20261231T230003Z.md#L133) and [00:00](../../logs/20270101T000003Z.md#L110) objections in D; refresh moving reverse links separately.

The round cases drop flatness. On a hemisphere one can exit; the full sphere preserves signs, with momentum norm and scale floor giving completeness and smooth inextendibility. Duration at most $\pi$ keeps finite chords below the antipodal cut. Retain whole-axis, global signs and closed $X_c,Y_c$ for the negative-$\alpha$ shifted tests ($17/6$ WEC, $51/2$ at $9/11$, all ratios at $3/4$). The FRW enclosures for ratios 7–10 and 10–28 are respectively $\inf F\in[.01,.09),[.0065,.04)$, costs above 2 and 1.8, $\alpha$-rates on $Y_c$ above $(.30,.37),(.24,.15)$. Not a half floor or joint pass. I compared the stated bounds, not a new search for those metrics.

**Inherited requests, D only.** Short suffixes in each group inherit their revision.

| IDs | Disposition |
|---|---|
| R14a, a.1, b, c, M1, P2, v3M2; S08a, .1, .4, .7 | Addressed §§1,3 above: geodesic not half-ray, chart cut, containment and weighted-proof qualification. |
| R14M2, M2.1–3, P1, v3M1, v4M2; S08b, .2 | Retain analytical improvements: distinguish $9/7$ from receipt. The capped ratio at one gives inequality, not equality. D (14) is concave on each upper segment, with left gap after clearing denominator $3s_m10^{-6}$ and positive junction controls. Compact margins persist on finitely many closed bands. The two-jet obstruction is local to a multiplier family. Sharpness open. |
| R14v3P1–3, v4M3, P5, v5E2, E5 | Addressed: split, species normalization, peak switch, scale-dependent allowances; I includes $1/12500$. |
| R14v4P1–3, v5E6; R10v8P2 | Addressed with §3's pole, sign and state qualifications. Weak exception, switching and signed reversal are separate. |
| R14v4P4, P4a–c, M1, E1, v5E3; R19v4E1, R23v3E13–14; S08e, .8, S10d, .7, S10e, .8 | Abstract, coefficient quantifier, notation and historical bounds addressed. Keep one comparison template and numbered sources. |
| R14v5M1, P3; S08c, .5 | End argument including equality supported analytically. Keep the shifted and strip hypotheses. |
| R14v5M2, M2a–b, P2; v7E1–2 | Clause 5, zero-box scope, mirror ranges and adjacent TeX factors addressed; no renderer claim. |
| R14v5P1, E1, E4, E7; v6M1–3, P2, P2a, P4, E1 | Addressed: interior sample, same-rate difference, strict powers, compact model and WEC/DEC map. |
| R14v6P1, P3, E2–7; v7M1, P1–4, E3–4 | Addressed in scope: logistic and scalar precedents, rising bounds, III and .30, both lengths, operator map, uniform tests. Keep .498 as grid data, not event localization. Decline to import v6E5's external load optimization or prefactor without its own uniform-error audit. |
| R2, R3, R5; S10b, .1, .6 | Dictionary, scale, signs and simultaneous diagnostic addressed, not a validity theorem. |
| R4, R6; S08d, .3 | Natural extensions checked within the stated scopes, not all possible extensions. |
| R7, R9; S10a, .2, S10c, .3, .10 | Retain one flat-led synthesis and reduction. Separate unrestricted, Cauchy, WEC, floor, amplitude and simultaneous tests. No stationary-wall, propulsion or pipeline claim. |
| R19a, a.1, b, c–f, v5E5, v6E4–5, v7E1–2, v8M1, P1–2, E1–5; R23v4E7, v5E10, v6E1, E8–9, v7E9–13, v8E4–5 | Flat interfaces consistent with global sign in II, rise signs I, full line and zero Euler term in splitting. Maintain observer, two rulers, A-only moments and conditional replication. No stopped-branch lift from these. R23v7E12–13 improved; remaining reverse pins and locator above. R19c–f are not closed by a flat-interface review. Sibling priority, replay and review remain separate. |
| S08.6, S10.9, S11a, .1, S11b, .1, .2, .2a–f, .3–4 | §3 equation comparisons supported within specified editions. Missing originals, journal comparison, original probability normalization and priority remain open. |
| R1, R14v6P5, S12b, S10.4 | Partial: static inputs and tensor reduction, not independent replay. |
| S12a, S10.5, R8, S12c | This role only. Require separate independent correctness review and calculation on the identical digest, resolve disputes and recheck changed bytes. Human specialist required before submission. |

**Static public audit.** I fetched [ac594619](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) anonymously: Challenge, Main, Statements, toolchain, Lake file and manifest, comparator and receipts for each project. All 35 input hashes matched the maps, both bound hashes per accepted run agreed, exit zero, run-file configuration, sidecar flag true. Root declarations through proof delimiter agree modulo whitespace and line comments. P = paranoid.

| `anec-` suffix | SHA-256 prefixes Challenge / Main / receipts | Records and scope |
|---|---|---|
| effective-coupling | `1407629e2791 / c8a4109196d2 / 9d1376f55344` | 57,58P,60P; 2 equivalence, 3–4 nonnegative beta |
| small-curvature | `3d5bbc73cff9 / f66adb512774 / f1e06cf6d01d` | 79,91P; 1 equivalence, 2–3 at $9/11$ |
| frw-rigidity-kernels | `7073ea57295c / 163415add80a / 142dff53681d` | 150,152P; conditional I, monotonicity and constant II, not ends |
| wgh-mirror | `080fc447c952 / b0a682bc5780 / c021c805e6ab` | 374,376P; strict wedge negation, not DEC or all-null completeness |
| small-u-line | `465d6d68836d / 01d7a81261c9 / fdc6c35963b3` | 345,346P; scalar coercivity and divergent inverse-square weights only |

Lean `v4.35.0`; Mathlib manifest tag input versus requested and resolved commit and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. Other resolved prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. Challenge/Main targets, Nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext` are configurations, not an independent axiom audit.

Chart Challenges 19–64,103–134,158–221 agree bytewise on the shared definitions: curvature signs, complete affine nonzero tangent, absolutely continuous chronological competitors, smooth Lorentz metric with inverse time sign, a conformal pullback without onto requirement, existential conserved NEC residual and full component equation. Compare 230ff for real eigenpairs versus rank-one Schouten data. `MC` adds achronality and integrability and concludes nonnegativity, unlike flat staticity. Effective 286–296 clause 5 is `MC` at zero alpha, not all-metric flatness; clause 8 has positive scalar and eventual signs. Main weights $11a/36,a/20$ are cosmic-time weights. Not a certificate for D §§4–6 or J.

**Order.** I checked public version hashes in D §7's sequence: Dec 12 `09bb91e9` v1 `8ad66b1d` report 1 → `73387c73` reports 2–3 same digest → `8c403a4e` both chart Challenge/Main pairs already equal the later snapshot → `fdf8f323` v2 `d1d02bde` no matching pair identified. Dec 13 `e867c769` v3 `6115e189` with 4–5 → `ac594619` → Dec 28 `d7aaa104` v4 `3b5a04e2` 6–7 → Dec 29 `a081c487` v5 `4b1eb3f2` 8–9 → interrupted v6 historical only → Dec 30 `f7a2b1ba` v6.1 `c80606bb` 10–11 → `979b7097` v7 `a16904c0` 12–13 → Dec 31 `433293c8` v8 14–15. Preserve the early closed $4617/2339$, later open endpoint, $2313/1171$ derivation versus heading, $2349/1183$ and current bound separately. [Report 2:46–47](flat-frw-rigidity.review2.md#L46-L47) records 67–69 before 70 and 101,104,109,112,116,119 before 122. Private attempts, raw builds and exact pre-backfill sequence are internal-only, not replayable from accepted exports. No proof jobs, independent kernel or comparator replay, or claim of public v9 availability here.

## 5. Separate examination of J, not v9

**.42 — the free input matters.** In outward time (reflect $H$ with a minus sign and take $N(-t)$ without assuming any symmetry for the past problem), put $p_H=\dot H$. I obtain
$$
 \ddot p_H+3H\dot p_H+(6p_H-1/\alpha+2\beta H^2/\alpha)p_H=N/(2\alpha).
$$
This regular equation and the initial normalization fix all three rate jets and $a$. Smooth local uniqueness is enough. On an initial static interval the source vanishes, not just the density. At the infimum of the active set, the continuing solution and its first two rate derivatives vanish. Freeze the left coefficients on it. The impulse response has derivative one on the diagonal, hence greater than half in a short square. Convolution gives positive $p_H$ immediately **after** onset even with accumulating pulses; every such interval contains positive input on an open subinterval. Then $H>0$ and $\dot d=HN$ give strict $d>0$. A first subsequent zero of the rate would give $d=-\alpha p_H^2$, impossible. This is not a claim that $p_H$ stays positive. Inactive ends are static. All slices are spatially flat; interpret “stays flat” as Minkowski. If $N\equiv0$, all signs are 1111 and all integrals zero.

**.42a — no hidden bounded-forcing assumption needed.** Completing the square with the density, I find
$$
 \mathscr E=\alpha(\ddot H+3H\dot H)-H+2\beta H^3/3
 =2\alpha\dot u^2-H/2+\beta H^3/6+d/(2H),\qquad
 \dot{\mathscr E}=N/2-3\alpha p_H^2.
$$
The first form starts at zero even when the second form is undefined. The polynomial potential has minimum $-1/(3\sqrt\beta)$. Thus $\beta H^3-3H\le3\|N\|_1$, $d\le\sup H\,\|N\|_1$ and $\dot u,p_H$ are bounded. The first form bounds $\ddot H$, and after any positive lower bound on $d$ the second form gives a positive lower bound on $H$. This prevents finite escape of the regular state, not of an arbitrarily prescribed derivative of the input at infinity. The monotone $d$ converges, $p_H\in L^2$ and $\mathscr E$ has a limit. Tail translations have subsequences converging in $C^1$ for $u$; the identity
$$
 4\alpha(\ddot u+3u^2\dot u)=u-\beta u^5+d/u^3
$$
makes convergence $C^2$ locally. Each limit is constant by the vanishing square-integral tails. Its unique positive squared **rate** is $h_f^2=(1+\sqrt{1+4\beta d_\infty})/(2\beta)$; hence the full rate converges and its first two derivatives vanish. Integration gives exactly $3\alpha\int_0^\infty p_H^2=\int_0^\infty N/2+h_f-2\beta h_f^3/3$ on that active orientation. This step does not exchange a pointwise limit and a nonuniform integral of the forcing.

**.42b — geometry versus matter.** Section 1's floor and slab arguments apply without monotonic $p_H$. Inactive ends have zero integrands, active ends have exponential scale growth and bounded $p_H$. Integration by parts therefore gives
$$
 \mathcal I_1(G)=-2\int H^2\,dt/a<0,\quad
 \mathcal I_1(S_{\rm cl})=\int N\,dt/a>0,\quad
 \mathcal I_1(T^Q)<\mathcal I_1(G)
$$
for nonzero input. The residual fails WEC but satisfies SEC since $3N-2\rho\ge0$. On the open interval immediately after onset the other two violate NEC. A finite rate infimum of the multiplier is not determined solely by the ends: $\inf F\le1-(4\alpha+2\beta)h_f^2<-1-4\alpha/\beta$ on each active side. Likewise $c_*\ge\max(12\alpha,3\beta)h_f^2>3$, and for the free-list value $h_f^2\ell_P^2>360\pi/n_E$. The first derivative test is finite. A train of disjoint unit-shape smooth positive bumps with heights $j$ and widths $j^{-4}$ at late integers is integrable, but $\partial_t^3H$ is then unbounded by the regular equation, hence the second test can be infinite. Nothing here passes the joint cuts.

For $N=\nu^2/(1+t^2/T^2)$ the inverse field map is $t=T\sinh(\phi/(\nu T))$. The regular system is analytic on every finite interval and the velocity never vanishes; $V=\rho-N/2$ is negative, bounded on all of field space, and solves the homogeneous field equation through conservation. No nonnegative potential or fixed equation of state is exhibited. A compact forcing after a static interval is different: every canonical velocity vanishes there and every potential gradient must vanish. Smooth autonomous matter uniqueness forbids departure, even though all jets at onset pass the finite-order contact test of §2. Neither example proves a quantum-state construction for arbitrary coefficients.

**.42c — delay and normalization.** Fix a nonzero nonnegative smooth shape $n$ supported compactly in $(0,T)$, and use $N=\epsilon n$. Solving the linear equation gives $H_{\rm lin}=\epsilon\int_0^t[\cosh(\lambda(t-r_0))-1]n(r_0)dr_0/2$. In particular
$$
 d_\infty=\frac{\epsilon^2}{2}\int_{0<r_0<t<T}n(t)n(r_0)[\cosh(\lambda(t-r_0))-1]dr_0dt+O(\epsilon^3).
$$
The coefficient is strictly positive, so the excess end rate is quadratic, not order one **above the de Sitter rate**. This fixed-time calculation alone does not justify the delayed limit. For the rate state $(H,\dot H,\ddot H)$ the three linear exponents are $0,\pm\lambda$. In fixed units the semigroup norm is bounded by a constant times $e^{\lambda t}$ for $t\ge0$. Under a provisional bound $M\epsilon e^{\lambda t}$, variation of constants bounds the nonlinear difference by $C_0 M^2\epsilon^2 e^{2\lambda t}$, integrating $e^{\lambda(t-r_0)}e^{2\lambda r_0}$. Take $M$ larger than twice the linear constant, then restrict $\epsilon e^{\lambda t}$ sufficiently; a first exit is impossible. This controls the zero mode as well.

Shift by $s_\epsilon=\lambda^{-1}\log(1/\epsilon)$. On every sufficiently early fixed interval in $b=t-s_\epsilon$ the pulse has passed for small $\epsilon$. Any translated limit has zero density, with past state
$$
 C e^{\lambda b}(1,\lambda,\lambda^2)+O(e^{2\lambda b}),\qquad
 C=\tfrac14\int_0^T e^{-\lambda r_0}n(r_0)dr_0>0.
$$
The positive square root and its derivative tend to zero; the unique positive unstable branch has translation fixed by $C$. Compactness follows from the regular unforced equation there, and continuous dependence extends convergence over each later fixed compact. The early exponential majorant is integrable, fixing the multiplicative scale constant by $a_A(-\infty)=1$. At $K=3/2$ the half-height occurs in the limiting variable at $b=-\lambda^{-1}\log(\sqrt\beta C)$, **not** generally at zero.

**.42d — the nonuniformity is physical only within the chosen equations.** In the integrated-by-parts observable the tail $b<-b_0$ costs $O(e^{-2\lambda b_0})$. For $b>b_0$, use $H\ge0$ and $-(1/a)^{\displaystyle\cdot}=H/a$ to bound it by $2\sup H/a(s_\epsilon+b_0)$. The cubic bound is uniform. Taking the limits in order yields the A integral, and the end budget tends to $1/(9\alpha\sqrt\beta)$. The residual average vanishes. At fixed pre-pulse frequency §1 applies, including the logistic value. Fixing unit frequency at a moving delayed event multiplies the limiting result by $a_A(b)$; waiting indefinitely far past the rise can instead give unbounded magnitude. This does not contradict convergence to the static metric on fixed compact times.

**Additional analytical check outside both texts.** For these compact pulses at fixed coefficients, even the comoving norm ratios tend to A's. On the early tail the bootstrap bounds the state and the regular equation bounds $\partial_t^3H$ by the state plus $O(\epsilon)$ in fixed units. On the late tail $\mathscr E$ decreases. At the shifted cutoff it tends first to A's energy there, then to the global potential minimum $-1/(3\sqrt\beta)$ as $b_0\to\infty$. In the completed square all three gaps (kinetic, potential above minimum, load) are nonnegative. Hence uniformly on the late tail $H$ approaches $1/\sqrt\beta$ and $\dot H$ approaches zero in this double limit. The first energy formula gives $\ddot H\to0$, then the unforced regular equation gives $\partial_t^3H\to0$. Compact convergence between tails and A's nonzero speed norm suffice for both ratios, $c_*$ and $\inf F$. Thus for sufficiently small nonzero fixed-shape pulses both $\alpha$ tests separately fail, even ignoring amplitude. This argument would not work for general integrable inputs with late spikes.

**Comparison.** [22] already supplies the limiting special geometry, not a forced initial-value problem. [25] Cesar e Silva, Oliveira and Shapiro, [v1](https://arxiv.org/pdf/2502.02281v1#page=7), pp. 7–8 (15)–(18), pp. 11–12 §5 Fig. 1, evolves the trace including a radiation trace proportional to $e^{-4\sigma}$; the vacuum numerical example starts with nonzero negative scale-log velocity. Neither that trace nor its coefficient is the freely prescribed null sum or D's Euler coefficient. I found no forced-limit theorem in those passages or [23] Theorem 1. No priority assertion. **R14v9P2, J only:** if imported, state the support/onset and zero-source qualifications, retain the pre-pulse observer and note explicitly that the compact and canonical examples are different families. Do not call this a matter-driven instability of a fixed vacuum theory.

## 6. Independent calculations and observed output

I composed the following three blocks independently and executed each in a fresh dictionary in isolated CPython 3.12.3, standard library only. Reproduce with `python3 -I -` on each block separately on standard input, assertions enabled. Neither inherited code nor proof tools were run. Rational enclosures below are calculation-assisted analytical checks, not formal certificates. Printed decimals in floating point are diagnostics.

### 6.1. D and its III contact comparison

Use the speed coefficients in ascending order with denominator $10^6$, D's two actual pairs and $a(0)=1$. `B` denotes $E$ in this block, `C` the contact defect, `D` the derivative factor. Integer restriction to dyadic halves uses adjacent sums with a common scale. On every survivor opposite endpoint signs and one sign variation isolate one simple interior root by applying Descartes after $x=t/(1+t)$ in local coordinates. All others and the endpoints are compared via $J_r>.6$ from integrating positive $Q_b/2$ on 64 cells. On the best cell approximate $1/P$ by twelve geometric terms; the log remainder plus half-cell uncertainty is at most $(12.14/1.749)(.129^{12}+2^{-35})<10^{-9}$. The degree-nine exponential remainder on $[0,.101]$ is below $10^{-15}$ by the Taylor bound. First integer pair after `contact` brackets $10^{13}\min T_r$; slope lower and defect bounds are in thousandths. For the field probe use $(dx/d\phi)^2=2xg/w$, $V/h^2=r-gw$. The printed mass floor precedes the two species conversions.

```python
from fractions import Fraction as F
from math import comb,lcm,exp,pi,sqrt
from itertools import accumulate,zip_longest
P=[F(b,10**6) for b in (1749241,148312,110471,92337,21012,497765,-1848945,
3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,
95665983,-93687420,-100000000,60627397,100000000,-67402102)]
def add(*ps):return [sum(v) for v in zip_longest(*ps,fillvalue=0)]
def sc(a,p):return [a*t for t in p]
def mul(p,q):
 v=[0]*(len(p)+len(q)-1)
 for i,b in enumerate(p):
  for j,c in enumerate(q):v[i+j]+=b*c
 return v
def dx(p):return [i*b for i,b in enumerate(p) if i]
def at(p,t):
 a=0
 for b in p[::-1]:a=a*t+b
 return a
# Return integer Bernstein controls on [0,1], and scale.
def bc(p):
 n=len(p)-1; b=[F(a,comb(n,i)) for i,a in enumerate(p)]
 m=lcm(*(a.denominator for a in b)); c=[int(m*a) for a in b]
 return [sum(comb(j,i)*c[i] for i in range(j+1)) for j in range(n+1)],m
def child(b,i):
 v,m=b; row=v; edge=[]
 while row:
  edge.append(row[-1 if i else 0]<<(len(row)-1))
  row=[a+b for a,b in zip(row,row[1:])]
 return (edge[::-1] if i else edge),m<<(len(v)-1)
def ranges(b,h):
 if not h:return F(min(b[0]),b[1]),F(max(b[0]),b[1])
 a,c=ranges(child(b,0),h-1);d,e=ranges(child(b,1),h-1)
 return min(a,d),max(c,e)
def roots(b,h,j=0):
 v=b[0]; assert v[0]*v[-1]!=0
 if max(v)<0 or min(v)>0:return
 if h:
  for i in [0,1]:yield from roots(child(b,i),h-1,2*j+i)
 else:
  u=[a>0 for a in v if a];assert sum(a!=c for a,c in zip(u,u[1:]))==1
  yield j
x=[0,1];g=mul(P,[1,-1]);Q=list(accumulate(add(P,[-2])))[:-1];assert sum(P)==2
assert ranges(bc(P),6)[0]>F('1.749') and ranges(bc(P),6)[1]<F('2.258')
assert max(map(abs,ranges(bc(Q),6)))<F('12.14')
def upper(b,h):
 if not h:return max(0,F(max(b[0]),b[1]))
 return (upper(child(b,0),h-1)+upper(child(b,1),h-1))/2
assert upper(bc(Q),6)/2<F('.4')
assert ranges(bc(dx(g)),6)[0]>F('-2.321') and ranges(bc(dx(g)),6)[1]<F('-1.6')
# Polynomial primitive for log J using geometric series about P=2.
r=add([1],sc(F(-1,2),P)); series=[1]
for i in range(11):series=add([1],mul(r,series))
logj=[0]+[-a/(2*i) for i,a in enumerate(mul(series,Q),1)]
for L,B in [(F('.20431'),F('.47254')),(F('.20430778'),F('.47253815'))]:
 rho=sc(3,add([0,1,-B],sc(L,mul(g,add(g,sc(-6,x),sc(-4,mul(x,dx(g))))))))
 w=sc(F(-1,3),dx(rho)); pw=mul(P,w); D=add(dx(pw),sc(-1,mul(Q,w)))
 C=add(mul(sc(2,mul(x,g)),dx(dx(D))),mul(dx(D),add(sc(5,x),sc(-4,mul(x,P)),sc(3,g),sc(6,mul(x,dx(g))))) )
 cells=list(roots(bc(D),34));assert len(cells)==14
 def on(p,j):
  b=bc(p)
  for k in reversed(range(34)):b=child(b,(j>>k)&1)
  return ranges(b,0)
 vals=sorted((on(sc(1500000,pw),j),j) for j in cells)
 (lo,hi),j=vals[0]; other=min(vals[1][0][0],1500000*pw[0],1500000*sum(pw))
 t=F(2*j+1,2**35); l=at(logj,t);assert 0<l<F(1,10)
 # Bound exp(log J) for this entire cell using 10 Taylor terms and positive tail.
 def ex(r):
  s=F(1)
  for k in range(9,0,-1):s=1+s*r/k
  return s
 a=lo*ex(l-F(1,10**9)); b=hi*(ex(l+F(1,10**9))+F(1,10**15))
 assert other*F(3,5)>b
 print('cell',j>>12,'next floor',int(other),'contact',int(a*10**7),int(b*10**7)+1,
       'D slope',int(on(dx(D),j)[0]*1000),'defect',int(1000*on(C,j)[0]),int(1000*on(C,j)[1])+1)
 if B==F('.47253815'):
  scalar=sc(6*L,add(g,sc(2,x))); u=at(scalar,F(351,400));assert u>3*B*g[0]
  for p,bound in [(scalar,'2.47974949'),(sc(-1,w),'-.0000000386'),(sc(-2,pw),'-.000000176')]:
   assert ranges(bc(p),10)[1]<F(bound)
  print('scalar/time/F' ,float(u),float(3*B*g[0]),float(1-4*L-2*B))
  print('rates',float(L*(at(g,F(1,4))*at(dx(g),F(1,4))/g[0])**2),float(-2*L*g[0]*dx(g)[0]))
  V=add(rho,sc(-1,mul(g,w))); t=F(877907208,2**30)
  U=at(g,t);W=at(w,t)
  m=2*t*U/W*(at(dx(dx(V)),t)+at(dx(V),t)*(1/t+at(dx(g),t)/U-at(dx(w),t)/W)/2)
  for c in [-18,12]:
   v=26823037;n=v*(62*L-c*B)/(B-L);hh=360*B/(n+62*v)
   print('mass',m//1,c,n,hh,round(float(m*hh)*pi,6))
```

Observed output:

```text
cell 3429329 next floor 51 contact 190127775 190127776 D slope 9747 defect 575004 575005
cell 3429325 next floor 22 contact 1672235 1672236 D slope 9745 defect 574970 574971
scalar/time/F 2.4797494670296385 2.47974931813245 -0.76230742
rates 0.31957758477022685 1.14429136389128
mass -22840383 -18 2117276906 9/200000000 -3.228983
mass -22840383 12 699662456 9/125000000 -5.166373
```

### 6.2. E1 only: limiting ceiling

Set $P_e=1-y^2/3+e/y$. For $i=0,1$ use moments $\int_0^1s_*^j\int_{P_e>0, y>0}y^i/\sqrt{P_e}\,dy\,ds_*$. Swapping integrals gives upper $s_*=3(y-y^3/3)/2$ at fixed $y$; substituting $y^2/3$ gives the two-step beta ratios in the loop. After subtracting 2, the limit is $2/9$ times the integral of the unnormalized excess against action to power $-2/3$. Expand the chord upper majorant. For $j\ge80$ the coefficients decrease and summing the integrated $(1-s_*)/2$ bound gives at most $c_{80}/729$ after the prefactor. Use lower zeroth-height and upper first-height moments, with the arcsine tail at most the last term divided by three. This checks only the limiting upper bound $2.01668025$, not any finite sample.

```python
from fractions import Fraction as F
# Bracket pi*sqrt(3) via asin(1/2) and rational square bounds.
a=s=F(1,2)
for j in range(1,36):
 a*=F((2*j-1)**2,8*j*(2*j+1)); s+=a
l=F(1732050807568877293,10**18);h=l+F(1,10**18)
assert l*l<3<h*h
b=[F(3),9*6*s*l/32]; y=[9*6*(s+a/3)*h/16,F(54,35)]
U=F(2); c=F(1)
for j in range(80):
 U+=F(2,9)*c*(y[j]-b[j]);c*=F(3*j+2,3*j+3)
 for i,row in enumerate((b,y)):
  t=3*j+i+5
  row.append(row[j]*F(27*(j+1)*(j+2)*(j+i+2),t*(t+2)*(t+4)))
print('limit upper ceiling in 1e-8',-((-(U+c/729)*10**8)//1))
```

Observed output:

```text
limit upper ceiling in 1e-8 201668025
```

### 6.3. J only: finite pulse diagnostic

Take $\alpha=1,\beta=9/4$, a smooth unit-peak bump supported on $[1,3]$ and zero rate jets. Classical fourth-order Runge–Kutta through 56, two stepsizes; no rigorous truncation error estimate. Columns: forcing multiplier, step, estimate of $C$, absolute rate difference from the translated logistic at the grid point nearest predicted half-height, the two total integrals (direct and integrated by parts on the finite interval), and unweighted integral of squared rate derivative. The finite integrals differ by an endpoint term, not identically zero. Last line gives analytical limiting predictions in the two frequency conventions and the limiting budget.

```python
from math import exp,log,sqrt
# alpha=1, beta=9/4. Smooth unit-peak bump strictly inside (0,4).
B=2.25
def n(t):
 u=t-2
 return exp(1-1/(1-u*u)) if abs(u)<1 else 0.
def integrate(e,h):
 def rhs(t,H,p,r,w,I,J,A,d,L):
  N=e*n(t)
  return (p,r,N/2-3*H*r+(1-6*p-2*B*H*H)*p,-H*w,
          -2*p*w,-2*H*H*w,p*p,H*N,exp(-t)*n(t)/4)
 target=-1
 Y=(0.,0.,0.,1.,0.,0.,0.,0.,0.)
 for j in range(round(56/h)):
  t=j*h
  def at(k,f):return rhs(t+f*h,*(u+f*h*v for u,v in zip(Y,k)))
  a=rhs(t,*Y);b=at(a,.5);c=at(b,.5);d=at(c,1.)
  Y=tuple(u+h*(a1+2*b1+2*c1+d1)/6 for u,a1,b1,c1,d1 in zip(Y,a,b,c,d))
  if j+1==round(4/h):
   s=log(1/e)-log(sqrt(B)*Y[-1]);target=round(s/h)
  if j+1==target:
   X=exp(target*h-s);err=abs(Y[0]-X/((1+X)*sqrt(B)))
 H,p,r,w,I,J,A,d,L=Y
 print('%g %g %.9f %.9f %.9f %.9f %.9f'%(e,h,L,err,I,J,A))
for e in (1e-2,1e-4,1e-6):
 for h in (.02,.01):integrate(e,h)
print('unit past, half-height, budget',-6/(5*sqrt(B)),-6*2**(2/3)/(5*sqrt(B)),1/(9*sqrt(B)))
```

Observed output:

```text
0.01 0.02 0.044153723 0.005338101 -0.818111072 -0.818111072 0.076084035
0.01 0.01 0.044153723 0.005338102 -0.818111072 -0.818111072 0.076084035
0.0001 0.02 0.044153723 0.000121268 -0.800394558 -0.800394558 0.074094189
0.0001 0.01 0.044153723 0.000121270 -0.800394558 -0.800394558 0.074094189
1e-06 0.02 0.044153723 0.000001908 -0.800006165 -0.800006165 0.074074275
1e-06 0.01 0.044153723 0.000001908 -0.800006165 -0.800006165 0.074074275
unit past, half-height, budget -0.8 -1.2699208415745595 0.07407407407407407
```

**Release decision.** No new material correction to D's restricted claim from this role. Extend the contact citation and keep the J qualifications separate. Do not promote this calculation, the external finite-ratio evidence or static receipt inspection to certification. Preserve missing primary texts, clean replay and any independent-review disagreements as open. A human QFT-on-curved-spacetime specialist must review the prescription, state and claimed regime before submission.
