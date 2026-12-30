<!-- review: correctness a16904c0e7394bc586535147a11c545895bda8b1d0515f5e4a49453465a5dba8 -->
# Complete flat Friedmann charts v7 — independent correctness report

**Verdict: retain the classification and strict bracket at their stated tiers; hold submission.** FlatCorrectVII, GPT-6.3 Astra, correctness agent, not human peer review. I found no counterexample to the main results. The timing of limits matters in the later comparison; the last decimal of a separate sampled offset is not reliably resolved. Require independent pinned replay and human review by a **QFT-on-curved-spacetime specialist** before submission.

**Abstract.** I tested the unreduced law without extra radiation, smooth positive scale on all cosmic time, full Euclidean sections, global residual NEC and one affine null geodesic complete both ways **in that chart**. Universal staticity holds analytically for precisely $\alpha=0$ or $\beta+9\alpha\le0$; under residual WEC or DEC replace the first alternative by $\alpha\le0$. The recorded amplitude test $9/11$ implies $F\ge2/11$; the exponential can pass but lacks a past end. I recover $117819/59273<c_{\rm flat}<2.47975$ for the free-coefficient nonstatic infimum, not a sharp threshold. Strict III has $\inf F=-.76230742$ and shorter-length second norm $1.14429136\ldots$, far from the simultaneous $0.1$ tests. On a distinct expanding orbit the separate journal's shorter-length limits are $2$ and $3.04885297\ldots$; no state, perturbative selection or stability result follows.

**Evidence lock.** I independently hashed [D, flat v7](flat-frw-rigidity.md) as in the marker, and [J, A08a.34j–m, lines 1–53 including LF](../../logs/20261230T190002Z.md#L1-L53) as `6b3f1df639957a567576b8a59ecfdf07397ec2bad3819a7a780c191774789322`. J is **not** D. The original-project paper available to me was v6.1, not v7; no copy of that 19:00 file at the corresponding original-project path. I used the assigned matching bytes here. Earlier evidence: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [reports 8](flat-frw-rigidity.review8.md) / [9](flat-frw-rigidity.review9.md) `ee7feb2ddbf6/fdcc811dd54c` concern v5; [10](flat-frw-rigidity.review10.md) / [11](flat-frw-rigidity.review11.md) `4408bbd03964/e3cae34a2588` concern v6.1 only. December 30 logs [04, including closeout](../../logs/20261230T040002Z.md#flat-review), [05](../../logs/20261230T050002Z.md#incoming-flat-comparison), [08](../../logs/20261230T080002Z.md#second-term-in-the-flat-curvature-cost), [15](../../logs/20261230T150002Z.md#comparing-first-visits), [16](../../logs/20261230T160002Z.md#a-common-scalar-subtraction-on-two-cosmologies), [17](../../logs/20261230T170002Z.md#incoming-evidence): `f717d400b929, 8d56a596c326, 2518270b463b, 870577114fee, bf52a33ae664, f6b748533303` respectively. Hashes are SHA-256 prefixes unless full. No other current assessment used; no evidence code executed.

| Symbol | Meaning in this report |
|---|---|
| $a,t,H,h,\ell$ | Scale, cosmic time, $\dot a/a$, positive rate unit, normalized affine clock $d\ell=a\,dt$ |
| $G,T^Q,S_{\rm cl}$ | Total, prescribed local term, residual $G-T^Q$; subscript r on a split means after radiation transfer |
| $\rho,p,N$ | Residual density, pressure and sum |
| $A,B,R,U,f,F$ | Time and spatial mixed Ricci eigenvalues, scalar, $R/6$, $1-\alpha R/3$, $f-2\beta H^2$ |
| $c_*,D_j^{(\gamma)}$ | Supremum of the three absolute products (4); $\lvert\gamma\rvert^{j/2}\Vert\partial_t^j\dot H\Vert_\infty/\Vert\dot H\Vert_\infty$ for $j=1,2$ |
| $b_9,\Psi,J_H,\Omega$ | $\beta+9\alpha$, primitive (12), numerator in (13), $J_H/a^3$ |
| $L,E,x,P,g,w$ | Actual $\alpha h^2,\beta h^2$; for polynomial flows $(H/h)^2$, speed factor, $(1-x)P$, $N/(2h^2g)$ |
| $k,K,\tau,s,y,v,u,r$ | Positive $\beta/\alpha$, $\sqrt k$, $t/\sqrt\beta$, $t/\sqrt\alpha$, $\sqrt\beta H$, $dy/d\tau$, $dy/ds=v/K$, $\beta\rho/3$ |
| $z,m,V,d,W_d,U_d$ | $\sqrt{3/2},\sqrt3/2,y^2-y^4/3$, initial $v$ of a symmetric load, first-rise $v^2$ and $v$ at height $y$ (subscript zero denotes expanding A) |
| $Y,y_*,e,\ell_P$ | First maximum of $y$ on A when present, height of minimum $F$, J's normalized dissipating energy, $\sqrt{G_N}$ |

Other subscripted variables retain the cited equation's meaning. In particular $K$ here is **not** D §4.2's capped ratio. The journal's speed symbol is replaced by $u$, never pressure.

## 1. Reduction, signs and end attacks on D

The attached polynomial computation starts with the diagonal metric and all indexed Christoffels. I get $A=3(\dot H+H^2), B=\dot H+3H^2$, $R=A+3B$, Schouten $H^2g_{ab}/2-\dot H(dt)_a(dt)_b$. Distinct metric coefficients would give a rank-four difference of two rank-at-most-one tensors. This includes Einstein points: the repeated Ricci eigenvalue is **not** the Schouten coefficient. The time entries of the first and third tensors are $-6H\dot R+3R\dot H,-3H^4$. In the null projection $H^{(3)}_{ll}=-2H^2R_{ll}$ for null tangent $l$. I find
$$
 \rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H),\quad
 N=-2F\dot H-\ddot f+H\dot f,\qquad \dot\rho=-3HN.
$$
Conservation is polynomial through the waist. It is $f$ in the Hessian, not $F$. The null equation conserves nonzero $a\,dt/d\ell$; reorientation and normalization give both infinite $\int a\,dt$ ends. The second affine derivative of $f$ is $(\ddot f-H\dot f)/a^2$; the cubic in (8) removes exactly $4\beta H^2\dot H$.

**Focusing and overlap.** In (9) the cross term is negative times the signed weight. The bound at $9/11$ gives $f\ge8/11$, absolute weight at most one and $1/20$ in the affine Riccati inequality. For $\beta\ge0,F>0$, (10) gives $11/36$ without a uniform floor. Integrating the reciprocal in the direction retaining strict sign excludes any nonzero value. Whole-axis comparison with the spatial and scalar inequalities separately gives $3|\beta|H^2,12|\alpha|H^2\le c_*$ (otherwise reciprocal escape), whence $F\ge1-c_*$. At $(L,E)=(.1,.05)$ the exponential gives $(1.2,.5)$ for $(c_*,F)$, so containment before imposing the remaining hypotheses is one-way. It is not a strict inclusion of rigid solutions.

With $\beta\ge0,F\ge0$, a zero of $f$ has zero derivative and propagates both ways by the twice-integrated local supremum contraction; if $f>0$ the last quadratic coefficient after completion stays at least $11/9$. Identical zero is possible only at zero $\beta$; the scalar Riccati equation excludes poles and one-ended equilibria, leaving the complete half power at positive $\alpha$. For $\alpha>0$ the sign test on $\dot H>0$ controls $(\dot U/a)^{\displaystyle\cdot}$ there, not everywhere. Orient toward increasing $a^4\dot H$; propagation, then $\dot a\ddot a\gtrsim a^3$ and $\dot a^3\gtrsim a^4$ prevent a whole positive component extending forever. For negative $\beta$ the weak-sign equality alternative would make $U$ constant and $F=0$ on that component despite varying $H^2$. The remaining negative signs follow below.

**End proof, including unbounded rates.**

