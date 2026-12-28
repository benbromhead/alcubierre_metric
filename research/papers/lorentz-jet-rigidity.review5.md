# A08e · independent physics review of Lorentz jet rigidity

<!-- review: physics 7184aa9efc8ba46006b0e7a356eae86f5da541a934fc17d888aeadc1343af07c -->

**Role: physics · agent verdict: retain as a mathematical companion; hold external submission.** [Reviewed text](lorentz-jet-rigidity.md), 32,037 bytes, SHA-256 `7184aa9efc8ba46006b0e7a356eae86f5da541a934fc17d888aeadc1343af07c`. This is not peer review. Require independent clean replay and a human QFT-on-curved-spacetime specialist before submission.

**Abstract.** The residual sign and the three amplitudes at $c\le3/11$ do imply rigidity under the five transport laws on a complete real line. The physical application needs one unbroken two-ended **variable**-$q$ null chord in one chart and a single profile. A complete de Sitter extension does not supply it. The nonconstant $c=3/4$ products have parallel curvature but fail smallness, have $F=0$, and have nonintegrable negative total null energy. They are not counterexamples to Track B's finite-integral statement. I recover both signs of the product test, including the correction to report 3. No state, perturbatively controlled solution or general ANEC result follows. The sharper sufficient test below is analytical only.

## 1. Dispositions on these bytes

I used [the original register](../../logs/003-review-requests.md), [six-draft requests](../../logs/002-six-draft-review.md), [number mapping and bindings](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) lines 64–84, 132, [minor addendum](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md) line 71 and [pending list](../../logs/029-draft-and-request-reconciliation.md) line 12, not their overall recommendations. Closed means rechecked here only.

| Request | Physics disposition and location in the reviewed text |
|---|---|
| R17a | Closed. Scope and §4 identify the companion, plane helpers and distinct mixed product. The scalar blowup argument is shared, not a priority claim. |
| R17b | Optional comparison supplied. §4 correctly distinguishes [7]'s printed finite-five hypothesis from the proof and obtains weighted completeness on the chord, not a global split. |
| R17c | Closed. Abstract gives strict positivity, whole line, transport indices, sign, three bounds and numerical regime. The sine failure shows why the sign matters. |
| R17c.1 | Closed. Abstract and §2 restrict fourth order to $\alpha Q\ne0$; coefficient $8\alpha Qp^3$. A vanishing principal coefficient at one point does not lower the order on an entire neighborhood. |
| A08e-P1 | Closed. §§3.1–3.3 normalize the tangent, require a single profile and two divergent ends in the chart, and infer coverage only after rigidity. See §2 below. |
| A08e-P2 | Closed. §§3.3–3.4 include the null nilpotent test, frame and zero rules, derivative scales and distinct component cut. See §3 below for the consequence at a scalar zero. |
| R1 | Partial. Exact public exports and local records match (§6 below); historical environment and independent external replay are missing. |
| R2 / R3 | Met locally in abstract and §§2–3.4: numerical jet scope, conditional field and Planck dictionary, floors versus attained values, and a separate simultaneous test. No validity criterion for all effective theories. |
| R4 | Met for these examples in §§3.2–3.3, with a stronger extension check below. The A02-specific proper-map and optimization tasks do not transfer. |
| R5 | Met under (8); residual wording and three-tensor table pass. A null projection alone does not fix the other conditions. |
| R6 | No A01 hemisphere here. The analogous full de Sitter causal and completeness tests pass independently. |
| R7 / R9 | Companion placement defensible; (5) is a new specialization relative to the flat reduction, not a second general focusing theorem. No propulsion inference in title or abstract. |
| R8 | Open. No automated sign-off substitutes for the human specialist. |
| S10a–c | Local contribution to the common map only: all real coefficient signs, no nonconstant admissible jets, general small-and-slow case open here. §3.4 supplies the conditional physics. Separate from P05 and from a reproducibility-method claim. No sibling approvals. |
| S10d,e | Scope, nomenclature, notation key and numbered references in place; one small terminology correction below. S10.1–10 map respectively to R3, S10a, R9, R1, S12/R8, R2, S10d, S10e, S11, S10c. |
| S11a / S11b | S11a unchecked. For S11b I located Simon's own scan and checked it, Parker–Simon, Jordan-frame focusing and the closed continuation (§5). Update the access statement; an unavailable publisher copy need not block this comparison. |
| S12a,b,c | This is the independent physics half only. Require a separate correctness report with its own executed calculation on this digest. §5 of the paper supplies a runnable reduction; my independent reduction and output are below. No preservation of pre-export execution history inferred. Dispositions here do not close R8. |

