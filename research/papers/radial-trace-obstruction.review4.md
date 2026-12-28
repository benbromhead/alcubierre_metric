# R15 · P05 — independent adversarial correctness review, round 4
<!-- review: correctness 8ef1579d79e3b5890cca06d5c494c53d818c7f47559e1c7c4f54c3284c314a60 -->

**Agent verdict: HOLD for submission.** I find no counterexample to (1), the metric reduction or the analytical noncancellation and compact bounds in §§4.2–4.3. The repaired bump proof works. This is a conditional obstruction for a **stationary, one-axis, constant-speed, unit-lapse radial shift on flat slices**, not a matter theorem. For a single conformal scalar at $\ell=10^6\ell_P$, $h=\gamma=0$, the rational-wall sample is $5.5262\times10^{-29}\ell_P^{-2}$ even though the three global frame tests are below 0.002. It is not an EFT error estimate. I flag a symbol collision, the scope of the script's checks and two qualifications to the separate log. I did not replay Lean or verify the journal version of Rodal. Require independent clean comparator replay, a distinct same-digest physics review with its own calculation and **actual human QFT-on-curved-spacetime specialist review** before submission. This is not peer review or priority adjudication.

## 1. Exact evidence and verification boundary

Reviewed [draft](radial-trace-obstruction.md) **SHA-256 8ef1579d79e3b5890cca06d5c494c53d818c7f47559e1c7c4f54c3284c314a60**, including Appendix A. I compared public raw bytes and public path history with the local evidence. Public [manuscript history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/radial-trace-obstruction.md) on 2026-12-12 UTC:

| UTC · commit | SHA-256 · draft |
|---|---|
| 05:42:53 · 09bb91e90f4167d3df0c4f1a0dae35d97789fbaa | 8156af88ce9a9f5b93d3adea8cd3639cef8414f34d375d12591050b3c8e31f70 |
| 19:14:16 · fdf8f323260ff7f56a8db2a3943a09c16c9a701b | a7debb7506570ec62ea2d5fb8543364fc46f3b28670dc8849a2607adcbc9b7c9 |
| 21:11:06 · 916d338af871b5fbca4c10f6d86eb62cfdfdc0dd | 176cf8248485ba3cd9295c6e110041c930b5f237d3c2d9a2112afbeb9eae9f5e |

Public main returned the third digest, not the candidate. Reports [1](radial-trace-obstruction.review.md), [2](radial-trace-obstruction.review2.md), [3](radial-trace-obstruction.review3.md) address only the first digest: respectively minor edits, narrow acceptance with hold, and physics hold. No verdict transfers. I used these evidence versions (SHA-256):

~~~text
review   34a5e61b386fcbe2eb9c4e36649cfbb6bdbb8d9efc0213832823fec25b7a3de0
review2  1e9829f15df0e332bd1ec4bac133d009f9f0fe672d12a8b3b026f312b03523d7
review3  cdfdfd5415ea3f12a58ad438c6847d68048bb673c632290bf6e1c26a18a75079
logs/002 4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b
logs/003 f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc
logs/011 ce2380317a57c201df470f95fb52ac2f6273f4bb3732961063e18d9e6f067540
logs/022 d0e4b23d4ea7a20fc93744c21b4d5568e88030a557e645c8cd34c5e9cfa4718b
logs/023 39f5c98aa0a9e2c8de988f62eb3999a91e6ac26db578a19b9a64040d8a781d1a
logs/029 a9dff10fb9e9268a4a045d3438ded356565ea588743b37f59f202bdb56539e97
logs/035 6640b1ca94fb99ba0b2d8c18e805c6d8f89ee853d859cdf0aa53f93945265818
logs/20261228T090002Z 14db20ad5e249a1f9799f220bacdd1c2cb222ffcab54c3be7889992af08c3680
~~~

**R1 / S05a / S12b — evidence available; replay OPEN.** I obtained HTTP 200 and byte-for-byte digest matches on all nine files of the [public export](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research/proofs/alcubierre-mode-trace). Both Lean files also match at the public backfill 8c403a4e258fbed3b7d139e198120925b7c16d23, 09:11:40 UTC Dec 12 (both path histories start there, **not** separate public challenge then public proof). Read-only project status reports intact. Removing numeric prefixes and restoring the final LF gave exactly the exported 91/280 lines. The seven inputs agree with the [receipt map](../proofs/alcubierre-mode-trace/receipts.json):

~~~text
Challenge.lean 58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd
src/Main.lean 33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab
src/Statements.lean 1015f8f4676a27ea63780b30cc916712232857097b2bdf635dc61cb949c107fb
comparator.json 8f5293266ff4ec0b2971d1a87aa2be3531596fc8579689ecf6230ef80ca22bbc
lakefile.toml 99bc24280af6036248d0d65fb06dbfdecb99ad629b2de77660f29e01aac68a83
lake-manifest.json e2f11607c6aaec3fd2e36db5a39a6681a0f8636ea2d4216827f36730c91e41ad
lean-toolchain ca5f1f601d34c49079e38d7e7041eb0f2a9c227fbc1df0f404820069a052330c
receipts.json 5e1b925a12a606b5c3a09f994dbaed3d902dfc79fbff678c06834f8e8f094daa
SHA256SUMS a075fd102c601c7399e971e8a3e7ba0673ce7e980a7b2474cc87fdd1aa1825d0
~~~

