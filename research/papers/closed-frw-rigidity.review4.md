# A07d v3 · independent agent review — mathematical correctness

<!-- review: correctness 6d64882e35691862b11a75adb4efcab3ea05eb1eed143bfe08a6930b365c44be -->

**Verdict: revise; HOLD submission.** The three scalar conclusions withstand attack. I find two false statements about the polynomial example, not counterexamples to the theorem. The state and historical-replay questions remain distinct from scalar correctness. This is an agent calculation and source review, not peer review, a Lean run, or approval by implication. Require a separate physical-relevance review and calculation on these bytes and independent human review by a QFT-on-curved-spacetime specialist before submission.

## 1. Revision and findings

I computed SHA-256 of the [v3 draft](closed-frw-rigidity.md) (40,209 bytes): `6d64882e35691862b11a75adb4efcab3ea05eb1eed143bfe08a6930b365c44be`. I read [report 1](closed-frw-rigidity.review.md) `ea1aff1f01c0790e439e6f6831b90be22cfaf52f9eefa7f037eb5a3ca9df0021`, [2](closed-frw-rigidity.review2.md) `4741c07948f23c78d2e0a7adafe28f1f2459e1bda0f47e774f2be17fdd45fca1`, [3](closed-frw-rigidity.review3.md) `d4d68bfae0ad02bb969d132cb481a71bf3b9b98cfdc6fb5662a5a5b8ae93815e`; all concern **v1**. [Register](../../DISCOVERIES.md) request snapshot `774773b2aa023b71eda36f10e10148121d881c4781c79eea576ac00d5a3436d3` (changed during review; later S11 lookup `61456b4afc9e4e0355bed193a4c4cf7fa7ec03b7b532ba68b4daedf6c2065d3e`). Public v1/v2 and proof revisions below.

- **R16v3M1 — wrong divergence sign, §5 last paragraph, line 295.** The leading terms of $X,Y$ are $+\eta^8,-\eta^8$. Thus $R=6(2u^2+v^2-vz)\sim\mathbf{+}6\eta^8$, not negative. Divergence in magnitude still proves the stated obstruction to a connected same-dimensional $C^2$ extension. Do not infer completeness from it.
- **R16v3M2 — false extremum disclaimer, §5 line 287.** All six tabulated center components are strict extrema on this cut. In order $(\rho_G,P_G,\rho_Q,P_Q,\rho_D,P_D)$ the coefficients of $x=\eta^2$ are $(6,18,84,-348,-78,366)$. After subtracting the constant and dividing by $x$, the tails have absolute values below $0.22$ on $0<x\le10^{-4}$ (calculation below). So four minima and two maxima, not merely sample values known *not* to be extrema. Say that the table reports values at zero and the sign tests use uniform estimates, without denying extremality.
- **R16v3M3 — qualify the mode claim, §6 [13].** For $\beta=0$, $-R-\alpha\Box R=\mathrm{tr}\,D$. The mass parameter $-1/\alpha$ belongs to the homogeneous trace operator with the trace source fixed (e.g. vacuum, linearized at constant curvature). With an arbitrary residual this is an identity, not an autonomous mode equation. In particular a constitutive law changing the trace with $R$ changes the linearized equation. The no-stability caveat is appropriate but does not specify the source.
- **R16v3M4 — notation at the comparison boundary, §§1–3.** The table and (1) specialize $X,Y,N$ to $k=1$; the map uses $F,N,A,Y$ at other $k$. Give the explicit comparison substitutions $X=H^2+k/a^2$, $Y=\dot H-k/a^2$, $U=Y+2X$, $N=-2FY+2\alpha(\ddot U-H\dot U)$ before the map, reserving the tangent calibration for $k=1$. Say “two-sided complete null geodesic” rather than potentially one-ended “complete ray” in the flat row. The distinction matters: one infinite tail alone is not the exported premise. Also delimit the nonempty, admitted positive-cosine scope in the paragraph deriving $\alpha/\beta$ in §4; $\Delta\alpha=0$ alone does not imply a bound on arbitrary $h$ and the empty list gives $0/0$. The abstract already gives the intended restriction.

