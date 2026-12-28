# A04 · Independent correctness review of the revised open vacuum bounce

<!-- review: correctness 6b332b04241da63c7152398fed076ef56bcf11ca26a8478c66e0e29fdbc85125 -->

**Agent verdict: mathematical argument supported; minor clarifications and HOLD for submission.** I found no counterexample to the stated tuned theorem, the prescribed-positive-constant extension, or the *displaced* open-set claim. I do find nearby constrained data with **three** turns. Do not move the single-bounce neighborhood back to the quartic datum. Keep this as the ODE companion to the synthesis, not a new ANEC sign theorem or a quantum-state result. Independent clean replay, historical primary texts and human QFT-on-curved-spacetime review remain outstanding. This is an agent correctness assessment, not peer review, a new Lean certificate or submission clearance.

## 1. Evidence and scope

SHA-256, in revision order (the links track paths, the hashes identify versions):

| Evidence | Revision or role | SHA-256 |
|:--|:--|:--|
| Original draft | `09bb91e` | `1e4a20e6f53ef1f902da5275b3144ae36ef29e8f0a5f4e437727c2c690f913d8` |
| [Report 1](open-vacuum-bounce.review.md) | `09bb91e`, initial | `6c0f8804cedf5267663331471f28e3cb2bf9b0001c28f6d77ee94500e4f49bc0` |
| [Report 2](open-vacuum-bounce.review2.md) | `73387c7`, correctness | `f341cee9da64a818c27567c47545360ddc7f5723935239605418e1c779c1abd0` |
| [Report 3](open-vacuum-bounce.review3.md) | `73387c7`, physical relevance | `0292149c277638521db21f66899a4998c1a377274c8ebd67e323cb9bee6a2af9` |
| Previous draft | `fdf8f32`, still the committed version at `08faa4f87c1c68ee4346935adc7e33379accff46` | `2961811dc472d5985c9c7f9f94b2e80f0f11606fde88226c03e5fe549e51c66d` |
| [Reviewed draft](open-vacuum-bounce.md) | current revised text, not the committed predecessor | `6b332b04241da63c7152398fed076ef56bcf11ca26a8478c66e0e29fdbc85125` |
| [FRW synthesis](frw-anec-classification.md) | comparison only, notation, §5.2, Tables 6 and B.2 | `3ad5d4b8f3b61a3d6eaa4cb1f9dfa67cb3376c0692f1735962013ca7f92faece` |

All three prior reports address the original. I do not transfer the first recommendation to publish, nor treat the earlier lack of public inputs as current. Request sources: [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md), [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md), [012](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md), [029](../../logs/029-draft-and-request-reconciliation.md), at the checkout above. No other new report consulted. Equation numbers refer to the reviewed text; bracketed source numbers follow its bibliography.

| Symbol | Meaning in this report |
|:--|:--|
| $G,S_{\rm cl},T^Q$ | Total Einstein tensor, residual $G-T^Q$, prescribed local term; $\rho,P$ are comoving density and pressure |
| $\sigma,r,d$ | $\sqrt{-\alpha},\ \beta/\alpha,\ \Lambda\sigma^2/3$; $r,d>0$; tuned $d=r$ |
| $s,\ell,h,p,q,j$ | $t/\sigma,\ \log(a/\sigma),\ \ell',\ h',\ p',\ q'$; prime is $d/ds$, dot is $d/dt$ |
| $H,X,Y$ | $\dot a/a,\ H^2-a^{-2},\ \dot H+a^{-2}$ |
| $U,D,E,A$ | $\sigma^2(a^{-2},X,Y,R/6)$ respectively; $U_b$ is the quartic central value of $U$ |
| $L,F,V,C$ | Constraint, evolution RHS, auxiliary function and square-completion constant of (7)–(10) |
| $f,F_{\rm eff}$ | Metric-action derivative $1+2A$, null coefficient $1+2A+2rD$ |
| $\eta,\lambda,k$ | Conformal time, affine parameter $d\lambda=a\,dt$, chosen null tangent |
| $\kappa,\ell_{\rm P},\mathcal M$ | $8\pi G_N,\sqrt{G_N},\sigma^2\max(1,r)$ in $\hbar=c_{\rm light}=1$ units |

## 2. Independent mathematical checks

