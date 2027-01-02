# R12 · Independent correctness report 21 · v12

<!-- review: correctness b3e2a946f6ae023332bc0816b19f94c3de687f0d3fa52bdcefd7fe0b08edd10f -->

**Agent verdict — revise locally; hold submission.** CouplingMathXII, independent mathematical review, not a human referee, physics clearance or proof replay. I found no counterexample to the chart negations in the three recorded roots within their hypotheses. I would change the asymptote statement (M1), disambiguate the density polynomial (M2) and specify the degree order (M3). I give a new tighter result (M4), **not part of the reviewed draft**. Missing external evidence and specialist review are real holds, not negative mathematical results.

**Abstract.** I checked the unreduced four-dimensional local law on closed round slices and its sign-reversed static mirror. For $\alpha<0$ the fixed recipes cover $7\le r\le28$, the separate varying recipe $r\ge16573167/592000$. The first three fixed rows have $.006575\le\inf F<.040$ but $\mathcal B>1.8$, $D_1>1.29$, $D_2>3.86$; the varying floor tends to zero. These are not small-correction solutions under either proposed joint cut. Independently, on the **five-pair convex hull**, with independent negative box and positive Euler coefficients and no load, I obtain a common **unattained** positive-coupling infimum $.204573866360<B_{\inf}<.204573866380$ with or without the extra DEC and smooth reconstruction requirements. This is neither a universal extremum nor an additional Lean theorem. I also tested the separate journal optimizations and exponential ends. No state, full semiclassical solution, general rigidity result or priority is certified.

## 1. Target, evidence and decisions

Line numbers below are one-based in [the marked manuscript](positive-coupling.md); equations, sections and numeric literature references retain **its** numbering. Supersedes v11 `6d34ca2d004e17da8046ac525f2f5a278c5bce00cfd27b4453665b6443e2d5e4`, not the targets of the older objections. I used actual [19](positive-coupling.review19.md) `60a2cb47a298e6226fe6442a43d5c0ff18fb331d385cce73b1a216e5c7c39aa5` and [20](positive-coupling.review20.md) `27e046a3d6f2fbe0e3723a349f02e630fcca6bcbee9d602747eb2b6a133f7bac`, both v11. I used earlier requests and case records, not their code as proof: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [22:00](../../logs/20270101T220003Z.md) `96589e6e95c7`, [23:00](../../logs/20270101T230003Z.md) `4a0cd26357e3`, [12:00](../../logs/20270102T120003Z.md) `057694dbab53` (consulted copies, SHA-256 prefixes). The [13:00 journal](../../logs/20270102T130003Z.md) is separate: first 9274 bytes `c9b581d1bd68920e9f0722103f4c82dcd4647390b5732d7a370df566d30d5cff`, through 15477 `1f1055461d247fa46397459576afe93d95a9b1fd090286a5acae10ff94142cbe`. I used no later journal conclusions or parallel report. All new numerical checks below are my own, not a rerun of prior evidence.

| Symbol | Meaning here |
|---|---|
| $a,H,U$ | scale, logarithmic proper-time rate, $a^{-2}$ on closed slices |
| $X,Y,W$ | $H^2+U,\dot H-U,Y+2X$ respectively |
| $G,T^Q,S_{\rm cl}$ | Einstein total, specified curvature term, residual $G-T^Q$ |
| $\rho,N$ | closed residual density and density plus pressure |
| $\alpha,\beta$ | net coefficients in $T^Q=-\alpha H^{(1)}/6-\beta H^{(3)}$ |
| $c,r,u,B$ | positive end rate, $\beta/\lvert\alpha\rvert$, $-\alpha c^2$, $\beta c^2$ (closed) |
| $x,z,q,K$ | $\tanh^2(ct),1-x$, denominator polynomial, scale numerator constant |
| $f,F,\mu$ | $1-\alpha R/3$, $f-4\beta\mu$, rank-decomposition scalar |
| $\mathcal B,D_j$ | adapted joint curvature amplitude and relative proper derivative norms of §4.5 |
| $a_q,p_q,\Delta$ | assigned box coefficient, $-a_q/\beta$, $Bp_q-u$ |
| $Q_q,\mathcal M$ | assigned field tensor, $S_{\rm cl}+Q_q$ |
| $C_r,\delta_r,\delta_*$ | extra radiation coefficient, its ratio to $\beta$, residual ceiling in that ratio |
| $\delta_N,\delta_D$ | field NEC and DEC onsets, possibly infinite |
| $L,\eta,\ell$ | conformal width, conformal time, normalized affine parameter |

Bars divide curvature by $c^2$. In the calculation names are local to successive tests: e.g. `u` becomes a mixing coordinate in the final proof and `x` is a sech variable only in the plane-wall test.

**R12v12M1 — L766, qualify the last sentence.** If it means the limit alone is not a proof of a finite-parameter inequality, agreed. If it denies a finite-parameter bound, false. Let $Q=(K^4q^4 N/c^2)/(u^2z)$ in the $K=1$ family, $Z=zq^8$, $m=\min_x 3Q(0,x)/(4z)$. Then $.164904282<m<.164904283$. At **every** $u>0$ in §6.1,
$$
 c^2 C_{r,\max}/u^2>m,\qquad \delta_*/u^2>2m.
$$
The scaled lower-bound idea is already in A03i.12 (FRWRevision); I extended the check to the fractional normalization too. On four equal parameter cells times sixteen spatial cells take controls of $3Q-4(.165)Z$ and $3Q-8(.165)BZ$. Exclude only the entire zeroth parameter row on the first parameter cell. All others are positive (smallest lower margins above .0194 and .0161). Replace .165 by $m$; the added polynomial has nonnegative controls since $B,q,z$ do. The omitted row **as a function**, not necessarily coefficientwise, is nonnegative by definition. Positive higher weights give strictness; $x=1$ is no minimizing escape. Uniform positivity of $Q$ and bounded $q$ exclude that same escape in taking the limit. No fixed positive unscaled fraction follows. Suggested replacement: “The limit alone supplies no uniform error estimate.”

**R12v12M2 — L70, 597–603 versus 744–752.** $P_d$ means both the first-rate factor $Bq(0)^4$ and a cleared model density. Rename only the latter, e.g. $P_{\rho,Q}$, through its control test. **R12v12M3 — L1126.** The divided half-floor moment numerator has actual bidegree $(15,34)$; use that before multiplication, then degree 29 in $u$ after multiplication and integration. Elevating the first degree to 29 *before* a Bernstein product produces nominal degree 43. One can reduce exactly; the sign is correct, but the instruction obscures replication.

### Effects of v12 against the last round

| Prior ID | Test and disposition |
|---|---|
| R12v11M1 | Met L1019–25,1038. Scalar eigenvectors and both scalar amplitude conventions explicit; no hidden quadratic curvature resonance. See §5 below. |
| R12v11P1 | CouplingPhysicsXI, A03k.11: adopted L1051–57. Uniform pressure implication survives locally, not finiteness for every split. |
| R12v11P2 | CouplingPhysicsXI, A03l.42: adopted L1372–90. Actual null-vector limit and center pressure sign, not a test on a spacelike vector. |
| R12v11E1 | Lead A03h.25–26, A03l.41, L937–70: two waist signs handled. Ten nonpositive coefficients prevent just assuming the good sign. |
| R12v11E2 | Lead A03o.4–6, 22:00 log, not a positive-coupling witness. I confirm the residual-only optimizer and its failure below. |
| R12v11E3 | CouplingMathXI A03o.9, single $F(1/4)$ relaxation: lower .204281904661 reproduced; superseded, not an optimum. |
| R12v11E4 | Lead A03o.7–8: lower .204522953735 and strict 11:9 example .20465 reproduced; superseded. |
| R12v11E5 | Lead A03l.43, L1390–99: tail comparison valid under one-sign and eventual monotonicity; not a no-go for ordinary exponential ends. |
| R12v11E6 | Lead A03o.10, L972–79: both cone bounds reproduced, not a claim of attainment. |
| R12v11E7 | Lead A03o.11, L981: upper trial and strict slacks reproduced. M4 below is my separate sharpening. |

## 2. Signed reduction, line, domains and scales

