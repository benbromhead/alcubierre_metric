# R19 v3 · independent physical-relevance review (A09b)
<!-- review: physics e26a754dad898ee5a457a6cc0f75635c835955a495e1e7c36ce13d6f07e42f5c -->

**Agent verdict: REVISE / HOLD.** The sign correction survives, as do the five negative-average examples as solutions of the specified unreduced law with a reconstructed classical scalar. **The finite-action dictionary is off by a factor of two.** A general energy-condition entry also understates what is proved. No semiclassically controlled counterexample follows. This is neither peer review nor independent Lean replay. Human review by a specialist in quantum field theory on curved spacetime remains mandatory before submission.

**Revision lock (SHA-256).** [Reviewed text](frw-classification.md) `e26a754dad898ee5a457a6cc0f75635c835955a495e1e7c36ce13d6f07e42f5c` (recomputed). The original checkout instead has `6e2bf00142abcdfe8bdb9d10dffb82f6674022f233f89b5da7017025d37d0f9d`. The [public paper at the cited proof pin](https://github.com/benbromhead/alcubierre_metric/blob/224102343a2c39b59572ab8c65d300fd08bbb081/research/papers/frw-classification.md) hashes to `0be3e7357931d4e70cc8dffb57c80a6fb8630049373962185ca4db05137d4efc`, the adverse reviews' target, not this revision. Both local trees agree on the following evidence:

- [First](frw-classification.review.md) `4eb767a99628a8ae557332703aaea22663e0dfba2fbfa52f6f5fcc9c9ea6b374`, [correctness](frw-classification.review2.md) `02bd0be976a6b297b508f64544fc958e402003afd7cdff5f509823226da6c3af`, [physics](frw-classification.review3.md) `7dc3396bee79f37f93633f399be41f31e92d7acbfb6d68caa5b1d106d3eaa744`. None transfers approval.
- [Register](../../DISCOVERIES.md) `e3b34331e16a2cc8e68f01c70170b43cfadcced598c9e05381db000688370d20`, especially 114–157, 174–184, 494–506, 657–678, 745, 793–803, 905, 1155, 1276, 1363, 1560–1573, 1597 and 1751–55. Supporting text prefixes: A08a `d1d02bde`, A07d `410906ff`, A03 `1a361122`, A01 `fd5c12dc`, A02 `26d03a1e`, A04 `2961811d`, broader synthesis `81a63e38`. This report is for R19 only, not reapproval of any of them.

## 1. Changes required and physical scope

**V3-P1 — §5.3 line 354, required.** For compactly supported inverse-metric variations, with the stated curvature convention,
$$
\frac1{\sqrt{-g}}\frac{\delta\int\sqrt{-g}R^2}{\delta g^{ab}}
=2RR_{ab}-\tfrac12g_{ab}R^2+2(g_{ab}\Box-\nabla_a\nabla_b)R=-H^{(1)}_{ab}.
$$
Thus the paper's own $T=-2\delta S/(\sqrt{-g}\,\delta g^{ab})$ gives **$+2\kappa H^{(1)}$**, not $+\kappa H^{(1)}$, for the action printed there. Its trace is $-12\kappa\Box R$; independently $\delta_\omega(\sqrt{-g}R^2)=-12\sqrt{-g}R\Box\omega$ under $\delta g_{ab}=2\omega g_{ab}$. Replace the shift by **$\Delta\alpha=-96\pi G_N\kappa$** or put $\kappa/2$ in the action. See [14] (2.13a) below. The required *difference* between the two vector prescriptions is unchanged: $-n\ell_P^2/(12\pi)$, i.e. $\kappa=n/(1152\pi^2)$ with the printed action. Fixing the finite gravitational coupling is distinct from renaming a matter subtraction. No scalar-jet or chart receipt proves this dictionary.

**V3-P2 — §5.2 lines 342–344, required.** “General solution of I alone” is not just an isolated tangent-space sign. On the whole cosmic axis §3 already excludes $k<0$: reverse toward an expanding point, integrate $\dot H<0$ to the past and use $\dot a^2\ge-k+X(t_0)a^2$ to contradict positive $a$. Hence $X\ge0$; total density $3X\ge0$ and $-2Y\ge0$ give **total WEC**. Print `11??` for $G$ or restrict the label to a purely local implication from $Y\le0$ ignoring the whole-axis hypotheses. DEC and SEC really need extra information; $H=-t^3$ in §2 fails both globally, also showing why one cannot fill the residual or local-term entries with 1. Retain question marks for conditions varying across solutions, not as a substitute for known signs.

**V3-P3 — abstract lines 3–5, §§3.3, 4.1, 5.1 and 6.** Replace “in two separate chart records” by “two separate roots on 10–28 and one joint root on 7–10.” Two chart *types* are not two records spanning 7–28. State explicitly $(\alpha_{\rm wall},\beta_{\rm wall})=(-\alpha,-\beta)$; the wall is not a negative-$\alpha$ FRW solution. Give the widening its own abstract numbers ($0.01\le\inf F<0.09$, $2<A\le2.3$, $D_1>0.30,D_2>0.37$, $C\Xi(0)>5$). Say “normal derivatives” rather than suggesting proper time for the wall. In the map label negative rows **existence**, not a universal conclusion from those signs; replace “complete ray” by “two-sided complete null geodesic” even though defined locally. In §3.1 repeat whole-axis, global NEC and both affine tails after “Instead assume”; the new assumptions replace the coefficient tests, not those common premises. In §4 keep the regular ends and short-strip/line premises next to the 2.49 statement. Line 62 now escapes the old table bar correctly. For one symbol per meaning, distinguish $z=\tan\eta$ (§3) from $z=\arcsin(\tanh\sigma t)$ (§4); use $V(\phi)$ rather than $V_\phi$ for a potential, lest it suggest a derivative. Number the equations in §5.3 when correcting the dictionary.

**V3-P4 — state dependence, §§5.2–3.** Add a quantitative distinction between *this* residual and one appropriate to a changed state. The homogeneous isotropic conserved traceless freedom has density $C_r/a^4$ and pressure one third as large. Assigning it to the quantum term changes the residual to
$$
 \rho_r=\rho-C_r/a^4,\qquad N_r=N-4C_r/(3a^4).
$$
Thus a cosine with $N=0$ loses residual NEC for *any* $C_r>0$. For the five noncosines the strict finite-time bound does not alone give a uniform margin since $N\to0$. However with $e=1-\xi$, $\gamma_r=C_r\sigma^2$, one has $N_r/\sigma^2\ge10^{-6}e-(4/3)\gamma_r(1001/615)^4e^2$. So $0\le\gamma_r\le10^{-7}$ preserves strict finite-time positivity, the endpoint quotient and DEC (subtract only $2C_r/(3a^4)$ from $2\rho-N$). Conversely the bounce requires $\gamma_r\le(3/4)\widehat N(0)(K/1000)^4$; my last two output columns below imply **$\gamma_r=0.005$ fails at the bounce in every row**, including interpolants. These are sufficient and necessary tests respectively, not sharp extrema. They compare splits, not necessarily obtainable states. Retuning $V$ after varying the state does not keep the same matter theory.

For a **conditional** physical reading of the closed solutions, [14] (4.1)–(4.3) specifies a conformal-vacuum tensor, separately from classical radiation, on closed Robertson–Walker space. With that prescription, no extra radiation, the compensating finite term above and appropriately fixed gravitational couplings, the two *tensor* coefficients for the scalar/vector example can match, not just their trace. This is much more specific than an arbitrary conserved residual. It does not construct or verify a state independently, select it by the geometry, validate order truncation or bound fluctuations. In particular the AdS wall has both the wrong Euler sign for these fields and a boundary-value problem; no vacuum transfer by mirror continuation. Retain the disclaimers, including [16].

## 2. Independent physical and geometric attacks

**Reduction.** With normal sign $s=-1,+1$, write the slice curvature as $-sk$ and use the cosmological $X,Y$ throughout. The normal and tangential sectional curvatures are $-s(X+Y),-sX$, from $a''/a$ and the Gauss equation. Thus the mixed Ricci entries are $-3s(X+Y),-s(3X+Y)$; $R=-6sU$. The mixed scalar Hessian entries are $sR'',sHR'$ by the warped connection. The metric Schouten coefficient is $-sX/2$, the corresponding Ricci eigenvalue $2\mu+R/6$, not $\mu$. Rank excludes a second coefficient without differentiating witnesses. Reversing both couplings gives residual mixed entries $s\rho,-sp$ (script below), $G_{ll}=-2Y(l^n)^2$, $D_{ll}=N(l^n)^2$. Conservation uses $X'=2HY$ and slice isotropy, not division at $H=0$. In particular $T^Q_{ll}=G_{ll}-D_{ll}$ has magnitude at least $|G_{ll}|$ wherever $G_{ll}<0$ in the examples, a local obstruction to treating that null contribution as small relative to the total, not a tensor-norm claim.

**Five profiles, not five formal energy-condition results.** The calculation below uses the trace $\operatorname{tr}D=-R-\alpha\Box R+12\beta X(X+Y)$ to reconstruct $3N=\operatorname{tr}D+4\rho$ independently of the displayed $N$. I get the stated heights, $q$ minima $379,522,639,269,262$ on the closed polynomial interval, and both rows of §5.1, including the strict point tests and both derivative obstructions. For A03 versus A03f respectively, $\sup 2\beta X\in(1.06,1.20],(1.22,1.30]$ and $\sup|\alpha R|\le0.77,1.20$. None satisfies $F\ge1/2$ or simultaneous $A\le9/11,D_j\le0.1$; replacing the derivative length by $\sqrt{|\beta|}$ only worsens the latter. These are uniform enclosures, not measured minima. In particular setting $\alpha=0$ on these same metrics changes the center sign of $F$, not an order reduction. No claim about other metrics follows.

**Canonical source and tensor tests.** I recover $\widehat\rho\ge1.9$, $2\widehat\rho-\widehat N\ge3$, $\widehat N/e\ge10^{-6}$, including the continuous quotient at both ends. Since $dz/dt=\sigma\sqrt e$, the derivative $d\phi/dz=\sqrt{\widehat N/e}$ continues as a positive analytic periodic function of $z$, bounded below by $10^{-3}$. Its primitive is globally invertible; the periodically extended $\rho-N/2$ therefore defines a single-valued smooth potential. Divide conservation by the strictly positive normal derivative at finite parameter to get the canonical equation. In unabsorbed units $\Phi=\phi/\sqrt{8\pi G_N}$ and $V_{\rm phys}=V/(8\pi G_N)$. On the wall the same derivative and $-V$ give $D_{ss}=N/2+V=\rho$ and $D_{ij}=(V-N/2)g_{ij}=-pg_{ij}$; $\Box\phi=d(-V)/d\phi$. This constructs a separate classical potential per profile, not a quantum source or stability result.

In global NEC/WEC/DEC/SEC order all five closed residuals are **1110**: $3N-2\rho<0$ near the ends. Wall residuals are **1001**: density $p<0$ near the ends, pressures $(\rho,-p,-p)$ and SEC sum $\rho-p\ge0$. $G$ and $T^Q$ are both **0000** on each side by NEC failure somewhere. Independent controls: both flat cosh powers have residual **1110** and the other two tensors **0000**; $\operatorname{sech}^2$ differentiation gives the stated pairs $(4/(3\sqrt3),2)$ and $(4/(3\sqrt6),1)$, with $A=3,8/3$, $\inf F=0,-8/9$. Static flat gives three **1111**. For de Sitter the positive factors multiplying $-g$ times $1,1-\beta h^2,\beta$ give the three stated $V_g$ tests and zero contraction. The exponential patch is not past complete. For $H=t$ the short interval has $N=1$ and $2\rho$ drops below 1 near its ends (residual **1101**); $G,T^Q$ both fail NEC. For $H=-t^3$, $N(0)<0$ and $N(1)>-2Y(1)$ distinguish the two NEC failures; total **1100**. For $H=2+\sin t$ both $D=G$ fail NEC at zero; the local term vanishes. See V3-P2 for the outstanding row.

**Scales.** For $n$ copies of $(12,0,1)$ the trace numerators are $(-6,74)$ versus $(24,74)$; at $37/3$ I get $H_\infty^2\ell_P^2=3.92602\ldots/n$, $R(0)\ell_P^2=113.13137\ldots/n$. A widening check: $(8,0,1)$ gives $(-10,70)$ versus $(20,70)$, hence $\chi=7$ in the first scheme. The $616$ row gives $36\pi(0.03282)/n=3.71185\ldots/n$ and $216\pi(0.03282)[3.16+(1000/616)^2]/n=129.0690\ldots/n$, requiring at least **130** copies merely for the latter to drop below unity. No nonempty such list flips the Euler sign. At fixed dimensionless profile multiplicity changes these Planck numbers, not $A,D_j,F$. Nor does a sign for $F$ certify a positive kinetic operator for perturbations. For $\beta=0$ the trace linear operator has mass parameter $-1/\alpha$ in this convention; interpreting that as a mode requires holding the trace source fixed. There is no stability analysis here.

**Cuts and extensions.** $L<\pi$ for every row. The hemisphere's equator is reachable by other rays in finite affine parameter; the chosen great circle is different. For any two of its points the full spherical distance equals $\Delta\eta$, whereas a future absolutely continuous a.e.-timelike shortcut has spatial length strictly smaller. The conclusion persists on the full round product. Isotropy extends the signs, the causal speed bound and compact slices give Cauchy surfaces, and $J=a^2|d\mathbf p/ds_a|$ and $\inf a>0$ bound both velocities for *every* affine type. This proves tangent-bundle continuation at finite ends. On the full flat cosh powers finite-length position control replaces compact slices. No global one-chart conformal pullback on $\mathbb R\times S^3$ is needed or established.

For the wall, $d\ell=(b/y)^2d\tau=b^2d\eta=b\,ds$ on $y=\sec\eta,\tau=\tan\eta$. The horizon $y=\infty$ is reached by the distinct $s=0,\tau=y$ null ray in finite parameter, while diamonds can escape to $y=0$. In the universal-cover extension the segment at $\zeta=0,T_g=\eta$ still has spatial spherical distance $\Delta\eta<\pi$, excluding timelike competitors even after leaving the patch. $b^2\dot p$ is fiber-parallel, its signed norm squared $J_m$ constant, so base speed and fiber parameter rate are bounded. **Use the draft's plus sign**, not the opposite sign in the older correctness report: $Z\cdot Z=-1$ gives $Z\cdot Z''=-J_m$, hence $Z''=J_m Z$ for a fiber geodesic. Continuation on the cover follows. A fixed-$s$ diamond with central time span $>\pi$ escapes to the missing boundary; completeness does not give global hyperbolicity. For both complete extensions a proper connected same-dimensional smooth extension would give a short geodesic to a boundary point in a convex normal neighborhood, impossible by uniqueness. No statement about general low-regularity extensions. On both selected lines bounded $Y$ and finite $L$ give absolute integrability; $vu,v^2T$ vanish, hence $\mathcal I=-2\int W^2d\eta<0$ since a cosine cannot vanish at the interior endpoints. The chart proofs are not certificates of these extension arguments.

**Closed versus flat tests.** In (6) regularity gives $B,r\to0$ and the arcsine estimate uses the *global* $S_X$; one cannot replace it by the instantaneous $X$. Weighted averaging in (7) and $\int Y=\int W^2$ give the stated excess. The minima of $b_*-2u_*$ are $.21048,.26748,.31662,.16410,.17381$ from the paired endpoints, confirming the two different center bounds. A07j also needs both limits of its own shifted quantity and strict positivity of $Q_H$. In the WEC estimate at a zero of $H$, $YU=(Y+X)^2-X^2$ permits $S_X\le1/(\beta-|\alpha|)$, **not** automatically $1/\beta$. The stronger $17/6$ range remains conditional. For $s_H=9/20$ the right-end square coefficient is $34817/23670<1.49$; the comparison below 2.49 also requires the specified strip and regularity. For an unshifted field list with $\alpha\le0$, $\alpha/\beta\ge-9/31$; on a *strictly calibrated* cosine $6Ch^2<3$ then forces $1-\beta h^2>21/52$. Calibration is not just $F>0$.

A useful extra **analytical** exclusion for the joint test: on these regular closed strips with $\beta>0$, $\beta S_X\le A/2$. At a maximum of $X$ with $H\ne0$ we have $Y=0$; at $H=0$, $\ddot X=2\dot H(\dot H-X)\le0$ implies $\dot H\ge0$, hence $3X+Y\ge2X$. For an escaping maximizing sequence use the penalized maxima of §4; $H^2\to S_X>0$, $\dot X\to0$ give $Y\to0$. Thus for $\chi>2$, $\alpha<0$, $C\Xi\le6A(1-2/\chi)$. In particular $A\le9/11$ alone suffices for strict calibration when $2<\chi<36/7$, hence no simultaneous small-and-slow negative line there under global residual NEC. This is not a sharp threshold, a statement for irregular ends, or part of a receipt. At the strict boundary this estimate alone is insufficient.

In flat space the spatial Ricci ceiling on all of $\mathbb R$ gives $3|\beta|H^2\le A$ by Riccati comparison, so $F\ge1-A$; the overlap at $9/11$ is real. The $144/73$ lower result, $189/95$ failure of a multiplier family and $8/3$ upper example are different statements. For the half-plane the end proof needs $\int|\dot H|dt/a<\infty$ and both affine tails to force $Hx\to0$, not just (5). The weighted double integral coefficient is $9\int_y^\infty(t-y)(t+L_0)^{-5}dt=3(y+L_0)^{-3}/4$; $x\dot x^2=4\dot z_0^2/9$ gives $1/3$ as claimed. The contradiction uses the positive linear term of order $L_0^{-3}$ against errors of order $L_0^{-4}$ after absorption, for either sign of $\alpha$. This is not a replacement for global NEC; the unbounded nonintegrable corner is distinct.

## 3. Primary texts opened (numbers as in the draft)

- [1. Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Thm 1.6(i) and next paragraph p. 4, (4.5), Lemma 4.2(2) at (4.7), proof p. 20 before (5.4). The printed finite-$5>4$ condition omits weighted completeness but the proof invokes it. With $\psi=-\log f$, the conformal affine parameter uses $\int f\,d\ell$, not implied by mere positivity. No inference that the theorem is false. [2. Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), pp. 14–15 (25)–(27), use the horizon entropy expansion, matter NEC and positive action derivative. Here in smooth full flat space $\beta=0$, global $f>0,N\ge0$ and one complete geodesic in both directions give common affine tails and straight achronal lines. $\mathrm{Ric}^5_\psi(l,l)=D_{ll}/f$; at nonzero $\beta$ one must add $2\beta X R_{ll}/f$. Directly $Z_f'=-N/(a^2f)-\theta^2/2-v_f^2\le-Z_f^2/3$ since $3(\theta^2/2+v_f^2)-Z_f^2=(\theta-2v_f)^2/2$. Reciprocal comparison on the complete affine line forces zero and then $H=0$. This avoids the disputed step and does **not** prove I from (3).
- [3. Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), (2.6), Thm 1 (3.4)–(3.5): complete flat/open spatial slices, null completeness both ways, total Einstein integral with boundary term, joint lower limit versus independent-endpoint limit when it exists. [4. Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4), §VI Thm 1 p. 11: smooth Bianchi I with one two-sided complete generator, geometric convergence on it **and** some $h$-unit direction in $\ker p$ at each time. Flat isotropy supplies both geometric signs after I, not from a residual inequality alone.
- [5. Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094v3), §5.2 Fig. 6, square versus tall conformal diagrams; [6. Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021v2), Cor. 1 p. 11: compact Cauchy slice, global hyperbolicity, null completeness, geometric convergence and null genericity, absent in de Sitter. [7. Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131v1), Thm 1.2 p. 3: four-dimensional globally hyperbolic asymptotically de Sitter vacuum with positive cosmological constant, line joining conformal infinities; **open subset** containing a Cauchy surface. [8. Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1), Thm 1 p. 6: geodesically complete connected zero-null-curvature base, bounded $C^2$ log rescaling and rescaled geometric NCC; applicable on the full de Sitter strip with bounded $\log(\cos\eta/v)$, not the short-strip calibration.
- [9. Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2), (4) and following paragraph: normal sign, curvature and scalar potential reversal in Einstein–scalar theory. [10. Pujolàs](https://arxiv.org/pdf/0809.0005v2), (10), (21)–(22), (24)–(25), n. 6: AdS slicing, interval-dependent Casimir term and absence of the finite curvature-square addition. [11. Nakayama](https://arxiv.org/pdf/1211.4628v1), p. 4 counterterm paragraph and (16)–(18): flat-sliced spatial monotonicity with the derivative anomaly removed. These establish precedents, not a quantum realization of this mirror or an error in (15).
- [12. Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), (3.2)–(3.9) and after: traceless contribution, $-a_E E_4+d\Box R$ in conformal flatness, Majorana counts, adjustable $d$. [13. Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4), (2.6)–(2.9), (2.13)–(2.16) and **after**: Dirac counts, vector $-18$ vs $+12$, finite term and Euclidean radiation constant (vacuum $C=\alpha_{\rm HHR}/2$ in their convention, not a universal zero). [14. Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), (2.13a,b), (3.2a–d), (4.1)–(4.3): same first tensor, opposite third with plus sign, $+12$ coefficient; M1 substitutes classical derivatives. Their massive-field treatment is not this conserved local law.
- [15. Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), after (2.9), (2.10)–(2.13), §3.1 (3.6)–(3.11): perturbative branch, radiation and $\Lambda$, (3.8) expressly divides by nonzero $\dot a$. S11b.1 remains open: (3.12)–(3.13) give $2\dot a_0\dot a_1=-a_1/(2a_0^3)-\tilde\alpha_3/a_0^6$, opposite last sign to printed (3.14); [journal comparison](https://doi.org/10.1103/PhysRevD.47.1339) inaccessible from APS. Do not import a numerical correction. [16. Graham–Olum](https://arxiv.org/pdf/0705.3193v2), Condition 1 and following discussion pp. 2–3: conjecture about self-consistent complete achronal ANEC well below Planck curvature. [17. Santos et al.](https://arxiv.org/pdf/0708.0411v2), (6)–(8), (15a): metric Jordan-frame Hessian, positive derivative and separate inequality, opposite displayed flat $R$; not an implication from (3).
- **Newly accessible for §5.4 line 391.** I read the author-hosted images of [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 end §V and §VI (perturbative constraints for genuinely small corrections, not a universal state-selection rule), and [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954–55 (1)–(10), pp. 1957–58 (30)–(38). Add these comparisons. At the level of his Friedmann (9), $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$ here: his derivative bracket is $2H\dot U-YU$, the last square $X^2$. His unperturbed closed branch (10) at zero $\Lambda$ has $h^2=1/\beta$; the **perturbatively expandable**, matterless reduction (32)–(38) instead gives $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ through first order, no such branch at zero $\Lambda$. The reconstructed, profile-dependent scalar does not meet that matter hypothesis. At fixed nonzero $u_*$, $\sigma^2=u_*/|\alpha|$ diverges in a small-coefficient limit; these rows do not exhibit a regular small correction to a fixed classical history.
- **Unchecked, S11a:** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [erratum](https://doi.org/10.1103/PhysRevD.28.2695.2), [II](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X). APS main texts returned 401, harvest gave no readable equations, erratum scan did not extract, publisher PDF route for Starobinsky returned HTML. No priority inference from abstracts or these gaps.

## 4. Evidence boundary

I compared the [untruncated public tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/224102343a2c39b59572ab8c65d300fd08bbb081?recursive=1) at `224102343a2c39b59572ab8c65d300fd08bbb081` with **both** local trees, recomputing the blob identifiers of all 99 matching files in these eight projects and the input SHA-256 maps in the exported receipts. Checked each Challenge/Main digest against the accepted exit-zero entries and the presence of the root propositions in Main. Fingerprints below are SHA-256 prefixes; full hashes for the main and widened records follow.

| Export under [proofs](../proofs/) | Challenge / Main | Plain / paranoid |
|---|---|---|
| anec-frw-rigidity-kernels | 7073ea57295c / 163415add80a | 150 / 152 |
| anec-small-curvature | 3d5bbc73cff9 / f66adb512774 | 79 / 91 |
| anec-effective-coupling | 1407629e2791 / c8a4109196d2 | 57 / 58,60 |
| anec-m2-gh-6 | 33f2db47a6c6 / 42e3159deaa4 | 146 / 148 |
| anec-m2-gh-7 | 2df5523797ad / d695ff73807c | 160 / 167 |
| anec-effective-coupling-wide | 27848f7b387b / 8afe4e9689c0 | 120 / 121 |
| anec-effective-coupling-static-wide | 94eebbe78717 / b9125fd73d71 | 123 / 128 |
| anec-effective-coupling-wide2 | 0af3d1e8e98b / 4f6b9ac3bd18 | 155 / 161 |

- A09b [Challenge](../proofs/anec-frw-rigidity-kernels/Challenge.lean) and fence `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`, [Main](../proofs/anec-frw-rigidity-kernels/src/Main.lean) `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. Definitions 10–29, independent quantifiers 39–47, 48–61: no tensor, state, integrability, geodesic or endpoint assumption. Main 73/428/478/578. Existing read-only status: intact challenge; 2026-12-12 UTC creation 06:13:09 → proved 187 06:13:37 → finishes 06:14:28 and 06:16:59. Both tails warn about the manifest. Public path histories through the pin start [target](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) and [solution](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) **together** at 09:11:40, not a public challenge-first proof history.
- A03f [Challenge](../proofs/anec-effective-coupling-wide2/Challenge.lean) `0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11`, [Main](../proofs/anec-effective-coupling-wide2/src/Main.lean) `4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86`. Existing status: intact, created 00:06:20, sole attempt 177 **failed** 04:00:48; 155 and 161 finished 07:11:09 and 09:29:39. The 603-line split Main at 285/352/425/492 and 27 lemma files are not a recovered successful submission trail. The challenge's definitions 48–64, 103–134, 158–237, 246–262 require the exact tensor signs, real affine domain with nonzero null velocity, absolutely continuous a.e.-timelike competition, integrable **total** contraction, full component equation, smooth conserved split, one smooth positive conformal pullback and pointwise Schouten decomposition. The five negative clauses concern WEC/NEC on the closed chart and NEC on the reversed wall, not DEC, SEC, global extensions, new numerical floors or a state. Same distinction for the original separate roots at 274–278 and 273–276. A08a targets 291–305 and 277–285 impose law and equation but not achronality/integrability in the staticity clauses. A07d/j 49–72 and 62–95 are strip statements, not geodesic theorems.
- Lean `v4.35.0`, both implicit options false, identical nine manifest package arrays, Mathlib input tag `v4.35.0` versus requested and resolved `56a005855ea17e0b0958f73ec801ae140b0a1679`. A09b [manifest](../proofs/anec-frw-rigidity-kernels/lake-manifest.json) SHA-256 `8c1a327b2c9e481ba0f12d6b11e79a7aa10194e6f454ffe7adfed56c6610aed3`, [comparator](../proofs/anec-frw-rigidity-kernels/comparator.json) `23d57e9e96167206f0a2ce756c89ae8e5b25509e99929775ed6ffbd1223f84f4`: Challenge → Main, `FRWRigid.frw_rigidity_kernels`, nanoda enabled, `propext`, `Classical.choice`, `Quot.sound` only. Reports list nanoda and lean-default, adding leanchecker-paranoid, lean4lean, con-leche, con-ron in paranoid mode. [Replay instructions](../proofs.md) are not a replay. Public source bytes and summaries exist; complete ordered pre-backfill history, historical package/checker builds, raw logs and missing submission evidence are internal-only or missing, **not publicly replayable as history**. Do not re-resolve and call it the same run. No proof job run.

## 5. Request ledger for this digest

| Request | Disposition |
|---|---|
| R19a, a.1 | Addressed. I requires signs only at $Y>0$; II has independent global $N_0\ge0$ and $\beta+9\alpha\le0$. Earlier objection material: at $H=-t^3$ the two derivatives of $\Omega$ at 0 and 1 are $12,-252e^{3/4}$. The signs are sufficient, not necessary; (5) does not assert $Q$ decreases ($H=-1,x=e^t,\alpha=\beta=0$). |
| R19b, M1, P1 | Addressed by full hypotheses and direct proof, §3 above. The external printed/proof tension remains, not used. |
| R19c | Addressed for numbered geometric comparisons [3]–[11]; no priority claim. |
| R19d | Adopted and checked for original rows; use the distinct $>5$ for the widening. |
| R19e, R1 | Partial, §4 above. Public archive not a historical replay; preserve warning and missing A03f trail. |
| R19f, R8 | Open; human QFT-on-curved-spacetime review mandatory. |
| M2, P2 | Numerical tests pass for both sets. Correct the action normalization and abstract scope, V3-P1/P3. |
| P3 | Five scalar realizations and wall potential reversal pass for the stated split; fix the independent general WEC row and specify state sensitivity, V3-P2/P4. |
| M3, P4 | Addressed; distinct boundary/horizon, achronality, extension and global-hyperbolicity tests. |
| R2, R3, R4 | R2 partial per V3-P1/P3. Joint slow/small and cut tests performed for R19; R3–4's A02-specific construction is not imported. |
| R5, R6 | R5 partial only for general-row issue. R6 analogue passes for all five round extensions; not an A01 chart upgrade. |
| R7, R9 | Comparison synthesis useful, no propulsion inference. Integrate revisions in the existing broader synthesis rather than duplicate; its three-row discussion is not a review of the widening. |
| S01a–d | A01 comparison only. a: no adoption of 18 as attained maximum; b: no transfer of sphere or throat completeness; c: no published-error allegation; d: signed null comparison checked above. |
| S02a–d, d.1 | Separate non-FRW cut. a: extension failure, proper image vs map and width not proved here; b: unshifted conformal scalar has equal positive entries, not a massive-field derivation; c: no optimization over pulses; d/d.1: no boundary theorem at $3/4$ or beyond this ansatz. |
| S03a–e, e.1 | a: floors/maxima and half-unit failure checked; b: density, DEC and mirror SEC checked; c: both prescriptions, V3-P1 required; d: rank-one and eigenvalue distinction checked, mirror justified by the sign correspondence and separate domain test, prefer appendix in synthesis; e/e.1: $q$ minima checked, not the original search or sharp cleared-polynomial minima. Keep those separate from fluid bounds. |
| S04a–d | A04 comparison limited to tuned negative-coefficient ODE. a: no separate bounce-scale/completeness upgrade; b: not arbitrary-$\Lambda$ A15; c: neither open-data analysis nor stability imported; d: heading and R13 matters belong to that draft. |
| S05a–d | P05 outside the law and kept separate: no CAS/replay sign-off, stationary trace or angular corollary, signed $R^2$ extension, or density/axis/mode claim inferred here. |
| S08a–e | a: two-sided and overlap correct, retire “ray”; b: separate formal, analytical, method-only and witness thresholds; no optimum inferred; c: retain end/strip restrictions; d: A02 drops homogeneity, A03 drops flatness; e: numbered references present. |
| S10a–e | a: shared reduction and map with sibling pointers, not proof of all five arguments; b: numerical dictionary needs V3-P1 and widening scope; c: conditional mathematical physics, not a pipeline or warp result; d: keep chart vs extension and amplitude vs derivative labels; e: key/bar repaired, minor notation and reference edits per V3-P3. |
| S11a, b, b.1 | a unchecked; b improve with both Simon originals now located, [13–15,17] checked above; b.1 disputed preprint sign not used, journal comparison open. |
| S12a–c | a: this is the physics role with an independent calculation; require distinct matched correctness review. b: reductions below and local ordering above, public chronology incomplete. c: scoped dispositions, no inherited verdict or human sign-off. |

## 6. Independent runnable calculation

Executed in isolated JavaScript eval, no manuscript or project code executed. Equivalent command: `bun -` with both blocks in sequence on stdin (standard JavaScript, no packages). These are analytical checks, **not Lean certificates**. In the first block, after clearing constants the expressions are polynomials of degree at most two separately in $X,Y$, at most one separately in $H,\dot U,\ddot U$, affine in the coefficients. Thus the interpolation grid checks the two mixed entries identically given the connection computation above.

```js
for(const s of [-1,1])for(const X of [-1,0,2])for(const Y of [-1,0,2])
for(const H of [0,1])for(const d of [0,1])for(const j of [0,1])
for(const [a,b] of [[0,0],[1,0],[0,1]]) {
 const U=Y+2*X, R=-6*s*U, normal=-3*s*(X+Y), tangent=-s*(3*X+Y);
 const rho=3*X-3*b*X*X+a*(3*Y*U-6*H*d), N=-2*Y*(1-2*a*U-2*b*X)+2*a*(j-H*d);
 for(const [r,m,target] of [[normal,-6*j,s*rho],[tangent,-6*H*d,s*(rho-N)]]){
  const h1=2*m+12*(j+3*H*d)+R*R/2-2*R*r;
  const h3=r*r-2*R*r/3-(normal**2+3*tangent**2)/2+R*R/4;
  if(6*r-3*R-s*(a*h1+6*b*h3)!==6*target)throw Error('tensor');
 }
}
console.log('both normals pass');
```

The second block works in $w=\tanh(\sigma t)$, $g=Kq(w^2)$, $D=(1-w^2)d/dw$ with the denominator power increasing by one. In profile units $H$ has denominator $g$, $X,Y,U$ have $g^2$, $F$ has $Sg^2$, density, trace and **three times** the null coefficient have $Sg^4$; $S=200000$ so even the half-integer input is exact. I check conservation as an identity and divide the null polynomial by $1-w^2$ exactly. For each even polynomial, work in $\xi=w^2$, substitute $\xi=[i+(i+1)t]/[8(1+t)]$, clear the positive denominator and require nonnegative coefficients for $t\ge0$ on all eight intervals. Point tests use rational Horner signs. All tested endpoint inequalities extend by affine dependence on **paired** couplings, including the squared derivative comparison. Negative $q_\xi$ up to non-strict inequality suffices for its minimum. Output per row: $K$, $q(1)$, unreduced $L/\pi$, and the two floors of $10^6$ times the bounce allowance for $\gamma_r$ in V3-P4.

```js
'use strict';
const ok = x => {if(!x) throw Error('failed bound')};
const add=(...ps)=>ps.reduce((v,p)=>{p.forEach((x,i)=>v[i]=(v[i]||0n)+x);return v},[]);
const sc=(p,a)=>p.map(x=>x*BigInt(a));
const mul=(p,q)=>{let r=Array(p.length+q.length-1).fill(0n);p.forEach((x,i)=>q.forEach((y,j)=>r[i+j]+=x*y));return r};
const diff=p=>p.slice(1).map((x,i)=>x*BigInt(i+1));
const even=p=>{ok(p.every((x,i)=>i%2===0||!x));return p.filter((_,i)=>!(i%2))};
function nonneg(p){let a=even(p);while(a.length>1&&!a.at(-1))a.pop();
 for(let i=0n;i<8n;i++){
  let h=[0n],d=[1n];
  for(let j=a.length-1;j>=0;j--){h=add(mul(h,[i,i+1n]),sc(d,a[j]));d=mul(d,[8n,8n])}
  ok(h.every(c=>c>=0n));
 }
}
function val(p,a,b){let z=0n,d=1n;for(let j=p.length-1;j>=0;j--){z=z*a+p[j]*d;d*=b}return z}
const rows=[
 [680,[-820,485,-446,289,-129],[[2631,26310],[1813,25382]]],
 [760,[-558,223,-195,109,-57],[[2229,31206],[1517,30340]]],
 [821,[-388,101,-88,38,-24],[[1759,35180],[1238,34664]]],
 [616,[-1080,868,-980,1035,-1008,669,-235],[[3282,22974],[2609,22176.5]]],
 [615,[-1069,817,-890,898,-850,550,-194],[[2674,22729],[2212,22120]]]];
for(const [K,c,ends] of rows){
 const wide=c.length===7, q=[1000,...c].flatMap(n=>[BigInt(n),0n]).slice(0,-1), e=[1n,0n,-1n];
 const g=sc(q,K), g2=mul(g,g),g4=mul(g2,g2),gp=diff(g);
 const D=(p,n)=>mul(e,add(mul(g,diff(p)),sc(mul(p,gp),-n)));
 const H=add(mul([0n,1n],g),sc(mul(e,gp),-1)),B=mul(e,mul(mul(q,q),mul(q,q)));
 const X=add(mul(H,H),B),Y=add(D(H,1),sc(B,-1)),U=add(Y,sc(X,2));
 const dU=D(U,2),HU=mul(H,dU),ddU=D(dU,3),dY=D(Y,2),ddY=D(dY,3);
 const ln=sc(add(X,Y),3),lt=add(sc(X,3),Y),m=Y[0],l=g2[0],S=200000n;
 ok(m>0n);[add(q,[-100n]),add([1001n],sc(q,-1)),sc(diff(q).slice(1),-1),
 add(sc(g2,m),sc(Y,l)),add(sc(g2,m),sc(Y,-l)),U,ln,lt].forEach(nonneg);
 let avg=0n,bino=1n,pow=1n;even(q).forEach((x,j)=>{if(j){bino=bino*BigInt(4*j-2)/BigInt(j);pow*=4n}avg=avg*4n+bino*x});ok(avg<BigInt(K)*pow);
 let out=[];
 for(let [a,b] of ends){let u=BigInt(2*a),v=BigInt(2*b);
  const F=add(sc(g2,S),sc(U,2n*u),sc(X,-2n*v));
  const rho=add(sc(mul(X,g2),3n*S),sc(mul(X,X),-3n*v),sc(mul(Y,U),-3n*u),sc(HU,6n*u));
  const tr=add(sc(mul(U,g2),-6n*S),sc(add(ddU,sc(HU,3)),-6n*u),sc(mul(X,add(X,Y)),12n*v));
  const N=add(tr,sc(rho,4)); // 3 N
  ok(add(D(rho,4),mul(H,N)).every(x=>!x));
  const ne=[];N.forEach((x,i)=>ne.push(x+(ne[i-2]||0n)));ok(!ne.pop()&&!ne.pop());
  const cap=wide?23n:21n;
  [add(F,sc(g2,wide?-2000:-1300)), add(sc(g2,(wide?13n:12n)*S),sc(X,-20n*v)),
   add(sc(g2,(wide?120n:77n)*S),sc(U,-600n*u)),... [ln,lt].map(w=>add(sc(g2,cap*S),sc(w,-10n*v))),
   add(sc(ne,1000000),sc(g4,-3n*S)),add(sc(rho,10),sc(g4,-19n*S)),add(sc(rho,6),sc(N,-1),sc(g4,-9n*S))].forEach(nonneg);
  ok(val(even(add(sc(F,100),sc(g2,-(wide?9n:4n)*S))),27n,100n)<0n);
  ok(val(even(add(sc(X,200n*v),sc(g2,-(wide?122n:106n)*S))),27n,100n)>0n);
  ok(10n*v*ln[0]>(wide?20n:18n)*S*l && 60n*(v-2n*u)*X[0]>(wide?25n:27n)*S*l && 2n*v*X[0]>S*l);
  const j=add(sc(mul(dY,dY),10000n*u*l*l),sc(mul(g2,g4),-S*(wide?30n:24n)**2n*m*m));
  ok(val(even(j),4n,25n)>0n && -100n*u*ddY[0]>(wide?37n:15n)*S*m*l);
  out.push(Number(1000000n*N[0]*BigInt(K)**4n/(4n*S*g4[0]*1000n**4n)));
 }
 console.log(K,String(even(q).reduce((a,b)=>a+b)),String(avg)+'/'+String(BigInt(K)*pow),...out);
}
```

Observed:

```text
both normals pass
680 379 696092/696320 1262 1292
760 522 777692/778240 4357 2145
821 639 840560/840704 3610 2078
616 269 10090680/10092544 839 804
615 262 10052432/10076160 1266 1331
```
