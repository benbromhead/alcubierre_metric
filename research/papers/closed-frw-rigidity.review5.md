# A07d v3 · independent physical-relevance report

<!-- review: physics 6d64882e35691862b11a75adb4efcab3ea05eb1eed143bfe08a6930b365c44be -->

**Agent verdict: HOLD for revision.** The calibration supports a conditional result for the prescribed residual. It does not select a physical vacuum, a perturbatively acceptable branch or a general matter source. I found a wrong asymptotic curvature sign and a false statement about extrema, not a counterexample to the scalar theorem. The full positive cosine gives arbitrarily small, slowly varying curvature and **zero**, not negative, geometric ANEC. This is an agent assessment, not peer review, checker replay or sign-off. **Independent human QFT-on-curved-spacetime specialist review is required before submission.**

## 1. Revision lock and findings

SHA-256 of bytes inspected:

| Evidence | Digest |
|---|---|
| [Draft v3](closed-frw-rigidity.md) | `6d64882e35691862b11a75adb4efcab3ea05eb1eed143bfe08a6930b365c44be` |
| Original checkout v2 | `410906ff82525a26350dec7e8b19b077cc27db8bab2dba06b206f6235fec5406` |
| v1 reviewed in [1](closed-frw-rigidity.review.md), [2](closed-frw-rigidity.review2.md), [3](closed-frw-rigidity.review3.md) | `4e1524e1be2763b73382406f0decedd0758e1c27c6bfd7ce13f094160efabeb7` |
| Report 1 | `ea1aff1f01c0790e439e6f6831b90be22cfaf52f9eefa7f037eb5a3ca9df0021` |
| Report 2 | `4741c07948f23c78d2e0a7adafe28f1f2459e1bda0f47e774f2be17fdd45fca1` |
| Report 3 | `d4d68bfae0ad02bb969d132cb481a71bf3b9b98cfdc6fb5662a5a5b8ae93815e` |
| [Request register](../../DISCOVERIES.md), first read / later minor-item check (live file) | `774773b2aa023b71eda36f10e10148121d881c4781c79eea576ac00d5a3436d3` / `99e919d03060adfe3b0171e7e49f74be89c796690fb2536e7017982c2ad6f5a1` |
| [FRW comparison](frw-classification.md) §§2–4 / [Track A](frw-anec-classification.md) map and §4.3 | `e26a754dad898ee5a457a6cc0f75635c835955a495e1e7c36ce13d6f07e42f5c` / `81a63e388cc797980ce050412bde4d1318af48a2074fa1aed415fd876b34babe` |

**R16v3P1 — correct §5, last paragraph.** In the indicated units, with $x=\eta^2$,
$$R=6(v^2+2u^2-vz)=18-48x-90x^2+108x^3+6x^4.$$
Thus $R\sim +6\eta^8$, **not** $-6\eta^8$. The negative value at $\eta=1$ is not the asymptote. The divergence and compact-slab argument for $C^2$ inextendibility survive. $F=1+2Y$ tends to $-\infty$; $f=1+R/3$ instead tends to $+\infty$ and is already $-1$ at $\eta=1$. Its global minimum is at the unique positive root in $x$ of $8x^3+108x^2-60x-16=0$ (one sign change and opposite signs at 0 and 1).

**R16v3P2 — correct §5, “not extrema.”** All six tabulated center entries **are** attained extrema on the stated cut. In order $(\rho_G,P_G,\rho_Q,P_Q,\rho_D,P_D)$ they are minima, minima, minima, maxima, maxima, minima, respectively. The exact derivative enclosures in §7 establish this without sampling. Say “center evaluations; signs on the entire interval are justified separately,” or give the extrema with proof. In fact $A=18$ there: $R$ decreases in $x$, while the two weighted Ricci eigenvalues are below 13 in absolute value. The open-end infima of $F,f$ are their polynomial values at $x=10^{-4}$, not attained minima.

**R16v3P3 — qualify §4’s “preserving all local signs and bounds below.”** Correct for the default $K=0$ and the curvature tests, not arbitrary state shifts. Take $\alpha=\beta=0$, $K=-12/h^2$. On the cosine the actual residual obeys NEC everywhere. Its SEC is $12h^2\cos^4\eta\ge3h^2$, true on $(-\pi/4,\pi/4)$ and false near both poles of the extension. This is an algebraic split, not a claim of a state with negative radiation. The later pointwise tests are correct; it is those **formulas**, not necessarily their truth values, that extend.

