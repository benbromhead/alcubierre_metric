<!-- review: correctness 4b04cd0f03f0b47df5b05e333d7455c499409555f59197bf7996b1dbed21165d -->
# A02 / R11 · revision 6 · Independent correctness review

## Abstract

**Retain the scoped mathematics; hold external submission.** I get the same negative Einstein averages for the exponential pulse, the same first cap crossings at $c=.01$ ($\varepsilon\simeq.002264617,.001314292$ at $d=1,31/9$), and opposite **assigned-sum**, not total, signs near $d=31/6-10^{-4}$ at tilts $0,.12$. My second rational panel rule and outward integer arithmetic put the latter incident integrals within $1.16\times10^{-20}/\sqrt m$ of $(-3.765726135,+3.745929794)10^{-15}/\sqrt m$. The analytical $ab\ne0$ two-null construction survives the component and escape checks, including $a=b>0$, $\varepsilon=10^{-65}$, $X_0=10^{-47}$. None of these small witnesses passes the relative derivative tests. The negative pure-Euler endpoint at $c=3$ is complete but fails global hyperbolicity. I find no refutation of the two chart statements. Internal records are not independent replay. The further direction and absolute-transport estimates below are **separate journal claims**, not v6, formal results, or quantum-state claims.

## 1. Evidence and conventions

I computed SHA-256 of [the manuscript](small-curvature.md) myself (marker above). Locations below refer to those bytes. Numbered references follow its [bibliography](small-curvature.md#references), with [36] added below. I read the [six-draft requests](../../logs/002-six-draft-review.md) (`4003a69e`), [register](../../logs/003-review-requests.md) (`f7b883ed`), [v5 closeout](../../logs/20261229T210002Z.md#small-curvature-review) (`c841a9ae`), [correctness 8](small-curvature.review8.md) (`2f8a80b61f6db15591199ef1089816bfa94cc463a058d3692d3ae32c06b02a5d`), [physics 9](small-curvature.review9.md) (`cb663bf17ce092cac6b6c3c56c85c056b7f9e092c58c94534d6c6741ae8c89a9`), [34, lines 201–236 and 324–330](../../logs/20261230T060002Z.md#a-bounded-error-test-for-the-tilted-pulse) (`9cec53d7`) and [35, lines 142–150](../../logs/20261230T070002Z.md#independent-tilt-enclosure) (`d88f7d99`). Identifiers in parentheses are SHA-256 or prefixes. I matched reports 1–7 to the listed historical digests in [32, lines 164–173](../../logs/20261229T210002Z.md#evidence-for-the-small-curvature-revision). I did not execute any supplied listing. My independent calculation, command and actual output are attached.

| Symbol | Meaning here |
|---|---|
| $a,b,m,d$ | Net box and Euler parameters, $m=\lvert a\rvert$, $d=b/m$ only for $m>0$ |
| $c,\kappa$ | Amplitude cap and separate relative derivative cutoff |
| $G,T^Q,X$ | Einstein total, net prescribed tensor, residual $G-T^Q$ |
| $q,T_q,\mathcal T_q$ | $a_q/m$, assigned tensor, assigned sum $X+T_q$ |
| $\mathcal F,\mathcal F_q$ | $1-aR/3$, $1-(a-a_q)R/3$, sector derivatives, not measured Newton constants |
| $s,u,x,y,v$ | Flat null pair, transverse pair, tilted slope $v_c$ |
| $F,W,U,A,B,C$ | Pulse variable, exponent, $e^{-2W}$, first two $x$ derivatives of $W$, $B-A^2$ |
| $r,\mathcal I,\mathcal K$ | $mR$, Einstein integral in §6 time, $r$-weighted integral divided by it |
| $P,Q,L$ | Coefficients of $p^2,L\,ds^2$ in $X$ modulo the metric, and $(\log f)''$ |
| $\hat a,\hat b,Z_J$ | $a/m,b/m$, divided two-null residual in frozen basis |
| $P_E,m_E,n_E,w_E$ | Pure-Euler mixed polynomial, two screen values, imaginary part of IV pair |

## 2. Reduction, witness and sizes

**§§2–6.** Raising with $\eta^{-1}$ interchanges the null rows with a minus sign. From the conformal connection, in $w(s,x)$, $\operatorname{Ric}_{ij}=-2(w_{ij}-w_iw_j)-\eta_{ij}(B+2A^2)$ and $r=-6U(B+A^2)$. For the pulse, the nonmetric part is $-2(Cp^2+AL\,ds^2)$ with $p^2$ denoting a dyad; its mixed square retains only $4C^2$ along $p$. Cross terms with the metric survive, the null square does not. For the scalar Hessian the nonmetric coefficients are $D^2r-2A Dr,Dr$, $D=F\partial_F$. Thus with $N=B+A^2$ I obtain
$$
 P/(2U)=D^2N-6A DN+6A^2N-2dCA^2-C/U,\qquad
 Q/(2U)=DB-2(d-1)AB-A/U.
$$
In particular $[F^2](P,Q)=(24\gamma-6,12\gamma-4d)$. Cancel $p(n)$ or take unbounded transverse slope: neither sign is optional. At the borderline $d=3/4$ the forced $\gamma=1/4$ needs cubic coefficient at least $5/24$ and at most $11/96$ simultaneously. This excludes that analytic profile, not other laws or shapes. Flat edge jets kill the apparent poles. Rescaling by $m$ divides both covariant curvature corrections by $m$, not $m^2$. The Hessian commutator cancels the Ricci-gradient term in $\nabla H^{(1)}$; contracted Schouten Codazzi cancels the two gradient terms in $\nabla H^{(3)}$. For the transverse metric terms, $R_{xx}=-3B$ gives $H^{(1)}_{xx}=-6A r_x+18U(A^4-B^2)$ and $H^{(3)}_{xx}=3UA^4$ by including the trace terms. No $u$ derivatives survive here. The full two-null calculation must not use that shortcut.

The bound $2(\delta+\delta^2)+4\delta+8\delta^2\le16\delta$ and a maximum vector component give the conservative $64\delta$ spectral bound without diagonalization. Axis speed $U\partial_s$ is affine: the $2w_s$ connection exactly cancels the derivative of speed. The constant tails ensure absolute integrability and zero boundary term in $2\int e^{-w}(e^{-w})''ds$. Nonconstancy makes $\mathcal I$ strictly negative. This concerns an entire affine line, not a null ray.

**Sharpness (§7.1).** The eigenvalues times $m$ are $-3UB$ simple and $-U(B+2A^2)$ triple, allowing a nilpotent part. In $0<F\le.002$ I obtain $C>0$, $DN\le1.018F$, $P/(2UF^2)>.32$ and $Q/(2UF^2)\le6\gamma-2d<0$ at the two ratios. Each candidate increases there since its undamped derivative under $D$ is at least $F$ versus a damping cost below $.0041F$. The trace wins first at $1$, simple branch at $31/9$. Appendix integer comparisons bound the first roots strictly using the two Taylor polynomials for $U$. The cap samples *every* $F$ below $2\varepsilon/e$ but omits that endpoint, so equality is allowed and every larger amplitude forbidden, irrespective of later behavior. $D(UA^2)=2UAC>0$ proves the axis optimum, not a sample extremum or a result with free affine scale. The §5 recipe ratios exceed 299 and 1350 already at $M=1$.

**Units and interpretation.** Traces are $-6\Box R,E_4/2$; stresses absorb $8\pi G_N$. In units $\ell_P^2/(360\pi)$ I recover $(a_q,b)=(1,1),(6,11),(-18\text{ or }12,62)$ per real conformal scalar, Dirac and vector respectively. Inverse-metric variation of $\int R^2$ per volume is $-H^{(1)}$, hence $\Delta a=-96\pi\ell_P^2\kappa_{\rm act}$ for the stated Lorentzian matter convention. Changing vector list costs $-30N_v$ in the compensator in those units. A trace choice does not fix the traceless part. For shifted scalars ($\Delta a=-2b$) and unshifted $-18$ vectors respectively, $\sqrt m/\ell_P=\sqrt{N_s/(360\pi)},\sqrt{N_v/(20\pi)}$; one Planck length first at 1131, 63 species, ten at 113098, 6284. The sector infima $.99666667,.99806264$ are not attained. At these optima $\sup\ell_P^2(|R|,|\lambda_{\rm Ric}|)$ componentwise is about $(11.31,5.645)/N_s,(.3652,.1824)/N_v$. The single Cartesian observer samples $-74.874/N_s,-2.4142/N_v$ in Ricci Planck units; the cap does not bound that component. Incoming energy is $\sqrt m/2$ on axis, so the incident integral is $2\mathcal I/\sqrt m$, not $\mathcal I/\sqrt m$ (length clock). Divide also by $8\pi G_N$ for physical stress. These comparisons imply neither validity nor failure of a quantum theory.

## 3. Causality, recuts, variation and matter

**Graphs (§§4, 7.3).** The identity $H_\sigma+2\rho H_\rho^2=2\Phi'(1+\tilde r^2\Phi')/\rho\le0$ works even for negative $\tilde r$ since $\rho_s=0$ there. Together with $\rho_x^2\le4\rho$ this orients both conormals. The sigmoid inverse is smooth on positive gaps. Timelike $dT$ and separate monotonicity of $s,\Lambda$ force finite flat limits on bounded-clock tails; the gap ratio plus one monotone positive gap prevents escape on either end. Intrinsic diamonds equal the ambient ones for these graphs. They form a proper open image, not a proper map. Finite vertical affine intervals and a short timelike graph crossing disprove spacetime completeness. Bounded $u$ on a full flat line forces constant transverse coordinates and $u$; the two asymptotic graphs force $u=0$. Only $x<\log2$ survives. Flat null separation preserves achronality even in the extension.