**New stable items.** **A08e-P3 (minor, open):** in §4 [5] replace “complete ray” with “two-sided complete background null geodesic”; [5] uses the entire affine line. Add the explicit $L^1$ exclusion to the products if invoking Track B. **A08e-P4 (literature, open):** add [11] with its quantum-correction qualification; distinguish unavailable publisher access from an unread paper. **A08e-P5 (transfer, open):** [Track B](non-frw-anec-counterexamples.md) lines 594–642 and 739 still bind an older draft. Remove “sharp” for $3/11$, give the de Sitter coefficients rather than an unqualified $c=1/4$, state the single-valued chord condition, distinguish [7]'s printed proviso, and mark exactly which witness checks the root proves. This concerns the transfer, not a revision of that file or approval of R24e. S01–05, S08 and R10–16, R18–19 concern other drafts; I do not close them.

## 2. Geometry and the residual

| Symbols | Meaning here |
|---|---|
| $\eta,g,q,Q,\ell$ | Flat metric $(-+++)$, $g=p^{-2}\eta$, Minkowski square, its pullback and normalized affine parameter; the last three have units of length squared |
| $p,p_j,D$ | Positive dimensionless inverse conformal factor, profile jets of dimension length$^{-2j}$, $q$ derivative $p^{-2}d/d\ell$ along the normalized line |
| $n,b,k$ | Straight null tangent, $2\eta(x,n)$, affine tangent after normalizing $b=1$ |
| $m,X,u,v,R,N$ | Draft (1); $u,v$ are mixed Ricci roots, $R=3u+v$, $N$ is the residual polynomial, not a gradient norm |
| $G,T^Q,E$ | Effective total, prescribed local model, residual $G-T^Q$, in curvature units with no extra metric term |
| $P,V,C,H,A_E,B_E$ | Radial endomorphism, radial Ricci coefficient, two mixed Hessian coefficients and two mixed residual coefficients below |
| $\alpha,\beta,c,D_*,\epsilon$ | Two length-squared coefficients, dimensionless jet ceiling, larger absolute coefficient and independent small positive test parameter |
| $f,F,\kappa,T$ | $1-\alpha R/3$, $f-8\beta m$, $G_{kk}$, $E_{kk}$; only $f$ is differentiated in (4) |
| $\theta,\sigma,W,e,h$ | Half expansion, logarithmic rate, numerator (6) and normalized coefficients of §2 of the draft; dots are affine derivatives |
| $L,K,w$ | Length unit for examples, $L^{-2}$ and sign of $q$ on products |

**Independent reduction.** Write $P^a{}_b=x^a\eta_{bc}x^c$, so $P^2=qP$ even on the null cone. From $\partial_a p=2p_1 x_a$, $\partial_a\partial_b p=2p_1\eta_{ab}+4p_2 x_ax_b$ and the difference of connections $\delta^a_b\partial_c\log(1/p)+\delta^a_c\partial_b\log(1/p)-\eta_{bc}\partial^a\log(1/p)$, the contraction with the stated Riemann sign gives

$$
g^{-1}\mathrm{Ric}=uI+VP,\qquad u=12pp_1+4qpp_2-12qp_1^2,\quad V=8pp_2,
$$
$$
g^{-1}\nabla^2 R=CI+HP,\qquad C=(2p^2-4qpp_1)DR,\qquad H=4p^2D^2R+8pp_1 DR.
$$

Thus $v=u+qV$, $\mathrm{tr}[(g^{-1}\mathrm{Ric})^2]=3u^2+v^2$, $\Box R=4C+qH$. Substitution in (8) gives $g^{-1}E=A_E I+B_E P$ with

$$
B_E=V[1-\alpha R/3+\beta(u+v-2R/3)]+\alpha H/3=4N.
$$

The metric coefficient cannot be discarded in a matter test. My calculation below retains it and checks the full conservation identity
$2DA_E+2qDB_E+(5-6qp_1/p)B_E=0$, obtained by taking the divergence in this radial basis. In particular $E_{nn}=b^2N/p^2$ and $\mathrm{Ric}_{nn}=2b^2p_2/p$. This calculation never inverts $q$ or diagonalizes a nilpotent operator.

**Transport.** Normalize the constant tangent by $n\mapsto n/b$ only if $b\ne0$. Then $dq/ds=1$, $\nabla_n n=-2(p_1/p)n$, $k=p^2n$, $d\ell=dq/p^2$. Thus $T=p^2N$, $\kappa=2p^3p_2$ (both length$^{-4}$ here), and $T^Q_{kk}=\kappa-T$. If $T\ge0$ and $\kappa<0$, then $T^Q_{kk}\le\kappa<0$; this is not a comparison of tensor norms. When $b=0$ all three contractions vanish regardless of $N$. Each finite straight null segment is achronal in its domain by conformality, not by its affine length. A shortcut through a larger manifold needs a separate test.

