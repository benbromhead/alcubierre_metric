<!-- review: physics e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322 -->
# A02 / R11 · Independent physical-relevance assessment, revision 3

**Agent verdict: REVISE / HOLD for external submission. Not peer review.** Target: [small-curvature.md](small-curvature.md), SHA-256 `e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322`. No fatal objection found to the stated **exact local-law** existence result. Require independent replay and a human specialist in quantum field theory on curved spacetime. No sign-off on a semiclassical counterexample or priority.

## Abstract

At $a<0$, $d=b/|a|>3/4$ the lens keeps an achronal line, not a null-complete universe. The residual has an engineered scalar plus dust realization. At $c=.01$, $d=1,31/9$, I obtain critical amplitudes approximately $.002264617,.001314292$, infimum sector multipliers $.996667,.998063$, and dimensionless axis integrals $-4.19989\,10^{-6},-1.41524\,10^{-6}$. These are not bounds on all components: even **one fixed observer frame** gives Planck-scaled Ricci components about $74.87/N_s,2.41/N_v$ at an interior point in the two prescriptions. Both relative invariant derivative ratios tend to one, and a relative time derivative is unbounded. Neither reducing the amplitude nor changing the bookkeeping of the $R^2$ term validates the approximation. The separate journal pressure and shifted-average arguments survive within their hypotheses; they are not part of this manuscript or its proof receipts.

## 1. Scope, notation and evidence

Use the manuscript's reference numbers [1]–[16], with [17]–[18] added below. Signature $(-+++)$, positive sphere curvature, light speed one. Notation for this report:

| Symbol | Meaning |
|---|---|
| $a,b;m,d;c$ | Net length-squared coefficients; $m=\lvert a\rvert$, $d=b/m$; dimensionless amplitude cap |
| $G,T^Q,X$ | Einstein total, prescribed local tensor, residual $G-T^Q$ in Einstein units |
| $V,\eta,g$ | Cut region, flat metric $-2ds\,du+dx^2+dy^2$, physical metric $m e^{2w}\eta$ there before chart pullback |
| $F,\varepsilon,\gamma,w,U$ | $\varepsilon f(s)e^x$, amplitude, midpoint coefficient, conformal exponent (originally $F+\gamma F^2$), $e^{-2w}$ |
| $D,A,B,C,J$ | $F\partial_F$, $w_x,w_{xx},B-A^2,B+2A^2$, respectively |
| $p_s,L,p,\ell$ | $(\log f)'$, $(\log f)''$, $dx+p_s ds$, $ds$ |
| $P,Q,H_\eta$ | Coefficients of $p^2,L\ell^2,\eta$ in $X$; covector squares are tensor products |
| $R,r,\lambda_{\rm Ric},\lambda,k$ | Physical scalar, $mR$, generalized Ricci eigenvalue, §6 affine parameter, its tangent |
| $\mathcal F,Z$ | $1-aR/3$, $1-(a+2b)R/3$, not interchangeable couplings |
| $\varphi,\mathcal V$ | Reconstructed canonical scalar in Einstein units and its potential |
| $l,q,v,\Pi,T_y$ | Normalized transverse proper distance, $dw/dl,dq/dl,UX_{xx},UX_{yy}$ in the journal test |
| $I,J_R,K,q_{\rm sh}$ | Axis integrals of $G_{kk},rG_{kk}$, their ratio $J_R/I$, and assigned quantum box coefficient $a_q/m$ |

