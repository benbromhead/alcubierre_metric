# A04 · Independent physical-relevance review
<!-- review: physics 6b332b04241da63c7152398fed076ef56bcf11ca26a8478c66e0e29fdbc85125 -->

**Agent verdict: HOLD external submission. Retain as a mathematical companion, not a physical vacuum model.** The [revision](open-vacuum-bounce.md) supports global existence for the specified fourth-order law. The negative affine integral is real and absolutely convergent; the ordinary conformal-field interpretation fails even at the trace level. Changing the radius or displacing the bounce does not give a controlled small-correction solution. No error found that overturns the scoped construction. I would not transfer the first report's publication recommendation. Primary-source gaps, independent replay and **human specialist review in quantum field theory on curved spacetime** remain open. This is an agent assessment, not peer review or a Lean certificate.

## 1. Evidence and scope

SHA-256 of the reviewed text (43,891 bytes): `6b332b04241da63c7152398fed076ef56bcf11ca26a8478c66e0e29fdbc85125`. I checked the path history and retrieved these earlier public bytes in order:

| Revision | Evidence | SHA-256 |
|---|---|---|
| `09bb91e` | [Original](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/open-vacuum-bounce.md) | `1e4a20e6f53ef1f902da5275b3144ae36ef29e8f0a5f4e437727c2c690f913d8` |
| `09bb91e` | [Report 1](open-vacuum-bounce.review.md) | `6c0f8804cedf5267663331471f28e3cb2bf9b0001c28f6d77ee94500e4f49bc0` |
| `73387c7` | [Report 2](open-vacuum-bounce.review2.md) | `f341cee9da64a818c27567c47545360ddc7f5723935239605418e1c779c1abd0` |
| `73387c7` | [Report 3](open-vacuum-bounce.review3.md) | `0292149c277638521db21f66899a4998c1a377274c8ebd67e323cb9bee6a2af9` |
| `8c403a4` | [Proof backfill, checksum list](../proofs/anec-m2gh-u3-all/SHA256SUMS) | `f80490195e32e641e67cd4898bfbf5cd6289225c152c3467b7c60a2d09caa21c` |
| `fdf8f32` | [Previous draft](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/open-vacuum-bounce.md) | `2961811dc472d5985c9c7f9f94b2e80f0f11606fde88226c03e5fe549e51c66d` |

All three older reports target the original, **not** either revision. Request snapshots (SHA-256 prefixes): [002](../../logs/002-six-draft-review.md) `4003a69e`, [003](../../logs/003-review-requests.md) `f7b883ed`, [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) `ce238031`, [012](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md) `ac0b5d61`, [029](../../logs/029-draft-and-request-reconciliation.md) `a9dff10f`. [Synthesis](frw-anec-classification.md) SHA-256 `3ad5d4b8f3b61a3d6eaa4cb1f9dfa67cb3376c0692f1735962013ca7f92faece`, §§1.2–1.3, 5.2, Table 6, is a cross-check, not a replacement for this paper. Equation and reference numbers follow A04; [17] below is Anderson I.

| Symbol | Meaning in this report |
|---|---|
| $G,S_{\rm cl},T^Q$ | Total Einstein source, residual $G-T^Q$, prescribed local term. $\rho,P$ are comoving density and isotropic pressure. |
| $\kappa,\ell_{\rm P}$ | $8\pi G_{\rm N},\sqrt{G_{\rm N}}$ with $\hbar=c_{\rm light}=1$ |
| $\sigma,r,d,m,\mathcal M$ | $\sqrt{-\alpha},\beta/\alpha,\Lambda\sigma^2/3,\max(1,r),m\sigma^2$; $r,d>0$ |
| $s,h,p,q,U$ | $t/\sigma,\sigma H,h',p',\sigma^2/a^2$; prime in this report means $d/ds$, dot means $d/dt$ |
| $D,E,A,B$ | $h^2-U=\sigma^2 X,\ p+U=\sigma^2Y,\ 2D+E=\sigma^2R/6,\ A'$; $D$ here is the synthesis's $D_s$, not its residual |
| $L,V,F$ | A04 constraint, auxiliary function (9), evolution right side (7), respectively |
| $f,F_{\rm eff}$ | Derivative of the metric Lagrangian, $1+2A$; residual null coefficient, $f+2rD$ |
| $U_b,h_*$ | Quartic central $U$ and positive asymptotic dimensionless Hubble rate |

## 2. Physical audit

