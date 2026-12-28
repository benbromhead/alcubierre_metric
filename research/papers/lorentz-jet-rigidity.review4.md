# A08e · fourth review · mathematical correctness

<!-- review: correctness 7184aa9efc8ba46006b0e7a356eae86f5da541a934fc17d888aeadc1343af07c -->

**Agent verdict: accept the real-line theorem and the conditional chart argument; hold submission.** This independent correctness review is of [the 32,037-byte revision](lorentz-jet-rigidity.md), SHA-256 `7184aa9efc8ba46006b0e7a356eae86f5da541a934fc17d888aeadc1343af07c`. No counterexample to §§1–2 or incorrect tensor sign found. The two-clause root stops at $c\le3/11$ for rigidity. Sufficiency at $9/20$, failure at $3/4$, all metric claims and the application of the later flux lemma are analytical. These estimates do not identify the sharp threshold. This is not a result on general complete spacetimes, averaged energy or quantum states. Keep it as a companion, not a separate submission. Clean replay, historical gaps and **human QFT-on-curved-spacetime review** remain open.

## 1. Requests on this revision

I used the [original register](../../logs/003-review-requests.md), [six-draft review](../../logs/002-six-draft-review.md), [numbered mapping and minor requests](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md), [dotted corrections](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md), [individual queue](../../logs/029-draft-and-request-reconciliation.md) and [consolidation reconciliation](../../logs/035-manuscript-reconciliation-after-consolidation.md). “Met” concerns only the relevant A08e text, not a sibling, the whole program or approval for publication.

| Request | Disposition and check |
|---|---|
| R17a | Met, scope line and §§4–5. A08a companion; explicit plane provenance. I compared the actual copied kernel, not just the root names. |
| R17b (optional) | Met, §4. Dimension-five weighted curvature and the printed/proof distinction agree with [7] below. No splitting theorem is invoked. |
| R17c (minor) | Met, abstract and §2. Includes positivity, all five laws, whole line, three tests and sign. The sine example defeats the reading without the sign. |
| R17c.1 (minor) | Met, title, abstract and §2 line 152. The leading coefficient vanishes at $Q=0$ as well as $\alpha=0$; no division by either. |
| A08e-P1 | Met, §§3.1–3.3. One single-valued profile, nonconstant argument, unbroken chord, affine measure divergent at both ends in one chart. The conclusion does not fill holes. |
| A08e-P2 | Met, §§3.3–3.4. Nonzero nilpotent part, unbounded frame components, scalar zero with nonzero derivative, separate joint test. |
| R1 / S10.4 / S12b | Partial. Public inputs and recorded pairs checked in §5 below; independent calculation in §6. No historical environment reconstruction, signed chronology or clean replay. |
| R2 / S10b / S10.6 | Met here, abstract and §3.4: numerical regime, units, counts, schemes and scales. Matching a trace is conditional. |
| R3 / S10.1 | Met for these examples, not the general problem. Relative derivatives in a stated frame and additional component amplitude are separate from (3). |
| R4 | Met here, §3. The flat, de Sitter and polynomial cuts behave differently; extension of a metric need not preserve a jet premise or a sign. |
| R5 / S10d / S10.7 | Met, (8) and energy table. Residual, not realized matter. Convergence, residual NEC, coupling and chart completeness are distinct. |
| R6 | A01 hemisphere not applicable. The analogous full de Sitter causal check passes independently. |
| R7 / S10a / S10.2 | Appropriate as a non-FRW companion to the existing syntheses, not a replacement FRW map. Track B §6 uses the same jet polynomial. No cross-draft closure. |
| R8 / S12c | Hold. Individual dispositions here do not constitute human specialist review. |
| R9 / S10c / S10.3, .10 | Met. Mathematical rigidity, not propulsion or a demonstrated public replay pipeline. P05 is separate. |
| S10e / S10.8 | Met locally: notation key, separate affine dots and profile primes, numbered references. Preserve the renaming of the flux variables. |
| S11a / S10.9 | Open. Primary equations for the four early cosmology papers remain unchecked. |
| S11b / S10.9 | Comparisons checked, including a newly accessible Simon source below. The paper itself leaves Simon unchecked. |
| S12a / S10.5 | Correctness half only, calculation attached. Require a separate physical-relevance report and calculation on this exact digest. |

S01–05 and S08 are sibling-specific; no decision here on those optimizations, witnesses, priority claims or the FRW coefficient map. R24e's chord distinction applies, not its other domain and bag tests.

