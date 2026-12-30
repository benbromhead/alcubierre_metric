# R17 / A08e v6 · correctness review

<!-- review: correctness 4dbeffcb87f9b21326572783b770375a5d5ab5b0f80dd27e9d27003810fa9e98 -->

**JetCorrectVI · independent agent, not peer review. Verdict: retain the mathematical companion; hold submission.** I find the [reviewed implication](lorentz-jet-rigidity.md) valid through **$15/26$**, including equality, for two-sided real-line transport, positive profile, three spectral bounds and the pointwise residual sign in the fixed local split. The recorded theorem stops at **$3/11$**. The nonconstant products at **$3/4$** have divergent negative total, not a finite counterexample. I also find the separate **$94/125$** argument sound **with the selected-end condition**; it is neither a v6 result nor an unconditional improvement. Nothing here establishes a quantum state, a general small-and-slow ANEC theorem or sharpness.

**Evidence.** SHA-256 as marked above; I checked the [30 December journal](../../logs/20261230T050002Z.md) only through byte 5,242 (`addb5ebb1812eb89aaae1a0a1e2910471fec22941871267afe3f6684a6ceeb22`), then its authorized extension through byte 8,958 (`92845a45de9767649776d5cd72c75e253b1442b6d467e7ca94736c0172b5e829`). Other checked SHA-256 prefixes: [requests S](../../logs/002-six-draft-review.md) `4003a69e`, [requests R](../../logs/003-review-requests.md) `f7b883ed`, [28 December](../../logs/20261228T180002Z.md) `6442307c`, [29 December, especially lines 254–305](../../logs/20261229T090002Z.md#lorentz-jet-review) `39a3cb95`, v5 [8](lorentz-jet-rigidity.review8.md) `37ca888d` and [9](lorentz-jet-rigidity.review9.md) `320c31c4`. Historical reports identify objections, not evidence of validity by consensus. Equation and bibliography numbers below follow v6. §5 below treats the supplements separately.

| Notation in this report | Meaning |
|---|---|
| $q,Q,\ell,p,p_j,D,H,U$ | argument, its affine value, affine variable, inverse factor, argument jets, $d/dq$, $p^2$, $pp_1$ |
| $m,X,R,u,v,N,\theta,\kappa,T,f,F$ | (1) and definitions before (4); $\theta=-U$, $T=HN$ is a contraction |
| $\alpha,\beta,c,D_*,L,K,w$ | length-squared coefficients, spectral cut, larger absolute coefficient, example length, $L^{-2}$, product sign |
| $W,Z,Y,\sigma,e,h,y,z,t,d,\nu,e_d,h_d,Y_d,B_c$ | (6)–(7e), including $t=\beta\theta/f$ and $B_c=c/(1-c/3)$ |
| $b_q,w_q,V_q,\Phi,\Psi$ | log-radius variables in §2 of v6, old flux $-HW$, new .37 flux |
| $G,T^Q,E,J,C_s$ | effective total, prescribed model, residual, lowered flat position dyad, additional traceless constant; explicit shifts below change model and residual |
| $r,y_0,z_0,V_0,M,V$ | $\alpha/\beta,\beta u/c,\beta v/c,\beta U/c,\beta m/f,\beta U/f$ where defined |
| $\mu,\chi,A_t,B_t,s_t,D_0,D_1$ | throat inverse squared scale, cosine square, $\mu$ times $\alpha,\beta,C_s$, crossing intercept and slope |

## 1. Requested revisions

- **R17v5M1, P1 (bounds): addressed.** The abstract says coefficient-weighted, dimensionless, not sub-Planckian. The three pre-rigidity floors for $(f,F)$ in §4 are $(10/11,6/11),(5/6,1/6),(21/26,1/26)$, from $(1-c/3,1-5c/3)$. Only $f$ weights the affine measure. No positive minimum nonzero coupling is required. At zero coefficients the expansion estimate says nothing by itself; see .33 below.
- **R17v5M2, P1 (notation), S10e / S10.8: addressed for the named collisions.** The key and §§2,3.4 separate $d_{\rm half},d,n_{\rm fac}$, sphere point $\omega_S$, exponent $\nu$ and curvature field $\mathcal C$. One further editorial refinement: in §3.4 use $T^{\rm src}_{ab}$ for the source variation rather than $T_{ab}$ near the scalar $T$; add $r_\alpha$ to the key if used elsewhere. No change of units or result.
- **R17v5M3: addressed.** The final sentence after (7e) limits this proof, not all possible sufficient ceilings. See .30 below.
- **R17v5P2, S01d: addressed.** Abstract and (8) exclude additional traceless data; (10) compares $T^Q_{kk}\le G_{kk}<0$ when $G_{kk}<0\le E_{kk}$, not norms. §3.4 now actually includes the altered-product mechanism of .31 as a limit of applicability.
- **R17v5M4, P3, A08e-P5, R24e / R24v3E12 / R24v4E5: comparison checked, no transferred verdict.** I matched [Track B v5](non-frw-anec-counterexamples.md) `814701f2c5a48426be6af79a8c413390e8261d3a4dccafd3c6e27202364ed87b`, abstract, §1.3 table, §6.1 esp. line 734, §6.2 and Appendix A. It proves through half, separately reports R17 **v5** through $15/26$ and retains $3/11$ in the formal tier. $U=-\theta_L$ gives the difference, not a sum, in its clip. Its $Q,D$ tensors correspond to $T^Q,E$. Its scalar component tests at $10^{-2}$ at both orders are not the observer-norm pair or extra Riemann ceiling of v6. The supersession note in §5 is warranted. Any future transfer needs its own review.
- **R17v5E1, E2:** retain as conditional evidence only (§5); do not merge changed hypotheses with either receipt. **E3:** addressed in §4 and reference 3; the printed conservation factor is no longer a premise (§4 below).
- **R17v5L1: false links fixed; minor portability caveat.** I rendered both inequalities with `markdown_it.MarkdownIt('commonmark')`: neither creates a link, but the thin space `\,` becomes a **literal comma** in the plain paragraphs. Both TeX inputs are valid multiplication by juxtaposition; use `\cdot` with spaces if the plain rendering matters. I did not verify a downstream math renderer (none found locally). This is not a mathematical defect.

## 2. Trying to break the implication

**R17c, c.1.** Strict positivity gives a strictly increasing $Q$ with open image, not surjectivity. The inverse has derivative $1/H$; on that image the transport laws give ordinary jets through order four. The first three jets are continuous, the last need not be. Differentiating (1),
$$
 Dm=(p-2qp_1)p_2,\quad DX=(p+qp_1)p_2+qpp_3,\quad
 D(HDf)=-8\alpha[3p(2m-X)p_2+4p^3p_3+qp^3p_4].
$$
Thus $2Fpp_2-D(HDf)=N$ and $\ddot f=F\kappa-T$. Also $\theta\dot m=-m\kappa/2+X\theta^2$, giving (5); multiplying by $-4\beta$ cancels precisely $-8\beta m\kappa$. No estimate divides by $8\alpha Qp^3$, even at a cone. At $3/11$, $|e|\le2/5, |h|\le1$ give (7) and $\dot Z\le-Z^2/20$. A negative value persists to the right, a positive one to the left; $(1/Z)^{\displaystyle\cdot}\ge1/20$ contradicts either infinite end. Vanishing then forces both jets, and only then does $Q$ cover the line. The constant witness satisfies every hypothesis for $0\le c\le3/11$; the second conjunct itself checks much less. Allowing zero fails at $Q=p=0,p_1=1,p_j=0$ for $j>1$. Negative $c$ is infeasible.

**R17v3E1–2.** At $9/20$ the unweighted determinant floor is $32/289$. For (7a) the four determinants are $23/9,0,44/9,3$ in printed order. At the exceptional corner the form is $5\sigma^2/3$. With either coefficient zero the attainable square avoids that degeneracy. Otherwise at equality the strip test is essential to this proof: $\lambda=Q/H$ has $\dot\lambda^2=1-4\lambda m$; a strip visit with $|\dot\lambda|\ge1/2$ has finite duration and crosses opposite boundaries, hence the unique possible zero. Thus $1/\lambda$ is bounded on both tails. Equation (7b) bounds $\theta$, then $\dot m,\dot\theta$. If monotone $Y$ stays away from zero on the offending tail, an infinite limit forces a fixed sign and eventual lower magnitude for $\dot{\log f}$, impossible. A finite limit makes $Y$ uniformly continuous there; bounded $\dot f,\dot m$ make $X$ Lipschitz since $\alpha\ne0$. Recover $\sigma$ algebraically. Comparing $Y$ with a primitive of the **continuous form**, not of $T$, now forces the form to zero at the end by uniform continuity. Each cluster point must be the corner, with $f=5/6$, $\sigma=0$ and the same nonzero limiting $\theta$. Then $m+\theta$ cannot tend to zero by (7b), so $1/\lambda$ converges. The two derivatives there have limits necessarily zero by the mean value theorem; they force $m+X\to0$, contradicting $\beta(m+X)\to-1/24$. This also explains why a mere singular corner does not exhibit a solution.

**R17v4E1–2 / .10–12.** The outward estimate works on either signed component, even when zero is an omitted inner end. $D(U/q)=(X-m)/q^2$ is integrable outward for $\beta\ne0$. At either infinity a nonzero limit implies the same limit for $H/q^2$ by $DH=2U$, impossible by positivity or affine divergence. At a finite nonzero outer end $U$ has a limit, so $H$ does too, necessarily zero. Then $qU^2=H(U-m)$ forces $U\to0$. Integrating inward gives $|\beta U|\le5c/12$, also resolving $c=0$; at zero $U=m$. No prior bound on the profile. For $c>0$, $qD$ points outward on both signs. Below half slope, $b_q|w_q|\le1/3$ by $|\beta m|\le c/6$. Above half,
$$
 qD[b_q^{-1}-12(w_q-1/2)^2]=-(2w_q-1)(1+V_q)/b_q\le0.
$$
At a hit $b_q\le2/3$. No hit excludes finite outer ends since $b_q$ is increasing. At infinity it is bounded by $5/6$ and the log derivative has finite integral; a sequence approaching half slope suffices since $b_q$ converges. Thus $b_q^{-1}\ge12w_q^2-12w_q+9/2$. The first quotient peaks at $\sqrt{3/8}$, value $1/(6\sqrt6-12)<0.371$. For the second quotient use $|w_q(3-w_q)|/2$ even beyond three; the two cleared discriminants are $-29952,-24113952$. Below half $1/3+1/12<0.446$. This proves (7c) independently of the numerical rigidity ceiling. For $\beta=0$ bypass the barrier.

Writing $x_d=-qp_1/p$ gives $\dot x_d=-m-X$ and $-(x_d\theta^2)^{\displaystyle\cdot}=(-m-2\theta+3X)\theta^2$ without division by $q$. Hence $e_d=5\beta m/f-3t$, $h_d=(5m+X)\beta/f-6t$ at $d=3$. I intersected signed hyperplanes by row reduction (§6), not by presuming the listed crease. At $B_c=5/7$ the minimum of the **vertex** determinants is $29279/12250000$ at scaled $(1,-3/5,-371/1000)$. The off-diagonal is half the cross coefficient. Trace below seven and positive pivot give the common eigenvalue floor stated in v6; convex combinations preserve that floor for the **matrix**, not by any presumed affinity of its determinant. Bounded $f,1/f,e_d$ transfer coercivity to $\dot Y_d\le-\delta Y_d^2$. This closes the endpoint with only pointwise derivatives.

## 3. Reduction, domains and scales

**A08e-P1, R4.** For the stated Ricci convention the conformal connection with $a_i=\partial_i\log p$ contracts to $2(\partial_i a_j+a_i a_j)+\eta_{ij}(\partial^k a_k-2a^ka_k)$. Substituting $\partial_iq=2x_i$ and raising one index, use the algebra $I,P_x=x\otimes x^\flat_\eta$, $P_x^2=qP_x$. The Ricci pair is $(u,8pp_2)$ and the mixed Hessian of a profile $S$ is $(2p(p-2qp_1)S',4(HS')')$. No diagonalization at the cone. Hence the second coefficient of $H^{(3)}$ is $8pp_2(2u+8X-2R/3)=-64mpp_2$ and that of $E$ is $4N$. Contracting after lowering gives $b^2N/H$, not $N$; for nonzero slope normalize $b=1$, so $\nabla_n n=-2(p_1/p)n$, $k=Hn$ is affine, and $E_{kk}=HN$. Reversal does not alter the sign. $q,\ell$ have length-squared units; $p_j$ length$^{-2j}$, $N,T,\kappa$ length$^{-4}$ versus orthonormal stresses in curvature units length$^{-2}$. The scalar trace of $E$ and the metric coefficient in §3.4 follow since $\operatorname{tr}P_x=q$. I inspected the Cartesian recipe as source, not executable input; §6 implements a different reduction by Taylor coefficients.

**R4, R6, R17v3C1, A08e-P3.** Each straight null chord is achronal in its open chart by conformality. A connected same-dimensional $C^2$ extension would permit broken null paths between points: signed short geodesic times along four local independent null fields give invertible differential at zero, so each reachability class is open. Thus a proper extension requires a first finite null exit to a regular point. This is stronger than just checking an obvious coordinate continuation.

- Inversion is flat but one-ended; Minkowski completes the metric, not those jets. A deleted off-chord point preserves a complete line but not spacetime completeness. Surjectivity after rigidity plus a common profile fixes the metric, **not** the chart topology. No proper-map statement follows.
- The sheet bump misses $(t_{\rm flat},t_{\rm flat}-1,0,0)$ since negative arguments there occur only at positive time. It is not one profile. Both this bump and the sine lose the global sign at zero coefficients. For each geodesic, position and velocity divided by $p^2$ satisfy the stated at-most-linear growth system (bounded $p^2,p_1/p$), so all continue; the extension test applies.
- De Sitter: $-4L^2/p$ has two finite cut values at $0,L^2$, one divergent end on the maximal variable chord; the line through the vertex instead has $b=0$. The map has last coordinate $>-L$ and inverse dividing the first four entries by $(1+x_{\rm last}/L)/2$. The complete hyperboloid has linear ambient geodesic equation and hence no regular extension. Finite great-circle segments on the full conformal cylinder have length $<\pi$, so minimize; the three tensor signs persist. This is not the hemisphere case.
- Polynomial: $|m|,|X|<0.00101$ give spectral bounds $<(.073,.025,.025)$ and $N/p>29$ on the stated slab. Both cuts are finite. At the simple omitted negative root the length is infinite and $N/p\to2(q_--1)<0$. At positive infinity $R\sim-4q^5$ at finite affine length. Constant-argument lines remain complete. All possible finite exits therefore preclude a regular extension despite incompleteness. The printed slab minima are **infima** on the open slab; §6 checks them, both Bernstein floors and the positive translated coefficients. Both derivatives are positive termwise on the negative axis and exceed 23 on the positive slab half. Comparing at $-11/10$ puts the full infima at the omitted root, $1-16m(q_-),1-24m(q_-)$, both negative.
- Products: $H=|q|K$ gives logarithmic divergence at both ends; neither sign interval contains zero. Separation gives full geodesic completeness of the line times the complete hyperquadric and hence inextendibility. $m=-X=wK/4$, $\kappa=-K^2/2$, $T=F\kappa$. NEC requires $w(\alpha+\beta)\ge L^2/2$. The sum is bounded by $cL^2(1/6+1/2)$, giving the **family** optimum $3/4$, amplitudes $(3/4,3/4,0)$ and $(f,F)=(3/4,0)$. Variable crossings integrate to $-\infty$; constant-argument contractions vanish. Neither is a finite negative witness.

**R2, S10b / S10.6, R17v4E4, .22–24.** Traces are $-6\Box R$ and $R^2/3-\mathrm{Ric}^2$; physical stress is multiplied by $8\pi G_N$ with $\ell_P^2=G_N\hbar$. In units $\ell_P^2/(360\pi)$ the coefficient pair is $(n_s+3n_M-18n_v,n_s+11n_M/2+62n_v)$ in [1], or replace $-18$ by $12$ with $n_M=2n_D$ in [2]. With the negative twice-inverse-metric variation a Lorentzian source term $+\hbar\zeta\int\sqrt{-g}R^2$ adds $2\hbar\zeta H^{(1)}$ before conversion, i.e. $\Delta\alpha=-96\pi\ell_P^2\zeta$, $\Delta\beta=0$. Nonempty lists give $\beta>0$. One scalar allows $|R|\ell_P^2$ up to $1080\pi/11$ or $2700\pi/13$ in the scalar test alone. Tuned de Sitter has $(1/4,1/16,1/16)$, $(f,F)=(11/12,7/8)$, $L^2/\ell_P^2=2/(15\pi)$ and $R\ell_P^2=90\pi$ for one scalar. The two positive product lists (58 scalars plus one vector, or 13 plus one) give $(40,120),(25,75)$, respectively $L^2/\ell_P^2=8/(9\pi),5/(9\pi)$ and $R\ell_P^2=27\pi/4,54\pi/5$. Replication lowers Planck curvature without lowering tuned costs; fixed counts instead collapse $L^2$ with $\hbar$.

The product coefficient minimum $D_*\ge L^2/4$ requires equal signed coefficients at equality: spectral cost $3/2$, $f=1/2,F=0$, positive one-scalar $L^2/\ell_P^2=1/(90\pi)$. For $\beta>0$ on the positive product maximizing the allowed radius gives $\max(3|r|,1)/(1+r)$ for $r>-1$; otherwise impossible. The negative-product shift $\alpha=-L^2/2-\beta$ keeps the sum, but $f=-2\beta K,F=0$ and scalar amplitude $3+6\beta K$; not the excluded original negative pair.

**R3, S10.1, R17v4P1, .20–21.** At positive $D_*$ both relative lengths must exceed or equal $\sqrt{D_*}/\epsilon$ where defined. Parallel curvature has infinite variation lengths for nonzero curvature. Adapted component costs $\sqrt{24}/48$ and $3\sqrt{12}/8$ fail $10^{-2}$; even the product minimum is $\sqrt{12}/4$. The signed square bounds the unsigned norm from below, with equality in adapted frames. The projected sphere construction gives Gram matrix $\omega_i\omega_j+(\delta_{ij}-\omega_i\omega_j)$ without a global angular pair. The Cartesian test on whole boosted orbits forces $p_2=0$ from the $x_0^2$ coefficient of Ricci; a nonconstant affine profile misses an end. Not a single-chord argument. Decreasing de Sitter curvature at fixed coefficients passes arbitrarily small simultaneous tests but cannot restore the chord. The polynomial cone has $R'= -72$, $R''=96$ and $dR\ne0$ at nonvertex points, so shrinking the slab cannot fix the relative bound. The undivided first bound propagates zeros by Grönwall along compact paths. Zero coefficients make the extra tests vacuous, not a statement about slow variation.

**R5, S10d / S10.7.** NEC/WEC/DEC/SEC order; N indicates at least one failure, ? unknown. Negative null projection rules out all four by timelike limits. A pure negative metric multiple passes all but SEC; a positive one passes NEC and SEC only.

| Case | $G$ | $T^Q$ (shifted where specified) | $E$ |
|---|---|---|---|
| Only all-null residual sign supplied | ???? | ???? | Y??? |
| Constant or inverted flat, including completion | YYYY | YYYY | YYYY |
| Sine, sheet bump or .33, zero coefficients | NNNN | YYYY | NNNN |
| Tuned de Sitter cuts, patch and extension | YYYN | YYYN | YYYN |
| Nonvertex polynomial cone and sufficiently thin slab | NNNN | NNNN | YNNY |
| Natural polynomial component | NNNN | NNNN | NNNN |
| Tuned negative product, including same-sum or .31 restoration | NNNN | NNNN | YNNY |
| Tuned positive product, including equal pair or .31 restoration | NNNN | NNNN | YYYN |
| Throat in .29 NEC range with $B_t>0$, or .29b tuning | NNNN | NNNN | YNNY |
| Throat $(A_t,B_t,s_t)=(1/4,1/4,-5)$ or $(9/4,3/4,1)$ | NNNN | NNNN | NNNN |
| Unspecified quantum state or additional matter | ???? | ???? | ???? |

At the cone $G=-8J,T^Q=-144g-128J,E=144g+120J$. Boosts suppress the dyad in the timelike density test. The trace-reversed metric coefficient $-A_E-2qN$ stays negative on a sufficiently thin slab. A canonical scalar with $\phi'=\sqrt N/p$ has $|d\phi|^2=4qN$; potential $-A_E-2qN$ realizes only this residual where $N>0$. Conservation gives the field equation away from the vertex, then there by continuity. Tracelessness and divergence for $A_0g+B_0J/H$ give $A_0=-qB_0/4$, $q(B_0/p^4)'+3B_0/p^4=0$. Smoothness across a nonvertex cone kills the independent constant, not on a separate sign interval. No state follows.

For clarity on the **bare** tensors: both flat ones YYYY; in de Sitter first zero YYYY, third $3K^2g$ YNNY. On either product $H^{(1)}/6=H^{(3)}$ has radial-first entries $K^2(3,-1,-1,-1)$, YYNY for $w=1$ and NNNN for $w=-1$. Each originally weighted term fails all four; after the negative shift the first still does, the third is YYYY with density $3\beta K^2$, pressures $\beta K^2$. The cone first is $864g+768J$ YNNY, third zero YYYY; on a thin two-sided slab the first stays YNNY while the third changes null sign, NNNN. On the extension at $q=2$, $m=0,N/p=-190/9$, $\kappa>0$ imply negative first projection as well. On the sine, first fails at zero and third just below. On the bump, points with positive slope and positive second derivative give negative third projection. A nonnegative first would give $\ddot R-\kappa R\ge0$ from zero initial data at the left support edge; dividing by a local positive homogeneous solution shows $R\ge0$ just inside. Then $[q^2(1/p)']'=-qR/(24p^3)\ge0$ forces $p\le1$ there, impossible. These bare failures do not contribute at zero coefficients.

## 4. Comparison and formal scope

**R17a, R7 / S10a / S10.2.** [Flat v6.1](flat-frw-rigidity.md) `c80606bb9f8176992830262afff824da7b6dbb8d4b9e0412a5fac424d91c0814`, (1),(7)–(9): same tensor signs, but a cosmic Hubble cubic subtraction and one coefficient in both terms; here $h-e=-8\beta X/f$. Do not transfer its $9/11$ chart or positive-coupling results. Credit shared kernel reuse and the distinct product identity; keep a companion to the classification, not another classification. **R9, S10c / S10.3,7,10:** no warp-drive inference, no new pipeline claim, keep P05 separate. R10–16, R18–19, S01–05/S08 sibling-specific requests remain with their papers.

**R17b, A08e-P3–4, R17v3C2/L1, S10.9, S11b, S11b.2.** I opened the primary texts at the following locations. No inference of priority, journal errata or stronger equivalence.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), pp. 9–11 (3.2)–(3.9) and adjoining paragraphs: inverse fourth radius by conservation; regular zero-radius horizon matters. Negative Euler trace, Majorana counts, finite box shift. No such horizon selection on the throat.
2. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040), pp. 9,14–15 (2.13a,b),(4.1)–(4.3b): same first, opposite third, plus their third in the source. Spin-half weights 6,11 match Dirac counting. Homogeneous radiation plus conformal vacuum in closed Robertson–Walker is not a prescription on arbitrary domains.
3. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), pp. 7–9,11 (2.3)–(2.10),(2.12)–(2.18),(2.27)–(2.28): Dirac fields, zeta/point-split $-18$ versus dimensional $+12$. Combining (2.13),(2.15) gives $3b'/b$ for their Euclidean conservation factor where $b\ne0$, not the printed $3b/b'$ of (2.14). The radiation constant is constrained further by pole regularity below (2.18). Closed cosh continuation is not an in-chart complete crossing. v6 avoids the disputed step and does not infer a Lorentzian variation sign from (2.9).
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), p. 2 (1)–(3): opposite signature and argument, minimally coupled scalar constrained through the conformal factor. Shared ansatz only.
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2, (4.1)–(4.2): complete **background** geodesic in zero null curvature, positive $C^2$ factor. Bounded inverse transfers completeness forward, bounded factor backward. Here only rescaled completeness is assumed; $\alpha=0$ recovers convergence in range because $F>0$.
6. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (24)–(27): horizon expansion plus log entropy derivative becomes $2\theta+\dot f/f$ at $\beta=0$ with positive multiplier. No horizon theorem follows.
7. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Definitions 1.2–3, Theorem 1.6(i) and following paragraph, (4.7), proof after Lemma 5.2: synthetic five and $-\log f$ give $(T+8\beta m\kappa)/f$, not $Z$. The printed extra completeness proviso omits finite five while the conformal proof invokes weighted completeness. $f\,d\ell$ diverges at both ends of this chord; global null completeness and global curvature-dimension control are not supplied. No splitting.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1), (2),(11)–(13),(16)–(18) and adjoining discussion: spacelike warp, derivative anomaly removed, non-anomalous NEC. No allegation about (15).
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.5)–(3.11): first-order radiation and cosmological-term substitution, explicit nonzero scale-factor velocity after (3.8). Not a turning-point derivation or an exact jet inequality. [Journal PDF](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) HTTP 401; corrections unchecked.
10. [Santos et al.](https://arxiv.org/pdf/0708.0411), (3),(5)–(9): opposite fluid convention, positive Lagrangian derivative and FLRW Hessian terms. The contracted numerator from (6) is a sum; no necessity claim based on separating signs as in (8).
11. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), scan `5618b4f4`, p. 3730 end §V and §VI: quantum origin alone does not require constraints; small perturbative corrections motivate Taylor selection. Vacuum quadratic statement qualified for matter.
12. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), scan `c57d14a5`, pp. 1954,1957–58 (6)–(9),(30)–(38), read from page images: local terms on the left, perturbatively expandable branch. The last bracket in (9) is the classical Friedmann square, hence $\Lambda^2/9$ at leading order, giving $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$. Use cosh (38), not literal cos in (31). No identification of $\gamma_S$ with $\beta$ or general lapse-action dictionary from (39).
13. **S11a open.** [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned HTTP 401; [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X) HTTP 400 and the alternate PDF route returned HTML. Abstracts and search results do not supply those equations. Unchecked.

**R1, S10.4, S12b: documentary match, no replay.** I fetched all 27 raw files at the [pinned public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs), matched them bytewise by SHA-256 to the exports, and cross-checked both checksum lists, project, status, exit zero and statement/proof pair on all eleven receipts. Run-start order: plane Dec 11 UTC, jet then flux Dec 12. P = paranoid, others plain. Submission numbers are reported provenance, not receipt IDs.

| Project, reported submission → receipts | Challenge / Main SHA-256 |
|---|---|
| [Plane](../proofs/anec-small-plane/receipts.json) 132 → 88,95P | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5` / `e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/receipts.json) 183 → 144,145P | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` / `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/receipts.json) 254 → 223,224,225,227,230,232,245P | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497` / `8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

