# R17 · A08e · v5 correctness review

<!-- review: correctness edeae436141633df3598f01e40338912fa01cc23107e17478563d94019f65803 -->

**JetMath · independent agent, not peer review.** [Text reviewed](lorentz-jet-rigidity.md), SHA-256:

edeae436141633df3598f01e40338912fa01cc23107e17478563d94019f65803

**Verdict: retain the mathematical companion; hold submission.** I find the implication through $15/26$ valid analytically, including the endpoint, and the $3/4$ obstruction valid for the stated products. I do not find an implication for a quantum state, a splitting theorem, a finite negative average on those products, or a general small-and-slow spacetime result. The exported jet target stops at $3/11$. No proof job, clean replay, human approval, priority assessment or review of another current report is implied.

**Evidence boundary.** I hashed the draft, [requests S](../../logs/002-six-draft-review.md) `4003a69e`, [requests R](../../logs/003-review-requests.md) `f7b883ed`, [v4 closeout and throat](../../logs/20261228T180002Z.md) `6442307c`, [flat companion](flat-frw-rigidity.md) `4b1eb3f2`, [Track B](non-frw-anec-counterexamples.md) `cbe9a2a2` (SHA-256 prefixes). The [new notes](../../logs/20261229T090002Z.md) are bound only through byte 41948 inclusive, SHA-256 `e4b433649c421190ecd04e8d20c676e80980f2018117477950b72023426b4866`. Their .25–29a are **not in v5**. Numbered citations below use v5's reference numbers; equation numbers without a source refer to v5.

| Notation | Meaning throughout this report |
|---|---|
| $q,Q,\ell,p,p_j,H,U,\theta$ | argument, its affine value, affine coordinate, inverse factor, argument jets, $p^2,pp_1,-pp_1$ |
| $m,X,u,v,R,N,f,F,\kappa,T$ | (1), (4) and preceding definitions; $T=p^2N$ is a contraction, not a tensor |
| $\alpha,\beta,c,D_*,L,K,w$ | two length-squared coefficients, spectral cut, largest absolute coefficient, example length, $L^{-2}$, product sign |
| $b_q,w_q,V_q,\rho_q,x_d,d,\nu$ | log-radius variables and correction parameters of (7c)–(7d) |
| $y,z,t,B_c,\sigma,e_d,h_d$ | $\beta u/f,\beta v/f,\beta\theta/f,c/(1-c/3),\dot f/f$ and (7d) coefficients |
| $G,T^Q,E,J$ | effective total, prescribed local model, residual, covariant position dyad |
| $r,\mathcal L,Y_0,Z_0,D_0^{\rm lp}$ | ratio $\alpha/\beta$, relaxed support, $\beta u/c,\beta v/c,3Y_0+Z_0$ in .25 |
| $\mu,\chi,A_t,B_t,s_t,D_0,D_1$ | throat inverse length squared, cosine square, $\mu$ times first/second coefficient and traceless constant respectively, residual ratio intercept and slope |

### 1. Objections and decisions

* **R17v5M1 — qualify the scope of the estimates.** The abstract states the three numbers, joint spectral test, sign, derivative omission, proper-image possibility and in-chart requirement correctly. Say “bound the **coefficient-weighted** expansion” in the proof summary: (7c) bounds $|\beta\theta|$, not $|\theta|$ independently of $\beta$. With $\beta=0$ the bound is empty and the form works directly. Before applying the theorem, affine divergence alone does not bound the expansion (take $2+\sin(q^2)$ at zero coefficients, omitting sign). In §4 “$5/6$ in the extension” belongs only to the **half** argument; specify $21/26$ for the new range. This does not affect weighted completeness. R2/R9/S10c,d: no warp, order-reduced or Planck-small claim; consider explicitly saying “not a sub-Planckian bound” in the abstract.
* **R17v5M2 — notation (S10e/S10.8).** The key and numbered sources help, but §3.4 reuses $U$ for a tensor and $\nu$ for a sphere point. Use e.g. $\mathcal C$ and $\omega_S$; §2's older coercivity constant $d$ could be $d_{\rm half}$. The affine coordinate and normalized chord parameter have dimension length squared, $p_j$ length$^{-2j}$, $N,T,\kappa$ length$^{-4}$; physical stress after conversion has tensor curvature units. Do not conflate the normalized contraction with an orthonormal component.
* **R17v5M3 — open range.** Say “our proof here stops at $15/26$; sharpness is open”, not that every larger cutoff is undecided. Even the same polytope has positive margin at $577/1000$ without a change of exponent. With $\nu=73/30$ the calculation in §7 supports $B_c=143/200$, i.e. $c=429/743$ (invert $B_c$ by $3B_c/(3+B_c)$). The same bounded-weight reciprocal proof applies. This is a separate, slight analytical improvement for independent recheck, not a new receipt or a sharp endpoint. Failure of one determinant test at the old exponent proves no counterexample.
* **R17v5M4 — dependencies, not a local proof failure.** R17a/R7/S10a/S10.2: retain as a reduction within a shared classification, not a second discovery of the kernel. A08a (1),(7)–(9) has the same tensor signs but an affine reduction of a cosmic-time $4\beta H_{\rm FRW}^3/3$ subtraction and the same mixed/diagonal coefficient. Here their difference is $h-e=-8\beta X/f$; no transfer of its $9/11$ or positive-coupling test. A08e-P5/R24e/R24v3E12 remain separate: Track B abstract, map, §6.1 and appendix still need a coordinated reference/cutoff and supersession check if adopting (7c)–(7e). Its current half proof is not invalidated. Keep R23, S01–05, S08 and P05 in their own scopes; no disposition of those papers by this report.

### 2. Attempts to break the implications

