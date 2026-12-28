# R20 · Physical relevance of the Cauchy charts · Cycle 5

<!-- review: physics 1593bded85dfae38154cf9ed55372237f258020cb141b57c61a96b68eed631b5 -->

## Abstract and verdict

**Independent agent verdict: pass for the conditional local-law claims; hold external submission.** [Version 5](cauchy-chart-counterexamples.md), computed SHA-256 `1593bded85dfae38154cf9ed55372237f258020cb141b57c61a96b68eed631b5`. I find no surviving sign error in the throat subtraction. The correct linear coefficients are **1586 and −1824**, not the pair in report 8. The transported scalar vacuum, the finite term in the gravitational action, and the residual source are three different inputs. With the stated split the throat crossing has **positive** subtracted average; the shifted wave gives positive at zero box coefficient and **both signs at one fixed** $\beta=4\alpha>0$. This is not a controlled semiclassical violation.

The effective total has a negative, absolutely integrable contraction on a complete achronal line in each case: $\alpha<0$, $r\ge1$ (throat, residual WEC; neck amplitudes $32/3,16r$); $\alpha=0$, $\beta<0$ (restricted AdS wave, residual NEC only; pulse eigenvalue amplitude $3/2$); and $\alpha\ge0$, $\beta>0$, $15\alpha^2\le\beta^2+\alpha\beta$ (shifted wave, WEC even on the full conformal domain; simple amplitude $3\beta/(4\alpha+2\beta)>9/11$). All fail the $9/11$ amplitude and $10^{-2}$ relative Hessian tests separately. Each root chart admits incomplete null rays and an extension. The full throat is complete, the full shifted domain is not. Neither a comparator receipt nor this report is peer review. I used no concurrent review.

## 1. Scope, notation and requests

Equation numbers without a source refer to v5; [1]–[10] follow its numbering. Quantities are in curvature units unless explicitly restored. The normalizations of the two affine measures need not agree; a positive affine rescaling changes magnitudes, not signs.

| Symbol | Meaning |
|---|---|
| $G,Q,D$ | Einstein-side effective total, local term (1), residual $G-Q$ |
| $Q_{\rm vac},Q_{\rm grav},\mathcal M$ | specified vacuum stress in curvature units, finite gravitational term on the right, $G-Q_{\rm grav}$ |
| $R,M,J_R$ | scalar curvature, mixed Ricci tensor, mixed Hessian of $R$ |
| $n,k,\lambda,\mathcal I$ | null test vector, chosen tangent, its affine parameter, integral of the indicated null contraction |
| $\alpha,\beta,B_*,c$ | signed length-squared coefficients, larger absolute coefficient, common scalar/spectral ceiling |
| $f,F$ | $1-\alpha R/3$, restricted Schouten null factor |
| $A,r,\mu,x,b,K$ | $-\alpha,\beta/A,\sqrt{8/A}$, proper normal distance, throat slice radius, $b'/b$ |
| $w,Z,S,X,Y$ | $\log\cosh(\mu x),3/2+w,e^{-2w},K^2-b^{-2},K'+b^{-2}$ |
| $E,p,\mathcal N$ | throat residual density, normal pressure, normal-minus-slice entry divided by $AS/b^4$; hats use that same divisor |
| $s,v,\xi,y,U,h$ | wave null coordinates, transverse coordinates, inverse multiplier and pulse |
| $L,B_0,\xi_*$ | AdS radius, static inverse-multiplier part, flat join |
| $\chi,\ell,Z_D,b_D,t_D,\delta$ | $\xi+h,d\chi,U^2,\kappa^2,\tanh\chi,\beta-3\alpha$ on the shifted wave |
| $\psi,\mathcal V,\Phi,V_{\rm phys}$ | reconstructed scalar and potential, then their physical normalizations |
| $n_0,n_D,n_1,\alpha_0,\ell_P$ | real scalar, Dirac, vector counts, half-action finite coefficient, Planck length |
| $a,H,\tau_F,\Omega_{\rm fl}$ | Friedmann scale factor, expansion, proper time and the first quantity `Om` in A09b (5) |
| $q_x,g_1,L_1,K_1$ | dimensionless normal coordinate, $\sqrt{E+p}$, its log derivative and the log derivative of $b$ in $q_x$ |
| $\tau_c,\tau_b$ | offset transition ratio and $\alpha/(\beta-\alpha)$; neither denotes a time |

**Requests on this digest.** No mandatory change to the chart theorem or split algebra.

- **R20v5P1 · minor, optional, §§4.1–4.3:** give the physical scalar normalization as well as the stress conversion. The quartic in §2 below is a dimensionless physical coupling, not the numerical coefficient of the gravitationally normalized field. Retain the distinction between the slice curvature radius and a static area radius.
- **R20v5P2 · optional, §4.4:** the throat vacuum alone has a strictly **negative** crossing average in the chosen prescription, in contrast with $\mathcal M$. The short proof and a state-constant sensitivity test are below. They are analytical observations of this review, not additional v5 or Lean claims.
- **R20v5P3 · open release gates:** require the other independent role on these exact bytes, clean external replay and resolution of provenance limitations, and a **human specialist in quantum field theory on curved spacetime before submission**. Keep historical disagreements visible. No older recommendation or synthesis disposition substitutes for those checks.

## 2. Stress, sources and scales

### 2.1. Trace, counts and scheme

Tracing (1) gives $\operatorname{tr}H^{(1)}=-6\Box R$, $\operatorname{tr}H^{(3)}=R^2/3-\operatorname{tr}M^2=E_4/2$ for vanishing Weyl tensor. Thus the trace is $\alpha\Box R-\beta E_4/2$, not a prescription for the entire state-dependent tensor. With light speed and $\hbar$ one, $\ell_P^2=G_{\rm N}$ and physical stresses are the displayed ones divided by $8\pi G_{\rm N}$. In [5] the positive $3H^4$ is **minus** our $H^{(3)}_{tt}$. The inverse-metric variation of the full $R^2$ integral per volume is $-H^{(1)}$; the action with **half** coefficient $\alpha_0/2$ gives $+\alpha_0H^{(1)}$ on the stress side. Hence

$$
\frac{(\alpha,\beta)}{\ell_P^2}=
\frac{(n_0+6n_D+12n_1,\ n_0+11n_D+62n_1)}{360\pi}-(48\pi\alpha_0,0).
$$

For a coefficient of the full integral without the half, the shift would be twice as large. In [1], two Majoranas count as one Dirac, and the vector **box** weight is $-18$, not the Euler weight. The decrease $30/(360\pi)$ per vector is **emulated** by increasing $\alpha_0$ by $n_1/(576\pi^2)$; to **compensate** that switch instead decrease it by that amount. The net local law may then be unchanged while the field/gravity assignment changes. [11] is an independent check of both vector conventions, not grounds for copying a Euclidean action sign.

For the scalar-only sector $\beta=n_0\ell_P^2/(360\pi)>0$. Equations (16)–(17) require $\alpha_0=(1-\alpha/\beta)n_0/(17280\pi^2)$. The unshifted scalar prescription $\alpha=\beta$ misses both positive-$\beta$ families here. No nonnegative counts in this dictionary realize the negative corner, regardless of an $R^2$ shift.

- Throat: $\alpha_0=(1+1/r)n_0/(17280\pi^2)$. In Planck units $b(0)^2=n_0/(1280\pi r)$ and $\mu^{-2}=n_0/(2880\pi r)$. Neck $|R|\ell_P^2=3840\pi r/n_0$, $|R^x{}_x|\ell_P^2=5760\pi r/n_0$. Thus $n_0>5760\pi r$ is necessary and sufficient for **both of these local numbers** to fall below one, not for semiclassical control. The density tends to zero; WEC is not a uniform floor.
- Corner: $L^2=2|\beta|$, $|R|\ell_P^2=6\ell_P^2/|\beta|$ on the AdS portion. The chart-unit pulse half-width and transverse transition width are not proper lengths. The unit-frame pulse term at its crest is $-4U/e$, arbitrarily large even at fixed $L$.
- Shifted wave: at $\alpha=0$ the squared central transverse scale and the central scalar in Planck units are $n_0/(180\pi)$ and $1080\pi/n_0$; at $\beta=4\alpha$ they are $n_0/(120\pi)$ and $720\pi/n_0$, with $\alpha_0=n_0/(23040\pi^2)$. No finite $n_0$ controls the two ends. In the $+12$ prescription, pure vectors without a finite term would give $\beta/\alpha=31/6$ inside the wave sector. That coefficient match alone constructs no Maxwell state. The scalar-only table in v5 must not be extended to it: a **zero** finite tensor would obey all four conditions, not fail them.

