<!-- review: correctness 4f92fd7a24681c11d1372c840645d3e197cbf2cb02bb972674ff86e7fb395c96 -->
# P05 / R15 · v6 · adversarial correctness review

## Abstract

**Agent review, not peer review. Accept the scoped mathematics; hold submission.** I hashed [the draft](radial-trace-obstruction.md) independently: **`4f92fd7a24681c11d1372c840645d3e197cbf2cb02bb972674ff86e7fb395c96`**. For the four-dimensional stationary constant-speed comoving metric with flat slices, unit lapse and one axial shift depending on squared radius, I get the claimed coefficient-dependent sign, not a pointwise sign law. A literal trace square can destroy that sign but not restore exact cancellation. For one conformal scalar, zero net box coefficient and rational length $10^6\ell_P$, I get $5.526213\times10^{-29}\ell_P^{-2}$ at $s=\ell^2$, with the three global frame tests below $0.002$. This is a small exact discrepancy, not an EFT error estimate or a matter solution. The averaging correction and new samples pass. No new mathematical revision request. The existing companion-label, provenance, clean replay and human review requirements remain.

## 1. Evidence and scope of verification

I used the [six-draft register](../../logs/002-six-draft-review.md), [original letters](../../logs/003-review-requests.md), [numbering](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md), [consolidation](../../logs/035-manuscript-reconciliation-after-consolidation.md), [v4](../../logs/20261228T090002Z.md) and [v5 closeout](../../logs/20261229T000002Z.md) (SHA-256 prefixes respectively `4003a69e8c58 f7b883ed0645 ce2380317a57 6640b1ca94fb 0dd45012865c 372a3b8069e0`). I use 003's R15a–e; 035's a–d refer instead to S05a–d. The [initial](radial-trace-obstruction.review.md), [correctness](radial-trace-obstruction.review2.md) and [physics](radial-trace-obstruction.review3.md) reports address v1 (`34a5e61b 1e9829f1 cdfdfd54`); [4](radial-trace-obstruction.review4.md) and [5](radial-trace-obstruction.review5.md) address v4 (`6def04e3 1095e30b`). [6](radial-trace-obstruction.review6.md) `7906796078cd59d4362ac6eab9365db955cd6550c3b6196a46a783bab8c51b59` and [7](radial-trace-obstruction.review7.md) `0555120addd19f5cadd86785542a3ba1cc4528e2d7526f119a9c5a3af0296fa7` held v5. No approval transfers.

Anonymous [path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md) and my HTTP 200 raw-byte results (2026 UTC):

| v | Date and time | Revision | SHA-256 |
|---|---|---|---|
| 1 | 12-12 05:42:53 | [09bb91e9](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/radial-trace-obstruction.md) | `8156af88ce9a9f5b93d3adea8cd3639cef8414f34d375d12591050b3c8e31f70` |
| 2 | 12-12 19:14:16 | [fdf8f323](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/radial-trace-obstruction.md) | `a7debb7506570ec62ea2d5fb8543364fc46f3b28670dc8849a2607adcbc9b7c9` |
| 3 | 12-12 21:11:06 | [916d338a](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/papers/radial-trace-obstruction.md) | `176cf8248485ba3cd9295c6e110041c930b5f237d3c2d9a2112afbeb9eae9f5e` |
| 4 | 12-28 09:23:30 | [a7c6805a](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/a7c6805a4599e13e2076851c7cbc0c1b7e5ecae9/research/papers/radial-trace-obstruction.md) | `8ef1579d79e3b5890cca06d5c494c53d818c7f47559e1c7c4f54c3284c314a60` |
| 5 | 12-29 00:18:35 | [b9f894f9](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/b9f894f97f498e77a79000a5f2fc3dac81610b85/research/papers/radial-trace-obstruction.md) | `25c607d4403cc2dd9bf9ef413dad1d0b027c77eef951e66a3e0358b1fa6faf95` |

V2 was intermediate; v3 contains the companion. V5 is now publicly matched; v6 is the local candidate, not an entry in the history I received.