With signature $-+++$ put $e=-1$ for the closed normal and $+1$ for the mirror. Use proper normal jets and the same positive profile; slice curvature is $-e$. Sectional curvatures are $-e(X+Y),-eX$ for normal and slice planes. Thus the normal and triple slice mixed Ricci slots are $-3e(X+Y),-e(3X+Y)$, trace $-6eW$. The two mixed Hessian slots of the trace are $-6W''$ and $-6HW'$ (proper normal derivatives here). Insert into (1), contracting with the **mixed** trace and the sum of squares with multiplicities 1,3. The script checks both slots for arbitrary independent jets with actual coefficients $-e(\alpha,\beta)$. Multiplying the residual normal slot and the normal-minus-tangential difference by $e$ gives respectively
$$
 3X-3\beta X^2+\alpha(3YW-6HW'),\quad
 -2FY+2\alpha(W''-HW'),\qquad F=1-2\alpha W-2\beta X.
$$
Here $\mu=-eX/2$ and the spatial Ricci **eigenvalue**, not a component norm, enters the diagnostic. Conservation follows by $X'=2HY$, $W'=Y'+4HY$ giving $\rho'=-3HN$ without dividing by $H$. The model is separately conserved by subtraction. Squaring the rank-one update gives (3), $S_{\rm cl,kk}=FR_{kk}-f''$ (now affine). Two rank-one differences cannot equal a nonzero multiple of the metric. The repeated real eigenvalue of the actual mixed Schouten endomorphism is locally Lipschitz along a smooth line: at coalescence use the trace and the square root of the nonnegative smooth quadratic trace gap, with signs glued through zero (local derivative bound from Taylor on a slightly larger interval). This includes nilpotent updates, but gives no smooth choice of covector. The quotient rule has a **plus** product in $f''/F=(f'/F)'+f'F'/F^2$.

The two screen indices use compactly supported fixed-endpoint variations; a negative one gives a timelike shortcut. Weighted ramps cost at most $6/L_b$ after completing the whole square, including the zero-weight set. Polarization against fixed fields kills the entire matrix. Then $f''=0$ in the separate-sign case; a nonzero constant slope forces $F$ through zero at one end. In the combined version polarization still gives zero tidal tensor; $v_f'\le-\omega_b v_f^2$ then excludes a negative $v_f$ by integration of $1/v_f$ to the right, and a positive one by reflection. Again the residual contraction vanishes; no global split follows. The direct sign probes in §4.5 and the combined deficit at .30 invalidate applying this criterion to these solutions. Positive $F$ alone controls neither derivative.

For $a=K/(c\sqrt z q)$, $d\eta=q\,d(\tanh ct)/(K\sqrt z)$; even moments are $\binom{2i}i/4^i$. All six heights in the output are strictly below one in units of $\pi$. A centered great circle stays in the open hemisphere and is minimizing on every segment even on the full sphere. A causal competitor of timelike speed would have strictly smaller spatial length than the required distance (integrate the strict a.e. speed inequality). $d\ell=a^2d\eta=a\,dt$ diverges at both ends; the integral is $-2\int Y\,d\eta$, absolutely bounded by $2L\sup|Y|$. With $v=1/a$, integrate $Y=-v(v''+v)$ in conformal time. The Dirichlet square $\int(v'+v\tan\eta)^2$ is positive: $v$ vanishes at both ends and cannot be a cosine for $L<\pi$. At equality in width, one must check the cosine and the endpoint terms, not use strict shortness.

* Cutting the sphere loses other geodesics and compact diamonds (cross the equator, or approach its missing points in a small diamond); arbitrary time cuts can even lose the chosen complete line. On the full product a compact Cauchy sphere and the lower bound on $a$ give global hyperbolicity and geodesic continuation by conserved spatial speed times $a^2$. Thus [14] applies there, not to the chart.
* In Appendix A the straight conformal segment has $d\ell=b^2d\eta$. The Poincaré horizon at $y=\infty$ costs finite affine length on another null ray; $y\downarrow0$ instead spoils compact diamonds. In the universal-cover AdS fiber extension the optical sphere embedding gives the same minimizing distance, no time identification. The lifted quadric geodesic in $d\sigma=d\ell/b^2$ solves a constant coefficient equation; $s'^2=g(k,k)-J_{\rm fib}/b^2$ and the smooth normal acceleration continue through turns. Hence complete, still not globally hyperbolic (diamond at center times ±2), **continuous inextendibility not established** by [14]. Adding boundary shortcuts would require a different comparison.
* L513–29: for the full all-time round class only, $C_\star=2\beta+4\alpha>0$. Excess over $C_\star X=1/2$ propagates toward expansion and leads to finite-time Riccati blowup. Thus $v$ is Lipschitz with zero endpoint values and $C_\star\Xi\le3$ inclusively (integrate $|v'|\le\sqrt{\sup X-v^2}$ from the nearer end). Differentiating the primitive with $r_{\rm cl}=v\dot W$ gives $N+2(3-C_\star\Xi)(v'+v\tan\eta)^2/3+4|\alpha|Y^2$. A nonzero one-sided sign gives an end lower bound on the signed $r_{\rm cl}$; integrating $(Y/v^4)'=r_{\rm cl}/v^6$ over a length proportional to $v$ forces $Y\to-\infty$, inconsistent with the floor. Thus $Y=0$. No such conclusion when $C_\star\le0$ or on a cut. The local minimum-jet threshold L464 uses $3s_R+n_R=\beta R$ and $n_R\ge0$; the zero-normal limit is not a nondegenerate equality example.

**Numerical regime.** I cleared by $T=K^2q^2$ and $T^2$, not just $q^2,q^4$. Positive interpolation uses the chord in $(u,B)$ and solves $B=ru$; weights are not linear in $r$. For the first three rows the 420/198/258 controls in the output are separate from the deeper normalized tests. All five have density at least $3(1-B)c^2\ge1.9446c^2$. The common-quarter upper probes only bound the infima. For 680/760/821, $1.069<\sup 2\beta X\le1.20$, $1.8<\mathcal B<2.1$, $1.29<D_1<1.40$, $3.86<D_2<4.28$; for 616/615 respectively $1.22,1.30$ as corresponding bounds on the supremum, $.01\le\inf F<.09$, $2<\mathcal B<2.3$, $1.24<D_1<1.33$, $3.76<D_2<4.15$. Here $\|Y\|$ is the waist magnitude; the differentiated tests are polynomial after squaring the first rate. The reversed mirror has identical costs.

For the AFGap family, $B=(1+11u/5-57u^2/4)/2$, $0<u\le37/2000$. The rate ratio falls strictly; the arcsine mean of the linear perturbation is $-77617/256000$ and its sum with the scaled quadratic stays negative at the far endpoint. Conservation and the explicit $z u^2$ factor give the stated residual slacks; $46280499/32000000<\rho/c^2<3/2$ by outward decrease, the sign of $4q_uP_\rho-q\partial_u P_\rho$ at zero, and the endpoint limits. The exact unattained spatial infimum $u(9/5+57u/4)$ gives the inclusive .002 threshold at $455.016<r_*<455.017$. The normal end eigenvalue already gives $\mathcal B\ge3B>1.5$; I get $<1.601$. I checked the A03i.7–10 density and norm tests, not just probes: divide $Y$ by $u$, bound both signs relative to the waist after removing the vanishing $x$ factor, and repeat for the second proper derivative. $D_2$ decreases to about 5.8698401483 from the excluded $13546/2195$. For $D_1$ the exterior signs of the acceleration, the positive velocity factor and the comparison with 2 beyond .4 isolate one peak in $.13<x<.16$. The derivative numerator increases along it by the positive Jacobian divided by minus the acceleration slope. Opposite face signs isolate the sole minimizing parameter in $(.0019178826,.0019178827)$; comparing both outer values gives $2.1354745<D_1<2.1558493$. The maximum is at the included endpoint, not the undeformed limit. Thus **both** $.1,.1,.01$ and $9/11,.1,.1$ joint cuts fail component by component. These norms are not bounds on all possible perturbations.

## 3. Loads, extremizers and breakdown of reconstruction

Residual NEC is exactly $C_r\le3\inf(a^4N)/4$ for a nonnegative matched load; the upper bound includes equality. Pressure only gets more negative. This is not field NEC, nor an estimate of realizable free-state energy. For the exact unperturbed profiles the loaded assigned field satisfies WEC once NEC holds: conservation, strictly outward expansion and the positive end density suffice. Its DEC needs the additional pressure margin. Radiation contributes **two thirds** of its density to that margin. In particular do not infer the model threshold from a residual root. The finite model's onset is centered: the numerator after subtracting the center multiple and dividing by $x$ is strictly positive. I obtain $.4720164\ldots$ through $.6415976\ldots$ for the endpoint ratios; positive denominators allow interpolation. The varying net assignment has infinite onset.

* L723–40. I get all ten unit ppm brackets using the quoted cuts. The pole at one is uniform on each compact interpolation. For ppm the relevant chord coordinate is $\theta B_1/B$, not $\theta$; a lower envelope of affine functions is concave and its minimum occurs at an endpoint (3627–3628 ppm). For $10^9c^2C_{r,\max}$ instead I get 804467–804468 and 2853624–2853625 as the two extremal brackets, using the original weight. These are global enclosures, not assertions that the upper probes maximize exactly.
* L783–806,828–32. Outside 760 fixed probes exclude 8876, and for the **crossing** comparison the other rows are in fact below 8875 by the same probes. On 760 the opposite monotonic probes at .10565 and zero localize any competitor to [.737,.739]. Between them use exclusion above 8876 on both middle exterior intervals, monotonicity before .01 and strictly increasing derivative numerator with one zero on [.10,.11]. Thus only a decreasing center branch and a strictly increasing interior minimum compete. The two signs of the center-subtracted polynomial at .738137691947 and .738137691948 give the unique maximum between 8875.34147136 and 8875.34147138 ppm. $1440/\delta_*$ first admits integer 162248. I get the inner/outer inclusions (L830); affinity gives a closed feasible interval. At its lower end the interior turn excludes a scalar, at its upper end the waist allows it. This is not the orientation of the weak 667 interval.
* L621–31,768–841. At strict points integrate the positive square root; $V=\rho-N/2$ in time, its negative for a spacelike scalar gradient. $\sqrt z$ is a regular field coordinate at each exact tail and the limiting masses are $\pm2c^2$ respectively. At a quadratic time zero, differentiating the regular, unforced equation at rest gives $n'''+9Hn''=0$ for the squared velocity $n$; for a loaded minimum this reads $g_N'''=3H g_N''$ after undoing $a^{-4}$. I get nondegenerate off-center obstruction on the two left endpoints and 760 midpoint (also at the optimum), unique waist minima on the eight others. The odd signed velocity at a waist permits inversion in $t^2$ and even continuation. The cubic test alone is not sufficient in general. Near contact hold the limiting event fixed: $n$ vanishes linearly in parameter, $\dot n=O(n)$ and $\ddot n$ stays positive. The pole is negative; the ten lower-end scaled residue is about $-.015325995$. No fixed smooth potential over a common compact range supports the limiting sequence. Finitely many translated strict profiles can be glued after selection.

### R12v12M4 — independent strengthening of L972–81; no edit assumed

I find **the same infimum for both strict classes, attained by neither**. Here is the argument including the missing global step. Use the script's cleared $T,X,Y,W,h,y,j$ only within this proof: the first four are $K^2q^2$ times $1,\bar X,\bar Y,\bar W$, and the last three are $T^2$ times $h_Q,2\bar Y,4\bar X\bar Y$. Write subscript 0 for evaluation at zero. The null and coupling tests are $-y+Bj-uh\ge0$ and $T-2BX+2uW>0$. If $h_0\le0$ the .01/zero probe argument of L968 gives $B>.205$: when $h_0<0$ the positive .01 response imposes this by itself; at zero response use the waist. For $h_0>0$, $u\le u_c=(Bj_0-y_0)/h_0$. At any probes with $W>0$ or $h<0$ respectively, substituting this **largest allowed** $u$ is necessary, giving $B V_f>U_f$ or $B V_n\ge U_n$, with
$$
 U_f=2Wy_0-Th_0,\quad V_f=2Wj_0-2Xh_0,\qquad
 (U_n,V_n)=\frac{(h_0 y-h y_0,h_0 j-h j_0)}{xz}.
$$
The positive divisor at the interior test can be omitted for coefficient comparisons.

1. On the edge with weight $t$ on 616 and $1-t$ on 615 take $I=[.556472073,.556472075]$. In order $f,n$ use broad windows [.22,.24], [.33,.35] and narrow windows [.2291936906,.2291936908], [.3400118020,.3400118023]. The edge test below (block beginning `q=u*qs[3]`) checks $h_0>0$, $V_i>0$ on the corresponding broad windows, and strict decrease in $x$ of $U_i' V_i-U_iV_i'$ with opposite signs on the narrow faces. Thus each ratio has a unique interior maximum there. Their derivatives in $t$ have signs $-,+$ respectively. The narrow-window comparisons with .204573866370 at the two $t$ ends reverse strictly. Both maxima lie between .204573866360 and .204573866380; there is one crossing $(t_*,B_*)$. Outside the broad windows $B V_i-U_i>0$ on both bracketing $B$ faces even without assuming $V_i>0$ there. At $t_*,u_c,B_*$ the two tests therefore hold weakly everywhere, with one coupling zero and a second null contact besides the waist. $u_c>0$ and $\rho>N$ hold by the other controls. The turn test is positive at the interior zero, so even relaxing strict coupling does not give a smooth scalar here.
2. **Not just an edge search.** Fix the two actual maximizing probes at the crossing. Split the 616,615 weights into cones spanned by the ray $(t_*,1-t_*)$ and respectively pure 615 or pure 616, retaining the other three axes. Test the coupling probe in the first cone and null probe in the second. The script bounds each probe coefficient **before** expansion by min/max Bernstein controls over its narrow window, rounding outwards. Positive ray products use lower endpoints for each factor; negative ones use upper endpoints. The factors use the common integer ray scaling $10^9$; the resulting monomials remain homogeneous. All 1820/4845 denominator coefficients are positive. In $U_i-.204573866380 V_i$ every coefficient is positive **except** the pure ray power. At $B_*$ that one coefficient is exactly zero by construction. The signs of $W,-h$ at the respective probes hold coefficientwise. Every non-ray point has a positive non-ray pure power contributing, so it requires $B>B_*$. The ray itself is excluded by strict coupling. This proves global necessity, without pretending the rounded ray is the exact optimizer.
3. For sharpness keep $t=t_*$, increase $B$ by $\epsilon>0$, and use $u=u_c(B)-\epsilon^2$. Before this last decrement the two relaxed slacks increase linearly near their active interior points since $V_i>0$; near the waist the divided null slack is already strictly positive, and $h>0$ there gives a strict improvement from the decrement. Elsewhere compact strict slacks persist, using the divided test also at one. The pressure and positive-scale controls persist. This gives strict reconstruction and DEC arbitrarily close. The floor tends to zero, the central normal product exceeds 1.93, and $D_1>.5946,D_2>1.8396$ already by the .1 and zero probes with $|\bar Y|<1$. No acceptable small-correction regime is gained. The published upper trial itself gives $L/\pi=157401811579/157582456832$, $F>10^{-10}$, $F(.229194)\simeq9.9114\cdot10^{-9}$; that probe is not its minimum.

For comparison, A03o.4–6 **without** positive coupling: at pure 615 eliminate the waist, isolate the sole derivative root in [.36,.37] by a negative derivative of the stationary numerator and opposite signs inside a width $10^{-44}$ enclosure. Exterior positivity and interior strict convexity give actual feasibility at the root value $.20137422030705832855<B<.20137422030705832856$. For all other mixtures the two-probe determinant at this very root gives a strictly higher bound: I used derivative norm $<10^{48}$, integer flooring error plus displacement at most 10001 in each second entry and strict margins in all but the pure 615 power. DEC survives, the turn test fails and $F(1/4)\simeq-.01731074$. This different optimum must not be cited for positive coupling.

## 4. Assignment, pressure and units

Trace of (1) is $\alpha\Box R-\beta E_4/2$. Restoring $\ell_P^2=G_{\rm N}$ in quantum units, divide the coefficients by $\ell_P^2/(360\pi)$: real scalar $(1,1)$, Dirac $(6,11)$, Majorana half a Dirac, vector $(-18,62)$ or $(12,62)$ in [7] or [4] respectively. A full-action $\lambda\int\sqrt{-g}R^2$ contributes $2\lambda H^{(1)}$ to stress before rescaling and shifts $\alpha$ by $-96\pi G_{\rm N}\lambda$, not $\beta$; count this once. Thus 12 scalars and one vector give $(-6,74)$, $r=37/3$, or $(24,74)$ requiring $-30$ to match, $\lambda=1/(1152\pi^2)$. No such positive list gives the mirror. $c\ell_P=\sqrt{360\pi B/E_{\rm list}}$ for Euler count $E_{\rm list}$; the first example gives $c^2\ell_P^2\simeq3.926$, $a(0)\simeq.3432\ell_P$, $R(0)\ell_P^2\simeq113.13$. Replication divides curvature by copies, not the dimensionless costs. At ten one vector on 680/615 gives $c\ell_P\simeq2.191,2.009$ and box compensation $+59/5$. Its null contribution is $(59/31)\alpha\mathcal H$, minus the **change** in residual.

Fixed-trace homogeneous differences scale as radiation, but the cylinder already has $3(\alpha+\beta)/a^4$ (6, 25.5, 132 or 222 in the corresponding units). Moving between prescriptions moves the reference too. For the scalar calibration of [19] $I_{\rm KM}=-H^{(1)}$, the stress parameter $-(1+1/r)/(17280\pi^2)$ per copy or the specified gravity shift, not both. For [20]'s improved constant mode the unit-cylinder energy difference 1 over volume $2\pi^2$ gives $C_r=4G_{\rm N}/\pi$, fraction $1440/n_s$. This is a prescribed excitation relative to a fixed subtraction, not a smallest nonzero expectation (mixtures), and does not establish the needed state or boundary data.

**Energy audit.** Digits in order **NEC/WEC/DEC/SEC**, 1 pass everywhere, 0 counterexample, ? unestablished. Table applies to the specified exact backgrounds unless qualified; $S_{\rm cl}$ is a residual, not matter identified by subtraction.

| Tensor | Result and reason |
|---|---|
| Closed residual, also scalar where constructed | 1110 through matched ceiling, 0000 above; tail vacuum excludes SEC. Varying unloaded $2\rho>3N$ everywhere. |
| Mirror residual and reconstructed scalar | 1001: negative slice energy near an end, null sum nonnegative, strong test follows from $2\rho-N>0$. |
| Total, specified unloaded curvature tensor, either nonzero signed component separately | 0000 each in both geometries; negative integrated total, and individual null signs change. |
| Positive radiation alone; identically zero term | 1111 each. Positive vacuum 1110, negative vacuum 1001. |
| Closed assigned field unloaded, matter sum at any matched load, nonzero compensation | 0000 each by probes and box sign change. Matched transfer leaves the sum unchanged. |
| Closed loaded field, including net model at $a_q=\alpha$ | 0000 below $\delta_N$, 1100 from $\delta_N$ to below $\delta_D$, 1110 from $\delta_D$ at finite loads. Empty middle on fixed hull. No net onset on varying family. |
| Untested mixture residual; independent state or boundary tensor | ???? each. No inference of matter or boundary regularity from a coefficient dictionary. |

At fixed shape $n_a=p_q h_Q-j_Q$, $d_a=3\bar X^2+p_qd_\Box$. The tail $n_a=-4(1+p_q)y_e z+O(z^2)$ versus radiation of order $z^2$ gives the inclusive $p_q\ge-1$ on the hull, $p_q\le-1$ on §6.1. Thus among ordinary unshifted lists only scalars repair the latter at a finite load. At scalar equality divide twice by $z$; the endpoint dominates strictly, pressure positive, and the scaled cost increases to about 15.69 **times** $\beta$ (not percent). At $p_q=-1000,\delta_r=6000,u=.0185$ the positive null test takes four leaves but the pressure margin at .865 is about −6.73353. Thus the middle row really can occur.

For the hull I verified all 495 degree-eight weight coefficients before substituting shapes: slope nonnegative, anchor strictly positive at $-2/3$. On $[-1,-2/3]$ eliminate the load by the .95 **NEC** probe with the sign in L991. All 4845 mixed coefficients pass unsplit at $-2/3$; at $-1$ the 1/2/3-leaf counts are 4638/198/9. Slope alone need not cover this interval. The .01/.40 and separate waist cases give the deficits and independent-load gaps of L946–70 (use different columns for different optima). In particular this is not a consequence of residual NEC alone: a closed cosine with $Y=0,0<B<1$ has both thresholds zero. For the varying profiles the two-probe determinant bounds for the deficits divided by $u$ (field also divided by $B$) are 2.1433460348 and 4.2870891628 from below, with the displayed trial values distinct from proved lower bounds. The three field-only hull minima L999–1001 follow from nonnegative mixed coefficients, winning zero pure power and strict divided test on that shape; scalar value is approached only at the end. The code recovers both L1008–09 cusp constants: for $p_q=-1+\epsilon_q$, the competing losses $a_z z+b_z\epsilon_q/z$ force $z\sim\sqrt{b_z\epsilon_q/a_z}$. After clearing the pole the derivative decreases locally; the other coefficients remain strict in the divided comparison by continuity, so optimizing the shape cannot evade this leading loss.

**Moments and rates.** Total derivatives disappear by the decaying boundary term, not by a local sign. $(I_G,I_{Q_q},I_{\mathcal M})=(-2m_Y,4B(p_qm_{WY}-m_{XY}),-2m_Y+4\Delta m_{WY})$. The integrated primitive and $W=Y+2X$ give $m_{XY}\ge0$, $m_{WY}>2m_{XY}$; positive residual integral gives $p_m<p_f$. My rational moment errors are below $4.4\cdot10^{-16}$ each. Maxwell matter averages are positive on the first three rows, negative on the bridge, all field averages negative; varying averages are both negative (the 8-term error is bounded by $10\binom{10}2(.07)^8/(1-.07\cdot11/9)$ after division by $u$). The varying half-floor test is also negative, notwithstanding M3. At 667, $.04846527411367<\Delta_*<.04846527411369$; rates .02540 and .02553 give opposite signs at ten with $F>.02$, $D_1>1.31,D_2>4.005$. On the full zero-locus comparison $\inf F\ge.002$, $F(1/4)<.044$, normal product $>2.05$, rates $>1.29,3.93$. On the ten weak segment the floor decreases from about .04617308 to .02301266, not universally below .045. The gravity-only floor near .51131 at the high end is not .515 throughout or a net half-floor.

For both 667 rate segments I get the divided lower-contact positivity and last-quarter single negative-to-positive change of the stationary controls (degrees 99 and 98, counts 23/77 and 21/78). On the zero locus use both brackets for $\Delta_*$; the stationary polynomial is affine, not quadratic, since the slope is independent of it. The exterior tests exclude an earlier upper obstruction. The waist is simple, the upper contact double with positive failed cubic expression. The nonzero fixed-ratio intercept at either contact excludes strict signs on both sides there. Hence the strict two-sign ratio interval is open (approximately 9.81324–10.34848); the scalar supports only the lower weak endpoint in addition to strict points. For Maxwell substitution at fixed Euler weight the one-vector-to-scalars loss is $40/(31n_v)$; allowing Diracs gives minimum cost 55 since $80j-5\lfloor62j/11\rfloor$ increases. Thus the thresholds are 245/169 on 680 and 631/434 on 667, versus Euler weights 249/683 with no divisibility restriction (one scalar, no Majorana fits more cheaply). Varying the rate need not keep the reconstructed potential fixed.

## 5. Dynamics, tails and the Gaussian comparison

At fixed potential the undivided equation determines $H'''$ with coefficient $2\alpha$, including at a turn. Differentiating the density constraint gives $-3H(N-\pi_\varphi^2)$, not a free radiation coordinate. Only at nonzero $H$ use the density equation to solve for $H''$ (coefficient $-6\alpha H$). At outward infinity set $g_H=(1-2B)/u$. Then $\delta\bar U$ has exponent −2 and $\delta\bar H+\delta\bar U/2$ has characteristic polynomial $\sigma^2+3\sigma+g_H$. The finite strict cases have $g_H>3$ (check the affine numerator $1-2B-3u$ at endpoints and the 667 boxes); on the varying family $g_H=-11/5+57u/4<0$. The first gives a sink with scalar exponents −1,−2; the latter a growing metric variation (integrable coefficient error about the limiting system, spectral gap). A late unstable initial direction remains in a growing cone by the gap and eventual smallness of the error; continuation back through finite time uses the undivided system. Not boundedness at the opposite end or nonlinear instability. For sinks, continuous dependence across a compact bridge and small entry neighborhoods at both ends allow a common decay estimate. If $|H|\ge c/2$ on each outward tail the remaining width costs at most $2\sqrt{U_{\rm entry}}/c$, so shortness persists. This does not prove spatial stability or preservation of a specific radiation budget.

**Normal form attack (L1019–49).** A slow-square term in the physical fast coefficient would invalidate the amplitude sign if ignored. Here the repeated −2 is semisimple: the curvature decoupling above and pure scalar vectors $(1,-1),(1,-2)$ exhibit it. The only potentially resonant quadratic input is two slow scalars. It has no metric factor for the damping term, no $V'''$ by evenness in the end field displacement, and no source free of $\bar U$ in its equation. Thus both scalar projections have zero such coefficient; the metric response may be nonzero but cannot back-feed at quadratic order. The stated zero resonant shear, then nonresonant removal with divisor input sum minus output eigenvalue, works at degrees two and three. For $3/4<b_e<1$ the asymptotic coordinate integral and its derivative converge since $4b_e>2$; integrating from the current point to infinity cancels the growing inverse factor componentwise. Initial $O(t_e^{4b_e})$ remainder improves to $O(t_e^4)$ after reinserting $y=O(t_e)$, $t_e=e^{-s_e}$. This gives independent coordinates **at one end**, not two-end control. The physical fast coefficient would not be invariant under an unspecified resonant shear.

* Nonzero conjugate amplitude forces oscillating $\bar Y$ of order $t_e^{3/2}$; the field coefficient at this order is $-(2g_H p_q+4)\bar Y$. Neither an $O(t_e^2)$ scalar square nor finite $O(t_e^4)$ radiation can remove negative lobes. At $p_q=-2/g_H$ the exact L1034 cancellation leaves positive leading scalar square over a positive denominator. At ten I find the least Euler weight 89 (27 scalars plus vector, $u=9/358$); six species suffice and are necessary with Diracs, $u=2/79$. The +12 assignment misses the interval. These are compensated examples only.
* Without oscillation, matching $\bar X'=2\bar H\bar Y$ and the scalar square at orders two and three gives $Y_{e,2}=-A_s^2/[2u(g_H-2)]$, $Y_{e,3}=-2A_sD_s/(ug_H)$. Thus $n_a=-4(1+p_q)Y_{e,2}t_e^2+8A_sD_st_e^3/(ug_H)+O(t_e^4)$. Finite repair precisely for $p_q>-1$ or $p_q=-1,A_sD_s\ge0$ on that tail; at double cancellation the bounded quartic remainder is enough. With $b_s=-8A_sD_s/(ug_H)>0,q_s=-4Y_{e,2}$, maximizing the quadratic in $1/t_e$ gives the one-end cost $3b_s^2/(16q_s U_2^2\epsilon_q)+O(1)$, $\epsilon_q=1+p_q\downarrow0$, not a global asymptote.
* Pressure uniformity L1051–57: on $[-1,-2/3]$ take the perturbed NEC value at the **fixed** background .95 time, not a moving root. Its denominator stays bounded away from zero, and substitution leaves uniform limit 6 on both ends. Compact positivity follows at the endpoints of the split interval. For $p_q\ge-2/3$ use the strictly positive anchor and, when both ends are nonoscillatory, the slope $-8Y_{e,2}t_e^2+O(t_e^3)>0$ uniformly (the slow amplitudes stay away from zero). Otherwise only the fixed exception can be finite, and its unloaded pressure margin is strictly positive by the background anchor and slope. Below −1 no finite case remains. This proves equality including simultaneous infinity, not unconditional repair. At feasible loads the field WEC follows also from the two inequalities for NEC and pressure together.

**Weighted line and transverse tests.** For $f_g=1-2\Delta\bar W$ the Hessian integration yields the slope term $-\tau_g$, the differentiated square gives $(1-\tau_g)^2/2$; the nonpositive range is $[2-\sqrt3,2+\sqrt3]$. The round Dirichlet term is strictly negative for short width. Smoothness on a neighborhood of the closed multiplier range matters: a pole at the excluded end yields a $z^{1/2-s_g}$ integral and fails at $s_g\ge3/2$. For Appendix B the axial choice $P_b=\sqrt{B_b\omega_g(B_b)}$ makes $\int P_b^2R_{kk}=2\int (P_b')^2$ by affine differentiation. Thus the slope range is sharp in the specified larger class, not under residual sign and rank restrictions. The Gaussian difference has zero half-integral, second derivative between $-1/(m_b-1)$ and 1, bounded double primitive of order $k_b^{-2}$ at fixed $m_b$. Choosing width ratio then frequency preserves both floors. The metric is globally hyperbolic by its cones; bounded log gradients bound covariant momentum growth on finite affine intervals so all geodesics extend and [14] applies. No injectivity shortcut from an image with identifications is allowed.

Freeze a nonzero transverse excursion. In the Ricci and scalar Hessian slots involving $\zeta_b$ only $\xi_b\zeta_b$ can contribute, including after squaring the mixed Ricci. Taking the true null tangent of L1381 leaves the transverse-minus-tangential mixed combination. With $H_b$ the proper rate and $d_i=d_{b,i}$ the script's flat-slot formulas reproduce L1386–87, in particular $p_b'=-3H_b N_b$. For $\sigma_b H_b>0$ the center value $-18d_1 H_b'(0)^2$ and zero end pressure force $\sigma_b d_1<0$ except the identically trivial combination. Integration by parts of $3H_b H_b''$ leaves **three** derivative squares, giving the $-36d_1$ integral in L1395. Under eventual monotonicity it is bounded in magnitude by $36|d_1|\sup|H_b'|\,\sigma_b H_b$. Hence the positive signed rate satisfies $V_b''\le C_b V_b$; subtract the matching decreasing exponential and exclude a negative minimum. Gaussian decay or a flat collar violates this. Applying also to the negative tensor excludes either global null sign for each nonzero constant combination here (0000 for each such tested tensor). At the cosine maximum the first-order transverse coefficient L1408 is negative; smooth even transverse dependence and exact zero on the axis supply the extra vanishing factor in the remainder. No open residual-NEC tube. Residual, total, model, assigned field, sum and nonzero compensation there each fail all four tests, not an FRW or rank-admissible counterexample. Arbitrary nonmonotone one-sign ends are not covered by the exponential comparison.

## 6. Separate journal results, not v12 findings

These are the review **lead's** calculations on the named snapshots, not mine or an inherited Lean claim. AFGap (Claude Opus 5.5) supplied the family; the 12:00 time-log A03i.7–10, .13 are lead work, .11–12 FRWRevision and .14 FRWPhysicsEleven. I distinguish the three different normalizations, and the independent E5–8 examples.

| ID | Independent result |
|---|---|
| A03i.13 reference | $c^2C_{r,\max}/u^2\in(.4924470529798,.4924470529799)$ at its maximum, $u\in(.016778858573,.016778858574)$. |
| R12v12E1 / A03i.15 | Raw $c^2C_{r,\max}\in(.00014523167892219,.00014523167892220)$ at maximum, $u\in(.017515147715209255,.017515147715209256)$. |
| R12v12E2 / A03i.16 | Fractional maximum in $(.00028087036872834,.00028087036872835)$, $u\in(.017506677831699095,.017506677831699096)$. |
| R12v12E3 / A03i.17 | $1440/\max\delta_*$ between 5126920.3174391 and 5126920.3174394, hence 5126921 permits strict residual NEC at the fractional optimum. One prescribed unit only. |
| R12v12E4 / A03i.18 | All three continuous optima fail the smooth homogeneous unforced scalar turn at saturation; strictly below ceiling the reconstruction works. |

Here is why local stationary boxes suffice. With M1 notation the inner objective is $3Q/(4Z)$ times $1,u^2,u^2/B$. Its $x$ derivative has sign of $K_x^*=z(qQ_x-8Qq_x)+qQ$ (`K` in code, not the scale). Set $E=qQ_u-8Qq_u$, $G_1=uE+2qQ$. The parameter signs are those of $E,G_1,BG_1-uB'qQ$ respectively. For the scaled case seven exterior probes exclude every parameter outside [.0165,.017]; inside it use [.43,.444]. The other two use [.017,.018] and [.438,.454]. Below .017 bound by $.49245u^2$ (divide also by $B$ for the fraction; both increasing), above .018 use .454 and $.000145$ with $B$ increasing. On each box the inner derivative numerator has opposite face signs and strictly positive spatial derivative. The restricted minimum thus bounds the true minimum **from above**, even if another branch is lower. Along this root the parameter-sign polynomial decreases strictly by the positive Jacobian divided by the negative spatial derivative. Narrow face isolations give the unique maximum of the restricted branch. Exterior spatial gaps at that recovered parameter prove equality with the full minimum there; no blanket interchange of maximum and minimum. The three ratios are all above 28. At contact apply
$$
 \mathcal D P=2xzqP_{xxx}+[3(1-2x)q-42xzq_x]P_{xx}
$$
to $P=Q-4\lambda Z/3$, with $\lambda$ the attained **scaled** ceiling. The cleared sign $Z\mathcal D Q-Q\mathcal D Z>0$ refutes the required zero. None of these is a fixed-list or fixed-dimensional-$\beta$ optimization.

* **R12v12E5 / A03l.44.** Add $H_b''(0)=0$. The finite-interval integral from zero now has only vanishing outer boundary terms and $-36d_1\int(H_b')^2$. Even a divergent square integral excludes $d_1>0$ under NEC; combine with the center sign. Thus $d_1<0,\sigma_b=+1$ for the nontrivial case, without monotonicity.
* **R12v12E6 / A03l.45 and E7 / A03l.46.** For $r_w=\operatorname{sech}s$, $w=-kr_w$, $H=kr_w\tanh s$, the script uses $d_0=6d,d_1=-1,d_3=3e_w/k^2$ and checks conservation as a polynomial. Divide by $6d$ to obtain the residual for $\alpha=-1/d,\beta=e_w/(2dk^2)$. At $(1,1,-12)$ the null polynomial divided by $12kr_w$ factors as $r_w(1-r_w)^2(9+24r_w-6r_w^2-24r_w^3)$. The bracket is at least 3. A quartic center zero forces both velocity and acceleration zero and thus a stationary potential value with unique constant evolution. At $(6/5,6/5,-14)$, $\beta=-875/216$, the minimum control for five times the polynomial on 16 cells exceeds .01206. The scalar with $\phi'=\sqrt{n/(6d)}$, $V=(n/2-p)/(6d)$ has invertible endpoint displacement in $\sqrt{r_w}$. This example is genuinely realizable in that restricted sense.
* **R12v12E8 / A03l.47.** Entire plane walls, not chart completions of a Gaussian. The optical coordinate covers the real line, with bounded positive conformal factor and Minkowski cones. Translation momenta bound slice velocities, the constant norm bounds normal speed, so complete and globally hyperbolic, hence [14] applies. The affine crossing normalized by $e^{2w}\dot t=1$ is straight optically and achronal; integration by parts gives $-2\int H^2e^{-w}ds<0$, absolutely convergent. Residual 1000: at zero $p>n$, in the tails $2p-n<0$ from different orders. Model, total, signed box and Euler components 0000 (Euler immediately off zero). The quartic multiplier has two positive critical points by coefficient signs and three derivative probes. Bracketing the minimum gives approximately −3.15029 and −3.26191, respectively. Central normal amplitudes 18 and $175/12$; with $\|H'\|=k$, rates at least $7\sqrt{3|\beta|}/8$ at $r_w^2=3/4$ and $5|\beta|$ at zero. Neither joint cut nor positive coupling survives. These signs do not extend to an ordinary conformal field list.

## 7. Formal boundary and evidence order — R1/R12e, .1, .2; S10.4, S12b

I checked public availability at [the snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs), not a moving branch. 7+7+34 inputs plus the six record/checksum files; matched SHA-256 lists and receipt maps, including the bridge modules. The record/checksum digest prefixes in order are 0d4e740ee2e9a8/8802ad07f2646f, 5a658f44cf10c1/65a656bf7c47b0, f30924c65517d9/f1f9704d2a9852. The Main hash alone does not commit to its imports.

| Compared root | Public frozen input · SHA-256 | Public solution entry · SHA-256 | Other artifacts |
|---|---|---|---|
| `MasterConjecture.effective_coupling_wide` | [Challenge](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/Challenge.lean) `27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b` | [Main](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/src/Main.lean) `8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b` | [receipts](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/receipts.json) · [checksums](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/SHA256SUMS) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/comparator.json) |
| `MasterConjecture.effective_coupling_static_wide` | [Challenge](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/Challenge.lean) `94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71` | [Main](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/src/Main.lean) `b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816` | [receipts](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/receipts.json) · [checksums](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/SHA256SUMS) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/comparator.json) |
| `MasterConjecture.effective_coupling_wide2` | [Challenge](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/Challenge.lean) `0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11` | [Main](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Main.lean) `4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86` | [receipts](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/receipts.json) · [checksums](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/SHA256SUMS) · [config](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/comparator.json) |

* Frozen definitions L19–64 give the curvature tensors (not a trace-only law); 103–134,187–191 all-real affine geodesic, nonzero null velocity, absolutely continuous timelike competition and integrable **total** contraction. L158–182,199–237 require the smooth chart, $g^{00}<0$, a single smooth conformal representation, all equation components, conservation and causal WEC/null inequalities as applicable. L245–262 include the pointwise Schouten representation and strict sign, not a smooth-choice assumption or merely a repeated eigenvalue. Stronger admissibility also requires $f>0$. No DEC, choice of state, full-spacetime completeness or quantitative cutoff is a formal premise or result.
* Closed Challenge 274–278 ↔ Main 8612–8630: the three WEC/strong, WEC/rank, NEC/rank negations for 10–28 and closed signs. Static 273–276 ↔ 8636–8650: both **NEC** versions with opposite signs. Bridge 274–281 ↔ 573–601: clauses 1–3 then 4–5 for 7–10. `Statements` is not the proof. I compared common definitions and root texts against Main or bridge base, not just project descriptions. Closed Main 4475–77/5647–48 and W2Base3 291–93/1463–64 use nested unit circles: $Z_i/Z_0=\sinh\xi_i\prod_{j>i}\cosh\xi_j$ is invertible in reverse order, and $\xi_1=\operatorname{arsinh}(\tan\eta)$ gives the great circle (reflection immaterial). Static Main 3066–67/3882–83 uses the sector directly. Closed 6167,6850,7507 and W2PaDefs/W2PbDefs 15–16 evaluate the even polynomial in the tanh coordinate. This identifies witnesses, not extra formal corollaries.
* `leanprover/lean4:v4.35.0`; all three resolved manifests: mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, plausible `dfa4f38190d07c37e315953e08b90fe2d95b3c24`, LeanSearchClient `d6b4c7be5be75ec4917c873ac50c756dc1436372`, importGraph `a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93`, proofwidgets `df72b022e558978a1c50264cfc4d7fec86fa8e04`, aesop `4a174c490d8707121c4a9290800489f105d85e07`, Qq `dce0ad79c486cb1fb504af04f953c3466b0c6db8`, batteries `66e469188fe07963e5cf666c7d4433f45b8131c5`, Cli `c24fe6078c630e89b489bffe59b3e20ac30d12c8`. The requested Mathlib commit and export HEAD agree with `rev`; `inputRev` says `v4.35.0`, not the requested commit. Reconcile the warning and whether a fresh Lake run rewrites the manifest before claiming identical replay. Each comparator pairs `Challenge`/`Main`, its single named theorem, nanoda enabled, axioms only `Classical.choice`, `propext`, `Quot.sound`. Plain records name nanoda and lean-default, paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. Both modes report exit 0, matching Challenge/Main hashes. Export sidecar matches are reports, not my own build observations.

**Order.** I consulted read-only existing status for the three named receipt projects only. All report verified and intact. UTC in December 2026, day then time, attempts distinguished from verification finishes:

11 23:51:59 wide lock → 11 23:58:02 wide 150 proved → 11 23:59:00 static-wide lock → 12 00:02:25 wide 120 plain accepted → 12 00:06:20 wide2 lock → 12 00:13:21 wide 121 paranoid accepted → 12 00:22:26 static-wide 152 failed → 12 00:26:35 static-wide 153 proved → 12 00:30:07 static-wide 123 plain accepted → 12 01:21:43 static-wide 128 paranoid accepted → 12 04:00:48 wide2 177 failed → 12 07:11:09 wide2 155 plain accepted → 12 09:29:39 wide2 161 paranoid accepted.

The available ledger code for 150 and 153 hashes to the two Mains. Keep failed 152. The bridge ledger body for the failed path, 8122 lines (`0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`), is **not** the 603-line comparator entry plus 27 modules. [Feff4 60–63](../anec/round2/feff4.md#L60-L63) `c7f13030acf1fd7f` reports memory failures and a split declaration-audit timeout, not a separate successful split submission. Do not convert a later comparator acceptance into that missing receipt. I cannot authenticate the development-time mapping of every split line. The [backfill](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-effective-coupling-wide2/receipts.json) `44f37203e593` has 155; [later](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/proofs/anec-effective-coupling-wide2/receipts.json) `f30924c65517` has 155/161, same 34 input hashes.

The [first report](positive-coupling.review.md) cites `8d116a903f9ad8b7cf3bd6a9e30ac1364c007c1dc7a7cd40d4751f53ff4ec1f6`; **internal-only** as an initial lock. I retrieved the following ordered manuscript path transitions (revision → content digest prefixes), beginning with the target of reports 2–4:

[`09bb91e9`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/positive-coupling.md) `385fd92010dd` → [`fdf8f323`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/positive-coupling.md) `1a361122c5e2` → [`1e9312c8`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/1e9312c8a10514b7541707a8fcfc8b2d97b18e56/research/papers/positive-coupling.md) `b53ff7464368` → [`adfb82e9`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/adfb82e9ff147cb6365313f6ecfcebd077317653/research/papers/positive-coupling.md) `5cce6e00df28` → [`eab1c140`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/eab1c1404f9e5146096d15b2dff5a7a9889064b9/research/papers/positive-coupling.md) `98cf6154de67` → [`47f542b5`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/47f542b5936472302697d843e210745c5939722a/research/papers/positive-coupling.md) `61da4ee8d961` → [`9865df7e`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/9865df7e8861ef06a5f0b32b9e6d41a6251be8c8/research/papers/positive-coupling.md) `be56af70e385` → [`44bd2609`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/44bd26099894b88a2b0318a426ccbf10363cf4ce/research/papers/positive-coupling.md) `8434816b555f` → [`782528a4`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/782528a42855c2e7e72e91f0e4a707d64f8c51e2/research/papers/positive-coupling.md) `171bab2beec6` → [`f6debd56`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/f6debd56fc4667d680a0d9dd74a1f84bb477129e/research/papers/positive-coupling.md) `6d34ca2d004e`.

The backfill still serves `385fd920`; the proof snapshot serves `1a361122`, not the present manuscript. Subsequent paired reports 5–6 through 19–20 are v4 through v11, not approvals of these bytes. For cross-paper use I compared the manuscript's pinned synthesis versions v8 L707–761, v9 L1036–47 and v10 L1080–97, with content digests respectively `dc0da7d800c5387e2a4bcbc645ca560edd12b947db093a6e75e4d6fb396ea96a`, `68c3dd8a117480827c1e2430670a3feacbfbb1691529266425d2a681e07d03cd`, `a7f81d166be31ac018728535757980ee09623545ade3f9910b605ed7576ce682`. The v8 reverse pointer is historical. I did not substitute the latest classification for the specified local comparisons.

**Holds.** No independent clean comparator replay, kernel or checker binary audit, authenticated pre-lock edit history, missing submission audit or clean third-party environment reconstruction. Need an immutable runner and dependency snapshot, original audit logs, chronological source locks and fresh external replay, including bridge imports. [Proof register](../proofs.md) `75d5b37ce8ae017b` is an index, not verification. The degree-five route ([Feff3](../anec/round2/feff3.md) `565a8dbe4b4f0eef`), separate degree-seven continuation ([Feff4](../anec/round2/feff4.md)), and [AFGap](../anec/round2/afgap.md) `773c1a1d2ce936cd` must not be conflated. The [reconstruction record](../../logs/20261230T090002Z.md) `435f4c61306f` and reported SciPy preflight are not a public solve-time environment, restart trail or global optimality guarantee. Internal-only missing inputs stay unreplayable; the explicit rational witnesses do not depend on trusting the optimizer.

## 8. Passage audit and remaining inherited issues

The links below identify the primary PDF text consulted (numbering of manuscript L1414–43, SHA-256 prefixes of the consulted files). Page numbers use printed labels or PDF position for preprints; [30] checked in the PDF counterpart. Comparisons are limited to these passages, not a journal-version equivalence or an exhaustive novelty review.

| Ref · file | Passage and comparison |
|---|---|
| [1](https://arxiv.org/pdf/0705.3193v2) `1204eaeeb0c6` | pp.2–3 Condition 1: self-consistency within a valid semiclassical regime. No inference from the present prescribed local tensor to that condition. |
| [2](https://arxiv.org/pdf/0910.5925v2) `4afa2aac9961` | pp.3–4,8 (2)–(3),(37)–(42): affine conformal factors and anomaly on chosen conformal backgrounds; no imposed residual DEC or coefficient interval. |
| [3](https://arxiv.org/pdf/2012.10554v2) `67b6960e8aef` | pp.4,6,8–9 (6)–(8), after (14),(27),(31)–(32): flat homogeneous case without extra radiation; $\beta=-16\pi G_{\rm N}b$, $\alpha=8\pi G_{\rm N}c_{\rm source}$. Compare substitution and scheme, not closed stability. |
| [4](https://arxiv.org/pdf/2308.11040v1) `ecd5ce6c5f3b` | pp.9,14–15 (2.13a,b),(4.1)–(4.3): same first tensor, opposite third; +12 box vector, 62 Euler, closed conformal vacuum plus radiation. The plus third-tensor sign converts, not a negative Euler list. |
| [5](https://arxiv.org/pdf/2605.18965v2) `1369f32df130` | pp.4,6 (2.6), Thm 3b, (4.2): all-time positive $C^2$ scale, bounded invariants and convergent bulk integral; boundary assumptions matter for $2(C-P)$, not an unconditional short-strip theorem. |
| [6](https://arxiv.org/pdf/hep-th/0602260v2) `d9cfe15edcdb` | p.2 (2)–(4): normal signature, slice curvature and scalar potential reversed in Einstein–scalar theory; not the joint curvature terms. |
| [7](https://arxiv.org/pdf/0712.2786v3) `6cc805557b48` | pp.5,8–11 (2.2),(3.1)–(3.9), n.6: count Majoranas, vector −18, $p_0/R^4$ state freedom; horizon exclusion not for AdS slices or bounded nonvanishing walls. |
| [8](https://arxiv.org/pdf/gr-qc/0003025v2) `6cbfa4dff875` | pp.5–6 (2.8)–(2.11): nonminimal scalar, pole and endpoint contributions; a single effective coefficient is not the mixed derivative here. |
| [9](https://arxiv.org/pdf/1211.4628v1) `bee6789aae3c` | pp.2–5 (2),(6)–(7),(13),(16)–(18): opposite slot difference for fourth derivatives; flat slicing and removal of box freedom in the flow argument. |
| [10](https://arxiv.org/pdf/0809.0005v2) `64096ee0c237` | pp.7,13,15–17 (2),(16),(18),(23)–(27), n.6: subcritical walls, different boundary periods $\Delta\eta+\pi$ vs $2\Delta\eta$, junction and Casimir dependence; explicitly no finite $R^2$ term there. |
| [11](https://arxiv.org/pdf/hep-th/0010232v4) `7260b86c383a` | pp.7–8,11 (2.3)–(2.9),(2.15)–(2.16) and following vacuum choice, (2.27)–(2.28): source constant is half their counterterm parameter; cosh solution is a zero-$Y$ comparator, not an extra transferable load. |
| [12](https://arxiv.org/pdf/gr-qc/9211002v1) `ccde53248f8e` | v1 pp.7,13–16 (2.3)–(2.4),(3.5)–(3.14): closed reference radiation already includes a Casimir shift after (3.5); perturbative substitutions. Dividing (3.8) versus (3.14) leaves a sign discrepancy, not silently repaired here. |
| [13](https://arxiv.org/pdf/0807.2443v2) `55976ff2cced` | pp.2–3 (1)–(7): Jordan $f(R)$, no Euler piece; scalar sign convention and extra energy inequalities preclude importing a general positivity theorem. |
| [14](https://arxiv.org/pdf/1704.00353) `069c6f4bcb1c` | p.1 Thm 1: time-oriented globally hyperbolic timelike geodesically complete spacetime, hence no continuous extension. Smooth full sphere and full bounded plane examples qualify, not the charts or covered AdS extension. |
| [15](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) `5618b4f41f52` | p.3730 §§V–VI: Taylor/perturbative selection is an additional premise beyond quantum origin. |
| [16](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) `61b0ad05165a` | pp.3314–15 (26)–(29), §V: first-order constraint and quadratic energy about flat vacuum; text distinguishes nonzero cosmological constant. Not this constrained cosmology. |
| [17](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) `c57d14a515a0` | pp.1954–55,1957–58 (3)–(10),(32)–(39): Friedmann (9) only gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. Cylinder slots −18,−6,3 would yield $-2\beta_S$ rather than $-6\beta_S$ after division. Static unit scale with $\Lambda=3$ passes differentiated (32)–(34) without the independent spatial equation. The printed Ricci contraction leaves an extra square in the trace (compare [12]); lapse powers in (39) impede an unrestricted clock/action identification. |
| [18](http://jetpletters.ru/ps/1520/article_23236.pdf) `6e45a5689085` | pp.438–39 (1)–(4): photon 62,−18 in $+---$, nonlocal polarization retained. Not a local-mode stability proof. |
| [19](https://arxiv.org/pdf/2612.37425v1) `9171a6f75159` | pp.13,15–16,18–22 (59)–(63),(67),(69a),(79),(88)–(96), Prop 3.1, (104),(111)–(114),(119)–(121): regular homogeneous isotropic closed $C^4$ massless conformal setting; convert $I=-H^{(1)}$ and fix the reference term before comparing stress increments. |
| [20](https://arxiv.org/pdf/2007.14311v2) `2480881aed50` | pp.2,5–6 (6),(23)–(24), Thm 3.1,(32)–(33): improved static stress, positive effective mass and spherical harmonics; the mode difference is not an absolute renormalization. |
| [21](https://eprints.whiterose.ac.uk/id/eprint/155342/8/Fewster_2020_Class._Quantum_Grav._37_065010.pdf) `b70b72d65ae1` | PDF pp.11–12 (22)–(25): sign of screen kinetic term reversed, shape boundary term from initial submanifold absent at fixed endpoints. |
| [22](https://arxiv.org/pdf/2510.26675v1) `5f11c5c33030` | pp.2,9 (1.1), Thm 3.1(i): positive finite dimension excess, global weighted null hypothesis and ordinary null completeness. A line-local proof does not give that hypersurface conclusion. |
| [23](https://arxiv.org/pdf/1707.09058v2) `9ef709aeb7bb` | pp.4,20 Thm 1.6(i), following paragraph and proof: check weighted completeness separately; not a license to assume it from a positive pointwise multiplier. |
| [24](https://arxiv.org/pdf/1301.1174v2) `a18a1011907b` | pp.19–20 (113)–(116): signed turning trajectory; not a sufficiency theorem for our differentiated squared-velocity condition. |
| [25](https://arxiv.org/pdf/0806.0803v2) `58d76eedcc2a` | pp.6–8 Lemmas 2.1–2.4: conformal transport on the embedding image, not matching finite subtraction or supplying boundary data. |
| [26](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) `2d27ae1a6216` | p.2695 erratum: lower-limit correction and withdrawn statements; cannot substitute for the missing original comparisons. |
| [27](https://arxiv.org/pdf/0803.4000v2) `e4adbc57190c` | pp.3,6,13–14 (2)–(3),(24)–(26),(54)–(57): $\beta=-16\pi G_{\rm N}b'$, $\alpha=8\pi G_{\rm N}(b''-2b'/3)$; radicand $9/4-g_H$ with additional barotropic sector, not the two scalar modes here. |
| [28](https://arxiv.org/pdf/2608.09720v1) `b14b3a010fc0` | pp.9–12 (31)–(37), §4.2.1: auxiliary data include parity choice (36); numerical evolutions are not the fixed-potential constrained initial-value problem. |
| [29](https://arxiv.org/pdf/2106.09037v1) `f8f279b9fe0d` | pp.5,8 (3.1),(4.2), Thm 1: original tangent versus conformally affine contraction. Bounded nonconstant conformal change of complete zero-null-curvature Minkowski already forces null-convergence failure; no prescribed residual or scalar conclusion. |
| [30](https://arxiv.org/pdf/0911.2997v1) `61a56d923b19` | PDF pp.2–3,5–6 (3),(7)–(9),(19)–(21), Fig.2: underdamping in the flat barotropic problem, not full stability on the closed solution. |

**S11a/.1, S10.9 — unchecked, retain hold.** Direct original PDF attempts returned HTTP 401 for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [Anderson II](https://doi.org/10.1103/PhysRevD.29.615) and [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339); [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) yielded HTML, not the original equations. No inference about journal corrections, ratio thresholds, state matching or priority from abstracts, [12], [18] or [26].

### Other inherited dispositions

“Met” is scoped to the claim identified, not blanket approval. Cross-paper IDs below are checked only insofar as they bear on R12; R10–11, R13–19, S01–02, S04–05 and S08 otherwise remain with their targets.

| IDs including minor aliases | Decision on these bytes |
|---|---|
| R12a, R2, S03c/.4, S10b/.6, R12-C7.4, R23v6P1 | Met for signs, half-Dirac convention, units, trace and scale, §4 above. State and original-literature holds remain. |
| R12b/.1,d, S03d/.5, A03v5-C3 | Met: [6],[7],[9],[10] separate wall prior art, boundary, horizon and finite subtraction. |
| R12c, R12M1/.1 (also R12-M1/.1, A03-M1), S03.6, A03n–n.6, R23v6E2/P4a | Met §§2,5 above: actual mixed base, product-rule sign, rank regularity, endpoint and compact-screen argument. No arbitrary endpoint discard. |
| S03a/.1, S03e.1, A03j.2, R23v6M2 | Met: raw versus normalized, all three Ricci tests and 876 controls distinguished. |
| S03.2, R3 analogue, S10.1, R12-C7.3, R12-P8.3, R23v3E5/v4M1/v7E5 | Met: inclusive half-floor, $C_\star>0$, all-time full round hypotheses; no global assertion from local jets. |
| S03b/.3, R5, R12P1/R12-P1/A03-P1, A03k/.1, R23v7P2/E2/E4 | Met: residual qualification, density scaling, closed DEC versus mirror SEC and tensor table. |
| R4,R6 analogues, R23v4P3/v5M3/P4, A03i.3–6a | Met for both cuts, complete line versus chart, full extensions and inextendibility classes. No static $C^0$ claim. |
| S03e/.7, A03f.1, R12-P6.4, A03v5-C4 search | Partial: exact proof of witness signs independent of seed; historical search replay open (§7). |
| R12P2/R12-P2/A03-P2, A13b.6, S11b.4, R12-P8.2, R23v6P4 | Conditional: improved excitation relative to fixed vacuum and subtraction, no second Casimir addition. |
| R12-C7.1, A03h.1–5a, R23v3E2/a–d/E3 | Both fractional and dimensionalized-rate enclosures and mixed weight met, §3. |
| R12-C7.2, R12-P8.1, A03h.5b–c/.7 | Met only for regular unforced homogeneous scalar, signed lower/upper contacts distinguished. |
| R12-C9.1–3, A03h.8, A03j/.1, A03l.9–10, S01d | Met: signed pieces, contraction versus norm, counterterm versus residual change, fixed list versus rate or occupation. |
| S11b/.1/.2/.2a–b, A03v5-C2, R12-P6.1 | Met only for the actual [13],[15]–[17] passages. S11b.2c–f/.3 stronger second tensor, lapse, clock and full-action comparisons declined pending reconciliation. |
| R12v6P1–4,E1; A03l.1–12, R23v5P2/E6 | Met for multiplier, excitation, separate energy rows and assignment/rate distinction. No state or alternative-search conclusion. |
| R12v7M1–4,P1–3,E1–7 | M1 actual degree 99, M2 lower weak contact only, M3 combined screen met, M4 search hold. P1 weighted result met, P2 excitation conditional, P3 literature partial. E1 turning threshold, E2 ten ray, E3 list window, E4 upper obstruction, E5 slopes not stability, E6 three substitution problems and E7 separate probes met. |
| R12v8M1–4,P1–4,E1–5, A03m.4, A03k.2–3, A03l.22–34, A03o–o.3 | M1 reverse pins, M2 minimum vs limit, M3 contact pole vs finite gluing, M4 weak regimes met. P1 distinct masses, P2 inverse square conditional, P3 counts met, P4 priority limited. E1 both moment calculations, E2 mixed ratios met, E3 residual-only ratio search not imported, E4 two-probe certificates (not a universal minimax theorem), E5 weight domains met. |
| R12v9M1–3,P1–3,E1–4; A03l.13a–b/.35–40, A03k.5–6/.5a, A03h.9–15, R23v9E1 | M1 .045 retired, M2 contacts separated, M3 closed range specified. P1 constrained flow, P2 inclusive thresholds, P3 pole at 3/2 met. E1 broader converse, E2 transverse failure, E3 finite-load direction and E4 end cost/hull gap met. |
| R12v10M1/P2, M2/P3, A03h.21, S10d/.7,e/.8, A03v5-C4, R12-P6.3 | Sum deficit and zero-$Y$ countercheck met. Unloaded baseline, independent versus matched loads, axes and scope clear, except M2 notation above. |
| R12v10P1,E4–6, A03k.7–10, R23v7E6 | Constrained homogeneous flow and one-end exclusions met, not unconstrained stability or two freely tunable ends. |
| R12v10E1–3,E7, R23v10E1b | Pressure identity, mixed tests, cusp and exceptional cases checked as in §§4–5; no extrapolation to arbitrary varying splits. |
| R7,R9, S10a/.2,c/.3/.10, A03v5-C1, R12-P6.2/P8.4, R23v7P1/E3/E5,v8E2 | Technical companion to a single classification, not a second phase map, engineering application or catalog endorsement. |
| R8, S12a–c, S10.5 | Independent correctness work below. Require a separate same-digest physics review and **human QFT-on-curved-spacetime specialist before submission**. Do not count me as either. |

**Open beyond those rows:** I did not replay every historical fit, discarded trial, old proof edit or last-place display rounding, prove global optimality outside the specified families, authenticate unavailable originals, check every imported Lean proof line or run any build. Do not infer public replay of missing material. Journal statements are separate, and M4 warrants independent replication before use. The status here is a mathematical review with the identified revisions and holds, not a certification of every appendix, archive or physical hypothesis.

## 9. Reproducible independent calculation

I used isolated Python eval, CPython 3.12.3 standard library, assertions enabled, fresh dictionary for the primary calculation and the same definitions for the auxiliary tests. Below is the standalone shell invocation for the same calculation, then my observed stdout (primary then auxiliary), not an assertion that a shell or Lean ran it. No file, network, repository program, optimizer or third-party package is input. Assumptions are the explicit rational profiles, smooth proper-time jets, stated normalization and intervals. This is **not** a Lean certificate.

`P` stores integer coefficients and a positive common denominator. Exponents are packed additively (base 256 for each of two coordinates, then 32 per weight, with degrees below those bases; longer inverse-cube expansions use ordinary arrays). `geom` uses direct rate jets independent of the manuscript recurrence. `mat` computes the degree-$n$ Bernstein controls of a monomial on $[l,r]$ by averaging products with $i$ right and $n-i$ left slots at control $i$. All sign decisions use exact integers or fractions; `split` clears powers of two during de Casteljau subdivision. `project` uses unnormalized projective coefficients and restores the binomial divisors before subdivision; the packed pressure convolution has balanced digits strictly separated by the displayed absolute-sum bound. `lower` and `conelow` are directed coefficient bounds in M4. Floating printouts, including square-root probes, signs shown as bits, endpoint approximations and decimal counts, are illustrative, not substitutes for exact inequalities. The code's `F` is Python's Fraction, **not** the multiplier. The auxiliary .25 proxy in particular is below the true ten lower $B$ endpoint and is used for derivatives only.

```sh
python3 -I -B - <<'PY'
from fractions import Fraction as F
from math import comb,gcd,lcm,sqrt,pi
from collections import defaultdict,Counter
from functools import cache
# Sparse rational polynomials. x low byte, u next, weights as base-32 digits.
class P:
 def __init__(self,t,d=1):
  t={i:v for i,v in t.items() if v}; g=gcd(d,*t.values())
  assert d>0 and all(isinstance(k,int) and k>=0 for k in t)
  self.t={i:v//g for i,v in t.items()} if g>1 else t; self.d=d//g
 def __mul__(p,q):
  if not isinstance(q,P):return P({k:v*q.numerator for k,v in p.t.items()},p.d*q.denominator)
  a=defaultdict(int)
  for i,v in p.t.items():
   for j,w in q.t.items():a[i+j]+=v*w
  return P(a,p.d*q.d)
 __rmul__=__mul__
 def __truediv__(p,c):return p*F(1,c)
 def __pow__(p,n):
  if not n:return P({0:1})
  if n==1:return p
  t=p**(n//2);return t*t*p if n%2 else t*t
 def __add__(p,q):
  if not isinstance(q,P):q=P({0:q.numerator},q.denominator)
  d=lcm(p.d,q.d);a={i:(d//p.d)*v for i,v in p.t.items()}
  for j,w in q.t.items():a[j]=a.get(j,0)+(d//q.d)*w
  return P(a,d)
 __radd__=__add__
 def __neg__(p):return p*(-1)
 def __sub__(p,q):return p+(-q)
 def __rsub__(p,q):return -p+q
 def deg(p,m=1):return max((i//m%256 for i in p.t),default=0)
 def D(p,m=1):return P({i-m:v*(i//m%256) for i,v in p.t.items() if i//m%256},p.d)
 def drop(p,m=1):
  assert all(i//m%256 for i in p.t);return P({i-m:v for i,v in p.t.items()},p.d)
 def dz(p):
  a=defaultdict(int,p.t);out={}
  for j in set(i-i%256 for i in p.t):
   for i in range(j,j+p.deg()):out[i]=a[i];a[i+1]+=a[i]
   assert not a[j+p.deg()]
  return P(out,p.d)
 def sub(p,t,m=1):
  a=defaultdict(int);n=p.deg(m); b,c=t.numerator,t.denominator
  w=[b**i*c**(n-i) for i in range(n+1)]
  for k,v in p.t.items():i=k//m%256;a[k-m*i]+=v*w[i]
  return P(a,p.d*c**n)
 def val(p,t=0):
  a=p.sub(t);assert not set(a.t)-{0};return F(a.t.get(0,0),a.d)
 def row(p,n=None):return [p.t.get(i,0) for i in range((p.deg() if n is None else n)+1)]
x=P({1:1});u=P({256:1});z=1-x
@cache
def mat(n,l,r):
 l,r=F(l),F(r);d=lcm(l.denominator,r.denominator);a=int(d*l);b=int(d*r)
 w=lcm(*(comb(n,k) for k in range(n+1)))
 return [[sum(comb(i,j)*comb(n-i,k-j)*b**j*a**(k-j) for j in range(max(0,k+i-n),min(i,k)+1))*d**(n-k)*(w//comb(n,k)) for k in range(n+1)] for i in range(n+1)],w*d**n
def dot(l,r):return sum(a*b for a,b in zip(l,r) if a and b)
def grid(p,I=None,J=(0,1),du=None,dx=None):
 if I is None:I=(0,F(37,2000))
 a,b=p.deg(256),p.deg();du=du if du!=None else a;dx=dx if dx!=None else b
 assert a<=du and b<=dx and max(p.t,default=0)<65536
 A,d=mat(du,*I);B,e=mat(dx,*J)
 t=[[p.t.get(256*i+j,0) for i in range(a+1)] for j in range(b+1)]
 rows=[[dot(row,col) for col in t] for row in A]
 return [[dot(row,col) for col in B] for row in rows],d*e*p.d
def lo(p,I=None,J=(0,1),du=None,dx=None):
 rows,d=grid(p,I,J,du,dx);return F(min(map(min,rows)),d)
def yes(p,*args,**kw):
 s=lo(p,*args,**kw);assert s>0,float(s);return s
def cells(p,I,J,n):
 a,b=J; step=F(b-a,n);return min(yes(p,I,(a+i*step,a+(i+1)*step)) for i in range(n))
def split(a,depth=24,strict=True):
 if min(a)>=int(strict):return 1,0
 assert depth>0 and min(a[0],a[-1])>=int(strict)
 l=[];r=[]
 while a:
  l.append(a[0]<<(len(a)-1));r.append(a[-1]<<(len(a)-1));a=[i+j for i,j in zip(a,a[1:])]
 i,j=split(l,depth-1,strict);k,m=split(r[::-1],depth-1,strict);return i+k,1+max(j,m)
def bis(p,dep=24,J=(0,1),n=None,strict=True):
 assert not p.deg(256);return split(grid(p,J=J,dx=n)[0][0],dep,strict)
def powers(a):return P(dict(enumerate(a)))
# Direct log-rate jet: H=sqrt(x)*a/q, H'=d/q^2,H''=sqrt(x)*g/q^3,D3H=l/q^4.
def geom(q,K):
 a=q-2*z*q.D();d=z*(a*q+2*x*(a.D()*q-a*q.D()))
 g=2*z*(d.D()*q-2*d*q.D());l=z*(g*q+2*x*(g.D()*q-3*g*q.D()))
 T=K**2*q**2;U=z*q**4;X=K**2*x*a**2+U;Y=K**2*d-U;W=Y+2*X
 h=2*(K**4*(l+3*x*a*g+6*d**2)+2*U*(K**2*(x*a**2-d)-U))
 box=3*Y*W-6*x*a*K**2*(K**2*(g+4*a*d)-2*a*U)
 return a,T,X,Y,W,h,box,2*Y*T,4*X*Y,z**2*q**8
# Orthogonal mixed slots from the two sectional curvatures
H,H1,H2,H3,U,al,be=[P({i:1}) for i in (1,256,65536,32*65536,1024*65536,32768*65536,1048576*65536)]
for e in (-1,1):
 X=H**2+U;Y=H1-U;W=Y+2*X
 Wp=H2+4*H*H1-2*H*U; Wpp=H3+4*H1**2+4*H*H2+(4*H**2-2*H1)*U
 m=-3*e*(H**2+H1);t=-e*(H**2+H1)-2*e*X; R=m+3*t; sq=m*m+3*t*t
 hn=-6*Wpp;ht=-6*H*Wp
 def slots(d,k):
  return d-R/2,2*k-2*(hn+3*ht)+R*R/2-2*R*d,d*d-2*R*d/3-sq/2+R*R/4
 L=slots(m,hn);M=slots(t,ht)
 def residual(g,h,j):return g-e*(al*h/6+be*j)
 rho=3*X-3*be*X**2+al*(3*Y*W-6*H*Wp)
 N=-2*Y*(1-2*al*W-2*be*X)+2*al*(Wpp-H*Wp)
 assert not (e*residual(*L)-rho).t and not (e*(residual(*L)-residual(*M))-N).t
 # H derivatives represented by independent letters. Drop spatial curvature.
 if e==1:
  flat=lambda p:P({i:v for i,v in p.t.items() if not i//(1024*65536)%32},p.d)
  assert all(not flat(r-s).t for r,s in zip(L,[3*H**2,18*(2*H*H2+6*H**2*H1-H1**2),3*H**4]))
  assert all(not flat(r-t-s).t for r,t,s in zip(L,M,[-2*H1,-12*(H3+6*H1**2+3*H*H2),-4*H**2*H1]))
print('tensor slots OK')
for k,d,ee,root in [(1,1,-12,77832181),(F(6,5),F(6,5),-14,77605393)]:
 # x=sech s, strip tanh factor in odd derivatives
 w=k*x; hp=x**2*w-(1-x**2)*x*w.D(); hpp=-x*hp.D();h3=x**2*hpp-(1-x**2)*x*hpp.D()
 nn=(-12*d*hp-12*ee*x**2*(1-x**2)*hp+12*(h3+6*hp**2+3*w*(1-x**2)*hpp)).drop()/(12*k)
 pr=18*d*w**2*(1-x**2)+9*ee*k**2*x**4*(1-x**2)**2-18*(2*w*(1-x**2)*hpp+6*w**2*(1-x**2)*hp-hp**2)
 assert not (pr.D()-36*k*k*x*nn).t
 if k==1:assert not (nn-x*z**2*powers([9,24,-6,-24])).t
 else:print('wall lower',float(cells(5*nn,None,(0,1),16)))
 beta=F(ee,2*d*k*k);f=1-2*(hp+2*w**2*(1-x**2))/d+2*beta*w**2*(1-x**2)
 assert f.D().val()>0>f.D().val(F(1,2)) and f.D().val(1)>0
 l,r=F(root,10**8),F(root+2,10**8);assert f.D().val(l)<0<f.D().val(r)
 print('wall',beta, float(lo(f,None,(l,r))),float(f.val(l)),pr.val(1),12*k*nn.val(1),pr.row()[:4],pr.d)
Umax=F(37,2000);span=(0,Umax)
q=1+u*powers([-7400,16180,-2174,-1880,389])/2000+u**2*powers([-415,668,5020,-2246,-4027])/100
b=(1+11*u/5-57*u**2/4)/2
a,T,X,Y,W,h,box,y,j,R=geom(q,1)
rho=3*X*T-3*b*X**2-u*box; N=-y+b*j-u*h;Fc=T+2*u*W-2*b*X
assert not (2*z*(q*rho.D()-4*q.D()*rho)+3*a*N).t
Q=N.dz().drop(256).drop(256);Z=R.dz();floor=u*(F(9,5)+57*u/4)
assert not (Fc-T*floor).sub(1).t
print('residual',Q.deg(256),Q.deg(),[round(float(yes(p)),8) for p in (q,a,Fc.drop(256),rho-N,2*rho-3*N,(4*q.D(256)*rho-q*rho.D(256)).sub(0))])
print('N quotient; floor',float(cells(Q,span,(0,1),16)),yes((Fc-T*floor).drop(256).dz()))
def intv(a,b):return F(str(a)),F(str(b))
def pt(t):return t,t
def face(p,l,r,I):yes(p,I,pt(l));yes(-p,I,pt(r))
def turn(p):return 2*x*z*q*p.D().D().D()+(3*(1-2*x)*q-42*x*z*q.D())*p.D().D()
Tu=Z*turn(Q)-Q*turn(Z)
E=q*Q.D(256)-8*q.D(256)*Q; K=z*(q*Q.D()-8*q.D()*Q)+q*Q
G=u*E+2*q*Q
cuts=list(map(F,'0 .005 .0088 .013 .0155 .016 .0165 .017 .0185'.split()))
trials=list(map(F,'.15 .173 .37 .41 .427 .433 .44'.split()))
print('outside scaled',float(min(yes(4*F('.492447')*Z-3*Q,(cuts[i],cuts[i+1]),pt(t)) for i,t in zip([0,1,2,3,4,5,7],trials))))
print('outer high',float(yes(580*Z-3000000*u**2*Q,(F('.018'),Umax),pt(F('.454')))))
for i,(g,mult,den,A0,da,b0,b1,db,low,dc) in enumerate([
 (E,1,1,16778858573,12,4375623047402,4375623047514,13,4924470529798,13),
 (G,u**2,1,17515147715209255,18,445823574654714741514,445823574654714752715,21,14523167892219,17),
 (b*G-u*b.D(256)*q*Q,u**2,b,17506677831699095,18,445728699285065015964,445728699285065027166,21,28087036872834,17)]):
 I=intv('.017','.018') if i else intv('.0165','.017');J=intv('.438','.454') if i else intv('.43','.444')
 Jac=g.D()*K.D(256)-g.D(256)*K.D()
 vals=[yes(-K,I,pt(J[0])),yes(K,I,pt(J[1])),yes(K.D(),I,J),yes(-K.D(256),I,J),yes(Jac,I,J)]
 print('box',i,Jac.deg(256),Jac.deg(),[float(v) for v in vals])
 Ia=F(A0,10**da),F(A0+1,10**da);Ja=F(b0,10**db),F(b1+1,10**db)
 for sign,aa,bb in zip([1,-1],Ia,[b0,b1]):
  jj=(F(bb,10**db),F(bb+1,10**db));face(-K,*jj,pt(aa));print('partial',float(yes(sign*g,pt(aa),jj)))
 for sign,trial in zip([1,-1],[low,low+1]):
  print('trial',float(yes(sign*(3*mult*Q-4*F(trial,10**dc)*Z*den),Ia,Ja)))
 C=F('.475') if i else F('.49245');D0=den.sub(Ia[1],256).val() if i==2 else 1
 assert F(low+1,10**dc)*D0<C*(Ia[0]**2 if i else 1)
 print('exterior; turn',[float(cells(3*Q-4*C*Z,Ia if i else I,p,12 if i else 8)) for p in [(0,J[0]),(J[1],1)]],float(yes(Tu,Ia,Ja)))
print('count',[float(F(1440*10**dc,t)) for t in (low+1,low)])
for aa in (F('.017'),F('.018')):
 bb=b.sub(aa,256).val();cc=F('.49245')*aa**2 if aa==F('.017') else F('.000145');print(float(cc),float(cc/bb))
Yd=Y.drop(256)
for i in range(4):
 I=Umax*i/4,Umax*(i+1)/4
 for weight in (1,2*b):
  p=3*Q-4*F('.165')*Z*weight
  minima=[]
  for l in range(16):
   rows,d=grid(p,I,(F(l,16),F(l+1,16)))
   minima.append(F(min(map(min,rows[1 if not i else 0:])),d))
  assert min(minima)>0
  print('limit',i,weight==1,float(min(minima)))
print('Y tail',float(yes(Yd.dz().sub(1))))
for t in [0,F(1,2)]:print('responses',[(float(lo(p,du=15)),float(-lo(-p,du=15))) for p in [(-h).dz().drop(256).sub(t),j.dz().drop(256).sub(t)]])
Fx=lambda p:p.D()*q-2*p*q.D()
fg=2*Fx(W).drop(256);ft=2*(u*Fx(W)-b*Fx(X)).drop(256)
for p,d in [(fg,9),(ft,11)]:print('slope',float(lo(p,J=intv('.3','.4'),du=d)),float(-lo(-p,J=intv('.3','.4'),du=d)))
yes(-(Fc*Q+4*x*z*fg*ft*u+120*u*q**6).drop(256).sub(F('.3')),du=25)
def deriv(Y,q):
 V=Y.D()*q-2*Y*q.D();W=2*z*((1-3*x)*q*V+2*x*z*(V.D()*q-3*V*q.D()));return V,W
Yd=Y.drop(256);V,Zd=deriv(Yd,q);q0=q.sub(0);yd=Yd.sub(0);zd=Zd.sub(0)
for a0 in (-yd*T-Yd*q0**2,(-yd*T+Yd*q0**2).drop(),zd*T**2+Zd*q0**4,(zd*T**2-Zd*q0**4).drop()):yes(a0)
L=b*zd;M=-yd*q0**2;yes(L*M.D(256)-L.D(256)*M)
print('D2',L.sub(0,256).val()/M.sub(0,256).val(),float(L.sub(Umax,256).val()/M.sub(Umax,256).val()))
for a0 in [3*b*(X+Y),b*(3*X+Y),6*u*W]:
 for sig in [1,-1]:cells(F('1.601')*T+sig*a0,span,(0,1),16)
P1=b*q0**4;M=yd**2;B1=4*x*z**2*V**2*P1;C1=q**6*M
G1=(P1.D(256)*M-P1*M.D(256))*V*q+2*P1*M*(V.D(256)*q-3*V*q.D(256))
J=intv('.13','.16');jac=G1.D()*Zd.D(256)-G1.D(256)*Zd.D()
for p,JJ in [(Zd,(0,J[0])),(-Zd,(J[1],F('.4'))),(-Zd.D(),J),(V,J),(4*C1-B1,(F('.4'),1)),(B1-4*C1,pt(F('.14')))]:yes(p,span,JJ)
print('D1 Jacobian',jac.deg(256),jac.deg(),float(yes(jac,span,J)))
for I,n,m,lw in [(pt(0),13462752395,13462752396,21358119),(intv('.0019178826','.0019178827'),13657569871,13657569885,21354745),(pt(Umax),15136032627,15136032628,21558492)]:
 jj=F(n,10**11),F(m,10**11);face(Zd,*jj,I);yes(B1-F(lw,10**7)**2*C1,I,jj);yes(F(lw+1,10**7)**2*C1-B1,I,jj)
 if n==13657569871:
  for t,ii,sig in zip(I,[13657569874,13657569884],[-1,1]):
   jj=F(ii,10**11),F(ii+1,10**11);face(Zd,*jj,pt(t));yes(sig*G1,pt(t),jj)
print('D1 isolations OK')
# parameter derivative and cost of scalar assignment
Ga=(j+h).drop(256).dz().dz();ge=Ga.sub(1);qe=q.sub(1)
Da=6*X**2+j;Db=2*box-h
pops=[ge,(ge*q**8-Ga*qe**8).dz(),Da-Db,qe*(b*ge).D(256)-8*b*ge*qe.D(256)]
print('scalar controls',[float(yes(p)/p.sub(0,256).val()) for p in pops])
print('scalar cost',float((3*u*ge).sub(Umax,256).val()/(4*qe.sub(Umax,256).val()**8)))
print('countertest',bis((-1000*h-j+8000*R).dz().sub(Umax,256)),float(((Da-1000*Db+4000*R).sub(Umax,256).val(F(173,200)))/q.sub(Umax,256).val(F(173,200))**4))
for test in [y,j]:
 ha=h.drop(256);yt=test.drop(256);t=F('.6');det=lambda p:ha.sub(0)*p.sub(t)-ha.sub(t)*p.sub(0)
 dp=det(yt);dd=det(T**2);yes(dd)
 v,w=(('2.1433460348','.058652982448') if test is y else ('4.2870891628','.056394980405'))
 part=dp-F(v)*dd;print('minimax',dp.deg(256),dd.deg(256),split([a[0] for a in grid(part,du=30)[0]],14),float(dp.sub(F(w)*Umax,256).val()/dd.sub(F(w)*Umax,256).val()))
# moment integral over sin^2; use common denominator for beta moments
@cache
def moment(i):return comb(2*i,i)
def integrate(p):
 a=defaultdict(int);n=p.deg()
 for k,v in p.t.items():i=k%256;a[k-i]+=v*moment(i)*4**(n-i)
 return P(a,p.d*4**n)
yes(q-F('.93'));yes(F('1.07')-q);yes(W);yes((2*T-W).dz().drop(256))
series=sum(comb(i+2,2)*(1-q)**i for i in range(8))
for p,r0 in [(Yd*(-2*T+4*(b*F(9,31)-u)*W),31),(4*b*Yd*(9*W/31-X),31),(Yd*(W/2-2*T),29)]:
 yes(10-p);yes(10+p);s=integrate(series*p);print('vary moments',p.deg(256),s.deg(256),float(lo(s,du=r0)),float(-lo(-s,du=r0)))
print('scaled lim',bis(3*Q.sub(0,256)-4*F('.164904282')*z),float((3*Q.sub(0,256)-4*F('.164904283')*z).val(F(1618989,12500000))))
ks=[680,760,821,616,615];qs=[powers([1000]+l) for l in [[-820,485,-446,289,-129],[-558,223,-195,109,-57],[-388,101,-88,38,-24],[-1080,868,-980,1035,-1008,669,-235],[-1069,817,-890,898,-850,550,-194]]]
vs=[(10,2631),(14,1813),(14,2229),(20,1517),(20,1759),(28,1238),(7,3282),(F(17,2),2609),(F(17,2),2674),(10,2212)]
trial=[4799,5092,8527,7070,8111,5996,3653,3627,5570,6018]
counts=[0]*3;on=[];f667=(4*qs[0]+qs[-1])/5
half=F(1,2);quarter=half/2
for i,(k,q) in enumerate(zip(ks+[667],qs+[f667])):
 a,T,X,Y,W,h,box,y,j,R=geom(q,k);C=T**2;Z=R.dz();ys=Y.val()/T.val();V,Y2=deriv(Y,q)
 print(k,integrate(q).val()/k,yes(a),bis(2*(6*X**2+j-2*box+h)*R.val(F('.95'))+R*(j+h).val(F('.95'))))
 yes((2*box-h).dz());yes(3*(6*X**2+j)-2*(2*box-h));yes(ys*T+Y);yes((ys*T-Y).drop());yes((W.val()/T.val()*T-W).drop());yes(W)
 assert (q+4*q.D()).val(1)<0
 for t,sign in [(0,1),(F('.30'),-1)]:assert sign*h.val(t)>0 and (y-h/8-F('.026')*C).val(t)>0
 if i==5:break
 numer=[]
 for ii in range(2*i,2*i+2):
  r,ui=vs[ii];ua=F(ui,100000);b=ua*r
  Fc=T+2*ua*W-2*b*X;N=-y-ua*h+b*j;rho=3*X*T-3*b*X**2-ua*box;PN=N.dz();numer.append(750000*PN/b)
  if i<3:
   eps=F([12328076,2489533,10101781,2920759,9037860,2651573][ii],1000)
   for l,(pl,n,mid) in enumerate([(PN,41,[[half,3*quarter],[half],[half],[],[],[]][ii]),(Fc-eps*k**2,21,[half] if ii%2 else []),(rho,42,[])]):
    cuts=[0]+mid+[1]
    for J in zip(cuts,cuts[1:]):yes(pl,J=J,dx=n);counts[l]+=n+1
   for pl,dp in [(Fc-k**2*F('4978.757'),11),(PN-k**4*689885673,16),(rho-k**4*F('45612791422.8267'),0)]:bis(pl,dp,strict=False)
  for p in [rho-3*(1-b)*C,rho-N,2*rho-N-3*C,PN-C/(200 if i<3 else 500)]:bis(p,3,strict=False)
  for p in [Fc-F('.006575' if i<3 else '.01')*T,F('1.20' if i<3 else '1.30')*T-2*b*X]:bis(p,7)
  assert Fc.val(quarter)/T.val(quarter)<F('.040' if i<3 else '.09') and 2*b*X.val(quarter)/T.val(quarter)>F('1.069' if i<3 else '1.22')
  al,ah,d1,d2,e1,e2=map(F,('1.8 2.1 1.29 3.86 1.40 4.28' if i<3 else '2 2.3 1.24 3.76 1.33 4.15').split())
  for p in [6*ua*W,3*b*(X+Y),b*(3*X+Y)]:bis(ah*T-p,3);bis(ah*T+p,3)
  assert (3*b*(X+Y)-al*T).val()>0
  D1=4*x*z**2*V**2*b; D2=k**4*q**6*ys**2
  for p in [e1**2*D2-D1,e2*T*q**2*ys+b*Y2,e2*T*q**2*ys-b*Y2]:bis(p,3)
  assert (D1-d1**2*D2).val(F(169,2500))>0 and b*abs(Y2.val())>d2*ys*(T*q**2).val()
  M=numer[-1];bis(M-trial[ii]*Z,[2,1,7,0,6,0,3,1,2,0][ii]);assert (M-(trial[ii]+1)*Z).val({2:F(117,1024),4:F(83,1024)}.get(ii,0))<0
  bis(1000*b*M-804467*Z,3);assert (1000*b*M-2853625*Z).val([0,F(2113,20000),F(203331,2500000),0,0][i])<0
  if ii==7:assert (1000*b*M-804468*Z).val()<0
  if ii==4:bis(1000*b*M-2853624*Z,12)
  pd=3*X*T-rho;pn=(-y-N).dz();yes(pd);yes(2*pd-z*pn);yes((pn*Z.val()-pn.val()*Z).drop());on.append(-3*pn.val()/(4*b*Z.val()))
 if i!=1:
  for M in numer:assert (M-8876*Z).val(F(83,1024) if i==2 else 0)<0
 else:
  mix=lambda w:(1-F(w))*numer[0]+F(w)*numer[1];JJ=intv('.10','.11')
  for w in ['.737','.739']:
   M=mix(w);L=z*q*M.D()+(q-8*z*q.D())*M
   yes(L,J=intv('0','.01'));yes(M-8876*Z,J=intv('.01','.10'));yes(M-8876*Z,J=intv('.11','1'))
   yes(L.D(),J=JJ);yes(2*x*z*q*L.D().D()+((3-4*x)*q-30*x*z*q.D())*L.D(),J=JJ);yes(numer[1]-numer[0],J=JJ)
   assert L.val(JJ[0])<0<L.val(JJ[1]);assert (M-8875*Z).val(F(2113,20000) if w=='.737' else 0)<0
  for w in ['.738137691947','.738137691948']:
   M=mix(w);cp=M*Z.val()-M.val()*Z
   if w.endswith('7'):assert cp.val(F('.10562681'))<0
   else:bis(cp,14,JJ)
   print('peak probe',float(M.val()/Z.val()))
  for w,probe in [('.738036403',F(13845,131072)),('.738036404',None),('.738143418',None),('.738143419',0)]:
   p=162248*mix(w)-1440*10**6*Z
   if probe==None:bis(p,17)
   else:assert p.val(probe)<0
print(counts,'model',float(min(on)),float(max(on)))
ws=[P({65536*32**i:1}) for i in range(5)]
q=sum(w*p for w,p in zip(ws,qs));k=sum(w*v for w,v in zip(ws,ks))
a,T,X,Y,W,h,box,y,j,R=geom(q,k);C=T**2
ratio=lambda l,r:min(F(v*r.d,r.t[i]*l.d) for i,v in l.t.items())
def pos(p,n=495):assert len(p.t)==n and min(p.t.values())>0
def at(t):return [p.sub(F(t)) for p in (h,y,j,R,C)]
h0,y0,j0,r0,c0=at(0);print('waist nonpositive',sum(v<=0 for v in h0.t.values()))
for t in [0,'.01']:
 v,Yb,Jb,Rb,Cb=at(t)
 if t:pos(v)
 for l,r in [(Yb,Cb),(Jb,Cb),(3*Jb,4*Rb),(3*Yb,4*Rb)]:pos(l);pos(r)
 ii=max(c0.t);sc=F(Cb.t[ii]*c0.d,c0.t[ii]*Cb.d)
 print('nonpositive branch',*[float(ratio(l,r)) for l,r in [(Yb,Cb),(Jb,Cb),(3*Jb,4*Rb),(3*Yb,4*Rb),(Yb-F('.205')*Jb+sc*h0/20,Cb)]])
 pos(Yb-F('.210')*Jb+sc*h0/20)
@cache
def pair(t1,t2):
 l=at(t1);r=at(t2);pos(-r[0]);return tuple(l[0]*v-r[0]*w for w,v in zip(l[1:],r[1:]))
for l,r in [(0,'.37'),(0,'.38'),(0,'.39'),(0,'.40'),('.01','.40')]:
 yy,jj,rr,cc=pair(l,r)
 for pol in (yy,jj,rr,cc):pos(pol,4845)
 print('det',l,r,*[int(10**12*ratio(l0,r0)) for l0,r0 in [(yy,cc),(jj,cc),(3*jj,4*rr),(3*yy,4*rr),(yy,jj)]])
def uv(t):
 w=W.sub(F(t));pos(w,70);return 2*w*y0-T.sub(F(t))*h0,2*(w*j0-X.sub(F(t))*h0)
for i,t1,t2,el,l,r in [(4,'.25','.37',T.sub(quarter),10,12),(3,'.22','.34',sum(ws)**4,2,1)]:
 U,V=uv(t1);U=U*el;V=V*el;NN,DD,_,_=pair(0,t2);idx=16*65536*32**i;mf=F(V.t[idx],V.d);mn=F(DD.t[idx],DD.d)
 num=l*mn*U+r*mf*NN;den=l*mn*V+r*mf*DD;pos(den,4845);print(t1,int(10**14*ratio(num,den)))
def cone(p,branch):
 out=defaultdict(int);d=65536*32**3
 for i,v in p.t.items():
  a=i//d%32;b=i//(32*d);n=b if branch else a
  for j in range(1+n):
   coeff=comb(n,j)*(556472**(a if branch else j))*(443528**(j if branch else b))
   out[i%d+(a+b-n+j)*d+(n-j)*32*d]+=v*coeff
 return P(out,p.d)
for branch,(U,V) in enumerate([uv('.229194'),pair(0,'.340012')[:2]]):
 U=cone(U,branch==0);V=cone(V,branch==0);pos(V,[1820,4845][branch]);print('split',len(V.t),int(10**15*ratio(U,V)))
for mass,aa,bb,lb in [('.55','-.012166','.20465','1e-5'),('.556472','-.0121187395','.204573870','1e-10')]:
 w=F(mass);al=F(aa);be=F(bb);qm=w*qs[-2]+(1-w)*qs[-1];km=w+615
 ar,tr,xr,yr,wr,hr,dr,yc,jc,rr=geom(qm,km);nr=-yc+al*hr+be*jc;fr=tr-2*al*wr-2*be*xr;rh=3*xr*tr-3*be*xr**2+al*dr
 print('witness',integrate(qm).val()/km,[bis(p) for p in (qm,ar,nr.dz(),rh-nr,fr-F(lb)*tr,tr-yr,tr+yr)])
 t=F('.229194') if mass!='.55' else F('.23');vt,zt=deriv(yr,qm);J=F('.1')
 print('probes',float(fr.val(t)/tr.val(t)),float(3*be*(xr+yr).val()/tr.val()),float(2*be*xr.val()/tr.val()),float(abs(2*sqrt(be*J)*(1-J)*vt.val(J)/(km**2*qm.val(J)**3))),float(abs(be*zt.val()/(km**2*qm.val()**4))))
 print('signs',[(int(hr.val(t)>0),int(jc.val(t)>0)) for t in (0,half)])
# weights: pack each degree-58 projective list after converting power basis.
# Multiplication by a single-probe weight polynomial uses digitwise convolution.
D0=6*X**2+j;D1=2*box-h
@cache
def project(p):
 rows=defaultdict(lambda:[0]*59)
 for i,v in p.t.items():rows[i-i%256][i%256]=v
 assert len(rows)==495
 return {i:[sum(a[k]*comb(58-k,j-k) for k in range(j+1)) for j in range(59)] for i,a in rows.items()}
A0=project(3*D0-2*D1);A1=project(D1)
print('pressure',min(map(min,A0.values())),min(map(min,A1.values())),min(a[0] for a in A1.values()))
for pq in (F(-2,3),-1):
 s=F(19,20);p=2*(D0+pq*D1);r=R.sub(s);t=(j-pq*h).sub(s)
 pp,rr=project(p),project(R);m=R.d*t.d;n=p.d*r.d;g=gcd(m,n);m//=g;n//=g
 upper=495*(m*max(map(abs,r.t.values()))*max(abs(v) for row in pp.values() for v in row)+n*max(map(abs,t.t.values()))*max(abs(v) for row in rr.values() for v in row))
 base=2*upper+1;defl=defaultdict(int)
 for i,row in pp.items():
  v,w=0,0
  for a0,b0 in zip(row[::-1],rr[i][::-1]):v=v*base+a0;w=w*base+b0
  v*=m;w*=n
  for k0,val in r.t.items():defl[k0+i]+=val*v+t.t[k0]*w
 counter=Counter()
 for v in defl.values():
  row=[]
  for ii in range(59):v,r0=divmod(v+upper,base);row.append((r0-upper)*(mat(58,0,1)[1]//comb(58,ii)))
  assert v==0;counter[split(row,2)[0]]+=1
 print('mixed',pq,sorted(counter.items()))
for pq,win,d in [(F(9,31),4,F(8481195135888357,24800000000000000)),(F(-6,31),2,F(156869317169759487,242187500000000000)),(-1,2,F(8538734011822152152,22692580995753387))]:
 gap=lambda p:3*(j-p*h)-4*d*R
 v=gap(pq);v=v.dz().dz().sub(1) if pq==-1 else v.sub(0);pos(v,494);assert 8*65536*32**win not in v.t
 if pq>0:pos(gap(-1).sub(0))
 elif pq!=-1:
  pos(gap(F(-1,3)).sub(0));pos(gap(F(-1,3)).sub(F('.05')));pos(gap(-1).sub(F('.05')))
 winp=P({i%256:-vv for i,vv in gap(pq).t.items() if i-i%256==8*65536*32**win},gap(pq).d)
 yes(winp.dz().dz().dz() if pq==-1 else winp.dz().drop())
 print('minimum',float(d))
# Arbitrary-box minimum: isolate root in pure shape, transfer necessity using a norm estimate.
qm=qs[-1];_,Tm,Xm,Ym,Wm,hm,dm,ym,jm,_=geom(qm,615)
det=lambda p:(hm.val()*p-p.val()*hm).dz().drop()
U,V=map(det,[ym,jm]);S=U.D()*V-U*V.D();J=intv('.36','.37');yes(-S.D(),J=J);yes(V,J=J)
m=368136976039817667300763674484016996140013571;Jm=(F(m,10**45),F(m+10,10**45));assert S.val(Jm[0])>0>S.val(Jm[1]);print('contact',U.deg(),V.deg(),S.deg())
for sign,bb in zip((1,-1),intv('.20137422030705832855','.20137422030705832856')):
 aa=(ym.val()-bb*jm.val())/hm.val();zz=bb*V-U;yes(-sign*zz,J=Jm);yes(zz,J=(0,J[0]));yes(zz,J=(J[1],1));yes(zz.D().D(),J=J)
 Nc=-ym+aa*hm+bb*jm;assert not (hm.val()*Nc-x*z*zz).t
 yes(3*Xm*Tm-3*bb*Xm**2+aa*dm-Nc-F('.00161')*10**24)
 yes(2*x*z*qm*zz.D().D().D()+((9-12*x)*qm-42*x*z*qm.D())*zz.D().D(),J=J)
 print('optimizer',float(aa),float(1-2*(aa*Wm+bb*Xm).val(quarter)/Tm.val(quarter)))
# The root displacement is at most 1e-44. Bound derivatives by coefficient one-norms.
def norm(p):return F(sum(map(abs,p.t.values())),p.d)
for v in (h,y,j):assert 58*norm(v)<10**48
# Round second entries only, on the scale of the original integer inputs.
def trunc(p):
 a=p.sub(Jm[0]);return P({i:v//a.d for i,v in a.t.items()})
hm2=trunc(h);ym2=trunc(y);jm2=trunc(j);err=10001
assert max(hm2.t.values())<-err
Dy=h0*ym2-y0*hm2;Dj=h0*jm2-j0*hm2;pos(Dj,4845)
assert min(Dj.t.values())>Dj.d*err*(norm(h0)+norm(j0))
slack=5000*Dy-1007*Dj;assert len(slack.t)==4845
assert min(v for i,v in slack.t.items() if i!=16*65536*32**4)>slack.d*err*(6007*norm(h0)+5000*norm(y0)+1007*norm(j0))
print('mixed necessity OK')
# Fixed-shape moment enclosure: uniform absolute bound and exact arcsine power moments.
for i,(q,k) in enumerate(zip(qs+[f667],ks+[667])):
 a,T,X,Y,W,h,box,y,j,R=geom(q,k);S=1-q/625
 assert lo(q-250)>=0 and lo(1000-q)>=0
 # Avoid any degree overflow by ordinary integer Horner arrays for the long series.
 A=[0]
 for n in reversed(range(128)):
  b=[0]*(len(A)+S.deg())
  for ii,vv in S.t.items():
   for jj,v in enumerate(A):b[ii+jj]+=vv*v
  b[0]+=comb(n+2,2)*S.d**(128-n);A=b
 def mval(p):
  assert norm(p)<510000000
  deg=len(A)-1+p.deg();weights=[comb(2*n,n)*4**(deg-n) for n in range(deg+1)]
  return F(sum(vv*dot(A,weights[ii:]) for ii,vv in p.t.items()),p.d*4**deg*S.d**128)
 mY,mXY,mWY=[mval(p/(k**5*625**3)) for p in (Y*T,Y*X,Y*W)]
 error=510000000*comb(130,2)*F(3,5)**128/(1-F(3,5)*F(131,129));assert error<F('4.4e-16')
 low=(mY-error)/(2*(mWY+error));high=(mY+error)/(2*(mWY-error))
 print('shift',k,float(low),float(high),float(mXY/mWY))
 ends=vs[2*i:2*i+2] if i<5 else [(10,2540),(10,2553)]
 for r,v in ends:
  ut=F(v,10**5);bt=r*ut;dl=bt*F(9,31)-ut
  print(round(float(-2*mY+4*dl*mWY),11),round(float(4*bt*(F(9,31)*mWY-mXY)),11))
 if i==0:
  for nn in (244,245):print('substitute',nn,float(-2*mY+4*(F('.2631')*(F(9,31)-F(40,31*nn))-F('.02631'))*mWY))
assert F('.04846527411367')<low<high<F('.04846527411369')
for d0 in (F('.04846527411367'),F('.04846527411369'),0):
 if d0:
  b0,b1=31*d0/9,F(31,9);J=intv('.80559761','.80559763');I=intv('.026211543','.026211544');probe=F('.8056');checks=intv('.024','.027')
 else:
  b0,b1=0,10;J=intv('.80180','.80181');I=intv('.02574166506898','.02574166506899');probe=F('.8018077');checks=intv('.025','.026')
 p=(-y+b0*j).dz();s=(b1*j-h).dz();umin=-p.val()/s.val();yes((p+umin*s).drop());yes(-s,J=(3*quarter,1))
 pol=p*s.D()-s*p.D();row=grid(pol,J=(3*quarter,1))[0][0];assert pol.val(J[0])<0<pol.val(J[1]);signs=[int(i>0)-int(i<0) for i in row];assert sorted(signs)==signs and 0 not in signs
 print('rate',float(umin),pol.deg(),signs.count(-1),signs.count(1),bis(p+I[0]*s));assert (p+I[1]*s).val(probe)<0
 for t in I:
  M=p+t*s;yes(M.D().D(),J=J);yes(turn(M),J=J)
 for t in checks:
  b=b0+b1*t;bis(T+2*t*W-2*b*X-T/500,1);bis(3*X*T-3*b*X**2-t*box-z*(p+t*s),1)
 for jj in range(3):yes(p+I[1]*s,J=(quarter*jj,quarter*(jj+1)))
 if not d0:
  for t,l in [(umin,F('.04617307994')),(I[1],F('.02301265602'))]:
   print('floor',bis((1-l)*T+2*t*(W-10*X)))
   tv=t if t==umin else I[0];assert ((1-l-F('1e-11'))*T+2*tv*(W-10*X)).val(F('.26215253'))<0
  for n in [630,631]:print('change',n,[float((10*(F(9,31)-F(40,31*n))-1)*t-d) for t,d in [(I[0],high),(I[1],low)]])
print('end')
q=u*qs[3]+(1-u)*qs[4];k=615+u
a,T,X,Y,W,h,box,y,j,R=geom(q,k)
h0,y0,j0=h.sub(0),y.sub(0),j.sub(0)
Uf,Vf=2*W*y0-T*h0,2*W*j0-2*X*h0
Un,Vn=(h0*y-h*y0).dz().drop(),(h0*j-h*j0).dz().drop()
I=intv('.556472073','.556472075');beL,beH=intv('.204573866360','.204573866380');mid=F('.204573866370')
Jf=intv('.2291936906','.2291936908');Jn=intv('.3400118020','.3400118023')
yes(h0,I);yes(q,I);yes(a,I)
for l,pl,vl,J,Jp,sg in [('f',Uf,Vf,intv('.22','.24'),Jf,-1),('n',Un,Vn,intv('.33','.35'),Jn,1)]:
 Sx=pl.D()*vl-vl.D()*pl;Su=pl.D(256)*vl-vl.D(256)*pl
 for t0,sgn in zip(I,[-sg,sg]):yes(sgn*(pl-mid*vl),pt(t0),Jp)
 yes(vl,I,J);yes(-Sx.D(),I,J);yes(sg*Su,I,J);face(Sx,*Jp,I)
 for t0,sgn in zip([beL,beH],[1,-1]):
  yes(sgn*(pl-t0*vl),I,Jp)
  for J2 in [(0,J[0]),(J[1],1)]:yes(t0*vl-pl,I,J2)
 print('edge',l,'OK')
for b in (beL,beH):
 ac=y0-b*j0;yes(-ac,I)
 yes(h0*(3*X*T-3*b*X**2+y-b*j)+ac*(box-h),I)
 print('dec',float(lo(-ac,I)))
print('edge contacts OK')
# Lower bounds for coefficient functions at the two unknown probes.
# Interval controls in x; round down to integers in original input units.
qmix=sum(w*p for w,p in zip(ws,qs));kmix=sum(w*v for w,v in zip(ws,ks))
_,Tm,Xm,Ym,Wm,hm,_,ym,jm,_=geom(qmix,kmix)
hm0,ym0,jm0=hm.sub(0),ym.sub(0),jm.sub(0)
@cache
def lower(p,J):
 rows=defaultdict(lambda:[0]*(p.deg()+1));matx,d=mat(p.deg(),*J)
 for i,v in p.t.items():rows[i-i%256][i%256]=v
 return P({i:min(dot(row,w) for w in matx)//(d*p.d) for i,row in rows.items()})
def prod(c,p,J):
 pospart=P({k:v for k,v in c.t.items() if v>0},c.d)
 return pospart*lower(p,J)-(c-pospart)*lower(-p,J)
# For each original weight power and each split power use the smaller
# ray factors for a positive contribution and larger for a negative one.
def conelow(p,branch):
 out=defaultdict(int);d=65536*32**3;size=10**9
 for i,v in p.t.items():
  a=i//d%32;b=i//(32*d);n=b if branch else a
  left=int(I[int(v<0)]*size);right=int((1-I[int(v>0)])*size)
  for j in range(1+n):
   coeff=comb(n,j)*left**(a if branch else j)*right**(j if branch else b)
   out[i%d+(a+b-n+j)*d+(n-j)*32*d]+=v*coeff
 return P(out,p.d)
for branch,J,deg,cnt in [(True,Jf,12,1820),(False,Jn,16,4845)]:
 if branch:
  pos(lower(Wm,J),70)
  den=prod(2*jm0,Wm,J)+prod(-2*hm0,Xm,J)
  gap=prod(2*(ym0-beH*jm0),Wm,J)+prod(-hm0,Tm-2*beH*Xm,J)
 else:
  pos(lower(-hm,J))
  den=prod(hm0,jm,J)+prod(-jm0,hm,J)
  gap=prod(hm0,ym-beH*jm,J)+prod(-ym0+beH*jm0,hm,J)
 den,gap=conelow(den,branch),conelow(gap,branch)
 pos(den,cnt);idx=deg*65536*32**3
 print('sharp mixed',cnt,len(gap.t),sum(v<=0 for v in gap.t.values()),gap.t[idx]<0)
 assert len(gap.t)==cnt and min(v for i,v in gap.t.items() if i!=idx)>0
# Also test the scalar obstruction at the relaxed crossing and the regime.
for b in (beL,beH):
 pn=x*(b*Vn-Un)
 print('turn at relaxed optimum',float(lo(turn(pn),I,Jn)),float(-lo(-turn(pn),I,Jn)))
 yes(pn.D().D(),I,Jn);yes(turn(pn),I,Jn)
 yes(3*b*(X+Y)-F('1.93')*T,I,pt(0));yes(2*b*X-F('1.0798')*T,I,pt(0))
 V,Y2=deriv(Y,q);yes(T-Y,I);yes(T+Y,I)
 yes(4*x*z**2*b*V**2-F('.5946')**2*k**4*q**6,I,pt(F('.1')))
 yes(-b*Y2-F('1.8396')*T*q**2,I,pt(0))
# Additional tests on contacts, costs, marked probes and list counts
for i,(q,k) in enumerate(zip(qs+[f667],ks+[667])):
 a,T,X,Y,W,h,box,y,j,R=geom(q,k);Z=R.dz();end=[]
 if i==2:
  cost=3*(j+h).dz().dz();base=4*q**8
  az=(cost.D().val(1)*base.val(1)-cost.val(1)*base.D().val(1))/base.val(1)**2
  bz=3*h.dz().val(1)/base.val(1);print('cusp',az,bz)
  assert az>0 and bz>0
 if i<5:
  for r,n in vs[2*i:2*i+2]:
   ua=F(n,100000);b=ua*r;M=(-y-ua*h+b*j).dz();end.append((M,b))
   bis((1-F('.424'))*T-2*(F(9,31)*b-ua)*W,2)
   if i==2 and r==28:assert ((1-F('.006577'))*T+2*ua*W-2*b*X).val(F('.276'))<0
   if i==0 and r==10:assert (2*b*X-F('1.1995')*T).val(F('.229'))>0
  for ix,(M,b) in enumerate(end+([(end[0][0]+end[1][0],end[0][1]+end[1][1])] if i==1 else [])):
   if ix==0 and i in (1,2) or ix==2:
    t=(F(117,1024) if i==1 else F(83,1024)) if not ix else F('.1093');J=(t-F('.002'),t+F('.002'))
    for jj in [(0,J[0]),(J[1],1)]:bis(M*Z.val(t)-Z*M.val(t),8,jj)
    L=z*q*M.D()+(q-8*z*q.D())*M
    yes(L.D(),J=J);yes(2*x*z*q*L.D().D()+((3-4*x)*q-30*x*z*q.D())*L.D(),J=J)
   else:bis((M*Z.val()-Z*M.val()).drop(),3)
  if i==1:
   w=F('.7381');bis(750000*((1-w)*end[0][0]/end[0][1]+w*end[1][0]/end[1][1])-8875*Z,7)
 if i==5:
  for ua in intv('.02540','.02553'):
   bis(F('.98')*T+2*ua*(W-10*X));bis((-y+ua*(10*j-h)).dz()-T**2/250);bis(F('.485')*T-2*ua*59*W/31)
  V,Y2=deriv(Y,q);ys=Y.val()/T.val()
  print('667 proxy at B=.25',float(3*F('.25')*(X+Y).val()/T.val()),float(abs(sqrt(.25*4*.0676)*(1-.0676)*V.val(F('.0676'))/(k*k*q.val(F('.0676'))**3*ys))),float(F('.25')*abs(Y2.val())/((T*q**2).val()*ys)))
  slope=(10*j-h).dz();umin=y.val()/slope.val();assert 30*umin*(X+Y).val()/T.val()>F('2.065');print('waist mass pole',float(-(-y+umin*(10*j-h)).dz().D().val()/slope.val()))
assert 1440*10**6/F('8875.34147138')>162247 and 1440*10**6/F('8875.34147136')<162248
for gap in [F(9,31)-F(1,10)-F('.048686395986852')/F('.2631'),F(9,31)-F(1,10)-F('.048465274113679')/F('.2574166506898')]:
 print('thresholds',float(gap),float(40/(31*gap)),float(55/(62*gap)))
# Extracted ratios and finite-copy choices
print('exceptions',[(ns,nm,nv,2*(2*ns+6*nm-36*nv),2*ns+11*nm+124*nv) for nv in range(2) for ns in range(90) for nm in range(17) if 0<2*ns+11*nm+124*nv<=178 and F(2,1)/F('19.8')<F(2*ns+6*nm-36*nv,2*ns+11*nm+124*nv)<F(2,1)/F('18.84')])
yes(-Y.dz(),J=(3*quarter,F(7,8)))
for uu in intv('.024','.027'):
 for dl in intv('.04846527411367','.04846527411369'):
  b=(uu+dl)*31/9
  assert (F('.956')*T+2*uu*W-2*b*X).val(quarter)<0
  assert (3*b*(X+Y)-F('2.05')*T).val()>0 and (y-dl*h-F('.7374')*T**2).val()>0
for b,lo1,lo2 in [(F('.2496'),F('1.29'),F('3.93')),(F('.254'),F('1.31'),F('4.005'))]:
 assert (4*x*z**2*V**2*b-lo1**2*k**4*q**6*ys**2).val(F('.0676'))>0 and b*abs(Y2.val())>lo2*ys*(T*q**2).val()
print('667 checked')
PY
```

Observed output:

```text
tensor slots OK
wall -6 -3.1502916745975265 -3.1502916745975225 18 0 [0, 0, 0, 108] 1
wall lower 0.012062263488769532
wall -875/216 -3.2619101395119876 -3.2619101395119827 648/25 72/5 [0, 0, 648, 23328] 125
residual 16 33 [0.93012966, 0.6262272, 1.8, 1.08417567, 2.16808222, 1.72214255]
N quotient; floor 0.002628264863368091 4960602824518294153646926749/3276800000000000000000000000
outside scaled 0.003440641034208438
outer high 5.345791123306205
box 0 29 65 [1.0017939447690647, 0.9819787144578347, 221.6433581902205, 2493.5113422378186, 8907216.938267931]
partial 3.312702956770413e-08
partial 1.1686153907613419e-08
trial 1.7110649034737373e-13
trial 4.3353757598929154e-14
exterior; turn [0.006718518714638901, 0.007011522114878247] 955.3745813484742
box 1 31 65 [0.49640183626794293, 0.7672438882387248, 240.82771115676147, 2597.3255153029977, 208136.52356005638]
partial 8.409119312246289e-16
partial 2.977940763192224e-16
trial 4.612371881288906e-18
trial 1.665947521291108e-17
exterior; turn [0.0388304603459833, 0.04520055701323715] 948.6902025426137
box 2 32 65 [0.49640183626794293, 0.7672438882387248, 240.82771115676147, 2597.3255153029977, 107390.98986706485]
partial 3.552319954007631e-18
partial 5.825221003232636e-16
trial 9.356524754073703e-19
trial 1.0064458295385548e-17
exterior; turn [0.03875008385533292, 0.04725257563332524] 948.8271805039244
count [5126920.317439138, 5126920.3174393205]
0.00014231805 0.0002754680415094915
0.000145 0.0002801978389983217
limit 0 True 0.0194999373097809
limit 0 False 0.016194320473145275
limit 1 True 0.15621459676601615
limit 1 False 0.1512059851703251
limit 2 True 0.033650661430656204
limit 2 False 0.02827059923366712
limit 3 True 0.0747052751203536
limit 3 False 0.061304764252612956
Y tail 1.5156398452686988
responses [(-86.3803339502051, -76.256), (-35.12, -26.86345735981367)]
responses [(92.83625, 123.47272390561129), (43.47975, 47.8829171467525)]
slope 55.040768 69.62229710890722
slope -8.008096 -2.5112621377923743
D2 13546/2195 5.8698401483480565
D1 Jacobian 44 49 11649920.312003056
D1 isolations OK
scalar controls [1.0, 1.0, 0.8379578927538547, 0.883934633556591]
scalar cost 15.690806302849968
countertest (4, 3) -6.733532625797747
minimax 26 23 (15, 14) 2.143346034852487
minimax 26 23 (15, 14) 4.287089162818883
vary moments 17 31 -0.25428956653225804 -0.04179212157822545
vary moments 17 31 -0.25428956653225804 -0.06955179430438449
vary moments 15 29 -0.30319140625 -0.0776969556877435
scaled lim (21, 18) -2.8067567787185203e-09
680 174023/174080 379 (1, 0)
760 194423/194560 522 (1, 0)
peak probe 8875.341471376465
peak probe 8875.341471369573
821 52535/52544 639 (1, 0)
616 1261335/1261568 269 (2, 1)
615 628277/629760 262 (3, 2)
667 682529/683008 1778/5 (1, 0)
[420, 198, 258] model 0.472016414965496 0.641597645878272
waist nonpositive 10
nonpositive branch 0.5848214455797199 1.7352696514892119 0.56061015 0.106018386991875 0.24081979745194734
nonpositive branch 0.5499590112752833 1.6373813104348125 0.5508796248860504 0.10359597423930071 0.22794788267089452
det 0 .37 63671752738 261628163759 103691245583 24462787713 201373166330
det 0 .38 64222716214 266501683507 105467598722 24408178310 201332749549
det 0 .39 64240595218 269109642351 105269039339 24205362873 201237200890
det 0 .40 63676868888 269215558739 104337247857 23837228038 201090243574
det .01 .40 48287741982 203012711457 83161898867 19569424897 198298208375
.25 20428190466185
.22 20452295373552
split 1820 204573866726668
split 4845 204573865849895
witness 25183671/25212928 [(1, 0), (1, 0), (4, 3), (1, 0), (4, 3), (1, 0), (1, 0)]
probes 7.676776669684485e-05 1.934003895 1.0802271124059908 0.5943956000796625 1.8389199935703886
signs [(1, 1), (0, 0)]
witness 157401811579/157582456832 [(1, 0), (1, 0), (10, 9), (1, 0), (11, 10), (1, 0), (1, 0)]
probes 9.911409932891094e-09 1.9333718277987182 1.0798025602804329 0.5946713512708539 1.8396315161485266
signs [(1, 1), (0, 0)]
pressure 12133277584641964980000 0 1447900763130970000000000
mixed -2/3 [(1, 4845)]
mixed -1 [(1, 4638), (2, 198), (3, 9)]
minimum 0.34198367483420794
minimum 0.6477184708944907
minimum 376.27866188601735
contact 56 56 97
optimizer -0.00912831093254384 -0.01731073889100026
optimizer -0.00912831093254384 -0.01731073889100026
mixed necessity OK
shift 680 0.048686395986851976 0.04868639598685402 0.3544502041825721
0.00130566867 -0.01587719634
0.00646802885 -0.01531717969
substitute 244 -3.625221854927638e-06
substitute 245 1.7188348312136107e-06
shift 760 0.056377959194053286 0.056377959194057144 0.3334679035169155
0.00603867791 -0.00681505579
0.00837000533 -0.00662593068
shift 821 0.05879751746593753 0.058797517465945096 0.3142648854646882
0.00668246577 -0.00218602739
0.00764583823 -0.002153964
shift 616 0.04307360360218372 0.043073603602185165 0.37327541789531526
-0.01218311021 -0.02525104239
-0.00633372228 -0.02437449906
shift 615 0.047851335186069384 0.04785133518607078 0.38712903054327685
-0.0118636561 -0.03033940214
-0.00793121622 -0.02952648931
shift 667 0.04846527411367719 0.04846527411367905 0.35972335428115165
-0.00012772046 -0.01825405597
0.00012848892 -0.01834748224
rate 0.024179462790416235 99 23 77 (11, 10)
rate 0.024179462790386227 99 23 77 (11, 10)
rate 0.025131434159591806 98 21 78 (20, 19)
floor (17, 16)
floor (17, 16)
change 630 [-2.958962497309028e-07, -2.958962290427841e-07]
change 631 [5.396394759227504e-07, 5.396394966111938e-07]
end
edge f OK
edge n OK
dec 1.1711623592204814e+22
dec 1.1711623607697424e+22
edge contacts OK
sharp mixed 1820 1820 1 True
sharp mixed 4845 4845 1 True
turn at relaxed optimum 9.31606512959691e+49 9.316065242744302e+49
turn at relaxed optimum 9.316065117046439e+49 9.316065230193831e+49
cusp 8680032973014105681380/1611173250698490477 645193037388352/35512646315733
667 proxy at B=.25 2.0547 1.2997023475096539 3.942218700954345
waist mass pole -0.015325994704087333
thresholds 0.00527356511170633 244.67747212998015 168.21576208936136
thresholds 0.002046981596667373 630.3537768712212 433.36822159896457
exceptions [(27, 0, 1, 36, 178)]
667 checked
```
