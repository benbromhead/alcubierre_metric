# Complete flat FRW charts v4 — physical-relevance review
<!-- review: physics 3b5a04e28c5f585781ac644a860b1024303c0a70c4f24ebfd9df38f460c1be24 -->

**Role and verdict.** Independent agent, physics, matter realization, extensions and prior art; not peer review. **Retain the theorem, revise the interpretation and synthesis, hold external submission.** I found no counterexample to the two chart results or error in the new flat bracket. The physical distinction at zero effective coupling is sharper than §5.1 suggests. There is a plausible way to check the *whole* model stress for conformal scalars, not just its trace. Neither that argument nor the later journal improvements are in the reviewed draft. Require independent recheck and a human specialist in quantum field theory on curved spacetime.

**Abstract.** For the unreduced local law on the whole smooth positive flat chart, global residual NEC and one two-sided complete affine null geodesic in that chart, the recorded alternatives are $c_*\le9/11$ or $\beta\ge0,F>0$. The chart is then Minkowski, not merely ANEC-preserving. I confirm the analytical v4 bracket $2313/1171<\inf c_*<2493/1001$ for nonstatic charts. The scaled scalar bounce has $\inf F=-547/728$ and $D_2^{(\alpha)}\ge220707/182000$; it fails both the amplitude and $0.1$ derivative tests. The expanding de Sitter patch passes them but is incomplete. Separately the journal gives a lower exclusion through $2907/1469$ and a different witness of cost $2.489523609375$ with positive radiation tolerance. No sharp threshold, order-reduced prediction, stability or controlled semiclassical counterexample follows.

