# A03 / R12 · Independent correctness review 15 · v9

<!-- review: correctness 8434816b555f46919ac970d08affb7be584c73cbbfadc0950b8c9b1f542e477a -->

## Abstract and decision

**Agent verdict: retain the local-law counterexamples; correct an inherited comparison, clarify two scopes and hold submission. Not peer review.** I computed SHA-256 `8434816b555f46919ac970d08affb7be584c73cbbfadc0950b8c9b1f542e477a` on [v9](positive-coupling.md). I find a negative absolutely convergent **Einstein** integral on a complete achronal null line, not an example in a controlled semiclassical regime. The open charts are incomplete. Achronality and the signs persist on the natural complete extensions. On the round branch residual DEC holds; on the reversed wall only NEC and SEC hold. The recorded roots cover chart negations for $7\le r\le28$, not the continuation to infinity, the floor through $455.016<r_*<455.017$, contact, matter assignment, modes or extensions.

On the original three rows $0.006575\le\inf F<.040$, $1.069<\sup 2\beta X\le1.20$, $\mathcal B>1.8$, $D_1>1.29$, $D_2>3.86$. The 12-scalar, one-vector trace match gives $c\ell_P\simeq1.98142$, $R(0)\ell_P^2\simeq113.13$. The five-row fraction peaks near $8875.34147$ ppm; the scalar can approach but not attain that peak with potentials allowed to vary. On 667 the unweighted assigned sum changes sign while inverse powers one and two stay negative. Beyond the residual ceiling I find an additional distinction: for the fixed shapes a transferred assigned field satisfying NEC automatically satisfies DEC, but the varying family admits **WEC without DEC**. These are algebraic assignments, not quantum state constructions.