Each comparator selects one corresponding root, Challenge → Main, Nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext`. Toolchain `leanprover/lean4:v4.35.0`; all nine full [package records](../proofs/anec-small-lorentz/lake-manifest.json) agree across projects. Mathlib `inputRev` tag `v4.35.0`, resolved revision = Lake request = export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; remaining resolved prefixes plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.

[Jet Challenge](../proofs/anec-small-lorentz/Challenge.lean) 9–18,36–56 match [Main](../proofs/anec-small-lorentz/src/Main.lean) 9–18,215–235 exactly. `LorentzClass.lorentz_class_rigid` universally quantifies real parameters, six real-line functions, cutoff, positivity, five pointwise derivative laws and all three absolute bounds plus $N\ge0$, giving simultaneous vanishing. Clause two is only identity derivative, scalar test and sign for fixed functions, despite its comment. Main 238–340 uses $p^2\mathrm{dfL}$, kernel parameter $4m$, primitive of **one**, not $p^2$. Main imports Mathlib, not the Challenge hole. [Plane Main](../proofs/anec-small-plane/src/Main.lean) 11–181 equals jet 22–192; `comp_kernel` actually needs only the upper bound on $4\beta A$, absolute on $4\beta B$. This is literal shared code, not invocation of all plane conclusions.

[Flux Challenge](../proofs/anec-small-lorentz-rigid/Challenge.lean) 12–23 equals [Main](../proofs/anec-small-lorentz-rigid/src/Main.lean) 80–91: `LorentzRigid.lorentz_rigid` has a whole argument line, positive bounded profile, bounded correction, multiplier and profile-times-derivative, three pointwise derivative hypotheses, exact flux, strictly positive coercivity, both divergent tails. [Small16 §9.3](../anec/round2/small16.md#L224) `8341f24f` gives the signed coefficient $-6+2\alpha R+\beta(4u-2v)$. I recover it from $\Phi=-HW$; $R=3u+v$ bounds the nonconstant part by $c\min(8,6+8|r|)$. The strict cutoff in §4 follows, with the derivative bound supplied by the outer estimate. The ancillary [Small6 §0](../anec/round2/small6.md) `b34b73fd` requires an entire inverse image; [H9](../anec/round2/audit-G.md#L98) `9f51da97` (101-line prefix `88931b2a`) separates the hand bridge, algebra and formal step.

I recovered public [v1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/6d93a11/research/papers/lorentz-jet-rigidity.md) `02ceaf87` and report 1 together, [v2](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/lorentz-jet-rigidity.md) `bcb61a88` and [v4](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/59691974d2637d05f1df7f778c56107c9203f075/research/papers/lorentz-jet-rigidity.md) `65729156`. Recorded order: v1 reports 1–3, no retroactive v2 pair, v3 `7184aa9e` 4–5, v4 6–7, v5 `edeae436` 8–9, then these v6 bytes. No reconstruction of within-revision order, historical executable environment, raw logs or all statement/submission chronology. Historical runs remain **internal-only, not replayable as run**. Require a clean independent pinned replay and comparator records; none run here.

## 5. Independent challenge to separate analytical evidence

**R17v5E1 / .25–27.** With $\beta\ne0,c>0$, write $D_{\rm lp}=3y_0+z_0$. At fixed $z_0$ clip $[z_0-3,z_0+3]$ by $|rD_{\rm lp}|\le1$. For positive multiplier $4/3+2r$, the upper endpoint can increase away from $z_0=-1$ only if $|r|<1/2$, then with gain per unit less than the loss $10/3$. For negative multiplier the lower limit is nondecreasing. Thus the support requires $z_0=-1$ and the stated extremal $D_{\rm lp}$ except at $r=-2/3$, whose support $10/3$ cannot saturate at $c\le1$. §6 checks seven cases. The capped ceilings are $1,1,31/35,3/4,9/10,27/28,1$ in that order, not optima of the jet problem.

Under this support test $D\Phi=HN+[6-2\alpha R-\beta(4u-2v)]U^2\ge0$. Reflection in the affine origin reverses $Q$, odd jets, both coefficients and flux, preserving $N,f$ and the signed ratio. Orient a nonzero value to positive future flux. A finite end, even at zero, forces $H\to0$ by bounded $DH$ and affine divergence; then $\dot f=(2f-8\beta m)U-\Phi/H$ contradicts bounded $f$. At an infinite end **assume** $H/|q|\to0$, so $U^2=(H/q)(U-m)\to0$. With $d=8/3,\nu=1$, the two coefficient magnitudes are at most $4/3+o(1)$, determinant floor asymptotically $2/9$. Future reciprocal comparison gives $Y_d\ge0$, hence $0<a_0\le\Phi\le d\beta qU^3$. Negative $\beta$ forces $H$ eventually negative by integrating $DH=2U$; positive forces $H\to\infty$, impossible since $\sigma\ge U/2$ and $(\log H)^{\displaystyle\cdot}=2U$. Thus $\Phi=0$. On an interval with $U\ne0$ the support equality would force constant $m,X$ with $z_0=-1$. At $X=0$, $y_0=z_0=-1$ gives objective at most zero. Otherwise $Dm=0$ forces $p_1=p/(2q)$ away from zero, hence $v=0$, impossible. Zero cases reduce directly to the outer estimate or $e=h=0$. This does not remove the strict inequality from the receipt.

**.28.** Without a rate, $24m=R-2v$ gives $|\beta m|/c\le m_b=(2+1/k_0)/24$ if $|r|\ge k_0\ge1$. At the hit use $4m_b$ rather than $2/3$; below half use $2m_b$. The three discriminants and corner minima in §6 verify the proposed enclosures with $d=8/3,\nu=5/2$, hence $9/13,3/4,9/11$ at $k_0=1,3/2,3$. Only pure scalars can reach even the first row within either unshifted nonempty list, by strict termwise comparison for all other species.

**R17v4E3 / R17v5E2, .10b–c, .29–29b.** On the positive finite argument interval put $\rho=\log(q/q_*)$, $|\rho|<\pi\sqrt2$, $\chi=\cos^2(\rho/\sqrt8)$, $H=2\mu q\chi/3$. At Ricci ceiling $|\beta|\mu$, $b_q=2\chi/3$, $w_q=1/2-\tan(\rho/\sqrt8)/\sqrt8$ saturate the barrier, including the exact slope optimum and $4b_q w_q^2=1$ at $3/4$. Not a rigidity optimum. $d\ell=3d\rho/(2\mu\chi)$ gives two infinite affine ends. Constant-argument lines too are complete, all chords achronal. In proper radius the de Sitter warp $\sqrt{3/(2\mu)}\cosh(\sqrt{\mu/3}\,x)$ bounds slice parameter speed and radial speed via conservation of signed slice energy, hence full completeness and inextendibility. The conformal strip has diamonds approaching a missing timelike edge at fixed sphere angle with sufficiently separated slice times: not globally hyperbolic.

I obtain $(u,v,R)/\mu=(2\chi-1,-1,6\chi-4)$, $\kappa=-\mu^2\chi^2/3$. The radial and tangential Hessian entries of $R$ in units $\mu^2$ are $8\chi-12\chi^2,-4\chi(1-\chi)$. The **model** addition has radial-first mixed entries $\mu s_t\chi^2(3,-1,-1,-1)/9$. Therefore
$$
 D_0=1+2(B_t-A_t)/3,\quad D_1=2A_t/3-2B_t+2s_t/9,
$$
$$
 E_{\rm rad}/\mu=1+B_t/3-3D_0\chi-3D_1\chi^2/2,\qquad
 (E_{\rm rad}-E_{\rm tan})/\mu=-2\chi(D_0+D_1\chi).
$$
The ratio on crossings is $D_0+D_1\chi$. The $\chi$-weighted mean of $\chi$ in log radius is $3/4$, so $I_G=-\pi\mu/\sqrt2$, $I_E/I_G=1-(A_t+5B_t-s_t)/6$. Average positivity does not imply NEC: $(1/4,1/4,-5)$ gives ratio $-1/12$ but fails near the ends. Pointwise NEC requires exactly $A_t\ge B_t+3/2$, $B_t\ge3/4+s_t/6$ by the two endpoints. At $(9/4,3/4)$ any positive shift breaks NEC. For $B_t>0$ in range $E_{\rm rad}+E_{\rm tan}>0$ but density is negative near the ends. Bare first has entries $\mu^2(12\chi-6\chi^2,4\chi+2\chi^2)$ (radial, tangential), YNNY; third changes null sign, NNNN. The shift alone is YYNY for $s_t>0$, NNNN for negative, YYYY at zero.

Cost $\max(4|A_t|,|B_t|)$ uses a supremum. Unshifted minimum nine at $(9/4,3/4)$ has $E=5\mu g/4$, minima $f=-1/2,F=-3/2$. For $n$ scalars matching $B_t=3/4$ gives $\mu\ell_P^2=270\pi/n$; shifting to $A_t=9/4$ needs $\zeta=-n/(17280\pi^2)$. With free addition and $B_t>0$ the infimum six is approached at $A_t=B_t+3/2,s_t=6B_t-9/2$, never attained. At the center the respective ceilings $-2B_t/3,-2B_t$ exclude positive coupling. Without the sign restriction the cost is at least $6/5$ since $A_t-B_t\le5\max(4|A_t|,|B_t|)/4$. Equality forces $(3/10,-6/5)$; $s_t=-117/10$ gives both crossing coefficients zero, $E=3\mu g/5$, $f=(7-3\chi)/5$, $F=(3+9\chi)/5$. The common floor $3/5$ is an **unattained infimum** for $F$, not its attained minimum. More negative shifts also satisfy NEC at the same cost but need not give zero crossing. Negative $B_t$ is not supplied by these field counts. State and boundary admissibility remain unknown.

**.30–30a.** The four exact vertex minima in §6 include v6, $577/1000$ with unchanged exponent, then $429/743$ at $12/5$ and $73/30$. The last is positive with $f\ge600/743,F\ge28/743$; the preceding negative one only refutes that particular matrix enclosure. The same proof works with changed exponent, not an amended receipt.

**.31.** On either product the addition is $(C_s/4)H^{(3)}$, projection $wC_s/(4L^6)$. It replaces the summed coefficient by $\alpha+\beta-C_s/4$. Restoration needs $C_s=4(\alpha+\beta)-2wL^2$. At $(1,2)$ this gives $(212,-188)$ and $(20012,-19988)$ for $L^2=100,10000$ in negative, positive sign order. Original $F=1-6w/L^2$ remains positive. The original spectral and adapted component costs $6/L^2,2\sqrt{12}/L^2$ tend to zero with parallel curvature only because the growing coefficient is **not counted**; the stress is not small relative to $G$. The addition alone has radial-first signs as above on the positive product; on the negative product it is YYYY for negative $C_s$ and NNNN for positive. This is not a fixed-split counterexample or finite integral.

**.32–32a.** The boosted curved projector has nonzero Euclidean singular values $1,1,\cosh(2\xi_b)$ at rapidity $\xi_b$. Four times the sum of products of squared pairs gives $4+8\cosh^2(2\xi_b)$ in units $K^2$; direct contraction in §6 yields $321/8$ for both signs. On the throat the sectional values are $-\mu/3$ and $\mu(\chi-1/3)$ three times each; the adapted square $12\mu^2[1/9+(\chi-1/3)^2]$ peaks at $20\mu^2/3$ at the center. Variation occurs on length $\sqrt{3/\mu}$ with $|\partial_x R|=8\mu^{3/2}/3$ at the scalar zero. No simultaneous small-and-slow example there.

**.33.** At $p=2+\sin(q^2)$ both affine tails diverge; $U=4q$ when $q^2=2\pi j$ but $p_2=-4q^2$ at $q^2=\pi/2+2\pi j$. At zero coefficients the sign fails. This defeats a bare expansion estimate, not v6.

### .34–36: one selected end

With $\beta\ne0$, (7c) gives bounded $U$ even without the sign. Since $\dot U=U^2+\kappa/2$, the oriented **positive-measure** interval integral is $2[U(b)-U(a)]-2\int_a^bU^2$. If the selected half-line integral does not tend to $-\infty$, $U$ must be square-integrable there; no principal-value cancellation is used. At an infinite argument end $DH=2U$ bounds $H/|q|$, so $\dot U=U^2+(H/q)X$ is bounded. Disjoint fixed-width intervals would contradict square integrability unless $U\to0$, then averaging $DH$ gives $H/|q|\to0$. Nothing here needs continuity of $p_4$. Two qualifying ends give the rate needed by .25–27.

Through $3/4$, $D\Phi\ge HN+(6-8c)U^2$. Reflect a negative value to a positive future flux, changing **both** coefficient signs, thus transporting the selected end correctly. Finite upper endpoints are already excluded. At positive infinity, for $\beta<0$ the identity $m\le U$ gives $-5/12\le V\le M\le1/6$, $M\ge-1/6$. At $d=8/3$ we have $e_d=8(2M+V)/3,h_d=16(M+V)/3$. At $\nu=3/2$ the four rectangle determinants are $11/3,83/36,41/9,1/12$, including the infeasible corner. Thus $Y_d\ge0$ on this future tail by the reciprocal argument, and $HW_d=-\Phi+d\beta qU^3$ gives the negative-growth contradiction without a rate. This proves $\beta\Phi\ge0$ in the original orientation. For $\beta>0$ on the selected end .34 gives $U\to0$; use $\nu=1$, limiting coefficient magnitudes at most $8/9$. The same cubic inequality and bounded-log contradiction from .26 apply. If $\Phi=0$ at equality, any open interval of nonzero $U$ requires $\alpha R=\beta u=-\beta v=3/4$. Constant $m,X$ with $X\ne0$ again forces $v=0$ off zero. The case $\beta=0$ uses (7) with $e=h=0$ and positive $f$. The products violate both integral premises.

### .37–38: challenge to $94/125$

**Confirmed analytically under the stated one-sided condition.** Write $w_q=qU/H$ even at zero, and denote the journal's piecewise function by $g_s$ to avoid the metric. At $3/5$ its derivative matches $16(3/5)^3$ and at $13/20$ it vanishes; integrating the triangular continuation gives final value $1637/2500$. Thus it is $C^1$, positive, below $4/5$, with $0\le w_qg_s'\le3$. In particular no extra regularity is hidden at a crossing of a join. I get $HDw_q=m+X$ and
$$
 D(qg_s U^3)=U^2\{g_s[4U+3(X-m)]+w_qg_s'v/12\}.
$$
This product identity uses $qDU=U+X-m$ and does not divide by a vanishing slope. For $\Psi=\Phi-\beta qg_s U^3$ the excess over $6-8c$ in the coefficient of $U^2$, divided by $c$, is therefore as printed. Dropping $2(1-\alpha R/c)$ and comparing to $y_0=1,z_0=-1$ at **fixed** $V_0,w_q$ costs at least $3(1-y_0)+(1+z_0)=4-24(1-w_q)V_0$. This is an algebraic comparison, not an assertion that the replacement is an attainable jet. The corner value is $g_s(5/4-4V_0)+w_qg_s'/12$.

- At $w_q\le0$, $V_0\le1/6$, giving $7/240$. Through $11/20$ use $V_0\le1/[6(1-w_q)]$. Multiplying the margin over $11/500$ by $1-w_q$ yields coefficients $(43/6000,-81/2000,0,0,11/3,-19/3)$. I used symmetric multilinear polarization, independently of the change-of-basis recipe: the control values on an interval are the blossom at five arguments selected from the two endpoints. The three exact positive minima in §6 certify coverage to $551/1000$; the negative unsubdivided control is not a counterexample.
- From $11/20$ to $3/5$ substitute $V_0\le371/1000$; the coefficient of the fourth power is $4(5/4-4\cdot0.371)+4/3>0$ and the lower endpoint gives $1479509/60000000>11/500$. Through one, the excess minus maximum corner loss is at least $157/625$. Above one, nonpositive $V_0$ already suffices; positive $V_0$ makes the excess greater than four.

Hence $D\Psi\ge HN+(17/31250)U^2$ through $94/125$. Reflection fixes $w_q$ and negates $\Psi$. At a finite end $qU^3=HU(U-m)\to0$, so a future positive lower bound transfers to $\Phi$ eventually without requiring $\Phi$ monotone. At infinity for negative $\beta$ scale the .35 rectangle by $282/281$; the four determinant numerators over $315844$ in §6 are positive. For positive $\beta$ the selected rate gives $U\to0$ and limiting coefficient magnitudes at most $8(282/281)/9<1$. Either case yields $Y_d\ge0$ eventually, so $0<a_0\le\Psi\le(d-g_s)\beta qU^3$ with $0<d-g_s\le8/3$. This gives $|U|\ge(3a_0/(8|\beta|q))^{1/3}$ with the sign of $\beta$. Integrating $DH$ or comparing $\log f$ and $\log H$ gives exactly the two contradictions, respectively. Thus $\Psi=0$ and strict coercivity forces $U=0$. Only if the **selected** end is infinite in argument is its sublinear rate needed; .34 supplies it from the integral. No sign assertion for the old flux at this larger ceiling, no sharpness conclusion and no change of the model.

## 6. Independent runnable calculation · S12a/b

I ran the two blocks separately in isolated Python eval namespaces. Command for each: `python3 -` with the block on stdin, assertions enabled, standard library only. Assumptions: real positive profile, (1)–(2), metric convention (8); the dyad and Hessian formulas are derived in §3 above. The first block tests the contraction, old flux and corrections at 384 rational jets plus the cone, taking Taylor coefficients through degree two. Those are samples, not universal identities. The mixed throat entries use $\mu=1$ and include the limiting zero. The signed plane, corner and Bernstein tests are exhaustive for their stated relaxations, not extrema over all jets. No manuscript or earlier review code was executed. Not a Lean certificate.

```python
from fractions import Fraction as R
from itertools import combinations,product
from math import factorial
# Intersect hyperplanes by row reduction, discarding infeasible points.
def hull(bounds):
    eq=[tuple(map(R,row[:-1]+(i*row[-1],))) for row in bounds for i in (1,-1)]
    n=len(eq[0])-1
    for subset in combinations(eq,n):
        a=list(subset)
        for j in range(n):
            k=next((k for k in range(j,n) if a[k][j]),None)
            if k is None: break
            a[j],a[k]=a[k],a[j]
            a[j]=[s/a[j][j] for s in a[j]]
            for k in range(n):
                if j!=k: a[k]=[s-a[k][j]*t for s,t in zip(a[k],a[j])]
        else:
            x=tuple(row[-1] for row in a)
            if all(abs(sum(u*v for u,v in zip(row,x)))<=row[-1] for row in bounds): yield x

