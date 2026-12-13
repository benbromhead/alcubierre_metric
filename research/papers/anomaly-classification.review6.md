# A01 / R10 · Independent physical-relevance review 6

<!-- review: physics b2d70111f032fa50292479bf3cf8bcdfd79a3a22a3275b8872b28895b8a55d24 -->

**Agent verdict: revise; hold external submission.** The biconditional survives as an exact theorem about an unrestricted local law on a chart. I find no physical inference to a perturbatively controlled state or to a violation of semiclassical achronal ANEC. In fact, for the ordinary positive, equal-coefficient example even the **sign of the averaged source reverses** if the first local term is booked on the gravity side (§2 below). This does not change the theorem. Human QFT-on-curved-spacetime review remains necessary. This is not peer review.

**Reviewed bytes.** [A01](anomaly-classification.md), 716 lines, 51,777 bytes, SHA-256 `b2d70111f032fa50292479bf3cf8bcdfd79a3a22a3275b8872b28895b8a55d24`, not the 614-line predecessor `fd5c12dc243b5aa9ecd870f7e9e2e6a148752ac69fc0605452bd51872d697123`. I checked both digests and read the original [register](../../DISCOVERIES.md) `3373418723e8bfcb0e1c6e5331277fde8d5b990c3491a7441a7d41deb641642c`, especially lines 116–156, 665–674, 806, 1163, 1570, 1896–1898 and 2021. The six-draft requests are the register's account, not a separately authenticated original. Historical evidence is ordered in §6. Equation numbers in parentheses refer to A01 unless a source is specified. Reference numbers retain A01's numbering; [20–21] are additions.

| Symbol | Meaning in this report |
| --- | --- |
| $G,T^Q,S_{\rm res}$ | Einstein tensor (total source), prescribed local term (1), residual $G-T^Q$ |
| $\varepsilon,j,r,w$ | base sign (cosmology $+1$, static $-1$), curved-slice indicator, proper base coordinate, warp |
| $A,B,D_\star$ | $\varepsilon\alpha,\varepsilon\beta,\max(\lvert\alpha\rvert,\lvert\beta\rvert)$ |
| $H,u,X,Y,F$ | $w'/w,j/w^2,H^2+u,H'-u,2X+Y$; primes along the base |
| $\Pi,N$ | residual base component and residual null coefficient per $(v^r)^2$ |
| $f_R,J$ | $1-2AF$ and $f_R-2BX$; neither denotes a measurement of Newton's constant |
| $h,\mu,p;K,C$ | flat asymptotic rate, transition rate, $\mu/h$; curved $w_0^{-2},c^2$ |
| $h_\infty,\nu,\xi$ | limiting positive rate, inverse transition length, $\tanh^2(\nu r)$; rates $(h,\mu)$ or $(c,c)$ |
| $\theta,\lambda,k$ | optical base parameter, affine parameter (11), affine tangent |
| $\psi,V$ | reconstructed scalar and its potential in Einstein units |
| $\kappa,\ell_P,\eta$ | $8\pi G_N,\sqrt{G_N}$ and full coefficient of $\int\sqrt{-g}R^2$ on the matter side, $\hbar=c_{\rm light}=1$ |

## 1. Requested changes on this digest

- **R10v4P1 · open, primary comparison (§1.2).** Remove [16] from the blanket inaccessible list. The original scans of [16] and [20] are readable. Add the constrained, matterless branch and sign dictionary below. Do not substitute the contested radiation correction or infer a general prohibition on large quantum terms.
- **R10v4P2 · open, application (§§1.1, 6.1).** Distinguish changing the coefficient *at fixed split* from moving the same tensor to the left with the corresponding adjusted field operator. Give a signed example such as §2. A01 already limits the theorem to $G$; the distinction matters precisely for its positive field-count example. Flag the incompatible full-action coefficient in the linked FRW text until reconciled.
- **R10v4P3 · minor, abstract and §1.** Say “static geometry with Poincaré-patch AdS$_3$ slices,” not “a static anti-de Sitter patch”: the four-metric has two distinct sectional curvatures ($Y>0$), not constant curvature. Use “two-sided complete null geodesic” or “null line” rather than “complete achronal ray.” The numerical abstract correctly gives the **suprema** and infimum for (20); the round chart itself is also non-globally-hyperbolic. No claim about engineering, a small-derivative branch or every geodesic being complete is warranted.
- **R10v4P4 · minor, conventions (§1.2).** Keep the [18] comparison at the undivided tensor level and note the opposite displayed flat scalar sign in their (15a). For [9] specify the *expanded* tensor in (6), not an identification of action-variation signs. No published-error claim follows.

## 2. What would actually be averaged?

