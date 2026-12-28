<!-- review: physics 8ef1579d79e3b5890cca06d5c494c53d818c7f47559e1c7c4f54c3284c314a60 -->
# R15 / P05 — independent physical-relevance review

**Agent verdict: HOLD for submission.** This is an adversarial agent assessment, not peer review. I accept the conditional exact-trace obstruction on the stated class. I do not accept an inference to general semiclassical matter, a detectable discrepancy, a controlled EFT remainder, or propulsion. Require independent clean comparator replay and actual human specialist review in quantum field theory on curved spacetime before submission. No older verdict transfers.

## Abstract

In four dimensions, for the stationary comoving, constant-speed, unit-lapse, flat-slice, one-axis radial metric with the given center and tail, the nonzero net Weyl coefficient excludes an exact gravitational conformal trace with affine additional angular trace. One real conformal scalar, zero net box coefficient and the rational profile at length $10^6\ell_P$ give a geometrized difference $5.5262\,10^{-29}\ell_P^{-2}$, despite simultaneous frame amplitude and relative derivative bounds $2.6\,10^{-11},0.001084,6\,10^{-8}$. My coordinate contraction also finds constant negative affine null curvature on a complete achronal line of that example. This tests the **geometric total**, not the residual tensor or a state. The compact estimates require stronger endpoints; the weighted extension is analytical. The newer integral and moment results below are **not draft claims**.

## Evidence and verification boundary

Reviewed [the paper](radial-trace-obstruction.md) §§1–6 and Appendix A, SHA-256 `8ef1579d79e3b5890cca06d5c494c53d818c7f47559e1c7c4f54c3284c314a60` only for verdict. I checked anonymous public bytes of the three preceding drafts and the commit dates, in this order on 2026-12-12 UTC:

| Time / public revision | Manuscript SHA-256 |
|---|---|
| [05:42:53](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) | `8156af88ce9a9f5b93d3adea8cd3639cef8414f34d375d12591050b3c8e31f70` |
| [19:14:16](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) | `a7debb7506570ec62ea2d5fb8543364fc46f3b28670dc8849a2607adcbc9b7c9` |
| [21:11:06](https://github.com/benbromhead/alcubierre_metric/commit/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd) | `176cf8248485ba3cd9295c6e110041c930b5f237d3c2d9a2112afbeb9eae9f5e` |

The [first report](radial-trace-obstruction.review.md) recommended minor changes; [second](radial-trace-obstruction.review2.md) accepted the narrow proof but held release; [third](radial-trace-obstruction.review3.md) held the physical application. All concern the first bytes. Evidence snapshot (SHA-256; logs under `logs/`):

| Evidence | Digest |
|---|---|
| review 1 | `34a5e61b386fcbe2eb9c4e36649cfbb6bdbb8d9efc0213832823fec25b7a3de0` |
| review 2 | `1e9829f15df0e332bd1ec4bac133d009f9f0fe672d12a8b3b026f312b03523d7` |
| review 3 | `cdfdfd5415ea3f12a58ad438c6847d68048bb673c632290bf6e1c26a18a75079` |
| [002](../../logs/002-six-draft-review.md) | `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b` |
| [003](../../logs/003-review-requests.md) | `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc` |
| [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) | `ce2380317a57c201df470f95fb52ac2f6273f4bb3732961063e18d9e6f067540` |
| [022](../../logs/022-weighted-angular-trace-test.md) | `d0e4b23d4ea7a20fc93744c21b4d5568e88030a557e645c8cd34c5e9cfa4718b` |
| [023](../../logs/023-stationary-wall-error-bounds.md) | `39f5c98aa0a9e2c8de988f62eb3999a91e6ac26db578a19b9a64040d8a781d1a` |
| [029](../../logs/029-draft-and-request-reconciliation.md) | `a9dff10fb9e9268a4a045d3438ded356565ea588743b37f59f202bdb56539e97` |
| [035](../../logs/035-manuscript-reconciliation-after-consolidation.md) | `6640b1ca94fb99ba0b2d8c18e805c6d8f89ee853d859cdf0aa53f93945265818` |
| [20261228T090002Z](../../logs/20261228T090002Z.md) | `14db20ad5e249a1f9799f220bacdd1c2cb222ffcab54c3be7889992af08c3680` |
| [Replay guide](../proofs.md) | `75d5b37ce8ae017bdc341d4c5e8752beaecf1e82f9f700b032d427611f9038eb` |
| [CAS source](../alcubierre/verify_p05_invariants.py), also matched public `916d338` | `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` |

**R1 / S05a (.1, .6) / S12b — partial.** Both exported Lean files matched public [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace) at 09:11:40 and the [pinned export](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) at 16:11:10 on Dec 12. At the latter I fetched all nine files anonymously (HTTP 200); each SHA-256 matched local bytes. Seven inputs agree with both [checksums](../proofs/alcubierre-mode-trace/SHA256SUMS) (`a075fd102c601c7399e971e8a3e7ba0673ce7e980a7b2474cc87fdd1aa1825d0`) and [receipt map](../proofs/alcubierre-mode-trace/receipts.json) (`5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa`).

* [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` precedes [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` in the map. First 73 lines and theorem types (75–88 / 260–273 before proof) agree by string comparison. `Wall` 15–29: ordinary two-sided derivatives also at zero, only through third jet decay, not a smooth QFT hypothesis. `mode` 10, `restPossible` 33–34, contractions, scalar, density, box and residual 38–73 match A and (2)–(4), including the negative time squares and the $8uA'$ term. Main 76–122 pins the flux and scalar drop, 132–162 supplies unit plateaus, 165–190 phase neighborhoods at the **same** phase and positive integral, 192–210 one changing-interval radius for equatorial density and axial block, 214–277 the separate coefficient-dependent sign and assembly. No tensor calculus, exact integral value as conclusion, field interpretation, literal square, error or global result is certified. `sorry` terminates the specification, not Main.
* `Statements` imports Mathlib. Lean `leanprover/lean4:v4.35.0`; [lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607c6aaec3fd2e36db5a39a6681a0f8636ea2d4216827f36730c91e41ad`: Mathlib resolution, Lake request and **export** HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; `inputRev` tag `v4.35.0`, not request string. Inherited full revisions in that lock (prefixes): plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f5293266ff4ec0b2971d1a87aa2be3531596fc8579689ecf6230ef80ca22bbc`: Challenge/Main, only `WarpSource.subvacuum_and_source_obstruction`, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`.
* Historical reports record partial 144–145 → failed falsification 146 → proved 147 at 23:42:16 UTC Dec 11. Export records plain 114 at 23:42:25–23:43:40, accepted/0, reported `nanoda`, `lean-default`, sidecar matched. The public backfill does not itself prove precommitment or authenticate the raw attempt order. Raw logs, historical package tree and cache are internal-only, not replayable from these data. Preserve manifest warning; no fresh, independent or paranoid run here. The original external six-draft text was not independently authenticated; numbered crosswalk from 011.
* §2's runnable coordinate derivation exists. I inspected source, not executed it: lines 171–413 differentiate before the meridian, lower and rotate all four indices and contract with time signs, then project; 478–516 include **floating** benchmark and phase probes; 631ff and 699ff do not prove minimax or tail asymptotics. **R15v4P3 (minor)**: script header and final all-exact wording overstate these probes; “macroscopic” is unjustified at $10^6$ Planck lengths. Paper §6 is more accurate. The independent calculation below starts at the metric, not the script. It is numerical, not a symbolic proof or Lean.

## Physics and individual dispositions

| Symbol | Meaning here |
|---|---|
| $s,u,z_*,\sigma$ | Squared radius, squared axial coordinate, $u/s$, $s/\ell^2$ |
| $b,L,p,q,j,k$ | Shift, limiting shift, four successive squared-radius derivatives |
| $P,T,A,\mathcal F$ | $p^2,bq,8T+6P,b^2A'$; barred quantities use the unit transition variable $\xi$ |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N$, $\sqrt{\hbar G_N}$ in light-speed-one units |
| $c,e,h,\gamma$ | Geometrized length-squared coefficients of Weyl square, Euler, box and literal scalar square |
| $D_\gamma,K,r_\gamma,\tau$ | Augmented residual, $2\delta_sD_\gamma/(cs^2)$, $\gamma/c$, $h/c$ |
| $\ell,d,\mathcal R_i$ | Wall length, maximum Planck/coefficient length in §5.2, global frame supremum of order-$i$ covariant curvature derivatives |
| $W,Y$ | Squared-radius width and unit profile $b/L$ on the transition |
| $N_s,N_D,N_v,\alpha$ | Real scalar, four-component Dirac and Maxwell counts; matter-action coefficient of $R^2$ |

**R15a — resolved, §§1,3.** Failure everywhere would force $(ch\mathcal F)'\ge4c^2 T^2/3$ with zero endpoint flux. Yet $(bp)'=A/8+P/4$ similarly forces some $A<0$, hence nonzero $T$ somewhere. No integration of irregular $k$ is needed. The sign is existential, not pointwise reversal: at unit rational radius $\delta_1D=(2c-27h)/48$ is negative for both $c=\pm1,h=1$. The scalar-drop and sign witnesses need not agree. No positivity of the Lorentzian Weyl square: see negative samples below.

**S05b (.2, .3, .8), R2 / S10b — resolved conditionally, §§1–3,5.1 and abstract.** In signature $-+++$, trace the Einstein equation and multiply by $-1$: $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. From [2–4], for ordinary free massless conformal fields (scalar coupling $1/6$),

$$
\frac{(c,e,h)}{\ell_P^2}=\frac1{2\pi}\left(\frac{N_s+6N_D+12N_v}{120},-\frac{N_s+11N_D+62N_v}{360},d_B\right),
\qquad h=\kappa(b''_{\rm MV}-2b'_{\rm MV}/3)
$$

with $\hbar$ restored in MV. The least nonempty content is one scalar: $c/\ell_P^2=1/(240\pi)$, $e/\ell_P^2=-1/(720\pi)$. There is no mathematical positive lower bound on nonzero $|c|$ or $|L|$, nor a variable effective Newton factor whose minimum has been established. Under $\delta g_{ab}=2\psi g_{ab}$, the volume variation cancels the homogeneous part of $2R\delta R$, leaving $-12\alpha R\Box\psi$ in the matter action. Compact support and the paper's **inverse**-metric minus variation give $\Delta h=-12\kappa\alpha$; [4] uses minus variation of the **covariant** metric, giving its opposite trace sign. Not a literal $\gamma R^2$. No external gauge invariant or mass term assumed. Smoothness, an admissible renormalized trace law and $-4\Lambda+\kappa\operatorname{tr}T^{\rm add}=m+nu$ are essential to the physical reading, not consequences of `Wall`.

**R15v4P4 (minor, scheme and scale).** Make explicit that $h=0$ is a *choice*, not the unique one-scalar prediction. In [2]'s displayed box convention $h=2c/3$; in the paper's split $+\alpha\int\sqrt{-g}R^2$ with $\alpha=\hbar/[2160(4\pi)^2]$ takes that value to zero. At fixed renormalized theory reallocation between sides must be compensated, not counted as changing an observable by convention. At $\sigma=1$, the unshifted displayed choice gives $-c/(3\ell^4)$, not the positive benchmark; the theorem still applies elsewhere. The obstruction is exact for the prescribed scalar equation. No state-independent estimate on omitted non-affine terms follows. Even affine cancellation of the leading Einstein term would not establish conservation or a source.

**R15P1 / R3 analogue / S10d — substantive joint test passes with stated norms.** $[z_*^2]D=2\delta_sD=s^2(16cT^2/3-4h\mathcal F')$. I find for the rational profile with $h=\gamma=0$
$$
\delta_sD=\frac{32c}{3\ell^4}\frac{\sigma^4}{(1+\sigma)^8}.
$$
Thus the reported sphere is a sample in the draft; independently, $4\sigma\le(1+\sigma)^2$ proves it maximizes **absolute difference for this profile and choice only**, not curvature or $|D|$. The sampled shift is $1/2$, $\ell^2p=1/4$; one $|D|$ is at least $1.38155\,10^{-29}\ell_P^{-2}$. Do not subtract raw $O(\ell^{-2})$ numbers in double precision to recover this signal; their roundoff is comparable. Project invariants first. Using the draft's spatial bounds gives $(U_0,U_1,U_2)=(26,252,3036)$, $V_1=1084$, second bound $59124<60000$; $R_{0313}(0)=1/\ell^2$ bounds the denominator from below. These supersede review 3's smaller derivative estimates. Joint tests in the abstract follow. No pointwise logarithmic, arbitrary-boost or higher-order control.

* Compact smooth and polynomial transitions: at $\sigma=3/2$, $b=-1$, $\ell^2p=-4,-315/64$ respectively; $q=0$ kills the $h=0$ difference **there**. For the first, axial $\ell^2 R=208$, equatorial $\ell^2G_{00}=-24$. Off midpoint $\sigma=5/4$, my samples of $\ell^4\delta_sD/c$ are $23.905278,11.009310$ (not extrema). The Cauchy circle gives $\Re(1/\zeta)\ge 2/(3\xi)$; the quotient induction is conservative. With $M_*=8192$ the chain-rule estimates give $104\le\ell^2\mathcal R_0\le6M_*^2$, $\ell^3\mathcal R_1\le118M_*^3$, $\ell^4\mathcal R_2\le3010M_*^4$. At $\ell=10^{18}d$ the three tests are below $4.1\,10^{-28},6.3\,10^{-7},1.4\,10^{-19}$ respectively. Any fixed nonzero subluminal rescaling also admits dilation; do not reuse the $104$ floor. The polynomial is only $C^4$. Relative-to-local-amplitude bounds through a flat join are a different proposition.
* Each fixed sufficiently small bump has bounded first four spatial derivatives and unchanged center; dilation works for fixed coefficients, not uniformly in all profile changes. Neither oscillatory tail survives: the axial scalar's spatial derivative has leading $16\sqrt{s}\cos s$ or $128\pi^3s\sin(\pi s^2)$ in unit lengths, unbounded on subsequences. The first scalar need not decay; the second has unbounded fourth jet $16\pi^4\sqrt{s}\cos(\pi s^2)+O(s^{-1/2})$. The amplitude alone is inadequate. No such universal derivative test passes for all walls.

**R5 — resolved as an information boundary, §5.3.** At an axial changing point the two null contractions are $\pm4p$ for $G$; adding $\Lambda g$ leaves them unchanged. WEC and SEC imply NEC by limits, DEC implies WEC. The table applies on every full nontrivial profile just considered (fail means somewhere); unknown does not imply realizable. For rough backgrounds no quantum tensor is presumed to exist.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| $T^Q$ from trace alone | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independently imposed affine-trace $T^{\rm add}$ | unknown | unknown | unknown | unknown |

If one further demands residual NEC then $\kappa T^Q_{ll}\le G_{ll}<0$ on a violating null direction $l$; a contraction, not a norm or existence theorem. $D$ and the mode are scalars. A full solution with residual equal to the affine-trace addition is excluded, so the last rows must not be read as simultaneously realized.

**R4/R6 domain analogues — §5.3 checked separately.** The full chart has temporal $t$ and finite spatial speed bounded by $1+\sup|b|$, hence Cauchy slices; finite coordinate-time cuts can extend. A flat plateau with $m=n=0$ solves the scalar equation locally, but its natural extension into the transition fails somewhere. An angular cut can miss the difference. Neither is a complete-wall escape.

* Rational, small bump and §4.1 profiles: conserved Killing energy and norm give at most linear spatial speed growth because $(1-b^2)^{-1}=O(1+\sigma)$ and is bounded on compact sets. In §4.1 the perturbation is bounded by $\pi^2\sigma^4/2$ up to $1/2$ and $2/(1+\sigma)^{7/2}$ afterwards, so $b>-1/2$. ODE continuation gives all-geodesic completeness, hence no proper connected smooth same-dimensional isometric extension by the short normal-geodesic argument. Similarly for subluminal compact walls with a uniform gap (use the corresponding regularity class). For nondecreasing $b$ the left-going axial line is achronal by §5.3's time function; reflect the travel axis for a decreasing subluminal compact wall. Do not assume monotonicity for §4.1.
* **R15v4P5 (application caution, independent analytical test):** on the rational left-going line take $dx/d\lambda=-1$, $dt/d\lambda=(1-b)^{-1}$, normalized to Killing energy one. The axis is fixed by rotations and the null first integral gives this affine tangent. It is complete and achronal, yet $R_{ll}=-4p/(1-b)^2=-4/\ell^2$ throughout. The geometric null integral diverges negatively; no finite ANEC value or residual conclusion. Even curvature decaying in the stationary frame can persist on an indefinitely boosted tangent. A fixed compact bump leaves the two divergent tails. Conversely the right-going full axial ray is not achronal for these three profiles, including §4.1: over $[-X,X]$ in unit lengths take $y=X^{1/4}\cos(\pi x/(2X)), z=0$ and $dt/dx=1/(1+b)+2(y')^2+X^{-3}$. Substitution gives a strictly timelike path, duration $X+o(1)$ since $1/(1+b)-1/2=O((1+s)^{-1})$ tends to zero at fixed $x$ on this detour and is dominated by a constant times $(1+x^2)^{-1}$. The axial duration exceeds $X$ by a fixed positive amount from a central interval. These are supplementary checks, not receipt results or a claim that all other rays are classified.
* Both $-2$ walls: on the stated positive axial plane, $b\le-1$ precludes return by timelike curves. The Killing generator has nonaffinity $b_x=2xp<0$, finite future affine end and divergent $4p\exp(-2b_xt)$ after rescaling. For the sine tail at $x=\ell\sqrt\pi$, $b_x>0$ and $-4p$ give a past singular end; the larger sphere $\sigma=5\pi/2$ allows the described timelike return because $|b|<1$ there and the axial legs can use $dx/dt=b+1/2$. This excludes regular $C^2$ **geodesic** continuation, not every spacetime extension. Global inextendibility of these incomplete examples is unchecked, not a premise. No inference from global hyperbolicity to completeness.

## Analytical extensions and error tests

**S05c (.4) — resolved for the requested distinction, not a full sign map.** A literal square adds $c\gamma s^2 A^2/2$ to the weighted difference, preserving the sign for $c\gamma\ge0$. With $\tau=0$ a positive interior maximum of $|b|^{3/4}|p|$ forces $A=0$ and $K=3P^2$. For negative ratios subtracting $32(bp^3)'$ or $40(bp^3)'$ from $A^2$ leaves respectively $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. Endpoint pinning gives negative somewhere for $r_\gamma\le-1/12$, positive somewhere for $r_\gamma\ge-4/75$. For the counterexample the quartic perturbation shifts $4\mathcal F'$ by $-768(3/11)^3$ at the unique zero of $A$, leaving $K_{\rm base}=-2735573760/214358881$. Uniform $C^3$ closeness preserves the zero locally; the tail cubic divided by $s^2$ is $-768s+1376+64/3-320/s<0$ for $s\ge2$. **P05f.2a repaired**: only on the remaining compact set does $A^2$ have a positive minimum; at infinity it decays. No inference to general nonconformal matter.

**S05c.1 — checked.** On the final nonzero component the $\mu p/b$ weight derivative on $\mathcal F$ cancels the $bpA'$ term. The mixed coefficient is $96r_\gamma-4\tau\mu(6+8\nu)-3J_\mu=0$; the remaining coefficients are exactly (6). Left endpoint exists by the nonzero tail and closed zero set; continuity through $j$ there and decay through $j$ at infinity kill the weighted flux. For negative $\tau$, $\mu=1/8$ gives $B_\mu=-9\tau/16>0$ and $C_\mu>0$ in the gap. For positive $\tau$ eliminate $C_\mu$. At the double zero a one-sign $K$ pins the flux; $8bT'=bA'-12pT$ and $bP'=2pT$ give the claimed matrix without dividing by $p$. The integrating factor tends to an invertible matrix and the vector tends to zero, forcing the impossible constant profile. At $\mu=5/4$, $B_\mu+9C_\mu/16=3$ gives the extra sufficient two-sign strip. No tail-uniqueness conjecture is needed.

**S05c.2 / R15P1.1 — checked, §4.3.** Weights of absolute sum four and the alternating polynomial give exactly $|c|s^2|K|/8$ after unconstrained affine optimization only. $W$ has units length squared. For compact $C^4$ joins all required boundary jets vanish and $\int_0^1s^{-2}d\xi=1/(s_1s_2)$ gives (7), not a measured extremum. $\int\bar T=-\int\bar P\le-1$ gives $16/3$ at zero ratio and $64/75$ at $-4/75$ by the shifted square, hence slope 84; the negative region retains $4r_\gamma\int\bar P^2$. The $-2$ example gives $64|c|/(3\ell^4)$. At first terminal hit $|Y''|=\eta$ one has $|\bar A|\ge3\eta$, $Y\ge1/2$; two integrations yield $\int|\bar K|\ge3|\tau|\eta-(12+169|r_\gamma|)\eta^2\ge2|\tau|\eta$. At zero box ratio integrating $(|Y|^{7/4})'$ gives $|Y'|\ge4\max|Y|/7$ at the weighted maximum. These are separate non-sharp estimates, not uniform derivative/remainder bounds on all shapes.

### Separate audit of log 20261228T090002Z, not part of the reviewed manuscript

* **P05g.2 — inequality passes. R15v4P6 (log wording only):** use *supremum*, not necessarily “maximum”, under arbitrary affine additions. For example subtract the continuous maximum of the unadjusted three values via $m$, then add a sufficiently large constant minus a positive deficit equal to $\xi$ for $\xi>0$ and 1 at zero. All samples can be positive with supremum unattained. For $f=1+5\xi$, integration by parts gives $-\int f(\bar T+z\bar P)=5/2+(1-z)\int f\bar P$, $\int f\bar P\ge5/\log6$, $\int f^2=43/3$. Apply Cauchy–Schwarz, not a weighted box integral. The endpoint constants and interpolation check; the improved $-2$ factor is $41.6594641$ (rounded).
* **P05g.3 — passes.** Put $X_T=\int\bar T^2$, $X_P=\int\bar P^2$. The cross integral is $-X_P/3$, so $X_T-X_P/9=\int(\bar T+\bar P/3)^2>0$. The short falling-velocity strip gives bounded $X_P$ and $X_T$ growing at least as $1/\epsilon$. In the power construction the left strip contributes $O(1)$ to both because each squared integrand is $O(\epsilon^{-1})$; the central logarithms have coefficients $9/256,81/256$. Convex interpolation preserves monotonicity and endpoints with $X_T>0$. Thus the ratio fills $(0,9)$ and the signed integral divided by $X_T$ is $16/3+64r_\gamma+4r_\gamma X_P/X_T$. The claimed endpoint inclusions, zero at ratio 5 for $-4/63$, and interior sign flexibility follow independently of $\tau$. This is **not** pointwise cancellation or a family with common derivative control. See [17].
* **P05g.4 — passes with a qualification.** Using $\langle v^{2i}\rangle=1/(2i+1)$ gives the first three fourth-Legendre moments $0,0,8/315$ and squared norm $1/9$. Cauchy–Schwarz gives $8/105$ in place of $1/8$ for the RMS bound. **R15v4P7 (minor, log only):** equality by affine subtraction is for the original quadratic or when no other orthogonal remainder survives. Adding e.g. a sixth Legendre polynomial preserves the bound and moment, not equality after affine subtraction. For general $L^2$ additions samples need not even be defined canonically. No detector interpretation.

## Specific historical requests, comparison and release gates

* **R15b — addressed in §5.4** with published citation and arXiv numbering caveat. Under the constant-speed change [1,5], $vf_i=b_i$ and $v(vff_{Xi}+f_{ti})=bb_{xi}$. In [5] the negative mixed Hessian and transverse difference squares contribute $-3s(s-u)q^2$ to $3C^2/16$, not another quadratic term. The $h=0$ projection is close to that algebra. The nontrivial distinction is the arbitrary constant box flux and compact estimates. [6,7] are different comparisons. No priority established by the targeted literature search; journal equation equivalence unchecked.
* **R15c — addressed in A.1.** [8–10] already supply precedents. [11]'s block excludes the noncircular neighborhood: the coefficient from $\mathcal T^\flat\wedge Z^\flat\wedge d\mathcal T^\flat$ is $2\varrho^3(1+b^2)p$ in the draft order, violating [12] arbitrarily near a changing point. Not a refutation of the block result.
* **R15d — addressed, §5.4.** [14] includes the freely falling test through (24), unlike the singular stationary components alone. [13,15] use other assumptions; no sampling inequality, horizon instability or two-dimensional reduction underlies (5).
* **R15e — addressed, A.2. R15M1 — resolved for interference comparison. R15P2 — resolved, no absolute normalization imported.** [16] gives $\mathcal K_{00}=\omega/(2V)$ for the massless mode. With $\epsilon=a/\sqrt2$, summing both conjugate bilinears and both diagonal terms gives $2\mathcal K_{00}\mathcal M$, while the printed last line gives $\mathcal K_{00}\mathcal M$. Signs agree. This flat vacuum subtraction is not the improved curved conformal source.
* **S05d (.5, .7) — addressed.** A.1 keeps the equatorial MVT bound and axial mixed eigenproblem distinct; A.2 does not tie a mode to the wall. No root modification. The alternate groupings in 035 are covered above as well as the original 003 letters.
* **R15M2 / S10e — partial, R15v4P8 (minor notation).** The numbering and main key are improved, but $D_0$ is both the natural specialization of $D_\gamma$ at zero and a shift bound in §5.2. Rename derivative bounds, e.g. $H_i^{\rm sp}$, and include $K,\mathcal F,r_\gamma,\tau,d,\mathcal R_i$ in the single key. **R15v4P9 (minor terminology):** §5.4 “mixed time-space entry before raising” is the covariant frame entry $G_{01}=2p$, not $G^0{}_1=-2p$; say “off-diagonal covariant frame entry”.
* **R7 / R9 / S10a,c:** keep separate from FRW/ANEC syntheses. This is conditional mathematical physics, not a demonstrated replay pipeline. S10.1–10: joint regime, distinct scope, numerical dictionary and actual hypotheses checked above; synthesis map not applicable; notation, replay and review gates remain. **S11a,b** including historical cosmology, frame and reduction-of-order subitems are not invoked and not cleared here. **S12a:** this is only the physics half; require a distinct same-byte correctness report with independent calculation. **S12b:** source and chronology checks above, replay open. **S12c / R8:** retain all adverse versions, resolve the minor points, and obtain human QFT-on-curved-spacetime review. No submission approval.

## Primary texts opened

Numbers follow the draft. I used equation text, not abstracts. Some PDF text extraction loses box glyphs or fractions; HTML equations used where indicated.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013), (6)–(8): moving center, tanh shape and laboratory line element. Constant velocity is the specialization here.
2. [Duff](https://arxiv.org/pdf/hep-th/9308075), (21)–(25), (30)–(31) and following Dirac count; [HTML](https://arxiv.org/html/hep-th/9308075v1) (21) fixes the displayed $+2\Box R/3$ inside the Weyl bracket. His $H$ is an extra gauge invariant.
3. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051), (3.1)–(3.2), (3.4)–(3.6b) and paragraph on local subtraction; [HTML §III](https://arxiv.org/html/gr-qc/0604051v1#S3) checks $E-2\Box R/3$, $b''$ and the gauge sum. State-independent trace terms are not the whole stress.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187), (1)–(3), (6), (9)–(15); [HTML](https://arxiv.org/html/hep-th/0307187v1) Weyl variation and $+12\alpha\square R$. Different box prescriptions, notably for a vector, need not change Weyl/Euler counts.
5. [Rodal, GRG 55, 134](https://doi.org/10.1007/s10714-023-03182-9), [Crossref](https://api.crossref.org/works/10.1007/s10714-023-03182-9) publication 2023-11-18. Springer article and PDF returned 503, journal text **unchecked**. [arXiv HTML v1](https://arxiv.org/html/2512.20738v1#S6), (3), (9)–(12), (16), (19)–(23); [PDF Appendix A](https://arxiv.org/pdf/2512.20738v1) (A1)–(A5) layout partly garbled, derivative comparison via HTML. $G=-R$, $r_1=J-R^2/4$ without another quarter, $I=C^2$ in his notation; tanh not compact-ended.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693), §4 (15) and discussion after (18): constant-speed invariant plots, not evidence of general meridian equality or a box-flux test. Display extraction poor; no coefficient imported.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706), (3)–(9): varying the Weyl action gives $T=4\alpha_g W$ as a **tensor** equation; not an anomaly trace.
8. [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083), (11)–(12), (A11)–(A14): relabel travel axis $z$, use $vf'/r=2p$, restore $\kappa$ for stress.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079), §§7.1 (7.1)–(7.6) and following NEC argument, 7.4 (7.30)–(7.34) and return to flat asymptotics. Localization is not needed for the axial algebra here.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1), §4.2, Fig. 6 caption and “Axis of motion cut” referencing 6a,c: type IV for the example; not a proof for $p=0$ plateaus.
11. [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551), §3.5 (3.40)–(3.41), (3.50)–(3.53): circular blocks before the on-axis diagonal conclusion.
12. [Babichev–Mazza](https://arxiv.org/html/2505.08880v3#S2.E1), (1a),(1b): two neighborhood Frobenius tests; failure of the first suffices.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026), before (18), (22)–(23), (25)–(29): short sampling, approximately flat regime, piecewise wall estimate, not an exact angular identity.
14. [Hiscock](https://arxiv.org/pdf/gr-qc/9707024), (17)–(24): stationary asymptotically empty two-dimensional state and regular-frame divergence.
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141), §IV B (82)–(83) and next paragraph: finite leading horizon behavior but growing white-horizon term in a dynamical reduced model.
16. [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008), (2.11)–(2.16), [HTML (18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18) for both lines of the displayed expectation.
17. [Tao–Winkler](https://math.uni-paderborn.de/fileadmin/mathematik/ag-partielle-differentialgleichungen/Publikationen/Winkler/2021/tao_winkler_JFA_final.pdf#page=34), §7.1 Lemma 7.1 (7.1) and proof: positive Neumann functions, exponent two gives nine. Extraction garbles the exclusion at one; denominator $(\lambda-1)^2$ in the proof. The polynomial integration by parts above needs no division by the profile and covers zeros.

## Attached independent calculation

Executed as original isolated JavaScript in Bun 1.4.5; reproduce with `bun -` and the block on stdin. No project imports. First block: coordinate first-kind connection and metric second derivatives, inverse-metric contractions, no assumed meridian curvature list. Rational unit profile, $X=(0,x,y,z)$, equal transverse coordinates, axial tangent only used on-axis. Rows: $R,C^2,E_4$ at $u=0,1/2,1$ on $s=1$; differences in those invariants then scalar signal and quarter at $10^6\ell_P$; affine Ricci at $x=0,1,3,8$; log P05g.2 constants. Second block: chain-rule compact wall samples at $5/4$, $L=-2$, smooth then polynomial; columns $b,\ell^2p,\ell^4 q,\ell^4\delta_s D/c$. Both use $h=\gamma=0$. Floating roundoff around zero is **not** a nonzero angular Einstein or Euler signal.

```js
{
const N=[0,1,2,3], sum=f=>N.reduce((a,i)=>a+f(i),0);
const mat=f=>N.map(i=>N.map(j=>f(i,j)));
function point(X){
  const s=sum(i=>X[i]**2), d=1+s, b=s/d;
  const H=[[-1,-b,0,0],[-b,1-b*b,0,0],[0,0,1,0],[0,0,0,1]];
  const db=i=>2*X[i]/d**2;
  const ddb=(i,j)=>2*Number(i===j&&i>0)/d**2-8*X[i]*X[j]/d**3;
  const dg=(a,b1,i,j)=>{
    const v=j===undefined?db(i):ddb(i,j);
    return a+b1===1?-v:a+b1?0:2*b*v+(j===undefined?0:2*db(i)*db(j));
  };
  const L=(a,i,j)=>(dg(a,j,i)+dg(a,i,j)-dg(i,j,a))/2;
  const prod=(i,j,k,l)=>sum(a=>sum(m=>H[a][m]*L(a,i,j)*L(m,k,l)));
  const R=(i,j,k,l)=>(dg(i,l,j,k)+dg(j,k,i,l)-dg(i,k,j,l)-dg(j,l,i,k))/2
    +prod(i,l,j,k)-prod(i,k,j,l);
  const A=mat((j,l)=>sum(i=>sum(k=>H[i][k]*R(i,j,k,l))));
  const S=sum(i=>sum(j=>H[i][j]*A[i][j]));
  const J=sum(i=>sum(j=>sum(k=>sum(l=>A[i][j]*A[k][l]*H[i][k]*H[j][l]))));
  const t=[]; for(let i of N)for(let j of N)for(let k of N)for(let l of N)t.push(R(i,j,k,l));
  let v=t;for(let h of [1,4,16,64])v=v.map((_,a)=>{const i=Math.floor(a/h)%4;return sum(m=>H[i][m]*v[a+(m-i)*h])});
  const I=t.reduce((r,q,i)=>r+q*v[i],0);
  const U=[d,-1,0,0];return [S,I-2*J+S*S/3,I-4*J+S*S,sum(i=>sum(j=>U[i]*U[j]*A[i][j]))];
}
const samples=[0,.5,1].map(u=>point([0,Math.sqrt(u),Math.sqrt((1-u)/2),Math.sqrt((1-u)/2)]));
const delta=i=>samples[0][i]+samples[2][i]-2*samples[1][i];
const c=1/(240*Math.PI), g=(delta(1)-delta(2)/3)*c/1e24;
const B=z=>3/43*(2.5+5*(1-z)/Math.log(6))**2;
const out=a=>console.log(a.map(x=>x.toPrecision(9)).join(' '));
for(let i=0;i<3;i++)out(samples[i].slice(0,3));
out([delta(0),delta(1),delta(2),g,g/4]);
out([0,1,3,8].map(x=>point([0,x,0,0])[3]));
out([B(0),48*B(1/3)/25,64*B(0)/3]);
}
{
const y=1/(1+Math.exp(8/3)), a=16+16/9, ap=-128+128/27;
const pairs=[[-2*y,-2*y*(1-y)*a,-2*y*(1-y)*(ap+(1-2*y)*a*a)],
[-2*(126-420/4+540/16-315/64+70/256)/1024,-1260*(3/16)**4,-2520*(3/16)**3]];
for(const [b,p,q] of pairs) console.log([b,p,q,(8/3)*1.25**2*(b*q)**2].map(x=>x.toPrecision(8)).join(' '));
}
```

Observed output:

```text
0.625000000 -0.916666667 -1.00000000
0.312500000 -0.479166667 0.00000000
0.00000000 0.00000000 1.00000000
2.22044605e-16 0.0416666667 -4.44089210e-16 5.52621330e-29 1.38155333e-29
-4.00000000 -4.00000000 -4.00000000 -4.00000000
1.95278738 2.54683298 41.6594641
-0.12993834 -2.1599352 -18.433814 23.905278
-0.097854614 -1.5573120 -16.611328 11.009310
```
