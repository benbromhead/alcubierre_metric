# R19 v4 · independent physics review of the FRW comparison kernels
<!-- review: physics 02662d37bf56c275dea2919b79b188998324523cc78ac09c6d0b800471c0c4e6 -->

**Agent verdict: minor revision / HOLD for submission.** The new half-floor argument survives, including at equality and without an assumed limit of the derivative term. I also recover the two regular-strip thresholds, the flat infimum bracket, the corrected counterterm factor and the radiation tolerances. No defect found in those fixed-law claims. They are **not** a semiclassically controlled violation of achronal ANEC. Independent clean proof replay, missing historical evidence, early primary texts and a human QFT-on-curved-spacetime specialist's review remain outstanding. This is not peer review.

**Abstract.** I tested the prescribed unreduced four-dimensional law, not arbitrary choices of state. For the five closed recipes and their coefficient-reversed spatial mirrors, the original and widened ranges respectively have $1.8<A\le2.1$ and $2<A\le2.3$, $0.0065\le\inf F<0.04$ and $0.01\le\inf F<0.09$, and $(D_1,D_2)>(0.24,0.15)$ and $(0.30,0.37)$ componentwise. None passes simultaneous $A\le9/11$, $D_j\le0.1$. As a stress test I obtain a different, smooth round example with $A<0.003$, both derivative tests below $0.1$ even on the larger length, and $F>0.99$, **only after a negative traceless reassignment** to obtain residual DEC. This is not a state, a counterexample to v4, or evidence such a reassignment is physically available.

**Evidence lock.** Recomputed [v4](frw-classification.md) SHA-256 `02662d37bf56c275dea2919b79b188998324523cc78ac09c6d0b800471c0c4e6` (624 lines). The original evidence checkout instead has v3 `e26a754dad898ee5a457a6cc0f75635c835955a495e1e7c36ce13d6f07e42f5c`. The [v3 correctness](frw-classification.review4.md) `f98da9e080b1707aadc4e1e8ab939d6440f965d2f867983e30444f8e98047ec7` and [v3 physics](frw-classification.review5.md) `2bd0dbcdf1b8ab6f56beaf889bea2a0b7fe069294699649538ffebd4ee26bb31` reports both required revision. I compared the following as evidence, not as instructions; SHA-256 prefixes agree in both trees:

| Evidence | Fingerprints |
|---|---|
| [First](frw-classification.review.md), [second](frw-classification.review2.md), [third](frw-classification.review3.md) | `4eb767a99628`, `02bd0be976a6`, `7dc3396bee79` |
| [Six-draft requests](../../logs/002-six-draft-review.md), [register of requests](../../logs/003-review-requests.md), [R19 closeout](../../logs/046-review-frw-classification.md), [discovery index](../../DISCOVERIES.md) | `4003a69e8c58`, `f7b883ed0645`, `a99572717aa9`, `faf009158409` |
| [R16](../../logs/048-review-closed-frw-rigidity.md), [R14](../../logs/050-review-flat-frw-rigidity.md), [R23](../../logs/054-review-frw-anec-classification.md), [state corrections](../../logs/20261228T070002Z.md) | `8f73585756e9`, `9a9407a1e157`, `3aed42c1e26d`, `e658bee1f356` |
| [A07d](closed-frw-rigidity.md), [A08a](flat-frw-rigidity.md), [A03](positive-coupling.md), [Track A](frw-anec-classification.md) | `6d64882e3569`, `6115e189b5a5`, `b53ff7464368`, `3ad5d4b8f3b6` |

| Notation in this review | Meaning |
|---|---|
| $G,D,T^Q$ | Total Einstein tensor, residual $G-T^Q$, prescribed model term in absorbed units |
| $a,t,H,k,X,Y,U$ | Scale factor, cosmic time, logarithmic expansion, reference curvature, $H^2+k/a^2,\dot H-k/a^2,Y+2X$ |
| $\alpha,\beta,a_H,C,\chi$ | Cosmological coefficients, $-\alpha$, $2\beta+4\alpha$, $\beta/\lvert \alpha\rvert$ |
| $f,F,\rho,p,N$ | $1-2\alpha U$, $f-2\beta X$, residual density, pressure and their sum |
| $\ell,\eta,L,v,u,T,W,r,S_X$ | Affine parameter, conformal time and duration, $1/a,v',\tan\eta,u+vT,\dot U/a,\sup X$ |
| $A,D_j$ | Joint amplitude and relative normal derivative norms of §5.1 |
| $K,q,\sigma,\xi,e,u_*,b_*$ | Row constant, polynomial, rate, $\tanh^2(\sigma t),1-\xi,\lvert \alpha\rvert\sigma^2,\beta\sigma^2$ |
| $C_r,C_*,\gamma_r$ | Transferred radiation coefficient, largest NEC-compatible value, $C_r\sigma^2$ |
| $G_N,\ell_P,\kappa,m_c$ | Newton constant, Planck length, full matter-action coefficient, number of copies |

## 1. Changes requested on these bytes

- **R19v4P1 — §5.4 line 520, correct the access statement.** The [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) is publicly readable as an image. I recovered and read p. 2695, lower correction to (3.3), SHA-256 `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`. The time of beginning sets the lower integration limit; only the time-symmetric bounce ACS has finite probability there, for **his** ratio $\beta/\alpha>3$. Do not equate that ratio or probability with $\chi$ or a null average. The main papers remain unchecked. Separate the accessible correction from them.
- **R19v4P2 — §3.3 line 243 and notation, minor.** The current discovery index's A03 row does not list the seven vacuum rays. Cite [009, line 25](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L25) and [010, line 40](../../logs/010-hourly-reconciliation-2026-12-12-utc-posts-12401514.md#L40) directly, with [012, line 16](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L16) for the conservative floor. These report enclosures, not a continuum, cleanly replayed ODE evidence or a Lean root. In §4 reserve $\epsilon$ for normal signature and use a different symbol for the positive arcsine regularizer. In §5.4 say “bounded logarithm of class $C^2$” rather than suggesting that a derivative norm is required in [8].
- **R19v4P3 — applicability, recommended.** Explicitly locate $17/6$ relative to actual lists and price the flat comparator in Planck units too (§3 below). Cite [14] through (4.6) and the immediately following branch rejection, not just its vacuum formula. Agreement of tensors does not imply agreement on admissible solutions. Neither the $F$ sign nor an arbitrarily large copy number supplies the missing control.
- **R19v4P4 — signed state scope, recommended.** State next to (13) that the positive-transfer exclusions do not extend by trace matching to arbitrary signed transfers. The stress test in §4 below exhibits the distinction even with tiny amplitude. The current fixed-law theorem is sound; do not market the changed split as a state or require it as another theorem.

## 2. Attacks on the implications