## 2. Proof and reduction attacks

**Scalar quantifiers and sharpness.** Only the first conjunct uses the strip, four real functions, interior jets through differentiability of $j$, $\alpha\le0$, both pointwise tests on **all** of $I$, and the two one-sided limits. No positive profile, endpoint jet or continuity of $j'$ is used. In $Q'-XY$ the $z$ terms cancel; multiplying the remainder by $-3$ gives $(u+vT)^2(u^2-2uvT+3v^2T^2+6v^2)$. Together with $(vW)'=W^2-Y$ this yields (2), including $-4\alpha Y^2$. Compact-subinterval MVT and the limits trap $B$ between zero and zero. Strictness pointwise is enough; $W'=z+v+TW$ then deals with $\alpha=0$ and zeros of $v$. Division is by positive cosine. Each interior-end implication uses its **own** additional zero limit. For the independent cosine conjunct $r$ vanishes as a function on the whole real line, so $N=0$ everywhere; $B=0$ is asserted only away from poles. The third conjunct is a sign test on arbitrary real triples. Negative and zero amplitudes are allowed; positive examples exist for every admissible coefficient pair by taking $h$ small. Equality $Ch^2=1/2$ does not pass the strict test.

The weak variant works by hand: on a nonzero-$W$ open patch, $\alpha r=0$ follows from either $\alpha=0$ or **identical** vanishing of $Y$ there. Shrink to $vT\ne0$ and compare the two quadratics from $B=0$ and $C\Xi=3$: $uvT=2v^2T^2+3v^2$. This forces $v=c_0\sin^3\eta/\cos^2\eta$, giving nonconstant $3c_0^2T^4(T^2+3)$. No upgrade to the registered statement. Conversely the $v=1$ examples have exactly $B=2T$ and $B=T(1-T^2)/2$ respectively: the first lacks the right limit (reflection loses the left), the second has both but violates even the weak bracket. Neither has regular zero-profile ends.

**Metric reduction.** Independently, in a spatial normal frame the time–space connection terms give $R_{titj}=-(\dot H+H^2)g_{ij}$; the intrinsic round curvature plus the extrinsic term gives $R_{ijkl}=X(g_{ik}g_{jl}-g_{il}g_{jk})$. Contraction gives mixed eigenvalues $E=3(X+Y)$ and $L=3X+Y$ (triple). For a time scalar $R$, the mixed Hessian entries are $-\ddot R,-H\dot R$; its trace is $-\ddot R-3H\dot R$. The difference of spatial and temporal mixed entries is the null contraction divided by $(l^t)^2$. Thus $H^{(3)}_{ll}/(l^t)^2=(L-E)(L+E-2R/3)=4XY$ and $H^{(1)}_{ll}/(l^t)^2=2(\ddot R-H\dot R+2RY)$. The covariant time components are $-3X^2,18YU-6H\dot R$ respectively. With the **plus** coefficients $\alpha/6,\beta$ in $D$ this reproduces (4). Since $\partial_t=v\partial_\eta$ and $\dot X=2HY$, $r=v\dot U$ and $r'=\ddot U-H\dot U$; $\dot\rho_D=-3HN$ even at a turn. The supplied coordinate recipe includes off-diagonal tests, all spatial contractions and the chain rule. I inspected, did not execute, that code. My independent executable check below starts at the mixed Ricci/Hessian reduction for the nonconstant witness, not at a checker-certified metric.

**End and amplitude estimates.** Bounded $H$ gives $v=O(d)$ at a zero end, hence $vT=O(1)$ even at a pole. This kills $vW,Q$ and $v^2W^2T$; bounded $Y,\dot Y$ kill $v\dot U$. The cosmic and null tails both diverge. Conversely finite $S_X$ gives endpoint limits by Lipschitz continuity; infinite affine tails exclude positive limits, not unbounded $\dot Y$. For $m>\sqrt{S_X}$ the arcsine is 1-Lipschitz. Comparing with the end on the side of the sign of $\eta$ gives (5); $|vT|,|u|\le\sqrt{S_X-v^2}$ gives the factor six, sharp for cosine, **not** a pointwise $6X$ bound. As an algebraic check, $u=0$, $vT\ne0$ gives $\Xi>6X$. The Ricci estimate uses $2X=L-E/3$ and $C\le2\beta$, hence $C\Xi\le8c_1$ for the stated signs.

