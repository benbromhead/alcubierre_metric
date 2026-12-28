# A08e · independent physics review · revision 4

<!-- review: physics 657291567e29d47b7829cff92c1ff33650be17177cdbd850d6c8102848d52acd -->

**Role: physics. Agent verdict: retain as a mathematical companion; hold external submission.** [Reviewed draft](lorentz-jet-rigidity.md), 45,254 bytes, SHA-256 `657291567e29d47b7829cff92c1ff33650be17177cdbd850d6c8102848d52acd`. No reliance on another review of these bytes. This is not peer review.

**Abstract.** For a positive transported jet on the entire affine line, the residual sign and three amplitude bounds suffice at $c\le3/11$ in the archived statement and at $c\le1/2$ by the draft's analytical argument, including equality. A complete constant-argument line, a complete extension, or a small scalar is insufficient. The nonconstant $3/4$ products have parallel curvature but order-one component amplitude, zero null coefficient and a divergent negative total integral. The canonical scalar on the thin slab realizes only the residual; neither field counts nor conservation supply a quantum state. I find a minor frame qualification for the positive product, not a change in its measured norm. The separate journal arguments at $53/100$ and $4/7$ also pass my analytical checks; **neither is in this draft or a receipt**. Keep Track B transfer, four primary-source comparisons, clean independent replay and human QFT-on-curved-spacetime review open.

## 1. Dispositions on this digest