**§§1–3, R19a/a.1.** From the two mixed Christoffels, the normal and slice sectional curvatures for normal signature $s_n=\mp1$ are $-s_n(\dot H+H^2)$ and $-s_n X$ with reference curvature $-s_n k$. Thus the two mixed Ricci entries are $-3s_n(X+Y),-s_n(3X+Y)$ and the mixed scalar Hessian entries $-6\ddot U,-6H\dot U$. The appendix recomputes both residual entries, $s_n\rho,-s_np$, at actual coefficients $(-s_n\alpha,-s_n\beta)$. The Schouten metric coefficient is $-s_nX/2$; rank rules out unequal coefficients, and the mixed Ricci eigenvalue is twice that coefficient plus $R/6$. No differentiable witness choice. The Hessian acts on $f$, **not** $F$. Using $\dot X=2HY$ gives $\dot\rho=-3HN$ even at a turn.

I only needs the two implications at $Y>0$. Reflection allows $r\ge0$ initially, then $2\alpha a\dot r=N+2YF>0$ there. The positive lower bound on $a^4Y$ rules out a finite end; if $U<0$ persisted it also bounds $a$ away from zero, contradicting $\dot U=ar$. Subsequently $\dot a$ becomes positive; the two barriers give $(\dot a)^3\ge\mathrm{const}\,a^4$ (cube of speed), impossible on the half-axis. No continuity of the highest jet needed. The cut $H=t$ is not an entire-axis solution. Global II is independent: $H=-t^3,\alpha=1,\beta=-9$ gives $(N_0,\dot\Omega/x^3)=(-12,12),(246,-252)$ at 0 and 1, respectively. With both coefficients zero, $2+\sin t$ shows global NEC is not necessary, constant positive $H$ rebuts automatic constancy, and $H=-1$ gives increasing $Q$. The coefficient of $\dot x^3$ in (5) uses $\dot x=-Hx$.