**R17c,c.1.** Positivity and pointwise transport make $Q$ strictly increasing with an open interval image, not necessarily onto. $D=p^{-2}d/d\ell$ differentiates in that image. I get $Dm=(p-2Qp_1)p_2$, $DX=(p+Qp_1)p_2+Qpp_3$; hence $D(p^2Df)=-8\alpha[3p(2m-X)p_2+4p^3p_3+Qp^3p_4]$. This gives $\ddot f=F\kappa-T$. Also $\theta\dot m=-m\kappa/2+X\theta^2$, so differentiating $2m\theta$ supplies precisely $-2m\kappa-2(m-X)\theta^2$. Omitting that term leaves an uncontrolled contraction. No division by $8\alpha Qp^3$, no continuity or integration of $p_4$. At $3/11$, $f\ge10/11,F\ge6/11$, $|e|\le2/5,|h|\le1$ give (7) and $\dot Z\le-Z^2/20$. The reciprocal has derivative at least $1/20$ on each nonzero sign branch; monotonicity keeps a negative value negative to the future, a positive one positive to the past, ruling out both by the mean value theorem. Nonnegativity of $p$ alone allows $Q=p=0,p_1=1$ and higher jets zero. Negative $c$ is infeasible. All constant witnesses meet all hypotheses for the permitted nonnegative ceilings, independently of coefficient size.

**R17v3E1–2.** At $9/20$ the crude determinant lower bound is $32/289$. In (7a) the corner determinants in printed order are $23/9,0,44/9,3$; the sole singular matrix kills just the $\theta$ direction. For nonzero coefficients at equality, the strip proof works: a derivative bounded away from zero with fixed sign forces finite visits between opposite boundaries, each crossing the unique possible $Q=0$. Thus $a=1/\lambda$ is bounded on both tails. Equation (7b) bounds $\theta$ and then $\dot m,\dot\theta$. On the offending tail unbounded monotone $Y$ would force eventual fixed-sign $|\dot{\log f}|\ge1$ in fixed units; a finite limit gives uniform continuity on a closed tail. Bounded $\dot f$ and $\dot m$ bound variation of $X$, hence of the form via the displayed expression for $\sigma$. Adding the primitive of the continuous lower bound to $Y$ avoids any integral of $T$. The form must tend to zero. The corner then fixes $f=5/6$, $\sigma\to0$, a nonzero expansion limit and $\beta(m+X)\to-1/24$. The quadratic identity prevents $m+\theta\to0$, so $a$ has a limit. The two limiting derivatives must vanish, forcing $a_*=-2\theta_*$ and $m_*=-X_*$, impossible. Neither zero-coefficient case needs this argument.

**R17v4E1–2, A08e.10–12.** The direct proof is preferable for the headline; retain the independent half proof for the Track B dependency. On either sign interval $qU'-U=X-m$ and $qU^2=H(U-m)$. The outward endpoint is nonzero even if the other endpoint is zero. The bound on $(U/q)'$ is integrable outward. At either signed infinity a nonzero limit of $U/q$ implies $H/q^2$ tends to that limit, by integrating $H'=2U$ with the correct orientation, contradicting positivity or affine divergence. At a finite outer end bounded $U$ gives a finite limit for $H$, necessarily zero, then $U\to0$. Integrating back gives $|\beta U|\le5c/12$, also towards an inner zero. At zero $U=m$. This covers $c=0,\beta\ne0$ directly.

For $c>0,\beta\ne0$, $qD$ moves outward on **both** signs. Directly $qD w_q=q(m+X)/H=V_q/(12b_q)$ and $b_qw_q(1-w_q)=\operatorname{sgn}(q)|\beta|m/c$. For $w_q\le1/2$ divide by $1-w_q\ge1/2$ (including negative slopes). Above half the derivative of $b_q^{-1}-12(w_q-1/2)^2$ is $-(2w_q-1)(1+V_q)/b_q$. The hit gives $b_q\le2/3$. No hit excludes finite outer endpoints since increasing $b_q$ could not tend to zero. At infinity $b_q\le5/6$, and integrability of its nonnegative logarithmic derivative gives a sequence tending to half slope, sufficient since $b_q$ has a limit. The resulting denominator is $12w_q^2-12w_q+9/2$. The first quotient has stationary point $\sqrt{3/8}$; the second uses $|w_q(3-w_q)|/2$ even beyond slope three. Both discriminants are negative (§7). No sign of $\beta$ was fixed.

Since $x_d=-Qp_1/p$, $\dot x_d=-m-X$ and $x_d\theta=-m-\theta$, the derivative of $-x_d\theta^2$ is $(-m-2\theta+3X)\theta^2$. Thus $d=3$ contributes $+X$ in $h_d$, and the cross coefficient is $\nu(2-e_d)-2$, **halved** in the matrix. The clip is a difference in (7e) because $t=-\beta U/f$. $21/26\le f\le31/26$, $F\ge1/26$; no nonzero minimum coupling. I enumerated all independent signed plane triples rather than relying on the stated crease. At radius $5/7$ the worst scaled coordinates are $(1,-3/5,-371/1000)$; the determinant is $29279/12250000$. Trace is below 7 by $|h_d|\le(5/6+1/4+6\cdot371/1000)5/7$. Thus determinant minimum divided by seven is a common coercivity constant at vertices and hence for the affine **matrix** throughout. With bounded positive weights and bounded $e_d$, reciprocal comparison applies unchanged. $Y_d=0$ gives $\theta=0$ and transport gives both vanishings. A positive effective factor alone was never the argument.

### 3. Tensor bridge, counterexamples and physical limits

