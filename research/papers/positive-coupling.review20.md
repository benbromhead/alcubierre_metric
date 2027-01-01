# A03 / R12 · Independent physical-relevance review 20 · v11

<!-- review: physics 6d34ca2d004e17da8046ac525f2f5a278c5bce00cfd27b4453665b6443e2d5e4 -->

## Abstract and decision

**Physics agent verdict: retain the technical result for the unreduced local law. Hold the physical application and external submission.** I computed SHA-256 `6d34ca2d004e17da8046ac525f2f5a278c5bce00cfd27b4453665b6443e2d5e4` on [v11](positive-coupling.md). I find no counterexample to its scoped transfer or constrained evolution claims. The **total Einstein** average is strictly negative and absolutely convergent on a complete achronal line, even after the natural extensions. The original charts are incomplete. The records cover chart negations at ratios 7–28, not the analytical extensions. On the three rows for 10–28, $.006575\le\inf F<.040$, $1.069<\sup 2\beta X\le1.20$, $\mathcal B>1.8$, $D_1>1.29$, $D_2>3.86$. The 12-scalar, one-vector trace match gives $c\ell_P=1.981419$, $R(0)\ell_P^2=113.13137$ rounded. Replication lowers Planck curvature, not these coefficient-scale costs. No controlled semiclassical counterexample to [1] follows.

On 667 the rate reverses a **different**, unweighted residual-plus-field average. The five-recipe residual budget peaks near $0.887534147\%$ of $\beta$; the field requires much more. I reproduce the mixed pressure certificate, the list minima and the oscillatory obstruction. **Outside v11**, I find that field NEC still implies DEC near each strict fixed background, although finite repair usually disappears. The general Gaussian in Appendix B allows a stronger global sign test than its unknown rows. I separately obtain the journal's stronger necessary bounds and its $B\simeq.20137422$ minimum, DEC and failed scalar turn; the optimizer has **negative** $F$ and is not an example for the paper. These are analytical checks, not Lean results or state constructions. Human QFT-on-curved-spacetime review remains required.

