# R20 · Cauchy charts · Independent correctness review, cycle 6

<!-- review: correctness 5044d0a0b4faa1649364d36fe0686f665c91264d5c031c29cadc7c17293618b3 -->

## Abstract and verdict

**Agent mathematical pass on [v6](cauchy-chart-counterexamples.md); hold external submission.** I obtained SHA-256 `5044d0a0b4faa1649364d36fe0686f665c91264d5c031c29cadc7c17293618b3`. This is a correctness report, not peer review or a physical-relevance sign-off. I find no counterexample to the three stated local-law constructions. For $\alpha<0,\ r=\beta/|\alpha|\ge1$ the throat has residual WEC and DEC exactly from $8.450481829<r_*<8.450481834$ upward. At $\alpha=0,\beta<0$ the corner lens gives only residual NEC. For $\alpha\ge0,\beta>0,\ 15\alpha^2\le\beta^2+\alpha\beta$ the shifted wave has residual WEC even on the full conformal domain. Each original chart is extendible and null incomplete despite a complete achronal line with strictly negative total integral. None passes either the $9/11$ amplitude or the $10^{-2}$ frame-Hessian cutoff globally.

Under the specified scalar subtraction I get a **negative** vacuum but **positive** sum integral at the throat, and a shifted-wave sum transition at $1/160<\vartheta_c<7/200$. The [separate journal](../../logs/20261229T020002Z.md), initial excerpt through “Moment enclosure” SHA-256 `7930af9a35f0a45d5ec465309b72f670cbd697da644e17bcd12bd8c30ce3d947`, also passes: two simple sum zeros above threshold, both retained by the lens; two field zeros, only one retained. I used a different quadrature **with an analytic error bound** (§8). These are not additional Lean claims. The sign is not a controlled violation of self-consistent semiclassical ANEC.

## 1. Scope and notation

Line numbers refer to the bound v6 unless otherwise specified. Numbers in brackets refer to the primary texts in §6. I read the earlier reports as objections and evidence, not certifications. No supplied program, proof or build was executed; only my own calculations and read-only source/record comparisons. I did not consult another current review.

| Symbol | Meaning |
|---|---|
| $g,\eta;R,M,J_R$ | physical and flat metrics; scalar curvature, mixed Ricci, mixed Hessian of the scalar |
| $G,Q,D$ | Einstein tensor, signed model term (1), residual $G-Q$ |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | scalar-prescription field, right-side finite gravitational term and $G-Q_{\rm grav}$ of (17) |
| $k,\lambda,\mathcal I$ | selected tangent, affine parameter and null integral in that normalization |
| $\alpha,\beta;\ell_P,\alpha_0;n_0,n_D,n_1$ | signed length-squared coefficients; Planck length and half-action coupling; real scalar, Dirac and vector multiplicities |
| $f,F,f_{\rm shift},B_*$ | scalar factor, restricted Schouten factor, subtracted Ricci factor, larger absolute coefficient |
| $x,b,\zeta,K,X,Y$ | proper throat normal, slice radius, conformal normal, $b'/b,K^2-b^{-2},K'+b^{-2}$ |
| $A,r,\mu,w,Z,S$ | $-\alpha,\beta/A,\sqrt{8/A},\log\cosh(\mu x),3/2+w,e^{-2w}$ on the throat |
| $E,p,\mathcal N,p_c$ | slice density, normal pressure, normal-minus-slice difference in units $AS/b^4$, extra pressure constant |
| $\psi,\mathcal V;\Phi,V_{\rm phys}$ | inverse canonical field and potential in curvature units, then physical units |
| $s,v,\xi,y,\sigma;U,h$ | wave null pair, transverse pair, lens time; inverse conformal multiplier and pulse |
| $L,B_0,\xi_*$ | corner radius, static background and flat join |
| $\chi,\ell,Z_D,b_D,t_D,\delta$ | $\xi+h,d\chi,U^2,\kappa^2,\tanh\chi,\beta-3\alpha$ on (12) |
| $z_h,m_j,W_h,\vartheta,\mathscr T$ | $\sinh^2\chi$, moments under $h'^2ds/W_h$, mass $\int h'^2ds$, $\alpha/(\beta-\alpha)$, quotient $m_2/m_1$ |
| $c_h,V_h,B_h,C_h,D_h$ | journal centering offset, $\tanh(\xi-c_h)$, centered second and fourth sinh moments and centered sinh-cubed times cosh moment |
| $a,H,\tau_F,\Omega_{\rm fl}$ | Friedmann scale, expansion, proper time and A09b's `Om` |

## 2. Request ledger