Divergence of the positive affine integral to both ends on a single unbroken interval gives the real line and (2). Only **after** $p_1=0$ does $Q=p^2\ell+Q_0$ cover all real arguments. This fixes a single-valued profile, not the domain: delete a point off the line to lose completeness elsewhere, then restore it isometrically. Conversely, if separate sheets are allowed, set $p=1$ except for a smooth nonnegative nonzero bump in $-2<q<-1$ on the **past** timelike cone only. The line $(t,t-1,0,0)$ samples all $q$ and misses that bump, satisfying all along-line tests with zero curvature. This tests single-valuedness, not a global NEC hypothesis. The original `small6` §0 item 1 assumes the entire inverse image of an interval containing zero; it is that extra premise which would force all of Minkowski coordinate space. A general conformal representation in Track B does not by itself give the required symmetry.

## 3. Witnesses, scales, and realization

**Independent global checks.** In the table, Y/N/? mean holds/fails/undetermined in the order **NEC/WEC/DEC/SEC**. Conditions are domain-wide unless a point is named; a null violation precludes all four by timelike limits. The last column tests amplitudes and both derivative orders together as in §3.4, not just the sign. These are exact results, not sampled extrema.

| Case | $G$ | $T^Q$ | $E$ | Joint test and missing premise |
|---|---|---|---|---|
| Only all-null residual sign, no other data | ???? | ???? | Y??? | Unknown |
| Constant, punctured flat, inverted half-lines and flat extensions | YYYY | YYYY | YYYY | Zero curvature; half-lines lack one end |
| Sine, both coefficients zero | NNNN | YYYY | NNNN | Scale tests vacuous; sign fails |
| Stated de Sitter patch and full extension | YYYN | YYYN | YYYN | Requires $\epsilon\ge\sqrt{24}/48$ at stated tuning; wrong chord |
| Nilpotent nonvertex point and sufficiently thin slab | NNNN | NNNN | YNNY | Relative scalar test fails at the point; slab cut at finite affine lengths |
| Natural full positive polynomial component | NNNN | NNNN | NNNN | Both sign and smallness fail |
| Product $w=-1$ | NNNN | NNNN | YNNY | Spectral and component amplitudes too large |
| Product $w=+1$ | NNNN | NNNN | YYYN | Same failure; no positive-cone exception |

* **Flat cuts and sign.** Inversion pulls $\eta$ back to $q^{-2}\eta$, preserving the null-line interpretation in the flat extension, but the original $p$ blows up at $\ell=0$. For $p=2+\sin q$, $N=-2p\sin q$ and $1\le p\le3$. In fact all geodesic types are complete: for constant speed squared $s_g$ and velocity $\dot x$ in their own affine parameter, put $z_g=\dot x/p^2$. Then $\dot x=p^2 z_g$ and $\dot z_g=-2s_g(p_1/p)x$. Bounded coefficients give at most exponential growth of the Euclidean phase norm on finite intervals, hence continuation. Completeness excludes a proper connected smooth isometric extension of the same dimension by geodesic uniqueness in a boundary neighborhood. Neither $D_*=0$ nor a zero product amplitude says the sine curvature is small in Planck units. The degenerate $p=0$ jet is not a metric.
* **de Sitter.** $\int dq/(1+q/(4L^2))^2=-4L^2/p+\mathrm{constant}$; the upper end is finite, the lower infinite. The stereographic embedding has inverse $x=2L(Y_0,Y_1,Y_2,Y_3)/(L+Y_4)$ on $Y_4>-L$. The full hyperquadric has linear constant-speed geodesic equations; on the cylinder any finite null segment covers less than $\pi$ on a great circle, so no timelike shortcut even after extension. Full completeness gives smooth inextendibility, not completeness of variable-$q$ chords in the patch. The three tensors are $-3K g,-3\beta K^2g,-3K(1-\beta K)g$. The tuned amplitudes are $(1/4,1/16,1/16)$, $f=11/12,F=7/8$, and curvature is parallel. Taking $K$ smaller **at fixed** positive coefficients passes arbitrarily small cuts but changes this tuning.
* **Null cone and cuts.** In the stated unit coordinates, at $x=(1,1,0,0)$ the Euclidean orthonormal component norms of Ricci and $dR$ are $16$ and $144\sqrt2$, respectively, although $R=u=v=0$, $f=F=1$. There $G=-8x^\flat x^\flat$, $T^Q=-144g-128x^\flat x^\flat$, $E=144g+120x^\flat x^\flat$ with $x^\flat=\eta(x,\cdot)$. The null term can be made arbitrarily small on unit timelike observers; WEC fails. On the thin slab $B_E>0$, $A_E+qB_E/2>0$ by continuity. Trace reversal has metric coefficient $-A_E-qB_E/2$, proving SEC throughout. Nonzero $dR$ at a scalar zero defeats every finite relative bound with $D_*>0$. More generally the first relative inequality forces $R$ either nowhere zero or identically zero on a connected domain, by integrating $|(R\circ\gamma)'|\le(\epsilon/\sqrt{D_*})\|\dot\gamma\||R|$ along compact smooth paths. This is a restrictive test, not an EFT necessity.
* **Beyond the polynomial slab (analytical).** The local minimum at $q=2$ is $1/3$; there is one negative simple root $q_-$ and the positive component is $q>q_-$. Near it $N/p\to2(q_--1)<0$; at $+\infty$, $p\sim q^3/6$, $R\sim-4q^5$. The lower end is infinitely far along variable-$q$ null chords, the upper end is at finite affine length with unbounded scalar curvature; constant-$q$ lines are complete. All remain achronal in this larger conformal domain. The slab extends, but this **larger** domain has no proper connected same-dimensional $C^2$ isometric extension: a finite chain of short null segments can reach any point of a connected extension (four independent local null directions give open reachability classes by the inverse function theorem). At a first exit a finite null chord would have to end at a regular point, excluded by the alternatives just proved. Inextendibility is not completeness and does not restore NEC.
* **Products.** With $x=\sqrt{|q|}\,y$ the hyperboloid factor has sectional curvature $wK$ and the radial line sign is $w$. The separated geodesic equations give full completeness and smooth inextendibility on each component. Radial and tangential mixed eigenvalues of $G$ are $-3wK,-wK$. For $w=+1$ the time direction is tangential, so $\rho+P_{\rm radial}=K-3K<0$. At the tuning the three test amplitudes are $(3/4,3/4,0)$, $E=-3wKg/2$ and $G_{kk}=T^Q_{kk}=-1/(2L^4)$ for either sign. This corrects the $w=+1$ entries of [report 3](lorentz-jet-rigidity.review3.md). The affine integral diverges to $-\infty$, not an $L^1$ witness as required by Track B §1. The positive exterior also has topology $\mathbb R^2\times S^2$, not $\mathbb R^4$.