**Flat endpoints and §3.2.** Both tails of $d\ell=a\,dt$ matter. With $x=1/a$, the affine derivative of $Hx$ is $x^2\dot H-(Hx)^2$. Subtracting the primitive of the absolutely integrable forcing gives a decreasing function; divergence to minus infinity blows up in finite affine time. Thus $Hx$ has a limit and is square integrable there, hence tends to zero; reflect for the past. Fix the negative upper bound on $\Omega$ *before* translating. The convolution kernel integrates to $(y+L_0)^{-3}/12$, yielding $1/3$ times the weighted derivative square of $x^{3/2}$. Completing the square contributes $4I_L/3$ less the finite endpoint term. The upper integration-by-parts term vanishes by $x=O(1+t)$ and bounded $\dot x$, not by assuming $\ddot x$ integrable. The positive $L_0^{-3}$ term beats the $O(L_0^{-4})$ errors. The bounded-expansion alternative in [Track A, lines 345–356](frw-anec-classification.md#L345) instead averages the unweighted numerator, using bounded scale ratios. Neither is part of II.

On the whole axis quadratic runaway comparisons give $3|\beta|H^2,12|\alpha|H^2\le A$ where active, hence $F\ge1-A$. This explains overlap at $9/11$ for $\beta\ge0$. For $\alpha\le0$ the bump averages bound monotone $\Psi$ on both sides; at negative $\alpha$, finite $\int\dot H^2$ controls unit-translate oscillation. A positive future limit forces uniformly negative late $H$ by compactness and $h_cP_H(h_c)\le0$, contradicting affine length; likewise at the past. At zero use the discrete polynomial zeros, or monotonicity of $H$ at the origin. For $\alpha>0,\beta\le0$, $A<3$ suffices by I.

For both positive, differentiating the numerator of $V_0$ gives $-N+3H\dot f+4(1-r_0)\beta H^2\dot H$. I get determinant $3-r_0^2M_0^2h_0^2-6M_0(1-r_0)v_0$. Use $2\alpha T_0/\beta\le T_0/2$ at $K_0=1$, not equality. Concavity tests the two ends and the join; there $587+768j\ge395$ and $27/64-3j/4\ge21/64$. The intercept falls at fixed join as $M_0$ rises; at $513/200$ the remaining margin is $606549/419430400>0$. With bounded entries, positive bounded $f$ and both affine tails the reciprocal argument is valid, including a small improvement beyond $4617/2339$. At $189/95$ the two-jet combination has discriminant $20^2-4(59)(7)<0$; it defeats constant multipliers, not spacetimes. The appendix verifies the non-power bounce, including $\rho'=-3w_b$ in $y_b$, and a concavity ceiling $2.492963672$ rounded upwards. Its existence lowers the upper bound below $8/3$, not an optimizer. The power examples do **not** justify a uniform derivative lower bound on all powers (see [R23v3P1–2](../../logs/054-review-frw-anec-classification.md)).

**§4, regular-strip equality.** A line on the full sphere implies $L\le\pi$ by the antipodal distance bound; a cut alone does not supply this. For each $m>\sqrt{S_X}$, $\arcsin(v/m)$ has derivative of magnitude at most one. Passing to the limit in the two-point inequality, an attained maximum of $X$ at $H=0$ requires two distances at least $\pi/2$, and equality pins the entire angle to $\pi/2-|\eta|$. Thus on a noncosine an attained maximum has $Y=0,H\dot U\le0$. Otherwise penalize by $\varepsilon\sqrt{1+t^2}$: the escaping maximizers have $H^2\to S_X>0$, $Y\to0$ and $\limsup H\dot U\le0$. This last sign matters since the density contains **positive** $6a_H H\dot U$. Hence WEC gives $\beta S_X\le1$; independently the Ricci products give $3\beta S_X\le A$. Without the global equality step the bounce estimate $YU\ge-X^2$ alone is insufficient.

For $\chi\le2$ the unshifted coefficient sign suffices. Up to $41/16$, $12(1-2/\chi)\le108/41<3$ in the positive-$C$ WEC case; the amplitude estimate is smaller. Thereafter the shifted square completion uses **both** $X\le S_X$ and $v^2\sec^2\eta\le S_X$. At $17/6$ and $51/2$ respectively, $4-17/(2\chi)$ is $1$ and $11/3$, multiplied by at most $1$ and $3/11$. The surviving $a_Hv^2/2$ is strictly positive inside. Both endpoints pass analytically, not by invoking strict A07j clause 5 at equality. The regular strip and $B_H$ limits, not just the $B$ limits, matter here.

**A09b.7, lines 293–299.** If $CX>1/2$ at any point, orient toward $H\ge0$; $\dot H=Y+v^2$ stays uniformly positive there by the floor and $\dot X=2HY\ge0$, including departure from $H=0$. Eventually $\dot H\ge CH^2/(4a_H)$, impossible. Thus $CS_X\le1/2$, $Y\ge-1/(4a_H)$. Lipschitz $v$ on a finite strip has limits, necessarily zero by infinite cosmic time. Consequently $vT$ stays bounded and the angle argument gives $\Xi\le6S_X$, **not** $6X$ pointwise. Even allowing equality in (6) leaves $B'\ge4a_HY^2$.

There is no hidden $r\to0$ premise: the nondifferential remainder in $B+2a_Hr$ is $O(v)$ even at a pole because $v^4T^3=v(vT)^3$. If $B<0$ anywhere, then $r\ge c_r>0$ sufficiently far left. Write $M_u=\sup|u|$. The interval of length $v(\eta)/(2+2M_u)$ lies before any fixed nearby interior cutoff for all sufficiently early $\eta$, and $v$ is at most twice its initial value on it. Integrating $(Y/v^4)'=r/v^6$ **toward** that cutoff yields
$$Y(\eta)\le O(v^4)-\frac{c_r}{64(2+2M_u)v},$$
contradicting the lower bound. Reflection changes every term of $B$ in sign, ruling out $B>0$. Thus $Y=0$; two zeros and positivity force the full cosine. This proof needs $C>0$, global unshifted NEC, the full round line and the whole cosmic axis, not a selected hemisphere line on a longer slab.

**Additional analytical observation, not a receipt.** For the amplitude branch alone on a whole cosmic axis with a full round line, bounded Ricci products at $\beta>0$ bound $X$ and $Y$ separately by taking linear combinations of the two eigenvalues. The same Lipschitz and escaping-maximum arguments then require no bound on $\dot Y$. Once the appropriate bracket is nonnegative, the preceding endpoint contradiction works also for $B_H$ since $v^2W^2T=O(v)$, the shift is odd, and $Y$ is bounded below. Thus no independent derivative-end assumption seems needed there. Do not infer this from WEC alone or cite it as part of the frozen result.

## 3. Physical interpretation and regime

**Source convention, R19v3M1/P1.** With inverse-metric variation and compact support, integrating by parts gives $2RR_{ab}-g_{ab}R^2/2+2(g_{ab}\Box-\nabla_a\nabla_b)R=-H^{(1)}_{ab}$. Multiplying by the stress factor $-2\kappa$ and then $8\pi G_N$ gives $\Delta\alpha=-96\pi G_N\kappa$, $\Delta\beta=0$. The Weyl test gives $-12\kappa\Box R$ before absorption, e.g. $-2592\kappa$ for flat $a=t^2$ at 1. This fixes v3. The traces are $-6\Box R,E_4/2$ with $E_4=24X(X+Y)$; at fixed trace source and $\beta=0$, the linear trace operator has mass squared $-1/\alpha$, not a stability spectrum for arbitrary residuals.

With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, absorbed stresses are inverse length squared; the coefficients are length squared. In units $\ell_P^2/(360\pi)$ the real scalar, Majorana and vector pairs are $(1,1),(3,11/2),(\nu_v,62)$, $\nu_v=-18$ or $12$ [12–14]. A Dirac counts twice. A full $\kappa=m_c/(1152\pi^2)$ shifts $+12$ to $-18$ for one vector per copy; compensate on the gravitational side to preserve the equation if merely changing subtraction. On the Einstein static universe the vector density in the corresponding units divided by $a^4$ is $132$ versus $222$; shifting only the local comparison fabricates a $-90$ offset. For a cosine $H^{(1)}=0$, so changing $\alpha$ at fixed $\beta,h$ changes admission, not that tensor. With a cosmological source [14, (4.6)] gives $h^2=(1\pm\sqrt{1-4\beta\Lambda/3})/(2\beta)$; their divergent plus branch is explicitly rejected. No such order selection was applied to the five recipes.

For $(12,0,1)$ the two numerators are $(-6,74)/(24,74)$; for $(8,0,1)$ they are $(-10,70)/(20,70)$. The $-18$ pairs give $\chi=37/3,7$ respectively. Solving the first segment intersection gives $u_*=2044287/98150000$; the latter starts at $0.03282$. The appendix recovers $m_c\ell_P^2(H_\infty^2,R(0))=(3.926022,113.131369),(3.711855,129.069015)$ rounded. At least 114 or 130 copies merely put the central scalar below one. Neither is a peak guarantee nor a smallness theorem. At fixed shape, $F,A,D_j$ do not improve. The $+12$ unshifted list cannot have negative $\alpha$; under $-18$, if $\alpha<0$ then $\chi\ge62/18=31/9>17/6$ by nonnegative counts. Thus **the WEC cutoff excludes no such unshifted list**. The half-floor is a different obstruction. Neither prescription gives the mirror's negative $\beta$.

The non-power flat bounce and the $2/3$ power both have $\beta/\alpha=9/4$, possible with $(28,0,1)$ in the $+12$ scheme or $(82,0,1)$ in the $-18$ scheme. In the former, $\alpha=m_c\ell_P^2/(9\pi)$, so $H_\infty^2\ell_P^2$ is $9\pi(33/160)/m_c$ or $2\pi/m_c$ respectively and $\sup R\ell_P^2$ belongs to $9\pi(2.4929,2.493)/m_c$ or equals $24\pi/m_c$. The $F=0$ power has $\beta=0$, impossible for these nonempty lists. These are coefficient comparisons only. Deleting $\alpha$ on the same closed geometries makes $F(0)<0$; it is **not** reduction of order.

**Joint bounds.** The independent rational calculation below verifies every paired endpoint and both derivative obstructions. In addition to the abstract numbers, $\sup 2\beta X$ lies in $(1.06,1.20]$ or $(1.22,1.30]$, and $\sup|\alpha R|\le0.77$ or $1.20$. The two derivative lower tests are point evaluations against a proved global denominator, not measured maxima. Replacing the length by $\sqrt{|\beta|}$ multiplies them by $\chi^{j/2}$. The center lower bounds $C\Xi(0)>27/5$ and $>5$ use paired $b_*-2u_*$; the first widened left endpoint gives $123075/23716<27/5$. The vanishing $vu,v^2T,r,B$ terms justify (7); $\int Y=\int W^2>0$, whereas $\int FY=-\int N/2<0$, not a pointwise sign. The true polynomial minima at 1 are in the output. No optimizing search or sharp stress extrema inferred.

| Other tests | $A$, $\inf F$ | $D_1,D_2$ on the $\alpha$ scale and joint verdict |
|---|---|---|
| Flat zero-coupling controls | $0,1$ | Degenerate scale, no evidence of slowness; no residual-NEC negative line |
| $H=t$ cut; $H=-t^3$ | $9/4,1/4$; unbounded, $1$ | Zero; undefined. Both fail |
| Static flat | $0,1$ | Zero; passes, zero integral |
| Cosine or exponential | $h^2\max(12\lvert \alpha\rvert,3\lvert \beta\rvert),1-Ch^2$ | Zero; small rates can pass, zero contraction |
| Einstein static | $a^{-2}\max(6\lvert \alpha\rvert,2\lvert \beta\rvert),1-2(\alpha+\beta)/a^2$ | Zero; large radius passes, no full line |
| Two cosh powers in order | $3,0$; $8/3,-8/9$ | $(4/(3\sqrt3),2)$; $(4/(3\sqrt6),1)$, both fail |
| Non-power | $(2.4929,2.493),-241/320$ | $D_1^2>0.34,D_2\ge1.2138885$; fails |

**NEC/WEC/DEC/SEC**, globally in that order: 1 holds, 0 fails somewhere, ? not fixed. Put $V_g(d)=(1,[d\ge0],[d\ge0],[d\le0])$, $d_s=(\alpha+\beta)/a^2$.

| Geometry | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Static flat | 1111 | 1111 | 1111 |
| Cosine, exponential | 1110 | $V_g(1-\beta h^2)$ | $V_g(\beta)$ |
| Einstein static | 1111 | first three $[2d_s\le1]$, last $[d_s\le0]$ | all $[d_s\ge0]$ |
| Five closed rows; both flat powers; non-power | 0000 | 1110 | 0000 |
| Five spatial mirrors | 0000 | 1001 | 0000 |
| Zero-coefficient cosh and sinusoidal expansion | 0000 | 0000 | 1111 |
| $H=t$ on the cut | 0000 | 1101 | 0000 |
| $H=-t^3$ | 1100 | 0000 | 0000 |
| Whole-axis smooth I | 11?? | ???? | ???? |

The WEC repair is necessary: $Y\le0$ excludes $k<0$ on the whole axis (past expanding orientation eventually gives $\dot a^2\ge-k/2$), hence $3X\ge0$. At $H=-t^3$, $3t^6,6t^2$ fail total DEC near zero and SEC late; Minkowski shows none of the question marks is a universal failure. On the $H=t$ cut $N=1$, $\rho=3/4-3t^2/2$, so DEC fails near the cut but SEC holds. At a negative total contraction under residual NEC, $T^Q_{ll}\le G_{ll}<0$ compares **that contraction**, not norms. An unspecified quantum state has ???? for its own stress, not the model entries.

The five residuals obey $\widehat\rho\ge1.9,\ 2\widehat\rho-\widehat N\ge3,\ \widehat N/(1-\xi)\ge10^{-6}$, not a scale-independent density floor. Positive tail density and $N\to0$ defeat SEC. On the mirror, density $p$ is negative near the ends, pressures $(\rho,-p,-p)$ and SEC sum $\rho-p\ge0$. The positive analytic periodic derivative $d\phi/dz=\sqrt{\widehat N/(1-\xi)}\ge10^{-3}$ has an invertible primitive on the real axis; the field itself is not periodic. Conservation at finite times supplies the canonical equation. Use $V=\rho-N/2$ and mirror potential $-V$, giving $D_{ss}=\rho$, $D_{ij}=-p g_{ij}$. For the non-power example $H=\sin z_b$ gives $d\phi/dz_b=\sqrt{2w_b/P_{b,0}}$ with positive bounded analytic numerator and denominator. These are separate realizations after choosing a geometry, not one fixed theory. Physical field and potential divide by $\sqrt{8\pi G_N}$ and $8\pi G_N$ respectively. None realizes the model term.

## 4. State dependence and a signed stress test

At fixed trace, homogeneity, isotropy and conservation leave exactly the density $C_r/a^4$ with pressure one third as large. Thus $N_r=N-4C_r/(3a^4)$ and $C_*=3\inf a^4N/4$. A nonnegative transfer itself passes all four tests. On the five profiles $p\le0$; for $0\le C_r\le C_*$, $p_r\le0$ makes residual NEC equivalent to DEC and the table is unchanged. Above threshold the residual is 0000. Do not assume strict monotonicity of the reconstructing scalar at equality. On the cosine or zero-sum powers any positive transfer fails; in the non-power example $2P_{b,0}(1)=4.486>4$ does the same on the tails.

For the closed rows $\gamma_r\le10^{-7}$ with $\gamma_r\ge0$ works because $(4/3)10^{-7}(1001/615)^4<10^{-6}$. The common bounce ceiling is below $0.004358$; $0.005$ fails. I also checked (15), not just the center: the endpoint parts-per-million floors are in the output. At fixed point, division by $b_*$ reweights by the endpoint contributions to $b_*$, so the fractions, **not their minima**, interpolate. The two crossing upper tests for $K=760$ and the interior weight $7381/10000$ give $8875<10^6\max(C_*/\beta)<8876$. In absolute units I get $804467<10^9\min\gamma_*<804468$ and $2853624<10^9\max\gamma_*<2853625$ with $\gamma_*=\sigma^2 C_*$. The 3900 ppm failure at $K=616$ and 4000 ppm success on the other four rows are recipe-specific, not a radiation budget furnished by any state.

**Independent adversarial control, R19v4P4.** For positive transfers, NEC of the changed residual implies NEC of the original, so the original fixed-law exclusions still bite. Not so for arbitrary negative transfers. In fixed length units take $\alpha=-1,\beta=7$, $h=1/100$, $d=1/1000$, $x_c=\cos^2\eta$ and
$$v=h\cos\eta(1+d x_c^2),\qquad -\pi/2<\eta<\pi/2,\qquad C_r=-1000.$$
Then $H=h\sin\eta(1+5d x_c^2)$, $Y=-h^2d x_c^2(1+d x_c^2)(20-24x_c)$ and $W=-4hd\sin\eta\,x_c^2$. Since $v$ vanishes linearly the cosmic and affine tails diverge. Shorter-than-antipodal arcs minimize, the full round product is Cauchy, complete and smoothly inextendible by the speed argument below. $\mathcal I=-2\int W^2d\eta<0$ converges absolutely. The last code block verifies $F>0.99$, $A<0.003$, both relative variations $<0.1$ even at length $\sqrt7$ using the central value as a **lower** bound on the denominator. Unshifted $N(0)<0$ in conformal time; **only** $D_r$ has $N_r>0$, $p_r<0$ at every finite time. The original $(G,D,T^Q)$ give $(0000,0000,0000)$ by the center; the reassigned triple gives $(0000,1110,0000)$, with SEC failure by continuity near the poles. The removed negative radiation alone is 0000. This is an algebraic stress reallocation, not a free-field state, and its residual is not assumed to have a smooth global scalar potential. It leaves (8) intact but changes (1)–(2). This is why a trace-only application would be false.

## 5. Domains and maximality

The flat exponential has finite past affine time despite the entire cosmic axis; the embedding of §3 extends it to de Sitter. The open $H=t$ interval can be continued as a metric beyond the cut, but $F=1/2-t^2$ loses the required sign. The full bounces have $a\ge1$ and complete Euclidean slices. Constant spatial momentum norm $a^2|\dot{\mathbf p}|$ and the signed geodesic norm bound both speeds, hence position and velocity over finite affine intervals. The same argument uses compact spatial slices on the sphere. Tangent-bundle continuation covers **all** geodesics. A short geodesic to a frontier point in a convex normal neighborhood excludes a proper connected smooth same-dimensional extension. This is not a low-regularity assertion.

In the closed profiles $L<\pi$ and $a\ge K/(1001\sigma)$. At any two designated points the full spherical distance is $\Delta\eta$; an absolutely continuous timelike-a.e. competitor would have spatial length strictly less. This persists on the full sphere. Other rays can cross the hemisphere equator in arbitrarily short finite affine time; diamonds near it escape. On the full round and Euclidean products the conformal speed bound gives Cauchy slices. No single global pullback for the sphere is inferred.

The mirror sector line has $d\ell=(b/y)^2d\tau=b\,ds$ at $y=\sec\eta,\tau=\tan\eta$. The separate ray $s=0,\tau=y$ reaches $y=\infty$ in finite affine time; diamonds also escape toward $y=0$. These are different defects. In the universal-cover extension, $\zeta=0,T_g=\eta$ still realizes round spatial distance. For the parallel fiber momentum with signed square $J_m$, $Z\cdot Z=-1$ implies **$Z''=J_m Z$** in fiber affine time; the sign is positive. The normal speed and fiber reparametrization rate are bounded, so the lifted fiber and full geodesic continue. This extension is complete and smoothly inextendible, but a diamond of central time span $>\pi$ escapes toward $\zeta=\pi/2$. No global hyperbolicity or vacuum boundary prescription follows. These are analytical statements; a proper open chart image is not a proper map into the extension.

## 6. Primary comparisons

I opened the linked versions at the following passages, numbered as in v4. These comparisons do not depend on abstracts.

1. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2), p. 2 (1.1), p. 4 Theorem 1.6(i) **and next paragraph**, pp. 15–16 (4.5), Lemma 4.2(2) at (4.7), p. 20 proof before (5.4). At finite synthetic five the printed statement exempts weighted completeness, but the proof uses it. Their weight $-\log f$ would require both $\int f\,d\ell$ tails. Positivity alone is not that argument. No assertion of a false theorem.
2. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), pp. 14–15 (25)–(27) and null contraction: horizon entropy expansion, positive action derivative and matter NEC. On full smooth flat slices with $\beta=0$, global $f>0,N\ge0$, and one two-sided complete nonzero null geodesic, all rays share the affine tails and straight conformal lines are achronal. The direct proof uses $3(\theta^2/2+v_f^2)-(\theta+v_f)^2=(\theta-2v_f)^2/2$, forcing zero by reciprocal comparison. At nonzero $\beta$, $2\beta X R_{ll}/f$ spoils the weighted sign inference.
3. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2), pp. 4–5 (2.6), Theorem 1 (3.4)–(3.5): full flat/open slices, both affine tails, total Einstein integral, boundary term and joint liminf versus independent endpoints.
4. [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4), §VI Theorem 1 p. 11: smooth Bianchi I with complete generator and geometric convergence on it **and** some unit direction in the momentum kernel at each time. Flat isotropy supplies both after I.
5. [Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094v3), §5.2 p. 16 Fig. 6: square de Sitter versus tall spherical diagrams; not a residual-NEC theorem.
6. [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021v2), p. 11 Corollary 1: global hyperbolicity, compact Cauchy surface, geometric NEC, null completeness and genericity. De Sitter lacks genericity.
7. [Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131v1), p. 3 Theorem 1.2: four-dimensional globally hyperbolic asymptotically de Sitter vacuum, positive cosmological constant and line between conformal infinities. An **open subset** containing a Cauchy surface; global identification requires more.
8. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1), p. 6 Theorem 1: connected complete zero-null-curvature base, bounded $C^2$ function and rescaled geometric convergence. Here the full-strip function would be $\log(\cos\eta/v)$; not a residual or short-strip criterion.
9. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2), p. 2 (4) and following text: reversing signature swaps potential and slice curvature in Einstein–scalar theory, not a transport theorem for quantum states.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2), pp. 10–11 (10), p. 15 (21)–(22), p. 17 (24)–(25), note 6: AdS interval, interval-dependent Casimir term and no finite curvature-square term; our law supplies no such boundary data.
11. [Nakayama](https://arxiv.org/pdf/1211.4628v1), p. 4 counterterm and p. 5 (16)–(18): removes derivative anomaly for spatial monotonicity. No error allegation about (15).
12. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), pp. 9–11 (3.2), (3.4)–(3.9) and following discussion: traceless state part, $-a_E E_4+d_E\Box R$ on conformally flat metrics, Majoranas, adjustable $d_E$.
13. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4), pp. 7–8 (2.6)–(2.11), (2.13)–(2.16) and following text: Dirac count, $-18$ point splitting or zeta versus $+12$ dimensional, Euclidean counterterm, vacuum integration constant $\alpha_{\rm HHR}/2$ in their notation. P. 11 (2.27)–(2.28) gives a closed cosh continuation, not the wall.
14. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), pp. 9,12,14–16 (2.13a,b), (3.2a–d), (4.1)–(4.6): same first tensor, opposite third with compensating sign, $+12$, closed conformal vacuum **plus** radiation. Their M1 substitutes classical derivatives. See P3; no independently constructed state or fluctuation bound.
15. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1), pp. 11,13–16 (2.10)–(2.13), (3.6)–(3.15): expandable branches, radiation and cosmological constant, division by nonzero speed at (3.8). Expanding (3.12) with (3.13) gives a minus forcing $-\widetilde\alpha_3/\widetilde a_0^6$, not the plus in (3.14). Do not use this numerical correction. [Journal version](https://doi.org/10.1103/PhysRevD.47.1339) unchecked.
16. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), pp. 2–3 Condition 1 and qualifications: self-consistency, complete achronal ANEC and curvature well below Planck; not an arbitrary conserved split.
17. [Santos et al.](https://arxiv.org/pdf/0708.0411v2), pp. 2–3 (6)–(8), (15a): Jordan Hessian, positive divisor and separate inequalities, opposite displayed flat scalar sign. The single-coefficient projection is a structural comparison only.
18. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI: perturbative constraints when corrections must be small, with an explicit matter caveat to vacuum reasoning.
19. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6), pp. 3313–14 (18)–(24), (26)–(29), §V: linearized vacuum flat-space perturbative modes, not curved-history or all-order stability.
20. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954–55 (1)–(10), pp. 1957–58 (30)–(38): the derivative bracket in (9) expands to $2H\dot U-YU$, last square $X^2$, giving $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ at that equation. The unreduced zero-$\Lambda$ branch has $h^2=1/\beta$; the matterless perturbatively expandable branch instead gives $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ through first order. Reconstructed scalar matter is not that source.
21. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695, as in P1. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf), pp. 438–40 (1)–(2),(6)–(7): $+---$, photon weights $62,-18$, first-order perturbations with a nonlocal term and flat tensor-mode specialization. Neither replaces a missing original.