**(8)–(10), R4/A08e-P1.** Contracting the stated conformal connection gives $2\partial_a\partial_b p/p+\eta_{ab}(\Box_\eta p/p-3|dp|_\eta^2/p^2)$. In mixed indices use the identity and $P^a{}_b=x^a x_b$ with $P^2=qP$. Ricci has coefficients $(u,8pp_2)$; the Hessian of a scalar profile $S$ has coefficients $(2p(p-2qp_1)S',4p(pS''+2p_1S'))$. Consequently the second coefficient of $H^{(3)}$ is $8pp_2(2u+8X-2R/3)=-64mpp_2$. That of $E$ is $4N$, including at nonvertex null points where the extra endomorphism can be nilpotent. Lowering and contracting gives exactly $b^2N/p^2$, not $N$ or $\kappa$ directly. The connection term along the rescaled straight tangent is $-2p_1n/p$; the affine tangent is $p^2 n$ after unit slope normalization, giving $E_{kk}=p^2N$. Orientation changes no signs. Slope zero loses the test. Full affine reach on a single interval plus a single-valued profile gives global constancy only **after** rigidity gives all arguments. It does not fill a puncture or imply properness of an embedding. [Small6 §0](../anec/round2/small6.md) takes an entire inverse image, a stronger premise. [Audit H9](../anec/round2/audit-G.md#L98-L101) separates hand, algebra and jet checks.

**Domain attacks, R4/R6/R17v3C1.** In each open conformal domain timelike shortcuts would be flat shortcuts. That does not constrain arbitrary extensions. A connected same-dimensional $C^2$ extension admits four local independent null directions; varying successive signed geodesic travel times gives invertible endpoint differential at zero, hence open broken-null reachability classes. A proper extension therefore requires a first finite null exit to a regular point. This tests inextendibility independently of completeness.

* Inverted cones have a half-line affine interval, flat extension and no through-zero continuation of the nonconstant jets. Deleting a point off a flat chord likewise leaves a complete chord but an extendible incomplete spacetime.
* For the sine and past-sheet bump $p$ is bounded above and away from zero; all null parameters are comparable to the flat ones. For any fixed geodesic norm the equations for position and velocity divided by $p^2$ have at most linear growth (on the bump use its sheetwise bounded profile derivative). All geodesics are complete, excluding regular extension. The sine loses $N\ge0$; the selected bump line has negative $q$ only at positive time, hence misses the past bump despite covering all arguments. The bump has negative second derivative somewhere and is not a single profile.
* De Sitter: $-4L^2/p$ has **two** finite cut values at $0,L^2$ and just one infinite end on the maximal variable chord. The vertex line has zero slope. The ambient map lands at last coordinate $>-L$ and has inverse given by dividing its first four entries by $(1+x_{\rm last}/L)/2$. Full extension preserves the three tensor signs, is complete by the linear ambient geodesic equation, thus inextendible. Finite cylinder segments have spherical length $<\pi$ and minimize, so remain achronal. No hemisphere premise or repair of the chart is involved.
* On the polynomial slab $|m|,|X|<0.00101$ suffice for spectral bounds $(0.073,0.025,0.025)$ with strict inequalities and $N/p>29$. At the cone $R'=-72,R''=96$; $G=-8J$, $T^Q=-144g-128J$, $E=144g+120J$. Both cuts are finite. On the natural positive component the simple negative root gives an infinite affine end, but $N/p\to2(q_--1)<0$. The positive-infinity end has finite affine distance and $R\sim-4q^5$. Constant-argument lines are complete. Thus the only finite exits have curvature blowup, giving an incomplete but inextendible example. §7 verifies the two exact slab minima, the Bernstein lower bounds on $[0,3]$ and positive translated coefficients at three. Since both polynomials increase on the negative axis and $q_-<-11/10$, the full infima $1-16m(q_-),1-24m(q_-)$ are negative, not sampled minima. Neither branch is a complete small-sign counterexample.
* Products: $H=|q|/L^2$ gives logarithmic divergence at both ends; the separated time/hyperbolic and space/de Sitter factors are complete, hence so are the products, with no regular extension. The proper argument range excludes zero. I obtain $m=-X=wK/4$, $\kappa=-K^2/2$, $F=1-2wK(\alpha+\beta)$. Thus NEC requires $w(\alpha+\beta)\ge L^2/2$. Bounding the sum by $cL^2(1/6+1/2)$ proves the exact **family** minimum $3/4$. At the tuning $(|\alpha R|,|\beta u|,|\beta v|)=(3/4,3/4,0)$ and $(f,F)=(3/4,0)$. Variable-chord total integral is $-\infty$, not a finite $L^1$ violation; constant-argument projections vanish.

**R5, A08e.24.** NEC/WEC/DEC/SEC in that order. A negative null projection defeats all four by limits of timelike tests. Question marks are unknown, not failures.

| Domain or point | $G$ | $T^Q$ | $E=G-T^Q$ |
|---|---|---|---|
| Only all-null residual sign supplied | ???? | ???? | Y??? |
| Constant/inverted flat, including flat extension | YYYY | YYYY | YYYY |
| Sine or sheet bump, both coefficients zero | NNNN | YYYY | NNNN |
| Tuned de Sitter cuts, maximal patch and full hyperboloid | YYYN | YYYN | YYYN |
| Nonvertex nilpotent test and sufficiently thin slab | NNNN | NNNN | YNNY |
| Whole positive polynomial component | NNNN | NNNN | NNNN |
| Negative product, including shifted split with same sum | NNNN | NNNN | YNNY |
| Positive product, including equal-pair tuning | NNNN | NNNN | YYYN |
| Throat of §6 in its NEC range with $B_t>0$ | NNNN | NNNN | YNNY |

On the slab the residual trace-reversed metric coefficient $-A_E-2qN$ stays negative. Boosts make the dyad contribution arbitrarily small at the cone, so WEC and DEC fail. The local monotone scalar with $\phi'=\sqrt N/p$ and potential $-A_E-2qN$ reproduces **only** this residual where $N>0$, not the model or a state. The divergence equation gives the independent traceless coefficient $C_s p^4/q^3$; smooth passage through a nonvertex cone sets it to zero, not so on a separate sign interval. On the tuned products $E=-3wKg/2$ and both other tensors have negative crossing contraction. Bare $H^{(1)}/6=H^{(3)}$ has radial-first mixed entries $K^2(3,-1,-1,-1)$: YYNY for $w=+1$, NNNN for $w=-1$. Both original weighted pieces are NNNN on both products. After the negative-product shift the third weighted piece is YYYY, the first NNNN. At the nilpotent point the first bare tensor is $864g+768J$ (YNNY), the third zero (YYYY); nearby the latter changes null sign through $m=0$. At $q=2$, $m=0$, $N/p=-190/9$ despite $p_2>0$, excluding a nonnegative first bare projection on the whole polynomial component. On de Sitter the bare tensors are respectively zero and $3K^2g$ (YYYY and YNNY), with weighted pieces YYYY and YYYN. On the thin slab the first weighted piece fails all four by the cone projection and the third by the nearby change of sign. For the sine at zero $p_3=-1,p_2=0$ gives a negative first bare null projection; $m>0$ near zero while $p_2$ changes sign, so the third fails too. For the past bump a rising segment with $p_1,p_2>0$ has $m>0$, defeating the third. If the first were nonnegative, $(p^2R')'\ge2pp_2R$ with zero left data would force $R\ge0$ just to the right of the left support edge: divide by a local positive homogeneous solution starting at one and use the nondecreasing weighted Wronskian. But $(q^2(1/p)')'=-qR/(24p^3)\ge0$ there forces $p\le1$, impossible. Thus on both zero-coefficient examples each bare tensor fails all four globally even though both weighted pieces are zero. Zero model coefficients must not be used to infer bare signs.

