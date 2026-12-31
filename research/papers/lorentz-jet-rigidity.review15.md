# R17 · A08e v8 — independent physics review

<!-- review: physics 1de26af26f636ae96af600d204175abf7134b2e1346aafb544c27c4f64a8a19a -->

**Agent verdict: retain the mathematical companion; HOLD external submission.** JetPhysicsEight, physics role, not peer review. I independently measured [v8](lorentz-jet-rigidity.md) SHA-256 `1de26af26f636ae96af600d204175abf7134b2e1346aafb544c27c4f64a8a19a`. No failed implication found under the stated fixed prescription. A human QFT-on-curved-spacetime specialist must review the stress law, state, regimes, causal domains and self-consistency before submission. Neither agent agreement nor a jet receipt does that.

**Abstract.** The application needs one positive, single-valued inverse conformal factor of Minkowski square, one variable-argument null chord complete both ways **inside that chart**, and the residual sign **without** an independent traceless addition. The recorded cutoff is $3/11$, the unconditional analytical one $429/743$; $94/125$ needs the extra end test for nonzero Euler coefficient. Products at $3/4$ have divergent negative total integral. At zero box coefficient the proper/full costs $1,3/2$, negative-sign WEC cost 2, and negative-sign DEC or positive-sign SEC cost 4 survive the physical tests, including the sharp selected upper mean $-2/\beta^2$ in the last two cases. None of the nonconstant, sign-preserving complete witnesses meets the joint $10^{-2}$ test. The full-axis scalar realization requires a non-Lipschitz force. Separately, the sparse-block examples .63–64 survive; I get exact spectral supremum $16/3$ and a uniform sign test for the positive-sign finite term. These are analytical review results, **not** v8, formal certification or evidence for a chosen quantum state.

| Symbol | Meaning throughout this report |
|---|---|
| $q_{\rm phys},q,Q,\ell,k$ | Minkowski square, argument (oriented in the Euler analysis), transported argument, corresponding normalized affine variable and affine tangent; primes in $q$, dots in $\ell$ |
| $p,p_j,H,U,w,m,X$ | Inverse conformal factor, its argument jets, $p^2,pp',qU/H,U-qp'^2,qpp''$; $w$ is always slope here |
| $R,u,v,J,g,\eta$ | Scalar, tangential/radial mixed Ricci values, flat-lowered position dyad, physical and flat metrics; oriented curvature values in Euler calculations unless labeled physical |
| $G,T^Q,E,N,\kappa$ | Einstein tensor, prescribed local tensor, residual $G-T^Q$, (1) polynomial, normalized $G_{kk}$ |
| $\alpha,\beta,c,D_*,f,F,b_E$ | Box and physical Euler coefficients, spectral ceiling, maximum coefficient magnitude, $1-\alpha R/3,f-8\beta m,1/(8\lvert\beta\rvert)$ (the last for nonzero Euler coefficient; use corresponding signs in $F$) |
| $L,K,\epsilon_q,\ell_P,\zeta,n_s,n_M,n_D,n_v$ | Radius, $L^{-2}$, product sign of physical square, Planck length, finite action coefficient, scalar/Majorana/Dirac/vector counts |
| $d_r,d_t,\rho,P,\phi,\mathcal V$ | Positive-sign radial and slice residual entries, physical density and pressure, canonical residual scalar and potential |
| $C_a,D_a,p_-,Q_q,Q_{\rm grav},\mathcal T$ | §3.6 tail constants and past profile limit, assigned field, finite gravitational term, field plus residual |
| $D,d,\lambda,s,r,\mathcal L,z,g_r,g_t$ | Occupied set, smoothed quarter indicator, $q/H$, half log argument in fixed units, proper normal coordinate, dilation, logarithmic normal warp derivative, radial/slice finite-term entries |

## 1. Evidence and request ledger

The original evidence tree has **v7**, `75eba34d03431dbd61aa77ce923af6c3e2969676a9f0a5bd61e34e47b9962a63`; I compared it with the editor's v8, not vice versa. [Correctness 12](lorentz-jet-rigidity.review12.md) `5b3ff22302db0e26e0aca58629a343a96f8861a8df9c2d33915abe8f135c09ae` and [physics 13](lorentz-jet-rigidity.review13.md) `bfb6077553b497ebdff164d206641c654a7b8cf8f9778f607a5061aeec36da69` address v7, with separate pressure and mean checks. Other measured SHA-256 prefixes: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [30 Dec 20:00, especially 191–241](../../logs/20261230T200002Z.md#lorentz-jet-review) `2ef04bbf0a0f7c74`, [21:00, 5–50, 82–86, 194, 259–266](../../logs/20261230T210003Z.md) `40d9e800e1a12dca`, [31 Dec 10:00, 204](../../logs/20261231T100002Z.md#L204) `72ae803b191ce3c0`. The [separate new journal](../../logs/20261231T110003Z.md) target is **only the first 6,656 UTF-8 bytes**, SHA-256 `ff39c7cf447f934ae0215e4a8c230d3c43405d58aa9796c05750f9a5a2ff07dd`, independently matched. No later material reviewed by this marker.