**S11a/a.1 still held.** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712) returned 401/403 at publisher or full-text endpoints. [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) yielded HTML/403, no primary equations. No priority inference; obtain authorized full text. S11b, b.2 and b.3 addressed as above; b.1 journal comparison still open.

## 7. Proof evidence and chronology

I checked the [public untruncated tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/224102343a2c39b59572ab8c65d300fd08bbb081?recursive=1) at `224102343a2c39b59572ab8c65d300fd08bbb081` against recomputed blob IDs for **all 99 files** across both checkouts, including imported modules. I compared each receipt SHA-256 map and SHA256SUMS to its files, each accepted exit-zero Challenge/Main pair, and each proposition in Main. I also retrieved the public A09b [target](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean), [proof](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) and [records](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/receipts.json) separately. Hashes in that order: `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c` (also the UTF-8 fence with final LF), `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`, `142dff53681db29539101109deedd73c90cddfd1ad165b3123aab1f35a40db49`.

| Local project | Challenge / Main SHA-256 prefixes | Recorded plain / paranoid |
|---|---|---|
| [A09b](../proofs/anec-frw-rigidity-kernels/Challenge.lean) | 7073ea57295c / 163415add80a | 150 / 152 |
| [A08a amplitude](../proofs/anec-small-curvature/Challenge.lean) | 3d5bbc73cff9 / f66adb512774 | 79 / 91 |
| [A08a coupling](../proofs/anec-effective-coupling/Challenge.lean) | 1407629e2791 / c8a4109196d2 | 57 / 58,60 |
| [A07d](../proofs/anec-m2-gh-6/Challenge.lean) | 33f2db47a6c6 / 42e3159deaa4 | 146 / 148 |
| [A07j](../proofs/anec-m2-gh-7/Challenge.lean) | 2df5523797ad / d695ff73807c | 160 / 167 |
| [A03 closed](../proofs/anec-effective-coupling-wide/Challenge.lean) | 27848f7b387b / 8afe4e9689c0 | 120 / 121 |
| [A03 spatial](../proofs/anec-effective-coupling-static-wide/Challenge.lean) | 94eebbe78717 / b9125fd73d71 | 123 / 128 |
| [A03f](../proofs/anec-effective-coupling-wide2/Challenge.lean) | 0af3d1e8e98b / 4f6b9ac3bd18 | 155 / 161 |

