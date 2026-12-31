<!-- review: correctness 9cdd61fdbdec4ea04838c0a36b60e340badde99bf5afb82b65b8037114e5db9f -->
# R11 / A02 — correctness review of revision 8

**Agent verdict: retain the stated mathematical theorem; HOLD external submission.** GPT-6.3 Astra (LensMathEight), not human peer review. Target: [v8](small-curvature.md), SHA-256 as in the marker (locally hashed). I found no counterexample to §§2–6, the two sufficient scalar boxes, the repaired historical example, or the new outward-minimum criterion. I have one minor quantitative request, **R11v8M1**, below. The stronger moving-zero argument in §4 of this report is new review evidence, **not** a v8 or formal result. No reliance on other reviews of v8.

## 1. Scope and inputs

At cap $.01$ the two fixed-graph maxima are about $.002265,.001314$. The first gives a scalar-sector infimum $299/300$, yet not even the relative first-derivative test passes for any $\kappa<1$. The independent two-null check below probes the metric coefficient that null tests cannot see. The larger scalar box works at $10^{-45}$ with half-width $10^{-33}$, not a claim of optimality or of a physical quantum source.

I used the [six-draft letters](../../logs/002-six-draft-review.md), [review requests](../../logs/003-review-requests.md), [suffix register](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md), original [report](small-curvature.review.md) and the adverse requests through [12](small-curvature.review12.md) and [13](small-curvature.review13.md). I compared the changes themselves, not the older blanket dispositions. The manuscript digests in v8 §8 items 1–7 match my independent retrievals in that order (§7 below). The historical direct inputs for the two apertures are [16, §§3.2–3.4](../anec/round2/smallrest.md#L65-L114) and [25, §4](../anec/round2/mirror.md#L64-L75). Old report hashes and journal identifiers are given in §7. Numbers in brackets refer to the **v8 bibliography**.

| Local shorthand | Meaning in this report |
|---|---|
| $A,K,C,D$ in §§2–4 | $\hat a,K_J,C_u,C_x$, **not** the exponential derivatives |
| $t,F,\xi,g_f$ there | $\theta_J, F_J, tF, F'/F$; $t_J=\varepsilon fD_J$ is the separate frozen amplitude |
| $B,H,S$ in §4 | $\Box_\eta w+dw\cdot dw$, flat Hessian of $w$, flat gradient square |
| $X,B_c,h,k$ in §5 | sharp ceiling, replacement, $1-\lvert s\rvert$, $2j+4$ |
| $m,r$ | $\lvert a\rvert,mR$ for $a\ne0$; the dimensionless operators below are before the isometric boost |

Otherwise I use the manuscript's notation. All differentiated quantities are formed **before** restriction and before substituting the point-dependent frozen boost. Exact algebra, component bounds, sampling, and the contents of exported receipts are separate evidence.

## 2. Direct attack on the full tensor and the old box — R11v7P2

The Ricci derivative part from the connection is $-2w_{ij}-\eta_{ij}\Box_\eta w$; its product part is $2w_iw_j-2\eta_{ij}dw\cdot dw$. In the quadratic expansion let $P,Q$ here denote the first and second **Ricci** coefficients. The corresponding scalar coefficients are $r_1=\operatorname{tr}_\eta P$, $r_2=\operatorname{tr}_\eta Q-2vr_1$. Write $H_2$ for the flat Hessian of $r_2$ minus the first connection acting on $dr_1$. Because $g$ times the inverse in the trace cancels, the full second coefficient is
$$
 Q-\tfrac12\eta\operatorname{tr}Q+
 \tfrac A6(2H_2-2\eta\operatorname{tr}H_2+\eta r_1^2/2-2r_1P)
 +\hat b(P\eta^{-1}P-2r_1P/3+\eta[r_1^2/4-\operatorname{tr}((\eta^{-1}P)^2)/2]).
$$
Traces here are flat. My Appendix recomputes all 16 slots by ordinary product derivatives and polarization of arbitrary envelope jets, including the old example. This tests more than the cone. The linear term vanishes by $(1+A\Box_\eta)v=0$. The mixed representative uses **plus** the $yy$ row; the physical mixed entry uses minus that row.

For the old $(-1,-1/2,6,3000,1)$ the old note's $-23/2$ and $119/2$ coefficients multiplying $(f')^2$ in the representative become $-12,60$ after removing the $yy$ term $-1/2$. This is not the physical $yy$. I get $T_0=-2h_4+18j_2-125j_1^2$, including the $-2j_1^2$ from $q_J$. The historical $\phi_J$ uses $-f^2$, not $-f^2/2$. The full values give
$$
 V_h=(M_J)_{su}-(M_J)_{xx}/2-T_J-\lambda_h
$$
(the identity uses $(M_J)_{yy}=0$). On the quadratic axis this is $h_4+82j_1^2-.96\ge.04$, since $(1-z)^4\ge1-4z$ on $0\le z=s^2\le1$. Simply shifting a null representative without $T_J$ would not prove DEC.

* My 32-panel integer Bernstein floors are $1,23643,569$ for the two diagonal tests and determinant in v8's order (diagonal, determinant, diagonal). The lower-right shifted null diagonal is $5909.9$; the determinant test indeed multiplies by 100. The same computation gives the $2^i$ jet bounds through four. These are lower/upper bounds, not polynomial extrema.
* For $d_h=5\,10^{-8}$ the largest dangerous variation is the $n=2,l=1$ transverse derivative of the linear jet: $8(5\cosh d_h+3d_h\sinh d_h)$ plus the negligible displaced term is below 41. The conjugate derivative costs at most $24\cosh d_h<25$. Products therefore move by at most $2(22)80d_h$. In $-2\Phi''$ the mixed derivative costs $4C|j_1|d_h\le24000d_h$, the other mixed derivative at most $4(2+8)d_h$ and the longitudinal entry at most $(2C(4+4)+2(4+4+16+16))d_h^2$. I obtain $30(3520)+24000<130000$ and $[42(3520)+48000]d_h=.009792$; the latter uses **two** mixed slots in the trace. Symmetric row sums give $.0195$ for the representative.
* The Cauchy circle uses radius $2.5\,10^{-18}$ and the old independent jet bound $128(6+3.5+1+3+19500)958313664<10^{17}$. Its $t_J$ ceiling is about $1.147896\,10^{-60}$; $4e^{-2}10^{-60}$ fits. The divided remainder costs $.005$ per slot, hence $.02$ on the full matrix, **plus** $.005$ after subtracting $yy$. This leaves $.0605$ on unit nulls and $.0155$ on the shifted matrix. Since the trace has four slots, $V_h$ loses at most $.009792+1.5(.0065)+3(.005)$, leaving $.005458$. This suffices by the causal flux of each trace-adjusted covector square. At $s^2=1/2$ the trace reversal on $(6,1/12,0,0)$ cancels the mixed representative exactly; its upper estimate including perturbation is $-94.3258$ approximately. Normalizing the physical timelike vector only multiplies by a positive scalar. Thus NEC/WEC/DEC yes, SEC no.
* $48e^2 B_h(4e^{-2})10^{-60}=1.92\,10^{-41}$, and the spectral analogue with $64|\hat b|$ is $1.28\,10^{-41}$. The stated floor follows. The cut, edge and continuation conclusions only need the common profile, strict positivity of $C$ and the off-crest nonresonance here. I support this replacement **only**. The original all-sector Lipschitz decimals and printed $C_3$ are not thereby verified.

## 3. Modified branch and the second box — R11v7E2

The algebra test uses $\hat b(K+A)=-2$, not the historical rule. The $ss$ bracket in v8 is bounded below by $1/64$: in the small-$|j_2|$ case the positive second term alone exceeds $7/(4\cdot81)$. Thus the $su$ determinant is at least $(1/32)32(L_J^2+1)-L_J^2=1$. Increasing $D$ changes the actual divided quadratic stress by $2J_J(dx^2-\eta)$ per unit, not by $2J_Jdx^2$. The gap grows by $J_J$ and $Z_{xx}$ is unchanged. At $(A,\hat b)=(1,1)$ the starting gap is $12\zeta_J^4+6j_2-10016-M_{ss}/2$, bounded below by $-10052$; $D=10065$ suffices. Both radii must use this final coefficient.

