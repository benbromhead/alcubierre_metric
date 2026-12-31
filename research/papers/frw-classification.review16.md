<!-- review: physics e5e22e0da1144f8902d0079dbab3328e423a3b845a9c945d1b1dca14907962b4 -->
# R19 v8 · Independent physics review

**Role:** physical relevance and source challenge, agent (GPT-6.3 Astra). **Verdict: minor revision; HOLD external submission.** [Draft](frw-classification.md), 161164 bytes, SHA-256 **e5e22e0da1144f8902d0079dbab3328e423a3b845a9c945d1b1dca14907962b4**. This is not peer review, a Lean run, a QFT state verification or permission to submit.

## Abstract

I find no counterexample to either scalar statement with the corrected quantifiers, nor a sign error in the backward-clock estimate of [24]. The geometric conclusions require separate arguments. The complete flat exclusion at $A\le9/11$ is already amplitude-only. The positive-ratio expanding branch has $D=0$ but $A\ge3$ and changes sign in $F$; at $\beta/\alpha\ge100$ I recover $D_1>.2845,D_2>.1135$. The conformal scalar specialization of [27] genuinely matches the **unreduced** constraint and trace, not every state or scheme. One unshifted scalar has $H_\infty^2\ell_P^2=360\pi$. Even the improved flat bounce has $\inf F=-.76230742,D_2>1.14429$. The five round profiles and reversed-coefficient walls have positive $F$ but $\inf F<.09,A>1.8,D_1>.24,D_2>.15$; the complete extensions do not repair those numbers. None supplies a fixed-law, simultaneous small-and-slow negative example. A **different** signed traceless allocation can do so geometrically, not as an identified state. The all-ratio derivative attack and further bounds in §6 below concern a **separate journal excerpt and review calculations**, not v8 or a comparator result.

| Request | Disposition and action |
|---|---|
| **R19v8P1** · §3 and §5.3, normalization | State the observer normalization when converting null integrals to physical units. With dimensionless flat $a$ the draft's $\ell$ is a length; with unit round slices it is an area. The sign tests are correct, but the bare magnitudes across geometries are not in the same units. See §2. |
| **R19v8P2** · §5.3, optional quantitative context | Separate the exact unshifted-scalar geometry from extrapolation to many fields. For family A at equal coefficients I get $A=12$, $\inf F=-5$ and $.8<-\sqrt\alpha\,\mathcal I<1$ with past normalization. See §6. This is not a general state theorem or a challenge to the small-correction regime. Independently check before transfer. |
| **R19v8P3** · release hold | Keep the inaccessible editions, quantum propagation and physical validity, complete pre-export chronology and clean independent replay open. Require a separate same-digest correctness assessment and a **human specialist in quantum field theory on curved spacetime before submission**. No two agent reports can close this. |

**Notation** (draft conventions unless distinguished here; additional auxiliary variables are defined where used). The numerals in brackets are the draft's numbered primary sources, linked in §7.

| Symbol | Meaning |
|---|---|
| $G,T^Q,D,D_r$ | Einstein total, prescribed local tensor, residual $G-T^Q$, residual after radiation reassignment |
| $a,t,k,H,X,Y,U$ | scale, cosmic time, reference curvature, $\dot a/a,H^2+k/a^2,\dot H-k/a^2,Y+2X$ |
| $\epsilon,f,F,\rho,p,N$ | normal sign, $1-2\alpha U,f-2\beta X$, residual density, pressure and sum |
| $A,D_j$ | supremum of maximum absolute scalar and mixed-Ricci products, relative $Y$ variation on $\sqrt{\lvert\alpha\rvert}$ |
| $\eta,L,\ell,\mathcal I$ | conformal time, conformal duration, normalized affine parameter, integrated Einstein contraction |
| $\sigma,\xi,q,K,u_*,b_*,\chi$ | round rate, squared hyperbolic tangent, denominator, row constant, $\lvert\alpha\rvert\sigma^2,\beta\sigma^2,\beta/\lvert\alpha\rvert$ |
| $h,\nu_b,y_b,g_b,P_{b,0},w_b,r_b$ | flat limiting rate, reciprocal exponent, squared normalized rate, dimensionless speed, its factored polynomial, reduced residual sum and density |
| $C_r,C_*,J_r,\phi,V$ | radiation constant, allowed ceiling, $a^4(1-y_b)$, absorbed canonical field and potential |
| $K_A,\tau_A,y_A,p_A,u_A$ | $\sqrt{\beta/\alpha}$ for positive coefficients, $t/\sqrt\beta,\sqrt\beta H,dy_A/d\tau_A$, square root of $y_A$ on A only |
| $x_\alpha,u_\alpha,s_\alpha,v_\alpha,m_\alpha$ | journal clock $t/\sqrt\alpha$, $\sqrt\alpha H$, its speed, speed divided by rate and supremum absolute speed |
| $G_{\rm N},\ell_P,\kappa,m_c,n_s$ | Newton constant, Planck length, full Lorentzian matter-action addition coefficient, list copies and number of real scalars |

## 1. From the tensors to the signs

I used signature $(-+++)$, $R_{bd}=R^a{}_{bad}$ and multiplied physical stresses by $8\pi G_{\rm N}$. With $g=\epsilon dn^2+a^2\gamma_{-\epsilon k}$ the mixed connection entries $-\epsilon H g_{ij}$ and $H\delta^i_j$ give normal and intrinsic-plus-warp sectional curvatures $-\epsilon(\dot H+H^2),-\epsilon X$. The mixed Ricci entries are three times the first and the first plus twice the second. Thus $R=-6\epsilon U$, mixed Hessian entries of $R$ are $-6\ddot U,-6H\dot U$, and Schouten coefficient is $-\epsilon X/2$. The rank-one decomposition, not mere multiplicity, matters; the corresponding Ricci eigenvalue is twice the coefficient plus $R/6$. Differentiating its existential witnesses is unnecessary.

With actual coefficients $(-\epsilon\alpha,-\epsilon\beta)$ the two mixed entries of $D$ are $\epsilon\rho,-\epsilon p$. I get
$$
\rho=3[X-\beta X^2+\alpha(YU-2H\dot U)],\qquad N=-2YF+2\alpha(\ddot U-H\dot U).
$$
Hence the normal null coefficient is $N$ for **both** signatures; only $f$ is differentiated. Substitution of $\dot X=2HY,\dot U=\dot Y+4HY$ cancels $\dot\rho+3HN$ even at $H=0$. The program below also evaluates the trace, conservation and both mixed entries from the curvature and Hessian pairs, independently of the energy-condition table.

**I versus II.** Part I has $\alpha>0$, no restriction on $k,\beta$ and two implications only where $Y>0$. Orient at such a point to have $\dot U/a\ge0$. Then its derivative is strictly positive, $a^4Y$ cannot return to zero, and a negative $U$ tail would imply $0<a^4Y<-2ka^2$ with $a^4Y$ bounded below. This keeps $a$ away from zero, contradicting persistence of $U<0$. Thereafter $\ddot a\ge aY/2$ forces eventual expansion, and the two barriers in §2 give $\dot a\gtrsim a^{4/3}$, impossible. At zero first coefficient the implication is algebraic. Neither yields global residual signs by reversal of implication.

In II differentiation of each bracket subtracts $3H$ times the bracket after dividing by $x^3$. This gives $\dot\Omega/x^3=-N_0-6H^2+4(\beta+9\alpha)H^4$ and $\dot Q+3\Omega/2=(117\alpha/2+2\beta)(-Hx)^3$. Global $N_0\ge0$ and the wedge sign suffice, not necessary for monotonicity. At $H=-t^3,(\alpha,\beta)=(1,-9)$, I holds vacuously but $(N_0,\dot\Omega/x^3)=(-12,12),(246,-252)$ at zero and one. At zero coefficients $H=2+\sin t$ gives $2\dot H-6H^2<0$ despite $N_0(0)<0$; constant positive $H$ refutes automatic constancy. The abstract now distinguishes all of this.

**Splitting dispute, R19v7M2/P1.** One complete nonzero generator on the full smooth flat model with positive scale on the entire time axis supplies both divergent affine tails. Every straight projection then exists throughout the slab and minimizes each segment. This gives ordinary null completeness and a line, with Cauchy slices by the conformal speed bound. For $\beta=0$, **global** $f>0,N\ge0$, $\psi=-\log f$ makes the excess-one Bakry–Émery null curvature $D_{ll}/f$ in every direction; for other $\beta$ the additional $2\beta XR_{ll}/f$ has no fixed sign. The direct congruence calculation gives
$$
Z=2H/a+\partial_\ell\log f,\qquad Z'=-N/(a^2f)-2(H/a)^2-(\partial_\ell\log f)^2\le-Z^2/3 .
$$
A nonzero sign would force a reciprocal contradiction in one direction; both squares therefore vanish. This does **not** use a weighted affine length or supply I's implication under weaker hypotheses.

In [1] the printed theorem at synthetic dimension five does not ask for weighted completeness but the paragraph and conformal proof do not safely dispatch it; $\int f\,d\ell$ need not diverge by positivity alone. [24] Theorem 3.1(i) with finite excess one uses ordinary completeness. Its support proof starts under global hyperbolicity, available here. On a negative interval use (2.8): forward $d(1/\theta_\psi)/dt_{\rm aff}\ge1/3$. Page 11 explicitly sets $s_{\rm aff}=r_{\rm aff}-\delta-t_{\rm aff}$ before (3.4). Thus $d(1/\theta_\psi)/ds_{\rm aff}\le-1/3$, **as printed** in (3.8) after replacing $x_f$ by $\theta_f$. Make the same substitution in (3.9). Integrating gives $1/\theta_\psi(0)-1/\theta_\psi(r_{\rm aff}-\delta)\le-(r_{\rm aff}-\delta)/3$ in forward arguments. The second reciprocal is negative; taking the limit gives $\theta_\psi(0)\ge-3/r_{\rm aff}$. I reject the v7 physics request to flip the **backward** sign. Weight constancy along the line gives $f$ constant at every cosmic time and hence convergence and staticity. No assertion here about every step of the general elliptic proof.