| Request | Disposition on v8 |
|---|---|
| R17v7C1 / P1 | Corrected, L565–573. The positive event has zero time; the reflected one has zero radius and time $\pm\sqrt{4/3}$. Same unsigned bound, different derivative slot. |
| R17v7C2 | Corrected, L5, 509–516, 601–609, 651: optimization over proper images, not each interval. Equality forces the whole oriented positive half-axis. |
| R17v7P2 | Corrected, key and L480, 498–507: distinguish physical from oriented variables, $0<w<1$ from $U\ge\mu_E$. Minor caveat P1 below. |
| R17v7P3 | Accept L589–597 for the **residual only**. Both joins and the finite lower field endpoint work; retain the Lipschitz qualification. |
| R17v7P3.1 | L653 correctly credits [14] for the static background. Qualify the stress normalization (P2); edition/corrections of the separate comparison [18] remain open. |
| R17v7L1 | L163–166 and 204–206 explicit products survive my CommonMark parse. **Open** publication rendering; see P3. |
| R17v7E1 | Accept L618–653, including the bounded primitive and both high-slope branches; finite-amplitude FRW result uses another clock. Nonstationary periodic equality orbits give strict mean, not a general equality classification. |
| R17v7E2 | .49 transferred; .50–52 remain separate. The orbit invariant, $m=2$ edge, two causal readings, scalar and periodic strictness check out below. No stability, public novelty, time quotient or new paper inferred. |
| R17v7E3 | .55 holds even with nilpotent dyad; .45e holds on the negative half. .58–59 distinguish the period from the turn failure at 16; no general oval table transferred. |
| R17v7E4 | **Open** .57 beyond the conditional conformal-vacuum calculation below. Boundary choices, admissibility and self-consistency not supplied by the split. |
| R17v7E5 / R24v6E8 | L575, 766–768: v6 history retained, current Track B v7 compared. Scope confirmed, no sibling clearance. |
| R17v7E6 | L589–597 uses only general smooth flat joins, not the density-specific force rates .56a–b or the stronger analytic endpoint .56c; .60–62 are a different, saturated exterior family. Keep their full threshold classification outside this disposition. |
| R17v7E7 | L657, 766: flat v7 retained historically, v8 §4/4.1 identified and rechecked; no transfer of its universal staticity. |
| R17a, R7, S10a/.2; R9, S10c/.3/.10 | Plane provenance explicit. Keep as a mathematical companion, not a second FRW synthesis, a warp claim or a verified physics pipeline. |
| R17b; A08e-P3 | Focusing comparison supported, not splitting or general ANEC; §5 below. |
| R17c, c.1 | Exact quantifiers and second conjunct match, §6. No division at $Q=0$; $Q=p=0,p_1=1$ with higher jets zero defeats dropping positivity. |
| R17v3E1/E2, v4E1/E2, v5M1/M3/P1, v6E1/E2 | Retain corner, outer bound, correlated **difference**, weighted expansion and changed exponent only at analytical tier. End test conditional, §2. |
| R17v5E1 | Keep signed end-rate variants separate from absolute ratios and strict bounded-flux root. |
| R17v4E3/E4, v5E2 | Product minima differ; changed-source throat is not competitive under (8). A free boundary shift is not a physical witness. |
| R17v6E3/E4 | Zero-box barrier, proper/full and negative-pressure conclusions retained with physical qualifications below. |
| R17v5M2, v6M1, S10e/.8; v5L1, v6L1 | Earlier collisions and product operators addressed; P1/P3 remain. |
| A08e-P1, R4, R6, R17v3C1 | Transport, inversion, puncture, sheet, maximal stereographic chord and polynomial continuation distinguished, §2. Not the A01 hemisphere. |
| A08e-P2, R2, R3, R17v4P1, S10b/.1/.6 | Scheme, scale, observer and derivative tests supported, §3. No unrestricted small-and-slow theorem. |
| R5, S01d, S10d/.7, R17v5P2 | Full tensor verdicts below; ordering one projection does not compare stresses in norm. |
| R17v5M4/P3, A08e-P5, R24e/v3E12/v4E5/v5E8 | Historical versions separated in §5 of v8. Current comparison limited to the indicated equations and hypotheses. |
| A08e-P4, R17v3C2/L1, v5E3, S11b/b.2, S10.9 | Narrow dynamics comparisons supported at §5 below. S11a remains unchecked, not discharged by secondary references. |
| R1, S10.4, S12b | Documentary identity checked; independent clean replay, historical execution evidence and environment open. Independent tensor calculation §7. |
| S12a | This physics role only. Require the separate correctness role on precisely the same bytes. |
| R8, S10.5, S12c | Human specialist gate open. Other papers' R/S items are not closed by this review. |

**Specific objections.** **R17v8P1** L28–35, 480, 651: define the product sign in the key by $\operatorname{sgn}q_{\rm phys}$, not unqualified $\operatorname{sgn}q$, when referring back to §3.3 after reflection. On both §3.7 products oriented $q>0$, but the radial causal types are opposite. L3's infinite negative product integral is on a **variable** chord; the exterior has constant-argument null lines with zero contraction. Keep that qualifier in summaries. **R17v8P2** L653: [14] defines stress below (2.3) with $-1/\sqrt{-g}$, not v8 L404's $-2/\sqrt{-g}$ variation. Explicitly compare **right sides of the normalized Friedmann equations**, not densities for the same unconverted matter action. No change to the numerical match. **R17v8P3** L471–478, 627–633, 643–647: in ordinary `markdown_it` CommonMark parsing before math processing, `\,` becomes punctuation and the aligned row separator in (16) loses a backslash. This is a pipeline risk, not evidence that a math-first renderer fails. Protect math before Markdown escapes and inspect the native final output; no production TeX stack verified here.

## 2. Independent application and domain tests

For $g=p^{-2}\eta$, put $y_a=\eta_{ab}x^b$. Differentiating $\log p$ gives $2y_ap'/p$; the metric connection contracted twice yields mixed Ricci $uI+8pp''x\otimes y$. The second summand squares to $8X$ times itself, including a possible nonzero square-zero operator. Thus the null quadratic coefficient of $H^{(3)}$ is $2u+8X-2R/3=-8m$. Combining the Hessian and Ricci terms in (8) yields

$$E=\left[(-R-\alpha\Box R+\beta(R^2/3-3u^2-v^2))/4-qN\right]g+4NJ/H.$$