On a conformally flat four-metric, tracing the two tensors gives $-6\Box R$ and $E_4/2$. The latter follows by subtracting the Weyl square in the Riemann square. Thus the trace slots are $\alpha$ and $-\beta/2$. In [12, (2.3)–(2.9)] the trace slots before absorbing $\kappa$ are $d_{\rm HHR}$ and $-a_{\rm HHR}$. Consequently, for real conformal scalars, massless Dirac fields (two Majoranas each) and Maxwell vectors,

$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}
(N_s+6N_D+vN_v,\ N_s+11N_D+62N_v)+(-96\pi G_N\eta,0).
$$

Here $v=12$ or $-18$ in the dimensional or zeta/point-split examples quoted there, not universal prescriptions. [3, (28)–(35)] gives the same real scalar: $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ before absorption; [5, (2.13), (4.1)–(4.3)] uses $+12$ and the opposite third tensor with compensating sign. Matching the trace is not a state selection: even homogeneous closed data can include a traceless radiation piece. Negative or zero $\beta$ does not follow from any nonempty list above. Signed $B$ is not a species coefficient.

For inverse metric variation the Euler derivative of the full $R^2$ integral per volume is $-H^{(1)}$. Thus $-2(\delta W/\delta g^{ab})/\sqrt{-g}$, understood as the negative twice-normalized functional derivative, adds $2\eta H^{(1)}$, giving $-12\kappa\eta$ in $\alpha$. Independently the Weyl variation cancels the algebraic terms and leaves $-12\int\sqrt{-g}\,\sigma\Box R$. The **negative** derivative in [10, (12)–(15)] and **half** action coefficient in [21, (2.9a)–(2.13)] explain the apparent sign and factor traps. A half coefficient gives $-48\pi G_N\eta$. Changing $12\to-18$ at fixed $\eta$ subtracts $G_NN_v/(12\pi)$; increasing $\eta$ by $N_v/(1152\pi^2)$ mimics the switch, decreasing it compensates it. A01 is correct. The [FRW companion](frw-classification.md) §5.3 (`e26a754d` at inspection) states the half shift for a full integral; R19/A09b.4 remains a separate correction.

**Independent transfer test.** Keep the solution and $S_{\rm res}$ fixed but write the equation as

$$
G+\alpha H^{(1)}/6=S_{\rm res}-\beta H^{(3)}.
$$

On a complete affine line the right side now averages to $\int f_R R_{kk}\,d\lambda$ when the endpoint derivatives of $f_R$ vanish: the local Hessian contributes $-d^2f_R/d\lambda^2$. On the equal-positive homogeneous flat cosmology $Ah^2=Bh^2=3$, $p=8/3$, hence $f_R=-15+4\xi$, $J=-15-2\xi$. Relative to the negative total integral $\mathcal I$, the normalized weight by (14) is proportional to $(1-T^2)^{3/16}dT$ with $T=\tanh(\mu r)$. Integration of the derivative of $T(1-T^2)^{19/16}$ gives weighted mean $\langle\xi\rangle=8/27$. Thus

$$
\frac{\int (S_{\rm res}-\beta H^{(3)})_{kk}\,d\lambda}{\mathcal I}=-\frac{373}{27},
\qquad
\frac{\int (S_{\rm res})_{kk}\,d\lambda}{\mathcal I}=-\frac{421}{27}.
$$

Both numerators are **positive**. The first is not the total in (3); the second uses the $J$ identity of §6.1. Neither calculation licenses dropping a counterterm while holding the Einstein operator and the same matter fixed. The effect is not a proof of an attractive or stable gravity sector: $f_R<0$ throughout this example.

## 3. Reduction, cover and scale attack

With $g_{rr}=-\varepsilon$, the normal and tangential sectional curvatures are $\varepsilon(X+Y)$ and $\varepsilon X$: the base derivative of the fibre metric is $2Hg_{ij}$, and the intrinsic fibre curvature contributes $\varepsilon j/w^2$. The mixed Ricci eigenvalues are $3\varepsilon(X+Y)$ and $\varepsilon(3X+Y)$ (multiplicity three). Contracting their difference with $-\varepsilon$ gives $-2Y$; multiplying this by their sum less $2R/3$ gives $4\varepsilon XY$ for $H^{(3)}$. The scalar Hessian supplies $R''-HR'$. These signs give (7), including zero in a static tangential null direction. The volume derivative $3H$ gives $\Pi'+3HN=0$; inserting (10), $X'=2HY$ cancels the quadratic term and $F'=4HY+Y'$ cancels the derivative terms without dividing by $H$. The coordinate calculation below does not start from these eigenvalues.