### 2.2. Realization is a separate question

For the two spacelike gradients the kinetic norms are $E+p$ or $Z_DN_D$. With the potentials of §4.1, conservation implies the Klein–Gordon equation because the gradients do not vanish. These are engineered minimally coupled classical fields, distinct from the conformally coupled quantum scalars. For the throat the smooth potential in v5 is on the attained **open** field interval only. In the shifted case $\psi\sim 2\sqrt\delta\,\operatorname{sgn}(\chi)\sqrt{Z_D}$ covers the real axis and $\mathcal V\sim-\psi^4/(16\delta)$. In ordinary field units $\Phi=\psi/\sqrt{8\pi G_{\rm N}}$, $V_{\rm phys}(\Phi)=\mathcal V(\sqrt{8\pi G_{\rm N}}\Phi)/(8\pi G_{\rm N})\sim-[\pi G_{\rm N}/(2\delta)]\Phi^4$. For the two scalar tunings above the coefficient magnitudes are $180\pi^2/n_0$ and $720\pi^2/n_0$. No continuation outside the range can bound this potential below. That is not a linear stability calculation.

At the corner one can choose a neighborhood straddling $\xi_*$ at $s>3/2$, with fixed interior negative $v$. The null cone tangent to constant $\xi$ spans its three-plane, and each null contraction of a canonical scalar is a square. Its vanishing forces a field depending only on $\xi$. Constant data in the flat tail with $\mathcal V'=0$ give the locally unique constant solution of $B_0^2\psi''-2B_0B_0'\psi'=\mathcal V'$ since $B_0\ge1$ and the potential is smooth. This contradicts $N_\xi>0$ just inside the transition. Only the **single smooth canonical on-shell scalar** is excluded. Without an actual realization $D$ is always a residual.

### 2.3. Can the proposed vacuum be transported?

Yes on the stated domains, conditional on the free-field choice. For the throat, $e^\zeta(\sinh T,\cosh T\,\mathbf n)$ maps the full slices onto $|\mathbf X|>|X^0|$; the flat metric there pulls back with factor $e^{2\zeta}$ relative to the conformal product, giving physical multiplier $b e^{-\zeta}$. Increasing $T$ is future directed. A causal path between exterior points cannot visit $J^+(0)$ by the future endpoint, or $J^-(0)$ by the past endpoint. The planar cut $X^0+X^3>0$ is also causally convex by monotonicity. One should not choose a second state by treating the time-reversing planar conformal map as future preserving. For the shifted wave the full flat domain is Minkowski space and the lens is causally convex by the cap signs below.

Restrict first: extending compact tests by zero and restricting the fundamental solutions works because a causal connection between two interior points cannot leave these domains. Global hyperbolicity gives uniqueness. On each domain the identity to the rescaled metric is onto, with positive smooth multiplier $\Omega$ and compatible orientations. The field weight one gives $W_g=(\Omega^{-1}\otimes\Omega^{-1})W_\eta$; the two volume forms give a factor $\Omega^3$ per test, preserving positivity. [9] gives the field equation, commutator and microlocal transport, **not** a stress theorem. No completeness or uniform lower bound on $\Omega$ at a missing end was used.

In [4] (28) the *mixed* stress has the flat term times $\Omega^{-4}$ and the anomalous part $-2\beta_{\rm UO}\bar H-\gamma_{\rm UO}\bar I/6$. With zero flat vacuum stress, $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$, the result after normalization is $Q_{\rm vac}=-\beta(H^{(3)}+H^{(1)}/6)$. No null projection, dropped derivative, trace-only inference or excited-state construction is needed. For an interior point, extend a compactly cut off $\log\Omega$ by zero and exponentiate. The two-point functions and metric jets agree locally, sufficient for the same local point-splitting prescription with the same finite terms. This supplies neither a boundary state nor a preferred vacuum for all observers. The gravitational term $(\beta-\alpha)H^{(1)}/6$ does **not** arise by changing the state.

**Sensitivity check, not a state existence claim.** The free traceless term in [1] (3.3) would add normal pressure $p_c/b^4$ and density $p_c/(3b^4)$ in these units. If appended to the field stress at fixed geometry and gravitational coefficient, the residual needed to compensate would change by its negative. The original $E,p$ decay faster than $b^{-4}$: positive $p_c$ would spoil residual NEC in the tail and negative $p_c$ would give pressure asymptotically three times density, spoiling DEC. The positive minimum of $b$ supplies no horizon argument for setting $p_c=0$. The specified flat input, not conservation alone, excludes this extra term in v5.

### 2.4. Subtraction and averages