I used [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md), [the numbered crosswalk](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) lines 64–73, 84, 132, [the dotted correction](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md) line 71, [029](../../logs/029-draft-and-request-reconciliation.md), [035](../../logs/035-manuscript-reconciliation-after-consolidation.md), the [v3 objections](../../logs/20261228T050002Z.md#lorentz-jet-review), the [endpoint request](../../logs/20261228T060002Z.md#a08e9--the-degenerate-corner-at-one-half) and the [later carry-forward](../../logs/20261228T170002Z.md) lines 131, 145. “Met” means only for this text and its examples. Section numbers in the table refer to the draft unless specified.

| Request | Recheck and disposition |
|---|---|
| R1 · S10.4 | Partial. Exact public statements, solutions, input pins, targets, receipts and revision order checked in report §6. Historical environment and independent clean replay absent. |
| R2 · S10.6 | Met locally. Abstract gives cutoffs; §3.4 gives the conversion, counts and schemes. A one-scalar curvature ceiling can be hundreds in Planck units. |
| R3 · S10.1 | Separate joint test in §3.4, not in the theorem. No nonconstant small-and-slow example satisfies all premises. Clarify global frame choice as in A08e.20 below. |
| R4 | Met locally. §§3.2–3.3 distinguish cuts, removable ends, incomplete inextendible geometry and sign loss. The A02 map and optimization issues do not transfer. |
| R5 | Met. (8) specifies the metric terms; the table and local scalar realization in §3.4 concern the residual, not a quantum model realization. |
| R6 | No A01 hemisphere here. Full de Sitter distance, signs and continuation checked separately in report §3. |
| R7 · S10a · S10.2 | Retain one companion to A08a and Track B. The shared scalar argument does not unify the two tensor reductions. Not a classification of the FRW or general small-curvature cells. |
| R8 | Hold. Obtain a human specialist's assessment on the actual submission text, including scheme, branch selection and state assumptions. |
| R9 · S10.3 | Met. Title and abstract make no propulsion inference. |
| R17a | Met. Scope and §§4–5 now identify plane provenance and the distinct correction (5). |
| R17b | Optional comparison supplied. (1.1) of [7] gives a curvature, not an expansion; printed proviso and proof distinguished. |
| R17c | Met. Abstract names positivity, whole line, all five transports, sign and three tests. Sine defeats the sign-free reading. |
| R17c.1 | Met. $8\alpha Qp^3$ vanishes also at zero argument; no general division by this coefficient. |
| R17v3C1 | Met. §3.3 uses **maximal** de Sitter chords and gives a two-finite-end subchord. |
| R17v3C2 | Met. §4 and [11] use the author-hosted 1990 text. |
| R17v3L1 · S11b.2 | Met. I checked the quantum-versus-small qualification and separately the 1992 selection in [12]. |
| R17v3E1 | Analytical checks pass: A08e.3 reweighting; .4 product threshold; .5 extensions and zero propagation; .6 scalar and state ambiguity; .7 gradient bound; .8 both product signs and slab bounds. See report §§2–4. |
| R17v3E2 | Endpoint A08e.9 passes. The draft's uniform-continuity proof is not just the earlier convergence-in-measure sketch. |
| A08e-P1 | Met. §§3.1–3.2 require one single-valued profile and an unbroken two-ended variable-argument chord. No onto assumption. |
| A08e-P2 | Met. Nilpotent Ricci, frame growth and scalar-zero derivative failure persist under arbitrarily small positive slab ceilings. |
| A08e-P3 | Met. §4 uses two-sided background completeness in [5]; §3.3 excludes the products from the finite-integral class. |
| A08e-P4 | Met. [11] is no longer marked unread. |
| A08e-P5 · R24e · R24v3E1 | **Open transfer**, not a jet proof defect. See report §6. |
| S10b | Met for this class: all coefficient signs in the theorem, conditional field mapping, component and derivative scales, explicit residual. General small-and-slow case remains unknown here. |
| S10c · S10.10 | Appropriate mathematical scope, not a validation pipeline. P05 is separate. |
| S10d · S10.7 | Correct distinction of $f,F$, spectral versus frame control, chart versus spacetime completeness and residual versus realized matter. |
| S10e · S10.8 | Notation key, numbered sources and separate flux symbols work. Specify local adapted frames or a global observer for the exterior product. |
| S11a · S10.9 | Open: four unverified primary equation sets [13]. No novelty inference from absence. |
| S11b · S10.9 | Comparisons checked at the passages in report §5. No dependence on a purported error in another paper. |
| S12a · S10.5 | Physics half only. Require a separate same-digest correctness review with its own calculation. |
| S12b | §5 supplies a symbolic recipe, not an execution record. My independent frame calculation is in report §7. Source chronology improved; historical replay still open. |
| S12c | Individual dispositions here; R8 still open. No sibling approvals or automatic transfers. |

## 2. Jet algebra, endpoint and separate journal tests

| Notation in this report | Meaning |
|---|---|
| $\eta,g,x,q,Q,\ell$ | Flat metric $(-+++)$, conformal metric, position, Minkowski square, transported argument and normalized affine variable; last three have dimension length squared |
| $p,p_j,D$ | Positive dimensionless inverse conformal factor, profile derivatives of dimension length$^{-2j}$, $p^{-2}d/d\ell$; dots are affine and primes are profile derivatives |
| $m,X,u,v,R$ | Combinations (1), transverse and radial mixed Ricci roots, trace; inverse length squared |
| $\alpha,\beta,c,D_*,\epsilon$ | Two length-squared coefficients, dimensionless spectral ceiling, larger absolute coefficient and separate dimensionless test tolerance |
| $f,F,\theta,\kappa,N,T$ | Differentiated multiplier, null Ricci coefficient, half expansion, normalized Ricci, residual polynomial, $p^2N$; last three have dimension length$^{-4}$ |
| $W,Z,\sigma,e,h,Y,y,z,\mathcal P$ | Draft (6)–(7a): numerator, quotient, logarithmic rate, normalized coefficients, weighted expansion, two scaled eigenvalues and quadratic form |
| $\lambda,a,H,U$ | $Q/p^2$, its reciprocal on tails, $p^2$ and $pp_1$ as functions of the argument |
| $r_0,b_0,w_0,M_0,V_0$ | Log radius and four dimensionless barrier variables defined below; not chord slope or cone sign |
| $x_0,d,s,t,W_d,Y_d,e_d,h_d$ | Journal correction variable, multiplier, exponent, scaled expansion, corrected quantities below |
| $n,b,k,J,P$ | Straight null tangent, chord slope, affine tangent, $x^\flat\otimes x^\flat$ with flat lowering, $x\otimes x^\flat$ |
| $G,T^Q,E,A_E,T_1,T_3$ | Effective total, prescribed local tensor, residual, its metric coefficient and first and third contributions to the model |
| $L,K,w,\ell_P,\zeta$ | Example length, $L^{-2}$, sign of $q$ on products, Planck length, finite Lorentzian source-action coefficient divided by $\hbar$ |
| $P_f,\xi,\gamma,\Phi$ | Bounded factor and auxiliaries of the separate flux problem |

**Archived range.** $Dm=(p-2Qp_1)p_2$ and $DX=(p+Qp_1)p_2+Qpp_3$. In $D(p^2Df)$ the $Qp^2p_1p_3$ terms cancel, leaving $-8\alpha[3p(2m-X)p_2+4p^3p_3+Qp^3p_4]$. Thus $2Fpp_2-D(p^2Df)=N$ and $\ddot f=F\kappa-T$. The other cancellation follows from $\theta\dot m=X\theta^2-m\kappa/2$ and $\dot\theta=-\theta^2-\kappa/2$. The correction $-8\beta m\theta$ in $W$ has derivative $8\beta m\kappa+8\beta(m-X)\theta^2$, leaving **positive** $e\sigma\theta$ in $\dot Z$. From $24m=3u-v$, $8X=v-u$, $12(m-X)=3u-2v$ the absolute $\beta$-weighted bounds are $c/6,c/4,5c/12$. At $3/11$, $|e|\le2/5$, $|h|\le1$, so (7) gives $\dot Z\le-Z^2/20$. A negative value persists to the right and a positive one to the left; in either case $(1/Z)^{\displaystyle\cdot}\ge1/20$ contradicts its sign on that infinite ray. Substitution back into (7), not $Z=0$ alone, forces both squares to vanish. At $9/20$ the earlier determinant lower bound is indeed $32/289$.

**A08e.3/.9.** Differentiation of $Y=f^{-5/3}W$ gives (7a). The matrix with first pivot $5/3$ and off-diagonal $(4-5e)/6$ is affine in $(y,z)$, with determinants $23/9,0,44/9,3$ in the draft's order. Thus a nonzero null vector of the form is possible only at $(3/5,-3/5)$, with $\sigma=0$. For the smaller closed squares, including $\alpha=0$ or $\beta=0$ at equality, compactness and bounded $f^{\pm1}$ give uniform reciprocal comparison. A useful consistency check on the exceptional corner: $\beta R=1$, $\alpha R=1/2$, so even in the mixed case it requires $\alpha/\beta=1/2$. Positive field counts alone cannot dispose of it: e.g. 98 scalars and one vector in [1] give this ratio.

I tried an end approaching the singular set $Q/p^2=0$, narrow spikes in the degenerate form, and loss of differentiability at fourth order:

* For $\beta\ne0$, $m,X$ are bounded, $\dot\lambda=1+2\lambda\theta$, and $\dot\lambda^2=1-4\lambda m$. In the stated strip $|\dot\lambda|\ge1/2$ with fixed sign on each visit. No component can have an infinite end: the mean value theorem bounds its length by four times the strip radius. Its two finite endpoints must have opposite boundary values. This forces a zero of $Q$ on each visit, hence at most one. Contact with a boundary without entry does not impair the bound on $a$.
* On either tail $\theta^2=-a(m+\theta)$ bounds $\theta$, then (7b) bounds $\dot m,\dot\theta$. Choose the end away from zero in the direction selected by the sign of $Y$. An infinite monotone limit would force $(\log f)^{\displaystyle\cdot}=f^{2/3}Y-(2-e)\theta$ eventually of fixed sign and bounded away from zero. Thus the limit is finite, $\sigma$ bounded, $f$ Lipschitz. For $\alpha\ne0$, algebraic recovery of $X$ now gives Lipschitz control without a bound on $p_4$. A continuous function tending to a finite limit is uniformly continuous on a closed tail. This applies first to $Y$ and then, by bounded products, to $\sigma$ and $\mathcal P$.
* Apply the mean value theorem to $Y$ plus a primitive of $(7/6)^{-2/3}\mathcal P$. Its monotonicity controls every tail interval, excluding fixed-height spikes of uniform positive width. Hence $\mathcal P\to0$ without integrating $T$. Any cluster point must be at the corner, have $f=5/6$, $\sigma=0$ and the same nonzero limiting $\theta_*$, fixed by $Y$. This gives actual limits $\beta m_* =1/12$, $\beta X_*=-1/8$. Bounded $a$ precludes $m_*+\theta_*=0$, so $a$ converges. The derivatives in (7b) of the convergent $m,\theta$ now have limits, necessarily zero by the mean value theorem. They force $a_*=-2\theta_*$ and $X_*=\theta_*/2=-m_*$, contradicting $\beta(m_*+X_*)=-1/24$. When $Y\equiv0$, even the corner has $2-e=6/5$, so (7a) gives $\sigma=\theta=0$. No extra regularity or global extension of jets is needed.

### Journal only: A08e.10–11 and .10a/.11a

I checked the [separate journal entry](../../logs/20261228T180002Z.md) lines 1–72 (LF-inclusive SHA-256 `b9c766b2cb8a4a0998b1e88a29d5ce82bbaf52939aeb41bc53dda3e1cc66a7c1`), not a changed manuscript. The later bound subsumes the earlier one mathematically, not historically.

**.10.** $Q$ is an increasing local diffeomorphism onto an open interval. On it $H'=2U$, $qU'-U=X-m$, $m=U-qU^2/H$. For $\beta\ne0$ the derivative of $U/q$ is absolutely bounded by $5c/(12|\beta|q^2)$. Always go to the **outer** end of the same sign; this avoids zero even on a bounded proper interval. If infinite, a nonzero limit of $U/q$ gives the same limit of $H/q^2$ by integration, impossible by positivity or the divergence of $\int dq/H$. At a finite nonzero end $H'$ has a finite limit, hence so does $H$; completeness forces $H\to0$. A simple zero alone would not contradict completeness. But $|q|U^2=H|U-m|\to0$, forcing $U\to0$. Integrating back gives $|\beta\theta|\le5c/12$ and $|4\beta q p_1^2|\le7c/3$. At zero use $m=U$. This does not require a full chart, bounded $p$, the scalar test or the residual sign.

**.11.** Set $x_0=Q\theta/p^2$, $t=\beta\theta/f$, $W_d=W-d\beta x_0\theta^2$, $Y_d=f^{-s}W_d$. Using $x_0\theta=-m-\theta$, $\dot x_0=-m-X$, $x_0\dot\theta=-x_0\theta^2-\theta X$ gives $-(x_0\theta^2)^{\displaystyle\cdot}=(-m-2\theta+3X)\theta^2$, even at zero argument. I obtain

$$
 e_d=\frac{\beta}{f}[8m-d(m+\theta)],\quad h_d=\frac{\beta}{f}[8(m-X)+d(-m-2\theta+3X)],
$$
$$
 -f^{s-1}\dot Y_d=T/f+s\sigma^2+[s(2-e_d)-2]\sigma\theta+(2-h_d)\theta^2.
$$

At $d=16/5$, $s=12/5$, $c=53/100$, the box of radii $159/247$ for $y,z$ and $5/12$ of this for $t$ has minimum **vertex** determinant $27239/38130625>0$. This is an exact finite certificate for a matrix inequality by convexity, not a geometric optimum. Both bounds on $f$ and bounded $e_d$ give the uniform Riccati inequality for $Y_d$. This checks the first journal result.

**.10a.** Use $r_0=\log(|q|/q_{\rm ref})$, $b_0=|\beta|H/(c|q|)$, $w_0=qU/H$, $(M_0,V_0)=\operatorname{sgn}(q)|\beta|(m,v)/c$ for $c>0$, $q\beta\ne0$. The outward derivative is $qD$ **also on the negative half**. It gives $M_0=b_0w_0(1-w_0)$, $\partial_{r_0}\log b_0=2w_0-1$ and $\partial_{r_0}w_0=q(m+X)/H=V_0/(12b_0)$. For $w_0\le1/2$, $b_0|w_0|\le2|M_0|$ and $4b_0w_0^2\le4|M_0|$, including arbitrarily negative $w_0$. Otherwise $b_0$ increases until a hit of $1/2$ or the outer end. The derivative of $b_0^{-1}-12(w_0-1/2)^2$ is $-(2w_0-1)(1+V_0)/b_0\le0$. At a hit $b_0\le2/3$. Without a hit, a finite end would have $b_0\to0$ by .10. At infinity .10 gives $b_0\le5/6$, so $2w_0-1$ is nonnegative integrable in log radius. A sequence tending to zero for that integrand suffices: along it $b_0$ tends to its monotone limit, at most $2/3$ by $M_0$. Thus at the starting point $b_0^{-1}\ge3/2+12(w_0-1/2)^2$. Maximizing the ratio with numerator $w_0$ gives $\sqrt{3/8}$ as argument and $1/(6\sqrt6-12)<371/1000$ as value. Subtracting $4w_0^2$ from the denominator gives $8(w_0-3/4)^2$. This proves both improved controls, with zero cases handled by .10 and $qp_1^2=U-m$.

**.11a.** For $c=4/7$, $|y|,|z|\le12/17$, $|t|\le(371/1000)(12/17)$. With $s=239/100$ and the same $d$, all eight matrices are positive definite, least vertex determinant $19731327591/1128906250000$. With $s=12/5$ the $(-,+,+)$ vertex instead gives $-18137401/2822265625$; that only defeats the larger-box proof with the old exponent. Report §7 computes the matrices starting from scaled $m,X$, not the simplified journal entries. I support sufficiency through $4/7$ analytically **outside v4**. At this ceiling the crude $F$ floor is $1/21$; at $53/100$ it is $7/60$. Neither bound gives sharpness or changes the formal target.

## 3. Physical reduction, extensions and energy tests

**From the connection.** In the orthonormal Cartesian frame $e_i=p\partial_i$ the structure coefficients are $[e_i,e_j]=(\partial_i p)e_j-(\partial_j p)e_i$ and $C^k{}_{ij}=\eta_{ij}\partial^k p-\delta^k_i\partial_jp$. The bracket subtraction in curvature is essential. Contracting with the draft's Ricci convention gives, in mixed coordinate indices,

$$
 g^{-1}\mathrm{Ric}=uI+8pp_2P,\qquad
 g^{-1}\nabla^2R=(2p^2-4qpp_1)R'I+(4p^2 R''+8pp_1R')P.
