# Complete flat Friedmann charts v6.1 — independent physical-relevance review
<!-- review: physics c80606bb9f8176992830262afff824da7b6dbb8d4b9e0412a5fac424d91c0814 -->

**Verdict: retain the conditional results, revise and hold submission.** Independent physics agent assessment, not peer review. A human specialist in quantum field theory on curved spacetime is required before submission.

**Abstract.** I tested [the manuscript](flat-frw-rigidity.md) on the whole smooth Euclidean flat slicing, with one null geodesic complete both ways **in that chart**, global residual NEC and the prescribed unreduced curvature tensor without additional radiation. I found no counterexample to the recorded all-sign $9/11$ test or the positive-$F$ test for $\beta\ge0$, or to the analytical coefficient map. The strict III example below $2.47975$ has $\inf F=-.76230742$, $D_2^{(\alpha)}=1.14429136\ldots$ and a potential curvature near $-2.2840\times10^7 h^2$ at one field value. It fails the simultaneous amplitude and $0.1$ variation cuts. Even two very large unshifted trace matches below have super-Planckian interior field curvature in magnitude. The zero-residual expanding family includes a solution already displayed in a 2005 preprint at ratio $9/4$ [1]; explicitly credit it. The separate small-fluid barrier survives my checks, not as a state-selection, perturbative or stability result.