2026-12-11 UTC: creation 23:38:52 → partial 144,145 → strategy refuted 146 (not disproof) → proved 147 at 23:42:16, zero errors/sorries → **plain 114 accepted, exit 0**, reported nanoda and lean-default, finished 23:43:40. Comparator: Challenge → Main, only WarpSource.subvacuum_and_source_obstruction, Nanoda enabled; Classical.choice, Quot.sound, propext allowed, matching 147. Lean leanprover/lean4:v4.35.0, Statements imports Mathlib. Lake request, resolved Mathlib rev and recorded export HEAD agree at 56a005855ea17e0b0958f73ec801ae140b0a1679. Resolved inherited pins (prefixes, full versions in hashed manifest): plausible dfa4f38190, LeanSearchClient d6b4c7be5b, importGraph a41f0e9a4d, proofwidgets df72b022e5, aesop 4a174c490d, Qq dce0ad79c4, batteries 66e469188f, Cli c24fe6078c. The inputRev tag v4.35.0 differs from Lake's requested commit string. Receipt output warns of a stale manifest; do not silently update it. Historical checkout, cache, raw attempts and build logs are **internal-only, not replayable** from these files. [Guide](../proofs.md) does not establish a fresh replay or paranoid result.

[Challenge](../proofs/alcubierre-mode-trace/Challenge.lean) and [Main](../proofs/alcubierre-mode-trace/src/Main.lean) agree literally through line 73 and on the theorem type (75–88 vs 260–273). Challenge's sorry is the specification. Lines 10, 15–29, 33–34, 38–73 match the phase scalar, ordinary two-sided HasDerivAt chain at every nonnegative squared radius, nonzero finite tail, decay only through the third jet, two real block equations with nonzero time component, (2)–(4), density and affine-augmented residual. Main 76–122, 132–162, 165–190, 192–210, 214–257, 260–277 give the monotone flux and drop, **unit** plateau existence, phase neighborhoods and positive integral, changing-interval witness, signed test and conjunction. No full tensor, type classification, formula for the mode integral in the conclusion, physical normalization, general length parameter, literal square or compact-error theorem is certified.

**R15v4C1 (artifact wording).** The [script](../alcubierre/verify_p05_invariants.py), SHA-256 ddf014203d5d2d5cca7963863b9e0f7775b48d91db1989a11f5d6592daec0a6f, matches public 916d338a. I inspected source only. Its coordinate Christoffel construction, full derivatives before meridian restriction, four-slot transformation, signed contractions and divergence calculation are substantive. But the header and final “EXACT” message overstate scope: the phase loop compares floating substitutions, not the integral; the fourth-jet loop samples two even integers, and alternation and selected constants do not prove minimax or first-hit claims. Align those labels with §6. Assertions must be enabled. The independent calculation below takes a different route. No execution of repository code.

## 2. Metric, signs and endpoints

| Symbol | Meaning here |
|---|---|
| $s,u,w,z_*$ | Squared radius, squared axial distance, $s-u$, angular fraction $u/s$ |
| $b,p,q,j,k,L$ | Shift, four successive derivatives in $s$, limiting shift |
| $P,T,F,A,\mathcal F$ | $p^2,bq,bp+2u(T+P),8T+6P,b^2A'$ |
| $I,J,B$ | Riemann square, Ricci square, wave operator on scalar curvature |
| $c,e,h,\gamma$ | Coefficients of Weyl square, Euler, box and literal scalar square |
| $r_\gamma,\tau,K$ | $\gamma/c,h/c,2\delta_sD_\gamma/(cs^2)$ for $s>0$ |
| $W,\xi,Y$ | Squared-radius width, unit transition coordinate, normalized profile; bars mean unit derivatives and expressions |
| $X_2,X_4$ | $\int\bar T^2,\int\bar P^2$ over the unit transition |
| $\ell,d,\ell_P$ | Profile length, largest coefficient/Planck length in §5.2, Planck length |