**Throat, R20v4P2b.** Direct contraction of the warped metric gives normal and slice Ricci entries $-3b''/b$ and $2(1-b'^2)/b^2-b''/b$, scalar Hessian entries $R'',KR'$ and differences $-2Y$, $2(R''-KR')+4RY$, $-4XY$ for $G,H^{(1)},H^{(3)}$. The density is minus the mixed slice entry. The independent metric calculation in §7 gives, with no use of (4) as input,

$$
32N_{\rm th}=-77+1586w+1236w^2+248w^3+S(96-1824w-1664w^2-384w^3),
\qquad N_{\rm th}=\mathcal N[G-AH^{(1)}/6].
$$

In (4) the linear coefficients of $32\widehat p$ at formal $r=0$ are $924,-672$; those of $32\widehat E$ are $662,-1152$. This independently rejects **1509, −1728** in [report 8](cauchy-chart-counterexamples.review8.md#what-the-conformal-state-actually-yields). No wedge theorem at zero was used. Multiplying by $e^{2w}$ yields $19-392w+2590w^2+(16216/3)w^3+\cdots$; the quadratic discriminant is $-43176$, and coefficients of degree $j\ge4$ scaled by $j!/2^j$ exceed or equal $793j-77$. Thus $N_{\rm th}>0$. Since $N_G=\mathcal N[G]=-(1+Z)Z^2/4<0$,

$$
\mathcal N[\mathcal M]=(1+r)N_{\rm th}-rN_G>0,
\qquad \mathcal I[\mathcal M]=\int (AS/b^5)\mathcal N[\mathcal M] dx>0.
$$

This uses $d\lambda=b\,dx$ and $k^x=1/b$. Exponential decay gives absolute convergence term by term. At the neck $N_{\rm th}=19/32$, $N_G=-45/32$, $\mathcal N[AH^{(3)}]=10$, hence $\mathcal N[Q_{\rm grav}]=-2(1+r)$ and $\mathcal N[Q_{\rm vac}]=-8r$. The subtracted density there is $-(37+28r)/16$ after normalization. The subtracted pressure minus density has leading term $-(31+32r)w^3/4$. These confirm both the integral and the distinct pointwise tests.

**Additional check, R20v5P2.** The crossing derivative $dR/d\lambda$ vanishes at both infinities and $H^{(3)}_{kk}=2XG_{kk}$. Consequently

$$
\mathcal I[Q_{\rm vac}]=\beta\!\int(R/3-2X)G_{kk}\,d\lambda
=4\beta\int (Z+1)(Z-2) S^2 b^{-5}\,dx<0.
$$

Indeed $(Z+1)/Z^5$ decreases, so replacing it by its value at $Z=2$ bounds the signed integral from above on **both** sides of the sign change. With $q_x=\mu x$, $w\le\sinh^2(q_x)/2$, $\int S\,dq_x=2$, $\int S^2\,dq_x=4/3$. Therefore $\int (w-1/2) S^2\,dq_x\le-1/3$. This is not an inference from a single neck value. It distinguishes the vacuum from the positive subtracted sum and from the negative effective total.

**Shifted wave, R20v4M3b/P2a.** With one index raised, $\ell^2$ squares to $Z_D$ times itself, $ds^2$ squares to zero and their products vanish. Retaining the null block is essential. The null projection of $H^{(1)}$ is
$$
(24b_D-72Z_D)\ell(n)^2-48b_Dt_Dh''(n^s)^2.
$$
In $D$ the net $ds^2$ coefficient is $2t_Dh''[1-(4\alpha+2\beta)b_D]=0$; (14) and $d\rho_D=Z_DdN_D-N_DdZ_D/2$ follow. On the sheet multiply $ss$ by $Z_D$ and use $(Z_Dt_D)'=(2Z_D-b_D)h'$ in $s$. This checks (18) **without** first integrating the scalar-curvature Hessian:
$$
\mathcal I[\mathcal M]=12\int[(\beta-\alpha)(Z_D-b_D)-\alpha b_D](Z_D-b_D)h'^2\,ds.
$$
The contractions have compact pulse support. $\mathcal I[G]=-2\int U_s^2ds<0$; $\mathcal I[Q_{\rm grav}]<0$ because $36Z_D-24b_D>0$ and $\beta>\alpha$.

- At $\alpha=0$, $\mathcal I[\mathcal M]>0$ since $U_s^2=(Z_D-b_D)h'^2$ is positive on an open set. Remove $\mathcal I[D]=4\beta\int Z_D^2h'^2 ds$. With $y_*=Z_D/b_D$ the vacuum kernel becomes $b_D(4y_*^2-12y_*+6)$ against $h'^2ds$. At $\xi=0$, $1\le y_*<3/2$ gives a negative integral; at $-2$, $|\chi|>3/2$ gives $y_*>3$ and positive. This is the **vacuum-only** contrast.
- At $\beta=4\alpha>0$, the **subtracted sum** has bracket $\alpha b_D(3\sinh^2\chi-1)$. The strict inequalities $1/e<\log(3)/2<1-1/e$ make its integral negative at zero and positive at $-1$, **on one geometry at one tuning**. Switching to the other tuning changes the metric scale. At $s=\xi=0$ the pointwise subtracted and vacuum $ss$ entries coincide and equal $[2+8(\beta-\alpha)b_D]t_D h''<0$ for the whole sector. Positive integrated sign is not pointwise NEC.

## 3. Pointwise tests, cutoffs and extensions

### 3.1. Global signs

Entries in order **NEC/WEC/DEC/SEC**. `N` requires only one violation; `?` means the physical decomposition is not supplied. The three rightmost columns are limited to (17) with the stated inputs.

| Domain | $G$ | $Q$ | $D$ | $Q_{\rm vac}$ | $Q_{\rm grav}$ | $\mathcal M$ |
|---|---|---|---|---|---|---|
| Throat, planar and full | N/N/N/N | N/N/N/N | Y/Y/iff $r\ge r_*$ /N | N/N/N/N | N/N/N/N | Y/N/N/N |
| Corner lens and larger sign domain | N/N/N/N | N/N/N/N | Y/N/N/N | ?/?/?/? | ?/?/?/? | ?/?/?/? |
| Corner full conformal domain | N/N/N/N | N/N/N/N | N/N/N/N | ?/?/?/? | ?/?/?/? | ?/?/?/? |
| Shifted lens and full domain | N/N/N/N | N/N/N/N | Y/Y/N/N | N/N/N/N | N/N/N/N | N/N/N/N |

Every original chart has a point with $Q_{kk}\le G_{kk}<0$ by integrability, negative total average and residual NEC. This excludes even SEC by a timelike limit, and the failures persist in all enlargements containing those points. For a type-I source with pressures $(p_\perp,-\rho,-\rho)$, NEC requires $p_\perp+\rho\ge0$, WEC also $\rho\ge0$, DEC also $p_\perp\le\rho$, SEC requires NEC and $p_\perp\ge\rho$.

- In (4) pressure is positive. For $r=1$ the decreasing exponential coefficient vanishes between $.27$ and $.28$. On the first sign branch the cubic lower bound followed by the $6/25$ tangent yields a positive quadratic (discriminant $-3762767559/10^8$); on the other, multiplying by $(1+w+w^2/2)^2$ and translating by $.27$ yields positive coefficients. Increasing $r$ increases the density. The cubic tail excludes SEC. For DEC the $r$ slope in $\widehat E-\widehat p$ is $4(1+w)S$; §7 derives both remaining polynomials. The $w^{-2}$-scaled stationary numerator is strictly increasing: coefficients before division begin $-1389,-3868,-2590,3000$, then are positive by the draft's bound. Its one zero gives the global maximum, not a sample. The Taylor majorant uses $(1.46/21)/(1-1.46/22)<16/210$. Both bounding polynomials are negative on the short bracket, the first increasing and second decreasing, so the outward mix in §7 gives $8.450481829344\le r_*\le8.450481833516$. Equality passes. At $r=2$ the neck passes, yet $w=1/2$ gives $-12+2/e<0$.
- In (10) the null Jordan block contributes the overlap term $-4\beta h''B_0''$ in (11), not zero in general. In the wave region $D=3g/(2L^2)$ has **negative density**. Near the static flat join $B_0''/B_0'^2\to\infty$, so $N_\xi>2p_\xi$ and SEC fails. On the shifted wave $\delta>0$; the completed square (15) gives WEC including equality, and its vertex is attained in the lens at the positive-$\alpha$ threshold. For smaller ratios just above three it gives negative density, not a no-go for other profiles. $Z_DN_D-2\rho_D$ equals $-(4\beta+6\alpha)b_D^2$ at $\chi=0$ and grows as $2\delta Z_D^2$ far out; both tests are inside the lens.

### 3.2. Joint amplitude and derivative attack

The ceiling is on $|\alpha R|$ and **each real** $|\beta\lambda_{\rm Ric}|$, not a curvature norm. Test $B_*|(\nabla^2R)(e_i,e_j)|\le10^{-2}|R|$ simultaneously for every pair in the diagonal throat or $U$-scaled Cartesian wave frame, including zero Hessian at zero scalar. Where defined this requires relative lengths at least $10\sqrt{B_*}$. It is not invariant under arbitrary boosts. With Schouten restricted to $\nu g$ plus rank at most one, the null identity is $D_{nn}=F R_{nn}-(\nabla^2 f)_{nn}$, $F=f-4\beta\nu$; this does not license dividing by $F$ at its zeros.

1. Throat: $(Z-1+u_c)e^{-2w}/Z^2$ decreases for $u_c=0,r$, giving minima $-23/9$ for $f$ and $1-64(r+1/2)/9$ for $F$; both cross zero. Proper scale $\mu^{-1}=\sqrt{A/8}$, $R''(0)=16\mu^4/9$, $B_*|R''/R|(0)=32r/3$.
2. Corner lens: $f=1$, $F=1-L^2B_0'^2$ has minimum zero. The pulse with $R=-12/L^2$ has constant scalar yet a nilpotent curvature contribution. At the crest $h^{(4)}/h''=6$ gives the frame-component rate $6U^2-2U/e$ for $2Uh''$; the sampling scale is $1/U$ per chart unit, not a scalar Hessian bound. **R20v4M3a:** at fixed $s>3/2$ take interior cap midpoints. The static transverse unit vector $B_0\partial_\xi$ is geodesic, so the component is $B_0^2R_{\xi\xi}+B_0B_0'R_\xi$, unaffected by where $v$ is chosen. With $\epsilon=\xi_*-\xi$, $R=e^{-1/\epsilon}\epsilon^{-2}$ times a smooth function tending to $6e/L$; the relative ratio before multiplying by $B_*$ is asymptotic to $\epsilon^{-4}$. Equivalently a finite relative bound on this finite proper interval would propagate zero flat-end data back to nonzero AdS curvature, impossible. This join alone fails any finite such bound.
3. Shifted wave: $3\beta b_D>9/11$ iff $5\beta>12\alpha$, ensured by $\beta>3\alpha$. The repeated eigenvalue $3b_D-2Z_D$ is unbounded below. At generic pulse points subtracting the only possible triple eigenvalue leaves rank two, not one. The minima of $f,F_\ell,F_s$ are $1-2\alpha b_D,1-2\alpha b_D,2\alpha b_D$, respectively. $F_s$ vanishes identically for $\alpha=0$. The transverse Hessian is $Z_D(24b_D-36Z_D)$, with central relative test $2\beta b_D$; at $Z_D=2b_D$, $R=0$ yet $\Box R=-24b_D^2$. The end rate $|\nabla R|/|R|\sim 2\sqrt{Z_D}$ diverges.

After the gravitational subtraction, the Ricci divisor $1+(\beta-\alpha)R/3$ has throat minimum $1-32(1+r)/9$ and on the shifted wave has no lower bound. It can remain positive **along the negative shifted axis** ($R>0$ there because $\cosh^2h<2$), without being positive globally. No propagator, ghost or stability test follows. Scaling the coefficients down at fixed ratios sends characteristic curvatures up, not toward a regular perturbation of a fixed Einstein solution. Increasing species count does not repair the coefficient-scaled failures. No general derivative-only exclusion, or universal optimum at $9/11$, follows.

### 3.3. Chart, line and extension are different claims

- For (2), $b(0)\le b\le b(0)+|x|$ gives the entire $\zeta$ axis. The planar speed bounds give endpoints at finite time and $|d\zeta|<d\tau$ forbids timelike shortcuts. The crossing costs $b\,dx$ and has $G_{kk}=-2Y/b^2<0$ with integrable tails. A fixed-$x$ slice null ray instead has finite past length proportional to $\int_{-\infty}^0 e^\tau d\tau$. Full $\mathrm{dS}_3$ slices retain the crossing at fixed angle and $T=\zeta$; $|d\zeta|<dT$ rules out shortcuts and compact angles and bounded speeds give Cauchy endpoints. For every geodesic, the $b^{-2}$ fiber clock and normal speed are bounded on finite affine intervals by the positive floor and $(dx/d\lambda_g)^2=\varepsilon_g-C_H/b^2$. The smooth normal ODE continues with the complete fiber geodesic. This proves all-type completeness on $\mathbb R^2\times S^2$, not the planar root.
- In (6), for negative $j$ use $a_c=d^2/(m_c-j)$ and for positive $j$ use $a_c\ge2j$ in the slope bound. The chain term $C_dd_s\le0$ and $d_\xi^2\le4d$ give monotone $v-h_\pm$. Thus the lower clearance cannot shrink in the future and the upper cannot shrink in the past. Bounded $\sigma$ at the relevant end controls $s$ and the logarithmic ratio; the bound $\sqrt{2\Delta s\Delta v}$ on transverse variation gives interior endpoints. Strict increase also holds for nonzero future vectors with $ds=0$. These are proper open images, not proper maps into Minkowski space.
- On the $v=0$ sheet the affine cost is $U^{-2}ds$, infinite both ways; $2UU_{ss}$ has compact support and integrates to $-2\int U_s^2ds<0$. A timelike curve must strictly change $v$, even on either full conformal domain. In both lenses fixed-$s$ generators hit caps at finite cost. These caps are removable. In the corner, the larger NEC region is not globally hyperbolic: both diamond legs have squared separation $\xi_j^2-1<0$ but no limit in the region. At $s=0$ **every** $\xi>\log 2$ gives a strictly positive bracket multiplying $-2/e$ in (11). So the natural full GH continuation loses residual NEC immediately across this transverse cut, not merely from passing a cap. On its escaping ray $t=s,z=0$, $Y_0=C-s$ in the past, $W'\to2C$, $Z^0\to-L$; an exact AdS neighborhood on the positive-$W$ side permits local continuation. No global sign, completion or achronality result in further gluings follows.
- On full (12) straight null images with nonconstant $\xi$ reach both ends at finite physical affine cost with $R\to-\infty$. Constant-$\xi$ images are complete. A connected equal-dimensional $C^2$ spacetime containing the domain as a proper open subset would have a finite-affine null exit: signed short geodesic steps in four independent null directions have nonsingular endpoint derivative at zero and $C^1$ dependence; the broken-null equivalence classes are open. A first exit on a finite chain contradicts either scalar divergence here or null completeness on the full throat. This checks **inextendibility in that class only**, not completeness in the shifted example or inextendibility of any original chart.

## 4. Separate journal leads — not claims of v5

**A07i.3d, endpoint smoothness.** At fixed finite $r\ge1$, as $q_x=\mu x\to+\infty$, (4) gives
$$
g_1=\sqrt{E+p}=\mu^2\sqrt{31A/4}\,e^{-w}w^{-1/2}(1+O(w^{-1})).
$$
The remainder comes from a rational function of $w$ and exponentially small terms under a square root with nonzero limiting factor; its derivatives can be expanded termwise. Thus the endpoint $\psi_+$ is finite, $\psi_+-\psi\sim g_1/\mu$, $L_1=\partial_{q_x}\log g_1=-1-1/(2w)+O(w^{-2})$, $K_1=\partial_{q_x}\log b=1/w+O(w^{-2})$, and their first derivatives are $O(w^{-2})$. From the scalar equation $\mathcal V_\psi=\mu g_1(L_1+3K_1)$,
$$
\mathcal V_{\psi\psi}/\mu^2=L_1^2+\partial_{q_x}L_1+3K_1L_1+3\partial_{q_x}K_1=1-2/w+O(w^{-2}).
$$
Reflection handles the other end. The potential and first derivative tend to zero, the second to $\mu^2$; continuation by $\mu^2(\psi-\psi_\pm)^2/2$ beyond each endpoint is $C^2$. The second-derivative difference quotient against $\psi-\psi_\pm$ diverges in magnitude because $1/w$ dominates the exponentially small gap. Hence no $C^3$ continuation there for this canonical reconstruction. This does not invalidate smoothness **on** the open range or exclude other sources.

**A07l.6/.6a, complete lines and transition.** On the full shifted wave all complete null images have constant $\xi$. If $ds=0$ they are $v$-generators with zero null contractions for all displayed tensors. Otherwise normalize by $s$ and write $dy/ds=m_y$, $dv/ds=m_y^2/2$. The contraction and affine measure in (18) are unchanged: $\ell(n)=h'$, $ds(n)=1$ for the flat tangent and there is no $v,y$ dependence. Straight flat null images are achronal. In fact on either lens $U$ has a positive lower bound, so two-sided completeness requires the entire flat affine axis. Bounded $v$ forces constant $v$, hence constant transverse coordinates; the cap limits force $v=0$, and $\xi<\log2$ is necessary and sufficient.

Write $\langle\cdot\rangle$ for averaging with normalized $h'^2ds$ and $z_h=\sinh^2(\xi+h)$. For $ds\ne0$, the sign of (18) is that of $\langle z_h^2\rangle/\langle z_h\rangle-\tau_b$. The denominator is strictly positive and the quotient continuous and coercive; its minimum $\tau_c$ is attained. A rigorous coarse bracket is
$$
1/(128e)\le\tau_c\le\sinh^2(1/(2e))<1/25.
$$
For the lower bound use $\langle z_h^2\rangle/\langle z_h\rangle\ge\langle z_h\rangle$, pulse symmetry, and Cauchy–Schwarz on $[0,1]$: the unnormalized numerator of $\langle z_h\rangle$ on this half is at least $(\int_0^{1/e}|\xi+v_h|dv_h)^2\ge1/(16e^4)$. Its mass is at most $8/e^3$ since $|h'|\le 2\max_{z\ge1}z^2e^{-z}=8/e^2$. For the upper bound take $\xi=-1/(2e)$ and bound the quotient by the maximum $z_h$ there. The final strict inequality follows from $1/(2e)<3/16$ and the series for $\sinh$. No minimizer has $\xi\ge\log2$ since there $z_h\ge9/16$.

Thus below transition all non-generator complete lines give positive subtracted averages; at equality the minimum is zero; above it both signs occur, even in the lens (use arbitrarily negative offsets for the positive sign). Full-domain generators remain zero. The samples in §7 do not prove the threshold decimals, uniqueness or the number of sign intervals.

## 5. Primary texts, overlap and request dispositions

I opened the passages below. These are comparisons of conventions and hypotheses, not priority or independent derivations of quantum renormalization.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=5), pp. 5, 7–11, (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10): de Sitter slicing, finite-width $p'+3K(p+E)=0$ and quadratic pressure already occur. The state constant, regular horizon, negative-state-constant cutoff concern **neglecting the anomaly**, and supersymmetric zero box choice in (3.9) are not assumptions of (2). The vector sign is in (3.8).
2. [Mehdizadeh–Ziaie–Lobo v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4, (5)–(8) and following sentence: static spherical areal coordinate and shape function, classical stress set to zero; not a de Sitter slice radius or residual reconstruction.
3. [Ayón-Beato–Hassaïne v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5, (16)–(20): the transverse translation removes both mixed and squared first-derivative terms and their profile is $-2C_0''Y_0$ because it enters with a minus sign. Null $\partial_{\tilde v}$ does not imply null $d\tilde v$: the inverse entry is $-2C_0''Y_0^3/L^2$. Their nonminimal scalar equations are not (11).
4. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 3–4, (2)–(7); pp. 7–8, (28)–(35), (37)–(38); p. 10 §V; [rendered tensors](https://ar5iv.labs.arxiv.org/html/0910.5925#S3.E28). Mixed versus covariant weights and signs checked in §2.3. Their Ricci formula agrees with (8) at $\log\Omega=-\log U$. Their example drops cubic terms in a localized deformation and does not impose self-consistency; their transformation before that truncation is what is needed here.
5. [Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13, (2.5a–c), (2.7)–(2.15): the flat RW conformal-vacuum density, weights and gravitational action give §2.1, not a state on these charts. Their effective coefficients (2.15) are not v5's coefficients.
6. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3, (1), Condition 1 and discussion: ordinary plus induced stress, complete achronal geodesic and semiclassical applicability well below Planck curvature. Strict negativity sidesteps zero-case conventions. No inference from $G$ alone or from an uncontrolled matter split to their physical conjecture.
7. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), §2 pp. 9–11 after (2.9), (2.10)–(2.13): order reduction by iteration and subsequent perturbatively expandable branch selection, not unrestricted treatment as an exact higher-derivative equation. No use of a later radiation coefficient.
8. [Bachelot v3](https://arxiv.org/pdf/1601.03682v3#page=30), §VII pp. 29–31 (VII.2)–(VII.7): reverse line-element sign; his stress is $\bar R\bar g/2-\overline{\mathrm{Ric}}$. For $b_H^2=x^2+a_H^2$ in v5 signs $Y=-2X=2a_H^2/b_H^4$, $R=0$, $G_{kk}=-4a_H^2/b_H^6$. Thus $D_{kk}=(1+2\beta X)G_{kk}<0$ sufficiently far out for every fixed pair. A close full-slice precedent with negative total, not the same residual sign.
9. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=3), pp. 3–4 Definitions 1.1–1.2, CLoc; pp. 6–9 (1)–(3), Lemmas 2.1–2.4: orientation-preserving and time-orientation-preserving conformal embeddings of globally hyperbolic domains, $-\Box+R/6$, weights one and three. The additional causal-convexity checks in §2.3 avoid assuming propagator restriction to arbitrary open subsets.
10. [Chamblin–Gibbons v3](https://arxiv.org/pdf/hep-th/9909130v3#page=2), pp. 1–2 (2.1)–(2.4), (3.1)–(3.2): with $v_{\rm CG}=2V_w$, $H_w=2\chi h''$, $\partial_{r_w}=U\partial_\chi$ and $A_{w,r_w}=-Ut_D$, their homogeneous wave operator in four dimensions gives $-4Z_Dt_D h''$, not identically zero. Same wall-wave form; the extra local tensor is essential.
11. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–8 (2.3)–(2.11), p. 11 (2.27)–(2.28): explicit Dirac count and two vector weights; their finite Euclidean counterterm is assigned to matter. Analytic continuation from the four-sphere equator gives closed de Sitter, not this spacelike warped product.
12. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2#page=2), pp. 2–3 (6)–(8), (15a): metric Jordan-frame Hessian and Ricci multiplier, separate perfect-fluid focusing inequalities, opposite displayed flat scalar sign. Their $f'(R)$ division is not a license to divide by a vanishing factor or discard the $\beta$ term.
13. J. Z. Simon, scanned originals [1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI; [1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), p. 3314 (26)–(29); [1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6), p. 1958 (33)–(39). Perturbative constraints select a branch when the corrections are to stay small; the flat vacuum constraint and the reduced Friedmann cosmological-constant shift are not direct theorems about our inhomogeneous profiles. No nonperturbative stability conclusion imported.

**Precisely unchecked:** the APS PDF endpoints for [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) and [published Parker–Simon](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) returned HTTP 401. [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) returned metadata only. No equation-level historical priority, published radiation-sign comparison or clearance based on these sources.

### Overlap and revision-specific rechecks

SHA-256 prefixes identify the local revisions checked, not older filenames in a register.

- [A02](small-curvature.md) `e71d079ad9bf`, §§3.2–3.3, 4.1, 7.2, 7.4, 8: same lens, different pulse. In **A02's own notation**, $1/4<\gamma<d/3$ gives $P\sim(24\gamma-6)F^2>0$, $Q\sim-(4d-12\gamma)F^2<0$ for sufficiently small positive $F$, with $L<0$. Multiplying its divergence equation by $U=e^{-2W}$ gives $F\partial_F[U(H_\eta+P)]=-3UAP\le0$ from zero, so $H_\eta\le-P\le0$. Density thus bounds the absolute diagonal pressures; adding nonnegative null dust preserves DEC. Its §7.2 even provides an inverse scalar plus dust. The transverse relative Hessian tends to one in its coefficient units. [Root](../proofs/anec-wgh-full/Challenge.lean#L271) `7076a5525346` / Main `af321310a20b`, receipts 139/140, has **NEC only** for every $c>0$, $\alpha<0$, $\beta>3|\alpha|/4$. R20 adds a certified WEC throat of different type, not the first analytical WEC construction or a small-and-slow witness.
- [A09b/R19](frw-classification.md) `e26a754dad89`, §§2, 5.4: I needs $\alpha>0$ and the two signs only where $Y_F>0$; II needs global residual NEC and $\beta+9\alpha\le0$ for monotonicity of **`Om`**, not `Qf`. On $a=e^{-\tau_F}$ with both coefficients zero, $\Omega_{\rm fl}=-2e^{3\tau_F}$ and `Qf` $=e^{3\tau_F}$; constancy, not monotonicity, is the rigidity premise. Neither scalar clause needs null completeness. The separate flat argument needs full Euclidean slices on the entire time axis, $\beta=0$, global $f>0$ and residual NEC, two-ended affine completeness. With $\Theta=2H/a$, $v_f=\partial_\lambda\log f$, the estimate follows from $3(\Theta^2/2+v_f^2)-(\Theta+v_f)^2=(\Theta-2v_f)^2/2$. Reciprocal blowup excludes either sign; no assumption that positive $f$ implies weighted completeness.
- [A08a](flat-frw-rigidity.md) `6115e189b5a5`, §1: complete two-sided null geodesic, global residual NEC, and either $c\le9/11$ or $\beta\ge0$ and strict $F_{\rm flat}>0$. The old cosh and quarter-power profiles give $F_{\rm flat}=1/2-2H^2$ and $9-52H^2$ respectively, crossing zero despite positive $f$; both fail the ceiling at the center. [A07d](closed-frw-rigidity.md) `6d64882e3569`, §1 uses both endpoints and strict calibration on its closed-model strip. [A01](anomaly-classification.md) `b2d70111f032`, §1.1 lacks Cauchy time. [A03](positive-coupling.md) `b53ff7464368`, §2 has both positive factors at ratios 10–28 for $\alpha<0$; [A04](open-vacuum-bounce.md) `6b332b04241d`, §2 has the tuned $\Lambda=-3\beta/\alpha^2$ for two negative coefficients. These are comparisons, not assumptions for the non-Friedmann signs.
- [R22](null-complete-bag.md) `92c06febe012`, §§1–5: single chart, one cap and an exactly flat side, all-null data; neck $803/75\ne32/3$. Neither its crossing estimate nor any pending global shifted-NEC test is an extension or subtraction proof for (2). [R24](non-frw-anec-counterexamples.md) `14b99da49d2f`, §§1.3, 4.2–4.3, 5.2, App. A.2 already has the two scalar tunings and the corrected throat polynomial for a general nonnegative box coefficient, but holds throat transport and the cap NEC upgrade apart. V5 tests the scalar specialization and actual restriction/transport argument. For any synthesis update: R24's $|R|\to-\infty$ wording in §4.2 must mean **$R$**; the all-fail split statement there cannot include identically zero $Q_{\rm grav}$ for the Maxwell benchmark. Its A.2 A02 and R20 hashes are historical, not the present pair. These are **not defects in v5** and I do not clear that sibling.

### Itemized dispositions for these bytes

| Objection | Disposition |
|---|---|
| R20M1/P1; R20v4M1; R19a/a.1/b | Closed in §5 for these comparisons: strict uppercase flat factor or amplitude alternative; `Om` identified and hypotheses separated above. |
| R20M2/P4; v2M2/P2; v3M2/P3 | Local issues closed §§1, 5–6: key, real eigenvalue versus affine parameter, bars, $z_P,z$, $t,\tau_F$, test vector versus translated parameter and covector, Ricci type, numbered sources and scoped chronology. Series-wide template not assessed as complete. |
| R20M3/P3; v3M1 | Closed, abstract and §§4.2–4.3: dimensionless regimes, width versus curvature radius and actual cutoffs. Optional normalization P1 above. |
| R20M4/P5; v4P3/P3a/P3b | Closed, abstract and §§2–3: each chart **also** has incomplete null geodesics; embedding **onto a proper open subset**. No all-other-rays claim or transfer beyond the proved extensions. |
| R20P2; E1/v2M1/v2P1 | Closed §§4–5: wall, state integration constant, cutoff qualification, action half, vector locator and shift directions, no order-reduced interpretation. |
| R20v2P2.1; v3P1/P2 | Closed within claimed scope: one canonical corner obstruction, inverse potentials, distinct state, finite term, validity and wall-wave mechanism. |
| R20v3M3 | Closed analytically with equality-inclusive off-center DEC enclosure, not a root. |
| R20v4P1; v2M2/P2 overlap | Closed in §5 on the **current** A02 evidence; see above. Retain the distinction in consolidation. |
| R20v4M3/M3a/M3b | Both optional additions rechecked: static join obstructs a relative bound; at $\alpha=0$ the vacuum-only signs differ at $0,-2$. |
| R20v4P2/P2a/P2b | Both contrasts rechecked: fixed $\beta=4\alpha$ matter signs at $0,-1$; corrected (19), throat transport, NEC but not WEC, positive crossing under (17). Arithmetic resolved in this role; no unconditional state or control claim. |
| R20v3M4; v4M2/P4 | Public inputs and recorded order verified below; historical completeness, replay, second role and human gates not supplied by this report. |

**Register boundaries.** R1 partial (below); R2 quantitative dictionary passes; R3 fails both tests for these examples, general problem open; R4 cut and extension distinctions pass here, not a no-go for other profiles; R5 signs and unknowns above; R6 full Lorentzian de Sitter fiber only, not the A01 round spatial hemisphere; R7 integrate as distinct non-FRW examples with A02/R22, not another flat classification, G3 comparison only; R8 human gate outstanding; R9 no propulsion or causal-shortcut inference. R10–18, R19c–f and R21–24 are not cleared on their own drafts. S01–05 and S08 stay with their named papers. S10a shared map/flat-first comparison; b dictionary and open negative-corner WEC; c mathematical law, not a discovery-pipeline or warp result, keep P05 separate; d actual source, coupling, smallness and completeness named; e local notation and numbered references pass. S11a unchecked; S11b comparisons [7], [11]–[13] checked only at the specified passages, S11b.1 journal issue open. S12a this role only; b metric calculations attached, chronology partial; c dispositions above and human gate retained. Numbered S10.1–10 correspond here to R3, S10a, R9, R1, S12, R2, S10d, S10e, S11, S10c respectively.

## 6. Recoverable history and formal evidence

**Revisions.** I read [report 5](cauchy-chart-counterexamples.review5.md) and [report 6](cauchy-chart-counterexamples.review6.md) before [report 7](cauchy-chart-counterexamples.review7.md) and [report 8](cauchy-chart-counterexamples.review8.md). I hashed the raw public bytes for v2–4. The [public file history through ac59461](https://github.com/benbromhead/alcubierre_metric/commits/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/cauchy-chart-counterexamples.md) shows these three revisions. Applying the 13 historical replacement **data** rows in [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#r20--revision-history-and-evidence) `ce2380317a57` to public v2 LF bytes reproduced v1, not a public v1 lock. Computed report hashes are abbreviated.

| Earlier version | Draft SHA-256 | Correctness / physics |
|---|---|---|
| 1 recovered | `becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4` | `81fc5bf7e923` / `072ca015155a` |
| [2](https://github.com/benbromhead/alcubierre_metric/blob/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers/cauchy-chart-counterexamples.md) | `8d43cbdf2bfc5751709e1381e56886f1652d6246d5a47fcd6ecadf8af666dea0` | `aa04dc490927` / `e8750fcd35f5` |
| [3](https://github.com/benbromhead/alcubierre_metric/blob/a1d557c745da75adde325e13337354989fd598c7/research/papers/cauchy-chart-counterexamples.md) | `31ceb7f625509d19ea33c53f8e61342cf1b472acf48f8a4b0ec0d433d3cc34a4` | `b8c73adef09d` / `5af7e2dc8f4b` |
| [4](https://github.com/benbromhead/alcubierre_metric/blob/c1b15f5dd0b1aaac657c7525dc271480b9021e8b/research/papers/cauchy-chart-counterexamples.md) | `94d748ebf8d8bbc941fe668a43d652d08b6409822d2f6b6fe1fccf61414adbd7` | `e1f7b3bd59b4` / `f3619a045167` |

Request evidence: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [029](../../logs/029-draft-and-request-reconciliation.md) `a9dff10fb9e9`, [044](../../logs/044-review-cauchy-chart-counterexamples.md) `47d9cbbe0add`, and [08](../../logs/20261228T080002Z.md#throat-and-cap) `5aabd6f3c3e7`, [09](../../logs/20261228T090002Z.md) `0dd45012865c`, [10](../../logs/20261228T100002Z.md) `ec90707e95cd`. These are leads, not self-authenticating confirmations. The disputed algebra was tested against the metric, not majority opinion.

**Predicate audit.** The four `Challenge.lean` files agree through line 221. Lines 19–64 give coordinate curvature and (1); 103–134 require the two-sided affine axis, nonzero null velocity and no AC future timelike connection on a nondegenerate interval; 158–191 impose smooth Lorentz congruence, timelike coordinate differential, stress smoothness, symmetry and conservation, componentwise equation and integrable **total** before the ANEC conclusion. Lines 199–221 give the residual null condition and a single smooth positive global pullback without surjectivity. WEC lines 225–237 quantify over all causal vectors. Lines 247–265 (corner 242–260) impose both bounded-time endpoint implications on curves locally AC with positive time derivative a.e. The corner defines but does not assume `A_small`. No matter state, scalar dynamics, derivative bound, DEC, SEC, whole sheet, all-rays completeness or maximal extension is an additional root clause.

I matched all four intact read-only status locks, proved attempt IDs, hashes and both comparator records to the exports. Times below are 2026-12-12 UTC, fractional seconds dropped. The SHA-256 pairs from the bytes match the **full** values in v5 §6; prefixes shown.

| Project, Challenge / Main root line | Statement / solution | Creation → proved attempt → plain / paranoid finish |
|---|---|---|
| [anec-m2gh-wedge](../proofs/anec-m2gh-wedge/receipts.json) 270 / 2451 | `2387a736db02` / `4e6f1ddd360e` | 07:35:28 → 198 07:36:07 → 164 07:37:48 / 184 09:33:59 |
| [anec-corner-nec-gh](../proofs/anec-corner-nec-gh/receipts.json) 269 / 3918 | `14219635c5a5` / `9a5b4b525536` | 07:44:59 → 200 07:46:00 → 166 07:48:20 / 185 09:38:15 |
| [anec-m2gh-wec-gap](../proofs/anec-m2gh-wec-gap/receipts.json) 272 / 2078 | `ce41afa25f19` / `ca9d8488a2b1` | 08:19:15 → 201 08:19:46 → 170 08:21:20 / 171 08:27:17 |
| [anec-m2gh-dswave](../proofs/anec-m2gh-dswave/receipts.json) 273 / 4446 | `085230d891ef` / `cf13a5464fc9` | 08:36:30 → 207 08:37:44 → 176 08:39:33 / 186 09:43:14 |

- Wedge `Main` 1149, 1387, 1724, 1828, 2050, 2265, 2352, 2451: `mir` swaps the slice/normal roles; `pO` with **both inputs reversed** is density. WEC negation includes $r=1$; NEC follows by inclusion.
- Corner/shifted 1592/1615, 1740/1790, 2076/2126, 2357/2407, 2848/2898, 3352/3402 show the pulse, cap, chart map, Cauchy time and total integral on the axis. Corner 3536, 3714, 3771, 3833, 3879, 3918: integrated step derivative $T_0-1$, overlap term and restricted NEC, **not WEC**.
- G3 1878, 2049, 2078–2097: $\omega_0^2=1/(\beta-\alpha)$, $a_0^{-2}=5/[2(-\alpha-\beta)]$, first null numerator $4\beta(-7\alpha+3\beta)$, zero at $\beta=0$. Strict upper endpoint excludes $\beta=-\alpha$. Open Friedmann WEC, not a fourth non-Friedmann chart.
- Shifted 3576, 3615–18, 3852–62, 4249, 4285, 4317, 4404, 4446–88: `LD` multiplies **Minkowski** metric and is $-\rho_D/Z_D$. `wec_D` before pullback, same pulled-back stress, metric and axis for both negations. Full-domain global statements are analytical.

**Public access and order.** I checked all four directory histories and recursive public HTTP tree records. At [backfill 8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) the four pairs were together; only three receipt files differed from the present 36 files, then showing 164, 166, 176 alone, G3 already 170/171. At [7fb3248](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs) and [7e939fc](https://github.com/benbromhead/alcubierre_metric/tree/7e939fc1c0a97abd020d0c0bbece6894904bed15/research/proofs) all 36 blob IDs agree with the exports (SHA-1 of `blob <byte count>`, NUL, raw bytes). At [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) the four directory IDs are unchanged; I matched all nine files each for those projects, the three ancillary projects and A02, and fetched and independently SHA-256 matched the **raw statement and Main** for all eight projects there. The ancillary directories absent at 7e939fc are no longer internal-only at ac59461:

- [Plane](../proofs/anec-corner-plane/Challenge.lean#L22) 22–37 `c717e3d1bd9f` / `de462ccf8081` 234/248; [sym](../proofs/anec-corner-sym/Challenge.lean#L17) 17–32 `8494967d9f35` / `b54369e34292` 250/257; [interface](../proofs/anec-corner-interface/Challenge.lean#L58) 58–73 `1e60b94cd01c` / `c19098185750` 266/267. The exports report accepted, exit zero. These are algebraic, endpoint/trapping or conditional interface assertions, not a four-dimensional WEC exclusion. In particular no finite leading jet is assured at a smooth flat join.

For each checked project the seven input checksums agree with `SHA256SUMS` and `receipts.json`, recorded sidecar match true, comparator `Challenge` versus `Main`, one named theorem, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext`. `Challenge` has specification holes, not submitted proofs. The plain and paranoid records report accepted exit zero; plain lists `nanoda`, `lean-default`, paranoid adds `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. Lean `v4.35.0`; Mathlib `inputRev` `v4.35.0`, resolved revision, Lake pin and export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`. I compared upstream [toolchain](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain) and [manifest](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json): all eight transitive revision pins agree.

**Hold.** [Export](../proofs/README.md) `ff20a2c0e465`, [limitations](../proofs.md) `75d5b37ce8ae`. Publication starts at backfill, not a public statement-before-solution history. Earlier private proof drafts, individual discussions, attribution and historical builds remain internal-only or unavailable, not independently replayable. The manuscript v5 digest here is the supplied review copy, not authenticated by that earlier public path. No independent build or proof job ran. Before submission obtain independent clean pinned replay with actual package contents, binaries/checker versions and the historical manifest warning reconciled. Keep the separate same-digest correctness and human QFT-on-curved-spacetime gates even after replay.

## 7. Independent runnable calculations

Run **`python3 -`** with each block separately on stdin, standard library only, assertions enabled. I executed the blocks in isolated Python; no external calculation or proof code was used. These are **not Lean**. The first is exact Laurent-polynomial algebra starting at the metrics, not sampled jets. It uses (1), coordinates indicated below, and sparse commutative variables. Throat $\mu=1,A=8$ by scaling; $t$ in the code is the relevant hyperbolic tangent and `u` the radius or inverse multiplier. `p,q,h3,h4` are formal pulse derivatives. For the corner only $G,H^{(3)}$ are tested: no fourth transverse jet is needed since $\alpha=0$. In the shifted check $B=U^2(1-t_D^2)=b_D$ is constant and $2B\beta=1-4B\alpha$; after scaling by $2B$ both sides are affine in $\alpha$, so formal values 0 and 1 suffice without parameter or positivity assumptions. The last interval bounds use the analytic monotonicity and Taylor-tail argument of §3.1.

```python
from fractions import Fraction as Q
from math import comb, factorial
from functools import lru_cache
I=range(4); nv=10; unit=(0,)*nv
class P(dict):
    def __add__(a,b):
        c=P(a)
        for k,v in poly(b).items():
            c[k]=c.get(k,0)+v
            if not c[k]: del c[k]
        return c
    __radd__=__add__
    def __neg__(a): return P({k:-v for k,v in a.items()})
    def __sub__(a,b): return a+-b
    def __rsub__(a,b): return -a+b
    def __mul__(a,b):
        c=P(); b=poly(b)
        for i,v in a.items():
            for j,w in b.items():
                k=tuple(x+y for x,y in zip(i,j)); c[k]=c.get(k,0)+v*w
                if not c[k]: del c[k]
        return c
    __rmul__=__mul__
    def __pow__(a,n):
        if n<0:
            (i,v),=a.items(); return P({tuple(x*n for x in i):v**n})
        return a*(a**(n-1)) if n else poly(1)
    def d(a,vel):
        return sum((P({k:n*v})*X[i]**-1*vel[i] for k,v in a.items()
                    for i,n in enumerate(k) if n and i in vel),P())
def poly(a): return a if isinstance(a,P) else P({unit:Q(a)}) if a else P()
X=[P({tuple(int(i==j) for i in range(nv)):Q(1)}) for j in range(nv)]
u,t,e,p,q,h3,h4,d,j,j3=X
S=1-t**2
# g[i,perm[i]]=g0[i] are the only nonzero entries, perm an involution.
def tensors(g0,perm,vel):
    def g(a,b): return g0[a] if b==perm[a] else P()
    def D(i,r): return r.d(vel.get(i,{}))
    def mat(f): return [[f(i,j) for j in I] for i in I]
    @lru_cache(None)
    def C(a,b,c):
        m=perm[a]
        return g0[a]**-1*Q(1,2)*(D(b,g(m,c))+D(c,g(m,b))-D(m,g(b,c)))
    ric=mat(lambda a,b:sum(D(c,C(c,a,b))-D(b,C(c,a,c))+sum(
        C(c,c,l)*C(l,a,b)-C(c,b,l)*C(l,a,c) for l in I) for c in I))
    def tr(m): return sum(g0[i]**-1*m[i][perm[i]] for i in I)
    r=tr(ric)
    h=mat(lambda a,b:D(a,D(b,r))-sum(C(c,a,b)*D(c,r) for c in I))
    m2=mat(lambda a,b:sum(ric[a][c]*g0[c]**-1*ric[perm[c]][b] for c in I))
    box=tr(h); sq=tr(m2)
    G=mat(lambda a,b:ric[a][b]-Q(1,2)*r*g(a,b))
    H=mat(lambda a,b:2*h[a][b]-2*r*ric[a][b]+(Q(1,2)*r**2-2*box)*g(a,b))
    J=mat(lambda a,b:m2[a][b]-Q(2,3)*r*ric[a][b]+(Q(1,4)*r**2-Q(1,2)*sq)*g(a,b))
    return r,box,G,H,J
# Throat, (tau,x,y_P,z_P); u=Z, t=tanh x, e=exp(tau), mu=1.
r,box,G,H,J=tensors([-u**2,poly(1),(u*e)**2,(u*e)**2],list(I),{0:{2:e},1:{0:t,1:S}})
assert r==-6*S*(u-1)*u**-2
norm=Q(1,8)*u**4
def N(m): return norm*(m[1][1]+u**-2*m[0][0])
def E(m): return norm*u**-2*m[0][0]
assert N(G)==-Q(1,4)*S*(u+1)*u**2 and 8*N(J)==4*(u+1)*S**2
# Use t^2=1-S and u=w+3/2 and divide by S; no interpolation.
def rows(m):
    c=[[Q(0)]*4 for _ in range(3)]
    for (i,k,*other),a in m.items():
        assert not any(other) and i>=0 and k%2==0
        for f in range(k//2+1):
            for g in range(i+1):
                c[f][g]+=32*a*(-1)**f*comb(k//2,f)*comb(i,g)*Q(3,2)**(i-g)
    assert not any(c[0]) and all(v.denominator==1 for row in c for v in row)
    return [list(map(int,row)) for row in c[1:]]
n0=N(G)-Q(4,3)*N(H)
print('32 Nth',rows(n0)); print('32 E0',rows(E(G)-Q(4,3)*E(H)))
PC,QC=rows(2*E(G)-Q(8,3)*E(H)+16*E(J)-n0-8*N(J))
print('32(E-p), r=1',PC,QC)
# Waves in s,v,xi,y. Corner: h derivatives p,q; B derivatives d,j.
eta=[-u**-2,-u**-2,u**-2,u**-2]; perm=[1,0,2,3]
r,_,G,_,J=tensors(eta,perm,{0:{0:p,3:q,4:h3,5:h4},2:{0:d,7:j,8:j3}})
assert r==6*u*j-12*d**2
for m,press,diff,ss in [(G,3*d**2,2*u*j,2*q*u**-1),
                       (J,3*d**4,4*u*j*d**2,4*q*d**2*u**-1-4*q*j)]:
    for a in I:
        for b in I:
            f=(press-diff)*eta[a]*(b==perm[a])+diff*u**-2*(a==b==2)+ss*(a==b==0)
            assert m[a][b]==f
print('corner G,H3: all entries OK')
# Shifted: t=tanh chi; scale by 2B, B=kappa^2=u^2 S. Check affine dependence on alpha.
r,box,G,H,J=tensors(eta,perm,{0:{0:u*t*p,1:S*p,3:q,4:h3,5:h4},2:{0:u*t,1:S}})
z=u**2; B=z*S; ell=[p,P(),poly(1),P()]
assert r==12*B-6*z and box==-12*B*z
for a in I:
    for b in I:
        ll=ell[a]*ell[b]; ss=t*q*(a==b==0); g=eta[a]*(b==perm[a])
        assert G[a][b]==2*ll+2*ss+(z-3*B)*g
        assert H[a][b]==(24*B-72*z)*ll-48*B*ss+(Q(1,2)*r**2-2*box-2*r*(3*B-2*z)+24*z*z*t*t)*g
        for alpha in (0,1):
            A=2*B*alpha; bta=1-2*A; delta=bta-3*A
            rho=delta*z*z-6*A*B*z+3*(4*A+bta)*B*B
            assert 2*B*G[a][b]+Q(1,6)*A*H[a][b]+bta*J[a][b]==(4*delta*z+12*A*B)*ll-rho*g
for alpha in (0,1):
    A=2*B*alpha; diff=1-3*A
    direct=z*(4*B+diff*(12*z-4*B))-(2*z-B)*(4*B+8*diff*B)
    assert direct==12*(diff*(z-B)-A*B)*(z-B)
print('shift G,H1,D: all entries; integrated kernel OK')
l=Q('0.7294867957'); u=Q('0.7294867958')
def ebd(w):
    x=2*w; t=sum(x**k/factorial(k) for k in range(21))
    return t,t+Q(16,210)*x**20/factorial(20)
def peval(p,w): return sum(a*w**k for k,a in enumerate(p))
def dp(p,w): return sum(k*a*w**(k-1) for k,a in enumerate(p) if k)
for w in (l,u):
    val=[((1+w)*dp(PC,w)+(1+2*w)*peval(PC,w))*ex+(1+w)*dp(QC,w)-peval(QC,w)
         for ex in ebd(w)]
    print('A * 1e12 floors',[v*10**12//1 for v in val])
lo=1-(ebd(l)[0]*peval(PC,u)+peval(QC,l))/(128*(1+u))
hi=1-(ebd(u)[1]*peval(PC,l)+peval(QC,u))/(128*(1+l))
print('r* * 1e12 outward',lo*10**12//1,-((-hi)*10**12//1))
```

Observed:

```text
32 Nth [[-77, 1586, 1236, 248], [96, -1824, -1664, -384]]
32 E0 [[-242, 662, 864, 248], [168, -1152, -1376, -384]]
32(E-p), r=1 [-407, -262, 492, 248] [368, -352, -1088, -384]
corner G,H3: all entries OK
shift G,H1,D: all entries; integrated kernel OK
A * 1e12 floors [-83600, -83600]
A * 1e12 floors [2609251, 2609251]
r* * 1e12 outward 8450481829344 8450481833516
```

**Separate numerical stress test of A07l.6.** Half-pulse midpoint moments of the actual bump, using evenness, and a localizing ternary search on $[-1/e,0]$ in double precision. This search assumes a single basin for locating a candidate; it does not establish uniqueness, a global extremum, an error bound, or the analytic sign test in §4. The last column uses the exact minimum formula for the second moment applied to sampled exponential moments.

```python
from math import exp,cosh,sinh,fsum,atanh
for n in (4096,16384):
    coeff=[[],[],[],[],[]]
    for i in range(n):
        s=(i+.5)/n; h=exp(-1/(1-s*s)); hp=-2*s*h/(1-s*s)**2
        for j in range(-2,3): coeff[j+2].append(hp*hp*exp(2*j*h))
    m=[fsum(v) for v in coeff]
    def ratio(x):
        a,b,c,d,e=[v*exp(2*j*x) for j,v in zip(range(-2,3),m)]
        return (a-4*b+6*c-4*d+e)/(4*(b-2*c+d))
    l,r=-1/exp(1),0
    for _ in range(90):
        a=(2*l+r)/3; b=(l+2*r)/3
        if ratio(a)<ratio(b): r=b
        else: l=a
    x=(l+r)/2
    print(n,'xi,ratio,ratio(0),ratio(-1),min <sinh^2>:',
        ' '.join('%.8f'%v for v in (x,ratio(x),ratio(0),ratio(-1),((m[1]*m[3])**.5/m[2]-1)/2)))
```

Observed:

```text
4096 xi,ratio,ratio(0),ratio(-1),min <sinh^2>: -0.17025656 0.01660440 0.06546865 0.97785188 0.00811443
16384 xi,ratio,ratio(0),ratio(-1),min <sinh^2>: -0.17025656 0.01660440 0.06546865 0.97785188 0.00811443
```
