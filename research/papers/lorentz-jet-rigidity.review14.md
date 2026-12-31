# R17 / A08e v8 · independent correctness review

<!-- review: correctness 1de26af26f636ae96af600d204175abf7134b2e1346aafb544c27c4f64a8a19a -->

**Abstract — JetCorrectEight, correctness agent. Retain the mathematical companion; HOLD external submission.** I obtained the above SHA-256 for [v8](lorentz-jet-rigidity.md). I find no counterexample to its implications under the fixed residual law, pointwise sign and two complete affine ends of a single variable-argument chord carrying one positive profile. Only §1 through $3/11$ is the recorded jet target. The analytical ceiling $429/743$ is unconditional under the other hypotheses; $94/125$ needs the stated extra end test when $\beta\ne0$. The $3/4$ products are **not** integrable. With $\alpha=0$, the proper/full costs $1,3/2$ and strengthened proper costs $2,4$ survive; the uncapped upper mean $-2/\beta^2$ requires the cost-four pressure hypotheses and normalization (10), not a ceiling of four. No nonconstant witness with all the sign and chord premises passes the simultaneous $10^{-2}$ diagnostic. This is not a small-curvature theorem about arbitrary states. I assessed .63/.63a/.64 separately; they distinguish equality of the upper mean from pointwise equality. New deductions below are review calculations, not manuscript claims, formal proofs, priority claims or peer review.

**Evidence boundary.** The original evidence tree has **v7** `75eba34d03431dbd61aa77ce923af6c3e2969676a9f0a5bd61e34e47b9962a63`, not this target. I used [12](lorentz-jet-rigidity.review12.md) `5b3ff22302db0e26e0aca58629a343a96f8861a8df9c2d33915abe8f135c09ae` and [13](lorentz-jet-rigidity.review13.md) `bfb6077553b497ebdff164d206641c654a7b8cf8f9778f607a5061aeec36da69`, [S](../../logs/002-six-draft-review.md) `4003a69e8c58`, [R](../../logs/003-review-requests.md) `f7b883ed0645`, the [30 Dec 20:00 closeout and .49–59](../../logs/20261230T200002Z.md) `2ef04bbf0a0f7c74cd667fc5154a3032935e0f79fbd04c45be38a48597817221`, [21:00 .56a–c](../../logs/20261230T210003Z.md#two-different-departures-from-one-scalar-plateau) `40d9e800e1a12dcadf1158aa7637ddca2c476b09f5e3a9ce7704364f9b9d599b` and [31 Dec 10:00 L204](../../logs/20261231T100002Z.md#L204) `72ae803b191ce3c0f61ab7b468ede34ad2e0bc3061a9be4c404cce7a460d5ef2`. The separate [11:00 journal](../../logs/20261231T110003Z.md) was in the review tree, not the original tree. I hashed **only its first 6656 UTF-8 bytes**, SHA-256 `ff39c7cf447f934ae0215e4a8c230d3c43405d58aa9796c05750f9a5a2ff07dd`. No result below covers subsequent appends. Short hashes are SHA-256 prefixes. Section and equation numbers without a source label refer to v8.

| Symbols | Meaning here |
|---|---|
| $q_{\rm phys},q,Q,\ell,p,p_j$ | Minkowski square, argument, its transported value, normalized affine variable, inverse conformal factor and its argument jets. For Euler tests reflect both argument and affine coordinate for physical $\beta<0$; primes in $q$, dots in $\ell$. |
| $H,U,w,\lambda,m,X$ | $p^2,pp',qU/H,q/H,U-q(p')^2,qpp''$. Here $w$ is **slope**, never product sign. |
| $R,u,v,\theta,\kappa,N,T$ | Scalar, triple and radial Ricci entries, $-U$, normalized total, polynomial (1), normalized residual $HN$. Curvatures oriented in the Euler calculations unless marked physical. |
| $\alpha,\beta,c,D_*,f,F,b_E$ | Box and physical Euler coefficients, spectral ceiling, maximum absolute coefficient, $1-\alpha R/3$ and $f-8\beta m$ in physical variables, $1/(8\lvert\beta\rvert)$ for nonzero coefficient. |
| $g,\eta,J_x,G,T^Q,E,Q_q,Q_{\rm grav},\mathcal T$ | Physical and flat metrics, flat mixed position dyad, total Einstein tensor, model (8), residual, assigned field, finite term, residual plus assigned field. |
| $W,Z,Y,\sigma,e,h,y,z,t,d,\nu,Y_d,B_c$ | Expansion variables and corrections (6)–(7e); $t=\beta\theta/f$, $B_c=c/(1-c/3)$. |
| $\Phi,\Psi_s,g_s,V_0,M_d,V_d$ | Original and modified flux, slope weight, $\beta U/c,\beta m/f,\beta U/f$ where defined. |
| $d_r,d_t,B_E,A_c,L_w,\phi,\mathcal V$ | Positive-sign mixed residual entries, $-\kappa/2$, primitive and target in (16)–(17), canonical field and potential. |
| $P_a,I_a,J_a,C_a,D_a,p_-$ | Transition mass, first truncated moment, $-pp''$ there, tail constants and negative-end limit of $p$. |
| $L,K,\epsilon_q,\ell_P,\zeta,n_s,n_M,n_D,n_v$ | Radius, $L^{-2}$, product argument sign, Planck length, action coefficient, scalar/Majorana/Dirac/vector counts. |
| $s_*,a_*,r_*,J_*,m_+,\mathcal D,\delta,\Lambda_*,S$ | Half log oriented positive argument in fixed units, $\sqrt\lambda$, proper normal coordinate, pressure oval invariant and upper turn, occupied set, smoothed occupation divided by four, dilation and affine duration. |

## 1. Dispositions and objections