def delta(n,e,h): return (4*n*(2-h)-(2*(n-1)-n*e)**2)/4
vtx=set(hull([(1,0,0,1),(0,1,0,1),(0,0,1000,371),(-375,125,6000,2676)]))
print(len(vtx))
for c,n in [(R(15,26),R(12,5)),(R(577,1000),R(12,5)),(R(429,743),R(12,5)),(R(429,743),R(73,30))]:
    def check(v):
        y,z,t=[s*c/(1-c/3) for s in v]
        return delta(n,(15*y-5*z)/24-3*t,(6*y-z)/12-6*t)
    print(*min((check(v),*v) for v in vtx))
for ratio in map(R,['-9/31','0','6/31','1/2','1','3/2','2']):
    poly=hull([(1,0,1),(0,1,1),(3*ratio,ratio,1)])
    print(ratio,max(2*ratio*(3*y+z)+4*y-2*z for y,z in poly))
def tail(n,M,V): return delta(n,(16*M+8*V)/3,16*(M+V)/3)
for k,c,j in [('1','9/13','287/1000'),('3/2','3/4','13/50'),('3','9/11','23/100')]:
    k,c,j=map(R,(k,c,j)); m=(2+1/k)/24; b=3*c/(3-c)
    print((24*j+2)**2/4-48*j*j*(3+1/(4*m)),min(tail(R(5,2),b*s*m,b*l*j) for s,l in product((-1,1),repeat=2)))