- [A09b Main](../proofs/anec-frw-rigidity-kernels/src/Main.lean) 10–29, 73, 428, 478, 578ff matches Challenge 39–61: pointwise `HasDerivAt`, independent jets, conditional signs in I, unconditional identities and globally conditional `Antitone` and constant case in II. No geometry, matter, ends or state. A08a targets 291–305 and 270–285 include the law, component equation and complete nonzero geodesic, not achronality or integrability for staticity. A07d 49–72 and A07j 62–95 use interior jets, strict inequalities and two limits, not the new global endpoint deductions.
- A03f target 48–64,103–134,158–237,246–281: smooth Lorentzian chart, timelike time gradient, conserved symmetric split, full field equation, one smooth conformal pullback, pointwise Schouten remainder, affine real domain and nowhere-zero tangent, absolutely continuous timelike-a.e. competitors, integrable **total** contraction. The negated universal implications are not statements of DEC or extensions. In [closed Main](../proofs/anec-effective-coupling-wide/src/Main.lean) 4413,4475–77,5647–48 the successive sine/cosine pairs are $(\tanh x_i,\operatorname{sech}x_i)$; multiplying later coordinates by earlier cosine factors gives the diagonal prefix products and maps the line to $(\cos\eta,\sin\eta,0,0)$ in pole-first order. [Spatial Main](../proofs/anec-effective-coupling-static-wide/src/Main.lean) 3066,3882 uses $y=\exp(x_2)$. Original row polynomials/rates at 6520/6552,7177/7209,7821/7853; new layers [Pa](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2PaLayer.lean) and [Pb](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2PbLayer.lean) 14/46, [split Main](../proofs/anec-effective-coupling-wide2/src/Main.lean) 285/352/425/492 agree. The 27-module split is not failed monolith 177. Its successful submission trail remains missing.
- Lean `v4.35.0`, both implicit options false; [configuration](../proofs/anec-frw-rigidity-kernels/comparator.json) `Challenge` → `Main`, `FRWRigid.frw_rigidity_kernels`, nanoda, only `Classical.choice`, `Quot.sound`, `propext`. [Receipts](../proofs/anec-frw-rigidity-kernels/receipts.json) report nanoda and lean-default plus leanchecker-paranoid, lean4lean, con-leche and con-ron for paranoid. All nine [manifest](../proofs/anec-frw-rigidity-kernels/lake-manifest.json) package arrays match across projects; Mathlib input tag `v4.35.0` vs [Lake](../proofs/anec-frw-rigidity-kernels/lakefile.toml) request and resolved `56a005855ea17e0b0958f73ec801ae140b0a1679`. Other resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Preserve the stale-manifest warning and lock, not a re-resolution.
- The [public manuscript history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md&per_page=12) yielded SHA-256 prefixes `0be3e735` (Dec 12 07:22:02 UTC), `6e2bf001` (19:14:16), `e26a754d` (Dec 13 03:30:07); v4 not established there. The [Challenge and Main backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-frw-rigidity-kernels) was joint at 09:11:40 on Dec 12. The reported earlier 06:13:09 creation → attempt 187 at 06:13:37 → finishes 06:14:28/06:16:59 is not an authenticated public ordering. [Replay notes](../proofs.md) distinguish exported inputs from historical import bytes and checker builds. No proof jobs run; raw logs, pre-backfill history and absent submissions are **internal-only or missing, not publicly replayable**. Obtain an independent pinned clean replay and retain outputs.