**R2/S10b/S10.6, A08e.22.** Traces are $-6\Box R$ and $R^2/3-\mathrm{Ric}^2$, so after $8\pi G_N$ conversion with $\ell_P^2=G_N\hbar$ the dimensionless pair in units $\ell_P^2/(360\pi)$ is $(n_s+3n_M-18n_v,n_s+11n_M/2+62n_v)$ in [1]; replace $-18$ by $12$, $n_M=2n_D$ for [2]. A Lorentzian **source** addition $+\hbar\zeta\int\sqrt{-g}R^2$ gives $+2\hbar\zeta H^{(1)}$ with the stated stress derivative, so $\Delta\alpha=-96\pi\ell_P^2\zeta$, not a change in $\beta$. Nonempty free lists have $\beta>0$. One scalar allows $|R|\ell_P^2$ up to $1080\pi/11$ at the formal scalar bound, $2700\pi/13$ at the new one. The de Sitter example has $(1/4,1/16,1/16)$, $(f,F)=(11/12,7/8)$ and for one scalar $L^2/\ell_P^2=2/(15\pi)$, $R\ell_P^2=90\pi$. The positive product lists (58 scalars and one vector; 13 and one) give $(40,120),(25,75)$, $L^2/\ell_P^2=8/(9\pi),5/(9\pi)$ and $R\ell_P^2=27\pi/4,54\pi/5$. Replication does not lower the joint amplitudes. At fixed $r>-1$, $\beta>0$ the positive-product spectral cost minimizes at $L^2=2\beta(1+r)$ with value $\max(3|r|,1)/(1+r)$; no such sign for $r\le-1$. Minimum $D_*=L^2/4$ instead uses equal signed coefficients, $(f,F)=(1/2,0)$, spectral cost $3/2$ and for one scalar $L^2/\ell_P^2=1/(90\pi)$. Shifting to $\alpha=-L^2/2-\beta$ keeps the negative summed model but costs $3+6\beta/L^2$ in the scalar test. None of these algebraic matches fixes a state.

**R3/S10.1, A08e-P2, R17v4P1 and v4E4.** Observer specification repairs the global-frame objection: Euclidean sums agree on spatial rotations, not boosts. The projected Cartesian legs have Gram matrix $\omega_i\omega_j+\delta_{ij}-\omega_i\omega_j$; local angular pairs need not trivialize $TS^2$. Parallel curvature has infinite variation length where nonzero. Signed curvature-square gives the unsigned lower bound attained in adapted frames: $\sqrt{24}/48$ for de Sitter and $3\sqrt{12}/8$ for the original products (minimum under sign alone $\sqrt{12}/4$). Decreasing de Sitter curvature at fixed coefficients can pass arbitrarily small tolerances, still missing the chord. For positive $D_*$ both relative derivative lengths must be at least $\sqrt{D_*}/\epsilon$; at a scalar zero Grönwall along paths forces identical vanishing. The slab violates this already at first order. On full boost orbits the conformal Cartesian Ricci component contains $8pp_2 x_0^2$; a finite uniform ceiling forces $p_2=0$ everywhere covered, and a nonconstant affine profile cannot have two divergent ends. This excludes neither cut geometries nor different observers by itself. At zero coefficients the extra inequalities are vacuous. The flat witnesses have zero curvature. Both they and the zero-coefficient sine and bump have $f=F=1$. No new physical small-and-slow witness.

### 4. Equation-level comparisons

