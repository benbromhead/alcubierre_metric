# Complete flat Friedmann charts v7 — independent physics review
<!-- review: physics a16904c0e7394bc586535147a11c545895bda8b1d0515f5e4a49453465a5dba8 -->

**Verdict: retain the fixed-law classification; add the direct flat scalar comparison; hold submission.** FlatPhysicsVII, independent agent assessment, not human peer review. I found no failure of the flat implication or of the new orbit limits. I would not describe this as establishing or refuting a general semiclassical energy condition. Independent pinned replay and review by a **human specialist in quantum field theory on curved spacetime** remain necessary before submission.

**Abstract.** I checked the smooth positive whole-axis flat slicing with full Euclidean sections, a two-ended complete null geodesic **in the chart**, global residual NEC and the specified unreduced local tensor with **no extra radiation**. The recorded amplitude cut $9/11$ already excludes nonconstant solutions even before adding the two $0.1$ comoving variation cuts. The analytical nonstatic infimum over both real coefficients lies strictly between $117819/59273$ and $2.47975$. Strict III has $\inf F=-.76230742$, shorter-length $D_2^{(\alpha)}=1.14429136\ldots$, and a reconstructed field with curvature below $-2.2840\,10^7h^2$ at one point. More directly relevant to the quantum application, the **unshifted conformal scalar** expanding orbit has $c_*=12$, $\inf F=-5$, $D_1>.337$, $D_2>.164$ (my bounds below). A small Planck curvature after replication does not change these tests. A prior flat cosmological semiclassical equation and state theorem [23] directly overlap this case. Separately, the journal's large-ratio $D_1\to2$, $D_2\to3.04885\ldots$ concern one expanding orbit and the shorter length, not all competitors or a formal result.

**Evidence and separation.** I independently get the marker SHA-256 for [D, the assigned v7](flat-frw-rigidity.md), and `6b3f1df639957a567576b8a59ecfdf07397ec2bad3819a7a780c191774789322` for [J, 30 December 19:00 UTC lines 1–53 including LF](../../logs/20261230T190002Z.md#L1-L53), **not** part of D. The original evidence tree still had v6.1, not this v7 or the new 19:00 file. The following prefixes are SHA-256 of the prior evidence (matching the original tree): [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`; [reviews 10](flat-frw-rigidity.review10.md) `4408bbd03964` and [11](flat-frw-rigidity.review11.md) `e3cae34a2588` on **v6.1** `c80606bb9f81`; [04 closeout](../../logs/20261230T040002Z.md#current-review-actions) `f717d400b929`, [05](../../logs/20261230T050002Z.md#incoming-flat-comparison) `8d56a596c326`, [08](../../logs/20261230T080002Z.md#L5-L63) `2518270b463b`, [15](../../logs/20261230T150002Z.md#comparing-first-visits) `870577114fee`, [16](../../logs/20261230T160002Z.md#a-common-scalar-subtraction-on-two-cosmologies) `bf52a33ae664`, [17](../../logs/20261230T170002Z.md#incoming-evidence) `f6b748533303`. Comparisons: [R19](frw-classification.md) `8ba4a7acba89`, [R23](frw-anec-classification.md) `9ae404ab3394`, [R16](closed-frw-rigidity.md) `fee2c88a4ead`, [R11](small-curvature.md) `4b04cd0f03f0`, [mirror](non-frw-anec-counterexamples.md) `27b568b424d1`, [R10](anomaly-classification.md) `c2f337d4b3e4`. No other new report used. No evidence program or proof was executed.

| Notation | Meaning in this report |
|---|---|
| $a,t,H,\ell,h$ | scale, cosmic time, $\dot a/a$, affine time $d\ell=a\,dt$, inverse time unit |
| $G,T^Q,S_{\rm cl}$ | Einstein total, prescribed model, residual $G-T^Q$ on shell; subscript $r$ for a radiation reassignment |
| $\rho,p,N$ | residual density, pressure, sum; superscript phys denotes unabsorbed quantities |
| $A,B,R,U,f,F$ | mixed time and spatial Ricci eigenvalues, scalar, $R/6$, $1-\alpha R/3$, $f-2\beta H^2$ |
| $\alpha,\beta,L,E,c_*,D_j^{(\gamma)}$ | absorbed length-squared parameters, actual $\alpha h^2,\beta h^2$, joint amplitude (4), variation on $\sqrt{\lvert\gamma\rvert}$; unqualified $D_j$ uses the larger length |
| $\ell_P,n_s,n_M,n_v,\chi_v,\kappa$ | Planck length, real scalar, Majorana and vector counts, vector box weight, full Lorentzian source-action coefficient |
| $x,P,g,w,r,V,\phi$ | polynomial-flow $(H/h)^2$, speed factor, $(1-x)P$, $N/(2h^2g)$, $\rho/h^2$, $r-gw$, normalized classical scalar |
| $C_r,J_r$ | absorbed radiation coefficient, $a^4(1-x)$ on polynomial flows |
| $k,K,s,y,u,b,e,Y$ | positive ratio $\beta/\alpha$, $\sqrt k$, $t/\sqrt\alpha$, $\sqrt\beta H$, $\sqrt y$ on A, $dy/ds$, J's energy, first peak of $y$ when finite; primes mean $s$ derivatives unless labeled |
| $q,\mathcal J,\mathcal W,w_0,w_{00},v_1$ | comoving time separation, transverse Jacobi solution, normalized smooth remainder, coincidence value and one-leg time Hessian, coefficient in [20] |
| $z,\tau_A,G_d,W_d,d$ | $\sqrt{3/2}$, $t/\sqrt\beta$, positive first-rise $dy/d\tau_A$ at load parameter $d$, its square, initial speed for constant density $3d^2/(k\beta)$; index zero denotes A |

## 1. Material findings and scope of application

**R14v7P1 — direct prior flat equation and Hadamard-state construction missing (D §§5.2, 5.5, 6).** Add [23], especially pp. 8–10 (19)–(23), Theorem 1(i)–(iii) and its proof, not just the older special metric [22]. At zero mass, $\xi=1/6$, their $k_2=0$. Divide (21) by $-k_4a^2/2$: the differentiated scale-factor bracket divided by $a^2$ is $H\ddot H-\dot H^2/2+3H^2\dot H$. The result **is the zero-residual density equation** with
$$
 \alpha=k_1/k_4,\qquad \beta=k_3/(2k_4),\qquad
 k_1=12(3c_3+c_4)+1/(480\pi^2),\quad k_3=1/(240\pi^2),\quad k_4=6/(8\pi G_N)
$$
for their unit field normalization. Their box has the opposite sign (p. 3); their (19) divided by $k_4$ is $U-\alpha(\ddot U+3H\dot U)-2\beta H^2(\dot H+H^2)=0$, precisely the trace. Their $c_3,c_4$ are finite terms, not particle weights. For $k_1\ne0$ the nondegeneracy condition holds on all positive scales; A obeys the initial constraint at any finite slice. They state existence of a massless Hadamard state with vanishing moments on the solution interval, using a smooth transition from Minkowski space and propagation. This is a close antecedent of the flat-past idea, though D compares germs of explicit conformal kernels instead. Use a **finite** earlier time for a cutoff if the solution extends to the infinite past; literal fractions of an infinite endpoint in their proof would not define it. Their (23) contains the constant-rate endpoints; I did not find D's complete-line argument or J's extrema there. Do not transfer a prescription across changing finite terms, infer a state for arbitrary residuals, or mistake a local existence theorem for the global saddle construction. The comparison strengthens relevance without conferring priority or EFT control.

**R14v7P2 — make the physical example explicit (analytical addition, not a counterexample to D).** D gives valid bounds for A but its derivative *upper* bounds do not decide slow variation at the simplest unshifted state match. With just conformal scalars and zero extra terms in the expanded [20] prescription, $k=1$ independent of multiplicity. Here is a non-sampled test. On the first rise the density constraint is
$$
 2yb b_y+6y^2 b-b^2-y^2(1-y^2)=0 .
$$
For $v(y)=y(1-y)(1-y/2)$ the left side equals $y^4(1-y)(7-5y)/4>0$ on $(0,1)$. Thus $(b^2-v^2)/y$ satisfies a linear equation with damping $6y/(b+v)$ and strictly negative forcing (minus this defect divided by $y^2$). Its initial limit is zero, so $0<b<v$; the rise cannot stop below one by $b'>0$ at zero speed there, nor reach one in finite time. This gives $\|b\|_\infty\le1/(3\sqrt3)$ and $b\le y(1-y)$, so the three amplitude products are bounded by $12,3,3$, with the scalar limit $12$; $F=1-6y^2-2b$ decreases to $-5$ by §4 below. Neither endpoint extremum is attained. At $y=1/6$, integrating the speed equation from zero gives
$$
 b^2=y^2-y^4/3-6y\int_0^y b(\xi)d\xi>493/31104,\qquad
 b'=b^2/(2y)+y(1-y^2)/2-3yb>673/10368.
$$
The second bound uses $b<v$ in the negative term. At this event $b/\|b\|_\infty>.65417$ and $b'/\|b\|_\infty>.33728$. The forward quadratic lower tangent with curvature $-\|b''\|_\infty$ cannot exceed $\|b\|_\infty$; hence $D_2\ge (b'/\|b\|_\infty)^2/[2(1-b/\|b\|_\infty)]>.16448$. Both lengths coincide. Thus even this direct state candidate fails **both** derivative tests separately. Its $\sup R\ell_P^2=4320\pi/n_s$ drops below one at $n_s=13572$, while $F$ still changes sign, the derivative bounds persist, and the higher-derivative growing mode remains. No conclusion about the full coupled spectrum follows. Distinguish a formal self-consistent solution in a specified semiclassical prescription from a controlled approximation to quantum gravity; the former is a serious test case for [11], not a resolution of its physical domain.