**Evidence lock (SHA-256; shorter strings are prefixes).** [v4](flat-frw-rigidity.md) `3b5a04e28c5f585781ac644a860b1024303c0a70c4f24ebfd9df38f460c1be24`. Earlier [1st](flat-frw-rigidity.review.md), [2nd](flat-frw-rigidity.review2.md), [3rd](flat-frw-rigidity.review3.md) reports `9e686da355e1`, `bffb97a5b47c`, `547c6c1af1a1` concern v1; [4th](flat-frw-rigidity.review4.md) `5472f7706a5b79ac8519102c7d09fe6720daf715e3ea4b26714a8eedfb44c2bc` and [5th](flat-frw-rigidity.review5.md) `a6d765cb9c61dd3203155257c62f172275111298dedcbe09cf9094a2a233347d` concern v3 `6115e189b5a5905490e6e2e82265053adac4acdea9d6058e6b87ff297517b89d`. I read the objections, not just the disposition summary. Original repository: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [050](../../logs/050-review-flat-frw-rigidity.md) `9a9407a1e157`, [042 §§A08a.6–10](../../logs/042-hourly-findings-posts-38723926.md#new-flat-chart-bounds) `a143f595ae0d`; 28 December [14:00 A01i](../../logs/20261228T140002Z.md#flat-extremizers) `cbd9c963ef99`, [15:00 lines 185–211](../../logs/20261228T150002Z.md#a-tensor-check-on-the-branch-comparison) `38003954dc37`, [16:00](../../logs/20261228T160002Z.md) `5e068d10cadf`. Comparison revisions: [R19](frw-classification.md) `02662d37bf56`, [R23](frw-anec-classification.md) `3ad5d4b8f3b6`, [closed](closed-frw-rigidity.md) `f9e16e1238c0`, [pulse](small-curvature.md) `e71d079ad9bf`, [mirror](non-frw-anec-counterexamples.md) `14b99da49d2f`. Separate [17:00 lines 1–78 only](../../logs/20261228T170002Z.md#flat-amplitude-bounds) `43ea3ef232445d452880b9fd793aaba81839c478335be64015e0047b92173540` (prefix of a growing journal, hashed with final newline). No verdict transfer.

| Symbol | Meaning here |
|---|---|
| $t,a,H,U,R,A,B$ | Cosmic time, scale factor, $\dot a/a$, $\dot H+2H^2$, $6U$, mixed Ricci eigenvalues $3(\dot H+H^2),\dot H+3H^2$ |
| $G,D,T^Q;\rho,p,N$ | Total, residual $G-T^Q$, model; residual density, pressure, sum |
| $\alpha,\beta,f,F,c_*$ | (1) coefficients, $1-\alpha R/3$, $f-2\beta H^2$, supremum of the three absolute products (4) |
| $\ell,\eta,\theta,\sigma,m,Z,Q$ | Affine and conformal clocks; expansion, logarithmic derivative, weight, corrected expansion and quadratic of (7)–(9) |
| $J,\Omega,\Psi$ | Numerator and weighted quantity (13), primitive (12) |
| $M,K,r,s_m,\xi,\zeta,\Delta$ | §4.2 ceiling parameter, capped ratio, cubic fraction, exponent, normalized rate square and derivative, determinant |
| $h,\tau,\nu,u,\delta$ | Positive inverse time, $ht$, cosh exponent, $\tanh\tau$, excess of $\beta h^2$ over $9/8$ at the power optimum |
| $L,E,\lambda,y,x,P,g,w,q$ | **Actual** $\alpha h^2,\beta h^2$, common scale, $H/h,y^2$, speed factor, $(1-x)P$, $N/(2h^2g),\rho/h^2$ for either flow |
| $z,\phi,\mathcal V,C_r,J_r$ | Field parameter, absorbed canonical scalar, potential, absorbed radiation constant, $a^4(1-x)$ |
| $D_j^{(\gamma)},D_j$ | §5.3 comoving variation on length $\sqrt{\lvert\gamma\rvert}$ and on the largest active length |
| $G_N,\ell_P,\kappa,n_s,n_M,n_v,\chi$ | Newton constant, Planck length, full source-action coefficient, real scalar/Majorana/vector counts, vector weight |

## 1. New requests and independent analytical deductions

**R14v4P1 — qualify the weak-sign example (§§3, 5.1, 5.4).** The counterexample to replacing $F>0$ by $F\ge0$ is valid for the union $\beta\ge0$. But for **every $\beta>0$**, hence every nonempty spectrum of (16), the weaker inequality actually suffices under the other flat premises. Here is a hand proof for review, not a change to the recorded theorem.

Indeed $0\le F\le f$. If $f$ vanishes, so does $\dot f$ there. Equation (6) implies
$$
 (\dot f/a)^{\displaystyle\cdot}\le 2|\dot H|f/a.
$$
On a compact neighborhood integrate twice from the zero: on a subinterval of length $d$ to the right, $\max f\le d^2(\max a)(\max|\dot H|/a)\max f$. Reflect time for the left. The zero set is open and closed. But $f\equiv0$ forces $H\equiv0$ for $\beta>0$, contradicting $f=1$. Thus $f>0$, $0\le m\le2/3$. Even at the endpoint, $Q=(\sigma-m\theta/2)^2+(2-m-m^2/4)\theta^2$ has last coefficient at least $11/9$. Equation (10) still gives the reciprocal comparison, and $Z=0$ forces $Q=0$, hence $H=0$. For $\beta=0$ the same argument leaves only $f\equiv0$ as an escape. Then $\dot H=1/(2\alpha)-2H^2$: negative $\alpha$ blows up, positive $\alpha$ gives equilibria with one short affine end, singular coth branches, or precisely a translated and rescaled $\sqrt{\cosh((t-t_0)/\sqrt\alpha)}$. Thus the degeneracy is isolated, not typical of matter with positive Euler weight. In contrast $f>0$ **alone** really fails for the flow ($f>1-2.493/3$ while $F$ changes sign).

**R14v4P2 — test a specific state rather than equating trace matching to realization (§§5.4, 6).** The negative disclaimer is correct. The following is a *conditional additional argument* for independent expert review. It needs a fixed locally covariant point-splitting prescription with the scalar trace below, Minkowski normalization, and no independent lower-order terms; it is not an assertion about all field contents or a derivation of that prescription from (1).

* Write the flat chart as a conformal Minkowski time slab. For a free massless conformally coupled real scalar restrict the Minkowski vacuum two-point distribution to that slab and multiply at the two arguments by $a(\eta)^{-1}a(\eta')^{-1}$. The slab is globally hyperbolic and causally convex, with no reflecting boundary. Conformal transport preserves the equation, propagator and microlocal spectrum [15]; positivity follows by rescaling test functions. The resulting state is spatially homogeneous and isotropic. No vacuum at a spacetime singularity or falloff at either conformal end is needed.
* Take the conserved local coincidence prescription [16], with the finite curvature freedom fixed to give physical trace $-E_4/(5760\pi^2)+d_R\Box R$ on this conformally flat background [1,2,17]. Here $d_R$ is the chosen scalar trace coefficient, not the radiation integration constant. Then $\beta=G_N/(360\pi)$, $\alpha=8\pi G_N d_R$ per field. The difference between absorbed expectation and (1)'s local term must be conserved traceless radiation. **Why zero for this specific state?** Around any fixed interior conformal time, replace $\log a$ outside a neighborhood by a smooth compactly supported continuation on the entire conformal axis, equal to zero in a flat past. Use the same rescaled two-point function there. In the flat region the vacuum expectation and local term vanish. Conservation, trace and symmetry set the difference to zero everywhere on the auxiliary geometry. The original two-point functions and all local subtractions agree near the chosen event, so their coincidence limits agree there. Repeat at each event. This avoids assuming that trace alone fixes the integration constant, or that the actual bounce has a flat past. Compare also the flat-normalized vacuum formula [14], whose bracket is $2H^{(3)}$ with both indices raised, in the scheme with no $\Box R$.
* For a controlled *state difference* take smooth nonnegative radial Minkowski occupation $n(k)$ supported in a compact shell away from zero. Add both frequency signs with weight $n(k)d^3\mathbf k/[(2\pi)^3 2k]$, $k=|\mathbf k|$, before rescaling. This positive smooth symmetric bisolution leaves the commutator and Hadamard singularity unchanged. In the flat region point splitting the two signs gives density $\int_0^\infty k^3n(k)\,dk/(2\pi^2)$ (the improvement differentiates a constant coincidence value). The same splice gives $C_r$ equal to this density times $8\pi G_N$; the state increment scales as $a^{-4}$. This mechanism supplies **nonnegative** radiation, not an arbitrary negative constant. It is a different model from (1) when $C_r\ne0$.

This would give a concrete scalar-only route with the finite shifts of §5.4; verify the exact stress prescription, state and gravitational renormalization together before any claim. It neither validates a vector state by counting species nor bounds omitted corrections. The classical canonical scalar furnishing $D$ is **not** one of these conformal quantum fields.

**R14v4P3 — a simple matter completion for the power degeneracy (§5.1).** For $0\le\delta\le5/24$ take
$$
 \phi=\sqrt{32\delta/27}\,\operatorname{sech}\tau,\qquad
 \mathcal V=h^2(2/3-16\delta/27+\phi^2/2).
$$
Then $\dot\phi^2/h^2=(32\delta/27)u^2(1-u^2)$ and the density is $h^2(2/3-16\delta u^4/27)$. The field reverses at the center: choosing $+\sqrt N$ throughout would introduce a cusp in the velocity for $\delta>0$. Instead $\ddot\phi+3H\dot\phi=h^2[(2u^2-1)-2u^2]\phi=-h^2\phi$ even there. This supplies a smooth positive quadratic potential on the real field axis, vacuum at $\delta=0$. It does not make $T^Q$ classical.

**R14v4P4 — synchronize but separate the two generations of bounds.** R19 §3.2 and R23 §4.1 still give the earlier $(4617/2339,2.493)$; R23's provenance table points to v3. Preserve those as historical results, update the merged map after rechecking §§2–3 below. R23's “strictly subsumes” should compare *metric tests before rigidity*, not solution sets after all premises. Its open half-unit closed cell needs the whole-axis strip qualification and comparison with the later closed argument. Do not substitute the journal flow for v4 when reporting radiation tolerance, source mass, or which product peaks. Minor: identify the infimum in the abstract explicitly as varying both coefficients and profiles, and use distinct notation for the normalized scalar variable and flow rate on merger. Keep $D_j^{(\alpha)}$ distinct from $D_j$.

## 2. Direct checks on v4

**Reduction and charts.** I inspected the [runnable rational reduction, report 2 §5](flat-frw-rigidity.review2.md#5-attached-independent-calculation): it constructs the diagonal inverse, Christoffels, contracted Ricci and scalar Hessian, and compares all 16 entries and conservation. I did not execute prior evidence. Independently, $R_{tt}=-A$, $R_{ij}=B g_{ij}$, and subtracting the scalar trace in the Schouten tensor gives metric coefficient $H^2/2$, unique by rank, not the repeated Ricci eigenvalue. In a null contraction the quadratic Ricci product multiplies $R_{kk}$ by $A+B$; subtract $2R/3$ to obtain $-2H^2$. The first tensor has time component $-6H\dot R+18U\dot H$ and the third $-3H^4$. Thus
$$
 \rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H),\qquad
 N/a^2=F R_{kk}-f'',\qquad \dot\rho=-3HN.
$$
The primes here use $d\ell=a\,dt$; differentiating $F$ instead of $f$ would be wrong. No division by $H$ at a bounce. A complete geodesic has $a\,dt/ds$ constant nonzero, so both affine tails diverge and all cosmic times are visited. Full Euclidean slices give a globally hyperbolic conformal slab. Maximal null trajectories are straight in conformal coordinates, achronal by integrating the strict timelike speed inequality, also for absolutely continuous competitors. Bounded $a^{-1}$ and conserved spatial momentum bound velocities of **all** geodesics for the powers, constant chart and both flows; finite affine intervals then bound positions, so the smooth equation extends. A proper connected smooth isometric extension in the same dimension would contradict geodesic completeness via a short convex-neighborhood segment to a boundary point. No low-regularity assertion.

For the exponential the affine primitive starts at $-1/h$. In ambient coordinates the other null coordinate is $(|a\mathbf x|^2-h^{-2})/(a/h)$, so the omitted boundary is a patch cut. The complete hyperboloid preserves all constant-curvature stresses; ambient acceleration is proportional to position with constant coefficient. Full closed slicing has height $\pi$ and finite null arcs realize round distance below the antipodal cut. Hence complete, achronal generators and smooth inextendibility there, not a complete flat chart. The closed profile for the variation test is $\dot H-1/a^2=0$.

**Analytical thresholds.** Whole-axis comparison in (11) runs backward above the positive equilibrium and forward below the negative one; the reciprocal speed is integrable at infinity even at zero ceiling. It gives $F\ge1-c$, including the zero-coefficient cases. In (9) the mixed sign is positive in $Z'$. The $9/11$ estimate and (10) protect either sign on the half-line where the reciprocal must cross zero. The sharper $|m|\le4c/(9-3c)$ gives $9/7$ inclusive; differentiating $Z/f$ gives determinant $3-m^2$, not a strict margin at its own limiting cutoff. In (14) the separate endpoint constraints minimize $s_m+[1+3(4-2\sqrt3)]/s_m$, not a proof at the relaxed supremum. For $s_m=2$ the off-diagonal is $1-rM\xi$ and $\Delta=3-(rM\xi)^2-6M(1-r)\zeta$. Both (11) bounds are needed for $\xi\le K$; at $K=1$ one uses the inequality, not $\beta=4\alpha$. The earlier upper envelope contracts at a fixed join, yielding $606549/419430400$ at $513/200$. At **$257/100$** the two outer losses are bounded by $9M/(4+3M/2)$ and $(5M/8)^2$, both below three; §6 checks the exact join polynomial and $25600K^2\Delta>56$. Compact margins persist for a common increase; bounded trace and both bounds on $f$ give a uniform Riccati constant. Other signs fit the $3$ and $9/2$ rows. At $189/95$ the two-jet square has discriminant $-1252$ after removing its positive factor. Strict failure survives shrinking and making $H^2>0$, permitting a free second derivative and solving (6) for the third locally. This defeats only the stated constant multipliers, not a global orbit.

For (12) translated averages bound the monotone primitive before using the $3/2$ sign. At negative $\alpha$, square integrability of $\dot H$ controls oscillation on escaping unit intervals; connected end cluster sets in a finite polynomial level set give limits. At zero use the polynomial directly. In (13) $\dot J-3HJ=-N-6H^2+4(\beta+9\alpha)H^4$ needs global NEC for monotonicity. Bounded $H$ controls unit ratios of $a^3$; average **$J$**, on the preceding interval for positive sign and following for negative. This bounds $J$, then $\dot B$, $B$ by its mean, and $\ddot H$ for nonzero $\alpha$. Reflection gives $J\le-\epsilon a^3$ on a future tail if $\Omega$ is not zero. At negative $\alpha$ the resulting upper bound on $a$ and completeness force $H\to0$; integration by parts costs only bounded endpoints and $\int\dot H^2dt$, bounding $a$ below. At positive $\alpha$ a nonnegative maximum contradicts $J<0$; eventual nonnegativity would force $\dot B$ uniformly positive. On the negative tail small $-H$ along a sequence implies small $\dot H$ by bounded $\ddot H$ and positivity of $-H$. Then $\rho\to0$ there, so conservation gives $\rho\le0$ on the tail, **not** an assumption of WEC. The stated derivative inequality makes $-H$ integrable there. In both cases the translated averages of $J$ tend to zero, impossible. I find no missing end premise. R19 §3.1's alternative uses absolute integrability to get $H/a\to0$ before weighted integration; it is not automatic. For $\alpha>0$ the separate A09b I blowup needs signs only where $\dot H>0$, at zero use the algebraic sign; neither licensing the unbounded, nonintegrable negative-negative corner nor eliminating clause 8's extra $f$ and tail-sign assumptions.

**Witness and scales.** In §5.2 simple speed zeros give $1-x\sim\text{const}\,e^{-2P(1)|\tau|}$ and $a\sim\text{const}\,e^{|\tau|}$. The integral is $-2h\int_{-1}^1dy/a<0$, absolutely convergent. The code below derives $q$ from (6) and $w=-q_x/3$ by conservation, with the polynomial identity checked also at the turn. At both scale endpoints $q-gw>1$, $w>0$, hence also between by affinity. The time and spatial spectral suprema are $3Eg(0)$ and $3E$ by $-3<g_x<-1$. The scalar product dominates at the interior lower test $x=.87$; strict upper bounds are polynomial certificates, not mesh maxima. $F_x=-2L(g_x+2)-2E<0$. At $x=\sin^2z=1$, $x_z=0$, $x_{zz}=-2$, $(q-gw)_x=(P(1)-3)w(1)$, and $\phi_z^2=2w/P$ never vanishes. Thus the globally continued periodic-derivative parametrization really gives a smooth potential on $\mathbb R$, stationary at both limiting fields with $\mathcal V_{\phi\phi}/h^2=2243\cdot757/10^6=1.697951$ **independent of scaling**. Scalar conservation implies its equation at every finite time. A positive endpoint mass does not imply stability of the coupled metric.

Global entries below are NEC/WEC/DEC/SEC, 1 holds, 0 fails somewhere, ? not determined. Isotropy gives the tests $N\ge0$, also $\rho\ge0$, $\rho\ge|p|$, and NEC plus $3N-2\rho\ge0$ respectively, using each tensor's own density and pressure. Write $d(v)=(4\sqrt v/(3\sqrt3),2v)$ for the power ratios at $v=\max(|\alpha|,|\beta|)h^2$.

| Case | $c_*;\inf F$ | $(D_1,D_2)$, largest length | $G$ | $D$ | $T^Q$ or specified modified model |
|---|---|---|---|---|---|
| Constant | $0;1$ | $0,0$ | 1111 | 1111 | 1111 |
| Patch $(1/20,1/20)$ and full continuation | $3/5;7/10$ | $0,0$ | 1110 | 1110 | 1110 |
| $\nu=1/2$, $(1,0)$ | $3;0$ | $d(1)$ | 0000 | 1110 | 0000 |
| $\nu=2/3$, $(1/2,9/8+\delta)$ | $8/3;-8(1+\delta)/9$ | $d(9/8+\delta)$ | 0000 | 1110 | 0000 |
| $\nu=1$, $(1/2,1)$, also admitted radiation transfers | $6;-3$ | $d(1)$ | 0000 | 1111 | 0000 |
| $\nu=1$, zero coefficients | $0;1$ | no length | 0000 | 0000 | 1111 |
| $\nu=1/2$, zero coefficients and $C_r=-3h^2/4$ | $0;1$ | no length | 0000 | 1110 | 0000 |
| v4 flow | $\lambda(2.4929,2.493);1-561\lambda/320$ | bounds below | 0000 | 1110 | 0000 |
| Journal flow, including allowed transfers | $2.489523609375;-0.751371875$ | bounds below | 0000 | 1110 | 0000 |
| Just residual NEC | unspecified | unspecified | ???? | 1??? | ???? |

For both flows $.341\lambda<(D_1^{(\alpha)})^2<4L$, $1.2138885\lambda\le D_2^{(\alpha)}<8L$ by §6, with $D_1,D_2$ larger by $3/2,9/4$. Power ratios use the maximum of $|u(1-u^2)|$ and $|(1-u^2)(1-3u^2)|$; A01i instead uses a pointwise quotient with twice the second cost and weights the **scalar** by the larger coefficient. Its crossing $p_0=1+\sqrt{2/3}$ solves $p_0(3-p_0)=1+p_0(2p_0-3)$, not the (4) optimization. In (15) central saturation and $12(\nu-2/3)^2/(6\nu-2)$ force the stated minimizer above $1/3$; equality at $1/3$ fails and below it the tail forces $3\widehat\beta\nu>9/2$. At the optimum the central time eigenvalue caps $\delta$ at $5/24$; the tail requires $\delta\ge0$. Positive density and $2\rho>N$ hold; SEC fails centrally. The exponential has vacuum multipliers $3,57/20,3/20$ in units $-h^2$ times the metric. The unit radiation power has $N=2h^2/a^4$, giving exactly $0\le C_r\le3h^2/2$ for nonnegative transfer, zero residual at equality. For $\nu=1/2$ with no coefficients $a^4\dot H=h^2/2$, whereas $\nu=1$ gives unbounded $a^4\dot H$; the negative-transfer example is not the original law. Every positive transfer spoils a zero of $N$ and the v4 flow since $Na^4\to0$ ($2P(1)=4.486$). Radiation by itself is 1111 for nonnegative density, 0000 for negative. NEC failure of the total on each bounce forces model NEC failure wherever the residual obeys NEC. Only the constant complete flat example passes the joint test with all original premises. Zero coefficient is no active length; identically zero profile gets zero ratios, otherwise the denominator must be finite and nonzero. These are comoving, not uniform boosted or EFT estimates.

**Physical units.** With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, absorb $8\pi G_N$ into stresses; the physical canonical scalar and potential density are $\phi/\sqrt{8\pi G_N}$ and $\mathcal V/(8\pi G_N)$. The trace is $\alpha\Box R-\beta E_4/2$, $E_4=2R^2/3-2R_{ab}R^{ab}$. Thus both coefficients are lengths squared, with (unshifted) weights $(n_s+3n_M+\chi n_v,n_s+11n_M/2+62n_v)\ell_P^2/(360\pi)$, two Majoranas per Dirac. The quoted point-splitting/zeta and dimensional vector choices are $-18,+12$ respectively. Inverse-metric variation of the curvature-square integral gives $-H^{(1)}$ after removing volume density, so a full Lorentzian source $+\kappa\int R^2\sqrt{-\det g_{ab}}$ adds $2\kappa H^{(1)}$ before absorption: $\Delta\alpha=-96\pi G_N\kappa$, half for half coefficient. R19 §5.3 now agrees. With no shift negative $\alpha$ requires $\chi=-18$ and $\beta/|\alpha|\ge31/9$; one such vector has $\beta+9\alpha<0$.

For scalars alone the patch, vacuum optimum, unit radiation power, and either flow require respectively $h^2\ell_P^2=(18,405,360,2673\lambda/16)\pi/n_s$ and $h^2\Delta\alpha=(0,-5/8,-1/2,-33\lambda/128)$. The first three scalar curvature suprema in Planck units are $(216,2160,4320)\pi/n_s$; for flows multiply their $h^2\ell_P^2$ by $\sup 6(g+2x)$, between 12 and $2.493\cdot160/33$ (upper bound also follows by subtracting the journal's nonnegative term). Without a shift one vector plus 82 or 28 scalars realizes ratio $9/4$, 98 or 38 realizes 2. For one copy of the former mixtures $h^2\ell_P^2=(297/256,297/160)\lambda\pi$. One copy is super-Planckian in scalar curvature; many copies can lower that curvature but not the joint test. The v4 formula proportional to $c_*/\lambda$ for $\sup R\ell_P^2$ uses scalar dominance and must **not** be applied as an equality to the journal flow.

## 3. Separate 17:00 evidence — not part of v4

**A08a.11.** At $M=323/125$ set $z_m=rM=M$ through $K=2/3$, otherwise $z_m=3-7K/5$. The jump is between laws, not along a solution. The first branch margin is $3-(2M/3)^2>0$. On the second $Kz_m\le8/5$ by differentiation; this covers nonpositive $\zeta$ and the right endpoint. The left endpoint times $K[1+3M/4-3M/(8K)]$ and the join are positive by the independent dyadic check below. Concavity along the two segments suffices. This checks the inequalities by a different certificate, not by reproducing the journal's integer minima. The same uniform positivity, bounded entries and $f$ bounds apply. Even a sufficiently small further increase of $M$ works by compactness with these branch choices. The $189/95$ obstruction remains above this estimate.

**A08a.12/.12a/.12b.** Now subtract $.243x^{20}$ from $P$ and use $\lambda=999/1000$ (outside v4's scale interval). The same separation proof applies but $P(1)=2$. Section 6 certifies $q>3/2$, $q-gw>1$, $w>1/20000$, both slope inequalities and **strict** scalar subordination to $3Eg(0)=159329511/64000000$. Hence the center time eigenvalue now attains the cost. The limiting coupling and derivative lower test are in the output. No transfer was needed for this upper bound.

**R14v4P5 — stronger sufficient transfer margin for the later profile only.** The stated $3/400000$ works; a simple improvement is $0\le C_r/h^2\le1/12500$. Indeed $1.79\le P\le2.243$ because the positive nonconstant coefficients sum to $.453$ and each monomial dominates $x^{20}$. Also $P-2\le4.86(1-x)$ by $P_x\ge-4.86$. Differentiating gives $(\log J_r)_x=(2/P-1)/(1-x)$, removable at one. The negative part is bounded by $\min(.243/(1-x),4.86)/2$, integrating to $.243(1+\log20)/2<.486$ on the full interval (split at $.95$). Since $\log(5/3)\ge2(5/3-1)/(5/3+1)=1/2$ by differentiation, $J_r>3/5$. Thus $Na^4/h^2>2(1.79)(3/5)/20000>4/(3\cdot12500)$. This is not an optimal tolerance.

Writing $c_r=C_r/h^2$, the new profiles $w_r=w-2c_r/(3PJ_r)$ and $q_r=q-c_r(1-x)/J_r$ retain positive $w_r$ even at one, and $q_r-gw_r=q-gw-c_r/(3a^4)>0$. It is the normalized $w_r$, **not** the limiting null sum, which is strictly positive at the endpoint. Analyticity of the removed integrand and positive $J_r$ give smooth periodic field derivative bounded below as before. Conservation again gives $q_{r,x}=-3w_r$, so the endpoint mass squared is now $2h^2$ for this whole allowance. The source changes with the split; this statement independently checks the journal refinement beyond its zero-transfer discussion. No proof record covers it.

## 4. Comparisons and applications

**Other geometries.** In [closed §§1, 3.1–3.2](closed-frw-rigidity.md#32-sufficient-tests-on-the-whole-axis-analytical) the unshifted boundary derivative is $N+2[3-(2\beta+4\alpha)\Xi]W^2/3-4\alpha Y^2$ in that paper's notation. Global sign, $\alpha\le0$, two zero limits and strict bracket on the strip give a cosine, possibly cut. The weak equality argument and shifted test are separate. The first shifted estimate has infimum $11/9$ only as its positive ratio tends to zero. On the whole axis, full round sphere, height at most $\pi$, global NEC, $\alpha<0$, $2\beta+4\alpha>0$, a half-unit floor bounds $(2\beta+4\alpha)\sup(H^2+a^{-2})\le1/2$ by sustained positive growth at any excess. I checked the later $17/6$ WEC and $51/2$ small-amplitude comparisons: the two-point arcsine bound forces a cosine if the maximum occurs at a turn; otherwise the maximum or escaping near-maxima give $\beta\sup(H^2+a^{-2})\le1$ or $3/11$ respectively, and the shifted positive interior remainder handles equality. None follows from flat-chart completeness.

[R19 §§4.1, 5.1](frw-classification.md#51-a-joint-diagnostic-and-reproducible-bounds) gives paired-endpoint polynomial enclosures, not samples. I inspected the reduction and certificate specification, not a fresh rerun of every closed inequality. For the five recipes in ratio groups 7–10 and 10–28 respectively: $c_*\in(2,2.3],(1.8,2.1]$, $\inf F\in[.01,.09),[.0065,.04)$, $\alpha$-scale derivative pairs on $\dot H-a^{-2}$ above $(.30,.37),(.24,.15)$, $G,D,T^Q=$ `0000,1110,0000`. Thus no joint pass or half floor even on the smaller length. No transfer to varying recipes. A hemisphere cut allows a short transverse escape to the equator. Its designated line stays achronal on the full sphere by height below $\pi$, and the homogeneous stresses persist. Conserved spatial momentum norm and a scale-factor floor on compact slices yield all-geodesic completeness and smooth inextendibility of the extension, not of the cut.

[A02 §§7.2–7.4](small-curvature.md#73-domain-achronality-and-the-natural-extension) and [A02c mirror](non-frw-anec-counterexamples.md#L338-L351) lose homogeneity. The proper open images are not proper maps. Bounded null-coordinate widths give finite off-sheet escapes; the complete sheet lines are achronal by monotone null coordinates. The original transverse cubic decreases from $-1$ through $[1,2]$; the null tilt adds only a quadratic error. At the mirror's first cosine zero the transverse excess is $-12$ times the squared frequency and squared pulse amplitude at leading order, so a small tilt also works there. Around the crest the metric and excess coefficients instead start at $-9\cos(2\,\mathrm{phase})$ and $9\cos(2\,\mathrm{phase})-3$ in those units; the density equals the magnitude of the unmodified transverse pressure in the non-dust block, not strict dominance of every pressure. Positive null dust preserves DEC; boosting toward its generator exposes negative trace-reversed contraction. The small cuts have `0000,1110,0000` (extra residual signs analytical), the specified natural extensions `0000,0000,0000`. The mirror's ambient conformal factor is bounded above and below with bounded first derivatives: along an affine geodesic the derivative of each covariant momentum is its constant norm times the corresponding derivative of the log conformal factor, giving continuation even for spacelike directions. The exponential pulse ambient chart has a lower conformal-factor bound giving null completeness; its separate timelike argument in §7.3 suffices for smooth inextendibility, not a claim about all spacelike curves. Both ambient failures concern **those** continuations. The relative second-derivative ratios approach $+1$ on the exponential tail and $-1$ at small mirror amplitude on the pulse, not small even at arbitrarily small spectral amplitude. No FRW $F$ minimum is assigned outside its tensor hypothesis.

**Primary texts opened.** Numbers 1–13 follow v4; 14–17 are additional comparisons. The following are version-specific, not priority claims.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), (3.2), (3.4)–(3.9) and following paragraph: state-dependent traceless part, negative Euler sign, Majorana weights, finite freedom. Wall symmetry is not an FRW state condition.
2. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), (2.3), (2.6)–(2.11), (2.16)–(2.19), (2.27)–(2.28): Dirac weights, both vector schemes, dimensionless Euclidean coefficient, pole regularity selects their constant at half that parameter. Closed de Sitter, not a global flat slicing.
3. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (25)–(27): horizon area expansion plus log entropy derivative gives $2\theta+\sigma$ at $\beta=0$; not the cubic correction.
4. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Definition 1.3, Theorem 1.6(i) and next paragraph, Lemma 4.2(2) (4.7), proof before (5.4). Weight $-\log f$, spacetime dimension four and synthetic five give $R_{kk}-f''/f=N/(a^2 f)$ at $\beta=0$, with all null geodesics complete and a null line. The printed finite-dimensional exemption is not the conformal proof's use of both divergent $\int f\,d\ell$ tails. Keep the caveat and direct argument. At nonzero $\beta$ add $2\beta H^2 R_{kk}/f$, no fixed sign.
5. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), Theorem 1 (3.4)–(3.5): whole cosmic axis, complete flat/open slices, two affine ends, joint liminf versus existing independent-endpoint **total** integral. No such sign or convergence premise here.
6. [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4), §VI Theorem 1 after (47), Appendix A after (A3): complete generator plus transverse momentum-kernel direction at each time; both curvature signs become $\dot H\le0$, not residual NEC.
7. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2), (5)–(8), (15a): opposite flat scalar sign, positive action derivative, separate matter and Hessian signs. Our $\beta=0$ action polynomial is $R-\alpha R^2/6$; no separate Hessian inequality.
8. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI (quantum origin alone does not enforce small corrections; matter caveat); [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) `c57d14a515a0`, pp. 1954, 1957–58 (3)–(9), (30)–(38). Flat bracket $2H\ddot H+6H^2\dot H-\dot H^2$ matches **(9) only** with $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. At unit static curvature the three time components are $-36/2,-12/2,36/12$, so (7) divided by three gives $-2\beta_S$ not (9)'s $-6\beta_S$. The expandable closed vacuum branch shifts $\Lambda$ by $-\gamma_S\Lambda^2/3$ to first order; (38)'s cosh solves the corresponding equation, not (31)'s cosine. No action or branch inference for v4.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1) `ccde53248f8e`, p. 7 (2.3)–(2.6), pp. 13–16 (3.3)–(3.15). As in [8] (4), the single last contraction leaves $R_{ab}R^{ab}-2\Box R$ in the second trace. Compact variations of $(C_{abcd}C^{abcd}-E_4)/2$ vanish on conformally flat geometries, demanding the one-third relation for consistent variations. Doubling the contraction fixes the trace, not the static time coefficient. Third tensor has opposite time sign; (3.8) assumes nonzero speed. Substituting (3.13) into (3.12) retains a minus on the first-order inverse-sixth forcing, unlike the printed plus in (3.14). Not adjudicating the journal or authorial intent.
10. [Starobinsky 1981 scan](http://jetpletters.ru/ps/1520/article_23236.pdf) `6e45a5689085`, pp. 438–441 (1)–(2), photon weights and scales on 439, (6)–(7) and following zero. Opposite signature gives $R_*=-R,(R_*)^0{}_0=-A$; $R-2A=6H^2$ gives $F$ at $\alpha=-M_S^{-2},\beta=H_S^{-2}$. Nonlocal terms and different gradient coefficient remain; no perturbative safety conclusion.
11. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2), Condition 1 and discussion before Lemma 1: self-consistent total stress on a complete achronal generator, curvature well below Planck. A freely chosen split and a finite derivative diagnostic do not establish this setting.
12. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1), (2.13a,b), (4.1)–(4.6b) and following paragraph: negative inverse-metric variation, reversed third with compensating sign, $+12$ vector, closed conformal vacuum plus radiation. The no-radiation root diverging when quantum effects vanish is discarded there; positivity of $F$ is not this prescription.
13. [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) `2d27ae1a6216`, lower entry p. 2695: lower limit at the beginning in (3.3), finite probability only for the time-symmetric asymptotically classical bounce with their ratio above three. Not ANEC or a coefficient conversion.
14. [Herzog–Huang, accepted manuscript](https://link.aps.org/accepted/10.1103/PhysRevD.87.081901), (1)–(2), (5)–(11), (21), (23), vacuum footnote: conformally flat background, flat expectation normalized to zero, total derivative removed. Gives $-2a_4 H^{(3)}/(4\pi)^2$ before absorption. A tensor comparison, not a proof of existence for arbitrary matter.
15. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2), Definitions 1.1–1.2, (1)–(3), Lemmas 2.1, 2.3–2.4, Propositions 3.1–3.2: orientation-preserving globally hyperbolic conformal embeddings, massless conformal scalar of weight one, test weight three, propagator and wavefront transport. Not conformal covariance of the renormalized stress without anomaly.
16. [Moretti v2](https://arxiv.org/pdf/gr-qc/0109048v2), (2)–(4), Theorem 2.1 (18)–(23), especially (a),(b),(e): local coincidence prescription, conserved with no external potential, geometric trace at zero mass and conformal coupling, zero in the massless Minkowski vacuum. Finite terms must still be matched.
17. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1), (69a), (75)–(79), (88)–(90), Proposition 3.1 (92)–(95), (111)–(121): $I=-H^{(1)}$, same third tensor, $\alpha=8\pi G_N\gamma$, $\beta=G_N/(360\pi)$ for one scalar, $C_r=8\pi G_N C_\omega$. Their proposition is **closed** FLRW; zero $\gamma$ is tuned and (119) fixes a reference state. The flat argument above is separate, not application of their closed initial-value theorem.

**Unchecked and held.** Publisher PDFs for [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [Parker–Simon journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) returned 401. [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) publisher PDF blocked, [alternate](https://www.researchgate.net/publication/222625284_A_New_Type_of_Isotropic_Cosmological_Models_Without_Singularity) 403. Searches yielded no usable replacements. No evidence from abstracts.

## 5. Formal boundary and dispositions

At [ac594619](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) I matched public bytes for all seven receipt inputs and the receipts to the original exports for each row; checked hash maps, root statements through the proof delimiter modulo line comments and spacing, comparators and resolved revisions. Read-only project status agrees: intact, accepted exit zero in each listed mode and matching source hashes. No proof job or clean replay. Challenge → Main prefixes, successful internal submission, plain / paranoid:

| Project | Binding and order | Scope checked |
|---|---|---|
| [effective](../proofs/anec-effective-coupling/Challenge.lean#L277) | `1407629e2791` → `c8a4109196d2`; failed 67–69 → 70; 57 / 58,60 | clauses 2–4, Main 871, 1538; $11a/36$; clause 8 needs $f>0$ and both eventual signs |
| [small](../proofs/anec-small-curvature/Challenge.lean#L291) | `3d5bbc73cff9` → `f66adb512774`; failed 101,104,109,112,116,119 → 122; 79 / 91 | clauses 1–3, Main 894, 1422; $a/20$; only rigidity and MC capped at $9/11$ |
| [A09b](../proofs/anec-frw-rigidity-kernels/Challenge.lean#L38) | `7073ea57295c` → `163415add80a`; 187; 150 / 152 | conditional signs I; II derivative, global monotonicity and constant case, not end control |
| [A02c](../proofs/anec-wgh-mirror/Challenge.lean) | `080fc447c952` → `b0a682bc5780`; 380; 374 / 376 | negative MC under amplitude and Cauchy time in strict wedge, not DEC or all-null completeness |
| [A08x.9](../proofs/anec-small-u-line/Challenge.lean#L10) | `465d6d68836d` → `01d7a81261c9`; 355; 345 / 346 | scalar whole-line comparison, positive lower control, coercive second derivative and divergent inverse-square weights both ways |

Shared chart definitions 19–64, 77–78, 103–134, 158–221 agree on signs, full sixteen equations, smooth conserved existential NEC residual, conformal pullback (no onto requirement), nonzero affine velocity on $\mathbb R$, AC achronality. Effective 230–254 uses rank-one remainder, not just multiplicity; small 230–240 uses real generalized eigenvalues. `MC` adds achronality and integrability and concludes nonnegativity; staticity needs neither, equality follows from zero stress. All five comparators name the proper Challenge/Main target, Nanoda on, permitted `Classical.choice`, `Quot.sound`, `propext`, run-file receipts and matched sidecar flags. Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake request, resolution and export HEAD, despite manifest `inputRev` tag. Other common pins: plausible `dfa4f3819`, LeanSearchClient `d6b4c7be5`, importGraph `a41f0e9a4`, proofwidgets `df72b022e`, aesop `4a174c490`, Qq `dce0ad79c`, batteries `66e469188`, Cli `c24fe6078`. Warnings in 57,58,60,79,150,152,345,346; no inference from their absence in other tails.

Public commit times and contents checked UTC 12 December 2026 [05:42](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) v1 `8ad66b1d39e2` and report 1 → [08:25](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) reports 2–3 → [09:11](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) both chart statements and proofs together → [19:14](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) v2 `d1d02bde5979` → [13 December 19:54](https://github.com/benbromhead/alcubierre_metric/commit/ac594619384a5e967345031d24b2ecf6b5ba4809) v3 and reports 4–5 → isolated v4. Raw runs, caches and pre-backfill history are internal-only, not publicly replayable as historical executions. [Replay procedure](../proofs.md) is for new runs.

| Request | Decision on v4 |
|---|---|
| R14a, a.1; S08a, .1, .4 | Addressed: chart, both affine ends, patch exclusion and overlap explicit. |
| R14b; S08.7 | Addressed: whole-axis comparison, subsumption only for nonnegative $\beta$. |
| R14c, R14M1, R14P2 | Addressed with [4] proof caveat; independent direct focusing. |
| R14M2, R14P1; S08b, .2 | Correct tiers and power minimum. Global sharpness still open. |
| R14M2.1, .2, .3 | Respectively pass separate optimization and end steps; capped joint envelope; local two-jet obstruction only. |
| R14v3M1, M2 | Addressed: strict lower gap and correct necessity wording. |
| R14v3P1, P2, P3 | Addressed: scaled witness and endpoint mass; fixed-metric transfer; mixtures and full shift. New deductions P1–P5 above require separate decisions. |
| S08c, .5 | Addressed with conditional versus global signs, open ends and separate closed tests. |
| S08d, .3; R4, R6 | Addressed as comparisons only; cuts, continuations and inextendibility separated. No general completion theorem. |
| R2, S10b, .6; R3, S10.1; R5 | Scales, joint diagnostic, all three tensor columns pass; keep state argument conditional. |
| R7, S10a, .2; R9, S10c, .3, .10 | Keep one FRW synthesis, not propulsion, P05 or a reproducibility pipeline. Merger updates open (P4). |
| S08e, .8; S10d, .7, S10e, .8 | Numbering and notation adequate locally; distinguish norms and symbols on merge. |
| S11a, S08.6, S10.9; S11a.1 | Partial: [10,13] checked; originals above unchecked. |
| S11b, .1, .2, .2a, .2b, .3, .4 | [1,2,7–9,12,17] support scoped comparisons. Journal sign and authoritative second-tensor correction unchecked. No transfer of a closed state theorem. |
| R1, S12b, S10.4 | Partial: metric derivation available; public inputs and status checked, independent clean replay missing. |
| S12a, S10.5; S12c, R8 | Physics side only; require separate correctness calculation on same digest, itemized revision decisions and human QFT-on-curved-spacetime review. **Hold.** |

## 6. Runnable independent calculation

Command: `python3 -` with the block on stdin, assertions enabled. Executed in isolated Python eval with fresh globals and standard library only. Assumes (6), dimensionless time, and the stated flow coefficients. `x` is a formal indeterminate, first an affine parameter for each ratio interval, then $y^2$; `a,b` in the loop are $L,E$. `pos` converts power coefficients to Bernstein coefficients on the unit interval and bisects by midpoint de Casteljau whenever the convex hull is inconclusive. A returned count is the number of **certified subintervals**, including endpoints, not a sample size. The code derives the null sum from density conservation, checks against the direct derivative and verifies mass at the endpoint. Exact algebra, not Lean, state validation or an ODE existence test.

```python
from fractions import Fraction as F
from math import comb, factorial
class P(tuple):
    def __add__(a,b):
        b=poly(b); v=list(a)+[0]*max(0,len(b)-len(a))
        for j,c in enumerate(b): v[j]+=c
        return P(v)
    __radd__=__add__
    def __mul__(a,b):
        b=poly(b); v=[0]*(len(a)+len(b)-1)
        for i,t in enumerate(a):
            for j,u in enumerate(b): v[i+j]+=t*u
        return P(v)
    __rmul__=__mul__
    def __neg__(a): return a*(-1)
    def __sub__(a,b): return a+(-b)
    def __rsub__(a,b): return (-a)+b
    def d(a): return P(j*c for j,c in enumerate(a) if j)
    def __call__(a,z):
        t=0
        for c in a[::-1]: t=t*z+c
        return t
def poly(t): return t if isinstance(t,P) else P([t])
x=P([0,1])
def pos(a,depth=10):
    n=len(a)-1
    v=[sum(F(a[i])*comb(k,i)/comb(n,i) for i in range(k+1)) for k in range(n+1)]
    def go(b,j):
        if min(b)>0: return 1
        assert j and min(b[0],b[-1])>0
        left=[]; right=[]
        while b:
            left.append(b[0]);right.append(b[-1]);b=[(t+u)/2 for t,u in zip(b,b[1:])]
        return go(left,j-1)+go(right[::-1],j-1)
    return go(v,depth)
M=F(257,100); k=F(5,8)+x*F(3,8); l=k-F(7,8)
j=(3*k*k-(M*F(5,8))**2*(2*k-1)*(2*k-1)-12*M*k*(k-F(5,8))*(1-k))*25600
assert not any(j-F(951,16)+2067*l-(602108+789504*l)*l*l)
assert 9*M/(4+3*M)==F(2313,1171) and max(9*M/(4+3*M/2),(5*M/8)**2)<3
print('v4 join >56:',pos(j-56))
M=F(323,125);k=F(2,3)+x*F(1,3);z=3-F(7,5)*k; T=3*M/4
j=3-z*z*(2*k-1)*(2*k-1)-12*(M-z)*(1-k)
e=3*((1+T)*k-T/2)-6*k*(M-z)
assert 9*M/(4+3*M)==F(2907,1469) and (2*M/3)**2<3
print('journal join, zero, right:',pos(j),pos(e),pos(3-k*k*z*z))
for scale,cut in [(F(1),0),(F(1000,1001),0),(F(999,1000),243)]:
    p=P(F(i,1000) for i in [1790,146,103,63,66,75]+[0]*14+[-cut])
    if not cut:p=P(p[:6])
    g=(1-x)*p; u=g.d(); a=scale*F(33,160); b=scale*F(297,640)
    U=g+2*x; q=3*(x-b*x*x+a*(U*g-4*x*g*U.d()))
    w=-F(1,3)*q.d(); d2=2*g*(g*u+2*x*(g*u).d()); V=q-g*w
    assert not any((w+1-2*b*x-a*(6*g+6*x*u))*g-a*d2)
    mass=-p(1)*V.d()(1)/w(1)
    assert mass==p(1)*(3-p(1))
    cap=3*b*g(0); r=6*a*U
    checks=[-1-u,3+u,q-F(3,2),V-1,w-(F(1,20000) if cut else (F(1,1000) if scale==1 else 0)),4*g(0)**2-4*x*g*g*u*u,8*g(0)-d2,8*g(0)+d2]
    if cut: checks.append(cap-r)
    else:
        assert cap<scale*F(24929,10000)<r(F(87,100))
        checks.extend([scale*F(2493,1000)-r,-r.d().d()-scale*F(1,10)])
    assert a*(g(F(1,4))*u(F(1,4))/g(0))**2>scale*F(341,1000)
    print(scale,'leaves',*[pos(t) for t in checks])
    print('time peak, inf F, central D2, mass^2/h^2:',cap,1-4*a-2*b,-2*a*g(0)*u(0),mass)
assert sum(F(3**k,factorial(k)) for k in range(9))>20
assert 2*F(179,100)*F(3,5)/20000>F(4,3)*F(1,12500)
print('transfer test OK')
```

Observed output:

```text
v4 join >56: 7
journal join, zero, right: 5 1 1
1 leaves 1 1 1 1 3 1 1 1 6 1
time peak, inf F, central D2, mass^2/h^2: 159489/64000 -241/320 2427777/2000000 1697951/1000000
1000/1001 leaves 1 1 1 1 3 1 1 1 6 1
time peak, inf F, central D2, mass^2/h^2: 14499/5824 -547/728 220707/182000 1697951/1000000
999/1000 leaves 1 1 1 1 5 1 1 1 3
time peak, inf F, central D2, mass^2/h^2: 159329511/64000000 -240439/320000 2425349223/2000000000 2
transfer test OK
```