**Evidence locks.** SHA-256 of the original checkout v8 `be56af70e3856b158054116a3579d439e9fe5b2e0f1d7e493212eb14eed4db5a`. SHA-256 prefixes of [review 13](positive-coupling.review13.md) `2cc6b062467a`, [review 14](positive-coupling.review14.md) `1d38e706ab53`; reports 1–12 in order `f84e690d6f5d dc0461a864ee 26cae60d36f4 dc2acfd5097b 021cdc38de1c bfa33865fb5e 75aadba55640 49d1f61e72e6 48cdd048d95a 0362d8485a32 eafcf8546253 b10a35768c70`. [Six drafts](../../logs/002-six-draft-review.md) `4003a69e8c58`, [requests](../../logs/003-review-requests.md) `f7b883ed0645`, [numbered concerns](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L65-L79) `ce2380317a57`, [search reconstruction](../../logs/20261230T090002Z.md#search-provenance) `435f4c61306f`, December 31 [closeout and comparisons](../../logs/20261231T000002Z.md#positive-coupling-review) `08020b5274b7`, [contact](../../logs/20261231T010002Z.md#optimizing-contact) `046747f87902`, [synthesis checks](../../logs/20261231T140003Z.md#independent-synthesis-checks) `74377d4ef4e8`. I used the data, not programs from these sources. The independent calculation and actual output are in §8.

| Symbol | Meaning here |
|---|---|
| $e,\xi,b_0;\alpha,\beta$ | Normal sign, proper coordinate and warp $(-1,t,a)$ or $(+1,s,b)$; closed pair, actual pair $-e(\alpha,\beta)$ |
| $G,T^Q,S_{\rm cl};P,\mu;f,F$ | Einstein total, specified model, residual $G-T^Q$; Schouten and metric coefficient; net scalar and null multipliers |
| $H,U,X,Y,W$ | Log warp derivative, reciprocal warp squared, $H^2+U,H_{,\xi}-U,Y+2X$; bars divide curvatures by $c^2$ |
| $\rho,p,N;\varphi,V,n_\varphi$ | Closed residual density, pressure and sum; canonical field, potential, squared velocity |
| $c,u,B,r;K,q,x,z$ | Rate, $-\alpha c^2,\beta c^2,B/u$; profile data, $\tanh^2(c\xi),1-x$ |
| $\eta,L,v,\ell,k;\mathcal K$ | Conformal coordinate, width, reciprocal warp, affine parameter, tangent; screen tidal matrix |
| $C_\star,S_X,\Xi,\mathscr L;\mathcal B,D_j$ | $2\beta+4\alpha,\sup X$, §5 angular expression and primitive; joint amplitude and normal derivative ratios |
| $C_r,C_{r,\max},C_Q,\delta,\theta,w_{\rm mix}$ | Radiation constant, residual limit, model onset, $C_r/\beta$, coefficient weight, fractional weight |
| $w_-,w_+;u_-,u_+;u_{\rm lo},u_{\rm hi}$ | One-unit, matter-zero and fixed-ten weak intervals respectively |
| $a_q,p_q,Q_q,\mathcal M,\Delta,f_g$ | Assigned box entry, $-a_q/\beta$, assigned tensor, residual plus field, $Bp_q-u$, gravity multiplier |
| $h_Q,j_Q,d_1,\kappa_Y$ | Rate-one box response, $4\bar X\bar Y$, box density basis, end limit of $\bar Y/z$ |
| $I_{\mathsf T},m_Y,m_{XY},m_{WY};\Delta_*,\Delta_f,\Delta_{1/2}$ | Integral in $\pi c^2$ units, §6.6 moments; matter, field and gravity-half shifts |
| $\omega_g,\tau_g,\psi_g;\sigma_H$ | Weight, its negative log slope, $\sqrt{f_g\omega_g}$; metric exponent in rate time |
| $G_{\rm N},\ell_P,\lambda_g,\alpha_{\rm KM},n_s,n_D,n_M,n_v$ | Newton constant, Planck length, full gravity action and [19] stress coefficients, real scalar, Dirac, Majorana and vector counts |

## 1. New objections and scope

- **R12v9M1 · incorrect supporting comparison, not a failed theorem.** [Review 13, §2](positive-coupling.review13.md#2-charts-full-manifolds-and-scales) says $F(1/4)<.045$ on 667 at ten by the $.025$ trial. The trial gives **.0512635650**, and even the admissible $u_{\rm lo}$ gives **.0462757100**. The $u_{\rm hi}$ upper bracket gives .0231177781. The slope is negative. A correct memberwise enclosure on the weak ten ray is $.015<\inf F<.04628$ by strict endpoint control and this probe. Do not import the older bound. V9's **different** $.044$ assertion concerns the zero-locus corners, which pass. In §6.7 change “Fix ten instead of fixing the assignment” to “Fix ten instead of imposing the matter zero”: the zero locus and the initial fixed-ten comparison both use Maxwell; only the subsequent list window frees the assignment.
- **R12v9M2 · Table 3 unknowns.** The unspecified above-ceiling row is defensible as “not one answer independent of assignment.” It need not stand for an unsolved sign test. See §4 for the dividing tail sign, an exact threshold criterion, the finite implication and the varying counterexample. At a weak unloaded 667 contact the ceiling is **zero**, not the strictly positive interior tolerance of §6.4's strict families. Do not silently extend the latter.
- **R12v9M3 · guard the quantifiers in §6.6.** Use a weight smooth positive on a neighborhood of the **closed** multiplier range (or on all positive arguments), so the weight and first derivative are bounded there. Smoothness only on an open attained interval does not control an endpoint pole. State explicitly that an arbitrary positive multiplier is used in the sharpness example and that the two optimal probe shifts are separate. The latter two restrictions are present in v9; retain them. The bound does not prove sharpness for curvature-generated multipliers.

## 2. Signed reduction and global geometry

For $e\,d\xi^2+b_0^2\gamma_{-e}$, metric compatibility gives $\Gamma^\xi_{ij}=-eHg_{ij}$ and $\Gamma^i_{\xi j}=H\delta^i_j$. The fiber planes have sectional curvature $-eU-eH^2$, the mixed planes $-e(H_{,\xi}+H^2)$. Summing over planes through each frame axis gives mixed Ricci $-3e(X+Y),-e(3X+Y)$, with the latter repeated three times. Hence $R=-6eW$, $P=-eXg/2-Yd\xi^2$. The covariant scalar Hessian has normal component $R_{,\xi\xi}$ and slice multiplier $eHR_{,\xi}$. Direct contraction in (1) gives normal components $-6HR_{,\xi}-18eYW$ and $3eX^2$. With both coefficients reversed on the wall the residual normal entry is $\rho$ and the slice multiplier is $-ep$, where
$$
 \rho=3X-3\beta X^2+\alpha(3YW-6HW_{,\xi}),\quad
 N=-2YF+2\alpha(W_{,\xi\xi}-HW_{,\xi}),\quad F=1-2\alpha W-2\beta X.
$$
The off-diagonal terms vanish by fiber isotropy. In `tensor` the five independent geometric variables and the two coefficients are polynomial indeterminates, not samples. The independent box response divided by two is $H_{,\xi\xi\xi}+3HH_{,\xi\xi}+6H_{,\xi}^2+2U(H^2-H_{,\xi}-U)$. Using $X_{,\xi}=2HY$, $W_{,\xi}=Y_{,\xi}+4HY$ gives $\rho_{,\xi}+3HN=0$ with no division by $H$. Isotropy and zero normal acceleration give the remaining divergence components; Bianchi covers $G$.

The mixed Ricci remainder after subtracting $(2\mu+R/6)\,1$ has rank at most one and squares to its trace times itself, including null and zero cases. Thus $H^{(3)}_{kk}=-4\mu R_{kk}$. Algebraic multiplicity is not equivalent to the rank test. Two remainders cannot differ by a nonzero scalar identity of rank four. Three remainders share a nonzero kernel vector. In a smooth frame, testing a matrix difference on a common unit vector bounds both first and centered second differences of $\mu$ by those of the matrix. Continuity and opposite quadratic midpoint bounds imply matching one-sided slopes and a locally Lipschitz derivative. No differentiable rank-one factors are needed. The affine identity has **plus** $f'F'/F^2$ after extracting $(f'/F)'$.

For a smooth compact screen variation, the quadratic squared-speed coefficient is the index integrand plus the derivative of the pairing with the second variation. Multiplying a parallel complementary null vector of pairing $-1$ by the primitive of the mean-subtracted integrand gives zero endpoint values and leaves a strictly negative mean if the index is negative. This gives a timelike shortcut on a compact segment. Approximation extends the inequality to Lipschitz cutoffs. Under the relaxed condition of §2 put $v_f=f'/F$. Then $R_{kk}\ge v_f'+\omega_b v_f^2$. Integrating by parts and completing the full square in the two-index sum gives cost at most $(2\omega_b^2+\omega_b)/L_b^2$ on each ramp, zero in weight gaps. Divergent tail masses permit compact ramps costing in total at most $6/L_b$. Each nonnegative index tends to zero. Pair with any fixed compact test by index Cauchy–Schwarz; the plateau kills the derivative contribution, giving every entry of $\mathcal K=0$. Now $v_f'\le-\omega_b v_f^2$; a negative value persists to the right but its reciprocal must increase past zero. Reflection excludes positive values. Hence $f'=0$ and (3) gives zero residual contraction. This is a line result, not splitting.

**Round.** The pullback denominator $\cos\eta+Z_0$ is strictly positive. Each finite projected arc has length $|\Delta\eta|<\pi$ and realizes distance on the full sphere; integrating the strict a.e. timelike speed inequality excludes even competitors leaving the chart. On the designated line $d\ell=b_0\,d\xi=b_0^2d\eta$ has infinite mass at each end. Absolute integral is bounded by $2L\|Y\|_\infty$. Since $v_{,\eta}=-H$ and $Hv\to0$, (13) equals $-2\int(v_{,\eta}+v\tan\eta)^2d\eta<0$: a nonzero cosine cannot vanish at the two short ends. Other rays reach the equator in finite affine time and diamonds can accumulate there. The open image is not complete or globally hyperbolic. On the full sphere the speed bound gives Cauchy slices; the conserved spatial momentum and warp floor bound all geodesic velocities on finite affine intervals. Compact spatial sections give continuation, including spacelike geodesics. Global hyperbolicity and timelike completeness together give continuous inextendibility by [14].

**Wall.** The polar sector sends the designated curve to $\xi_{\rm flat}=1,\zeta=\tau$ with the same affine normalization and integral. The fiber horizon costs finite $\int_1^\infty y^{-2}dy$ for another ray; loss of compact diamonds toward $y=0$ is different. On the unwrapped AdS extension the optical sphere map $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$ makes the designated center arc distance minimizing, so the same speed contradiction applies. A duration-four center diamond approaches $\chi=\pi/2$, so this is still not globally hyperbolic. Constant signed fiber speed in parameter $d\sigma=d\ell/b_0^2$ gives a global linear quadric ODE lifting to the cover. The floor bounds parameter rate and normal speed; finite endpoints continue. All-geodesic completeness excludes a connected same-dimensional proper $C^2$ extension by a finite exiting segment in a normal neighborhood, not a $C^0$ extension by [14].

**Half-floor.** The full round line must traverse the strip, forcing $L\le\pi$. With global residual NEC, all cosmic time, $\alpha<0$, $C_\star>0$ and $F\ge1/2$, strict excess $C_\star X>1/2$ persists in the expanding orientation by $2|\alpha|Y\ge C_\star X-1/2$, eventually forcing Riccati blowup. Thus $C_\star S_X\le1/2$. Bounded slope gives end limits for $v$, zero by infinite cosmic duration. The arcsine bound from the nearer end gives $v^2\sec^2\eta\le S_X$ and $C_\star\Xi\le3$. Differentiating minus the bracket in §5's primitive gives $XY-\Xi(v_{,\eta}+v\tan\eta)^2/3$, hence $\mathscr L_{,\eta}\ge4|\alpha|Y^2$. A negative value forces $(Y/v^4)_{,\eta}\gtrsim v^{-6}$ near the left end. On length $v/(2\sqrt{S_X})$ the reciprocal warp is at most $3v/2$, giving $Y\lesssim-1/v$ against its lower bound. Reflection kills positive values. Thus $Y=0$ and the two zero ends give the cosine. No arbitrary chart or wall conclusion.

## 3. Quantitative tests, contacts and modes

The transformation in (10) is a positive binomial rescaling of the controls in §8. I get 420 null, 198 offset, 258 density comparisons on Table 2's cuts; the separate raw floors $4978.757,689885673,45612791422.8267$ have the indicated strict upper trials or tail equality. They are not extrema of normalized physical quantities. The sharp $q$ minima are 379, 522, 639 by the derivative controls below. At fixed $x$, not fixed time, endpoint affinity gives $\rho/c^2\ge3(1-B)\ge1.9446$, $\rho\ge N\ge c^2z/200$ (bridge $/500$), $2\rho-N\ge3c^2$ on the finite rows. Neither a dimensionful uniform density floor nor a positive tail null margin follows.

| Family | $\inf F$ | $\sup 2\beta X$ | $\mathcal B$ | $D_1,D_2$ |
|---|---|---|---|---|
| 10–28 | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40],(3.86,4.28]$ |
| Bridge | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33],(3.76,4.15]$ |
| Varying | $u(9/5+57u/4)$ | at least $2B$ | at least $3B$ | $>26\sqrt B/11,>108B/11$ |
| 667 explicit ten | $>.02$, below half | not optimized | $>2.08$ | $>1.31,>4.005$ |
| 667 weak ten | $(.015,.04628)$ | not optimized | $>2.065$ | $>1.29,>3.94$ |
| 667 zero locus | $>1/500$, below $.044$ | not optimized | $>2.05$ | $>1.29,>3.93$ |

These are bounds per member. Use $|\alpha R|$ and $\beta$ times the absolute mixed Ricci spectrum together, the **normal** waist eigenvalue for lower bounds, and $D_j=\beta^{j/2}\|\partial_\xi^jY\|_\infty/\|Y\|_\infty$ (zero for identically zero input). The waist norm and probes $\tanh(c\xi)=.26,0$ suffice on fixed shapes. The five finite rows have $\beta |R(0)|>6.77,7.67$ in the respective bands. The varying floor is approached but never attained by the strictly positive divided polynomial. The ratio times the floor tends to $.9$; the substitution in §6.1 gives opposite signs at the two bracket ends, and the cutoff is inclusive. A bounded subsequential $B$ at fixed shape and unbounded ratio forces constant $\bar X$ where $\bar Y>0$, impossible by $X_{,\xi}=2HY$; an unbounded subsequence loses $F$. Neither joint cut $(.1,.1,.01)$ nor $(9/11,.1,.1)$ survives. Reversal preserves these magnitudes. On the finite bands the slope signs oppose throughout $[.30,.31]$, reversing on $[.30,.40]$ for varying shape. Even crediting the residual, the normalized left side at $.30$ is below $-.00012$ and $-120u^3$ respectively by quadratic and degree-25 controls. These strict failures persist locally.

At a stationary event with nonnegative acceleration, $3s_R+n_R=\beta R$ and $s_R>n_R/3\ge0$ in §4.5 notation. Maximizing $1-F$ at fixed local amplitude gives the stated threshold $\max(3,r)/[2(r-1)]$ for $r>1$, attained only on $n_R=0$ at equality. A positive normal perturbation and adjustment of $H'''$ with coefficient $2\alpha$ achieve $N=\rho>0$ locally. At a smooth degenerate minimum $H=\dot H=\ddot H=0$, $H'''\ge0$, so $3N-2\rho=3X(F-1)+6\alpha H'''<0$. The limiting zero-pressure contact instead has $2\alpha H'''=5X/4$ and is a maximum.

For $N>0$, $\varphi_{,\xi}=\sqrt N$, $V=-e(\rho-N/2)$ reproduce the residual and conservation gives the scalar equation. Analytic inversion in $\sqrt z$ gives finite field ends and $V''\to-2ec^2$. Finite radiation subtraction is order $z^2$ and does not change the leading term. Linearization at the expanding boundary equilibrium with $\delta U=0$ gives the density factor $1-2B+u(\sigma_H^2+3\sigma_H)$ and $\delta N=-\sigma_H\delta\rho/3$. Scalar stress starts at second order; scalar roots are $-1,-2$. The varying metric root is positive, $.54606329$ to a limiting $.60950231$; $2B<1$ excludes this mode on the finite and weak 667 segments. This checks both equations, not growth through the bounce, general stability or order reduction.

For the shifted residual, $C_{r,\max}=3\min a^4 N/4$ and NEC suffices for DEC since pressure decreases. I reproduce endpoint ppm floors 4799/5092, 8527/7070, 8111/5996, 3653/3627, 5570/6018 and the exceptional 760 midpoint 8769. The absolute $10^9 C_{r,\max}c^2$ extremes bracket in $(804467,804468)$ and $(2853624,2853625)$ with $\theta$. Relative ceilings instead mix with $w_{\rm mix}=\theta B_1/B$; the infimum is concave, and a uniform terminal pole prevents escaping minima. On 760 the increasing interior branch and decreasing center compete. My checks include the **8876** exclusions and positive stationary derivative/turn test across the whole $.737$–$.739$ window. At $.738137691947$ the interior beats the waist downward; at $.738137691948$ it is strictly higher. The other rows fail 8875. Thus the unique maximum lies in $(8875.34147136,8875.34147138)$ ppm. On the varying family the leading absolute coefficient is in $(.164904282,.164904283)$ by the order-two numerator, uniform convergence and positive pole coefficient; the fractional limit doubles. It is not a finite-parameter bound.

At a quadratic zero of $n_\varphi$, differentiating the unforced scalar equation gives $\dddot n_\varphi/\ddot n_\varphi=-9H$. For saturation multiply by $a^4$ to get the required ratio $3H$ for $a^4N$. The chain rule adds $3\ddot x/\dot x$; the stationary denominator contributes $4/z-18q_x/q$, giving §6.5's $J_{\rm turn}$. It is positive at the off-center minimum on the two left endpoints 760/821, at the 760 half pair and at the maximizing interior competitor. The other eight endpoints have a simple center zero in $x$ and no competitor. Odd signed velocity gives a field invertible in $t^2$ there, global by reflection on the two halves. Thus the scalar supremum is not attained, though equality can work elsewhere. For one specified unit the energy interval is closed but the scalar admits only $(w_-,w_+]$; the two inner and outer tests in §8 check the brackets.

The 667 stationary numerator on the matter-zero locus has degree 99 (23 negative then 77 positive controls on the last quarter), elevated 113 (26/88), versus degree 98 (21/78) at ten. The slope is negative on that quarter; one variation and opposite point signs isolate the minima at $.80559761$–$.80559763$ and $.80180$–$.80181$. Strict trials from below pass in 11 and 20 leaves. The upper exclusions fail at $.8056,.8018077$; earlier quarters pass. Removing $x$ at each lower contact gives strict positivity. These are two **closed** weak segments; fixed-ratio crossings require an **interior** zero since the active fixed-ratio intercept is nonzero. This gives the open ratio window near $(9.8132393,10.3484830)$, not a classification elsewhere. At the upper contacts, with $M=P_N$, both $M''$ and $2xzqM'''+[3(1-2x)q-42xzq_x]M''$ are strictly positive. The latter must vanish by the unforced condition, so only the lower endpoints survive: $[u_-,u_+)$ and $[u_{\rm lo},u_{\rm hi})$.

At fixed limiting contact $x$, the positive speed square vanishes linearly in parameter distance, its time derivative is of that order, and its second derivative has positive limit. Consequently the $-\ddot n_\varphi/(2n_\varphi)$ term in the differentiated scalar equation dominates and $V''\to-\infty$ for finite nonzero limiting rate. The lower ten pole after normalization is $-.0153259947\ldots$. A separate smooth turn is not convergence of potentials on a common compact neighborhood. Finitely many strict trajectories can be translated to disjoint compact field intervals and their extended potentials cut off and added, **after** choosing the profiles.

## 4. The transferred field and a new counterexample

Always assign the entire Euler coefficient to the field here. Define $d_1=(3YW-6H\dot W)/c^4$ and $J_a=(ca)^{-4}=z^2q^4/K^4$. In units $Bc^2$ the density and null sum of $Q_q+T_{\rm rad}$ are
$$
 d_{\rm load}=3\bar X^2+p_qd_1+\delta J_a,\qquad n_{\rm load}=p_q h_Q-j_Q+4\delta J_a/3.
$$
The loaded tensor is conserved. Each shape has $q-2zq_x>0$ by `loaded`, so $H>0$ on the future half. If NEC holds then the density is nonincreasing there, tending to 3. Evenness gives WEC everywhere. The vacuum tail excludes SEC. Define
$$
 t_N=\tfrac34\sup_{x<1}\frac{j_Q-p_q h_Q}{J_a},\qquad
 t_D=\tfrac32\sup_{x<1}\frac{p_q h_Q-j_Q-6\bar X^2-2p_qd_1}{J_a},\qquad 0\le x<1.
$$
NEC and WEC hold precisely for $\delta\ge t_N$, DEC precisely for $\delta\ge\max(t_N,t_D)$, since $2d_{\rm load}-n_{\rm load}$ gains $2\delta J_a/3$. The second threshold is always bounded above by the vacuum tail. For the first, $\bar Y=\kappa_Y z+O(z^2)$, $\bar X=1-\kappa_Y z+O(z^2)$ by differentiation, so $\bar W=2-\kappa_Y z+O(z^2)$ and $h_Q=-4\kappa_Y z+O(z^2)$, $j_Q=4\kappa_Y z+O(z^2)$. The field NEC threshold is finite **iff** $(1+p_q)\kappa_Y\le0$, including cancellation at $p_q=-1$. The six fixed shapes have $\kappa_Y<0$; the varying family has $\kappa_Y>0$. Thus for ordinary unshifted assignments on the varying family only the pure scalar ratio $p_q=-1$ can ever be repaired by finite radiation. An added shift can put the assignment anywhere. This does not save the residual at such a load.

**On the fixed six shapes $t_D\le t_N$ whenever $t_N$ is finite.** In `loaded`, write $D,E$ for the cleared constant and $p_q$ entries of $2d_{\rm load}-n_{\rm load}$ without load, clearing by $K^4q^4$. NEC at probe $v_0$ bounds $\delta$ below by $3(j_Q-p_q h_Q)/(4J_a)$ there. Substitute that lower bound, multiply by $2(1-v_0)^2 q(v_0)^8$, giving the two entries of `probe`. For $p_q$ in $[-1,-2/3]$ use $.95$, for $[-2/3,0]$ use zero, for $[0,\infty)$ use $.30$. Both endpoint polynomials pass on the first two intervals; on the last the intercept and the slope divided by $z$ pass. Hence DEC follows from NEC. This uses only the designated shapes, not their convex hull.

**Varying counterexample.** At $u=37/2000$, $p_q=-1000$, $\delta=6000$ the last test in `loaded`'s calculation has strictly positive cleared null sum after division by $z$ (four leaves), positive density (unsplit), but at $x=.865$, $2d_{\rm load}-n_{\rm load}\simeq-6.73353$. Thus NEC and WEC hold, DEC and SEC fail. This deliberately large compensated shift and transfer lies outside any joint NEC regime. It is a counterexample to extrapolating the fixed-shape implication, **not** to the no-load result. The values are not estimates for a physical state.

**Global pointwise tests.** Order NEC/WEC/DEC/SEC, 0 means fails somewhere, ? means unspecified. The same answers hold on the stated natural extensions. A negative null contraction excludes the other three by continuity. At such a point for the total, $T^Q_{kk}\le G_{kk}<0$ under residual NEC, not a norm comparison.

| Tensor | Bits | Reason and scope |
|---|---|---|
| Closed residual / reversed wall residual | 1110 / 1001 | Negative closed SEC tail; wall density $p$ and principal pressures $(\rho,-p,-p)$, SEC from $N,\rho-p$. Same for the realizing scalar. |
| $G$, $T^Q$, nonzero signed pieces separately | 0000 each | Both branches; negative average, residual NEC and opposite individual responses at zero and half. |
| Zero, nonnegative radiation alone | 1111 each | Nonstrict tests. |
| Shifted closed residual up to / above $C_{r,\max}$ | 1110 / 0000 | Equality does not imply scalar realization. |
| Enlarged net model below / from $C_Q$ on five rows | 0000 / 1110 | Positive density and density minus pressure, center minimum of $a^4 n_Q$ by the divided comparison. Onset fractions .472016415 to .641597646 rounded. |
| Enlarged net model on varying family | 0000 | Any finite nonnegative transfer, by the tail sign. |
| Unloaded $Q_q$, $\mathcal M$, nonzero compensation | 0000 each | Constant box, fixed entire Euler, including weak 667. Zero compensation 1111. |
| Matched sum at any load, field through residual ceiling | 0000 each | Sum unchanged, field subtracts NEC residual. Both one-unit assignments included. |
| Transferred assigned field beyond ceiling | ???0 without parameters | Exact conditional criteria above: 0000 or 1110 on six; varying also 1100. |
| Round comparison cosine | 1110 total and model | Residual vacuum $3X(1-\beta X)$ has 1110, 1111 or 1001 according as positive, zero or negative. |
| Independent state, omitted corrections or boundary stress | ???? | Not determined by a trace or this reconstruction. |

## 5. Assignments, two-probe certificates and field dictionary

The traces in (1) are $-6\Box R,E_4/2$ in the conformally flat convention. Set $\ell_P^2=G_{\rm N}$, $\hbar=c_{\rm light}=1$, multiply stresses by $8\pi G_{\rm N}$. In $\ell_P^2/(360\pi)$ units the pairs are scalar $(1,1)$, Dirac $(6,11)$, Majorana $(3,11/2)$, vector $(-18,62)$ or $(12,62)$. Variation of the full Lorentzian $R^2$ action by inverse metric gives $-H^{(1)}$ per volume. Thus $\alpha=a_q-96\pi G_{\rm N}\lambda_g$ on moving the term right; an equal full-action coefficient on matter shifts the net box entry the same way, **not both**. No nonnegative list gives the wall Euler sign. The 12+1 example gives $(-6,74)$ or $(24,74)$; $+1/(1152\pi^2)$ shifts the latter by $-30$ units. One copy of the first has $a(0)/\ell_P\simeq.34319$; replication lowers Planck curvature by copy count, not the active-scale costs.

On the static cylinder the model density coefficient $3(\alpha+\beta)$ already contains the static contribution: scalar 6, Majorana $51/2$, vector 132 versus 222. A difference of 90 is not a load. At fixed trace the isotropic conserved difference is radiation. In [19] use $I_{\rm KM}=-H^{(1)}$, $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$ per scalar, or set this freedom to zero and $\lambda_g=n_s(1+1/r)/(34560\pi^2)$. Only the former assigns the entire net model to the field. On the causally convex full-sphere strip the frequency-one constant harmonic has squared norm density $1/(2\pi^2)$. One number quantum in one copy adds $\cos(\eta-\eta')/(2\pi^2)$ before multiplying by both inverse scale factors. The improved time term in [20] combines to $(\dot\phi_{\rm field}+H\phi_{\rm field})^2/2$ and curvature gives $\phi_{\rm field}^2/(2a^2)$. The two gains are equal. Hence $C_r=4G_{\rm N}/\pi$, $\delta=1440/n_s$. The fraction bounds force 162248 copies for this unit, not a least positive expectation (mixing scales it). At the two outer weights $c\ell_P\simeq.046156$, $R(0)\ell_P^2\simeq.049177$. Conditional on the full-sphere reference and subtraction; not a pure quasifree excitation, a vector or wall construction, autonomous hemisphere dynamics or error control for backreaction.

**Averages.** The compensation contributes $-(\alpha-a_q)\mathcal H$, where $\mathcal H=c^4 h_Q$, i.e. $59/31$ times the original $\alpha\mathcal H$ at Maxwell and ten. The integrated Hessian is the vanishing end change of $\dot W/a$. Thus $I_G=-2m_Y$, $I_{Q_q}=4B(p_qm_{WY}-m_{XY})$ and $I_{\mathcal M}=4m_{WY}(\Delta-\Delta_*)$. The calibrated derivative in §2 here gives $m_{XY}\ge0$, while $m_{WY}-2m_{XY}$ integrates $\bar Y^2$ strictly positively. Positive integrated residual places the matter zero strictly below the field zero even at a weak isolated contact. With $\bar W>0$, the half-floor is exactly $\Delta\le1/(4\sup\bar W)$. My three thresholds in §8 give the strict field exclusion, 616 versus 615 distinction, and common 760/821 interval $(.25209241554\ldots,.25697201559\ldots]$. The only passing list through Euler weight $259/2$ is $(n_v,n_M,n_s)=(2,1,0)$. On the varying family $\sup\bar W=2$ by the divided comparison, and the truncated means below have tails under $2.84\cdot10^{-7}$; thus $1/8<\Delta_*<\Delta_f<B/2-u<1/4$. Merely positive gravity floor allows both positive signs there with arbitrary shifts. That does not hold for unshifted lists.

On 680/615 at ten, a fixed Maxwell assignment with one vector requires $\lambda_g=-59/(172800\pi^2)$, $c\ell_P\simeq2.190740,2.008736$ respectively. One vector to 62 scalars costs 80 box units, hence **increase** $\lambda_g$ by $80/(34560\pi^2)$. At fixed Euler weight $62n$, parity requires paired Majoranas and the minimum cost for replacing $j$ vectors is $80j-5\lfloor62j/11\rfloor$, starting at 55 (five Diracs plus seven scalars), rising by at least 50. With 680 gap $.00527356511170\ldots$ this gives 169 versus 245 for the specified substitution. On 667 the explicit rates straddle $.02546480504\ldots$; the assignment window is open because the zero must be strictly between the weak endpoints. The threshold loss $.00204698159\ldots$ gives 434 versus 631, not 245. At unrestricted Euler total the costs per scalar and Majorana are $40/31,285/62$ before division by weight. Through 249 or 683 respectively only one scalar and no Majorana fit a nontrivial mixture, giving the first weights on the progression $62n_v+1$. Near the 631 upper rate $c\ell_P\simeq.0863$, $R(0)\ell_P^2\simeq.223$. This changes content, geometry or compensation, not occupation in a fixed matter theory.

**Probes and hull.** At $0,.30$ I get opposite signs of $h_Q$ and $2\bar Y-h_Q/8>.026$ on all six shapes. But the 3:1 mixture of 821 and 616 at shift $-7$ passes both. On the five-pair hull, $q/K$ is a $K$-reweighted mean, so width, extension and total sign persist. They imply no residual or coupling interpolation. For $x=.01,.40$ use §6.6's cleared columns; write $D_h=[\mathbf h,\mathbf c]$, $S_h=[\mathbf h,\mathbf y]$, $T_h=[\mathbf h,\mathbf j]$. I expanded the full shape polynomials before specializing the probes. All 495 first and negated second response coefficients are positive. Each determinant has 4845 positive entries. The exact minimum coefficient ratios floored in trillionths in §8 imply $S_h/D_h>.04828$, $T_h/D_h>.203$, $S_h/T_h>.19829$. Weighting by the opposite response cancels the box term, giving the two separate deficit bounds, **without** residual NEC. Residual NEC itself forces $B\ge S_h/T_h$. The 5985 degree-17 coefficients testing the normal product above 1.806 pass. The two degree-six-in-weights norm controls imply the waist norm, and the derivative probes at $.09,0$ give factors $>2.337,12.16$ before $\sqrt B,B$ respectively: $D_1>1.03,D_2>2.4$ on that NEC hull. No floor follows from these tests.

For the residual-only contact use probes $0,x$, $P_h=[\mathbf j,\mathbf y]$. On pure 821 divide $S_h,P_h$ by $xz$, giving $s_h,p_h$. On $[.40,.42]$ the denominator is positive and the degree-69 stationary numerator has just one variation, 29 negative then 41 positive. My bisection isolates $x_*$ to width below $10^{-46}$. Both exterior intervals pass $s_h-rp_h>0$ at both limits $55.33535689732982,55.33535689732984$; at the root these tests give opposite signs. On the full hull at the rational left enclosure the two $\mathbf y$ entries have strictly opposite signs. The coefficients of $P_h,S_h$ exceed $10^{44},10^{45}$, and every coefficient of the lower ratio times $P_h$ minus $S_h$ except pure 821 exceeds $10^{45}$. Each column has absolute coefficient sum below $10^{40}$ and degree at most 58, so bracket combination errors from moving to the root are at most $4\cdot58\cdot57\cdot10^{80-46}$, small enough. Canceling $\mathbf y$ forces $uS_h-BP_h\ge0$. Thus only pure 821 reaches the ratio; setting $B=r\mathbf y_1/(r\mathbf j_1-\mathbf h_1)$ realizes it since the remaining test has sign $xz(s_h-rp_h)$. **But** $B\simeq.3400505175$, $F(1/4)\simeq-.0113106471$ by the two enclosing fractional-linear tests. This is not a positive-coupling optimum.

The varying shape is disjoint. Dividing the three response columns by $u$ before taking determinants at $0,.60$ gives degree 26 numerators over a positive degree 23 denominator. Opposite slopes imply the two-probe minimax equals the canceled mean **for each tensor separately**. Both degree 48 derivative numerators have three negative then 46 positive controls. The lower tests elevated to 30 pass in 15 leaves and the upper point values give the two stated $10^{-10}$ brackets. Units are $u,uB$; no uniform unscaled or whole-axis minimax follows.

**Which weight.** In rate-independent notation $\mathcal M_{kk}=f_gR_{kk}-f_g''$. At Maxwell the gravity floors $.424,.4,.515$ hold in their stated domains. At the upper ten contact $\min f_g\simeq.511317325$, so the last number is not a weak-segment bound. Integrating the Hessian with weight $\omega_g$ contributes $-\int(\omega_g/f_g)\tau_g(f_g')^2$. The Ricci term has weight $\psi_g^2$; integrating by parts with $Y=-v(v_{,\eta\eta}+v)$ leaves the negative square of §6.6 and $2\int(\psi_g')^2$. Combining gives coefficient $(1-\tau_g)^2/2-\tau_g$, nonpositive on $[2-\sqrt3,2+\sqrt3]$. The square cannot vanish on a short strip. A formal rescaling of both metric and covariant stress as in v9 gives power **two**, not one; neither is an ordinary matter average or a quantum transformation law.

For the general line the two compactly cut screen tests cost $O(1/a_b)$ for the cutoff and $o(1)$ for the mixed term by $L^2$; integrability gives the nonstrict estimate. If equality holds at zero in that slope interval, polarization forces $\mathcal K=-(\psi_g''/\psi_g)\,1$; if nonconstant, the multiplier values with nonzero derivative are dense in the range by the mean value theorem. Thus continuity forces a single endpoint power there. Conversely these conditions give equality by parts with vanishing endpoints. For free multipliers take a bump constant near the ends of a width-$\pi$ strip and $v=\cos\eta/\psi_g$. Both lengths diverge, derivatives vanish in the tails and every finite arc minimizes; the square vanishes. A bump confined to a positive-bracket region yields positive average. This verifies sharpness only for that independent multiplier law.

## 6. Primary comparisons

Numbers follow v9. I opened the primary texts at the indicated passages, including the scans. PDF SHA-256 prefixes identify the retrieved versions except [26], read via the publisher text extraction.

1. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2) `1204eaeeb0c6` — pp. 2–3 Condition 1 and ensuing regime: self-consistency, complete achronal geodesic, curvature well below Planck; not the local law alone.
2. [Urban–Olum](https://arxiv.org/pdf/0910.5925v2) `4afa2aac9961` — §III p. 8 (37)–(42): prescribed localized conformal bump, retained quadratic contribution, not a solved backreaction problem.
3. [Cesar e Silva–Shapiro](https://arxiv.org/pdf/2012.10554v2) `67b6960e8aef` — after (14) p. 6, (27)–(35) pp. 8–9: finite local freedom and flat radiation-free constant-rate (32). With $M_P^2=1/G_{\rm N}$, $\alpha=8\pi G_{\rm N}c_{\rm CS}$, $\beta=-16\pi G_{\rm N}b_{\rm CS}$, the linear coefficient matches, without (30).
4. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1) `ecd5ce6c5f3b` — pp. 9,14–15 (2.13a,b), (4.1)–(4.3): same first, reversed third with plus prefactor, +12; homogeneous isotropic vacuum plus radiation.
5. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2) `1369f32df130` — pp. 4,6 (2.6), Thm 3(b), (4.2): positive all-time twice differentiable scale, Einstein equation and bounded polynomial invariants. Height and floor give both finite integrals here, not their sign.
6. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2) `d9cfe15edcdb` — p. 2 (2)–(4) and ensuing discussion: flip normal, slice curvature and potential. Extra coefficients require a new calculation.
7. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3) `6cc805557b48` — pp. 5,8–11 (2.2), (3.1)–(3.9), §3.1 n. 6 and text after (3.9): separate state part, negative Euler, Majorana counts, −18, finite shift, AdS slices excluded from horizon argument.
8. [Barceló–Visser](https://arxiv.org/pdf/gr-qc/0003025v2) `6cbfa4dff875` — pp. 5–6 (2.8)–(2.11): nonminimal scalar divisor and end terms, not a mixed slope sign theorem.
9. [Nakayama](https://arxiv.org/pdf/1211.4628v1) `bee6789aae3c` — pp. 2,4–5 (2), (13), (16)–(18): flat wall and box subtraction. No priority or printed-error claim.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2) `64096ee0c237` — pp. 7,13,15–17 (2),(16),(18),(23)–(27), n. 6: width plus π versus doubled width under the specified reflection, no finite curvature-square term in (25), separate junction.
11. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4) `7260b86c383a` — pp. 7–8,11 (2.3)–(2.9), (2.15)–(2.16) and following text, (2.27)–(2.28): Dirac counts, −18 point splitting/zeta versus +12 dimensional, vacuum constant half their counterterm parameter, closed de Sitter.
12. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1) `ccde53248f8e` — pp. 7,13–16 (2.3)–(2.5), (3.5)–(3.14): reference already includes closed Casimir; division by expansion restricted after (3.8). Expanding (3.12) using (3.13) retains minus, not plus as printed in (3.14). Not a journal correction.
13. [Santos–Rebouças–Alcaniz](https://arxiv.org/pdf/0807.2443v2) `55976ff2cced` — pp. 2–3 (1)–(7): Jordan metric form with derivative of $R-\alpha R^2/6$ in our convention; extra focusing inequalities, opposite printed flat curvature sign.
14. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353) `069c6f4bcb1c` — p. 1 Theorem 1: time-oriented at least twice differentiable, globally hyperbolic and timelike geodesically complete.
15. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) `5618b4f41f52` — p. 3730 §§V–VI: quantum origin alone does not require small perturbative corrections.
16. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) `61b0ad05165a` — pp. 3314–15 (26)–(29), §V: constrained linearized flat vacuum, nonnegative quadratic energy, explicit cosmological-constant caveat.
17. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) `c57d14a515a0` — pp. 1954–55,1957–58 (3)–(10),(32)–(39): particle-free homogeneous comparison, unreduced (10), shifted constant (37) in (38); equation-level limits below.
18. [Starobinskiĭ 1981](http://jetpletters.ru/ps/1520/article_23236.pdf) `6e45a5689085` — scan pp. 438–439 (1)–(4): time positive, overall minus in (2), photon 62 and −18, nonlocal perturbation. Not the 1980 text.
19. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1) `9171a6f75159` — pp. 13,15–16,19,22 (59)–(63),(67),(69a),(79), Prop. 3.1 (92)–(96), (119)–(121): full closed $C^4$ scale, sufficiently regular homogeneous isotropic massless conformal field, pure quasifree modes for reference, finite static term included.
20. [Sanders v2](https://arxiv.org/pdf/2007.14311v2) `2480881aed50` — pp. 2,5–7 (6),(24), Thm 3.1 (32)–(33): improved tensor and static symmetry with strictly positive effective mass squared (one at unit radius), not dynamical classification.
21. [Fewster–Kontou](https://eprints.whiterose.ac.uk/id/eprint/155342/8/Fewster_2020_Class._Quantum_Grav._37_065010.pdf) `b70b72d65ae1` — journal pp. 9–10 (22)–(25): initial shape term in moving-end version, negative screen kinetic sign. Fixed endpoints here.
22. [Ling–Ohanyan–Woolgar](https://arxiv.org/pdf/2510.26675v1) `5f11c5c33030` — (1.1), Theorem 3.1(i) p. 9: finite positive excess, global weighted sign, ordinary null completeness and a line. Excess one and weight $-\log f$ give the residual divided by $f$ at zero Euler coefficient.
23. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2) `9ef709aeb7bb` — p. 4 Thm 1.6(i) and next paragraph, proof p. 20 before (5.4): printed finite-positive-excess clause omits weighted completeness used by the conformal proof. Neither splitting premise is used on the cut charts.
24. [van Holten v2](https://arxiv.org/pdf/1301.1174v2) `a18a1011907b` — §8 pp. 19–20 (113)–(116): returning values and signed square-root coordinate, not the prescribed null-sum cubic compatibility test.
25. [Pinamonti](https://arxiv.org/pdf/0806.0803v2) `58d76eedcc2a` — CLoc p. 4, Lemmas 2.1–2.4 pp. 6–8: oriented globally hyperbolic conformal image and transport of equation, commutator and microlocal condition, not finite renormalization or boundary dynamics.
26. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) — p. 2695 lower item: (3.3) starts at the beginning of the universe; two broad finiteness statements withdrawn. Inequality typography in extraction is unreliable; no ratio inference.

Expanding only [17] (9) gives $2H\dot W-YW,X^2$ and $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. The unit static cylinder at $\Lambda=3$ satisfies (32)–(34) but has leading spatial defect $2g_{ij}$. Its three printed time entries in (3)–(5) are $-18,-6,+3$ giving $-2\beta_S$ after division, unlike (9)'s $-6\beta_S$. The single Ricci–Riemann contraction of (4) and [12] (2.4) leaves a Ricci-square trace term. In the scan of (39) the mixed lapse denominator is cubed: the normalized two-jet quadratic block with diagonal $n_{\rm lapse}^{-3},\dot a^2 n_{\rm lapse}^{-5}$ and mixed entry $-\dot a n_{\rm lapse}^{-3}$ does not annihilate $(\dot a,n_{\rm lapse})$ generally. Do not infer a covariant off-shell dictionary, reparametrization invariance or a corrected action from these displays.

**Unchecked:** publisher PDF and APS article attempts did not give readable originals for [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) or [Parker–Simon journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) (401/403). [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) yielded metadata/HTML, not equations. The correction and later article do not substitute. No novelty clearance.

## 7. Evidence order and dispositions on this digest

I retrieved the three checksum lists, **all 48 inputs** and three receipt files at [the public pin](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs). Every input hash matches the corresponding checksum and exported map. Named read-only status reports intact locks; the plain and paranoid IDs, digests, times, kernels and accepted exit 0 agree. No proof job, declaration audit, build or comparator replay. SHA-256 prefixes below are Challenge, Main, receipt file.

| Project suffix after `anec-effective-coupling-` | Public locations | Hashes | Accepted records |
|---|---|---|---|
| `wide` | [Challenge 274](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/Challenge.lean#L274), [Main 8612](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/src/Main.lean#L8612) | `27848f7b387b 8afe4e9689c0 0d4e740ee2e9` | [120 / 121](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/receipts.json) |
| `static-wide` | [Challenge 273](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/Challenge.lean#L273), [Main 8636](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636) | `94eebbe78717 b9125fd73d71 5a658f44cf10` | [123 / 128](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/receipts.json) |
| `wide2` | [Challenge 274](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/Challenge.lean#L274), [Main 573](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Main.lean#L573) | `0af3d1e8e98b 4f6b9ac3bd18 f30924c65517` | [155 / 161](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/receipts.json) |

I compared the common specification lines 19–262 (only a heading differs) with their implementations in Main or [W2Base1](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base1.lean) and matched the three root signatures. Lines 19–64 use the signed curvature contraction, Hessian and model of (1). Lines 103–134 require coordinate differentiability and the velocity ODE at every real affine value, nonzero null tangent and no absolutely continuous competitor on a nondegenerate interval with future timelike derivatives a.e. and both endpoints in the image. Lines 158–191 require smooth Lorentz congruence, inverse-time sign, divergence, all components, integrability of the **total** contraction and its integral. Lines 199–237 impose one smooth conformal presentation and conservation with causal or null residual tests. Lines 245–262 impose the pointwise rank formula, not the multiplicity comment. The specification `sorry` is not a proof. No flat-slice or fixed radiation requirement enters the roots. On 10–28 the closed root negates W with both multipliers or just $F$, and N with $F$; static negates N with both or just $F$. Bridge 7–10 combines those five clauses. They do not certify the extra quantitative or global claims.

Closed Main 4413,4475–77,5647–48 and [W2Base3](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base3.lean) 291–93,1463–64 use successive products of squared hyperbolic secants. The nested circles give $y_i=\sinh\xi_i\prod_{j>i}\cosh\xi_j$, invertible from 3 down; the first coordinate $\operatorname{arsinh}(\tan\eta)$ gives the same arc. Static Main 3051,3066–67,3882–83 uses the sector directly. Closed Main 6168,6851,7508 and W2PaDefs/W2PbDefs 16 use powers of $T^2$. This is a coordinate dictionary, not component equality before pullback.

All three [toolchains](../proofs/anec-effective-coupling-wide/lean-toolchain) specify `leanprover/lean4:v4.35.0`. [Lake](../proofs/anec-effective-coupling-wide/lakefile.toml), [resolution](../proofs/anec-effective-coupling-wide/lake-manifest.json) and exported HEAD give Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Identical package arrays include plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. Mathlib `inputRev` is the tag `v4.35.0`, not the requested commit; the historical failed runs include a stale-manifest warning. Each comparator ([closed](../proofs/anec-effective-coupling-wide/comparator.json), [static](../proofs/anec-effective-coupling-static-wide/comparator.json), [bridge](../proofs/anec-effective-coupling-wide2/comparator.json)) pairs Challenge/Main for the one corresponding `MasterConjecture.effective_coupling_…` target, allows `Classical.choice`, `Quot.sound`, `propext` and enables nanoda. Plain reports nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. Not a historical binary or cache attestation.

**December 2026 UTC.** 11th closed lock 23:51:59 → proved 150 23:58:02 → static lock 23:59:00. 12th closed plain 00:02:25 → bridge lock 00:06:20 → closed paranoid 00:13:21 → failed static 152 00:22:26 → proved 153 00:26:35 → static comparisons 00:30:07 and 01:21:43 → failed bridge 177 04:00:48 → bridge comparisons 07:11:09 and 09:29:39. The first two status bodies match Main. The bridge status body is 8122 lines `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`, not the 603-line comparator Main. I traced 27 reachable W2 imports. [Feff4](../anec/round2/feff4.md#L60-L63) `c7f13030acf1` reports a split build and separate 300-second declaration audit timeout. No accepted split submission record or axiom list from that step. Empty status axioms do not show axiom freedom. That history is internal-only, not independently replayable.

I checked [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/positive-coupling.md) and fetched the manuscript bytes in order. [Report one](positive-coupling.review.md) cites `8d116a90`, internal first-write evidence only. Reports 2–4: `385fd92010dd` at `09bb91e9` and `8c403a4e` backfill; `1a361122c5e2` at `fdf8f323` and the proof pin. [Backfill](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-effective-coupling-wide2/receipts.json) `44f37203e593` contains only 155; [later](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/proofs/anec-effective-coupling-wide2/receipts.json) `f30924c65517` adds 161 without changing the 34 inputs. V4–8 at `1e9312c8 adfb82e9 eab1c140 47f542b5 9865df7e` hash respectively to `b53ff7464368 5cce6e00df28 98cf6154de67 61da4ee8d961 be56af70e385` (review pairs 5–6 through 13–14). Retrospective publication is not a challenge-first ordered edit trail. I retrieved [synthesis v8](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md) `dc0da7d800c5387e2a4bcbc645ca560edd12b947db093a6e75e4d6fb396ea96a` and [companion there](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md) `be56af70e385`. Its (28)–(29), half-floor and scale-correct end length, §5.1 varying floor, §6.1 assignment and Appendix B refer to the stated comparison, **not this v9**. Its $U,D$ correspond to $W,S_{\rm cl}$ here.

### Individual dispositions

“Met” means rechecked in the indicated scope on the header digest. No sibling closure by inheritance (including R10–11, R13–19, S01–02, S04–05 and S08). Synthesis-specific extensions remain separate.

| Request | Disposition |
|---|---|
| R12v8M1 / R23v7E3 | Met §1: pin and reverse digest checked. Future moving links do not bind v9. |
| R12v8M2 / A03m.4 | Met §4.5: quartic maximum versus true degenerate minimum; strict SEC failure. |
| R12v8M3 / A03k.2–3 | Met §§6.5,6.7: divergent Hessian, separate turn, finite gluing after choice. |
| R12v8M4 | Met Table 3, §§6.6–7: whole Euler term, any constant assignment, 667 included, .515 scoped. New M1 here. |
| R12v8P1 / R23v7E6 | Met §6.2: limiting constrained metric mode distinguished from endpoint scalar and zero-Euler trace mass. |
| R12v8P2 | Met §6.6: affine rescaling gives power two only under stated stress rule. |
| R12v8P3 | Met §§6.6–7: matched transfer leaves sum unchanged; 631 limited to specified replacement, 434/683 separate. New M2 here. |
| R12v8P4 | Met §§1,6.2, references: reverse edition, table scope, actual titles [21–25] and [24] v2. |
| R12v8E1 / A03l.24–27 | Met §§6.6–7: six floor comparisons, varying signs, 259/2 and mixed-list minima. |
| R12v8E2 / A03l.22–23,.28 / A03o–o.2 | Met §6.6 for .01/.40 hull proof, negative control, extra NEC costs §5 here. Earlier .01/.31 pair not needed. |
| R12v8E3 / A03o.3 / R23v7E4 | Met as separate residual-only optimum, §5 here. Reject transfer as positive coupling. |
| R12v8E4 / A03l.29 | Met §6.6: two normalized minimax brackets, not a common extremizer or a full-axis optimum. |
| R12v8E5 / A03l.32–34 | Met §6.6 general estimate; sharpness and equality scoped in §5 here. New M3 here. |
| R12a / S03c,.4 / R2 / S10.6 | Met abstract, §§2,6.3–4: counts, both vector conventions, finite shift, Planck scale, no free-list wall. |
| R12b / S03d,.5 | Met §1, Appendix A: independent reversal and different wall models. |
| R12c / R12M1 / R12-M1 / A03-M1 / S03.6 | Met §2: rank, uniqueness, regularity versus smooth factors. |
| R12M1.1 / R12-M1.1 / A03n–n.3 / R23v6E2,P4a | Met §2: mixed eigenvalue, product and boundary sign, two-index argument. |
| R12d | Met Appendix A: [10] widths, exterior, counterterm and junction. |
| R12e / R1 / S10.4 | Partial §7: inputs, locks, definitions, policy checked, historical environment and clean replay open. |
| R12e.1 | Met disclosure only: monolith failure, split timeout and comparisons separate. Recover declaration-level evidence. |
| R12e.2 | Met retrospective disclosure: unchanged map, receipt addition and public order. Full edit chronology open. |
| S03a,.1 / S03e.1 / A03j.2 / R23v6M2 | Met §§4.3–5: raw, normalized, transformed, common witnesses and normal spectral probe. |
| S03.2 / R12-C7.3 / R12-P8.3 / R23v3E5,v4M1,v7E5 | Met §5: inclusive half-floor, global premises, positive coefficient combination, end length. |
| S03b,.3 / R5 / R12P1 / R12-P1 / A03-P1 / A03k,.1 | Met §§3,6.2,A: normalized density, DEC, scalar range and wall pressure signs. |
| S03e,.7 / A03f.1 / A03v5-C4 search / R12-P6.4 / R12v7M4 | Partial §4.1. [Feff3](../anec/round2/feff3.md#L32) `565a8dbe4b4f` abbreviates objective. Recovered account gives tail divisor, 300+40 grid, descending 20–28 → 14–20 → 10–14 whole-vector continuation. The 24 integers agree. Solver version, failed restarts and original optimizer inputs not publicly replayable. |
| R3 analogue / S10b,.1 / R23v4P3 | Met §§4.5,6.1,6.7 for both simultaneous cuts only; general small-and-slow problem open. |
| R4,R6 analogues / A03i.3–6a / R23v5M3,P4 | Met §§5,6.1,A: proper open images, cuts, complete extensions, inextendibility classes, inclusive cutoff. |
| R12P2 / R12-P2 / A03-P2 / A13b.6 / R12-P8.2 | Conditional §§6.3–5: vacuum tensor and subtraction distinguished from radiation; no double Casimir. |
| R12-C7.1 / R23v3E2,E2a–d,E3 / A03h.1–5a | Met §§6.4–5: normalized and absolute optima, 8876 exclusion, varying limit factor two. |
| R12-C7.2 / R12-P8.1 / A03h.5b–c,.7 | Met §6.5: distinct center/interior outcomes for unforced homogeneous canonical matter only. |
| R12-C7.4 / S11b,.1 | Met for cited versions: [11] vacuum, [12] reference and sign, [17] shifted constant. Journal edition open. |
| R12-C9.1 / R12v6P3 / A03h.8 / A03j,.1 | Met §§6.2,6.4: separate pieces, distinct thresholds, equality and varying failure. |
| R12-C9.2 / R12v6P1 / A03l.9–10 | Met §6.6: rates, compensation, negative of change not of original term. |
| R12-C9.3 / R12v6P4 | Met abstract, §§6.2–7: content, rate, potential and transfer are not occupation changes. |
| R12v6P2 / R23v6P4 / S11b.4 / A03h.6,.6a–d | Conditional §6.5: oscillator increment, 162248 count, alternative gravity placement and interval closure. |
| R12v6E1 / R23v5P2,E6 / R23v6P1 / A03l,.1–12 | Met §§6.6–7 for stated seams, overlap, moments, rates and fixed-shape comparisons. Old mixed path and series jets are not premises. |
| R12v7M1 | Met §6.7: actual versus elevated counts. |
| R12v7M2 / A03l.16 | Met §6.7: zero-locus upper excluded, lower reconstructible. |
| R12v7M3 / A03n.4–6 | Met §§2,4.5: relaxed criterion and failure. Decline unnecessary stronger smooth factorization. |
| R12v7P1 / A03l.17,.17a | Met §§6.6–7: gravity versus net floor; inverse-weighted diagnostic. |
| R12v7P2 | Met conditionally abstract, §6.5: no pure quasifree number-state assertion or autonomous cut theory. |
| R12v7P3 | Met §§2,6.5 as comparisons to [21–25], not priority. |
| R12v7E1 / A03m.3,.3a | Met §4.5 local threshold, not global witness. |
| R12v7E2 / A03l.13 | Met §6.7: fixed-ten weak interval, distinct from zero locus. |
| R12v7E3 / A03l.14 | Met §6.7: open assignment window, 630/631. |
| R12v7E4 / A03l.15 | Met §6.7: unloaded fixed-ten upper scalar obstruction. |
| R12v7E5 / A03n.3a–c | Met §4.5: interval slope signs, reversal and compensated exclusion. |
| R12v7E6 / A03l.18–20 | Met §6.6: common −18 prescription, 169 versus 245 and unrestricted 249. |
| R12v7E7 / R23v7P2,E2 / A03l.21 | Met §6.6: two-probe exclusions with fixed Euler; hull separately above. |
| R7 / S10a,.2 / A03v5-C1 / R12-P6.2 / R12-P8.4 / R23v7P1 | One classification, technical companion justified by detailed certificates and contacts. Catalog reconciliation separate. |
| A03v5-C3 | Met §7: coordinate equivalence, not component identity. |
| R9 / S10c,.3,.10 | Met: cosmology, no propulsion or pipeline certification. |
| S10d,.7 / S10e,.8 / R12-P6.3 / A03v5-C4 notation | Met in substance: line, residual, adapted scale tests, notation and numbered references; tighten §6.7 heading. |
| S11a,.1 / S10.9 | Partial: [26] checked; original and journal gaps §6 here remain open. |
| S11b.2,.2a–b / A03v5-C2 / R12-P6.1 | Met §§6.2–3 as equation comparisons, not full stability or action equivalence. |
| S11b.2c–f | Decline off-shell, lapse, clock and conservation inferences. Authoritative variation and edition reconciliation open. |
| S11b.3 | Met §2: Jordan form versus signs and focusing assumptions. |
| S12a / S10.5 | Independent correctness calculation supplied. Require a separate physical-relevance report on identical bytes. |
| S12b | Signed reduction and history supplied. Missing artifacts remain internal-only; independent clean proof replay required. |
| S12c / R8 | **Hold.** No agent release authority. Require human specialist review in quantum field theory on curved spacetime, especially state, subtraction, action and control of corrections. |

## 8. Standalone independent calculation

Command: `python3 -I -B -` with the block on standard input, assertions enabled. I ran this self-contained calculation in isolated CPython 3.12.3 using only the standard library. It is symbolic and rational work, **not** a Lean certificate. Assumptions: four dimensions, (1) with the stated signed warp, proper rate one for profiles, constant box assignment and whole Euler coefficient assigned, nonnegative matched load. SHA-256 of the code including final LF: `4e550335fa11c4b5c8fdf239e04438b636bc973495a2dcb78b1b2f113d300d6e`.

The sparse keys encode powers in base 128; the first digit is $x$, the next the normalized varying parameter, higher digits the five hull weights. Relevant degrees are below 128. `jets` independently differentiates the logarithmic rate; `L` in code is the positive clearing denominator $K^2q^2$, not conformal width. `X,Y,W` are numerators over it; `h` clears $h_Q$ by its square. `law` returns (8) in null, multiplier and density order. Shape 3335 denotes 667 with both numerator data multiplied by five. `controls` converts after affine restriction, `pos` subdivides only on demand. Arithmetic of comparisons is exact; displayed floating-point numbers are rounded diagnostics. `moments` uses angle moments propagated by the polynomial $a-q$ with $a=630$ in original units, order 156; the first omitted term times the geometric bound in the code certifies error below $10^{-19}$ per moment. The varying inverse-cube test uses order seven and the uniform bound $10\cdot45(.07)^8/(1-.07\cdot11/9)$. No sampled grid is used for a global sign.

```python
from fractions import Fraction as F
from math import comb,lcm,sqrt,pi
from collections import defaultdict
# Exponents in packed keys: x, parameter or abstract jet, then 5 weights.
class R(dict):
 def __init__(self,A):
  if not isinstance(A,dict): A={0:A}
  super().__init__((i,c) for i,c in A.items() if c)
 def __add__(A,B):
  C=defaultdict(int,A)
  for i,y in to(B).items():C[i]+=y
  return R(C)
 __radd__=__add__
 def __neg__(A):return R({i:-x for i,x in A.items()})
 def __sub__(A,B):return A+-B
 def __rsub__(A,B):return B+-A
 def __mul__(A,B):
  C=defaultdict(int)
  for i,b in to(B).items():
   for j,a in A.items():C[i+j]+=a*b
  return R(C)
 __rmul__=__mul__
 def __pow__(A,n):return R(1) if n==0 else (A*A)**(n//2)*(A if n%2 else 1)
 def __truediv__(A,n):return A*F(1,n)
 def d(A):return R({i-1:i%128*c for i,c in A.items() if i%128})
 def drop(A,key=1):
  assert all(i//key%128 for i in A);return R({i-key:c for i,c in A.items()})
 def end(A):
  C=defaultdict(int)
  for i,v in A.items():
   for j in range(i%128):C[i-i%128+j]-=v
  B=R(C);assert B*z==A;return B
 def at(A,t):
  C=defaultdict(int); ps=[t**j for j in range(1+max([i%128 for i in A]+[0]))]
  for i,v in A.items():C[i-i%128]+=v*ps[i%128]
  return R(C)
 def __call__(A,t):
  assert max(A,default=0)<128;return A.at(t).get(0,0)
def to(A):return A if type(A)==R else R(A)
x,t,*weights=[R({128**i:1}) for i in range(7)];z=1-x
def controls(A,l=0,h=1,n=None):
 # Pull back to l+(h-l)y first, then degree n Bernstein.
 n=max(A) if n is None else n;assert max(A)<=n
 d=lcm(*(F(v).denominator for v in A.values()));l,h=F(l),F(h);b=lcm(l.denominator,h.denominator)
 L=int(b*l);D=int(b*(h-l));w=[0]*(n+1)
 for i,c in A.items():
  m=int(d*c)*b**(n-i)
  for j in range(i+1):w[j]+=m*comb(i,j)*L**(i-j)*D**j
 return [F(sum(w[j]*comb(n-j,i-j) for j in range(i+1)),comb(n,i)*d*b**n) for i in range(n+1)]
def pos(A,l=0,h=1,n=None,depth=0,weak=False):
 def go(b,k):
  if min(b)>0 or (weak and min(b)==0):return 1
  assert k and min(b[0],b[-1])>=0,(float(l),float(h),float(min(b)),n)
  a=[];c=[]
  while b:
   a.append(b[0]);c.append(b[-1]);b=[(j+i)/2 for j,i in zip(b,b[1:])]
  return go(a,k-1)+go(c[::-1],k-1)
 return go(controls(A,l,h,n),depth)
def tensor():
 H,U,D,E,J,a,b=x,t,*weights
 X=H*H+U;Y=D-U;W=Y+2*X;V=E+4*H*D-2*H*U;Z=J+4*(D*D+H*E)+(4*H*H-2*D)*U
 density=3*X-3*b*X*X+a*(3*Y*W-6*H*V)
 null=-2*Y+4*b*X*Y+2*a*(J+3*H*E+6*D*D+2*U*(H*H-D-U))
 assert null==-2*Y*(1-2*a*W-2*b*X)+2*a*(Z-H*V)
 for e in (-1,1):
  g=[e,-e,1,1]; r=[g[i]*sum(-e*(X if i*j else X+Y) for j in range(4) if j!=i) for i in range(4)]
  S=sum(k*y for k,y in zip(g,r)); h=[-6*e*Z]+[-6*H*V*k for k in g[1:]]
  box=sum(k*y for k,y in zip(g,h)); norm=sum(y*y for y in r)
  for i,k in enumerate(g):
   A=2*(h[i]-k*box)+k*S*S/2-2*S*r[i]
   B=k*r[i]**2-2*S*r[i]/3-k*norm/2+k*S*S/4
   assert r[i]-k*S/2-e*(a*A/6+b*B)==(density if i==0 else -e*k*(null-density))
 print('signed polynomial identities: both normals, all diagonal entries')
tensor()
rows=[(680,[1000,-820,485,-446,289,-129],10,14,2631,1813),(760,[1000,-558,223,-195,109,-57],14,20,2229,1517),(821,[1000,-388,101,-88,38,-24],20,28,1759,1238),(616,[1000,-1080,868,-980,1035,-1008,669,-235],7,F(17,2),3282,2609),(615,[1000,-1069,817,-890,898,-850,550,-194],F(17,2),10,2674,2212),(3335,[5000,-4349,2757,-2674,2054,-1366,550,-194],10,10,2540,2553)]
# H=tanh * A/q; rate derivatives D/q^2, tanh * E/q^3, J/q^4.
def jets(K,q):
 def step(p,n):return q*p.d()-n*q.d()*p
 A=q-2*z*q.d();D=z*(A*q+2*x*step(A,1));E=2*z*step(D,2);J=z*(E*q+2*x*step(E,3))
 k=K*K;L=k*q*q;U=z*q**4;X=k*x*A*A+U;Y=k*D-U;W=2*X+Y
 h=2*(k*k*(J+3*x*A*E+6*D*D)+2*U*(k*(x*A*A-D)-U))
 return L,X,Y,W,h,A
poly=lambda a:R(dict(enumerate(a)))
def mean(A):return sum(v*F(comb(2*i,i),4**i) for i,v in A.items())
def fixed(row):
 K,a,r,s,i,j=row;q=poly(a);L,X,Y,W,h,A=jets(K,q);k=K*K
 def law(u,B):
  N=(-2*L*Y+4*B*X*Y-u*h).end()/k**2
  P=(L+2*u*W-2*B*X)/k
  M=(3*L*X-3*B*X*X-3*u*(Y*W-4*k*x*z*A*(q*W.d()-2*q.d()*W)))/k**2
  assert 2*(q*M.d()-4*q.d()*M)+3*A*N==R(0)
  return N,P,M
 return K,q,L,X,Y,W,h,law,[(F(i,10**5),F(i*r,10**5)),(F(j,10**5),F(j*s,10**5))]
shapes=list(map(fixed,rows))
def finite():
 cuts=[(3,1,'12328.076'),(2,2,'2489.533'),(2,1,'10101.781'),(1,2,'2920.759'),(1,1,'9037.86'),(1,2,'2651.573')]; checks=0
 for i,(K,q,L,X,Y,W,h,law,pairs) in enumerate(shapes):
  k=K*K;wa=F(W(0),L(0)); y=F(Y(0),L(0));ht=mean(q)/K;assert ht<1 and y>0
  pos(q-250*(5 if i==5 else 1));pos(1000*(5 if i==5 else 1)-q,weak=True);pos(W);pos((wa*L-W).drop());pos((y*L-Y).drop());pos(y*L+Y)
  assert h(0)>0>h(F('.3')) and min(F(2*Y(a),L(a))-F(h(a),8*L(a)**2) for a in (0,F('.3')))>F('.026')
  print(K,ht,'tail Y/z',round(float(F(Y.end()(1),L(1))),6))
  Y1=2*z*(q*Y.d()-2*q.d()*Y);Y2=z*(q*Y1+2*x*(q*Y1.d()-3*q.d()*Y1))
  co=[]
  if i==5:
   for B0,dl,dk in [('.2496','1.29','3.93'),('.25','1.29','3.94')]:
    B=F(B0);v=F(13,50)**2
    assert B*v*Y1(v)**2>F(dl)**2*y*y*k*k*q(v)**6 and B*abs(Y2(0))>F(dk)*y*k*q(0)**4
  for j,(u,B) in enumerate(pairs):
   N,P,M=law(u,B)
   if i<3:
    nn,ff,eps=cuts[2*i+j]
    for A,n,d in [(N,nn,41),(P-F(eps),ff,21),(M,1,42)]:
     b=[0,F(1,2),F(3,4)][:n]+[1]
     for l,r in zip(b,b[1:]):pos(A,l,r,d,weak=True);checks+=d+1
    for A,d in [(N-689885673,16),(P-F('4978.757'),11),(M-F('45612791422.8267'),0)]:pos(A,depth=d,weak=True)
   if i<5:
    o=i<3; low,high,cap,floor=(('0.006575','.040','1.20','1.069') if o else ('.01','.09','1.30','1.22'))
    for A in (M-3*(1-B)*q**4,M-z*N,2*M-z*N-3*q**4,N-q**4/(200 if o else 500)):pos(A,depth=3,weak=True)
    assert 3*(1-B)>=F('1.9446');pos(P-F(low)*q*q,depth=7);pos(F(cap)*L-2*B*X,depth=7)
    a=F(1,4);assert P(a)<F(high)*q(a)**2 and 2*B*X(a)>F(floor)*L(a)
    f1=2*u*(q*W.d()-2*q.d()*W); f2=f1-2*B*(q*X.d()-2*q.d()*X)
    for A in (-f1-F('.017')*k*q**3,f2-F('.015')*k*q**3):pos(q*A,F('.30'),F('.31'))
    a=F('.30');co.append((P(a),N(a),f1(a),f2(a)))
    amp,d1,d2=map(F,('2.1','1.40','4.28') if o else ('2.3','1.33','4.15'))
    for M0 in (6*u*W,3*B*(X+Y),B*(3*X+Y)):
     for s in (-1,1):pos(amp*L+s*M0,depth=3)
    pos(d1**2*y*y*k*k*q**6-B*x*Y1*Y1,depth=3)
    for s in (-1,1):pos(d2*y*k*q**4+s*B*Y2,depth=3)
    assert 6*B*wa>F('6.77' if o else '7.67')
    minima=('1.8','1.29','3.86') if o else ('2','1.24','3.76')
   else:
    pos(N-F('.004')*q**4,depth=1);pos(P-F('.02')*q*q);pos(M-z*N);minima=('2.08','1.31','4.005')
   a=F(13,50)**2; m,d1,d2=map(F,minima)
   assert 3*B*(X(0)+Y(0))>m*L(0) and B*a*Y1(a)**2>d1**2*y*y*k*k*q(a)**6 and B*abs(Y2(0))>d2*y*k*q(0)**4
   pos((1-F('.515' if i==5 else '.424'))*L-2*(B*F(9,31)-u)*W,depth=2)
  if i<5:
   p,n,f,g=co[0];P1,N1,v,w=co[1];den=q(F('.30'))**6
   def test(a,b,c,d):return a*b+F('.84')*c*d/k**2
   assert max(test(p,n,f,g),test(P1,N1,v,w),(test(p,N1,f,w)+test(P1,n,v,g))/2)<-F('.00012')*den
 print('raw comparisons',checks)
finite()
def radiation():
 lows=[4799,5092,8527,7070,8111,5996,3653,3627,5570,6018]; depths=[2,1,7,0,6,0,3,1,2,0];onsets=[]
 for i,(K,q,L,X,Y,W,h,law,pairs) in enumerate(shapes[:5]):
  den=z*q**8;nums=[]
  def compare(A,v):return A*den(v)-A(v)*den
  def turn(A,l,r):
   # d(A/den)/dx = d/(z^2 q^9)
   d=z*q*A.d()+(q-8*z*q.d())*A
   pos(d.d(),l,r);pos(2*x*z*q*d.d().d()+((3-4*x)*q-30*x*z*q.d())*d.d(),l,r)
   return d
  def interior(A,a):
   l,r=a-F('.002'),a+F('.002');T=compare(A,a)
   pos(T,0,l,depth=8);pos(T,r,1,depth=8);turn(A,l,r)
  for j,(u,B) in enumerate(pairs):
   N,P,M=law(u,B);num=750000*K**4*N/B;nums.append(num);idx=2*i+j
   pos(num-lows[idx]*den,depth=depths[idx]);a={2:F(117,1024),4:F(83,1024)}.get(idx,0)
   assert num(a)<(lows[idx]+1)*den(a)
   if a:interior(num,a)
   else:pos(compare(num,0).drop(),depth=3)
   T=num*(1000*B);pos(T-804467*den,depth=3)
   if idx==7:assert T(0)<804468*den(0)
   if idx==4:pos(T-2853624*den,depth=12)
   v=[0,F('.10565'),F('.0813324'),0,0][i];assert T(v)<2853625*den(v)
   if i!=1:
    b=F(83,1024) if i==2 else 0;assert num(b)<8875*den(b)
   D=3*X*q*q/K**2-M;A=-2*q*q*Y.end()/K**2-N
   pos(D);pos(2*D-z*A);pos(compare(A,0).drop());onsets.append(-3*K**4*A(0)/(4*B*den(0)))
  if i==1:
   def mix(w):return nums[0]+F(w)*(nums[1]-nums[0])
   a=F('.10565'); assert nums[0](0)>nums[1](0) and nums[0](a)<nums[1](a)
   assert mix('.737')(a)<8875*den(a) and mix('.739')(0)<8875*den(0)
   pos(mix('.7381')-8875*den,depth=7)
   for v in (0,a):assert mix('.7381')(v)<8876*den(v)
   l,r=F('.1'),F('.11');pos(nums[1]-nums[0],l,r)
   for w in ('.737','.739'):
    A=mix(w);d=turn(A,l,r);pos(d,0,F('.01'));assert d(l)<0<d(r)
    pos(A-8876*den,F('.01'),l);pos(A-8876*den,r,1)
   assert compare(mix('.738137691947'),0)(F('.10562681'))<0
   pos(compare(mix('.738137691948'),0),l,r,depth=14)
   for w in ('.738137691947','.738137691948'):
    top=mix(w)(0)/den(0);assert F('8875.34147136')<top<F('8875.34147138'); print('waist ppm',round(float(top),9))
    assert 162247<1440000000/top<162248
   for w,d in [('.738036404',17),('.738143418',8)]:pos(162248*mix(w)-1440000000*den,depth=d)
   for w,b in [('.738036403',F(13845,131072)),('.738143419',0)]:assert 162248*mix(w)(b)<1440000000*den(b)
   A=mix(pairs[1][1]/(pairs[1][1]+pairs[0][1]));pos(A-8769*den,depth=6);assert A(F('.1093'))<8770*den(F('.1093'));interior(A,F('.1093'))
 print('model onset extremes',*[round(float(v),9) for v in (min(onsets),max(onsets))])
radiation()
def rates():
 K,q,L,X,Y,W,h,law,pairs=shapes[-1]
 for b,g in [(F(31,9),F('.04846527411367')),(F(31,9),F('.04846527411369')),(10,0)]:
  C=law(0,b*g)[0];D=law(1,b*(1+g))[0]-C
  lo=-C(0)/D(0); assert C(0)<0<D(0);pos((C+lo*D).drop());a=F(3,4);pos(-D,a,1)
  l,r,L1,R1,probe,trial=map(F,('.80559761','.80559763','.026211543','.026211544','.8056','.026211544') if g else ('.80180','.80181','.02574166506898','.02574166506899','.8018077','.025742'))
  S=C*D.d()-D*C.d();assert S(l)<0<S(r);c=controls(S,a,1);assert sorted(v>0 for v in c)==[v>0 for v in c]
  print('stationary',max(S),sum(v<0 for v in c),sum(v>0 for v in c),'lower',round(float(lo),14),'upper leaves',pos(C+L1*D,depth=22))
  if g:assert F('.02417946279038')<lo<F('.02417946279042') and sum(v<0 for v in controls(S,a,1,113))==26
  else:print('Hessian pole, gravity floor',float(-(C+lo*D).d()(0)/D(0)),float(1-2*L1*F(59,31)*W(0)/L(0)))
  for j in range(3):pos(C+trial*D,F(j,4),F(j+1,4))
  assert (C+R1*D)(probe)<0;pos(-Y.end(),a,F(7,8))
  for u in (L1,R1):
   Z=(C+u*D).d().d();pos(Z,l,r);pos(2*x*z*q*Z.d()+(3*(1-2*x)*q-42*x*z*q.d())*Z,l,r)
  for u in map(F,('.024','.027') if g else ('.025','.026')):
   B=b*(u+g);N,P,M=law(u,B);pos(P-q*q/500,depth=1);pos(M-z*N,depth=1)
   if g:assert P(F(1,4))<F('.044')*q(F(1,4))**2
rates()
def moments():
 lo=[];hi=[];p=F(9,31);err=F(1,10**19)
 for i,(K,q,L,X,Y,W,h,law,pairs) in enumerate(shapes):
  # Non-polynomial part via angle moment recurrence: replace x^m by E[x^m (a-q)^j].
  a=630*(5 if i==5 else 1);f=a-q;pos(F(3,5)*a-f);pos(F(3,5)*a+f)
  n=156;ps=[L*Y,X*Y,W*Y];d=max(map(max,ps))+n*max(q)
  M=[comb(2*j,j)*4**(d-j) for j in range(d+1)];tot=[0]*3
  for j in range(n+1):
   for k,P in enumerate(ps):tot[k]=a*tot[k]+comb(j+2,2)*sum(c*M[m] for m,c in P.items())
   if j<n:M=[sum(c*M[m+l] for m,c in f.items()) for l in range(len(M)-max(q))]
  for P in ps:assert F(sum(map(abs,P.values())),K**5*a**3)*comb(n+3,2)*F(3,5)**(n+1)/(1-F(3*(n+4),5*(n+2)))<err
  A,C,D=[F(v,4**d*K**5*a**(3+n)) for v in tot];dm=A/(2*D);dg=F(L(0),4*W(0));pf=C/D
  assert A>err and C>err and D>2*C+3*err
  df=min(B*pf-u for u,B in pairs);print('zeros',K,*[round(float(k),9) for k in (dm,dg,df)])
  assert dg<df-100*err and ((dm<dg)==(i!=4))
  for u,B in pairs:
   if i in (1,2):lo.append((u+dm)/B);hi.append((u+dg)/B)
   assert B*p*D-B*C<-err
   if i<5:assert (B*p-u>dm)==(i<3)
   else:print('667 explicit I',round(float(4*D*(B*p-u)-2*A),11))
  if i==0:gap=p-(pairs[0][0]+dm)/pairs[0][1];print('680 gap',float(gap))
  if i==5:
   assert F('.04846527411367')<(A-err)/(2*(D+err))<(A+err)/(2*(D-err))<F('.04846527411369') and pf>F('.35972')
   for uh in [F('.02574166506898'),F('.02574166506899')]:
    g=p-F(1,10)-dm/(10*uh);print('667 cost 55,80',*[round(float(v/(62*g)),7) for v in [55,80]])
 hits=[]
 for v in range(3):
  for m in range(24):
   for s in range(130):
    E=124*v+11*m+2*s
    if 0<E<=259 and max(lo)<F(36*v-6*m-2*s,E)<=min(hi):hits.append((v,m,s))
 print('intersection',float(max(lo)),float(min(hi)),hits)
moments()
def layers(A,n=None):
 m=max(A)//128 if n is None else n;assert max(A)//128<=m
 d=[R({k%128:y for k,y in A.items() if k//128==j}) for j in range(m+1)]
 return [sum(d[j]*F(comb(i,j),comb(m,j)) for j in range(i+1)) for i in range(m+1)]
def verify(A,n=None,l=0,r=1,degree=None,depth=0):
 for a in layers(A,n):pos(a,l,r,degree,depth)
def varying():
 Q=400000000;qa=poly([-7400,16180,-2174,-1880,389]);qb=poly([-415,668,5020,-2246,-4027]);q=Q+3700*t*qa+1369*t*t*qb
 assert mean(qa)<0 and mean(qb)<0
 a=F(37,2000);u=t*a;B=(1+F(11,5)*u-F(57,4)*u*u)/2
 L,X,Y,W,h,A=jets(Q,q); P=L+2*u*W-2*B*X; inf=1+4*u-2*B
 N=(-2*L*Y+4*B*X*Y-u*h).end();M=3*X*L-3*B*X*X-3*u*(W*Y-4*Q**2*x*z*A*(q*W.d()-2*q.d()*W))
 for s in (-1,1):verify(11*L+s*Y.drop(128)/a);verify(F('.07')*Q+s*(Q-q))
 verify(M);verify(M-z*N);verify(N.drop(128).drop(128),depth=4);verify(P.drop(128));verify(W/Q**4-F('1.33'));verify((2*L-W).end().drop(128)/(a*Q**4)-F('1.50'))
 j=R({k%128:v for k,v in N.items() if k//128==2})*F(3,4)/(a*a*Q**8)
 assert j(1)==F('65.4003');pos(j-F('.164904282')*z,depth=18);assert (j-F('.164904283')*z)(F(1618989,12500000))<0
 d=(P-inf*L).drop(128).end()/(a*Q**4);cs=[(v,i,j) for i,l in enumerate(layers(d)) for j,v in enumerate(controls(l))];print('floor control',min(cs))
 for r in map(F,['455.016','455.017']):
  b=F(499,1000)/(r-2);print('floor excess',float(b*(F(9,5)+F(57,4)*b)-F(1,500)))
 def grad(y):return q*y.d()-2*y*q.d()
 fx=2*u*grad(W);gx=fx-2*B*grad(X);m=fx.drop(128).drop(128)/(a*a*Q**5);n=gx.drop(128)/(a*Q**5)
 for f,degree in [(m-55,9),(70-m,9),(n+F('8.01'),11),(-n-F('2.51'),11)]:verify(f,degree,F('.30'),F('.40'))
 verify((-(P*N+4*x*z*Q**2*fx*gx+120*u**3*L**3)).at(F('.30')).drop(128).drop(128).drop(128),25)
 y1=2*z*grad(Y);y2=z*(q*y1+2*x*(q*y1.d()-3*q.d()*y1))
 verify((F(2,5)*y1-26*u*L*q).at(F(4,25)).drop(128));verify((y2-108*u*L*q*q).at(0).drop(128))
 for v,limits in [(0,[(-87,-76),(-36,-26)]),(F(1,2),[(92,124),(43,48)])]:
  for f,(l,r) in zip((-h.end(),4*X*Y.end()),limits):
   val=f.at(v).drop(128)/(a*Q**8);verify(val-l,15);verify(r-val,15)
 verify(Y.end().at(1).drop(128)/(a*Q**4)-F('1.51'))
 verify(F(3,5)*L-2*(F(9,31)*B-u)*W)
 for i,A0 in enumerate((Y*(W/2-2*L),Y*(4*(F(9,31)*B-u)*W-2*L),4*B*Y*(F(9,31)*W-X))):
  D=A0.drop(128)/(a*Q**8);n=29 if i==0 else 31
  for s in (-1,1):verify(10+s*D,n if i==0 else 17,degree=34)
  A1=sum(comb(j+2,2)*(1-q/Q)**j for j in range(8))*D
  bounds=[mean(A2) for A2 in layers(A1,n)];print('truncated mean',i,float(min(bounds)),float(max(bounds)))
  assert max(bounds)<-F('0.000001')
 def single(A):return R({k//128:v for k,v in A.items()})
 def columns(v):return [single(p.at(v)) for p in (L*L,h.drop(128)/a,(2*Y*L).drop(128)/a,(4*X*Y).drop(128)/a)]
 c1,h1,y1,j1=columns(0);c2,h2,y2,j2=columns(F(3,5));pos(h1);pos(-h2);D=h1*c2-c1*h2;pos(D)
 for num,low,w in [(h1*y2-y1*h2,'2.1433460348','.058652982448'),(h1*j2-j1*h2,'4.2870891628','.056394980405')]:
  stat=num.d()*D-D.d()*num;v=F(w);eps=F(1,10**12);assert stat(v-eps)<0<stat(v+eps)
  assert all((i>=3)==(y>0) for i,y in enumerate(controls(stat)))
  assert F(low)<num(v)/D(v)<F(low)+100*eps
  print('varying probes',max(D),max(num),max(stat),pos(num-F(low)*D,n=30,depth=14),float(num(v)/D(v)))
varying()
def hull():
 K=sum(w*row[0] for w,row in zip(weights,rows));q=sum(w*poly(row[1]) for w,row in zip(weights,rows))
 L,X,Y,W,h,A=jets(K,q);g=2*Y*L;j=4*X*Y;c=L*L
 for col in (c,g,j,h):assert sum(map(abs,col.values()))<10**40 and max(i%128 for i in col)<=58
 def cols(v):
  # Clear common probe denominator; powers in x <=58.
  b=F(v).denominator**58
  return [R({i:int(d*b) for i,d in col.at(v).items()}) for col in (c,g,j,h)]
 c1,g1,j1,h1=cols(F('.01'));c2,g2,j2,h2=cols(F('.40'))
 assert len(h1)==len(h2)==495 and min(h1.values())>0>max(h2.values())
 D=h1*c2-h2*c1;S=h1*g2-h2*g1;T=h1*j2-h2*j1
 for U in [D,S,T]:assert len(U)==4845 and min(U.values())>0
 print('hull ratio floors /1e12',*[min(a[i]*10**12//v for i,v in b.items()) for a,b in [(S,D),(T,D),(S,T)]])
 Z=3*A.at(0)*S*1000-1806*q.at(0)*T;assert len(Z)==5985 and min(Z.values())>0
 def checkweight(f):
  m=defaultdict(dict)
  for k,v in f.items():m[k-k%128][k%128]=v
  assert len(m)==210
  for a in m.values():pos(R(a))
 checkweight(q*q*Y.at(0)+q.at(0)**2*Y);checkweight((q*q*Y.at(0)-q.at(0)**2*Y).drop())
 for v,r,s in [(F('.09'),F('.546'),F('2.337')),(0,2,F('12.16'))]:
  R0=(-r*(q*Y.d()-2*q.d()*Y)*q.at(0)**2-s*q**3*Y.at(0)).at(v)
  assert len(R0)==330 and min(R0.values())>0
 # Derive the bracket on pure 821 by exact bisection, then bound the other rays.
 K0,q0,L0,X0,Y0,W0,h0,law,_=shapes[2];g0=2*Y0*L0;j0=4*X0*Y0
 def wedge(B):return (B(0)*g0-g0(0)*B).drop().end()
 s,p=wedge(h0),wedge(j0);d=s.d()*p-s*p.d();a=F('.40');b=F('.42');pos(p,a,b)
 assert max(d)==69 and all((i<29)==(v<0) for i,v in enumerate(controls(d,a,b)))
 for n in range(152):
  w=(a+b)/2
  if d(w)<0:a=w
  else:b=w
 assert d(a)<0<d(b) and b-a<F(1,10**46)
 lo=F('55.33535689732982');hi=lo+F('0.00000000000002')
 for v in (lo,hi):
  pos(s-v*p,0,F('.40'));pos(s-v*p,F('.42'),1);pos((s-v*p)*(1 if v==lo else -1),a,b)
  B=v*g0(0)/(v*j0(0)-h0(0));assert B>0
  u=B/v;xq=F(1,4);value=law(u,B)[1](xq)/q0(xq)**2
  assert F('-.01132')<value<F('-.01130');print('821',float(a),float(B),float(value))
 c1,g1,j1,h1=cols(0);c2,g2,j2,h2=cols(a);Q=a.denominator**58
 assert min(g1.values())>10**23 and max(g2.values())<-Q*10**21
 P=j1*g2-j2*g1;S=h1*g2-h2*g1
 assert len(P)==len(S)==4845 and min(P.values())>Q*10**44 and min(S.values())>Q*10**45
 assert min(lo.numerator*P[k]-lo.denominator*S[k] for k in P if k!=16*128**4)>lo.denominator*Q*10**45
 # A rejected extension of waist probes.
 L,X,Y,W,h,A=jets(3*821+616,3*poly(rows[2][1])+poly(rows[3][1]))
 print('old probes',*[float(F((-2*Y*L-7*h)(v),L(v)**2)) for v in (0,F('.30'))])
hull()
def loaded(K,q,sign):
 L,X,Y,W,h,A=jets(K,q);j=4*X*Y;d=3*Y*W-12*x*z*A*K**2*(q*W.d()-2*q.d()*W);D=6*X*X+j;E=2*d-h
 assert (h+j).end().at(1)==R(0)
 def probe(v):
  R0=2*(1-v)**2*q.at(v)**8*D+z*z*q**8*j.at(v)
  R1=2*(1-v)**2*q.at(v)**8*E-z*z*q**8*h.at(v)
  return R0,R1
 M,N=probe(0)
 if sign>0:
  assert Y.end()(1)<0
  V,T=probe(F('.95'));G,H=probe(F('.30'))
  for pol in (A,V-T,V-F(2,3)*T,M-F(2,3)*N,M,G,H.end()):pos(pol,depth=8)
 else:verify(A);verify(Y.end().at(1).drop(128))
for K,q,*_ in shapes:loaded(K,q,1)
Q=400000000;qa=poly([-7400,16180,-2174,-1880,389]);qb=poly([-415,668,5020,-2246,-4027]);q=Q+3700*t*qa+1369*t*t*qb
loaded(Q,q,-1)
print('finite loaded NEC => DEC, varying H>0 on future half')
q=Q+3700*qa+1369*qb; L,X,Y,W,h,A=jets(Q,q);j=4*X*Y
p=-1000;delta=6000;d=3*X*X+p*(3*Y*W-12*x*z*A*Q**2*(q*W.d()-2*q.d()*W))+delta*z*z*q**8
n=p*h-j+4*delta*z*z*q**8/3;v=F('.865');excess=(2*d-n)(v)/L(v)**2
print('varying loaded',pos(n.end(),depth=16),pos(d,depth=16),'DEC witness',float(excess));assert excess<0
u=F(2044287,98150000);c=sqrt(60*pi*u);print('trace match',round(c,8),round(6*(2.64+(1000/680)**2)*c*c,7),round(.68/c,7))
print('metric roots',*[round((sqrt(9+4*(2.2-57*b/4))-3)/2,8) for b in [37/2000,0]])
for i,(K,q,L,X,Y,W,h,law,pairs) in enumerate(shapes):
 if i<3:print('q minimum, largest control of 12q_x',q(1),max(controls(12*q.d())))
 assert h(0)>0>h(F(1,2)) and Y(0)>0>Y(F(1,2))
 if not i:
  n,p,m=law(*pairs[0]); pp=law(*pairs[1])[1]
  assert n(F('.804641'))<689885674 and m(1)==F('45612791422.8267') and pp(F('.264156'))<F('4978.758')
  a=F('.229');assert 2*pairs[0][1]*X(a)>F('1.1995')*L(a)
 if i==2:
  a=F('.276');assert law(*pairs[1])[1](a)<F('.006577')*q(a)**2
 if i==5:
  ulo=F(608435491691322500,24210138101454250911);assert 30*ulo*(X(0)+Y(0))>F('2.065')*L(0)
  for u in [F('.025'),ulo,F('.02574166506899')]:
   a=F(1,4); print('ten quarter F',float(law(u,10*u)[1](a)/q(a)**2))
   if u>=ulo:pos(law(u,10*u)[1]-F('.015')*q*q,depth=10)
for w in map(F,['.738036403','.738143419']):
 B=1/((1-w)/F('.31206')+w/F('.30340'));c=sqrt(360*pi*B/162248);print('unit',round(c,9),round(6*(2.116+(1000/760)**2)*c*c,9))
```

Actual output (exit 0):

```text
signed polynomial identities: both normals, all diagonal entries
680 174023/174080 tail Y/z -6.455761
760 194423/194560 tail Y/z -3.65566
821 52535/52544 tail Y/z -2.222369
616 1261335/1261568 tail Y/z -11.309656
615 628277/629760 tail Y/z -11.715841
3335 682529/683008 tail Y/z -7.223489
raw comparisons 876
waist ppm 8875.341471376
waist ppm 8875.34147137
model onset extremes 0.472016415 0.641597646
stationary 99 23 77 lower 0.02417946279042 upper leaves 11
stationary 99 23 77 lower 0.02417946279039 upper leaves 11
stationary 98 21 78 lower 0.02513143415959 upper leaves 20
Hessian pole, gravity floor -0.015325994704087333 0.5113173248502026
zeros 680 0.048686396 0.052054814 0.066945849
680 gap 0.005273565111702536
zeros 760 0.056377959 0.064980603 0.081771994
zeros 821 0.058797517 0.076696779 0.092968387
zeros 616 0.043073604 0.043138021 0.052936295
zeros 615 0.047851335 0.043238166 0.061250557
zeros 3335 0.048465274 0.050126804 0.065969732
667 explicit I -0.00012772046
667 explicit I 0.00012848892
667 cost 55,80 433.3682216 630.3537769
667 cost 55,80 433.3682216 630.3537768
intersection 0.2520924155420599 0.25697201558736227 [(2, 1, 0)]
floor control (Fraction(4960602824518294153646926749, 3276800000000000000000000000), 9, 16)
floor excess 1.1837728351384978e-09
floor excess -3.2692408530209257e-09
truncated mean 0 -0.30319140625 -0.0776969556877435
truncated mean 1 -0.25428956653225804 -0.04179212157822545
truncated mean 2 -0.25428956653225804 -0.06955179430438449
varying probes 23 26 48 15 2.143346034852487
varying probes 23 26 48 15 4.287089162818883
hull ratio floors /1e12 48287741982 203012711457 198298208375
821 0.4082063004149408 0.3400505175142425 -0.01131064707364319
821 0.4082063004149408 0.3400505175142425 -0.011310647073643201
old probes 0.07691985617682845 1.857639013812233
finite loaded NEC => DEC, varying H>0 on future half
varying loaded 4 1 DEC witness -6.733532625797747
trace match 1.98141909 113.1313694 0.3431884
metric roots 0.54606329 0.60950231
q minimum, largest control of 12q_x 379 -5670
q minimum, largest control of 12q_x 522 -4884
q minimum, largest control of 12q_x 639 -3966
ten quarter F 0.05126356502361328
ten quarter F 0.046275709983403336
ten quarter F 0.02311777808360974
unit 0.046156054 0.049177322
unit 0.046155985 0.049177175
```
