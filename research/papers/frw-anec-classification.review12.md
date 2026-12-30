# R23 · v7 · independent physics review 12

<!-- review: physics e394562d5e7a3c80f9d5b5a00ff731de05a7132c7613cc19a0deeace3a05ce35 -->

## Abstract and agent verdict

**Conditional physics pass for the local law; minor revision, hold external submission.** I reviewed [v7](frw-anec-classification.md), not a peer-reviewed result. The complete flat classification concerns a global residual sign and a geometric average. The positive-coupling round counterexamples at ratios 7–28 have amplitude above 1.8 and second rate above 3.76, not simultaneous control at 9/11 and 0.1. I independently find a sharper limitation on their interpretation: **no constant reassignment of the box coefficient restores pointwise matter NEC on any of the five shapes or the varying tail**, even when the assigned matter average is positive. Conversely there is a concrete conditional scalar-state argument on the full flat expanding branch, not just a trace match. Neither observation establishes validity of the unreduced dynamics as a semiclassical approximation. Clean independent replay, primary-text gaps and **human specialist review in quantum field theory on curved spacetime** remain open.

## 1. Evidence and actions

SHA-256 prefixes unless printed in full. I hashed the paper as marked, [correctness 9](frw-anec-classification.review9.md) `c53b3c8e489adba5e85c94cb4c753995011a0475ff4d0992f1219131a55b6c65` and [physics 10](frw-anec-classification.review10.md) `8a3f27bc462362c11e656ab57ad2e8ab1d9a8daf4f8363dcbd38662845072ecb`. Those reports concern **v6**, not this revision. Draft order v1–7: `81a63e38 → 57a6261f → 3ad5d4b8 → 26bc6e2c → eef5da26 → 9ae404ab → e394562d`; earlier paired reports 1–8 in order `7864bc22/b183f4e8`, `5fade4cb/fc2dd645`, `593c9ad2/39109e95`, `86cf7b3f/6964ccc6`. Request records [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [Dec 29 closeout](../../logs/20261229T120003Z.md) `4914ca75e9b1`. Dec 30 transfer logs by UTC hour (minutes 00, seconds 02 except 21:00:03): [08](../../logs/20261230T080002Z.md) `2518270b463b`, 09 `435f4c61306f`, 10 `79e525476347`, 15 `870577114fee`, 16 `bf52a33ae664`, 19 `b69a85403894`, 20 `2ef04bbf0a0f`, 21 `40d9e800e1a1`, 22 `20db7cf51802`. Separate 23 evidence in §6. I matched Appendix B's companion hashes: flat `a16904c0`, FRW `8ba4a7ac`, round `fee2c88a`, coupling `61da4ee8`, open `d7e0f38b`, R20 `d6c47405`, R22 `c41d074e`, R24 `4269cb38`.

* **R23v7P1 — precision, §§4.3, 5.1, B.** The two “A03 v5” links at 829, 831 resolve to [Version 7 §6.1](positive-coupling.md#L473-L517), including the floor at 501–517, not the advertised revision; the first range does not include §4.4. “Closed companion v5” at 737 is not Appendix B's bytes either: [its history](closed-frw-rigidity.md#L608-L609) gives `67f5df15` for v5. Name the pinned current versions/sections or use immutable historical links. The new R19, R24 and open ranges are much better. Do not label later calculations as original search evidence.
* **R23v7P2 — suggested physical clarification, §§5.1, 6.1–2.** Add the two-point obstruction in §2 after independent checking. A free-list maximum is not a maximum under arbitrary finite subtraction. Nevertheless, the two opposing local constraints rule out **every** such subtraction for a pointwise test here. Keep the 244/245 comparison specific to replacing one vector by scalars; it is not the first possible mixture (§6). No new chart clause or universal QFT statement.
* **R23v7P3 — suggested application, §4.1 after [56].** Link the existing [flat §5.5](flat-frw-rigidity.md#L843-L870) bridge. State its common prescription assumptions and apply to the equal-coefficient member of A as in §3. Do not imply that an infinite-past coordinate switch must be done to define this state, or that all free lists have been realized.
* **R23v7P4 — release objection, B.** Supply the independent pinned replay, actual imported-environment identities and raw logs, the ordered available statement/proof edits and unsuccessful runs, and a runnable per-reduction tensor and continuous-bound bundle. Include coordinates, frame, scale restoration, positive denominators, subdivision cells and both end arguments. Absent exports are internal-only, not replayable. No pair of agent reports closes the specialist or literature gates.

| Symbol | Single meaning here |
|---|---|
| $G,G_N,\ell_P$ | Einstein tensor, Newton constant, Planck length ($\ell_P^2=G_N$, $\hbar=c_{\rm light}=1$) |
| $Q,D,Q_q,\mathcal M$ | prescribed net local stress, residual $G-Q$, assigned field term, conditional sum $D+Q_q$ |
| $\alpha,\beta,a_q,\kappa$ | net box and Euler parameters, assigned field box parameter, full gravitational $R^2$ action coefficient |
| $a,H,k,X,Y,U$ | scale, logarithmic derivative, spatial curvature, $H^2+k/a^2,\dot H-k/a^2,2X+Y$ |
| $\rho,p,N,f,F$ | FRW residual density, pressure, null sum, $1-2\alpha U$, $f-2\beta X$ in FRW |
| $\lambda,\eta,\mathcal I$ | affine parameter, conformal time, null average at unit comoving momentum |
| $D_{\max},A_{\rm amp},D_j$ | largest absolute coefficient, joint scalar/real spectral amplitude, global base derivative ratios of §1.2 |
| $\varrho,\chi_A,r_{\rm op}$ | $\beta/\lvert\alpha\rvert$ for negative box and positive Euler, $\beta/\alpha$ for two positive and two negative coefficients respectively |
| $K,q,x,\sigma_0,A$ | (34) numerator, shape polynomial, squared tanh, rate, varying parameter in (37) |
| $y,h_B,c_B,b_*,v_q$ | rate-one $Y$, rate-one box null coefficient, $(\alpha-a_q)\sigma_0^2,\beta\sigma_0^2,-a_q/\beta$ |
| $m_1,m_2,m_3,g_m$ | three angle means below and Maxwell margin in $v_q$ |

Bracketed numbers through [56] retain v7 numbering. Other variables are local to the indicated comparison. Codes are global **NEC/WEC/DEC/SEC**, `1` proved, `0` contradicted somewhere, `?` unresolved. No matter interpretation is implicit in a residual code.

## 2. Independent split test

Using $-+++$ and the intrinsic slice Ricci $2k/a^2$, the connection has $\Gamma^t_{ij}=Hg_{ij}$ and $\Gamma^i_{tj}=H\delta^i_j$. The two curvature blocks $R_{titj}=-(X+Y)g_{ij}$ and $R_{ijkl}=X(g_{ik}g_{jl}-g_{il}g_{jk})$ give mixed eigenvalues $3(X+Y),3X+Y$ and $R=6U$. For a scalar of time the mixed Hessian entries are minus its second derivative and minus $H$ times its first. In (1) this gives $E_4=24X(X+Y)$, $H^{(3)}_{tt}=-3X^2$, and
$$\rho=3[X-\beta X^2+\alpha(UY-2H\dot U)],\qquad N=-2FY+2\alpha(\ddot U-H\dot U).$$
Differentiating with $\dot X=2HY$ gives $\dot\rho=-3HN$, including at a turn. Reversing normal signature and slice curvature reverses the mixed Ricci signs; the double coefficient flip preserves the covariant normal and null blocks, **not** the physical density. On a wall with normal stress $\Pi$ the density and principal pressures are $N-\Pi;(\Pi,\Pi-N,\Pi-N)$.

With the Euler weight fixed, the assigned sum is $G+(\alpha-a_q)H^{(1)}/6$. Its null coefficient divided by $\sigma_0^2$ is
$$-2y+c_B h_B,\qquad h_B=[4UY+2(\ddot U-H\dot U)]/\sigma_0^4.$$
On each finite shape at $x=0$, $h_B>0$ and $2y/h_B>.14$. At $x=3/10$, $h_B<0$ and $2y/h_B<.11$. **NEC would require $c_B>.14$ and $c_B<.11$.** Nothing depends on which interpolated coefficients or which scalar/vector convention was chosen. On (37) use $K=\sigma_0=1$. At $x=0,3/5$ the signs of $h_B$ are respectively positive and negative; at both, $2y+h_B/4>0$. The sum is negative at the first point for $c_B\le-1/4$ and at the second for $c_B\ge-1/4$. The last two output rows in §8 prove the strict polynomial signs through the entire tail, not by sampling.

Thus on **all these** round solutions $\mathcal M$ has `0000` for any constant assignment. So does $Q_q$ by subtracting the NEC residual. The difference $Q-Q_q$ has `0000` if nonzero and `1111` if zero. The conclusion for the sum survives a matched radiation transfer between residual and assigned field since the sum is unchanged; that for the shifted field follows while the changed residual still has NEC. It is not a theorem for independently added radiation, changing the Euler weight, a new geometry, or arbitrary conserved stresses.

For (34), $d\lambda=a\,dt$, $d\eta=q\,dz_{\rm sc}/K$. Define $(m_1,m_2,m_3)$ as uniform angle means of $(q/K)y(1,X/\sigma_0^2,U/\sigma_0^2)$. The integrated Hessian is the difference of two vanishing $\dot U/a$ limits. In units $\pi\sigma_0^2$, at net $\alpha/\beta=-1/10$,
$$I_G=-2m_1,\quad I_{\mathcal M}=-2m_1+4b_*(v_q-1/10)m_3,\quad I_q=4b_*(v_qm_3-m_2).$$
The two zero thresholds are $1/10+m_1/(2b_*m_3)$ and $m_2/m_3$; their difference in the latter-minus-former order is $I_D/(4b_*m_3)>0$. I get Maxwell matter $+.001305669,-.007931216$ and field $-.015877196,-.029526489$ on 680/615 respectively. With the net coefficients fixed the **two profiles have different rates**, $\sigma_0^2\ell_P^2\simeq4.80/n_v,4.04/n_v$. Their $f_x,F_x$ have opposite signs at .3, so positive coupling alone cannot supply the line slope inequality. The corrected difference coefficient $-(\alpha-a_q)=(59/31)\alpha$ at the Maxwell split is right. Choosing an arbitrarily negative $a_q$ can make even the field integral positive, but not its pointwise NEC.

## 3. Regime, realization and limits of application

In $\ell_P^2/(360\pi)$ units the real scalar, Majorana, Dirac, vector counts (box, Euler) are $(1,1),(3,11/2),(6,11),(-18,62)$ or $(12,62)$ for the vector. Euler positivity under [9–12] cannot reach the negative-Euler examples. Absorb $8\pi G_N$ once. Since the inverse-metric derivative of the full square-curvature integral divided by the volume density is $-H^{(1)}$, a positive $\kappa$ moves $+16\pi G_N\kappa H^{(1)}$ to the right, $\Delta\alpha=-96\pi G_N\kappa$. A half action gives half the shift. Imitating $+12\to-18$ takes $+n_v/(1152\pi^2)$; changing field prescription that way **while preserving the net law** takes the negative. Cylinder weights $3(\alpha+\beta)$ give 132 versus 222 per vector: −90 is a mismatch of subtractions, not a negative thermal occupation.

For example $82$ scalars and one lower vector give $(64,144)$; $28$ plus an upper vector give $(40,90)$, both at $9/4$. On A the limiting $H^2\ell_P^2=360\pi/(n_s+11n_M/2+62n_v)$, not necessarily the peak. On the upper Maxwell closed vacuum $\sup |R|\ell_P^2=216\pi/(5n_v)$ needs 136 copies below one; amplitude $93/50$, $D_2=31/25$, $\inf F=-18/25$ do not improve. Twelve scalars plus a lower vector give $(-6,74)$, $\varrho=37/3$, $R(0)\ell_P^2\simeq113.13/n$ for $n$ copies; 114 is a **central** test. A species scale $M_P/\sqrt n$ is heuristic, not control of higher orders or fluctuations. Nor is $F$ a graviton stability calculation.

**Flat scalar.** On a full flat FRW product use its open conformal time slab, causally convex in Minkowski. Restrict the Minkowski vacuum two-point function and divide by $a(\eta)a(\eta')$. Positivity follows by rescaling smeared tests, the commutator and microlocal condition by [59]; there is no boundary state at conformal infinity. For a common locally covariant germ-local conserved prescription with zero Minkowski vacuum stress, no extra metric/Einstein terms and the trace of [29], the difference from $Q$ is isotropic, traceless, conserved and hence constant times $a^{-4}$ in density. Keep $\log a$ fixed near any interior time and smoothly continue it to zero in an auxiliary flat past, using the same conformal vacuum. There the constant vanishes, so it vanishes at that time by conservation and locality. Equivalently use [29] (28) **before** discarding the Hessian. This gives $\alpha=\beta=G_N/(360\pi)$ per scalar with this subtraction. The $\chi_A=1$ branch then has $D=0$, $Q=G$, a negative Einstein and assigned field average under the stated prescription. The limit alone gives $A_{\rm amp}\ge12$, $\inf F\le-5$. This conditional source comparison is stronger than matching the trace, weaker than testing [1] in a controlled regime. With the finite term on gravity, recompute the assigned average. No Maxwell state or all-field equivalence follows.

**Round scalar.** [53,54] support the full cylinder ground state restricted to the short strip, not a separately quantized hemisphere. At zero relative radiation the per-field box weight is $8\pi G_N(6\alpha_{\rm KM}+1/(2880\pi^2))$. Choosing $\alpha_{\rm KM}=-(1+1/\varrho)/(17280\pi^2)$ or, alternatively, gravitational $\kappa=n_s(1+1/\varrho)/(34560\pi^2)$ with unshifted field realizes the same net coefficient, not the same assigned stress. One frequency-one quantum over volume $2\pi^2$ contributes $C_r/\beta=1440/n_s$; the quoted maximum implies $\lceil1440/.00887534147137\rceil=162248$. Not an occupation gap for mixed states. I have not recertified all 760 contact isolations. The residual loses $4C_r/(3a^4)$ in $N$; $N<\rho$ before transfer protects DEC through equality. At saturation a canonical turning field must obey $N'''=-9HN''$ (differentiate the field equation at zero velocity); an even waist allows odd velocity, not an arbitrary off-center contact. Positive transfer destroys the zero-$N$ cases and the faster $4.486$ tails of (22), not every speed. For (22) and its rescaling I independently obtained degree-16 Bernstein signs `-++----++++------` and probe signs `-+-+-` for $V_x$, four simple internal extrema per half. The endpoint mass is $2.243(3-2.243)h^2$; anti-friction is not stability. Reconstructing $\dot\phi_{\rm sc}=\sqrt N$, $V=\rho-N/2$ on a strictly positive orbit supplies a profile-specific classical residual, not the quantum field itself.

## 4. Classification, simultaneous tests and extensions

**Flat.** A positive expansion bounded below on the past tail loses an affine end. The conditional positive-box argument on $Y>0$ is not the monotone calculation $a^3\dot\Omega_{\rm fl}=-N-6H^2+4(\beta+9\alpha)H^4$, which needs global NEC for the sign. The $H=-t^3$ control has $N(0)=-12$ and no finite variation denominator. The negative-box W density barrier is independent of a floor. On A the saddle energy derivative is $-3u_A^2(u_A')^2$; a negative sublevel after departure excludes zero, and only $(1,0)$ is invariant at zero loss on this arm. Conservation with $H>0$ turns zero density into $D=0$. Past exponential decay, future positive limiting rate and the scale floor give both affine ends, absolute convergence and $-2\int H^2dt/a<0$. This is expansion, **not** a bounce. For the large-ratio comparison, the zero-load limit is this arm, not a zero initial jet at a finite time. Monotone density on a rise bounds the negative forcing in the damped difference by $-K_A^2s_A^2/x^2$; integration and initial loss cost at most $2K_A^2s_Ax$ in squared speed. One must let the starting level go to zero at fixed ratio before comparing exponentially small loads. This is consistent with the stated asymptotic, not an independent proof of the unrestricted optimum. The free bracket $(117819/59273,2.47975)$, $8/3$ power optimum, $9/7$ continuation and $9/11$ recorded test differ.

**Geometry.** With full complete slices and a positive floor the conserved momentum bounds both base speed and reparametrized spatial speed on finite affine intervals for every causal type. A finite interior time endpoint gives a Cauchy spatial tail by the causal speed bound. Thus [48] applies to these full FRW products, not to one line. A full sphere permits a line only at height at most $\pi$; interior arcs then minimize. Equator exits in the hemisphere cost finite affine time and diamonds lose compactness. Full extension of the short profiles preserves signs by isotropy and achronality by (35); arbitrary longer continuation would require a new distance test. A cosine cut loses completeness at interior cuts. The half-floor theorem needs $\varrho>2$ and both end controls. On [55]'s outer branch $X=h_J^2+y_J$, $Y=-2y_J$; the scale is strictly smaller than de Sitter's at equal time, so the conformal height exceeds $\pi$. The $3\beta y_J^2$ density term cannot be supplied by changing only constant and radiation. At $\lambda_J=10^{-8}$ the simultaneous bounds pass but there is no line.

For the static AdS cut the slice null affine cost to the Poincaré horizon is proportional to $\int^\infty dy_{\rm AdS}/y_{\rm AdS}^2$. The universal cover restores fiber completeness. Constant signed fiber energy and bounded inverse warp control normal speed and fiber clock; the designated optical arc minimizes below $\pi$. Timelike conformal infinity still prevents GH. All-type completeness excludes a smooth extension, not by itself a continuous one. U4 instead has infinite optical width. In the product §3.3, raising the conformal Schouten gives $u_Pm_P^{-1}\partial^2u_P-|du_P|^2 I/2$; adding $I/4$ yields the stated shifted polynomial. Two simple zeros of $C_Pv_P(1-v_P)$ give **two** affine poles and $2\int u_P u_P''dv_P=-2C_P^2/3$. The straight segment stays achronal. The cut at $w_P=\kappa_P/4$ is regular. The hand argument needs uniform horizon lift over the boosted links and the star-shaped projection in addition to [49]; scalar clauses alone do not certify that neighborhood or any larger continuation.

**Ledger.** In all negative-$G$ examples with residual NEC, $Q_{ll}\le G_{ll}<0$ somewhere, so **both $G,Q$ have `0000`** (SEC also implies NEC). Unknown independently realized matter is `????`. Additional checks on Table 6, with $D$ codes unless indicated:

* Minkowski all `1111`; de Sitter $G$ `1110`, vacuum signs for $D,Q$ of $1-\beta h^2,\beta$ respectively. General conditional I $G$ `11??`, $D,Q$ `????`; control `1100/0000/0000` in $G/D/Q$ order. Reduced outer orbit of [55] tested at the specified equal pair has three `1110`, not a solution with only its stated load.
* A and radiation power `1111`; positive vacuum, half power, power optimum, slow powers, (22), III and 6.17 extension `1110`. At $9/4$ A gives $(A_{\rm amp},\inf F,D_1,D_2)=(16/3,-25/9,1/\sqrt3,9/8)$. Large exponents make both rates small at diverging amplitude. III has $\inf F=-.76230742$, $D_2^{(\alpha)}>1.144291$. The positive-power strict criteria follow by testing the endpoints of $2\Pi-N,3N-2\Pi,N-\Pi$ (positive initial slopes). Negative signed powers `1001/1110` cosmology/wall; strict curved zero box `1001/1100`, seam and homogeneous `1001/1110`. Zero-box spectral cost $9/2$, scalar $|\beta R|$ supremum 18, $\inf F=-2$.
* U1 `1100` then `1101` including the SEC threshold; diverging $N/\rho$ excludes DEC. G3 `1110`, $D_2=2/(1+\varrho)$, $F(0)=-4+2/(1+\varrho)$. Round N above 3 `1001`, W above 6 `1110`, HW3 `1111` through its SEC threshold then `1110`, $D_2>3.6$. First-quadrant W cover `1110`. U4 `1000`: center density negative, tails fail SEC; $D_2=657M_4/32$, amplitude $(147/40)\max(6,3|b_4|)$. My degree-25 stationary controls switch at indices 5,24,4,3 then 23 down to 9 exactly as needed for the off-center minimum below $-311/392$. Product `1101`, transverse cost above 11.
* Round (34),(37) `1110`, static mirrors `1001`. The normal waist probes give 2.0823768 and 1.8743904 where tangential tests were too weak. Finite rows $\inf F\in[.0065,.09)$; tail $\inf F=A(1.8+14.25A)$ gives the inclusive $1/500$ cutoff near 455.0163, not infinity. The active-rate lower tests $26\sqrt\beta/11,108\beta/11$ in end units survive loss of the box scale. Sampled extrema are not bounds.
* Tuned open, prescribed and displaced complete positive vacua `1110`. The tuned center $|\alpha R|=6$, $\Lambda|\alpha|=3r_{\rm op}$, $F=-1-2r_{\rm op}$ is a test, not a global derivative denominator. The reported RK windows do not certify norms. Global attainment of the turn upper bound needs zero initial asymmetry and entry below $U_b$ in expansion. The separate ratio-two curve approaches $12/11$ **at the turn**, not a global optimum. A constrained neighborhood is not inhomogeneous stability. The alternate trace fit introduces negative radiation; all three `0000` there.

**Cross-track only.** R20 from v3 [5](cauchy-chart-counterexamples.review5.md)/[6](cauchy-chart-counterexamples.review6.md) through v8 [15](cauchy-chart-counterexamples.review15.md)/[16](cauchy-chart-counterexamples.review16.md): paired SHA prefixes `b8c73ade/5af7e2dc → e1f7b3bd/f3619a04 → 515d5da8/428f552d → b7a3729f/29ce2ad4 → 4dae21ce/0ecd9f4e → d9decd8a/27f72268`. Retain v3 M1 scaled eigenvalue, M2 parameter not null gradient, M3 inclusive off-center DEC, M4 replay open; P1 separate transport/action/validity, P2 wall comparison not identity, P3 distinct G3 clock. Use 1586,−1824, not report 8's coefficients. Planar dS momentum loses an end, full dS fibers repair the throat by hand. R22 changes the neck and cap, **not** that extension. On its radial domain the cone is interior, null affine poles at the missing hyperboloid and infinite flat ends differ from the GH and timelike continuation argument needed for [48]. Both $G,Q$ `0000`; throat $D$ `1100` below 8.450481829… then `1110` including equality; bag `1100` through 8.43, `1110` from 8.6, cap dependent at 8.5, unclassified intermediate `11?0`. Neither neck cost ($16\varrho,801\varrho/50$) is small. For the bag $0\le a_q\le\beta$ sum `1000` by the two independent null signs plus neck and cap tests, field and difference `0000`; **effective is not matter**. Corner/shifted wave residuals `1000/1100`; curvature blowup on transverse escape is not a continuous-extension theorem. The two small lenses have small-pulse $D$ `1110` analytically, complete sheets but finite exits, and lose NEC on ambient extension (negative cubic for $1<A_p<2$, negative quadratic crest coefficient on the mirror). The contracted relative Hessian tends to magnitude one, impossible under four component caps of .1. No general joint witness or no-go follows.

## 5. Primary texts inspected

* [1](https://arxiv.org/pdf/0705.3193v2) Condition 1 and following Planck restriction; [5](https://arxiv.org/pdf/2510.13971) (11) differently normalized cosh; [6](https://arxiv.org/pdf/2605.18965v2) Thm 1 (3.4–5), both affine ends and possibly divergent total; [7](https://arxiv.org/pdf/2608.29556v4) §VI Thm 1 geometric convergence on the Bianchi line and at each time a transverse direction in the conserved momentum kernel, not residual NEC.
* [9](https://arxiv.org/pdf/1301.5002v3) (1–2), [10](https://arxiv.org/pdf/1603.03771v2) (1.1) and unitary parity/unique-stress scope constrain Euler, not the box. [11](https://arxiv.org/pdf/0712.2786v3) (3.6–9) Majorana; [12](https://arxiv.org/pdf/hep-th/0010232v4) (2.6–9),(2.15–16) Dirac, vector ambiguity, Euclidean vacuum constant; [21](https://arxiv.org/pdf/1607.01699v5) (2.9a–10) half action; [25](https://arxiv.org/pdf/2308.11040v1) (2.13a,b),(4.1–3b),(4.6a,b) opposite third tensor, upper vector, radiation split and rejection of divergent upper branch. [26](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) p.3730 and [27](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) pp.1954,1957–58 (6–9),(30–38) perturbative selection, OCR too poor for independent symbol-by-symbol (9) normalization. [28](https://arxiv.org/pdf/gr-qc/9211002v1) (3.8) explicitly divides by the expansion.
* [29](https://arxiv.org/pdf/0910.5925v2) (28–32) opposite third tensor and equal positive scalar coefficients; [30](https://arxiv.org/pdf/0708.0411v2) (8),(13–14) separate derivative tests; [33](https://arxiv.org/pdf/gr-qc/0003025v2) (2.7–10) one denominator and boundary; [37](https://arxiv.org/pdf/gr-qc/9503020v1) (26) horizon expansion. [45](https://arxiv.org/pdf/hep-th/0602260v2) (2–4) scalar pairing, [46](https://arxiv.org/pdf/0809.0005v2) (24–26) width pressure and separate matching, [47](https://arxiv.org/pdf/1211.4628v1) (16) flat box-free comparison only.
* [34](https://arxiv.org/pdf/math/9909158v1) Thm 4.1 geometric NEC and null completeness; [40](https://arxiv.org/pdf/1707.09058v2) Thm 1.6(i) versus proof before (5.4); [50](https://arxiv.org/pdf/2510.26675v1) Thm 3.1(i), (3.8–11): ordinary affine $-3/r$ support at excess one. On full flat slices one complete line supplies all-null completeness, and global $\beta=0,f>0,N\ge0$ gives weighted null convergence for $-\log f$. No weighted divergence needed for [50], no global Minkowski conclusion from hypersurface splitting. [41](https://arxiv.org/pdf/gr-qc/0007021v2) Cor. 1 genericity, [43](https://arxiv.org/pdf/gr-qc/0703131v1) Thms 1.2/4.1 boundary line, vacuum or A–D and open subset, [44](https://arxiv.org/pdf/2106.09037v1) Thms 1–2 bounded rescaling with zero null curvature; [48](https://arxiv.org/pdf/1704.00353v4) Thm 1 GH and timelike complete; [49](https://arxiv.org/pdf/gr-qc/0401112) Thm 1.1 temporal splitting, not spatial topology.
* [51](https://arxiv.org/pdf/gr-qc/0505103v1) (6–9): multiplying (7) by $K_3$ gives the logistic case for $K_3=\beta,-6K_1=\alpha$; normalize the additive constant before using (9). [52](https://arxiv.org/pdf/2205.01619v3) (21–24), pp.9–10 negative fluid, not vacuum. [53](https://arxiv.org/pdf/2007.14311v2) (21–24), Thm 3.1 positive spatial operator; [54](https://arxiv.org/pdf/2612.37425v1) (67),(69a),(79), Prop. 3.1 (92–97),(119–121), closed $C^4$ scale and regular symmetric state, $I=-H^{(1)}$. [55](https://arxiv.org/pdf/2612.15761v1) (4.1–5),(4.15) reduced Casimir orbit. [56](https://arxiv.org/pdf/2112.15050v2) (19–23), Thm 1(i–iii): $k_2=0,k_1\ne0$, $\alpha=k_1/k_4,\beta=k_3/(2k_4)$, interval solution and zero moments; use a finite earlier switching interval, not the printed future endpoint as a flat-past boundary. [59](https://arxiv.org/pdf/0806.0803v2) Pinamonti Def. 1.1, Lemmas 2.1,2.3–4, Props. 3.1–2: field weight one, test weight three, not a stress law.

Publisher attempts [8](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [13](https://www.sciencedirect.com/science/article/pii/037026938090670X), [14](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [17](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [18](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [28 journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) returned 403. [15] scan not extracted, [16] OCR inadequate for exact coefficients, [19,20] and other unlisted equations unchecked. No priority finding or inference from abstracts.

## 6. Outside journal checks only — not statements of v7

[Dec 30 23:00:02](../../logs/20261230T230002Z.md), first **12512 bytes** SHA-256 `406ea795e0e0de9eec2eba49bf58d89d587bd849329d5582ce7377223c14713a`. I treated this material as separate evidence, not a revision or receipt.

**A15.19i–k.** I checked the [preceding return premise](../../logs/20261230T220002Z.md#L7-L68). At fixed $r_{\rm op}>3,d_\Lambda>0$, the zero-radius limiting polynomial has a transverse oval, not a physical zero-radius solution. In the drift derivative the first three positive binomial terms at .93 already exceed one, giving negative drift derivative. The compensated variable $x_n\exp(-C i_n/B_-)$ loses at least a fixed multiple of $i_n x_n$ per step. Summing squared drift increments gives $i_{\rm end}^2\lesssim i_0^2+x_0(1+i_{\rm end})$, excluding first exit for sufficiently small data. After a positive entry, decay of squared radius is geometric. This must hold in both orientations (reverse the sign of the odd variables); it is not a consequence of a finite run of oscillations.

At the limiting return, $T_*>0$, $L_*<0$, $T_*+L_*/2>0$ by smallness. Integrated increments in return time and log radius have summable errors since $i_\infty-i_n=O(\sum_{j\ge n}x_j)$. Bounded variation within one return gives $a\asymp e^{-p_*u}$ with $0<p_*=-L_* /(2T_*)<1$, so $ae^u\to\infty$, remaining cosmic time comparable to $a$ and affine length to $a^2$. The separation $a\sinh(u-u_*)$ grows like remaining affine length to power $-(1-p_*)/(2p_*)$. No limiting Milne ratio: on fixed short intervals immediately after upward crossings the integral of $w+a/\tau$ stays positive uniformly if $a/\tau$ tends to a positive number. No uniform exponent over data is required.

[57, Sbierski v2](https://arxiv.org/pdf/2312.07443v2), §1.1 (1.1), Defs. 1.2–4, Thm 1.6 and Prop. 2.1 (2.2–3) require full hyperbolic slices, dimension at least two spatially, no particle horizon **and** the exponential limit. For the finite time interval prolong away from the selected end only. The reversed proposition places the open side of the graph strictly before a common interior slice. A sequence converging to a point of the prolonged product and to the graph would therefore converge at a positive time at most that slice time, in the original product, impossible by uniqueness of limits in the original extension. This supplies the Hausdorff check for gluing the whole boundary chart along that open side. A vertical timelike segment then contradicts Thm 1.6; reverse at the other end. A first exit on a broken timelike path suffices. I find the localized argument credible **for the trapped data**, not for arbitrary turns. Incomplete with $G/D/Q$ `0000/1110/0000`, unbounded curvature, no complete-line ANEC inference. Not the tuned bounce.

**A15.20b–c.** I inspected [58, Cesar e Silva et al. v2](https://arxiv.org/pdf/2502.02281v2) (8–10),(13–21) and [60, v1](https://arxiv.org/pdf/2502.02281v1) (15–20), not the publication. Use $+---$, zero mass running and gauge forcing, $y_k=k/a^2$, $\alpha=8\pi G_N c$, $\beta=-16\pi G_N b$ in their notation. Since $\dot y_k=-2Hy_k$, $\ddot U+3H\dot U$ is its flat expression minus $2y_k(\dot H+H^2)$. Thus (16) gives $8\pi G_N(T_{EH}+T_{HD})=-6U+4\Lambda+6\alpha(\ddot U+3H\dot U)+12\beta X(\dot H+H^2)$. Expanding (9) gives the extra density $3(2b-c)y_k^2$ over (20) before rescaling, traceless; matching the open density with (20)'s quarter normalization needs $\rho_{r0}=12(c-2b)$, not needed for trace matching. Applying $\partial_t+4H$ to $6(2b+c)y_kH^2$ gives $12(2b+c)y_kH(\dot H+H^2)$; EH gives $3H(U-2\Lambda/3)/(4\pi G_N)$. Both have the **minus** $HT_i$ convention against the printed positive (18); likewise the flat HD term by differentiating $6bH^4+3c(\dot H^2-2H\ddot H-6H^2\dot H)$. This off-shell comparison does not reverse a zero sum or establish a published erratum. Free counts (9) do not realize negative Euler.

**A03l.18–20.** My independent angular bound in §8 gives $.00527356511<g_m=9/31-1/10-m_1/(2b_*m_3)<.00527356512$ on 680. At fixed Euler $62n$, integer scalar and vector counts force even Majorana count. Replacing $j$ vectors with $d_f$ Dirac and $62j-11d_f$ scalars costs $80j-5d_f$ box units, to be compensated by that number divided by $34560\pi^2$ in the action. Taking $d_f=\lfloor62j/11\rfloor$ minimizes cost, which increases at least 50 per further vector. Least nonzero cost 55 (five Dirac and seven scalars) first falls strictly below the allowance $62ng_m$ at **169** vectors, versus 245 for 62 scalars. At arbitrary Euler total $E$ the loss is $(40n_s/31+285n_M/62)/E$. Through 249 only one scalar and no spinor can fit a nonzero replacement, requiring $E>244.67$ and $E=1\bmod 62$; minimum **249** (four vectors, one scalar). This last comparison varies $\beta$. Positive matter integrals do not evade §2.

## 7. Record boundary and request dispositions

I fetched [public later bytes](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) for Table B.1 plus corner-cert: all **186** listed files matched receipt maps and SHA256SUMS, target names in Challenge and Main, **45** accepted exit-zero digest pairs (22 plain, 23 paranoid). Ordered by recorded start time: 57,58,60,67,71,79,82,85,90–93,98,110,112,120,121,123,128,139–142,146,148,150,152,155,160,161,164,166,167,170,171,176,184–186,188,190,352,355,374,376. [Earlier backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) at receipt level lacks mirror, bag and corner-cert; wide2, wedge, corner-nec-gh and dswave plain only. Lean v4.35.0, one nine-package resolution, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` (input tag v4.35.0 versus Lake commit), comparator Challenge/Main, nanoda on, permitted `Classical.choice`, `Quot.sound`, `propext`. Frozen proof holes are specifications. No repository code executed, proof jobs or independent replay. The recorded order is not private development history; 155 is not approval of the failed monolith.

Public Challenge comparisons: `m2gh-open` 50–64,108–126,181–192,209–237,245–265 same tensors, nonvanishing affine tangent on all reals, AC timelike exclusion, sixteen equations, integrability before sign, one pullback, causal endpoint criterion; `small-curvature` 229–240 real eigenvalues, not derivative or Jordan control; `effective-coupling-wide2` 239–275 rank restriction and pointwise signs, not floors/DEC; `frw-rigidity-kernels` 38–61 conditional I and global II, no end argument; `m2gh-u3-all` 269–282 existential nonnegative vacuum not prescribed optimizer; `wedge-bag` 270–272 all null data not GH; `corner-cert` 23–58 four scalar tests not a chart. Public access is not mathematical verification of every import or analytical bridge.

**For this synthesis only:**

* R23a map pass; b cuts and b.1 shifted ends pass; c conditional §§2–5; d minor P1. R1 partial P4; R2 scales pass; R3 joint test defined, general question open; R4 domains scoped; R5 P2–3; R6 full sphere pass; R7 one synthesis plus technical companions; R8 human open; R9 cosmology only.
* R10a normalization, b flatness, c homogeneous cover pass, d replay open; S01a/.1 scales, b extensions, c no error allegation. R11a [29], b proper image pass, c open; S02a cut failures pass, b no massive inference, c optimum and d broader ranges not established. R12a trace, b mirror, c rank, d optional [46] comparison pass within scope, e open. S03a/.1–2 quantitative floors, b/.3 density and DEC, c/.4 prescriptions, d/.5–6 appendix pass; e/.7 sign recipe not original search.
* R13a isotropy, b/b.1 parity and analytical integration, c named [5,6] editions, e prescribed constant pass, d open. S04a/.1,.4,.5 turn scales and samples, b/.2 prescribed versus tuned, c/.3 constrained neighborhood, d/.6 headings pass. R14a/a.1 both ends, b overlap, c weighted comparison pass. S08a/.1,.4,.7 flat and exclusion pass, b/.2 bracket not sharp, c/.5 and d/.3 signs and dropped hypotheses pass, e/.6,.8 provenance partial. R16a audits not receipts, b genericity, c strip versus complete, d bounded rescaling, e two-point angle, f boundary limits retained. R19a/a.1 global sign explicit, b full splitting hypotheses, c directional/classical distinctions pass; d optional central estimate in body adequate; e partial, f open. R15a–e/S05a–d, R17a–b, R18a–b and R21 belong to separate work; R20/22/24 comparisons only.
* S10a/.2 one reduction, b/.6 regime, c/.3,.10 framing pass; d/.1,.7 ledger P2, e/.8 local key P1; .4 replay open, .5 this role only, .9 literature partial. S11a/a.1 originals open; b/b.1 publication gap, b.2/2a/2b cylinder and perturbative selection limited by OCR, b.3 Jordan and b.4 closed comparison scoped. S12a this digest and calculation only; b P4, c human review required.
* v2M1–8 and P1–4/P5a–e: W overlap, Euler axis, chart factor, cosine, floor tier, lens, bracket, notation, active scale, Casimir, open denominator, species, both vector conventions, control and anti-friction retained. v3P1–2 reciprocal power and global versus relative factor two pass. v3E1–2d overlap/transfer, E4–15 sign windows, orientation, calibration and derivative distinctions retained, E3 history partial. v4M1–5/P1–3 cuts, Euler, bag, joint scope pass; M6/P4 P1 here. v4E1–8 product, distinct budgets and open qualifications retained. v5M1 analytical only, M2/P1 HW3, M3/P4 mirror cutoff, P2 split, P3 U4 pass; M4/P5 P1/P4; P6 scan unchecked. v5E1–11 comparisons retained without independent full interpolation or search replication.
* **v6M1** corrected extrema; **M2** normal probes; **M3** strict-only endpoint codes; **M4/M4a** abstract, static coordinate, real eigenvalues, bracket and spaced TeX products pass. **v6P1** compensation passes, extend P2 here; **P2** logistic precedent, **P3/L1** [50], **P4** round prescription pass; **P5** corrected R24 ranges, remaining P1/P4. **E1/E8** first visits consistent, not new optimum verification; **E2** common kernel of three rank-one terms bounds centered differences, both infinite ramp weights needed, line not splitting; **E3** recipe signs; **E4/E6** U4 extrema; **E5/E7** [55] no line; **E9** III locator; **E10** [56] P3; **E11** R24 lens, Euler and bag ranges; **E12** open §§6.3–8 references and symmetric turn scope pass.

## 8. Attached independent runnable calculation

I ran original isolated Python, standard library only. Reproduce with `python3 -I -` and this block on stdin. This is rational arithmetic and a bounded quadrature, **not Lean**. Assumptions: equations (1),(34),(37), same Euler weight, no extra radiation, rate-one blocks. `probe` differentiates the rational scalar twice before restricting the point. In (37) $q^4 h_B$ and $q^4 y$ have parameter degree at most 16 (each $X,Y$ numerator over $q^2$ has degree at most eight; each differentiation adds at most two to numerator degree). Both vanish at zero. After dividing by $A$ the sixteenth difference vanishes, supplying the missing endpoint exactly. The final controls are Bernstein lower tests in $2000A/37$.

For the means use $x=(1+\cos\theta)/2$ and 1024 equally spaced angles. The half-angle square roots enclose the unordered cosine grid, duplicating both signs with multiplicity. Endpoint displacement in $x$ is below $10^{-27}$. In the complex .035-neighborhood of $[0,1]$, $|x|+|1-x|\le1.07$; the checked controls yield $|q'|\le1080(1.07)^6<1630$, $|q''|\le12(1080)(1.07)^5<20000$, $200<|q|<1060$. Thus $|j/q|<20$, $|(j/q)'|<500$, $|X|<500$, $|Y|<1200$ in rate-one units; all three integrands are below $10^8$. Cauchy's estimate bounds real derivatives by $10^{10}$. The angular strip $|\Im\theta|\le.06$ stays inside since $(e^{.06}-1)/2<.035$. Shifting the Fourier integral to each edge bounds coefficient $m$ by $10^8e^{-.06|m|}$; only nonzero multiples of 1024 alias, costing below $5\cdot10^{-19}$. Including node and integer truncation errors each mean is within $2\cdot10^{-17}$ before display rounding. Output order: two incompatible thresholds per shape; three means, Maxwell sum, field and margin; substitution tests; tail point and two control minima.

```python
from fractions import Fraction as R
from math import comb
rows=[(680,[1000,-820,485,-446,289,-129],2631),(615,[1000,-1069,817,-890,898,-850,550,-194],2212)]
def add(*ps):
    a=[0]*max(map(len,ps))
    for p in ps:
        for j,v in enumerate(p): a[j]+=v
    return a
def prod(*ps):
    a=[1]
    for p in ps:
        if isinstance(p,int): p=[p]
        b=[0]*(len(a)+len(p)-1)
        for j,v in enumerate(p):
            for i,w in enumerate(a): b[i+j]+=v*w
        a=b
    return a
def der(p): return [j*c for j,c in enumerate(p) if j]
def at(p,t): return sum(v*t**j for j,v in enumerate(p))
x=[0,1]; s=[1,-1]
def blocks(k,q):
    j=add(q,prod(-2,s,der(q)))
    c=prod(k*k,q,q)
    b=prod(s,q,q,q,q)
    X=add(prod(k*k,x,j,j),b)
    Y=add(prod(k*k,s,j,q),prod(2*k*k,s,x,der(j),q),prod(-2*k*k,s,x,j,der(q)),prod(-1,b))
    return j,c,X,Y,add(Y,prod(2,X))
def probe(k,q,t):
    j,c,X,Y,U=blocks(k,q)
    val=lambda p: at(p,t)
    y=val(Y)/val(c); u=val(U)/val(c)
    du=(val(der(U))-u*val(der(c)))/val(c)
    ddu=(val(der(der(U)))-u*val(der(der(c)))-2*du*val(der(c)))/val(c)
    box=4*(u*y+(1-t)*((1-3*t-t*val(j)/val(q))*du+2*t*(1-t)*ddu))
    return y,box,2*y/box
from math import isqrt
extra=[(760,[1000,-558,223,-195,109,-57]),(821,[1000,-388,101,-88,38,-24]),(616,[1000,-1080,868,-980,1035,-1008,669,-235])]
for k,q in [(k,q) for k,q,b in rows]+extra:
    y0,h0,c0=probe(k,q,R(0)); y3,h3,c3=probe(k,q,R(3,10))
    assert y0>0>y3 and h0>0>h3 and c0>R(14,100)>R(11,100)>c3
    print(k,round(float(c0),7),round(float(c3),7))
# Cosines at 2^10 equally spaced angles, represented by integer lower and upper endpoints
L=10**35
cs=[(L,L),(-L,-L)]
for _ in range(9):
    half=[(isqrt((L+a)*L//2), min(L,isqrt((L+b)*L//2)+1)) for a,b in cs]
    cs=half+[(-b,-a) for a,b in half]
assert len(cs)==1024 and max(b-a for a,b in cs)<10**8
nodes=[R(L+a,2*L) for a,b in cs]
for k,q,t in rows:
    n=len(q)-1
    controls=[sum(R(q[i]*comb(j,i),comb(n,i)) for i in range(j+1)) for j in range(n+1)]
    assert min(controls)>=262 and max(controls)<=1000
    assert all(abs(n*(a-b))<=1080 for a,b in zip(controls,controls[1:]))
    j,c,X,Y,U=blocks(k,q)
    def means(z):
        def f(p):
            ans=0
            for v in reversed(p): ans=ans*z+v
            return ans
        C=f(c); m=f(q)*f(Y)/(k*C)
        return [int(10**23*w) for w in (m,m*f(X)/C,m*f(U)/C)]
    A,B,D=[R(sum(a),len(cs)*10**23) for a in zip(*(means(z) for z in nodes))]
    rate=R(t,10000); v=R(9,31)
    M=lambda loss: -2*A+4*rate*(v-loss-R(1,10))*D
    gap=v-R(1,10)-A/(2*rate*D)
    print(k,*(f'{float(w):.12f}' for w in (A,B,D,M(0),4*rate*(v*D-B),gap)))
    if k==680:
        for cost,counts in [(80,(244,245)),(55,(168,169))]:
            print(cost,*(f'{float(M(R(cost,62*j))):+.11f}' for j in counts))
        print('4+1',f'{float(M(R(40,31*249))):+.11f}')
def controls(values):
    # Recover a degree <= n polynomial in t=i/n by forward differences
    n=len(values)-1; a=[0]; term=[R(1)]
    for i in range(n+1):
        a=add(a,prod(term,[values[0]]))
        term=prod(term,[-i,n],[R(1,i+1)])
        values=[b-a0 for a0,b in zip(values,values[1:])]
    return [sum(a[i]*R(comb(j,i),comb(n,i)) for i in range(j+1)) for j in range(n+1)]
for point,sign in [(R(0),1),(R(3,5),-1)]:
    signs=[]; losses=[]
    for i in range(1,17):
        A=R(37*i,32000)
        q=[v+R(b,2000)*A+R(c,100)*A*A for v,b,c in zip([1,0,0,0,0],[-7400,16180,-2174,-1880,389],[-415,668,5020,-2246,-4027])]
        y,h,_=probe(1,q,point)
        factor=at(q,point)**4/A
        signs.append(sign*h*factor); losses.append((2*y+h/4)*factor)
    def lower(v):
        # t=i/16, i=0 supplied by degree <= 15
        zero=sum((-1)**(i+1)*comb(16,i)*w for i,w in enumerate(v,1))
        return min(controls([zero]+v))
    assert lower(signs)>0 and lower(losses)>0
    print(point,round(float(lower(signs)),7),round(float(lower(losses)),7))
```

Observed output:

```text
680 0.2028101 0.0777758
615 0.1407859 0.0743159
760 0.3849208 0.0910863
821 0.6835211 0.0837241
616 0.1612903 0.1076531
680 0.022907909183 0.083387904597 0.235259857697 0.001305668666 -0.015877196341 0.005273565112
80 -0.00000362522 +0.00000171883
55 -0.00000167687 +0.00000605890
4+1 +0.00002266582
615 0.032990314871 0.133449866796 0.344716764353 -0.007931216216 -0.029526489306 -0.026003527791
0 76.256 1.504
3/5 31.4890778 1.8452973
```

**Decision:** minor revision for the local-law synthesis; hold external submission. This agent review does not certify the other review role, the historical proof pipeline, or physical validity. Require independent human QFT-on-curved-spacetime review.
