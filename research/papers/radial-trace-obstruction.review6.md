# R15 / P05 — v5 independent correctness assessment
<!-- review: correctness 25c607d4403cc2dd9bf9ef413dad1d0b027c77eef951e66a3e0358b1fa6faf95 -->

**Agent verdict: accept the scoped mathematics; HOLD external submission.** This is a correctness review, not peer review. The tensor reduction, sign theorem, distinction between noncancellation and sign with a literal square, and compact bounds survive my checks. The companion still overstates its coverage. Independent clean replay, historical provenance and human specialist review remain outstanding.

## Abstract

For the four-dimensional stationary comoving, constant-speed, unit-lapse, flat-slice, one-axis radial wall with the prescribed center, tail and derivatives, I recover a signed quadratic angular coefficient somewhere, not a sign on every sphere. For one real conformal scalar at $\ell=10^6\ell_P$ on the rational profile, at $\sigma=1$ I obtain $5.5262\times10^{-29}\ell_P^{-2}$ for chosen net $h=0$, but $-4.4210\times10^{-28}\ell_P^{-2}$ for $h=2c/3$. At $\sigma=2$ the latter becomes **positive**, $3.7950\times10^{-28}\ell_P^{-2}$. The global amplitude and two relative derivative tests are simultaneously below $0.002$. Even so the complete achronal axial line has divergent negative geometric integral. This is a necessary-condition result for an exact trace law, not an EFT error estimate, quantum state, matter construction, or general averaged-energy theorem. The formal receipt covers reduced formulas only.

## 1. Versioned evidence and formal boundary

Verdict only on [v5](radial-trace-obstruction.md), §§1–6 and Appendix A, SHA-256 **`25c607d4403cc2dd9bf9ef413dad1d0b027c77eef951e66a3e0358b1fa6faf95`**. I compared it with public v4, including the new negative Weyl sample, center convention, dictionary and box choices, scales, tensor and causal qualifications, affine line, source wording and chronology. I checked the [public manuscript history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md) and hashed the four anonymous raw responses. Public main returned **v4**, not v5, at review time.

| Version · UTC | Public revision | Manuscript SHA-256 |
|---|---|---|
| v1 · 2026-12-12T05:42:53Z | [09bb91e90f4167d3df0c4f1a0dae35d97789fbaa](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/radial-trace-obstruction.md) | `8156af88ce9a9f5b93d3adea8cd3639cef8414f34d375d12591050b3c8e31f70` |
| v2 · 2026-12-12T19:14:16Z | [fdf8f323260ff7f56a8db2a3943a09c16c9a701b](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/radial-trace-obstruction.md) | `a7debb7506570ec62ea2d5fb8543364fc46f3b28670dc8849a2607adcbc9b7c9` |
| v3 · 2026-12-12T21:11:06Z | [916d338af871b5fbca4c10f6d86eb62cfdfdc0dd](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/papers/radial-trace-obstruction.md) | `176cf8248485ba3cd9295c6e110041c930b5f237d3c2d9a2112afbeb9eae9f5e` |
| v4 · 2026-12-28T09:23:30Z | [a7c6805a4599e13e2076851c7cbc0c1b7e5ecae9](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/a7c6805a4599e13e2076851c7cbc0c1b7e5ecae9/research/papers/radial-trace-obstruction.md) | `8ef1579d79e3b5890cca06d5c494c53d818c7f47559e1c7c4f54c3284c314a60` |

[Report 1](radial-trace-obstruction.review.md) recommended minor edits; [2](radial-trace-obstruction.review2.md) accepted the narrow proof but held submission; [3](radial-trace-obstruction.review3.md) held the physics application. All concern v1. [029](../../logs/029-draft-and-request-reconciliation.md) and [035](../../logs/035-manuscript-reconciliation-after-consolidation.md) record v2 and v3 reconciliation, not new approvals. Both [4](radial-trace-obstruction.review4.md) and [5](radial-trace-obstruction.review5.md) held v4. I matched both and the **finished** [09:00 log](../../logs/20261228T090002Z.md) to public `a7c6805a`; this is not the earlier `14db20ad…` log snapshot. I use [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md) and [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) for the requests. The original external six-draft text is not independently authenticated here. R15 letters below mean 003; in 035, a–d correspond to S05a–d and e bundles regularity, sources, scales and notation. P05-M/P labels refer to the same R15 items. No verdict transfers.

~~~text
Evidence SHA-256
review1  34a5e61b386fcbe2eb9c4e36649cfbb6bdbb8d9efc0213832823fec25b7a3de0
review2  1e9829f15df0e332bd1ec4bac133d009f9f0fe672d12a8b3b026f312b03523d7
review3  cdfdfd5415ea3f12a58ad438c6847d68048bb673c632290bf6e1c26a18a75079
review4  6def04e3ff93e373c4d68fec53ad31adcc76848e9a7edcfcac5fa5b83a5ba41b
review5  1095e30b638c9b07276fbf997f35b91e35666dee8485c255abde6d8fa3efa1cb
002      4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b
003      f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc
011      ce2380317a57c201df470f95fb52ac2f6273f4bb3732961063e18d9e6f067540
029      a9dff10fb9e9268a4a045d3438ded356565ea588743b37f59f202bdb56539e97
035      6640b1ca94fb99ba0b2d8c18e805c6d8f89ee853d859cdf0aa53f93945265818
09:00    0dd45012865c51ca7dccd6c7596125380cc2fe93866721fffe0b80d4cc55b7fe
guide    75d5b37ce8ae017bdc341d4c5e8752beaecf1e82f9f700b032d427611f9038eb
CAS      ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f
~~~

**R1 / S05a, S05.1, S05.6 / S12b / S10.4 — derivation and public inputs available; replay open.** I obtained HTTP 200 and matching SHA-256 for all nine files at the [pinned export](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace/receipts.json) (2026-12-12 16:11:10 UTC). Both Lean sources match the [backfill](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace/Challenge.lean) at 09:11:40 that day; both path histories start there. This is not a separately public prior commitment to Challenge. Seven inputs agree with [checksums](../proofs/alcubierre-mode-trace/SHA256SUMS) and [receipt](../proofs/alcubierre-mode-trace/receipts.json):

~~~text
58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd  Challenge.lean
33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab  src/Main.lean
1015f8f4676a27ea63780b30cc916712232857097b2bdf635dc61cb949c107fb  src/Statements.lean
8f5293266ff4ec0b2971d1a87aa2be3531596fc8579689ecf6230ef80ca22bbc  comparator.json
99bc24280af6036248d0d65fb06dbfdecb99ad629b2de77660f29e01aac68a83  lakefile.toml
e2f11607c6aaec3fd2e36db5a39a6681a0f8636ea2d4216827f36730c91e41ad  lake-manifest.json
ca5f1f601d34c49079e38d7e7041eb0f2a9c227fbc1df0f404820069a052330c  lean-toolchain
5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa  receipts.json
a075fd102c601c7399e971e8a3e7ba0673ce7e980a7b2474cc87fdd1aa1825d0  SHA256SUMS
~~~

[Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) and [Main](../proofs/alcubierre-mode-trace/src/Main.lean), 91 and 280 lines: first 73 lines compare equal and types 75–88 / 260–273 agree before proof. `mode` (10) is the phase scalar, not a stress normalization. `Wall` (15–29) requires five real functions with ordinary two-sided `HasDerivAt` at all nonnegative arguments **including zero**, finite nonzero tail, decay only through the third derivative. `restPossible` (33–34) tests two real equations with nonzero time component. Lines 38–73 define contractions, scalar, density, box and residual by the stated formulas, including negative time-space squares, $8uA'$ and unrestricted $m,n$. These are not definitions from a metric in Lean.

Main 76–122: monotone flux and scalar drop; 132–162: existence of **unit-scale** 0 and $-2$ plateaus; 165–190: common-phase neighborhoods and positive integral; 192–210: for each changing interval, one interior witness for the density inequalities and impossible real block; 214–257: coefficient-dependent signed difference; 260–277: conjunction. The `sorry` ends the specification, not Main. The conclusion does not certify an explicit mode integral value, a shared witness across conjuncts, general dilations, tensor identities, type classification, noncircularity, literal square, error bounds, causal structure or a quantum interpretation.

[Comparator](../proofs/alcubierre-mode-trace/comparator.json): Challenge → Main, only `WarpSource.subvacuum_and_source_obstruction`, Nanoda on, `Classical.choice`, `Quot.sound` and `propext` permitted. `src/Statements.lean` imports Mathlib. Toolchain `leanprover/lean4:v4.35.0`; [resolved lock](../proofs/alcubierre-mode-trace/lake-manifest.json):

~~~text
mathlib           56a005855ea17e0b0958f73ec801ae140b0a1679
plausible         dfa4f38190d07c37e315953e08b90fe2d95b3c24
LeanSearchClient  d6b4c7be5be75ec4917c873ac50c756dc1436372
importGraph       a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
proofwidgets      df72b022e558978a1c50264cfc4d7fec86fa8e04
aesop             4a174c490d8707121c4a9290800489f105d85e07
Qq                dce0ad79c486cb1fb504af04f953c3466b0c6db8
batteries         66e469188fe07963e5cf666c7d4433f45b8131c5
Cli               c24fe6078c630e89b489bffe59b3e20ac30d12c8
~~~

The [Lake request](../proofs/alcubierre-mode-trace/lakefile.toml), resolution and recorded export HEAD agree for Mathlib. Its `inputRev` tag `v4.35.0` is not the Lake request string. Keep the stale-manifest warning. Reports 2–3 record creation 2026-12-11 23:38:52 UTC → partial 144–145 → strategy refuted 146 (not disproof) → proved 147 at 23:42:16. The export records **plain 114 accepted, exit 0**, 23:42:25–23:43:40, reported `nanoda` and `lean-default`, sidecar matched. Raw ordered attempts, historical dependency tree, build cache and checker logs are **internal-only, not replayable** from this material. The [guide](../proofs.md) and digest agreement do not resolve the historical environment or prove a fresh or paranoid run. I inspected exports only, no proof jobs.

**R15v4C1 / R15v4P3 — fixed in §6; open in artifact.** The [companion](../alcubierre/verify_p05_invariants.py) matches public `916d338a`. By source inspection, 171–479 differentiates the coordinate metric before meridian restriction, rotates all slots, contracts, computes the divergence-form box and tests projections. The Frobenius coefficient is exact; benchmark and phase substitutions (480–516) are floating, not a mode integral. The weighted identity and matrix algebra do not certify the last-zero or uniqueness argument. Alternation, polynomial integrals, constant checks and two even-integer probes do not prove minimax, first-hit or asymptotic results. The last hash comparison is to constants, not proof validity. The header (2–24), “macroscopic” comment and all-exact final message still misdescribe this, especially under disabled assertions. Narrow the labels, make enabled assertions a prerequisite and rebind any changed digest. The paper now correctly says microscopic and warns readers. I did not execute supplied code.

## 2. Independent reduction and falsification attempts

| Symbol | Meaning in this review |
|---|---|
| $s,u,w,z_*,\sigma$ | Squared radius, squared axial coordinate, $s-u$, $u/s=\cos^2\theta$, $s/\ell^2$ |
| $b,L,p,q,j,k$ | Dimensionless shift, tail, successive derivatives in $s$ |
| $P,T,F,U,A,\mathcal F$ | $p^2,bq,bp+2u(T+P),4bp+2sP,8T+6P,b^2 A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar curvature, Riemann and Ricci squares, Weyl square, Euler density scalar, $\Box R$ |
| $c,e,h,\gamma$ | Length-squared coefficients multiplying $C^2,E_4,B,R^2$ |
| $D,D_\gamma,\delta_s$ | Prescribed trace residual including affine $m+nu$, its literal-square augmentation, the equator-plus-axis-minus-twice-midpoint difference |
| $r_\gamma,\tau,K$ | $\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)$; $K$ has inverse length to the eighth power |
| $W,\xi,Y,\mathcal E$ | Squared-radius width, unit coordinate, normalized shift $b/L$, transition supremum of absolute sample error; bars mean expressions formed from $Y$ in $\xi$ |
| $X_T,X_P$ | Unit integrals of $\bar T^2,\bar P^2$ |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N$, $\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,\alpha$ | Real scalar, Dirac and Maxwell counts, finite matter-action coefficient of $R^2$ |
| $\ell,d,H_i^{\rm sp},\mathcal R_i$ | Wall scale, comparison length, unit spatial shift derivative caps, global frame suprema of covariant curvature derivatives |
| $E_{\rm geo},\lambda,l$ | Conserved Killing energy, affine parameter, affine null tangent |

**Metric bridge, §§1–3.** I used an affine coordinate transformation at each evaluation point, not a differentiated moving tetrad. Hold $b_*=b(s_*)$ **constant**, put $X=x-b_*t$ locally. Now the shift is $b-b_*$ and the metric at the point is Minkowski. A time derivative of a stationary scalar at fixed $X$ is $b_*\partial_x$; two such derivatives give $b_*^2\partial_{xx}$, not $b\partial_x(b\partial_x)$. At the point the only nonconstant metric entries have jets
$$
g_{01,a}=-b_{,a},\quad g_{00,a}=0,\quad g_{01,ad}=-b_{,ad},\quad g_{00,ad}=2b_{,a}b_{,d}.
$$
With first-kind Christoffels $\Gamma_{aij}$ I get
$$
R_{adil}=\tfrac12(g_{al,di}+g_{di,al}-g_{ai,dl}-g_{dl,ai})+
\eta^{mn}(\Gamma_{mal}\Gamma_{ndi}-\Gamma_{mai}\Gamma_{ndl}).
$$
This also checks the sign of the manuscript's frame commutator: $[e_0,e_i]=-b_i e_1$ contributes $-b_j S_{1i}$ to $R_{0i0j}$. For transverse indices $a,d$ my independent families are
$$
R_{0101}=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4,\quad
R_{010a}=-bb_{xa}/2-b_xb_a,\quad R_{0a0d}=-3b_a b_d/4,
$$
$$
R_{0i1a}=b_{ia}/2,\qquad R_{1a1d}=-b_a b_d/4.
$$
In particular $b_{zz}=2p$ survives at $z=0$. Substitution of $b_{ij}=2\delta_{ij}p+4x_ix_jq$ gives the seven listed entries. Ricci has diagonal $(-2(F+Pw),2(F-Pw),2Pw,0)$ and off-diagonals $2(p+qw),-2qxy,2xy(T+2P)$ in positions 01,02,12. Antisymmetry gives four copies per diagonal bivector square, eight off diagonal, negative with odd time count; raising one Ricci time entry likewise changes sign. I obtain (2)–(3) and, before extracting the top degree,
$$
E_4=16P+32pqw,\qquad
3C^2/16=F^2-2FPw+4P^2w^2+3uw(T+2P)^2-3swq^2.
$$
Thus $[u^2] (I,J)=(32T^2+32TP+12P^2,24T^2+32TP+12P^2)$, $[u^2]C^2=16T^2/3$ and $[u^2]E_4=0$. The negative equatorial rational value $-11/12$ in v5 is real, not a sign error.