From the metric's coframe, only $d(dx-b\,dt)=\sum b_i\,dt\wedge dx^i$ is nonzero. I used the dual brackets, solved metric compatibility and torsion via Koszul, then contracted the commutator including its bracket correction and traced the scalar Hessian in the same frame. For transverse $a,l=2,3$ I obtain
$$
R_{0101}= -bb_{xx}-b_x^2+(b_y^2+b_z^2)/4,\quad R_{010a}=-bb_{xa}/2-b_xb_a,\quad R_{0a0l}=-3b_a b_l/4,
$$
$$R_{0i1a}=b_{ia}/2,\qquad R_{1a1l}=-b_a b_l/4.$$
Thus $b_{zz}=2p$ survives at $z=0$. Two pair permutations per antisymmetric slot give weight four on diagonal bivector squares and eight off diagonal, negative with an odd time count. I find (2),(3), and the useful unprojected checks
$$
E_4=16P+32pqw,\qquad 3C^2/16=F^2-2FPw+4P^2w^2+3uw(T+2P)^2-3swq^2.
$$
The latter need not be positive. The traced Hessian gives $\Delta R-\partial_x(b^2\partial_xR)$: the two terms in $-2bb_x\partial_xR$ come from differentiating $e_0$ and subtracting the connection. With $\partial_x=2x(\partial_s+\partial_u)$ on scalars and $\Delta=4s\partial_{ss}+8u\partial_{su}+4u\partial_{uu}+6\partial_s+2\partial_u$, I recover (4), including $A''=8bk+28pj+20q^2$. Hence $[u^2] (C^2,E_4,B)=(16T^2/3,0,-4\mathcal F')$. The sample weights kill all affine additions without regularity assumptions and give $s^2/2$ on $u^2$, proving (5).

**R15a / S05b — resolved for the prescribed law.** If $A\ge0$, $(bp)'=A/8+P/4\ge0$; equal zero endpoint limits force $bp=0$, then $p=0$ inside, impossible by the center, MVT and tail. Thus $A<0$ somewhere and there $T<0$. Failure everywhere would make $(ch\mathcal F)'\ge4c^2T^2/3$, forcing that flux constant by the same endpoint argument, a contradiction even for $h=0$. Only continuity up to the center and interior differentiability of the products are used, not an integral of $k$. Opposite $c$ need not reverse a **fixed** sample: at $s=1$ the rational wall gives $A=-5/8$, $\mathcal F'=9/32$, $\delta_1D=(2c-27h)/48$; $h=1,c=\pm1$ gives $-25/48,-29/48$, and $h=2c/27$ gives zero. The witness may depend on $h/c$, not on $e,m,n$. Flat plateaus, the zero wall if allowed, $c=e=h=0$ with affine subtraction, and an unrestricted quadratic correction defeat the respective stronger readings.

**S05d — resolved.** Appendix A separates the MVT point on each unequal-endpoint interval (equatorial $-rp(r)^2$ and axial mixed block with eigenvalues $\pm2ip(r)$) from the other two existential points. A nonzero time component in the real eigenvector equations would require a zero sum of two squares. The independent mode at the common phase has numerators $a^2\mp a$ and integral $2\pi a^2/(1+a^2/2)$. Neither the phase nor the block is a quantum wall source.

## 3. Analytical extensions — not 114

**S05c — resolved as noncancellation, not a universal sign.** The increment is $r_\gamma A^2$ in $K$. For $r_\gamma\ge0$ the old witness works. Subtracting $32(bp^3)'$ or $40(bp^3)'$ from $A^2$ leaves $64T^2+4P^2$ or $100T^2-36(T+P/3)^2$. Thus at and below $-1/12$ the former yields strict negativity somewhere by $p\not\equiv0$; from $-4/75$ to zero the latter gives positivity somewhere by $T<-3P/4$ at a drop. Both additional fluxes vanish at both ends. When $\tau=0$, a positive interior maximum of $|b|^{3/4}|p|$ exists since otherwise $(b^2)'=0$. There $(b^3p^4)'=b^2p^3A/2=0$ and $K=3P^2>0$, any ratio.

**S05c.1 — checked independently.** The last zero exists by closedness, $b(0)=0$ and $L\ne0$; the last component cannot have constant shift. Even on a negative component, $\omega'/\omega=\mu p/b$ with $\omega=|b|^\mu$. Differentiating the weighted flux of (6), dividing by $\omega$ and subtracting from $K$, the $bpA'$ terms cancel. With $\nu=1+\mu$ the coefficients of $T^2,TP,P^2$ remaining are
$$
16/3+64r_\gamma-32\tau\mu,\quad96r_\gamma-4\tau\mu(6+8\nu)-3J_\mu,\quad36r_\gamma-24\tau\mu\nu-\nu J_\mu.
$$
These are $C_\mu,0,B_\mu$. The left-end flux limit follows from finite continuous jets through $j$ and positive powers of $|b|$, the right from the stated decays. No derivative at the last zero or division by $p$ is justified or needed. In the gap, $\tau<0,\mu=1/8$ gives $B_\mu=-9\tau/16>0,C_\mu>0$; $\tau>0$ permits $C_\mu=0$ with positive $\mu$. Nonzero $B_\mu$ forces its strict sign somewhere. With both zero, a weak sign forces zero flux; $8bT'=bA'-12pT$, $bP'=2pT$ then yield exactly the displayed matrix. Multiplication by $\exp(-M_\mu\log|b|)$ gives a constant vector tending to zero, impossible by invertibility. This works through arbitrary turns. At $r_\gamma=-4/63$, $\mu=5/(126\tau)$ gives the stated $+,0,-$ signs at $1/10,25/126,1$. At $\mu=5/4$, $\nu=9/4$ and $B_\mu+9C_\mu/16=3$; shifting the flux by $-C_\mu\omega bp^3/2$ gives the stated square. Thus the extra two-sign region includes its boundary but is not claimed sharp.

**Bump / P05f.2a — repair succeeds.** Each cutoff differentiation loses one power of $\epsilon$, so the perturbation is uniformly small through order three. The lone simple zero of $A$ stays fixed and unique; the $-24$ fourth-jet change contributes $-768(3/11)^3$. At $3/8$ I get $36(8/11)^8-768(3/11)^3=-2735573760/214358881$. After fixing the bump, continuity handles a neighborhood, and $-768s+1376+64/3<0$ handles $s\ge2$ after factoring $s^2$ and retaining the negative linear term. The positive lower bound on $A^2$ is used **only** on the remaining compact set. The discarded global version would fail since $A^2\sim256s^{-6}$. The chosen ratio is negative enough for strict negativity; this is not a counterexample to exclusion. **R15v4C2 (minor):** when using $[0,2]$, specify that $K_{\rm base}$ at zero uses the polynomial jet expression, not a division by $s^2$; the text already gives that expression.

**S05c.2 / R15P1.1 — checked.** For fixed sphere the norm of the discrete functional is four; alternation at $0,1/2,1$ of $8z_*^2-8z_*+1$, bounded by one on the full interval, proves the sharp $1/8$ even for $K=0$. Only two affine coefficients are optimized. The unit profile has all four derivatives zero at the joins; $L^4/W^4$ is the scaling of $K$, not $L^4/W^2$. Integrating the pointwise lower bound after division by $s^2$ gives (7) via $\int_0^1s^{-2}d\xi=1/(s_1s_2)$ without integrating the arbitrary additions. Flat fluxes drop out of the **signed** integral. From $\int\bar T=-\int\bar P\le-1$, the two endpoint bounds are $16/3$ and $(48/25)(2/3)^2=64/75$, giving slope 84. For $r_\gamma\le-1/12$, $4r_\gamma\int\bar P^2\le4r_\gamma<0$ is in the right direction. The polynomial integral check is below. The $64/3$ compact example is a bound in units $|c|/\ell^4$, not sharpness.

The first backward hit exists by $1\le\eta/2$ otherwise. From the hit to 1, $|Y'|\le\eta$, $|Y-1|\le\eta/2$, $|\bar A|\le13\eta$ and at the hit $|\bar A|\ge3\eta$. Since $Y^{-2}\le4$, integration twice from 1 gives $3|\tau|\eta\le(12+169|r_\gamma|)\eta^2+\int|\bar K|$, hence the claimed $2|\tau|\eta$ bound. At zero box coefficient integrate the absolute derivative of $|Y|^{7/4}$ up to its maximum; at the weighted derivative maximum $|Y'|\ge4\max|Y|/7$ and $\bar A=0$. This proves the separate $s_1^2$ estimate even with overshoot; no uniform positive limit of the first bound as $\tau\to0$ follows.

## 4. Separate audit of [09:00 log](../../logs/20261228T090002Z.md) — not manuscript claims or formal results

* **P05g.2.** $\int f^2=43/3$ and $\int 1/f=\log(6)/5$ for $f=1+5\xi$. Integrating $fYY''$ by parts gives $-5/2-\int f\bar P$. Weighted Cauchy on $Y'$ and ordinary Cauchy against $f$ give exactly $B_d$ of that log for the two offsets. The flux must still be integrated **unweighted**. I reproduce $1.95278738,2.54683298,41.65946411$ below; linear interpolation is valid, not optimality. **R15v4C3 (log wording):** use “supremum” or “a sample at least as large as the bound,” not assumed existence of a maximum under arbitrary $m,n$. In unit coordinates start with any continuous three samples, add a large constant plus $\xi$ minus their pointwise maximum for $\xi<1$, and reset the increment at 1 to the value used at 0. All samples can be positive while their supremum is not attained. The continuous fixed-sphere optimum itself does attain its maximum.
* **P05g.3.** The product derivative eliminates $\int\bar T\bar P=-X_4/3$, so $\int\bar K=(16/3+64r_\gamma)X_2+4r_\gamma X_4$. Since $X_2-X_4/9\ge B_{1/3}$, the ratio is strictly in $(0,9)$. In the thin final velocity drop, normalization stays bounded, $Y$ is bounded away from zero, $X_2$ grows at least as $1/\epsilon$ and $X_4$ stays bounded. For the other limit, the left strip contributes $O(1)$ to each integral by the stated powers; the middle contributes $9/256$ and $81/256$ times $\log(1/\epsilon)$ respectively. The increasing right blend adds a nonnegative $S'(1-\xi^{3/4})$ to its slope. Convex profile interpolation preserves monotonicity and flat ends; $X_2\ge B_0$ prevents a pole. Thus the whole open interval occurs, with **sharp signed-average** thresholds $-4/75,-1/12$, and ratio 5 gives zero at $-4/63$ for any $\tau$. Not a pointwise classification or a common derivative budget. Compare [17] below.
* **P05g.4.** Even moments on the normalized sphere are $1/(2i+1)$. My fourth-zonal moments against $1,\cos^2\theta,\cos^4\theta$ and squared norm are $0,0,8/315,1/9$. Cauchy gives the $8/105$ RMS constant and integrating as in (7) preserves it. **R15v4C4 (log qualification):** equality after affine adjustment is guaranteed for the original quadratic. Orthogonal extra traces preserve the bound, not necessarily equality: adding $\cos\theta$ preserves the moment but leaves an odd part with squared norm $1/3$ that no affine adjustment in $\cos^2\theta$ removes. Neither log caveat invalidates the draft.

## 5. Physical scope, examples and remaining dispositions

**R2 / R15P1 / R3 analogue / S10b,d.** The abstract gives the regime and scope. With light speed one, $\kappa=8\pi G_N$, $\ell_P^2=\hbar G_N$, the Einstein trace multiplied by $-1$ is $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})$. For the smooth, prescribed gravitational trace, real conformal scalars ($1/6$), Dirac and Maxwell counts give $(c,e)/\ell_P^2=((N_s+6N_D+12N_v)/240,-(N_s+11N_D+62N_v)/720)/\pi$. One scalar is the ordinary nonempty minimum, $c/\ell_P^2=1/(240\pi)$; mathematically no positive floor on $|c|$ or speed. Newton's constant is fixed, no variable kinetic factor is specified. $h=\kappa(b''_{\rm MV}-2b'_{\rm MV}/3)$ including $\hbar$ in those coefficients. Variation of $+\alpha\int\sqrt{-g}R^2$ on the matter side gives $-12\alpha\int\sqrt{-g}R\Box\psi$ under a Weyl change, hence $\Delta h=-12\kappa\alpha$ in the draft convention. Not a literal square. No gauge background, state construction, or general nonconformal-source exclusion.