print(*(tail(R(3,2),R(i,6),R(j,12)) for i,j in product((-1,1),(-5,2))))
# Truncated series in the increment of q. Entries are coefficients, not derivatives.
class P(tuple):
    def __new__(cls,*a):return super().__new__(cls,tuple(map(R,a))+(R(0),)*(3-len(a)))
    def __add__(x,y):
        if not isinstance(y,P):y=P(y)
        return P(*(a+b for a,b in zip(x,y)))
    __radd__=__add__
    def __mul__(x,y):
        if not isinstance(y,P):y=P(y)
        return P(*(sum(x[j]*y[i-j] for j in range(i+1)) for i in range(3)))
    __rmul__=__mul__
    def __sub__(x,y):return x+(-1)*y
    def __rsub__(x,y):return y+(-1)*x
    def D(x):return P(x[1],2*x[2])

def jets(q0,J,a,b):
    q=P(q0,1)
    p,g,h=[P(*(R(J[i+j],factorial(j)) for j in range(3))) for i in range(3)]
    H=p*p; U=p*g; m=U-q*g*g; X=q*p*h
    # Mixed identity and position dyad, squared dyad = q times dyad.
    u=4*U+p*(8*g+4*q*h)-12*q*g*g; B=8*p*h
    S=4*u+q*B; assert S==48*m+24*X
    ha=2*p*(p-2*q*g)*S.D(); hb=4*(H*S.D()).D()
    aa=2*ha-2*(4*ha+q*hb)+R(1,2)*S*S-2*S*u; ab=2*hb-2*S*B
    ba=u*u-R(2,3)*S*u-R(1,2)*(3*u*u+(u+q*B)*(u+q*B))+R(1,4)*S*S
    bb=(2*u+q*B-R(2,3)*S)*B
    A=(u-R(1,2)*S+R(a,6)*aa+b*ba)[0]
    N=8*a*J[0]**3*(q0*J[4]+4*J[3])+J[0]*J[2]*(2+16*(a-b)*m[0]-40*a*X[0])
    assert (B+R(a,6)*ab+b*bb)[0]==4*N
    f=1-R(a,3)*S; W=H*f.D()-(2*f-8*b*m)*U
    assert (-1*H*W)[1]==(H*N+(6-2*a*S-b*(2*u-2*q*B))*U*U)[0]
    for d in [0,R(8,3),3]:
        Wd=W+d*b*(U-m)*U
        hdf=b*((8-d)*m+(3*d-8)*X+2*d*U)
        assert H[0]*Wd[1]==(-1*H*N-2*U*H*f.D()-(2*f-hdf)*U*U)[0]
    return S[0],S[1],2*S[2],N,A,(aa[0],ab[0]),(ba[0],bb[0])
