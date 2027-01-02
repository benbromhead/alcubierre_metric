# A03 / R12 · Independent physical-relevance review 22 · v12

<!-- review: physics b3e2a946f6ae023332bc0816b19f94c3de687f0d3fa52bdcefd7fe0b08edd10f -->

## Abstract and decision

**Physics agent verdict: retain the counterexamples for the exact unreduced law; hold external submission and the semiclassical application.** I hashed [v12](positive-coupling.md) to `b3e2a946f6ae023332bc0816b19f94c3de687f0d3fa52bdcefd7fe0b08edd10f`. A negative, absolutely convergent **Einstein** integral on a complete achronal line survives both natural extensions. Neither original chart is complete. For ratios 10–28 the three recipes have $.006575\le\inf F<.040$, $1.069<\sup 2\beta X\le1.20$, joint amplitude above 1.8 and derivative ratios above 1.29 and 3.86. The displayed 12-scalar, one-vector trace match gives $R(0)\ell_P^2\simeq113$. Even at arbitrarily large ratios the varying family's second rate exceeds 5.8698. Positivity of a restricted Ricci multiplier is neither perturbative control nor evidence of a healthy graviton propagator.

I recover the perturbed field-onset implication, the Gaussian obstruction, the split-simplex bracket and the distinct contact tests. On 667 a rate change reverses the unweighted **residual plus assigned field** integral, not the Einstein integral. The five-recipe residual capacity is at most about $0.88753415\%$ of the Euler coefficient, far below the field requirement. Separately I verified the journal's three varying-family radiation maxima and two exponential wall examples. At the new minimum integer occupation count I find an additional severe scale problem for the reconstructed scalar. This report is analytical and computer-assisted, not a Lean certificate, new state identification or human review.

**Locks and attribution.** Original checkout and public [v11](https://github.com/benbromhead/alcubierre_metric/blob/f6debd56fc4667d680a0d9dd74a1f84bb477129e/research/papers/positive-coupling.md) `6d34ca2d004e17da8046ac525f2f5a278c5bce00cfd27b4453665b6443e2d5e4`; [correctness 19](positive-coupling.review19.md) `60a2cb47a298e6226fe6442a43d5c0ff18fb331d385cce73b1a216e5c7c39aa5`; [physics 20](positive-coupling.review20.md) `27e046a3d6f2fbe0e3723a349f02e630fcca6bcbee9d602747eb2b6a133f7bac`. I compared the changes against those bytes. SHA-256 prefixes: [six drafts](../../logs/002-six-draft-review.md) `4003a69e8c58`, [requests](../../logs/003-review-requests.md) `f7b883ed0645`, [22](../../logs/20270101T220003Z.md) `96589e6e95c7`, [23](../../logs/20270101T230003Z.md) `4a0cd26357e3`, [12](../../logs/20270102T120003Z.md) `057694dbab53`. I checked two separate [13 journal](../../logs/20270102T130003Z.md) prefixes: 9274 bytes `c9b581d1bd68920e9f0722103f4c82dcd4647390b5732d7a370df566d30d5cff`, 15477 bytes `1f1055461d247fa46397459576afe93d95a9b1fd090286a5acae10ff94142cbe`. **Neither supplement is part of v12.** Feff3 (Claude Opus 5.5) supplied the finite recipes; AFGap (Claude Opus 5.5) the varying family. The review lead (GPT-6.3 Astra) supplied the later journal calculations unless explicitly attributed otherwise below. The onsets and Gaussian NEC test originated in physics 20 as regards perturbed equality and the frozen-Gaussian obstruction, respectively; the coordinate clarification and quarter-point test in correctness 19. I did not run historical calculation code.

| Symbol | Meaning in this report |
|---|---|
| $e,\xi,b$ | Proper normal sign and coordinate, warp ($b=a$ in cosmology) |
| $G,T^Q,S_{\rm cl},\alpha,\beta$ | Einstein total, specified local term, residual; closed pair, actual pair $-e(\alpha,\beta)$ for the two curved-slice warps |
| $P,\mu,f,F$ | Schouten, its metric coefficient, scalar and net null multipliers |
| $H,U,X,Y,W$ | Normal log rate, $b^{-2},H^2+U,H_{,\xi}-U,Y+2X$ on those warps; use $U=0$ for plane slices; bars remove rate units |
| $c,r,u,A,B;K,q,x,z$ | Inverse length, absolute ratio, $\lvert\alpha\rvert c^2,-u,\lvert\beta\rvert c^2$; shape constant and polynomial, $\tanh^2(c\xi),1-x$ |
| $\rho,p,N;\varphi,V$ | Closed residual density, pressure, sum; reconstructed field and potential |
| $\ell,k,\eta,L,v;\mathcal B,D_j$ | Affine parameter and tangent, conformal coordinate, lifetime, reciprocal warp; amplitude and normalized rates |
| $G_N,\ell_P,\lambda_g,\alpha_{\rm KM},n_s$ | Newton constant, Planck length, full gravity action coefficient, per-scalar stress freedom and real scalar count |
| $Q_q,a_q,p_q,\mathcal M,\Delta,f_g$ | Field, box assignment, $-a_q/\beta$, field plus residual, $Bp_q-u$, gravity-only multiplier |
| $d_a,n_a,h_Q,j_Q,J_a$ | Unloaded field density and null sum in $Bc^2$ units; box and Euler null responses, $(ca)^{-4}$ |
| $C_r,\delta_r,\delta_*,\delta_N,\delta_D;\ell_Q,\ell_D$ | Radiation constant, its fraction of $\beta$, residual ceiling and field NEC and DEC onsets in fractions; separate trial loads times $c^2$ |
| $\mathbf c,\mathbf h,\mathbf y,\mathbf j,\mathbf r$ | Columns $1,h_Q,2\bar Y,j_Q,J_a$ cleared by $K^4q^4$; brackets are two-row determinants |
| $g_H,s_e,t_e,A_s,D_s,U_2$ | Metric-mode coefficient, outward rate time, $e^{-s_e}$, physical scalar amplitudes, leading spatial-curvature coefficient |
| $m_Y,m_{XY},m_{WY},\omega_g,\tau_g$ | Three conformal moments, affine weight, negative log slope |
| $C,Q,Z,E,K_0,G_1,G_2,\mathcal T$ | Varying-family dimensionless capacity, numerator, denominator, partial derivative tests, two modified parameter tests, turn operator (§4) |
| $\xi_b,\zeta_b,X_b,Y_b,P_b,B_b,A_b,\psi_b;H_b,p_b,N_b$ | Appendix B coordinates, axial scale, prescribed multiplier, transverse amplitude and profile; frozen rate, pressure and null sum |
| $d_0,d_1,d_3,\sigma,V_b;\kappa,d_w,e_w,r_w,t_w$ | Tensor coefficients, half-line sign, oriented rate; exponential-wall parameters, sech and squared tanh |

## 1. Reduction, geometry and validity

For $e\,d\xi^2+b^2\gamma_{-e}$ the cross connections are $-eHg_{ij}$ and $H\delta^i_j$. The derivative of the first contributes $-e(H_{,\xi}+2H^2)$ in a normal plane; the product correction restores $eH^2$. The fiber planes add intrinsic $-eU$ to $-eH^2$. Summing sectional curvatures gives mixed Ricci slots $-3e(X+Y),-e(3X+Y)$ with multiplicities one and three, $R=-6eW$, $P=-eXg/2-Yd\xi^2$. The mixed Hessian slots are $-6(W_{,\xi\xi},HW_{,\xi})$. Contracting (1) gives normal **covariant** entries $3X,-6HR_{,\xi}-18eYW,3eX^2$ for $G,H^{(1)},H^{(3)}$. Taking $e$ times the mixed normal-minus-fiber difference gives their null coefficients. Thus for both sign choices with both couplings reversed together,
$$
 F=1-2\alpha W-2\beta X,\quad \rho=3X-3\beta X^2+\alpha(3YW-6HW_{,\xi}),\quad N=-2YF+2\alpha(W_{,\xi\xi}-HW_{,\xi}).
$$
The residual normal entry is $\rho$, slice multiplier $-ep$. The identities $X_{,\xi}=2HY$ and $W_{,\xi}=Y_{,\xi}+4HY$ give $\rho_{,\xi}+3HN=0$ without division at a turn. Slice symmetry handles the other components, Bianchi the total. The calculation below checks the contractions symbolically for both signs, also covering the frozen plane by setting the intrinsic term to zero.

Here $T^Q=-\alpha H^{(1)}/6-\beta H^{(3)}$ on the closed branch, $f=1-2\alpha W$ there. I use $S_{\rm cl}=G-T^Q$ only as a **residual** until a specific field construction. The two diagnostic components are not tetrad-boost-uniform stress bounds. The varying inputs are $0<u\le37/2000$, $B=(1+11u/5-57u^2/4)/2$ and $K=1$. Coefficients of $q$ and all five paired endpoints are transcribed explicitly in the appendix. For fixed shapes interpolate in the pair $(A,B)$, not in the ratio or in a table of extrema.

The general mixed Ricci base is $2\mu+R/6$, not $\mu$. The deviation squares to itself times its trace even in the nilpotent case. This gives $H^{(3)}_{kk}=-4\mu R_{kk}$. Multiplicity alone is insufficient. Uniqueness follows by rank; three remainders have common kernel, bounding centered differences of the scalar by those of the matrix in a smooth frame. Two-point continuity and both quadratic midpoint bounds give local $C^{1,1}$. In $R_{kk}=(f'/F)'+(FS_{{\rm cl},kk}+f'F')/F^2$ the product sign is plus. A negative index would give a timelike variation: use a parallel complementary null field times the primitive of the second-order coefficient minus its mean to make that coefficient uniformly negative without moving either endpoint. With nonnegative index the whole-square ramp cost is at most $6/L_b$ for plateau parameter $L_b$; polarization kills the screen curvature. The relaxed inequality then forces $f'/F=0$ by integrating the reciprocal on the side where its sign persists. This is not splitting, and positivity alone supplies neither slope nor boundary control.

**Cuts and extensions (§5, A).** The hemisphere map uses $\cos\eta+Z_0>0$. Its nested hyperbolic coordinates give $1+|\mathbf y|^2=\prod_i\cosh^2\xi_i$ for gnomonic $\mathbf y$. The Poincaré sector maps the crossing to $(e^\omega\cos\eta,e^\omega\sin\eta)=(1,\tau)$. In both $d\ell=b^2d\eta=b\,d\xi$ diverges each way. In the full sphere every arc has distance $|\Delta\eta|<\pi$; in the unwrapped global AdS fiber the optical map $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$ gives the same test at the center. Integrated strict speed excludes even absolutely continuous timelike shortcuts. Periodic time would not work. Absolute integral $\le2L\|Y\|_\infty$; $v_{,\eta}=-H$, $Hv\to0$ give $-2\int(v_{,\eta}+v\tan\eta)^2d\eta<0$, since a nonzero cosine cannot vanish at both short ends. This uses more than [5].

Other rays exit through the omitted equator or reach $e^\omega=\infty$ with finite $\int_1^\infty dy/y^2$ in radial variable $y=e^\omega$. Diamonds escape to the equator or to **zero** Poincaré radius. Both charts are extendible, incomplete and non-globally-hyperbolic. Full spatial compactness and the speed bound give round Cauchy slices. Conserved scaled momentum and the warp floor bound velocities on finite affine intervals; all geodesics continue. On the global wall the fiber path in parameter $\int d\ell/b^2$ solves the constant-norm linear quadric equation and lifts globally. Signed norm bounds the normal speed, giving all-geodesic completeness. The center diamond of duration four still reaches arbitrarily near $\chi=\pi/2$. Both extensions exclude proper connected same-dimensional $C^2$ extensions via a convex normal segment to a boundary point. [14] additionally gives $C^0$ inextendibility for the full round spacetime, **not** the wall. No new state or boundary conditions follow from extending the tensors.

**Half-floor.** On full round slices a line forces $L\le\pi$. With all cosmic time, $\alpha<0$, $C_\star=2\beta+4\alpha>0$ and $F\ge1/2$, any excess $C_\star X>1/2$ sustains growth in the expanding orientation by $2|\alpha|Y\ge C_\star X-1/2$, ending in Riccati blowup. Thus $C_\star\sup X\le1/2$. Bounded $v_{,\eta}$ and infinite proper time give zero endpoint values. The arcsine bound from the nearer end gives $v^2\sec^2\eta\le\sup X$, so $C_\star\Xi\le3$ for §5's angular expression. With **global residual NEC** the differentiated primitive at 527 is bounded below by $4|\alpha|Y^2$. A negative primitive would force $(Y/v^4)_{,\eta}\gtrsim v^{-6}$ near the left; integrate over $v/(2\sqrt{\sup X})$ where the warp reciprocal grows by at most half to contradict the lower bound on $Y$. Reflection excludes a positive primitive. The resulting cosine is not a strict example. The local half-floor amplitude threshold for $r>1$ is instead $\max(3,r)/(2(r-1))$ by the trace and normal-slot inequalities at 460–464; the limiting $N=\rho$ jet with $2\alpha H'''=5X/4$ is a quartic maximum, not a minimum.

**Memberwise diagnostics.** Adapted orthonormal frame, $\mathcal B=\sup\max(|\alpha R|,\max_i|\beta\lambda_i|)$ with mixed Ricci eigenvalues $\lambda_i$, and $D_j=|\beta|^{j/2}\|\partial_\xi^j Y\|_\infty/\|Y\|_\infty$, zero for identically zero input. Global norms do not divide by a local zero. Here are bounds, not sample extrema (the 667 weak and explicit rates are different).

| Family | $\inf F$ | $\sup 2\lvert\beta\rvert X$ | $\mathcal B$ | $D_1,D_2$ |
|---|---|---|---|---|
| 10–28 | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40],(3.86,4.28]$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33],(3.76,4.15]$ |
| Varying | $u(9/5+57u/4)$ | $\ge2B$ | $[3B,1.601)$ | $(2.1354745,2.1558493),(5.8698401,13546/2195)$ |
| 667 explicit ten | $>.02$, below $.037$ | $>1.14$ | $>2.08$ | $>1.31,>4.005$ |
| 667 weak ten | $(.02301265602,.04617307995)$ | $>1.12$ | $>2.065$ | $>1.29,>3.94$ |
| 667 zero segment | $>1/500$, below $.044$ | $>1.12$ | $>2.05$ | $>1.29,>3.93$ |
| 616:615 new trial | $(10^{-10},10^{-8})$ | $>1.0798$ | $>1.93$ | $>.5946,>1.8396$ |