I hashed the target and prior [1st](small-curvature.review.md), [2nd](small-curvature.review2.md) and [3rd](small-curvature.review3.md) reports (report hashes beginning `74a801ef`, `2bbf7634`, `719afd3b`). All three target `076796168de6ba8ef44c1aca3a98c8b64fa0afb0247fd7ddafa6f6100f22ebb7`, not this paper. The first favorable recommendation and both later holds transfer neither approval nor objections automatically. I used the A02 and common requests in [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md), [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#re-screen-and-request-register), [012](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md), [029](../../logs/029-draft-and-request-reconciliation.md), the [A02c record](../../logs/042-hourly-findings-posts-38723926.md), [05:00 findings](../../logs/20261228T050002Z.md#curvature-findings) `f0622cdad8906807168c0913ce134e4124976b95dc453989506824f22da421eb`, [16] `02128100bafbaf1ed62392e59ba8d9790b9aaee6bc1f7ca6bf0ca5eee21e831c`, and the separately identified journal below. No supplied scripts, builds or proof runs executed.

## 2. Physical attack and requests

### R11v3P1 · What changes under a finite subtraction? (R2, R5, R11a, A02-P1)

The dictionary in §2 now works **as a trace dictionary**. Contracting gives $-6\Box R$ and $R^2/3-R_{ij}R^{ij}=E_4/2$ for the two tensors. In [3] the mixed tensor has weight $-4$ on the transported term; the covariant one has weight $-2$. Their barred $H=-H^{(3)}, I_{\rm UO}=H^{(1)}$. With $\ell_P^2=\hbar G_N$ and stresses multiplied by $8\pi G_N$, one real conformal vacuum scalar has $a_q=b=\ell_P^2/(360\pi)>0$, **not** the paper's net sign. In units $\ell_P^2/(360\pi)$, [9]'s box/Euler weights are $(1,1)$ per real scalar, $(6,11)$ per Dirac (half per Majorana), $(-18,62)$ per Maxwell or $(12,62)$ in the dimensional prescription reported there. The Euler term in the trace is **minus** $bE_4/2$. The conformally flat trace alone cannot determine a conserved traceless addition.

Adding $+\hbar\chi H^{(1)}$ to physical stress shifts $a$ by $-48\pi\ell_P^2\chi$. For clarity, a Lorentzian matter action addition $+\hbar\kappa_{\rm act}\int\sqrt{-g}R^2$ with $T_{ij}=-2\delta S/(\sqrt{-g}\delta g^{ij})$ gives $\chi=2\kappa_{\rm act}$: the inverse-metric variation is $-H^{(1)}$. Do not copy the sign of [8]'s trace variation straight into this convention. At fixed net theory, compensate the vector switch by $-30N_v$ in the above units. Changing the net coefficient at fixed metric changes the inferred residual, not merely its name.

**Request:** distinguish (i) realizing the net local term as a renormalized expectation with finite local freedom, (ii) assigning only the unshifted part to matter and moving a compensator left, and (iii) just knowing the trace. A concrete route for (i) is stronger than coefficient counting: restrict the flat conformal scalar vacuum to causally convex $V$ and transform its two-point kernel by one factor $(\sqrt m e^w)^{-1}$ at each point. Positivity is preserved by multiplication on both arguments; the causal propagator and Hadamard singularities transform as in [18]. With [3]'s prescription the unshifted local tensor then has the positive scalar pair, not the desired pair. One still has to specify the renormalization conditions, justify the **full** transformed stress and finite assignment for the chosen theory, and defend retaining the branch. A scalar argument is not a vector-state proof. The manuscript correctly disclaims such a construction. No claim that the cut itself precludes a state. In (ii) the matter average to test is not automatically $I$; see §5 below.

### R11v3P2 · Small eigenvalues versus observer scales (R2–3, S02b–c, N1)

For the shifted scalars $\Delta a=-2b$, $\sqrt m/\ell_P=\sqrt{N_s/(360\pi)}$; for unshifted $-18$ vectors it is $\sqrt{N_v/(20\pi)}$. First counts reaching unity: 1131 and 63; reaching ten: 113098 and 6284. These are length comparisons, **not** quantum validity thresholds. At the two optima the suprema of $\ell_P^2(|R|,\max|\lambda_{\rm Ric}|)$ are approximately $(11.310,5.645)/N_s$ and $(.3652,.1824)/N_v$. Physical stress components divide Einstein-unit ones by $8\pi G_N$; a length-normalized affine clock $\sqrt m\lambda$ divides the integrated Einstein contraction by $\sqrt m$. An arbitrary positive affine rescaling precludes an unrestricted finite lower optimum.

**Request:** add one frame diagnostic near §7.1's Planck numbers. At $s=.9,u=y=0,e^x=1.9$ both gaps are positive and $e_{\hat t}=m^{-1/2}e^{-w}\partial_t$ is unit timelike. Then
$$mR_{\hat t\hat t}=U[J-2(Cp_s^2+AL)].$$
The point values in the abstract above are from this expression, **not** maxima. For example even the one-vector case, with both reported Planck scalar/spectral ratios below unity, exceeds one here. This is not an arbitrary boost. The nilpotent null part does not enter the real spectrum. At fixed interior $x$ with $u=0$, $\sqrt m\,|e_{\hat t}R|/|R|=\sqrt U\,|p_s Dr/r|$ diverges as $s\to1^-$ even though all absolute jets vanish at the edge. Thus a frame-relative test is harder still.

For the invariant joint test the signed ratios are $U(Dr/r)^2$ and $U(D^2r+2A Dr)/r$; at $s=u=0,x\to-\infty$ each tends to one, as do the §7.4 transverse frame ratios. No positive pulse passes **simultaneously** with any $0<\kappa<1$ (including $.1$); the undivided tests at actual zeros pass. Using $\max(m,|b|)$ instead only worsens the obstruction here. Shrinking $\varepsilon$ does bound absolute fixed-order derivatives in that frame. Stretching the real exponential by a fixed rate $\nu_x\ne1$ leaves a linear term $-2(1-\nu_x^2)(\nu_x^2-2\omega^2)F$ at $s=0$ on $(\omega,1/(2\omega),1,0)$; either sign of the first factor allows a negative contraction. This is not a no-go for all profiles.

Tracing gives $(\Box_g-1/m)R=(\operatorname{tr}_g X-bE_4/2)/m$. The order-$\varepsilon$ source vanishes; the spatial exponential supplies the positive-mass-squared homogeneous mode, not a tachyon, nor the reconstructed matter field. The term $a\Box R$ is parametrically as important as the Einstein trace. Reducing order about a flat vacuum removes this linear mode; a pulse-amplitude expansion does not justify an expansion in the higher-derivative coupling. Even at large field count one needs a separate estimate of fluctuations, omitted terms and stability or a reason to adopt the exact higher-order dynamics. Moving $H^{(1)}$ left gives $R-aR^2/6$ but still leaves $X-bH^{(3)}$ on the right. $\mathcal F$ is that sector's derivative, not the measured full coupling.

**Sharpness:** the positive $F$ range is open up to $2\varepsilon/e$; all smaller values occur. On $F\le.002$ the stated $P,Q$ bounds have strict margins, $3B-J=2C>0$, and $D(UY)=U(DY-2AY)>0$ for $Y=B,J,B+A^2$. Hence the active tests are respectively $6U(B+A^2)$ and $3dUB$. The first crossings, not arbitrary sampled maxima, exclude all larger amplitudes, and $D(UA^2)=2UAC>0$ proves the minimum of $I$ for this clock, graph and profile. The conservative recipe is not sharp. $\inf\mathcal F=299/300$ and approximately $.9980626445$, neither attained; $\min Z=1$ on the exterior. A floor $1/2$ holds comfortably, and any prescribed floor below one is achievable by decreasing the cap. A floor of one fails inside. Quadrature below is not a rigorous enclosure.

### R5 / A02-P1 · Full tensor and separate evolution

The realization in §7.2 survives. Raising one index, $p$ gives a projector and $\ell$ a square-zero piece orthogonal to it. The $x$ conservation equation gives $D[U(H_\eta+P)]=-3UAP$, with zero constant at the flat limit. Hence $H_\eta<-P$ inside. Integrating $\sqrt P/F$ gives a smooth invertible scalar coordinate including zero since $P/F^2\to4d-3>0$. Its potential $-U(H_\eta+P/2)/m$ starts at $\varphi^2/(2m)$, so the reconstructed scalar has mass scale $1/\sqrt m$ in inverse-length units. It is not the conformally coupled massless species in the trace. The kinetic metric term is exactly $-P\eta/2$; adding the potential restores $H_\eta\eta$. The dust generator $(U/m)\partial_u$ is a null gradient with zero divergence; $QL$ is constant on its flow. Conservation then implies the scalar equation where $\partial_x\varphi=\sqrt P>0$ and the zero solution works outside. Flatness beats every pole of $L$ at either edge. No distributional injection is needed; no microscopic preparation, unique global potential beyond the range or regular extension of this matter system follows.

The diagonal block has density $-UH_\eta/m$ and pressures $U(H_\eta+P,H_\eta,H_\eta)/m$. Two pressure magnitudes **equal** the density. A boost orthogonal to $p$ toward $\partial_u$ suppresses the dust and leaves trace-reversed density $-\mathcal V<0$. Negative total integral plus $X_{kk}\ge0$ yields $T^Q_{kk}\le G_{kk}<0$ somewhere, not a norm comparison. Global tests (Y holds, N fails somewhere, ? not established):

| Tensor / region | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ and, separately, $T^Q$ on lens or full continuation | N | N | N | N |
| $X$ on original lens | Y | Y | Y | N |
| Reconstructed scalar on lens | Y | Y | Y | N |
| Null dust on lens | Y | Y | Y | Y |
| $X$ on full continuation | N | N | N | N |
| Continued matter fields beyond reconstruction range; unspecified quantum state | ? | ? | ? | ? |
| Mirror $G,T^Q$ separately on lens and ambient | N | N | N | N |
| Mirror $X$ on sufficiently small lens, analytical qualification below | Y | Y | Y | N |
| Mirror $X$ on ambient, sufficiently small amplitude | N | N | N | N |
| A02d/e $X$ if respective hand NEC proof holds | Y | ? | ? | ? |
| A02d/e $G,T^Q$ each conditional on those witnesses | N | N | N | N |

### R4 / R11b / S02a · Domain versus extension

The gap differentials $du-dh_\pm$ are future nonnegative by the graph inequalities. Hence an ambient diamond between interior endpoints stays inside; bounded $T$ on a tail bounds the two monotone summands and keeps the opposite gap open. This supports both global hyperbolicity and the specified clock. Width $.0112146$ at the origin is coordinate $u$ width, not a proper length; it collapses at $x\uparrow\log2$ during the pulse. At fixed base, $\partial_u$ is affine on a finite interval. A timelike straight segment at $x=y=0$ crossing the upper graph transversely is also a finite-length escaping curve; for **geodesic** incompleteness use a short ambient timelike geodesic through that graph with transverse future tangent, restricted from the interior. This is a regular boundary. The inclusion has proper open image, not a proper map.

Bounded $w,u$ force a complete flat null line to have fixed $u,x,y$; the opposite graph tails force $u=0$, and $x<\log2$ is necessary and sufficient. Two labels, three-dimensional union, no open tube. Strict timelike increase of $u$ excludes a shortcut even after the natural extension. On the full ambient metric $e^{2w}\ge1$ gives null completeness. The timelike constants and concavity $d^2x/ds^2=-e^{2w}A/p_u^2$ in §7.3 bound $x$ above on finite proper-time intervals, then bound all velocities. Timelike geodesic completeness and connectedness by broken timelike segments exclude a connected smooth same-dimensional proper extension of **that** metric. They do not make the cut maximal.

At $s=0,C=0$ one has $1<A<2$ and $P/(2UA)=2A^3-12A^2+15A-6<0$ (negative derivative there). The null contraction $P-2Q\omega^2$ is negative for sufficiently small positive $\omega$. This is a genuine failure, not a spacelike pressure test. For subcritical amplitudes the cut need not be a transition: a small outward enlargement maintaining $F$ below the first cap on the active strip still preserves the lens signs. At the two benchmark optima an outward continuation through the limiting crest that keeps the same jets immediately increases the active scalar or simple longitudinal eigenvalue above the cap. No unrestricted inextendibility theorem follows.

### R11v3P3 · Keep the comparison map tiered (S02d/d.1, S10b)

The incompatible cubic requirements $\tau_3\ge5/24$ and $\tau_3\le11/96$ at $d=3/4$ concern the analytic exponential only. The $b=0,c<3$ cutoff argument works by integrating $\mathcal F''/\mathcal F$ against squared cutoffs with derivative cost tending to zero; it needs integrability and a positive floor, not vanishing endpoint derivatives. The $a=0,b\ne0$ sector is not covered by dividing by $m$.

**A02c:** §7.5 is correct on certificate scope but understates the analytical comparison. With $d_{\rm mir}=-b/a>3/2$, write $\sigma=(2d_{\rm mir}-3)/(6400d_{\rm mir})$, $z=\varepsilon f(s)$, $\theta=\sigma x$. The scale $a\sigma^2$ cancels the transverse frequency squared. Leading $aR=6z\cos\theta+O(z^2)$ gives gradient ratio tending to $\tan^2\theta$ inside the narrow cosh lens, but $a\Box R/R\to-1$ at the crest on approach to an edge. No joint slow limit. Negative $b$ is not supplied by the stated species. For a check of the [companion §3.3](non-frw-anec-counterexamples.md#L335) comparison, use normalized coefficients $a'=1/\sigma^2,b'=-d_{\rm mir}/\sigma^2$ before homothety. The pressure obtained by retaining trace terms is
$$UX_{xx}=3UA^2-a'UA\,\partial_x[-6U(B+A^2)]-3a'U^2(B^2-A^4)+3b'U^2 A^4.$$
The differentiated quantity is the scalar before the mirror homothety. Expanding yields $X_{xx}=-3\sigma^2z^2+O(z^3)$; the transverse difference from the null coefficient is $X_{xx}-X_{yy}=\sigma^2z^2(9\cos2\theta-3)+O(z^3)$. Neither involves singular envelope derivatives. On the compact angular band the difference is positive for sufficiently small amplitude. Completing the square in $dx,ds$ leaves nonnegative null dust by NEC, so the same density argument gives DEC and the boost violates SEC. At $\theta=\pi/2$ the difference is negative: test large transverse slope on a null vector. These are analytical, not extra comparator conclusions. The complete sheet again has two labels and **three** dimensions, despite the companion's “2D sheet” wording. Do not turn this comparison into formal WEC or all-ray completeness.

**A02d–e:** in [16] §§1–2,5, substitution of $h_1''=-h_1/\hat a$ gives the quoted integrated coefficient $-6+4\hat b(h_1'(0)^2-1/\hat a)$ with $\hat a=a/m,\hat b=b/m$. The mixed coefficient is killed by $p_2=h_1'(0)/2$ in that note's notation. The independent free quadratic direction improves the transverse coefficient while holding the longitudinal window fixed. The hyperbolic jets need only be bounded on the active lens. For negative Euler sign the $u$-linear mode of §§3.1–3.4 allows a different budget; the reciprocal boost preserves the flat metric, unlike simply shrinking the support. **Request before promotion:** repair §3.4(e)'s explicit Taylor constant. A supremum of third derivatives with respect to the jet on a unit ball does not bound the third amplitude derivative along $t\mathcal J_1+t^2\mathcal J_2$ as written. There is also $6D^2E[\mathcal J_1+2t\mathcal J_2,\mathcal J_2]$ besides the cubic chain term, and $t\le1$ does not force a unit jet. Use a compact supremum of the composed third derivative divided by six over the normalized box and $0\le t\le1$, including unit null directions. This repairs that qualitative step, not the unpublished coefficient sums. The manuscript's refusal to certify the hand cases is appropriate.

## 3. Prior-art and application check

I opened the following primary passages. No inference from an abstract, no exhaustive novelty finding.

- [1, Condition 1 and discussion pp. 2–3](https://arxiv.org/pdf/0705.3193), [4, (22) and following paragraph](https://arxiv.org/pdf/1002.4689) require self-consistency of the **full** stress with a state, not only conserved local tensors. [13, (83) and following paragraph](https://arxiv.org/pdf/2003.01815) explicitly distinguishes absolute convergence from nonunique extensions; compact tails suffice here.
- [3, §III (28)–(35), (37)–(42), §V](https://arxiv.org/pdf/0910.5925): the prescribed conformal vacuum violation is prior art. Discarding the integrated affine Hessian there cannot remove it in a cone test. In their Gaussian, after applying $1+a\Box_\eta$ and restricting to $u=y=0$, a nonzero quartic transverse coefficient leaves a Gaussian whose second longitudinal derivative switches sign between zero and one width. Thus it does not automatically solve the residual problem at small amplitude.
- [2, §I.C (1.10)–(1.12), Table I p. 52, (2.8)–(2.9)](https://arxiv.org/pdf/gr-qc/9602052): transverse smearing, long-wave incoming data and reduced perturbation theory, with distinct pure/mixed orders. Unsmeared negativity is not excluded. Their $B_{ab}$ has the displayed $H^{(1)}$ sign. [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187) gives $+12\alpha$ in its own trace convention. [9, (2.2) n. 2, (2.3)–(2.11), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232) fixes the positive sphere sign, counts and ambiguity, and continues the sphere at its equator to **closed de Sitter**, not this domain.
- [5, (2.3), (3.1), Theorems 1–2](https://arxiv.org/pdf/2106.09037): geometric null convergence, not $X$-NEC. The cut flat base is incomplete, the uncut exponent unbounded above. Theorem 2's bounded-below alternative on the null-complete base is consistent with ambient convergence failure. [6, §II.A–C (3)–(6), Theorem 1](https://arxiv.org/pdf/1507.00297) needs null convergence, a causally isolated tube, finite adapted transverse bounds through third order and a free massless minimally coupled Hadamard field there; it excludes **uniform** convergence to negative averages on the congruence. The axis already violates null convergence and the full tube is absent.
- [10, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), [14, p. 3314 around (27)–(29)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), [15, p. 1958 around (33)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6): read embedded page OCR; reliable for the perturbative-constraint distinction, removal of extra modes about flat vacuum and small shift of an existing cosmological constant in the closed calculation, **not** a transcription check of every scanned coefficient. [11, §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002) substitutes radiation equations through first order in $\hbar$, dividing by the scale-factor velocity away from turns. [12, (3), (5)–(10)](https://arxiv.org/pdf/0708.0411) uses the other perfect-fluid signature and positive metric-action derivative for FLRW effective focusing; it does not equate residual positivity with that criterion.
- [17, Liu–Zhao (6), (12)–(17)](https://arxiv.org/pdf/1108.5179): the radial warped signs agree on static slices, but their holographic function has an additional derivative term and the sign argument uses even boundary dimension. Not the pressure theorem below. [18, Pinamonti §1.1, (1)–(2), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803) supplies the massless conformal scalar operator, propagator and microlocal spectrum transport for oriented, time-oriented globally hyperbolic conformal embeddings. Here causal convexity is checked directly. This is not a stress-renormalization theorem for Maxwell fields.
- **R11v3P4 / S11a:** [7 Brown–Cassidy](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned 401 and [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X) 403. Original equations **unchecked**. Keep the explicit historical qualification and number these last four sources in any expanded bibliography.

## 4. R11v3P5 · Formal evidence is not historical replay (R1, R11c, S12b)

I compared public contents metadata for [full](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full) and [mirror](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror) including both `src/` listings against blob IDs computed from local bytes: **18/18 match**. Each receipt map's seven input digests match; the four definition prefixes through line 260 are byte-identical by lines. [Full Challenge](../proofs/anec-wgh-full/Challenge.lean) 19–64 has the curvature, Hessian and local signs; 104–134, 158–191, 199–221 give the all-real affine geodesic, nonzero null tangent, no future timelike joining segment, timelike chart clock, smooth symmetric conservation, all field components, conformal representation without surjectivity, residual cone test and **total** integrability. Lines 228–260 require real generalized eigenpairs and both bounded-clock endpoint implications on locally AC curves. The quantifiers at the end negate the implication per triple; no radiation, DEC, state, inextendibility or derivative clause. The challenge stub is not a proof. [Main 4509–4572](../proofs/anec-wgh-full/src/Main.lean#L4509) plugs in the sign kernel, scaling, clock and separately integrability and strict sign. [Mirror Challenge](../proofs/anec-wgh-mirror/Challenge.lean) reverses the wedge as stated; [Main 1131–43, 4435–end](../proofs/anec-wgh-mirror/src/Main.lean#L4435) uses the scaled cosine and the extra axis and zeroth-order guards.

| Root / internal receipts (plain, paranoid; each accepted/0) | Challenge SHA-256 | Main SHA-256 |
|---|---|---|
| `MasterConjecture.wgh_full` [139, 140](../proofs/anec-wgh-full/receipts.json) | `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242` | `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907` |
| `MasterConjecture.wgh_mirror` [374, 376](../proofs/anec-wgh-mirror/receipts.json) | `080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5` | `b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b` |

Each comparator names exactly its target, Challenge versus Main, nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. Toolchain `leanprover/lean4:v4.35.0`. Compared all nine resolved pins in [full](../proofs/anec-wgh-full/lake-manifest.json) and [mirror](../proofs/anec-wgh-mirror/lake-manifest.json): Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` agrees with Lake and recorded export HEAD despite `inputRev=v4.35.0`; identical plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607` (prefixes). Preserve warning and pins.

Public path histories and hashes of the public historical texts give UTC order: 12 Dec 2026 full finishes 04:21:19, 04:27:10 → [v1](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) 05:42:53 → [full backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) 09:11:40 → [v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) 19:14:16 `26d03a1e43ed0aa77a81154fd30f0199c86032e8f02f043d6c900cba174cc098` → 13 Dec mirror finishes 05:59:13, 06:07:11 → [mirror backfill](https://github.com/benbromhead/alcubierre_metric/commit/e867c76955e3b9449f9cdb2de7fed9a7157cdcf7) 07:27:40. The inspected public paper history did not yet bind v3. Archive this digest and reports together. Raw runs, historical checker builds, caches and pre-backfill attempts are internal-only or missing, **not historically replayable** from the unsigned summaries. The inputs are public; independent clean comparison in both modes per [replay instructions](../proofs.md) remains outstanding. §8.1 contains a runnable metric-to-tensor reduction, not a certificate. Statically the omitted $s$ derivative of $L$ is harmless for the displayed operations: Ricci is traced before differentiating the scalar and the pressure flux has no $L$ dependence. I did not run that block. Keep independent tensor checks for the different mirror and $u$-dependent reductions separate.

## 5. Separate journal attack · R11v3P6 (not manuscript claims)

[10:00 journal](../../logs/20261228T100002Z.md) SHA-256 `5f8a6eb022cd0f064acd53f4b7a4e877ef34570e734221aa71de57f59dd338eb`, “Transverse continuation” and “Shifted line integral”. The additional A02g.1 test below is **outside** those bytes.

**A02f/f.1:** fixed active $s$, connected transverse interval with smooth neighborhoods, same two translations and conformal coordinates, $a=-1$. For general $w(s,x)$, $su=-yy$ for the covariant residual components, the extra flux from $sx$ differentiates in $u$, and the connection trace gives $\Pi_x=-3A(\Pi-T_y)$. Testing $(1,z^2/2,z,0)$ and dividing by $z^2$ really does force $\Pi-T_y\ge0$. No positivity assumption on spacelike pressure is legitimate by itself. A reproducible component reduction: use $R_{xx}=-3B$, $R_{yy}=-J$, $r=-6U(B+A^2)$, $\operatorname{Ric}^2=U^2(9B^2+3J^2)$ for the contracted square. The Hessian $xx$ is $\partial_x^2r-A r_x$ versus $\Box r=U(\partial_x^2r+2A r_x)$. Thus $H^{(1)}_{xx}=-6A r_x+18U(A^4-B^2)$, $H^{(3)}_{xx}=3UA^4$ and
$$\Pi/3=q^2+v^2-2q\dot v-6q^2v+dq^4,\qquad r=-6(v+2q^2).$$
Here the dot is $d/dl$ and $dl=e^w dx$. Strictness uses the incoming **whole left tail**: $\Pi\to0$ there and $UP>0$, so $\Pi_0<0$. While $v>0$, $q$ stays positive, pressure cannot rise; a first zero of $v$ would have $2q\dot v=q^2+dq^4-\Pi/3>0$. Integrating $(e^{-w})_x=-q$ gives the stated finite coordinate reach. Also $\dot v+3qv>q/2$ gives $|r|-|r_0|>3(w-w_0)$ for positive displacement, yielding exactly the stated cap improvement. If the starting point already saturates the cap no positive continuation is possible; state the strict reach inequality only for $x>x_0$.

**Additional hand check:** even without a cap the same assumptions bound transverse proper length. Put $Y=v/q^2$. Then $dY/dw>d/2-3Y-2Y^2$, so by first crossing $Y\ge Y_{\min}=\min\{Y_0,(\sqrt{9+4d}-3)/4\}>0$. Integrating $d(1/q)/dl=-Y$ gives $l-l_0<1/(q_0Y_{\min})$. This concerns transverse curves in that ansatz, **not** an affine null length, a proof of singularity, or an obstruction to arbitrary isometric extension. Neither this nor [17] closes general R4.

**A02g:** for the original pulse only, $G_{kk}d\lambda=2e^{-w}(e^{-w})''ds$. Integrating once gives $J_R=2\int UA(Dr-Ar)p_s^2ds$. Dividing by $I<0$ averages $r-Dr/A$ against $UA^2p_s^2$, not against a signed measure. From $\Pi<0$,
$$r-Dr/A=6\dot v/q+18v-12q^2>3[1+v^2/q^2+(d-4)q^2].$$
Since $v>0$, $q^2\le c/12$ and $d>3/4$, the bound is positive for $c\le3$. Compact tails kill only the **integrated** Hessian. The algebraic matter tensor $\mathcal T=G-(1+q_{\rm sh})H^{(1)}/6$ in normalized units has average $I[1+(1+q_{\rm sh})K/3]$. More negative for $q_{\rm sh}>-1$, unchanged at $-1$, zero at $-1-3/K$, positive below. No fixed-theory observability follows. The shifted action derivative is $1+(1+q_{\rm sh})r/3$, not $\mathcal F$; for the unshifted scalar assignment $q_{\rm sh}=1$ its infimum is $1-.02/3$ at the scalar benchmark. The vector assignments $-1,2/3$ give respectively $1$ and about $.99677$ at the vector benchmark.

Even a nonnegative shifted integral need not restore any pointwise condition. For fixed $q_{\rm sh}\ne0$ the leading shifted contraction at $s=0$ on the earlier null vector is $2q_{\rm sh}(1-2\omega^2)F$; choose the adverse direction arbitrarily far left. At zero shift ratio use the negative integral. Thus $\mathcal T$ fails NEC/WEC/DEC/SEC for every fixed ratio here. The assigned local quantum tensor $\mathcal T-X$ does too, by $X$-NEC. This says nothing about an independently specified state.

**A02g.1, supplementary only:** $r-Dr/A=6U[DB/A-B-3A^2]$ since $D(B+A^2)=DB+2AB$. At $d=1$, $DB/A=1+6\gamma F/(1+2\gamma F)$ gives bracket $<1+.75F<e^{2w}$. At $31/9$ on $0<F\le.002$ its excess over one divided by $F$ exceeds $6\gamma/(1+2\gamma/500)-1.006-3(1.003)^2/500>3.17$ versus $(e^{2w}-1)/F\le2.02$. Thus respectively $K<6$ and $K>6$. The [companion's §3.2 expansion](non-frw-anec-counterexamples.md#L278) `14b99da4` gives **asymptotic** amplification $3+2q_{\rm sh}$, not a universal finite-amplitude floor: the scalar-shaped pulse at algebraic $q_{\rm sh}=0$ gives less than three. That is not the unshifted scalar's own assignment. Retain all these distinctions if incorporating the journal.

## 6. Independent executable diagnostic (S12a–b)

Command: `python3 -` with this block on stdin. Executed in an isolated Python namespace, standard library only. Assumes §3's conformal Ricci formula, midpoint profile, §4 cut and §6 axis clock. Bisects the maximum of **all three** tests, integrates the raw signed Ricci contraction and its scalar-weighted counterpart on the even pulse, cross-checks the Dirichlet form, and samples one interior orthonormal component. `scale` converts normalized Ricci to Planck units times species count. Except for the rational inequality, floating point; neither enclosures nor a Lean certificate.

```python
from math import exp, pi, e, fsum
from fractions import Fraction as Rat
h=Rat(151,216)
assert 6*h/(1+2*h/500)-Rat(1006,1000)-3*Rat(1003,1000)**2/500 > Rat(317,100)
for d,scale in [(1,360*pi),(31/9,20*pi)]:
    g=1/8+d/6
    def jet(z):
        a=z*(1+2*g*z); b=z*(1+4*g*z); u=exp(-2*z*(1+g*z))
        return a,b,u,-6*u*(b+a*a)
    low,high=0,.002
    for _ in range(56):
        mid=(low+high)/2; a,b,u,r=jet(mid)
        cap=max(-r,d*u*max(3*b,b+2*a*a))
        if cap>.01: high=mid
        else: low=mid
    eps=low*e/2
    print('d,cut,eps,floor',*(format(t,'.10g') for t in (d,low,eps,1+r/3)))
    def sample(s,ex):
        t=1/(1-s*s); z=eps*ex*exp(-t); a,b,u,r=jet(z)
        p=-2*s*t*t; L=-2*(1+3*s*s)*t**3
        flux=-2*u*((b-a*a)*p*p+a*L)
        return flux,flux*r,-2*u*(a*p)**2,abs(flux+u*(b+2*a*a))*scale
    print('Planck tt times count',format(sample(.9,1.9)[3],'.9g'))
    for n in (512,2048):
        i,j,ip=[2*fsum(col)/n for col in zip(*(sample((k+.5)/n,1)[:3] for k in range(n)))]
        assert abs(i-ip)<1e-16
        K=j/i
        print(n,*(format(t,'.10g') for t in (i,K,1+K/3,-1-3/K)))
```

Observed output (quadrature columns: panels, $I,K$, factor at zero split ratio, zero-average ratio):

```text
d,cut,eps,floor 1 0.001666212044 0.002264616961 0.9966666667
Planck tt times count 74.8736836
512 -4.199886233e-06 5.997339333 2.999113111 -1.500221821
2048 -4.199886233e-06 5.997339333 2.999113111 -1.500221821
d,cut,eps,floor 3.444444444 0.0009670018348 0.001314291758 0.9980626445
Planck tt times count 2.41420723
512 -1.415242232e-06 6.001466938 3.000488979 -1.499877785
2048 -1.415242232e-06 6.001466938 3.000488979 -1.499877785
```

## 7. Disposition register for the target digest

| ID | Finding |
|---|---|
| R1 / R11c | Public inputs and definition map pass static comparison; clean replay and historical limits remain P5. |
| R2 / R11a | Trace, signs, units, numerical abstract and scales addressed in §§2,7.1; add the split and observer qualifications P1–2. |
| R3 | §7.4 answers negatively for this family; general joint question open. |
| R4 / R11b | Abstract and §§4,7.3 repair the proper-image and natural extension issue. Scoped impossibility only; P6 is separate. |
| R5 / A02-P1 | §7.2 supplies the classical equations and full tests; independent quantum interpretation and approximation control remain P1–2. |
| R6 | Full sphere not applicable to this lens. |
| R7 / S10a | Keep this transverse construction in the non-FRW comparison, not an extra homogeneous cell. Its sign kernel and causal pinch are distinct; no need to duplicate the full comparison paper. Retain flat-first shared cosmology reduction elsewhere. |
| R8 | Open: human QFT-on-curved-spacetime review mandatory. |
| R9 / S10c | Pass: title, abstract and §1 do not infer propulsion. Separate stationary trace work; mathematical model result, not a validated pipeline. |
| S02a | Width, sheet, failed ambient NEC and scope addressed. |
| S02b | Geometric mass sign and order reduction addressed; see P1–2 for physical limits. |
| S02c / A02-N1 | §7.1 fixes normalization, two first crossings and profile optima; integrals numerical. |
| S02d / S02d.1 | Analytic threshold and coefficient map delimited; retain A02c versus A02d/e distinction and P3. |
| S10b,d,e | Residual terminology, caps, coupling floor, chart completeness, notation-row bars and numerical abstract improved. Keep a single hypothesis map by unrestricted/GH/WEC/floor/amplitude/joint control, distinguish analytical versus formal entries, and finish numbered citations per P4. |
| S11a / S11b | Historical equations open P4; checked reduction, Jordan-frame and closed continuation contrasts in §3, with scan limits. |
| S12a | Physics lane and independent calculation here only. Require separate correctness report and calculation on the identical hash. |
| S12b | §8.1 and public inputs available, not independent clean replay; P3/P5 for missing reductions and provenance. |
| S12c | Individual findings above; no automatic or inherited approval. |

**Bottom line:** the strong classical residual is real progress. The result separates amplitude control from scale separation for this exact local equation. It does not decide semiclassical achronal ANEC in a controlled physical regime.