On the **whole product family** $T=F\kappa$ with $F=1-2w(\alpha+\beta)/L^2$. Since $\kappa<0$, residual NEC requires $w(\alpha+\beta)\ge L^2/2$. But $|\alpha|/L^2\le c/6$, $|\beta|/L^2\le c/2$, so $c\ge3/4$, sharp **on this family alone**, with the paper's tuning giving $f=3/4,F=0$. Even independently $D_*\ge L^2/4$ is necessary for that NEC, so $D_*\|\mathrm{Riem}\|\ge\sqrt{12}/4$ in the adapted frame, actually $3\sqrt{12}/8$ at tuning. Both covariant derivative orders vanish exactly. Here and in de Sitter the component norms follow by counting $2d(d-1)$ entries of modulus $K$ in constant-curvature dimension $d=3,4$. The length demand $\sqrt{D_*}/\epsilon$ is separate from the dimensionless amplitude. No simultaneous bound can restore a nonconstant example obeying all §1 hypotheses.

**Units and coupling.** With light speed one, $\ell_P^2=G_N\hbar$ and stress converted by $8\pi G_N$, the model trace is $\alpha\Box R-\beta\mathcal E_4/2$. Matching [1–3] gives

$$
\frac{(\alpha,\beta)}{\ell_P^2}=\frac{(n_s+6n_D+\chi n_v,\ n_s+11n_D+62n_v)}{360\pi},\qquad n_M=2n_D,
$$

for real conformal scalars, Dirac or Majorana counts as indicated, and vectors. Here $\chi=-18$ for the quoted zeta/point-splitting prescription, $+12$ for dimensional regularization, before further finite shifts. For a Lorentzian source-action addition $+\hbar\zeta\int\sqrt{-g}R^2$, [2] (2.13a) gives $\Delta T_{ab}=2\hbar\zeta H^{(1)}_{ab}$ before conversion and $\Delta\alpha/\ell_P^2=-96\pi\zeta$, not a shift of $\beta$. Thus the prescription change $+12\to-18$ at fixed counts can be mimicked by **adding** $n_v/(1152\pi^2)$ to $\zeta$; compensating the change takes the opposite sign. Changing $\alpha$ without compensation changes the residual sign test. No nonempty such list gives $\beta\le0$.

One scalar allows $|R|\ell_P^2\le1080\pi/11$ by the scalar cut alone; it does not realize arbitrary subcut values under all the hypotheses. The tuned de Sitter example has $L^2/\ell_P^2=2/(15\pi)$ and $R\ell_P^2=90\pi$. The positive product uses $(n_s,n_v)=(58,1)$ or $(13,1)$ without fermions, giving $L^2/\ell_P^2=8/(9\pi)$ or $5/(9\pi)$ and $R\ell_P^2=27\pi/4$ or $54\pi/5$. Replication reduces Planck-unit curvature but not the anomaly-unit balance. The theorem requires **no minimum nonzero coupling**. From $24m=3u-v$ the guaranteed floors are $f\ge10/11$, $F\ge1-5c/3\ge6/11$; actual admissible complete profiles have $f=F=1$. These are coefficients of a differential identity, not a measured Newton constant.

