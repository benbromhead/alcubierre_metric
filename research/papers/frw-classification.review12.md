<!-- review: correctness 5953222a30ed5ec0bd5417a4371af8fc96303b88df59fd74d5b29f3de0d592f2 -->
# R19 v6 — correctness review

**Role:** independent mathematical correctness agent, not peer review. **Verdict: minor revision; HOLD external submission.** I find no counterexample to the two scalar clauses or to the new whole-time classification under the stated global hypotheses. The latter is a substantial **analytical** argument. It is not a corollary of monotonicity alone. I checked the most delicate new quantitative margins separately below. Independent clean proof replay, unresolved historical comparisons, and human review by a specialist in quantum field theory on curved spacetime remain outstanding. No script from the archive was run.

## 1. Evidence and requested changes

I hashed [the reviewed file](frw-classification.md): SHA-256 **5953222a30ed5ec0bd5417a4371af8fc96303b88df59fd74d5b29f3de0d592f2**. Line numbers below refer to these bytes. Earlier adverse evidence: [v5 correctness](frw-classification.review8.md) 89c704d38b888dc2223ead804c03e258a8cc476aea889527acd2f108197ddd85, [v5 physics](frw-classification.review9.md) 90a36e0da3129c881b9fe9dce8cdec1d53dacbb3796532e172ed666bdcef1ef1, [04:00 disposition](../../logs/20261229T040002Z.md#frw-comparison-review) 0551046fa15be12fa883c4673b06691aedd036564964f795601e46bc75d0a289. I also compared the [07:00 turn](../../logs/20261229T070002Z.md#a-scalar-that-turns-rather-than-crossing), [08:00 classification and speed](../../logs/20261229T080002Z.md#a-whole-axis-classification-without-an-integral-assumption) and [09:00 WEC check](../../logs/20261229T090002Z.md#L107) (SHA prefixes a1250712b5c0, e923e3f7dac6, 39a3cb959859). These are inputs to criticism, not independent proofs.

**R19v6M1 — notation and normalization, minor.** At line 217 $d_f$ is a time-dependent denominator; at 626 it counts a per-copy numerator. Rename the latter. The key's $h$ as a rate scale does not say that $h$ in the signed flat control is **twice** the asymptotic rate, unlike the speed comparisons; use a different name there. The key's $P_b$ as “scalar product” is the dimensionless scalar-curvature product, not a bilinear form. Keep these distinctions in the single key, including units of $C_r$; do not edit frozen comments to accomplish this.

**R19v6M2 — scope of the abstract and contact argument, minor.** Lines 7–9 now give the bracket, transfer units, line and closed diagnostics. The standalone sentence “The chart amplitude test $A\le9/11$ is unchanged” belongs to the **flat staticity** clause under the preceding global NEC and complete-geodesic hypotheses, not all charts. Say this there, and add that the improved flat example has **negative** limiting coupling ($-.76230742$) and $D_2>1.14429$. In line 357 make the contact argument explicitly a minimization of $A$ over the two coefficients for a **fixed speed**, not the global infimum. The caps enclose a compact rectangle because both geometric suprema are positive and finite for this speed. A strictly positive continuous $w_b$ on the closed interval would retain slack under a small common decrease; a zero even at the limiting end kills transfer because $J_r$ stays finite. No assertion of optimal shape follows.

**R19v6M3 — end-proof exposition, minor.** Lines 215–243 are defensible, but state the two one-sided estimates that make the final dichotomy uniform: the positive-set integral of $(\log R_f)'$ is a **difference of boundary values of a truncated primitive**, and the constant multiplying $\sqrt{\epsilon_1}$ in the slow-growth case must be fixed before choosing $\epsilon_1$. Details below. In the positive case the no-maximum statement is on the chosen future half-line's interior, not on the original whole axis. No new hypothesis is necessary.

**R19v6M4 — evidence qualification.** Retain the export versus replay distinction; publish the raw ordered record if reproducibility beyond input matching is intended. Keep [20]'s component-level comparison explicitly conditional on the typeset formula; my text extraction cannot verify every glyph of that scan. This does not bear on the direct tensor calculation.

| Symbols in this review | Single meaning |
|---|---|
| $G,T^Q,D$ | Einstein total, prescribed local term, residual $G-T^Q$ |
| $a,H,k,X,Y,U$ | scale, logarithmic rate, reference curvature, $H^2+k/a^2,\dot H-k/a^2,Y+2X$ |
| $f,F,\rho,p,N$ | $1-2\alpha U$, $f-2\beta X$, residual density, pressure, sum |
| $\ell,\eta,v,L$ | affine parameter, conformal time, inverse scale, conformal duration |
| $A,D_j$ | joint scalar/Ricci amplitude; relative order-$j$ normal variation of $Y$ |
| $b_9,a_H,\chi,C$ | $\beta+9\alpha,-\alpha,\beta/\lvert\alpha\rvert,2\beta+4\alpha$ |
| $s_f,u_f,v_f,n_f,p_f,E_f,R_f,I_f$ | §3.1 rescaled clock, rate, rate derivative, null sum, log derivative, energy, positive ratio and log growth |
| $M_0,K_0,Z_m,J_m^{\rm det}$ | §3.2 multiplier size, clipped ratio, scaled multiplier and join determinant |
| $h,y_b,g_b,P_{b,0},r_b,w_b,J_r$ | speed asymptotic rate, squared normalized rate, speed, factored speed, normalized density, reduced sum, $a^4(1-y_b)$ |
| $C_r,C_*,N_r,\rho_r$ | signed added radiation coefficient, NEC ceiling, changed residual sum and density |
| $x_c,z_c,l_c,L_d,d_{\rm sl}$ | §5.3 cosine squared, sine, distortion factor, divided difference, threshold slack |
| $\epsilon,\sigma,u_*,b_*$ | normal signature, closed rate, $\lvert\alpha\rvert\sigma^2,\beta\sigma^2$ before mirroring |
| $\ell_P,G_{\rm N},\kappa$ | Planck length, Newton constant, coefficient of the full Lorentzian matter-action addition |

## 2. Reduction, global signs and splitting

Starting from $g_{nn}=\epsilon$, $g_{ij}=a^2\gamma_{ij}$, $\mathrm{Ric}(\gamma)=-2\epsilon k\gamma$, I get $\Gamma^n_{ij}=-\epsilon Hg_{ij}$ and $\Gamma^i_{nj}=H\delta^i_j$. The normal Ricci component is $-3(\dot H+H^2)$; the slice Ricci tensor is $-\epsilon(\dot H+3H^2+2k/a^2)g_{ij}$. Thus the mixed pair is $-\epsilon(3X+3Y,3X+Y)$, $R=-6\epsilon U$. Applying the connection to $dR$ gives the mixed Hessian pair $-6(\ddot U,H\dot U)$. Contract with multiplicities 1 and 3. With coefficients $(-\epsilon\alpha,-\epsilon\beta)$ I obtain residual entries $\epsilon(\rho,\rho-N)$ and $D_{ll}=N(l^n)^2$; the independent executable check in §8 includes the traces and conservation. The Schouten metric coefficient is $-\epsilon X/2$ by the slice entry and unique by rank; the corresponding Ricci eigenvalue is twice that plus $R/6$. One cannot differentiate arbitrary decomposition witnesses. It is the Hessian of **$f$**, not $F$, in (1). The substitutions $\dot X=2HY,\ \dot U=\dot Y+4HY$ give (2) through $H=0$. No division by a vanishing speed or assumed equation of state.

**Clause I.** Reflection reverses $r$ but not either conditional sign. Once $Y>0,r\ge0$, the strict derivative of $r$ makes $a^4Y$ nondecreasing on that component and rules out its finite right end. If $X+Y/2$ stayed negative, $a^4Y< -2ka^2$ forces $k<0$ and a positive lower scale bound, contradicting the increasing energy. Positive $Ha$ then follows from the lower bound on its derivative while $a$ is nonincreasing. The two barriers in (4) give $\dot a^3\ge d a^4$ with $d>0$, so $a^{-1/3}$ reaches zero in bounded time. Pointwise derivatives and compact-interval mean values suffice. On $|t|<1/2$, $H=t,\alpha=1/4,\beta=k=0$ instead gives $F=1/2-t^2,N=1$; the analytic continuation loses the sign and both cut affine ends are finite. The whole-axis conclusion is substantive, but its signs can be vacuous on the result.

**Clause II.** The derivative on each bracket is $\partial_t-3H$. This cancels the mixed $\alpha H^2\dot H$ in $\dot\Omega$ and gives $-81\alpha H^3/2$ in the second derivative bracket for $Q$. Only **global** $N_0\ge0$ and $b_9\le0$ give the displayed sufficient monotonicity test. For $H=-t^3,(\alpha,\beta)=(1,-9)$ I get $N_0(0)=-12,N_0(1)=246$, opposite signs of $\dot\Omega$ despite I. Constant positive $H$ at zero couplings has strictly decreasing $\Omega$ and finite past affine length. $H=2+\sin t$ gives $N_0(0)<0$ yet strictly decreasing $\Omega$. Thus neither necessity nor automatic constancy nor a sign of $\dot Q$ follows. These controls and the equality implication match the quantifier order in the target.

**Geometry.** The affine first integral $a\,dt/d\ell=1$ needs a nonzero tangent and orientation. One complete flat geodesic implies both divergent integrals of $a\,dt$; *full* Euclidean slices extend each projected straight path, which minimizes every segment. This supplies null completeness and a line, unlike a cut or an arbitrary quotient. For $\beta=0$, global $f>0,N\ge0$ give $\mathrm{Ric}^5_{-\log f}(l,l)=D_{ll}/f$; for nonzero $\beta$ the extra $2\beta XR_{ll}/f$ obstructs that inference. [1] does not safely remove the weighted-length issue: even positive weights can be integrable. Directly differentiating $Z_f=2H/a+\partial_\ell\log f$ gives the two negative squares and $-N/(a^2f)$; $3(\theta^2/2+v_{\log}^2)-(\theta+v_{\log})^2=(\theta-2v_{\log})^2/2$. Either nonzero sign contradicts a complete end by reciprocation. This is not a proof from (3).

For $Y\le0$ open profiles cannot persist: past exponential decay in the expanding orientation forces $\dot a^2\ge-k/2$ eventually. In flat space nonincreasing $H$ costs a tail unless zero; the exponential patch embeds in de Sitter. On a full round slice a line implies $L\le\pi$ by the antipodal shortcut. The derivative of $v/\cos\eta$ in $\tan\eta$ is nondecreasing. The two divergent cosmic tails supply sequences approaching zero for $v$ at both ends, excluding a shorter strip; at full length a nonzero slope gives a positive lower bound for $v$ at one pole, impossible. These are geometrical steps beyond I.

## 3. Attack on the whole-axis flat extension

I checked the stronger argument without using the absolute-integrability or bounded-rate alternatives. At $\alpha=0$, clipping around zero works even when $1-2\beta H^2$ changes sign elsewhere: the derivative of the clipped absolutely continuous function is nonpositive a.e., and either nonzero sign implies a missing affine end. For $\alpha\ne0,b_9\le0$ a nonzero $\Omega$ can be made strictly negative on a future half-line by reflection and monotonicity. Then $J_f=a^3\Omega\le-\varepsilon_f a^3$. Against a translated compact bump all derivative terms of $J_f$ integrate onto the bump; if $H\to0$ and $a$ stays bounded below this is impossible. No convergence of high jets is needed.

* **Positive first coefficient.** At a nonnegative interior maximum $\dot B_f=\ddot H\le0$, contradicting $\dot B_f\ge c_fa^3+H/\alpha$. A final nonnegative half-line would give $b_f'''\ge3c_f b_f^2$ for $b_f=a^3$ with the first two derivatives nonnegative, hence a summable doubling time. Repeated nonnegative excursions between negatives would have a forbidden maximum. Thus eventually $z_f=-H>0$, with liminf zero by completeness. Either small interior minima occur arbitrarily late or a nonincreasing tail tends to zero. On that tail $-\dot z_f$ is integrable; after a negative value an upward first crossing of a less negative level has $\ddot z_f\ge0$, or one uses a stationary point. Thus the limsup of $\rho$ on the selected sequence is nonpositive. Conservation makes $\rho$ nondecreasing, giving $\rho\le0$ throughout the tail. The derivative of $\dot z_f-3z_f^2/2$ is then at least $z_f/(2\alpha)$. The primitive cannot become positive by quadratic blow-up, so $z_f$ is integrable; its lower primitive bound prevents large values by the same comparison, giving bounded derivative and decay. This gives the bump contradiction.
* **Negative first coefficient, finite limit.** Direct differentiation gives $\dot\Psi=N+6a_H\dot H^2$. If the future limit is finite, unit-interval oscillations of $H$ are $o(1)$ by the square integral. Subtracting the initial constants in the bump means leaves derivative errors $o(1+|H|)$, insufficient even against a linear $P_H$ when $\beta=0$. Hence bounded $H$; connectedness of the tail cluster set and the finite polynomial level set give convergence. The bump inequality bounds $a$ above via unit ratios. Completeness eliminates a negative limit and the upper scale bound eliminates a positive one. Thus $\Psi\uparrow0$. The derivative of $\dot H+3H^2/2$ is bounded by the formula for $\Psi$ and its unit means are bounded, giving bounded $\dot H$. In integrating the resulting lower bound for $H$, the $\ddot H/d_f$ term has bounded endpoint terms and error proportional to $\int H\dot H^2/d_f^2$ with $d_f\ge1$ eventually. This yields the missing positive lower scale bound.
* **Negative first coefficient, divergent limit.** Since $\Psi\ge1$ eventually, the new clock is infinite. I get $p_f=n_f+6a_Hv_f^2$, cancellation of $-3u_fv_f^2$ in $E_f'$, and $R_f=1-6a_Hu_f(v_f+2u_f^2)>0$. The positive part of $u_f$ is bounded by the derivative comparison there. Because $n_f\le p_f$, damping gives a global upper bound on $E_f$; thus $v_f^2=O(1+u_f^4)$. The one-sided bound $(u_f^2)'\le1/(4a_H)$ follows by maximizing $2u_fv_f-4a_Hu_f^2v_f^2$. In particular $R_f$ grows at most polynomially, without a claimed lower floor. On $u_f>0$, when $12a_Hu_f^3>1$ the upper limit for $v_f$ is negative; substituting it into $v_f^2-3u_f^4+u_f/a_H$ gives the stated square, at least $v_f^2/4$. The difference from $v_f^2/4$ increases with its square. The other range is immediate. This proves $E_f\ge v_f^2/8$ there even on $b_9=0$.

Integrate $(E_f)_+'$ over **all** signs: it has no positive contribution on $u_f\le0$. On the positive set $R_f$ is bounded above so $\int_+n_f=O(I_f)$ and $\int_+v_f^4=O(1+I_f)$. For R19v6M3 use the locally absolutely continuous function $\mathbf1_{u_f>0}\log R_f$: it vanishes continuously at each internal boundary, with bounded derivative on any compact clock interval since $R_f>0$ there. Its final value is bounded above, and its initial value fixed. This justifies the upper estimate even for infinitely many components. Cauchy–Schwarz now gives the displayed square-root cost. If the unit-interval lower bound failed, small $\int|u_f|$ and the one-sided derivative bound imply uniformly small $u_f$ on the latter halves. There $R_f,v_f$ are bounded; $\int n_f\to0$, $\int p_f$ and $\int|v_f'|$ are bounded. Integrating $v_fu_f'$ by parts then yields $\int v_f^2\to0$, hence $\int p_f\to0$. Testing the second differential equation inside those halves gives both zero and $-1/(2a_H)$ as the distributional limit. Finally the slow branch has $\log(a/a(0))\le[-c_1+\epsilon_1+C_1(\epsilon_1+\sqrt{\epsilon_1})]s_f+o(s_f)$ with $C_1$ independent of the chosen cutoff. The fast branch uses $a\,dt/ds_f=(R_f/(-\Omega))^{1/3}$. These **pointwise** alternatives control even arbitrary switching. Both imply a finite affine tail, contradiction.

The converse needs $\alpha\ne0,b_9>0$: choose the side of 3 giving $\alpha(3-\nu_b)>0$ and retain positivity of the other endpoint coefficient by continuity. Then take the rate large. Full affine tails, $\int\dot H\,dt=2h$ and $a\ge1$ give a negative finite total average. This is existence, not WEC. For $\alpha<0,\beta>0$ the density barrier above $\beta H^2=1$ uses the favorable time direction; the relaxed drag is valid only while $|H|$ is nondecreasing, preserved by positive second derivative at a prospective stop. With NEC the monotone bounded-rate argument applies. For positive $\alpha$ the two power choices and A08a.30 cover the stated WEC interval, interpolating in $\alpha h^2$, not in the ratio; no necessity above $617/100$ follows.

## 4. Bounds, transfer and geometry

**Flat.** The pointwise spatial eigenvalue bound alone is not the bound on $H^2$: use whole-axis quadratic comparison to obtain $3|\beta|H^2\le A$, similarly $12|\alpha|H^2\le A$. Then $F\ge1-A$. The multiplier denominator stays separated from zero since $f\ge1-c/3$. Differentiating the numerator gives $-N+3H\dot f+4(1-r_m)\beta H^2\dot H$. In normalized jets the determinant decreases with $v_0$ and is concave along either active upper segment. For $K_0<1$, $y_0\le1$ gives the first line, $v_0+h_0\le y_0$ the second. At one use $2\alpha T_0/\beta\le T_0/2$ for $v_0>0$, **not equality**. The upper edges meet at $(2K_0-1,2-2K_0)$. At $K_0\le2/3$ the null correction vanishes and the least quadratic parameter exceeds .57. In each other band $Z_m$ is affine; endpoint tests give positive $Z_m,M_0K_0-Z_m,s_m(2-Z_m)-67/125$. The left-vertex margin after multiplying by its positive denominator is $3s_m10^{-6}$. I independently computed the three join minima of the degree-four controls (§8), including the narrow middle band. Since the estimates persist on each compact piece, one common increase of $M_0$ is allowed. Uniform coercivity and both affine tails force the multiplier to vanish by reciprocal comparison. Thus the lower bound is **strict**; the obstruction at $189/95$ is to a multiplier family only.

For the second III pair I formed the density polynomial first, then used $w_b=-r_b'/3$ (continuous also at the bounce). The observed lower controls in §8, together with the slope tests, support $A<2.47975$ and DEC. The time product is 2.47974931813245. The subtracted scalar cap is positive for this pair but **negative on part of A08a.15**, as expected. No numerical optimum is being used. For transfer one subtracts $4C_r/(3a^4)$ from $N$, not from $G_{ll}$. With a simple speed zero, $\log J_r$ has derivative $-(P_{b,0}-2)/[(1-y_b)P_{b,0}]$. The old 2.243 yields zero allowance even after scaling. For the other three speeds the upper bounds on $-\log J_r$ in §8 give lower bounds .8, .8, .6 for $J_r$. Multiplying the lower controls for $2P_{b,0}w_b$ by $.75$ and the relevant bound gives the A08a.15 sufficient ceilings 80, 30, 2, .2 and second III ceiling .075 in millionths. These bounds belong to distinct coefficient pairs. The changed density-minus-half-sum loses only $C_r/(3a^4)$. The angular field derivative squares to $2w_r^{\rm fl}/P_{b,0}$, so the limiting curvature divided by $h^2$ is $P_{b,0}(1)(3-P_{b,0}(1))$, namely 1.697951, 2 or 2.09. This is not an interior minimum, trace mass or stability theorem. I did not certify the quoted large negative interior sample as an extremum.

**Closed exclusion.** In conformal time $r=v^2U'$, $(vW)'=W^2-Y$ and the cubic bracket has derivative $W^2\Xi/3-XY$, giving (6). Both one-sided zero limits matter. Bounded $X$ gives Lipschitz $v$ tending to zero on the finite strip; the NEC inequality has upper quadratic term $-6Y^2$. Signed unit means provide two separated mean-value points; integrate the one-sided bound on $(a^3\dot Y)^{\displaystyle\cdot}$ forward a bounded time and reflect. This yields bounded $\dot Y,Y$, not an assumption of bounded absolute means. Finite $A$ supplies bounded $U$ here; control of $H$ and finite height then bound $v$. The density-only excess argument first excludes $Y\ge0$ above $1/\beta$ by growth of $U$, then sends each excess to a turn where the cosine lower comparison keeps a uniform distance from either end. Thus a maximum must occur in a compact set; at $H=0$ the two-point arcsine equality forces a cosine of negative density. No WEC conclusion from NEC alone.

On noncosines with regular ends, approaching the supremum of $X$ by penalization justifies $3\beta S_X\le A$ and under WEC $\beta S_X\le1$. The shifted coefficient $4-17/(2\chi)$ equals $1,11/3$ at $17/6,51/2$ respectively; $a_Hv^2/2>0$ keeps strict positivity at equality. For the independent half-floor, strict $CX>1/2$ forces positive $Y$ and then Riccati blow-up in the expanding orientation. Hence $CS_X\le1/2$, $\Xi\le6S_X$ and $B'\ge4a_HY^2$. A negative $B$ forces $r$ bounded below at the left; integrating $(Y/v^4)'=r/v^6$ over an initial length proportional to $v$ contradicts the lower bound on $Y$. Reflection gives the other sign. This derivation does not silently impose regular ends or treat $F>0$ alone as a half-floor.

**Witness checks.** I independently expanded the center: write $j=1-2q_1/1000$, $X_c=(1000/K)^2$, $Y_c=j-X_c$. Then $\widehat Y''(0)=-2-24(q_2/1000-q_1/1500-q_1^2/(2\cdot10^6))+2jX_c$ in scaled proper time, $\widehat U''(0)=\widehat Y''(0)+4jY_c$. At paired endpoints the smallest central calibrations by row are approximately 5.46228, 5.55706, 5.63681, 5.18953, 5.51450. The least center second-ratio tests by row are .27620, .20572, .15054, .47042, .37632, using the §5.1 denominator certificate. These are lower witnesses, not derivative maxima. The largest center necessary ceiling for $\gamma_r$ among the ten is about .00435704. The uniform bound (14) loses at most $9.36\cdot10^{-7}(1-\xi)^2$ at $10^{-7}$; .005 fails at the center. Equation (15) follows by positive clearing, and interpolating fractions requires weighting by $b_*$; an infimum need not interpolate. I did not independently rerun every depth-12 absolute threshold or the whole eighth-cell closed certificate. The precise interpolated extrema remain conditional on those finite checks.

The manuscript's sufficient bounds are $\inf F\in[.0065,.04),[.01,.09)$, $A\in(1.8,2.1],(2,2.3]$, $D_1>.24,.30$ and $D_2>.15,.37$ respectively. At the center alone the least time products by group exceed 1.846 and 2.082. Neither group is small **and** slow. For the original flat speed $A\in(2.4929,2.493)$, $\inf F=-.753125$, $D_1^2>.34$, $D_2\ge1.2138885$; for III even the better pair has $D_1^2>.31957$. Derivatives use ratios of suprema, not evaluation at zeros. The second active length worsens these tests. For the signed closed small control the $58hL_c,360(hL_c)^2$ tests and $A<1.3\cdot10^{-5},\inf F\ge.999993$ pass, **but not original residual NEC**. Likewise the signed flat control with $m_f\le.001$ gives $A\le.003$, $\inf F\ge.9985$ and both larger-length ratios below .025 and .003, respectively. These are changed-law diagnostics.

**Cuts and extension.** The closed height integral uses the binomial moments of even sines. Each listed height is below $\pi$, so all designated segments minimize even in the full sphere. An outward normal ray near the missing equator has finite length to the cut, and nearby diamonds leak. The covered wall is different: $s=0$ traps a null fiber geodesic reaching the Poincaré horizon in finite affine time, while diamonds can approach $y=0$. Its designated line has $d\ell=b\,ds$ and is a straight conformal ray; in the cover it lies on the spherical spatial image at $\zeta=0$, still minimizing, but diamonds approach $\zeta=\pi/2$. For both lines the integral is $-2\int W^2d\eta<0$ by the two boundary terms, finite absolutely by bounded $Y$ and finite height. Integration of (6) gives (7) with the stated factor 3. Completeness of the full sphere and Euclidean bounces follows by bounded speeds on finite affine intervals; for the wall use the **signed** fiber norm, bounded $b^{-2}$, and the complete lifted quadric geodesic, not a positive-definite speed estimate. The full extensions exclude smooth connected proper same-dimensional extensions by a short boundary geodesic. Only the sphere and full flat bounces here are globally hyperbolic. No general low-regularity assertion or globally single pullback on the extensions follows.

## 5. Matter tests, sign convention and scalar turn

In order NEC/WEC/DEC/SEC, a 0 means failure somewhere, not pointwise failure everywhere. $V(d)=(1,[d\ge0],[d\ge0],[d\le0])$. No assignment to an unspecified state is inferred.

| Case | $G$ | residual | prescribed model |
|---|---|---|---|
| Minkowski |1111|1111|1111|
| Cosine / exponential of rate $h$ |1110|$V(1-\beta h^2)$|$V(\beta)$|
| Einstein static, $d_s=(\alpha+\beta)/a^2$ |1111|first three iff $2d_s\le1$, SEC iff $d_s\le0$|all iff $d_s\ge0$|
| Zero-sum powers, listed non-power flat flows, closed rows, their stated strict positive transfers |0000|1110|0000|
| Spatial mirrors |0000|1001|0000|
| Short $H=t$ cut |0000|1101|0000|
| $H=-t^3$ |1100|0000|0000|
| Zero-coefficient cosh and sinusoidal controls |0000|0000|1111|
| Whole-axis I alone |11??|????|????|
| Signed small controls before change |0000|0000|see below|
| Signed small controls after sufficient negative change, including closed equality |0000|1110|0000|
| Zero-coefficient closed average-only changed control |0000|0000|0000|
| Unspecified physical state |—|—|????|

The general positive-$\dot H$ powers under residual NEC have $G,T^Q$ both 0000; residual WEC iff $\beta h^2\le1$, DEC iff $\min(r_b-g_bw_b)\ge0$ and SEC iff $\min(3g_bw_b-r_b)\ge0$, including limiting endpoints. The mirror has density $p$, normal pressure $\rho$ and transverse pressures $-p$; SEC uses $\rho-p$, not the cosmological SEC combination. Radiation by itself is 1111 for nonnegative coefficient and 0000 for negative. On the signed flat control original-model NEC iff $\alpha\le0,2\alpha+\beta\le0$, WEC and DEC iff in addition $\beta\ge0$, SEC iff both coefficients nonpositive. For the signed closed model at $x_c=0,1,5/6$ the necessary inequalities are $2\alpha+\beta\ge0$, $(1+\delta_c)\beta\le(4-6\delta_c)\alpha$, and $\alpha\le0$ respectively; hence 1111 only at zero, 0000 otherwise. A negative endpoint quotient gives a finite violation by continuity.

For the signed closed family the angular integral is $-7\pi\delta_c^2h^2/8$. At zero couplings the average threshold scales quadratically, the pointwise threshold as $6\delta_c/(1+\delta_c)^3$. With small products, the positive quotient derivative gives the center maximum. I obtain 8272.82763264 and .20786816 (rounded) for the displayed norm majorants on $Z_c$ and the deviation of $\Pi_c$. The divided difference of a degree-$j$ monomial has second derivative norm $j(j-1)(j-2)/3\le2^j$, so the .22 margins hold. At equality $\dot\phi$ must change sign for a smooth turn; dividing by $\dot x_c$ off zero and extending gives $\partial_c\phi=-l_c\sqrt{2\delta_cL_d}$, nonvanishing. Thus the same field value on the two arms gives the same potential. Substitution into the scalar equation produces $B_d$ with the **minus** logarithmic derivative; the bounds in §5.3 give $1.8<V_{\phi\phi}/h^2<2.2$ on the attained interval. For positive slack the central log-speed coefficient instead gives $-h^2(1+\delta_c)^2[1+4\delta_c/(1+\delta_c)+L_d(1)/d_{\rm sl}]$. Its divergence is consistent with the unsigned limit's opposite forces at the join. Do not infer a smooth monotone solution at equality. On the five strict closed rows it is the angular **derivative** that is extended periodically, not the field; the wall potential is reversed. All are designed classical residuals.

With $\hbar=c=1$, $\ell_P^2=G_{\rm N}$, the absorbed coefficients have dimension length squared. Varying the full $\kappa\int\sqrt{-g}R^2$ in the matter action gives $2\kappa H^{(1)}$ physically, therefore $\Delta\alpha=-96\pi G_{\rm N}\kappa$, $\Delta\beta=0$. The Weyl variation independently gives $-12\kappa\Box R$ before absorption. With real scalars, Majoranas and vectors the two numerators in units $\ell_P^2/(360\pi)$ are $(n_s+3n_M+\nu_v n_v,n_s+11n_M/2+62n_v)$, $\nu_v=-18,+12$. Going from +12 to −18 costs $\kappa=1/(1152\pi^2)$ per vector; compensating an already chosen net law is different from changing it. The 12- and 8-scalar lists with one vector give $(-6,74),(-10,70)$ versus $(24,74),(20,70)$. Central $R\ell_P^2$ is about $113.13,129.07$ per single copy; at fixed dimensionless shape divide by the copy count, requiring at least 114,130 respectively below unity. The flat $9/4$ match with 28 scalars plus one +12 vector gives $(40,90)$ and $m_c h^2\ell_P^2=2\pi$ for the power. For the improved III pair scalar-only matching requires $n_s h^2\ell_P^2=360\pi(.47253815)$ and $h^2\Delta\alpha=-.26823037$. No such list gives the mirror sign of $\beta$. Multiplicity does not reduce $A,D_j$; a trace, a positive coefficient, and a ground-state subtraction do not supply a state or validate an unreduced high-curvature branch.

## 6. Primary comparisons

Numbering matches §5.4. I opened these texts, not abstracts. Scanned/OCR limitations below are real qualifications.

1. [Primary text](https://arxiv.org/pdf/1707.09058v2) — pp. 2,4,15–16,20 (1.1), Thm 1.6(i), following paragraph, (4.5), Lem. 4.2(2) (4.7), proof before (5.4): finite dimension 5 escapes printed extra premise, but proof uses weighted completeness; weight here −log f.
2. [Primary text](https://arxiv.org/pdf/gr-qc/9503020v1) — pp. 14–15 (25)–(26) and contraction: horizon entropy expansion, not a flat completeness theorem.
3. [Primary text](https://arxiv.org/pdf/2605.18965v2) — pp. 4–5 (2.6), Thm 1 (3.4–5): total stress, boundary term and joint liminf versus independent endpoints.
4. [Primary text](https://arxiv.org/pdf/2608.29556v4) — p. 11 §VI Thm 1: complete generator and a unit transverse momentum-kernel direction at every time.
5. [Primary text](https://arxiv.org/pdf/hep-th/0202094v3) — p. 16 §5.2 Fig. 6: square versus tall, not a residual condition.
6. [Primary text](https://arxiv.org/pdf/gr-qc/0007021v2) — p. 11 Cor. 1: compact Cauchy, global hyperbolicity, null completeness, convergence and genericity; last fails on de Sitter.
7. [Primary text](https://arxiv.org/pdf/gr-qc/0703131v1) — p. 3 Thm 1.2: asymptotically de Sitter vacuum, line joining infinities, open subset containing Cauchy surface.
8. [Primary text](https://arxiv.org/pdf/2106.09037v1) — p. 6 Thm 1: complete connected zero-null-curvature base, bounded C² logarithm, not bounds on derivatives.
9. [Primary text](https://arxiv.org/pdf/hep-th/0602260v2) — p. 2 (4): both curvature and scalar potential flip.
10. [Primary text](https://arxiv.org/pdf/0809.0005v2) — pp. 10,15,17 (10),(21–22),(24–25), note 6: interval-dependent Casimir, omitted finite square term.
11. [Primary text](https://arxiv.org/pdf/1211.4628v1) — pp. 4–5 (16–18): derivative anomaly removed; no inference of a published error.
12. [Primary text](https://arxiv.org/pdf/0712.2786v3) — pp. 9–11 (3.2),(3.4–9): state separation, minus Euler term, Majoranas.
13. [Primary text](https://arxiv.org/pdf/hep-th/0010232v4) — pp. 7–8 (2.6–8),(2.15–16) and next paragraph: Dirac count, both vector schemes, Euclidean vacuum constant not arbitrary negative transfer.
14. [Primary text](https://arxiv.org/pdf/2308.11040v1) — pp. 9,12,14–16 (2.13a,b),(3.2a–d),(4.1–6b): same first and opposite third tensor, +12, separate radiation; large root rejected at fixed source.
15. [Primary text](https://arxiv.org/pdf/gr-qc/9211002v1) — v1 pp. 7,11,13–16 (2.3–6),(2.11–13),(3.5),(3.8),(3.12),(3.14): printed single contraction, perturbative branch, nonzero-speed division. Opposed forcing signs; journal unchecked.
16. [Primary text](https://arxiv.org/pdf/0705.3193v2) — p. 2 Condition 1: self-consistency, not an arbitrary conserved split.
17. [Primary text](https://arxiv.org/pdf/0708.0411v2) — pp. 2–3 (6–8),(15a): Jordan Hessian and separate inequalities, opposite displayed scalar sign.
18. [Primary text](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) — p. 3730 §§V–VI: perturbative constraints, not arbitrary matter.
19. [Primary text](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) — pp. 3313–14 (21–22) and cosmological-constant qualification: flat vacuum, not stability here.
20. [Primary text](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) — pp. 1954–55 (3–10), 1957–58 (32–38): scan supports matterless reduction versus de Sitter branch. Exact glyphs of (4),(9) not resolved reliably; coefficient-level comparison unchecked.
21. [Primary text](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) — p. 2695 lower notice on (3.3): initial time and time-symmetric probability correction only; ratio glyph unclear in extraction.

Fischetti–Hartle–Hu, Brown–Cassidy, Anderson I/II and journal Parker–Simon via APS PDFs returned HTTP 401; Starobinsky via DOI returned metadata. These are **unchecked**, including historical priority. A printed single contraction in [15] leaves an extra Ricci square in the trace versus the conformally flat variation identity. Do not extrapolate to a journal correction or an authenticated [20] action dictionary.

## 7. Public record and dispositions

At the [proof pin](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs) I fetched the eight §6 project sets, compared all **83** mapped inputs with receipt hashes and SHA256SUMS, including 27 split modules. All matched. The [target](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) and manuscript fence both hash to 7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c; [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) 163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6. Root types occur in their solutions. Lines 10–29,39–61 match §2: ordinary derivative premises on all reals, separate quantification, no asserted constant or endpoint theorem. Main 578 uses the flat and positive-alpha proofs. The target hole is not a submitted proof. Comparator selects only FRWRigid.frw_rigidity_kernels, Challenge/Main, nanoda enabled, permitted propext, Classical.choice, Quot.sound. Lean 4.35.0 and same nine resolved revisions throughout; [manifest](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/lake-manifest.json) SHA 8c1a327b2c9e481ba0f12d6b11e79a7aa10194e6f454ffe7adfed56c6610aed3. Mathlib tag input versus Lake full 56a005855ea17e0b0958f73ec801ae140b0a1679 resolved revision: preserve warning and pins.

Plain/paranoid accepted exit-zero source bindings in §6 order: 150/152, 79/91, 57/58+60, 146/148, 160/167, 120/121, 123/128, 155/161. Flat targets 291–305 and 277–285 require the law, field equation and complete nonzero null curve, not integrability for staticity. Closed 49–72 and 62–95 require two limits and strict calibration, not regularity of cosmological ends by fiat. Wide 48–64,108–128,187–191,209–222,251–262,274ff specify the signed tensors, real affine domain, absolutely continuous competitors, total integrability, positive pullback and pointwise Schouten predicate; roots negate universal implications, not full sphere or covered-wall assertions. Main 4475/5647 and static Main 3066/3882 agree with the latitude and log-radius maps. Wide2 274ff covers both signs separately.

[Paper path](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md) and raw revision hashes in UTC order:

- [v1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/993b318494bd0dfc29cdbd22353eda5d8ad858e5/research/papers/frw-classification.md) 2026-12-12T07:22:02Z — 0be3e7357931
- [v2](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/frw-classification.md) 2026-12-12T19:14:16Z — 6e2bf00142ab
- [v3](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/cdb6fd77ed6a23814e88e94fb07870c5cbb66b49/research/papers/frw-classification.md) 2026-12-13T03:30:07Z — e26a754dad89
- [v4](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/4264879b2963b6be59b4219a0f1e0fce52c299a5/research/papers/frw-classification.md) 2026-12-28T13:31:27Z — 02662d37bf56
- [v5](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/87e3f27df4623c8336a51146d569c2cf841acd93/research/papers/frw-classification.md) 2026-12-29T04:34:05Z — ea87cbb8423f

Both proof paths first show 8c403a4e at 2026-12-12 09:11:40 UTC, together after v1. Reported earlier internal creation, attempt 187, axiom audit, failed wide2 monolith 177 and missing successful split submission trail are **internal-only, not publicly replayable**. Summaries are not raw logs, package/checker bytes, authenticated chronology or clean replay. No v6 release inferred.

| Requests from [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md) and subsequent reviews | Disposition on this digest only |
|---|---|
| R19a/a.1,b,c,d; earlier M1–3/P1–4, v3 M1–4/P1–4 | Addressed: signs, endpoints, direct splitting, classical hypotheses, center bounds, action normalization, chart count and mirrors. |
| v4 M1–4/P1–4.1/E1 | Floor premises, restricted A02 contrast, historical qualifications, seven isolated rays not a continuum, branch, scales and signed test retained. No interval rerun. |
| v5 M1/P2, M2 | Transfer contrast and endpoint values present; synthesis 463,482–487 and [14] pages now correct. See M1–2 above. |
| v5 M3/P1/E1; M4/E2; P3; P4 | Three-point model classification, scale-specific allowances, endpoint reconstruction, subtraction versus net-law change and both coordinate dictionaries addressed. |
| v5 E3/E4/E5 | Band, scaled flows, turn and whole-axis proof withstand checks above; separate analytical results, not enlarged receipts. |
| R2–6, R12a–d, R14a–c, R16b–f, S03a–e, S08a–d | Covered for this comparison only: quantitative scales, density, cuts, proper derivatives, full sphere, half-floor and overlap. Search optimality, sibling domains and sharpness not established. |
| R7,R9,S10a–e | Supporting kernel paper, not another consolidated R23 or propulsion claim. Keep one notation table, address M1. |
| S01–02,S04–05,R10–11,R13,R15,R17–18 | Separate sibling work: no imported unrestricted, massive, stability, stationary, jet or screen conclusions. No closures for those papers. |
| S11a,b | Access and scan gaps as above; readable comparisons limited to cited versions. |
| R1,R19e,R12e,R16a,S12b | Public input match and runnable reduction, not verified history or independent clean replay. Open. |
| R8,R19f,S12a,c | This role only. Require separate same-digest physical review and human specialist review before submission. HOLD. |

## 8. Independent runnable arithmetic

My own isolated JavaScript arithmetic, no imports, file inputs or execution of supplied code. Run the following block as a single Bun JavaScript cell, or save it and run **bun check.js**. The tensor grid is unisolvent separately in $H,k/a^2,Y,\dot Y,\ddot Y$ (degrees at most 4,2,2,1,1 after substitution), affine in the two couplings. The join test uses integer-scaled quartics on 16 cells per band. Flow controls use factorial-scaled Bernstein conversion and adjacent subdivision at halves. Columns are lower controls for $w_b,2P_{b,0}w_b,r_b-g_bw_b$ and scalar gap to 2.47975; integer truncation to twelve decimal places before display, toward zero also for negative values. III second pair first, then A08a.15 in decreasing scale order. Radiation outputs are upward millionth bounds using denominators 2 for the positive part and 1.745 for the negative part (use the latter **only** on A08a.15). No symbolic or numerical check here is a Lean certificate.

```js
function tensor(){let count=0;
for(let e of [-1,1])for(let h of [-2,-1,0,1,2])for(let k of [-1,0,1])for(let y of [-1,0,1])for(let z of [0,1])for(let w of [0,1])for(let [a,b] of [[0,0],[1,0],[0,1]]){
const x=h*h+k,u=y+2*x,dx=2*h*y,du=z+2*dx,ddu=w+4*((y+k)*y+h*z);
const r=-3*e*(x+y),s=-e*(3*x+y),R=r+3*s,m=-6*ddu,n=-6*h*du,l=m+3*n;
function residual(q,d){const j=2*d-2*l+R*R/2-2*R*q,t=q*q-2*R*q/3-(r*r+3*s*s)/2+R*R/4;return q-R/2-e*(a*j/6+b*t)}
const rho=3*x-3*b*x*x+a*(3*y*u-6*h*du),N=-2*y*(1-2*a*u-2*b*x)+2*a*(ddu-h*du),dr=3*dx-6*b*x*dx+a*(3*z*u+3*y*du-6*(y+k)*du-6*h*ddu);
if(residual(r,m)!=e*rho||residual(s,n)!=e*(rho-N)||dr+3*h*N!=0)throw Error('identity');count++}
console.log(count)}
tensor();
function junction() {
  const plus = (...ps) => Array.from({ length: Math.max(...ps.map((p) => p.length)) }, (_, i) => ps.reduce((a, p) => a + (p[i] ?? 0n), 0n)), mul = (a, b) => {
    let r = Array(a.length + b.length - 1).fill(0n);
    for (let [i, x] of a.entries())
      for (let [j, y] of b.entries())
        r[i + j] += x * y;
    return r;
  }, c = (n, a) => a.map((x) => n * x);
  const D = 48000n, m = 2618200n, M = 1000000n;
  for (const [l, r, s] of [[2000n, 2601n, 250n], [2601n, 2631n, 231n], [2631n, 3000n, 225n]]) {
    let mn = 10n ** 16n;
    for (let i = 0n;i < 16n; i++) {
      const K = [16n * l + i * (r - l), r - l], H = 300n * s * 8n * M * D;
      const Z = plus(c((m + 1n) * 300n * s * 8n, K), c(-(400n * s - 10000n - s * s), plus(c(8n * M + 6n * m, K), [-3n * m * D])));
      const P = c(s, plus(c(2n * H, K), c(-1n, mul(Z, plus(c(2n, K), [-D]))))), B = 100n * D * H;
      const J = plus(c(8n * B / D, mul(P, K)), c(-4n * (B / D) ** 2n, mul(K, K)), c(-1n, mul(P, P)), c(-12n * s * B / D, mul(mul(K, plus(c(m * H / M / D, K), c(-1n, Z))), plus([2n * D], c(-2n, K)))));
      for (let v of [[12, 0, 0, 0, 0], [12, 3, 0, 0, 0], [12, 6, 2, 0, 0], [12, 9, 6, 3, 0], [12, 12, 12, 12, 12]]) {
        const t = J.reduce((a, x, k) => a + x * BigInt(v[k]), 0n) * 10n ** 12n / (48n * B * B);
        if (t < mn)
          mn = t;
      }
    }
    console.log(String(mn));
  }
}
junction();
function flow() {
  const add = (...p) => Array.from({ length: Math.max(...p.map((a) => a.length)) }, (_, j) => p.reduce((s, a) => s + (a[j] ?? 0n), 0n));
  const mul = (a, b) => {
    let r = Array(a.length + b.length - 1).fill(0n);
    a.forEach((x, i) => b.forEach((y, j) => r[i + j] += x * y));
    return r;
  };
  const c = (n, a) => a.map((x) => n * x), d = (a) => a.slice(1).map((x, i) => BigInt(i + 1) * x), y = [0n, 1n], S = 1000000n;
  function min(a, D, k) {
    const n = a.length - 1, f = [1n];
    for (let i = 1;i <= n; i++)
      f.push(f[i - 1] * BigInt(i));
    let b = a.map((_, j) => a.slice(0, j + 1).reduce((s, x, i) => s + x * f[j] * f[n - i] / f[j - i], 0n));
    function visit(v, k) {
      if (!k)
        return v.reduce((s, x) => x < s ? x : s);
      let l = [], r = [];
      for (let i = 0;i <= n; i++) {
        l.push(v[0] << BigInt(n - i));
        r.unshift(v[n - i] << BigInt(n - i));
        v = v.slice(1).map((x, j) => x + v[j]);
      }
      const A = visit(l, k - 1), B = visit(r, k - 1);
      return A < B ? A : B;
    }
    return Number(visit(b, k) * 1000000000000n / (D * f[n] << BigInt(n * k))) / 1000000000000;
  }
  const iii = [1749241, 148312, 110471, 92337, 21012, 497765, -1848945, 3716395, 2344927, -23079672, 27956596, 26302476, -61305416, -24939477, 55030120, 95665983, -93687420, -1e8, 60627397, 1e8, -67402102].map(BigInt);
  const mod = c(1000n, [1745, 134, 93, 92, -35, 181, ...Array(14).fill(0), -210].map(BigInt));
  function run(P, L, E, B, k) {
    const g = mul(P, [1n, -1n]), D = B * S * S;
    const r = add(c(D, y), c(-E * S * S, mul(y, y)), c(L, mul(g, add(g, c(-6n * S, y), c(-4n, mul(y, d(g)))))));
    const w = c(-1n, d(r)), V = add(c(3n * S, r), c(-1n, mul(g, w)));
    const gap = add([247975n * B * S], c(-600000n * L, add(g, c(2n * S, y))));
    console.log(min(w, D, k), min(c(2n, mul(P, w)), D * S, k), min(V, D * S, 6), min(gap, 100000n * B * S, k));
  }
  run(iii, 20430778n, 47253815n, 100000000n, 10);
  for (let [p, q] of [[1n, 1n], [40000n, 40001n], [80000n, 80003n], [10000000n, 10000383n]])
    run(mod, 20632n * p, 47454n * p, 100000n * q, 8);
}
flow();
function radiation(){const rows=[[1790,146,103,63,66,75,...Array(14).fill(0),-243],[1745,134,93,92,-35,181,...Array(14).fill(0),-210],[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102]];
for(let p of rows){const S=p[0]>1e5?1000000n:1000n,q=[];let accum=-2n*S;for(let x of p)q.push(accum+=BigInt(x));if(q.pop()!=0n)throw Error('tail');const f=[1n];for(let i=1n;i<=19n;i++)f.push(i*f.at(-1));const b=q.map((_,j)=>q.slice(0,j+1).reduce((a,x,i)=>a+x*f[j]*f[19-i]/f[j-i],0n));let U=0n,L=0n;
function split(v,k){if(k==0){U+=v.reduce((x,t)=>x>t?x:t,0n);L-=v.reduce((x,t)=>x<t?x:t,0n);return}let l=[],r=[];for(let j=19;j>=0;j--){l.push(v[0]<<BigInt(j));r.unshift(v[j]<<BigInt(j));v=v.slice(1).map((x,i)=>x+v[i])}split(l,k-1);split(r,k-1)}split(b,6);const den=(S*f[19]*64n)<<114n;console.log(String(U*1000000n/(den*2n)+1n),String(L*1000000000n/(den*1745n)+1n))}}
radiation();
```

Observed output:

```text
1080
4728506331
30459716
2257024099
3.865e-8 1.7677e-7 1.58238555 5.10245e-7
0.000038374878 0.000146075798 1.57638 -0.004465258431
0.000013374543 0.000050942855 1.57641558961 -0.004403154602
8.74845e-7 0.000003378168 1.576433383748 -0.004372103852
7.4875e-8 3.34068e-7 1.576434522557 -0.004370116631
156711 77979
101838 120598
397414 100606
```

The three join outputs are in trillionths after integer division. An earlier draft of my join calculation had one excess denominator factor in the final term; the attached calculation restores it by clearing the determinant with four times the squared common denominator. Only the corrected results are used.