$$

As $P^2=qP$, the extra Ricci term need not be diagonalizable at zero. Its trace is $8X$, $\operatorname{tr}[(g^{-1}\mathrm{Ric})^2]=3u^2+v^2$. In $H^{(3)}$ the coefficient relative to the nonmetric part of Ricci is $u+v-2R/3=-8m$. The $P$ coefficient in the mixed residual becomes $8pp_2F+4\alpha(p^2R')'/3=4N$. Hence

$$
 E=A_Eg+4NJ/p^2,\qquad 4(A_E+qN)=-R-\alpha\Box R+\beta(R^2/3-3u^2-v^2).
$$

This recovers the metric term that a null-only check cannot determine. For $b=2\eta(x,n)$, $E_{nn}=b^2N/p^2$; with $b\ne0$ normalize by $n\mapsto n/b$ even if reversing time orientation. Then $k=p^2 n$ for the **rescaled** $n$, $d\ell=dq/p^2$, $G_{kk}=2p^3p_2$, $E_{kk}=p^2N$. A negative $G_{kk}$ at nonnegative residual contraction implies $T^Q_{kk}\le G_{kk}<0$, not an inequality of tensor norms. For $b=0$ the three contractions vanish without testing $N$. At the vertex even all null contractions alone are uninformative.

**One interval, not an extension.** Divergence of both integrals on one unbroken variable-$q$ chord gives the transports. Only then, after rigidity, is $Q=p^2\ell+\mathrm{constant}$ onto. A single profile propagates constancy to the domain but cannot fill a deleted point. Straight null segments are achronal in any of these conformal domains: even an absolutely continuous future timelike shortcut would have strictly larger time lapse than net spatial displacement by integrating the strict inequality almost everywhere. A larger spacetime needs a new test.

For the following table Y/N/? mean holds/fails/undetermined in **NEC, WEC, DEC, SEC** order. Entries are domain-wide unless a point is specified. $T_1=-\alpha H^{(1)}/6$, $T_3=-\beta H^{(3)}$; these are **weighted**, not bare tensors. A negative null value defeats the other three conditions by timelike limits and DEC implying WEC. Independent state stress is unknown throughout.

| Case | $G$ | $T_1$ | $T_3$ | $T^Q$ | $E$ |
|---|---|---|---|---|---|
| All-null residual sign only, full tensor unspecified | ???? | ???? | ???? | ???? | Y??? |
| Constant, puncture, inverted half-lines and flat extensions | YYYY | YYYY | YYYY | YYYY | YYYY |
| Sine or sheet bump with both coefficients zero | NNNN | YYYY | YYYY | YYYY | NNNN |
| Tuned de Sitter patch, subpatch and full extension | YYYN | YYYY | YYYN | YYYN | YYYN |
| Nonvertex polynomial point at $q=0$ | NNNN | NNNN | YYYY | NNNN | YNNY |
| Sufficiently thin two-sided polynomial slab | NNNN | NNNN | NNNN | NNNN | YNNY |
| Whole positive polynomial component | NNNN | NNNN | NNNN | NNNN | NNNN |
| Tuned product $w=-1$ | NNNN | NNNN | NNNN | NNNN | YNNY |
| Tuned product $w=+1$ | NNNN | NNNN | NNNN | NNNN | YYYN |

**A08e.24 · bare tensor cross-check, analytical only.** For completeness the **unweighted** pair $(H^{(1)},H^{(3)})$ has codes (YYYY, YYYY) in flat space, (YYYY, YNNY) in de Sitter, (YNNY, YYYY) at the nonvertex polynomial point, (YNNY, NNNN) on a sufficiently thin slab, and (NNNN, NNNN) on its whole positive component. Indeed the first tensor at the point is $864g+768J$; its positive rank-one and negative trace-reversed metric coefficients persist. At $q=2$ on the extension $m=0$, $N/p=-190/9$, $\kappa>0$, hence $H^{(1)}_{kk}<0$. Both bare tensors fail all four tests on the negative product; both give YYNY on the positive product (density $1$, pressures $3,-1,-1$ up to a positive scale; see A08e.22).

The two bare tensors also each fail NEC, hence all four, on the sine and bump domains, **even though the weighted terms vanish**. For sine, $p_2=0,p_3=-1$ at zero gives negative $H^{(1)}_{kk}$ and just below zero $m,p_2>0$ give negative $H^{(3)}_{kk}$. A nonnegative nontrivial smooth compact bump has a point of positive increasing slope by the mean value theorem, giving $m,p_2>0$ on its negative-$q$ sheet. For the first tensor, move toward increasing $q$ on that sheet from the left edge of the bump's support, where $R=\dot R=0$. If $H^{(1)}_{kk}\ge0$, then $\ddot R-\kappa R\ge0$. A local solution $j_0$ of $\ddot j_0=\kappa j_0$ with initial data $(1,0)$ stays positive briefly; $(j_0\dot R-\dot j_0 R)^{\displaystyle\cdot}\ge0$ gives $R\ge0$ there. But $R=-24p^3(q^2(1/p)')'/q$ for $q<0$, so $1/p$ cannot decrease from 1, contradicting a positive bump arbitrarily near that edge.