**Evidence locks.** The original evidence checkout and [public v10](https://github.com/benbromhead/alcubierre_metric/blob/782528a42855c2e7e72e91f0e4a707d64f8c51e2/research/papers/positive-coupling.md) give `171bab2beec67e8cee81f162ae972f486b553e09facddf90727e769f9f8b0cd5`. [Correctness 17](positive-coupling.review17.md) `e215ae55eda7bad6cd02707d9e95d183ee636c74a8305d0b46c79571561b195a`, [physics 18](positive-coupling.review18.md) `8ca87e3d9068e80014357a27ac89e0fd24fb347fd227d02050072f89d04dc9fb`. SHA-256 prefixes: [six drafts](../../logs/002-six-draft-review.md) `4003a69e8c58`, [requests](../../logs/003-review-requests.md) `f7b883ed0645`, [v10 closeout](../../logs/20270101T070003Z.md#positive-coupling-review) `f0e3d1e42654`, [end tests](../../logs/20270101T080003Z.md#field-repair-on-a-perturbed-end) `ef528eecff1c`, [cost](../../logs/20270101T090003Z.md#field-transfer-at-one-end) `886583138e14`, [probes](../../logs/20270101T210003Z.md#physics-checks-and-limits) `b1ded23d146d`, [external leads](../../logs/20270101T220003Z.md) `db2288e49ad5`. Reports 1–16 in order: `f84e690d6f5d dc0461a864ee 26cae60d36f4 dc2acfd5097b 021cdc38de1c bfa33865fb5e 75aadba55640 49d1f61e72e6 48cdd048d95a 0362d8485a32 eafcf8546253 b10a35768c70 2cc6b062467a 1d38e706ab53 1dd6a840a70d fdcd617510a9`. I did not run code from these sources.

| Symbol | Meaning here |
|---|---|
| $e,\xi,b;\alpha,\beta$ | Normal sign, proper coordinate, warp; round coefficients (actual pair $-e(\alpha,\beta)$ on the two warps) |
| $G,T^Q,S_{\rm cl};P,\mu;f,F$ | Einstein, model, residual; Schouten and metric coefficient; scalar and net null multipliers |
| $H,U,X,Y,W$ | Log rate, $b^{-2},H^2+U,\partial_\xi H-U,Y+2X$; bars scale by powers of the rate |
| $\rho,p,N;\varphi,V$ | Round residual density, pressure, sum; reconstructed scalar and potential |
| $c,r,u,A,B;K,q,x,z$ | Rate, $\beta/\lvert\alpha\rvert,\lvert\alpha\rvert c^2,\alpha c^2,\beta c^2$; profile constants and polynomial, $\tanh^2(c\xi),1-x$ |
| $\ell,k,\eta,L,v;\mathcal B,D_j$ | Affine parameter and tangent, conformal coordinate, width, reciprocal warp; amplitude and derivative ratios |
| $G_N,\ell_P,\lambda_g,\alpha_{\rm KM},n_s$ | Newton constant, Planck length, full gravity action coefficient, per-copy stress freedom, real scalar count |
| $Q_q,a_q,p_q,\mathcal M,\Delta,f_g$ | Assigned field, box coefficient, $-a_q/\beta$, residual plus field, $Bp_q-u$, gravity-only multiplier |
| $h_Q,j_Q,J_a,d_a,n_a$ | Box and Euler null responses, $(cb)^{-4}$, unloaded field density and null sum in $Bc^2$ units |
| $C_r,\delta_r,\delta_*,\delta_N,\delta_D;\ell_Q,\ell_D$ | Extra radiation constant, fraction of $\beta$, residual ceiling and field NEC/DEC onsets as fractions; field addition and residual subtraction trials in rate units |
| $\mathbf c,\mathbf h,\mathbf y,\mathbf j,\mathbf r$ | Cleared $1,h_Q,2\bar Y,j_Q,J_a$; brackets denote determinants at two probes |
| $s_e,t_e,g_H,A_s,D_s,U_2$ | Outward rate time, $e^{-s_e}$, $(1-2B)/u$, slow and fast scalar amplitudes, leading curvature amplitude of $\bar U$ |
| $m_Y,m_{XY},m_{WY},\Delta_*;\omega_g,\tau_g$ | Three §6.6 moments, matter zero shift; integral weight and negative logarithmic slope |
| $\xi_b,\zeta_b,X_b,Y_b; B_b,P_b,A_b,\psi_b,\kappa_b$ | Appendix B null and transverse coordinates; line multiplier, axial scale, transverse amplitude, shape, curvature coefficient |

## 1. Reduction, sign and regime

For $e\,d\xi^2+b^2\gamma_{-e}$ the cross connections are $-eHg_{ij}$ and $H\delta^i_j$. The normal planes have curvature $-e(\partial_\xi H+H^2)$, fiber planes $-eX$. Summing the three planes at each index gives mixed Ricci slots $-3e(X+Y),-e(3X+Y)$, the latter threefold. Hence $R=-6eW$, $P=-eXg/2-Yd\xi^2$; the mixed Hessian of $R$ has slots $-6(\partial_\xi^2W,H\partial_\xi W)$ with the same multiplicities. Contracting (1), the normal covariant entry and $e$ times the mixed slot difference for the residual are
$$
 \rho=3X-3\beta X^2+\alpha(3YW-6H\partial_\xi W),\qquad
 N=-2YF+2\alpha(\partial_\xi^2 W-H\partial_\xi W),\quad F=1-2\alpha W-2\beta X.
$$
Both coefficient signs must change. The script tests the slots separately. Using $\partial_\xi X=2HY$ gives $\partial_\xi\rho+3HN=0$ even at zero rate; slice isotropy and zero normal acceleration remove the other divergence components. For general (2) the mixed Ricci base is $2\mu+R/6$; the rank-one deviation squares to its trace times itself, even if null, giving $H^{(3)}_{kk}=-4\mu R_{kk}$. Multiplicity alone is insufficient. A nonzero metric difference has rank four; three remainders have common kernel, so the scalar centered difference is bounded by the matrix one in a smooth frame. Opposite quadratic midpoint bounds give local $C^{1,1}$. In the relaxed index calculation the sign in $R_{kk}=(f'/F)'+(FS_{{\rm cl},kk}+f'F')/F^2$ is plus. The primitive of the mean-subtracted index density times the complementary null vector makes the quadratic speed coefficient the negative mean if the index is negative. Completing the cutoff square costs at most $6/L_b$ with the paper's two ramps. Polarization then kills the screen tidal matrix; the reciprocal differential inequality kills $f'/F$. No hypersurface splitting or automatic endpoint assumption.

The hemisphere has $\cos\eta+Z_0>0$; nested coordinates give $1+|y|^2=\prod_i\cosh^2\xi_i$ for the gnomonic coordinates. The wall sector has the straight line $(y\cos\eta,y\sin\eta)=(1,\tau)$. In either case $d\ell=b^2d\eta=b\,d\xi$ has infinite length both ways. On the full sphere every designated arc is minimizing since $|\Delta\eta|<\pi$; integrated strict speed rules out even absolutely continuous timelike competitors. The unwrapped AdS fiber gives the same test at the center via the optical spatial embedding $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$. Periodic time would not. Absolute integral $\le2L\|Y\|_\infty$; $v_{,\eta}=-H$, $Hv\to0$ yield $-2\int(v_{,\eta}+v\tan\eta)^2d\eta<0$ since a positive cosine cannot vanish at both short ends.

Other rays exit through the equator or the Poincaré horizon ($\int_1^\infty dy/y^2$ finite); diamonds approach the equator or $y=0$, a different boundary. Both charts are incomplete, extendible and not globally hyperbolic. On full round slices the speed bound and compactness give Cauchy slices; conserved scaled spatial momentum and the warp floor bound all velocities on finite affine intervals. Thus all geodesics continue and [14] excludes continuous extensions. On the global wall the lifted quadric geodesic solves a linear equation in fiber parameter with rate $b^{-2}$, and the signed norm bounds normal speed. All geodesics continue. A center diamond of duration four reaches arbitrarily near $\chi=\pi/2$, still not globally hyperbolic. A convex normal segment exiting a purported open image rules out connected same-dimensional $C^2$ extensions, not by this argument $C^0$ extensions. Neither natural extension removes the violation or changes the local signs.

For the full round comparison require **all cosmic time**, global residual NEC, a line, $\alpha<0$, $C_\star=2\beta+4\alpha>0$ and $F\ge1/2$. An excess $C_\star X>1/2$ persists in the expanding orientation by $2|\alpha|Y\ge C_\star X-1/2$, forcing Riccati blowup. Thus $C_\star\sup X\le1/2$. The line imposes $L\le\pi$; bounded $v'$ gives zero endpoints by infinite proper time. The arcsine slope bound from the nearer end gives $v^2\sec^2\eta\le\sup X$, hence $C_\star\Xi\le3$. The §5 primitive has derivative at least $4|\alpha|Y^2$. A negative value forces $(Y/v^4)'\gtrsim v^{-6}$ toward the left; integrate over $v/(2\sqrt{\sup X})$ where $v$ increases by at most half to contradict the lower bound on $Y$. Reflection excludes positive values. This leaves the de Sitter cosine. The §4.5 threshold $\max(3,r)/[2(r-1)]$ for $r>1$ is instead local: saturating its amplitude estimate requires zero normal slot. At a true degenerate minimum $H'''\ge0$ makes $3N-2\rho=3X(F-1)+6\alpha H'''<0$; the zero-pressure half-contact jet is a maximum.

Use the adapted orthonormal frame, $\mathcal B=\sup\max(|\alpha R|,\max_i|\beta\lambda_i|)$ in the mixed Ricci spectrum and $D_j=|\beta|^{j/2}\|\partial_\xi^jY\|_\infty/\|Y\|_\infty$ (zero on identically zero input). These are memberwise bounds, not fitted extrema. The calculation uses the normal waist slot, $\tanh(c\xi)=.26,0$ for the derivative lower witnesses, and the center sup norm on fixed shapes.

| Family | $\inf F$ | $\sup 2\beta X$ using round sign | $\mathcal B,D_1,D_2$ lower tests |
|---|---|---|---|
| 10–28 | $[.006575,.040)$ | $(1.069,1.20]$ | $>1.8,1.29,3.86$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $>2,1.24,3.76$ |
| varying | $u(9/5+57u/4)$, unattained | $\ge2B$ | $\ge3B,>26\sqrt B/11,>108B/11$ |
| 667 weak ten | $(.02301265602,.04617307995)$ | not optimized | $>2.065,1.29,3.94$ |
| 667 explicit ten | $>.02$, below $.037$ | not optimized | $>2.08,1.31,4.005$ |
| 667 matter-zero locus | $>1/500$, below $.044$ | not optimized | $>2.05,1.29,3.93$ |

The 876 comparisons, raw numerator floors and normalized bounds are distinct; I recomputed the 420/198/258 comparisons and the five normalized floor and density tests. $\rho/c^2\ge3(1-B)\ge1.9446$ on five recipes, not an absolute scale-independent bound. For varying shapes I recover the minimum of the divided-gap controls; $r\inf F\to.9$. Equating the floor to $1/500$ with decreasing $B/u$ gives the inclusive cutoff $455.016<r_*<455.017$, not a no-go beyond it. Neither joint cut $(.1,.1,.01)$ or $(9/11,.1,.1)$ survives on any of these families, including mirrors. The failures persist under small strict homogeneous perturbations by finite probes and tail smallness. No assertion for all metrics or for arbitrary higher operators.

## 2. Matter, state and occupation

With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, multiply physical stresses by $8\pi G_N$. Traces $-6\Box R,E_4/2$ give $\alpha\Box R-\beta E_4/2$. In units $\ell_P^2/(360\pi)$ the real scalar, Majorana, Dirac and vector pairs are $(1,1),(3,11/2),(6,11),(-18,62)$ or $(12,62)$. Inverse-metric variation of a full square action gives $-H^{(1)}$ per coefficient and volume, so $\alpha=a_q-96\pi G_N\lambda_g$. Count a finite shift once. Twelve scalars plus one vector give $(-6,74)$ or $(24,74)$; $+1/(1152\pi^2)$ on the full action compensates 30 units. At $37/3$, $u=2044287/98150000$, $c^2\ell_P^2=60\pi u$, $a(0)/\ell_P\simeq.3432$. The opposite Euler sign of the wall is unavailable for any nonempty listed content. Positive $F$ is neither a measured Newton constant nor proof of good kinetic signs, perturbative selection, small stress fluctuations or validity of the truncation.

In the conserved isotropic class the fixed-trace difference is radiation. Static density already contains $3(\alpha+\beta)/a^4$: scalar 6, Majorana $51/2$, vector 132 versus 222 in the corresponding units. The difference 90 is a subtraction change, not a radiation reservoir. With [19]'s regular reference, $I_{\rm KM}=-H^{(1)}$ and the per-copy physical box coefficient is $6\alpha_{\rm KM}+1/(2880\pi^2)$. Use $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$ or leave it zero and put $n_s(1+1/r)/(34560\pi^2)$ on gravity, not both. Only the former assigns the whole net model to the field.

On the causally convex full-sphere strip a frequency-one number excitation adds $\cos(\eta-\eta')/(2\pi^2)$ on the unit cylinder before inserting two inverse scale factors. The improved stress [20] gives the kinetic square with $H\phi_{\rm field}$ plus $\phi_{\rm field}^2/(2a^2)$, hence energy $1/a$, physical density $1/(2\pi^2a^4)$ and $C_r=4G_N/\pi$, fraction $1440/n_s$. This is a smooth difference, not a pure quasifree excitation or a minimum positive expectation (mixtures suffice). At 162248 copies and weight $.7381$ I obtain $c\ell_P\simeq.04616$, $R(0)\ell_P^2\simeq.04918$. The calculation is conditional on state and finite subtraction; it supplies no autonomous hemisphere quantization, boundary data, Maxwell or wall state. In particular changing the reconstruction, rate or compensation is not changing occupation in one fixed matter theory.

For $N>0$, $\partial_\xi\varphi=\sqrt N$, $V=-e(\rho-N/2)$ realizes the residual; conservation gives its unforced equation. Invert in $\sqrt z$ at either finite field endpoint: the field displacement is odd, the potential even and $V''\to-2ec^2$. Finite radiation subtraction changes only order $z^2$. For a matched transfer the residual DEC ceiling is $3\inf a^4N/4$ since pressure is already nonpositive. The fractional weight is $\theta B_1/B$, not the absolute weight $\theta$. I recover the ten ppm floors, absolute $10^9 c^2 C_{r,\max}$ extrema brackets $(804467,804468),(2853624,2853625)$ and the model onsets $.47201641$ to $.64159765$ rounded. On 760 the 8876 exclusions and turn tests in the weight window isolate the increasing interior minimum and decreasing waist. My crossing probes give $8875.34147136$–$8875.34147138$ ppm, placing $1440/\max\delta_*$ strictly between 162247 and 162248.

At a quadratic time zero of squared scalar speed $n_\varphi$, differentiating KG requires $n_\varphi'''/n_\varphi''=-9H$, equivalently $3H$ for $a^4N$ at a load contact. The interior co-minimum fails; a simple zero in $x$ at the waist instead permits odd velocity and inversion in proper time squared. Thus the supremum is not attained by this unforced homogeneous scalar; at one unit the feasible scalar interval excludes the lower endpoint and includes the upper. On **both** weak 667 segments the reverse applies, with zero residual budget at each endpoint. The upper-turn test contains $-42xzq_x$ and is strictly positive. Evaluated at the fixed limiting contact the strict potential Hessian diverges negatively through $-\ddot n_\varphi/(2n_\varphi)$; a separately smooth waist turn is no regular compact-range limit. Finitely many strict trajectories can be translated and glued after selection; this does not fix a theory beforehand.

## 3. Allocation and perturbations

**R12v10M1/P2 (A03h.21), M2/P3: met.** §§4.4, 6.6 start unloaded, distinguish five rows, six shapes and two separate trial loads, and use a probe of the **sum** rather than residual NEC to obtain strict separation. At $Y=0$, $0<B<1$ both null terms and both thresholds vanish despite a positive vacuum residual. The key, A and B separate axial and sector variables; $k_b>0$ and the unweighted Gaussian comparison are explicit.

At full Euler assignment $n_a=p_q h_Q-j_Q$, $j_Q=4\bar X\bar Y$, $d_a=3\bar X^2+p_q d_{\Box}$. Radiation adds $(4/3,1)\delta_rJ_a$ to sum and density. The two inclusive constraints are $\delta_N=\max(0,\frac34\sup(-n_a/J_a))$ and $\delta_D=\max(\delta_N,\frac32\sup((n_a-2d_a)/J_a))$. On exact shapes conservation, expansion and reflection make NEC sufficient for WEC by the positive vacuum limit. Writing $\bar Y=y_e z+O(z^2)$ gives $\bar X=1-y_e z+O(z^2)$, $h_Q=-4y_e z+O(z^2)$, $n_a=-4(1+p_q)y_e z+O(z^2)$. The pressure test tends to minus infinity in load units. Thus finite repair iff $(1+p_q)y_e\le0$, including cancellation: $a_q\le\beta$ on the hull (667 is the 4:1 mixture), $a_q\ge\beta$ on the varying family. The latter with $(u,p_q,\delta_r)=(37/2000,-1000,6000)$ passes NEC but has pressure margin about $-6.73353$ at $.865$. At $p_q=-1$ the divided tail difference is positive away from the end, the pressure test passes and the endpoint cost is $15.6908063$ times $\beta$ for this $u$. This is order $u$ in $c^2 C_r$, not the residual's order $u^2$.

**R12v10E1–3, E7: met.** My $h_Q/2$ is $H'''+3HH''+6(H')^2+2U(H^2-H'-U)$ in rate-one variables. After clearing by $K^4q^4$ I checked the mixed pressure margins **before** setting the weights to specific values. On $p_q\ge-2/3$ both the anchor and slope work. For $[-1,-2/3]$ eliminate the load using NEC at $.95$; I obtain 4638/198/9 lists taking one/two/three leaves at $-1$, all 4845 unsplit at $-2/3$. Thus the finite field onsets coincide on this hull. Opposite box signs at $.01,.38$ or $.01,.39$ permit positive averaging killing either constant coefficient independently. I recover $\ell_Q/B>.08347115$, $\ell_Q-\ell_D>.01998343$, $B>.19868788$ under respectively field, both and unloaded residual NEC. The middle bound is absolute in $c^2$ units. No convex interpolation of solutions or common transfer follows.

The three exact free-list minima printed below use only nonempty, unshifted lists with no fixed Euler total or residual constraint. I tested 494 strict weight coefficients plus the winning zero for each endpoint, with the $.05$ probe needed in the lower $+12$ interval. The opposite sign divided by $xz$ (vectors) or $z^3$ (scalar) passes on the winning simplex vertex, giving attainment even at a limiting probe. The pure scalar minimizer 821 costs $376.278661886\ldots$ times $\beta$. For $p_q=-1+\epsilon_q$ the tail objective loses $a_z z+b_z\epsilon_q/z$ at leading order, with the two positive rational coefficients in the output. The gap away from zero localizes the maximum. Multiplying the derivative by $z^2$ and setting $z=\sqrt{\epsilon_q}\,s$ gives a simple positive limiting critical point $s=\sqrt{b_z/a_z}$. At that same probe $\epsilon_q/z\to0$ preserves the other 494 divided gaps. The best load falls by $625.70968849\ldots\sqrt{\epsilon_q}+O(\epsilon_q)$, not by a universal finite-list increment.

**R12v10P1/E4–6 (A03k.7–10): met in constrained homogeneous scope.** The undivided $N=\dot\varphi^2$ equation solves for $H'''$ with coefficient $2\alpha$ even at the waist. The density constraint derivative is $-3H(N-\dot\varphi^2)$; on tails solve for $\ddot H$ by coefficient $-6\alpha H$. The linearized reduced variables include $(\partial_{s_e}^2+3\partial_{s_e}+g_H)(\delta\bar H+\delta\bar U/2)=0$, curvature exponent $-2$ and scalar exponents $-1,-2$ with zero linear stress. No extra radiation mode. Both outward equilibria attract on strict fixed rows and 667. Choose late entry slices first; the remaining width costs at most $2\sqrt{U_{\rm entry}}/c$ per end. Compact continuous dependence then preserves the strict width, coupling and potential margins, DEC and the negative line average. The varying family instead has $g_H<0$; after factoring the positive root the integrable matrix error on the actual orbit preserves nonzero projection on the simple zero mode for sufficiently late initial data. This is one growing linear solution, not nonlinear blowup or a two-ended stability assertion.

The repeated $-2$ is semisimple. Slow scalar squared cannot force it: the curvature equation has a curvature factor and $V'''=0$ at the endpoint. The scalar slow eigenvector has no metric entry. All remaining quadratic and cubic terms are removable by the indicated homological denominators. In the resulting variables, trajectory and variational estimates $O(e^{-b_e s_e})$, $3/4<b_e<1$, make even the differentiated order-four remainder integrable against the backward linear growth $e^{2s_e}$. The amplitude map has identity derivative at zero. Reinserting the improved $O(t_e)$ estimate gives order-four errors, including time derivatives by the ODE. This proves independence at **one** end, not free two-end tuning. Nonzero oscillation in $\bar Y$ has order $t_e^{3/2}$, whereas $\bar N=O(t_e^2)$ and $J_a=O(t_e^4)$. Since $u h_Q=(-2+4B\bar X)\bar Y-\bar N$, the field changes sign arbitrarily late for every finite load except at $p_q=-2/g_H$. There $n_a=2[\bar N-2(\bar X-1)\bar Y]/(1-2B)$; the nonzero slow scalar square wins against the order-three product. Pressure tends to vacuum slack and compact intervals have $J_a>0$.

Without oscillation, the $j=2,3$ terms of $\bar W$ are $(1-4/j)Y_{e,j}$ by $\bar X'=2\bar H\bar Y$. The box coefficients are $-4Y_{e,2},0$, giving $Y_{e,2}=-A_s^2/[2u(g_H-2)]$ and $Y_{e,3}=-2A_sD_s/(ug_H)$. At $p_q=-1$ the cubic is $8A_sD_s/(ug_H)$; zero leaves a bounded quartic load objective. Each end must pass. If $A_sD_s<0$, set $b_s=-8A_sD_s/(ug_H)$, $q_s=-4Y_{e,2}$. The objective is $3(b_s/t_e-q_s\epsilon_q/t_e^2)/(4U_2^2)+O(1)$ uniformly. Completing the square gives $3b_s^2/(16q_s U_2^2\epsilon_q)+O(1)$ for **one end**, not a guaranteed global cost. At ten, $+12$ misses the cancellation; $-18$ permits it first at Euler weight 89 (27 scalars, one vector) or six species counting Diracs singly (five Diracs, one vector). The linear box shifts are $-17.9,-23.7$ units. These are compensated assignments, not state changes.

**R12v11P1 · scope refinement outside v11.** The existence test is fragile, but I find that the **implication** loaded field NEC ⇒ DEC persists near each strict fixed background, even uniformly in the constant split. For $[-1,-2/3]$ the strictly positive pressure margin after substituting the lower load from the background time $x=.95$ persists by compact continuity. This uses the *perturbed* value at that fixed time for the lower load; its denominator stays positive. The pressure slack tends uniformly to 6 at both ends and the substituted load stays bounded. For $p_q\ge-2/3$ the anchor likewise stays positive. On nonoscillatory ends the slope $2d_{\Box}-h_Q=-8Y_{e,2}t_e^2+O(t_e^3)>0$ uniformly, since the slow amplitude stays away from zero. The normal-form estimates are uniform on a sufficiently small closed entry ball and the coordinate inversions are smooth. The slope is strictly positive on the compact middle: nonnegative controls and **strictly positive constant control** for each of the 495 lists, tested below. Thus the conclusion extends to all larger ratios if neither end oscillates. With oscillation only the fixed exceptional ratio need be handled, and it lies above $-2/3$ on these backgrounds; the **value** of the pressure margin at that fixed ratio is strictly positive by the original controls and persists independently of the slope. Below $-1$ no finite NEC repair exists. Consequently the two thresholds still coincide there, possibly both infinite. This uses the strict backgrounds and their fixed end potentials, not arbitrary perturbations of FRW or the varying family. It does not make a successful field repair compatible with residual NEC: the finite matched-sum probes persist.

## 4. Rates, weights and the transverse check

At zero extra radiation the Hessian boundary is zero. In units $\pi c^2$ the total, field and sum averages are $-2m_Y,4B(p_qm_{WY}-m_{XY}),-2m_Y+4\Delta m_{WY}$. The cubic primitive gives $m_{XY}\ge0$, $m_{WY}-2m_{XY}$ integrates $\bar Y^2$ and is positive. Residual positivity places the matter zero below the field zero. Compensation is minus the **change** in residual, $59/31$ times its original box piece at ten for Maxwell, $\lambda_g=-59/(172800\pi^2)$ per vector. My numerical 667 quadrature gives $\Delta_*\simeq.04846527411$, $m_{XY}/m_{WY}\simeq.35972335428$ and the two stated opposite matter signs. It does **not** certify the high-precision moment enclosures. Conditional on the two rational moment bounds I confirm stationary degrees 99 (zero locus) and 98 (ten), 23 and 21 initial negatives respectively on the last quarter, followed only by positives, and the two contact obstructions. Nonzero fixed-ratio intercept at contact excludes either boundary from the strict two-sign interval. The explicit segment's $f_g>.515$ is not a whole weak-segment bound (upper contact $\simeq.511317$); neither is the net floor universally below $.045$ there. Maxwell substitutions cost 80 (scalar only) or at least 55 (five Diracs plus seven scalars at equal Euler weight). Dividing by the permitted per-vector loss gives distinct counts 245/169 on 680 and 631/434 on 667, versus unrestricted mixed Euler weights 249/683. Not universal species requirements.

Positive smooth weight near the **closed** range controls the endpoint. The affine Hessian contributes $-\omega_g\tau_g(f_g')^2/f_g$ after integration, and the screen square restores $2[(\sqrt{f_g\omega_g})']^2$. The bracket is $(1-\tau_g)^2/2-\tau_g$, giving strict short-strip negativity on $[2-\sqrt3,2+\sqrt3]$ and nonpositivity on a general line by the cutoff argument. The inverse diagnostic subtracts a log square, not adds one. Power two under the stipulated tensor rescaling uses one clock and three inverse powers; [2] includes an anomalous term. The pole example behaves as $-z^{1/2-s_g}|dz|$, logarithmic at $3/2$.

Appendix B uses the unweighted wider exponential for the comparison. Its weighted difference has zero half-line integral and finite absolute first moment. Taking the width ratio first and frequency second keeps the conformal and multiplier floors. Bounded covariant momentum derivative and inverse metric ensure all geodesics continue, with unchanged Minkowski cones, global hyperbolicity and [14]. On the axis $R_{kk}=-2P_b''/P_b$ in **affine** derivatives follows by multiplying the original contraction by $P_b^{-4}$. The square bound is attained, proving the converse only on unrestricted lines. In the cosine variant the null remainder annihilates the transverse projector and squares to zero, giving $H^{(3)}_{kk}=-RR_{kk}/3$. The second derivatives cancel in the residual leaving $2\gamma_b(1-\gamma_b)(B_b')^2/B_b$; the assigned field is a pure second derivative. At the bump maximum the first transverse residual term is $-(2\gamma_b+1/(3\kappa_b k_b^2))(1-\cos k_b X_b)\partial_{\xi_b}^2 B_b$. Smoothness and exact axial vanishing there give the extra transverse factor in the error. There is no NEC tube or rank conclusion from the good axial contraction.

**R12v11P2 · the general Gaussian unknowns, outside v11.** In fact every nonzero constant linear combination $T=d_0G+d_1H^{(1)}+d_3H^{(3)}$ fails global NEC for the displayed Gaussian. Fix $\xi_b$ where $A_b\ne0$ and consider the null vector $\partial_{X_b}+\lambda_0\partial_{\xi_b}+(2\lambda_0)^{-1}\partial_{\zeta_b}$ as $\lambda_0\downarrow0$. Its contraction tends to $T_{X_b X_b}+T_{\xi_b\zeta_b}$, exactly the **frozen** contraction with $\Omega$ a function of $X_b$ alone. Indeed every derivative in $\zeta_b$ vanishes, inverse flat contractions pair $\xi_b$ only with $\zeta_b$, and the $\zeta_b\zeta_b,X_b\zeta_b$ entries vanish. The same applies to products and the scalar Hessian in (1). Global NEC would therefore imply the frozen transverse NEC for every $X_b$.

In that static flat-slice metric write $ds_0=\Omega\,dX_b$, $H_0=\Omega_{,X_b}/\Omega^2$. The frozen normal pressure $p_0$ and density $\rho_0$ obey $dp_0/ds_0=-3H_0(p_0+\rho_0)$ by conservation. On $X_b>0$, $H_0$ has the strict sign of $A_b$: the integral of $\psi_b''$ to $X_b$ is a positive multiple of the difference of two increasing Gaussian primitives at $k_bX_b$ and $k_bX_b/m_b$. At infinity $p_0\to0$. At zero $H_0=0$, $dH_0/ds_0=A_b/P_b^2$ and direct substitution gives $p_0(0)=-18d_1 A_b^2/P_b^4$. Thus NEC requires $d_1 A_b\le0$. But in the far Gaussian tail, $\Omega_{,X_b X_b}\sim-\mathrm{const}\, A_b e^{-k_b^2X_b^2/m_b^2}$ with positive constant. Consequently $R=-6\Omega_{,X_b X_b}/\Omega^3$ and its second transverse derivative have sign $A_b$, the latter gaining a positive factor of order $X_b^2$. The null contraction of $H^{(1)}$ is led by twice that second derivative; connection terms and curvature products decay faster and $G$ lacks the quadratic enhancement. Thus NEC also requires $d_1A_b\ge0$, forcing $d_1=0$. Monotonicity with equal endpoint pressures now forces $p_0\equiv0$. But $p_0=3d_0H_0^2+3d_3H_0^4$ by the flat normal slots, so both remaining constants vanish. A negative frozen value gives an actual negative contraction for small positive $\lambda_0$. This test concerns all-space signs, not the axis alone; it does not assert an unrestricted converse for positive-coupling models.

**Global pointwise ledger.** Order NEC/WEC/DEC/SEC, 0 fails somewhere, ? not determined. A negative null value excludes the other three. $T^Q_{kk}\le G_{kk}<0$ where the residual passes NEC compares one contraction, not norms.

| Tensor and scope | Bits |
|---|---|
| Round residual through capacity / above it | 1110 / 0000; positive vacuum tail excludes SEC |
| Wall residual | 1001: density $p$, pressures $(\rho,-p,-p)$, SEC uses $N,\rho-p$ |
| Realized scalar | Same as the residual it realizes |
| Both warp totals, models and each nonzero signed curvature piece separately | 0000 each; negative integral and residual NEC, separate responses change sign |
| Positive radiation alone / zero | 1111 / 1111 |
| Loaded net model on five rows and 667 below / from onset | 0000 / 1110; varying model always 0000 at finite load |
| Unloaded assigned field, any matched sum, nonzero compensation | 0000 each on the named closed families |
| Loaded field below NEC / from NEC to before DEC / from DEC | 0000 / 1100 if nonempty / 1110; middle case on varying family, not hull |
| Untested mixed residual / residual at successful matched field load | ???? / 0000 |
| Small strict homogeneous perturbations | Scalar residual 1110, total and model 0000, sum and unloaded field 0000, nonzero compensation 0000; loaded field 0000 or 1110 by P1 |
| Comparison cosine | Total and model 1110; residual 1110,1111,1001 for positive, zero, negative vacuum density |
| Appendix B Gaussian | $G,\mathcal M$ 0000; v11 leaves residual, model, field and compensation ????; P2 gives 0000 for each nonzero combination, zero 1111 |
| Appendix B cosine variant | Total, residual, model, field, assigned sum and nonzero compensation 0000 each |
| Unspecified state, omitted corrections or boundary stress | ???? |

## 5. Separate journal tests, not manuscript claims

**R12v11E1 / A03h.25–26, A03l.41: supported.** On just the five-pair hull clear by $\mathbf c=K^4q^4$. For $h_Q(0)>0$ use the waist and a negative-box probe; $[\mathbf h,\mathbf r]$ is positive. The independent coefficient minima below give $\ell_Q/B>.10546759$ at $.38$ and $\ell_Q-\ell_D>.02446278$ at $.37$. The unloaded sum and field deficits exceed $.06424$ and $.26921B$ in rate units at possibly different events from $.39,.40$. If $h_Q(0)\le0$ combine zero with $.01$, or use zero alone at equality. At both points the single-column ratios for sum, field, gap and load exceed $.54,1.63,.103,.55$. Moreover with $s_x=\mathbf c_{615^8}(x)/\mathbf c_{615^8}(0)$ every coefficient of $\mathbf y-.202\mathbf j+.05s_x\mathbf h(0)$ exceeds $.236$ times its $\mathbf c$ coefficient. Thus unloaded residual NEC requires $B>.202$ on this branch. No universal positive waist sign was assumed. The journal's opening exclusion of 667 should be read as **no separate test**: 667 is algebraically in the hull, so the necessary bounds apply to it too.

**R12v11E2 / A03o.4–6: supported, including DEC and scalar nonattainment.** The optimization is over **unloaded residual NEC alone**, arbitrary $A$, $B>0$. At pure 615 write $M,V_0=[\mathbf h,\mathbf y]/(xz),[\mathbf h,\mathbf j]/(xz)$ at $0,x$. The derivative numerator of $M/V_0$ has degree 97 and decreases strictly on $[.36,.37]$ with positive denominator there. I obtain a unique zero $x_*$ in the stated $10^{-44}$ bracket. Opposite signs of $M-BV_0$ throughout that small box at the two rational trials give
$$
 .20137422030705832855<B_*<.20137422030705832856.
$$
My necessity check does **not** round the second columns. In the integer input normalization evaluate at the lower rational probe $m/n$ and multiply by $n^{58}$. Each input weight coefficient changes by at most $580n^{57}$ times the column's full absolute coefficient sum on the box, by the degree bound. Each bracket error is at most twice this maximum times the largest first-column absolute sum. Against this error all coefficients of $[\mathbf h,\mathbf j]$ stay positive and all but the pure 615 coefficient of $10000[\mathbf h,\mathbf y]-2014[\mathbf h,\mathbf j]$ stay positive (allow the factor 12014). The pure coefficient at $B_*$ ties by definition. Any other shape has another active monomial; for positive waist response the determinant therefore forces strictly larger $B$. The nonpositive branch is excluded by E1.

Set $A_*=(\mathbf y(0)-B_*\mathbf j(0))/\mathbf h(0)$ on 615. With $Z=B_*V_0-M$ the cleared sum is $N_c=xzZ/\mathbf h(0)$. At the two enclosing $B$ values I find strictly positive controls for $Z$ on the exterior intervals, $Z''$ inside, and the cleared $\rho-N$ everywhere. These interpolate in $B$. At the true optimum $Z=Z'=0$ at $x_*$; convexity gives exactly the claimed interior quadratic zero. **DEC holds; SEC fails** by the positive vacuum tail. The total and model each fail all four. $A_*\simeq-.00912831093$, $B_*/|A_*|\simeq22.0604$ and $F(1/4)\simeq-.01731074$ exclude positive coupling, unrelated to the maximum-ratio question.

I differentiated $N_c/(K^4q^4)$ directly, not the divided $Z$ formula. At the double zero the necessary scalar test after positive scaling reads
$$
 2xzqN_c'''+[3(1-3x)q+9x(q-2zq')-24xzq']N_c''=0
$$
with $x$ derivatives. **Both** the left side and $N_c''$ have strictly positive controls on the isolating box at each $B$ endpoint. Even a finite sum of canonical squared velocities forces the same ratio by differentiating the unforced equations with all velocities zero. The waist does not cure the interior failure. The strict 615 pair $(-.02212,.2212)$ passes after dividing its null sum by $z$ without splitting. Affine approach preserves strict positivity at every positive interpolation fraction; reconstruct as in §2 of this review with varying potential. The infimum is unattained for that scalar class. Neither the optimizer nor a sufficiently close approach meets $F>0$.

## 6. Primary comparisons and evidence limits

I opened the following primary passages; numbering follows [v11](positive-coupling.md#references), not a second bibliography. Hash prefixes identify the retrieved PDFs except [26], read in the journal viewer. Comparisons are limited to these hypotheses, not priority judgments.

1. [Primary 1](https://arxiv.org/pdf/0705.3193v2) `1204eaeeb0` pp. 2–3 Condition 1 and following: complete achronal line, full self-consistent source and semiclassical regime, not the postulated law alone.
2. [Primary 2](https://arxiv.org/pdf/0910.5925v2) `4afa2aac99` pp. 3–4 (2–3), p. 8 (37–42): affine powers plus anomaly; localized prescribed transverse perturbation, not a constrained profile.
3. [Primary 3](https://arxiv.org/pdf/2012.10554v2) `67b6960e8a` pp. 4,6,8–9 (6–8), after (14), (27),(31–32): local ambiguity, flat radiation-free perturbation. With $\beta=-16\pi G_N b_{CS},\alpha=8\pi G_N c_{CS}$ the constant-rate coefficient is $g_H$.
4. [Primary 4](https://arxiv.org/pdf/2308.11040v1) `ecd5ce6c5f` pp. 9,14–15 (2.13a,b),(4.1–3): same first, opposite third tensor, vacuum plus radiation, vector +12.
5. [Primary 5](https://arxiv.org/pdf/2605.18965v2) `1369f32df1` pp. 4,6 (2.6), Theorem 3(b),(4.2): positive closed spatial contribution, bounded curvature and convergent terms give twice curvature minus expansion, not automatically negative.
6. [Primary 6](https://arxiv.org/pdf/hep-th/0602260v2) `d9cfe15edc` p. 2 (2–4) and following: normal, slice curvature and potential change, not an anomaly prescription.
7. [Primary 7](https://arxiv.org/pdf/0712.2786v3) `6cc805557b` pp. 5,8–11 (2.2),(3.1–9), n.6: horizon restriction excludes AdS slices, separate traceless piece, Majorana counts and −18, local box ambiguity.
8. [Primary 8](https://arxiv.org/pdf/gr-qc/0003025v2) `6cbfa4dff8` pp. 5–6 (2.8–11): boundary and pole terms for a different nonminimal scalar.
9. [Primary 9](https://arxiv.org/pdf/1211.4628v1) `bee6789aae` pp. 2,4–5 (2),(13),(16): flat fibers, adjustable box removed. No published-error inference.
10. [Primary 10](https://arxiv.org/pdf/0809.0005v2) `64096ee0c2` pp. 7,13,15–17 (2),(16),(18),(23–27), n.6: Casimir arguments $\Delta\eta+\pi,2\Delta\eta$, exterior law, separate junction, no finite square term.
11. [Primary 11](https://arxiv.org/pdf/hep-th/0010232v4) `7260b86c38` pp. 7–8,11 (2.3–9),(2.15–16) and following,(2.27–28): Dirac counts, both vector choices, vacuum constant half their counterterm parameter, closed cosh.
12. [Primary 12](https://arxiv.org/pdf/gr-qc/9211002v1) `ccde53248f` v1 pp. 7,13–16 (2.4),(3.5–14): Casimir included; differentiation to (3.8) divides by expansion. Expanding (3.12) retains minus versus plus in (3.14). Not a premise or journal check.
13. [Primary 13](https://arxiv.org/pdf/0807.2443v2) `55976ff2cc` pp. 2–3 (1–7): Jordan null form when Euler term vanishes; opposite scalar curvature sign in (7), additional focusing hypotheses.
14. [Primary 14](https://arxiv.org/pdf/1704.00353) `069c6f4bcb` p. 1 Theorem 1: time-oriented, at least $C^2$, globally hyperbolic and timelike complete; not the wall.
15. [Primary 15](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) `5618b4f41f` p. 3730 §§V–VI: Taylor selection and small corrections distinguished from quantum origin.
16. [Primary 16](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) `61b0ad0516` pp. 3314–15 (26–29), §V: flat vacuum perturbative constraint removes extra modes from quadratic energy; not applied at nonzero cosmological constant.
17. [Primary 17](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) `c57d14a515` pp. 1954–55 (3–10), 1957–58 (31–38): Friedmann brackets $2H\dot W-YW,X^2$, so $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ in (9) only; shifted cosmological constant cosh (38) is not this reconstruction.
18. [Primary 18](http://jetpletters.ru/ps/1520/article_23236.pdf) `6e45a56890` pp. 438–39 (1–3) and perturbation display: $+---$, photon 62 and −18, nonlocal polarization at perturbative order; not the 1980 article.
19. [Primary 19](https://arxiv.org/pdf/2612.37425v1) `9171a6f751` pp. 13,15–16,19,22 (59–63),(67),(69a),(79), Prop. 3.1 (92–96),(119–121): $C^4$ closed FLRW, sufficiently regular homogeneous isotropic massless conformal state, reference constant zero. See §2 above.
20. [Primary 20](https://arxiv.org/pdf/2007.14311v2) `2480881aed` pp. 2,5–6 (6),(24), Thm 3.1 (32–33): improved stress and symmetric two-points on static cylinder, $m^2+\xi_{\rm conf} R>0$, here 1 at unit radius.
21. [Primary 21](https://eprints.whiterose.ac.uk/id/eprint/155342/8/Fewster_2020_Class._Quantum_Grav._37_065010.pdf) `b70b72d65a` PDF pp. 11–12 (22–25): initial submanifold shape term and opposite kinetic sign. Both ends fixed in this review.
22. [Primary 22](https://arxiv.org/pdf/2510.26675v1) `5f11c5c330` pp. 2,9 (1.1), Theorem 3.1(i): global weighted NEC, ordinary null completeness and finite positive excess; weight $-\log f$, excess one for coincident multipliers.
23. [Primary 23](https://arxiv.org/pdf/1707.09058v2) `9ef709aeb7` pp. 4,20 Theorem 1.6(i), discussion and proof: printed finite excess clause differs from completeness used for the conformal metric. No use on cut charts.
24. [Primary 24](https://arxiv.org/pdf/1301.1174v2) `a18a101190` pp. 19–20 (113–116): signed square-root turn coordinate, not the compatibility equation tested here.
25. [Primary 25](https://arxiv.org/pdf/0806.0803v2) `58d76eedcc` pp. 6–8 Lemmas 2.1–4: conformal field, propagators and spectral condition on image, not stress subtraction.
26. [Primary 26](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) p. 2695 lower erratum: beginning-time limit in (3.3), two finiteness claims withdrawn. No ratio threshold inferred.
27. [Primary 27](https://arxiv.org/pdf/0803.4000v2) `e4adbc5719` pp. 3,6,13–14 (2),(24–26),(54–57): $\beta=-16\pi G_N b^\prime$, $\alpha=8\pi G_N(b^{\prime\prime}-2b^\prime/3)$ gives radicand divided by $c^2$ equal to $9/4-g_H$. The (56a) barotropic mode is absent here.
28. [Primary 28](https://arxiv.org/pdf/2608.09720v1) `b14b3a010f` pp. 9–12 (31–37), §4.2.1: auxiliary-field data, even branch in (36), numerical bounces, not this constraint surface.
29. [Primary 29](https://arxiv.org/pdf/2106.09037v1) `f8f279b9fe` p. 5 (3.1): reciprocal conformal factor, original affine tangent; rescale before converting derivatives.
30. [Primary 30](https://arxiv.org/pdf/0911.2997v1) `61a56d923b` pp. 2–3,5–6 (3),(7–9),(19–21), Fig. 2: full flat barotropic stability and underdamping precede this work, not the assigned-field cancellation. Use the actual discriminant, not a universal claim that stability forces oscillation.

The off-shell unit cylinder has the three time slots $-18,-6,3$ in [17], so its second term after division by three is $-2\beta_S$, not $-6\beta_S$ in (9). The single curvature contraction in [12,17] leaves Ricci-square in the trace. At $\Lambda=3$ the static metric passes the leading constraint and its time derivatives, not the spatial equation. Decline a general tensor, action, lapse or clock equivalence. **Unchecked** after journal requests: [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X). No inference from abstracts, the erratum or a different edition.

### Public records and internal gaps

I fetched the actual files from the [immutable archive](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs), including all 27 bridge modules. All 7, 7, 34 input hashes match their checksum lists and receipt maps. Challenge, Main and receipt SHA-256 in that order:

* wide · 120 / 121 · [Challenge.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/Challenge.lean) · [src/Main.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/src/Main.lean) · [receipts.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/receipts.json) · [comparator.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/comparator.json) · [lake-manifest.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/lake-manifest.json)
  ```text
  27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b
  8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b
  0d4e740ee2e9a89547647a5407318d85dd2b21c2335d0b932059b3b54b4660ab
  ```
* static-wide · 123 / 128 · [Challenge.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/Challenge.lean) · [src/Main.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/src/Main.lean) · [receipts.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/receipts.json) · [comparator.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/comparator.json) · [lake-manifest.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/lake-manifest.json)
  ```text
  94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71
  b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816
  5a658f44cf10c199efa8730380a3830780f986e51f60facee5693b9ad3b593e0
  ```
* wide2 · 155 / 161 · [Challenge.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/Challenge.lean) · [src/Main.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Main.lean) · [receipts.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/receipts.json) · [comparator.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/comparator.json) · [lake-manifest.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/lake-manifest.json)
  ```text
  0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11
  4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86
  f30924c65517d99ba4c7b3c56c87f0756a620ec6947518f84027b235cc0b38c5
  ```

Lean `leanprover/lean4:v4.35.0`; resolved revisions common to all three:

```text
mathlib            56a005855ea17e0b0958f73ec801ae140b0a1679
plausible          dfa4f38190d07c37e315953e08b90fe2d95b3c24
LeanSearchClient   d6b4c7be5be75ec4917c873ac50c756dc1436372
importGraph        a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
proofwidgets       df72b022e558978a1c50264cfc4d7fec86fa8e04
aesop              4a174c490d8707121c4a9290800489f105d85e07
Qq                 dce0ad79c486cb1fb504af04f953c3466b0c6db8
batteries          66e469188fe07963e5cf666c7d4433f45b8131c5
Cli                c24fe6078c630e89b489bffe59b3e20ac30d12c8
```

The Lake requirement, resolved Mathlib and export HEAD agree but `inputRev` is `v4.35.0`, not the commit. Keep the reported manifest warning open. The configs each compare Challenge/Main on one named `MasterConjecture` theorem, nanoda enabled, `Classical.choice`, `Quot.sound`, `propext` allowed. Plain reports nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. Read-only project and root statuses for these three names give intact locks and all six accepted exit-zero comparisons with matching Challenge/Main hashes. The frozen `sorry` is a specification. No proof jobs or clean replay here.

I checked the coordinate law at Challenge 19–64; 103–134 and 187–191 implement all-real differentiable affine motion with nonzero null velocity, exclusion of absolutely continuous timelike competitors and **total** integrability. At 158–182 and 199–237 the negative inverse time slot, all field components, smooth conserved tensors, one global conformal representation and causal WEC versus null NEC match the prose. At 245–262 the pointwise rank-one formula controls, not the multiplicity comment. These definitions occur in Main or W2Base1. Challenge/Main 274/8612 negate W with both multipliers positive, W with $F$ positive, N with $F$ positive; static 273/8636 negates N with both and N with $F$; bridge 274/573 combines these cases for 7–10. They do not certify DEC, a numerical coupling floor, fixed potential, state, parameter optimization or complete extensions.

UTC, December 2026: 11th closed lock 23:51, proved 150 at 23:58, static lock 23:59; 12th closed plain 00:02, bridge lock 00:06, closed paranoid 00:13, static failed 152 at 00:22, proved 153 at 00:26, static finishes 00:30 and 01:21, bridge failed 177 at 04:00, finishes 07:11 and 09:29. The first two ledger bodies hash to their Mains. The 8122-line bridge ledger body hashes to `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`, not the 603-line accepted Main. Its empty axiom list is not a successful split declaration audit. The [backfill](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-effective-coupling-wide2/receipts.json) `44f37203e593` contains 155 only; the next edition and archive include 161 with identical 34 inputs. This does not recover authenticated statement-first chronology, raw logs, build sidecars, the timed-out declaration audit or exact checker binaries.

I checked [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/positive-coupling.md) and actual raw digests. First `8d116a90` is internal only, then in order (commit : manuscript SHA-256 prefix):

`09bb91e90f : 385fd92010dd` → `fdf8f32326 : 1a361122c5e2` → `1e9312c8a1 : b53ff7464368` → `adfb82e9ff : 5cce6e00df28` → `eab1c1404f : 98cf6154de67` → `47f542b593 : 61da4ee8d961` → `9865df7e88 : be56af70e385` → `44bd260998 : 8434816b555f` → `782528a428 : 171bab2beec6`.

The backfill and archive themselves contain `385fd920` and `1a361122` respectively. No public v11 identity inferred. I retrieved the synthesis editions [v8 §4.3](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md#L707-L761) `dc0da7d800c5`, [v9 §6.1](https://github.com/benbromhead/alcubierre_metric/blob/195652f24136149165b9e400955b2a03a3108381/research/papers/frw-anec-classification.md#L1036-L1047) `68c3dd8a1174`, [v10 §6.1](https://github.com/benbromhead/alcubierre_metric/blob/70530f5f034e10a4570a34b3ba37b8c0a50705e2/research/papers/frw-anec-classification.md#L1080-L1097) `a7f81d166be3`. Distinguish the full positive-$C_\star$ comparison, unloaded hull and $.01,.40$ transfer pair. Their reverse references concern R12 v8, not approval of v11. The two search continuations in §§4.1,4.4 are internally reported origins, not a public solver environment, restart history or proof of optimal discovery.

## 7. Dispositions and remaining issues on the marker digest

“Met” means supported **in the scoped formulation**, not that every high-degree or optimization certificate was repeated. R10–11, R13–19, S01–02, S04–05, S08 and sibling decisions remain with those papers except for explicit cross-checks. No sibling status change.

| IDs | Disposition |
|---|---|
| R12v10M1, P2 / A03h.21 | Met §§4.4,6.6: unloaded baseline, five recipes, 667 included in hull, cosine exception and matched-sum hypothesis. |
| R12v10M2, P3 | Met key, §§6.6,A,B: separate trials and coordinates, positive frequency, unweighted comparison, unknown versus variant signs. See new P2. |
| R12v10P1 / A03k.7,.7a | Met §§6.2,6.6: stability of geometry is not generic finite repair; exact exceptional identity. |
| R12v10E1 / A03h.16 | Met §6.6: mixed pressure substitution, not interpolation of six signs. See new P1. |
| R12v10E2 / A03h.17–19,.18a | Met §6.6: three sharp costs under the specified list hypotheses, including split probe for +12. |
| R12v10E3 / A03h.20 | Met §6.6: one-sided cusp with moving probe. |
| R12v10E4 / A03k.8,.8a | Met §6.6: one-end coordinates and cubic obstruction, no independent two-end prescription. |
| R12v10E5 / A03k.9,.9a | Met §6.6: 89 Euler units versus six species, compensated. |
| R12v10E6 / A03k.10 | Met §6.6: one-end reciprocal divergence and bounded pressure cost. |
| R12v10E7 / A03h.22–24 / R23v10E1b | Met §6.6: separate necessary determinant bounds at .38,.39. |
| R12v11P1, P2 | New independent analytical refinements in §§3–4 of this report. Recheck before importing. No failure of v11's narrower claims. |
| R12v11E1, E2 | Supported separately in §5 of this report. Negative coupling at the optimizer excludes importing it as a witness. |
| R12v9M1–3, P1–3 | Met §§6.2,6.6–7: corrected weak floor, zero budgets, closed weight range, constrained scope, inclusive thresholds and pole test. |
| R12v9E1–4 / R23v9E1 | Met §§6.6,B: curvature-generated converse, no tube, repair directions, varying scalar end cost and unloaded cross-paper limits. |
| R12v8M1–4, P1–4 | Met §§1,4.5,6.2,6.5–7: edition lock, limiting jet, potential singularity, weak versus strict intervals, mass, conditional power two and separate list counts. |
| R12v8E1–5 | Scoped: fixed list and hull probes supported; residual-only ratio optimum not a witness. No independent high-degree varying moment or minimax isolation. |
| R12v7M1–4, P1–3 | Met §§2,4,6.2,6.5–7 except optimizer provenance: degrees 99/98, waist-only turn, relaxed index, diagnostic not physical conformal transformation, state conditional. |
| R12v7E1–7 / R12v6E1 | Met as local threshold, two 667 contacts and list window, sufficient-test failures, distinct replacement costs and constant Euler split. Not a universal optimum. |
| R12a / R2 / S03c,.4 / S10.6 | Met abstract and §§2,6.3–5: both vector prescriptions, units, finite subtraction and scales. |
| R12b,d / S03d,.5 | Met §1 and A: [6,7,9,10] and limits of wall analogy. |
| R12c / R12M1,.1 / R12-M1,.1 / A03-M1 / S03.6 | Met §2: rank, regularity, product and boundary scope. |
| S03a,.1,.2,e.1 / R12-C7.3 / R12-P8.3 | Met §§4–5: raw versus physical quantities, joint tests and half-floor with global premises. |
| S03b,.3 / R5 / R12P1 / R12-P1 / A03-P1 | Met §§3,6.2,A: scaled density, DEC versus wall SEC, residual unless realized. |
| S03e,.7 / A03v5-C4 search / R12-P6.4 | Partial §§4.1,4.4,7. Search data checkable; public solve-time lock, failures and restart record missing. |
| R3 analogue / S10b,.1 | Met §§4.5,6.1,6.7: no simultaneous survivor here. General question open. |
| R4,R6 analogues / A03v5-C3 | Met §§5,7,A: distinct cuts, extension signs, lines, completeness and inextendibility classes. |
| R12P2 / R12-P2 / A03-P2 / R12-P8.2 / R12v6P2 / S11b.4 | Conditional §§6.3–5: fixed reference, oscillator and transport, not general quantum realization. |
| R12-C7.1,.2 / R12-P8.1 | Met §§6.4–5: fractional and absolute budgets, 8876 exclusion and KG test. |
| R12-C9.1–3 / R12v6P1,P3,P4 / S01d | Met §§6.2–7: contractions not norms, compensation minus change, not one occupation family. |
| R7,R9 / S10a,.2,c,.3,.10 / A03v5-C1 / R12-P6.2,P8.4 | One classification and technical companion for certificates, contacts, assignments and rates. No propulsion or pipeline implication. |
| S10d,.7,e,.8 / R12-P6.3 / A03v5-C4 notation | Met key, revised abstract and references. |
| S11a,.1 / S10.9 | Open for inaccessible originals, except [26] and distinct [18] checked. |
| R12-C7.4 / S11b,.1,.2,.2a–b,.3 / A03v5-C2 / R12-P6.1 | Met for displayed editions [11–17] with stated limits. |
| S11b.2c–f | Decline stronger off-shell and clock claims. Full variation and journal reconciliation open. |
| R1 / R12e / S10.4 | Partial §7: immutable inputs, receipts and policy available. Resolve warning and require independent clean pinned replay. |
| R12e.1 / R12e.2 | Split audit still missing; 155 → 155/161 publication confirmed, authenticated edit/build order not recovered. Internal-only history not publicly replayable. |
| S12a / S10.5 | Independent physics report supplied. Require separate correctness report on identical bytes. |
| S12b | Signed contraction, independent computation and scoped chronology below/above; evidence gaps remain. |
| S12c / R8 | **Hold.** Human QFT-on-curved-spacetime review of state, subtraction, higher-order control, backreaction and physical interpretation required. |

## 8. Self-contained independent calculation

CPython 3.12.3 standard library. Command for the Python block alone: `python3 -I -B - < check.py` (or supply it directly on stdin). Executed in isolated eval using a fresh namespace, assertions enabled. No project inputs, report code, proof jobs or external packages needed. Computation is symbolic/rational except the explicitly numerical quadrature, Planck conversion, square root and display rounding. The two moment bounds used to enclose the 667 zero locus are inputs; the quadrature checks scale and sign only. The signed-slot block starts from the plane and Hessian reduction in §1. Polynomial control signs use the projective interval transform; a second radix packs signed pressure coefficients with an explicit absolute bound. The first seven output lines are probes in hundredths and floors in trillionths for sum, field, Euler, gap and load respectively. The next two are the other-branch ratios of §5. Mixed gap factors are integer lower ratios to displacement error. Contact rows are enclosing trials, not fitted extrema. Source SHA-256 `ed8e2744053b3ba4ee4684e159418240d2129b13cb1bb86339c1edcf4fdea3b0`.

```python
from math import comb,pi,sqrt,gcd
from fractions import Fraction as F
from collections import defaultdict,Counter
from itertools import product
# low seven bits for x, then five independent weight counters
class P(dict):
 def __add__(a,b):
  if not isinstance(b,P): b=P({0:b})
  c=P(a)
  for i,v in b.items(): c[i]=c.get(i,0)+v
  return P((i,v) for i,v in c.items() if v)
 __radd__=__add__
 def __mul__(a,b):
  if not isinstance(b,P):return P((i,v*b) for i,v in a.items()) if b else P()
  c=defaultdict(int)
  for i,v in a.items():
   for j,w in b.items():c[i+j]+=v*w
  return P((i,v) for i,v in c.items() if v)
 __rmul__=__mul__
 def __neg__(a):return a*(-1)
 def __sub__(a,b):return a+(-b)
 def __rsub__(a,b):return -a+b
 def D(a):return P((i-1,v*(i%128)) for i,v in a.items() if i%128)
 def at(a,t):return sum(v*t**i for i,v in a.items())
 def pure(a,k):return P((i%128,v) for i,v in a.items() if i//128==k)
 def strip(a): # divide by 1-x
  b=P();v=0
  for i in range(max(a)+1):
   v+=a.get(i,0)
   if v:b[i]=v
  assert v==0
  return b
 def xdiv(a):
  assert 0 not in a
  return P((i-1,v) for i,v in a.items())
 def ctrl(a,l=0,r=1,n=None): # coefficients in t after x=(l+r*t)/(1+t)
  if n is None:n=max(a)
  assert n>=max(a)
  b=[0]*(n+1)
  for i in range(n,-1,-1):
   for j in range(n-i,-1,-1):b[j]=l*b[j]+(r*b[j-1] if j else 0)+a.get(i,0)*comb(n-i,j)
  return b
rows=[(680,-820,485,-446,289,-129),(760,-558,223,-195,109,-57),(821,-388,101,-88,38,-24),(616,-1080,868,-980,1035,-1008,669,-235),(615,-1069,817,-890,898,-850,550,-194)]
x=P({1:1});z=1-x
K=P({128*32**i:d[0] for i,d in enumerate(rows)})
q=P({128*32**i+j:v for i,d in enumerate(rows) for j,v in enumerate((1000,)+d[1:])})
# H=sqrt(x)*a/q, H'=d/q^2, H''=2 sqrt(x) z b/q^3, H'''=e/q^4
k=K*K; Q=q*q; a=q-2*z*q.D(); d=z*(a*q+2*x*(a.D()*q-a*q.D()))
b=q*d.D()-2*d*q.D(); e=2*z*((1-3*x)*q*b+2*x*z*(q*b.D()-3*b*q.D()))
U=z*Q*Q; H2=k*x*a*a; X=H2+U; Y=k*d-U; W=2*X+Y
h=2*k*k*(e+6*d*d+6*x*z*a*b)+4*U*(H2-k*d-U)
y=2*k*Q*Y; j=4*X*Y; C=k*k*Q*Q; R=U*U
box=3*Y*W-12*k*x*a*(k*(z*b+2*a*d)-U*a)
assert box==3*Y*W-12*k*x*z*a*(q*W.D()-2*q.D()*W)
D0=6*X*X+j;D1=2*box-h
cols=[h,y,j,C,R]; keys=sorted({i//128 for i in C});assert len(keys)==495
assert h==4*W*Y+4*k*z*((1-3*x)*q*(q*W.D()-2*q.D()*W)-x*a*(q*W.D()-2*q.D()*W)+2*x*z*(q*(q*W.D()-2*q.D()*W).D()-3*q.D()*(q*W.D()-2*q.D()*W)))
def probe(m,n):
 powers=[m**i*n**(58-i) for i in range(59)];out=[]
 for f in cols:
  c=defaultdict(int)
  for i,v in f.items():c[i//128]+=powers[i%128]*v
  out.append(P(c))
 return out
def br(p,r):return [p[0]*b-r[0]*a for a,b in zip(p[1:],r[1:])]
def least(a,b,m=1,n=1):
 assert min(b.values())>0 and len(b)==len(a)
 return min((10**12*m*a[i])//(n*v) for i,v in b.items())
waist=probe(0,1); near=probe(1,100)
for s,r in [(1,38),(1,39),(1,40),(0,37),(0,38),(0,39),(0,40)]:
 p=near if s else waist;t=probe(r,100)
 assert min(near[0].values())>0>max(t[0].values())
 Yb,Jb,Cb,Rb=br(p,t);assert len(Cb)==4845
 print(s,r,least(Yb,Cb),least(Jb,Cb),least(Yb,Jb),least(Yb,Rb,3,4),least(Jb,Rb,3,4))
for _,yy,jj,cc,rr in [waist,near]:
 i=8*32**4
 check=(1000*yy-202*jj)*waist[3][i]+50*cc[i]*waist[0]
 print('other branch',least(yy,cc),least(jj,cc),least(yy,rr,3,4),least(jj,rr,3,4),least(check,cc,1,1000*waist[3][i]))

# E2: use an isolating box, independently bound bracket coefficients throughout it
i=8*32**4
hp,yp,jp,cp,rp=[t.pure(i) for t in cols]
M=(hp[0]*yp-yp[0]*hp).xdiv().strip();V=(hp[0]*jp-jp[0]*hp).xdiv().strip()
T=M.D()*V-M*V.D();assert hp[0]>0
L=F(36,100);H=F(37,100);assert max(T.D().ctrl(L,H))<0<min(V.ctrl(L,H))
n=10**45;m=368136976039817667300763674484016996140013571
l=F(m,n);r=F(m+10,n);assert L<l<r<H and T.at(l)>0>T.at(r)
lo=F(20137422030705832855,10**20);hi=lo+F(1,10**20)
assert min((M-lo*V).ctrl(l,r))>0>max((M-hi*V).ctrl(l,r))
print('isolated',max(M),max(V),max(T),float(l))
# Integral l1 derivative bound at rational probe; code keeps unscaled integer pair inputs.
p=probe(m,n);ym,jm=br(waist[:3],p[:3]);gap=10000*ym-2014*jm
assert len(jm)==4845 and len(p[0])==495
err=58*10*n**57*max(sum(abs(v) for v in a.values()) for a in cols[:3]);assert max(p[0].values()) < -err
err*=max(sum(map(abs,t.values())) for t in waist[:3])*2
assert min(jm.values())>err and min(v for k0,v in gap.items() if k0!=2*i)>12014*err
print('mixed gap factors',min(jm.values())//err,min(v for k0,v in gap.items() if k0!=2*i)//(12014*err))
ka=K.pure(32**4)[0];qa=q.pure(32**4);aa=a.pure(32**4);hw=ka**2*qa*qa
xp=X.pure(4*32**4);wp=W.pure(4*32**4);bx=box.pure(i)
for B in (lo,hi):
 A=(yp[0]-B*jp[0])/hp[0];Z=B*V-M;Nc=A*hp+B*jp-yp
 assert hp[0]*Nc==x*z*Z
 den=3*xp*hw-3*B*xp*xp+A*bx
 assert min(Z.ctrl(0,L)+Z.ctrl(H,1)+Z.D().D().ctrl(L,H))>0
 margin=(den-Nc).ctrl();assert min(margin)>0
 # Reconstruct necessary scalar test using N_c/C, differentiate numerator before removing the double root.
 turn=2*x*z*qa*Nc.D().D().D()+(3*(1-3*x)*qa+9*x*aa-24*x*z*qa.D())*Nc.D().D()
 assert min(turn.ctrl(l,r))>0 and min(Nc.D().D().ctrl(l,r))>0
 fw=1-2*(A*wp+B*xp).at(F(1,4))/hw.at(F(1,4))
 print('contact',float(A),float(-B/A),float(fw),'density>N and failed KG')
Nstrict=(-2212*hp+22120*jp-100000*yp).strip()
def pos(t,l=0,r=1,depth=10):
 if min(t.ctrl(l,r))>0:return 1
 assert depth>0
 d=F(l+r,2);return pos(t,l,d,depth-1)+pos(t,d,r,depth-1)
print('interior leaves',pos(Nstrict))

# Mixed pressure margin and unshifted-list minima, working in y=x/(1-x) coefficients.
def strips(f):
 out=defaultdict(P)
 for i,v in f.items():out[i//128][i%128]=v
 return out
def table(f):return {i:t.ctrl(n=58) for i,t in strips(f).items()}
def leaves(t,d=2):
 if min(t)>0:return 1
 assert d>0
 n=len(t)-1; left=[sum(t[k]*comb(n-k,j-k) for k in range(j+1))*2**(n-j) for j in range(n+1)]
 right=[sum(t[k]*comb(k,j) for k in range(j,n+1))*2**j for j in range(n+1)]
 return leaves(left,d-1)+leaves(right,d-1)
# split: parent argument y=t/(2+t) or y=1+2t; left sum must use 2^(n-j)
D,T1,Rt=table(D0),table(D1),table(R)
assert len(D)==len(T1)==len(Rt)==495 and min(map(min,T1.values()))>=0
assert min(min(3*a0-2*a1 for a0,a1 in zip(D[k0],T1[k0])) for k0 in D)>0
hb,_,jb,_,rb=probe(19,20)
def margin(t,s):
 # Prepack x coefficients into blocks; choose radix using absolute l1 bound.
 hh=s*jb-t*hb; dd={i:[2*(s*v+t*w) for v,w in zip(D[i],T1[i])] for i in D}
 M=max(max(map(abs,hh.values())),max(rb.values()));N=max(max(map(max,Rt.values())),max(max(map(abs,w)) for w in dd.values()))
 bits=(2*495*M*N).bit_length()+2; mask=(1<<bits)-1
 def pack(v):return sum(c<<(bits*i) for i,c in enumerate(v))
 v=P((k0,pack(v)) for k0,v in dd.items())*rb+P((k0,pack(v)) for k0,v in Rt.items())*hh
 out=Counter()
 for num in v.values():
  t0=[]
  for _ in range(59):
   w=(num+(1<<(bits-1))&mask)-(1<<(bits-1));t0.append(w);num=(num-w)>>bits
  assert not num
  out[leaves(t0)]+=1
 assert sum(out.values())==4845
 print('pressure leaves',t,s,sorted(out.items()))
margin(-1,1);margin(-2,3)
for w,t,s in [(4,9,31),(2,-6,31),(2,-1,1)]:
 idx=8*32**w
 if s==1:
  ext={key:3*(j+h).pure(key).strip().strip().at(1) for key in keys}
  den={key:4*R.pure(key).strip().strip().at(1) for key in keys}
  frac=F(ext[idx],den[idx]);assert all((ext[i0]-den[i0]*frac>0)==(i0!=idx) for i0 in keys)
 else:
  frac=F(3*(s*waist[2][idx]-t*waist[0][idx]),4*s*waist[4][idx])
  for point,pq in ([(waist,F(t,s)),(waist,-1)] if t>0 else [(waist,F(t,s)),(waist,F(-1,3)),(probe(1,20),F(-1,3)),(probe(1,20),-1)]):
   v=3*point[2]-3*pq*point[0]-4*frac*point[4]
   assert min(v.values())>0 and len(v)==495-(pq==F(t,s))
 dif=4*frac*R.pure(idx)-3*j.pure(idx)+3*F(t,s)*h.pure(idx)
 test=dif.strip().strip().strip() if s==1 else dif.strip().xdiv()
 assert min(test.ctrl())>0;print('minimum',frac)
 if s==1:
  den0=4*R.pure(idx).strip().strip().at(1);az=test.at(1)/den0;bz=F(3*h.pure(idx).strip().at(1),den0)
  print('cusp',az,bz,2*sqrt(az*bz))

# Scalar-slot contraction from normal and fiber sectional curvature
for sign in (-1,1):
 H0,U0,h1,h2,h3=[P({32**i:1}) for i in range(5)]
 # multivariate products only: x derivatives not used in this block
 Xg=H0*H0+U0;Yg=h1-U0;Wg=2*Xg+Yg
 Wp=h2+4*H0*h1-2*H0*U0;Wpp=h3+4*h1*h1+4*H0*h2+4*H0*H0*U0-2*h1*U0
 normal=-sign*(h1+H0*H0);fiber=-sign*Xg
 ri=[3*normal]+[normal+2*fiber]*3;he=[-6*Wpp]+[-6*H0*Wp]*3
 tr=sum(ri);sq=sum(v*v for v in ri)
 E0=[r-F(1,2)*tr for r in ri];E1=[2*d-2*sum(he)+F(1,2)*tr*tr-2*tr*r for r,d in zip(ri,he)]
 E3=[r*r-F(2,3)*r*tr-F(1,2)*sq+F(1,4)*tr*tr for r in ri]
 assert tr==-6*sign*Wg
 for f,v,w,wt in [(E0,3*Xg,-2*Yg,1),(E1,3*Yg*Wg-6*H0*Wp,4*Wg*Yg+2*(Wpp-H0*Wp),F(-sign,6)),(E3,-3*Xg*Xg,4*Xg*Yg,-sign)]:
  assert sign*wt*f[0]==v and sign*wt*(f[0]-f[1])==w
 print('signed slots',sign,'pass')
ends=[(2631,10,1813,14),(2229,14,1517,20),(1759,20,1238,28),(3282,7,2609,F(17,2)),(2674,F(17,2),2212,10)]
counts=[0,0,0]
for ii,(u0,r0,u1,r1) in enumerate(ends):
 id0=32**ii;ka=rows[ii][0];qa=q.pure(id0);qw=ka**2*qa*qa
 xp,yp,wp=[t.pure(id0*4) for t in [X,Y,W]];hp,jp,bp,rp=[t.pure(id0*8) for t in [h,j,box,R]]
 y0=F(yp[0],qw[0]); assert min((y0*qw-yp).xdiv().ctrl()+(y0*qw+yp).ctrl())>0
 Yd=yp.D()*qa-2*yp*qa.D();pt=F(13,50);xs=pt*pt
 for side,(si,ri) in enumerate([(u0,r0),(u1,r1)]):
  u=F(si,10**5);B=u*ri;coupl=qw+2*u*wp-2*B*xp
  Np=(-2*yp*qw-u*hp+B*jp).strip();dens=3*xp*qw-3*B*xp*xp-u*bp
  if ii<3:
   ix=2*ii+side
   for col,(pol,cuts) in enumerate([(Np,[2,1,1,0,0,0][ix]),(coupl-ka**2*F([12328076,2489533,10101781,2920759,9037860,2651573][ix],1000),side),(dens,0)]):
    grid=[0,F(1,2),F(3,4)][:cuts+1]+[1]
    for left,right in zip(grid,grid[1:]):
     controls=pol.ctrl(left,right);assert min(controls)>=0;counts[col]+=len(controls)
  at4=F(1,4);floor,ceiling,amin,dmin,d2min=((6575,120,180,129,386) if ii<3 else (10000,130,200,124,376))
  assert 3*B*(xp+yp)[0]>F(amin,100)*qw[0] and coupl.at(at4)<F(4 if ii<3 else 9,100)*qw.at(at4)
  assert 2*B*xp.at(at4)>F(1069 if ii<3 else 1220,1000)*qw.at(at4)
  assert B*(2*pt*(1-xs)*Yd.at(xs))**2>(F(dmin,100)*y0*ka**2*qa.at(xs)**3)**2
  assert 2*B*abs(Yd[0])>F(d2min,100)*y0*ka**2*qa[0]**3
  for pol in (coupl-F(floor,10**6)*qw,F(ceiling,100)*qw-2*B*xp,dens-z*Np,Np-F(1,200 if ii<3 else 500)*qw*qw,(dens-3*(1-B)*qw*qw).strip()):pos(pol)
  tx=F(117 if ii==1 and side==0 else 83 if ii==2 and side==0 else 0,1024)
  ppm=(3*10**6*Np.at(tx))//(4*B*rp.strip().at(tx));pos(3*10**6*Np-4*B*ppm*rp.strip())
  print(ka,si,ppm)
print('table counts',counts)
# 667 and close-to-scalar compensation lists at ratio ten
mix=lambda f:sum((t*4**(j0%32) for j0,t in strips(f).items() if not j0%(32**4)//32),P())
qa=mix(q);ka=mix(K)[0];qw=ka**2*qa*qa
xp,yp,wp,hp,jp,bp=map(mix,(X,Y,W,h,j,box))
for delta in map(F,('0','.04846527411367','.04846527411369')):
 slope=F(31,9) if delta else 10
 A0=(slope*delta*jp-2*qw*yp).strip();B0=(slope*jp-hp).strip();critical=A0*B0.D()-B0*A0.D()
 umin=-F(A0[0],B0[0]);assert min((A0+umin*B0).xdiv().ctrl())>0
 bb=critical.ctrl(F(3,4),1);cnt=sum(v<0 for v in bb);assert all(v<0 for v in bb[:cnt]) and all(v>0 for v in bb[cnt:])
 l,r,uu,vv=map(F,('.80559761','.80559763','.026211543','.026211544') if delta else ('.80180','.80181','.02574166506898','.02574166506899'))
 assert critical.at(l)<0<critical.at(r) and max(B0.ctrl(F(3,4),1))<0
 assert (A0+vv*B0).at(F('.8056' if delta else '.8018077'))<0
 for u in (uu,vv):
  m=A0+u*B0;test=2*x*z*qa*m.D().D().D()+(3*(1-2*x)*qa-42*x*z*qa.D())*m.D().D()
  assert min(m.D().D().ctrl(l,r)+test.ctrl(l,r))>0
 print('667',float(umin),max(critical),cnt,pos(A0+uu*B0,depth=22))
 if not delta:
  ul=umin;uh=uu
  for u,fl,fh in [(ul,'.04617307994','.04617307995'),(vv,'.02301265602','.02301265603')]:
   pos((1-F(fl))*qw+2*u*(wp-10*xp),depth=22)
   assert ((1-F(fh))*qw+2*(ul if u==ul else uu)*(wp-10*xp)).at(F('.26215253'))<0
  for u in (ul,vv):pos(3*xp*qw-30*u*xp*xp-u*bp-z*(A0+u*B0))
for s,m,v in product(range(96),range(18),range(7)):
 E2=2*s+11*m+124*v;Al=s+3*m-18*v
 if Al>0 and (E2<=190 or s+(m+1)//2+v<=6) and ul<F(Al,E2+20*Al)<uh:
  print('exception',s,m,v,F(Al,E2+20*Al))
cc=sqrt(60*pi*2044287/98150000);print('Planck',round(cc,6),round(6*(2.64+(1000/680)**2)*cc**2,5))

from math import sin,fsum
# numerical midpoint quadrature in sin^2(angle), not a proof
vals=[]
for ix in range(1024):
 xx=sin((ix+.5)*pi/2048)**2
 def hor(t):
  s=0.
  for i in range(max(t),-1,-1):s=s*xx+t.get(i,0)
  return s
 qq=hor(qa);aa=qq-2*(1-xx)*hor(qa.D());hp0=aa/qq
 Up=(1-xx)*(qq/ka)**2;Xv=xx*hp0**2+Up
 Yv=(1-xx)*(hp0+2*xx*(hor(qa.D())*(3-hp0)-2*(1-xx)*hor(qa.D().D()))/qq)-Up
 vals.append((Yv*qq/ka,Xv*Yv*qq/ka,(2*Xv+Yv)*Yv*qq/ka))
my,mxy,mwy=[fsum(v)/1024 for v in zip(*vals)]
print('667 sample',*[round(i,11) for i in [my/(2*mwy),mxy/mwy,*[-2*my+4*59*u*mwy/31 for u in [.0254,.02553]]]])
assert min(v[0] for v in T1.values())>0
mp=[];onsets=[]
for ii,(u0,r0,u1,r1) in enumerate(ends):
 idx=8*32**ii;qa=q.pure(32**ii);den=R.pure(idx).strip();mp=[]
 for si,ri in [(u0,r0),(u1,r1)]:
  u=F(si,10**5);B=u*ri;nf=(u*h.pure(idx)-B*j.pure(idx)).strip();ff=-F(3*nf[0],4*den[0])/B
  assert min((3*nf+4*ff*B*den).xdiv().ctrl())>0;onsets.append(ff)
  n0=-y.pure(idx).strip()-nf;mp.append(750000*n0*F(1,B))
  assert pos(750000000*n0-804467*den) and (750000000*n0-2853625*den).at([0,F(2113,20000),F(203331,2500000),0,0][ii])<0
  if ii==2 and si==1759:pos(750000000*n0-2853624*den,depth=18)
  if ii==3 and si==2609:assert (750000000*n0-804468*den)[0]<0
  if ii!=1:assert (mp[-1]-8875*den).at(F(83,1024) if ii==2 else 0)<0
 if ii!=1:continue
 slope=mp[1]-mp[0];ls=F(1,10);rs=F(11,100)
 assert slope[0]<0 and min(slope.ctrl(ls,rs))>0
 for w in map(F,['.737','.739']):
  mc=mp[0]+w*slope;der=z*qa*mc.D()+(qa-8*z*qa.D())*mc
  tt=2*x*z*qa*der.D().D()+((3-4*x)*qa-30*x*z*qa.D())*der.D()
  pad=mc-8876*den
  assert min(der.ctrl(0,F(1,100))+tt.ctrl(ls,rs)+der.D().ctrl(ls,rs)+pad.ctrl(F(1,100),ls)+pad.ctrl(rs,1))>0
  assert der.at(ls)<0<der.at(rs) and (mc-8875*den).at(F(2113,20000) if w<F('.738') else 0)<0
 for w in map(F,['.738137691947','.738137691948']):
  mc=mp[0]+w*slope;comp=den[0]*mc-mc[0]*den
  if w<F('.738137691948'):assert comp.at(F('.10562681'))<0
  else:pos(comp,ls,rs,18)
  print('760',round(float(mc[0]/den[0]),9))
 for w in map(F,['.738036404','.738143418']):pos(162248*(mp[0]+w*slope)-1440*10**6*den,depth=22)
print('onsets',round(float(min(onsets)),8),round(float(max(onsets)),8))

# x and u for varying family only: use high digit as u power
uu=P({128:1});BB=F(1,2)*(1+F(11,5)*uu-F(57,4)*uu*uu)
qa=1+uu*P({i:F(v,2000) for i,v in enumerate([-7400,16180,-2174,-1880,389])})+uu*uu*P({i:F(v,100) for i,v in enumerate([-415,668,5020,-2246,-4027])})
a0=qa-2*z*qa.D();qq=qa*qa;rr=qq*qq;xx=x*a0*a0+z*rr;yy=z*(qa*a0+2*x*(a0.D()*qa-a0*qa.D())-rr)
ww=2*xx+yy;dd=qa*ww.D()-2*ww*qa.D();hh=4*ww*yy+4*z*(((1-3*x)*qa-x*a0)*dd+2*x*z*(qa*dd.D()-3*qa.D()*dd))
jj=4*xx*yy;bx=3*ww*yy-12*x*z*a0*dd;Nc=-2*qq*yy+BB*jj-uu*hh;dc=3*qq*xx-3*BB*xx*xx-uu*bx
end=F(37,2000)
def du(t,n=1):assert min(t)>=128*n;return P((i-128*n,v) for i,v in t.items())
def dz(t):return sum((P({i+128*m:v for i,v in s.strip().items()}) for m,s in strips(t).items()),P())
def ucols(t):
 deg=max(t)//128;ts=strips(t)
 return [sum((ts[j]*(end**j*F(comb(i,j),comb(deg,j))) for j in ts if j<=i),P()) for i in range(deg+1)]
def atU(t):return ucols(t)[-1]
def bounds(t):return [F(c,comb(max(pol),i)) for pol in ucols(t) for i,c in enumerate(pol.ctrl())]
gap=du(dz(2*uu*(ww-2*qq)-2*BB*(xx-qq)))
print('varying floor',min(bounds(gap)))
for expr in (dc,dc-Nc,du(dz(Nc),2),11*qq+du(yy),11*qq-du(yy)):
 for t in ucols(expr):pos(t)
der=du(yy.D()*qa-2*yy*qa.D())
assert min(t.at(F(4,25)) for t in ucols(F(84,125)*der-26*qa*qq))>0
assert min(t.at(0) for t in ucols(2*der-108*qa*qq))>0
assert min(t.at(1) for t in ucols(du(dz(yy))))>0
assert min(bounds(6*xx*xx-2*bx+hh+jj))>0
cost=du(dz(dz(hh+jj)))
def at1(t):return P((m*128,v.at(1)) for m,v in strips(t).items())
assert min(bounds(dz(at1(cost)*rr*rr-cost*at1(rr*rr))))>0
print('varying scalar',round(float(3*end*atU(cost).at(1)/(4*atU(qa).at(1)**8)),8))
na=-1000*hh-jj;da=3*xx*xx-1000*bx;rad=z*z*rr*rr
print('varying split',pos(atU(dz(na+8000*rad))),round(float(atU(2*da-na+4000*rad).at(F(173,200))/atU(rr).at(F(173,200))),7))
```

**Observed output**

```text
1 38 48314928462 194229950192 198687882247 19983438042 82912159286
1 39 48918816691 200007199942 198521589187 19876870036 83471153301
1 40 48287741982 203012711457 198298208375 19569424897 83161898867
0 37 63671752738 261628163759 201373166330 24462787713 103691245583
0 38 64222716214 266501683507 201332749549 24408178310 105467598722
0 39 64240595218 269109642351 201237200890 24205362873 105269039339
0 40 63676868888 269215558739 201090243574 23837228038 104337247857
other branch 584821445579 1735269651489 106018386991 560610150000 257411391903
other branch 549959011275 1637381310434 103595974239 550879624886 236257805606
isolated 56 56 97 0.36813697603981765
mixed gap factors 14562938114367201951129 68942914915310534563
contact -0.00912831093254384 22.06040326574855 -0.01731073889100026 density>N and failed KG
contact -0.00912831093254384 22.06040326574855 -0.01731073889100026 density>N and failed KG
interior leaves 1
pressure leaves -1 1 [(1, 4638), (2, 198), (3, 9)]
pressure leaves -2 3 [(1, 4845)]
minimum 8481195135888357/24800000000000000
minimum 156869317169759487/242187500000000000
minimum 8538734011822152152/22692580995753387
cusp 8680032973014105681380/1611173250698490477 645193037388352/35512646315733 625.7096884915292
signed slots -1 pass
signed slots 1 pass
680 2631 4799
680 1813 5092
760 2229 8527
760 1517 7070
821 1759 8111
821 1238 5996
616 3282 3653
616 2609 3627
615 2674 5570
615 2212 6018
table counts [420, 198, 258]
667 0.025131434159591806 98 21 20
667 0.024179462790416235 99 23 11
667 0.024179462790386227 99 23 11
exception 0 10 1 2/79
exception 22 2 1 1/39
exception 27 0 1 9/358
Planck 1.981419 113.13137
667 sample 0.04846527411 0.35972335428 -0.00012772046 0.00012848892
760 8875.341471376
760 8875.34147137
onsets 0.47201641 0.64159765
varying floor 4960602824518294153646926749/3276800000000000000000000000
varying scalar 15.6908063
varying split 4 -6.7335326
```