For the box I traced the scalar Hessian in the frozen chart. The connection contributes $-2bb_x\partial_xR$, restoring $\Delta R-\partial_x(b^2\partial_xR)$. On $(s,u)$, $\Delta=4s\partial_{ss}+8u\partial_{su}+4u\partial_{uu}+6\partial_s+2\partial_u$. With $R=U+uA$ this gives (4): $U''=20pq+4bj+4s(q^2+pj)$, $A''=8bk+28pj+20q^2$, and $[u^2]B=-4\mathcal F'$. My attached calculation derives the full contractions and traces this Hessian before any angular restriction.

**R15a / S05b, S05.2 — resolved.** The weights annihilate the affine additions even if discontinuous and give $s^2/2$ on $u^2$. Thus $[z_*^2]D=2\delta_sD=s^2(16cT^2/3-4h\mathcal F')$. If $A\ge0$ throughout, $(bp)'=A/8+P/4\ge P/4$ and the two zero endpoint values force $bp=0$ and then $p=0$, impossible by the mean value theorem and the nonzero tail. Hence $A<0$ and $T<0$ somewhere. Failure of (1) everywhere forces $(ch\mathcal F)'\ge4c^2T^2/3$; the flux vanishes at both ends by the stated jets, giving the same contradiction. This uses no integral of $k$, works for $h=0$ and both signs of $ch$, and does not identify the two witnesses.

For the rational wall at unit scale, $s=1$ gives $A=-5/8$, $\mathcal F'=9/32$, $\delta_1D=(2c-27h)/48$. At $h=1$ the differences for $c=1,-1$ are $-25/48,-29/48$; at $h=2c/27$ the difference vanishes despite the drop. My second-sphere check gives $\delta_2D=512c/19683+2560h/6561$. Thus for **this profile** one of just two spheres suffices for every ratio: use 1 for $h/c\le0$, 2 otherwise. This is not a uniform locator for all walls. Plateaus defeat every-sphere strictness. Allowing $b=0$, setting $c=e=h=0$ with $m=-U,n=-A$, or freeing the quadratic correction gives counterexamples to the respective stronger claims. A time-dependent shift adds time derivatives; none of (4)–(5) establishes a pulse theorem.

**S05d, S05.5, S05.7 / R15c / R15v4P9 — resolved, A.1.** Continuity at zero and $L\ne0$ ensure unequal positive endpoints exist. For every such interval its mean-value slope occurs at an interior squared radius $r$. Equatorial $G_{00}=-rp(r)^2$ gives the claimed bound, but the eigenproblem is **axial**. There $G_{01}=2p$ covariantly and $G^0{}_1=-2p$; the longitudinal block has eigenvalues $\pm2ip$ and real transverse block. Eliminating the eigenvalue gives $2p[(v^0)^2+(v^1)^2]=0$, excluding a real pair with $v^0\ne0$. The type-IV reading is analytical, not a classification of flat plateaus. In the displayed wedge order the coefficient is $\varrho^2[-(b^2-1)b_\varrho+2b^2 b_\varrho]=2\varrho^3(1+b^2)p$, nonzero arbitrarily near a changing axial point. The circular neighborhood required by [11,12] is absent even for small shifts. The amended index wording agrees with [8].

**R15e / R15M1 / R15P2 — resolved as sign-only, A.2.** At the same phase the mode numerators are $a^2-a$ and $a^2+a$, so continuity gives the two neighborhoods for $0<a<1$. A full period kills the cosine and leaves $2\pi a^2/(1+a^2/2)>0$. In [16] the two diagonal and two oscillating terms give $\mathcal K_{00}\epsilon(4\epsilon-2\sqrt2\cos 2\theta_{\rm KF})/(1+\epsilon^2)$ before the final simplification. With $\epsilon=a/\sqrt2$ and $2\theta_{\rm KF}=\vartheta-\varphi$ this is twice the printed final value; both positive prefactors multiply the same mode. No absolute calibration or curved source follows.

## 3. Checks outside receipt 114

**S05c, S05.4 / P05f–f.3.** A literal addition changes $K$ by $r_\gamma A^2$, preserving a positive witness for $r_\gamma\ge0$. Since $(bp^3)'=P^2+3TP$, subtracting 32 or 40 times that derivative from $A^2$ leaves respectively $64T^2+4P^2$ and $100T^2-36(T+P/3)^2$. The endpoint fluxes vanish. The first remainder in $K$ forces negative somewhere for $r_\gamma\le-1/12$ by a nonzero slope, the second positive for $-4/75\le r_\gamma<0$ by $T<-3P/4$ at the drop. Both boundary cases are strict somewhere. For $\tau=0$ the positive interior maximum of $|b|^{3/4}|p|$ exists by continuity and vanishing limits (otherwise $(b^2)'=0$). There $(b^3p^4)'=b^2p^3A/2=0$, so $K=3P^2>0$ for any ratio.

**S05c.1, gap.** The last zero exists because the zero set is closed, contains zero and misses a tail. On the last component even a negative shift has $\omega'/\omega=\mu p/b$ for $\omega=|b|^\mu$. The $bpA'$ terms cancel on differentiating (6)'s flux. For $\nu=1+\mu$, coefficients of $T^2,TP,P^2$ in $K-\mathcal G'/\omega$ are
$$
16/3+64r_\gamma-32\tau\mu,\quad 96r_\gamma-4\tau\mu(6+8\nu)-3J_\mu,\quad 36r_\gamma-24\tau\mu\nu-\nu J_\mu,
$$
exactly $C_\mu,0,B_\mu$. The left limit uses continuous jets through $j$, the right their decay and finite $b$; no differentiation through a zero. The unequal endpoint values prevent $p\equiv0$. For $\tau<0$, $\mu=1/8$ gives $C_\mu>0,B_\mu=-9\tau/16>0$. For $\tau>0$ in the gap one can set $C_\mu=0$ with $\mu>0$ and force the sign of nonzero $B_\mu$. At $r_\gamma=-4/63$ this gives $\mu=5/(126\tau)$ and $B_\mu=8(5\mu-1)(2\mu+11)/189$, verifying the three stated signs exactly.