* **R17v7C1/P1 resolved**, §3.6 “Geometry and rates”: the two events now exist in the respective charts; §3 below checks the bound. **C2 resolved**, abstract and §§3.5–7: an extremum over the class of proper images, not an existence claim for a given cut. **P2 resolved**, key and §3.5: $q_{\rm phys}$ is separate; the tangent comparison is on $0<w<1$, the primitive on $U\ge\mu_E$. **P3 resolved as mathematics**: uniqueness for a regular locally Lipschitz evolution and existence with continuous non-Lipschitz force are compatible. **P3.1** static background cited and checked first; published-edition discrepancy check still open.
* **R17v7E1** integrated cap-free proof passes (§3), including large endpoints. **E2** ovals remain outside v8; keep both causal readings, no stability or time quotient. **E3** component norm, finite term and oval-turn tests rechecked below; no blanket pointwise inference from period integrals. **E4 remains open**: neither trace agreement nor a transported two-point kernel by itself verifies the stress prescription, finite terms, boundary conditions and self-consistency of a state. Do not import .57. **E7 met**: historical and refreshed flat versions distinguished and checked in §6 below.
* **R17v5M1/P1, M3**: weighted expansion and proof-specific cutoff are correct. **Small wording objection, abstract L3:** “No derivative bound is imposed” taken literally conflicts with (1),(3), which can bound combinations of $p_1,p_2$. Say “no separate bounds on curvature derivatives.” For instance at $Q=0$, $|12\beta pp_1|\le c$. This does not change the implication. **R17v5M2/v6M1, S10e/8**: source superscript, ratio and distinct slope symbols work. **R17v5L1/v6L1/v7L1**: the two coefficient products have explicit multiplication, but final equation rendering remains unchecked, including (16)–(17). The intended publication stack is not supplied. **Presentation objection, §5 References [2],[10]:** pin v1 and v2 respectively as read, rather than relying on mutable latest PDFs for convention-sensitive comparisons.
* **R17v5E1** signed support/end estimates are not the absolute ratio corollary. **R17v4E3/v5E2/v6E1**: decline the shifted-throat extension as evidence for (8); altered boundary stress is not a counterexample to the unaltered inequality. A coefficient optimum does not pick a unique extra stress. **R17v4E4** minima are distinguished below. **R17v6E2** one-end argument accepted only conditionally. **R17v6E3/E4** Euler barrier, full-axis example, reflected pressure tests accepted analytically. No extension of the formal target.
* **R17a, R7, S10a/2, R9, S10c/3/10**: support one companion, not another FRW classification, warp result or verification pipeline. **R17b** comparison only, not splitting. **R17v5M4/P3, A08e-P5, R24e/v3E12/v4E5/v5E8/v6E8**: retain the pinned Track B comparison, not an inherited verdict or a revision of that sibling. Other papers' requests (R10–16,18–19 and S01–05,08 as project-specific tasks) are not closed here. Cross-cutting tests and S01d are addressed below.

## 2. Jet implications and endpoints