## 2. Global implications, cuts and normalization

The null geodesic equation fixes $a\,dt/d\ell=1$ after a positive rescaling. Thus $\mathcal I=-2\int Y\,d\eta$, and absolute convergence uses $2\int |Y|\,d\eta$. The draft's sign is invariant, not its magnitude. For comoving energy one at a chosen $t_o$, take $\ell_o=\ell/a(t_o)$ so the physical total integral is **$a(t_o)\mathcal I/(8\pi G_{\rm N})$**. The affine measure then has length, the physical integral inverse length cubed. For A the asymptotic past convention $a(-\infty)=1$ already does this. In the wall sector the analogous static-observer energy is $b(l^\tau)/y$, equal to $y/b$ on the line; normalize at the center by multiplying its tangent by $b(0)$. Do not assign a common physical cost to two bare integrals just because the normalized formulas coincide.

* Whole-axis $Y\le0$ excludes $k<0$: after orientation an expanding epoch forces past exponential collapse and $\dot a^2\ge-k/2$ eventually from $\dot X\le0$. In flat FRW any nonzero monotone $H$ costs an affine tail. The expanding exponential chart extends through its finite past affine end to global de Sitter; whole cosmic time is not enough. Conversely the $H=t$ cut has finite affine ends, $F=1/2-t^2$, $N=1$; the full formula extends to a geodesically complete $a\ge1$ flat model, losing $F>0$ and eventually positive residual density, **not** losing NEC. At $H=-t^3$ the two tails are finite with unbounded scalar curvature, not another removable exponential patch. The sinusoidal-rate control has finite past affine length.
* For $a$ bounded below with complete Euclidean or round slices the conserved spatial momentum norm bounds both time and spatial speeds at finite affine length, including spacelike geodesics. Positions remain in a compact set over a finite interval. Continuation proves full geodesic completeness, separately the conformal speed bound gives Cauchy slices, and a short geodesic to a putative smooth boundary precludes a proper connected same-dimensional smooth isometric extension. No low-regularity claim. Compact flat quotients can destroy A's line because of infinite past conformal time.
* A full round line requires $L\le\pi$. If $Y\le0$, convexity of $(1/a)/\cos\eta$ in $\tan\eta$ and two sequences of vanishing inverse scale force the full cosine; a nonzero slope toward a pole would defeat infinite cosmic duration. For the five noncosines the designated arcs all have $\Delta\eta<L<\pi$, the exact distance even on the **full** sphere. An absolutely continuous timelike competitor has strictly shorter projected length, impossible. Other null arcs exit the hemisphere near the equator in finite affine time and nearby diamonds lose compactness. Local signs extend by isotropy, and the complete sphere has the continuation properties above, not the chart's single global flat pullback. Static round slices instead lose achronality beyond the cut.
* On the wall the straight sector line is $\tau=\tan\eta,y=\sec\eta$, $d\ell=(b/y)^2d\tau=b\,ds_{\rm wall}$; both ends diverge. In the totally geodesic central fiber $\tau=y$ escapes to the Poincaré horizon at finite $\int_1^\infty dy/y^2$; separate diamonds can approach $y=0$. The unwrapped AdS fiber extension puts the chosen line at $\zeta=0,T_g=\eta$; the spherical spatial projection preserves its segment distance there, so no shortcut appears. The signed conserved fiber norm bounds normal speed, $b^{-2}$ bounds the reparametrization and the lifted quadric geodesic exists for all its parameter. Hence the extension, not the patch, is geodesically complete and smoothly inextendible. Its timelike conformal edge still destroys compact diamonds, so global hyperbolicity is not restored. These are analytical extensions, not chart receipts.

## 3. What the physical examples do and do not establish

The flat whole-axis argument needs more than II. At $\alpha=0$ clipping near zero where $1-2\beta H^2>0$ gives a nonincreasing clip. In the wedge orient any nonzero $\Omega$ to a strictly negative upper bound on a future tail. For positive first coefficient, the nonnegative branch has no interior maximum and would force summable doublings of $a^3$ if it persisted. The negative branch has arbitrarily small contraction by affine divergence; conservation at small minima or the eventual decreasing alternative forces nonpositive density. The increasing primitive for $-H$ then gives finite accumulated contraction and a scale floor, incompatible with the translated means of $a^3\Omega$. For negative first coefficient $\dot\Psi=N-6\alpha\dot H^2$; finite future limit gives small unit oscillations, bounded rate and convergence by the polynomial means. The final integration by parts costs bounded endpoints and $O(\int\dot H^2)$. At infinite limit the positive-component primitive of $\log R_f$ has matching zero boundary values, no count of components; the positive-part energy estimate controls $\int_+v_f^4$. The translated small-unit-integral alternative would give both $v_f'\to0$ and $v_f'\to-1/(2a_H)$ distributionally. The large/small $I_f$ split fixes its constants **before** choosing the cutoff, giving finite affine length in both cases. These are analytical checks, not formal endpoint conclusions.

Outside that wedge with $\alpha\ne0$ the powers have exponent $1/\nu_b$; choosing $\nu_b$ near three on the side $\alpha(3-\nu_b)>0$ makes both leading endpoint coefficients of $N/(2\dot H)$ positive, sufficient at large $h$. This need not give WEC. At $\alpha<0,\beta>0$ an excess $\beta H^2>1$ with WEC forces oriented quadratic growth through the small barrier on the derivative of $|H|$, impossible; the bounded-rate primitive then rules out nonstaticity. At $\alpha>0$ and negative ratio above $-9$ the quadratic DEC gap is decreasing or concave with positive endpoints. The half-power at zero ratio and family A at every positive ratio complete the converse; the nonzero-density cutoff $617/100$ is not a universal boundary.

For A the substitution $y_A=u_A^2$ cancels the velocity squares in the energy constraint. The outgoing positive unstable arm has $u_A'/u_A\to K_A/2$. The energy drops at $-3u_A^2(u_A')^2$, strictly over any nonempty interval; its negative sublevels trap the future away from zero and infinity. Only the unit equilibrium remains in the invariant zero-dissipation set. Since $H>0$, conservation turns zero density into **zero residual**, pressure included. Exponential decay to the past permits $a(-\infty)=1$; future exponential growth and bounded $p_A$ give absolute integrability. Both $H/a$ boundaries vanish and $\mathcal I=-2\int H^2dt/a<0$. This argument does not require monotonicity. With $K_A\ge10$, the first-rise loss in squared speed is at most $3K_A y_A^3$, precluding any stall through $1/\sqrt2$. At that hit the fractions $p_A/\|p_A\|_\infty$ and $p_A'/(K_A\|p_A\|_\infty)$ are at least $.6435325$ and $.2845234$. Maximizing the Taylor lower parabola capped by the speed norm gives $D_2>.1135$ independently. The $\sqrt\beta$ ratios multiply by $K_A^j$. The future limit gives $A\ge\max(3,12/K_A^2)$ and $\inf F\le-1-4/K_A^2$; it is not generally a minimum. The sample at ten below illustrates overshoot.

At fixed large ratio the signed competitor must admit arbitrarily small positive rising starts or lose its past affine tail after orientation. At a transverse zero reverse to nonnegative acceleration, then strict growth of $a^3p_A'$ permits a **positive** start. Otherwise a zero-speed left end or finite integrated speed from the past supplies earlier smaller speeds. Integrate from these starts only. Conservation bounds the density term by the initial one; the forward estimate retains the positive initial speed square. In the backward estimate rationalizing against $K_A\sqrt{V_A}\ge K_A y_A/\sqrt2$ costs bounded speed error. Completing the square absorbs the initial speed before sending the start to zero at fixed $K_A$. The expansion at $\sqrt{3/2}$ gives $3K_A\sqrt3/2+9(1-\sqrt2)$ through constant order, **not** finite-ratio optimality. Separately, in the free-coefficient lower-bound argument the determinant decreases with positive normalized speed and is concave along each of the two allowed upper edges. The left margin is $3s_m10^{-6}$ after multiplication by $D_K$; strict compact-band margins, not non-strict tests at the join, are needed to exceed $117819/59273$. I checked the logic, not every historical multiplier coefficient. The upper III pair has slope bounds and simultaneous scalar and Ricci control, not just the central product. The $189/95$ test only obstructs that multiplier. Neither sharpness nor attainment follows.

For the closed profiles writing $v_c=1/a$, the two derivatives $(v_cW)'=W^2-Y$ and cubic bracket derivative $W^2\Xi/3-XY$ (draft §4 notation) give (6); both end limits matter. The first term in the shifted margin at $s_H=1/2$ can vanish at the endpoints of the **coefficient** ranges, but $a_H v_c^2/2>0$ in the strip. Thus the inclusive $17/6$ WEC and $51/2$ small-amplitude comparisons are not just the strict receipt. With $C>0$ a half-unit floor bounds $CX\le1/2$ by forward blowup at a strict excess, then $\Xi\le6\sup X$ and $B'\ge4|\alpha|Y^2$. A negative left-tail $B$ would force $r$ bounded positively below, contradicting the lower bound on $Y$ by integrating $(Y/v_c^4)'=r/v_c^6$ over a length comparable to $v_c$. Reflect to exclude positive $B$. This is stronger than positivity and **not** a consequence of the five rows. For them the end terms vanish, giving $\mathcal I=-2\int W^2d\eta<0$; the center minima of $C\Xi$ exceed $5.4622$ and $5.1895$ in the two sets. My paired checks support the quoted floors $.0065,.01$ and upper caps $2.1,2.3$; the off-center probes below are upper tests for the minimum, not measured extrema. The half-unit floor fails. The open WEC cell $(17/6,7)$ with positive coupling is not filled by a few isolated reports.

## 4. Tensor ledger, scheme and realization

Entries are **NEC/WEC/DEC/SEC**, everywhere, 0 for a failure somewhere, ? for not fixed. In an isotropic frame check $N,\rho,2\rho-N,3N-2\rho$ with NEC required for all four; in the anisotropic frame check every principal pressure. Define $B_g(z)=(1,[z\ge0],[z\ge0],[z\le0])$. Negative total null stress at a point implies $T^Q_{ll}\le G_{ll}<0$ there **when** $D$ obeys NEC; this says nothing about tensor norms.