At the double zero either weak sign forces constant zero flux. Then $bA'=\mu p A+J_\mu p^3/(4\tau)$, $8bT'=bA'-12pT$, $bP'=2pT$. These give the stated constant matrix times $(\log|b|)'$ without dividing by $p$. Multiplying the vector by $\exp(-M_\mu\log|b|)$ gives a constant with limit zero since $L\ne0$; invertibility forces $P\equiv0$, impossible. Thus both signs occur. At $\mu=5/4$, $B_\mu+9C_\mu/16=3$ and subtracting $C_\mu\omega bp^3/2$ from the flux leaves $C_\mu(T+3P/4)^2+3P^2$ inside the weighted remainder. This proves the extra sufficient two-sign region including equality, not a complete sign classification. No tail-uniqueness conjecture is needed.

**P05f.2a / R15v4C2 — repaired.** The quartic cutoff has derivative changes $O(\epsilon^{4-i})$ through order three: $A'$ stays negative near the unique simple zero, while the lower jets there stay fixed. A change $-24$ in $k$ decreases $4\mathcal F'$ by $768(3/11)^3$. I get $36(8/11)^8-768(3/11)^3=-2735573760/214358881$. For $s\ge2$ the tail numerator divided by $s^2$ is $-768s+1376+64/3-320/s<0$. Use continuity near the zero and the positive minimum of $A^2$ only on the remaining compact set, since $A^2\sim256s^{-6}$ at infinity. At the center the jet expression indeed has $K_{\rm base}(0)=0$, $A(0)^2=36$; the quotient defining $K$ is used only for $s>0$. The chosen negative constant therefore defeats universal positivity, not noncancellation.

**S05c.2 / R15P1.1 / P05g–g.1.** The alternating polynomial $8z_*^2-8z_*+1$ has sup norm one on the interval. The three weights have absolute sum four, so the best uniform error after free affine adjustment is exactly $|c|s^2|K|/8$, even at $K=0$. On a compact $C^4$ transition the joins kill all required jets, $K=L^4\bar K/W^4$ and $\int_0^1(s_1+W\xi)^{-2}d\xi=1/(s_1s_2)$. This yields (7) without integrating any unrestricted $m,n$. The signed integral drops both fluxes. Since $\int\bar T=-\int\bar P\le-1$, at zero ratio the lower bound is $16/3$; at $-4/75$ it is $(48/25)(2/3)^2=64/75$, giving slope 84. For $r_\gamma\le-1/12$ the upper bound is $4r_\gamma\int\bar P^2\le4r_\gamma$. Thus the $-2$ example's $64|c|/(3\ell^4)$ is a necessary error floor for nonnegative ratio, not an observed maximum. The attached exact polynomial test agrees with §4.3.

For nonzero $\tau$ failure of a terminal hit would imply $1\le\eta/2$. On the interval to that hit $|Y'|\le\eta$, $|Y-1|\le\eta/2$, hence $Y^{-2}\le4$, $|\bar A|\le13\eta$, and at the hit $|\bar A|\ge3\eta$. The two integrations with zero end data give $\int|\bar K|\ge3|\tau|\eta-(12+169|r_\gamma|)\eta^2\ge2|\tau|\eta$. This degenerates at zero. For $\tau=0$ integrate the derivative of $|Y|^{7/4}$ to its maximum, not just to the endpoint. At the maximum of $|Y|^{3/4}|Y'|$, $|Y'|\ge4\max|Y|/7$, $\bar A=0$. Using $s\ge s_1$ yields the separate $s_1^2$ bound even with overshoot. No universal derivative budget or sharpness follows.

## 4. Physical regime, tensors and domain

**R2 / S05.3, S05.8 / S10b, S10.6 / R15v4P4 — resolved conditionally.** Light speed one, signature $-+++$, $G_N>0$. The trace multiplied by $-1$ is $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. For smooth backgrounds, a renormalized state obeying the stated law, real massless scalars at coupling $1/6$, four-component Dirac fields and Maxwell fields, with no external gauge invariant, [2–4] give
$$
(c,e,h)/\ell_P^2=\frac1{2\pi}\left(\frac{N_s+6N_D+12N_v}{120},-\frac{N_s+11N_D+62N_v}{360},d_B\right)
$$
for the matter prescription. Here $\kappa\hbar/(4\pi)^2=\ell_P^2/(2\pi)$; $h=\kappa(b''_{\rm MV}-2b'_{\rm MV}/3)$ with $\hbar$ restored in the MV coefficients, before any separate gravitational shift. Least nonempty ordinary content: one scalar, $c/\ell_P^2=1/(240\pi)\simeq0.00132629$, $e/\ell_P^2=-1/(720\pi)$. No strictly positive minimum on arbitrary nonzero net $|c|$ or speed is required. Newton's coupling is constant; there is no variable kinetic denominator to minimize. The scalar $D$ is in inverse area, not stress units. If $\kappa\operatorname{tr} T^{\rm add}-4\Lambda=m+nu$ and the net Weyl coefficient is nonzero, the full exact trace cannot vanish. The bare jets do not guarantee this prescription. No classification of nonconformal sources, approximate solutions or order reduction follows.

For $T_{ab}=-2\delta S/(\sqrt{-g}\,\delta g^{ab})$ and $\delta g_{ab}=2\psi g_{ab}$ the homogeneous variation of $R^2$ cancels that of the volume, leaving $-12\alpha R\Box\psi$ from the matter term $+\alpha\int\sqrt{-g}R^2$. Compact support gives $\Delta h=-12\kappa\alpha$, unlike the covariant-metric minus variation of [4]. A literal trace square is different. Adopting the displayed $+2\Box R/3$ convention of [2] gives $h=2c/3$; for one scalar $\alpha=\hbar/[2160(4\pi)^2]$ indeed subtracts $\ell_P^2/(360\pi)$. Zero net $h$ then requires no further box term. An allocation change at fixed theory compensates on the other side, not a new observable. The amended abstract and §§5.1–2 make this distinction explicit.

**R15P1 / R3 analogue / S10.1 / P05b.1–2, P05g.5.** Test $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$ with $d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|},\sqrt{|\gamma|})$. Frame components are bounded using one Hessian (possibly times $b$) and at most four gradient products; differentiating gives the stated $9,10,9$ coefficients in the ordinary bounds. For covariant derivatives there are four connection slots with four terms each, then five slots. The additional ordinary derivative of the frame factor matters. Dilation gives $\mathcal R_i\propto\ell^{-2-i}$, $K\propto\ell^{-8}$ and the projected signal at fixed ratios scales as $|c|/\ell^4$.