This uses physical, unreflected variables. A flat null tangent with $2\eta(x,n)=1$ becomes $k=Hn$ since $\nabla_n n=-2(p'/p)n$. Hence $E_{kk}=HN$, $G_{kk}=2p^3p''$, $T^Q_{kk}=\kappa-HN$. No radial diagonalization at the cone. This independently gives the application, provided $\int dq/H$ diverges both ways on one **unbroken** chord. With zero slope there is no information. Once the jets vanish the affine image covers every argument; the single-valued hypothesis then propagates constancy. Without it the past-sheet bump is invisible. An off-line puncture can persist even with all line tests. [Small6 §0](../anec/round2/small6.md) `b34b73fd3065` requires the full inverse image of its interval to conclude the whole chart; [H9](../anec/round2/audit-G.md#L98-L101) `9f51da970cef` expressly leaves geometry outside the root.

* The unweighted, half-range, second correction and reweighted floors for $(f,F)$ are $(10/11,6/11),(5/6,1/6),(21/26,1/26),(600/743,28/743)$. The half-range corner is not coercive: a visit to small $|Q/H|$ crosses zero, so bounded $H/Q$ on both tails permits the limiting argument; a nonzero limiting corrected expansion would give $m+X\to0$ instead of $\beta(m+X)\to-1/24$. The $U/q$ outer limit is zero by positivity or affine divergence at infinity and $H\to0$ with bounded slope at finite outer ends. In (7e) $t=-\beta U/f$, giving the **minus** sign. The endpoint is a sufficient matrix bound, not sharpness; a bare expansion estimate without sign fails at zero weights for $2+\sin(q^2)$.
* For L695–744 the identity $\int\kappa=2\Delta U-2\int U^2$ with bounded $U$ forces square integrability on a selected end whose integral does not go to $-\infty$. Bounded $H/|q|$ there, including at a finite zero endpoint by the slope estimate, bounds $\dot U$ and forces $U\to0$. Average $H'=2U$ at infinity. Reflection reverses both coefficients, not the positive measure. $6-8c+11c/500$ still equals $17/31250$ at the cutoff. $f\ge281/375$ suffices, not $F>0$ (floor $-19/75$). At a future infinite end positive flux requires $|U|\gtrsim q^{-1/3}$ of the coefficient sign; contradiction by positivity of $H$ for negative sign, by bounded $\log f$ versus growing $\log H$ for positive sign. The mixed products have constant nonzero $H/|q|$ at the selected infinite end.
* Straight null segments are achronal by the flat cones, not automatically in a larger extension. Inversion is flat with only one infinite end on the given jets; Minkowski completes the metric, not the nonconstant jets. The sine and sheet examples at zero coefficients lose the sign. Their full charts have complete null lines; the bounded-coefficient linear system also gives all-geodesic continuation for $2+\sin q$ and the bump. A proper connected same-dimensional $C^2$ extension requires a finite null exit: four independent null flows give open reachability by short chains and uniqueness rules out an exit from a null-complete domain.
* Stereographic de Sitter: $-4L^2/p$ diverges at only one endpoint of a **maximal** variable chord; finite cuts may lose both. The hyperboloid is complete by the linear ambient equation, inextendible by the exit test, and finite null arcs on the full cylinder travel less than the antipodal distance $\pi$. This does not restore the chart premise. At the polynomial cone $R=u=v=0$ but $\mathrm{Ric}=-8J$ and $N=30$. The open $10^{-3}$ slab has artificial finite ends. On the natural positive component $N/p\to2(q_--1)<0$ at the negative root; the only finite null escape is to infinity where $R\sim-4q^5$. Incomplete yet not regularly extendible. Neither cut nor extension gives the advertised full-line hypotheses.
* The square-root products separate into complete factors; full-axis smoothing has $H=O(1+|q|)$, so conservation of the square of $x\wedge V/H$ bounds the growth of $q$ by a linear function of $1+|q|$ along geodesics. On bounded argument ranges the remaining position and velocity system has bounded linear coefficients. Thus all continue, not merely the null chords. Full-axis Cauchy slices follow from Minkowski cones. Constant-argument null lines occur only where the position admits a null orthogonal direction, not in a timelike cone.

## 3. Energy, field content and physical regime

Adopt light speed one, $\ell_P^2=G_N\hbar$, multiply physical stress by $8\pi G_N$. Squared-length coefficients and squared-length $q,\ell$ give inverse-square orthonormal entries and inverse-fourth-power normalized contractions. For a conformal free-field trace, [1–3] give

$$360\pi(\alpha,\beta)/\ell_P^2=(n_s+3n_M-18n_v,\ n_s+11n_M/2+62n_v),$$

or $+12n_v$ in the first entry with dimensional subtraction, $n_M=2n_D$. From [2] (2.13a) adding $+\hbar\zeta\int\sqrt{-g}R^2$ to the Lorentzian source action shifts $\alpha/\ell_P^2$ by $-96\pi\zeta$, not $\beta$. No such nonempty list gives negative Euler sign. For positive compensated scalars take $\zeta=n_s/(34560\pi^2)$, $\beta=n_s\ell_P^2/(360\pi)$. Scalar curvature alone then needs at least **6786** scalars on the full-axis plateau, **13572** on the cost-four product, **18096** for uniform supremum below one Planck unit in §4 below; the respective costs do not shrink. This is not a validity test for a semiclassical expansion.

* One unshifted scalar permits $|R|\ell_P^2\le360\pi c$ from the scalar cut alone. At the displayed de Sitter point $R\ell_P^2=90\pi$, amplitudes $(1/4,1/16,1/16)$, $f=11/12,F=7/8$. On the positive mixed product 58 or 13 scalars plus one vector respectively give numerator pairs $(40,120)$ or $(25,75)$ and $R\ell_P^2=27\pi/4$ or $54\pi/5$. On either product $F=1-2\epsilon_q(\alpha+\beta)K$; NEC requires $\epsilon_q(\alpha+\beta)\ge L^2/2$. The spectral minimum $3/4$ has $f=3/4,F=0$. The distinct component minimum requires equal signed $L^2/4$ coefficients, $f=1/2,F=0$, spectral cost $3/2$. Forcing the negative summed product with $\beta>0$ needs $|\alpha R|=3+6\beta K$. Arbitrarily adjusting the traceless conserved $C_s$ changes (9); a small metric cost then says nothing about that addition.
* In fixed-observer unsigned orthonormal norms each sectional entry occurs four times and six enter the double trace twice. Thus $|R|\le\sqrt6\|\mathrm{Riem}\|$. The disjoint sums of at most three entries for each Ricci component give $\|\mathrm{Ric}\|\le\sqrt3\|\mathrm{Riem}\|$, bounding the mixed spectral radius without diagonalization. Even on a cut, $D_*\|\mathrm{Riem}\|\le429/(743\sqrt6)$ suffices for §2 amplitude control. Not conversely: the cone dyad survives and its Cartesian components grow under boosts. Full Cartesian orbits force $p''=0$ under a uniform component bound with $D_*>0$; cuts do not.
* For the joint test require the spectral cut, $D_*\|\mathrm{Riem}\|\le\epsilon$ and variation lengths of **both** scalar and Riemann at orders one and two at least $\sqrt{D_*}/\epsilon$, without division at zeros. Zero coefficients make the extra cuts vacuous, not the sign. Flat cases pass ($f=F=1$). Parallel de Sitter and mixed products have infinite nonzero-curvature variation lengths but component costs $\sqrt{24}/48,3\sqrt{12}/8$; even the product component minimum $\sqrt{12}/4$ fails .01. Lower-curvature de Sitter still misses the chord. Pure Euler products have $f=1,F=1-m$, component cost $\sqrt{12}m/2$ in Euler units. The polynomial has $dR=-144y$ at a nonvertex scalar zero, impossible under the relative gradient test (pathwise Grönwall). L386–391 gives slab infima $731987996996999/750000000000000$, $362992496996749/375000000000000$ by monotonicity; the extension has negative limiting minima $1-16m(q_-),1-24m(q_-)$, not a small-curvature continuation.
* At zero box orient both argument and affine variable by $\operatorname{sgn}\beta$, then use $b_E=1$ units. At a zero of $F$ the residual is exactly $\mp6g$ for physical positive/negative sign, excluding SEC/WEC respectively. For nonconstant profiles $(F^2)'=-(1-2w)N$ prevents return to a positive phase: the only possible start has $w\ge1/2$, and convexity then keeps it there with positive tangent, costing finite affine length. A negative $U$ in the nonpositive phase similarly forces growth backwards with $w>1$. On zero intervals nonzero $p''$ forces $w=1/2$ locally. The resulting nonconstant tail is concave, increasing, with $m\ge1$, mean $w=1/2$ from bounded $q/H$. The bounded primitive in §3.5 retains the tangent $16w-4\le12$. This yields upper mean $-8b_E^2$ without a spectral cut. At cost one monotonicity forces $H=4q$; onto images instead have $F(0)>0$ below $3/2$ and a first positive-argument zero would require $X<0$ against convexity.
* L529–573: the negative slope integral is at most $2/3$; $0<(-q)p''/p'<2$ on the negative side. In the transition $25P_a/27\le-pp''\le P_a$, $1/2<w<1$, whence $1\le m\le1+P_a/12$. The last tail has $m\uparrow C_a/2$, $X=m-C_a$, $\kappa=-2C_a^2$. Thus $c=3/2$, oriented maximum $R=48$, $f=1,\inf F=1-C_a/2$ unattained. Plateau component cost $\sqrt{24}/2$ and squared relative gradient at $4/3$ at least $10460353203/47225249792>0.16$ on **both** axis events exclude the joint test. These are inequalities, not sampled maxima.

**Full-domain conditions**, NEC/WEC/DEC/SEC in that order; Y holds, N fails somewhere, ? unspecified. The point row is local. A negative null projection defeats all four.

| Case | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| Only all-null residual sign given | ???? | ???? | Y??? |
| Flat, inverted and flat continuation | YYYY | YYYY | YYYY |
| Sine / sheet at zero coefficients | NNNN | YYYY | NNNN |
| Stated de Sitter patch and full extension | YYYN | YYYN | YYYN |
| Polynomial cone point / sufficiently thin slab | NNNN | NNNN | YNNY |
| Full positive polynomial component | NNNN | NNNN | NNNN |
| Mixed tuned products exterior / cone | NNNN | NNNN | YYYN / YNNY |
| Euler cost one or smooth full axis, positive / negative | NNNN | NNNN | YYYN / YNNY |
| Negative Euler cost two | NNNN | NNNN | YYNY |
| Cost four either sign; separate saturated ovals | NNNN | NNNN | YYYY |
| Separate .63 exterior / cone | NNNN | NNNN | YYNY / YYYY |
| Unspecified state replacing prescription | geometry dependent | ???? | ???? |

At the polynomial point $E=144g+120J$, $G=-8J$, $T^Q=-144g-128J$. Boosts can suppress the dyad on a unit timelike observer, defeating WEC; the trace-reversed metric coefficient stays negative on a thin slab, giving SEC. On mixed products $E=-3\epsilon_q Kg/2$, $G_{kk}=T^Q_{kk}=-K^2/2$ on variable chords **also outside**, contrary to the old report 3. Bare $H^{(1)}/6=H^{(3)}$ has YYNY outside, NNNN inside; both originally weighted pieces fail all four. After the positive-$\beta$ compensation of the negative product the first still fails all, the third passes all. A radial traceless addition on products is $(C_s/4)H^{(3)}$: for positive $C_s$ the bare signs, negative gives NNNN / YYYY, zero YYYY. Regularity through the nonvertex cone kills that radial integration constant, not general nonsymmetric state freedom.

For the smooth positive example $d_t\le d_r<0$ at positive arguments and $0\le d_t-d_r\le16m(1-m)\le-2d_r$ on the other half imply DEC. Reflection negates entries **and** interchanges the radial causal type. Then $d_r-3d_t$ or $-d_r-d_t$ gives the SEC sums and the plateau violates WEC. For the positive scalar assignment $Q_q=-\beta H^{(1)}/6-\beta H^{(3)}, Q_{\rm grav}=\beta H^{(1)}/6$, $\mathcal T=G-Q_{\rm grav}$, all three are NNNN on this example. The limiting projections divided by $\kappa$ for $E,\mathcal T,Q_q,Q_{\rm grav}$ are $1-C_a/2,1+C_a/2,C_a,-C_a/2$. On the opposite half $R,\kappa>0$, $\dot R$ vanishes at both ends and $R\kappa$ is integrable. Thus $\int Q_{{\rm grav},kk}=-(\beta/3)\int R\kappa<0$ there. On the positive Euler products $Q_{\rm grav}$ is YYNY and $Q_q,\mathcal T$ NNNN. These statements need the **pointwise** Hessian before taking limits or integrating.

**Realization.** Where $N>0$, $\phi'=\sqrt N/p$, $\mathcal V=-A_E-2qN$ with $A_E$ the residual metric coefficient gives the canonical stress and conservation supplies the field equation. It cannot continue into negative $N$ on the polynomial. On the smooth example the whole plateau maps to one field value with potential 6. The Taylor displacement $-N'/\sup|N''|$ fits in the double-distance interval since $N'$ vanishes at the join; $|N'|^2\le2N\sup|N''|$ then gives $C^2$ field matching. The two moving images are disjoint; $4qH\phi''+8(H-qU)\phi'$ tends to zero on both sides, giving a $C^1$ potential. The past slope expansion gives $\phi'\sim(-q)^{-3/2}/\sqrt{p_-}$ and $\mathcal V\sim p_-/q^2$, so zero continuation at the finite field endpoint works. The other end is logarithmically unbounded. The specific exponential density's different force rates in .56a–b are **not** needed for general smoothing. A regular positive-kinetic multiplet must be constant on the plateau by null saturation, radial just beyond by Lorentzian slice saturation, and constant by local uniqueness at $q=5/4$ if its force is locally Lipschitz. This is not a Cauchy argument across a timelike surface. The less regular field realizes $E$ only.

**Pressure.** WEC on the reflected cone requires $\rho=d_r=6m(m-2)\ge0$, hence $m\ge2$ on the relevant branch. Its DEC upper pressure condition and the exterior SEC sum both give $d_r+d_t\ge0$. Thus $\dot w\ge m(4-m)/(2(m-1))$ and $u\ge6m^2/(m-1)$. Cost four forces $m\le4$; monotone $w$ cannot exceed its limiting mean half, so $m'\le0$ and any $m<4$ would force persistent growth of $w$. At the minimum $H=16q$; WEC alone at two gives $8q$. Concavity with positive slope excludes an entire axis. For the uncapped mean the gap over $2(4-m)/3$ is $(m-4)^2/[6(m-1)]$. It gives (16); clipping $U^2$ at 10000 leaves the right side below 9792 for $100<U<200$ since $-\dot w\le U/2$. Above 200 the unused $3/4$ of $-\kappa/2$ covers the adverse slope with coefficient at least $150/w$. The primitive, $w^2$ and $q/H$ give bounded boundary errors. Mean $-128b_E^2=-2/\beta^2$ follows with positive measure. [A07h.8a–d](../../logs/20261229T120003Z.md#L73-L94) already gives the open static costs and a finite-amplitude mean: $d\ell=2\lambda\,ds$ versus the open photon $\lambda\,ds$, hence four times the contraction and mean in the latter convention.

For the **separate** pressure-saturated ovals .50–52, differentiating $m(m-2)\lambda^3$ gives zero, with single maximum $1/512$ at $(m,w)=(4,1/2)$ in the separated form. The $m=2$ boundary has $\dot w=2$, not equilibrium. Positive lower levels are compact regular ovals; $\phi_s=\sqrt{12m(m-2)\lambda^3}/\lambda$ gives the massless stress, not a periodic field identification. The bounded warp yields the same continuation argument as §4. Since $\langle U\rangle\ge8$ from (16)'s first line and distinct turns have distinct $U=2m$, variance gives strict mean below $-128$. On the saturated exterior $R=12m(m+2)/(m-1)$, $\int Q_{{\rm grav},kk}=-(\beta/3)\int R\kappa>0$ per period; $Q_q,\mathcal T$ fail all four. At upper turn 16, $X=-3m(m-2)/(2(m-1))$ and $R_{ss}/\lambda=-8R_m X(m+X)$ give $(g_r,g_t)=(32256/25,254464/1875)$: negative density, not WEC. The full .60–62 threshold isolation is outside v8 and **not independently certified here**. A period integral alone is no pointwise sign.

## 4. Separate journal attacks · .63, .63a, .64 only

**.63 — supported; the upper cost estimate can be made exact.** Assume the two stated interval constructions, extend the indicator by zero to negative affine times, use $8|\beta|=1$ and the stated fixed split. Convolving on the full line with the positive unit-mass kernel gives $0<d<1/4$. With $y=\tanh t$, the first four kernel derivative ratios are $-2y,6y^2-2,16y-24y^3,16-120y^2+120y^4$, bounded in magnitude by $2^j$. Differentiating the complementary indicator convolution as well gives

$$ |d^{(j)}|\le (2/\mathcal L)^j\min(d,1/4-d),\qquad 1\le j\le4,\quad \mathcal L\ge1.$$

Thus $3/64<\lambda=(1-d)/16<1/16$ and $\dot{\log q}=1/\lambda$ covers $(0,\infty)$ with two infinite affine ends. Direct differentiation gives $w=(1-\dot\lambda)/2$, $4\lambda m=1-\dot\lambda^2$, $X=\dot w-m$. In particular $m>4+3d$ and $|\dot w|\le\min(d,1/4-d)/8$. This beats the negative pressure lower bound strictly since $m(m-4)/(2(m-1))>(m-4)/2$. Thus $d_r>0>d_t$, $d_r+d_t>0$, giving exactly the two different residual rows in §3. Moreover $\kappa=2X/\lambda<-128$ at **every** finite event on the normalized variable chord, and $T^Q_{kk}\le\kappa$. Both integrals diverge negatively. Equality of an upper mean is not pointwise equality.

Here $16/3-m\ge(16/3)(1/4-d)/(1-d)$ offsets even the positive $\dot w$ contribution. So $u/8=m+\dot w/2<16/3$, $|v|/8=3|\dot w|/2$ is smaller, and $96<R=24(m+\dot w)<128$. Arbitrarily deep occupied centers approach the upper endpoints. Therefore **the spectral supremum is exactly $16/3$**, $\sup |R_{\rm phys}|=128b_E$, $f=1,\inf F=-13/3$, not attained. This improves the journal enclosure, not the manuscript theorem. On the positive side $\sup |R|\ell_P^2=5760\pi/n_s$ for the compensated counts. The component amplitude alone is at least $|R|/(8\sqrt6)>12/\sqrt6$ in these units. No joint small-and-slow example.

**.63a — realization, geometry and a further split check.** With $s=\log q/2$, $dr=\sqrt\lambda\,ds$, the smooth field $\phi_r=\sqrt{d_r-d_t}$ stays bounded above and away from zero, hence is invertible onto the real line. The exterior potential is $-(d_r+d_t)/2<0$ and interior potential $+(d_r+d_t)/2>0$. Substitution and conservation with nonvanishing gradient give a canonical scalar on each domain, not one shared potential or an anomaly state. The product times are Cauchy by finite spatial travel on bounded time intervals, unchanged by positive rescaling. The slice velocity times $\lambda$ is parallel; slice affine speed factor $1/\lambda$ and normal speed from the conserved signed norm remain bounded, including null projected motion. Complete slices and $r\in\mathbb R$ then give all-geodesic continuation. Minkowski conformality gives achronality; null-chain reachability excludes a regular connected extension. A finite positive-argument cut instead has a finite affine endpoint and extends back into this example.

The adapted normal derivative is $2\sqrt\lambda\,d/d\ell$ and $z=\dot\lambda/\sqrt\lambda$. Covariant derivatives of the normal projector cost $O(\mathcal L^{-1})$ and its second derivatives $O(\mathcal L^{-2})$ by the warped connection, as do the corresponding curvature derivatives. The lower scalar bound also keeps Riemann norm away from zero. Hence both **relative** rates can be made small in the adapted frames but not the amplitude. This is not uniform over boosts.

**Additional analytical check, positive exterior only.** With the same compensated assignment as §3, the finite term has **YYNY for both block schedules and every dilation $\mathcal L\ge1$**. Indeed the radial and tangential Hessian entries of $R$ are $R_{rr}$ and $zR_r$ (subscripts here denote proper derivatives). Thus

$$48g_r=R^2/2-2Rv-6zR_r,\qquad 48g_t=-R^2/6+2Rv/3-2R_{rr}-4zR_r.$$

The kernel bounds give $|\lambda^{(j)}|\le2^j/128$ for $1\le j\le4$. Differentiate $4\lambda m=1-\dot\lambda^2$ twice and use $R=24(m-\ddot\lambda/2)$; §7 gives $|\dot R|<44, |\ddot R|<116$, $|R_{rr}|=|4\lambda\ddot R+2\dot\lambda\dot R|<31$, $|zR_r|<2$. With $|v|\le3/16$ and $96<R<128$, these yield $g_t<0$ and $g_r+g_t>0$. The radial pressure therefore exceeds the positive density, while the tangential null tests saturate. Subtracting this term from $T^Q$ or $G$ leaves $Q_q,\mathcal T$ **NNNN** by the strictly negative null projection. This is not an application of the oval thresholds, nor a negative-sign field assignment. Require another check before transfer.

**.64 — supported.** On a constant-indicator interval the errors in $d$ and its first two derivatives decay as $O(e^{-2a})$ for distance $a$ to the nearest edge at unit dilation. The expression for $\kappa$ is smooth on the closed bounded jet range with $\lambda\ge3/64$. The integral error is therefore bounded independently of interval length, including a truncated last interval. The two limiting contractions are $-128,-2048/9$, difference $-896/9$. The switch error divided by observation length vanishes in both constructions. For cubic starts the occupied measure is $O(S^{2/3})$, switches $O(S^{1/3})$ through $S$; the mean tends to $-128$ despite different curvature limits along gap and block centers. Alternating lengths $2^{2^j}$ each dominate the preceding sum; occupied fractions have liminf zero and limsup one. Continuity of the running average gives the entire closed cluster interval $[-2048/9,-128]$. A finite shift of start costs $O(1/S)$ by boundedness. At fixed dilation replace the edge decay scale by $\mathcal L$; no estimate uniform in growing dilation at fixed $S$ is needed. Neither case gives finite ANEC or contradicts §3.7.

## 5. Primary comparisons

Numbers [1]–[14] follow [v8 references](lorentz-jet-rigidity.md#references). I inspected the indicated full texts at equation level; page numbers below are PDF pages unless printed pagination is specified.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=10), pp. 10–11 (3.4)–(3.9) and following paragraphs: $-aE_4+cC^2+d\Box R$, Majorana counting, shiftable box term. Their radiation exclusion uses domain-wall conditions, not general Lorentz profiles.
2. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1#page=9), p. 9 (2.13a,b), pp. 14–15 (4.1)–(4.3): same first and opposite third tensor, $+12$ vector box weight, conformal vacuum versus radiation in closed Robertson–Walker. Not a state theorem on these domains.
3. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–9 (2.3)–(2.10), (2.13), (2.15)–(2.18), p. 11 (2.27)–(2.28): Dirac counting, both schemes, Euclidean radiation constant fixed by pole regularity, closed de Sitter continuation. Do not infer the Lorentzian action sign or use printed (2.14) for this derivation.
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98#page=2), §2 (1)–(3): opposite signature and Minkowski square, scalar with potential; ansatz overlap, not (8).
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1#page=6), pp. 6, 8 Lemmas 1–2 and (4.2): complete zero-null-curvature **background** and convergence on rescaling, or bounded factors to transfer completeness. v8 assumes rescaled completeness and only gets convergence directly at zero box with $F>0$.
6. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1#page=14), pp. 14–15 (24)–(27): horizon expansion plus entropy derivative matches $2\theta+\dot{\log f}$ at zero Euler, not their horizon argument.
7. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2#page=4), pp. 2–4 (1.1), Definitions 1.2–1.3, Theorem 1.6(i) and following paragraph; pp. 16, 19–20 (4.7), Theorem 5.1 and proof after Lemma 5.2. At dimension five with potential $-\log f$, curvature is $\kappa-\ddot f/f$ and measure $f\,d\ell$. Printed extra completeness proviso excludes finite five, but proof invokes weighted completeness for the changed metric. One chord supplies neither global NCD nor all-geodesic completeness.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1#page=4), pp. 2, 4–5 (2), (11)–(13), (16)–(18): spatial warp, non-anomalous positivity, derivative counterterm removed. Not v8's unrestricted coefficients; no allegation about (15).
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=13), pp. 13–14 (3.5)–(3.11): radiation, cosmological term, first-order reduction, nonzero velocity at (3.8). No such substitution in v8.
10. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2#page=2), pp. 2–3 (3), (6)–(9): opposite fluid signature, Hessian of action derivative distinguished from matter sign. Not an identification of the effective-fluid WEC with residual WEC.
11. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), printed p. 3730 §§V–VI: perturbative constraints when corrections must stay small, not mandatory simply from quantum origin; vacuum qualification with matter explicitly noted.
12. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6), printed pp. 1954, 1957–58 (6)–(9), (30)–(38): geometry on left, perturbatively expandable closed matterless branch, $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$. Not a coefficient dictionary for (8); a tuned $L^2\propto\hbar$ has no fixed classical radius.
13. **Unchecked** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson 1983](https://doi.org/10.1103/PhysRevD.28.271), [1984](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X). Publisher PDF requests returned 403; search records and abstracts not substituted. S11a remains open.
14. [Li–Wu–Yu v2](https://arxiv.org/pdf/2004.02080v2#page=4), pp. 4–5 (2.1)–(2.3), (2.7), (2.11)–(2.15). At spatial sign $-1$, stiff ratio one and rescaled coupling $|\beta|$, the already published-in-preprint background equations give $a_0^2=|\beta|/2,\rho=6/|\beta|$, i.e. $1/16,48$ here. See P2 for variation convention. No stability or theory transfer.
15. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2#page=16), p. 6 (3.8), p. 16 Appendix C Proposition 7 and proof. On the open branch $a=\sqrt\lambda$ is bounded above and away from zero, with bounded Hubble rate and proper-time derivative. The negative inverse-cubic contribution alone already forces divergent negative effective total. It does not compute the block occupation formula, exterior pressure or jet-clock mean.
16. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=3), pp. 3, 6–8 Definitions 1.1–1.2, Lemmas 2.1–2.4: conformal embeddings of globally hyperbolic domains, weights one and three, propagator and microlocal transport. For the full chart, exterior or one cone, restrict flat vacuum to the causally convex flat domain (no return from the future cone and no entry into the past cone from outside), then divide its two-point kernel by one factor $1/p$ at each point. A generic cut need not qualify.
17. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 4, 7–8 (5)–(7), (28)–(35). Before dropping derivatives, their $\bar H=-H^{(3)},\bar I=H^{(1)}$, coefficient $-1/(5760\pi^2)$ and second coefficient minus twice it give equal positive field coefficients after conversion if flat stress is zero. This conditionally targets **$Q_q$**, not $T^Q$ after compensation. Compact supported deformation and lower-bound assumptions for their sampled violation are not satisfied generally. No arbitrary traceless term, spinor state, boundary prescription or negative Euler sign follows.
18. [Gohain–Bhuyan v3](https://arxiv.org/pdf/2404.01355v3#page=3), pp. 3, 5–6 (6)–(7), (25), (28)–(29). At unit open radius, zero dark radiation, stiff fluid and $8\pi G_N=1$, the first two give $\rho=3(\alpha_{GB}-1)$ and $1-2\alpha_{GB}=-\rho$, hence $\alpha_{GB}=2$. Use these equations, not the different bracket of preprint (28). [Journal edition](https://doi.org/10.1088/1402-4896/ad5238) PDF returned 403; corrections unchecked. No public erratum, priority or uniqueness claim.

## 6. Documentary proof and chronology audit

I fetched all 27 files at [ac594619384a5e967345031d24b2ecf6b5ba4809](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) and compared SHA-256 against the original exports: Challenge, Main, Statements, receipts, checksums, comparator, Lake request, manifest and toolchain matched in all three projects. All seven checksums per project matched. Each comparator names one theorem, Challenge versus Main, Nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. All listed receipts report accepted, exit zero and matching statement/proof pairs. P = paranoid, otherwise plain; submission numbers **reported**, not authenticated.

| Project · submission → receipts | SHA-256 Challenge / Main |
|---|---|
| [Plane](../proofs/anec-small-plane/) 132 → 88, 95P | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5` / `e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/) 183 → 144, 145P | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` / `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/) 254 → 223, 224, 225, 227, 230, 232, 245P | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497` / `8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

