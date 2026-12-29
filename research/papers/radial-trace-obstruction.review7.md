# R15 / P05 · v5 · independent physical-relevance review
<!-- review: physics 25c607d4403cc2dd9bf9ef413dad1d0b027c77eef951e66a3e0358b1fa6faf95 -->

## Abstract

**Agent verdict: support the conditional exact-trace result; minor clarification; HOLD submission.** Not peer review. I reviewed [v5](radial-trace-obstruction.md), SHA-256 `25c607d4403cc2dd9bf9ef413dad1d0b027c77eef951e66a3e0358b1fa6faf95`. The exclusion concerns a four-dimensional stationary comoving, constant-velocity, one-axis radial shift with unit lapse, flat slices, the stated endpoints, nonzero constant Weyl coefficient and affine additional trace. It survives simultaneous small curvature and slow variation in the specified **global frame** tests. For one conformal scalar, the rational wall at $10^6\ell_P$ gives bounds $2.6\times10^{-11},0.001084,6\times10^{-8}$ and a three-angle difference at $s=\ell^2$ of $5.5262\times10^{-29}\ell_P^{-2}$ for net $h=0$, versus $-4.4210\times10^{-28}\ell_P^{-2}$ for $h=2c/3$. Neither signal is an EFT accuracy estimate. No full source, residual energy condition, general warp exclusion or practical application follows. Distinguish the divergent affine **integral** from a normalized mean (§4 below). Companion labeling, source access, provenance, independent clean replay and human curved-spacetime QFT review remain open.

## 1. Evidence and what was checked

I compared the full candidate with the previous public text, including its abstract, table, center convention, subtraction, derivative estimates, axial and global claims, references and verification account. These are my anonymous HTTP 200 raw-file SHA-256 results, in [public path order](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md) (UTC, 2026):

| Revision and commit | Manuscript SHA-256 |
|---|---|
| Dec 12 05:42:53 · `09bb91e90f4167d3df0c4f1a0dae35d97789fbaa` | `8156af88ce9a9f5b93d3adea8cd3639cef8414f34d375d12591050b3c8e31f70` |
| Dec 12 19:14:16 · `fdf8f323260ff7f56a8db2a3943a09c16c9a701b` | `a7debb7506570ec62ea2d5fb8543364fc46f3b28670dc8849a2607adcbc9b7c9` |
| Dec 12 21:11:06 · `916d338af871b5fbca4c10f6d86eb62cfdfdc0dd` | `176cf8248485ba3cd9295c6e110041c930b5f237d3c2d9a2112afbeb9eae9f5e` |
| Dec 28 09:23:30 · [a7c6805a4599e13e2076851c7cbc0c1b7e5ecae9](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/a7c6805a4599e13e2076851c7cbc0c1b7e5ecae9/research/papers/radial-trace-obstruction.md) | `8ef1579d79e3b5890cca06d5c494c53d818c7f47559e1c7c4f54c3284c314a60` |

Public `main` returned v4, not v5. The candidate is the local digest above. No older verdict transfers. My local evidence hashes (SHA-256):

| Evidence | Digest |
|---|---|
| [Initial](radial-trace-obstruction.review.md) · v1 | `34a5e61b386fcbe2eb9c4e36649cfbb6bdbb8d9efc0213832823fec25b7a3de0` |
| [Correctness](radial-trace-obstruction.review2.md) · v1 | `1e9829f15df0e332bd1ec4bac133d009f9f0fe672d12a8b3b026f312b03523d7` |
| [Physics](radial-trace-obstruction.review3.md) · v1 | `cdfdfd5415ea3f12a58ad438c6847d68048bb673c632290bf6e1c26a18a75079` |
| [Correctness](radial-trace-obstruction.review4.md) · v4, hold | `6def04e3ff93e373c4d68fec53ad31adcc76848e9a7edcfcac5fa5b83a5ba41b` |
| [Physics](radial-trace-obstruction.review5.md) · v4, hold | `1095e30b638c9b07276fbf997f35b91e35666dee8485c255abde6d8fa3efa1cb` |
| [002](../../logs/002-six-draft-review.md) | `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b` |
| [003](../../logs/003-review-requests.md) | `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc` |
| [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) | `ce2380317a57c201df470f95fb52ac2f6273f4bb3732961063e18d9e6f067540` |
| [Dec 28 log](../../logs/20261228T090002Z.md) · includes later qualifications | `0dd45012865c51ca7dccd6c7596125380cc2fe93866721fffe0b80d4cc55b7fe` |

I use 003 letters and 011 numbers. The alternative 035 labels a–d correspond to S05a–d; e covers the regularity, source and minor checks below. The crosswalk is local evidence, not independent authentication of the original external review.