* Rational: $H_i^{\rm sp}=1,2,10,72,696$ suffice by $|x_i|\le\sqrt{1+\sigma}$ at unit scale. The ordinary bounds are $26,252,3036$; covariant bounds $26,1084,59124$ supersede report 3's smaller estimates. The center $R_{0313}$ gives $\ell^2\mathcal R_0\ge1$. With one scalar and $\gamma=0$ both box choices have $d=\ell_P$. At $10^6\ell_P$ the simultaneous tests are $\le2.6\times10^{-11},0.001084,6\times10^{-8}$. At $\sigma=1$, $b=1/2,\ell^2p=1/4$. For $h=0$ at least one absolute sample is $\ge1.3815\times10^{-29}\ell_P^{-2}$. Project before rounding. For this profile and $h=\gamma=0$ only, $\delta_s D=32c\sigma^4/[3\ell^4(1+\sigma)^8]$ and $(1+\sigma)^2\ge4\sigma$ makes $\sigma=1$ an exact maximizer of **absolute difference**, not of curvature or $|D|$.
* Compact: the complex circle of radius $\xi/2$ has $\Re(1/\zeta)\ge2/(3\xi)$. Cauchy's estimate and $e^t\ge t^i/i!$ give $(i!)^2 4^i$ for the switch numerator. The denominator is at least $e^{-2}$, and $e^2(1+2\sum_{a=0}^{i-1}32^a)\le32^i$ handles the quotient recurrence. Polynomial coefficient sums also suffice through order four (first derivative $\le630/256$). Spatial chain factors cost at most $4^i$ through order four, last sum $64+96+12$. With $H_0^{\rm sp}=2$ and positive-order caps $8192^i$, dividing each derivative order by the corresponding power of 8192 gives ordinary prefactors $6,11,21$ and covariant $6,118,3010$. At $\sigma=3/2$, $b=-1,\ell^2 p=-4,-315/64$ respectively and $q=0$, so $\ell^2|R_{0101}|=2|\ell^2p|+6(\ell^2p)^2\ge104$. Smooth axial $\ell^2R=208$, equatorial $\ell^2G_{00}=-24$. At $\ell=10^{18}d$ the three tests are below $4.1\times10^{-28},6.3\times10^{-7},1.4\times10^{-19}$. This is sufficient, not minimal. For $h=\gamma=0$, zero midpoint differences contrast with my $\sigma=5/4$ samples $23.90528,11.00931$ in units $c/\ell^4$, not extrema. Only the first wall is smooth, the polynomial merely $C^4$. A fixed subluminal rescaling retains the dilation powers, not the floor 104; a nonzero slope still bounds $\mathcal R_0$ below via $R_{0313}$.
* Each fixed small bump retains the rational center and tail and bounded spatial derivatives through order four; no uniform bound over an arbitrary sequence of changes is needed. For the sine tail axial $R=8\sin s+o(1)$, spatial derivative $16\sqrt{s}\cos s+O(s^{-1/2})$ at unit scale. For §4.1 differentiating the phase four times gives $16\pi^4\sqrt{s}\cos(\pi s^2)+O(s^{-1/2})$ in $k$ while $p,q,j\to0$. The leading spatial derivative of axial $R$ is $128\pi^3s\sin(\pi s^2)$, unbounded on a different subsequence. Neither tail passes the global first derivative test after any finite dilation. A local logarithmic derivative bound would propagate zero out of a flat plateau; global ratios do not. These tests control neither arbitrary boosts nor EFT remainders.

**R5 / S10d, S10.7 — resolved as a boundary on inference.** On every full nontrivial wall discussed, $G(e_0\pm e_1,e_0\pm e_1)=\pm4p$ on the axis; one contraction is negative at a changing point. $\Lambda g$ drops out. Timelike limits for WEC and SEC imply NEC; DEC implies WEC. “Fails” means somewhere. The other tensors are assessed separately when defined, not as a simultaneous trace solution.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Geometric total $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| Quantum $T^Q$ given only a trace | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independently imposed affine-trace $T^{\rm add}$ | unknown | unknown | unknown | unknown |

$G-\kappa T^Q$ at zero cosmological constant is a geometrized **residual**, not realized matter. Residual NEC would require $\kappa T^Q(l,l)\le G(l,l)<0$ on a violating null direction, not a norm bound. Neither the scalar mode nor the trace assigns tensor conditions or establishes a state on a rough background.

**R4/R6 domain analogues / P05b.3–4.** Bounded shift and temporal $t$ bound spatial speed by $1+\sup|b|$. A finite time endpoint has a spatial limit and allows continuation in the full chart, giving Cauchy slices. A finite time cut is extendible. An open flat plateau with zero additions has $D=0$ locally ($G=0$ satisfies the non-strict conditions there) but its continuation to the full wall fails the projection in the transition; one angular sample per sphere can also be fitted freely. This is not a proper-map claim or a hemisphere argument. Cauchy slices do not prove affine completeness.

* For the rational, small-bump and chirped profiles, $|b|<1$ and $(1-b^2)^{-1}=O(1+\sigma)$. The chirp's drop is at most $\pi^2/32$ for $\sigma\le1/2$ and $2/(3/2)^{7/2}<1/2$ thereafter. Constant Killing energy and norm give $\dot x^2+(1-b^2)|\dot{\mathbf x}_\perp|^2=E_{\rm geo}^2+(1-b^2)\varepsilon_{\rm geo}$ for any geodesic of constant squared speed $\varepsilon_{\rm geo}$. Spatial speed grows at most linearly in radius, so finite affine intervals have bounded location and velocity, then bounded $\dot t$. ODE continuation gives **all-geodesic** completeness in the full spacetime. A proper connected same-dimensional smooth isometric extension would have a boundary point approachable by a short exiting geodesic in a convex normal neighborhood, impossible. The subluminal monotone compact cases have a uniform gap and the same conclusion at corresponding regularity. For increasing profiles $t+\int_0^x(1-b(\rho^2))^{-1}d\rho$ increases strictly on timelike curves and is constant on the left-going axial line. The small perturbation preserves the positive slope on its compact support; for decreasing subluminal compact shifts reflect $x$. This argument does not decide the chirp's left-going line.
* Both monotone $-2$ examples have an achronal but future-incomplete positive-axis Killing orbit at $\sigma=3/2$. The entire plane there has $b\le-1$ so timelike return is impossible. At the orbit $\nabla_{\partial_t}\partial_t=b_x\partial_t$, $b_x=2xp<0$, so $d\lambda\propto e^{b_xt}dt$ and affine Ricci is proportional to $4p e^{-2b_xt}$. The sine orbit at $\sigma=\pi$ has $b_x>0$, $p=1/(\pi\ell^2)$, contraction $-4p$ before rescaling, and a finite past end. It is not achronal: use axial $dx/dt=b+1/2>0$ and the slow traversal to the other pole at $\sigma=5\pi/2$, where $b=1-2/(5\pi)$. These divergences exclude regular $C^2$ continuation of those geodesics, not arbitrary spacetime extensions. Global inextendibility in these incomplete cases remains unproved.

**R15v4P5 / P05b.5–6.** The transverse rotation fixed set is totally geodesic by uniqueness. For the rational family $b=a_0\sigma/(1+\sigma)$, $0<a_0\le1$, the left-going null first integrals give $\dot x=-E_{\rm geo}$, $l=E_{\rm geo}(e_0-e_1)/(1-b)$, $E_{\rm geo}>0$. All finite $x$ are regular and the full axis has infinite affine length both ways. Therefore
$$
R_{ab}l^al^b=-\frac{4E_{\rm geo}^2a_0}{\ell^2[1+(1-a_0)x^2/\ell^2]^2}.
$$
At $a_0=E_{\rm geo}=1$ this verifies v5's constant $-4/\ell^2$ and integral $-\infty$. The compact bump preserves both divergent tails. Separately, for $a_0<1$, $x=\ell\tan\beta/\sqrt{1-a_0}$ gives the log's finite $-2\pi E_{\rm geo}a_0/(\ell\sqrt{1-a_0})$ from $\int_{-\pi/2}^{\pi/2}\cos^2\beta\,d\beta$. Neither gives a residual average.