**New stable notes, not theorem defects.** **R17v3C1 (minor wording):** in §3.3 line 216 say “every **maximal** variable-$q$ chord in the patch” for the two named ends. §3.2 permits an arbitrary open interval: a subchord with $0<q<L^2$ has two finite ends. The maximal-patch calculation and §1 are unaffected. **R17v3C2 (source update):** §4 line 270 and reference 11 correctly qualify the publisher gap, but [11] below now permits the Simon comparison. Neither note is a reason to change the frozen declaration.

## 2. Jet derivation and attempts to break it

| Notation in this report | Meaning |
|---|---|
| $q,Q,\ell,s$ | Minkowski square, transported argument, affine variable, normalized straight parameter; all length squared |
| $p,p_j,D$ | Inverse conformal factor, order-$j$ profile jet (length$^{-2j}$), $p^{-2}d/d\ell$ |
| $m,X,u,v,R$ | Combinations in (1), transverse and radial mixed Ricci values, trace; inverse length squared |
| $\alpha,\beta,c,D_*$ | Two length-squared coefficients, dimensionless ceiling, maximum absolute coefficient |
| $f,F,\theta,\kappa,N,T$ | Differentiated multiplier, null Ricci coefficient, half expansion, normalized Ricci, residual polynomial, $p^2N$ |
| $A,B,W,Z,\sigma,e,h$ | Two product coefficients, numerator, quotient, logarithmic rate and normalized coefficients of §2 |
| $G,T^Q,E,J$ | Einstein tensor, (8) model, residual, square of the Minkowski-lowered position covector |
| $P,\xi,\gamma,\Phi,r$ | Bounded profile, scalar correction, flux coefficient, flux and independent real argument for A08e.2 only |

The independent variables of the root are six total real functions. Pointwise derivatives through $p_3$ suffice. In particular $Dp_j=p_{j+1}$ and $DQ=1$ do not presume $Q$ onto. Write $f=1-16\alpha m-8\alpha X$ and $F=f-8\beta m$. The $p_1^2$ terms in $Dm$ cancel and $D(p-Qp_1)=-Qp_2$. This gives

$$
 Df=-8\alpha[3(p-Qp_1)p_2+Qpp_3],\qquad
 D(p^2Df)=-8\alpha[3p(2m-X)p_2+4p^3p_3+Qp^3p_4].
$$

In the second identity the two $Qp^2p_1p_3$ contributions cancel. Subtracting from $2Fpp_2$ gives the $\alpha m,\alpha X,\beta m$ coefficients $-32+48=16,-16-24=-40,-16$. Thus $\ddot f=F\kappa-p^2N$. Directly $\dot\theta=-\theta^2-\kappa/2$ and $\theta\dot m+m\kappa/2=Qp^3p_1^2p_2=X\theta^2$. Hence $(2m\theta)^{\displaystyle\cdot}=-2m\kappa-2(m-X)\theta^2$. Multiplication by $-4\beta$ cancels $-8\beta m\kappa$; the quotient rule leaves **positive** $e\sigma\theta$ in (7). This differs from the single normalized cubic coefficient in [A08a (8)–(9)](flat-frw-rigidity.md): $h-e=-8\beta X/f$ need not vanish.

The exact inverse relations are $24m=3u-v$, $8X=v-u$, $12(m-X)=3u-2v$. Thus the bounds on $\beta m,\beta X,\beta(m-X)$ in absolute value are $c/6,c/4,5c/12$. At the endpoint $f\ge10/11$, $F\ge6/11$, $|e|\le2/5$, $|h|\le1$. Only $h\le1$ is needed. With $|e|\le1$, twice the absolute cross term is at most the sum of squares; $1+(2-e)^2\le10$ gives $\dot Z\le-Z^2/20$. On the negative right or positive left ray $Z$ cannot cross zero by monotonicity. There $1/Z-\ell/20$ is nondecreasing, contradicting respectively negative or positive reciprocal sign far enough out. Use (7) **again** with $\dot Z=0$, then (4), to get $\theta=\sigma=T=\kappa=0$. No integration or continuity of $p_4$ was used.

Negative $c$ is infeasible; $p=0$ would admit the spurious zero-$Q$, $p_1=1$ data. The constant witness satisfies every hypothesis exactly when $0\le c\le3/11$ for arbitrary coefficients, whereas the three checks of clause 2 still hold for larger $c$. For $t=c/(3-c)$ the quadratic form has off-diagonal $-e/2$; its determinant is at least $2-10t-4t^2$, decreasing to $32/289$ at $t=3/17$ ($c=9/20$). The trace bound $3+10t$ gives a uniform positive eigenvalue floor by determinant divided by trace. This is sufficient, not optimality or an extension of the receipts.

## 3. Metric, signs, scales and extensions