* With ordinary spatial derivative bounds $1,2,10,72,696$ including order zero, I get $U_0=26,U_1=252,U_2=3036$, first and second covariant bounds $1084,59124$ at unit length. The four then five connection slots count; $R_{0313}(0)=1$ supplies the denominator floor. The scaled tests are at most $2.6\cdot10^{-11},0.001084,6\cdot10^{-8}$ in the abstract example. At $\sigma=1$, $b=1/2$, $p\ell^2=1/4$, difference $c/(24\ell^4)$, at least one absolute residual a quarter as large.
* For the smooth compact quotient the Cauchy circle has $\Re(1/\zeta)\ge2/(3\xi)$; the denominator floor and recurrence give the stated $(i!)^2 128^i$ bound through order four. The fourth-order spatial chain costs at most $64+96+12<4^4$. With $D_i=8192^i$ for positive orders, the resulting prefactors are $6,118,3010$; the common curvature floor 104 gives the largest test at most $118(8192)^3/(104\cdot10^{18})<10^{-5}$. Midpoint $p\ell^2=-4,-315/64$ respectively, but **zero** difference there for $h=\gamma=0$ since $q=0$. At $\sigma=5/4$ my smooth and polynomial signals in units $c/\ell^4$ are about 23.91 and 11.01 (samples below, not maxima). Only the first is smooth across joins. For each fixed nonzero subluminal plateau amplitude the same dilation argument works, not a uniform denominator floor independent of amplitude.
* Fixed small bump: fourth derivatives are bounded on the changed compact set, the rational center floor and tail persist. At $3/8$ the signed difference is $c(3/8)^2K_{\rm base}(3/8)/(2\ell^4)$ using the unit coefficient; fixed ratios permit simultaneous smallness. Sine tail: $R(s,s)=8\sin s+o(1)$ at unit scale and spatial derivative grows like $16\sqrt{s}\cos s$ up to lower order. Chirped tail: fourth derivative grows as $16\pi^4\sqrt{s}\cos(\pi s^2)$ up to $O(s^{-1/2})$; axial scalar spatial derivative has leading $128\pi^3 s\sin(\pi s^2)$. Neither admits the tests globally after any finite dilation. These are global frame component ratios, not boost-uniform or local logarithmic control at zeros. No omitted-term budget follows.

