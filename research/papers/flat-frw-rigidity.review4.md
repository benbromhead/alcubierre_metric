<!-- review: correctness 6115e189b5a5905490e6e2e82265053adac4acdea9d6058e6b87ff297517b89d -->
# Flat FRW rigidity v3 — independent correctness report

**Agent verdict: revise; hold submission. Not peer review.** On the smooth whole flat chart with global residual NEC and both infinite affine ends, I find no counterexample to either recorded criterion ($9/11$ all signs, or positive $F$ with $\beta\ge0$), to the analytical $144/73$ bound, or to the new bounded-$H$ proof for $\beta+9\alpha\le0$. But §5's suggestion that the nonstatic infimum could equal $144/73$ fails: the same determinant estimate works at **$4617/2339>144/73$**. The $189/95$ obstruction is to a multiplier test, not to rigidity. The $8/3$ upper example is not small and slow. These are statements about a specified unreduced tensor, not a quantum state, a stability result or a globally optimal threshold. Independent clean replay, unresolved original-source checks and human QFT-on-curved-spacetime review remain outstanding.

**Evidence.** [Reviewed text](flat-frw-rigidity.md) SHA-256 `6115e189b5a5905490e6e2e82265053adac4acdea9d6058e6b87ff297517b89d`. I read [report 1](flat-frw-rigidity.review.md), [2](flat-frw-rigidity.review2.md) and [3](flat-frw-rigidity.review3.md), hashes `9e686da355e1`, `bffb97a5b47c`, `547c6c1af1a1` (prefixes), all on **v1**; none covers this revision. [Register](../../DISCOVERIES.md) `38d0588046bb830d5796f736b67af7b1782fe8de7088bae086a97fc76a4a5ce1`, especially lines 147–185, 525–543, 694–704, 833, 1202–1341, 1599, 1919–26, 2084–91, 2142–46, 2313, 2379. Comparison texts: [A09b](frw-classification.md) `e26a754dad89`, [closed](closed-frw-rigidity.md) `6d64882e3569`, [A02](small-curvature.md) `26d03a1e43ed`, [Track A](frw-anec-classification.md) `81a63e388cc7`. Their historical claims and dispositions do not transfer automatically.

| Notation in this report | Meaning |
|---|---|
| $G,D,T^Q$ | Einstein source, residual $G-T^Q$, prescribed local term |
| $a,H,d,U$ | Scale factor, $\dot a/a$, $\dot H$, $d+2H^2$; dots in cosmic time |
| $A,B,R$ | Mixed Ricci eigenvalues $3(d+H^2),d+3H^2$ and trace $6U$ |
| $\rho,p,N$ | Residual density, pressure and sum |
| $f,F,c_*,c$ | $1-\alpha R/3$, $f-2\beta H^2$, joint supremum in (4), chosen ceiling |
| $\ell,\theta,\sigma,m,Z$ | $d\ell=a\,dt$, $H/a$, $f'/f$, $4\beta H^2/(3f)$, $\sigma+(2-m)\theta$; primes in affine time |
| $\Psi,J,\Omega,b_9$ | (12) primitive, (13) numerator, $J/a^3$, $\beta+9\alpha$ |
| $T,M,K,r,s_m,\xi,\zeta,\Delta$ | §4.2 scale $c/(3-c)$, $4T/3$, capped ratio, cubic fraction, exponent, normalized $H^2,d$ and form determinant |
| $h,\nu,u,D_j$ | Inverse time, power, $\tanh(ht)$, §5 comoving derivative ratios |

## 1. Changes required and bounds

**R14v3M1 — substantive, §5 line 345; update the abstract, §4 and any downstream bracket.** There is a uniform gap above $144/73$, not just pointwise strictness. Here is an explicit analytical proof, not a new receipt.