The central coordinate width is $.0112146$ approximately. Maximizing $e^{-z}z^2(z-1)^2/6$ gives the exact uniform-factor ceiling $8.70491\ldots$; above it $\tilde r^2|\Phi'|\to1$ exposes a finite timelike boundary point and a noncompact intrinsic diamond, not merely failure of that clock. For arbitrary GH cuts at each optimum, continuity from the axis blocks crossing $F_*$; openness excludes equality. This constrains the axis component, **not** permission to assume every allowed point is in it. A linked pair admits all flat causal paths between them by the interpolation argument below. This forces the past cost $X_c(s)^2/[2(s_0-s)]$ and reflected future cost on the connected fibre. Removing both ambient causal sets of $K_c$ attains the open interval: bounded endpoints bound transverse source displacement, excluding escape through $|s|=1$ and ensuring closed removed sets. Causal convexity then gives compact diamonds. The monotone stationary equation gives $z_c^2=.1563162983\ldots$ at zero, width $1.951676073\ldots$ and $2s_0H_c(s_0)\to(\log2)^2$. No open parallel bundle about this axis at the optima; no inferred exported chart clock for this extremal cut.

**Tilt.** The label determinant and derivative of the selected quadratic root both equal $r_c>0$; $x<5/8$ on support. The projected spacelike reflection from inversion preserves future cones, and $-r_c\,dv=du-v\,dx+v^2ds/2\ge0$. Bounding the sum of the three monotone clock terms bounds each on the corresponding tail. Inverted time excludes a nonzero null limit, causal separation excludes the projected origin, and the last term keeps the slope interior. The clock is onto along every fibre. A full line with $y$ slope $j$ would have $Q_c$ quadratic with leading coefficient $-j^2$, hence $j=0$ and the linear coefficient must vanish too. The section at zero selects exactly the stated branch. Vertical lines exit by radius or slope. Thus there is one complete achronal direction per event, not an open angular set. Both recuts lose vertical endpoints and extend smoothly; timelike completeness would propagate by local timelike chains to the entire connected extension, impossible.

**Continuation and redesign.** In full space $e^{2w}\ge1$ ensures both null ends; on finite proper-time intervals $\dot s$ stays bounded and $x_{ss}\le0$ bounds $x$ above. The conserved momenta and normalization then bound velocities, giving timelike completeness and excluding any connected same-dimensional smooth extension by timelike chains. At $C=0$, $1<A<2$, the cubic in §7.3 decreases from $-1$; the $d$ term vanishes. This defeats residual NEC, not just the cap. With both translations retained, the pressure identity of §2 above yields $\Pi_x=-3A(\Pi-T_y)$, and $\Pi<0$ persists from the matched tail while $v_\perp>0$. A first zero would require $\dot v_\perp>0$. Integrating $d(e^{-w})/dx=-q_\perp$ and $d(v_\perp+3q_\perp^2/2)/dw>1/2$ gives both reach bounds. The positive barrier for $v_\perp/q_\perp^2$ bounds transverse proper distance; only the unrestricted product makes the stated spacelike geodesic argument automatic. No general inextendibility obstruction follows for redesigned metrics.

**Variation and fields (§§7.2, 7.4).** The left tail gives $Dr/r,D^2r/r\to1$ in both recuts as well as the original lens. Neither invariant nor frame tests with $0<\kappa<1$ hold. At smooth timelike exit $p_s\sim-1/[2(1-s)^2]$ gives the signed limit $-1/(2\dot s_*)$ after multiplication by remaining proper time squared; the constant-$u$ sequence alone is null. Vanishing absolute jets do not fix this. Vacuum order reduction removes the homogeneous $(\Box-1/m)$ mode only if the higher derivative is perturbative. For $a=0$ undivided $m$ tests are tautologies, the rescaled frame undefined. The $|b|$ version at zeros is distinct.

From $\partial_x[U(H_\eta+P)]=-3UAP$ and the flat limit, $H_\eta<-P$. Since $P/F^2$ is smooth positive through zero, the scalar inverse is regular, its potential starts at $\varphi^2/(2m)$ and conservation yields its equation wherever $\partial_x\varphi>0$. The null-gradient dust generator transports $QL$ unchanged with zero expansion. Flatness of all edge jets gives the remaining equations there. A boost orthogonal to the scalar gradient suppresses the dust, leaving negative trace-reversed energy. This is a realization of the residual on the exponential cuts, not an independent quantum source.

## 4. Split and independent tilt enclosure

**§7.5.** In normalized units integrating $r\,2e^{-w}(e^{-w})''$ gives the kernel $r-Dr/A=6U(DB/A-B-3A^2)$. The affine Hessian has zero integral but need not vanish at any specified point. Thus the assigned sum ratio is $1+(1+q)\mathcal K/3$ and the zeroing increment is $-1-q-3/\mathcal K$. The pressure inequality gives $\mathcal K>0$ under the stated strict signs and $c\le3$; $3+2q$ is only a limit. Directly, $H^{(3)}_{ss}=-4U(CA^2p_s^2+AB L)$. Integration by parts differentiates $U^2AB$, not $UAB$. The field kernel at $q/d=-9/31$ is bounded below after division by $2dU$ by $22/31+1-146/93=13/93$ strictly, since $B<1/3$ by first crossing when $|r|\le1$. Larger unshifted ratios only improve it. Hence a negative field average can accompany a positive sum. No arbitrary finite subtraction inherits that field bound.