**What could be matter?** A signed vacuum term could furnish the de Sitter or product residuals. Even the strict polynomial slab admits a local canonical scalar representation in curvature units: choose $D\phi=\sqrt N/p$ and potential $\mathcal V(\phi(q))=-A_E-2qN$. Monotonicity makes it single-valued on the image; $d\phi\otimes d\phi-(|d\phi|_g^2/2+\mathcal V)g$ has precisely the two residual coefficients. Conservation gives the scalar equation wherever $d\phi\ne0$, hence at the vertex by smoothness. This construction cannot persist into the $N<0$ region and says nothing about realization of $T^Q$.

In particular the trace alone is insufficient: a traceless conserved radial addition to the **model** has mixed form $B_s(P-qI/4)$; the same divergence calculation gives $qD(B_s/p^4)+3B_s/p^4=0$, hence $B_s=C_s p^4/q^3$ on either sign interval. Smoothness through a nonvertex null cone forces $C_s=0$ there, not on isolated products. On the latter the addition shifts the normalized null projection by $wC_s/(4L^6)$, destroying automatic residual saturation. This is a conservation ambiguity, **not** a claim that all such additions occur in Hadamard states. A prescribed state, renormalization choice and control of omitted dynamics remain necessary.

## 4. Limits of the interpretation

**A stronger sufficient bound, analytical only.** The draft already separates the $9/20$ check (the determinant bound there is $32/289$) from the root. In fact reweighting its (6) suffices for every **strict** $c<1/2$. Put $Y=W f^{-5/3}$, $y=\beta u/f$, $z=\beta v/f$. Then $e=y-z/3$, $h=2y-4z/3$, and

$$
\dot Y=-f^{-2/3}\left[T/f+\tfrac53\sigma^2+\tfrac{4-5e}{3}\sigma\theta+(2-h)\theta^2\right].
$$

The form's matrix is affine in $(y,z)$. On the square with corners $(\pm3/5,\pm3/5)$ its first pivot is $5/3$ and its corner determinants are $23/9,0,44/9,3$ (order below). Thus it is semidefinite on the closed square and definite in its interior by convex combination. At fixed $c<1/2$, $|y|,|z|\le c/(1-c/3)<3/5$, giving uniform definiteness by compactness. Since $f$ is bounded above and away from zero and $Y=f^{-2/3}[\sigma+(2-e)\theta]$, this gives $\dot Y\le-\delta Y^2$ for a uniform $\delta>0$. The same two-ended reciprocal argument forces $Y=0$ and then both squares vanish. This does not certify $1/2$, identify the optimal threshold or amend any receipt.

**A08e.2 is a different implication.** The [flux statement](../proofs/anec-small-lorentz-rigid/Challenge.lean) lines 12–23 explicitly requires a positive bounded factor on a full real argument, a bound on the factor times its derivative, bounded auxiliary functions, three derivative laws, a flux formula, strictly positive flux margin and divergent primitives at both ends. The latter are automatic from the ceiling there. No metric, $\alpha$, $\beta$ or cutoff is in that root. In `small16` §§9.1–9.5, 10.1 its argument is $q$, not $\ell$, the gradient variable there is $4qp_1^2$, **not** $N$, and the line inequality there is $N/p\ge0$. Substitution gives

$$
\Phi=p^3[(2-2\alpha R/3-8\beta m)p_1+p\alpha DR/3],\qquad
p^2N=D\Phi+[-6+2\alpha R+\beta(4u-2v)]p^2p_1^2.
$$

I check this identity below. Bounding $2\alpha R$ directly or via $R=3u+v$ gives the stated **strict** sufficient flux margin $6-c\min(8,6+8|\alpha/\beta|)>0$ for $\beta\ne0$. The complete-chart gradient estimate and other mapping hypotheses are external to that root. `small18` §§1.4, 2.1 reuse it for a different two-coordinate ansatz with transverse translations and $c<9/13$; this is not a replacement ceiling here. Neither bounded-profile reduction admits the stated products. The [later summary](../../logs/025-corner-and-smallness-refinements.md) line 14 is not an extra certificate.

## 5. Primary comparisons

Numbering 1–10 follows the paper. I inspected the passages below directly, not abstracts. No priority finding.