**Flat, holes and sign tests.** Inversion pulls back $\eta$ to $q^{-2}\eta$. Both one-ended examples have zero curvature and amplitudes, $f=F=1$, but unbounded $p$ at $\ell=0$. They extend as flat geometries, not as those real-line jets. Restoring a puncture off a complete line also preserves the signs and achronality. For the sheet bump the line with $q=1-2t$ intersects negative arguments only on the future sheet. A nontrivial nonnegative compact bump must have negative second derivative somewhere, just as $2+\sin q$ gives $N=-2p\sin q$ of changing sign. On both full charts the coefficients of the first-order geodesic system for position and velocity divided by $p^2$ are bounded at fixed squared speed. Thus finite-time escape is impossible for every geodesic type. These are achronal null lines in complete, inextendible metrics; spectral amplitudes vanish and $f=F=1$ because the coefficients vanish, not because the curvature is controlled.

**de Sitter.** The stated tuning gives $(|\alpha R|,|\beta u|,|\beta v|)=(1/4,1/16,1/16)$ and constant $(f,F)=(11/12,7/8)$. The primitive $-4L^2/p$ is infinite in magnitude at $-4L^2$ and finite at infinity, and both endpoints of $0<q<L^2$ are finite. The embedding in §3.3 has ambient square $L^2$, induced metric $g$ and inverse $x=2L(x_{\rm amb}^{0},\ldots,x_{\rm amb}^{3})/(L+x_{\rm amb}^{4})$ where $x_{\rm amb}^{4}>-L$. On the complete hyperboloid geodesics satisfy a linear constant-coefficient equation; a finite null segment on the cylinder travels less than the great-circle cut distance $\pi$. Thus achronality survives here. $H^{(1)}=0$, $H^{(3)}=3K^2g$, giving negative metric multiples $-3K,-3\beta K^2,-3K(1-\beta K)$ for total, local and residual tensors. This complete extension neither validates a variable-$q$ chart line nor requires negative residual density.

**Polynomial slab and extension.** In the example's unit lengths at $x=(1,1,0,0)$ I obtain $R'= -72$, $R''=96$, $\Box R=-576$, $N=30$, $\kappa=-2$; the three tensors are $-8J,-144g-128J,144g+120J$. Here $f=F=1$. A boost making $J$ arbitrarily small on unit timelike vectors defeats residual WEC. The trace reversal has metric coefficient $-A_E-2qN<0$ on a sufficiently thin slab and nonnegative rank-one term, establishing SEC there. $T_3$ vanishes at the cone but has nonmetric frame coefficient $64mpp_2$ changing sign across it. For $|q|\le10^{-3}$, the given $|m|,|X|<0.00101$ imply $|R|<0.073$, $|u|,|v|<0.025$ and $N/p=32p^2+(2-40X)p_2>29$. Both cuts are at finite affine length. The extension $q>q_-$ from the simple negative zero of $p$ loses NEC: $N/p\to2(q_--1)<0$ there. This lower end is infinitely far; at the upper end $p\sim q^3/6$, $R\sim-4q^5$, and affine length is finite. Constant-argument lines are complete. No chord acquires a shortcut within the extension.

The inextendibility assertions use connected same-dimensional $C^2$ isometric extensions. In such an extension short signed null geodesic steps in four independent smooth local null directions give an endpoint map of full rank at zero times (local $C^1$ fields suffice). Reachability classes under finite broken null paths are therefore open; connectedness gives a path to any proposed outside point. Its first exit would require a finite null end. This is impossible for null-complete examples by uniqueness, and impossible at the polynomial's only finite null escape by scalar divergence. It does **not** make the polynomial complete or prove $C^0$ inextendibility.

**Products.** The logarithmic radius and unit hyperquadric separate. The factors are complete (constant-speed geodesics satisfy the linear ambient equation on the quadric), hence each connected product is complete and inextendible; the full-domain straight-line argument gives null achronality. The $w=+1$ domain has topology $\mathbb R^2\times S^2$, not Track B's $\mathbb R^4$. Both signs have $(m,X)=(wK/4,-wK/4)$, $\kappa=-K^2/2$, $T=F\kappa$ and $F=1-2wK(\alpha+\beta)$. Thus $w(\alpha+\beta)\ge L^2/2$ is necessary and sufficient for residual NEC. The amplitude tests bound the left side by $2cL^2/3$, giving exactly $3/4$ as the minimum **on these products**. At the tuning, amplitudes are $(3/4,3/4,0)$, $(f,F)=(3/4,0)$, $E=-3wKg/2$. Both $G$ and $T^Q$ have negative null contraction on every normalized variable-$q$ chord, even for spacelike radius: the radial pressure plus density there is $-3K+K$. This reverses the positive-cone entries of [report 3](lorentz-jet-rigidity.review3.md). The total integral is $-\infty$, not a negative finite value; constant-argument lines have zero contraction.

## 4. Regime, coupling and realization

**Units and branches.** With light speed one, multiply physical stresses by $8\pi G_{\rm N}$, $\ell_P^2=G_{\rm N}\hbar$. Taking traces gives $\operatorname{tr}H^{(1)}=-6\Box R$ and $\operatorname{tr}H^{(3)}=\mathcal E_4/2$ on conformally flat metrics. Thus [1]–[3] yield, before any further finite subtraction,

$$
 (\alpha,\beta)/\ell_P^2=(n_s+3n_M+\chi n_v,\ n_s+11n_M/2+62n_v)/(360\pi),\qquad n_M=2n_D.
$$

These are real conformal scalar, Majorana (or Dirac) and vector counts; $\chi=-18$ for the quoted zeta/point-splitting result and $+12$ for dimensional regularization. [2] uses the opposite third tensor. For $T_{ab}=-2\delta S/(\sqrt{-g}\,\delta g^{ab})$, adding $+\hbar\zeta\int\sqrt{-g}R^2$ to the Lorentzian source action contributes $+2\hbar\zeta H^{(1)}$, so $\Delta\alpha/\ell_P^2=-96\pi\zeta$, $\Delta\beta=0$. The Euclidean coefficient in [3] (2.9) has opposite action sign under $I_E=-iI_L$, $t=-i\tau$; (2.11) shifts their trace coefficient by **positive** twelve times that Euclidean action coefficient. The $+12\to-18$ switch alone is mimicked by $\zeta=n_v/(1152\pi^2)$; compensating it takes the opposite sign. A coefficient change without compensation changes the sign test.

One unshifted scalar permits $|R|\ell_P^2\le1080\pi/11$ under the formal scalar test alone, $180\pi$ at the draft's analytical ceiling. Tuned de Sitter has $L^2/\ell_P^2=2/(15\pi)$, $R\ell_P^2=90\pi$. For the positive tuned product with no spinors the two assignments $(n_s,n_v)=(58,1),(13,1)$ give numerator pairs $(40,120),(25,75)$, $L^2/\ell_P^2=8/(9\pi),5/(9\pi)$ and $R\ell_P^2=27\pi/4,54\pi/5$. Replication lowers Planck-unit curvature without changing the balance. At fixed field counts and $G_{\rm N}$ the tuned length squared scales with $\hbar$, not to a finite nonzero classical radius.

**Minima and variation.** No minimum nonzero coefficient is required. Pre-rigidity guarantees are $f\ge1-c/3$, $F\ge1-5c/3$, i.e. $(10/11,6/11)$ at the formal cutoff and $(5/6,1/6)$ at the analytical endpoint. All admissible entire jets actually have $f=F=1$. These are two different coefficients in the differential identity, not measured gravitational constants.