**Evidence.** I hashed v6.1 as marked and [the 30 December journal, lines 1–110](../../logs/20261230T040002Z.md#L1-L110), including final LF, as `7a24b0a058fb9996c6ec28ef2181348777fee674b0d1a358571023c491156988`. Original [reports 8](flat-frw-rigidity.review8.md) and [9](flat-frw-rigidity.review9.md) (`ee7feb2ddbf6`, `fdcc811dd54c`) concern **v5**, `4b1eb3f2e1b7e12a2bb99ed30db3937895e37bff3bedd2096f7f3316ea5e9d4e`. I used [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [29 December requests](../../logs/20261229T080002Z.md#flat-review) `e923e3f7dac6`, [A06a](../anec/round1/frw.md#L21-L22) `8a8a74208282` and [its audit](../anec/round1/verify-frw.md#L48-L49) `01a8e92f1dd1`. Comparison copies: [R19](frw-classification.md) `5953222a30ed`, [R23](frw-anec-classification.md) `eef5da26470d`, [closed](closed-frw-rigidity.md) `af2794c6f618`, [pulse](small-curvature.md) `ba5c5f3b816f`, [mirror](non-frw-anec-counterexamples.md) `814701f2c5a4`. SHA-256 prefixes unless given in full. I did not consult the other new assessment or execute evidence code.

| Notation | Meaning |
|---|---|
| $G,T^Q,S_{\rm cl}$ | Total Einstein tensor, prescribed local model and residual $G-T^Q$; subscript $r$ after moving radiation to the model |
| $a,t,H,h,\tau,y,g,x$ | Scale factor, cosmic time, $\dot a/a$, rate unit, $ht$, $H/h$, $dy/d\tau$, $y^2$; dots are cosmic derivatives |
| $R,A,B,f,F$ | Scalar curvature, time and spatial mixed Ricci eigenvalues, $1-\alpha R/3$, $f-2\beta H^2$ |
| $\alpha,\beta,k,L,E$ | Two absorbed length-squared coefficients, $\beta/\alpha$ when defined, actual $\alpha h^2,\beta h^2$ including any scaling |
| $\rho,p,N,q,w,V$ | Residual density, pressure, $\rho+p$, $\rho/h^2$, $N/(2h^2 g)$ when defined, $(\rho-N/2)/h^2$ |
| $P,J_r,C_r,c_r$ | Speed factor $g/(1-x)$ for polynomial profiles, $a^4(1-x)$, absorbed transfer constant, $C_r/h^2$ |
| $c_*,D_j^{(\gamma)},\ell_P$ | Joint amplitude (4), §5.3 variation of order $j$ on length $\sqrt{\lvert\gamma\rvert}$, $\sqrt{G_N}$ with $\hbar=c_{\rm light}=1$ |
| $r,m,\epsilon,b,e$ | Journal fluid $q/3$, $3(1+p/\rho)$, $\sqrt{r(0)}$, first target rate, auxiliary energy |

## 1. Findings on v6.1

**R14v6P1 — substantive prior overlap, §§5.2, 6.** Mukherjee, Paul, Maharaj and Beesham [1, p. 4 (7)–(9)] already display the logistic member of A. Multiply their (7) by $K_3$: the left is $H^2(1-K_3H^2)$ and the right is $-6K_1(2H\ddot H+6H^2\dot H-\dot H^2)$. Thus **at the equation level** $\beta=K_3$, $\alpha=-6K_1$. Their $K_1=-2K_3/27$ yields $k=9/4$; normalizing the additive constant inside their power to one by time translation and spatial rescaling gives $a=(1+e^{3\tau/2})^{2/3}$ at $h=1/\sqrt\beta$. Differentiate (8) directly: with general constant $b_0$ in the parentheses, the first rate derivative has an extra $b_0$ relative to printed (9). No need to adopt their tensor (4), species normalization, perturbation treatment or conclusions about classicality. This comparison does **not** establish priority for the all-ratio argument or an affine ANEC result. Do not describe the special metric as new.

**R14v6P2 — minor, fill inferable signs in §5.3.** For the negative-$\alpha$ strict powers change residual `100?` to `1001`: the center has $\rho<0$ and $\dot\rho=-3HN$ makes it the maximum. Hence $3N-2\rho>0$ globally. For the positive-$\alpha$ strict powers selected near reciprocal exponent three set $d=1/\nu>3/2$, $a_d=\alpha h_\infty^2$, $b_d=\beta h_\infty^2$, $s=\operatorname{sech}^2(ht)$ and $w=j_d+(l_d-j_d)s$ with $j_d,l_d>0$ the tail and center values. WEC iff $b_d\le1$ by the tail minimum; the §5.2 gap argument works for that entire range, so DEC is equivalent. Moreover
$$
 (3N-2\rho)/(6h_\infty^2)=b_d-1+(d-1)j_ds+(d-1/2)(l_d-j_d)s^2 .
$$
The minimum is at an endpoint (increasing or concave). SEC iff $b_d\ge1$ and $a_dd(5-2d)\ge1$ from the center, impossible sufficiently near three. This is a conditional subdivision, not one sign for arbitrary NEC stresses.

**R14v6P2a — minor, the changed model in §5.4's compact comparison is decidable.** Use [2, (8)–(11), (A3), (S1), (S6), (S10)–(S14)] only. Denote its rate by $h_W$, field count by $n_W$, period by $L_W$, anomaly coefficient by $\alpha_W=n_W/[360(4\pi)^2]$, direct radiation by $d_W/a^4$. With $X=\tanh^2(2h_Wt)$, the local **plus** direct null sum before absorption is $(1-X)(4d_W/3-16\alpha_W h_W^4 X)$. From (S6), $d_W=n_W\int_0^\infty z(1-\vartheta^3)dz/(2\pi^2 L_W^4)$; $0<\vartheta<1$ by the product and $1-\vartheta\le2e^{-z}$ by the alternating series. Since $L_Wh_W=2\mathrm B(1/2,1/4)>8$ by the beta integral,
$$
 0<d_W/(12\alpha_W h_W^4)<240\cdot6/8^4<1/2 .
$$
So the changed model violates NEC already at $X=1/2$; the changed residual fails at zero. Both triples are `0000 / 0000 / 0000`, despite positive direct radiation alone. This is not a test of the entropy, response or composite-operator analysis.

**R14v6P3 — regime and vocabulary.** Add the explicit past timescale of A alongside its §5.2 energy estimate. For $G=T^Q$ the trace about Minkowski linearizes to $(1+\alpha\Box)R=0$. The outgoing branch indeed has $H\propto e^{t/\sqrt\alpha}$ asymptotically: an arbitrarily small past amplitude with a growing higher-derivative mode on the coefficient length. The future rate $1/\sqrt\beta$ is not regular as the anomaly is switched off. This is not a proof of instability of the full coupled system, nor a perturbatively selected branch. Say **vacuum residual** for $-\rho g_{ab}$, **zero residual** for A, and **conformal vacuum state** only subject to §5.5's assumptions. A bare trace match or even a small $G_NR$ establishes none of the dynamical controls.

**R14v6P4 — map synchronization.** [R19 line 373](frw-classification.md#L373) and [R23 line 116](frw-anec-classification.md#L116) stop the flat residual WEC examples at 6.17. Neither 6.17 nor 6.57 is a general ceiling. Update the shared map before merger: for the §4 complete flat premises the exact universal-static regions are $\alpha=0$ or $\beta+9\alpha\le0$ under NEC, and $\alpha\le0$ or $\beta+9\alpha\le0$ under WEC **or DEC**. This is already supported without the new fluid result. Keep the companion sign/strip restrictions and distinguish a proof for a particular constant equation of state from classification of all solutions.

## 2. Physical and mathematical checks

**Reduction and cuts.** My independent component calculation (§6) starts with the metric, not a traced equation. With $A=3(\dot H+H^2)$ and $B=\dot H+3H^2$, the time components of the two curvature tensors are $-6H\dot R+3R\dot H$ and $-3H^4$. For unit comoving momentum $d\ell=a\,dt$, $G_{\ell\ell}=-2\dot H/a^2$ and $N/a^2=F G_{\ell\ell}-d^2 f/d\ell^2$. Differentiating $F$ instead would add spurious terms. The residual continuity equation holds through a turn; density alone at $H=0$ is not the pressure equation. The Schouten metric coefficient is $H^2/2$, not $B$.

The whole-axis Riccati barriers $12|\alpha|H^2,3|\beta|H^2\le c_*$ yield $F\ge1-c_*$. At $9/11$ the floor is $2/11$; nonnegative $\beta$ makes the second recorded test cover the first, not conversely before imposing all hypotheses. An exponential with $(L,E)=(.1,.05)$ has $(c_*,F)=(1.2,.5)$. At $(.05,.05)$ it has $(.6,.7)$ and zero variations. It still loses the past affine end. The analytic $9/7$ follows from $4c_*/(9-3c_*)\le1$; the quotient needs a strict $\sqrt3$ margin. The refined §4.2 test uses fixed exponents on closed coefficient bands, not a derivative of an orbit-dependent exponent. Strict determinant margins on finitely many compact bands allow the strict lower endpoint; the two-jet obstruction is local to those multipliers. I found no physical reason to identify $117819/59273<c_{\rm flat}<2.47975$ with an EFT validity range, an attained minimum or a sharp threshold.

I checked the sign logic of the new end proof. When $\alpha=0$ clip near zero; nonincrease of the clip with either strict sign would lose an end. In the wedge, a nonzero monotone $\Omega$ can be oriented to give a negative future bound on $J/a^3$. For positive $\alpha$ this excludes nonnegative maxima and an expanding tail by the summable doubling times of $a^3$. On the contracting tail the small-minimum sequence or rising derivative levels give the needed density limsup, not a full derivative limit. Then $\dot z_a-3z_a^2/2$ must stay negative to avoid a pole, giving integrable contraction and contradicting the translated means of $J$. For negative $\alpha$ a finite $\Psi$ limit controls the rate by unit-interval oscillation and polynomial growth. In the divergent case the positive-part energy argument needs $R_e>0$ and bounds on $R_e$ on positive components only: $\int_+ v_e^4=O(1+I_e)$ survives $\beta=9|\alpha|$. End terms at zeros give $\log R_e=0$. Small unit integrals of $|u_e|+I'_e$ would force $u_e$ uniformly small on the trailing halves via the one-sided square bound, then $v_e\to0$ in $L^2$ by parts, contradicting the constant forcing distributionally. The exponential bound on affine density is pointwise under either alternative, with no assumption of a final single branch. For negative $\alpha$, positive $\beta$, density also rules out $\beta H^2>1$ by the increasing-rate pole comparison. The strict powers give the NEC converse; the negative-ratio positive-$\alpha$ powers obey DEC by §1 above. The $F\ge0$ exception is precisely the half power at $\beta=0,\alpha>0$: a zero of $f$ propagates by the local integral inequality for $\beta\ge0$; if $f>0$ then the quadratic stays definite, and at negative $\beta$ the conditional acceleration argument or wedge applies. These are analytical checks, not new formal clauses.

**Domains.** Euclidean conformal slabs are globally hyperbolic; spatial distance on any finite null chord equals conformal duration, strictly greater than achievable by an AC timelike competitor. This gives achronality, not affine completeness. The exponential's $\ell=(e^{ht}-1)/h$ has a finite lower endpoint in a proper de Sitter patch. Its smooth hyperboloid extension is complete (ambient geodesic equation linear), with full spherical conformal duration $\pi$ and all finite chords shorter than the antipodal cut. It is not a complete flat slicing. For powers, polynomial flows, A after past normalization, the new bounces and the static chart, $a\ge1$ up to normalization. For **all** geodesic types spatial momentum and the norm give bounded velocities and positions on finite parameter intervals; continuation then proves completeness. A short geodesic to a boundary point in a convex normal neighborhood excludes a proper connected smooth same-dimensional isometric extension. This is not a low-regularity theorem. In [2] the torus duration $L_W/4$ also makes the direct lift shortest; no generic quotient or lift of a state is implied.

The [five round examples](frw-classification.md#42-the-two-natural-extensions) lose flatness. A hemisphere need not be complete at the equator; on the full sphere homogeneous signs persist, duration $<\pi$ ensures minimizing arcs and the momentum argument applies. Their quoted floor enclosures $.01$–$.09$ and $.0065$–$.04$ for ratios $7$–$10$ and $10$–$28$ exclude the half floor; the respective quoted amplitude lower bounds $2,1.8$ and variation bounds on $\dot H-1/a^2$ exclude the joint cut. I use those as companion bounds, not a fresh five-family enclosure. Keep the whole-axis duration and $2\beta+4\alpha>0$ for the shifted comparison. [A02](small-curvature.md#73-domain-achronality-and-the-natural-extension) and [A02c](non-frw-anec-counterexamples.md#L388-L403) lose homogeneity. Their Cauchy lenses are proper open images, not proper maps; complete null lines occupy a sheet, other directions lose an end. In the first continuation $2z^3-12z^2+15z-6$ starts at $-1$ and decreases on $[1,2]$, so a small null tilt gives negative residual contraction. For the mirror at the first cosine zero the transverse pressure excess has leading coefficient $-12$ in positive pulse units. Full ambient conformal causal structure preserves achronality, null completeness follows from the conformal lower bound, and timelike continuation uses the translation momenta and an upper tangent bound on transverse position for A02 (bounded periodic profile for A02c); broken timelike geodesics exclude smooth extension. These continuations fail NEC; this does not exclude other completions. Relative wave and transverse ratios approach $+1$ in magnitude or $-1$ signed for the mirror, not the FRW variation diagnostic.

**Global signs.** Entries in each column are NEC/WEC/DEC/SEC, in order, `0` fails somewhere, `?` not inferred. For any isotropic tensor the tests are null sum nonnegative, also density nonnegative, density at least absolute pressure, and NEC plus density plus three pressures nonnegative, respectively. Here $3N-2\rho$ tests the latter additional inequality. On a flat bounce $\dot H>0$ somewhere, so $G$ and, given residual NEC, $T^Q$ fail all four. A nonstatic chart with both affine ends must have such a point, since an everywhere nonincreasing $H$ would lose one end.

| Case | $G$ | $S_{\rm cl}$ | $T^Q$ |
|---|---|---|---|
| Static | 1111 | 1111 | 1111 |
| Two §4/§5 positive-pair exponentials, including closed extension | 1110 | 1110 | 1110 |
| Exponential, coefficients zero | 1110 | 1110 | 1111 |
| Half-power exception; all power minimizers; §5.2 WEC powers; strict negative-ratio DEC powers | 0000 | 1110 | 0000 |
| Negative-$\alpha$ strict powers; other positive-$\alpha$ strict powers | 0000 | 1001; see §1 | 0000 |
| Original flow, I–III with specified sufficient transfers, .30 and journal .32 | 0000 | 1110 | 0000 |
| A; unit radiation power through full transfer | 0000 | 1111 | 0000 |
| Unit power at zero coefficients, no transfer | 0000 | 0000 | 1111 |
| Negative-transfer small half power, changed law | 0000 | 1110 | 0000 |
| [2] before and after direct transfer | 0000 | 0000 | 0000 |
| Five round witnesses; small pulse lenses (analytical extra signs) | 0000 | 1110 | 0000 |
| Two full ambient pulse continuations | 0000 | 0000 | 0000 |
| Journal .34a–c | 0000 | 1110 if $m<2$, else 1111 | 0000 |
| Bare residual NEC, no nonstatic assumption | ???? | 1??? | ???? |

For the small half power **before** the negative transfer the residual is `0000`; original model NEC requires $\alpha\le0,2\alpha+\beta\le0$, then WEC and DEC iff $\beta\ge0$, SEC iff $\beta\le0$. Radiation alone is `1111` for nonnegative coefficient, `0000` otherwise. The unit power with $(L,E)=(1/2,1)$ has $q=3(1-\tanh^2\tau)^2/2$; assigning the entire $c_r=3/2$ to the model leaves zero. For the power minimizers the smooth scalar reverses velocity; a fixed-sign square root need not be smooth at the turn. Other than explicit realizations these columns describe residuals, not matter species.

**Numerical regime.** I used $D_j^{(\gamma)}=|\gamma|^{j/2}\|\partial_t^j\dot H\|_\infty/\|\dot H\|_\infty$, zero for identically zero profile, no length from a zero coefficient. Test both active lengths with $j=1,2$, or the larger for both, not pointwise derivatives divided by a vanishing tail. The joint test $c_*\le9/11$, $D_1,D_2\le.1$ already implies flat staticity by amplitude. It is not a frame-uniform or quantum error bound. For powers the pairs are $(4\sqrt{|\gamma|h^2}/(3\sqrt3),2|\gamma|h^2)$; the half exception costs $3$ with $F=0$, the power optimum $8/3$ with $\inf F=-8(1+\delta_b)/9$ for $0\le\delta_b\le5/24$, the unit radiation case $6$ with $\inf F=-3$.

| Speed, no transfer | $c_*$ | $\inf F$ | Shorter-length $D_2$ center test |
|---|---:|---:|---:|
| Original reference (scalar peak) | $(2.4929,2.493)$ | $-.753125$ | $1.2138885$ |
| I (.12, central time peak) | $2.489523609375$ | $-.751371875$ | $1.2126746115$ |
| II (.15, central time peak), last scale | $8280723/3333461$ | $-.7742920446\ldots$ | $>1.15996$ |
| III strict pair, scalar peak | $(2.47974946,2.47974949)$ | $-.76230742$ | $1.14429136\ldots$ |
| .30, $4.5\le k\le6.17$ | $5.3946$ | $1-4L-1.998$ | $>.746$ |

Here $F_x=-2[L(g_x+2)+E]<0$, so these are **infima at infinity**. The central and quarter probes are not normally extremum proofs. The squared first probes on the shorter scale exceed $.341,.3406,.3254$ at the original, I and II reference levels; common rescaling multiplies both the squared first and the unsquared second tests by that factor. For III I find $.3195775<(D_1^{(\alpha)})^2<.352722$ and a signed normalized second derivative enclosure $[-1.144291364,.380774]$ whose **exact** lower control is the center value (§6). Hence the quoted $D_2^{(\alpha)}$ is a norm, and on $\sqrt\beta$ one gets $D_1^{(\beta)}>.8597$, $D_2^{(\beta)}>2.6466$. III's scalar product at $.8775$ is $2.4797494670\ldots$, above the largest spectral product $2.47974931813245$. The I–II scalar deficits exceed $.00113$ and $1.5666\times10^{-8}$ respectively at the references. For .30 the affine interpolation is in $L$, not $k$; the pure $+12$ vector trace ratio $31/6$ gives $h^2\ell_P^2\simeq18.22$ for one vector.

**Split and saturation checks (29 December .19c–.25, separate from the receipts).** Increasing $C_r$ removes $4C_r/(3a^4)$ from the residual null sum. An old zero or decay faster than $a^{-4}$ forbids any positive transfer. For $P(1)=2$, $c_{\max}=\min(3PwJ_r/2)$ for the NEC at fixed coefficients. I recovered lower controls of $2Pw$ above $.00025661$ for I and $.00014607,.00005094,.000003378,.000000334$ for II in scale order. With $J_r>.8$ these suffice for $.00015,.00008,.00003,.000002,.0000002$, respectively. III needs finer subdivision; I get $-\log J_r\le.397414$ from 64 positive-part upper sums and $2Pw>1.76\times10^{-7}$ at depth ten, sufficient for $7.5\times10^{-8}$. These are not sharp amounts. The density gap loses only $c_r/(3a^4)$; the angle construction works because the **quotient** stays positive, not because the limiting null sum is positive. For .30, $P(1)=1.9$, the analytic continuation argument for $J_r$ does not apply.

I independently isolated real polynomial critical points on $[0,1]$ to width $10^{-16}$ and bounded values by Bernstein controls there. For $U=-(g^2-6xg-4xgg_x)_x$, positivity makes both coefficients saturate their caps at the fixed-speed optimum. With $C=2\max(g+2x)$ the cost $3C/\min(U+2xC/P(0))$ gives approximately $2.488795506,2.484120741,2.479749231$ on I, II, III. I evaluated the denominator at both interval bounds for $C$. At a zero of $n=N/h^2$ finite smooth minimally coupled canonical fields require $n_{\tau\tau\tau}+9y n_{\tau\tau}=0$ by their equations. At these three contacts the reduced test $2xgU_{xxx}+(3g+12xg_x+9x)U_{xx}$ instead gives about $59.03,82.90,1339.64$. A localized quadratic speed adjustment improves slack; this is not a global minimization.

For **radiation** saturation use $D_r=(Pw)_x+(2-P)w/(1-x)$. At stationary contacts the distinct turn test $2xgD_{r,xx}+(5x-4xP+3g+6xg_x)D_{r,x}$ gives about $23.28$ for I, $32.54$ for all four II pairs and $574.97$ for strict III. I located the winners by comparing $Pw$ at zeros of $D_r$ and endpoints: next/smallest above 3, while the variation of $\log J_r$ is below $.56$ by summing 64 cell bounds for $|(2-P)/(1-x)|/1.74$. I do not certify every historical decimal ceiling. Below saturation the two §5.4 derivative probes also obstruct a single barotrope with slope in $[0,1]$ (III gives approximately $-.00082971$ and $.0146716$ before transfer); this says nothing about the canonical scalar's propagation speed. Conversely a fixed negative transfer with $h^2\le|C_r|$, $\max(|L|,|E|)\le.001$ gives $c_*\le.003$, $\inf F\ge.9985$, $D_1\le.02435,D_2\le.002$ on the half power. It changes the law, and $|C_r|/h^2$ need not be small.

## 3. Field scales and conditional state

For physical stress multiply by $8\pi G_N$. Tracing (1) gives $\alpha\Box R-\beta E_4/2$. In that order the weights of real conformal scalars, Majorana fermions and vectors in units $\ell_P^2/(360\pi)$ are $(1,1),(3,11/2),(\chi_v,62)$ with $\chi_v=-18$ (quoted point splitting/zeta) or $+12$ (dimensional) [3–5]. Dirac doubles the fermion row. The Lorentzian source $+\kappa\int\sqrt{-g}\,R^2$ varies against the inverse metric as $-\kappa H^{(1)}$, hence adds $2\kappa H^{(1)}$ to physical stress and $\Delta\alpha=-96\pi G_N\kappa$; half coefficient, half shift. Compensating on the gravity side is distinct from changing the net equation or $C_r$. A nonempty such list cannot give $\beta\le0$. Without shifts a negative first weight needs the $-18$ choice, with $\beta/|\alpha|\ge31/9$.

For $n_s$ scalars alone $h^2\ell_P^2=360\pi E/n_s$, $h^2\Delta\alpha=L-E$. Thus the equal-coefficient exponential, vacuum power optimizer, unit radiation power, original, I, II reference and strict III give respectively $18,405,360,167.0625,166.8954375,170.8344,170.113734$ times $\pi/n_s$, with shifts $0,-5/8,-1/2,-33/128,-.999(33/128),-.26822,-.26823037$. Scale both quantities for II. One vector plus $82$ or $28$ scalars in convention order gives $9/4$, plus $98$ or $38$ gives $2$. Curvature requires the **scalar** maximum, e.g. $216,2160,4320$ times $\pi/n_s$ for the first three; for flows use $6\max(g+2x)h^2\ell_P^2$, not the time eigenvalue divided by $L$.

For the actual reconstructed scalar $\phi_{\rm phys}=\phi/\sqrt{8\pi G_N}$, $\mathcal V_{\rm phys}=h^2V/(8\pi G_N)$; its second derivative is $h^2 V_{\phi\phi}$. Endpoint values in $h^2$ units $P(1)(3-P(1))$ are $1.697951$ on the original, $2$ on I–III, $2.09$ on .30. At the zero-transfer probes $2^{30}x=585512114,678486463,877907208$ for I, II, III respectively, I obtain floors $-9168$ (I), $-17566,-50307,-739301,-5987302$ (II), $-22840383$ (III). These are **samples**, not minima. The last II sample has magnitude above $1692,2708$ in Planck units with $(n_s,n_v)=(1066678,13411),(354868,13411)$ and no fermions. III with shifted scalars gives about $1.2206541\times10^{10}/n_s$. More sharply, for III take $26823037$ vectors plus respectively $2117276906,699662456$ real scalars, no shift. The $h^2\ell_P^2$ values are $1.414\times10^{-7},2.262\times10^{-7}$ approximately; $\sup R\ell_P^2<2.75\times10^{-6}$ for both, yet the signed field samples are about $-3.229,-5.166$. These are exact-ratio lists, not claimed minimal. Replication reduces Planck ratios but not $c_*,D_j$ or the sign crossing. No conclusion about a coupled spectrum or loop error follows.

**§5.5 passes conditionally, not from the trace.** On the open causally convex slab, conformal transport with weight one per leg and test weight three preserves the bisolution, positivity, commutator and Hadamard wavefront property [6]. A common local, conserved, zero-flat-vacuum prescription with the stipulated fixed trace and no lower-curvature ambiguity leaves only a conserved traceless isotropic discrepancy. Splice $\log a$ to zero outside an interior neighborhood on an auxiliary entire conformal axis. Agreement in the flat past forces $a^4$ times the discrepancy density to vanish; agreement of the metric and two-point germs transfers that conclusion locally. Occupying both signs with nonnegative radial weight yields physical density $\int k_p^3 n(k_p)\,dk_p/(2\pi^2)$ in the auxiliary past, so the absorbed transfer has nonnegative sign. This gives neither vector states from counts nor negative radiation on the cover.

I checked [7] including the printed PDF image of (57): real-part input, full signed squared distance $s_g>0$ spacelike, and unit coincidence coefficient yield $-1/(2\pi^2s_g)$, not the equal-time flat mode limit $1/(4\pi^2s_g)$. A finite local shift cannot absorb the difference. The $1/3$ improvement is not a resolution. [8,9] use $1/(8\pi^2\sigma_g)$ with $\sigma_g=s_g/2$; [10] has an $i$ canceled by $-i$ in (60). Its (111) yields $(\Box R-E_4/2)/(2880\pi^2)$ here before further finite choice; (144) shifts the box term. The Weyl-flat no-total-derivative normalization [11] separately yields $-H^{(3)}/(2880\pi^2)$ for one scalar. None identifies every finite subtraction with another edition. [9] is **closed**, $I=-H^{(1)}$, $\alpha=8\pi G_N\gamma$, $\beta=G_N/(360\pi)$, $C_r=8\pi G_N C_\omega$; selecting modes at (119) is not arbitrary signed state freedom.

## 4. Separate journal assessment — analytical, not certified or silently added to v6.1

**A08a.32, .32a.** At $h=1/\sqrt\beta$, $E=1,L=1/k$, $P=(45+16x+6x^2+8x^3)/25$, $q=3(x-x^2+(g^2-6xg-4xgg_x)/k)$. Thus $w=-q_x/3$, and $w,V\ge0$ suffice for DEC since $N/h^2=2gw$. My rational controls at $k=4.5,6.57$ give lower bounds $.02453,.00013264$ on $w$ and $1.3104,1.46465$ on $V/(1-x)^2$ respectively. The first potential-quotient lower bound is inclusive. Interpolate in $1/k$; $3N-2\rho$ is negative at $.1$ throughout. Simple speed zeros yield an entire bounce, $a\ge1$ and finite negative total $-2h\int_{-1}^1dy/a$. The entire-angle field construction has positive derivative $\sqrt{2w/P}$; since $P(1)=3$, $V$ vanishes quadratically in $1-x$, hence quartically in field displacement with positive leading coefficient $[V/(1-x)^2]_{x=1}[3/(2w(1))]^2$. Since $1-x\sim\text{const}\,a^{-6}$, no positive transfer survives both tails. I obtain $c_*=27/5$, $\inf F=-1-4/k$, $1.268<(D_1^{(\beta)})^2<2.176$, $D_2^{(\beta)}=522/125$, dividing the squared first and unsquared second by $k$ for $\alpha$. The $-18$ mixture $18026$ scalars plus $557$ vectors gives weights $(8000,52560)$ and $h^2\ell_P^2\simeq.02152$ per inverse copy count. The curvature upper bound from $g+2x<2.144$ is $.277$ Planck units per inverse copy, not a small dimensionless anomaly test.

**.32b, .32c, .32d.** The stationary numerator $(1-2x)U_x+2U$ has the four simple root cells printed in §6. Only the first three constrain the ceiling ($x<1/2$); the first wins at $k_*\simeq6.5711541$ against the center $6.624$ and the positive pole. On the other half $kw$ cannot worsen with increasing $k$. $V/(1-x)^2$ retains a positive lower bound by interpolation through $6.6$. At contact $w=w_x=0$, $U_{xx}>6.7745$ but the canonical turn expression is $<-11.276$ throughout that cell. This excludes finite smooth homogeneous canonical collections there, not generic sources. A supported quadratic speed perturbation has first variation $8x_*g(x_*)>0$ in $U$ at contact. Compact slack elsewhere, untouched ends and continuity give a strict improvement for some $k>k_*$; no size inferred.

**.33.** With nondecreasing rate and WEC, $y>1$ on a future tail would give $(\sqrt y)''+3y(\sqrt y)'\le k\sqrt y(1-y^2)/4$ in $\tau$, contradicting nonnegative first derivative. Reverse time for the other bound. Completeness brackets zero and $g$ is integrable. I get $g''+3yg'+6g^2\ge k(1-2y^2)g$. With $f_t(y)=(1-y^2)(1+2y^2/5)$, integration yields the endpoint term $[f_tg'-(\partial_y f_t)g^2/2+3yf_tg]$ and interior $3(f_t-y\partial_y f_t)g+(\partial_y^2 f_t)g^2/2$ against $dy$. Vanishing levels crossed downward at the right, upward at the left (or zeros), give the correct **upper** bound on boundary terms, not a derivative-limit assumption. The maximizing $g$ is bounded away from zero, incompatible with continuity at finite ends of positive components or integrability on infinite ones. Thus strictness survives. Integrating the square maximum gives $K_t=8.5645743037925\ldots$; after clearing $1+4y^2$ the difference from $K_tf_t(1-2y^2)$ has signs $--+--$ in ascending $y^2$, positive at one. Descartes and the zero full integral give nonpositive initial integrals, so $k<K_t$.

**.33a, .33b.** Without monotonicity use each increasing component only: at finite ends $g=0$ with inward/outward derivative signs, otherwise use the same level sequences. If $k>K_t$ and $|y|\le1$, strict negativity of the even primitive integrated from zero to each positive rate excludes intervals spanning zero; local negativity plus compact slack excludes sufficiently small positive starts. Past completeness on the positive component forces such starts before a doubling, after reversing time if necessary. For $b_y=\sup|y|$ the cusp weight $1-z+d_t(1-z^2)$, $z=|y|/b_y$, $d_t>0$, contributes **minus** $g^2/b_y$ at a crossing. Its square maximum integrates on the unit half to $9b_y^2[(1+d_t)^2+2d_t(1+d_t)/3+d_t^2/5]/(4d_t)$. The weight and twice its second moment integrate to $1/2+2d_t/3,1/6+4d_t/15$. Before the sign change the difference integrand increases; afterwards it is positive. This gives exactly the stated bound and, with $d_t=1/\sqrt k$, $\liminf b_y^2\ge3$, hence $\liminf c_*\ge9$. No WEC obstruction to an overshoot follows.

**.34 and R14v6E1.** The old $k=0$ table label means flat spatial curvature; its $\delta=\alpha/\beta>0$ is reciprocal to this report's $k$. A is not the numerically studied radiative A′. With $y=u_A^2$ the vanishing density yields $u_A''+3u_A^2u_A'=ku_A(1-u_A^4)/4$. Negative energy after departure from the saddle traps the positive orbit away from zero forward; only $u_A=1$ is invariant in the zero-loss set. Conservation implies zero pressure for $H>0$. Past exponential decay and future growth of $a$ give $H/a\to0$ and absolute convergence, hence $-2\int H^2dt/a<0$. The future characteristic polynomial $z^2+3z+k$ gives a spiral when $k>9/4$, not a contradiction to .33. In that case $F$ takes values **below** its limit: the linear variation at $(y,g)=(1,0)$ is $-(4+8/k)\delta y-2\delta g/k$, nonzero, and the focus crosses both sides arbitrarily late. Retain the paper's bounds, not an asserted minimum. Specifically with $m_A=\sqrt{3k}/2$ I recover
$$
 \max(3,12/k)\le c_*\le\max(3(m_A+3),6(m_A+6)/k),\quad
 -5-(2m_A+12)/k\le\inf F\le-1-4/k .
$$
At $k=9/4$ the logistic member has $c_*=16/3$, $\inf F=-25/9$, $(D_1^{(\beta)},D_2^{(\beta)})=(1/\sqrt3,9/8)$. The limiting $H^2\ell_P^2=360\pi/(n_s+11n_M/2+62n_v)$ is a trace relation. The past and future signs and the zero residual, not uniqueness claims in the older notes, suffice for the corrected map.

**.34a–c: independent barrier attack.** Take $0<\epsilon\le\min(b/32,b^2/(8\sqrt k))$, $b=\min(1/2,\sqrt k/48)$, $0\le m\le6$. The regular system for $(y,g,v=g',r)$ has $N/h^2=mr$ and the density constraint has identically zero drift (§6); no division at the bounce. At $y=0$ one has $g=\sqrt k\epsilon$, $v=0$, $r=\epsilon^2$. Reflection is allowed by uniqueness. The numerator of $8ye=g^2-k(r+y^2-y^4/3)$ and its time derivative vanish initially, so $e(0+)=0$. The constrained derivative really is $-3g^2/4+kmr/8$.

On the first rise put $W=g^2$ and divide the density relation by $y^2$ to obtain
$$
 [(W-k\epsilon^2)/y]_y=k(1-y^2)-6g+k(\epsilon^2-r)/y^2 .
$$
The integration constant vanishes since $W_y(0)=2v(0)=0$. Under the trial bounds in the journal, $0\le\epsilon^2-r\le3\sqrt2\epsilon y^2/\sqrt k$ by $-r_y=myr/g$. Relative to $k(\epsilon^2+y^2)$, the positive correction is at most $3\sqrt2\epsilon/\sqrt k\le3\sqrt2/1536$, loss at most $12b/\sqrt k\le1/4$ and quartic cost at most $1/12$. Thus the lower ratio is at least $2/3>1/2$ and the upper strictly below four. No first failure or premature zero of $g$ is possible, and away from zero the constraint controls $v$; the first hit is finite.

Dissipation to the hit is at least $3\sqrt{k/2}\,b^2/8$ by integrating $g\,dy$. The entire first gain is at most $3\sqrt{2k}\epsilon b/4$ by the time bound, and subsequent gain **only up to a hypothetical first return** to $y=\epsilon$ is at most $k\epsilon/8$ from $-r'=myr$. Including the target depth $k\epsilon/4$ still leaves normalized margin $3(7\sqrt2-2)/128>0$. Yet $e(\epsilon)\ge-k\epsilon/4$ even using only $r\le\epsilon^2$. The strict trap therefore closes without assuming a global positive lower bound in advance. Energy then bounds $y,g$, and the constraint bounds $v$; the regular flow continues. Finite loss, vanishing gain rate and compactness imply every limit orbit has $g=0$, thus $v=0$ and $y^2-y^4=r_\infty$. For $m>0$ this forces $y\to1$. For $m=0$ the zero-speed energy has derivative $k(\epsilon^2-y^2+y^4)/(8y^2)$, positive from $\epsilon$ up to the smaller root; this maximum is inaccessible. The larger root is the only limit. This treats both troublesome endpoints $m=0,6$. The free scalar $\phi'=\sqrt6\epsilon a^{-3}$ works at six; constant pressure ratio alone is no microscopic matter or stability proof for other $m$. The total integral is negative by parts, the residual integral positive for $m>0$, zero at $m=0$.

**Additional uniform bounds, not trajectory samples.** For either limit $Y$ in .34a–c let $X_b=(3+\sqrt{9+12\epsilon^2})/2$, $G_b=\sqrt k\max(2\sqrt{\epsilon^2+b^2},\sqrt{\epsilon^2+3/4})$. After the hit $e<0$ gives $y^2\le X_b$, $g^2\le k(\epsilon^2+3/4)$; the bootstrap and reflection extend $|g|\le G_b$ globally. Hence
$$
 3Y^2\le c_*\le\max(3(X_b+G_b),6(2X_b+G_b)/k),\qquad
 1-(2+4/k)X_b-2G_b/k\le\inf F\le1-(2+4/k)Y^2<0 .
$$
The center $F=1-2\epsilon/\sqrt k$ is positive. For derivative ceilings set
$$
 G_v=\max\{kb+6bG_b+3\sqrt{2k}\epsilon b,\ [k(X_b+X_b^2+\epsilon^2)+G_b^2+6X_bG_b]/(2\epsilon)\}.
$$
The first entry bounds $|W_y|/2$ by differentiating the integrated formula on the rise, the second bounds $|v|$ by the constraint thereafter. Since $\|g\|_\infty\ge b\sqrt{k/2}$, divide $G_v$ and $k(2X_b-1)G_b+6G_b^2+3\sqrt{X_b}G_v+3k\epsilon^2$ respectively by this lower bound for $D_1^{(\beta)},D_2^{(\beta)}$ upper bounds; scale by $k^{-j/2}$ for $\alpha$. They need not be sharp or small. The amplitude lower bound alone excludes the joint test. I would retain .32–.34c as separately evaluated analytical results, not transport them into a receipt or into older verdicts.

## 5. Evidence boundary and disposition register

**R14v6P5 — reproducibility and access remain partial.** I compared the [anonymous static snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) to the local exported Challenge, Main, Statements, comparator, Lake file, resolved manifest, toolchain and receipts in all five projects (40/40 matching; seven SHA-256 inputs per receipt map checked). Main imports Mathlib. Challenge placeholders are not proofs. I compared the root declarations through `:= by` modulo line comments/whitespace and checked the shared definition blocks against Main. No proof job or independent kernel replay. Each row below reports accepted, exit zero, run-file configuration and matching build sidecar; numbers are plain / paranoid. SHA-256 prefixes are Challenge / Main / receipts.

| Target and sites | Hashes | IDs and actual scope |
|---|---|---|
| [MasterConjecture.effective_coupling_rung](../proofs/anec-effective-coupling/Challenge.lean#L277), [Main](../proofs/anec-effective-coupling/src/Main.lean#L1538) | `1407629e2791 / c8a4109196d2 / 9d1376f55344` | 57 / 58,60; 2–4 equivalence, `MC`, rigidity; latter two $\beta\ge0$, kernel 871 weight $11a/36$ |
| [MasterConjecture.small_curvature_rung](../proofs/anec-small-curvature/Challenge.lean#L291), [Main](../proofs/anec-small-curvature/src/Main.lean#L1422) | `3d5bbc73cff9 / f66adb512774 / f1e06cf6d01d` | 79 / 91; 1–3 equivalence without ceiling, rigidity and `MC` through $9/11$, kernel 894 weight $a/20$ |
| [FRWRigid.frw_rigidity_kernels](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L38) | `7073ea57295c / 163415add80a / 142dff53681d` | 150 / 152; I conditional positive-acceleration signs, II global monotonicity and constant case, not the end proof |
| [MasterConjecture.wgh_mirror](../proofs/anec-wgh-mirror/Challenge.lean) | `080fc447c952 / b0a682bc5780 / c021c805e6ab` | 374 / 376; negated `MC` with smallness and Cauchy time for $\alpha>0,\beta<-3\alpha/2$, not DEC or all-ray completeness |
| [u_line_rigid](../proofs/anec-small-u-line/Challenge.lean#L10) | `465d6d68836d / 01d7a81261c9 / fdc6c35963b3` | 345 / 346; scalar coercivity, positive comparison and two divergent inverse-square weights |

[Definitions 19–64](../proofs/anec-effective-coupling/Challenge.lean#L19), 103–134 and 158–221 match the curvature convention, full sixteen equalities, conformal pullback (no onto condition), smooth symmetric conserved NEC residual and nonzero null tangent on the entire affine axis. `MC` adds exclusion of AC timelike competitors and integrability, unlike the staticity clauses. Test definitions at 230ff. use the actual Schouten rank-one equation and real generalized Ricci eigenpairs, not eigenvalue counting or a frame norm. Effective 5 is `MC` at zero $\alpha$, not metric rigidity; zero coefficients admit the curved incomplete exponential. Clause 8 has $\beta\le0$, positive $f$ and both eventual signs. None certifies the new sign map, stronger thresholds, source, full-extension or state claims.

All five [configs](../proofs/anec-effective-coupling/comparator.json) compare `Challenge` with `Main`, Nanoda enabled, allowed `Classical.choice`, `Quot.sound`, `propext`. This is policy, not an independent axiom audit. Lean `leanprover/lean4:v4.35.0`; [manifest](../proofs/anec-effective-coupling/lake-manifest.json) Mathlib `inputRev` tag versus Lake commit request, resolved and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. I compared all nine resolved revisions across exports: also plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. [Replay instructions](../proofs.md) are for a fresh comparison. The historical warning, raw logs, checker builds, failed submissions and private order (reported 67–69 before 70, 101/104/109/112/116/119 before 122) cannot be authenticated or replayed historically from accepted-only files.

**Order checked against public commit metadata and raw bytes, UTC December 2026.** 12th [05:42](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) v1 `8ad66b1d` and report 1 → [08:25](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) reports 2–3 same draft → [09:11](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) both chart Challenges and Mains available with matching hashes → [19:14](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) v2 `d1d02bde` (no pair identified) → 13th [07:27](https://github.com/benbromhead/alcubierre_metric/commit/e867c76955e3b9449f9cdb2de7fed9a7157cdcf7) v3 `6115e189` and 4–5, before the 19:54 snapshot → 28th [17:31](https://github.com/benbromhead/alcubierre_metric/commit/d7aaa104aa6b3b0e683e46467552d511440d614c) v4 `3b5a04e2` and 6–7 → 29th [08:38](https://github.com/benbromhead/alcubierre_metric/commit/a081c487c417259da5182a04f747357ebfd15e64) v5 and 8–9. The present v6.1 and journal are local review inputs, not a checked public release.

**Individual earlier requests on these bytes.** “Addressed” concerns the flat text, not closure of other manuscripts.

| Request | Decision |
|---|---|
| R14a, a.1; S08a, .1, .4 | Addressed: two ends in chart and exponential countertest, §§1,3,5. |
| R14b; S08.7; R14v3M2 | Addressed: metric containment, not strict inclusion of rigid solutions or a necessary coefficient sign. |
| R14c, R14M1, R14P2 | Addressed: [12–13] horizon/weighted qualification; use direct $Z'\le-Z^2/3$ at zero $\beta$. |
| R14M2, R14P1; S08b, .2 | Recorded, improved and family thresholds distinguished; sharp joint optimization still open. |
| R14M2.1, .2, .3; R14v3M1 | Respectively separated estimate and endpoint reasoning, capped joint envelope, two-jet method limitation and strict continuity gap pass at analytical scope. |
| R14v3P1, P2, P3 | Original scalar peak and endpoint, zero transfer tolerance and trace/counterterm conventions addressed. |
| R14v4M1, E1, P4c; R14v5E3 | History addressed: early closed lower end versus later open $4617/2339$; [Track A v4 heading 389](https://github.com/benbromhead/alcubierre_metric/blob/59691974d2637d05f1df7f778c56107c9203f075/research/papers/frw-anec-classification.md#L389) differs from tighter lines 405–422, $(2313/1171,2493/1001)$; line 812 still refers to v3. Keep generation labels. |
| R14v4M2, M3 | $2349/1183$ superseded analytically; .15 time peak and additional rescaling pass. |
| R14v4P1, P2, P3 | Weak sign at zero beta, conditional locality and smooth velocity reversal addressed separately. Literal [7] normalization **not** accepted. |
| R14v4P4, P4a, P4b; S08e, .8; S10d, .7, S10e, .8 | Abstract scope, varied coefficients, table and numbered sources addressed locally. Preserve rate versus square, actual versus reference scale at merger. |
| R14v4P5 | .12 includes $1/12500$ conservatively; no cross-scale reuse or positive limiting null sum. |
| R14v5M1, P3; S08c, .5 | End gap addressed in §4.1, including the boundary; conditional I versus global II and closed restrictions preserved. |
| R14v5M2, P2 | Addressed: [old R23 line 733](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/frw-anec-classification.md#L733) versus [corrected line 785](https://github.com/benbromhead/alcubierre_metric/blob/59691974d2637d05f1df7f778c56107c9203f075/research/papers/frw-anec-classification.md#L785). |
| R14v5M2a, M2b | Both minors addressed: actual mirror tests 388–403 and explicit $\beta=0$ in §5.1. |
| R14v5P1; R2, S10b, .6 | Interior field probes and conversion addressed; retain R14v6P3 warning even at small Planck curvature. |
| R14v5E1; R14v6E1; R19v5E5, R19v6E4, R23v4E7, R23v5E10 | .29–.30 and A pass as equations; WEC/DEC synthesis still needs R14v6P4. |
| R14v5E2 | .20–22 and .24–24b compared in §2; strict III retained appropriately. Contact exclusions not asserted as receipts or a sharp global result. |
| S08d, .3; R4, R6 | Domain and extension distinctions pass for comparison. No claim of an inextendible NEC pulse or all possible continuations. |
| R3, S10.1; R5 | Joint diagnostic passes as a specified comoving test; matter distinction passes with sign improvements R14v6P2, P2a. |
| R7, S10a, .2; R19v4E1, R23v3E13–14 | Retain one flat-led FRW synthesis; not a separate classification. Cross-paper synchronization still open. |
| R9, S10c, .3, .10 | Conditional cosmology, not propulsion, a stationary P05 result or a reproducibility theorem. |
| S08.6, S10.9, S11a, .1 | Partial: [19] checked; [22] lower notice readable except ratio glyph. Originals missing below. Add [1]. |
| S11b, .1, .2, .2a, .2b, .2c, .2d, .2e | Scoped Jordan comparison [14], order reduction [15–17], homogeneous map, static and trace mismatches, divergence and lapse tests below; authoritative corrections and journal comparison open. |
| S11b.3, .4 | [5] branch rejection is not a premise, [9] is a closed prescription, not signed flat freedom. |
| R1, S12b, S10.4 | Partial, R14v6P5. Require a clean independent pinned replay; §6 supplies a runnable reduction for the flat metric only. |
| S12a, S10.5; R8, S12c | This physics report and its calculation only. Require independent correctness on the same digest, fresh checks after revision and human QFT-on-curved-spacetime review before submission. |

## 6. Independent calculation and observed output

**Command:** save the following block as `check_flat.py` and run `python3 -I check_flat.py` with SymPy 1.14.0 installed in that interpreter. I ran the block in isolated Python 3.12.3 evaluation (the last derivative/count lines as an additional cell on the same definitions). No project imports, evidence programs or Lean. Assumptions: smooth positive scale factor, flat Cartesian metric, signature $-+++$, purely temporal jets. Code `J,K,L` are the first three time derivatives of $H$; `A,B` in the code are $\alpha,\beta$. Lowercase `l,b` in the polynomial functions are actual hatted coefficients. The barrier calculation uses $h=1,\beta=1$ in rescaled units, $v=g'$, $y>0$ for the energy. Profile extrema include limiting $x=1$. Exact Bernstein coefficients bound polynomials by convexity; each split halves a cell by adjacent averages, early exit only on a positive lower bound while more than five levels remain. Root cells come from rational isolation; printed root ratios are midpoint approximations, **not** interval endpoints. The four numbers per ratio are the ratio, least null and potential-quotient controls, and SEC combination at $x=.1$. The second-derivative range prints the signed profile controls. The inverse field metric is $(dx/d\phi)^2=2xg/w$.

```python
import sympy as S
from math import comb
from itertools import product
Q=S.Rational
# Diagonal metric: all spatial derivatives vanish. Differentiate time jets.
a,H,J,K,L,A,B=S.symbols('a H J K L A B')
def dt(z):
    return sum(S.diff(z,t)*v for t,v in zip((a,H,J,K),(a*H,J,K,L)))
def d(i,z): return dt(z) if i==0 else 0
I=range(4); M=S.diag(-1,a*a,a*a,a*a); inv=M.inv()
C={(i,j,k):inv[i,i]*(d(j,M[i,k])+d(k,M[i,j])-d(i,M[j,k]))/2
   for i,j,k in product(I,repeat=3)}
Ric=S.Matrix(4,4,lambda i,j: S.expand(sum(d(k,C[k,i,j])-d(j,C[k,i,k])+
    sum(C[k,k,l]*C[l,i,j]-C[k,j,l]*C[l,i,k] for l in I) for k in I)))
T=(inv*Ric).applyfunc(S.cancel); R=S.expand(T.trace())
D=S.Matrix(4,4,lambda i,j:d(i,d(j,R))-C[0,i,j]*dt(R))
P=2*D-2*M*(inv*D).trace()+M*R**2/2-2*R*Ric
Z=Ric*T-2*R*Ric/3+M*(R**2/4-(T*T).trace()/2)
res=Ric-M*R/2+A*P/6+B*Z
rho=3*(H**2-B*H**4+A*(J**2-6*H**2*J-2*H*K))
N=-2*J+4*B*H**2*J+A*(12*J**2+6*H*K+2*L)
assert all(S.expand(v)==0 for v in res-S.diag(rho,*([a*a*(N-rho)]*3)))
assert S.expand(dt(rho)+3*H*N)==0
print('Ricci',list(T.diagonal()),'residual and conservation OK')
# Here h=1, beta=1, alpha=1/k. Differentiate along the regular ODE.
y,g,v,r,k,m=S.symbols('y g v r k m',positive=True)
flow=(g,v,k*(1-2*y*y)*g-6*g*g-3*y*v+k*m*r/2,-m*y*r)
def dot(z): return sum(S.diff(z,t)*w for t,w in zip((y,g,v,r),flow))
sub={H:y,J:g,K:v,L:flow[2],A:1/k,B:1}
constraint=rho.subs(sub)/3-r; energy=(g*g-k*(r+y*y-y**4/3))/(8*y)
print('N, constraint drift, constrained energy drift:',*[S.factor(z) for z in
    (N.subs(sub),dot(constraint),dot(energy)+g*k*constraint/(8*y*y))])
print('trap slack',S.factor(3/(8*S.sqrt(2))-3*S.sqrt(2)/128-Q(3,64)))
x=S.Symbol('x'); dx=lambda z:S.diff(z,x)
def profiles(P,l,b):
    G=S.expand((1-x)*P); q=S.expand(rho.subs({A:l,B:b,H:S.sqrt(x),J:G,K:2*S.sqrt(x)*G*dx(G)}))
    w=-dx(q)/3
    return G,w,S.expand(q-G*w)
def controls(z,n=5):
    co=S.Poly(z,x).all_coeffs()[::-1]; deg=len(co)-1
    b=[sum(co[j]*comb(i,j)/comb(deg,j) for j in range(i+1)) for i in range(deg+1)]
    def lower(b,n):
        if not n or (n>5 and min(b)>0):return min(b)
        l=[];r=[]
        while b:
            l.append(b[0]);r.append(b[-1]);b=[(i+j)/2 for i,j in zip(b,b[1:])]
        return min(lower(l,n-1),lower(r[::-1],n-1))
    return lower(b,n)
P=(45+16*x+6*x*x+8*x**3)/25
for ratio in (Q(9,2),Q(657,100),Q(33,5)):
    G,w,V=profiles(P,1/ratio,1)
    print(ratio,*[round(float(z),9) for z in (controls(w),controls(S.cancel(V/(1-x)**2)),
           (4*G*w-2*V).subs(x,Q(1,10)))])
U=S.expand(ratio*(w+1-2*x)); D0=S.Poly((1-2*x)*dx(U)+2*U,x)
for (lo,hi),mul in D0.intervals(eps=Q(1,10**14),inf=0,sup=1):
    j=(lo+hi)/2; print('root cell',int(2**24*j),mul,round(float((U/(1-2*x)).subs(x,j)),7))
contact=2*x*G*dx(dx(dx(U)))+(3*G+12*x*dx(G)+9*x)*dx(dx(U))
cell=1614819; print('contact signs',*[float(controls(S.expand(z.subs(x,(cell+x)/2**24)),0))
    for z in (dx(dx(U)),-contact)])
q1=4*x*G**2*dx(G)**2/G.subs(x,0)**2; q2=G*(dx(G**2)+2*x*dx(dx(G**2)))/G.subs(x,0)
print('variation',float(q1.subs(x,Q(1,4))),float(-controls(-q1)),controls(q2),float(-controls(-q2)))
f=(1-x**2)*(1+2*x**2/5); top=-9*(f-x*dx(f))**2/(2*dx(dx(f)))
print('monotone bound',S.N(S.integrate(top,(x,0,1))/S.integrate(f*(1-2*x*x),(x,0,1)),14))
# Strict III. Sample interior mass by changing the field-coordinate metric.
co=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,
    -23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,
    -93687420,-100000000,60627397,100000000,-67402102]
P=sum(vv*x**i for i,vv in enumerate(co))/10**6
l,b=Q('0.20430778'),Q('0.47253815');G,w,V=profiles(P,l,b)
j=Q(877907208,2**30); at=lambda z:z.subs(x,j)
invfield=2*x*G/w
mass=at(invfield)*at(dx(dx(V)))+at(dx(invfield))*at(dx(V))/2
print('III floor, F limit, center D2 test',S.floor(mass),float(1-4*l-2*b),float(-2*l*G.subs(x,0)*dx(G).subs(x,0)))
print('Planck factor per inverse scalar count',float(-mass*b*360*S.pi))
for z in (P-Q('1.749'),-dx(G)-Q('1.600'),dx(G)+Q('2.321'),V-Q('1.582'),
          w-Q('3.86e-8'),2*P*w-Q('1.76e-7'),Q('2.47974949')-6*l*(G+2*x)):
    assert controls(z,10)>0
print('III seven continuum margins positive')
q1=4*l*x*G**2*dx(G)**2/G.subs(x,0)**2
q2=l*G*(dx(G**2)+2*x*dx(dx(G**2)))/G.subs(x,0)
print('III D1 squared probe/upper; D2 signed range',*[float(z) for z in
      (q1.subs(x,Q(1,4)),-controls(-q1),controls(q2),-controls(-q2))])
for chi in (-18,12):
    mix=S.cancel((62*l-chi*b)/(b-l)); ns,nv=mix.as_numer_denom()
    hp=360*S.pi*b/(ns+62*nv)
    print('III unshifted',chi,ns,nv,float(hp),float(-mass*hp))
```

Observed output:

```text
Ricci [3*H**2 + 3*J, 3*H**2 + J, 3*H**2 + J, 3*H**2 + J] residual and conservation OK
N, constraint drift, constrained energy drift: m*r 0 (-6*g**2 + k*m*r)/8
trap slack 3*(-2 + 7*sqrt(2))/128
9/2 0.024536664 1.3104 -0.357726544
657/100 0.000132644 1.464657534 -2.955940088
33/5 -0.003577421 1.466181818 -2.981614135
root cell 1614819 1 6.5711541
root cell 4587341 1 6.612704
root cell 6183871 1 6.5942797
root cell 9473076 1 3.3327417
contact signs 6.774560025639317 11.276238647461653
variation 1.268157515625 2.1755549824899933 -522/125 3.2124468623902693
monotone bound 8.5645743037925
III floor, F limit, center D2 test -22840383 -0.76230742 1.14429136389128
Planck factor per inverse scalar count 12206541210.145653
III seven continuum margins positive
III D1 squared probe/upper; D2 signed range 0.31957758477022685 0.3527214670835139 -1.14429136389128 0.3807737656738155
III unshifted -18 2117276906 26823037 1.413716694115407e-07 3.22898299590881
III unshifted 12 699662456 26823037 2.2619467105846512e-07 5.166372793454096
```

## 7. Primary-text ledger

I opened the indicated equations or theorem passages, not merely the abstracts. Numbers here belong to this report, not v6.1.

1. [Mukherjee, Paul, Maharaj & Beesham v1](https://arxiv.org/pdf/gr-qc/0505103#page=4), pp. 3–4 (2)–(9). Exact overlap and coefficient translation in R14v6P1. Printed (4) even has a factor two on the Ricci-square product; use (7) directly.
2. [Wen, *Negative Averaged Null Energy and Decreasing Generalized Entropy in a Semiclassical Bounce*](https://www.alphaxiv.org/abs/2612.negative-null-energy-semiclassical-bounce.pdf), (8)–(11), (A3), (S1), (S6), (S10)–(S14). $a^2=\cosh(2h_Wt)$, $\beta=2\alpha_W/M_W^2$, vector negative enthalpy and positive direct Casimir term. R14v6P2a uses precisely the specified period and twists.
3. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), (3.2), (3.4)–(3.9). Separate trace-free state term, negative Euler coefficient, Majorana weights; not a wall-state transplantation.
4. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), (2.6)–(2.11), (2.17)–(2.19), (2.27)–(2.28). Dirac counts and alternate vector box coefficients. Euclidean pole regularity fixes their $C$ to half their dimensionless counterterm parameter; continuation is **closed** de Sitter, not a flat state choice.
5. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1), (2.13a,b), (4.1)–(4.6b) and following paragraph. Negative inverse-metric variation, reversed third tensor with compensating sign, $+12$; they discard the divergent de Sitter root in the zero-quantum limit. No such branch rule follows from this paper's null coefficient.
6. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2), Definitions 1.1–1.2, Lemmas 2.1, 2.3–2.4, Proposition 3.2. Conformal field, propagator and wavefront transport; no stress prescription.
7. [Moretti v2](https://arxiv.org/pdf/gr-qc/0109048v2), (6)–(7), Theorem 2.1 (18)–(23), pp. 24–25 (55), (57), (59), (62). Printed even-dimensional normalization tested in §3 only for this version.
8. [Hack–Moretti v1](https://arxiv.org/pdf/1202.5107v1#page=7), Definition 2 and (5), half squared separation. Leading singularity only.
9. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1), (64)–(65), (69a), (88)–(90), Proposition 3.1 (92)–(95), (119). $C^4$ closed scale factor, sufficiently regular homogeneous isotropic massless conformal scalar.
10. [Décanini–Folacci v2](https://arxiv.org/pdf/gr-qc/0512118v2), (60), (64), (71), (101), (107a), (111), (144). Feynman normalization, four-dimensional trace and finite ambiguity as in §3.
11. [Herzog–Huang, accepted manuscript](https://link.aps.org/accepted/10.1103/PhysRevD.87.081901), (1)–(2), type D discussion, (11), (23). The four-dimensional bracket equals $2H^{(3)}$; it does not fix arbitrary finite terms.
12. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (25)–(27). Positive entropy density gives $2(\log a)'+(\log f)'$ with affine derivatives at $\beta=0$, not the cubic correction.
13. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Definition 1.3, Theorem 1.6(i) and next paragraph, Lemma 4.2 (4.7), §5 before (5.4). At weight $-\log f$, dimension four and synthetic dimension five, the weighted null Ricci is $N/(a^2 f)$ only at $\beta=0$ in general. The printed statement does not require weighted completeness at five, but the proof uses it and the paragraph discusses its removal. Ordinary completeness and a line hold here; positivity alone as a weight assumption does not imply both integrals $\int f\,d\ell$ diverge.
14. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2), (6)–(8), (15a). Separate Hessian and matter signs, opposite scalar sign. In the manuscript convention the zero-$\beta$ polynomial is $R-\alpha R^2/6$; residual NEC does not supply the other sign.
15. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730, end §V and §VI. Perturbative expansion requirement and matter caveat, not unrestricted fourth-order evolution.
16. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58, (3)–(9), (30)–(39). Equation (9) alone gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. Static unit cylinder $tt$ entries $-18,-6,3$ give $-2\beta_S$ after division by three versus $-6\beta_S$ in (9). (30) needs cosh as in (38), not (31)'s cosine. (37) selects a first-order shifted cosmological term. Mixed lapse denominator in (39) reads cubic; proper-time acceleration squared times the measure needs fourth power. Difference proportional to $(n_{\rm lap}-1)\dot n_{\rm lap}$ is invisible to first variation at unit lapse; no assumed erratum.
17. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), (2.3)–(2.6), (3.5)–(3.14). The single contraction in (2.4) and [16, (4)] leaves $R_{ab}R^{ab}$ in excess of $-2\Box R$ on tracing. On the Weyl-flat locus the difference from $H^{(1)}/3$ is $-H^{(3)}+g_{ab}R^2/12$ by the curvature decomposition, hence divergence $d(R^2/12)$. A doubled contraction cannot cure the independent static time discrepancy. Reversed third sign, radiation and cosmological constant, division by $\dot a\ne0$ at (3.8), and the minus correction in (3.12) versus plus in (3.14) preclude importing the reduced dynamics without qualification.
18. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), Theorem 1 (3.4)–(3.5). Complete flat/open slices, both affine ends, joint liminf versus existing independent-endpoint **total** integral; not existence or positivity of the residual.
19. [Starobinsky 1981 scan](http://jetpletters.ru/ps/1520/article_23236.pdf#page=3), pp. 438–441 (1), (2), scales after (2), (7) and following zero. Under signature reversal $R_*=-R$, $(R_*)^0{}_0=-A$, so $R-2A=6H^2$ yields $F$ for $\alpha=-M_S^{-2},\beta=H_S^{-2}$. Nonlocal terms remain in (7); no generic stability criterion.
20. [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4), §VI Theorem 1. Smooth Bianchi I, complete generator and transverse momentum-kernel null convergence at each time, both reducing to $\dot H\le0$ here, not the residual hypothesis.
21. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2), Condition 1 and discussion before Lemma 1. Self-consistent **total** semiclassical stress on a complete achronal generator, with a curvature-regime qualification; an arbitrary conserved split is insufficient.
22. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), lower entry p. 2695. Correction to the beginning of integration in (3.3), only the time-symmetric bounce among asymptotically classical solutions has finite probability. Text extraction garbles the ratio inequality; direct image requests returned 403. I do not certify the glyph or equate that probability with ANEC.
23. [Medved](https://arxiv.org/pdf/hep-th/0203191), Case B (11)–(12), (18)–(24). Three spatial dimensions, exponent four and radius $2/h$ reproduce the half power and absorbed $-3h^2/4$ radiation with compact slices, not the full Euclidean state or the arbitrary-coefficient transfer.

**Unchecked:** publisher full texts of [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339) (PDF 401 or abstract redirects), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) (full PDF unavailable). No priority inference from metadata or abstracts. No automatic release clearance.
