<!-- review: physics 2a686e0c53abd4844a1f0ce23f98cbd9790bb5727d969aeead8ea2e49d36a706 -->
# R16 · A07d/A07j · independent physics report 15

**Object:** [v8](closed-frw-rigidity.md), 103861 bytes, SHA-256 `2a686e0c53abd4844a1f0ce23f98cbd9790bb5727d969aeead8ea2e49d36a706`. **Role:** physical relevance, RoundPhysicsVIII, OpenAI GPT-6.3 Astra. **Agent verdict: retain the scoped analytical result; revise §4.2 step 5; HOLD external submission.** This is neither peer review nor human sign-off. Independent human review by a QFT-on-curved-spacetime specialist is required before submission.

**Abstract.** I find no counterexample to the two-end scalar implication or its smooth closed-FRW use with the *prescribed* local law and no extra radiation. It is not uniqueness at given cosmological source, a construction of quantum matter, or a ban on negative total averages. At $h\ell_P=10^{-3}$ the tuned scalar with a positive constant source gives a concrete low-curvature cosine: $R G_N=1.2\,10^{-5}$, $A\simeq1.061\,10^{-8}$, both rates zero, $F=1+2e$. The positive-increment upper branch instead has $R_{\max}G_N>13500$, $A>3$, $D_1>0.327$, $D_2>4$ already on $\sqrt\beta$, and negative $F$. The small negative-transfer geometries pass all three metric scale tests but lack the required negative excitation. Even a bounded two-field Hessian there can hide a canonical quartic of order $10^{10}$. The physical Maxwell vacuum and its relative energy test are much better supported than an absolute Lorentzian observable. The proposed auxiliary obstruction needs positive **type**, not merely the published real diagonal inequality.

## 1. Record and conventions