* At $\alpha=0$ clipping where $F>0$ yields a nonincreasing locally AC rate (zero derivative a.e. on level sets); either strict sign costs an affine end. For negative $\alpha$ and bounded rate, preceding and following unit bump means bound monotone $\Psi$. Then $\dot H\in L^2$ and translated oscillations vanish. Each connected end cluster set is in a finite polynomial fiber, even at $\beta=0$. Limiting rates have opposite weak signs by completeness. At $\beta H^2\le3/2$ the cubic gives the reverse ordering of $\Psi$ limits, forcing equality and constancy.
* For $b_9\le0$ orientation of (13) reduces a nonzero $\Omega$ to $J_H\le-\epsilon a^3$ on a future tail. For positive $\alpha$ a nonnegative local maximum contradicts $\dot B>0$ there. An eventually nonnegative rate gives $(a^3)^{(3)}\gtrsim (a^3)^2$ with lower derivatives eventually nonnegative, impossible by summable doubling times. On the remaining contracting tail $z_a=-H$ has liminf zero. Either arbitrarily low local minima exist or after a low record it cannot rise again; in the decreasing case use first upward hits of negative derivative levels approaching zero. This supplies $z_a,\dot z_a\to0,\ddot z_a\ge0$ on a sequence, enough for the upper density limsup. Monotonicity gives $\rho\le0$. In fact $(\dot z_a-3z_a^2/2)^{\displaystyle\cdot}\ge z_a(1-\beta z_a^2)/(2\alpha)+\dot z_a^2/(2z_a)$. The primitive stays negative by finite-time escape; its finite increase gives integrable contraction and its lower bound excludes large $z_a$. Bounded derivative then gives $z_a\to0$ and a positive scale floor, incompatible with translated means of $J_H$ tending to zero.
* For negative $\alpha$ with finite future $\Psi$, the derivative terms in translated means are $o(1+|H|)$ by unit oscillation, dominated even by linear polynomial growth when $\beta=0$. This bounds $H$ and the polynomial-fiber argument gives convergence. Bounded means of $J_H$ plus bounded unit ratios of $a$ now supply an **upper** scale bound. Completeness gives limiting $H=0$, hence $\Psi\uparrow0$. The derivative and unit averages of $\dot H+3H^2/2$ are bounded, so $\dot H$ is bounded. In the estimate for $\int H$, integrating $\ddot H/(2-4\beta H^2/3)$ by parts costs bounded endpoints and $O(\int\dot H^2)$; the $H\dot H$ term has a bounded primitive. This supplies the missing lower scale bound, the same contradiction.
* In the divergent case I get $J_H+\Psi=6A_- H(\dot H+2H^2)$ and $\partial_{s_e}\mathcal E_e=\delta_e u_e n_e-4p_e\mathcal E_e/3$. Here $R_e>0$ bounds positive $u_e$, not necessarily its magnitude. Energy is bounded above by dissipation above a fixed ceiling; $\partial_{s_e}u_e^2\le1/(4A_-)$ bounds growth. For $12A_-u_e^3>1$ put $d_e=1/(6A_-u_e)$. At the cap $v_e=d_e-2u_e^2<0$ the lower bound for twice the energy is $(d_e+u_e^2)^2\ge v_e^2/4$; going more negative preserves the inequality. The smaller positive range follows directly from $\beta\le9A_-$. Integrating the positive part therefore controls $A_-\int_+ v_e^4$ by $O(1+I_e)$. Internal positive-component boundaries have $R_e=1$; even infinitely many components are harmless by absolute integrability of the log derivative on each compact. Only an upper terminal log bound is needed. Thus $\int_+u_e=O(1+I_e+\sqrt{s_e(1+I_e)})$.
* Vanishing unit costs would give uniform smallness of $u_e$ on the last halves by the one-sided square bound. There $v_e,R_e$ are bounded, $\int n_e\to0$, and $v_e$ has bounded variation. Integration by parts in $\int v_e(u_e)_{s_e}$ gives $\int v_e^2\to0$, then $\int p_e\to0$. Testing the second equation against a compactly supported unit-mass function would give $0=-\delta_e$. No strict quartic term is needed: **$b_9=0$ is covered**. For $I_e\ge\epsilon_e s_e$ the affine density is polynomial times exponential decay; otherwise the positive-part cost is at most $O(\epsilon_e+\sqrt{\epsilon_e})s_e+o(s_e)$ against a linear absolute-rate gain. Choose the cutoff small once. The two estimates apply pointwise, not just along subsequences or on a final single branch.

**Converse and stronger signs.** Outside that wedge choose reciprocal power $d_b$ on the required side of three. The tail bracket tends to $b_9>0$; the central bracket has the required sign before large scaling. At $\alpha<0,\beta>0$, if $\beta H^2>1$ orient toward growing magnitude. Density nonnegativity gives the outward inequality with plus drag by weakening the actual sign; at zero speed acceleration is positive. The barrier $\partial_t|H|=k_a|H|^2$, $k_a(3+2k_a)<d_a$, is crossed and cannot be recrossed downward. The bounded-rate test now applies. At positive $\alpha$ use the DEC powers for negative ratios greater than $-9$, the half power at zero and expanding A for **every** positive ratio. No positive-density premise belongs to this map.

## 2. Amplitudes, scales, tensor tests and domains

Equation (14) adds **positive** $4(1-r_m)\beta H^2\dot H$ to the numerator derivative for cubic fraction $r_m$. With D's $v_m,z_m,s_m,M,\zeta$, I recover determinant $2v_m-1-v_m^2/4-3s_m(M-z_m)\zeta$. The capped-ratio case one gives an inequality, not coefficient equality, but $\zeta+\xi\le1,\xi\le1$ suffice. Concavity along each upper segment reduces the test to the two endpoints and join. The left gap times the envelope denominator is $3s_m10^{-6}$; the right follows from $67/125>4-2\sqrt3$ and the affine endpoint checks. At $M=13091/5000$ I get least join controls $.004728506331\ldots,.00003045971653\ldots,.00225702409917\ldots$. Positive determinant with bounded trace controls the squared corrected expansion; exponents are constant along each orbit. Finitely many **closed** bands allow a common increase, giving the **strict** lower bound. The two-jet identity at $189/95$ has discriminant $400-4(59)(7)=-1252$. Perturb into slack with nonzero rate, then vary the second derivative and solve for the third with $N=0$. This defeats the pointwise family only.

For $a=\cosh^\nu(ht)$ use $(\dot H/h^2,H^2/h^2)=(\nu,0),(0,\nu^2)$ for all three signed products and $F$. For $\nu>1/3$ the center and scalar end cost at least $12\nu^2/(6\nu-2)\ge8/3$; equality fixes $\nu=2/3,L=1/2$ but allows $9/8\le E\le4/3$. At $1/3$ the center fails; below it the central time product exceeds $9/2$. The signed sech field reverses velocity smoothly; the constant-field limit does not determine its mass. The minimizers have $\inf F=-8(1+E-9/8)/9$, the half exception costs $3$ with $F=0$, the unit radiation power costs $6$ with $\inf F=-3$. For any power the derivative pair is $(4\sqrt{|\gamma|h^2}/(3\sqrt3),2|\gamma|h^2)$. Denominators in nonzero profiles must be finite and positive; assign zero to the identically zero profile, no length to a zero coefficient. These are **comoving ratios of suprema**, not pointwise ratios or control in every frame.

The polynomial calculation uses $\rho/(3h^2)=x-Ex^2+L(g^2-6xg-4xgg_x)$ and $w=-(\rho/(3h^2))_x$; the latter identity extends through the waist. I distinguish central and quarter-point **lower probes** from norms. Reference scales below; a common rescaling multiplies $c_*,1-\inf F$ and both last-column entries.

| Speed | $c_*$ and active term | $\inf F$ | Shorter-length $(D_1^{(\alpha)})^2,D_2^{(\alpha)}$ |
|---|---|---|---|
| Original | $(2.4929,2.493)$ scalar | $-.753125$ | $>.341,\ \ge1.2138885$ |
| I, .999 included | $2.489523609375$ time | $-.751371875$ | $>.3406,\ \ge1.2126746115$ |
| II | $2.4842169$ time | $-.77436$ | $>.3254,\ \ge1.1600115048$ |
| Strict III | $(2.47974946,2.47974949)$ scalar | $-.76230742$ | $(.3195775,.352722),\ =1.14429136389127987284$ |
| .30, $4.5\le k\le6.17$ | $5.3946$ time | $1-4L-1.998$ | $>.2277,\ >.746$ |

On III, $6L(g+2x)$ at $.8775$ exceeds the time maximum $2.47974931813245$; its upper control is below $2.47974949$. The **different** strict pair gives $w>3.86508\cdot10^{-8}$ and $(\rho-N/2)/h^2>1.582$. The normalized signed second derivative's least control is its center value, larger in magnitude than the positive upper control $.380762$. The **norm** follows, not merely a sample. Multiplying both tabulated quantities by $E/L$ gives the longer-length squared first and unsquared second tests, so $D_1^{(\beta)}>.8597,D_2^{(\beta)}>2.6466$ there. For .30 interpolate in $L$, not $k$. The simultaneous $c_*\le9/11$, both active lengths and both orders $\le.1$ already forces flat staticity by amplitude. This is not an effective-theory error estimate.

