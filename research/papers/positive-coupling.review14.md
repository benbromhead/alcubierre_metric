# A03 / R12 · Physical-relevance review 14 · v8

<!-- review: physics be56af70e3856b158054116a3579d439e9fe5b2e0f1d7e493212eb14eed4db5a -->

## Abstract and decision

**Independent agent verdict: retain as technical evidence for the exact local law; revise cross-references and interpretation; hold submission.** This is not peer review. I computed the SHA-256 in the marker on [v8](positive-coupling.md). Its negative integral is the Einstein integral on a complete achronal null line. It survives the natural extensions, as do residual DEC on round slices and only NEC and SEC on the mirror. The recorded chart conclusions span $7\le r\le28$; the continuation through all $r\ge7$ is additional. In the original three rows $.006575\le\inf F<.040$, $\mathcal B>1.8$, $D_1>1.29$, $D_2>3.86$; the 12-scalar, one-vector trace match gives $c\ell_P\simeq1.98142$, $R(0)\ell_P^2\simeq113.13$. Neither small-and-slow cut survives. On 667 the Maxwell-assigned matter integral changes sign near $u=.025464805$ despite $f_g>.515$ on the explicit segment; inverse weighting does not. The varying family has a growing homogeneous **limiting** metric mode despite $F>0$. No inference of controlled semiclassical violation or stability. Require a human QFT-on-curved-spacetime specialist and independent replay.

**Locks.** SHA-256 prefixes: [requests](../../logs/003-review-requests.md) `f7b883ed0645`, [six-draft](../../logs/002-six-draft-review.md) `4003a69e8c58`, December 30 [09](../../logs/20261230T090002Z.md#positive-coupling-review) `435f4c61306f`, [10](../../logs/20261230T100002Z.md#L133-L143) `79e525476347`, [23](../../logs/20261230T230002Z.md#L146-L159) `87dd99e09f68`. I hashed the original checkout's v7 `61da4ee8d9611324b05f3a174760c7e82422fb6c3720721880d5cd6d9e6859f7`; [11](positive-coupling.review11.md) `eafcf8546253`, [12](positive-coupling.review12.md) `b10a35768c70` address those bytes. Reports 1–10 in order: `f84e690d6f5d dc0461a864ee 26cae60d36f4 dc2acfd5097b 021cdc38de1c bfa33865fb5e 75aadba55640 49d1f61e72e6 48cdd048d95a 0362d8485a32`. The [synthesis](frw-anec-classification.md) in both locations is now v7 `e394562d5e7a3c80f9d5b5a00ff731de05a7132c7613cc19a0deeace3a05ce35`.

| Symbol | Meaning here |
|---|---|
| $G_N,\ell_P;G,T^Q,S_{\rm cl}$ | Newton constant, Planck length; Einstein total, specified curvature stress, residual $G-T^Q$ |
| $e,\xi,b_0;\alpha,\beta$ | Normal sign, proper coordinate and warp $(-1,t,a)$ or $(+1,s,b)$; closed coefficients, actual coefficients $-e(\alpha,\beta)$ |
| $H,U,X,Y,W$ | Log warp derivative, $b_0^{-2},H^2+U,\partial_\xi H-U,Y+2X$; bars divide curvature quantities by $c^2$ |
| $P,\mu; f,F,f_g$ | Schouten and metric coefficient; net scalar, net null-Ricci, gravity-only multipliers |
| $c,u,B,r;K,q,x,z$ | Inverse length, $-\alpha c^2,\beta c^2,B/u$; profile constant, polynomial, $\tanh^2(c\xi),1-x$ |
| $\rho,p,N;\varphi,V$ | Closed residual density, pressure and sum; realizing canonical field and potential |
| $\eta,L,\ell,k,v;\mathcal B,D_j$ | Conformal coordinate and width, affine parameter and tangent, reciprocal warp; §4.5 amplitude and global variations |
| $C_r,C_{r,\max},C_Q,w$ | Added radiation constant, residual ceiling, model onset, fractional mixing weight |
| $a_q,p_q,Q_q,\mathcal M,\mathcal H,\Delta$ | Assigned box term, $-a_q/\beta$, assigned field tensor, residual plus field, residual box response, $Bp_q-u$ |
| $I_{\mathsf T},m_Y,m_{XY},m_{WY},\Delta_*$ | Integral of indicated tensor in $\pi c^2$ units; means of $\bar Y,\bar X\bar Y,\bar W\bar Y$ with $d\eta/\pi$; $m_Y/(2m_{WY})$ |
| $n_s,n_D,n_v,E_{\rm list},\lambda_g,\alpha_{\rm KM}$ | Real scalar, Dirac and vector counts, Euler count, full gravity action coefficient, [19] stress freedom |
| $\sigma,\gamma,\psi$ | Dimensionless linearized exponent, inverse-weight power, corresponding weight on the reciprocal scale |

## 1. Findings on these bytes

**R12v8P1 · §§4.5, 6.1–3, physical qualification.** Neither positive multiplier tests even homogeneous stability. A useful sharper distinction is available without invoking order reduction. Freeze the reconstructed potential **for one member**. At its expanding end the closed equations have a limiting equilibrium $U=0,H=c,\dot H=0,\dot\varphi=0,V_{,\varphi}=0$, $V=3c^2(1-B)$. This is a boundary point in the variables with $\dot U=-2HU$, not another closed universe of infinite radius. Set the linear $U$ perturbation to zero (invariant subspace). For $\delta H/c\propto\exp(\sigma ct)$ one has $\delta\bar X,\delta\bar Y,\delta\bar W=(2,\sigma,4+\sigma)\delta H/c$ respectively. Scalar density and null sum have no linear perturbation there. Equation (4) gives
$$
\frac{\delta\rho}{6c\,\delta H}=1-2B+u(\sigma^2+3\sigma),\qquad
\delta N=-\sigma\,\delta\rho/3 .
$$
Thus this mode passes the linear **constraint and pressure equation**, not just a trace test. The scalar equation separately gives $\sigma^2+3\sigma+2=0$ for its own modes. The metric mode has no growing root for the finite rows or stated 667 rates ($2B<1$). On §6.1, $(1-2B)/u=-11/5+57u/4<0$, so the positive root runs from about $.5460633$ to a limit $.6095023$, even as $r\inf F\to.9$. The physical growth scale is order $c^{-1}$. This is an exact limiting linearization of the unreduced law, **not** a nonlinear theorem for the bounce, a calculation of inhomogeneous modes, or a perturbative EFT instability. It qualifies the use of “non-tachyonic” based on $\alpha$ alone in [R23 §§1.1, 4.3](frw-anec-classification.md#L55). Compare [3, (27)–(35)] below: the constant-$H$ equation already has this mechanism. No novelty claim.

**R12v8P2 · §§6.6–7, specify the weight before frame interpretations.** V8's inverse weight and sign are right. It is not automatically the weight obtained by changing both the metric and affine parameter. In fact on the stated short strips there is a stronger identity. Assume $f_g$ smooth, bounded above and away from zero with the stated exponential ends. Put $\psi=f_g^{(1-\gamma)/2}$. Then
$$
\int \mathcal M_{kk} f_g^{-\gamma}d\ell
=-2\int [\partial_\eta(v\psi)+v\psi\tan\eta]^2d\eta
+\left[\frac{(1-\gamma)^2}{2}-\gamma\right]\int\frac{(\partial_\ell f_g)^2}{f_g^{1+\gamma}}d\ell .
$$
Indeed $Y=-v(v_{,\eta\eta}+v)$; integrate $-2Y\psi^2$ by parts, complete the square for $v\psi$, and use $d\ell=v^{-2}d\eta$. The term from $-\partial_\ell^2 f_g$ costs $-\gamma$ times the last integral. Boundary terms vanish; $v\psi$ cannot be a nonzero cosine at both short ends. Hence strict negativity throughout $[2-\sqrt3,2+\sqrt3]$, including 1 **and 2**, but no sign rule at 0. For example if one formally maps $g\mapsto f_g g$, $d\ell\mapsto f_g d\ell$ and the covariant stress to $f_g^{-1}\mathcal M$ (metric variation holding the rescaling field fixed), its affine integral uses power 2. This calculation does not assert that a renormalized field transforms by that rule or turn either weighted test into [1]. Keep the abstract's “only” local to the compared diagnostics.

**R12v8P3 · §§6.4–7, scope of “no load” and “first”.** A *transfer* $S_{\rm cl}\to S_{\rm cl}-T_{\rm rad}$, $Q_q\to Q_q+T_{\rm rad}$ leaves $\mathcal M$ **identical**. Consequently the constant-split obstruction survives this transfer for the sum, and for the assigned field while the new residual obeys NEC. Beyond the ceiling the latter inference fails. An independent addition without the corresponding subtraction is different. The manuscript's “does not cover extra radiation” should distinguish these operations. Likewise retain “with this replacement” at 631. For general mixed lists at fixed Euler count on **667** I find **434**, not 631; allowing different totals the first Euler weight is **683** (§3). This is an extension, not a contradiction of the restricted claim.

**R12v8P4 · §1 and bibliography, editorial correction.** The live synthesis link labeled v6 points to v7. Its §§4.3, 5.1, 6.1 and Appendix A agree on the scoped comparison; R23 §5.1 does not classify the transferred model above the residual ceiling. Its §4.3 still uses a dimensionally mixed short length, unlike the repaired §5 here. Its Appendix B anchors the coupling paper at v7, not these bytes. Update or pin both directions on release. Table 3's preamble still suggests Maxwell-only while the assigned row now correctly says arbitrary constant $a_q$. References 21–25 are topic labels, not the article titles; replace them with the titles below and pin [24] v2. These issues do not alter the chart result.

## 2. Signed reduction, domains and size

With slice curvature $-e$, $\Gamma^\xi_{ij}=-eH g_{ij}$ and $\Gamma^i_{\xi j}=H\delta^i_j$ give normal sectional curvature $-e(X+Y)$ and tangential $-eX$. The mixed Ricci eigenvalues are $-3e(X+Y),-e(3X+Y)$, $R=-6eW$, $P=-eXg/2-Yd\xi^2$. The slice Hessian multiplier is $eH\partial_\xi R$; the two normal curvature entries in (1) are $-6H\partial_\xi R-18eYW,3eX^2$. Therefore the residual normal entry is $\rho$, the slice multiplier $-ep$ and the null sum $N$ from (4) for either reversal. The code contracts these blocks separately. The identity $\partial_\xi X=2HY$ gives conservation $\partial_\xi\rho+3HN=0$ even at rest; isotropy gives the spatial equations. For the general rank test the mixed Ricci base is $2\mu+R/6$, not $\mu$. The square of a rank-one operator equals its trace times itself, also for a null covector. Hence $H^{(3)}_{kk}=-4\mu R_{kk}$. The common kernel for three remainders gives the second-difference bound without differentiating the factors. In §2 the sign of the mixed derivative is plus. With the relaxed test, completing the entire square costs $(2\omega_b^2+\omega_b)/L_b^2$ per ramp length; both tails cost at most $6/L_b$. Polarization kills the screen matrix and the two divergent tails exclude nonzero $f'/F$ by the reciprocal inequality. This is one line, not global splitting.

**Round.** With $d\ell=a\,dt$, $G_{kk}=-2Y/a^2$, the warp floor gives completeness of the line and $2L\|Y\|_\infty$ bounds the absolute integral. The first square in P2 with $\psi=1$ gives strict negativity. Each designated arc realizes full round distance below $\pi$; an absolutely continuous timelike competitor has insufficient spatial length. Other rays hit the omitted equator in finite affine time, and diamonds can approach it. This is a proper open domain, neither complete nor globally hyperbolic. On the full sphere, the spatial speed bound gives Cauchy slices. Conservation of $a^2$ times spatial speed and the signed geodesic norm bounds velocities on finite affine intervals. Compact spatial slices then give continuation for every causal type. Timelike completeness plus global hyperbolicity supplies [14]'s $C^0$ obstruction. Local signs are homogeneous, not obtained by the cut.

**Static.** The sector straight line has $d\ell=b\,ds$ and the same integral. The lost horizon at $y=\infty$ costs finite $\int_1^\infty y^{-2}dy$ for a different fiber ray, whereas diamonds escape toward $y=0$. With unwrapped AdS time the optical spatial embedding in $S^3$ still realizes the short central arc distance. A center diamond of duration four can approach $\chi=\pi/2$, so this extension is not globally hyperbolic. In the parameter with rate $b^{-2}$ the fiber obeys the global linear ambient quadric equation with constant signed speed. The warp floor bounds this rate and the normal velocity, giving complete geodesics. A finite exiting segment in a convex normal neighborhood excludes a connected same-dimensional proper $C^2$ extension. No $C^0$ claim here. Periodic time or boundary dynamics are not interchangeable with this cover.

| Family, also after sign reversal for the first three | $\inf F$ | $\sup 2\beta X$ | $\mathcal B$ | $D_1,D_2$ |
|---|---|---|---|---|
| 10–28 | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40],(3.86,4.28]$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33],(3.76,4.15]$ |
| Varying | $u(9/5+57u/4)$ | at least $2B$ | at least $3B$ | $>26\sqrt B/11,>108B/11$ |
| 667 explicit segment | $>.02$, below $.1$ | not optimized | $>2.08$ | $>1.31,>4.005$ |

