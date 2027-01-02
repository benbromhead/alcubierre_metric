# R23 · Correctness report 19 · version 11

<!-- review: correctness a0e8b8fa513f4c784e312c5665f6bbca1e2aeeb91401131d021443fb34325ade -->

## Abstract and decision

**Revise the historical attribution; retain the scoped mathematical results. Hold submission.** Independent agent assessment, not peer review, proof replay or a priority determination. On this digest I find no counterexample to the main classifications for the exact local law. My checks include the flat $123/61$ lower test (not a sharp constant), the two-ended round criterion, the restricted negative-Euler product, all ten finite round endpoints, and global rational bounds for $0<A\le37/2000$. In the latter family $A_{\rm amp}>1.5$, $D_1>2.135$, $D_2>5.8698$, despite the short-scale rates tending to zero; the joint cuts are $9/11,0.1,0.1$. The scaled residual radiation threshold has limiting infimum between .164904282 and .164904283. The separate journal rate refinement passes as well. The open scalar solution follows from [16] (12), **not literally from the printed chain through (15)**. The discrepancy does not refute §5.3. A human QFT-on-curved-spacetime specialist must review the exact resulting version before submission.

## 1. Evidence lock and actions

I checked SHA-256 before review. Lines below refer to [the synthesis](frw-anec-classification.md) v11, 318705 bytes, **a0e8b8fa513f4c784e312c5665f6bbca1e2aeeb91401131d021443fb34325ade**. Only my correctness role is assessed here. No concurrent report, author discussion or supplied program was used. References [1]–[57] use the manuscript's numbering; journal and report links below identify evidence, not additional numbered papers.

