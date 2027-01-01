# A03 / R12 · Independent correctness review 19 · v11

<!-- review: correctness 6d34ca2d004e17da8046ac525f2f5a278c5bce00cfd27b4453665b6443e2d5e4 -->

## Abstract and decision

**Agent verdict: retain the scoped mathematical results of [v11](positive-coupling.md); hold external submission.** Role: independent correctness, CouplingMathXI. I hashed the assigned bytes: SHA-256 `6d34ca2d004e17da8046ac525f2f5a278c5bce00cfd27b4453665b6443e2d5e4`. The negative integral is the absolutely convergent **total Einstein** average on a complete achronal line of an exact, unreduced law. The two charts are incomplete. The natural complete extensions preserve the line and signs, but only the round one is globally hyperbolic. The archived comparisons concern chart negations for ratios 7–28. On 10–28, $.006575\le\inf F<.040$, $1.069<\sup 2\beta X\le1.20$, $\mathcal B>1.8$, $D_1>1.29$, $D_2>3.86$. Twelve real conformal scalars and one vector at $-18$ give $c\ell_P\simeq1.9814$, $R(0)\ell_P^2\simeq113$. This is not a controlled semiclassical counterexample.

I recover the five-recipe residual optimum near $8875.34147$ ppm of $\beta$, the distinct field minima and transfer gaps, the 667 sign reversal, and the one-end obstruction to transferring the profile criterion to homogeneous perturbations. **Outside v11** I find the journal's sharp residual-only minimum $B=0.20137422030705832855\ldots$ and waist argument sound. I also obtain a separate necessary bound $B>.20428190$ if the unloaded residual obeys NEC and one imposes even $F(1/4)\ge0$ on this hull. No sufficiency or optimality for this last bound. No new Lean result. Independent clean replay and human QFT-on-curved-spacetime review remain necessary.

**Evidence locks.** The original checkout's [v10](https://github.com/benbromhead/alcubierre_metric/blob/782528a42855c2e7e72e91f0e4a707d64f8c51e2/research/papers/positive-coupling.md), [correctness 17](positive-coupling.review17.md) and [physics 18](positive-coupling.review18.md) hash respectively to

```text
171bab2beec67e8cee81f162ae972f486b553e09facddf90727e769f9f8b0cd5
e215ae55eda7bad6cd02707d9e95d183ee636c74a8305d0b46c79571561b195a
8ca87e3d9068e80014357a27ac89e0fd24fb347fd227d02050072f89d04dc9fb
```

Reports 1–16, SHA-256 prefixes in order: `f84e690d6f5d dc0461a864ee 26cae60d36f4 dc2acfd5097b 021cdc38de1c bfa33865fb5e 75aadba55640 49d1f61e72e6 48cdd048d95a 0362d8485a32 eafcf8546253 b10a35768c70 2cc6b062467a 1d38e706ab53 1dd6a840a70d fdcd617510a9`. I used [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [closeout](../../logs/20270101T070003Z.md#positive-coupling-review) `f0e3d1e42654`, [08](../../logs/20270101T080003Z.md#field-repair-on-a-perturbed-end) `ef528eecff1c`, [09](../../logs/20270101T090003Z.md#field-transfer-at-one-end) `886583138e14`, [21](../../logs/20270101T210003Z.md#physics-checks-and-limits) `b1ded23d146d` and the separate [22 journal](../../logs/20270101T220003Z.md) `db2288e49ad5b7a4` (as read, first two sections). Line numbers below refer to the digest in the marker, not the preceding public version. I ran no calculation from these sources.

| Symbol | Meaning here |
|:--|:--|
| $e,\xi,b$ | Normal sign, proper normal coordinate, warp (closed $b=a$) |
| $G,T^Q,S_{\rm cl};\alpha,\beta$ | Einstein total, specified local term, residual; closed coefficients, actual warped pair $-e(\alpha,\beta)$ |
| $P,\mu,f,F;\mathcal K$ | Schouten tensor, metric coefficient, scalar and null multipliers; null tidal matrix |
| $H,U,X,Y,W$ | $b_{,\xi}/b,b^{-2},H^2+U,H_{,\xi}-U,Y+2X$; bars use rate units |
| $\rho,p,N;\varphi,V$ | Round residual density, pressure and sum; reconstructed scalar and potential |
| $c,r,u,A,B;K,q,x,z$ | Rate, absolute ratio, $\lvert\alpha\rvert c^2,-u,\beta c^2$; shape pair, $\tanh^2(c\xi),1-x$ |
| $\ell,k,\eta,L,v;C_\star,\Xi,\mathscr L$ | Affine parameter and tangent, conformal coordinate, width, reciprocal warp; $2\beta+4\alpha$, §5 angular expression and primitive |
| $\mathcal B,D_i;G_N,\ell_P,\lambda_g$ | Joint amplitude, normalized derivatives; Newton constant, Planck length, full gravitational action coefficient |
| $C_r,\delta_r,\delta_*,\delta_N,\delta_D;\ell_Q,\ell_D$ | Matched radiation constant, its fraction of $\beta$, residual ceiling and field NEC and DEC thresholds in fractions; independent field addition and residual subtraction in $c^2$ units |
| $a_q,p_q,Q_q,\mathcal M,f_g,\Delta$ | Field box coefficient, $-a_q/\beta$, assigned field, field plus residual, gravity multiplier, $Bp_q-u$ |
| $h_Q,j_Q,d_a,n_a,J_a$ | Dimensionless box and Euler null responses, unloaded field density and sum in $Bc^2$ units, $(ca)^{-4}$ |
| $C,h,y,j,R_d,W_c,X_c$ | Cleared unity, $h_Q,2\bar Y,j_Q,J_a,\bar W,\bar X$ columns, respectively, all multiplied by $C=K^4q^4$ |
| $m_Y,m_{XY},m_{WY},\Delta_*$ | §6.6 conformal moments, matter zero shift |
| $g_H,s_e,t_e,A_s,D_s,U_2$ | Metric characteristic constant, outward rate time, $\exp(-s_e)$, scalar amplitudes, leading curvature amplitude |
| $\omega_g,\tau_g,\psi_g;\kappa_b,B_b,P_b,\gamma_b$ | Weight, negative log slope, screen factor; Appendix B scalar-curvature coefficient, prescribed multiplier, axial conformal factor and power |

## 1. Disposition of the incoming checks

* **R12v10M1, P2 / A03h.21 — met** at 387, 802, 839–863, 903–922, 992. Five recipes, six fixed shapes, shape hull, weak segments and explicit rate interval are not interchangeable. In particular $667=(4\cdot680+615)/5$ and the same combination gives its polynomial, not its rate constraints. The strict gap requires a **sum** deficit. On the cosine at $0<B<1$, $Y=h_Q=j_Q=N=0$ and both thresholds vanish; initial residual NEC alone is insufficient.
* **R12v10M2, P3 — met** at 63–69, 903–907, A.2 and B. Independent trial loads, distinct coordinates, $k_b>0$, comparison before multiplying the wider exponential by $1/m_b$, and unknowns for the general excursion are explicit.
* **R12v10E1–E3 / A03h.18a and associated mixed tests — met** at 924–952. I tested the entire mixed pressure polynomial, both unshifted conventions (including the extra $.05$ test), scalar end and cusp, not just vertices. See §3.
* **R12v10P1, E4 / A03k.7, .7a, .8, .8a — met** at 597–606, 956–982, for small constrained perturbations of each strict, unloaded background with its own fixed smooth extension. The obstruction holds for any nonzero oscillatory amplitude, not just a large perturbation. One-end codimension is not a two-end transversality claim.
* **R12v10E5 / A03k.9, .9a — met** at 990; **E6 / A03k.10 — met** at 984–988; **E7 / A03h.22–24, R23v10E1b — met** at 903–922. Distinguish one-end cost, free-list exceptions and three different necessary bounds.
* **R12v11M1 · minor proof clarification, 960–982.** “Since no resonant quadratic was introduced” alone would not identify the *physical* fast coefficient with a free coordinate. Normalize both scalar eigenvectors to field component one and explicitly choose the unused resonant change to be zero. The pure slow square also vanishes in the **slow** scalar equation, by the zero cubic potential jet and vanishing metric part. Thus undoing the near-identity change leaves the stated two coefficients. Even a chosen resonant shear would only replace the second by itself plus a multiple of the first squared, an invertible triangular map. This is not an obstruction to the conclusion.

## 2. Reduction, causality and scale tests

For $e\,d\xi^2+b^2\gamma_{-e}$, the cross connection is $\Gamma^\xi_{ij}=-eHg_{ij}$, $\Gamma^i_{\xi j}=H\delta^i_j$. Differentiating the first gives $-e(H_{,\xi}+2H^2)g_{ij}$; the product correction restores $eH^2g_{ij}$. The normal and tangential sectional curvatures are $-e(H_{,\xi}+H^2)$ and $-e(U+H^2)$, the latter combining intrinsic curvature and the cross products. The mixed Ricci slots are therefore $-3e(X+Y),-e(3X+Y)$ with multiplicities 1,3; scalar curvature $-6eW$ and $P=-eXg/2-Y\,d\xi^2$. Mixed Hessian slots for scalar curvature are $-6(W_{,\xi\xi},HW_{,\xi})$. My symbolic calculation below contracts these slots in (1) for each sign and checks
$$
 F=1-2\alpha W-2\beta X,\quad
 \rho=3X-3\beta X^2+\alpha(3YW-6HW_{,\xi}),\quad
 N=-2YF+2\alpha(W_{,\xi\xi}-HW_{,\xi}).
$$
The normal entry is $\rho$, the slice multiplier $-ep$. The identity $X_{,\xi}=2HY$ gives $\rho_{,\xi}+3HN=0$ without division. Slice symmetry and geodesic normal give zero tangential divergence. Use Bianchi for the total. Independently, in rate-one variables I get
$$h_Q/2=H_{,\xi\xi\xi}+3HH_{,\xi\xi}+6H_{,\xi}^2+2U(H^2-H_{,\xi}-U).$$
This last formula, not the paper's recurrence for $W$, generates the mixed polynomials.

For the general rank condition, mixed Ricci has scalar part $2\mu+\operatorname{scal}/6$; the remainder squares to itself times its trace, even if nilpotent. This gives $H^{(3)}_{kk}=-4\mu R_{kk}$. Two rank-one remainders cannot differ by a nonzero metric multiple. Three have a common nonzero kernel vector after frame identification. A Euclidean unit vector there bounds centered second differences by those of the smooth matrix; the two-point estimate gives continuity. The resulting semiconvex and semiconcave bounds imply local $C^{1,1}$ without differentiable factors. In (3), writing $v_f=f'/F$ gives $R_{kk}=v_f'+(FS_{{\rm cl},kk}+f'F')/F^2$ with a **plus** sign. A negative compact screen index would give an endpoint-fixed timelike variation: the complementary null second field contributes minus the mean-subtracted integrand, leaving the strictly negative mean. On weighted ramps the completed-square cost is at most $(2\omega_b^2+\omega_b)/L_b^2$, zero on gaps and at most $6/L_b$ integrated. Polarization forces $\mathcal K=0$; in the relaxed test $v_f'\le-\omega_b v_f^2$ and reciprocal integration in either direction forces zero. No claim about a hypersurface follows.

**Charts and extensions.** The hemisphere map has $\cos\eta+Z_0>0$. The wall's polar sector flattens the designated line to $y_{\rm rad}\cos\eta=1$, $y_{\rm rad}\sin\eta=\tau$ with $y_{\rm rad}=e^\omega$. In both, $d\ell=b^2d\eta=b\,d\xi$ has infinite mass at each end. On the full round geometry each segment realizes distance $|\Delta\eta|<\pi$. On the unwrapped global wall fiber the optical embedding $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$ gives the same bound on the central segments. Strict integrated speed rules out even absolutely continuous timelike shortcuts. The absolute integral is at most $2L\|Y\|_\infty$; $v_{,\eta}=-H$, $Hv\to0$ give the signed value $-2\int(v_{,\eta}+v\tan\eta)^2d\eta<0$ since a nonzero cosine cannot vanish at the short ends.

Other rays reach the omitted equator or Poincaré horizon ($\int_1^\infty dy_{\rm rad}/y_{\rm rad}^2<\infty$); diamonds escape toward the equator or **zero** Poincaré radius. Neither chart is complete, inextendible or globally hyperbolic. The filled sphere has Cauchy slices by the spatial speed bound. Conserved scaled spatial momentum and the warp floor bound velocities on finite affine intervals. On the wall, in fiber parameter $d\sigma=d\ell/b^2$ the quadric geodesic solves a global linear equation with its constant signed norm, lifting to the cover; both the normal speed and $d\sigma/d\ell$ are bounded. Both extensions are all-geodesic complete and exclude connected same-dimensional $C^2$ extensions by a convex normal neighborhood at a boundary point. [14] gives continuous inextendibility for the round case. A center diamond of duration four on the wall escapes to $\chi=\pi/2$; continuous inextendibility there remains unchecked.

**Half-floor.** Full round slices and a line force $L\le\pi$. With all cosmic time, $\alpha<0$, $C_\star>0$, $F\ge1/2$, strict $C_\star X>1/2$ propagates in the expanding orientation by $2|\alpha|Y\ge C_\star X-1/2$, eventually giving Riccati blowup. Thus $C_\star\sup X\le1/2$. Bounded $v_{,\eta}$ gives zero end limits by infinite time. Apply the arcsine Lipschitz bound from the nearer end to obtain $v^2\sec^2\eta\le\sup X$ and $C_\star\Xi\le3$. Differentiating the cubic bracket with the minus sign gives $XY-\Xi(v_{,\eta}+v\tan\eta)^2/3$. Now **global residual NEC** gives $\mathscr L'\ge4|\alpha|Y^2$. A negative value forces $(Y/v^4)'\gtrsim v^{-6}$ toward the left. Integrating just the next interval of length $v/(2\sqrt{\sup X})$, on which $v$ grows by at most half its initial value, contradicts the lower bound on $Y$. Reflection excludes positive values, leaving only the cosine. No inference below the floor from this proof.

**Scales.** I obtained 420, 198, 258 strict comparisons in Table 2, and separately checked the raw lower levels $4978.757,689885673,45612791422.8267$. Affinity at fixed $x$, not fixed physical time, gives $\rho/c^2\ge3(1-B)\ge1.9446$, $\rho\ge N\ge c^2 z/200$ (bridge $/500$), $2\rho-N\ge3c^2$. No absolute density floor under rescaling. Use $\mathcal B=\sup\max(|\alpha\operatorname{scal}|,\max_i|\beta\lambda_i|)$ on mixed Ricci eigenvalues and $D_i=|\beta|^{i/2}\|\partial_\xi^iY\|_\infty/\|Y\|_\infty$ in the adapted frame (zero for identically zero input). Memberwise bounds, not sampled extrema:

| Family | $\inf F$ | $\sup 2\beta X$ (round sign) | $\mathcal B$ | $D_1,D_2$ |
|---|---|---|---|---|
| 10–28 | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40],(3.86,4.28]$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33],(3.76,4.15]$ |
| Varying | $u(9/5+57u/4)$ | at least $2B$ | at least $3B$ | $>26\sqrt B/11,>108B/11$ |
| 667 explicit ten | $>.02$, below $.037$ | not optimized | $>2.08$ | $>1.31,>4.005$ |
| 667 weak ten | $(.02301265602,.04617307995)$ | not optimized | $>2.065$ | $>1.29,>3.94$ |
| 667 matter-zero segment | $>1/500$, below $.044$ | not optimized | $>2.05$ | $>1.29,>3.93$ |