I use signature $-+++$ and the Ricci contraction of [A08a (1)](flat-frw-rigidity.md), with no extra metric term. With $x_a=\eta_{ab}x^b$, the flat second derivative of $\psi$ is $2\eta_{ab}p_1+4J_{ab}p_2$. Inserting $\Gamma^a{}_{bd}=p^{-1}(\eta_{bd}\partial^a p-2\delta^a_{(b}\partial_{d)}p)$ into Ricci gives

$$
 p^2\mathrm{Ric}_{ab}=2p\partial_a\partial_b p+\eta_{ab}(p\Box_\eta p-3|dp|_\eta^2)=u\eta_{ab}+8pp_2J_{ab}.
$$

The mixed addition has trace $8X$ and squares to $8X$ times itself, even on the cone. Thus $R=3u+v$, $\operatorname{tr}(\mathrm{Ric}^2)=3u^2+v^2$. For a profile scalar $U$ its Hessian is

$$
 \nabla^2 U=(2p^2-4qpp_1)U'g+(4U''+8p_1 U'/p)J.
$$

In $H^{(3)}$ the nonmetric coefficient relative to Ricci is $2u+8X-2R/3=-8m$. Therefore, for $b=2\eta(x,n)$ and $n$ null, $E_{nn}=F\mathrm{Ric}_{nn}-\nabla^2 f(n,n)=b^2N/p^2$. More strongly,

$$
 E=\left(\tfrac14\operatorname{tr}_g E-qN\right)g+4NJ/p^2,\qquad
 \operatorname{tr}_g E=-R-\alpha\Box R+\beta(R^2/3-3u^2-v^2).
$$

The $-qN$ term matters away from the cone; the attached tests include nonzero $qN$. Null data alone would miss any metric multiple.

For $b\ne0$ normalize $n\mapsto n/b$ even if this reverses orientation. Then $dq/ds=1$, $\nabla_n n=-2(p_1/p)n$ and $k=p^2n$ is affine. Thus $G_{kk}=2p^3p_2$, $E_{kk}=p^2N$, **not** $N/p^2$. Divergence of $\int ds/p^2$ at both ends produces exactly the domain and five transports. Only after rigidity is $Q=p^2\ell+Q_0$ onto. One single-valued $\psi$ is then fixed on the domain; the domain need not be all of Minkowski space (remove a point off the chord). In small6 the full inverse image of an interval was assumed. At $b=0$ the projection vanishes for any $N$. Straight chords are achronal by conformality in the open domain, not automatically after extension.

**Pointwise versus domain-wide.** Y/N/? mean holds/fails/unknown in NEC, WEC, DEC, SEC order. These are deductions under (8), not independent matter identifications. A negative null value rules out the other three by timelike approximation and DEC implying WEC.

| Example or test region | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| Only residual sign on all nulls, no full tensor | ???? | ???? | Y??? |
| Constant, punctured flat, inverse-cone patches and flat extension | YYYY | YYYY | YYYY |
| Sine on the full chart, zero coefficients | NNNN | YYYY | NNNN |
| Stated de Sitter patch and complete hyperboloid | YYYN | YYYN | YYYN |
| Nonvertex nilpotent point or sufficiently thin two-sided slab | NNNN | NNNN | YNNY |
| Entire positive component of that polynomial | NNNN | NNNN | NNNN |
| Product $w=-1$ | NNNN | NNNN | YNNY |
| Product $w=+1$ | NNNN | NNNN | YYYN |