**R17b, A08e-P3–4, R17v3C2/L1, S11b/S11b.2/S10.9.** I opened the following primary text, not just abstracts. The limited comparisons in §4 stand; no wider equivalence or correction of an edition follows.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), (3.2)–(3.3) and ensuing conservation discussion: symmetric traceless data scale as inverse fourth warp radius, and a horizon assumption matters. (3.4)–(3.9) and following finite-term paragraph give the negative Euler sign, Majorana counts and $-18$ vector weight. Their state selection cannot be copied onto the throat.
2. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040), (2.13a,b),(4.1)–(4.3b): first tensor agrees, third has opposite sign; the spin-half weights 6 and 11 match Dirac units. A conformal vacuum plus homogeneous radiation in closed Robertson–Walker is not a general state formula here.
3. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232), (2.3)–(2.10): Dirac counting and dimensional $+12$ versus zeta/point-split $-18$. (2.14)–(2.18) integrate Euclidean conservation with radiation constant; (2.27)–(2.28) continue to a closed cosh scale, not an infinite affine stereographic crossing.
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), §2 (1)–(3): opposite signature and argument, minimally coupled scalar restricted through the conformal factor. Only the metric ansatz is compared.
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2, (4.2): zero null curvature, positive $C^2$ factor, complete **background** geodesic in Lemma 1. Bounded reciprocal transfers background completeness forward; bounded factor transfers backwards. Here $\Omega=1/p$, only the new chord must be complete. At $\alpha=0$, $F>0$ in range gives convergence. The two-ended wording and finite-integral exclusion are repaired.
6. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (24)–(27): positive entropy density and horizon generators. Their modified expansion becomes $2\theta+\dot f/f$ for the indicated dictionary at $\beta=0$, not a horizon conclusion here.
7. [Woolgar–Wylie v2](https://arxiv.org/html/1707.09058v2), (1.1), Definitions 1.2–1.3, Theorem 1.6(i), next paragraph, (4.7), proof after Lemma 5.2: potential $-\log f$ at synthetic five gives $(T+8\beta m\kappa)/f$, not the corrected expansion; conformal affine measure $f\,d\ell$. Finite five is absent from the printed extra proviso but the proof uses weighted completeness. One chord gives neither global null completeness nor global curvature-dimension control; decline splitting.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1), (2), discussion at (11)–(13), (16)–(18): spatial holographic warp, derivative term removed, non-anomalous NEC. No allegation about (15).
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.5)–(3.11): radiation and cosmological term, first-order substitutions with explicit nonzero velocity at (3.8), not a turning-point proof. No reliance on a disputed tensor sign or assertion about journal corrections.
10. [Santos et al.](https://arxiv.org/pdf/0708.0411), (3),(5)–(9): opposite fluid convention, positive Lagrangian derivative and FLRW Hessian terms. The net null numerator in (6) is a sum; their separate sufficient signs in (8) are not an equivalence used here.
11. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI, scan `5618b4f4`: quantum origin alone does not force perturbative constraints. Small corrections motivate selecting Taylor-expandable branches; the vacuum quadratic argument has a matter qualification.
12. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58 (6)–(9),(30)–(38), scan `c57d14a5`: local terms on the left, selection of the expandable branch. In printed (9) the third bracket is the square of the zeroth-order Friedmann combination, giving $\gamma_S\Lambda^2/9$ and the displayed reduced $\widetilde\Lambda$. Use cosh (38), not literal cos in (31). No action dictionary or identification of $\gamma_S$ with $\beta$.
13. **S11a open.** [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned HTTP 401; [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X) 403. Their equations are unchecked; obtain primary access before historical comparisons.

### 5. Formal evidence and reproducibility

**R1/S10.4/S12b partial.** I fetched the public [snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) as raw files at that full revision and compared all **27** files to the original local exports. Each project's Challenge, Main, Statements, SHA256SUMS, receipts, manifest, Lake request, Lean toolchain and comparator matched. I checked every listed checksum and accepted entry against the source hashes, not just its status. The following IDs report accepted/exit 0; last in each row paranoid, earlier ones plain.

| Project | Reported submission → receipts | Exact Challenge / Main SHA-256 |
|---|---|---|
| [Plane](../proofs/anec-small-plane/receipts.json) | 132 → 88,95 | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5` / `e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/receipts.json) | 183 → 144,145 | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` / `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/receipts.json) | 254 → 223,224,225,227,230,232,245 | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497` / `8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