These are bounds for each member, not fitted extrema. Use $|\alpha R|$ and absolute mixed Ricci spectrum times $\beta$; use $\beta^{j/2}\|\partial_\xi^jY\|_\infty/\|Y\|_\infty$, zero only by convention for identically zero input. The normal waist witness works where a tangential shortcut fails. The varying floor is unattained by the strict divided numerator, and $F\ge1/500$ through the inclusive cutoff $455.016<r_*<455.017$ by solving the quadratic. None passes either $(.1,.1,.01)$ or $(9/11,.1,.1)$, including radiation reallocations, replications and the weak 667 contacts (weaker $D_1>1.29,D_2>3.93$ on the zero segment). No unrestricted small-and-slow result. At $.30$ the compensated inequality fails even crediting $F N$: the finite quadratic controls are below $-.00012$ after normalization by $c^2z$, and the varying test is below $-120u^3$. Opposing slopes hold on $.30$–$.31$ with orientation reversed on the varying recipe. These are not tests of $f_g$.

For the local acceleration test $n_R\ge0$ gives $s_R>n_R/3$ and $3s_R+n_R=\beta R$. Maximizing $1-F=(1-1/r)s_R-(1+1/r)n_R/3$ sets $n_R=0$ if $r>1$, with threshold $\max(3,r)/[2(r-1)]$. The density at contact tends to $3s_R/8$ in units $\beta\rho/3$; the free third rate derivative fixes $N=\rho$. A strict minimum needs $n_R>0$, not equality at the limiting bound. Globally, §5's half-floor requires the full round axis, global residual NEC, a line, $\alpha<0$ and $C_\star=2\beta+4\alpha>0$. Strict excess $C_\star X>1/2$ would persist in the expanding orientation and force finite-time blowup. The resulting angular bound gives $C_\star\Xi\le3$ nonstrictly. The end length $v/(2\sqrt{\sup X})$ yields the divergent $1/v$ contradiction, then reflection forces the cosine. Neither this nor the local event bound follows from a gravity-only half-floor.

## 3. Matter, allocation and contacts

**Normalization.** With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, multiply stresses by $8\pi G_N$. Traces $-6\Box R,E_4/2$ give $8\pi G_N(d_{\rm GP},2a_{\rm E})$. In $\ell_P^2/(360\pi)$ units: real scalar $(1,1)$, Dirac $(6,11)$, Majorana $(3,11/2)$, Maxwell $(-18,62)$ or $(12,62)$. Inverse-metric variation of the full $\lambda\int\sqrt{-g}R^2$ gives $-\lambda H^{(1)}$ per volume, so $\Delta\alpha=-96\pi G_N\lambda$ with the matter sign. On gravity $\alpha=a_q-96\pi G_N\lambda_g$; count once. Twelve scalars plus one vector give $(-6,74)$ versus $(24,74)$; subtracting 30 units takes $+1/(1152\pi^2)$. At the first assignment $a(0)\simeq.3432\ell_P$. Replication divides the rate by square root count and Planck curvature by count but leaves the table costs unchanged. Neither prescription supplies the mirror's negative Euler weight.