## 8. Request dispositions on this digest only

| Requests | Disposition |
|---|---|
| R19a,a.1; R19b/M1/P1; R19c,d | Addressed in abstract, §§2–5 and [1]–[11]; sign countercontrols, direct proof, geometric qualifications and distinct center bounds checked above. |
| R19M2/P2/P3; R19M3/P4 (including A09b aliases) | Addressed: paired bounds, both proper normals, three tensors, separate realized scalars and extensions, §§3–5 above. |
| R19v3M1/P1, M2, M3/P2, M4/P3, P4 | Fixed: full action and Weyl factor; whole-axis global signs and affine tails, (3) also at zero, existential rows; 11??; three projects, wall signs, widened abstract and proper distance, distinct angle and potential symbols, numbered use-site references; state sensitivity and fixed trace. Minor v4 items §1. |
| R19e, R1, R12e, R16a, S12b | Public inputs and reduction checked; chronology and clean replay held, §7. |
| R19f, R8, S12a,c | This independent physics check only; require separate matching correctness report and independent human specialist before submission. No sibling clearance. |
| R2–6 | R2 numerical abstract, schemes and scales pass subject to P3 recommendation. R3 joint tests, R4 cuts, R5 tensor table, R6 sphere pass here only. No disposition of other charts. |
| R7,R9,S10a–e | Keep as supporting scalar proof, full flat-first six-column synthesis in R23; one law and map, physical dictionary with gaps, cosmology not propulsion or pipeline. Template and numbered comparisons present; P2 notation. S10.1–10 respectively map to R3, R7, R9, R1, S12, R2, R5, S10e, S11, S10c. |
| R12a–d,M1/M1.1,P1–2; S03a–e,e.1 | Trace, rank, Ricci conversion, state and boundary comparisons, periodic derivative checked. S03.1–4: floors, maxima, DEC, counts. .5–6: mirror justified by boundary and SEC contrast, appendix optional. .7: actual $q$ minima and sufficient margins only. Original search and sharper transformed minima not reproduced; do not claim optimization. |
| R14a,a.1,b,c,M1,M2.1–3,P1–2; S08a–e | Complete flat chart, overlap and exponential cut; bracket vs method-only limit; bounded vs integrable negative corner; A02 drops homogeneity, A03 drops flatness and smallness. Numbered sources present. No sharp threshold. R14v3M1–2/P1–3: strict improvement, no necessity of coefficient signs, non-power and transfer checked; additional flat dictionary above. S08.6 remains S11a. |
| R16b–f,P1–3; A07d.2/A07j | Genericity, open subset, log rescaling, shorter strip, both limits, translated source and bound comparisons checked. Dedicated A07d abstract, shifted-cut SEC and unrelated polynomial corrections remain there. |
| S01a–d/R10; S02a–d,d.1/R11 | S01: no imported 18 maximum or static cover, no alleged erratum, null comparison only. S02: no A02 width, extension proof, massive state, pulse optimum or new sign cell inferred; analytic boundary test ansatz-specific. |
| S04a–d/R13; S05a–d/R15 | Tuned open negative-coefficient vacuum row only; no ODE scale, arbitrary-$\Lambda$ identification, stability or heading disposition here. No P05 metric, angular/trace corollary, extra quadratic sign, density, axis or mode claim. R17–18 separate. |
| S11a,a.1,b,b.1–3 | Primary checks and holds §6, including P1. No transfer of [R23](../../logs/054-review-frw-anec-classification.md) ratings. |