The **normal** eigenvalue at the waist and derivative probes at $\tanh(c\xi)=.26,0$ suffice on the fixed recipes. The varying divided gap has minimum control $4960602824518294153646926749/3276800000000000000000000000>3/2$. Hence its floor is approached, not reached, and $r\inf F\to.9$. Inserting $499/[1000(r-2)]$ in the floor polynomial brackets the inclusive $1/500$ cutoff between 455.016 and 455.017. None of these families passes either joint test $(.1,.1,.01)$ or $(9/11,.1,.1)$, also after reversal. The local turn threshold $\max(3,r)/[2(r-1)]$ for $r>1$ follows by maximizing $1-F$ with normal slot nonnegative and the trace constraint. Equality requires zero normal slot; the limiting $N=\rho$ contact has $2\alpha H'''=5X/4$, a maximum, not a degenerate minimum where $H'''\ge0$.

## 3. Transfer, contacts and rate tests

**Allocations.** At fixed geometry the residual null coefficient divided by $c^2$ is $-2\bar Y-u h_Q+B j_Q$. The compensation's is $-\Delta h_Q$; at ten with $p_q=9/31$ it is $59/31$ times the original residual box piece, not minus that piece. A matched transfer leaves $\mathcal M$ fixed. Integrating the Hessian gives an endpoint difference of $\dot W/a$, so in units $\pi c^2$ the total, field and matter integrals are $-2m_Y$, $4B(p_qm_{WY}-m_{XY})$, $-2m_Y+4\Delta m_{WY}$. The cubic primitive gives $m_{XY}\ge0$, and $m_{WY}-2m_{XY}$ integrates $\bar Y^2>0$ in the sense of a strictly positive integral. Residual positivity on an open interval ensures the matter zero precedes the field zero even at weak contacts.

**Residual ceiling versus model onset.** Subtraction changes $(\rho,N)$ by $-(1,4/3)C_r/a^4$. Since $\rho\ge N$, NEC suffices for DEC here. The ceiling is $3\inf a^4N/4$. The ten ppm floors in my output are **endpoint** values, not a global maximum. The normalized envelope is concave in $w_{\rm mix}=\theta B_1/B$; absolute capacity uses $\theta$. On 760, a positive test at $.738137691947$ and the decreasing waist and increasing $.10562681$ probes bracket the peak as printed. The $8876$ exclusions force just the center and the isolated interior minimum to compete. For squared velocity $n_*$ at a nondegenerate zero, unforced KG implies $n_*'''/n_*''=-9H$, so $(a^4N)'''/(a^4N)''=3H$. Applying $2\sqrt x z\partial_x$ gives the $-30xzq_x$ term of the loaded turn test. Its strict sign excludes this interior contact; the center case instead permits odd velocity and inversion in time squared. Therefore the optimal fraction is approached but not attained with that scalar, allowing its potential to vary. At one unit the action-independent arithmetic gives 162248 copies and the left-open, right-closed scalar interval, not the closed energy interval. The potential Hessian at fixed limiting $x$ has the negative pole $-\ddot n_*/(2n_*)$ with other terms bounded. A separate smooth turn is not convergence on a common compact field range. Finite disjoint translations and cutoffs do give a potential chosen after the profiles.

For the enlarged model the waist-null objective gives $0.4720164\ldots$ through $0.6415976\ldots$ on the five recipes, distinct from that ceiling. More generally the field is loaded by $(1,4/3)\delta_r J_a$ in density and null sum. Therefore **both** required bounds are
$$\delta_r\ge\max(0,\tfrac34\sup(-n_a/J_a)),\qquad \delta_r\ge\tfrac32\sup[(n_a-2d_a)/J_a].$$
The first defines $\delta_N$, the combined bound $\delta_D$. Equality is allowed. On exact profiles, outward expansion and conservation make NEC sufficient for WEC since the density tends to 3. SEC fails there. If $\bar Y=y_e z+O(z^2)$, then $\bar X=1-y_e z+O(z^2)$ and $h_Q=-4y_e z+O(z^2)$, so finiteness requires and suffices that $(1+p_q)y_e\le0$: the remaining objective is bounded above even at cancellation. On the hull $q+4q_x<0$ at one, giving $a_q\le\beta$; §6.1 reverses this to $a_q\ge\beta$. At $p_q=-1$ on §6.1 my divided tests give normalized minima $1,1,.83795789\ldots,.88393463\ldots$. The supremum is only an end limit, about $15.69\beta$ at $u=37/2000$; $c^2 C_r$ scales as $u$, not the residual's $u^2$. The same endpoint at $p_q=-1000,\delta_r=6000$ passes NEC but gives pressure margin $-6.73353\ldots$ at $.865$.

**Five-pair hull.** Mix the pairs at common rate, not the signed tensors. The reweighted mean $q/K$ preserves $L<\pi$, not $F$ or residual NEC. Write $[v]=h(x_1)v(x_2)-h(x_2)v(x_1)$. The deficits multiplied by $C$ are $a_qc^2 h+Bj-4\ell_Q R_d/3$ and $y-Ah-Bj+4\ell_D R_d/3$. When $h_1>0>h_2$, cancel separately with positive weights. Thus field NEC needs $\ell_Q/B\ge3[j]/(4[R_d])$; both tests require $\ell_Q-\ell_D\ge3[y]/(4[R_d])$; unloaded residual NEC needs $B\ge[y]/[j]$. My exact coefficient ratios reproduce all three rows 918–920. Different probes give the best displayed bounds $.08347115,.01998343,.19868788$; the second is absolute, not a fraction of $B$. These are necessary tests, not optimizers in the weights. They include 667 even though its coefficient segments are separate.

Set $D_0+p_q D_1^{\rm pr}=C(2d_a-n_a)$. Nonnegative slope and positive $3D_0-2D_1^{\rm pr}$ controls cover $p_q\ge-2/3$. On $[-1,-2/3]$ substitute the radiation lower bound at $.95$ **before** testing the weight coefficients. I find all 4845 unsplit at $-2/3$ and 4638/198/9 passing in one/two/three leaves at $-1$. Affinity gives $\delta_D=\delta_N$ across the hull, not on §6.1. For unshifted lists the objective $3(j-p_q h)/(4R_d)$ gives the exact three minima printed in my output, for pure vectors on 615, pure vectors on 821, and pure scalars on 821 respectively. Only the winning pure monomial vanishes. In the $+12$ case I checked the waist down to $-1/3$ then $.05$ down to $-1$; a universal waist slope would be false. Dividing the winning slack by $xz$ or $z^3$ proves attainment. The Laurent coefficients $a_z,b_z$ in the output give a unique small positive maximizer $z\sim\sqrt{b_z\epsilon_q/a_z}$: the exterior gap excludes other regions and the scaled derivative is strictly decreasing near zero. At that probe the other 494 divided coefficients stay positive since $\epsilon_q/z\to0$. This justifies minimizing over shapes without interchanging extrema; the cost loss is $625.709688\ldots\sqrt{\epsilon_q}+O(\epsilon_q)$.

**667.** My separate inverse-cube series uses integer $5q$ and center 3500, relative deviation at most $1/2$, 144 terms and exact arcsine moments. It gives the §6.7 bracket on $\Delta_*$ and opposite matter integrals $-.00012772046,+.00012848892$ rounded; neither total nor assigned field alone switches. On the zero locus $B=31(u+\Delta_*)/9$, the stationary numerator has degree 99, 23 negative then 77 positive controls on the last quarter. On the ten ray the counts are degree 98, 21 then 78. Single variation and endpoint signs isolate one minimum each, with negative slope of the affine null test there. The first three quarters and lower contact pass separately. At a binding point the fixed-ratio affine intercept is nonzero; two strict signs require an interior zero, and compact interior slack suffices. This gives the open ratio window near $(9.81324,10.34848)$, not a universal ratio interval. Both weak segments have zero radiation budget at both ends. Both upper double contacts fail the unloaded turn test ($-42xzq_x$); only the lower endpoint in each permits the odd velocity. The lower-ten Hessian residue is $-.01532599470\ldots$. I reproduce the weak ten extrema of $\inf F$ inside $(.04617307994,.04617307995)$ and $(.02301265602,.02301265603)$ respectively. The explicit interval is strictly smaller; the $.515$ Maxwell gravity floor does not extend to the upper weak rate.