Lean `v4.35.0`; Mathlib `inputRev` `v4.35.0`, resolved revision, Lake request and recorded export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. [Manifest](../proofs/anec-small-lorentz/lake-manifest.json) resolutions agree for plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607` (abbreviated here). Raw historical job logs, exact historical dependencies/cache/comparator environment and ordered pre-backfill submissions are not established by exported sidecars. Historical executions remain **internal-only, not replayable as run**. A clean independent pinned comparator replay is still required. No Lean or proof job run.

* [Jet Challenge](../proofs/anec-small-lorentz/Challenge.lean) 9–18 and 36–56 equal [Main](../proofs/anec-small-lorentz/src/Main.lean) 9–18 and 215–235. `LorentzClass.lorentz_class_rigid` is three parameters, six whole-line functions, positivity, five pointwise laws, three weighted absolute cuts, $c\le3/11$, sign and simultaneous vanishing. Clause two checks only identity derivative, scalar cut and polynomial sign. Specification `sorry` is not Main. Plane Main 11–181 equals jet Main 22–192; `SmallCurvaturePlane.small_curvature_plane` includes extra plane and Liouville conjuncts. Jet Main 286–340 specializes with unit weight, $4m$, $H\,\mathrm{dfL}$, onto primitive of one, **not** surjectivity of $Q$.
* [Bounded flux](../proofs/anec-small-lorentz-rigid/Challenge.lean) 12–23 equals Main 80–91. `LorentzRigid.lorentz_rigid` requires a positive bounded profile on the whole **argument** line, bounded correction, auxiliary coefficient and profile times slope, three derivative laws, flux identity, strict coercivity and two divergent inverse-square primitives. [Small16 §9.3](../anec/round2/small16.md#L224) `8341f24f82bf` includes the refinement $6/\min(8,6+8|\alpha/\beta|)$ with strict cutoff; $2\alpha R+\beta(4u-2v)$ gives the two estimates. The application and §4 end extension are analytical, not the root.
* [Public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/lorentz-jet-rigidity.md&per_page=30) and rehashed snapshots, oldest first (revision → digest prefix): `6d93a11→02ceaf872afd`, `fdf8f32→bcb61a880f45`, `08faa4f→7184aa9efc8b`, `9827897→657291567e29`, `681e4c2→edeae4361416`, `78aa572→4dbeffcb87f9`, `d0b025b→75eba34d0343`. I matched archived reports 1 at v1, 2–3 at v2, then pairs 4–5 through 12–13 at v3–v7. Reports 1–3 target **v1**, no established v2 pair or within-snapshot order. No v8 public listing established, no approval transfers.
* Pinned [Track B v7](https://github.com/benbromhead/alcubierre_metric/blob/c608b37020a47f4b010d6860a273367b4362dccb/research/papers/non-frw-anec-counterexamples.md#L746-L879) `4269cb3878d7c47ffed0151120ffa0e119ede0b4cd9d6390bc57ecab4624d3ab` and [flat v8](https://github.com/benbromhead/alcubierre_metric/blob/433293c83b710065463c944826c033557bd17207/research/papers/flat-frw-rigidity.md#L265-L295) `33e7cb84a8ed024eb01e8bd263947e36eefc9d8ba6c9fd17434026e10b3ff485` matched the original tree. Track B L45–51, 763–829, 838–859, 879 separates assigned and net tensors, jet target, half proof, v7 exponent comparison and $3/4$ with **whole-line absolute integrability**, not v8's selected-end premise. It uses scalar component tests at .01 both orders, not the two curvature norms with powers of .01. Flat §§4–4.1 assumes global residual NEC and full flat FRW with both affine ends; universal staticity for $\alpha=0$ or $\beta+9\alpha\le0$ there does not follow from merely covering the argument axis here.

## 7. Independent runnable calculation · S12a/b

I ran the following independently written standard-library Python in an isolated eval namespace (`exec(compile(calc,'<independent calculation>','exec'),{'__builtins__':__builtins__})` with `calc` the block). Reproduce with **`python3 -I -B -`**, block on stdin. Signature $-+++$, $p>0$, ordinary argument jets, physical coefficients. The connection uses first and second derivatives of $\log p$; contract directly for Ricci, use the differentiated scalar identity for its Hessian, check all 16 residual components, including generic jets of each causal kind. The first four numbers after `cone` are radial and slice mixed coefficients (coincident at the cone), $N,\kappa$; product rows prepend physical sign and oriented $m$. Finite exact substitutions are diagnostics, **not** proofs of general tensor identities or bounds. The last four budgets use the proved derivative inequalities in §4. No supplied program executed. Not Lean.

```python
from fractions import Fraction as F
from itertools import product
I=range(4); s=(-1,1,1,1)
def stress(x,jets,a,b):
    y=[s[i]*x[i] for i in I]; q=sum(u*v for u,v in zip(x,y))
    p,t,h,j,l=map(F,jets); H=p*p
    def flat(i,k): return s[i]*(i==k)
    def con(k,i,r,z):
        return flat(i,r)*s[k]*z[k]-(k==r)*z[i]-(k==i)*z[r]
    d=[2*v*t/p for v in y]
    dd=[[2*flat(i,r)*t/p+4*y[i]*y[r]*(h/p-(t/p)**2) for r in I] for i in I]
    def C(k,i,r): return con(k,i,r,d)
    def ric(i,r):
        return sum(con(k,i,r,dd[k])-con(k,i,k,dd[r])+
            sum(C(k,k,z)*C(z,i,r)-C(k,r,z)*C(z,i,k) for z in I) for k in I)
    pairs=list(product(I,repeat=2)); B={ij:ric(*ij) for ij in pairs}
    def tr(A): return H*sum(s[i]*A[i,i] for i in I)
    R=tr(B); m=p*t-q*t*t; X=q*p*h; u=12*m+4*X; v=u+8*X
    assert R==3*u+v
    Rp=24*(3*(p-q*t)*h+q*p*j); Rpp=24*(-3*q*h*h+(4*p-2*q*t)*j+q*p*l)
    S={(i,r):4*y[i]*y[r]*Rpp+2*Rp*(flat(i,r)-sum(C(k,i,r)*y[k] for k in I)) for i,r in pairs}
    sq={(i,r):H*sum(B[i,k]*s[k]*B[k,r] for k in I) for i,r in pairs}
    assert tr(sq)==3*u*u+v*v
    N=8*a*p**3*(q*l+4*j)+p*h*(2+16*(a-b)*m-40*a*X)
    A=(-R-a*tr(S)+b*(R*R/3-tr(sq)))/4-q*N
    for i,r in pairs:
        g=flat(i,r)/H; z=B[i,r]
        one=2*S[i,r]-2*g*tr(S)+g*R**2/2-2*R*z
        three=sq[i,r]-2*R*z/3+g*(R**2/4-tr(sq)/2)
        E=z-R*g/2+a*one/6+b*three
        assert E==g*A+4*y[i]*y[r]*N/H
    return A+4*q*N,A,N,2*p**3*h
