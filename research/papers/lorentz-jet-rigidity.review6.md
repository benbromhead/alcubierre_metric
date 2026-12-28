# A08e · sixth review · mathematical correctness

<!-- review: correctness 657291567e29d47b7829cff92c1ff33650be17177cdbd850d6c8102848d52acd -->

**Role: independent correctness reviewer (agent). Verdict: accept the two assertions, the analytical endpoint and the conditional chart reduction; hold submission.** [Draft v4](lorentz-jet-rigidity.md), 45,254 bytes, SHA-256 `657291567e29d47b7829cff92c1ff33650be17177cdbd850d6c8102848d52acd`. No independent Lean replay or human specialist approval.

**Abstract.** For positive transported jets on the whole affine line with the pointwise residual sign and all three amplitudes bounded by $c$, the archived rigidity implication stops at $3/11$. I find the analytical extension through $1/2$ sound, including the case of a discontinuous fourth jet. A geometric conclusion needs one unbroken variable-argument chord complete in both directions in a single chart with a single-valued profile. The $3/4$ products disprove unrestricted relaxation but have infinite negative total integral. Separately, the journal's $53/100$ and $4/7$ arguments survive my checks. I obtain a **review-only analytical refinement to $15/26$** by correlating two box coordinates. None of these larger constants is certified or asserted sharp. There is no state, general ANEC or splitting theorem here.

## 1. Scope and requests