## 4. Constrained dynamics and weights

Strict $N>0$ permits $\varphi_{,\xi}=\sqrt N$, $V=-e(\rho-N/2)$; conservation yields KG. Inverting the odd field expansion in $\sqrt z$ gives finite ends, even potential and $V_{,\varphi\varphi}\to-2ec^2$. On the closed branch the null equation solves for $H'''$ with coefficient $2\alpha$ even at a turn. The density constraint derivative is $-3H(N-\dot\varphi^2)$, and the constraint on either outward tail solves for $\ddot H$ with coefficient $-6\alpha H$. There is no independent radiation mode. The linearized scalar roots are $-1,-2$; with $w_c=\delta U/c^2$ and $h_c=\delta H/c$, $w_c'=-2w_c$ and $(\partial_{s_e}^2+3\partial_{s_e}+g_H)(h_c+w_c/2)=0$. Two outward sinks for the strict fixed cases, a compact undivided middle and the remaining conformal-width bound $2\sqrt{U_{\rm entry}}/c$ preserve the short strip, potential and coupling margins, scalar DEC and negative total integral. On §6.1, $g_H=-11/5+57u/4<0$. After factoring out the growing exponential, a simple zero mode and stable complement remain; the integrable orbit error started sufficiently late cannot destroy the initial unit projection. This supplies one constrained linearized solution, not an instability theorem for general quantum matter.

On the strict fixed cases $g_H=(1-2B)/u>9/4$. The repeated $-2$ is semisimple; the only quadratic resonance would be slow scalar squared into a $-2$ component. The curvature equation contains curvature as a factor; for KG see M1. No cubic resonance is possible. After degrees two and three are removed the order-four remainder and its data derivative along the flow are $O(e^{-4b_e s_e})$, $3/4<b_e<1$, by the local flow and variational estimates. The inverse propagator costs at most $e^{2s_e}$ up to a constant, so the asymptotic coordinate map is $C^1$ with derivative identity at zero. A componentwise tail integral first bounds the error by $O(t_e^{4b_e})$, then $O(t_e^4)$ after using the resulting $O(t_e)$ decay; the smooth equation gives the differentiated estimates. Positive curvature at finite entry stays open. This justifies codimension two at **one** end only.

With a nonzero oscillatory pair, $\bar Y$ has both signs at order $t_e^{3/2}$. Since $u h_Q=(-2+4B\bar X)\bar Y-\bar N$, the leading field term is $-(2g_Hp_q+4)\bar Y$, irreparable by $O(t_e^4)$ radiation except at $p_q=-2/g_H$. There $n_a=2[\bar N-2(\bar X-1)\bar Y]/(1-2B)$: the slow scalar square is positive at order two and the product order three. Compactness between two positive tails then permits finite DEC repair. This is an algebraic reassignment after solving, not an evolution with an added source. The strict finite-time opposite-slope probes still rule out a matched repair.

Without oscillations $\varphi-\varphi_e=A_s t_e+D_s t_e^2+O(t_e^3)$ with $A_s\ne0$. From $\bar X'=2\bar H\bar Y$, the $j$th coefficient of $\bar W$ is $(1-4/j)$ times that of $\bar Y$ at orders two and three. Thus $[t_e^j]h_Q$ is respectively $-4Y_{e,2},0$, giving $Y_{e,2}=-A_s^2/[2u(g_H-2)]$, $Y_{e,3}=-2A_sD_s/(ug_H)$. Finite repair requires $p_q>-1$ or $p_q=-1$ with $A_sD_s\ge0$; at double cancellation $J_a\sim U_2^2 t_e^4$ controls the remainder. Exact profiles have $D_s=0$. For $A_sD_s<0$ put $b_s=-8A_sD_s/(ug_H)$, $q_s=-4Y_{e,2}$. At $p_q=-1+\epsilon_q$, completing the square in $1/t_e$ for $(b_s/t_e-q_s\epsilon_q/t_e^2)/U_2^2$ gives $3b_s^2/(16q_sU_2^2\epsilon_q)+O(1)$ for both costs. The error is uniform by affinity; the pressure objective has a negative tail. This is not a two-end cost if the other end fails.

At ten I get $18.84752<g_H<19.79081$. The $+12$ minimum box/Euler ratio $6/31$ exceeds $2/g_H$. With $-18$, writing list counts in scalar units as $A_{\rm list},E_{\rm list}$, the exception requires $u=A_{\rm list}/(2E_{\rm list}+20A_{\rm list})$. At $E_{\rm list}\le89$ one vector is required, more cannot fit; a Majorana reduces the maximum box sum to six, and 26 scalars or fewer with no spinor give at most $8/88$. Thus 27 scalars plus one vector at $9/358$ minimize Euler weight. At most five species with a vector give at most six box units, whereas five Diracs and a vector work at $2/79$. Both are strict interior rates; compensations are $-17.9,-23.7$ units.

**Weighted sign and Appendix B.** From $\mathcal M_{kk}=f_gR_{kk}-f_g''$, the integrated Hessian gives $-\int\tau_g(\omega_g/f_g)(f_g')^2$. The strip square with $\psi_g^2=f_g\omega_g$ restores $2\int(\psi_g')^2$, leaving $(1-\tau_g)^2/2-\tau_g$. Thus slopes $[2-\sqrt3,2+\sqrt3]$ give a strict negative sign on the short strips, only nonpositive on general lines by the compact screen ramps (squared derivative cost $2/a_b$). Smoothness near the **closed** range controls boundary terms; the pole produces $-z^{1/2-s_g}|dz|$, logarithmic at $3/2$. Inverse-square weighting follows only under the stated hypothetical stress transformation. No conclusion at slope zero.

In B the flat box reduces to the transverse second derivative; scalar curvature is $-6\Omega^{-3}\Omega_{,X_bX_b}$. The Gaussian difference has zero half-integral, bounded second derivative between $-1/(m_b-1)$ and 1 and absolute first moment bounded by $(1+m_b)/(2k_b^2(1-1/m_b))$. Choose width ratio first, frequency second, preserving both floors. The unchanged cones give global hyperbolicity and line achronality. Bounded $\partial\log\Omega$ bounds the derivative of covariant momentum by a constant times the absolute signed speed squared; bounded inverse metric controls velocities on finite intervals. Completeness and [14] apply. On the axis $d\ell=P_b^2d\xi_b$, so $R_{kk}=-2P_{b,\xi_b\xi_b}/P_b^5+4P_{b,\xi_b}^2/P_b^6=-2P_b''/P_b$ in affine primes. Integration attains the bound, including equality at endpoint powers. Outside the slope interval choose a nonconstant excursion entirely in a region of positive bracket.

In the cosine variant the null remainder annihilates the transverse projector and squares to zero. This gives $H^{(3)}_{kk}=-\operatorname{scal}\,R_{kk}/3$. The residual's $B_b''$ terms cancel, leaving $2\gamma_b(1-\gamma_b)(B_b')^2/B_b$. The assigned field is $-(1+2\gamma_b)B_b''$, with zero integral. At the bump maximum and $z_b^*=1-\cos(k_bX_b)$, linearized Ricci contributes $-2(\gamma_b+z_b^*/(6\kappa_b k_b^2))B_{b,\xi_b\xi_b}$; the Hessian adds $2\gamma_b(1-z_b^*)B_{b,\xi_b\xi_b}$. The remainder is $O(\epsilon^2 z_b^*)$ by even pairing and exact axial vanishing there. The negative transverse sign persists arbitrarily close to the axis. No NEC tube, rank restriction or cosmological sharpness follows.

## 5. Separate journal audit — not in v11

**R12v11E1 / A03h.25–26, A03l.41.** The seven determinant rows in §9 use abscissas in hundredths. Columns after the pair are the floors in trillionths of $[y]/[C],[j]/[C],[y]/[j],3[y]/(4[R_d]),3[j]/(4[R_d])$, minimized coefficientwise **after** convolution. All four determinant columns are strictly positive in all 4845 entries. If $h(0)>0$, the last four rows independently give the proposed matter deficit $>.06424$, field deficit $>.26921B$, fraction $>.10546759$ and absolute gap $>.02446278$. The waist itself does **not** have universally positive response. If $h(0)\le0$, average $.01$ against zero, or use zero alone at equality. At both points I tested $y/C>.54$, $j/C>1.63$, $3y/(4R_d)>.103$, $3j/(4R_d)>.55$. With $s_x=C_{615}(x)/C_{615}(0)$ the coefficients of $y-.202j+.05s_xh(0)-.236C$ are positive there. Since the added term is nonpositive on this branch, cancellation forces $B>.202$ under unloaded residual NEC. No sign assumption for $A$ is needed. “No 667” in the journal should not be read as excluding the **shape**: the algebra includes that point in the hull, not an optimization over its rate intervals.

**R12v11E2 / A03o.4–6.** On pure 615 define $U_*= [y]/(xz)$ and $V_*=[j]/(xz)$ from probes $0,x$. The degrees are 56,56; $T_*=U_*'V_*-U_*V_*'$ has degree 97. I isolated the maximum by 152 bisections starting from $[.36,.37]$ after checking $V_*>0$, $T_*'<0$ there. My lower endpoint times $10^{45}$ floored ends in 573, inside the journal bracket. Opposite Bernstein signs for $U_*-BV_*$ at the two rational bounds give
$$.20137422030705832855<B_*<.20137422030705832856.$$

**Independent enclosure of the other shapes.** Use original integers with exact waist entries. Truncate the lower root abscissa down to 40 places and floor the second columns in units of $10^6$ (i.e. $10^{-18}$ in the journal's scaled coefficients). The absolute derivative coefficient sums times $2\cdot10^{-40}$ are each less than one such unit. Thus every entry has error less than two units; all second $h$ entries are negative. Put $E=2\sum_i(|h_i(0)|+|y_i(0)|+|j_i(0)|)$ over the weight powers. For a fixed output power each first power pairs with at most one second power. Hence each of $[y],[j]$ has error at most $E$ in these units. I obtained $\min[j]/E>10^{10}$, and, excluding solely the pure 615 power,
$$\min(5000[y]-1007[j])/(6007E)>48\,000\,000.$$
These are margins of the computed integers before enclosures. Therefore every other power has ratio above $.2014$, the pure one equals $B_*$ at the actual root. Together with the nonpositive-waist case this proves unique shape, including faces. Equality of the positive average forces both residual contacts to vanish, fixing $A_*=(y(0)-B_*j(0))/h(0)$.

**Attainment and scalar test.** For $Z=B V_*-U_*$, the cleared sum is exactly $xzZ/h(0)$. I checked $Z$ positive outside $[.36,.37]$, $Z''>0$ on it, and the cleared density minus null sum greater than $.00161\cdot10^{24}$ at both parameter bounds. At the true double zero this yields residual DEC. I get $A_*\simeq-.00912831093$, $-B_*/A_*\simeq22.06040$, $F(1/4)\simeq-.01731074$. With $Z=Z'=0$ the turn numerator reduces to
$$2xzqZ'''+[(9-12x)q-42xzq_x]Z''.$$
Its controls are strictly positive on that interval. Each canonical velocity must vanish there, and summing differentiated KG at contact gives the same compatibility test even for a finite collection. Interpolation to the strict 615 endpoint $(-.02212,.2212)$ gives positive divided null sum and permits the monotone reconstruction, with variable potential. Thus this residual-only minimum becomes a **nonattained infimum** for the prescribed scalar. It is neither a maximum ratio nor an admissible positive-coupling example.