At $d=7$, $q=-63/31$, $\mathcal K>3$ suffices for positive sum even though $\mathcal F_q\ge1$. At $31/6$, the linear correction in the averaged kernel is $(35/12)F$ giving $+(35/6)\mu^3\int f(f')^2$ in the sum. For the near-critical lens the lower derivative estimate for $\mathscr H$ exceeds $2.5$, and the weight log-derivative has nonnegative covariance with it by ordering. The $z_f$ change of variables gives the lower bound $e^{-1}(2/3)^3$ on the weighted mean of $f$. The target excess lies strictly between the bounds at $10^{-5}$ and $.0008$, ensuring one zero in $x$, not just numerical evidence. I find $x\simeq-1.83754$, increments about $-2.68\,10^{-5},+1.53\,10^{-4}$. Changing to $+12$ with compensation gives both sums negative, no zero, same geometry and residual. The net multiplier exceeds $.99879$ and the $-18$ assigned multiplier has minimum one. Arbitrarily small caps with this transition require retuning in the displayed argument.

**R11v5E4 / A02g.9–9b, lines 734–742.** The slope shift in $d\log F/ds$ does not change its derivative. Incident flat energy is $\sqrt m(1+v^2)/2$. I recomputed the integrand in units $1/\sqrt m$ without dividing by an exponentially small $A$: put $z=\gamma F$, $a_1=1+2z$. Then it is
$$
 -\frac{4U(F')^2a_1}{1+v^2}\Big[a_1+2(1+q)U\{1+8z-a_1(B+3A^2)\}\Big].
$$
At $\delta_c=1-|s|>0$, inversion of the disk centered at $\delta_c$ of radius $\delta_c/2$ has leftmost real coordinate $2/(3\delta_c)$. This proves the half-sum estimate; $|1-z_{\rm disc}^2|\ge\delta_c/2$ gives the slope bound. With $|A|\le1.002|F|$, $|1+q|<1/2$, the prefactor in the modulus bound is at most $4(1.01)(1.002)^2(81)(2.04)10^{-6}<.000671$, so $.001$ is safe. For derivative order $j$ divided by $j!$, Cauchy gives $.001\,2^j[3(j+4)/(2e)]^{j+4}$ after maximizing. Real endpoints extend flat. On $n$ panels, subtract degree $j-1$ Taylor polynomials; with rule absolute weight sum $V_w$ the combined error is at most this derivative bound times $2(1+V_w)n^{-j}$. The stated $j=8,n=3072$ gives $9.951\,10^{-19}$ or less even using $2.7$ for $e$. The proposed degree-32 approximation on $[-1/2,0]$ needs less than $2^{-128}$ for the first omitted term. I also obtain $<2.56\,10^{-17}$ for [34]'s 2048-panel version; [35]'s degree-11 alternative is not needed for my result.

I used exact monomial checks and two outward **integer** recomputations (Appendix). My alternative closed nine-node rule integrates through degree nine despite negative weights, $V_w<1.46$. For $j=10,n=2048$ this gives $<1.151\,10^{-20}$. Both pre-remainder intervals in units $10^{-15}$ fit $[-3.765726135,-3.765726134]$ and $[3.745929793,3.745929794]$. Padding by $.00001151$ in these units suffices for the second rule. These certify the two analytical signs conditional on the explicit arithmetic and bounds, not a zero count, a formal proof or a second complete direction at one event. Central $u=-2.34v$ differs; the aligning translation does not preserve the cut.

## 5. Mirror, full two-null tensor and pure axes

**Mirror (§7.6).** In angle coordinates inserting $w_{\theta_m}=-z_m\sin\theta_m+z_m^2\sin(2\theta_m)/2$ gives pressure $-3z_m^2$ and transverse difference $(9\cos(2\theta_m)-3)z_m^2$ to order two. The small-band guard ensures strict positivity of the latter; at $\pi/2$ it is negative. Modulo the metric all pairs with nonzero $ds$ are null-testable, hence the residual block is semidefinite by continuity and can be completed into a spacelike square and dust. This proves DEC and the suppressed-dust boost disproves SEC. The original mirror aperture is $\cosh x<2$, not the doubled [25] cutoff. The full bounded wave is null and timelike complete and smoothly inextendible by the momentum and chain arguments, but fails residual NEC. The mirror incident parameter factor is $\sqrt a\,\sigma_{\rm mir}/2$ versus angular length $\sqrt a$. The amplitude is existential, e.g. take a positive value below the kernel and pressure sign radii and $\min(1,c\sigma_{\rm mir}^2/144,c\sigma_{\rm mir}^2/(192d_{\rm mir}))/[M+4M^2((6d_{\rm mir}+17)/8+1)]$ with the §5 bump bound. There is no numerical optimum supplied. $\mathcal F\ge1-c/3$; the crest box ratio tends to $-1$. [16, lines 107–114](../anec/round2/smallrest.md#L107-L114) (`02128100`) lacks control of the path and the $6\,\mathrm d^2\mathscr X[\mathcal J',\mathcal J_2]$ term. The conditional repair works; the old margins and decimal boxes do not thereby become proved. [25, lines 64–75](../anec/round2/mirror.md#L64-L75) (`286cb563`) really uses $2q_\pm$.

**Two-null calculation (§7.6.1).** The cross derivative on the $u$ term cancels $(\partial_x^2+\hat a)(xk_J)=2h_J$ with its prefactor. On $z_J$ the $u^2$ and linear $u$ terms create $-2up_J'$ and $-4\hat a p_J''$ in the flat box. The linear residual is identically zero on $v_J$. Independently expanding the scalar as $-6e^{-2w}(\Box_\eta w+dw\cdot dw)$ gives at order two $-6(\Box_\eta z_J+S_v-2v_J\Box_\eta v_J)$. In $H^{(1)}/6$ the second-order metric part must include the flat trace of the corrected Hessian; the factors in $g\Box_g$ cancel. I get $2\Box_\eta\Phi_J+3S_v+(2\hat b-7\hat a)v_J^2+(4\hat a-2\hat b)W_v$ in the residual $yy$ entry. Subtraction uses $M_{J,su}=Z_{J,su}+Z_{J,yy}$. Differentiating before setting $x=u=0$ gives $(S_v)_{su}=-K_J^2((f')^2+ff'')/2$ and $(S_v)_{xx}=-K_J(2\hat a+K_J)ff''+2(K_J+\hat a)^2(f')^2$, reproducing the mixed and transverse coefficients. The Appendix tests all entries independently, including $K_J=0$.

Frozen basis weights absorb the poles through $j_6$. Since $J_J\ge1$ and the $ss$ entry is at least $1/32$ (small-$|j_2|$ branch contributes $>2(7/4)/81$), the mixed determinant is at least one after the stated choice of $C_u$. At **zero divided-axis amplitude** varying $C_x$ adds $2J_J(dx^2-\eta)$ per unit, raising the gap by $J_J$, not twice that. Use the final coefficient in both bounds. The deformed jets cost $<1/2$ each. Even at one, the scalar derivative costs are $6(8,12+16,20+48+48)e^2$. The $yy$ connection needs three products, $xx$ cancels one and $su$ cancels both cross terms. I get $2448e^2$ for $H^{(1)}/6$ and $4160e^2$ for $H^{(3)}$, once metric factors have canceled. The $t_J^2\omega_J$ coefficient controls the derivative without requiring any equation for deformed jets. Both box displacements and the divided tail cost together at most $\tau_J$. The matrix loses at most $8\tau_J$ and the gap at most $5\tau_J$, enough. Positive covector squares minus half their traces have causal flux by $2|p_0||\mathbf p|\le p_0^2+|\mathbf p|^2$; positive potential preserves DEC and the stated gap violates SEC. This argument is not a field realization.

At $(1,1)$ I get $K_J=-3$, $C_u=10027.25$, initial gap at zero $-10018$, lower bound $-10052$, so $C_x=10065$ works. The one-norm product is $958313664$; multiplying by $128(6.5+3C_x+6.5C_u)$ stays below $1.28\,10^{16}$. The chosen $10^{17}$ bound permits the stated aperture and amplitude; $\mathcal F>1-1.28\,10^{-46}$, $\mathcal F_q=1$. The recipe ceiling is below $3.045\,10^{-22}$, not a necessity of the law. The reciprocal boost is an isometry and does not cut transverse width; dilation does. The axis odd term cannot cancel the even term. At the specified event I get $R_{ss}\simeq-8.0273\,10^{29}$ and $\ell_P^2R_{kk}\simeq-3.6314\,10^{33}/N_s$. The incident scale reaches $\ell_P$ at about $1.96\,10^{97}$ scalars. The linear trace mass squared is negative here; the box ratio tends to $-1/\hat a$ on the edge at fixed amplitude. No slow limit or stability follows.

Only the scaled complete sheet survives; the finite vertical intervals and timelike exits remain. On full continuation $C_b\sim-D_b'D_bu^3$ gives fifth coefficient $2(3\hat a-\hat b)D_b'D_b^3$ in the rescaled null test. When it vanishes, $p_b\partial_u l_b-D_bl_b$ is constant and the remaining slope is $-6\hat aD_b'D_b\ne0$. Gaussian decay makes both vertical costs finite with divergent scalar and one bad sign. The timelike slope comparison integrates to displacement at most $p_b^*(u_0)/(2\sigma_bu_0)<1/4$ and finite proper time. The full chart remains GH with achronal axis; these particular ends cannot have regular $C^2$ endpoints. Global maximality is not proved.

**Pure axes (§§7.6–7.6.2).** At $b=0$, the positive divisor for $c<3$ yields the logarithmic square after one integration by parts; the derivative cost decays inversely with dilation and total integrability suffices. For $a=0$ lower one index before applying $P_E$. Type II dust is multiplied by the derivative; in III a cubic of either sign dominates the quartic square unless that derivative vanishes. In IV the pair must have real polynomial image, forcing $a_E=m_E+n_E-3\sigma_E/2$. The plane value is $-\sigma_E[3+(m_E-n_E)^2]/4$, with gaps $\sigma_E[(i-a_E)^2+w_E^2]$. Thus negative sign excludes IV. For positive sign and $c<1/2$, the real-spectrum factors are at least $1-2c$, and the pair real part is below $-c$, preventing collision. One wholly real-spectrum point suffices on a connected chart, not merely a real eigenvalue. The $c=1/2$ II example kills the dust and gives density $.75$, screen pressures $.25$, only a jet.

**E2.** The larger IV gap violates DEC through $3/2-\sqrt{3/2}$: its excess decreases with the smaller screen (derivative $m_E+n_E-3$) and $w_E^2>0$ gives strictness. The claim about *both* gaps in report 9 fails: $3.133,1.513$ straddle $1.6458$. SEC uses half the sum of screen pressures, not either inequality. Twice the minimum contraction is $3-3(m_E+n_E)+(m_E+n_E)^2/2+2w_E^2$, positive through $(3-\sqrt3)/2$, negative for equal screens just above and sufficiently small nonzero $|w_E|$ (example $-.0206$). The v6 correction is right. Existence of an everywhere-IV solution is open.

For negative sign, a bad spatial gap forces $4c\ge3+2h_E$, WEC also $u_E\ge6$, DEC $-4x_E\ge6+2h_E+d_0+9/d_0\ge12$. Without a bad gap negative II dust requires $i+j\le t_E-3/2$, hence under WEC $-i-j\ge6$. Saturated NEC/WEC bad gaps persist locally by strict violation of convergence, forcing constant distinct eigenvalues; Codazzi with one temporal and one spatial direction then makes the unit timelike eigenvector parallel, contradictory. Thus the $3/4,3/2$ thresholds are inclusive on smooth domains, not at isolated jets. Where convergence follows, positive concavity of $\Omega$ on the full affine line forces constancy; a local diffeomorphism suffices.

**E3.** At $c=3$, $U_E=1+x-s^2$ gives $R=-12/|b|$, $P_E(-3)=0$, $P_E'(-3)=-1$, and $-4\int_{-1}^1(1-s^2)ds=-16/3$. The stated shift cancels $ds\,dr_E$ and leaves $-4r_E ds^2$. In the norm equation the fifth power is $-4p_{Ev}^2 r_E^5$. Hence for nonzero $p_{Ev}$ the radius is bounded above and its log derivative bounded; for zero $p_{Ev}$ the latter is bounded by $\sqrt{\epsilon_E}$ directly. Both keep the radius in a compact positive interval on finite affine intervals. The cyclic velocities remain bounded, including for spacelike data. All affine geodesics continue. Null chains exclude a connected same-dimensional $C^2$ extension. Flat separation gives achronality; the timelike boundary admits a short outward timelike step between an early enough chord event and an interior future event. Diamond interpolation excludes any GH restriction retaining that chord. The constant scalar passes the $|b|$ derivatives, not an arbitrarily small cap or a full jet test.

| Tensor and domain (each separately) | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G,T^Q$ for the three small families, their natural extensions and Euler endpoint | fail | fail | fail | fail |
| $X$ on the three small cuts including exponential recuts; reconstructed scalar there where defined | yes | yes | yes | fail |
| Reconstructed dust, endpoint $X$, zero compensator | yes | yes | yes | yes |
| $X$ on the three full continuations | fail | fail | fail | fail |
| §7.5 $T_q,\mathcal T_q$, nonzero compensator on the stated lenses | fail | fail | fail | fail |
| Resonant positive IV $X$ (point test) | yes | yes | both gaps must pass | screen sum test |
| Resonant positive IV $G,T^Q$ (point test) | fail | fail | fail | fail |
| [16] old proposals' $X$ | claimed, unchecked | unknown | unknown | unknown |
| Independent quantum state, continued matter beyond the reconstruction | unknown | unknown | unknown | unknown |

A negative total at a point with $X_{kk}\ge0$ gives $T^Q_{kk}\le G_{kk}<0$, not a tensor norm estimate. Null failure rules out WEC and SEC by continuity, DEC via WEC. For nonzero assigned ratio the left-tail linear null sign changes; for zero ratio use the negative integral. For [16] the total and local failures are conditional on the stated negative integral and residual NEC.

## 6. Separate evidence, not part of the reviewed draft

**[A02i.9–10 / A02g.10](../../logs/20261230T120002Z.md#a-direction-bound-for-every-admissible-cut), lines 1–33 including LF**, SHA-256 `5967709b324ea2d58d96ee54fffa6949ec49750f649b98c33a7186195a8ba686`. **Pass under the stated GH, global residual NEC and original-pulse hypotheses.** No global bound on the conformal factor is needed: a finite flat endpoint is a finite ambient point with locally bounded affine conversion. Thus each complete null geodesic covers a full straight line. Conversely the positive pulse has $e^{2w}\ge1$. Write $z=(x,y)$ and $v_i$ for the two-component transverse slopes in this paragraph. Expanding the squared interval from line 1 at $t<s$ gives $2(s-t)(u-B_1)-|z-z_1-sv_1|^2$; to line 2 at $t>s$ it gives $2(t-s)(B_2-u)-|z-z_2-sv_2|^2$. Strict wedge inequalities permit both endpoints arbitrarily far out, enclosing the given inside link. Parametrize both routes by ambient Minkowski time (spatial maps are 1-Lipschitz). Linear spatial homotopy preserves that bound. The compact path image gives openness of the inside parameters; at a limiting parameter each point is in the same intrinsic diamond, compact and therefore closed in ambient coordinates. This proves the wedge inclusion for linked endpoints, even when the original link is a common point. It assumes no blanket causal convexity.

Use $F_C$ for the positive zero of $C$ to avoid confusion with §3.3's Taylor radius. Indeed $C/F=1+(4\gamma-1)F-4\gamma F^2-4\gamma^2F^3$ has exactly one positive root. There $P<0$, and for each fixed interior $s$ the null contraction $P(1+\omega p_s)^2+QL\omega^2$ tends to $P$ as $\omega\downarrow0$. No edge-uniform choice of $\omega$ is needed. The forbidden curtain extends over all $u,y$. Hence on it $B_2-B_1\le0$; free $y$ kills the difference of $y$ slopes and unbounded positive $x$ as $s\to1^-$ forces $v_{2x}\le v_{1x}$. Equal slopes give constant plane separation; monotonicity of $u-B_1$ along the link forces equality. Timelike linkage would be strict. Local two-leg timelike chains propagate the common $y$ slope on a connected open filling, not an arbitrary direction field across gaps. At an intersection both orders apply, so the lines coincide. A vertical intersection supplies the wedges $s>s_0,u<B_2$ and $s<s_0,u>B_1$ by choosing the vertical endpoint far enough away. At least one half meets the curtain even for $s_0=\pm1$ or outside support. Two vertical directions are identical. This proves the one-direction result. The tilted cut attains it. After central alignment by translation the opposite-sign lines cannot both survive in any such cut; this is not a second numerical sign test. Compare [36, Smaï §5.1 Lemma 5.2, p.26](https://arxiv.org/pdf/2501.05856#page=26) on nonempty developing-map diamonds; the elementary proof here works directly for inclusion and does not import a covering argument. [33] supplies the flat planes, not this NEC constraint.

**[A02h.3, .3a, .4](../../logs/20261230T120002Z.md#absolute-curvature-in-transported-frames), lines 34–53 including LF**, SHA-256 `85b14e4c842039c24f0ecff0e86d5c25cc1caa5ef5dcf5db5d0a46c06f0c3c38`. **Pass for fixed order, coefficients, initial rapidity bound and fixed cuts.** In support $|u|\le r_c/8+1/128$ yields $x\le5/8-r_c\le11/16-8|u|$. The $ds/2$ contribution to $\int e^x dt$ costs at most $e^{5/8}$ and the nondecreasing $du$ contribution at most $e^{11/16}/4$, including vertical segments. Cartesian coordinate speeds cost at most $dt$. Thus the pathwise connection matrix has $L^1$ norm $O(\varepsilon)$ uniformly even on arbitrarily long tails. Grönwall in either direction bounds parallel transport, with initial tetrad norm controlled by rapidity and the bounded conformal factor. Fixed coordinate jets of curvature and sources are $O(\varepsilon)$; the full linear residual vanishes with all its derivatives, giving $O(\varepsilon^2)$ for $X$. Restoring the scale gives $m^{-1-j/2}$ on orthonormal components. On original graphs the active flat time span is at most three; on the **fixed** dilated two-null cut it is at most $3\delta_J$. All needed derivatives are bounded on the latter support independently of amplitude, not of $\delta_J$. Decreasing amplitude preserves the margins and odd axis term. This does not contradict the large selected sample or relative failure. No arbitrary initial boosts, reversing paths, accelerated frames, uniform negative margin or [6] tube result follow.

## 7. Primary texts and verification boundary

These comparisons use the actual passages, not abstracts. They do not establish priority.

- [1, (1), Condition 1](https://arxiv.org/pdf/0705.3193) prints strict positivity and asks for semiclassical self-consistency. [13, (83) and following paragraph](https://arxiv.org/pdf/2003.01815#page=28) uses nonnegativity with absolute convergence. [4, (22) and following paragraph](https://arxiv.org/pdf/1002.4689) needs quantum stress on that background plus classical stress. This law alone supplies neither a subtraction calculation nor such a full system.
- [3, §III (28)–(35), (37)–(39), pp.7–8](https://arxiv.org/pdf/0910.5925#page=7) gives mixed weight $-4$, covariant $-2$, $\bar H=-H^{(3)},\bar I=H^{(1)}$, same Ricci sign and $\gamma=-2\beta=1/(2880\pi^2)$ there. The Hessian deletion is integrated only. For their Gaussian the surviving quartic coefficient $4ab_0/r_0^2$ precludes an identically zero polynomial when $ab_0\ne0$; the second $v$ derivative changes sign. [17, Definitions 1.1–2, (1)–(3), Lemmas 2.1–4](https://arxiv.org/pdf/0806.0803) uses oriented time-oriented conformal embeddings, field/test weights one/three. On a causally convex GH restriction the kernel gets one inverse factor per leg, not a prescription for differentiating and subtracting it.
- [9, (2.2) n.2, (2.3)–(2.11), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232#page=6) uses positive signature, positive sphere curvature, minus Euler, Dirac counts, two stated vector schemes, and equatorial continuation into closed de Sitter. [2, printed (2.8)–(2.9)](https://arxiv.org/pdf/gr-qc/9602052) gives the matching tensor and free coefficient; [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187) has a $+12\alpha$ trace change, not a license to reverse the Lorentzian source sign. [2, §I.C (1.10)–(1.12), Table I](https://arxiv.org/pdf/gr-qc/9602052) addresses perturbative data and transverse smearing, not this exact unsmeared line.
- [5, (2.3), (3.1), Theorems 1–2](https://arxiv.org/pdf/2106.09037) tests geometric convergence: the cut flat base is incomplete; on the full base a lower-bounded exponent and complete rescaling are consistent with NCC failure. [6, §II.A–B (3)–(5), Theorem 1](https://arxiv.org/pdf/1507.00297#page=3) requires convergence, a causally isolated tube built by parallel transport, finite adapted transverse derivatives through order three, and a free minimally coupled massless field there in a Hadamard state; it excludes uniform negative convergence. Neither a varying tilt on the flat incoming side nor individual transported tetrads supply that setup.
- [10, p.3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) discusses the extra perturbative constraints; [14, p.3314 (26)–(29) and discussion](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) removes extra degrees about flat vacuum, not every background. [15, p.1958 (33)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) shifts the closed vacuum branch, no new de Sitter solution at zero constant. I used the branch statements, not every coefficient in the imperfect scan extraction. [11, §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002) explicitly divides away from turns in radiation order reduction. [12, (3), (5)–(10)](https://arxiv.org/pdf/0708.0411) uses positive derivative, perfect-fluid FLRW effective focusing with different signature; moving $H^{(1)}$ still leaves $X-bH^{(3)}$, not $X$.
- [30, §2.1 (2.9),(2.11),(2.16),(2.18)](https://arxiv.org/pdf/1702.05915) gives two-upper-index Lorentz forms. [31, §4 (33)–(35)](https://arxiv.org/pdf/0812.4944#page=6) permits the linear Siklos profile with $2\lambda_{\rm Siklos}^2=1$, not an extra cosmological source here. [33, §2 (8),(11),(14)–(15)](https://arxiv.org/pdf/gr-qc/0404068#page=3) gives the flat Kundt map: $(r_c,-v,s/(2r_c))$ gives $T+Z=s$, $T-Z=2u$, $X_{\rm flat}=1/2-x$; no novelty claim for the coordinate system.
- **Unchecked** [7](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [18](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [19](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [20](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615): APS 401; [21](https://www.sciencedirect.com/science/article/pii/037026938090670X): publisher 400 in this check. Brown–Cassidy, Fischetti–Hartle–Hu, both Anderson papers and Starobinsky still need readable originals for equation-level comparison.

**R1 / §8.** Anonymous public access at [the export pin](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) succeeded for all 18 files, byte-identical to the review archive. Each set of seven input hashes matched the receipt map and checksum list. All four Challenge/Main prefixes through line 260 agree. The Challenge line 273 stub is not a submitted proof.

| Root, plain/paranoid internal accepted/0 | Challenge SHA-256 | Main SHA-256 |
|---|---|---|
| [full](../proofs/anec-wgh-full/Challenge.lean#L271), [139/140](../proofs/anec-wgh-full/receipts.json) | `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242` | `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907` |
| [mirror](../proofs/anec-wgh-mirror/Challenge.lean#L271), [374/376](../proofs/anec-wgh-mirror/receipts.json) | `080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5` | `b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b` |

Challenge 19–64 fixes the signed curvature and tensor conventions. Lines 104–134 require affine derivatives at every real parameter, nonzero null velocity, compact-interval absolutely continuous future timelike exclusion and total integral. Lines 158–221 impose smooth Lorentzian congruence, timelike time covector, all field components, smooth symmetric conserved total and residual, a single global conformal map (no onto requirement), all-null residual NEC and total integrability before sign. Lines 228–260 impose only real generalized eigenpairs and both bounded-time endpoint implications for locally absolutely continuous causal curves. Lines 271–272 negate the universal assertion separately per triple. The FRW helpers do not constrain either root. [Full Main 4509–4572](../proofs/anec-wgh-full/src/Main.lean#L4509) uses negative box and $b>3m/4$; [mirror Main 4435–4519](../proofs/anec-wgh-mirror/src/Main.lean#L4435) uses $a>0,b<-3a/2$, scale $a\sigma_{\rm mir}^2$ and its own kernel (1131–1143, 2126–2158), aperture (2614–2633, 2740) and chart (2952–2959). No DEC, derivative, extension, split or later analytical result enters either conclusion.

Each configuration targets only `MasterConjecture.wgh_full` or `MasterConjecture.wgh_mirror`, enables nanoda and permits `propext`, `Classical.choice`, `Quot.sound`. Plain reports nanoda and lean-default; paranoid additionally leanchecker-paranoid, lean4lean, con-leche and con-ron. Both use `leanprover/lean4:v4.35.0`. I compared full resolved revisions: Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` agrees with Lake and export HEAD despite manifest `inputRev=v4.35.0`. Other matching revision prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Preserve the warning and frozen inputs.

I rehashed the five historical public manuscripts and both Challenge backfills linked in [§8](small-curvature.md#8-formal-certificate-and-verification-boundaries), and checked public commit times. Recorded UTC order in December: 12th full finishes 04:21/04:27 → 05:42 `09bb91e/07679616` (reports 1–3) → 09:11 `8c403a4` backfill → 19:14 `fdf8f32/26d03a1e` → 13th mirror finishes 05:59/06:07 → 07:27 `e867c76` backfill → 28th 10:24 `1fa871d/e71d079a` (4–5) → 29th 01:27 `b61cee2/9ec42c65` (6–7) → 21:25 `b379879/ba5c5f3b` (8–9) → this digest. Pairs are revision/manuscript SHA-256 prefixes. Unsigned records and matched sidecars do not recover pre-export order, original builds, raw logs, caches or checker binaries. **Internal-only, not replayable as historical environments.** No comparator or proof run here. Require [clean independent replay](../proofs.md) of both modes for both roots with actual dependency revisions, checker builds, warnings, outputs and exits.

## 8. Individual dispositions and verdict

**R11v6C1 (minor, §7.3 lines 536–541).** “The restriction is exactly” can be read as equality of an arbitrary cut with the entire sublevel set. That reading is false (the §4 graphs themselves omit allowed events). Say “the cap on the axis component is equivalent to requiring every active point to satisfy $x<X_c(s)$; a cut need not fill this region.” No width argument needs equality of sets. No new blocking mathematical objection found.

| Request | Disposition on the marker digest |
|---|---|
| R1 / R11c / R11v3P5 / S10.4 | Public inputs and quantifiers match, §7; independent replay and original build history open. |
| R2 / R11a / S02.6 / S10b / S10.6 | Abstract regimes, trace, assignments, counts and scales checked §§2, 5. |
| R3 / S02.2 / S10.1 | Joint failure on the small witnesses, not general rigidity. Absolute transport is separate §6. |
| R4 / R11b / S02a / S02.1 / S02.4 | Proper image, width, sheet, scoped continuation failure checked §3; C1 above. No general inextendible small example. |
| R5 / A02-P1 / shared S01d, S01.2 | Residual name, actual exponential fields and separate energy conditions §§3, 5. No quantum identification. |
| R6 | Decline here: no hemisphere in this problem. |
| R7 / S08d / S08.3 / S10a / S10.2 | Keep as technical support for Track B; dropping homogeneity differs from changing flat spatial curvature. No second FRW synthesis. |
| R8 / S12c | Open: require human QFT-on-curved-spacetime review of subtraction, source, fluctuations, applicability and priority. |
| R9 / S10c / S10.3 / S10.10 | Mathematical model, not propulsion, stationary-wall evidence or validation of a discovery pipeline. |
| S02b / S02.3 | Geometric mass and perturbative order distinguished, §§3, 5, 7. |
| S02c / S02.5 / A02-N1 / R24v4D1 | Two fixed sharp extrema confirmed; diagnostic observer and integral decimals not extrema proofs. |
| S02d / S02d.1 / R11-S02d.1 / S02.7 | Analytic threshold, mirror and nonzero pairs distinguished from axes. Everywhere IV and large-cap GH plus DEC open. |
| R11v3C1 / R24v3E2, E6 | Conditional composition correction works, old sums not validated. |
| R11v3C2 | Finite ratio differs from limiting ratio; no universal floor of three. |
| R11v3C3 / S10d, e / S10.7–8 / S08e / S08.8 | Dimensionless ratio, clocks, indexed symbols, sector multiplier and numbering adequate. |
| R11v3C4 | §8.1 runnable scope specified, only transverse divergence for $w(s,x)$; inspected, not executed. |
| R11v3P1 | State transport versus prescribed finite split distinct; no Maxwell expectation derived. |
| R11v3P2 | Signed component sample and relative failure confirmed. |
| R11v3P3 | Analytical mirror pressure, DEC, SEC failure, scales and extension confirmed. |
| R11v3P4 / S11a / S11a.1 / S10.9 | Numbering addressed; five primary texts still unchecked, §7. |
| R11v3P6 | Matched connected tail and positive displacement essential; product needed for geodesic. |
| R11v3E1 / R24v4E1 | Field sign, equality cubic and unique offset on one fixed lens checked §4. |
| R11v4C1 | Single timelike crossing verified; no free-fall assumption needed. |
| R11v4C2 / R11v4E1 / R24v4E3 | New full-component radius uses final transverse coefficient; not the old boxes. |
| R11v4C3 | Factor of two in hand cutoff, dilation and separate boost checked. |
| R11v4P1 | Incident and length clocks distinguished including mirror. |
| R11v4P2 | Compensated control removes offset transition. |
| R11v4P3 | Exceptional slope and incomplete timelike continuation verified, no global maximality inference. |
| R11v4E2 / R24v5E1 | Euler transfer and GH obstruction survive, subject to stated restrictions. |
| R11v5C1 | Nonzero-$a$ scale restriction and zero-weight distinction now correct. |
| R11v5C2 | Three-product bound and divided-axis derivative qualification now explicit. |
| R11v5C3 | Negative-$a$ theorem versus positive scalar example, sheet versus tilted cut correctly limited. |
| R11v5P1 | Both zeroing increments and compensated control checked. |
| R11v5P2 | Unshifted scalar, opposite trace sign, incident countertest and missing material equations clear. |
| R11v5P3 | Separate $\lvert b\rvert$ tests at zero box coefficient, including zeros, adequate. |
| R11v5E1 | Width, crossing, tilt clock, connectedness and exhaustive fibre classification survive. |
| R11v5E2 | Reject report 9's individual-gap explanation; v6 sum and threshold correct. |
| R11v5E3 | All-affine completeness checked independently, not GH. |
| R11v5E4 / R24v6E1 | Independent enclosure §4, different central events; no claimed zero count. |
| S11b.1 / .2 / .3 | Perturbative reduction, Jordan focusing and closed continuation checked separately §7. |
| S12a / S10.5 | This is the correctness lane only. Require independent same-digest physical review with its own calculation. |
| S12b | Derivations and independent checks below, static chronology §7. Clean reproduction and comparison remain distinct. |

R10, R12–19 and unrelated sibling requests have no disposition change here. **Hold external release.** No inherited approval, peer review, specialist approval or claim that a new result entered either frozen target.

## Appendix. Self-contained independent calculation

Run the following as standard input to `bun -` (Bun 1.5.0; no imports, external data or files). I executed this body in isolated Bun evaluation with output captured by a space-joining console. The first block uses integer endpoint pairs in units $2^{-150}$, signed outward rationals, four-corner products and exact sums. For $x\ge128$, $e^{-x}<2^{-150}$; otherwise $x/512\le1/4$ and the even alternating polynomial overestimates by at most $4^{-33}/33!<2^{-150}$. Lower one unit then square nine times. The first four rows are panels, slope numerator over 25, lower and upper bounds in units $10^{-24}$ **before** analytical error. The last check uses integer denominators for the two strict bracket comparisons per ratio.

The middle blocks are diagnostic, not interval proofs. The jet test divides out $f,f^2$, generates derivatives from the local reciprocal series and exponential recurrence, evaluates unboosted Ricci, Hessian and both curvature corrections to quadratic order from the conformal formulas, then transforms all entries. Arbitrary $C_u=17,C_x=29$ test identities, not DEC margins. The next rows use binary64, 70 bisections and 4096 midpoint nodes on the positive half with symmetry; no omitted central cell. They show $F_*,\varepsilon_*,\inf\mathcal F,\mathcal I,\mathcal K$ then observer component, followed for each offset by total, ratio, sum, field, increment, compensated sum. These direct Ricci sums lose trailing digits under cancellation. Next: offset zero, width parameters, equal-law scales and recipe ceiling, then two IV gap pairs with twice density and pressure sum, and negative-sign tuple checks. The integral calculation is independent of the sign proof. No evidence code is required.

```javascript
const check = p=>{if(!p) throw Error('mismatch')}
const k=150n, unit=1n<<k
function rat(a,b=1n){const x=a*unit/b,r=a*unit%b; return [x-(r<0n?1n:0n),x+(r>0n?1n:0n)]}
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]], scale=(a,n)=>n>=0n?[n*a[0],n*a[1]]:[n*a[1],n*a[0]]
const div=(a,n)=>[rat(a[0],n*unit)[0],rat(a[1],n*unit)[1]]
function mul(a,b){const p=a[0]*b[0], q=a[1]*b[0], r=a[0]*b[1], s=a[1]*b[1]
  let lo=p,hi=p;for(const x of [q,r,s]){if(x<lo)lo=x;if(x>hi)hi=x}
  return [lo>>k,-((-hi)>>k)]}
const one=rat(1n), sq=x=>mul(x,x)
function decay(a){check(a[0]>=0n); if(a[0]>=128n*unit)return [0n,1n]
  check(a[1]<=128n*unit); let x=div(scale(a,-1n),512n),v=one
  for(let j=32n;j>0n;j--)v=add(one,div(mul(x,v),j))
  v[0]--; for(let j=0;j<9;j++)v=sq(v);return v}
const d=rat(154997n,30000n), gamma=add(rat(1n,8n),div(d,6n)), coeff=scale(add(one,div(scale(d,-9n),31n)),2n)
function node(i,N,t){const h=N*N-i*i
  const y=add(rat(46n*N-t*i,25n*N),rat(N*N,h)), slope=add(rat(t,25n),rat(-2n*i*N**3n,h*h))
  const f=div(decay(y),1250n), z=mul(gamma,f), a=add(one,scale(z,2n))
  const u=decay(scale(mul(f,add(one,z)),2n))
  const b=add(mul(f,add(one,scale(z,4n))),scale(sq(mul(f,a)),3n))
  const j=add(add(one,scale(z,8n)),scale(mul(a,b),-1n))
  const l=mul(mul(u,a),add(a,mul(coeff,mul(u,j))))
  return div(scale(mul(sq(mul(f,slope)),l),-2500n),625n+t*t)}
function integrate(n,w){let m=BigInt(w.length-1),D=w.reduce((s,x)=>s+x),N=n*m/2n
  for(let j=0n;j<=m+1n;j++)check((j+1n)*w.reduce((s,x,i)=>s+x*BigInt(i)**j,0n)===D*m**j)
  for(const t of [0n,3n]){let a=[0n,0n];for(let i=1n-N;i<N;i++){
    const j=(i+N)%m; a=add(a,scale(node(i,N,t),j===0n?w[0]+w[m]:w[j]))}
    const b=div(scale(a,2n*10n**24n),n*D)
    console.log(String(n),String(t),String(b[0]>>k),String(-((-b[1])>>k)))}}
integrate(3072n,[41n,216n,27n,272n,27n,216n,41n])
integrate(2048n,[989n,5888n,-928n,10496n,-4540n,10496n,-928n,5888n,989n])
const E=[[0,-1,0,0],[-1,0,0,0],[0,0,1,0],[0,0,0,1]], ix=[0,1,2,3]
const sum=f=>ix.reduce((z,i)=>z+f(i),0),mat=f=>ix.map(i=>ix.map(j=>f(i,j)))
function dot(f,g){return sum(i=>sum(j=>E[i][j]*f(i)*g(j)))}
const tr=f=>sum(i=>sum(j=>E[i][j]*f(i,j))), box=(f,...p)=>tr((i,j)=>f(i,j,...p))
function prod(f,g,...p){if(!p.length)return f()*g();let [i,...r]=p
  return prod((...q)=>f(i,...q),g,...r)+prod(f,(...q)=>g(i,...q),...r)}
function quadratic(a,b,v,z){
 const H=(...p)=>box(v,...p),r=(...p)=>-6*H(...p)
 const S=(...p)=>tr((i,j)=>prod((...q)=>v(i,...q),(...q)=>v(j,...q),...p))
 const R=(...p)=>-6*(box(z,...p)+S(...p)-2*prod(v,H,...p))
 const h=(i,j)=>R(i,j)-v(i)*r(j)-v(j)*r(i)+E[i][j]*dot(v,r)
 const l=(i,j)=>-2*v(i,j)-E[i][j]*H(), l2=(i,j)=>dot(k=>l(i,k),k=>l(k,j))
 const th=tr(h),t2=tr(l2)
 return mat((i,j)=>{
  const G=-2*z(i,j)+2*v(i)*v(j)-E[i][j]*(box(z)+2*S()+R()/2+v()*r())
  return G+a/3*(h(i,j)-r()*l(i,j)+E[i][j]*(r()**2/4-th))+
   b*(l2(i,j)-2*r()*l(i,j)/3+E[i][j]*(r()**2/4-t2/2))})}
const fact=n=>n<2?1:n*fact(n-1),cnt=(p,i)=>p.filter(j=>j===i).length
let count=0
for(const a of [-1,1])for(const b of [-3,-1,1,2])for(const s of [-.75,-.5,0,.25,.625]){
 const l=1-s*s,D=l**-2, e=[1/l],f=[1]
 for(let n=1;n<=6;n++){e[n]=(2*s*e[n-1]+(e[n-2]||0))/l; f[n]=0
  for(let j=1;j<=n;j++)f[n]-=j*e[j]*f[n-j]/n}
 const F=f.map((x,n)=>x*fact(n)),K=-a-2/b,c1=-a*K,c2=2*b*(K+a)+c1-2
 const conv=(n,i,j)=>{let y=0;for(let k=0;k<=n;k++)y+=fact(n)/fact(k)/fact(n-k)*F[k+i]*F[n-k+j];return y}
 const Cu=17,Cx=29,p=n=>-Cu*conv(n,0,0),q=n=>-Cx*(conv(n,0,0)+conv(n,1,1))
 const jet=fn=>(...t)=>t.includes(3)?0:fn(cnt(t,0),cnt(t,1),cnt(t,2))
 const v=jet((n,u,x)=>u>1||x%2?0:(-a)**(x/2)*(u?-K*F[n]/2:F[n+1]*(1+K*a*x/2)))
 const z=jet((n,u,x)=>x||u?(u+x===2&&u!==1?(x?q(n):p(n)):u===1&&!x?2*a*p(n+1):0):
   c1*conv(n,0,2)+(c2-c1)*conv(n,1,1)/2-conv(n,0,0)/2-a*q(n)+4*p(n+2))
 const M=quadratic(a,b,v,z),j=4*s*s,h=6*s**4-2,J=l**4+j
 const T=-2*Cx*J+3*K*h+(-7*a+2*b+(4*a-2*b)*(K*K/2+(K+a)**2))*j
 const A=2*(h*h+l**4*(j+h)),B=2*Cu-2.5*K*K
 const C=(5*K+a*K*K)*h+(2*K+a*K*K-b*K*(K+2*a))*j
 const L=2*Cx*J+(4*K+2*a*K*K)*h+4*K*(K+a)*(b-a)*j
 const goal=[[A,C-T,0,0],[C-T,B,0,0],[0,0,T+L,0],[0,0,0,T]]
 const scale=[1/D,D,1,1]
 for(const i of ix)for(const j of ix){check(Math.abs(M[i][j]*scale[i]*scale[j]/D**2-goal[i][j])<1e-8); count++}}
console.log('quadratic jet entries',count)
const {exp,log,PI,acosh,sqrt,max}=Math, show=(...xs)=>console.log(...xs.map(x=>x.toPrecision(10)))
function root(f,l,h){for(let i=0;i<70;i++){const x=(l+h)/2;if(f(x)<0)l=x;else h=x}return(l+h)/2}
function pulse(d,F){const g=1/8+d/6,A=F+2*g*F*F,B=2*A-F,U=exp(-F-A)
 return {A,B,U,r:-6*U*(B+A*A),cap:max(6*U*(B+A*A),3*d*U*B,d*U*(B+2*A*A))}}
function integral(d,m,q,n=4096){let I=0,K=0,H=0
 for(let i=0;i<n;i++){const s=(i+.5)/n,x=1/(1-s*s),p=-2*s*x*x,L=-2*(1+3*s*s)*x**3
  const {A,B,U,r}=pulse(d,m*exp(-x)),C=B-A*A,R=-2*(C*p*p+A*L),h=-4*U*(A*A*C*p*p+A*B*L)
  I+=U*R; K+=U*r*R; H+=U*h}
 return [I*2/n,K/I,(I+(1+q)*K/3)*2/n,(q*K/3-d*H)*2/n,-1-q-3*I/K]}
for(const r of [1,31/9]){const F=root(x=>pulse(r,x).cap-.01,0,.002),m=F*exp(1)/2
 const [I,K]=integral(r,m,-1); show(F,m,1+pulse(r,F).r/3,I,K)
 const j=.9,l=1/(1-j*j),{A,B,U}=pulse(r,1.9*m*exp(-l))
 show(PI*(r===1?360:20)*U*(B+2*A*A-8*(B-A*A)*j*j*l**4+4*A*(1+3*j*j)*l**3))}
const D0=31/6-.0001,q0=-9*D0/31
for(const m of [1e-5,.0008])show(...integral(D0,m,q0),integral(D0,m,6*D0/31)[2])
show(root(x=>integral(D0,.0008*exp(x),q0)[2],-4,0))
const L=log(2),t=root(z=>4*z-(L+(1-L)*z)*(1-z),0,1),z=(5+sqrt(17))/2
show(t,(L+t/(1-t))**2/sqrt(t),24*exp(z)/(z*z*(z-1)**2))
const delta=1e-47/acosh(2),f3=25/16*(16/9)**3*exp(-4/3),Rss=-2*1e-65*f3/delta**2
show(Rss,1440*PI*Rss,360*PI/delta**2,1/((48+2*10027.25)*32*4*(40+6700*exp(2))*160500**2))
for(const [x,y,w] of [[.27,-.27,.01],[.64,.64,.01]]){
 const A=x+y-1.5,T=2*A+x+y,J=2*(A*A-w*w)+x*x+y*y,P=z=>z-T/2+z*z-2*T*z/3+T*T/4-J/2
 const h=P(A)-w*w;show(P(x)-h,P(y)-h,-2*h,P(x)+P(y))}
let np=0
for(let t=-2;t<=2;t++)for(let x=-3;x<1;x++)for(let y=x;y<2;y++)for(let z=y;z<=2;z++){
 const s=t+x+y+z,u=2*t-s,H=y+z-2*x,D=u-3-H,J=t*t+x*x+y*y+z*z
 const p=i=>12*i-6*s-12*i*i+8*s*i-3*s*s+6*J
 check(p(t)===6*u-u*u+2*((y-x)**2+(z-x)**2+(y-z)**2))
 check(p(t)+p(x)===2*(9+3*(y-z)**2+D*(u+3+H+4*x)));np++}
console.log('Euler tuples',np)
for(const [n,lo,hi] of [[9n,16662n,16663n],[31n,9670n,9671n]]){
 // d=n/9, F=l/10^7. A, B, t=2W over the same denominator h.
 for(const i of [lo,hi]){const v=10n**7n,h=216n*v*v,g=27n+4n*n,z=g*i*i,y=216n*i*v
   const A=y+2n*z,B=y+4n*z,t=2n*y+2n*z
   const P=6n*h**3n-6n*t*h*h+3n*t*t*h-(i===hi?t**3n:0n)
   const b=n===9n?18n*(B*h+A*A):n*B*h
   check((100n*b*P>18n*h**5n)===(i===hi)&&100n*b*P!==18n*h**5n)}}
console.log('strict cap comparisons',4)
```

Observed output:

```text
3072 0 -3765726135 -3765726134
3072 3 3745929793 3745929794
2048 0 -3765726135 -3765726134
2048 3 3745929793 3745929794
quadratic jet entries 640
0.001666212044 0.002264616961 0.9966666667 -0.000004199886233 5.997339333
-74.87368359
0.0009670018348 0.001314291758 0.9980626445 -0.000001415242232 6.001466938
-2.414207230
-8.191766108e-11 6.000027369 -4.382858239e-15 -1.447184023e-9 -0.00002675148551 -4.095866291e-10
-5.243989040e-7 6.002185544 1.605561225e-10 -0.000009264206928 0.0001530301253 -0.000002622738278
-1.837543486
0.1563162983 1.951676073 8.704909593
-8.027252309e+29 -3.631443391e+33 1.961535422e+97 3.044916331e-22
3.133000000 1.513000000 1.645800000 3.000200000
0.7397000000 0.7397000000 1.500000000 -0.02060000000
Euler tuples 240
strict cap comparisons 4
```