**R5.** $G(e_0\pm e_1,e_0\pm e_1)=\pm4p$ on the axis; one sign fails at any changing point. Timelike limits rule out WEC and SEC, hence also DEC via WEC. The trace alone fixes no null component of the other tensors; if the residual obeyed NEC there, the quantum contraction would have to be at least as negative as the geometric one, not a tensor norm bound. No simultaneous solution with the specified affine additional trace exists. Unknown entries concern the tensors separately when defined, not a claimed admissible state on a rough background.

| Tensor, every nontrivial example | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Geometric total, with or without $\Lambda g$ | fails | fails | fails | fails |
| $T^Q$ given only its trace | unknown | unknown | unknown | unknown |
| Residual $(G+\Lambda g)/\kappa-T^Q$ (not realized matter) | unknown | unknown | unknown | unknown |
| Separately hypothesized affine-trace addition | unknown | unknown | unknown | unknown |

**R4 / R6 domain analogues.** Bounded coordinate speed and temporal $t$ make the full chart Cauchy-sliced, not automatically complete. A plateau cut with no affine additions works locally but extends to a wall with nonzero projection. One angular sample is adjustable, not a three-angle test. For the rational wall, sufficiently small bump and chirp, $(1-b^2)^{-1}=O(1+\sigma)$; the chirp stays above $-1/2$ by the two bounds in §5.3. The conserved energy and norm bound spatial speed linearly in radius, then $\dot t$ on finite affine intervals. All-geodesic completeness excludes a proper connected smooth extension by the short exit-geodesic argument. The same speed argument works for subluminal monotone compact walls (in the corresponding regularity). For increasing shifts, the proposed left-going axial null curve is achronal since the optical time derivative along timelike curves is strictly positive; for negative subluminal decreasing compact shifts use the right-going version $t-\int_0^x(1+b(\lambda^2))^{-1}d\lambda$. No monotonicity argument inferred for the chirp.