| Example | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Static flat | 1111 | 1111 | 1111 |
| Cosine or exponential de Sitter | 1110 | $B_g(1-\beta h^2)$ | $B_g(\beta)$ |
| Static cylinder, $d_s=(\alpha+\beta)/a^2$ | 1111 | three copies of $[2d_s\le1]$, then $[d_s\le0]$ | four copies of $[d_s\ge0]$ |
| A | 0000 | 1111 | 0000 |
| Both zero-sum powers, polynomial bounces and five round rows | 0000 | 1110 | 0000 |
| Five wall partners | 0000 | 1001 | 0000 |
| Outer reduced Casimir geometry tested under unreduced unshifted scalar law | 1110 | 1110 | 1110 |
| Zero-pair $a=\cosh t$ or $H=2+\sin t$ | 0000 | 0000 | 1111 |
| $H=t$ short cut | 0000 | 1101 | 0000 |
| $H=-t^3$ sign control | 1100 | 0000 | 0000 |
| I alone with whole-axis smooth FRW geometry | 11?? | ???? | ???? |

For all other NEC powers $G,T^Q$ give 0000, while $D$ gives $1,[\beta h^2\le1],[\min(r_b-g_bw_b)\ge0],[\min(3g_bw_b-r_b)\ge0]$ by conservation and quadratic minima including the limiting endpoints. The short cut has $\rho=3/4-3t^2/2,N=1$; its full extension gives 1001 for $D$. For the cubic control total DEC fails near zero and SEC at large time; its local term fails NEC at one. I excludes negative spatial curvature, giving total WEC, not a universal residual sign. The round checks give $\widehat\rho\ge1.9,2\widehat\rho-\widehat N\ge3,\widehat N\ge10^{-6}(1-\xi)$; positive limiting density and vanishing sum exclude SEC. The wall frame gives density $p$ and pressures $(\rho,-p,-p)$, hence negative tail density but SEC sum $\rho-p$. The four tests for an **unspecified quantum state** are ????; they are not those for the local polynomial by definition.

With $\hbar=c_{\rm light}=1,\ell_P^2=G_{\rm N}$ both coefficients have dimensions of area. Traces of the two curvature tensors are $-6\Box R,E_4/2$, so the model trace is $\alpha\Box R-\beta E_4/2$. Varying $I_2=\int\sqrt{-g}R^2$ against the inverse metric gives $-H^{(1)}$ after dividing by the volume density. Adding **all** of $\kappa I_2$ to the Lorentzian matter action gives $+2\kappa H^{(1)}$ in physical stress and $\Delta\alpha=-96\pi G_{\rm N}\kappa$, not half that. A Weyl variation gives $-12\kappa\Box R$ in physical trace, an independent sign check. Moving a subtraction with compensation is not a new net equation; adding this term at fixed remaining coefficients is.

In $\ell_P^2/(360\pi)$ units the scalar, Majorana and vector pairs are $(1,1),(3,11/2),(-18,62)$ or $(12,62)$ for the vector. A Dirac field counts twice a Majorana. In particular:

* $(12,0,1)$ and $(8,0,1)$ give $(-6,74),(-10,70)$ versus $(24,74),(20,70)$; moving from the second to the first needs $\kappa=m_c/(1152\pi^2)$ here. One vector's static energy numerator is $132$ versus $222$ because it is three times the sum. Changing just one side gives a spurious radiation offset. At fixed shape $m_c H_\infty^2\ell_P^2=3.92602,3.71185$; $m_c R(0)\ell_P^2=113.13137,129.06901$. Thus at least 114 and 130 copies just to bring the **central** scalar below one. The unshifted negative-first-coefficient lists have $\chi\ge31/9>17/6$; the other vector convention cannot supply negative $\alpha$ without a shift. No such nonempty list supplies negative $\beta$ or the half-power's zero $\beta$.
* For the $2/3$ power the $+12$ and $-18$ lists $(28,0,1),(82,0,1)$ give $(40,90),(64,144)$. In the first, $m_ch^2\ell_P^2=2\pi$ and $m_c\ell_P^2\sup R=24\pi$. On $\sqrt{|\alpha|}$ the half and two-thirds powers respectively have $(A,\inf F,D_1,D_2)=(3,0,4/(3\sqrt3),2),(8/3,-8/9,4/(3\sqrt6),1)$. The second length is inactive in the former; in the latter the ratios become $2/\sqrt6,9/4$. This follows from extrema of the derivatives of $\operatorname{sech}^2$ and the reciprocal exponent. For A08a.30 pure $+12$ vectors match $31/6$, with $h^2\ell_P^2=.999(360\pi)/(62n_v)$ at vector count $n_v$.
* A08a.15 has first numerators $515800,825280$ for the draft's two matched lists. Thus $m_c\ell_P^2 h^2=(.000144,.00009)\pi\lambda_b$. For the smallest tested scaling my zero-transfer probe gives $m_c\ell_P^2 V_{\phi\phi}=-2708.488,-1692.805$ approximately. For III's second pair, $h^2\Delta\alpha=-.26823037$ for a scalar-only matching, $n_sh^2\ell_P^2=360\pi(.47253815)$ and $n_s\ell_P^2 V_{\phi\phi}\simeq-1.2206541\cdot10^{10}$. These interior samples are not extrema, stability results or masses of all modes. $\Phi=\phi/\sqrt{8\pi G_{\rm N}}$, $V_{\rm phys}=V/(8\pi G_{\rm N})$ give the same second derivative in physical variables. At $\beta=0$ the trace operator's mass squared $-1/\alpha$ is instead a fixed-trace-source statement.

The joint diagnostic is on the proper comoving or wall normal, not arbitrary frames: divide derivative suprema by $\|Y\|_\infty$ when finite and nonzero, set zero for identically zero $Y$, and treat a zero coefficient as an inactive length. Using $\sqrt{|\beta|}$ instead multiplies by $|\beta/\alpha|^{j/2}$ where defined. Increasing multiplicity at fixed products changes none of the coefficient-scale tests $A,D_j,F$. Positive $F$ is not itself a kinetic stability theorem. Deleting the first tensor at fixed shape makes the round central coupling negative; this is **not** order reduction. [14,15,18–20] use lower-order equations or select perturbative branches. Neither reconstructed matter nor solutions with $h^2$ proportional to an inverse coefficient meet a matterless fixed-source small-correction argument.

**[27], R19v7E5.** I get the same metric sign but opposite wave operator. Set field normalization one, gravitational coupling $8\pi G_{\rm N}$, mass zero and curvature coupling $1/6$, zero moments. Then $k_2=0,k_4=6/(8\pi G_{\rm N})$, $k_1=12(3c_3+c_4)+1/(480\pi^2)$ and $k_3=1/(240\pi^2)$. Their (21) bracket divided by $a^2$ is $H\ddot H+3H^2\dot H-\dot H^2/2$; multiplication of (21) by $-2/(k_4a^2)$ gives $\rho/3=0$ for $\alpha=k_1/k_4,\beta=k_3/(2k_4)$. Their (19) higher derivative bracket is $\ddot U+3H\dot U$ and its remaining terms give $U-2\beta H^2(\dot H+H^2)$ after division by $k_4$. The resulting trace together with density fixes pressure by isotropy even at a turn. Equation (23) has $H^2=1/\beta$ or zero. Thus $\Delta\alpha=16\pi G_{\rm N}(3c_3+c_4)$, corresponding to $\kappa=-(3c_3+c_4)/6$. No arbitrary extra radiation survives this identification.

Theorem 1(i)–(iii) needs $a_0>0$, three more initial jets, $k_1\ne0$ here, and (21) for propagation. Family A supplies those jets. This is **stronger** than a trace analogy: the theorem includes a zero-moment Hadamard state on the solution interval. It is not an a priori global existence theorem. Local states for separate slices alone would not glue. For the extended history the proof needs a single smooth interpolation on two finite negative slices; impose the vacuum *before* it, not on the printed positive-$t_f$ range on p. 10. Transport on the auxiliary metric to the shared future region, then on the actual globally hyperbolic metric backwards. In this specialization the rescaled field potential in (6) vanishes; in (14) the zero tower is invariant. Those facts support the application, not an independent proof of propagation or uniqueness in all state classes. No wall boundary state, arbitrary species state, fluctuation control or perturbative validity follows. [16] explicitly restricts its conjecture's intended regime. A curvature decrease by species multiplication is not by itself an assessment of that regime.

## 5. Transfers, contact and the older journal comparisons