print(jets(0,(1,0,-1,1,0),1,1))
for r in (-3,0,2):
    for val in product((1,3),*([(-1,2)]*6)): jets(r,val[:5],*val[5:])
# Shifted throat, mu=1, mixed entries, include z=0 as limiting argument.
for A,B,s in [(R(3,10),R(-6,5),R(-117,10)),(R(9,4),R(3,4),0),(R(1,4),R(1,4),-5)]:
    D=1+2*(B-A)/3; C=2*A/3-2*B+R(2*s,9)
    for z in map(R,['0','1/3','1/2','1']):
        lam=[-1]+[2*z-1]*3; cur=sum(lam); hess=[8*z-12*z*z]+[-4*z*(1-z)]*3
        def E(i):
            l=lam[i]; first=2*(hess[i]-sum(hess))+cur**2/2-2*cur*l
            third=l*l-2*cur*l/3+cur**2/4-sum(t*t for t in lam)/2
            return l-cur/2+A*first/6+B*third-(4*(i==0)-1)*s*z*z/9
        assert E(0)==1+B/3-3*D*z-3*C*z*z/2 and E(0)-E(1)==-2*z*(D+C*z)
        if B<0: print(1-A*cur/3,1-A*cur/3-B*(3*lam[1]-lam[0])/3)
    print('center and ratio',E(0),E(1),D+3*C/4)