**A07d.2 and A07j, as written.** At an attained maximum $H=0$ gives $0\ge\ddot X/2=\dot H(\dot H-X)$, so $L\ge2X$. Otherwise $Y=0$. The penalized maximizers exist since $X$ is bounded on the complete time axis, approach its supremum by comparison with each fixed time, and escape compact sets if not attained. There $H^2\to S_X>0$, $Y\to0$ and $\limsup H\dot U\le0$ by the displayed second-derivative test. This proves $2\beta S_X\le A$ and the strict range below $36/7$, weak at equality. No derivative estimate comes from that maximum argument.

For the shift, $vW'=vTW-Y$ gives the cross term $-8bs vWTY$ upon differentiation; completing the square produces (6). Test one completes a square in $vT$ with positive coefficient $d_s$. Test two is expanded in §6 below. With WEC, $H=0$ gives $\rho_D\le3X[1-(\beta-b)X]$; at $H\ne0$ maxima or escaping maxima the bound improves to $3S_X(1-\beta S_X)$ in upper limit. The rational endpoint calculations below agree; convexity follows from quadratic-over-positive-affine convexity. The join is $\chi=41/16$; $2C-b/2=b(4\chi-17/2)<\beta$ precisely below $17/6$. The necessary lower bound at larger ratios concerns $bS_X$, not the smaller normalized-profile supremum. The printed **sufficient** ranges are valid. No sampled scan or optimality is needed. See §6 for a separate, stronger hand observation, not part of the verdict on v3.

## 3. Domain, energy and scale tests