**Signs and realization (§§2, 3, 6.2).** For signature $(-+++)$ the open-space sign gives $\rho_G=3X$, $\rho_G+P_G=-2Y$. Tracing (1) gives $-6\Box R$ and $E_4/2$ for the first and third tensors respectively, where $E_4=24X(X+Y)$. Thus $-R+4\Lambda=\alpha\Box R-\beta E_4/2$. Here $R_b$ denotes the quartic central scalar. The attached calculation differentiates the metric and verifies all components *before* imposing the evolution. Conservation gives $L'=2h(q'-F)$, which cannot replace the spatial equation at $h=0$.

Both ends have $\Box R\to0$, $\sigma^4 E_4\to24h_*^4>0$: $p,q,U\to0$ and (7) forces $q'\to0$. At a quartic center $E_4=0$ but $\sigma^4\Box R=-6(2d+U_b)$. At fixed renormalized constants the trace therefore determines first $\beta$, then $\alpha$. A homogeneous isotropic traceless difference has $P=\rho/3$, $a^4\rho=$ constant: matching the trace neither fixes this constant nor constructs a state. A conformal map alone is not a prescription for state and finite terms. Here $S_{\rm cl}=-\Lambda g$ is exactly a cosmological term; no independent material fluid is needed or shown.

**Additional analytic check, not certified.** Even retuning a constant $\Lambda$ alone with the two coefficients free cannot rescue this same quartic geometry. At small positive $s$, $\sigma^2(R-R_b)=3(2d+U_b)s^2+O(s^4)>0$ but $\sigma^4 E_4=-12U_b(2d+U_b)s^2+O(s^4)<0$. At late times both differences from the central values are positive. Hence $1,R,E_4$ are linearly independent; by (15) and $\alpha\ne0$ so are $1,\Box R,E_4$. Subtract two trace laws. This test excludes neither extra traceful terms nor other geometries.

