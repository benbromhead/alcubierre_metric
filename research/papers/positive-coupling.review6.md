# A03 · Physical relevance — independent agent report 6

<!-- review: physics b53ff7464368e935250db397e913eb54bf5f095a2ed2fc856b640bc18b5f4478 -->

**Agent verdict: revise; hold external submission.** [Draft](positive-coupling.md) SHA-256 `b53ff7464368e935250db397e913eb54bf5f095a2ed2fc856b640bc18b5f4478`. This is an adversarial physics assessment, **not human peer review**, a proof replay, or priority clearance. I find no physical objection to the stated counterexamples **as exact, unreduced local laws**. Their most useful feature is the separation between a positive null multiplier and control of the correction. The reconstructed scalar realizes the residual, not the anomaly or the choice of quantum state. None of the examples has both small coefficient-scaled amplitude and slow variation. Do not infer a semiclassical violation of [1].

## 1. Findings on this revision

- **R12-P6.1 · literature, revision needed (§§6.3, 7; S11b).** The journal article specifically called inaccessible in §7, Simon 1991, is available as a [public author scan, pp. 3314–15](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7). I read the printed pages, including (26)–(29) and §V. Add the scope comparison in §5 below rather than leaving it unchecked. This changes the evidence, not the signs. It is not Simon 1992, which remains unchecked.
- **R12-P6.2 · substantive cross-paper conflict (§1 link, §6.4; R7/S10).** The *companion* is right on the finite shift and the interior counterexample. The linked [synthesis](frw-anec-classification.md) `3ad5d4b8f3b61a3d6eaa4cb1f9dfa67cb3376c0692f1735962013ca7f92faece`, §5.1 line 596 and §6 line 662, still compares different vacuum normalizations as a physical offset and quotes an interior range capped at 0.85%. Both readings fail. Flag that supersession at the link; correct the synthesis before using the two together. Appendix B Table B.2 there describes a historical input, not this file. The [index](../../README.md) labels A03 superseded, while this revision supplies a technical companion. Resolve that distinction without counting two independent results.
- **R12-P6.3 · minor, notation (§§2, 4.3, 4.5, 5).** Table column counts are consistent, including the absolute-value notation. But $C$ for the coefficient scale reappears as the arbitrary constant in $v=C\cos\eta$, $V$ is both the potential and a null tangent, and $u$ is both a scale and an interval endpoint. Use e.g. $v_0$, $k_{\rm prod}$, $x_R$ for the latter uses. The scale $C$ even has different dimensions from $v_0$. Keep $D$ distinct from $D_j$. I followed the relative targets and checked the Lean line ranges, numbered references and table headings, not a particular Markdown renderer.
- **R12-P6.4 · minor, search provenance (§4.1).** [The linked search note](../anec/round2/feff3.md) §2 describes SLSQP, endpoint continuation and an objective written with $N$. It does not itself corroborate the detailed grid, initialization, or whether $N$ there means $N/(1-x)$. The new text correctly avoids promising a restart history. Label the detailed variant a reproducible search suggestion unless that provenance is supplied; do not treat it as evidence of optimality. This is not a gap in the rational certificate.

| Notation in this report | Meaning |
|---|---|
| $G_{\rm N},\ell_P$ | Newton constant and $\sqrt{G_{\rm N}}$, with $\hbar=c_{\rm light}=1$ |
| $G,T^Q,S_{\rm cl}$ | Total Einstein tensor, prescribed local model, residual $G-T^Q$, all in gravitational units |
| $e,n,b_n$ | Normal sign, proper coordinate, profile: $(-1,t,a)$ closed or $(+1,s,b)$ static |
| $H,X,Y,W$ | $b_n'/b_n$, $H^2+b_n^{-2}$, $H'-b_n^{-2}$, $Y+2X$; prime here is $d/dn$ |
| $\alpha_c,\beta_c,C$ | Closed couplings, and $C=\beta_c$; actual pair $-e(\alpha_c,\beta_c)$ |
| $P,\mu,f,F$ | Schouten, metric coefficient in (2), scalar and null Ricci multipliers |
| $c,u,B,r$ | Profile frequency, $-\alpha_c c^2$, $\beta_c c^2$, $B/u$ |
| $K,q,T,x,z$ | Profile constant and polynomial, $\tanh(cn)$, $T^2$, $1-x$ |
| $\rho,p,N$ | Closed residual density, pressure and sum, also the data in (15) |
| $C_r,\delta_*,w_{\rm mix}$ | Extra radiation constant, critical fraction $C_{r,\max}/\beta_c$, mixing weight for pointwise fractions |
| $\eta,L,\ell,k$ | Conformal coordinate, its width, affine parameter and tangent |

## 2. Independent stress, state and energy checks

**Assumptions.** Four dimensions, draft curvature sign, signature $(-+++)$, affine contraction, smooth local law exactly (1), not a truncation supplemented by order reduction. On (2) the mixed Ricci operator is scalar plus rank at most one. The scalar is $m=2\mu+R/6$, not the Schouten eigenvalue. Squaring gives null projection $(R-2m)R_{kk}$ even for a null rank-one direction; hence $H^{(3)}_{kk}=-4\mu R_{kk}$. Rank gives uniqueness of $\mu$, not regularity of a chosen covector. With differentiable $F$, the mixed product in $f''/F=(f'/F)'+f'F'/F^2$ (here derivatives along the affine line) has the **plus** sign. No general boundary or smoothness claim follows.

**Component reduction.** For slice curvature $-e$, the cross connections are $-eHg_{ij},H\delta^i_j$. Intrinsic Ricci $-2e$ times the unit slice metric gives normal component $-3(X+Y)$ and slice multiplier $-e(3X+Y)$; hence $R=-6eW$, $\mu=-eX/2$. Normal and slice Hessian entries of $R$ are $R''$ and $eHR'$, so $\Box R=e(R''+3HR')$. Inserting these in (1) gives normal entries $3X,-6HR'-18eYW,3eX^2$ of $G,H^{(1)},H^{(3)}$. For the residual, normal minus $e$ times slice multiplier gives