I used [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [v5 disposition](../../logs/20261228T110002Z.md#cauchy-chart-review) `7f5c5a5be0b8` lines 196–249 and its preceding calculations, plus the original versions in §7. Short hashes here and below are SHA-256 prefixes unless called commits. “Pass” closes only the specified objection on these bytes.

| Stable requests | Disposition on v6 |
|---|---|
| R20v5M1 | Pass: (10), lines 190–196 uses $\xi_{\rm int}$, no reuse of $u=b^{-2}$. |
| R20v5M2 | Pass: lines 392–410 retain frame, relative tolerance and zero rule. Decline any all-orders or boost-independent inference: (10)'s pulse is a direct countertest. |
| R20v5P1 | Pass: lines 352–365, 412–427 give the normalization and both quartics; see §4. |
| R20v5P2 | Pass analytically: lines 529–542, including the factor $\mu^4$, weight direction and boundary term; §4 below. |
| R20v5P2.1 | Pass analytically: line 544. Both signs of the independent constant tested, including the SEC boundary; not an existence assertion. |
| R20v5P3 | **Open**, lines 622–632. This supplies one current role only. Require same-digest independent physics, replay and human review. |
| R20M1, R20P1 | Pass: lines 580–595, genuine flat alternatives, not $f$ alone. |
| R20M2, R20P4, R20v2M2, R20v2P2 | Pass locally: §§1, 5–6, coefficient versus factor, eigenvalue versus affine label, bounded quantities, table cells, Ricci type, witness and provenance map; overlap rechecked below. |
| R20M3, R20P3, R20v3M1 | Pass: abstract and §§4.2–3 give slice—not area—radius, chart lengths, species and three dimensionless failures. |
| R20M4, R20P5, R20v4P3, R20v4P3a, R20v4P3b | Pass: abstract, lines 126–140, 158–186, 208–222, 272–283. Proper **image**, not proper map; sheet, cuts, extension and incomplete directions checked separately. |
| R20P2, R20E1, R20v2M1, R20v2P1 | Pass: §§4.3–5. Finite wall, state term, horizon, scheme, cutoff and reduction-of-order qualifications; vector weight in [1] (3.8), not (3.9), and opposite shifts for emulation versus compensation. |
| R20v2P2.1 | Pass: line 367 excludes a single smooth canonical on-shell corner source only. |
| R20v3M2, R20v3P3 | Pass: §§1,5 distinguish $z_P,z$, Minkowski time and $\tau_F$, test vector and generator parameter, null vector and level covector; A09b hypotheses separated. |
| R20v3M3 | Pass: lines 304–335, off-center global DEC threshold with equality. |
| R20v3P1, R20v3P2 | Pass: §§4.1,4.4,5. Transport, finite action and validity distinct; unbounded potential and nonhomogeneous wall operator retained. |
| R20v4M1, R19a, R19a.1, R19b | Pass for §5's comparison. `Om` is not `Qf`; direct two-ended argument separate from I and II. |
| R20v4M3, R20v4M3a, R20v4M3b | Pass: lines 402–410, 459–479. Static join defeats any finite relative Hessian bound; vacuum-only signs at $0,-2$ are not sum signs. |
| R20v4P1 | Pass against **R11 v4**: §5 credits analytical DEC there; different certified WEC here. |
| R20v4P2, R20v4P2a, R20v4P2b | Pass conditionally: lines 431–556. Fixed tuning $\beta=4\alpha$ at $0,-1$; throat transport and corrected (19), not report 8's linear terms. |
| R20v3M4, R20v4M2, R20v4P4 | Partial: public sources, definitions, local records and recoverable order pass §7; clean historical chain and independent replay not established. |

**Shared requests.** R1/S10.4/S12b partial (§§7–8); R2/S10b/S10.6 passes the quantitative test; R3/S10.1 excludes these witnesses, not the general joint problem. R4/S10d: lens and proper-image issues resolved (§3); R5/S10.7: signs and unavailable splits explicit (§4). R6 concerns A01's spatial sphere; here the relevant continuation is a complete Lorentzian fiber, not a hemisphere. R7/S10a/S10.2: keep these as distinct reductions in the non-Friedmann synthesis with A02 and R22; G3 is comparison only. R8/R19f/S12c remain human gates. R9/S10c/S10.3/S10.10: mathematical local law, not a propulsion claim, pipeline result or merger with P05. S10e/S08e/S10.8: local key, abstract and numbered references pass; no series-wide uniformity verdict. S10.5/S12a requires two independent jobs with their own calculations on the same bytes. S10.9/S11a,b and b.1–3: see §6; no reliance on inaccessible originals.

R11a,b,c apply here to signs/trace, proper open image and replay respectively (pass, pass, partial). S02a–d: lens and extension are profile-specific; no massive-particle inference; no claim of optimal pulse; no transfer outside the known range. S02d.1/A02-N1 stay with A02. R14a,b,c/S08a–d: two-sided flat premise, overlap, direct $\beta=0$ comparison and contrast with A02/A03 checked; no $9/7$ or sharp flat claim imported. R16c: distinguish line achronality and completeness; no closed-strip extension theorem invoked. R10–18 other items, R19c–e except the common archive issue, S01, S03–05 and sibling-only requests remain with their own drafts. In particular S03c,d's scheme and Schouten distinctions apply here, not the closed-profile optimization; R13/S04's free-$\Lambda$ and stability questions are not consequences of G3. No retroactive sign-off on R22 or R24.

## 3. Tensor and domain checks

**Throat, (2)–(5).** From $\Gamma^x_{ij}=-Kg_{ij}$ and $\Gamma^i_{xj}=K\delta^i_j$ the normal Ricci entry is $-3b''/b$ and the triple slice entry $2(1-b'^2)/b^2-b''/b$. The Hessian's entries are $R'',KR'$. Their mixed differences in $G,H^{(1)},H^{(3)}$ are $-2Y,2(R''-KR')+4RY,-4XY$. The normal third-tensor entry is $3X^2$. This gives (3), not the pressure-density assignment of a time normal. The sole divergence equation is $p'=-3K(p+E)$. In particular $3(\widehat E+\widehat p)=(2Z+4)\widehat p-Z\partial_w\widehat p$ by continuity even at the neck. In (4), $3Z^2-2Z-3\ge3/4$; at $r=1$ the decreasing $B$ has values $0.239104,-0.344624$ at $0.27,0.28$. On the low side the cubic coefficient after grouping is $199/4-19w-12w^2\ge43$; the tangent quadratic has discriminant between $-38,-37$. On the high side the first two shifted coefficients exceed $0.48,5.72$ and all unshifted coefficients from degree two up are positive. Thus no sign conclusion depends on a sample.

The pressure identity gives the stated $d_*$ and the derivative numerator in lines 304–331. In $A_*/w^2$ the only negative powers have negative coefficients, then a constant and positive powers with positive coefficients. This proves unique global maximum of $d_*$, not of the density. $r=2$ passes at zero but fails at $w=1/2$. I get endpoint numerators in $(-83600,-83598)$ and $(2609250,2609252)$ times $10^{-12}$ and $8.450481829344<r_*<8.450481833516$ by the outward calculation in §8. Equality **passes** DEC. The cubic density beats the quadratic pressure at infinity, so no fixed $r$ gives global SEC.

The integral coordinate diverges both ways by $b\le b(0)+|x|$; the speed bounds in line 126 give finite variation on bounded time tails. For $d\lambda=b\,dx$, $G_{kk}=-2Y/b^2$ is strictly negative and exponentially integrable. Strict integrated speed excludes absolutely continuous timelike shortcuts, also on the extended fixed-angle $T=\zeta$ line. A fixed-$x$ null ray in a planar slice costs only $\int_{-\infty}^0 e^\tau d\tau$ up to scale. On full slices finite time forces angular convergence by the spherical speed bound, not compactness alone. The fiber equation is $\nabla^H_{\dot y_H}\dot y_H=-2K\dot x\dot y_H$ for projection $y_H$ and spacetime affine derivatives. Reparametrizing by $b^{-2}$ removes that term, and the signed fiber speed $C_H$ gives $\dot x^2=\varepsilon_g-C_H/b^2$, $\ddot x=C_H b'/b^3$ directly from the connection, **including turning points**. The positive floor and bounded $b'$ preclude finite escape of $x,\dot x$ or fiber parameter; full hyperboloid geodesics continue. This proves all-geodesic completeness on $\mathbb R^2\times S^2$, outside the chart root.

**Lens, (6)–(9).** For $j=2(s+2),m_c=\sqrt{j^2+d^2},a_c=m_c+j$, I get $C_s=-4da_c/[m_c(2d+a_c)^2]$, $C_d=2ja_c/[m_c(2d+a_c)^2]$. For $j<0$, $2j^2a_c\le2m_cd^2$; for $j\ge0$ use $a_c\ge2j$. The varying step contributes only with $j>0$, $d_\xi^2\le4d$, and $d=0$ has a smooth flat join. Reflection preserves the slope inequality. For $ds>0$ the clearance differential $d(v-h_\pm)$ is bounded below by $[(d\xi-h_{\pm,\xi}ds)^2+dy^2]/(2ds)$; for $ds=0$ nonzero future directions increase $v$. Thus both signed differences increase weakly, the log ratio is nondecreasing and $d\sigma$ strictly positive on the future cone. This also proves causal convexity. With bounded future time, neither monotone summand diverges; the lower clearance stays positive and the ratio keeps the upper one positive. Finite limits follow by the integrated transverse bound, with inverse (7) continuous at the limit. Reverse for the past. This proves the actual endpoint predicate, not just absence of closed curves.

Null conformal rescaling and (8) give $G_{kk}d\lambda=2UU_{ss}ds$, hence (9), with compact support before integration by parts. All $v=0,\xi<\log2$ generators are complete, achronal by strict $v$ increase on timelike connections, and the pulse is nonconstant even through stationary points of cosh. A positive global floor on $U$ rules out physical completeness on a finite flat parameter end. An entire straight line in the lens has bounded thus constant $v$; nullity fixes transverse position, the two cap limits force zero $v$, and the gap condition is exactly the stated cut. Varying $v$ alone reaches a cap at finite cost. In the full conformal domains nonconstant $\xi$ reaches at least the negative end at finite cost. At constant $\xi$, arbitrary constant $dy/ds$ and matching $dv/ds=(dy/ds)^2/2$ preserve the averages; $\partial_v$ gives zero and is not in the threshold count.

**Corner, (10)–(11).** The rank-one transverse projector and null nilpotent in the mixed tensor annihilate each other. The difference of the quadratic polynomial at the simple and triple eigenvalues controls the projector; its derivative at the triple value multiplies the nilpotent. This gives the overlap $-4\beta h''B_0''$ as well as the term with $2+4\beta B_0'^2$. On the pulse both vanish in the lens and $D=3g/(2L^2)$ gives negative density. In the static transition $N_\xi\ge0$ and differentiating $3B_0'^2+3\beta B_0'^4$ gives $3B_0'N_\xi/U$. At the flat join $B_0''/B_0'^2\to\infty$, violating $2p_\xi\ge N_\xi$ (SEC). The larger union in §3.2 retains NEC but the two straight timelike segments have squared interval $\xi_j^2-1<0$ with missing limit, so the diamond is noncompact. At $s=0$, every $\xi>\log2$ gives $-2/e$ times a strictly positive bracket, even past the flat join. The full Minkowski domain is globally hyperbolic but loses NEC. For the escaping ray $t=s,\ z=0,\ Y_0=\mathrm{const}-s$, the hyperboloid coordinates of line 276 have a finite regular limit, and the small positive-$W$ overlap is purely AdS. This suffices for local continuation, **not** global achronality after further extension or impossibility of another NEC/WEC chart.

**Shift, (12)–(15).** Differentiating $U$ in the conformal connection yields the two rank-one terms in (13). Using $|\ell|_g^2=Z_D$ gives $\Box R=-12b_DZ_D$ and the full null-wave coefficient $2t_D h''[1-(4\alpha+2\beta)b_D]$, exactly zero. In the divergence the first two terms are $(Z_DdN_D+N_D\Box\chi\,d\chi)+N_DdZ_D/2$; since $\Box\chi\,d\chi=-dZ_D$ this is $d\rho_D$. I obtain (15); $\delta>0$, and at equality the vertex $Z_D=3\alpha b_D/\delta$ is attained, also on the negative side in the lens. Just below the positive-$\alpha$ threshold with $\beta>3\alpha$ the same vertex gives negative density, not a general no-go. At the center $Z_DN_D-2\rho_D=-(4\beta+6\alpha)b_D^2$; in the tail its leading term is $2\delta Z_D^2$. These violate SEC and DEC respectively.

Full (12) is globally hyperbolic but has $R\to-\infty$ at **each** finite-affine null escape: regular finite flat parameters continue and constant transverse offset is complete. The extension argument in lines 281–283 needs a connected same-dimensional $C^2$ Lorentzian ambient space and an embedding onto a proper open subset. The four signed short null steps have invertible derivative at zero and $C^1$ flow; reachable classes are open. A chain to an exterior point gives a first finite null exit, contradicting continuity of scalar curvature here or completeness on the full throat. Neither conclusion extends to lower regularity by this proof. No application to the three restricted charts.

## 4. Subtraction, sources and scales

**State and finite term (lines 412–457).** The exterior $|\mathbf X|>|X^0|$ is causally convex: entry into the future cone traps the future and entry into the past cone traps the past. Its product time is Cauchy; $X^0+X^3>0$ is a further convex cut. Use that future orientation, not the reversed planar Minkowski representation. The lens was checked above. Compactly supported tests extend by zero and the restricted propagators have the required support by causal convexity. Transport **on** each open globally hyperbolic domain by the orientation-compatible identity gives weight $-1$ on each leg of the two-point kernel and $+3$ on the smeared physical test relative to flat volume [9]. With the flat vacuum and local renormalization held fixed, cutoff of $\log\Omega$ gives matching two-point functions and jets on a smaller neighborhood for [4]. This is a reasonable conditional local prescription, not a global boundedness assumption on $\Omega$, uniqueness of state, or derivation from the trace.

Indeed $\operatorname{tr}H^{(1)}=-6\Box R$ and $\operatorname{tr}H^{(3)}=R^2/3-\operatorname{tr}(M^2)=E_4/2$ here. With $\ell_P^2=G_{\rm N}$, divide curvature stresses by $8\pi G_{\rm N}$; in units $\ell_P^2$ the field weights for $\alpha,\beta$ are $(1,6,12),(1,11,62)$ dotted into $(n_0,n_D,n_1)$ and divided by $360\pi$. The action term $\alpha_0R^2/2$ gives $+\alpha_0H^{(1)}$ on the physical right, hence **subtract** $48\pi\alpha_0$ in $\alpha/\ell_P^2$. Replacing $+12$ by $-18$ is emulated by increasing $\alpha_0$ by $n_1/(576\pi^2)$; compensate by decreasing it. Scalar-only (17) assumes $n_0>0$ and $\beta=n_0\ell_P^2/(360\pi)$, not arbitrary continuous species. $Q_{\rm vac}=-\beta(H^{(1)}/6+H^{(3)})$ and $Q_{\rm grav}=(\beta-\alpha)H^{(1)}/6$ are different terms. Only with this field law **and** a source for the residual does $\mathcal M=D+Q_{\rm vac}$ have the proposed matter interpretation.

**Throat (lines 501–544).** In units $\mu=1$, write $R=6Sg_Z$ with $g_Z=Z^{-2}-Z^{-1}$; hence $R'=6S w'(\partial_Zg_Z-2g_Z)$ and
$$
R''=6S[(3S-2)(\partial_Zg_Z-2g_Z)+(1-S)(\partial_Z^2g_Z-2\partial_Zg_Z)].
$$
My curvature calculation in §8 and the independent pressure divergence in §3 give $32N_{\rm th}$ with ascending coefficients $(-77,1586,1236,248)$ and $S(96,-1824,-1664,-384)$. In particular report 8 lines 44–48's $1509,-1728$ are incorrect. This is algebraic extraction at ratio zero, not an extra allowed wedge point. Multiplying by $e^{2w}$ gives $19-392w+2590w^2+(16216/3)w^3+\cdots$, quadratic discriminant $-43176$, later scaled coefficients $\ge793j-77$ for $j\ge4$. Thus $\mathcal N[\mathcal M]=(1+r)N_{\rm th}-r\mathcal N[G]>0$ since $\mathcal N[G]=-(Z+1)Z^2/4$. The crossing measure is $AS\,dx/b^5$; tangential null contractions vanish. At the neck $N_{\rm th}=19/32$, $\mathcal N[G]=-45/32$, $\mathcal N[AH^{(3)}]=10$. The normalized sum density is $-(37+28r)/16$; normal pressure minus density behaves as $-(31+32r)w^3/4$ in the tail. NEC therefore does not imply WEC or SEC for this sum.

For the vacuum alone, $dR/d\lambda=R'/b\to0$, $H^{(3)}_{kk}=2XG_{kk}$ and $R/3-2X=-2(Z-2)S/b^2$. Substituting $u_T=\mu x$ changes $b^{-5}dx$ to $\mu^4Z^{-5}du_T$. Since $(Z+1)/Z^5$ decreases, multiplying its difference from $3/32$ by $Z-2$ gives a nonpositive result. And $(Z-2)S^2\le(S-2S^2)/2$ by $\log(1+\sinh^2 u_T)\le\sinh^2u_T$. The two integrals of $S,S^2$ are $2,4/3$. Hence
$$
\mathcal I[Q_{\rm vac}]\le4\beta\mu^4(3/32)(-1/3)=-\beta\mu^4/8<0<\mathcal I[\mathcal M].
$$
All crossing contractions here are absolutely integrable by exponential tails. $\mathcal I[Q_{\rm grav}]=\mathcal I[G]-\mathcal I[\mathcal M]<0$.

For a separate traceless slice-symmetric addition $C_c$, conservation reduces to $p'_{\rm extra}=-4Kp_{\rm extra}$, so $p_{\rm extra}=p_c/b^4$, density one third as large. The compensating source $D-C_c$ shifts $E+p$ by $-4p_c/(3b^4)$ and $p-E$ by $-2p_c/(3b^4)$. Both original entries are $o(b^{-4})$. Positive $p_c$ destroys NEC eventually; negative $p_c$ preserves WEC but forces pressure/density to three. For the latter SEC holds iff $2|p_c|/3\ge\sup_x b^4(E-p)$, finite by decay. No nonzero change preserves DEC. This is sensitivity at fixed geometry, not a state construction. The sum stays fixed.

**Scalar ODEs (lines 337–367).** For the throat, $p=\psi'^2/2-\mathcal V$, $E=\psi'^2/2+\mathcal V$ give $\mathcal V_{,\psi}=\psi''+3K\psi'$ since $g_1=\psi'>0$. From the leading cubic and $AS/b^4$ I obtain $g_1\sim\mu^2\sqrt{31A/4}\,e^{-w}/\sqrt w$ and residual field gap $\sim g_1/\mu$ at either end. For fixed $r$, factoring out the leading term leaves a square root of a positive analytic unit in $1/w,S$. Thus $L_T=\partial_{u_T}\log g_1=-1-1/(2w)+O(w^{-2})$ at the positive end, $K_T=\partial_{u_T}\log b=1/w+O(w^{-2})$, and both derivatives are $O(w^{-2})$. By the chain rule
$$
\mathcal V_{,\psi\psi}/\mu^2=L_T(L_T+3K_T)+\partial_{u_T}(L_T+3K_T)=1-2/w+O(w^{-2}).
$$
Reflection covers the other end. The limits of value, slope and curvature are $0,0,\mu^2$; exterior quadratics match through order two, but the curvature difference divided by the exponentially smaller field gap is unbounded. The distinct spacelike eigendirection fixes the gradient square, and a continuous nonzero gradient cannot flip sign. This excludes $C^3$ extension for a single canonical realization, not all smooth models.

On the shifted wave $d\psi/d\chi=\sqrt{N_D}$ gives nonzero gradient and hence the scalar equation by conservation. $\psi\sim2\sqrt\delta\,\mathrm{sgn}(\chi)\sqrt{Z_D}$ and $\mathcal V=\rho_D-Z_DN_D/2\sim-\psi^4/(16\delta)$ on a field range already equal to $\mathbb R$. With $\psi=\sqrt{8\pi G_{\rm N}}\Phi$, $V_{\rm phys}=\mathcal V/(8\pi G_{\rm N})$, the quartic coefficient is $-\pi G_{\rm N}/(2\delta)$: $-180\pi^2/n_0$ or $-720\pi^2/n_0$ at $\alpha=0$ or $\beta=4\alpha$. On the corner a product neighborhood of the flat join at fixed $s>3/2$ exists inside the lens. Tangential null tests force $d\psi$ purely transverse; on the flat tail the gradient vanishes and the potential is critical **by the field equation**. $B_0^2\psi''-2B_0B_0'\psi'=\mathcal V'(\psi)$ is regular and locally unique there for a smooth potential, contradicting the nearby positive transverse difference. Conservation alone at a zero gradient would not suffice.

**Pointwise verdicts** (NEC/WEC/DEC/SEC; Y yes, N global failure somewhere, ? not defined by this prescription). For a diagonal density $\rho$ and pressures $(p_\perp,-\rho,-\rho)$, NEC tests $p_\perp+\rho$, WEC also $\rho$, DEC also $\rho-p_\perp$, SEC requires NEC and $p_\perp-\rho\ge0$. A negative null contraction rules out all four. Each original chart has such a point for $G$ and hence $Q$ by residual NEC, persisting under enlargement.

| Domain | $G$ | $Q$ | $D$ | $Q_{\rm vac}$ | $Q_{\rm grav}$ | $\mathcal M$ |
|---|---|---|---|---|---|---|
| Throat planar/full | NNNN | NNNN | YY iff-DEC($r\ge r_*$) N | NNNN | NNNN | YNNN |
| Corner lens/larger NEC union | NNNN | NNNN | YNNN | ???? | ???? | ???? |
| Corner full | NNNN | NNNN | NNNN | ???? | ???? | ???? |
| Shift lens/full, (17) | NNNN | NNNN | YYNN | NNNN | NNNN | NNNN |

For $p_c>0$, $C_c$ is YYNY and $D-C_c$ NNNN; for $p_c<0$ they are NNNN and YYN with the SEC test above. At zero the extra tensor passes all four. At the **different** unshifted $+12$ pure-vector benchmark $\beta/\alpha=31/6$, field $Q$ and sum $G$ are NNNN and the zero finite tensor YYYY. No Maxwell state is inferred.

**Scale checks (lines 369–427, 554).**

- Throat: $f_{\min}=-23/9$, $F_{\min}=1-64(r+1/2)/9$, $\min f_{\rm shift}=1-32(1+r)/9$ by log differentiation of $(Z-1+\text{constant})S/Z^2$. At zero $|\alpha R|=32/3$, $|\beta R^x{}_x|=16r$, $R''=16\mu^4/9$, $B_*|R''/R|=32r/3$. Scalars require $\alpha_0=n_0(1+1/r)/(17280\pi^2)$, giving $b(0)^2,\mu^{-2}$ in Planck areas $n_0/(1280\pi r),n_0/(2880\pi r)$ and neck magnitudes in inverse Planck areas $3840\pi r/n_0,5760\pi r/n_0$. Both below one there requires $n_0>5760\pi r$; no improvement of the dimensionless ratios.
- Corner: $L^2=2|\beta|$, $|R|\ell_P^2=6\ell_P^2/|\beta|$, pulse spectral amplitude $3/2$, $f=1$, $F_{\min}=0$. No nonnegative counts in (16). $W_0=2Uh''$ at $s=0$ has relative second rate $6U^2-2U/e$ in the stated unit frame although the scalar is constant there. In the static join $B_0\partial_\xi$ is geodesic and $d\varrho=d\xi/B_0$. A finite $|R_{\varrho\varrho}|\le C_1|R|$ propagates the zero endpoint data by the integrated first-order pair, impossible at $\log2$. Directly $R=e^{-1/\epsilon}\epsilon^{-2}$ times a smooth positive unit tending to $6e/L$; twice differentiating with $B_0\partial_\xi$ gives ratio $\sim\epsilon^{-4}$. Varying cap midpoint is harmless because every component tested is independent of $v$.
- Shift: $3\beta b_D>9/11$ already from $5\beta>12\alpha$, the other eigenvalue is unbounded. A generic null Jordan part plus a spacelike projector precludes a single restricted $F$; $\min f=\min F_\ell=1-2\alpha b_D$, $\min F_s=2\alpha b_D$, $\inf f_{\rm shift}=-\infty$. The transverse Hessian $Z_D(24b_D-36Z_D)$ gives relative $2\beta b_D$ centrally and $\Box R=-24b_D^2$ at a scalar zero. Both tests are accessible in the lens. $|\nabla R|/|R|\sim2\sqrt{Z_D}$ at either end. At the two scalar tunings just discussed $\alpha_0/n_0=1/(17280\pi^2),1/(23040\pi^2)$, $\kappa^{-2}/\ell_P^2=n_0/(180\pi),n_0/(120\pi)$ and central $R\ell_P^2=1080\pi/n_0,720\pi/n_0$. No finite count controls the tails.

The named $10^{-2}$ test requires lengths at least $10\sqrt{B_*}$ where defined, zero Hessian at scalar zeros. Neither the spectral ceiling nor a scalar-derivative diagnostic measures all frame components or all derivative orders.

## 5. Shifted averages and the separate journal

**V6, lines 459–499.** The affine Hessian term integrates to zero by compact support of $dR/d\lambda$. Differentiating $RU$ in $2\int RU U_{ss}ds$ gives $\int(36Z_D-24b_D)U_s^2ds>0$, so the finite term has negative integral. Substituting $U_s^2=b_D z_h h'^2$ and $(4\alpha+2\beta)b_D=1$ gives
$$
\frac{\mathcal I[\mathcal M]}{12(\beta-\alpha)b_D^2 W_h}=m_2-\vartheta m_1=:J_\vartheta.
$$
At $\alpha=0$ this is positive; at $\beta=4\alpha$ it changes sign between $0$ and $-1$ since $1/e<\log(3)/2<1-1/e$. Here $f_{\rm shift}=2-\cosh^2\chi/2$ exceeds one on the first and has minimum $2-\cosh^2(1)/2>0.809$ on the second. At $s=\xi=0$, $D_{ss}=0$, $H^{(1)}_{ss}=-48b_Dt_Dh''$ and the common vacuum/sum value $[2+8(\beta-\alpha)b_D]t_Dh''<0$. No pointwise energy condition follows from positive average.

$\mathscr T\ge m_1>0$ diverges at both ends and testing $-1/(2e)$ gives strict upper $\sinh^2(1/(2e))<7/200$. The substitution $q_h=s^2/(1-s^2)$ gives the half-weight $2\sqrt{q_h}(1+q_h)^{3/2}e^{-2-2q_h}dq_h$. The lower tangent and upper second-order polynomial of $(1+q_h)^{3/2}$ must bound numerator **before** minimization and denominator separately. Integrating the gamma moments gives the displayed $L_j^*,U_2^*$, hence $m_1\ge\operatorname{Var}(h)> (16/121)(25/128-(49/432)/(3/4))/(9/10)=2285/352836>1/160$. At the global minimum $\vartheta_c$, $J_{\vartheta_c}''=16J_{\vartheta_c}+12(1+\vartheta_c)m_1-2\vartheta_c>0$ everywhere, hence one zero **offset**. $\xi\ge\log2$ gives $m_1\ge9/16$, retaining that minimum. This proof needs neither a sampled minimizer nor the next claims.

**A07l.9, journal lines 7–30 only.** Center by $\langle\sinh(2(c_h+h))\rangle=0$. In powers of $V_h$, $(1-V_h^2)^2(6m_1^2-m_2)$ has coefficients
$$
6B_h^2-C_h,\quad -4D_h,\quad 12B_h(1+B_h)-6(B_h+C_h),\quad -4D_h,\quad 6(1+B_h)^2-1-2B_h-C_h.
$$
The odd terms agree because the centered sinh-cosh mean vanishes. My enclosures (§8) imply the journal's weaker bounds; dropping the positive quartic gives a strict lower bound $0.000240-0.001968|V_h|+0.045V_h^2$ with discriminant $-0.000039326976$. At a stationary point set the parameter *constant* to $\vartheta=\mathscr T(\xi)$ when differentiating $J_\vartheta$. There $m_1\mathscr T''=12(1+\vartheta)m_1-2\vartheta>0$ since $\vartheta<6m_1$. This argument works even at hypothetical extrema outside the allowed coupling range. Two strict minima force a maximum between, and the quotient is smooth and coercive. Thus one double zero at threshold, exactly two simple zeros above, none below. Both simple roots are in the lens since $\vartheta\le2/(\sqrt{61}-3)<0.42<9/16$. Full-domain constant-$s$ generators are separate zeros.

**A07l.9a, line 32.** $m_1=B_h+(1+2B_h)\sinh^2(\xi-c_h)$. Nonpositive sum implies $m_1\le\vartheta<0.42$, hence $|\xi-c_h|<0.62$; with $-0.157<c_h<-0.156$, $|c_h+h|<0.213$ everywhere. Thus $|\chi|<0.833$, including the tails. In fact $\sinh(5/6)<0.94$ by the series through degree seven with the remaining terms bounded by the degree-nine term divided by $1-(5/6)^2/110$. Consequently $f_{\rm shift}=1+(1-z_h)/(1+3\vartheta)>1.05$ on every such **changing-$s$** line. This derived margin is not a global bound; it does not apply to arbitrary $\partial_v$ zeros.

**A07l.10/.10a, lines 34–42.** Dividing by $4b_D^2 W_h$ gives residual $\beta+(2\beta-3\alpha)m_1+(\beta-3\alpha)m_2$; subtraction from $3[(\beta-\alpha)m_2-\alpha m_1]$ leaves $\beta(2m_2-2m_1-1)$, independent of the ratio in sign. This recovers the $\alpha=0$ vacuum signs at $0,-2$. Write $P_h(t_h)=2\sinh^4 t_h-2\sinh^2 t_h-1$, $d_h=\operatorname{arsinh}\sqrt{(1+\sqrt3)/2}$ and $H_h=1/e$. Only $[-d_h-H_h,-d_h]$ and $[d_h-H_h,d_h]$ can contain transitions. Nonconstant pulse gives strict opposite endpoint signs. On these intervals $|\xi+h|\ge d_h-H_h>0.60$ and $P_h''=32\sinh^4 t_h+16\sinh^2 t_h-4>0$. Convexity and the secant to the negative endpoint force one simple zero in each. At the cut $\log2$ the chord on $[\log2,\log2+H_h]$ applies since curvature of $P_h$ is positive there too. Its average is $<0.57(-191/128)+0.43(1.2)<0$ by §8 and $\sinh(1.07)<1.287$ (degree nine, ratio after degree eleven $\le1.07^2/156$; the same bounds give $0.98<d_h<1.01$). The right zero is therefore strictly beyond the lens. At a vacuum zero the sum is strictly positive by the residual integral, the total strictly negative. The quoted bisections are diagnostics, not certified root digits.

I inspected the journal interval argument without running its code: positive inversion denominators, outward rounding with negative values, the last cell excluded before inversion, $4\cdot24^4 e^{-48}<2\cdot10^{-15}$ on the decreasing tail, $q<25$ otherwise, reduced arguments below $1/2$ and $2/21!<10^{-19}$ support the error allowances. I did not use its printed intervals as exact outputs; §8 independently proves the inequalities needed.

## 6. Overlap and primary-source checks

**Original companion revisions.** I checked the following against §5, not against older digests in the prior reports.

- [R11 v4](small-curvature.md) `9ec42c65e46e`, lines 231–238, 450–479, 492–575, 611–637, 709–726: $\beta>3|\alpha|/4$ includes the entire wedge. The old statement certifies NEC for every positive ceiling. In that paper's local notation the small pulse gives $P>0,QL\ge0$ and its transverse divergence integrates from zero to $U(H_\eta+P)=-3\int_0^F UAP\,dv/v<0$. The scalar block therefore has density dominating its three pressure magnitudes; positive null dust preserves DEC. This is an analytical WEC/DEC overlap, not a new root. The proper lens and sheet do not transfer its continuation or its estimates. Its $-18$ vector prescription at $31/6-10^{-4}$, amplitude $0.0008$ and ceiling $0.01$ compares a different sum: the target excess is between $0.000058,0.000059$, while $6\cdot10^{-5}/e$ lies below and $2.5(0.0008)(0.109)$ above; the increasing weighted mean uses the positive derivative and nonnegative covariance. Its single zero at fixed law is not the minimum of our quotient.
- [R19 v4](frw-classification.md) `02662d37bf56`, lines 80–92, 131–150, 489–495. I uses $\alpha>0$ with signs only where $Y_F>0$; independently II uses global flat residual NEC and $\beta+9\alpha\le0$ for `Om`, not `Qf`. At zero coefficients and $a=e^{-\tau_F}$ these are $-2e^{3\tau_F}$ and $e^{3\tau_F}$; constancy, not monotonicity, implies rigidity in II. Neither scalar kernel needs null completeness. For full flat slices, whole proper-time axis, $\beta=0$, global $f>0$ and NEC and a two-ended complete null geodesic, $d\lambda=a\,d\tau_F$ up to normalization. Straight images are achronal. With $\Theta=2H/a$, $v_f=\partial_\lambda\log f$, $\partial_\lambda(\Theta+v_f)=-D_{kk}/f-\Theta^2/2-v_f^2\le-(\Theta+v_f)^2/3$ since the squared-difference remainder is $(\Theta-2v_f)^2/2$ after tripling. Reciprocal blowup on one tail excludes either sign, hence both terms vanish. No appeal to weighted completeness.
- [R22 v3](null-complete-bag.md) `6b1f88e012c2`, lines 60–90, 153–173, 410, 430–432: different potential with slope $-801/400$ at $Z=3/2$ in that notation, a de Sitter cap and exactly flat side. Its acceleration $801/800$ in scaled proper distance gives $|\alpha R|=803/75$, not $32/3$. Its all-null-data criterion is not `A_gh`. **Not an extension**, no sign or subtraction imported. [R24 v4](non-frw-anec-counterexamples.md) `cbe9a2a26bdf`, lines 476–486, 527–534, 784–793: agrees on $R\to-\infty$, scalar split versus unshifted vector, and $1586,-1824$. The algebraic throat expression there allows a nonnegative field box coefficient; here it is $\beta$. This resolves the relevant overlap of R24v3E8–9, not an independent verdict on that paper.
- [A08a](flat-frw-rigidity.md) `3b5a04e28c5f` lines 70–86: flat global NEC plus a complete two-sided null geodesic and either the spectral ceiling or $\beta\ge0,F_{\rm flat}>0$ everywhere. For $a=\cosh\tau_F$, coefficients $(1/4,3/4)$, and $a=\cosh^{1/4}(4\tau_F)$, coefficients $(-1,24)$, substitution gives residual null scalars $0,14\dot H$, $f=(1-H^2)/2,9-4H^2$ but $F_{\rm flat}=1/2-2H^2,9-52H^2$. Both cross zero in the latter and fail the ceiling. [A07d](closed-frw-rigidity.md) `f9e16e1238c0` lines 30–44 needs the strip inside $[-\pi/2,\pi/2]$, $\alpha\le0$, strict calibration and both boundary limits. [A01](anomaly-classification.md) `c8a150b04427` lines 132–139, 761–767 drops Cauchy time; [A03](positive-coupling.md) `5cce6e00df28` lines 113–121 keeps both factors positive for ratios 10–28; [A04](open-vacuum-bounce.md) `271442bb4c89` lines 68–83 supplies the tuned $\Lambda=-3\beta/\alpha^2$ for the negative pair. None turns G3, the different open comparison, into a fourth example here.

**Passages inspected, not abstracts.** Numbering 1–10 matches v6. The additional sources address the shared requests only.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=5), pp. 5, 7–11, (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10). Same slicing and pressure conservation. Their horizon removes (3.3)'s independent constant, not forced here; p. 10's negative-constant bounce warning neglects the anomaly. Euler coefficient $\beta/(16\pi G_{\rm N})$, box coefficient $\alpha/(8\pi G_{\rm N})$, two Majoranas per Dirac; (3.8) has $-18$, (3.9) is supersymmetric, zero box coefficient before a finite shift.
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4 (5): static areal-radius geometry with shape function, not (2)'s evolving de Sitter spheres.
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5 (16)–(20): their minus-profile sign gives $-2C_0''Y_0$ in their notation. The translated generator is null but $g^{-1}(d\tilde v,d\tilde v)=-2C_0''Y_0^3/L^2$. Nonminimal scalar equations not assumed here.
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), p. 4 (5)–(7), pp. 7–8 (28)–(35), (37)–(38), p. 10 §V. I checked the printed signs before null projection: mixed transformation $-2\beta_{\rm UO}\bar H-\gamma_{\rm UO}\bar I/6$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$, $\bar H=-H^{(3)},\bar I=H^{(1)}$. The old metric is flat, barred derivatives physical. Their localized small-deformation example and excited-state restrictions are not the exact transformation, nor a residual/backreaction argument.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13 (2.5), (2.7)–(2.15). Flat Robertson–Walker conformal vacuum, $+3H^4=-H^{(3)}_{tt}$, same first tensor as negative inverse-metric variation; (2.10)–(2.12) give the action half and stress sign. Their (2.15) parameters are not the manuscript's pair.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3 Condition 1 and following discussion: complete achronal line, self-consistent total ordinary plus induced stress, well below Planck curvature. No such control follows here.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), pp. 9–11 following (2.9), (2.10)–(2.13): select perturbative branches even after reduction. Fixed-ratio zero-coefficient scaling here sends characteristic curvatures to infinity. In their radiation example (3.12)–(3.14) the printed plus at first order does not follow from the minus in (3.12); [published article](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) inaccessible (401). No claim about its sign; not used here.
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), §VII (VII.2)–(VII.7), pp. 29–31: reverse line-element signature; his stress uses $\bar R\bar g/2-\overline{\rm Ric}$. With radius $b_H^2=x^2+a_H^2$ I get $X=-a_H^2/b_H^4,Y=-2X,R=0$, $G_{kk}=-4a_H^2/b_H^6$. The residual multiplier $1+2\beta X\to1$ fails NEC in the tails for every fixed pair.
9. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=3), pp. 3–4 Definitions 1.1–2 and CLoc, pp. 6–9 (1)–(3), Lemmas 2.1–4: oriented globally hyperbolic conformal maps, $-\Box+R/6$, propagator and microlocal spectrum with weights one and three. Not stress renormalization. The restrictions here have the additional causal-convexity check in §§3–4.
10. [Chamblin–Gibbons v3](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2 (2.1)–(2.4), (3.1)–(3.2). With $v_{\rm CG}=2V_w$ the cross term cancels. Using $\partial_{r_w}=U\partial_\chi$ on $2\chi h''$ gives $2Z_D t_Dh''-6Z_Dt_Dh''=-4Z_Dt_Dh''$, not their homogeneous wave equation for a radial scalar.
11. Simon, author scans [1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) p. 3730 §§V–VI, [1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) p. 3314 (26)–(29), [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6) p. 1958 (33)–(38). I read the scans; file hashes agree with the Dec 28 record line 130. Taylor-branch constraint with matter caveat, linearized flat-vacuum condition (dot not time derivative), and shifted $\Lambda(1-\gamma\Lambda/3)$ closed solution, respectively. None proves perturbative stability here.
12. [Santos et al.](https://arxiv.org/pdf/0708.0411#page=2), pp. 2–3 (3), (5)–(10): opposite perfect-fluid signature, positive action derivative and FLRW inequalities. Null convergence of the combined tensor does not imply the separate signs on a wave.
13. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232#page=7), pp. 7–8 (2.3)–(2.10), p. 11 (2.27)–(2.28): Dirac counts, $-18$ versus $+12$ scheme, finite shift and closed cosh from equatorial continuation; not a spacelike-normal throat.
14. S11a **unchecked** for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615) (APS PDFs 401), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) (publisher PDF 403). I could read the [Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 lower notice: correction to the probability integral (3.3) and a specific symmetric-bounce condition. It does not supply the missing paper or a transferable coupling convention. No priority claim.

## 7. Formal scope, public access and chronology

**Manuscript order.** I hashed the original [register](../../DISCOVERIES.md) `cf4f3c7b4701` and the reports on the original checkout. [Public history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/cauchy-chart-counterexamples.md) begins at v2. Applying only the literal textual differences in [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L96-L118) `ce2380317a57` to those public v2 bytes recovered v1. This is not a contemporaneous public lock. I matched raw public v2–5 and local v5. Reports 5–10 correspond to the listed prior bytes, **not v6**.

| Revision | Commit or basis | Draft SHA-256 prefix | Correctness / physics report prefixes |
|---|---|---|---|
| 1 | text recovery | becb7dc8d90a | 81fc5bf7e923 / 072ca015155a |
| 2 | 73387c733b | 8d43cbdf2bfc | aa04dc490927 / e8750fcd35f5 |
| 3 | a1d557c745 | 31ceb7f62550 | [b8c73adef09d](cauchy-chart-counterexamples.review5.md) / [5af7e2dc8f4b](cauchy-chart-counterexamples.review6.md) |
| 4 | c1b15f5dd0 | 94d748ebf8d8 | [e1f7b3bd59b4](cauchy-chart-counterexamples.review7.md) / [f3619a045167](cauchy-chart-counterexamples.review8.md) |
| 5 | e0714ad130 | 1593bded85df | [515d5da8cfb3](cauchy-chart-counterexamples.review9.md) / [428f552d12f6](cauchy-chart-counterexamples.review10.md) |
| 6 | assigned bytes | 5044d0a0b4fa | this agent role only |

**Proof evidence.** I fetched the nine public files per main project at [7e939fc](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs) and per ancillary project at [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs). All 63 matched the original exports and Git tree blob IDs, the four main directory IDs unchanged at the latter revision. I checked the seven input hashes each against `SHA256SUMS` and `receipts.json`, including `src/Statements.lean`, and compared the read-only project locks, exact stored roots and successful verification pairs to those bytes. All seven intact and verified, with the reported submission IDs, accepted plain/paranoid records, exit zero and matching raw statement/solution SHA-256, modes and times. Full main pairs match lines 608–612; prefixes and root locations follow.

| Project | Challenge / Main line | SHA-256 prefixes: Challenge / Main | Proved → plain / paranoid |
|---|---|---|---|
| [anec-m2gh-wedge](../proofs/anec-m2gh-wedge/) | 270 / 2451 | 2387a736db02 / 4e6f1ddd360e | 198 → 164 / 184 |
| [anec-corner-nec-gh](../proofs/anec-corner-nec-gh/) | 269 / 3918 | 14219635c5a5 / 9a5b4b525536 | 200 → 166 / 185 |
| [anec-m2gh-wec-gap](../proofs/anec-m2gh-wec-gap/) | 272 / 2078 | ce41afa25f19 / ca9d8488a2b1 | 201 → 170 / 171 |
| [anec-m2gh-dswave](../proofs/anec-m2gh-dswave/) | 273 / 4446 | 085230d891ef / cf13a5464fc9 | 207 → 176 / 186 |
| [anec-corner-plane](../proofs/anec-corner-plane/) | 22 / `corner_plane` | c717e3d1bd9f / de462ccf8081 | 269 → 234 / 248 |
| [anec-corner-sym](../proofs/anec-corner-sym/) | 17 / `corner_sym` | 8494967d9f35 / b54369e34292 | 287 → 250 / 257 |
| [anec-corner-interface](../proofs/anec-corner-interface/) | 58 / `corner_interface` | 1e60b94cd01c / c19098185750 | 296 → 266 / 267 |

- All four chart specifications agree through line 221. Lines 19–64 fix curvature signs and (1); 103–134 demand affine equations on all reals, nonzero null tangent and exclusion of a.e. future timelike, absolutely continuous connections. Lines 158–191 include Lorentz congruence, inverse time component, stress regularity/conservation, all 16 field equations and **total** integrability before ANEC. Lines 199–221 require an all-null residual and a single smooth positive conformal pullback, not surjectivity. WEC files 225–237 use all causal vectors, 247–265 both bounded-time endpoints; corner 242–260 gives endpoints. Its unused `A_small` definition is not a premise. No root asserts either diagnostic cutoff, a matter realization, all-geodesic completeness, DEC or the subtracted averages.
- Wedge `Main` 1149, 1387, 1724–25, 1828, 2050, 2265, 2352–2459: `SclM_eq` uses slice entry `-pO (-α) (-β)`, hence **density** `pO`. Corner/shifted `fb` 1592/1615, `hp_ach` 2076/2126, `φW` 2357/2407, `cauchyTime_W` 2848/2898, `ΓW_anec` 3352/3402 are the bump, bound, lens map, endpoint and axis arguments. Corner 3536–3544, 3714–3720, 3771, 3833, 3879, 3918ff give (10)–(11) and NEC only. Shifted 3576, 3615–3618, 3852–61, 4249–51, 4285, 4317, 4404, 4446ff: `LD` multiplies $\eta$ so equals $-\rho_D/Z_D$. The conjunction of WEC and NEC negations uses the **same** witness and includes equality. Wedge and G3 state WEC negations only; NEC by inclusion. G3 `Main` 1878, 2049, 2078–2093 has the two scales of §5 and first endpoint numerator $4\beta(-7\alpha+3\beta)$; $\beta=0$ is allowed, $\beta=-\alpha$ excluded. The ancillary statements concern algebra, one-dimensional endpoint/trapping implications and a cubic obstruction with bounded fourth-order remainder plus conditional umbilicity. A flat join need not have a leading finite order. No general corner WEC conclusion follows.
- All compare `Challenge` to `Main` for the single registered target, nanoda enabled, only `Classical.choice`, `Quot.sound` and `propext` allowed. Records list nanoda and lean-default, paranoid also leanchecker-paranoid, lean4lean, con-leche and con-ron. Lean `v4.35.0`, Mathlib `inputRev` `v4.35.0`, resolved/Lake/export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. Manifest project names differ, package arrays match exactly: plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63` (Git revision prefixes).
- Main creation, proved submission and plain finishes each run wedge → corner → G3 → shifted; paranoid finishes G3 → wedge → corner → shifted. Public path histories show [joint backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) then [receipt-only update](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs) for the three non-Friedmann directories. I compared those trees; G3 unchanged. Pre-backfill drafts, discussions, authorship, detailed attempts and historical builds are internal-only where recorded, otherwise unavailable, not publicly replayable.
- Additional **comparison** audit at ac59461: cross-checked all 86 exported blobs of the following nine projects by Git ID, input hashes, receipt pairs, pins and policy; opened the relevant Challenge clauses. `anec-wgh-full` 271–272 (139/140), `anec-frw-rigidity-kernels` 38–61 (150/152), `anec-wedge-bag` 270–279 (188/190) also matched intact read-only project status and accepted hashes. `anec-small-curvature` 291–305 (79/91), `anec-effective-coupling` 244–254, 273–285 (57/58/60), `anec-m2-gh-6` 49–64 (146/148), `anec-effective-coupling-wide` 274–278 (120/121), `anec-m2gh-u3-all` 279–282 (141/142), `anec-m2-iff` 253–257 (67/71) were export comparisons, not new proof audits.

**R20v6M1 — release hold, §6.** Public inputs and [local records](../proofs/README.md) are available; they are not a clean independent replay or signed historical provenance. Reconcile actual dependency contents and checker versions with the [manifest warning](../proofs.md), preserve ordered statement revisions where recoverable and the gaps where not, and require two independent same-digest reports plus a **human QFT-on-curved-spacetime specialist** before submission. **R20v6M2 — scope guard, §4.4 and journal.** No mathematical correction required. Do not cite the two-simple-zero result, field-root count or stronger floor as v6/root claims. Any incorporation must keep the changing-$s$ restriction, fixed scalar prescription and checked moment bounds, and needs review on the resulting digest.

## 8. Independent runnable calculations

I ran the following self-contained JavaScript blocks in isolated Bun eval (Bun 1.4.5). Reproduce with `bun -e '<block>'` using shell-safe quoting, or paste each block verbatim into a separate Bun REPL session (for a shell, use `bun - <<'JS'`, then the block, then `JS` on its own line). No imported source, external data, or proof engine. Outputs below are what I obtained, not outputs copied from the journal.

### Curvature to residual and subtraction

Use $mI+pP+nN$ with one rank-one projector $P$ and a commuting annihilated nilpotent $N$, as specified in the code. The square has coefficients $m^2,2mp+p^2,2mn$. In the throat $P$ is normal; in (8) take the flat-raised transverse square ($d\xi$ or $\ell$) and the flat-raised $ds^2$. Thus in the corner $m=UB_0''-3B_0'^2$, projector and nilpotent coefficients $2UB_0'',2Uh''$; for the shift they are $3b_D-2Z_D,2Z_D,2Z_Dt_Dh''$. The shift Hessian in this basis has entries $12Z_D(Z_D-b_D),Z_D(36b_D-48Z_D),-12Z_D^2t_Dh''$. This is a check from connection-derived curvature data (§§3–4), not a claim of a new metric proof by computer.

Set $\mu=1$ in the throat, $k_{\rm sc}=Z^2$ the curvature scale called `k` in the function. The two Hessian entries use the differentiated scalar in §4. The outputs are $32\widehat p_0,32N_{\rm th},32(\widehat E-\widehat p)_{r=1}$, ascending in $w$, with the $S$ coefficient after the separator. After removing $S$, degree at most three in $w$ and one in $S$ follows by inspection; $S=1,2$ and $Z=1,2,3,4$ are **formal interpolation nodes**, not physical samples. The interpolation factor 48 clears the dyadic and Lagrange denominators. All intermediate integer and dyadic operations are exact here (small integers below $2^{53}$, divisions after cancellation). For the corner the degree bounds in $B_0',UB_0'',\beta$ are $4,2,1$; $Uh''$ enters homogeneously in the nilpotent part only. For the shift use $b_D=1$ by units, degree at most two in $Z_D$ and one in $4\alpha$ after calibration; $t_Dh''$ likewise linear only in the nilpotent. No positivity is assumed at algebraic nodes.

~~~js
// Matrices m I + p P + n N in a basis with P^2=P, tr P=1, PN=NP=N^2=0, tr N=0.
// Inputs are k*M and k^2*J. Outputs are 12k^2 G, 2k^2 H1 and 12k^2 H3.
function pieces([m,p,n],[a,b,c],k=1){
  const R=4*m+p,T=4*a+b, sq=[m*m,2*m*p+p*p,2*m*n], tr=4*m*m+sq[1];
  return [m,p,n].map((x,i)=>{
    const e=+(i===0);
    return [k*(12*x-6*R*e),4*([a,b,c][i]-e*T)+e*R*R-4*R*x,
            12*sq[i]-8*R*x+e*(3*R*R-6*tr)];
  });
}
const check=x=>{if(!x) throw Error('identity')};
function neck(Z,S,r){
  const g=Z*(1-Z),j=Z-2-2*g, q=6-2*Z-2*Z*(Z-2);
  const Jx=6*S*((3*S-2)*Z*j+(1-S)*q), Js=6*S*(1-S)*j;
  const m=S*(2-Z),p=-3*Z*S-m;
  const [d,l]=pieces([m,p,0],[Js,Jx-Js,0],Z*Z).map(([G,H,C])=>(G-8*H+8*r*C)/(3*S));
  return [d+l,l,-2*d-l]; // scaled pressure, null difference, density minus pressure
}
function coeff(f){ // interpolate in w at Z=1,2,3,4
  let c=[0,0,0,0];
  for(let i=1;i<=4;i++){
    let a=[1],d=1;
    for(let j=1;j<=4;j++) if(i!==j){let t=[0,...a];a.forEach((x,k)=>t[k]-=(j-1.5)*x);a=t;d*=i-j;}
    a.forEach((x,k)=>c[k]+=48*x*f(i)/d);
  }
  return c.map(x=>{check(x%48===0);return x/48});
}
for(const [r,j] of [[0,0],[0,1],[1,2]]){
  const a=Z=>neck(Z,1,r)[j], b=Z=>neck(Z,2,r)[j];
  console.log(coeff(Z=>2*a(Z)-b(Z)).join(' '),'|',coeff(Z=>b(Z)-a(Z)).join(' '));
}
for(let y=0;y<=4;y++)for(let d=0;d<=2;d++)for(let B=0;B<=1;B++){
  // y=B0', d=U B0'', U h''=1 (only N depends on it, linearly)
  let [m,p,n]=pieces([d-3*y*y,2*d,2],[0,0,0]).map(([G,H,C])=>G+B*C);
  check(m+p===36*(y*y+B*y**4)&&p===24*(1+2*B*y*y)*d&&n===24*(1+2*B*y*y-2*B*d));
}
for(let A=0;A<=1;A++)for(let Z=1;Z<=3;Z++){
  // b_D=1, A=4 alpha, B=4 beta, tanh(chi) h''=1 formally, only in N
  const B=2-2*A,D=B-3*A;
  const t=pieces([3-2*Z,2*Z,2*Z],[12*Z*(Z-1),Z*(36-48*Z),-12*Z*Z]);
  const [m,p,n]=t.map(([G,H,C])=>4*G+A*H+B*C);
  check(!n&&p===12*Z*(4*D*Z+12*A)&&m===-12*(D*Z*Z-6*A*Z+3*(4*A+B))&&t[2][1]===-96*Z);
}
console.log('corner, shifted: OK');
~~~

~~~text
165 924 372 0 | -72 -672 -288 0
-77 1586 1236 248 | 96 -1824 -1664 -384
-407 -262 492 248 | 368 -352 -1088 -384
corner, shifted: OK
~~~

### Off-center DEC enclosure

Integer arithmetic, using the previous difference and its derivative. At each endpoint use the degree-20 lower sum and the upper remainder allowance in v6: $(1.46/21)/(1-1.46/22)<16/210$. The derivative factor $C_*$ is positive here; $P_*,Q_*$ are negative, respectively increasing and decreasing. The first two rows truncate signed derivative numerators towards zero in trillionths; the final row encloses the threshold outward, same units.

~~~js
const L=7294867957n,H=7294867958n,K=10n**10n,W=10n**12n;
function poly(a,x){let m=0n;for(let i=0;i<a.length;i++)m+=BigInt(a[i])*x**BigInt(i)*K**BigInt(4-i);return m;}
const p=x=>poly([-407,-262,492,248],x),q=x=>poly([368,-352,-1088,-384],x),
      c=x=>poly([-669,-354,1696,1976,496],x),d=x=>poly([720,2176,2240,768],x);
let f=1n;for(let i=2n;i<=20n;i++)f*=i;
const den=210n*f*K**20n;
function exp20(x,up){let h=f,s=0n;for(let i=0n;i<=20n;i++){
  if(i)h/=i;
  s+=h*(2n*x)**i*K**(20n-i);
}return 210n*s+(up?16n*(2n*x)**20n:0n);}
for(let x of [L,H])console.log([false,true].map(flag=>(c(x)*exp20(x,flag)-d(x)*den)*W/(den*K**4n)).join(' '));
const bound=(x,y,up)=>W+W*(-exp20(x,up)*p(y)-den*q(x))/(den*128n*(K+y)*K**3n);
console.log(String(bound(L,H,false)),String(bound(H,L,true)+1n));
~~~

~~~text
-83599 -83599
2609251 2609251
8450481829344 8450481833516
~~~

### A07l.9–10a: different integration and independent error certificate

Instead of bounding the journal's cells, integrate six **raw** half-pulse moments of $h'^2$ times $1,h,e^{2h},e^{-2h},e^{4h},e^{-4h}$ by uniform composite Simpson. By symmetry their normalized ratios equal full-pulse expectations. Write $A_\pm=\langle e^{\pm2h}\rangle$, $F_\pm=\langle e^{\pm4h}\rangle$, $D_0=\sqrt{A_+A_-}$, $F_l=F_+ A_-/A_+$ and $F_r=F_- A_+/A_-$. Exponential addition and centering give
$$
e^{4c_h}=A_-/A_+,\quad 2B_h=D_0-1,\quad 16C_h=F_l+F_r-8D_0+6,\quad 16D_h=F_l-F_r.
$$

**Analytic quadrature error.** At real $0\le s<1$ put $q=(1-s^2)^{-1}$. On the complex circle of radius $1/(8q)$ around $s$, $1-z^2$ differs from $1/q$ by at most $(1/4+1/64)/q<1/(3q)$. The reciprocal disk therefore has real part at least $3q/4$ and modulus at most $3q/2$ (invert the circle, or minimize $\Re(1/(1+u))$ for $|u|\le1/3$). Thus $|h(z)|<1/2$, each multiplier has modulus below 8, and $|h'(z)|^2\le26 q^4 e^{-3q/2}$ since $|z|\le9/8$. Cauchy's estimate gives the fourth derivative of each weighted integrand bounded by
$$
24\cdot26\cdot8\cdot8^4\max_{q\ge1} q^8 e^{-3q/2}<24\cdot26\cdot8\cdot8^4\cdot2^8=5234491392,
$$
using $16/(3e)<2$. Smooth flatness handles $s=1$. For 16384 subintervals Simpson error is at most this number divided by $180\cdot16384^4$, below $4.04\cdot10^{-10}$.

**Arithmetic error.** The endpoints vanish. At mesh points $q>40$ dropping the term costs at most $8\cdot4\cdot40^4 e^{-80}<2\cdot10^{-27}$, since $q^4e^{-2q}$ is decreasing. Else compute $e^{-q/64}$ and square six times, then exponentiate $\pm2h$ and square. Taylor arguments have magnitude below one. Order 36 truncation is bounded by $3/37!$; the fixed-point Horner divisions each lose at most $1/P$, attenuated through preceding divisions by reciprocal factorials, so together below $3/P$. The initial rounded argument adds at most $3/P$. Six squarings, each amplifying by less than three plus one rounding unit, leave $h$ accurate to $10^{-27}$ with $P=10^{32}$. The other exponential factors and their squares then have absolute errors below $10^{-24}$. Since $4s^2q^4\le4\cdot40^4$, even $10^{-15}$ safely covers all weighted arithmetic error; Simpson weights are positive and sum to one after normalization. The first output row is the floor of each computed raw integral times $10^{10}$. Subtract 5 and add 6 to enclose the true integrals. The remaining operations use outward integer bounds and integer square roots.

~~~js
const n=16384n, P=10n**32n;
function ex(x) {
  let z=P;
  for (let k=36n;k>0n;k--) z=P+x*z/(P*k);
  return z;
}
const M=[0n,0n,0n,0n,0n,0n];
for(let i=0n;i<n;i++){
  const d=n*n-i*i;
  if(40n*d<n*n) continue;
  let h=ex(-(P*n*n/(64n*d)));
  for(let j=0;j<6;j++) h=h*h/P;
  const w=4n*i*i*n**6n*h*h/(d**4n*P);
  const a=ex(2n*h),b=ex(-2n*h);
  const fac=i%2n?4n:2n;
  [P,h,a,b,a*a/P,b*b/P].forEach((x,j)=>M[j]+=fac*(w*x/P));
}
const R=10n**10n, v=M.map(y=>y*R/(3n*n*P));
console.log(v.join(' '));
const lo=v.map(y=>(y-5n)*R/(v[0]+6n)),hi=v.map(y=>(y+6n)*R/(v[0]-5n)+1n);
function rt(z){let a=0n,b=2n*R;while(b-a>1n){let m=(a+b)/2n;if(m*m<=z)a=m;else b=m;}return a;}
const l=rt(lo[2]*lo[3]),u=rt(hi[2]*hi[3])+1n;
const fl=lo[4]*lo[3]/hi[2],fu=hi[4]*hi[3]/lo[2]+1n;
const gl=lo[5]*lo[2]/hi[3],gu=hi[5]*hi[2]/lo[3]+1n;
console.log([lo[1],hi[1],lo[3]*R/hi[2],hi[3]*R/lo[2]+1n].join(' '));
console.log([l-R,u-R,fl+gl-8n*u+6n*R,fu+gu-8n*l+6n*R,fl-gu,fu-gl].join(' '));
~~~

~~~text
2047935303 320208054 2846069551 1521843567 4089897801 1165383881
1563565253 1563565316 5347176248 5347176367
162288637 162288750 22570122 22571740 36634303 36635017
~~~

Divide rows two and three by $10^{10}$; successive pairs enclose $\langle h\rangle,e^{4c_h}$ and $2B_h,16C_h,16D_h$. Thus $\langle h\rangle e<0.43$, $e^{-0.628}<e^{4c_h}<e^{-0.624}$ (alternating Taylor bounds through degrees seven and eight suffice), $0.008<B_h<0.00823$, $C_h<0.000144$, $|D_h|<0.000246$. These certify the margins used in §5 independently of the journal's numerical diagnostics. They do not certify an extremum from a grid, the physical validity of a prescription, or an additional formal theorem.