I checked the log's opposite-direction detour separately, not as a manuscript claim. In unit lengths take $y=X_0^{1/4}\cos(\pi x/(2X_0))$ on $[-X_0,X_0]$, $z=0$, $dt/dx=1/(1+b)+\epsilon$, $\epsilon=2(dy/dx)^2+X_0^{-3}$. The norm is $(dy/dx)^2-2\epsilon-(1-b^2)\epsilon^2<0$. The added time integrates to $O(X_0^{-1/2})$; for the critical rational, bump and chirp, $1/(1+b)-1/2$ tends to zero at fixed $x$ on the detour and is dominated by a constant times $(1+x^2)^{-1}$. Duration $X_0+o(1)$ beats the right-going axis by a fixed central delay. Waiting at the endpoint is timelike. This does not make the line incomplete or refute the other direction.

## 5. Separate log checks and dispositions

These are checks of the finished 09:00 log, **not** additional manuscript or formal results.

* **P05g.2, P05g.6 / R15v4C3, R15v4P6 — corrected in log.** For $f=1+5\xi$, $-\int f(\bar T+z_0\bar P)=5/2+(1-z_0)\int f\bar P$, $\int f\bar P\ge5/\log6$ and $\int f^2=43/3$. Cauchy gives $B_{z_0}=3[5/2+5(1-z_0)/\log6]^2/43$ for offsets 0 and $1/3$. Weight the square, not the flux. The improved endpoint bounds $16B_0/3,48B_{1/3}/25$ interpolate, and the $-2$ prefactor at zero is $64B_0/3\simeq41.65946$. Supremum, not necessarily maximum: remove the pointwise maximum of the three continuous base samples via $m$, then add a large constant less a deficit $\xi$ for $\xi>0$ and 1 at zero. All samples can be positive with unattained supremum.
* **P05g.3 — analytical range checks.** $\int\bar T\bar P=-X_P/3$ gives $X_T-X_P/9=\int(\bar T+\bar P/3)^2\ge B_{1/3}>0$ and $\int\bar K=X_T(16/3+64r_\gamma+4r_\gamma X_P/X_T)$. See [17] for the factor nine, not the whole range. Normalizing a velocity with a final fall over width $\epsilon$ keeps $X_P$ bounded, while $Y$ stays away from zero there and $X_T$ grows at least as $1/\epsilon$. Conversely in the cut-off power construction, the left strip contributes $O(1)$ to each by its width and $O(\epsilon^{-1})$ squared integrands; the middle gives logarithmic coefficients $9/256,81/256$. The right blend has nonnegative derivative. Convex interpolation of profiles preserves smooth monotone joins and continuity of the ratio with $X_T>0$. Thus $X_P/X_T$ fills $(0,9)$, yielding sharp **signed-integral** thresholds $-4/75,-1/12$; at $-4/63$ ratio 5 gives zero. Not a pointwise sign map or common derivative cutoff.
* **P05g.4, P05g.6 / R15v4C4, R15v4P7 — corrected in log.** With $v_*=\cos\theta$, $Q_4=(35v_*^4-30v_*^2+3)/8$, the moments against $1,v_*^2,v_*^4$ and squared norm are $0,0,8/315,1/9$. Cauchy gives $8/105$ instead of $1/8$ for RMS, including after integration. Zero-fourth-moment additions preserve the inequality but not generally affine attainment: $v_*$ leaves squared norm $1/3$ orthogonal to all even corrections. General $L^2$ classes need not have well-defined samples.

**R15M2 / R15v4C5, R15v4P8 / S10e, S10.8, S08e analogue — addressed.** The single key now includes $K,\mathcal F,r_\gamma,\tau,d,\mathcal R_i$; $H_i^{\rm sp}$ avoids the former $D_0$ collision. Numbered sources and distinct phase, angle and tensor notation retained. **R15v5C1 (minor typesetting):** §5.2 lines 370–376 puts a multiline cases environment between lone single-dollar delimiters, unlike the surrounding displays. Use the same double-dollar display convention separated from the list prose; this is a source-format risk, not a tested rendering failure.

**R7 / S10a, S10.2:** do not merge this stationary projection with FRW; no FRW coefficient map follows. **R9 / S10c, S10.3, S10.10:** title and numerical abstract describe a separate mathematical-physics result, not a propulsion claim or a demonstrated discovery pipeline. **S11a, a.1, b, b.1, b.2 / S10.9:** the early cosmology, frame and order-reduction comparisons are not inputs to this proof, not cleared here. R3, R4, R6 above cover analogues only, not the distinct cosmological requests. **S12a–c / S10.5 / R8:** this supplies the correctness role only. Require a distinct physical-relevance calculation on identical bytes, retain earlier adverse findings, settle the artifact and source/provenance gaps, obtain an independent isolated comparator replay on unchanged inputs preserving warnings, and require actual human QFT-on-curved-spacetime review of the prescription, scales, missing terms and scope before submission.

## 6. Primary comparisons