## 9. Independent calculation, executed

Isolated Python eval, standard library with assertions enabled; equivalent command `python3 -` with this block on stdin. No project code executed. This is exact arithmetic until the decimal printouts and Planck conversions, **not Lean**. In block one $x=\xi$, `i,j` are **twice** the endpoint ratios, `d` is $Kq$, `h/d` is $H/(\sigma\tanh(\sigma t))$. `X,Y,U` have denominator `d²`, `rho,ne` denominator `d⁴` where `ne` is the scaled null sum divided by $1-x$. Thus `g/den` is the pointwise absolute ceiling on $\gamma_r$ and `f/den` the ceiling on $C_r/\beta$. The subdivision uses homogeneous sums with a common positive power of two and reversed right cell; early positive cells stay positive on subdivision. Couplings enter affinely before fraction reweighting. The tensor grid sets $a=1$ at an event by rescaling the reference metric, `V` is $\dot H$, `L1,L2` the two derivatives of $U$. After the connection step in §2 the polynomials have separate degrees at most $4,2,2,1,1$ in those five grid variables starting with $H$; the three coefficient entries are constant, $\alpha$, $\beta$. The flat block reuses `x` for $y_b$. In the final **different-law** block `x` is $x_c$, `J` gives the derivative divided by $\sin\eta$, `T` the second proper derivative. The tested first-derivative square retains $1-x$. Initial scratch errors in the doubled-ratio reciprocal and in dropping that sine factor were corrected before the reported results.