Each configuration selects one named theorem, Challenge → Main, Nanoda enabled and `Classical.choice`, `Quot.sound`, `propext` allowed. Records report Nanoda and Lean default plus four additional checkers in paranoid mode. Toolchain `leanprover/lean4:v4.35.0`; [manifest](../proofs/anec-small-lorentz/lake-manifest.json) Mathlib input `v4.35.0`, resolved revision = Lake request = export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. The other eight full pins agree across all three: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607` (prefixes). No inference that historical caches had this state.

* [Jet Challenge](../proofs/anec-small-lorentz/Challenge.lean#L9) definitions 9–18 and theorem 36–56 agree with [Main](../proofs/anec-small-lorentz/src/Main.lean) 9–18 and 215–235. `LorentzClass.lorentz_class_rigid` has universal real parameters, six whole-line functions, positivity, **five** pointwise derivative laws, three absolute inequalities, upper cutoff and $N\ge0$, simultaneous $p_1=p_2=0$. The second conjunct checks just the identity derivative, scalar bound and null polynomial for fixed functions, not full feasibility. Main 238–340 differentiates through the third jet, specializes $f_1=\dot f$, parameter $4m$, $B=2m,A=2(m-X)$, weight one; the primitive onto is that of one, **not** $p^2$. The specification hole is not imported into Main. [Plane Main](../proofs/anec-small-plane/src/Main.lean) 11–181 equals jet 22–192; `SmallCurvaturePlane.small_curvature_plane` is a separate root, not imported as a geometric result.
* [Flux Challenge](../proofs/anec-small-lorentz-rigid/Challenge.lean#L12) 12–23 equals [Main](../proofs/anec-small-lorentz-rigid/src/Main.lean#L80) 80–91. `LorentzRigid.lorentz_rigid` needs the full argument line, positive bounded profile, bounded correction, multiplier and product with first derivative, three pointwise derivative laws, exact flux, strictly positive coercivity and both divergent tails. [Small16 §9.3](../anec/round2/small16.md#L224) gives the signed combination $-6+2\alpha R+\beta(4u-2v)$, also obtained by differentiating $-HW$. Bound the nonconstant part by $8c$ directly or $(6+8|r|)c$ via $R=3u+v$. The strict cutoff in §4 follows, with the needed derivative bound from the outer estimate. Its $P$ is on the argument axis, not the affine parameter. No endpoint or unrestricted profile result from this receipt.

I matched [v1 at 6d93a11](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/6d93a11/research/papers/lorentz-jet-rigidity.md) `02ceaf87` and [v2 at ac594619](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/lorentz-jet-rigidity.md) `bcb61a88`; Small6 `b34b73fd`, audit `9f51da97` (101-line prefix `88931b2a`), Small16 `8341f24f`. Recorded sequence: v1 reports 1–3, v2 missing pair, v3 `7184aa9e` reports 4–5, v4 `65729156` reports 6–7, then this digest. Older review bindings are records, not re-approvals. Within-revision ordering, exact historical environment, raw proof logs and submission chronology remain unauthenticated, **internal-only and not replayable as run**. Require clean independent replay with ordered records. I inspected the v5 tensor recipe but did not execute it; my independent calculation below starts from a separate radial reduction, not proof of the connection by Lean.

### 6. Separate candidate evidence, not in v5 or any receipt

**A08e.25–27.** I obtain the same conditional result. For $\beta\ne0,c>0$ maximize $(4/3+2r)D_0^{\rm lp}-(10/3)Z_0$ on the three strips in the [new notes](../../logs/20261229T090002Z.md#the-coefficient-test). At $Z_0=-1$ the uncut interval is $[-4,2]$. With positive multiplier, increasing $Z_0$ cannot increase the clipped upper limit if $|r|\ge1/2$; otherwise gain per unit is at most $4/3+2r<10/3$. With negative multiplier the lower limit is nondecreasing. Thus $Z_0=-1$ is forced and the maximizing $D_0^{\rm lp}$ equals the printed $d_r$ except for $r=-2/3$. At that exception $\mathcal L=10/3$ cannot give equality for $c\le1$. §7 solves the seven signed-ratio linear programs independently. The cap is sufficient for the proof, not a rigidity optimum.

Indeed $\Phi=-HW$ obeys $\Phi'=HN+[6-2\alpha R-\beta(4u-2v)]U^2$. Under $c\le\min(1,6/\mathcal L)$ it is nondecreasing. Reflection reverses $Q$ and odd jets at the reversed affine point and flips both coefficients, preserving $N,f$ and the tests but reversing $\Phi$. It suffices to exclude $\Phi\ge a_0>0$ on a future tail. At a finite end (even zero) the outer bound gives bounded $H'$, hence $H\to0$ by affine divergence; $\dot f\le(2f-8\beta m)U-a_0/H$ contradicts bounded $f$. At positive infinity **use the extra hypothesis** $H/q\to0$ to conclude $U^2=(U-m)H/q\to0$. With $d=8/3,\nu=1$, $|e_d|,|h_d|\le4/3+o(1)$ and the asymptotic determinant lower bound is $2/9$. The one-sided comparison forces $W_d/f\ge0$ eventually, thus $a_0\le d\beta q U^3$. Negative $\beta$ would drive $H$ below zero; positive $\beta$ forces unbounded growth and $\dot{\log f}\ge U/2=\dot{\log H}/4$, impossible. This uses no derivative of the fourth jet.

If $\Phi\equiv0$ and $U\ne0$ on some interval, equality forces constant $m,X$ and $Z_0=-1$. If $X=0$ then $Y_0=Z_0=-1$ and the support objective is at most zero by the scalar test. Otherwise on a subinterval away from zero $m'=0$ forces $p_1=p/(2q)$, implying $v=0$, again impossible. The $c=0$ and $\beta=0$ cases follow separately by affine profiles or (7). Thus the inclusive $3/4$ **with sublinear infinite ends** is consistent with the products, which fail the rate. Bounded full-line profiles qualify; the strict formal flux target has not changed.

**A08e.28.** Without a rate, $24m=R-2v$ gives the claimed ratio-dependent $M$ and replaces the half-hit bound by $4M$. Below half use $2M$, above it the positive quadratic with discriminants in §7. I get positive determinants at all four independent corners for each of the stated $d=8/3,\nu=5/2$ boxes. The resulting $9/13,3/4,9/11$ suffice under $|r|\ge1,3/2,3$ respectively, not for the product ratio $1/3$. A negative determinant for a larger relaxed box would not be a jet example.

**R17v4E3, A08e.10b–c and .29–29a.** For the [finite-argument throat](../../logs/20261228T180002Z.md#a-throat-attaining-the-gradient-bound), put $\chi=\cos^2(\rho_q/\sqrt8)$ and $H=2\mu q\chi/3$. Then $w_q=1/2-\tan(\rho_q/\sqrt8)/\sqrt8$ sweeps the real line and the log-radius barrier is saturated at Ricci ceiling $|\beta|\mu$. This attains the unrounded expansion quotient and $4b_qw_q^2=1$ at slope $3/4$, not rigidity sharpness. I recover $(u,v,R)/\mu=(2\chi-1,-1,6\chi-4)$, $\kappa=-\mu^2\chi^2/3$, $d\ell=3d\rho_q/(2\mu\chi)$. Both finite argument ends have infinite affine length. Fixed-argument chords are also complete and all chords achronal in the chart. The cosh warp is bounded below; the conserved slice squared speed gives bounded radial speed and bounded slice parameter rate, hence all-geodesic completeness and no regular extension. The conformal strip still has noncompact causal diamonds approaching a missing timelike edge. No globally hyperbolic boundary problem or state is supplied.

For a radial conserved traceless addition to the **model**, $C_s p^4 q^{-3}(J/p^2-qg/4)$, the mixed entries divided by $\mu$ are $(3,-1,-1,-1)s_t\chi^2/9$. This changes the residual projection ratio to $D_0+D_1\chi$, with $D_0=1+2(B_t-A_t)/3$, $D_1=2A_t/3-2B_t+2s_t/9$. The two endpoint tests are necessary and sufficient: $A_t\ge B_t+3/2$, $B_t\ge3/4+s_t/6$. The mean of $\chi$ with weight $\chi\,d\rho_q$ is $3/4$, so $I_G=-\pi\mu/\sqrt2$ and $I_E/I_G=1-(A_t+5B_t-s_t)/6$. With $A_t=B_t=1/4,s_t=-5$ the average is positive despite failed NEC. At that triple $G,E$ each fail all four; the shifted model has negative crossing contraction at the center, so also fails all four. At $A_t=9/4,B_t=3/4$ any positive shift spoils NEC. For $B_t>0$ in the NEC range, the radial entry is nondecreasing from $1+B_t/3$ in these units, the tangential entry is no smaller, and the negative density excludes WEC and DEC; SEC follows from positive radial plus tangential entry and NEC. Both total and shifted model have negative crossing projections.

The joint cost is $\max(4|A_t|,|B_t|)$ (supremum). Unshifted minimum nine; with traceless freedom and $B_t>0$ the infimum six is approached at $A_t=B_t+3/2,s_t=6B_t-9/2$, never attained. The unshifted tuning gives $E=5\mu g/4$, minima $f=-1/2,F=-3/2$, variation scale $\sqrt{3/\mu}$ and a transverse scalar zero, failing the simultaneous test. For $n$ scalars $\mu\ell_P^2=270\pi/n$ matches $B_t=3/4$; raising $A_t$ to $9/4$ requires $\zeta=-n/(17280\pi^2)$. Neither unmodified count convention reaches $A_t>B_t$. No prescribed boundary condition fixes $C_s$ here; quantum admissibility remains **unknown**. Keep this outside v5 pending separate physical assessment.

### 7. Independent runnable calculation · S12a

I ran the following self-contained blocks in isolated Python with standard library only. For a shell use `python3 -` with each block on stdin, assertions enabled. Assumptions: real jets, $p>0$, (1)–(2), signs and curvature convention (8); the first block takes the analytic log-radius bounds as proved in §2 above. Its signed-plane enumeration and Bernstein comparisons are exact bounds, not fitted extrema. The second uses the dyad reduction in §3 and checks **samples**, not symbolic identities for all jets. For the throat it uses $\mu=1$, tangential/radial Hessian eigenvalues from differentiating $6\chi-4$ in the cosh warp, and includes zero as a limit. No code in this report is a Lean certificate.

```python
from fractions import Fraction as F
from itertools import combinations, product
from math import comb
signs=(-1,1)
def dot(a,b): return sum(i*j for i,j in zip(a,b))
def cross(a,b):
    return tuple(a[i-2]*b[i-1]-a[i-1]*b[i-2] for i in range(3))