For $D_*>0$, keep all three spectral inequalities, $D_*\|\mathrm{Riem}\|\le\epsilon$ and both relative tests. Where defined, lengths $(\|U_c\|/\|\nabla^j U_c\|)^{1/j}$ for $U_c=R,\mathrm{Riem}$ and $j=1,2$ must be at least $\sqrt{D_*}/\epsilon$. At zeros use the undivided tests; along any compact path the first-order scalar inequality and Grönwall propagate one scalar zero throughout a connected domain. Flat examples pass, and $D_*=0$ is vacuous. At the nilpotent point in the conformal Cartesian frame the squared Euclidean component norms of Riemann, scalar gradient and Hessian are $512,41472,672768$ respectively; the latter two violate the relative tests even though $R=0$. The noncompact slab also lacks uniform Cartesian component control. De Sitter and both products have parallel curvature, so no finite derivative scale limits them. Their tuned component amplitudes are $\sqrt{24}/48$ and $3\sqrt{12}/8$ respectively. Decreasing $K$ at fixed coefficients makes de Sitter pass any positive joint cuts but still leaves the wrong chord. On either product NEC alone gives $D_*\ge L^2/4$, hence component amplitude at least $\sqrt{12}/4$, even before the spectral test. The positive Kretschmann scalars $24K^2,12K^2$ are lower bounds on the corresponding **squared** Euclidean frame norms in every orthonormal frame.

**A08e.20 / R17v4P1 · minor frame qualification, open in §3.4.** On $\mathbb R\times\mathrm{dS}_3$ do not require one global frame with a designated radial leg and the other three tangent to $\mathrm{dS}_3$. On a round spatial $S^2$ the two remaining spacelike legs, projected along the global de Sitter time direction, would trivialize $TS^2$. Even one nowhere-zero tangent field, normalized, would homotope the identity to the antipodal map by rotating along that field, impossible by degree. This does not change the number above. Specify a smooth unit timelike observer tangent to the factor and use local adapted frames: spatial rotations preserve the Euclidean sums. Equivalently, in $L^2(d\rho^2-d\tau^2+\cosh^2\tau\,d\Omega_2^2)$ take $L^{-1}\partial_\tau$ and the three global spatial legs $L^{-1}[\nu_i\partial_\rho+(\mathbf e_i-\nu_i\nu)/\cosh\tau]$, $\nu\in S^2$ and $\mathbf e_i$ the fixed Cartesian basis. These have Gram matrix $I$ but mix radial and angular directions.

**A08e.21 · frame-dependent exclusion, analytical only.** If the domain contains entire noncompact Lorentz orbits for every argument, a uniform finite Riemann component bound with $D_*>0$ in the **conformal Cartesian** frame alone already forces $p_2=0$. At fixed $q$ the frame Ricci tensor $u\eta+8pp_2J$ cannot remain bounded along boosts unless the rank-one coefficient vanishes. This applies also on a nonvertex cone. A nonconstant positive affine profile cannot have both affine ends infinite since $-1/(p_1p)$ is a primitive of $1/p^2$. This is not a bound in all frames or a substitute for the theorem on arbitrary subdomains or single lines. In particular switching the products to the Cartesian observer would destroy their uniform component bound, not their parallelism.

**A08e.22 · coupling ambiguity on products, analytical only.** In radial-then-tangential mixed indices $H^{(1)}=6H^{(3)}$, $H^{(3)}=K^2\operatorname{diag}(3,-1,-1,-1)$. Thus $T^Q=-(\alpha+\beta)H^{(3)}$ there, both traces vanish, and the two weighted pieces each violate NEC at the tuning. The positive product can attain the separate minimum $D_*=L^2/4$ with $\alpha=\beta=L^2/4$ (one scalar gives $L^2/\ell_P^2=1/(90\pi)$); then $f=1/2,F=0$ and $c_{\min}=3/2$ for that ratio, not $3/4$. More generally with $\beta>0$ and ratio $r_\alpha=\alpha/\beta>-1$, the minimum positive-product ceiling over radii allowed by NEC is $\max(3|r_\alpha|,1)/(1+r_\alpha)$. On the negative product $\beta>0$ excludes the **stated pair**, not every realization of the same algebraic tensor: a sufficiently negative shifted $\alpha$ with $\alpha+\beta=-L^2/2$ reproduces it, but then $|\alpha R|=3+6\beta/L^2>3$. The positive equal-coefficient case keeps the tuned energy codes. On the negative product with this shifted pair the total, summed model and residual codes likewise persist but the weighted third term now has YYYY and the first NNNN. No state claim follows.

**A08e.23 · exact polynomial coupling check, analytical only.** In the example's units $f,F$ have ascending coefficients $(1,24,-16,4,-4,4/3)$ and $(1,32,-20,8,-26/3,8/3)$. Their derivatives are positive for all negative arguments and for $0\le q\le10^{-3}$ by direct bounds. On the closed slab the exact minima are the first column of the last two rows in report §7, at $-10^{-3}$ (infima for an open slab). On the whole positive component their infima are $1-16m(q_-),1-24m(q_-)$, both negative and unattained. Indeed $q_-<-11/10$; for each polynomial its value at $-11/10$ lies below every degree-five Bernstein coefficient on $[0,3]$, and all Taylor coefficients at 3 are positive. These are bounds, not a sample grid. Both amplitude and joint smallness fail on this extension.

**Matter versus model.** A signed vacuum term can supply the constant metric residuals. On the strict slab, conservation for a mixed radial tensor $A_0 I+B_0P$ reads $2A_0'+2qB_0'+(5-6qp_1/p)B_0=0$ by contraction of the connection. For $B_0=4N$ this gives $A_E'=-4qN'-10N+12q(p_1/p)N$. With $\phi'=\sqrt N/p$, $\mathcal V=-A_E-2qN$, I get

$$
 (\Box\phi)\phi'=8N+2qN'-12q(p_1/p)N=\frac{d}{dq}\mathcal V(\phi(q)).
$$

Thus the scalar equation holds even at the vertex by the profile formula; $|d\phi|_g^2=4qN$ gives exactly $E$ there and elsewhere on the slab. This construction is local to the positive-sign region. For a traceless radial addition to **the model**, $A_0=-qB_0/4$ instead gives $B_0=C_s p^4/q^3$, excluded through a smooth nonvertex cone but allowed algebraically on either product. It shifts the normalized model null contraction by $wC_s/(4L^6)$, and the residual by its negative. Nothing here chooses a Hadamard state, proves all such additions physically possible or licenses dropping traceless or nonlocal contributions.

## 5. Primary comparisons

Numbering follows the draft. I opened the following equations or theorem passages; none of these comparisons is an assessment of priority.

