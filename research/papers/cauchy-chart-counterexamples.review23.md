# R20 · Independent correctness review 23

<!-- review: correctness 5d12ddb48bf4f8ac2c846b793dfbb4cb52ac230563336a6a79d9e8b20d9ace05 -->

## Abstract and verdict

**Agent mathematical pass on [v12](cauchy-chart-counterexamples.md); HOLD submission.** I obtained the marked SHA-256 on 149745 bytes, not the v11 in the original evidence tree. I find no counterexample to the three chart assertions, the recut statements or the new scalar bounds. The integral is of the **Einstein total**, not of the residual or automatically of a quantum state. All three fail both the $9/11$ coefficient-amplitude ceiling and the $10^{-2}$ relative Hessian test. The uncapped throat at $r=9$ needs more than 310720 scalars for the residual plus curvature test, more than 403200 for the specified six-tensor test. The stronger test still does not restore slow variation. Neither test is a supremum over observers.

* **R20v12M1 — corrected, evidence only.** The initial [A07i.3aa comparison](../../logs/20270102T020003Z.md#a-joint-bound-for-either-field-list) gave $27/56$ as the seventh high-degree ratio. At $(1,-1/7)$ the **model** density cubic is $-256$, the divisor is $216\cdot4(2/3)^3\cdot2=512$, and the maximum is **$1/2$**. I reported this discrepancy, then rechecked the corrected list against my independent enumeration (§§4, 7). $27/56$ would use 224 rather than 216. No change of bound, no defect in v12, no promotion of the note to the manuscript.
* **R20v12M2 — open release gate.** Bind v12 and both independent reports and calculations at one public revision. Check the paired physical review separately, reconcile the historical package warning, checker identities, actual dependencies and unavailable history, and obtain independent clean pinned replay and **human QFT-on-curved-spacetime specialist review before submission**, followed by human release approval. Preserve the unchecked companion and edition limits below. This is not peer review or a proof run.

## 1. Evidence and notation

I used the [six-draft requests](../../logs/002-six-draft-review.md) (`4003a69e8c5803a2`), [register](../../logs/003-review-requests.md) (`f7b883ed06451fad`), reports **5–22** starting with the [v3 correctness](cauchy-chart-counterexamples.review5.md) and [physics](cauchy-chart-counterexamples.review6.md) objections, [v11 closeout and subsequent E2](../../logs/20270101T110003Z.md#cauchy-chart-review) (`b84e70d324a97642`), and [later stress and H1 evidence](../../logs/20270101T120003Z.md#from-residual-bounds-to-a-joint-stress-bound) (`4f910bf8b8f6b05a`). These logs match the original evidence. For **R20v12E1/E2 only**, first section through line 59 of the new note, original evidence prefix `5527a02e2161246a`, corrected excerpt `dd385901c06c4afd` (SHA-256 prefixes). Other current work is not evidence here. I read the historical requests and used their claims as challenges, not their programs as calculations. Revision checks are in §6. References [1]–[13] retain manuscript numbering.

| Symbol | Meaning in this report |
|---|---|
| $G,D,Q$ | Einstein total, residual $G-Q$, net model term |
| $Q_q,Q_{{\rm fin},q},\mathcal M_q$ | assigned field polynomial, finite term on right, conditional sum $G-Q_{{\rm fin},q}$; (17) is the scalar choice |
| $A,r,\iota$ | $-\alpha>0$ on throat, $\beta/A$, $1/r$ |
| $W,q,B_{\rm joint}$ | Euler count, ratio $a_q/\beta$ in the **separate** generalization, maximum of its three neck candidates |
| $w,Z,S,b,E,p$ | throat log cosh, $3/2+w$, $e^{-2w}$, radius, residual density, normal pressure |
| $s,v,\xi,y,h,U$ | wave null pair, transverse coordinates, pulse, inverse conformal factor |
| $Z_D,b_D,J_D,a_D$ | shifted $U^2,\kappa^2,\tanh(\xi+h)h'',\alpha/\beta$ |
| $B_*,f,F$ | maximum coefficient magnitude, $1-\alpha R/3$, restricted Schouten factor |
| $\ell_P,G_{\rm N}$ | Planck length, Newton constant ($\ell_P^2=G_{\rm N}$) |

All signs below are ordered **NEC/WEC/DEC/SEC**, 1 for global validity, 0 for a counterdirection somewhere, ? for unavailable. Code variables in §7 are local. I distinguish the new field ratio from the cap moments and from any constant used to clear denominators.

## 2. Geometry and countertests

**Throat.** The cross connection of the warped metric gives $-3b''/b$ in the normal and $2(1-b'^2)/b^2-b''/b$ in each mixed slice position. With $b'=\tanh(\mu x)$ this yields $-3ZS/b^2,(2-Z)S/b^2$. The nontrivial divergence is $p'+3(b'/b)(p+E)$, not its cosmological density analogue. The causal contraction is $-Eg(V,V)+(E+p)(V^x)^2$. On dividing the metric by $b^2$, the complete normal crossings are straight in $(\tau,\zeta)$; $|d\zeta|\le d\tau$ is strict for timelike curves, and bounded $\tau$ on a tail bounds both radial and transverse variation. The warp grows at most linearly, so $\zeta$ covers both ends. Restoring the affine clock gives $-2\int Y\,dx/b<0$, absolutely by the exponential factor. Reversing normal velocity does not reverse the integral; the scaling is $|p_\zeta|$. Nonzero planar momentum bounds past product length by $e^\tau/|\mathbf P_\perp|$, hence $\zeta$ and the rescaling remain bounded: these rays do **not** prove completeness of the planar chart.

On the restored slices the image $e^\zeta n_H$ is the spacelike exterior. Every null image is straight up to parameter; timelike shortcuts are impossible there. Bounded $T$ yields endpoint limits by radial and spherical speed bounds. Reparametrizing the hyperboloid by $b^{-2}d\lambda_g$ gives a complete fiber geodesic and a bounded normal speed on each finite interval, even for a negative fiber norm. Thus timelike as well as null and spacelike completeness hold. [12] applies to this extension, not to the planar chart. A lift using the source's future cone into a connected time-orientation cover of a nonorientable target still misses the fibers of omitted points. Constant-normal nulls in the full fiber give zero for every slice-isotropic contraction. No full-sphere FRW result was needed.

**Caps and complete lines.** With $j_c=2(s+2)$ and $m_c^2=j_c^2+d^2$, the cap derivatives reduce to $C_s=-4d(m_c+j_c)/(m_c(2d+m_c+j_c)^2)$ and $C_d=2j_c(m_c+j_c)/(m_c(2d+m_c+j_c)^2)$. For $j_c<0$ rationalize $m_c+j_c$; for $j_c\ge0$ use $m_c+j_c\ge2j_c$. Together with $d_\xi^2\le4d$ and the sign of $C_d d_s$ this gives the claimed two inequalities including the flat joins. The clearances then change monotonically in opposite senses. The logarithmic time is strictly increasing even on vertical generators. A bounded endpoint time bounds $s$ and the log ratio separately; Cauchy–Schwarz gives the transverse endpoint, and one nonshrinking clearance plus the ratio bound rules out contact. This also proves causal convexity of the lens. The chart image is a proper open subset, not a proper map to all flat space.

$U$ has a positive floor, so both ends of a complete line must exhaust the flat line. The lens bounds $v$, making it constant and the transverse velocities zero; its tail limits force $v=0$. At each allowed offset $U_s$ is compactly supported and not identically zero. With $d\lambda=U^{-2}ds$ I get $2\int U U_{ss}ds=-2\int U_s^2ds$, with finite absolute integral before integration by parts. On full domains a varying $\xi$ encounters at least one finite-cost end ($U^{-2}=O(|\xi|^{-2})$ on the negative AdS end and exponentially small on both shifted ends). Constant-$\xi$ slopes in $y$ survive. The clock change at fixed incoming event divides the average once by $U_{\rm in}(1+m_y^2)/2$; $d\log\mathcal E/d\hat\lambda=UU_s/\mathcal E_{\rm in}$. An observer field is not a geodesic shooting experiment. Vertical generators in the full spaces give zero; in the lens they exit through regular caps. For timelike paths bounded $v$ and the cap asymptotes prohibit an infinite $s$ span both ways, and the finite-$s$ tail has finite proper time even under acceleration.

The flat half-line $(s,s/2,s,0)$ for $s\ge2$ in (10) is an explicit counterexample to a **one-sided** classification: the positive end is flat and $s>1$ is a causally convex NEC cut. For the opposite end $Y_0=\mathrm{const}-s$, $t=s,z=y=0$, the hyperboloid limit has finite $W'$ and $W\to0$ in the exact AdS patch. This gives local continuation, no achronality guarantee in arbitrary continuations. In (12) the divergent scalar covers **every** finite-affine null escape. Composing four signed short null steps from a local frame has invertible derivative at zero; connectedness and first exit then exclude a proper smooth isometric embedding into a connected same-dimensional $C^2$ target. The outgoing timelike integral behaves as $4e^{-2\xi}/(\mathcal E_g\kappa^2)$, so [12] cannot supply $C^0$ inextendibility here. Do not infer it from divergent curvature, a loop calculation or geodesic deviation.

**Recuts.** Compactness of the intrinsic diamond closes the set of admissible path interpolants, while openness follows by compactness of the parameter interval. This works **only after** an intrinsic path is known. Null rotation in $y$ preserves $s,\xi,U$. A short vertical step of length $\varepsilon_w$ and $2a_w$ of line force both transverse intervals of radius $\sqrt{a_w\varepsilon_w}$ at times $\pm a_w$. This is projection coverage, not escape along the retained line. In (10) $h''=2(3s^4-1)h/(1-s^2)^4$ inside and the longitudinal coefficient is strictly positive precisely on the right of $\log2$. Hence an open NEC cut misses the closed forbidden slab. A timelike connection between two retained lines leaves spare $v$ after paying the piecewise-linear $y$ cost. Sending the extended endpoints to $\pm a_w$ makes any fixed detour in $\xi$ through the central slab cost $O(a_w^{-1})$, impossible by the diamond argument. In a chronological neighborhood of a rotated line, a point with $v>0$ is timelike from a sufficiently early point on that line; the upper neighbor provides the required internal route. Reflect for $v<0$. This proves local plane containment, not one common offset or a global plane.

With $s_c=3^{-1/4}$ the future envelope follows from the cheapest forbidden point, costing $(\log2-\xi)_+^2/[2(s+s_c)]$ when $s>-s_c$; openness excludes equality. Deleting the two closed causal shadows at zero height attains both envelopes: bounded endpoint sequences bound source displacement, and the complement is causally convex. The connected central interval has sharp width $(\log2-\xi_0)^2/s_c$, a coordinate, not a distance. This does not optimize disconnected fibers. For the reflected cut in §4.1 one must reflect the **caps only**. The pulse lies on the flat side, $G=D=2h''ds^2/U$, $Q=0$. On the static tails subtracting the normal entries gives $p_Q=3L^2B_0'^4/2$, with normal-minus-slice $2L^2UB_0'^2B_0''\ge0$; the linear-side density is negative and the ratio to pressure diverges at the flat join. Thus **model NEC can survive even though the total and residual fail it**. Conversely any open NEC recut retaining a two-sided changing-$s$ line has negative density on that line and cannot upgrade (10) to WEC.

## 3. Reduction, conditions and regime

**Method.** §7 starts with the covariant metrics, not the polynomial arrays or a supplied program. I contracted the connection trace first, computed both curvature terms and the scalar Hessian, and took the covariant divergence **before** applying the energy tests. All 16 components on each metric agree, including the continuation with $h''B_0''\ne0$. In the waves the mixed Ricci square has a null term proportional to twice the scalar-block eigenvalue, not the square of the null coefficient. For (10) the metric coefficient of $D$ is $p_\xi-N_\xi$, with $N_\xi=2UB_0''(1-L^2B_0'^2)$. Its null square coefficient is $2h''[L^2B_0''+(1-L^2 B_0'^2)/U]$. Thus at the left join $g^{-1}D=3I/(2L^2)$, and at the right only the $v,s$ entry $-2Uh''$ remains. At either pulse edge all pulse derivatives vanish; in (12) the mixed diagonal becomes $(-\rho_D,-\rho_D,Z_DN_D-\rho_D,-\rho_D)$. These substitutions commute at double joins; smooth matching uses the flat exponential and the nonvanishing step denominator, not an analyticity assumption. For (12), $\Box R=-12b_DZ_D$ and the $ds^2$ coefficient vanishes by $1-(4\alpha+2\beta)b_D=0$. The reduced conservation equation $d\rho_D=Z_D dN_D-N_D dZ_D/2$ follows again by differentiation. I inspected §6.1's $12q$ scaling, reciprocal rules, divergence and join targets statically, **not** by running its code. The independent identities are local; no program establishes the global or physical conclusions.

| Domain and prescription | $G$ | $D$ | $Q$ | assigned | finite on right | conditional sum |
|---|---|---|---|---|---|---|
| (2), both domains, (17) | 0000 | 11[ $r\ge r_*$ ]0 | 0000 | 0000 | 0000 | 1000 |
| (10), lens or §3.2 sign enlargement | 0000 | 1000 | 0000 | ???? | ???? | ???? |
| (10), full | 0000 | 0000 | 0000 | ???? | ???? | ???? |
| (10), reflected cut | 0000 | 0000 | 1000 | ???? | ???? | ???? |
| (12), both domains, (17) | 0000 | 1100 | 0000 | 0000 | 0000 | 0000 |
| (2), $r=31/9$, vectors $-18$ | 0000 | 1100 | 0000 | 0000 | 1111 | 0000 |
| Same, compensated $+12$ | 0000 | 1100 | 0000 | 0000 | 0000 | 1000 |
| (12), $\beta/\alpha=31/6$, untuned $+12$ vectors | 0000 | 1100 | 0000 | 0000 | 1111 | 0000 |
| Restricted product of §5 | 0000 | 1101 | 0000 | ???? | ???? | ???? |

These are mathematical stress tests, not Maxwell or other unspecified state measurements. A negative null value suffices to rule out all four (including SEC by approach from timelike vectors). For slice symmetry with NEC, DEC needs $p\le E$, SEC needs $p\ge E$. In (10) the linear part is a positive metric multiple, violating WEC but not by itself SEC: the latter fails where $N_\xi>2p_\xi$ just before the flat join. On (12) the density vertex is at $3\alpha b_D/(\beta-3\alpha)$ if accessible. Completing the square gives exactly the constant $3b_D^2(\beta^2+\alpha\beta-15\alpha^2)$ after multiplication by $\beta-3\alpha$. The equality case works; slightly below threshold the negative vertex is accessible. $Z_D N_D-2\rho_D$ switches from negative at the center to positive at large $|\chi|$. The forced static segments retain these countertests.

**Sharp throat checks.** $\widehat p>0$ by (4). For $r=1$ the lower tangent to the cubic in the $B\ge0$ region leaves discriminant $-3762767559/100000000$. In the other region the eight coefficients after the stated shift are positive (constant $775729087186593/1600000000000000$, leading $31/16$). Increasing $r$ preserves the signs. The normalized DEC difference from §7 at $r=1$ is $(P_*+SQ_*)/32$, with incremental slope $4S(1+w)$. The pressure-only derivation agrees **after** differentiating the prefactor. At $r=2$, $w=0$ passes but $w=1/2$ fails. Differentiating the threshold function gives an exponential polynomial whose quotient by $w^2$ increases from negative infinity to positive infinity: the first two coefficients are negative, the quadratic disappears upon differentiation of the quotient and all cubic and higher coefficients are positive by the falling-factorial bound of §4.1. The manuscript's Taylor endpoints give approximately $-8.36\,10^{-8},2.60925\,10^{-6}$ in its sign convention. My independent bisection gives
$$8.450481831430<r_*<8.450481831431.$$
In §7, on $[.70,.75]$ the exponential is below 5, the positive-series tail after degree 32 is below twice the first missing term, and the absolute coefficient sums of $C_*,D_*$ divided by 128 with exponential weight bound $|d_*'|<1000$. Thus the enclosure concerns the maximum, not a sample; equality **passes** DEC. The cubic density tail beats the pressure for every fixed $r$, excluding SEC.

**Matter tests.** Conservation and the nowhere-zero rank-one gradient give the canonical scalar equation on the attained range. On the throat the gap is asymptotic to $g_1/\mu$; the logarithmic slopes $-1-1/(2w)$ and $1/w$ through order $w^{-1}$ give $\mathcal V_{,\psi\psi}/\mu^2=1-2/w+O(w^{-2})$. The $C^2$ join to exterior quadratics works; the third derivative cannot be finite. On (12), $\psi^2\sim4(\beta-3\alpha)Z_D$ leads to the physical quartic $-\pi G_{\rm N}\Phi^4/[2(\beta-3\alpha)]$, i.e. coefficients $-180\pi^2/n_0$ and $-720\pi^2/n_0$ at the two scalar choices. In (10) tangential nulls span the constant-$\xi$ tangent plane; the remaining regular one-dimensional Klein–Gordon equation with critical constant data at $\xi_*$ has only the constant continuation. This is a **single smooth canonical** obstruction, not a theorem about all sources.

**Joint regime.** On the throat $\mu^{-1}=\sqrt{A/8}$, $b(0)^2=9A/32$, costs $|\alpha R|=32/3$, $|\beta R^x{}_x|=16r$, $B_*|R''/R|=32r/3$ at the neck; $f_{\min}=-23/9$, $F_{\min}=1-64(r+1/2)/9$. Since $K=0$, the trace gives at least $8r/3$ in some diagonal entry of **any** tetrad. In (10), $L^2=-2\beta$, $f=1,F_{\min}=0$, spectral cost $3/2$, pulse height $1/e$, second derivative $-2/e$, width scale $1/U$ per coordinate unit. $R$ is constant on the linear side despite the unbounded $2Uh''$ observer term. With $\epsilon=\xi_*-\xi$ the join has $R\sim(6e/L)\epsilon^{-2}e^{-1/\epsilon}$ with smooth relative factor, so $B_*|\Box R|/(4|R|)$ diverges as $B_*\epsilon^{-4}/4$, **not at the endpoint**. In (12) the simple amplitude $3\beta b_D>9/11$ and the trace forces a relative diagonal cost $\ge\beta b_D/2>3/20$ away from $Z_D=2b_D$; there the trace is $-24b_D^2$ against zero. Both failures thus occur everywhere on (12); the other two have only a global obstruction. The two distinct algebraic minima are $1-2\alpha b_D,2\alpha b_D$; only the former is the minimum of $f$, and a rank-one Schouten representation fails for $J_D\ne0$. The transverse scale $1/\kappa$ at the center does not control the ends where $|\nabla R|/|R|\sim2\sqrt{Z_D}$. A different cut cannot fix the simultaneous test. No general small-and-slow no-go theorem follows.

## 4. New bounds, prescriptions and averages

**Units.** Taking the trace in (1) gives $\alpha\Box R-\beta E_4/2$. With $c_{\rm light}=\hbar=1$ restore stress by $1/(8\pi G_{\rm N})$. The Euler weight is $W=n_0+11n_D+62n_1$ and the box weight $qW=n_0+6n_D+b_1n_1$, $b_1=-18$ or 12. Thus $\beta/\ell_P^2=W/(360\pi)$ and $\alpha/\ell_P^2=qW/(360\pi)-48\pi\alpha_0$ with half-action convention; an increase by 30 per vector needs an **increase** $n_1/(576\pi^2)$ of $\alpha_0$ to compensate. These lists exclude (10). For scalar throat tuning $\alpha_0=n_0(1+1/r)/(17280\pi^2)$, neck squared radius and squared width in Planck units are $n_0/(1280\pi r), n_0/(2880\pi r)$. For (12), $\alpha_0=(1-a_D)n_0/(17280\pi^2)$ gives central $R\ell_P^2=1080\pi/n_0,720\pi/n_0$ at $a_D=0,1/4$, but unbounded ends at every finite count. Fixing $r$ and retuning to $r=j^2,n_0=j^3$ are different limits: the latter drives the throat curvatures to zero and both residual stresses up linearly.

**R20v11E1, P1, E2.** The density at $r=1$ divided by its positive scale is controlled by $75e^{2w}(1+2w/3)^4/16-P(w)$, whose first four coefficients I get as $49/4,19/16,159/8,973/18$; higher ones are positive and $SB\le49/4$. The incremental density decreases strictly because $4/(7+4w)-4-4/Z<0$. Pressure decreases by conservation. These are unique maxima **in $w$**, not pointwise strict monotonicity of density: at $1/2$ for $r=1$ its shaped derivative has positive factor $23/2+12/e$. Both curvature maxima occur at zero, $3840\pi r/n_0$ and $5760\pi r/n_0$. Pressure exceeds density there only below $167/128$ where its count requirement lies below the curvature one. This proves (16a), with switch $4.8744465\ldots$.

For (17), §7 extracts both entries of all three basis tensors by binomial substitution, not interpolation of samples. The scalar coefficient maxima and the one exceptional Taylor coefficient agree with §4.4. In the order $G,D,Q,Q_q,Q_{{\rm fin},q},\mathcal M_q$ the absolute maximum is 280 in the divided neck variables, reached only by the assigned density (also the opposite tangential pressures). The physical factor is $160r^2/(9n_0)$, so the joint threshold including curvature is $\max(5760\pi r,44800r^2/9)$ with switch $81\pi/70$. Equality fails the strict test since the extrema are attained. At $(9,360000)$ the residual density is $971/1125$ but the assigned density $-28/25$. At $n_0=4500r^2$, integer $r\ge9$, the latter stays $-448/405$ while both curvatures tend to zero. Normal boosts yield $E+(E+p)(V^x)^2$ without a ceiling even at a single point.

**R20v12E1/E2 — separate, not v12.** With the net law fixed and no traceless addition, the general field ratio lies in $[-9/31,1]$ by weighted averaging. The same normalization now gives factor $160r^2/(9W)$ and
$$B_{\rm joint}=\max(224-56\iota,96+120\iota,224+56q).$$
The code builds the subdivision independently by intersecting affine ties and box boundaries. On each face the signed inequalities are affine. At order $k\ge4$ the exponential ratio $2^{k-i}\ge2^{4-i}$ dominates each polynomial coefficient separately; at orders 0 through 3 both signs fit except minus the sum density at $(1,1)$, where the first three gaps combine to $150-10w/3+20344w^2/3>0$. This proves strictness off the neck also for the corrected seventh vertex. At $\iota=1,q=-9/31$ pressure actually wins. It can compete only for $\iota\ge433/465$, where $160(96r+120)/9<5760\pi$. Including the two curvature tests therefore gives exactly
$$W>\max\{5760\pi r,(8960/9)r^2[4+\max(q,-1/r)]\}.$$
At fixed total species count pure vectors weakly improve both sides: maximize $W$ and minimize the weighted average $q$ for each list, assuming free retuning. At $r=9$ the least counts are 5059 and 5455; 5200 vectors yield $392/403$ and $1008/961$ at fixed geometry. No claim of unique minimizing composition, positivity of the divisor, derivative control or transfer to a filled cap.

**Subtractions.** The throat basis gives $32N_{\rm th}$ linear coefficients $1586,-1824$. After multiplication by $e^{2w}$ the quadratic discriminant is $-43176$, the cubic and higher coefficients positive. The scalar sum is therefore strictly positive on crossings despite negative neck density and negative tail pressure-minus-density. For the assigned field, removing the integrable Hessian and replacing $(Z+1)/Z^5$ by $3/32$ at its sign switch bounds the crossing integral above by $-\beta\mu^4/8$. At $31/9$ the two vector sums change pointwise from $N_G$ to $(5N_{\rm th}-2N_G)/3$ ($-45/32$ to $185/96$ at the neck), not a mere table of averages. In the second prescription the field has a positive far-tail coefficient $16w^3/3$ but a negative integral by convexity, the sum density at the neck is $-167/48$, and $\min f_q=1-160/27$. The traceless $p_c/b^4$ load is unrelated: the load has 1101 for $p_c>0$, 0000 for $p_c<0$; the adjusted residual has 0000 in the first case and 110[ $2|p_c|/3\ge\sup b^4(E-p)$ ] in the second. No nonzero adjustment preserves global residual DEC.

In (17a) taking all transverse null slopes tests the two coefficients independently. For necessity of the remaining tests boost in the Lorentzian complement of the spacelike unit covector until the dust tends to zero and use closedness. The dust-free pressures are $A_\circ-\rho_\circ,-\rho_\circ,-\rho_\circ$. I obtain the common $J_D\ge0$ NEC region for total, vacuum and sum, not for $Q$ (also needs $z_h\le2a_D/(1-3a_D)$). The finite term has negative spacelike coefficient everywhere. The model DEC polynomial drops below zero at $z_h=1/5$ if still in the NEC region. The other four endpoints are ordered $\sqrt{3/2}<y_{\rm sum}<3/2<y_{\rm res}<2$; inserting the model cutoff in the residual polynomial gives $(25a_D^2+7a_D-2)/(1-3a_D)$. Thus the five-way DEC test reduces to the model one, and common SEC begins at $(\sqrt{249}-7)/50$. These intersections are not global energy conditions.

For the tangent use $P_n=h'^2$ rather than a freely chosen zero slope. The common positive point is $s_c$; negative is the center for $\xi>-1/e$, otherwise near the inner edge since $h'^2/h''\to0$. The model exception at $\alpha=0,\xi=-h(s_c)$ is genuine: $\chi$ and $h''$ are then opposite in sign. Elsewhere a simple crossing of $\chi=0$ differentiates the null part to $2h'h''$ when $\alpha=0$, and the endpoint offsets use the higher-order expansions of §4.4. For offsets above zero the inner edge gives a positive sign, and below $-1/e$ the center does. Integration by parts in $RG$ gives $(36Z_D-24b_D)U_s^2$; subtracting the residual from (18) leaves the vacuum polynomial $2z_h^2-2z_h-1$. At $\beta=4\alpha$ the stated negative-offset band satisfies $1/3<z_h<1.21$, separating the two signs. For the threshold the lower weight must be used **before** minimizing the squared deviation. The Gamma ratios give $m_1\ge\operatorname{Var}(h)>1/160$; the midpoint test gives $\vartheta_c<7/200$. Thus $12(1+\vartheta_c)m_1-2\vartheta_c>0$ proves strict convexity of the threshold difference. This gives one zero **offset** there, not a count above it. Dividing by positive $f_{\rm shift}$ subtracts $\int[(\log f_{\rm shift})']^2d\lambda$ from the total integral, not an affine normalization. Its minimum on the throat is $1-32(1+r)/9$; on the full shifted wave it has no lower bound.