**R16v3P4 — separate admission from stress and branch selection (§4, §6 [11,13]).** Changing the vector weight to $+12$ loses the unshifted $\alpha\le0$ admission for every nonempty list. It does **not** change the $K=0$ cosine stress at fixed $h,\beta$: $H^{(1)}=0$. Qualify “does not yield the same examples” accordingly. Similarly $-1/\alpha$ is a mass-squared parameter of the $\beta=0$ trace operator with the trace source held fixed, not a physical spectrum inferred from a freely defined $D$. The fixed-source check below shows why positive $F$ is not a branch criterion.

**R16v3P5 — synthesis handoff, not an error in v3’s formal statement.** [Track A, table row 4 and §4.3](frw-anec-classification.md#43-closed-frw-two-end-quartic-calibration-for-alpha-le-0-a07d-and-hardy-refinement-a07j) must pair $Q_s$ with the **shifted** limits, and not call both tests “purely” a $KX<1$ bound. Clause 5 also controls $v^2(1+T^2)$ and has a coefficient condition. Do not transfer the local $\chi=\beta/b$ into the Track A field-count formula where $\chi$ names the vector weight. No sibling approval here.

## 2. What the physical application actually establishes

For $(-+++)$ with full round spatial sections, $\partial_t=v\partial_\eta$ gives $H=-u$, $\dot H=-vz$, $\dot X=2HY$. The time and spatial mixed Ricci eigenvalues are $3(X+Y)$ and $3X+Y$. Their difference in spatial-minus-time order is $-2Y$. The null Hessian of a homogeneous scalar divided by $(l^t)^2$ is $\ddot R-H\dot R$. These imply $H^{(3)}_{ll}/(l^t)^2=4XY$ and $D_{ll}/(l^t)^2=-2FY+2\alpha r'$ with $r=v\dot U$. No division by $H$ at a bounce. The metric-to-tensor block in §2 is reproducible in principle (independent diagonal metric components, spatial patch, off-diagonal checks and chain rule); I did **not** execute evidence code. My different lapse/trace reduction is below. Neither computation is a Lean certificate.

With the signs of (3), the model trace is $\alpha\Box R-\beta E_4/2$. The difference between two conserved isotropic tensors with equal trace has $P=\rho/3$, $\rho a^4=K$. The shift subtracts $4K/(3a^4)$ from actual residual NEC. For $K\ge0$ actual NEC implies the premise and hence the cosine under the other hypotheses, contradicting actual NEC for $K>0$. For $K<0$ the implication reverses; the theorem cannot simply be reused. Trace matching, conformal flatness and conservation alone supply neither a global state nor $K=0$. Invariance would eliminate a traceless invariant difference on de Sitter; transporting that conclusion requires more than a state name. **A13b remains conditional**: an aligned commutator and wavefront prescription, Ward identities, field-specific conserved ambiguity, control of the massless limit, and compatibility of state transport with the global closed geometry are separate inputs. A flat-slicing or cone result is not that proof.

### Units, scheme and amplitude

$\hbar=c=1$, $\ell_P^2=G_N$; all source densities here include $8\pi G_N$. Thus $\alpha,\beta,K$ carry $L^2$ and $\rho,N,R$ carry $L^{-2}$. Multiplying the trace coefficients $(d_E,2a_E)$ by $8\pi G_N$ gives the weights $(1,3,-18)$ and $(1,11/2,62)$ per real scalar, Majorana fermion and vector in $\ell_P^2/(360\pi)$ units; double the fermion entries for Dirac. A single scalar is outside this sign hypothesis. $\delta I_2/\delta g^{ab}=-\sqrt{-g}H^{(1)}_{ab}$ gives $2\kappa H^{(1)}$ for the Lorentzian source term $+\kappa I_2$, whence $\Delta\alpha=-96\pi G_N\kappa$, or $-48\pi G_N\alpha_0$ for a half coefficient. **A09b.4 corrected here.** To mimic $+12\to-18$ requires $\kappa=n_v/(1152\pi^2)$, with compensation if changing which side carries the term. This is not a change to the Euler coefficient.

For a strict calibrated cosine $Ch^2<1/2$. With no shift and a nonempty list, $\beta>0$, $\alpha/\beta\ge-9/31$, $C/\beta\ge26/31$, so $\beta h^2<31/52$ and $\rho_D/\rho_G>21/52$. This uses the strict test, not every de Sitter identity or the weak endpoint. $D=-3h^2(1-\beta h^2)g$ is realizable by a source cosmological constant of that value. It is not automatically the stress of a specified classical sector. A fixed source $D=-\Lambda g$ requires
$$y(1-y)=\beta\Lambda/3,\qquad y=\beta h^2.$$
For the unshifted vector ratio choose $\beta\Lambda=297/400$. Both $y=9/20$ and $11/20$ pass the strict test ($Ch^2=26y/31$) with the **same** source and $F>1/2$. The larger root has no finite classical limit as $\beta\to0$ at fixed $\Lambda$. Both have $A=(108/31)y>9/11$. Compare [11] (4.6a,b) and the text after it, not just (4.5). A zero residual needs $y=1$, $\alpha/\beta<-3/8$, $A>9/2$; in HHR notation this requires $\alpha_{\rm HHR}<-3/16$. $R\ell_P^2=4320\pi/(n_s+11n_M/2+62n_v)$ can then be small only with a large denominator. None of these branch tests controls fluctuations, omitted terms or stability.

For one unshifted vector the coefficient lengths are $0.12616\ell_P$ and $0.23414\ell_P$ (rounded). With $e=(h\ell_P)^2/(360\pi)$ the exact extrema are $f=1+72e$, $F=1-52e$, $2\beta X=124e$, $A=216e$. At $h\ell_P=10^{-3},10^{-2}$ the results in §7 agree with the draft, $R\ell_P^2=12(h\ell_P)^2$ and all curvature derivatives vanish on both cuts and extension. These are true extrema; $D_i=0$ also uses the explicit zero-profile convention. This is saturation at small amplitude and slow variation, not a negative integral.

### Energy tests, realization and domains

The following tuples are **NEC/WEC/DEC/SEC**, with `+` pass, `0` saturated NEC, `−` fail. Before rigidity, apart from the assumed residual NEC, no uniform signs for the other individual tests follow just from naming a residual; unspecified quantum states are unknown, not failed.

| Geometry, $K=0$ | $G$ | $T^Q$ | $D$ |
|---|---|---|---|
| Positive cosine, full or cut | `0++−` | $0,\ \beta\ge0,\ \beta\ge0,\ \beta\le0$ | $0,\ y\le1,\ y\le1,\ y\ge1$ |
| Static one-limit case and extension | `++++` | `0+++` | `++++` |
| Static no-bracket case and extension | `++++` | `++++` | `+++−` |
| Polynomial cut | `−−−−` | `−−−−` | `+−−+` |
| Polynomial all real $\eta$, global tests | `−−−−` | `−−−−` | `−−−−` |

On the cosine each base density $d$ has $P=-d$. Add $w$ to that density and $w/3$ to its pressure. NEC requires $w\ge0$; additionally WEC requires $d+w\ge0$, DEC $d+w/3\ge0$, SEC $w\ge d$. Take $w=\pm Kh^4\cos^4\eta$ respectively for model and residual; $G$ unchanged. The sign change in P3 is one consequence. No separate state or equation of state follows from the residual. For the **specific** strictly positive $N$ cuts one can reconstruct an absorbed canonical homogeneous scalar locally: $\dot\phi=\sqrt N$, $V(\phi(t))=\rho_D-N/2$. Conservation gives its field equation since $\dot\phi\ne0$. The static potentials are $2,13/8$ in the example units; the polynomial has $V(0)=-25$ with the field origin chosen at the center. This does not realize $T^Q$, a fixed common potential, or the polynomial beyond the NEC failure.

* The unit sphere cut distance is $\pi$; for conformal height at most $\pi$ each interior great-circle arc is minimizing, whereas a timelike competitor travels strictly less than its duration. Compactness and bounded conformal speed make the full-sphere slices Cauchy even on finite cuts. A spatial chart omitting a pole is not that spacetime. With $a\,dt/d\lambda=1$, the cosine has $\lambda=h^{-2}\tan\eta+\mathrm{const}$. The symmetric cut has span $2/h^2$; the one-pole cut has just one infinite tail. Both embed smoothly as proper open images, not proper maps. Their vanishing $B$ limits do not supply two infinite tails. On the full sphere and full cosine, $a\ge1/h$ and conserved $J$ bound both velocities on finite affine intervals for **all** norm signs. Compact slabs then permit geodesic continuation. A proper connected same-dimensional $C^2$ extension would give a short geodesic to a boundary point in a convex normal neighborhood, contradicting completeness. No rough-extension conclusion required.
* Both static cuts have finite tails, extend to complete static products with the same signs and lose null-line achronality on long arcs. The product completeness also excludes a proper $C^2$ extension. In order, $(A,\min f,\min F,\max 2\beta X)=(0,1,1,0),(3/4,1,1/4,3/4)$, $D_1=D_2=0$ on every nonzero length; both pass the chosen joint test but the second misses a half-unit floor. $R\ell_P^2=6(\ell_P/L_0)^2$. The second is not a one-field perturbative example: $n$ copies of $(18,0,1)$ give $\alpha=0$ and the required $\beta$ at $L_0^2=16n\ell_P^2/(27\pi)$, about $5.30$ million copies for $L_0\simeq10^3\ell_P$, by trace alone.
* On the polynomial cut $Y$ decreases from 1, $F=1+2Y>2.996$, $f>6.99$, $\sup 2\beta X=4X(10^{-4})$ in $x$ notation. $\dot Y/\eta=-24+68x-128x^2+96x^3-52x^4-8x^5$, so $0.239<D_1(L_0)\le0.24$ by the end limit and triangle bound on the correction. $24\le D_2(L_0)<24.1$ by §7. Multiply by $(L/L_0)^i$ at $L=\sqrt{2}L_0,\ell_P$. Reducing Planck curvature cannot make the coefficient-length or amplitude tests pass. $\alpha/\beta=-1/2$ needs a shift in (7); e.g. $n$ vectors give $L_0^2=31n\ell_P^2/(360\pi)$ and need $\Delta\alpha=-13n\ell_P^2/(360\pi)$. The cut is achronal along null arcs, incomplete and extendible. On the natural full cylinder $N(1)=-1582$ while $G,T^Q$ already fail NEC at zero. It is globally hyperbolic, loses long-arc achronality, has finite cosmic and null tails ($v\sim\eta^4$), unbounded amplitude and no finite variation norm. A new boundary sequence would escape all compact slabs, contradicting bounded scalar curvature at a regular extension point by P1. Incompleteness is not the reason for inextendibility.

## 3. Boundary and shifted tests on the actual draft

The quartic derivative cancels the $z$ term of $XY$ and leaves $-W^2\Xi/3$. The two one-sided limits squeeze monotone $B$ without assuming continuous $j'$. Strictness kills $W$; differentiating $W=0$ then gives $Y=0$ even at $\alpha=0$. Only division by the interior cosine is needed. For the analytical weak argument, equality on a nonzero-$W$ patch and $B=0$ force $u/v=2T+3/T$ after restricting to $vT\ne0$, incompatible with constant $\Xi$ for $v\propto\sin^3\eta/\cos^2\eta$. The static tests refute omitting a limit or the whole bound, not this weak variant.

At regular ends $v=O(d)$ and $vT=O(1)$, so $r=v(\dot Y+4HY)$, $Q$, $vW$ and $v^2W^2T$ vanish. Bounded $X$ and infinite affine tails imply zero profile limits but not derivative control. With both limits, the arcsine argument gives $\Xi\le6S_X$ (attained on a cosine), **not** $6X$ pointwise. The eigenvalue test $C\Xi\le8c_1$ follows from $2X=\lambda_s-\lambda_t/3$. For A07d.2, a maximum with $H=0$ has $\dot H(\dot H-X)\le0$, so $\lambda_s\ge2X$; with $H\ne0$ it has $Y=0$. At escaping penalized maxima $H^2\to S_X>0$ and $\dot X\to0$ force $Y\to0$. Thus $2\beta S_X\le A$ and the stated strict range $2<\chi<36/7$ is sufficient, with only a weak estimate at its endpoint. This does not require small derivatives beyond the end hypotheses.

For A07j, differentiating the extra term using $vW'=vTW-Y$ gives (6); $s=0$ recovers (2). WEC at $H=0$ uses $YU\ge-X^2$; otherwise $Y=0$ and $H\dot U\le0$ at a maximum. The escaping estimate uses $H\dot U=\ddot X/2-\dot H Y+4H^2Y$ with bounded $\dot H$. This gives the printed upper bounds. For the two convex comparisons the endpoint pairs of coefficients divided by $b$ are respectively $(-9/10,6/17),(53/50,34817/23670)$ and $(24/25,50773/34200),(5/4,7/4)$. The squared-affine over positive affine term is convex. The second test uses **both** bounds via (5); the noncosine lower bound is on $bS_X$, not the smaller ratio supremum. The draft's stated sufficient ranges survive. A purely local maximum calculation does not exhaust the global strip information; see §6 separately.

## 4. Primary-text comparisons

Numbers below refer to §6 of the draft. I opened the indicated full texts, using visually rendered pages for scans. These comparisons do not establish novelty.

| Sources and locations | Check and limits |
|---|---|
| [1](https://arxiv.org/pdf/gr-qc/0007021v2#page=11) Cor. 1 and following paragraph; [2](https://arxiv.org/pdf/hep-th/0202094v3#page=16) §5.2, Fig. 6 | Eventual visibility requires global hyperbolicity, compact Cauchy surface, null completeness, geometric convergence **and genericity**. De Sitter is nongeneric and square, unlike the tall comparison. A strip of height at most $\pi$ already has causal content. |
| [3](https://arxiv.org/pdf/math/9909158v1#page=16) Thm 4.1; [4](https://arxiv.org/pdf/gr-qc/0703131v1#page=3) Thms 1.2, 3.7, 4.1 and A–D, (4.2) | Null completeness, geometric convergence and a line yield a totally geodesic achronal null hypersurface, not global de Sitter. In the four-dimensional globally hyperbolic asymptotically de Sitter comparison, a line connecting infinities and positive-$\Lambda$ vacuum or restricted matter give an **open subset containing a Cauchy surface**. DEC, trace sign near infinity, null saturation forcing zero tensor and falloff are not residual NEC. Nonzero vacuum matter fails C; maximal vacuum development is extra. |
| [5](https://arxiv.org/pdf/2106.09037v1#page=8) Thms 1–2; [6](https://arxiv.org/pdf/2605.18965v2#page=8) (2.3)–(2.6), (5.7)–(5.9) | Full-strip $\log(\cos\eta/v)$ bounded and rescaled geometric NCC suffice on complete connected zero-null-curvature de Sitter; a lower bound suffices with both null complete. This is not residual NEC. The total affine average uses independent ends; closed cosh already saturates, flat cosh has negative null sum. |
| [7](https://arxiv.org/pdf/0712.2786v3#page=10) (3.2), (3.4)–(3.9) and next paragraph; [8](https://arxiv.org/pdf/hep-th/0010232v4#page=7) (2.3)–(2.11), (2.16)–(2.19), (2.22), (2.27)–(2.28) | Trace-free freedom, Euler sign, Majorana vs Dirac factors and $-18$ vs $+12$ match. Wall boundary reasoning is not a closed state prescription. HHR’s Euclidean coefficient gives $d=\alpha_{\rm HHR}N_{\rm rank}^2/(16\pi^2)$, hence $\alpha/\beta=2\alpha_{\rm HHR}$ by trace. Pole regularity fixes their integration constant to $\alpha_{\rm HHR}/2$ before continuation to cosh, not via these $B$ limits. |
| [9](https://arxiv.org/pdf/1607.01699v5#page=12) (2.5)–(2.15); [10](https://arxiv.org/pdf/0910.5925v2#page=7) (27)–(33), (41)–(42); [11](https://arxiv.org/pdf/2308.11040v1#page=9) (2.13a,b), (4.1)–(4.6) | [9] is flat with a half action coefficient and effective pair $8\pi(-6\alpha_C,6\beta_C)$ at $G_N=1$. [10] distinguishes transformed excited states and anomaly-only violations from Minkowski; $\gamma=-2\beta_{\rm UO}>0$ gives positive equal weights; the Hessian drops only with an integrated boundary argument. [11] gives the same first and opposite third tensor, closed conformal vacuum plus radiation, $+12$ and the two fixed-source roots. |
| [12](https://arxiv.org/pdf/gr-qc/9211002v1#page=14) (2.11)–(2.13), §3.1 (3.6)–(3.11), §3.2 (3.12)–(3.15); [13](https://arxiv.org/pdf/0708.0411v2#page=3) (6)–(9), (15a); [14](https://arxiv.org/pdf/2402.18785#page=5) (6)–(10) | First-order reduction in $\hbar$ is not the retained law; (3.8) divides by nonzero $\dot a$. S11b.1: expanding (3.12) gives $-\widetilde\alpha_3/a_0^6$ rather than (3.14)’s plus. No use here; journal comparison unchecked. Metric Jordan $f'>0$, separate null matter and Hessian tests and opposite displayed flat $R$ sign differ from the combined projection for $R-\alpha R^2/6$. Gauge trace adds $a^{-4}\log(a/a_0)$, not just radiation. |
| [15a](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) p. 3730, §§V–VI; [15b](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6) p. 3313 (18)–(24); [15c](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) pp. 1954, 1957–58 (6)–(9), (30)–(38) | Small perturbations exclude radically different solutions; this is not automatic for every quantum correction. The flat linearized discussion is not FRW stability. In (9) the derivative bracket is $2H\dot U-YU$, giving $\alpha=6(\alpha_S+\beta_S)$ and $\beta=-\gamma_S$. The particle-free expandable branch has $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ through first order, not the extra branch. S11b.2 confirmed visually. |
| [16](http://jetpletters.ru/ps/1520/article_23236.pdf#page=1) pp. 438–39, (1)–(4) | Opposite signature; photon $62,-18$ and scales $360\pi/(G_N k_2),-360\pi/(G_N k_3)$ agree. Nonlocal polarization enters the perturbation treatment, absent from this local scalar law. |

A13b cross-check: [Belokogne–Folacci](https://arxiv.org/pdf/1512.06326) §IV D–E (129)–(131) take a vector-sector massless limit, give the Maxwell trace and discuss conserved ambiguity. On conformally flat metrics (130) reduces to $(-\Box R/20-31 E_4/360)/(8\pi^2)$, consistent with the $-18,62$ convention. [Hollands](https://arxiv.org/pdf/0705.3340) (119)–(122), (300)–(301), Thm 4 specifies first covector in the positive cone and compatible scalar/vector two-point functions on $D(U)$ with geometric/topological hypotheses on $U$. Neither establishes the proposed transported global vacuum, a Dirac prescription or positivity of arbitrary $K$.

**S11a partial, not cleared.** [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 lower entry, visually read (SHA-256 `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`): the lower limit in (3.3) is the beginning time; the corrected finite-probability statement singles out a time-symmetric bounce ACS for **their** $\beta/\alpha>3$. This is not an A07j threshold. No conversion or priority inference without the original. [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned HTTP 401; [Starobinsky 1980](https://www.sciencedirect.com/science/article/pii/037026938090670X) HTTP 403, DOI metadata only. Unchecked at equation level. Neither abstracts nor [16] substitute for these texts.

**Post-intake A13b.1–2 lead, not evidence for a new v3 conclusion.** The register attributes the extension argument to task 879 (`hadamard4.md`, reported digest `7a1047a803530515bdcb62c0588a3a8920bfb99b9b9ecc6687327be45f524ee0`; internal note not independently available here). I checked [Brunetti–Guido–Longo §1 (1.6)–(1.7), Lemma 1.9 and Cor. 2.2](https://arxiv.org/pdf/funct-an/9302008#page=12): local covariance, an invariant cyclic vector and positive energy are **inputs** to extension to the cover. Uniqueness of the implementing representation from the modular data does not identify a state in another representation. For the Maxwell field-strength net and even Dirac subnet, supply the free-net hypotheses and an intertwining identification of the concrete Einstein-static time generator, Fock vacuum and renormalized stress. Keep the Ward/subtraction and transport checks separate. The de Sitter invariance route to $K=0$ remains conditional.

## 5. Export, chronology and request dispositions

I compared anonymous raw downloads at [e23beb54](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs) to the local text exports: all nine files per project matched, all seven input hashes matched both checksum lists and the receipt maps, and each accepted record bound the actual Challenge/Main pair. The draft there was **v2**, not v3.

| Project | Challenge SHA-256 | Main SHA-256 | Plain / paranoid, finish UTC, 2026-12-12 |
|---|---|---|---|
| [A07d](../proofs/anec-m2-gh-6/) | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` | `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` | 146 05:53:17 / 148 05:57:32 |
| [A07j](../proofs/anec-m2-gh-7/) | `2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8` | `d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22` | 160 07:14:03 / 167 07:54:35 |

Definitions and theorem types agree textually within each pair. Challenge is a specification, not the proof. A07d 12–32, 49–72 versus Main 236–280: `Yc,Xc,rc,Nc,Bc` map to $Y,X,r,N,B$ including `deriv rc`; `Ioo`, the interior jets, strict sign test and global residual inequality, right/left filters and **separate** interior-end implications match. No $v>0$, geometry, arbitrary matter, weak inequality or averaged-energy conclusion is checked. The cosine and automatic-sign conjuncts are universal. A07j Challenge 62–95 versus Main from 246 uses `wj,Qs,B2`, arbitrary shift, shifted limits and two distinct algebraic tests; no WEC range or A07d.2 is certified.

Lean `leanprover/lean4:v4.35.0`, both implicit options false, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` in both Lake requirements, resolved manifests and export heads. The two nine-package pin lists match, including all eight inherited revisions. `inputRev` tag `v4.35.0` differs from the requested commit string, not the resolved hash. Configs compare `Challenge` with `Main`, roots `ClosedRigid.closed_rigid` / `ClosedRigid2.closed_rigid2`, nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. Records say accepted exit 0, run-file config, matched build sidecar, `nanoda`, `lean-default`, plus `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron` in paranoid mode. These are recorded fields, not signed historical attestations.

I checked public commit times, file digests and predecessor paths: [v1 and report 1](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) 06:17:31 → [reports 2–3](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) 08:25:07 → [both Challenges and both solutions together](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) 09:11:40 → [v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) 19:14:16. Earlier internal creation/submission 184 comes from report 2 only. No public challenge-first sequence. [Replay instructions](../proofs.md) matched the public copy. No proof jobs run. Raw historical runs, actual historical checker and dependency bytes and pre-backfill history are internal-only or unavailable, **not publicly replayable as a historical execution**. Public inputs permit attempting a fresh comparison; an independent clean replay remains outstanding.

| Request | Disposition on these bytes |
|---|---|
| R16a | Addressed: 1111/1180 explicitly board references only, not authenticated here. |
| R16b, R16c, R16d | Addressed respectively by height/genericity, achronality versus completeness plus open-subset scope, and bounded rescaling comparisons. Retain P3’s qualification. |
| R16e, R16P3 | Addressed: two zero limits and finite supremum, not pointwise substitution; affine converse needs bounded $X$. |
| R16f | Addressed: strip, signs, strict test and automatic case, both limits, possible cuts and numerical regime in abstract. |
| R16P1, R16P2 | Residual/state distinction, radiation and strict unshifted fraction supported. Retain P3–P4 and A13b caveats. |
| A07d.1, A07d.2, A07j, A09b.4 | Weak argument, regular-end bound and shifted ranges analytical as labeled; half/full action conversion corrected. See §6 only for a separate lead. |
| R1, S12b | Partial: public files and tensor recipe present, historical limitations and no independent clean replay as above. |
| R2, R3 | Numerical scales and simultaneous diagnostic supported for this draft; no EFT guarantee. P1–P2 affect the polynomial discussion. No A02 disposition. |
| R4, R5, R6 | Cuts, extension, full sphere, residual and energy tables checked here, subject to P1–P3. No A01/A02 disposition. |
| R7, S10a, S10b | Keep one flat-first synthesis with this subsidiary scalar argument, dictionary and explicit open cells. Full hypothesis map remains synthesis work; P5. |
| R9, S10c, S10d, S10e | Cosmology, not warp/P05 or a pipeline claim. Local terminology, notation table and numbered comparisons largely work; use P4–P5 for precise meanings across the shared template. |
| S11a, S11b, S11b.1, S11b.2 | Partial originals; accessible comparisons checked; no disputed flat numerical correction imported; Simon scans readable. |
| S12a, S12c, R8 | This is the physics calculation only. Require separate same-digest correctness review, recheck revisions and obtain human specialist review before submission. |

Numbered mapping: S10.1 → R3; .2 → S10a/R7; .3 → S10c/R9; .4 → R1/S12b; .5 → S12a–c/R8; .6 → R2; .7 → S10d; .8 → S10e; .9 → S11a–b; .10 → S10c. No automatic closure of sibling requests.

## 6. Separate ledger-only lead — not part of v3 or its verdict

The proposed maximum argument survives. Suppose the regular positive strip has both zero profile limits and $S=S_X$. For each $m>\sqrt S$ the **two-point** Lipschitz estimate for $\arcsin(v/m)$ extends to the closed interval. Pass pointwise to the limit in each inequality; this avoids differentiating at $v=\sqrt S$. If $X=S$ at $H=0$, then $u=0$, $v=\sqrt S$ there. The limiting angle goes from 0 to $\pi/2$ to 0. Each side needs at least $\pi/2$, so both must be exactly that long, the maximum at 0 and the endpoints at the poles. The upper cone from each endpoint and lower cone from the peak coincide everywhere. Thus $v=\sqrt S\cos\eta$ on both halves. Multiple bounces cannot evade this argument.

For a **noncosine** only the other two supremum cases of §3 remain. In either, $Y=0$ or $Y\to0$, $H\dot U\le0$ or $\limsup H\dot U\le0$, giving $\beta S\le1$ under WEC and independently $3\beta S\le A$ for $\beta>0$. Thus the hand WEC comparison removes the extra supremum assumption below $17/6$. The phrase “just from a maximum” is safe only as a statement about the **local** maximum calculation, not the full regular strip.

One further endpoint check, still analytical: for $b>0$, $C\ge9b/8$, expand the last square decomposition in A07j Main:
$$Q_{1/2}=1-(2C-b/2)S+bv^2/2+(4C/3-3b/2)(S-v^2-v^2T^2)+(2C/3+b)(S-X)+(C/3+b)W^2.$$
The $bv^2/2$ term is **strictly positive inside**. Hence $(2C-b/2)S\le1$ suffices in this physical case, including $\chi=17/6$ under WEC. Separately, with $A\le9/11$, the noncosine bound implies $(2C-b/2)S\le(4-17/(2\chi))\,3/11\le1$ for $41/16\le\chi\le51/2$; smaller ratios already fall under A07d.2. These are leads for independent reconciliation, not new receipt clauses, optimality claims or a relaxation of the endpoint regularity assumptions.

## 7. Attached independent calculation and actual output

Command: `python3 -` with the following block on stdin (standard library, assertions enabled). Executed in isolated Python eval. This uses the unit-sphere metric with lapse $n$, $R=6[(\ddot a/a+H^2)/n^2-H\dot n/n^3+a^{-2}]$ where $H=\dot a/a$ in the coordinate before setting $n=1$. Vary $na^3R^2$ in $n$ and integrate the $\delta\dot n$ term by parts; at unit lapse the variational derivative divided by $a^3$ is `lapse` $=-2H^{(1)}_{tt}$. Recover pressure independently from the trace with $E_4=24X(X+Y)$. Assumptions: §5 polynomial, $L_0=1$, $\alpha=-1,\beta=2,K=0$. Time derivatives alternate parity: strip a factor $\eta$ on output from an even function and supply it on input to `odd`. Coefficients are exact; `bound` encloses the entire $0\le x\le10^{-4}$ interval by an absolute tail sum. The floating displays are rounded, not the basis of the sign assertions. Last numerical example uses the distinct unshifted one-vector cosine. No code from the manuscript or prior reports was run.

```python
from fractions import Fraction as F
from math import pi
class P(tuple):
    def __add__(p,q):
        q = poly(q)
        return P(at(p,i)+at(q,i) for i in range(max(len(p),len(q))))
    __radd__ = __add__
    def __neg__(p): return P(-a for a in p)
    def __sub__(p,q): return p + (-q)
    def __rsub__(p,q): return q + (-p)
    def __mul__(p,q):
        q = poly(q)
        c = [0]*(len(p)+len(q)-1)
        for i,a in enumerate(p):
            for j,b in enumerate(q): c[i+j] += a*b
        return P(c)
    __rmul__ = __mul__
    def d(p): return P(i*p[i] for i in range(1,len(p))) or P([0])
    def bound(p):
        w = sum(abs(c)*F(1,10000)**i for i,c in enumerate(p) if i)
        return p[0]-w,p[0]+w
def at(p,i): return p[i] if i<len(p) else 0
def poly(a): return a if isinstance(a,P) else P([a])
x=P([0,1]); v=1-x+x*x; h=-2*v.d() # H = eta*h
def even(p): return 2*v*p.d() # strip eta from time derivative
def odd(p): return v*(p+2*x*p.d()) # time derivative of eta*p
L=v*v; H2=x*h*h; dH=odd(h); X=H2+L; Y=dH-L
R=6*(dH+2*H2+L); HdotR=x*h*even(R)
lapse=R*R-24*R*(R*F(1,6)-L)+12*((3*H2+dH)*R+HdotR)
box=-odd(even(R))-3*HdotR
rhoQ=6*X*X-lapse*F(1,12)
pQ=(rhoQ-box-24*X*(X+Y))*F(1,3)
rho=3*X-rhoQ; pressure=-2*Y-3*X-pQ
rp=(odd(even(R))-HdotR)*F(1,6)
assert not any(rho+pressure+2*(1+2*Y)*Y+2*rp)
assert not any(even(rho)+3*h*(rho+pressure))
for name,z in [('Gtt',3*X),('PG',-2*Y-3*X),('Qtt',rhoQ),('PQ',pQ),('Dtt',rho),('PD',pressure)]:
    a,b=z.d().bound(); assert a*b>0
    print(name,z[0], 'min' if a>0 else 'max', 'slope',float(a),float(b))
for name,z in [('Y',Y),('N',rho+pressure),('rp',rp),('R',R),('ddotY',odd(even(Y)))]:
    print(name, *(float(a) for a in z.bound()), 'at 1',sum(z))
for t in (1e-3,1e-2):
    unit=t*t/(360*pi)
    print('A, F, D/G', *(format(a,'.11g') for a in (216*unit,1-52*unit,1-62*unit)))
print('R coefficients in x:',tuple(R))
print('Y coefficients in x:',tuple(Y))
print('f coeffs:',tuple(1+R*F(1,3)))
print('X',tuple(X))
print('dY dt / eta',tuple(even(Y)))
```

Observed output:

```text
Gtt 3 min slope 5.992198739988 6.007801260012
PG -5 min slope 17.996599339996 18.003400660004
Qtt 15 min slope 83.92911645591292 84.07088354408708
PQ -43 max slope -348.42210009132407 -347.57789990867593
Dtt -12 max slope -78.07868480407508 -77.92131519592492
PD 38 min slope 365.5813005686719 366.4186994313281
Y 0.9987998899899999 1.00120011001 at 1 -11
N 25.971175133859116 26.028824866140884 at 1 -1582
rp -16.00840900249237 -15.991590997507629 at 1 560
R 17.995199099891998 18.004800900108002 at 1 -6
ddotY -24.022808681516178 -23.977191318483822 at 1 -344
A, F, D/G 1.9098593171e-07 0.99999995402 0.99999994518
A, F, D/G 1.9098593171e-05 0.99999540219 0.999994518
R coefficients in x: (18, -48, -90, 108, 6)
Y coefficients in x: (1, -12, 11, -10, -1)
f coeffs: (Fraction(7, 1), Fraction(-16, 1), Fraction(-30, 1), Fraction(36, 1), Fraction(2, 1))
X (1, 2, -13, 14, 1)
dY dt / eta (-24, 68, -128, 96, -52, -8)
```