The flat centre forces $Ap(3-p)>0$; subtracting the tail coefficient $B+Ap(2p-3)$ from $B+9A$ gives $A(3-p)(2p+3)>0$. In (17) the losses are bounded by $9As$ or $11|A|s$, below half of $B+9A$ in each case. The dimensionless sum specifies $h\ell$, not $h^2$; $U_0,B+9A$ have units of area. Reversing the base also reverses slice curvature where nonzero. At $\alpha=0$ use the sign of $\beta$ for the curved row; at $\beta=-9\alpha\ne0$ the factors $-4\alpha,-10\alpha$ have the same sign. The homogeneous alternative gives flat brackets $26/3,\ge2/3$ even at $|\beta|=6|\alpha|$ and curved brackets $>2/3,>74/3$ outside. At the origin the residual is the total. In flat cosmology alone with $\alpha=0$, no upward traversal of two levels strictly inside the positive-$\beta$ thresholds is possible; reaching either threshold bounds one affine tail exponentially, even with a plateau. After $H'\le0$ any nonzero $H$ has the same defect, since $w\dot t$ is a nonzero constant. This is not rigidity of arbitrary geometries.

**Simultaneous test.** I used $D_\star\sup|R|<1$ and $D_\star\sup|Y''/Y|<1$ in the unit geodesic base direction, requiring $|D_\star Y''|\le\delta |Y|$ also at zeros for some $\delta<1$. On these profiles $Y>0$ and $Y''/Y=2\nu^2(3\xi-1)$; no division at infinity. The invariant Riemann square is $12[(X+Y)^2+X^2]$. These diagnostics are not uniform frame bounds or a derived validity criterion.

| Profile | $\sup\lvert R\rvert$ | $\sup\lvert Y''/Y\rvert$ | $\inf J$ |
| --- | --- | --- | --- |
| Flat | $6h^2\max(p,2)$ | $4p^2h^2$ | $\min(1-2Aph^2,1-(4A+2B)h^2)$ |
| Curved $C=2K$ | $24K$ | $8K$ | $\min(1-(6A+2B)K,1-(8A+4B)K)$ |

For $\inf f_R$ omit explicit $B$ at fixed geometry; a strict tail infimum is not attained. (17) has $2<p<4$ and $2|A|p|3-p|h^2\ge1$, giving scaled tests $>3,>4$. $A>0$ gives negative central $f_R$, while $A<0$ gives infimum $1-4Ah^2>1$ but still negative $J$ somewhere. Indeed $N/w^2=JR_{kk}-d^2f_R/d\lambda^2$ and $df_R/d\lambda=-2AF'/w\to0$ at both ends, with bounded $J,N/Y$ and integrable $R_{kk}<0$. Every strict recipe requires $\int JR_{kk}>0$. This does not require a zero crossing. The homogeneous curved $A/B=1/28$ does have a finite $f_R$ zero: $(1-2\xi)/7$.

**Stronger profile check (analytical).** For arbitrary $0<q=K/C<1$, (19) requires $2C[(2+q)A+qB]\ge1$ and $2C(B-A)\ge1$. Add the first to $(2+q)$ times the second. Then $BC\ge(3+q)/(4(1+q))>1/2$: even before (20), $12D_\star C>6$ and $4D_\star C>2$. At $q=1/2$, $BC\ge7/12$, sharp for the non-strict endpoint test at $A/B=1/7$ where both brackets vanish. This is not an optimum over geometries. In (20) itself Cauchy–Schwarz gives $BK\ge(7+2\sqrt{10})/24$. At $A=0$, $BK=3/4$, $|\beta R|=9(3+\xi)/2\in[27/2,18)$, relative derivative supremum $6$ in $|\beta|$ units, $f_R=1$ and $J\in(-2,-1/2]$. The homogeneous curved values instead are $[72,96)$ and $32$. For homogeneous flat equal coefficients the scaled pair is $48,256/3$, $\min f_R=-15,\inf J=-17$.

The tuned curved pair in Planck units is $(18,6)360\pi/(N_s+11N_D+62N_v)$; the unshifted scalar-only flat pair is $(48,256/3)360\pi/N_s$. Joint values strictly below one require respectively weighted count $>6480\pi$ and $N_s>30720\pi$. These are not “well below” criteria. Increasing multiplicity can lower both Planck ratios without lowering either coefficient ratio. The general small-and-slow implication remains **open**, not refuted by these examples.

## 4. Residual realization, energy and extensions

On each strict witness $G$ and $T^Q$ separately fail NEC/WEC/DEC/SEC at **every point**: crossing-null coefficients are $-2Y$ and $-2Y-N$; stronger conditions imply NEC by continuity. Fibre-null saturation is immaterial. $T^Q_{kk}\le G_{kk}$ implies the absolute inequality where $G_{kk}<0$, not a norm comparison. All three Minkowski zero tensors pass all four tests. For the residual the densities and pressures are $(\Pi;N-\Pi,N-\Pi,N-\Pi)$ or $(N-\Pi;\Pi,\Pi-N,\Pi-N)$. Given NEC, WEC/DEC/SEC reduce respectively to nonnegativity of $\Pi,2\Pi-N,3N-2\Pi$ or $N-\Pi,N-2\Pi,2\Pi-N$. Here are global results, not samples; “no” means failure somewhere. Put $b=Bh^2$, subscript 0 for the centre.