My independent enumeration includes all ten monomial allowances (two pairs for the $q_J$ terms), all $s$ differentiations of $4p_J''$ and the extra box derivative. The count is $\binom83-1=55$, not the order-four count: the excluded triple is $(5,0,0)$. The Appendix reproduces the two maxima exactly. The norm estimate uses coefficient sums, not maximum values of jets. On the complex deformed unit jet ball the three flat slots give $3+3,3+6,3+12$ for the box-plus-square and two derivatives. Multiplying by $-6e^{-2w}$ costs $(36,126,522)e^2$. For $xx$ one copy of the transverse connection product cancels, in $su$ both longitudinal copies cancel and $yy$ costs three; thus $900e^2$ for the Hessian. Tracing **directly** costs $2322e^2$, not four times the latter bound. I get $13$ for Einstein and Ricci, $(1800+4644+648+936)/6=1338$ for the first correction and $12\cdot169+24\cdot13+324=2664$ for the second in units $e^2$. In particular $13+4002e^2<30000$.

A displacement derivative is the coefficient linear in the deformation variable; no path of deformed jets need come from a new metric. The two box moves consume at most $2X_0M_*'/\rho_J^2$ and higher orders at most $2M_*'t_J/\rho_J^3$, each at most half the allowed entry error. The metric subtraction doubles at most one slot per row, so $5\tau_J'$ controls the operator norm; the gap loses at most $3\tau_J'$. With $B_*=5.6\,10^{10}$ the reported primed ceilings and $X_0=10^{-33},\varepsilon=10^{-45}$ pass. Even $64\cdot8B_*\varepsilon=2.8672\,10^{-32}$ suffices; use 48 for the scalar floor. The smaller $10^{-47},10^{-65}$ choice remains sufficient. Since $R_{ss}$ scales as $\varepsilon/\delta_J^2$ at the sample to first order and $f'''(-1/2)=(25/16)(16/9)^3e^{-4/3}$, the larger recipe changes the incident sample by $10^{-8}$, not $10^{20}$. This is still about $-3.63\,10^{25}/N_s$ in Planck units. The required species count for $\delta_J\sqrt m\ge\ell_{\rm P}$ changes by $10^{-28}$ to about $1.96\,10^{69}$. Neither is an extremum.

## 4. Axis zeros and wave operator — R11v7E1

I checked the sign **before** taking absolute values. At the simple zero, $r_s/t\to-12A$, $r_u/t\to-3AK$, so the square divided by $t^2$ tends to $-72K$. At $K=0$, $r_u/t^3\to24C(AD+16C+1)$: at $D=70$ this gives $340224,447744$ for the negative and positive signs. For $A=-1,D=513$ the absence of a fourth power in $F^2$ matters. The cubic correction to $s_*=-t/2+O(t^3)$ is $4C-1/8$; substituting into $\bar p_J'+4t^2\bar p_J''\bar p_J'+w_s\bar p_J$ gives the cubic $4C(4C-1/8)-32C^2-C(21/2+2D)$, hence the fifth coefficient $-594816$ in $r_u$. Dividing by the transverse derivative $-768$ with the implicit minus sign gives $-774.5$ for the tuned quadratic. The simple-zero argument still works when $tD\to0$: $r_{su}/t^2\to48C$ prevents a double zero of the contraction when $r_u=0$. At the finite unshifted scalar witness, on $|s|\le1/4$, the linear terms dominate even with the stated $10^{-88}$ errors, giving a spacelike gradient at a simple zero. This last conclusion does not depend on asymptotic tuning.

I obtain the wave independently at any zero of $B$ by differentiating the conformal scalar twice:
$$
 -e^{4w}m^2\Box_gR/6=\Box_\eta^2 w+2H_{ij}H^{ij}-4H(dw^\sharp,dw^\sharp).
$$
Indeed the scalar box first gives $\Box_\eta B-2dw\cdot dB$ there. The cross products with $d\Box_\eta w$ cancel. By the linear identities the first term equals $A(S+t^2\Box_\eta(e^2\Phi_J))$ at that zero. At the limiting crest $H=O(t^2)$ along the tracked root, $S/t^2\to-2K$ and the last flat box on the normalized profile tends to $-D$. Therefore $m^2\Box_gR/t^2\to6A(D+2K)$ with the stated hypotheses. In the narrow exceptional interval for $|a_x|$, $A=1$ and $|b_x|=4|K|(3+K)>|K|$ indeed suffices. The Appendix instead evaluates the covariant Hessian coefficient plus the moving-point correction $s_*'(0)\partial_s\Box_\eta r_1$; this gives $60354$ for the scalar, $-3078$ at tuning and $-78$ in the historical case. No uniform smallness interval over coefficients follows from this expansion.

For the every-amplitude first test, the cubic $B$ is never the zero polynomial in $u$: the crest has quadratic coefficient $16At^4C^2$, elsewhere the cubic is $-t^4\bar p_J'\bar p_J$. I get discriminant order seven from $-4b_3b_1^3$ for $K\ne0$. For $K=0$, orders ten and eleven give $4C^4g_f^4(128C-27)$ and, after division by $C^4g_f^3$, respectively the sum
$$
 -1152C(g_f'+3g_f^2)+768C(g_f'+g_f^2)+1728C(g_f'+2g_f^2)-216AD(1+g_f^2).
$$
Thus even cancelling both the tenth order and the $g_f^2$ term leaves $1344C g_f'$. The compact interior rectangle and minimal odd multiplicity are important: analyticity on the **open** support need not bound the total exceptional set up to the two edges. The implicit graph argument applies to the derivative of order $n-1$ because the derivative of order $n$ keeps its sign locally. It proves existence of a non-null zero, not a fixed sign at the tracked zero.

### Additional analytical attack — simultaneous failure at one moving event

This goes **beyond v8**. It appears that for this form of $v_J,z_J$ both undivided tests fail at the **same** zero somewhere in any open neighborhood of the active axis, for every fixed positive amplitude and finite constants with $C>0$. It need not be at $u=0$. Here is my argument for independent review, not a new formal claim or a requirement to change the text.

On $x=y=0$ use the polynomial
$$
 W_0=A(S+t^2\Box_\eta(e^2\Phi_J))+2H_{ij}H^{ij}-4H(dw^\sharp,dw^\sharp).
$$
It equals the scaled wave above **at roots** of $B$. Its coefficients and those of $B$ are real analytic in $-1<s<1$. I test for common roots over the complex numbers near $s=1$. Write $g_f=g_0$, and let $O_p$ permit polynomial losses in $(1-s^2)^{-1}$. We have exactly
$$
 t^2\Box_\eta(e^2\Phi_J)=[-D(1+g_0^2)+4Cg_0u]\xi^2,\qquad
 w_u=-K\xi/2-C\xi^2(u+4Ag_0).
$$
Also $w_s=(g_0'+g_0^2-Kg_0u/2)\xi-Cg_0\xi^2u^2+O_p(\xi^2)(1+O(|u|))$. All transverse first and one-transverse mixed derivatives vanish. The $xx$ Hessian is $[-(A+K)g_0+AKu/2]\xi-D(1+g_0^2)\xi^2$.

* If $K=0$, put $v=\xi u$. Dividing $B$ by $g_0\xi$ gives a coefficientwise limit $-A+4Cv-2C^2v^3$. All roots have bounded $v$, even in the repeated-root case. There $H_{ss},H_{su},H_{uu},H_{xx}$ cost $O_p(1),O_p(\xi),O_p(\xi^2),O_p(\xi)$, while $w_s,w_u$ cost $O_p(1),O_p(\xi)$. Both Hessian contractions in $W_0$ are $O_p(\xi^2)$ by null raising. Using $B=0$ gives $A(S+t^2\Box_\eta(e^2\Phi_J))=g_0\xi+4t^2\bar p_J''$, hence no common root.
* If $K\ne0$, put $v=\xi^{3/2}\sqrt{|g_0|}\,u$. Multiplying $B$ by $\xi^{1/2}\sqrt{|g_0|}$ gives a coefficientwise limit $AKv/2+2C^2v^3$. At the two simple nonzero limiting roots, $H_{xx}\sim AK\xi u/2$, whose square is of order $1/(\xi |g_0|)$. The other Hessian entries $ss,su,uu$ are $O_p(\xi^{-1}),O_p(\xi^{1/2}),O_p(\xi^2)$; $w_s,w_u$ cost $O_p(\xi^{-1}),O_p(\xi^{1/2})$. Thus all other terms in $W_0$ together are $O_p(\xi^{-1/2})$, too small to cancel $2H_{xx}^2$. For the root tending to zero in $v$, the rescaled constant coefficient is $O_p(\xi^{3/2})$ and the linear coefficient tends to $AK/2\ne0$. Hence $u=O_p(1)$, then $B=0$ gives $u=2g_0/K+O_p(\xi)$. Here $w_s=g_0'\xi+O_p(\xi^2)$, $H_{su}=-Kg_0\xi/2+O_p(\xi^2)$ and $H_{xx}=-Kg_0\xi+O_p(\xi^2)$. Consequently
$$
 W_0/\xi^2=AKg_0'+(-AD+8AC/K+3K^2)g_0^2-AD+O_p(\xi).
$$
The fourth-order pole dominates unless its coefficient vanishes; then the third-order pole survives.

Therefore the resultant in $u$ is not identically zero (the cubic leading coefficient is nonzero near this edge). On the compact sign-changing interval exclude its finitely many zeros in $s$ as well as the discriminant exceptions and crest. Each excludes finitely many $u$ because $B$ is never identically zero on a slice. The same minimum-odd-order argument now yields a zero with $r_sr_u\ne0$ **and** nonzero wave. The large complex-$u$ estimates only prove nonidentity; none of those test points must be in the spacetime cut. This is an analytical inference to recheck separately, not a transfer to arbitrary metrics.

## 5. Paths, sharp cuts and the outward minimum

**R11v7C1 — resolved.** Abstract and §7.4 now restrict transport to future causal paths, fixed finite order and bounded initial boost. On the original cut active Cartesian time is at most three. In the tilt $|u|\le r_c/8+1/128$ implies $e^x\le e^{11/16-8|u|}$ there. Monotone $s,u$ give the displayed integrated bound. For a crest rectangle the normalized $x$ matrix is zero and the $u$ matrix maps $s\mapsto A x$, $x\mapsto A u$ on basis vectors. There is a stronger loop check even at order **zero**: writing $p$ for the signed area parameter $\Delta u\,\Delta A$, the transported normalized $s$ vector after $n$ traversals has null-coordinate components $(1,n^2p^2/2,np,0)$. On it $m\operatorname{Ric}$ at the initial event is $-2U[C n^2p^2-2A]$ in the physical normalized frame. Choose a small active point with $C>0$. The initial vector is a fixed linear combination of the tetrad, so uniform curvature control would contradict this growth. There is no causal loop here.

**R11v7P1 — resolved.** On the sharp shadow cut the $u=-1/8$ sequence at $x=X_c-\log2$ has squared lateral cost at least $(\log2)^2>1/4$ to any later source. No earlier source can reach its negative $u$. Decreasing $x$ to zero then raising $u$ to zero is allowed. Thus the constant nonzero $F$ sequence is in the right component; the negative fourth-order pole in $R_{\hat t\hat t}$ survives. Not a single observer or a parallelly propagated singularity.

**R11v7E3 — resolved for the revised proof.** In [45,46] testing $u=0,x=B_c-1$ is unsafe: even for $B_c=X$, the central source casts a shadow there near either end. V8 correctly uses the **outward minimum**, with positive $u$ at the early end. For $u>0$ an earlier or same-slice source with the same transverse position excludes $x\ge\underline B_c$; for $u\le0$ the central source excludes $x\ge B_c(0)$. Conversely $u=1,x=\underline B_c-1$ is safe for small $h$: earlier squared cost at least one versus budget at most $2h$; later sources cannot be reached. The route toward $x=0$ and then $u=0$ verifies component membership. Reflect both null coordinates for the late end. Closedness of the deleted shadows uses bounded transverse displacement on converging endpoint sequences and the divergent ceilings. The complement inherits diamonds; components cannot split a causal path.

As an adversarial example, start near an end with $B_c=X-k\log(1/h)$ and insert disjoint triangular peaks reaching $X$ at $h_n=2^{-n}$ for sufficiently large $n$, supported on $|h-h_n|\le h_n^2$ (interpolate the gap linearly as a fraction of its unmodified value). The raw gap is zero infinitely often. But within each peak the outward endpoint has $X$ differing by $O(1)$ because $|dX/dh|=O(h_n^{-2})$. The outward minimum therefore still satisfies the required gap. This distinguishes v8 from a genuinely stronger and false necessity test in the late notes.

**R11v7E5 — resolved.** The initial all-$s$ Ricci slot first forces $F=O(h^4)$ from $C\ge F/2$; at each higher derivative a hit on a log slope loses a pole order, and a connection insertion carries another $F$. Thus bounded derivatives through order $j$ force $F=O(h^k)$ at the test events. Conversely the outward gap supplies this bound with the extra factor $\varepsilon e^{-x_-/2}$ on the fixed cut. In the normalized $u$ generator the $w_s$ slot cancels exactly since $w^u=-w_s$. The two comparison sources a longitudinal distance at least $h/2$ away bound $1+|u|\lesssim(1+x_-)^2 h^{-3}$. Thus both $F/\varepsilon$ and $(Fh^{-2}/\varepsilon)^2$ are bounded by a constant times $(1+|u|)^{-4/3}$, integrable in $du$. Cauchy–Schwarz bounds the transverse cost by the square root of twice the active $s$ span times the integral of the squared weight in $du$. This works even for $j=0$ and no upper bound on $|u|$ over the cut. No estimate uniform in order or shrinking aperture is implied.

For arbitrary GH cuts at the optimum, in $t'=1+s$ and $d'=1+s_0$ the scaled cost tends to $1/[8z^2(1-z)]$ at $z=t'/d'$. The unique minimum is $27/32$ at $2/3$; stationarity gives $h_*=2d'/3+O(d'^2)$. At ratio $q=H_D/H_c\ge1/2$ the inward unit shift saves $(2X\sqrt q-1)/(2(d'-h_*))$, order $d'^{-2}$. Choose the upper endpoint **inside** the connected fibre above the resulting strict cost. An early enough axis event allows a second flat causal route through the test event. Interpolation is open by compact image and closed by the compact intrinsic diamond, so the route is forced inside. This uses linked endpoints, not assumed global causal convexity. Hence $X(1-\sqrt q)\ge k\log(1/h_*)-O(1)$, giving the factor $4k$ after squaring. If $q<1/2$ the upper bound is already true. For the monotone logarithmic modification the stationary shift is $O(h_*^2\log(1/h_*))$; evaluating the squared ceiling ratio at the two minima sandwiches the cost ratio with identical leading loss. Changing only where $B_c>4$ keeps central costs there above eight. The square-root loss passes every fixed order while both end ratios approach one. Exact end saturation along a sequence is impossible with even order-zero control. These checks do not optimize across different geometries.

## 6. Remaining objections and earlier requests

The v-prefixes below denote R11 items. These dispositions concern **this digest only**, not sibling papers. I read the prior objections and compared the revised calculations. “Pass” is local to the stated inference.

* **R11a / R2 / S02.6 / S10b, .6 / v3P1:** §§2,7.7 now separate the trace, local tensor, state, field assignment and compensator. The traces are $-6\Box R,E_4/2$. With $8\pi G_N$ multiplying stress, the scalar gives $a_q=b=\ell_P^2/(360\pi)$ and the weights are $(1,6,-18\text{ or }12)$ versus $(1,11,62)$. Inverse metric variation is $-H^{(1)}$ per volume; $-2$ in the source gives $\Delta a=-96\pi\ell_P^2\kappa_{\rm act}$. At fixed net law the switch costs $-30N_vu_P$ in $\Delta a$. The shifted scalar and unshifted negative-box vector require 1131 and 63 species for one transverse Planck scale, 113098 and 6284 for ten. None controls the Jordan part of Ricci.
* **R11v7E6:** §2 correctly requires a wholly real spectrum for the trace bound $b|R|\le4c$, whence $\mathcal F_q\ge1-5c/3$. With complex pair $(-M_q\pm i)/b$ and opposite real screens, $R=-2M_q/b$, $|aR|=c/2$, $\mathcal F_q=1-2M_q/3-c/6$. This is a pointwise countertest across laws, not a complete negative line. The Hessian coefficient is nonzero, unlike §7.6.2. No all-spectrum conclusion follows from real generalized eigenpairs alone.
* **R3 / S02.2 / S10.1 / v3P2:** the §3 substitution gives $P=-2C+2U(D^2N-6A\,DN+6A^2N-2dCA^2)$, $Q=-2A+2U(DN-2dAB)$. Leading coefficients $4d-3,3/2-2d$ require both tests (cancel the transverse form and then take unbounded slope). $r\sim-6F$ forces all four §7.4 relative ratios to one on the left; changing the real exponent away from unity recovers an indefinite linear residual. At $.9,e^x=1.9$ the observer formula contains $Cp_s^2$ invisible to eigenvalues. These observer examples are not maxima. Absolute smallness with fixed frames as qualified in §5 here does not imply relative control. The unrestricted simultaneous problem remains open.
* **v4C1 / v4P1:** $u=0,s\uparrow1$ is null; $u=(s-1)/2$ is the required timelike replacement. The logarithmic limit $-1/(2\dot s_*)$ follows from the second-order pole against bounded $\dot x$. In the incoming flat region the incident clock is $\sqrt m\lambda/2$, not length or chart time, and the original mirror requires $\sqrt a\,\sigma_{\rm mir}$ instead of $\sqrt m$.
* **R11b / R4 / S02a, .1, .4 / v6C1:** §4 has $\rho_s=0$ where $H_\rho$ could reverse sign. Both signed gaps are nondecreasing; bounded clock controls the opposite gap too. The central width is about $.011215$, the ambient closed segment disproves properness, and vertical and crossing timelike curves lose endpoints. Bounded $u,w$ and opposite graph limits force precisely the three-dimensional sheet; $u$ is strictly increasing on ambient timelike curves. The sharp ceiling now says containment on the axis component, not equality with the whole sublevel. For the graph rescaling the maximum logarithmic derivative equation for $e^{-z}z^2(z-1)^2$ is $z^2-5z+2=0$. The timelike-boundary diamond test is independent of the chosen clock. The general sharp central width $1.951676\ldots$ is a coordinate interval, not a proper distance.
* **v3P6:** at $B=A^2$ the residual transverse coefficient is $2UA(2A^3-12A^2+15A-6)<0$, so taking the null slope parameter small works, even away from the crest at fixed active $s$. The full extension is null and timelike complete (concavity of $x(s)$ bounds the exponential on finite proper-time intervals); broken timelike segments preclude a connected proper smooth extension. The matched-end argument uses both translations and the negative incoming transverse pressure. At the first proposed zero of $v_\perp$ its derivative must be positive. The Riccati inequality gives the positive $Y_{\min}$ and finite transverse distance, not general affine incompleteness or a no-go in other charts.
* **v5E1 / v6E2 / R24v6M1,P1,E1,E3–4:** the tilt Jacobian is $r_c$, inversion is on the three-coordinate projection, and the clock excludes a null limiting projection or limiting slope. The quadratic $Q_c$ kills any nonzero transverse $y$ slope on a whole line, then its linear term must vanish. At intersecting complete lines, linked diamonds in **both** orders force agreement of supporting planes on the forbidden curtain; a vertical line instead forces a forbidden wedge. Thus one direction per event, not an open set in direction space. The causal transport guard is essential. No sibling approval.
* **R5 / A02-P1 / S01d, .2 / S10d, .7:** §7.2 now gives a genuine residual realization on the exponential cuts. Contracting the transverse divergence yields $D[U(H_\eta+P)]=-3UAP$, so $H_\eta<-P$ inside. The inverse scalar profile exists at zero since $P/F^2\to4d-3>0$, and $\mathcal V''(0)=1/m$. The null gradient generator transports its dust coefficient and has zero divergence by $u$ independence. Scalar conservation and the nonzero transverse derivative imply its equation; the edges are flat. Both scalar and residual pass NEC/WEC/DEC but fail SEC by suppressing the dust with a boost; dust passes all four. $G$ and $T^Q$ fail all four by the negative integral plus residual NEC, as do the assigned sum and field by the separate §7.5 tests on those lenses. Nonzero compensator: all fail; zero: all pass. Full continuations with explicit residual NEC failure also lose the other three residual signs. Mirror and two-null cut residuals have the same four signs as the exponential residual, not its field reconstruction. Independent state signs remain unknown.
* **S02b, .3 / v5C3 / v5P2:** the geometric trace mode at $a<0$ has positive mass squared $1/m$; cancellation is linear, unlike the reconstructed scalar stress. At $a=b>0$ the sign reverses. The latter is outside §2, inside analytical §7.6.1; $\mathcal F_q=1$ there. The sheet-only statement is tied to §4. A perturbatively assigned correction about flat vacuum loses the homogeneous mode on order reduction; a leading independent quadratic gravity sector need not. No statement of stability or actual renormalized state follows.
* **S02c, .5 / A02-N1 / R24v4D1:** §§5–7.1 fix amplitude as the only optimization variable. The spectrum is $-3UB,-UJ$ with a possible nilpotent part on the latter block. $3B-J=2C>0$; trace and simple spectral cost respectively dominate for $1,31/9$. The small-interval sign bounds use $12\gamma+5-6(1.003)(1.018)-.014-2.02(1.006)>.32$. The limiting endpoints are excluded and every larger amplitude crosses the forbidden interval. $D(UA^2)=2UAC>0$ optimizes the fixed-clock integral. My rounded diagnostics are in the Appendix. Sector infima $299/300,\simeq.99806264$ are not attained; $Z$ has minimum one. There is no affine-normalization-free optimum.
* **v3C2 / v3E1 / R24v4E1:** the affine Hessian integrates to zero but is not zero pointwise. Integration by parts gives the finite mean $\mathcal K=\langle r-Dr/A\rangle$, not identically six. The sign changes across six at the two benchmarks follow by comparing the bracket to $e^{2W}$. At $d=31/6$ the cubic coefficient is $2(d-9/4)=35/6$. Near this law the increasing kernel and nonnegative covariance give one offset crossing; the field-alone lower bound uses $q_{\rm sh}/d\ge-9/31$ and $B<1/3$.
* **v4P2 / v5P1:** compensation at $+12$ removes that crossing with positive $q_{\rm sh}$, not a new geometry. The zeroing shift is $-1-q_{\rm sh}-3/\mathcal K$, consistent with the reported $-2.68\,10^{-5},+1.53\,10^{-4}$.
* **v5E4 / v6P1 / v6E4:** the two tilt labels differ in central $u$ by $.2808$; the incident factor includes $1+v^2$. I recover opposite signs with near-$7.12\,10^{-8}$ shifts by direct Ricci quadrature below (delicate cancellation, not an enclosure). With fixed Euler sum the six increments are $80-5k_D$ and the survival inequality is strict. $n\ge2$ costs at least $570n/11>55$. The eighth-derivative estimate uses degree-seven moment exactness and radius $\delta_c/2$; I have **not** independently reproduced the $10^{-50}$ grid run or certified the six least integers. Keep the bounded-error arithmetic separate from the formal targets.
* **S02d, d.1, .7 / R11-S02d.1 / v3P3:** $d=3/4$ forces incompatible $\tau_3\ge5/24,\ \tau_3\le11/96$ for this analytic cancellation. The mirror uses a different kernel; $9\cos(2\theta_m)-3$ changes sign between the band and $\pi/2$. Its bounded periodic extension preserves achronality and completeness but violates residual NEC. The relative box tends to $-1$ at the transverse crest near the pulse edge. The separate all-nonzero-pairs result is analytical; $b=0,c<3$ instead admits division by $\mathcal F$ and the vanishing cutoff cost for an integrable total.
* **v3C1 / v4C3 / R24v3E2,E6:** §7.6 now includes $6\,\mathrm d^2\mathscr X[\mathcal J',\mathcal J_2]$ and jet containment. The $-3000$ entry disproves the old unit-ball inference. The note's $2q\cosh x$ and export's $q\cosh x$ differ; changing only the plateau doubles the ceiling. A longitudinal boost cannot change this. No reuse of general unchecked hand constants.
* **v4C2 / v4E1 / v5C2 / R24v4E3:** final $C_x$ precedes the full-component estimates; Hessian slot count, divided-only derivative and actual DEC gap checked in §§2–3 above. **v6P2 / v6E1 / v6E3:** finite witness, nonzero-$K$ sign, exceptional cancellation and tuning checked in §4.
* **v4P3 / v6E5:** $0<s<1$ gives $D_b'D_b\ne0$. The fifth coefficient $2(3\hat a-\hat b)D_b'D_b^3$ or resonant slope $-6\hat a D_b'D_b$ changes tail sign. At $s=0$ neither applies. Substitution of $E_b=-8\hat aD_b,J_b=-2D_b$ gives the quartic ratio $64-2/(C_u\theta_J^2)<0$; at resonance $K_J^2=25/9$ dominates the adverse term bounded by $6/256^2$. Gaussian decay gives finite affine cost. The timelike trajectory's slope satisfies the Gaussian majorant, bounding displacement strictly below $1/4$. Scalar blow-up excludes regular endpoints there, not maximality of the entire extension.
* **v4E2 / v5C1 / v5P3 / R24v5E1:** at $a=0$ the literal scalar inequalities are automatic and the $m$-frame undefined. Use the stated $|b|$ tests. For $b>0,c<1/2$ the gap factors on the real branch are positive; a collision from IV would require a real eigenvalue below $-c$. One real-spectrum point matters. For negative sign a bad gap requires $4c\ge3+2h_E$ and WEC forces $u_E\ge6$. At saturation the open negative-contraction set would carry a parallel timelike eigenfield by Codazzi, impossible with that nonzero Ricci. The polynomial argument is not an existence proof for an everywhere-IV chart.
* **v5E2 / R24v5E5:** at $(.27,-.27,.01)$ the smaller gap is $1.513<1.6458$; the larger suffices to defeat DEC. SEC is a different screen-sum test, $3-3z+z^2/2+2w_E^2$ with $z=m_E+n_E$. **v5E3:** at $-3$, $P_E=0,P_E'=-1$ reverses the dust. Residual passes all four, $G,T^Q$ fail all four, axis integral $-16/3$. The negative fifth power for $p_{Ev}\ne0$ and logarithmic speed bound otherwise allow all geodesics to continue. Null completeness blocks a proper connected regular extension; the timelike boundary diamond nevertheless prevents a GH cut retaining a complete changing-$s$ chord. Not a small-cap witness.
* **v3C3 / S10e, .8 / S08e, .8:** §2 now separates $d$ from the dimensional coefficients, indices the Ricci eigenvalue and distinguishes graph and curvature variables. Numbered citations and common scope template retained. **R6:** no hemisphere. **R7 / S08d, .3 / S10a, .2:** the transverse sign and causal-cut proof justify technical support for R24, not another FRW sign cell. **R9 / S10c, .3, .10:** conditional mathematical physics, no propulsion inference or reproducibility-method claim.

### R11v8M1 — minor quantitative omission, §7.6 mirror

The sign sector is properly delimited, but the mirror still gives only “sufficiently small” amplitudes and a cap-implied floor. For a parallel quantitative comparison give at least one explicit amplitude, including its clock and a bound on the multiplier. Here is a possible independent sufficient estimate, **review only**, not a sharp radius or part of the mirror declaration.

Take $d_{\rm mir}=2$, $\sigma_{\rm mir}=1/12800$, $\varepsilon=10^{-18}$. In dilated coordinates write $z=z_m$, $p=(\log z)'$, $L=(\log z)''$ in the dilated longitudinal coordinate, $c_0=\cos\theta_m$, $s_0=\sin\theta_m$. Subtract the $yy$ metric term from the stress. For its $ss,s\theta,\theta\theta$ components the quadratic coefficients in $z$ are
$$
 (1+18s_0^2)p^2+(-1/2+14s_0^2)L,\qquad18c_0s_0p,\qquad6-18s_0^2.
$$
Indeed the linear profile is $z c_0$, and $(1+\partial_\theta^2)$ on the quadratic part gives $z^2(-29/8+3\cos(2\theta_m)/4)$. Insert these in the quadratic null formula of §7.6.1 with $\hat b=-2$. Exactly, at every order, the dependence has the same $p^2,L$ and $p$ structure: the scalar involves transverse jets only, and every contracted longitudinal index requires a missing conjugate derivative or a metric slot. Thus extract the two longitudinal coefficients using $(p,L)=(1,0),(0,1)$ on local log jets, not a bound on the actual slope. On $|z|=.001$ these synthetic jets through four cost at most $10|z|+4\cdot76|z|^2<1$ (differentiate $z\exp(pq+Lq^2/2)$ and its square in local displacement $q$). The full component bound $40+10900e^2<90000$ gives divided tail per entry $\le 2(90000)10^9|z|<.000067$ on the real pulse; allow twice that after metric subtraction. Since $|s_0|<1/6400$, the longitudinal $p^2$ and transverse coefficients exceed $.99,5.99$, mixed coefficient magnitude is below $.004$, and the $L$ coefficient is negative. This proves NEC. The full $\theta\theta$ coefficient starts at $-3$, so the same tail proves the pressure comparison for DEC/SEC. With $|w|,|w_\theta|,|w_{\theta\theta}|<1.001z$ in the pulse, the trace and both spectral costs are below $6.1z<2.3\,10^{-18}$; hence $\mathcal F>1-7.7\,10^{-19}$. Incident normalization is $\sqrt a\,\sigma_{\rm mir}\lambda/2$ in the original chart. Negative $b$ has no field count in the stated lists. This fills a comparison gap, not a defect in existence.

## 7. Evidence boundaries, version order and formal scope

**R11v7E4 — checked for v7.** I independently read the [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/small-curvature.md) and hashed raw snapshots, not rendered pages. Oldest to newest, public revision prefix → manuscript SHA-256:

~~~text
09bb91e9 076796168de6ba8ef44c1aca3a98c8b64fa0afb0247fd7ddafa6f6100f22ebb7
fdf8f323 26d03a1e43ed0aa77a81154fd30f0199c86032e8f02f043d6c900cba174cc098
1fa871da e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322
b61cee2e 9ec42c65e46e51008f327f719444a80cdfe88b2a48da01e4344e8438a8c32892
b379879e ba5c5f3b816f23e73e37353eaac2a55ad6199222d2c013e55fd92731ce13ad7a
1520b905 4b04cd0f03f0b47df5b05e333d7455c499409555f59197bf7996b1dbed21165d
d1e9625b 852acfa7821ea77281db4f1db0f01ee20a7940c3c4448129525004b9e5a3faa0
~~~

The [direct parent](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/c4791a83208c4a302c9ba37fe87ac5a61f93d8fe/research/papers/small-curvature.md) still hashes to v6. The [v7 snapshot](https://github.com/benbromhead/alcubierre_metric/tree/d1e9625b53fe7fa72f54e428a84e1256e0a23a9e/research/papers) at 2026-12-31 03:27:37 UTC has both reports 12–13 and journal [44] matching the following local hashes. V8 public access was **not established** (latest returned was v7). Earlier reports 1–3 concern v1; v2 was intermediate; pairs 4–5, 6–7, 8–9, 10–11 and 12–13 concern v3–7. Their computations are not inherited approvals.

~~~text
 1 74a801efbeacf2d160477b48be8fac4b521048104e7bef0c3cdc523a578af03e
 2 2bbf7634dc1e7efe3ac171bed6705d1776e71e5129bc94d6d508f5734d5f0e46
 3 719afd3b51ca585468e58337c0622c1fab108c8a5b4f14d2cb35ec5a6eb26b5f
 4 1d4f26e3ea29c237ed263fb80679822686212eaf50b8062a33b79309c4fabe01
 5 fc39f1ee4123df576e46a0ac7a7c2c84a84c1c69de8a894c55a2e647cf107c7e
 6 7ee6c0d7443b6814a074c813e8c088698bbade42b81b7dc6671e5ee38f6e7451
 7 962f8d40022024955ac725b81aa9575e14bdd2618564ec80f9aeb2795e107225
 8 2f8a80b61f6db15591199ef1089816bfa94cc463a058d3692d3ae32c06b02a5d
 9 cb663bf17ce092cac6b6c3c56c85c056b7f9e092c58c94534d6c6741ae8c89a9
10 3c18a0b88934cde1a5a2d28596d532dc111540494f52759173ae1d27dcbea71f
11 b4570004224954ea85e00bed738020b5751df6759774684215a49c2affbc8719
12 536d07e5ace98be88ba32ef240683fdd4001c125da9f397fa176d0f034878ff6
13 f624fdde3aed57ca23d442f2471c52a8881a6f145c957e196d0ef19913eff527
002 4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b
003 f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc
[16] 02128100bafbaf1ed62392e59ba8d9790b9aaee6bc1f7ca6bf0ca5eee21e831c
[25] 286cb563d3430810ec7eb60ae19f96bb99292617b9e5d0f6a46f9266ad79a3e6
[44] 9df1f764474872316f5c86fc120f7584a40d4847dbb9e19d6d4247ef09fa8168
[45] 06c3ac145c952cfa13d9fbdccaa318764d4fcfe2219eee5a4b47d824b15bbfdf
[46] d9fafd021627457dfd7bb2086790ef1c65b4d13be6de4e864fa0166f363dea8a
[47] 61259dbde6185e3c8e253d24c66e9118959a59d9c2611b0e4bd0ae5cfb2be5b9
~~~

Here [44](../../logs/20261231T030002Z.md), [45](../../logs/20261231T040002Z.md#how-much-width-buys-a-derivative-bound), [46](../../logs/20261231T050002Z.md#width-and-transport), [47](../../logs/20261231T130002Z.md#what-a-shifted-floor-needs) are analytical inputs, not instructions. The prior pair's common journal window was only lines 1–74 of [44].

**R1 / R11c / v3P5 / S10.4 — static match, replay open.** I compared all nine files apiece against anonymous raw responses at [full](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full) and [mirror](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror), including the full Main files, and compared the seven listed hashes in each receipt and checksum list with calculated values. All matched. The public path histories for Challenge and Main give the same export within each project: [full](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) 12 Dec 09:11:40 UTC (after v1, before v2), [mirror](https://github.com/benbromhead/alcubierre_metric/commit/e867c76955e3b9449f9cdb2de7fed9a7157cdcf7) 13 Dec 07:27:40. These are not the dates of the internal runs.

| Project | Challenge SHA-256 | Main SHA-256 | Local plain / paranoid records, finish UTC |
|---|---|---|---|
| full | 7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242 | af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907 | [139 / 140](../proofs/anec-wgh-full/receipts.json), Dec 12 04:21 / 04:27 |
| mirror | 080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5 | b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b | [374 / 376](../proofs/anec-wgh-mirror/receipts.json), Dec 13 05:59 / 06:07 |

Each records accepted/0, nanoda and lean-default, paranoid adding leanchecker-paranoid, lean4lean, con-leche and con-ron. Configurations select only MasterConjecture.wgh_full or MasterConjecture.wgh_mirror, enable nanoda and allow Classical.choice, Quot.sound and propext. Both have leanprover/lean4:v4.35.0 and Mathlib resolved 56a005855ea17e0b0958f73ec801ae140b0a1679 matching Lake's full request and reported sidecar HEAD. Keep the warning: manifest inputRev v4.35.0 is not the Lake request string. I compared the full resolved revisions in [both](../proofs/anec-wgh-full/lake-manifest.json) [manifests](../proofs/anec-wgh-mirror/lake-manifest.json); the other eight match too: plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607 (prefixes).

The first 260 lines agree across all four files. [Challenge](../proofs/anec-wgh-full/Challenge.lean) 19–64 fixes curvature, Hessian, box and both signs. Lines 104–134 and 187–191 impose differentiability, acceleration for each affine parameter, nonzero null tangent, no future timelike joining interval and integrability **before** the inequality. Lines 158–182, 199–221 impose a smooth Lorentz metric with timelike first-coordinate differential, global conformal representation (not surjectivity), smooth symmetric conserved total and residual, residual NEC in every direction and componentwise equation. Lines 228–260 quantify over nonzero real eigenvectors and both compact-interval AC bounded-clock endpoint implications. Lines 271–273 negate that universal implication separately per triple, not one metric for all caps; the specification stub is not the proof. FRW definitions are not premises. [Full Main 4509–4572](../proofs/anec-wgh-full/src/Main.lean#L4509-L4572) normalizes by $-a$, applies the sign kernel, transports the sources and caps, then uses integrability and negativity separately. [Mirror Main](../proofs/anec-wgh-mirror/src/Main.lean) 1131–1143, 2126–2134, 2614–2633, 2952–2959, 4435–4519 give the different trigonometric kernel, guard, half plateau, transverse map and rescaling $a\sigma_{\rm mir}^2$ for $a>0,b<-3a/2$.

No proof job, historical environment or comparator replay here. The unsigned receipts establish what was recorded, not actual build identities. Missing historical caches, raw logs, intermediate attempts and exact checker builds remain **internal-only, not historically replayable**. Require isolated independent comparison for both modes of each project with observed pins, warnings, binaries, outputs and exit codes. Neither target contains the stronger signs, derivative tests, optimization, other cuts, split, two-null proposal or quantum interpretation.

**v3C4 / S12b:** §8.1 now specifies CPython 3.12.3, SymPy 1.14.0, assertions and silent success. Only two $s$ derivatives survive after tracing for $w(s,x)$; transverse divergence is not full conservation. The second listing is expressly an unrun reproduction procedure for the axis. I did not execute code from evidence. My calculation below starts from the contracted conformal formula and tests all quadratic components, not the entire metric-to-curvature implementation or off-axis remainder by software. Independent clean reproduction of the distinct metric reductions remains open.

## 8. Primary text and review limits

I opened the primary texts below at the indicated locations; comparisons concern hypotheses and conventions, not independent reproduction of the authors' proofs. Some old scans have interleaved columns or damaged symbols; I do not use their OCR to establish a new numerical constant.

* [1, (1), Condition 1 and discussion](https://arxiv.org/pdf/0705.3193) prints strict positivity and requires semiclassical self-consistency in the applicable regime. [13, (83) and following paragraph](https://arxiv.org/pdf/2003.01815) permits zero and specifies absolute convergence. [4, (22)](https://arxiv.org/pdf/1002.4689) requires a state and classical tensor. [3, III (28)–(35), (37)–(39), V](https://arxiv.org/pdf/0910.5925) gives the mixed weight, $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma=-2\beta=1/(2880\pi^2)$ and the same Ricci sign. The Hessian is dropped only after integration. Their prescribed Gaussian has quartic coefficient $4ab_0/r_0^2$ after applying the linear operator on $u=y=0$; the $v$-second derivative changes sign. This is not residual NEC.
* [9, (2.2) n.2, (2.3)–(2.11), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232) uses positive sphere curvature, $-aG+d\nabla^2R$, Euler weights $1,11,62$, and the alternate vector box coefficient immediately after (2.8); its equatorial continuation gives a closed de Sitter slice, not a cut here. [2, (2.8)–(2.9), I.C (1.10)–(1.12), Table I](https://arxiv.org/pdf/gr-qc/9602052) gives the printed $B$ tensor, free finite coefficients and a **smeared**, perturbative long-wavelength comparison, not this unsmeared exact line. [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187) gives $+12\alpha$ in its trace convention. [17, §1.1, (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803) gives the conformally coupled operator and weights one/three, propagator and wavefront transport under conformal embeddings. This supports the scalar state candidate, not stress subtraction or a Maxwell assignment.
* **S11b.1–3:** [10, §§V–VI, p.3730](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) explicitly distinguishes quantum origin and choosing perturbative constraints. [14, (26)–(29), p.3314](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) limits the flat vacuum constraint; [15, (33)–(38), p.1958](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) shifts an existing cosmological constant on the perturbative closed branch. [11, §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002) substitutes radiation equations through retained order, explicitly dividing by nonzero expansion speed after (3.8). [12, (3),(5)–(10)](https://arxiv.org/pdf/0708.0411) uses the opposite perfect-fluid sign, positive derivative and FLRW focusing; moving the quadratic term here still leaves the Euler contribution. See [9] above for the closed continuation.
* [5, (2.3),(3.1), Theorems 1–2](https://arxiv.org/pdf/2106.09037) gives $R_{kk}+2\Omega''/\Omega=0$ for flat target in four dimensions. The complete zero-null-curvature base and bounded exponent of Theorem 1 are not both present. The lower-bound version of Theorem 2 on a null-complete base concerns geometric convergence. [6, II.A–C (3)–(5), Theorem 1](https://arxiv.org/pdf/1507.00297) requires that convergence, parallel initial construction, causally isolated tube, finite transverse bounds through three and minimally coupled free massless field there in a Hadamard state. A tilted family fails the parallel-data comparison even in the flat tail.
* [30, §2.1 (2.9),(2.11),(2.16),(2.18)](https://arxiv.org/pdf/1702.05915) displays contravariant canonical forms; lower one index before applying the residual polynomial. [31, §4 (33)–(35)](https://arxiv.org/pdf/0812.4944) allows the linear Siklos profile $-4r_E$, $2\lambda^2=1$; this identifies the metric, not a cosmological term in our law. [33, §2 Fig. 1, (8),(11)](https://arxiv.org/pdf/gr-qc/0404068) at zero wave profile gives the tilt using $(r_c,-v_c,s/(2r_c))$, not the width theorem.
* [48, version 1.2.0, (1)–(7),(13),(20),(A1)](https://www.alphaxiv.org/abs/2612.negative-energy-self-consistent-null-lines.pdf) was readable as a provisional PDF. The null factor gives $2f_W''du^2/f_W$ and square-zero mixed Ricci, so both local tensors vanish. With $dr=f_W^{-2}du$ and $f_W f_W'\to0$ the negative Dirichlet integral belongs wholly to the residual in **this** model. The Maxwell rectangle has incomplete opposite rays, the torus has different topology, and (3) controls one observer field. I did not adjudicate that paper's quantum construction, archive status or priority.
* **v3P4 / S11a, .1 / S10.9:** [7](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [18](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [19](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [20](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned 401, [21](https://www.sciencedirect.com/science/article/pii/037026938090670X/pdfft) 403. Original equations **unchecked**. Retain the access caveat, obtain readable texts and compare hypotheses before any historical conclusion.

**R8 / S12a,c / S10.5:** this is the correctness lane only. Require separate independent physics review on the exact digest with its own observed computation, and a **human specialist in quantum field theory on curved spacetime** before submission, including state, subtraction, fluctuations, dynamics, applicability and prior work. No automated release or priority sign-off.

## Appendix. Independently executed, self-contained calculation

Command: feed this complete block to **bun -** (ordinary JavaScript, no imports, files or network). I ran it in isolated JS eval, Bun 1.5.0. No evidence code executed. Signature $-2ds\,du+dx^2+dy^2$; indices $0,1,2,3=s,u,x,y$. This is a coefficient calculation from §2 of this report, **not Lean**. The recurrence multiplies ordinary partial derivatives by summing over subsets. For $v$ it uses $h^{(2i)}(0)=(-A)^i$ and $(xk_J)^{(2i)}(0)=2i(-A)^{i-1}$; for $z$ it differentiates both envelope slots. It tests every unit jet and pair sum (polarization). The residual difference after clearing $12(K+A)$ has degree at most three in $K$ for the modified rule; at least four distinct nonsingular values for each sign are tested with $C=13,D=17$. These are identity probes, **not** DEC parameters. The historical probe uses its own coefficients. The independent crest test uses $F^{(i)}(0)$ and the implicit slope. Jet arithmetic here is small dyadic arithmetic; Bernstein numerators and floors use BigInt. The final width, SEC, bisection and midpoint outputs are rounded diagnostics. In particular subtracting integrated Ricci quantities loses digits near the tilt transition; use neither its last digits nor this code for the integer thresholds.

~~~javascript
// No dependencies; all jet products below are ordinary, not divided derivatives.
const I=[0,1,2,3], dual=[1,0,2,3], sign=[-1,-1,1,1];
const sum=f=>I.reduce((r,i)=>r+f(i),0);
const eta=(i,j)=>dual[i]===j?sign[i]:0;
const tr=f=>sum(i=>sign[i]*f(i,dual[i]));
const dot=(f,g)=>sum(i=>sign[i]*f(i)*g(dual[i]));
const times=(f,g)=>(...d)=>{
  let r=0;
  for(let b=0;b<2**d.length;b++){
    const a=[],c=[];d.forEach((i,j)=>(b>>j&1?a:c).push(i));r+=f(...a)*g(...c);
  }
  return r;
};
const box=f=>(...d)=>tr((i,j)=>f(i,j,...d));
const fact=n=>n<2?1:n*fact(n-1);
const bin=(n,j)=>j>n?0:fact(n)/(fact(j)*fact(n-j));
function audit(a,k,C,D,old,f,crest){
  const b0=old?-1:-2, b1=old?2:k+a, scale=old?2:1;
  function prod(n,i,j){let v=0;for(let l=0;l<=n;l++)v+=bin(n,l)*f[i+l]*f[j+n-l];return v}
  const p=n=>-C*prod(n,0,0), q=n=>-D*(prod(n,0,0)+prod(n,1,1));
  const phi=n=>-a*k*prod(n,0,2)-(scale+5)*prod(n,1,1)/2-scale*prod(n,0,0)/2;
  const count=(d,i)=>d.filter(j=>j===i).length;
  function v(...d){
    const n=count(d,0),p=count(d,1),l=count(d,2);
    if(d.includes(3)||l%2||p>1)return 0;
    return (-a)**(l/2)*(p?-k*f[n]/2:f[n+1]*(1+a*k*l/2));
  }
  function z(...d){
    const n=count(d,0),m=count(d,1),l=count(d,2);
    if(d.includes(3)||m+l>2||l===1)return 0;
    if(l===2)return q(n);
    return m===2?p(n):m?2*a*p(n+1):phi(n)-a*q(n)+4*p(n+2);
  }
  const B=box(v),L=box(z), S=(...d)=>tr((i,j)=>times((...h)=>v(i,...h),(...h)=>v(j,...h))(...d));
  const r=(...d)=>-6*B(...d), h=(...d)=>-6*(L(...d)+S(...d)-2*times(v,B)(...d));
  const P=(i,j)=>-2*v(i,j)-eta(i,j)*B();
  const Q=(i,j)=>-2*z(i,j)+2*v(i)*v(j)-eta(i,j)*(L()+2*S());
  const H=(i,j)=>h(i,j)-v(i)*r(j)-v(j)*r(i)+eta(i,j)*dot(v,r);
  const sq=(i,j)=>dot(l=>P(i,l),l=>P(j,l));
  const [f0,f1,f2]=f, ff=f0*f2, gg=f1*f1, J=f0*f0+gg;
  const T=-2*D*J+3*k*ff-7*a*gg+4*a*(k*k/2+(k+a)**2)*gg;
  const Tb=(2-k*k-2*(k+a)**2)*gg;
  const diag=[2*scale*(f2*f2+gg+ff),(2*C-2.5*k*k)*f0*f0,
    2*D*J+(4*k+2*a*k*k)*ff-4*a*k*(k+a)*gg,0];
  for(let i of I)for(let j of I){
    const g=eta(i,j),mix=i+j===1;
    const goal= (i===j?diag[i]:mix?(5*k+a*k*k)*ff+(2*k+a*k*k)*gg:0)+g*T;
    const goalB=(mix?-k*(k+2*a)*gg:i===2&&j===2?4*k*(k+a)*gg:0)+g*Tb;
    const E=Q(i,j)-g*tr(Q)/2;
    const A1=2*H(i,j)-2*g*tr(H)+g*r()**2/2-2*r()*P(i,j);
    const A3=12*sq(i,j)-8*r()*P(i,j)+g*(3*r()**2-6*tr(sq));
    const diff=b1*(12*(E-goal)+2*a*A1)+b0*(A3-12*goalB);
    const lin=3*(P(i,j)-g*tr(P)/2)+a*(r(i,j)-g*box(r)());
    if(lin||diff)throw Error([i,j,k,lin,diff]);
  }
  if(crest){
    if(r()||box(r)())throw Error('crest');
    const slope=-h()/r(0),wave=tr(H)+slope*box(r)(0);
    console.log('a,K,D,slope,wave',a,k,D,slope,wave);
    if(wave!==6*a*(D+2*k))throw Error('wave');
  }
}
for(const a of [-1,1])for(const k of [-3,0,2,4,6]){
  const old=k===6&&a===-1;
  for(let i=0;i<7;i++)for(let j=0;j<=i;j++){
    const f=Array.from({length:7},(_,h)=>+(h===i||h===j));
    audit(a,k,old?3000:13,old?1:17,old,f,false);
  }
}
console.log('polarized jets OK');
for(const [a,k,C,D] of [[-1,6,3000,1],[-1,0,32,513],[1,0,32,70],[1,-3,40109/4,10065]])
  audit(a,k,C,D,k===6,[1,0,-2,0,-12,0,-120],true);
const add=(...A)=>Array.from({length:Math.max(...A.map(a=>a.length))},(_,j)=>A.reduce((z,a)=>z+(a[j]||0),0));
const mul=(a,b)=>add(...a.map((x,i)=>[...Array(i).fill(0),...b.map(y=>y*x)]));
function minimum(a,n){
  const fac=BigInt(fact(n)),den=fac*32n**BigInt(n);
  let m=undefined;
  for(let i=0n;i<32n;i++){
    const p=a.map((_,k)=>a.slice(k).reduce((u,c,j)=>u+BigInt(c*bin(j+k,k))*i**BigInt(j)*32n**BigInt(n-j-k),0n));
    for(let r=0;r<=n;r++){
      const v=p.reduce((u,c,k)=>u+c*BigInt(bin(r,k))*fac/BigInt(bin(n,k)),0n);
      if(m===undefined||m>v)m=v;
    }
  }
  return Number(m>=0n?m/den:-((-m+den-1n)/den));
}
const h4=[1,-4,6,-4,1],j2=[-2,0,6],j11=[0,4];
const a0=add([-1],mul([40],add(mul(j2,j2),mul(h4,add(j11,j2)))));
const c0=add([-1],mul([-6],j2),mul([-12],j11));
const d0=add([9],mul([20],h4),mul([620],j11),mul([-480],j2));
console.log('Bernstein floors',minimum(a0,6),minimum(add(mul([59099],a0),mul([-100],mul(c0,c0))),6),minimum(d0,4));
let J=[1],N=[];
for(let n=0;n<=6;n++){
  N.push(J.reduce((s,x)=>s+Math.abs(x),0));
  if(n<=4)for(let t of [-1,1])if(minimum(add([2**n],mul([t],J)),3*n)<0)throw Error('jet');
  J=add(mul([1,0,-2,0,1],J.slice(1).map((c,i)=>c*(1+i))),mul([0,4*n-2,0,-4*n],J));
}
const C=40109/4,D=10065,terms=[[3,0,0,0,0,2],[3,0,0,0,1,1],[.5,0,0,0,0,0],
  [C/2,2,0,0,0,0],[4*C,0,0,2,0,0],[2*C,1,0,1,0,0]];
for(let i of [0,1])terms.push([D/2,0,2,0,i,i],[D,0,0,0,i,i]);
const fall=(x,k)=>x<k?0:fact(x)/fact(x-k);
let nv=[0],nz=[0],count=0;
for(let s=0;s<=4;s++)for(let u=0;u<=5-s;u++)for(let x=0;x<=5-s-u;x++){
  count++;
  let v=(u===0?(5+3*x)*N[s+1]:0)+(u<2?3*N[s]:0),z=0;
  for(const [c,m,r,t,i,j] of terms)for(let b=0;b<=s+t;b++)
    z+=c*fall(m,u)*fall(r,x)*bin(s+t,b)*N[i+b]*N[j+s+t-b];
  if(nv[0]<v)nv=[v,s,u,x];if(nz[0]<z)nz=[z,s,u,x];
}
console.log('norms,triples,maxima',N.join(','),count,nv.join(','),nz.join(','));
const rad=1/(4*5.6e10),width=rad**2/(24*(48+2*C)*30000);
console.log('rounded',...[width,width*rad,(2.5e-18)**3/(400*(40+4600*Math.E**2)),
  36*1.375+5910/144+148.125/2-259.125+.005*((6+1/12)**2+2)].map(y=>y.toPrecision(7)));
// Diagnostics in ordinary double precision, not enclosures.
for(let d of [1,31/9]){
  const g=1/8+d/6;
  let a=0,b=0.002;
  for(let i=0;i<55;i++){
    let t=(a+b)/2,A=t+2*g*t*t,B=t+4*g*t*t,U=Math.exp(-2*(t+g*t*t));
    if(U*Math.max(6*(B+A*A),3*d*B,d*(B+2*A*A))>.01)b=t;else a=t;
  }
  const e=a*Math.E/2;
  let avg=0;
  for(let i=0;i<4096;i++){
    const s=(i+.5)/4096,y=1/(1-s*s),t=e*Math.exp(-y);
    avg-=Math.exp(-2*t*(1+g*t))*(2*s*y*y*t*(1+2*g*t))**2/1024;
  }
  console.log('first,epsilon,integral',...[a,e,avg].map(x=>x.toPrecision(9)));
}
for(let u of [0,.12]){
  const d=31/6-.0001,g=1/8+d/6;
  let E=0,W=0;
  for(let i=0;i<8192;i++){
    const s=(i+.5)/4096-1,y=1/(1-s*s),t=.0008*Math.exp(-1.84+s*u-y);
    const p=u-2*s*y*y,A=t*(1+2*g*t),B=t*(1+4*g*t),U=Math.exp(-2*t*(1+g*t));
    // Direct Ricci and r*Ricci integrals (same normalization).
    const r=-6*U*(B+A*A),w=-4*U*((B-A*A)*p*p-2*A*(1+3*s*s)*y**3)/((1+u*u)*4096);
    E+=w;W+=w*r/3;
  }
  console.log('tilt,shift',u,(-(E/W+1-9*d/31)).toPrecision(4));
}
~~~

Observed output:

~~~text
polarized jets OK
a,K,D,slope,wave -1 6 1 23993.5 -78
a,K,D,slope,wave -1 0 513 -0.5 -3078
a,K,D,slope,wave 1 0 70 291 420
a,K,D,slope,wave 1 -3 10065 85247.5 60354
Bernstein floors 1 23643 569
norms,triples,maxima 1,2,8,88,1096,14992,250016 55 123224,4,0,1 55320849482,4,0,0
rounded 1.376960e-33 6.147144e-45 1.147896e-60 -94.32580
first,epsilon,integral 0.00166621204 0.00226461696 -0.00000419988623
first,epsilon,integral 0.000967001835 0.00131429176 -0.00000141524223
tilt,shift 0 -7.120e-8
tilt,shift 0.12 7.122e-8
~~~