1. Grisa–Pujolàs, [0712.2786v3](https://arxiv.org/pdf/0712.2786v3), pp. 9–11, (3.3)–(3.10). Their traceless pressure scales as inverse fourth power of the warp factor; horizon regularity matters. The trace is negative Euler plus the Laplacian term with Majorana counting; the supersymmetric specialization sets the latter coefficient to zero. No horizon premise for the products here.
2. Gao–Anderson–Link, [2308.11040v1](https://arxiv.org/pdf/2308.11040), pp. 9, 14–15, (2.13a,b), (4.1)–(4.3b). Their first tensor agrees, third is negated; $+\beta_q$ therefore becomes our minus. Their spin-half weights $6,11$ match Dirac counting in [3]. The state split is homogeneous and isotropic closed Robertson–Walker, not arbitrary Lorentz domains.
3. Hawking–Hertog–Reall, [hep-th/0010232v4](https://arxiv.org/pdf/hep-th/0010232), pp. 7–9, 11, (2.3)–(2.10), (2.12)–(2.18), (2.27)–(2.28). Real scalars and Dirac fields, both vector schemes, finite Euclidean counterterm; their dimensionless coefficient is not the paper's length squared. Conservation leaves a radiation integration constant, regular poles restrict it. Equator continuation gives closed de Sitter, not an unbroken stereographic chord.
4. Afanasev–Katanaev, [EPJC 86, 826](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), p. 2, (1)–(3). The argument is $-q$, signature reversed and conformal metric multiplier $p^{-2}$, with a minimally coupled scalar, not (8).
5. Folkestad–Hernández-Cuenca, [2106.09037v1](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2 and (4.2), PDF p. 8. Lemma 1 uses zero background null curvature and a complete background geodesic; convergence is on the rescaling. Lemma 2's transfer uses bounds on the Weyl factor or its reciprocal. Here only the rescaled affine measure need diverge. At $\alpha=0$ the positive $F$ recovers convergence; a general residual inequality does not.
6. Jacobson–Kang–Myers, [gr-qc/9503020v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (24)–(27), printed pp. 13–14. Positive entropy multiplier $f$, area expansion $2\theta$ give the $\beta=0$ expression. The horizon, matter and asymptotic argument and their variable reciprocal lower bound are not this two-ended estimate.
7. Woolgar–Wylie, [1707.09058v2](https://arxiv.org/html/1707.09058v2), (1.1), Definitions 1.2–1.3, Theorem 1.6(i) and next paragraph, (4.7) case (2), §5 Theorem 5.1, Lemma 5.2 and following proof. With potential $-\log f$, synthetic dimension five and spacetime dimension four, the weighted null curvature is $\kappa-\ddot f/f=(T+8\beta m\kappa)/f$. The extra sign is not supplied for general coefficients. The printed weighted-completeness proviso omits finite five, but the proof invokes weighted completeness for the conformal metric. The new measure $f\,d\ell$ diverges by the floor here on this chord only. One cannot assume the global hypotheses before applying the jet theorem, nor infer splitting in a larger spacetime.
8. Nakayama, [1211.4628v1](https://arxiv.org/pdf/1211.4628v1), pp. 2, 4–5 (2), (11)–(13), (16)–(18) and discussion. Spatial warp, non-anomalous sign and counterterm setting the derivative anomaly to zero, unlike the exact higher-jet term here. No use of (15) or allegation of error.
9. Parker–Simon, [gr-qc/9211002v1](https://arxiv.org/pdf/gr-qc/9211002), pp. 13–14 (3.5)–(3.11). Radiation and a cosmological term; lower equations substituted through first order in $\hbar$, with nonzero scale-factor velocity assumed in deriving (3.8). This is not a reduction of the exact jet sign.
10. Santos et al., [0708.0411v2](https://arxiv.org/pdf/0708.0411), pp. 2–3 (3), (6)–(9). Opposite perfect-fluid signature. The Hessian of the Lagrangian derivative contributes to focusing; their separated FLRW inequalities are not an equivalence between residual NEC and null convergence for (8).
11. Simon, [author-hosted PRD 41, 3720 scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf), SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`. I inspected the page images: §IV p. 3725, (26) and surrounding text, Taylor-expandable solutions via perturbative constraints; §V pp. 3729–30, (50) and the subsequent quantum-corrections paragraph. The latter distinguishes low-energy string corrections from quantum effects where the choice is conditional. The draft neither enforces a perturbative branch nor proves that these exact solutions approximate one. In particular $L^2\propto\ell_P^2$ at fixed tuned field counts has no fixed-radius weak-quantum limit.
12. **Unchecked full equations:** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [1983](https://doi.org/10.1103/PhysRevD.28.271) and [1984](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X). Journal PDFs returned 403, APS Harvest 401, Elsevier API 406; INSPIRE DOI records gave no full documents. Searches and the blocked [alternate Starobinsky copy](https://www.researchgate.net/publication/222625284_A_New_Type_of_Isotropic_Cosmological_Models_Without_Singularity) did not supply primary equations. S11a stays open; no overlap inferred from metadata.

## 6. Evidence revisions and formal boundary

* I compared the [early public draft](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/6d93a11/research/papers/lorentz-jet-rigidity.md) `02ceaf872afdf4b28a3ffb4a2988aaf5b6a10e0874793de2aeb55c70a4dd1a10` and [report 1](lorentz-jet-rigidity.review.md) `347fde697cc2705594c8086a91fc25e7cd0e62d716166d1fc5de9ecf871ea6c9` at `6d93a11`; within-snapshot order unknown. Reports [2](lorentz-jet-rigidity.review2.md) `65e25abde721d88bd752652a585459a5a4014d685c2aba063a14ba2fafbfda41` and [3](lorentz-jet-rigidity.review3.md) `3892695d1de783fa23ec37f6f763f02d110f4dce4654d3aef33af2c46a6be051` were absent at that URL revision (404) and address the early draft, not the [later public version](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/lorentz-jet-rigidity.md) `bcb61a880f4510def43bede0f259104e248b2459d7de70dc794c4e64c4806d44` or the present bytes. All three reports matched the later snapshot. This is a partial order, not authenticated prehistory.
* [Flat companion](flat-frw-rigidity.md) `6115e189b5a5905490e6e2e82265053adac4acdea9d6058e6b87ff297517b89d` (1), (7)–(9) agrees on signs but uses a cosmic-time cubic and a single coefficient, unlike $h-e=-8\beta X/f$ here. Track B `14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967`, §1, §6 and provenance, was checked only for this transfer. [Log 035](../../logs/035-manuscript-reconciliation-after-consolidation.md) describes an earlier synthesis, not a review of these bytes.
* Original `round2` files matched the public `ac594619384a5e967345031d24b2ecf6b5ba4809` copies: `small6.md` §0 item 1 `b34b73fd3065d27cf5d53da46f3dc64ade4180bca4dea185cc966f24d1534ef3`; `audit-G.md` H9 `9f51da970cefcf42961b1112da032a72004162112956707b87765a274bd0eb39` (lines 1–101 including LF `88931b2a4d599abbb0bdf9bdaee18fef4962892ad3a6abd84a12cf7852d85443`); `small16.md` `8341f24f82bf5c0eb1e7aeab0fe198de264515022afb3544337c73338399dfff`; `small18.md` `e471634c1cd197c165577fb15c371a9c30d073fc981a17babd0b4af87c1412fd`. These are attribution and scope evidence, not proof inputs. Logs 002, 003, 008, 011, 012, 025, 028, 029, 035 and [replay notes](../proofs.md) also matched that snapshot.

I retrieved all nine public files for each project under the [pinned public archive path](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-small-lorentz/Challenge.lean). All 27 matched the local exports byte for byte. I checked all seven input hashes per project against `SHA256SUMS` and the receipt maps, and both hashes for every listed acceptance. In time order:

| Project, exported root, reported events | SHA-256: Challenge then Main |
|---|---|
| [Plane](../proofs/anec-small-plane/Challenge.lean) · [Main](../proofs/anec-small-plane/src/Main.lean) · `SmallCurvaturePlane.small_curvature_plane` · [88 plain, 95 paranoid](../proofs/anec-small-plane/receipts.json) | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5`<br>`e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/Challenge.lean) · [Main](../proofs/anec-small-lorentz/src/Main.lean) · `LorentzClass.lorentz_class_rigid` · [submission 183](../../logs/008-hourly-reconciliation-2026-12-12-utc-posts-9231021.md) → [144 plain, 145 paranoid](../proofs/anec-small-lorentz/receipts.json) | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5`<br>`f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/Challenge.lean) · [Main](../proofs/anec-small-lorentz-rigid/src/Main.lean) · `LorentzRigid.lorentz_rigid` · [submission 254](../../logs/028-new-root-bindings.md) → [223, 224, 225, 227, 230, 232 plain; 245 paranoid](../proofs/anec-small-lorentz-rigid/receipts.json) | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497`<br>`8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

Jet Challenge 1–19 and 36–56 equal Main 1–19 and 215–235; flux Challenge 12–23 equals Main 80–91. `mL,XL,NL` and the five pointwise `HasDerivAt` laws map directly to (1)–(3); no $p_4$ continuity, coupling sign, onto-$Q$, geodesic or field-state hypothesis. The second conjunct checks the identity derivative, scalar bound and sign only at the displayed constants for $c\ge0$, not an existential witness to every premise. The remaining checks are elementary for $0\le c\le3/11$. Jet Challenge 57 is a specification `sorry`, not the solution. Main 238–334 specializes with `f1` equal to $p^2\mathrm{dfL}$, $\tau=4m$ and onto primitive of **one**. Plane Main 11–181 and jet Main 22–192 match literally. The compensator requires a one-sided bound on $4\beta A$ and two-sided bound on $4\beta B$ in the draft's notation. The prose proves enough. No tensor or chord assertion is in the root.

Each exported configuration selects the named single target, Nanoda and `Classical.choice`, `Quot.sound`, `propext`. All records above say accepted, exit 0, configuration `run file`, matched build sidecar. Lean `v4.35.0` throughout; identical [resolved package lists](../proofs/anec-small-lorentz/lake-manifest.json) including eight transitive pins. Mathlib `inputRev` is `v4.35.0`; resolved revision, Lake request and recorded export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. Historical drift warnings are reported, not resolved by this equality. The raw logs, exact historical comparator binary/environment, caches and pre-backfill order are missing: **historical verification internal-only, not independently replayable as run**. Public inputs and replay instructions are available. I did not run Lean, the comparator or any evidence code.

## 7. Attached independent calculation

**Command:** `python3 -` with each block separately on stdin (standard library, assertions enabled). Executed as my own code in isolated Python eval. This is polynomial algebra and a rational matrix check, **not Lean**. The radial basis derivation in §2 above is the input. No field equation beyond (8) or diagonalization is assumed. The fifth derivative is a free formal variable for the divergence of smooth metrics, not an extra jet hypothesis in the theorem. The four point rows use $p=1$ and, for the null columns, $b=1$: polynomial nonvertex, de Sitter at a nonvertex null point, then the two products at $L=1$. Columns are $R,DR,A_E,B_E,G_{kk},T^Q_{kk}$.

```python
from fractions import Fraction as Rat
from math import prod

# A monomial is the sorted tuple of its variable indices, with repeats.
class Poly(dict):
    def put(self, m, z):
        self[m] = self.get(m, 0) + z
        if not self[m]: del self[m]
    def __add__(self, t):
        r = Poly(self)
        for m,z in t.items(): r.put(m, z)
        return r
    def __sub__(self, t): return self + (-1)*t
    def __mul__(self, t):
        if isinstance(t, int): t = Poly({():t})
        r = Poly()
        for m,z in self.items():
            for n,y in t.items(): r.put(tuple(sorted(m+n)), z*y)
        return r
    __rmul__ = __mul__
    def at(self, x): return sum(z*prod(x[i] for i in m) for m,z in self.items())

def D(P):
    out = Poly()
    for m,z in P.items():
        for i,t in enumerate(m):
            if t >= 7: continue
            assert t < 6
            w = (t+1,) if t else ()
            out.put(m[:i]+w+m[i+1:], z)
    return out

q,p,d,j,h,l,s,a,b = [Poly({(i,):1}) for i in range(9)]
one = Poly({():1})
u = 12*p*d + 4*q*p*j - 12*q*d*d
V = 8*p*j
v = u + q*V
R = 3*u + v
tr2 = 3*u*u + v*v
C = (2*p*p-4*q*p*d)*D(R)
H = 4*p*p*D(D(R))+8*p*d*D(R)
box = 4*C + q*H
# Coefficients of 12 E^a_b in (I,P), P^2=qP.
A = 12*u-6*R + a*(4*C-4*box+R*R-4*R*u) + b*(12*u*u-8*R*u-6*tr2+3*R*R)
B = 12*V + 4*a*(H-R*V) + b*(12*(u+v)-8*R)*V
m = p*d-q*d*d
N = 8*a*p*p*p*(q*l+4*h) + p*j*(2*one+16*(a-b)*m-40*a*q*p*j)
assert not (B-48*N)
assert not (4*A+q*B+12*R+12*a*box-4*b*(R*R-3*tr2))
assert not (p*(2*D(A)+2*q*D(B)+5*B)-6*q*d*B)
flux3 = p*p*p*((6*one-2*a*R-24*b*m)*d+p*a*D(R))
K = -6*one+2*a*R+b*(4*u-2*v)
assert not (3*p*p*N-D(flux3)-3*K*p*p*d*d)
print('projection, trace, divergence, flux: zero remainders')
for row in [(0,1,0,-1,1,0,0,1,1),(0,1,Rat(1,4),0,0,0,0,Rat(1,48),Rat(1,48))] + [
    (w,1,Rat(w,2),Rat(-1,4),Rat(3*w,8),Rat(-15,16),0,Rat(w,8),Rat(3*w,8)) for w in [-1,1]]:
    # At p=1 only. Fifth derivative not used in point evaluations.
    print(R.at(row), D(R).at(row), Rat(A.at(row),12), Rat(B.at(row),12),
          Rat(V.at(row),4), Rat((12*V-B).at(row),48))
```

Observed:

```text
projection, trace, divergence, flux: zero remainders
0 -72 144 120 -2 -32
12 0 -47/16 0 0 0
-6 0 3/2 0 -1/2 -1/2
6 0 -3/2 0 -1/2 -1/2
```

Corner determinants for §4 above, not sampled optimization:

```python
from fractions import Fraction as Rat
for y in [Rat(3,5), Rat(-3,5)]:
    for z in [Rat(3,5), Rat(-3,5)]:
        e, h = y-z/3, 2*y-4*z/3
        print(y,z,Rat(5,3)*(2-h)-((4-5*e)/6)**2)
```

Observed:

```text
3/5 3/5 23/9
3/5 -3/5 0
-3/5 3/5 44/9
-3/5 -3/5 3
```