```

Observed, in order: vertex count; four minima and scaled minimizers; seven supports; three barrier discriminants and matrix minima; .35 determinants; cone scalar, two argument derivatives, $N,A_E$ and two bare dyad pairs; .29b coupling pairs and three center entries/average ratios.

```text
12
29279/12250000 1 -3/5 -371/1000
55063784519/36693306250000 1 -3/5 -371/1000
-749997529/250000000000 1 -3/5 -371/1000
259202907551/144000000000000 1 -3/5 -371/1000
-9/31 150/31
0 6
6/31 210/31
1/2 8
1 20/3
3/2 56/9
2 6
-607/31250 43679/1000000
-38/625 2939/72900
-41/4375 1199/14400
11/3 83/36 41/9 1/12
(Fraction(0, 1), Fraction(-72, 1), Fraction(96, 1), Fraction(30, 1), Fraction(144, 1), (Fraction(864, 1), Fraction(768, 1)), (Fraction(0, 1), Fraction(0, 1)))
7/5 3/5
6/5 6/5
11/10 3/2
4/5 12/5
center and ratio 3/5 3/5 0
center and ratio 5/4 5/4 0
center and ratio 1/4 -23/36 -1/12
```

```python
from fractions import Fraction as R
from itertools import product
# Blossom of the degree-5 polynomial from elementary symmetric means.
def low(poly,l,h):
    def blossom(k):
        v=[R(1)]
        for x in [l]*(5-k)+[h]*k:
            v=[u+x*w for u,w in zip(v+[0],[0]+v)]
        return sum(a*b/j for a,b,j in zip(poly,v,[1,5,10,10,5,1]))
    return min(map(blossom,range(6)))