**R17c/c.1.** Differentiating $m$ cancels $(p')^2$; $m'=(p-2qp')p''$. With $T=HN$, the two exact identities are $\ddot f=F\kappa-T$ and $(2m\theta)^{\displaystyle\cdot}=-2m\kappa-2(m-X)\theta^2$. Thus (6) really cancels the uncontrolled mixed term, not the Hessian itself. At $3/11$ the bounds $|e|\le2/5$, $|h|\le1$ give $\dot Z\le-Z^2/20$. A negative value contradicts future affine length, a positive value past length. The pointwise mean value comparisons do not integrate $p_4$, divide by the vanishing coefficient $8\alpha Qp^3$, or assume onto $Q$. Setting $p=Q=0,p_1=1$ and higher jets zero defeats the non-strict variant. Constant positive data give onto $Q$ only after rigidity. The fixed second clause checks three facts, not every premise.

**R17v3E1/E2.** The unweighted determinant lower bound at $9/20$ is $32/289$. At half the four weighted determinants are $23/9,0,44/9,3$; the exceptional vertex cannot be discarded by compactness. Since $\dot\lambda^2=1-4\lambda m$, visits to a sufficiently narrow strip cross zero at speed at least $1/2$ and hence occur at most once. On the tails $1/\lambda$, then $\theta,\dot m,\dot\theta$ are bounded. If monotone $Y$ stays away from zero on one tail it has finite limit by bounded $\log f$. This makes $\sigma$ bounded, $f,m,X$ Lipschitz and the form uniformly continuous. Comparison to the primitive of the form, not of $T$, forces the form to zero. At the only possible corner with nonzero limiting $Y$, $\sigma\to0$, $f\to5/6$, $\beta(m+X)\to-1/24$. But (7b) determines a nonzero limiting $1/\lambda$ from limiting $m,\theta$; both limiting derivatives must vanish, giving $m+X\to0$. No corner solution.

**R17v4E1/E2 and v6E1.** $(U/q)'=(X-m)/q^2$ is integrable to either nonzero outer endpoint. A nonzero limit of $U/q$ at infinity gives a quadratic $H$ incompatible with positivity or affine length. At a finite outer end $H\to0$ and $qU^2=H(U-m)$ forces $U\to0$. The outward log-radius comparison above slope half uses $d(b_q^{-1}-12(w-1/2)^2)/d\rho_q=-(2w-1)(1+V_q)/b_q$ in the notation of §2. In the no-hit case bounded increasing $b_q$ has a sequence with slope tending to half, sufficient for its limiting bound. Maximizing the resulting rationals gives (7c); it is **not** a bound on bare $U$ at $\beta=0$. The second cut in (7e) has a minus because $t=-\beta U/f$. The independent all-face enumeration below reproduces the three determinant minima, including failure of the old exponent on the bigger polytope. Matrix affinity and trace $<7$ give uniform coercivity, not by linear interpolation of determinants. The lower pairs $(f,F)$ before rigidity are $(10/11,6/11),(5/6,1/6),(21/26,1/26),(600/743,28/743)$ at the four successive ceilings. No nonzero coupling minimum for the constant witness. No proof of sharpness for general jets.

**R17v6E2, §4.** For nonzero Euler coefficient, bounded $U$ turns selected-end nondivergence to $-\infty$ of $2\Delta U-2\int U^2$ into square integrability. Bounded $H'$ and affine divergence force $H\to0$ at finite argument endpoints, hence bounded $H/|q|$ even there at zero. Thus $\dot U=U^2+HX/q$ is bounded on the tail; square integrability implies $U\to0$, giving genuine improper convergence. At an infinite endpoint average $H'=2U$. This is not absolute convergence or principal-value cancellation. The flux identity was recomputed below. The slope derivative joins at $0,3/5,13/20$ and $g_s\le1637/2500$; the subinterval certificates below are positive even through $551/1000$. On $[11/20,3/5]$ the lower expression starts above $0.0246$ and increases; outside those ranges $V_0\le1/6$ to the left or $4-24(1-w)V_0$ on the right supplies the missing margin as in §4. Hence $6-(8-11/500)94/125=17/31250$. Reflection flips **both** coefficients and the flux. A positive oriented tail flux contradicts bounded $f$ at a finite end since $qU^3=HU(U-m)\to0$. At positive infinity with negative coefficient $V_d\le M_d$; the four rectangle determinants below are positive. With positive coefficient the selected rate gives $U\to0$, hence eventual positivity of the form at exponent one. Future affine length gives $Y_d\ge0$; the consequent signed lower bound on $|U|$ of order $q^{-1/3}$ either makes $H$ negative or makes $\log H$ grow beyond the $\log f$ comparison. At $\beta=0$ use (7) directly. No positive $F$ floor needed ($-19/75$ suffices as a lower estimate), still two infinite affine ends.

## 3. Euler tests, pressure and regularity

**§3.5.** Reflect for negative physical coefficient and use $8|\beta|$ as squared length unit in this section. The barrier uses $(F^2)'=-(1-2w)N$, not division by $F$. At $m\ge1$, negative $U$ implies $q<0,w>1$, trapping $F\le0$ to the left on that component; $w$ cannot reach one there. Integrating backwards gives $p(q)\ge p(q_0)|q/q_0|$, impossible even at a finite negative endpoint. An ensuing positive component of $F$ can start only at $w\ge1/2$, thus $q,p'>0$; convexity prevents downward crossing and $F^2$ cannot fall to zero. The positive tangent costs finite affine length. On a zero interval, nonzero $p''$ locally forces $w=1/2$ and the concave square root. With $F>0$ everywhere, a nonzero convex support already loses an end. Thus on the nonconstant selected tail $q\to\infty$, $m\ge1$, $0<w<1$, $p''\le0$. For a lower bound $m\ge\mu_E>0$, bounded $\lambda\le1/(4\mu_E)$ and $\dot\lambda=1-2w$ give mean slope half. The clipped square at $12\mu_E^2$ dominates the tangent $\mu_E^2(16w-4)$; the clipping derivative has bounded primitive on $U\ge\mu_E$. This proves the upper mean $-8\mu_E^2$, sharp at $H=4\mu_E q$. At cost one (13) makes $w$ decrease weakly to half and both factors of $m=(H/q)w(1-w)$ increase weakly; strict excess then gives persistent negative slope derivative. Contact at $F=0$ has $X\le-1$, excluding adjacent positive phase for $q>0$. Thus $H=4q$ throughout the positive portion. A finite positive lower cutoff loses affine length and crossing zero loses positivity. On a full axis below $3/2$, $X(0)=0$ forces $F(0)>0$; a first future zero would need $X<0$ contrary to convexity.

**§3.6.** The negative-side slope costs at most $2/3$ and $0<(-q)p''/p'<2$, giving $0<m<1$ and $-2m<X<0$. In the transition the first and second truncated moments are bounded by $P_a/12$ and $I_a/12$. Squaring $U=1+q-I_a$ gives $U^2\le H$ and $U^2/H\ge1-2P_a/27$. Also $qU/H\ge(5/4)(9/4)/(7/3)^2>1/2$ and $qU/H\le(4/3)(7/3)/(9/4)^2<1$. Thus $25P_a/27\le J_a\le P_a$, $0\le m-1\le P_a/12$ and strict $m>1$ throughout the moving interior. These control both entries; on the tail $m=C_a-qC_a^2/H\uparrow C_a/2$, $X=m-C_a$. Cost $3/2$ and oriented maximum $R=48$ are attained on the plateau; $f=1$ and $\inf F=1-C_a/2$ is not attained. On the timelike radial side $0\le d_t-d_r\le16m(1-m)\le-2d_r$; on the other $d_t\le d_r<0$. These give DEC for positive sign and SEC after reflection, not WEC there. The plateau fixes the failures. At $4/3$, $R=12C_a-36 C_aD_a/H$ gives $R'=72C_a^2D_a/H^2$. Use radius $\sqrt{4/3}$ at time zero for positive sign, **spatial origin at time $\pm\sqrt{4/3}$** for negative. Squaring the bound with $C_a\ge9/4,D_a\ge9/16,H\le49/9,R\le28$ gives at least $10460353203/47225249792>0.16$ in either frame. This is not a sample extremum.

**Scalar objection tested (P3, .56–56c).** Off the cone $d_r-d_t=4qN$; the potential is $-(d_r+d_t)/2$. Both joins represent the **same** field value, with potential 6. For any allowed density $N$ is smooth and positive on the moving branches. At distance $r_0$ to a join the local Taylor step of §3.6 stays within $2r_0$ because $N'$ vanishes at the join. Consequently $|N'|^2\le2N\sup|N''|$ there and $(\sqrt N)'\to0$; the field is $C^2$. The wave operator $4qH\phi''+8(H-qU)\phi'$ tends to zero from either side. Monotonicity on each branch, disjoint field interiors and the field-space mean value theorem give a single $C^1$ potential. At $q\to-\infty$, $p'\sim1/(4q^2)$ gives $\phi'\sim(-q)^{-3/2}/\sqrt{p_-}$, $\mathcal V\sim p_-/q^2$, hence a quartic leading coefficient $p_-^3/16$ at the finite lower field limit; zero extension is $C^1$. At the other end $q\phi'\to\sqrt{(C_a/2-1)/2}$, so no second finite endpoint.

For the **specific exponential density only**, the negative join has $\phi'\sim2\exp[-1/(8|q|)]$ and the positive one $\phi'\sim\text{const}\,(q-5/4)^3\exp[-12/(q-5/4)]$: integrate the exponential once for the transition mass and again for $m-1$, using $2w-1\to1/9$. At either distance $x$ to the join the field distance is asymptotic to $x^2\phi'/d_0$ with $d_0=1/8,12$ respectively. Substitution in the wave operator gives force divided by field distance asymptotic to $32\log^3(1/|\phi|)$ and $(45/256)\log^4(1/|\phi|)$ respectively. These finer laws are not needed for arbitrary densities. In general, plateau null saturation forces every positive-kinetic field constant, with critical data for a solution of its field equations. Tangential null saturation on neighboring Lorentzian slices forces radial evolution; $4qH\ne0$ at $5/4$ makes locally Lipschitz evolution unique. This contradicts departure. Thus the weaker realization is genuine for **the residual**, with no uniqueness or quantum-state inference.

**§3.7 and E1.** The radial entries of $G,H^{(3)}$ are $-12m,48m^2$ at positive sign; reflection negates the physical residual entries and exchanges the radial causal type. At $m=1$ even on the cone the dyad vanishes. Positive-sign SEC excludes $-6g$, negative-sign WEC excludes $+6g$. Hence any nonconstant solution under the strengthened tests has $F<0$ everywhere and is increasing concave, excluding the full axis. Negative-sign WEC gives $m\ge2$ on the positive part, so (13) at two gives $H=8q$. Negative-sign DEC or positive-sign SEC adds the **same** $d_r+d_t\ge0$ to $d_r\ge d_t$, not the same WEC. Thus $m\ge2$, $\dot w\ge m(4-m)/(2(m-1))$, $8c\ge6m^2/(m-1)$. Through cost four $m\le4$, $w$ increases weakly to half and $m'\le0$; any smaller $m$ would force persistent positive $\dot w$. This gives $H=16q$. Both minima require the entire oriented positive half-axis by the lower-end argument above.

For the mean, $U\ge4wm\ge16w-6w\dot w$ since the lower bound for $\dot w$ exceeds its tangent by $(m-4)^2/[6(m-1)]$. For $U\le100$, $B_E+\dot A_c=U^2$. Above 100 the clipped square supplies 10000. Through 200 the loss is at most $192+9600$, and above 200 the other term supplies $150(-\dot w)/w\ge96w(-\dot w)$ when $\dot w<0$. Integrating $L_w$ gives exactly $64S-128\Delta\lambda-48\Delta(w^2)$. All errors including $\Delta A_c$ are bounded. This proves $-128b_E^2=-2/\beta^2$ with positive measure on the selected end. The WEC-only and basic bounds are $-32b_E^2$ and $-8b_E^2$. On the open branch $|d\ell|=2\lambda|ds_*|$, twice the unit FRW photon measure; the latter contraction and mean are four times larger in magnitude.

**Further consequence of (16)–(17), analytical only.** Upper-mean equality forces approach in density **along any saturating sequence of durations**, not pointwise convergence. Indeed the nonnegative gap $B_E+\dot A_c-L_w$ has mean tending to zero along that sequence. Above 100 it is at least 208 by the preceding estimates. Below or at 100 it is exactly
$$
 (U-8)^2+16U(1-2w)^2+16(4wm-16w+6w\dot w).
$$
Each term is nonnegative. With $U\ge2$, normalized affine measure therefore concentrates on $U=8,w=1/2$, hence $m=4$ and, by the last term, $\dot w=0$ in measure. Then $X\to-4$, $\lambda\to1/16$ and $B_E\to64$ in measure. In fact the **mean absolute** error in $B_E$ tends to zero: its mean tends to 64 and the bounded $\min(B_E,64)$ has the same limiting mean. This allows arbitrarily long sparse excursions and does not impose any spectral ceiling.

## 4. Geometry, scales and signs

**A08e-P1, R4, R6, R17v3C1.** With $J_x=x\otimes\eta(x,\cdot)$ one has $J_x^2=q_{\rm phys}J_x$. Writing the log conformal factor as $-\log p$, the derivative part of Ricci is minus twice its flat Hessian minus the flat trace times $\eta$; the quadratic part is twice its gradient square dyad minus twice the signed norm squared times $\eta$. Raising gives $uI+8pp''J_x$ in physical variables. The mixed Hessian of $R$ has identity and dyad coefficients $2(H-2qU)R'$ and $4HR''+8UR'$. Thus (8) has residual dyad coefficient $4N$ even at a nonzero nilpotent point. This checks (9) independently of diagonalization (see attachment). Affine rescaling $k=p^2 n$ after unit argument slope gives $E_{kk}=HN$. Zero slope loses this test. Affine completeness is required inside one chart. The puncture off a line and the past-sheet bump show respectively why this is not topology control or a substitute for single-valuedness.

Inversions are flat and extend, not as complete nonconstant jets. In the stereographic example $-4L^2/p$ has only one infinite end on a maximal variable chord and neither on $0<q<L^2$; the de Sitter extension is complete, with finite null arcs shorter than the antipodal distance on the cylinder. This does not repair the chart. On the natural polynomial component $N/p\to2(q_--1)<0$ at the infinite negative-root end, while $R\sim-4q^5$ obstructs a regular exit at the finite positive affine end. Constant-argument lines are complete. A connected proper same-dimensional $C^2$ extension would admit a first finite null exit: varying four successive small null parameters in independent directions makes reachability classes open. Thus the full polynomial example is incomplete but inextendible; the thin slab alone is not. The bounded sine and sheet profiles have bounded linear growth in the system for position and velocity divided by $H$; the full-axis Euler case uses conserved $x\wedge V/H$ and $H=O(1+|q|)$ first to bound argument on finite intervals. These whole charts are geodesically complete, as are both uncut separated products. Their null chords are achronal by conformality, not by an assumption about all extensions. A finite cut is not a proof about the full spacetime.

**R2, R3, A08e-P2, S10b/1/6, R17v4P1.** Convert by $8\pi G_{\rm N}$, $\ell_P^2=G_{\rm N}\hbar$. From [1]–[3], in units $\ell_P^2/(360\pi)$ the weights for $(n_s,n_M,n_v)$ are $(1,3,-18)$ for the box and $(1,11/2,62)$ for Euler, or box vector $+12$ in the other convention, $n_M=2n_D$. The inverse-metric Lorentzian source variation of $+\hbar\zeta R^2$ in the action density shifts $\alpha/\ell_P^2$ by $-96\pi\zeta$, not $\beta$. A nonempty such list has positive Euler sign. One scalar permits $|R|\ell_P^2$ as high as $360\pi c$ under the scalar test alone. The stated de Sitter example costs $R\ell_P^2=90\pi$ for this scalar. Positive mixed products use $(n_s,n_v)=(58,1)$ or $(13,1)$ with no fermions, giving $R\ell_P^2=27\pi/4,54\pi/5$. Cancel the scalar box with $\zeta=n_s/(34560\pi^2)$: the full-axis plateau then costs $2160\pi/n_s$, needing at least 6786 scalars for strict scalar sub-Planck size. Replication does not change spectral cost.

* Flat cases pass the simultaneous test. With $D_*=0$ it is vacuous on the sine (also the oscillatory $2+\sin q^2$) and sheet tests, which lose the sign. De Sitter has $(f,F)=(11/12,7/8)$, spectral maximum $1/4$ and component cost $\sqrt{24}/48$. Lowering curvature can pass both tests but still loses the chord. The mixed products have $(3/4,0)$, cost $3/4$ and component cost $3\sqrt{12}/8$. Both geometries have parallel curvature. Product NEC requires $\epsilon_q(\alpha+\beta)\ge L^2/2$; minimizing $D_*$ instead gives $L^2/4$ at equal signed coefficients, $(f,F)=(1/2,0)$ and spectral cost $3/2$. For fixed positive Euler sign the exterior cost minimum at ratio $r_\alpha>-1$ is $\max(3|r_\alpha|,1)/(1+r_\alpha)$.
* On the polynomial slab $f,F$ increase up to and just past zero, infima at the excluded left boundary about $0.975984,0.967980$ from the displayed polynomials. On the natural component the lower infima are $1-16m(q_-),1-24m(q_-)$: negative-axis monotonicity plus the stated Bernstein lower bounds on $[0,3]$ and positive translated coefficients beyond suffice. The cone has $R=0$, $R'=-72$, $N=30$ and nonzero Ricci; the relative first derivative test fails. Full-orbit Cartesian boosts also defeat uniform component control. Even on a cut each unsigned Ricci square costs at most three times a disjoint sum of Riemann squares, and six sectional entries enter the scalar twice and the norm four times. Hence $D_*\|\mathrm{Riem}\|\le429/(743\sqrt6)$ suffices, not conversely. It needs the sign and both ends to imply rigidity.
* Euler products have $f=1,F=1-m$, parallel curvature and component cost $\sqrt{12}m/2$ for $m=1,2,4$; the full-axis example already costs $\sqrt{24}/2$ on the plateau and fails the first derivative test elsewhere. Variation lengths must be at least $\sqrt{D_*}/10^{-2}$ in the chosen norms where defined, not uniform over boosts. A product tuned instead by an independent traceless addition can pass the metric diagnostics at large $L$ but changes (9). It is not a witness for these premises.

**R5, S10d/7, S01d, R17v5P2.** NEC/WEC/DEC/SEC, in order, global unless localized; N means a violation somewhere, ? unchecked. In the presence of the sign, negative total on a null vector forces the prescribed model at least as negative **on that vector**, not an inequality of norms.

| Domain / tuning | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| All-null residual sign alone | ???? | ???? | Y??? |
| Flat including inversion and flat extension | YYYY | YYYY | YYYY |
| Zero-weight sine profiles or sheet bump | NNNN | YYYY | NNNN |
| Tuned de Sitter patch and extension | YYYN | YYYN | YYYN |
| Nilpotent event or sufficiently thin slab | NNNN | NNNN | YNNY |
| Natural polynomial component | NNNN | NNNN | NNNN |
| Tuned mixed products, positive / negative argument | NNNN | NNNN | YYYN / YNNY |
| Euler cost one or smooth full axis, positive / negative coefficient | NNNN | NNNN | YYYN / YNNY |
| Negative-sign Euler product at two | NNNN | NNNN | YYNY |
| Either pressure product at four, or saturated ovals | NNNN | NNNN | YYYY |
| Separate .63 exterior / cone | NNNN | NNNN | YYNY / YYYY |
| Unspecified quantum stress substituted for model | depends on metric | ???? | ???? |

At the nilpotent point the residual is $144g+120\eta J_x$: suppressing the dyad by boosts defeats WEC, while the trace-reversed metric coefficient stays negative on a thin slab, giving SEC. The canonical local slab realization fails where $N<0$. Mixed tuned products have $E=-3\epsilon_q g/(2L^2)$. Bare $H^{(1)}/6=H^{(3)}$ on products is YYNY outside, NNNN inside; the two original weighted pieces separately fail all four. For a negative product restored with positive $\beta$ and changed box coefficient the third weighted piece becomes YYYY, the first NNNN. A separate product addition $C_sH^{(3)}/4$ has the bare signs for $C_s>0$, NNNN / YYYY for $C_s<0$, YYYY for zero. No free choice of a state follows.

**E3, .45e.** On the positive smooth example the assigned $Q_q$, $\mathcal T$ and $Q_{\rm grav}$ are each NNNN. The linear tail has $\kappa=-2C_a^2$ and $\ddot R=O(q^{-1})$, giving ratios to $\kappa$ of $C_a,1+C_a/2,-C_a/2$ respectively. For the finite term use the **other** end: $R,\kappa>0$ on $q<0$, $\dot R=0$ at both boundaries as limits, with $R=O(|q|^{-2}),\kappa,\dot R=O(|q|^{-3})$. Thus $\int Q_{{\rm grav},kk}=-(\beta/3)\int R\kappa<0$ there. On positive Euler products this finite term instead is YYNY; the assigned field and combined $\mathcal T$ are NNNN. Not a pointwise deletion of the affine Hessian.

## 5. Journal-only tests, not v8

**Earlier E2/E3 (.50–52, .54a, .58–59).** At $d_r+d_t=0$, $X=-3m(m-2)/(2(m-1))$. With $\dot m=(1-2w)X/\lambda$, differentiation gives $J_*=m(m-2)\lambda^3$ constant. In $m>2,0<w<1$ the separated factors $(m-2)/m^2$ and $[w(1-w)]^3$ have unique maxima, so levels strictly between zero and $1/512$ are compact regular circles with nonvanishing flow. The edge $m=2$ would give $\dot w=2$ forever, impossible. Reconstruct by $\dot{\log q}=1/\lambda$; a period dilates argument, not physical time identification. The massless residual scalar has $a_*^2\phi_{s_*}=\sqrt{12J_*}$, not a periodic field on a quotient. At two different turns $U=2m$ differs, so keeping the square in (16) proves strict mean below $-128$ on nonstationary ovals. Maximum cost $3m_+^2/[4(m_+-1)]>4$, $\min F=1-m_+$, $f=1$; slow variation as the ovals shrink does not repair amplitude. The bounded-warp completeness argument below applies.

For the exterior $R=12m(m+2)/(m-1)$, so the maximum occurs at the larger turn (on $[2,4]$ it is at most 96). The limiting scalar alone requires $n_s>4320\pi$ for strict sub-Planck size. Period integration gives $\int Q_{{\rm grav},kk}>0$, hence $Q_q,\mathcal T$ are NNNN. At $w=1/2$, $m_{s_*}=0$, $m_{s_*s_*}/\lambda=-8X(m+X)$. In $H^{(1)}/48$ the radial Hessian cancels the box there and the tangential Hessian vanishes. Recomputing the two mixed entries gives $(96,-32)$ at $m=4$ and $(32256/25,254464/1875)$ at $m_+=16$. Thus $Q_{\rm grav}$ is YYNY on sufficiently small ovals by continuity and exact tangential saturation, but **?NN?** globally on the latter oval from this test alone (negative density at that event). General oval signs unchecked; this is not a change to the residual table.

**.63 — reconstruction and pressure.** Write $\delta=(\operatorname{sech}^2/2)*\mathbf1_{\mathcal D}/4$, $\lambda=(1-\delta)/16$. The nonempty sets and complements in .64 give $0<\delta<1/4$. Kernel derivative ratios are $-2\tanh$ and $6\tanh^2-2$; all higher derivatives are integrable. Since $3/64<\lambda<1/16$, $\dot{\log q}=1/\lambda$ covers the entire positive argument interval, with both affine ends infinite. Differentiating $H=q/\lambda$ gives $H'=2U$, $w=(1-\dot\lambda)/2$, $m=(1-\dot\lambda^2)/(4\lambda)$ and $X=\dot w-m$. In particular $|\dot w|\le\delta/8$, $m\ge4(1-\delta^2/64)/(1-\delta)>4+3\delta$. Hence $m(4-m)/(2(m-1))<-3\delta/2<\dot w$, $d_r>0$, $d_t=-2m^2-4m+8\dot w(m-1)<0$ and $d_r+d_t>0$. The exterior violates DEC strictly despite SEC; the cone satisfies all four. $\kappa=2X/\lambda$ is bounded strictly below zero, as is the model contraction; both integrals diverge negatively. This is **not** the pressure-equality oval.

**.63a — geometry, realization and a tighter bound.** Since $dr_*=a_*ds_*$ and $ds_*/d\ell=1/(2\lambda)$, the normal derivative is $2\sqrt\lambda\,d/d\ell$. Both normal coordinate and field cover the real line: $\phi_{r_*}^2=d_r-d_t$ is bounded above and away from zero. The canonical potentials $\mp(d_r+d_t)/2$ for the exterior and cone respectively give the claimed tensors; conservation and nonzero gradient imply the field equation. Smoothness follows by inversion. This supplies no anomaly state. In the unscaled products, finite travel on bounded time intervals in complete spatial metrics gives Cauchy slices, using global de Sitter time on the exterior. Conformal rescaling preserves them and the flat-chart achronality of chords. For an arbitrary geodesic, $\lambda$ times projected velocity is slice-parallel, so the slice contributes a constant divided by $\lambda$ to its signed norm. Normal speed is bounded, as is the slice parameter rate $1/\lambda$; the factors are complete. Thus full geodesic completeness and the same regular inextendibility test apply. A further finite argument cut loses affine length. For dilation $\Lambda_*\ge1$, derivatives of order $j$ of the smoothed data are uniformly $O(\Lambda_*^{-j})$. Curvature depends on $m,X$ and the normal projector; its covariant derivative brings either a normal derivative or a mixing factor $\partial_{r_*}\log a_*$. Differentiating again gives second order suppression in adapted frames, not over arbitrary boosts. Nonzero uniform scalar and Riemann floors make these relative rates too.

**Improvement, not a correction:** apply the same kernel second-derivative bound to the **complement**. Then $|\dot w|\le(1/4-\delta)/8$. But
$$
 \frac{16}{3}-\frac4{1-\delta}=\frac{16(1/4-\delta)}{3(1-\delta)}.
$$
This dominates both $|\dot w|$ and $|\dot w|/2$. Since $u/8=m+\dot w/2$, $v/8=3\dot w/2$, $R=24(m+\dot w)$, the two block examples have **exact suprema $c=16/3$, $|R|=128$**, approached at long occupied centers, not attained. Thus $f=1,\inf F=-13/3$, and even a strict uniform sub-Planck scalar supremum for the positive compensated assignment needs $n_s>5760\pi$ (at least 18096). Neither slow scaling nor species replication puts these in the joint small regime.

**.64 — occupation law.** The exact identity
$$
 \kappa=-\frac{1+\dot\lambda^2}{2\lambda^2}-\frac{d}{d\ell}(\dot\lambda/\lambda)
$$
follows from $2\dot U-2U^2$. The boundary term is uniformly bounded in the integral. On a constant block the remaining integrand differs from its plateau value by $O(e^{-2a})$ at distance $a$ from the nearer end, by integrating the kernel tails also for $\dot\delta$. This costs $O(1)$ per block, including truncated blocks. Values are $-128,-2048/9$ and the coefficient of the occupied fraction is $-896/9$. The cubic-start example has occupied length $O(S^{2/3})$ and switches $O(S^{1/3})$; the limit is $-128$ despite different center curvatures. For the alternating double-exponential blocks, each final block dominates the past, switches are sublinear and the continuous running average has every intermediate subsequential limit. Thus the upper mean need not be a limit. Fixed start changes cost $O(1/S)$ here.

One can even drop the switch estimate for **testing saturation** in this kernel family: the excess of $(1+\dot\lambda^2)/(2\lambda^2)$ over 128 is bounded above and below by positive constants times $\delta$ since $0\le\delta\le1/4$ and $|\dot\lambda|\le\delta/8$. The kernel has finite first moment, so integrating $\delta$ over $[0,S]$ differs from $|\mathcal D\cap[0,S]|/4$ by a bounded endpoint error (translate the interval and bound its symmetric difference by twice the translation). Consequently upper-mean equality is equivalent here to **zero lower occupied density**, and full convergence to $-128$ to zero upper density. This is not a classification outside this family.

## 6. Comparisons and reproducibility

**A08e-P3/P4, R17v3C2/L1, v5E3, S11b/b.2, S10.9.** I opened the following primary passages, not just abstracts. Numbers [1]–[14] follow v8. OCR of the Simon scans interleaves columns; I use only the narrow comparisons below.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), (3.4)–(3.9) and following paragraph: trace $-aE_4+cI_4+d\Box R$, Majorana counting, finite shift and a radiation integration freedom. Not a state prescription for our entire domain.
2. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1), (2.13a,b), (4.1)–(4.3b): negative inverse-metric variation for the first tensor, opposite third with plus coefficient in their vacuum term; separate radiation and fermion weights 6,11.
3. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), (2.5)–(2.10) and text after (2.8), (2.13),(2.15)–(2.18),(2.27)–(2.28): Dirac weights, vector $-18$ versus $+12$, adjustable box, Euclidean radiation constant and closed continuation. Neither the Lorentzian source sign nor two infinite stereographic ends follow.
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), §2 (1)–(3): scalar action and invariant ansatz, opposite signature and argument, not our fourth-order sign.
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2: zero background null curvature and complete **background** geodesic in Lemma 1; bounded reciprocal or bounded factor transfers completeness in different directions. Not automatic here.
6. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (24)–(27): positive entropy weight and generalized horizon expansion reduce formally to $f$ and $2\theta+\dot f/f$ at zero Euler coefficient, not their horizon hypotheses.
7. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Definitions 1.2–3, Theorem 1.6(i) and next paragraph, Lemma 4.2 (4.7), §5 after Lemma 5.2: the printed proviso omits finite five but the proof invokes weighted completeness. At potential $-\log f$ the gradient square cancels and the curvature is $(T+8\beta m\kappa)/f$, measure $f\,d\ell$. A lower floor suffices for this chord only. Global curvature-dimension, null completeness and a null line are separate requirements.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1), (2), discussion of (11)–(13) and (16)–(18): spatial warp, removal of derivative anomaly and non-anomalous sign; no published-error inference.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.5)–(3.11): first-order radiation and cosmological-term substitution, nonzero scale velocity explicitly after (3.8), unlike our exact inequalities.
10. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2), (3),(6)–(9): opposite fluid signature; Hessian in focusing is not the fluid NEC alone.
11. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p.3730 end §V and §VI: small corrections motivate excluding non-Taylor branches; quantum origin alone does not force this; matter caveat for the vacuum example.
12. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp.1954,1957–58 (6)–(9),(32)–(38): local term on the left, first-order expandable Friedmann branch and effective cosmological shift (37), not a direct identification of his third coefficient with $\beta$.
13. **S11a unchecked.** [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson 1983](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271) and [1984](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) returned 401; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) publisher PDF route returned HTML. No equation comparison or priority conclusion from these.
14. [Li–Wu–Yu v2](https://arxiv.org/pdf/2004.02080v2#page=5), (2.12)–(2.15): for curvature $-1$, stiff ratio one and rescaled coupling $|\beta|$, static radius squared $|\beta|/2$ and density $6/|\beta|$. This is the prior open background, not a perturbation theorem here.
15. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2#page=16), Appendix C Proposition 7 and proof: positive two-sided bounded scale away from zero, bounded Hubble rate and its derivative; open branch has divergent negative effective integral by the inverse-cube bulk term. The .63 cone meets these via bounded warp and derivatives in proper time. That argument does not supply the two signed residual tests or occupation coefficient.
16. [Gohain–Bhuyan v3](https://arxiv.org/html/2404.01355v3#S2.E6), (6)–(7),(25)–(29): substituting (25) at unit open radius into (7) gives the factor $\alpha_{GB}(1-C_{GB}^2)-1$ in the density, not the plus one of displayed (28). At zero dark radiation and stiff ratio the required coupling is 2, not $-4$ from (29). Here $\alpha_{GB},C_{GB}$ denote their coupling and dark-radiation parameter. The [publisher PDF route](https://iopscience.iop.org/article/10.1088/1402-4896/ad5238/pdf) returned HTML: hold publication and correction claims. No transfer of stability.

**Pinned interfaces.** I matched the raw [flat v8](https://github.com/benbromhead/alcubierre_metric/blob/433293c83b710065463c944826c033557bd17207/research/papers/flat-frw-rigidity.md#L265-L295) `33e7cb84a8ed024eb01e8bd263947e36eefc9d8ba6c9fd17434026e10b3ff485` and [Track B v7](https://github.com/benbromhead/alcubierre_metric/blob/c608b37020a47f4b010d6860a273367b4362dccb/research/papers/non-frw-anec-counterexamples.md#L746-L879) `4269cb3878d7c47ffed0151120ffa0e119ede0b4cd9d6390bc57ecab4624d3ab` to the original evidence files. I also recovered the earlier flat v7 `a16904c0e739` and Track B v6 `27b568b424d1` at the historical links in §5. Flat (1),(7)–(9), §4/4.1 uses a Hubble cubic and one correction coefficient; here $h-e=-8\beta X/f$. Its recorded $9/11$ and positive-factor test for nonnegative Euler coefficient, and analytical universal region $\alpha=0$ or $\beta+9\alpha\le0$, assume a full flat chart, global residual sign and a complete in-chart null geodesic. There is no contradiction with our full-axis construction. Track B L45–51 and §§6.1–2 distinguish the fixed net model from a field assignment, $3/11$ from the half proof, v7's $429/743$ from its own $3/4$ with whole-line absolute integrability, and the pressure dual from the later stronger mean. Its two scalar-component orders both use $10^{-2}$, not the two curvature norms with powers here.

**R1, S10.4, S12b — documentary only.** I compared the 27 files in the [public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) by SHA-256 against the original exports. All matched, including all three seven-entry checksum lists against their files. Each configuration names one theorem, Challenge → Main, Nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext` permitted. Lean `v4.35.0`; the nine [resolved pins](../proofs/anec-small-lorentz/lake-manifest.json) agree across projects. Mathlib input tag `v4.35.0`, resolution = Lake request = export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; in manifest order remaining revisions start `dfa4f38190,d6b4c7be5b,a41f0e9a4d,df72b022e5,4a174c490d,dce0ad79c4,66e469188f,c24fe6078c`. See [warning](../proofs.md#L48): historical package contents and caches not established.

| Project · reported submission → receipt IDs (P paranoid, otherwise plain) | SHA-256 Challenge / Main |
|---|---|
| [Plane](../proofs/anec-small-plane/receipts.json) 132 → 88,95P | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5` / `e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/receipts.json) 183 → 144,145P | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` / `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/receipts.json) 254 → 223,224,225,227,230,232,245P | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497` / `8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

All eleven records match project and both hashes and report accepted, exit zero. Start-time order UTC: plane 11 December 22:45–23:01, jet 12 December 05:28–05:30, flux 19:14–19:39. Public file histories for Challenge, Main and receipts show only backfills `8c403a4e258f` for plane/jet and `c1b15f5dd0b1` for flux. Historical intermediate statements, submissions, full environment and raw logs are **internal-only, not replayable as run** from this archive. No proof jobs or supplied code executed. Independent clean pinned replay and authenticated history remain open.

[Jet Challenge](../proofs/anec-small-lorentz/Challenge.lean) 9–18 and 36–56 equal [Main](../proofs/anec-small-lorentz/src/Main.lean) 9–18 and 215–235. `mL, XL, NL` match (1); six functions on the real line, five pointwise derivative laws, strict positivity, cutoff, three absolute tests and sign imply simultaneous vanishing only. The second conjunct checks identity derivative, scalar bound and sign; the specification `sorry` is not the proof. Main 238–340 uses $H\,\mathrm{dfL}=\dot f$, kernel parameter $4m$ and primitive of **one**. [Plane Main](../proofs/anec-small-plane/src/Main.lean) 11–181 equals jet 22–192. Its kernel needs only a one-sided first correction bound; the plane root includes separate plane and Liouville conclusions. [Flux Challenge](../proofs/anec-small-lorentz-rigid/Challenge.lean) 12–23 equals Main 80–91: positive bounded profile on the **argument line**, bounded corrections and profile-times-slope, derivative laws for profile, scalar correction and flux, exact flux, positive coercivity and both divergent inverse-square primitives. [Small16 §9.3](../anec/round2/small16.md#L224) `8341f24f82bf` uses the ratio bound; (3) also gives the independent $8c$ estimate, hence strict positivity below $6/\min(8,6+8|\alpha/\beta|)$ for nonzero Euler coefficient. This application is not in either root. [Small6](../anec/round2/small6.md#L8) `b34b73fd3065` assumes the entire inverse image; [H9](../anec/round2/audit-G.md#L98) `9f51da970cef` (first 101 lines with LF `88931b2a4d59`) distinguishes hand transport, CAS and jets.

**Revision order.** I obtained the [public file history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/lorentz-jet-rigidity.md&per_page=30) and hashed raw texts in this order. Historical report bytes match the corresponding snapshots (2–3 absent at v1, present at v2; they still address v1).

| Draft | Public revision → SHA-256 prefix | Reports on that draft |
|---|---|---|
| v1 | `6d93a11d64c2` → `02ceaf872afd` | 1–3; 1 present together, within-revision order unknown |
| v2 | `fdf8f323260f` → `bcb61a880f45` | no pair established |
| v3 | `08faa4f87c1c` → `7184aa9efc8b` | 4–5 |
| v4 | `9827897ea98e` → `657291567e29` | 6–7 |
| v5 | `681e4c23d9fc` → `edeae4361416` | 8–9 |
| v6 | `78aa572c6a80` → `4dbeffcb87f9` | 10–11 |
| v7 | `d0b025bdb53b` → `75eba34d0343` | 12–13 |

V8 is the supplied review target, not among those seven public revisions. **R8, S10.5, S12a/c:** this role supplies one run below. Require the independent physics role on these same bytes, final rendering, closure of evidence gaps and a **human QFT-on-curved-spacetime specialist before submission** to assess stress, scheme, state, domains and relevance. An agent verdict cannot close these gates.

## 7. Independent runnable calculation · S12a/b

I ran my own block in an isolated JavaScript function scope in Bun 1.5.0 via eval. Reproduce with `bun -` and the block on stdin, no dependencies. No execution of manuscript or prior report code. This is symbolic algebra and exact arithmetic, **not Lean**. It uses the mixed Ricci and Hessian reduction derived in §4 of this report: in the code `B` is the Ricci dyad coefficient, `J1` the first-tensor coefficient, `J3` three times the third, and `flux` three times $\Phi$. Independent jet variables through order four suffice; each exponent stays below 16 and integer coefficients are small. The polytope uses integer-scaled normalized coordinates (factor 6000), all triples of unsigned faces with each sign choice. The gradient bound assumes the proved moment inequalities, not independent attainability of their extrema. Cone entries use $8|\beta|=1$; turn tests are exact point evaluations, not bounds on orbits. The quintic is checked via its symmetric multiaffine polarization on each interval.

```js
// Polynomial in q,p,p1,p2,p3,p4,a,b, exponent vector as 8 hex digits
const mon=(i)=>new Map([[16**i,1]]),poly=x=>typeof x==='number'?new Map([[0,x]]):x;
function inc(A,i,c){if(!Number.isSafeInteger(c))throw Error('integer');
 const t=(A.get(i)||0)+c;if(t)A.set(i,t);else A.delete(i)}
function sum(...xs){let A=new Map();for(let x of xs)for(let [i,c] of poly(x))inc(A,i,c);return A}
function mul(...xs){return xs.reduce((A,x)=>{let B=new Map();for(let [i,c] of A)
 for(let [j,d] of poly(x))inc(B,i+j,c*d);return B},poly(1))}
function D(A){let B=new Map();for(let [i,c] of A)for(let j=0;j<=4;j++){
 let n=16**j,e=Math.floor(i/n)%16;if(e)inc(B,i-n+(j?16*n:0),c*e)}return B}
const [q,p,h,j,t,l,a,b]=Array.from({length:8},(_,i)=>mon(i));
const H=mul(p,p),U=mul(p,h),m=sum(U,mul(-1,q,h,h)),X=mul(q,p,j);
// mixed Ricci I,J; J=x tensor eta(x, .)
const u=sum(mul(4,p,h),mul(p,sum(mul(8,h),mul(4,q,j))),mul(-12,q,h,h)),B=mul(8,p,j);
const R=sum(mul(4,u),mul(q,B)),v=sum(u,mul(q,B));
const Z=sum(mul(4,H,D(D(R))),mul(8,U,D(R)));
const J1=sum(mul(2,Z),mul(-2,R,B));
const J3=mul(B,sum(mul(3,u),mul(3,v),mul(-2,R)));
const N=sum(mul(8,a,q,H,p,l),mul(32,a,H,p,t),mul(p,j,sum(2,mul(16,a,m),mul(-16,b,m),mul(-40,a,X))));
const gap=sum(mul(6,B),mul(a,J1),mul(2,b,J3),mul(-24,N));
const M=sum(3,mul(-1,a,R)), C=sum(mul(2,M),mul(-24,b,m));
const flux=mul(H,sum(mul(C,U),mul(-1,H,D(M))));
const test=sum(D(flux),mul(-3,H,N),mul(U,U,sum(-18,mul(6,a,R),mul(12,b,u),mul(-6,b,v))));
console.log('nonzero monomials',sum(R,mul(-48,m),mul(-24,X)).size,gap.size,test.size);
'use strict';
function abs(x){return x<0n?-x:x}
function frac(n,d){let a=abs(n),b=d;while(b)[a,b]=[b,a%b];return n/a+'/'+d/a}
const V=[],P=[[1n,0n,0n,6000n],[0n,1n,0n,6000n],[0n,0n,1n,2226n],[-3n,1n,48n,128448n]];
function det([[a,b,c],[d,e,f],[g,h,i]]){return a*(e*i-f*h)+b*(f*g-d*i)+c*(d*h-e*g)}
for(let j=0;j<4;j++)for(let s=0;s<8;s++){
 const A=P.filter((_,i)=>i!==j).map(([a,b,c,k],i)=>[a,b,c,(s>>i&1)?-k:k]);
 const D=det(A),v=[0,1,2].map(t=>det(A.map(r=>r.map((x,i)=>i===t?r[3]:x))));
 const [x,y,z]=v;
 if(P.every(([a,b,c,k])=>abs(a*x+b*y+c*z)<=k*abs(D))){
  if(v.some(x=>x%D))throw Error('nonintegral vertex'); V.push(v.map(x=>x/D));
 }
}
console.log('vertices',V.length);
for(const [a,b,r,s] of [[5n,7n,12n,5n],[143n,200n,12n,5n],[143n,200n,73n,30n]]){
 const L=144000n*b;
 const values=V.map(([x,y,z])=>{
  const M=a*(3n*x-y),X=3n*a*(y-x),T=24n*a*z;
  const E=2n*L-5n*M+3n*T,H=2n*L-5n*M-X+6n*T;
  return 4n*r*s*H*L-(r*E-2n*s*L)**2n;
 });
 const k=values.reduce((i,j)=>i<j?i:j);
 console.log(frac(k,(2n*L*s)**2n),V[values.indexOf(k)].join(','));
}
const sq=(144n**2n*4n*9n**4n*9n**2n*3n**6n);
console.log('gradient lower square',frac(sq,8n*3n*4n**4n*16n**2n*7n**6n*28n**2n));
for(const m of [1n,2n,4n]){
 const R=24n*m,u=8n*m;
 function mixed(z){const G=z-R/2n,J=z*z-2n*R*z/3n-3n*u*u/2n+R*R/4n;return G+J/8n}
 console.log('cone rho,P',String(mixed(0n)),String(-mixed(u)));
}
for(const m of [4n,16n]){
 const d=m-1n,R=12n*m*(m+2n),u=6n*m*m,v=6n*m*(4n-m),X=-3n*m*(m-2n)/2n;
 const h=R*R/2n;
 console.log('turn',frac(h-2n*R*v,48n*d*d),frac((h-2n*R*u)*d*d+192n*(d*d-3n)*X*(m*d+X),48n*d**4n));
}
console.log('occupation',frac(-128n*16n,9n),frac(-128n*(16n-9n),9n));
function choose(n,r){let f=1n;for(let i=0;i<r;i++)f=f*BigInt(n-i)/BigInt(i+1);return f}
for(const [x,y] of [[0n,200n],[200n,400n],[400n,551n]]){
 // diagonal polar form: each z^i -> average product of i distinct controls
 const z=[43n,-243n,0n,0n,22000n,-38000n];let ans=[];
 for(let j=0;j<=5;j++){
  let e=[1n,0n,0n,0n,0n,0n];
  for(let k=0;k<5;k++)for(let r=k+1;r>0;r--)e[r]+=e[r-1]*(k<j?y:x);
  ans.push(e.reduce((v,r,i)=>v+z[i]*r*1000n**BigInt(5-i)*(10n/choose(5,i)),0n));
 }
 console.log('polar',frac(ans.reduce((a,b)=>a<b?a:b),60000n*1000n**5n));
}
for(let M of [-2n,2n])for(let W of [-5n,2n]){
 // common denominator L for beta*m/f and beta*U/f
 const L=12n*281n,A=282n*M,B0=282n*W;
 console.log('end',frac(4n*L*(3n*L-8n*(A+B0))-(L-4n*(2n*A+B0))**2n,4n*L*L));
}
```

Observed output:

```text
nonzero monomials 0 0 0
vertices 12
29279/12250000 6000,-3600,-2226
-749997529/250000000000 6000,-3600,-2226
259202907551/144000000000000 6000,-3600,-2226
gradient lower square 10460353203/47225249792
cone rho,P -6 6
cone rho,P 0 16
cone rho,P 48 48
turn 96/1 -32/1
turn 32256/25 254464/1875
occupation -2048/9 -896/9
polar 93/50000
polar 109/37500
polar 3497664183731/3000000000000000
end 1156587/315844
end 727571/315844
end 1440843/315844
end 22195/315844
```