At the $-2$ transitions the null orbit has nonaffinity $b_x<0$, finite future affine integral and diverging affine Ricci contraction $4p\exp(-2b_xt)$ up to normalization. The entire fixed-$x$ plane forces strictly negative timelike crossing speed, ruling out a timelike return. The sine orbit at $\sigma=\pi$ instead has $b_x>0$, finite past end and contraction proportional to $-4p\exp(-2b_xt)$. The sphere at $5\pi/2$ has $b=1-2/(5\pi)$, permitting the slow timelike return detour; the orbit is not achronal. These singular ends exclude regular continuation of **those geodesics**, not every possible extension. No assertion of ANEC or general maximality is licensed.

**R15M2 / S10e — partial, R15v4C5.** The single table, phase distinction and numbering improve the text. But $D_0$ in §5.2 denotes a dimensionless shift bound while $D_\gamma$ at $\gamma=0$ already denotes the dimensionful residual. Rename the derivative hierarchy (e.g. $H_i^{\rm sp}$) and add $K,r_\gamma,\tau,\mathcal F,d,\mathcal R_i$ to the key. **R7, R9, S10a,c:** a separate stationary mathematical-physics note is warranted; the FRW synthesis, cosmological S11a,b comparisons and hemisphere-specific R6 request are not dependencies, not cleared here. No replayable-pipeline or propulsion inference. **S12a:** this report supplies correctness only. **S12b:** chronology and distinct tensor check above; clean replay still needed. **S12c / R8:** preserve prior adverse reports and require human review. No agent clearance by inheritance.

