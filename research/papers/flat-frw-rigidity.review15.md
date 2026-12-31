<!-- review: physics 33e7cb84a8ed024eb01e8bd263947e36eefc9d8ba6c9fd17434026e10b3ff485 -->
# Complete flat Friedmann charts v8 — independent physical-relevance review

**FlatPhysicsVIII · GPT-6.3 Astra · independent agent, not peer review. Verdict: retain the scoped geometric results; hold submission.** I read [D, the entire 1,086-line v8](flat-frw-rigidity.md), SHA-256 as in the marker. I find no physical counterexample to the stated flat implications. The matched unshifted scalar does give a nonperturbative candidate in a specified semiclassical prescription. It is **not** a small correction: $c_*=12$, $\inf F=-5$, $D_1>.33728$, $D_2>.16448$. Even the strict III scalar-residual bounce with $c_*<2.47975$ has $\inf F=-.76230742$ and shorter-length $D_2>1.14429$. Under global residual NEC and both affine ends, adding either variation cut to the recorded $9/11$ test cannot rescue a nonconstant flat solution. This is not a general theorem about quantum states, inhomogeneous charts or order-reduced gravity.

**Separate result:** [J, A08a.39–.39c](../../logs/20261231T100002Z.md#L1-L79), **only lines 1–79 inclusive with LF**, independently hashed `d27b818bffd6e11c9454e049098dde38beea30576ce52cd2649c8813c66912ed`. I support the normalized *effective-total* limit analytically. I get a further enclosure $2.01597630<L_\infty<2.01676023$ below, independently of the quadrature. **Neither J nor my enclosure is part of D or of a comparator statement.**

**Evidence.** Prior [v7](https://github.com/benbromhead/alcubierre_metric/blob/979b70976319c055552c98a42d8d966e92d48b0c/research/papers/flat-frw-rigidity.md) `a16904c0e7394bc586535147a11c545895bda8b1d0515f5e4a49453465a5dba8`; [12](flat-frw-rigidity.review12.md#7-dispositions-on-d-only) `eaf0539bf72f`, [13](flat-frw-rigidity.review13.md#9-request-dispositions-and-hold) `f6a5d4a2fd32`. I used these as requests, not verification. SHA-256 prefixes: [six-draft](../../logs/002-six-draft-review.md) `4003a69e8c58`, [register](../../logs/003-review-requests.md) `f7b883ed0645`, [v7 closeout](../../logs/20261230T190002Z.md#L200-L255) `b69a85403894`, [scalar follow-up](../../logs/20261230T200002Z.md#L44-L46) `2ef04bbf0a0f`, [mirror](../../logs/20261230T210003Z.md#L192) `40d9e800e1a1`, [rates](../../logs/20261231T060002Z.md#L281-L283) `ac85a7ff8c5d`, [moment and locator](../../logs/20261231T070003Z.md#L159) `7cda394fda16`. Comparison copies: [R19 v8](frw-classification.md) `e5e22e0da114`, [R23 v7](frw-anec-classification.md) `e394562d5e7a`, [round v8](closed-frw-rigidity.md) `2a686e0c53ab`, [R10](anomaly-classification.md) `dcdfcf3be5ab`, [R24](non-frw-anec-counterexamples.md) `4269cb3878d7`. Reference numbers below are D §6's throughout.

| Notation in this report | Meaning |
|---|---|
| $G,T^Q,S_{\rm cl}$ | Effective total, fixed curvature term, residual $G-T^Q$ |
| $H,U,N,\rho$ | Expansion rate, $\dot H+2H^2$, residual null sum, residual density |
| $f,F,c_*,D_j^{(\gamma)}$ | $1-2\alpha U$, $f-2\beta H^2$, joint mixed-Ricci/scalar cost, D §5.3 ratio of norms on $\sqrt{\lvert\gamma\rvert}$ |
| $K,y,z,v,E$ | On A only: $\sqrt{\beta/\alpha},\sqrt\beta H,\log a,\sqrt\alpha\dot H/H,y(v^2-1+y^2/3)$ |
| $e,l,h_+,P_e,T,I$ | Limiting energy, lower and upper height, squared speed, half-period and action in J |
| $t_*,\delta,D_*,L_\infty$ | $-3e/2$, relative half-width of height interval, unnormalized height excess, limiting $-\sqrt\beta\,\mathcal I(G)$ |
| $h,x,g_b,w_b,r_b$ | Bounce inverse time, $(H/h)^2$, $\dot H/h^2$, $N/(2\dot H)$, $\rho/h^2$ at reference pair |

## 1. What the equations establish

**Reduction.** An independently reproducible short derivation of D (6): take $e_0=\partial_t,e_i=a^{-1}\partial_i$. The only nonzero frame derivatives are $\nabla_i e_0=H e_i$, $\nabla_i e_j=H\delta_{ij}e_0$; include $[e_0,e_i]=-H e_i$ in curvature. The time-space sectional curvature is $\dot H+H^2$, spatial $H^2$, so the mixed Ricci entries are $A=3(\dot H+H^2),B=\dot H+3H^2$ and $R=6U$. Scalar Hessian entries are $\ddot R,-H\dot R$ in the covariant orthonormal components. Insert the two mixed eigenvalues into the quadratic $H^{(3)}$: time covariant component $-3H^4$, null sum $4H^2\dot H$. For $H^{(1)}$ the corresponding pair is $(-6H\dot R+3R\dot H,2\ddot R-2H\dot R+4R\dot H)$. All off-diagonals vanish by isotropy. Subtracting the **negative** multiples in (1) gives
$$
 \rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H),\qquad N=-2F\dot H-\ddot f+H\dot f .
$$
Taking a derivative gives $\dot\rho=-3HN$ even at zero rate. The pressure is fixed without dividing by $H$. The repeated Schouten coefficient is $H^2/2$, not $B$; $F$ multiplies the null Ricci term but **$f$** is differentiated. D §2 supplies two runnable metric-origin reductions; I did not execute inherited code.

**R14a, a.1, b, v3M2, v4P4/P4a; S08a, .1, .4, .7; R4.** Addressed in the abstract, §§1–5. With conserved spatial momentum magnitude $q>0$, a future generator has $dt/d\lambda=q/a$. The same two end integrals apply to every nonzero null geodesic. Full Euclidean slices in conformal time give a slab with Cauchy slices and straight lines; the strict speed deficit integrates to exclude even absolutely continuous timelike competitors. Completeness alone would not prove achronality on a quotient. The powers, flows and A have $a$ bounded below; finite affine intervals bound both coordinate velocities and positions for **every** conserved norm, giving smooth geodesic continuation. In a connected smooth equal-dimensional extension an open image with boundary would allow a short geodesic to leave it, impossible by uniqueness. This is not an arbitrary-regularity proof. The exponential loses the past after $1/h$ from zero at $q=1$, even though the full hyperboloid preserves all local tensors and has complete lines (finite arcs shorter than $\pi$). Taking $(\alpha,\beta)h^2=(.05,.05)$ gives $.6,.7,0,0$ for cost, infimum and rates. At $(.1,.05)$ the cost is $1.2$ with $F=.5$. On the entire time axis the spatial Ricci bound prevents escape past $3|\beta|H^2=c$ by the finite reciprocal quadratic integral, hence $F\ge1-c$. At $9/11$ this gives $2/11$ and the second theorem subsumes the first for nonnegative beta **as a test**, not a new necessity claim.

**R14c, M1, P2; v4P1, v5M2b; S08c, .5.** At $\beta=0$, the logarithmic expansion already has the focusing estimate $Z'\le-Z^2/3$ from $(2\theta+\sigma)^2\le3(2\theta^2+\sigma^2)$. Weighted splitting is consistent subject to §4 below. The non-strict exception with $f=F=0$ really requires $\beta=0,\alpha>0$: the short-interval zero argument works on both sides for nonnegative beta; the interior Riccati solution gives the half-power. For $\alpha>0,\beta<0$ constant $U$ cannot cancel a varying $H^2$ throughout a rise. The other negative signs require the independent end argument. No arbitrary-sign coupling theorem follows just from the recorded conjunct.

**R14M2, M2.1–.3, P1, v3M1, v4M2, v5M1/P3; S08b, .2.** Retain §§4.1–4.2 analytically. Global NEC, not only signs on rises, is essential to the monotonicity of $\Omega$. The finite-primitive argument averages unweighted derivatives; in the divergent case the estimate on positive components costs only their exterior log boundaries since $R_e=1$ at each internal zero. Exponential suppression of the affine density in the two alternative regimes is pointwise: switching between them is not a missing end condition. No assumption on the total integral is needed. At negative alpha the outward density barrier when $\beta H^2>1$ rules out WEC there; the positive-pair unstable arm has strictly negative finite-time oscillator energy, no finite-time zero of $H$, and zero pressure by conservation. Thus the exact universal region is $\alpha=0$ or $\beta+9\alpha\le0$, replacing equality by $\alpha\le0$ for WEC or DEC. Zero residual is allowed. Keep $9/11$ recorded versus $9/7$ and the open analytical bracket $(117819/59273,2.47975)$. The cap at ratio four needs an inequality, the join test uses $K^2\Delta$ in D's §4.2 notation, and a common strict gain needs finitely many compact branches. The two-jet obstruction is local to the multiplier; the power minimum $8/3$ does not minimize over all shapes. I have not recertified every Bernstein entry, optimized all speeds or audited the separate tiny-load prefactor.

## 2. Sources, signs and physical scales

**R14v7P1, P4; v6P1/P3/E2/E7; R2.** Addressed at D §§5.2, 5.4–5.5. [23](https://arxiv.org/pdf/2112.15050v2#page=9) pp. 3–7 (1)–(15), pp. 8–10 (18)–(23), Theorem 1(i)–(iii) and proof: same signature, opposite wave operator, unit normalization fixes their gravitational constant to $8\pi G_N$. The auxiliary equal-time moments vanish for the massless Minkowski vacuum and evolve homogeneously; they are not the renormalized tensor. At conformal coupling the potential in (6) and $k_2$ vanish. In cosmic variables, $a^{(3)}/a=\ddot H+3H\dot H+H^3$; the (21) derivative bracket divided by $a^2$ is $H\ddot H+3H^2\dot H-\dot H^2/2$. Multiplication by $-2/(k_4a^2)$ yields exactly the density constraint above for $\alpha=k_1/k_4$, $\beta=k_3/(2k_4)$. Independently $a''=a^3 U$, $a'''=a^4(\dot U+3HU)$ in conformal time give $J_{00}/a^2=6(2H\dot U-U\dot H)$ after (10). This fixes the finite shift to $16\pi G_N(3c_3+c_4)$, not a species change. (19) becomes the trace; (22) alone conserves $a^4\rho$ for zero trace. Constrained initial data are required. At $k_1\ne0$ the theorem gives an interval solution and Hadamard state, not the global orbit or its stability. The p. 10 vacuum sentence has $t_f$ where the past side requires $t_i$; two **finite** earlier slices suffice even with infinite past. The conformal kernel supplies a global matching choice, not uniqueness of states from coincident data. Their p. 18 discussion of Figs. 5–6 concerns oscillatory numerical histories near degeneracy, not J.

[22](https://arxiv.org/pdf/gr-qc/0505103v1#page=3) pp. 3–4 (2)–(9): (4) doubles the first Ricci product; (6) prints $2\dot a/(2a^2)$ and $-3\dot a^2/a^2$, unlike expansion of (7). Use (7) alone with $\beta=K_3,\alpha=-6K_1$ and $K_1=-2K_3/27$. Differentiating (8) introduces the missing additive constant in both numerators of (9); time translation and spatial normalization remove it on the positive branch. Then $a=(1-y)^{-2/3}$, giving $-\sqrt\beta\mathcal I(G)=2\int_0^1(1-y)^{2/3}dy=6/5$. This is a prior special solution, not a tensor, field-count or stability precedent for every ratio.

**R14v7P2, P3, M1, E3; R3, S10.1.** Addressed §§5.2–5.4. On the first rise at $K=1$ substitution of $y(1-y)(1-y/2)$ leaves the positive defect $y^4(1-y)(7-5y)/4$. Damping the squared-speed difference thus gives the upper barrier. Integrating it to $1/6$ gives squared speed $>493/31104$, slope $>673/10368$; the quadratic tangent bound gives the two numbers in the abstract. At general $K$, retaining drag at the quarter probe and switching from $m_\circ\le1/3$ to $Km_\circ\le\sqrt3/2$ at $3\sqrt3/2$ gives $D_1^{(\alpha)}\ge\sqrt3/8-1/16$. The speed-maximum and $h_\circ=1/3$ probes give $D_2^{(\alpha)}\ge1/2$ above the logistic seam and $\ge1/8$ below. The $K\ge10$ first probe is stronger still. At large $K$ the full-visit acceleration envelope reaches magnitude $\sqrt3$ at the limiting turn; maximizing $(1-2X)^2X(1-X/3)$ gives $(5+\sqrt{19})/4$. Thus the $2,3.04885\ldots$ limits are on $\sqrt\alpha$ only; multiply by $K^j$ on $\sqrt\beta$. For $K\le1/60$ the latter passes alone, by $6K,24K^2$, not both rulers. Through $K=3/2$ the cost and coupling infimum are $12/K^2,-1-4/K^2$ (limits). Above it the focus overshoots; decreasing visit energy and the downward crossing of $T_\circ$ put the unique minimum before the first peak. D correctly leaves the old .498 offset as a grid observation, not an event localization or bound. No competitor-wide derivative theorem follows.

**R14v3P3, v4P2, v5E6; S10b, .6.** In $\hbar=c_{\rm light}=1$ multiply physical stress by $8\pi G_N$, $\ell_P^2=G_N$. Tracing (1) gives $\alpha\Box R-\beta E_4/2$. Per real scalar, Majorana, vector, in units $G_N/(360\pi)$ the weights are $(1,3,-18\text{ or }12)$ for alpha and $(1,11/2,62)$ for beta. A full Lorentzian source coefficient $+\kappa R^2$ contributes $2\kappa H^{(1)}$, hence $\Delta\alpha=-96\pi G_N\kappa$; halve for a half coefficient. The two vector conventions differ by 30. One vector plus 82 or 28 scalars gives $9/4$; a lone lower-convention vector has negative alpha and $\beta+9\alpha<0$. A nonempty list does not give $\beta\le0$. For one matched unshifted scalar on A, $\sup R\ell_P^2=4320\pi$; additive copies first lower it below one at 13572, and 4071505 suffice for both Planck-length rate tests. This changes neither coefficient-length tests nor the linearized growing mode $(1+\alpha\Box)R=0$. No many-field state or error bound follows. Strict III's two unshifted lists give tiny scalar curvatures in Planck units but field potential curvature below $-3.228,-5.166$ at the stated point; see §6. The field is divided by $\sqrt{8\pi G_N}$ and the potential by $8\pi G_N$, so these factors cancel in its second derivative. Local negative curvature of the potential is not a coupled instability calculation.

**R5; R14v3P1–2, v4M3/P3/P5, v5P1/E1–2/E4–5/E7, v6M1–3/P2/P2a/P4/E1/E3–6.** Retain D §§5.1–5.4 with the following scope. Codes are global NEC/WEC/DEC/SEC in order, 0 fails somewhere, ? not determined. Isotropy reduces the tests to $N$, then respectively $\rho$, $2\rho-N$, $3N-2\rho$ with appropriate NEC. In a bounce $\dot H>0$ defeats the total and, if $N\ge0$, the model as well.

| Case | $G$ | residual | model |
|---|---|---|---|
| Static |1111|1111|1111|
| Two positive exponential pairs above |1110|1110|1110|
| Exponential, zero pair |1110|1110|1111|
| Half-power vacuum; minimizing powers; WEC powers; original and I–III, including displayed permissible positive transfers; .30 interpolation |0000|1110|0000|
| Strict converse powers, positive alpha, $5/2<1/\nu<3$ |0000|1110 if $\beta h_\infty^2\le1$, else 1000|0000|
| Strict converse, negative alpha |0000|1001|0000|
| Unit radiation power through complete transfer; expanding A |0000|1111|0000|
| Unit power at zero pair, unmodified |0000|0000|1111|
| Small half-power after fixed negative transfer |0000|1110|0000|
| Compact [21], both splits; two pulse ambient continuations |0000|0000|0000|
| Small cut pulses, five round witnesses |0000|1110|0000|
| Residual NEC alone |????|1???|????|

The unmodified small half-power has 0000 residual. Its local model NEC needs $\alpha\le0,2\alpha+\beta\le0$; then WEC and DEC iff $\beta\ge0$, SEC iff $\beta\le0$. Radiation itself has 1111 for nonnegative constant, otherwise 0000. An unspecified quantum state's signs are ????; a trace match is not a tensor assignment.

* Strict-power density decreases in $\tanh^2(ht)$; its negative central maximum for negative alpha explains SEC without WEC. For positive alpha the DEC gap is decreasing or concave with positive central value, so the limiting density decides. At equal limiting-rate products $.4,.9$ only the second of the two profiles adds $.9h_\infty^2/a^4$ to the shared $.3h_\infty^2$. The power minimizers have $\inf F=-8(1+\delta_b)/9$, $D_2^{(\alpha)}=1$; the signed sech field reverses smoothly. Both rates on any power follow from $4\sqrt{|\gamma|h^2}/(3\sqrt3),2|\gamma|h^2$. The large-fixed-ratio leading bound is not a finite-ratio optimum; .30's $6.17$ concerns only interpolation ($c_*=5.3946$, $D_2>4.6$), not WEC existence.
* Original and III have scalar peaks; I and II time peaks. For original/I/II respectively, divide cost and $1-\inf F$ by the common scaling to get $((2.4929,2.493),1.753125)$, $(2.489523609375,1.751371875)$ and $(2.4842169,1.77436)$. Even their scaled shorter-length second tests exceed one. The signed-angle prescription gives a smooth positive potential because the angular derivative stays strictly positive, and conservation gives the field equation. The mass at the ends is $h^2P_b(1)(3-P_b(1))$, not an interior bound. The barotropic slope obstruction does not exclude this field.
* Positive radiation allowance is zero at original null zeros or on the original speed with $2P_b(1)>4$. For I–III the threshold uses $3P_b w_b J_r/2$ with the **scaled** null quotient where applicable. The tabulated intervals are sufficient, not optimal; contact needs the separate third-derivative condition. No adoption of sharp saturation or fractional-endpoint claims. Conversely a fixed negative transfer changes (1): $m_p\le.001$, $h^2\le|C_r|$ give $c_*\le.003$, $\inf F\ge.9985$, largest-length ratios at most $.02435,.002$. No negative-occupation state has been produced. For [21], the direct term is **positive**: the alternating/product bounds imply $d_W/(12\alpha_Wh_\infty^4)<45/128$, so the changed model fails at squared tangent $1/2$, residual already at the waist. The torus period quadruples conformal duration; no translated lift shortens a finite chord. A scale floor gives smooth completeness as before.

## 3. Interfaces and outstanding editorial requests

* **R14v7E1, E2, E4; v5M2/M2a/P2; S08d, .3; R4, R6.** Addressed: explicit TeX spacing between the bracket and parenthesis in both products, [mirror 382–443](non-frw-anec-counterexamples.md#L382-L443), [scalar 918–958](anomaly-classification.md#L918-L958). For [A02 §7.3](small-curvature.md#L585-L593) the cubic at one is $-1$ with negative derivative through two; the negative transverse tilt persists. The mirror instead fails at the ambient cosine zero. These proper open cuts have complete sheets, not all generators. The lines remain achronal under conformal continuation with infinite null lengths; failure of the global residual condition there proves no unrestricted impossibility. Wave/Hessian magnitudes tending to one are not FRW ratios. On the full sphere finite arcs below the antipodal cut remain minimizing; the hemisphere can lose endpoints. Under the whole-axis round strip hypotheses, negative alpha, positive beta, duration $\le\pi$, [round §§3.1–3.2](closed-frw-rigidity.md#L262-L285) distinguishes WEC through $17/6$, $9/11$ amplitude with NEC through $51/2$, and the separate half floor. No flat staticity follows. [Five recipes](frw-classification.md#L603-L606) have infima below $.09$ or $.04$, cost above 2 or 1.8 and both rates above $.1$; no extrapolation to all speeds.
* **R19a–b, v5E5, v6E4–5, v7E1–2, v8M1/P1–2; R23v4E7, v5E10, v6E1/E8–9, v7E9/E12.** [R19 lines 5–7, 171](frw-classification.md#L5-L7), [456](frw-classification.md#L456), [950–957](frw-classification.md#L950-L957), [R23 Table 2a](frw-anec-classification.md#L115-L129), [499](frw-anec-classification.md#L499) and [596–612](frw-anec-classification.md#L596-L612) agree on the relevant premises, end argument and zero-residual converse. R19's $D_j$ in its A comparison uses the alpha ruler, not D's maximum. **R14v8P1 (minor):** when comparing integral magnitudes specify observer normalization as in §5 below; no sign change. **R14v8P2 (handoff):** R23 [1053](frw-anec-classification.md#L1053) binds old versions. Its live [614](frw-anec-classification.md#L614) range 779–821 now starts in the closed calculation and ends *before* the III contact numbers. Rebind to [821–837](frw-classification.md#L821-L837) or pin historical R19, update the flat digest on merger. R19c–f and other sibling reports are not closed here.
* **R14v4M1/E1/P4b–c, v5E3; R19v4E1, R23v3E13–14; S08e, .8; R7, R9, S10a, .2, c–e, .3, .7–8, .10.** One cosmology synthesis, one notation table, shared reduction and numbered sources. Keep separate unrestricted, Cauchy, WEC, specified coupling floor, amplitude and simultaneous-rate cells. No new cell from a large-amplitude orbit. Keep the early left-closed versus later open $4617/2339$, the v4 intermediate heading versus actual $2313/1171$, then $2349/1183$ and later strict bracket distinct. No P05, propulsion or pipeline claim. No sibling sign-off.

## 4. Primary comparisons and formal boundary

I opened the primary passages, not just abstracts. Numbers follow [D's versioned bibliography](flat-frw-rigidity.md#L1024-L1049); [22–23] are discussed above.

* [1](https://arxiv.org/pdf/0712.2786v3) pp. 9–11 (3.2), (3.4)–(3.9) separates the state term and counts Majoranas. [2](https://arxiv.org/pdf/hep-th/0010232v4) pp. 7–11 (2.6)–(2.11), (2.18) and following, (2.27)–(2.28) counts Dirac fields, gives both vector choices, fixes the constant by pole regularity and continues to **closed** de Sitter. [12](https://arxiv.org/pdf/2308.11040v1) pp. 9, 14–16 (2.13), (4.1)–(4.6) reverses the third tensor and compensates its sign, uses $+12$ and rejects a divergent branch in a specified closed model. [14](https://link.aps.org/accepted/10.1103/PhysRevD.87.081901) pp. 3–5, 7–8 (1)–(2), (5), (11), (21)–(23) removes type D terms; the 4D bracket is twice $H^{(3)}$.
* [3](https://arxiv.org/pdf/gr-qc/9503020v1) pp. 14–15 (25)–(27) is the horizon log correction, not the cubic. [4](https://arxiv.org/pdf/1707.09058v2) pp. 2–4, 16, 20 (1.1), Def. 1.3, Thm 1.6(i) and next paragraph, Lemma 4.2(2), before (5.4): the printed hypothesis at dimension five omits weighted completeness but the conformal step uses it. For $\psi=-\log f$ the extra parameter is $\int f\,d\ell$. [24](https://arxiv.org/pdf/2510.26675v1) pp. 2, 7, 9–12 (1.1), (2.8), Thm 3.1(i), Lemma 3.4(i), (3.4), (3.8)–(3.11) uses ordinary completeness for excess one; use $\theta_f$ per the text before (3.8), reversing clock for the reciprocal sign. Full lines sample every time. [5](https://arxiv.org/pdf/2605.18965v2) pp. 4–5 (2.4)–(2.6), Thm 1 (3.4)–(3.5) distinguishes joint lower limit and existing integral of the total. [6](https://arxiv.org/pdf/2608.29556v4) p. 11 §VI Thm 1 needs convergence along the generator and in a transverse direction. Neither tests the residual. [11](https://arxiv.org/pdf/0705.3193v2) pp. 2–3 Condition 1 and before Lemma 1 concerns a self-consistent system in its semiclassical regime, not an arbitrary split.
* **S11b, .1, .2a–f, .3–4.** [7](https://arxiv.org/pdf/0708.0411v2) pp. 2–3 (6)–(8),(15a) uses the opposite scalar and separate Hessian and matter signs. [8, 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) p. 3730 §§V–VI has a matter caveat. [8, 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) pp. 1954, 1957–58 (3)–(9),(30)–(39): only (9) supports $6(\alpha_S+\beta_S),-\gamma_S$. At unit static radius the second tensor gives $-6/3$, not $-6$. A single Riemann contraction leaves a Ricci square in its trace and the $d(R^2/12)$ divergence defect. Squaring $\ddot a/n^2-\dot a\dot n/n^3$ and multiplying by lapse gives mixed denominator $n^4$, not printed $n^3$; the difference is quadratic about unit lapse. The separate highest-jet test is not needed to infer this. The expandable branch in (37)–(38) is additional physics. [9](https://arxiv.org/pdf/gr-qc/9211002v1) pp. 7, 13–16 (2.3)–(2.6),(3.4)–(3.15) agrees on the single-contraction issue, has reversed third tensor, divides at nonzero speed in (3.8), and the correction sign changes between (3.12) and (3.14). Do not infer a journal erratum or order reduction through a turn.
* [15](https://arxiv.org/pdf/0806.0803v2) pp. 3, 6, 8, 12 Defs. 1.1–2, Lemmas 2.1, 2.3–4, Props. 3.1–2 supports field/test weights one/three and Hadamard transport, not stress covariance without anomaly. [16](https://arxiv.org/pdf/gr-qc/0109048v2) pp. 5–6, 8–9, 24–25 (6)–(7), Thm 2.1, (55),(57),(59),(62) literally gives $-1/(2\pi^2s_g)$ for full spacelike squared distance in four dimensions. It cannot subtract $+1/(4\pi^2s_g)$ by a finite term. [19](https://arxiv.org/pdf/1202.5107v1) p. 7 Def. 2 (5) and [17](https://arxiv.org/pdf/2612.37425v1) pp. 14–15 (64)–(65),(69a) use the normalized half-distance pole. [17] pp. 18–22 (88)–(95),(111)–(119) is closed, $I=-H^{(1)}$, with a selected reference and state constant, not free negative radiation.
* [20](https://arxiv.org/pdf/gr-qc/0512118v2) pp. 3–4, 8–12, 17–18 (3),(6)–(9),(60)–(64),(68),(70)–(71),(101),(107a),(109)–(111),(136),(144): use the expanded operators. The inverse-metric variations as labeled in (6),(136a) have sign issues; (70) has **plus** $2g_{ab}v_1$ inside the four-dimensional bracket, not (71)'s eliminated-coefficient sign. Trace and shift agree with D. With identical local prescriptions and two-point germs on an overlapping slab, conservation and trace force the density difference times $a^4$ constant, zero on the auxiliary flat past. Matching only moments or singularities would not suffice. Two frequency signs with occupation $n$ contribute $\int k^3 n\,dk/(2\pi^2)$ before absorption, not negative radiation.
* [18](https://arxiv.org/pdf/hep-th/0203191) pp. 10–12 Case B (11)–(12),(18)–(24) has exponent four and radius $2/h$ for the negative-radiation half power on compact slices. [21](https://zenodo.org/records/25726430/files/Preprint.pdf) `6101c055a3b7` pp. 2–3, 5–6 (5),(8)–(11),(A1),(A3), [supplement](https://zenodo.org/records/25726430/files/Supplement.pdf) `37ad1888b6c7` pp. 2–4 (S1),(S5)–(S6),(S9)–(S14): antiperiodic spectrum, $+6\alpha_WH^4$ and $-8\alpha_WH^2\dot H$ in physical units; the vector supplies negative enthalpy. No entropy or response check here.
* **S08.6, S10.9, S11a, .1, S11b.2 partial.** Rendered [10](http://jetpletters.ru/ps/1520/article_23236.pdf) pp. 438–441 (1),(2), following scales, (7) and following zero: $R-2A=6H^2$ with reversed signature gives the claimed local multiplier, not the nonlocal stability equation. Rendered [13](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) `2d27ae1a6216`, lower p. 2695: beginning-of-universe lower limit and $\beta/\alpha>3$ in Anderson's notation. Original probability integral, conversion and priority **unchecked**. My publisher PDF requests for Fischetti–Hartle–Hu, Anderson I, II and Parker–Simon journal returned 401; Starobinsky 1980 returned 403. Obtain readable originals before stronger claims.

**R1, R14v6P5, S12b, S10.4 — static audit, not replay.** I fetched [public snapshot ac594619](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) as raw files. All 40 public files equaled local exports (Challenge, Main, Statements, manifest, Lake file, toolchain, comparator, receipts per project); seven mapped hashes per project and both hashes per accepted record agreed. Named Challenge/Main signatures through the proof delimiter match modulo whitespace and line comments. Each receipt reports accepted, exit zero, run file and matched build sidecar. Prefixes below are Challenge / Main / receipts, P paranoid:

| `anec-` suffix | SHA-256 prefixes | Runs |
|---|---|---|
| effective-coupling | `1407629e2791 / c8a4109196d2 / 9d1376f55344` |57,58P,60P|
| small-curvature | `3d5bbc73cff9 / f66adb512774 / f1e06cf6d01d` |79,91P|
| frw-rigidity-kernels | `7073ea57295c / 163415add80a / 142dff53681d` |150,152P|
| wgh-mirror | `080fc447c952 / b0a682bc5780 / c021c805e6ab` |374,376P|
| small-u-line | `465d6d68836d / 01d7a81261c9 / fdc6c35963b3` |345,346P|

Lean `v4.35.0`, Mathlib tag input versus requested and resolved `56a005855ea17e0b0958f73ec801ae140b0a1679` (reported export HEAD); same package records including plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. Challenge/Main targets, Nanoda and allowed `Classical.choice`, `Quot.sound`, `propext` are configuration, not proof of compliance. Effective Challenge 19–64,103–134,158–221,230–245,277–296 and small 230ff,291–305 implement these signs, global smooth conformal pullback, conserved NEC residual, full field equation, nonzero two-sided affine curve and real mixed eigenvalues. `MC` adds achronality and integrability; effective clause 5 is guarded ANEC, not all-metric rigidity; clause 8 has tail signs. Main 871/1538 and 894/1422 are kernel/root locations. A09b 38–62 does not solve the ends; mirror 272ff does not assert DEC; line 10ff has extra positive comparison, coercivity and divergent inverse-square weights.

I checked public draft hashes in [historical order](../../logs/20261231T100002Z.md#historical-flat-reports): v1 `8ad66b1d` report 1 → reports 2–3 on the same text → both chart pairs available together at `8c403a4e` → v2 `d1d02bde` no matching pair → v3 `6115e189` reports 4–5 → v4 `3b5a04e2` 6–7 → v5 `4b1eb3f2` 8–9 → interrupted v6 (not reviewed) → v6.1 `c80606bb` 10–11 → v7 12–13. The public presence of earlier source pairs does not independently date private attempts, submissions 70/122, or authenticate failed attempts in review2 lines 46–47. Raw historical executions and this isolated revision are internal-only as audited here. No proof jobs or independent replay.

## 5. Separate attack on J only — A08a.39, .39a–c

**Normalization.** For a future-oriented tangent the measured frequency is $q/a$. D/J set $q=1$; on A with $a(-\infty)=1$ this means unit energy in the asymptotic past. A different unit-energy observer at time $t_0$ requires $q=a(t_0)$ and multiplies the entire integral by that factor. In the dimensionless-$a$ convention the absorbed integral has units inverse length, the unabsorbed one inverse length cubed. With both $H/a$ limits zero, $-\sqrt\beta\mathcal I(G)=2\int e^{-z}y\,dz$, **one** power of $y$, not two. The singular clock is legitimate only for this strictly expanding arm. A stopped, thermal or loaded solution cannot simply be substituted.

**.39–.39a.** At the entrance $v\to1$, $E\to0$, and $|E_z|\le6\sqrt3$. Compactness is in energy and joint occupation measures, not in phase. Testing the scaled derivative of $2yv\phi$ gives the stated identity with $+v^2$. Interior test functions give constant $\sqrt{P_e}$ times the height measure in the distributional sense. Endpoint flux vanishes even at $e=0$; possible atoms contribute $1-y^2$ at a simple positive root or $1+v^2$ at zero. Localized tests kill them separately. At the double root only the equilibrium remains. The sign distribution of velocities is not needed. Since $yv^2$ is continuous, the limiting energy equation follows without quotienting by $y$; $I'=T/2$ extends one-sided by the cosine change below. The chain rule gives $I_z=-3I$ up to first contact, excluding finite contact and initial delay, hence uniqueness for every subsequence. The tail bound uses $y\le\sqrt3$ uniformly. This supports weak averaging, not pointwise convergence, a rate or exchange of unbounded observables.

**.39b — independent quantitative test.** Write $Q(y)=y-y^3/3$, $D_*(t_*)=T(e)(\bar y(e)-1)$, and $A_*(t_*)=I(-2t_*/3)$. Testing with $1/(1+y)$ and integrating by parts gives
$$
 D_* =\int_l^{h_+}\frac{1-y}{(1+y)^2}\sqrt{P_e}\,dy
 =-\frac23\int_l^{h_+}(Q+e)^{3/2}\frac{d}{dy}\frac1{\sqrt y(1+y)^3}\,dy>0 .
$$
At zero the boundary product is $O(y)$, so no surface term. Also $D_*\le(1-l)^2/2\le(1-t_*)/2$ by discarding the negative side and using $P_e\le1$, $1-t_*=(1-l)^2(2+l)/2$. With $\delta=(h_+-l)/(h_++l)$, substitution $y=(h_++l)(1+\delta\cos\theta)/2$ gives
$$
 T=\sqrt3\int_0^\pi\sqrt{\frac{1+\delta\cos\theta}{3+\delta\cos\theta}}\,d\theta .
$$
The square-root function of $\delta\cos\theta$ here is concave (increasing concave fraction followed by increasing concave root). Pair opposite cosines: $T$ decreases with width $\delta$, hence increases with $t_*$ as the roots move together. Since $A_*'=-T/3$ and $T(0)=\pi\sqrt3/2$ at energy zero, chord and tangent give $1-t_*\le A_*\le1-\pi\sqrt3\,t_*/6$. Thus
$$
 L_\infty-2=\frac29\int_0^1D_* A_*^{-2/3}dt_* .
$$
Already replacing the weight by one gives $L_\infty>4/3+\pi\sqrt3/8$. More sharply define $m_j=\int_0^1 t_*^jD_*dt_*$. Swapping the integrals in $T(\bar y-1)=\int (y-1)/\sqrt{P_e}\,dy$ (absolute integrability follows from bounded $y,T$) gives $m_j=B_{j,1}-B_{j,0}$ with
$$
 B_{j,i}=\left(\frac32\right)^{j+1}\mathrm B(j+1,1/2)\frac{3^{(j+2+i)/2}}2\mathrm B((j+2+i)/2,j+3/2).
$$
Expand $(1-s)^{-2/3}=\sum c_js^j$ using positive decreasing coefficients. For a lower bound sum through $j=63$ with $s=(\pi\sqrt3/6)t_*$ rounded **down** in the slope; for an upper bound use $s=t_*$. By the bound on $D_*$ the latter omitted contribution is at most $c_{64}/(9\cdot65)$ by telescoping. Exact rational evaluation in §6 gives the enclosure in the abstract. This is a new analytical check, **not** a certified numerical quadrature or a result of D.

Another check: put $M_j=\int e^{-z}y^j dz$, $V=\int e^{-z}yv^2dz$. Integrating $E_z$ and $(2y^2v)_z$ gives $7V=M_1-M_3/3$ and $M_1-M_3+3V=8M_3/(3K^2)$, so $M_3/M_1=15K^2/(12K^2+28)$. This verifies J's Jensen upper bound and independently recovers [the allocation](../../logs/20261231T070003Z.md#L33-L52): integrating the Euler null sum gives fraction $5K^2/(6K^2+14)$ of the total, leaving $(K^2+14)/(6K^2+14)$ in the box term. Both averages are negative, both individual tensors fail NEC somewhere; a compensated reassignment need not preserve the assigned average. At $y^2=1/2$ on the rise the box contribution vanishes and the Euler contribution is the negative total. For one field in [23], $K^{-2}=1+5760\pi^2(3c_3+c_4)$; the large-ratio limit approaches the **excluded degenerate** $k_1=0$ from above, not a fixed unshifted scalar or a uniform state theorem.

**.39c.** My independent quadrature uses the ratio $l/h_+$ rather than J's turning-height coordinate; the dynamical test never divides by the rate. Both support about $2.01627734$. Finite ratios can overshoot this number numerically. No monotonicity or finite-ratio error estimate follows. I find no equivalent normalized limit in [5], [22] or [23] at the passages checked. No priority claim.

## 6. Independently run calculations

Original Python 3 standard-library cells executed in isolated eval. Command to reproduce: `python3 -` with each block on standard input, assertions enabled. No inherited scripts, solvers or evidence imports. First block: reference III speed from [R19 lines 392–400](frw-classification.md#L392-L400), strict pair, zero transfer. Taylor coefficients of the density give the canonical curvature at **one** point; the last two checks alone use continuum Bernstein controls, subdividing only unresolved cells. Other displayed floats are diagnostics. The scalar lower probes use the comparison proof in §2.

```python
from fractions import Fraction as Q
from math import comb,pi,sqrt,ceil
L=Q(20430778,10**8); B=Q(47253815,10**8)
P=[Q(v,10**6) for v in (1749241,148312,110471,92337,21012,497765,-1848945,
3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,
95665983,-93687420,-100000000,60627397,100000000,-67402102)]
g=[a-b for a,b in zip(P+[0],[0]+P)]
def evalp(p,x,j=0):
    return sum(comb(i,j)*p[i]*x**(i-j) for i in range(j,len(p)))
# e is the list of Taylor coefficients of g squared.
e=[sum(a*b for i,a in enumerate(g) for j,b in enumerate(g) if i+j==k)
   for k in range(2*len(g)-1)]
# 4*x*g*g_x = 2*x*(g*g)_x
r=[3*(L*((1-2*i)*a-(6*g[i-1] if 0<i<=len(g) else 0))
      +int(i==1)-B*int(i==2)) for i,a in enumerate(e)]
x=Q(877907208,2**30)
f,f1,f2=(evalp(g,x,j) for j in range(3))
w,w1,w2=(-(j+1)*evalp(r,x,j+1)/3 for j in range(3))
V1=-3*w-f1*w-f*w1; V2=-3*w1-2*(f2*w+f1*w1+f*w2)
curv=2*x*f/w*(V2+V1*(1/x+f1/f-w1/w)/2)
z=Q(1,4); u=6*L*(evalp(g,Q(351,400))+Q(351,200))
print('III',curv//1,float(u),float(3*B*g[0]),float(1-4*L-2*B))
print('rates',float(L*(evalp(g,z)*evalp(g,z,1)/g[0])**2),float(-2*L*g[0]*g[1]))
for a in (-18,12):
    n=(62*L-a*B)*26823037/(B-L); hh=360*B/(n+62*26823037)
    print(a,n,hh,round(float(curv*hh)*pi,6))
q=3*sqrt(3)*673/10368
print('A',ceil(4320*pi),ceil(360*pi*60**2),round(q,7),
      round(q*q/(2*(1-sqrt(27*493/31104))),7))
from math import lcm
# Strict positivity via degree-d Bernstein conversion and targeted subdivision.
def positive(p,depth):
    d=len(p)-1
    t=[v/comb(d,i) for i,v in enumerate(p)]
    u=lcm(*(v.denominator for v in t))
    a=[int(v*u) for v in t]
    def test(x,k):
        if min(x)>0: return True
        if min(x[0],x[-1])<=0 or k==0: return False
        left=[];right=[]
        while x:
            left.append(x[0]<<(len(x)-1)); right.append(x[-1]<<(len(x)-1))
            x=[s+t for s,t in zip(x,x[1:])]
        return test(left,k-1) and test(right[::-1],k-1)
    return test([sum(a[i]*comb(j,i) for i in range(j+1)) for j in range(d+1)],depth)
def above(p,q):return [p[0]-Q(q),*p[1:]]
W=[-(i+1)*v/3 for i,v in enumerate(r[1:])]; R=[-6*L*v for v in g]; R[1]-=12*L
print('bounds',positive(above(W,'0.0000000386'),10),positive(above(R,'-2.47974949'),10))
```

Observed:

```text
III -22840383 2.4797494670296385 2.47974931813245 -0.76230742
rates 0.31957758477022685 1.14429136389128
-18 2117276906 9/200000000 -3.228983
12 699662456 9/125000000 -5.166373
A 13572 4071505 0.3372888 0.164484
bounds True True
```

J only: interval arithmetic using Machin's identity and alternating series for $\pi$, integer square bounds and half-integer gamma factors. Output is the lower floor and upper ceiling in units of $10^{-8}$.

```python
from fractions import Fraction as Q
from math import factorial as fac
# 15 terms (last positive) are an upper bound for atan(1/n).
def atan(n):
    u=sum(Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(15))
    return u-Q(1,31*n**31),u
p,q=atan(5); r,s=atan(239)
pl,ph=16*p-4*s,16*q-4*r
sl=Q(1732050807568877,10**15); sh=sl+Q(1,10**15)
assert sl**2<3<sh**2
# Return Gamma(m/2) with sqrt(pi) omitted for odd m.
def G(m):
    n=m//2
    return Q(fac(2*n),4**n*fac(n)) if m%2 else Q(fac(n-1))
def bet(a,b,P):
    return G(a)*G(b)/G(a+b)*(P if a%2 and b%2 else 1)
# Integrate the two positive terms separately to bound their difference.
def part(j,m,P,S):
    k=j+2+m
    return (Q(3,2)**(j+1)*bet(2*j+2,1,P)*3**(k//2)/2
            *(S if k%2 else 1)*bet(k,2*j+3,P))
lo=hi=Q(2); c=Q(1); n=64
# A rational lower floor for pi*sqrt(3)/6 keeps powers small.
d=Q(906899682117108,10**15)
assert d<pl*sl/6
for j in range(n):
    a=part(j,1,pl,sl)-part(j,0,ph,sh)
    b=part(j,1,ph,sh)-part(j,0,pl,sl)
    assert 0<a<=b
    lo+=Q(2,9)*c*d**j*a
    hi+=Q(2,9)*c*b
    c*=Q(3*j+2,3*j+3)
hi+=c/(9*(n+1))
print(lo*10**8//1,-((-hi*10**8)//1))
```

Observed: `201597630 201676023`.

J only: approximate action quadrature (mass, magnitude, cubic/first moment), then RK4 from the past saddle tangent to $z\ge24$ (ratio root, step, direct and integrated-by-parts magnitudes). The mass integrand vanishes at the omitted Simpson endpoint. Finite starts, grids and tails are **not** a proof.

```python
from math import cos,pi,sqrt
# ratio of the two turning heights; cosine rule on the height interval
# and composite Simpson in x=(1-r)**(1/3).
def law(n):
    grid=[cos((i+.5)*pi/n) for i in range(n)]
    sums=[0.,0.,0.]
    for j in range(1,n+1):
        x=j/n; r=1-x**3; d=1+r+r*r
        h=sqrt(3/d); l=r*h; half=h*x**3/2
        de=3*x**5*sqrt(3)*(2+r)*(1+2*r)/(2*d**2.5)
        T=B=C=I=0.
        for u in grid:
            y=l+half*(1+u); a=y+l+h
            t=(pi/n)*sqrt(3*y/a)
            T+=t; B+=t*y; C+=t*y**3
            I+=t*half**2*(1-u*u)*a/3
        wt=(1 if j==n else 2+2*(j%2))*de/(18*n*I**(2/3))
        for k,m in enumerate((T,B,C)): sums[k]+=wt*m
    print(n, '%.9f %.9f %.9f'%(sums[0],2*sums[1],sums[2]/sums[1]))
for n in (96,192,384,768): law(n)
# Independent dynamical check. Clock t/sqrt(alpha), v here = du/dclock.
from math import exp
def orbit(K,dt):
    def rhs(u,v,z,i,j):
        y=u*u; w=exp(-z)
        return v,u*(1-y*y)/4-3*y*v/K,y/K,4*u*v*w,2*y*y*w/K
    p=(1.e-7,5.e-8,0.,0.,0.)
    while p[2]<24:
        a=rhs(*p)
        b=rhs(*(x+dt*t/2 for x,t in zip(p,a)))
        c=rhs(*(x+dt*t/2 for x,t in zip(p,b)))
        d=rhs(*(x+dt*t for x,t in zip(p,c)))
        p=tuple(x+dt*(g+2*h+2*k+m)/6 for x,g,h,k,m in zip(p,a,b,c,d))
    print(K,dt,'%.8f %.8f'%p[3:])
for K in (1,1.5,10,50,160):
    for dt in (.04,.02): orbit(K,dt)
```

Observed:

```text
96 0.999981141 2.016278418 1.249999321
192 0.999995300 2.016277491 1.249999938
384 0.999998825 2.016277358 1.249999994
768 0.999999706 2.016277341 1.249999999
1 0.04 0.87963023 0.87963023
1 0.02 0.87963023 0.87963023
1.5 0.04 1.20000000 1.20000000
1.5 0.02 1.20000000 1.20000000
10 0.04 2.00402552 2.00402552
10 0.02 2.00402552 2.00402552
50 0.04 2.01748147 2.01748146
50 0.02 2.01748146 2.01748146
160 0.04 2.01649767 2.01649765
160 0.02 2.01649765 2.01649765
```

**R8, S10.4–5, S12a–c — hold.** Require a separate correctness report with an independently run calculation on exactly D, clean pinned external replay, resolution of the historical source gaps for any retained claims, and a human QFT-on-curved-spacetime specialist on scalar normalization, finite terms, branch selection and physical control before submission. Reassess changed bytes and disputed evidence. Neither these calculations nor this report is a Lean certificate or submission approval.