**R1 / S05a.6 (S05.6) / S12b / S10.4 — partial, replay open.** I fetched all nine artifacts under the [pinned export](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) (Dec 12 16:11:10) without credentials; HTTP 200 and matching local hashes for all nine. The seven input hashes match both the receipt map and `SHA256SUMS`. Both source files also matched at [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace), Dec 12 09:11:40, first public path entry for both and the receipt. Not separate public precommitment and solution.

* [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd`; [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab`. Identical first 73 lines and target types (75–88 versus 260–273 before the proof). `Wall` takes two-sided derivatives including zero, decay only through the third jet; `scalar`, `riemSq`, `ricSq`, `boxR`, `residual` agree with (2)–(4) and the three-point law, including both time-sign terms and $8uA'$. `density` is geometrized; `restPossible` tests only the real block with nonzero time entry. `mode` is a function, not a Fock-space derivation despite comments. Main 76–122 uses monotonicity and scalar drop, 132–162 constructs the unit plateaus, 165–190 proves the two signs near the same phase and positive integral (not its value as a conclusion), 192–210 treats each changing interval, 214–277 proves and assembles the coefficient-dependent sign. `sorry` ends the specification, not the proof. No tensor bridge, state, literal square, scale, error bound or global geometry in the target.
* `Statements` imports Mathlib. Toolchain `leanprover/lean4:v4.35.0`. [Lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607c6aaec3fd2e36db5a39a6681a0f8636ea2d4216827f36730c91e41ad`: resolved Mathlib, Lake request and recorded export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; `inputRev` tag `v4.35.0`, not that request string. Inherited resolved pins (prefixes): plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. [Comparator](../proofs/alcubierre-mode-trace/comparator.json) `8f5293266ff4ec0b2971d1a87aa2be3531596fc8579689ecf6230ef80ca22bbc`: Challenge → Main, only `WarpSource.subvacuum_and_source_obstruction`, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext` allowed.
* Reported internal sequence Dec 11: partial 144–145 → strategy refuted 146 → proof 147 at 23:42:16. [Receipt](../proofs/alcubierre-mode-trace/receipts.json) `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa`: plain 114 at 23:42:25–23:43:40, accepted/0, reported `nanoda`, `lean-default`, sidecar matched. Historical attempt record, raw builds, cache and package/checker environment are internal-only, not replayable from these files. Keep the stale-manifest warning. The [guide](../proofs.md) is not an independent clean replay or paranoid check. No proof job here.

**S05a / S05.1 / R15v4C1, P3 — derivation supplied, artifact wording still open.** The [companion](../alcubierre/verify_p05_invariants.py) `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f` matches public v3. Source inspection only: `python3 research/alcubierre/verify_p05_invariants.py` from root with assertions enabled and both exported files. Lines 171–413 use full coordinate differentiation, lower and transform four slots, retain transverse Hessians, contract with time signs and compute the divergence-form box before the meridian restriction. The exact algebra at 540ff does not prove endpoint arguments. Phase and scale substitutions around 480–516 and oscillatory probes at 699ff are floating; three alternation values do not prove minimax. V5 §6 correctly narrows the claims and calls the length microscopic. The script itself still advertises “macroscopic”, mode integration and all-exact coverage. Correct its header, comments and final message, then rebind any new hash. No evidence code executed; my calculation follows below.

## 2. Projection, physical prescription and scales

| Symbol | Meaning in this report |
|---|---|
| $s,u,z_*,\sigma$ | Squared radius, squared axial coordinate, $u/s$, $s/\ell^2$ |
| $b,L,p,q,j,k$ | Shift, limiting shift and first through fourth derivatives in $s$ |
| $P,T,A,\mathcal F$ | $p^2,bq,8T+6P,b^2A'$ |
| $D,D_\gamma,\delta_s$ | Trace residual, its literal-square augmentation, values at $z_*=0,1$ minus twice that at $1/2$ |
| $c,e,h,\gamma$ | Geometrized coefficients of $C^2,E_4,\Box R,R^2$ respectively |
| $r_\gamma,\tau,K$ | $\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)$ for $s>0$ |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N$, $\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,\alpha$ | Real scalar, four-component Dirac, Maxwell counts; finite matter-action square coefficient |
| $\ell,d,\mathcal R_i$ | Profile length, largest Planck/coefficient length, global frame component supremum of $\nabla^i\mathrm{Riem}$ |
| $W,\xi,Y$ | Squared-radius transition width, unit transition coordinate and normalized shift; bars denote its jet expressions |
| $l,E,\lambda$ | Affine null tangent, its Killing energy and affine parameter |

**R15a / S05b.2 (S05.2) — passes.** At fixed $s$, the squared-degree terms in Riemann and Ricci contractions are respectively $32T^2+32TP+12P^2$ and $24T^2+32TP+12P^2$; $(8T+6P)^2$ completes the Weyl combination to $16T^2/3$ and Euler to zero. Stationarity and unit determinant magnitude give $\Box R=\Delta R-\partial_x(b^2\partial_xR)$, so the only quadratic contribution is $-4\mathcal F'$. Hence $[z_*^2]D=2\delta_sD=s^2(16cT^2/3-4h\mathcal F')$. If $A\ge0$ then $(bp)'=A/8+P/4\ge P/4$ with both endpoint values zero, impossible. Thus $T\ne0$ somewhere; absence of the strict signed witness would force $(ch\mathcal F)'\ge4c^2T^2/3$ with the same endpoint contradiction. No integral of irregular $k$. At rational unit radius $\delta_1D=(2c-27h)/48$, negative for both unit signs at $h=1$, zero at $h=2c/27$ despite $A=-5/8$. The new $C^2=-11/12$ equatorial example checks: $R=5/8$, Riemann square $-45/64$, Ricci square $11/64$. Neither contraction positivity nor pointwise reversal follows.