**Reference.** Isotropic conservation at fixed trace leaves a difference of density proportional to $a^{-4}$. The static reference $3(\alpha+\beta)/a^4$ gives 132 versus 222 vector units; 90 is a local subtraction difference, not extra radiation. [19] gives $I_{\rm KM}=-H^{(1)}$ and trace coefficient $6\alpha_{\rm KM}+1/(2880\pi^2)$. With $\beta=n_sG_N/(360\pi)$ choose $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$ per copy, or zero and $\lambda_g=n_s(1+1/r)/(34560\pi^2)$. Only the former assigns the whole net curvature term to the field. [19, (119)–(121)] fixes a vacuum convention. The full conformal strip is causally convex in the cylinder. [25] transports the microlocal condition, not a finite subtraction. Restricting observables is distinct from applying a globally hyperbolic theory to the hemisphere alone.

The normalized constant harmonic adds $\cos(\eta-\eta')/(2\pi^2)$ to the cylinder two-point function for one number quantum, a smooth bisolution difference, not the pure quasifree ansatz. The position square and mixed time derivative each increase by $1/(2\pi^2)$ at coincidence. The improved density [20, (6)] combines time terms into half the square of $\dot\phi_{\rm field}+H\phi_{\rm field}$; spatial curvature gives the other oscillator half. Thus $\delta\rho_{\rm physical}=1/(2\pi^2a^4)$, integrated energy $1/a$, $C_r=4G_N/\pi$, $C_r/\beta=1440/n_s$. A mixture can have an arbitrarily small positive expectation. No vector or mirror state, fluctuation estimate or controlled backreaction follows.

**Residual.** At strict $N>0$, $\partial_\xi\varphi=\sqrt N$, $V=-e(\rho-N/2)$ give exactly the residual, with conservation implying the scalar equation. Inverting in $\sqrt z$ gives regular ends with $V''\to-2ec^2$. The null margin vanishes there even though $\rho/c^2\ge3(1-B)\ge1.9446$ on the five rows. Transfer reduces the null sum by $4C_r/(3a^4)$ and reduces pressure, so NEC still suffices for DEC. Minimizing $3a^4N/4$ sets the residual ceiling. In contrast, model density and density minus pressure are positive and $a^4(-2Y-N)$ is minimized at the center on the finite rows. I obtain $.472016415$ to $.641597646$ rounded for $C_Q/\beta$. On §6.1 the strictly positive end coefficient of $Y/z$ defeats any finite $O(z^2)$ correction. No joint NEC interval.

The fraction uses $w=\theta B_1/B$, not $\theta$. The ten endpoint floors in ppm are below. On 760 the exterior probes exclude weights outside $.737$–$.739$, all other rows fail 8875, and within the window the increasing interior minimum on $.10$–$.11$ competes with a decreasing center. Other candidates exceed **8876** or lie on the initial increasing segment. I find center ppm $8875.341471376$ and $8875.341471370$ rounded at the crossing bracket; the first integer for this unit is 162248, with $c\ell_P\simeq.046156$, $R(0)\ell_P^2\simeq.049177$. At a nondegenerate zero of squared velocity $n_*$ the differentiated equation gives $\dddot n_*/\ddot n_*=-9H$. Multiplication by $a^4$ adds $12H$ to this ratio. The positive turn test rejects the competing interior contact even at DEC. A simple center zero in $x$ allows odd velocity and an even field invertible in $t^2$; reflection fixes a single returning potential. Hence a supremum, not a maximum, for the smooth unforced scalar at varying potential. Both interior and exterior unit probes pass; the scalar interval is $(w_-,w_+]$ versus closed for energy. No claim about forced fields.

**Global pointwise tests.** NEC/WEC/DEC/SEC order; 0 means fails somewhere. Same results on the natural extensions. A negative null contraction excludes the other three by continuity.

| Tensor | Bits | Scope |
|---|---|---|
| $G$, $T^Q$, nonzero signed pieces separately | 0000 each | Both branches; $T^Q_{kk}\le G_{kk}<0$ somewhere; individual responses change sign |
| Closed residual / mirror residual | 1110 / 1001 | Scalar same when realized. Closed vacuum tails violate SEC; mirror density $p<0$ there, pressures $(\rho,-p,-p)$, SEC uses $N,\rho-p$ |
| Positive radiation, zero tensor | 1111 each | Non-strict tests |
| Transferred residual through / above ceiling | 1110 / 0000 | Closed; equality does not imply reconstruction |
| Enlarged model before / from onset | 0000 / 1110 | Finite rows; vacuum tail persists |
| Enlarged varying model | 0000 | Any finite nonnegative transfer |
| $Q_q$, $\mathcal M$, nonzero $T^Q-Q_q$ | 0000 each | Fixed Euler, any constant box split, zero transfer; P3 covers transfers retaining residual NEC |
| Tuned net-field unit or alternative unshifted-field unit | 0000 each | Feasible 760 weights: sum 0000, residual 1110, compensator zero or 0000 when nonzero |
| De Sitter comparison, $\beta>0$ | 1110 total and model | Residual vacuum $3X(1-\beta X)$ gives 1110, 1111, 1001 for positive, zero, negative |
| Independent unspecified state, boundary stress, omitted corrections | ???? | Unknown, not refuted |

**Assignments.** The residual box part is $\alpha\mathcal H$, $\mathcal H=4WY+2(\ddot W-H\dot W)$. The difference contributes $-(\alpha-a_q)\mathcal H$, i.e. $59/31$ times the original at ten and Maxwell. The integrated affine Hessian gives the zero end difference of $\dot W/a$. Thus
$$
 I_G=-2m_Y,\qquad I_{Q_q}=4B(p_qm_{WY}-m_{XY}),\qquad I_{\mathcal M}=4m_{WY}(\Delta-\Delta_*).
$$
The mean of $\bar Y^2$ gives $m_{WY}>2m_{XY}$; integrated calibration gives $m_{XY}\ge0$. Strict integrated residual puts the matter zero before the field zero. The gravity-only multiplier $1-2\Delta\bar W$ clears the respective Maxwell floors $.424,.4,.515$ and lower $p_q$ helps. At fixed dimensional $\beta$ and net ten, one vector on 680 versus 615 requires $c\ell_P\simeq2.19074$ versus $2.00874$ and $\lambda_g=-59/(172800\pi^2)$. The means below recover opposite matter and equal field signs across those shapes. This is not an occupation change. Pointwise $\Delta\mathcal H/c^4\ge2\bar Y$ would require $\Delta>.14$ and $\Delta<.11$ from $x=0,.30$ on each finite row, **also on 667**. On §6.1 the probes $0,.60$ force $\Delta>-1/4$ and $\Delta<-1/4$. These contradictions do not assume $f_g>0$. The [convex hull](../../logs/20261230T230002Z.md#L150-L159) is not a v8 claim; I do not certify it or transfer residual, floor or field conclusions to it.

**Rates and mixed lists.** The 667 affine restrictions have distinct upper contacts ($x\simeq.801808$ at ten and $.805598$ on the zero locus). The lower quotient after removing $x$ is positive. For both upper contacts $M=P_N$ has $M''>0$ and $2xzqM'''+[3(1-2x)q-42xzq_x]M''>0$ in $x$, inconsistent with the cubic condition without radiation. Both scalar intervals retain only the lower endpoint of the weak pair. At a zero-locus contact the fixed-ratio null test has nonzero intercept, so it cannot hold on both sides. The explicit rates straddle the unique zero with strict slack. The dimensional integral is not affine.

At common $-18$ the maximum $p_q$ is $9/31$. At fixed $E_{\rm list}=62n$, replacing $j$ vectors requires even Majorana count. Cost $80j-5n_D$ is minimized at $\lfloor62j/11\rfloor$ Dirac and leftover scalars, increasing at least 50 per further replacement. Minimum 55 means five Dirac plus seven scalars. Increase $\lambda_g$ by cost divided by $34560\pi^2$. The **loss** from $9/31$ must be below $.005273565112$ (rounded) for positive 680 matter at ten or $.002046981597$ (rounded) for both signs on 667 at ten. The latter is $9/31-.1-\Delta_* /(10u_{\rm hi})$; the upper edge in $p_q$ exceeds $9/31$. Thus for cost **80** I get 245 and 631; for **55**, 169 and 434. Without divisibility by 62 one scalar costs $40/31$ and one Majorana $285/62$ before division by the Euler total. Through the candidates 249 and 683 two scalars or even one Majorana cost too much. Hence the first $62n_v+1$ exceeding $(40/31)/\text{loss allowance}$ decides. Different totals change $\beta$ and the Planck scales. These additional comparisons are not universal species bounds or formal results.

## 4. Primary-text checks

I opened the texts (including scans), not just abstracts. Numbers 1–25 follow v8; 26 is additional. SHA-256 prefixes are for the retrieved PDFs.

1. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2#page=2) `1204eaeeb0c6`: Condition 1 and following pp. 2–3: full self-consistent semiclassical system, complete achronal geodesic, curvature well below Planck. Neither a compensated assignment nor a species rescaling verifies this.
2. [Urban–Olum](https://arxiv.org/pdf/0910.5925v2#page=8) `4afa2aac9961`: §III (37)–(42): small localized prescribed conformal perturbation, dropping cubic terms, not a solution with this residual.
3. [Cesar e Silva–Shapiro](https://arxiv.org/pdf/2012.10554v2#page=8) `67b6960e8aef`: (6)–(8), after (14), (27)–(35), pp. 4, 6, 8–9: local freedom and flat radiation-free constant-rate perturbation. Matching their density with $M_P^2=1/G_N$, $\beta=-16\pi G_N b_{\rm CS}$ and $\alpha=8\pi G_N c_{\rm CS}$ gives exactly the P1 coefficient in (32). I use no small-$\Lambda$ approximation (30) and no curved density identification.
4. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1#page=9) `ecd5ce6c5f3b`: (2.13a,b), (4.1)–(4.3b), pp. 9, 14–15: same first tensor, reversed third with plus prefactor, vector +12. Homogeneous isotropic closed case, vacuum plus radiation; not a boundary state.
5. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2#page=6) `1369f32df130`: (2.6), Theorem 3(b), (4.2)–(4.3), pp. 4, 6–7: full positive all-time twice differentiable scale, Einstein equation and bounded scalar polynomial invariants; bounded curvature blocks, warp floor and finite height give convergence of both integrals, not by themselves negativity.
6. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2#page=2) `d9cfe15edcdb`: (2)–(4) and following paragraph: changing normal sign reverses potential and slice curvature; the two extra coefficient flips require a separate check.
7. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3#page=10) `6cc805557b48`: (2.2), (3.1)–(3.9), §3.1 n. 6 and after (3.9), pp. 5, 8–11: traceless state term, Majorana count, −18, finite shift; AdS slices excluded from horizon restriction.
8. [Barceló–Visser](https://arxiv.org/pdf/gr-qc/0003025v2#page=5) `6cbfa4dff875`: §2.3 (2.8)–(2.11): nonminimal scalar and boundary terms; not a positive product of two unrelated slopes.
9. [Nakayama](https://arxiv.org/pdf/1211.4628v1#page=4) `bee6789aae3c`: (2), (13) and adjacent text, (16)–(18), pp. 2, 4–5: flat slicing and box subtraction. No assertion of a published error.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2#page=13) `64096ee0c237`: (2), (16), (18), (25)–(27), n. 6, pp. 7, 13, 17: KR width plus π versus reflected double width; no finite curvature-square addition in exterior equation, separate thin-wall junction.
11. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4#page=7) `7260b86c383a`: (2.3)–(2.9), (2.15)–(2.16) and following text, (2.27)–(2.28), pp. 7–8, 11: Dirac, −18 zeta or point splitting versus +12 dimensional; vacuum constant half their counterterm parameter; closed de Sitter, width π.
12. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=13) `ccde53248f8e`: (2.3)–(2.5), (3.5)–(3.14), pp. 7, 13–16: cylinder Casimir included in the reference, division by expansion at (3.8). Substitution into (3.12) retains minus, not the plus printed in (3.14); no journal inference.
13. [Santos–Rebouças–Alcaniz](https://arxiv.org/pdf/0807.2443v2#page=2) `55976ff2cced`: (1)–(7), pp. 2–3: Jordan equation form with $R-\alpha R^2/6$ in v8 conventions. Printed flat scalar has opposite sign; additional focusing tests not residual inequalities.
14. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353#page=1) `069c6f4bcb1c`: Theorem 1, at least twice differentiable, time oriented, timelike complete and globally hyperbolic. Not just one complete line.
15. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) `5618b4f41f52`: p. 3730 §§V–VI: quantum origin alone does not select genuinely small higher-derivative terms.
16. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) `61b0ad05165a`: pp. 3314–15 (26)–(29), §V: first-order constrained flat vacuum, nonnegative quadratic energy, explicit cosmological-constant qualification.
17. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) `c57d14a515a0`: pp. 1954–55 (3)–(10), 1957–58 (32)–(39): particle-free comparison; only the brackets of (9) give $2H\dot W-YW,X^2$, hence $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. The perturbative (38) uses the shifted constant (37), not (10). At unit static radius and $\Lambda=3$ the leading spatial defect is $2g_{ij}$; printed time components $-18,-6,3$ give $-2\beta_S$ after division, unlike (9). The single Ricci–Riemann contraction in (4) and [12] (2.4) leaves a Ricci-square trace term. No off-shell or lapse-action equivalence inferred.
18. [Starobinskiĭ 1981](http://jetpletters.ru/ps/1520/article_23236.pdf#page=1) `6e45a5689085`: pp. 438–439 (1)–(4): signature +−−−, overall minus in (2), photon weights 62, −18, nonlocal perturbative contributions. Not the 1980 original.
19. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1#page=19) `9171a6f75159`: (59)–(63), (67), (69a), (79), (90), Proposition 3.1 (92)–(96), (119)–(121), pp. 13–16, 19, 22. Full closed $C^4$ interval, sufficiently regular homogeneous isotropic massless conformal field. Pure quasifree representation for reference; static coefficient already includes $18\alpha_{\rm KM}$.
20. [Sanders v2](https://arxiv.org/pdf/2007.14311v2#page=6) `2480881aed50`: (6), (24), Theorem 3.1 (32)–(33) and §4 static subtraction, pp. 2, 5–7, 12. Improved density, positive mass squared plus curvature term (one here); static symmetry is stronger than spatial symmetry.
21. [A new derivation of singularity theorems with weakened energy hypotheses](https://eprints.whiterose.ac.uk/id/eprint/155342/8/Fewster_2020_Class._Quantum_Grav._37_065010.pdf#page=11) `b70b72d65ae1`: (22)–(25), journal pp. 9–10: initial submanifold shape term absent with fixed endpoints, opposite screen kinetic sign.
22. [The Penrose singularity theorem, MOTS stability, and horizon topology in weighted spacetimes](https://arxiv.org/pdf/2510.26675v1#page=9) `5f11c5c33030`: (2.8), Theorem 3.1(i), (3.10): positive finite excess, global weighted sign, ordinary null completeness and a line. Excess one and weight $-\log f$ give residual divided by $f$ at zero Euler coefficient. Not an incomplete-chart inference.
23. [Curvature-dimension bounds for Lorentzian splitting theorems](https://arxiv.org/pdf/1707.09058v2#page=4) `9ef709aeb7bb`: Theorem 1.6(i), following paragraph, proof before (5.4) p. 20: printed positive-excess clause versus weighted completeness used in the conformal step.
24. [On single scalar field cosmology](https://arxiv.org/pdf/1301.1174#page=19) `a18a1011907b`: §8 (113)–(116), pp. 19–20, v2: returning fields and branching Hubble function, not the cubic radiation-subtraction condition.
25. [Conformal generally covariant quantum field theory: The scalar field and its Wick products](https://arxiv.org/pdf/0806.0803v2#page=6) `58d76eedcc2a`: CLoc definition p. 4, Lemmas 2.1–2.4 pp. 6–8: oriented globally hyperbolic conformal image and microlocal transformation. No boundary or renormalization prescription.
26. [Cesar e Silva–Oliveira–Shapiro v2](https://arxiv.org/pdf/2502.02281v2#page=7) `60f2656b1001`: (9), p. 7, and (25)–(26), p. 11: same relative Dirac weights and distinction between scale and logarithmic perturbations, not a stability proof for these closed solutions.

**Unchecked.** Publisher PDF requests returned 403 for [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [correction](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), [Anderson II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [Parker–Simon journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339); [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) returned HTML, not the article equations. Neither [12] nor [18] substitutes. No priority clearance.

## 5. Public statements, limits and chronology

At [the public pin](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) I fetched the three checksum files, all 48 listed inputs and three receipt files. Every digest matched both maps. I compared read-only project and root status to the recorded locks, hashes, times, IDs, exit codes and kernel lists. **No Lean, build, axiom audit or comparator execution.** SHA-256 prefixes in Challenge, Main and receipt order:

| Frozen root and proof | Hash prefixes | Recorded plain / paranoid, accepted exit 0 |
|---|---|---|
| Closed [274–278](../proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278), [8612–8630](../proofs/anec-effective-coupling-wide/src/Main.lean#L8612-L8630) | `27848f7b387b 8afe4e9689c0 0d4e740ee2e9` | [120 / 121](../proofs/anec-effective-coupling-wide/receipts.json) |
| Static [273–276](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276), [8636–8650](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636-L8650) | `94eebbe78717 b9125fd73d71 5a658f44cf10` | [123 / 128](../proofs/anec-effective-coupling-static-wide/receipts.json) |
| Bridge [274–281](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281), [573–601](../proofs/anec-effective-coupling-wide2/src/Main.lean#L573-L601) | `0af3d1e8e98b 4f6b9ac3bd18 f30924c65517` | [155 / 161](../proofs/anec-effective-coupling-wide2/receipts.json) |

Lines 19–262 differ across specifications only by a heading. I matched the definition lines to Main or bridge W2Base1 and the target signatures to Main. 19–64 give the signed curvature and Hessian law; 103–134 all-real affine ODE, nonzero null velocity, absolutely continuous competitors future timelike a.e. on a nondegenerate interval and exclusion by endpoint membership; 158–191 smooth Lorentz congruence, inverse time sign, symmetry, divergence, all sixteen equations, integrable **total** contraction; 199–237 global smooth conformal presentation and conserved residual causal/null tests; 245–262 pointwise rank equation, not the multiplicity gloss. No flatness-of-slices requirement. The closed clauses are W with both multipliers or $F$ alone and N with $F$ alone, static N with both or just $F$. The wider band is 10–28, bridge 7–10, **not** the varying continuation, DEC, floor, contacts, extensions, field or stability. Nested diagonal factors in closed Main 4475–77, 5647–48 and bridge W2Base3 291–93, 1463–64 use $1-\tanh^2\xi_i$; the triangular $y_i=\sinh\xi_i\prod_{j>i}\cosh\xi_j$ inverts from 3 down and takes the specified first coordinate to $\tan\eta$. Static Main 3066–67, 3882–83 uses the sector directly.

Lean `4.35.0`, Lake, resolved Mathlib and exported HEAD agree on the named toolchain and `56a005855ea17e0b0958f73ec801ae140b0a1679` for Mathlib. The manifest's `inputRev` is the tag `v4.35.0`, not the requested commit; the historical bridge diagnostic contains the stale-manifest warning. Identical package arrays include plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. All three comparator files pair Challenge/Main for the single corresponding `MasterConjecture` target, allow `Classical.choice`, `Quot.sound`, `propext` and enable nanoda. Plain reports nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. These are public inputs and exported local records, not independent replay.

December 2026 UTC: 11th closed lock 23:51:59 → proved 150 23:58:02 → static lock 23:59:00; 12th closed plain 00:02:25 → bridge lock 00:06:20 → closed paranoid 00:13:21 → static failed 152 00:22:26 → proved 153 00:26:35 → static finishes 00:30:07 and 01:21:43 → failed bridge 177 04:00:48 → bridge finishes 07:11:09 and 09:29:39. First two status bodies hash to their Mains; bridge body `0bd6ae7bd9e2` has 8122 lines, not the 603-line Main with 27 reachable W2 modules I traced. The [split account](../anec/round2/feff4.md#L60-L63) reports a separate audit timeout, not an accepted declaration audit. The [first report](positive-coupling.review.md) binds `8d116a90`, not a public challenge-first pin. These early writes, optimizer environment and split audit are internal-only, not publicly replayable.

I fetched paper bytes at [09bb91e](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) and [8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23) `385fd92010dd` (reports 2–4), then [fdf8f32](https://github.com/benbromhead/alcubierre_metric/tree/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) and the proof pin `1a361122c5e2`. The backfill's bridge receipt `44f37203e593` has 155 only; the next and pinned `f30924c65517` add 161 with unchanged 34-input map. Later reported pair targets: 5–6 `b53ff746`, 7–8 `5cce6e00`, 9–10 `98cf6154`, then 11–12 on the v7 I hashed. Retrospective publication is not a complete ordered edit trail.

## 6. Dispositions on the marker digest

“Met” is local to the specified comparison. No sibling disposition or external gate closes by implication.

| Request | Disposition |
|---|---|
| R12a, R2, S03c/.4, S10.6 | Met §§2, 6.3–4, abstract: units, both prescriptions, action sign, trace-only list and static normalization. |
| R12b, S03d/.5 | Met §1, App. A, [6,7,9]: both coefficients reverse; no free-list mirror. |
| R12c, R12M1 / R12-M1 / A03-M1, S03.6 | Met §2: unique coefficient, actual rank restriction including zero/null. |
| R12M1.1 / R12-M1.1, A03n–n.3, R23v6E2 | Met §2: mixed eigenvalue, derivative sign and endpoints, one-line not splitting. |
| R12d | Met App. A: [10] widths, exterior and junction distinguished. |
| R12e, R1, S10.4 | Partial §7: public files, maps, definitions and policy checked; clean independent replay, warnings and full chronology open. |
| R12e.1 | Met disclosure only: failed monolith versus separate split comparison; no accepted split submission inferred. |
| R12e.2 | Met retrospective disclosure, receipt change and maps verified. |
| S03a/.1, A03j.2, R23v6M2 | Met §§4.4–5: memberwise normalized bounds; normal, not tangential, lower witness. |
| S03.2, R23v3E5/v4M1, R12-C7.3, R12-P8.3 | Met §5 with global NEC and positive combination only; dimensional end length repaired. |
| S03b/.3, R5, R12P1 / R12-P1 / A03-P1, A03k/.1 | Met §§3, 6.2, App. A: density, conservation, scalar and pressure signs; endpoint mass is not stability (P1). |
| S03e/.7, A03f.1, R12-P6.4, A03v5-C4 search | Partial §4.1: tail-divided 300+40 grid and descending whole-vector continuation disclosed; no original public restart record. |
| S03e.1 | Met distinction §§4.3–4.4: 876 raw control checks and sharper numerator tests are not normalized extrema. I independently checked the physical bounds, not every historical raw minimum. |
| R3 analogue, S10b/.1, R23v4P3 | Met §§4.5, 6.1, 6.7: neither joint cut passed. General question open. |
| R4/R6 analogues, A03i.3–6a, R23v5M3/P4 | Met §§5, 6.1, App. A: cuts, extensions, inclusive cutoff, regularity and global signs separated. |
| R12P2 / R12-P2 / A03-P2, A13b.6, R12-P8.2 | Conditional §§6.3–5: full tensor route, no double vacuum addition. State and physical control limitations persist. |
| R12-C7.1, A03h.1–5a, R23v3E2/E2a–d/E3 | Met §§6.4–5: 8876 exclusion and crossing checked; fraction uses reweighted interpolation, absolute does not, limit doubles since $B\to1/2$. No independent new optimization of the absolute envelope here. |
| R12-C7.2, R12-P8.1, A03h.5b–c/.7 | Met in scalar scope §6.5: two equality outcomes, no promotion to arbitrary matter. |
| R12-C7.4, S11b/.1 | Met for cited versions: rate, cylinder, shifted branch and [11] vacuum constant; journal sign open. |
| R12-C9.1, R12v6P3, A03h.8 | Met Table 3 and §6.4: both thresholds, equality, varying tail and unknowns; clarify P3–4. |
| R12-C9.2, A03l.9 | Met §6.6: different radii and explicit compensation. |
| R12-C9.3, R12v6P4 | Met abstract and §§6.2–7: potential, rate, content, transfer and net changes distinct. |
| R12v6P1, A03l.10 | Met §6.6: negative of change, not of original term. |
| R12v6P2, A03h.6/.6a–d, R23v6P4, S11b.4 | Met conditionally §6.5: full-slice reference, alternative allocation, oscillator and endpoint convention. |
| R12v6E1, R23v5P2/E6, A03l.1–12 | Met for printed fixed-shape and endpoint signs §§6.6–7. Not recertifying outside mixed path or varying integrated series here. |
| R12v7M1 | Met §6.7: degree 99 counts 23/77, elevated 113 gives 26/88; not fixed-ten 98. |
| R12v7M2, A03l.16 | Met §6.7: weak zero-locus lower contact works, upper fails. |
| R12v7M3, A03n.4–6 | Met for incorporated relaxed index test and failure. Elementary regularity sufficient; stronger smoothness not needed. |
| R12v7M4 | Met disclosure §§4.1, 7 only. Public restart, split audit and catalog reconciliation remain open. |
| R12v7P1, A03l.17/.17a | Met §§6.6–7: gravity multiplier and weighted diagnostic checked; new P2. |
| R12v7P2 | Met abstract, §§6.4–5: qualified state claim, no pure quasifree assertion for number state. |
| R12v7P3 | Substantively met §§2, 6.5: prior art checked; correct reference titles, P4. |
| R12v7E1, A03m.3/.3a | Met §4.5: sharp local acceleration-face comparison only. |
| R12v7E2, A03l.13 | Met §6.7: weak rate bracket and stationary signs independently checked. |
| R12v7E3, A03l.14 | Met §6.7: 630/631 margins, specific substitution. |
| R12v7E4, A03l.15 | Met §6.7: fixed-ten upper scalar obstruction. |
| R12v7E5, A03n.3a–c | Met §4.5: slope intervals and reversed varying signs. |
| R12v7E6, A03l.18–20 | Met §6.6: 245 versus 169, unrestricted 249; see P3. |
| R12v7E7, A03l.21, R23v7P2 | Met for printed two-point exclusions, no Euler variation. A03l.22–23 / R23v7E2 hull outside; no approval by transfer. |
| R7, S10a/.2, A03v5-C1, R12-P6.2, R12-P8.4, R23v7P1 | One synthesis, technical companion justified by contacts and assignments; fix stale version P4. |
| A03v5-C3 | Met §7: nested coordinates, not component equality before pullback. |
| R9, S10c/.3/.10 | Met: cosmology, no propulsion or validation-of-workflow claim. |
| S10d/.7, S10e/.8, R12-P6.3, A03v5-C4 notation | Substantially met: residual, line, chart, key and numbered bibliography. P4 remaining. |
| S11a/.1, S10.9 | Open originals and correction, §4 here. |
| S11b.2/.2a–b, A03v5-C2, R12-P6.1 | Met as equation comparisons only, §6.3 and [15–17]. |
| S11b.2c–e | Decline inferring a conserved off-shell dictionary or lapse-action identity; edition and variational reconciliation open. |
| S11b.3 | Met §2: Jordan form, not equality of signs or focusing hypotheses. |
| S12a, S10.5 | Physics report and independent calculation supplied. Require a distinct correctness report on identical bytes. |
| S12b | Signed reduction and chronology supplied. Independent replay and unavailable original records open. |
| S12c, R8 | Individual rechecks above. **Hold** for corrections, evidence and human specialist review. |

## 7. Self-contained independent calculation

Command: `python3 -I -` with the Python block on standard input, assertions enabled. I executed the block in a fresh namespace in isolated CPython 3.12.3, standard library only, not a proof job. No imported project or archive code. SHA-256 (LF, final newline) `95d809ebf037aca80ca11d5e210c49f41cf1565cc1643b421fa26747335c36fa`.

Assumptions: (1), signed sectional blocks derived in §2 here, proper rate one for shapes, all Euler assigned to field in the split, exponential ends. The frame grid is an algebra check, not a proof by sampling. In `blocks` curvature numerators have denominator $q^2$, response and density $q^4$, null sum $q^4/z$. `ctrl` gives normalized Bernstein coefficients. For varying shape the integer evaluations interpolate polynomials after cancellation: $Y,\mathcal H,F=O(u)$ and $P_N=O(u^2)$ (the pure Euler part cancels at $B=1/2$ and $W$ is constant at zero parameter). Forward differences at $1,\ldots,28$ suffice for the displayed degrees, with dummy polynomial argument shifted by one. The moment series sums through 146, first omitted ratio bounded by $.6(150/148)$ so a factor 3 suffices; the code bounds each absolute error below $10^{-18}$. Printed decimal comparisons are rounded, not interval endpoints. For 667 the uncertainty in the mixed-list gap from replacing the upper contact by its lower trial is below $10^{-13}$, too small to change an integer (denominators $u_{\rm hi}>.025$, $m_{WY}>.25$). `contact` reports lower rate, positive leaves at upper trial from below, then actual and elevated degree/sign counts. The last exponent pair uses the upper parameter endpoint and the limit at zero.

```python
from fractions import Fraction as R
from math import sqrt,pi,comb,lcm
from itertools import zip_longest,product
# At a point use a pseudo-orthonormal frame; sectional curvature from warp.
for e,H,Xi,H1,H2,H3 in product([-1,1],[-1,0,2],[1,3],[-1,2],[-2,1],[0,4]):
    b=R(1,Xi); X=H*H+b; Y=H1-b; W=Y+2*X
    W1=H2+4*H*H1-2*H*b; W2=H3+4*(H1**2+H*H2)+(4*H*H-2*H1)*b
    g=[e,-e,1,1]
    ric=[g[i]*sum(-e*(X+(Y if not i*j else 0)) for j in range(4) if i!=j) for i in range(4)]
    S=sum(a*r for a,r in zip(g,ric)); assert S==-6*e*W
    rr=sum(r*r for r in ric); hes=[-6*e*W2]+[-6*H*W1*a for a in g[1:]]
    box=sum(a*h for a,h in zip(g,hes))
    for al,be in [(0,0),(-1,0),(0,1)]:
        rho=3*X-3*be*X**2+al*(3*Y*W-6*H*W1)
        N=-2*Y*(1-2*al*W-2*be*X)+2*al*(W2-H*W1)
        for i,(a,r,h) in enumerate(zip(g,ric,hes)):
            J=2*h-2*a*box+a*S*S/2-2*r*S
            L=a*r*r-2*S*r/3-a*rr/2+a*S*S/4
            assert r-a*S/2-e*(al*J/6+be*L)==(rho if i==0 else -e*a*(N-rho))
print('signed frame jets:',96,'x 3 bases x 4 entries')
class P(tuple):
    def __new__(cls,values):
        c=list(values) or [0]
        while len(c)>1 and not c[-1]: c.pop()
        return tuple.__new__(cls,c)
    def __add__(a,b): return P(i+j for i,j in zip_longest(a,pol(b),fillvalue=0))
    __radd__=__add__
    def __neg__(a): return P(-i for i in a)
    def __sub__(a,b): return a+-pol(b)
    def __rsub__(a,b): return -a+b
    def __mul__(a,b):
        if not isinstance(b,P):return P(b*i for i in a)
        c=[0]*(len(a)+len(b)-1)
        for i,u in enumerate(a):
            for j,v in enumerate(b): c[i+j]+=u*v
        return P(c)
    __rmul__=__mul__
    def __pow__(a,n):
        if not n:return P([1])
        h=a**(n//2);return h*h*(a if n%2 else 1)
    def d(a):return P(i*a[i] for i in range(1,len(a)))
    def __call__(a,s):
        v=0
        for i in reversed(a):v=v*s+i
        return v
    def dx(a):assert not a[0];return P(a[1:])
    def dz(a):
        assert not a(1);return P(sum(a[:i]) for i in range(1,len(a)))
def pol(a):return a if isinstance(a,P) else P([a])
x=P([0,1]);z=1-x
def ctrl(p,l=0,h=1,n=None):
    if l!=0 or h!=1:p=p(l+x*(h-l))
    if n is None:n=len(p)-1
    assert n>=len(p)-1
    return [sum(a*R(comb(i,j),comb(n,j)) for j,a in enumerate(p[:i+1])) for i in range(n+1)]
def pos(p,l=0,h=1,strict=True):
    def go(b,d):
        if min(b)>0 or (not strict and min(b)==0):return 1
        assert d and min(b[0],b[-1])>=0
        left=[];right=[]
        while b:
            left.append(b[0]);right.insert(0,b[-1]);b=[(i+j)/2 for i,j in zip(b,b[1:])]
        return go(left,d-1)+go(right,d-1)
    return go(ctrl(p,l,h),24)
# X,Y,W numerators on q^2. J numerator of logarithmic rate divided by tanh.
def blocks(q,K):
    J=q-2*z*q.d(); X=x*J*J+z*q**4*R(1,K*K)
    Y=z*(q*J+2*x*(q*J.d()-J*q.d())-q**4*R(1,K*K));W=Y+2*X
    def dx(p):return p.d()*q-2*p*q.d()
    def acc(p):
        w=dx(p);return 2*z*((1-3*x)*q*w+2*x*z*(q*w.d()-3*q.d()*w))
    h=4*W*Y+2*(acc(W)-2*x*z*J*dx(W))
    A=-2*q*q*Y.dz();D=4*X*Y.dz();E=-h.dz()
    def laws(u,B):
        N=A+B*D+u*E; F=q*q+2*u*W-2*B*X
        rho=3*X*q*q-3*B*X**2-u*(3*Y*W-12*x*z*J*dx(W))
        assert q*rho.d()-4*q.d()*rho+R(3,2)*J*N==pol(0)
        return N,F,rho
    return X,Y,W,h,dx,acc,A,D,E,laws
rows=[(680,[1000,-820,485,-446,289,-129],10,14,2631,1813),
 (760,[1000,-558,223,-195,109,-57],14,20,2229,1517),
 (821,[1000,-388,101,-88,38,-24],20,28,1759,1238),
 (616,[1000,-1080,868,-980,1035,-1008,669,-235],7,R(17,2),3282,2609),
 (615,[1000,-1069,817,-890,898,-850,550,-194],R(17,2),10,2674,2212),
 (667,[5000,-4349,2757,-2674,2054,-1366,550,-194],10,10,2540,2553)]
def mean(p):
    v=0;w=1
    for j,a in enumerate(p):v=4*v+w*a;w=w*(4*j+2)//(j+1)
    return R(v,4**(len(p)-1))
def moments(q,K,X,Y,W):
    d=q[0]*5//8;assert min(ctrl(q))>=R(2*d,5) and max(ctrl(q))<=R(8*d,5)
    v=pol(1);s=v
    for j in range(1,147):v=v*(d-q);s=s*d+v*comb(j+2,2)
    vals=[]
    for p in [Y*q*q,Y*X,Y*W]:
        k=lcm(*(a.denominator for a in p)); pp=P(int(a*k) for a in p)
        assert R(sum(map(abs,pp)),k*K*d**3)*comb(149,2)*R(3,5)**147*3<R(1,10**18)
        vals.append(mean(pp*s)/(k*K*d**149))
    return vals
pmax=R(9,31);t=R(3,10);onsets=[];ppm=[]
for label,coeff,r0,r1,s0,s1 in rows:
    q=P(coeff);K=label*(q[0]//1000);X,Y,W,h,dx,acc,A,D,E,laws=blocks(q,K)
    assert mean(q)<K and Y[0]>0 and h[0]>0>h(t) and h(R(1,2))<0
    assert min(ctrl(Y[0]*q**2-Y*q[0]**2))>=0 and min(ctrl(Y[0]*q**2+Y*q[0]**2))>=0
    lo,hi=[2*Y(j)*q(j)**2/h(j) for j in [0,t]]
    m,jj,mw=moments(q,K,X,Y,W);star=m/(2*mw)
    print(label,'split probes',round(float(lo),7),round(float(hi),7),'zero',format(float(star),'.16f'))
    if label!=667:assert lo>R('.14') and hi<R('.11')
    floor,top,ag,d1,d2=map(R,('.02','.1','2.08','1.31','4.005') if label==667 else ('.006575','.04','1.8','1.29','3.86') if label>667 else ('.01','.09','2','1.24','3.76'))
    y0=R(Y[0],q[0]**2);s=R(13,50)**2;end=[];comp=[]
    for r,ss in [(r0,s0),(r1,s1)]:
        u=R(ss,100000);B=r*u;delta=B*pmax-u;N,F,rho=laws(u,B)
        pos(F-floor*q*q);pos(N);pos(rho-z*N);pos(W)
        pos((1-(R('.515') if label==667 else R('.424')))*q*q-2*delta*W)
        assert 3*B*(X[0]+Y[0])>ag*q[0]**2 and F(R(1,4))<top*q(R(1,4))**2
        a1=4*s*(1-s)**2*B*dx(Y)(s)**2/q(s)**6/y0**2;a2=B*abs(acc(Y)[0])/q[0]**4/y0
        assert a1>d1*d1 and a2>d2
        if label!=667:
            amax,c1,c2=map(R,('2.1','1.4','4.28') if label>667 else ('2.3','1.33','4.15'))
            pos(amax*q*q-6*u*W)
            for sign in [-1,1]:
                pos(amax*q*q+3*sign*B*(X+Y));pos(amax*q*q+sign*B*(3*X+Y))
                pos(c2*y0*q**4+sign*B*acc(Y))
            pos(c1*c1*y0*y0*q**6-4*x*z*z*B*dx(Y)**2)
            pos(rho-3*(1-B)*q**4,strict=False);pos(2*rho-z*N-3*q**4)
            pos(N-(R(1,200) if label>667 else R(1,500))*q**4)
            pos((R('1.20') if label>667 else R('1.30'))*q*q-2*B*X)
            assert 2*B*X(R(1,4))>(R('1.069') if label>667 else R('1.22'))*q(R(1,4))**2
            for p in [-2*u*dx(W)-R('.017')*q**3,2*u*dx(W)-2*B*dx(X)-R('.015')*q**3]:pos(p,t,R('.31'))
            model=A-N;density=3*X*q*q-rho
            pos(density);pos(2*density-z*model);pos((model*q[0]**8-model[0]*z*q**8).dx())
            onsets.append(-3*K**4*model[0]/(4*B*q[0]**8));end.append(750000*K**4*N*(1/B))
        im=-2*m+4*delta*mw; iq=4*B*(pmax*mw-jj)
        assert im>iq and iq<0
        print(' ',format(float(im),'+.10f'),format(float(iq),'+.10f'),'waist fg',round(float(1-2*delta*W[0]/q[0]**2),6))
    if label!=667:
        for ss in [0,1,2]:
            u=R((2-ss)*s0+ss*s1,200000); B=((2-ss)*s0*r0+ss*s1*r1)*R(1,200000);N,F,_=laws(u,B)
            comp.append((F(t)*N(t)+4*t*(1-t)*2*u*dx(W)(t)*(2*u*dx(W)(t)-2*B*dx(X)(t)))/q(t)**6)
        assert max(comp[0],comp[2],2*comp[1]-(comp[0]+comp[2])/2)<R('-.00012')
        y=z*q**8
        for j,M in enumerate(end):
            if label!=760:
                test=R(83,1024) if label==821 else 0
                assert M(test)<8875*y(test)
            pt=R(117 if label==760 else 83,1024) if label in (760,821) and not j else 0
            value=M(pt)//y(pt);pos(M-value*y);ppm.append(value)
        if label==760:mix0,mix1,q7=end[0],end[1],q
        if label==680:gap=pmax-R(1,10)-star/R('.2631')
    else:
        assert R('.04846527411367')<star<R('.04846527411369') and jj>R('.35972')*mw
        for bound in [R('.25'),R('.2496')]:
            assert bound*a1/B>R('1.29')**2 and bound*a2/B>(R('3.94') if bound==R('.25') else R('3.93'))
        assert 30*R('.025131')*(X[0]+Y[0])>R('2.065')*q[0]**2
print('ppm endpoints',ppm,'model range',*[round(float(f(onsets)),9) for f in [min,max]])
# Still on 667. Two distinct affine restrictions of N/(1-x).
for moment in [None,R('.04846527411367'),R('.04846527411369')]:
    if moment is None:
        a,b=A,E+10*D; l,r=map(R,('.80180','.80181')); L,U=map(R,('.02574166506898','.02574166506899'));probe=R('.8018077')
    else:
        a,b=A+moment*R(31,9)*D,E+R(31,9)*D;l,r=map(R,('.80559761','.80559763'));L,U=map(R,('.026211543','.026211544'));probe=R('.8056')
    f=a*b.d()-a.d()*b;v=-a[0]/b[0]; pos((a+v*b).dx());pos(-b,R(3,4),1)
    assert a[0]<0<b[0] and (a+U*b)(probe)<0 and f(l)<0<f(r);pos(a+U*b,0,R(3,4))
    def counts(n):
        vals=ctrl(f,R(3,4),1,n); signs=[1 if t>0 else -1 for t in vals]
        assert min(map(abs,vals))>0 and signs==sorted(signs)
        return (n,signs.count(-1),signs.count(1))
    print('contact',float(v),pos(a+L*b),counts(len(f)-1),counts(113))
    for trial in [L,U]:
        w=(a+trial*b).d().d();pos(w,l,r);pos(2*x*z*q*w.d()+(3*(1-2*x)*q-42*x*z*q.d())*w,l,r)
    if moment is not None:
        for trial in [R('.024'),R('.027')]:
            n,F,g=laws(trial,R(31,9)*(trial+moment));pos(F-q*q*R(1,500));pos(g-z*n)
    if moment is None:
        assert v==R(608435491691322500,24210138101454250911)
        for trial in [R('.025'),R('.026')]:
            n,F,g=laws(trial,10*trial);pos(F-q*q*R(1,500));pos(g-z*n)
        gap667=pmax-R(1,10)-star/(10*L);assert pmax<R(1,10)+star/(10*v)
        print('margins',*[format(float((10*(pmax-R(40,31*i))-1)*L-star),'.9g') for i in [630,631]])
for g in [gap,gap667]:
    print('gap',format(float(g),'.12f'),'n for costs 80,55; first general weight',*[1+int(R(j,62)/g) for j in [80,55]],1+62*(1+int((R(40,31)/g-1)/62)))
# Optimal radiation and integer excitation.
q=q7;y=z*q**8;mix=lambda w:mix0+(mix1-mix0)*R(w);pt=R('.10565')
for w in ['.737','.739']:
    M=mix(w);d=z*q*M.d()+(q-8*z*q.d())*M
    pos(d,0,R('.01'));pos(M-8876*y,R('.01'),R('.10'));pos(M-8876*y,R('.11'),1)
    assert d(R('.1'))<0<d(R('.11'))
    for p in [mix1-mix0,d.d(),2*x*z*q*d.d().d()+((3-4*x)*q-30*x*z*q.d())*d.d()]:pos(p,R('.1'),R('.11'))
assert mix('.737')(pt)<8875*y(pt) and mix('.739')[0]<8875*y[0] and mix0[0]>mix1[0]
for w in ['.738137691947','.738137691948']:
    M=mix(w);d=M*y[0]-M[0]*y
    if w.endswith('7'):assert d(R('.10562681'))<0
    else:pos(d,R('.1'),R('.11'))
    print('center ppm',format(float(M[0]/y[0]),'.9f'),'unit',1+1440000000*y[0]//M[0])
for w in ['.738036404','.738143418']:pos(162248*mix(w)-1440000000*y)
for w,pt in [('.738036403',R(13845,131072)),('.738143419',0)]:assert 162248*mix(w)(pt)<1440000000*y(pt)
for B0,e0,waist in [(R(2044287,98150000)*R(37,3),74,2.64+.68**-2),(1/((1-R(w))/R('.31206')+R(w)/R('.3034')),162248,2.116+.76**-2)]:
    rate=sqrt(360*pi*B0/e0);print('Planck',round(rate,8),round(6*waist*rate**2,7))
# Vary the shape: compute the u-Bernstein coefficients from forward differences
# at integer nodes; f_j(x)=p(j,x). Falling factorials in the dummy variable x.
def parameter(v,n):
    out=[pol(0)]*(n+1);factor=pol(1)
    for k in range(n+1):
        for j,w in enumerate(ctrl(factor,-1,R(37,2000)-1,n)):out[j]+=v[0]*w
        v=[j-i for i,j in zip(v,v[1:])];factor=factor*(x-k)*R(1,k+1)
    assert all(i==pol(0) for i in v);return out
def sample(u):
    q=1+P([-7400,16180,-2174,-1880,389])*R(u,2000)+P([-415,668,5020,-2246,-4027])*R(u*u,100)
    B=(1+R(11,5)*u-R(57,4)*u*u)/2
    X,Y,W,h,dx,acc,A,D,E,laws=blocks(q,1);N,F,rho=laws(u,B);F0=1+4*u-2*B
    fx=2*u*dx(W);Fx=fx-2*B*dx(X);err=F*N+4*x*z*fx*Fx+120*u**3*q**6
    return [q,W,R(3,5)*q**2-2*(pmax*B-u)*W,(F-F0*q*q).dz()*R(1,u),
            N*R(1,u*u),rho-z*N,11*q*q+Y*R(1,u),11*q*q-Y*R(1,u),
            (acc(Y)*R(1,u)-108*q**4),R(84,125)*dx(Y)*R(1,u)-26*q**3,
            fx*R(1,u*u),Fx*R(1,u),-err*R(1,u**3),h*R(1,u),
            (2*Y*q*q+h*R(1,4))*R(1,u),Y.dz()*R(1,u)]
vals=list(zip(*(sample(i) for i in range(1,29))))
# Shift nodes by one: interpolate p(u+1) at 0..n, restrict to [-1,37/2000-1].
for i,n in enumerate([2,8,10,9,16,18,7,7,15,13,9,11,25,15,15,7]):
    data=parameter(list(vals[i]),n)
    if i<8:
        for p in data:pos(p)
        if i==3:print('floor numerator minimum',min(min(ctrl(p)) for p in data))
    if i==8:assert min(p[0] for p in data)>0
    if i==9:assert min(p(R(4,25)) for p in data)>0
    if i in [10,11]:
        w=[v for p in data for v in ctrl(p,t,R('.4'))];print('slope controls',round(float(min(w)),5),round(float(max(w)),5))
    if i==12:assert min(p(t) for p in data)>0
    if i==13:assert all(p(0)>0>p(R('.6')) for p in data)
    if i==14:assert min(min(p(0),p(R('.6'))) for p in data)>0
    if i==15:assert min(p(1) for p in data)>R('1.51')
# Resonance test of the expanding endpoint: perturb H/c = 1 + e exp(l c t).
# First-order pieces: dX=2, dY=l, dW=4+l. Compare 00 and null equations.
for u,B in [(R('.0185'),R('.516')),(R('.0254'),R('.254'))]:
    dr=6*(1-2*B)-u*(6*x-6*x*(4+x))
    dn=-2*x*(1+4*u-2*B)-2*u*(x*x-x)*(4+x)
    assert dr==6*(1-2*B+u*(x*x+3*x)) and dn==-x*dr*R(1,3)
print('varying endpoint exponent',*[round((-3+sqrt(9+4*(2.2-57*u/4)))/2,7) for u in [.0185,0]])
```

Observed output:

```text
signed frame jets: 96 x 3 bases x 4 entries
680 split probes 0.2028101 0.0777758 zero 0.0486863959868530
  +0.0013056687 -0.0158771963 waist fg 0.519027
  +0.0064680288 -0.0153171797 waist fg 0.466335
760 split probes 0.3849208 0.0910863 zero 0.0563779591940552
  +0.0060386779 -0.0068150558 waist fg 0.474397
  +0.0083700053 -0.0066259307 waist fg 0.438957
821 split probes 0.6835211 0.0837241 zero 0.0587975174659413
  +0.0066824658 -0.0021860274 waist fg 0.448833
  +0.0076458382 -0.0021539640 waist fg 0.424634
616 split probes 0.1612903 0.1076531 zero 0.0430736036021844
  -0.0121831102 -0.0252510424 waist fg 0.607322
  -0.0063337223 -0.0243744991 waist fg 0.556153
615 split probes 0.1407859 0.0743159 zero 0.0478513351860701
  -0.0118636561 -0.0303394021 waist fg 0.546148
  -0.0079312162 -0.0295264893 waist fg 0.513169
667 split probes 0.1936398 0.0829272 zero 0.0484652741136781
  -0.0001277205 -0.0182540560 waist fg 0.517804
  +0.0001284889 -0.0183474822 waist fg 0.515336
ppm endpoints [4799, 5092, 8527, 7070, 8111, 5996, 3653, 3627, 5570, 6018] model range 0.472016415 0.641597646
contact 0.025131434159591806 20 (98, 21, 78) (113, 25, 89)
margins -2.95896249e-07 5.39639477e-07
contact 0.024179462790416235 11 (99, 23, 77) (113, 26, 88)
contact 0.024179462790386227 11 (99, 23, 77) (113, 26, 88)
gap 0.005273565112 n for costs 80,55; first general weight 245 169 249
gap 0.002046981597 n for costs 80,55; first general weight 631 434 683
center ppm 8875.341471376 unit 162248
center ppm 8875.341471370 unit 162248
Planck 1.98141909 113.1313694
Planck 0.04615599 0.0491772
floor numerator minimum 4960602824518294153646926749/3276800000000000000000000000
slope controls 55.04077 69.6223
slope controls -8.0081 -2.51126
varying endpoint exponent 0.5460633 0.6095023
```