**Split and scalar.** Changing the split subtracts $4C_r/(3a^4)$ from $N$. An old zero or the original speed's faster-than-radiation decay defeats any positive transfer. At $P(1)=2$ the normalized margin, not the limiting null sum, stays positive for the stated sufficient transfers. The factor $J_r=a^4(1-x)$ satisfies $(\log J_r)_x=(2-P)/g$; the stated lower estimates $.8$ (I–II), $.6$ (III) and $2Pw$ controls suffice, e.g. $.75(.6)(1.76\cdot10^{-7})>7.5\cdot10^{-8}$. II's four allowances do not exchange between scales. The density gap loses only $C_r/(3a^4)$. The whole-angle inverse works under strict normalized slack; a minimizing contact is different since $n=\sum_i(\partial_{ht}\phi_i)^2=0$ gives $\partial_{ht}^3 n=-9(H/h)\partial_{ht}^2 n$ from the canonical equations. Decline sharp transfer or general smooth saturation from positive-margin calculations. The analytic endpoint argument for $P(1)=2$ does not cover .30 at nonzero transfer.

At fixed negative $C_r$ the half power with $h^2\le |C_r|$ and $\max(|L|,|E|)\le.001$ gives $c_*\le.003$, $\inf F\ge.9985$, longest variations at most $.02435,.002$, positive changed null sum at finite times and a density gap. This **changes** the law. At zero coefficients $C_r=-3h^2/4$ leaves a vacuum residual; the unit power instead has unbounded $a^4\dot H$. The original small half-power model needs $\alpha\le0, 2\alpha+\beta\le0$ for NEC, then $\beta\ge0$ for WEC and DEC and $\beta\le0$ for SEC, by factoring its null sum and testing density, pressure gap and trace reversal at center and limit.

**Global NEC/WEC/DEC/SEC**, in this order; 0 fails somewhere, ? not determined. For isotropic sources test the null sum, then additionally $\rho$, $2\rho-N$, $3N-2\rho$ respectively. Any complete nonstatic flat profile has $\dot H>0$ somewhere (otherwise an affine end fails); thus $G$ and, under residual NEC, the model both fail all four. The strict negative-$\alpha$ powers have negative maximum density and satisfy SEC. For positive $\alpha$, $5/2<d_b<3$, the minimum density is the limiting one and the gap is decreasing or concave with positive center, giving DEC iff WEC. Central SEC has sign of $\alpha h_\infty^2 d_b(5-2d_b)-1<0$.

| Profile or split | $G$ | residual | assigned model |
|---|---|---|---|
| Constant | 1111 | 1111 | 1111 |
| Positive-pair exponentials of D, also full extension | 1110 | 1110 | 1110 |
| Zero-coefficient exponential / unit bounce | 1110 / 0000 | 1110 / 0000 | 1111 |
| Half exception, minimizing powers, §5.2 WEC powers and same-rate coincidences | 0000 | 1110 | 0000 |
| Strict negative-$\alpha$ powers | 0000 | 1001 | 0000 |
| Strict positive-$\alpha$ powers, $\beta h_\infty^2\le1$ / above | 0000 | 1110 / 1000 | 0000 |
| Polynomial rows, also specified positive transfers; changed negative-transfer half power; positive constant loads below | 0000 | 1110 | 0000 |
| Small half power before negative transfer | 0000 | 0000 | parameter test above |
| Expanding A; unit radiation power through complete transfer | 0000 | 1111 | 0000 |
| [21] with and without direct positive radiation in model | 0000 | 0000 | 0000 |
| Five compared round witnesses; small pulse lenses / their two ambient pulse continuations | 0000 | 1110 / 0000 | 0000 |
| Only residual NEC given | ???? | 1??? | ???? |

Pure radiation alone is 1111 for nonnegative density, otherwise 0000; unspecified state ????. The residual need not be matter. Vacuum residual $-\rho g_{ab}$, zero residual and a conformal vacuum state are distinct.