planes=[((1,0,0),1),((0,1,0),1),((0,0,1000),371),((-375,125,6000),2676)]
vertices=set()
for (a,i),(b,j),(c,k) in combinations(planes,3):
    inv=(cross(b,c),cross(c,a),cross(a,b)); det=dot(a,inv[0])
    if not det: continue
    for sig in product(signs,repeat=3):
        rhs=tuple(u*v for u,v in zip((i,j,k),sig))
        x=tuple(F(dot(row,rhs),det) for row in zip(*inv))
        if all(abs(dot(n,x))<=v for n,v in planes): vertices.add(x)
def test(m,X,U,d,nu):
    e=(8-d)*m+d*U; h=(8-d)*m+(3*d-8)*X+2*d*U
    return nu*(2-h)-(nu*(2-e)-2)**2/4
def score(x):
    y,z,t=(v*F(5,7) for v in x)
    return test((3*y-z)/24,(z-y)/8,-t,3,F(12,5))
bad=min(vertices,key=score)
print(len(vertices),score(bad),*(str(v) for v in bad))
print([(-5352+s*1500)**2-4*(5352-s*500)*2007 for s in signs])
for k,J,B in [(1,F(287,1000),F(9,10)),(F(3,2),F(13,50),F(1)),(3,F(23,100),F(9,8))]:
    M=(2+F(1,k))/24
    disc=(12*J+1)**2-48*J**2*(3+1/(4*M))
    print(k,disc,min(test(a*B*M,0,b*B*J,F(8,3),F(5,2)) for a,b in product(signs,repeat=2)))
for r in (F(-9,31),0,F(6,31),F(1,2),1,F(3,2),2):
    edges=[(1,0,1),(0,1,1),(3*r,r,1)]
    scores=[]
    for (a,b,h),(c,d,j) in combinations(edges,2):
        if a*d==b*c: continue
        for i,l in product(signs,repeat=2):
            y=F(d*i*h-b*l*j,a*d-b*c); z=F(a*l*j-c*i*h,a*d-b*c)
            if all(abs(u*y+v*z)<=w for u,v,w in edges): scores.append(2*r*(3*y+z)+4*y-2*z)
    print(r,max(scores),min(1,6/max(scores)))
def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out
def der(a): return [i*v for i,v in enumerate(a) if i]
p=[1,0,-F(1,2),F(1,6)]; g=der(p)
m=[x-y for x,y in zip(mul(p,g),[0]+mul(g,g))]; X=[0]+mul(p,der(g))
for j in [16,24]:
    a=[-j*x-8*y for x,y in zip(m,X)]; a[0]+=1
    def f(q): return sum(v*q**i for i,v in enumerate(a))
    lo=min(sum(a[i]*3**i*F(comb(k,i),comb(5,i)) for i in range(k+1)) for k in range(6))
    assert all(sum(a[i]*comb(i,k)*3**(i-k) for i in range(k,6))>0 for k in range(6))
    print(f(-F(1,1000)),lo,f(-F(11,10)))
