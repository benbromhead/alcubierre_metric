<!-- review: correctness 02662d37bf56c275dea2919b79b188998324523cc78ac09c6d0b800471c0c4e6 -->
# R19 v4 · independent adversarial correctness review

**Agent verdict: minor revision / external HOLD.** I found no counterexample to the two scalar clauses, the two-ended argument, the inclusive flat and closed bounds or A09b.7. The v3 action factor and general WEC row are repaired. I checked the five paired families including the **interior** radiation optimum, not just the endpoints. The objections below concern a comparison between unlike diagnostics, a newly readable primary correction, and precision of the evidence and notation. This is not peer review, kernel replay or approval of the equation as a quantum theory. **Independent human QFT-on-curved-spacetime specialist review is required before submission.**

**Scope and regime.** [Text reviewed](frw-classification.md), 81,339 bytes, 624 lines, SHA-256 independently computed `02662d37bf56c275dea2919b79b188998324523cc78ac09c6d0b800471c0c4e6`. Four-dimensional unreduced local law, global time except the explicit controls. Flat analytic amplitude exclusion through $4617/2339$, witness below $2.493$; regular closed exclusions at $17/6$ (WEC) and $51/2$ (NEC with $A\le9/11$); half-floor at $C>0$ without prescribed limits. The five recipes on $7\le\chi\le28$ and their reversed-sign walls have $A>1.8$, $D_1>0.24$, $D_2>0.15$, $0.0065\le\inf F<0.09$; none passes either the half-floor or the simultaneous small-and-slow test. These pass the **mathematical arguments and exact calculations** below, not new Lean claims.

## 1. Evidence lock and requests for v4