| Evidence actually distinguished | SHA-256 |
|---|---|
| v10 text compared | a7f81d166be31ac018728535757980ee09623545ade3f9910b605ed7576ce682 |
| [17](frw-anec-classification.review17.md) / [18](frw-anec-classification.review18.md), both v10 | 680d3146488f1326a7887c669ff0db0a4b2077ee26f0fa0b6a06e326e7b23db6 / 30187854aa14986261a2a4600fd100b122c6badb6da7d44f6561cf3d2179dd52 |
| [002](../../logs/002-six-draft-review.md) / [003](../../logs/003-review-requests.md) | 4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b / f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc |
| [v10 closeout L325–409](../../logs/20270101T210003Z.md#L325), whole log / [incoming L66–78,186](../../logs/20270101T220003Z.md#L66) | b1ded23d146d90b6ad36dd28908b0892b296569f03650bad1544a4d77650e0a1 / 96589e6e95c7465cb7e12feb9ff83177b15f7387c2db6a723d2d9aae31db6b30 |
| [R19 L153,170](../../logs/20270102T040003Z.md#L153) / [R14 L209–215](../../logs/20270102T080003Z.md#L209) | f36a98913d9da599405822f100fbfab8bc9db40219804aed8bef11c234b72c3d / b976f37831ba0f4506011212b0ce40112a0df068a3f11ed357d41d24d7a0502c |
| [R13 L174–206,247–314](../../logs/20270102T110003Z.md#L174) | f49fbbc6ff425ab276d477aba6d5d7e71dceb5b555533e767b154238e590635d |
| [A03i.7–8](../../logs/20270102T120003Z.md), **only first 4802 bytes**, not v11 | 2c2575fd9d271aae6349b0441d95dc5a6ef4ea756f6e5378cb96c1f83993c9c8 |

**Findings and individual v10 dispositions.**

- **R23v11M1 — open, source correction.** L186–188,1549,1570. Attribute the expanding lower branch to (6),(12), and the *reported* Milne behavior to (18) and its following paragraph. Qualify (15) as a conditional quadrature using a positive magnitude instead of the printed signed parameter; add (13) and the definitions after (13),(15) to the pinpoint. See §2. Resolve at the text level even if authoritative clarification is unavailable. This is the R13v11L1 issue, independent of the spinor problem in (8).
- **R23v11M2 — minor notation.** The two **old** clashes are repaired, but L111,117 give $d$ both the initial speed (L712–736) and an unrelated trial rate (L986–989). Local scope is clear; for the promised one-meaning table use e.g. $d_{\rm test}$ on the latter and $c_{\rm rad}$ on the tolerance polynomial (distinct from the amplitude cutoff). This does not change a control.
- **R23v11M3 — remaining evidence hold.** Original search logs, full tensor-to-coordinate reconstruction for every imported example, ordered pre-export source and attempt history, missing primary editions, independent replay and human assessment are not supplied by a static audit. The endpoint, transverse-margin and derivative gaps tested below are narrower than this hold.
- **R23v10M1/P1 addressed.** L113–114,356,608,674–697,1240: $q_{\rm off}$ varies independently of the fixed formal expression $2(.9/1.6)-1=1/8$ (outside the middle band); $J_s$ is signed and constant, not the multiplier $J_m$. The endpoints of the offset family give respectively radiation plus positive vacuum and just that vacuum after rescaling; the displayed dust term has the right sign. **P2**: both requested additions are present, including the actual sextic and the unresolved spinor printing. M1 above is an additional, distinct qualification.
- **R23v10M2/P3 partially addressed.** L432–439,972–989,997–1000 now have continuous arguments including both limiting faces; independent checks below. M3 above remains. **M3/E1a (v10)**: journal pole objection valid off range; addressed by bounding the product, not a defect in v11. **E1** (five-band comparison) not imported. **E1/E1b** (different label use: two-probe field improvements) retain as necessary only. **E2**: multiplier, first visits and static tests scoped below; **E2a**: L699 retains wider windows; the 220003Z L74–76 last-digit integrations remain separate evidence, not independently re-enclosed here. **E3/E3a**: §5.3 global rates pass, attribution needs M1. **E4**: large shells do not obey a small-support assumption; no inference about all smearing, states or this law. I do not adopt R13's Gaussian/species results, signed weights, Wick assignments or response claims. R13v11P1/P2 and the concentration objections remain on that track.

| Notation in this report | Meaning |
|---|---|
| $G,T^Q,D$ | Einstein tensor, prescribed local term, residual $G-T^Q$ |
| $\alpha,\beta,\varepsilon$ | box and Euler coefficients in (1), base sign (+1 FRW, −1 wall) |
| $a,H,X,Y,U$ | scale, $a'/a,H^2+k/a^2,H'-k/a^2,2X+Y$ with normal derivative |
| $f,F$ | $1-2\varepsilon\alpha U$, $f-2\varepsilon\beta X$ |
| $\Pi,N$ | normal residual component and null coefficient per squared normal speed |
| $A_{\rm amp},D_j$ | global joint scalar/real-spectrum amplitude and global unit-base rate ratios in L100,129 |
| $A,b,x,q$ | in (37): $-\alpha,\beta,\tanh^2 t,q_A(x)$, end rate one |
| $C_r,C_Q,C_D$ | matched radiation transfer, field addition, residual subtraction (density coefficients) |
| $u_{16},r_{16},\beta_{16}$ | normalized historical scalar jet, $1-\dot a^2$, historical scalar Euler coefficient |

Program letters are local, with the two variables ordered parameter first in reported bidegrees.

## 2. Primary comparison and a real sign obstruction

I read the **images** of [16, pp. 10–11](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf#page=2), SHA-256 5658d2830fc70a220702d91f9144dd066b614b1da72d41bdfe85032417a5da74. The time in (1) is conformal, metric $+---$, RHS sign in (2) negative; (3)–(5) and intervening text remove the first tensor by finite renormalization. With $C=d\log a/d\eta$, $C=da/dt$ in cosmic time. Divide (6) by $a^2$ for the open massless scalar, noting the separate term $-2$ and $8\pi G_N/(480\pi^2)=3\beta_{16}$. This gives $3X=3\beta_{16}X^2-6\beta_{16}/a^4$, $\beta_{16}=G_N/(180\pi)$. It also follows from (10)'s normalization and (12), without using (13).

For a direct check put $A_h=a/\sqrt{\beta_{16}}$, $(u_h,g_h)=(1,-6)$ or $(11/2,-51/2)$ from (5), $y_h=A_h^2/u_h$, $z_h=C^2-1$. Then (12) says $z_h^2-y_hz_h+g_h/(3u_h)=0$. The discriminant must be **$y_h^2-4g_h/(3u_h)$**. The image at (13) instead uses a plus with $b_\sigma=4g_h/(3u_h)$ underneath. At the scalar turn $A_h=1$ that is $-7$ instead of $9$; at the spinor turn $A_h^2=3$ it is $-712/121$ instead of $784/121$. The substitutions following (15) themselves involve roots of $b_\sigma$. This is not a rounding question. With $s_h=\sqrt{-g_h/(3u_h)}$ and the *positive* $4s_h^2$, the lower root has $y_h=s_h^2/(1-C^2)-(1-C^2)$. Differentiating gives

$$\frac{d\eta}{dC}=\frac1{1-C^2}+\frac1{s_h-1+C^2}-\frac1{s_h+1-C^2}.$$

This explains the real inverse hyperbolic and inverse trigonometric terms in (15) under the conditional reading. $A_h e^{-\eta}$ tends to $\sqrt{u_h}s_h/2$ times the exponential of minus the integral of the **last two** terms from 0 to 1. The scalar gives about .245 as reported in (18). For the spinor the expansion instead starts $\sqrt3+(3\sqrt3/28)\eta^2$, not $\sqrt3+.107\eta^2$; do not use the spinor asymptotic as validation. Independently (8) lacks the $a^{-2}$ seen in (6). No correction to a different edition or authorial intention is established. Compare [R13](../../logs/20270102T110003Z.md#L174) A15.13g–i, not a priority claim.

**§5.3 independent branch check.** $a^2/\beta_{16}=2/r_{16}-r_{16}$, so the cosmic speed squared has derivative $1/3$ in squared normalized radius at the zero. The smooth even extension follows by solving the acceleration equation; the first integral persists. The full hyperbolic slice is complete and minimizing, $a\ge\sqrt{\beta_{16}}$, $a\sim|t|$, $Y/a=O(|t|^{-5})$; hence both affine ends, achronality, finite negative average, GH and all-geodesic completeness hold on the full extension, with [48] applicable. With $T_{16},P_{16},Q_{16}$ as L1075, $du_{16}/dr_{16}=6r_{16}Q_{16}/(T_{16}P_{16})^2$. Differentiate the squared time derivative in $r_{16}$ and divide by twice this last derivative **inside** the interval; continuous extension gives L1083–1086 including the turn. §8 checks the 256 cells and factors out the unique endpoint zero. $F>1$ tends to 1, not an attained minimum; spectral amplitude $5/3$ and $D_2=20/27$ already exclude the joint regime. The radiation is negative in $D$, while the model has $N_Q/\rho_Q=16/(3P_{16})>2$ near infinity; thus DEC alone fails there for the model. R13 v11 L883–892 instead uses $48/(3-r_{\rm op})^2=6$, needing an added positive constant at $3-2\sqrt2$; no identification with this zero-constant scalar.

**[51, pp. 3–4 (6)–(9), p. 6 (15)](https://arxiv.org/pdf/gr-qc/0505103v1#page=4)**, SHA-256 0f86490e2f501636fc0b0fa746fe3d173009ca72a9f250063266aa6b54e75fdb: multiplying (7) by $K_3$ fixes $\beta=K_3$, $\alpha=-6K_1$. With $H=\phi_{51}^2>0$ the derivative combination is $4\phi_{51}^3(\ddot\phi_{51}+3H\dot\phi_{51})$; division gives precisely (15)'s $-1/(48|K_1|)$ and $K_3/(144|K_1|)$ in the potential. Differentiating (8) requires the additive constant in the numerator of $\dot H$ before translating time. The rescaling, not a matter interpretation, is correct at L645–648. The logistic orbit and substitution are old; no imported stability or all-ratio result.

## 3. Reduction, counterexample search and global domains

**R23a,b,b.1; R6,7,10b,c,12c; S01a,b and S03d.** To reproduce the block calculation, use $g_{rr}=-\varepsilon$, $g_{ij}=a^2\gamma_{ij}$, fiber curvature $\varepsilon k$. Beyond the fiber connection the entries are $\Gamma^r_{ij}=\varepsilon Hg_{ij},\ \Gamma^i_{rj}=H\delta^i_j$. The normal Riemann block is $-(X+Y)g_{ij}$; the slice block is $\varepsilon X(g_{ik}g_{jl}-g_{il}g_{jk})$. Contraction gives mixed eigenvalues $3\varepsilon(X+Y),\varepsilon(3X+Y)$, multiplicities one and three. Their trace gives $6\varepsilon U$; trace of the square is $9(X+Y)^2+3(3X+Y)^2$. Use $\nabla^2 U=(U'',-\varepsilon HU'g_{ij})$ in block notation. The model's third tensor gives $-3\varepsilon X^2$ normally and $4\varepsilon XY$ per squared null base speed. The first tensor divided by six gives $\varepsilon(3YU-6HU')$ normally and $\varepsilon(4YU+2U''-2HU')$ on that null test. Thus

$$\Pi=3X-3\varepsilon\beta X^2+3\varepsilon\alpha(YU-2HU'),\qquad N=-2FY+2\varepsilon\alpha(U''-HU').$$

Differentiate using $X'=2HY$, $U'=Y'+4HY$ to get $\Pi'+3HN=0$ **without dividing by $H$**. The trace in (2), including minus Euler, follows by contracting (1). The difference of two rank-one terms has rank at most two, so a nonzero multiple of a nondegenerate 4-metric cannot be their difference. This fixes the Schouten metric coefficient, not a unique global covector. The duality reverses both coefficients and the base sign, not causal type by fiat.

On full FRW, $a^4|x'|_\gamma^2$ is constant with affine differentiation. Unit spatial momentum gives $d\lambda=a\,dt$, $d\eta=dt/a$, total null integral $-2\int Y\,d\eta$. These are different end tests. The conformal pullback need only cover the image; finite negative integrals disprove (3), not divergent negative integrals. The origin is rigid for the integral by NEC. The W claim needs a union: G3 below one, A07i **including** one, open negative pairs, flat positive pairs, U1, shifted wave on the positive Euler axis and the product below. The W conjunct of m2-iff alone leaves the stated wedge. The lens thresholds $3/4,3/2$ are strict. In the unrestricted construction the seam $\beta+9\alpha=0$ needs (14); swapping the base sign in (13) cannot make zero positive. For the strict zero-box choice $|\beta|C_0=3/2$, giving $\sup|\beta R|=18$, **not** $A_{\rm amp}=18$; the latter is $9/2$, $D_2=3$, $\inf F=-2$.

**R23v10M2, E2; earlier v4M2, v5M1/E2–3, v7M3, v8M4, v9M3: product and sharp transverse limit.** Rebuild §3.3 in the flat null basis using $g=u_P^{-2}m_P$, $g^{-1}P=u_P m_P^{-1}\partial^2u_P-|du_P|_{m_P}^2 I/2$. Substitution into (1) at $(0,-1)$ gives L417 with $E_P=g^{-1}P+I/4$. For a reproducible derivative test put $j=t_P+v_P-2w_P$, $U_P=(3\sqrt{t_Pj}+j)/4$. For any direction, if $p^2=l$, use $p'=l'/(2p)$, $p''=l''/(2p)-(l')^2/(4p^3)$ first for $t_P$, then the second root. Multiply by the reflected factor before taking derivatives and polarize to recover the mixed entries. This gives $U_{P,ww}=-3z/4$ on the link, $U_{P,vv}=(w_P/v_P)^2U_{P,ww}$ by homogeneity. On axis $u_P=C_Pv_P(1-v_P)$, so each inverse-square affine tail separately diverges and $2\int u_P u_P''\,dv_P=-2C_P^2/3$.

The small-$z$ longitudinal frame scales as $(O(z),O(1/z))$ in $(v_P,w_P)$. The regular factor has derivatives in that frame at worst $O(R_P/z)$ and $O(R_P^2/z^2)$; the Hessian cross terms have one $U_P=O(z)$ and the regular second derivative two. The differentiated singular factor on the longitudinal vectors stays bounded; the transverse first derivatives vanish on the link. Thus the $O(R_P)$ estimate is uniform there. In L425–426 the density polynomial stays positive even replacing $z^4,z^5$ by $2z^2,2z^3$ in negative terms. Both null margins are strict away from the horizon. For the adjusted fixed-basis matrix near $z=\sqrt2$, the complementary block stays positive, the mixed $vw$ entry is cancelled and transverse coupling costs $O(R_P^2)$ in the Schur complement. At the horizon $e_L^P=-(5+3\sqrt2)/2$. The linear terms from the reflected factor are

$$-16e_L^P C_P^2=91+63\sqrt2,\qquad -8e_L^P C_P W_P=63/2+21\sqrt2.$$

Multiply the latter by $h_P^2$, add and divide by $1+h_P^2$. The ratio is decreasing; $\mu_P\Lambda_P/R_P$ remains bounded even as $h_P\to1$, so the substitution error is $O(R_P|z-\sqrt2|)$, not a divergent boost factor. The model term is nonnegative. Taking $h_P=1-R_P$, $z=\sqrt2-R_P$ makes it $O(R_P^2)$ and gives $2v_Pw_P-|y_P|^2=\mu_P^2z^2(2-z^2)/4>0$. Strict chronological future of zero allows a different early lower tip at each point, and a fixed reflected upper tip works eventually. **Not** a path on the horizon: there $w_P<\kappa_Pv_P$ would exclude the very large boosts. Thus the basis-dependent joint lower limit $7(35+24\sqrt2)/4$ is sharp at both ends. This is not a width estimate. Compactness away from the vertices closes WEC after shrinking; the trace and pressure tests support SEC and disprove DEC, respectively. The regular transverse cut at $v_P=1/2,w_P=\kappa_P/4,y_P=0$ gives a finite null escape and a local extension. Neither causal convexity nor the temporal splitting of [49, p. 2 Thm 1.1](https://arxiv.org/pdf/gr-qc/0401112#page=2) implies all-null completeness. One still needs the spatial projection argument at L442 for a single Euclidean chart.

**R6, R16b–f, R19c, S01.3–4, S03.5–6.** Full round height $L\le\pi$ implies every interior great-circle segment has distance exactly its duration, strictly below the antipodal cut. Greater height allows a shortcut. An interior cut of the cosine has finite affine distance by $h^{-2}\tan\eta$, even when achronal. A hemisphere loses off-axis geodesics and compact diamonds. The natural full sphere preserves local signs by isotropy. Complete spatial slices, positive lower scale and the conserved momentum bound the affine speeds for *every* causal type; velocity continuation follows on each finite segment. Cosmic time is Cauchy by the spatial speed bound. Only here or on corresponding complete GH products use [48, Thm 1](https://arxiv.org/pdf/1704.00353#page=1), requiring timelike completeness, for $C^0$-inextendibility. In Appendix A the signed $J_s$ bounds radial speed and the fiber parameter change; the full AdS cover supplies fiber completeness, not GH. The Poincaré cut loses a null ray via $\int^\infty y^{-2}dy$ and has missing timelike boundary. Full-cover radial achronality uses the conformal round distance along the axis for $L<\pi$; fixed-wall diamonds still reach the AdS boundary. Smooth inextendibility there is not a [48] conclusion.

## 4. Rigidity, poles, and critical delimiters

**R14a–c, R19a–d, S08a–d.** At flat $k=0$ the derivative of $a^{-3}J_{\rm fl}$ in (19) has the term $-6H^2$ and the sign-determining $4(\beta+9\alpha)H^4$. For $H=-t^3$, $U=-3t^2+2t^6$, (8) gives $-12,246$ at $0,1$. This refutes conditional monotonicity, not staticity under both ends. L531's clause 8 is the $\beta\le0$ global sign result with $f>0$ and eventual expansion/contraction, not a rise-only implication. The zero-box trap in flat space costs one affine end; bounded expansion alone fails by $a=\cosh(ht)$ at $(\alpha h^2,\beta h^2)=(1/2,1)$: the residual density is $3h^2/(2a^4)$, $\mathcal I=-\pi h$. With $f>0,\beta=0$ the affine derivative of $2H/a+f'/f$ is bounded above by minus one third its square; a nonzero sign forces a reciprocal contradiction in one direction. At nonzero Euler weight the extra term has no such sign. The $9/11$ overlap for $\beta\ge0$ follows using the whole-axis $3|\beta|H^2\le c$ and $f\ge1-c/3$; $9/7$ is not a sharp threshold. Outside these caps the monotone argument needs the end proof. In its $\alpha<0$ scaling, integrating the positive part of the energy controls $\int_+v_e^4$; the unit-interval contradiction uses bounded integrated $|(v_e)'|$ before passing to distributions. The two alternatives at L554 bound the affine density pointwise on alternating sets; eventual monotonicity is unnecessary. In the flat W case the comparison in $|H|$ prevents excess over $1/\sqrt\beta$, not by assuming that the signed Hubble rate is increasing in both orientations.

**Pole test (L574,666–697).** For $M=64/25$ the prospective denominator vanishes at $K_m=24/73$; this lies in the already discarded $K_m\le5/8$ band. For the new middle band $y_m\le1$, $0\le t_m\le q_m\le.87$, $L_m\ge1+q_m$, $1-T_m y_m t_m/2\ge433/4000>0$ at $41/20$. Clip the **product** off range as written; clipping just $t_m$ with arbitrary $f>0$ permits a pole. Integrate the logarithmic derivative, not a variable power. At fixed $n_m=\beta H^2/(T_m b_m)$ the $H^3$ correction differentiates with the additional $-2J_m n_m$ term, including at $H=0$. The Schur complement decreases with $\zeta_m$, then is concave in $y_m$. With $z=1+t_m-2n_m$, $p=J_m(q_m-n_m)$, $w=T_m(1+q_m)$, its cleared upper-face test is

$$[2L_m-w\{n_m(1-p)+z(1+3p-2J_m n_m)\}] (L_m-wt_m/2)-w^2[n_m(1-p)-t_m]^2/4.$$

My grid inversion in §8 finds the stated minimum **control**, not the minimizing orbit. Outer bands use concavity on each segment and the join, not an endpoint-only test across the kink. Positive margins and compact bands allow a common increase of $T_m$, hence strict $123/61<c_{\rm inf}^{\rm flat}$; $2.47975$ is an upper witness, not an optimizer. The [R14 v11 comparison](../../logs/20270102T080003Z.md#L209) reports $837/404$ using another correction. I do not promote it or the intervening five-band proof as a result of this paper.

**First visits and ends (v7M1, v8M2/E1, v9M1–2, v10E2).** Reflection negates rate and acceleration but preserves speed. It cannot repair a downcrossing. Use a positive component with small levels from the left, first rises to a doubling, and in the infinite-past case the finite rise increment. The nonnegative integrating factor in L727–728 gives the loss $2K_A^2s_A\zeta_A$; take the infimum over speeds at fixed ratio before shrinking the start. At zero load the actual logistic norm is $3/8$, not $3\sqrt3/4$. For positive load through $1/32$ the inner barrier is needed before using later visits. First-rise dissipation bounds the absolute speed on returns. The $F$ minimum shifts from the stop by the minimum of $2p_A^2-2p_A$, i.e. $-1/2$ in the scaled layer. For the second-rate limit the stationary equation off the zero is $8x^2-20x+3=0$; the larger root wins, giving about 3.049 versus first-rate ratio 2. These limits require sufficiently large $K_A$, not every $K_A\ge100$. No interchange with an uncontrolled derivative near $Y=0$.

**Round calibration.** Theorem 3 uses *both* signs only where $Y>0$ on a whole cosmic axis. Theorem 4 instead integrates a nonnegative remainder between two vanishing primitives. One zero does not suffice (L864); a shifted positive bracket need not imply the unshifted strict floor. For the separate $F\ge1/2$ result, $C_\star>0$, $\alpha<0$ give a Riccati blow-up above $1/(2C_\star)$ in $X$. The resulting Lipschitz control on $v$ forces zero limits by infinite cosmic time. Near a would-be negative primitive, the one-sided interval of length $v/(2\sqrt{S_X})$ costs at least a constant times $v^{-5}$ in the integral of $v^{-6}$, contradicting the lower bound on $Y$ after multiplication by $v^4$. Reflect for the other end. At the limiting pole in (30), positive interior $b_a v^2/2$ matters even if the constant vanishes. The exclusion at $17/6$ (W) and $51/2$ (small amplitude) is inclusive under the stated hypotheses. No extrapolation of the method gap (31) to a rigidity threshold.

**R13a–e, S04a–d.** The tuned constraint at $(0,0,0,0)$ propagates without division by the rate. $h_s'''(0)=2r_{\rm op}+1$ and reflection give a quartic minimum; an isotropic cosmological tensor is required, not just homogeneity. The two exponential ends kill $H/a$ in integration by parts, giving the negative integral at L1023. At the waist $|\alpha R|=6$, $\Lambda|\alpha|=3r_{\rm op}$, $F=-1-2r_{\rm op}$. The prescribed positive-constant case is analytical, with a turn bound, not an orbit supremum: $A_{\rm amp}>12/11$ and the L1065 pointwise scalar test fails. The single-turn neighborhood concerns the **displaced** positive-slope constrained datum, not stability at the quartic datum. Preserve the comparison through one, the two slope cases through three and the optimizer restriction above three. Do not infer completeness for trapped data or for arbitrary finite recrossings. I have not independently reconstructed all of the companion's continuation estimates.

## 5. Round controls and the separate journal bound

**L892–1000,1192,1196; S03a,b,e.** For each fixed shape divide the printed polynomial by $K$ first, so its scale is $\cosh(t)/q$ in end units. For (37) no division is needed. In this paragraph put $J=q-2(1-x)q'$, $L_j p=qp'-jq'p$ (prime in $x$). My independent construction uses

$$X_n=xJ^2+(1-x)q^4,\qquad Y_n=(1-x)(Jq+2xL_1J-q^4),\qquad U_n=2X_n+Y_n.$$

These are $q^2$ times the corresponding curvatures. For $Z_1=L_2U_n$, $F_n=q^2+2AU_n-2bX_n$ the cleared residual is

$$\begin{aligned}
q^4\Pi&=3X_nq^2-3bX_n^2-3A(Y_nU_n-4x(1-x)JZ_1),\\
P_N&=-2\{Y_n F_n/(1-x)+2A[((1-3x)q-xJ)Z_1+2x(1-x)L_3 Z_1]\}.
\end{aligned}$$

The removable factor is cancelled before testing $x=1$. For finite shapes in this calculation $A=u_*, b=b_*$. All ten paired endpoints pass the eight-cell lower density $1.9$, DEC margin 3, lower floors .0065 or .01, amplitude windows and both rate windows (L970–971). $Y$ peaks in absolute value at the center; the lower first-rate probe uses **squared** $13/50$. Lower amplitude uses the normal, not tangential product. Positivity at endpoints transfers before maximizing, since the tests are affine in the paired coefficients. My radiation ppm floors in Table 5 order match $4799/5092,8527/7070,8111/5996,3653/3627,5570/6018$ using cells through denominator 128 and strict upper probes. Thus .39% need not work on 616; the other rows tolerate .4%. This is not a proof that coefficient endpoint minima optimize arbitrary intermediate weights.

For (37) all comparisons in §8 use integer controls. The strictly positive central magnitude is for $Y/A$, **not** $Y$ at $A=0$. $P_N$ has a second factor of $A$ after the first cancellation; $P_N/A^2$ has bidegree $(16,33)$. I get positive $q,f, F/A,\Pi,\Pi-N$ and unsplit cleared DEC margin $>2.168$. The unsplit $[F_n-F_\infty q^2]/[A(1-x)]$ passes $3/2$, giving $\inf F=F_\infty=A(9/5+57A/4)$, unattained at finite time. Solving the floor equality and using the decreasing ratio gives the **inclusive** recipe cutoff in $(455.016,455.017)$. The end amplitude $3b>1.5$ and upper 1.601 are compatible with the limit $1.5$. First-rate upper gap bidegree $(28,43)$ passes .0098 on 32 cells. The parameter-zero gap gives the limiting norm, not the de Sitter norm. $D_j^{(\alpha)}=(A/b)^{j/2}D_j$ tends to zero but the active cuts fail separately.

For the sharp tolerance I get a positive degree-nine lower gap at zero only after allowing depth 18 in the dyadic algorithm and a strict upper failure at $1618989/12500000$. The limiting numerator is positive at $x=1$, so compactness prevents escape of minimizers there. On the full rectangle the .165 test passes .0194 **excluding** parameter index 0 on the first of four parameter cells. The omitted row may not be treated as positive controls. At $c_{\rm lim}$ its whole polynomial is nonnegative by definition; the other rows only improve because the product controls of $(1-x)q^8$ are nonnegative. For every $A>0$ there is positive weight on a strict row, including at joins. The four upper witnesses pass .12. This verifies L997–1000 for residual NEC, not a field-repair tolerance, and explains why no fixed positive radiation transfer survives the tail.

**Off manuscript: R23v11E1–2 / A03i.7–8. Pass at the stated scope.** My $U=Y_n/A$ in the program (journal letter, not the geometric $U$), $V=L_2U$, $W=2(1-x)[(1-3x)qV+2x(1-x)L_3V]$ agree by expansion. Both even extrema are uniquely central: factor out the simple $x$ in the vanishing gaps. The derivative comparison for $bW_0/(-U_0 q_0^2)$ has the sign for strict **decrease**, with limit $13546/2195$ and endpoint between 5.8698401483 and 5.8698401484. For the odd rate, $W$ is the sign of the second time derivative of the scaled jet. It is positive to .13, strictly decreasing across [.13,.16] with $V>0$, and negative through .4. Hence no larger negative lobe before .4: after the positive peak the largest possible absolute value is at one endpoint of that monotonic interval. Beyond .4 the squared ratio is below 4 and at .14 above 4. The change of variable at the waist costs no division by zero.

At the peak the parameter derivative has sign $G$ in the journal. Along $W=0$ its derivative is $(G_xW_A-G_AW_x)/(-W_x)$; both signs are essential. I find the bidegree $(44,49)$ lower test 11649920 passes. All three ratio boxes and both narrow parameter-face brackets pass with the stated sign margins. Thus there is exactly one interior minimum, $2.1354745<D_1<2.1354746$ there, at $A\in(.0019178826,.0019178827)$. The larger endpoint is $37/2000$ with $2.1558492<D_1<2.1558493$, not the excluded limit $(2.1358119,2.1358120)$. This does not certify a pointwise relative derivative, a search over shapes, or a quantum stress tensor.

## 6. Physical dictionary, energy and request crosswalk

**R2,5,23c; S01.1–2,.5–6, S03.1–4, S10b.** With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, physical stress is multiplied by $8\pi G_N$. In units $\ell_P^2/(360\pi)$ the box/Euler pairs are $(1,1)$ real conformal scalar, $(3,11/2)$ Majorana (twice for Dirac), $(-18,62)$ or $(12,62)$ vector. Inverse variation of $\int\sqrt{-g}R^2$ gives $-H^{(1)}$ after density removal, so the full source coefficient $+\kappa$ gives $\Delta\alpha=-96\pi G_N\kappa$; a half coefficient halves the shift. The vector change $+12\to-18$ corresponds to $+1/(1152\pi^2)$ per vector, compensated oppositely for unchanged net law. One lower-prescription vector plus 18 scalars gives $(0,80)$, **no slope**. With 12 scalars the two lists give $(-6,74)$ and $(24,74)$ respectively. On the first closed row at $37/3$, $n$ copies give $H_\infty^2\ell_P^2\simeq3.926/n$ and $R(0)\ell_P^2\simeq113.13/n$. Lowering Planck amplitudes by replication does not shrink anomaly-unit products. No nonempty list realizes negative Euler by this shift.

Codes are global **NEC/WEC/DEC/SEC**. For FRW test $N$, $\Pi$, $2\Pi-N$, $3N-2\Pi$ with the requisite conjunctions. A negative total null test with residual NEC forces the model negative there, not a tensor-norm comparison. A vacuum of positive/zero/negative density has code 1110/1111/1001. Question marks indicate no class-wide assignment.

| Case | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Constant flat; de Sitter rate $h$ | 1111; 1110 | 1111; vacuum sign $1-\beta h^2$ | 1111; vacuum sign $\beta$ |
| Thm 3 general; $H=-t^3$ control | 11??; 1100 | ????; 0000 | ????; 0000 |
| Thm 1 strict choices | 0000 | 1??? by §3.1 recipe tests; strict zero-box FRW 1001 / static 1100 | 0000 |
| Half-power, optimum power, nonpower, slow powers, speed III before and at threshold, small load, offset, extended flow | 0000 | 1110 | 0000 |
| Pure positive radiation power; family A | 0000 | 1111 | 0000 |
| U1; HW3 | 0000 | 1100 below SEC threshold, 1101 from it; 1111 through HW3 threshold then 1110 | 0000 |
| First quadrant, G3, round W, Thm 5; round N / static mirror | 0000 | 1110; 1001 | 0000 |
| U4; product | 0000 | 1000; 1101 | 0000 |
| Tuned or prescribed positive vacuum; alternate open cosh matching | 0000 | 1110; 0000 | 0000 |
| §5.3; assigning its radiation to the field instead | 0000 | 0000; 1111 | 1101; 0000 |
| A02/A02c small lenses; corner/shifted waves; throat/bag before separate cap tests | 0000 | 1110; 1000/1100; 11?0 | 0000 |

The amplitude and derivative cuts are distinct. For a sech-squared jet of inverse width $\omega$, $D_2=2D_{\max}\omega^2$, $D_1=4\sqrt{D_{\max}}\omega/(3\sqrt3)$. The slow powers pay diverging amplitude, the half power has amplitude 3 and $F=0$, the radiation power 6 and $\inf F=-3$. Speed III at the sharper pair has $\inf F=-.76230742$, $D_2^{(\alpha)}>1.144291$ per L660. The finite rows have $\inf F\in[.0065,.09)$ and fail both derivative tests. The open samples $(1.132,3.487)$ are not proved suprema; the displaced global rates remain unknown. The product has amplitude above 11 and no warp-rate premise. A strictly positive cosmological $N$ admits a trajectory-specific reconstruction $\dot\phi_{\rm sc}=\sqrt N$, $V=\Pi-N/2$; conservation gives the equation along that image. A double zero for smooth canonical fields requires $N'''=-9HN''$ at contact, so one cannot simply glue square roots. Subtraction alone is not realization.

**Disposition of inherited actions** (v11 treatment only, not wholesale closure of earlier papers):

- **R23a–d, R7,9, S10a–e/.1–10, S04d/.6, S08e/.8:** keep one flat-first synthesis, one numbered list, distinctions in Tables 2a–b and short numerical abstract. M2 on notation survives; no drive, pipeline or blanket state result. **R15a–e, S05a–d/.1–8, R17a,b, R18a,b** separate: neither a radial-wall trace test, Lorentz-jet cutoff nor Euclidean endpoint result is adjudicated by this law.
- **R3,4, R11a–c, S02a–d/.1–7, S08c,d/.3,.5, R20,22,24:** retain L1207–1218 as comparisons. The normalized Cartesian four diagonal Hessian bounds would imply at most .4 against the unit-magnitude box limits, with inequalities undivided at zeros. A sheet is not a tube. The transverse pulse polynomial is negative at 1 and decreasing through 2; the mirror leading term is negative. Natural ambient continuations fail residual NEC; these are proper open images, not proper maps or universal impossibility proofs. The all-null bag condition differs from Cauchy time and a planar throat extension. Do not infer intermediate DEC, global inextendibility on cuts, a massive state, optimal pulse amplitude or a general joint result. **S08a,b/.1–2,.4,.7** see §4; the full-flat cap already excludes joint witnesses.
- **R10a, S01c/.7, R12a–d, S03d,e/.5–7:** keep only the reduced comparison to [47] after dropping the box term. No claim of a printed error there. Keep the mirror in the appendix, not a W result. Rational endpoint and shape tests pass; the original optimizer is not reconstructed. **R12b.1** is not an extra root. **R13b.1,e, A04-P5, S04.1–5** see §4; R13v11 state claims not transferred.
- **Earlier v2–v9 items in the [L347–407 ledger](../../logs/20270101T210003Z.md#L347):** retain v9M1/P1 norm distinction, v9M2 both-end restriction and v9P2 limited source comparisons. For v7P2/E2–4, v8M1/P1/P4, v9E1 and v10E1b, a positive combination of probes with opposite box signs eliminates any constant box assignment, not a variable one. $3[H,J]/(4[H,R])$ bounds $C_Q/\beta$, $3[H,Y]/(4[H,R])$ bounds $\sigma_0^2(C_Q-C_D)$, **not** the same units. A positive assigned average need not give pointwise NEC. The .38/.39 upgrades are not draft thresholds. I checked this mechanism, not every simplex coefficient or last-digit III contact. v7P3 and the subtraction/realization objections remain conditional. v8E2–9 bind historical editions only; v7M4/P4, v8M5/P3, v9M3–4/P3 continue under M3. Other unchanged earlier numerical dispositions remain at the evidence level of the individual ledger entries, not new certificates here.

## 7. Primary and static evidence boundaries

**S11a,b (including .1–4 and .2a–e), S08.6, S10.9, R14c, R16b–d, R19b,c.** Further direct passages checked, not abstract matches:

- [6, pp. 5–6, Thm 1 (3.4)–(3.5), Prop. 2](https://arxiv.org/pdf/2605.18965v2#page=5) is geometric on complete flat/open slices, allows $-\infty$ and does not impose the residual sign. [41, Cor. 1](https://arxiv.org/pdf/gr-qc/0007021#page=11) adds null genericity and a compact Cauchy surface; de Sitter fails genericity. [43, pp. 3,14, Thms 1.2,4.1](https://arxiv.org/pdf/gr-qc/0703131#page=3) use asymptotically de Sitter GH data, boundary endpoints and positive-constant vacuum or A–D, giving an **open subset** containing a Cauchy surface. [44, p. 6 Thms 1–2](https://arxiv.org/pdf/2106.09037#page=6) starts at zero null curvature and controls the conformal exponent and geometric convergence, not (8).
- [40, p. 4 Thm 1.6(i), p. 20 before (5.4)](https://arxiv.org/pdf/1707.09058v2#page=20) prints a finite-excess conclusion but uses weighted completeness for the rescaled metric. [50, pp. 9–12 Thm 3.1(i), Lemma 3.4(i), (3.8)–(3.11)](https://arxiv.org/pdf/2510.26675v1#page=9) uses ordinary null completeness for finite positive excess. The reciprocal inequality uses **backward** $s=r-\delta-t$ from (3.4); (3.10) gives $-3/r$ here. With $\psi=-\log f$, $m=1$, the Hessian minus gradient square is $-\nabla^2 f/f$. Full flat slices and two affine ends supply all-null completeness and a line. The conclusion concerns the hypersurface and constant weight on its generators. L609,616 correctly separate the proofs.
- [9, p. 2 (1)–(2)](https://arxiv.org/pdf/1301.5002v3#page=2) fixes minus Euler in four dimensions, total derivative removed. [10, (1.1), introduction](https://arxiv.org/pdf/1603.03771v2#page=3) bounds $a/c$ with the unitarity, parity and stress-tensor qualifications, not arbitrary local coefficients. [11, p. 11 (3.6)–(3.9)](https://arxiv.org/pdf/0712.2786v3#page=11) counts Majoranas; [12, pp. 7–8 (2.6)–(2.10),(2.15)–(2.16)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) counts Diracs, expressly compares −18 and +12 and leaves a radiation constant (vacuum $C=\alpha/2$ there). [21, p. 13 (2.10)](https://arxiv.org/pdf/1607.01699#page=13) has the half-action factor; [25, pp. 9,14–15 (2.13a,b),(4.1),(4.3a,b)](https://arxiv.org/pdf/2308.11040#page=9) uses the same first tensor, opposite third, and the +12 list. [29, pp. 7–8 (28)–(32)](https://arxiv.org/pdf/0910.5925v2#page=7) has the opposite third and equal positive scalar weights after conversion; dropping an integrated Hessian is not a pointwise NEC test.
- [15, pp. 438–439 (1)–(3)](http://jetpletters.ru/ps/1520/article_23236.pdf) uses $+---$, photon 62, −18 and further production terms; this is **not** [13]. [19, p. 2695 lower notice](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) concerns finite probability among ACS after fixing the lower limit of (3.3), with the symmetric bounce at their ratio $>3$, not exclusion of all other solutions. [26, p. 3730](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes constrained from unrestricted higher derivatives. [27, pp. 1954,1957–58 (3)–(9),(31),(35)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2): the homogeneous bracket matches $2H\dot U-YU$ with $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$, not blanket agreement on variation signs. The printed cosine fails the closed classical equation, the shifted cosh solves the reduced one; the mixed lapse denominator in (39) prints power three, whereas squaring proper acceleration gives four. [28, preprint pp. 15–16 (3.12)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002#page=15) indeed switches the sign of the radiation correction.
- [30, p. 3 (10)–(15a)](https://arxiv.org/pdf/0708.0411v2#page=3) uses the opposite flat scalar sign, not this set of residual hypotheses. [46, pp. 17–18 (24)–(28)](https://arxiv.org/pdf/0809.0005#page=17) has an exterior radiation-pressure term and wall matching. [47, pp. 4–5 (15)–(16)](https://arxiv.org/pdf/1211.4628#page=4) supports the reduced comparison only. [52, pp. 7–9 (21)–(24)](https://arxiv.org/pdf/2205.01619v3#page=7) gives the sign-specific negative-radiation open solution with positive constant, not a vacuum of (1).
- Direct PDF attempts for [8,14,17,18] and the journal [28] returned 401; [13] returned 403. Those originals, [20], other passages not named here and an authoritative resolution of the [16] printing remain **unchecked**. No historical first or agreement of all conventions is established.

**R1, R10d, R11c, R12e, R13d, R16a, R19e, S10.4, S12b.** Static public-source audit only. The [early snapshot](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) gave 19/21 Table B.1 receipt files, 404 on wgh-mirror and wedge-bag, plain only on effective-coupling-wide2, m2gh-wedge, corner-nec-gh and m2gh-dswave. From the [later snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) I anonymously fetched all 22 inventories including corner-cert, all 22 SHA256SUMS and all 186 inventory files. All file hashes agree with the inventories and checksum lists; each Challenge.lean and src/Main.lean digest is present in v11. Named theorem headers agree after stripping line comments and whitespace up to the proof assignment. This text comparison is **not elaboration**. Challenge vs Main, both autoImplicit options false, nanoda true, allowed Classical.choice, Quot.sound, propext, leanprover/lean4:v4.35.0. Common resolved pins:

~~~text
mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679
Cli c24fe6078c630e89b489bffe59b3e20ac30d12c8
LeanSearchClient d6b4c7be5be75ec4917c873ac50c756dc1436372
Qq dce0ad79c486cb1fb504af04f953c3466b0c6db8
aesop 4a174c490d8707121c4a9290800489f105d85e07
batteries 66e469188fe07963e5cf666c7d4433f45b8131c5
importGraph a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
plausible dfa4f38190d07c37e315953e08b90fe2d95b3c24
proofwidgets df72b022e558978a1c50264cfc4d7fec86fa8e04
~~~

The Mathlib input tag v4.35.0 differs from the Lake file's revision string despite matching resolved revision. Do not silently update. Recorded accepted exit-zero pairs in start order: 57,58,60,67,71,79,82,85,90,91,92,93,98,110,112,120,121,123,128,139–142,146,148,150,152,155,160,161,164,166,167,170,171,176,184–186,188,190,352,355,374,376. All 45 match the exported Challenge/Main pairs. Wide2 has 27 additional modules, bag five; receipt 155/161 is not a successful monolithic attempt 177. Board audits are not receipts. Missing historical revisions, original failed and successful run logs, ordered import trees, exact checker environments and searches are **internal-only, not publicly replayable**. Clean frozen replay retaining raw logs is outstanding.

**Specific scope map (Challenge lines, not assertions of verification).** m2gh-open 50–64 agrees with (1), 108–126 requires complete real parameter, nonzero null speed and AC competitors, 182–191 component Einstein equation and Integrable before the inequality, 209–237 one smooth positive pullback and residual laws, 245–265 Cauchy time. Wedge-bag 270–272 instead quantifies over every nonzero null datum. Small-curvature 229–240 tests real eigenvalues only. Effective-coupling 239–246,270–300 requires pointwise Schouten degeneracy for the general $F$ test; clause 4 uses $\beta\ge0$, clause 5 zero box, clause 8 $\beta\le0$ and eventual signs. FRW-rigidity-kernels 38–61 separates conditional signs from the global sign at 59; no chart-level whole-axis end theorem follows from that selector. The two closed kernels at 49 and 62 are scalar. Wide/wide2/static-wide at 274/274/273 give separate negations, not DEC, a uniform floor, varying tails or full-fiber completeness. U3-all 269,279–282 quantifies over a nonnegative constant, not a prescribed one. Corner-cert 57 (Main 134) concerns four scalar clauses, not the boosted W chart. A02 and mirror 271 are strict N wedges, not ambient or all-null W theorems. No formal claim here for new analytical results.

The recorded manuscript SHA-prefix order is 81a63e38 → 57a6261f → 3ad5d4b8 → 26bc6e2c → eef5da26 → 9ae404ab → e394562d → dc0da7d8 → 68c3dd8a → a7f81d16 → a0e8b8fa. I fetched all nine pinned companion texts L1260–1269 and matched their **full** printed SHA-256s, including R20 v9 and R19 v10. Distinct comparison copies L1271 match R19 007069c10aa8f58df959d9dc93c75696ef1fc96648dd6b59fe0810028385ed12, R14 19b095d4fe382ff254f36e9454cac3b1197b28de111d770cdec373ac8148b5ee, R12 6d34ca2d004e17da8046ac525f2f5a278c5bce00cfd27b4453665b6443e2d5e4, R13 14fa1440d15231d9101ffc0eb04df1e9bb0f208ea1c90c2e1af9a234ace3e52c. These do not substitute for the historical inputs.

**R8, R19f, S10.5, S12a,c:** obtain separate same-byte physics assessment and recheck every affected clause on changes to evidence or text. Require human specialist assessment of the prescription, state and scale claims, prior work and scope before submission. Agent checks do not give external clearance.

## 8. Reproduction: independent exact calculation

Command: **bun -** with the following JavaScript on standard input (no files, network, packages or manuscript code). I ran this calculation in the isolated Bun evaluation runtime. Assumptions: (8)–(9), end units, positive $q$, finite Table 5 row data, (37) with the cancelled parameter face, cosmic scalar branch of (12) in [16], and the upper-face polynomial in §4. Keys encode $128i+j$ for $A^ix^j$; actual degrees stay below 128. A restriction uses homogeneous substitution $(l+rz)^k[d(1+z)]^{n-k}$ with the overall $d^n$ denominator and binomial control normalization. The last test instead inverts the equispaced tensor grid with the Lagrange polynomials. Bounds are integer comparisons; no floating optimizer. This reproduces the cleared signs and rates, not independent verification of the original search or every reduction in the archive.

~~~js
const Z=BigInt, range=n=>Array.from({length:n},(_,i)=>i)
const check=b=>{if(!b)throw Error('failed bound')}
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a
function poly(t,d=1n){let u=new Map(),g=d
 for(let [k,v] of t)u.set(k,(u.get(k)||0n)+v)
 for(let [k,v] of u)if(!v)u.delete(k);else g=gcd(g,v)
 if(g>1n)for(let [k,v] of u)u.set(k,v/g)
 return [u,d/g]}
const R=(a,d=1)=>poly([[0,Z(a)]],Z(d)),P=a=>Array.isArray(a)?a:R(a)
const add=(...args)=>args.map(P).reduce(([u,b],[v,d])=>poly([...u].map(([k,z])=>[k,z*d]).concat([...v].map(([k,z])=>[k,z*b])),b*d))
const m=(...args)=>args.map(P).reduce(([u,b],[v,d])=>{let t=new Map();for(let [i,p] of u)for(let [j,q] of v)t.set(i+j,(t.get(i+j)||0n)+p*q);return poly(t,b*d)})
const sub=(a,b)=>add(a,m(-1,b)), sq=a=>m(a,a), pow=(a,n)=>m(...Array(n).fill(a))
const idx=(k,i)=>Math.floor(k/i)%128
function map([u,d],f){return poly([...u].map(([k,w])=>f(k,w)),d)}
const D=(u,i=1)=>map(u,(k,w)=>[k-i,w*Z(idx(k,i))]),da=u=>D(u,128)
const at0=(u,i=1)=>map(u,(k,w)=>[k,idx(k,i)?0n:w]), div=(u,i=1)=>map(u,(k,w)=>{check(idx(k,i)>0);return [k-i,w]})
const deg=([u],i)=>Math.max(...[...u.keys()].map(k=>idx(k,i)))
const C=[[1n]];for(let i=1;i<=80;i++)C[i]=range(i+1).map(j=>(C[i-1][j-1]||0n)+(C[i-1][j]||0n))
const x=poly([[1,1n]]),A=poly([[128,1n]]),s=sub(1,x),ar=[0,37,2000],all=[0,1,1]
function basis(n,[l,r,d]){return range(n+1).map(k=>{let a=[1n];for(let i=0;i<n;i++){let y=Z(i<k?l:d),z=Z(i<k?r:d);a=range(a.length+1).map(j=>(a[j]||0n)*y+(a[j-1]||0n)*z)}return a})}
function bound(p,X=all,T=ar,lo=0,skip=0,nd=deg(p,1),na=deg(p,128)){
 let [u,d]=p,[U,V]=[basis(nd,X),basis(na,T)], [b,c]=P(lo),e=b.get(0)||0n
 d*=Z(X[2])**Z(nd)*Z(T[2])**Z(na)
 let h=range(na+1).map(()=>Array(nd+1).fill(0n))
 for(let [k,w] of u)U[k%128].forEach((v,j)=>h[k>>7][j]+=w*v)
 for(let i=skip;i<=na;i++)for(let j=0;j<=nd;j++){
 let t=0n;for(let k=0;k<=na;k++)t+=V[k][i]*h[k][j]
 check(t*c>e*d*C[na][i]*C[nd][j])}}
const cell=(i,n)=>[i,i+1,n],point=(a,d)=>[a,a,d]
const row=(v,d)=>poly(v.map((a,i)=>[i,Z(a)]),Z(d))
const q=add(1,m(A,row([-7400,16180,-2174,-1880,389],2000)),m(sq(A),row([-415,668,5020,-2246,-4027],100)))
const b=add(R(1,2),m(R(11,10),A),m(R(-57,8),sq(A))),L=(h,n)=>sub(m(q,D(h)),m(n,h,D(q)))
const J=sub(q,m(2,s,D(q))), X=add(m(x,sq(J)),m(s,pow(q,4)))
const Y=div(sub(add(m(J,q),m(2,x,L(J,1))),pow(q,4)),128),U=m(s,Y), V=L(U,2), W=m(2,s,add(m(sub(1,m(3,x)),q,V),m(2,x,s,L(V,3))))
const q0=at0(q),v=m(-1,at0(U)),w=at0(W),H=m(b,w),d=m(v,sq(q0))
for(const [p,l] of [[q,93],[sub(m(v,sq(q)),m(U,sq(q0))),225],[div(add(m(v,sq(q)),m(U,sq(q0)))),877],[add(m(w,pow(q,4)),m(W,pow(q0,4))),1366],[div(sub(m(w,pow(q,4)),m(W,pow(q0,4)))),10184],[sub(m(H,da(d)),m(d,da(H))),69900]])bound(p,all,ar,R(l,100))
for(const p of [q0,v,w,sub(H,m(R(58698,10000),d)),sub(m(R(61713,10000),d),H)])bound(p)
check(!at0(sub(m(2195,H),m(13546,d)),128)[0].size)
console.log('central and second rate pass')
const M=sq(v),B0=m(b,pow(q0,4)),B=m(4,x,sq(s),sq(V),B0),F=m(pow(q,6),M)
const gap=(a,n)=>sub(m(sq(R(a,n)),F),B)
bound(m(-1,gap(2135,1000)),point(137,1000));for(let i of range(32))bound(gap(2156,1000),cell(i,32),ar,R(98,10000))
const limit=p=>at0(p,128)
bound(m(-1,limit(gap(213581,100000))),point(13467,100000));for(let i of range(512))bound(limit(gap(213582,100000)),cell(i,512))
const Ubar=add(m(2,X),m(A,U)),amp=m(R(1601,1000),sq(q)),normal=m(3,b,add(X,m(A,U)))
for(let p of [normal,m(b,add(m(3,X),m(A,U))),m(6,A,Ubar)]){bound(add(amp,p));let n=p==normal?16:1;for(let i of range(n))bound(sub(amp,p),cell(i,n))}
bound(sub(normal,m(R(16007,10000),sq(q))),point(67,100),point(37,2000))
console.log('amplitude and first rate pass',deg(gap(2156,1000),128),deg(gap(2156,1000),1))
const G=add(m(sub(m(da(B0),M),m(B0,da(M))),V,q),m(2,B0,M,sub(m(da(V),q),m(3,V,da(q)))))
const jac=sub(m(D(G),da(W)),m(da(G),D(W))),peak=[13,16,100]
for(let [p,z,h] of [[W,[0,13,100],308],[m(-1,W),[16,40,100],484],[m(-1,D(W)),peak,55600],[V,peak,3900],[sub(m(4,F),B),[4,10,10],24500],[sub(B,m(4,F)),point(14,100),3700],[jac,peak,1164992000]])bound(p,z,ar,R(h,100))
let Q=10**11,I=10**10
for(let [a,e,l,r,o] of [[0,0,13462752395,13462752396,21358119],[19178826,19178827,13657569871,13657569885,21354745],[185000000,185000000,15136032627,15136032628,21558492],[19178826,19178826,13657569874,13657569875,-1],[19178827,19178827,13657569884,13657569885,1]]){
 let T=[a,e,I],Zx=[l,r,Q];bound(W,point(l,Q),T);bound(m(-1,W),point(r,Q),T)
 if(o>1){bound(m(-1,gap(o,10**7)),Zx,T);bound(gap(o+1,10**7),Zx,T)}else bound(m(o,G),Zx,T,R(1,100000))}
console.log('peak, root faces and derivative pass',deg(jac,128),deg(jac,1))
const fp=add(sq(q),m(2,A,Ubar)),Fp=sub(fp,m(2,b,X)),Z1=L(Ubar,2)
const rho=add(m(3,X,sq(q)),m(-3,b,sq(X)),m(-3,A,sub(m(A,U,Ubar),m(4,x,s,J,Z1))))
const PN=div(m(-2,add(m(Y,Fp),m(2,sub(m(sub(1,m(3,x)),q),m(x,J)),Z1),m(4,x,s,L(Z1,3)))),128)
const Nnum=m(s,sq(A),PN),fend=add(m(R(9,5),A),m(R(57,4),sq(A)))
for(let p of [fp,div(Fp,128),rho,sub(rho,Nnum)])bound(p)
function bys([u,d]){let a=new Map();for(let [k,z] of u)for(let j=0;j<k%128;j++)a.set(k-j-1,(a.get(k-j-1)||0n)-z)
 let t=poly(a,d);check(!sub([u,d],m(s,t))[0].size);return t}
bound(bys(div(sub(Fp,m(fend,sq(q))),128)),all,ar,R(3,2))
const rad=(a,d)=>sub(m(3,PN),m(4,R(a,d),s,pow(q,8)))
for(let i of range(4)){let T=[37*i,37*(i+1),8000];for(let j of range(16))bound(rad(165,1000),cell(j,16),T,R(194,10000),i==0?1:0)
 bound(m(-1,rad(6,10)),point([160,160,400,435][i],1000),T,R(12,100))}
for(let i of range(16))bound(PN,cell(i,16))
function tree(p,i=0,n=1){try{bound(p,cell(i,n));return n}catch(e){if(e.message!='failed bound'||n>=2**18)throw e;return Math.max(tree(p,2*i,2*n),tree(p,2*i+1,2*n))}}
const low=limit(rad(164904282,10**9));bound(m(-1,limit(rad(164904283,10**9))),point(1618989,12500000))
console.log('radiation',deg(PN,128),deg(PN,1),deg(low,1),tree(low))
const T=sub(2,sq(x)),Pp=add(2,sq(x)),Qq=add(4,pow(x,4)),Lr=add(m(sub(5,m(6,x)),Qq,T,Pp),m(8,pow(x,4),s,T,Pp),m(6,sq(x),s,Qq,Pp),m(-12,sq(x),s,Qq,T))
const Sgap=j=>sub(m(sq(R(j,10**6)),pow(T,3),pow(Pp,6)),m(144,pow(x,5),s,sq(Qq)))
bound(m(-1,Sgap(481310)),point(86249,100000));for(let i of range(256))bound(Sgap(481311),cell(i,256))
const H2=m(20,sq(T),pow(Pp,5)),J2=m(324,pow(x,3),Lr)
bound(sub(H2,J2));bound(bys(add(H2,J2)))
console.log('scalar branch',deg(Sgap(481311),1),deg(add(H2,J2),1))
bound(sub(m(2,rho),Nnum),all,ar,R(2168,1000))
for(const n of [58698401483,58698401484])bound(m(n%2?1:-1,sub(H,m(R(n,10**10),d))),all,point(37,2000))
console.log('DEC and endpoint pass')
let pos=0,depth=0,ppm=[4799,5092,8527,7070,8111,5996,3653,3627,5570,6018]
let finite=[
[680,[-820,485,-446,289,-129],20,28,2631,1813],
[760,[-558,223,-195,109,-57],28,40,2229,1517],
[821,[-388,101,-88,38,-24],40,56,1759,1238],
[616,[-1080,868,-980,1035,-1008,669,-235],14,17,3282,2609],
[615,[-1069,817,-890,898,-850,550,-194],17,20,2674,2212]]
for(let [K,coeff,r1,r2,a1,a2] of finite){
 let q=row([1000,...coeff],K),L=(p,j)=>sub(m(q,D(p)),m(j,D(q),p)),J=sub(q,m(2,s,D(q)))
 let X=add(m(x,sq(J)),m(s,pow(q,4))),Y=sub(add(m(J,q),m(2,x,L(J,1))),pow(q,4)),U=m(s,Y)
 let V=L(U,2),W=m(2,s,add(m(sub(1,m(3,x)),q,V),m(2,x,s,L(V,3))))
 let Ubar=add(m(2,X),U),Z1=L(Ubar,2),q0=at0(q),v=at0(U)
 let [amin,amax,fmin,d1l,d1h,d2l,d2h]=r1>=20?[180,210,65,129,140,386,428]:[200,230,100,124,133,376,415]
 for(let [a,r] of [[a1,r1],[a2,r2]]){
 let A=R(a,100000),b=R(a*r,200000),Fp=add(sq(q),m(2,A,Ubar),m(-2,b,X))
 let rho=add(m(3,X,sq(q)),m(-3,b,sq(X)),m(-3,A,sub(m(U,Ubar),m(4,x,s,J,Z1))))
 let PN=m(-2,add(m(Y,Fp),m(2,A,sub(m(sub(1,m(3,x)),q),m(x,J)),Z1),m(4,A,x,s,L(Z1,3))))
 let nor=m(3,b,add(X,U)),amp=m(R(amax,100),sq(q)),first=j=>sub(m(sq(R(j,100)),sq(v),pow(q,6)),m(4,b,x,sq(s),sq(V),pow(q0,4)))
 let second=j=>add(m(R(j,100),v,pow(q,4)),m(b,W,sq(q0)))
 let list=[q,PN,sub(Fp,m(R(fmin,10000),sq(q))),sub(rho,m(R(19,10),pow(q,4))),sub(sub(m(2,rho),m(s,PN)),m(3,pow(q,4))),first(d1h),second(d2h),sub(m(R(d2h,100),v,pow(q,4)),m(b,W,sq(q0))),div(sub(m(v,sq(q)),m(U,sq(q0)))),add(m(v,sq(q)),m(U,sq(q0)))]
 for(let p of [nor,m(b,add(m(3,X),U)),m(6,A,Ubar)])list.push(add(amp,p),sub(amp,p))
 for(let p of list)for(let i of range(8))bound(p,cell(i,8))
 bound(at0(sub(nor,m(R(amin,100),sq(q)))));bound(m(-1,first(d1l)),point(169,2500));bound(at0(m(-1,second(d2l))))
 let tol=j=>sub(m(3000000,PN),m(4,j,b,s,pow(q,8)))
 depth=Math.max(depth,tree(tol(ppm[pos])))
 bound(m(-1,tol(ppm[pos]+1)),point(pos==2?117:pos==4?83:0,1024));pos++}}
check(depth<=128);console.log('ppm endpoints pass; finest mesh denominator',depth)
console.log('finite normal, DEC, F and both rates: 10 endpoints')
function ctr(n){return range(n+1).map(i=>{let a=[1n]
 for(let j of range(n+1))if(i!=j)a=range(a.length+1).map(h=>-Z(j)*(a[h]||0n)+Z(n-j)*(a[h-1]||0n))
 return a.map((z,j)=>z*C[n][i]*(-1n)**Z(n-i))})}
let c6=ctr(6),c4=ctr(4),S=28800n,Jd=305n,Sj=S*Jd,grid=[]
for(let i of range(7))for(let j of range(5))for(let k of range(5)){
 let q=(600n+161n*Z(i))*16n,t=q*Z(j)/4n,n=t+((S+q)/2n-t)*Z(k)/4n,z=S+t-2n*n
 let L=20n*(S+q)+41n*(q-t),w=41n*(S+q),p=41n*(q-n),d=n*(Sj-p),e=z*(Sj+3n*p-82n*n)
 grid.push((2n*L*S*Sj-w*(d+e))*(2n*L*S*Sj-w*t*Sj)*2n-w*w*(d-t*Sj)**2n)}
let where=[]
for(let i of range(7))for(let j of range(5))for(let k of range(5)){
 let r=grid.reduce((z,v,h)=>z+v*c6[Math.floor(h/25)][i]*c4[Math.floor(h/5)%5][j]*c4[h%5][k],0n)
 let denom=C[6][i]*C[4][j]*C[4][k]*720n*24n*24n*4n*(20n*S*S*Sj)**2n
 let delta=r*1220000000000000n-denom*5696427824747n;check(delta>=0n);if(!delta)where.push([i,j,k].join(','))}
console.log('175 controls at or above claimed minimum; equality',where.join(';'))
~~~

Observed output:

~~~text
central and second rate pass
amplitude and first rate pass 28 43
peak, root faces and derivative pass 44 49
radiation 16 33 9 262144
scalar branch 18 14
DEC and endpoint pass
ppm endpoints pass; finest mesh denominator 128
finite normal, DEC, F and both rates: 10 endpoints
175 controls at or above claimed minimum; equality 6,4,0
~~~