**R1 / S05a.6 / S05.6 / S10.4 / S12b — public inputs yes, clean replay no.** I fetched all nine files of the [pinned export](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace) anonymously (200). The seven inputs match [SHA256SUMS](../proofs/alcubierre-mode-trace/SHA256SUMS) and the [receipt](../proofs/alcubierre-mode-trace/receipts.json) map. [Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` and [Main](../proofs/alcubierre-mode-trace/src/Main.lean) `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` also match the [first public backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/alcubierre-mode-trace). Statement, proof and receipt paths first appear together Dec 12 09:11:40, after v1, not a public statement precommitment.

* Dec 11 partial 144–145 → refuted strategy 146 → proof 147 at 23:42:16 is **reported** by report 3, not authenticated by the export. Receipt `5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa` records plain 114, 23:42:25–23:43:40, accepted/0, `nanoda` and `lean-default`, sidecar matched. [Config](../proofs/alcubierre-mode-trace/comparator.json): Challenge → Main, only `WarpSource.subvacuum_and_source_obstruction`, Nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Statements imports Mathlib. No paranoid or fresh run here.
* Lean `leanprover/lean4:v4.35.0`; [lock](../proofs/alcubierre-mode-trace/lake-manifest.json) `e2f11607c6aaec3fd2e36db5a39a6681a0f8636ea2d4216827f36730c91e41ad`: Mathlib resolved, Lake request and recorded export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; `inputRev` is `v4.35.0`. Inherited resolved prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. Retain the [manifest warning](../proofs.md). Actual historical cache, attempt logs and checker environment are internal-only, not replayable from this export. Obtain independent clean comparison on unchanged files, recording actual resolved packages, checker versions, warning and output; do not update the manifest.
* Identical first 73 lines. `Wall` requires two-sided derivatives through zero, nonzero finite tail, decay only through $j$. `riemSq` and `ricSq` include negative odd-time squares; `scalar`, `boxR` (including $8uA'$), `residual` agree with (2)–(4) and §1. `density` is geometrized, `restPossible` just a real block test with nonzero time component, `mode` a scalar despite comments. Challenge 75–88 ends in `sorry` by design. Main 260–277 has the matching quantifiers and proof: mode neighborhoods at the same phase and positive integral; existence of a **unit** 0/$-2$ plateau wall; for every wall, every unequal pair of endpoint values on a positive interval supplies a shared interior density/block radius; separately a scalar drop and then the coefficient-dependent sign. Main 76–122 pins flux and drops the scalar; its subsequent smooth transition, primitive, slope argument and polynomial obstruction do not formalize spacetime tensors, §4, §5 or mode physics.

**S05a / S05.1 / R15v4C1 / R15v4P3 — derivation supplied, artifact labels still open.** [Companion](../alcubierre/verify_p05_invariants.py) matches public v3, `ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f`. Source inspection only: from root `python3 research/alcubierre/verify_p05_invariants.py` requires enabled assertions and the two Lean files. Lines 171–479 differentiate *before* taking the meridian, transform all slots, contract and compare divergence, Einstein block and projection. The wedge at 484–507 is polynomial; 480–482 and 509–515 are floating samples, not a mode integral. Lines 520–628 clear the weight denominator and test identities and a bump jet, not last-zero, uniqueness or tail logic. Lines 631–736 test alternation, polynomial integrals, constant arithmetic and two floating probes, not optimality or asymptotics. 739–752 compare digests, not proofs. §6 correctly limits the claims. Header 2–23, “macroscopic” at 480 and “EXACT” at 760 still need correction by the artifact owner; disabled assertions can leave misleading pass messages.

## 2. Notation and reduction

| Symbol | Meaning here |
|---|---|
| $s,u,w,z_*,\sigma$ | Squared radius, squared axial distance, $s-u$, $u/s$, $s/\ell^2$ |
| $b,L,p,q,j,k$ | Shift, tail, four successive $s$ derivatives |
| $P,T,F,U,A,\mathcal F$ | $p^2,bq,bp+2u(T+P),4bp+2sP,8T+6P,b^2A'$ |
| $R,I,J,C^2,E_4,B$ | Scalar curvature, Riemann and Ricci squares, Weyl square, Euler scalar, $\Box R$ |
| $D,D_\gamma,\delta_s$ | Prescribed residual with affine $m+nu$, addition of literal $\gamma R^2$, sample sum at $z_*=0,1$ minus twice the midpoint |
| $c,e,h,\gamma;r_\gamma,\tau,K$ | Area coefficients of $C^2,E_4,B,R^2$; $\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)$ |
| $W,\xi,Y,\mathcal E$ | Squared-radius width, unit coordinate, $b/L$, supremum of absolute sample residual; bars use $Y$ jets |
| $G_{ab},G_N,\kappa,\ell_P$ | Einstein tensor, Newton constant, $8\pi G_N$, $\sqrt{\hbar G_N}$ |
| $N_s,N_D,N_v,\alpha$ | Conformal scalar, Dirac, Maxwell counts and matter-action square coefficient |
| $\ell,d,\mathcal R_i$ | Wall scale, maximum Planck/coefficient length, global frame component supremum of $\nabla^i\mathrm{Riem}$ |
| $E,\lambda,l$ | Positive Killing energy on the selected null line, affine parameter, affine tangent |
| $F_*,A_*,X,\beta$ | Separate log test: inverse shift gap, integrated derivative, axial distance cutoff, power exponent |

**R15a / S05b / S05b.2 / S05.2.** The attachment starts from the orthonormal duals $dt,dx-b\,dt,dy,dz$ and builds the full connection from the bracket, not a borrowed list of curvature components. For transverse $a,d'$ I get
$$
R_{0101}=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4,\quad R_{010a}=-bb_{xa}/2-b_xb_a,\quad R_{0a0d'}=-3b_a b_{d'}/4,
$$
$$
R_{0i1a}=b_{ia}/2,\qquad R_{1a1d'}=-b_a b_{d'}/4.
$$
Here $b_{zz}=2p$ on the meridian, not zero. In an orthonormal bivector sum off-diagonal entries count eight times, with minus sign for odd time count; the Ricci sum counts each off-diagonal twice. This gives (2)–(3), including $E_4=16P+32pqw$ and
$$
3C^2/16=F^2-2FPw+4P^2w^2+3uw(T+2P)^2-3swq^2.
$$
The frame Hessian trace gives $B=\Delta R-\partial_x(b^2\partial_xR)$: the $e_0e_0$ term and connection each contribute $-bb_xR_x$ to the first-order term. With $R=U+uA$, $\Delta=4s\partial_{ss}+8u\partial_{su}+4u\partial_{uu}+6\partial_s+2\partial_u$, which reproduces (4). Thus
$$
[u^2]\,(I,J,C^2,E_4,B)=(32T^2+32TP+12P^2,24T^2+32TP+12P^2,16T^2/3,0,-4\mathcal F').
$$
At unit rational equator $s=1$, $R=5/8,I=-45/64,J=11/64$, so $C^2=-11/12$ despite the positive top coefficient.

The weights annihilate *any* affine data at each sphere, sending $u^2$ to $s^2/2$. If $A\ge0$ throughout, $(bp)'=A/8+P/4\ge P/4$; continuity and zero endpoint limits force $bp$ constant and then $p=0$, contradicting the center and tail by the mean value theorem. Thus $T<0$ somewhere. Failure of (1) everywhere forces $(ch\mathcal F)'\ge4c^2T^2/3$. Again endpoint pinning contradicts strictness. This needs neither continuous $k$ nor integration of it. The sign sphere comes **after** the coefficients; no fixed-sphere reversal. At 1, $A=-5/8,\mathcal F'=9/32$, giving $-25/48,-29/48$ for $h=1,c=1,-1$, and zero when $h=2c/27$ despite the drop. Flat regions defeat strictness on every sphere. Freeing a quadratic coefficient permits complete polynomial fitting; at $c=e=h=0$ just $m=-U,n=-A$ suffice. Even $L\ne0$ cannot simply be dropped (zero wall).

## 3. Beyond receipt 114

**S05c / S05.4 / R15v4C2.** For $r_\gamma\ge0$ the old witness works. Subtracting $32(bp^3)'$ or $40(bp^3)'$ from $A^2$ leaves $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. These fluxes also vanish at both ends. Nonzero slope forces a negative witness at and below $-1/12$; $T<-3P/4$ somewhere forces a positive one at and above $-4/75$. For $\tau=0$, the positive interior maximum of $|b|^{3/4}|p|$ exists by both limiting zeros and nonconstant $b^2$. There $(b^3p^4)'=b^2p^3 A/2=0$, so $K=3P^2>0$ for **every** ratio.

**S05c.1.** On the component after the last zero (closed zero set bounded by the tail), $\omega=|b|^\mu$ obeys $\omega'/\omega=\mu p/b$ even for negative shift. With $\nu=1+\mu$, removing the weighted derivative of (6) leaves coefficients
$$
16/3+64r_\gamma-32\tau\mu,\quad 96r_\gamma-4\tau\mu(6+8\nu)-3J_\mu,\quad 36r_\gamma-24\tau\mu\nu-\nu J_\mu
$$
on $T^2,TP,P^2$ respectively: $C_\mu,0,B_\mu$. The $bpA'$ terms cancel. The limiting fluxes vanish by finite jets through $j$ at the left and their decay at the right; $p$ cannot vanish identically there. In the gap $\tau<0,\mu=1/8$ yields $B_\mu=-9\tau/16>0,C_\mu>0$. For $\tau>0$ set $C_\mu=0$ as stated; at $r_\gamma=-4/63$ this gives $\mu=5/(126\tau)$ and $B_\mu=8(5\mu-1)(2\mu+11)/189$, confirming all three signs. If both vanish, a weak sign would pin the flux to zero: $bA'=\mu pA+J_\mu p^3/(4\tau)$. Then $8bT'=bA'-12pT$, $bP'=2pT$ give the displayed matrix without dividing by a turning slope. The integrating matrix $\exp(-M_\mu\log|b|)$ has finite invertible limit; the transformed constant vector tends to zero. This forces $P\equiv0$, impossible. For $\mu=5/4$, $B_\mu+9C_\mu/16=3$ and moving $-C_\mu\omega bp^3/2$ into the flux completes the square about $T=-3P/4$. The additional two-sign region includes equality and is sufficient only.

**Counterexample.** The shrinking quartic bump is uniformly $O(\epsilon^{4-i})$ through jet $i\le3$, preserving strict decrease of $A$ on the chosen interval and its unique zero. At $3/8$ the jet change $-24$ lowers $4\mathcal F'$ by $768(3/11)^3$. I get $36(8/11)^8-768(3/11)^3<0$. The tail numerator divided by $s^2$ is $-768s+1376+64/3-320/s<0$ for $s\ge2$. The minimum of $A^2$ is used **only** on the remaining compact set; a global minimum argument would fail. At zero the jet convention gives $K_{\rm base}=0$, $A^2=36$, without dividing by zero. The fixed ratio kills positive witnesses, not noncancellation.

**S05c.2 / R15P1.1.** Norm four of the sample functional and alternation of $8z_*^2-8z_*+1$ prove the exact minimax $|c|s^2|K|/8$ even over all angles. The $C^4$ joins kill endpoint fluxes, $K=L^4\bar K/W^4$, and integrating $s^{-2}$ over unit width gives $1/(s_1s_2)$, proving (7) without integrating arbitrary affine offsets. Since $\int\bar T=-\int\bar P\le-1$, the two lower endpoints give $16/3$ and $(48/25)(2/3)^2=64/75$, slope 84; the negative side retains $4r_\gamma\int\bar P^2\le4r_\gamma$. The $-2$ wall floor $64|c|/(3\ell^4)$ for nonnegative ratio is not a measured peak. Without a terminal hit displacement is at most $\eta/2$; through the hit $Y^{-2}\le4$, $|\bar A|\le13\eta$, at it $|\bar A|\ge3\eta$. The two zero-data integrations give $\int|\bar K|\ge3|\tau|\eta-(12+169|r_\gamma|)\eta^2\ge2|\tau|\eta$. For zero box, integrating $(|Y|^{7/4})'$ to a maximum of $|Y|$ implies $|Y'|\ge4\max|Y|/7$ at the weighted slope maximum; use $s_1^2$, not $s_1s_2$. Overshoot does not break it.

**R15v4C3 / R15v4P6; R15v4C4 / R15v4P7 — log qualifications stand.** A large offset minus the largest base sample minus a positive deficit tending to zero but reset at the endpoint gives an unattained supremum. An added $\cos\theta$ is orthogonal to the fourth Legendre mode but leaves squared norm $1/3$ after even adjustments. Neither objection invalidates §4.3.

## 4. Physical prescription, scales and global tests

**R2 / R15P1 / R15v4P4 / S05.3 / S05.8 / S10b / S10.6.** With signature $-+++$, positive $G_N$ and light speed one, negate the Einstein trace: $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. For the stipulated admissible state on a smooth background, no external gauge term and affine extra trace including the constant, the geometric obstruction applies. From [2–4], $\kappa\hbar/(4\pi)^2=\ell_P^2/(2\pi)$, so the gravitational prescription has
$$
(c,e,h)/\ell_P^2=\frac1{2\pi}\left(\frac{N_s+6N_D+12N_v}{120},-\frac{N_s+11N_D+62N_v}{360},d_B\right).
$$
Here $d_B$ is the box coefficient in anomaly units; the Mottola–Vaulin matter combination is $\kappa(b''-2b'/3)$ with $\hbar$ restored. One real massless scalar at coupling $1/6$ minimizes the nonempty ordinary count: $c/\ell_P^2=1/(240\pi)$, $e=-c/3$. No variable Newton factor, minimum speed or positive mathematical floor for nonzero net $|c|$. The inverse-metric minus stress variation gives $-12\alpha R\Box\psi$ after cancellation of homogeneous volume and curvature changes under $\delta g=2\psi g$. Thus $\Delta h=-12\kappa\alpha$ for the matter action, opposite [4]'s covariant-metric minus variation. Starting with [2]'s displayed $2c/3$, $\alpha=\hbar/[2160(4\pi)^2]$ removes $\ell_P^2/(360\pi)$ for one scalar. Net zero presumes no other box term. Compensated reallocation at fixed theory changes no observable; a literal trace square is different.

**R3 analogue / S10.1 / S10.7.** I tested $d^2\mathcal R_0,d\mathcal R_1/\mathcal R_0,d^2\mathcal R_2/\mathcal R_0$ with $d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|},\sqrt{|\gamma|})$. The component families above cost at most one Hessian times $H_0^{\rm sp}$ and four gradient products. Product differentiation gives the 9 and 10,9 coefficients; four then five connection slots each cost four terms and one must also differentiate the frame multiplier. Dilation gives powers $\ell^{-2-i}$ and $K\sim\ell^{-8}$ at fixed shape and ratios.

* Rational caps $(1,2,10,72,696)$ follow by inverse differentiation (fourth order $384+288+24$). Ordinary caps $26,252,3036$ give frame caps $26,1084,59124$; $R_{0313}$ at zero gives $\ell^2\mathcal R_0\ge1$. Both scalar box choices have $d=\ell_P$; the tests at $10^6\ell_P$ are at most $2.6\times10^{-11},0.001084,6\times10^{-8}$. At $\sigma=1$, $b=1/2,\ell^2p=1/4$, $\ell^4\delta_sD/c=1/24,-1/3$ for $h=0,2c/3$ respectively; project before rounding. The former forces one magnitude at least $1.3815\times10^{-29}\ell_P^{-2}$. Only at zero box and square does the stated AM–GM argument maximize the **difference magnitude**, not the residual. At 2, $\ell^8\mathcal F'=-320/6561$ and $512/19683+5120/19683=5632/19683>0$ for the latter choice.
* Compact $L=-2$: midpoint $b=-1,\ell^2p=-4,-315/64$, $q=0$. Smooth axial $\ell^2R=208$, $\ell^2R_{0101}=-104$, equatorial $\ell^2G_{00}=-24$. Both zero-box, zero-square differences vanish there. At $5/4$ I get $23.90527782,11.00930975$ in units $c/\ell^4$ (samples only). The switch circle gives $\Re(1/\zeta)\ge2/(3\xi)$ and the denominator is at least $e^{-2}$; $e^2(1+2\sum_{a=0}^{i-1}32^a)\le32^i$ closes the induction. Polynomial expansion gives the same loose caps. Fourth spatial chain sum $172<256$ suffices. With $M_*=8192$, upper coefficients $6M_*^2,118M_*^3,3010M_*^4$ and common floor 104 give simultaneous tests below $4.1\times10^{-28},6.3\times10^{-7},1.4\times10^{-19}$ at $10^{18}d$. Fixed subunit rescalings use their own nonzero slope floor. Polynomial joins are $C^4$, not a smooth QFT background.
* Each fixed sufficiently small bump has bounded spatial derivatives through four and unchanged center and tail, hence passes for sufficiently large dilation even with its fixed negative ratio. The sine and chirped controls fail at every finite scale: axial spatial scalar derivatives lead with $16\sqrt{s}\cos s$ and $128\pi^3s\sin(\pi s^2)$ at unit scale. For the chirp $k=16\pi^4\sqrt{s}\cos(\pi s^2)+O(s^{-1/2})$ despite third-jet decay. No inference about arbitrarily boosted observers, local ratios through a flat join, or omitted terms.

**R5 / S10d.** On every nontrivial full example an unequal positive interval gives $p\ne0$ somewhere. At that axis $G(e_0\pm e_1,e_0\pm e_1)=\pm4p$; $\Lambda g$ drops out. WEC and SEC imply NEC by limits and DEC implies WEC. Rows concern separate tensors when defined; “fails” means somewhere.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G/\kappa$ or $(G+\Lambda g)/\kappa$ | fails | fails | fails | fails |
| Trace-only $T^Q$ | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ | unknown | unknown | unknown | unknown |
| Independent affine-trace $T^{\rm add}$ | unknown | unknown | unknown | unknown |

$G-\kappa T^Q$ is a geometrized **residual**, not realized matter. Residual NEC on a violating direction requires $\kappa T^Q_{ll}\le G_{ll}<0$ there, not a tensor norm estimate. No simultaneous solution or state follows.

**R4, R6 analogues / R15v4P5.** Bounded causal coordinate speeds and temporal $t$ give Cauchy slices in the full chart. A finite time cut extends. A flat restriction can solve the zero-addition trace locally but extends to a wall that cannot. Even two distinct angular values can be fitted by the two free affine functions at each positive radius. These observations do not imply affine completeness.

* The conserved energy/norm identity bounds spatial speed by a constant times $1+\sqrt{s}$ when $(1-b^2)^{-1}=O(1+s)$ and $|b|<1$. Rational, fixed small bump, chirp and subunit compact transitions qualify (chirp loss at most $\pi^2/32$ up to $1/2$, then $2/(3/2)^{7/2}<1/2$). Thus positions, velocities and then time velocity remain bounded on finite affine intervals; the ODE continues all geodesics. A proper open image in a connected same-dimensional regular extension would admit a short geodesic exiting in a convex neighborhood, impossible. This is stronger than chart coverage.
* **R15v5P1 resolved.** The rotation-fixed axis is totally geodesic. For increasing subunit shift, $dx/dt>b(s)-1\ge b(x^2)-1$ makes the stated time-plus-integral strictly increase on timelike curves but constant on the left null line. The small bump retains monotonicity by the slope margin; reflect for decreasing subunit transitions. With $x=-E\lambda$, $l=E(e_0-e_1)/(1-b)$, $R_{ll}=-4E^2p/(1-b)^2$. At unit rational tail this is $-4E^2/\ell^2$: integral $-8a_\lambda E^2/\ell^2$ diverges negatively, **mean finite** at every half-length. Compact bump corrections are bounded in the integral, hence vanish in the limiting mean. Positive affine rescaling by a factor multiplies energy and fixed-segment integral by its inverse, mean by its inverse square. Stress units divide by $\kappa$. No separate stress average, reverse-ray achronality or chirp achronality inferred.
* At both compact $-2$ null orbits on the specified positive axis the Killing nonaffinity $b_x<0$ makes $e^{b_xt}dt$ future integrable. The plane $b\le-1$ forces strictly negative timelike crossing velocity, excluding return. For the sine orbit at $\sigma=\pi$, $b_x>0$ gives past incompleteness; axial motion at $b+1/2$ and a slow connecting arc at $5\pi/2$ with $b=1-2/(5\pi)$ give a timelike return. Affine contractions proportional to $4p e^{-2b_xt}$ and $-4p e^{-2b_xt}$ respectively diverge: no regular $C^2$ continuation of **these geodesics**, not proof of global inextendibility.

## 5. Primary texts and minor dispositions

Numbers match the draft. I opened the equations below, not just abstracts. These are limited comparisons, not priority findings.

* [1](https://arxiv.org/pdf/gr-qc/0009013) (6)–(8): with $x=X_{\rm lab}-vt$, $b=v(f-1)$. [2](https://arxiv.org/html/hep-th/9308075v1#S3.E21) (21)–(25), (30)–(31) and count sentence: Weyl plus $2\Box R/3$, negative Euler weight, Dirac not Weyl fermions. [3](https://arxiv.org/pdf/gr-qc/0604051) (3.4)–(3.6b) separates optional gauge terms. [4](https://arxiv.org/pdf/hep-th/0307187) (6),(9)–(10),(12)–(15), checked also in [HTML](https://arxiv.org/html/hep-th/0307187v1#S2.E17) (17)–(18): minus **covariant** variation and $+12\alpha$.
* **R15b resolved, including former access gap.** [5, published journal](https://link.springer.com/article/10.1007/s10714-023-03182-9) GRG 55, 134, 18 Nov 2023, (3),(9)–(12),(16),(18), Appendix A (A1)–(A5) directly. His $G,r_1,I=-R,J-R^2/4,C^2$, respectively (no factor 1/4 multiplying $r_1$). [Preprint HTML](https://arxiv.org/html/2512.20738v1#S6) (19)–(23), [PDF](https://arxiv.org/pdf/2512.20738v1) A numbering. At constant velocity $vf_i=b_i$, $f_{ti}=-vf_{X_{\rm lab}i}$, $v(vff_{X_{\rm lab}i}+f_{ti})=bb_{xi}$. The final negative groups in (A5) reduce to $-(4wq)^2-16uwq^2=-16swq^2$ on the meridian. My polynomial test also compares the **full grouped (A3)–(A5)** there. The tanh example lacks exact compact plateaus. Zero-box projection follows readily; the general endpoint flux and compact bounds are distinct. [6](https://arxiv.org/pdf/2010.13693) §4 (15) and plot discussion treats fixed-speed invariants; [7](https://arxiv.org/pdf/1208.3706) (3)–(9) varies a Weyl action for a Bach equation, not this trace.
* **R15c / R15v4P9 / S05d / S05.5 / S05.7 resolved.** [8](https://arxiv.org/pdf/gr-qc/0406083) (11)–(12),(A11)–(A14), relabel $z$ and use $vf'/\sqrt s=2p$: $G_{00}=-wp^2$, axial covariant $G_{01}=2p$, mixed $G^0{}_1=-2p$. At the mean-value point the equatorial density is minus squared radius times squared slope; the axial longitudinal eigenvalues are $\pm2ip$ with real transverse block. No timelike eigenvector, since $2p[(v^0)^2+(v^1)^2]=0$. [9](https://arxiv.org/pdf/2105.03079) §7.1 after (7.6), §7.4 (7.30)–(7.34) and following localization argument distinguish the special NEC violation from a broader falloff argument. [10](https://arxiv.org/pdf/2512.18008v1) §4.2 Fig. 6a,c and “Axis of motion cut” is profile-specific. [11](https://arxiv.org/pdf/2102.13551) §3.5 (3.40)–(3.41),(3.50)–(3.53) starts with circular blocks. For [12](https://arxiv.org/html/2505.08880v3#S2.E1) (1a)–(1b), the first wedge in Appendix A.1 order has coefficient $\varrho^2[-(b^2-1)+2b^2]b_\varrho=2\varrho^3(1+b^2)p$, nonzero arbitrarily near changing axial points. Axis vanishing does not suffice.
* **R15d resolved.** [13](https://arxiv.org/pdf/gr-qc/9702026) (20)–(23),(25)–(29) uses short sampling and approximate wall energy. [14](https://arxiv.org/pdf/gr-qc/9707024) (17)–(24) imposes a stationary asymptotically empty two-dimensional state; (23)–(24) check the freely falling divergence beyond singular coordinates (21)–(22). [15](https://arxiv.org/pdf/0904.0141) IV B (82)–(83) and following discussion distinguishes growing white-horizon stress in a dynamical reduced model. None proves this projection.
* **R15e / R15M1 / R15P2 resolved for signs.** [16](https://arxiv.org/pdf/gr-qc/9304008) (2.11)–(2.16), [HTML](https://arxiv.org/html/gr-qc/9304008v1#S2.E18) (17)–(18): the intermediate numerator is $K_{00}^{\rm KF}\epsilon(4\epsilon-2\sqrt2\cos2\theta_{\rm KF})$. At $\epsilon=a/\sqrt2$, $2\theta_{\rm KF}=\vartheta-\varphi$, the resulting expression is twice the displayed final line. Both positive prefactors give the same signs. At the same phase the mode numerators $a^2\mp a$ have opposite signs for $0<a<1$; continuity and full-period cosine cancellation give the neighborhoods and positive integral $2\pi a^2/(1+a^2/2)$. No absolute normalization or curved source follows.
* **R15M2 / R15v4C5 / R15v4P8 / S10e / S10.8 / S08e analogue:** key, phase, flux, hierarchy and numbered sources separated. **R15v5E1 fixed**, lines 363,365 parenthesize the spatial caps before squaring. **R15v5C1 fixed in source**, 376–382 use an indented double-dollar display with both list paragraphs retained in my local Bun Markdown parse. This parser leaves dollars literal and collapses the TeX row escape, so this checks list structure only, **not** final math typesetting; inspect the target rendering before release. No candidate upload.
* **R7 / S10a / S10.2:** retain separately from FRW. **R9 / S10c / S10.3 / S10.10:** conditional mathematical physics, not propulsion or a demonstrated replay pipeline. **S10.9 / S11a, a.1, b, b.1, b.2:** historical cosmology, frame and reduced-order comparisons are not inputs, unchecked here. No sibling clearance. **S12a / S10.5:** this is the correctness half only; require a separate same-byte physics report with its own calculation. **R8 / S12c:** obtain the underlying six-draft review for provenance and require a human QFT-on-curved-spacetime specialist on state, prescription, scale and omitted terms plus independent clean replay before submission.

## 6. Separate log-only test — not a manuscript condition

In unit lengths write $F_*=(1-b)^{-1}$, $A_*(X)=\int_0^X F_*'(x^2)\,dx$ for increasing smooth $0\le b<1$. On the complete axial line the symmetric geometric integral to $X=E a_\lambda$ is $-8E A_*(X)$, mean $-4E^2 A_*(X)/X$. Put $f=F_*-F_*(0)$. Integration by parts gives
$$
f(X^2)=2XA_*(X)-2\int_0^X A_*(x)\,dx,\qquad
A_*(X)=\frac{f(X^2)}{2X}+\frac14\int_0^{X^2} f(s)s^{-3/2}\,ds.
$$
The origin term vanishes by smoothness. If $A_*(X)=aX+o(X)$ the first identity gives $f(X^2)=aX^2+o(X^2)$. Conversely $f(s)=as+o(s)$ gives $aX/2+o(X)$ from each term of the second identity (split at a fixed large cutoff). Thus the finite-limit equivalence holds, including zero, without taking a derivative of an asymptotic equivalence.

Since $f\ge0$, bounded $A_*$ implies integrability of $f(s)s^{-3/2}$; conversely its tail from $S$ dominates $2f(S)/\sqrt S$ by monotonicity, so the boundary term vanishes. Replacing $f$ by $F_*-1$ works on a tail; **on the full half-line it requires $b(0)=0$**, as in the draft. Otherwise e.g. $F_*=2+\tfrac12(1-e^{-s})$ has finite $A_*(\infty)$ but a divergent proposed integral at zero.

For $F_*=(1+s)^\beta$, $\beta>0$ (the log's exponent $d$), the integrand in $A_*$ is asymptotic to $\beta x^{2\beta-2}$. Finite integral iff $\beta<1/2$; $A_*\sim\tfrac12\log X$ at equality and $A_*\sim\beta X^{2\beta-1}/(2\beta-1)$ above. Thus $A_*/X$ tends to zero below 1, equals one at 1, diverges above. The growth test in §5.3 is sufficient, not necessary: even above 1, the conserved identity bounds $\dot x$, hence $x$ on finite affine intervals. With longitudinal momentum $P_x=\dot x-b\dot t$, Euler–Lagrange gives $\dot P_x=-2xp\dot t P_x$. Since $p/(1-b^2)=\beta/[(1+s)(1+b)]$ and $(1-b^2)\dot t=E_{\rm geo}-b\dot x$, the coefficient stays bounded; so do $P_x$ and $\dot t=E_{\rm geo}-bP_x$. The norm bounds both transverse velocities, giving ODE continuation for this family. This is a hand argument, not receipt 114.

## 7. Original self-contained calculation and observed output

Save as `check.js` and run `bun check.js` (or `node check.js`). I ran this body in isolated JavaScript eval, Bun 1.5.0, no imports or supplied code. Stationary radial chain rule, orthonormal signature $-+++$, independent jets, $z=0$ only **after** differentiation. Code-local `S,C3,E,B` are scalar curvature, three times Weyl square, Euler and box. `top` keeps degree four in coordinates with the sign of $y^2=s-u$. The journal tests compare grouped expressions, not the paper's plotted data. Integer polynomial algebra and BigInt integral and bump fractions are exact; decimal samples are floating point. This is **not a Lean certificate**.

```js
// Node or Bun. Integer polynomials, sorted variable strings. No input.
const check=v=>{if(!v) throw Error('mismatch')};
function put(f,m,v){v+=(f.get(m)||0);check(Number.isSafeInteger(v));
  if(v)f.set(m,v);else f.delete(m);return f}
const pol=t=>t instanceof Map?t:put(new Map,typeof t=='string'?t:'',typeof t=='string'?1:t);
function add(...ts){const r=new Map;for(const t of ts)for(const [m,v] of pol(t))put(r,m,v);return r}
function mul(...ts){return ts.map(pol).reduce((f,g)=>{const r=new Map;
  for(const [m,v] of f)for(const [n,w] of g)put(r,[...m+n].sort().join(''),v*w);return r})}
const neg=f=>mul(-1,f),sq=f=>mul(f,f),eq=(f,g)=>check(!add(f,neg(g)).size);
const ids=[0,1,2,3],sg=[-1,1,1,1],sum=f=>add(...ids.map(f));
function part(f,v){const r=new Map;for(const [m,c] of pol(f))for(let i=0;i<m.length;i++)
  if(m[i]==v)put(r,m.slice(0,i)+m.slice(i+1),c);return r}
const ds=f=>add(...[...'bpqj'].map((v,i)=>mul('pqjk'[i],part(f,v))));
const D=(i,f)=>i?add(part(f,' xyz'[i]),mul(2,' xyz'[i],ds(f))):mul('b',D(1,f));
// Half the structure coefficients, then Koszul: G(a,i,j) = (nabla_i e_j)^a
const H=(i,j,a)=>a!=1||!i&&!j?0:!i?mul(-1,' xyz'[j],'p'):!j?mul(' xyz'[i],'p'):0;
const G=(a,i,j)=>add(H(i,j,a),mul(-sg[i]*sg[a],H(j,a,i)),mul(sg[j]*sg[a],H(a,i,j)));
const curl=(a,b,i,j)=>add(D(i,G(a,j,b)),sum(k=>mul(G(a,i,k),G(k,j,b))));
const R=(a,b,i,j)=>mul(sg[a],add(curl(a,b,i,j),neg(curl(a,b,j,i)),sum(k=>mul(-2,H(i,j,k),G(a,k,b)))));
const ric=(b,j)=>sum(a=>mul(sg[a],R(a,b,a,j))),S=sum(i=>mul(sg[i],ric(i,i)));
const I=sum(a=>sum(b=>sum(i=>sum(j=>mul(sg[a]*sg[b]*sg[i]*sg[j],sq(R(a,b,i,j)))))));
const J=sum(a=>sum(b=>mul(sg[a]*sg[b],sq(ric(a,b)))));
const C3=add(mul(3,I),mul(-6,J),sq(S)),E=add(I,mul(-4,J),sq(S));
const B=sum(i=>mul(sg[i],add(D(i,D(i,S)),sum(k=>mul(-1,G(k,i,i),D(k,S))))));
const w=add('yy','zz'),s=add('xx',w),A=add(mul(8,'bq'),mul(6,'pp'));
eq(S,add(mul(4,'bp'),mul(2,s,'pp'),mul('xx',A)));
eq(add(mul(2,ric(0,0)),S),mul(-2,w,'pp'));
eq(B,add(D(1,mul(add(1,neg('bb')),D(1,S))),D(2,D(2,S)),D(3,D(3,S))));
const mer=f=>new Map([...f].filter(([m])=>!m.includes('z')));
const axial=f=>new Map([...mer(f)].filter(([m])=>!m.includes('y')));
eq(axial(ric(0,1)),mul(2,'p'));eq(axial(add(ric(0,0),ric(1,1))),0);
const X=D(1,'b'),Y=D(2,'b'),U=mul('b',D(1,X)),V=D(1,Y),W=mul('b',V);
const L=add(sq(X),U),M=D(2,Y),N=mer(D(3,D(3,'b')));
// Published Rodal A3-A5 grouped on z=0 after constant-speed substitution
eq(mer(mul(2,S)),add(sq(Y),mul(4,L)));
eq(mer(add(mul(16,J),mul(-4,sq(S)))),add(mul(11,sq(sq(Y))),mul(16,sq(L)),
  mul(8,sq(W)),mul(-8,sq(V)),mul(32,X,Y,W),mul(8,sq(Y),add(mul(3,sq(X)),neg(U))),mul(-8,sq(add(M,N)))));
eq(mer(C3),add(mul(4,sq(sq(Y))),mul(4,sq(L)),mul(4,sq(Y),add(mul(2,sq(X)),neg(U))),
  mul(12,X,Y,W),mul(3,sq(W)),mul(-3,sq(add(N,neg(M)))),mul(-3,sq(V))));
function top(f){const r=new Map;for(const [m,v] of mer(f)){
  const n=m.replace(/[xy]/g,''),a=m.split('x').length-1,d=m.length-n.length;
  check(d<=4&&!(a%2||d%2));if(d==4)put(r,n,a==2?-v:v)}return r}
eq(top(C3),mul(16,sq('bq')));eq(top(E),0);eq(top(B),mul(-4,ds(mul('bb',ds(A)))));
console.log('frame, density, box, A3-A5, projections OK');
// Exact degree-32 integrals via products of coefficients, common factorial denominator
const g=(a,b)=>b?g(b,a%b):a,fac=n=>n?BigInt(n)*fac(n-1):1n;
function frac(a,b){let h=g(a<0n?-a:a,b);return String(a/h)+'/'+String(b/h)}
const y=[0,0,0,0,0,126,-420,540,-315,70],der=f=>f.slice(1).map((v,i)=>v*(i+1));
const p=der(y),q=der(p),t=[],a=[];
for(let i=0;i<=16;i++) {t[i]=y.reduce((v,z,n)=>v+z*(q[i-n]||0),0);
  a[i]=8*t[i]+6*p.reduce((v,z,n)=>v+z*(p[i-n]||0),0)}
const den=fac(33),integral=f=>f.reduce((v,z,i)=>v+f.reduce((w,u,j)=>w+BigInt(z)*BigInt(u)*(den/BigInt(i+j+1)),0n),0n);
const it=integral(t),ia=integral(a);
console.log(frac(it,den),frac(ia,den),frac(400n*it-4n*ia,75n*den));
// Unit-length samples, not bounds. Smooth switch = logistic(logit).
const evalAt=(f,x)=>f.reduceRight((v,z)=>v*x+z,0),u=1/4,v=1-u;
const r=1/(1+Math.exp(1/u-1/v)),r2=r*(1-r)*((1-2*r)*(u**-2+v**-2)**2-2/u**3+2/v**3);
for(const [z,d] of [[r,r2],[evalAt(y,u),evalAt(q,u)]])
  console.log('compact',((8/3)*(1+u)**2*(4*z*d)**2).toFixed(8));
for(const h of [1,2]){const l=1+h,b=h/l,p0=1/l**2,q0=-2/l**3,j=6/l**4,k=-24/l**5;
  let fp=2*b*p0*(8*b*j+20*p0*q0)+b*b*(8*b*k+28*p0*j+20*q0*q0);
  console.log('rational',h,...[0,2/3].map(z=>(h*h*(8*(b*q0)**2/3-2*z*fp)).toFixed(10)))}
console.log('bump',frac(36n*8n**8n-768n*27n*11n**5n,11n**8n));
console.log('Planck',(1/(5760*Math.PI*1e24)).toExponential(6));
```

Observed:

```text
frame, density, box, A3-A5, projections OK
1030323504/73465381 68274476256/73465381 2726107776/108037325
compact 23.90527782
compact 11.00930975
rational 1 0.0416666667 -0.3333333333
rational 2 0.0260122949 0.2861352436
bump -2735573760/214358881
Planck 5.526213e-29
```