```python
from fractions import Fraction as R
from math import comb, pi
from itertools import product, zip_longest
class P(tuple):
 def __new__(cls,v):
  a=list(v) if not isinstance(v,(int,R)) else [v]
  while len(a)>1 and not a[-1]:a.pop()
  return super().__new__(cls,a or [0])
 def __add__(p,q):return P(a+b for a,b in zip_longest(p,P(q),fillvalue=0))
 __radd__=__add__
 def __neg__(p):return P(-a for a in p)
 def __sub__(p,q):return p+-P(q)
 def __rsub__(p,q):return -p+q
 def __mul__(p,q):
  q=P(q); z=[0]*(len(p)+len(q)-1)
  for i,a in enumerate(p):
   for j,b in enumerate(q):z[i+j]+=a*b
  return P(z)
 __rmul__=__mul__
 def __pow__(p,n):return p*(p**(n-1)) if n else P(1)
 def d(p):return P(k*p[k] for k in range(1,len(p)))
 def __call__(p,t):
  z=0
  for v in reversed(p):z=z*t+v
  return z
 def bern(p):
  d=len(p)-1
  return [sum(p[j]*R(comb(k,j),comb(d,j)) for j in range(k+1)) for k in range(d+1)]
def check(p,depth=3,strict=False):
 def sub(b,n):
  if min(b)>0 or (not strict and min(b)==0):return
  assert n>0 and min(b[0],b[-1])>=0,(min(b),n)
  l=[];r=[]
  while b:
   l.append(b[0]);r.append(b[-1]);b=[a+c for a,c in zip(b,b[1:])]
  for s in l,r:sub([z*2**(len(s)-1-i) for i,z in enumerate(s)],n-1)
 sub(p.bern(),depth)
x=P([0,1]);e=1-x
rows=[(680,[-820,485,-446,289,-129],2631,1813,20,28,4799,5092),
(760,[-558,223,-195,109,-57],2229,1517,28,40,8527,7070),
(821,[-388,101,-88,38,-24],1759,1238,40,56,8111,5996),
(616,[-1080,868,-980,1035,-1008,669,-235],3282,2609,14,17,3653,3627),
(615,[-1069,817,-890,898,-850,550,-194],2674,2212,17,20,5570,6018)]
for K,c,l,r,i,j,lo,hi in rows:
 q=P([1000]+c); d=K*q; h=d-2*e*d.d(); a=d**2; b=a**2
 def J(z,n):return z.d()*d-n*z*d.d()
 X=x*h*h+e*q**4; y=h*d+2*x*J(h,1)-q**4;Y=e*y;U=Y+2*X
 m=R(Y[0],a[0]); L=sum(R(v*comb(2*t,t),4**t*K) for t,v in enumerate(q))
 assert m>0 and L<1 and max(q.d().bern())<0 and q(1)>=100
 for v in (m*a+Y,m*a-Y,U,X+Y,3*X+Y):check(v)
 D=2*e*J(U,2); Z=2*e*J(Y,2)
 fl,fu,xl,xu,ru,al,au,d1,d2,cm=([65,4,106,120,77,18,21,24,15,54] if len(c)==5 else [100,9,122,130,120,20,23,30,37,50])
 fractions=[]
 for u,w,ppm in [(l,i,lo),(r,j,hi)]:
  u=R(u,100000); B=u*w/2
  F=a+2*u*U-2*B*X
  rho=3*X*a-3*B*X*X-3*u*Y*U+6*u*x*h*D
  ne=-2*y*F-2*u*(D*d+2*x*J(D,3)-2*x*h*J(U,2))
  assert J(rho,4)*2*e+3*h*e*ne==P(0)
  for p in (10000*F-fl*a,xu*a-200*B*X,ru*a-600*u*U,au*a-30*B*(X+Y),au*a-10*B*(3*X+Y),10**6*ne-b,10*rho-19*b,2*rho-e*ne-3*b,rho-e*ne):check(p)
  t=R(27,100);s=R(4,25)
  assert 100*F(t)<fu*a(t) and 200*B*X(t)>xl*a(t) and 30*B*(X+Y)[0]>al*a[0]
  assert 120*(B-2*u)*X[0]>cm*a[0] and 2*B*X[0]>a[0]
  assert 10000*u*s*Z(s)**2>(d1*m*d(s)**3)**2 and 100*u*abs(Z[0])>d2*m*d[0]**3
  den=4*e*q**8; g=3*ne; f=g*R(1,B); fractions.append(f)
  check(10**6*f-ppm*den,7,True)
  t={760:R(117,1024),821:R(83,1024)}.get(K,0) if w==i else 0
  assert 10**6*f(t)<(ppm+1)*den(t) and 10**6*g(0)<4358*den(0)
  if K==616:assert 10**6*f(0)<3900*den(0)
  if K!=760:
   t=R(83,1024) if K==821 else 0
   assert 10**6*f(t)<8876*den(t)
  check(10**9*g-804467*den,3,True)
  if K==616 and w==j:assert 10**9*g(0)<804468*den(0)
  if K==821 and w==i:check(10**9*g-2853624*den,12,True)
  t={760:R(2113,20000),821:R(203331,2500000)}.get(K,0)
  assert 10**9*g(t)<2853625*den(t)
 if K==760:
  left,right=fractions; w=R(7381,10000); f=left+w*(right-left); t=R(2113,20000)
  assert 1/(2*((1-w)/i+w/j))==R(1400000,77857)
  check(10**6*f-8875*den,7,True)
  assert left(0)>right(0) and left(t)<right(t)
  for s in (0,t):assert 10**6*f(s)<8876*den(s)
 print(K,L,q(1),max(q.d().bern()),lo,hi,'pass')
# both normals, coefficients 1,alpha,beta by modes
for s,H,V,k,L1,L2 in product((-1,1),range(5),range(3),range(3),range(2),range(2)):
 # a=1 at event, intrinsic slice sectional curvature -s*k
 X=H*H+k; Y=V-k; U=Y+2*X
 rn=-3*s*(V+H*H); rt=-s*(V+3*H*H+2*k); scalar=rn+3*rt
 box=-6*(L2+3*H*L1)
 for z,(r,m) in enumerate([(rn,-6*L2),(rt,-6*H*L1)]):
  first=2*m-2*box+R(scalar**2,2)-2*scalar*r
  third=r*r-R(2*scalar*r,3)-R(rn**2+3*rt**2,2)+R(scalar**2,4)
  ders=(s*(r-R(scalar,2)),-first/6,-third)
  rho=(3*X,3*Y*U-6*H*L1,-3*X**2); N=(-2*Y,4*Y*U+2*(L2-H*L1),4*X*Y)
  assert ders==tuple(d-z*n for d,n in zip(rho,N))
print('two normals pass')
A=R(33,160);B=R(297,640); G=P([1790,146,103,63,66,75])*R(1,1000);g=e*G; h=g.d()
W=-1+2*B*x+A*(6*g+6*x*h+2*g*h+4*x*(h*h+g*h.d()))
rho=3*(x-B*x*x+A*(g*g-6*x*g-4*x*g*h)); F=1-2*A*(g+2*x)-2*B*x; S=6*A*(g+2*x)
assert rho.d()+3*W==P(0)
check(W-R(1,1000),2,True)
for v in (rho-R(3,2),rho-g*W,-h-1,h+3,-F.d(),-S.d().d()-R(1,10)):check(v,0,True)
t=R(87,100); y=R(1,4)
assert R(24929,10000)<S(t) and S(t)+5*S.d()(t)**2<R(2493,1000)
print('flat',float(S(t)),float(S(t)+5*S.d()(t)**2),F(1),float(A*(g(y)*h(y)/g(0))**2),float(-2*A*g(0)*h(0)),2*G(1))
M=R(513,200);print('slack',3-(3-R(21,1600))*(M*R(25,64))**2)
for K,m,u,j in [(680,6,R(2044287,98150000),820),(616,10,R(3282,100000),1080)]:
 z=360*pi*u/m
 print(K,round(z,6),round(6*(1+2*j/1000+(1000/K)**2)*z,6))
# A different law: assign a NEGATIVE traceless term to the model.
h=R(1,100); d=R(1,1000); p=1+d*x*x; q=1+5*d*x*x
X=h*h*(e*q*q+x*p*p); Y=-h*h*d*x*x*p*(20-24*x);U=2*X+Y
J=lambda v:-2*h*x*p*v.d()
T=lambda v:h*x*p*J(v)+e*J(J(v))
F=1+2*U-14*X
rho=3*X-21*X*X-3*Y*U+6*h*e*q*J(U)
N=-2*Y*F-2*(T(U)-h*e*q*J(U))
Z=-1000*h**4*x*x*p**4
Nr=N-R(4,3)*Z; rr=rho-Z
assert Nr[:2]==(0,0) and (J(rr)+3*h*q*Nr)==P(0)
assert N(1)<0 and Y(1)>0
for a in [P(Nr[2:]),rr-Nr,F-R(99,100),P(2*rr(0)-3*Nr(0))]:check(a,5,True)
for a in (6*U,21*(X+Y),7*(3*X+Y)):
 for sign in (-1,1):check(R(3,1000)+sign*a,5,True)
check(Y(1)**2*R(1,100)-7*e*J(Y)**2,5,True)
for sign in (-1,1):check(Y(1)*R(1,10)+7*sign*T(Y),5,True)
print('changed split',float(F(1)),float(N(1)),float(Nr(1)),float((-2*Y-N)(1)),float((-2*Y-N)(R(1,2))))
```

Observed output:

```text
680 174023/174080 379 -945/2 4799 5092 pass
760 194423/194560 522 -407 8527 7070 pass
821 52535/52544 639 -661/2 8111 5996 pass
616 1261335/1261568 269 -1603/3 3653 3627 pass
615 628277/629760 262 -558 5570 6018 pass
two normals pass
flat 2.4929631738502733 2.4929636716935337 -241/320 0.3410046434718836 1.2138885 2243/500
slack 606549/419430400
680 3.926022 113.131369
616 3.711855 129.069015
changed split 0.9989987998 -7.9903631791984e-07 1.2587710402093493e-05 -1.76368208016e-09 7.61610982656875e-10
```