$$
N=-2Y+\alpha_c[4YW+2(W''-HW')]+4\beta_cXY,
\qquad \rho=3X+\alpha_c(3YW-6HW')-3\beta_c X^2.
$$

Thus the slice multiplier is $-ep$. Substituting $X'=2HY$, $H'=X+Y-H^2$ and $W'=Y'+4HY$ annihilates $\rho'+3HN$ even at a turn. No flux or tangential gradient remains. The attachment checks both entries independently by polynomial interpolation in five jets; it does not take a null identity as sufficient for the field equation.

**Realization.** At finite $n$ the strict polynomial signs give $N>0$. The canonical scalar with $\varphi'=\sqrt N$, $V=-e(\rho-N/2)$ has normal stress $N/2-eV=\rho$ and slice multiplier $-eN/2-V=-ep$. Conservation then gives its equation of motion; strict monotonicity makes the reconstructed potential single valued. With $h=\sqrt z$, $|d\varphi/dh|=\sqrt{P_N/q^4}/\sqrt{1-h^2}$ near an end, analytic with nonzero limit. This supports analytic continuation in field value on each side, not a single preselected action across the table or stability. Static energy for a unit timelike slice observer is **$p$**, not $\rho$.

Global conditions below: “no” means failure somewhere. These apply on the natural extensions; the static comparison uses the finite rows. The last two changed-split rows assume nonnegative transfer at or below its threshold.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Closed residual = its canonical scalar | yes | yes | yes | no |
| Static residual = its canonical scalar | yes | no | no | yes |
| Either total $G$ | no | no | no | no |
| Either local $T^Q$ | no | no | no | no |
| Either nonzero signed curvature summand separately | no | no | no | no |
| Independent unspecified quantum state | unknown | unknown | unknown | unknown |
| Positive radiation alone | yes | yes | yes | yes |
| Changed closed residual | yes | yes | yes | no |
| Local model plus transferred radiation | no | no | no | no |

The closed residual has $0<N\le\rho$; $\rho+3p\to-6c^2(1-B)$. Static principal data $(p;\rho,-p,-p)$ give null sums $(N,0,0)$ and SEC sum $\rho-p$, but negative tail energy. Negative total integral forces local NEC failure; subtracting any NEC residual preserves that failure, and each remaining condition implies NEC. For the separate summands, $Y$ has both signs by (13) versus $\int N\,dn/b_n=-2\int YF\,dn/b_n>0$. This handles $H^{(3)}$. For $H^{(1)}$, $[W''-HW'+2YW]/c^4$ is positive at $x=0$ and negative at $1/2$ on every profile (attachment; divide out $u$ on the tail). Its null multiplier is $-12e$ times the unscaled bracket. Thus no choice of overall sign cures either separate tensor. Above the transfer threshold the changed residual fails all four; I do not infer NEC failure of the changed model from subtraction in that case.

**Units and subtraction.** The traces $-6\Box R,E_4/2$ give $(\alpha,\beta)=8\pi G_{\rm N}(d_{\rm GP},2a_{\rm E})$ before finite shifts. In units $\ell_P^2/(360\pi)$ the real scalar, Dirac, Majorana and vector contributions are $(1,1),(6,11),(3,11/2),(\nu,62)$ respectively, $\nu=-18$ or $+12$ as in [7,11] or [4,11]. The matter action addition $+\lambda\int\sqrt{-g}R^2$ varies with respect to the inverse metric to give $-\lambda H^{(1)}$ per volume; multiplying by $-2$ and then $8\pi G_{\rm N}$ gives $\Delta\alpha=-96\pi G_{\rm N}\lambda$, not half that. It cannot repair the mirror Euler sign. Twelve scalars plus one vector give $(-6,74)$ versus $(24,74)$; $+1/(1152\pi^2)$ shifts the latter by $(-30,0)$. Changing subtraction without tracking the renormalized gravitational coupling is not a scheme-independent prediction.

[4] gives a **tensor candidate**, not just a trace: reverse their $H^{(3)}$, not $H^{(1)}$, and set extra radiation to zero. At Einstein-static radius $a$, the local density is $3(\alpha+\beta)/a^4$. In the same units divided by $a^4$ this gives 6 per scalar, $51/2$ per Majorana and 132 versus 222 per vector. The change of 90 is local. Holding the 132 fixed while changing the subtraction on only one side creates the fictitious $-90$ in the synthesis. Even a genuine negative term would not be a positive debit against the residual NEC budget. Trace matching fixes neither the state nor the constant of an extra conserved traceless isotropic tensor. Conservation alone gives the latter density $C_r/a^4$. No global Hadamard construction, consistent restriction prescription for the cut chart, boundary condition in the static problem or justification of discarded corrections has been shown. This is not a proof of nonexistence of a state.

## 3. Regime and radiation attacks

The abstract now states the law, rank restriction, chart cut, domain, normalized severity, Planck example and limitations. I independently get $u=2044287/98150000$ at $r=37/3$. For one copy, $c^2\ell_P^2\simeq3.926022$, $(c\ell_P)^{-1}\simeq0.504689$, $a(0)/\ell_P\simeq0.343188$, $R(0)\ell_P^2\simeq113.131369$, $|\alpha R(0)|\simeq0.600181$, $\beta R(0)\simeq7.402227$. Multiplicity divides the first and fourth numbers by the number of copies and length ratios grow as its square root; neither of the last two changes. In fact holding a shape and ratio fixed while taking both couplings to zero sends $c^2=u/|\alpha_c|$ to infinity. This scaling is not a smooth perturbation of a fixed low-curvature solution. A large species count alone neither certifies nor rules out a different controlled expansion.

**Uniform tests, not grid samples.** On the adapted proper normal require simultaneously $\mathcal B=\sup\max(|\alpha R|,\max_i|\beta\lambda_i|)\le0.1$ for the mixed Ricci eigenvalues, and $D_j=C^{j/2}\|\partial_n^jY\|_\infty/\|Y\|_\infty\le0.1^j$ for $j=1,2$ (zero for identically zero $Y$). These are diagnostics, not universal cutoffs. In the following table all bounds apply **per interpolant**.

| Rows | $\inf F$ | $\sup 2CX$ | $\mathcal B$ | $D_1$ | $D_2$ |
|---|---|---|---|---|---|
| 10–28 | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40]$ | $(3.86,4.28]$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33]$ | $(3.76,4.15]$ |

I used fixed $x$, **not fixed proper time**, for affinity. The first three rows as a set also attain values below .006577 and above 1.1995 respectively. $C|R(0)|>6.77$ there, $>7.67$ on the other two; $.11<C|R''(0)/R(0)|<.16$ on the first three. None passes $F\ge1/2$, and omission of the scalar correction at fixed geometry would make $1-2CX$ negative somewhere. Neither statement is a general no-go or a procedure for order reduction. The density bound $\rho/c^2\ge3(1-B)\ge1.9446$ is sharp in the first inequality at infinity, not an absolute floor. $N/c^2\ge z/200$ or $z/500$ respectively is not uniform in the tails. For Table 1 I recovered the 876 strict comparisons and raw polynomial minima in $[4978.757,4978.758)$ for $P_F$, $[689885673,689885674)$ for $P_N$, and $456127914228267/10000$ for $P_\rho$. These are neither fluid minima nor minima of transformed coefficients.

**Varying family.** I checked the two moment means, the overlap $16573167/592000<28$, and strict bivariate tests after factoring, independently of any bridge receipt. The derivative and norm bounds in §6.1 give $D_1>26\sqrt B/11$, $D_2>108B/11$ and $\mathcal B\ge3B>3/2$, whereas using only $|\alpha_c|$ misses both derivative obstructions as $u\downarrow0$. In particular $Y(0)/(u c^2)\to-439/50$, so this is not normalization by a vanishing leading profile. The end limit $F_\infty=u(9/5+57u/4)$ precludes any family-wide floor. With a fixed dimensionless shape the $B\to\infty$ subsequence instead forces $F/B\to-2X/c^2<0$. A bounded subsequence at diverging ratio gives $u\to0$, with $F=0$ on the open $Y>0$ set in the limit; there $X$ would be constant, forcing $H=0$ and then $Y<0$. This supports the claimed fixed-shape obstruction, not a classification of lower ratios.

**Changed split (§6.4; A03h.1–2 / R23v3E2, E2a–b).** With geometry fixed the new null sum is $N-4C_r/(3a^4)$ and pressure $p-C_r/(3a^4)\le0$. Hence residual NEC suffices for DEC for this transfer. $C_r$ has dimension length squared; $C_{r,\max}c^2$ and $\delta_*$ are dimensionless but different. The exact pointwise ceiling in ppm of $\beta_c$ is $3\cdot10^6 K^4P_N/(4Bzq^8)$. Its infimum need not interpolate. My strict one-ppm brackets reproduce **all ten** entries of Table 4. Both endpoints for $K=616$ lose NEC at the center at 3900 ppm; all four other recipes retain it at 4000 ppm. Affinity of the cleared test carries these decisions to each full recipe, including the distinct choices at $17/2$.

For $K=760,\theta=1/2$ I used $(u,B)=(1873,30773)/10^5$. The 8769-ppm test is strictly positive on the whole compact interval, 8770 fails at $1093/10000$. This exceeds both endpoint tolerances (8527–8528 and 7070–7071 ppm). **This is a witness, not the maximum.** I also independently checked the stronger [07:00 evidence](../../logs/20261228T070002Z.md) by constructing the coefficients directly in $(x,u)$:

- The pointwise fraction mixes with weight $w_{\rm mix}=\theta B_R/[(1-\theta)B_L+\theta B_R]$, where $L,R$ subscripts here denote left and right end choices. In the same row $w_{\rm mix}=7381/10000$ ($r=1400000/77857$) passes 8875 ppm. The center ceiling decreases in this weight and the ceiling at $2113/20000$ increases; both are less than 8876 there. These two witnesses cover either side, and a common test point per other recipe excludes 8876 throughout. Thus the five-recipe optimum lies strictly in **(0.8875%, 0.8876%)**. The separate extrema of $10^9 C_{r,\max}c^2$ over the recipes are in $(804467,804468)$ and $(2853624,2853625)$. No optimization over all metrics is implied.
- **A03i.3 / R23v3E2c.** For $K=1$ let $J_0=(3/4)[u^2]P_N$ in the variable family. By exact factorization $(3/4)P_N/(u^2q^8)\to J_0$ uniformly, $J_0(1)=654003/10000>0$. Hence the infimum after division by $z$ stays away from $x=1$ by comparison with $x=0$. I find $0.164904282<\lim C_{r,\max}c^2/u^2<0.164904283$ by bounding $J_0/z$, not extrapolating samples. The limit for $\delta_*/u^2$ is **twice** that since $B\to1/2$. This strengthens, and agrees with, §6.4's $O(u^2)$; it is not a finite-$u$ equality or an observed energy.

## 4. Null lines, cuts and extensions

Equation (12) fixes $d\ell=b_n^2d\eta=b_n\,dn$. The closed conformal denominator is positive and the static map has $y=\sec\eta$, $d\tau=\sec^2\eta\,d\eta$, canceling its $y^{-2}$. Both tangents are nonzero and the profile floor gives infinite affine extent at each end. In each case $\int |G_{kk}|\,d\ell\le2L\sup|Y|$. Independently of the tangent-square manipulation, $v=1/b_n$ has zero endpoint data and $dv/d\eta=-H$ bounded. The Dirichlet estimate gives $\mathcal I\le2(1-\pi^2/L^2)\int v^2d\eta<0$ for these strict heights. The estimate does not follow from a bounce alone.

- **Sphere.** The hemisphere chart loses other null geodesics at the equator in finite affine time. The diamond near that equator in §5 contains a sequence with no limit in the chart. It is not a globally hyperbolic or complete spacetime, and is extendible. In the full sphere every designated segment realizes the round distance $|\Delta\eta|<\pi$; the integrated strict timelike speed inequality excludes absolutely continuous shortcuts even outside the cut. Tensor signs extend by homogeneity, not by continuing a selected inequality without checking it. Finite-time causal curves have spatial limits on the compact sphere, giving Cauchy time slices. The constants $b_n^4|dZ/d\ell|^2$ and $g(k,k)$ bound both rates for any geodesic; compactness over bounded time then ensures all-geodesic completeness. With smooth time orientation and global hyperbolicity, [14] gives $C^0$-inextendibility of this **full** spacetime.
- **Static.** The chart diamond can tend to $y=0$; incompleteness instead occurs along a fixed-normal null fiber, $\tau=y\to\infty$ with finite $\int_1^\infty y^{-2}dy$. Its extension uses the universal AdS cover, not periodic time. The central projection $(1/y,\tau/y)=(\cos\eta,\sin\eta)$ lies at $\chi=0,T_g=\eta$. The optical spatial embedding $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$ gives the same spherical lower bound on all competitor lengths. The larger space retains the signs and the line but a diamond between center times $\pm2$ approaches $\chi=\pi/2$; global hyperbolicity fails. In parameter $d\sigma=d\ell/b^2$ the fiber is complete by the constant-coefficient ambient quadric equation, lifted to the cover. Bounded $1/b$ and the conserved signed fiber speed bound $d\sigma/d\ell$ and $ds/d\ell$; $s''_{\ell}=J_{\rm fib}b'/b^3$ is regular over bounded $s$. Thus every geodesic extends. A proper connected same-dimensional $C^2$ extension would supply a finite exit segment in a convex normal neighborhood, impossible. No $C^0$ result here from [14].

Neither extension is a proof of the single-chart predicate on the larger space. There is no need to impose a cut to protect the residual energy inequalities in either construction.

## 5. Primary-text comparisons

Numbers follow the manuscript; [15]–[16] are additional primary texts. I opened the indicated passages, not just abstracts. Scope, not a priority determination:

| Source and location | What transfers and what does not |
|---|---|
| [1 · Graham–Olum, Condition 1 and following paragraphs](https://arxiv.org/pdf/0705.3193v2) | Full stress, self-consistent semiclassical gravity, curvature well below Planck and applicability required. The local-law theorem does not settle that conjecture. |
| [2 · Urban–Olum, §III (37)–(42)](https://arxiv.org/pdf/0910.5925v2) | Prescribed localized conformal transformation from zero initial stress, low-order expansion; not a backreacting closed cosmology. |
| [3 · Cesar e Silva–Shapiro, after (14)](https://arxiv.org/pdf/2012.10554v2) | Scheme choice can be absorbed into a finite local $R^2$ coupling; it matters to conformal-factor dynamics. Not a free change of Euler sign. |
| [4 · Gao–Anderson–Link, (2.13a,b), (2.14e,f), §IV (4.1)–(4.3), (4.11)](https://arxiv.org/pdf/2308.11040v1) | Minus inverse-metric variation, opposite $H^{(3)}$ and positive coefficient, $+12$ vector. Conformal vacuum plus radiation on closed RW, not a state on an AdS wedge. |
| [5 · Burwig–Easson, (2.3)–(2.6), Theorem 3(b)](https://arxiv.org/pdf/2605.18965v2) | Same affine weight and positive spatial-curvature term. Smooth positive scale, bounded scalar polynomial curvature invariants and finite $\int H^2dt/a,\int dt/a^3$ here by bounded jets and exponential tails. This gives the identity, not the residual inequalities. |
| [6 · Skenderis–Townsend, (2)–(4) and following paragraph](https://arxiv.org/pdf/hep-th/0602260v2) | Normal-sign exchange reverses slice curvature and potential in Einstein–scalar theory, not two anomaly coefficients. |
| [7 · Grisa–Pujolàs, (2.2), §3.1 n. 6, (3.1)–(3.9) and next paragraph](https://arxiv.org/pdf/0712.2786v3) | Majorana counts, $-a_{\rm E}E_4+d_{\rm GP}\Box R$ at zero Weyl and separate traceless state term. The horizon selection argument excludes AdS slices. |
| [8 · Barceló–Visser, §2.3 (2.8)–(2.11)](https://arxiv.org/pdf/gr-qc/0003025v2) | Integration by parts retains boundary and pole issues in a different, nonminimally coupled scalar theory. |
| [9 · Nakayama, (2), before (13), (16)–(18)](https://arxiv.org/pdf/1211.4628v1) | Flat slices with derivative anomaly removed by counterterm; flow inequality, not this two-term ANEC test. No claim of a published normalization error. |
| [10 · Pujolàs, (2), (16), (18), (23)–(27), n. 6](https://arxiv.org/pdf/0809.0005v2) | Subcritical wall, different boundary prescriptions change width-dependent Casimir stress; finite $R^2$ term omitted. |
| [11 · Hawking–Hertog–Reall, (2.3)–(2.9), (2.13)–(2.16), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4) | Dirac count and both vector prescriptions; Euclidean calculation with vacuum integration constant equal to half **their** counterterm parameter. Closed de Sitter continuation gives $Y=0,L=\pi$. Neither that constant nor the Euclidean action sign is imported as extra radiation. |
| [12 · Parker–Simon, §3 (3.5)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002v1) | Radiation plus cosmological constant, first order in $\hbar$, division by $\dot a$ at (3.8); no such reduction at a turn in (4). Separately (3.12)–(3.13) give a negative $\tilde\alpha_3/\tilde a_0^6$ contribution on expansion, versus plus in (3.14) of v1. This sign does not enter A03. Journal comparison unchecked. |
| [13 · Santos–Rebouças–Alcaniz, (1)–(6)](https://arxiv.org/pdf/0807.2443v2) | With the normalization of their field equation (2), differentiating the Lagrangian $R-\alpha R^2/6$ gives $f$ and the null Hessian subtraction at $\beta=0$. Their additional focusing conditions are not residual NEC. |
| [14 · Galloway–Ling–Sbierski, Theorem 1](https://arxiv.org/pdf/1704.00353) | Time-oriented, at least $C^2$, timelike complete **and** globally hyperbolic. Only the full sphere here meets both global hypotheses. |
| [15 · J. Z. Simon, Phys. Rev. D 41 (1990), pp. 3728–30, (43), §V around (50), §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=9) | (43) is an oscillator. The small-slope string expansion near (50) requires perturbative constraints when Einstein gravity is the leading approximation. Page 3730 distinguishes quantum origin from the separate demand of genuinely small corrections. |
| [16 · J. Z. Simon, Phys. Rev. D 43 (1991), pp. 3314–15, (26)–(29), §V, Appendix (A1)–(A5)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) | At first order about **flat space and vacuum matter**, the constraint (28) suppresses the extra linearized terms, leading to (29); the paragraph below explicitly distinguishes a cosmological constant. The argument selects perturbatively expandable solutions to truncated equations. Not a closed-FRW no-go, not a stability result for (6). |

I visually checked the [15] and [16] scans (SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a` and `61b0ad05165a4677f1a3f4cc8beb25a92b00fd9759e0ec9676664778c4be92aa`). **Unchecked:** primary equations for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson](https://doi.org/10.1103/PhysRevD.28.271), [Starobinsky](https://doi.org/10.1016/0370-2693%2880%2990670-X) and [Simon 1992](https://doi.org/10.1103/PhysRevD.45.1953). Publisher PDFs failed (APS 401, ScienceDirect 403); alternate searches did not supply usable full equations for these. No inference from metadata.

## 6. Evidence revisions and limits

I checked [report 1](positive-coupling.review.md) (`f84e690d`, minor revision, recording `8d116a90` not independently recovered here), [2](positive-coupling.review2.md) (`dc0461a8`, favorable), [3](positive-coupling.review3.md) (`26cae60d`, hold) and [4](positive-coupling.review4.md) (`dc2acfd5`, hold). The latter three address `385fd92010ddd66d57bc4aa53cbb541a0b3c7613d9850e164928cf40cadb1d44`, which I recovered from [09bb91e](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) and [backfill 8c403a4](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23). The [following revision fdf8f32](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) and [snapshot ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) still have `1a361122c5e2d158ec4536d9d21f392e9b4abd47515307d0234e7ac27c0c9d52`, also the parent bytes checked here. This report covers only the new digest at top. [002](../../logs/002-six-draft-review.md) and [003](../../logs/003-review-requests.md) are review records, not primary scientific evidence or clearance.

**Public-source check.** I retrieved and compared all 54 pinned public files in the three named exports (9/9/36), including `SHA256SUMS`, statements, solutions, receipt files and the 27 imported `W2` modules. All inputs matched the receipt maps and local exports; the six public accepted records agree with read-only project status on IDs, modes, status, exit zero, times and both file digests. Full hash pairs in draft §7 match. Times below are December 2026 UTC; receipts are finish times. All targets below are in `MasterConjecture`.

| Project, statement and main lines | Lock; recorded submission | Plain / paranoid | Challenge / Main SHA-256 prefixes |
|---|---|---|---|
| [anec-effective-coupling-wide](../proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278) · [8612–8630](../proofs/anec-effective-coupling-wide/src/Main.lean#L8612-L8630) | 11 23:51:59; 150 23:58:02 proved | [120 / 121](../proofs/anec-effective-coupling-wide/receipts.json) 12 00:02:25 / 00:13:21 | `27848f7b` / `8afe4e96` |
| [anec-effective-coupling-static-wide](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276) · [8636–8650](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636-L8650) | 11 23:59:00; 153 12 00:26:35 proved | [123 / 128](../proofs/anec-effective-coupling-static-wide/receipts.json) 12 00:30:07 / 01:21:43 | `94eebbe7` / `b9125fd7` |
| [anec-effective-coupling-wide2](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281) · [573–601](../proofs/anec-effective-coupling-wide2/src/Main.lean#L573-L601) | 12 00:06:20; 177 04:00:48 **failed** | [155 / 161](../proofs/anec-effective-coupling-wide2/receipts.json) 12 07:11:09 / 09:29:39 | `0af3d1e8` / `4f6b9ac3` |

I rehashed the three locked definitions and ledger root code. The first two submissions match. The [bridge history](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) gap is real: 177 is `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155` (8,122 lines), **not** the 603-line split Main bound by the receipts. Do not infer anything from the empty axiom list of that failed submission.

`Challenge` 19–64 follows the curvature and stress convention; 103–134, 187–191 require all-real affine differentiable components with the geodesic acceleration, nonzero null velocity, absolutely continuous future timelike competitors a.e., and **integrable total** contraction, not a principal value. Lines 158–182, 199–237 give smooth Lorentz signature and $g^{00}<0$, all tensor components, conservation, one smooth positive chart conformal representation, and causal WEC or null NEC on the residual. Lines 245–262 are pointwise and impose the rank formula, not the gloss. `effective_coupling_wide` negates WEC/$\mathcal A_+$, WEC/$\mathcal A_F$, NEC/$\mathcal A_F$ in order; `effective_coupling_static_wide` has only NEC/$\mathcal A_+$ and NEC/$\mathcal A_F$ with reversed signs. `effective_coupling_wide2` combines these on 7–10. Main splits are inclusive at 14 and 20, or $17/2$. No flat FRW or classical radiation premise from the unused helpers. **Not root conclusions:** the numbers, DEC, static WEC failure, scalar reconstruction, state, extension, variable family or the checks here.

All three use `leanprover/lean4:v4.35.0`; requested Mathlib, [resolved revision](../proofs/anec-effective-coupling-wide2/lake-manifest.json) and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; I compared all eight other resolved package records for equality. `inputRev=v4.35.0` differs from the requested revision string. A manifest warning is visible in the failed bridge record, not established for each accepted run by its output tail. Each comparator config targets one declared theorem, `Challenge` versus `Main`, nanoda enabled, permitted axioms `propext`, `Classical.choice`, `Quot.sound`. Reported plain kernels: nanoda, lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. [Replay instructions](../proofs.md) are available, **not a fresh replay**. The complete pre-export submission chain, historical import/cache bytes and checker binaries are not established by Main hashes. Missing historical evidence remains internal-only or unavailable, not independently replayable on this record.

## 7. Request dispositions for this digest

“Addressed” is local to A03 and the cited scope. I do not close a sibling paper or presume another reviewer's verdict.

| Request | Disposition and recheck |
|---|---|
| R12a | Addressed §§2, 6.3–4: trace, field signs, full tensor convention and Euler limitation; see §2 here. |
| R12b | Addressed §1, Appendix A: established signature/curvature correspondence versus simultaneous anomaly reversal, [6,7,9]. |
| R12c | Addressed §2: qualified product rule and uniqueness without witness differentiability, [8]. |
| R12d | Addressed Appendix A: boundary-dependent subcritical wall distinguished, [10]. |
| R12e, R1 | Public export available; **partial** pending independent clean comparison and missing bridge submission chronology (§6 here). |
| R12-M1, M1.1 | Addressed §2 and §7: rank restriction and mixed eigenvalue conversion, not algebraic multiplicity alone. |
| R12-P1 | Addressed §6.2, (15): actual reconstructed residual field on its range; no general stability or common potential. |
| R12-P2 | Addressed at local-model scope §6.4 by candidate vacuum tensor, consistent shift and express refusal of the stronger application. Physical realization open. |
| S03a (S03.1–2) | Addressed §4.4: proved two-sided enclosures; half-unit floor fails here, general problem open. |
| S03b (S03.3) | Addressed §§4.4, 6.2: normalized floor and residual DEC, no dimensionful uniform floor. |
| S03c (S03.4) | Addressed §§6.3–4: both prescriptions, species and counterterm normalization. |
| S03d (S03.5–6) | Addressed abstract, (2), Appendix A: rank condition and separate mirror. |
| S03e (S03.7), S03e.1 | Sharper polynomial minima checked; search scope delimited, detailed provenance partial (P6.4). |
| R2, R3 analogue | Addressed abstract, §§4.5, 6.1, 6.3: Planck units and joint tests fail; derivative-smallness not inferred from amplitude. |
| R4, R6 analogues | Addressed §5, Appendix A. Both open charts extend; neither cuts away an energy-sign failure. Full-spacetime conclusions distinguished in §4 here. |
| R5 | Addressed §6.2 and Table 3: residual/realized distinction and all four conditions, unspecified state unknown. |
| R7, S10a | **Partial**: shared FRW reduction and coefficient map belong in the synthesis, with complete flat rigidity distinguished from the closed branch. A03 adds certificate detail, reconstruction and radiation margins. Resolve P6.2 before combining. |
| S10b | Dictionary and scales addressed locally. Keep half-floor and small-and-slow questions open; map unrestricted, global, residual and coupling hypotheses separately. |
| S10c, R9 | Addressed: local mathematical theorem, no warp-metric transfer or observational claim. Keep P05 separate. |
| S11a | **Open**: early full equations unavailable, §5 here. |
| S11b, S11b.1, S11b.2 | **Partial**: [11]–[14] and the pertinent preprint comparison checked. Add recovered [15,16] (P6.1); no transfer of the later radiation sign or of Simon 1992. |
| S12a | Independent physical report and calculation supplied; require the separate correctness report on the same SHA. |
| S12b | Reproducible component and polynomial checks below; archival chronology partial as R1. |
| S12c, R8 | **Open.** Resolve findings individually, recheck changed claims on their actual digest and require human review by a QFT-on-curved-spacetime specialist before submission. |

## 8. Standalone calculation and observed output

Command: `python3 -` with the following block on standard input, assertions enabled. I ran this self-contained calculation in isolated Python eval, not project code. Exact rationals except printed Planck conversions. The 486 normal/slice checks use the independent variables $H,X,Y,W',W''$; each coefficient is of degree at most two separately in each, so the grid suffices for the polynomial identities **after** the metric reduction in §2. `entries` returns coefficients of $1,\alpha_c,\beta_c$. For the profile calculation use $H/c=TL_q/q$, $L_q=q-2z\,dq/dx$. Code `X,Y,W,F,rho,N` in `fluid` are **numerators**, the last after removing $z$; `H1` tests the separate null bracket. `pos` converts each variable to the Bernstein basis using exact rational coefficients, restricting only $x$ by bisection. It fails on unresolved pieces. The two extra mixture tests use different weights. The last three output lines give lower bracket endpoints in the scalings of §3, not decimal equality claims. These are independent calculations, not Lean proofs.

```python
from fractions import Fraction as R
from math import comb, pi, sqrt
from itertools import product
# Normal and one spacelike slice entry. Intrinsic signed slice curvature = -e.
for e,h,X,Y,v,w in product([-1,1],*[range(3)]*5):
 W=Y+2*X; s=-6*e*W; a=-3*(X+Y); b=-e*(3*X+Y)
 assert s==e*a+3*b
 box=-6*(w+3*h*v); norm=a*a+3*b*b
 def entries(g,r,hes):
  G=r-R(1,2)*s*g
  H1=2*hes-2*g*box+R(1,2)*g*s*s-2*s*r
  H3=g*r*r-R(2,3)*s*r+g*(R(1,4)*s*s-R(1,2)*norm)
  return (G,-e*H1/6,-e*H3)
 normal=entries(e,a,-6*e*w); sl=entries(1,b,-6*h*v)
 assert normal==(3*X,3*Y*W-6*h*v,-3*X*X)
 assert tuple(i-e*j for i,j in zip(normal,sl))==(-2*Y,4*Y*W+2*(w-h*v),4*X*Y)
print('tensor jets',486)
class P(dict):                      # (power of x,power of u) -> rational
 def __init__(self,a):
  if isinstance(a,dict): super().__init__((k,v) for k,v in a.items() if v)
  else: super().__init__({(0,0):R(a)} if a else {})
 def __add__(a,b):
  c=dict(a)
  for k,v in P(b).items(): c[k]=c.get(k,0)+v
  return P(c)
 __radd__=__add__
 def __neg__(a): return P({k:-v for k,v in a.items()})
 def __sub__(a,b): return a+-b
 def __rsub__(a,b): return -a+b
 def __mul__(a,b):
  c={}
  for (i,j),v in a.items():
   for (m,n),w in P(b).items(): c[i+m,j+n]=c.get((i+m,j+n),0)+v*w
  return P(c)
 __rmul__=__mul__
 def __pow__(a,n): return a*(a**(n-1)) if n else P(1)
 def dx(a): return P({(i-1,j):v*i for (i,j),v in a.items() if i})
 def cut(a,n):
  assert min(j for i,j in a)>=n
  return P({(i,j-n):v for (i,j),v in a.items()})
 def at(a,t): return P({(0,j):sum(v*t**i for (i,k),v in a.items() if j==k) for j in set(k for i,k in a)})
 def val(a,t): return a.at(t).get((0,0),0)
x=P({(1,0):R(1)}); z=1-x; U=P({(0,1):R(1)})
def poly(row): return sum(v*x**i for i,v in enumerate(row))
def pos(p,d=0,strict=False):
 # tensor Bernstein on [0,1] x [0,37/2000], then halve x as needed
 def ok(b,h):
  if min(b)>0 or (not strict and min(b)==0): return True
  if not h: return False
  l=[];r=[]
  while b:
   l.append(b[0]); r.append(b[-1]); b=[(v+w)/2 for v,w in zip(b,b[1:])]
  return ok(l,h-1) and ok(r[::-1],h-1)
 n=max(i for i,j in p); m=max(j for i,j in p)
 for k in range(m+1):
  t=[R(0)]*(n+1)
  for (i,j),v in p.items(): t[i]+=v*R(comb(k,j),comb(m,j))*R(37,2000)**j/comb(n,i)
  assert ok([sum(t[i]*comb(h,i) for i in range(h+1)) for h in range(n+1)],d)
def jet(v):                         # D(v/q^2)=T z m/q^3; D^2(v/q^2)=z n/q^4
 m=2*(q*v.dx()-2*q.dx()*v)
 return m,(1-3*x)*q*m+2*x*z*(q*m.dx()-3*q.dx()*m)
def fluid(u,B):
 L=q-2*z*q.dx(); g=q**2; G=R(1,K*K)*g*g
 X=x*L**2+z*G; E=q*(L+2*x*L.dx())-2*x*L*q.dx()-G; Y=z*E
 W=Y+2*X; m,n=jet(W); F=g+2*u*W-2*B*X
 rho=3*X*g-3*B*X**2-3*u*Y*W+6*u*x*z*L*m
 N=-2*E*F-2*u*(n-x*L*m)
 H1=z*(n-x*L*m)+2*Y*W
 pos(H1.cut(1 if isinstance(u,P) else 0).at(0),0,True)
 pos(-H1.cut(1 if isinstance(u,P) else 0).at(R(1,2)),0,True)
 return g,X,Y,W,F,rho,N
rows=[(680,[-820,485,-446,289,-129],[(2631,10,4799,0,2),(1813,14,5092,0,1)]),
 (760,[-558,223,-195,109,-57],[(2229,14,8527,117,7),(1517,20,7070,0,0)]),
 (821,[-388,101,-88,38,-24],[(1759,20,8111,83,6),(1238,28,5996,0,0)]),
 (616,[-1080,868,-980,1035,-1008,669,-235],[(3282,7,3653,0,3),(2609,R(17,2),3627,0,1)]),
 (615,[-1069,817,-890,898,-850,550,-194],[(2674,R(17,2),5570,0,2),(2212,10,6018,0,0)])]
count=0
for (K,cs,pairs),offsets,levels in zip(rows,[(12328076,2489533),(10101781,2920759),(9037860,2651573)],[(2,1),(1,0),(0,0)]):
 q=poly([1000]+cs)
 for i,(s,r,*_) in enumerate(pairs):
  u=R(s,100000);B=u*r;g,X,Y,W,F,rho,N=fluid(u,B)
  for p,d,lev in [(F-R(offsets[i],1000),21,i),(rho,42,0),(N,41,levels[i])]:
   cuts=[0]+[R(1,2),R(3,4)][:lev]+[1]
   for a,b in zip(cuts,cuts[1:]):
    y=a+b*x; t=P(0); terms=[p.get((k,0),0) for k in range(d+1)]
    for k,v in enumerate(terms[::-1]): t=y*t+v*(1+x)**k
    assert len(t)==d+1 and min(t.values())>0
    count+=len(t)
print('Table 2',count)
for K,cs,pairs in rows:
 q=poly([1000]+cs); core=len(cs)==5; floors=[]
 height=sum(R(v*comb(2*i,i),4**i*K) for i,v in enumerate([1000]+cs))
 assert height<1
 for s,r,j,h,d in pairs+([(1873,R(30773,1873),8769,None,6)] if K==760 else []):
  u=R(s,100000); B=u*r
  g,X,Y,W,F,rho,N=fluid(u,B); m,n=jet(Y); y=Y.val(0)/g.val(0); l=R(1,200 if core else 500)
  for p in [q-100,1001-q,rho-3*(1-B)*g**2,rho-z*N,2*rho-z*N-3*g**2,N-l*g**2]:pos(p,3)
  if core:
   pos(F-R('4978.757'),11); pos(N-689885673,16); pos(rho-R(456127914228267,10000))
   if K==680 and r==10: assert N.val(R('0.804641'))<689885674 and rho.val(1)==R(456127914228267,10000)
   if K==680 and r==14: assert F.val(R('0.264156'))<R('4978.758')
  # millionths: F, 2BX, D1, D2, amplitude (lower/upper), then central C|R|
  bounds=((6575,40000,1069000,1200000,1290000,1400000,3860000,4280000,1800000,2100000,6770000)
    if core else (10000,90000,1220000,1300000,1240000,1330000,3760000,4150000,2000000,2300000,7670000))
  a,b,c,e,I,J,M,H,S,T,A=[R(v,10**6) for v in bounds]
  pos(F-a*g,7);pos(e*g-2*B*X,7); assert (F-b*g).val(R(1,4))<0 and (2*B*X-c*g).val(R(1,4))>0
  if K==821 and r==28: assert (F-R('.006577')*g).val(R('.276'))<0
  if K==680 and r==10: assert (2*B*X-R('1.1995')*g).val(R('.229'))>0
  for p in [y*g-Y,y*g+Y,W,W.val(0)*g-g.val(0)*W]:pos(p)
  assert y>0 and (3*B*(X+Y)-S*g).val(0)>0 and (6*B*W-A*g).val(0)>0
  for sign in [1,-1]:
   for v in [3*B*(X+Y),B*(3*X+Y),6*u*W]:pos(T*g+sign*v,3)
   pos(H*y*g**2+sign*B*z*n,3)
  pos(J**2*y**2*g**3-B*x*z**2*m**2,3)
  assert (B*x*z**2*m**2-I**2*y**2*g**3).val(R(13,50)**2)>0 and abs(B*n.val(0))>M*y*g.val(0)**2
  if core: assert R('.11')<B*abs(jet(W)[1].val(0))/(g.val(0)*W.val(0))<R('.16')
  a0=3*10**6*K**4*N; a1=4*B*z*g**4
  pos(a0-j*a1,d,True); t=R(h,1024) if h is not None else R(1093,10000)
  assert (a0-(j+1)*a1).val(t)<0
  if h is not None: assert B*j>800 and B*(j+1)<2854
  floors.append(j)
 print(K,height,floors)
K=1; q=1+R(1,2000)*U*poly([-7400,16180,-2174,-1880,389])+R(1,100)*U**2*poly([-415,668,5020,-2246,-4027])
B=R(1,2)*(1+R(11,5)*U-R(57,4)*U**2)
g,X,Y,W,F,rho,N=fluid(U,B);m,n=jet(Y)
assert [sum(v*R(comb(2*i,i),4**i) for (i,k),v in q.items() if k==j) for j in [1,2]]==[R(-77617,256000),R(-193,12800)]
assert sum(v*R(37,2000)**(j-1) for (i,j),v in B.items())==R(16573167,592000)
for p in [q,F.cut(1),rho,rho-z*N,11*g-Y.cut(1),11*g+Y.cut(1), (R(2,5)*z*m.cut(1)-26*q**3).at(R(4,25)),(n.cut(1)-108*q**4).at(0)]:pos(p,0,True)
pos(N.cut(2),4,True)
print('tail',Y.cut(1).val(0),N.cut(2).val(0))
rat=R(37,3); u0=R(2631,100000); u1=R(1813,100000); u=4*u0*u1/(u0*(rat-10)+u1*(14-rat)); f=60*pi*u
print(u,round(f,6),round(6*(2.64+(1000/680)**2)*f,6))
print('lengths',round(1/sqrt(f),6),round(.68/sqrt(f),6))
print('central products',round(6*(2.64+(1000/680)**2)*u,6),round(6*(2.64+(1000/680)**2)*u*rat,6))
L0=R(3,4)*P({(i,0):v for (i,j),v in N.cut(2).items() if not j})
assert L0.val(1)>0
pos(10**9*L0-164904282*z,18,True)
assert (10**9*L0-164904283*z).val(R(1618989,12500000))<0
print('limit',L0.val(1),164904282)
for (K,cs,pairs),absx in zip(rows,[0,R(2113,20000),R(203331,2500000),0,0]):
 q=poly([1000]+cs); ceilings=[]
 for s,r,*_ in pairs:
  u=R(s,100000); B=u*r; N=fluid(u,B)[-1]
  num=3*K**4*N; den=4*z*q**8
  pos(10**9*num-804467*den,3,True)
  assert (10**9*num-2853625*den).val(absx)<0
  if K==616 and s==2609: assert (10**9*num-804468*den).val(0)<0
  if K==821 and s==1759: pos(10**9*num-2853624*den,12,True)
  if K==616: assert (10**6*num-3900*B*den).val(0)<0
  else: pos(10**6*num-4000*B*den,7,True)
  ceilings.append(R(10**6,B)*num)
  if K!=760: assert (ceilings[-1]-8876*den).val(R(83,1024) if K==821 else 0)<0
 if K==760:
  left,right=ceilings; w=R(7381,10000); mixed=(1-w)*left+w*right
  pos(mixed-8875*den,7,True)
  assert (left-right).val(0)>0 and (left-right).val(absx)<0
  for t in [0,absx]: assert (mixed-8876*den).val(t)<0
  print('mixed',1/((1-w)/14+w/20),8875)
print('absolute',804467,2853624)
```

Observed:

```text
tensor jets 486
Table 2 876
680 174023/174080 [4799, 5092]
760 194423/194560 [8527, 7070, 8769]
821 52535/52544 [8111, 5996]
616 1261335/1261568 [3653, 3627]
615 628277/629760 [5570, 6018]
tail -439/50 1882/125
2044287/98150000 3.926022 113.131369
lengths 0.504689 0.343188
central products 0.600181 7.402227
limit 654003/10000 164904282
mixed 1400000/77857 8875
absolute 804467 2853624
```