I read the [six-draft requests](../../logs/002-six-draft-review.md), [register of requests](../../logs/003-review-requests.md), [v3 closeout](../../logs/046-review-frw-classification.md), [R16](../../logs/048-review-closed-frw-rigidity.md), [R14](../../logs/050-review-flat-frw-rigidity.md), [later R19 cross-check](../../logs/20261228T120002Z.md#L425) and [transfer analysis](../../logs/20261228T070002Z.md#exact-check). SHA-256 prefixes in this order: `4003a69e8c58`, `f7b883ed0645`, `a99572717aa9`, `8f73585756e9`, `9a9407a1e157`, `c33beb0a1dc2`, `e658bee1f356`. [Discovery index](../../DISCOVERIES.md) `faf009158409`. The source checkout has **v3**, not the reviewed text. The public paper revisions I retrieved in order are [0be3e735](https://github.com/benbromhead/alcubierre_metric/blob/993b318494bd0dfc29cdbd22353eda5d8ad858e5/research/papers/frw-classification.md) → [6e2bf001](https://github.com/benbromhead/alcubierre_metric/blob/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/frw-classification.md) → [e26a754d](https://github.com/benbromhead/alcubierre_metric/blob/cdb6fd77ed6a23814e88e94fb07870c5cbb66b49/research/papers/frw-classification.md), the last hashing to `e26a754dad898ee5a457a6cc0f75635c835955a495e1e7c36ce13d6f07e42f5c`. The proof pin serves the **first** paper. No inference of public v4 availability.

The [first](frw-classification.review.md), [second](frw-classification.review2.md) and [third](frw-classification.review3.md) reports (`4eb767a9`, `02bd0be9`, `7dc3396b`) concern the first digest; [v3 correctness](frw-classification.review4.md) `f98da9e080b1707aadc4e1e8ab939d6440f965d2f867983e30444f8e98047ec7` and [v3 physics](frw-classification.review5.md) `2bd0dbcdf1b8ab6f56beaf889bea2a0b7fe069294699649538ffebd4ee26bb31` both said revise/hold. Hashes of these five and of the index, logs 002/003/046, transfer and later R19 records match the source checkout. I used the reports as objections, not as verification.

1. **R19v4M1 · §3.3 A02 row, scope.** “Fails slow variation” needs the **specific** test. The non-FRW chart has no canonical FRW $Y$ to put into §5.1. [A02 §7.4](small-curvature.md#74-joint-amplitude-and-variation-test) uses relative scalar-curvature gradient, wave-operator and frame tests on the $\sqrt{|\alpha|}$ scale. The ratios there tend to **one**, whereas absolute fixed-order frame derivatives can be small. Say “fails A02 §7.4's relative $R$-variation test; §5.1's $Y$ ratios do not apply.” This is about the recipe, not every solution of the A02 theorem. Similarly, state explicitly in the abstract's last comparison that the floor result keeps global NEC, the whole axis and a full-round line; the preceding ratio range implies $C>0$.
2. **R19v4M2 · §5.4 line 520, S11a.1.** The [Anderson I erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) **is accessible** as an image (publisher PDF SHA-256 `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`). I read the **lower** notice, Phys. Rev. D 28, p. 2695, not the upper stellar-model correction. For (3.3) the lower integration limit is the universe's beginning; the second paragraph after it overstates finiteness of the probability. The correction singles out a time-symmetric bounce among asymptotically classical solutions, existing at **his** $\beta/\alpha>3$. Replace the blanket access caveat for this notice only. The main equations and convention translation remain unchecked: neither identify that ratio with $\chi$ nor use a probability statement as a null-energy theorem.
3. **R19v4M3 · §§3.3, 6, traceability.** The current index mentions A03b–c in attribution, not the seven numbers. Link [five points](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L25) and [two additions](../../logs/010-hourly-reconciliation-2026-12-12-utc-posts-12401514.md#L40) directly. They report isolated computer-assisted enclosures; I did not reproduce the interval ODE proof. In §6 label the creation time, attempt 187 and its axiom **audit** as reported internal history at first use. Neither `receipts.json` nor the permitted-axioms list demonstrates a submission event. Keep the public record limitations below.
4. **R19v4M4 · minor, §§1, 2, 4, 4.2.** $T$ versus $z$ and $V(\phi)$ are fixed. The key still assigns $\epsilon$ to normal signature while §4 sends $\epsilon\downarrow0$ in the arcsine estimate; use $m>\sqrt{S_X}$ consistently as in the subsequent proof. Reserve $b$ for the wall and subscript the unrelated barrier constant in §2. In §3.3 write “both inequalities in (3), also at $\alpha=0$” instead of “both signs.” No change to frozen code.

### Working key

| Symbols | One meaning in this report |
|---|---|
| $G,D,T^Q$ | Total Einstein tensor, residual, prescribed local term |
| $a,H,k,t$ | Scale, rate, slice curvature, cosmic time |
| $X,Y,U$ | $H^2+k/a^2,\ \dot H-k/a^2,\ Y+2X$ |
| $\rho,p,N$ | Residual temporal density, pressure, sum |
| $\alpha,\beta,a_H,C,\chi$ | Cosmological couplings, $-\alpha$, $2\beta+4\alpha$, $\beta/\lvert \alpha\rvert$ |
| $f,F$ | $1-2\alpha U$, $f-2\beta X$ |
| $\epsilon,n,\ell$ | Normal signature, normal coordinate, normalized affine parameter |
| $v,u,\eta,T,L,S_X$ | $1/a,v'$, conformal time, $\tan\eta$, strip length, $\sup X$ |
| $r,W,\Xi,B,B_H,Q_H$ | $\dot U/a$, $u+vT$, quartic weight, unshifted and shifted primitives, shifted bracket |
| $x,\Omega,Q$ | Flat inverse scale, monotone expression, companion of (5) |
| $A,D_j,\sigma,\xi,e,K,q$ | Joint amplitude, relative variation, end rate, squared hyperbolic tangent, $1-\xi$, profile constant and polynomial |
| $u_*,b_*,C_r,C_*$ | $\lvert \alpha\rvert\sigma^2,\beta\sigma^2$, assigned radiation, maximum admissible radiation |

## 2. Calibration and endpoint attacks

**§4 (6), R16b–f, R16P3.** With primes in $\eta$, $X=u^2+v^2$, $r=v^2Y'-4vuY$. The first bracket differentiates to $W^2-Y$, the cubic bracket to $W^2\Xi/3-XY$; hence the remainder after $N$ is $2(1-C\Xi/3)W^2-4\alpha Y^2$. This is polynomial, valid also for vanishing $v$. On positive profiles $W'=TW-Y/v$ gives the shifted square. With both zero limits and the respective strict test the conclusion is cosine; $C\le0$ makes the original sign automatic. A short cut of a cosine satisfies both unshifted limits but need not exhaust cosmic time. A zero profile limit at an interior end or the full cosmic axis changes this. No line claim follows merely from length $\le\pi$ on a cut.

**A09b.7, lines 293–299: survives, including equality.** A point with $CX>1/2$ gives $Y\ge(CX-1/2)/(2a_H)>0$ there. Orient to $H\ge0$, including $H=0$. On the forward excess component $\dot H>0$ and $\dot X=2HY\ge0$ prevent exit. The initial positive lower bound for $\dot H$ persists until $CH^2\ge1$, then $\dot H\ge CH^2/(4a_H)$ contradicts a global solution. Thus $CS_X\le1/2$ and $Y\ge-1/(4a_H)$. Full spherical achronality bounds $L$; after centering, bounded $u=-H$ gives finite limits of $v$, necessarily zero since $\int d\eta/v$ diverges on **both** sides. Even at poles $vT$ is bounded. Integrating the arcsine inequality from the endpoint on the relevant pole's side gives $v^2(1+T^2)\le S_X$, hence $\Xi\le6S_X$, not generally $6X$. Now $B'\ge4a_HY^2$ even if $C\Xi=3$.

In particular, one cannot quietly discard $r$ at the ends. Every other term in $B$ is $O(v)$, including $v^4T^3$. If $B$ is negative somewhere, the entire sufficiently early tail has $r\ge c_r>0$. Fix $\eta_1$ in it. For $\eta$ sufficiently near the left end the interval of length $v(\eta)/(2+2\sup|u|)$ to its **right** lies before $\eta_1$, and there $v\le2v(\eta)$. Consequently
$$
\frac{Y(\eta_1)}{v(\eta_1)^4}-\frac{Y(\eta)}{v(\eta)^4}
=\int_\eta^{\eta_1}\frac r{v^6}\,d\eta
\ge\frac{c_r v(\eta)^{-5}}{128(1+\sup|u|)}.
$$
The sign gives an **upper** bound tending to $-\infty$ on $Y$, impossible. Reflection negates $T,u,W,r,B$ and preserves the premises, ruling out positive $B$. Thus $B=0$, $Y=0$; the only positive harmonic arc between two zeros of length at most $\pi$ is the full centered cosine. A cosine with $h^2=1/(2C)$ has $F=1/2,N=0$; equality cannot be treated as strict. The five noncosines below disprove replacing the floor simply by positivity.

**Regular-strip improvement, lines 277–291.** I checked the [two-point argument](closed-frw-rigidity.review4.md#L69) and [inclusive bracket](closed-frw-rigidity.review5.md#L130) independently. Passing $m\downarrow\sqrt{S_X}$ in the Lipschitz *inequality*, not the derivative, is essential. An attained maximum at $H=0$ reaches angle $\pi/2$; the two distances to the ends must both be $\pi/2$, and the upper cones from the ends coincide with the lower cone from the peak. No assumption about the number of bounces. On any noncosine, an attained supremum has $H\ne0$, $Y=0$, $H\dot U=\ddot X/2\le0$. If not attained, $X-\delta\sqrt{1+t^2}$ attains maxima escaping compact sets as $\delta\downarrow0$, with $X\to S_X$, $H^2\to S_X>0$, $|\dot X|\le\delta$, $\ddot X\le\delta$. Therefore $Y\to0$, $\limsup H\dot U\le0$. At these points the limiting eigenvalues give $3\beta S_X\le A$; WEC separately gives $0\le\limsup\rho\le3S_X(1-\beta S_X)$. Using local bounce algebra alone would miss the improvement.

For $2<\chi<41/16$ one has $6CS_X\le12(1-2/\chi)$ with WEC or $\le4A(1-2/\chi)$ with the cap, strictly below 3. For $\chi\ge41/16$ the coefficient $4C/3-3a_H/2$ is nonnegative, and the $s_H=1/2$ expansion leaves **at least** $1-(4-17/(2\chi))\beta S_X+a_H v^2/2$. At $17/6$ the multiplier of $\beta S_X$ is 1, at $51/2$ it is $11/3$ and $\beta S_X\le3/11$ under the cap. The last positive term suffices at equality. This supersedes 2.49 under the stated premises; **not** a $17/6$ NEC-only theorem or an alteration of A07j clause 5.

### Additional analytical check, not in v4 or any receipt

The new argument suggests a stronger control. I give details so it can be challenged separately; do **not** attribute it to the reviewed digest. On a smooth full cosmic axis with a finite positive closed strip and $a_H>0$, **bounded $X$ plus global NEC already gives regular ends**. Indeed (2) implies
$$
\ddot Y+3H\dot Y\le -6Y^2-\{4(v^2-H^2)+(1-CX)/a_H\}Y\le M_N
$$
for a constant $M_N\ge0$. Integrals of $Y$ on any interval of length at most one are uniformly bounded by $2\sup|H|+S_X$ using $Y=\dot H-v^2$. If $\dot Y(t)$ were arbitrarily large positive, integrate the differential inequality with factor $\exp(3\int_t^s H)$ backwards one unit: the factor is bounded above and below independently of $t$, so $\dot Y$ would be uniformly arbitrarily large on that preceding unit interval. Then the difference between the two half-interval means of $Y$ would be arbitrarily large, impossible. Large negative derivatives are excluded using the following unit interval. Thus $\dot Y$, then $Y$ by the same averages, are bounded. Endpoint limits of $v$ are zero as above. This gives an alternative check of A09b.7; for $\beta>0$ the amplitude bound alone controls $X$ by the eigenvalue combination $6X=3(3X+Y)-3(X+Y)$.

Even **WEC with $\beta>0$** supplies bounded $X$ here. First $X>1/\beta$ implies $Y<0$. Otherwise orient with $H\ge0$ at such a point, $X=X_0$. While $Y\ge0$ and $X\ge X_0$, WEC gives
$$
 2H\dot U\ge Y(Y+2X)+(\beta-1/X_0)X^2/a_H.
$$
Thus $H>0$, $X$ cannot decrease, and at $Y=0$ one has $\dot Y=\dot U>0$, precluding exit. For $0\le Y/X\le d_*$, differentiation gives $(Y/X)^{\displaystyle\cdot}\ge[(\beta-1/X_0)/(2a_H)-2d_*(2+d_*)]\sqrt X$. Choose $d_*>0$ small, so eventually and thereafter $Y\ge d_*X$, forcing finite-time blowup of $H$. This proves the implication. From any point with $X>2/\beta$ orient instead to $H\le0$. Until a zero of $H$, $X$ and $v$ are nondecreasing; remaining contracting forever contradicts finite $\int v\,dt$. At the zero $v^2\ge X_{\rm initial}$ and $v'=0$. While $X>1/\beta$, $v''+v>0$; the sine-kernel formula gives $v(\eta_0\pm d)\ge v(\eta_0)\cos d$ out to $d=\pi/4$ on either available side. A first exit before that is impossible since $v(\eta_0)^2>2/\beta$, and a strip endpoint that close would contradict infinite cosmic time. Thus all these zeros lie in a fixed compact subinterval. There $v$ is bounded, bounding every initial $X$ as claimed. With NEC included in WEC, the preceding regularity proof applies. This observation would remove the regular-end qualifier for these two **whole-axis** applications, not for arbitrary jet strips.

A second check: for $C\ge9a_H/8$ the same excess comparison at a constant floor $F\ge F_0$ gives $CS_X\le1-F_0$ (the eventual quadratic comparison just starts later). Taking $F_0=1-C/(2C-a_H/2)$ already gives the shifted inclusive test, now with regularity from bounded $X$. For example this sufficient floor is $19/39$ at $\chi=7$. No optimality or new formal result is asserted.

## 3. Projection, scalar and flat proofs

**§§1, 4.2 (1)–(2).** For the common warp with actual coefficients $(-\epsilon\alpha,-\epsilon\beta)$ and slice curvature $-\epsilon k$, $\Gamma^n_{ij}=-\epsilon H g_{ij}$, $\Gamma^i_{nj}=H\delta^i_j$ give normal-plane sectional curvature $-\epsilon(\dot H+H^2)$ and tangential $-\epsilon X$. Summing three planes per direction gives mixed Ricci entries $-3\epsilon(X+Y),-\epsilon(3X+Y)$, multiplicities 1,3. $R=-6\epsilon U$, mixed Hessian entries $-6\ddot U,-6H\dot U$; Schouten coefficient $\mu=-\epsilon X/2$, mixed Ricci eigenvalue $2\mu+R/6$. The rank-one remainder is stronger than a casual multiplicity reading: rank at most two for a difference of remainders fixes $\mu$ uniquely without differentiating any chosen covector. The squared Ricci contraction subtracts the two squared eigenvalues, giving $H^{(3)}_{ll}=2\epsilon X R_{ll}$. Substitution gives the residual mixed pair $\epsilon\rho,-\epsilon p$ and $D_{ll}=N(l^n)^2$, including wall-tangent nulls with zero normal component. The Hessian acts on $f$, **not** $F$. Differentiating the density gives $\dot\rho+3HN=3\alpha U(\dot Y+4HY-\dot U)=0$, including the turn. The slice divergence vanishes by symmetry. The runnable reduction below tests both tensor entries and both normals.

**R19a, a.1, A09b.3, §§2–3.** In (4), $\dot X=2HY$ gives $\dot E=ar/2$ and $\dot w=a(E+Y/2)$. Reflection reverses $r$ and preserves both conditional tests. Even if initially zero, $r$ becomes positive on the positive component because $2\alpha a\dot r=N+2YF>0$. Continuity of $a^4Y\ge p_*>0$ precludes a finite right endpoint. Persistent negative $E$ requires $k<0$, $a^2>p_*/(-2k)$, incompatible with bounded-above $E$ and $r\ge c>0$. Once $E\ge0$, persistent $w\le0$ bounds $a$ above, leaving $\dot w\ge p_*/(2a^3)$ uniformly positive. Writing $b_{\rm bar}$ for the first barrier constant, the two barriers use $6b_{\rm bar}\le c$ and $4d\le3b_{\rm bar}/2$; the negative upper bound on $\partial_t a^{-1/3}$ is fatal. Compact-interval MVT suffices without continuity of the top jet. No coupling floor or assumed line.

In II applying $\partial_t-3H$ to the first bracket cancels the $\alpha H^2H_1$ terms; in the second it leaves $3\alpha H_2+18\alpha HH_1-3H-81\alpha H^3/2$, requiring the **negative** cube $(-Hx)^3$. The identities do not assume signs. With global $N_0\ge0$, $\beta+9\alpha\le0$ one obtains $\dot\Omega\le-6x^3H^2$, not constancy. For $H=-t^3,\alpha=1,\beta=-9$ the pairs $(N_0,\dot\Omega/x^3)$ at 0 and 1 are $(-12,12),(246,-252)$ despite (3). At zero couplings $H=2+\sin t$ violates NEC at zero but $2\cos t-6H^2<0$; $H=-1$ decreases $\Omega$ and increases $Q$, and positive constant $H$ does not give constant $\Omega$. On the short $H=t$ cut $Y=N=1$ and $F>0$. At $\alpha=0$ one still needs the sign on $F$ on $Y>0$: $\beta=1$, flat $H=2+\tanh t$ gives $F<0$, $N>0$, $Y>0$. These distinctions survive the revised text and map.

**§3 geometry.** A nonzero constant $a\,dt/ds_a$ gives the two necessary affine integrals; an infinite time coordinate alone does not. Under $Y\le0$, $k<0$ gives a strictly decreasing rate. Toward the expanding past $a\to0$, $X\ge X(t_0)$ and eventually $\dot a^2\ge-k/2$, impossible. A nonzero value of nonincreasing flat $H$ makes one affine tail finite. The exponential patch indeed extends: $Z_0-Z_4=(e^{2ht}|\mathbf y|^2-h^{-2})/(Z_0+Z_4)$ gives the stated hyperboloid and induced metric. In the full closed case a length $>\pi$ permits a spherical shortcut. The derivative of $v/\cos\eta$ with respect to $T$ is $v'\cos\eta+v\sin\eta$, nondecreasing. On a shorter strip the two subsequences with $v\to0$ contradict convexity; on the full strip a nonzero slope bounds $v$ below at one end, contradicting infinite cosmic time. No shortcut inference from an arbitrary spatial cut.

**§3.1 endpoint proof / R19v3M2.** Global NEC, whole axis, both tails and absolute integrability are explicit. At zero couplings $a=\cosh t$ defeats omission of NEC. In the affine equation for $Hx$, the force $x^2\dot H$ is integrable. Subtract its bounded primitive: the difference has derivative $-(Hx)^2$ and, if tending to $-\infty$, eventually derivative no greater than minus a quarter its square. This is impossible on the whole future tail; the finite limit yields $Hx\in L^2(d\ell)$ with a limit, hence zero. Reflect for the past. Fix a negative upper bound on $\Omega$ *before* translating far enough to absorb the cubic. The double integral uses $\int_y^\infty(t-y)(t+L_0)^{-5}dt=(y+L_0)^{-3}/12$, giving $1/3$ after the $x^{3/2}$ substitution. The square expansion supplies $4I_L/3-2x(0)^3/(3L_0^4)$. Bounded $\dot x$ gives linear growth, vanishing upper boundaries and $x^2/(t+L_0)=O(x)$ uniformly for $L_0\ge1$. Integrate by parts **before** removing the cutoff, then use $C_0x\le x^3/6+C_1$ for fixed constants. The surviving positive $\delta/(12L_0^3)$ cannot be $O(L_0^{-4})$. The [bounded-rate alternative](frw-anec-classification.md#L343) instead bounds translated averages of the unweighted numerator; it is not part of the comparator.

**§3.2.** Whole-axis Riccati comparison gives $3|\beta|H^2\le A$ and $12|\alpha|H^2\le A$ when the respective coefficient is nonzero, hence $F\ge1-A$; the $9/11$ tests overlap. If $\alpha<0$, $\dot\Psi=N-6\alpha\dot H^2\ge0$ and bounded moving averages bound $\Psi$ from both sides. Finite $\int\dot H^2$ forces uniform convergence on unit translates along any convergent cluster sequence; both limiting averages equal the respective $P_H(h_c)$. A positive future limit forces all future cluster values strictly negative, hence a finite affine tail; use reflection for the other sign. At zero $\alpha$ the finite polynomial root set suffices, including the origin separately. For $\alpha>0,\beta\le0$, $A<3$ gives $F\ge f>0$.

With both coefficients positive I get $(af^2V_0)^{\displaystyle\cdot}=-N+3H\dot f+4(1-r_0)\beta H^2\dot H$. This yields the stated matrix and determinant. At $K_0=1$ using $2\alpha T_0/\beta=T_0/2$ would be wrong in general; v4 uses the upper bound for positive $v_0$. On the two lines the determinant is concave in $h_0$. At zero the subtraction $6M_0(1-5/(8K_0))/(1+T_0-T_0/(2K_0))$ increases to $144/49$; at $K_0$ it costs $64/25$. At the junction the cubic below gives $25K_0^2\det\ge21/64$ since $587+768j\ge395$. Increasing $M_0$ lowers the intercept, keeping the join fixed and shrinking the upper polygon. Multiplication by at most $(513/512)^2$ gives slack $606549/419430400>0$. It persists for slightly larger $M_0$; this is the reason for an **open lower endpoint** of the infimum bracket. Bounded entries and $f$ bounded above and away from zero convert coercivity to $V_0'\le-\delta_0 V_0^2$ in affine time. At $189/95$ the determinant for exponent $s_m$ uses off-diagonal $s_m(2-r_mM_0h_0)/2-1$. The displayed two-jet obstruction checks even after filling the zero-speed direction by a small perturbation, since $\ddot H$ controls $\dot f$ and $\dddot H$ controls $N$. Failure is pointwise and multiplier-specific, **not** an existence result.

The two flat powers satisfy $D=-3h^2g$ and $-2g/3$ respectively; the former has $F=0$ identically, defeating weak positivity. For the non-power profile, $g_b>0$ inside and simple zeros of $g_b(H^2)$ at $\pm1$ give infinite flow time, $a\ge1$ and $\int\dot H\,dt=2$. I get $r_b'=-3w_b$ and the Bernstein signs below. The concave scalar product has $P_b''<-1/10$; completing the tangent parabola at $0.87$ costs at most $5(P_b')^2$, not an extrapolation from a sample. Thus $(4617/2339,2.493)$ survives. The limit of $2P_{b,0}$ is $4.486$, so positive $a^{-4}$ transfer eventually overwhelms the null sum. No unique power coefficient pair or general optimum follows.

## 4. Witnesses, domains, stress tests and scheme

**§§4.1, 5.1 / R19d, M2, P2–3.** The parameter ratio varies strictly along each positive-$u_*$ segment. The five slopes of $b_*$ against $u_*$ are $464/409,433/356,516/521,1595/1346,29/22$. Do not interpolate in a rectangle. The five exact durations and center minima below verify $L<\pi$, $C\Xi(0)>27/5$ on the first three and $>5$ on the last two; $123075/23716<27/5$ excludes transferring the original floor. Regularity follows from positive $q$, bounded hyperbolic jets and exponential growth. The terms $vu,v^2T,r,B$ vanish at the ends; integration gives $\int Y=\int W^2>0$ and $\int FY=-\int N/2<0$, so $Y$ changes sign. Integrating (6) and using $\int Y^2\ge(\int W^2)^2/L$ gives exactly (7), excess at least $3|\alpha||\mathcal I|/L$. Bounded $Y$ on finite conformal length controls absolute integrability.

| Paired profile; same absolute products for the wall | $\inf F$ | $A$ | $D_1,D_2$ | Additional bounds |
|---|---|---|---|---|
| Original | $[.0065,.04)$ | $(1.8,2.1]$ | $>.24,>.15$ | $1.06<\sup 2\beta X\le1.20$, $\sup\lvert\alpha R\rvert\le.77$ |
| Widening | $[.01,.09)$ | $(2,2.3]$ | $>.30,>.37$ | $1.22<\sup 2\beta X\le1.30$, $\sup\lvert\alpha R\rvert\le1.20$ |
| Flat zero-floor power | 0 | 3 | $4/(3\sqrt3),2$ | $Y>0$ |
| Flat $2/3$ power | $-8/9$ | $8/3$ | $4/(3\sqrt6),1$ | $Y>0$ |
| Flat non-power | $-241/320$ | $(2.4929,2.493)$ | $D_1^2>.34,\ D_2\ge1.2138885$ | Minimum of $F$ on the closed parameter interval, a time infimum |

The strict opposite endpoints in the first two rows are rational point tests, not extremum fits. $D_j$ uses proper time or wall **distance**. Replacing $\sqrt{|\alpha|}$ by $\sqrt{|\beta|}$ makes variation larger in those rows. None passes the joint diagnostic. The $H=t$ cut gives $A=9/4$, $\inf F=1/4$, constant $Y$; $H=-t^3$ has unbounded amplitudes and undefined relative norm, despite $\inf F=1$. Zero-coefficient controls give no derivative scale. Minkowski passes, and the exponential, closed cosine and Einstein static comparisons can pass at sufficiently small curvature: respectively $A=0$, $h^2\max(12|\alpha|,3|\beta|)$ for both de Sitter forms, and $a^{-2}\max(6|\alpha|,2|\beta|)$, all with zero variation. Their $F$ values are $1,1-Ch^2,1-2(\alpha+\beta)/a^2$. None supplies a negative line.

**§4.2 / M3, P4.** Hemisphere separation on the chosen circle is true round distance $\Delta\eta<\pi$; an absolutely continuous timelike competitor has strictly shorter spatial length, a contradiction even on the entire sphere. Other rays reach the omitted equator in arbitrarily short finite affine intervals and diamonds can approach it. The conformal map has positive denominator on the hemisphere; no single global pullback is needed on the extension. Compact slices and the speed bound make the extended slices Cauchy. The conserved spatial norm and positive lower bound for $a$ bound both speeds for **all** affine types; finite-end position and tangent lie in a compact set. The three full flat bounces use bounded Euclidean displacement instead. Completeness excludes proper connected smooth isometric extensions of the same dimension by a local connecting geodesic, not low-regularity extensions.

The mirror sector line has $d\ell=(b/y)^2d\tau=b\,ds$, whereas the different $s=0,\tau=y$ ray reaches $y=\infty$ in finite affine length. Escape to $y=0$ spoils diamonds, not the same cut. On the AdS cover the designated lifted line has $T_g=\eta,\zeta=0$, and again every segment realizes spherical distance. $b^2\mathbf p'$ is parallel in the fiber; the signed squared norm $J_m$ gives the **plus** sign $Z''=J_m Z$ from $Z\cdot Z=-1$. Bounded base velocity and bounded $b^{-2}$ continue the lifted geodesic at any finite parameter end. Thus smooth inextendibility applies to this extension too; fixed-$s$ diamonds of central duration $>\pi$ still escape. Neither chart is complete just because the test line is.

**§5.2, R19v3M3/P2.** My global results in NEC/WEC/DEC/SEC order (0 = fails somewhere, ? = depends on solution or unknown). Put $V_g(d)=(1,[d\ge0],[d\ge0],[d\le0])$ and $d_s=(\alpha+\beta)/a^2$.

| Geometry | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Minkowski | 1111 | 1111 | 1111 |
| Both de Sitter descriptions | 1110 | $V_g(1-\beta h^2)$ | $V_g(\beta)$ |
| Einstein static | 1111 | $([2d_s\le1],[2d_s\le1],[2d_s\le1],[d_s\le0])$ | four $[d_s\ge0]$ |
| Five closed rows, both flat powers and flat non-power | 0000 | 1110 | 0000 |
| Five mirrors | 0000 | 1001 | 0000 |
| Zero-coupling $\cosh t$, $H=2+\sin t$ | 0000 | 0000 | 1111 |
| $H=t$ cut | 0000 | 1101 | 0000 |
| $H=-t^3$ | 1100 | 0000 | 0000 |
| Smooth global FRW under I | 11?? | ???? | ???? |

The static residual has $a^2(\rho,p)=(3-3d_s,-1-d_s)$; its SEC sum is $-6d_s/a^2$. Under I, exclusion of $k<0$ gives $3X\ge0$ and thus WEC. The cubic control fails total DEC near zero and SEC at large times, residual NEC at zero and model NEC at one; Minkowski witnesses the alternatives. On the cut $N=1$, $\rho=3/4-3t^2/2$, so DEC fails toward the ends but SEC holds. Wherever total null contraction is negative, residual NEC gives $T^Q_{ll}\le G_{ll}<0$, a **contraction**, not norm, comparison. The polynomial tests give $\widehat\rho\ge1.9$, $2\widehat\rho-\widehat N\ge3$, $\widehat N/e\ge10^{-6}$ and $p\le0$. No dimensionful universal floor. The closed limiting density is positive and $N\to0$; the mirror density is $p$ with pressures $(\rho,-p,-p)$, SEC sum $\rho-p$. The flat non-power has $r_b\ge g_bw_b$ and positive limiting density. Unspecified quantum states remain **????**, not the prescribed tensor.

For the five rows $d\phi/dz=\sqrt{\widehat N/e}\ge10^{-3}$ extends periodically and analytically in $z$, so the primitive is an invertible **nonperiodic** field coordinate. The same reasoning uses $d\phi/dz_b=\sqrt{2w_b/P_{b,0}}$ on the flat non-power. Conservation yields the field equation dividing only at finite normal coordinate. Reversing the potential for the wall gives $D_{ss}=\rho$, $D_{ij}=-p g_{ij}$. These are separate canonical realizations of the residual; $\Phi=\phi/\sqrt{8\pi G_{\rm N}}$, $V_{\rm phys}=V/(8\pi G_{\rm N})$. No preassigned matter theory or state for $T^Q$.

**§5.3 (8)–(15), R19v3M1/P1/P4.** With compactly supported inverse variations the $R^2$ integrand contributes $2RR_{ab}-g_{ab}R^2/2+2(g_{ab}\Box-\nabla_a\nabla_b)R=-H^{(1)}_{ab}$. Hence the **full** Lorentzian matter addition $\kappa I_2$ gives $2\kappa H^{(1)}$ physically and $\Delta\alpha=-96\pi G_{\rm N}\kappa$ after multiplying by $8\pi G_{\rm N}$. Weyl variation independently gives $-12\kappa\Box R$; on $a=t^2$ at 1, $R=36/t^2$ and $\Box R=216$, so the physical trace per $\kappa$ is **−2592**, not v3's −1296. Traces of the two curvature tensors are $-6\Box R,E_4/2$. The physical pair before finite shift is $8\pi G_{\rm N}(d_E,2a_E)$, in $\hbar=c_{\rm light}=1$ length-squared units. For real scalars, Majoranas and vectors this is
$$
\frac{\ell_P^2}{360\pi}(n_s+3n_M+\nu_v n_v,\ n_s+11n_M/2+62n_v),\quad \nu_v=-18\text{ or }12,\quad \ell_P^2=G_{\rm N}.
$$
A single scalar gives equal positive coefficients; no such nonempty list gives negative Euler coefficient. For $m_c$ copies containing one vector each, emulating $+12\to-18$ needs $\kappa=m_c/(1152\pi^2)$, distinct from compensating a subtraction change to keep the law fixed. $(12,0,1)$ gives $(-6,74)$ vs $(24,74)$, $(8,0,1)$ gives $(-10,70)$ vs $(20,70)$. Substituting $37/3$ on the first segment and 7 on the fourth gives the two Planck outputs below; at least 114 and 130 copies **just for central scalar curvature** below unity. At fixed shape $A,D_j,F$ do not improve. As a further scale check, the non-power and $2/3$ flat witnesses require $\beta/\alpha=9/4$, matched by one vector plus 82 scalars at $-18$ or 28 at $+12$ (first numerators 64 or 40). Thus per copy the non-power limiting $H^2\ell_P^2$ is $297\pi/256$ or $297\pi/160$. The zero-$\beta$ power is not an unshifted nonempty free-field list. This is coefficient matching, not state construction, stability or order reduction.

The [14] closed conformal vacuum comparison works at the tensor level with its reversed third tensor and separate classical radiation. Einstein static $Y=-X$ gives vector density numbers $3(62-18)=132$, $3(62+12)=222$ in the quoted units. Shifting both vacuum and local tensor leaves the difference unchanged, not a usable 90-unit radiation budget. For fixed trace, conservation gives $C_r/a^4$, shifting $N$ by $-4C_r/(3a^4)$. Thus (13) is exact; for nonnegative transfers $p_r\le0$ makes residual NEC equivalent to DEC in these five recipes. At or below threshold residual **1110**, total and changed model **0000**; above, residual **0000**, total unchanged (no general changed-model conclusion from that comparison). Positive radiation itself gives **1111**. A cosine and both zero-sum powers lose residual NEC immediately; so does the flat non-power on its tails. The small-transfer bound works since $(4/3)10^{-7}(1001/615)^4<10^{-6}$, and $0.005$ fails at all paired bounces and hence between them.

I get all ten floors in (15). The pointwise fraction is affine in **beta-weight** $w_r$, not generally the original coupling weight. The minimum over time need not be affine. At $K=760$, $w_r=7381/10000$ I check the strict lower test and opposite upper probes, decreasing at zero and increasing at $2113/20000$, enclosing the interpolated maximum in $(8875,8876)$ ppm. The other rows' upper probes cover both endpoints. The two absolute intervals $(804467,804468)$ and $(2853624,2853625)$ for the extrema of $10^9\sigma^2 C_*$ pass; the attachment's **last column is the floor of a center-only ceiling**, not these extrema. The tail quotient diverges because $\widehat N/e$ stays positive. No optimization over all geometries.

## 5. Primary texts actually opened

Numbering matches §5.4. I read the indicated passages, not just abstracts. These comparisons are not alternative premises for the scalar theorems.

- **[1] [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2)** (1.1), Thm 1.6(i) **and next paragraph** p. 4, (4.5), Lemma 4.2(2) (4.7), proof p. 20 before (5.4); **[2] [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1)** (25)–(27) and intervening null contraction. At synthetic 5 in four dimensions $\psi=-\log f$ gives $\mathrm{Ric}^5_\psi(l,l)=D_{ll}/f$ for $\beta=0$, adding $2\beta XR_{ll}/f$ otherwise. The printed [1] theorem omits weighted completeness here, yet the proof uses it and the following paragraph contemplates removing it. Positivity alone does not prove both $\int f\,d\ell$ tails infinite. No allegation the theorem is false. In the smooth full flat model one two-sided complete geodesic gives the common affine tails and straight achronal lines. Under global $f>0,N\ge0$, $\beta=0$, the [2]-style corrected expansion obeys $Z_f'=-N/(a^2 f)-\theta^2/2-v_f^2\le-Z_f^2/3$ by $(\theta-2v_f)^2/2\ge0$; reciprocal comparison works on the ordinary affine axis. This resolves **R19b/M1/P1** independently of the citation tension, not from (3).
- **[3] [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2)** (2.6), Thm 1 (3.4)–(3.5): $C^2$ flat/open complete spatial slices, null completeness both ways, total integral with boundary term and joint lower limit distinguished from independent ends. **[4] [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4#page=11)** §VI Thm 1(i)–(ii): Bianchi I, complete generator and geometric null convergence on it and in some unit direction in the momentum kernel at each time. Flat isotropy supplies both signs only after I.
- **[5] [Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094v3)** §5.2 Fig. 6: square de Sitter versus tall diagrams. **[6] [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021v2)** Cor. 1: null completeness, geometric NEC, genericity, global hyperbolicity and compact Cauchy surface; de Sitter fails genericity. **[7] [Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131v1)** Thm 1.2: four-dimensional globally hyperbolic asymptotically de Sitter vacuum, positive cosmological constant, line between conformal infinities, **open subset** containing a Cauchy surface. **[8] [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1)** Thm 1: geodesically complete connected zero-null-curvature base, bounded $C^2$ logarithm and rescaled NCC, not residual NEC. This resolves **R19c** at the comparison level.
- **[9] [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2)** (4) and next paragraph: curvature and potential flip in Einstein–scalar theory. **[10] [Pujolàs](https://arxiv.org/pdf/0809.0005v2)** (10), (21)–(22), (24)–(25), footnote 6: interval-dependent Casimir term on AdS slicing, no finite $R^2$ addition. **[11] [Nakayama](https://arxiv.org/pdf/1211.4628v1)** p. 4 counterterm discussion, (16)–(18): derivative sector removed for the spatial flow. No wall state transfer, no claim of a published error in (15).
- **[12] [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3)** (3.2), (3.4)–(3.9) and following paragraph: state separation, $-a_EE_4+d_E\Box R$ in conformal flatness, Majorana counts and finite freedom. **[13] [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4)** (2.6)–(2.11), (2.13)–(2.16) and following paragraph: Dirac counts, both vector prescriptions, Euclidean parameter not $\kappa$, vacuum constant $\alpha_{\rm HHR}/2$ in their notation. **[14] [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1)** (2.13a,b), (3.2a–d), (4.1)–(4.3): minus variational derivative, not the stress factor, same first and opposite third tensors, $+12$, conformal vacuum plus radiation, classical substitution in M1. No massive-field approximation imported.
- **[15] [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1)** (2.10)–(2.13), (3.6)–(3.15): perturbatively expandable branch, radiation and $\Lambda$, explicit division by nonzero $\dot a$ at (3.8). Expanding (3.12) with (3.13) gives $2\dot a_0\dot a_1=-a_1/(2a_0^3)-\tilde\alpha_3/a_0^6$, opposite final sign to printed (3.14). Not relied on. [Journal](https://doi.org/10.1103/PhysRevD.47.1339) unchecked, APS/Harvest 401. **[16] [Graham–Olum](https://arxiv.org/pdf/0705.3193v2)** Condition 1 and discussion: self-consistent semiclassical solutions well below Planck curvature, not arbitrary splits. **[17] [Santos et al.](https://arxiv.org/pdf/0708.0411v2)** (6)–(8), (15a): metric Jordan-frame Hessian, separate signs, opposite displayed flat scalar sign. At $\beta=0$ the trace mass parameter $-1/\alpha$ holds with trace source fixed, not a coupled spectrum. Deleting $\alpha$ on the same five profiles gives negative central $F$, not order reduction.
- **[18] [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11)** p. 3730 §§V–VI: genuinely small corrections versus exact higher derivatives, vacuum argument qualified with matter. **[19] [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6)** pp. 3313–14 (18)–(24), (26)–(29): constrained linearized flat vacuum through first order, not stability of these curved histories. **[20] [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2)** pp. 1954–55 (1)–(10), [pp. 1957–58](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=5) (30)–(38). At the level of **(9)**, $U=\ddot a/a+X$ gives the first bracket $2H\dot U-YU$ and the last $X^2$. Thus $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$ there. His exact truncated (10) gives $h^2=1/\beta$ at zero $\Lambda$, whereas (35)–(38) give $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ at first order without matter. Do not turn this component match into a term-by-term variation dictionary or apply it to reconstructed matter.
- **S11a unchecked apart from M2.** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) returned 401 for main texts via APS and Harvest; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) publisher route inaccessible (PDF 403). No priority or sign inference from metadata.

## 6. R19e / R1 / S12b — exported statements and limits

I fetched the [public recursive pin](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/224102343a2c39b59572ab8c65d300fd08bbb081?recursive=1) without credentials (`truncated:false`). All **99** selected public blob IDs match the local bytes and the source checkout. I independently fetched the public [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) and [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean). SHA-256 input maps and `SHA256SUMS` match for all eight projects. Each theorem type occurs in its Main modulo whitespace; all listed accepted exit-zero entries bind the displayed files. Prefixes below are SHA-256.

| Export | Challenge / Main | Plain / paranoid |
|---|---|---|
| [A09b](../proofs/anec-frw-rigidity-kernels/Challenge.lean) | `7073ea57295c` / `163415add80a` | 150 / 152 |
| [A08a amplitude](../proofs/anec-small-curvature/Challenge.lean#L291) | `3d5bbc73cff9` / `f66adb512774` | 79 / 91 |
| [A08a coupling](../proofs/anec-effective-coupling/Challenge.lean#L270) | `1407629e2791` / `c8a4109196d2` | 57 / 58, 60 |
| [A07d](../proofs/anec-m2-gh-6/Challenge.lean#L49) | `33f2db47a6c6` / `42e3159deaa4` | 146 / 148 |
| [A07j](../proofs/anec-m2-gh-7/Challenge.lean#L62) | `2df5523797ad` / `d695ff73807c` | 160 / 167 |
| [A03 closed](../proofs/anec-effective-coupling-wide/Challenge.lean#L274) | `27848f7b387b` / `8afe4e9689c0` | 120 / 121 |
| [A03 wall](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273) | `94eebbe78717` / `b9125fd73d71` | 123 / 128 |
| [A03f combined](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274) | `0af3d1e8e98b` / `4f6b9ac3bd18` | 155 / 161 |

- Exact UTF-8 fence including final LF and Challenge hash `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`, [Main](../proofs/anec-frw-rigidity-kernels/src/Main.lean) `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. Definitions 10–29 match. Lines 39–61 use whole-real-line `HasDerivAt`, separate pointwise implications in I, independent real jets, identities before signs and conditional `Antitone` and equality-to-zero-time **value** in II. Proof anchors 73, 428, 478, 578. No tensor, geometry, affine or endpoint assumptions; the specification's `sorry` is not the submitted theorem. [Receipts](../proofs/anec-frw-rigidity-kernels/receipts.json) give UTC finishes 06:14:28 and 06:16:59 on 2026-12-12. Public [target](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/Challenge.lean&sha=224102343a2c39b59572ab8c65d300fd08bbb081) and [solution](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/src/Main.lean&sha=224102343a2c39b59572ab8c65d300fd08bbb081) histories through the pin start **together** at `8c403a4e258fbed3b7d139e198120925b7c16d23`, 09:11:40 UTC. They do not authenticate creation 06:13:09 → proved 187 at 06:13:37.
- A08a clauses 2 and 4 respectively require the whole flat chart law and equation and a complete nonzero null geodesic, not achronality/integrability for staticity. A07d 49–72 and A07j 62–95 have interior jets and two limits. Clause 5 of A07j requires **strict** product and both bounds, not the equality or irregular-end arguments here.
- A03/A03f definitions 22–64, 103–134, 158–237, 246–262 are identical in the checked ranges: curvature sign, timelike coordinate gradient, all-component equality, smooth conserved symmetric split, single positive conformal pullback with no global properness requirement, pointwise Schouten remainder, real affine domain with nowhere-zero null velocity, absolutely continuous a.e.-timelike competitors and integrability of the **total** contraction. Three closed and two wall negations, not a root for the extension, DEC or scalar potential. Original Mains 6520/7177/7821 and 6552/7209/7853 give the three polynomials and profiles; paired forms 8419/8485/8551 and 8422/8496/8570 agree. For A03f, [Pa](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2PaLayer.lean#L14) and [Pb](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2PbLayer.lean#L14) at 14,46, [Main](../proofs/anec-effective-coupling-wide2/src/Main.lean) 285/352/425/492 and paired forms 298/366/438/506 agree. I traced 27 imported lemma modules. The 603-line split Main and [receipts](../proofs/anec-effective-coupling-wide2/receipts.json) do not supply the missing successful submission trail or prove failed monolithic attempt 177.
- All eight have `leanprover/lean4:v4.35.0`, both implicit options false, identical nine resolved package arrays, `Challenge` → `Main`, nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. [A09b comparator](../proofs/anec-frw-rigidity-kernels/comparator.json) `23d57e9e96167206f0a2ce756c89ae8e5b25509e99929775ed6ffbd1223f84f4` names `FRWRigid.frw_rigidity_kernels`. Plain lists nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. [Manifest](../proofs/anec-frw-rigidity-kernels/lake-manifest.json) `8c1a327b2c9e481ba0f12d6b11e79a7aa10194e6f454ffe7adfed56c6610aed3`: Mathlib input tag `v4.35.0`, [Lake request](../proofs/anec-frw-rigidity-kernels/lakefile.toml), resolved revision and recorded export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. Remaining resolved prefixes: plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. Preserve the stale-manifest warning and lock; no re-resolution. [Replay notes](../proofs.md) are not replay. Historical checker builds, dependencies at run time, raw logs, full ordered pre-export trail and clean independent replay are missing or unchecked: **internal-only, not publicly replayable as history**. No proof jobs run.

## 7. Remaining dispositions for this digest only

| Request | Disposition |
|---|---|
| R19a, a.1; R19b, M1/P1; R19c; R19d | Addressed: §§2–5 above. Conditional versus global, no weighted import, geometric hypotheses and both distinct center bounds. |
| R19M2/P2/P3; R19M3/P4 | Paired bounds, derivative tests, DEC/SEC, realization and distinct domain cuts checked analytically. No assertion of controlled quantum matter. |
| R19v3M1/P1, M2, M3/P2, M4/P3, P4 | Action and trace corrected; global premises and existential map restored, regular hypotheses and endpoints qualified; total WEC corrected. Abstract now has three projects, both numerical regimes, reversed coefficients and proper distance. Numbered formulas, comparisons at use, potentials, state sensitivity, fixed-source mass and both scale examples present. Minor v4 items in §1. |
| R19e/R1; R19f/R8; S12a–c | Partial public input/receipt check, no clean replay. This is one correctness role with attached calculation. Require a separate matching physics report, individual resolution of all holds and independent human QFT-on-curved-spacetime review. |
| R2–6 | R2 dictionary/units now pass; R3 no simultaneous small/slow negative examples here, no general exclusion. R4 actual chart cuts and R6 round extension checked separately, not clearance of other witnesses. R5 residual terminology and three-tensor tests pass. |
| R7, R9, S10a–e | Supporting scalar proof; keep the flat-first six-condition synthesis in [R23](frw-anec-classification.md) (`3ad5d4b8`), not a second publication. Physical scales, residual versus realized matter, open coefficient cells and non-propulsion framing explicit. No pipeline claim. Keep P05 separate. S10d/e subject to M1/M4. S10.1–10 map respectively to R3, R7, R9, R1, S12, R2, R5, S10e, S11 and S10c. |
| R12a–e, R12M1/M1.1, P1/P2; S03a–e, e.1 | Tensor, trace, mixed eigenvalue conversion, rank argument, spatial correspondence and Casimir comparison checked; matter realization and vacuum convention distinct. Mirror justified here by causal/SEC contrast, appendix reasonable for synthesis. S03.1–4 floors, maxima bounds, pressure/density and two schemes checked. S03.5–6 mirror/Schouten addressed. S03.7: five exact polynomial minima checked, **not** recovery of search or all sharper cleared minima. V4 properly limits that claim. Replay R12e open. [A03](positive-coupling.md) `b53ff746`. |
| R14a–c, a.1, M1–2, M2.1–2, P1–2; S08a–e | Full flat chart, two affine ends, excluded de Sitter patch and overlap explicit. $9/11$ chart versus $9/7$, $144/73$, $4617/2339$ analytical, $189/95$ method only. No sharpness; [nonunique power coefficients](../../logs/042-hourly-findings-posts-38723926.md#L85) not contradicted. R14v3M1–2/P1–3 corrections apply as above; [mixtures](../../logs/042-hourly-findings-posts-38723926.md#L87) are not states. Negative-corner uncontrolled ends remain open. A02 drops homogeneity, A03 flatness and smallness; numbered references present, S08.6 still S11a. [A08a](flat-frw-rigidity.md) `6115e189`. |
| R16a–f, P1–3 | Actual records not board claims; separate strip, two limits, global maximum, equality, shifted comparison, state, scale and fixed-source caveats checked. No transfer of dedicated [closed draft](closed-frw-rigidity.md) `6d64882e` asymptote, shifted SEC, or other R16v3 claims to v4. |
| R10/S01a–d | [A01](anomaly-classification.md#L574) `b2d70111` gives $\lvert\beta R\rvert=9(3+\xi)/2$ at zero $\alpha$ on its curved branch, hence 18 is a supremum, not attained. No static-throat/cover inference; no Nakayama error allegation. Null comparison only. [Root](../proofs/anec-m2-iff/Challenge.lean) 67/71 gives the unrestricted NEC biconditional. |
| R11/S02a–d, d.1 | [A02](small-curvature.md#L473) `e71d079a`: proper open image, not proper map; coordinate width about .0112 centrally, complete sheet $u=0,x<\log2$. At its exterior $C=0$ test the cubic (in A02 notation, not the amplitude) $2A^3-12A^2+15A-6$ decreases from $-1$ on $[1,2]$, giving negative residual on the stated small-$\omega$ null directions. This is a particular extension, not a universal no-go. No massive-field, pulse optimization or sign-boundary claim transferred. [Root](../proofs/anec-wgh-full/Challenge.lean) 139/140 is amplitude and Cauchy chart, not slow variation; M1. |
| R13/S04a–d | [A04](open-vacuum-bounce.md#L424) `6b332b04`: tuned $\Lambda=-3\beta/\alpha^2$, $\lvert\alpha R(0)\rvert=6$ already defeats the joint test. [All-negative root](../proofs/anec-m2gh-u3-all/Challenge.lean) 141/142 existential in $\Lambda$, not the restricted earlier root or an arbitrary-$\Lambda$ theorem. No A15, stability, Taylor, completeness upgrade or sibling heading/citation clearance. For these three comparison roots I checked public blobs, proposition in Main and accepted digest bindings, not separate proof replay. |
| R15/S05a–d, c.1; R17–18 | No stationary radial calculation, angular/trace claim, signed extra $R^2$ obstruction, density, axis or mode result imported. The action shift is not S05c. The separate jet and endpoint papers are not premises. No sibling disposition changes. |
| S11a, a.1, b, b.1–3 | Primary comparison record in §§1,5. Erratum and Simon originals accessible. Main historical texts and published Parker–Simon sign comparison held. |

## 8. Independent runnable calculation and output

Executed in isolated Python eval, standard library only, assertions enabled. Equivalent command: `python3 -` with this entire block on stdin. I wrote the calculation, using the manuscript's numerical inputs and definitions, **not executing project scripts or old report code**. No symbolic or numeric check is Lean.

`P` stores ascending coefficients. `bern` gives the degree-factorial-scaled Bernstein coefficients. Subdivision uses exact de Casteljau sums with a common power of two; acceptance on a parent implies acceptance on all finer cells. The flat polynomial variable is $y_b$; in the paired loop it is $\xi$. With $d=Kq$, $H/\sigma=\tanh(\sigma t)h/d$; hats on $X,Y,U$ have denominator $d^2$. `J` differentiates a numerator over $d^n$ with the signed hyperbolic tangent factored out and denominator $d^{n+1}$. `S=200000` clears paired couplings. `rho,N` have denominator $Sd^4$, `ne` cancels $e$ exactly, `gamma/Z` is the pointwise ceiling on $\sigma^2 C_r$. Testing strict signs on affine lower inequalities and using fixed rational upper probes is what covers the interpolants. The five output lines give $K,L/\pi$, largest Bernstein coefficient of $q'$, $q(1)$, smallest center $C\Xi$, two verified ppm floors and two center ceilings rounded **down** in billionths. Flat extrema printed as floats only after exact polynomial tests; Planck values rounded.

For the tensor loop absorb the instantaneous $a^{-2}$ into $k$ and take independent jets $H,\dot H,\dot U,\ddot U$. The entries after clearing constants have separate degrees at most $(4,2,2,1,1)$ in these jets and $k$ in loop order, and the loop compares the three coupling coefficients. For the calibration loop multiply out the removable division by $v$; degrees in $v,u,T,Y,r',s_H$ are at most $(4,4,4,2,1,2)$, affine in $a_H,C$. The junction after clearing $K_0^2$ is cubic and the method identity at most quadratic in each of $s_m,j_m$. Thus the grids there are polynomial identity checks, not a representative set of solutions.

```python
from fractions import Fraction as R
from math import factorial as fac, comb
class P(tuple):
 def __new__(cls,c):
  a=list(c) if isinstance(c,(list,tuple)) else [c]
  while len(a)>1 and not a[-1]: a.pop()
  return tuple.__new__(cls,a or [0])
 def __add__(s,t):
  t=P(t); a=[0]*max(len(s),len(t))
  for u in (s,t):
   for i,z in enumerate(u): a[i]+=z
  return P(a)
 __radd__=__add__
 def __neg__(s):return P([-v for v in s])
 def __sub__(s,t):return s+-t
 def __rsub__(s,t):return -s+t
 def __mul__(s,t):
  t=P(t); a=[0]*(len(s)+len(t)-1)
  for i,z in enumerate(s):
   for j,v in enumerate(t):a[i+j]+=z*v
  return P(a)
 __rmul__=__mul__
 def __pow__(s,n):return P(1) if not n else s*(s**(n-1))
 def d(s):return P([i*z for i,z in enumerate(s) if i])
 def __call__(s,t):
  v=0
  for z in s[::-1]:v=v*t+z
  return v
 def bern(s):
  n=len(s)-1
  return [sum(s[i]*(fac(k)*fac(n-i)//fac(k-i)) for i in range(k+1)) for k in range(n+1)]
 def check(s,depth=0,strict=True):
  def visit(b,d):
   if min(b)>0 or (not strict and min(b)==0):return True
   if not d:return False
   l=[];r=[];j=len(b)-1
   while b:
    l.append(b[0]*2**j);r.append(b[-1]*2**j);j-=1
    b=[a+c for a,c in zip(b,b[1:])]
   return visit(l,d-1) and visit(r[::-1],d-1)
  assert visit(s.bern(),depth)
x=P([0,1]); e=1-x
A=R(33,160);B=R(297,640)
g=e*P([1790,146,103,63,66,75])*R(1,1000);j=g.d();m=g(0)
F=1-2*A*(g+2*x)-2*B*x
w=-1+2*B*x+A*(6*g+6*x*j+2*g*j+4*x*(j*j+g*j.d()))
r=3*(x-B*x*x+A*(g*g-6*x*g-4*x*g*j)); L=6*A*(g+2*x)
assert r.d()+3*w==P(0)
for p in [r-R(3,2),r-g*w,-j-1,j+3,-F.d(),-L.d().d()-R(1,10)]:p.check()
(w-R(1,1000)).check(2)
t=R(87,100); t1=R(1,4)
print('flat',float(L(t)),float(L(t)+5*L.d()(t)**2),float(3*B*m),float(3*B),F(1),float(A*(g(t1)*j(t1)/m)**2),float(-2*A*m*j(0)))

S=200000
rows=[(680,[-820,485,-446,289,-129],20,2631,28,1813,4799,5092),
(760,[-558,223,-195,109,-57],28,2229,40,1517,8527,7070),
(821,[-388,101,-88,38,-24],40,1759,56,1238,8111,5996),
(616,[-1080,868,-980,1035,-1008,669,-235],14,3282,17,2609,3653,3627),
(615,[-1069,817,-890,898,-850,550,-194],17,2674,20,2212,5570,6018)]
for K,c,l,a,r,b,f0,f1 in rows:
 q=P([1000]+c);d=K*q;h=K*(q-2*e*q.d()); m=d*d
 wide=len(c)==7
 lo,hi,xlo,xhi,Rcap,amin,amax,d1,d2=(100,900,122,130,120,20,23,30,37) if wide else (65,400,106,120,77,18,21,24,15)
 length=sum(R(u*comb(2*i,i),4**i*K) for i,u in enumerate(q));assert length<1
 def J(p,n):return 2*e*(d*p.d()-n*d.d()*p)
 def J2(p):return e*d*J(p,2)+x*J(J(p,2),3)
 X=x*h*h+e*q**4; Y=e*(h*d-q**4)+x*J(h,1);U=Y+2*X
 n=3*(X+Y); t=3*X+Y; M=R(Y(0),m(0)); assert M>0
 assert J(X,2)==2*h*Y
 for p in [q-100,1001-q,M*m-Y,M*m+Y,U,n,t]:p.check(3,False)
 jmax=R(max(q.d().bern()),fac(len(q)-2));assert jmax<0
 Z=e*q**8;cent=[];pp=[];gams=[]
 for i,(u,B,F0) in enumerate([(2*a,l*a,f0),(2*b,r*b,f1)]):
  F=S*m+2*u*U-2*B*X
  rho=3*S*X*m-3*B*X*X-3*u*Y*U+6*u*x*h*J(U,2)
  N=-2*Y*F-2*u*(J2(U)-x*h*J(U,2))
  assert J(rho,4)+3*h*N==P(0)
  ne=P([sum(N[:j]) for j in range(1,len(N))]); assert ne*e==N
  for p in [10000*F-lo*S*m,xhi*S*m-200*B*X,Rcap*S*m-600*u*U,amax*S*m-10*B*n,amax*S*m-10*B*t,10**6*ne-S*m*m,10*rho-19*S*m*m,2*rho-N-3*S*m*m,rho-N]:p.check(3,False)
  z=R(27,100);y=R(4,25)
  assert 10000*F(z)<hi*S*m(z) and 200*B*X(z)>xlo*S*m(z)
  assert 10*B*n(0)>amin*S*m(0) and 2*B*X(0)>S*m(0)
  assert 10000*u*y*J(Y,2)(y)**2>S*(M*d1*d(y)**3)**2 and 100*u*abs(J2(Y)(0))>S*d2*M*m(0)**2
  cent.append(R(12*(B-2*u)*X(0),S*m(0)))
  gamma=R(3,4*S)*ne; ppm=R(S*10**6,B)*gamma;pp.append(ppm)
  gams.append(gamma);assert gamma(0)<R(4358,10**6)*Z(0)
  (ppm-F0*Z).check(7)
  v=R({760:117,821:83}.get(K,0),1024) if i==0 else 0
  assert ppm(v)<(F0+1)*Z(v)
  (10**9*gamma-804467*Z).check(3)
  z={760:R(2113,20000),821:R(203331,2500000)}.get(K,0)
  assert 10**9*gamma(z)<2853625*Z(z)
  if K==616:
   assert ppm(0)<3900*Z(0)
   if i: assert 10**9*gamma(0)<804468*Z(0)
  if K==821 and not i:(10**9*gamma-2853624*Z).check(12)
  if K!=760:
   z=R(83,1024) if K==821 else 0
   assert ppm(z)<8876*Z(z)
 if K==760:
  w=R(7381,10000);p=(1-w)*pp[0]+w*pp[1];z=R(2113,20000)
  assert 1/((1-w)*2/l+w*2/r)==R(1400000,77857)
  (p-8875*Z).check(7)
  assert pp[0](0)>pp[1](0) and pp[0](z)<pp[1](z)
  assert p(0)<8876*Z(0) and p(z)<8876*Z(z)
 print(K,length,jmax,q(1),min(cent),f0,f1,[int(10**9*g(0)/Z(0)) for g in gams])

from itertools import product
from math import pi
# a=1; k physical slice curvature before reversing normal, D=normal derivative of H.
for eps,H,D,k,dU,ddU in product((-1,1),range(5),range(3),range(3),range(2),range(2)):
 X=H*H+k;Y=D-k;U=Y+2*X
 K0=-eps*(D+H*H);Ks=-eps*(H*H+k)
 ln=3*K0;lt=K0+2*Ks;Rsc=ln+3*lt;tr2=ln**2+3*lt**2
 box=-6*(ddU+3*H*dU)
 assert Rsc==-6*eps*U and 2*Rsc**2-6*tr2==72*X*(X+Y)
 for i,(lam,hess) in enumerate([(ln,-6*ddU),(lt,-6*H*dU)]):
  H1=2*hess-2*box+Rsc**2//2-2*Rsc*lam
  H3=lam**2-2*Rsc*lam//3-tr2//2+Rsc**2//4
  # coefficients of 1, alpha, beta in eps D^a_a (no sum)
  assert (eps*(lam-Rsc//2),R(-H1,6),-H3)==(3*X+2*i*Y,3*Y*U-6*H*dU-i*(4*Y*U+2*(ddU-H*dU)),-3*X*X-4*i*X*Y)
for a,C,v,u,T,Y,rp,s in product([0,1],[0,1],range(1,6),range(5),range(5),[0,1,2],[0,1],[R(0),R(1,2),R(1)]):
 X=u*u+v*v;W=u+v*T;Xi=(u-v*T)**2+2*v*v*T*T+6*v*v
 du=-v-R(Y,v);dT=1+T*T;dW=du+u*T+v*dT
 N=-2*Y*(1-C*X+2*a*Y)-2*a*rp
 dB=-2*a*rp+2*(u*W+v*dW)-2*C*(R(u**4,3)+v*u*u*du+3*v*v*u*u+v**3*du+dT**2*v**4+4*u*v**3*(R(T**3,3)+T))
 assert dB==N+R(2,3)*(3-C*Xi)*W**2+4*a*Y**2
 Q=1-(2*C-2*a*s)*v*v-(2*C-2*a*s*(1-s))*v*v*T*T+(R(4*C,3)+4*a*s)*v*W*T-R(C,3)*W*W
 assert dB+4*a*s*(2*v*u*W*W*T+2*v*v*W*dW*T+v*v*W*W*dT)==N+2*W*W*Q+4*a*(Y-s*v*W*T)**2
print('both normals and calibrations OK')
for K in map(R,['0.625','0.75','0.875','1']):
 r=5/(8*K); j=K-R(7,8);M=R(64,25)
 det=3-(r*M*(2*K-1))**2-6*M*(1-r)*(2-2*K)
 assert 25*K*K*det==R(27,64)-3*j/4+(587+768*j)*j*j
for s,j in product([1,2,3],[0,1,2]):
 def delta(h,v):
  m=R(21,8); r=1-R(j,s); z=2-r*m*h
  return s*(z-3*m*(1-r)*v)-(s*z/2-1)**2
 assert 4096*delta(R(3,4),R(1,4))+472*delta(0,R(32,59))+(s+63*j-48)**2==8*(-7+20*(s-2)-59*(s-2)**2)
print('det slack',3-(3-R(21,1600))*R(513,512)**2)
for n,K,q1,u in [(12,680,-820,R(2044287,98150000)),(8,616,-1080,R(3282,100000))]:
 h=360*pi*u/(18-n)
 print('Planck',n,round(h,6),round(6*h*(1-2*q1/1000+(1000/K)**2),6))
```

Observed output (in block order):

```text
flat 2.4929631738502733 2.4929636716935337 2.492015625 1.3921875 -241/320 0.3410046434718836 1.2138885
680 174023/174080 -945/2 379 7893/1445 4799 5092 [1262863, 1292702]
760 194423/194560 -407 522 20061/3610 8527 7070 [4357038, 2145259]
821 52535/52544 -661/2 639 3799440/674041 8111 5996 [3610704, 2078594]
616 1261335/1261568 -1603/3 269 123075/23716 3653 3627 [839350, 804467]
615 628277/629760 -558 262 139048/25215 5570 6018 [1266223, 1331184]
both normals and calibrations OK
det slack 606549/419430400
Planck 12 3.926022 113.131369
Planck 8 3.711855 129.069015
```