## 5. Comparisons and request dispositions

**Primary equations.** I opened the referenced texts, not just abstracts. Pages are PDF pages of the linked versions.

1. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3#page=5), pp. 5, 7–11 (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): spacelike wall normal, mixed $(-\rho,-\rho,-\rho,P)$, $p_0/R^4$ independent contribution, horizon regularity, cutoff caveat for the anomaly-neglected comparison. Double the Majorana count for Dirac; (3.8) has $-18$, (3.9) zero box weight. No vanishing-radius condition here.
2. [Mehdizadeh–Ziaie–Lobo](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4 (1), (5), (10): static spherical lapse and areal shape function, not the de Sitter slices.
3. [Ayón-Beato–Hassaïne](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16)–(20): metric has $-Fdu^2-2du\,dv$ inside the conformal factor. This gives profile $-2C_0''Y_0$, not the same nonminimal field equation. Inverting the block gives $-2C_0''Y_0^3/L^2$ for the translated coordinate differential's squared norm.
4. [Urban–Olum](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 7–8 (28)–(35), (37)–(38), p. 10 §V: mixed transformation **before** omission of Hessian or projection. $\bar H=-H^{(3)},\bar I=H^{(1)},\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$ yield (17), not the finite gravitational term. Their localized prescribed background is not this backreaction argument.
5. [Carlson et al.](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 11–13 (2.1), (2.5)–(2.15): flat Robertson–Walker conformal vacuum, $+3H^4=-H^{(3)}_{tt}$ here; the negative inverse-metric variation and half-action place $+\alpha_0 H^{(1)}$ on the right. Not a state on the waves.
6. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 (1), Condition 1 and Lemma 1: printed strict sign, self-consistent ordinary plus induced stress well below Planck curvature; genericity is separate. The formal implication uses nonnegativity. Neither principal stress control nor a local law proves applicability.
7. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), pp. 9–11 after (2.9), (2.10)–(2.13): perturbative reduction and a surviving nonperturbative branch. Fixed-ratio removal of these coefficients sends characteristic curvatures to infinity. Not an order-reduced solution claim.
8. [Bachelot](https://arxiv.org/pdf/1601.03682v3#page=30), pp. 29–31 (VII.2)–(VII.7): opposite signature, $\bar T=\bar R\bar g/2-\overline{\rm Ric}$. Recomputing for radius $\sqrt{x^2+a_H^2}$ gives $R=0$, $G_{kk}=-4a_H^2/b_H^6$ and multiplier tending to one: that algebraic tail violates residual NEC regardless of fixed coefficients.
9. [Pinamonti](https://arxiv.org/pdf/0806.0803v2#page=6), pp. 3–4 Defs. 1.1–1.2 and CLoc, pp. 6–9 (1)–(3), Lemmas 2.1–2.4: $-\Box+R/6$, field weight one, inverse test transport $\Omega^3$ with physical volume. Exterior of the light cone, future null half-space restriction of that exterior, and the lens are causally convex: causal restriction preserves the support conditions. Use the future-oriented full-slice map first, **not** the reversed planar flat time. Local cutoff agreement of jets and two-point function is appropriate for a fixed local subtraction. Microlocal transport does not choose that subtraction or realize $D$.
10. [Chamblin–Gibbons](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2 (2.1)–(2.4), (3.1)–(3.2): in dimension four, $v_{\rm CG}=2V_w$, $\partial_{r_w}=U\partial_\chi$. Their homogeneous operator applied to $2\chi h''$ returns $-4Z_DJ_D$, not zero in general.
11. [Bernal–Sánchez](https://arxiv.org/pdf/gr-qc/0401112#page=2), p. 2 Theorem 1.1: global hyperbolicity supplies a smooth spacelike Cauchy splitting, not the topology of a particular level by itself.
12. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4#page=1), p. 1 Theorem 1, pp. 4, 8: timelike completeness, global hyperbolicity, time orientation, smooth isometric embedding into a same-dimensional spacetime with continuous metric. Proper image is not properness of the map.
13. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–8 (2.3)–(2.11) and following paragraph: Dirac counting, $-18$ for zeta/point splitting versus $+12$ for dimensional regularization, finite placement explicitly conventional, chosen as matter there. No Euclidean state or identical action normalization imported.

**Companions.** I compared the [§5 snapshot](https://github.com/benbromhead/alcubierre_metric/tree/1b88a664e3eb4698080826048881fd823fdd6fc6/research/papers) to the exported A02, A09b and R22 files (`8cae1c568db8`, `cd46a5b3f3ba`, `cfe0c3bb4ecc`). A02 §§7.1, 7.3–7.6 distinguishes $c=.01$ at $1,31/9$ from the fixed $.0008$ pulse at $31/6-10^{-4}$. Minimizing $(\log2+s^2/(1-s^2))^2/s$ on $(0,1)$ uses the unique solution of $4s^2=(1-s^2)^2\log2+s^2(1-s^2)$, consistent with the **rounded** 1.951676 width. Its tilted map has determinant magnitude $r_{\rm cut}$ and $-r_{\rm cut}\,dm_{\rm cut}$ is the causal null form. Inversion preserves future orientation on the spacelike region (spacelike reflection); the three monotone sums control the ends. A tilt $.12$ at 2.34 has central $v=-.2808$, not zero. The one-direction result is for the globally NEC exponential profile, not a constraint on general wave solutions. A02's absolute transported bounds require bounded initial boosts; the relative ratio tends to one. Its mirror DEC at $10^{-18}$ and local scalar-plus-dust obstruction are analytic, not the NEC root. I checked the stated hypotheses and signs against the specified passages, not every remainder estimate or quadrature.

A09b lines 105–181 and 1115–1121: the signs only on $Y_F>0$ in I do not imply II; $H=-\tau_F^3$ gives $N_0(0)=-12$, $\dot\Omega_{\rm fl}(0)=12$. For $a=e^{-\tau_F}$ the increasing `Qf` is not `Om`. The flat argument needs full slices, both affine ends, $\beta=0$, global $f>0$ and global residual NEC; $3(\Theta^2/2+v_f^2)-(\Theta+v_f)^2=(\Theta-2v_f)^2/2$ closes it without a separate weighted completeness assumption. I compared [A08a, theorem](flat-frw-rigidity.md#L107), [A07d, theorem](closed-frw-rigidity.md#L69), [A01, Thm 1](anomaly-classification.md#L155), [A03, Thm 1](positive-coupling.md#L179), [A04, Thm 1](open-vacuum-bounce.md#L93). Retain the $9/11$ **or** positive restricted-factor test with nonnegative Euler weight for the latter, the closed strict calibration with boundary conditions, unrestricted admissibility, two positive **factors** despite negative $\alpha$, and tuned $\Lambda=-3\beta/\alpha^2$, respectively. No new classification here.

R22 lines 94–128, 247–325, 485–487, 716–718, 738–768 and 811–846: the simple normal fixes the leaves, and their intrinsic curvature fixes the radius. The two stationary products $b^2R$ are $-2409/800$ versus $-3$, excluding the proposed local extension. Using both visits with **absolute** Jacobian and that paper's directed moment bounds, $.353(1.544070)-.543966=.00109071$ while $.353(.38496539)-.13600413=-.00011134733$. Distinct positive normalizations cannot change these signs. The fixed assignment $a_q/A=-.647$ is outside the nonnegative table; the cap can pass DEC at $8.5$ for one cap parameter and fail for another. I checked the deductions from the enclosures, **not** a fresh directed proof of every [cap subdivision](null-complete-bag.md#L811) or the entire intermediate DEC range. [R24 v8](https://github.com/benbromhead/alcubierre_metric/blob/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers/non-frw-anec-counterexamples.md#L497-L610) §§4.2–4.3, 7.1 and [v9 §7.1](https://github.com/benbromhead/alcubierre_metric/blob/30e801a931a2c962c4bb5ad8d4ccc3c8819a7b0a/research/papers/non-frw-anec-counterexamples.md#L1035-L1044) already overlap the clock, subtraction and allocation comparisons. Prefer coordination with that synthesis over claiming separate priority.

**Restricted product.** I checked [R23 v8 §3.3](https://github.com/benbromhead/alcubierre_metric/blob/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers/frw-anec-classification.md#L388-L414) and the [vertex argument](../../logs/20261229T120003Z.md#a-null-block-check-of-the-restricted-product). In their notation, on $y_P=0$ the first factor is $v_P/2+W_P\sqrt{v_P(v_P+2w_P)}$. Differentiating before restricting the transverse directions gives $U_{P,yy}=-(1+3W_P)/v_P$ on the axis. Substituting $P=E_P-I/4$ in the mixed Schouten expression yields $4[(\operatorname{tr}E_P)E_P-E_P^2-e_2 I]+3I/4$. The two longitudinal off-diagonals become $8e_Pj_P,8e_Pk_P<0$, identifying the timelike eigenvalue, not just its discriminant. At the midpoint the transverse Ricci entry is $-C_P(2+5W_P)<-11$. At an end the limiting transverse pressure exceeds the density. Positive trace and WEC give SEC, not DEC.

Uniformity matters. On the normalized link $32(l_L^P-d_L^P)=6(z_P^2-2)(z_P+3)$ and $l_L^P+e_L^P<0$. The density polynomial is positive by $z_P^2\le2$; away from the horizon all three margins are uniform up to zero. At zero the growing longitudinal unit vectors cost $O(1/z_P)$, offset by $U_P=O(z_P)$ for each derivative on the regular factor; $dU_P$ on those units stays bounded. For the pure boost fixing $v_P-2w_P$, its norm times radial scale is $O(|X_P|)$ by the time component. Near $\sqrt2$ the fixed-null-frame test cancels the mixed entry by adding $(S_P)_{vw}m_P$. The model $vv$ term is nonnegative on both sides by $U_{P,ww}=-3z_P/4$ and homogeneity. At the limiting link the linear correction is $-16e_L^P C_P^2\lambda_P(1+W_Ph_P^2/(2C_P))$, positive uniformly since $|h_P|<1$ and $\lambda_P$ is comparable to the image norm. Perturbing the link costs $O(|z_P-\sqrt2|\,|X_P|)$; the Schur loss is quadratic because the complementary block has a positive limit. Shrink the link neighborhood, then the ball. The trace sign persists by the negative link $e_2$ and on axis by $2<-e_P/d_P<3$. Chronology in narrowed diamonds controls the overhang beyond the model horizon; reflection and compactness cover the remaining core. Thus I find the **analytical** bridge credible, not a uniformity inference from axis positivity alone. Convex cones and reflected tips give the star-shaped projection, vertical inextendibility makes a spacelike Cauchy level project bijectively and locally diffeomorphically, and [11] supplies splitting. The integral of $-4C_P^2v_P(1-v_P)$ is $-2C_P^2/3$ and both reciprocal-square ends diverge separately. A regular transverse exit still exists. This is neither a recut of (10) nor a consequence of the scalar receipt alone.

**Item ledger** (R20 prefixes abbreviated; “checked” is limited to this digest and this role):

| Requests | Disposition |
|---|---|
| v11M1, M2 | Checked §§4.1–4.2: reflected-cut qualifier necessary; all-frame obstruction global, every-event only for shifted. |
| v11E1, P1, E2 | Checked §§4.3–4.4 and §§4, 7 here: separate attained residual extrema, countertest, then six-tensor bound. E2 postdates both v11 opinions. |
| v11H1, H2 | H1 public parent and three hashes checked below. H2 resolved in §1: $C_c,p_c$ load versus $C_{\rm cap}$ moment. |
| v11M3, P2; v12M2 | Open release requirements, not discharged by H1 or this role. |
| v12E1, E2, M1 | Separate note only, supported after the rechecked seventh-ratio correction. |
| M2, P4; v2M2, P2; v3M2, P3; v5M1; v8E3; S08e, S10e | Checked §1, §5 notation: translated vector versus differential, proper time, wave and planar labels, distinct clocks and integration variable. No series-wide rendering verdict. |
| M3, P3; v3M1; v4M3, M3a; v5M2; v10M2, E1, E3, P3; R2–3, S10b, S10.1, S10.6 | Dimensionless exclusion, join and trace tests, fixed-$r$ versus retuning checked. Stronger optimized frame constant not needed or adopted. No solution of the general joint problem. |
| M4, P5; v4P3, P3a, P3b; v8E4; v9M2, E3; v10M1, P1, P2, E2; R4, R6, R11b, R16c, S01b, S02a | Checked proper-image language, extension regularity, full fibers, one-ended counterexample and static timelike escape. No transfer of a Lipschitz obstruction to continuous targets or of FRW sphere claims. |
| v6P1, v7M2, E3, P1; C13.1, .2, .4 | Intrinsic route, local planes, sharp connected aperture, sign exception and clock checked. Shooting numerics and global-plane extrapolation declined. |
| v2P2.1, v3M3, R5, S10d, S10.7; v7E2, v8E1, E2, C13.3 | Checked DEC threshold, residual versus sourced stress, endpoint regularity, simultaneous five-way regions, dust and tangent qualifications. |
| P2, E1; v2M1, P1; v3P1, P2; v5P1; R11a, S02b, S03c, S03d | Checked scalar normalization, wall equation, transport, finite allocation, trace lists, Schouten restriction and unreduced regime. No massive field or vector state inference. |
| v4M3b, P2, P2a, P2b; v5P2, P2.1; v6M2; v7P2; v8P1; v9P1, P2, E2 | Checked distinct vacuum/sum averages, band, division, threshold uniqueness only at threshold, traceless freedom, vector integral versus pointwise tail and [13] allocation. Decline importing stronger journal root counts. |
| M1, P1; v3P3, v4M1, v8P2; R14a–c, R19a, a.1, b, S08a–d | §5 checked against flat/closed/open scopes, `Om` versus `Qf`, I versus II and splitting hypotheses. R19c–f stay with that paper. |
| v4P1, v8E5, R7, S10a, S10.2, S02c, d, d.1, A02-N1 | Certified WEC versus analytical DEC, different tilt, sharp fixed apertures and absolute versus relative controls distinguished. Mirror and optimization proofs not newly certified. |
| v7E1; v9M3, E1, E4; R22v4M1, P1, v5M1, v6E3, v7E1; R24v5P3, E6, v6E5–6, v7E3, E6 | Product bridge checked separately, cap versus restoration, assignment versus geometry and signed branch factors checked. No transfer of contact radius to one leaf, no new cap classification, off-neck journal contacts and stronger floor/contact claims not adopted. |
| R9, S10c, S10.3, .8, .10 | Numerical regimes and restricted domains in abstract, one notation table and numbered primary references. This is local-law mathematics, neither propulsion nor a reproducible discovery pipeline. |
| S01a, c, d; S03a, b, e; S04a–d; S05a–d; R10, R12–13, R15, R16a,b,d, R17–18 | Distinct sibling matters; no disposition change, no revalidation of their searches, stationary CAS or historical claims by analogy. |
| S11a, a.1, S10.9; S11b, b.1–4 including b.2a–f | Partial [1]–[13] only. Not checked: original early equations and historic radiation/branch comparisons, distinct Simon and Jordan-frame sources or off-shell lapse-variation arguments. No stability conclusion. |
| R1, R11c, v3M4, v4M2, P4, v5P3, v6M1, P2, v7M1, v8M1, v9M1, v10M3, S10.4, S12b | Source/statement matching and independent reduction below. Clean replay, authenticated history and historical package warning open. |
| R8, v7P3, v8P3, v9P3, v10P4, S10.5, S12a, c | This is only the correctness role. Require independent same-byte physical review and calculation plus actual human specialist review and release decision. |

For the missing primary texts, direct APS PDF attempts for [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), Anderson [I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712) and [published Parker–Simon](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) returned 401; [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X/pdfft) returned 403. Unchecked. The [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 lower notice, mentions the beginning-time lower limit for (3.3); it cannot replace the missing original.

## 6. Proof scope and public access

I checked **static** sources, not a running proof environment. Common `Challenge.lean` lines 1–221 match byte-for-byte by lines across the four projects. The definitions in 19–64 use the stated Riemann contraction and full double inverse norm. Lines 103–134 quantify over all real affine values with nonzero tangent, componentwise differentiability and acceleration, and exclude future timelike absolutely continuous joins a.e.; 158–191 require Lorentz congruence, negative inverse time entry, smooth symmetric conserved stress and all components of the equation. Integrability is of the **total** in `MC`, not a formal value for a divergent integral. `ConfFlat` in 199–221 is a single map and positive source multiplier, no global surjectivity; `T_anom` includes a conserved NEC residual. The WEC projects' 225–237 test all causal vectors including equality. Their 247–265 (corner 242–260) require the two bounded-time limits for every such locally absolutely continuous future causal curve on the whole parameter axis. A single complete line is not null completeness.

| Static export, Challenge / Main line | SHA-256 prefixes, statement / solution | Recorded submission; plain / paranoid | Instantiation checked |
|---|---|---|---|
| [wedge](../proofs/anec-m2gh-wedge/Challenge.lean#L270) / [2451](../proofs/anec-m2gh-wedge/src/Main.lean#L2451) | `2387a736db02` / `4e6f1ddd360e` | 198; 164 / 184 | $\alpha<0,\beta\ge-\alpha$, WEC negation. `aU` 1149, `mir` 1387, `SclM_eq` 1724, positivity 2423–2445: negated inputs and **slice** density `pO`. |
| [corner](../proofs/anec-corner-nec-gh/Challenge.lean#L269) / [3918](../proofs/anec-corner-nec-gh/src/Main.lean#L3918) | `14219635c5a5` / `9a5b4b525536` | 200; 166 / 185 | $\alpha=0,\beta<0$, NEC only. `Bw` 3714, `scl_null` 3771, `nec_C` 3833 and `axisOK_C` 3879 are the additive wave and lens, not full NEC. |
| [G3](../proofs/anec-m2gh-wec-gap/Challenge.lean#L272) / [2078](../proofs/anec-m2gh-wec-gap/src/Main.lean#L2078) | `ce41afa25f19` / `ca9d8488a2b1` | 201; 170 / 171 | $\alpha<0,0\le\beta<-\alpha$, WEC negation, open FRW. `kk`, `cc` at 2084–85 have the stated values; `N0` vanishes at zero Euler weight. |
| [shifted](../proofs/anec-m2gh-dswave/Challenge.lean#L273) / [4446](../proofs/anec-m2gh-dswave/src/Main.lean#L4446) | `085230d891ef` / `cf13a5464fc9` | 207; 176 / 186 | $\alpha\ge0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$. `wD` 3618, `ND`, `LD` 3852–61 and `SclD_comp` 4249 use $-\rho_D/Z_D$ against **flat** $\eta$. Same pullback, Einstein total and `ΓW` axis for both negations at 4473–88. |

The wave `φW` has Cartesian time $s/2+v$ and longitudinal $s/2-v$; `Pax` sets both to $s/2$. The wedge and G3 NEC conclusions follow by inclusion, not extra root conjuncts. No root clause includes the extension, extra lines, sharp cuts, reconstructed sources, DEC, SEC, optimized stress bounds or the transported prescription. [CornerCert](../proofs/anec-corner-cert/Challenge.lean#L31-L57) 352/355 has scalar clauses, **whole-interval** reciprocal-square nonintegrability, not a four-dimensional WEC statement. Plane 234/248, symmetric 250/257 and interface 266/267 are conditional algebra/one-dimensional or interface tests; a finite leading jet is unavailable at the flat joins. I also compared the distinct smallness roots [139/140](../proofs/anec-wgh-full/Challenge.lean), [374/376](../proofs/anec-wgh-mirror/Challenge.lean) and [all-null-data 188/190](../proofs/anec-wedge-bag/Challenge.lean#L267) to §5; the latter uses `A_complete`, not `A_gh`.

**Public versus historical.** I fetched nontruncated public trees and compared object IDs from exact local bytes (`SHA1(blob header with decimal byte length and NUL || bytes)`) as well as raw SHA-256 for the receipt inputs. The [older tree](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs) matches 36/36 for the four chart projects. [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs), [09422c6](https://github.com/benbromhead/alcubierre_metric/tree/09422c6ca6397c0f983e9f381effc772b9cb1c61/research/proofs), [9443518](https://github.com/benbromhead/alcubierre_metric/tree/9443518cef22d995c357e6f40ddbd3c869c381eb/research/proofs) and [1b88a66](https://github.com/benbromhead/alcubierre_metric/tree/1b88a664e3eb4698080826048881fd823fdd6fc6/research/proofs) each match all **72** for those four plus the four corner auxiliaries. In each, `Challenge.lean`, `src/Main.lean`, `src/Statements.lean`, comparator, Lake file, manifest and toolchain match `SHA256SUMS` and receipt input map. Both receipts per project report accepted/exit 0 with matching challenge and solution hashes and stated checker lists: nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. Single named theorem, `Challenge` versus `Main`, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext`. Statement holes by design; no literal `sorry`, `admit` or `axiom` token found in those `Main` files. This is **not** a kernel audit.

Toolchain `leanprover/lean4:v4.35.0`; Mathlib input `v4.35.0`, resolved and required `56a005855ea17e0b0958f73ec801ae140b0a1679` matches reported export HEAD. All eight transitive revision pins match the [upstream manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json): plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) differs from current chart exports solely in three `receipts.json` files (not G3); [update](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs) matches all 36. Plain finishes follow table order; paranoid finishes G3, wedge, corner, shifted. Creation and submission order in [report 8](cauchy-chart-counterexamples.review8.md#formal-scope-and-provenance) is historical reporting, not independently authenticated by the receipt timestamps. No live proof status or replay used. Original attempts, pre-backfill statement changes, package bytes, binaries and caches are internal-only where recorded, otherwise unavailable; not replayable from these records. The [manifest warning](../proofs.md) remains open.

**Ordered manuscript evidence.** I used the [public path history](https://github.com/benbromhead/alcubierre_metric/commits/9443518cef22d995c357e6f40ddbd3c869c381eb/research/papers/cauchy-chart-counterexamples.md), hashing the served revisions and matching each v3–11 digest to both corresponding reports. All 18 historical report blobs agree with the v11 public tree. First-draft recovery is not a first public path revision.

| Version | Path revision | Draft SHA-256 prefix | Reports |
|---|---|---|---|
| 2 | `73387c73` | `8d43cbdf2bfc` | earlier |
| 3 | `a1d557c7` | `31ceb7f62550` | 5/6 |
| 4 | `c1b15f5d` | `94d748ebf8d8` | 7/8 |
| 5 | `e0714ad1` | `1593bded85df` | 9/10 |
| 6 | `fd14648b` | `5044d0a0b4fa` | 11/12 |
| 7 | `e640c811` | `e5a502844497` | 13/14 |
| 8 | `09422c6c` | `d6c474055ddc` | 15/16 |
| 9 | `3c3deef7` | `20f98017e605` | 17/18; also checked at `d7af7017` |
| 10 | `259d9117` | `1569533a7ea2` | 19/20 |
| 11 | `9443518c` | `236eff816ee2` | 21/22 |
| 12 | frozen local | `5d12ddb48bf4` | this role only |

The [v11 commit](https://github.com/benbromhead/alcubierre_metric/commit/9443518cef22d995c357e6f40ddbd3c869c381eb) lists `70115021407ca2fe25ea69b602308cf72bdfece2` as immediate parent; that manuscript hashes to v10. Reports [21](cauchy-chart-counterexamples.review21.md) and [22](cauchy-chart-counterexamples.review22.md) hash to `f93a12c5c01dde812b06d1a2995d8a64ec97b12aa233aef3bcd630ab26d6a5bc` and `aeee49f33cd1a91893b27d8e535bb667b2f159d962b511245f26632bdedfbc35`. This closes the historical H1 question, not the v12 public lock.

## 7. Independent runnable calculation

Original calculation run in an isolated evaluation namespace with Python 3.12.3, standard library only. No repository code, network or files needed. **Command:** pass the block below to `python3 -I -` on standard input, assertions enabled. Metric order is normal then three planar coordinates for the throat, and $(s,v,\xi,y)$ for waves. In the throat set $\mu=1$, $A=8$, `L` is $r$; in the additive wave `L` is the radius; for the shifted branch `L` represents $\alpha$ and I clear by the constant $2b_D$. Use exact differentiations with $Z,e^\tau,U>0$. In the additive case derivatives through the third suffice because $\alpha=0$; the intermediate Hessian is not used there. The two nonzero coordinate derivative rules in each chart operate before substitution. The `vertex` records give $\iota,q,B_{\rm joint}$, largest high-order ratio and the neck attainers in §4 order. `exception` reports vertex, row offset, tensor number, sign and first three signed gaps. Results are symbolic arithmetic, not Lean.

```python
from fractions import Fraction as F
from math import comb, factorial as fac
from itertools import product
from collections import defaultdict
# Laurent basis; coefficient keys are integer powers of the 10 variables below.
O=(0,)*10
class P(dict):
    def __add__(x,y):
        v=defaultdict(int,x)
        for k,c in pol(y).items(): v[k]+=c
        return P((k,c) for k,c in v.items() if c)
    __radd__=__add__
    def __neg__(x):return x*(-1)
    def __sub__(x,y):return x+(-y)
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        v=defaultdict(int)
        for i,c in x.items():
            for j,d in pol(y).items():v[tuple(a+b for a,b in zip(i,j))]+=c*d
        return P((k,c) for k,c in v.items() if c)
    __rmul__=__mul__
    def __pow__(x,n):
        if n<0:
            (k,c),=x.items();return P({tuple(n*i for i in k):F(c)**n})
        return pol(1) if not n else x*x**(n-1)
    def d(x,rule):
        return sum((P({k:c*k[i]})*X[i]**-1*a for k,c in x.items()
                    for i,a in rule.items() if k[i]),P())
def pol(a):return a if isinstance(a,P) else P({O:a}) if a else P()
X=[P({O[:i]+(1,)+O[i+1:]:1}) for i in range(10)]
z,e,t,h,j,k,f,b,c,L=X
I=range(4); IJ=list(product(I,repeat=2)); unit=lambda i,j: int(i==j)
def tensor(Fn):return {(i,j):pol(Fn(i,j)) for i,j in IJ}
def reduce(g,partner,rules,scale,alpha,beta,target,ric0):
    # one nonzero metric entry in each row; inverse contracts against partner
    def d(x,i):return x.d(rules.get(i,{}))
    def up(x,i):return x*g[i,partner[i]]**-1
    C={(l,i,j):up(d(g[i,p],j)+d(g[j,p],i)-d(g[i,j],p),l)*F(1,2)
       for l,p in enumerate(partner) for i,j in IJ}
    def tr(A):return sum(up(A[i,p],i) for i,p in enumerate(partner))
    def dot(A,i,j):return sum(up(A[i,l]*A[p,j],l) for l,p in enumerate(partner))
    B=[sum(C[l,i,l] for l in I) for i in I]
    R=tensor(lambda i,j:sum(d(C[l,i,j],l)+B[l]*C[l,i,j]-sum(C[m,i,l]*C[l,m,j] for m in I) for l in I)-d(B[i],j))
    assert R==ric0
    r=tr(R);J=tensor(lambda i,j:d(d(r,i),j)-sum(C[l,i,j]*d(r,l) for l in I))
    box=tr(J);R2=tensor(lambda i,j:dot(R,i,j));r2=tr(R2)
    G=tensor(lambda i,j:R[i,j]-g[i,j]*r*F(1,2))
    A=tensor(lambda i,j:(J[i,j]-g[i,j]*box-r*R[i,j]+r*r*g[i,j]*F(1,4))*F(1,3))
    H=tensor(lambda i,j:R2[i,j]-R[i,j]*r*F(2,3)+g[i,j]*(r*r-2*r2)*F(1,4))
    D=tensor(lambda i,j:scale*G[i,j]+alpha*A[i,j]+beta*H[i,j])
    assert all(not d(pol(scale),i) for i in I)
    for j in I:
        assert not sum(up(d(D[i,j],p)-sum(C[l,p,i]*D[l,j]+C[l,p,j]*D[i,l] for l in I),i) for i,p in enumerate(partner))
    if target:assert D==target
    return G,A,H,D
S=1-t*t;w=z-F(3,2)
g=tensor(lambda i,j:[1,-z*z,(z*e)**2,(z*e)**2][i]*unit(i,j))
ric=tensor(lambda i,j:g[i,j]*S*z**-2*(2-z if i else -3*z))
p=3*(7*z*z*F(1,8)-1+L*S+t*t*(3*z*z-2*z-3))
E=(124*w**3+432*w*w+331*w-121+S*(-192*w**3-688*w*w-512*w+196+16*(L-1)*(4*z+1)))*F(1,16)
T=tensor(lambda i,j:8*g[i,j]*S*z**-4*(-E if i else p))
G,A,H,D=reduce(g,I,{0:{0:t,2:S},1:{1:e}},1,-8,8*L,T,ric)
# extract in w and S by binomial expansion, checking the degree bounds
rows=[]
for i in [1,0]:
    for part in [G,A,H]:
        v=defaultdict(int)
        for (m,n,l,*rest),a in (4*z**4*part[i,i]*g[i,i]**-1*(-1 if i else 1)*(1 if part is G else 8)).items():
            assert not any([n,*rest]) and l%2==0 and 0<=m<=3
            for u in range(m+1):
                for y in range(l//2+1):v[u,y]+=a*comb(m,u)*F(3,2)**(m-u)*comb(l//2,y)*(-1)**y
        assert all(not a or y in [1,2] for (u,y),a in v.items())
        rows.append([[v[u,y] for u in I] for y in [1,2]])
print('throat:',[[list(map(int,a)) for a in pair] for pair in rows])
partner=[1,0,2,3]; g=tensor(lambda i,j:unit(partner[i],j)*(-1 if i<2 else 1)*z**-2)
# waves: z denotes U; pulse derivatives h,j,k, transverse jets f,b,c
L2=L**2; W=1-L2*f*f; M=2*z*b*W; Pn=3*f*f-3*L2*f**4*F(1,2)
T=tensor(lambda i,l:(Pn-M)*g[i,l]+M*z**-2*unit(i,2)*unit(l,2)+2*j*(L2*b+z**-1*W)*unit(i,0)*unit(l,0))
ric=tensor(lambda i,l:g[i,l]*(z*b-3*f*f)+2*z**-1*(j*unit(i,0)*unit(l,0)+b*unit(i,2)*unit(l,2)))
reduce(g,partner,{0:{0:h,3:j,4:k},2:{0:f,6:b,7:c}},1,0,-L2*F(1,2),T,ric)
Z=z*z; B=Z*S; ell=[h,0,1,0];a=L; Cb=1-4*a*B; delta=Cb-6*B*a
N=4*delta*Z+24*a*B*B; rho=delta*Z*Z-12*a*B*B*Z+3*(8*a*B+Cb)*B*B
T=tensor(lambda i,l:N*ell[i]*ell[l]-rho*g[i,l])
ric=tensor(lambda i,l:g[i,l]*(3*B-2*Z)+2*ell[i]*ell[l]+2*t*j*unit(i,0)*unit(l,0))
reduce(g,partner,{0:{0:z*t*h,2:S*h,3:j,4:k},2:{0:z*t,2:S}},2*B,2*B*a,Cb,T,ric)
print('3 metrics: all Ricci, residual and divergence identities exact')
from itertools import combinations
# solve all intersections of box sides and equality loci; keep only active ties
forms=[(224,-56,0),(96,120,0),(224,0,56)]
low=F(-9,31)
bounds=[(0,1,0),(-1,1,0),(-low,0,1),(-1,0,1)]
planes=bounds+[tuple(x-y for x,y in zip(u,v)) for u,v in combinations(forms,2)]
vertices=set()
for (C,u,v),(K,x,y) in combinations(planes,2):
    det=u*y-v*x
    if not det:continue
    T=F(K*v-C*y,det); Q=F(C*x-K*u,det)
    if not (0<=T<=1 and low<=Q<=1):continue
    val=[d+i*T+j*Q for d,i,j in forms]
    if sum(d+i*T+j*Q==0 for d,i,j in bounds)+val.count(max(val))>=3:vertices.add((T,Q))
mx=[0]*4; md=mx.copy()
for T,Q in sorted(vertices):
    bound=max(d+i*T+j*Q for d,i,j in forms)
    def pack(g,a,c):return [T*g,T*(g-a)+c,T*a-c,-Q*a-c,(Q+T)*a,T*g-(Q+T)*a]
    def conv(a,k,s):return sum(a[i]*F(s**(k-i),fac(k-i)) for i in range(k+1))
    W=[bound*comb(4,i)*F(2,3)**i for i in I]; upper=[conv(W,i,4) for i in I]
    hit=[]; ratio=0
    for offset in [0,3]:
        bases=rows[offset:offset+3]
        P0,P1=[list(zip(*(pack(*x) for x in zip(*(r[m] for r in bases))))) for m in [0,1]]
        for n,(A0,A1) in enumerate(zip(P0,P1)):
            D0=[conv(A0,i,2)+A1[i] for i in I]
            if Q==1:
                mx=[max(m,abs(a)) for m,a in zip(mx,A0)]
                md=[max(md[i],abs(D0[i])*fac(i)) for i in I]
            ratio=max(ratio,*(abs(A0[i])/(2**(4-i)*W[i]) for i in I))
            for sign in [-1,1]:
                gap=[u-sign*v for u,v in zip(upper,D0)]
                if gap[0]==0:hit.append(('E' if not offset else 'p')+str(n+1))
                if min(gap)<0:
                    print('exception',T,Q,offset,n+1,sign,*gap[:3]);a0,a1,a2,a3=gap
                    assert a0>0 and a2>0 and a3>0 and 4*a0*a2>a1*a1
    assert ratio<1 and hit
    print('vertex',T,Q,bound,ratio,*hit)
print('scalar maxima',*mx,';',*md)
for q in [F(-9,31),F(6,31)]:
    gate=F(8960,9)*81*(4+max(q,F(-1,9)))
    print('vector',q,gate,gate//62+1,gate/(5200*62))
# DEC: form the excess at r=1 from the curvature rows
coefs=[[sum(s*row[m][i] for s,row in zip([1,-1,1,-1,1,-1],rows)) for i in I] for m in [0,1]]
print('DEC',*(list(map(int,v)) for v in coefs))
def pair(w):
    vals=[sum(v[i]*w**i for i in I) for v in coefs]
    d=[sum(v[i]*i*w**(i-1) for i in range(1,4)) for v in coefs]
    return *vals,(1+w)*(2*vals[0]+d[0])-vals[0],(1+w)*d[1]-vals[1]
def expbounds(w):
    s=sum((2*w)**i/fac(i) for i in range(33))
    return s,s+2*(2*w)**33/fac(33)
lo,hi=F(7,10),F(3,4)
for i in range(60):
    u=(lo+hi)/2; _,_,c,d=pair(u); a,b=expbounds(u)
    assert c>0
    if c*a+d>0:hi=u
    else:assert c*b+d<0;lo=u
# absolute derivative of d_* is below 1000 on this bracket by the triangle inequality
x,y=pair(lo)[:2]; a,b=expbounds(lo); expr=lambda z:1-(x*z+y)/(128*(1+lo))
print('r* x 1e12 outward',expr(a)*10**12//1,-((-expr(b)-1000*(hi-lo))*10**12//1))
```

Exact observed output:

```text
throat: [[[-18, -42, -32, -8], [0, 0, 0, 0]], [[224, -704, -896, -256], [-168, 1152, 1376, 384]], [[0, 0, 0, 0], [224, 128, 0, 0]], [[-27, -36, -12, 0], [0, 0, 0, 0]], [[-192, -960, -384, 0], [72, 672, 288, 0]], [[0, 0, 0, 0], [96, 0, 0, 0]]]
3 metrics: all Ricci, residual and divergence identities exact
vertex 0 -9/31 224 243/1736 E2 E3
vertex 0 0 224 0 E2 E3 E4
vertex 0 1 280 27/70 E4
vertex 9/31 -9/31 6440/31 243/1610 E3 E4
vertex 433/465 -9/31 6440/31 3897/8050 E4 p3
vertex 1 -9/31 216 1/2 p3
vertex 1 -1/7 216 1/2 E4 p3
exception 1 1 0 6 -1 150 -10/3 20344/3
vertex 1 1 280 27/35 E4
scalar maxima 466 1920 1792 512 ; 280 1870 9600 35328
vector -9/31 313600 5059 392/403
vector 6/31 10483200/31 5455 1008/961
DEC [-407, -262, 492, 248] [368, -352, -1088, -384]
r* x 1e12 outward 8450481831430 8450481831431
```