## 6. Primary texts opened (draft numbering; [17] for the separate log)

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013), (6)–(8): laboratory shift and tanh profile. At constant velocity $x=X-vt$ gives $b=v(f-1)$, not $vf$.
2. [Duff](https://arxiv.org/pdf/hep-th/9308075), (21)–(25), (30)–(31) and following counts: Weyl and Euler functions, external gauge invariant separate, Dirac rather than Weyl spinors.
3. [Mottola–Vaulin](https://arxiv.org/html/gr-qc/0604051), (3.4)–(3.6b): $bF+b'(E-2\Box R/3)+b''\Box R$ plus other backgrounds, supporting the above dictionary.
4. [Asorey–Gorbar–Shapiro](https://arxiv.org/html/hep-th/0307187), (6), (9)–(10), (12)–(15): minus variation against **covariant** metric gives their $+12\alpha\Box R$, opposite to this matter variation.
5. **R15b — citation and scope addressed, journal equations unchecked.** [Crossref](https://api.crossref.org/works/10.1007/s10714-023-03182-9) gives GRG 55, 134 (2023); journal page/PDF requests returned 503. [Rodal v1](https://arxiv.org/html/2512.20738v1#S6) (3), (9)–(12), (16), (19)–(23); [PDF](https://arxiv.org/pdf/2512.20738v1), App. A (A1)–(A5). I used the HTML for derivative signs. $G,r_1,I$ there are $-R,J-R^2/4,C^2$ without another quarter. With $f_{ti}=-vf_{Xi}$, $v(vff_{Xi}+f_{ti})=bb_{xi}$. At the meridian the negative Hessian pieces in (23) give $-3swq^2$ in $3C^2/16$. The zero-box projection is near immediate; the arbitrary-box endpoint flux and compact bounds are separate, not a priority claim. No exact flat joins for that tanh shape.
6. [Mattingly et al.](https://arxiv.org/pdf/2010.13693), §4 (15) and plot discussion: specific constant-speed invariants, not the flux theorem.
7. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706), (3)–(9): Weyl action, fourth-order Bach tensor, not the prescribed scalar trace.
8. [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083), (11)–(12), (A11)–(A14): relabel travel $z$; $vf'/\sqrt s=2p$ gives the lower-index axial entry, with density scaled by $8\pi G_N$.
9. [Santiago–Schuster–Visser](https://arxiv.org/pdf/2105.03079), §7.1 after (7.6), §7.4 (7.30)–(7.34) and following Eulerian trajectory: transverse density argument and broader localization reasoning, not a needed tail assumption here.
10. [Rodal](https://arxiv.org/pdf/2512.18008v1), §4.2 Fig. 6a,c and “Axis of motion cut”: type IV reported for the model, not at an arbitrary plateau.
11. **R15c — resolved.** [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551), §3.5 (3.40)–(3.41), (3.50)–(3.53): type-I diagonal conclusion starts with circular blocks.
12. [Babichev–Mazza](https://arxiv.org/pdf/2505.08880v3), (1a,b): the forms must vanish in the neighborhood. In the draft order the first coefficient is $\varrho^2[(b^2-1)(-b_\varrho)+2b^2 b_\varrho]=2\varrho^3(1+b^2)p$, nonzero arbitrarily close to a changing axis. Axis-only vanishing is insufficient.
13. [Pfenning–Ford](https://arxiv.org/pdf/gr-qc/9702026), (20)–(23), (25)–(29): short sampling and approximate wall energy, no sharp bound for this projection.
14. **R15d — resolved.** [Hiscock](https://arxiv.org/pdf/gr-qc/9707024), (17)–(24): time-independent asymptotically empty two-dimensional state, singular coordinates (21)–(22), freely falling horizon test (23)–(24).
15. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141), §IV B (82)–(83) and following text: dynamical reduced-dimensional white-horizon growth, not the stationary trace result.
16. **R15e / R15M1 / R15P2 — resolved as sign comparison only.** [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008), (2.11)–(2.16): flat vacuum plus two particles. The two equal mixed bilinears and two conjugate pure ones yield $K_{00}\epsilon(4\epsilon-2\sqrt2\cos2\theta)/(1+\epsilon^2)$ in the intermediate line, twice the final printed expression. At $\epsilon=a/\sqrt2$ this is twice $K_{00}$ times the mode, so the positive prefactor discrepancy does not affect signs. No curved conformal stress normalization follows.
17. [Tao–Winkler](https://math.uni-paderborn.de/fileadmin/mathematik/ag-partielle-differentialgleichungen/Publikationen/Winkler/2021/tao_winkler_JFA_final.pdf#page=34), §7.1 Lemma 7.1 (7.1) and proof: positive functions with Neumann endpoints, factor $9/(\lambda-1)^2$ at $\lambda=2$. Extraction loses the exclusion sign at one, but the integration-by-parts denominator is explicit. The log's polynomial identity covers zeros directly and its strict bound and ratio construction need separate arguments.

## 7. Attached independent calculation and observed output

I ran these original functions in isolated JS eval (Bun). Reproduce with **node -** and the block on stdin in a BigInt-capable Node, no packages. Stationary orthonormal frame, signature $-+++$; C is the bracket, G the connection (output, differentiated vector, direction), H the ordered derivative and connection product. The bracket is spatial with even coefficients, so the Koszul division is exact. Spatial coordinates are independent until projection; on the meridian the top-degree test applies $y^2=s-u$ at fixed jets. The univariate calculation uses integer polynomials and rational integrals; log estimates, off-midpoint samples and the Planck number use ordinary floating point. The two off-midpoint rows give $b,\ell^2p,\ell^4q,\ell^4\delta_sD/c$ for smooth then polynomial $L=-2$, unit transition $[1,2]$, $h=\gamma=0$. The last row gives bump numerator, denominator and the rational-wall sample. Symbolic checks are not Lean, endpoint proofs, or a numerical extremum search.

~~~js
function radialAudit() {
  const Z = {}, N = [0, 1, 2, 3], sg = (i) => i ? 1 : -1;
  function add(...args) {
    const t = {};
    for (const a of args)
      for (const [k, x] of Object.entries(a)) {
        t[k] = (t[k] || 0n) + x;
        if (!t[k])
          delete t[k];
      }
    return t;
  }
  function m(...args) {
    return args.reduce((a, b) => {
      const p = typeof b === "string" ? { [[...b].sort().join("")]: 1n } : typeof b === "object" ? b : { "": BigInt(b) };
      const t = [];
      for (const k in a)
        for (const l in p)
          t.push({ [[...k, ...l].sort().join("")]: a[k] * p[l] });
      return add(...t);
    }, { "": 1n });
  }
  const sum = (f) => add(...N.map(f)), sq = (a) => m(a, a), neg = (a) => m(-1, a), eq = (a, b) => {
    if (Object.keys(add(a, neg(b))).length)
      throw Error("mismatch");
  };
  function diff(f, rule) {
    const t = [];
    for (const l in f)
      for (let i = 0;i < l.length; i++)
        t.push(m(f[l], l.slice(0, i) + l.slice(i + 1), rule(l[i])));
    return add(...t);
  }
  const ds = (f) => diff(f, (l) => ({ b: "p", p: "q", q: "j", j: "k" })[l] || 0);
  const E = (i, f) => i ? add(diff(f, (l) => +(l === " xyz"[i])), m(2, " xyz"[i], ds(f))) : m("b", E(1, f));
  const C = (a, i, h) => a !== 1 || i === h ? Z : !i ? m(-2, " xyz"[h], "p") : !h ? m(2, " xyz"[i], "p") : Z;
  const G = (a, v, i) => Object.fromEntries(Object.entries(add(C(a, i, v), neg(C(i, v, a)), C(v, a, i))).map(([l, x]) => [l, x * BigInt(sg(a)) / 2n]));
  const H = (a, v, i, h) => add(E(i, G(a, v, h)), sum((l) => m(G(a, l, i), G(l, v, h))));
  const R = (a, v, i, h) => m(sg(a), add(H(a, v, i, h), neg(H(a, v, h, i)), neg(sum((l) => m(C(l, i, h), G(a, v, l))))));
  const Ric = (v, h) => sum((a) => m(sg(a), R(a, v, a, h)));
  const S = sum((a) => m(sg(a), Ric(a, a)));
  const I = sum((a) => sum((v) => sum((i) => sum((h) => m(sg(a) * sg(v) * sg(i) * sg(h), sq(R(a, v, i, h)))))));
  const J = sum((v) => sum((h) => m(sg(v) * sg(h), sq(Ric(v, h)))));
  const box = sum((a) => m(sg(a), add(E(a, E(a, S)), neg(sum((l) => m(G(l, a, a), E(l, S)))))));
  const w = add(m("yy"), m("zz")), u = m("xx"), s = add(u, w), P = m("pp"), T = m("bq");
  const F = add(m("bp"), m(2, u, add(T, P))), A = add(m(8, T), m(6, P)), flux = m("bb", ds(A));
  eq(S, add(m(4, F), m(2, P, w)));
  eq(add(m(2, Ric(0, 0)), S), m(-2, w, P));
  eq(Ric(0, 1), add(m(2, "p"), m(2, "q", w)));
  eq(add(I, m(-4, J), sq(S)), add(m(16, P), m(32, "pq", w)));
  const Weyl3 = add(m(3, I), m(-6, J), sq(S));
  eq(Weyl3, m(16, add(sq(F), m(-2, F, P, w), m(4, sq(P), sq(w)), m(3, u, w, sq(add(T, m(2, P)))), m(-3, s, w, "qq"))));
  eq(box, add(sum((i) => i ? E(i, E(i, S)) : Z), neg(E(1, m("bb", E(1, S))))));
  function top(f) {
    const terms = [];
    for (const l in f) {
      if (l.includes("z"))
        continue;
      const i = l.split("x").length - 1, j = l.split("y").length - 1;
      if (i % 2 || j % 2 || i + j > 4)
        throw Error("degree");
      if (i + j === 4)
        terms.push(m(f[l], (-1) ** (j / 2), l.replace(/[xy]/g, "")));
    }
    return add(...terms);
  }
  eq(top(Weyl3), m(16, sq(T)));
  eq(top(box), m(-4, ds(flux)));
  console.log("scalar, density, flux, Euler, 3Weyl, box, projections: OK");
  const d = (f) => diff(f, (l) => +(l === "x")), y = add(...[126, -420, 540, -315, 70].map((v, i) => m(v, "x".repeat(5 + i))));
  const gcd = (a, b) => b ? gcd(b, a % b) : a < 0n ? -a : a, frac = (n, r) => {
    const g = gcd(n, r);
    return `${n / g}/${r / g}`;
  };
  function integral(f, r = 1n) {
    let n = 0n, t = 1n;
    for (const l in f) {
      const h = BigInt(l.length + 1);
      n = n * h + t * f[l];
      t *= h;
    }
    return frac(n, t * r);
  }
  const t = m(y, d(d(y))), p = sq(d(y)), a = add(m(8, t), m(6, p)), f = add(m(1), m(5, "x"));
  const Q = add(m(35, "xxxx"), m(-30, "xx"), m(3));
  console.log([sq(t), sq(p), sq(a), d(m(y, y, d(a))), m(f, t), m(f, p)].map((v) => integral(v)).join(" "));
  console.log(integral(add(m(400, sq(t)), m(-4, sq(a))), 75n), integral(Q, 8n), integral(m("xx", Q), 8n), integral(m("xxxx", Q), 8n), integral(sq(Q), 64n));
  const bd = (v) => 3 / 43 * (2.5 + (1 - v) * 5 / Math.log(6)) ** 2;
  console.log([bd(0), 48 * bd(1 / 3) / 25, 64 * bd(0) / 3].map((v) => v.toFixed(8)).join(" "));
}
function extras(){const x=1/4,Y=1/(1+Math.exp(8/3)),V=630*(3/16)**4;for(const [y,p,q] of [[Y,Y*(1-Y)*160/9,Y*(1-Y)*(-3328/27+(1-2*Y)*(160/9)**2)],[x**5*(126-420*x+540*x*x-315*x**3+70*x**4),V,V*32/3]])console.log([-2*y,-2*p,-2*q,8/3*(1+x)**2*(4*y*q)**2].map(v=>v.toFixed(7)).join(' '));console.log(36*8**8-768*27*11**5,11**8,1/(5760*Math.PI)*1e-24)}
radialAudit(); extras();
~~~

Observed:

~~~text
scalar, density, flux, Euler, 3Weyl, box, projections: OK
1030323504/73465381 583443000/73465381 68274476256/73465381 0/1 -43025/4862 15435/2431
2726107776/108037325 0/1 0/1 8/315 1/9
1.95278738 2.54683298 41.65946411
-0.1299383 -2.1599352 -18.4338144 23.9052778
-0.0978546 -1.5573120 -16.6113281 11.0093097
-2735573760 214358881 5.526213301801921e-29
~~~