I repeated the 420/198/258 comparisons, finite normalized floor, density and normal-eigenvalue and derivative lower tests. The three 667 Euler bounds use $2B(1000/667)^2$ at the waist. The derivative tests use $\tanh(c\xi)=.26,0$ and the central absolute norm. The 876 tests are not the bridge or sharp raw-minimum tests. $\rho/c^2\ge3(1-B)\ge1.9446$ on five recipes; no scale-independent density floor. For §6.1 the divided multiplier slack exceeds $3/2$; the infimum is approached only at the ends, $r\inf F\to.9$, and the inclusive $1/500$ cutoff is in $(455.016,455.017)$, not a no-go beyond. The central density decreases from $3/2$, a common lower bound is $46280499/32000000$, and $2\rho-3N>0$ everywhere. I recovered the two even absolute maxima at the waist, the decreasing second rate and the unique first-rate peak in $x\in(.13,.16)$. The peak's parameter derivative has the sign of §6.1's $G_d$; its derivative along the peak has denominator $-\mathcal Z_x>0$ and positive determinant numerator, giving the unique minimum near $.00191788265$. These check A03i.7–10 (review lead) and the bounds and scaled limit of A03i.11–12 (FRWRevision). Neither joint cut $(.1,.1,.01)$ or $(9/11,.1,.1)$ survives, including the mirrors. The finite strict failures persist locally by compact probes and tail decay. Not a theorem about all metrics.

**R12v12P1 · minor notation correction, 70, 597–603 versus 744–750.** $P_d$ in the new first-rate test means $B[q]_0^4$ but is reused as the model density numerator. Rename the latter, for example $P_{\rho,Q}$, in both formula and controls. The tests are not numerically interchangeable.

## 2. Physical dictionary, states and scalar contacts

With $\hbar=c_{\rm light}=1$, $G_N=\ell_P^2$, multiply physical stresses by $8\pi G_N$. Traces $-6\Box R,E_4/2$ give $\alpha\Box R-\beta E_4/2$. In $\ell_P^2/(360\pi)$ units the real scalar, Majorana, Dirac and vector entries are $(1,1),(3,11/2),(6,11),(-18,62)$ or $(12,62)$. Inverse-metric variation of the full square action gives $-H^{(1)}$ per coefficient and volume, hence $\alpha=a_q-96\pi G_N\lambda_g$. Count it once. Twelve scalars and one Maxwell yield $(-6,74)$ or $(24,74)$; $+1/(1152\pi^2)$ compensates 30 units. At $37/3$, $u=2044287/98150000$, $c\ell_P\simeq1.981419$, $a(0)/\ell_P\simeq.3432$, $R(0)\ell_P^2\simeq113.13137$. Replication reduces Planck curvature inversely with multiplicity but leaves all three normalized failures. The mirror Euler sign is unavailable to any nonempty list, irrespective of a box shift.

Fixed-trace isotropic conserved differences scale as radiation. The cylinder already has coefficient $3(\alpha+\beta)$: 6, $51/2$, 132 or 222 in these units for scalar, Majorana and the two vectors. The difference of 90 is local, not extra Casimir energy. In [19], $I_{\rm KM}=-H^{(1)}$; for the massless conformal reference choose $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$ per copy **or** leave it zero and use $\lambda_g=n_s(1+1/r)/(34560\pi^2)$. Only the former assigns the net law to the field. On the causally convex full-sphere conformal strip the frequency-one normalized constant mode adds $\cos(\eta-\eta')/(2\pi^2 a(\eta)a(\eta'))$ for one number excitation. The kinetic square with $H\phi_{\rm field}$ and curvature term in [20] contribute equally. Physical increment $1/(2\pi^2a^4)$ gives $C_r=4G_N/\pi$, hence $1440/n_s$ of $\beta$. This smooth bisolution is a difference, not a pure quasifree excitation, general lower bound on expected energy (mixtures suffice), autonomous quantization on the cut, vector or AdS state. [25] does not fix subtraction.

Strict $N>0$ allows $\partial_\xi\varphi=\sqrt N$, $V=-e(\rho-N/2)$. Conservation gives the unforced equation. Analytic odd displacement in $\sqrt z$ and even potential at finite field endpoints give $V_{,\varphi\varphi}\to-2ec^2$. Finite subtraction of radiation affects order $z^2$ only. Below $C_{r,\max}=3\inf a^4N/4$ the new residual still has this realization with a potential chosen anew. Since $\rho\ge N$ its DEC and NEC ceilings coincide. At a quadratic time zero of a loaded velocity square, all canonical velocities must vanish and their third field derivatives equal $-3H$ times acceleration. Thus the third derivative of the sum of squares equals $-9H$ times its second derivative, or the derivative ratio for $a^4N$ is $3H$. The finite-collection extension at 781 is valid; conservation alone at rest would not suffice.

I obtain the ten Table 4 floors and the absolute $10^9 c^2C_{r,\max}$ extrema brackets $(804467,804468),(2853624,2853625)$. The fractional problem mixes with $\theta B_1/B$, not $\theta$. On 760 only the decreasing waist and increasing interior minimum compete in the stated window: 8876 excludes the exterior; the divided derivative and turn tests are positive on $.10$–$.11$. My lower polynomial and upper probes bound the optimum between 8875.34147136 and 8875.34147138 ppm. Interior co-contact fails the scalar condition. At one unit the least tuned count here is 162248; the lower endpoint is obstructed, the upper allows odd velocity since the waist zero is simple in $x$. The scalar interval is $(w_-,w_+]$. Here $c\ell_P\simeq.04616$ and $R(0)\ell_P^2\simeq.04918$. On both 667 segments instead only the **lower** contact works, with zero residual capacity at either endpoint. The sign of the interior test with $-42xzq_x$ and actual degrees 99 and 98 are independently checked. A strict reconstruction's potential Hessian diverges negatively at a limiting zero even when a different smooth waist reconstruction exists there. Finite disjoint gluing of field ranges is not evidence for a preassigned matter theory.

## 3. Assignments, hull and perturbed thresholds

**Unloaded comparison (§§6.6–7).** The box response in the sum is $\Delta h_Q$, the compensation is $-\Delta h_Q$, in rate units. At ten and Maxwell $p_q=9/31$ this compensation is $59/31$ times the **original** residual box term; the full gravitational action coefficient is $-59/(172800\pi^2)$ per vector. The Hessian integrates to a boundary difference of $\dot W/a$. In $\pi c^2$ units the averages of total, field and sum are $-2m_Y,4B(p_qm_{WY}-m_{XY}),-2m_Y+4\Delta m_{WY}$. Here $m_Y,m_{XY},m_{WY}$ are $1/\pi$ times the conformal integrals of $\bar Y,\bar X\bar Y,\bar W\bar Y$. I used $h_Q=4\bar W\bar Y+2(\bar W''-\bar H\bar W')$ and $d_a=3\bar X^2+p_q(3\bar Y\bar W-6\bar H\bar W')$, primes in rate time. The cubic primitive gives $m_{XY}\ge0$ and $m_{WY}-2m_{XY}$ integrates $\bar Y^2$ strictly positively; residual positivity on an open set puts the matter zero below the field zero. I verified the 667 rational moment enclosure and obtain the two rounded sum integrals $-.00012772046,+.00012848892$; neither $G$ nor the allocated field alone switches. On the varying family I checked the integrated seven-degree inverse-cube truncation signs with $|1-q|<.07$, numerator bound 10 and error $<2.84\cdot10^{-7}$; even free shifts obey the stated negative signs under the gravity half-floor. This is not an occupation variation at fixed matter theory.