**Off shell (§3).** The coordinate calculation in §7 starts with (3), not the frame entries or the previous reports' grids. For $\sigma=1$ the contraction gives $R_{00}=-3(p+h^2)$, $R_{ii}/g_{ii}=p+3h^2-2U$ for spatial $i$, $R=6(2D+E)$ and $E_4=24D(D+E)$. The temporal term in $R_0{}^cR_{c0}$ is negative. The spatial Hessian is $-hR'g_{ij}$, whereas $\Box R=-R''-3hR'$. These signs give $\rho_3=-3D^2$, $\rho_3+P_3=4DE$, $\rho_1=-6hR'+3RE$ and $\rho_1+P_1=2(R''-hR')+4RE$. All 16 residual components reduce to $(\rho,\rho+P)=(3L,-2(j-F))$ with mixed entries zero. Restoring units multiplies these by $\sigma^{-2}$. The paper's 540-jet test also suffices conditional on its geometric inputs: $5\cdot3\cdot2\cdot2\cdot3\cdot3=540$, covering the separate degrees $(4,2,1,1,2,1)$.

The exact derivative $L'=2h(j-F)$ propagates the constraint but does not imply the field equation. For example $U\equiv1$, $h=p=q\equiv0$ has $L=r$ forever but $j-F=-(1+2r)$. The draft uses the independent spatial equation even at a turn. There is no division by $h$, $f$ or $F_{\rm eff}$ in the evolution.

**Continuation (§4).** With the tuned data $h'''(0)=1+2r$. A first return to zero would have $0<U<1$, contradicting (9) even if $p=0$. The sign of the mixed term in (10) is $+2(r-1)Up$, not its negative. Before any proposed exit by time $T$, $0<V\le CT$, $rh^3\le3CT$, $p^2\le hCT$; the $V$ and cubic terms in $2q$ together cost at most $5CT$. The linear coefficient is bounded by $2r+4$; integrating $h$ then bounds $\ell$. Thus $B$ uses the chosen horizon, not a stopping time. The coordinate clamp is nonexpansive, not necessarily smooth; the composed field is globally Lipschitz. At a first hit continuity would give norm at most $B$ instead of $B+1$. Reversal flips $h,q$ only and commutes with the clamp. Uniqueness for the true system glues the horizons and yields parity. Consequently $a/\sigma=1+(1+2r)s^4/24+O(s^6)$, not a quadratic minimum.

**Tail control and limits (§§4, 6).** Once $s\ge s_0>0$, (9) implies $hV\ge m=r(1-U(s_0))>0$. Thus $1/V\le h/m$ *before* decay is known, and $CU^2/V\le -CU'/(2m)$ closes (12). This is not uniform as the couplings tend to an axis. Integrating (10) bounds the squared-term integral by $6V(1)+6C\int_1^\infty U^2ds$. Now $p\in L^2$, and bounded $q$ rules out spikes of fixed height. Bounded $q'=F$ similarly forces $q\to0$: otherwise there are intervals of fixed length, fixed sign and magnitude bounded below for $q$, contradicting $p\to0$. Bounded $h$ then gives $h^2+rh^4\to d$, with the positive branch on the expanding end. For $d=r$ this yields precisely $(\sqrt{1+4r^2}-1)/(2r)$ for $h_*^2$. Also $F\to0$; the trace limit used in §6.2 is legitimate.

**R13v3M1 · minor, abstract.** Say “exponential lower bounds and limiting Hubble rates” as in (13) and §6.1. A rate limit alone need not imply $a\sim a_+ e^{h_*s}$. That stronger reading can in fact be justified here: on a sufficiently late expanding tail solve $L=d$ for $q$ using $2h>0$. In $(h,p,U)$ the linearization at $(h_*,0,0)$ has characteristic polynomial

$$
(\mu+2h_*)(\mu^2+3h_*\mu+1+2rh_*^2).
$$

All roots have negative real part. For deviation $v$, the linear flow has norm at most $K e^{-\omega s}$ for some $K,\omega>0$ (reduce to Jordan blocks); the smooth remainder is bounded by $\omega\|v\|/(2K)$ sufficiently late. Variation of constants and Grönwall give $O(e^{-\omega s/2})$ decay. Hence $h-h_*$ is integrable and $\ell-h_*s$ has a finite limit. Reverse the past; the constants need not agree without symmetry. This is an additional analytic check, not a formal claim.

**A15 and the neighborhood (§6.1).** The positive root obeys $(r+1)U_b^2-U_b=d$ and gives $q'(0)=2d+U_b$. At an expanding entry $h>0$, $U_0<U_b$, the last term in (14) is at least $(U_b-U_0)d/U_b=:m_b>0$ until any first zero. This excludes the zero. Use $V(s_0)+CU_b^2(s-s_0)$, not $Cs$, and $2+2\lvert r-1\rvert U_b$ in reconstructing $q$. The finite initial $\ell(s_0)$ must be retained. The bound $(\log V)'\le-CU_b U'/(2m_b)$ then gives both uniform control and a positive lower expansion rate. Reverse the past. This works for every fixed $d>0$, not by taking $d\downarrow0$; at zero the displayed $m_b$ vanishes. The floor is $\sigma/\sqrt{U_b}$ for this quartic orbit, not necessarily $\sigma$.

At the quartic point $L_U=2(1+r)U_b-1>0$ and $dU/d\ell=-2U\ne0$. Smooth dependence on a common $[-\delta,\delta]$ preserves $q'>0$ and the two strict outward entry tests on a relative neighborhood. At $h=q=0$, $p=\epsilon>0$, solve for $U$ with $d+\epsilon^2$ in place of $d$. Then $q$ changes sign from negative to positive, so $p\ge\epsilon$ on the compact interval. After a second shrink around this **displaced** datum, $p>\epsilon/2$ and opposite endpoint signs give just one simple crossing. Neither time symmetry nor $h=q=0$ has to be imposed on that open set.

**R13v3M2 · scope guard, not a defect in §6.1.** Change only $p=\epsilon$ to $p=-\epsilon$ at the constrained turn. Both outward tests and $q'>0$ still hold for small $\epsilon$. Now $h$ is positive immediately to the left and negative immediately to the right of zero. Each side needs a further zero; there are exactly three, since four would force $h'''=q'=0$ by Rolle. The outer ones are simple minima ($p$ decreases to $-\epsilon$ then increases and $h$ must cross on both sides); zero is a maximum. Thus a whole relative neighborhood of the quartic point cannot guarantee a *single* bounce. Retain the displacement when summarizing A15. No linearized PDE stability or uniform whole-orbit closeness follows.

**Chart, spacetime and integral (§5).** $w=e^{-x}$ ranges over all positive heights. No hemisphere, quotient or finite-time cut is imposed. A wider Minkowski wedge continues the conformal image, not the physical metric. A bounded coordinate time end makes $x$ Cauchy by the radial speed estimate, hence bounds $e^{-x}$ there and yields transverse limits. The affine clock covers both ends since $a$ has a positive floor. For $k=(1/a,1/a^2,0,0)$ the Christoffel terms cancel the affine derivatives $-H/a^2,-2H/a^3$. On every absolutely continuous future timelike competitor, $d(\eta-x)/dv$ with respect to its parameter $v$ is strictly positive a.e., including transverse detours, whereas $\eta-x$ is constant on the line. This is achronality, not just absence of conjugate points. $G(k,k)=-2Y/a^2$ gives

$$
\int |G(k,k)|\,d\lambda\le\frac{4(C_P+1)e^c}{c\sigma^2},\qquad
\int G(k,k)\,d\lambda=-2[H/a]_{-\infty}^{+\infty}-2\int (H^2+a^{-2})\frac{dt}{a}<0
$$

for the tuned bounds (13). Both endpoint terms vanish separately. $S_{\rm cl}(k,k)=0$, so the local term has the same affine integral. Neither a symmetric principal value nor the zero convention for a nonintegrable Lean integral is involved.

For ordinary global hyperbolicity, time is temporal, and reachability in conformal time is exactly the hyperbolic distance inequality. Diamonds are closed in compact time strips times compact hyperbolic balls. For **every** affine geodesic the spatial vector $a^2 dZ/d\lambda$ is parallel, of constant norm $P_0$ in the unit slice. Thus the spatial speed is $P_0/a^2$, and the squared temporal speed is $P_0^2/a^2$ minus the constant metric norm squared of the tangent. Bounded speeds keep the phase point in a compact set on every finite affine interval, even through spacelike turns. This gives full geodesic continuation. Only now apply [9, Theorem 1, p. 1; §2, pp. 4–5](https://arxiv.org/pdf/1704.00353v4#page=1): smooth, time-oriented, globally hyperbolic and timelike geodesically complete imply no proper same-dimensional Lorentzian $C^0$ extension. The same argument works with the positive floor and two controlled ends of §6.1. This is stronger than the chart predicate and not exported by (5).

## 3. Physical scope and further stress tests

**Abstract and signs.** The title and abstract identify the unreduced open equation, negative pair, tuned $\Lambda\lvert\alpha\rvert=3r$, central amplitude 6, derivative ratio $1+2r$, sign changes and the narrower scope of the Lean record. “Vacuum” means only $S_{\rm cl}=-\Lambda g$. No Alcubierre or state inference follows. In the body, the collider exclusion is for the stated class; keep that restriction when shortening “ordinary unitary conformal matter.”

**Fixed constants (§6.2).** The trace is $-R+4\Lambda=\alpha\Box R-\beta E_4/2$. In the quartic families $\Box R\to0$, $E_4\to24h_*^4/\sigma^4>0$ on either end. At zero $E_4=0$ and $\Box R=-6(2d+U_b)/\sigma^4\ne0$. These two trace rows are independent. On the same geometry, at fixed renormalized $G_N,\Lambda$ and without other traceful terms, the end fixes $\beta$, then the center fixes $\alpha$. A conserved traceless isotropic difference can supply a radiation constant $\rho a^4$, not a trace correction. Matching traces alone never constructs a state. In particular calling $G-T^Q$ a residual is essential.

With $N_E=n_s+11n_D+62n_v$ (real conformal scalars, Dirac fermions, Maxwell fields; half a Dirac count per Weyl or Majorana), the gravitational coefficients are

$$
\beta=2\kappa a_4/(4\pi)^2=\ell_{\rm P}^2 N_E/(360\pi),\qquad
\alpha=\ell_{\rm P}^2(n_s+6n_D+\chi_{\rm vec}n_v)/(360\pi)-12\kappa\zeta.
$$

The vector weight is $-18$ for the point-splitting/zeta convention in [14], $+12$ for its dimensional convention. The shift is for the **full** Lorentzian $+\zeta\int\sqrt{-g}R^2$: inverse-metric variation divided by $\sqrt{-g}$ gives $-\zeta H^{(1)}$, hence stress $+2\zeta H^{(1)}$. Half the action gives half the shift. Nothing here shifts the Euler sign. Only a *magnitude* match could yield $\sigma/\ell_{\rm P}=\sqrt{N_E/(360\pi r)}$ and $\lvert R_b\rvert\ell_{\rm P}^2=2160\pi r U_b/N_E$ (about 6786 at unit entries); low scalar curvature in Planck units needs $\sigma^2\gg6U_b\ell_{\rm P}^2$. It does not imply small relative corrections.

**R13v3M3 · minor normalization clarification, (16).** Make explicit that [14, (2.9), (2.11)] uses a *Euclidean* coefficient: it adds **positive** twelve times that coefficient to its trace-Laplacian weight. For $t=-i\tau$, $I_E=-iI_L$ after continuation gives the opposite action coefficient to the manuscript's $\zeta$. Thus there is no contradiction with $-12\kappa\zeta$; equating the two printed action coefficients without that conversion would reverse the sign. This is not a change to (16).

**Minima and a sharper local check (§6.3).** In the quartic family the attained minima satisfy

$$
1-2U_b-2C_P\le\min f\le 1-2U_b,\qquad
1-2(1+r)U_b-2C_P\le\min F_{\rm eff}\le 1-2(1+r)U_b.
$$

Indeed $p\ge-C_P$, $U\le U_b$, and the central values are below both respective end limits. For the tuned case the two upper bounds are $-1,-1-2r$; both signs reverse before infinity. For general $d$ only the null coefficient is forced negative at the quartic turn. Replace $U_b$ by $\sup U$ in the lower estimates for displaced data. The $r=100$ sample in §7 is evidence against identifying the central $f$ with its global minimum, not an enclosure.

At a turn write $K_r=1+r$, $B_t=2K_rU-1>0$. Then $B_t^2=1+4K_r(d+p^2)$, $F_{\rm eff}=2p-B_t<0$, and

$$
K_r F_{\rm eff}^2-r(1+4K_rd)=(2K_rp-B_t)^2.
$$

Thus $F_{\rm eff}\le-\sqrt{4rd+r/(1+r)}<-2\sqrt{rd}$. Equation (17) is valid but not sharp. Equality in the stronger bound occurs for **local data** $p=\sqrt{(1+4K_rd)/(4K_r r)}$, $U=p+1/(2K_r)$, $h=0$, arbitrary $q$; these satisfy the constraint and have positive slope. Smooth local existence suffices. No assertion that such data lie in the displaced global neighborhood or attain any global minimum.

**Joint tests.** At a quartic center $\sigma^2R_b=-6U_b$, $\dot R_b=0$, $\sigma^4\ddot R_b=6(2d+U_b)$, and $\lVert\mathrm{Riem}\rVert_{\max}=U_b/\sigma^2$ in the comoving frame. The relative derivative length is $\sigma/\sqrt{1+2d/U_b}$. Since $U_b>1/(1+r)$, $\mathcal M\lvert R_b\rvert>3$ and $\mathcal M\lvert\ddot R_b/R_b\rvert>1$. In the tuned case the two scalar amplitudes are $6,6r$ on the two respective coupling scales. These are exact failures of (19) even at unit cutoff, persisting at sufficiently small displaced simple minima by continuity; at a general turn $\mathcal M\lvert X\rvert>1/2$ already excludes cutoff $0.1$.

**R13v3M4 · diagnostic distinction, optional strengthening.** The first-derivative condition in (19) alone precludes crossing zero at *any* finite cutoff: $\lvert\dot R\rvert\le c_R\lvert R\rvert$ propagates any zero by Grönwall. Here $R_b<0$ and $R\to12h_*^2/\sigma^2>0$. Moreover at $A=0$, (15) gives $A''+3hA'=2d+2rD^2>0$, whereas the two undivided derivative bounds would force both derivatives zero. This is separate from the nonzero-center test and from the synthesis's global $D_j$ ratios. Since $E''(0)=2d+U_b>0$ at a quartic center, its central denominator is not the global supremum. No estimate of global $D_2$ follows just by substituting that central ratio.

The synthesis's mixed-Ricci amplitude can also be tested without estimating derivatives: $A_{\rm amp}=\sup\max(\lvert\alpha R\rvert,\max_i\lvert\beta\lambda_i(\mathrm{Ric})\rvert)$. At a turn the dimensionless mixed eigenvalues are $3p,p-2U$ (the latter triple). Thus $2U\le\lvert p-2U\rvert+\lvert3p\rvert/3$ gives $rU\le2A_{\rm amp}/3$, and $2\lvert U-p\rvert\le A_{\rm amp}/3$. The constraint yields

$$
1+d/U+(U-p)^2/U=rU+2(U-p)\le A_{\rm amp}.
$$

So no turn with $r,d>0$ passes even a unit ceiling in that alternative simultaneous test. This does not equate the two amplitude definitions or prove anything about all FRW models.

**Energy conditions (§6.4).** “No” is failure somewhere; tuned central pairs are scaled by $\sigma^2$. A negative null sum also excludes SEC by timelike limits. The residual is an exact cosmological term, not an identified material fluid.

| Tensor | Central $(\rho,\rho+P)$ scaled | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|:--|
| $S_{\rm cl}=-\Lambda g$ | $(3r,0)$ | saturated | yes | yes | no |
| Total $G$ | $(-3,-2)$ | no | no | no | no |
| Model $T^Q$ | $(-3-3r,-2)$ | no | no | no | no |
| $-\alpha H^{(1)}/6$ | $(-3,4r-2)$ | no | no | no | no |
| $-\beta H^{(3)}$ | $(-3r,-4r)$ | no | no | no | no |
| Independent state stress | not specified | unknown | unknown | unknown | unknown |

The individual unscaled tensors have the same verdicts since both multipliers are positive. For the first correction, the null sum is $-2(1+2rD)E/\sigma^2$; take two increasing positive levels below the future limit of $D$ and use the last lower-level hit before the first upper one. Somewhere between them $D>0$, $D'=2hE>0$, defeating NEC even when $4r-2\ge0$. No monotonicity of $D$ on the whole tail is needed. This persists for §6.1, where $E=p+U>0$ at the minimum, the scaled total and model null sums are $-2E$, the third correction's is $-4rUE$, and the residual density is $3d/\sigma^2$.

## 4. Primary-text comparisons

I used equations and theorem statements, not search summaries, as evidence. Versioned locations below refer to the linked texts.

- [1, v2, p. 2, Flat/Open theorem, (4)–(6) and footnote 1](https://arxiv.org/pdf/2510.13971v2#page=2): nonstatic positive $C^2$ evolution, bounded curvature invariants and null completeness. Same affine weighting and negative open bulk term. [Publication metadata](https://api.crossref.org/works/10.1103/mn3v-myzc) confirm *Phys. Rev. D* **113**, 083530 (2026); equations checked in the preprint. [2, v2, §§2–3, (2.1)–(2.6), Theorem 1, (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=4): same signature and gravitational normalization, complete boundaryless slices and both affine ends. The joint lower limit needs no convergence; even the value of an existing independent-endpoint integral is not a proof of absolute convergence. Here (13) supplies that. Compare also [2, (5.1)–(5.5)](https://arxiv.org/pdf/2605.18965v2#page=7) for the isotropic sign tests.
- [3, scan pp. 10–11, (1)–(6), (12)–(15), (18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2): $+---$, conformal time, negative RHS in (2). The text after (5) eliminates the fourth derivatives by finite renormalization. $J_{00}=a^{-2}$ means comoving $a^{-4}$; (15), (18) give a quadratic minimum and asymptotic $a\propto e^\eta$, i.e. Milne in proper time. Not this vacuum law or these exponential proper-time ends.
- [5, v1, (2.1), (2.12)–(2.14), §III (3.1), §IV (4.1)–(4.7)](https://arxiv.org/pdf/2308.11040v1#page=9): $G_N=1$ rather than $8\pi G_N=1$, same first tensor, opposite third tensor with plus prefactor. The species weights match the dimensional prescription after gravitational rescaling. Includes a radiation-free exact **closed** de Sitter solution, not just order reduction. [14, v4, (2.1)–(2.11), (2.12)–(2.16), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): Euclidean positive-curvature convention, species and scheme weights as above, independent radiation integration constant, round four-sphere continued to closed de Sitter. An open slicing of this de Sitter metric has $X>0$, excluding a turn. Do not generalize this to every instanton discussed there.
- [6, v3, (1)–(2) and following paragraph, (7), (23)](https://arxiv.org/pdf/1301.5002v3#page=7): removable type D, flat-vacuum normalization, covariant-metric variation and a bracket $2H^{(3)ab}$. [7, v2, (1.1) and pp. 3–4](https://arxiv.org/pdf/1603.03771v2#page=3): for the indicated parity-preserving unitary 4D CFT with unique stress tensor, $1/3\le a_4/c_4\le31/18$. Positive stress normalization then excludes negative $\beta$. [8, v2, Condition 1, pp. 2–3](https://arxiv.org/pdf/0705.3193v2#page=2) requires semiclassical self-consistency with induced quantum plus classical stress, well below Planck curvature. Neither the model-law proof nor the small-Planck-curvature rescaling provides that.
- [15, scan p. 3730, end of §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11): perturbative constraints eliminate solutions without a Taylor expansion in the perturbative parameter; exact higher derivatives need not approximate the constrained theory. [10, v1, (2.3), (2.5), (3.1)–(3.11), (3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=12): arbitrary spatial curvature; third tensor reversed and on the left, $\hbar\alpha_3=-\beta$; (3.8) uses nonzero $\dot a$. Direct zeroth-order vacuum substitution at fixed $\Lambda$ gives $X_0=\Lambda/3$, $Y_0=0$, $H^{(1)}=0$, $\rho_3=-3X_0^2$. Thus $H^2=a^{-2}+X_0+\beta X_0^2$ at first order, strictly positive for $\lvert\beta\rvert X_0\ll1$. This is not the tuned scaling limit. [16, v2, (6)–(9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=3): positive metric derivative assumed in the focusing test and opposite flat FRW scalar convention. Neither that positivity nor absence of an Euler tensor holds here. [9] is applied separately in §2.
- **Unchecked, not negative evidence:** [4, Anderson II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [12, Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757) (APS PDF 403, publisher full-text API 401); [11, Starobinsky](https://www.sciencedirect.com/science/article/abs/pii/037026938090670X) (PDF 403; [CERN record](https://cds.cern.ch/record/475628) not an equation check); [13, Azuma–Wada](https://doi.org/10.1143/PTP.75.845) (publisher 403). No claim of priority or historical nonoverlap.

## 5. Formal scope and reproducibility

**Archive.** Anonymous raw GETs for all nine files at [public revision `ac594619384a5e967345031d24b2ecf6b5ba4809`](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) returned 200 and matched the checkout by SHA-256, including `src/Statements.lean`, [checksums](../proofs/anec-m2gh-u3-all/SHA256SUMS) and [receipt extract](../proofs/anec-m2gh-u3-all/receipts.json) (`436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe`). All listed hashes matched. Read-only `proof_status` on `anec-m2gh-u3-all` gave intact challenge and the same two source digests after removing numbered prefixes and restoring the final LF:

- [Challenge.lean](../proofs/anec-m2gh-u3-all/Challenge.lean), 285 lines: `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`.
- [src/Main.lean](../proofs/anec-m2gh-u3-all/src/Main.lean), 3,185 lines: `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`.

[Toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) `leanprover/lean4:v4.35.0`; [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) disables both implicit options. [Manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) SHA-256 `01d5da5b76a31779402ec9dcd5a9d6fec872fcf909c4fefee1985091c6c1aa84`: input tag `v4.35.0`, resolved Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake and export HEAD. The other resolved pins, abbreviated here, are plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json): Challenge against Main, only `MasterConjecture.m2gh_open_neg_all`, nanoda enabled, `Classical.choice`, `Quot.sound`, `propext` permitted and recorded.

**Order and limits.** 2026-12-12 UTC, project creation 04:21:22, submission 181 proved at 04:22:32 (no errors or sorries), plain 141 accepted/0 at 04:24:15, paranoid 142 accepted/0 at 04:31:15, both binding the two hashes above. Both report nanoda and default Lean; 142 adds leanchecker-paranoid, lean4lean, con-leche and con-ron. The path history runs `09bb91e` → `73387c7` → `8c403a4` (proof backfill) → `fdf8f32` → current working revision. These are not ordered public commits for the original challenge and subsequent proof development. The [guide](../proofs.md) documents the manifest warning and unsigned extracts. Original dependency cache, raw historical logs and pre-export ordered edits are missing from the public bundle: **internal-only, not replayable as a historical run**. Exact public inputs are available; independent clean replay is not established. No proof or build job run.

**Definition match.** The first 271 lines match. Challenge 18–64 fixes component derivatives, curvature and (1). Lines 103–134 use affine parameter on all of $\mathbb R$, nonzero null velocity and absolutely continuous timelike competitors; 158–191 require smooth Lorentz signature, $g^{00}<0$, all 16 field equations and a separate `Integrable` premise. Lines 199–237 and 245–271 impose the conformal pullback (no surjectivity), smooth conserved total and residual, residual NEC or causal WEC, and endpoint limits for future causal curves on every compact interval with positive time derivative a.e. The vacuum law includes WEC and **some** $\Lambda\ge0$. The earlier flat radiation definitions do not constrain this root. Challenge 279–282 matches Main 3162–3183; the placeholder at Challenge 283 is specification only.

Main 725, 746–747, 852–856, 925–929, 951–956, 1099–1103, 1232–1238 implement the horospheric metric, signed tensor components and residual law. Lines 1246, 1328, 1375, 1587 and 1805–1815 give the conformal map, affine line, achronality, endpoints and finite negative average. Lines 1938–1973, 2035–2044 are the tuned ODE and conditional estimates; 2372, 2406, 2604, 2719, 2744 and 2863–2867 supply truncation, nonescape, global existence and smooth bounds. Lines 2961–2977, 2984–2990, 3061–3075 and 3079–3103 connect those bounds to the contradiction with $\Lambda=3r/\sigma^2$ (the proof can use $C_P+e^{2c}$ instead of $C_P+1$). The three strict-quadrant negations follow by inclusion, not three independent dynamical constructions. The exported proposition is (5), **not** the full text of Theorem 1, parity, quartic coefficient, equality (4), all-geodesic completeness, inextendibility, limiting rates, A15, stability, the table or a matter interpretation.

## 6. Individual dispositions for this digest

“Met” is local to this draft; it closes no sibling request or submission gate.

| Request | Finding |
|:--|:--|
| R13a | Met, §5: isotropy, spatial pressure independence and geodesic comoving flow; Bianchi also suffices. |
| R13b | Met, §§4, 7: parity and quartic Taylor term marked analytic. |
| R13b.1 | Met, §§5, 7: exact integral separated from the exported negations. |
| R13c | Met, reference 1: publication metadata and version of equations distinguished. |
| R13d | Public archive met, §7; independent clean replay remains R1. |
| R13e | Met analytically, §6.1; fixed positive $d$ generalized, no transfer of certificates. |
| A04-M1 | Met, §6.3: amplitude and derivative obstruction also for A15; see M4 above. |
| A04-P1 | Met, §§6.2, 6.4: trace independence and fixed-constant order reduction. |
| A04-P2 | Met, (17)–(18): negative upper bound at turns versus lower estimates on minima; samples labeled. |
| S04a (.1, .4, .5) | ODE, sign, ratios, complete spacetime and credited inextendibility met. Clarify abstract per R13v3M1. |
| S04b (.2) | Met: §6.1 versus §§2, 7; distinct quantifiers. |
| S04c (.3) | Met: genuine relatively open set about displaced data; keep R13v3M2 guard. |
| S04d (.6), 029 | Heading and former raw table-header bar repaired; R13d replay limitation remains. |
| R1 | Partial: source and definition checks above, no independent clean replay. |
| R2 | Substantive scales and sign dictionary met; minor Euclidean/Lorentzian bridge R13v3M3. |
| R3 | A02-specific; analogous joint tests here fail analytically, not just numerically. |
| R4 | A02-specific cut and proper-map issue absent here; full domain examined. |
| R5 | Met: residual terminology, Table 1, global failure versus unknown distinguished. |
| R6 | A01 sphere not applicable; complete hyperbolic slice has no antipodal cut. |
| R7 | Companion status justified by detailed continuation proof; synthesis §5.2 uses the same reduction. Table B.2 still points at `2961811d`; refresh the binding when incorporating this revision. |
| R8 | Open: human specialist in quantum field theory on curved spacetime before any submission. |
| R9 | Met: cosmological title and abstract; no propulsion inference. |
| S10a | Local crosswalk matches §5.2; no claim to have reverified the series-wide coefficient map. |
| S10b | Local dictionary, scales and exclusions met. Negative Euler branch cannot fill physical-sign or slow-variation cells. |
| S10c | Mathematical existence result, not pipeline reproducibility or a state theorem. Keep P05 separate. |
| S10d | Source, amplitude, coupling and completeness distinguished. Keep (19) distinct from global ratios. |
| S10e | Single heading structure, local table and numbered sources; preserve $U,D,F$ crosswalk to synthesis $U_s,D_s,\mathcal F_{\rm ode}$. |
| S11a | Open: primary access gaps in §4, no priority inference. |
| S11b | Direct comparisons above, including Simon journal p. 3730, not just a substitute text. |
| S12a | Correctness role and independent calculation below. Separate physics role on the identical digest not attested here. |
| S12b | Reproducible coordinate reduction and available chronology supplied; historical and clean-replay limits remain. |
| S12c | Individual dispositions recorded. Hold for outstanding checks and R8. |

## 7. Attached independent calculation

Command: `python3 -I -` with the block on standard input, assertions enabled, standard library only. I ran the two parts in isolated Python eval namespaces. No supplied program or proof was executed. Exact part: $\sigma=1$, coordinate ordering $(t,x,y,z_{\rm spatial})$; code `u` is $U$, `z` denotes $e^{2x}$, `G` the connection, `B` Ricci, `H` the scalar Hessian, `K` the full Riemann square. Differentiate the diagonal metric with $U'=-2hU$ and $\partial_x e^{2x}=2e^{2x}$; $j$ is a free jet. No derivative beyond $j$ is used. `J` is twelve times the residual. Exact integer Laurent arithmetic tests all components, not just one spatial index or a trajectory.

Floating-point part: solve for $A''$ from the null equation (6) and then $q'$, RK4 over $0\le s\le10$ for $r=1$ and $0\le s\le2$ for $r=100$, tuned zero data. Columns: $r$, steps per unit, sampled maximum absolute $E$, sampled ratios $\max\lvert E'\rvert/\max\lvert E\rvert$ and $\max\lvert E''\rvert/\max\lvert E\rvert$ **before** multiplying by active-scale factors, sampled minimum $f$, its time, sampled minimum $F_{\rm eff}$, maximum sampled constraint drift. These reproduce the reported rounding, not global extrema, error bounds or stability.

```python
from itertools import product
class P(dict):  # Laurent polynomials on U and z; other powers nonnegative
    def __init__(self, terms):
        super().__init__((k,v) for k,v in terms.items() if v)
    def __add__(a,b):
        c = a.copy()
        for k,v in lift(b).items(): c[k] = c.get(k,0)+v
        return P(c)
    __radd__ = __add__
    def __neg__(a): return P({k:-v for k,v in a.items()})
    def __sub__(a,b): return a+(-b)
    def __rsub__(a,b): return (-a)+b
    def __mul__(a,b):
        c = {}
        for x,v in a.items():
            for y,w in lift(b).items():
                k = tuple(i+j for i,j in zip(x,y))
                c[k] = c.get(k,0)+v*w
        return P(c)
    __rmul__ = __mul__
    def diff(a,i):
        return P({k[:i]+(k[i]-1,)+k[i+1:]:k[i]*v for k,v in a.items() if k[i]})
    def half(a):
        assert all(v%2 == 0 for v in a.values())
        return P({k:v//2 for k,v in a.items()})
e = (0,)*7
def lift(b): return b if isinstance(b,P) else P({e:b})
def var(i,n=1): return P({e[:i]+(n,)+e[i+1:]:1})
h,p,q,j,u,z,r = map(var,range(7))
def t(a): return p*a.diff(0)+q*a.diff(1)+j*a.diff(2)-2*h*u*a.diff(4)
def d(i,a): return t(a) if i==0 else 2*z*a.diff(5) if i==1 else lift(0)
g = [lift(-1),var(4,-1),z*var(4,-1),z*var(4,-1)]
w = [lift(-1),u,u*var(5,-1),u*var(5,-1)]
I = range(4)
def ij(n): return product(I,repeat=n)
def m(a,b): return g[a] if a==b else lift(0)
G = {(a,b,c):(w[a]*(d(b,m(a,c))+d(c,m(a,b))-d(a,m(b,c)))).half() for a,b,c in ij(3)}
D,E = h*h-u,p+u
Riem = {}
for a,b,c,k in ij(4):
    Riem[a,b,c,k] = d(c,G[a,b,k])-d(k,G[a,b,c])+sum(
        G[a,c,i]*G[i,b,k]-G[a,k,i]*G[i,b,c] for i in I)
    sec = (p+h*h if a*b==0 else D)*g[b]
    assert Riem[a,b,c,k] == sec*(int((a,b)==(c,k))-int((a,b)==(k,c)))
B = {(a,b):sum(Riem[i,a,i,b] for i in I) for a,b in ij(2)}
R = sum(w[i]*B[i,i] for i in I)
H = {(a,b):d(a,d(b,R))-sum(G[i,a,b]*d(i,R) for i in I) for a,b in ij(2)}
box = sum(w[i]*H[i,i] for i in I)
S = sum(w[a]*w[b]*B[a,b]*B[a,b] for a,b in ij(2))
K = sum(g[a]*w[b]*w[c]*w[k]*Riem[a,b,c,k]*Riem[a,b,c,k] for a,b,c,k in ij(4))
assert R == 6*(2*D+E) and K-4*S+R*R == 24*D*(D+E)
L = D+r*D*D+u*u+2*u*h*h+6*h*h*p+2*h*q-p*p
F = -(1+2*r*D)*E-3*h*q-6*p*p-2*p*u+2*h*h*u+2*u*u
for a,b in ij(2):
    H12 = 4*H[a,b]+m(a,b)*(R*R-4*box)-4*R*B[a,b]
    H312 = 12*sum(B[a,i]*w[i]*B[i,b] for i in I)-8*R*B[a,b]+m(a,b)*(3*R*R-6*S)
    J = 12*B[a,b]-6*R*m(a,b)-H12-r*H312
    assert J == (36*L if a==b==0 else (-36*L-24*(j-F))*m(a,b))
assert t(L)==2*h*(j-F)
V3 = 6*q+18*h*p+6*(1-(r-1)*u)*h+4*r*h*h*h
assert h*V3==3*(p*p+L+u-(r+1)*u*u+h*h)+r*h*h*h*h
v = (r-1)*u-6*p
assert 2*(t(V3)+6*(F-j)) == ((r-1)*(r-1)+24*(r+1))*u*u-12*u-v*v
k = 1+r; b = 2*k*u-1; d0 = k*u*u-u-p*p
assert k*(2*p-b)*(2*p-b)-r*(1+4*k*d0)==(2*k*p-b)*(2*k*p-b)
print('256 Riemann, 16 residual, scalar/Euler, L derivative, two V identities, turn square: exact')

from math import exp
def integrate(r,T,n):
    def rhs(y):
        h,p,q,l = y
        u = exp(-2*l); x = h*h-u
        ap = 4*h*p+q+2*h*u
        app = h*ap-(1+2*r*x+2*(2*x+p+u))*(p+u)
        return (p,q,app-4*p*p-4*h*q-2*u*(p-2*h*h),h)
    y = (0.,)*4
    lo = cf = float('inf'); peak = one = two = drift = 0.
    def move(k,m): return tuple(a+b/(m*n) for a,b in zip(y,k))
    for i in range(n*T+1):
        h,p,q,l = y; a = rhs(y); u = exp(-2*l); x = h*h-u
        f = 1+2*(2*x+p+u)
        if f<lo: lo,at = f,i/n
        cf = min(cf,f+2*r*x)
        peak = max(peak,abs(p+u)); one = max(one,abs(q-2*h*u))
        two = max(two,abs(a[2]+(4*h*h-2*p)*u))
        drift = max(drift,abs(x+r*x*x+u*u+2*u*h*h+6*h*h*p+2*h*q-p*p-r))
        if i==n*T: break
        b = rhs(move(a,2)); c = rhs(move(b,2)); e = rhs(move(c,1))
        y = tuple(v+(A+2*B+2*C+D)/(6*n) for v,A,B,C,D in zip(y,a,b,c,e))
    print(r,n,*('%.6f'%v for v in (peak,one/peak,two/peak,lo,at,cf)),'%.3e'%drift)
for n in (2000,4000):
    integrate(1,10,n)
    integrate(100,2,n)
```

Observed output:

```text
256 Riemann, 16 residual, scalar/Euler, L derivative, two V identities, turn square: exact
1 2000 1.736528 1.132347 3.486693 -1.000000 0.000000 -3.000000 6.017e-14
100 2000 16.158651 21.572521 443.229871 -15.190282 0.448500 -201.000000 1.166e-07
1 4000 1.736528 1.132347 3.486693 -1.000000 0.000000 -3.000000 1.710e-14
100 4000 16.158651 21.572847 443.229871 -15.190282 0.448500 -201.000000 7.331e-09
```