* At fixed trace and geometry an isotropic conserved difference is radiation: $D_r$ loses density $C_r/a^4$ and sum $4C_r/(3a^4)$. $C_r$ is inverse area in the dimensionless flat normalization, area in the unit round normalization. Positive transfer itself is 1111; negative is 0000. Positive transfer fails immediately for A, the two zero-sum powers and de Sitter. It also eventually fails for the original polynomial since $2P_{b,0}(1)=4.486>4$. Once it fails, $D_r$ is 0000. No inference from changing this split to changing $G$.
* On the five round rows $\gamma_r=C_r\sigma^2\le10^{-7}$ nonnegative suffices since $(4/3)10^{-7}(1001/615)^4<10^{-6}$. The limiting quotient is positive. For any permissible positive transfer the pressure becomes more negative and NEC implies DEC, tails exclude SEC: $D_r$ 1110 and total and changed model 0000. Endpoints interpolate **pointwise**, not necessarily at the minimum. I did not independently isolate every radiation extremum or rerun the optimization search. For strict positivity of the reduced sums the closed scalar derivative $d\phi/dz=\sqrt{\widehat N/(1-\xi)}$ and the potential values extend analytically by periodic continuation, **not** a periodic monotone field. The opposite wall potential gives the correct normal and tangential stresses.
* In the flat polynomial case $r_b'=-3w_b$ in $y_b$. For $P_{b,0}(1)=2$, $(\log J_r)'=-Q_b/P_{b,0}$, $Q_b=(P_{b,0}-2)/(1-y_b)$. My lower tests give $J_r>4/5$ for A08a.15 and $>3/5$ for III, hence the printed sufficient allowances $80,30,2,.2$ and $6,.075$ ppm, **not** sharp by this calculation. At these transfers $D_r$ 1110, $G$ and changed model 0000. The potential loses only $C_r/(3a^4)$ against strict DEC slack. Each positive reduced sum gives a single-valued canonical potential, generally a different theory. Endpoint curvature in units $h^2$ is $P_{b,0}(1)(3-P_{b,0}(1))$ when the limiting reduced sum is strictly positive. This gives $1.697951,2,2.09$ in the indicated cases. A08a.30 with positive transfer has $4/P_{b,0}(1)=40/19$ and nonzero coefficient $k_e/63$; no $C^3$ continuation of that single-field reconstruction. At III saturation the smooth multiplet test follows from vanishing velocities, jerk $-3H$ times acceleration and therefore third derivative of the sum equal to $-9H$ times its second derivative in cosmic time. The reported nonzero contact residual would exclude that turn. I did not recertify the two narrow saturation enclosures or each isolated critical cell here.
* In the signed small controls the altered residual can be 1110 while original $D$, $G$ and changed model are 0000. In the flat case original model NEC requires $A_f\le0,2A_f+B_\omega\le0$, WEC and DEC further require $B_\omega\ge0$, SEC requires $A_f,B_\omega\le0$ by the endpoint radiation sign and sum. In the round case testing zero, one and $5/6$ of the squared cosine variable leaves only the zero pair for original model NEC, hence 1111 there and 0000 otherwise. The zero-pair average-only control changes the residual integral at order $\delta_c^2$ versus pointwise threshold order $\delta_c$; the changed residual is then 0000. The negative-transfer strict example with $\delta_c=|C_r|h^2/12$ and products $\le10^{-6}$ passes both derivative lengths ($\le.058,.00036$) and amplitude ($<1.3\cdot10^{-5}$), but not the fixed-law premise. At threshold the signed reversing velocity and nonzero field derivative in $x_c$ permit inversion; the monotone limit instead has opposite slopes. Positivity of the reversing curvature and negative central divergence at positive slack are compatible; balancing the linear slack and quadratic $z_c^2$-variable terms gives a fourth-root width in $|z_c|$, not field distance. No negative load is licensed by conservation or [23].
* The [26] reduced positive Casimir solution has $X=h^2+y_J,Y=-2y_J$ with $y_J=G_{\rm N}/(180\pi a^4)$, not an extra excitation. Its positive minimum gives completeness and smooth inextendibility, yet the scale is below the full cosine so $L>\pi$ and there is no line. Reduced radiation 1111, cosmological term 1110. On that **same** orbit the unreduced model density has an uncancellable $3\beta y_J^2$ term. At equal unshifted coefficients, $0<\lambda_J<1/8$, $y_J/h^2<1$ give positive residual sum $4y_J[1-2\lambda_J(3+y_J/h^2)]$ and positive DEC gaps; all three limiting densities are positive. At $10^{-8}$ the cuts pass but total null stress is positive.