With $f_g=1-2\Delta\bar W$, integrating $\mathcal M_{kk}=f_gG_{kk}-f_g''$ at inverse weight **subtracts** the logarithmic square. The spherical index square at weight $\omega_g$ restores $2[(\sqrt{f_g\omega_g})']^2$ against the integrated Hessian. The bracket $(1-\tau_g)^2/2-\tau_g$ gives strict negativity on the short strips at slopes $[2-\sqrt3,2+\sqrt3]$ and only nonpositivity on unrestricted lines via compact ramps. Smoothness near the **closed** range controls endpoints. A pole gives $-z^{1/2-s_g}|dz|$ for exponent $s_g$, logarithmic already at $3/2$. At 667's explicit rates $f_g>.515$; the weak ray as a whole need not meet that floor. Power two requires the stipulated covariant tensor transformation as well as the affine rescaling; [2] includes an anomalous term.

**Onset tests.** In $Bc^2$ units radiation adds $(1,4/3)\delta_r J_a$ to density and sum. With $n_a=p_qh_Q-j_Q$, $j_Q=4\bar X\bar Y$,
$$
 \delta_N=\max(0,\tfrac34\sup(-n_a/J_a)),\qquad
 \delta_D=\max(\delta_N,\tfrac32\sup[(n_a-2d_a)/J_a]).
$$
These are inclusive when finite; infinite is not an allowed load. Exact outward expansion plus conservation gives WEC under NEC from the limiting density 3. If $\bar Y=y_e z+O(z^2)$ then $\bar X=1-y_e z+O(z^2)$ and $h_Q=-4y_e z+O(z^2)$. Thus the first objective is bounded above iff $(1+p_q)y_e\le0$, including cancellation; the pressure objective tends to minus infinity. The sign of $q+4q_x$ at one makes $a_q\le\beta$ necessary and sufficient on the hull, whereas §6.1 requires $a_q\ge\beta$. The net model's finite-row thresholds range from $.47201641$ to $.64159765$ rounded, not the residual ceiling. On §6.1 at $p_q=-1$ the limiting probe gives the supremum and pressure passes; at $u=37/2000$, $p_q=-1000$, $\delta_r=6000$ I verified NEC and pressure failure. No universal implication.

**R12v11E1 / A03h.25–26, A03l.41 — supported, 937–969.** Mix the five shape pairs **before** computing columns; 667 is $4:1$ of 680 and 615. The $K$-reweighted mean of $q/K$ preserves the short width, not solution inequalities. When $h_Q(0)>0$, positive averaging against a negative-box probe removes either constant coefficient separately. The necessary bounds are $\ell_Q/B\ge3[\mathbf h,\mathbf j]/(4[\mathbf h,\mathbf r])$, $\ell_Q-\ell_D\ge3[\mathbf h,\mathbf y]/(4[\mathbf h,\mathbf r])$, and unloaded $B\ge[\mathbf h,\mathbf y]/[\mathbf h,\mathbf j]$ under the respective hypotheses. I recovered all four rows at .37–.40, including sum deficit $>.06424$, field deficit $>.26921B$, field fraction $>.10546759$ and **absolute** load gap $>.02446278$ in rate units. For nonpositive waist response use zero and .01 (zero alone at equality); the .210 strengthened slack plus $.05s_x\mathbf h(0)$ passes, so certainly the .205 test does. In particular no matched repair, without assuming unloaded residual NEC. The cosine with $0<B<1$ and both thresholds zero explains why a sum deficit really matters.

**R12v11E2 / A03o.4–6 — supported separately, not imported as a witness.** Pure 615 with unloaded residual NEC alone gives $ .20137422030705832855<B_*<.20137422030705832856$. For the ratio of cleared $[\mathbf h,\mathbf y]$ to $[\mathbf h,\mathbf j]$ divided through by $xz$, I isolated the degree-97 stationary numerator at the [22 journal bracket, lines 38–54](../../logs/20270101T220003Z.md#L38-L54). For necessity I bounded the displacement of each full determinant by $10^{-44}$ times its degree times the sum of absolute coefficients, **without rounding any columns**. All denominator powers remain positive and every power except pure 615 forces a ratio above $.2014$. The positive weighting forces both contacts at equality. The divided excess is convex near the isolated double root and positive outside; $\rho-N>0$ and the scalar turn numerator with $(9-12x)q-42xzq_x$ is positive. Thus residual DEC, but no unforced canonical collection there. Strict interpolation toward the 615 right endpoint gives a varying-potential approximation. $F(1/4)<0$ excludes the optimizer and nearby profiles. Do not conflate with maximizing the ratio.

**R12v11E3 / A03o.9 (CouplingMathXI) — supported, weaker premise.** With just $F(1/4)\ge0$ added, elevate the waist-multiplier pair by $K^2q(1/4)^2$ and combine with the $0,.37$ null pair in weights 10 and 12 after normalization on pure 615. I get $.20428190466185$ floored. The new stronger bound at a different probe does not by itself prove this version.

**R12v11E4 / A03o.7–8 — supported separately.** At $.22,.34$, elevate by the fourth power of the weight sum and normalize on 616 in weights 2 and 1. I get $.20452295373552$ floored; the 11:9 trial $A=-.012166,B=.20465$ has strict margin, $F>10^{-5}$ and $L/\pi=25183671/25212928$. These earlier bounds from the lead were not checked by the v11 pair.

**R12v11E6 and E7 / A03o.10–11 — supported, 971–981.** The two cones cover the simplex by comparing the 616:615 weights to 556472:443528. The multiplier constraint is used on the 615 side and the second NEC constraint on the 616 side. My coefficient minima over 1820 and 4845 positive denominators are $.204573866726668$ and $.204573865849895$ floored. The common-ray trial $A=-.0121187395,B=.204573870$ has 10 and 11 positive leaves, depths 9 and 10, for null and multiplier slacks. The strict other controls, $L/\pi=157401811579/157582456832$ and the positive end quotient suffice for DEC, strict violation and scalar reconstruction. Continuity permits a slight decrease in $B$. $F(.229194)\simeq9.91141\cdot10^{-9}$ is a probe, not the minimum. Thus the same bracket bounds two infima; no attainment or equality inferred.

**R12v11M1 / R12v11P1 (A03k.11) — met, 642–651 and 1015–1057.** In the constrained isotropic system $N=\dot\varphi^2$ solves for $H'''$ even at the waist, coefficient $2\alpha$. The density error derivative is $-3H(N-\dot\varphi^2)$; on each outward tail the constraint solves for $\ddot H$ by $-6\alpha H$. With $g_H=(1-2B)/u$, $\delta\bar H+\delta\bar U/2$ satisfies the homogeneous quadratic with damping 3 and constant $g_H$; curvature contributes $-2$ and the scalar $-1,-2$, no radiation mode. Both ends attract on the strict finite backgrounds. Choose entries far out first, then use continuous dependence through the undivided middle; remaining conformal width per tail costs at most $2\sqrt{U_{\rm entry}}/c$. On §6.1 instead $g_H<0$ and the integrable coefficient error preserves a growing constrained direction after factoring its exponential. Neither statement is a claim about inhomogeneous or quantum perturbations.

For the fixed backgrounds $g_H>3$. Scalar eigenvectors normalized to field entry one and zero free resonant shear make $A_s,D_s$ the physical coefficients. Curvature evolution contains a curvature factor, and the slow square projects to neither scalar equation at quadratic order because the linear metric part and cubic potential jet vanish. The repeated $-2$ is semisimple. Removing nonresonant degrees two and three gives a quartic remainder and a derivative along the entry-data variation bounded by $O(e^{-4b_e s_e})$ for $3/4<b_e<1$. Inverse propagation costs at most $e^{2s_e}$, so the amplitude map is $C^1$ with identity derivative at zero. Componentwise integration then reinsertion gives uniform $O(t_e^4)$ errors. This is local freedom at **one** end, not independent two-end prescription.

With oscillation, the order-$t_e^{3/2}$ field term $-(2g_Hp_q+4)\bar Y$ changes sign against order-four radiation. Only $p_q=-2/g_H$ can work. There $n_a=2[\bar N-2(\bar X-1)\bar Y]/(1-2B)$ is positive to leading order by the nonzero slow square. Without oscillation the second and third $\bar Y$ coefficients are $-A_s^2/[2u(g_H-2)]$ and $-2A_sD_s/(ug_H)$; the box coefficients are $-4$ times the first and zero. Thus finite repair requires $p_q>-1$ or $p_q=-1$ with $A_sD_s\ge0$; the quartic remainder is then bounded in load units. At $A_sD_s<0$ maximizing the quadratic in $1/t_e$ yields $3b_s^2/(16q_s U_2^2\epsilon_q)+O(1)$ for the one-end cost, $b_s=-8A_sD_s/(ug_H)$, $q_s$ minus four times the second $\bar Y$ coefficient and $\epsilon_q=1+p_q\downarrow0$. Both tails must pass.

I reproduced the 4845 mixed pressure lists after substitution of the .95 NEC load: 4638/198/9 require one/two/three leaves at $-1$, all pass unsplit at $-2/3$. Individual background counts are printed below. For $[-1,-2/3]$ take the **perturbed** load bound at fixed background time. It stays bounded and the pressure slack tends uniformly to 6, so compact continuity and affinity suffice. For $p_q\ge-2/3$ use the strict anchor, then positive slope on compact times. On nonoscillatory ends the leading slope is $-8$ times the negative second $\bar Y$ coefficient, uniformly positive after removing $t_e^2$. With any oscillation only the bounded exceptional split remains. Below $-1$ neither onset is finite. This proves equality including simultaneous infinity, **not** generic finite repair. No weak-contact perturbation claim.

## 4. Separate journal audit: three maxima and a further physical cost

**R12v12E1–4 / A03i.15–18.** These are the lead's off-paper calculations, after A03i.13 and FRWPhysicsEleven's earlier A03i.14 scaling observation. Use $u$ for the journal's positive deformation ($A$ here is negative), $B$ for its Euler parameter and $C=c^2 C_{r,\max}$. The word “raw” presumes the rate held fixed. At fixed dimensional $\beta$ the optimizing objective for $C_{r,\max}$ is $C/B$, not $C$. At fixed dimensional $|\alpha|$ it would be $C/u$, yet another optimization.

From the signed reduction I get $Q=q^4 N/(c^2u^2z)$ by exact division, $Z=zq^8$, $C=u^2\min_x 3Q/(4Z)$. The cleared conservation polynomial vanishes identically. Define
$$
 E=qQ_u-8q_uQ,\quad K_0=z(qQ_x-8q_x Q)+qQ,\quad G_1=uE+2qQ,\quad G_2=B G_1-uB_uqQ .
$$
The respective objective derivatives along an interior minimizing branch have the signs of $E,G_1,G_2$. I verified these unique maxima; intervals are rational enclosures, not samples:

| Objective | Maximizer $u$ | Maximum |
|---|---|---|
| $C/u^2$ (A03i.13 recheck) | $(.016778858573,.016778858574)$ | $(.4924470529798,.4924470529799)$ |
| $C$ (E1) | $(.017515147715209255,.017515147715209256)$ | $(.00014523167892219,.00014523167892220)$ |
| $C/B$ (E2) | $(.017506677831699095,.017506677831699096)$ | $(.00028087036872834,.00028087036872835)$ |

For the scaled problem seven exterior fixed probes suffice as in the [12 journal](../../logs/20270102T120003Z.md). For E1–2 below .017 the bound $.49245$ and increasing $u^2,u^2/B$ give values below the trials. Above .018 the .454 probe bounds $C$ by $.000145$, and $B$ increases. Inside each restricted box the two $K_0$ faces have signs $-,+$ and $K_{0,x}>0>K_{0,u}$. For each parameter test $g$ the determinant $g_xK_{0,u}-g_uK_{0,x}>0$ implies strict **decrease** along that unique increasing minimizing branch. I checked the signs on the narrow parameter faces by adjacent rational $x$ probes, both value gaps and exterior $x$ gaps on the **maximizer enclosures**. This suffices: everywhere else the restricted minimum is already an upper bound. No global smoothness of the lower envelope was presumed.

**E3.** At $n_s=5,126,921$ the one-unit fraction lies strictly below the relative maximum, while the preceding integer fails. This count is for the specified mode and subtraction only. It neither achieves field NEC nor controls stress fluctuations.

**E4.** For $D=Q-4CZ/(3u^2)$ at contact, $D=D_x=0$, $D_{xx}>0$. Applying $2\sqrt x z\partial_x$ to the prefactored null sum gives the test $\mathcal T(D)=2xzqD_{xxx}+[3(1-2x)q-42xzq_x]D_{xx}$. I get $Z\mathcal T(Q)-Q\mathcal T(Z)>955.37,948.69,948.82$ in table order. Thus all three saturations pass residual DEC but fail the unforced canonical turn, even for a finite collection. At strictly smaller loads monotone reconstruction works, with a varying potential.

**R12v12P2 · additional finding here, outside v12 and the journal, extending the Hessian test at 836–841.** At the unique **relative** optimizer, load just one such quantum at that least integer. The metric can have small Planck curvature while the reconstructed potential is extraordinarily sharp. In rate time let $n$ be the loaded squared scalar velocity and $n_*$ the saturated one. Put $d_*=C/B$, $d_1^{\rm occ}=1440/5126921$. At the limiting contact $x$, $n-n_*=(4/3)B(d_*-d_1^{\rm occ})(ca)^{-4}$ and $n_*=n_*'=0$. Consequently $n'/n=-4\bar H$, $n''/n=n_*''/n+16\bar H^2-4\bar H'$ and the scalar equation gives
$$
 \frac{V_{,\varphi\varphi}}{c^2}=2\bar H^2-\bar H'-\frac{2xz^2(Q_{xx}Z-QZ_{xx})}{QZ}\frac{d_*}{d_*-d_1^{\rm occ}}.
$$
The last product is between 2,886,914,941 and 2,886,915,714 by separate monotonicity in the fraction and rational controls on the root box. The other terms combined have modulus below four. Thus **$V_{,\varphi\varphi}/c^2<-2.8869\cdot10^9$** at that event. With $c^2\ell_P^2\simeq.000114064$ this is about $-3.29\cdot10^5$ in inverse Planck-length squared. This is the homogeneous single-field reconstruction's local potential curvature, not the end mass, a measured particle pole or a stability theorem. It adds a reason not to infer controlled physics from the integer count. Check independently before importing.

## 5. Transverse null signs and the distinct exponential walls

**R12v11P2 / A03l.42 and R12v11E5 / A03l.43 — supported, 1349–1399.** In the flat null coordinates the scalar curvature is $-6\Omega^{-3}\Omega_{,X_bX_b}$. The Gaussian difference has zero half-integral and absolute first moment at most $(1+m_b)/(2 k_b^2(1-1/m_b))$ for positive frequency $k_b$ and width ratio $m_b>1$. Compare the **unweighted** wider exponential first. Choose width ratio then frequency to preserve the floors. Unchanged cones, bounded inverse metric and bounded covariant momentum derivative (constant signed squared speed times $\partial\log\Omega$) give global hyperbolicity, completeness and [14]. Affine rescaling by $P_b^2$ on the axis gives $R_{kk}=-2P_b''/P_b$, saturating the general weight bound. In the cosine variant the transverse projector kills the null remainder and the latter squares to zero. Hence $H^{(3)}_{kk}=-RR_{kk}/3$ and the residual contraction reduces to $2\gamma_b(1-\gamma_b)(B_b')^2/B_b$ for power $0<\gamma_b<1$. The off-axis first-order coefficient at 1408 is negative; exact axial vanishing and smooth even transverse dependence give the additional factor $1-\cos(k_bX_b)$ in the error. No NEC tube follows.

For the Gaussian, freeze $\xi_b$ where $A_b\ne0$. In the Ricci and scalar Hessian tensors, every derivative in $\zeta_b$ vanishes; inverse contractions send each $\xi_b$ to $\zeta_b$. The $X_b\zeta_b,\zeta_b\zeta_b$ slots vanish even after squaring, and $X_b X_b,\xi_b\zeta_b$ are frozen slots. The contraction on $\partial_{X_b}+\epsilon\partial_{\xi_b}+(2\epsilon)^{-1}\partial_{\zeta_b}$ therefore tends to $\Omega^2 N_b$. No assertion that freezing preserves the full geometry is required.

For the frozen warp, proper-distance derivatives, and tensor $d_0G+d_1H^{(1)}+d_3H^{(3)}$, setting the intrinsic term to zero in my slot check gives
$$
 p_b=3d_0 H_b^2+3d_3H_b^4+18d_1(2H_bH_b''+6H_b^2 H_b'-H_b'^2),\quad
 N_b=-2d_0H_b'-4d_3 H_b^2 H_b'-12d_1(H_b'''+6H_b'^2+3H_bH_b'').
$$
In particular $p_b'=-3H_b N_b$. At zero $H_b=0$, $H_b'=A_b/P_b^2$; $H_b$ on the open half-line has fixed sign $\sigma$ by the difference of Gaussian primitives. With flat limits $H_b,H_b',H_b''\to0$, NEC forces $\sigma d_1\le0$ by monotone pressure. Equality forces zero pressure identically, hence $d_0=d_3=0$ since $H_b^2$ varies. For a nonzero triple, integrating $N_b$ from a late point to infinity gives
$$
 0\le2d_0 H_b+4d_3 H_b^3/3+12d_1H_b''+36d_1H_bH_b'-36d_1\int_s^\infty (H_b')^2.
$$
The coefficient 36 comes from $6-3$ after parts. On an eventually decreasing positive $V_b=\sigma H_b$, the integral is at most $V_b(s)\sup_{[s,\infty)}|H_b'|$. Thus $V_b''\le C_b V_b$ for a positive constant and comparison at a negative interior minimum gives the exponential lower barrier, including the zero-extended collar case. The explicit Gaussian derivative has the sign opposite $H_b$ eventually and decays faster than any exponential also in proper distance since $\Omega$ is bounded above and below. Applying the contradiction to either tensor sign proves both null signs, unlike the earlier unknown entries. This is global, not a test only on the designated line.

**R12v12P3 · further analytical refinement here, not in either text.** For exclusion of faster-than-every-exponential tails one can even drop *eventual monotonicity*, retaining the fixed half-line sign, nondegenerate center, smoothness and flat limits. This is not the pointwise exponential barrier for arbitrary tails. Suppose $V_b\ge0$ decays faster than every exponential. Its bounded second derivative and the forward Taylor estimate $|V_b'(s)|\le2\sup_{v\ge s} V_b(v)/h+h\|V_b''\|_\infty/2$ show the same for $V_b'$ by choosing $h$ exponentially small for each desired rate. Hence the integrated inequality above implies
$$
 V_b''\le C_b\left(V_b+\int_s^\infty V_b'^2\right)
$$
using $\sigma d_1<0$ and bounded $H_b,H_b'$. For $\lambda>0$ let $I=\int_0^\infty e^{\lambda s}V_b$. Integration by parts gives $\int e^{\lambda s} V_b'^2\le(\|V_b''\|_\infty+\lambda\|V_b'\|_\infty) I$ since $V_b(0)=0$. Tonelli bounds the weighted integral of the tail integral by this divided by $\lambda$. Integrating the left side by parts twice now gives
$$
 \lambda^2 I-V_b'(0)\le C_b(1+\|V_b'\|_\infty+\|V_b''\|_\infty/\lambda)I .
$$
The integrals of the signed second derivative may be taken as improper integrals by those same endpoint limits. $I$ is bounded below by its positive mass on a fixed interior interval. Large $\lambda$ is impossible. The argument also covers smooth flat termination. It does not rule out an exponential tail. Independent review is required before use.

### Separate [journal end tests](../../logs/20270102T130003Z.md#where-the-gaussian-obstruction-stops), not v12

* **R12v12E5 / A03l.44.** Supported. If also $H_b''(0)=0$, integration on $[0,S]$ leaves $-36d_1\int_0^S H_b'^2$ plus endpoint terms tending to zero. Any $d_1>0$ contradicts NEC already at finite $S$ since the integral is bounded below by a positive initial contribution. The center argument excludes equality for nontrivial coefficients. Thus $d_1<0$, $\sigma=+1$, without monotone tails. No convergence assumption on that square integral is needed.
* **R12v12E6–7 / A03l.45–46.** In wall units put $r_w=\operatorname{sech}s$, $t_w=1-r_w^2$, $w=-\kappa r_w$, $H_b=w'$, coefficients $(6d_w,-1,3e_w/\kappa^2)$. Dividing by $6d_w$ gives the residual for the actual pair $(-1/d_w,e_w/(2d_w\kappa^2))$. With $H_b'=\kappa r_w(1-2t_w)$ and $H_b''=H_b(-5+6t_w)$ I obtain the journal polynomial for $N_b/(12\kappa r_w)$. At $(1,1,-12)$ it equals $r_w(1-r_w)^2[9+24r_w-6r_w^2-24r_w^3]$, bracket at least 3. A fourth-order zero forces both first and second field derivatives to vanish, hence zero potential force and unique constant continuation; impossible here. At $(6/5,6/5,-14)$ five times the polynomial exceeds $.01206$ by 16 equal rational cells. $\varphi'=\sqrt{N_b/(6d_w)}$, $V=(N_b/2-p_b)/(6d_w)$ solve the unforced equation by conservation. The end expansion in $\sqrt{r_w}$ is invertible because the null sum is $r_w$ times a positive analytic unit. This proves existence with a reconstructed potential only.
* **R12v12E8 / A03l.47.** The transverse coordinate $\int e^{-w}ds$ covers the line; the metric is globally conformal to Minkowski with a positive bounded factor and bounded inverse. Slice momenta and signed norm bound all velocities on finite affine intervals, giving full completeness. The cones give global hyperbolicity and achronality; [14] applies. For $e^{2w}\dot t=1$ and $\dot s=e^{-w}$ (affine dots) the integral is $-2\int H_b'e^{-w}ds=-2\int H_b^2e^{-w}ds<0$ with exponential convergence. The residual integral is strictly positive. [29] already predicts loss of null convergence, not this residual sign. In contrast to the curved mirror both actual coefficients are negative: $(-1,-6)$ and $(-5/6,-875/216)$. $F=1+2r_w-4r_w^3-a_*r_w^2(1-r_w^2)$ with $a_*=16,247/15$; the derivative has signs $+,-,+$ at $0,1/2,1$ and at most two positive roots. My rational brackets match the journal, minima approximately $-3.15029,-3.26191$. At the center $3|\beta|\kappa=18,175/12$ respectively in actual wall units. $\|H_b'\|_\infty=\kappa$, first-rate probe at $r_w^2=3/4$ gives $7\sqrt{3|\beta|}/8$, second at zero $5|\beta|$. Both joint tests fail. These are separate spacetimes, not Gaussian extensions or positive-coupling examples.

## 6. Global pointwise tensor ledger

Bits in order **NEC/WEC/DEC/SEC**, 0 fails somewhere, ? not established. Negative null contraction excludes the other three by continuity. $T^Q_{kk}\le G_{kk}<0$ with residual NEC compares that contraction only, not norms.

| Tensor and scope | Bits and test |
|---|---|
| Round residual, including weak 667 and both strict hull trials | 1110; $\rho\ge N$, negative tail active mass |
| Curved mirror residual | 1001; density $p$, pressures $(\rho,-p,-p)$; SEC uses $N,\rho-p$ |
| Either curved-warp total, specified model and each signed piece on the recipes | 0000 each; negative integral, residual NEC, changing box and Euler responses |
| Realized scalar | Same bits as the residual it realizes; not asserted at forbidden turns |
| Positive radiation alone; zero tensor | 1111 each |
| Closed residual through / above capacity | 1110 / 0000; exceeding capacity loses a null direction |
| Enlarged net model on fixed recipes or 667 below / from onset | 0000 / 1110; on varying family 0000 for every finite load |
| Unloaded assigned field, matched sum at every load, nonzero compensation | 0000 each on named closed families; opposite probes |
| Loaded assigned field below NEC / NEC to before DEC / from DEC | 0000 / 1100 / 1110, inclusive lower endpoints, middle empty on hull; positive vacuum tail excludes SEC |
| Arbitrary untested hull residual / at successful matched field load | ???? / 0000; unloaded hull total, field, net model and sum 0000 |
| Small strict homogeneous perturbations | Residual 1110, total, model, sum, unloaded field and nonzero compensation 0000 each. Loaded field 0000 or 1110. At successful matched field load residual 0000 |
| Comparison cosine | Total and model 1110; residual positive, zero, negative vacuum gives 1110,1111,1001 |
| Appendix B Gaussian, any nonzero constant triple | 0000 by both signs; zero 1111 |
| B cosine variant | Total, model, residual, field, sum and nonzero compensation 0000 each. The field is a nonzero second derivative, the sum is negative at the bump maximum despite its positive axial average, and the residual fails off-axis |
| Journal exponential walls | Residual 1000: $p_b(0)>N_b(0)$ makes density negative, $2p_b-N_b<0$ in the tails. Total, model and each signed piece 0000: total and box negative at zero, Euler negative just off zero |
| Independent unspecified state, omitted terms, boundary stress | ???? |

## 7. Primary evidence and public reproducibility

Numbers follow the manuscript. I opened the listed primary passages, using page images for ambiguous or scanned displays. Page numbers are PDF pages unless marked printed; digests are retrieved PDF SHA-256 prefixes. These comparisons do not establish priority.

1. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2) `1204eaeeb0` pp. 2–3 Condition 1 and following discussion: complete achronal line, **full** self-consistent stress and sub-Planck validity. These examples satisfy a chosen equation, not those physical assurances.
2. [Urban–Olum](https://arxiv.org/pdf/0910.5925v2) `4afa2aac99` pp. 3–4 (2)–(3), p. 8 (37)–(42): affine powers plus anomalous contribution; localized prescribed conformal deformation, not a constrained solution.
3. [Cesar e Silva–Shapiro](https://arxiv.org/pdf/2012.10554v2) `67b6960e8a` pp. 4,6,8–9 (6)–(8), after (14), (27),(31)–(32): scheme freedom, flat radiation-free constant-rate equation. $M_P^2=1/G_N$, $\beta=-16\pi G_N b_{\rm CS}$, $\alpha=8\pi G_N c_{\rm CS}$ reproduce $g_H$.
4. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1) `ecd5ce6c5f` pp. 9,14–15 (2.13a,b),(4.1)–(4.3): same first, opposite third tensor, vector +12, radiation separate. Their plus third term means positive $\beta$ here.
5. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2) `1369f32df1` pp. 4,6 (2.6), Theorem 3(b),(4.2): all-time positive $C^2$ scale, bounded scalar invariants and both finite integrals. Positive closed term; convergence and the difference formula alone do not give the sign.
6. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2) `d9cfe15edc` p. 2 (2)–(4) and following: normal sign, spatial curvature and potential all reverse. Not a rule for the anomaly coefficients.
7. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3) `6cc805557b` pp. 5,8–11 (2.2),(3.1)–(3.9), §3.1 n.6: trace-free normal pressure proportional to inverse fourth power, horizon argument excluding AdS slices, Majorana convention and vector −18. Neither exponential wall has a warp zero either.
8. [Barceló–Visser](https://arxiv.org/pdf/gr-qc/0003025v2) `6cbfa4dff8` pp. 5–6 (2.8)–(2.11): integration by parts with boundary and internal-pole issues, different nonminimal field.
9. [Nakayama](https://arxiv.org/pdf/1211.4628v1) `bee6789aae` pp. 2–5 (2),(6)–(7),(13),(16)–(18): flat slices, reversed mixed slot difference matches the fourth-derivative response, later box removal. No inference of published error or direct curved-wall equivalence.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2) `64096ee0c2` pp. 7,13,15–17 (2),(16),(18),(23)–(27), n.6: Karch–Randall width plus $\pi$ versus doubled width with stated reflection, exterior and junction, no finite square term.
11. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4) `7260b86c38` pp. 7–8,11 (2.3)–(2.9),(2.15)–(2.16) and following,(2.27)–(2.28): Dirac counts, two prescriptions, vacuum integration constant half their counterterm parameter and closed cosh.
12. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1) `ccde53248f` pp. 7,13–16 (2.3)–(2.4),(3.5)–(3.14): closed reference includes Casimir radiation. Deriving (3.8) by differentiation divides by expansion; the (3.12) expansion retains minus rather than the printed plus in (3.14). No journal-edition inference.
13. [Santos et al.](https://arxiv.org/pdf/0807.2443v2) `55976ff2cc` pp. 2–3 (1)–(7): metric Jordan equation gives the null form at $\beta=0$ on inserting our Lagrangian in our conventions; (7) has opposite scalar sign, (3)–(6) add focusing inequalities.
14. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353) `069c6f4bcb` p. 1 Theorem 1: time-oriented at least $C^2$, globally hyperbolic and timelike complete gives $C^0$ inextendible. The curved AdS wall lacks the causal premise.
15. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) `5618b4f41f` printed p. 3730 §§V–VI: Taylor selection and genuinely small perturbations distinguished from quantum origin.
16. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) `61b0ad0516` printed pp. 3314–15 (26)–(29), §V: flat vacuum first-order constraint removes additional terms from quadratic energy. Nonzero cosmological constant explicitly distinguished.
17. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) `c57d14a515` printed pp. 1954–55 (3)–(10), 1957–58 (30)–(39): only the Friedmann brackets yield $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$. Particle-free shifted cosmological constant branch and unreduced cosh not this reconstruction.
18. [Starobinskiĭ 1981](http://jetpletters.ru/ps/1520/article_23236.pdf) `6e45a56890` printed pp. 438–39 (1)–(4): $+---$, photon 62 and −18, nonlocal polarization in perturbations. Not the 1980 original.
19. [Kontou–Meda](https://arxiv.org/pdf/2612.37425v1) `9171a6f751` pp. 13,15–16,18–19,21–22 (59)–(63),(67),(69a),(79),(88)–(90), Prop. 3.1 (92)–(96),(111)–(114),(119)–(121): closed $C^4$ FLRW, sufficiently regular homogeneous isotropic massless conformal state, same third tensor, opposite first, stated reference. No independent vector comparison here.
20. [Sanders](https://arxiv.org/pdf/2007.14311v2) `2480881aed` pp. 2,5–6 (6),(21)–(24), Theorem 3.1 (32)–(33): improved stress, symmetric two-points on static cylinder with $m^2+\xi_{\rm conf}R>0$, equal to one here.
21. [Fewster–Kontou](https://eprints.whiterose.ac.uk/id/eprint/155342/8/Fewster_2020_Class._Quantum_Grav._37_065010.pdf) `b70b72d65a` PDF pp. 11–12 (22)–(25): initial submanifold shape term, opposite screen kinetic sign. Both endpoints fixed here.
22. [Ling–Ohanyan–Woolgar](https://arxiv.org/pdf/2510.26675v1) `5f11c5c330` pp. 2,9 (1.1), Theorem 3.1(i): global weighted NEC and ordinary null completeness for positive finite excess. Excess one and weight $-\log f$ work at coincident multipliers.
23. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2) `9ef709aeb7` pp. 4,20 Theorem 1.6(i), discussion and proof: conformal completeness step takes weighted completeness despite the printed finite-excess clause. No use on incomplete charts.
24. [van Holten](https://arxiv.org/pdf/1301.1174v2) `a18a101190` pp. 19–20 (113)–(116): signed square-root coordinate near scalar turns, not automatic compatibility for a prescribed null sum.
25. [Pinamonti](https://arxiv.org/pdf/0806.0803v2) `58d76eedcc` pp. 6–8 Lemmas 2.1–2.4: conformal embedding, field, causal propagator and microlocal condition on the image, not stress normalization.
26. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) `2d27ae1a62` printed p. 2695 lower item: beginning-time lower limit in (3.3), two finiteness assertions withdrawn. No translation of the corrected ratio without the original conventions.
27. [Koksma–Prokopec](https://arxiv.org/pdf/0803.4000v2) `e4adbc5719` pp. 3,6,13–14 (2),(24)–(26),(54)–(57): $\beta=-16\pi G_N b'$, $\alpha=8\pi G_N(b''-2b'/3)$; radicand divided by $c^2$ equals $9/4-g_H$. Extra root (56a) barotropic.
28. [Cesar e Silva–Bertini–Shapiro](https://arxiv.org/pdf/2608.09720v1) `b14b3a010f` pp. 9–12 (31)–(37), §4.2.1: auxiliary data, even case and numerical bounce, not the present constrained asymptotics.
29. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1) `f8f279b9fe` pp. 5,8 (3.1),(4.2), Theorem 1: original affine tangent for reciprocal factor formula, additional $P_b^{-4}$ in our contraction. Bounded nonconstant conformal change of complete zero-null-curvature Minkowski space violates null convergence, not necessarily residual NEC.
30. [Koksma](https://arxiv.org/pdf/0911.2997v1) `61a56d923b` pp. 2–3,5–6 (3),(7)–(9),(19)–(21), Fig. 2: flat constant equation of state; underdamping and complex modes precede this work. Use the discriminant, not a universal stable-implies-oscillatory claim.

The off-shell static unit cylinder gives $-18,-6,3$ for the time entries of the three printed tensors in [17]; the second coefficient after division by three is $-2\beta_S$ rather than $-6\beta_S$ in (9). One Ricci-Riemann contraction as printed in [12,17] leaves an extra Ricci square in the trace. A static unit scale with $\Lambda=3$ meets the leading constraint and its differentiated versions but misses the spatial equation by $2g_{ij}$. The mixed lapse term in [17] (39) has power $-3$. I decline an off-shell action, clock or conserved tensor identification.

**Unchecked originals.** PDF requests for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) and [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339) returned 401; [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) returned HTML, not the needed equations. No abstract substitutes.

### Public archive and chronology

I fetched 7, 7 and 34 inputs from the [immutable archive](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs), including 27 split modules. All 48 byte hashes match both checksum lists and receipt maps. I also read only the named project/root statuses: locks intact, all six recorded comparisons accepted at exit zero with matching statement and solution hashes. SHA-256 values in each block are for Challenge, Main and receipt, respectively.

* anec-effective-coupling-wide · 120 / 121 · [Challenge.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/Challenge.lean) · [src/Main.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/src/Main.lean) · [comparator.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/comparator.json) · [lake-manifest.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/lake-manifest.json) · [lean-toolchain](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/lean-toolchain) · [lakefile.toml](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/lakefile.toml) · [SHA256SUMS](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/SHA256SUMS) · [receipts.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/receipts.json)
  ```text
  27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b
  8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b
  0d4e740ee2e9a89547647a5407318d85dd2b21c2335d0b932059b3b54b4660ab
  ```
* anec-effective-coupling-static-wide · 123 / 128 · [Challenge.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/Challenge.lean) · [src/Main.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/src/Main.lean) · [comparator.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/comparator.json) · [lake-manifest.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/lake-manifest.json) · [lean-toolchain](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/lean-toolchain) · [lakefile.toml](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/lakefile.toml) · [SHA256SUMS](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/SHA256SUMS) · [receipts.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/receipts.json)
  ```text
  94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71
  b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816
  5a658f44cf10c199efa8730380a3830780f986e51f60facee5693b9ad3b593e0
  ```
* anec-effective-coupling-wide2 · 155 / 161 · [Challenge.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/Challenge.lean) · [src/Main.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Main.lean) · [comparator.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/comparator.json) · [lake-manifest.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/lake-manifest.json) · [lean-toolchain](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/lean-toolchain) · [lakefile.toml](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/lakefile.toml) · [SHA256SUMS](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/SHA256SUMS) · [receipts.json](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/receipts.json)
  ```text
  0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11
  4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86
  f30924c65517d99ba4c7b3c56c87f0756a620ec6947518f84027b235cc0b38c5
  ```

Each config compares Challenge against Main on one `MasterConjecture.effective_coupling_` theorem with respective suffix `wide`, `static_wide`, `wide2`; nanoda enabled and `Classical.choice`, `Quot.sound`, `propext` permitted. Plain reports nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. All use `leanprover/lean4:v4.35.0`. Common resolved pins:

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

Lake's requested Mathlib commit, resolved revision and export HEAD agree; `inputRev` is the tag `v4.35.0` instead. The ledger for 177 explicitly records a manifest warning. Do not infer an authenticated solve-time lock or an independent replay.

Challenge 19–64 implements (1); 103–134 and 187–191 impose all-real affine motion, nonvanishing null velocity, absolutely continuous timelike competitors and integrability of the **total**. Lines 158–182 and 199–237 impose smooth Lorentz charts, negative inverse time slot, all components, one conformal map and two conserved tensors with residual causal WEC or null NEC. At 245–262 the rank-one formula, not the multiplicity gloss, controls. These definition blocks occur in the respective Main or [W2Base1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base1.lean). The frozen `sorry` is a specification. Challenge/Main theorem lines 274/8612 gives W with both multipliers, W with net multiplier, N with net multiplier negations for 10–28; static 273/8636 the two N negations with reversed signs; bridge 274/573 both lists for 7–10. I compared the charts and distinguished curves at Main 4475/5647, static 3066/3882 and [W2Base3](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base3.lean) 291/1463. No numerical floor, DEC, wall WEC failure, extension, stability, assignment or scalar claim follows just from those conclusions.

**UTC, December 2026:** 11th closed lock 23:51:59, proved 150 23:58:02, static lock 23:59; 12th closed plain 00:02:25, bridge lock 00:06:20, closed paranoid 00:13:21, failed static 152 00:22:26, proved 153 00:26:35, static finishes 00:30:07 and 01:21:43, failed bridge 177 04:00:48, bridge finishes 07:11:09 and 09:29:39. The first two ledger bodies hash to Main. The bridge ledger body has 8122 lines, digest `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`, not the accepted split Main. Its empty axiom list is **not** a successful declaration audit. The [backfill](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-effective-coupling-wide2/receipts.json) `44f37203e593` contains only 155; [next record](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/proofs/anec-effective-coupling-wide2/receipts.json) `f30924c65517` has 155/161 and the same 34 inputs. Retrospective publication does not reconstruct development order.

**[Public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/positive-coupling.md), raw bytes independently fetched, oldest first:**

[09bb91e90](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/positive-coupling.md) `385fd92010dd` → [fdf8f3232](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/positive-coupling.md) `1a361122c5e2` → [1e9312c8a](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research/papers/positive-coupling.md) `b53ff7464368` → [adfb82e9f](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/adfb82e9ff147cb6365313f6ecfcebd077317653/research/papers/positive-coupling.md) `5cce6e00df28` → [eab1c1404](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/eab1c1404f9e5146096d15b2dff5a7a9889064b9/research/papers/positive-coupling.md) `98cf6154de67` → [47f542b59](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/47f542b5936472302697d843e210745c5939722a/research/papers/positive-coupling.md) `61da4ee8d961` → [9865df7e8](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/9865df7e8861ef06a5f0b32b9e6d41a6251be8c8/research/papers/positive-coupling.md) `be56af70e385` → [44bd26099](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/44bd26099894b88a2b0318a426ccbf10363cf4ce/research/papers/positive-coupling.md) `8434816b555f` → [782528a42](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/782528a42855c2e7e72e91f0e4a707d64f8c51e2/research/papers/positive-coupling.md) `171bab2beec6` → [f6debd56f](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/f6debd56fc4667d680a0d9dd74a1f84bb477129e/research/papers/positive-coupling.md) `6d34ca2d004e`.

The first `8d116a90` is internally reported only; the proof backfill and pinned archive themselves contain `385fd920` and `1a361122`. No public v12 identity inferred. I checked the linked synthesis [v8 §4.3](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md) `dc0da7d800c5`; [v9 1036–47](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/195652f24136149165b9e400955b2a03a3108381/research/papers/frw-anec-classification.md) `68c3dd8a1174`; [v10 1080–97](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/70530f5f034e10a4570a34b3ba37b8c0a50705e2/research/papers/frw-anec-classification.md) `a7f81d166be3`: use the positive-$C_\star$ half-floor only, then the unloaded hull, then the .01/.40 separate-load comparison. Reverse references concern coupling v8. The synthesis trial field load is not this paper's net-model onset. Keep one classification and this technical companion for rational witnesses, contacts, allocations and dynamics. No propulsion or independent pipeline implication.

## 8. Historical requests, including minor ones, and holds

I treat earlier “closed” labels and search output as claims, not as checks. Review sections below indicate my actual decisions. Earlier numerical grids are neither global controls nor sharp endpoints.

| Requests (punctuation variants grouped) | Disposition on these bytes |
|---|---|
| R1, R12e/.1/.2, S10.4, S12b | **Partial**. Public source, solutions, pins and accepted receipts checked (§7). Signed warped reduction independently reproducible below, including frozen slots. General conformal and optical steps checked analytically, not by an independently published end-to-end coordinate CAS. No clean replay, historical remote failures/worker logs or solve-time build provenance authenticated. Internal-only development claims remain non-replayable. |
| R2, R12a, S03c/.4, S10b/.6, R12-C7.4/C9.2 | Met as a trace dictionary plus scales, not a field-theory endorsement (§§1–2). Majorana vs Dirac, inverse-metric sign, vector ambiguity and finite shift explicitly matter. |
| S03a/.1, b/.3, e/.7, e.1, v8E1 | Finite floors and DEC supported (§1 and appendix), including raw three-row margins and separate normalized bounds. Search description at 252 and 388 is not an executable provenance trail; seed selection and rounded historical continuation **held** as reproducibility claims. |
| R3 analogue, S03.2, S10.1, R12-C7.3/P8.3, v7E1, v8M2 | Simultaneous cuts fail (§1); derivative extrema in §6.1 are actual peak tests, not an interchange of maxima. No universal small-curvature conclusion. |
| R4/R6 analogues, R12b/.1, R12d, S03d/.5, A03v5-C3 | Domain distinction and appendix placement met (§1); [6,7,9,10] address the optional holographic comparison. Width is not a boundary condition. |
| R12c, R12-M1/.1, A03-M1, S03.6, v7M3/E5 | Rank, regularity, product rule and endpoint distinction supported (§1). No differentiated rank-one factor needed. |
| R5, S01d analogue, R12-P1, A03-P1, v6P3, v7E7 | Met with a residual and a conditional canonical realization, not by relabeling $G-T^Q$ (§§2,6). |
| R12-P2, A03-P2, P8.2, C9.3, v6P2/P4, v7P2, S11b.4 | [4,11,19,20,25] support the restricted scalar reference route and differences (§2). **Hold** actual renormalization, state extension and vector/mirror claims beyond it. |
| R12-C7.1–2/P8.1, v7M2/E2/E4, v8M3, v9M2/P2/E3/E4, C9.1 | Relative vs absolute capacities, open/closed endpoint reversal, pressure and asymptotics supported (§§2–4); no automatic scalar at co-contact. |
| v6P1, v7P1, v8P2/E5, v9M3/P3/E1–2 | Weighted sign and pole range, axial vs global tensor distinctions supported (§§3,5). In particular a Gaussian is no global NEC example. |
| v6E1, v7M1/E3/E6, v8M4/P3–4/E2–4, v9M1 | 667 and 680 rates, stationary tests, compensations and minima supported. See fixed comparisons below. No optimization over arbitrary metrics. |
| v10M1/P2/E7 | Same-point subtraction, cosine exception, two separate trial constants and determinant **orientation** supported (§3). Older .01/.40 bounds superseded here by stronger estimates; I do not certify every decimal in obsolete probe lists. |
| v10E1–3 | Pressure list counts and three pure winners supported. In order $9/31,-6/31,-1$ the sole winning shape is 615, 821, 821 respectively; the last test uses the divided end. Mixture coefficients outside the winner are strictly positive. |
| v10P1/E4–6, v9P1, v8P1 | Constrained tails, one-end blowup, list exception and neighborhood scopes supported (§3 and below), conditioned on the explicit M1 normalization now given. |
| R7, R9, S10a/.2, c/.3/.10, A03v5-C1, R12-P6.2/P8.4, v8M1 | Classification plus technical companion justified, no separate numerical discovery paper or travel inference (§7). Reverse pin remains historical. |
| v10M2/P3, S10d/.7, e/.8, A03v5-C4, R12-P6.3 | Abstract, numerical scope, trial-load distinction, wall/flat coordinates and numbering addressed. **Partial** key: fix R12v12P1. |
| S11a/.1, S10.9, v7P3, v8P4 | Comparisons scoped to actual texts (§7); **hold** missing originals, priority and broad historical claims. |
| S11b/.1/.2/.2a–b, A03v5-C2, R12-P6.1; .2c–f/.3 | Friedmann and perturbative comparison supported; do **not** promote to an off-shell equivalence (§7). |
| S12a, S10.5; S12c, R8 | This is an independent agent calculation on the stated bytes. The separate correctness review must be matched to the same digest. No inference from its existence or from any earlier pair. Human gate **open**. |

**Additional old calculations.** The exact controls below include the two-point varying probes at $0,.6$: clearing and dividing the common deformation gives lower constants 2.1433460348 and 4.2870891628 in their respective normalizations. The limiting scaled capacity lies in $(.164904282,.164904283)$, not the finite-parameter optimum. The multiplier-slope product fails already at $.3$ on the finite rows and the varying family. I repeated the fixed inverse-cube series test with 128 terms, arcsine moments $\binom{2i}i4^{-i}$ and a geometric bound on the absolute tail. It gives the displayed half-floor ordering on all six shapes: all field thresholds above the permitted interval, only 615's matter threshold above. This last statement on 667 refers to the explicit segment. At $u_{\rm hi}$ the gravity floor is only about $.51132$. The weak net floor near $.04617308$ does not contradict a smaller floor on the strict example.

At the 760/821 common gravity-half-floor test the least Euler weight $259/2$ uses two vectors and one Majorana. For the different perturbed-tail resonance, $p_q=-2/g_H$ on 667 at ten gives $u=A_{\rm list}/(2E_{\rm list}+20A_{\rm list})$. The smallest weight 89 gives $9/358$; fewest species, six, gives $2/79$. At most six species with positive box entry and near this resonance can contain only one vector (two already cost 36 box units; without one the ratio is too high), hence the finite enumeration is sufficient. At equal Euler weight, replacement costs 80 in the all-scalar case or at least 55 by using five Diracs and seven scalars; further replacements cost at least another 50. Thus the distinct first counts for all-scalar / mixed replacements and the first unrestricted nontrivial Euler weight on 680 are 245 / 169 and 249; on 667 with rate freedom 631 / 434 and 683. These are comparisons of assignments and actions, **not** changes of state at fixed coefficients.

**Final disposition.** R12v11M1, R12v11P1–2 and the in-paper parts of R12v11E1–7 survive the stated checks. E2–4 and the January 2 13:00 additions are separately labeled; no silent import. R12v12P1 is a requested notation repair. P2 and P3 are my additional analytical findings and should be reviewed separately. I have not revalidated every printed floating estimate, every subdivision count in earlier reports, hidden search choices, priority or an external comparator replay. Before submission require a **human QFT-on-curved-spacetime specialist**, in particular on local covariance, the trace-to-state match, cylinder subtraction, allocation of the finite action, boundary choices, perturbative selection, stress fluctuations and independent reproduction. Nothing here establishes a controlled counterexample to self-consistent physical achronal ANEC.

## Appendix · Independent runnable calculation

Standard library only, Python 3.12, isolated process via eval. Actual command: `python3 -I -B -` with the entire next block on stdin, assertions enabled. No project input, solver or historical script. The inputs are the rational profiles, interval endpoints, probes and thresholds under test, not precomputed tensors or coefficient lists. The slots are derived in §1. Use $cb=K/(q\sqrt z)$ and $\partial_{c\xi}=2\sqrt x z\partial_x$ on the positive half. The script reuses local letters: `T` is $K^2q^2$, `X,Y,W` there are numerators over `T`; quadratic responses use `T**2`. Pairs of nonnegative powers occupy consecutive radix-128 places; five shape weights use radix 32 above them. Degrees before spatial projection are below 128, weight powers at most 16. Longer univariate moment expansions use the raw integer key with no multivariate decoding. A positive control test is the coefficient sign of $(1+t)^d P((l+rt)/(1+t))$ up to positive scaling. The pressure convolution uses balanced $2^{640}$ digits after bounding every unreduced sum below half the radix. Integer minima printed for the four probe rows are floors after multiplication by $10^{12}$, dual by $10^{14}$ and split by $10^{15}$. Floating diagnostics are rounded illustrations only. This is not a Lean proof or a full CAS curvature package.

```python
from fractions import Fraction as F
from collections import defaultdict
from math import comb, gcd, lcm, pi, sqrt
from functools import lru_cache
class P:
 def __init__(s,d,m=1):
  g=gcd(m,*d.values());s.d={k:v//g for k,v in d.items() if v};s.m=m//g
 def __add__(s,o):
  o=poly(o);a=s.m;b=o.m;g=gcd(a,b);d=defaultdict(int,((k,v*(b//g))for k,v in s.d.items()))
  for k,v in o.d.items():d[k]+=v*(a//g)
  return P(d,a*(b//g))
 __radd__=__add__
 def __neg__(s):return s*(-1)
 def __sub__(s,o):return s+(-o)
 def __rsub__(s,o):return o+(-s)
 def __mul__(s,o):
  o=poly(o);d=defaultdict(int)
  for k,v in s.d.items():
   for j,w in o.d.items():d[k+j]+=v*w
  return P(d,s.m*o.m)
 __rmul__=__mul__
 def __pow__(s,n):
  if n==0:return poly(1)
  if n==1:return s
  t=s**(n//2);return t*t if n%2==0 else s*t*t
 def D(s,a=1):return P({k-a:v*(k//a%128) for k,v in s.d.items() if k//a%128},s.m)
 def strip(s,a=1):
  assert all(k//a%128 for k in s.d);return P({k-a:v for k,v in s.d.items()},s.m)
 def unz(s):
  d=defaultdict(int)
  for k in sorted(s.d):
   for j in range(k%128,128):d[k-k%128+j]+=s.d[k]
  assert all(not v for k,v in d.items() if k%128==127);return P(d,s.m)
 def at(s,r,a=1):
  r=F(r);d=defaultdict(int);n=max((k//a%128 for k in s.d),default=0)
  for k,v in s.d.items():
   i=k//a%128;d[k-a*i]+=v*r.numerator**i*r.denominator**(n-i)
  return P(d,s.m*r.denominator**n)
 def val(s,t=0):return F(s.at(t).d.get(0,0),s.at(t).m)
def poly(t):return t if isinstance(t,P) else P({0:t.numerator},t.denominator)
x=P({1:1});u=P({128:1});z=1-x;U=128
@lru_cache(None)
def mat(n,l,r):
 l,r=F(l),F(r);d=lcm(l.denominator,r.denominator);a=int(l*d);b=int(r*d)
 # columns are (a+bv)^j [d(1+v)]^(n-j), generated by exact linear division
 w=[comb(n,i)*d**n for i in range(n+1)];rows=[w]
 for j in range(n):
  t=[0];v=[0]*(n+1)
  for i in range(n):t.append(w[i]//d-t[-1]);v[i]+=a*t[-1];v[i+1]+=b*t[-1]
  rows.append(v);w=v
 return list(zip(*rows))
def lift(f,a,l,r):
 if l==r:return f.at(l,a)
 n=max((k//a%128 for k in f.d),default=0);M=mat(n,l,r);d={}
 for k in set(k-a*(k//a%128)for k in f.d):
  v=[f.d.get(k+a*j,0)for j in range(n+1)]
  for i,row in enumerate(M):d[k+a*i]=sum(t*s for t,s in zip(row,v))
 return P(d)
full=(0,F(37,2000))
def pos(f,I=(0,0),J=(0,1),weak=False):
 g=lift(lift(f,U,*I),1,*J);assert min(g.d.values(),default=0)>=0
 if not weak:assert len(g.d)==(1+max(k%128 for k in g.d))*(1+max(k//128 for k in g.d)) and 0 in g.d and f.at(I[1],128).at(J[1]).d
# check strictness at all four corners too (dictionary drops terminal zeros)
def ck(f,I=full,J=(0,1),cells=1):
 a,b=map(F,J)
 for j in range(cells):
  l=a+(b-a)*j/cells;r=a+(b-a)*(j+1)/cells;pos(f,I,(l,r))
  for s in set(I):assert min(f.at(s,U).val(l),f.at(s,U).val(r))>0
# independent mixed-slot reduction: e=-1 closed, +1 plane or wall
# ordered normal, fiber; mixed entries of Ricci and Hessian of its trace
H,J1,J2,J3,D0=[P({16384*32**i:1}) for i in range(5)]
for e in [-1,1]:
 X=H**2+D0;Y=J1-D0;W=2*X+Y;W1=J2+4*H*J1-2*H*D0;W2=J3+4*J1**2+4*H*J2+4*H**2*D0-2*J1*D0
 Rn=-3*e*(X+Y);Rt=Rn+2*e*Y;R=Rn+3*Rt;Rn2=Rn**2+3*Rt**2
 Z1=-6*W2;Z2=-6*H*W1
 def slots(r,t):return (r-R*F(1,2),2*t-2*(Z1+3*Z2)+R**2*F(1,2)-2*R*r,r*r-F(2,3)*R*r-Rn2*F(1,2)+R**2*F(1,4))
 n=slots(Rn,Z1);v=slots(Rt,Z2)
 for a,b,c,d in zip(n,v,(3*X,36*H*W1-18*Y*W,3*X**2),(-2*Y,-12*(2*Y*W+W2-H*W1),-4*X*Y)):
  assert not (a-c*(e if a is n[0] else 1)).d and not (a-b-d*(e if a is n[0] else 1)).d
print('signed slots OK')
def warp(q,K=1):
 a=q-2*z*q.D();T=K**2*q**2;X=x*(K*a)**2+z*q**4;Y=z*(K**2*(q*a+2*x*(a.D()*q-a*q.D()))-q**4);W=2*X+Y
 def L(t,n):return q*t.D()-n*q.D()*t
 def D2(t):
  m=L(t,2);return 2*z*((1-3*x)*q*m+2*x*z*L(m,3))
 h=4*Y*W+2*K**2*(D2(W)-2*x*z*a*L(W,2));db=3*Y*W-12*x*z*K**2*a*L(W,2)
 return a,T,X,Y,W,h,db,4*X*Y,z**2*q**8,L(Y,2),D2(Y)
q=1+u*P(dict(enumerate([-7400,16180,-2174,-1880,389])),2000)+u**2*P(dict(enumerate([-415,668,5020,-2246,-4027])),100)
b=(1+F(11,5)*u-F(57,4)*u**2)*F(1,2)
a,T,X,Y,W,h,db,j,rad,v,Z2=warp(q)
N=-2*Y*T+b*j-u*h;rho=3*X*T-3*b*X**2-u*db
assert not (2*z*(q*rho.D()-4*q.D()*rho)+3*a*N).d
Q=N.strip(U).strip(U).unz();Z=rad.unz()
for g in (q,a,rho-N,2*rho-3*N,(4*q.D(U)*rho-q*rho.D(U)).at(0), (T+2*u*W-2*b*X-(1+4*u-2*b)*T).strip(U).unz()-F(3,2)):ck(g)
ck(Q,cells=16)
for w in (3*b*(X+Y),b*(3*X+Y),6*u*W):
 for s in (-1,1):ck(F('1.601')*T+s*w,cells=16)
print('varying density, floor, amplitude OK')
y=Y.strip(U);v=v.strip(U);z2=Z2.strip(U);m=y.at(0);w=z2.at(0);q0=q.at(0)
for g in (-m*T+y*q0**2,-m*T-y*q0**2,w*T**2-z2*q0**4,w*T**2+z2*q0**4):ck(g.strip() if not g.at(0).d else g)
A=b*w;D=-m*q0**2;ck(A*D.D(U)-D*A.D(U));print('D2 endpoints',*[float(A.at(t,U).val()/D.at(t,U).val())for t in full])
M=m*m;P0=b*q0**4;B1=4*x*z**2*v*v*P0;C1=q**6*M
G=(P0.D(U)*M-P0*M.D(U))*v*q+2*P0*M*(q*v.D(U)-3*v*q.D(U))
for g,l,r in [(z2,0,13),(-z2,16,40),(-z2.D(),13,16),(v,13,16),(4*C1-B1,40,100),(B1-4*C1,14,14),(G.D()*z2.D(U)-G.D(U)*z2.D(),13,16)]:ck(g,J=(F(l,100),F(r,100)))
for lo,hi,i,j0,c in [(0,0,13462752395,13462752396,21358119),(19178826,19178827,13657569871,13657569885,21354745),(185000000,185000000,15136032627,15136032628,21558492)]:
 I=(F(lo,10**10),F(hi,10**10));J=(F(i,10**11),F(j0,10**11));ck(z2,I,J[:1]*2);ck(-z2,I,J[1:]*2);ck(B1-F(c,10**7)**2*C1,I,J);ck(F(c+1,10**7)**2*C1-B1,I,J)
 if lo!=hi:
  for t,k,s in zip(I,(13657569874,13657569884),(-1,1)):
   l=F(k,10**11);r=F(k+1,10**11);ck(s*G,(t,t),(l,r));ck(z2,(t,t),(l,l));ck(-z2,(t,t),(r,r))
print('D1 stationary tests and extrema boxes OK')
def turn(f):return 2*x*z*q*f.D().D().D()+(3*(1-2*x)*q-42*x*z*q.D())*f.D().D()
turngap=Z*turn(Q)-Q*turn(Z)
K0=z*(q*Q.D()-8*Q*q.D())+Q*q;E=q*Q.D(U)-8*Q*q.D(U)
G1=u*E+2*q*Q;G2=b*G1-u*b.D(U)*q*Q
for i,(l,r,t) in enumerate(zip((0,50,88,130,155,160,170),(50,88,130,155,160,165,185),(150,173,370,410,427,433,440))):
 ck(4*F('.492447')*Z-3*Q,(F(l,10000),F(r,10000)),(F(t,1000),)*2)
ck(4*F('.000145')*Z-3*u*u*Q,(F('.018'),full[1]),(F('.454'),)*2)
for index,(g,gap,il,ir,jl,jr,ul,ud,xl,xr,xd,trial,den,bound) in enumerate([
 (E,F('.49245'),165,170,430,444,16778858573,12,4375623047402,4375623047514,13,4924470529798,13,'955.37'),
 (G1,F('.475'),170,180,438,454,17515147715209255,18,445823574654714741514,445823574654714752715,21,14523167892219,17,'948.69'),
 (G2,F('.475'),170,180,438,454,17506677831699095,18,445728699285065015964,445728699285065027166,21,28087036872834,17,'948.82')]):
 I=(F(il,10000),F(ir,10000));J=(F(jl,1000),F(jr,1000))
 ck(-K0,I,(J[0],)*2);ck(K0,I,(J[1],)*2)
 for f in [K0.D(),-K0.D(U),g.D()*K0.D(U)-g.D(U)*K0.D()]:ck(f,I,J)
 R=(F(ul,10**ud),F(ul+1,10**ud));S=(F(xl,10**xd),F(xr+1,10**xd));t=F(trial,10**den);t1=F(trial+1,10**den)
 for l,n,s in zip(R,(xl,xr),(1,-1)):
  a0=F(n,10**xd);a1=F(n+1,10**xd);ck(-K0,(l,l),(a0,a0));ck(K0,(l,l),(a1,a1));ck(s*g,(l,l),(a0,a1))
 top=3*Q*(u*u if index else 1);bot=4*Z*(b if index==2 else 1)
 ck(top-t*bot,R,S);ck(t1*bot-top,R,S);ck(turngap-F(bound),R,S)
 ck(gap*bot-top,R,S) if not index else ck(gap*R[0]**2-t1*(b if index==2 else poly(1)),R,S)
 for seg in ((0,J[0]),(J[1],1)):ck(3*Q-4*gap*Z,R,seg,12)
 print('radiation and turn',index,t,t1)
quantum=F(1440,5126921);assert quantum<t<t1<F(1440,5126920)
# n_*''/(2 n) at the limiting minimizer = [2xz^2 (Qxx Z-Q Zxx)/(Q Z)] * t_actual/(t_actual-quantum)
M0=2*x*z*z*(Q.D().D()*Z-Q*Z.D().D());M1=Q*Z
for e0 in (t,t1):
 l0=int(M0.at(R[0],U).val(S[0])*e0/(M1.at(R[0],U).val(S[0])*(e0-quantum)))
 ck(e0*M0-l0*(e0-quantum)*M1,R,S);ck((l0+1)*(e0-quantum)*M1-e0*M0,R,S);print('loading Hessian term floor',l0)
base=2*x*a*a-Y-z*q**4;ck(4*T-base,R,S);ck(base+4*T,R,S)
print('Planck conversion c^2',float(b.at(R[0],U).val()*360*pi/5126921))
# end examples: x is now sech(s)
for k,d,e in [(F(1),F(1),-12),(F(6,5),F(6,5),-14)]:
 t0=1-x*x;B=F(e,2*d*k*k);Hsq=(k*x)**2*t0;Hp=k*x*(1-2*t0);Hw=k*x*(-5+6*t0);H3=-x*t0*Hw.D()+x*x*Hw
 f=(-d*Hp-e*Hsq*Hp*F(1,k*k)+H3+6*Hp**2+3*k*x*t0*Hw).strip()*F(1,k)
 if k==1:assert not (f-x*z*z*(9+24*x-6*x*x-24*x**3)).d
 else:ck(5*f-F('.01206'),(0,0),cells=16)
 floor=1-2*(Hp+2*Hsq)*F(1,d)+2*B*Hsq
 i=77832181 if k==1 else 77605393
 l=F(i,10**8);r=F(i+2,10**8);assert floor.D().val(l)<0<floor.D().val(r);print('wall',B,float(floor.val(l)))
params=[(680,[-820,485,-446,289,-129],2631,1813,10,14),(760,[-558,223,-195,109,-57],2229,1517,14,20),(821,[-388,101,-88,38,-24],1759,1238,20,28),(616,[-1080,868,-980,1035,-1008,669,-235],3282,2609,7,F(17,2)),(615,[-1069,817,-890,898,-850,550,-194],2674,2212,F(17,2),10)]
shapes=[(l,P(dict(enumerate([1000]+arr))))for l,arr,*_ in params];shapes.append((667,(4*shapes[0][1]+shapes[-1][1])*F(1,5)))
def leaves(f,l=F(0),r=F(1),d=0):
 g=lift(f,1,l,r)
 if len(g.d)==1+max(f.d) and min(g.d.values())>0:return (1,d)
 assert d<24
 a,b=leaves(f,l,(l+r)/2,d+1);c,e=leaves(f,(l+r)/2,r,d+1);return a+c,max(b,e)
ends=[];onset=[];counts=[0,0,0];cut=[2,1,1,0,0,0];eps=[12328076,2489533,10101781,2920759,9037860,2651573]
for i,(k,q) in enumerate(shapes):
 a,T,X,Y,W,h,db,j,rad,v,Z2=warp(q,k);y=2*Y*T;d0=6*X*X+j;d1=2*db-h;R=F(19,20)
 assert leaves(d1.unz())[0]==leaves(3*d0-2*d1)[0]==1
 print('pressure',k,*[leaves(2*(d0+p*d1)*rad.val(R)+rad*(j-p*h).val(R))[0]for p in (-1,F(-2,3))])
 if i==5:break
 for b0,r0 in zip(params[i][2:4],params[i][4:]):
  A=-F(b0,10**5);B=-r0*A;N=-y+B*j+A*h;D=3*X*T-3*B*X*X+A*db;floor=T-2*A*W-2*B*X
  if i<3:
   n=len(ends);cuts=([0,F(1,2),F(3,4),1]if cut[n]==2 else [0,F(1,2),1]if cut[n] else [0,1])
   for l0,(f,e0) in enumerate([(N.unz(),cuts),(floor-F(eps[n],1000)*k**2,[0,F(1,2),1]if n%2 else[0,1]),(D,[0,1])]):
    for ll,rr in zip(e0,e0[1:]):ck(f,(0,0),(ll,rr));counts[l0]+=1+max(f.d)
  for f in (D-N,(D-3*(1-B)*T*T).unz(),N.unz()-F(1,200 if i<3 else 500)*T*T,floor-F(6575 if i<3 else 10000,10**6)*T,(12 if i<3 else 13)*T-20*B*X):leaves(f)
  k0=F(1,4);assert floor.val(k0)<F(4 if i<3 else 9,100)*T.val(k0) and 2*B*X.val(k0)>F(1069 if i<3 else 1220,1000)*T.val(k0)
  t0=Y.val()/T.val();l1=F(169,2500)
  for f in ((t0*T-Y).strip(),t0*T+Y):leaves(f)
  assert 3*B*(X+Y).val()>F(18 if i<3 else 20,10)*T.val()
  assert B*4*l1*(1-l1)**2*v.val(l1)**2>F(129 if i<3 else 124,100)**2*t0**2*q.val(l1)**6*k**4
  assert B*abs(Z2.val())>F(386 if i<3 else 376,100)*t0*T.val()*q.val()**2
  pn=(-y-N).unz();pd=3*X*T-D
  for f in (pd,2*pd-z*pn,(pn*rad.val()-pn.val()*rad.unz()).strip()):ck(f,(0,0))
  onset.append(-3*pn.val()/(4*B*rad.val()));ends.append((N.unz(),B,rad.unz()))
print('counts',counts,'model range',float(min(onset)),float(max(onset)))
for i,(n,b,r) in enumerate(ends):
 ppm=(4799,5092,8527,7070,8111,5996,3653,3627,5570,6018)[i];t1=F(117 if i==2 else 83 if i==4 else 0,1024)
 leaves(3*10**6*n-4*r*b*ppm);assert (3*10**6*n-4*r*b*(ppm+1)).val(t1)<0
 leaves(3*10**9*n-4*r*804467);assert (3*10**9*n-4*r*2853625).val((0,F(2113,20000),F(203331,2500000),0,0)[i//2])<0
 if i==4:leaves(3*10**9*n-4*r*2853624)
 if i==7:assert (3*10**9*n-4*r*804468).val()<0
 if i not in (2,3):assert (3*10**6*n-4*r*b*8875).val(F(83,1024)if i==4 else 0)<0
n0,b0,r=ends[2];n1,b1,_=ends[3];w=F('.738137691947');mix=lambda w:(1-w)*n0*F(1,b0)+w*n1*F(1,b1)
leaves(3*10**6*mix(w)-4*r*F('8875.34147136'))
for l,s in [(0,-1),(F('.10562681'),1)]:
 assert s*(mix(1)-mix(0)).val(l)>0 and (3*10**6*mix(w)-4*r*F('8875.34147138')).val(l)<0
print('finite radiation brackets OK')
for w,A,B in [(F(11,20),F('-.012166'),F('.20465')),(F('.556472'),F('-.0121187395'),F('.204573870'))]:
 k=615+w;q=w*shapes[3][1]+(1-w)*shapes[4][1];a,T,X,Y,W,h,db,j,rad,v,Z2=warp(q,k);N=A*h+B*j-2*Y*T;D=3*X*T-3*B*X*X+A*db;floor=T-2*A*W-2*B*X
 for f in (a,q,D-N,T+Y,T-Y):leaves(f)
 print('witness',w,leaves(N.unz()),leaves(floor-T*F(1,10**(5 if w==F(11,20)else 10))),sum(F(v0*comb(2*i,i),4**i*q.m*k)for i,v0 in q.d.items()),float(floor.val(F('.229194'))/T.val(F('.229194'))))
 if w!=F(11,20):
  s=F(1,10);assert 3*B*(X+Y).val()>F('1.93')*T.val() and 2*B*X.val()>F('1.0798')*T.val()
  assert B*4*s*(1-s)**2*v.val(s)**2>F('.5946')**2*T.val(s)**2*q.val(s)**2 and B*abs(Z2.val())>F('1.8396')*T.val()*q.val()**2
# mixed hull: common weight powers, not mixtures of stress tensors
weights=[P({16384*32**i:1})for i in range(5)];S=sum(weights)
k=sum(w*a0 for w,(a0,_)in zip(weights,shapes));q=sum(w*a0 for w,(_,a0)in zip(weights,shapes))
a,T,X,Y,W,h,db,j,rad,v,Z2=warp(q,k);C=T*T;y=2*Y*T
H=h.at(0);J=j.at(0);Y0=y.at(0)
def br(t,f):return H*f.at(t)-h.at(t)*f.at(0)
def plus(a,n):assert len(a.d)==n and min(a.d.values())>0
def low(a,b,e=12):
 plus(b,4845 if len(b.d)>1820 else 1820);return min((10**e*b.m*a.d.get(i,0))//(a.m*v) for i,v in b.d.items())
def atw(f,w):return F(f.d.get(w,0),f.m)
key=16384*32**4
assert sum(t<=0 for t in H.d.values())==10;plus(h.at(F('.01')),495)
for t in (0,F('.01')):
 c0=C.at(t);s=atw(c0,8*key)/atw(C.at(0),8*key);m=y.at(t);n=j.at(t);r=rad.at(t)
 for f in (m-F('.54')*c0,n-F('1.63')*c0,3*n-F('2.20')*r,3*m-F('.412')*r,m-F('.210')*n+F('.05')*s*H):plus(f,495)
for l in (37,38,39,40):
 t=F(l,100);plus(-h.at(t),495);m,n,r,c0=[br(t,f)for f in (y,j,rad,C)]
 print(l,low(m,c0),low(n,c0),low(3*n,4*r),low(3*m,4*r),low(m,n))
def dual(t,z0):
 plus(W.at(t),70);plus(-h.at(z0),495)
 return 2*W.at(t)*Y0-H*T.at(t),2*W.at(t)*J-2*H*X.at(t),br(z0,y),br(z0,j)
for t,z0,i0,e1,e2 in [(F('.25'),F('.37'),4,10,12),(F('.22'),F('.34'),3,2,1)]:
 m1,n1,m2,n2=dual(t,z0);t0=T.at(t)if i0==4 else S**4;m1=m1*t0;n1=n1*t0;i=16*16384*32**i0
 scale1=e1*atw(n2,i);scale2=e2*atw(n1,i);print('dual',low(scale1*m1+scale2*m2,scale1*n1+scale2*n2,14))
def cone(f,j0):
 out=defaultdict(int);m=key//32
 for i,v0 in f.d.items():
  a0=i//m%32;b0=i//key;w0=i%m;d=a0 if j0 else b0
  for l in range(d+1):out[w0+(a0+b0-l)*m+l*key]+=v0*comb(d,l)*556472**(a0-l*j0)*443528**(b0-l*(1-j0))
 return P(out,f.m)
m1,n1,m2,n2=dual(F('.229194'),F('.340012'));print('split',low(cone(m1,0),cone(n1,0),15),low(cone(m2,1),cone(n2,1),15))
def pure(f):return P({k%128:v for k,v in f.d.items()if k//key==8},f.m)
hp,jp,yp=[pure(f) for f in (h,j,y)]
def ratio(p):return (hp.val()*p-p.val()*hp).strip().unz()
M=ratio(yp);V=ratio(jp);st=M.D()*V-M*V.D();assert max(st.d)==97
zlo=F(368136976039817667300763674484016996140013571,10**45);zhi=zlo+F(1,10**44);assert st.val(zlo)>0>st.val(zhi)
J0=(F('.36'),F('.37'));ck(-st.D(),(0,0),J0);ck(V,(0,0),J0)
for B,s in [(F('.20137422030705832855'),-1),(F('.20137422030705832856'),1)]:
 Z0=B*V-M;ck(s*Z0,(0,0),(zlo,zhi));ck(Z0.D().D(),(0,0),J0);ck(Z0,(0,0),(0,J0[0]));ck(Z0,(0,0),(J0[1],1));A=(yp.val()-B*jp.val())/hp.val();Qp=shapes[4][1]
 ck(2*x*z*Qp*Z0.D().D().D()+((9-12*x)*Qp-42*x*z*Qp.D())*Z0.D().D(),(0,0),J0)
 ck(pure(3*X*T-3*B*X**2+A*db-A*h-B*j+y),(0,0))
 assert atw((T-2*A*W-2*B*X).at(F(1,4)),4*key)<0
# for the displacement to the true root, bound errors by derivative one-norm times width
for v0 in (h,y,j):assert max(v0.d)%128<=58 and sum(map(abs,v0.d.values()))<10**46*v0.m
# total input norms <10^46 in raw units; use actual bracket one-norm, no floating evaluation
by=H*y-h*Y0;bj=H*j-h*J;gap=5000*by-1007*bj
for f in (-h,bj,gap):
 v0=f.at(zlo);D0=max(i%128 for i in f.d);err=F(D0*sum(map(abs,f.d.values())),f.m*10**44)
 assert len(v0.d)==(495 if f is not bj and f is not gap else 4845)
 assert min(F(v,v0.m) for i,v in v0.d.items() if f is not gap or i!=16*key)>err
print('615 residual only optimization and obstruction OK')
from collections import Counter
def split(v,depth=0):
 if min(v)>0:return 1
 assert depth<3
 l=[];r=[]
 while v:
  l.append(v[0]<<(len(v)-1));r.append(v[-1]<<(len(v)-1));v=[p+q for p,q in zip(v,v[1:])]
 return split(l,depth+1)+split(r[::-1],depth+1)
def lists(g,n=58):
 d=defaultdict(lambda:[0]*(n+1));m=mat(n,0,1)
 for i,v in g.d.items():d[i-i%128][i%128]=v
 return {k:[sum(a*b for a,b in zip(row,v))for row in m] for k,v in d.items()}
d0=6*X*X+j;d1=2*db-h
for f,lim in [(3*d0-2*d1,1),(d1,0)]:
 data=lists(f);assert len(data)==495 and min(min(v)for v in data.values())>=lim
# Exact mixed convolution by spatial digit. Work in homogeneous controls before binomial normalization.
R0=F(19,20);tr=rad.at(R0)
for p in (-1,F(-2,3)):
 f1=2*(d0+p*d1);t2=(j-p*h).at(R0);L1=lists(f1);L2=lists(rad)
 def maxabs(D):return max(max(map(abs,v))for v in D.values())
 def mx(g):return max(map(abs,g.d.values()))
 div1=rad.m*t2.m;div2=f1.m*tr.m;c0=gcd(div1,div2);div1//=c0;div2//=c0
 assert 495*(maxabs(L1)*mx(tr)*div1+maxabs(L2)*mx(t2)*div2)<2**639
 d=defaultdict(int)
 for v,m0,mul in [(L1,tr,div1),(L2,t2,div2)]:
  for n,row in v.items():
   code=sum(w<<(640*i) for i,w in enumerate(row))*mul
   for k0,v0 in m0.d.items():d[n+k0]+=code*v0
 assert len(d)==4845;c1=Counter();unit=lcm(*(comb(58,i)for i in range(59)))
 for t0 in d.values():
  v0=[]
  for i in range(59):
   t0,v1=divmod(t0+2**639,2**640);v0.append((v1-2**639)*(unit//comb(58,i)))
  assert t0==0;c1[split(v0)]+=1
 print('mixed margin',p,sorted(c1.items()))
for p,d0,win in [(F(9,31),F(8481195135888357,24800000000000000),4),(F(-6,31),F(156869317169759487,242187500000000000),2),(-1,F(8538734011822152152,22692580995753387),2)]:
 def req(p):return 3*(j-p*h)-4*d0*rad
 f=req(p);idx=16384*32**win*8;g=f.at(0)if p!=-1 else f.unz().unz().at(1);plus(g,494);assert idx not in g.d
 a=P({k%128:-v for k,v in f.d.items()if k-k%128==idx},f.m);a=a.unz().unz().unz() if p==-1 else a.strip().unz();ck(a,(0,0))
 if win==4:plus(req(-1).at(0),495)
 if p==F(-6,31):
  plus(req(F(-1,3)).at(0),495)
  for e in (-1,F(-1,3)):plus(req(e).at(F(1,20)),495)
print('three list minima OK')
# varying minimax, mixed signs and averaged signs including uniform tail
q=1+u*P(dict(enumerate([-7400,16180,-2174,-1880,389])),2000)+u*u*P(dict(enumerate([-415,668,5020,-2246,-4027])),100)
b=(1+F(11,5)*u-F(57,4)*u**2)*F(1,2);a,T,X,Y,W,h,db,j,rad,v,Z2=warp(q)
for f in [F('1.07')-q,q-F('.93'),W,(2*T-W).strip(U).unz(),Y.strip(U).unz().at(1)]:ck(f)
ck((h+j).strip(U).unz().unz().at(1));v0=(h+j).strip(U).unz().unz();ck((v0.at(1)*q**8-v0*q.at(1)**8).unz());ck(6*X*X+j-2*db+h)
ck((-1000*h-j+8000*rad).unz().at(full[1],U),(0,0),cells=16)
assert (6*X*X+j-1000*(2*db-h)+4000*rad+6*T*T).at(full[1],U).val(F('.865'))<0
for f,r0 in [(Y*(-2*T+4*(b*F(9,31)-u)*W),F('-.0417921')),(4*b*Y*(F(9,31)*W-X),F('-.0695517')),(Y*(W*F(1,2)-2*T),F('-.07769'))]:
 a0=f.strip(U);ck(10+a0);ck(10-a0);g=a0*sum(comb(i+2,2)*(1-q)**i for i in range(8));mom=sum(F(comb(2*(k%128),k%128),4**(k%128)*g.m)*v*P({k-k%128:1})for k,v in g.d.items());ck(r0-mom)
print('varying signs OK')
# ten crossing; integrate only a polynomial times the arcsine weight
k,q=shapes[5];a,T,X,Y,W,h,db,j,rad,v,Z2=warp(q,k)
ck(q-250,(0,0));ck((1000-q).strip(),(0,0));ser=poly(0)
for n in reversed(range(128)):ser=ser*(1-q*F(1,625))+comb(n+2,2)
@lru_cache(None)
def arcs(i):return comb(2*i,i)
def moment(f):
 assert sum(map(abs,f.d.values()))<510000000*f.m*k**5*625**3
 g=f*ser;n=max(g.d);return F(sum((v*arcs(i))<<(2*(n-i)) for i,v in g.d.items()),g.m*k**5*625**3*4**n)
my,mxy,mwy=[moment(f)for f in (Y*T,Y*X,Y*W)]
err=510000000*comb(130,2)*F(3,5)**128/(1-F(3,5)*F(131,129));dl=F('.04846527411367');dh=F('.04846527411369')
assert dl<(my-err)/(2*(mwy+err))<(my+err)/(2*(mwy-err))<dh and (mxy-err)>F('.35972')*(mwy+err)
print('667 matter',*[float(-2*my+4*t*F(59,31)*mwy)for t in (F('.02540'),F('.02553'))])
for t in [F('.0254'),F('.02553')]:
 for g in (F('.485')*T-2*t*F(59,31)*W,F('.98')*T+2*t*(W-10*X),(-2*Y*T+t*(10*j-h)).unz()-F('.004')*T*T):leaves(g)
for delta in (dl,dh,None):
 m,n=((-2*Y*T+F(31,9)*delta*j).unz(),(F(31,9)*j-h).unz()) if delta else ((-2*Y*T).unz(),(10*j-h).unz())
 k0=-m.val()/n.val();leaves((m+k0*n).strip());g=m*n.D()-m.D()*n;v=lift(g,1,F(3,4),1)
 l,r,ul,ur,count=('.80559761','.80559763','.026211543','.026211544',23)if delta else ('.80180','.80181','.02574166506898','.02574166506899',21)
 assert max(g.d)==(99 if delta else 98) and g.val(F(l))<0<g.val(F(r)) and all(v.d[i]*(1 if i>=count else -1)>0 for i in range(max(g.d)+1))
 leaves(m+F(ul)*n);assert (m+F(ur)*n).val(F('.8056') if delta else F('.8018077'))<0
 for t in (F(ul),F(ur)):
  ck(turn(m+t*n),(0,0),(F(l),F(r)));ck((m+t*n).D().D(),(0,0),(F(l),F(r)))
print('667 stationarity and turns OK')
# 760 sign tests and one-quantum interval
n0,b0,r=ends[2];n1,b1,_=ends[3];q=shapes[1][1];lo=F('.10');hi=F('.11');one=F(1440,162248)
for w in (F('.737'),F('.739')):
 m=mix(w);d=z*q*m.D()+(q-8*z*q.D())*m
 ck(d,(0,0),(0,F('.01')))
 for seg in [(F('.01'),lo),(hi,1)]:ck(750000*m-8876*r,(0,0),seg)
 for g in (d.D(),2*x*z*q*d.D().D()+((3-4*x)*q-30*x*z*q.D())*d.D(),mix(1)-mix(0)):ck(g,(0,0),(lo,hi))
 assert d.val(lo)<0<d.val(hi)
for w in (F('.738036404'),F('.738143418')):leaves(3*mix(w)-4*one*r)
for w,i in [(F('.738036403'),F(13845,131072)),(F('.738143419'),0)]:assert (3*mix(w)-4*one*r).val(i)<0
for t,s in [(F('455.016'),1),(F('455.017'),-1)]:
 z0=F(499,1000)/(t-2);assert s*(z0*(F(9,5)+F(57,4)*z0)-F(1,500))>0
c2=60*pi*2044287/98150000
print('760 unit and cutoff OK; 12+1 c,R0',sqrt(c2),6*(2.64+(1000/680)**2)*c2)
def varying():
 q=1+u*P(dict(enumerate([-7400,16180,-2174,-1880,389])),2000)+u*u*P(dict(enumerate([-415,668,5020,-2246,-4027])),100)
 a,T,X,Y,W,h,db,j,rad,v,Z2=warp(q);l=F(3,5);h=h.strip(U)
 def det(g):return h.at(0)*g.at(l)-h.at(l)*g.at(0)
 den=det(T**2);ck(den)
 for g,b,t in [(2*Y*T,'2.1433460348','.058652982448'),(j,'4.2870891628','.056394980405')]:
  gap=det(g.strip(U))-F(b)*den;assert all(i%128==0 for i in gap.d);fn=P({i//128:v*37**(i//128)*2000**(30-i//128) for i,v in gap.d.items()},gap.m*2000**30)
  leaves(fn);assert fn.val(F(t))<den.at(F(t)*full[1],U).val()*F(1,10**10)
 z0=F(3,10);B=(1+F(11,5)*u-F(57,4)*u*u)*F(1,2);N=(-2*Y*T-u*h*u+B*j).unz();F0=T+2*u*W-2*B*X
 def diff(g):return q*g.D()-2*q.D()*g
 ck(-(F0*N+4*x*z*diff(2*u*W)*diff(F0)).strip(U).strip(U).strip(U).at(z0)-120*q.at(z0)**6)
 ell=(3*N.strip(U).strip(U).at(0,U)-4*F('.164904282')*z);leaves(ell);assert (ell-4*F(1,10**9)*z).val(F(1618989,12500000))<0
varying()
for i,(k,q) in enumerate(shapes):
 a,T,X,Y,W,h,db,j,rad,v,Z2=warp(q,k);y0=Y.val()/T.val();t=F(169,2500);g0=F(3,10)
 if i==5:
  m=(-2*Y*T).unz();n=(10*j-h).unz();ll=-m.val()/n.val()
  for ul,ur,lev in [(ll,ll,F('.04617307994')),(F('.02574166506898'),F('.02574166506899'),F('.02301265602'))]:
   leaves((1-lev)*T+2*ur*(W-10*X));assert ((1-lev-F(1,10**11))*T+2*ul*(W-10*X)).val(F('.26215253'))<0
  for f in (y0*T+Y,(y0*T-Y).strip()):leaves(f)
  for b0,j1,j2,amp in [('.2496','1.29','3.93','2.05'),('.25','1.29','3.94','2.065'),('.254','1.31','4.005','2.08')]:
   assert 3*(10*ll if b0=='.25' else F(b0))*(X+Y).val()>F(amp)*T.val()
   assert F(b0)*4*t*(1-t)**2*v.val(t)**2>F(j1)**2*y0**2*q.val(t)**6*k**4 and F(b0)*abs(Z2.val())>F(j2)*y0*T.val()*q.val()**2
  break
 Am,Ap,rm,rp=params[i][2:];tests=[]
 for w in (F(0),F(1,2),F(1)):
  A=-((1-w)*Am+w*Ap)/10**5;B=((1-w)*Am*rm+w*Ap*rp)/10**5
  N=(-2*Y*T+B*j+A*h).unz();F0=T-2*A*W-2*B*X;D=3*X*T-3*B*X*X+A*db
  def dx(g):return q*g.D()-2*g*q.D()
  tests.append(((F0*N*q*q+4*x*z*dx(-2*A*W)*dx(F0)*T).val(g0))/(T.val(g0)**3*q.val(g0)**2))
  if w==F(1,2):continue
  if i<3:
   for f in (F0-F('4978.757')*k**2,N-689885673*k**4,D-F('45612791422.8267')*k**4):leaves(f.unz()if f.val(1)==0 else f)
  l1,l2,am=(F('1.4'),F('4.28'),F('2.1')) if i<3 else (F('1.33'),F('4.15'),F('2.3'))
  leaves(l1*l1*y0*y0*T*T*q*q-B*4*x*z*z*v*v)
  for s in (1,-1):
   for f in (am*T+s*3*B*(X+Y),am*T+s*B*(3*X+Y),am*T+s*6*A*W,l2*y0*T*q*q+s*B*Z2):leaves(f)
 assert max(tests[0],tests[2],2*tests[1]-(tests[0]+tests[2])/2)<F('-.00012')
print('minimax, scaled limit, compensated slopes, fixed upper and weak rate tests OK')
# fixed half-floor and unshifted-list comparisons
mlo=[];mhi=[];gaps=[]
for i,(k,q) in enumerate(shapes):
 a,T,X,Y,W,h,db,j,rad,v,Z2=warp(q,k);ck(q-250,(0,0));ck((1000-q).strip(),(0,0));ser=poly(0)
 for n in reversed(range(128)):ser=ser*(1-q*F(1,625))+comb(n+2,2)
 my,mxy,mwy=[moment(f)for f in (Y*T,Y*X,Y*W)];dl=(my-err)/(2*(mwy+err));dh=(my+err)/(2*(mwy-err));w0=W.val()/T.val();hf=1/(4*w0)
 leaves((w0*T-W).strip());leaves(W);assert (dh<hf if k!=615 else dl>hf)
 r0=params[i] if i<5 else (0,0,2540,2553,10,10);fld=[]
 for t,r in zip(r0[2:4],r0[4:]):
  t=F(t,100000);B=t*r;fld.append(B*(mxy-err)/(mwy+err)-t);assert fld[-1]>hf
  leaves((1-F('.424' if i<5 else '.515'))*T-2*(B*F(9,31)-t)*W)
  if i in (1,2):mlo.append((dh+t)/B);mhi.append((hf+t)/B)
  if i==0 and r==10:
   gaps.append((F(9,31)-(dh+t)/B,F(9,31)-(dl+t)/B))
   for count,l,h1 in ((244,-363,-362),(245,171,172)):
    d=(F(9,31)-F(40,31*count))*B-t;assert F(l,10**8)<-2*(my+err)+4*d*(mwy-err)<-2*(my-err)+4*d*(mwy+err)<F(h1,10**8)
 print('floor',k,*[round(float(t),8)for t in (dl,hf,min(fld))])
for t in map(F,['.024','.027']):
 for de in (dl,dh):
  B=F(31,9)*(t+de);leaves(F('.998')*T+2*t*W-2*B*X);leaves(3*X*T-3*B*X**2-t*db+2*Y*T+t*h-B*j)
  assert (T+2*t*W-2*B*X).val(F(1,4))<F('.044')*T.val(F(1,4)) and (-2*Y*T+de*h).val()<F('-.7374')*T.val()**2
for t in map(F,['.025','.026']):
 B=10*t;leaves(F('.998')*T+2*t*W-2*B*X);leaves(3*X*T-3*B*X**2-t*db+2*Y*T+t*h-B*j)
lo10=2*Y.val()*T.val()/(10*j-h).val();hi10=F('.02574166506898');gap=F(59,310)
gaps.append((gap-dh/(10*hi10),gap-dl/(10*(hi10+F(1,10**14)))))
for (l,r),s0,s1,a0,b0,c0 in zip(gaps,('.00527356511','.00204698159'),('.00527356512','.00204698160'),(245,631),(169,434),(249,683)):
 assert F(s0)<l<r<F(s1)
 for a1,num in [(a0,80),(b0,55)]:assert a1-1<F(num,62)/r<F(num,62)/l<a1
 assert c0-62<F(40,31)/r<F(40,31)/l<c0 and c0%62==1 and r*c0<min(F(285,62),F(80,31))
wins=[];excepts=[]
for nv in range(3):
 for nm in range((259-124*nv)//11+1):
  for ns in range((259-124*nv-11*nm)//2+1):
   A=ns+3*nm-18*nv;E=2*ns+11*nm+124*nv
   if E and max(mlo)<F(-2*A,E)<=min(mhi):wins.append((nv,nm,ns))
   if A>0 and lo10<F(A,E+20*A)<hi10:excepts.append((E,ns+nv+(nm+1)//2,nv,nm,ns))
assert wins==[(2,1,0)] and min(excepts)[0]==178 and min(j[1]for j in excepts)==6
print('common list',wins,'exception',min(excepts),min(excepts,key=lambda j:j[1]))
```

Observed standard output (exit 0; empty standard error):

```text
signed slots OK
varying density, floor, amplitude OK
D2 endpoints 6.17129840546697 5.8698401483480565
D1 stationary tests and extrema boxes OK
radiation and turn 0 2462235264899/5000000000000 4924470529799/10000000000000
radiation and turn 1 14523167892219/100000000000000000 726158394611/5000000000000000
radiation and turn 2 14043518436417/50000000000000000 5617407374567/20000000000000000
loading Hessian term floor 2886915713
loading Hessian term floor 2886914941
Planck conversion c^2 0.00011406388346428163
wall -6 -3.1502916745975225
wall -875/216 -3.2619101395119827
pressure 680 1 1
pressure 760 1 1
pressure 821 1 1
pressure 616 2 1
pressure 615 3 1
pressure 667 1 1
counts [420, 198, 258] model range 0.472016414965496 0.641597645878272
finite radiation brackets OK
witness 11/20 (4, 3) (4, 3) 25183671/25212928 7.652690534381832e-05
witness 69559/125000 (10, 9) (11, 10) 157401811579/157582456832 9.911409932891094e-09
37 63671752738 261628163759 103691245583 24462787713 201373166330
38 64222716214 266501683507 105467598722 24408178310 201332749549
39 64240595218 269109642351 105269039339 24205362873 201237200890
40 63676868888 269215558739 104337247857 23837228038 201090243574
dual 20428190466185
dual 20452295373552
split 204573866726668 204573865849895
615 residual only optimization and obstruction OK
mixed margin -1 [(1, 4638), (2, 198), (3, 9)]
mixed margin -2/3 [(1, 4845)]
three list minima OK
varying signs OK
667 matter -0.00012772045850772918 0.00012848891801198775
667 stationarity and turns OK
760 unit and cutoff OK; 12+1 c,R0 1.9814190905630624 113.1313693539028
minimax, scaled limit, compensated slopes, fixed upper and weak rate tests OK
floor 680 0.0486864 0.05205481 0.06694585
floor 760 0.05637796 0.0649806 0.08177199
floor 821 0.05879752 0.07669678 0.09296839
floor 616 0.0430736 0.04313802 0.05293629
floor 615 0.04785134 0.04323817 0.06125056
floor 667 0.04846527 0.0501268 0.06596973
common list [(2, 1, 0)] exception (178, 28, 1, 0, 27) (234, 6, 1, 10, 0)
```