Baseline [v7 public revision history](closed-frw-rigidity.md#7-formal-evidence-chronology-and-limits) and original read-only copy `fee2c88a4eadf1de3c41ebd9203ee40150d4f49ae255729a3a26ab3951b806bf`; [12](closed-frw-rigidity.review12.md) `43b52b23f31d3c041018c64c48fb5f3aca9062677a60759eb00e70c55d3134a7`, [13](closed-frw-rigidity.review13.md) `268a78f9fe679edc71b5d7b7b5c634d78da8443c87c34fcb0ba47f8b81263c3d`. Evidence revisions below are SHA-256 prefixes: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, Dec 30 [16](../../logs/20261230T160002Z.md) `bf52a33ae664`, [17](../../logs/20261230T170002Z.md) `f6b748533303`, [18](../../logs/20261230T180002Z.md) `6559ec37ae6a`, [19](../../logs/20261230T190002Z.md) `b69a85403894`, Dec 31 [07](../../logs/20261231T070003Z.md) `7cda394fda16`. [R10 v9](anomaly-classification.md) `dcdfcf3be5ab371c072e32fc397e39e42423010f25339320ef8c042505ea1dee`, its [15](anomaly-classification.review15.md) `32504123b3649904` and [16](anomaly-classification.review16.md) `8c807b5ea9201c06` are comparison evidence, not votes on this digest. Numbered references [1]–[30] below use [v8 §6's editions and links](closed-frw-rigidity.md#6-primary-comparisons); additional primary texts [31]–[33] are linked at use. Locations are PDF pages unless journal pagination is specified.

| Symbol | Meaning here |
|---|---|
| $t,\eta,a,v,h$ | Cosmic time, conformal time, round radius, $1/a$, cosine inverse radius parameter; dot and prime mean $t$ and $\eta$ differentiation respectively |
| $u,z,j,H,\mathcal H$ | $v',v'',v'''$, $\dot a/a$, $a'/a$ |
| $X,Y,U,R$ | $H^2+v^2,\dot H-v^2,Y+2X,6U$ |
| $G,G_N,\ell_P,J$ | Einstein tensor, Newton constant, $\sqrt{G_N}$, future null normalization $a\,dt/d\lambda$ |
| $T^Q,D,T^Q_K,D_K$ | Prescribed model, residual $G-T^Q$, model with $K/a^4$ radiation, residual after that change |
| $\rho,P,N,N_K$ | Comoving density, pressure, residual null sum before and after transfer respectively |
| $\alpha,\beta,\kappa,b,C,\chi$ | Box and Euler length-squared coefficients, Lorentzian source $R^2$ action coefficient, $-\alpha,4\alpha+2\beta,\beta/b$ (ratio only for $b>0$) |
| $f,F,A,D_i(L)$ | $1-2\alpha U$, $f-2\beta X$, §3 curvature amplitude, $L^i\|\partial_t^iY\|_\infty/\|Y\|_\infty$ with zero assigned for identically zero $Y$ |
| $r,W,\Xi,B,B_s,Q_s$ | $v\dot U$, $u+v\tan\eta$, §1 quadratic, original and shifted primitives, shifted cost coefficient |
| $e,y,\Lambda$ | $G_N h^2/(360\pi),\beta h^2$, constant source density in absorbed units |
| $\varepsilon,\xi,\zeta,m,m_1,d,L_c$ | §4.1 deformation, $\cos^2\eta,\sin\eta,1+\varepsilon\xi^2,1+\varepsilon$, slack $d_c^{\rm sl}$, threshold divided difference |
| $\phi_i,V_i,\Phi_i,\mathcal V_i$ | Absorbed canonical fields and potentials, ordinary fields $\phi_i/\sqrt{8\pi G_N}$ and potentials $V_i/(8\pi G_N)$ as functions of those fields |
| $m_{\rm occ},c_\omega,\sigma$ | Mean per occupied oscillator, §4.3 radiation parameter, $1+\mathcal H^2$ |

Signature $-+++$, $\hbar=c_{\rm light}=1$; absorb $8\pi G_N$ into densities, not into occupation numbers. Then $[\rho]=L^{-2}$, $[K]=L^2$. These are residuals unless a source satisfying both components and its own equations is exhibited.

## 2. New findings and the Maxwell decision

**R16v8P1 · substantive qualification, §4.2 step 5, [29], A01m.9/R10v9E2/R16v7E5.** The compact-test calculation is good for the following *explicitly strengthened* package: $\mathcal W_0$ Hermitian of positive type on the complexification, i.e. $\sum\bar c_i c_j\mathcal W_0(g_i,g_j)\ge0$ for every finite list of real tests and complex coefficients, full scalar CCR, vector bisolution and the stated mixed relation. But [29, pp. 5–6 §2, p. 24 Appendix B](https://arxiv.org/pdf/1307.1632v6#page=24) defines real-valued test forms, bilinear bidistributions and prints $\omega^0(g,g)\ge0$. That line on real tests **alone** does not imply the Cauchy–Schwarz inequality used here. For example the Hermitian matrix with rows $(0,i/2),(-i/2,1)$ has nonnegative real quadratic form, the required magnitude of antisymmetric part, and determinant $-1/4$. This is a logical countertest, not a proposed complete field state. Their p. 25 Hilbert inner-product construction does have the stronger feature; B.1 assumes infinite volume. Change “extending that list unchanged” to “requiring scalar positive type as in the Hilbert construction, also on the compact slice.” Do not attribute a failure of their theorem to them.

Indeed for a smooth step $\theta$ on the strip, $d\theta$ and $g_*=\delta d\theta$ are compact; $dg_*=\mathsf P_1d\theta$, so the mixed relation kills the diagonal of $g_*$. The retarded and advanced solutions differ by the constant one. Pairing with any real unit-integral test gives $|\mathrm{Im}\,\mathcal W_0(g_*,\cdot)|=1/2$ under Hermiticity, hence diagonal product at least $1/4$ under positive type. Neither integration by parts on the noncompact step nor deleting the zero harmonic is allowed. The obstruction is insensitive to an overall Ward sign.

There is a **second convention trap** in importing this package. With [29, pp. 5–6]'s formal adjoint, $\mathsf P=d\delta+\delta d$, common retarded-minus-advanced operators $E_p$ and first-slot pairing, uniqueness gives $\delta E_1=E_0\delta$, whence $(E_1 l,dq)=(E_0\delta l,q)$, **plus**, whereas p. 25 prints a minus in the corresponding Green relation. Reversing both support conventions does not reverse the relative sign. With Hermitian kernels the two printed equal-sign CCR and negative mixed relation would require the opposite by taking imaginary parts. Specify any relative redefinition before using the whole auxiliary dictionary. The compact diagonal argument needs no such identification. [30, (3.23), Prop. 3.4 (3.27)–(3.28)](https://arxiv.org/pdf/1407.8079v4#page=18) only supplies the relevant restricted positivity, not this scalar norm. [31, Hollands v4, pp. 78–80 (300)–(313), Thm 4](https://arxiv.org/pdf/0705.3340v4#page=79) uses a local domain of dependence and boundary conditions excluding scalar zero modes in the proof; on a whole closed sphere the constant survives. That construction does not supply the missing global package. No no-go for indefinite auxiliaries or for the physical algebra follows.

**R16v8P2 · keep R16v7P1 open for absolute stress; accept the conditional transport, symmetry and difference results.** I obtain the following separation on independent reading:

1. [23, pp. 3, 6–8 (6)–(7), (22)–(24), (29)–(31), M1–4, (36), (38), remark (d)](https://arxiv.org/pdf/gr-qc/0303106v1#page=7) uses $+---$, negative de Rham operator, the second-slot propagator in the pairing and the $-i$ commutator. Track support, signature, pairing and operator together, not the verbal order of advanced/retarded in [27, pp. 3–4 (2.1)–(2.4), pp. 11–12 Def. 3.9, Prop. 3.10](https://arxiv.org/pdf/1106.5575v4#page=11). For the same potential the one-form pairing scales by $a^2$; transport to the cylinder uses $a^2$ times the compact co-closed test, extended by zero. Pair with exact forms to check co-closure. The field equation involves arbitrary one-form arguments, not just transverse arguments. Conformal invariance of the sourced strength equation in four dimensions and zero past/future data identify the corresponding strengths. Closed differences of potentials are exact here. The spatial $H^1,H^2$ vanish; a compact closed dual three-form has a time-integrated primitive whose late closed spatial two-form tail is exact. Subtract the derivative of a step times its primitive. This covers the compact test sector, not just one harmonic.
2. [23, Thm IV.1 (44)–(45), (53)–(54), (67)–(69), App. A Thm A.1 (A2), pp. 10–12, 22–23](https://arxiv.org/pdf/gr-qc/0303106v1#page=12) gives the transverse vacuum with $1/(2\omega)$, not an unrestricted massless potential commutator. The common early ultrastatic collar and a later target collar permit propagation on the interpolating metric and again on the target. Simply pulling back the wave front set of a differentiated strength would not prove that potential statement. No positive unconstrained scalar kernel is needed.
3. [23, (103), (116)–(122), pp. 18–20](https://arxiv.org/pdf/gr-qc/0303106v1#page=20) gives $n\ge2$, multiplicity $2(n^2-1)$, for the two transverse towers. On the **whole** time cylinder differentiation to strengths preserves the two opposite frequency signs. For a sphere coordinate $u_i^{\rm sph}$, its Hessian is $-u_i^{\rm sph}\gamma$; the boost with time coefficient $\cos\eta\,u_i^{\rm sph}$ and spatial coefficient $\sin\eta\,\mathrm{grad}\,u_i^{\rm sph}$ is conformal, complete, and preserves the full de Sitter strip. Acting in both variables shifts each time frequency at most one. The derivative of the antisymmetric kernel vanishes by physical commutator covariance; the resulting symmetric distribution has disjoint Fourier support from its transpose, so vanishes. Rotations and boosts suffice for connected de Sitter invariance. A Fourier argument on a cut alone would not suffice. Lorentz isotropy and $E_4=24h^4$ now fix $-3\beta h^4g$ **if** this is the trace of the same covariant observable. Locality on coincident state germs, isotropy, conservation and the same trace then propagate the reference constant through an interpolating scale factor by $\partial_t(a^4\Delta\rho)=0$, including turns. A law chosen separately for each history need not pass this splice test.
4. [28, p. 10 (86),(88); pp. 14–16 (115)–(121),(125)–(130),(132c)–(133)](https://arxiv.org/pdf/1512.06326v3#page=16) concerns the separated Maxwell contribution, not the whole Stueckelberg limit. In (130) the conformally flat reduction gives $(4\pi)^2\mathrm{tr}\,T_{\rm phys}=-\Box R/10-31E_4/180$; (132c) varies the **lower** metric. Matching the trace and available finite tensor does not show that the subtraction descends to these states, that its Ward cancellations apply, or that it has the required absolute normalization. [23, (71)–(78)] is a normal-ordered difference calculation. These are exactly the missing premises of the absolute application, not a reason to discard the physical vacuum.
5. For smooth differences on compact Cauchy sections, repeated elliptic integration by parts justifies summing the differences of mode energies. Two time smears dual to sine and cosine on any open subinterval recover each canonical oscillator pair; a global positive-frequency state for the comparison, stationarity or a common Fock density matrix is unnecessary. Positivity of each $\langle b_\nu^\dagger b_\nu\rangle$ then proves (9). Equality kills every finite-mode annihilator on the state vector by its squared norm, hence fixes all finite-mode polynomial moments by commuting annihilators rightward. This last observation does not fix a subtraction constant. Section 7 below checks the **local** pressure as well as integrated energy. Six $n=2$ modes at $m_{\rm occ}=1/192$ give $\Delta K=90G_N/(360\pi)>0$, not a vector with negative radiation.

**R16v8P3 · prior art and adverse convention to acknowledge.** [32, Faci–Huguet–Queva–Renaud v2, pp. 8–10 (47)–(50), (55), (61)–(66)](https://arxiv.org/pdf/0910.1279v2#page=10) already obtain an invariant Maxwell potential two-point function using a conformal Gupta–Bleuler construction and a subsidiary physical condition. Do not claim first de Sitter invariance. The specific identification via cylinder frequency support on the physical strength algebra is a different argument; equivalence of the potentials or of renormalized observables is not established by symmetry. Conversely [33, Zhang–Ye v2, (1), (19), (137)–(139), (148)–(153)](https://arxiv.org/pdf/2208.08057v2#page=18) obtain **zero** in a flat de Sitter chart with zeroth-order transverse and second-order gauge-fixing adiabatic subtraction. This is not the round calculation or the assumed anomaly. Since $\Box R=H^{(1)}=0$ on de Sitter, no change of the stated $R^2$ finite term alone changes a nonzero Euler trace into zero. Neither cite the two prescriptions interchangeably nor infer from [33] an inconsistency of the conditional proof. The physical identification remains for specialist review.

## 3. What the coefficients and examples actually buy

From $R_{0i0j}=-(\dot H+H^2)\delta_{ij}$ and $R_{ijkl}=X(\delta_{ik}\delta_{jl}-\delta_{il}\delta_{jk})$ in an orthonormal frame, mixed Ricci entries are $3(X+Y),3X+Y$. The mixed scalar Hessian has entries $-\ddot R,-H\dot R$. Thus $H^{(1)}_{tt}=18YU-6H\dot R$, $H^{(3)}_{tt}=-3X^2$. With $D=G+\alpha H^{(1)}/6+\beta H^{(3)}$ I find

$$\rho_D=3X(1-\beta X)+\alpha(3YU-6H\dot U),\qquad N=-2FY+2\alpha(\ddot U-H\dot U).$$

Indeed $H=-u$, $Y=-v(z+v)$, $\dot X=2HY$, $r'=\ddot U-H\dot U$. Differentiation gives $\dot\rho_D=-3HN$ without dividing by $H$. The model trace is $\alpha\Box R-\beta E_4/2$. Trace plus conservation allows $K/a^4$ with pressure one third, shifting $N$ by $-4Kv^4/3$. Changing $s$ in (6) does **not** do that.

In units $G_N/(360\pi)$ I recover $(\alpha,\beta)$ per real conformal scalar, Majorana, Dirac, vector as $(1,1),(3,11/2),(6,11),(-18,62)$ before finite shifts. Each coefficient length in Planck units is the square root of the absolute shifted count divided by $360\pi$ under the root. Varying $\kappa\int\sqrt{-g}R^2$ with the inverse metric gives $-\kappa H^{(1)}$ times the volume element, hence a source $+2\kappa H^{(1)}$ and $\Delta\alpha=-96\pi G_N\kappa$. Emulating $+12$ instead of $-18$ requires **negative** $\kappa=-n_v/(1152\pi^2)$ from that starting convention; positive $n_v/(1152\pi^2)$ compensates the switch. A bare $+12$ vector loses $\alpha\le0$ admission, not its de Sitter derivative-tensor cancellation. At unit radius the corresponding static model density coefficients $3(\alpha+\beta)$ are 132 and 222 count units. Their difference is not evidence of an excitation. No nonempty list gives $\beta=0$, even after this shift. For an unshifted list with $b>0$, $\chi\ge31/9>17/6$; the WEC-only range does not cover it.

**Cosines.** $G,T^Q,D$ are vacuum tensors of densities $3h^2,3\beta h^4,3h^2(1-y)$. For any vacuum density $d_0$ plus signed radiation density $w$, NEC is $w\ge0$; also require $d_0+w\ge0$ for WEC, $d_0+w/3\ge0$ for DEC, $w\ge d_0$ for SEC, each in addition to NEC. This gives the signs even for negative coefficients or zero tensors. In particular $K>0$ destroys residual NEC on the same cosine; the positive Maxwell example fails model SEC even at the center, and for any finite positive $K$ and $\beta>0$ the tails fail it regardless of the center. For $\alpha=\beta=0$, $K=-12/h^2$, residual SEC holds where $\cos^4\eta\ge1/4$, not near the poles. The $K$ term is not a free reference-vacuum choice.

Here $A=h^2\max(12|\alpha|,3|\beta|)$, $F=1-Ch^2$, $f=1-4\alpha h^2$, and both rates vanish at all lengths. Unshifted strict (2) implies $F>1/2$; strict shifted (6) need not. At $b/\beta=9/31,y=3/5$ the half-shift product is $57/62$, $F=77/155$, $A=324/155$. The residual fractions for the stated unshifted lists are respectively $>21/52$ under (2), $\ge33/95$ under full-strip constant shift (attained at $y=62/95,F=43/95$ via positive interior slack), and $\ge8/11$ under the amplitude bound. At $y=1$ strict (2) requires $b/\beta>3/8$ and the full shift requires $\ge6/17$; neither is an unshifted-list solution. Fixed $\beta\Lambda=297/400$ gives two admitted vector roots $y=.45,.55$, $F=193/310,167/310$, $A=243/155,297/155$ and $RG_N\simeq98.50/n_v,120.39/n_v$. Many species can lower Planck curvature without repairing amplitude. For one vector at $h\ell_P=.001$, $Ch^2=52e$, $A=216e\simeq1.91\,10^{-7}$, $F\simeq0.999999954$, $f=1+72e$, $2\beta X=124e$; at $.01$ multiply all deviations by 100. This tests constant coefficients, not existence or stability of a Maxwell solution.

**Scalar.** [18, pp. 14–16 (64)–(67),(69a),(79); p. 19 Prop. 3.1 (91)–(96); pp. 21–22 (111)–(121)](https://arxiv.org/pdf/2612.37425v1#page=19) specifies regular homogeneous isotropic states on the closed background, a massless conformally coupled scalar and $I=-H^{(1)}$ in the present convention. Its box coefficient gives $\alpha=8\pi G_N[6\alpha_{\rm KM}+1/(2880\pi^2)]$, $\kappa=-\alpha_{\rm KM}/2$, $K=8\pi G_N C_\omega$. (119) is zero **increment**, not zero static energy. The static conformal Hamiltonian difference has per-mode energy $(n+1)\langle b^\dagger b\rangle$; the improvement Laplacian integrates to zero, volume $2\pi^2$ at radius one. Smooth difference and conservation justify the extension beyond diagonal thermal states for the stated stress symmetry. [19, (6), Thm 3.1 (32)–(33), (42)–(43),(48),(63),(74)–(79),(95)–(98)](https://arxiv.org/pdf/2007.14311v2#page=6) concerns symmetric static two-point functions with positive effective frequency squared; the ground term $1/(480\pi^2 a^4)$ and pressure convention must be retained. Equal mean occupation in geometric and Bernoulli mixtures gives global number variances $m_{\rm occ}(1\pm m_{\rm occ})$, not a local noise estimate. Spatial symmetry alone allows radiation; de Sitter invariance does not.

With $\kappa=1/(17280\pi^2)$, $\alpha=-\beta$, $y=e$, $K=0$, a fixed $\Lambda=3h^2(1-e)$ solves both components, giving the abstract's low-scale values and $f=1+4e$. This conditional-on-prescription application is real progress over a list of coefficients. With $\kappa=1/(34560\pi^2)$ instead, $\alpha=0$, frequency-one excitation gives $c_\omega=480m_{\rm occ}$, $K=3\beta c_\omega$. For $0<c_\omega<1$, (202)–(205) of [18] give $\beta X=\sigma^2/(\sigma^2+c_\omega)$ and $\beta(X+Y)=\sigma^2/(\sigma^2-c_\omega)$. Reflection at the minimum is regular. The two-sided height is less than $\pi$ since $d\eta/d\mathcal H=(\sigma^2-c_\omega)/[\sigma(\sigma^2+c_\omega)]$; $d\lambda/d\mathcal H=\beta(1-c_\omega/\sigma^2)/J$ gives two infinite tails. My total integral is $-4Jc_\omega\int_{\mathbb R}\sigma(\sigma^2+c_\omega)^{-2}d\mathcal H/\beta$. This is a different spacetime from [18, (4)–(5), (139)–(141), Remark 3.3, Prop. 5.1, Thm 5.2 (186)–(210)](https://arxiv.org/pdf/2612.37425v1#page=38): a stellar region with $\chi_0<\pi/2$, future half and $L_+\le\chi_0$ there; match (206) by $8\pi G_NJ$, not by doubling a whole-spacetime claim.

Here $f=1$, $\inf F=-1$ unattained, $A=3/(1-c_\omega)$, $R_{\max}G_N=4320\pi/(1-c_\omega^2)$. At $\mathcal H=\sqrt{1-c_\omega}/2$, $D_1(\sqrt\beta)\ge1024/[3125\sqrt{1-c_\omega}]$; at zero $D_2(\sqrt\beta)\ge4(1+c_\omega^2)/(1-c_\omega)^3$. The longer Planck length worsens both. The zero-increment limit has identically zero $Y$, not these relative rates. [18, p. 42] and [22, pp. 2–3, Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2) preclude using this as a controlled challenge to semiclassical achronal ANEC.

**R16v8P4 · clarify normalization and equality.** With unit spatial coordinates $J=1$ naturally uses an affine parameter of dimension area and absorbed integral of dimension inverse area. Normalizing comoving energy to one at the turn instead sets $J=a_{\rm turn}$: for the deformation below the answer is $-7\pi\varepsilon^2h/(8m_1)$, for the excited branch use $J=\sqrt{\beta(1+c_\omega)}$. Divide by $8\pi G_N$ for physical stress; rescaling the tangent changes an integral once, not twice. Also distinguish the *printed* strict $>0$ of [22, (1)] from “no negative integral.” The tuned low-scale scalar plus source above supplies more than geometric saturation alone: within that prescription it solves both components and has total integral **zero** on a complete achronal line. It does not satisfy a literal strict inequality and does not give a negative integral. Do not advertise a refutation of the intended conjecture.

## 4. Negative transfer and material scales

For $v=h\cos\eta\,m$ I get $Y=4\varepsilon h^2\xi^2m(6\xi-5)$ and $W=-4\varepsilon h\zeta\xi^2$. Integration of $-2JY$ with respect to $\eta$ cancels the linear term and leaves $-7\pi J\varepsilon^2h^2/8$. The zero-pair choice $|K|h^2=2\varepsilon^2$ changes the average sign but not the negative central residual null sum. Under $0<\varepsilon\le.001$, $h^2\max(|\alpha|,|\beta|,G_N)\le10^{-6}$ the numerator of the derivative of $P_c=M_c/m^4$ is $m(M_c)_\xi-4m_\xi M_c>5.98-.008(5.01)>0$. Thus the exact threshold is $|K|h^2=6\varepsilon P_c(1)$, not a grid minimum; at $.001$ for both $h\ell_P$ and $\varepsilon$, the vector critical $|K|/G_N\simeq5982.034522<6000$. For the specified strict examples and equality, $\rho_{D_K}>2.99h^2$, $0\le N_K<.05h^2$. The untransferred model NEC test requires $\beta\ge-2\alpha$ at the tail and $\alpha\le0$ at $5/6$, then fails at one unless both vanish. The transferred model fails at the center. No admissible state above supplies this transfer.

At strict slack invert in $\zeta$; at equality use the signed reversal $d\phi/d\xi=-m\sqrt{2\varepsilon L_c}$, not an absolute-value cusp. Conservation supplies the canonical equation by continuity through the isolated zero. These fields realize **only** $D_K$. At $h\ell_P=\varepsilon=.001$, $\alpha h^2=-\beta h^2=10^{-6}$, $d=10^{-12}$, the increasing solution has $G_NV''\simeq-5,988,114$ at the center, versus $+1.98853\,10^{-6}$ for the reversing solution at threshold, not a continuous realization. For the additional independent field $\dot\phi_2\propto a^{-2}$ gives $V_2'=-H\dot\phi_2$, $V_2''=2H^2-\dot H$, $|V_2''|<3.05h^2$. The direction rate there is $h m_1\sqrt{L_c(1)/d}\simeq2447.06/\ell_P$. For a Euclidean canonical multiplet of speed $w_*$ and tangent $n_*$, differentiation of the field equation at the center gives $n_*^T(\mathrm{Hess}\,V)n_*-|\dot n_*|^2=-\ddot w_*/w_*-3\dot H$ there. Thus a bounded Hessian forces the large turn, not necessarily a large negative eigenvalue.

**R16v8P5 · new quantitative caveat to “one scalar versus two.”** There is also a large *self-interaction* in precisely the uncoupled construction, independent of the kinematical turn argument. Put $s_2=\sqrt{8\varepsilon d}$. Then

$$\phi_2/s_2=m_1\zeta-2\varepsilon\zeta^3/3+\varepsilon\zeta^5/5,\qquad V_2/(h^2s_2^2)=\xi^2m^4/4.$$

The range has width $2s_2(1+8\varepsilon/15)$; the central and end Hessians are $-h^2m_1(1+5\varepsilon)$ and $2h^2$. Invert the first series with $x=\phi_2/(m_1s_2)$: $\zeta=x+2\varepsilon x^3/(3m_1)+O(x^5)$. The quartic in ordinary canonical units (coefficient of $\Phi_2^4/4!$) is

$$\mathcal V_2^{(4)}(0)=8\pi G_N V_2^{(4)}(0)=\frac{8\pi G_N h^2(3+58\varepsilon+95\varepsilon^2)}{4\varepsilon d\,m_1^2}\simeq1.91762\,10^{10}.$$

So even keeping all Hessian entries bounded at fixed geometry does not yield uniform weak coupling in this reconstruction. It does not rule out other models or invalidate the classical solution. The geometry itself obeys $A<1.21\,10^{-5}$, $\inf F\ge.999993$, $D_1(L)\le58hL\le.058$, $D_2(L)\le360(hL)^2\le.00036$ for **each** nonzero $L=\sqrt{|\alpha|},\sqrt{|\beta|},\ell_P$; for the vector $A<2.3\,10^{-7}$ and $F>.99999995$. This uses absolute trigonometric coefficient bounds, not fitted rates. At $h\ell_P=1$ the average-only control instead has $D_2(\ell_P)>16$, irrespective of $A=0$.

## 5. Signs, global domain and analytical limits

Entries in order **NEC/WEC/DEC/SEC** on the stated entire domain, non-strict; 0 means a failure somewhere, ? not established. An unchanged split repeats the original columns. For a perfect fluid test $\rho+P$, then $\rho$, $\rho-P$, $\rho+3P$ with the usual common NEC requirement. A non-existent state is not assigned signs by the model calculation.

| Case | $G$ | $T^Q$ | $D$ | $T^Q_K$ | $D_K$ |
|---|---|---|---|---|---|
| Only original residual NEC assumed | ???? | ???? | 1??? | ???? | ???? |
| Cosine $0<y<1$, no transfer, including low scalar and two source roots | 1110 | 1110 | 1110 | 1110 | 1110 |
| Cosine $y=1$, no transfer | 1110 | 1110 | 1111 | 1110 | 1111 |
| Same low cosine, positive excitation | 1110 | 1110 | 1110 | 1110 | 0000 |
| Full cosine zero pair, $K=-12/h^2$ | 1110 | 1111 | 1110 | 0000 | 1110 |
| Deformation examples, strict or threshold | 0000 | 0000 except 1111 at zero pair | 0000 | 0000 | 1110 |
| Average-only zero pair | 0000 | 1111 | 0000 | 0000 | 0000 |
| Upper branch $0<c_\omega<1$ | 0000 | 0000 | 1111 | 0000 | 1111 |
| Static one limit, including extension | 1111 | 1111 | 1111 | 1111 | 1111 |
| Static no bracket, including extension | 1111 | 1111 | 1110 | 1111 | 1110 |
| Polynomial cut | 0000 | 0000 | 1001 | 0000 | 1001 |
| Full polynomial extension | 0000 | 0000 | 0000 | 0000 | 0000 |

Zero radiation alone is 1111, a positive radiation increment 1111, a negative one 0000. The added canonical field alone is 1111 and the threshold field alone 1110. Unspecified absolute Maxwell expectations, uncontrolled corrections and a general matter realization are unknown, not 1111. For other signs of $y$ use the vacuum-plus-radiation criterion in §3.

**Domains.** Conformal cylinder speed is at most one; compact round slices force a limit at any interior finite endpoint of a causal path, hence Cauchy slices. Great-circle arcs minimize through length $\pi$; longer ones admit timelike shortcuts independently of affine length. $d\lambda=a^2d\eta/J$ gives span $2/(Jh^2)$ on the symmetric $\pi/4$ cosine cut, one infinite end on a one-pole cut. These are extendible open subspacetimes of the full cosine, not complete just because the parent is; on the full profile the zero endpoints force both tangent poles. For a whole cosmic axis and positive radius floor the conserved spatial momentum bounds $|dt/d\lambda|$ for every geodesic type. A finite parameter interval stays in a compact slab with bounded velocities, so continues. A regular boundary would yield a finite first-exit geodesic in a convex normal neighborhood. This rules out proper $C^2$ extensions of the complete examples, not all rough extensions. Static cuts extend to complete static products, losing line achronality. The full positive polynomial is not a single tangent strip: finite cosmic and affine tails despite unbounded conformal time, long shortcuts, $R\sim+6\eta^8$ on both ends. Escape from compact slabs makes a regular extension impossible despite incompleteness.

Static $(A,\min F)=(0,1),(3/4,1/4)$, $f=1$, $D_i=0$, $RG_N=6G_N/L_0^2$; potentials $2,13/8$ in cut units. The polynomial $v=1-\eta^2+\eta^4$ on $|\eta|<.01$ has $A=18$, $\inf F>2.996$, $\inf f>6.99$, $.239<D_1(L_0)\le.24$, $24\le D_2(L_0)<24.1$ (scale by $(L/L_0)^i$). Its center $(\rho_D,N)=(-12,26)$ gives $V=-25$; the six slopes in $\eta^2$ are $6,18,84,-348,-78,366$, not flat non-extrema. At $\eta=1$ I obtain $Y=-11,F=-21,r'=560,N=-1582$. The canonical residual cannot continue across that sign failure. On the full extension $\inf F=-\infty$, $A$ unbounded, relative rates undefined.

**Scope of rigidity.** Substituting $u=W-v\tan\eta$ into the primitive gives $B'-N=2W^2(1-C\Xi/3)-4\alpha Y^2$. Compact MVT plus the two separate endpoint limits squeezes $B$ to zero. The shift uses $vW'=v\tan\eta\,W-Y$ and its own limits. Strict positive cost and independent-endpoint liminf suffice for the averaged version by a fixed compact subinterval, not by monotonicity. At weak equality the pointwise proof has $B\equiv0$; the averaged proof does not. The full-strip $b=0$ monotone-ratio argument needs pole sequences or actual interior component boundaries, not arbitrary cuts. The two-end arcsine bound follows by applying $|v'|\le\sqrt{\sup X-v^2}$ from both zero ends (regularize the supremum first); hence $\Xi\le6\sup X$. The whole-axis bootstrap uses residual conservation on each expanding/contracting piece, not a density assumption on a single slice. $A\ge3\beta\sup X$ follows from the two Ricci entries. The half shift has nonnegative remainders for $C\ge9b/8$; $4-17/(2\chi)$ reaches 1 and $11/3$ at $17/6$ and $51/2$, respectively, with $bv^2/2$ still positive inside. The two sufficient floor branches meet at $5/14$. This is not necessity, a solution of the open WEC cells, or an all-geometry classification.

**R16v7E1, E3, E4, analytical notes only.** For the zero-box, zero-extra-radiation weak averaged comparison put $g_0^2=1/(4\beta)$, $x_*=|\sin\eta|$, $g=v/(g_0\cos\eta)$, $p_*=-(1-x_*^2)dg/dx_*$. The moving half solves $p_*(p_*+4x_*g)=6(1-g^2)$. Away from zero the small root is locally Lipschitz at $g=1$; no free interior waiting point. Quadratic contact selects $g=1-x_*^2-9x_*^4/10+\cdots$ (the nonzero quadratic coefficient is forced, logarithmic linearization $-1/2$); cubic shots of the same outward sign cannot join $C^3$ across zero. Independent lower-regularity widths do not disprove the differentiable-jet theorem. $X/g_0^2$ increases from one to six, crossing the residual null and density thresholds two and four: $A=9/2$, $\inf F=-2$, all three tensors 0000 globally on a moving solution. For the peak bound compare $p_*/(x_*g)$ with $2/(1-2x_*^2)$ before the pole of the latter: at contact value $k_*$ the derivative ratio $(k_*^2+3k_*+4)/(k_*+2)^2<1$; this yields $Y/g_0^2\le2$. The quadratic center gives $D_2(\sqrt\beta)\ge3/10$; the area/triangle bound gives $D_1(\sqrt\beta)>1/(2\sqrt6)$ and the cubic one-sided estimate exceeds $.15$. For the small-shot asymptotics invert $g$: $d\log\sinh(\operatorname{arctanh}x_*)/dg=-1/(x_*p_*)$. Subtraction of the $x_*=1$ integrand and rationalization give a nonnegative error in the exponent with a minus sign; the squared leading exponential grows only as $(1-g)^{-2/3}$, integrable. This supports the cube-root angle law and negative next correction including the arctangent cubic, and the unsquared majorant for cost divided by missing angle. I do not certify numerical asymptotic constants, broader joins or a general sharp averaged theorem. E2 is assessed in §4, E5 in §2.

## 6. Comparisons, provenance and dispositions

**R16b–d.** I checked [1, p. 11 Cor. 1] (globally hyperbolic compact Cauchy, null complete, convergence and genericity; the cosine misses genericity), [2, §5.2 Fig. 6] (de Sitter height equals width), [3, Thm 4.1] (a totally geodesic null hypersurface, not the asserted FRW metric), [4, pp. 3, 13–14 Thms 1.2, 3.7, 4.1, A–D, (4.2)] (asymptotically de Sitter ends, a line, vacuum with positive cosmological term or restricted DEC matter, trace sign near infinity, null-saturation rigidity and falloff; an open subset containing a Cauchy slice, global conclusion with the appropriate maximal vacuum development). Putting a nonzero vacuum source in matter violates the saturation hypothesis. [5, pp. 8–9 Thms 1–2] concern rescalings of zero-null-curvature backgrounds and geometric convergence, with the bounds/completeness on the conformal factor, not the residual. [6, (2.5)–(2.6),(5.7)–(5.9)] compares total cosh signs, saturated closed versus violating flat. These comparisons are addressed; none supplies the present residual result.

**R16P1–3, S11b.** [7, (3.2),(3.4)–(3.9)] counts Majoranas and separates radiation; [8, pp. 7–11 (2.6)–(2.11),(2.16)–(2.19),(2.22),(2.27)–(2.28)] counts Diracs, discusses vector conventions, and fixes its integration constant by Euclidean regularity ($\alpha/\beta=2\alpha_{\rm HHR}$ in the indicated map), not arbitrary Lorentzian occupation. [9, (2.6)–(2.15)] is flat with half action, $+12$ and opposite third tensor; [10, (27)–(33),(41)–(42)] uses the equal positive scalar coefficients and discards an integrated Hessian, not a pointwise term. [11, (2.13),(4.1)–(4.6)] includes vectors in (4.3) despite the scalar introduction; its classical-limit selection is not admission. [13, (6)–(8),(15a)] uses the opposite displayed scalar sign and positive Lagrangian derivative, testing matter and Hessian separately; $-1/\alpha$ is a homogeneous fixed-source trace mass, not a stability result. [14, (6)–(8)] includes logarithms. [20, (3.1)–(3.4)] removes Casimir on the selected branch; [21, (14)–(16)] gives static photon $11/(240\pi^2 a^4)$, not a transport theorem. [24, App. B (B23)–(B32)] has a signed turn with $\dot\phi=H$, not this residual. [25, p. 7 Def. 2 (5)–(6)] uses $1/(8\pi^2\sigma_{\rm Synge})$ with half squared distance. Against [18,19] and the equal-time Abel limit, [26, v2 (6)–(7),(55),(57),(59),(62)] read literally has the wrong real leading pole for full squared distance; a finite local tensor cannot repair it. Do not import that normalization.

**S11a/S11b.2a–f.** [16, journal pp. 438–439 (1)–(4)] uses $+---$, photon $62,-18$ and nonlocal polarization. I independently rendered [17, lower notice p. 2695](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), SHA-256 `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`: strict $\beta/\alpha>3$ **in that convention**, beginning-time lower limit (3.3), finite-probability statement about the symmetric bounce among asymptotically classical solutions. **R16v7L1 resolved for the glyph only.** Original Anderson I/II, Fischetti–Hartle–Hu, Starobinsky 1980 and journal-only comparisons not reached through publisher access (401/403) remain unchecked; S11a open. [12, v1 pp. 7, 14–16 (2.3)–(2.5),(3.8),(3.12)–(3.14)] divides at nonzero speed and changes a negative correction to a printed plus. [15, 1990 p. 3730 §§V–VI; 1991 p. 3313 (18)–(24); 1992 scan `c57d14a515a0`, pp. 1954–55 (3)–(10), 1957–58 (32)–(39)] permits the map $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ for the **printed constraint (9)** only. Static printed entries $(-18,-6,+3)$ versus $+18$ from inverse-metric variation of the unit static $36n$ action, the divided Ricci-squared coefficient $-2$ versus $-6$, and an excess Ricci-square trace in the final contraction resist a common off-shell dictionary. I read $n^3$ on the mixed term of (39), not the $n^4$ from squaring the proper-time acceleration; unit lapse hides that discrepancy. Keep the adverse reading; no silent repair or priority conclusion.

**R1/R16a/v7M1.** I compared all 18 anonymous public files at [the exact export](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs) with the archive, seven inputs per project against both checksum and receipt maps. The theorem types occur literally in the submitted proofs. No proof calls or replay.

| Root, declaration | Challenge / submitted Main SHA-256 | Export evidence only |
|---|---|---|
| [gh-6](../proofs/anec-m2-gh-6/Challenge.lean), `ClosedRigid.closed_rigid` [proof](../proofs/anec-m2-gh-6/src/Main.lean) | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` / `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` | manifest `a7d06b1afdcd`, receipt `25bea1a778e9`, reported 184 → 146/148 |
| [gh-7](../proofs/anec-m2-gh-7/Challenge.lean), `ClosedRigid2.closed_rigid2` [proof](../proofs/anec-m2-gh-7/src/Main.lean) | `2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8` / `d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22` | manifest `21c0a3ac8ab3`, receipt `bd868a67c69f`, reported 194 → 160/167 |

Both use Lean 4.35.0, both implicit flags false; exported comparator evidence records exit 0 acceptance, plain `nanoda`/`lean-default`, paranoid additionally `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`; axioms `Classical.choice`, `Quot.sound`, `propext`. The Mathlib tag and resolved export agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`; inherited revisions match upstream (`dfa4f381`, `d6b4c7be`, `a41f0e9a`, `df72b022`, `4a174c49`, `dce0ad79`, `66e46918`, `c24fe607`). [Lake validation lines 566–613](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/lake/Lake/Load/Resolve.lean#L566-L613) compares `inputRev` with the request before overrides. A tag and SHA can therefore warn despite identical resolution. This explains a mechanism, not the historical execution. Raw locks, logs, warning context, attempts and board audits 1111/1180/1566 are not authenticated by these exports; internal-only records are not independently replayable evidence. Require the original records and clean independent plain and paranoid replays on both roots. R1 and v7M1 remain open.

The jet definitions encode $u,z,j$, $X,Y,r,N$ (derivative of the auxiliary), $W$ and the respective primitives. Derivatives on the open interval, $\alpha\le0$, global scalar sign, separate inward endpoint filters and strict bracket are real hypotheses. Extra zero profile limits at interior cuts belong only to the respective full-strip inference. The cosine checks are guarded primitive identities and zero null sum; A07d includes automatic $C\le0$. A07j's $s=0$ identification is algebraic, clause 4 has no sign premise (its auxiliary bound is not radiation), clause 5 has both bounds and the strict sign. Neither export certifies metric, state, comparison, weak or numerical results.

I matched public revision bytes and metadata including the thirteen older reports to §7. December UTC order: 12 06:17 v1 `4e1524e1` + 1; 08:25 + 2/3; 09:11 `8c403a4e` both statements **and** mains backfilled together; 19:14 v2 `410906ff` no new pair; 13 v3 `6d64882e` + 4/5; 28 v4 `f9e16e12` + 6/7; 29 v5 `67f5df15` + 8/9; 30 02:49 v6 `af2794c6` + 10/11; 17:26 v7 `fee2c88a` + 12/13. This is not independent public challenge-first chronology. Original model-bearing priority for earlier observations is not established by later reports.

**Other request dispositions.**

* R16e joint scales and R16f abstract/domain addressed as sufficient tests only. v3 M1/P1 divergence, M2/P2 extrema, P3 extension with radiation, M3/P4 fixed source versus scheme and M4/P5 curvature-map scope addressed. v4 M1 affine factor, M2 quantifier, M3 chronology addressed; M4/P1 retained adverse printed comparison; P2 scalar comparator, P3 scale and P4 empty list addressed.
* v5 M1 average-only regime, M2 variation sign, M3 scalar before metric, P1 distinct tuning, P2 vector convention addressed; P3 remains with v7M1. E1/E2 strict averaged integration supported, E3/E5/E7 signed turn supported but no global inflection count, E4/E6 lapse dispute retained. v6 M1 two strict tests, M2 full isometry, P1 matter mass, P2 validity and P3 leading pole addressed. E1 variance is global only; E2/E4 see §5; E3 no transfer of a separate correction; E5 see lapse test; E6/E7 concern a different negative-$\beta$ orbit and endpoint regularity, not a theorem for this family.
* R2 and S01b/S03a–c/S08: accept only the common-law comparison in this paper. R19a correctly distinguishes conditional sign on $Y>0$ for the other coefficient sign from the global flat monotonicity premise. Full flat static uses full slices, whole time and two-sided null completeness; it is not the closed classification. R10v9 comparisons do not close the absolute vector issue. R3–6 remain with their own statements; R7/R9 and S10 favor one FRW synthesis with common reduction and explicit open cells, not another exhaustive classification or a stationary P05 application. R8 and S12c remain open. S12a–b: this independent physics contribution and calculation only; no judgment of a second fresh role, no authenticated cold replay.

## 7. Independent runnable calculations

I ran the following self-contained JavaScript in isolated eval (Bun 1.5.0); reproduce with `bun -` and the block on stdin. No repository program, package, proof engine or external data. Names in code are local. The first loop fixes $a=1$ and independently forms the mixed Ricci and scalar Hessian route from cosmic derivatives through fourth order versus conformal inverse-radius jets; integer equality here is a **finite diagnostic**, not the proof in §3. The pairing test uses the unit spatial constant and the common $+\partial_t^2$ kernel $t-s$ (negate both numbers for $-\partial_t^2$). The polynomials divided by 16 and 32 on $[-1,1]$ have unit integral and zero endpoint values. This is a moment calculation, not a claim that a finitely smooth cutoff is a smooth field test; the integration-by-parts identity above works for any smooth bumps of unit integral. The energy test evolves quadrature differences with equal occupation, unit cylinder and conformal radius 3. The quartic diagnostic inverts the field series numerically, rather than differentiating my formula.

For the final local check, embed the unit sphere in Euclidean four-space. The six Killing one-forms $x_A dx_B-x_B dx_A$ have squared integral $\pi^2$ each by rotational symmetry and volume $2\pi^2$. They are co-closed with Hodge eigenvalue 4 by the Killing identity and $\mathrm{Ric}=2\gamma$. In a unit tangent frame their components are the bivectors $x\wedge e_i$, their curls twice $e_j\wedge e_k$ cyclically. These are orthogonal triples of unit bivectors, so the electric and magnetic covariance increments are each $2m_{\rm occ}\delta_{ij}/\pi^2$ and mixed contraction zero. Hence density and each pressure in units $m_{\rm occ}/\pi^2$ are 6 and 2. The code checks three frames without irrational normalization; the exterior-product identity, not those samples, proves spatial constancy. Last column is $360\pi\Delta K/G_N$.

```js
{
let cases=0
for(let p=-2;p<=2;p++)for(let q=-2;q<=2;q++)
for(let r=-1;r<=1;r++)for(let s=-1;s<=1;s++)
for(let al=-1;al<=1;al++)for(let be=-1;be<=1;be++){
 const X=1+p*p, A=3*q, B=q+2*X, R=A+3*B
 const Rt=6*(r+p*q-2*p*X), Rtt=6*(s+q*q-6*p*p*q+(6*p*p-2*q)*X)
 function mixed(L,h){
  const I=2*h+2*(Rtt+3*p*Rt)+R*R/2-2*R*L
  const III=L*L-2*R*L/3-(A*A+3*B*B)/2+R*R/4
  return 6*L-3*R+al*I+6*be*III
 }
 const rho6=-mixed(A,-Rtt), null6=rho6+mixed(B,-p*Rt)
 const u=-p,z=p*p-q,j=2*p*q-r-p**3,k=p*r-s+2*q*q-3*p*p*q+p**4
 const Y=-z-1, Y1=u*Y-j-u, Y2=z*Y-2*u*(j+u)-k-z
 const rp=Y2-2*u*Y1-4*(u*u+z)*Y, U=Y+2*X
 const N=-2*(1-2*al*U-2*be*X)*Y+2*al*rp
 const rho=3*X*(1-be*X)+al*(3*Y*U-6*p*(Y1-4*u*Y))
 if(rho6!==6*rho || null6!==6*N)throw Error('tensor')
 cases++
}
console.log('jets',cases)
const f=[15,0,-30,0,15], h=[35,0,-105,0,105,0,-35]
const der=p=>p.slice(1).map((x,j)=>x*(j+1))
const moment=(p,k)=>p.reduce((x,y,j)=>x+((j+k)%2?0:2*y/(1+j+k)),0)
const pair=(p,q)=>(moment(p,0)*moment(q,1)-moment(p,1)*moment(q,0))/512
console.log('paired',pair(f,der(h)),pair(der(f).map(x=>-x),h))
const n=2, m=1/192, a=3, vol=2*Math.PI**2
for(const t of [.123,.912]){
 const c=Math.cos(n*t),d=Math.sin(n*t)
 const q2=m/n*(c*c+d*d), p2=m*n*(c*c+d*d)
 const rho=6*(p2+n*n*q2)/(2*vol*a**4)
 console.log('E, DeltaK units', (rho*vol*a**4).toFixed(8),(8*Math.PI*rho*a**4*360*Math.PI).toFixed(8))
}
}
{
const eps=.001,d=1e-12,gn=1e-6
const scale=Math.sqrt(8*eps*d),m0=1+eps
function energy(u){
 let z=u
 for(let i=0;i<6;i++) z-=(z+eps*(z-2*z**3/3+z**5/5)-u)/(1+eps*(1-z*z)**2)
 const x=1-z*z,m=1+eps*x*x
 return (x*m*m)**2/4
}
const analytic=8*Math.PI*gn*(3+58*eps+95*eps**2)/(4*eps*d*m0**2)
console.log('quartic',analytic.toPrecision(11))
for(const u of [.02,.01,.005]){
 const fourth=(2*energy(2*u)-8*energy(u)+6*energy(0))/u**4
 console.log(u,(8*Math.PI*gn*fourth/scale**2).toPrecision(11))
}
}
{
for (const x of [[1,0,0,0],[1,2,3,4],[2,-4,1,3]]) {
 const [a,b,c,d]=x,D=a*a+b*b+c*c+d*d
 const e=[[-b,a,d,-c],[-c,-d,a,b],[-d,c,-b,a]]
 const w=(u,v)=>u.flatMap((p,i)=>v.slice(i+1).map((q,j)=>p*q-u[i+1+j]*v[i]))
 const L=e.map(t=>w(x,t)), C=e.map((_,i)=>w(e[(i+1)%3],e[(i+2)%3]))
 let tr=0
 for(let i=0;i<3;i++)for(let j=0;j<3;j++){
  const g=(U,V)=>U[i].reduce((s,t,k)=>s+t*V[j][k],0)/(D*D)
  if(g(L,L)!==+(i===j)||g(C,C)!==+(i===j)||g(L,C)!==0)throw Error('frame')
  if(i===j)tr+=g(L,L)+g(C,C)
 }
 console.log('D, density, pressure, K:',D,tr,tr-4,2880*tr/192)
}
}
```

Observed output (three cells in order):

```text
jets 2025
paired -1 -1
E, DeltaK units 0.06250000 90.00000000
E, DeltaK units 0.06250000 90.00000000
quartic 19176205984
0.02 19175734276
0.01 19176087893
0.005 19176174881
D, density, pressure, K: 1 6 2 90
D, density, pressure, K: 30 6 2 90
D, density, pressure, K: 30 6 2 90
```

These checks are neither Lean certification nor a semiclassical error analysis. **Hold** for P1, the unresolved absolute-observable boundary, source and replay gaps, and human specialist review. The small-curvature scalar comparison and conditional Maxwell difference survive those distinctions.