for radius,nu in [(F(1731,2423),F(12,5)),(F(143,200),F(12,5)),(F(143,200),F(73,30))]:
    print(radius,nu,min(test((3*y-z)*radius/24,(z-y)*radius/8,-t*radius,3,nu) for y,z,t in vertices))
```

Observed: count, minimum and scaled minimizer; clip discriminants; ratio barriers; support optima and ceilings; slab minima, Bernstein floors and values at $-11/10$; nearby radius/exponent tests.

```text
12 29279/12250000 1 -3/5 -371/1000
[-29952, -24113952]
1 -607/31250 43679/1000000
3/2 -38/625 2939/72900
3 -41/4375 1199/14400
-9/31 150/31 1
0 6 1
6/31 210/31 31/35
1/2 8 3/4
1 20/3 9/10
3/2 56/9 27/28
2 6 1
731987996996999/750000000000000 -247/5 -4356581/75000
362992496996749/375000000000000 -421/5 -2150789/25000
1731/2423 12/5 55063784519/36693306250000
143/200 12/5 -749997529/250000000000
143/200 73/30 259202907551/144000000000000
```

```python
from fractions import Fraction as F
from itertools import product
# Pair (a,b) means a I + b x^a x_b (index lowered with eta).
def check(q,p,g,j,k,l,alpha,beta):
    q,p,g,j,k,l,alpha,beta=map(F,(q,p,g,j,k,l,alpha,beta))
    m=p*g-q*g*g; X=q*p*j
    v=12*(m+X); u=12*m+4*X; R=3*u+v
    m1=(p-2*q*g)*j; m2=(-g-2*q*j)*j+(p-2*q*g)*k
    X1=(p+q*g)*j+q*p*k; X2=(2*g+q*j)*j+2*(p+q*g)*k+q*p*l
    R1=48*m1+24*X1; R2=48*m2+24*X2
    b=8*p*j; A=2*p*(p-2*q*g)*R1; B=4*p*(p*R2+2*g*R1)
    h1=(2*A-2*(4*A+q*B)+R*R/2-2*R*u,2*B-2*R*b)
    h3=(u*u-2*R*u/3-(3*u*u+v*v)/2+R*R/4,(2*u+q*b-2*R/3)*b)
    E=(u-R/2+alpha*h1[0]/6+beta*h3[0],b+alpha*h1[1]/6+beta*h3[1])
    N=8*alpha*q*p**3*l+32*alpha*p**3*k+p*(2+16*(alpha-beta)*m-40*alpha*X)*j
    assert E[1]==4*N
    th=-p*g; thdot=-p*p*(g*g+p*j); x=-q*g/p; xd=-p*g-q*(p*j-g*g)
    f=1-alpha*R/3; fp=-alpha*p*p*R1/3; fpp=-alpha*p**3*(p*R2+2*g*R1)/3
    for d in [0,F(8,3),3]:
        W=fp+2*f*th-8*beta*m*th-d*beta*x*th**2
        Wp=fpp+2*fp*th+2*f*thdot-8*beta*(p*p*m1*th+m*thdot)-d*beta*(xd*th**2+2*x*th*thdot)
        ef=beta*((8-d)*m- d*th); hf=ef+beta*((3*d-8)*X-d*th)
        assert W==fp+(2*f-ef)*th and Wp==-p*p*N+2*fp*th-(2*f-hf)*th**2
        if d==0: assert 2*th*W-Wp==p*p*N+(6-2*alpha*R-beta*(4*u-2*v))*th**2
    return R,R1,*h1,*h3,*E
print(*check(0,1,0,-1,1,0,1,1))
for point in product([-2,0,1],[1,2],*([[-1,2]]*6)): check(*point)
# Throat in mu=1 units: mixed tangential and radial entries.
for a,b,s in [(F(7,4),F(1,4),-3),(F(1,4),F(1,4),-5),(F(9,4),F(3,4),1)]:
    for z in map(F,[0,F(1,6),F(1,2),1]):
        u=2*z-1; v=-1; R=3*u+v; ht=-4*z*(1-z); hr=8*z-12*z*z
        def val(h,L,mul):
            first=2*h-2*(3*ht+hr)+R**2/2-2*R*L
            third=L**2-2*R*L/3-(3*u*u+v*v)/2+R**2/4
            return L-R/2+a*first/6+b*third-mul*s*z*z/9
        er,et=val(hr,v,3),val(ht,u,-1)
        d0=1+2*(b-a)/3; d1=2*a/3-2*b+F(2*s,9)
        assert er==1+b/3-3*d0*z-3*d1*z*z/2 and er-et==-2*z*(d0+d1*z)
    print(er,et,1-(a+5*b-s)/6)
```

Observed: scalar and slope, both bare pairs, residual pair; then radial and tangential residual at the throat center and integral ratio for each triple.

```text
0 -72 864 768 0 0 144 120
13/12 13/12 0
1/4 -23/36 -1/12
11/12 49/36 1/6
```

**Disposition.** S10.3/S10.7/S10.10: retain the scoped mathematical title and conditional bridge, not a pipeline or standalone physics claim. S12a is fulfilled here only on the correctness side; a separate independent physical review of the same bytes is needed. R1/S12b provenance and clean replay, S11a and the separate Track B transfer remain open. **R8/S12c/S10.5: a human specialist in QFT on curved spacetime must assess the actual submission version**, in particular renormalization, state and boundary data, regimes and unresolved source comparisons. No automated sign-off.