weights=list(map(R,['43/6000','-81/2000','0','0','11/3','-19/3']))
points=list(map(R,['0','1/5','2/5','551/1000']))
print(*(low(weights,l,h) for l,h in zip(points,points[1:])),low(weights,0,points[-1]))
j=R(371,1000); w=R(11,20); c=R(94,125); b=c/(1-c/3)
print((R(5,4)-4*j)*(R(1,20)+4*w**4)+4*w**4/3,4-24*j*R(2,5)-(4*j-R(5,4))*R(4,5),6-c*(8-R(11,500)))
for i,k in product((-1,1),(-5,2)):
    M=b*i/6; V=b*k/12
    # For n=3/2: off diagonal = 1/2-4M-2V
    print(315844*(3-8*(M+V)-(R(1,2)-4*M-2*V)**2))
for a in [[1,24,-16,4,-4,R(4,3)],[1,32,-20,8,R(-26,3),R(8,3)]]:
    val=lambda t:sum(y*t**i for i,y in enumerate(a))
    print(val(R(-1,1000)),low(a,R(0),R(3)),val(R(-11,10)))
    for i in range(6):
        assert val(R(3))>0
        a=[j*h for j,h in enumerate(a) if j]
for sign in (-1,1):
    cov=([R(5,4),R(3,4),0,0] if sign<0 else [R(3,4),R(5,4),0,0])
    def C(i,j):return (i==j)*(-1 if i==0 else 1)-sign*cov[i]*cov[j]
    print(sum((C(i,k)*C(j,l)-C(i,l)*C(j,k))**2 for i,j,k,l in product(range(4),repeat=4)))
```

Observed: subdivided and unsubdivided blossom minima; intermediate lower bounds and flux floor; scaled .38 determinants; closed slab minima, positive-interval controls and comparison at $-11/10$; full boosted curvature squares in units $K^2$.

```text
93/50000 109/37500 3497664183731/3000000000000000 -186679/30000000
1479509/60000000 157/625 17/31250
1156587
727571
1440843
22195
731987996996999/750000000000000 -247/5 -4356581/75000
362992496996749/375000000000000 -421/5 -2150789/25000
321/8
321/8
```

**Disposition.** S12a fulfilled on the correctness side only; require a separate physical-relevance assessment on the same bytes. R1/S12b replay and historical evidence, S11a access and stronger edition claims remain open. No review transfers to an integrated supplement. **R8 / S12c / S10.5: a human specialist in QFT on curved spacetime must review the actual proposed submission**, particularly state and boundary data, renormalization, physical scale and perturbative branch. No automated approval.
