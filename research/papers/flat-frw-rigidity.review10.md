<!-- review: correctness c80606bb9f8176992830262afff824da7b6dbb8d4b9e0412a5fac424d91c0814 -->
# Flat FRW v6.1 — independent correctness report

**Verdict: retain the analytical classification and strict bracket; synchronize the comparison tables; hold external submission.** ChartCorrectness, independent agent, not peer review. No fatal mathematical objection found. Human specialist review in quantum field theory on curved spacetime is required before submission; no independent clean proof replay is established.

**Abstract.** For smooth positive scale factor on the whole cosmic axis, full Euclidean sections, a two-sided complete affine null geodesic **in that chart**, global residual NEC and the unreduced, fixed, no-extra-radiation law, I get universal staticity precisely for $\alpha=0$ or $\beta+9\alpha\le0$. With residual WEC or DEC replace the first alternative by $\alpha\le0$. I find no missing endpoint assumption, including at equality and unbounded rates. The recorded $9/11$ amplitude test gives $F\ge2/11$; the exponential can pass but loses a past end. The analytical infimum over nonstatic profiles and both coefficients lies strictly between $117819/59273$ and $2.47975$; strict III has $\inf F=-.76230742$ and second variation $>1.14429$ even on the shorter length, not $0.1$. Separate journal result .34a–c survives a regular first-order proof even for positive-density stiff matter. None of that supplies a quantum state, stability or perturbative error estimate.

**Evidence.** I hashed [D, v6.1](flat-frw-rigidity.md) as in the marker and [J, lines 1–110](../../logs/20261230T040002Z.md#L1-L110) as `7a24b0a058fb9996c6ec28ef2181348777fee674b0d1a358571023c491156988`. Earlier evidence, SHA-256 prefixes: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [29 Dec decisions](../../logs/20261229T080002Z.md#flat-review) `e923e3f7dac6`, [8](flat-frw-rigidity.review8.md) `ee7feb2ddbf6`, [9](flat-frw-rigidity.review9.md) `fdcc811dd54c` on **v5**, [early table](../anec/round1/frw.md#L21-L22) `8a8a74208282`, [audit](../anec/round1/verify-frw.md#L48-L49) `01a8e92f1dd1`. [R19](frw-classification.md) `5953222a30ed` and [R23](frw-anec-classification.md) `eef5da26470d` are comparisons, not alternate versions of D. I did not use another current review or execute supplied calculations.

| Notation | Meaning throughout this report |
|---|---|
| $a,t,H,\ell$ | scale, cosmic time, $\dot a/a$, normalized null parameter $d\ell=a\,dt$ |
| $G,T^Q,S_{\rm cl}$ | total, prescribed local term, residual $G-T^Q$; not assumed matter |
| $\rho,p,N$ | residual density, pressure, $\rho+p$ |
| $A,B,R,f,F$ | mixed time and spatial Ricci eigenvalues, scalar, $1-\alpha R/3$, $f-2\beta H^2$ |
| $c_*,D_j^{(\gamma)}$ | supremum of the three absolute products (4); $\lvert\gamma\rvert^{j/2}\Vert\partial_t^j\dot H\Vert_\infty/\Vert\dot H\Vert_\infty$ (zero for zero profile) |
| $b_9,\Psi,J_H,\Omega$ | $\beta+9\alpha$, (12), numerator of (13), $a^{-3}J_H$ |
| $h,\tau,y,x,v,k$ | rate unit, $ht$, $H/h$, $y^2$, $dy/d\tau$, positive-pair ratio $\beta/\alpha$ |
| $L,E,P,g,q,w$ | $\alpha h^2,\beta h^2$, speed factor, $(1-x)P$, $\rho/h^2$, $N/(2h^2g)$ on polynomial flows |
| $r,m,e,\epsilon,b$ | fluid $q/3$, dilution exponent, lifted energy, initial $\sqrt r$, first target rate in J |

## 1. Reduction, signs and rigidity

**Independent reduction.** The attached calculation constructs the connection, contracted curvature and Hessian from the diagonal metric, not from a Friedmann constraint. I obtain $A=3(\dot H+H^2)$, $B=\dot H+3H^2$, $R=A+3B$, Schouten $H^2g_{ab}/2-\dot H(dt)_a(dt)_b$. Two distinct metric coefficients would express a rank-four matrix as a difference of two rank-one matrices. This includes $A=B$; $B$ is not the Schouten eigenvalue. For null contraction $H^{(3)}_{ll}=-2H^2R_{ll}$, $H^{(1)}_{tt}=-6H\dot R+3R\dot H$, $H^{(3)}_{tt}=-3H^4$. Here $l$ is a null tangent and $g_{ab}$ denotes the metric. Consequently

$$\rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H),\quad
N=-2F\dot H-\ddot f+H\dot f,\quad \dot\rho=-3HN.$$

The spatial equations follow by isotropy; conservation at the waist is polynomial, not division by $H$. It is $f$, not $F$, in the Hessian. Tracing gives $\alpha\Box R-\beta(R^2/3-R_{ab}R^{ab})$ for the model. The geodesic equation conserves $a\,dt/ds\ne0$; surjectivity of $\ell$ is exactly both infinite ends. No integrability premise enters.

**Focusing.** Differentiating (8) gives $-N+3H\dot f$. The cross term of (9) is negative times the signed cubic weight. At $9/11$, $f\ge8/11$, absolute weight at most one, hence the stated $1/20$; (10) gives $11/36$ without a uniform coupling floor. A nonzero corrected expansion forces reciprocal escape in the appropriate direction. For $\beta\ge0,F\ge0$ the twice-integrated inequality at a zero of $f$ contracts the interval supremum in both directions. If $f>0$ the last square-completion coefficient stays at least $11/9$; identically zero gives only the complete half power at $\beta=0,\alpha>0$ after excluding poles and one-ended equilibria. For positive $\alpha$ the monotonicity of $\dot U/a$ with $U=R/6$ on $\dot H>0$ in §4 propagates growth in one orientation; the bound $\dot a^3\gtrsim a^4$ contradicts whole-axis existence. At negative $\beta$, identically zero $\dot U$ on that component cannot also keep $F=0$. The remaining weak-sign cases follow from the coefficient result below.

**Endpoint attack, §§4–4.1.**