## 2. Reduction, energy, regime and geometry

With signature $-+++$ I obtain $\Gamma^t_{ij}=Ha^2\delta_{ij}$, $\Gamma^i_{tj}=H\delta^i_j$, $A=3(\dot H+H^2)$, $B=\dot H+3H^2$, $U=\dot H+2H^2$. The Schouten metric coefficient is $H^2/2$ by the spatial block and the rank argument, **not** $B$. The scalar spatial Hessian is $-H\dot R g_{ij}$; the two curvature time components are $-6H\dot R+3R\dot H$ and $-3H^4$, so
$$
 \rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H),\qquad
 N=-2F\dot H-\ddot f+H\dot f .
$$
The null Hessian acts on $f$, not $F$. Differentiation gives $\dot\rho=-3HN$ also at a waist; there one must not infer pressure by division. D §2 links [a runnable metric-to-all-components reduction](flat-frw-rigidity.review2.md#5-attached-independent-calculation) and [an alternative](flat-frw-rigidity.review11.md#6-independent-calculation-and-observed-output); I inspected their scope, not their execution. My separate calculation below tests the absolute scalar time split and strict III.

**Rigidity checks.** On the whole axis the spatial and scalar differential barriers give $3|\beta|H^2,12|\alpha|H^2\le c_*$ and $F\ge1-c_*$. Thus the recorded tests overlap for nonnegative $\beta$ at $9/11$; the $.1,.05$ exponential has $c_*=1.2,F=.5$ before imposing completeness. In (9) the reciprocal escape uses a uniform quadratic coefficient ($1/20$ or $11/36$), not a uniform floor on positive $F$. For weak sign with $\beta\ge0$, an interior zero of $f$ propagates by the local two-sided integral inequality; the surviving complete nonstatic exception is the half power at $\beta=0,\alpha>0$. For positive $\alpha$ and negative $\beta$, a positive-$\dot H$ component with constant $U$ cannot also have identically zero $F$. The $9/7$ estimate, quotient improvement, and strict joint lower bound are analytical. In (14) the parameters are constant on the orbit. The capped ratio provides an inequality, not an equality; concavity on each upper segment and strict compact margins on each of finitely many closed bands are the reason a **common** small increase is possible. Local jet failure at $189/95$ is not a global solution. I did not repeat every intermediate Bernstein table.

The end argument uses global NEC, not a sign merely at the waist or an assumed average. Clipping near zero at $\alpha=0$ is enough. In D's (13), orient a nonzero monotone quantity toward the negative tail. For $\alpha>0$ summable doubling times exclude sustained expansion, and the contracting small-minimum sequence gives a density **limsup**, enough by conservation to bound the primitive and force integrable contraction. For $\alpha<0$ finite primitive limit gives negligible unit-interval oscillation by the square integral, hence bounded rate by translated means. In the divergent case the positive-component fourth-power loss and logarithmic boundary cancellations use no strict quartic sign, so survive $\beta=-9\alpha$. Vanishing unit costs would force the rescaled velocity to zero in local square mean with derivative converging to a nonzero constant distributionally. The two complementary affine density estimates need no eventual branch choice. I find no physical extra end condition missing. Nonnegative density for negative $\alpha$ and positive $\beta$ prevents $\beta H^2>1$ by outward growth and a finite-time pole. Thus the **universal staticity regions** under D's premises are $\alpha=0$ or $\beta+9\alpha\le0$ for NEC and $\alpha\le0$ or $\beta+9\alpha\le0$ for WEC or DEC. The converses use strict powers, the zero-beta half power, and at every positive pair A, **not** thermal A′ ([early table](../anec/round1/frw.md#L21-L22) `8a8a74208282`, [audit](../anec/round1/verify-frw.md#L48-L49) `01a8e92f1dd1`). The old zero was spatial curvature. A is expanding, not a bounce: energy drops strictly on every nontrivial interval, trapping the positive arm away from zero forward, with only the unit equilibrium invariant at zero loss. $H>0$ then gives $N=0$ from $\rho=0$. Its past growing mode $H\sim {\rm const}\, e^{t/\sqrt\alpha}$ agrees with $(1+\alpha\Box)R=0$ at linear order; the future $1/\sqrt\beta$ diverges in the no-anomaly limit.

**Domains.** Conserved null spatial momentum gives $a\,dt/d\ell=1$ after normalization. A conformally flat slab has Cauchy slices and every finite straight null chord saturates the spatial distance bound, excluding an absolutely continuous timelike competitor; this alone says nothing about affine ends. At $a=e^{ht}$ the past interval from zero is $1/h$. Its proper patch extends smoothly to de Sitter with the same tensors and invariant tests, full spherical conformal duration $\pi$ and every finite arc shorter than the antipodal cut. The ambient linear geodesic equation gives completeness there, **not** a complete flat slicing. On full powers, polynomial flows, A, constant charts and the small-load bounces below, the scale floor bounds velocities by momentum and norm for all geodesic types on finite affine intervals. Position and velocity cannot escape; continuation proves completeness. A small normal-neighborhood geodesic from inside to a boundary point would then contradict uniqueness in any proper connected smooth equal-dimensional extension. No low-regularity claim. On these nonconstant examples $H/a$ vanishes at both ends, so the absolutely convergent total average is $-2\int H^2dt/a<0$. For A use the past exponential and bounded derivative with future exponential scale growth, not monotonicity for every ratio.

The [round comparison](frw-classification.md#L599-L606) drops flatness. The equatorial cut admits finite escapes; the full spheres retain homogeneous signs, have duration below $\pi$, a scale floor and conserved spatial momentum norm, so the complete, inextendible extensions have achronal generators. I checked the scope of the [reported enclosures](frw-classification.md#L599-L606), not a new enclosure: ratios 7–10 and 10–28 have respective $\inf F$ in $[.01,.09),[.0065,.04)$, costs above $2,1.8$ and $\alpha$-length tests on $\dot H-a^{-2}$ above $(.30,.37),(.24,.15)$. The round triples are 0000/1110/0000. Neither passes. [R16 §3.2](closed-frw-rigidity.md#L253-L275) keeps the entire cosmic axis, full sphere, duration at most $\pi$, negative $\alpha$, positive $\beta$ and global NEC: WEC through $17/6$, amplitude $9/11$ through $51/2$, or $3/4$ at all ratios; the shifted half-floor comparison needs the stated positive $2\beta+4\alpha$. No unrestricted inference.

The [pulse](small-curvature.md#73-domain-achronality-and-the-natural-extension) and [mirror](non-frw-anec-counterexamples.md#L414-L430) drop homogeneity. Proper open lens images, not proper maps, have complete lines only on a sheet and escaping directions. A small null tilt at the transverse sign loss works since $2x_p^3-12x_p^2+15x_p-6$ starts at $-1$ and decreases on $[1,2]$; the mirror's first cosine zero gives transverse excess $-12$ in positive leading pulse units. The ambient conformal continuations preserve achronality and are null complete by the scale lower bound, not NEC. For the first, translation momenta and the transverse tangent bound give timelike continuation; for the mirror the smooth bounded periodic transverse profile with compact pulse time gives bounded transverse acceleration for fixed null momentum, hence timelike continuation as well. Timelike geodesic chains then exclude smooth extensions of the ambient metrics. The two small-profile lenses have residual 1110 (WEC/DEC and failure of SEC analytical); the natural extensions have residual 0000. A negative complete total average excludes total NEC, hence total 0000 and, by the lens residual inequality at the point of negative total sum, model 0000, persisting on extension. This does not exclude all alternative continuations of the lenses. Relative wave and transverse tests approach unit magnitude (signed $-1$ for the mirror), not a measurement of the FRW norm.

## 3. Matter and scale audit

Here are my global four-bit tests (NEC, WEC, DEC, SEC; zero = fails somewhere, ? = undetermined). Test the sum, then density for WEC, twice density minus sum for DEC, three sums minus twice density for SEC, each in conjunction with NEC. The last two columns refer to the indicated split only.

| Profile | $G$ | $S_{\rm cl}$ | $T^Q$ |
|---|---|---|---|
| Flat static |1111|1111|1111|
| Exponential at $L=E=1/20$, also full extension |1110|1110|1110|
| Exponential at zero coefficients |1110|1110|1111|
| Half power $(1,0)$, all power minimizers, both same-rate comparisons, WEC powers and polynomial examples |0000|1110|0000|
| Strict powers with positive $\alpha$, $\beta H_\infty^2\le1$ / above one |0000|1110 / 1000|0000|
| Strict powers with negative $\alpha$ |0000|1001|0000|
| A including logistic; unit power $(1/2,1)$ also with $0\le C_r/h^2\le1.5$ |0000|1111|0000|
| Unit power at zero coefficients |0000|0000|1111|
| I–III with the displayed sufficient positive transfers; small negative-transfer half power **after** change |0000|1110|0000|
| Half power at zero coefficients **before** change |0000|0000|1111|
| [21] local and local plus direct radiation |0000|0000|0000|
| NEC hypothesis without further specialization |????|1???|????|

The zero residual obeys all four; a strictly positive constant vacuum load fails SEC. At the bounce or on a rise $G$ has negative null sum, hence so does the model if the residual obeys NEC. A nonnegative radiation term alone is 1111, negative 0000. For the small unmodified half-power law the residual is 0000; original model NEC requires and suffices $L\le0,2L+E\le0$, WEC and DEC then require and suffice $E\ge0$, SEC iff $L,E\le0$. I make no inference about additional work terms outside these examples.

* The two endpoint pairs in §5.1 determine both $c_*$ and $\inf F$ since the products are affine before absolute values. For powers $D_1=4\sqrt{\max(|L|,|E|)}/(3\sqrt3)$ and $D_2=2\max(|L|,|E|)$ with an active length. Half power $(1,0)$ costs 3 and has zero multiplier. Minimization forces $\nu=2/3,L=1/2$ but $E=9/8+\delta$ with $0\le\delta\le5/24$ by the limiting null sum and central time eigenvalue; cost $8/3$, infimum $-8(1+\delta)/9$. The field $\sqrt{32\delta/27}\operatorname{sech}(ht)$ **turns** at the waist; substituting into the quadratic potential works through zero velocity, unlike choosing a one-sided square root. Unit radiation costs 6 and reaches $F\to-3$. Logistic A has $K=3/2,b=y(1-y)$, cost $16/3$, $\inf F=-25/9$, $(D_1^{(\alpha)},D_2^{(\alpha)})=(2/(3\sqrt3),1/2)$ by differentiating twice, and total integral $-6/(5\sqrt\beta)$. For general A, $m=\sqrt{3k}/2$ bounds $|Kb|$; D's $[\max(3,12/k),\max(3m+9,6(m+6)/k)]$ and $[-5-(2m+12)/k,-1-4/k]$ are bounds for amplitude and coupling infimum, not sampled extrema. The derivative estimates there follow by differentiating the speed equation with $|Kb/y|\le K$; divide by the *actual* norm and convert lengths before testing.
* At reference scale, original/I/II have costs respectively in $(2.4929,2.493)$, $2.489523609375$, $2.4842169$, $1-\inf F=1.753125,1.751371875,1.77436$, shorter squared-first probes above $.341,.3406,.3254$ and second probes at least $1.2138885,1.2126746115,1.1600115048$. Multiply all by the common scale; multiply both derivative columns further by $E/L$ for the longer squared-first and second tests. The actual II endpoint uses $10^7/10000383$, not a changed polynomial. III gives $2.47974946<c_*<2.47974949$, $D_1>.8597$, $D_2>2.6466$ by §7. The zero-transfer WEC interpolation from $4.5$ to $6.17$ at $E=.999$ costs $5.3946$, $\inf F=1-4L-2E$, shorter squared-first and second above $.2277,.746$, larger second above $4.6$; interpolate in $L$, not $k$. This is not a WEC frontier.
* For $w>0$, $r_x=-3w$, $(d\phi/d\arcsin\sqrt x)^2=2w/P$ on the expanding branch; continue in the **signed** angle across the bounce. Positive periodic angular derivative gives a global smooth field coordinate and conservation supplies its field equation. $V_{\phi\phi}=P(1)(3-P(1))$ at either end; $2$ on I–III is no bound on the interior. The negative II and III point probes are not durations, eigenfrequencies or instability proofs. A differentiable causal barotrope is a different request: the two slope tests use decreasing density and the transfer adds one third as much to the pressure derivative as to the density derivative. At contact one must instead test the necessary third-jet constraint from vanishing velocities; no sharp saturation construction follows. Without an explicit source call $G-T^Q$ a **residual**, not realized matter.
* Reassignment subtracts $4C_r/(3a^4)$ from the residual sum. A positive reassignment cannot rescue the original hypothesis; it breaks it at any zero, even on A. Original $2P(1)>4$ kills headroom at infinity. On I–III $P(1)=2$ gives a regular positive $J_r$ from integrating $(2-P)/[(1-x)P]$, and allowance $\min 3PwJ_r/2$ for $C_r/h^2$. The strict ceilings $.00015$ for I, $.00008,.00003,.000002,.0000002$ respectively for II and $7.5\,10^{-8}$ for III are sufficient, not maximizers. The limiting **quotient** is positive, not the null sum. At $P(1)=1.9$ the exponent is singular, so no field-extension transfer by analogy. The changed half power at $C_r<0,h^2\le |C_r|$, $\max(|L|,|E|)\le.001$ has $c_*\le.003,F\ge.9985,D_1<.025,D_2\le.002$ (when active) and a positive angular kinetic factor; $C_r=-3h^2/4$ at zero coefficients gives vacuum instead. This tests **a different law**. It does not construct a negative radiation state. In [21] the compact duration $L_W/4$ is below the injectivity radius, and a scale floor and the momentum argument work on the quotient. Its positive direct term worsens the central residual; the alternating series and Jacobi product bound the image integral by $\int_0^\infty6v e^{-v}dv=6$. With $L_Wh_\infty>8$ the direct-to-anomaly ratio is below $45/128$, insufficient even halfway in squared rate to make the changed model NEC. The remaining vector has negative enthalpy. Here $c_*=6\beta h_\infty^2,\inf F=1-2\beta h_\infty^2,D_1=8h_\infty\sqrt\beta/(3\sqrt3),D_2=8\beta h_\infty^2$. No entropy claim tested.

**Units and prescription.** In $\hbar=c_{\rm light}=1$, absorb $8\pi G_N$, $G_N=\ell_P^2$. Matching the trace only,
$$
(\alpha,\beta)=\ell_P^2(n_s+3n_M+\chi_v n_v,\ n_s+11n_M/2+62n_v)/(360\pi) +(-96\pi\ell_P^2\kappa,0).
$$
Here $\chi_v=-18$ or $+12$ in the quoted point-splitting/zeta or dimensional choices. A Dirac field counts twice. The full Lorentzian **source** $+\kappa R^2$ varies with respect to the inverse metric to **minus** the first tensor, so $+2\kappa H^{(1)}$ enters physical stress; halve for a half coefficient. Moving the term to gravity changes its side. No nonempty such spectrum gives zero $\beta$; a negative unshifted $\alpha$ requires the former scheme and $\beta/|\alpha|\ge31/9$. Negative $\beta$ mirrors do not follow from these fields. For scalars alone, $h^2\ell_P^2=360\pi E/n_s$, $h^2\Delta\alpha=L-E$. Thus the exponential, vacuum minimizer and radiation examples have scalar peaks $216,2160,4320$ times $\pi/n_s$ and shifts in $h^2$ units $0,-5/8,-1/2$. The ratio $9/4$ also follows with one vector plus $82$ or $28$ real scalars respectively. For III the shifted-scalar choice gives $170.113734\pi/n_s$ in rate **squared** and shift $-.26823037$; the unshifted integer lists in §7 have scalar curvature below $2.75\,10^{-6}$ in Planck units but field curvature below $-3.228,-5.166$ respectively. Physical field and potential divide by $\sqrt{8\pi G_N},8\pi G_N$ respectively, so the mass squared just gains $h^2\ell_P^2$ from dimensionless $V_{\phi\phi}$. Counts do not supply a vector state, justify a loop expansion, or select a branch.

**Why the scalar application can work.** On a causally convex conformal slab the field factors are $a^{-1}$ on both legs; volume smearing gives weight three. Positivity, commutator and Hadamard propagation are not a stress formula. For the common local prescription in D §5.5, conservation plus the trace only determines a difference up to radiation. Keeping a smaller neighborhood and cutting $\log a$ smoothly to zero in an auxiliary flat past preserves both kernel and metric germs; the difference vanishes there, hence everywhere by the radiation evolution and then at the original point by locality. This step requires an actual agreement of kernels, not just both states being Hadamard. A nonnegative compactly supported smooth occupation away from zero adds the two signs without changing the commutator, giving physical flat density $\int dk_p\, k_p^3 n(k_p)/(2\pi^2)$, never the needed negative term. The time-split calculation below provides a separate check. The [16:00](../../logs/20261230T160002Z.md) and [17:00](../../logs/20261230T170002Z.md) same-history round comparison is consistent: shift $H^2$ in the spatial curvature slot by $a^{-2}$, $\dot H$ in the null slot by $-a^{-2}$, $U$ by $a^{-2}$; using $(a^{-2})^{\displaystyle\cdot}=-2Ha^{-2}$ the density polynomial $3H^4-3U\dot H+6H\dot U$ gains $6/a^4$. This difference alone fixes neither absolute subtraction nor a preferred round state.

## 4. Separate analytical challenge to J (A08a.34j–m)

With $b$ in the **short-time normalization at large $K$**, $e=(u')^2/2+(u^6-3u^2)/24$ satisfies $e'=-3b^2/(4K)$ and
$$
 b^2=y^2(1-y^2/3)+8ye,\quad b'=y(1-2y^2/3)+4e-3yb/K,
 \quad F=1-(2+4/K^2)y^2-2b/K .
$$
Loss is strict over any nontrivial time interval, so a later visit to the same height has strictly smaller absolute speed. This fact is essential to all-orbit comparisons, not just a first-peak plot.

* **j passes.** For $K\le3/2$ the comparison $y(1-y)$ has defect $2(3/K-2)y^3(1-y)$ in the first-rise equation (replace 6 by $6/K$ in §1). Use the same damped difference, including equality at $3/2$. The limit $-1-4/k$ is unattained. Above that threshold the focus forces a first turn $Y>1$. Write $T=-KF'/(2y)=b^2/(2y^2)+(2K+1/K)b+(1-y^2)/2$. Positive up to one on the rise, negative at the turn, it has only downward zeros: there $b'=-(2K+4/K)yb<0$, $T_y<0$, $T_b>0$. Later visits cannot improve the first-rise result. The unique minimizing height $y_*$ is in $(1,Y)$.
* **k passes.** On the rise $b^2=y^2(1-y^2/3)-(6y/K)\int_0^y b(v)dv$; the loss is at most $3y^3/K$. Thus $Y\to\sqrt3$, and by bounded convergence the integral to $Y$ tends to one. The simple root gives $K(\sqrt3-Y)\to3$. At the stationary point $b=O(K^{-1})$, so $y_*\to\sqrt3$, $Kb(y_*)\to1/2$. Throughout that shrinking interval $b'\to-\sqrt3$ uniformly by the envelope and ODE; integrating $(b^2)_y=2b'$ yields $K^2(Y-y_*)\to1/(8\sqrt3)$. Hence $K(\min F+5)\to12\sqrt3$, and $K^2(F(Y)-\min F)\to-1/2+1=1/2$. Evaluating only at the turn misses the latter order.
* **l–m pass.** $\|b\|_\infty\to\sqrt3/2$ by the first visit to $z$. Up to uniform $O(K^{-1})$, $b'$ lies between $y(1-y^2)/2$ and $y(1-2y^2/3)$, reaching limiting magnitude $\sqrt3$ at the turn. Differentiating gives $b''=(1-2y^2)b-3(2b^2+yb')/K$; the squared envelope $X(1-X/3)(1-2X)^2$, $X=y^2$, has interior stationary points $1/2,(5\pm\sqrt{19})/4$. The plus point wins and is approached in speed on the first visit. Divide its square root by $\sqrt3/2$: $D_1^{(\alpha)}\to2,D_2^{(\alpha)}\to3.04885297\ldots$. No numerical trajectory was used. **R14v7P3 (integration caution):** J's bare $D_j$ would mean a different test in D §5.3. Keep the superscript: multiply these shorter ratios by $K^j$ for the larger length; these are not uniform estimates over competing histories. No fixed spectrum and subtraction can tune the ratio by mere replication.

## 5. Later comparison evidence, not extensions of the receipts

**R14v6E1–2.** A and the WEC/DEC synthesis now appear with the local law and complete-chart caveat. The early zero spatial curvature was not zero anomaly. The special logistic predecessor [22] solves the **reduced** equation, not evidence of the entire family. R19 lines 392–410,456 and R23 lines 115–123,398–407,989 now carry the distinctions on the compared copies; retain their own generations. The regular loaded equation with $d>0$ does not converge by setting $d=0$ at the waist to a nonconstant initial-value solution.

**R14v6E3–4.** At fixed positive ratio orient a rise, let $M_+$ bound $dy/d\tau_A$ from above, and suppose the claimed lower bound fails. Then $M_+<k/12$ and the positive derivative of $a^3 d^2y/d\tau_A^2$ on small rises propagates acceleration from small positive starts (reverse at a crossing, or use first doublings from the affine end). With initial height $s_0$, speed $d$, the integrated lower bound for squared speed at height $v$ is
$$
 d^2+k[(v-s_0)^2-v^4/3+4vs_0^3/3-s_0^4]-6v\int_{s_0}^v G_{\rm rise}(t_0)dt_0 .
$$
The apparent pole in $d^2/s_0$ cancels against the initial density bound. Replacing the integrand by $M_+$ makes the bound uniformly positive from half height to $z$ for small starts. This yields $M_+^2+9M_+\ge3k/4$. For [the 08:00 note](../../logs/20261230T080002Z.md#L5-L63) near the leading optimum, the backward speed bound improves the integrand to $K v\sqrt{1-v^2/3}+O(1)+d+Ks_0$ (use $W\le k(v^2-v^4/3)+O(Kv)+d^2+ks_0^2$). Absorb the linear $d$ loss in $d^2$, then send starts to zero **first**. The primitive at $z$ is $1-2^{-3/2}$. On A the peak shifts by $O(1/K)$, no later visit is faster. Including $3z^2$ from the time eigenvalue gives common correction $9(1-\sqrt2)$ to $3\sqrt3 K/2$; not finite-ratio optimality.

**R14v6E5.** I get the same mechanism in [the 15:00 note](../../logs/20261230T150002Z.md#L7-L138). For the regular third-order equation $y'''=k(1-2y^2)y'-6(y')^2-3yy''$ here only in $\tau_A$, initial $(0,d,0)$, the load is positive vacuum, so the triple for a complete bounce is 0000/1110/0000. On a rise
$$ W_d=d^2+k(v^2-v^4/3)-6v\int_0^v G_d,\qquad
 (W_d-W_0)/d^2=1-6v\int_0^v\frac{\exp[-\int_t^v6q_0/(G_d+G_0)\,dq_0]}{(G_d+G_0)(t)}\,dt .$$
Apply an integrating factor to $(W_d-W_0-d^2)/v$. The logarithmic divergence at small $d$ makes the difference negative away from the start, and a zero has derivative $-d^2/v$, including a shared turning endpoint by continuity of $G_d-G_0$. The small-load trap requires crossing the initial interval before using energy loss; it is not a stability conclusion. For arbitrary competitors the analogous damped comparison loses at most $2ks_0v$. On $[1,1.4]$ at large $K$ strict convexity in $d^2$ follows by differentiating twice: for $J_2=\partial_{d^2}^2 W_d$, $(J_2/v)'+(3v/G_d)(J_2/v)=3(\partial_{d^2}W_d)^2/(2G_d^3)$ in height. Use the maximizing height **at the midpoint load**, not uniqueness of the maximizing height on every trajectory.

For the delicate prefactor put $L_0=\log(K/d)$ and $T_0(v)=\sqrt3\arcsin(v/\sqrt3)$. In the logarithmic range $L_0\sim K/(3z)$, twice $K$ times the last integral above equals
$$ L_0+\log\frac{4v}{1+\sqrt{1-v^2/3}}+\tfrac12-3T_0(v)L_0/K+o(1). $$
Indeed the relative speed loss is $O(t/K)$ since the squared loss is $O(t^2(d+Kt))$; replacing the two speeds by their undamped versions costs $O(1/K)$ in the scaled integral. Rationalizing the linearized denominator at zero yields the $1/2$; restoring the square-root factor costs an integrable $O(t)$ there. The scaled damping primitive converges uniformly by integral domination, and the exponential remainder costs $O(L_0/K^2)$. The peak shift $-3/(2K)+O(K^{-2})$ matters in the logarithmic term. With $l=L_0-K/(3z)$, $c_0=1/3-\log[4z/(1+1/\sqrt2)]+\pi/(2\sqrt2)$, I get gain (A minus load cost) multiplied by $e^{2K/(3z)}$ equal to $(9\sqrt2/2)e^{-2l}(l-c_0+1/2+o(1))$, maximized asymptotically at $c_0$ (compare its positive trial to either divergent shift). This supports the mechanism, not a claim of uniqueness among all metrics. D prudently does not need this refinement. **R14v6E6–7:** D’s live R19 v7 pointers now target lines 392–400 and 406–410; the normalized operator and same-history subtraction are addressed in [20] below and §3 respectively; keep separate from J and the old formal roots.

## 6. Primary-text audit

Numbers [1]–[22] follow D. Locations are the indicated PDFs (printed pages for scans). I used equations and surrounding hypotheses, not abstracts. Qualifications apply to those versions only.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), pp. 9–11 (3.2),(3.4)–(3.9): state piece separate, negative Euler sign, Majorana counting in §3 above.
2. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), pp. 7–9,11 (2.6)–(2.11),(2.16)–(2.19),(2.27)–(2.28): Dirac weights, vector dependence on scheme, regular pole selects their integration constant $\alpha_{\rm HHR}/2$, no freely adjustable radiation on that closed branch.
3. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), pp. 14–15 §5 (25)–(27): horizon entropy expansion, positive factor, not the cubic correction.
4. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), pp. 2–4,16,20 (1.1), Def. 1.3, Thm. 1.6(i) and next paragraph, Lemma 4.2(2) (4.7), proof before (5.4): $\psi=-\log f$, dimension four, synthetic dimension five, $\beta=0$ gives $\mathrm{Ric}^5_\psi(l,l)=R_{ll}-f_{,\ell\ell}/f=N/(a^2f)$ on a null line with tangent $l$. All null geodesics complete here. The theorem statement at five and use of weighted completeness in the proof must be distinguished; $f>0$ need not make $\int f\,d\ell$ diverge both ways. Instead $Z=2H/a+(\log f)_{,\ell}$ has $Z_{,\ell}\le-Z^2/3$ by the weighted square inequality; direct affine argument suffices.
5. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), p. 5 Thm. 1 (3.4)–(3.5): two-ended completeness on flat/open slices, joint lower limit, not existence of an independently truncated integral or residual sign.
6. [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4), p. 11 §VI Thm. 1: Bianchi I complete generator with convergence and transverse kernel restrictions; in isotropy convergence already forces $\dot H\le0$, not D's premise.
7. [Santos et al.](https://arxiv.org/pdf/0708.0411v2), pp. 2–3 (6)–(8),(15a): opposite FRW scalar sign, separate matter and Hessian tests. At $\beta=0$ D's Jordan action polynomial is $R-\alpha R^2/6$; neither test implies a new unrestricted split theorem here.
8. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 end §V–VI, perturbative constraints with quantum matter caveat. [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954,1957–58 (3)–(9),(30)–(39): match homogeneous (9) alone without particles by $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. Static unit cylinder gives $tt=(-18,-6,+3)$, hence $-2\beta_S$ not $-6\beta_S$ after division by three. Single contraction leaves trace $R_{ab}R^{ab}-2\Box R$; Weyl decomposition gives difference from one third of the first tensor $-H^{(3)}+gR^2/12$ with divergence $d(R^2/12)$. Doubling removes the extra trace, not the cylinder discrepancy. (30),(38) require cosh, not (31)'s cosine, with $\Lambda(1-\gamma_S\Lambda/3)$ to first order. Squaring proper-time acceleration with measure in (39) yields fourth, not third lapse power in the mixed term; discrepancy proportional to $(n_{\rm lap}-1)\dot n_{\rm lap}$ is invisible to first variation at unit lapse.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), p. 7 (2.3)–(2.6), pp. 13–16 (3.6)–(3.14): same contraction issue, opposite third component, radiation and cosmological term. Division at (3.8) presumes nonzero $\dot a$; the minus in (3.12) would persist upon (3.13), unlike (3.14). No reliance on this sign or inference about authorial intent.
10. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf#page=3), printed pp. 438–441 (1)–(2), mass scales after (2), (6)–(7) and following zero, rendered pages: opposite signature gives $R_*=-R,(R_*)^0{}_0=-A$; $R-2A=6H^2$ gives local multiplier $F$ for $\alpha=-M_S^{-2},\beta=H_S^{-2}$. Photon weights $62,-18$. Nonlocal tensor response survives; positivity is not a stability theorem.
11. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2), pp. 2–3 Condition 1 and before Lemma 1: complete achronal **total**, self-consistency and sub-Planckian curvature, not merely a prescribed effective source. The $0.1$ test is D's diagnostic, not a quoted premise of [11].
12. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), pp. 9,14–16 (2.13a,b),(4.1)–(4.6b) and following paragraph: negative inverse variation, compensated opposite third tensor, dimensional $+12$, closed conformal vacuum plus radiation. Their rejection of a divergent branch is not D's hypothesis.
13. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 **lower notice, read as an image**, SHA-256 `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`. I read **“exists if $(\beta/\alpha)>3$”**. I reject the earlier zero reading. (3.3) starts at the beginning of the universe; only the time-symmetric bounce among ACS gives finite probability. Not ANEC, no dictionary from the notice alone.
14. [Herzog–Huang accepted manuscript](https://link.aps.org/accepted/10.1103/PhysRevD.87.081901), pp. 3–8 (1)–(2),(5)–(11),(21)–(23): flat-normalized Weyl-flat vacuum without the total derivative; bracket $2H^{(3)}$, scalar stress $-H^{(3)}/(2880\pi^2)$, not the entire [20] prescription.
15. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2), pp. 3,6–8,12 Defs. 1.1–1.2, Lemmas 2.1,2.3–2.4, Props. 3.1–3.2: conformal embedding, propagator and microlocal condition as in §3, not stress normalization.
16. [Moretti v2](https://arxiv.org/pdf/gr-qc/0109048v2), `fb2b3117f435`, pp. 5–8 (6),(7),(18)–(21), App. A pp. 24–25 (55),(57),(59),(62). With the real part, full squared spacelike distance $s_g$ and unit leading coefficient, rendered (57) gives $-1/(2\pi^2s_g)$. The ordinary equal-time angular integral gives $+1/(4\pi^2s_g)$, so the difference has a pole. Neither improvement $1/3$ nor finite terms fix literal compatibility.
17. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1), pp. 14–15 (64)–(65),(69a), pp. 18–19,22 (88)–(90), Prop. 3.1 (92)–(93),(118)–(119): sufficiently regular homogeneous isotropic massless conformal field on **closed** FLRW; $I=-H^{(1)}$, $\alpha=8\pi G_N\gamma,\beta=G_N/(360\pi),C_r=8\pi G_N C_\omega$. A reference-mode choice is not free negative radiation.
18. [Medved](https://arxiv.org/pdf/hep-th/0203191), pp. 10–12 Case B (11)–(12),(19)–(24), $n=3$, exponent four, radius $2/h$: compact half power, absorbed radiation $-3h^2/4$, not a state on the cover.
19. [Hack–Moretti v1](https://arxiv.org/pdf/1202.5107v1#page=7), p. 7 Def. 2 (5) and following normalization: $1/(8\pi^2\sigma)$ for $2\sigma=s_g$, as at the pole of [17], not agreement on finite terms.
20. [Décanini–Folacci v2](https://arxiv.org/pdf/gr-qc/0512118v2), `676f41aac1dc`, pp. 3–6 (3),(6)–(9),(21)–(22),(28),(37b), pp. 8–12 (56a),(60)–(64),(68),(70)–(71),(75),(83),(101),(107a),(109)–(111), pp. 17–18 (136)–(139),(144). I checked the rendered upper metric indices in (6),(136a): (9) requires **minus** twice inverse variation of (3); (7) is lower metric with (8d). The volume term alone in the inverse variation of the curvature square gives $-gR^2/2$, opposite to (136b). Use expanded (61) on the smooth remainder of $-iG^F$ and **plus** $2g v_1$ in (70); minus $g v_1$ in (71) comes after eliminating a traced Taylor coefficient. Trace $v_1/(4\pi^2)=(\Box R-E_4/2)/(2880\pi^2)$; finite shift $(-6C_1-2C_2-2C_3)\Box R$, $C_1=2\kappa$ for the full square alone. Matches D conditionally; not a correction to another edition.
21. [Wen](https://zenodo.org/records/25726430/files/Preprint.pdf) `6101c055a3b7`, pp. 2–3 (5),(8)–(11), App. A (A1),(A3); [supplement](https://zenodo.org/records/25726430/files/Supplement.pdf) `37ad1888b6c7`, pp. 2–4 (S1),(S5)–(S6),(S10)–(S14). $h=2h_\infty$, Euler weight $\alpha_W=n_W/[360(4\pi)^2]$, $\alpha=0,\beta=2\alpha_W/M_W^2$; D's compact comparison passes as in §3.
22. [Mukherjee–Paul–Maharaj–Beesham v1](https://arxiv.org/pdf/gr-qc/0505103v1#page=4), pp. 3–4 (2)–(9) and following choice: $\beta=K_3,\alpha=-6K_1,K_1=-2K_3/27$ from **(7)**; (4) doubles the first Ricci product, (5) is not D's field dictionary. From (8) the derivative numerators require $B_L z_L,B_L z_L(B_L-z_L)$ before normalizing $B_L=1$ in (9). **R14v7P4 (minor source qualification):** the printed (6) also cannot be used verbatim to derive (7): I see $2\dot a/(2a^2)$ multiplying $d\ddot a/dt$ and a final $-3\dot a^2/a^2$ where the converted bracket requires $2\dot a/a^2$ and $-3\dot a^4/a^4$. D already relies on (7) only; retain that restriction.
23. [Gottschalk–Rothe–Siemssen v2](https://arxiv.org/pdf/2112.15050v2), `e0620ece5640`, pp. 3–6 (1)–(3),(8)–(10), pp. 8–10 (19)–(23), Theorem 1 and proof. See R14v7P1; the statement about vacuum moments is not a positivity criterion for the multiplier.
24. [Koksma–Prokopec v2](https://arxiv.org/pdf/0803.4000v2), pp. 6–7 (22),(27): homogeneous anomaly density maps to $\beta=-16\pi G_N b'$, $\alpha=8\pi G_N(b''-2b'/3)$, not a new kinematic classification.
25. [Cesar e Silva–Oliveira–Shapiro v2](https://arxiv.org/pdf/2502.02281v2), p. 10 (19)–(21): flat massless no-radiation terms correspond to $\beta=-16\pi G_N b$, $\alpha=8\pi G_N c$; another reason not to claim novelty for the ODE.
26. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5), p. 13 (2.9a)–(2.13): half action coefficient $\alpha_0/2$ gives $\alpha_0H^{(1)}$ in the source, consistent with §3.

**Unchecked:** I did not obtain the original [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) or [II](https://doi.org/10.1103/PhysRevD.29.615), or [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339) full text from the publisher (access denied); the 1980 Starobinsky landing page did not establish its equations. Do not claim priority, definitive published corrections, or that a notice supplies the missing originals.

## 7. Independent runnable calculation

**Command:** save the block alone as `audit.py` and run `python3 -I audit.py` (standard library, assertions enabled). I executed the block in isolated Python evaluation. No imports from the project, integration of evidence code or Lean checks. Fractions throughout the identities and Bernstein comparisons; displayed ratios and Planck conversions are floating diagnostics.

For the separate absolute density check assume the expanded [20] operator and normalized conformal vacuum on a smooth flat chart; fix $a(0)=1$. In proper separation $q$, a parallel transverse Jacobi field solves $\mathcal J''=(\ddot a/a)\mathcal J$ with unit initial slope, hence $\mathcal J=a(q)\int_0^q a^{-2}$. The determinant factor is $(\mathcal J/q)^{-3/2}$. Away from coincidence the normalized two-point function along the geodesic is $-2/[a(q)(\int_0^q a^{-1})^2]$ in $8\pi^2$ units. No logarithmic Taylor coefficient can survive along this split through order two: the pole difference is smooth by direct expansion and the normalized remainder is smooth. Thus twice the second and four times the fourth ordinary coefficients of `pole-modes` give $w_0,w_{00}$ in [20] (75). Equation (71) gives $8\pi^2\rho_Q^{\rm phys}=-w_{00}-(\ddot U-H\dot U)/24-(H^2+\dot H)w_0/2+v_1$. The two weight-two monomials are $H^2,\dot H$; the five weight-four monomials are $H^4,H^2\dot H,\dot H^2,H\ddot H,\dddot H$. The five input rows span their evaluations, not a sample of extrema. Code variables `J,K,T` are time derivatives in this block only. The remaining blocks test R14v7P2 and III with zero reassignment. Bernstein subdivision uses adjacent sums and clears each row's powers of two; coefficients bound the full continuum, while the field curvature is **one rational point**.

```python
from fractions import Fraction as Q
from math import comb, factorial, lcm, sqrt, pi
# Ordinary power lists; rational coefficients, no numerical fitting.
def add(*ps):
    out = [Q(0)]*max(map(len,ps))
    for p in ps:
        for i,c in enumerate(p): out[i] += c
    while len(out)>1 and not out[-1]: out.pop()
    return out
def mul(*ps):
    r=[Q(1)]
    for p in ps:
        if not isinstance(p,list): p=[p]
        b=[Q(0)]*(len(r)+len(p)-1)
        for i,c in enumerate(p):
            if c:
                for j,d in enumerate(r): b[i+j]+=c*d
        r=b
    return r
def dx(p): return [i*p[i] for i in range(1,len(p))]
def at(p,x):
    a=Q(0)
    for c in reversed(p): a=a*x+c
    return a
# Binomial expansion through fourth order, constant term 1.
def power(p,b):
    r=t=[Q(1)]
    for i in range(1,5):
        t=mul(t,add(p,[-1]),(Q(b)-i+1)/i)[:5]
        r=add(r,t)
    return r+[Q(0)]*(5-len(r))
def avg(p): return [Q(c,i+1) for i,c in enumerate(p)]
# a(0)=1. Five independent weighted-degree-four jets of H.
for H,J,K,T in [(1,0,0,0),(0,1,0,0),(0,0,0,1),(1,0,1,0),(1,1,0,0)]:
    a=[Q(1)]; Hs=[H,J,Q(K,2),Q(T,6)]
    for i in range(4): a.append(mul(a,Hs)[i]/(i+1))
    jac=mul(a,avg(power(a,-2)))[:5]
    pole=power(jac,Q(-3,2))
    modes=mul(power(a,-1),power(avg(power(a,-1)),-2))[:5]
    w0=2*(pole[2]-modes[2]); w00=4*(pole[4]-modes[4])
    U=J+2*H*H; U1=K+4*H*J; U2=T+4*(J*J+H*K)
    assert w0==-Q(U,6)
    v1=Q(-6*(U2+3*H*U1)-12*H*H*(H*H+J),720)
    rho8=-w00-Q(U2-H*U1,24)-(H*H+J)*w0/2+v1
    assert 360*rho8==3*H**4-3*U*J+6*H*U1
print('time split: 5 independent weight-four jets agree')
# One scalar, zero extra subtraction, beta=alpha, y=sqrt(beta) H.
X=[0,1]; v=mul(X,[1,-1],[1,Q(-1,2)])
res=add(mul(2,X,v,dx(v)),mul(6,X,X,v),mul(-1,v,v),[0,0,-1,0,1])
assert res==mul(Q(1,4),X,X,X,X,[1,-1],[7,-5])
z=Q(1,6); b=z*z-z**4/3-6*z*z*at(avg(v),z)
t=b/(2*z)+z*(1-z*z)/2-3*z*at(v,z)
m=1/(3*sqrt(3)); print('probe:',b,t,'ratios %.7f %.7f'%(t/m,(t/m)**2/(2*(1-sqrt(b)/m))))
# Bernstein bounds via exact integer de Casteljau; depth is binary.
def bounds(p,depth):
    n=len(p)-1
    a=[sum(Q(comb(j,i),comb(n,i))*p[i] for i in range(j+1)) for j in range(n+1)]
    scale=lcm(*(c.denominator for c in a)); a=[int(c*scale) for c in a]
    def rec(c,k):
        if k==0: return min(c),max(c)
        left=[];right=[]
        for j in range(n,-1,-1):
            left.append(c[0]<<j);right.append(c[-1]<<j)
            c=[x+y for x,y in zip(c,c[1:])]
        lo,hi=rec(left,k-1);ll,hh=rec(right[::-1],k-1)
        return min(lo,ll),max(hi,hh)
    return tuple(Q(b,scale<<(depth*n)) for b in rec(a,depth))
P=[Q(j,10**6) for j in (1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102)]
L,E=Q('.20430778'),Q('.47253815'); g=mul(P,[1,-1]); d=dx(g)
r=mul(3,add(X,mul(-E,X,X),mul(L,g,add(g,mul(-6,X),mul(-4,X,d)))))
w=mul(Q(-1,3),dx(r)); V=add(r,mul(-1,g,w))
assert sum(P)==2 and bounds(P,6)[0]>Q('1.749')
lo,hi=bounds(d,6); assert -Q('2.321')<lo<hi<-Q('1.600')
assert bounds(V,6)[0]>Q('1.582')
assert bounds(w,10)[0]>Q('3.86e-8') and bounds(mul(2,P,w),10)[0]>Q('1.76e-7')
scalar=mul(6*L,add(g,mul(2,X)))
assert 3*E*g[0]<Q('2.47974946')<at(scalar,Q('.8775'))<bounds(scalar,10)[1]<Q('2.47974949')
first=mul(4*L/g[0]**2,X,g,g,d,d)
second=mul(2*L/g[0],g,add(mul(g,d),mul(2,X,add(mul(d,d),mul(g,dx(d))))))
assert Q('.3195775')<at(first,Q(1,4))<bounds(first,6)[1]<Q('.352722')
lo,hi=bounds(second,6); assert lo==second[0] and hi<Q('.380774')
x=Q(877907208,2**30); G,D,W,Z=[at(p,x) for p in (g,d,w,dx(w))]
curv=2*x*G/W*(at(dx(dx(V)),x)+at(dx(V),x)*(1/x+D/G-Z/W)/2)
print('III: F_inf %.8f D2_alpha %.10f D2_beta %.10f floor %d'%(1-4*L-2*E,-lo,-lo*E/L,curv//1))
for weight,ns in [(-18,2117276906),(12,699662456)]:
    nv=26823037; assert E*(ns+weight*nv)==L*(ns+62*nv)
    h2=360*pi*E/(ns+62*nv)
    print('Planck: %.10g %.9g %.8f'%(h2,2.47974949*h2/float(L),h2*float(curv)))
```

Observed output:

```text
time split: 5 independent weight-four jets agree
probe: 493/31104 673/10368 ratios 0.3372888 0.1644840
III: F_inf -0.76230742 D2_alpha 1.1442913639 D2_beta 2.6466017308 floor -22840383
Planck: 1.413716694e-07 1.7158736e-06 -3.22898300
Planck: 2.261946711e-07 2.74539775e-06 -5.16637279
```

## 8. Static formal boundary and revision order

I compared anonymous public raw bytes at [ac594619384a5e967345031d24b2ecf6b5ba4809](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) against the original tree. All **40** matched: for each project `Challenge.lean`, `src/Main.lean`, `src/Statements.lean`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `comparator.json` and `receipts.json`. I checked the seven file hashes against the maps, accepted statement/proof pairs, entrypoints and root types up to the proof delimiter ignoring line comments and whitespace. The Challenge hole is not a proof. SHA-256 prefixes, in D §7 order:

| Project | Challenge → Main; receipts file | Plain / paranoid | Scope |
|---|---|---|---|
| anec-effective-coupling | `1407629e2791` → `c8a4109196d2`; `9d1376f55344` | 57 / 58,60 | Challenge 277–285, Main 1538, 2–4; sign guard for MC and rigidity, not multiplier equivalence |
| anec-small-curvature | `3d5bbc73cff9` → `f66adb512774`; `f1e06cf6d01d` | 79 / 91 | Challenge 291–305, Main 1422, 1–3; equivalence not restricted to the $9/11$ ceiling |
| anec-frw-rigidity-kernels | `7073ea57295c` → `163415add80a`; `142dff53681d` | 150 / 152 | Challenge 38, Main 578; conditional signs I, identity and monotonicity with global signs II, not the two end proofs |
| anec-wgh-mirror | `080fc447c952` → `b0a682bc5780`; `c021c805e6ab` | 374 / 376 | Main 4435; negated MC with small amplitude and Cauchy time in the strict mirror wedge, not DEC, slow variation or all-null completeness |
| anec-small-u-line | `465d6d68836d` → `01d7a81261c9`; `fdc6c35963b3` | 345 / 346 | Challenge/Main 10; scalar line implication only |

Recorded accepted, exit zero, run-file config and matching build sidecars. Nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`; not a dependency audit. Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` resolved despite tag `inputRev` versus commit in Lake. Other common resolved prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.

The shared chart definitions through 223, in particular [19–64,103–134,158–221](../proofs/anec-effective-coupling/Challenge.lean#L19-L221), use the curvature signs, nontrivial affine tangent, absolutely continuous chronological competitors, a conformal pullback (not necessarily onto), all sixteen equations and existential conserved NEC residual. MC adds achronality and integrability for nonnegativity; staticity does not, and zero follows from vanishing curvature. At [230](../proofs/anec-small-curvature/Challenge.lean#L230) test actual eigenvalues, not the auxiliary cubic factor. The weights at coupling Main 871 and small Main 894 are cosmic $11a/36,a/20$. Effective clause 5 at 286 is MC when $\alpha=0$, **not** all-metric Minkowski rigidity (exponential at both zero); clause 8 at 293 requires the extra signs. No proof receipt for D's improved thresholds, full coefficient partition, scalar states, optimizations or J.

I checked the public commit metadata and manuscript bytes for the [order in D §7](flat-frw-rigidity.md#L942). UTC Dec 2026, commit then paper SHA prefix: 12th 05:42 `09bb91e` v1 `8ad66b1d` → 08:25 `73387c7` reviews 2–3 → 09:11 `8c403a4` both chart pairs backfilled together → 19:14 `fdf8f32` v2 `d1d02bde` (no matching pair established); 13th 07:27 `e867c76` v3 `6115e189` before 19:54 `ac59461`; 28th 17:31 `d7aaa10` v4 `3b5a04e2`; 29th 08:38 `a081c48` v5 `4b1eb3f2`; interrupted v6 reported only; 30th 04:43 [f7a2b1b](https://github.com/benbromhead/alcubierre_metric/tree/f7a2b1ba27d3e9d1136106d3d0ab544a8175c853/research/papers) v6.1 `c80606bb` with 10–11. Do not infer private ordering from a common backfill. Reported failed attempts 67–69 before 70 and 101,104,109,112,116,119 before 122, raw runs and historical checker builds are **internal-only, not publicly replayable** here. Exact exported inputs are publicly accessible; I did not run Lean or a fresh comparator. D and J are assigned snapshots, not authenticated public releases.

## 9. Request dispositions and hold

| Requests | Disposition on these bytes |
|---|---|
| R14a, a.1, b; R14v3M2; S08a, .1, .4, .7 | Addressed §§1–2: two-sided chart premise, guards overlap as tests, not strict inclusion of solution sets. |
| R14c, R14M1, R14P2 | Addressed with [3–4] qualification; no unconditional use of weighted splitting. |
| R14M2, M2.1–.3, R14P1, R14v3M1; S08b, .2 | Thresholds, reciprocal endpoints, capped envelope and local obstruction distinguished; sharp global cost open. |
| R14v3P1–3, R14v4M2–3, P1–3, P5 | Original peak, modified scales, split tolerance, finite terms, zero-beta weak sign, local-state hypothesis and velocity reversal pass. |
| R14v4M1, E1, P4, P4a–c; R14v5E3; S08e, .8; S10d, .7, S10e, .8 | Addressed locally: abstract, symbol table and numbered sources; keep generation labels. Early closed $4617/2339$ versus later open lower endpoint, [Track A v4](https://github.com/benbromhead/alcubierre_metric/blob/59691974d2637d05f1df7f778c56107c9203f075/research/papers/frw-anec-classification.md#L389) heading versus tighter lines 405–422, and $2349/1183$ are not D's current bracket. |
| R14v5M1, P3; S08c, .5 | End arguments and boundary addressed analytically; not extra kernel clauses. |
| R14v5M2, M2a–b, P2 | Historical overstatement at Track A 733 versus corrected 785; mirror tests and explicit zero-beta qualifier addressed. |
| R14v5P1, E1–2, E4–7 | Interior scales, WEC comparison, sufficient III margins, compact split, locality, fixed-source distinction addressed. Equal-rate powers at $(\alpha,\beta)H_\infty^2=(.4,.9)$ differ by radiation $.9H_\infty^2/a^4$ despite shared constant $.3H_\infty^2$, cost 4.8 and infimum −2.4. Sharp contact cells and general fractional endpoint exclusions remain outside D, not newly certified here. |
| R14v6M1, M2, M3; P1, P2, P2a, P3, P4 | WEC and DEC partition, strict signs including 1001, compact changed model, logistic priority, original half-law conditions, past exponent, III scale and downstream comparison addressed. Preserve closed-strip restrictions. |
| R14v6E1–7 | §§3–6 above: distinguish analytical strengthening from transferred results. R14v7P1 and P4 concern literature scope; P2 supplies a stronger application test; P3 is conditional on importing J. |
| R2, R3, R5; S10.1, S10b, .6 | Counts and dimensions, simultaneous derivative and amplitude regime, signs and residual distinction pass with the cautions above. |
| R4, R6; S08d, .3 | Cuts versus ambient extensions addressed; no classification of all alternative continuations. |
| R7, R9; S10a, .2, S10c, .3, .10 | Preserve one flat-led FRW synthesis and its restricted cosmological interpretation, not a separate propulsion, stationary or general ANEC claim. R10–13, R15–18, S01–05 and unrelated paper-level requests not closed by this review; R19/R23 compared only at interfaces. |
| S08.6, S10.9, S11a, .1 | Erratum glyph resolved, key sources checked. Originals and priority remain open; add [23]. |
| S11b, .1, .2, .2a–f, .3, .4 | [7–10,12,17]: equation-level map only, static, trace, divergence and off-gauge issues retained. In particular varying the lapse difference $-2Z_0(n-1)\dot n/n^4$, $Z_0=a\dot a\ddot a$, gives $2\dot Z_0(n-1)/n^4$; the highest clock variation squared has coefficient $-2a\dot a^2(n-1)/n^3$ from $\delta\ddot a=\dot a\,\epsilon''+\cdots,\delta\dot n=n\epsilon''+\cdots$. Unit lapse alone misses this. No definitive edition correction; no implicit branch rejection or signed state freedom. |
| R1, R14v6P5; S10.4, S12b | Static export comparison and reproducible metric reduction available; independent clean replay outstanding. |
| R8; S10.5, S12a, S12c | Physics assessment and runnable calculation only. Require the independent correctness assessment on this same digest; repeat on any revised bytes. |

**Hold:** add the direct prior comparison before asserting novelty of the scalar application. Retain the conditional state and regime qualifications, complete the missing primary checks for any historical claim retained, obtain independent pinned replay and a human QFT-on-curved-spacetime specialist's assessment of subtraction, branch selection, and physical applicability before submission. No result here is a Lean certificate.