- On the round sphere, each interior arc has $\Delta\eta<\pi$ and realizes distance. A timelike competitor cannot travel that far. Above height $\pi$ longer arcs admit shortcuts; Cauchy slices still follow from the spatial speed bound and compactness. The cosine cuts have affine primitive $h^{-2}\tan\eta$ at the stated normalization. The symmetric cut has span $2/h^2$; the half cut has one infinite tail. Both extend smoothly as proper open subsets, not proper maps. Neither is a complete line. For the full cosine the conserved norm and $J$, lower bound on $a$ and compact space give continuation of **all** affine geodesics. The first-exit geodesic argument excludes connected $C^2$ extensions. Only then is the vanishing integral a two-ended complete achronal saturation. This is spacetime reasoning, not chart certification.
- For $K=0$ on every positive cosine each tensor is $-d g$ with $d=3h^2,3\beta h^4,3h^2(1-\beta h^2)$ for $G,T^Q,D$. NEC saturated; WEC and DEC iff $d\ge0$; SEC iff $d\le0$, including the zero tensor. A source-side cosmological constant realizes just this residual. In general, apart from the imposed residual NEC, signs are not supplied by the scalar hypotheses before applying rigidity, and an unspecified state is unknown. A traceless isotropic conserved addition gives $w=\pm K/a^4$, $\rho=d+w$, $P=-d+w/3$. The four tests in §4 follow from $\rho+P=4w/3$, $\rho-P=2d+2w/3$, $\rho+3P=2(w-d)$. Positive model $K$ makes residual NEC strictly fail on a cosine, and actual NEC would imply unshifted NEC, excluding such $K$ under the remaining hypotheses. The reverse inference for negative $K$ lacks that sign. Neither $F$ nor the diagnostics change.
- The full static extensions are complete and $C^2$-inextendible, but long arcs lose achronality. On the cuts and extensions all three tensors pass all four tests except $D$ fails SEC in the no-bracket case ($\rho+3P=-9/4$). In order, $A=0,3/4$, $\min F=1,1/4$, $f=1$, both variations zero. Both pass the chosen joint test, not both a half-unit floor. $R\ell_P^2=6(\ell_P/L_0)^2$. No static counterexample to the full premises.
- On the polynomial cut, $G,T^Q$ each fail NEC and therefore WEC, DEC and SEC. $D$ passes NEC and SEC, fails WEC and DEC. In the calculation below the absolute nonconstant coefficient sums weighted by $100^{-i}$ are below $0.0085,0.029,0.0079$ for $r',N,\rho_D$. Thus these are interval signs. $Y$ decreases in $x$; $\inf F=2.99760021998\ldots$ is a boundary infimum, not attained. $f>6.99$, $18\le A<18.01$. The bound $|Y'|\le24|\eta|$ follows by the alternating lower-order correction to $-24\eta$; $\ddot Y(0)=-24$ and the coefficient tail is below $0.023$. Thus $D_1\le0.24L/L_0$, $24\le D_2/(L/L_0)^2<24.1$; the coefficient lengths $L_0,\sqrt2L_0$ fail the joint test even when $L_0=10^3\ell_P$ makes Planck diagnostics small. The cut is achronal along null arcs and incomplete. On the all-$\eta$ natural extension, $N(1)=-1582$, so no tensor passes any of the four **globally**. $F\to-\infty$, $A=\infty$, the relative diagnostic is undefined, and both time integrals converge at each infinity. Compact slabs and corrected M1 imply $C^2$-inextendibility despite incompleteness. Long arcs are no longer achronal. This extension is not a tangent-strip solution.
- With $8\pi G_N$ absorbed and $G_N=\ell_P^2$, $\alpha,\beta,K$ have units of area. In units $\ell_P^2/(360\pi)$ the trace weights are $(1,3,-18)$ and $(1,11/2,62)$ for real scalars, Majorana fields and vectors. Dirac doubles the fermion entries. A full Lorentzian source $+\kappa I_2$ produces $+2\kappa H^{(1)}$, so $\Delta\alpha=-96\pi G_N\kappa$, half that coefficient for $\kappa=\alpha_0/2$ in terms of $\alpha_0$ (**A09b.4 corrected**). Vector $+12$ changes the first entry by $+30$, not the second. A scalar alone is outside the negative-sign premise. On admitted nonempty unshifted positive cosines $C\ge26\beta/31$ and $Ch^2<1/2$ imply $\rho_D/\rho_G>21/52$. A zero residual needs $\beta h^2=1$, $\alpha/\beta<-3/8$, hence $A>9/2$ even though $R\ell_P^2=4320\pi/(n_s+11n_M/2+62n_v)$ can shrink. The trace-only large-rank threshold is $\alpha_{\rm HHR}<-3/16$.
- On every cosine $\min f=1-4\alpha h^2$, $\min F=1-Ch^2$, $A=h^2\max(12|\alpha|,3|\beta|)$, both variations zero by convention and all curvature derivatives zero. The unshifted vector at $h\ell_P=10^{-3}$ gives $A=1.9098593171\times10^{-7}$, $F=0.999999954022$, $f=1.00000006366$, $2\beta X=1.09640071908\times10^{-7}$, $R\ell_P^2=1.2\times10^{-5}$. At $10^{-2}$ multiply $A,F-1,f-1,2\beta X,R\ell_P^2$ by 100. Both pass simultaneously, exact constants before rounding, not sampled minima or truncation guarantees.

## 4. Primary texts and request dispositions

Numbers refer to the draft's §6. I opened the following primary locations, including image-only pages for [15–16].