for x in [(2,1,2,3),(3,1,-2,0),(1,1,0,0)]:
    stress(x,[3,-1,4,-5,2],F(-2,7),F(1,8))
print('cone',*stress((1,1,0,0),[1,0,-1,1,0],1,1))
for e,x,m in [(1,(0,1,0,0),4),(-1,(1,0,0,0),4),(-1,(2,1,1,0),2),(-1,(2,0,0,0),1)]:
    q=F(4*e,m)
    print(e,m,*stress(x,[4,2/q,-1/q**2,3/(2*q**3),-15/(4*q**4)],0,F(e,8)))
print('axis lower square',144**2*F(1,8)*F(4,3)*F(9,4)**4*F(9,16)**2/F(7,3)**6/28**2)
# uniform derivative budgets for the block metrics
lo=F(3,64); a,b,c,d=[F(2**k,128) for k in range(1,5)]
M=F(16,3); M1=(a*b/2+M*a)/lo; M2=((b*b+a*c)/2+M*b+2*M1*a)/lo
R1=24*(M1+c/2); R2=24*(M2+d/2)
print('affine and normal budgets',R1,R2,R2/4+2*a*R1,2*a*R1)
print('means',*[ -F(128)/(1-i)**2 for i in [0,F(1,4)]])
```

Observed output:

```text
cone 144 144 30 -2
1 4 48 -48 24 -128
-1 4 -48 48 24 -128
-1 2 0 16 2 -32
-1 1 6 6 0 -8
axis lower square 10460353203/47225249792
affine and normal budgets 1045/24 4171/36 69871/2304 1045/768
means -128 -2048/9
```