**Field map and units.** A physical stress has dimensions length$^{-4}$ and enters multiplied by $\kappa$; the model coefficients have dimensions length$^2$. [6, pp. 2–4, 7, (1)–(2), (7), (23)](https://arxiv.org/pdf/1301.5002v3#page=2) uses zero flat-vacuum stress and no type D; its raised bracket is $2H^{(3)}$. Thus $\beta=2\kappa a_4/(4\pi)^2$. [7, pp. 3–4, (1.1)](https://arxiv.org/pdf/1603.03771v2#page=3) gives $1/3\le a_4/c_4\le31/18$ for unitary parity-preserving four-dimensional CFTs with unique stress tensor, with positive stress normalization. Do not generalize this proof to arbitrary matter.

For real conformal scalars, Dirac fermions (two Weyl or Majorana counts), and Maxwell vectors, respectively, let $N_E=n_s+11n_D+62n_v$. I obtain

$$
(\alpha,\beta)=\frac{\ell_{\rm P}^2}{360\pi}(n_s+6n_D+\chi n_v,N_E)+(-12\kappa\zeta,0).
$$

[14, pp. 6–8, (2.1)–(2.12), (2.16)](https://arxiv.org/pdf/hep-th/0010232v4#page=6) gives $\chi=-18$ for point splitting/zeta and $+12$ for dimensional regularization. [5, pp. 6, 9–10, 14–15, (2.13a–b), (2.14e), (3.1), (4.1)–(4.3)](https://arxiv.org/pdf/2308.11040v1#page=9) uses the latter weights, $G_{\rm N}=1$, the same first tensor and **opposite** third tensor with a plus sign. A single vector switches $\alpha$ sign between these unshifted prescriptions; neither changes $N_E=62$. For a full Lorentzian source term $+\zeta\int\sqrt{-g}R^2$, inverse-metric variation divided by $\sqrt{-g}$ gives $-\zeta H^{(1)}$, physical stress $+2\zeta H^{(1)}$, trace $-12\zeta\Box R$; a half action halves the shift. No nonempty list gives $\beta<0$.

Matching only the **magnitude** would require $\sigma/\ell_{\rm P}=\sqrt{N_E/(360\pi r)}$; then $\ell_{\rm P}^2(|R_b|,\Lambda)=(2160\pi r U_b,1080\pi rd)/N_E$. For $r=d=U_b=N_E=1$, $\sigma\simeq0.0297\ell_{\rm P}$ and $|R_b|\ell_{\rm P}^2\simeq6786$. Large coefficients can lower these Planck measures without providing the sign, derivative hierarchy or control of omitted operators.

**Energy conditions (§6.4).** Everywhere tests; “no” means failure somewhere. The middle column is $\sigma^2(\rho,\rho+P)$ at the tuned center.

| Tensor | Pair | NEC | WEC | DEC | SEC |
|---|---|---|---|---|---|
| $S_{\rm cl}=-\Lambda g$ | $(3r,0)$ | saturated | yes | yes | no |
| $G$ | $(-3,-2)$ | no | no | no | no |
| $T^Q$ | $(-3-3r,-2)$ | no | no | no | no |
| $-\alpha H^{(1)}/6$ | $(-3,4r-2)$ | no | no | no | no |
| $-\beta H^{(3)}$ | $(-3r,-4r)$ | no | no | no | no |
| Independent state stress | not supplied | unknown | unknown | unknown | unknown |

The unscaled tensors share their positive multiples' verdicts. A negative null sum defeats all four conditions; $\rho+3P=-2\Lambda$ defeats residual SEC. At every §6.1 minimum $E>0$, giving scaled null sums $-2E$ for total and local terms, $-4rUE$ for the third correction. The first contributes $-2(1+2rD)E$, not necessarily negative centrally. On the expanding side $D$ passes between two positive levels on a positive interval, hence somewhere $D'=2hE>0$ there. No monotonicity of the whole orbit assumed. For a null tangent $k$, in this split $T^Q_{kk}=G_{kk}$ exactly; the comparison is of contractions, not norms. Assigning the first term to gravity would change the putative matter contraction. No state ANEC sign is inferred.

## 3. What survives extension and stronger cutoffs?

**Radius and data (§§4, 6.1).** At $h=p=q=0$ choose the positive root of $(1+r)U_b^2-U_b=d$. Then $q'=2d+U_b>0$; reversal of $h,q$ and uniqueness give even $a$ and relative quartic coefficient $(2d+U_b)/24$ in $s$. Only $d=r$ fixes $U_b=1$. With $h>0$ and $0<U_0<U_b$ at entry, (14) has a strictly positive remainder at least $(U_b-U_0)d/U_b$. This prevents a first zero, bounds $(\log V)'$ by a constant times $-U'$, and so gives uniform upper $V$ and lower $h$ bounds. On finite intervals $V'\le C U_b^2$, (14) bounds $h,p$ and then $V$ bounds $q$ by reconstruction. No division by $h$ at the minimum. The square in (10) gives $p\in L^2$ on each tail; bounded $q,q'$ rule out persistent spikes of $p$ and then $q$. The limit equation is $h_*^2+rh_*^4=d$. No uniformity as $d\downarrow0$ or exact exponential prefactor follows here.

The constraint is regular since $L_U=2(1+r)U_b-1>0$. Fix a small common interval with $q'>0$ and strict outward entry at both endpoints, reversing the past. On $h=q=0, p=\epsilon>0$ use $(1+r)U^2-U=d+\epsilon^2$. For sufficiently small $\epsilon$, compact-interval dependence preserves both entries and $q'>0$, giving $p\ge\epsilon$ on the interval. A further relatively open neighborhood **about the displaced datum** preserves $p>\epsilon/2$ and the endpoint signs. Exactly one simple zero follows; no other one is possible outside. This does not prove persistence of quartic degeneracy, attractor behavior or PDE stability.

**Geometry (§5).** The radius has a positive floor and exponential lower bounds on each tail. The substitution $w=e^{-x}$ covers the entire hyperbolic half-space. The bounded conformal-time strip embeds in a larger Minkowski wedge, but adjoining the missing portion extends the conformal image, not the physical metric. No slice or time cut is used to keep a sign. For the chart endpoint test, a bounded time variation bounds the spatial hyperbolic length by that variation divided by the radius floor. For ordinary global hyperbolicity, spatial reach in conformal time is precisely distance at most elapsed time; diamonds are closed subsets of a compact strip times a compact hyperbolic ball. Along a future timelike competitor $\eta-x$ increases strictly, whereas it is constant on the line. This excludes arbitrary transverse shortcuts. The affine measure $a\,dt$ is complete in both directions; (13) bounds the absolute integral by $4(C_P+1)e^c/(c\sigma^2)$ for tuned data. The two $H/a$ boundary values vanish independently; $-2\int(H^2+a^{-2})\,dt/a$ is finite and negative.

Separately, any affine geodesic with spatial projection $Z$ has parallel $a^2dZ/d\lambda$ of constant hyperbolic norm $P_0$ and $(dt/d\lambda)^2=P_0^2/a^2-g(v_\lambda,v_\lambda)$, where $v_\lambda$ denotes the affine tangent. Both speeds are bounded, even at spacelike turns. On finite affine intervals positions and velocities therefore stay in a compact tangent-bundle subset and the ODE continues. With smoothness, time orientation, global hyperbolicity and timelike completeness, [9, p. 1, Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1) rules out a proper isometric embedding into a same-dimensional continuous Lorentzian extension. These analytical conclusions are stronger than the chart predicate.

**Size and floors (§6.3).** At a quartic center $\sigma^2R_b=-6U_b$, $\dot R_b=0$, $\sigma^4\ddot R_b=6(2d+U_b)$, the frame maximum of absolute Riemann components is $U_b/\sigma^2$, and the second-derivative length is $\sigma/\sqrt{1+2d/U_b}$. Since $U_b>1/(1+r)$, $\mathcal M|R_b|>3$ and $\mathcal M|\ddot R_b/R_b|>1$. In fact the undivided first-derivative test in (19) fails at **any finite tolerance** on the quartic orbit: $R$ goes from negative to positive; a zero with $|\dot R|\le C_0|R|$ throughout would force $R\equiv0$ by Grönwall. This is not the global sup-norm ratio for $Y$.

Writing $C_P\ge\sup|p|$, (18) follows from $U\le U_b$:

$$
1-2U_b-2C_P\le\min f\le1-2U_b,\qquad
1-2(1+r)U_b-2C_P\le\min F_{\rm eff}\le1-2(1+r)U_b.
$$

The limits exceed the center values, so these minima exist. For $d=r$ the upper bounds are $-1,-1-2r$, not universal lower floors. Both coefficients cross zero on each side. For all turns at $d>0$, (17) gives $F_{\rm eff}\le-2\sqrt{rd}<0$, precluding even a zero floor; use $\sup U$ in the lower bounds for displaced data. A negative $f$ is not implied by (17) alone.

**Additional all-turn test (analytic only).** The paper excludes (19) at $0.1$ for arbitrary turns; the unit test also fails, without any small-displacement premise. Let $z=p-U$. At $h=0$,

$$
(1+r)U^2=U+p^2+d,\quad rU=1+2z+(z^2+d)/U,\quad A=z,\quad A''=-F_{\rm eff}E.
$$

Suppose $\mathcal M|R|\le1$. Then $m|z|\le1/6$, $mU>1/2$, $mE=m(2U+z)>5/6$, $-F_{\rm eff}\ge rU>2/3$. Consequently $m|A''|>5/9>|A|$, contradicting the second-derivative requirement **including** $A=0$. Even the synthesis's different amplitude test fails at one: the mixed Ricci eigenvalues times $\sigma^2$ are $3p,p-2U$ at a turn. If $|\alpha R|\le1$, then $|z|\le1/6$, $rU>2/3$ and $r\max(3|p|,|p-2U|)\ge3rU/2>1$. Neither deduction is a general no-go outside this constraint.

**Grid checks.** The appendix recovers the §6.3 values. The active ratios $D_j$ multiply the printed $\alpha$-scale ratios by $m^{j/2}$. At $r=1$ they sample as $(1.13235,3.48669)$, not a proof from $E''(0)/E(0)=3$. At $r=100$, $f\simeq-15.19028$ near $s=0.4485$ despite $f_b=-1$. The two formulations have different drift: at $r=100$, 4,000 steps per unit, $6.30\times10^{-9}$ in the curvature system versus the reported $7.33\times10^{-9}$ in the jet system. Neither small drift, matching rounded values nor a central grid minimum proves a global or parameter-uniform extremum.

## 4. Primary comparisons and limits of application

- [1, v2 p. 2, Flat/Open theorem, (6)](https://arxiv.org/pdf/2510.13971v2#page=2) assumes nonstatic evolution, positive $C^2$ radius, bounded invariants and null completeness. [Published metadata](https://api.crossref.org/works/10.1103/mn3v-myzc) confirms *Phys. Rev. D* **113**, 083530 (2026); equations checked in v2. [2, v2 PDF pp. 3–6, §2, (2.1)–(2.6), Theorem 1, (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=4) uses complete boundaryless slices, positive $C^2$ radius on $\mathbb R$, both affine ends and the same signature, units and weighting. Its joint lower limit does not itself give absolute convergence. Neither comparison supplies the global prescribed-source orbit.
- [3, scan pp. 10–11, (1)–(6), (12)–(15), (18)](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2) uses $+---$, conformal time and a minus source in (2); the paragraph after (5) removes fourth derivatives. The open $J_{00}=a^{-2}$ gives comoving density proportional to $a^{-4}$, and the expanding branch has a quadratic minimum and Milne limit ($a\sim e^\eta$ up to a constant, so $a\sim t$). [5, pp. 10–16, §III, (3.1)–(3.2), (4.1)–(4.6b)](https://arxiv.org/pdf/2308.11040v1#page=14) treats order reduction **and** an exact closed radiation-free cosh solution. [14, p. 11, (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=11) continues a round four-sphere to closed de Sitter. Its open slicing has $X>0$ and cannot turn. This is not a claim about every instanton in [14].
- [15, journal pp. 3728–3730, §§V–VI, especially p. 3730](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes perturbatively constrained solutions with a Taylor expansion from exact higher-derivative dynamics. [10, pp. 7, 12–14, 18, (2.3), (2.5), (3.1)–(3.11), (3.16)–(3.18)](https://arxiv.org/pdf/gr-qc/9211002v1#page=12) has radiation, arbitrary spatial curvature and corrections on the left: $\hbar\alpha_1=\alpha/6$, $\hbar\alpha_3=-\beta$ by the printed tensors. After (3.8) they expressly divide by $\dot a$. Instead on classical vacuum at fixed $\Lambda$, $X_0=\Lambda/3,Y_0=0,H^{(1)}=0,\rho_3=-3X_0^2$. First-order substitution gives $H^2=a^{-2}+X_0+\beta X_0^2>0$ for $|\beta|X_0\ll1$. Holding $r$ fixed in the tuned construction varies $\Lambda$ as $1/|\alpha|$; this is not that expansion.
- [16, pp. 2–3, (6)–(9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=2) assumes positive metric derivative, uses the opposite flat scalar sign and tests focusing with derivative terms; the extra Euler tensor is absent. Residual NEC here is not a Jordan-frame focusing bound. [8, pp. 2–3, Condition 1 and following discussion](https://arxiv.org/pdf/0705.3193v2#page=2) requires a self-consistent semiclassical system, including induced stress and low Planck curvature. The mathematical model does not rebut this conjecture or demonstrate a realizable source, stable cosmology or propulsion application.
- **Unchecked, no priority inference:** [4, Anderson II](https://link.aps.org/pdf/10.1103/PhysRevD.29.615), [12, Fischetti–Hartle–Hu I](https://link.aps.org/pdf/10.1103/PhysRevD.20.1757), [17, Anderson I](https://link.aps.org/pdf/10.1103/PhysRevD.28.271) returned APS 403 / full-text service 401; [11, Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) gave a redirect page then publisher PDF 403, [CERN record](https://cds.cern.ch/record/475628) no PDF; [13, Azuma–Wada](https://doi.org/10.1143/PTP.75.845) and the journal PDF returned 403. Metadata, summaries and citations in [14] are not substitutes for those equations.

## 5. Formal scope and public access

I read the existing `anec-m2gh-u3-all` status and numbered sources, without launching a proof job. Removing line numbers and restoring final LF gave the following SHA-256s. Public files agreed byte for byte.

1. [Challenge.lean](../proofs/anec-m2gh-u3-all/Challenge.lean), 285 lines: `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`. Lines 27–64 give the stated curvature and signs; 103–134 require a complete affine line with nowhere-zero null tangent and exclude absolutely continuous timelike competitors. Lines 158–191 require a smooth single Lorentzian chart with negative inverse time component, all sixteen equations, and separate integrability. Lines 199–237 and 245–271 require conformal pullback, smooth conserved symmetric tensors, residual NEC or causal WEC, coordinate causal endpoints, and in the narrowest law **some** nonnegative $\Lambda$. No condition selects a quantum state. The earlier flat/radiation definitions are not root hypotheses. Lines 279–282 are the target; 283 is a specification placeholder.
2. [src/Main.lean](../proofs/anec-m2gh-u3-all/src/Main.lean), 3,185 lines: `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`. Lines 1–271 match. Lines 725, 746–747, 920–927, 948–955, 1076–1084 give the open metric and residual sign. Lines 1938–1973, 2035–2044, 2719–2746 and 2863–2869 supply dynamics, estimates **and** existence. Lines 2961–2977, 2984–2990, 3060–3088 and 3090–3104 connect $L=r$ to the actual line, integrability, strict negativity and $3r/\sigma^2$. Lines 3162–3183 establish the three universal negations (5), first vacuum then weak and null by inclusion. They do not export parity, the Taylor series, the explicit identity (4), all-geodesic completeness, inextendibility, §6 extensions, tables, numerics or physical interpretations.

**Order, UTC 2026-12-12.** Intact challenge created 04:21:22; proved submission 181 at 04:22:32 with zero recorded errors/sorries; plain 141 finished 04:24:15 and paranoid 142 at 04:31:15, both accepted exit 0 on both hashes. Both report nanoda and default Lean; 142 also reports leanchecker-paranoid, lean4lean, con-leche and con-ron. [Receipt extracts](../proofs/anec-m2gh-u3-all/receipts.json) SHA-256 `436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe`: IDs, modes, times, bindings and outcomes agree with the record.

I retrieved **all nine** raw files at the [public revision](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all) without login. All matched the local export; the seven input digests match the receipt map and checksum list. `src/Statements.lean` imports Mathlib. The [toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) is `leanprover/lean4:v4.35.0`. Both implicit options are false. The [Lake revision](../proofs/anec-m2gh-u3-all/lakefile.toml), [manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) and export HEAD agree on Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` despite `inputRev` `v4.35.0`; preserve the historical warning. I checked the eight other resolved Git pins in the manifest (SHA-256 `01d5da5b76a31779402ec9dcd5a9d6fec872fcf909c4fefee1985091c6c1aa84`), not historical package contents. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json): Challenge versus Main, only `MasterConjecture.m2gh_open_neg_all`, nanoda enabled, `Classical.choice`, `Quot.sound`, `propext` permitted and recorded. The [replay guide](../proofs.md) was also accessible. Thus the inputs are now public; the **original run environment, raw logs and pre-backfill edit trail are internal-only or unavailable, not replayable from this evidence**. Unsigned extracts and source agreement are not an independent clean replay.

## 6. Dispositions on the reviewed digest

“Addressed” means rechecked for A04 only, not series-wide clearance.

| Request | Disposition and reason |
|---|---|
| R13a | Addressed §5: spatial isotropy, zero acceleration, time-only coefficient and Bianchi. |
| R13b | Addressed §§4, 7: parity and Taylor term explicitly analytical. |
| R13b.1 | Addressed §§5, 7: (4) separated from (5); see cross-paper P5 below. |
| R13c | Addressed ref. 1: published record confirmed; preprint still identifies equation source. |
| R13d | Public inputs and provenance caveats addressed §7; independent replay remains open under R1. |
| R13e | Optional strengthening incorporated and supported §6.1 for $d>0$, not a new receipt. |
| A04-M1 | Addressed §6.3 for both quartic families including A15; stronger all-turn test above. |
| A04-P1 | Addressed §§6.2, 6.4: fixed-constant trace obstruction and first-order vacuum comparison. |
| A04-P2 | Addressed (17)–(19), §6.3: two coefficients, bounds versus samples and displaced turns. |
| S04a (.1, .4, .5) | Addressed: abstract leads with ODE, negative signs, tuned $6,3r,1+2r$, both crossings, known ANEC sign and model limits. §5 substantiates completeness and credits [9] for inextendibility. |
| S04b (.2) | Addressed §§2, 6.1, 7: prescribed versus tuned cosmological constant. |
| S04c (.3) | Addressed §6.1: simple crossings on a relatively open constrained set, not stability. |
| S04d (.6), log 029 | Heading standardized, R13 checked individually; old line 323 raw bar gone from Table 1. |
| R1 | Partial: public byte check and definition map above; external clean replay missing. |
| R2 | Addressed locally: numerical abstract and §§6.2–6.3 unit/species map; see P4 for sign clarification. |
| R3 | A02-specific; analogous joint test fails here. No transfer to arbitrary metrics. |
| R4 | A02-specific; A04 has no physical cut, and conformal image is not an isometric extension. |
| R5 | Addressed §§2, 6.4: residual wording, energy table and explicit unknown state. |
| R6 | A01-specific; no sphere here. Full hyperbolic slice and all causal competitors checked separately. |
| R7 | Companion justified by global construction; retain one flat-first synthesis and common reduction. |
| R8 | Open. Human QFT-on-curved-spacetime specialist required before submission. |
| R9 | Addressed: title and abstract cosmological, no warp inference. |
| S10a (.2) | Local map: negative pair, unrestricted and Cauchy examples with residual vacuum/WEC/NEC, no positive null floor, no small or joint witness. Not general rigidity. Keep scalar A07d/j and A09b distinct from chart claims. |
| S10b (.1, .6) | A04 numbers, scheme, residual, unknown state and simultaneous regime checked above. General slow-variation question not settled. |
| S10c (.3, .10) | Mathematical construction, not a pipeline or state result. Keep stationary P05 separate. |
| S10d (.7) | Addressed locally: amplitude, relative derivatives, global ratios, metric derivative, null coefficient and kinds of completeness distinguished. |
| S10e (.8) | Numbered citations and local notation crosswalk present; companion symbols scoped, not a second classification. Cross-paper qualifications below. |
| S11a (S10.9) | Open: [4, 11–13, 17] equations unchecked. No priority claim. |
| S11b (S10.9) | Requested comparisons with [10, 14–16] checked directly, including Simon journal text. |
| S12a (S10.5) | Independent physics role and own calculation here. Separate correctness report on this digest not attested by this review. |
| S12b (S10.4) | Runnable coordinate reduction below; public history from backfill checked. Original provenance and replay gaps remain. |
| S12c (S10.5) | Individual dispositions retained, including minors. No substitution for R8. |

**New stable objections / requests.** None invalidates the local theorem.

- **A04-P3 (minor, title/§2).** “Negative curvature-squared coefficients” risks suggesting a negative action coefficient. Specify negative $\alpha,\beta$ **in the tensor law**. The metric sector actually has $-\alpha/6>0$ multiplying $R^2$; the third tensor is not a second such action variation (compare [10, after (2.5)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7)).
- **A04-P4 (minor, §6.2).** Make the Euclidean sign bridge explicit. In [14, (2.9), (2.11)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) a positive Euclidean coefficient $\zeta_E$ adds $+12\zeta_E$ to the box coefficient. For the continued term $\zeta=-\zeta_E$ in the paper's Lorentzian convention. Equation (16) passes; equating the two action coefficients without the continuation would give the wrong shift.
- **A04-P5 (cross-paper, synthesis §5.2 lines 602–608, 634 and Table 6).** Propagate this companion's qualifications: label the explicit integral equality analytic beside the chart theorem. Replace “confirms global attainment” by finite-time grid evidence with parameter list, windows and steps. A smaller central denominator alone does not prove that the central ratio is *not* a lower bound; it fails to establish such a bound. Do not label either ratio a global measurement from RK4. No change to (5).

## 7. Independent calculation and observed output

Command: `python3 -` with the following block on stdin, assertions enabled (run as independent code in isolated Python eval, CPython 3.12.3, standard library). No evidence code executed. First, set $\sigma=1$, spatial curvature $-1$, $u=U$, $w=e^{2x}$, $j=q'$ free. Use the diagonal metric and compute Christoffels, curvature, Hessian and both tensors as integer Laurent polynomials; `x,y` inside the component loop are twice the first and twelve times the third tensor. No frame curvature or trajectory samples are assumed in that identity. Second, independently evolve $(h,U,A,B)$ via $B'=hB-F_{\rm eff}E$ in fixed-step RK4, using the tuned data. Print $r$, final $s$, steps/unit, grid maximum of $|E|$, first and second derivative maxima divided by it (on the $\alpha$ scale), minimum $f$, its grid time, minimum $F_{\rm eff}$, and maximum absolute constraint drift. Final two rows use (8) instead at $r=100$ through $s=2$ solely to compare the quoted drift. Floats are diagnostics, not interval bounds.

```python
from itertools import product

# Laurent monomials in h,p,q,j,r,u,w, where u=a^-2, w=exp(2x)
zero = (0,)*7
class Poly(dict):
    def term(self,k,c):
        if c:
            self[k] = self.get(k,0)+c
            if not self[k]: del self[k]
    def __add__(self,b):
        c = Poly(self)
        for k,v in poly(b).items(): c.term(k,v)
        return c
    __radd__ = __add__
    def __mul__(self,b):
        c = Poly()
        for i,s in self.items():
            for k,t in poly(b).items(): c.term(tuple(a+d for a,d in zip(i,k)),s*t)
        return c
    __rmul__ = __mul__
    def __neg__(self): return self*(-1)
    def __sub__(self,b): return self+(-b)
    def __rsub__(self,b): return -self+b

def poly(b): return b if isinstance(b,Poly) else Poly({zero:b} if b else {})
def var(i,n=1): return Poly({zero[:i]+(n,)+zero[i+1:]:1})
h,p,q,j,r,u,w = map(var,range(7))
def diff(i,b):
    c = Poly()
    for k,v in poly(b).items():
        if i==1: c.term(k,2*k[6]*v)
        if i: continue
        assert k[3]==0
        c.term((k[0]+1,)+k[1:],-2*k[5]*v)
        for n in range(3):
            if k[n]:
                t=list(k); t[n]-=1; t[n+1]+=1; c.term(tuple(t),v*k[n])
    return c

a2=var(5,-1); wi=var(6,-1); g=(poly(-1),a2,a2*w,a2*w); inv=(poly(-1),u,u*wi,u*wi)
I=range(4)
def metric(a,b): return g[a] if a==b else Poly()
C={}
for a,b,c in product(I,repeat=3):
    t=inv[a]*(diff(b,metric(a,c))+diff(c,metric(a,b))-diff(a,metric(b,c)))
    assert all(v%2==0 for v in t.values())
    C[a,b,c]=Poly({k:v//2 for k,v in t.items()})
B={(b,d):Poly() for b,d in product(I,repeat=2)}; K=Poly()
for a,b,c,d in product(I,repeat=4):
    t=diff(c,C[a,b,d])-diff(d,C[a,b,c])+sum(C[a,c,e]*C[e,b,d]-C[a,d,e]*C[e,b,c] for e in I)
    if a==c: B[b,d]+=t
    K+=g[a]*inv[b]*inv[c]*inv[d]*t*t
R=sum(inv[a]*B[a,a] for a in I)
S=sum(inv[a]*inv[b]*B[a,b]*B[a,b] for a,b in B)
T={(a,b):diff(a,diff(b,R))-sum(C[e,a,b]*diff(e,R) for e in I) for a,b in B}
box=sum(inv[a]*T[a,a] for a in I)
X=h*h-u; Y=p+u
assert R==6*(2*X+Y) and K-4*S+R*R==24*X*(X+Y)
L=X+r*X*X+u*u+2*u*h*h+6*h*h*p+2*h*q-p*p
F=-(1+2*r*X)*Y-3*h*q-6*p*p-2*p*u+2*u*(h*h+u)
assert diff(0,L)==2*h*(j-F)
tr1=tr3=Poly()
for a,b in B:
    m=metric(a,b); ric=B[a,b]
    x=4*T[a,b]-4*m*box+m*R*R-4*R*ric
    y=12*sum(inv[c]*B[a,c]*B[c,b] for c in I)-8*R*ric-6*m*S+3*m*R*R
    if a==b: tr1+=inv[a]*x; tr3+=inv[a]*y
    goal=36*L if a==b==0 else m*(-36*L-24*(j-F))
    assert 12*ric-6*m*R-x-r*y==goal
assert tr1==-12*box and tr3==144*X*(X+Y)
print('metric: 16 residual components, Euler, traces and L derivative exact')

def sample(r,end,n):
    # State h,u,A,B with B=A'.  Never divide by h,f or the null coefficient.
    def deriv(z):
        h,u,A,B=z; X=h*h-u; E=A-2*X
        return E-u,-2*h*u,B,h*B-(1+2*A+2*r*X)*E
    def shift(z,k,v): return tuple(a+b/(v*n) for a,b in zip(z,k))
    z=(0.,1.,-1.,0.); m0=m1=m2=err=0.; f0=fc0=1.
    for i in range(n*end+1):
        h,u,A,B=z; X=h*h-u; E=A-2*X; k=deriv(z)
        Ep=B-4*h*E; Epp=k[3]-4*k[0]*E-4*h*Ep
        m0=max(m0,abs(E)); m1=max(m1,abs(Ep)); m2=max(m2,abs(Epp))
        if 1+2*A<f0: f0=1+2*A; sf=i/n
        fc0=min(fc0,1+2*A+2*r*X)
        err=max(err,abs(X+r*X*X+2*h*B-A*E-r))
        if i==n*end: break
        a=deriv(shift(z,k,2)); b=deriv(shift(z,a,2)); c=deriv(shift(z,b,1))
        z=tuple(x+(t+2*v+2*y+w)/(6*n) for x,t,v,y,w in zip(z,k,a,b,c))
    print(r,end,n,*(round(x,5) for x in (m0,m1/m0,m2/m0,f0,sf,fc0)),format(err,'.2e'))
for r,end in ((0.1,10),(1,10),(5,10),(100,2)):
    for n in (2000,4000): sample(r,end,n)

from math import exp
# Same jets as (8) only to compare roundoff and discretization in L-r.
def drift(n):
    def rhs(y):
        h,p,q,l=y; u=exp(-2*l)
        return p,q,2*u*(h*h+u-p)-3*h*q-6*p*p-(1+200*(h*h-u))*(p+u),h
    y=(0.,)*4; error=0.
    for i in range(2*n):
        ks=[rhs(y)]
        for c in (2,2,1): ks.append(rhs([v+k/(n*c) for v,k in zip(y,ks[-1])]))
        y=[v+(a+2*(b+c)+d)/(6*n) for v,a,b,c,d in zip(y,*ks)]
        h,p,q,l=y; u=exp(-2*l); D=h*h-u
        error=max(error,abs(D+100*D*D+u*u+2*u*h*h+6*h*h*p+2*h*q-p*p-100))
    print('jet drift',n,format(error,'.2e'))
for n in (2000,4000): drift(n)
```

Observed:

```text
metric: 16 residual components, Euler, traces and L derivative exact
0.1 10 2000 1.3207 0.75886 1.63799 -1.0 0.0 -1.2 9.62e-15
0.1 10 4000 1.3207 0.75886 1.63799 -1.0 0.0 -1.2 2.13e-14
1 10 2000 1.73653 1.13235 3.48669 -1.0 0.0 -3.0 5.46e-14
1 10 4000 1.73653 1.13235 3.48669 -1.0 0.0 -3.0 3.13e-14
5 10 2000 3.16697 2.65075 12.79964 -1.0 0.0 -11.0 3.87e-12
5 10 4000 3.16698 2.65074 12.79964 -1.0 0.0 -11.0 5.39e-13
100 2 2000 16.15865 21.57252 443.22987 -15.19028 0.4485 -201.0 1.00e-07
100 2 4000 16.15865 21.57285 443.22987 -15.19028 0.4485 -201.0 6.30e-09
jet drift 2000 1.17e-07
jet drift 4000 7.33e-09
```