**Cuts.** Straight conformal lines minimize Euclidean distance against AC timelike competitors. For the powers, flows, A and static chart, a positive scale floor bounds **all** affine velocities by spatial momentum and norm; finite intervals bound positions too, so smooth continuation holds. A short geodesic from inside to a boundary point in a convex normal neighborhood precludes proper connected smooth extensions of equal dimension. The exponential at $(.05,.05)$ passes with $.6,.7,0,0$ for amplitude, coupling and variations but $\ell>-1/h$. Its full hyperboloid is complete by the linear ambient geodesic equation, smoothly inextendible and achronal on null lines since finite arcs are shorter than $\pi$; it is not a complete flat slicing. The [round comparison](closed-frw-rigidity.md#32-sufficient-tests-on-the-whole-axis-analytical) `fee2c88a4ead` needs the whole-axis strip and length restriction, negative $\alpha$ and global signs. WEC through $17/6$, $9/11$ through $51/2$, and the two shifted floors joining at $5/14$ are not flat bounds. Full spheres remove hemisphere escape; conserved momentum norm and scale floor give continuation and the same no-extension argument. The five recipes' reported floors below $.09$, costs above $1.8$ and variation pairs exceeding $(.30,.37)$ or $(.24,.15)$ exclude the joint test; I compared the scope, not a fresh enclosure of five families.

The [pulse](small-curvature.md#73-domain-achronality-and-the-natural-extension) `4b04cd0f03f0` and [mirror](non-frw-anec-counterexamples.md#L414-L430) `27b568b424d1` lose homogeneity. Proper open images are not proper maps. Complete straight lines lie on sheets while other directions lose an end; the ambient continuations preserve achronality and have infinite null lengths by conformal lower bounds. The first transverse cubic is $-1$ at one and decreasing through two; a small tilt gives negative contraction. On the mirror the first cosine zero gives transverse excess coefficient $-12$. Order-one relative second tests are not FRW norms. The ambient sign failure does not exclude alternative completions. For the compact [21] comparison the duration is a quarter period, preventing a shorter translated lift; the lower-scale momentum argument and smooth inextendibility apply there too. No state on a quotient is assumed to lift to a chosen state on its cover.

## 3. Large ratios: D versus the later arguments

**D §5.2 and R14v6E1–E3.** In [the early calculation](../anec/round1/frw.md#L21-L22) and [audit](../anec/round1/verify-frw.md#L48) zero labels **spatial curvature**, and their coefficient parameter is $1/k$. A is not A′. With $y=u_A^2$ the zero-density equation gives $\partial_\tau^2u_A+3u_A^2\partial_\tau u_A=ku_A(1-u_A^4)/4$. After any departure time a negative energy sublevel traps the positive arm away from zero. Only $(1,0)$ is invariant on the limiting zero-loss set. Since $H>0$, conservation gives zero pressure, not merely zero density. Past exponential departure gives a positive scale floor and $H\sim\mathrm{const}\,e^{t/\sqrt\alpha}$, as also suggested by $(1+\alpha\Box)R=0$ at linear order. Future growth and bounded speed give an absolutely convergent total integral $-2\int H^2dt/a<0$ by parts. The future rate diverges as $\beta\downarrow0$; this is not branch selection. I recover $|v|\le Km$, $\max(3,12/k)\le c_*\le\max(3(Km+3),6(Km+6)/k)$ and $-5-(2Km+12)/k\le\inf F\le-1-4/k$. When $\|v\|_\infty<k/16$, integrating $2v\partial_\tau v$ to $y=1/2$ gives $\|v\|_\infty\ge\sqrt{3k}/8$. Differentiating the speed equation with $|v/y|\le K$ gives D's two derivative ceilings. The logistic member [22] has $c_*=16/3,\inf F=-25/9$, longer norms $(1/\sqrt3,9/8)$ and total $-6/(5\sqrt\beta)$ with unit past scale. The assignment is existence, not the old table's exclusivity claim.

For any competitor let $M_+=\sup v$. Nonincrease of the rate is impossible. If $M_+^2+9M_+<3k/4$ then $M_+<k/12$. Thus $\partial_\tau(a^3\partial_\tau v)>0$ on rises below half positive height. Orient to have positive heights. A rise through zero can be reversed to have nonnegative speed derivative there; take starts **strictly above** zero. Otherwise use the last hit of a small level before its first doubling. A rise between them starts at zero speed or has finite integrated speed back to the infinite past, giving smaller earlier speeds. The mean value theorem supplies arbitrarily small positive starts $s_A$ with $v>0,\partial_\tau v\ge0$. From each the rise reaches half height. Here $kr(s_A)\le k(s_A^2-s_A^4)+v(s_A)^2$ and $r$ cannot increase. Integrating $[(v^2-kV)/y]_y=-6v-kr/y^2$ cancels the large $yv(s_A)^2/s_A$ term. The lower bound after dropping the initial square tends uniformly on $[1/2,z]$ to $y^2[k(1-y^2/3)-6M_+]>0$, preventing finite or asymptotic stalls. Send starts to zero at **fixed** ratio at $z$ to contradict the assumed inequality. The time product bounds $3M_+$ even if the supremum is not attained. This and A give leading fixed-ratio cost $3Km$ under each of NEC, WEC, DEC.

**R14v6E4, 08:00 .35b–c, analytical.** For costs $\le3Km+10$ the backward estimate from $z$ gives $v^2\le kV+O(Ky)+v(s_A)^2+ks_A^2$, using $r\le r(s_A)$, not $r\ge0$. Since $\sqrt V\ge y/\sqrt2$, the $O(Ky)$ term costs only $O(1)$ in speed uniformly. The return to the forward inequality costs at worst $v(s_A)^2-6z^2v(s_A)\ge-9z^4$ besides the integral of the envelope and errors that vanish with the start. No common component as $K$ varies is needed. On A the first visit dominates even negative subsequent speeds in absolute value by energy loss. The loss $6y\int_0^y v$ is at most $3Ky^3$; thus $v=K\sqrt V+O(y^2)$ through $z+.1$. Near $z$ the next correction to $v+y^2$ is $y^2-3y[1-(1-y^2/3)^{3/2}]/\sqrt V$. Its bounded slope against the leading quadratic deficit costs $O(K^{-1})$ at the maximum. The other two products are separated at leading order. This gives the same constant $9(1-\sqrt2)$ on both sides. It is not a finite-ratio optimizer result.

**R14v6E5, 15:00 .35d–i, outside D.** I find the comparison and prefactor defensible with the stated order of limits:

1. Positive constant $r=d^2/k$ uses regular initial data $(y,v,\partial_\tau v)=(0,d,0)$. Zero initial data would be static, not A. The first integral $W_d=d^2+kV-6y\int_0^y U_d$ follows since $W_{d,y}(0)=0$. To $b=\min(1/2,K/48)$ the loss relative to $d^2+ky^2$ is at most $6b/K$, plus quartic cost $b^2/3$. At $b$ the energy $(v^2-d^2-kV)/(8y)$ has lost at least $3Kb^2/(8\sqrt2)>Kd/4$ for the specified small loads. It decreases at rate $-3v^2/4$, cannot return to $d/K$ and excludes the smaller equilibrium by the increasing zero-speed potential to that root. The upper limit and reflection give complete DEC examples. All later heights are covered by the first rise: a return to its peak would require regained energy. At a repeated height later absolute speed is smaller.
2. For $D_W=W_d-W_0$ every zero has derivative $-d^2/y$. In (1) the exponential stays bounded below near the origin while $U_d+U_0\le d+2Ky$ gives logarithmic divergence at fixed small height as $d\downarrow0$. Thus $D_W<0$ above that height for small loads. A coincident terminal zero would have negative limiting derivative, impossible from below. Below that height take the height small first so the products stay below A's cost. This yields strict improvement at **every** fixed positive pair.
3. At large $K$ and $0\le d\le K$, through $7/5$ one has $W_d\ge d^2+ky^2/4$ from the same loss bound. For $d\le1/32$ the global barrier applies and the envelope gap outside $[1,7/5]$ leaves just $3\max(U_d+y^2)$ there. For a competitive unrestricted history take $d=v(s_A)$. The initial quotient $(v^2-W_d)/y$ is at least $-ks_A$, the forcing at least $-ks_A^2/y^2$, and damping nonnegative. Hence $v^2\ge W_d-2ks_Ay$, sufficient to reach $7/5$ and compare costs with error $O(Ks_A)$. For $d\ge1/32$ the integral in (1) is $O((1+\log(K/d))/K)$ so no improvement. First take $s_A\to0$ for fixed $K$; continuity at zero follows from $d^2\log(K/d)\to0$. Differentiating twice in $q_d=d^2>0$ gives the linear equation for $W_{d,q_dq_d}/y$ with strictly positive integrated forcing $3W_{d,q_d}^2/(2U_d^3)$, since $W_{d,q_d}(0)=1$. Strict convexity of the **square** suffices by testing a midpoint maximizer. This proves uniqueness of a minimizing load, not of unrestricted histories.
4. Put $\Lambda_d=\log(K/d)$, $b_f(y)=\sqrt{1-y^2/3}$. The first relative error in $U_d/(K\sqrt{(d/K)^2+V})$ is $O(y/K)$ uniformly to $7/5$, since the denominator squared dominates $d^2+ky^2$ up to a fixed factor. This **factor of height** prevents a logarithmically amplified normalization error. To leading order (1) gives $D_W/d^2=1-3y\Lambda_d/K+O(K^{-1}+\Lambda_d/K^2)$. At a vacuum maximizer improvement requires $\liminf\Lambda_d/K\ge1/(3z)$; any trial $d=K\exp(-a_dK)$ with $a_d>1/(3z)$ gains order $d^2/K$ at its own maximizer, beating loads exponentially smaller even allowing the factor $1+\Lambda_d/K$. This traps the optimal logarithmic ratio.
5. For that ratio, both maximizing heights are $z-3/(2K)+O(K^{-2})$ by $k y(1-2y^2/3)=3\int_0^y U_d+yU_d$. In $2K\int_0^y (U_d+U_0)^{-1}$ the linear model contributes $\Lambda_d+\log(2y)+1/2+o(1)$ by hyperbolic substitution. Restoring $b_f$ adds $\log[2/(1+b_f(y))]$ by an integrable $O(y)$ difference. The inner exponent times $K$ converges uniformly by $L^1$ domination to $3\int_t^y b_f^{-1}$; its quadratic remainder costs $O(\Lambda_d/K^2)=o(1)$. The lower-limit term costs $O(1/K)$ because $\int_0^t b_f^{-1}=O(t)$. Thus at either maximizer the damping contributes $-\pi/(2\sqrt2)$ to the integral and the peak shift contributes $1/(2z^2)=1/3$ to the offset. I obtain $c_0=1/3-\log[4z/(1+1/\sqrt2)]+\pi/(2\sqrt2)$ and prefactor $(9\sqrt2/4)e^{-2c_0}$. Sandwiching with the two maxima avoids differentiating the maximum; comparison with the trial offset $c_0$ excludes unbounded offsets in either direction. This is an analytical check, no numerical onset, priority or uniqueness beyond this family. D correctly stops short of asserting it.

## 4. J only — separate challenge to A08a.34j–m

With derivatives in $s$, $u^2=V+8ye$, $e'=-3u^2/(4K)$ and $u'=u^2/(2y)+y(1-y^2)/2-3yu/K$. Dissipation strictly orders repeated visits, so the first positive speed at fixed height minimizes $F=1-(2+4/K^2)y^2-2u/K$ there. At a turning point use continuity, not division by speed.

**.34j.** For $K<3/2$ the first speed $v=Ky-3y^2/2+o(y^2)$ starts below $Ky(1-y)$ and cannot cross it upward: the comparison residual is $2K(3-2K)y^3(1-y)>0$. It cannot stop below one either. Equality is logistic. Thus $F$ decreases to the unattained $-1-4/k$. For $K>3/2$ the future focus forces crossings, hence the first turn has $1<Y<\sqrt3$. The potential increases above one so later turns are lower. Along the first rise the sign of $-F'$ is the sign of
$$
 T_*=u^2/(2y^2)+(2K+1/K)u+(1-y^2)/2 .
$$
Positive through one, negative at the turn. At any zero $u'=-(2K+4/K)yu<0$ and $(T_*)_u>0,(T_*)_y<0$, so only one zero, with a strict downward crossing. This establishes the unique global minimum before the first turn. A further check: for $K\le3/2$ the three products are bounded by replacing $v$ by $Ky(1-y)$; even $Ky+(1-K)y^2$ is increasing on $[0,1]$. Therefore **$c_*=12/k$** there by the terminal values. Above the cutoff the focus crosses the limiting level of each signed product, so the largest limiting product is strictly exceeded. These are A-only refinements, not assertions about the fixed-ratio optimizer.

**.34k.** The exact loss $(6y/K)\int_0^y u$ is bounded by $3y^3/K$ and forces first visits on every fixed compact interior interval for large $K$. Extending by zero after the turn, domination by height gives integral limit one. At the turn $Y-Y^3/3$ has limiting derivative $-2$ as a function of height; hence $K(\sqrt3-Y)\to3$. The root equation gives $u_*=O(1/K)$; uniform interior convergence excludes accumulation below $\sqrt3$, so $Ku_*\to1/2$. On the shrinking remaining interval the envelope gives uniformly small speed, so $u'\to-\sqrt3$. Integration of $d(u^2)/dy=2u'$ to the endpoint gives $K^2(Y-y_*)\to1/(8\sqrt3)$. I recover $K(\min F+5)\to12\sqrt3$ and $K^2(F(Y)-\min F)\to1-1/2=1/2$, where $F(Y)$ is evaluated at zero speed.

**.34l–m.** The all-visit denominator tends to $m$ from the envelope and its first visit at $z$. The two expressions for $u'$ bound it between $y(1-y^2)/2$ and $y(1-2y^2/3)$ up to uniform $O(1/K)$, including small heights. Absolute limits are bounded by $\sqrt3$, reached asymptotically at the first turn. Differentiation gives $u''=(1-2y^2)u-3(2u^2+yu')/K$. The leading squared envelope $(1-2X)^2X(1-X/3)$, $X=y^2$, has derivative $(1-2X)(3-20X+8X^2)/3$ and largest value at $(5+\sqrt{19})/4$. The first visit realizes the limit. Hence $D_1^{(\alpha)}\to2,D_2^{(\alpha)}\to3.048852971267\ldots$ and multiplication by $K^j$ gives the other length. Return peaks cannot invalidate this argument.

**R14v7M1 — minor, J only, numerical resolution.** Preserve the word “sampled.” My event-localized last scaled offset at $K=1000$ is about $.497409$, rounding to $.497$ rather than J's grid $.498$. I do **not** infer an erroneous sample: a missed turn by half a $.00004$ step can change the scaled answer by about $6K^2(.00002)^2=.0024$ from the quadratic height loss alone. Compute the zero of the speed and the zero of $-F'$ separately before quoting event decimals, or retain the table only as grid observations. This is not an objection to the limit or a required addition to D.

## 5. Trace, units and primary checks

With $\hbar=c_{\rm light}=1$ multiply physical stress by $8\pi G_N$. The traces of the two tensors in (1) are $-6\Box R$ and $E_4/2=R^2/3-R_{ab}R^{ab}$. Thus the physical box and Euler weights of the field list lead to
$$
 (\alpha,\beta)=\ell_P^2(n_s+3n_M+\chi_{\rm vec}n_v,\ n_s+11n_M/2+62n_v)/(360\pi)+(\Delta\alpha,0).
$$
Real conformal scalar, Majorana (two per Dirac) and vector counts; $\chi_{\rm vec}=-18$ in the quoted point-splitting/zeta prescription and $+12$ dimensional. The **full Lorentzian source** $+\kappa\int\sqrt{-g}R^2$ gives $+2\kappa H^{(1)}$ physically by minus twice inverse-metric variation, hence $\Delta\alpha=-96\pi G_N\kappa$; halve for a half coefficient. This is not the radiation constant. With Euler count $n_E$ and box count $n_B$ above, $h^2\ell_P^2=360\pi E/n_E$, $h^2\Delta\alpha=L-En_B/n_E$ when $n_E>0$. No nonempty such spectrum has $\beta\le0$; unshifted negative $\alpha$ requires the negative vector choice and $\beta/|\alpha|\ge31/9$.

* Scalars only: the equal exponential, vacuum power minimizer and unit radiation example give $n_s h^2\ell_P^2/\pi=18,405,360$, shifts $h^2\Delta\alpha=0,-5/8,-1/2$ and scalar curvature suprema $216,2160,4320$ in units $\pi/n_s$. Original, I, II and III give $167.0625,166.8954375,170.8344,170.113734$ in the same rate units at reference scale; multiply both coefficient products by any common scaling. Curvature uses $6\max(g+2x)$, not a time-product peak. One vector plus $82,28$ scalars gives $9/4$; $98,38$ gives 2. A's limiting $H^2\ell_P^2=360\pi/n_E$ is not a peak prescription.
* For the canonical residual $\phi_{\rm phys}=\phi/\sqrt{8\pi G_N}$, $\mathcal V_{\rm phys}=\mathcal V/(8\pi G_N)$, so the second-derivative conversion is multiplication of dimensionless curvature by $h^2\ell_P^2$. Endpoint values in $h^2$ units are $P(1)(3-P(1))$; I–III give 2. I independently substituted the three dyadic probes into D §5.2 and obtained floors $-9168$; $-17566,-50307,-739301,-5987302$; $-22840383$. These are **samples**, not minima. At the last II scale the magnitude exceeds $3.2132\cdot10^9/n_s$ for shifted scalars and $1692,2708$ for one copy of the two listed II mixtures. On III, $26823037$ vectors with $2117276906,699662456$ scalars respectively give $h^2\ell_P^2=(4.5,7.2)10^{-8}\pi$ unshifted. Even with $\sup R\ell_P^2<2.75\cdot10^{-6}$ the samples are below $-3.228,-5.166$. More copies change the Planck ratios, not the amplitude, variations or coupling crossing. No statement about coupled perturbation spectra follows.

**R14v6E7.** For the transported massless scalar on the causally convex slab, field weight one and test weight three transport positivity, commutator and wavefront condition, not a stress subtraction. At fixed trace and finite choices, a conserved isotropic traceless discrepancy has constant $a^4\Delta\rho$. Cut off $\log a$ outside an interior conformal collar on an auxiliary whole axis. The vacuum discrepancy vanishes in its flat past and hence everywhere there; the germ transfers back. The two occupation signs give physical density $\int k_p^3 n(k_p)dk_p/(2\pi^2)\ge0$, not negative radiation. This uses the same germ-local normalized prescription and usual state-difference operator, not arbitrary stress freedom. As a cross-check the change of $3X^2-3UY+6H\dot U$ from flat to round at the same scale history is $6/a^4$: the shifts in the curved expressions for squared rate, defocusing and scalar-sixth are $a^{-2},-a^{-2},a^{-2}$, so all linear terms cancel. The resulting $1/(480\pi^2a^4)$ physical density **difference** cannot fix the absolute subtraction. No Maxwell state inferred.

**Primary texts personally opened.** Numbering follows [D §6](flat-frw-rigidity.md#6-comparison-and-primary-sources). Scope is equation comparison, not priority. No reliance on abstracts.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), pp. 9–11 (3.2),(3.4),(3.6)–(3.9): state part separate, negative Euler sign, Majorana weights; not a state for this chart.
2. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), pp. 7–9 (2.6)–(2.11),(2.16)–(2.19), p. 11 (2.27)–(2.28): Dirac weights, both vector choices; Euclidean pole regularity fixes their constant to half the counterterm parameter, continuation is closed de Sitter.
3. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), pp. 14–15 (25)–(27): horizon log entropy expansion corresponds to $2H/a+(\log f)'$ in affine time at zero $\beta$, not an independent cubic.
4. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Definition 1.3, Theorem 1.6(i) and next paragraph, Lemma 4.2(2) (4.7), p. 20 proof before (5.4): at synthetic five, weight $-\log f$ gives $R_{ll}-f''/f=N/(a^2 f)$ for $\beta=0$. The printed statement does not add weighted completeness there; the conformal argument invokes it. Pointwise positivity alone is no weight-divergence criterion for both $\int f\,d\ell$ ends. Direct focusing uses $3(\sigma^2+2\theta^2)-(\sigma+2\theta)^2=2(\sigma-\theta)^2$ and avoids the issue.
5. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), p. 5 Theorem 1 (3.4)–(3.5): complete flat/open spatial slices and null ends, joint liminf versus existing independent-end **total** integral; no residual sign result.
6. [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4), p. 11 §VI Theorem 1: Bianchi I complete generator and transverse momentum-kernel convergence, both reducing to $\dot H\le0$ here.
7. [Santos et al.](https://arxiv.org/pdf/0708.0411v2), pp. 2–3 (6)–(8),(15a): opposite scalar convention, separate Hessian and matter inequalities. The $\beta=0$ Jordan polynomial here is $R-\alpha R^2/6$; no independent Hessian sign.
8. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI and [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954,1957–58 (3)–(9),(30)–(39): perturbatively expandable branch with matter caveat, cosh in (38), not the cosine in (31). From the **equation** (9) I obtain $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. The unit static cylinder instead gives tensor times $-18,-6,+3$ and coefficient $-2\beta_S$ not $-6\beta_S$ after division by three. The printed single contraction leaves an extra Ricci square in the trace; on Weyl-flat metrics the difference from one third the first tensor is $-H^{(3)}+g_{ab}R^2/12$, divergence $d(R^2/12)$. Squaring proper acceleration and changing measure puts the mixed term over lapse to power four, not three in (39). The difference contains lapse derivative times lapse minus one, invisible at first variation at unit lapse. No authorial correction presumed.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), p. 7 (2.3)–(2.6), pp. 14–16 (3.8),(3.12)–(3.14): single contraction, opposite third tensor, division by nonzero scale derivative; the minus in (3.12) does not propagate to the printed plus. Not D's turning-point treatment.
10. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf), scanned pp. 438–441 (1),(2), scales on p. 439, (7) and following zero: opposite signature; $R-2A=6H^2$ maps the local factor to $F$ with $\alpha=-M_S^{-2},\beta=H_S^{-2}$. Nonlocal terms remain, so no stability test imported.
11. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), pp. 2–3 Condition 1 and before Lemma 1: self-consistent total stress, achronal complete geodesic and sub-Planckian regime, not merely assigned tensors.
12. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), pp. 9,14–16 (2.13a,b),(4.1)–(4.6b): negative inverse variation, reversed third with compensating sign, $+12$ choice; rejecting the divergent closed vacuum root is additional.
13. [Anderson notice](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 lower entry, scan `2d27ae1a6216`: I read the rendered final inequality as $(\beta/\alpha)>3$. Lower limit of (3.3) is the beginning, and only the time-symmetric bounce among asymptotically classical solutions has finite probability. No conversion of these symbols or identification with ANEC.
14. [Herzog–Huang accepted manuscript](https://link.aps.org/accepted/10.1103/PhysRevD.87.081901), (7)–(11),(21)–(23): flat normalization, no total derivative; four-dimensional bracket $2H^{(3)}$ gives $-H^{(3)}/(2880\pi^2)$ for one scalar, not every scheme.
15. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2), Definitions 1.1–2, Lemmas 2.1–4 and Propositions 3.1–2: conformal operator, weighted propagator and microlocal transport as used above, not stress normalization.
16. [Moretti v2](https://arxiv.org/pdf/gr-qc/0109048v2), pp. 5–6 (6)–(7), 8–9 Theorem 2.1 (18)–(23), 24–25 (55),(57),(59),(62): real part and unit coefficient with full signed square $s_g$ give literal spacelike pole $-1/(2\pi^2s_g)$ rather than the mode integral $1/(4\pi^2s_g)$. A finite change or conservation parameter cannot remove that singular difference.
17. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1), (65),(69a),(88)–(90), Proposition 3.1 (92)–(95),(119): $I=-H^{(1)}$, regular homogeneous isotropic massless conformal **closed** scalar with chosen modes; no unrestricted signed flat radiation.
18. [Medved](https://arxiv.org/pdf/hep-th/0203191), pp. 10,12 (11),(12),(18),(21)–(24): Case B, three spatial dimensions, exponent four and radius $2/h$ give the half power and negative radiation $-3h^2/4$ after absorption; compact sections.
19. [Hack–Moretti](https://arxiv.org/pdf/1202.5107v1), p. 7 Definition 2 and (5): $1/(8\pi^2\sigma_g)$ for half-square $\sigma_g=s_g/2$, agreeing with [17]'s leading pole only.
20. [Décanini–Folacci v2](https://arxiv.org/pdf/gr-qc/0512118v2), pp. 3–4 (3),(6)–(9), 8–9 (60)–(64),(68),(70)–(71), 11–12 (101),(107a),(109)–(111), 17–18 (136a,b),(144). Rendered labels (6),(136a) use **upper** indices; (7) varies lower indices and (8d) converts with minus. Kinetic term needs minus twice inverse variation; volume term in inverse variation of the square is negative, opposite (136b). Use expansions. Remove $i$ with $-i$; (70) adds $+2g_{ab}v_1$ inside $1/(8\pi^2)$ before traced-coefficient elimination in (71). Trace $(\Box R-E_4/2)/(2880\pi^2)$ gives equal positive coefficients for zero extras; (144) permits the indicated box shift. No correction to another edition asserted.
21. [Wen](https://zenodo.org/records/25726430/files/Preprint.pdf), pp. 2–3 (5),(8)–(11), (A1),(A3); [supplement](https://zenodo.org/records/25726430/files/Supplement.pdf) pp. 2–4 (S1),(S5)–(S6),(S9)–(S14), `6101c055a3b7/37ad1888b6c7`. Zero box, $\beta=2\alpha_W/M_W^2$, $c_*=6\beta h_\infty^2$, $\inf F=1-2\beta h_\infty^2$, derivative pair $(8h_\infty\sqrt\beta/(3\sqrt3),8\beta h_\infty^2)$. Direct radiation is **positive**. The alternating series and product give $0<1-\vartheta^3\le6e^{-t_W}$, so $d_W/(12\alpha_W h_\infty^4)\le1440/(L_Wh_\infty)^4<45/128$ since the period times limiting rate exceeds eight. Thus the added model's physical null sum $(1-X_p)(4d_W/3-16\alpha_W h_\infty^4X_p)$ is negative already at $X_p=1/2$, residual negative at the center. Vector negative enthalpy is not residual NEC. No entropy or response audit.
22. [Mukherjee, Paul, Maharaj & Beesham v1](https://arxiv.org/pdf/gr-qc/0505103v1), pp. 3–4 (2)–(9) and choice after (9): (7) times $K_3$ gives $\beta=K_3,\alpha=-6K_1$, so $K_1=-2K_3/27$ gives $9/4$. Differentiating (8) with additive $b_L$ and exponential $z_L$ yields numerators $b_Lz_L,b_Lz_L(b_L-z_L)$ up to common factors; normalize before using (9). First contraction in (4) has twice D's coefficient. This is a prior geometry and equation, not the whole tensor, field dictionary or stability argument.

**Unchecked originals.** Direct publisher PDFs returned 401 for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) and [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339); [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) returned HTML, not a checked primary equation. No priority or journal-error finding.

## 6. Formal and revision boundary

I fetched the anonymous [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) and compared **40/40** static inputs with the local exports: Challenge, Main, Statements, comparator, Lake file, resolved manifest, toolchain and receipts per project. Seven mapped hashes per project, accepted Challenge/Main digests and build-sidecar flags agree. I compared root declarations through the proof delimiter modulo line comments and whitespace. Each listed record reports accepted, exit 0 and run-file configuration. P = paranoid, otherwise plain; digests in Challenge/Main/receipt order.

| Root and statement | SHA-256 prefixes | Main line; receipt IDs; scope |
|---|---|---|
| [effective_coupling_rung](../proofs/anec-effective-coupling/Challenge.lean#L277-L297) | `1407629e2791/c8a4109196d2/9d1376f55344` | [1538](../proofs/anec-effective-coupling/src/Main.lean#L1538); 57,58P,60P; 2–4 equivalence, MC and staticity, last two nonnegative beta |
| [small_curvature_rung](../proofs/anec-small-curvature/Challenge.lean#L291-L305) | `3d5bbc73cff9/f66adb512774/f1e06cf6d01d` | [1422](../proofs/anec-small-curvature/src/Main.lean#L1422); 79,91P; 1–3 equivalence unrestricted, staticity and MC through $9/11$ |
| [frw_rigidity_kernels](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L38) | `7073ea57295c/163415add80a/142dff53681d` | 578; 150,152P; I conditional signs, II monotonicity under global signs and constant case, not the end proof |
| [wgh_mirror](../proofs/anec-wgh-mirror/Challenge.lean) | `080fc447c952/b0a682bc5780/c021c805e6ab` | 4435; 374,376P; negated small/Cauchy MC in the strict wedge, not DEC or all-ray completeness |
| [u_line_rigid](../proofs/anec-small-u-line/Challenge.lean#L10) | `465d6d68836d/01d7a81261c9/fdc6c35963b3` | 10; 345,346P; scalar whole line, positive comparison, coercivity, divergent inverse-square weights |

The chart Challenges agree through line 223. Lines 19–64 specify curvature, Hessian and stress signs; 103–134 the complete affine curve, nonzero tangent, AC competition and integral; 158–221 smooth Lorentz/time conditions, all sixteen equations, conformal pullback without surjectivity, conserved symmetric stresses and existential residual NEC. The law tests the residual of the assigned stress; identifying it with $G-T^Q$ uses the field equation. No extra radiation required. The actual predicates at 230ff are the Schouten decomposition and all real generalized Ricci eigenpairs, not a component bound. MC adds achronality and integrability and gives nonnegativity; staticity needs neither. Equality follows from vanishing. The cosmic weights are $11a/36,a/20$ at Main 909 and 966–970. Effective 5 is **MC**, not all-metric rigidity at zero alpha (the zero-coefficient exponential is admissible but curved); 8 separately assumes nonpositive beta, positive scalar and both eventual derivative signs. No weak-sign, sharpened, end, DEC, state or journal result inherits these receipts.

Configs target the respective Challenge/Main theorem, Nanoda enabled, allowed `Classical.choice`, `Quot.sound`, `propext`. Lean `v4.35.0`. Across all five the Mathlib input tag differs from the Lake commit request but resolution and reported export HEAD are `56a005855ea17e0b0958f73ec801ae140b0a1679`. Other resolved pins agree: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. Allowed axioms are policy, not an audit; a Challenge hole is not a proof. No proof jobs, build, kernel or clean comparator replay here. Internal attempts 67–69 → 70 and 101/104/109/112/116/119 → 122, original lock order, raw failures and checker builds are **internal-only, not historically replayable** from the accepted records.

**Public order, UTC December 2026.** I checked public commit dates and raw file digests. 12th 05:42 `09bb91e` v1 `8ad66b1d` and report → 08:25 `73387c7` reports 2–3 same draft → 09:11 [8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) both chart Challenges and Mains already together with matching digests → 19:14 `fdf8f32` v2 `d1d02bde` (no matched pair identified). 13th 07:27 `e867c76` v3 `6115e189` and 4–5, prior to 19:54 `ac59461`. 28th 17:31 `d7aaa10` v4 `3b5a04e2` and 6–7; 29th 08:38 `a081c48` v5 `4b1eb3f2` and 8–9. Interrupted `dde03a6e99ac` is journal history, not the 30th 04:43 [f7a2b1b](https://github.com/benbromhead/alcubierre_metric/tree/f7a2b1ba27d3e9d1136106d3d0ab544a8175c853/research/papers) v6.1 `c80606bb9f8176992830262afff824da7b6dbb8d4b9e0412a5fac424d91c0814` and 10–11. Track A's old line 733 overstated clause 5; `5969197` line 785 corrected it, despite an older bracket heading at 389 than the derivation at 405–422. Later `f7a2b1b` line 895 is corrected and 922 a v3 attribution. The actual [Track A](frw-anec-classification.md#L109-L123) `9ae404ab3394` at `4f955b7` 08:45 and [FRW v7](frw-classification.md#33-comparison-map) `8ba4a7acba89` at `b6f0ba6` 15:33 both include the exact flat WEC/DEC frontier. D here is a separate local revision, not an independently established public release.

## 7. Dispositions on D only

“Addressed” is a scoped finding, not a vote for submission or closure of any sibling review. Suffixes within a row keep their indicated prefix.

| Request | Decision |
|---|---|
| R14a, a.1; S08a, .1, .4 | Addressed §§1,3,5: two-sided chart geodesic, exponential cut versus full extension. |
| R14b, R14v3M2; S08.7 | Addressed §4: metric containment before imposing all hypotheses, not a sign necessity. |
| R14c, R14M1, R14P2 | Addressed §6 with the qualification in [4]; direct focusing retained. |
| R14M2, R14P1; S08b, .2 | Recorded $9/11$, analytical $9/7$, strict quotient improvement and sharper joint result distinguished. Power minimum attained; sharp free infimum open. |
| R14M2.1, .2, .3; R14v3M1, R14v4M2 | Separate optimization and bounded ends pass; capped envelope valid; two-jet obstruction limited to the stated method. Uniform strict gain, not samples; $2349/1183$ superseded. |
| R14v3P1, P2, P3 | Original scalar peak and endpoint pass; zero positive allowance; counts and full counterterm addressed separately. |
| R14v4M1, E1, P4c; R14v5E3; R19v4E1, R23v3E13–14 | History distinguished: early closed versus later open lower bound, v4 heading versus tighter derivation, generation-specific claims, not new receipts. |
| R14v4M3, P5; R14v5E2, E5 | II time peak, scales and scaled allowances distinguished. I includes $1/12500$; III ceiling sufficient. Contact obstruction necessary, not a claim of every historical optimum, sharp decimal or multiple-field endpoint exclusion. |
| R14v4P1, P2, P3; R14v5E6 | Weak sign exception, conditional scalar splice and smooth velocity reversal pass; reject literal pole [16]. |
| R14v4P4, P4a, P4b; S08e, .8; S10d, .7, S10e, .8 | Scope, varied coefficients, one notation table and numbered references addressed. Preserve $f$ versus $F$, squared versus unsquared rate, actual versus reference pair at merger. |
| R14v5M1, P3; S08c, .5 | §4.1 end gap addressed analytically including equality; no promotion of guarded roots. Closed shifted strip results separate. |
| R14v5M2, P2, M2a, M2b | Historical clause 5 pinned; current mirror sign/extension locator and zero-beta qualifier correct. |
| R14v5P1, E1, E4, E7 | Interior scales pass; .29–30 examples are not ceilings; compact change decided by [21]; same-rate powers at $.4,.9$ share constant $.3$ but the second adds $.9/a^4$ in limiting-rate units. Not uniqueness. |
| R14v6M1, P4, E1; R19v5E5, R19v6E4, R23v4E7, R23v5E10 | Addressed on these comparison copies: positive-pair zero residual, not thermal A′, fills WEC and DEC. Neither 6.17 nor 6.57 is a general endpoint. |
| R14v6M2, P2; M3, P2a | Addressed: strict-power signs with $5/2<d_b<3$ at positive alpha; compact model fails at half squared tangent. |
| R14v6P1, E2; P3 | Addressed: logistic precedent and derivative warning [22], past growth length, focus and vacuum distinctions retained. |
| R14v6E3, E4, E5 | §3 above: leading term passes in D; two-term comparison passes separately; positive-load proof and exponential prefactor survive at stated asymptotic scope. No finite onset or universal uniqueness. |
| R14v6E6, E7 | III and .30 pointers now reach FRW v7 lines 392–400 and 406–410. Expanded operator comparison passes; no absolute prescription from the round increment. |
| R2, S10b, .6; R3, S10.1; R5 | Units, counts and numerical regime addressed; joint variation tested, not a perturbation theorem. Residual and separate sign columns retained. |
| R4, R6; S08d, .3 | Flat/de Sitter, round/hemisphere and pulse natural extensions distinguished. No all-extension claim. |
| R7, S10a, .2; R9, S10c, .3, .10 | Retain one flat-led synthesis and one reduction; not a second classification, stationary P05, propulsion or reproducibility theorem. |
| S08.6, S10.9, S11a, .1 | Partial: [10] and rendered [13] checked. Missing originals and actual original probability integral remain open. |
| S11b, .1, .2, .2a–f, .3, .4 | Scoped Jordan signs [7], order reduction and printed sign [8–9], equation map, static, trace, divergence, lapse and unit-variation checks; no stronger attribution or takeover of separate highest-jet research. Branch [12] and closed prescription [17] are additional choices. |
| R1, R14v6P5, S12b, S10.4 | Partial: public inputs and chronology, independent reduction below. Independent clean pinned replay and historical provenance still open. |
| S12a, S10.5 | This correctness role and independent calculations only. Require separate physical-relevance review of exactly these bytes. |
| R8, S12c | Hold: human specialist in QFT on curved spacetime before submission; resolve access/replay holds, recheck changed evidence and get fresh paired assessments on changed bytes. |

## 8. Attached independent calculation and observed output

Run the entire block on standard input to `node -` (observed Node v24.20.0, exit 0, no packages). No Lean certificate. The first part uses a diagonal flat metric, time-only jets and exact small integer coefficients; the three residual coefficients are constant, alpha, beta. It checks all sixteen components for each, then three continuity identities. The second uses strict III's exact integer list, **not** the rounded pair; $q$ in code represents one third of the scaled density. It converts polynomials once to Bernstein form multiplied by the degree factorial and propagates integer half-splits. The two integers on each control row are floors of $10^{14}$ times the least and greatest controls; the Boolean tests equality of the least with the left endpoint. Depth 10 means 1024 cells, 6 means 64, 4 means 16. The three quartics are D's $J_K$ in band order, with the capped ratio on a grid of denominator 3000. The signed center numerator has denominator $10^{20}$. The final block is **only a floating diagnostic** for J: regular energy system, cubic-order Runge–Kutta with truncated past expansion at height $10^{-7}$, two independent interpolated events, no error certification. It prints the scaled turn-minus-minimum offset, not an optimizer over competitors.

```js
{
// Sparse Laurent polynomials: powers of a,H,J,Q,T where J,Q,T are H derivatives.
const C=k=>k?{'0,0,0,0,0':k}:{},add=(...ps)=>{
 const o={};for(const p of ps)for(const m in p){o[m]=(o[m]||0)+p[m];if(!o[m])delete o[m]}return o};
const mul=(...ps)=>ps.reduce((a,b)=>{let r={};for(const m in a)for(const n in b){
 const e=m.split(',').map(Number),f=n.split(',').map(Number);
 const k=e.map((v,i)=>v+f[i]).join(',');r[k]=(r[k]||0)+a[m]*b[n];if(!r[k])delete r[k]}
 return r},C(1));
function div(p,n){const o={};for(const k in p){if(p[k]%n)throw Error('division');o[k]=p[k]/n}return o}
function dt(p){let r={};for(const k in p){const e=k.split(',').map(Number);
 if(e[4])throw Error('jet order');for(let i=0;i<4;i++)if(e[i]){
 const f=e.slice();if(i)f[i]--;f[i+1]++;r=add(r,{[f.join(',')]:e[i]*p[k]})}}
 return r}
const I=[0,1,2,3],sum=f=>add(...I.map(f)),neg=p=>mul(C(-1),p),D=(i,p)=>i?{}:dt(p);
const H={'0,1,0,0,0':1},J=dt(H),Q=dt(J),T=dt(Q),HH=mul(H,H),JJ=mul(J,J);
const d=[C(-1),...I.slice(1).map(()=>({'2,0,0,0,0':1}))],
 inv=d.map((p,i)=>i?{'-2,0,0,0,0':1}:C(-1)),g=(i,j)=>i===j?d[i]:{};
const G=I.map(k=>I.map(i=>I.map(j=>div(mul(inv[k],add(D(i,g(k,j)),D(j,g(k,i)),neg(D(k,g(i,j))))),2))));
const R=I.map(i=>I.map(j=>sum(k=>add(D(k,G[k][i][j]),neg(D(j,G[k][i][k])),
 sum(l=>add(mul(G[k][k][l],G[l][i][j]),neg(mul(G[k][j][l],G[l][i][k]))))))));
const trace=A=>sum(i=>mul(inv[i],A[i][i])),r=trace(R),rr=mul(r,r);
const S=I.map(i=>I.map(j=>sum(k=>mul(R[i][k],inv[k],R[k][j]))));
const F=I.map(i=>I.map(j=>add(D(i,D(j,r)),neg(mul(G[0][i][j],dt(r))))));
const rho=[mul(C(3),HH),mul(C(3),add(JJ,mul(C(-6),HH,J),mul(C(-2),H,Q))),mul(C(-3),HH,HH)];
const N=[mul(C(-2),J),add(mul(C(12),JJ),mul(C(6),H,Q),mul(C(2),T)),mul(C(4),HH,J)];
let checks=0;function zero(p){if(Object.keys(p).length)throw Error(JSON.stringify(p));checks++}
for(const i of I)for(const j of I){const a=g(i,j),b=R[i][j];
 const v=[add(b,neg(div(mul(a,r),2))),
 div(add(mul(C(4),F[i][j]),mul(C(-4),a,trace(F)),mul(a,rr),mul(C(-4),b,r)),12),
 div(add(mul(C(12),S[i][j]),mul(C(-8),r,b),mul(C(-6),a,trace(S)),mul(C(3),a,rr)),12)];
 v.forEach((p,l)=>zero(add(p,neg(i!==j?{}:i?mul(a,add(N[l],neg(rho[l]))):rho[l]))))}
rho.forEach((p,i)=>zero(add(dt(p),mul(C(3),H,N[i]))));console.log('identities',checks);
}
{
const P=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,
2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,
95665983,-93687420,-100000000,60627397,100000000,-67402102].map(BigInt);
const M=1000000n,B=100000000n,L=20430778n,E=47253815n;
const x=[0n,1n],scale=(p,k)=>p.map(v=>k*v);
function sum(...ps){let a=Array(Math.max(...ps.map(p=>p.length))).fill(0n);
 for(const p of ps)p.forEach((v,i)=>a[i]+=v);return a}
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);
 a.forEach((u,i)=>b.forEach((v,j)=>c[i+j]+=u*v));return c}
const diff=p=>p.slice(1).map((v,i)=>BigInt(i+1)*v);
function bounds(label,p,D,depth){
 const n=p.length-1,f=[1n];for(let i=1;i<=n;i++)f.push(f[i-1]*BigInt(i));
 // n! times the power-to-Bernstein conversion
 const c=p.map((_,i)=>p.slice(0,i+1).reduce((s,v,j)=>s+v*(f[i]/f[i-j])*f[n-j],0n));
 let lo=c[0],hi=c[0];lo<<=BigInt(n*depth);hi=lo;
 function split(a,d){
  if(!d){for(const v of a){if(v<lo)lo=v;if(v>hi)hi=v}return}
  let l=[],r=[];
  for(let i=n;i>=0;i--){l.push(a[0]<<BigInt(i));r.push(a[i]<<BigInt(i));
   for(let j=0;j<i;j++)a[j]+=a[j+1]}
  split(l,d-1);split(r.reverse(),d-1)
 }
 split(c,depth); D=(D*f[n])<<BigInt(n*depth);
 const floor=v=>(10n**14n*v-(v<0n?D-1n:0n))/D;
 console.log(label,String(floor(lo)),String(floor(hi)),lo===p[0]*(f[n]<<BigInt(n*depth)))
}
const g=mul(P,[1n,-1n]),a=g[0],z=diff(g),gg=mul(g,g),dgg=diff(gg);
const q=sum(scale(x,B*M*M),[0n,0n,-E*M*M],scale(gg,L),
 scale(mul(x,g),-6n*L*M),scale(mul(x,dgg),-2n*L));
const w=scale(diff(q),-1n);
bounds('w',w,B*M*M,10);
bounds('2Pw',scale(mul(P,w),2n),B*M**3n,10);
bounds('V',sum(scale(q,3n*M),scale(mul(g,w),-1n)),B*M**3n,6);
bounds('scalar',scale(sum(g,scale(x,2n*M)),6n*L),B*M,10);
bounds('D1sq',scale(mul(mul(x,gg),mul(z,z)),4n*L),B*M*M*a*a,6);
bounds('D2signed',scale(mul(g,sum(dgg,scale(mul(x,diff(dgg)),2n))),L),B*M*M*a,6);
console.log('D2 center numerator',String(2n*L*a*z[0]));
for(const [lo,hi,a0,b0] of [[2000,2601,5,2],[2601,2631,231,100],[2631,3000,9,4]]){
 const a=BigInt(a0),b=BigInt(b0),k=[BigInt(lo),BigInt(hi-lo)],n=3000n;
 // K=k/n; Z = K z_m = Znum/(n*Bz)
 const Bz=1000000n*3n*a*b;
 const Z=sum(scale(k,2618201n*3n*a*b),scale(sum(scale(k,2963650n),[-981825n*n]),a*a+b*b-4n*a*b));
 const C=b*n*n*Bz,t=scale(sum(scale(k,2n*n*Bz),scale(mul(Z,sum(scale(k,2n),[-n])),-1n)),a);
 const j=sum(scale(mul(t,k),8n*C/n),scale(mul(k,k),-4n*(C/n)**2n),scale(mul(t,t),-1n),
  scale(mul(mul(k,sum(scale(k,2618200n*(Bz/1000000n)),scale(Z,-1n))),sum([n],scale(k,-1n))),-24n*a*C/n));
 bounds('join',j,4n*C*C,4)
}
}
{
for(const K of [10,50,200,1000]){
 const rhs=([y,p,e])=>[p,y*(1-2*y*y/3)+4*e-3*y*p/K,-.75*p*p/K];
 const step=(z,h)=>{let a=rhs(z),b=rhs(z.map((v,i)=>v+h*a[i]/2)),c=rhs(z.map((v,i)=>v+h*(2*b[i]-a[i])));
 return z.map((v,i)=>v+h*(a[i]+4*b[i]+c[i])/6)};
 const ev=z=>rhs(z)[1]+(2*K+4/K)*z[0]*z[1];
 const y0=1e-7;let z=[y0,y0-1.5*y0*y0/K,-.375*y0*y0/K],q;
 for(let j=0;j<250000;j++){
  const h=1e-4,u=step(z,h);
  function hit(test){let l=0,r=h;for(let n=0;n<36;n++){let m=(l+r)/2;if(test(step(z,m))>0)l=m;else r=m}return step(z,l)}
  if(!q&&ev(u)<=0)q=hit(ev);
  if(u[1]<=0){let [Y]=hit(v=>v[1]);console.log(K,(2*K*q[1]-(2*K*K+4)*(Y-q[0])*(Y+q[0])).toFixed(6));break}
  z=u;
 }
}
}
```

Observed output:

```text
identities 51
w 3865086 158397331263843 false
2Pw 17677005 691483946253692 false
V 158238555000000 187543454872991 false
scalar 214430127236988 247974948975467 true
D1sq 0 35272132801879 true
D2signed -114429136389128 38076170691685 true
D2 center numerator -114429136389127987284
join 472850633133 8549084618973 false
join 3045971653 15796044484 false
join 225702409917 2774910090543 true
10 0.297847
50 0.450771
200 0.487187
1000 0.497409
```