**S05b / S05.3, .8 / R2 / R15P1 / R15v4P4 / S10b, .6 — passes conditionally.** With light speed one and signature $-+++$, trace and negate the Einstein equation to get $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. For the stipulated smooth background, admissible state and gravitational trace only [2–4],

$$
(c,e,h)/\ell_P^2=\frac1{2\pi}\left(\frac{N_s+6N_D+12N_v}{120},-\frac{N_s+11N_D+62N_v}{360},d_B\right).
$$

Here $d_B$ multiplies the box in units $\hbar/(4\pi)^2$ before geometrization, including any net local contribution in those units. In [3] the matter part of $h$ is $\kappa(b''_{\rm MV}-2b'_{\rm MV}/3)$ with $\hbar$ restored. The massless scalar coupling is $1/6$; one scalar gives the ordinary nonempty minimum $c/\ell_P^2=1/(240\pi)$, $e/\ell_P^2=-1/(720\pi)$. No positive mathematical floor on nonzero net $|c|$ or speed. $G_N$ is fixed; there is no running kinetic factor with a minimum to estimate. $\kappa T$ and $D$ have units inverse area, $c,e,h,\gamma$ area. Free additional gauge invariants, masses or non-affine traces are not included.

For $+\alpha\int\sqrt{-g}R^2$ on the matter side the Weyl volume term cancels the homogeneous scalar variation, leaving $-12\alpha R\Box\psi$ for compactly supported conformal variation $2\psi g$. With minus **inverse**-metric stress variation this shifts $h$ by $-12\kappa\alpha$, not by a literal trace square. [4] uses minus **covariant**-metric variation. Starting at [2]'s displayed $2c/3$, the one-scalar $\alpha=\hbar/[2160(4\pi)^2]$ subtracts $\ell_P^2/(360\pi)$, as required. Net zero assumes no other box contribution. V5 correctly distinguishes two prescribed equations from compensated relabeling within one theory. On the rational example the alternate positive witness can even be exhibited: at $\sigma=2$, $\ell^8\mathcal F'=-320/6561$, so $\ell^4\delta_sD/c=5632/19683>0$ for $h=2c/3$. This is not an absolute prediction for observed stress.

**R3 analogue / P05b.1–4 / S10.1, .7 — passes with these norms.** Use $d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|},\sqrt{|\gamma|})$ and test $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$ together. Frame coefficients have at most one Hessian (possibly times shift) and four gradient products by §2; each connection slot adds at most four terms. Differentiating the time-direction multiplier too gives the §5.2 bounds, scaling as $\ell^{-2-i}$. Not ratios at local curvature zeros, not all boosts, not an infinite derivative expansion.