| Residual | NEC | WEC | DEC | SEC |
| --- | --- | --- | --- | --- |
| Flat cosmology (17) or homogeneous | yes | $b\le1$ | $b\le1$ | $b\ge1$ and $3N_0\ge2\Pi_0$ |
| Flat static, same recipes | yes | $b\ge1$ and $N_0\ge\Pi_0$ | $A<0$ | $b\le1$ |
| Curved (20), $A=0$, cosmos / static | yes / yes | no / yes | no / no | yes / no |
| Curved (20), $B=-9A$, or homogeneous curved, cosmos / static | yes / yes | no / yes | no / yes | yes / no |

For flat positive linear bracket $L=N/Y$, $\Pi_\xi=-3h^2L/2$, $\Pi_0=3Ah^4p^2$, $\Pi(1)=3h^2(1-b)$ as a limit. $N-\Pi$ and $3N-2\Pi$ are concave for increasing $L$ and decreasing otherwise. For $A<0$ the base component is negative everywhere. For $A>0$, $2\Pi_0-N_0=h^2p[2+(4p-6)Ah^2p]>0$; $2\Pi-N$ is concave for decreasing $L$ and decreasing otherwise since $p<3$. For the curved last row $\Pi_0/K=3(1+3AK-BK)<0$ and $\Pi$ decreases. At $A=0$ in (20), $(N-\Pi)/K=(1+14\xi-3\xi^2)/4$ but $N_0-2\Pi_0=-K/2$. Other curved overlaps are parameter-dependent: use both endpoints and any interior convex minimum of each quadratic from (9)–(10), not a blanket sign. Stronger residual conditions on arbitrary solutions are not supplied by Theorem 1.

**Reconstruction.** $\psi'=\sqrt N$ gives $(\nabla\psi)^2=-\varepsilon N$ and $V=\varepsilon(\Pi-N/2)$ gives exactly the residual; conservation yields $V_{,\psi}=-\varepsilon(\psi''+3H\psi')$. The positive end bracket makes $\psi'$ a positive constant times $e^{-\nu|r|}(1+O(e^{-2\nu|r|}))$ with analytic series. Inversion at both finite field limits is smooth in $e^{-\nu|r|}$. In particular $V_{,\psi}\to0$ and

$$
V_{,\psi\psi}\longrightarrow\varepsilon\nu(3h_\infty-\nu),
$$

by differentiating once and using $\psi''/\psi'\to\mp\nu$, $\psi'''/\psi'\to\nu^2$. The negative value for cosmological (17) at $A<0$ is a potential-curvature warning, **not** a perturbation analysis. This realizes each tailored residual, not a fixed theory across the plane, a positive potential theorem or a state for $T^Q$. No Hadamard construction, boundary prescription or backreaction stability follows. Nor have such states been excluded.

**Domain checks.** $d\lambda=w\,dr$ gives two-sided completeness of (12); $d\theta/dr=1/w$ gives affine fibre speed $w^{-2}$. The curves map into single Minkowski null lines; the positive time image of $\partial_t$ fixes the cone. Smooth maps preserve absolute continuity on compact competitor images; strict timelikeness integrates to strict timelike separation. Equation (13) yields (14) or $-\pi(C-K)/(cw_0)$ via the semicircle integral, with absolute convergence. These affine values use (11), not an observer-independent normalization.

- The hemisphere loses null geodesics at the equator in finite cosmic and affine time; diamonds can accumulate there. On the **full sphere** every selected segment has spherical distance $\Delta\theta<\pi/(cw_0)<\pi$. No timelike shortcut has enough projected length. Complete spatial metrics and the conformal speed bound give Cauchy slices there and on the flat cosmology. The extension is not the certified chart.
- Static slab and wedge have omitted optical faces at finite distance and noncompact diamonds. The slab nevertheless has complete Minkowski fibres. The Poincaré patch loses a fixed-base fibre null line $t=Z=e^y$ at finite $\int^\infty dZ/Z^2$. In the universal-cover AdS$_3$ extension the selected path has $\rho=0,\tau=\theta$; the optical spatial metric is induced from the sphere by $(\sin\rho\,e^{i\varphi},\cos\rho\,e^{i\theta})$. The spherical distance lower bound $|\Delta\theta|<\pi$ excludes a shortcut. Approaching $\rho=\pi/2$ still ruins diamond compactness. Covering time, not periodic AdS time, matters.
- Both extensions preserve **all** local tests by the same fibre curvature and the same scalar. With constant full and reparametrized fibre speeds squared $E,E_f$, $-\varepsilon\dot r^2=E-E_f/w^2$ and $d\sigma_f/d\lambda=w^{-2}$. The lower warp bound prevents finite-parameter base or fibre-parameter escape. Complete fibres (including lifted quadric geodesics satisfying $Q''=E_f Q$ in fibre parameter) give continuation of all causal types for both flat spacetimes and both extensions. Smooth proper extensions would allow an escaping finite geodesic in a normal neighbourhood. [19, Theorem 1] also excludes continuous extensions of the **globally hyperbolic** full cosmologies. Continuous inextendibility of the complete static models is **unchecked**. No globally hyperbolic plane classification follows.