**R12v11E3 · additional check outside both texts.** The failure of $F$ here has a finite quantitative consequence. Require only unloaded residual NEC and $F(1/4)\ge0$. For $h(0)\le0$, at $.01$ every coefficient of $y-.210j+.05s_x h(0)$ is positive; $h(.01)>0$ does not alone bound an arbitrary $A$, so use the earlier two-point argument also at zero. At zero I tested all coefficients of $y-.210j+.05h(0)$ directly (supplement to §9). Thus cancellation excludes $B\le.210$ on this branch.

For $h(0)>0$, let subscript $a$ mean $1/4$, subscript 0 the waist. $W_{c,a}$ is coefficientwise positive. Eliminating $A$ between the waist and $2A W_{c,a}+2B X_{c,a}\le C_a$ gives
$$M_0=2y_0 W_{c,a}-h_0 C_a\le B(2j_0 W_{c,a}-2h_0X_{c,a})=B M_1.$$
Also $V_0=[y]\le B[j]=BV_1$ at $0,.37$. Both denominators have positive coefficients. Denote the pure 615 coefficient by subscript $\bullet$. Form $10 V_{1,\bullet}M_i+12 M_{1,\bullet}V_i$ for $i=0,1$; scaling any entire probe column row by a positive factor does not affect the ratio. The least coefficient ratio floored to twelve places is $.204281904661$, proving **$B>.20428190$**. This is a necessary hull bound, not a proposed sharp minimum or a result on perturbed or varying profiles.

## 6. Physical dictionary and tensor tests

With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, multiply physical stress by $8\pi G_N$. The traces $-6\Box\operatorname{scal}$ and $E_4/2$ give $\alpha\Box\operatorname{scal}-\beta E_4/2$. In $\ell_P^2/(360\pi)$ units the pairs for real scalar, Majorana, Dirac and vector are $(1,1),(3,11/2),(6,11),(-18,62)$ or $(12,62)$ for the vector. Inverse-metric variation of the full square term gives $-H^{(1)}$ per coefficient and volume. Thus $\alpha=a_q-96\pi G_N\lambda_g$; count it once. Twelve scalars plus one vector give $(-6,74)$ or $(24,74)$; $+1/(1152\pi^2)$ in the full action subtracts 30 units. At $37/3$, $u=2044287/98150000$, $c^2\ell_P^2=60\pi u$, $a(0)/\ell_P\simeq.3432$. Replication reduces Planck curvature inversely with count, not the dimensionless tests. Free lists do not give the mirror's sign. On 680 and 615 at ten one vector gives $c\ell_P\simeq2.191,2.009$, $\lambda_g=-59/(172800\pi^2)$. One pure scalar substitution costs 80 box units, the least unrestricted fixed-weight substitution costs 55 (five Diracs and seven scalars). Dividing by the gaps in §§6.6–7 gives first counts 245/631 and 169/434 respectively; without divisibility by 62 the first **Euler weights** are 249/683. These are compensation comparisons, not occupation changes.

The cylinder already has coefficient $3(\alpha+\beta)$: 6, $51/2$, 132 or 222 in these units for scalar, Majorana and the two vector prescriptions. The difference of 90 is local. At fixed trace isotropic conserved differences scale as $a^{-4}$. In [19] choose per-scalar $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$, **or** leave it zero and use $\lambda_g=n_s(1+1/r)/(34560\pi^2)$ with $n_s$ scalars. Only the former assigns the net law to the field. The frequency-one constant harmonic gives increment $\cos(\eta-\eta')/(2\pi^2 a(\eta)a(\eta'))$ in one copy. The improved kinetic square and spatial-curvature term give equal contributions; physical density increment $1/(2\pi^2a^4)$ gives $C_r=4G_N/\pi$, hence $1440/n_s$ of $\beta$. At 162248 and weight $.7381$, $c\ell_P\simeq.04616$, $R(0)\ell_P^2\simeq.04918$. This is conditional on the specified full-strip reference and subtraction, not a new pure quasifree reference, independent hemisphere dynamics or a vector state.

**Global NEC/WEC/DEC/SEC** in order, 0 = fails somewhere, ? = not established. A negative null contraction excludes all four by continuity. $T^Q_{kk}\le G_{kk}<0$ with residual NEC compares that contraction only.

| Tensor and domain | Bits; reason |
|---|---|
| Round residual including weak 667, or realized scalar | 1110; $\rho\ge N$, negative tail active mass |
| Mirror residual or realized scalar | 1001; density $p$, pressures $(\rho,-p,-p)$, SEC uses $N,\rho-p$ |
| Either warp total, model and either nonzero signed piece | 0000 each; negative integral, residual NEC, sign-changing responses |
| Positive radiation alone; zero tensor | 1111 each |
| Transferred residual through / above capacity | 1110 / 0000; a scalar need not exist at equality |
| Enlarged net model on five rows and 667 below / from onset | 0000 / 1110. On §6.1 always 0000 for finite radiation |
| Unloaded field, matched sum at any transfer, nonzero compensation | 0000 each; probe obstruction, changing box response |
| Field below NEC onset / from it up to DEC onset exclusive / from finite DEC onset | 0000 / 1100 / 1110; middle empty on hull |
| Untested hull residual / at a successful matched field load | ???? / 0000. Unloaded hull total, assigned and net model 0000 each |
| Small strict constrained perturbations | Residual 1110, total, net model, unloaded field, sum and nonzero difference 0000. Successful DEC-loaded field 1110, matched residual 0000. No general perturbed equality of onsets inferred |
| Closed de Sitter comparison | Total and model 1110; residual positive, zero or negative vacuum gives 1110, 1111 or 1001 |
| Appendix B first excursion | Total and sum 0000 by the two integral signs; residual, model, field, compensation ???? separately without more assumptions |
| B cosine variant | Total, residual, model, field, sum and compensation each 0000 by transverse sign, averaged tests and changing second derivative |
| Independent state, omitted corrections or boundary stress | ???? |

## 7. Public evidence, chronology and primary texts

I fetched all 48 inputs of the [pinned public tree](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs), including the 27 split files, and compared byte hashes with **both** `SHA256SUMS` and `receipts.json`. I used only read-only status on the three named projects; locks intact, all six records accepted with exit zero and matching source hashes. No compiler or comparator was run. Each directory below links the actual challenge, Main and records; hashes are Challenge, Main, receipt in that order.

* [wide](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/Challenge.lean) · [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/src/Main.lean) · [config](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/comparator.json) · [manifest](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/lake-manifest.json) · [sums](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/SHA256SUMS) · [receipts 120/121](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/receipts.json)
  ```text
  27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b
  8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b
  0d4e740ee2e9a89547647a5407318d85dd2b21c2335d0b932059b3b54b4660ab
  ```
* [static-wide](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/Challenge.lean) · [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/src/Main.lean) · [config](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/comparator.json) · [manifest](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/lake-manifest.json) · [sums](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/SHA256SUMS) · [receipts 123/128](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/receipts.json)
  ```text
  94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71
  b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816
  5a658f44cf10c199efa8730380a3830780f986e51f60facee5693b9ad3b593e0
  ```
* [wide2](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/Challenge.lean) · [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Main.lean) · [config](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/comparator.json) · [manifest](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/lake-manifest.json) · [sums](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/SHA256SUMS) · [receipts 155/161](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/receipts.json)
  ```text
  0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11
  4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86
  f30924c65517d99ba4c7b3c56c87f0756a620ec6947518f84027b235cc0b38c5
  ```

`Challenge` vs `Main`, one `MasterConjecture.effective_coupling_` target with the respective suffix `wide`, `static_wide`, `wide2`; nanoda on, permitted `Classical.choice`, `Quot.sound`, `propext`. Plain reports nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. `leanprover/lean4:v4.35.0`. Resolved package revisions agree across all three, not necessarily identical manifest bytes:

```text
mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679
plausible dfa4f38190d07c37e315953e08b90fe2d95b3c24
LeanSearchClient d6b4c7be5be75ec4917c873ac50c756dc1436372
importGraph a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
proofwidgets df72b022e558978a1c50264cfc4d7fec86fa8e04
aesop 4a174c490d8707121c4a9290800489f105d85e07
Qq dce0ad79c486cb1fb504af04f953c3466b0c6db8
batteries 66e469188fe07963e5cf666c7d4433f45b8131c5
Cli c24fe6078c630e89b489bffe59b3e20ac30d12c8
```

Lake's requested Mathlib commit, resolved `rev` and export HEAD agree. `inputRev` is the tag `v4.35.0`; preserve the manifest warning caveat. Challenge lines 19–64, 103–134, 158–191, 199–237, 245–262 respectively implement the signed curvature law, all-real affine motion with nonzero null tangent and absolutely continuous timelike competitors, smooth chart with negative inverse time entry, all-component equation and total integrability, single conformal representation plus two conserved stresses with causal or null residual test, and rank-one formula. Ignore the multiplicity gloss. Shared definitions agree with Main or [W2Base1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base1.lean); static Challenge differs there only in a heading. The `sorry` marks a specification. Roots 274–278/8612, 273–276/8636 and 274–281/573 give closed WEC with both pointwise multipliers, WEC then NEC with null multiplier; mirror NEC with both then null alone; bridge both lists. Universal coefficient quantifiers precede the negations. Not formal DEC, mirror WEC failure, thresholds, dynamic stability, completeness of extensions or §6.1. Closed Main 4413,4475–77,5647–48 and W2Base3 291–93,1463–64: $y_i=\sinh\xi_i\prod_{j>i}\cosh\xi_j$ gives $1+|y|^2=\prod\cosh^2\xi_i$, hence the nested round pullback. Static Main 3051,3066–67,3882–83 uses the exponential radius.