1. Grisa–Pujolàs, [0712.2786v3](https://arxiv.org/pdf/0712.2786v3#page=9), PDF pp. 9–11, (3.2)–(3.9) and the following finite-term paragraph. The traceless contribution to a maximally symmetric wall has pressure proportional to the inverse fourth power of the warp factor; regularity at a horizon matters. The trace has negative Euler and positive written Laplacian term, with Majorana counting. Their zero derivative coefficient is a specialization without the extra finite term, not a condition on arbitrary jets.
2. Gao–Anderson–Link, [2308.11040](https://arxiv.org/pdf/2308.11040#page=9), pp. 9, 14–15, (2.13a,b), (2.14e), (4.1)–(4.3b). Their first tensor is minus the inverse-metric variation per volume; their third is the negative of (8), so the plus sign in (4.2) becomes minus here. Weights $6,11$ correspond to Dirac counting in [3]. The conformal vacuum plus radiation split assumes homogeneous isotropic states on closed Robertson–Walker, not arbitrary Lorentz domains.
3. Hawking–Hertog–Reall, [hep-th/0010232](https://arxiv.org/pdf/hep-th/0010232#page=7), pp. 7–9 and 11, (2.3)–(2.11), (2.12)–(2.18), (2.27)–(2.28). Real scalar and Dirac counts, both vector schemes and finite Euclidean counterterm as above. Conservation permits radiation; pole regularity selects the integration constant. Equator continuation gives closed de Sitter, not a two-ended stereographic chord.
4. Afanasev–Katanaev, [EPJC 86, 826](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98#page=2), p. 2, §2 (1)–(3). Opposite signature, argument $-q$ and conformal multiplier $p^{-2}$ after translation. Their minimally coupled scalar is taken through the conformal factor, not an arbitrary fourth-order residual or our locally reconstructed function of $q$.
5. Folkestad–Hernández-Cuenca, [2106.09037v1](https://arxiv.org/pdf/2106.09037v1#page=8), §4 Lemmas 1 and 2, (4.2). A positive $C^2$ Weyl factor, zero background null curvature and a **two-sided complete background** null geodesic in Lemma 1. Under rescaled null convergence a nonconstant factor decays at least reciprocally at one end. Lemma 2 compares complete parameters using upper bounds on the factor or inverse, not a residual NEC on a possibly proper flat interval. At $\alpha=0$ and positive $F$, $T=F\kappa$ does recover convergence.
6. Jacobson–Kang–Myers, [gr-qc/9503020v1](https://arxiv.org/pdf/gr-qc/9503020v1#page=14), §5 (24)–(27), PDF pp. 14–15. Their area expansion and positive entropy density become $2\theta$ and $f$ for the $\beta=0$ comparison. The horizon argument uses a variable reciprocal bound and asymptotic assumptions, not the entire-line $1/20$ estimate.
7. Woolgar–Wylie, [1707.09058v2](https://arxiv.org/html/1707.09058v2), (1.1), Definitions 1.2–1.3, [Theorem 1.6(i)](https://arxiv.org/html/1707.09058v2#S1.Thmtheorem6) and next paragraph, (4.7) case (2), §5 Theorem 5.1, Lemma 5.2 and the proof immediately after. With potential $-\log f$ and dimension difference $5-4=1$, null weighted curvature is $\kappa-\ddot f/f=(T+8\beta m\kappa)/f$, not $Z$. Its sign at $\beta=0$ does not control the mixed remainder. The printed extra completeness condition omits finite five, whereas the proof uses weighted completeness to pass to a complete conformal metric. The factor $e^{-2(-\log f)/(4-2)}=f$ guarantees this along the chosen chord by the floor; neither global curvature-dimension positivity nor global null completeness is thereby supplied.
8. Nakayama, [1211.4628v1](https://arxiv.org/pdf/1211.4628v1#page=4), pp. 2, 4–5, (2), (11)–(13) with discussion, (16)–(18). Spatial warp, non-anomalous sign, derivative anomaly removed by counterterm. No use of an alleged mistake in (15).
9. Parker–Simon, [gr-qc/9211002v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=13), pp. 13–14, §3.1 (3.5)–(3.11). Radiation, cosmological constant, lower-order substitution to first order in $\hbar$ and explicit division by nonzero scale-factor velocity after (3.8). Neither the matter content nor this branch restriction appears in (1)–(3). No use of later radiation-correction signs.
10. Santos et al., [0708.0411](https://arxiv.org/pdf/0708.0411#page=2), pp. 2–3 (3), (6)–(9) and following paragraph. Opposite perfect-fluid signature, positive gravitational Lagrangian derivative and an additional Hessian in null focusing. The separated perfect-fluid FLRW conditions are not an equivalence for the mixed residual.
11. Simon, [Phys. Rev. D 41, 3720 (1990), author scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`. I read p. 3730, end of §V left column and §VI right column. Quantum origin alone does not compel the perturbative constraint. Intent to keep the correction small does; non-Taylor branches are excluded by that prescription. The vacuum $R^2$ argument explicitly admits a matter qualification.
12. Simon, [Phys. Rev. D 45, 1953 (1992), author scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), SHA-256 `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e`. I read p. 1954 (1)–(9), p. 1957 right column, (30), (32), p. 1958 (33)–(38). Here the author explicitly selects perturbatively expandable solutions. For closed matterless data the first-order equation gives $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$, with the third coefficient on the left, and (38) the closed cosh branch. This does not identify $\gamma_S$ with the draft's $\beta$ or justify solving a truncated equation exactly as a controlled approximation.
13. **Unchecked full equations:** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X). Direct APS PDFs and Harvest full texts returned 401; link.aps PDF links redirected to abstract pages. ScienceDirect returned HTML, the Elsevier PDF API 429, [alternate copy](https://www.researchgate.net/publication/222625284_A_New_Type_of_Isotropic_Cosmological_Models_Without_Singularity) 403 and [INIS](https://inis.iaea.org/records/qw050-zw761) metadata only. INSPIRE DOI records supplied no full documents. Compare the actual equations, finite terms, state/radiation constants, solution selection and endpoint hypotheses before closing S11a. No use of abstracts as evidence.

## 6. Evidence, exact formal scope and transfer

**Revision audit.** I compared raw public contents at the following revisions and inspected the [public file history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/lorentz-jet-rigidity.md). Dates are recorded 2026 revision times in UTC, not proof-run times or proof of within-revision order. All digests below are SHA-256.

| Recorded revision | Evidence in order |
|---|---|
| Dec 12 06:17 [6d93a11](https://github.com/benbromhead/alcubierre_metric/tree/6d93a11d64c2200623842ef7c4efa9b20094d338/research/papers) | Draft `02ceaf872afdf4b28a3ffb4a2988aaf5b6a10e0874793de2aeb55c70a4dd1a10` and [report 1](lorentz-jet-rigidity.review.md) `347fde697cc2705594c8086a91fc25e7cd0e62d716166d1fc5de9ecf871ea6c9` together. |
| Dec 12 08:25 [73387c7](https://github.com/benbromhead/alcubierre_metric/tree/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers) | [Report 2](lorentz-jet-rigidity.review2.md) `65e25abde721d88bd752652a585459a5a4014d685c2aba063a14ba2fafbfda41` and [3](lorentz-jet-rigidity.review3.md) `3892695d1de783fa23ec37f6f763f02d110f4dce4654d3aef33af2c46a6be051`, both on the first digest. |
| Dec 12 09:11 [8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) | Plane and jet Challenges, Main files and receipts appear together, after the earlier reports. |
| Dec 12 19:14 [fdf8f32](https://github.com/benbromhead/alcubierre_metric/blob/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/lorentz-jet-rigidity.md) | Intermediate `bcb61a880f4510def43bede0f259104e248b2459d7de70dc794c4e64c4806d44`, cited in Track B. Earlier reports do not review it. |
| Dec 12 20:28 [c1b15f5](https://github.com/benbromhead/alcubierre_metric/tree/c1b15f5dd0b1aaac657c7525dc271480b9021e8b/research/proofs/anec-small-lorentz-rigid) | Distinct flux Challenge, Main and receipts published together. |
| Dec 28 05:22 [08faa4f](https://github.com/benbromhead/alcubierre_metric/tree/08faa4f87c1c68ee4346935adc7e33379accff46/research/papers) | v3 `7184aa9efc8ba46006b0e7a356eae86f5da541a934fc17d888aeadc1343af07c`, also matched the supplied 32,037-byte original. [Report 4](lorentz-jet-rigidity.review4.md) `22a33bdd86f8be292baffb3f36c55067c899694cd49772cba1659d8307a75ba3`; [5](lorentz-jet-rigidity.review5.md) `700ced5830c9c54c3ca9d01551cecc75d0e335d1c019738d8ca2109aba46f8eb`. Neither binds the endpoint draft. |
| Current review | v4 digest above. [05:00 log](../../logs/20261228T050002Z.md) `f0622cdad8906807168c0913ce134e4124976b95dc453989506824f22da421eb`; [06:00 endpoint](../../logs/20261228T060002Z.md) `038a019ef199c5b30a92ab856e13ddc8e33d86fea0e65dab8c5f681aecc11f6d`; distinct 18:00 journal prefix in report §2. No claim that v4 is already public. |

**Original evidence.** I matched the supplied originals to the [public round-2 texts](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/anec/round2):

* `small6.md` §0 item 1 `b34b73fd3065d27cf5d53da46f3dc64ade4180bca4dea185cc966f24d1534ef3`: its domain is the **whole inverse image** of an interval containing zero. That extra premise is needed to infer all Minkowski coordinates from onto-$Q$.
* `audit-G.md` H9 lines 98–101 `9f51da970cefcf42961b1112da032a72004162112956707b87765a274bd0eb39`; first 101 lines including LF `88931b2a4d599abbb0bdf9bdaee18fef4962892ad3a6abd84a12cf7852d85443`. Hand and computer-algebra claims are distinct from the jet proof.
* `small16.md` §§9.1–9.5 `8341f24f82bf5c0eb1e7aeab0fe198de264515022afb3544337c73338399dfff` and `small18.md` §§1–2, 5 `e471634c1cd197c165577fb15c371a9c30d073fc981a17babd0b4af87c1412fd`: the latter two-coordinate $9/13$ application is not this Lorentz profile. `gbx.md` §3 `fdab120f4b769dae22be3fceb9006a7af34631ba4333e86bfeacff40db49272b` uses a full-chart outward growth or finite-affine-tail contradiction; linear growth makes the inverse-square integral converge. It does not remove the transported sign.

**Formal inputs.** All nine public files for each project at the indicated first exports and at [ac594619](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) matched the local exports byte for byte. The seven inputs per project matched both checksum maps. I checked each accepted record for project, status, exit 0, `run file` and both hashes. Submission numbers are historical reports ([05:00](../../logs/20261228T050002Z.md), [008](../../logs/008-hourly-reconciliation-2026-12-12-utc-posts-9231021.md), [028](../../logs/028-new-root-bindings.md)), not comparator IDs. P denotes paranoid; other IDs are plain.

| Published target and recorded order | SHA-256, Challenge then Main |
|---|---|
| [Plane](../proofs/anec-small-plane/Challenge.lean) → [Main](../proofs/anec-small-plane/src/Main.lean) · `SmallCurvaturePlane.small_curvature_plane` · 132 → [88, 95P](../proofs/anec-small-plane/receipts.json) | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5`<br>`e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/Challenge.lean) → [Main](../proofs/anec-small-lorentz/src/Main.lean) · `LorentzClass.lorentz_class_rigid` · 183 → [144, 145P](../proofs/anec-small-lorentz/receipts.json) | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5`<br>`f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/Challenge.lean) → [Main](../proofs/anec-small-lorentz-rigid/src/Main.lean) · `LorentzRigid.lorentz_rigid` · 254 → [223, 224, 225, 227, 230, 232, 245P](../proofs/anec-small-lorentz-rigid/receipts.json) | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497`<br>`8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

* Plane Main 11–181 and jet Main 22–192 are identical (`c2f12db0ed71cd4b81e7f19b78274ba395a22332ec88fe2a508f9f265a06fda1` with LF), not imported. The generic kernel takes an upper bound on the first correction and an absolute bound on the second. In the jet specialization the primitive is that of **one**, not $p^2$, the kernel trace parameter is $4m$, and the two correction functions are $2(m-X),2m$.
* Jet Challenge 1–19 and 36–56 equal Main 1–19 and 215–235. `mL`, `XL`, `NL` agree with (1); positivity, five pointwise derivative laws, ceiling, three absolute bounds and sign give simultaneous vanishing at each real argument. The coefficient pair is unrestricted. No $p_4$ continuity, chart geometry, onto-$Q$ or averaged hypothesis is encoded. Main 238–285 uses $p^2\,\mathrm{dfL}=\dot f$; 286–334 bounds and specializes; 335–340 checks the identity derivative, scalar bound and sign only. The specification `sorry` at 57 is not a proof; Main imports Mathlib, not Challenge. Despite the comment's wider wording, all remaining witness premises follow **separately** for $0\le c\le3/11$; negative $c$ gives no antecedent.
* Flux Challenge 12–23 equals Main 80–91. It assumes a bounded positive $P_f$ on the full real argument, bounded $\xi,\gamma,P_fP_f'$, derivatives of $P_f,\xi,\Phi$ (not $\gamma$), flux formula, strictly positive derivative-inequality coefficient, and two divergent primitives. The ceiling already implies divergence on that full line. Main concludes $P_f'=0$, not spacetime rigidity. In [025](../../logs/025-corner-and-smallness-refinements.md) the gradient square is $4q p_1^2$, not $N$. For the application put $P_f=p$, $\xi=f-1$, $\gamma=2\xi-8\beta m$, independent variable $q$. Differentiating $\Phi=p^3[(2+\gamma)p_1-p\xi']$ and using $m'p_1-mp_2=-qp_1^2p_2$ gives $p^2N-\Phi'=[-6+2\alpha R+\beta(4u-2v)]p^2p_1^2$. Direct or $R=3u+v$ bounds give the **strict** margin $6-c\min(8,6+8|\alpha/\beta|)>0$ for $\beta\ne0$. For bounded $p$ the inverse-square argument of report §2 at both infinite ends excludes a nonzero $U/q$ limit already by boundedness, yielding A08e.7. No division by $\alpha$ is necessary. These mappings, not the root, require a Lorentz ansatz.
* Each [configuration](../proofs/anec-small-lorentz/comparator.json) selects just its named Main target against Challenge, Nanoda enabled, with `Classical.choice`, `Quot.sound`, `propext`. All three have matched build sidecars, `leanprover/lean4:v4.35.0`, identical nine resolved [package records](../proofs/anec-small-lorentz/lake-manifest.json): Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, plus plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607` (abbreviated here, compared in full). Mathlib's `inputRev` is `v4.35.0`; resolved revision, Lake request and export HEAD agree. This does not erase the historic drift warning. [Archive limitations](../proofs.md): historical logs, exact comparator environment, caches and pre-backfill ordering are **internal-only, not replayable as run**. No proof job or clean replay by me. Require an independent isolated replay with recorded binary versions, checked-out revisions, both modes, warnings and outputs.

**Transfer, not approval.** [Flat companion v4](flat-frw-rigidity.md) `3b5a04e28c5f585781ac644a860b1024303c0a70c4f24ebfd9df38f460c1be24`, (1), (7)–(9), has matching tensor signs but a cosmic-time cubic and one normalized coefficient instead of $h-e=-8\beta X/f$. Neither its $9/11$ nor its positive-coupling criterion transfers. [Track B](non-frw-anec-counterexamples.md) `14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967`, §1, lines 594–642 and Appendix A.2 line 739: (26)–(29) and the jet/plane hash pairs agree, but remove “sharp” and restrict “precisely” to that sufficient estimate. Separate the three checked witness facts, copied helper and analytical consequences. Specify a single-valued profile, unbroken variable argument, both divergent ends **in the chart**, and **maximal** de Sitter chords with $\alpha=\beta=L^2/48$. Distinguish expansion from curvature and the printed finite-five proviso from the proof in [7]. The products do not meet the $L^1$ premise. Preserve the intermediate digest as historical rather than “current disk”, and distinguish v4's $1/2$ from any later journal-only improvement. Recheck any transfer on its own revision.

## 7. Attached independent calculations

**Command for each block:** `python3 -` with the block alone on stdin, assertions enabled. I ran my own two blocks separately in isolated Python eval (CPython 3.12.3, standard library), with no file input. They are rational algebra, **not Lean**, not executions of any supplied script and not evidence for the global hypotheses by sampling.

**Tensor calculation.** In the frame of report §3, `D` in the code is a frame derivative of `C`, not the draft's profile derivation. `R` inside `frame` uses $\nabla_i\nabla_j-\nabla_j\nabla_i-\nabla_{[e_i,e_j]}$. I take all 256 curvature entries at the point and use second-order directional jets of the contracted curvature, polarized in Cartesian coordinates, for the covariant Hessian. This starts from the connection, not the draft's trace polynomial. The five inputs are ordinary derivatives of a positive local profile through fourth order, not Taylor coefficients. I test all 16 residual components including the metric part. Rows: nonvertex nilpotent point, de Sitter, negative and positive products ($L=1$), and two arbitrary mixed jets of opposite $q$ signs. Columns: $q,R,\|\mathrm{Riem}\|^2,\|dR\|^2,\|\nabla^2R\|^2,A_E,N$ in the stated frame.

```python
from fractions import Fraction as Rat
from itertools import product
from math import comb

I=range(4); eps=(-1,1,1,1)
def dot(x,y): return sum(eps[i]*x[i]*y[i] for i in I)

# c0 + c1 t + c2 t^2, modulo t^3
class Jet:
    def __init__(self,a,b=0,c=0): self.a,self.b,self.c=a,b,c
    def __add__(self,t):
        if not isinstance(t,Jet): t=Jet(t)
        return Jet(self.a+t.a,self.b+t.b,self.c+t.c)
    __radd__=__add__
    def __neg__(self): return Jet(-self.a,-self.b,-self.c)
    def __sub__(self,t): return self+(-t)
    def __mul__(self,t):
        if not isinstance(t,Jet): t=Jet(t)
        return Jet(self.a*t.a,self.a*t.b+self.b*t.a,
                   self.a*t.c+self.b*t.b+self.c*t.a)
    __rmul__=__mul__

def frame(X,p,r,j,full=False):
    z=[eps[i]*X[i] for i in I]
    def eta(i,l): return eps[i]*(i==l)
    def C(k,i,l): return 2*r*(eta(i,l)*X[k]-(k==i)*z[l])
    def D(a,k,i,l):
        return 2*p*(2*j*z[a]*(eta(i,l)*X[k]-(k==i)*z[l])
                    +r*(eta(i,l)*(k==a)-(k==i)*eta(a,l)))
    def R(k,l,i,h):
        return (D(i,k,h,l)-D(h,k,i,l)-2*r*(z[i]*C(k,h,l)-z[h]*C(k,i,l))
                +sum(C(k,i,m)*C(m,h,l)-C(k,h,m)*C(m,i,l) for m in I))
    if not full: return sum(eps[l]*R(i,l,i,l) for i in I for l in I)
    raw={ix:R(*ix) for ix in product(I,repeat=4)}
    return C,{(l,h):sum(raw[i,l,i,h] for i in I) for l in I for h in I},sum(v*v for v in raw.values())

def check(x,values,a,b):
    J=list(map(Rat,values));p,r,j,h,o=J; a,b=Rat(a),Rat(b)
    q=dot(x,x); z=[eps[i]*x[i] for i in I]
    C,Ric,norm2=frame(x,p,r,j,True)
    def tr(M): return sum(eps[i]*M[i,i] for i in I)
    R=tr(Ric)
    def ray(i,l):
        d=[int(k==i)+int(k==l) for k in I]
        X=[Jet(x[k],d[k]) for k in I]; t=dot(X,X)-q
        jet=[J[k]+t*J[k+1]+t*t*(J[k+2]/2) for k in range(3)]
        y=frame(X,*jet); assert y.a==R
        return y.b,2*y.c
    grad,diag=zip(*(ray(i,None) for i in I)); H={}
    for i,l in Ric:
        u=diag[i] if i==l else (ray(i,l)[1]-diag[i]-diag[l])/2
        H[i,l]=p*p*u+2*p*r*z[i]*grad[l]-p*sum(C(k,i,l)*grad[k] for k in I)
    RR={(i,l):sum(eps[k]*Ric[i,k]*Ric[k,l] for k in I) for i,l in Ric}
    E={}; m=p*r-q*r*r; X=q*p*j
    N=8*a*p**3*(q*o+4*h)+p*(2+16*(a-b)*m-40*a*X)*j
    assert R==48*m+24*X
    for i,l in Ric:
        g=eps[i]*(i==l); t=Ric[i,l]
        assert t==(12*m+4*X)*g+8*p*j*z[i]*z[l]
        H1=2*H[i,l]-2*g*tr(H)+g*R*R/2-2*R*t
        H3=RR[i,l]-2*R*t/3-g*tr(RR)/2+g*R*R/4
        E[i,l]=t-g*R/2+a*H1/6+b*H3
    A=tr(E)/4-q*N
    assert all(E[i,l]==A*eps[i]*(i==l)+4*N*z[i]*z[l] for i,l in E)
    assert tr(E)==-R-a*tr(H)+b*(R*R/3-tr(RR))
    print(q,R,norm2,sum(v*v for v in grad),sum(v*v for v in H.values()),A,N)
check((1,1,0,0),(1,0,-1,1,0),1,1)
check((1,1,0,0),(1,Rat(1,4),0,0,0),Rat(1,48),Rat(1,48))
for w in (-1,1):
    check((int(w<0),int(w>0),0,0),(1,Rat(w,2),Rat(-1,4),Rat(3*w,8),Rat(-15,16)),Rat(w,8),Rat(3*w,8))
check((2,1,1,0),(3,1,-2,3,-7),Rat(-1,3),Rat(2,9))
check((1,2,0,0),(2,-1,3,5,8),Rat(5,7),Rat(-1,3))
```

Observed output:

```text
0 0 512 41472 672768 144 30
0 12 24 0 0 -47/16 0
-1 -6 12 0 0 3/2 0
1 6 12 0 0 -3/2 0
-2 528 207744 31850496 203775492096 -32316 -7732/3
3 192 110976 64800000 13551206400 -193468/7 -10956/7
```

**Exact bounds.** I reconstruct the quadratic form from the unsimplified corrections of report §2. The first rows give ceiling, exponent, number of vertices, positive determinants, least determinant and minimizing sign triple (third entry zero when no second correction is present). Last two rows for $f,F$: value at $-1/1000$, value at $-11/10$, smallest Bernstein coefficient on $[0,3]$ and smallest ordinary shifted-power coefficient at 3. Nonnegative Bernstein weights sum to one, and all shifted powers are nonnegative to the right. No continuum minimum is inferred from a grid.

```python
from fractions import Fraction as R
from itertools import product
from math import comb

# Recover m, X and theta in units of beta/f from the signed spectral inputs.
def test(c,s,d,tmax):
    b=c/(1-c/3); vals=[]
    for i,j,k in product((1,-1),(1,-1),(1,-1) if d else (0,)):
        m=b*(3*i-j)/24; X=b*(j-i)/8; t=b*k*tmax
        e=8*m-d*(m+t); h=8*(m-X)+d*(-m-2*t+3*X)
        vals.append((s*(2-h)-(s*(2-e)-2)**2/4,(i,j,k)))
    print(c,s,len(vals),sum(v>0 for v,_ in vals),str(min(vals)[0]),min(vals)[1])
test(R(1,2),R(5,3),0,0)
test(R(53,100),R(12,5),R(16,5),R(5,12))
for s in (R(239,100),R(12,5)): test(R(4,7),s,R(16,5),R(371,1000))
for coeff in ([1,24,-16,4,-4,R(4,3)],[1,32,-20,8,R(-26,3),R(8,3)]):
    B=[sum(R(comb(k,i),comb(5,i))*3**i*coeff[i] for i in range(k+1)) for k in range(6)]
    C=[sum(comb(i,k)*3**(i-k)*coeff[i] for i in range(k,6)) for k in range(6)]
    ev=lambda q:sum(ci*q**i for i,ci in enumerate(coeff))
    assert ev(R(-11,10))<min(B) and min(C)>0
    print(ev(R(-1,1000)),ev(R(-11,10)),min(B),min(C))
```

Observed output:

```text
1/2 5/3 4 3 0 (1, -1, 0)
53/100 12/5 8 8 27239/38130625 (1, -1, -1)
4/7 239/100 8 8 19731327591/1128906250000 (1, -1, -1)
4/7 12/5 8 7 -18137401/2822265625 (-1, 1, 1)
731987996996999/750000000000000 -4356581/75000 -247/5 4/3
362992496996749/375000000000000 -2150789/25000 -421/5 8/3
```