* Rational: spatial caps $1,2,10,72,696$ from repeated inverse differentiation (fourth order $384+288+24$). Central $R_{0313}=1/\ell^2$ bounds the denominator. Upper coefficients $26,1084,59124$ support the abstract limits at $d=\ell_P$. At $\sigma=1$, $b=1/2$, $\ell^2 p=1/4$. Project before rounding: subtracting raw Einstein-size terms can lose the signal. At least one magnitude is $\ge1.3815\times10^{-29}\ell_P^{-2}$ at net zero box. For this profile and $h=\gamma=0$ only, $\ell^4\delta_sD/c=32\sigma^4/[3(1+\sigma)^8]$ and $(1+\sigma)^2\ge4\sigma$ proves the **difference** optimum there (log P05g.5), not the maximum residual or curvature. The scale is tiny in absolute length despite exceeding the Planck length.
* Smooth and polynomial compact walls, $L=-2$: at midpoint $b=-1$, $\ell^2p=-4,-315/64$, $q=0$. Both axial $0101$ magnitudes in unit lengths are $2|\ell^2p|+6(\ell^2p)^2\ge104$; for the first $\ell^2R_{\rm axis}=208$, $\ell^2G_{00,\rm eq}=-24$. Both midpoint differences vanish at zero box and square, but $\ell^4\delta_sD/c$ at $5/4$ is about $23.905278,11.009310$ (samples). The Cauchy circle gives $\Re(1/\zeta)\ge2/(3\xi)$; the quotient induction uses $e^2(1+2\sum_{a=0}^{i-1}32^a)\le32^i$ for $i\ge1$. Fourth spatial chain sum $172<256$. With $M_*=8192$, upper coefficients $6M_*^2,118M_*^3,3010M_*^4$ imply simultaneous tests below $4.1\times10^{-28},6.3\times10^{-7},1.4\times10^{-19}$ at $10^{18}d$. Sufficient, not minimal. For fixed nonzero subluminal rescaling use a profile-dependent nonzero slope floor, not 104. The polynomial is only $C^4$.
* Fixed small bump: bounded four spatial derivatives, rational center and tail; dilation works, not uniformly in arbitrary sharp perturbations. In contrast the sine and chirped controls at unit scale give axial spatial scalar derivatives with leading terms $16\sqrt{s}\cos s$ and $128\pi^3s\sin(\pi s^2)$ respectively. Subsequences defeat every fixed dilation. In the chirp, four phase derivatives produce $16\pi^4\sqrt{s}\cos(\pi s^2)+O(s^{-1/2})$; unbounded $k$ is allowed. Global smallness is not a consequence of `Wall`. A local relative first derivative bound across a flat join would propagate vanishing. No controlled omitted-term bound follows from these tests.

## 3. Source and energy conditions

**R5 / S10b,d.** For $-4\Lambda+\kappa\operatorname{tr}T^{\rm add}=m(s)+n(s)u$ the scalar equation really is $D=0$; its failure forbids a full solution under those assumptions. Conversely, tuning a free angular quadratic only removes this test. It does not supply conservation, state positivity, boundary data or the missing tensor components. If a conserved $T^Q$ were independently supplied, Bianchi would conserve the residual, but would not realize it as matter.