**Order (December 2026 UTC).** 11th closed lock 23:51:59, proved 150 23:58:02, static lock 23:59; 12th closed 120 00:02:25, bridge lock 00:06:20, closed 121 00:13:21, static failed 152 00:22:26, proved 153 00:26:35, static 123/128 00:30:07/01:21:43, bridge failed 177 04:00:48, bridge 155/161 07:11:09/09:29:39. First two ledger root bodies hash to their Main files. Bridge ledger body has 8122 lines, `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`, not the 603-line accepted Main. The [Feff4 account](../anec/round2/feff4.md#L60-L63) `c7f13030acf1` reports a 300-second declaration audit timeout; the empty ledger list is not an audited no-axiom proof. Public [backfill](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-effective-coupling-wide2/receipts.json) `44f37203e593` has 155 only, [next](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/proofs/anec-effective-coupling-wide2/receipts.json) `f30924c65517` adds 161 with the same 34 inputs.

**[Public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/positive-coupling.md), independently fetched raw SHA-256 prefixes:**

[09bb91e9](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/positive-coupling.md) `385fd92010dd` → [fdf8f323](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/positive-coupling.md) `1a361122c5e2` → [1e9312c8](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research/papers/positive-coupling.md) `b53ff7464368` → [adfb82e9](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/adfb82e9ff147cb6365313f6ecfcebd077317653/research/papers/positive-coupling.md) `5cce6e00df28` → [eab1c140](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/eab1c1404f9e5146096d15b2dff5a7a9889064b9/research/papers/positive-coupling.md) `98cf6154de67` → [47f542b5](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/47f542b5936472302697d843e210745c5939722a/research/papers/positive-coupling.md) `61da4ee8d961` → [9865df7e](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/9865df7e8861ef06a5f0b32b9e6d41a6251be8c8/research/papers/positive-coupling.md) `be56af70e385` → [44bd2609](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/44bd26099894b88a2b0318a426ccbf10363cf4ce/research/papers/positive-coupling.md) `8434816b555f` → [782528a4](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/782528a42855c2e7e72e91f0e4a707d64f8c51e2/research/papers/positive-coupling.md) `171bab2beec6`. Initial `8d116a90` internal-only; backfill and proof pin contain `385fd920` and `1a361122`. This does not establish a complete contemporaneous edit history or a public v11. The [Feff3 note](../anec/round2/feff3.md#L27-L33) `565a8dbe4b4f` abbreviates the objective. The reported late 11 December degree-five continuation and 12 December 00:00:41 degree-seven continuation are distinct; raw solver versions, failed/restarted runs and full fitted vectors are internal-only, not replayable from the note. My checks use the integer profiles.

I retrieved synthesis [v8 §4.3](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md) `dc0da7d800c5` (positive $C_\star$ half-floor), [v9 1036–47](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/195652f24136149165b9e400955b2a03a3108381/research/papers/frw-anec-classification.md) `68c3dd8a1174` (unloaded hull), [v10 1080–97](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/70530f5f034e10a4570a34b3ba37b8c0a50705e2/research/papers/frw-anec-classification.md) `a7f81d166be3` (matched versus separate loads at $.01,.40$). Reverse references pin coupling v8, not v11. Its $C_Q$ in that argument is this paper's trial addition, not the enlarged-model onset.

**Primary passages inspected.** Numbers follow [v11](positive-coupling.md#references); PDF pages unless printed pages specified. These are comparisons at the indicated passages, not approval of other results. I used page images for ambiguous [17–18] displays.

1. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), pp. 2–3 Condition 1 and discussion: full self-consistent source and semiclassical validity, not just a residual inequality.
2. [Urban–Olum](https://arxiv.org/pdf/0910.5925v2), pp. 3–4 (2)–(3), 8 (37)–(42): affine powers plus anomaly, prescribed localized conformal deformation.
3. [Cesar e Silva–Shapiro](https://arxiv.org/pdf/2012.10554v2), pp. 4,6,8–9 (6)–(8), after (14), (27),(31)–(32): flat radiation-free quadratic with $M_P^2=1/G_N$, $\beta=-16\pi G_N b_{\rm CS}$, $\alpha=8\pi G_N c_{\rm CS}$.
4. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), pp. 9,14–15 (2.13a,b),(4.1)–(4.3): same first, opposite third tensor, $+12$ vector, radiation separate.
5. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2), pp. 4,6 (2.6), Theorem 3(b),(4.2): all-time positive regular scale, bounded invariants and finite integrals, positive spatial term; not the strict sign alone.
6. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2), p. 2 (2)–(4): normal sign, slice curvature and potential together, not an anomaly prescription.
7. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), pp. 5,8–11 (2.2),(3.1)–(3.9), §3.1 n.6: trace-free freedom, Majorana counts, $-18$, omitted AdS case in horizon argument.
8. [Barceló–Visser](https://arxiv.org/pdf/gr-qc/0003025v2), pp. 5–6 (2.8)–(2.11): boundary and internal-pole issues for a different scalar.
9. [Nakayama](https://arxiv.org/pdf/1211.4628v1), pp. 2,4–5 (2),(13),(16)–(18): flat slices and removed box coefficient, not our wall.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2), pp. 7,13,15–17 (2),(16),(18),(23)–(27), n.6: width plus $\pi$ versus doubling, no finite square term, exterior and junction.
11. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4), pp. 7–8,11 (2.3)–(2.9),(2.15)–(2.16) and following, (2.27)–(2.28): Dirac counts, both vector conventions, vacuum constant half their counterterm, closed cosine.
12. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), pp. 7,13–16 (2.3)–(2.4),(3.5)–(3.14): division by expansion at (3.8); expanding (3.12) gives minus versus the displayed plus in (3.14).
13. [Santos et al.](https://arxiv.org/pdf/0807.2443v2), pp. 2–3 (1)–(7): null Jordan form for zero Euler coefficient; opposite scalar-curvature convention and further focusing requirements.
14. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353), p. 1 Theorem 1: at least $C^2$, time-oriented, timelike complete and globally hyperbolic.
15. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf), printed p. 3730 §§V–VI: Taylor selection and genuine smallness.
16. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf), printed pp. 3314–15 (26)–(29), §V: flat vacuum perturbative constraint, not automatic for nonzero cosmological constant.
17. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf), printed pp. 1954–55 (3)–(10), 1957–58 (30)–(39): printed Friedmann brackets only give $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$. Static unit entries $-18,-6,3$ give second weight $-2\beta_S$, not $-6\beta_S$, after division. One curvature contraction leaves an extra Ricci square in the trace. Static $\Lambda=3$ meets (32)–(34) but fails the spatial equation by $2g_{ij}$. Mixed lapse power in (39) is $-3$. No general off-shell dictionary.
18. [Starobinskiĭ 1981](http://jetpletters.ru/ps/1520/article_23236.pdf), printed pp. 438–39 (1)–(4): $+---$, photon 62 and $-18$, nonlocal perturbative contributions.
19. [Kontou–Meda](https://arxiv.org/pdf/2612.37425v1), pp. 13,15–16,19,22 (59)–(63),(67),(69a),(79), Prop. 3.1 (92)–(93),(119)–(121): closed $C^4$ FLRW, sufficiently regular homogeneous isotropic massless conformal state, $I_{\rm KM}=-H^{(1)}$, same third tensor and reference convention.
20. [Sanders](https://arxiv.org/pdf/2007.14311v2), pp. 2,5–6 (6),(24), Theorem 3.1 (32)–(33): static cylinder, positive effective mass squared, improved stress.
21. [Fewster–Kontou](https://eprints.whiterose.ac.uk/id/eprint/155342/8/Fewster_2020_Class._Quantum_Grav._37_065010.pdf), PDF pp. 11–12 (22)–(25): boundary shape term and opposite screen kinetic sign; fix both ends here.
22. [Ling–Ohanyan–Woolgar](https://arxiv.org/pdf/2510.26675v1), p. 9 Theorem 3.1(i): positive finite excess, global weighted NEC and ordinary null completeness for the splitting comparison.
23. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2), pp. 4,20 Theorem 1.6(i), following paragraph and proof: weighted completeness enters the conformal step despite the printed finite-excess clause.
24. [van Holten](https://arxiv.org/pdf/1301.1174v2), pp. 19–20 (113)–(116): signed turn coordinate, not automatic cubic compatibility.
25. [Pinamonti](https://arxiv.org/pdf/0806.0803v2), pp. 6–8 Lemmas 2.1–2.4: microlocal condition on the conformal image, not the finite stress normalization.
26. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), printed p. 2695 lower item: beginning-time limit in (3.3), withdrawal of two finiteness assertions, not a general nonexistence criterion.
27. [Koksma–Prokopec](https://arxiv.org/pdf/0803.4000v2), pp. 3,6,13–14 (2),(24)–(26),(54)–(57): $\beta=-16\pi G_N b\prime$, $\alpha=8\pi G_N(b\prime\prime-2b\prime/3)$; (57) divided by $c^2$ equals $9/4-g_H$. Extra root (56a) is barotropic.
28. [Cesar e Silva–Bertini–Shapiro](https://arxiv.org/pdf/2608.09720v1), pp. 9–12 (31)–(37), §4.2.1: auxiliary initial data, even case and numerical evolution.
29. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1), p. 5 (3.1): reciprocal conformal factor, original affine tangent; rescale contraction by $P_b^{-4}$.
30. [Koksma](https://arxiv.org/html/0911.2997v1#S4.E19), §§II, IV (3),(7)–(9),(19)–(21), Fig. 2: flat constant-equation-of-state model, complex modes and underdamping; not the assigned-field cancellation or one-end repair cost.

**Unchecked originals:** direct journal requests for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339) returned 401/403; [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) returned HTML without the required equations. Neither [12], [18] nor [26] closes those gaps.

## 8. Inherited disposition ledger

“Met” is limited to the stated scope, not a certification of every supplemental decimal. R10–11, R13–19 and S01–02, S04–05, S08 remain with their respective manuscripts except for the comparisons below.

| ID | Decision on marker bytes |
|---|---|
| R12a, R2, S03c/.4, S10.6 | Met §§2,6: scheme, fields, units and trans-Planckian example. |
| R12b,d, S03d/.5 | Met §§2,7: reversed wall, curvature, boundary and junction differences [6,7,9,10]. |
| R12c, R12M1/R12-M1/A03-M1, S03.6; R12M1.1/R12-M1.1, A03n–n.6, R23v6E2/P4a | Met §2: rank, actual mixed base, regularity, product, screen and endpoint hypotheses. |
| R12e, R1, S10.4 | Partial §7: public targets, hashes, comparator and resolved pins checked. Manifest reconciliation and external clean replay outstanding. |
| R12e.1, .2 | Timeout disclosure and retrospective receipt change checked; missing split declaration audit and complete development history remain open. |
| S03a/.1, S03e.1, A03j.2, R23v6M2 | Met §§2,9: raw versus normalized levels, normal slot and 876 separate tests. |
| S03.2, R12-C7.3, R12-P8.3, R23v3E5/v4M1/v7E5 | Met §2: inclusive floor and all global assumptions. |
| S03b/.3, R5, R12P1/R12-P1/A03-P1, A03k/.1 | Met §§2,4,6: density in rate units, DEC and wall SEC; residual unless realized. |
| S03e/.7, A03f.1, A03v5-C4 search, R12-P6.4, R12v7M4 | Partial §7: rational witnesses reproducible, raw optimizer trail not independently replayable. |
| R3 analogue, S10b/.1, R23v4P3; R4,R6 analogues, A03i.3–6a, R23v5M3/P4 | Met §2 for both joint cuts, line versus chart, natural extensions and distinct inextendibility classes. |
| R12P2/R12-P2/A03-P2, A13b.6, R12-P8.2; R12v6P2, R23v6P4, A03h.6/.6a–d, S11b.4 | Conditional §§3,6: no duplicate Casimir term, reference-relative unit, gravity versus field placement. |
| R12-C7.1, A03h.1–5a, R23v3E2/E2a–d/E3 | Fractional optimum met §3. Absolute optimization uses a different weight; I did not re-isolate its last-place brackets. |
| R12-C7.2, R12-P8.1, A03h.5b–c/.7 | Met §3 only for homogeneous unforced smooth canonical matter. |
| R12-C7.4, S11b/.1 | Met for accessible [11,12,17]; journal gap open. |
| R12-C9.1, R12v6P3, A03h.8, A03j/.1, S01d | Met §6: signed pieces and contraction versus norm. |
| R12-C9.2, R12v6P1, A03l.9–10; R12-C9.3, R12v6P4 | Met §§3,6: compensation minus the change; distinguish rates, occupation, potential and field lists. |
| R12v6E1, R23v5P2/E6/v6P1, A03l.1–12 | Met for fixed-rate and assignment logic; historical alternate searches not premises. |
| R12v7M1–3, P1–3, E1–7 | M1 degree 99 not 113; M2 lower contact only; M3 relaxed test. P1 weighted multiplier; P2 conditional excitation; P3 limited primary comparisons. E1 local threshold; E2 ten ray; E3 list window; E4 upper turn; E5 slope test only, not stability; E6 three substitution questions; E7 field probes. Retain §§2–7, not a broad classification. |
| R12v8M1–4, R23v7E3/v8E2, A03m.4, A03k.2–3 | Met: reverse pins, actual minimum vs limiting maximum, singular potential vs finite gluing, distinct weak regimes. |
| R12v8P1–4, R23v7E6 | Met: separate masses, conditional inverse square, distinct mixed counts and scoped bibliography. |
| R12v8E1–5, A03l.22–34, A03o–o.3, R23v7E4 | E1 fixed moment logic retained; varying integrated series not independently recertified. E2 mixed ratios reproduced. E3 decline importing residual-only maximum-ratio optimizer. E4 separate two-probe minimax logic only; varying last-place optimization unchecked. E5 met within weight domains. |
| R12v9M1–3, A03l.13a–b/.39 | Met §§3–4: retire universal .045, separate weak contacts, closed-range weight. |
| R12v9P1–3, A03k.5–6/.5a | Met: constrained evolution, inclusive field thresholds, pole at $3/2$. Keep M1 clarification above. |
| R12v9E1–4, R23v9E1, A03h.9–15/.11a–b/.14a, A03l.35–40 | Met §§3–4: unrestricted converse, transverse failure, finite directions, scalar cost and hull gaps. |
| R7, S10a/.2, A03v5-C1, R12-P6.2/P8.4, R23v7P1; R9, S10c/.3/.10 | One classification and a technical companion for certificates, contacts, assignments and dynamics. No propulsion claim or separate catalog approval. |
| S10d/.7, S10e/.8, R12-P6.3, A03v5-C4 notation | Met: numerical regime, distinction between trials and matched transfer, coordinates, numbered references. |
| S11a/.1, S10.9 | Open for the originals listed in §7. |
| S11b.2/.2a–b, A03v5-C2, R12-P6.1; S11b.2c–f; S11b.3 | Printed comparisons met [15–17]; decline stronger lapse, clock, conserved tensor or full-action identification pending authoritative reconciliation; Jordan comparison met [13]. |
| S12a, S10.5; S12b; S12c, R8 | Independent correctness calculation below; require a separate physics report on the same bytes. Signed reduction and chronological locks supplied, missing evidence remains open. **Hold for human specialist review**, particularly state, subtraction, action and higher-order control. |

## 9. Runnable independent calculation

CPython 3.12.3, standard library, fresh isolated evaluation namespace. Reproduce by feeding the following Python block to `python3 -I -S -` on standard input, assertions enabled. No project import or numerical library. Main block SHA-256 `8a0cb50cbb5b23171e48ff50cae475982b52c9597aff4083f4d2b528db0c89d1` including final newline. The arithmetic uses the five pairs in Table 4 order, positive rate, unit round curvature, signed warp reduction above, full Euler allocation and constant box entries. Controls are Bernstein numerators before binomial normalization. `cuts` performs midpoint restriction on these numerators; integer packing is only used after bounding the factors ($<2^{200}$ and $<2^{400}$, with at most 495 products of either order, radix $2^{640}$). Exact comparisons use fractions or integers. Printed floating values illustrate signs or sizes; they do not certify decimal equalities. This is symbolic/rational evidence, **not Lean**.

```python
from fractions import Fraction as F
from math import comb, gcd
from collections import Counter
from functools import reduce
from itertools import zip_longest
R0=[(680,-820,485,-446,289,-129),(760,-558,223,-195,109,-57),
    (821,-388,101,-88,38,-24),(616,-1080,868,-980,1035,-1008,669,-235),
    (615,-1069,817,-890,898,-850,550,-194)]
def trim(t):
 while len(t)>1 and not t[-1]: t.pop()
 return t
def add(*a): return trim(list(map(sum,zip_longest(*a,fillvalue=0))))
def sc(p,c): return [c*v for v in p]
def mul(p,q):
 a=[0]*(len(p)+len(q)-1)
 for i,c in enumerate(p):
  if c:
   for j,v in enumerate(q): a[i+j]+=c*v
 return trim(a)
def der(p):return [i*t for i,t in enumerate(p) if i] or [0]
def at(p,x):
 y=0
 for c in reversed(p): y=x*y+c
 return y
def divz(p):
 t=[];v=0
 for c in p:v+=c;t.append(v)
 assert not t.pop();return trim(t)
def ctr(p,a=0,b=1,n=None):
 if n==None:n=len(p)-1
 assert n>=len(p)-1
 r=[0]
 for c in reversed(p):r=add([c],mul(r,[a,b-a]))
 return [sum(v*comb(n-j,i-j) for j,v in enumerate(r[:i+1])) for i in range(n+1)]
def leaves(p,a=0,b=1):
 if min(ctr(p,a,b))>0:return 1
 assert b-a>F(1,2**35)
 c=F(a+b,2);return leaves(p,a,c)+leaves(p,c,b)
# Weight powers use disjoint 5-bit digits, max degree 16.
class M(dict):
 def __add__(A,B):
  C=M(A)
  for k,p in B.items():C[k]=add(C[k],p) if k in C else p
  return C
 def __neg__(A):return -1*A
 def __sub__(A,B):return A+-B
 def __mul__(A,B):
  if not isinstance(B,M):return M({k:sc(p,B) for k,p in A.items()})
  C=M()
  for i,p in A.items():
   for j,q in B.items():
    v=mul(p,q);C[i+j]=add(C[i+j],v) if i+j in C else v
  return C
 __rmul__=__mul__
 def __pow__(A,n):return reduce(M.__mul__,[A]*n)
 def d(A):return M({k:der(p) for k,p in A.items()})
def cols(rows):
 K=M({1<<(5*i):[t[0]] for i,t in enumerate(rows)})
 q=M({1<<(5*i):[1000,*t[1:]] for i,t in enumerate(rows)})
 return jets(K,q)
def jets(K,q):
 x=M({0:[0,1]});z=M({0:[1,-1]});a=q-2*z*q.d()
 # First three derivatives of sqrt(x)*a/q: b/q^2, sqrt(x)*d/q^3, f/q^4
 b=z*(a*q+2*x*(a.d()*q-a*q.d()))
 d=2*z*(b.d()*q-2*b*q.d())
 f=z*(d*q+2*x*(d.d()*q-3*d*q.d()))
 k=K**2;v=k*q**2;l=z*q**4
 X=k*x*a**2+l;Y=k*b-l;W=2*X+Y
 h=2*k**2*(f+3*x*a*d+6*b**2)+4*l*(k*(x*a**2-b)-l)
 box=3*Y*W-6*x*a*(k**2*(d+4*a*b)-2*k*a*l)
 return h,2*v*Y,4*X*Y,v**2,l**2,6*X**2+4*X*Y,2*box-h,box,X*v,W*v,X**2
C=cols(R0); h,y,j,c,r,d0,d1,box,Xv,Wv,X2=C
keys=list(c); assert len(keys)==495
assert all(len(p)<=59 for col in C for p in col.values())
def pure(hull,k):return [a[k] for a in hull]
def key(i):return 8<<(5*i)
def point(a,b):
 pw=[a**i*b**(58-i) for i in range(59)]
 L=[{k:sum(v*u for v,u in zip(p,pw)) for k,p in A.items()} for A in C[:5]]
 g=reduce(gcd,(v for A in L for v in A.values()))
 return [{k:v//g for k,v in A.items()} for A in L]
def diffmul(a,b,c,d):
 s={};L=[(i,a[i],c[i]) for i in keys];R=[(i,b[i],d[i]) for i in keys]
 for i,u,v in L:
  for j,w,t in R:s[i+j]=s.get(i+j,0)+u*w-v*t
 return s
def floor(a,b,f=1,g=1):
 assert min(b.values())>0
 return min(10**12*f*a[i]//(g*b[i]) for i in a)
P0=point(0,1);P1=point(1,100);i5=key(4)
assert min(P1[0].values())>0 and min(P0[0].values())<0
for H,Y,J,C0,R in (P0,P1):
 assert min(F(Y[i],C0[i]) for i in keys)>F('.54')
 assert min(F(J[i],C0[i]) for i in keys)>F('1.63')
 assert min(F(3*Y[i],4*R[i]) for i in keys)>F('.103')
 assert min(F(3*J[i],4*R[i]) for i in keys)>F('.55')
 assert all((1000*Y[i]-202*J[i]-236*C0[i])*P0[3][i5]+50*C0[i5]*P0[0][i]>0 for i in keys)
for m,n in [(1,38),(1,39),(1,40),(0,37),(0,38),(0,39),(0,40)]:
 a=P1 if m else P0;b=point(n,100);assert max(b[0].values())<0
 Y,J,C0,R=[diffmul(a[0],b[i],a[i],b[0]) for i in range(1,5)]
 assert all(len(p)==4845 and min(p.values())>0 for p in [Y,J,C0,R])
 print('det',m,n,floor(Y,C0),floor(J,C0),floor(Y,J),floor(Y,R,3,4),floor(J,R,3,4))

# Sharp journal test; do not assume any optimizer or root digits.
def elim(p):
 k=i5;d=add(sc(p[k],h[k][0]),sc(h[k],-p[k][0]));assert d[0]==0
 return divz(d[1:])
U,V=elim(y),elim(j)
T=add(mul(der(U),V),sc(mul(U,der(V)),-1))
l,rgt=F(36,100),F(37,100)
assert min(ctr(V,l,rgt))>0 and max(ctr(der(T),l,rgt))<0
assert at(T,l)>0>at(T,rgt)
lo,hi=l,rgt
for _ in range(152):
 m=(lo+hi)/2
 if at(T,m)>0:lo=m
 else:hi=m
unit=10**20;bl=F((at(U,lo)*unit)//at(V,lo),unit);bh=bl+F(1,unit)
assert min(ctr(add(U,sc(V,-bl)),lo,hi))>0 and max(ctr(add(U,sc(V,-bh)),lo,hi))<0
print('degrees',*(len(p)-1 for p in (U,V,T)),'x/B floors',lo*10**45//1,bl*unit//1)
# Enclose each entry directly by absolute polynomial derivative bounds.
# Original integer normalization; truncate to multiples 10^(-18) after /10^24.
scale=10**6;grid=10**40;a=lo*grid//1
pw=[a**i*grid**(58-i) for i in range(59)]
p0=[{i:p[0] for i,p in col.items()} for col in C[:3]]
p1=[]
for col in C[:3]:
 assert max(sum(map(abs,der(p))) for p in col.values())*2 < scale*grid
 p1.append({i:sum(v*w for v,w in zip(p,pw))//(grid**58*scale) for i,p in col.items()})
assert max(p1[0].values())<-2 and hi-F(a,grid)<F(2,grid)
Y,J=[diffmul(p0[0],p1[i],p0[i],p1[0]) for i in (1,2)]
# Absolute error <=2 in second probe integer, first probe exact.
err=2*sum(abs(v) for row in p0 for v in row.values())
margin=min(5000*Y[i]-1007*J[i] for i in Y if i!=2*i5)
assert min(J.values())>err and margin>6007*err
print('bracket margins/error floors',min(J.values())//err,margin//(6007*err))
q=[1000,*R0[4][1:]];xz=[0,1,-1];a=add(q,mul([-2,2],der(q)))
for p in (q,a):assert all(z>=262*comb(7,i) for i,z in enumerate(ctr(p)))
for B in (bl,bh):
 A=F(y[i5][0]-B*j[i5][0],h[i5][0]);Z=add(sc(V,B),sc(U,-1));zz=der(der(Z))
 for p,s,t in [(Z,0,l),(Z,rgt,1),(zz,l,rgt)]:assert min(ctr(p,s,t))>0
 N=add(sc(h[i5],A),sc(j[i5],B),sc(y[i5],-1))
 assert N==sc(mul(xz,Z),F(1,h[i5][0]))
 d=add(sc(Xv[i5],3),sc(X2[i5],-3*B),sc(box[i5],A),sc(N,-1))
 assert all(v>161*10**19*comb(len(d)-1,i) for i,v in enumerate(ctr(d)))
 # N=xzZ/(const*q^4). Chain rule gives (3(1-2x)q-42xzq')+6zq.
 turn=add(mul(mul(sc(xz,2),q),der(zz)),mul(add(mul([9,-12],q),sc(mul(xz,der(q)),-42)),zz))
 assert min(ctr(turn,l,rgt))>0
 i=F(1,4);f=1-2*(A*at(Wv[i5],i)+B*at(Xv[i5],i))/at(c[i5],i)
 assert F('-.01732')<f<F('-.01730')
 print('contact',float(A),float(-B/A),float(f))

# Extra necessary lower bound imposing F at 1/4, not in the journal.
assert all((1000*P1[1][i]-210*P1[2][i])*P0[3][i5]+50*P0[0][i]*P1[3][i5]>0 for i in keys)
H0,Y0,J0=P0[:3];H1,Y1,J1=point(37,100)[:3]
Cx,Wx,Xx=[{k:sum(v*4**(58-n) for n,v in enumerate(p)) for k,p in L.items()} for L in (c,Wv,Xv)]
assert min(Wx.values())>0 and max(H1.values())<0
M0=diffmul(Y0,{k:2*Wx[k] for k in keys},H0,Cx)
M1=diffmul(J0,{k:2*Wx[k] for k in keys},H0,{k:2*Xx[k] for k in keys})
V0=diffmul(H0,Y1,Y0,H1);V1=diffmul(H0,J1,J0,H1)
assert min(V1.values())>0 and min(M1.values())>0
for m in [12]:
 A=lambda P,Q:{i:10*P[i]*V1[2*i5]+m*Q[i]*M1[2*i5] for i in P}
 print('F probe',m,floor(A(M0,V0),A(M1,V1)))

# Pack the degree-58 Bernstein numerators only after checking a no-carry bound.
radix=1<<640
def pack(A):
 out={}
 for i,p in A.items():
  t=ctr(p,n=58);assert max(map(abs,t))<2**200
  out[i]=at(t,radix)
 return out
def unpack(u):
 t=[]
 for _ in range(59):
  v=(u+radix//2)%radix-radix//2;t.append(v);u=(u-v)//radix
 assert u==0;return t
def cuts(t,depth=0):
 if min(t)>0:return 1
 assert depth<5
 a=[];b=[]
 for i in range(59):
  a.append(t[0]<<(58-i));b.append(t[-1]<<(58-i))
  t=[(58-i-j)*t[j]+(j+1)*t[j+1] for j in range(58-i)]
  # Undo falling factors and restore binomial weights at end.
 # t_j after i steps is (58)_i times binom(58-i,j) times a partial mean numerator
 f=1
 for i in range(59):
  if i:f*=59-i
  assert a[i]*comb(58,i)%f==b[i]*comb(58,i)%f==0
  a[i]=a[i]*comb(58,i)//f;b[i]=b[i]*comb(58,i)//f
 return cuts(a,depth+1)+cuts(b[::-1],depth+1)
P=pack(d0);Q=pack(d1);R=pack(r)
assert all(min(unpack(Q[i]))>=0 and min(unpack(3*P[i]-2*Q[i]))>0 for i in keys)
H,_,J,_,RR=point(19,20)
for m,n in [(2,3),(1,1)]:
 g={i:m*H[i]+n*J[i] for i in keys}
 assert max(map(abs,[*g.values(),*RR.values()]))<2**400
 vals=diffmul({i:2*(n*P[i]-m*Q[i]) for i in keys},RR,R,{i:-v for i,v in g.items()})
 print('pressure',F(-m,n),sorted(Counter(cuts(unpack(v)) for v in vals.values()).items()))

# Independent scalar and vector objectives, including the +12 split.
def obj(k,p):return sc(add(j[k],sc(h[k],-p)),3)
def excess(k,p,d):return add(obj(k,p),sc(r[k],-4*d))
for p,i in [(F(9,31),4),(F(-6,31),2),(-1,2)]:
 k=key(i);scalar=p==-1
 def ev(a):return at(divz(divz(a)),1) if scalar else a[0]
 d=F(ev(obj(k,p)),4*ev(r[k]))
 print('cost',p,d)
 for b in keys:
  v=ev(excess(b,p,d));assert (v==0 if b==k else v>0)
 gap=sc(excess(k,p,d),-1)
 t=divz(divz(divz(gap))) if scalar else divz(gap[1:]);assert min(ctr(t))>0
 if scalar:print('cusp',F(at(t,1),4*ev(r[k])),F(3*at(divz(h[k]),1),4*ev(r[k])))
 else:
  checks=[(-1,0)] if i==4 else [(F(-1,3),0),(F(-1,3),F(1,20)),(-1,F(1,20))]
  for b,x in checks:assert all(at(excess(k,b,d),x)>0 for k in keys)

# Finite signs, rates and contact polynomials.
def polydiv(a,b):
 a=a[:];out=[0]*(len(a)+1-len(b))
 for i in reversed(range(len(out))):
  v=F(a.pop(),b[-1]);out[i]=v
  for m,z in enumerate(b[:-1]):a[i+m]-=z*v
 assert not any(a);return trim(out)
def positive(p):
 p=trim(p)
 while not p[0]:p=p[1:]
 while not sum(p):p=divz(p)
 return leaves(p)
ends=[(10,2631,14,1813),(14,2229,20,1517),(20,1759,28,1238),
      (7,3282,F(17,2),2609),(F(17,2),2674,10,2212)]
counts=[0,0,0];ppm=[]
for i,(K,*qt) in enumerate(R0):
 q=[1000]+qt;q2=mul(q,q);p2=sc(q2,K**4);t=key(i)
 assert sum(F(a*comb(2*b,b),4**b*K) for b,a in enumerate(q))<1
 Y0=polydiv(y[t],sc(p2,2));Yc=F(Y0[0],10**6)
 assert Yc>0
 for sig in [-1,1]:positive(add(sc(q2,Yc),sc(Y0,sig)))
 t0=F(13,50);v=t0*t0
 dY=add(mul(der(Y0),q),sc(mul(der(q),Y0),-2))
 v1=2*t0*(1-v)*at(dY,v)/at(q,v)**3;v2=2*dY[0]/10**9
 for o in [0,1]:
  rt,ui=ends[i][2*o:2*o+2];u=F(ui,10**5);B=rt*u
  pf=polydiv(add(c[t],sc(Wv[t],2*u),sc(Xv[t],-2*B)),p2)
  n=add(sc(y[t],-1),sc(j[t],B),sc(h[t],-u));pn=sc(divz(n),F(1,K**4))
  den=add(sc(Xv[t],3),sc(X2[t],-3*B),sc(box[t],-u));pr=sc(den,F(1,K**4))
  for pol in (add(den,sc(c[t],-3*(1-B))),add(den,sc(n,-1)),add(sc(den,2),sc(n,-1),sc(c[t],-3)),
              add(pn,sc(c[t],F(-1,(200 if i<3 else 500)*K**4)))):positive(pol)
  if i<3:
   e=F([12328076,2489533,10101781,2920759,9037860,2651573][2*i+o],1000)
   for k,(p,cuts,minimum) in enumerate([(pn,([2,3] if not i and not o else [2] if 2*i+o<=2 else []),689885673),
    (add(pf,[-e]),[2] if o else [],F('4978.757')-e),(pr,[],F('45612791422.8267'))]):
    positive(add(p,[-minimum]));a=0
    for b in [*cuts,4]:
     z=ctr(p,F(a,4),F(b,4));assert min(z)>0;counts[k]+=len(z);a=b
  fmin,fmax,mmin,mmax,ymin,z1,z2=map(F,('.006575','.040','1.069','1.20','1.8','1.29','3.86') if i<3 else ('.01','.09','1.22','1.30','2','1.24','3.76'))
  positive(add(pf,sc(q2,-fmin)));positive(add(sc(c[t],mmax),sc(Xv[t],-2*B)))
  v=F(1,4);assert at(pf,v)<fmax*at(q2,v) and 2*B*at(Xv[t],v)>mmin*at(c[t],v)
  assert 3*B*(Yc+F(Xv[t][0],c[t][0]))>ymin and B*v1**2>(z1*Yc)**2 and B*abs(v2)>z2*Yc
  hi0,a1,a2=map(F,('2.1','1.40','4.28') if i<3 else ('2.3','1.33','4.15'))
  for sig in [-1,1]:
   for w in [sc(Wv[t],6*u),sc(add(Xv[t],sc(y[t],F(1,2))),3*B),sc(add(sc(Xv[t],3),sc(y[t],F(1,2))),B)]:positive(add(sc(c[t],hi0),sc(w,sig)))
  # Y' = sqrt(x) r1/q^3
  r1=mul([2,-2],dY)
  r2=mul([1,-1],add(mul(q,r1),mul([0,2],add(mul(q,der(r1)),sc(mul(der(q),r1),-3)))))
  q4=mul(q2,q2);positive(add(sc(mul(q4,q2),(a1*Yc)**2),sc([0]+mul(r1,r1),-B)))
  for sig in [-1,1]:positive(add(sc(q4,a2*Yc),sc(r2,sig*B)))
  d=F(3*(rt*j[t][0]-h[t][0]),4*rt*r[t][0])
  positive(add(sc(r[t],4*d),sc(j[t],-3),sc(h[t],F(3,rt))))
  ppm.append(10**7*d//1)
print('Table 2',counts,'model fraction floors e-7',ppm)
# Clear common 5^8 on 667; normalize h,y,j for stationary tests.
row=(3335,-4349,2757,-2674,2054,-1366,550,-194);q=[5000,*row[1:]];K=row[0]
# cols uses constant 1000. Use the entire hull expansion at weights (4,0,0,0,1).
def mix(A):return add(*(sc(p,4**(w%32)) for w,p in A.items() if w%32+(w>>20)==8))
H,Y,J,D,R,_,_,Box,X,W,XX=map(mix,C)
assert D==sc(mul(mul(q,q),mul(q,q)),K**4)
for delta in [F(0),F('.04846527411367'),F('.04846527411369')]:
 s=F(31,9) if delta else 10
 a=divz(add(sc(Y,-1),sc(J,s*delta)));b=divz(add(sc(J,s),sc(H,-1)))
 g=add(mul(a,der(b)),sc(mul(b,der(a)),-1))
 sig=[v>0 for v in ctr(g,F(3,4),1)];assert sig==sorted(sig) and max(ctr(b,F(3,4),1))<0
 u0=F(-a[0],b[0]);p=add(a,sc(b,u0));assert p[0]==0 and min(ctr(p[1:]))>0
 l,t,la,ta=map(F,('.80559761','.80559763','.026211543','.026211544') if delta else ('.80180','.80181','.02574166506898','.02574166506899'))
 assert at(g,l)<0<at(g,t);positive(add(a,sc(b,la)))
 assert at(add(a,sc(b,ta)),F('.8056') if delta else F('.8018077'))<0
 for z in range(3):assert min(ctr(add(a,sc(b,ta)),F(z,4),F(z+1,4)))>0
 for u in (la,ta):
  pp=der(der(add(a,sc(b,u))))
  turn=add(mul(mul([0,2,-2],q),der(pp)),mul(add(mul([3,-6],q),mul([0,-42,42],der(q))),pp))
  assert min(ctr(turn,l,t))>0 and min(ctr(pp,l,t))>0
 print('667',len(g)-1,sig.count(False),float(u0),float(-p[1]/b[0]))
 if not delta:
  assert u0==F(608435491691322500,24210138101454250911)
  for u,z,floor0 in [(u0,u0,F('.04617307994')),(ta,la,F('.02301265602'))]:
   sl=add(sc(W,2),sc(X,-20));positive(add(sc(D,1-floor0),sc(sl,u)));pt=F('.26215253')
   assert 1+z*at(sl,pt)/at(D,pt)<floor0+F(1,10**11)
  for u in (F(9,358),F(2,79)):assert u0<u<la
  print('g range outer',float(1/ta-20),float(1/u0-20))

# Re-expand around q=3500 for integer 667 normalization.
assert all(1750*comb(7,i)<=b<=5250*comb(7,i) for i,b in enumerate(ctr(q)))
L0=144;mid=3500;z=add([mid],sc(q,-1));series=[0]
for i in reversed(range(L0)):series=add(mul(series,z),[comb(i+2,2)*mid**(L0-i-1)])
def mean(p):
 den=4*K**5*mid**3
 assert F(sum(map(abs,p))*comb(L0+2,2)*3,den*2**L0)<F(1,10**24)
 assert all(a==int(a) for a in p)
 t=mul(list(map(int,p)),series);m=len(t)-1
 return F(sum((a*comb(2*i,i))<<(2*(m-i)) for i,a in enumerate(t)),(den*mid**(L0-1))<<(2*m))
mY=mean(sc(Y,2));mXY=mean(J);mWY=mean(sc(polydiv(mul(Y,W),D),2))
eps=F(1,10**24)
for e in [-eps,eps]:
 de=(mY+e)/(2*(mWY-e));assert F('.04846527411367')<de<F('.04846527411369')
 assert F('.02546480504277')<de*31/59<F('.02546480504279')
print('667 moments',*(float(v) for v in [mY,mXY,mWY]))
for u in [F('.02540'),F('.02553')]:
 d=59*u/31;positive(add(sc(D,F('.485')),sc(W,-2*d)))
 positive(add(sc(D,F('.98')),sc(W,2*u),sc(X,-20*u)))
 positive(add(divz(add(sc(Y,-1),sc(H,-u),sc(J,10*u))),sc(D,F('-.004'))))
 print('matter',float(-2*mY+4*d*mWY))

# Residual fractional capacity in ppm, with an independent lower test and upper probes.
vals=[]
for i,(K,*qt) in enumerate(R0):
 t=key(i);den=divz(r[t]);ms=[]
 for o in range(2):
  rt,ui=ends[i][2*o:2*o+2];u=F(ui,100000);B=u*rt
  M0=sc(divz(add(sc(y[t],-1),sc(j[t],B),sc(h[t],-u))),750000/B);ms.append(M0)
  x0={(1,0):F(117,1024),(2,0):F(83,1024)}.get((i,o),0)
  b=at(M0,x0)//at(den,x0);leaves(add(M0,sc(den,-b)));vals.append(b)
  if i!=1:
   x0=F(83,1024) if i==2 else 0
   assert at(M0,x0)<8875*at(den,x0)
 if i!=1:continue
 q0=[1000,*qt];zp=mul([1,-1],q0);I=(F('.10'),F('.11'))
 ds=add(ms[1],sc(ms[0],-1));assert ds[0]<0 and min(ctr(ds,*I))>0
 def mixw(w):return add(ms[0],sc(ds,F(w)))
 for w in ['.737','.739']:
  m=mixw(w);d=add(mul(der(m),zp),mul(m,add(q0,mul([-8,8],der(q0)))))
  turn=add(mul(mul([0,2,-2],q0),der(der(d))),mul(add(mul([3,-4],q0),mul([0,-30,30],der(q0))),der(d)))
  for a,b in [(F('.01'),I[0]),(I[1],1)]:assert min(ctr(add(m,sc(den,-8876)),a,b))>0
  assert min(ctr(d,0,F('.01')))>0 and min(ctr(der(d),*I))>0 and min(ctr(turn,*I))>0
  assert at(d,I[0])<0<at(d,I[1])
  x0=F('.10565') if w=='.737' else 0;assert at(m,x0)<8875*at(den,x0)
 a=mixw('.738137691947');lo=F('8875.34147136');hi=F('8875.34147138')
 leaves(add(a,sc(den,-lo)));assert a[0]<hi*den[0]
 assert at(a,F('.10562681'))<hi*at(den,F('.10562681'))
 for w in ['.738036404','.738143418']:leaves(add(sc(mixw(w),162248),sc(den,-1440*10**6)))
 for w,x0 in [('.738036403',F(13845,131072)),('.738143419',0)]:
  assert 162248*at(mixw(w),x0)<1440*10**6*at(den,x0)
 print('peak ppm',float(lo),float(hi),'unit',1440*10**6//lo+1)
print('endpoint ppm floors',vals)

# Varying branch. Here keys are ordinary u powers, not weight exponents.
u=M({1:[1]});one=M({0:[1]});K=one
q=M({0:[1],1:sc([-7400,16180,-2174,-1880,389],F(1,2000)),2:sc([-415,668,5020,-2246,-4027],F(1,100))})
b=(one+F(11,5)*u-F(57,4)*u**2)*F(1,2)
hv,yv,jv,cv,rv,dv0,dv1,bv,xv,wv,x2v=jets(K,q)
end=F(37,2000)
def value(a,u):return add(*(sc(p,u**i) for i,p in a.items()))
def tail(a):return M({i:[sum(p)] for i,p in a.items()})
def cancel(a,n,k):
 assert all(not any(p) for i,p in a.items() if i<n)
 return M({i-n:reduce(lambda p,_:divz(p),range(k),p) for i,p in a.items() if i>=n})
def controls(a,m,n):
 assert all((i<=m and len(trim(p[:]))<=n+1) or not any(p) for i,p in a.items())
 for i in range(m+1):
  p=add(*(sc(a[j],F(comb(i,j),comb(m,j))*end**j) for j in a if j<=i))
  yield [w/comb(n,j) if isinstance(w,F) else F(w,comb(n,j)) for j,w in enumerate(ctr(p,n=n))]
def least(a,m,n):return min(min(z) for z in controls(a,m,n))
def du(a):return M({i-1:sc(p,i) for i,p in a.items() if i})
g=cancel(jv+hv,1,2);ge=tail(g);qe=tail(q)
for a,m,n in [(ge,15,0),(cancel(ge*q**8-g*qe**8,0,1),23,31),(dv0-dv1,16,34),(qe*du(b*ge)-8*b*ge*du(qe),18,0)]:
 print('varying control ratio',m,n,float(least(a,m,n)/a[0][0]))
assert least(q,2,4)>0
Nv=b*jv-u*hv-yv;rh=3*xv-3*b*x2v-u*bv
assert least(rh-Nv,18,34)>0
for row in controls(cancel(Nv,2,1),16,33):
 # test in x after undoing the normalized control transformation
 poly=add(*(mul([0]*i+[v*comb(33,i)],[comb(33-i,j)*(-1)**j for j in range(34-i)]) for i,v in enumerate(row)))
 leaves(poly)
gap=cancel(cv+2*u*wv-2*b*xv-(one+4*u-2*b)*cv,1,1)
gap0=M()
q2=q**2
for i,p in sorted(gap.items()):
 a=add(p,*(sc(mul(q2[k],gap0[i-k]),-1) for k in q2 if k and i-k in gap0))
 gap0[i]=a
print('varying floor',least(gap0,9,16))
assert leaves(divz(value(-1000*hv-jv+8000*rv,end)))>0
x=F(173,200)
print('varying pressure',float(at(value(dv0-1000*dv1+4000*rv,end),x)/at(value(cv,end),x)))

# Formal ring for H, Hdot, Hddot, H3dot, U and two free signed coefficients.
def var(i):return M({1<<(5*i):[1]})
H,H1,H2,H3,U0,aa,bb=map(var,range(7))
def eq(A,B):assert all(not any(v) for v in (A-B).values())
X=H**2+U0;Y=H1-U0;W=2*X+Y;Wp=H2+4*H*H1-2*H*U0
Wpp=H3+4*H1**2+4*H*H2-2*H1*U0+4*H**2*U0
for e in (-1,1):
 # From the connection: normal/fiber and fiber/fiber sectional curvatures.
 kn=-e*(H1+H**2);kt=-e*H**2-e*U0
 a,b=3*kn,kn+2*kt;R=a+3*b;S=a**2+3*b**2
 L,D=-6*Wpp,-6*H*Wp
 def residual(t,v):
  one=2*v-2*(L+3*D)+F(1,2)*R**2-2*R*t
  three=t**2-F(2,3)*R*t-F(1,2)*S+F(1,4)*R**2
  return t-F(1,2)*R-e*(F(1,6)*aa*one+bb*three)
 rho=e*residual(a,L);N=rho-e*residual(b,D)
 eq(rho,3*X-3*bb*X**2+aa*(3*Y*W-6*H*Wp))
 eq(N,-2*Y+4*bb*X*Y+aa*(2*H3+6*H*H2+12*H1**2+4*U0*(H**2-H1-U0)))
 eq(-3*H*N,6*H*Y-12*bb*H*X*Y+aa*(3*(H2+2*H*U0)*W+3*Y*Wp-6*H1*Wp-6*H*Wpp))
 print('mixed contraction and conservation',e,'pass')
```

Observed output:

```text
det 1 38 48314928462 194229950192 198687882247 19983438042 82912159286
det 1 39 48918816691 200007199942 198521589187 19876870036 83471153301
det 1 40 48287741982 203012711457 198298208375 19569424897 83161898867
det 0 37 63671752738 261628163759 201373166330 24462787713 103691245583
det 0 38 64222716214 266501683507 201332749549 24408178310 105467598722
det 0 39 64240595218 269109642351 201237200890 24205362873 105269039339
det 0 40 63676868888 269215558739 201090243574 23837228038 104337247857
degrees 56 56 97 x/B floors 368136976039817667300763674484016996140013573 20137422030705832855
bracket margins/error floors 10268656792 48613207
contact -0.00912831093254384 22.06040326574855 -0.01731073889100026
contact -0.00912831093254384 22.06040326574855 -0.01731073889100026
F probe 12 204281904661
pressure -2/3 [(1, 4845)]
pressure -1 [(1, 4638), (2, 198), (3, 9)]
cost 9/31 8481195135888357/24800000000000000
cost -6/31 156869317169759487/242187500000000000
cost -1 8538734011822152152/22692580995753387
cusp 8680032973014105681380/1611173250698490477 645193037388352/35512646315733
Table 2 [420, 198, 258] model fraction floors e-7 [5867174, 6082861, 6308802, 6415976, 5767132, 5808781, 4968792, 5145905, 4720164, 4853054]
667 98 21 0.025131434159591806 -0.015325994704087333
g range outer 18.847525881480827 19.790805158580028
667 99 23 0.024179462790416235 -0.05905276311459708
667 99 23 0.024179462790386227 -0.05905276311459588
667 moments 0.025093545473872363 0.09312579484741226 0.25888170378459013
matter -0.00012772045850772918
matter 0.00012848891801198775
peak ppm 8875.34147136 8875.34147138 unit 162248
endpoint ppm floors [4799, 5092, 8527, 7070, 8111, 5996, 3653, 3627, 5570, 6018]
varying control ratio 15 0 1.0
varying control ratio 23 31 1.0
varying control ratio 16 34 0.8379578927538547
varying control ratio 18 0 0.883934633556591
varying floor 4960602824518294153646926749/3276800000000000000000000000
varying pressure -6.733532625797747
mixed contraction and conservation -1 pass
mixed contraction and conservation 1 pass
```

Supplement run in the same calculation namespace (the initial probe maps remain unchanged); append to the main block to run together:

```python
assert all((1000*P0[1][i]-210*P0[2][i])+50*P0[0][i]>0 for i in keys)
print('nonpositive waist at .210 pass')
```

Observed:

```text
nonpositive waist at .210 pass
```