1. **R16b resolved.** [1, Cor. 1](https://arxiv.org/pdf/gr-qc/0007021v2#page=11) needs compact Cauchy surface, global hyperbolicity, null completeness, geometric convergence and genericity. [2, §5.2 Fig. 6](https://arxiv.org/pdf/hep-th/0202094v3#page=16) contrasts square de Sitter with the taller focusing case. De Sitter fails genericity; $N\ge0$ is not geometric convergence.
2. **R16c resolved.** [3, Thm 4.1](https://arxiv.org/pdf/math/9909158v1#page=16) obtains a null hypersurface from completeness, convergence and a line. [4, Thms 1.2, 3.7, 4.1 and A–D](https://arxiv.org/pdf/gr-qc/0703131v1#page=13) need asymptotically de Sitter geometry, global hyperbolicity, a line between infinities, Einstein equations with positive $\Lambda$, vacuum or restricted matter. DEC, trace sign near infinity, null saturation forcing zero and (4.2) are substantive; residual vacuum energy left as matter fails C. Open subset containing a Cauchy surface, not global without more (maximal vacuum development in 3.7).
3. **R16d resolved.** [5, Thms 1–2](https://arxiv.org/pdf/2106.09037v1#page=8) use zero background null curvature and rescaled geometric convergence, bounded $C^2$ log factor on connected complete background, or just lower bound with both null-complete. On the full strip the factor is $\cos\eta/v$. [6, (2.5)–(2.6), (5.7)–(5.9)](https://arxiv.org/pdf/2605.18965v2#page=8) uses independent endpoints and total source; same closed saturation, negative flat contraction. No uniqueness or priority inference.
4. **R16P1/P2, R2, A09b.4 resolved for the prescribed law**, subject to M4. [7, (3.2), (3.4)–(3.9)](https://arxiv.org/pdf/0712.2786v3#page=10) separates the state term and gives Majorana weights, not a closed state. [8, (2.6)–(2.11), (2.16)–(2.19), (2.22), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) uses Dirac fields, scheme-dependent box term, Euclidean poles fixing their constant to $\alpha_{\rm HHR}/2$, then sphere continuation. [9, (2.5)–(2.15)](https://arxiv.org/pdf/1607.01699v5#page=12) uses flat conformal vacuum, half action, opposite third tensor; [11, (2.13), (4.1)–(4.5)](https://arxiv.org/pdf/2308.11040v1#page=9) gives the same first tensor, opposite third, $+12$, closed conformal vacuum plus radiation. [10, (27)–(33), (41)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7) treats transformed states and the scalar anomaly separately; an integrated Hessian removal is not a pointwise identity. [14, (6)–(9)](https://arxiv.org/pdf/2402.18785#page=5) adds a gauge-induced logarithm, not just free radiation.
5. **A13b conditional, not established.** [Belokogne–Folacci IV D–E, (129)–(130)](https://arxiv.org/pdf/1512.06326) gives the Maxwell limit, trace and conserved ambiguity. [Hollands (122), (300)–(301)](https://arxiv.org/pdf/0705.3340) specifies wavefront orientation, equations and local consistency. These do not by themselves prove a global transported invariant state, Ward subtraction for the proposed realization or the Dirac case. If the difference is invariant and traceless on full de Sitter it is zero; carrying zero to other profiles needs the transformation law. No import of the conditional cone result.
6. **S11b, S11b.2 substantially addressed; M3 remains.** [12, §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002v1#page=14) reduces radiation plus $\Lambda$ to first order, dividing by nonzero $\dot a$ at (3.8); the draft does neither. **S11b.1** remains open for journal comparison: the negative source in (3.12) expands with a minus, not the plus printed in (3.14); v3 does not use it. [13, (6)–(8), (15a)](https://arxiv.org/pdf/0708.0411v2#page=3) uses positive Lagrangian derivative, split tests and opposite flat scalar sign. Here $R-\alpha R^2/6$ gives $D_{ll}=fR_{ll}-\nabla^2f(l,l)$, not two separate signs. [15a, Simon 1990 p. 3730](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes small perturbations from quantum terms generally; [15b, 1991 p. 3313 (22)–(24)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6) is linearized flat space. [15c, 1992 pp. 1954, 1957–58 (6)–(9), (30)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2): the brackets in (9) are $2H\dot U-YU$ and $X^2$, giving the draft's $6(\alpha_S+\beta_S),-\gamma_S$ and the matterless perturbative $\widetilde\Lambda$ in (37). Read (38)'s cosh, not the printed cos in (31), against (30). No arbitrary residual or extra unrestricted branch there.
7. **S11a partial/hold.** [16, Starobinsky 1981 pp. 438–39 (1)–(4)](http://jetpletters.ru/ps/1520/article_23236.pdf) uses opposite signature, photon weights $62,-18$, reciprocal scales $1/\beta,-1/\alpha$, and nonlocal polarization. The earlier [1980 paper](https://doi.org/10.1016/0370-2693%2880%2990670-X) returned metadata, publisher PDF 403. Publisher PDFs for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615) returned 401. Their equations and Anderson erratum unchecked; no inference from abstracts.

**Other requests.** R16e/P3 and A07d.1/.2: resolved as analytical only (§2). R16f: abstract has strip, both limits, pointwise signs, automatic regime, cut and numerical scope. R3/R4/R6: analogous simultaneous, domain and sphere checks in §3, not closure of A02 or A01. R5/S10b,d: residual, unknowns and tensor tests distinguished; correct M1–M2. R7/S10a: retain this calculation under the flat-first synthesis; the full coefficient map including unrestricted, GH, WEC, explicit floor and both smallness columns belongs there. R9/S10c: conditional cosmology, not propulsion or a replay pipeline; P05 distinct. S10e: local table, numbered sources and coherent structure, M4 pending; no series-wide template approval. S10.1–10 map respectively to R3, S10a, R9, R1/S12b, S12/R8, R2, S10d, S10e, S11, S10c. S12a: correctness side only. R8/S12c: retain these findings, recheck revised bytes and obtain independent human specialist review.

**Post-intake A13b lead, not v3 evidence.** [Brunetti–Guido–Longo §1 (1.6)–(1.7), Prop. 1.10 and Cor. 2.2](https://arxiv.org/pdf/funct-an/9302008) assume local conformal covariance, a unitary implementation with an invariant cyclic vector and positive energy; they extend the given theory to the covering spacetime and obtain representation uniqueness in that setting. This is not verification of those hypotheses for the Maxwell field-strength or even Dirac net, or identification with the chosen Einstein-static Fock state and its renormalized stress. Keep $K=0$ conditional.

## 5. R1 / R16a / S12b — evidence and chronology

I compared the [public revision](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs) to the exported text, not a live workspace. Nine files apiece, including `src/Statements.lean`, receipts and checksum lists, match; the seven input digests per project and receipt bindings agree. SHA-256:

| Project | Challenge | Main | Receipts JSON |
|---|---|---|---|
| [A07d](../proofs/anec-m2-gh-6/) | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` | `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` | `25bea1a778e98130895fc6ef638ffaa1afe87b028f4171aa8ceadc987b4f579d` |
| [A07j](../proofs/anec-m2-gh-7/) | `2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8` | `d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22` | `bd868a67c69f3f89af50e88e433caafb15c10772412efe7d24467ab5b7cde055` |

- A07d definitions through 33, Challenge 49–72 vs Main 236–259, match, including `deriv rc`, `Ioo`, `𝓝[>] p`, `𝓝[<] q`; Main assembles three conjuncts. The short-height comment without an interior zero limit is not the proposition. A07j definitions through 48 and Challenge 62–95 vs Main from 246 match: shifted limits and positive bracket, cosine identities, zero shift, two sufficient algebraic tests. Challenge `sorry` marks the specification, not submitted proof. Neither checks geometry, tensor reduction, WEC bridge, amplitude ranges, weak variant or state. For map scope I also compared the exported [A08a coupling clause 4](../proofs/anec-effective-coupling/Challenge.lean#L277), [amplitude clauses 1–2](../proofs/anec-small-curvature/Challenge.lean#L291) and [A09b](../proofs/anec-frw-rigidity-kernels/Challenge.lean): flat static needs complete null geodesic and global residual sign; all-time positive-$\alpha$ uses $F>0,N\ge0$ only where $Y>0$, unlike the global flat monotonicity clause.
- Lean `v4.35.0`, both implicit flags false, Mathlib resolved `56a005855ea17e0b0958f73ec801ae140b0a1679` agrees with Lake and export HEAD despite `inputRev` tag `v4.35.0`. The [two](../proofs/anec-m2-gh-6/lake-manifest.json) [manifests](../proofs/anec-m2-gh-7/lake-manifest.json) pin identical eight transitive revisions (plausible, LeanSearchClient, importGraph, proofwidgets, aesop, Qq, batteries, Cli). Comparator `Challenge` vs `Main` targets `ClosedRigid.closed_rigid` / `ClosedRigid2.closed_rigid2`, nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. Run-file configs and matched sidecars reported; plain nanoda/lean-default, paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. **R16a resolved**: 1111/1180 explicitly segregated, not authenticated here.
- 12 Dec 2026 UTC: creation 05:51:29 → attempt 184 at 05:51:53 **per prior report only**. Recorded plain/paranoid accepted exit 0: A07d 146/148 finish 05:53:17/05:57:32, A07j 160/167 finish 07:14:03/07:54:35. Public path histories at the snapshot show [v1 and first report](https://github.com/benbromhead/alcubierre_metric/tree/6d93a11d64c2200623842ef7c4efa9b20094d338/research/papers) 06:17:31 (`4e1524e1be2763b73382406f0decedd0758e1c27c6bfd7ce13f094160efabeb7`), [reports 2–3](https://github.com/benbromhead/alcubierre_metric/tree/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers) 08:25:07, [both specifications and both solutions](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) backfilled 09:11:40, [v2](https://github.com/benbromhead/alcubierre_metric/blob/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/closed-frw-rigidity.md) 19:14:16 (`410906ff82525a26350dec7e8b19b077cc27db8bab2dba06b206f6235fec5406`). I hashed both historical drafts. This is not public challenge-first evidence or proof of public v3 availability.
- **R1/S12b partial, hold.** Public inputs and [isolated instructions](../proofs.md) are not independent clean replay. Historical logs, pre-backfill ordering, actual historical checker and dependency bytes remain internal-only or unavailable, not replayable as a historical run. No proof job, board authentication or manuscript-code execution here.

## 6. Separate ledger lead — not in v3, not a certificate

The lead proposed during review survives. For a regular positive strip let $M=\sqrt{S_X}>0$. Take $m\downarrow M$ in the **two-point** Lipschitz inequality for $\arcsin(v/m)$, extended by zero at both ends. No differentiation at $v=M$ is needed. If a global $X$ maximum has $H=0$, then $v=M$ there, at $\eta_0$ say. The limiting function reaches $\pi/2$, so both $\eta_0-p$ and $q-\eta_0$ are at least $\pi/2$. Necessarily $p=-\pi/2$, $q=\pi/2$, $\eta_0=0$. The peak supplies the lower bound $\pi/2-|\eta|$, the endpoints the identical upper bound. Thus **both halves** are the same cosine. Merely local maximum algebra would not give this.

Consequently on a **noncosine** all attained global maxima have $Y=0$, or the escaping sequence has $Y\to0$. Under regular residual WEC and $\beta>b>0$, §2 therefore gives $S_X\le1/\beta$ without any bounce count. The first shifted ranges then apply and the second excludes noncosines up to $17/6$. Even the endpoint works analytically: writing $S=S_X$,

$$
Q_{1/2}=1-(2C-b/2)S+\tfrac b2 v^2
 +(4C/3-3b/2)(S-v^2-v^2T^2)
 +(2C/3+b)(S-X)+(C/3+b)W^2.
$$

When $C\ge9b/8$ and $(2C-b/2)S\le1$, the positive $bv^2/2$ gives strict interior positivity. This is a hand use of the decomposition, **not** changing the exported strict sufficient test. Under regular NEC alone with $b,\beta>0$ a noncosine similarly requires $A\ge3\beta S_X$. Hence at $A\le9/11$, $C\Xi\le4A(1-2/\chi)$ for $\chi>2$ gives strict calibration below 24; in the second shifted range $(2C-b/2)S_X\le(4-17/(2\chi))3/11\le1$ through $\chi=51/2$, with the same endpoint argument. No claim for irregular ends, absent global NEC or unrestricted geometries. Independently review these deductions before transfer.

## 7. Attached independent calculation

Executed in isolated Python eval. Reproduce with `python3 -` and the block on stdin (standard library, assertions on). Coefficients in ascending powers of conformal time; $k=1$, $K=0$, $L_0=1$, $\alpha=-1$, $\beta=2$. The input is the mixed Ricci and Hessian geometry derived in §2. I compute the residual entries independently of the null formula, test conservation as a polynomial identity, enclose the remainders, and separately evaluate the shifted bracket endpoints. All decisions exact; floats for display only. This is not a Lean certificate.

```python
from fractions import Fraction as Fr
from itertools import zip_longest
class P(tuple):
 def __new__(cls,z):
  a=list(z) if isinstance(z,(list,tuple)) else [z]
  while a and a[-1]==0:a.pop()
  return tuple.__new__(cls,a)
 def __add__(a,b):return P([i+j for i,j in zip_longest(a,P(b),fillvalue=0)])
 __radd__=__add__
 def __mul__(a,b):
  b=P(b); c=[0]*(len(a)+len(b))
  for i,x in enumerate(a):
   for j,y in enumerate(b):c[i+j]+=x*y
  return P(c)
 __rmul__=__mul__
 def __neg__(a):return a*(-1)
 def __sub__(a,b):return a+(-b)
 def __rsub__(a,b):return (-a)+b
 def d(a):return P([i*x for i,x in enumerate(a) if i])
 def __call__(a,x):return sum(n*x**i for i,n in enumerate(a))
v=P([1,0,-1,0,1]); H=-v.d()
def dot(a):return v*a.d()
X=H*H+v*v; Y=dot(H)-v*v; U=2*X+Y
E=3*(dot(H)+H*H); L=dot(H)+3*H*H+2*v*v
R=E+3*L; Bx=-dot(dot(R))-3*H*dot(R)
def D(e,h):
 t=2*h-2*Bx+Fr(1,2)*R*R-2*R*e
 s=e*e-Fr(2,3)*R*e-Fr(1,2)*(E*E+3*L*L)+Fr(1,4)*R*R
 return e-Fr(1,2)*R-Fr(1,6)*t+2*s
rho=-D(E,-dot(dot(R))); p=D(L,-H*dot(R)); N=rho+p
rp=(v*dot(U)).d(); g=3*X; w=-2*Y-g
assert not (N+2*(1+2*Y)*Y+2*rp) and not (dot(rho)+3*H*N)
print('at 1:',Y(1),rp(1),N(1))
for a in [g,w,g-rho,w-p,rho,p]:
 assert not any(a[1::2]);c=a[::2]
 tail=sum(abs(q)*Fr(1,10000)**(i-1) for i,q in enumerate(c) if i>=2)
 assert tail<abs(c[1]);print(c[0],c[1],float(tail))
for c,s in [(Fr(0),Fr(9,20)),(Fr(49,50),Fr(9,20)),(Fr(49,50),Fr(1,2)),(Fr(9,8),Fr(1,2))]:
 print(2*c-2*s,c/3+(c/3+2*s)**2/(6*s-2*s*s-c))
for name,a in [('rp',rp),('N',N),('rho',rho)]:
 r=sum(abs(x)*Fr(1,100)**i for i,x in enumerate(a) if i);print(name,a(0),float(r),float(a(Fr(1,100))))
print('order and leading coefficients:',[(len(a)-1,a[-1]) for a in (X,Y,U,R)])
from math import pi
e=1e-6/(360*pi)
print('A,F,f,2betaX,CXi:',*(format(x,'.12g') for x in (216*e,1-52*e,1+72*e,124*e,312*e)))
```

Observed output (three diagnostic rows retained from a larger enclosure loop):

```text
at 1: -11 560 -1582
3 6 0.003900420003
-5 18 0.001700220001
15 84 0.035427846021616825
-43 -348 0.211033362831016
-12 -78 0.03932826601861683
38 366 0.209333142832016
-9/10 6/17
53/50 34817/23670
24/25 50773/34200
5/4 7/4
rp -16 0.008409002492370827 -16.008391002491628
N 26 0.02882486614088506 26.028775146139115
rho -12 0.007803932826601862 -12.007803927174601
order and leading coefficients: [(8, 1), (8, -1), (8, 1), (8, 6)]
A,F,f,2betaX,CXi: 1.9098593171e-07 0.999999954022 1.00000006366 1.09640071908e-07 2.75868568026e-07
```
