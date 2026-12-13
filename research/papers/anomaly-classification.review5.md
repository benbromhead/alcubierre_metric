# A01 / R10 · Correctness review 5

<!-- review: correctness b2d70111f032fa50292479bf3cf8bcdfd79a3a22a3275b8872b28895b8a55d24 -->

**Agent verdict: Theorem 1 survives; revise scope and source notes, hold external submission.** This is an independent mathematical assessment, not peer review. I checked the [revised paper](anomaly-classification.md), 716 lines, SHA-256 `b2d70111f032fa50292479bf3cf8bcdfd79a3a22a3275b8872b28895b8a55d24`. I found no sign error, missed coefficient ray or failed energy-table entry for the indicated choices. I give a counterexample to a stronger derivative reading, exact extra energy thresholds and a runnable check from the coordinate metrics. None is a new Lean result.

## 1. Findings and version ledger

- **R10v4M1 · scope, minor but consequential.** Abstract and §6.1: specify “(17), (20) and both homogeneous choices” instead of “Every recipe”. Failure of **both individual** tests is not forced by (15). In a fixed length unit, signed $A=B=1$, $h^2=2$, $p=1/5$ give $(L_0,L_1)=(62/25,46/25)$, yet $4D_\star\mu^2=8/25<1$ and $D_\star\sup|R|=24$. More generally $h^2=1/p$ at those coefficients gives a derivative ratio tending to zero as $p\downarrow0$ with diverging amplitude. Neither example is (17) or contradicts the joint exclusion. Do not generalize the flat energy table beyond its rates.
- **R10v4M2 · source update, open.** §1.2 lists [16] as inaccessible. I read the original scan and the related 1992 calculation [20]. Add the comparison in §5 below; neither licenses discarding solutions of this *defined* law. Keep the other historical gaps and the Parker–Simon sign question separate.
- **R10v4M3 · minor notation and domain.** Distinguish the generic base component in (9) from residual $\Pi$ in the key and (10); subscript the vector weight $v$ to distinguish a null vector. Explicitly name the incomplete hemisphere and Poincaré cut in the abstract. Say “wall with AdS fibre”, not a phrase suggesting a patch of four-dimensional AdS. The abstract's numerical range, line-only quantifier, source and semiclassical disclaimer are right; §6.3 resolves the cuts.

Original evidence: [register](../../DISCOVERIES.md) SHA-256 `3373418723e8bfcb0e1c6e5331277fde8d5b990c3491a7441a7d41deb641642c`, lines 116–156, 661–675, 806, 1163, 1570, 1763, 1896–1898 and 2021. Six-draft evidence is the register and its numbered crosswalk (reported original `d98e16fc…`), not an authenticated original review. [FRW synthesis](frw-classification.md) snapshot `e26a754d…`, §§1, 3.3, 5.3 uses cosmological $(U,f,F,D)$ for this paper's $(F,f_R,J,S_{\rm res})$. Its full-action shift should **not** replace §1.1 here. [Replay notes](../proofs.md) snapshot `75d5b37c…` explain export limitations.

| Draft binding | Report SHA-256 |
| --- | --- |
| [1st report](anomaly-classification.review.md), identifies `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a`, not independently recovered here | `5f7a3484d6e54b309f5204e2743111620351eef5a839e43192d562e5138e43e1` |
| [2nd](anomaly-classification.review2.md), `a0352f9f732453f27e300d1ab804a61826624831644edc5443c1288211faff1a` | `06a539b9078462c1e77b2be6eddb185ddf43a805f2f36d1bb4e2587c04ea8fd6` |
| [3rd](anomaly-classification.review3.md), same `a0352f9f…` | `5ebbeaff3697c25c381915c4c80a9ffd5addaa2538b0ac5433e025dcb2bfab4d` |
| [4th](anomaly-classification.review4.md), same `a0352f9f…` | `5b1722184a2412e49f0a6f4590bd1fc1d6c657a84a58128454216def937829e4` |

The predecessor at register line 1570 is `fd5c12dc243b5aa9ecd870f7e9e2e6a148752ac69fc0605452bd51872d697123` (rehashed). No verdict transfers. Equations refer to the revision unless a source number precedes them; bracketed numbers preserve its bibliography, extended by [20]–[21].

| Symbol | Meaning here |
| --- | --- |
| $\varepsilon,j,r,w$ | Base sign, slice index, unit base coordinate, positive warp in (4) |
| $\alpha,\beta;A,B$ | Einstein-unit coefficients; signed pair $\varepsilon(\alpha,\beta)$ |
| $H,u,X,Y,F$ | $w'/w,j/w^2,H^2+u,H'-u,2X+Y$; primes along the base |
| $G,T^Q,S_{\rm res}$ | Total, prescribed local term, residual $G-T^Q$ |
| $\Pi,N$ | Residual base component and null coefficient, (10), (7) |
| $h,\mu,p$ | Flat asymptotic rate, transition rate and ratio $\mu/h$ |
| $K,C,c,w_0$ | Curved $w_0^{-2},c^2$, transition rate, central radius |
| $\nu,\xi,z_*$ | Transition rate of either geometry, $\tanh^2(\nu r)$, $1-\xi$ |
| $L,b_*,q$ | Flat bracket $N/Y$, flat $Bh^2$, curved ratio $(B+5A)/(B-A)$ |
| $D_\star,f_R,J$ | Maximum absolute coefficient, $1-2AF$, $f_R-2BX$ |
| $\theta,\lambda,k$ | Conformal base coordinate, affine parameter and tangent of (12) |
| $\ell_{\rm P},\kappa,\eta$ | Planck length, $8\pi G_{\rm N}$, full matter-side $R^2$ coefficient |

