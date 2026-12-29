<!-- review: correctness 4b1eb3f2e1b7e12a2bb99ed30db3937895e37bff3bedd2096f7f3316ea5e9d4e -->
# Flat FRW rigidity v5 — independent correctness review

**Agent verdict: retain the theorem and strict bracket; revise the scope and references; hold submission.** FlatMathAudit, independent agent calculation, not peer review. I found no counterexample to either chart result, no failed numerical inequality in the new multiplier or scaling, and no reason to treat the analytical additions as comparator results. There is a further end argument, not in these bytes. Human specialist review in quantum field theory on curved spacetime is required before submission.

**Abstract.** With the specified unreduced law, no added radiation, smooth positive scale on the entire Euclidean flat chart, one two-sided complete affine null geodesic there and global residual NEC, the recorded alternatives are $c_*\le9/11$ or $\beta\ge0,F>0$. They force Minkowski space. Varying both real coefficients and all nonstatic profiles under the initial premises, I recover the analytical $117819/59273<c_{\rm flat}<8280723/3333461$. At the new scale $10^7/10000383$, .15 still has positive normalized NEC slack, $\inf F<-.77$ and second derivative ratio above $1.15$ even on the shorter length. No nonstatic example passes both $9/11$ and the two $0.1$ derivative cuts with the stated premises. The exponential misses an affine end; small and slow bounces with a negative radiation transfer change the law. **Outside v5:** I derive rigidity for $\alpha<0,\beta\le0$ without rate, integral or coupling bounds, and a separate fixed-speed comparison below $2.47974923113155$. Neither is a claim of global optimality, a state prescription or a stability result.