**R19v7E1–4, not upgrades to the draft.** In the [positive-load comparison](../../logs/20261230T150002Z.md#comparing-first-visits) use the regular third-order equation before dividing by the rate. Initial $(0,d_A,0)$ at $d_A=0$ gives the static solution, not A. At positive $d_A$ the constant residual has density $3d_A^2/(\beta K_A^2)$, 1110; total and model 0000 at the bounce. For the difference of first-rise squares an interior zero has derivative $-d_A^2/\zeta$; at a common stopping point the quotient of square difference by speed sum tends to zero, preserving that derivative from the left. The logarithmic comparison is at fixed $K_A$ first. I do not infer uniqueness beyond the symmetric load family, a numerically established onset or a certified prefactor. The [lapse test](../../logs/20261230T150002Z.md#a-local-test-for-the-mixed-lapse-coefficient) agrees with the printed cube in [20] (39). For a clock displacement the highest variations are proportional to $(\dot a,n_{\rm lapse})$ for lapse $n_{\rm lapse}$; the Hessian must annihilate this vector. Its first component demands mixed inverse power four, not three, at $\dot a\ne0,n_{\rm lapse}\ne1$. This tests that scan, not an authorized correction.

For the [multiplet obstruction](../../logs/20261230T150002Z.md#more-fields-cannot-smooth-the-limiting-potential) and [resonance](../../logs/20261230T160002Z.md#a-turning-field-at-the-round-endpoint) only on the separate negative-$\beta$ equality orbit, speed proportional to $a^{-4}$ fixes finite remaining length proportional to $a^{-4}$. The direction equation has limiting polynomial $r^2-5hr+4h^2+\mu$. Bounded entire translated limits require $\mu=-4h^2$ and constant direction modes. A Hessian error below $(5-\varepsilon)/a^2$ eventually forces strict increase to zero of the weighted derivative of half the squared projection, inconsistent with approaching its maximum. At Hölder-half regularity the first transverse $a^{-1}$ mode requires $r=-h$, hence $\mu=-10h^2$. Applying the limiting operator to half the squared direction error at order $a^{-2}$ gives $7h^2$ times the squared mode amplitude, in addition to the radial five. This uses equicontinuity in a neighborhood, not just an endpoint estimate. The cone term of order $X_{\rm field}^{11/4}$ in the two-field construction has third derivative order $X_{\rm field}^{-1/4}$ on its support, consistent with a Hölder-half Hessian. No transfer to the signed strip or III; no independent general-target extension or stability certification.

## 6. Independent attack on the journal only: A08a.34q–s / R19v8E1

[Locked excerpt](../../logs/20261231T060002Z.md), **first 4748 bytes only**, SHA-256 **de8627ead658f6c849a10edc2b9bbfb11e432db81f0688d67158c89d2af55bba**. I support the stated all-ratio obstruction on A as an analytical argument. It is **not in v8**. In this section subscripts $x$ denote differentiation in $x_\alpha$. The conversion is $y_A=K_Au_\alpha$, $p_A=K_A^2s_\alpha$, $\tau_A=x_\alpha/K_A$. The journal's rate is **not** the oscillator coordinate. To shorten the displays here write $(u,s,v,m,d)=(u_\alpha,s_\alpha,v_\alpha,m_\alpha,\max(3/2,K_A))$ only within this section.

**.34q.** The zero density and zero sum equations give
$$
s_x=\tfrac12 u(v^2+1-K_A^2u^2)-3us,\qquad s_{xx}+3us_x=(1-2K_A^2u^2-6s)s.
$$
At fixed $u>0$ kinetic energy is a strictly positive factor times $s^2/u$; energy loss between distinct visits is strict even though its instantaneous derivative vanishes at isolated turns. The first turn has $K_Au>1$ by the speed equation and equilibrium uniqueness. It cannot recur at that height, so every visited level is covered by the first rise. Both limiting speeds vanish; the absolute maximum occurs at finite time on this rise, with $6m=v^2+1-K_A^2u^2\le2$ since $v^2\le1-K_A^2u^2/3$. The same energy inequality gives $K_A m\le\sqrt3/2$. These arguments avoid assuming a global graph through a turning point.

On the increasing graph $u(v^2)'=1-K_A^2u^2-6uv-v^2$, prime here in $u$. Subtract the same operator on $(1-du)^2$ and factor the difference of squares in the drag. The forcing for the difference is $(d^2-K_A^2)u^2+(4d-6)u(1-du)$, nonnegative below $1/d$. The integrating factor is asymptotic to a positive multiple of $u$ because $v\to1$; the initial product vanishes. Thus $v\ge1-du$ and every smaller positive level is reached in finite time from any earlier positive level, ruling out asymptotic stalling as well. For $K_A\le3/2$ use instead the comparison slope $K_A$ to obtain $v\le1-K_Au$. The first zero of speed strictly below $1/K_A$ would have positive acceleration. The upper comparison excludes a finite hit at $1/K_A$. This proves monotonicity in this range, not above it.

**.34r.** At $u=1/(4d)$ the lower comparison gives $v\ge3/4$, $3u\le1/2$, $K_Au\le1/4$, so $s_x/u\ge3/8$ by monotonicity of the quadratic in $v$. Since $dm\le\sqrt3/2$, $D_1\ge3/(16\sqrt3)>.1082$. Above the seam the half-level probe gives $K_A m\ge1/4$; at the speed peak $-s_{xx}/m=v^2+K_A^2u^2\ge2K_A m\ge1/2$. Below the seam, at $u=1/3$ I get
$$
-3s_{xx}=5v^2/2-2v+1/2+(2v-1/2)K_A^2/9\ge1/8
$$
by $v\ge1/2$. Dividing by $3m\le1$ gives $D_2\ge1/8$. In particular the second derivative also fails **separately**. At the seam $v=1-3u/2$ exactly. In the draft's logistic variables $a=(1+e^{3\tau_A/2})^{2/3}$ after translation, so the ratios on $\sqrt\alpha$ are $2/(3\sqrt3),1/2$ and on $\sqrt\beta$ are $1/\sqrt3,9/8$, as required.

**.34s.** For $K_A\le3/2$ one has $m\ge1/6$ from $u=1/3$. At $u\le1$ the two nonnegative terms for $s_x$ are individually bounded by one. The forcing for the second equation is bounded by one since $K_Au\le1,0\le s\le1/3$. For $u\ge1$, $(\partial_x+3u)(1/u)=3-s/u^2>1$ bounds either sign of $s_x$ by comparison from $u=1$ if visited. Consequently $|s_x|\le1, |s_{xx}|\le4$. The ratios on $\sqrt\beta$ are bounded by $6K_A,24K_A^2$; at $1/60$ these are $.1,.006\overline6$, not the ratios on $\sqrt\alpha$. The amplitude is already at least $43200$ there. No conclusion for arbitrary minimizers or for the other examples follows.

**Additional analytical result of this review, R19v8P2 — neither the excerpt nor v8.** On $0<K_A\le3/2$ set $z_A^*=K_Au\in(0,1)$. With $s\le u(1-K_Au)$,
$$
3K_A^2(s+u^2)\le3[K_A z_A^*+(1-K_A)(z_A^*)^2]\le3,
\qquad 6(s+2u^2)\le\tfrac6{K_A^2}[K_A z_A^*+(2-K_A)(z_A^*)^2]\le12/K_A^2 .
$$
The first quadratic is increasing even at the upper end since $2-K_A>0$; the spatial product is smaller. Also $2s+(4+2K_A^2)u^2\le2u+(4+2K_A^2-2K_A)u^2$. Taking the limiting values proves **$A=12/K_A^2$, $\inf F=-1-4/K_A^2$**. Neither needs a fitted maximum.

With $a(-\infty)=1$, $d\log a/du=1/v$ on the rise. The two barriers give $1/a\ge(1-3u/2)^{2/3}$ up to $2/3$, and $1/a\le(1-K_Au)^{1/K_A}$ up to $1/K_A$. Hence, for this monotone range,
$$
\boxed{\frac45\ \le\ -\sqrt\alpha\,\mathcal I=2\int_0^{1/K_A}\frac{du}{a(u)}\ \le\ \frac{2}{1+K_A}} .
$$
Both inequalities are strict below the seam by the strict comparison forcings; at $3/2$ they agree exactly, giving $\mathcal I=-6/(5\sqrt\beta)$. At one, the sampled dimensionless magnitude below is about $.87963$. Beyond the seam one cannot integrate the full orbit as a single rising graph. A weaker bound valid at **all** ratios follows by using $-\sqrt\alpha\,\mathcal I=2\int u^2 dx_\alpha/a$ instead and retaining only the first rise through $u<1/d$: $s\le u$ and $1/a\ge(1-du)^{1/d}$ give $-\sqrt\alpha\,\mathcal I\ge2/[(d+1)(2d+1)]$.

For the equal scalar pair this quantifies a negative line with **no** small-coupling interpretation. As a scaling test only, if $n_s$ identical independent contributions add with the same renormalization and no extra terms, $\alpha=\beta=n_s\ell_P^2/(360\pi)$. On a Planck ruler the scalar supremum becomes $12(360\pi/n_s)$ and the two derivative ratios are at most $6\sqrt{360\pi/n_s},24(360\pi/n_s)$ by .34s. Even $4\,071\,505$ scalars suffice for those **Planck-ruler** proxies to fall below $9/11,.1,.1$. The actual coefficient-ruler amplitude remains 12, $F$ crosses zero, both .34r lower bounds remain, and the observer-normalized physical integral is $\mathcal I/(8\pi G_{\rm N})$, scaling as $n_s^{-1/2}$ in Planck units. This conditional scaling exercise does not prove a many-field state theorem, gravitational branch selection, suppression of stress fluctuations, or control of the semiclassical expansion.

## 7. Primary-source audit

I opened the following numbered versions, using text at the indicated equations and theorem statements and rendering disputed scan details. PDF pagination except for journal page numbers. These are comparisons, not verification of the full papers or an exhaustive priority search.

| Source | Locus and scope |
|---|---|
| [1](https://arxiv.org/pdf/1707.09058v2) | Woolgar–Wylie pp. 2,4,15–16,20 (1.1), Thm 1.6(i) and next paragraph, (4.5), Lemma 4.2(2) at (4.7), proof before (5.4). Printed finite-excess hypothesis versus the conformal completeness step in §1 above. |
| [2](https://arxiv.org/pdf/gr-qc/9503020v1) | Jacobson–Kang–Myers pp. 14–15 (25)–(26) and null contraction: entropy expansion for horizons with positive action derivative and matter NEC, not A09b. |
| [3](https://arxiv.org/pdf/2605.18965v2) | Burwig–Easson pp. 4–5 (2.6), Thm 1 (3.4)–(3.5). Complete flat/open, boundary term retained, joint lower limit versus independent limits of total stress. |
| [4](https://arxiv.org/pdf/2608.29556v4) | Zhang–Zhou p. 11 §VI Thm 1. Bianchi I, convergence along the complete generator and at each time in some spatial momentum-kernel direction, not residual NEC. |
| [5](https://arxiv.org/pdf/hep-th/0202094v3) | Leblond–Marolf–Myers p. 16 §5.2 Fig. 6 discussion. Equal width and height versus tall spherical case, not a calibration theorem. |
| [6](https://arxiv.org/pdf/gr-qc/0007021v2) | Gao–Wald p. 11 Cor. 1. Compact Cauchy surface, global hyperbolicity, null completeness, null convergence and genericity; de Sitter is not generic. |
| [7](https://arxiv.org/pdf/gr-qc/0703131v1) | Galloway–Solis p. 3 Thm 1.2. Globally hyperbolic asymptotically de Sitter four-dimensional vacuum, positive cosmological constant and line between conformal ends: open subset containing a Cauchy surface. |
| [8](https://arxiv.org/pdf/2106.09037v1) | Folkestad–Hernández-Cuenca p. 6 Thm 1. Connected complete zero-null-curvature base, bounded twice differentiable logarithm and rescaled geometric NCC; not just a short strip. |
| [9](https://arxiv.org/pdf/hep-th/0602260v2) | Skenderis–Townsend p. 2 (4) and following. Simultaneous curvature and scalar potential reversal; not by itself the higher-curvature dictionary. |
| [10](https://arxiv.org/pdf/0809.0005v2) | Pujolàs pp. 10,15,17 (10),(21)–(22),(24)–(25), n. 6. AdS slices, interval-dependent Casimir load, omits the finite curvature-square term. |
| [11](https://arxiv.org/pdf/1211.4628v1) | Nakayama pp. 4–5 counterterm discussion and (16)–(18). Removes the derivative sector in a spatial warp. No claim about an error in (15). |
| [12](https://arxiv.org/pdf/0712.2786v3) | Grisa–Pujolàs pp. 9–11 (3.2),(3.4)–(3.9). Traceless state part, negative Euler trace sign, Majorana counts and counterterm convention. |
| [13](https://arxiv.org/pdf/hep-th/0010232v4) | Hawking–Hertog–Reall pp. 7–8 (2.6)–(2.11),(2.13)–(2.16) and following. Dirac count, −18 versus +12, Euclidean counterterm; vacuum integration constant half their counterterm parameter. |
| [14](https://arxiv.org/pdf/2308.11040v1) | Gao–Anderson–Link pp. 9,12,14–16 (2.13a,b),(3.2a–d),(4.1)–(4.6b) and next paragraph. Negative inverse-metric variation, opposite third tensor with compensating sign, +12 conformal vacuum plus separate radiation. Upper de Sitter root discarded in small-coefficient limit. |
| [15](https://arxiv.org/pdf/gr-qc/9211002v1) | Parker–Simon v1 pp. 7,11,13–16 (2.3)–(2.6),(2.10)–(2.13),(3.5)–(3.15). Single final contraction in (2.4); closed radiation normalization includes a vacuum contribution. Division by speed explicitly restricted at (3.8); correction forcing differs between (3.12) and (3.14). No journal correction assumed. |
| [16](https://arxiv.org/pdf/0705.3193v2) | Graham–Olum pp. 2–3 Condition 1 and regime paragraph. Self-consistent solutions and curvature well below Planck scale, not arbitrary conserved splits. |
| [17](https://arxiv.org/pdf/0708.0411v2) | Santos et al. pp. 2–3 (6)–(8),(15a). Jordan-frame derivative and separate inequalities; displayed flat scalar sign opposite to v8. |
| [18](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) | Simon 1990 p. 3730 end §V and §VI. Perturbative constraints for small corrections; qualification about matter in the vacuum argument. |
| [19](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) | Simon 1991 pp. 3313–14 (18)–(24),(26)–(29), surrounding discussion. Flat vacuum, first order, expressly not the same constraint with cosmological constant. |
| [20](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) | Simon 1992 pp. 1954–55 (3)–(10), 1957–58 (30)–(39). From (9) only: derivative bracket $2H\dot U-YU$, last square $X^2$, so $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. Matterless first-order reduction (37) drops the zero-source high branch. Unit cylinder (3)–(5) as printed give −18,−6,3, so the second coefficient in (6)–(7) divided by three is −2 versus −6 in (9); the trace of the single-contraction expression contains the extra Ricci square. Not a full action dictionary. |
| [21](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) | Anderson I erratum p. 2695 **lower** notice (3.3) and second paragraph following. Rendered final glyphs read $\beta/\alpha>3$. Probability lower limit at beginning of universe, finite only for time-symmetric bounce among asymptotically classical solutions, not ANEC or our ratio dictionary. |
| [22](https://arxiv.org/pdf/2604.27103v2) | Easson pp. 13–14 Appendix B (B22)–(B31). Signed $\dot\phi=H$, negative turn curvature in the quadratic toy; not our convex reversing potential. |
| [23](https://arxiv.org/pdf/2612.37425v1) | Kontou–Meda p. 15 (69a), pp. 19–22 Prop. 3.1 (90)–(96),(111)–(119); pp. 37–40 (186)–(210), Thm 5.2. First tensor opposite, same third; reference modes fix state zero. Tuned $\gamma=0$, positive load $0<960\pi^2 C_\omega<1$, upper branch, future duration at most stellar radius in angle. Half-line starting at the center, not our full-sphere negative transfer. |
| [24](https://arxiv.org/pdf/2510.26675v1) | Ling–Ohanyan–Woolgar v1 pp. 2,7,9–12 (1.1),(2.8), Thm 3.1(i), Lemma 3.4(i), clock before (3.4), (3.8)–(3.11). Ordinary completeness and positive finite excess; see §1. |
| [25](https://arxiv.org/pdf/gr-qc/0505103v1) | Mukherjee et al. pp. 3–4 (4),(6)–(9) and following parameters. Use (7) times $K_3$ with $\beta=K_3,\alpha=-6K_1$, $K_1=-2K_3/27$. Normalize (8) by translation and scale; direct differentiation of a general additive constant supplies missing factors in (9). Neither the displayed first contraction of (4) nor (6) is used to identify the tensors. The logistic orbit is prior work. |
| [26](https://arxiv.org/pdf/2612.15761v1) | Jalalzadeh PDF pp. 9–12 (4.1)–(4.5),(4.9)–(4.15). Positive $1/(240a)$ and outer plus branch in a reduced canonical model; the dynamical anomaly is not included in that solution. |
| [27](https://arxiv.org/pdf/2112.15050v2) | Gottschalk–Rothe–Siemssen v2 pp. 3–7 (1)–(3), field normalization and (5)–(10),(12)–(17); pp. 8–10 (18)–(23), Thm 1(i)–(iii) and proof. Flat massless zero tower, interval and switch conditions as in §4. |

PDF SHA-256: [20] c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e; [21] 2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0; [24] 5f11c5c330309824f4dcd08850927c711e2a74dbbd451c617c57e42825fd68d2; [27] e0620ece5640da473fc168bd192b683110b72e384eafa0896fe4f360b8fbd413. I read the lower erratum's **rendered** ratio rather than its unreliable text layer. The accessible scans do not authenticate all editions. Both APS PDF and article fulltext routes returned 401 for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339) and [Simon 1992](https://doi.org/10.1103/PhysRevD.45.1953). The [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) landing page did not establish the primary equations. **Unchecked** originals, no equivalence by title, no priority conclusion.

## 8. Static evidence, chronology and request dispositions

I used the original checkout's static exports, not a proof service. At [the public pin](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs) I fetched all **99** raw files for the eight projects, matching original bytes by SHA-256. The 83 mapped payloads agree with the checksum lists and receipt maps; the other 16 are lists and record files themselves. The frozen block through the final LF equals the [target](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) 7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c; [solution](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) 163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6. Target 10–29,39–61 and Main 10–29,578–608 match the formulas and independent universal quantifiers, including pointwise derivatives, both conditional hypotheses of I and the unconditional identities followed by two signs and **conditional** rigidity in II. The target proof hole is not the solution. The label “classical” does not impose a matter equation.

| Export after anec- | Plain / paranoid record IDs (reported accepted, exit 0, both hashes agree) | Limit of the inference |
|---|---|---|
| [frw-rigidity-kernels](../proofs/anec-frw-rigidity-kernels/receipts.json) | 150 / 152 | Scalar conjunction only |
| [small-curvature](../proofs/anec-small-curvature/Challenge.lean#L291) | 79 / 91 | 291–305: full positive smooth flat scale, component equation, law, $9/11$ and nonzero two-sided complete null geodesic; no line or integral premise for staticity |
| [effective-coupling](../proofs/anec-effective-coupling/Challenge.lean#L277) | 57 / 58,60 | 277–285: nonnegative second coefficient and global positive Schouten coupling, same completeness distinction |
| [m2-gh-6](../proofs/anec-m2-gh-6/Challenge.lean#L49) | 146 / 148 | 49–72: strict unshifted test, interior jets and two limits |
| [m2-gh-7](../proofs/anec-m2-gh-7/Challenge.lean#L62) | 160 / 167 | 62–95: shifted test; last sufficient inequality strict with both bounds |
| [effective-coupling-wide](../proofs/anec-effective-coupling-wide/Challenge.lean#L274) | 120 / 121 | 10–28 closed, negations for WEC with both tests, WEC with $F$, NEC with $F$ |
| [effective-coupling-static-wide](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273) | 123 / 128 | Reversed signs, two NEC negations |
| [effective-coupling-wide2](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274) | 155 / 161 | Both sets on 7–10; split Main imports Lemmas.W2PbLayer, 27 auxiliary modules, not the reported failed monolith |

Wide target 48–64,103–134,158–237,246–262 has all-real affine domain and nonzero tangent, absolutely continuous a.e. future timelike competitors, integrable **total** contraction, time gradient, smooth symmetric conserved tensors, all components of the equation, a single smooth positive conformal pullback and a pointwise Schouten decomposition. The metric and line pairs in [hemisphere Main](../proofs/anec-effective-coupling-wide/src/Main.lean#L4475) 4475/5647 and [wall Main](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L3066) 3066/3882 give the successive latitude factors and $x_2=\log y=-\log\cos\eta$ on the wall line. The extended metrics are not those chart statements. No external state, DEC strengthening, coefficient infimum or journal derivative norm is certified by these records.

All eight specify Lean v4.35.0, both auto-implicit flags false. The [manifest](../proofs/anec-frw-rigidity-kernels/lake-manifest.json) package arrays agree: Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679, plausible dfa4f38190d0, LeanSearchClient d6b4c7be5be7, importGraph a41f0e9a4dea, proofwidgets df72b022e558, aesop 4a174c490d87, Qq dce0ad79c486, batteries 66e469188fe0, Cli c24fe6078c63 (shortened except Mathlib). Mathlib inputRev v4.35.0 differs from the [Lake](../proofs/anec-frw-rigidity-kernels/lakefile.toml) request by resolved hash. Preserve the stale-manifest warning and frozen inputs; re-resolution is a different experiment. [Comparator](../proofs/anec-frw-rigidity-kernels/comparator.json): Challenge versus Main, FRWRigid.frw_rigidity_kernels, nanoda enabled, permissions Classical.choice, Quot.sound, propext. The summaries list nanoda and lean-default, adding leanchecker-paranoid, lean4lean, con-leche, con-ron for paranoid. Permission is not an audit.

**Ordering.** Reported internal creation 2026-12-12 06:13:09 UTC and submission 187 at 06:13:37 precede record finishes 06:14:28 and 06:16:59. [Target history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/Challenge.lean), [solution history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/src/Main.lean) and [split history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-effective-coupling-wide2/src/Main.lean) instead first expose them together at 8c403a4e25, 09:11:40. These are not public challenge-before-proof timestamps. I fetched and hashed the seven [paper revisions](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md) returned, in order (revision → SHA-256 prefix): 993b318494 → 0be3e7357931, fdf8f32326 → 6e2bf00142ab, cdb6fd77ed → e26a754dad89, 4264879b29 → 02662d37bf56, 87e3f27df4 → ea87cbb8423f, ab624b097d → 5953222a30ed, b6f0ba6f18 → 8ba4a7acba89 (v7, 30 December 15:33:35 UTC). This is not a public v8 pin. Internal ordering, submission audit, split success trail after reported monolithic 177, raw logs and actual dependency and checker builds remain missing or internal-only, **not publicly replayable**. No Lean, comparator or clean build run.

**Evidence locks** (SHA-256 prefixes; the current closeout is not its earlier unfinished excerpt). [002](../../logs/002-six-draft-review.md) 4003a69e8c58; [003](../../logs/003-review-requests.md) f7b883ed0645; [original objections](frw-classification.review.md) 4eb767a99628; [v7 correctness](frw-classification.review13.md) 57ad9ceb6fa1 and [v7 physics](frw-classification.review14.md) 0d2631574eab, all three report files matching the original checkout. [Closeout](../../logs/20261230T150002Z.md#new-objections-and-next-actions) 870577114fee; subsequent 30 December [16:00](../../logs/20261230T160002Z.md) bf52a33ae664, [17:00](../../logs/20261230T170002Z.md) f6b748533303, [18:00](../../logs/20261230T180002Z.md) 6559ec37ae6a, [19:00](../../logs/20261230T190002Z.md) b69a85403894, [20:00](../../logs/20261230T200002Z.md) 2ef04bbf0a0f, [21:00](../../logs/20261230T210003Z.md) 40d9e800e1a1. An absent review slot is not a verdict.

| Requests | This digest only |
|---|---|
| R19a/a.1; b; c; d | Met: conditional/global distinction and counterexamples; true splitting hypotheses; directional and classical qualifications; two central bounds, not a new chart cutoff. |
| R19e / R1; R19f / R8 | Static match only; chronology and clean replay open. Human review open. P3. |
| Early M1–3/P1–4; v3 M1–4/P1–4 | Hypotheses, both domains, full-action factor, WEC of total, branch and state distinctions retained. |
| v4 M1–4/P1–4.1/E1 | Isolated reports not an interval, vector prescriptions and signed averages distinguished. Authentication held. |
| v5 M1–4/P1–4/E1–5 | Changed tails and transfer scales, signed controls, coordinate and endpoint arguments retained. Not confirming every numerical optimum. |
| v6 M1–4/P1–3 | Key, abstract, end estimates, strict periodic reconstructions and scalar probes retained. Edition/replay hold. |
| v6 E1–3; E4–7 | Reversal versus slack, III obstruction and closed bounds kept analytical; A and fixed-ratio asymptote distinct from Casimir comparison. Narrow extrema not independently re-certified. |
| R19v7M1 | Addressed: positive starts after transverse zero; signed competitor versus square root on A. |
| R19v7M2 / P1 | Addressed: **both** substitutions and **both** clocks. Reject reversal of printed backward sign. |
| R19v7M3 | Lower erratum glyph resolved here; general release hold persists. |
| R19v7P2 | Addressed: lower tests at large ratio independent of upper ceilings. |
| R19v7P3 | Addressed: exponent, two lengths and copies rather than individual fields. |
| R19v7E1 | Correct separation and regular initial equation. Positive-load optimization outside manuscript; no transfer approval. |
| R19v7E2 | Mixed lapse diagnostic only, authoritative edition open. |
| R19v7E3; E4 | Separate multiplet obstruction and resonance consistent under stated regularity; do not import as claims about these profiles. |
| R19v7E5 | [27] equation and interval theorem match under restrictions in §4. Specialist confirmation still required. |
| R19v8E1 | §6 supports on A only, separate from draft. New P2 requires independent review. |
| R2; R3; R4; R5; R6 | Species/units and both cuts checked; real chart exits and extensions distinguished; three tensors and unknown states separated; full-sphere extension analytical only. P1 for affine units. |
| R7; R9; S10a–c | Supporting scalar paper with one shared reduction and coefficient map, not a replacement review of the broader synthesis, propulsion theorem or pipeline approval. |
| R12a–e; S03a–e | Floors, density, DEC, counts, rank restriction and wall motivation addressed; finite-table replication not search provenance, optimization or replay. |
| R14a–c; S08a–d | Two tails, de Sitter patch, overlap $F\ge1-A$ by whole-axis comparison, stronger analytical bracket versus formal $9/11$, signs and nonhomogeneous contrast. No sharp threshold. |
| R16a–f | Chart versus scalar scope, height, genericity, endpoints and rescaling comparison retained. Internal audits not receipts. |
| R10; S01 | No published-error allegation or transfer of A01 throat certification. Full-sphere conclusion here for the stated profiles only. |
| R11; S02 | A02 drops homogeneity; relative curvature variation tending to one is not slow. Its extension, massive interpretation and optimization not decided here. |
| R13; S04 | Open negative-coefficient bounce only contextual; no stability or arbitrary-constant certification from this paper. |
| R15; S05 | Stationary reduction and its manifest are separate. No inference from FRW. |
| R17; R18 | Plane jet and all-scale helper issues not reopened or resolved. |
| S11a; S11b | Primary comparisons above; original historical equations and edition disputes held. |
| S12a; S12b; S12c | One independent agent calculation below; require other role on same bytes, authenticated order and replay, then human assessment. No sibling clearance. |

## 9. Runnable independent calculation

Command: save the JavaScript block verbatim as **review.js** in an empty scratch directory and run **bun review.js** (Bun 1.5.0, no imports, files or network used by the program). I ran the calculation in isolated JS eval. My own program uses the metric reduction of §1, not a report script. Integer jets are sampled with three affine coefficient bases, both signs and independent derivatives. In the flat check normalize the scale to one at the probe and divide [27] by $k_4$. These probes are a cross-check, not a tensor proof. The polynomial tests instead use BigInt arithmetic, positive common denominators, factorial-scaled Bernstein coefficients and dyadic subdivision. They certify the listed one-variable inequalities; endpoint interpolation uses **paired** couplings. In the radiation check the log loss is bounded using positive upper controls for $Q_b$ on 64 cells and $e^{-r}\ge1-r$ for $r\ge0$. All printed decimal evaluations are rounded probes, not interval outputs.

Output order: tensor case count; $(N_0,\dot\Omega/x^3)$ controls; ten rows $(K,\chi,L/\pi,C\Xi(0),F(.27),2b_*\widehat X(.27),b_*L_n(0),D_1\text{ probe},D_2\text{ probe})$; four .15 then two III rows (allowed ppm tested, central normal product, limiting $F$, two derivative probes, **zero-transfer** interior $V_{\phi\phi}/h^2$), followed at the smallest .15 and second III pairs by the copy/count conversions. Then the two closed Planck pairs, large-ratio fractions and lower bounds, small-ratio ruler bounds and copy test. Last: explicit RK4 tests $(K_A,\Delta x_\alpha,m,D_1,D_2,A,\min F)$ followed by $(K_A,\Delta x_\alpha,-\sqrt\alpha\,\mathcal I)$. The code uses $a$ locally as the square root of the alpha-unit rate, $b$ as its derivative, and starts near the saddle along its positive eigenvector; the extra quadrature initially takes inverse scale one. Finite initial cutoff, final clock 65 and step halving diagnose numbers only, **not** uniform bounds, exact state propagation or extrema.

```js
'use strict';
const ok=b=>{if(!b)throw Error('failed comparison')};
const fmt=(...a)=>console.log(a.map(x=>x.toFixed(7)).join(' '));
// Integer normal jets: H, k/a^2, Y, Y', Y''. Use independent affine bases.
let cases=0;
for(const H of [-2,-1,0,1,2]) for(const K of [-1,0,1])
for(const Y of [-1,0,1]) for(const L of [-1,1]) for(const M of [-1,1])
for(const [a,b] of [[0,0],[1,0],[0,1]]) for(const e of [-1,1]){
 const X=H*H+K,U=Y+2*X,d=L+4*H*Y,dd=M+4*((K+Y)*Y+H*L);
 const normal=-e*(K+Y+H*H),slice=-e*(K+H*H);
 const i=3*normal,j=normal+2*slice,R=i+3*j,Q=i*i+3*j*j;
 const h=-6*dd,k=-6*H*d,B=h+3*k;
 const D=(r,m)=>r-R/2-e*(a*(2*m-2*B+R*R/2-2*R*r)/6+b*(r*r-2*R*r/3-Q/2+R*R/4));
 const rho=e*D(i,h),N=e*(D(i,h)-D(j,k));
 ok(rho===3*(X-b*X*X+a*(Y*U-2*H*d)));
 ok(N===-2*Y*(1-2*a*U-2*b*X)+2*a*(dd-H*d));
 ok(6*H*Y*(1-2*b*X)+3*a*(L*U+Y*d-2*(Y+K)*d-2*H*dd)+3*H*N===0);
 ok(-R-D(i,h)-3*D(j,k)===-e*(a*B-b*(R*R/3-Q)));
 if(!K&&e===-1){ // normalized scale: a(t)=1 at probe; [27] k4=1,k1=a,k3=2b
  const A2=Y+H*H,A3=L+3*H*Y+H**3,A4=M+4*H*L+3*Y*Y+6*H*H*Y+H**4;
  ok(rho===-6*(a*(H*A3-A2*A2/2+H*H*A2-1.5*H**4)+b*H**4/2-H*H/2));
  ok(-rho+3*(N-rho)===-6*(-a*(A4+3*H*A3+A2*A2-5*H*H*A2)-2*b*H*H*A2+H*H+A2));
 }
 cases++;
}
console.log('tensor jets',cases);
for(const t of [0,1]){
 const H=-(t**3), Y=-3*t*t, N=-2*Y-36*H*H*Y+12*Y*Y-36*H*t-12;
 console.log('global',N,-N-6*H*H);
}
// BigInt polynomials in one indeterminate; common positive denominator.
function gcd(a,b){return !b?(a<0n?-a:a):gcd(b,a%b)}
function P(c,d=1){c=c.map(x=>BigInt(x));d=BigInt(d);while(c.length>1&&!c.at(-1))c.pop();
 const g=c.reduce(gcd,d);return {c:c.map(x=>x/g),d:d/g}}
const num=x=>x.c?x:P([x]);
function plus(...args){return args.map(num).reduce((a,b)=>P(Array.from({length:Math.max(a.c.length,b.c.length)},(_,i)=>(a.c[i]||0n)*b.d+(b.c[i]||0n)*a.d),a.d*b.d))}
function times(...args){return args.map(num).reduce((a,b)=>{let c=Array(a.c.length+b.c.length-1).fill(0n);a.c.forEach((x,i)=>b.c.forEach((y,j)=>c[i+j]+=x*y));return P(c,a.d*b.d)})}
const neg=p=>times(-1,p),sq=p=>times(p,p),frac=(a,b)=>P([a],b);
const diff=p=>p.c.length===1?P([0]):P(p.c.slice(1).map((x,i)=>BigInt(i+1)*x),p.d);
function overE(p){let s=0n,c=p.c.map(x=>s+=x);ok(c.pop()===0n);return P(c,p.d)}
function val(p,n=0,d=1){let z=0n,t=1n;for(let i=p.c.length-1;i>=0;i--){z=z*BigInt(n)+p.c[i]*t;t*=BigInt(d)}return Number(z)/Number(p.d*(t/BigInt(d)))}
// For degree n, i! (n-i)!/n! multiplies the power coefficient in the Bernstein conversion.
function controls(p){const n=p.c.length-1,fac=[1n];for(let j=1;j<=n;j++)fac.push(fac[j-1]*BigInt(j));
 let v=p.c.map((x,j)=>x*fac[j]*fac[n-j]);
 for(let i=0;i<n;i++)for(let j=n;j>i;j--)v[j]+=v[j-1];return v}
function prove(p,levels,strict=true){function walk(v,r){if(v.every(x=>strict?x>0n:x>=0n))return;ok(r>0);
 let l=[],u=[],s=1n<<BigInt(v.length-1);while(v.length){l.push(v[0]*s);u.push(v.at(-1)*s);s>>=1n;v=v.slice(1).map((x,i)=>x+v[i])}
 walk(l,r-1);walk(u.reverse(),r-1)}walk(controls(p),levels)}
const x=P([0,1]),E=plus(1,neg(x));
for(const [K,co,ends] of [[680,[-820,485,-446,289,-129],[[10,2631],[14,1813]]],
 [760,[-558,223,-195,109,-57],[[14,2229],[20,1517]]],
 [821,[-388,101,-88,38,-24],[[20,1759],[28,1238]]],
 [616,[-1080,868,-980,1035,-1008,669,-235],[[7,3282],[8.5,2609]]],
 [615,[-1069,817,-890,898,-850,550,-194],[[8.5,2674],[10,2212]]]]){
 const q=P([1000,...co]),qp=diff(q),q2=sq(q),q4=sq(q2),hq=plus(q,times(-2,E,qp));
 // X,Y,U cleared by q^2. J(p,j)/q^(j+1)=2(1-x)*(p/q^j)'.
 const J=(p,j)=>times(2,E,plus(times(q,diff(p)),times(-j,qp,p)));
 const X=plus(times(x,sq(hq)),times(E,q4,frac(1,K*K)));
 const Y=plus(times(E,hq,q),times(x,J(hq,1)),times(-1,E,q4,frac(1,K*K)));
 const U=plus(Y,times(2,X)),DU=J(U,2),DDU=plus(times(E,q,DU),times(x,J(DU,3)));
 const m=frac(Y.c[0],Y.d*1000000n),wide=K<650;
 let w=1,L=1000;co.forEach((a,i)=>{w*=(2*i+1)/(2*i+2);L+=a*w});ok(L<K);
 prove(neg(qp),0);prove(plus(q,-100),3);prove(plus(1001,neg(q)),3);
 for(const t of [-1,1])prove(plus(times(m,q2),times(t,Y)),3,false);
 for(const [ratio,un] of ends){const a=frac(un,100000),b=frac(2*ratio*un,200000);
  const F=plus(q2,times(2,a,U),times(-2,b,X));
  const rho=times(3,plus(times(X,q2),times(-1,b,sq(X)),times(-1,a,Y,U),times(2,a,x,hq,DU)));
  const N=times(-2,plus(times(Y,F),times(a,DDU),times(-1,a,x,hq,DU)));
  const amount=times(3,b,plus(X,Y)),tangent=times(b,plus(times(3,X),Y));
  for(const p of [plus(F,times(wide?-100:-65,frac(1,10000),q2)),plus(times(wide?13:12,frac(1,10),q2),times(-2,b,X)),U,plus(times(wide?120:77,q2,frac(1,100)),times(-6,a,U)),amount,tangent,
   ...[amount,tangent].map(r=>plus(times(wide?23:21,frac(1,10),q2),neg(r))),plus(overE(N),times(-1,frac(1,1000000),q4)),plus(rho,times(-19,frac(1,10),q4)),plus(rho,neg(N)),plus(times(2,rho),neg(N),times(-3,q4))])prove(p,3,false);
  const probe=p=>val(p,27,100)/val(q2,27,100);
  const d1=Math.sqrt(val(a)*.16)*Math.abs(val(J(Y,2),4,25))/val(q,4,25)**3/val(m);
  const d2=val(a)*Math.abs(val(J(Y,2)))/1e9/val(m);
  fmt(K,ratio,L/K,12*(ratio-2)*val(a)*(1000/K)**2,probe(F),probe(times(2,b,X)),val(amount)/1e6,d1,d2);
 }
}
const f15=P([1745,134,93,92,-35,181,...Array(14).fill(0),-210],1000);
const III=P([1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102],1000000);
// Test transfer without solving for a: log J >= -integral of positive Q/2.
function logTest(p){const q=overE(plus(p,-2)),n=q.c.length-1;
 let upper=0n;for(let i=0;i<64;i++){
  let poly=P([0]);for(let j=n;j>=0;j--)poly=plus(P([q.c[j]]),times(P([i,1],64),poly));
  const sc=64n**BigInt(n)/poly.d;
  upper+=controls(poly).reduce((a,b)=>a>b?a:b,0n)*sc;
 }
 let den=128n*q.d*64n**BigInt(n);for(let j=2;j<=n;j++)den*=BigInt(j);
 const floor=p===III?3:4;ok(5n*upper<BigInt(5-floor)*den);return floor;
}
for(const [p,a,b,c100,point] of [
 ...[[1,1,8000],[40000,40001,3000],[80000,80003,200],[10000000,10000383,20]].map(([n,d,c])=>[f15,frac(20632*n,100000*d),frac(47454*n,100000*d),c,678486463]),
 [III,frac(20431,100000),frac(47254,100000),600,877907208],
 [III,frac(20430778,100000000),frac(47253815,100000000),7.5,877907208]]){
 const g=times(E,p),gp=diff(g),rho=times(3,plus(x,times(-1,b,sq(x)),times(a,g,plus(g,times(-6,x),times(-4,x,gp)))));
 const w=times(frac(-1,3),diff(rho)),V=plus(rho,neg(times(g,w))),Vp=diff(V),wp=diff(w);
 const floor=logTest(p),limit=p===III?(c100===600?247980:247975):248422;
 for(const v of [plus(p,-1),w,plus(V,-1),plus(-1,neg(gp)),plus(3,gp),
   plus(times(3,floor,200000000,p,w),-20*c100),
   plus(frac(limit,100000),times(-6,a,plus(g,times(2,x))))])prove(v,10);
 // Evaluate exact polynomial jets at n/2^30 before the floating division.
 const at=v=>{let z=0n,t=1n;for(let j=v.c.length-1;j>=0;j--){z=z*BigInt(point)+v.c[j]*t;t<<=30n}let den=v.d*(t>>30n);return Number((z<<100n)/den)/2**100};
 const y=point/2**30,curv=2*y*at(g)/at(w)*(at(diff(Vp))+at(Vp)*(1/y+at(gp)/at(g)-at(wp)/at(w))/2);
 const d2=2*val(a)*val(g)*Math.abs(val(gp)),d1=Math.sqrt(val(a))*Math.abs(val(g,1,4)*val(gp,1,4))/val(g);
 fmt(c100/100,3*val(b)*val(g),1-4*val(a)-2*val(b),d1,d2,curv);
 if(c100===20||c100===7.5)fmt(...(p===III?[360*Math.PI*val(b)]:[515800,825280].map(n=>360*Math.PI*val(a)/n)).map(z=>z*curv));
}
for(const [cnt,k,q,u] of [[6,680,-820,2044287/98150000],[10,616,-1080,.03282]]){
 const rate=360*Math.PI*u/cnt;fmt(rate,6*(1-2*q/1000+(1000/k)**2)*rate);
}
const r=Math.sqrt(5/9-Math.SQRT2/10),b1=2/Math.sqrt(3)*(Math.SQRT2/3-9/40);
fmt(r,b1,b1*b1/(2*(1-r)),3/(16*Math.sqrt(3)),6/60,24/3600);
console.log('copies',Math.ceil(360*Math.PI*3600));
// Sample the outgoing arm in alpha units, integrating the sqrt-rate oscillator.
function orbit(K,step){let a=1e-4,b=a/2,m=0,d1=0,d2=0,A=0,F=1;
 const rhs=(u,v)=>[v,u*(1-K*K*u**4)/4-3*u*u*v];
 for(let i=0;i<Math.ceil(65/step);i++){
  const U=a*a,S=2*a*b,T=2*b*b+2*a*rhs(a,b)[1],Z=(1-2*K*K*U*U-6*S)*S-3*U*T;
  m=Math.max(m,Math.abs(S));d1=Math.max(d1,Math.abs(T));d2=Math.max(d2,Math.abs(Z));
  A=Math.max(A,6*Math.abs(S+2*U*U),3*K*K*Math.abs(S+U*U),K*K*Math.abs(S+3*U*U));
  F=Math.min(F,1-2*S-(4+2*K*K)*U*U);
  const stage=([x,y],r)=>rhs(a+r*step*x,b+r*step*y),k=rhs(a,b),l=stage(k,.5),n=stage(l,.5),o=stage(n,1);
  const inc=j=>step*(k[j]+2*l[j]+2*n[j]+o[j])/6;
  a+=inc(0);b+=inc(1);
 }
 fmt(K,step,m,d1/m,d2/m,A,F);
}
for(const K of [1,1.5,10])for(const s of [.004,.002])orbit(K,s);
// Separate quadrature of the signed total on monotone arms; past scale 1.
for(const K of [1,1.5])for(const dt of [.01,.005]){
 let y=[1e-4,5e-5,1,0];
 function slope([a,b,v]){return [b,a*(1-K*K*a**4)/4-3*a*a*b,-a*a*v,4*a*b*v]}
 const add=(s,k)=>y.map((a,j)=>a+s*k[j]);
 for(let i=0;i<65/dt;i++){
  const k=slope(y),l=slope(add(dt/2,k)),m=slope(add(dt/2,l)),n=slope(add(dt,m));
  y=y.map((a,j)=>a+dt*(k[j]+2*l[j]+2*m[j]+n[j])/6);
 }
 fmt(K,dt,y[3]);
}
```

Observed output:

```text
tensor jets 1080
global -12 12
global 246 -252
680.0000000 10.0000000 0.9996726 5.4622837 0.0392569 1.1982575 2.0837520 0.3482187 0.4008207
680.0000000 14.0000000 0.9996726 5.6460208 0.0076763 1.1559928 2.0102544 0.2890617 0.2762022
760.0000000 14.0000000 0.9992958 5.5570637 0.0278563 1.1331465 1.9809569 0.3259564 0.3022673
760.0000000 20.0000000 0.9992958 5.6729917 0.0078739 1.1017005 1.9259832 0.2689040 0.2057153
821.0000000 20.0000000 0.9998287 5.6368084 0.0227458 1.0855424 1.8743904 0.2941651 0.2138973
821.0000000 28.0000000 0.9998287 5.7304526 0.0065940 1.0696203 1.8468979 0.2467849 0.1505429
616.0000000 7.0000000 0.9998153 5.1895345 0.0898627 1.2676336 2.1779352 0.3814572 0.5917676
616.0000000 8.5000000 0.9998153 5.3629933 0.0605588 1.2236301 2.1023322 0.3401054 0.4704210
615.0000000 8.5000000 0.9976451 5.5144953 0.0333236 1.2609307 2.1397081 0.3346461 0.4549243
615.0000000 10.0000000 0.9976451 5.6144359 0.0162692 1.2271454 2.0823768 0.3043670 0.3763248
80.0000000 2.4842169 -0.7743600 0.5705242 1.1600115 -17565.1256189
30.0000000 2.4841548 -0.7743156 0.5705171 1.1599825 -50306.5721515
2.0000000 2.4841237 -0.7742935 0.5705135 1.1599680 -739300.5276843
0.2000000 2.4841218 -0.7742920 0.5705133 1.1599671 -5987301.8884644
-2708.4878273 -1692.8048921
6.0000000 2.4797590 -0.7623200 0.5653150 1.1443038 -200889.7727208
0.0750000 2.4797493 -0.7623074 0.5653119 1.1442914 -22840382.4426029
-12206541210.1456509
3.9260216 113.1313694
3.7118546 129.0690147
0.6435326 0.2845234 0.1135498 0.1082532 0.1000000 0.0066667
copies 4071505
1.0000000 0.0040000 0.1793642 0.3696778 0.3825315 11.9999997 -4.9999999
1.0000000 0.0020000 0.1793642 0.3696780 0.3825324 11.9999997 -4.9999999
1.5000000 0.0040000 0.1666666 0.3849002 0.4999998 5.3333333 -2.7777778
1.5000000 0.0020000 0.1666666 0.3849002 0.4999998 5.3333333 -2.7777778
10.0000000 0.0040000 0.0651817 1.4118989 1.9219949 22.9077027 -3.4995933
10.0000000 0.0020000 0.0651817 1.4119071 1.9219948 22.9077027 -3.4995944
1.0000000 0.0100000 0.8796302
1.0000000 0.0050000 0.8796302
1.5000000 0.0100000 0.8000000
1.5000000 0.0050000 0.8000000
```