## 2. Reduction and coverage

After fixing (1), the field equation fixes $G$ as total, so the residual NEC is a test, not adjustable data. My calculation below differentiates each diagonal metric directly. Independently, the radial and fibre sectional curvatures $\varepsilon(X+Y),\varepsilon X$ give mixed Ricci eigenvalues $3\varepsilon(X+Y),\varepsilon(3X+Y)$, the second triple. Multiplying their difference by $-\varepsilon$ gives the null coefficient $-2Y$. For the quadratic tensor the extra factor is their sum minus $2R/3$, namely $-2\varepsilon X$. The Hessian of $R$ contributes $R''-HR'$. Thus **both** anomaly terms flip sign but Einstein's term does not. A null vector with unit base component exists at each point; static fibre-null vectors only saturate. Restoring metric multiples gives $S_{\rm res}=N\,dr^2+\varepsilon(N-\Pi)g$. Its sole possible divergence component is $-\varepsilon(\Pi'+3HN)$; inside, the $B$ part cancels by $X'=2HY$ and the $A$ coefficient is $3F(Y'+4HY-F')$. No division through $H=0$.

**Flat.** The derivative combination becomes $H'''+3HH''+6(H')^2$. Divide by $Y=H'>0$ at finite $r$ only; the resulting affine expression takes endpoint values $2\mu(3h-\mu),2\mu(2\mu-3h)$. The $4Bh^2$ increment occurs only at the second endpoint in (15). Zero at the limit is allowed; a negative limit fails already on the chart. Both $Ap(3-p)$ and $B+Ap(2p-3)$ must be positive. The gap from $d=B+9A$ to the latter is $A(3-p)(2p+3)>0$. Conversely (17) has $2<p<4$ and loss at most $9As$ or $11|A|s$, respectively, each below $d/2$. Both $d,U_0$ have length squared units; the dimensionless sum is $h\ell$, not $h^2$. Multiplying $h>1/\ell$ by $h>\ell/d,\ell/U_0$ gives strict endpoint margins.

**Curved.** Now $X+Y=C$, $F'=2HY$, $Y'=-2HY$. The combination in (7) divided by $Y$ takes values $4C+2K,-2C$. At $C=2K$ the two brackets of (19) for (20) are $q,4/q>0$. At $C=K$ the violation would disappear. On $\alpha=0$ use $\varepsilon=\operatorname{sgn}\beta$; on $\beta=-9\alpha$ away from zero take $\varepsilon=-\operatorname{sgn}\alpha$. Otherwise the flat sign $\operatorname{sgn}(\beta+9\alpha)$ works, including $\beta=0,\alpha,-5\alpha$ for nonzero $\alpha$. At the origin integrate the residual NEC; Minkowski vacuum shows nonvacuity. In the homogeneous alternative $L_0=26/3,L_1\ge2/3$ at and inside the dividing rays, $M_0>2/3,M_1>74/3$ outside. No continuity across the switch is needed.

**Flat-only rigidity.** In §6.2 a plateau at $H=\pm1/\sqrt{2\beta}$ for $\beta>0$ cannot enable an upward crossing of two interior levels: use the last visit to the lower level before reaching the upper and apply the mean value theorem. A threshold hit gives one exponential tail with $\int w\,dt<\infty$, contradicting nonzero constant $w\dot t$ on an all-real affine null geodesic. Inside the thresholds (everywhere for $\beta\le0$), $H'\le0$; any nonzero $H$ repeats the contradiction. No achronality assumption is needed.

## 3. Lines, cuts and natural extensions

In the round chart the nested unit vectors yield the successive squared hyperbolic secants; the quotient cross terms cancel by $m(P,P)=(\cos\theta+U_4)(\cos\theta-U_4)$ with positive denominator. In the static curved map the polar radius $e^y$ produces $dy^2+d\theta^2$ after rescaling. All four maps take the timelike time vector to a future one (round time numerator $1+U_4\cos\theta$). Smooth composition preserves absolute continuity on compact competitor images. Integrating strict future timelike speed contradicts null separation in §3.2, with no surjectivity or injectivity assumption.

The curved fibre speeds squared are $+1,-1$: a great circle and $t=\tan\theta,e^y=\sec\theta$ with $y_{\theta\theta}=e^{-2y}t_\theta^2$. The accelerations $-H/w^2,-2H/w^3$ cancel the base and parameter connection terms. Since $w\ge w_*>0$, $d\lambda=w\,dr$ gives a two-sided complete line. Substitution of $\tanh(\nu r)$ in (13) gives absolute integrals $2h\,\mathrm{B}(1/2,1+1/(2p))<4h$ flat (Euler beta function) and $\pi(C-K)/(cw_0)$ curved. Since $G_{kk}=-2Y/w^2<0$, no conditional convergence or principal value is involved.

| Geometry | All-geodesic completeness and extension | Global hyperbolicity and line |
| --- | --- | --- |
| Flat cosmology | Complete, smoothly and continuously inextendible | Yes; straight conformal line |
| Open hemisphere | No; finite affine exit at equator for other rays, smooth extension | No; chosen line stays inside |
| Full sphere | Complete, smoothly and continuously inextendible | Yes; every segment has distance $\Delta\theta<\pi/(cw_0)<\pi$ |
| Flat static slab | Complete, smoothly inextendible; continuous case unchecked | No; finite optical width is not finite affine length |
| Poincaré fibre | Incomplete, smoothly extendible | No; ray inside wedge of opening $\pi/(cw_0)$ |
| Universal-cover fibre | Complete, smoothly inextendible; continuous case unchecked | No; centre line still achronal |

A point nearer an omitted face than half the optical duration of a diamond gives an escaping sequence in that diamond. This also works at $\rho=\pi/2$ in the extended static geometry. The Poincaré cut additionally loses a fixed-base null path $t=Z=e^y$ with finite affine tail $\int^\infty dZ/Z^2$. On the **chosen** line the quadric coordinates are $(\cos\theta,\sin\theta,0,0)$. Lift with unwrapped time. The extended optical embedding $(\sin\rho\,e^{i\varphi},\cos\rho\,e^{i\theta})$ bounds spatial lengths below by $|\Delta\theta|$ even on paths leaving the patch. A timelike shortcut would require shorter length in either curved extension. Neither extension changes local tensor tests.

For complete fibres, the bounded rate $w^{-2}$ of the affine fibre parameter and conserved signed speeds bound $|\dot r|$. On any finite affine interval the base stays compact, its acceleration stays bounded and fibre data extend, including for spacelike tangents. Unit AdS quadric acceleration is signed fibre speed squared times position, a global linear system lifting to the cover. A proper smooth extension would supply a finite exiting geodesic in a normal neighbourhood. In the full cosmologies spatial completeness and causal speed at most one in conformal time give Cauchy slices; [19] then applies, unlike in the static cases. No extension is required by the root.

## 4. Energy, realization, joint scales and coupling

Given residual NEC, the additional WEC, DEC, SEC tests are respectively $\Pi,2\Pi-N,3N-2\Pi\ge0$ in the cosmologies and $N-\Pi,N-2\Pi,2\Pi-N\ge0$ in the static geometries (one test per column). These follow from the orthonormal components in §6.4: the two static transverse pressures equal minus the density. DEC includes WEC. The table is global; “no” means failure somewhere, not necessarily everywhere. Subscript 0 means the centre.

| Tensor and case | NEC | WEC | DEC | SEC |
| --- | --- | --- | --- | --- |
| $G$ or $T^Q$, all strict examples | no | no | no | no |
| All three tensors at Minkowski control | yes | yes | yes | yes |
| Residual, flat cosmology (17) or homogeneous | yes | $b_*\le1$ | $b_*\le1$ | $b_*\ge1$ and $3N_0\ge2\Pi_0$ |
| Residual, flat static (17) or homogeneous | yes | $b_*\ge1$ and $N_0\ge\Pi_0$ | $A<0$ | $b_*\le1$ |
| Residual, curved cosmology (20) or homogeneous | yes | no | no | yes |
| Residual, curved static (20) | yes | $q\le4/3$ or $q\ge2$ | $q\le5-\sqrt{17}$ or $q\ge5+\sqrt{17}$ | no |
| Residual, curved static homogeneous | yes | yes | yes | no |

The first row fails at **each point** since $-2Y,-2Y-N<0$ in a crossing direction and WEC, DEC, SEC each imply NEC by continuity or definition. More generally $T^Q_{kk}\le G_{kk}$ gives $|T^Q_{kk}|\ge|G_{kk}|$ when $G_{kk}<0$, not a norm comparison. Unrestricted solutions beyond these examples do not acquire global WEC, DEC or SEC conclusions from this table.

**Flat justification.** With $L$ affine positive, $\Pi_\xi=-3h^2 L/2$, $N=h^2p(1-\xi)L$, $\Pi_0=3Ah^4p^2$, $\Pi_\infty=3h^2(1-b_*)$. For $p>2$ the tests $3N-2\Pi,N-\Pi$ are concave for increasing $L$, decreasing otherwise. For $A<0$, $\Pi$ starts negative and decreases. For $A>0$, $p<3$ and $(2\Pi_0-N_0)/(h^2p)=2+(4p-6)Ah^2p>0$; the derivative of $(2\Pi-N)/h^2$ is $(p-3)L-p(1-\xi)L_\xi$, so its minimum is at an endpoint (decreasing for nondecreasing $L$, concave otherwise). This also checks equality $b_*=1$; a zero limit is not a negative value.

**New analytical check for the entire (20) overlap.** The one-parameter form

$$
AK=\frac{(q-1)(q+2)}{24q},\quad BK=\frac{(q+5)(q+2)}{24q},\quad
\frac NY=q(1-\xi)+4\xi/q=:M
$$

gives $\Pi_0/K=(q^2+10q-8)/(4q)$ and $\Pi_\infty/K=-(q^2-5q+10)/(2q)<0$. Since $N/K=(1-\xi)M$ and $\Pi_\xi/K=-3M/2$, the cosmological SEC test has derivative $3K(1-\xi)M_\xi$ and centre value $K[5(q-1)^2+3]/(2q)>0$. Its limit is positive too. The static DEC test is increasing: its derivative divided by $K$ is $2M+(1-\xi)M_\xi>0$; at zero its sign is that of $q^2-10q+8$. For static WEC use

$$
(N-\Pi)/K=-\Pi_\infty/K-2z_*/q+(q-4/q)z_*^2/4.
$$

For $q\le\sqrt{8}$ its minimum on the closed interval is at $z_*=1$, giving $(3q-4)(q-2)/(4q)$. For $q>\sqrt{8}$ the vertex gives $[q^2-5q+10-8/(q^2-4)]/(2q)>0$ since $q^2-5q+10\ge15/4$. Hence the exact thresholds above, not a sign sample. In particular $A=0$ gives $q=1$, $B=-9A$ gives $q=2/5$. The homogeneous curved branch has $BK=4$, $|AK|<2/3$, hence $\Pi_0<0$ with further decrease. For other rates the endpoint plus interior convex-vertex test in §6.4 is sufficient; no classification of arbitrary solutions is claimed.

**Scalar.** The positive brackets make $\psi'=\sqrt N$ nonvanishing. Since $(\nabla\psi)^2=-\varepsilon N$, the canonical tensor with $V=\varepsilon(\Pi-N/2)$ equals $S_{\rm res}$ and $V_{,\psi}=\varepsilon(\Pi'-N'/2)/\sqrt N=-\varepsilon(3H\psi'+\psi'')=\Box\psi$. At either end $z_*=4s_e^2/(1+s_e^2)^2$ with $s_e=e^{-\nu|r|}$. Then $d\psi/ds_e$ is analytic with nonzero limit because the limiting bracket is strictly positive. The inverse gives a smooth extension of $V$ past each endpoint, not a claim for general non-strict profiles. This is an engineered scalar for the residual only; no universal potential, state, stability or boundary data for $T^Q$ follow.

**Quantitative regime.** $R_{abcd}R^{abcd}=12[(X+Y)^2+X^2]$ counts the two sectional curvatures. Test $D_\star\sup|R|<1$ **and** $D_\star\sup|Y''/Y|<1$ along the unit base, not in all boosted frames. Equivalently require the second derivative bound $D_\star|Y''|\le\delta Y$ for some $\delta<1$ on these positive profiles (at zeros require $Y''=0$). $Y''/Y=2\nu^2(3\xi-1)$ has absolute supremum $4\nu^2$, not its central magnitude. The infimum of each affine coupling is the smaller endpoint; a lower value only at $\xi=1$ is not a minimum.

| Family | $\sup\lvert R\rvert$ | $\sup\lvert Y''/Y\rvert$ | $\inf f_R$ | $\inf J$ |
| --- | --- | --- | --- | --- |
| Flat | $6h^2\max(p,2)$ | $4p^2h^2$ | $1-2h^2\max(Ap,2A)$ | $1-2h^2\max(Ap,2A+B)$ |
| $C=2K$ | $24K$ | $8K$ | $1-2K\max(3A,4A)$ | $1-2K\max(3A+B,4A+2B)$ |

- (17): $2|A|p|3-p|h^2\ge1$, $2<p<4$ imply scaled bounds $>3,>4$. Even for general (15), $A>0$ gives $D_\star h^2\ge2/9$ by $p(3-p)\le9/4$, and $A<0$ forces $p>3$, $Bh^2\ge1/2$. So the amplitude alone prevents joint smallness for the whole flat family.
- (20): $D_\star=B$, $24BK=q+7+10/q\ge7+2\sqrt{10}$. The derivative ratio is one third of this amplitude. Even for general (19), $C(B-A)\ge1/2$ forces $12D_\star C\ge3$. In (20) $J_0=-(2q^2-q+2)/(6q)$ and $\inf J=J_\infty=-(q^2+q+2)/(2q)$ are both negative. For $A=0$, $|\beta R|=9(3+\xi)/2\in[27/2,18)$, the derivative supremum in coefficient units is 6, $f_R=1$, $J\in(-2,-1/2]$. **18 and $-2$ are limits.**
- Homogeneous flat: at the $|\alpha|$ scale the two suprema are $48,256/3$, $\min f_R=-15$ and for equal positive coefficients $\inf J=-17$. Homogeneous curved: at the $|\beta|$ scale they are $96,32$; the scalar range starts at 72. For $A/B=1/28$ the latter geometry gives $f_R=(1-2\xi)/7$, zero at $\xi=1/2$. No division across this point is legitimate.
- On the selected line $N/w^2=J R_{kk}-d^2 f_R/d\lambda^2$. The endpoint derivative $-2AF'/w$ tends to zero. Bounded $N/Y,J$ and the finite negative average imply absolute integrability, so $\int J R_{kk}\,d\lambda=\int N/w^2\,d\lambda>0$. Hence $J<0$ somewhere on each strict choice; it need not cross zero. This is not a measured gravitational constant or a no-go result for all other solutions.

## 5. Physical dictionary and primary-source checks

On conformally flat metrics tracing (1) gives $\alpha\Box R-\beta E_4/2$. With $\hbar=c_{\rm light}=1$, $\ell_{\rm P}^2=G_{\rm N}$, multiply physical stress by $\kappa$. Real conformal scalars, massless Dirac fermions (two Majoranas each), and Maxwell vectors give

$$
(\alpha,\beta)=\frac{\ell_{\rm P}^2}{360\pi}(N_s+6N_D+v_{\rm vec}N_v,\ n_E)+(-12\kappa\eta,0),\quad n_E=N_s+11N_D+62N_v.
$$

[12] quotes $v_{\rm vec}=+12$ dimensional and $-18$ zeta/point-splitting. This is a convention, not a regulator theorem. For $W\mapsto W+\eta\int\sqrt{-g}R^2$, variation with respect to the inverse metric gives $-\eta H^{(1)}$ per volume. The matter convention $-2\delta W/(\sqrt{-g}\,\delta g^{ab})$ thus adds $2\eta H^{(1)}$ before absorption: $\Delta\alpha=-96\pi G_{\rm N}\eta$ (half for a half coefficient). Compactly supported Weyl variation also gives $-12\int\sqrt{-g}\,\sigma\Box R$. Switching $+12\to-18$ at fixed counterterm lowers $\alpha$ by $G_{\rm N}N_v/(12\pi)$; increasing $\eta$ by $N_v/(1152\pi^2)$ emulates it, decreasing it compensates it. Moving the term across the equation requires a corresponding change of the gravitational coupling. No nonempty list gives $\beta\le0$.

Convert coefficient-scaled diagnostics to Planck values by $\ell_{\rm P}^2/D_\star$. Tuned $\alpha=0$ in (20) gives $(18,6)360\pi/n_E$, both below one only for $n_E>6480\pi$. Unshifted scalars in the homogeneous flat construction give $(48,256/3)360\pi/N_s$, requiring $N_s>30720\pi$ for both. Large counts at fixed ratios do not make the retained correction small.

**Texts actually read.** Page numbers are PDF pages unless journal pagination is specified. The comparisons use the displayed equations, not abstract summaries.

- [1] [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), pp. 2–3, Condition 1 and validity paragraph: total self-consistent semiclassical source, complete achronal line, curvature well below Planck. [2] [Flanagan–Wald](https://arxiv.org/pdf/gr-qc/9602052v2), §I.C pp. 5–6, (1.9)–(1.10): reduced perturbations about Minkowski and transverse averaging, unlike the exact unsmeared law.
- [3] [Urban–Olum](https://arxiv.org/pdf/0910.5925v2), §III pp. 7–8 (28)–(32), (37)–(42): $\bar I=H^{(1)},\bar H=-H^{(3)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ for one real scalar; prescribed conformal transform and small-amplitude calculation, not a residual test. [5] [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), p. 9 (2.13a,b), pp. 14–15 (4.1)–(4.5): same first tensor, opposite third with compensating sign, $+12$ and homogeneous isotropic radiation freedom. Their de Sitter special case has $Y=0$.
- [6] [Burwig–Easson](https://arxiv.org/pdf/2510.13971v2), p. 2 (2)–(5): bounded curvature and null completeness. [7] [same authors](https://arxiv.org/pdf/2605.18965v2), pp. 4–5 (2.5)–(2.6), Theorem 1 (3.4)–(3.5): complete flat/open slices, two-sided null completeness, independent endpoints, no bounded-curvature hypothesis. Our nonstatic flat cosmologies meet both sets; $H/w\to0$ gives $-2\int H^2/w\,dr$ directly. Neither result supplies the residual inequality. [8] [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2) p. 2 (2)–(6) reverse scalar potential and slice curvature, not two anomaly coefficients.
- [9] [Nakayama](https://arxiv.org/pdf/1211.4628v1), PDF pp. 2–5 (2), (6)–(7), (10)–(12), (15)–(18). The *expanded tensor* in (6) matches $H^{(1)}$; do not use its variation label to fix an inverse-metric action sign. Radial contraction reverses the printed mixed difference, giving $-2\alpha[f^{(4)}+3f'f'''+6(f'')^2]$ for log warp $f$. At zero box coefficient only (16) places $a_{\rm Nak}$ in the $\beta$ slot. Trace matching gives $-2a_{\rm Nak}$ and the transformed local $2a_{\rm Nak}\bar H$ would give $+2a_{\rm Nak}$. Here $(-H^{(3)})^r{}_r-(-H^{(3)})^t{}_t=4(f')^2f''$. No common identification or allegation about (15) is needed; the logarithm of the slope in (17) is not defined through these throats.
- [10] [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187) v1 pp. 5–6 (12)–(15) use the **negative** Weyl derivative, explaining the positive 12. [12] [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232) v4 p. 7 (2.3)–(2.10) match $(\kappa d_{\rm HHR},2\kappa a_{\rm HHR})$ in the trace; do not infer a Lorentzian action sign from (2.9). Their p. 11 (2.27)–(2.28) continues the round instanton with $cw_0=1$. [21] [Carlson et al.](https://arxiv.org/pdf/1607.01699v5) p. 13 (2.9a)–(2.13) use the **half** action coefficient; the single stress coefficient there agrees, resolving the A09b.4 normalization for this draft.
- [16] [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf), original scan p. 3730, end §V and §VI, SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`: quantum origin alone does not automatically impose perturbative constraints; genuinely small corrections exclude radically different branches. [20] [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) pp. 1954, 1957–58 (6)–(9), (30)–(38), scan `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e`. Divide (10) by three on the cosmological side: the derivative combination is $-\alpha(2HF'-YF)$ and the other correction $-\beta X^2$. Matching **his (9)** gives $\alpha=6(\alpha_S+\beta_S)$, $\beta=-\gamma_S$, not literal symbol equality. Particle-free, matterless, closed, $\Lambda>0$, coefficients of order $\hbar$: perturbatively expandable solutions have $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ through first order. The two derivative coefficients drop out. This is not (20) with reconstructed matter.
- [17] [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1) v1 pp. 9–11 after (2.9), (2.10)–(2.13): even a reduced nonlinear equation may retain nonperturbative roots. Pp. 13–14 (3.4)–(3.11) use opposite third component, radiation and $\Lambda$ to first order, explicitly dividing by $\dot a$ for (3.8). On pp. 15–16 (3.12)–(3.15), expanding the **minus** source in (3.12) gives $2\dot a_0\dot a_1=-a_1/(2a_0^3)-\widetilde\alpha_3/a_0^6$ in rescaled variables, contrary to the plus in (3.14). For $a_0=\sqrt t$ this gives $+\widetilde\alpha_3t^{-3/2}$ modulo time translation. I checked the preprint page images; journal comparison remains open. No numerical correction or published erratum inferred.
- [18] [Santos et al.](https://arxiv.org/pdf/0708.0411v2), pp. 2–3 (6)–(10), especially after (9), divide by a positive action derivative in the metric Jordan theory. For $\beta=0$ our moved term gives $R-\alpha R^2/6$; $f_R$ need not be positive. Their focusing and perfect-fluid inequalities cannot be imported as a residual test. [19] [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4) p. 1 Theorem 1 needs smooth (at least $C^2$), time-oriented, timelike complete and globally hyperbolic, as used in §3 above.

**Unchecked.** No usable equations from [4] Anderson I, its erratum or II (Phys. Rev. D 28, 2695; 29, 615), [11] Brown–Cassidy, [14] Fischetti–Hartle–Hu, [15] Starobinsky, or the journal copy of [17]. Publisher and APS full-text routes yielded 403/401 or metadata only. No priority conclusion; [13] is context only, not evidence. No specialist adjudication of [9].

## 6. Formal boundary, chronology and dispositions

I used existing `proof_status` records only for `anec-m2-iff`, plus public raw bytes. The stored challenge is intact. I retrieved the public [Challenge.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/Challenge.lean) and [src/Main.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/src/Main.lean) at the common export. Their SHA-256 values agree with both internal verdicts and the exported [receipts](../proofs/anec-m2-iff/receipts.json):

- `Challenge.lean`: `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec` (also matched after stripping the status line numbers and restoring final LF).
- `src/Main.lean`: `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`.

**Definition audit.** Lines 1–242 agree between the two public files. Challenge 13–64 gives four coordinates, coordinate derivatives, Ricci contraction, Hessian and both signs of (1); the displayed definitions, not the comment about variation, control. Lines 103–134 require componentwise differentiability and derivative of velocity on every real affine parameter, nonzero null velocity, AC competitors on nondegenerate compact intervals, strict time and timelikeness almost everywhere, and whole-line integration. The affine ODE with smooth coefficients bootstraps the regularity. Competitors defined only on an interval extend constantly outside without changing these tests. Lines 154–173 give pointwise congruence to Minkowski (forcing nonsingularity), timelike $dt$, smooth symmetric conserved stresses. Lines 181–221 impose all sixteen equations, universal metric/stress/curve, `A_true`, `Integrable` before the inequality, domain factor $\Omega(x)$ with one smooth map, both stress conditions and residual NEC for every null vector. No FRW, radiation, global hyperbolicity, state or maximality premise is inherited from unused definitions.

Challenge 253–257 matches Main 6094–6098; the target hole at 258 is not the solution. Main 6099–6114 splits the first conjunct of `MasterConjecture.m2_iff` using `clause_N1` (2621), `clause_A3` (4353), `clause_H3` (5949) and `MC_anom_zero` (6066). The remaining WEC clauses do not decide $\alpha<0,0\le\beta\le-6\alpha$ in this root. Negating the NEC-law universal assertion gives an integrable negative average, **not** by itself pointwise strict negativity, the common tensor derivation, profile necessity, integrals, homogeneous rates, §6, or my overlap thresholds.

**UTC evidence order.** On 11 December 2026: project 21:48:25 → failed declaration audit 84 at 21:51:09 (return −15; Mathlib manifest warning) → accepted 85 at 21:54:43 (`propext`, `Classical.choice`, `Quot.sound`) → plain 67 at 21:57:51 → paranoid 71 at 22:05:24. Both comparator verdicts accepted, exit zero; `nanoda`, `lean-default`, plus `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron` on 71. On 12 December the public path histories showed [a0352f9f](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/anomaly-classification.md) and reports 1–2 at `09bb91e` 05:42:53, reports 3–4 at `73387c7` 08:25:07, statement **and** proof at `8c403a4` 09:11:40, then [fd5c12dc](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/anomaly-classification.md) at `fdf8f32` 19:14:16. I hashed both public draft versions. This is backfill, not public statement-first priority or proof that the revised bytes are public.

At `8c403a4` all seven [input hashes](../proofs/anec-m2-iff/SHA256SUMS) matched downloaded files and the receipt map, including `src/Statements.lean` (`import Mathlib`). [Toolchain](../proofs/anec-m2-iff/lean-toolchain) `leanprover/lean4:v4.35.0`; [Lake](../proofs/anec-m2-iff/lakefile.toml) request, [manifest](../proofs/anec-m2-iff/lake-manifest.json) resolved Mathlib revision and export HEAD agree on `56a005855ea17e0b0958f73ec801ae140b0a1679` despite `inputRev` `v4.35.0`. The manifest pins plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607` (prefixes of full revisions). [Comparator](../proofs/anec-m2-iff/comparator.json) selects Challenge versus Main, this single target, nanoda enabled and just the three axioms above. These are public inputs, not authentication of the packages or cache used historically. Failed audit details and original execution environment are internal-only, not replayable from the export. The warning's historical resolution and independent clean comparator replay remain open; I ran no Lean job.

**Request disposition for this digest only.** “Met” denotes a textual or mathematical check, not submission approval.

| ID | Disposition |
| --- | --- |
| R1 / R10d | Partial: exact public inputs, definition map and verdicts checked above; no independent clean replay or statement-first public record. |
| R2 | Met for these choices: abstract, §1.1, §6.1, Planck and coefficient tests; retain M1 scope. |
| R3 / R4 | A02-specific, not closed here. Analogous joint bounds and actual cuts checked separately in §§3–4 above. |
| R5 | Met for examples: residual distinguished, three tensors tested, engineered scalar restricted to strict brackets; no state inference. |
| R6 | Met analytically: every full-sphere segment, energy, completeness, Cauchy property and inextendibility checked. Not the certified chart. |
| R7 | Retain separate paper: one signed reduction covers static and curved charts in addition to FRW. Use the existing synthesis comparison map, not a duplicate five-model argument. |
| R8 | Open: require human QFT-on-curved-spacetime specialist review before submission. |
| R9 | Met: title and abstract concern local-law mathematics, not propulsion. |
| R10a / R10b / R10c | Met respectively for normalization and scheme, flat staticity including thresholds, and homogeneous cover with equality rays. |
| R10-C1 / P4 / P4.1 | Major symbol collisions resolved, numbered references and template present; minor M3 and source versions remain. P4.1 met: the dimensionless quantity in (17) is explicit. |
| R10-P1 / P2 / P3 | Met analytically: integrated coupling and zero, scalar and smooth potential endpoints, complete slab versus incomplete patch versus complete cover. Static continuous inextendibility not established. |
| S01a / b / c / d | Met respectively as supremum not maximum; separate cut, sphere and static tests; no allegation about (15); contraction bound not tensor norm. Human adjudication of [9] not claimed. |
| S10a / b / c | Use the synthesis for FRW and its open cells. Dictionary and numerical diagnostics checked here. Keep P05 separate; neither a physical-state theorem nor a replay-pipeline claim. |
| S10d / e | Actual hypotheses, norms and coupling distinctions met subject to M1; notation/template and citations subject to M2–M3. |
| S11a | Open for the original equations listed as unchecked above, including both Anderson papers and erratum. |
| S11b / b.1 / b.2 | Comparisons in §5 above. b.1 journal sign open; b.2 scans verified, manuscript update M2 outstanding. |
| S12a / b / c | Correctness side only; require independent physical assessment with its own calculation on identical bytes. Reduction attached and order checked, replay still open. Individual dispositions do not waive R8. |

## 7. Independent executable check

Command: `python3 -` with the block on standard input and assertions enabled. I executed this source in isolated Python 3.12.3, standard library only. It uses Laurent polynomials with exact rational coefficients. Coordinates are base first, then $(x,y,z)$ or $(t,y,z)$. Assume smooth $w>0$, $w'=wH$ and independent derivatives of $H$ through order four. The actual fibre functions are hyperbolic secant/tangent in the round case and $s_1=e^{-y}$ in the Poincaré case. Negative powers are used only on nonzero monomials. No precomputed Ricci or Hessian blocks enter the left sides. `S` in the code is the residual, `T` the model term; `H1` through `H4` are derivatives, not anomaly tensors. The last calculation reuses a free variable for $q$ and checks the overlap algebra. This is a symbolic consistency check, not a formal certificate, a numerical scan or a proof of the causal statements.

```python
from fractions import Fraction as Q
from itertools import product
Z=(0,)*14
class P(dict):
    def __add__(self,b):
        o=P(self)
        for k,v in poly(b).items():
            o[k]=o.get(k,0)+v
            if not o[k]: del o[k]
        return o
    __radd__=__add__
    def __mul__(self,b):
        o=P()
        for k,v in self.items():
            for l,u in poly(b).items():
                m=tuple(x+y for x,y in zip(k,l))
                o[m]=o.get(m,0)+v*u
                if not o[m]: del o[m]
        # Each input exponent of tanh is at most one.
        for i in range(9,12):
            for k in [k for k in o if k[i]==2]:
                v=o.pop(k); u=list(k); u[i]=0
                o+=P({tuple(u):v}); u[i-3]+=2; o+=P({tuple(u):-v})
        return o
    __rmul__=__mul__
    def __neg__(self): return self*(-1)
    def __sub__(self,b): return self+(-b)
    def __rsub__(self,b): return b+(-self)
    def __pow__(self,n):
        if n<0:
            (k,v),=self.items()
            return P({tuple(n*x for x in k):Q(v)**n})
        return poly(1) if n==0 else self*(self**(n-1))
def poly(b): return b if isinstance(b,P) else P({Z:b}) if b else P()
var=[P({Z[:i]+(1,)+Z[i+1:]:1}) for i in range(len(Z))]
w,H,H1,H2,H3,H4,s1,s2,s3,t1,t2,t3,alpha,beta=var
I=range(4); pairs=list(product(I,repeat=2)); half=Q(1,2)
for e,j in product((1,-1),(0,1)):
    # coordinates r followed by the three fibre coordinates
    g=[poly(-e),e*w**2,w**2,w**2]
    rules=[{0:w*H,1:H1,2:H2,3:H3,4:H4},{},{},{}]
    if j and e==1:
        for i in range(3):
            s,t=var[6+i],var[9+i]
            rules[i+1]={6+i:-s*t,9+i:s**2}
            for q in range(i+1,4): g[q]=g[q]*s**2
    if j and e==-1:
        rules[2]={6:-s1}
        for q in (1,3): g[q]=g[q]*s1**2
    inv=[a**-1 for a in g]
    def D(i,f):
        out=P()
        for k,v in f.items():
            for m,b in rules[i].items():
                if k[m]: out+=P({k[:m]+(k[m]-1,)+k[m+1:]:v*k[m]})*b
        return out
    dg={(a,b):D(a,g[b]) for a,b in pairs}
    L={(a,b,c):half*inv[a]*((a==c)*dg[b,a]+(a==b)*dg[c,a]-(b==c)*dg[a,b])
       for a,b,c in product(I,repeat=3)}
    Ric={(b,d):sum(D(a,L[a,b,d])-D(d,L[a,b,a])+sum(
         L[a,a,c]*L[c,b,d]-L[a,d,c]*L[c,b,a] for c in I) for a in I)
         for b,d in pairs}
    def tr(M): return sum(inv[i]*M[i,i] for i in I)
    R=tr(Ric)
    U={(a,b):D(a,D(b,R))-sum(L[c,a,b]*D(c,R) for c in I) for a,b in pairs}
    box=tr(U); norm=sum(inv[i]*inv[k]*Ric[i,k]**2 for i,k in pairs)
    X=H**2+j*w**-2; Y=H1-j*w**-2; F=2*X+Y
    assert R==6*e*F
    N=-2*Y+2*e*alpha*(D(0,D(0,F))-H*D(0,F)+2*F*Y)+4*e*beta*X*Y
    Pi=3*X+e*alpha*(3*F*Y-6*H*D(0,F))-3*e*beta*X**2
    S={}; T={}
    for a,b in pairs:
        m=(a==b)*g[a]; r=Ric[a,b]
        G=r-half*m*R
        assert G==(a==b==0)*(-2*Y)+e*(-2*Y-3*X)*m
        I1=2*U[a,b]-2*m*box+half*m*R**2-2*R*r
        I3=sum(inv[k]*Ric[a,k]*Ric[k,b] for k in I)-Q(2,3)*R*r+m*(Q(1,4)*R**2-half*norm)
        T[a,b]=-Q(1,6)*alpha*I1-beta*I3
        S[a,b]=G-T[a,b]
        assert S[a,b]==(a==b==0)*N+e*(N-Pi)*m
    assert tr(T)==alpha*box-beta*(Q(1,3)*R**2-norm)
    for M in (S,T):
        for b in I:
            assert not sum(inv[a]*(D(a,M[a,b])-sum(L[c,a,a]*M[c,b]+L[c,a,b]*M[a,c] for c in I)) for a in I)
    print(e,j,'connection entries',sum(map(bool,L.values())),'blocks, trace and divergences match')
# Free Laurent indeterminates t=(B+5A)/(B-A) only.
t=var[0]
a=Q(1,24)*(t-1)*(t+2)*t**-1
b=Q(1,24)*(t+5)*(t+2)*t**-1
l0=4*(b+5*a)-2; l1=8*(b-a)-2
assert l0==t and l1==4*t**-1
P0=3*(1+3*a-b); Pend=6*(1-2*b)
assert 4*t*P0==t**2+10*t-8 and 2*t*Pend==-(t**2-5*t+10)
assert 4*t*(t-P0)==(3*t-4)*(t-2)
assert 2*t*(t-2*P0)==t**2-10*t+8
assert 2*t*(3*t-2*P0)==5*(t-1)**2+3
assert 6*t*(1-6*a-2*b)==-2*t**2+t-2
assert 2*t*(1-8*a-4*b)==-t**2-t-2
print('curved overlap: endpoints, centre energy tests and J matched')
```

Observed output:

```text
1 0 connection entries 9 blocks, trace and divergences match
1 1 connection entries 21 blocks, trace and divergences match
-1 0 connection entries 9 blocks, trace and divergences match
-1 1 connection entries 15 blocks, trace and divergences match
curved overlap: endpoints, centre energy tests and J matched
```