**Evidence lock.** SHA-256 of the [reviewed manuscript](flat-frw-rigidity.md) matched the marker above. I checked [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [28 Dec 17:00](../../logs/20261228T170002Z.md) `d8b415e2425b`, [29 Dec 04:00](../../logs/20261229T040002Z.md) `0551046fa15b`, the earlier objections and their calculations as text, not executable input. The separate [08:00 journal](../../logs/20261229T080002Z.md) through **Arithmetic certificate** matched `057246761c0ebda50e019e6ce4039060f4926a38461b6777cb350e3b04d8b936`. Later proposals relayed during review are distinguished below. Short hashes are SHA-256 prefixes. I did not consult the other new report.

| Notation here | Meaning |
|---|---|
| $G,T^Q,D$ | Total Einstein source, prescribed (1), residual $G-T^Q$ |
| $t,a,H,d,U,A,B,R$ | Cosmic time, scale factor, logarithmic rate, $\dot H$, $d+2H^2$, mixed Ricci entries $3(d+H^2),d+3H^2$, trace $6U$ |
| $\rho,p,N$ | Residual density, pressure, sum |
| $f,F,c_*,c,c_{\rm flat}$ | $1-\alpha R/3$, $f-2\beta H^2$, (4) supremum, budget, nonstatic infimum |
| $\ell,\theta,\sigma,m,Z,Q$ | Affine clock, $(\log a)_\ell,(\log f)_\ell$, cubic weight, expansion and form (9) |
| $\Psi,J,\Omega,b_9$ | (12) primitive, (13) numerator, $J/a^3$, $\beta+9\alpha$ |
| $b,T,M,K,r,s_m,\xi,\zeta,y,z_m,\Delta$ | Floor, ceiling transforms, capped ratio, correction fraction, exponent, normalized rate square, derivative, $b/f$, $rM$, determinant in §4.2 |
| $h,\tau,\nu,\delta_b,\widehat\alpha,\widehat\beta$ | Positive inverse time, $ht$, power, power excess, actual $\alpha h^2,\beta h^2$ |
| $L,E,\lambda,y_b,x,P,g,w,q$ | Reference pair, common scaling, $H/h$, $y_b^2$, polynomial, $(1-x)P$, $N/(2h^2g),\rho/h^2$ at the stated pair (the manuscript uses $r_b$ for the reference density) |
| $z_b,\phi,\mathcal V,D_j^{(\gamma)},D_j$ | Angle, canonical field and potential, §5.3 variation on coefficient $\gamma$ and on the largest length |
| $C_r,c_r,J_r,b_r,T_r,D_r$ | Absorbed radiation constant, $C_r/h^2$, $a^4(1-x)$, $(2-P)/(1-x)$, ceiling profile, critical polynomial in §4 below |
| $S_g,C_g,U_g,V_g,m_g$ | Twice $g+2x$, maximum of $S_g$, coefficient of $\widehat\alpha$ in $w$, $U_g+2xC_g/P(0)$, minimum of $V_g$ |
| $W,V,v_m,D_K,J_K$ | Unscaled numerator in §3 of v5, generalized expansion, $s_m(2-z_m\xi)$, $1+T-T/(2K)$, $K^2$ times join determinant |
| $X_p,m_p,d_r$ | $\tanh^2\tau$, largest absolute hatted coefficient, shifted half-power central NEC parameter |
| $Z_g,A_r,n_r$ | $g^2-6xg-4xgg'$, $(1-x)/J_r$, transferred null sum divided by $h^2$ |
| $a_-,b_-,\delta,\mu,s,u,v,n,\pi_s,\mathcal E,\mathcal R$ | $-\alpha,-\beta,1/(2a_-),2b_-/(3a_-)$ and the clock, rescalings, energy and ratio of §1 below; $\pi_s$ denotes a single rate |

## 1. New findings, separate from v5

### R14v5M1 / A08a.23 — the negative corner admits a stronger end argument

The caution at lines 307 and 650 is appropriate for the proof in v5. **New analytical claim for independent review:** for $\alpha=-a_-<0$, $\beta=-b_-\le0$ no extra assumption on $F,H$ or integrability is needed. Keep global $N\ge0$, both infinite affine tails and the smooth whole-axis law. This does not enlarge the Lean theorem.

By (12), $\dot\Psi=N+6a_-d^2$. Consider the future. If $\Psi$ has a finite limit, then $d\in L^2$ there. On an escaping unit interval $[t,t+1]$, $H=H(t)+o(1)$ uniformly. In a unit-mass smooth bump mean of (12), move derivatives of $H$ and $H^2$ onto the bump and subtract their values at $t$. These terms are $o(1+|H(t)|)$. If $|H(t)|\to\infty$ along a sequence, the mean of $P_H(H)=-2H-4b_-H^3/3$ diverges in magnitude, with fixed sign along a subsequence, impossible even for $b_-=0$. Thus $H$ is bounded on this end, and (12) gives a limit of $H$ as in the paper.

Suppose instead $\Psi\to+\infty$. Start late with $\Psi\ge1$ in fixed units. Introduce
$$
 ds=\Psi^{1/3}dt,\qquad u=H\Psi^{-1/3},\quad v=d\Psi^{-2/3},\quad n=N\Psi^{-4/3},\quad
 \pi_s=\partial_s\log\Psi=n+6a_-v^2 .
$$
This clock reaches $+\infty$. Solving (12) for $\ddot H$, with $\delta=1/(2a_-)$, $\mu=2b_-/(3a_-)$, gives
$$
 u_s=v-\pi_s u/3,\qquad v_s=-3uv-\mu u^3-u/(a_-\Psi^{2/3})-\delta-2\pi_s v/3.
$$
Define
$$
 \mathcal E=v^2/2+\mu u^4/4+u^2/(2a_-\Psi^{2/3})+\delta u.
$$
Direct differentiation gives $\mathcal E_s=\delta u n-4\pi_s\mathcal E/3$: the $-3uv^2$ cancels the $6a_-v^2$ part of $\delta u\pi_s$. Since $\delta u\le\mathcal E$ and $0\le n\le\pi_s$, $\mathcal E$ cannot increase when nonnegative. Thus $v^2\le C(1+|u|)$ for a finite constant $C$. In particular $\partial_s\sqrt{1+|u|}\le\sqrt C/2$ a.e. by the first equation, so $|u|=O(1+s^2)$ even in the noncoercive case $b_-=0$.

Adding (12)'s primitive to (13)'s numerator gives $J+\Psi=6a_-H(d+2H^2)$. Hence
$$
 \mathcal R=-J/\Psi=1-6a_-u(v+2u^2),\qquad |\mathcal R|\le C_1(1+|u|^3).
$$
If $\Omega$ stays nonnegative then $\mathcal R\le0$, so $|u|$ is bounded away from zero by the estimate on $v$. The sign is fixed. Negative $H$ bounded away from zero gives a short affine end. Positive $H$ is impossible since $(d+3H^2/2)^{\displaystyle\cdot}=(P_H(H)-\Psi)/(2a_-)\le-\delta$, eventually forcing $d\le-1$. Otherwise $\Omega$ is strictly negative on a tail by (13), and there
$$
 \partial_s\log(-\Omega)=\frac{n+6u^2\Psi^{-2/3}+4(b_-+9a_-)u^4}{\mathcal R}
 \ \ge\ c_1\,\frac{n+u^4}{1+|u|^3},\qquad c_1>0 .
$$
The rightmost quotient has a **uniformly positive integral on late unit intervals**. Otherwise translate intervals with integral tending to zero to $[0,1]$. Then $u\to0$ uniformly on $[1/2,1]$: any value bounded away from zero persists to its left over a fixed length by the upper bound on $\partial_s\sqrt{1+|u|}$, and $u^4/(1+|u|^3)$ is bounded below there. On the latter half $v$ is bounded, $\int n\to0$, $\int\pi_s=O(1)$. The first equation against smooth interior tests gives $v\to0$ distributionally. In the second equation the $nv$ contribution vanishes but **distributional convergence alone does not dispose of $v^3$**. For completeness, $|v_s|\le C_2(1+n)$ there, so the same persistence argument (integrate this absolute bound, with $\int n=o(1)$) gives uniform convergence to zero on compact interior intervals. Equivalently take a uniformly converging subsequence by equicontinuity. Now the second equation against a test of nonzero mean gives $0=-\delta\int\text{test}$, impossible.

Consequently $-\Omega$ grows at least exponentially in $s$, whereas $\mathcal R$ grows at most polynomially. But then
$$
 \int a\,dt=\int (\mathcal R/(-\Omega))^{1/3}\,ds<\infty,
$$
contradicting completeness. Thus $\Psi$ has a finite future limit. Time reversal sends $H,\Psi,\Omega$ to their negatives at reflected times and preserves the hypotheses. Both limits are finite, so $H$ is bounded on the whole line. Now §4.1 (12) applies with $\beta H^2\le0$: the end signs squeeze $\Psi$ to zero; $d=0$ and completeness gives $H=0$.

**Additional stress test, not on the locked journal.** The review lead separately relayed A08a.26–27. My checks of those sketches:

* For $\alpha<0,\beta\le9a_-$, orient a nonzero $\Omega$ to be negative on a future tail. A finite $\Psi$ still gives bounded $H$ by the same growth comparison (absolute cubic leading term, linear if zero); the paper's negative-$\alpha$ tail proof then works on that tail. For divergent $\Psi$ the quartic may be negative. However $\mathcal R>0$ bounds positive $u$ by $u_s\le1/(6a_-u)-2u^2$ there. Thus $\mathcal E$ is bounded above by its differential identity, $v^2\le C(1+u^4)$, and $(u^2)_s\le1/(3a_-)$ by completing the square in $v$ for either sign. On $u>0$, $\mathcal E\ge v^2/8$: immediate when $12a_-u^3\le1$, otherwise $-v>2u^2-1/(6a_-u)$ and at this lower speed $v^2-3u^4+u/a_-=(u^2+1/(6a_-u))^2\ge v^2/4$, with the ratio improving above it. Write $h_\Omega=\partial_s\log(-\Omega)\ge n/\mathcal R$. On $u>0$, $\mathcal R$ is bounded above, so $\int_{u>0}n\le C\int h_\Omega$. Integrating the derivative of $\max(\mathcal E,0)$ gives $\int_{u>0}v^4\le C(1+\int h_\Omega)$ since it cannot increase on $u\le0$. The identity $(\log\mathcal R)_s=h_\Omega+3u-\pi_s$ over positive excursions (zero log at interior ends, final log bounded above) bounds $3\int u_+$ by $C(1+\int h_\Omega+\sqrt{s(1+\int h_\Omega)})$. Each late unit interval has $\int(|u|+h_\Omega)\ge\epsilon>0$ by the same small-interval contradiction above. At each sufficiently large $s$, either $\int^s h_\Omega\ge\epsilon_1 s$ and polynomial $\mathcal R$ suffices, or, for sufficiently small fixed $\epsilon_1$, $\log a=\mathrm{const}+2\int^s u_+-\int^s|u|$ is bounded above by a negative linear function. Both give an exponentially integrable bound on $a\Psi^{-1/3}$. This check covers the endpoint $\beta=9a_-$, where the fourth-power term in the log derivative disappears.
* For $\alpha>0,b_9\le0$, the same orientation gives $\dot B\ge c_2 a^3+H/\alpha$ on $H\ge0$, $c_2>0$. On a final nonnegative tail $B$ eventually becomes positive and $b_a=a^3$ obeys $\ddot b_a=3B b_a$, $\dddot b_a\ge3c_2 b_a^2$. Doubling then takes $O(b_a^{-1/3})$, impossible indefinitely. Excluding nonnegative local maxima as in §4.1 gives $z=-H>0$ eventually. At local minima tending to zero, $\rho/3\le z^2-\beta z^4$; if eventually decreasing to zero use late points with $\dot z\to0$, $\ddot z\ge0$ (upward crossings of small negative derivative levels, since $-\dot z$ is integrable). These alternatives suffice: without arbitrarily small local minima, a sufficiently low sublevel component must persist to infinity and cannot have an interior turn back upward. Thus $\rho\le0$ by monotonicity. The increasing primitive $\dot z-3z^2/2$ must stay negative, else finite-time blowup. This yields $\int z<\infty$ and $\dot z\ge3z^2/2-C$ forces bounded $z$; negative primitive bounds $\dot z$ above as well. Hence $z\to0$, and the same translated $J$ contradiction applies. These arguments support testing removal of **both** end guards at $b_9\le0$; keep the lead's broader proposals separate from .23 and from the recorded scalar theorem.

### R14v5M2 — revision-specific locators

Line 694's relative `#L733` now lands on open U1/G3, not the old statement. Pin [the actual v3 row](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/frw-anec-classification.md#L733). The [current table](frw-anec-classification.md#L785) already distinguishes clause 5 correctly; keep [the summary](frw-anec-classification.md#L120) explicit about which conclusion is on arbitrary charts. Likewise line 648's [mirror link](non-frw-anec-counterexamples.md#L338-L351) gives the recipe only; add [the stress, derivative and continuation tests](non-frw-anec-counterexamples.md#L380-L393). Line 436's last sentence is correct for the union $\beta\ge0$; say “at $\beta=0$” there too to avoid implying a counterexample for positive $\beta$.

## 2. Independent reduction and proof checks on v5

### Geometry, tensors, direction of comparison

Use the manuscript's $(-+++)$ convention and $8\pi G_N=1$. A reproducible index reduction is as follows; there is no division by $H$ or by a possibly zero contraction. Up to lower-index symmetry only $\Gamma^t_{ij}=a^2H\delta_{ij},\ \Gamma^i_{tj}=H\delta^i_j$ survive. Substitution gives $R^i{}_{tjt}=-(d+H^2)\delta^i_j$, $R^i{}_{jkl}=a^2H^2(\delta^i_k\delta_{jl}-\delta^i_l\delta_{jk})$. Thus $R^a{}_b=\mathrm{diag}(A,B,B,B)$, $G_{tt}=3H^2$, $G_{ii}/a^2=-2d-3H^2$. For any homogeneous scalar $r$, the two Hessian entries are $\ddot r,-H\dot r$ in the orthonormal frame; the trace is $-\ddot r-3H\dot r$. Inserting these and $R_{ab}R^{ab}=A^2+3B^2$ in (1) gives this pair generator for **every** component (density, density plus pressure):

| Source | density | null sum |
|---|---:|---:|
| $G$ | $3H^2$ | $-2d$ |
| $H^{(1)}$ | $-6H\dot R-R^2/2+2RA$ | $2(\ddot R-H\dot R)+4Rd$ |
| $H^{(3)}$ | $-3H^4$ | $(B-A)(B+A-2R/3)=4H^2 d$ |

All off-diagonal components vanish; pressure times $a^2$ gives each spatial entry. In particular $D=G+\alpha H^{(1)}/6+\beta H^{(3)}$ gives
$$
 \rho/3=H^2-\beta H^4+\alpha(d^2-6H^2 d-2H\ddot H),\qquad
 N=-2d+4\beta H^2d+\alpha(12d^2+6H\ddot H+2\dddot H).
$$
These obey $\dot\rho=-3HN$ identically; the other three divergences vanish by homogeneity. The equivalent $N=-2Fd-\ddot f+H\dot f$ fixes the sign of the Hessian. Null tests multiply the sum by $(v^t)^2$, including at turns. The spatial Schouten eigenvalue is $H^2/2$, not $B$; subtracting this multiple of the identity leaves only the time block, including rank zero in the Einstein case. Two different background coefficients would express a rank-four tensor as a difference of tensors of rank at most one. Thus the coefficient in (3) is unique and the sign test is precisely $f-4\beta(H^2/2)=F>0$. Equation (4) tests both Ricci entries even when degenerate. This derivation and the independent polynomial identity in the appendix are reproducible without treating a recorded proof of another formula as a tensor reduction. See also [review 2 §5](flat-frw-rigidity.review2.md) for the older component script.

Conserved $a^2\mathbf x'=$ constant gives $|dt/d\ell|=|a^2\mathbf x'|/a$ for a nonzero affine null tangent. A finite cosmic endpoint inside the chart extends, so **one** complete geodesic implies both divergent tails; after orientation and normalization $d\ell=a\,dt$. All null geodesics are then complete. Conformal time embeds into an open Minkowski slab; spatial travel cannot exceed conformal duration. Thus full slices are Cauchy and these null chords are achronal. Neither property repairs a cut affine end. The total integral when it exists is $-2\int d\,dt/a$, not the integral of $N$. No convergence assumption enters rigidity. At $H=0$ identically all three tensors vanish, giving equality and absolute convergence for free.

### Signs, degeneracies, endpoints

* Differentiating $W=\dot f+2Hf-4\beta H^3/3$ gives $\dot W=3H\dot f-N$; in $Z=W/(af)$ the quotient derivative contributes $-(\theta+\sigma)Z$. This gives $Z_\ell=-N/(a^2f)-Q$, $Q=\sigma^2-m\sigma\theta+(2-m)\theta^2$, $m=4\beta H^2/(3f)$. For $|m|\le1$, $Q\ge(\sigma^2+\theta^2)/2$ and $Z^2\le10(\sigma^2+\theta^2)$. For $0\le m\le2/3$, $Q-11Z^2/36$ is the square and nonnegative remainder of (10). On $Z>0$ run the reciprocal inequality backward, on $Z<0$ forward; monotonicity keeps the sign to that end. Thus $Z=0$, then $Q=0$, then $H=0$. A bound for $Z$ alone without the last coercivity step would be insufficient.
* I checked the weak-sign addition rather than passing to a limit of strict solutions. At $f=0$ necessarily $\dot f=0$. Integrating $(\dot f/a)^{\displaystyle\cdot}\le 2|d| f/a$ twice gives the claimed short-interval contraction of $\max f$ on either side. If $f>0$ everywhere the remaining coefficient after squaring is $2-m-m^2/4\ge11/9$, including $F=0$. If $f\equiv0$, positive $\beta$ would force constant $a$, a contradiction. At $\beta=0$ the equation is $d=1/(2\alpha)-2H^2$; the tangent and coth branches have poles, equilibria lose an end, and the tanh branch gives exactly the stated square-root cosh exception. This is a **global** degeneracy, not an isolated-zero loophole.
* The original pointwise combination of the two Ricci entries gives the weaker $8c/(9-3c)$ bound on $|m|$ by subtracting $A/3$ from $B$. On the entire cosmic axis comparison with $d\le c/|\beta|-3H^2$ and $d\le c/(6|\alpha|)-2H^2$ gives (11) including zero branches by omission. Hence $F\ge1-c$, $|m|\le4c/(9-3c)$. Test containment at $9/11$ for $\beta\ge0$ is a metric implication without NEC or completeness. It does not compare the two coefficient ranges, and its converse fails before imposing completeness (table below). Neither test is a characterization of general NEC data. On rigid complete solutions the tests hold automatically with the applicable sign qualifications.
* For $\alpha>0$, on a positive component of $d$, reflecting makes $\dot U/a\ge0$ initially; its derivative is strictly positive by (6) and $(a^4d)^{\displaystyle\cdot}=a^4\dot U$. This prevents a finite exit. A permanently contracting tail violates the resulting lower bound on $d$. Once expanding, differentiate $(a^4d)\dot a-d_1a^6$ using $\dot U\ge d_0a$ and $6d_1\le d_0$ to keep it nonnegative. Thus $\dot a\ddot a\ge d_1a^3$ and $\dot a^3\gtrsim a^4$, a finite-time contradiction. At $\alpha=0$ use $N=-2Fd$. Nonincreasing $H$ and completeness imply zero. This argument needs the signs only on $d>0$, unlike the global averages below.
* For $\alpha\le0$, $\dot\Psi=N-6\alpha d^2$. With bounded rate the translated test argument controls the **primitive**, not its absolute integral. Tail oscillation tends to zero for $\alpha<0$; level sets of $P_H$ are finite even at the critical value $\beta H^2=3/2$, so connected tail cluster sets are points. For $\alpha=0$ the same conclusion uses $\Psi=P_H(H)$ directly. The signs force $\Psi(-\infty)\ge0\ge\Psi(+\infty)$, then constancy; in the algebraic case use connectedness again. The factor $9/2$ follows from (11), not a new pointwise theorem.
* I obtain (13) by differentiating $J=2H-4b_9H^3/3-2\alpha\dot B$ and subtracting $3HJ$. At $b_9\le0$, nonzero $\Omega$ can be oriented strictly negative on a future tail. For bounded $H$ the preceding/following averages bound **$J$** because $a$ has bounded unit ratios. Thus $\dot B$ is bounded for nonzero $\alpha$, then $B,d,\ddot H$ by unit means. Negative $\alpha$: $H\to0$ by the upper bound on $a$ and affine divergence. In the integrated lower estimate for $H$, the derivative of $1/(2-4\beta H^2/3)$ costs only a bounded factor times $|d|$, so $d^2\in L^1$ suffices. Positive $\alpha$: the sequence $z=-H\to0$ has $\dot z\to0$ by bounded second derivative and nonnegativity, hence $\rho\to0$ there. Conservation then gives $\rho\le0$ and $(\dot z-3z^2/2)^{\displaystyle\cdot}\ge z/(2\alpha)$. Both routes give a lower bound on $a$ contradicting vanishing translated $J$ means. The distinct [R19 §3.1](frw-classification.md#L177-L191) argument subtracts the integrable forcing from $H/a$ in affine time, and the weighted-square estimate gives $4I_L/3$ versus at most $7I_L/6+O(L_0^{-4})$, incompatible with the extra $\delta/(12L_0^3)$. The boundary term drops by linear growth of $1/a$ and bounded derivative, not bounded $\ddot a$. Neither end step is the recorded implication from *constant* $\Omega$.

### Multiplier and lower endpoint

The direct ceiling gives $9/7$. Differentiating $Z/f$ adds $\sigma Z$ to $Q$, leaving $(3-m^2)/2$ after a square. It requires **strict** $c<9\sqrt3/(4+3\sqrt3)$. For the stronger positive-pair calculation, put $b=1-c/3,T=c/(3-c),M=4T/3,K=\min(1,\beta/(4\alpha))$. Substitution of (6) into the derivative of the partially corrected expansion gives the matrix with diagonal $s_m,\ 2-z_m\xi-3(M-z_m)\zeta$ and off-diagonal $(v_m-2)/2$, where $v_m=s_m(2-z_m\xi)$, $z_m=rM$. Its determinant is $2v_m-1-v_m^2/4-3s_m(M-z_m)\zeta$. This verifies (14) including the factor of two in the mixed term. From $\zeta\le1-\xi$ alone, the endpoint constraints sum to $3M<10-s_m-[1+3(4-2\sqrt3)]/s_m$; optimizing gives exactly the displayed separate supremum and no claim of rigidity there from this test alone.

From (11), $0\le\xi\le K$, $\zeta+\xi\le y=b/f\le1$. For $\zeta>0$, $(1+T)y=1+(2\alpha T/\beta)(\zeta+2\xi)$, so the replacement by $T/(2K)$ is an **upper bound**, not always equality. At $K=1$ the first upper line $2K-2\xi$ follows directly from $\xi+\zeta\le1$. For $K>5/8$ the second intercept is $1/D_K$ where $D_K=1+T-T/(2K)$; intersection at $(2K-1,2-2K)$ indeed leaves a piecewise-affine upper envelope. It is this envelope, not a family of physical jet sets, that shrinks. The determinant is decreasing in $\zeta$ (nonstrict at $r=1$), concave in $\xi$ on each segment. My checks:

1. At $M=64/25$, $s_m=2,r=\min(1,5/(8K))$, the join polynomial times $25K^2$ becomes $27/64-3j/4+(587+768j)j^2$ for $j=K-7/8$. The lower $21/64$ follows on $[-1/4,1/8]$. The left loss is largest at $K=1$ and the right loss at most $(5M/8)^2$. Thus $21/1600$ is safe. Multiplying both nonnegative losses by at most $(513/512)^2$ gives $606549/419430400$ at $M=513/200$. At $257/100$ the new cubic has quadratic coefficient at least $602108-789504/4=404732$ about the same origin, giving $25600K^2\Delta>56$ at the join; $9M/(4+3M/2)$ and $(5M/8)^2$ are below three.
2. For $M=323/125,261/100$ I obtain the respective join and $K D_K$-weighted left lower controls $(40883/41472000,3/1000)$ and $(231439/209715200,97/12800)$ on $[2/3,1]$. On the other branch and at the right endpoint the simple $4-2\sqrt3<v_m<4+2\sqrt3$ check works. This independently checks the R19 comparison, not just the superseding bound.
3. At $M=13091/5000$ with $K\le2/3$, $s_m=9/4,r=1$ gives $v_m\ge(9/4)(2-2M/3)>.57$. Else the appendix evaluates $Kz_m,K(M-z_m),s_m(2-Kz_m)-67/125,K^2\Delta_{\rm join}$ by degree-preserving dyadic subdivision after removing trailing zeros. The middle join minimum control is between $.0000304597$ and $.0000304598$; no rounding to zero. At the left endpoint $D_K\Delta=3s_m10^{-6}$ exactly. The same $v_m$ bounds handle $\zeta\le0$. The finite closed branches need not agree at a join: exponents are constant on each metric. Compactness gives a common strictly larger $M$, since the small-branch check extends to $K=0$ without denominators. Bounded matrix entries and positive determinant floor control both squares, and $b\le f\le1+c/3$ controls conversion to the reciprocal inequality. This proves a strict lower bound, not the explicit next step $2.61829$; there at $.877,2.31$ I obtain $\Delta_{\rm join}\approx-.00015699608$. Other coefficient signs reduce by (11), §4.1 and the zero-coefficient algebra.
4. At $189/95$ both displayed jets satisfy all three products. Inserting $(0,32/59),(3/4,1/4)$ gives the two determinants in lines 410–411. The weighted sum plus square in lines 415–416 has discriminant $400-4\cdot59\cdot7=-1252$ for the inner quadratic. For **each fixed multiplier** there is a strict negative determinant. Shrinking inward first preserves it, moving the zero-rate jet lets $\ddot H$ set the bad direction, and $2\alpha\ne0$ solves for $\dddot H$ at $N=0$. This is a local obstruction only; nothing here furnishes both infinite affine ends.

## 3. Witness, counterexample and scale audit

### Powers, flows and tensor signs

Substitute $H=\nu h\tanh\tau$ in §2. The normalized NEC is affine in $X_p=\tanh^2\tau$ with center $(6\nu-2)\widehat\alpha-1$ and limiting value $2\widehat\beta\nu^2+(4-6\nu)\widehat\alpha-1$. One third fails at the center. Below it $\widehat\alpha<0$ forces $2\widehat\beta\nu^2>1$, so $3\widehat\beta\nu>9/2$. Above it $c_*\ge12\nu^2/(6\nu-2)$ and the excess over $8/3$ is $4(3\nu-2)^2/[3(6\nu-2)]$. At equality $\nu=2/3,\widehat\alpha=1/2$; the limiting NEC and central time coefficient give exactly $9/8\le\widehat\beta\le4/3$. Checking the linear and quadratic profiles then gives $N/(2d)=8\delta_bX_p/9$, $\rho/h^2=2/3-16\delta_bX_p^2/27$ and the table below. There is no uniqueness in $\beta$. With $\phi=\sqrt{32\delta_b/27}\operatorname{sech}\tau$ one gets $\dot\phi^2=N$ and $\mathcal V/h^2=2/3-16\delta_b/27+\phi^2/2$. The reversed velocity makes the Klein–Gordon equation valid through the turn; the mass is not forced at zero excursion. [A01i](../../logs/20261228T140002Z.md#flat-extremizers) uses inverse exponent, asymptotic rate and the largest coefficient times scalar curvature only. Its $6/[p_0(3-p_0)]$ at $p_0=1+\sqrt{2/3}$ and $4h^2\max(|\alpha|,|\beta|)$ pointwise derivative cost concern different optimizations.

The following are global **NEC/WEC/DEC/SEC**, 0 = fails somewhere, ? = not established by the premises. WEC adds $\rho\ge0$, DEC requires both $\rho\pm p\ge0$, SEC adds $\rho+3p\ge0$ to NEC for these isotropic forms. Let $m_p=\max(|\widehat\alpha|,|\widehat\beta|)$. For any active $\gamma$, $D_j^{(\gamma)}=|\gamma|^{j/2}\|\partial_t^j d\|_\infty/\|d\|_\infty$ for finite nonzero denominator; use zero on the zero profile. For powers the simultaneous length tests are exactly $D_1=4\sqrt{m_p}/(3\sqrt3)$, $D_2=2m_p$ by differentiating $1-X_p$. A dash means no active length, not evidence of adiabaticity.

| Metric, hatted pair or transfer | $c_*;\inf F$ | variation / simultaneous cuts | $G$ | $D$ | $T^Q$ |
|---|---|---|---|---|---|
| Constant, any | $0;1$ | zero profile, pass |1111|1111|1111|
| Exponential $(1/20,1/20)$ | $.6;.7$ | zero, pass but short end |1110|1110|1110|
| Exponential $(1/10,1/20)$ | $1.2;.5$ | zero, fails amplitude |1110|1110|1110|
| Exponential $(0,0)$ | $0;1$ | —, short end |1110|1110|1111|
| Half power $(1,0)$ | $3;0$ | $m_p=1$, fails |0000|1110|0000|
| Two-thirds minimizers | $8/3;-8(1+\delta_b)/9$ | $m_p=9/8+\delta_b$, fails |0000|1110|0000|
| Unit power $(1/2,1)$, also $0\le c_r\le3/2$ | $6;-3$ | $m_p=1$, fails |0000|1111|0000|
| Unit power $(0,0)$ | $0;1$ | —, residual NEC fails |0000|0000|1111|
| All v5 flows at permitted scales/transfers | below | fail both |0000|1110|0000|
| Half power $(0,0)$ with $c_r=-3/4$ | $0;1$ | —, changed law |0000|1110|0000|
| Fixed negative transfer, tiny hats below | $\le.003;\ge.9985$ | pass **changed** law |0000|1110|0000|
| General residual NEC only | unknown | unknown |????|1???|????|

For the exponential the three vacuum densities at $\widehat\beta=1/20$ are $3,57/20,3/20$ in $h^2$ units irrespective of $\widehat\alpha$. On each bounce $d>0$ forces $G$ and, given residual NEC, $T^Q$ to violate NEC. Unit-power radiation has $\rho/h^2=3(1-X_p)^2/2$, $F=-3X_p$; its transfer endpoint leaves zero residual. The total average on powers is $-2\nu h\int\operatorname{sech}^{\nu+2}\tau\,d\tau$, finite and negative ($-\pi h$ for unit power). For a flow, $d\,dt=h\,dy_b$ so $a\ge1$ gives absolute convergence and the same strict sign.

For the flows solve $dy_b/d\tau=g(y_b^2)$ with $y_b(0)=0$, $a(0)=1$. Positivity and simple zeros at $\pm1$ give the entire cosmic axis and a minimum of $a$ at zero. The independent calculation below forms the density polynomial **first**, then checks directly against the null equation:
$$
 Z_g=g^2-6xg-4xgg',\quad q=3(x-\widehat\beta x^2+\widehat\alpha Z_g),\quad
 w=-q'/3=\widehat\alpha U_g+2\widehat\beta x-1,\quad U_g=-Z_g'.
$$
Here primes on profiles mean differentiation in $x$, not $y_b$. At fixed speed $w_\lambda=\lambda(w_1+1)-1$, $q_\lambda=\lambda q_1+3(1-\lambda)x$, and $3x+g>1$ by $g'>-3$. The controls give $q_\lambda-gw_\lambda>1$, hence strict DEC and WEC. SEC fails at the tails where $N\to0$ but density stays positive. $-3<g'<-1$ fixes the two spectral peaks at $3\widehat\beta P(0)$ (center), $3\widehat\beta$ (limit). $F_x=-2[\widehat\alpha(g'+2)+\widehat\beta]<0$ yields the limiting infima below. Original scalar maximum: $6L(g+2x)$ has second derivative $(99/80)(-.086-.240x+.036x^2+.180x^3-2.25x^4)<-.1$ by bounding the positive terms by $.216x$. Thus value at $.87$ plus five times the squared slope is an upper bound, not a sampled maximum. Modified scalar costs fall strictly below the time cost; .15 has only about $1.5666\times10^{-8}$ control margin at 64 cells.

| Speed, $(L,E)$ | $c_*/\lambda$, active entry | $(1-\inf F)/\lambda$ | lower test $(D_1^{(\alpha)})^2/\lambda,D_2^{(\alpha)}/\lambda$ | endpoint $\mathcal V_{\phi\phi}/h^2$ |
|---|---|---:|---|---:|
| Original $(33/160,297/640)$ | $(2.4929,2.493)$ scalar |1.753125| $>.341,\ge1.2138885$ |1.697951|
| .12, $999/1000$ times original **pair**, changed speed | $159329511/64000000$ time |1.751371875| $>.3406,\ge1.2126746115$ |2|
| .15 $(.20632,.47454)$ | $2.4842169$ time |1.77436| $>.3254,\ge1.1600115048$ |2|

For these same two derivative columns the upper bounds are $4L,8L$ from $4P(0)^2-4x(gg')^2$ and $8P(0)\pm g_{\tau\tau}$. Lower tests use $x=1/4$ and zero only. Multiply both columns by $E/L$ for the largest coefficient (or multiply **unsquared** $D_1$ by its square root). The limiting slope $P(1)$ is $2.243,2,2$ respectively. With $y_b=\sin z_b$, the entire-axis positive derivative $\phi_{z_b}=\sqrt{2w_\lambda/P}$ gives a smooth global inverse, although the orbit covers a finite field interval. Conservation gives the scalar equation at every finite time. At the limiting values $(q_\lambda-gw_\lambda)'=(P(1)-3)w_\lambda$ and $x_{z_bz_b}=-2$, so the mass is $P(1)[3-P(1)]h^2$. This is a residual realization, not a quantum spectrum.

**Beyond .19b.** Original scaling down to $1000/1001$ is safe by the exact reference $w$ lower control $.0012365$. For .12 use the reference pair itself. On .15 the 64-cell floor $.000037596426\ldots$ suffices at $40000/40001$ and $80000/80003$ **but not** to prove the final rescaling. Independent 256-cell subdivision gives $.000038374878\ldots>383/10^7$. Thus even $\lambda=10000000/10000383$ works. The four successive costs are $24842169/10^7$, $24842169/10000250$, $2258379/909125$, $8280723/3333461$. Positive uniform $w_\lambda$ slack permits *some* still smaller common scale, proving the strict upper inequality. No such slack is inferred from the vanishing physical $N$ at infinity. Neither endpoint is known sharp.

### Transfers and units

In homogeneous isotropy a conserved traceless difference is radiation by $\dot\rho+4H\rho=0$. Transferring it into the model subtracts $(C_r,4C_r/3)a^{-4}$ from the residual pair. Radiation alone is 1111 for nonnegative sign, 0000 otherwise. A positive transfer cannot rescue an old NEC failure, destroys an old zero, and excludes the static metric. On the original flow $a^4N\to0$ since $2P(1)>4$. For .12 and .15, $(\log J_r)'=b_r/P$ and $J_r(0)=1$. Bounding the negative part by the adverse coefficients of $b_r$ divided by $2$ where $P>2$ gives log losses at most $2025299083/10346336000,550250163/3695120000<1/5$ respectively; $J_r>4/5$. The independent $2Pw_\lambda$ controls in the appendix exceed $.00025661$ for .12 and $.00014607,.00005094,.000003378,.000000334$ for .15. Multiplying by $4/5$ still beats $4c_r/3$ for $c_r=3/20000$ and $.00008,.00003,.000002,.0000002$ respectively. The last inequality is especially tight. $q-gw$ loses $c_r/(3a^4)$ only; $w_r$, **not** $N_r$, stays strictly positive at $x=1$. Since $(a^{-4})'=-2/(PJ_r)$ the differentiated density identity and endpoint mass survive.

For fixed negative $C_r$, unit power at zero hats cannot work since $a^4d$ diverges; half power makes it constant. In the latter let $d_r=-4c_r/3-1+\widehat\alpha$. I get $N_r/h^2=(1-X_p)(d_r+\widehat\beta X_p/2)$, so NEC iff $d_r\ge\max(0,-\widehat\beta/2)$. When $h^2\le|C_r|$, $m_p\le.001$, $d_r>.33$, $2\rho_r-N_r>h^2$, $c_*=\max(3|\widehat\alpha|,3|\widehat\beta|/2)$, $\inf F=1-\widehat\alpha-\max(0,\widehat\beta)/2$, and the largest ratios are below $.025,.0021$ when active. $\phi_{z_b}^2=d_r+\widehat\beta X_p/2$ gives limiting mass squared $h^2/2$. The original residual in this tiny-hat regime is 0000. For the **untransferred model** NEC requires $\alpha\le0,2\alpha+\beta\le0$; with NEC, WEC and DEC each amount to $\beta\ge0$ by the limiting density and $\rho-p$; SEC iff both coefficients are nonpositive. These distinctions matter even at arbitrarily small curvature. Negative transfer is a different prescription, not a negative-energy state constructed here.

The traces in (1) are $-6\Box R$ and $R^2/3-R_{ab}R^{ab}=E_4/2$. With physical stress multiplied by $8\pi G_N$ and $\hbar=c_{\rm light}=1$,
$$
 (\alpha-\Delta\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+3n_M+\chi_{\rm vec}n_v,\ n_s+11n_M/2+62n_v).
$$
These count real conformal scalars, Majoranas (two per Dirac) and vectors; $\chi_{\rm vec}=-18,+12$ for the indicated point-splitting/zeta and dimensional choices. A **source** term $+\kappa\int\sqrt{-g}R^2$ varies to $-\sqrt{-g}H^{(1)}$ per unit coefficient, so $\Delta\alpha=-96\pi G_N\kappa$; a half coefficient gives half the shift, and moving a gravitational term across the equation changes sign. Only a nonempty unitary spectrum implies $\beta>0$, excluding $(1,0)$ and the mirror sign. Without shift negative $\alpha$ demands the first choice and $\beta/|\alpha|\ge31/9$; a lone such vector has $b_9<0$.

For scalars alone $h^2\ell_P^2=360\pi\widehat\beta/n_s$, $h^2\Delta\alpha=\widehat\alpha-\widehat\beta$. Exponential, vacuum optimizer, unit radiation power give respectively $(18,405,360)\pi/n_s$, shifts $(0,-5/8,-1/2)$ and scalar suprema $(216,2160,4320)\pi/n_s$ in Planck units. Flow rate factors multiplying $\lambda\pi/n_s$ and shifts divided by $\lambda$ are $(2673/16,-33/128)$, $.999$ times those, and $(170.8344,-.26822)$. Use $6h^2\ell_P^2\max(g+2x)$ for the scalar supremum, not $c_*/|\alpha|$ when time dominates. One vector with 82 or 28 scalars gives $9/4$ respectively, 98 or 38 gives 2. The first mixtures give original $h^2\ell_P^2=(297/256,297/160)\lambda\pi$ per inverse copy count; .12 multiplies by $.999$. For .15, $(1066678,0,13411)$ and $(354868,0,13411)$ yield the stated $.00009,.000144$ factors of $\lambda\pi$. Physical field and potential divide by $\sqrt{8\pi G_N},8\pi G_N$ respectively. A high count or tiny $h\ell_P$ does not make the dimensionless relative derivative tests small, establish control of omitted terms or validate a state.

### Domains and comparison witnesses

* The exponential misses a finite past affine endpoint; the hyperboloid parametrization by $Z_0+Z_4=a/h>0, Z_i=ax_i$ preserves stresses and invariants on extension. On full de Sitter the total conformal duration is $\pi$, every finite null arc shorter than the first antipodal cut, and the correct closed variation uses $Y_c=0$. No global flat chart follows. For the constant metric, powers and flows, conserved spatial momentum and $a\ge a_{\min}>0$ bound coordinate velocities on finite affine intervals even for spacelike geodesics; smooth continuation then gives all-geodesic completeness. The full hyperboloid has it by the ambient linear equation. A proper connected smooth same-dimensional extension would give a short normal-neighborhood geodesic to a boundary point from inside. These arguments do not prove low-regularity claims. Compact quotients need a new achronality test.
* [Closed comparison](frw-classification.md#L355-L377) `ea87cbb8423f` drops flatness. A complete short great-circle line stays achronal in the hemisphere and on the round extension; other directions hit the equator at finite affine time on the cut. A lower scale bound and conserved spatial speed norm give complete, smoothly inextendible full examples. Signs are 0000/1110/0000 in table order. The [paired endpoint certificates](frw-classification.md#L412-L428) give $7$–$10$: $2<c_*\le2.3$, $.01\le\inf F<.09$, shorter derivative ratios above $.30,.37$; $10$–$28$: $1.8<c_*\le2.1$, $.0065\le\inf F<.04$, ratios above $.24,.15$. Both fail the joint cuts. These are comparisons with R19's rational enclosures, not a new full search of the five closed families. In [closed v5](closed-frw-rigidity.md#L219-L265) `67f5df157249`, bounded closed $X_c$ controls end data via the differential inequality for $Y_c$ and signed unit means. For $\chi_c=\beta/|\alpha|>0$ the $3\beta\sup X_c\le c_*$ argument uses approximate maxima away from turns. Thus $3/4$ works across ratios. For $\omega_c=2\chi_c-4>0$ the two floor formulas in v5 line 644 meet at $5/14$ and stay below $1/2$. This narrows the half-unit question only for the whole-axis round case with duration $\le\pi$, fixed law, negative $\alpha$ and global NEC. Calibration with strip and vanishing end terms is not the arbitrary flat theorem. The positive-$F$ plus WEC gap $17/6<\chi_c<7$ is not disposed of by this comparison.
* [A02](small-curvature.md#L492-L566) `9ec42c65e46e` and [A02c](non-frw-anec-counterexamples.md#L337-L393) `cbe9a2a26bdf` drop homogeneity. Full Cauchy time in a proper open chart does not make off-sheet rays complete. The complete lines are conformally straight, not generated by closing the cut. Both small-profile triples 0000/1110/0000 include **analytical** residual signs; the mirror receipt supplies only NEC. Arbitrarily small amplitude is not a joint pass: for A02 the scalar gradient, wave and transverse tests tend to unit magnitude; for the mirror the contracted gradient can be small but the normalized wave and transverse Hessian approach $-1$. Relative time derivatives can diverge. No flat $F$ or comoving $D_j$ is assigned to those pulses. At the natural continuations the original cubic has negative derivative on $[1,2]$ and starts at $-1$, preserving negative contraction at small tilt; the mirror has $9\cos(2\sigma_{\rm mir}\xi)-3<0$ at the first cosine zero. Together with interior failures this yields 0000/0000/0000 for those extensions, not a theorem against every completion. Cauchy, completeness, inextendibility, derivative bounds and derivative decay are independent tests here.

## 4. Separate 08:00 journal — not v5

My row 1 uses .12 **including** its $.999$ coefficient factor, hence my $\lambda=1$ there is the journal's $.999$. Row 2 is .15. I tested the journal's four choices and added the new v5 scaling as a fifth.

**A08a.20 and .20a — pass at these speeds.** $U_g>0$ and $P(0)>1$; amplitude is exactly $3\max(C_g|\widehat\alpha|,P(0)|\widehat\beta|)$ even for negative coefficients. With budget $c$, $w+1\le cV_g/(3C_g)$, so $c\ge3C_g/m_g$. Equality holds at $(1/m_g,C_g/(P(0)m_g))$. A minimizing point of $V_g$ is interior and both weights are strictly positive there, forcing both positive caps active. This proves uniqueness and rules out positive transfer at the optimizer. Independent costs: $(2.48879550556769,2.48879550556770)$ and $(2.48412074132565,2.48412074132566)$. The lower-surrogate low stationary cells at width $2^{-20}$ are 571789 and 662584, compared to 893579 and 931299 for the scalar peaks. Bounds at the corners of the coefficient rectangles give $q-gw>1$; signs 0000/1110/0000, $\inf F=1-4\widehat\alpha-2\widehat\beta$, respectively about $-.7512355,-.774292$, and the central shorter $D_2$ tests exceed $1.21,1.15$. Geometry does not change. Strict NEC at every time is **not** a property of these minimizers; no canonical turn is inferred from that zero.

At each contact $x_i$, add to $g$ the term $\epsilon(x-x_i)^2$ times a smooth bump equal to one nearby. The first variation of $U_g$ there is $8x_i g(x_i)>0$. Choose disjoint supports away from endpoints and peaks. The first variation stays positive on small neighborhoods; outside them compact slack absorbs the interpolation cost. Derivative inequalities and magnitude gaps persist, leaving all old maxima unchanged. Scale both coefficients down slightly. This defeats local optimality among smooth speeds while preserving endpoint dynamics, not a polynomial extremum proof or a numerical estimate of the improvement.

**A08a.21 — pass.** Define $T_r=3PwJ_r/2$, $D_r=(Pw)'+b_rw$. Then $T_r'=3J_rD_r/2$ and $N_r/h^2=4(1-x)(T_r-c_r)/(3J_r)$. The nonnegative ceiling is $\min T_r$. Throughout $0\le c_r<.001$ the DEC gap loses less than $.001/3$, so NEC, WEC and DEC have the **same** ceiling; beyond it a null test fails somewhere. At or below it signs remain 0000/1110/0000. My results include both endpoint competitors:

| Speed, coefficient convention | Winning cell at $2^{-20}$ | $10^6\max c_r$ enclosure | next candidate lower bound in ppm |
|---|---:|---|---:|
| .12 v5 pair |571158| $(205.03194,205.03279)$ |631|
| .15 unscaled |662569| $(121.07505,121.07556)$ |373|
| .15 $40000/40001$ |662578| $(42.27522,42.27540)$ |308|
| .15 $80000/80003$ |662583| $(2.87668,2.87670)$ |275|
| .15 $10000000/10000383$ **additional** |662583| $(.35520,.35521)$ |273|

The previous sufficient allowance cannot pass to the last row. Below the ceiling the positive entire-angle construction works with mass squared $2h^2$; equality is different.

**A08a.21a — pass for smooth homogeneous canonical fields.** For velocities vanishing simultaneously the differentiated Klein–Gordon equation gives $\partial_\tau^3\phi=-3y_b\partial_\tau^2\phi$. Thus for $n_r=N_r/h^2$, $\partial_\tau^3 n_r=-9y_b\partial_\tau^2 n_r$. At the positive contact, $D_r'>0$ and $\partial_\tau x=2\sqrt{x}g$. Writing $A_r=(1-x)/J_r$, one has $A_r'/A_r=-2/g$ and $T_r'''/T_r''=D_r''/D_r'+2b_r/P$. Hence the ratio of third to second time derivatives is $(3A_r'/A_r+T_r'''/T_r'')\partial_\tau x+3\partial_\tau^2x/\partial_\tau x$. The necessary vanishing expression
$$
 2xgD_r''+(5x-4xP+3g+6xg')D_r'
$$
lies instead between $23.28$ and $23.29$ on I, $32.53$ and $32.55$ on II including the additional row. No total Einstein-scalar equation or choice of square-root sign is needed. This excludes a finite number of such fields at the ceiling, not general matter.

**A08a.22 — pass.** Before transfer $p/h^2=2gw-q$. Exact evaluation gives $(p/h^2-q)'<-.015$ at $1/2$, $(p/h^2)'>.48$ at $3/4$. The changes to $q'$ and pressure derivative are $2c_r/(PJ_r)$ and one third as much, respectively. Both samples are away from the unique zero even at saturation, so $q_r'<0$; slopes are respectively above one and below zero. This rules out the specified differentiable barotrope, not a general sound-speed theorem for the scalar.

**Later lead proposal A08a.24; new comparison A08a.24a.** I tested the separately relayed polynomial, row 3 below, not a part of v5 or the initial journal. $P(1)=2$, $(L,E)=(.20431,.47254)$; the 64-cell $w$ floor exceeds $.00000243226$, $q-gw>1$, $\inf F=-.76232$, $(D_1^{(\alpha)})^2>.31958$, $D_2^{(\alpha)}\ge1.144303797714$. Its peak **switches back to scalar**: $2.479776412170\ldots$ versus $2.47975902642$ at the time center. Hence $<2.4798$ holds. The 256-cell $w$ floor exceeds $53/10^7$, so scaling by $10^7/10000053$ works. The same smooth classical realization, endpoint mass $2h^2$, complete geometry, negative total integral, signs 0000/1110/0000 and failure of simultaneous smallness apply. Scalar-only rate and shift factors are $170.1144,-.26823$ in the above units. The crude log loss bound is **not** below $.2$; I do not transfer the .12/.15 radiation bounds.

Reoptimizing gives $\widehat\alpha\in(.204307760540,.204307760541)$, $\widehat\beta\in(.472538133421,.472538133422)$ and $2.47974923113154<3C_g/m_g<2.47974923113155$, strict DEC gap, no positive transfer. Here the $4/5$ separation fails: contact cell 857331 exceeds it. Use $21/25$ instead; scalar peak cell 920138 is beyond this cut. The smooth perturbation still applies. This sharper upper comparison is analytical and separate from the lead's fixed pair and the reviewed bracket.

## 5. Formal scope, lineage and limits of reproducibility

I compared the [pinned public tree](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) via anonymous raw file reads with the original evidence checkout, not just a directory listing. **45/45**: each project's `Challenge.lean`, `src/Main.lean`, `src/Statements.lean`, `lakefile.toml`, `lean-toolchain`, `comparator.json`, `lake-manifest.json` plus `receipts.json` and `SHA256SUMS`. The seven receipt inputs matched hashes for each. Roots through the proof delimiter agree ignoring line comments and whitespace. I compared the receipts with the existing read-only proof-status ledgers: intact, verified, accepted, exit zero, run-file configuration and matching build sidecars. This is a **receipt and source comparison**, not a fresh build, kernel audit, proof review line-by-line or rerun. Comparator files target Challenge versus Main with Nanoda enabled; recorded/allowed axioms `Classical.choice`, `propext`, `Quot.sound`. The allowance by itself proves nothing.

| Public project (under `research/proofs/`) | Challenge → Main; receipts SHA-256 prefixes | submission → plain / paranoid verification IDs | What I matched |
|---|---|---|---|
| [anec-effective-coupling](../proofs/anec-effective-coupling/Challenge.lean#L277) | `1407629e2791` → `c8a4109196d2`; `9d1376f55344` | 70 → 57 / 58,60 | Challenge 230–254, 277–285, Main 1538: clauses 2–4 coupling equivalence, `MC`, flat rigidity (sign for last two); cosmic-time coefficient $11a/36$ at Main 871 |
| [anec-small-curvature](../proofs/anec-small-curvature/Challenge.lean#L291) | `3d5bbc73cff9` → `f66adb512774`; `f1e06cf6d01d` | 122 → 79 / 91 | Challenge 230–243, 291–305, Main 1422: clauses 1–3 spectral equivalence, rigidity and `MC` ($9/11$ only for last two); weight $a/20$ at Main 894, auxiliary $H^2/3$ at 1019 not Ricci $B$ |
| [anec-frw-rigidity-kernels](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L38) | `7073ea57295c` → `163415add80a`; `142dff53681d` | 187 → 150 / 152 | 38–61, Main 578: scalar implications including identities and constant-$\Omega$ conclusion, not a chart proof of the end argument |
| [anec-wgh-mirror](../proofs/anec-wgh-mirror/Challenge.lean#L228) | `080fc447c952` → `b0a682bc5780`; `c021c805e6ab` | 380 → 374 / 376 | 228–272, Main 4435: negated `MC` on small Cauchy charts in the strict mirror wedge, not DEC, all-geodesic completeness or slow variation |
| [anec-small-u-line](../proofs/anec-small-u-line/Challenge.lean#L10) | `465d6d68836d` → `01d7a81261c9`; `fdc6c35963b3` | 355 → 345 / 346 | 10–17, Main 10: scalar whole-line comparison with positive lower bound, second derivative and two divergent affine weights, not automatic chart conditions |

In the common 221-line chart prelude, lines 19–64, 77–78, 103–134 and 158–221 bind curvature signs, stress equations, conformal pullback, existential conserved NEC residual, complete affine test and `MC`. All sixteen component equations matter. `MC` assumes achronality and integrability and concludes nonnegativity; the staticity clauses do not need them. Effective lines 286–287 (clause 5) are `MC` on all admissible $\alpha=0$ charts, **not metric rigidity**. The zero-coefficient exponential has Schouten proportional to the metric and vacuum residual but nonzero curvature and a short end. Lines 293–297 separately require $\beta\le0$, $f>0$ and both eventual signs. The archival roots do not cover the new analytical improvements, state choices, coefficient-split changes, derivative diagnostics or the new journal proposals.

Lean `v4.35.0`. Resolved Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake request and export HEAD; the manifest `inputRev` tag is not the resolved hash. Preserve the historical pin warning. All five nine-package resolutions agree, further prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. Accepted-only artifacts are not the attempt ledger: 67–69 preceded 70; 101,104,109,112,116,119 preceded 122. Private order, raw prior jobs and intervening runs are internal-only, **not publicly replayable as historical executions**. An independent clean replay still needs the exact inputs, resolved toolchain and checker builds. Do not infer priority from a backfill or a comparison receipt.

**Order checked against public commit timestamps and bytes** (UTC; [full commit links](flat-frw-rigidity.md#L706)). 12 Dec 2026 05:42 `09bb91e` v1 `8ad66b1d39e2` + first report → 08:25 `73387c7` reports 2–3 still on v1 → 09:11 `8c403a4` both statement/proof pairs backfilled together → 19:14 `fdf8f32` v2 `d1d02bde5979` (no matching pair identified). 13 Dec 07:27 `e867c76` v3 `6115e189b5a5` → 19:54 `ac59461` v3 with reports 4–5. [One](flat-frw-rigidity.review.md), [two](flat-frw-rigidity.review2.md), [three](flat-frw-rigidity.review3.md), [four](flat-frw-rigidity.review4.md), [five](flat-frw-rigidity.review5.md), [six](flat-frw-rigidity.review6.md), [seven](flat-frw-rigidity.review7.md) have original-checkout digests `9e686da355e1`, `bffb97a5b47c`, `547c6c1af1a1`, `5472f7706a5b`, `a6d765cb9c61`, `ae5d59354882`, `29ec0323ac35`. The last two concern **v4** `3b5a04e28c5f585781ac644a860b1024303c0a70c4f24ebfd9df38f460c1be24`. No earlier pair applies automatically now. The pinned public proof snapshot does not contain the v5 draft and these reviews.

The [early note](../../logs/042-hourly-findings-posts-38723926.md) says $[4617/2339,2.493)$, whereas [older R19](https://github.com/benbromhead/alcubierre_metric/blob/4264879b2963b6be59b4219a0f1e0fce52c299a5/research/papers/frw-classification.md#L221) `02662d37bf56` and [older R23](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/frw-anec-classification.md#L362) `3ad5d4b8f3b6` already give **open** lower endpoint. The v4 enclosure was $(2313/1171,2493/1001)$; current R23 `26bc6e2ce28d` still cites that generation. R19 v5 gives $(2349/1183,2.48416)$; .18–.19b and v5 here are later mathematical comparisons. Do not assign .20–.22 or the later messages to any of those frozen texts.

## 6. Primary text check and physics boundary

Numbering follows v5; [19] below belongs only to the journal. I opened the indicated primary passages rather than relying on abstracts. These are comparisons of signs and hypotheses, not independent literature-priority clearance.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), pp. 9–11 (3.2),(3.4)–(3.9): Majorana count, Euler sign, state integration constant distinct; no wall state imported.
2. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), pp. 7–9,11 (2.6)–(2.11),(2.16)–(2.19),(2.27)–(2.28): Dirac versus Majorana count, both vector choices. Pole regularity fixes their radiation mode to half the indicated counterterm parameter; the continuation is closed de Sitter, not flat-chart completeness.
3. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), pp. 14–15 (25)–(27): positive entropy density and transverse area on a horizon yield the log derivative at $\beta=0$, not the independent cubic term.
4. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), pp. 2–4 (1.1), Definition 1.3, Theorem 1.6(i) and following paragraph; p. 16 (4.7), Lemma 4.2(2); p. 20 argument before (5.4). At dimension four and synthetic dimension five, weight $-\log f$ cancels the gradient square and yields $R_{kk}-f_{\ell\ell}/f=N/(a^2f)$ at $\beta=0$. The theorem's wording at five and the conformal proof require care: the latter uses weighted completeness, here divergence of $\int f\,d\ell$ at each end, automatic under a positive floor, not from positivity alone as a weight condition. I do not use the apparent waiver to prove the result.
5. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), p. 5 Theorem 1 (3.4)–(3.5): flat/open full slices and two ends, joint lower limit versus existing **total** integral. Not the residual hypothesis.
6. [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4), p. 11 §VI Theorem 1: complete generator and transverse momentum-kernel convergence at each time. In isotropy this becomes $d\le0$, not $N\ge0$.
7. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2), pp. 2–3 (6)–(8),(15a): Jordan metric equation, opposite flat scalar sign and separate Hessian and matter signs. Here $\beta=0$ corresponds to $R-\alpha R^2/6$, derivative $f$; no separate Hessian sign.
8. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 end §V–§VI: perturbative restriction with matter caveat. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) `c57d14a515a0`, pp. 1954,1957–58 (3)–(9),(30)–(38): solely in homogeneous (9), no particles and residual $-\Lambda g$, my density equation gives $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$. It is not a tensor dictionary. Unit static cylinder $R=6,R_{ab}R^{ab}=12$ gives printed time entries $-18,-6,+3$; divided by three the second contributes $-2\beta_S$ rather than $-6\beta_S$. Correcting a purely time-curvature contraction cannot fix this test. Expandable branch $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ is first order; (30) selects cosh as in (38), not (31)'s cosine.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1) `ccde53248f8e`, p. 7 (2.3)–(2.6), pp. 13–16 (3.4)–(3.15): opposite third entry, radiation, $\Lambda$, first-order substitution dividing by nonzero $\dot a$ at (3.8); (3.12) through (3.13) would retain a minus unlike (3.14). For the second tensor as printed here and [8], tracing the single curvature contraction leaves $R_{ab}R^{ab}-2\Box R$, not $-2\Box R$. Doubling would repair that trace; the one-third variation identity instead follows from $(C^2-E_4)/2=R_{ab}R^{ab}-R^2/3$ on a conformally flat background and compactly supported variations. No conjectured editorial repair used. Journal version unchecked.
10. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf#page=3) `6e45a5689085`, pp. 438–441 (1)–(2), following scales, (6)–(7) and following zero: $R_*=-R,(R_*)^0{}_0=-A$ and $R-2A=6H^2$ give $F$ with $\alpha=-1/M_S^2,\beta=1/H_S^2$. The perturbation equation has nonlocal terms; the local coefficient is not a stability criterion.
11. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2), pp. 2–3 Condition 1 and text before Lemma 1: self-consistent total stress, complete achronal generator, sub-Planckian regime; not permission to specify the pieces independently.
12. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1), pp. 9,14–16 (2.13a,b),(4.1)–(4.6b) and next paragraph: inverse-metric variation sign, reversed third tensor with compensating sign, dimensional $+12$. Closed conformal vacuum and radiation split; rejecting the divergent no-radiation de Sitter branch is extra input, not $F>0$.
13. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), publisher scan `2d27ae1a6216`, lower notice p. 2695 **read as image**: lower limit in (3.3) is the beginning of the universe; only the time-symmetric bounce among ACS gives finite probability, existing for their ratio $>3$. No import of that ratio or identification with ANEC.
14. [Herzog–Huang accepted version](https://link.aps.org/accepted/10.1103/PhysRevD.87.081901), pp. 3–8,11 (1)–(2),(5)–(11),(21)–(23) and total-derivative discussion: Weyl-flat vacuum, flat normalization, total derivative removed. Four-dimensional bracket $2H^{(3)}$, $a_4=1/360$ gives $-H^{(3)}/(2880\pi^2)$ before absorption. The finite first-tensor coefficient is not thereby fixed.
15. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2), pp. 3,6–8,12 Definitions 1.1–1.2, Lemmas 2.1,2.3–2.4, Propositions 3.1–3.2: oriented conformal embedding, field weight one, test weight three, propagators and microlocal condition, not stress transformation.
16. [Moretti v2](https://arxiv.org/pdf/gr-qc/0109048v2), pp. 4,7–9 (2)–(4),(10), Theorem 2.1 (18)–(23), especially (a),(b),(e): local subtraction in smooth globally hyperbolic setting, four-dimensional improvement parameter $1/3$, conservation without external potential, geometric conformal trace, vanishing massless Minkowski vacuum value. Still specify finite local choices.
17. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1), pp. 15,18–22 (69a),(88)–(90), Proposition 3.1 (92)–(95),(111)–(119): regular homogeneous isotropic massless conformal scalar on **closed** FLRW. With $I=-H^{(1)}$ their constants become $\alpha=8\pi G_N\gamma$, $\beta=G_N/(360\pi)$ and $C_r=8\pi G_N C_\omega$. Mode selection at (119) is not a flat-space existence theorem or freedom to prescribe either sign.
18. [Medved](https://arxiv.org/pdf/hep-th/0203191), pp. 10–12 Case B (11)–(12),(18)–(24): $n=3$, exponent four, radius $2/h$ give $-3h^2/4$ after absorption. The compact flat sections and Euclidean cover do not have the same global achronality or automatically the same state.
19. [van Holten](https://arxiv.org/pdf/2305.17413), pp. 3–4 §2 (1)–(8), turning discussion, **journal only**: use the scalar equation componentwise, not the total Einstein identification in (2) or derived (5).

**Conditional state argument.** For one free massless conformal scalar on the open conformal slab, the rescaled Minkowski distribution is positive and Hadamard with the correct commutator by [15]. Assume the **same** local conserved, flat-vacuum-normalized prescription and matching trace including finite terms for all auxiliary metrics. Compactly localize $\log a$ outside a chosen time neighborhood on the auxiliary conformal axis. Its conformal state agrees there and is the Minkowski state in the flat past. The conserved isotropic trace-free discrepancy is radiation with constant zero there, hence zero everywhere, and locality transfers the conclusion to the neighborhood. This avoids imposing a past limit on a finite slab. Adding both frequency signs with nonnegative occupation smooth and supported away from zero preserves the antisymmetric part; improvement differentiates a constant in the flat past. The density is $\int k^3 n(k)\,dk/(2\pi^2)$, hence the added constant is nonnegative after absorption. This does not derive a negative shift, a vector state, a coupled semiclassical solution for generic NEC residuals, or an order-reduced stable branch.

**Unchecked first-generation sources.** The [Parker–Simon journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339), [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), Anderson [I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) did not supply the publisher PDFs anonymously (401/403); [Starobinsky 1980](https://www.sciencedirect.com/science/article/pii/037026938090670X/pdfft) full equations likewise unavailable. No equation-level credit or priority exclusion from metadata or abstracts. Specialist assessment remains essential.

## 7. Objection dispositions and decision

These decisions concern only the marker digest, not a revision made after the review. Unresolved issues are explicit.

| ID | Disposition |
|---|---|
| R14a, R14a.1; S08a, S08.1, S08.4 | Addressed: chart, two affine ends and whole-axis assumptions up front, no half-ray argument, no inference from de Sitter extension. |
| R14b; S08.7; R14v3M2 | Addressed: (11) gives one-way containment for nonnegative $\beta$ as a metric test. No strict inclusion of already rigid solutions. |
| R14c, R14M1, R14P2 | Addressed with [4]'s proof qualification. Keep direct focusing; a weight floor is not assumed by the strict theorem. |
| R14M2, R14P1; S08b, S08.2 | Correct hierarchy: $9/11$ recorded, $9/7$ direct whole-axis, strict square-root quotient, stronger joint bound analytical. Family $8/3$ attained, global optimum and attainment open. |
| R14M2.1 | Separate multiplier supremum and bounded end arguments pass with the indicated global versus conditional signs. |
| R14M2.2 | Joint envelope including the capped-ratio inequality at $K=1$ passes. |
| R14M2.3 | Two-jet obstruction passes for the indicated family only. |
| R14v3M1 | Addressed: uniform strict gap and continuity, not a sampled threshold. |
| R14v3P1 | Original speed, scaling, scalar dominance, inverse field and both endpoint masses pass. |
| R14v3P2 | Transfer at fixed metric is distinct from changing coefficients or metric. Original speed has zero positive allowance. |
| R14v3P3 | Mixtures and full source-action shift pass; not a vacuum selection. |
| R14v4M1 | Historical open bounds and newer ranges distinguished. Correct the live locator per R14v5M2. |
| R14v4M2 | $M=261/100$ independently passes, superseded without extending the formal claim. |
| R14v4M3 | .15 passes including the narrow scalar/time gap and final rescaling beyond .19b. |
| R14v4E1 | Separate v3 date, proof backfill, v4 pair, R19/R23 generations now clear; keep explicit snapshot links. |
| R14v4P1 | Weak-sign classification passes. State the zero-$\beta$ restriction at the later shorthand too. |
| R14v4P2 | Locality construction works **conditionally** under a fixed renormalization prescription and conformal state, not from trace alone. |
| R14v4P3 | All power minimizers and smooth reversed-velocity scalar pass. |
| R14v4P4 | Local synthesis addressed; synchronization across other papers remains a separate editorial task. |
| R14v4P4a | Abstract varies both coefficients and all nonstatic profiles. |
| R14v4P4b | Normalized rate $y_b$, square $x$, product and angle are separate here; older R19 uses $y_b$ for a squared variable. Normalize notation on merger. |
| R14v4P4c | Keep generation-specific brackets, peaks, masses, allowances, metric strictness, closed duration/sign restrictions and narrowed half-floor cell. Do not promote the earlier R23 all-metric shorthand. |
| R14v4P5 | Earlier .12 $1/12500$ is conservative; $3/20000$ passes. Do not copy this onto .15 or confuse strict $w_r$ with a positive endpoint value of $N_r$. |
| S08c, S08.5 | Earlier end restrictions preserved in v5. **New** R14v5M1 changes the prospective open range only after independent review. Effective clause 8 still has its explicit guards. |
| S08d, S08.3; R4, R6 | Domain, achronality, Cauchy time, continuation and smooth maximality distinguished. Closed witnesses drop flatness, pulses drop homogeneity. No all-extension inference. |
| R2, S10b, S10.6 | Counts, Planck scales, scheme sign and shift pass as trace matches only. |
| R3, S10.1 | Relative variation and simultaneous cuts checked; no perturbative validity claim. |
| R5 | Three tensor columns and exact signs on named flat families pass. Bare residual NEC leaves the other entries unestablished. |
| S08e, S08.8; S10d, S10.7; S10e, S10.8 | Numbered references and one notation table locally. Preserve one meaning per symbol, units and numerical abstract on merger. |
| R7, S10a, S10.2 | Retain as flat-first part of one FRW synthesis: separate unrestricted, Cauchy, residual WEC/DEC, positive floor, amplitude alone and simultaneous slow columns by coefficient and geometry. Mark unproved cells open. |
| R9, S10c, S10.3, S10.10 | Conditional cosmology, not propulsion, P05 or the methods/replay paper. Do not duplicate classification claims. |
| S11a, S08.6, S10.9 | Partial: [10] checked, inaccessible originals listed in §6 remain unchecked. |
| S11a.1 | [13] lower correction verified, not a replacement for its original. |
| S11b | Restricted comparison only. Branch selection, conserved stress prescriptions and the gravitational shift are independent. |
| S11b.1 | [9] v1 division, sign and first-order scope checked; journal text not verified. |
| S11b.2, S11b.2a | [8] perturbative caveat and homogeneous map pass at equation level, not as full printed tensors. |
| S11b.2b | Trace and static-cylinder discrepancies persist; no assumed correction. |
| S11b.2c | Further [R19 diagnostic](../../logs/20261229T040002Z.md#L119) checks out: the single-contraction printed tensor minus $H^{(1)}/3$ is $-H^{(3)}+gR^2/12$ by Weyl-flat substitution, divergence $\partial_b(R^2/12)$, time component 72 at $H=t,t=1$. No constant rescaling repairs nonconservation. |
| S11b.3 | [12] conventions and branch rejection checked; not prescribed by $F$. |
| S11b.4 | [17] checked on closed slices; [14]–[16] support only the conditional flat construction. |
| R1, S12b, S10.4 | Partial: independent reduction, source pins, comparator inputs, receipts and chronology checked; no independent clean comparator replay. |
| S12a, S10.5 | This correctness review and calculation only. Require independent companion review on the same digest and recorded dispositions after edits. |
| R8, S12c | **Open.** Require human QFT-on-curved-spacetime specialist review before submission. No priority or public-readiness clearance. |

## 8. Runnable independent arithmetic and observed output

I wrote the calculation from the definitions and numerical inputs and used isolated Python evaluation, not an execution of any repository script. Command: copy the next code block unchanged to standard input of `python3 -I -` (Python 3.9+; standard library only). No files, network, floating arithmetic or proof environment required. The mathematics assumes $0\le x\le1$, the indicated rational speeds and parameters, $a(0)=1$, and no transfer when optimizing coefficients. All minimization and interval claims concern these explicit functions.

`controls` converts power coefficients by the binomial formula; `bisect` keeps integers with one factor $2^d$ in the common denominator per level. The convex-hull property bounds the whole interval. For roots, same-sign controls exclude zeros, a single sign variation and opposite endpoint signs isolate one by the Bernstein variation bound (equivalently apply Descartes after $x=t/(1+t)$ on the cell). Subdivision endpoints are checked; the known endpoint factor in $S_g'$ is divided out first. For $C_g\in[c,d]$ evaluate $V_g$ at $c$ and enclose its minimum above by adding $2(d-c)/P(0)$; the cut tests apply to the entire right segment, not just stationary samples. Contact IDs are possibilities for this lower surrogate, not an assumption that the true root stays in precisely that cell as $C_g$ changes. The cut separation suffices. Affinity in the coefficient pair justifies the four-corner gap test.

For the transfer calculation, `logprim` integrates the degree-ten geometric expansion of $b_r/P$ in $1-P/2$. The asserted bounds give remainder at most $2.114(.13)^{11}/.87<6\cdot10^{-10}$ and $|(\log J_r)'|<3$. Half-cell uncertainty $3\cdot2^{-21}$ plus remainder and $10^{-12}$ rounding fits inside $2\cdot10^{-6}$. The exponential series remainder on $[-1,1]$ is below $3/18!$. At endpoints the same allowance is conservative. Competing lower bounds exceed the winner's **upper** bound. No log calculation is used to certify a .24 transfer.

Output key: bare `out` lines truncate toward zero in units of $10^{-12}$, not directed lower bounds for negative quantities. First three lines: $Kz_m,K(M-z_m),s_m(2-Kz_m)-67/125,J_K$. Next: intermediate join and weighted left, then the failed higher-$M$ determinant. Rows 0–3 are original, .12, .15 and late .24. `central` = time cost, `limit` = $\inf F$ at reference. First row vector gives 64-cell lower controls for $P,w,q-3/2,q-gw-1,-1-g',3+g'$, time cost minus scalar, and the three derivative gaps. Second vector: two lower sample tests and the 256-cell $w$ floor. After log loss, each rational time cost is followed by the 256-cell $2Pw_\lambda$ floor. For .24 use the final **scalar** cost enclosure instead of the time entry. `C,m,A` intervals use $10^{14}$, `L,E` use $10^{12}$; cells displayed at depth 20, optimizer values computed at 28. `Dprime` is a lower bound times ten rounded down; `turn` interval times 100. The unscaled original's printed `P(1)` is not assumed to be 2.

```python
from fractions import Fraction as F
from math import comb,lcm,factorial
class Poly(tuple):
 def __add__(u,v):
  v=pol(v); a=list(u)+[0]*max(len(v)-len(u),0)
  for i,b in enumerate(v):a[i]+=b
  return Poly(a)
 __radd__=__add__
 def __mul__(u,v):
  v=pol(v); a=[0]*(len(u)+len(v)-1)
  for i,b in enumerate(u):
   if b:
    for j,c in enumerate(v):a[i+j]+=b*c
  return Poly(a)
 __rmul__=__mul__
 def __neg__(u):return u*(-1)
 def __sub__(u,v):return u+(-v)
 def __rsub__(u,v):return -u+v
 def d(u):return Poly(i*c for i,c in enumerate(u) if i)
 def at(u,t):
  h=0
  for c in u[::-1]:h=h*t+c
  return h
def pol(v):return v if isinstance(v,Poly) else Poly([v])
x=Poly([0,1]);sq=lambda a:a*a
def controls(u):
 n=len(u)-1
 while n and not u[n]:n-=1
 a=[F(u[i])/comb(n,i) for i in range(n+1)]
 den=lcm(*(z.denominator for z in a)); a=[int(z*den) for z in a]
 return [sum(comb(j,i)*a[i] for i in range(j+1)) for j in range(n+1)],den
def bisect(b):
 n=len(b)-1; l=[];r=[]
 for k in range(n,-1,-1):
  l.append(b[0]<<k);r.append(b[-1]<<k);b=[a+c for a,c in zip(b,b[1:])]
 return l,r[::-1]
def floorc(u,depth):
 b,den=controls(u)
 def low(b,k):return min(low(q,k-1) for q in bisect(b)) if k else min(b)
 return F(low(b,depth),den<<((len(b)-1)*depth))
def out(*z):print(*(str(int(c*10**12)) for c in z))
M=F(13091,5000)
for lo,hi,s in [(F(2,3),F('.867'),F(5,2)),(F('.867'),F('.877'),F('2.31')),(F('.877'),1,F(9,4))]:
 k=lo+(hi-lo)*x; kd=(1+3*M/4)*k-3*M/8
 Z=(M+F(1,10**6))*k-kd*((4*s-1-s*s)/(3*s))
 p=s*(2*k-Z*(2*k-1)); j=2*p*k-k*k-F(1,4)*p*p-6*s*k*(M*k-Z)*(1-k)
 out(*(floorc(t,4) for t in (Z,M*k-Z,s*(2-Z)-F(67,125),j)))
for M,s,z in [(F(323,125),F(2),3-F(7,5)*(2+x)*F(1,3)),(F(261,100),F(9,4),F(5,2)-F(1,4)*(2+x))]:
 k=(2+x)*F(1,3);v=s*(2-z*(2*k-1));j=2*v-1-F(1,4)*v*v-6*s*(M-z)*(1-k)
 f=(4*s-1-s*s)*((1+3*M/4)*k-3*M/8)-3*s*(M-z)*k
 print('intermediate',M,'join',floorc(j,4),'left',floorc(f,4))
M=F('2.61829');k=F('.877');s=F('2.31');z=M+F(1,10**6)-(4*s-1-s*s)/(3*s)*(1+3*M/4-3*M/(8*k))
v=s*(2-z*(2*k-1));out(2*v-1-v*v/4-6*s*(M-z)*(1-k))
base=[1790,146,103,63,66,75]+[0]*14
other=[1745,134,93,92,-35,181]+[0]*14+[-210]
late=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102]
rows=[(base+[0],1000,F(33,160),F(297,640)),(base+[-243],1000,F(131868,640000),F(296703,640000)),(other,1000,F(20632,100000),F(47454,100000)),(late,10**6,F(20431,100000),F(47254,100000))]
scales=[F(1),F(40000,40001),F(80000,80003),F(10000000,10000383)]
for i,(a,den,L,E) in enumerate(rows):
 P=Poly(F(z,den) for z in a);g=(1-x)*P;g0=g[0];u=g.d();b2=2*g*(g*u+2*x*(g*u).d())
 q=3*(x-E*x*x+L*(g*g-6*x*g-4*x*g*u));w=-F(1,3)*q.d()
 assert not any(g*(w+1-2*E*x)-L*(6*g*(g+x*u)+b2))
 cap=3*E*g0; scalar=6*L*(g+2*x)
 print('row',i,'P(1)',P.at(1),'central',cap,'limit',1-4*L-2*E)
 out(*(floorc(t,6) for t in [P,w,q-F(3,2),q-g*w-1,-1-u,3+u,cap-scalar,4*g0*g0-4*x*sq(g*u),8*g0+b2,8*g0-b2]))
 out(L*sq((g*u).at(F(1,4))/g0),-2*L*g0*u[0],floorc(w,8))
 if not i:
  t=F(87,100);assert F("2.49296")<scalar.at(t)<F("2.492964") and abs(scalar.d().at(t))<F(".00032")
 if i:
  print('J loss bound',sum(max(F(0),sum(P[:j+1])-2)/(2*j+2) for j in range(len(P)-1)))
  for lam in scales if i==2 else [F(1)]:
   print(lam*cap,end=' ');out(floorc(2*P*(lam*(w+1)-1),8))

def divide1(z):
 b=Poly(sum(z[:j+1]) for j in range(len(z)-1));assert not any((1-x)*b-z);return b

def edge(u,j,k):
 b,d=controls(u)
 for r in reversed(range(k)):b=bisect(b)[(j>>r)&1]
 dd=d<<((len(b)-1)*k)
 return F(min(b),dd),F(max(b),dd)
def roots(u,k):
 def rec(b,i,r):
  assert b[0]*b[-1]
  if min(b)>0 or max(b)<0:return []
  if r:
   left,right=bisect(b)
   return rec(left,2*i,r-1)+rec(right,2*i+1,r-1)
  nz=[v for v in b if v];assert sum(v*w<0 for v,w in zip(nz,nz[1:]))==1
  return [i]
 return rec(controls(u)[0],0,k)
def box(u,crit,k):
 return [edge(u,j,k) for j in crit]+[(u.at(t),u.at(t)) for t in (0,1)]
def logprim(P,b):
 t=1-P*F(1,2); h=pol(1)
 for _ in range(10):h=1+t*h
 z=b*h*F(1,2)
 return Poly([0]+[v/(i+1) for i,v in enumerate(z)])
def expbox(z):
 h=10**12; l=F(z*h//1,h); eps=F(2,10**6)
 def ex(t):return sum(t**j/factorial(j) for j in range(18))
 assert abs(l)+eps<1
 return ex(l-eps)-F(3,factorial(18)),ex(l+eps)+F(3,factorial(18))
def bd(m,n=10**12):return (m[0]*n//1,m[1]*n//1+1)
for i,(a,den,L,E) in enumerate(rows[1:],1):
 P=Poly(F(z,den) for z in a);g=(1-x)*P;b=divide1(2-P);S=2*(g+2*x);p0=P[0]
 Z=g*g-6*x*g-4*x*g*g.d(); U=-Z.d(); k=20
 assert floorc(U,6)>0
 sidx=roots(divide1(S.d()),k); print(i,'stationary S',sidx)
 msk=28
 ca=roots(divide1(S.d()),msk); c,d=map(max,zip(*box(S,ca,msk)))
 V=U+2*(c/p0)*x
 vi=roots(V.d(),msk); m,t=map(min,zip(*box(V,vi,msk))); t+=2*(d-c)/p0
 print('stationary V',[z>>8 for z in vi]);print('C,m,A',bd((c,d),10**14),bd((m,t),10**14),bd((3*c/t,3*d/m),10**14))
 print('L,E',bd((1/t,1/m)),bd((c/p0/t,d/p0/m)))
 cut=F(4,5) if i<3 else F(21,25); lim=5 if i<3 else F('4.89459')
 assert V.at(0)>t and V.at(cut)>lim>t and V.at(1)>lim
 assert all(edge(V,j,msk)[0]>lim for j in vi if F(j+1,1<<msk)>=cut)
 assert len(ca)==1 and F(ca[0],1<<msk)>cut and c>S.at(1) and c>S.at(0)
 print('possible contacts', [j>>8 for j in vi if edge(V,j,msk)[0]<=t])
 for l in [1/t,1/m]:
  for e in [c/p0/t,d/p0/m]:assert floorc(3*(x-e*x*x+l*Z)-g*(l*U+2*e*x-1)-1,6)>0
 if i==3:
  out(3*L*c,3*L*d); assert 3*L*c>3*E*p0 and 3*L*d<F('2.4797765'); continue
 assert sum(map(abs,b))<=F('4.228') and floorc(P,6)>F('1.74') and floorc(F('2.26')-P,6)>0
 ant=logprim(P,b)
 for lam in [F(1)] if i==1 else scales:
  w=lam*(L*U+2*E*x)-1;q=3*(x+lam*(L*Z-E*x*x));p=2*g*w-q
  assert (p-q).d().at(F(1,2))<F('-.015') and p.d().at(F(3,4))>F('.48')
  assert floorc(w,8)>0 and floorc(q-g*w-1,6)>0
  D=(P*w).d()+b*w;js=roots(D,k)
  def T(j):
   if j<0:z=F(-j-1);t1=t2=(P*w).at(z)
   else:z=F(2*j+1,2<<k);t1,t2=edge(P*w,j,k)
   lo,hi=expbox(ant.at(z));return F(3,2)*lo*t1,F(3,2)*hi*t2,j
  best,r2,*_=sorted(T(j) for j in js+[-1,-2]);lo,hi,j=best
  turn=2*x*g*D.d().d()+(5*x-4*x*P+3*g+6*x*g.d())*D.d()
  print('critical',js,'winner',j,'ppm x1e5',bd(best,10**11),'runner ppm',min(T(jj)[0] for jj in js+[-1,-2] if jj!=j)*10**6//1,'Dprime',edge(D.d(),j,k)[0]*10//1,'turn x100',bd(edge(turn,j,k),100))
```

Observed standard output (assertions enabled):

```text
1381022055555 364444611111 244403920000 4728506331
1604698222664 665281177335 345353806661 30459716
1592338995981 703822404018 13584729166 2257024099
intermediate 323/125 join 40883/41472000 left 3/1000
intermediate 261/100 join 231439/209715200 left 97/12800
-156996079
row 0 P(1) 2243/1000 central 159489/64000 limit -241/320
1790000000000 1236500000 107812500000 607812500000 644000000000 757000000000 -957255553 6965180656565 3784919200000 10679743599310
341004643471 1213888500000 1236500000
row 1 P(1) 2 central 159329511/64000000 limit -240439/320000
1790000000000 66589691 109204687500 609204687500 644000000000 860000750127 1132150146 6965182097647 3784919200000 10727931927839
340663638833 1212674611500 66828257
J loss bound 2025299083/10346336000
159329511/64000000 256619201
row 2 P(1) 2 central 24842169/10000000 limit -19359/25000
1745000000000 37596426 76380000000 576380000000 611000000000 905205284729 15666 6895451460378 4148929450000 10672743937378
325497893199 1160011504800 38374878
J loss bound 550250163/3695120000
24842169/10000000 146075798
24842169/10000250 50942855
2258379/909125 3378168
8280723/3333461 334068
row 3 P(1) 2 central 123987951321/50000000000 limit -9529/12500
1749241000000 2432260 82380000000 582380000000 600929000000 679366619496 -20593521 6956795944213 4196741766247 10733924935168
319581057287 1144303797714 5353866
J loss bound 27383308321/3590400000
123987951321/50000000000 22761101
1 stationary S [893579]
stationary V [62328, 141456, 387494, 571789, 1018572]
C,m,A (402566353952064, 402566353952065) (485254436997512, 485254436997513) (248879550556769, 248879550556770)
L,E (206077456228, 206077456229) (463462850198, 463462850199)
possible contacts [571789]
critical [68072, 134297, 392205, 571158, 1014265] winner 571158 ppm x1e5 (20503194, 20503279) runner ppm 631 Dprime 14 turn x100 (2328, 2329)
2 stationary S [931299]
stationary V [9429, 118514, 235002, 488447, 662584, 1023222]
C,m,A (401353085690170, 401353085690171) (484702388672123, 484702388672124) (248412074132565, 248412074132566)
L,E (206312166676, 206312166677) (474521631580, 474521631581)
possible contacts [662584]
critical [9335, 119691, 234431, 491516, 662569, 1019972] winner 662569 ppm x1e5 (12107505, 12107556) runner ppm 373 Dprime 20 turn x100 (3253, 3254)
critical [9351, 119638, 234483, 491492, 662578, 1019972] winner 662578 ppm x1e5 (4227522, 4227540) runner ppm 308 Dprime 20 turn x100 (3254, 3255)
critical [9359, 119612, 234509, 491480, 662583, 1019972] winner 662583 ppm x1e5 (287668, 287670) runner ppm 275 Dprime 20 turn x100 (3254, 3255)
critical [9359, 119610, 234511, 491479, 662583, 1019972] winner 662583 ppm x1e5 (35520, 35521) runner ppm 273 Dprime 20 turn x100 (3254, 3255)
3 stationary S [920138]
stationary V [7512, 40687, 85602, 157180, 227360, 319687, 399803, 497462, 573975, 667629, 731385, 813998, 857331, 1025943]
C,m,A (404577425182419, 404577425182420) (489457667859993, 489457667859994) (247974923113154, 247974923113155)
L,E (204307760540, 204307760541) (472538133421, 472538133422)
possible contacts [857331]
2479776412170 2479776412170
```