## 5. Primary comparisons

These are equation-level checks of the cited versions, not a priority search or wholesale validation of their derivations.

- [1] Condition 1, PDF pp. 2–3, explicitly includes semiclassical self-consistency and substantially sub-Planckian curvature. [2] §I.C, p. 6, (1.9)–(1.12), uses reduced perturbations and transverse averaging; (3) does neither. [3] §III pp. 7–8, (28)–(35), (37)–(42), supplies local transformation terms and a prescribed-background negative integral, not the residual test. [5] pp. 9, 14–15 specifies a conformal vacuum plus possible radiation, not arbitrary reconstructed matter.
- [6] p. 2, (3)–(5), bounded curvature, and [7] p. 5, Theorem 1, (3.4)–(3.5), complete flat/open slices, two-sided null completeness and independent endpoints, agree on the nonstatic flat cosmologies here: $H/w\to0$ leaves $-2\int H^2/w\,dr$. Neither proves the residual classification. [8] p. 2, (2)–(6), changes slice curvature and scalar potential with causal type, not two anomaly coefficients.
- [9] PDF pp. 2–5, (2), (6)–(7), (10)–(12), (15)–(18): the expanded first tensor gives the stated $12P_f$ for time minus radial; radial null contraction reverses it. Equation (16) places $a_{\rm Nak}$ in the $\beta$ slot **only there**. Matching $+a_{\rm Nak}E_4$ would give $-2a_{\rm Nak}$, matching $2a_{\rm Nak}\bar H$ would give $2a_{\rm Nak}$. Directly, the mixed difference for $-H^{(3)}$ is $4(f')^2 f''$ before multiplication, with $f=\log w$. Do not combine these identifications or adjudicate (15). The $\log f'$ flow is not a sign-changing throat. [10] pp. 5–6 and [21] p. 13 give the action checks in §2 above.
- [12] pp. 7–9, (2.3)–(2.9), (2.16) and pole discussion, p. 11 (2.27)–(2.28): pole regularity fixes their radiation constant to half their counterterm parameter; the closed continuation has $cw_0=1$, hence $Y=0$, unlike (18). [18] pp. 2–3, (6)–(10), assumes a positive action derivative for the focusing inequalities and prints $R=-6H^2(1-q_{\rm dec})$ in (15a), opposite A01's flat scalar. In **A01** conventions only $\beta=0$ reduces here to metric $R-\alpha R^2/6$; do not import divided inequalities across zeros or identify $J$ with a general action derivative.
- **S11b.2.** [16] p. 3730, end §V and §VI, distinguishes quantum corrections from a mandatory smallness prescription; if genuinely small, radically different branches are inappropriate. [20] pp. 1954, 1957–58, (6)–(9), (30)–(38), imposes a particle-free homogeneous isotropic prescription and perturbative expandability. In (9) the long bracket expands to $2HF'-YF$, the last to $X^2$. Comparing with $\Pi/3=X-\alpha(2HF'-YF)-\beta X^2$ in cosmology gives $\alpha=6(\alpha_S+\beta_S)$ and $\beta=-\gamma_S$ **at the reduced equation level**. For the matterless closed branch with positive $\Lambda$, their (35)–(38) gives $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ through first order, and a cosh solution with $C=K$. This is not the unrestricted higher-derivative test. I read both scans visually; SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a` and `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e` respectively.
- **S11b.1.** [17] v1 pp. 13–16, (3.4)–(3.15), has opposite third base component and reduces radiation plus $\Lambda$ at first order, dividing by velocity in (3.8). Expanding the negative correction in (3.12) gives $2\dot a_0\dot a_1=-a_1/(2a_0^3)-\tilde\alpha_3/a_0^6$, unlike the last sign in (3.14). No use of that coefficient here. Journal comparison outstanding, not a claim about the published article.
- **S11a.** No usable full equations for [4] Anderson I, its erratum (D28 2695.2), Anderson II (D29 615), [11] Brown–Cassidy, [14] Fischetti–Hartle–Hu, [15] Starobinsky, or the journal [17]. APS PDF/Harvest returned 403/401; Elsevier PDF/API 403/406. Metadata is not evidence of agreement. [13] is background only, not used. Historical priority remains unchecked.

**Texts opened** (A01 numbers; links in order of reference number): [1. Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2); [2. Flanagan–Wald v2](https://arxiv.org/pdf/gr-qc/9602052v2); [3. Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2); [5. Gao et al. v1](https://arxiv.org/pdf/2308.11040v1); [6. Burwig–Easson v2](https://arxiv.org/pdf/2510.13971v2); [7. Burwig–Easson Theorem 1 v2](https://arxiv.org/pdf/2605.18965v2); [8. Skenderis–Townsend v2](https://arxiv.org/pdf/hep-th/0602260v2); [9. Nakayama v1](https://arxiv.org/pdf/1211.4628v1); [10. Asorey et al. v1](https://arxiv.org/pdf/hep-th/0307187); [12. Hawking et al. v4](https://arxiv.org/pdf/hep-th/0010232); [16. Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf); [17. Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1); [18. Santos et al. v2](https://arxiv.org/pdf/0708.0411v2); [19. Galloway et al. v4, p. 1](https://arxiv.org/pdf/1704.00353v4); [20. Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf); [21. Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5).

## 6. Formal boundary and chronology

I inspected existing `proof_status` records for `anec-m2-iff` and the independent public export paths, not a new build or comparator run. The archive is **publicly accessible**, not merely asserted. The underlying audit trail and historical environment remain internal-only, not independently replayed or authenticated.

1. **11 December 2026 UTC:** project creation 21:48:25, failed audit 84 at 21:51:09 (rc −15, manifest warning), accepted submission 85 at 21:54:43. Plain 67 finished 21:57:51, paranoid 71 at 22:05:24, both accepted, exit 0. Recorded checkers: `nanoda`, `lean-default`, plus `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron` on 71. This order is local evidence, not public statement-first registration.
2. [Report 1](anomaly-classification.review.md) `5f7a3484` identifies earlier `52415e1b` (minor revision, not independently recovered). [First public article](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/anomaly-classification.md), 12 December 05:42:53, hashes to `a0352f9f732453f27e300d1ab804a61826624831644edc5443c1288211faff1a`. [Report 2](anomaly-classification.review2.md) `06a539b9` recommended publication; [3](anomaly-classification.review3.md) `5ebbeaff` and [4](anomaly-classification.review4.md) `5b172218` held that same text. I rehashed the reports; no verdict transfers.
3. **Public backfill** at `8c403a4e258fbed3b7d139e198120925b7c16d23`, 12 December 09:11:40: statement and solution together per public path histories. [Next article](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/anomaly-classification.md), 19:14:16, matches `fd5c12dc` above, followed by the revised bytes reviewed here. No independently established public history for the present digest or pre-backfill chronology.

**Byte checks.** [Challenge.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/Challenge.lean), 260 lines, `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec` (also matches the internal locked text after removing line labels); [Main.lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/src/Main.lean), 6,129 lines, `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`. Both match both internal and [exported receipts](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/receipts.json). Seven inputs including `src/Statements.lean` match the receipt map and [SHA256SUMS](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/SHA256SUMS). [Lean](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/lean-toolchain) `v4.35.0`; [Lake request](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/lakefile.toml), [resolved manifest](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/lake-manifest.json) and reported export HEAD agree at Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` (`inputRev` is `v4.35.0`; eight other packages have full revision pins). [Comparator](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/comparator.json) names `Challenge` → `Main`, `MasterConjecture.m2_iff`, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext`, consistent with the root record. The reported sidecar match does not resolve the earlier warning or authenticate historical dependency bytes. [Replay notes](../proofs.md) are not evidence of a clean replay.

**Definitions.** First 242 lines agree. Challenge 13–64 matches the chart, derivative order, Ricci contraction, Hessian and tensor signs; use the actual definition, not an inference from the variation comment. Lines 103–134 require differentiability and affine acceleration on all reals, nowhere-zero null velocity, componentwise AC competitors on nondegenerate compact intervals with strict future timelikeness almost everywhere, and the whole-line integral. Lines 154–173 impose smooth Lorentz signature by congruence, timelike $dt$, smooth symmetric conserved tensors. Lines 181–221 impose all 16 equations, universal metric/source/curve, `Integrable` before sign, no extra admissibility, residual NEC in every null direction, one smooth map and positive **domain** factor. No matter dynamics or radiation restriction from the unused earlier definitions. The target hole at 258 is not solution code. Challenge 253–254 matches Main 6094–6095; 6099–6114 uses N1 (2621), A3 (4353), H3 (5949) and zero (6066). Only that first conjunct supplies the iff. Partial WEC conjuncts are different. Pointwise strict signs, numbers, scale obstruction, reconstruction, extensions and my calculations are **analytical or numerical, not certified by that conjunct**.

## 7. Dispositions on the reviewed digest

Closed means rechecked locally for A01's restricted reading, not a release decision.

| Request | Disposition |
| --- | --- |
| R1, R10d | Partial: source, definitions, pins, receipts and backfill checked (§6); independent clean replay and historical provenance still open. |
| R2 | A01 numerical abstract, species, counterterm and units checked; keep transfer qualification R10v4P2. |
| R3, R4 | A02-only derivative and proper-image/extension requests stay open there. Analogous A01 checks §§3–4 do not resolve them. |
| R5, R6 | Closed for these witnesses: residual versus tailored matter, all four energy tests, full sphere and separate chart/extension tests (§4). |
| R7, R9 | Keep one FRW synthesis; separate A01 justified by static reversal and global chart cover. No warp or pipeline inference. Abstract wording R10v4P3 outstanding. |
| R8 | Open: human QFT-on-curved-spacetime specialist before submission. |
| R10a, b, c | Attribution and scheme closed as reduced-equation comparison only; flat staticity and homogeneous seam cover checked (§3). |
| R10C1, R10P4, R10P4.1 | Local notation collisions repaired ($\Pi,p,q_0,F,f_R,J$), numbered references and length unit in (17) present. Series template and explicit version pins for [10], [12] remain minor editorial items. |
| R10P1, P2, P3 | Closed as witness results: negative $J$ somewhere, scalar including endpoint smoothness, slab versus patch versus universal cover. No stability or static continuous-extension claim. |
| S01a, b, c, d | a: 18 is a recipe supremum, not maximum; b: full sphere and static limits checked; c: no allegation, no human adjudication; d: contraction inequality only. S01.1–7 respectively a, d, R6, b, R5, R2, c. |
| S10a, b, c | a: distinct scope, synthesis-wide shared reduction and hypothesis map outside A01; b: dictionary, scales and residual supplied, stronger regimes remain open; c: local model theorem, no P05 or replay-method claim. |
| S10d, e | d: distinguish scope of source, coupling, smallness and completeness per R10v4P2–3; e: local notation and citations improved, series alignment remains open. |
| S11a, b, b.1, b.2 | a: primary access gaps; b: closed-slice, Jordan and order comparisons partial; b.1: v1 discrepancy, journal unchecked; b.2: scans checked here, incorporation outstanding (R10v4P1). |
| S12a, b, c | a: this is only the physics role; require independent same-digest correctness report and calculation. b: coordinate check below and public backfill, not full historical replay. c: retain adverse reviews and outstanding specialist gate. |

S10.1–10 map respectively to R3, S10a/R7, S10c/R9, R1/S12b, S12a–c/R8, R2, S10d, S10e, S11a–b and S10c. No sibling approval or automatic transfer.

## 8. Independent executable check

**Command:** `python3 -` with the following block on standard input. Run in isolated Python eval, standard library, no external data. The first part forms fourth-order Taylor jets directly from diagonal metric coefficients in base-first coordinates. The round slice uses stereographic coordinates at its centre, the AdS slice $Z=1+y$; homogeneity permits these choices. The flat warp is normalized locally by constant fibre rescaling. The perturbation variable `r` measures displacement from a sample with `t` equal to the hyperbolic tangent there, not global time. Retaining degree four suffices for the value of the Hessian of curvature. `h` denotes $h_\infty$ in the code; curved `p` is set to one for $\nu=h_\infty$. Cases: (17) with length unit one, homogeneous flat, tuned (20), and homogeneous curved crossing, each with both signs at three rational points. `P,N` are checked against the integrated conservation formula and affine brackets. Printed endpoint potential curvature uses the analytical formula, not numerical differentiation. These exact **sample** checks are not a symbolic proof of the whole family. The final independent midpoint quadrature tests the two ratios in §2 with $T=\sin a$; finite approximations only.

```python
from fractions import Fraction as Q
from itertools import product
from math import factorial
D = range(4)
class Jet(dict):
    def __add__(a,b):
        z = Jet(a)
        for i,v in lift(b).items(): z[i] = z.get(i,0)+v
        return z
    __radd__ = __add__
    def __mul__(a,b):
        z = Jet()
        for i,v in a.items():
            for j,w in lift(b).items():
                if len(i)+len(j)<=4 and v and w:
                    k = tuple(sorted(i+j)); z[k] = z.get(k,0)+v*w
        return z
    __rmul__ = __mul__
    def d(a,i):
        return Jet({k[:k.index(i)]+k[k.index(i)+1:]:v*k.count(i)
                    for k,v in a.items() if i in k})
    def val(a): return a.get((),Q(0))