* At $\alpha=0$ clipping near zero gives a nonincreasing absolutely continuous function on compact intervals (derivative zero a.e. on level sets). Either nonzero sign costs an affine end. For bounded rates and negative $\alpha$, preceding and following bump means bound $\Psi$, so $\dot H\in L^2$. Translated oscillations vanish; the two limit sets are connected subsets of finite polynomial fibers, also when $\beta=0$. At $\beta H^2=3/2$ the end signs need only be weak: monotonicity forces equality, then zero by completeness.
* For $b_9\le0$, (13) and time reversal reduce nonconstancy or a nonzero constant to $J_H\le-\epsilon_0 a^3$ on one tail. Positive $\alpha$ excludes a nonnegative maximum. An eventually nonnegative rate would give $(a^3)'''\ge3c_a(a^3)^2$ in cosmic time with positive lower derivatives eventually, hence summable doubling times. On the negative tail $z=-H>0$ has liminf zero. Local minima tending to zero suffice; otherwise a sufficiently low record cannot rise without a new such minimum, and the decreasing tail supplies upward hits of negative derivative levels tending to zero. Thus $\limsup\rho\le0$ along the selected sequence; monotonicity gives $\rho\le0$. In fact
  $$ (\dot z-3z^2/2)^{\displaystyle\cdot}\ge z(1-\beta z^2)/(2\alpha)+\dot z^2/(2z). $$
  The primitive stays negative by the pole test and has finite increase. Its lower bound excludes large $z$ by the same test. Bounded derivative and integrability give $z\to0$ and a positive scale floor, contradicting the bump means of $J_H$.
* Negative $\alpha$, finite future $\Psi$: the derivative contributions to its means are $o(1+|H|)$, not necessarily $o(1)$ before bounding $H$. The polynomial term dominates even in the linear case. Bounded ratios of $a$ convert the upper bound on $-\langle J_H\rangle$ to an upper bound on $a$. Completeness then gives $H\to0$, $\Psi\uparrow0$. The derivative of $\dot H+3H^2/2$ and its means are bounded, hence so is $\dot H$. Integration by parts against $(2-4\beta H^2/3)^{-1}$ costs bounded endpoints and $O(\int\dot H^2)$, giving the missing scale floor.
* Divergent $\Psi$: using D's subscripted variables, $J_H+\Psi=6A_-H(\dot H+2H^2)$ and $\mathcal E_{e,s_e}=\delta_e u_e n_e-4p_e\mathcal E_e/3$. The potentially negative quartic is harmless on $u_e>0$: for $12A_-u_e^3>1$ put $d_e=1/(6A_-u_e)$; $v_e<d_e-2u_e^2<0$, and at that boundary $v_e^2-3u_e^4+u_e/A_-=(u_e^2+d_e)^2\ge v_e^2/4$. Increasing $v_e^2$ preserves this. Thus the positive-energy loss controls $A_-v_e^4$. Integrating the positive part is legitimate on compacts; the zero level has derivative zero a.e. Likewise the internal boundaries in the log integral have $R_e=1$, even for infinitely many components (absolute integrability on each compact). Only an **upper** final log bound is needed. This gives $\int_+u_e=O(1+I_e+\sqrt{s_e(1+I_e)})$.
* A vanishing sequence of unit costs would force uniform smallness of $u_e$ on the last halves by the one-sided square derivative bound. There $v_e,R_e$ stay bounded, $\int n_e\to0$ and $v_e$ has bounded variation. Integration by parts against $u_e$ gives $\int v_e^2\to0$, hence $\int p_e\to0$. Testing the translated second equation against a compactly supported unit-mass function gives $0=-\delta_e$. No strict quartic term is used: **$b_9=0$ survives**. For large $I_e/s_e$ the affine density is exponentially small times a polynomial; otherwise choose the cutoff so the positive-rate bound costs less than half the linear absolute-rate gain. This works pointwise, not by assuming a single eventual case. No unbounded-rate loophole found.

**Sharp regions.** Outside the NEC region choose the reciprocal exponent just on the required side of three; the second endpoint coefficient tends to $b_9>0$ and the first has the chosen strict sign after scaling. For $\alpha<0,\beta>0$, $\rho\ge0$ above $|H|=1/\sqrt\beta$ forces outward growth in one orientation: adding positive drag can only weaken the test. The barrier $\partial_t|H|=k_a |H|^2$ is crossed and cannot be recrossed downwards since $k_a(3+2k_a)<d_a$. This proves the bounded-rate WEC exclusion. For $\alpha>0,-9<\beta/\alpha<0$, the gap derivative and concavity in §5.2 give DEC at both endpoint tests; zero ratio has the half power. At positive ratio the substitution $y=u_A^2$ in $\rho=0$ gives exactly the damped saddle in D, with energy strictly negative at every finite time. A negative sublevel on the positive arm stays compact away from zero; the only invariant zero-dissipation limit is $(1,0)$. Conservation gives $N=0$ since $H>0$. The early `k=0` is **spatial curvature**, not zero coefficient ratio, and $\delta=1/k$ in this report's notation. This proves existence, not the early table's exclusivity. For $k>9/4$ the sink spirals, relevant to J's monotonicity restriction.

**R14v6M1 — comparison correction, material outside D.** [R19 line 373](frw-classification.md#L373) and [R23 line 116](frw-anec-classification.md#L116) stop at 6.17. Update both WEC and DEC maps: family A fills every positive ratio without matter; do not relabel 6.17 as an existence boundary or confuse A with thermal A′. The separate positive-density argument below is not needed for this correction.

## 2. Quantitative checks, counterexamples and signs

The whole-axis barrier $\dot H\le d_0(B_0^2-H^2)$ gives $3|\beta|H^2,12|\alpha|H^2\le c$ from the spatial and scalar tests, omitting zero divisors. Hence $F\ge1-c$; containment for $\beta\ge0$ precedes rigidity. In (14) the extra numerator derivative is $+4(1-r_m)\beta H^2\dot H$ for cubic fraction $r_m$. I get the determinant $2v_m-1-v_m^2/4-3s_m(M-z_m)\zeta$ of D. At the capped $K=1$ only the envelope **inequality** is available, but $\zeta+\xi\le1$ implies $\zeta+2\xi\le2$. Concavity reduces the two segments to three vertices. My least junction controls were $.00472850633,.0000304597165,.00225702409$; the left margin after multiplication by $D_K$ is $3s_m10^{-6}$. The exponent is constant on each orbit; compactness on finitely many **closed** bands gives a common small improvement. Bounded trace and $f$ bounded above and below supply a uniform focusing constant. At $189/95$ the combined discriminant is $-1252$: perturb the first jet off zero after moving inward, vary $\ddot H$ and solve for $\dddot H$ with $N=0$. This defeats the indicated pointwise multiplier only.

For powers the central sign and limiting scalar product force $8/3$ above exponent $1/3$, equality only at $2/3$ and $L=1/2$, $9/8\le E\le4/3$; the center fails at $1/3$ and the time product exceeds $9/2$ below. The scalar velocity reverses smoothly at the minimum-cost turn. For any power use endpoint pairs $(v,x)=(\nu,0),(0,\nu^2)$ in $6L(v+2x),3E(v+x),E(v+3x),1-2Lv-(4L+2E)x$; take absolute maxima of the first three and minimum of the last. Derivatives on length $\sqrt{|\gamma|}$ are $4\sqrt{|\gamma|h^2}/(3\sqrt3),2|\gamma|h^2$.

On flows I recomputed $q=3[x-Ex^2+L(g^2-6xg-4xgg_x)]$, $w=-q_x/3$. Results at reference scales, with the common scaling in D multiplying $c_*,1-\inf F$ and both listed derivative tests. The last column uses **lower samples** at $1/4,0$, not extrema. For these rows, increasing the length from $\sqrt\alpha$ to $\sqrt\beta$ multiplies both entries by $E/L$.

| Speed | $c_*$ and active product | $\inf F$ | $(D_1^{(\alpha)})^2,D_2^{(\alpha)}$ probes |
|---|---|---|---|
| Original | $(2.4929,2.493)$ scalar | $-.753125$ | $.3410046,1.2138885$ |
| I (.12 including .999) | $2.489523609375$ time | $-.751371875$ | $.3406636,1.2126746115$ |
| II (.15) | $2.4842169$ time | $-.77436$ | $.3254978,1.1600115048$ |
| III strict | $(2.47974946,2.47974949)$ scalar | $-.76230742$ | $.3195775,1.1442913$ |
| .30 | $5.3946$ time | $1-4L-1.998$ | $>.2277,>.746$ |

II's time-minus-scalar lower control is $1.5666991\,10^{-8}$; its 256-cell null factor exceeds $.00003837487$ before rescaling. III needs refinement: 64-cell negative controls are **not** negative values. At 1024 cells my scalar upper control was $2.47974948975$ (rounded), while at $.8775$ the value exceeds $2.4797494670$, above $2.47974931813245$. The positive $w$ and $q-gw$ margins justify strict DEC at finite times, the global angle inverse and mass $h^2 P(1)(3-P(1))$ at the ends. My interior floors in D's order: $-9168$; $-17566,-50307,-739301,-5987302$; $-22840383$. They are not global minima or perturbation spectra.

**Changing the split.** Moving $C_r/a^4$ into the model subtracts $4C_r/(3a^4)$ from $N$. Positive transfer breaks any old zero and fails asymptotically for the original speed. For I and II I obtain the stated positive-coefficient log bounds $<.2$, and lower controls for $2Pw$ of $.0002566192$ and $.0001460757,.0000509428,.00000337816,.00000033406$ respectively. For III my cell sum divided by 128 is $.39741382085$ rounded and $2Pw>1.7677\,10^{-7}$. All displayed sufficient ceilings pass, including equality; positivity at the limiting angles refers to the normalized factor. The two barotrope samples have worst margins $-.00082971,+.0146716$ before transfer, strengthened in the needed directions. The half-power negative addition at $h^2\le|C_r|$, $\max(|L|,|E|)\le.001$ gives $c_*\le.003$, $\inf F\ge.9985$ and both active ratios below $.1$; this changes the law, not the fixed-law limit. At zero coefficients there is no active length.

**Comparison with [29 Dec .20–.24](../../logs/20261229T080002Z.md#minimizing-the-three-products).** Put $U_p=-(g^2-6xg-4xgg_x)_x$, $C_p=2\max(g+2x)$. Positive $U_p$ and $2x$ maximize the sign at both positive coefficient caps; the least fixed-speed cost is $3C_p/\min(U_p+2xC_p/P(0))$. I isolated derivative roots by the attached control subdivision to depth 32, removing the known terminal factor for $C_p$ and using both bounds on $C_p$ in the second minimum. I get approximately $2.488795505568,2.484120741326,2.479749231132$. The minimizing cells at depth 30 are $585512114,678486463,877907208$; none coincides with a peak. Smooth local speed variations can improve them. D reasonably keeps strictly positive margins instead.

At zero-velocity contact, $n=N/h^2$ for a finite homogeneous canonical collection requires $n_{\tau\tau\tau}+9yn_{\tau\tau}=0$ by differentiating the equations. With no transfer the test reduces to $2xgU_p'''+(3g+12xg'+9x)U_p''=0$ (here primes mean $x$ derivatives); the three cells give respectively $(59,60),(82,83),(1339,1340)$. At **fixed coefficients** and maximal transfer, instead take $b_p=(2-P)/(1-x)$, $D_p=(Pw)'+b_pw$. The required expression is $2xgD_p''+(5x-4xP+3g+6xg')D_p'$. On the minimizing depth-20 cells $571158$; $662569,662578,662583,662583$; $857331$ I find $(23,24)$; $(32,33)$; $(574,575)$. To identify the cells, compare $Pw$ at all derivative candidates and endpoints: the runner-up ratio exceeds 3, while $.6<a^4(1-x)<1.25$ by integrating positive and negative parts of $b_p/P$ (64-cell upper log bounds $.077,.121,.101$). This checks both obstructions, **not** every historical sharp decimal allowance. It does not exclude other matter.

**Energy conditions.** Global NEC/WEC/DEC/SEC order, 0 fails somewhere, ? not fixed. For an isotropic tensor check $N$, then $\rho$, $2\rho-N$, $3N-2\rho$ with NEC. Columns are total, residual, assigned model respectively.

| Configuration | $G$ | $S_{\rm cl}$ | $T^Q$ |
|---|---|---|---|
| Static | 1111 | 1111 | 1111 |
| Exponential $L=E=.05$, also its extension | 1110 | 1110 | 1110 |
| Exponential or complete unit power at zero coefficients, respectively | 1110 / 0000 | 1110 / 0000 | 1111 |
| Half-power exception, minimizers, §5.2 WEC powers, negative-ratio DEC powers, polynomial flows and permitted transfers, J .32 | 0000 | 1110 | 0000 |
| Radiation power through exhaustion, expanding A | 0000 | 1111 | 0000 |
| Strict converse powers at negative $\alpha$ | 0000 | 1001 | 0000 |
| Strict positive-$\alpha$ converse near reciprocal exponent three, $\beta h_\infty^2\le1$ / $>1$ | 0000 | 1110 / 1000 | 0000 |
| Small half-power with fixed negative transfer, changed split | 0000 | 1110 | 0000 |
| Residual NEC without more data | ???? | 1??? | ???? |

**R14v6M2 — minor, fill two unknowns, not a contradiction.** In §5.3 negative $\alpha$ gives negative central density, then decreasing outward by conservation. Thus SEC holds. For positive $\alpha$ choose $5/2<d_b<3$ in the strict construction. At the center $(3N-2\rho)/h_\infty^2=6d_b[\alpha h_\infty^2 d_b(5-2d_b)-1]<0$. The gap proof of §5.2 needs only the nonnegative limiting density, i.e. $\beta h_\infty^2\le1$; beyond that WEC fails. For the original untransferred small half power residual 0000; the original model needs $\alpha\le0,2\alpha+\beta\le0$ for NEC, then $\beta\ge0$ for WEC/DEC, and $\alpha,\beta\le0$ for SEC. Standalone radiation is 1111 at nonnegative density, otherwise 0000. Unspecified state: ????.

**Domains.** On the full conformal slab a timelike competitor has strictly smaller spatial displacement than conformal duration. A positive scale floor bounds velocities by conserved momentum and norm on finite affine intervals, so the listed full bounces, A and the constant spacetime are complete for every geodesic type; a boundary-crossing short geodesic excludes proper connected smooth extensions of equal dimension. The exponential has $c_*=.6,F=.7,D_j=0$ at the stated pair but $\ell>-1/h$. The entire hyperboloid is complete, inextendible and achronal along null lines (finite arcs shorter than $\pi$), not a flat chart. The five compared round families similarly require full spheres, not cut hemispheres; they drop flatness, have 0000/1110/0000, floors below $.09$, costs above $1.8$ and fail the joint test. A02 and the mirror drop homogeneity: proper open images, not proper maps, Cauchy time but complete lines only on a sheet, order-one second tests. At the mirror's first ambient cosine zero the transverse pressure excess is negative; for the other pulse the cubic starts at $-1$ and decreases. The cited small-profile 0000/1110/0000 becomes 0000/0000/0000 in those continuations, not necessarily every extension. I checked the scope and local sign comparisons, not a fresh certification of all nonflat families.

## 3. Separate journal tests — analytical only, not part of D or its receipts

**A08a.32, .32a.** In $h=1/\sqrt\beta$ units the attached exact calculation gives the DEC margins on both endpoints of the interval in **$1/k$**, including the quotient by $(1-x)^2$. SEC fails at $x=.1$. I obtain $-3\le g_x\le-1.16$, $g+2x<2.144$, $c_*=5.4$, $\inf F=-1-4/k$. On the $\sqrt\beta$ length the squared first ratio is between $1.26815$ (probe) and $2.17556$ (bound), and the second is $4.176$ since the signed profile ranges within $[-4.176,3.213]$ with equality on the left. Divide these two numbers by $k$ on the shorter length. The angle derivative is strictly positive; $1-x$ vanishes quadratically in angle and $P(1)=3$, so the potential has quartic leading coefficient $\left. V/(1-x)^2\right|_{x=1}\,[3/(2w(1))]^2$ in field displacement, in $h^2$ units, with $V=q-gw$. Since $1-x\asymp a^{-6}$, no positive transfer survives. The counts $18026-18(557)=8000$, $18026+62(557)=52560$ give $h^2\ell_P^2=360\pi/52560$ per inverse copy count. The total integral is $-2h\int_{-1}^1dy/a<0$, absolutely convergent; the domain argument above applies.

**.32b–d.** The four isolated stationary cells agree. Bounding $U_p$ by its controls and dividing by the interval for $1-2x$ in the first three gives $(6.5711531,6.5711551),(6.6127022,6.6127058),(6.5942766,6.5942827)$. The fourth is to the right of the pole; there $kw$ increases with $k$. $U_p(1/2)=329/2500$. The first cell sets the fixed-speed upper endpoint; the potential quotient remains positive through $33/5$ where $w(.1)<-.00348$. At contact $U_p''>6.77456$ but the canonical test is strictly negative, excluding that smooth realization. The local quadratic cutoff changes $U_p$ by $8xg$ to first order at contact; the strict margins away from contact and unchanged ends permit a genuine increase beyond this ceiling. No numeric increase follows.

**.33.** The $u_A=\sqrt y$ comparison is used only beyond $y=1$ on a monotone branch; the forcing is bounded strictly below zero there. End signs follow from completeness. For the test weight $f_J=(1-y^2)(1+2y^2/5)$, integrating $v''+3yv'+6v^2$ twice in $\tau$ produces the boundary $[f_Jv'-f_{J,y}v^2/2+3yf_Jv]$ and the stated quadratic against $dy$. At infinity the favorable derivative sequences suffice; a positive component cannot realize equality since $-3(f_J-yf_{J,y})/f_{J,yy}$ has a positive floor. Polynomial division gives J's $K=8.56457430379248\ldots$ (the remainder coefficient before integration is $1369/64$); $8.56457<K<8.56458$ follows already from alternating bounds for $\arctan(1/3)$ and $3.1415926<\pi<3.1415927$. The sign polynomial has coefficients approximately $(-4.81,-7.49,92.57,-28.86,-22.01)$ and is positive at one. Descartes and the zero integral at one justify every initial-segment comparison, not division by a sign-indefinite pointwise weight.

**.33a–b.** The finite endpoints of an increasing component have $v=0$ and the correct one-sided derivative signs. A small positive doubling indeed yields an interior increasing point whose component starts sufficiently low, possibly across zero. For the cusped weight the internal boundary is $-v^2/\sup|y|$, not positive. Its two half-integrals of the weight and twice the squared argument times the weight are $1/2+2d/3,1/6+4d/15$. This reproduces J's bound and $3$ times the rate bound $6.19393,8.87763$ at the two sample ratios. With $d=k^{-1/2}$, $J_d/k\to0$; $c_*\ge3\sup y^2$ therefore gives **liminf** at least nine. No finite universal cap on $k$ follows.

**.34** is the restored A argument in §1, not a new WEC gap. **.34a–c pass independently.** Here is a regular proof avoiding division by $y$ at the waist. Use exactly J's $b=\min(1/2,\sqrt k/48)$, $0<\epsilon\le\min(b/32,b^2/(8\sqrt k))$, $0\le m\le6$, $a(0)=1$. With primes now denoting $\tau$ derivatives solve

$$ y'=v,\quad v'=4e+ky(1-2y^2/3)-3yv,\quad
 e'=-3v^2/4+kmr/8,\quad r'=-myr,\qquad
 (y,v,e,r)(0)=(0,\sqrt k\epsilon,0,\epsilon^2). $$

**First integral.** $v^2-k(r+y^2-y^4/3)-8ye$ has zero derivative identically and starts at zero. Differentiating $v'$ gives J's third-order equation. Thus the lift is equivalent on this orbit, also at $m=0,6$; $v'(0)=0$, reflection makes $y,e$ odd and $a,v,r$ even. It gives the full density constraint and $N/h^2=mr$ without dividing by expansion. J's own formula for $v^2$ also follows by integrating $(v^2/y)_y$ after removing the initial pole.

**Independent bootstrap.** During the first increase to $b$, take the same trial bounds $k(\epsilon^2+y^2)/2\le v^2\le4k(\epsilon^2+y^2)$. The elapsed time is at most $\sqrt2\,y/(\sqrt k\epsilon)$. Integrating in $y$ gives

$$0\le\epsilon^2-r\le3\sqrt2\epsilon y^2/\sqrt k,\qquad
-\tfrac32\sqrt k\,y\sqrt{\epsilon^2+y^2}\le e\le\tfrac34\sqrt{2k}\epsilon y.$$

By the first integral the relative lower loss is at most $1/12+12b/\sqrt k+3\sqrt2\epsilon/\sqrt k<1/2$, and the upper excess at most $6\sqrt2\epsilon/\sqrt k<3$. This closes strictly; bounded regular variables and positive speed force the first hit. This route does not assume derivative limits, an analytic basin or the sign of the instantaneous energy derivative.

**Trap.** Up to the first hit the dissipated energy is at least $3\sqrt{k/2}\,b^2/8$ from $\int v\,dy$, gain at most $3\sqrt{2k}\epsilon b/4$. Subsequently, while $y\ge\epsilon$, the entire gain is $\le k\epsilon/8$ by $-r'=myr$, including $m=0$. The strict margin $3/(8\sqrt2)>3\sqrt2/128+3/64$ gives $e<-k\epsilon/4$ there. At a first return to $\epsilon$, the first integral instead forces $e\ge-k\epsilon/4$. Coercivity now gives bounded variables and continuation. Total dissipation is finite; on every limit orbit $mr=0$, $e$ constant, $v=0$, $y^2-y^4=r_\infty$. For $m>0$, $r\to0$ and $y\to1$. For $m=0$ the smaller equilibrium lies strictly between $\epsilon$ and $b$ since $y^2-y^4$ crosses $\epsilon^2$ there. At zero speed the energy has derivative $k(\epsilon^2/y^2-1+y^2)/8>0$ between $\epsilon$ and this root. Its energy is too high. Only the stated larger root remains.

**Consequences.** Density stays positive at finite times. The signs are 0000/1110/0000 below $m=2$, 0000/1111/0000 from 2 through 6. At $m=6$, $\phi'=\sqrt6\epsilon a^{-3}$ gives the free scalar. Radiation here is **residual**. The scale floor, positive limiting rate $Y_\infty$ on the right and reflection give completeness, achronality and smooth inextendibility as above. Bounded $v$ gives absolute convergence; the boundary term vanishes, leaving $-2\int H^2dt/a<0$. The residual integral is positive for $m>0$.

For explicit non-sampled bounds take $Y^2=(3+\sqrt{9+12\epsilon^2})/2$, $V_*=\sqrt{k\max(4(\epsilon^2+b^2),\epsilon^2+3/4)}$. Then $|y|\le Y, |v|\le V_*$ by the bootstrap and negative energy. Hence
$$1-2V_*/k-(2+4/k)Y^2\le\inf F\le1-(2+4/k)Y_\infty^2<0,\qquad
3Y_\infty^2\le c_*\le\max(3(V_*+Y^2),6(V_*+2Y^2)/k).$$
The central value $1-2\epsilon/\sqrt k$ is not the infimum. Before the hit use the bootstrap bounds on $e$; afterwards $|e|\le k(\epsilon+Y)/8$. With their common absolute ceiling $E_*$ take $V_1=4E_*+kY(1+2Y^2/3)+3YV_*$, $V_2=k(1+2Y^2)V_*+6V_*^2+3YV_1+3k\epsilon^2$. Then $D_j^{(\gamma)}\le(|\gamma|/\beta)^{j/2}V_j/(\sqrt k\epsilon)$. These are coarse upper bounds, not slow-variation claims: $c_*>3/2$ already defeats the joint cut. In these units $h^2\ell_P^2=360\pi$ divided by the Euler count below; a general ratio can require a finite shift.

## 4. Units, source checks and interpretation

With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, absorb $8\pi G_N$ into stresses. For real conformal scalars, Majorana fermions and vectors let
$$B_{\rm count}=n_s+11n_M/2+62n_v,\qquad A_{\rm count}=n_s+3n_M+\chi_{\rm vec}n_v.$$
Then $(\alpha,\beta)=\ell_P^2(A_{\rm count},B_{\rm count})/(360\pi)+(\Delta\alpha,0)$, with $\chi_{\rm vec}=-18$ (quoted zeta/point splitting) or $+12$ (dimensional). The **full** Lorentzian source action $+\kappa\int\sqrt{-g}R^2$ contributes $+2\kappa H^{(1)}$ physically, so $\Delta\alpha=-96\pi G_N\kappa$. This is not trace-free radiation. When $B_{\rm count}>0$, $h^2\ell_P^2=360\pi E/B_{\rm count}$, $h^2\Delta\alpha=L-EA_{\rm count}/B_{\rm count}$; the half-power exception with $E=0$ is unavailable. The negative-vector convention gives $\beta/|\alpha|\ge31/9$ for unshifted negative $\alpha$, not an arbitrary negative pair.

* With only scalars, the exponential, power vacuum optimizer and radiation power give $n_s h^2\ell_P^2/\pi=18,405,360$ and $n_s\sup R\ell_P^2/\pi=216,2160,4320$ respectively; shifts in $h^2$ units are $0,-5/8,-1/2$. The original, I, II, III give $167.0625,166.8954375,170.8344,170.113734$ in the same rate units at reference scale. Multiply by the common scaling when present. Curvature needs $6\max(g+2x)$ times the squared rate, not the time-product peak. For shifted scalars the last II and strict III interior magnitudes exceed $3.2132\,10^9/n_s,1.2206\,10^{10}/n_s$ in Planck mass-squared units. A's limiting rate gives $H^2\ell_P^2=360\pi/B_{\rm count}$, not necessarily a peak; its energy gives $|v|\le\sqrt{3k}/2$ and $\max(3,12/k)\le c_*$. At $k=9/4$ I get $c_*=16/3,\inf F=-25/9$, largest-length pair $(1/\sqrt3,9/8)$, by the logistic orbit.
* One vector plus $82,28$ scalars respectively gives $9/4$; $98,38$ gives 2. For II, $13411$ vectors plus $1066678,354868$ scalars give $h^2\ell_P^2/\pi=.00009,.000144$ before scaling and interior magnitudes above $1692,2708$ at the tight scale. A pure dimensional vector mixture gives $31/6$ in .30, $h^2\ell_P^2=.999(360\pi)/(62n_v)$. More copies lower Planck curvature, not the dimensionless diagnostic. Trace matching never selects a state.

**Primary texts opened** (numbers match [D §6](flat-frw-rigidity.md#6-comparison-and-primary-sources); no abstract-based comparison):

1. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), (3.2),(3.4),(3.6)–(3.9): independent state term, negative Euler coefficient, Majorana weights, not a flat state prescription.
2. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4), (2.6)–(2.11), (2.16)–(2.19), (2.27)–(2.28): one Dirac equals two Majoranas; both vector weights explicit. Pole regularity fixes their constant to half their counterterm parameter; continuation is closed.
3. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), (25)–(27): log entropy correction to horizon expansion corresponds to $2H/a+(\log f)'$ in affine time, not the independent cubic.
4. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2), Definition 1.3, Theorem 1.6(i) and following paragraph, Lemma 4.2(2) (4.7), proof before (5.4): finite synthetic dimension five is not given the added hypothesis in the printed statement, but that proof invokes weighted completeness. Weight $-\log f$ means $\int f\,d\ell$ divergent on **both** ends. At $\beta=0$ weighted null Ricci equals $N/(a^2 f)$; direct focusing with $1/3$ avoids inferring weighted completeness from positivity.
5. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2), Theorem 1 (3.4)–(3.5): complete flat/open slices, joint liminf distinct from existing independent-end integral of the **total** stress.
6. [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4), §VI Theorem 1, PDF p.11: complete generator and a transverse direction in the momentum kernel; both convergence signs become $\dot H\le0$ here.
7. [Santos et al.](https://arxiv.org/pdf/0708.0411v2), (6)–(8), (15a): opposite FRW scalar sign, positive action derivative and separate Hessian test. D uses $R-\alpha R^2/6$ at $\beta=0$, not their additional sign.
8. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p.3730, §§V–VI, [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), (3)–(9),(30)–(39): perturbatively expandable, no-particle branch, not D's exact solutions. I obtain $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ **from (9)**. Static unit cylinder gives $(-18,-6,+3)$ and $-2\beta_S$ instead of $-6\beta_S$ after division by three. The single contraction leaves the extra Ricci square in the trace; on Weyl-flat metrics the difference from $H^{(1)}/3$ is $-H^{(3)}+g_{ab}R^2/12$ with divergence $d(R^2/12)$. (30) supports cosh in (38), not (31)'s cosine. Squaring the proper acceleration with lapse and changing measure puts the cross term over lapse to power **four**, not three as printed in (39); their difference is second order around unit constant lapse. No inferred authorial correction.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), p.7 (2.4)–(2.5), pp.13–16 (3.6)–(3.14): same single contraction, reversed third tensor, radiation and cosmological term, division by nonzero scale derivative after (3.8). The minus in (3.12) does not yield the plus in (3.14). Journal edition unchecked.
10. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf#page=3), pp.438–441 (1),(2), mass definitions and (7): opposite signature and $R-2A=6H^2$ give the local $F$ at $\alpha=-M_S^{-2},\beta=H_S^{-2}$. Nonlocal terms remain; not a stability test.
11. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), Condition 1 and p.3: self-consistent total source, complete achronal line and sub-Planckian regime, not arbitrary assigned tensors.
12. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), (2.13a,b), (4.1)–(4.6b) and following paragraph: negative inverse-metric variation, reversed third tensor with compensating sign, $+12$; exclusion of the divergent closed vacuum root is extra.
13. [Anderson correction](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p.2695 lower entry: (3.3) starts at the beginning and only the time-symmetric bounce among asymptotically classical solutions has finite probability. The extracted inequality glyph is ambiguous; ratio direction **unchecked**. Not this null integral.
14. [Herzog–Huang accepted manuscript](https://link.aps.org/accepted/10.1103/PhysRevD.87.081901), (7)–(11), after (14), (21)–(23), also [v3](https://arxiv.org/pdf/1301.5002v3): flat-normalized Weyl-flat vacuum, total derivative removed; the bracket is $2H^{(3)}$.
15. [Pinamonti](https://arxiv.org/pdf/0806.0803v2), Lemmas 2.1, 2.3–4 and Propositions 3.1–2: weight-three tests, weight-one conformal scalar, commutator and wavefront transport on the slab, not the stress subtraction.
16. [Moretti v2](https://arxiv.org/pdf/gr-qc/0109048v2), (6)–(7), Theorem 2.1 (18)–(20), Appendix A pp.24–25 (55),(57),(59),(62): real part and full signed squared separation $s_g$, $U_0=1$ at coincidence. The literal spacelike pole $-1/(2\pi^2s_g)$ disagrees with $+1/(4\pi^2s_g)$, not a finite ambiguity. The conservation parameter $1/3$ cannot repair that input.
17. [Kontou–Meda](https://arxiv.org/pdf/2612.37425v1), (65),(69a), Proposition 3.1 (92), (119): half separation, $I=-H^{(1)}$, closed regular homogeneous isotropic massless scalar, chosen reference modes. No arbitrary negative radiation conclusion.
18. [Medved](https://arxiv.org/pdf/hep-th/0203191), (11),(12),(18),(21)–(24): Case B with three spatial dimensions, exponent four and radius $2/h$ yields the half power and negative radiation $-3h^2/4$ after absorption. The compact state does not automatically lift to Euclidean sections.
19. [Hack–Moretti](https://arxiv.org/pdf/1202.5107v1), Definition 2 and (5), p.7: $1/(8\pi^2\sigma_g)$ with $\sigma_g=s_g/2$. Matching the pole does not identify all finite terms.
20. [Décanini–Folacci](https://arxiv.org/pdf/gr-qc/0512118v2), (60)–(64),(101),(107a),(111),(144): remove the Feynman $i$ with $-i$; the conformal massless trace gives $(\Box R-E_4/2)/(2880\pi^2)$ here with a finite box shift available.
21. [Wen, public preprint](https://zenodo.org/records/25726430/files/Preprint.pdf), (5),(8)–(11),(A1),(A3); [supplement](https://zenodo.org/records/25726430/files/Supplement.pdf), (S1),(S6),(S9)–(S14), public files `6101c055a3b7`, `37ad1888b6c7`. I used these equations, not an asserted byte match to the linked mirror. Cubic torus duration one quarter period prevents any shorter translated chord. The full geometry has $a\ge1$, hence the same completeness and smooth inextendibility argument. Local $\alpha=0,\beta=2\alpha_W/M_W^2$; the temporal vector supplies negative enthalpy. Neither the entropy nor the response claim was tested.

**R14v6M3 — minor, compact changed model can be decided.** With Wen's period $L_W$, limiting rate $h_\infty$, positive direct density coefficient $d_W$ and Euler coefficient $\alpha_W$, (S6)'s alternating series and product give $0<1-\vartheta^3\le6e^{-t_W}$ for positive integration variable $t_W$. Thus $d_W/(12\alpha_W h_\infty^4)\le1440/(L_Wh_\infty)^4<1$ since $L_Wh_\infty=2\mathrm B(1/2,1/4)>8$. The transferred model's physical null sum is $(1-X_p)(4d_W/3-16\alpha_W h_\infty^4X_p)$, $X_p=\tanh^2(2h_\infty t)$. It fails near either end. The total and residual fail at the center before and after transfer, so both triples are 0000/0000/0000. This is about this source only.

**Conditional state.** For one conformal scalar and a fixed, conserved, germ-local flat-normalized prescription with D's specified trace, the difference from the matched local term is homogeneous traceless radiation. Splice $\log a$ in conformal time to a flat past preserving the local two-point germ. The radiation constant vanishes there, hence locally everywhere. The two occupation signs contribute $\int k_p^3 n(k_p)dk_p/(2\pi^2)\ge0$ physically. This is a valid implication, not an existence proof for the whole renormalization prescription or any vector state.

**Unavailable originals.** Publisher PDF requests for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339) were denied; [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) returned metadata, not equations. Unchecked; no priority finding.

## 5. Formal boundary and chronological audit

I retrieved all 40 static files from the [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs): the seven mapped inputs per project (Challenge, Main, Statements, comparator config, Lake file, manifest and toolchain) plus receipts. All matched local exports byte-for-byte; all mapped SHA-256s, accepted Challenge/Main hashes and sidecar match flags agreed. I compared the root strings through the proof delimiter ignoring whitespace and line comments, and checked key definitions in both chart solutions. Challenge's statement hole is not the submitted proof. All listed records report accepted, exit 0, run-file config; P denotes paranoid, other IDs plain.

| Project; Challenge → Main (SHA-256 prefixes) | Main line; receipts | Actual scope |
|---|---|---|
| [effective](../proofs/anec-effective-coupling/Challenge.lean#L277-L297) `1407629e2791` → [source](../proofs/anec-effective-coupling/src/Main.lean#L1538) `c8a4109196d2` | 1538; [57,58P,60P](../proofs/anec-effective-coupling/receipts.json) | `effective_coupling_rung` 2–4: equivalence, MC and rigidity (last two for nonnegative beta); 5 is chart MC at zero alpha, not metric rigidity. 8 needs nonpositive beta, positive scalar and both eventual signs. |
| [small](../proofs/anec-small-curvature/Challenge.lean#L291-L305) `3d5bbc73cff9` → [source](../proofs/anec-small-curvature/src/Main.lean#L1422) `f66adb512774` | 1422; [79,91P](../proofs/anec-small-curvature/receipts.json) | `small_curvature_rung` 1–3: unrestricted equivalence; rigidity and MC through $9/11$ only. |
| [A09b](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L38) `7073ea57295c` → [source](../proofs/anec-frw-rigidity-kernels/src/Main.lean#L578) `163415add80a` | 578; [150,152P](../proofs/anec-frw-rigidity-kernels/receipts.json) | I signs on positive $Y$; II global sign, monotonicity, constant case. No completeness-to-constancy step. |
| [A02c](../proofs/anec-wgh-mirror/Challenge.lean) `080fc447c952` → [source](../proofs/anec-wgh-mirror/src/Main.lean#L4435) `b0a682bc5780` | 4435; [374,376P](../proofs/anec-wgh-mirror/receipts.json) | Strict wedge negated small/Cauchy MC, not DEC or all-geodesic completeness. |
| [A08x.9](../proofs/anec-small-u-line/Challenge.lean#L10) `465d6d68836d` → [source](../proofs/anec-small-u-line/src/Main.lean#L10) `01d7a81261c9` | 10; [345,346P](../proofs/anec-small-u-line/receipts.json) | Whole scalar line, positive comparison, coercivity and both nonintegrable affine weights. |

The chart Challenges agree through line 223. Lines 19–64 match curvature, Hessian and model signs, 103–134 the globally defined affine curve, nonzero tangent and a.e. timelike competition, 158–221 smooth Lorentz/time conditions, all components, conservation, conformal pullback and existential NEC residual. `T_anom` does **not** require `Trad`. MC adds achronality and integrability and gives nonnegativity. Staticity needs neither; zero integral follows analytically. The predicates at 230ff use Schouten rank one plus metric versus all real generalized Ricci eigenvalues with nonzero vectors. Cosmic kernels at Main 909 and 966–970 use $11a/36,a/20$. No weak-sign, sharper bound, end classification, DEC, state or J result follows by reading extra clauses into these roots.

All configs target the corresponding `Challenge`/`Main` theorem, enable Nanoda and permit `Classical.choice`, `Quot.sound`, `propext`. Lean `v4.35.0`; all nine resolved manifest packages match across projects. Mathlib `inputRev` tag differs from the Lake commit request but resolution and reported export HEAD are `56a005855ea17e0b0958f73ec801ae140b0a1679`; the remaining resolved prefixes are plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. This is an input and record check, **not** a build, axiom audit or replay.

**Public order, UTC.** I checked dated public commit records and raw paper digests. Dec 12: `09bb91e` 05:42 v1 `8ad66b1d` and report → `73387c7` 08:25 reports 2–3 → [8c403a4](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) 09:11 both chart Challenges and proofs present together (all four exact files absent at immediate parent) → `fdf8f32` 19:14 v2 `d1d02bde` (no matching pair identified). Dec 13 `e867c76` 07:27 v3 `6115e189` with 4–5 before `ac59461` 19:54. Dec 28 `d7aaa10` 17:31 v4 `3b5a04e2` with 6–7; Dec 29 `a081c48` 08:38 v5 `4b1eb3f2` with 8–9; D is a different digest. [R23 historical 733](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/frw-anec-classification.md#L733) did overstate clause 5; [785](https://github.com/benbromhead/alcubierre_metric/blob/59691974d2637d05f1df7f778c56107c9203f075/research/papers/frw-anec-classification.md#L785) fixed it. That revision's 389 heading and 405–422 improved derivation differ; current 895 is corrected and 922 a v3 credit. Internal attempts 67–69 → 70 and 101,104,109,112,116,119 → 122 are reported history only. Raw failed runs, original lock/submission ordering and independent checker binaries are not authenticated by accepted-only exports; those historical executions are not publicly replayable.

## 6. Request decisions on D only

| Request | Disposition and recheck |
|---|---|
| R14a, a.1; S08a, .1, .4 | Addressed §§1,3,5: two-sided affine completeness, de Sitter cut and extension distinct. |
| R14b, R14v3M2; S08.7 | Addressed §4: containment of metric tests versus identical static conclusions. |
| R14c, R14M1, R14P2 | Addressed §6 with [4]'s printed/proof distinction; decline unconditional imported splitting. |
| R14M2, R14P1; S08b, .2 | Addressed §§3–5: $9/11$ recorded; $9/7$ and $9\sqrt3/(4+3\sqrt3)$ (strict via the quotient) analytical. Sharp global value still open. |
| R14M2.1, .2, .3 | Respectively separate optimization valid; capped joint envelope valid; two-jet obstruction limited to that method. |
| R14v3M1, R14v4M2 | Uniform strict gain valid; $2349/1183$ superseded by the closed-band proof, not a new receipt. |
| R14v3P1, P2, P3 | Original scalar peak and endpoint mass pass; zero positive allowance passes; mixture and full shift pass. |
| R14v4M1, E1 | Earlier strict versus weak endpoint and v3 versus later snapshot distinguished in §7. |
| R14v4M3, P5 | II and final scaling pass; I's earlier $1/12500$ included in $3/20000$, not transferable to II. |
| R14v4P1, P2, P3 | Weak sign passes; state only conditional; minimizing power interval and smooth turn pass. |
| R14v4P4, P4a, P4b, P4c; S08e, .8; S10d, .7, S10e, .8 | Scope, varied quantifiers, notation, actual tests and numbered sources addressed locally. Generation-specific brackets, peaks, masses, allowances and closed duration/sign guards retained. Shared map still needs M1. |
| R14v5M1, R14v5P3; S08c, .5 | End proof now passes §4.1, including negative corner/equality; do not alter guarded formal statements. Closed shifted half-floor is a separate whole-axis strip test for $2\beta+4\alpha>0$. |
| R14v5M2, P2, M2a, M2b | §7 pinned historical link fixed; §6 now reaches mirror tests 388–403; §5.1 repeats zero-beta qualifier. |
| R14v5P1, E1, E2, E3 | Interior floors pass; .29–30 WEC/DEC pass; .20–24 comparisons and both contacts checked above, sharp transfer decimals not needed; both historical R23 bracket locations preserved. |
| R14v6E1, R19v6E4, R23v5E10; R19v5E5, R23v4E7; R19v4E1, R23v3E13–14 | Flat WEC/DEC corrected here, synchronize sibling maps per M1. No closure of unrelated sibling requests. |
| R2, S10b, .6; R3, S10.1; R5 | Counts/units and regime pass; joint amplitude plus both variation tests exclude nonconstant complete fixed-law solutions; signs addressed with refinements M2–M3. |
| R4, R6; S08d, .3 | Domain cuts and continuations distinguished; no all-extension inference. |
| R7, S10a, .2; R9, S10c, .3, .10 | Retain one flat-led FRW map, not a duplicate paper. Conditional cosmology, not propulsion, stationary P05 or a reproducibility theorem. |
| S08.6, S10.9, S11a, .1 | Partial: [10] and [13] text above; inaccessible originals and ambiguous glyph remain unchecked. |
| S11b, .1, .2, .2a–e, .3, .4 | Scoped comparisons only: [7] separate signs, [9] printed sign, [8] perturbativity and equation-only map, contraction, divergence, lapse and first variation, [12] branch, [17] closed prescription. No authoritative corrections inferred. |
| R1, S12b, S10.4 | Partial: static inputs, ordered revisions and independent reduction checked; independent pinned replay and private provenance remain open. |
| S12a, S10.5 | Correctness role and calculation here only. Require separate digest-matched physical-relevance review; no reliance on it here. |
| R8, S12c | Hold. Require human QFT-on-curved-spacetime review before submission and renewed checks for changed bytes. |

## 7. Attached independent calculations

I wrote and ran these standard-library calculations in an isolated Python 3.12.3 evaluation, not Lean. **Reproduction command:** feed each Python block separately to `python3 -I -` on standard input, without optimization. No files, network, packages or imported evidence code needed. Variables inside code are local to that calculation. The first block assumes nonzero scale, homogeneous cosmic-time jets, signature $(-+++)$ and the curvature convention of D (1); `d,b,c,u` are successive Hubble derivatives, `A,B` here are coefficients, `w` in the fluid part is the second normalized rate derivative. The off-constraint formula uses nonzero rate; the final invariant does not. The second uses $0\le x\le1$, the exact III and .32 speeds and the three stated multiplier bands. It uses rational Bernstein controls with dyadic subdivision, scaling each child row by a common power of two, pruning only strictly same-sign rows for root isolation. Decimal rendering is for display only. These are identity and inequality checks, not a numerical evolution or proof of global existence.

<details>
<summary>Metric, conservation, monotone quantity and fluid lift</summary>

```python
from fractions import Fraction as Q
class L(dict):  # sparse Laurent polynomials; constant first
    def __add__(p,q):
        z=L(p)
        for i,c in poly(q).items():
            z[i]=z.get(i,0)+c
            if not z[i]: del z[i]
        return z
    __radd__=__add__
    def __neg__(p): return L((i,-c) for i,c in p.items())
    def __sub__(p,q): return p+-poly(q)
    def __rsub__(p,q): return q+-p
    def __mul__(p,q):
        z=L()
        for i,c in p.items():
            for j,d in poly(q).items():
                e=tuple(a+b for a,b in zip(i,j)); z[e]=z.get(e,0)+c*d
                if not z[e]: del z[e]
        return z
    __rmul__=__mul__
    def __pow__(p,n):
        if not n: return poly(1)
        if len(p)==1:
            i,c=next(iter(p.items())); return L({tuple(n*a for a in i):Q(c)**n})
        assert n>0
        return p*p**(n-1)
    def __truediv__(p,q): return p*poly(q)**-1
def poly(v): return v if isinstance(v,L) else L({(0,)*8:Q(v)}) if v else L()
X=[L({tuple(int(i==j) for i in range(8)):1}) for j in range(8)]
def diff(p,rates):
    return sum((c*n*L({i:1})*v/X[j] for i,c in poly(p).items()
                for j,v in enumerate(rates) if v and (n:=i[j])),L())
a,H,d,b,c,u,A,B=X  # a,H,Hdot,Hddot,H3,H4,alpha,beta
D=lambda v:diff(v,[a*H,d,b,c,u])
P=lambda i,v:L() if i else D(v)
I=range(4); G=[poly(-1)]+[a**2]*3
g=lambda i,j:G[i] if i==j else L()
C={(i,j,k):(P(j,g(i,k))+P(k,g(i,j))-P(i,g(j,k)))/(2*G[i])
   for i in I for j in I for k in I}
R={(i,j):sum(P(l,C[l,i,j])-P(j,C[l,i,l])+sum(
    C[l,l,m]*C[m,i,j]-C[l,j,m]*C[m,i,l] for m in I) for l in I) for i in I for j in I}
tr=lambda t:sum(t[i,i]/G[i] for i in I)
s=tr(R); assert not s-6*(d+2*H**2)
h={(i,j):P(i,P(j,s))-C[0,i,j]*D(s) for i,j in R}
rr={(i,j):sum(R[i,k]*R[k,j]/G[k] for k in I) for i,j in R}
T={(i,j):-A/6*(2*h[i,j]-2*g(i,j)*tr(h)+g(i,j)*s**2/2-2*s*R[i,j])
   -B*(rr[i,j]-s*R[i,j]*2/3+g(i,j)*(s**2/4-tr(rr)/2)) for i,j in R}
assert not tr(T)-A*tr(h)+B*(s**2/3-tr(rr))
rho=3*(H**2-B*H**4+A*(d**2-6*H**2*d-2*H*b))
N=-2*d+4*B*H**2*d+A*(12*d**2+6*H*b+2*c)
for i,j in R:
    assert not R[i,j]+g(i,j)*(-s/2)-T[i,j]-(rho if i==j==0 else (N-rho)*g(i,j))
J=2*H-(B+9*A)*4/3*H**3-2*A*(b+6*H*d)
assert not D(rho)+3*H*N
assert not D(J)-3*H*J+N+6*H**2-4*(B+9*A)*H**4
print('16 components, trace, conservation, Omega: exact')
y,v,w,r,k,m=X[:6]  # normalized rate, first/second derivatives, density, ratio, exponent
R0=y**2-y**4+(v**2-6*y**2*v-2*y*w)/k
dt=lambda z:diff(z,[v,w,k*(1-2*y**2)*v-6*v**2-3*y*w+k*m*r/2,-m*y*r])
energy=(v**2-k*(r+y**2-y**4/3))/(8*y)
assert not dt(R0-r)
assert not dt(energy)+3*v**2/4-k*m*r/8-k*v*(r-R0)/(8*y**2)
print('fluid constraint derivative, off-constraint energy remainder: exact')
E=X[6]
acc=4*E+k*y*(1-2*y**2/3)-3*y*v
flow=lambda z:diff(z,[v,acc,0,-m*y*r,0,0,-3*v**2/4+k*m*r/8])
assert not flow(v**2-k*(r+y**2-y**4/3)-8*y*E)
assert not flow(acc)-k*(1-2*y**2)*v+6*v**2+3*y*acc-k*m*r/2
print('regular energy lift at the waist: invariant and differentiated acceleration exact')
```

Observed output:

```text
16 components, trace, conservation, Omega: exact
fluid constraint derivative, off-constraint energy remainder: exact
regular energy lift at the waist: invariant and differentiated acceleration exact
```

</details>

<details>
<summary>Multiplier bands, strict speed III, and J .32–.32c</summary>

```python
from fractions import Fraction as Q
from math import comb,lcm
class Z(tuple):
    def __new__(cls,v):
        a=list(map(Q,v)) if isinstance(v,(list,tuple)) else [Q(v)]
        while len(a)>1 and not a[-1]: a.pop()
        return tuple.__new__(cls,a)
    def at(p,j): return p[j] if j<len(p) else 0
    def __add__(p,q):
        q=Z(q);return Z([p.at(i)+q.at(i) for i in range(max(len(p),len(q)))])
    __radd__=__add__
    def __neg__(p): return Z([-i for i in p])
    def __sub__(p,q):return p+-Z(q)
    def __rsub__(p,q):return q+-p
    def __mul__(p,q):
        q=Z(q);a=[0]*(len(p)+len(q)-1)
        for i,b in enumerate(p):
            for j,c in enumerate(q):a[i+j]+=b*c
        return Z(a)
    __rmul__=__mul__
    def __pow__(p,n):return Z(1) if not n else p*p**(n-1)
    def __call__(p,t):
        a=0
        for b in reversed(p):a=a*t+b
        return a
    def d(p):return Z([i*c for i,c in enumerate(p) if i] or [0])
    def div(p):  # exact division by 1-x
        assert not p(1);return Z([sum(p[:j]) for j in range(1,len(p))])
x=Z([0,1])
def controls(p,depth,roots=False):
    n=len(p)-1
    row=[sum(p[i]*comb(j,i)/comb(n,i) for i in range(j+1)) for j in range(n+1)]
    D=lcm(*(a.denominator for a in row))
    def visit(z,h,idx):
        if roots and (min(z)>0 or max(z)<0):return
        if h==0:
            if roots:
                assert z[0]*z[-1]<0 and sum(a*b<0 for a,b in zip(z,z[1:]))==1
                yield idx
            else:yield min(z),max(z)
            return
        left=[];right=[]
        for j in range(n,-1,-1):
            left.append(z[0]<<j);right.append(z[-1]<<j)
            z=[a+b for a,b in zip(z,z[1:])]
        yield from visit(left,h-1,2*idx);yield from visit(right[::-1],h-1,2*idx+1)
    rows=list(visit([int(a*D) for a in row],depth,0)); D<<=depth*n
    return rows if roots else (Q(min(a for a,b in rows),D),Q(max(b for a,b in rows),D))
def bounds(p,d=6):return tuple('%.12g'%z for z in controls(p,d))
M=Q(13091,5000);T=3*M/4
for lo,hi,s in [(Q(2,3),Q('.867'),Q('2.5')),(Q('.867'),Q('.877'),Q('2.31')),(Q('.877'),1,Q('2.25'))]:
    K=lo+(hi-lo)*x; ZK=(M+Q('1e-6'))*K-(4*s-1-s*s)/(3*s)*((1+T)*K-T/2)
    p=s*(2*K-ZK*(2*K-1)); J=2*p*K-K**2-p**2*Q(1,4)-3*s*K*(M*K-ZK)*(2-2*K)
    print('row',*[bounds(q,4)[0] for q in (ZK,M*K-ZK,s*(2-ZK)-Q(67,125),J)])
def flow(P,L,E):
    g=(1-x)*P; z=g**2-6*x*g-4*x*g*g.d();q=3*(x-E*x**2+L*z)
    return g,-z.d(),-q.d()*Q(1,3),q
P=Z([1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102])*Q(1,10**6)
L=Q('.20430778');E=Q('.47253815');g,U,w,q=flow(P,L,E)
print('III',bounds(g.d()),bounds(q-g*w)[0],bounds(w,10)[0],bounds(2*P*w,10)[0],bounds(6*L*(g+2*x),10)[1])
P=Z([45,16,6,8])*Q(1,25)
for k in [Q(9,2),Q('6.57'),Q('6.6')]:
    g,U,w,q=flow(P,1/k,1); V=q-g*w
    print('32',k,bounds(w,5)[0],bounds(V.div().div(),5)[0],float((6*g*w-2*q)(Q(1,10))))
roots=controls((1-2*x)*U.d()+2*U,24,True);print('cells',roots)
j=roots[0];cell=(x+j)*Q(1,2**24)
C=2*x*g*U.d().d().d()+(3*g+12*x*g.d()+9*x)*U.d().d()
print('contact',bounds(U.d().d()(cell),0),bounds(C(cell),0))
```

Observed output:

```text
row 1.38102205556 0.364444611111 0.24440392 0.00472850633133
row 1.60469822266 0.665281177335 0.345353806662 3.04597165311e-05
row 1.59233899598 0.703822404019 0.0135847291667 0.00225702409918
III ('-2.3206333805', '-1.600929') 1.58238555 3.86508623779e-08 1.76770051104e-07 2.47974948975
32 9/2 0.0245366643951 1.3104 -0.3577265442717696
32 657/100 0.000132643658588 1.46465753425 -2.9559400878573765
32 33/5 -0.00357742141336 1.46618181818 -2.981614134730752
cells [1614819, 4587341, 6183871, 9473076]
contact ('6.77456002564', '6.77456769219') ('-11.2762878662', '-11.2762386475')
```

</details>