* Keep $r=\min(1,5/(8K))$ fixed at each ratio and $s_m=2$. At $M_0=64/25$, the manuscript's three margins for $K>5/8,\ \zeta>0$ are at least $3/49,21/(1600K^2),11/25$. Indeed the join polynomial evaluated with $j=K-7/8$ is $27/64-3j/4+(587+768j)j^2\ge21/64$; divide by $25K^2$. For the other cases $rM_0\xi\le8/5$, and the signed linear subtraction can be discarded. Thus $21/1600$ works **uniformly**.
* Increase to $M_1=513/200$ and $c=9M_1/(4+3M_1)=4617/2339$. For $K>5/8,\ \zeta>0$ the new normalized region lies inside the **old upper envelope**, not necessarily inside the old physical jet set. In fact the line $2K-2\xi$ stays fixed; the other line has intercept $[1+T(1-1/(2K))]^{-1}$ decreasing with $T$ and passes through the same join $(2K-1,2-2K)$. It is the active line to the left of that join, the fixed one to the right. This includes $K=1$ by the inequality, not equality, for $2\alpha T/\beta$.
* At such a new point the two nonnegative subtractions from 3 in $\Delta$ scale by $(M_1/M_0)^2$ and $M_1/M_0$. Thus
  $$\Delta\ge3-(513/512)^2(3-21/1600)=606549/419430400>0.$$
  When $K\le5/8$ or $\zeta\le0$ use $3-(5M_1/8)^2$ instead, also larger than this floor. All upper entry bounds and both bounds on $f$ remain finite with $1-c/3>0$. The same Riccati proof applies. The other sign regions still have room ($c<3,9/2$). The gain is $225/170747$. The infimum is **at least** $4617/2339$ and at most $8/3$; I make no optimality claim. The printed weaker inequality is valid, the possibility of equality at its lower end is not. Please have the new deduction separately checked before incorporating it.

**R14v3M2 — minor logic, §4 line 225.** “Not necessary tests on the metric” is misleading. In the specified class staticity itself gives $c_*=0$, $F=1$ and bounded $H$. In particular the all-sign amplitude condition is necessary as well as sufficient there. The sign restrictions on coefficients are not necessary, and the constants are not asserted sharp. Say that instead.

**R14M2, P1, M2.1–3 / S08b.** My remaining attacks on the bounds:

1. The comparison for $d\le D_0(b^2-H^2)$, $D_0>0$, works also at $b=0$: separate variables on the runaway half-axis, reversing time above $b$ or negating below $-b$. Hence (11) and $F\ge1-c$, not a purely algebraic pointwise bound. The old $|m|\le1$ gives $9/7$ inclusive, and $Q+\sigma Z$ has determinant $3-m^2$, giving the stated strict $9\sqrt3/(4+3\sqrt3)$. Neither is the recorded $9/11$.
2. Differentiating the partially corrected numerator adds $4(1-r)\beta H^2d$ to (8). On dividing, the two diagonal entries of (14) are $s_m,2-rM\xi-3M(1-r)\zeta$, off-diagonal $s_m(2-rM\xi)/2-1$. At $\zeta=1-\xi$ the determinant is concave. Its endpoints require $3(1-r)M<4-s_m-1/s_m$ and $4-2\sqrt3<s_m(2-rM)<4+2\sqrt3$. Eliminate $(1-r)M$ and minimize $s_m+[1+3(4-2\sqrt3)]/s_m$; the prescribed optimizer has $0<r<1$ and at the supremum zero margins, so no strict endpoint from this relaxed test. The joint argument covers that old endpoint.
3. For the joint test, $\xi\le K$ follows using **both** bounds in (11); $\zeta+\xi\le b/f$ uses the time eigenvalue, $b=1-c/3$. At $K<1$ the scalar identity gives $\zeta+2\xi\le2K$; at $K=1$ add $\xi\le1$ to $\zeta+\xi\le1$. At $M_0$, the left-end subtraction is increasing in $K$ since $(5/8)(1+T)-T/2>0$. The other endpoints and the larger ceiling are treated above. Positive determinant with bounded trace gives a uniform positive least eigenvalue; $V^2\le C_0(\sigma^2+\theta^2)$ for a finite constant $C_0$. The factor in front of $-V'$ is $f$ here, so its upper bound matters too.
4. At $189/95$ take $\alpha=1,\beta=7/2$ by units. The exact check below gives both normalized jets and discriminant $-1252$. For **each** choice of constants a determinant is strictly negative. Shrink both jet pairs radially first, then add sufficiently small positive $H^2$ to the first. This preserves strict interiority in (4), (11), $f>0$ and the selected strict failure. The unperturbed $H=0$ does not offer a free direction. Now $\sigma/\theta=-2\alpha(\ddot H+4Hd)/(fH)$ can realize the negative direction (the first diagonal is positive); $2\alpha\dddot H$ can enforce $N=0$. Even local realization is possible by solving the smooth third-order equation $N=0$ with those initial data, with strict amplitude slack on a short interval. No conclusion about a global orbit, both ends, or variable multipliers follows.