I used [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md), [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L73), [012](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L71), [029](../../logs/029-draft-and-request-reconciliation.md#L12), [035](../../logs/035-manuscript-reconciliation-after-consolidation.md), [the v3 objections](../../logs/20261228T050002Z.md#lorentz-jet-review), [the endpoint proposal](../../logs/20261228T060002Z.md#a08e9--the-degenerate-corner-at-one-half) and the subsequent evidence identified below. Dispositions concern **these bytes only**.

| Request | Disposition |
|---|---|
| R17a | Met, scope and §§4–5. The shared plane kernel is copied, not imported. The different product in (5) rather than focusing itself warrants a companion. |
| R17b | Met, §4. Weighted curvature is not expansion. Global hypotheses and the finite-five statement/proof distinction in [7] are now explicit. |
| R17c | Met, abstract and §1. Sign, positivity, five transport laws, three bounds and whole line all present. |
| R17c.1 | Met, abstract and §2. The principal coefficient vanishes also at $Q=0$; the argument does not cancel it. |
| R17v3C1 | Met, §3.3. Maximal de Sitter chords distinguished from the two-finite-end cut. |
| R17v3C2 / R17v3L1 | Both met, §4 and [11–12]. Scans support the narrow branch comparison; use the printed Friedmann equation, not an inferred action dictionary. |
| R17v3E1 | Checked A08e.3–8 individually in §§2,4 below: strict reweighting, product threshold, extensions and zeros, scalar and state freedom, bounded flux, slab and product signs. |
| R17v3E2 | Checked both limiting arguments in §2 below. No continuity of the last jet or lower bound on the full quadratic form at the corner is needed. |
| A08e-P1 | Met, §§3.1–3.3: one profile and two affine divergences, not just an extended metric. |
| A08e-P2 | Met, §§3.3–3.4: nilpotent part, component norm, derivatives and zero rule. |
| A08e-P3 | Met, §§3.3,4. Two-ended background in [5]; products not in the finite-integral class. |
| A08e-P4 | Met, §4, quantum-origin qualification and perturbative selection in [11–12]. |
| A08e-P5 / R24e | **Open transfer** to Track B; details in §5. No clearance for the receiving manuscript. |
| R1 / S10.4 | Partial, §5. Public source pairs and pins checked, historical environment and independent replay missing. |
| R2 / S10b / S10.6 | Met locally: abstract states the dimensionless regimes; §3.4 gives units, counts, signs, finite shift and Planck examples. |
| R3 / S10.1 | Met for the named witnesses, not the general problem. The joint test is separate and not an order-reduction premise. |
| R4 | Met for the chart cases, including loss of the residual sign in the polynomial extension. An open image need not be a proper map. |
| R5 / S10d / S10.7 | Met under (8): three distinct tensors, sign versus convergence, two coefficients and several notions of completeness. No general matter identification. |
| R6 | A01 hemisphere not applicable; full de Sitter shortcut, completeness and extension tests checked separately. |
| R7 / S10a / S10.2 | Retain as technical support for Track B, not a rival FRW classification. All real coefficient signs, same line hypotheses; outside them the general cells remain open here. |
| R8 | **Hold for human QFT-on-curved-spacetime specialist review.** |
| R9 / S10.3 | Met. Title and abstract concern a real-line inequality, not propulsion. |
| S10c / S10.10 | Met. Separate from P05; mathematics with a conditional geometric interpretation, not a demonstrated public discovery pipeline. |
| S10e / S10.8 | Local key, dot/prime distinction, renamed flux data and numbered primary references work. Keep the journal's local symbols separate on transfer. |
| S11a / S10.9 | Open: four early originals unchecked [13]. |
| S11b / S10.9 | Met for the narrow comparisons in §4, with edition caveats in §6 below. No attribution of an error to an unseen journal version. |
| S12a / S10.5 | This is the correctness half with its own executed calculation. Require separate physics and calculation on the identical digest. |
| S12b | §5 of v4 gives a runnable Cartesian reduction. My independent reduction and calculation follow; provenance is partial, not proof of historical execution. |
| S12c | Individual checks here do not close R8, R1, or any sibling review. |

| Notation for this report | Meaning |
|---|---|
| $q,Q,\ell,s$ | Minkowski square, its transported value, normalized affine variable and normalized straight parameter; units length squared |
| $p,p_j,D$ | Positive inverse conformal factor, its order-$j$ argument jets and $p^{-2}d/d\ell$; dots denote affine derivatives |
| $m,X,u,v,R$ | Combinations in (1), two mixed Ricci roots and trace; inverse length squared |
| $\alpha,\beta,c,D_*,\epsilon$ | Length-squared coefficients, dimensionless ceiling, larger absolute coefficient and independent joint tolerance |
| $f,F,\theta,\kappa,N,T$ | Differentiated factor, null coefficient, half expansion, normalized Ricci, residual polynomial and $p^2N$ |
| $W,Z,\sigma,e,h,Y,\mathcal P$ | (6) numerator, its quotient, logarithmic rate, two normalized coefficients, (7a) reweighting and quadratic form |
| $\lambda,a,\rho$ | $Q/p^2$, reciprocal on tails and strip radius |
| $H,U,r,b_r^*,w_r^*,M,V$ | $p^2,pp_1$, log-radius, normalized radial scale and logarithmic slope in §3 below, signed normalized $m,v$; stars are labels, not derivatives |
| $y,z,t,d,\nu,B_c$ | $\beta(u,v,\theta)/f$ respectively, second correction coefficient, weight exponent and $c/(1-c/3)$ |
| $g,\eta,J,\mathsf P,n,b,k$ | Conformal and flat metrics, $x^\flat\otimes x^\flat$ using $\eta$, $\eta^{-1}J$, straight tangent, $2\eta(x,n)$ and normalized affine tangent |
| $G,T^Q,E,A_E$ | Effective total, prescribed model, residual and residual metric coefficient |
| $L,K,w,\mu,\zeta_0$ | Example length, $L^{-2}$, product sign, throat inverse area and throat cosine square |
| $P,\xi,\gamma,\Phi$ | Bounded flux profile, scalar correction, auxiliary coefficient and flux; derivatives there are in $q$ |

## 2. The reduction and the critical tail

Pointwise differentiation through $p_3$ makes $p,p_1,p_2,p_3$ continuous and gives $DQ=1$, $Dp_j=p_{j+1}$. No global inverse is needed. With $m=pp_1-Qp_1^2$, $X=Qpp_2$, the cancellation in $Dm=(p-2Qp_1)p_2$ and $D(p-Qp_1)=-Qp_2$ gives

$$
D(p^2Df)=-8\alpha[3p(2m-X)p_2+4p^3p_3+Qp^3p_4].
$$

In $2Fpp_2-D(p^2Df)$ the $\alpha m,\beta m,\alpha X$ coefficients inside the last bracket of (1) are $-32+48,-16,-16-24$. Thus $\ddot f=F\kappa-T$, with $F=f-8\beta m$, not $f$. Since $\theta\dot m=-m\kappa/2+X\theta^2$, differentiating $2m\theta$ cancels the unwanted Ricci term with precisely the factor $-4\beta$. This gives (6), and the quotient rule gives **positive** $e\sigma\theta$ in (7).

The inverse identities are $24m=3u-v$, $8X=v-u$, $12(m-X)=3u-2v$. At $3/11$, $f\ge10/11$, $F\ge6/11$, $|e|\le2/5$, $|h|\le1$. Thus the dissipative form dominates half the sum of squares, and $1+(2-e)^2\le10$ suffices. Negative $Z$ persists rightwards, positive $Z$ leftwards; on the corresponding half-line $1/Z-\ell/20$ is nondecreasing, impossible at that end. Reuse (7) after $Z=0$, then (4); both jets vanish. At $9/20$ the unweighted determinant lower bound $2-10(3/17)-4(3/17)^2=32/289$ is already positive. None of this assumes a derivative of $p_4$. Removing strict positivity admits $Q=p=0,p_1=1$, higher jets zero. Negative ceilings are infeasible. At the constant witness $f=F=1$, all hypotheses hold for $0\le c\le3/11$; the second conjunct itself checks less.

**A08e.3 and .9.** For $Y=W f^{-5/3}$, the cross coefficient in $-f^{2/3}\dot Y-T/f$ is $(5/3)(2-e)-2$, not twice this value. The matrix depends affinely on $(y,z)$; the exact determinants in §7 are scaled by nine. Three corners are positive definite and one semidefinite. A convex combination with any positive weight on a definite corner is definite. On every smaller closed square there is a uniform positive minimum on the unit circle. This includes the exceptional coefficient cases $\alpha=0$ or $\beta=0$ even at equality. With both coefficients nonzero the only possible failure of strictness is $y=-z=3/5$, $e=4/5,h=2$; there only $\sigma^2$ is controlled. One may not invoke uniform Riccati coercivity there.

Here are my checks of the noncompact step in v4, independent of the later journal inequalities.

1. $\dot\lambda=1+2\lambda\theta$ gives $\dot\lambda^2=1-4\lambda m$. Bounded $m$ suffices to choose the strip even if $m\equiv0$. Inside, $|\dot\lambda|\ge1/2$ with constant sign on each component. Any two points are at distance at most $4\rho$. Hence no component has an infinite endpoint; both boundary values exist by continuity on the **whole line**. Equal boundary values contradict strict monotonicity. Each visit therefore contains a zero of the strictly increasing $Q$. Even an accumulation of contacts from outside cannot make $1/\lambda$ unbounded on the tails.
2. There $|\theta|^2\le \rho^{-1}(|m|+|\theta|)$, and $\dot\theta=-\theta^2-aX$, $\dot m=(a+2\theta)X$ are bounded. A nonzero value of the monotone $Y$ selects an infinite end where its magnitude cannot decrease towards zero. An infinite limit would force $\sigma=f^{2/3}Y-(2-e)\theta$ eventually to one sign with magnitude bounded below, impossible by the mean value theorem for bounded $\log f$.
3. On a closed half-tail a continuous function with finite limit is uniformly continuous. Thus $Y$ is uniformly continuous without any bound on $\dot Y$. Bounded $\sigma$ makes $f$ Lipschitz; $X=(1-f-16\alpha m)/(8\alpha)$ is then Lipschitz, so $\sigma$ itself and $\mathcal P$ are uniformly continuous by the displayed relation and the floor on $f$. Adding $(7/6)^{-2/3}$ times a primitive of $\mathcal P$ to $Y$ gives a nonincreasing function. Fixed-width positive spikes of $\mathcal P$ arbitrarily far out would contradict convergence of $Y$. This proves $\mathcal P\to0$ without integrating $T$.
4. Every cluster tuple has to be at the exceptional corner with $\sigma=0$; saturation fixes $f=5/6$. The unique limit of $\theta$ is $t_*= (5/6)^{5/3}\lim Y\ne0$ and $(\beta m_*,\beta X_*)=(1/12,-1/8)$. In fact $\alpha/\beta=1/2$ would be necessary by the trace. Bounded $a$ and $\theta^2=-a(m+\theta)$ exclude $m_*+t_*=0$. Thus $a$ has a finite limit. **Both** derivatives in (7b) now have limits; a nonzero derivative limit contradicts convergence by the mean value theorem at either end. These equations force $a_*=-2t_*$, $X_*=t_*/2$, $m_*=-t_*/2$, whereas $\beta(m_*+X_*)=-1/24$. This contradiction disposes of the only corner. When $Y\equiv0$, (7a) forces $\sigma=0$ even there and $2-e\ge6/5$ forces $\theta=0$.

The [06:00 argument](../../logs/20261228T060002Z.md#L74) also works: on translated length-one intervals compactness separates the limiting nonzero-$Y$ zero set from any fixed closed set away from it. Vanishing integrals imply convergence in measure there. Uniform bounds give $L^1$ convergence of $m,X$; $\dot a=-a(a+2\theta)$ and $\dot\theta$ give a uniformly convergent subsequence of $a,\theta$. The integral equations then give the same incompatible constants. V4's uniform-continuity route is simpler.

## 3. Separate analytical evidence, not in v4 or any receipt

I checked [18:00 lines 5–72](../../logs/20261228T180002Z.md#L5) (SHA-256 of those LF-terminated lines `a94756381200375fa3fff76a815e11a8594ff7621208d65daff04c540e0a414f`).

**A08e.10.** On the open image interval of $Q$, $H'=2U$, $qU'-U=X-m$. For $\beta\ne0$ the bound on $(U/q)'$ is integrable towards the farther same-sign end, including on a negative interval; this is not a claim that $Q$ is onto. At infinity a nonzero limit of $U/q$ gives the same limit of $H/q^2$ by integrating $2U$ with a quadratic error bound from the tail supremum. Negativity or finite $\int dq/H$ follows. At a finite nonzero end the bounded derivative gives a finite limit of $H$, necessarily zero. Linear vanishing **would** allow infinite affine length. But $qU^2=(U-m)H$ forces $U\to0$. Integration back gives $|\beta U|\le5c/12$ (at zero use $m=U$). This needs no sign or scalar bound. The resulting $7c/3$ estimate concerns $|4\beta q p_1^2|$, not $N$.

**A08e.10a.** Write $r=\log(|q|/q_{\rm ref})$ and abbreviate $b_r^*=|\beta|H/(c|q|)$, $w_r^*=qU/H$ by $b_*,w_*$ here. Set $(M,V)=\operatorname{sgn}(q)|\beta|(m,v)/c$. For $c>0,\beta q\ne0$, $d/dr=qD$ on either sign. Thus

$$
 M=b_*w_*(1-w_*),\quad (\log b_*)_r=2w_*-1,\quad (w_*)_r=q(m+X)/H=V/(12b_*).
$$

For $w_*\le1/2$, $b_*|w_*|\le2|M|$ and $b_*w_*^2\le|M|$, including large negative slopes. Otherwise $b_*$ increases up to the first hit of $1/2$ or an end. The derivative of $b_*^{-1}-12(w_*-1/2)^2$ is $-(2w_*-1)(1+V)/b_*\le0$. A hit gives $b_*=4M\le2/3$; a finite outer end without a hit is impossible by .10. At infinity .10 bounds $b_*\le5/6$, so the nonnegative log derivative has finite integral. A sequence tends to zero in that derivative, enough to bound the limit of $b_*$ by $2/3$. Therefore at the starting point

$$
 b_*^{-1}\ge D_b(w_*),\qquad D_b(j)=12j^2-12j+9/2.
$$

The maximum of $j/D_b(j)$ on $j>1/2$ occurs at $\sqrt{3/8}$; $D_b(j)-4j^2=8(j-3/4)^2$. This proves both stated bounds. Zero argument follows by continuity; zero ceiling or coefficient by .10 and $U-m=qp_1^2$.

**A08e.11 and .11a.** Use $x_*=Q\theta/p^2$; $x_*\theta=-m-\theta$, $\dot x_*=-m-X$, hence $-(x_*\theta^2)^{\displaystyle\cdot}=(-m-2\theta+3X)\theta^2$ (no singularity at zero). For $W_d=W-d\beta x_*\theta^2$, $Y_d=W_d f^{-\nu}$, direct collection gives

$$
 e_d=(8-d)\beta m/f-dt,\qquad h_d=8\beta(m-X)/f+d\beta(3X-m)/f-2dt,
$$
$$
 -f^{\nu-1}\dot Y_d-T/f=\nu\sigma^2+[\nu(2-e_d)-2]\sigma\theta+(2-h_d)\theta^2.
$$

At $d=16/5$ these reduce to the journal coefficients. My exact arithmetic (§7) verifies every corner for $c=53/100,\nu=12/5$ and $c=4/7,\nu=239/100$, and the **negative** old-weight determinant at $4/7$. That failure is of a box test only. For the two successful tests the matrix is affine, finite positive-definite vertex matrices have a common positive eigenvalue floor, and $Y_d=f^{1-\nu}[\sigma+(2-e_d)\theta]$. Both bounds on $f$ therefore yield $\dot Y_d\le-\delta Y_d^2$ for some fixed $\delta>0$. The reciprocal argument and positivity of the form force $\theta=0$ and hence both jets zero. Neither a minimum determinant on an unconstrained cube nor a grid search is a sharp geometric cutoff.

**A08e.12 · new in this report; analytical, for independent recheck.** The same barrier gives more than two independent bounds. I get

$$
 |\beta(U+m/2)|\le(223/500)c.
$$

Indeed for $w_*\le1/2$ the triangle bound is $1/3+1/12=5/12$ in units of $c$. For $w_*>1/2$ bound $b_*|w_*(3-w_*)|/2$ by $|w_*(3-w_*)|/(2D_b(w_*))$. Both quadratics $(223/500)D_b(j)\pm j(3-j)/2$ have positive leading coefficient and negative discriminant (§7). The exceptional cases follow as for .10a. Since $U=-\theta$, this clips the box by a pair of parallel planes:

$$
 |y|,|z|\le B_c,\quad |t|\le(371/1000)B_c,\quad |t-(3y-z)/48|\le(223/500)B_c.
$$

For **$c\le15/26$** use the enclosing set at $B_c=5/7$. Divide all three coordinates by $5/7$. The lower face is the maximum of $-371/1000$ and $(3y-z)/48-223/500$ in these rescaled coordinates. Its crease $3y-z=18/5$ cuts the square at $(1,-3/5),(13/15,-1)$, so the four corner lifts and these two lifts suffice; the upper six are their central reflections. With **$d=3,\nu=12/5$**, the least of the twelve determinants is $29279/12250000>0$. Affinity of the **matrix**, not of its determinant, extends the uniform floor. The preceding Riccati argument now proves the claimed stronger sufficient test. This is not a revision of v4, a formal result or a resolution of the gap to $3/4$.

**Additional journal-only checks, A08e.10b–c.** [Lines 74–109](../../logs/20261228T180002Z.md#L74), LF SHA-256 `6eca2f9f693305e3a42db110f68c9a0b6ed21ec36965f657d154671d7facfd13`. For $\zeta_0=\cos^2(r/\sqrt8)$ and $H=2\mu q\zeta_0/3$, the stated slope ranges over all reals and $b_*^{-1}=D_b(w_*)$ at the Ricci ceiling $|\beta|\mu$ for nonzero $\beta$. Thus both sign-free maxima are attained, not estimates from samples. I get $(u,v,R)/\mu=(2\zeta_0-1,-1,6\zeta_0-4)$ and $d\ell=3\,dr/(2\mu\zeta_0)$; the two finite argument cuts are infinitely far affinely. The proper radial distance makes $\zeta_0=\operatorname{sech}^2(\sqrt{\mu/3}\,x_{\rm rad})$. The cosh warp has a positive minimum, so conservation of signed slice speed times the fourth power of the radius bounds radial speed and slice parameter rate. Completeness of the slice then gives completeness, hence no regular extension by the null-chain test below. Achronality follows by conformality, not by global hyperbolicity: a sufficiently long de Sitter time interval at fixed angle gives a diamond approaching a missing radial edge, and the domain retracts to $S^2$. This is not the [log-cosh radius of R20 (2)](cauchy-chart-counterexamples.md#L92).

Writing $A_0=\mu\alpha,B_0=\mu\beta$, $D_0=1+2(B_0-A_0)/3,D_1=2A_0/3-2B_0$, I get $\kappa=-\mu^2\zeta_0^2/3$ and $T/\kappa=D_0+D_1\zeta_0$ from (4). The mean of $\zeta_0$ weighted by $\zeta_0\,dr$ is $3/4$, giving total integral $-\pi\mu/\sqrt2$ and residual/total ratio $1-(A_0+5B_0)/6$. Thus average and pointwise tests differ. The two endpoint inequalities on this affine function require $B_0\ge3/4,A_0\ge B_0+3/2$, so $\sup|\alpha R|=4|A_0|\ge9$ (end limit). The mixed radial and tangential Hessian entries of $R$ in units $\mu^2$ are $8\zeta_0-12\zeta_0^2,-4\zeta_0(1-\zeta_0)$; insertion into (8) gives $E_{\rm rad}/\mu=1+B_0/3-3D_0\zeta_0-3D_1\zeta_0^2/2$ and $(E_{\rm rad}-E_{\rm tan})/\mu=-2\zeta_0(D_0+D_1\zeta_0)$. Their sum is positive in the NEC region, and density negative near the ends. At $(9/4,3/4)$, $E=5\mu g/4$, $\min f=-1/2,\min F=-3/2$. The warp length is $\sqrt{3/\mu}$, but $dR\ne0$ at its zero. Matching $n_s$ scalars needs $\mu\ell_P^2=270\pi/n_s$ and the additional source coefficient $-n_s/(17280\pi^2)$. No state or small-and-slow witness follows.

## 4. Tensor reduction, counterexamples and physical limits

With signature $-+++$ and (8), $\partial_i\partial_jp=2\eta_{ij}p_1+4J_{ij}p_2$. Contracting the conformal connection gives $p^2\mathrm{Ric}=2p\partial^2p+\eta(p\Box_\eta p-3|dp|_\eta^2)$, hence the mixed tensor is $uI+8pp_2\mathsf P$ with $\mathsf P^2=q\mathsf P$. Its squared trace invariant is $3u^2+v^2$ even when not diagonalizable. For any radial scalar $S$ the mixed Hessian is

$$
 (2p^2-4qpp_1)S'I+(4p^2S''+8pp_1S')\mathsf P.
$$

The nonmetric multiplier in the third tensor relative to Ricci is $u+v-2R/3=-8m$. Substitution gives $g^{-1}E=A_E I+4N\mathsf P$, $A_E=\operatorname{tr}_g E/4-qN$, trace $-R-\alpha\Box R+\beta(R^2/3-3u^2-v^2)$. Thus $E_{nn}=b^2N/p^2$; only $b\ne0$ permits $n\mapsto n/b$, reversing orientation if necessary. The affine tangent is then $k=p^2n$ and $E_{kk}=p^2N$, not $N/p^2$. There is no implication $\kappa\ge0$ in general. At $b=0$ the projections vanish regardless of $N$.

The two divergent integrals in (10) give exactly the transport domain, not coverage of all $q$. Only after constancy does $Q=p^2\ell+Q_0$ cover the line. One profile then fixes the metric factor, not missing points: the punctured example extends. The past-sheet bump disjoint from $(t,t-1,0,0)$ shows why a line test alone fails without single-valuedness. Straight chords are achronal even against absolutely continuous timelike competitors by integrating the strict Minkowski cone inequality. This comparison does not cross an arbitrary extension.

**A08e.4–6, .8.** Y/N/? mean holds/fails/unknown in NEC/WEC/DEC/SEC order, globally except for a point row. Negative null sign precludes all four by timelike approximation. No energy conditions are assigned to a hypothetical independent quantum state.

| Case | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| All-null residual sign only, without full tensor data | ???? | ???? | Y??? |
| Constant, puncture, inversions, flat extension | YYYY | YYYY | YYYY |
| Sine or separate-sheet bump at zero coefficients | NNNN | YYYY | NNNN |
| Stated de Sitter patch and full extension | YYYN | YYYN | YYYN |
| Nonvertex polynomial test or sufficiently thin slab | NNNN | NNNN | YNNY |
| Full positive polynomial component | NNNN | NNNN | NNNN |
| Product $w=-1$ | NNNN | NNNN | YNNY |
| Product $w=+1$ | NNNN | NNNN | YYYN |
| Journal throat in its residual NEC region | NNNN | NNNN | YNNY |
| Journal throat $A_0=0,B_0>0$ | NNNN | NNNN | NNNN |

* Flat inversion pulls back $\eta$ to $q^{-2}\eta$. Both half-lines pass all curvature and derivative cuts with $f=F=1$ but fail one end; the flat extension preserves achronality, not the blowing-up jets. For the sine, $N=-2p\sin q$; a nonzero compact sheet bump has negative second derivative somewhere. Both full metrics have bounded $p^2,p_1/p$, so the geodesic system in $(x,\dot x/p^2)$ in its own affine time has at most linear growth in phase norm. They are complete, yet the sign fails. Zero coefficients make the scale tests vacuous.
* In a connected same-dimensional $C^2$ extension, local null fields spanning the tangent space give a four-time endpoint map with invertible derivative at zero. The geodesic flow is $C^1$, so finite broken-null reachability classes are open; reversibility and connectedness give just one. A first exit thus requires a finite-affine null end at a regular point. This excludes such extensions of null-complete examples, not lower regularity extensions.
* For de Sitter $m=K/4,X=0$, yielding amplitudes $(1/4,1/16,1/16)$ and $f=11/12,F=7/8$ at $\alpha=\beta=L^2/48$. The primitive $-4L^2/p$ diverges only at the lower maximal end; cutting to $0<q<L^2$ gives two finite ends. The displayed embedding pulls back the ambient metric to $g$ and omits the region with last coordinate $\le-L$. The full hyperquadric has linear geodesic equations and every finite null segment travels spherical distance below $\pi$ on its conformal cylinder. Thus completeness, inextendibility and achronality survive there without repairing the patch premise. $H^{(1)}=0,H^{(3)}=3K^2g$ gives three negative metric multiples.
* The polynomial cone point has $(R,R',R'')=(0,-72,96)$, $\Box R=-576$, $(G,T^Q,E)=(-8J,-144g-128J,144g+120J)$. Timelike boosts suppress the null square, giving negative residual density; trace reversal preserves SEC. On $|q|\le10^{-3}$ the draft's bounds $|m|,|X|<0.00101$ imply $|R|<0.073$, $|u|,|v|<0.025$, $f>0.975,F>0.967,N/p>29$ by direct substitution. The negative trace-reversed metric coefficient persists on a sufficiently thin slab. The finite slab cuts extend; near the simple negative root $N/p\to2(q_--1)<0$ at infinite affine distance. At the other end $R\sim-4q^5$ at finite affine distance; constant-$q$ chords are complete. The null-chain test excludes a regular extension of this **larger incomplete** domain. Conformal achronality still holds.
* The product decomposition gives complete factors (including the Lorentzian hyperquadric by its linear geodesic equation). On both signs $m=-X=w/(4L^2)$, $\kappa=-1/(2L^4)$, $T=F\kappa$, $F=1-2w(\alpha+\beta)/L^2$. Thus residual NEC needs $w(\alpha+\beta)\ge L^2/2$, whereas the upper amplitude implies $|\alpha|+|\beta|\le2cL^2/3$. The sharp **family** value $3/4$ is attained with amplitudes $(3/4,3/4,0)$, $f=3/4,F=0$ and $E=-3w g/(2L^2)$. Both total and model are negative on a variable-argument null tangent, also for the positive sign (radial pressure plus density $=-2K$). This corrects report 3. The integral is $-\infty$, not $L^1$.
* For the smooth metric, direct divergence of $A_Eg+4NJ/p^2$ gives $[2A_E'+8qN'+4(5-6qp_1/p)N]x_b=0$ using conservation. With $N>0$, $\phi'=\sqrt N/p$ and potential $-A_E-2qN$ reproduce the residual; the field equation follows from conservation off the vertex and continuity there. No canonical scalar extends that representation to negative $N$. A traceless radial addition with mixed $\mathsf P$ coefficient $B_s$ obeys $q(B_s/p^4)'+3B_s/p^4=0$; the resulting $C_s p^4/q^3$ is excluded by smoothness through a nonvertex cone, not on separate products. It is not a state prescription.

**Regime and coupling.** With light speed one, $\ell_P^2=G_N\hbar$ and physical stress multiplied by $8\pi G_N$, tracing (8) gives $\alpha\Box R-\beta\mathcal E_4/2$. By [1–3], before an additional finite term,

$$
 (\alpha,\beta)/\ell_P^2=(n_s+3n_M+\chi n_v,\ n_s+11n_M/2+62n_v)/(360\pi),
$$

with real scalars, Majorana count $n_M=2n_D$ for Dirac fields, and vectors, $\chi=-18$ or $+12$. A Lorentzian **source** addition $+\hbar\zeta\int\sqrt{-g}R^2$ gives $+2\hbar\zeta H^{(1)}$ before conversion by negative twice inverse-metric variation, hence $\Delta\alpha/\ell_P^2=-96\pi\zeta$, $\Delta\beta=0$. Nonempty lists have $\beta>0$. The one-scalar scalar test alone permits $|R|\ell_P^2\le1080\pi/11$ at $3/11$; the de Sitter tuning has $L^2/\ell_P^2=2/(15\pi)$ and $R\ell_P^2=90\pi$. For the positive product, $(n_s,n_M,n_v)=(58,0,1),(13,0,1)$ respectively give $L^2/\ell_P^2=8/(9\pi),5/(9\pi)$ and $R\ell_P^2=27\pi/4,54\pi/5$. Replication changes Planck ratios, not the $3/4$ cost.

There is **no nonzero coupling minimum** required by the theorem. The sufficient floors are $f\ge1-c/3,F\ge1-5c/3$ (at $1/2$: $5/6,1/6$); actual complete rigid solutions have both equal to one. The independent frame test demands $D_*\|\mathrm{Riem}\|\le\epsilon$ and variation lengths $(\|S\|/\|\nabla^j S\|)^{1/j}\ge\sqrt{D_*}/\epsilon$ for scalar and curvature tensor, $j=1,2$, wherever defined. At zeros use the undivided inequalities: for $D_*>0$, the first scalar inequality along compact smooth paths propagates a zero by Grönwall. The cone fails already at first order and has unbounded Cartesian-frame components along it. The de Sitter and product derivatives vanish, but component costs are $\sqrt{24}/48$ and $3\sqrt{12}/8$ by counting $2d_{\rm fac}(d_{\rm fac}-1)$ curvature entries. Reducing $K$ at fixed coefficients helps only the de Sitter example, still without the chord; product NEC needs $D_*\ge L^2/4$. These are deductions, not fitted extrema.

**A08e.7 and the distinct A08e.2.** For a bounded smooth positive $P$ on all real $q$, $\beta\ne0$, put $\xi=-\alpha R/3$, $\gamma=2\xi-8\beta m$. Then $|\xi|\le c/3$, $|\gamma|\le2c$. The derivative of $\Phi=P^3[(2+\gamma)P'-P\xi']$ uses $m'P'-mP''=-q(P')^2P''$, giving

$$P^2N-\Phi'=[-6+2\alpha R+\beta(4u-2v)]P^2(P')^2.$$

Bounding the correction by $8c$ or $(6+8|\alpha/\beta|)c$ gives a **strict** positive margin only below the displayed sufficient cutoff. The bound $|\beta PP'|\le5c/12$ follows from the infinite-end calculation in §3, here simply by boundedness and positivity of $P^2$. The ceiling on $P$ forces both divergent primitives. This application is not the flux declaration itself. [SmallN §9.1–9.3](../anec/round2/small16.md#L202) uses the gradient square $4q(P')^2$ and sign polynomial $N/P$; [Small18 §2.1](../anec/round2/small18.md#L38) uses a **different** two-coordinate argument and $6-26c/3$. [GBX §3](../anec/round2/gbx.md#L47) needs a full spectral tail and affine divergence or growth control for its linear-growth exclusion. None supplies a premise missing here.

## 5. Evidence order, formal boundary and transfer

**Public check.** I retrieved anonymous raw bytes at [ac594619384a5e967345031d24b2ecf6b5ba4809](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs). All nine files per project (27 total) match the local exports, including both source modules, Statements, checksums, receipts and build/configuration files. For each I compared the seven inputs with both checksum maps and every receipt with both source digests. In recorded completion order:

| Project and evidence | SHA-256, Challenge then Main |
|---|---|
| Plane · [Challenge](../proofs/anec-small-plane/Challenge.lean), [Main](../proofs/anec-small-plane/src/Main.lean), [88 plain, 95 paranoid](../proofs/anec-small-plane/receipts.json) · `SmallCurvaturePlane.small_curvature_plane` | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5`<br>`e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| Jet · [Challenge](../proofs/anec-small-lorentz/Challenge.lean), [Main](../proofs/anec-small-lorentz/src/Main.lean), [reported submission 183](../../logs/008-hourly-reconciliation-2026-12-12-utc-posts-9231021.md#L17) → [144 plain, 145 paranoid](../proofs/anec-small-lorentz/receipts.json) · `LorentzClass.lorentz_class_rigid` | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5`<br>`f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| Flux · [Challenge](../proofs/anec-small-lorentz-rigid/Challenge.lean), [Main](../proofs/anec-small-lorentz-rigid/src/Main.lean), [reported submission 254](../../logs/028-new-root-bindings.md#L23) → [223/224/225/227/230/232 plain, 245 paranoid](../proofs/anec-small-lorentz-rigid/receipts.json) · `LorentzRigid.lorentz_rigid` | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497`<br>`8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

All eleven say accepted, exit zero, run-file configuration, with matching build sidecars reported. Each comparator selects only the named target in Challenge versus Main, Nanoda on, `Classical.choice`, `Quot.sound`, `propext` allowed. All toolchains are `leanprover/lean4:v4.35.0`. The three manifests are project-specific but the nine resolved [package records](../proofs/anec-small-lorentz/lake-manifest.json) agree exactly: Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` (input tag `v4.35.0`, Lake request and export HEAD at that commit), plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63` (transitive prefixes). This does not resolve historical manifest warnings. See [archive limitations](../proofs.md): exact historical environment, comparator binary, caches, raw logs and pre-backfill order are missing. Historical executions are **internal-only, not replayable as run** from these inputs. I ran neither Lean nor any evidence code.

Jet Challenge 1–19 and 36–56 equal Main 1–19 and 215–235. `mL,XL,NL` match (1); six real functions, five `HasDerivAt` laws, positivity, cutoff, separate absolute bounds, pointwise sign and simultaneous vanishing match §1. Clause two checks the identity derivative, scalar bound and sign only, despite the comment. The specification `sorry` is not imported. Main 238–334 uses $p^2\mathrm{dfL}=\dot f$, kernel parameter $4m$, product coefficients $2m,2(m-X)$, a one-sided requirement for the latter, and the onto primitive of **one**, not $p^2$. The copied plane block 11–181 equals jet 22–192. Flux Challenge 12–23 equals Main 80–91: positive bounded factor, bounded auxiliaries and product with its derivative, three derivative laws (none for the auxiliary multiplying the profile derivative), flux identity, strict positive margin coefficient and both divergent primitives. Conclusion: vanishing derivative, not a geometric classification.

**Revision evidence.** The [early public draft](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/6d93a11/research/papers/lorentz-jet-rigidity.md) at `6d93a11` hashes to `02ceaf872afdf4b28a3ffb4a2988aaf5b6a10e0874793de2aeb55c70a4dd1a10`. Report [1](lorentz-jet-rigidity.review.md) `347fde697cc2` was present with it; within-revision order unknown. Reports [2](lorentz-jet-rigidity.review2.md) `65e25abde721` and [3](lorentz-jet-rigidity.review3.md) `3892695d1de7` returned 404 there. All three matched the later public snapshot, but target the early text. The [later public constituent](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/lorentz-jet-rigidity.md) hashes to `bcb61a880f4510def43bede0f259104e248b2459d7de70dc794c4e64c4806d44`. The [05:00 record](../../logs/20261228T050002Z.md#L9) `f0622cdad890` binds [4](lorentz-jet-rigidity.review4.md) `22a33bdd86f8` and [5](lorentz-jet-rigidity.review5.md) `700ced5830c9` to v3 `7184aa9efc8ba46006b0e7a356eae86f5da541a934fc17d888aeadc1343af07c`, before [06:00](../../logs/20261228T060002Z.md#L74) `038a019ef199` and the v4 endpoint. None reviewed the header digest.

Five original round-two texts also matched the public snapshot: [Small6 §0.1](../anec/round2/small6.md#L8) `b34b73fd3065` requires the full inverse image of its interval, [H9](../anec/round2/audit-G.md#L98) `9f51da970cef` (LF through 101: `88931b2a4d59`) separates CAS and hand geometry from the kernel, SmallN `8341f24f82bf`, Small18 `e471634c1cd1`, GBX `fdab120f4b76`. These are evidence, not authenticated execution records.

**Transfer is a separate decision.** [Flat companion](flat-frw-rigidity.md) `3b5a04e28c5f585781ac644a860b1024303c0a70c4f24ebfd9df38f460c1be24`, (1), (7)–(9) agrees on tensor signs, but the cosmic-time cubic gives one coefficient, not $h-e=-8\beta X/f$. Do not import its $9/11$ or positive-coupling result. [Track B](non-frw-anec-counterexamples.md#L594) `14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967`, §6 (26)–(29) agrees on the polynomial and product but still says “sharp”. Remove that word, qualify the principal coefficient, limit the formal witness, specify the single profile, **maximal** de Sitter chords and $\alpha=\beta=L_0^2/48$, distinguish [7]'s curvature from expansion and printed proviso from proof, and keep the products outside §1's integrability premise. Label [A.2](non-frw-anec-counterexamples.md#L739) historical; the live file changed. No analytical extension here changes a receiving root, resolves §6.2, or transfers either role's review.

## 6. Primary equations checked

Numbering follows v4. I opened the cited passages, not just abstracts. Unversioned links [2], [3], [10] matched the indicated numbered PDF bytes.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), (2.2)–(2.4), (3.2)–(3.10). Spatial warp including de Sitter slices, traceless pressure inverse fourth power, horizon discussion, negative Euler sign, Majorana count, no added finite term. Their vanishing box coefficient in (3.9)–(3.10) is special.
2. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1), p. 9 (2.13a,b), pp. 14–15 (4.1)–(4.3). First tensor is negative inverse-metric variation per volume, third opposite to (8) with compensating sign. The closed homogeneous isotropic split includes radiation; its conformal vacuum is not given on these domains.
3. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), (2.5)–(2.10), (2.14)–(2.18), (2.27)–(2.28). Dirac counts; zeta/point splitting $-18$ versus dimensional $+12$, dimensionless Euclidean finite term. Conservation leaves an integration constant; the sphere continues to closed de Sitter, not a complete stereographic chord.
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), p. 2 (1)–(3). Opposite signature, argument $-q$, minimally coupled scalar and same form of conformal ansatz, not this stress law.
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2, (4.2). Whole affine background line with zero null curvature, rescaled null convergence, constant Weyl factor or at least reciprocal decay at one end. Transfer uses a bound on the reciprocal for forward completeness, the factor for reverse. At $\alpha=0$ the positive $F$ recovers convergence here; the background need not be complete.
6. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (24)–(27). Positive entropy density multiplier and horizon area expansion give $2\theta+\sigma$ at $\beta=0$; neither horizons nor their variable reciprocal estimate are the jet hypotheses.
7. [Woolgar–Wylie v2](https://arxiv.org/html/1707.09058v2), (1.1), Definitions 1.2–1.3, Theorem 1.6(i) and next paragraph, (4.7) case (2), Theorem 5.1, Lemma 5.2 and proof immediately after. At dimension five in four dimensions and potential $-\log f$, curvature is $\kappa-\ddot f/f=(T+8\beta m\kappa)/f$. The printed extra completeness condition omits finite five, while the proof invokes weighted completeness to apply Theorem 5.1. Here $f\,d\ell$ is complete on the chord by the floor, not globally by hypothesis.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1), (2), discussion at (11)–(13), (16)–(18). Spatial radial warp, non-anomalous sign and counterterm eliminating the box term. No reliance on (15).
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), pp. 13–14 (3.4)–(3.11): opposite third time-component convention, radiation plus cosmological constant, order reduction through first order, division by nonzero velocity at (3.8). Independently, p. 7 (2.3)–(2.6) as displayed leaves an extra Ricci square in the second trace, and pp. 15–16 (3.12)–(3.14) reverse the sign of the correction under expansion. Neither discrepancy is used. [Published edition](https://doi.org/10.1103/PhysRevD.47.1339) PDF and Harvest returned 401; journal wording unchecked.
10. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2), (3), (6)–(9) and following text. Opposite perfect-fluid signature; positive Lagrangian derivative, effective Hessian contribution and separate FLRW conditions, not equivalence of residual positivity with convergence here.
11. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), scan SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`, p. 3730 end §V and §VI. Quantum origin alone does not impose constraints; requiring small corrections does. Taylor branch and vacuum $R^2$ discussion explicitly leave room for differences with matter.
12. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), scan `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e`, pp. 1954, 1957–58 (3)–(9), (30)–(38). The expandable branch from **(9)** uses $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$, not a jet coefficient identification. As a check on [later evidence](../../logs/20261228T150002Z.md#L187), a unit static cylinder gives the three displayed time entries $-18,-6,3$, hence a second coefficient $-2$ after division by three, not (9)'s $-6$. Also the cosine in (31) fails (30) off the turn; (38) is hyperbolic cosine. These do not affect the comparison from (9). At fixed field content the tuned jet product has $L^2\propto\hbar$, not a fixed nonzero classical limit.
13. **S11a unchecked.** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757) and Anderson [1983](https://doi.org/10.1103/PhysRevD.28.271), [1984](https://doi.org/10.1103/PhysRevD.29.615): publisher PDF and Harvest 401. [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X): ScienceDirect returned HTML and Elsevier full-text API 406, no primary equations checked. No priority inference.

## 7. Independent runnable calculation

**Command:** `python3 -` with the block on stdin, standard library, assertions enabled. Executed as my own code in isolated Python eval. No file input. In `check`, the data are two coefficients, $q$, and five local profile jets, with $p>0$ and normalized chord slope one. The mixed Hessian and Ricci basis in §4 yields the two independent residual components before comparison with $N$. Rows print $R,A_E,4N,\kappa,E_{kk}$ at the nonvertex cone, both products in unit lengths, and an off-shell mixed jet. These are point checks, **not** bounds. The remaining calculation checks discriminants and exhaustive vertices, not a simulation or Lean proof. Determinants are scaled by $9,38130625,40000\cdot10625^2$ respectively, with positive signs first, last coordinate fastest. The clipped minimum is unscaled.

```python
from fractions import Fraction as R
from itertools import product

def check(A,B,q,p,d,j,k,l):
    A,B,q,p,d,j,k,l = map(R,(A,B,q,p,d,j,k,l))
    # Mixed tensors a I + b x (eta x)^t with P^2=qP; n normalised by 2 eta(x,n)=1.
    u=12*d*(p-q*d)+4*q*p*j
    h=8*p*j
    v=u+q*h
    r=3*u+v
    rp=24*(3*(p-q*d)*j+q*p*k)
    rpp=24*(-3*q*j*j+(4*p-2*q*d)*k+q*p*l)
    C=(2*p*p-4*q*p*d)*rp
    D=4*p*p*rpp+8*p*d*rp
    box=4*C+q*D
    a=u-r/2+A*(2*C-2*box+r*r/2-2*r*u)/6+B*(u*u-2*r*u/3-(3*u*u+v*v)/2+r*r/4)
    b=h+A*(2*D-2*r*h)/6+B*h*(u+v-2*r/3)
    m=p*d-q*d*d
    N=8*A*p**3*(q*l+4*k)+p*j*(2+16*(A-B)*m-40*A*q*p*j)
    assert b==4*N and 4*a+q*b==-r-A*box+B*(r*r/3-3*u*u-v*v)
    print(r,a,b,p*p*h/4,p*p*b/4)
check(1,1,0,1,0,-1,1,0)
for w in [-1,1]:
    check(R(w,8),R(3*w,8),w,1,R(w,2),R(-1,4),R(3*w,8),R(-15,16))
check(R(2,3),R(-3,7),-3,2,1,-1,4,-7)

# Positive-quadratic test for c-normalized bounds above w=1/2.
for C,lam in [(R(371,1000),0),(R(223,500),R(1,2))]:
    for i in (1,-1):
        a,b,d=12*C+i*lam,-12*C-i*(1+lam),9*C/2
        assert a>0 and b*b-4*a*d<0

def det(c,D,s,triple):
    y,z,t=[c*x/(1-c/3) for x in triple]
    m,X=(3*y-z)/24,(z-y)/8
    e=(8-D)*m-D*t
    h=8*(m-X)+D*(3*X-m-2*t)
    return s*(2-h)-(s*(2-e)-2)**2/4
signs=(1,-1)
for c,D,s,Z,scale in [(R(1,2),0,R(5,3),0,9), (R(53,100),R(16,5),R(12,5),R(5,12),38130625), (R(4,7),R(16,5),R(239,100),R(371,1000),40000*10625**2)]:
    print(c,*(scale*det(c,D,s,(i,j,k*Z)) for i,j,k in product(signs,signs,signs if Z else (1,))))
print('old weight',det(R(4,7),R(16,5),R(12,5),(-1,1,R(371,1000))))
Z=R(371,1000)
low=[(1,1,-Z),(1,-1,R(1,12)-R(223,500)),(-1,1,-Z),(-1,-1,-Z),(1,R(-3,5),-Z),(R(13,15),-1,-Z)]
values=[det(R(15,26),3,R(12,5),(i*y,i*z,i*t)) for i in signs for y,z,t in low]
print('clipped',len(values),min(values))
```

Observed output:

```text
0 144 120 -2 30
-6 3/2 0 -1/2 0
6 -3/2 0 -1/2 0
384 258684/7 48144/7 -16 48144/7
1/2 23 0 44 27
53/100 145023791 2229071 191361479 27239 9452759 12276599 77633231 31917551
4/7 17574382082364 437147114364 23319424886364 78925310364 264685670364 1437244526364 9094262474364 4163556722364
old weight -18137401/2822265625
clipped 12 29279/12250000
```