A concrete attempted repair: for a stationary radial minimally coupled canonical scalar $\phi(s)$ with potential $V$, its four-dimensional trace is $-4(s-b^2u)(\phi')^2-4V(\phi)$ since $g^{xx}=1-b^2$. This **is affine**, even off shell. Such an addition or a finite sum cannot fix the mismatch. Its null contraction is a square, so it also cannot supply the required negative total by itself. This limited test does not exclude general sources or identify $T^Q$ with a classical scalar.

On each nontrivial full profile above a changing interval supplies $p\ne0$; at that axial radius $G(e_0\pm e_1,e_0\pm e_1)=\pm4p$. One is negative. By timelike limits WEC and SEC imply NEC, and DEC implies WEC. Failure is somewhere, not everywhere. The last three rows are separate questions when defined, not a simultaneous solution or an assertion of state existence on rough profiles.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| $T^Q$ specified only by trace | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independent affine-trace $T^{\rm add}$ | unknown | unknown | unknown | unknown |

In particular $G-\kappa T^Q$ at zero cosmological constant is a geometrized **residual tensor**. Imposing residual NEC would require $\kappa T^Q_{ll}\le G_{ll}<0$ on a violating null direction. This is a contraction comparison, not a norm bound or proof of existence. The mode and $D$ are not stress tensors.

## 4. Cuts, continuation and averaging

**R4 and R6 analogues / R15v4P5 / S10d.** The full chart is temporal with bounded coordinate speed, so finite-time endpoints have spatial limits and can continue; inextendible causal curves meet each time slice. Time cuts extend. A flat plateau solves the zero-addition trace locally but its extension to the wall fails somewhere; one angular sample can be canceled by the offset. Global hyperbolicity does not guarantee affine completeness.

* For the rational wall, fixed small bump and chirp, the conserved energy and norm identity of §5.3 gives at most linear growth of spatial speed since $(1-b^2)^{-1}=O(1+\sigma)$. The chirp drop is at most $\pi^2/32$ up to $1/2$ and $2/(3/2)^{7/2}<1/2$ thereafter. Finite affine intervals thus bound position, spatial velocity, then time velocity; the regular geodesic ODE continues. The subluminal compact cases have a uniform gap instead. All-geodesic completeness excludes a proper connected same-dimensional isometric extension of the corresponding regularity by a short geodesic exiting the open image in a normal neighborhood. This is a spacetime conclusion, not mere coverage of a coordinate patch.
* For nondecreasing subunit $b$, $dx/dt>b(s)-1\ge b(x^2)-1$ on timelike curves proves strict increase of the proposed comparison function, constant along the left-going axial null line. Monotonicity survives the small bump on its compact support. Reflect for decreasing subluminal compact walls. On the axis fixed by transverse rotations, $dx/d\lambda=-E$, $dt/d\lambda=E/(1-b)$ are the left-going null first integrals. At rational unit tail and $E=1$, $R_{ll}=-4p/(1-b)^2=-4/\ell^2$ identically, including the tails. No residual or quantum ANEC conclusion.
* **R15v5P1 · minor, §5.3 line 404.** Replace “there is no finite average” by “the unnormalized ANEC integral does not converge to a finite value.” Indeed $\int_{-a}^{a}R_{ll}\,d\lambda=-8a/\ell^2$ diverges as $a\to\infty$, but dividing by $2a$ gives the finite mean $-4/\ell^2$ for every $a$. The negative divergence itself is correct.
* Log-only P05b.5–6: scaling the rational shift by $0<\beta<1$ gives $R_{ll}=-4E^2\beta/[\ell^2(1+(1-\beta)x^2/\ell^2)^2]$. Substitution of $\sqrt{1-\beta}\,x/\ell$ gives integral $-2\pi E\beta/(\ell\sqrt{1-\beta})$. No finite critical limit. In the other direction the log's detour $y=X^{1/4}\cos(\pi x/(2X))$ has tangent norm $y'^2-2\epsilon-(1-b^2)\epsilon^2<0$ with $dt/dx=1/(1+b)+\epsilon$, $\epsilon=2y'^2+X^{-3}$ (derivatives here in $x$). Integrated excess from $\epsilon$ tends to zero; the shift excess is dominated by a multiple of $(1+x^2)^{-1}$ and tends to zero at fixed $x$. Thus $X+o(1)$ beats the axial central delay for rational, small bump and chirp. Waiting at the endpoint is timelike. This does not classify the chirp's left-going direction.
* Both $-2$ transitions: on the positive axial null orbit $b=-1$, $b_x=2xp<0$, nonaffinity $b_x$ by the Killing identity. Future affine length is finite by integrating $e^{b_xt}$, and $4p e^{-2b_xt}$ diverges. A timelike return is impossible since on the entire fixed-$x$ plane $b\le-1$. For the sine profile at $\sigma=\pi$, $b=1$, $b_x>0$, the past end is finite and the rescaled $-4p$ diverges. Here the return via $\sigma=5\pi/2$ works: $b=1-2/(5\pi)$ permits slow transverse motion, and axial $dx/dt=b+1/2>0$ is timelike. Not achronal. These divergences obstruct $C^2$ continuation **of the geodesics**, not every extension of the incomplete spacetimes. Global inextendibility there remains unproved and unnecessary.

## 5. Extensions and previous objections

**S05c / S05.4, S05c.1 / P05f–f.3.** A literal square adds $c\gamma s^2 A^2/2$ to the signed test; same-sign coefficients preserve it. For $\tau=0$, an interior positive maximum of $|b|^{3/4}|p|$ gives $A=0$, $K=3P^2>0$. Subtracting $32(bp^3)'$ or $40(bp^3)'$ from $A^2$ leaves $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. The endpoint argument gives a negative witness for $r_\gamma\le-1/12$, positive for $r_\gamma\ge-4/75$, inclusively. In the gap, differentiating the weight on the last nonzero component cancels the $bpA'$ term in (6); the mixed coefficient is $96r_\gamma-4\tau\mu(6+8\nu)-3J_\mu=0$. For $\tau<0$, $\mu=1/8$ gives $B_\mu=-9\tau/16>0$, $C_\mu>0$. For $\tau>0$ eliminate $C_\mu$; if $B_\mu=0$ also, a one-sign $K$ pins the weighted flux to zero. Then $8bT'=bA'-12pT$, $bP'=2pT$ give the printed system without dividing by $p$. Its inverse exponential has an invertible finite tail limit, forcing the zero vector, impossible. At $\mu=5/4$ the shifted square has $B_\mu+9C_\mu/16=3$, supporting the sufficient two-sign strip. No full sign map or nonconformal-matter classification.

**P05f.2a / R15v4C2 — repaired.** At zero the jet expression, not the angular quotient, gives $K_{\rm base}=0$. The quartic bump is uniformly small through three derivatives and preserves the unique simple zero of $A$. At $3/8$ its fourth-jet shift changes $4\mathcal F'$ by $-768(3/11)^3$, making $36(8/11)^8-768(3/11)^3<0$. On $s\ge2$ the tail numerator divided by $s^2$ is $-768s+1376+64/3-320/s<0$. Only the compact remainder needs $\min A^2>0$; on the tail $A^2\to0$. The counterexample defeats universal positivity, not noncancellation.

**S05c.2 / R15P1.1 / P05g–g.1.** Absolute weight sum four and the alternating quadratic give exact affine minimax $|c|s^2|K|/8$ even over all angles. Flat $C^4$ joins and $\int_0^1 s^{-2}d\xi=1/(s_1s_2)$ give (7) without integrating the arbitrary additions. With $\int\bar T=-\int\bar P\le-1$ the two endpoint lower bounds are $16/3,64/75$, interpolation slope 84; on the negative side $4r_\gamma\int\bar P^2$ remains. Thus the compact $-2$ lower bound at zero ratio is $64|c|/(3\ell^4)$. At the terminal first hit, failure to hit would give displacement at most $\eta/2$; $Y\ge1/2$ and $|\bar A|\ge3\eta$ there give $\int|\bar K|\ge3|\tau|\eta-(12+169|r_\gamma|)\eta^2\ge2|\tau|\eta$. At zero box integrate $(|Y|^{7/4})'$ to the maximum absolute shift to cover overshoot. These are necessary error sizes, not upper bounds on missing physics.

**Log-only P05g.2–4, .6 / R15v4C3, P6, C4, P7 — qualifications now present.** With $f=1+5\xi$, integrating by parts gives $-\int f(\bar T+z\bar P)=5/2+(1-z)\int f\bar P$ for offsets $z=0,1/3$, with $\int f\bar P\ge5/\log6$ and $\int f^2=43/3$. This gives the stronger factor $41.65946$ after **unweighted** flux integration. Use supremum: offsetting the maximum of each triplet by a large constant minus a deficit $\xi$ for $\xi>0$ and 1 at zero gives unattained supremum. The cross integral $\int\bar T\bar P=-\int\bar P^2/3$ gives the strict ratio $0<\int\bar P^2/\int\bar T^2<9$; see [17]. A shrinking terminal slope drop drives it to zero; a truncated $\xi^{3/4}$ gives logarithmic coefficients $81/256,9/256$ with bounded join contributions, driving it to nine. Convex interpolation of profiles yields the interior, including five for signed cancellation at $-4/63$; no pointwise cancellation or shared derivative cutoff. Fourth Legendre moments against $1,\cos^2\theta,\cos^4\theta$ are $0,0,8/315$ and squared norm $1/9$ by integrating monomials. The RMS constant is $8/105$; an extra odd mode preserves the moment but prevents affine attainment. Samples are not intrinsic to an $L^2$ class. These refinements are not v5 results or certificates.

## 6. Prior art, minor requests and release decision

* **R15b — addressed within accessible texts.** [1,5] give $vf_i=b_i$, $f_{ti}=-vf_{Xi}$ and $v(vff_{Xi}+f_{ti})=bb_{xi}$ for constant speed. Rodal's $G,r_1,I$ correspond to $-R,J-R^2/4,C^2$. In (23) the negative transverse Hessian difference and mixed Hessian squares combine on the meridian to $-16s(s-u)q^2$ in $C^2$, affine. The illustrated tanh wall does not meet the compact join assumptions. The zero-box projection is close to existing algebra; distinguish arbitrary constant box flux and error estimates. [6] concerns invariants, [7] an action equation. No priority claim. Published equation equivalence still unchecked.
* **R15c / R15v4P9 — addressed.** [8] gives the covariant frame $G_{01}=2p$ on relabeling; mixed $G^0{}_1=-2p$, now clear. [9,10] are precedents, not a plateau classification. The real axial block cannot admit a timelike eigenvector at nonzero slope. [11]'s block hypothesis fails: the wedge in A.1 has coefficient $[-2(b^2-1)+4b^2]\varrho^3p$ in the displayed order, violating [12] in every neighborhood of a changing axial point. Vanishing on the axis does not suffice.
* **R15d — addressed.** [13–15] distinguish approximate wall sampling, regular-frame divergence through Hiscock (24), and dynamical white-horizon growth. None is a four-dimensional stationary trace argument.
* **R15e / R15M1, P2 / S05d, .5, .7 — addressed.** Under $\epsilon_{\rm KF}=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$, both oscillating terms and both equal mixed terms in [16] give twice the last displayed normalization. Signs agree; the phase cosine integrates to zero. Accept interference signs only, not curved-wall stress or absolute normalization. Appendix A separates the mode from the changing-interval equatorial density and axial eigenproblem at the same squared radius. Neither fixes the sign witness.
* **R15M2 / R15v4C5, P8 / S10e, .8 / S08e analogue — addressed.** The single expanded key includes the normalized ratios, flux, derivative tests and bounds; $H_i^{\rm sp}$ no longer collides with a zero-square residual. Numbered references and distinct phase, polar and gravitational notation supplied.
* **R7 / S10a, .2:** keep separate from FRW; no cosmological hypothesis map follows. **R9 / S10c, .3, .10:** title and abstract now frame a conditional mathematical-physics theorem, not propulsion or a replay pipeline. **S11a, a.1, b, b.1, b.2 / S10.9:** historical cosmology, frame and reduction-of-order comparisons are not premises here; no clearance for those papers.
* **S12a / S10.5:** this is only the physics half. Require separate same-digest correctness assessment with its own executed calculation. **S12b / R1:** preserve ordered evidence and obtain independent isolated replay on unchanged inputs including actual package/checker revisions and warnings. **S12c / R8:** retain earlier objections, fix the integral wording and companion labels, check the journal text when available, and require human QFT-on-curved-spacetime review of prescription, state assumptions and omitted terms. No submission approval.

## 7. Primary texts opened

Numbers follow v5; [17] concerns only the log. I used equation text, including HTML for lost PDF symbols. Where extraction is poor I do not rely on numerical coefficients from it.

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013), definitions before (6), (6)–(8): moving center, tanh and laboratory line element; specialize velocity before changing coordinates.
2. [Duff](https://arxiv.org/html/hep-th/9308075v1#S3.E21), (21)–(25), (30)–(31) and following Dirac count: positive two-thirds box inside Weyl bracket, separate gauge invariant.
3. [Mottola–Vaulin](https://arxiv.org/html/gr-qc/0604051v1#S3), (3.1)–(3.2), (3.4)–(3.6b) and following local ambiguity discussion: Euler minus two-thirds box, independent local term and gauge sum, not the full stress.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/html/hep-th/0307187v1), (6), (9)–(15): covariant-metric variation and $+12\alpha\Box R$ in their convention; different local box prescriptions need not change Weyl/Euler counts.
5. [Rodal, GRG 55, 134](https://doi.org/10.1007/s10714-023-03182-9), [metadata](https://api.crossref.org/works/10.1007/s10714-023-03182-9) online 2023-11-18. DOI article and [Springer PDF](https://link.springer.com/content/pdf/10.1007/s10714-023-03182-9.pdf) returned 503; journal text and numbering unchecked. [HTML v1](https://arxiv.org/html/2512.20738v1#S6) (3), (9)–(12), (16), (19)–(23); [PDF](https://arxiv.org/pdf/2512.20738v1) Appendix A (A1)–(A5), layout partly lost; used HTML for derivative signs.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693), §4 (15) and discussion after (18): constant-speed invariant plots; no full angular identity inferred.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706), (3)–(9): Weyl-action Bach tensor, not this anomaly trace.
8. [Lobo–Visser](https://arxiv.org/html/gr-qc/0406083v1), (11)–(12), (A11)–(A14): Eulerian density and covariant frame flux, travel axis $z$, $vf'/r=2p$.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079), §7.1 (7.1)–(7.6) and NEC discussion, §7.4 (7.30)–(7.34) and return to flat asymptotics; the broader localization argument is unnecessary here.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1), §4.2 Fig. 6 and “Axis of motion cut” referring to 6a,c: example of type IV.
11. [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551), §3.5 (3.40)–(3.41) before the diagonal result (3.50)–(3.53).
12. [Babichev–Mazza](https://arxiv.org/html/2505.08880v3#S2.E1), (1a)–(1b): both neighborhood Frobenius conditions required.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026), discussion after (17), (22)–(23), (25)–(29): short sampling, locally flat approximation and wall thickness estimate.
14. [Hiscock](https://arxiv.org/pdf/gr-qc/9707024), (17)–(24): stationary asymptotically empty two-dimensional state, singular chart versus freely falling density.
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141), §IV B (82)–(83) and following paragraph: dynamical reduced-dimensional stress near black and white horizons.
16. [Kuo–Ford](https://arxiv.org/html/gr-qc/9304008v1), §II plane wave, (2.11)–(2.16): flat normal ordering, $\mathcal K_{00}=\omega/(2V_{\rm box})$, intermediate versus last line.
17. [Tao–Winkler](https://math.uni-paderborn.de/fileadmin/mathematik/ag-partielle-differentialgleichungen/Publikationen/Winkler/2021/tao_winkler_JFA_final.pdf#page=34), §7.1 Lemma 7.1 (7.1) and proof: positive profile, Neumann ends, exponent two gives nine. Extraction garbles the exception at exponent one; the proof divides by exponent minus one. The direct polynomial argument above permits zeros.

## 8. Independent calculation and observed output

I executed this self-contained JavaScript in isolated Bun 1.4.5; replay command `bun run check.js` with the block saved as `check.js`. No imports or evidence code. Unit rational wall, signature $-+++$, $E=1$ on the axis. The bracket is $[e_0,e_i]=-b_i e_1$; Koszul supplies frame coefficients, not the manuscript's component list. Spatial directional Taylor jets of the contracted curvature give the scalar box **including the transverse direction at zero coordinate**. For the first two rows: $\sigma$, differences of scalar, Weyl square, Euler and box, then projected one-scalar combination in units $c/\ell^4$ at $h=2c/3$, equatorial Weyl square and axial affine Ricci. The next rows give Planck coefficients $c,e,12\kappa\alpha$ and both physical differences, propagated upper caps (compact powers of 8192 factored out), and two compact zero-box samples. Floating checks only; signed zeros do not establish identities, nor does any of this certify Lean.

```js
// Real univariate jets, coefficients of 1, t, t^2; directions are spatial.
const I=[0,1,2,3], h=[-1,1,1,1], c=x=>[x,0,0], Z=c(0);
const add=(...a)=>a.reduce((x,y)=>x.map((v,i)=>v+y[i]),Z);
const mul=([a,b,d],[x,y,z])=>[a*x,a*y+b*x,a*z+b*y+d*x];
const sc=(x,A)=>A.map(v=>x*v), sub=(A,B)=>add(A,sc(-1,B));
const sum=f=>add(...I.map(f));
function run(pos,n){
  const X=pos.map((x,i)=>[x,+(i===n),0]);
  const [a,b,d]=add(c(1),sum(i=>mul(X[i],X[i])));
  const t=[1/a,-b/a**2,b*b/a**3-d/a**2], t2=mul(t,t), t3=mul(t2,t);
  const shift=sub(c(1),t), grad=X.map(x=>sc(2,mul(x,t2)));
  function db(i,r){
    if(!r)return grad[i];
    if(!i)return Z;
    const j=r;
    return sub(sc(2*+(i===j),t2),sc(8,mul(mul(X[i],X[j]),t3)));
  }
  // Bracket with lowered last index and its ordinary spatial derivatives.
  const L=(i,j,k,r)=>k!==1?Z:!j?db(i,r):!i?sc(-1,db(j,r)):Z;
  const G=(i,j,k,r)=>sc(h[k]/2,add(L(i,j,k,r),L(k,i,j,r),sc(-1,L(j,k,i,r))));
  const D=(i,j,m,k)=>i?G(j,m,k,i):mul(shift,G(j,m,k,1));
  const H=(i,j,m,k)=>add(D(i,j,m,k),sum(l=>mul(G(j,m,l,0),G(i,l,k,0))));
  function R(k,m,i,j){
    return sc(h[k],sub(sub(H(i,j,m,k),H(j,i,m,k)),mul(L(i,j,1,0),G(1,m,k,0))));
  }
  const ric=I.map(m=>I.map(j=>sum(i=>sc(h[i],R(i,m,i,j)))));
  const S=sum(i=>sc(h[i],ric[i][i]));
  if(n!==1)return 2*S[2];
  let A=0,B=0;
  for(const i of I)for(const j of I){
    B+=h[i]*h[j]*ric[i][j][0]**2;
    for(const k of I)for(const m of I)A+=h[i]*h[j]*h[k]*h[m]*R(i,j,k,m)[0]**2;
  }
  const v=shift[0], box=2*(1-v*v)*S[2]-2*v*grad[1][0]*S[1]+run(pos,2)+run(pos,3);
  return [S[0],A-2*B+S[0]**2/3,A-4*B+S[0]**2,box,
          (ric[0][0][0]+ric[1][1][0]-2*ric[0][1][0])/(1-v)**2];
}
const fmt=x=>x.toFixed(9);
for(const s of [1,2]){
  const [a,b,m]=[0,1,.5].map(z=>run([0,Math.sqrt(s*z),Math.sqrt(s*(1-z)),0],1));
  const d=a.slice(0,4).map((v,i)=>v+b[i]-2*m[i]);
  console.log(s,...[...d,d[1]-d[2]/3+2*d[3]/3,a[1],b[4]].map(fmt));
}
const w=1/(240*Math.PI), y=1/(2160*(4*Math.PI)**2);
console.log(...[w,-w/3,12*8*Math.PI*y,w*1e-24/24,-w*1e-24/3].map(x=>x.toExponential(7)));
function caps(a,b,c,d,e){
  const r=a*c+4*b*b, s=a*d+9*b*c, t=a*e+10*b*d+9*c*c;
  const f=a*s+16*b*r;
  return [r,f,a*(b*s+a*t+16*(c*r+b*s))+20*b*f];
}
console.log(...caps(1,2,10,72,696),...caps(2,1,1,1,1));
const x=.25, u=1/(1+Math.exp(1/x-1/(1-x))), g=x**(-2)+(1-x)**(-2);
const v=x**5*(126+x*(-420+x*(540+x*(-315+70*x))));
const r=u*(1-u)*((1-2*u)*g*g-2/x**3+2/(1-x)**3);
const t=2520*x**3*(1-x)**3*(1-2*x);
console.log(...[u*r,v*t].map(j=>(8/3*(1+x)**2*(4*j)**2).toFixed(6)));
```

Observed:

```text
1 0.000000000 0.041666667 0.000000000 -0.562500000 -0.333333333 -0.916666667 -4.000000000
2 -0.000000000 0.026012295 0.000000000 0.390184423 0.286135244 -0.328405223 -4.000000000
1.3262912e-3 -4.4209706e-4 8.8419413e-4 5.5262133e-29 -4.4209706e-28
26 1084 59124 6 118 3010
23.905278 11.009310
```