## 2. Reduction, focusing and the two endpoint arguments

**§§1–3.** With the displayed curvature sign, contracting the spatial Christoffel products adds $(3-2)H^2g_{ij}$ to $\partial_t(Hg_{ij})$. Raising the time index changes $-A$ to $A$. The Schouten splitting has metric coefficient $H^2/2$ unique by rank, even at $d=0$. The Ricci square has null contraction $(A+B)R_{vv}$, giving $-2H^2R_{vv}$ for the third tensor. The scalar Hessian contributes $+(\alpha/3)(\ddot R-H\dot R)(v^t)^2$ in $D$. The time-time components of the two curvature tensors reduce to $-6H\dot R+18Ud,-3H^4$. Isotropy and zero flux now determine every component from $\rho,N$; $\dot\rho=-3HN$ holds without division at a turn. The linked [report 2 §5](flat-frw-rigidity.review2.md#5-attached-independent-calculation) supplies a reproducible connection-to-16-component calculation; I inspected its reduction, did not execute its code, and independently tested the resulting identities below.

Nullity gives $a\,dt/ds$ constant nonzero for any affine clock $s$. Its sign changes orientation but not surjectivity. Thus the complete affine domain covers all cosmic times; $f''=(\ddot f-H\dot f)/a^2$. The $+m\theta\sigma$ in $Z'$ comes from quotient differentiation. At $9/11$, $f\ge8/11$, $|m|\le1$ give $Q\ge(\sigma^2+\theta^2)/2\ge Z^2/20$. At $\beta\ge0,F>0$, $0\le m<2/3$; expanding (10) gives mixed coefficient $-(22+7m)/18$ and final coefficient $(28+8m-11m^2)/36$ before completing the square. Strict positivity is needed only at finite times after forcing $Z=0$. Integrate the reciprocal to the right for negative $Z$ and left for positive $Z$; monotonicity prevents crossing zero there. No weighted completeness assumption enters.

**§4.1, (12).** The monotone sign works for $\alpha\le0$. With a fixed smooth unit bump the translated averages are controlled by $\|P_H(H)\|_\infty+2|\alpha|\|H\|_\infty\|\phi''\|_1+3|\alpha|\|H\|_\infty^2\|\phi'\|_1$. Sandwich on the two sides, then integrate (12) to get $d\in L^2$ only for $\alpha<0$. On escaping unit intervals the oscillation is at most the local $L^2$ norm. Every cluster value therefore maps to the same end level of a **nonconstant** polynomial; the compact connected tail cluster set is a singleton. At $\alpha=0$ this follows directly without asserting $L^2$. The forbidden signs of the limits give exponentially short affine ends. At $\beta H^2=3/2$ the polynomial can have nonzero roots, but equality of its two end levels forces constant $\Psi$, then $d=0$ or constant $H$ by discreteness. This handles the inclusive endpoint.

**New (13), bounded $H$.** The cross terms in $\dot J-3HJ$ give $-12\alpha d^2-6\alpha H\ddot H$ and $-4\beta H^2d$; the remainder is as stated. This is monotonicity of $\Omega$, not the companion `Qf`, and uses **global** NEC. Under reflection $H$ and $J$ are odd under pullback, $N,\rho$ unchanged. I find the extra endpoint step sound:

* Average $J$, not $\Omega$. If $J(t)>0$, on the preceding unit interval $J(s)\ge e^{-3\|H\|_\infty}J(t)$; if negative use the following interval with the inequality reversed. Bounded averages by parts give bounded $J$. For $\alpha\ne0$ this bounds $\dot B$. A unit-average bound on $B=d+3H^2$ and $|B(s)-B(t)|\le\|\dot B\|_\infty$ there bound $B$ itself, then $d,\ddot H$. No assumed derivative limits. At $\alpha=0$, $\beta\le0$ gives $N=-2Fd$ with $F\ge1$.
* If not identically zero, arrange $\Omega\le-\epsilon$ on a future tail. Bounded $J$ bounds $a$ above. At $\alpha<0$, (12)'s limit proof **preceded** the $\beta H^2$ restriction. Here $H\to0$ follows by upper boundedness of $a$ and affine completeness. Hence $\Psi\le0$. In the lower bound on $H$, integration of $\ddot H/L_H$ gives $[d/L_H]+\int d^2 L_H'(H)/L_H^2\,dt$ with $L_H'(H)$ denoting the scalar derivative. This is bounded, as is the primitive of $Hd/L_H$. Thus $\log a$ is bounded below. Averaging $J$ transfers its derivatives to the bump and gives limit zero, contradicting $J\le-\epsilon a^3$.
* At $\alpha>0$ even a local maximum at height **zero** contradicts $J<0$. A nonnegative final tail forces a positive lower bound on $\dot B$, impossible. Negative values therefore recur, excluding every intervening nonnegative excursion. For $z=-H>0$, completeness forces $\liminf z=0$; Taylor on both sides with step $\sqrt{z(t_j)}$ gives $|\dot z(t_j)|=O(\sqrt{z(t_j)})$ along such a sequence. Bounded $\ddot z$ makes $\rho(t_j)\to0$. Since $\dot\rho=3zN\ge0$, $\rho\le0$ on the tail. Dividing the reflected density by $2\alpha z$ gives the stated lower derivative bound plus the nonnegative $(\dot z^2-\beta z^4/\alpha)/(2z)$. Bounded $\dot z-3z^2/2$ implies $\int z<\infty$; uniform continuity then gives $z\to0$, and $a$ stays bounded below. The same average contradiction applies. Thus $\Omega=0$ and (13) forces $H=0$, including $b_9=0$.

**S08c.** In A09b I the signs are conditional on $d>0$ in the flat specialization. Persistence uses $(a^4d)^{\displaystyle\cdot}=a^4\dot U$ and monotonic $\dot U/a$ there; the final comparison gives $\dot a\gtrsim a^{4/3}$, impossible for all future times. At $\alpha=0$ retain $F>0$ on that set. The alternative [A09b §3.1](frw-classification.md#31-flat-chart-and-the-missing-endpoint-step) needs both affine tails and the global sign as well as $\int |d|dt/a<\infty$: its forcing in affine time is integrable, its weighted square contributes $4I_L/3$ up to the boundary error, and the positive linear term contributes order $L_0^{-3}$ against $O(L_0^{-4})$. Not an assumption of the bounded-rate proof. Neither argument licenses an unrestricted conclusion at unbounded, nonintegrable negative-negative ends. Clause 8 separately requires positive **$f$** and opposite eventual signs of $\dot a$.

## 3. Counterexamples, physical scales and scope

**R14a, a.1, b; S08a,d.** Both “ray” ambiguities are repaired and the overlap is explicit: $F\ge2/11$ at the recorded ceiling; subsumption by the recorded coupling theorem requires $\beta\ge0$. A straight unit-speed conformal line cannot be shortcut by an AC timelike curve, by integrating the strict speed inequality. For the exponential the missing past affine length is finite, irrespective of the complete future. With $Z_0+Z_4=a/h$, the complementary ambient null coordinate is $(|a\mathbf x|^2-h^{-2})/(a/h)$; substitution gives the flat patch, not the full hyperboloid. The full closed extension has conformal duration $\pi$, every finite null arc strictly shorter than the cut distance, and complete ambient geodesics from a constant-coefficient linear equation. For the constant and power charts, the momentum and norm bounds control velocities and positions over finite affine intervals, including spacelike geodesics. The full models are smoothly inextendible by the short-geodesic boundary argument, not by a single complete line. No continuous-extension verdict used.

**R2, R3, R5, S10b,d.** Global bits are NEC/WEC/DEC/SEC; 0 fails somewhere, ? unknown. These are analytical, not sampled extrema. The comoving test requires $c_*\le9/11$ and $D_1,D_2\le0.1$ with the stated zero convention; for a general profile use finite nonzero $\|d\|_\infty$ or leave the ratio undefined. Hatted coefficients mean multiplication by $h^2$.

| Profile and hatted pair | $c_*;\inf F$ | $D_1,D_2$ | $G$ | $D$ | $T^Q$ | Joint test |
|---|---|---|---|---|---|---|
| Constant, any | $0;1$ | $0,0$ | 1111 | 1111 | 1111 | yes |
| Exponential, $(1/20,1/20)$ | $3/5;7/10$ | $0,0$ | 1110 | 1110 | 1110 | yes, incomplete chart |
| $\nu=1/2$, $(1,0)$ | $3;0$ | $4/(3\sqrt3),2$ | 0000 | 1110 | 0000 | no |
| $\nu=2/3$, $(1/2,9/8)$ | $8/3;-8/9$ | $4/(3\sqrt6),1$ | 0000 | 1110 | 0000 | no |
| $\nu=1$, $(1/2,1)$ | $6;-3$ | $4/(3\sqrt6),1$ | 0000 | 1111 | 0000 | no |
| $\nu=1$, $(0,0)$ | $0;1$ | no scale | 0000 | 0000 | 1111 | NEC premise fails |

The first two bounce residuals are positive vacuum terms with densities $3h^2/4,2h^2/3$; the third is radiation with $\rho=3h^2(1-u^2)^2/2$. At $d>0$, $G$ fails NEC and $T^Q$ must too when $N\ge0$. For $\nu=1$ the total affine integral is $-2h\int_{-1}^1\sqrt{1-u^2}\,du=-\pi h$. The derivative maxima follow from extremizing $u(1-u^2)$ and $(1-u^2)(1-3u^2)$; on the $\beta$ length replace $|\widehat\alpha|$ by $|\widehat\beta|$. The optimizing example has limiting, not attained, scalar supremum and coupling infimum. For $\nu>1/3$, $12\nu^2/(6\nu-2)-8/3=12(\nu-2/3)^2/(6\nu-2)$; at equality the tail requires $\widehat\beta\ge9/8$ and the displayed value works. At $1/3$ the central sign fails; below it the tail forces $3\widehat\beta\nu>9/2$. This is an optimum over powers only. The $F=0$ example refutes non-strict positivity. With just residual NEC and no further hypotheses the generic columns are `????, 1???, ????`.

With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$ and stresses multiplied by $8\pi G_N$, [1,2] give $(\alpha,\beta)=\ell_P^2(n_s+3n_M+\chi n_v,n_s+11n_M/2+62n_v)/(360\pi)+(\Delta\alpha,0)$ for real conformal scalars, Majorana fermions and vectors. Two Majoranas per Dirac; $\chi=-18$ for the quoted zeta/point-splitting choice, $+12$ for dimensional. The trace is $\alpha\Box R-\beta E_4/2$. For the full Lorentzian source $+\kappa\int R^2\sqrt{-g}$ the inverse-metric variation of the integral is $-\sqrt{-g}H^{(1)}$, hence $-\Delta\alpha/6=16\pi G_N\kappa$, not half that (A09b.4 corrected here). A nonempty list has positive $\beta$. Scalar-only exponential, optimizer, radiation respectively have $h^2\ell_P^2=(18,405,360)\pi/n_s$, $\sup R\ell_P^2=(216,2160,4320)\pi/n_s$, $h^2\Delta\alpha=(0,-5/8,-1/2)$. One copy is not weak in Planck units; increasing multiplicity leaves the joint test unchanged. Moving positive homogeneous radiation of density $C_r/a^4$ into $T^Q$ subtracts $4C_r/(3a^4)$ from $N$, destroying each saturated residual sign. Trace matching selects neither that constant nor a state. This is correctly called residual absent realization.

**R4, R6, S08c,d comparisons, not closure of other papers.**

* [Closed §§1–3](closed-frw-rigidity.md) uses a conformal substrip, $\alpha\le0$, global NEC, both boundary limits zero and $(2\beta+4\alpha)\Xi<3$ (automatic at $\beta\le-2\alpha$). The cosine can be cut. Equality is a hand extension; the shifted test needs its own limits and bracket. With regular ends the two-point arcsine inequality at a maximum $H=0$ reaching $\sup(H^2+a^{-2})$ forces the full cosine by distance to both poles. Otherwise an attained maximum has $d-a^{-2}=0$, or penalized escaping maxima have that limit. This is why the later inclusive regular WEC $17/6$ and amplitude-plus-NEC $51/2$ comparisons in the register cannot be asserted for arbitrary closed charts or as flat bounds. In the explicit [five A03 rows, §§4–5](frw-classification.md#41-two-sets-of-witnesses), the hemisphere cut is incomplete elsewhere; the full sphere preserves signs, earlier-than-antipodal distances and full geodesic completeness by the lower scale-factor bound. It is smoothly inextendible. Reported rational enclosures (not a rerun here), in order $7$–$10$, $10$–$28$: $c_*\in(2,2.3],(1.8,2.1]$, $\inf F\in[.01,.09),[.0065,.04)$, derivative lower bounds $(.30,.37),(.24,.15)$; `0000,1110,0000`. Neither passes. This is not an exhaustive ratio range or a fixed floor for the later varying A03i profiles.
* [A02 §7](small-curvature.md#7-scope-analytical-limits-and-relation-to-other-results) drops homogeneity. Bounded affine conversion and bounded longitudinal coordinate force a complete straight line onto the indicated sheet; other generators meet finite cuts. A proper open image is not a proper map. At the stated transverse root the cubic $2x^3-12x^2+15x-6$ is negative on $[1,2]$ (decreasing from $-1$); the small null tilt preserves negativity. Thus extending the metric does not preserve the residual premise. The chart's `0000,1110,0000` uses analytical DEC, not just the recorded NEC. The relative transverse Hessian tends to one; arbitrarily small amplitude is not a slow witness. No FRW $F$ minimum or comoving ratio is inferred there. A02c's opposite-sign cut lens gives at most `0000,1???,0000` on the reported premises. No simultaneous derivative guarantee, extension or whole-spacetime completeness follows. The separate A08x.9 comparison requires a whole line, positive comparison and coercive second derivative with divergent affine weights in both directions; smallness alone is not those hypotheses.

## 4. Primary-text audit

**R14c, M1, P2; S08e, S11.** Numbering follows v3. I opened the following passages, not just abstracts:

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), pp. 9–11 (3.2), (3.4)–(3.9): separate trace-free part, negative Euler sign and Majorana weights, not an FRW vacuum prescription.
2. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), pp. 7–9, 11 (2.6)–(2.11), (2.16)–(2.19), (2.27)–(2.28): Dirac counts, both vector schemes, Euclidean counterterm parameter, pole regularity fixes their integration constant to half that parameter; continuation is closed de Sitter.
3. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), pp. 14–15 (24)–(27): positive entropy density $f$, area expansion $2\theta$, horizon application, no mixed cubic.
4. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), pp. 2–4 (1.1), Def. 1.3, Thm. 1.6(i) and next paragraph; pp. 16, 20 Lemma 4.2(2), (4.7), proof before (5.4). At $\beta=0$, weight $-\log f$ in dimension four, synthetic five, gives $R_{kk}-f''/f=N/(a^2 f)$. Ordinary null completeness and a null line hold. The stated finite-dimensional exemption and the conformal proof differ: the latter uses both divergent $\int f\,d\ell$ tails. A floor suffices, positive weight alone need not; v3 correctly keeps its own proof. For nonzero $\beta$ the difference is $2\beta H^2R_{kk}/f$ where defined.
5. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), p. 5 Thm. 1 (3.4)–(3.5): complete flat/open slices, two affine ends, joint lower limit versus existing total integral, not residual NEC.
6. [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4), p. 11 §VI Thm. 1 and p. 14 proof: two-sided complete generator plus transverse momentum-kernel direction at each time; both signs reduce to $d\le0$ here.
7. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2), pp. 2–3 (6)–(8): metric action derivative positive and separate matter and Hessian signs. In v3 conventions the polynomial is $R-\alpha R^2/6$ at $\beta=0$; no extra Hessian sign is assumed.
8. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 end §V and §VI, quantum origin versus imposing perturbative constraints; [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58 (6)–(9), (30)–(38): flat first bracket in (9) reduces to $2H\ddot H+6H^2d-d^2$, giving $\alpha=6(\alpha_S+\beta_S),\ \beta=-\gamma_S$. The expandable matterless branch shifts $\Lambda$ to $\Lambda(1-\gamma_S\Lambda/3)$ through first order, not the unrestricted law.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), pp. 13–14 (3.4)–(3.11): positive third-tensor time component opposite to v3, radiation, first-order substitution and explicit division by $\dot a$ at (3.8). Journal comparison unchecked.
10. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf), read the scan pp. 438–441 (1)–(2), scales at top p. 439, (6)–(7) and zero on p. 441. With opposite signature $R_*=-R,(R_*)^0{}_0=-A$, $R-2A=6H^2$ yields $F$ for $\alpha=-M_S^{-2},\beta=H_S^{-2}$. This is the local highest-time-derivative coefficient, not the entire nonlocal perturbation equation.
11. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2), pp. 2–3 Condition 1 and discussion: conjecture for self-consistent semiclassical total stress on complete achronal geodesics, with low-curvature qualification; not established by choosing a split.