def lift(x): return x if isinstance(x,Jet) else Jet({():Q(x)})
def series(x,p):                    # (1+x)^p at x=0
    z = term = lift(1)
    for i in D: term = term*x*(Q(p-i)/(i+1)); z = z+term
    return z
r,x,y,z = [Jet({(i,):Q(1)}) for i in D]
def check(e,j,h,p,A,B,t):
    m = h*p; K = Q(j,2); W = 2/(1-t*t) if j else 1
    b = sum((t if i%2 else 1)*(m**i)*power*Q(1,factorial(i))
            for i,power in enumerate([r,r*r,r*r*r,r*r*r*r],1))
    w2 = W*series(b,2/p)
    if not j: f = [e,1,1]
    elif e==1: f = [4*series(x*x+y*y+z*z,-2)]*3
    else:
        u = series(y,-2); f = [(-1)*u,u,u]
    g = [lift(-e)]+[w2*v for v in f]
    inv = [series(a*(1/a.val())+(-1),-1)*(1/a.val()) for a in g]
    C = {(a,i,l): inv[a]*Q(1,2)*((a==l)*g[a].d(i)+(a==i)*g[a].d(l)
               + (-(i==l))*g[i].d(a)) for a,i,l in product(D,repeat=3)}
    def ric(i,l):
        return sum(C[a,i,l].d(a)+(-1)*C[a,i,a].d(l)+sum(
            C[a,a,d]*C[d,i,l]+(-1)*C[a,l,d]*C[d,i,a] for d in D) for a in D)
    U = [inv[i]*ric(i,i) for i in D]; R = sum(U)
    def hes(i,l):
        return R.d(l).d(i)+(-1)*sum(C[a,i,l]*R.d(a) for a in D)
    assert all(not ric(i,l).val() and not hes(i,l).val() for i,l in product(D,repeat=2) if i!=l)
    V = [(inv[i]*hes(i,i)).val() for i in D]; S = R.val()
    M = [a.val() for a in U]; Z = sum(a*a for a in M)
    def res(a,v):
        i = 2*v-2*sum(V)+S*S/2-2*S*a
        l = a*a-2*S*a/3-Z/2+S*S/4
        return a-S/2+e*(A*i/6+B*l)
    a,b1,b2,b3 = map(res,M,V); assert b1==b2==b3
    P = -e*a; N = P+e*b1
    Y = (h*m-K)*(1-t*t); X = h*h*t*t+K*(1-t*t)
    assert S==6*e*(2*X+Y) and e*(M[1]-M[0])==-2*Y
    left,right = ((-2+4*K*(B+5*A),-2+8*K*(B-A)) if j else
                  (-2+4*A*m*(3*h-m),-2+4*B*h*h+4*A*m*(2*m-3*h)))
    assert N==Y*(left+(right-left)*t*t)>0
    tail = 3*h*h*(1-B*h*h)
    assert P==tail+3*Y*(right+(left-right)*(1-t*t)/2)/(2*p)
    fr = 1-e*A*S/3
    return P,N,fr,fr-2*B*X