* **Flat and sine.** The two half-lines have $m=X=N=0$, $\theta=1/\ell$, $f=F=1$; inversion pulls back $\eta$ to $q^{-2}\eta$. The endpoint $\ell=0$ is removable in the flat spacetime but not with those jets. Flat extensions preserve the sign and achronality; all curvature tests pass. For $p=2+\sin q$, $N=-2p\sin q$ changes sign on complete variable-$q$ chords. The affine measure lies between $ds/9$ and $ds$. At $\alpha=\beta=0$ the amplitudes are zero, $f=F=1$ and the derivative tests are vacuous, not evidence for slow variation. Smooth null completeness suffices for inextendibility into a connected spacetime of the same dimension: successive null geodesic steps with four independent initial frame directions give an open reachable set by the inverse function theorem. Such equivalence classes cover the extension, but uniqueness and completeness prevent an exit.
* **de Sitter.** $m=K/4$, $X=0$, giving $(1/4,1/16,1/16)$, $f=11/12$, $F=7/8$. A primitive is $-4L^2/\psi$ for $b=1$; $b=0$ lines through zero are complete. The displayed embedding has ambient square $L^2$ and induced metric $g$. Its last coordinate exceeds $-L$, so the patch is proper. $H^{(1)}=0$, $H^{(3)}=3K^2g$ gives all three negative metric multiples. The hyperboloid geodesic equation is linear with constant coefficient, hence complete and smoothly inextendible. On its cylinder each finite null segment has length below the spherical cut $\pi$, so still achronal. Parallel curvature gives infinite variation length, but $D_*\|\mathrm{Riem}\|=\sqrt{24}/48$ at the stated coefficients: this particular choice fails smaller cuts. Decreasing $K$ at fixed coefficients passes arbitrary positive cuts without providing the missing chord.
* **Nilpotent point.** At $q=0$, $R_q=-72$, $R_{qq}=96$, $\Box R=-576$, $N=30$, $\kappa=-2$ and $f=F=1$. The three tensors are $-8J,-144g-128J,144g+120J$. A timelike unit boost can make $J$ arbitrarily small or large. Trace reversal of the residual gives $-144g+120J$. More generally write $E=ag+dJ$ locally: $d>0$ and $a+dqp^2/2>0$ persist on a thin slab, proving SEC there; WEC already fails at the point. For example $|q|\le10^{-3}$ gives $0.999999<p<1.000001$, $|m|,|X|<0.00101$, hence $|R|<0.073$, $|u|,|v|<0.025$, $f>0.975$, $F>0.967$ and $N/p=32p^2+(2-40X)p_2>29$. The relative scalar test fails at the cone, and the Cartesian-frame component test is not uniform along it. Both slab ends are artificial finite-affine cuts. On the positive component the negative root is simple; $N/p\to2p_2<0$ there. At $+\infty$, $R\sim-4q^5$ and $\int^\infty dq/p^2<\infty$. Thus the continuation is incomplete but smoothly inextendible: every possible finite null exit would see unbounded scalar curvature (constant-$q$ lines and the negative-root end are complete). Use the same broken-null argument. These extra domain tests are my analytical checks, not root claims.
* **Both products.** With $w=\pm1$, $p^2=\exp(w\ell/L^2)$ gives $m=-X=w/(4L^2)$, $\kappa=-1/(2L^4)$, $f=3/4$, $F=N=0$. Amplitudes are $(3/4,3/4,0)$. Indeed $N\ge0$ here needs $F=1-2w(\alpha+\beta)/L^2\le0$, forcing $c\ge3/4$ by $|\alpha|\le cL^2/6$, $|\beta|\le cL^2/2$ **on this family only**. All-null saturation and the trace give $E=-3w g/(2L^2)$. Both $G$ and $T^Q$ have negative contraction on the normalized chord, including $w=+1$ where the radial eigenvalue is spacelike. The correction to report 3 is warranted. The hyperquadric factor and logarithmic line have complete separated equations, hence no smooth extension; achronality follows in their full conformal domains. Curvature is parallel but $D_*\|\mathrm{Riem}\|=3\sqrt{12}/8$ and (3) fails at $3/11$. Proper $Q$ range and unbounded $p$ defeat any attempted invocation of A08e.2.

The component factors above follow by counting $2d(d-1)$ squared entries for constant curvature in dimension $d=4,3$ respectively in the stated frames. With $D_*>0$, §3.4 requires length at least $\sqrt{D_*}/\epsilon$ for both orders where defined; the undivided inequalities matter at zeros. There is no minimum nonzero coefficient in the theorem. The proved lower bounds on $f,F$ are not measured minima: the full-line rigid solutions have $f=F=1$. No nonconstant example survives **all** hypotheses plus the joint cuts.

## 4. Independent source comparisons

Numbers 1–10 follow the draft; 11 is the retrieved Simon scan. I read the passages named, not just abstracts. The comparison is about equations and hypotheses, not priority.

1. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), (2.2)–(2.4), (3.2), (3.4)–(3.9) and text immediately thereafter: spacelike warp, state split, trace $-a_{\rm E}\mathcal E_4+d_{\rm tr}\Box R$ on a conformally flat metric, real scalars, Majorana spinors, vectors, no extra finite term in their quoted assignment. Their specialized vanishing $d_{\rm tr}$ is not general.
2. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040), (2.1), (2.13a,b), (4.1)–(4.3): closed Robertson–Walker conformal vacuum plus possible radiation. Same first tensor, **opposite** third tensor with a plus sign. Spin-$1/2$ weights $6,11$ correspond to Dirac counts; vector weights $12,62$.
3. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232), (2.3)–(2.11), (2.14)–(2.18), (2.27)–(2.28): point splitting/zeta versus dimensional vector coefficient $-18$ versus $+12$, finite $R^2$ shift, Euclidean integration constant, continuation to closed de Sitter. Their counterterm parameter is not the jet $\alpha$.
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), §2 (1)–(3): opposite signature, argument $-q$, metric factor $\psi^{-2}$ after translating conventions, minimally coupled scalar, not (8).
5. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2 and (4.2): complete zero-null-curvature **background** geodesic in Lemma 1, null convergence after rescaling; affine measure multiplied by the squared Weyl factor. Not a residual sign on a possibly proper flat interval. For $\alpha=0$, $T=F\kappa$ and the floor does recover convergence.
6. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (25)–(27): horizon area expansion plus derivative of log positive entropy density, Raychaudhuri and a reciprocal bound. At $\beta=0$ use their area expansion $2\theta$ and entropy multiplier $f$; the horizons and uniform $1/20$ are not shared assumptions or conclusions.
7. [Woolgar–Wylie](https://arxiv.org/html/1707.09058v2), (1.1), Definitions 1.2–1.3, Theorem 1.6(i) and next paragraph, (4.7) null case, Theorem 5.1, Lemma 5.2 and proof immediately following. With $\varphi=-\log f$ and $5-4=1$, the Hessian minus gradient square contracts to $-\ddot f/f$; weighted curvature is $(T+8\beta m\kappa)/f$. Its sign follows at $\beta=0$; it is **not** the expansion $Z$. The printed extra completeness condition omits finite five, but the proof uses weighted completeness to pass to the conformal metric. Here $d\widetilde\ell=f\,d\ell$ is complete on this chord by the floor, not globally by assumption. No global null completeness, curvature-dimension inequality or splitting follows from that comparison.
8. [Nakayama](https://arxiv.org/pdf/1211.4628v1), (2), (11)–(13) and adjacent counterterm discussion, (16)–(18): radial spatial warp, derivative coefficient set to zero, non-anomalous positivity. No use of a putative error in (15).
9. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002), §3.1 (3.5)–(3.11): radiation Robertson–Walker, lower-order substitutions through first order in $\hbar$, division by nonzero scale-factor derivative near (3.8). No such truncation or monotonicity assumption here.
10. [Santos et al.](https://arxiv.org/pdf/0708.0411), (3), (6)–(9) and text after (9): opposite perfect-fluid signature, positive derivative of the gravitational Lagrangian, Hessian in the effective null contraction. Their separate FLRW inequalities are not an equivalence with this mixed residual test.
11. [J. Z. Simon, author-hosted scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf), *Phys. Rev. D* **41**, 3720 (1990), SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`. I inspected page images: §IV p. 3725 (26), p. 3728 (43) and §V pp. 3729–30 (50) and subsequent left-column discussion. Perturbative constraints restrict to Taylor-expandable branches; (43) is the reduced oscillator and (50) a string correction, **not** the jet equation. For quantum corrections Simon explicitly distinguishes choosing perturbative constraints from treating the higher-derivative theory unconstrained; the pure vacuum $R^2$ example does not cover arbitrary matter. A08e treats the displayed inequality exactly, not as proof of the physical validity of the extra branches.

For [1]–[3], $\operatorname{tr}H^{(1)}=-6\Box R$, $\operatorname{tr}H^{(3)}=\mathcal E_4/2$. Multiplying physical stresses by $8\pi G_{\rm N}$ with $\ell_P^2=G_{\rm N}\hbar$ yields

$$
 (\alpha,\beta)/\ell_P^2=(n_s+3n_M+\chi n_v,\ n_s+11n_M/2+62n_v)/(360\pi),
$$

where $\chi=-18$ in [1] and $+12$ with $n_M=2n_D$ in [2]. A further finite $R^2$ choice shifts $\alpha$ but not $\beta$. A nonempty list has $\beta>0$, excluding the negative product assignment. For one scalar the scalar cut is $|R|\ell_P^2\le1080\pi/11$; the stated de Sitter choice has $L^2/\ell_P^2=2/(15\pi)$. Positive-product counts $(n_s,n_v)=(58,1),(13,1)$ with no fermions give numerator pairs $(40,120),(25,75)$ and $L^2/\ell_P^2=8/(9\pi),5/(9\pi)$ respectively. Replication rescales the length squared but does not reduce the dimensionless balance. This fixes neither traceless state data nor a Hadamard realization.

**Unchecked (S11a):** the APS PDF and public full-text endpoints returned 401 for Fischetti–Hartle–Hu, *Phys. Rev. D* **20**, 1757 and Anderson **28**, 271 / **29**, 615. The Starobinsky *Phys. Lett. B* **91**, 99 DOI and INIS supplied metadata only; full-text endpoints were blocked. No comparison rests on those abstracts or on secondary summaries.

## 5. Evidence revisions and formal scope

**Draft order, not inferred approval.** I retrieved the [early public draft](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/6d93a11/research/papers/lorentz-jet-rigidity.md) (`02ceaf872afdf4b28a3ffb4a2988aaf5b6a10e0874793de2aeb55c70a4dd1a10`, 10,157 bytes) and report 1 at the same revision. Their within-revision order is unknown. Reports [one](lorentz-jet-rigidity.review.md), [two](lorentz-jet-rigidity.review2.md), [three](lorentz-jet-rigidity.review3.md) hash respectively to `347fde697cc2705594c8086a91fc25e7cd0e62d716166d1fc5de9ecf871ea6c9`, `65e25abde721d88bd752652a585459a5a4014d685c2aba063a14ba2fafbfda41`, `3892695d1de783fa23ec37f6f763f02d110f4dce4654d3aef33af2c46a6be051`. All target the early bytes, not the [14,396-byte intermediate draft](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/lorentz-jet-rigidity.md) `bcb61a880f4510def43bede0f259104e248b2459d7de70dc794c4e64c4806d44` or the header digest. The intermediate text already added the sign, chord, nilpotent example and plane attribution but retained the blanket fourth-order title. I cross-checked [flat FRW](flat-frw-rigidity.md) (1), (8)–(9) at `6115e189b5a5905490e6e2e82265053adac4acdea9d6058e6b87ff297517b89d` and [Track B](non-frw-anec-counterexamples.md) §6 (26)–(29) at `14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967`. The [Track B disposition](../../logs/055-review-non-frw-anec-counterexamples.md) is separate; in particular, “sharp” is not established by the gap between the two tests.

I matched the four supplied originals to public raw texts at `ac594619384a5e967345031d24b2ecf6b5ba4809`:

| Intake and scope | SHA-256 |
|---|---|
| [small6](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/anec/round2/small6.md) §0 item 1, §1: interval preimage and kernel | `b34b73fd3065d27cf5d53da46f3dc64ade4180bca4dea185cc966f24d1534ef3` |
| [audit-G](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/anec/round2/audit-G.md) H9 lines 98–101: analytic bridge separate | `9f51da970cefcf42961b1112da032a72004162112956707b87765a274bd0eb39` |
| [small16](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/anec/round2/small16.md) §§9–10: full-chart flux comparison | `8341f24f82bf5c0eb1e7aeab0fe198de264515022afb3544337c73338399dfff` |
| [small18](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/anec/round2/small18.md) §§1–2, 5: separate two-coordinate application, later receipt | `e471634c1cd197c165577fb15c371a9c30d073fc981a17babd0b4af87c1412fd` |

The LF-inclusive first 101 lines of audit-G recover `88931b2a4d599abbb0bdf9bdaee18fef4962892ad3a6abd84a12cf7852d85443`. Historical notes, not executed scripts, are evidence of what was reported. I checked all 27 exported files for these three projects against public raw texts at the same revision, joining paginated text with the split LF, and the seven inputs per project against both checksum maps. The following are SHA-256 pairs in **Challenge → Main** order. Receipt order is by recorded completion, not proof of public publication order.

| Project and archived receipts | Statement then proof |
|---|---|
| [Plane](../proofs/anec-small-plane/Challenge.lean) → [Main](../proofs/anec-small-plane/src/Main.lean) → [88 plain, 95 paranoid](../proofs/anec-small-plane/receipts.json) | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5`<br>`e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/Challenge.lean) → [Main](../proofs/anec-small-lorentz/src/Main.lean) → [144 plain, 145 paranoid](../proofs/anec-small-lorentz/receipts.json) | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5`<br>`f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/Challenge.lean) → [Main](../proofs/anec-small-lorentz-rigid/src/Main.lean) → [223, 224, 225, 227, 230, 232 plain; 245 paranoid](../proofs/anec-small-lorentz-rigid/receipts.json) | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497`<br>`8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

* The plane proof's lines 11–181 are byte-identical to jet Main 22–192 (`c2f12db0ed71cd4b81e7f19b78274ba395a22332ec88fe2a508f9f265a06fda1` including LF), not imported. `SmallCurvaturePlane.small_curvature_plane` includes a generic first conjunct. In the jet proof it is the algebraic kernel with unit weight, $\tau=4m$, $B=2m$, $A=2(m-X)$; no screen interpretation needed.
* Jet Challenge 1–19 and 36–56 equal Main 1–19 and 215–235. `mL, XL, NL` agree exactly with (1). `LorentzClass.lorentz_class_rigid` assumes strict positivity, five `HasDerivAt` laws, cutoff, three separate absolute bounds and pointwise `NL` sign, concluding simultaneous vanishing. The second conjunct checks the identity derivative, scalar bound and sign only, despite the comment. Main 238–285 uses $p^2\,\mathrm{dfL}=\dot f$; 286–334 uses the onto primitive of **one**, not of $p^2$; 335–340 gives the witness checks. The specification `sorry` at 57 is not a Main import. [Submission 183](../../logs/008-hourly-reconciliation-2026-12-12-utc-posts-9231021.md) and [submission 254](../../logs/028-new-root-bindings.md) are historical reports, distinct from comparator IDs.
* Flux Challenge 12–23 equals Main 80–91. `LorentzRigid.lorentz_rigid` has a positive bounded $P$, bounded $\xi,\gamma,PP_r$, pointwise derivatives of $P,\xi,\Phi$ (none required of $\gamma$), flux formula, strict positive derivative **coefficient**, and both divergent primitives. The latter follow on a full line from $P\le M$. The conclusion is $P_r=0$, not the chart reduction. Main's two bounds on each half-line use the logarithm, then Young's inequality, to force zero flux.
* All eleven recorded results say accepted, exit 0, matching both hashes. Each configuration targets just the indicated theorem in Main against Challenge, Nanoda enabled, permitted axioms `propext`, `Classical.choice`, `Quot.sound`. All three toolchains say `leanprover/lean4:v4.35.0`; the nine resolved [manifest](../proofs/anec-small-lorentz/lake-manifest.json) package records agree across projects. Mathlib `inputRev` is `v4.35.0`; resolved revision, Lake request and export HEAD are `56a005855ea17e0b0958f73ec801ae140b0a1679`. This does **not** settle the recorded historical warning. See [archive limits](../proofs.md). Original logs, comparator environment, caches and pre-backfill order are unavailable here: **historical runs internal-only, not independently replayed or exactly reconstructible from these exports**. No Lean, build, comparator or evidence code was run.

**Independent A08e.2 cross-check (analytical only).** The [later summary](../../logs/025-corner-and-smallness-refinements.md) uses $N$ for the gradient square in its $12c$ estimate, not (1). In small16 §9 take $r=q$, $P=\psi$, $\xi=-\alpha R/3$, $\gamma=2\xi-8\beta m$. Differentiating $\Phi=P^3((2+\gamma)P_r-P\xi_r)$ gives

$$
 P^2 N-\Phi_r=[-6+2\alpha R+\beta(4u-2v)]P^2P_r^2.
$$

Indeed $m_rP_r-mP_{rr}=-rP_r^2P_{rr}$. This uses no $\beta/\alpha$ when $\alpha=0$. The departure of the bracket from $-6$ is bounded by both $8c$ and $(6+8|\alpha/\beta|)c$ using $R=3u+v$ when $\beta\ne0$. Thus the **strict** cutoff gives the required positive margin. For an independent derivative bound put $Y=PP_r$. Then $rY_r-Y=X-m$, so $|(Y/r)_r|\le5c/(12|\beta|r^2)$ off zero. On each infinite tail $Y/r$ has a finite limit, necessarily zero: otherwise $(P^2)_r=2Y$ gives quadratic growth or eventual negativity. Integrating from the corresponding infinite end gives $|\beta Y|\le5c/12$, also at zero by continuity. This suffices on the bounded full profile without importing the historical gradient estimate. The ratio-dependent refinement in §9.3 can exceed the coarser $3/4$ summary in §10.1. Small18 §2.1 uses a **different** argument $-2su$ and margin $6-26c/3$; its $9/13$ is not a Lorentz-jet cutoff. None of these reductions is part of the flux or jet declaration.

## 6. Attached independent calculation

**Command:** `python3 -` with the block on stdin, Python 3 standard library, assertions enabled. I ran my own block in isolated Python eval. No file input. I used $\eta=-2\,dU\,dV+dY^2+dZ^2$ at $(q,-1/2,0,0)$, so $n=\partial_U$ has $b=1$. The five supplied jets are ordinary derivatives of a local positive profile at that argument. Sparse monomials are sorted coordinate-index tuples. The inverse is expanded through degree four, connection through three, Ricci through two; this suffices for the Hessian of the trace. The code compares **all** residual components, two derivative identities and the separate flux formula. Rows are the nonvertex nilpotent point, de Sitter, both products at unit length, and two generic mixed jets, not global solutions. Columns: $q,R,\kappa,E_{kk},\operatorname{tr}_g E$. These are exact point checks, not numerical bounds, a universal symbolic proof or a Lean verification. I inspected but did not execute the draft's SymPy recipe.

```python
from fractions import Fraction as F
from math import factorial
I=range(4); swap=(1,0,2,3); sign=(-1,-1,1,1)
def t(i,j): return sign[i] if swap[i]==j else 0
def add(*terms):
    out={}
    for c,P in terms:
        for m,v in P.items(): out[m]=out.get(m,0)+c*v
    return {m:v for m,v in out.items() if v}
def mul(P,Q,order):
    out={}
    for i,a in P.items():
        for j,b in Q.items():
            if len(i)+len(j)<=order:
                m=tuple(sorted(i+j));out[m]=out.get(m,0)+a*b
    return out
def d(P,i):
    return {k[:k.index(i)]+k[k.index(i)+1:]:v*k.count(i) for k,v in P.items() if i in k}
def val(P):return P.get((),F(0))
def check(q,jets,a,b):
    p,r,s,l,o=map(F,jets); a,b=F(a),F(b)
    # Increment of -2UV+Y^2+Z^2 around (q,-1/2,0,0)
    z={(0,):1,(1,):-2*q,(0,1):-2,(2,2):1,(3,3):1}
    one={():F(1)}; powers=[one]
    for _ in I:powers.append(mul(powers[-1],z,4))
    P=add(*[(F(j)/factorial(i),powers[i]) for i,j in enumerate(jets)])
    h=mul(P,P,4); u=add((1,one),(-1/p**2,h)); w=one
    for _ in I:w=add((1,one),(1,mul(u,w,4)))
    w=add((1/p**2,w));assert add((1,mul(h,w,4)),(-1,one))=={}
    # Levi-Civita connection from g=w*t, inverse=h*t (t is self-inverse)
    C={}
    for i in I:
        for j in I:
            for k in I:
                m=swap[k]
                A=add((t(i,m),d(w,j)),(t(j,m),d(w,i)),(-t(i,j),d(w,m)))
                C[k,i,j]=mul(add((F(sign[k],2),h)),A,3)
    B={}
    for i in I:
        for j in I:
            terms=[]
            for k in I:
                terms.extend([(1,d(C[k,i,j],k)),(-1,d(C[k,i,k],j))])
                for m in I:
                    terms.extend([(1,mul(C[k,k,m],C[m,i,j],2)),(-1,mul(C[k,j,m],C[m,i,k],2))])
            B[i,j]=add(*terms)
    R=mul(h,add(*[(sign[i],B[i,swap[i]]) for i in I]),2)
    A={ij:val(v) for ij,v in B.items()};R0=val(R)
    H={(i,j):val(d(d(R,i),j))-sum(val(C[k,i,j])*val(d(R,k)) for k in I) for i in I for j in I}
    tr=lambda M:p**2*sum(sign[i]*M[i,swap[i]] for i in I)
    L={(i,j):p**2*sum(sign[k]*A[i,k]*A[swap[k],j] for k in I) for i in I for j in I}
    m=p*r-q*r*r;X=q*p*s;N=8*a*p**3*(q*o+4*l)+p*(2+16*(a-b)*m-40*a*X)*s
    assert R0==48*m+24*X
    y=(F(1,2),-q,0,0); E={}
    for i,j in A:
        g=t(i,j)/p**2; c=A[i,j]
        assert c==(12*m+4*X)*g+8*s*y[i]*y[j]/p
        H1=2*H[i,j]-2*g*tr(H)+g*R0**2/2-2*R0*c
        H3=L[i,j]-2*R0*c/3-g*tr(L)/2+g*R0**2/4
        E[i,j]=c-R0*g/2+a*H1/6+b*H3
    assert tr(E)==-R0-a*tr(H)+b*(R0**2/3-tr(L))
    assert all(E[i,j]==((tr(E)/4-q*N)*t(i,j)+4*N*y[i]*y[j])/p**2 for i,j in E)
    f=1-a*R0/3;df=-a*val(d(R,0))/3;ddf=-a*val(d(d(R,0),0))/3
    kappa=2*p**3*s; theta=-p*r; dm=(p-2*q*r)*s
    assert p**2*(p**2*ddf+2*p*r*df)==(f-8*b*m)*kappa-p**2*N
    assert p**2*(-(r*r+p*s)*m+theta*dm)==-m*kappa-(m-X)*theta**2
    gam=2*(f-1)-8*b*m; dg=2*df-8*b*dm
    dp=3*p*p*r*((2+gam)*r-p*df)+p**3*((2+gam)*s+dg*r-r*df-p*ddf)
    assert p*p*N-dp==(-6+2*a*R0+b*(24*m-8*X))*p*p*r*r
    print(q,R0,kappa,p**4*E[0,0],tr(E))
check(0,(1,0,-1,1,0),1,1)
check(0,(1,F(1,4),0,0,0),F(1,48),F(1,48))
for w in (-1,1):
    check(w,(1,F(w,2),F(-1,4),F(3*w,8),F(-15,16)),F(w,8),F(3*w,8))
check(-2,(3,-1,2,4,-5),F(-1,7),F(2,11))
check(3,(2,1,-1,2,7),F(5,9),F(-1,5))
```

Observed output:

```text
0 0 -2 30 576
0 12 0 0 -47/4
-1 -6 -1/2 0 6
1 6 -1/2 0 -6
-2 -336 108 -115884/11 -1687920/77
3 -192 -16 141232/45 -102784/5
```