**S11a still incomplete:** [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), Anderson [I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) and [Starobinsky 1980](https://www.sciencedirect.com/science/article/pii/037026938090670X/pdfft) PDF attempts returned 403; no original equations obtained via alternate metadata searches. Unchecked, no priority conclusion. S11b's listed preprint/author-copy comparisons are supported within those versions.

## 5. Formal boundary, chronology and dispositions

**R1 / S12b.** I compared public bytes with local exports and read-only status records, not a fresh Lean run. Public [v1 and report 1](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers) (`8ad66b1d39e2`), [reports 2–3](https://github.com/benbromhead/alcubierre_metric/tree/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers), [chart sources together](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs), [v2](https://github.com/benbromhead/alcubierre_metric/blob/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/flat-frw-rigidity.md) (`d1d02bde5979`) have matching hashes and increasing snapshot times. This does not expose a challenge-first public development history. At [e23beb5](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs) I matched all seven receipt-map inputs **and** receipts for both chart projects and A09b. The same check for A08x.9 needed [eb79c1f](https://github.com/benbromhead/alcubierre_metric/tree/eb79c1fb37feda5a49d209203fc367d55c52df20/research/proofs/anec-small-u-line); absent at the earlier pin.

| Project; Challenge → Main SHA-256 prefixes | Root submission order; records plain / paranoid | Scope |
|---|---|---|
| [effective](../proofs/anec-effective-coupling/Challenge.lean#L277) `1407629e2791` → `c8a4109196d2` | failed 67–69 → 70; 57 / 58,60 | 277–285 clauses 2–4; [Main 871](../proofs/anec-effective-coupling/src/Main.lean#L871), 1538, weight $11a/36$ |
| [small](../proofs/anec-small-curvature/Challenge.lean#L291) `3d5bbc73cff9` → `f66adb512774` | failed 101,104,109,112,116,119 → 122; 79 / 91 | 291–305 clauses 1–3; [Main 894](../proofs/anec-small-curvature/src/Main.lean#L894), 1019, 1422, auxiliary cubic factor $H^2/3$ |
| [A09b](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L38) `7073ea57295c` → `163415add80a` | 187; 150 / 152 | Main 578, conditional signs I; II derivative identities, monotonicity and constant case only |
| [A08x.9](../proofs/anec-small-u-line/Challenge.lean#L10) `465d6d68836d` → `01d7a81261c9` | 355; 345 / 346 | Main 10, scalar implication only |

Root statement bodies through the proof delimiter match after removing line comments and whitespace. Shared chart definitions 19–64, 77–78, 103–134, 158–221 match signs, full field equation, nonzero tangent, AC achronality, conformal pullback and existential smooth conserved NEC residual (not prescribed radiation). Effective 230–254 is a **rank-one remainder**, not just a multiplicity slogan; small 230–240 tests real generalized eigenvalues. `MC` requires integrability and achronality, concludes nonnegativity. Neither enters the staticity clauses. Equality is a consequence of vanishing tensors, not a convention on divergent integrals. No charter for §§4–6 as formal corollaries.

All four exports: accepted exit zero, intact challenges, run-file configs and matching sidecar flags; named target, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Lean `v4.35.0`; identical resolved nine-package lists, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake request and export HEAD, manifest `inputRev` tag `v4.35.0`. Manifest warnings in 57,58,60,79; no inference from silence in 91. The [replay notes](../proofs.md) delimit evidence; historical caches, raw runs and pre-backfill revisions remain internal-only, not publicly replayable. **Additional evidence, not an objection:** A02c `anec-wgh-mirror` read-only status now shows submission 380, plain 374 **and paranoid 376** accepted exit 0, `080fc447c952` → `b0a682bc5780`; public bundle paths returned 404 at the later snapshot. Internal-only, no independent public statement/proof audit or replay claimed for that comparison.

**Remaining dispositions.** R7 / S10a,c,e: retain this as a supporting argument under the common FRW map, not a second classification or a reproducibility pipeline. Single table and numbered external references present; keep the corrected bound synchronized. R9: title and scope distinct from propulsion; P05 separate. S12a: this is only the correctness side; require a separate physical report and independent calculation on these exact bytes. S12c / R8: track M1 and M2, preserve adverse and unchecked items and require a human specialist. No blanket approval.

## 6. Independent runnable calculation

Command: `python3 -` with the block on stdin, assertions enabled. Executed in isolated Python eval (3.12, standard library) with fresh globals. Smooth positive flat scale factor, $a=1$ at the event, constant coefficients. In the code `A,B` denote **couplings**, `d,e,g` the successive derivatives of `H`, `p` the squared rate in the two limiting pairs, `h,v` normalized jet coordinates. For the first identities the separate polynomial degrees are bounded by $(4,2,2,1,1,1)$ in loop order; the Cartesian grid is unisolvent. The join after clearing $K^2$ has degree at most three, and the jet identities have degrees at most two separately after cancellation. These are exact algebra checks, not a proof by sampled extrema, global ODE existence or Lean certification.

```python
from fractions import Fraction as q
from itertools import product

# H, dot H, ddot H, dddot H, alpha, beta. Evaluate at a=1.
count=0
for H,d,e,g,A,B in product(range(-2,3),range(-1,2),range(-1,2),(-1,1),(-1,1),(-1,1)):
    U=d+2*H**2
    v=e+4*H*d
    w=g+4*d**2+4*H*e
    f=1-2*A*U
    N=-2*d*(f-2*B*H**2)+2*A*(w-H*v)
    rho=3*H**2-3*B*H**4+3*A*(U*d-2*H*v)
    dr=6*H*d-12*B*H**3*d+3*A*(U*e-d*v-2*H*w)
    assert dr+3*H*N==0
    assert rho==3*(H**2-B*H**4+A*(d*d-6*H**2*d-2*H*e))
    dp=(-2+4*B*H**2)*d+2*A*g+6*A*(d*d+H*e)
    C=B+9*A
    J=2*H-q(4,3)*C*H**3-2*A*(e+6*H*d)
    dj=(2-4*C*H**2)*d-2*A*(g+6*d*d+6*H*e)
    assert dp==N-6*A*d*d
    assert dj-3*H*J==-N-6*H**2+4*C*H**4
    count+=1
print('conservation, reflected density, Psi and Omega:',count)

def det(M,s,r,h,v):
    k=2-r*M*h
    return s*(k-3*M*(1-r)*v)-(s*k/2-1)**2
M=q(64,25)
for K in map(q,range(1,5)):
    r=5/(8*K)
    t=K-q(7,8)
    assert 25*K*K*det(M,2,r,2*K-1,2-2*K)==q(27,64)-3*t/4+(587+768*t)*t*t
print('old join polynomial: matched')
M1=q(513,200)
c=9*M1/(4+3*M1)
margin=3-(M1/M)**2*(3-q(21,1600))
assert margin>0 and q(144,73)<c<q(189,95)
print('new ceiling, gain, determinant floor:',c,c-q(144,73),margin)

C=q(189,95); B=q(7,2); A=1; M=4*C/(9-3*C)
jets=[]
for p,d in [(0,C/(3*B)),(C/(4*B),C/(12*B))]:
    f=1-2*A*(d+2*p)
    jets.append((4*B*p/(3*M*f),4*B*d/(3*M*f)))
    print('jet:',6*A*(d+2*p)/C,3*B*(d+p)/C,B*(d+3*p)/C,*jets[-1])
for s,x in product(map(q,(1,2,3)),map(q,(0,1,2))):
    d0,d1=[det(M,s,1-x/s,h,v) for h,v in jets]
    assert d0==3-(s-2)**2-252*x/59
    assert d1==s/32-((s+63*x-64)/64)**2
    assert 472*d0+4096*d1+(s+63*x-48)**2==8*(-7+20*(s-2)-59*(s-2)**2)
print('jet square discriminant:',20**2-4*59*7)
```

Observed output:

```text
conservation, reflected density, Psi and Omega: 360
old join polynomial: matched
new ceiling, gain, determinant floor: 4617/2339 225/170747 606549/419430400
jet: 4/7 1 1/3 0 32/59
jet: 1 1 5/6 3/4 1/4
jet square discriminant: -1252
```