for j,h,p,A,B in [(0,Q(17,11),Q(7,2),-1,31),(0,Q(1),Q(8,3),3,3),
                  (1,Q(1),Q(1),0,Q(3,2)),(1,Q(1),Q(1),Q(2,7),8)]:
    for e in [1,-1]:
        for t in [Q(-5,7),Q(0),Q(3,5)]:
            P,N,f,J = check(e,j,h,p,A,B,t)
            if not t: print(j,e,'center V,f,J:',e*(P-N/2),f,J,
                            'end Vpp/h^2:',e*p*(3-p))

# Midpoint quadrature in the angle variable (weight cos(angle)^(1+1/p)).
from math import cos, sin, pi, fsum
for n in [256,2048]:
    angles = [(i+0.5)*pi/(2*n) for i in range(n)]
    weights = [cos(a)**(11/8) for a in angles]
    for slope in [4,-2]:
        ratio = fsum(w*(-15+slope*sin(a)**2) for a,w in zip(angles,weights))/fsum(weights)
        print(n,slope,format(ratio,'.9f'))
```

Observed output (slice, base sign, centre potential and multipliers, limiting potential curvature in rate units; then subdivisions, slope and integral ratio):

```text
0 1 center V,f,J: -7940275/29282 2144/121 2144/121 end Vpp/h^2: -7/4
0 -1 center V,f,J: 7940275/29282 2144/121 2144/121 end Vpp/h^2: 7/4
0 1 center V,f,J: 472/9 -15 -15 end Vpp/h^2: 8/9
0 -1 center V,f,J: -472/9 -15 -15 end Vpp/h^2: -8/9
1 1 center V,f,J: 1/8 1 -1/2 end Vpp/h^2: 2
1 -1 center V,f,J: -1/8 1 -1/2 end Vpp/h^2: -2
1 1 center V,f,J: -113/14 1/7 -55/7 end Vpp/h^2: 2
1 -1 center V,f,J: 113/14 1/7 -55/7 end Vpp/h^2: -2
256 4 -13.814814429
256 -2 -15.592592785
2048 4 -13.814814812
2048 -2 -15.592592594
```