Numbering follows v5; [17] concerns the log. I opened the indicated equations or discussions, not just abstracts. Where extracted PDF symbols or fractions were unreliable I used the indicated HTML or limit the comparison accordingly.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013), (2)–(8): unit lapse and flat slices, radial shape about a moving center. Fixing velocity and translating $x=X_{\rm lab}-vt$ gives $b=v(f-1)$, not $vf$.
2. [Duff](https://arxiv.org/html/hep-th/9308075), (21)–(25), text before (30), (30)–(31) and following counts: Weyl plus $2\Box R/3$, negative Euler coefficient and a **separate** gauge invariant; finite local subtraction explicitly discussed. Spinors are Dirac, not Weyl.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051), (3.4)–(3.6b); [HTML](https://arxiv.org/html/gr-qc/0604051), (42)–(44b), following paragraph and (74): $E-2\Box R/3$, separate $b''\Box R$ and gauge sum, $\hbar=1$ in the counts, minus inverse-metric stress variation. State-independent coefficients do not specify the full tensor.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187), (6), (9)–(15); [HTML](https://arxiv.org/html/hep-th/0307187), (1)–(3), (6), (9)–(10), (15)–(18): real conformal scalar, Dirac and Maxwell actions, opposite metric-variable convention yielding $+12\alpha\Box R$. The alternative box prescription differs for vectors; not a literal trace square.
5. **R15b — comparison addressed, journal text unchecked.** [Crossref](https://api.crossref.org/works/10.1007/s10714-023-03182-9) confirms Rodal, *Gen. Relativ. Gravit.* 55, 134, online 18 November 2023. [Article](https://link.springer.com/article/10.1007/s10714-023-03182-9) and [journal PDF](https://link.springer.com/content/pdf/10.1007/s10714-023-03182-9.pdf) both returned 503. I used [v1 HTML](https://arxiv.org/html/2512.20738v1#S6), (3), (9)–(12), (16), §6 (19)–(23); [v1 PDF](https://arxiv.org/pdf/2512.20738v1), Appendix A pp. 28–29 (A1)–(A5), layout partly garbled. His $G,r_1,I$ equal $-R,J-R^2/4,C^2$, without another quarter. Constant speed gives $vf_i=b_i$, $f_{ti}=-vf_{Xi}$, $v(vff_{Xi}+f_{ti})=bb_{xi}$. The two negative Hessian terms in (23) combine on the meridian to $-3(w^2+uw)q^2$ in $3C^2/16$. The derivative algebra goes beyond the illustrated noncompact tanh profile. With zero box coefficient the projection is close to immediate; the endpoint flux for arbitrary constant $h$ and compact error bounds are distinct. No priority inference or transfer of numbering to the journal.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693), §4 (15), discussion after (18): constant-speed scalar invariants and plots. I import no coefficients from the poorly extracted display.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706), (3)–(9): variation of a Weyl action, fourth-order Bach tensor equation, not the conformal trace law.
8. [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083), (11)–(12), (15)–(17), (A11)–(A14): density and local contractions, travel axis $z$; $vf'/\sqrt s=2p$ on relabeling gives the axial lower-index component. Directional averaging is not an affine integral.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079), §7.1 (7.3)–(7.6) and following NEC discussion, §7.4 (7.30)–(7.34) and subsequent Eulerian trajectory: transverse gradients and a broader argument using return to flat asymptotics; no such falloff needed here.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1), §4.2, Fig. 6a,c and “Axis of motion cut” in §4.2.1: type IV reported for the example, not for arbitrary constant regions.
11. [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551), §3.5 (3.40)–(3.41), (3.50)–(3.53): starts with circular metric blocks before obtaining an axial diagonal tensor.
12. [Babichev–Mazza](https://arxiv.org/html/2505.08880v3#S2.E1), (1a)–(1b): orthogonal hypersurface-family conditions require both Frobenius forms to vanish throughout the relevant region; axis-only vanishing is insufficient.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026), (21)–(23), (25)–(29): short sampling relative to curvature scale and a piecewise wall estimate, not the exact projection.
14. **R15d — resolved.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024), (17)–(24): stationary asymptotically empty state in two dimensions, coordinate singularity in (21)–(22), actual freely falling horizon divergence test in (23)–(24).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141), §IV B (82)–(83) and following text: leading cancellation and dynamical white-horizon growth in a reduced model. No horizon premise in (5).
16. [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008), (2.11)–(2.16); [HTML](https://arxiv.org/html/gr-qc/9304008v1#S2.E18), (18): both lines of the expectation, $\mathcal K_{00}=\omega/(2V)$ for a massless mode, flat vacuum subtraction. See §2 above for the factor of two.
17. [Tao–Winkler](https://math.uni-paderborn.de/fileadmin/mathematik/ag-partielle-differentialgleichungen/Publikationen/Winkler/2021/tao_winkler_JFA_final.pdf#page=34), §7.1 Lemma 7.1, (7.1) and proof: positive Neumann functions, factor $9/(\lambda_{\rm TW}-1)^2$ at exponent two. The extraction garbles the exclusion at one; the proof denominator is explicit. The polynomial argument here allows zeros and requires a separate strictness and attainability argument.

## 7. Independent executed calculation

I ran the following original JavaScript in isolated Bun 1.4.5. Reproduce with **`bun -`**, the block on standard input, no packages or project files. The first part uses exact BigInt polynomials with base-64 exponent slots $(x,y,z,b,p,q,j,k)$ (no degree reaches 64). It uses the frozen coordinate jets of §2, all three spatial variables, signature $-+++$ and no input meridian curvature list. Code `C` is twice the first-kind Christoffel symbol, `fourR` four times lower Riemann, `S` four times scalar curvature, `I,J,E,L,B` respectively $16I,16J,16E_4,48C^2,8B$. The top-degree extraction applies $y^2=s-u$ only after contraction. The rational test uses $s=1,2$, $u/s=0,1/2,1$ with common denominator $4(1+s)^{12}$ before removing tensor factors.

After the identity message the rows are: polynomial $X_T,X_P,\int\bar A^2,\int\bar{\mathcal F}',\int\bar K$ at $r_\gamma=-4/75$; three zonal moments and squared norm; then $s,C^2(s,0),\delta_s C^2,\delta_s B,\delta_s(C^2+2B/3)$ for each sphere. The remaining rows are the three Planck samples in abstract order, ordinary and first two covariant bounds (compact row strips powers of 8192), smooth then polynomial $b,\ell^2p,\ell^4q,\ell^4\delta_sD/c$ at $\sigma=5/4$ with $L=-2$, $h=\gamma=0$, then $B_0,48B_{1/3}/25,64B_0/3$. Decimal outputs are floating checks, not extrema or certificates. No Lean conclusion follows from any of this code.

~~~js
function frozen() {
  const Z = new Map, W = Array.from({ length: 8 }, (_, i) => 64 ** i), power = (e, i) => Math.floor(e / W[i]) % 64;
  function put(f, e, n) {
    n += f.get(e) ?? 0n;
    if (n)
      f.set(e, n);
    else
      f.delete(e);
  }
  function add(...args) {
    const f = new Map;
    for (const a of args)
      for (const [e, n] of a)
        put(f, e, n);
    return f;
  }
  function prod(...args) {
    return args.reduce((f, a) => {
      const g = new Map;
      for (const [e, n] of f) {
        if (a instanceof Map) {
          for (const [l, h] of a)
            put(g, e + l, n * h);
        } else
          put(g, e, n * BigInt(a));
      }
      return g;
    }, new Map([[0, 1n]]));
  }
  const sq = (f) => prod(f, f), neg = (f) => prod(-1, f), test = (f, g = Z) => {
    if (add(f, neg(g)).size)
      throw Error("identity");
  };
  const [x, y, z, b, p, q, j, k] = W.map((e) => new Map([[e, 1n]]));
  function partial(f, i) {
    const g = new Map;
    for (const [e, n] of f)
      if (power(e, i))
        put(g, e - W[i], n * BigInt(power(e, i)));
    return g;
  }
  const jet = (f) => add(...[p, q, j, k].map((a, i) => prod(a, partial(f, i + 3))));
  const D = (f, a) => add(partial(f, a - 1), prod(2, [x, y, z][a - 1], jet(f)));
  const first = (f, a) => prod(a ? 1 : b, D(f, a || 1));
  const second = (f, a, d) => prod(a ? 1 : b, d ? 1 : b, D(D(f, a || 1), d || 1));
  const H = (i, l, a) => i + l === 1 ? neg(first(b, a)) : Z;
  const H2 = (i, l, a, d) => i + l === 1 ? neg(second(b, a, d)) : i + l === 0 ? prod(2, first(b, a), first(b, d)) : Z;
  const C = (a, i, l) => add(H(a, i, l), H(a, l, i), neg(H(i, l, a)));
  const N = [0, 1, 2, 3], contract = (f) => add(...N.map((i) => prod(i ? 1 : -1, f(i))));
  const pair = (a, d, i, l) => contract((t) => prod(C(t, a, d), C(t, i, l)));
  function fourR(a, d, i, l) {
    return add(prod(2, add(H2(a, l, d, i), H2(d, i, a, l), neg(H2(a, i, d, l)), neg(H2(d, l, a, i)))), pair(a, l, d, i), neg(pair(a, i, d, l)));
  }
  const ric = N.map((d) => N.map((l) => contract((a) => fourR(a, d, a, l))));
  const S = contract((i) => ric[i][i]), J = contract((i) => contract((l) => sq(ric[i][l])));
  const I = contract((a) => contract((d) => contract((i) => contract((l) => sq(fourR(a, d, i, l))))));
  const B = contract((i) => add(prod(2, second(S, i, i)), neg(contract((t) => prod(C(t, i, i), first(S, t))))));
  const u = sq(x), w = add(sq(y), sq(z)), s = add(u, w), P = sq(p), T = prod(b, q), A = add(prod(8, T), prod(6, P)), F = add(prod(b, p), prod(2, u, add(T, P)));
  test(S, add(prod(16, F), prod(8, w, P)));
  test(add(S, prod(2, ric[0][0])), prod(-8, w, P));
  test(ric[0][1], prod(8, add(p, prod(w, q))));
  test(add(ric[0][0], ric[1][1]), prod(-16, P, w));
  const M = prod(4, u, w, add(sq(add(T, prod(2, P))), neg(sq(q))));
  test(I, prod(64, add(sq(add(prod(-2, F), prod(P, w))), prod(10, sq(P), sq(w)), prod(2, M), prod(-2, sq(add(p, prod(2, q, w)))), prod(-2, P))));
  test(J, prod(16, add(prod(8, sq(F)), prod(12, sq(P), sq(w)), prod(2, M), prod(-8, sq(add(p, prod(q, w)))))));
  test(B, prod(2, add(...[1, 2, 3].map((i) => D(D(S, i), i)), neg(D(prod(sq(b), D(S, 1)), 1)))));
  const E = add(I, prod(-4, J), sq(S)), L = add(prod(3, I), prod(-6, J), sq(S));
  test(E, prod(256, add(P, prod(2, p, q, w))));
  function top(f) {
    const t = new Map;
    for (const [e, n] of f) {
      if (power(e, 2))
        continue;
      const a = power(e, 0), d = power(e, 1);
      if (a % 2 || d % 2 || a + d > 4)
        throw Error("degree");
      if (a + d === 4)
        put(t, e - a - 64 * d, d === 2 ? -n : n);
    }
    return t;
  }
  test(top(L), prod(256, sq(T)));
  test(top(E));
  test(top(B), prod(-32, jet(prod(sq(b), jet(A)))));
  console.log("frozen metric: scalar, Einstein checks, I, J, box, Euler, projections OK");
  const gcd = (a, d) => d ? gcd(d, a % d) : a < 0n ? -a : a;
  function show(n, d) {
    const g = gcd(n, d);
    return String(n / g) + "/" + String(d / g);
  }
  function integrate(f, d = 1n) {
    let num = 0n, den = 1n;
    for (const [e, n] of f) {
      if (e >= 64)
        throw Error("degree");
      num = num * BigInt(e + 1) + n * den;
      den *= BigInt(e + 1);
    }
    return show(num, d * den);
  }
  const Y = new Map([[5, 126n], [6, -420n], [7, 540n], [8, -315n], [9, 70n]]), dx = (f) => partial(f, 0), U = prod(Y, dx(dx(Y))), V = sq(dx(Y)), A1 = add(prod(8, U), prod(6, V));
  console.log([sq(U), sq(V), sq(A1), dx(prod(sq(Y), dx(A1)))].map((f) => integrate(f)).join(" "), integrate(add(prod(400, sq(U)), prod(-4, sq(A1))), 75n));
  const Q = new Map([[4, 35n], [2, -30n], [0, 3n]]);
  console.log([Q, prod(u, Q), prod(sq(u), Q)].map((f) => integrate(f, 8n)).join(" "), integrate(sq(Q), 64n));
  for (const r of [1n, 2n]) {
    let obs = function(f, l) {
      let a = 0n;
      for (const [e, n] of f) {
        if (power(e, 2))
          continue;
        let m = n, jj = 0;
        for (let i = 3;i <= 7; i++) {
          const k = power(e, i);
          m *= nums[i - 3] ** BigInt(k);
          jj += (i - 2) * k;
        }
        const X = BigInt(power(e, 0) / 2), Y = BigInt(power(e, 1) / 2);
        a += m * h ** BigInt(12 - jj) * (r * l) ** X * (r * (2n - l)) ** Y * 2n ** (2n - X - Y);
      }
      return a;
    }, delta = function(f) {
      return obs(f, 0n) + obs(f, 2n) - 2n * obs(f, 1n);
    };
    const h = 1n + r, nums = [r, 1n, -2n, 6n, -24n];
    const den = 4n * h ** 12n;
    console.log(String(r), show(obs(L, 0n), 48n * den), show(delta(L), 48n * den), show(delta(B), 8n * den), show(delta(L) + 4n * delta(B), 48n * den));
  }
  const c = 1 / (240 * Math.PI);
  console.log([c / 24, -c / 3, c * 5632 / 19683].map((a) => (a * 0.000000000000000000000001).toExponential(8)).join(" "));
}
function scales(){
  for (const [a,g,h,i,j] of [[1,2,10,72,696],[2,1,1,1,1]]) {
    const u=a*h+4*g*g,v=a*i+9*g*h,w=a*j+10*g*i+9*h*h,t=a*v+16*g*u;
    console.log([u,v,w,t,a*(a*w+17*g*v+16*h*u)+20*g*t].join(' '));
  }
  const x=.25,L=-2;
  function bump(t){const f=Math.exp(-1/t);return [f,f/t**2,f*(1-2*t)/t**4]}
  const [f,g,h]=bump(x),[u,v,w]=bump(1-x), y=f/(f+u),dy=(g-y*(g-v))/(f+u),d2y=(h-y*(h+w)-2*dy*(g-v))/(f+u);
  const P=630*x**4*(1-x)**4;
  const vals=[[y,dy,d2y],[x**5*(126+x*(-420+x*(540+x*(-315+x*70)))),P,4*P*(1/x-1/(1-x))]];
  for (const row of vals){const [b,p,q]=row.map(t=>t*L);console.log([b,p,q,8*(1+x)**2*(b*q)**2/3].map(a=>a.toFixed(8)).join(' '))}
  const test=z=>3*(2.5+(1-z)*5/Math.log(6))**2/43;
  console.log([test(0),48*test(1/3)/25,64*test(0)/3].map(a=>a.toFixed(8)).join(' '));
}
frozen(); scales();
~~~

Observed output:

~~~text
frozen metric: scalar, Einstein checks, I, J, box, Euler, projections OK
1030323504/73465381 583443000/73465381 68274476256/73465381 0/1 2726107776/108037325
0/1 0/1 8/315 1/9
1 -11/12 1/24 -9/16 -1/3
2 -6464/19683 512/19683 2560/6561 5632/19683
5.52621330e-29 -4.42097064e-28 3.79498653e-28
26 252 3036 1084 59124
6 11 21 118 3010
-0.12993834 -2.15993515 -18.43381438 23.90527782
-0.09785461 -1.55731201 -16.61132813 11.00930975
1.95278738 2.54683298 41.65946411
~~~
