# Non-Friedmann Conformally Flat Counterexamples to Achronal Null Energy: Small Curvature, Cauchy Charts, and Global Null Completeness

Track B · R24 · Version 6

## Abstract

We study the four-dimensional, conformally flat local law $G=D+Q$, $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ with signature $(-+++)$ and $8\pi G_{\rm N}=1$. The conserved residual $D$ obeys the null energy condition (NEC), yet the effective total $G$ has a **finite negative affine integral on a complete achronal null line** in each of six examples. The distinction between one complete line and a complete spacetime is decisive.

- **Small amplitude (§3).** For $\alpha<0,\ \beta>3|\alpha|/4$ and, separately, $\alpha>0,\ \beta<-3\alpha/2$, every $c>0$ permits $|\alpha R|,|\beta\lambda_{\rm Ric}|\le c$ for every real Ricci eigenvalue. The Cauchy charts cover proper open lenses: $\xi<\log 2$ or $\cosh\xi<2$ during the pulse, central **coordinate** gap about $0.0112$. On these cuts the complete generators fill a three-dimensional null hypersurface; other maximal rays are incomplete. A different cut of the exponential pulse admits an open family of tilted complete lines, still not all null data. Both ambient continuations lose residual NEC. The certificates require NEC; analytically the small pulses also obey residual WEC and DEC, not SEC. Relative second derivatives in units of $|\alpha|$ approach magnitude one even though the mirror's $\alpha$-scaled contracted first-derivative test can be below $8/3200^2$ (not uniformly so with $\max(|\alpha|,|\beta|)$).
- **Strong curvature (§§4–5).** The AdS wave ($\alpha=0,\beta<0$) has residual NEC but not WEC and wave eigenvalue amplitude $3/2$. The shifted wave ($\alpha\ge0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$) has residual WEC and simple amplitude $3\beta/(4\alpha+2\beta)>9/11$. Its full continuation is globally hyperbolic and $C^2$-inextendible but null incomplete, with $R\to-\infty$. For $\alpha<0$, $r=\beta/|\alpha|\ge1$, both the planar de Sitter throat and the capped bag have residual WEC. The throat has neck amplitudes $(32/3,16r)$ and an analytical complete full-slice extension. The bag is **a different metric**, complete for all null data on one $\mathbb R^4$ chart, with global amplitude maxima $(803/75,801r/50)$ at the neck, minimum null multiplier $-578/225-64r/9$ and coefficient-scaled relative normal Hessian above $10.7r$. The formal construction uses an existential threshold $0<\epsilon_0\le1/50000$. The bag companion gives analytical WEC for $0<\epsilon\le\min(1/50000,1/(8r))$ and opposite residual DEC verdicts at $r=8.5$ for two such caps.
- **Rigidity comparison (§§1, 6).** On the full flat Friedmann–Robertson–Walker (FRW) chart, global residual NEC and a two-sided complete null geodesic force staticity for $c\le9/11$ or for $F>0,\ \beta\ge0$. Closed slices do not share the positive-coupling implication: for $\alpha<0$ and $10\le r\le28$ the closed comparison has residual WEC, $f>F\ge1/500$ and negative total average. For $\alpha>0$, arbitrary $\beta,k_{\rm FRW}$ and smooth $a(t_{\rm fl})>0$ on all $t_{\rm fl}\in\mathbb R$, requiring $F>0$ and NEC where $Y_{\rm fl}=\dot H-k_{\rm FRW}/a^2>0$ gives $Y_{\rm fl}\le0$; the separate flat monotonicity result requires **global** residual NEC and $\beta+9\alpha\le0$. For transported Lorentz-invariant jets with the prescribed residual sign (no extra traceless term), two affine ends and all three spectral bounds, the sufficient cutoff is $3/11$ in Lean, $1/2$ by a first analytical improvement and $15/26$ by the jet companion's second correction. With **integrable total contraction** we give a separate analytical argument through $3/4$; the nonconstant products there have infinite negative integral. The metric application requires a single-valued profile and one unbroken variable-argument chord. On the pure Euler axis ($\alpha=0$), at $c=0.01$ residual NEC implies null convergence for $\beta<0$ and, on a connected chart with at least one entirely real Ricci spectrum, for $\beta>0$. The everywhere-complex-pair case is distinct.

Removing the finite gravitational term $Q_{\rm grav}=(a_q-\alpha)H^{(1)}/6$ gives $\mathcal T=D+Q_q=G-Q_{\rm grav}$, not the field term $Q_q$ alone. Only for $\alpha<0$ write $q_{\rm sh}=a_q/|\alpha|$. At $q_{\rm sh}\ge0$ the shifted throat and bag crossings have **positive** integral and the bag sum satisfies NEC analytically, whereas its field term has **negative** integral for $0\le q_{\rm sh}\le r$. The small exponential pulse instead has shifted-to-total ratio $3+2q_{\rm sh}+O(\varepsilon)$ at fixed coefficients, not a factor-three floor. At $r=31/6-10^{-4}$, $\varepsilon=0.0008$, $c=0.01$, the $-18$ vector assignment with a finite shift gives both signs of the sum across one complete sheet. Unshifted Maxwell in the $-18$ convention has $q_{\rm sh}=-1$; in the $+12$ convention it lies in the positive-$\alpha$ shifted-wave sector. In both cases $\mathcal T=G$. For tuned scalars in the shifted wave the sum averages positively at $\alpha=0$ and has both signs with offset at $\beta=4\alpha>0$ on complete $s$-changing lines; full-domain $\partial_v$ lines give zero. At fixed offset the unit-incident-energy magnitude can approach zero with tilt.

None of the six examples passes the simultaneous amplitude and fixed-frame relative derivative tests at $c=\delta_{\rm rel}=0.01$ (§6.2). These are exact, unreduced local-law results, not a demonstration of controlled semiclassical backreaction, a refutation of physical self-consistent achronal ANEC, or an Alcubierre metric.

---

## 1. Framework, non-Friedmann obstructions, and master comparison

### 1.1. Model, conventions, and canonical notation

Work in four dimensions with signature $(-+++)$, $8\pi G_{\rm N}=1$, and curvature conventions

$$
R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}
 +\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc},
\qquad R_{bd}=R^c{}_{bcd},\qquad R=g^{ab}R_{ab},
\qquad G_{ab}=R_{ab}-\tfrac12 R g_{ab}.
$$

With $\Box=\nabla^a\nabla_a$, take the following tensors and local law as definitions (historical comparison [7], original unchecked):

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R+\tfrac12 g_{ab}R^2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^cR_{cb}-\tfrac23 RR_{ab}+\left(\tfrac14 R^2-\tfrac12 R_{cd}R^{cd}\right)g_{ab},\\
Q[\alpha,\beta;g]&=-\tfrac{\alpha}{6}H^{(1)}-\beta H^{(3)},\qquad G=D+Q.
\end{aligned}
\tag{1}
$$

Here $G$ is the Einstein-side **effective total** tensor and $D=G-Q$ is the conserved **residual tensor** (labeled `Scl` in the Lean specifications purely as a name for this remainder class; no underlying matter Lagrangian, equation of state, or quantum state is assumed). Both $G$ and $D$ must be smooth, symmetric, and covariantly conserved ($\nabla^a D_{ab}=0$), and the field equation $G_{ab}=D_{ab}+Q_{ab}$ holds componentwise throughout the chart $\mathbb R^4$.

**Which tensor is being averaged?** For any sign of either coefficient, fix a field prescription with box coefficient $a_q$ and Euler coefficient $\beta$ in curvature units. At fixed metric and net coefficients set
$$
Q_q=-\frac{a_q}{6}H^{(1)}-\beta H^{(3)},\qquad
Q_{\rm grav}=Q-Q_q=\frac{a_q-\alpha}{6}H^{(1)},\qquad
\mathcal T=D+Q_q=G-Q_{\rm grav}.
$$
When the affine boundary term vanishes, $H^{(1)}_{kk}=2\,d^2R/d\lambda^2-2RG_{kk}$ gives $\int\mathcal T_{kk}\,d\lambda=\int f_{\rm shift}G_{kk}\,d\lambda$, with $f_{\rm shift}=1+(a_q-\alpha)R/3$. This is not a pointwise equality. The **net** $Q=Q_q+Q_{\rm grav}$ in (1) contains no independent traceless state term. Calling $\mathcal T$ a matter stress would require both a realization of $D$ and the chosen renormalized field stress, not merely a trace match. The factors $f,F,f_{\rm shift}$ below are respectively a differentiated curvature factor, an algebraic null coefficient where defined, and the finite-action derivative; none by itself measures Newton's constant. No gravitational shift means $a_q=\alpha$, **not** $a_q=0$ in general. The ratio $q_{\rm sh}=a_q/A$ is used only for $\alpha=-A<0$ and may be negative. Use the difference $a_q-\alpha$ directly at $\alpha=0$ and $\alpha>0$. The split is algebraic; §7.1 specifies the additional state and normalization choices.

We require a smooth Lorentzian metric $g$ on $\mathbb R^4$ with timelike first-coordinate differential ($g^{00}<0$, selecting the future cone by $dx^0>0$) and a single smooth conformal representation

$$
g=\Omega^2\phi^*\eta,\qquad \eta=\operatorname{diag}(-1,1,1,1),
$$

with $\Omega>0$ smooth and $\phi:\mathbb R^4\to\mathbb R^4$ smooth (not required to be surjective onto Minkowski space). The energy laws tested on the residual are pointwise NEC ($D(n,n)\ge 0$ for all null $n$, `T_anom`) and pointwise WEC ($D(\xi_{\rm c},\xi_{\rm c})\ge 0$ for all causal $\xi_{\rm c}$, `T_anomW`). Three admissibility predicates enter the formal statements:

- **Small curvature amplitude (`A_small α β c`):** at every point of the chart, $|\alpha|\,|R|\le c$ and $|\beta|\,|\lambda_{\rm Ric}|\le c$ for every real generalized Ricci eigenvalue $\lambda_{\rm Ric}$ satisfying $R_{ab}v^b=\lambda_{\rm Ric}g_{ab}v^b$ for some $0\ne v\in\mathbb R^4$.
- **Cauchy chart time (`A_gh`):** every locally absolutely continuous curve $\gamma_{\rm c}:\mathbb R\to\mathbb R^4$ that is almost everywhere future-directed causal ($dx^0/ds>0$, $g(\dot\gamma_{\rm c},\dot\gamma_{\rm c})\le 0$) has a future limit in $\mathbb R^4$ whenever $x^0\circ\gamma_{\rm c}$ is bounded above, and a past limit whenever $x^0\circ\gamma_{\rm c}$ is bounded below.
- **Global null completeness (`A_complete`):** every nonzero null initial datum $(p_{\rm init},v_{\rm init})$ in the chart extends to an affinely parametrized geodesic $\Gamma:\mathbb R\to\mathbb R^4$.

An **achronal null line** is a complete affinely parametrized geodesic $\Gamma:\mathbb R\to\mathbb R^4$ with nowhere vanishing null tangent $k=d\Gamma/d\lambda$ such that no absolutely continuous future-directed timelike curve on a nondegenerate compact interval joins two points of $\Gamma(\mathbb R)$. The universal assertion `MC(T, A)` states that on every admissible solution $(g,T_{\rm eff})$ and every such line with $T_{\rm eff}(k,k)\in L^1(\mathbb R,d\lambda)$, the affine integral satisfies $\mathcal I:=\int_{\mathbb R}T_{\rm eff}(k,k)\,d\lambda\ge 0$.

To unify the four constituent drafts ([A02](small-curvature.md), [R20](cauchy-chart-counterexamples.md), [R22](null-complete-bag.md), and [A08e](lorentz-jet-rigidity.md)) together with A02c (`anec-wgh-mirror`) without symbol collisions, Table 1 assigns one canonical meaning per symbol across all sections:

| Symbol | Canonical meaning here | Constituent draft aliases |
| --- | --- | --- |
| $g,\eta$ | physical metric and Minkowski metric $\operatorname{diag}(-1,1,1,1)$ | — |
| $\alpha,\beta;\,A,r$ | anomaly coefficients (length$^2$); $A=-\alpha>0$, $r=\beta/A$ when $\alpha<0$ | A02: $a,b,m=\lvert a\rvert,d=b/m$ |
| $Q,D,G$ | local anomaly tensor (1), residual $G-Q$, Einstein-side effective total | A02: $T^Q,S_{\rm res},S$; Lean: `TQ, Scl, Ein` |
| $M,J_R$ | mixed Ricci endomorphism $g^{-1}\mathrm{Ric}$ and mixed Hessian $g^{-1}\nabla^2 R$ | — |
| $\lambda_{\rm Ric},\lambda,k$ | real mixed Ricci eigenvalue; affine parameter and null tangent $d\Gamma/d\lambda$ | A02 §§2/5: $\lambda_{\rm Ric}$; §6: $\lambda$ |
| $c,B_*$ | upper bound on $\lvert\alpha R\rvert,\lvert\beta\lambda_{\rm Ric}\rvert$; scale $B_*=\max(\lvert\alpha\rvert,\lvert\beta\rvert)$ | — |
| $f,F,f_{\rm shift}$ | $1-\alpha R/3$; $f-4\beta\nu_{\rm Sch}$ when $P_{\rm Sch}-\nu_{\rm Sch}g$ has rank at most one; $1+(a_q-\alpha)R/3$ | R22: $f,F,f_g$ |
| $\Omega,\Omega_{\rm fl},Q_{\rm fl},Y_{\rm fl},k_{\rm FRW}$ | conformal factor ($g=\Omega^2\phi^*\eta$); flat invariants $\Omega_{\rm fl}=a^{-3}[-2\alpha\ddot H-12\alpha H\dot H+2H-(4\beta/3+12\alpha)H^3]$, $Q_{\rm fl}=a^{-3}[1+3\alpha(\dot H+9H^2/2)]$ in [R19 §2 II, before (5)](frw-classification.md#L144-L161), $Y_{\rm fl}=\dot H-k_{\rm FRW}/a^2$, spatial curvature $k_{\rm FRW}$ | A09b: $\Omega, Q, Y, k$ |
| $t_{\rm fl},a,H$ | cosmic time, positive scale factor and $\dot a/a$ in the FRW comparison; dot there means $d/dt_{\rm fl}$ | A09b: $t,a,H$ |
| $t,z,\xi,y$ | wave Minkowski Cartesian coordinates; null pair $s=t+z$, $v=(t-z)/2$ | A02: $(t,z,x,y)$ with $u=v, x=\xi$ |
| $V,V_{\rm cosh},\sigma_L,\alpha_L,u_0,Y_L,q_{\rm lens},\Delta,\mathscr L$ | exponential and cosh lenses; four unrestricted chart coordinates, lens cutoff, cap gap $h_+-h_-$, logistic function | A02: $V,T,\xi,Y,q,\Delta$; R20: $\sigma,u_0$ |
| $d_{\rm ref},\upsilon,\psi,\Phi_{\rm can},V_{\rm phys}$ | reference length and integration dummy in (11); canonical residual scalar in geometric units, physically normalized scalar and potential | §4 |
| $h(s),\theta,J$ | smooth bump $J(1-s^2)$, smooth step $J/(J+J(1-\cdot))$, $J(d)=e^{-1/d}$ for $d>0$ and $J(d)=0$ for $d\le0$ | A02: $f(s),\theta,E$ |
| $m_y,\mathcal E_o;\ r_{\rm cut},v_{\rm cut},q_{\rm cut},T_{\rm cut}$ | wave slope $dy/ds$ and reference energy; radius, slope $d\xi/ds$, squared radius and time on the alternative cut (§3.2) | R20: $m_y$; A02i.5–7 |
| $H_J,U_J,\Phi_J;\ L_E,S_E,\sigma_E,P_E$ | jet $p_0^2,-\theta_L,-p_0^2W_L$ (§6.1); pure Euler scaled mixed Ricci, trace, coefficient sign and residual polynomial (§6.2) | R17: $H,U,\Phi$; R11 §7.6.2 |
| $U,W,w_p,w_{\rm mir}$ | inverse conformal factor ($g=U^{-2}\eta$), bag log factor, A02/A02c log exponents (§§2–5) | A02: $w$; R22: $W$ |
| $m_{\rm mir},\sigma_{\rm mir},\gamma_{\rm mir},k_{\rm mir}$ | A02c parameters $-\beta/\alpha$, $(2m_{\rm mir}-3)/(6400m_{\rm mir})$, $-(6m_{\rm mir}+17)/8$, $\alpha\sigma_{\rm mir}^2$ (§3.3) | `anec-wgh-mirror`: $m,\sigma,\gamma,k$ |
| $\kappa_D,\chi,\ell,Z_D,b_D,t_D$ | shifted-cosh wave inverse length $(4\alpha+2\beta)^{-1/2}$ and invariants (§4.2) | R20: $\kappa$ (renamed $\kappa_D$ vs §7.1 $\kappa$) |
| $x,\tau,y_P,z_P,b,w_{\rm th},X_{\rm th},Y_{\rm th},Z_{\rm th},S_{\rm th}$ | dimensional throat normal distance, planar $\mathrm{dS}_3$ coordinates, slice radius, $\log\cosh(\mu x)$, and throat invariants (§4.3) | R20: $w,X,Y,Z,S$ |
| $x_{\rm b},\zeta_{\rm b},T_{\rm b},\sigma_0,e_{\rm cap},u$ | dimensionless bag normal distance, half log of positive $\sigma$, global slice time, initial line level, branch coefficient, radial potential | R22: $x,\zeta,\tau,\sigma(0),e,u$ |
| $X=(T,\mathbf x),t_{\rm bag},\sigma,\mathcal U$ | Minkowski bag 4-vector, hyperbolic bag chart time $t_{\rm bag}$, $\sigma=\lvert\mathbf x\rvert^2-T^2$, proper open image $\{\sigma>-1\}$ (§5) | R22: $X,t,\sigma,\mathcal U$ |
| $L,Z,S_{\rm bag},Y_{\rm bag},y_{\rm bag},z_{\rm r},w_{\rm r},b_{\rm c},V_{\rm r},v_{\rm r},\epsilon$ | bag scale $\sqrt{A/8}$, slice radius $Z$, $S_{\rm bag}(z_{\rm r})$, $Y_{\rm bag}$, exponent $y_{\rm bag}$, radial var. $z_{\rm r}$, $z_{\rm r}-z_0$, $z_c-z_{\rm r}$, $dZ/dx_{\rm b}$, $\sqrt{1-u}$, cap $\epsilon$ | R22: $S,Y,y,z,w,b,V,v$ (disambiguated) |
| $E,p,N$ | throat/bag residual density, normal pressure, $E+p$ ($L^{-2}$ units in §5) | R20, R22 |
| $a_q,Q_q,Q_{\rm grav};\,q_{\rm sh},\mathcal T,\mathcal T_{\rm th}$ | field box coefficient, field term, finite gravitational term on the right; signed $a_q/A$ only for $\alpha<0$, shifted sum $D+Q_q$, its throat specialization | R22 v5: $\kappa$ denotes this ratio, **not** our action coefficient |
| $\mathcal I[\cdot],K_p;\, M_{\rm bag},B_{\rm bag},C_{\rm bag}$ | affine integral of the indicated null contraction ($\mathcal I=\mathcal I[G]$); normalized pulse moment; three per-branch bag moments | §§3.2, 5.2 |
| $\tilde v,V_w$ | translated parameters along AdS/wall null generators (§4; not null level functions) | R20 §5 |
| $\mathbf X_{\rm L},q_{\rm L},\Psi_{\rm L},Q_{\rm jet},p_0,\dots,p_4,\ell_{\rm jet}$ | position, $\eta(\mathbf X_{\rm L},\mathbf X_{\rm L})$, inverse conformal profile, argument and jets, normalized affine parameter (§6) | A08e: $x,q,\psi,Q,p,p_j,\ell$ |
| $\kappa,\alpha_0,\ell_{\rm P}$ | $R^2$ action couplings ($+\kappa\int\sqrt{-g}\,R^2$, $\alpha_0=2\kappa$), Planck length $\sqrt{G_{\rm N}}$ (§7.1) | Paper 1: $\kappa$; R20/R22: $\alpha_0$ |

### 1.2. Conformal metric reduction and why non-Friedmann geometries evade FRW rigidity

Rewriting (1) in mixed components using $M=g^{-1}\mathrm{Ric}$ and $J_R=g^{-1}\nabla^2 R$ ($R=\operatorname{tr}M$) gives the single master identity used throughout Sections 3–5:

$$
g^{-1}D=\beta M^2+\left[1-\frac{\alpha+2\beta}{3}R\right]M+\frac{\alpha}{3}J_R
 +\left[-\frac{R}{2}+\frac{\alpha}{3}\left(\frac{R^2}{4}-\operatorname{tr}J_R\right)
 +\beta\left(\frac{R^2}{4}-\frac{1}{2}\operatorname{tr}M^2\right)\right]I,
\tag{2}
$$

where $M^2$ denotes matrix multiplication. For a conformally flat metric $g=U^{-2}\eta$ (equivalently $g=e^{2w}\eta$ with $U=e^{-w}$), the Christoffel symbols and Ricci tensor in flat Cartesian or null coordinates are

$$
\Gamma^a_{bc}=-U^{-1}(\delta^a_b U_c+\delta^a_c U_b-\eta_{bc}\eta^{ad}U_d),\qquad
R_{ab}=2U^{-1}U_{ab}+\eta_{ab}\left(U^{-1}\Box_\eta U-3U^{-2}\eta^{cd}U_c U_d\right).
\tag{3}
$$

Conservation of $H^{(1)}$ follows from the contracted Bianchi identity and Hessian commutator ($\nabla^a\nabla_a\nabla_b R-\nabla_b\Box R=R_b{}^c\nabla_c R$), while conservation of $H^{(3)}$ uses the conformally flat Codazzi identity for the Schouten tensor $P_{\rm Sch}=(\mathrm{Ric}-Rg/6)/2$, namely $\nabla_a R_{bc}-\nabla_b R_{ac}=(g_{bc}\nabla_a R-g_{ac}\nabla_b R)/6$.

In the [FRW companion](frw-anec-classification.md), the **slicing** distinguishes the timelike eigenvector $\partial_{t_{\rm fl}}$ of $M$. The time eigenvalue minus the common spatial one is $2Y_{\rm fl}$. The former is simple only where $Y_{\rm fl}\ne0$; at coincidence, as in Minkowski and de Sitter space, $M$ is a scalar endomorphism. In either case $P_{\rm Sch}=\nu_{\rm Sch}g+d_0\,dt_{\rm fl}^2$. The following are separate sufficient criteria, not assertions of optimality:
- On the **full smooth flat FRW chart** with $a>0$, global residual NEC and a two-sided complete null geodesic, either $c\le9/11$ (any $\alpha,\beta$) or $F>0$ with **$\beta\ge0$** forces static Minkowski space (A08a).
- In flat FRW, **global residual NEC** and $\beta+9\alpha\le0$ make $\Omega_{\rm fl}$ nonincreasing; constancy forces $H=0$ (A09b II). This is not monotonicity of $Q_{\rm fl}$. Taking $a=e^{-t_{\rm fl}}$, $x_{\rm fl}=1/a=e^{t_{\rm fl}}$, $H=-1$, $\alpha=\beta=0$, one gets $\Omega_{\rm fl}=2H/a^3=-2e^{3t_{\rm fl}}$ decreasing but $Q_{\rm fl}=1/a^3=e^{3t_{\rm fl}}$ increasing. This patch is future null incomplete.
- For **$\alpha>0$**, arbitrary spatial curvature $k_{\rm FRW}$ and $\beta$, and $a(t_{\rm fl})>0$ smooth on **all cosmic time $t_{\rm fl}\in\mathbb R$**, requiring $F>0$ and $D(n,n)\ge0$ only where $Y_{\rm fl}=\dot H-k_{\rm FRW}/a^2>0$ forces $Y_{\rm fl}\le0$ globally (A09b I).
- **Closed FRW counterexample (A03):** FRW symmetry with $f>F>0$ does *not* by itself guarantee ANEC; for $\alpha<0$ and $10\le\beta/|\alpha|\le 28$, closed FRW bounces obey residual WEC (and analytically DEC) with $f>F\ge 1/500>0$ yet violate achronal ANEC by crossing A07d's closed calibration. This is the original subrange; [Track A, §4.1](frw-classification.md#41-two-sets-of-witnesses) also gives separate recipes extending the positive-$F$ residual-NEC comparison down to 7. No wider DEC statement is needed here.

The non-FRW metrics of this paper evade the flat-FRW rigidity mechanisms in two algebraic ways:

1. **Spacelike normal (§§4.3, 5).** The simple direction where the eigenvalues differ is spacelike, so the normal entry is pressure and the negative slice entry is density. In (18) the normal-minus-slice Ricci gap is $-2Y_{\rm th}$, not a rule of opposite signs. At $Z_{\rm th}=3$ the entries are $-9S_{\rm th}/b^2$ and $-S_{\rm th}/b^2$, both negative. In the bag the gap in $L$-units is $-2Y_{\rm bag}/Z^2$, zero throughout the pure cap and flat exterior.
2. **Wave entries invisible to the spectrum (§§3, 4.1, 4.2).** For $U=U(s,\xi)$, raising an index in (3) gives a triangular matrix in the order $(s,\xi,y,v)$. This uses the two translations: for $U=1+\xi^2+y^2+\xi y$ both transverse off-diagonals at the origin are $2$. Retain both the $U_{s\xi}$ entries and the square-zero $-2UU_{ss}\partial_v\otimes ds$ summand. The latter can contribute to $G_{kk}$ and to $M^2$ through cross terms. Compute $J_R$ separately from the full metric and scalar, before restricting to a line. For $U=1+s^2$ one has $M=-4U\partial_v\otimes ds$ but $M^2=J_R=0$. Even in (11) the linear-background side has constant $R$ and $J_R=0$ despite the pulse; the Ricci polynomial cancels its null entry.

### 1.3. Master comparison table

| Construction (ID · Section) | Coefficient sector | Residual NEC / WEC / DEC / SEC | Dimensionless amplitude ($\lvert\alpha R\rvert,\,\lvert\beta\lambda_{\rm Ric}\rvert$) | Variation scale / slow-variation test | Domain & Cauchy time | Global null completeness | Verification tier |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Small-curvature pulse** (A02 · §§3.1–3.2) | $\alpha<0$, $\beta>\frac34\lvert\alpha\rvert$ | **Y** / Y* / Y* / N* on $V$; all N on ambient | $\le c$ for **any** $c>0$ | $A\,g^{-1}(dR,dR)/R^2,\ A\Box R/R\to1$ | Pinched $V$, width $\simeq0.0112$ centrally; GH | **No**; complete generators on $v=0,\xi<\log2$ | `[Lean: 4D chart]` NEC; other tests analytical |
| **Opposite-wedge pulse** (A02c · §3.3) | $\alpha>0$, $\beta<-\frac32\alpha$ | **Y** / Y* / Y* / N* on $V_{\rm cosh}$ for small $\varepsilon$; all N on ambient | $\le c$ for **any** $c>0$ | Contracted $\alpha\,g^{-1}(dR,dR)/R^2\le8\sigma_{\rm mir}^2$ for small pulses; $\alpha\Box R/R\to-1$ | Two-sided cosh lens; GH | **No**; complete generators on $v=0,\cosh\xi<2$ | `[Lean: 4D chart]` NEC only; other tests analytical |
| **AdS corner wave** (A07h.1 · §4.1) | $\alpha=0$, $\beta<0$ | **Y** / N / N / N on $V$; all N on ambient | $0$, $3/2$ on wave; unbounded frame term | Static-side relative Hessian $\sim\delta_*^{-4}$ | Pinched $V$; GH | **No**; cap cuts, and horizon on enlarged domain | `[Lean: 4D chart]` NEC; cuts analytical |
| **Shifted-cosh wave** (A07l · §4.2) | $\alpha\ge0$, $\beta>0$, $15\alpha^2\le\beta^2+\alpha\beta$ | **Y** / **Y** / N / N on $V$; same analytically on full domain | Simple $3\beta/(4\alpha+2\beta)>9/11$; triple and $R\to-\infty$ | $\Box R\ne0$ at $R=0$; $\lvert\nabla R\rvert/\lvert R\rvert\sim2\sqrt{Z_D}$ | $V$ and full $\mathbb R^4$ (GH, $C^2$-inext.) | **No**; transverse rays escape | `[Lean: 4D chart]` WEC & NEC on $V$ only |
| **de Sitter throat** (A07i · §4.3) | $\alpha<0$, $r=\beta/\lvert\alpha\rvert\ge 1$ | **Y** / **Y** / iff $r\ge r_*$* / N | Neck: $32/3$, $16r$ ($f_{\min}=-23/9$) | **Fails** (neck $\lvert\alpha R''/R\rvert=32/3$; amplitude $>9/11$) | Planar $\mathrm{dS}_3$ chart (**GH**); full $\mathbb R\times\mathrm{dS}_3$ extension ($\mathbb R^2\times S^2$) | Planar: **No**; full $\mathbb R\times\mathrm{dS}_3$: **Yes** (all types, $C^2$-inext.)* | `[Lean: 4D chart]` (WEC); `[Analytical]` ($r_*\simeq 8.4505$, full $\mathrm{dS}_3$) |
| **Null-complete bag** (A07i.4 · §5) | $\alpha<0$, $r=\beta/\lvert\alpha\rvert\ge 1$ | **Y** / **Y** / N through $8.43$, Y from $8.6$, mixed at $8.5$ only as specified in §5.2* / N | Neck: $803/75$, $801r/50$ ($f_{\min}=-578/225$) | **Fails** (neck $B_*\lvert\nabla^2 R/R\rvert>10.7r$; diverges as $b_{\rm c}^{-4}$ at flat join) | Single $\mathbb R^4$ chart ($\sigma>-1$); **GH** analytically (`A_gh` not in root) | **Yes** (certified all-null; all-geodesic & $C^2/C^0$-inext. analytically) | `[Lean: 4D chart]` (WEC + `A_complete`); `[Analytical]` (GH, DEC, split) |
| **Lorentz-jet rigidity** (A08e · §6) | All $\alpha,\beta\in\mathbb R$ | Input $N_L\ge 0$ in (26), no independent state term, forces **$p_1=p_2=0$** in the indicated ranges | $c\le3/11$ rigid; analytically $1/2$ here, $15/26$ in R17 v6; through $3/4$ with $L^1$ total; nonconstant at $3/4$ without it* | Complete-line 1D jet ODE (no derivative bound assumed) | Real line $\ell_{\rm jet}\in\mathbb R$ (single-valued profile, one unbroken chord $b_{\rm ch}\ne 0$ for the metric bridge)* | Assumed on the 1D jet parameter $\ell_{\rm jet}\in\mathbb R$ | `[Lean: 1D jet]` (reuses `anec-small-plane`); `[Analytical]` (4D bridge, $c=3/4$) |

The first six rows describe the indicated witnesses, **not every amplitude satisfying a spectral ceiling**. Pulse signs use the simultaneous smallness guards of §§3.1, 3.3 at fixed coefficients or a separately proved finite interval (§3.2). The last row is an implication for jets only. Bold residual passes are chart results; stars, extensions, DEC/SEC, derivative tests and all companion refinements beyond the stated roots are analytical. See Appendix A. In all six examples $G$ and the net $Q$ fail all four conditions somewhere. DEC tests future causal or zero energy flux for each future timelike observer; SEC tests the trace-reversed tensor on timelike vectors.

---

## 2. Unified causal-graph Cauchy lens construction

Three of the wave/pulse counterexamples (§§3.1, 4.1, 4.2) share a single globally hyperbolic chart construction that confines the transverse coordinate $\xi$ to $\xi<\log 2$ throughout the pulse support $|s|\le 1$, while admitting the entire null line $v=\xi=y=0$ without introducing a timelike boundary; §3.3 uses a direct two-sided cosh modification of the same causal-graph mechanism confining $\cosh\xi<2$ on $|s|\le 1$.

### 2.1. The two causal graphs and diffeomorphism

In flat null-transverse coordinates $(s,v,\xi,y)$ with $\eta=-2\,ds\,dv+d\xi^2+dy^2$ ($s=t+z$, $v=(t-z)/2$), let $J(a)=e^{-1/a}$ for $a>0$ and $J(a)=0$ for $a\le 0$. Every right derivative of $J$ at $0$ vanishes. Define the smooth nondecreasing step $\theta(a)=J(a)/(J(a)+J(1-a))$ on $\mathbb R$ (the quotient is identically zero on $a\le0$ and one on $a\ge1$) and the compactly supported pulse $h(s)=J(1-s^2)$ on $(-1,1)$. Set

$$
\begin{aligned}
q_{\rm lens,+}(s)&=\tfrac12\theta(2s+3), & q_{\rm lens,-}(s)&=q_{\rm lens,+}(-s), & q_{\rm lens}(s)&=2q_{\rm lens,+}(s)q_{\rm lens,-}(s)=\min(q_{\rm lens,+}(s),q_{\rm lens,-}(s)),\\
\rho_\pm(s,\xi)&=\tfrac16 J\bigl(1-q_{\rm lens,\pm}(s)e^\xi\bigr), &
C_{\rm cap}(s,\rho)&=\frac{2\rho}{2\rho+2(s+2)+\sqrt{4(s+2)^2+\rho^2}},\\
h_+(s,\xi)&=C_{\rm cap}\bigl(s,\rho_+(s,\xi)\bigr), & h_-(s,\xi)&=-h_+(-s,\xi).
\end{aligned}
\tag{4}
$$

At least one of $q_{\rm lens,\pm}(s)$ always equals $1/2$, and both equal $1/2$ on $[-1,1]$. Whenever $\rho_+=0$ we have $s>-3/2>-2$, so the square root and denominator in $C_{\rm cap}$ are strictly positive everywhere on the composite; reflection gives the same smoothness for $h_-$. We have $-1\le h_-\le 0\le h_+\le 1$, with each cap vanishing precisely where its $\rho_\pm$ vanishes. Consequently,

$$
\Delta(s,\xi):=h_+(s,\xi)-h_-(s,\xi)>0\quad\Longleftrightarrow\quad q_{\rm lens}(s)e^\xi<1.
$$

Define the open lens $V:=\{(s,v,\xi,y)\in\mathbb R^4 : h_-(s,\xi)<v<h_+(s,\xi)\}$. On $|s|\le 1$, $q_{\rm lens}(s)=1/2$ forces $\xi<\log 2$, whereas on $|s|\ge 3/2$ no upper bound on $\xi$ is imposed. At the origin, $\rho_\pm(0,0)=e^{-2}/6$ gives central coordinate width

$$
\Delta(0,0)=2C_{\rm cap}(0,e^{-2}/6)\simeq 0.011215,
$$

shrinking to $0$ as $\xi\uparrow\log 2$. This is a gap in a null coordinate, not a proper thickness. Writing $\mathscr L(a)=(1+e^{-a})^{-1}$, the map $\phi:\mathbb R^4\to V$ from unrestricted chart coordinates $(\sigma_L,\alpha_L,u_0,Y_L)$ is

$$
s=\alpha_L,\qquad \xi=u_0-\log\bigl(1+q_{\rm lens}(s)e^{u_0}\bigr),\qquad y=Y_L,\qquad
v=h_-(s,\xi)+\Delta(s,\xi)\mathscr L(\sigma_L-s),
\tag{5}
$$

with smooth inverse on $V$ given by $\alpha_L=s$, $u_0=\xi-\log(1-q_{\rm lens}(s)e^\xi)$, $Y_L=y$, and

$$
\sigma_L=s+\Lambda,\qquad \Lambda:=\log\frac{v-h_-(s,\xi)}{h_+(s,\xi)-v}.
\tag{6}
$$

For any smooth positive conformal factor $U(s,\xi)^{-1}$ on $V$, pulling back $h_{\rm conf}=U^{-2}\eta$ via $\phi$ yields a smooth Lorentzian metric $g=\phi^*h_{\rm conf}$ on $\mathbb R^4$ with a single conformal representation. **Only if $U$ has a smooth positive ambient continuation** (as for all four explicit profiles) do we use that continuation to assert that the inclusion $(V,h_{\rm conf})\hookrightarrow(\mathbb R^4,h_{\rm conf})$ is a **smooth isometric embedding onto a proper open subset**, not a proper map in the topological sense—at $s=\xi=y=0$, the compact ambient segment $0\le v\le h_+(0,0)$ has noncompact preimage missing its upper endpoint. For example $U=1-q_{\rm lens}e^\xi$ is positive on $V$, but $g_{yy}=U^{-2}$ in the image diverges as $\xi\uparrow\log2$ at $s=v=y=0$. This rules out that coordinate inclusion even with a continuous ambient metric, not every possible extension.

### 2.2. Graph inequality, Cauchy time, and the complete achronal sheet

**Lemma 2.1 (Cauchy lens and complete null sheet).** *Let $h_{\rm conf}=U(s,\xi)^{-2}\eta$ be smooth with $U>0$ on $V$. Then:*
1. *Each cap satisfies the differential inequality $2\partial_s h_\pm+(\partial_\xi h_\pm)^2\le 0$ everywhere.*
2. *The coordinate $\sigma_L$ in (6) has timelike differential $g^{-1}(d\sigma_L,d\sigma_L)<0$, matches the Minkowski time orientation, and satisfies `CauchyTime` for $g=\phi^*h_{\rm conf}$.*
3. *For every fixed $\xi<\log 2$ and $y\in\mathbb R$, the flat null line $v=0$ lies in $V$ and is achronal (even in full conformal Minkowski space). If $U$ is bounded above and away from zero on that line, constant outside $|s|\le 1$, and nonconstant inside it, then the line is affinely complete with $d\lambda=U^{-2}ds$ and*

$$
\int_{\mathbb R}G(k,k)\,d\lambda = 2\int_{\mathbb R}U U_{ss}\,ds = -2\int_{\mathbb R}U_s^2\,ds < 0.
\tag{7}
$$

*Proof.* (1) For $h_+$, write $a=1-q_{\rm lens,+}e^\xi$ and $\rho=\rho_+$. On $0<a\le 1$, $e^{1/a}\ge 1/(24a^4)$ gives $\rho_\xi^2=J(a)^2(1-a)^2/(36a^4)\le \frac{24}{36}J(a)=4\rho$, while $\rho_s\le 0$ (and $\rho_s=0$ for $s\le -3/2$). For $\rho>0$, write $C_{\rm cap}=\Phi_{\rm cap}(\tilde r)$ with $\tilde r=2(s+2)/\rho$, $j(\tilde r)=(\tilde r+\sqrt{\tilde r^2+1})/2$, and $\Phi_{\rm cap}=1/(1+j)$. Since $\Phi_{\rm cap}'\le 0$ and $\tilde r^2|\Phi_{\rm cap}'|\le 1$ (for $\tilde r\ge 0$, $j\ge\tilde r$ and $j'\le 1$; for $\tilde r<0$, $\tilde r^2 j'\le 1/4$), we get $\partial_s C_{\rm cap}+2\rho(\partial_\rho C_{\rm cap})^2=\frac{2\Phi_{\rm cap}'}{\rho}(1+\tilde r^2\Phi_{\rm cap}')\le 0$. Since $\partial_\rho C_{\rm cap}=-\tilde r\Phi_{\rm cap}'/\rho\ge 0$ for $s\ge -2$ and $\rho_s=0$ for $s<-2$, the chain rule gives $2\partial_s h_++(\partial_\xi h_+)^2\le 0$; reflection proves the same for $h_-$.

(2) Putting $A_-=(v-h_-)^{-1}$, $A_+=(h_+-v)^{-1}$, and $A_*=A_-+A_+$, weighted Cauchy–Schwarz yields

$$
\eta^{-1}(d\sigma_L,d\sigma_L)\le -2A_*+A_*\sum_\pm A_\pm\bigl(2\partial_s h_\pm+(\partial_\xi h_\pm)^2\bigr)<0.
$$

On any future Minkowski causal vector $\xi_{\rm c}$ ($\xi_{\rm c}^s,\xi_{\rm c}^v\ge 0$, $(\xi_{\rm c}^\xi)^2+(\xi_{\rm c}^y)^2\le 2\xi_{\rm c}^s \xi_{\rm c}^v$), completing the square gives $(dv-dh_\pm)(\xi_{\rm c})\ge \xi_{\rm c}^v+\frac12(\partial_\xi h_\pm)^2 \xi_{\rm c}^s-|\partial_\xi h_\pm|\sqrt{2\xi_{\rm c}^s \xi_{\rm c}^v}\ge 0$. Hence $s,v,\Lambda,v-h_-,v-h_+$ are nondecreasing along any locally absolutely continuous future causal curve, and $d\sigma_L$ is strictly positive on every nonzero future causal vector (identifying orientations). If $\sigma_L=s+\Lambda$ is bounded above on a future tail, then $s$ and $\Lambda$ are separately bounded above and converge; since $|v|\le 1$, $t=s/2+v$ converges, and $|\dot\xi|,|\dot y|,|\dot z|\le\dot t$ force convergence of all coordinates. Because $v-h_-$ stays above its positive initial value and $h_+-v=(v-h_-)e^{-\Lambda}$ stays bounded away from zero, the limit lies in $V$. Time reversal gives the past endpoint. (Note also that $V$ is causally convex in Minkowski space, so causal diamonds inside $V$ coincide with compact Minkowski diamonds.)

(3) Any future timelike curve has $\dot v>0$ almost everywhere, prohibiting two intersections with $v=0$. By (3), $\nabla_{\partial_s}\partial_s=-2(U_s/U)\partial_s$, so $k=U^2\partial_s$ is affinely parametrized with $d\lambda=U^{-2}ds$, complete on $\mathbb R$ whenever $U^{\pm 1}$ is bounded along the line. Since $G(k,k)=R_{kk}=2U^3 U_{ss}$, changing variables gives $2\int_{\mathbb R}U U_{ss}\,ds=-2\int_{\mathbb R}U_s^2\,ds<0$ by compact support of $U_s$. $\square$

**Exactly which generators are complete on the four original lenses? `[Analytical]`** Each $\partial_v$ ray at fixed $(s,\xi,y)$ has finite affine length in the lens: $U_v=0$ and $h_-<v<h_+$. More generally null images are straight chords and affine length is proportional to the integral of $U^{-2}$ against flat affine parameter. An **upper bound on $U^{-2}$ alone** excludes completeness at a finite cut. The pulses have bounded exponents on their lenses; in (11) $U^{-2}\le1$ even though $U\to\infty$ to the left; in (13) $U^{-2}\le\kappa_D^{-2}$. Thus every complete generator contains a whole straight line. Bounded $v$ forces constant $v$, hence constant $\xi,y$ by nullity. Since $h_+\to0$ at $s\to+\infty$ and $h_-\to0$ at $s\to-\infty$, necessarily $v=0$, with $\xi<\log2$ (or $\cosh\xi<2$ in §3.3). Conversely $U$ is bounded above and below **on each such line**, constant on the tails, so all these lines are complete. There are two labels $(\xi,y)$; including the free coordinate $s$, their union is **three-dimensional**, not an open tube. Every maximal null geodesic outside this family has at least one finite affine end. In the four explicit profiles a short ambient timelike geodesic through the upper graph at $s=\xi=y=0$ also leaves the lens in finite proper time: the conormal $dv-dh_+$ is strictly positive on its future tangent. A cut need not coincide with loss of NEC.

**Clocks.** For a future tangent and a specified unit observer $o$ at a reference event, let $\mathcal E_o=-g(k,o)>0$. Multiplying the affine parameter by this **constant** sets the reference energy to one and divides every geometric integral by $\mathcal E_o$; conversion to integrated physical stress divides again by $8\pi G_{\rm N}$. In §3 use dimensionless coordinates and $g=C_{\rm met}e^{2w}\eta$, with $C_{\rm met}=A$ or $k_{\rm mir}$. For (7) applied to $U=e^{-w}$ the incoming flat tail on the original sheet has $k=\partial_s$, $o=C_{\rm met}^{-1/2}\partial_t$, so $\mathcal E_o=\sqrt{C_{\rm met}}/2$ and the unit-energy integral is $2\mathcal I/\sqrt{C_{\rm met}}$. Merely choosing a length-valued parameter need not do this. We compare signs, not raw energy budgets.

---

## 3. Arbitrarily small Ricci eigenvalues with order-one relative transverse Hessian and box ratios (A02 & A02c)

The ratios use $|\alpha|$ and are taken where $R\ne0$. They do not bound all frame derivatives: the time derivative of $\log|R|$ diverges at the pulse edges.

In this section we prove that leaving FRW symmetry destroys amplitude-only rigidity in **two opposite coefficient wedges**: the physical-Euler wedge $\alpha<0,\beta>3|\alpha|/4$ (A02, §§3.1–3.2) and the mirror wedge outside the free-field dictionary (30), $\alpha>0,\beta<-3\alpha/2$ (A02c, §3.3). In both wedges, arbitrarily small scalar curvature and real Ricci eigenvalues are compatible with global hyperbolicity (`CauchyTime`), residual NEC, and negative achronal ANEC—precisely by riding the nonperturbative scalaron scale $\sqrt{|\alpha|}$ to cancel the $O(\varepsilon)$ residual identically.

### 3.1. Scaling, exact factorization, and uniform signs for $\alpha<0, \beta>3|\alpha|/4$ (A02)

**Theorem 3.1 (`MasterConjecture.wgh_full`, `[Lean: 4D chart]`).** *For every $\alpha,\beta,c\in\mathbb R$ with $\alpha<0$, $\beta>\frac34|\alpha|$, and $c>0$, $\neg\,\mathrm{MC}(T_{\rm anom}(\alpha,\beta),\,A_{\rm small}(\alpha,\beta,c)\wedge A_{\rm gh})$.*

*Proof.* Set $A:=|\alpha|>0$ and $r:=\beta/A>3/4$. Rescaling $g=A g_1$ leaves the connection, covariant Ricci tensor, Einstein tensor, null cones, and affine geodesics invariant, while dividing $R$, every $\lambda_{\rm Ric}$, $H^{(1)}$, and $H^{(3)}$ by $A$. Thus $Q[\alpha,\beta;A g_1]=Q[-1,r;g_1]$, reducing the problem to $(\alpha,\beta)=(-1,r)$ with $h_{\rm conf}=e^{2w_p}\eta$ ($U=e^{-w_p}$).

Using the bump $h(s)=J(1-s^2)$ from §2.1, define

$$
F_p(s,\xi):=\varepsilon h(s)e^\xi,\qquad \gamma:=\tfrac12\left(\tfrac14+\tfrac r3\right),
\qquad W_p(F_p):=F_p+\gamma F_p^2,\qquad w_p:=W_p(F_p),
\tag{8}
$$

with $\varepsilon>0$ chosen below. On $|s|<1$, set $\ell_s=ds$, $p_c=d\xi+(\log h)'ds$, $L_h=(\log h)''=-2(1+3s^2)/(1-s^2)^3<0$, and $D_p=F_p\,d/dF_p$. Then $\eta^{-1}(p_c,p_c)=1$, $\eta^{-1}(p_c,\ell_s)=\eta^{-1}(\ell_s,\ell_s)=0$, and any function $\Psi(F_p)$ satisfies $\partial\Psi=(D_p\Psi)p_c$, $\partial^2\Psi=(D_p^2\Psi)p_c\otimes p_c+(D_p\Psi)L_h\ell_s\otimes\ell_s$. Crucially, $\Box_\eta F_p=F_p$: the transverse exponential solves the homogeneous positive-mass-squared linear equation that cancels the first-order residual identically.

Introduce

$$
A_p=D_p W_p,\quad B_p=D_p^2 W_p,\quad C_p=B_p-A_p^2,\quad J_p=B_p+2A_p^2,\quad N_p=B_p+A_p^2,\quad r_p=-6e^{-2W_p}N_p.
$$

Then by (3), $R=r_p(F_p)$ and $\mathrm{Ric}=-2(C_p\,p_c\otimes p_c+A_p L_h\,\ell_s\otimes\ell_s)-J_p\eta$. Writing $\zeta_p=p_c(n)$ and $n^s=\ell_s(n)$ for any null vector $n$, the normalized residual contraction from (2) factors exactly as

$$
\begin{aligned}
D(n,n)&=P(F_p)\zeta_p^2+Q_p(F_p)L_h(n^s)^2,\\
P&=-2C_p+e^{-2W_p}\bigl(2D_p^2 N_p-12A_p D_p N_p+12A_p^2 N_p-4r C_p A_p^2\bigr),\\
Q_p&=-2A_p+e^{-2W_p}\bigl(2D_p N_p-4r A_p B_p\bigr).
\end{aligned}
\tag{9}
$$

Expanding in $F_p$ using $A_p=F_p+2\gamma F_p^2$, $B_p=F_p+4\gamma F_p^2$, $N_p=F_p+(4\gamma+1)F_p^2+O(F_p^3)$ cancels both linear terms ($-2F_p+2F_p=0$) and leaves

$$
P(F_p)=(24\gamma-6)F_p^2+O(F_p^3),\qquad Q_p(F_p)=-(4r-12\gamma)F_p^2+O(F_p^3).
$$

Because $\frac14<\gamma<\frac r3$, both leading coefficients $p_{\rm lead}=24\gamma-6=4r-3$ and $q_{\rm lead}=4r-12\gamma=2r-\frac32$ are strictly positive. With $M_3=1+\max_{0\le \tau_0\le 1}\max\{|P'''(\tau_0)|,|Q_p'''(\tau_0)|\}$ and $F_0=\min\{1,\,3\min(p_{\rm lead},q_{\rm lead})/M_3\}$, Taylor's remainder bound gives $P\ge p_{\rm lead} F_p^2/2>0$ and $Q_p\le-q_{\rm lead} F_p^2/2<0$ on $0<F_p\le F_0$. Since $L_h<0$, both summands of (9) are nonnegative simultaneously for every null direction without needing uniform bounds on $(\log h)'$ or $L_h$; at $|s|\ge1$ all jets vanish and $D=0$.

On the lens $V$ of §2, $e^\xi<2$ throughout $|s|\le 1$, so $0\le F_p\le 2\varepsilon$. Letting $M_h=\max(1,\|h\|_\infty,\|h'\|_\infty,\|h''\|_\infty)$ and $K_h=2M_h+64\gamma M_h^2$, choose

$$
\varepsilon=\min\left\{1,\frac{F_0}{2},\frac{1}{K_h},\frac{c}{48K_h},\frac{c}{64K_h r}\right\},\qquad \delta=\varepsilon K_h\le 1.
$$

Then all Cartesian partials of $w_p$ through order two are bounded by $\delta$, giving $|R_{ij}|\le 16\delta$ and $|R|\le 48\delta$ in Cartesian coordinates. If $R_{ij}v^j=\lambda_{\rm Ric}h_{ij}v^j$ with $v\ne 0$, maximizing $|v^i|$ gives $|\lambda_{\rm Ric}|e^{2w_p}|v^i|\le 64\delta|v^i|$, hence $|\lambda_{\rm Ric}|\le 64\delta$ without assuming diagonalizability. Restoring the factor $A$ yields $|\alpha|\,|R[g]|\le 48\delta\le c$ and $|\beta|\,|\lambda_{\rm Ric}[g]|\le 64r\delta\le c$ everywhere on $V$. Pulling back via $\phi:\mathbb R^4\to V$ satisfies `CauchyTime` and gives the complete achronal null line $v=\xi=y=0$ with negative integral (7) by Lemma 2.1. $\square$

### 3.2. Analytical scope of A02: ambient failure, rapid variation, residual DEC, and two first crossings `[Analytical]`

All statements in this subsection are analytical scope analyses outside `anec-wgh-full`.

1. **Natural ambient extension fails residual NEC.** The ambient spacetime $(\mathbb R^4, A e^{2w_p}\eta)$ is globally hyperbolic and both null and timelike geodesically complete: $w_p\ge 0$ gives infinite affine length on every flat null line, while on a timelike geodesic parametrized at unit speed for $g/A$, $p_v=e^{2w_p}\dot s\ne 0$ is constant and $d^2\xi/ds^2=-e^{2w_p}A_p/p_v^2\le 0$ bounds $\xi$ above on any finite proper-time interval, keeping $w_p$ and all momenta bounded (excluding any connected smooth proper extension). Yet **residual NEC fails** on this extension for every admissible $(\alpha,\beta)$: at $s=0$, increasing $\xi$ forces $F_p$ to cross $C_p=B_p-A_p^2=0$, where $F_p=2A_p-A_p^2$ ($1<A_p<2$), $D_p B_p=3A_p^2-2A_p$, $D_p^2 B_p=7A_p^2-6A_p$, and the $r$-term in $P$ drops out, leaving
   $$
   P=2e^{-2W_p}A_p\bigl(2A_p^3-12A_p^2+15A_p-6\bigr)<0
   $$
   (the cubic decreases from $-1$ on $[1,2]$). Evaluating (9) on the null vector $n=\delta_0\partial_s+(2\delta_0)^{-1}\partial_v+\partial_\xi$ ($\zeta_p=1, L_h(0)=-2$) gives $D(n,n)=P-2Q_p\delta_0^2<0$ for small $\delta_0>0$. The original cut is not maximal: [R11 v5, §7.3](small-curvature.md#73-domain-achronality-and-the-natural-extension) gives the exact range for a **common graph multiplier** $\omega_g>0$: $\omega_g\le24e^{z_*}/[z_*^2(z_*-1)^2]\simeq8.70491$, $z_*=(5+\sqrt{17})/2$. Indeed for $\rho_+>0$ the maximum of $(\partial_\xi\rho_+)^2/\rho_+=e^{-z_g}z_g^2(z_g-1)^2/6$ occurs at $z_g=(1-q_{\rm lens,+}e^\xi)^{-1}=z_*$. The scaled graph estimate needs this maximum times $\omega_g$ at most four; above it the upper boundary becomes timelike late at the maximizing $\xi$, precluding compact diamonds by local timelike detours. In particular a fourfold extension preserves GH, the complete sheet and the tests at both optima. Conversely, on a fixed active $s$ slice, continuing the positive exponential tail to the right within the same two-translation ansatz under residual NEC permits a coordinate displacement less than $1/A_p$ evaluated at the initial point with $C_p>0$ and negative transverse pressure (same reference). This is neither a null affine bound nor a theorem about arbitrary extensions. Whether an *inextendible* small-curvature counterexample exists remains open.
2. **Not slowly varying or perturbatively order-reduced.** Because $r_p=-6F_p+O(F_p^2)$ and $\partial_\xi=D_p$ on functions of $F_p$, at every fixed amplitude $\varepsilon>0$ the orthonormal component $e_\xi=A^{-1/2}e^{-w_p}\partial_\xi$ and both coordinate-invariant relative derivative diagnostics satisfy
   $$
   \frac{A(\nabla^2 R)(e_\xi,e_\xi)}{R}=e^{-2w_p}\frac{D_p^2 r_p-A_p D_p r_p}{r_p}\to 1,\quad
   \frac{A\,g^{-1}(dR,dR)}{R^2}=e^{-2W_p}\left(\frac{D_p r_p}{r_p}\right)^2\to 1,\quad
   \frac{A\,\Box_g R}{R}=e^{-2W_p}\frac{D_p^2 r_p+2A_p D_p r_p}{r_p}\to 1
   $$
   as $\xi\to-\infty$ at $s=0$ (or as $\varepsilon\downarrow 0$ at fixed interior points). Stretching the transverse exponential $e^\xi\mapsto e^{k_0\xi}$ ($k_0>0,k_0\ne 1$) breaks the linear cancellation: at $s=0$, $D(n,n)=-2(1-k_0^2)(k_0^2-2\delta_0^2)F_p+O(F_p^2)$, which turns negative for $0<\delta_0<k_0/\sqrt 2$ when $0<k_0<1$ and for $\delta_0>k_0/\sqrt 2$ when $k_0>1$. Tracing the field equation gives $(\Box_g-1/A)R=(\operatorname{tr}_g D-\frac{\beta}{2}E_4)/A$: the pulse rides the homogeneous positive-mass-squared ($1/A$) $R^2$ scalaron mode rather than a massive matter field, balancing $\alpha\Box R$ against $R$ at $O(\varepsilon)$ while $D=O(\varepsilon^2)$. Counting the entire fourth-order correction as perturbative about Einstein gravity and iterating the lower-order trace equation would discard this homogeneous mode (compare [11, (3.6)–(3.11)] in its FRW setting). The prescribed Gaussian of [3, (37)–(42)] is not a proof of all-direction residual NEC.
3. **Formal NEC versus analytical WEC and DEC.** Write $U_p^2=e^{-2W_p}$. The terms suppressed by null projection give
   $$
   D=H_\eta\eta+P\,p_c\otimes p_c+Q_pL_h\,ds\otimes ds,\qquad
   D_p[U_p^2(H_\eta+P)]=-3U_p^2 A_p P,
   $$
   where $H_\eta=D_{yy}$ and the second identity is the $\xi$ divergence equation. Thus $H_\eta<-P<0$ inside the positive range of (9) starting at zero. In units $U_p^2/A$ the nondust density $-H_\eta$ dominates the absolute pressures $|H_\eta+P|,|H_\eta|,|H_\eta|$; the last block is nonnegative null dust. This proves DEC, hence WEC. Boosting a timelike unit vector orthogonal to $p_c$ toward $\partial_v$ gives limiting trace-reversed contraction $U_p^2(H_\eta+P/2)/A<0$, violating SEC. Only NEC is certified.
   
   There is an engineered classical realization of this **residual alone**: $\varphi=\int_0^{F_p}\sqrt{P(F')}\,dF'/F'$, $\mathcal V(\varphi)=-U_p^2(H_\eta+P/2)/A$. The integrand extends positively at zero, so the inverse is smooth there; $\mathcal V=\varphi^2/(2A)+O(\varphi^3)$. Since $d\varphi=\sqrt P\,p_c$, its canonical stress is the nondust block. The null gradient $-g^{-1}ds=(U_p^2/A)\partial_v$ is affine and divergence free and transports $Q_pL_h$ unchanged. Separate conservation implies the scalar equation wherever $d\varphi\ne0$; flat matching and $\mathcal V'(0)=0$ cover the exterior. This does not realize $Q$.

4. **First crossing, not a sampled optimum.** Fix the graph, midpoint $\gamma$, central line and dimensionless clock of (7); positive affine dilation divides the integral by the dilation factor. The range of $F_p$ is $[0,2\varepsilon/e)$, already swept at $s=v=0$. The normalized characteristic polynomial in a spectral variable $\lambda_p$ is $(\lambda_p+3U_p^2B_p)(\lambda_p+U_p^2J_p)^3$: the projector $p_c^\sharp\otimes p_c$ (flat raising) annihilates the null summand on either side, and $J_p+2C_p=3B_p$. Where $C_p>0$ the $3B_p$ branch is **simple**, the $J_p$ branch triple with a possible Jordan block. Thus the three tests are $6U_p^2N_p,\ 3rU_p^2 B_p,\ rU_p^2 J_p$. Dropping the last requires $3B_p-J_p=2C_p\ge0$.

   For $r=1,31/9$ respectively $\gamma=7/24,151/216$. On $0<F_p\le1/500$, the quadratic formulas give
   $$
   1\le A_p/F_p\le1.003,\quad 1\le B_p/F_p\le1.006,\quad
   1\le D_p B_p/F_p\le1.012,\quad D_p N_p/F_p\le1.018,\quad 0<C_p\le B_p.
   $$
   Also $2F_p\le e^{2W_p}-1\le2.02F_p$ by $e^t\le(1-t)^{-1}$ for $0\le t<1$. Using $D_p B_p-A_p=6\gamma F_p^2$ and $D_p^2N_p-C_p=12\gamma F_p^2+A_p^2+2B_p^2+2A_p D_p B_p$, (9) yields independently of the Taylor recipe
   $$
   \frac{Q_p}{2U_p^2 F_p^2}\le6\gamma-2(r-1)-2<0,\qquad
   \frac{P}{2U_p^2 F_p^2}\ge12\gamma+5-6(1.003)(1.018)-0.014-2.02(1.006)>0.32 .
   $$
   Here $2rC_p A_p^2/F_p^2<0.014$. For $B_p,N_p,J_p$ each logarithmic-coordinate derivative $D_p$ is at least $F_p$ and the function is below $1.011F_p$, so multiplication by $U_p^2$ preserves strict increase. The trace dominates at $r=1$; at $31/9$, $2N_p/B_p<2.005<r$ makes the simple eigenvalue decisive. For $c=0.01$, substituting $t=2W_p$ in $1-t+t^2/2-t^3/6\le e^{-t}\le1-t+t^2/2$ brackets the first equality $F_*$ in $(0.0016662,0.0016663)$ and $(0.0009670,0.0009671)$ respectively. The maximal admissible $\varepsilon_*=eF_*/2$ is allowed although $F_*$ is not attained. Every larger pulse includes values just above it, regardless of any later decrease. Since $D_p(U_p^2A_p^2)=2U_p^2A_p C_p>0$, (7) is most negative at this maximum **over this amplitude family only**.

   Bisection in those brackets and midpoint quadrature for $-4\int_0^1U_p^2A_p^2[(\log h)']^2ds$ (double 1,000 panels to 2,000) give estimates, not enclosures:
   - $r=1$ (shifted scalar): $\varepsilon_*\simeq0.002264617$, $\mathcal I\simeq-4.19989\times10^{-6}$, $\inf f=299/300$.
   - $r=31/9$ (unshifted $-18$ Maxwell): $\varepsilon_*\simeq0.001314292$, $\mathcal I\simeq-1.41524\times10^{-6}$, $\inf f\simeq0.99806264$.
   
   These exceed the recipe amplitudes by factors above $299$ and $1350$, respectively, using $M_h\ge1$; the coupling infima are limiting values, not attained minima. Generally $f\ge1-c/3$; there is no single rank-one Schouten factor in the generic pulse. The respective approximate suprema of $(|R|,|\lambda_{\rm Ric}|)\ell_{\rm P}^2$ are $(11.310,5.645)/n_0$ and $(0.3652,0.1824)/n_1$. These are not frame bounds: at $s=0.9,\ v=y=0,\ e^\xi=1.9$ the signed sample $U_p^2[J_p-2(C_p((\log h)')^2+A_pL_h)]\ell_{\rm P}^2/A$ is about $-74.87/n_0$ and $-2.414/n_1$, respectively.

   For analytic $W_p=F_p+\gamma F_p^2+\tau_3 F_p^3+\cdots$, simultaneous leading signs require $1/4\le\gamma\le r/3$. At $r=3/4$ the cubic coefficients $144\tau_3-30$ and $48\tau_3-11/2$ would require $\tau_3\ge5/24$ and $\tau_3\le11/96$. This obstruction concerns the exponential ansatz, not the wedge boundary in general. Positive $\alpha$ cannot cancel $1+\alpha k_0^2$ with a real transverse exponential rate.

5. **Split on the complete sheet.** Here $r_p=AR$, $U_p=e^{-W_p}$, $F_p=\varepsilon_\xi h$ with $0<\varepsilon_\xi=\varepsilon e^\xi<2\varepsilon$. In the axis expansion below $\varepsilon_\xi=\varepsilon$; off axis replace $\varepsilon$ by $\varepsilon_\xi$. Integration by parts in $2\int r_p U_p(U_p)_{ss}\,ds$ gives
   $$
   K_p:=\frac{\mathcal I[AR\,G]}{\mathcal I[G]}
     =\left\langle r_p-\frac{D_p r_p}{A_p}\right\rangle
     =\left\langle6U_p^2\left(\frac{D_p B_p}{A_p}-B_p-3A_p^2\right)\right\rangle,\qquad
   \frac{\mathcal I[\mathcal T]}{\mathcal I[G]}=1+(1+q_{\rm sh})K_p/3 .
   $$
   The brackets average with positive weight $U_p^2 A_p^2[(\log h)']^2 ds$ on the interior, not at $F_p=0$. Since $D_p B_p/A_p=1+6\gamma F_p/(1+2\gamma F_p)$, $K_p\to6$ and is positive for sufficiently small pulses and on both benchmark intervals. The exact sign switch is $q_{\rm sh}=-1-3/K_p$ there. At fixed ratio,
   $$
   \mathcal I[\mathcal T]=-(6+4q_{\rm sh})\varepsilon^2\int_{-1}^1(h')^2 ds+O(\varepsilon^3).
   $$
   Thus the ratio is **asymptotic** to leading order $3+2q_{\rm sh}$, not bounded below by three for all $q_{\rm sh}\ge0$. Indeed at $r=1$ the parenthesis in $K_p$ is below $1+0.75F_p<e^{2W_p}$, hence $K_p<6$; $q_{\rm sh}=0$ then gives a ratio strictly below three. This split is not the pure scalar: e.g. $18$ scalars and one $-18$ vector give $a_q=0$ and allow $r=1$ by retuning. At $31/9$ the parenthesis exceeds $1+3.17F_p$ by the bounds above, so $K_p>6$. Numerical values of $K_p$ are about $5.99734,6.00147$ in order. At $31/9$ the shifted integrals are about $-4.246\times10^{-6}$ for $q_{\rm sh}=0$ and $-6.134\times10^{-6}$ for $2/3$ ($+12$ Maxwell with the net law held fixed); unshifted $-18$ Maxwell gives $q_{\rm sh}=-1$ and exactly $\mathcal I[G]$.

   **Negative ratios are different.** Equation (30) gives $a_q/\beta\ge-9/31$ for nonzero field counts, with equality for pure $-18$ Maxwell. Thus $r\le31/9$ implies $q_{\rm sh}\ge-1$, but at $r=7$ choose $\alpha=-62n_1\ell_{\rm P}^2/(7\cdot360\pi)$, $a_q=-18n_1\ell_{\rm P}^2/(360\pi)$, so $q_{\rm sh}=-63/31$. The ratio tends to $-33/31$; the shifted integral is **positive** for sufficiently small pulses even with $f_{\rm shift}\ge1$. For example $\varepsilon=10^{-4}$ gives $F_p<10^{-4}$, $\gamma=31/24$, $A_p,B_p<1.001F_p$, $D_pN_p<1.003F_p$. The preceding sign bounds with $2rC_p A_p^2/F_p^2<0.002$ give $P>0,Q_p<0$, all amplitudes below $0.002103$, and the displayed integrand for $K_p$ exceeds $3$, so $1-32K_p/93<0$. This is correlation with sign-changing $G_{kk}$, not the bag mechanism. At any fixed nonzero $q_{\rm sh}$ the far-left contraction at $s=0$ on the vector of item 1 is $2q_{\rm sh}(1-2\delta_0^2)F_p+O(F_p^2)$ by linear cancellation. Choose $\delta_0=1$ for positive ratio and $1/2$ for negative. At zero ratio the negative integral suffices. Thus $\mathcal T$ and $Q_q=\mathcal T-D$ fail all four pointwise tests on the lens, hence also on its extension. No vector state is inferred.

6. **Finite-amplitude comparison, not an extrapolation.** For $|AR|\le1$ on a generator, $B_p<1/3$: a first hit would give $|AR|\ge2e^{-2/3}>1$ since $W_p\le B_p$. Thus $A_p\le B_p$ and $D_pB_p/A_p\ge1$ give $K_p>0$. For $q_{\rm sh}\ge-1$ the sum therefore has negative integral on **every** generator with this guard. [R11 v5, §7.5](small-curvature.md#75-exact-split-on-the-complete-sheet) also integrates the $H^{(3)}$ term and proves a negative field integral under this guard for either list in (30), $q_{\rm sh}/r\ge-9/31$. Its $U$ is our $U_p^2$.

   In particular take $r=31/6-10^{-4}$, $\varepsilon=0.0008$ and $n_1>0$ pure vectors. In the $-18$ prescription $q_{\rm sh}=-9r/31$, $\kappa=(62/r-18)n_1/(34560\pi^2)$. The same companion's inequalities give $F_p<0.0006$, $|\alpha R|<0.00362$, $|\beta\lambda_{\rm Ric}|<0.00934$, $f>0.99879$, $\min f_{\rm shift}=1$ and the strict residual signs in the pulse. The weighted mean $K_p/6$ increases strictly with $\varepsilon_\xi$ and crosses $(18r/31-2)^{-1}$ between $10^{-5}$ and $0.0008$. Thus the sum goes from negative to positive with one zero **offset** (any $y$), while $G$ and $Q_q$ average negatively. This uses the derivative and covariance bounds there, not a numerical root. With the compensated $+12$ assignment at the **same net law**, $q_{\rm sh}=6r/31>0$ gives a negative sum everywhere on the sheet. The limiting vector ratio $3-18r/31$ is not a finite-amplitude boundary.

**What is specific to the original cut?** The following comparisons concern the same exponential metric, not a larger formal amplitude. A useful fact for all the cuts here is that if two events are joined by a causal path **inside** a globally hyperbolic open Minkowski subdomain with a positive conformal factor, their entire flat diamond is inside. Interpolate the spatial paths at equal Minkowski time between the given path and any two causal legs through a point of that diamond. The unit speed bound is convex. Parameters keeping the path inside form an open set by compactness of the path and a closed set by compactness of the intrinsic diamond in the ambient space. This does not presume an intrinsic path for arbitrary endpoints.

- **Width at the two §3.2 optima ($c=0.01$, $r=1,31/9$)** ([A02i.2–4](../../logs/20261229T210002Z.md#a-sharp-width-for-the-fixed-pulse)). In the component containing the axis, continuity, openness and the first crossing require $\xi<X_{\rm cut}(s):=\log2+s^2/(1-s^2)$ during $|s|<1$, exactly the condition $F_p<F_*$. At $s=t_0,\xi=y=0$ the positive endpoint of the **connected** $v$ interval containing zero is at most
  $$
  H_{\rm cut}(t_0)=\inf_{-1<s<1,\ s<t_0}\frac{X_{\rm cut}(s)^2}{2(t_0-s)}
  $$
  (empty infimum $+\infty$); the lower endpoint is at least $-H_{\rm cut}(-t_0)$. Indeed a larger positive displacement allows a broken causal path from sufficiently far back on the axis through $\xi=X_{\rm cut}(s)$, spending arbitrarily little $v$ on the first leg. The intrinsic route along axis and fibre then forces that forbidden point inside. Conversely delete the flat causal future and past of $\{v=0,\ |s|<1,\ \xi\ge X_{\rm cut}(s)\}$ and take the axis component. The deleted sets are closed: bounded endpoints bound transverse displacement from the source by the causal inequality, and $X_{\rm cut}$ diverges at the edges. The complement is causally convex, hence has compact diamonds, excludes the forbidden aperture by vertical null segments and attains these interval bounds. At zero, minimizing in $z_{\rm cut}=s^2$ gives $(1-\log2)z_{\rm cut}^2+(3+2\log2)z_{\rm cut}-\log2=0$ and width $2H_{\rm cut}(0)\simeq1.95168$, not proper distance. This optimizes among GH open cuts, not merely common multiples of the original graphs. Since $H_{\rm cut}(t_0)\le(\log2)^2/(2t_0)$ for $t_0>0$, no open bundle of **parallel** complete lines around the axis survives.
- **Tilt changes the conclusion** ([A02i.5–7](../../logs/20261229T210002Z.md#a-tilted-family-fills-a-different-cut)). A different cut, not an enlargement, uses $r_{\rm cut}>0$, $|v_{\rm cut}|<1/8$, $s,y\in\mathbb R$:
  $$
  \xi=\tfrac12-r_{\rm cut}+s v_{\rm cut},\qquad
  v=-r_{\rm cut}v_{\rm cut}+s v_{\rm cut}^2/2,\qquad
  q_{\rm cut}=(\xi-\tfrac12)^2-2sv=r_{\rm cut}^2 .
  $$
  The label Jacobian is $r_{\rm cut}$; the equation $v-v_{\rm cut}(\xi-1/2)+s v_{\rm cut}^2/2=0$ has a unique root with positive derivative in the image. Here $\xi<5/8<\log2$ during the pulse, so all amplitude and residual bounds transfer. A Cauchy coordinate is
  $$
  T_{\rm cut}=(s+v)(1+1/q_{\rm cut})-\operatorname{artanh}(8v_{\rm cut}).
  $$
  Indeed $dv_{\rm cut}=-(dv-v_{\rm cut}d\xi+v_{\rm cut}^2ds/2)/r_{\rm cut}$ is nonpositive on future causal tangents. Inversion of $(s,v,\xi-1/2)$ by $q_{\rm cut}$ has differential a positive multiple of reflection in a spacelike vector, preserving time orientation. Thus the two time terms have timelike differentials and all three terms are nondecreasing. A bounded future clock gives a finite flat limit and keeps the slope interior. A nonzero null projected limit would make the inverted time diverge, and a spacelike projection cannot reach the origin causally. The limit is interior; reverse for the past. At fixed labels the clock is affine increasing onto $\mathbb R$, so with $\log r_{\rm cut},\operatorname{artanh}(8v_{\rm cut}),y$ it gives a single chart. Every fixed-label fibre is a complete achronal straight null image with flat tails and negative integral by (7) using the **total** $s$ derivative, since $F_p=\varepsilon e^{1/2-r_{\rm cut}+sv_{\rm cut}}h(s)$ is nonconstant. Its incident energy is $\sqrt A(1+v_{\rm cut}^2)/2$. These lines fill an open set but do not come from parallel transport in the incoming flat region [6, §II.A]. At $s=\xi=y=0$ the finite interval $|v|<1/16$ still cuts a null ray. The extension and slow-variation failures remain.
- **Free fall at the exit.** For any smooth unit timelike observer crossing the interior of $s=1$ at proper time $\tau_{\rm e}$ with $\dot s_{\rm e}>0$, including the local geodesic with that velocity, $R\sim-6F_p/A$ and the analytic expansion gives
  $(\tau_{\rm e}-\tau_{\rm obs})^2\,d\log|R|/d\tau_{\rm obs}\to-1/(2\dot s_{\rm e})$
  from inside, since $(\log h)'=-2s/(1-s^2)^2$. This assumes a crossing, not that every observer reaches the face. Absolute derivatives vanish there.

### 3.3. Opposite-wedge small-curvature pulse on a two-sided cosh lens: $\alpha>0, \beta<-3\alpha/2$ (A02c)

When $\alpha>0$ (the tachyonic-scalaron sign $m_{\rm sc}^2=-1/\alpha<0$), replacing the transverse exponential $e^\xi$ by an oscillatory cosine $\cos(\sigma_{\rm mir}\xi)$ restores the $O(\varepsilon)$ cancellation $\Box_\eta(\cos(\sigma_{\rm mir}\xi))=-\sigma_{\rm mir}^2\cos(\sigma_{\rm mir}\xi)$, yielding a second Lean-certified small-curvature Cauchy-lens counterexample in the opposite ($\beta<0$, outside (30)) wedge.

**Theorem 3.2 (`MasterConjecture.wgh_mirror`, `[Lean: 4D chart]`).** *For every $\alpha,\beta,c\in\mathbb R$ with $\alpha>0$, $\beta<-\frac32\alpha$, and $c>0$, $\neg\,\mathrm{MC}(T_{\rm anom}(\alpha,\beta),\,A_{\rm small}(\alpha,\beta,c)\wedge A_{\rm gh})$.*

*Construction and proof summary (bound to `anec-wgh-mirror`, receipts #374 plain / #376 paranoid).* Put

$$
\begin{aligned}
m_{\rm mir}&:=-\frac{\beta}{\alpha}>\frac32, &
\gamma_{\rm mir}&:=-\frac{6m_{\rm mir}+17}{8}, &
\sigma_{\rm mir}&:=\frac{2m_{\rm mir}-3}{6400\,m_{\rm mir}}\in\left(0,\frac{1}{3200}\right), &
k_{\rm mir}&:=\alpha\sigma_{\rm mir}^2>0,\\
a_c(s,\xi)&:=\varepsilon h(s)\cos(\sigma_{\rm mir}\xi), &
b_s(s,\xi)&:=\varepsilon h(s)\sin(\sigma_{\rm mir}\xi), &
w_{\rm mir}(s,\xi)&:=a_c+\gamma_{\rm mir}(a_c^2+b_s^2)-\tfrac14(a_c^2-b_s^2).
\end{aligned}
\tag{10}
$$

Applying the constant metric homothety $g=k_{\rm mir}\,\phi_{\rm cosh}^*(e^{2w_{\rm mir}}\eta)$ maps $(\alpha,\beta)\mapsto(\hat\alpha,-m_{\rm mir}\hat\alpha)$ with $\hat\alpha=\alpha/k_{\rm mir}=\sigma_{\rm mir}^{-2}$ (so $\hat\alpha\sigma_{\rm mir}^2=1$), while preserving `IsSpacetime`, `ConfFlat`, `CauchyTime`, `NEC`, and the complete achronal null geodesic. To keep the transverse phase $\sigma_{\rm mir}\xi$ inside a small angular cone around $0$ throughout the pulse support $|s|\le 1$, modify (4)–(5) into a **two-sided cosh Cauchy lens** $V_{\rm cosh}$: replace $e^\xi$ by $\cosh\xi$ in $\rho_\pm(s,\xi):=\frac16 J(1-q_{\rm lens,\pm}(s)\cosh\xi)$. Since $(\sinh\xi)^2\le(\cosh\xi)^2$, the bound $(\partial_\xi\rho_\pm)^2\le 4\rho_\pm$ and the graph inequality $2\partial_s h_\pm+(\partial_\xi h_\pm)^2\le 0$ hold identically, opening $V_{\rm cosh}$ precisely where $q_{\rm lens}(s)\cosh\xi<1$. Setting $\kappa_{\rm lens}(s):=q_{\rm lens}(s)^2/(1-q_{\rm lens}(s)^2)$, the smooth diffeomorphism $\phi_{\rm cosh}:\mathbb R^4\to V_{\rm cosh}$ maps unrestricted $(\sigma_L,s,u_0,Y_L)$ via $\sinh\xi=\sinh u_0/\sqrt{1+\kappa_{\rm lens}(s)\sinh^2 u_0}$, $y=Y_L$, and $v=h_-+(h_+-h_-)\mathscr L(\sigma_L-s)$, inheriting `CauchyTime` and the complete achronal central axis $v=\xi=y=0$ (`ΓW`, parametrized with $d\lambda=e^{2w_{\rm mir}(s,0)}\,ds$ as in Lemma 2.1 Eq. (7) with $U=e^{-w_{\rm mir}}$, which is preserved verbatim under $g=k_{\rm mir}g_1$; rescaling to $d\lambda=k_{\rm mir}e^{2w_{\rm mir}}\,ds$ scales $\mathcal I$ by $k_{\rm mir}^{-1}$), with strictly negative affine integral

$$
\mathcal I = -2\int_{\mathbb R} e^{-2w_{\rm mir}(s,0)}\bigl(\partial_s w_{\rm mir}(s,0)\bigr)^2\,ds < 0
$$

(matching `along_ax` and `ΓW_anec` in `anec-wgh-mirror/src/Main.lean` lines 3856–3949; e.g., at $m_{\rm mir}=5/2, \varepsilon=0.05$, $\mathcal I\simeq -1.76251803\times 10^{-3}$ by midpoint quadrature, a clock illustration only, **not** a verified amplitude, NEC or DEC test at $0.05$).

Inside $V_{\rm cosh}$ over $|s|<1$, $q_{\rm lens}(s)=1/2$ enforces $\cosh\xi<2$, hence $\xi^2<(\log(2+\sqrt 3))^2<2<8$ and $\sin^2(\sigma_{\rm mir}\xi)\le 8\sigma_{\rm mir}^2$, which guarantees the angular cone bound

$$
400\,m_{\rm mir}\sin^2(\sigma_{\rm mir}\xi)\le (2m_{\rm mir}-3)\cos^2(\sigma_{\rm mir}\xi).
$$

Because $\hat\alpha\sigma_{\rm mir}^2=1$, the $O(\varepsilon)$ null contraction of $D=G-Q[\hat\alpha,-m_{\rm mir}\hat\alpha;e^{2w_{\rm mir}}\eta]$ cancels identically. Writing $F_h=\varepsilon h(s)$, $c_\theta=\cos(\sigma_{\rm mir}\xi)$, $s_\theta=\sin(\sigma_{\rm mir}\xi)$, the exact algebraic identity multiplies $F_h^2 D(n,n)$ into $K_L\,F_h^2 L_h(n^s)^2$ plus a quadratic form $K_r(\varepsilon h' n^s)^2+K_B(\varepsilon h' n^s)(F_h n^\xi)+K_C(F_h n^\xi)^2$. At leading $O(F_h^2)$ order inside the cone, the four polynomials satisfy

$$
K_{L,2}\le -\tfrac25(2m_{\rm mir}-3)<0,\qquad
K_{r,2}\ge \tfrac45(2m_{\rm mir}-3)>0,\qquad
K_{C,2}\ge 4\sigma_{\rm mir}^2>0,\qquad
4K_{r,2}K_{C,2}-K_{B,2}^2\ge 16\sigma_{\rm mir}^2(2m_{\rm mir}-3)>0,
$$

with $L_h<0$. Choosing $\varepsilon>0$ sufficiently small absorbs all $O(F_h^3)$ and exponential remainders (proving pointwise NEC everywhere on $V_{\rm cosh}$), enforces the axis-positivity guard $2\varepsilon(\frac14-\gamma_{\rm mir})<1$ (`e6` in `Main.lean`, ensuring $1+2(\gamma_{\rm mir}-\frac14)\varepsilon h(s)>0$ in `ΓW_anec`), and forces all zeroth-, first-, and second-order jets of $w_{\rm mir}$ below $\delta\le\min\{\frac12, c\sigma_{\rm mir}^2/144, c\sigma_{\rm mir}^2/(192 m_{\rm mir})\}$. Because $\gamma_{\rm mir}<0$ allows $w_{\rm mir}<0$, the zeroth-jet bound $|w_{\rm mir}|\le\delta\le\frac12$ is essential: it gives $e^{-2w_{\rm mir}}\le e<3$ and $e^{2w_{\rm mir}}\ge e^{-1}>1/3$, accounting for the factors $144=3\cdot 48$ and $192=3\cdot 64$ (compared with A02's $48$ and $64$) and yielding $|\alpha R|\le 144\hat\alpha\delta\le c$ and $|\beta\lambda_{\rm Ric}|\le 192 m_{\rm mir}\hat\alpha\delta\le c$ everywhere on $V_{\rm cosh}$. $\square$

**Scope limits and complete analytical energy-condition profile of A02c `[Analytical]`:**
- *Exact archive bindings:* `Challenge.lean` (`080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5`) and `src/Main.lean` (`b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b`), accepted exit 0 in receipts #374 (plain) and #376 (paranoid).
- *Euler sign outside (30) and NEC-only certificate:* Theorem 3.2 requires $\beta<-3\alpha/2<0$, which cannot arise from nonnegative unitary free-field counts (§7.1). The Lean root certifies **residual NEC only**—neither WEC, DEC, SEC, nor the boundary ray $\beta=-3\alpha/2$ is certified.
- *Complete analytical energy-condition profile on $V_{\rm cosh}$ (`Y / Y* / Y* / N*`) and ambient $\mathbb R^4$ failure (`N / N / N / N*`):* For any wave $g_1=e^{2w_{\rm mir}(s,\xi)}(-2\,ds\,dv+d\xi^2+dy^2)$, $\eta^{ss}=\eta^{vv}=0$ and $\partial_v w_{\rm mir}=\partial_y w_{\rm mir}=0$ imply that $R$, $R_{yy}$, $R_{\xi\xi}$, $R_{sv}$, $(M^2)^a{}_a$, $\operatorname{tr}(M^2)$, $\nabla_y\nabla_y R$, $\nabla_\xi\nabla_\xi R$, $\nabla_s\nabla_v R$, and $\Box_g R$ contain **zero $s$-derivatives of $w_{\rm mir}$ to all orders in $\varepsilon$**. Hence $H_\eta:=D_{yy}=-D_{sv}$ and $P_{\xi\xi}:=D_{\xi\xi}-H_\eta$ depend solely on $F_h=\varepsilon h(s)$ and $\sigma_{\rm mir}\xi$, free of $(\log h)'$ or $L_h$ blowup as $|s|\uparrow 1$. Direct exact $O(\varepsilon^2)$ 4D tensor evaluation gives (independently of $m_{\rm mir}>3/2$)
  $$
  H_\eta = -9\sigma_{\rm mir}^2 F_h^2\cos(2\sigma_{\rm mir}\xi)+O(F_h^3),\qquad
  P_{\xi\xi} = \sigma_{\rm mir}^2 F_h^2\bigl(9\cos(2\sigma_{\rm mir}\xi)-3\bigr)+O(F_h^3),
  $$
  with $D_{\xi\xi}=H_\eta+P_{\xi\xi}=-3\sigma_{\rm mir}^2 F_h^2+O(F_h^3)$ independent of $\xi$ at quadratic order (the scale $\sigma_{\rm mir}$ itself depends on $m_{\rm mir}$). Restrict now to **$|s|<1$ in $V_{\rm cosh}$**. Here $|\sigma_{\rm mir}\xi|<\sqrt8\,\sigma_{\rm mir}<10^{-3}$; at fixed coefficients the remainders divided by $F_h^2$ are uniformly $O(F_h)$ on the closed phase interval. Thus $P_{\xi\xi}>0$ for sufficiently small pulses. Only here complete the square on the $(ds,d\xi)$ block to obtain $D=H_\eta\,\eta+P_{\xi\xi}\,\omega_c\otimes\omega_c+\mu_{\rm null}\,ds\otimes ds$, where $\omega_c:=d\xi+(D_{s\xi}/P_{\xi\xi})\,ds$ ($\eta^{-1}(\omega_c,\omega_c)=1$, $\eta^{-1}(\omega_c,ds)=0$) and $\mu_{\rm null}:=D_{ss}-D_{s\xi}^2/P_{\xi\xi}$. On this interior $\cos(2\sigma_{\rm mir}\xi)>0.99$ gives $-H_\eta>|H_\eta+P_{\xi\xi}|$ with uniform slack after division by $\sigma_{\rm mir}^2F_h^2$. The other two pressure magnitudes equal $-H_\eta$, and the exact NEC gives $\mu_{\rm null}\ge0$: test $n^s=1$, $n^\xi=-D_{s\xi}/P_{\xi\xi}$, $n^v=(n^\xi)^2/2$, $n^y=0$ where $F_h>0$. At $|s|\ge1$, including the endpoints, all pulse jets vanish and $D=0$; no division or phase estimate is used. For example $s=2,v=-1/3$ is inside even at arbitrarily large $\xi$ since the graphs there are $-2/3,0$. Thus **$D$ analytically satisfies NEC, WEC, and DEC everywhere on $V_{\rm cosh}$ for sufficiently small $\varepsilon$**, whereas boosting a unit timelike vector orthogonal to $\omega_c$ toward $\partial_v$ drives the trace-reversed contraction to $e^{-2w_{\rm mir}}(H_\eta+\frac12 P_{\xi\xi})/k_{\rm mir}=(-6+O(1-\cos(2\sigma_{\rm mir}\xi))+O(F_h))F_h^2/\alpha<0$ in physical unit-vector normalization, so **SEC fails globally wherever $F_h>0$**. Conversely, on the natural ambient $\mathbb R^4$ continuation at $s=0$ and $\sigma_{\rm mir}\xi=\pi/2$ ($\cos(\sigma_{\rm mir}\xi)=0$), $H_\eta=+9\sigma_{\rm mir}^2 F_h^2+O(F_h^3)>0$, $P_{\xi\xi}=-12\sigma_{\rm mir}^2 F_h^2+O(F_h^3)<0$, and $D(\partial_s,\partial_s)=-(6m_{\rm mir}+15)F_h^2+O(F_h^3)<0$ (e.g., $-123/5, -27, -45$ times $F_h^2$ at $m_{\rm mir}=8/5, 2, 5$), so ambient $\mathbb R^4$ violates **all four** energy conditions (`N / N / N / N*`).
- *Extendibility, incomplete rays outside the sheet, and first- vs. second-derivative tests:* Just like A02, $\phi_{\rm cosh}$ embeds onto a proper open subset (not a proper map), each maximal null ray outside the sheet has at least one finite end (the noncentral example $v=y=0,\xi=1$ is complete) while the two-parameter family of complete lines fills a three-dimensional hypersurface ($v=0,\cosh\xi<2$), and the construction is **not slowly varying** at second order. Specifically, because $R[g]=\frac{6}{\alpha}\varepsilon h(s)\cos(\sigma_{\rm mir}\xi)+O(\varepsilon^2)$, $\partial_\xi^2\cos(\sigma_{\rm mir}\xi)=-\sigma_{\rm mir}^2\cos(\sigma_{\rm mir}\xi)$, and $k_{\rm mir}=\alpha\sigma_{\rm mir}^2$, on the support interior in $V_{\rm cosh}$ the phase stays near the crest. With $e_{\xi,\rm mir}=k_{\rm mir}^{-1/2}e^{-w_{\rm mir}}\partial_\xi$ and $R\ne0$, as $\varepsilon\downarrow0$:
  $$
  \frac{\alpha\,g^{-1}(dR,dR)}{R^2}\to\tan^2(\sigma_{\rm mir}\xi)<8\sigma_{\rm mir}^2<\frac{1}{1.28\times 10^6}\ll 1,\qquad
  \frac{\alpha\,\Box_g R}{R}\to -1,\qquad
  \frac{\alpha(\nabla^2 R)(e_{\xi,\rm mir},e_{\xi,\rm mir})}{R}\to -1.
  $$
  This is a pass only for the **contracted**, $\alpha$-scaled first derivative. With $B_*=m_{\rm mir}\alpha$ the limit becomes $m_{\rm mir}\tan^2(\sigma_{\rm mir}\xi)$, about $9.766$ at $m_{\rm mir}=10^8,\xi=1$, not uniformly small. At the crest the relative transverse Hessian in these units tends to $-m_{\rm mir}$. The amplitude test gives $f\ge1-c/3$, not derivative control. The expansion after factoring $F_h$ is uniform on the closed phase interval, with cosine bounded away from zero; thus the slack in $8\sigma_{\rm mir}^2$ persists for sufficiently small pulses. It does not bound all frame components: in both pulses the relative time derivative contains $(\log h)'$ and diverges approaching the support edge from inside. At fixed nonzero amplitude the interior limit $F_h\to0$ at that edge also gives the second-derivative obstruction. For a timelike sampling path near $s=1$ use $v=(s-1)/2$ at fixed allowed $\xi,y$; the strict gaps at the edge keep it in the lens. The sequence $v=0$ alone is null. The ambient mirror is smooth with bounded $w_{\rm mir}$, hence GH and null complete, therefore $C^2$-inextendible by §4.2; its sign failure persists. No physical state follows.

---

## 4. Residual-WEC and corner-sign non-Friedmann Cauchy charts (R20)

We next present three non-FRW Cauchy-chart counterexamples outside A02's and A02c's certified scopes: the negative-$\beta$ corner ($\alpha=0,\beta<0$, certified NEC), the positive-$\beta$ sector ($\alpha\ge 0,\beta>0, 15\alpha^2\le\beta^2+\alpha\beta$, certified WEC on the lens, analytical WEC even without the cut), and the spacelike-normal de Sitter throat ($\alpha<0,\beta\ge|\alpha|$, **certified WEC witness** with a spacelike normal and a complete full-slice $\mathbb R\times\mathrm{dS}_3$ extension).

**Theorem 4.1 (`corner_nec_gh`, `m2gh_ds_wave`, `m2gh_wedge`, `[Lean: 4D chart]`).** *Under `CauchyTime` (`A_gh`), `MC` fails in each of the following three non-Friedmann sectors:*
1. *(A07h.1, AdS corner wave): $\alpha=0$, $\beta<0$, residual NEC (`T_anom 0 β`).*
2. *(A07l, shifted-cosh wave): $\alpha\ge 0$, $\beta>0$, $15\alpha^2\le\beta^2+\alpha\beta$, both residual WEC and NEC (`T_anomW α β` and `T_anom α β`, via the same witness).*
3. *(A07i, de Sitter throat): $\alpha<0$, $\beta\ge -\alpha$, residual WEC (`T_anomW α β`, hence NEC).*

**Joint amplitude and derivative diagnostic across §4 `[Analytical]`.** Following R20 v7, §4.2, we separate amplitude control ($c\le 9/11$, bounding $|\alpha R|$ and $|\beta\lambda_{\rm Ric}|$) from fixed-frame Hessian control ($B_*|(\nabla^2 R)(e_i,e_j)|\le 10^{-2}|R|$ for every $i,j$ in the diagonal orthonormal frame of (18) or the $U$-scaled Cartesian frame of (11)/(13), requiring zero Hessian at zeros of $R$; this component test is neither boost-invariant nor equivalent to an invariant norm like $A|\Box_g R|/|R|$). All three charts below fail the joint test **by amplitude alone**, and all three also fail this fixed-frame relative Hessian test somewhere (though without implying a derivative-only no-go theorem).

### 4.1. The AdS corner wave: domain-dependent NEC and single-scalar obstruction (A07h.1)

For $\alpha=0$, $\beta<0$, reuse $V$ with a fixed reference length $d_{\rm ref}>0$. Throughout §4.1 write all lengths in that unit, including $L_{\rm AdS}=L_{\rm AdS,phys}/d_{\rm ref}$, and $\beta$ numerically in $d_{\rm ref}^2$ units. Thus $s,\xi$ are dimensionless arguments of $h,\theta$, the pulse half-width and transition width are one coordinate unit, and the metric in $d_{\rm ref}^2$ units is $g=U^{-2}\eta$ with

$$
L_{\rm AdS}=\sqrt{-2\beta},\qquad T_0(\xi)=\theta(\xi-\log 2),\qquad \xi_*=1+\log 2,\qquad
B_0(\xi)=1+L_{\rm AdS}^{-1}\int_\xi^{\xi_*}\bigl(1-T_0(\upsilon)\bigr)\,d\upsilon,\qquad U=h(s)+B_0(\xi)\ge 1.
\tag{11}
$$

Here $B_0'=-L_{\rm AdS}^{-1}(1-T_0)$, so on $\xi<\log 2$ we have $B_0'=-1/L_{\rm AdS}$ and $B_0''=0$ (exact Poincaré AdS background perturbed by the wave $h(s)$), while on $\xi\ge\xi_*$ we have $B_0\equiv 1$. By (3), $R=6UB_0''-12(B_0')^2$ and

$$
M=\bigl(UB_0''-3(B_0')^2\bigr)I+2U\bigl(B_0''\partial_\xi\otimes d\xi-h''\partial_v\otimes ds\bigr).
$$

Substituting into (2) at $\alpha=0$ (keeping the nilpotent block $-2Uh''\partial_v\otimes ds$, which annihilates $\partial_\xi\otimes d\xi$) gives for every null vector $n$,

$$
D(n,n)=-4\beta h''B_0''(n^s)^2+\frac{2+4\beta(B_0')^2}{U}\bigl[h''(n^s)^2+B_0''(n^\xi)^2\bigr].
\tag{12}
$$

Inside the lens $V$, either $\xi<\log 2$ (where $B_0''=0$ and $2+4\beta(B_0')^2=0$, giving $D=3g/(2L_{\rm AdS}^2)$ with **negative** observer density, hence NEC holds and WEC fails) or $|s|>1$ (where $h''=0$, $B_0''=T_0'/L_{\rm AdS}\ge 0$, and $2+4\beta(B_0')^2=2[1-(1-T_0)^2]\ge 0$, again giving $D(n,n)\ge 0$). Conservation holds on both regions ($p_\xi=D^\xi{}_\xi=3(B_0')^2+3\beta(B_0')^4$, $N_\xi=p_\xi-D^y{}_y=2UB_0''(1-L_{\rm AdS}^2(B_0')^2)$, $\partial_\xi p_\xi=3(B_0'/U)N_\xi$). Lemma 2.1 supplies `CauchyTime` and the complete achronal line $v=\xi=y=0$ with $\mathcal I=-2\int h'(s)^2\,ds<0$, proving Theorem 4.1(1). For the raw (7) clock the incoming observer $(U/d_{\rm ref})\partial_t$ measures $\mathcal E_o=d_{\rm ref}B_0(\xi)/2$ after restoring the physical metric. The raw offset-independent value therefore does not imply an offset-independent unit-energy integral.

**Scope, cuts, static-side derivative divergence, and single-scalar impossibility `[Analytical]`:**
- *Scales, invisible nilpotent block, and static-side Hessian divergence:* On the wave ($\xi<\log 2$), $f=1$, $F=0$, $R=-12/L_{\rm AdS}^2$, and every real mixed Ricci eigenvalue is $-3/L_{\rm AdS}^2$, so $|\beta\lambda_{\rm Ric}|=3/2>9/11$. In the orthonormal frame $e_0=U\partial_t$, the pulse contributes $W_0=2Uh''$ to $\mathrm{Ric}(e_0,e_0)$—unbounded as $\xi\to-\infty$ at $s=0$, with frame rate $e_0(e_0 W_0)/W_0=6U^2-2U/e$ (a frame-component rate, not a derivative of $R$). Independently, on the static side ($s>3/2$, inside $V$) approaching $\xi\uparrow\xi_*^-$ with $\delta_*=\xi_*-\xi\downarrow 0$, $1-T_0\sim e^{1-1/\delta_*}$ and $R\sim 6e^{1-1/\delta_*}/(L_{\rm AdS}\delta_*^2)$, so the unit transverse relative Hessian $(U^2 R''+UU_\xi R')/R\sim \delta_*^{-4}\to\infty$, defeating any finite relative-Hessian bound even though $R$ is constant on the wave itself.
- *Cut necessity and extensions:* Each lens chart is an isometric embedding onto a proper open subset (not a proper map) and has incomplete null geodesics outside the complete sheet. Even the full continuation is GH by conformal equivalence and preserves the complete achronal fixed-offset lines. The larger open domain $\{\xi<\log 2\}\cup\{|s|>1\}$ (unrestricted $v,y$) still preserves residual NEC by (12) but fails global hyperbolicity (the sequence $(s,v,\xi,y)=(0,0,\xi_j,0)$ with $\xi_j\uparrow\log 2$ lies in the causal diamond from $(-1/2,-1,0,0)$ to $(1/2,1,0,0)$ with no limit). Conversely, on the full conformal continuation $\mathbb R^4$, at $s=0$ and **every** $\xi>\log 2$, (12) yields $D(\partial_s,\partial_s)=h''(0)[2L_{\rm AdS}^2 B_0''+2(1-L_{\rm AdS}^2(B_0')^2)/U]<0$ (since $h''(0)=-2/e<0$ and $T_0>0$), so full continuation loses residual NEC immediately across $\xi=\log 2$. Moreover, at $\xi\to-\infty$, the flat null line $\xi=s, v=s/2, y=0$ reaches the Poincaré AdS horizon $Y_0=L_{\rm AdS}B_0\to\infty$ in finite affine parameter $\int U^{-2}ds$ (continuable locally into the AdS hyperboloid, without restoring global NEC or proving global achronality).
- *Residual SEC and coupling:* WEC failure already rules out DEC. In the static transition the density is $N_\xi-p_\xi$; just below $\xi_*$ one has $N_\xi>2p_\xi$ since $B_0''$ dominates $(B_0')^2$. Thus the SEC pressure-minus-density test fails. On the lens $F=1-L_{\rm AdS}^2(B_0')^2$ has minimum zero.
- *AdS-wave coordinates (Ayón-Beato–Hassaïne):* On the AdS side ($\xi<\log 2$), setting $Y_0=L_{\rm AdS}U=C_0(s)-\xi$ and $v=\tilde v-C_0'Y_0+\frac12\int(C_0')^2ds$ puts the metric into the exact 4D AdS-wave form $L_{\rm AdS}^2Y_0^{-2}(-2ds\,d\tilde v+dY_0^2+dy^2+2C_0''Y_0\,ds^2)$ of Ayón-Beato and Hassaïne [14, Eqs. (16)–(20)] with profile $-2C_0''Y_0$ (without their nonminimal scalar equations). Note that $\tilde v$ is a translated parameter along null generators ($\partial_{\tilde v}$ is null), **not** a null level function: $g^{-1}(d\tilde v,d\tilde v)=-2C_0''Y_0^3/L_{\rm AdS}^2$ is generally nonzero.
- *Single canonical scalar obstruction (R20v2P2.1):* No **single** smooth minimally coupled canonical scalar $\psi$ with smooth potential $\mathcal V(\psi)$ obeying its Klein–Gordon equation can realize the full residual $D$ on $V$. On a neighborhood crossing $\xi_*$ at $s>3/2$, null vectors tangent to constant $\xi$ span that three-plane and have zero residual contraction, forcing $\psi=\psi(\xi)$ locally; on $\xi\ge\xi_*$ the flat tail forces $\psi$ constant at a critical point of $\mathcal V$, and local uniqueness for the regular ODE $B_0^2\psi''-2B_0B_0'\psi'=\mathcal V'(\psi)$ then contradicts $N_\xi>0$ immediately to the left of $\xi_*$. (This excludes neither more general matter nor other metrics at $\alpha=0,\beta<0$.)

### 4.2. The shifted-cosh wave: full-domain WEC, $C^2$-inextendibility, and tuning-dependent counterterm split (A07l)

For $\alpha\ge 0$, $\beta>0$, and $15\alpha^2\le\beta^2+\alpha\beta$ (which contains the entire ray $\alpha=0,\beta>0$ and, for $\alpha>0$, the closed wedge $\beta/\alpha\ge(\sqrt{61}-1)/2\simeq 3.4051$), set

$$
\kappa_D^2=(4\alpha+2\beta)^{-1},\quad \kappa_D>0,\quad \chi=\xi+h(s),\quad \ell=d\chi,\quad
U=\kappa_D\cosh\chi,\quad Z_D=U^2,\quad b_D=\kappa_D^2,\quad t_D=\tanh\chi.
\tag{13}
$$

Here $\eta^{-1}(\ell,\ell)=1$ and $\eta^{-1}(\ell,ds)=\eta^{-1}(ds,ds)=0$. By (3),

$$
\mathrm{Ric}=(3b_D-2Z_D)g+2\ell\otimes\ell+2t_D h''\,ds\otimes ds,\qquad R=12b_D-6Z_D,
\tag{14}
$$

and $\Box R=-12b_D Z_D$. In (2), the raised $\ell\otimes\ell$ squares to $Z_D$ times itself and annihilates the nilpotent raised $ds\otimes ds$. The total coefficient of $ds\otimes ds$ in $D$ is $2t_D h''[1-(4\alpha+2\beta)b_D]=0$ identically by the choice of $\kappa_D^2$. Setting $\delta_D=\beta-3\alpha$ (strictly positive in the sector since $0<\beta\le 3\alpha$ gives $\beta^2+\alpha\beta\le 12\alpha^2<15\alpha^2$), the remaining tensor is

$$
D=N_D\,\ell\otimes\ell-\rho_D g,\qquad N_D=4\delta_D Z_D+12\alpha b_D>0,\qquad
\rho_D=\delta_D Z_D^2-6\alpha b_D Z_D+3(4\alpha+\beta)b_D^2,
\tag{15}
$$

which is conserved identically ($d\rho_D=Z_D\,dN_D-\frac12 N_D\,dZ_D$). Completing the square gives

$$
\delta_D\rho_D=(\delta_D Z_D-3\alpha b_D)^2+3b_D^2(\beta^2+\alpha\beta-15\alpha^2)\ge 0,
\tag{16}
$$

proving **residual WEC everywhere on all of $\mathbb R^4$**, even before restricting to the lens $V$. Because $U_s=\kappa_D\sinh(\xi+h)h'$ cannot vanish throughout an interval where $h$ varies, Lemma 2.1 on $V$ yields `CauchyTime` and $\mathcal I=-2\int U_s^2\,ds<0$, proving Theorem 4.1(2) for both `T_anomW` and `T_anom`.

**Scope, inextendibility, and tuning-dependent counterterm split `[Analytical]`:**
- *Scales, Schouten rank, and energy conditions:* The mixed Ricci eigenvalues are $3b_D$ (simple) and $3b_D-2Z_D$ (algebraic multiplicity 3). The triple value vanishes at $Z_D=3b_D/2$, attainable on a static tail. It is the **maximum** that satisfies $\max_{\lambda_{\rm Ric}}|\beta\lambda_{\rm Ric}|\ge3\beta b_D=3\beta/(4\alpha+2\beta)>9/11$ everywhere (equivalent to $5\beta>12\alpha$, implied by $\beta>3\alpha$), while the triple eigenvalue and $R$ tend to $-\infty$ at both transverse ends $|\xi|\to\infty$. Moreover, $(\nabla^2 R)(U\partial_\xi,U\partial_\xi)=Z_D(24b_D-36Z_D)$ gives relative ratio $2\beta b_D$ at $\chi=0$ and is nonzero at $R=0$ ($Z_D=2b_D$, where $\Box R=-24b_D^2\ne 0$), while $|\nabla R|/|R|\sim 2\sqrt{Z_D}$. Because $P_{\rm Sch}$ has rank-two deviation from a metric multiple whenever $t_D h''\ne 0$, no single global rank-one Schouten factor $F$ exists; instead $(D+\nabla^2 f)(n,n)=2F_\ell\ell(n)^2+2F_s t_D h''(n^s)^2$ with $F_\ell=f+2\beta(Z_D-b_D)$ and $F_s=2\alpha Z_D$. Here $\min f=\min F_\ell=1-2\alpha b_D$ and $\min F_s=2\alpha b_D$, continuing the coefficients through zero contractions. Both DEC and SEC fail inside $V$ ($p_\perp-\rho_D=Z_D N_D-2\rho_D$ equals $-(4\beta+6\alpha)b_D^2<0$ at $\chi=0$ and grows as $+2\delta_D Z_D^2>0$ as $\xi\to-\infty$).
- *Full conformal $\mathbb R^4$ domain: globally hyperbolic, $C^2$-inextendible, yet null incomplete:* Without restricting to $V$, $(\mathbb R^4,U^{-2}\eta)$ is already globally hyperbolic (Cauchy time $t$) and obeys WEC globally. Every flat null line with nonconstant $\xi$ reaches $|\xi|\to\infty$ in finite affine length with $R\to-\infty$, whereas all constant-$\xi$ lines remain complete since $U^{\pm1}$ are bounded on each. A **broken-null reachability** argument shows this full domain admits no isometric embedding **onto a proper open subset** of a connected 4D $C^2$ Lorentzian manifold: near any point, composing four short geodesic steps in independent frame-null directions gives a $C^1$ map whose differential is invertible at zero, so reachability classes are open; connectedness gives a finite broken-null chain from inside to outside. Its first exit supplies an interior null segment reaching a regular boundary point in finite affine parameter, contradicting $R\to-\infty$. In a null-complete domain even this finite exit is impossible by uniqueness, without any curvature argument.
- *Full line family and cuts* ([R20 v7, §§3.4–3.5](cauchy-chart-counterexamples.md#34-extensions-and-transverse-ends)). For either (11) or (13), varying $\xi$ costs finite affine length at least at the end where $\xi\to-\infty$. At constant $\xi$, besides the zero-contraction $\partial_v$ family, all full-domain null lines have $dy/ds=m_y$, $dv/ds=m_y^2/2$ with arbitrary intercepts. These are achronal and complete. The constant-$\xi$ lines and their clocks are preserved by the flat null rotation below. In particular $d\chi/ds=h'$ in (13), and all raw integrals below are unchanged by tilt in the clock (7). But $dt/ds=(1+m_y^2)/2$, so the incident energy is $\kappa_D\cosh(\xi)(1+m_y^2)/2$ in (13), $d_{\rm ref}B_0(\xi)(1+m_y^2)/2$ in (11). At fixed offset the unit-energy magnitude is the untilted one divided by $1+m_y^2$ and has no positive lower bound. The original lens excludes nonzero slopes.
  
  No globally hyperbolic open cut of **either fixed profile** retaining a complete changing-$s$ line can remove the static-side obstruction. Finite flat cuts cost finite affine length. Apply the flat null rotation $y'=y-y_0-m_y s$, $v'=v-v_0-m_y(y-y_0)+m_y^2s/2$ preserving $s,\xi,U$, to set $v'=y'=0$ on that line at $\xi=\xi_0$. Openness gives a segment $|v'|\le d_w$ at $s=0,y'=0,\xi=\xi_0$ with $d_w>0$. Follow the line from $-2a_w$ to zero, then the segment to $d_w$. The diamond argument of §3.2 includes the whole transverse interval $|\xi-\xi_0|\le\sqrt{a_wd_w}$ at $s=-a_w,v'=d_w/2,y'=0$; reversing gives the other tail. Hence the cut samples the transition of (11) and arbitrarily large $|\xi|$ in (13), not necessarily along that one line. This does not constrain changes of metric or specify a state on arbitrary cuts.
- *Wall-wave comparison (Chamblin–Gibbons) and inverse scalar:* Setting $v=V_w-h'\chi+\frac12\int(h')^2ds$, $dr_w=d\chi/U$, $e^{A_w}=1/U$ yields $g=dr_w^2+e^{2A_w}(-2ds\,dV_w+dy^2+2\chi h''\,ds^2)$, matching the brane-world wall-wave ansatz of Chamblin and Gibbons [18, Eqs. (2.1)–(2.4), (3.1)–(3.2)] (their second null coordinate is $2V_w$), except that their source-free wave operator evaluates to $-4Z_D t_D h''\ne 0$ here; it is the anomaly cancellation that solves (1). An inverse canonical scalar $d\psi/d\chi=\sqrt{N_D}$ reproduces (15) on all of $\mathbb R$; conservation gives its equation since its gradient never vanishes. As $|\chi|\to\infty$, $|\psi|\sim2\sqrt{\delta_D Z_D}$ and $\mathcal V=\rho_D-Z_DN_D/2\sim-\delta_D Z_D^2$. Thus for $\Phi_{\rm can}=\psi/\sqrt{8\pi G_{\rm N}}$,
  $$
  V_{\rm phys}=\frac{\mathcal V}{8\pi G_{\rm N}}\sim-\frac{\pi G_{\rm N}}{2\delta_D}\Phi_{\rm can}^4 .
  $$
  With the scalar counts below, the coefficients of $\Phi_{\rm can}^4$ are $-180\pi^2/n_0$ at $\alpha=0$ and $-720\pi^2/n_0$ at $\beta=4\alpha$. This is a reconstruction of $D$, not a stable matter model. Even the lens samples arbitrarily large $|\chi|$ on the static tails.
- *Scalar prescription, not a consequence of the trace.* For $n_0>0$ real conformal scalars, use the conditional transport in §7.1 on full Minkowski coordinates and its causally convex lens restriction. Then $a_q=\beta=n_0\ell_{\rm P}^2/(360\pi)$ and $Q_{\rm grav}=(\beta-\alpha)H^{(1)}/6$ is nonzero, with $\alpha_0=(1-\alpha/\beta)n_0/(17280\pi^2)$. Here and in (17) take the **$s$-changing** lines at fixed $\xi$, including all tilts above (in the lens $m_y=0,v=0,\xi<\log2$). Their affine derivative of $R$ has compact support. The reference observer for the raw length-squared clock (7) is $U\partial_t$ on the incoming tail. On the full domain $\partial_v$ gives zero for every tensor in the split. Integration by parts gives $\mathcal I[RG]=\int(36Z_D-24b_D)U_s^2ds>0$; using $(4\alpha+2\beta)b_D=1$ gives
  $$
  \mathcal I[\mathcal T]=\mathcal I[G]+\frac{\beta-\alpha}{3}\mathcal I[RG]
  =12\int_{\mathbb R}\big[(\beta-\alpha)(Z_D-b_D)-\alpha b_D\big]U_s^2\,ds .
  \tag{17}
  $$
  At **$\alpha=0$**, $\alpha_0=n_0/(17280\pi^2)$ and $U_s^2=(Z_D-b_D)h'^2$ gives strict positivity on each changing-$s$ line. Throughout the allowed sector subtracting $\mathcal I[D]=\int N_D Z_D h'^2ds$ gives the **field alone**
  $$
  \mathcal I[Q_q]=4\beta b_D^2\int(2z_h^2-2z_h-1)h'^2ds,\qquad z_h=\sinh^2\chi.
  $$
  This is negative at $\xi=0$ ($0\le z_h<1/2$) and positive at $\xi=-2$ ($z_h>9/4$). At **$\beta=4\alpha>0$**, $\alpha_0=n_0/(23040\pi^2)$ and the **sum** bracket is $\alpha b_D(3\sinh^2\chi-1)$, negative at $\xi=0$ and positive at $\xi=-1$ since $1/e<\frac12\log3<1-1/e$. These are offsets at one fixed tuning, not a change of metric along the comparison. In fact $f_{\rm shift}=2-\cosh^2\chi/2$ exceeds one throughout the first line and is at least $2-\cosh^2(1)/2>0.809$ on the second. Neither sign requires crossing a zero of this coefficient. It is nevertheless unbounded below on the domain. The three quantities $f,F,f_{\rm shift}$ are distinct coefficients, not interchangeable measurements of Newton's constant.

  For the same scalar assignment [R20 v7, §4.4, after (18)](cauchy-chart-counterexamples.md#44-state-transport-stress-and-the-finite-term) locates the transition: put $\vartheta=\alpha/(\beta-\alpha)$ and let $m_j(\xi)$ be the mean of $\sinh^{2j}(\xi+h)$ with weight $h'^2ds$. By (17) the sign is that of $m_2-\vartheta m_1$. The companion bounds $\min_\xi m_2/m_1$ strictly between $1/160$ and $7/200$ and proves a unique minimizing offset inside the lens aperture. Below threshold all such sums are positive, at equality one offset gives zero, and above threshold both signs occur. This threshold does not count roots above it or test the field alone. Indeed at $\beta=4\alpha>0$ and $15/16\le-\xi\le19/20$ one has $9/16<|\chi|\le19/20$, so $1/3<z_h<1.21$ by $\sinh(9/16)>1/\sqrt3$, $\sinh(19/20)<1.10$. Thus the field averages negatively while the sum averages positively and $f_{\rm shift}>0.895$ throughout.
  
  The scalar finite term fails NEC by its negative integral. At any point $n=\partial_s-h'\partial_\xi+(h'^2/2)\partial_v$ is null with $\ell(n)=0$. Thus $D(n,n)=0$ and $\mathcal T(n,n)=Q_q(n,n)=[2+8(\beta-\alpha)b_D]t_Dh''$. On each changing-$s$ line this is negative at the centre if $\xi+1/e>0$, otherwise just inside an edge where $\chi<0$ and $h''>0$. This is a direction **at** the event, not necessarily the tangent. Thus all three fail all four pointwise tests **for this scalar split**; $f_{\rm shift}$ is positive at $\chi=0$ but unbounded below. For unshifted $+12$ Maxwell, however, $a_q=\alpha>0$, $\beta/\alpha=31/6$, **$Q_{\rm grav}=0$ passes all four tests**, $f_{\rm shift}=1$, $Q_q=Q$, and $\mathcal T=G$ has negative average on changing-$s$ lines and zero on full $\partial_v$ lines. At $\chi=0$, $R\ell_{\rm P}^2=540\pi/(43n_1)$, not a bound on the ends. No Maxwell state or controlled semiclassical solution is established.

### 4.3. The spacelike-normal de Sitter throat: certified WEC and sharp DEC threshold (A07i)

For $\alpha<0$ and $r=\beta/|\alpha|\ge 1$, set $A=-\alpha>0$, $\mu=\sqrt{8/A}$, and

$$
g=dx^2+b(x)^2\bigl[-d\tau^2+e^{2\tau}(dy_P^2+dz_P^2)\bigr],\qquad
b(x)=\frac{3/2+\log\cosh(\mu x)}{\mu}.
\tag{18}
$$

Unlike A02—whose revised draft (§§7.1–7.2) already covers this wedge analytically with WEC and DEC on a pinched lens, while its Lean root `anec-wgh-full` certifies only NEC—this spacelike-normal throat supplies a **Lean-certified WEC witness** across $\beta\ge|\alpha|$ together with a global full-slice extension. Writing $K=b'/b$, $u_{\rm th}=b^{-2}$, $X_{\rm th}=K^2-u_{\rm th}$, $Y_{\rm th}=K'+u_{\rm th}$, the normal and slice mixed Ricci eigenvalues are $-3(X_{\rm th}+Y_{\rm th})$ and $-3X_{\rm th}-Y_{\rm th}$, with $R=-6(2X_{\rm th}+Y_{\rm th})$. Substituting into (2) gives $D=p\,dx^2-E(g-dx^2)$ with conservation $p'=-3K(p+E)$ and observer density $E$ (not $p$). Putting $w_{\rm th}=\log\cosh(\mu x)$, $Z_{\rm th}=3/2+w_{\rm th}$, $S_{\rm th}=e^{-2w_{\rm th}}=\operatorname{sech}^2(\mu x)$ gives $X_{\rm th}=-S_{\rm th}/b^2$, $Y_{\rm th}=(Z_{\rm th}+1)S_{\rm th}/b^2$, and normalized components $\widehat p=b^4 p/(AS_{\rm th})$, $\widehat E=b^4 E/(AS_{\rm th})$:

$$
\begin{aligned}
\widehat p&=3\bigl[\tfrac78 Z_{\rm th}^2-1+rS_{\rm th}+(1-S_{\rm th})(3Z_{\rm th}^2-2Z_{\rm th}-3)\bigr]>0,\\
\widehat E&=P_{\rm th}(w_{\rm th})+S_{\rm th}\bigl[B_{\rm th}(w_{\rm th})+(r-1)(4Z_{\rm th}+1)\bigr],\\
P_{\rm th}(w_{\rm th})&=\tfrac{31}{4}w_{\rm th}^3+27w_{\rm th}^2+\tfrac{331}{16}w_{\rm th}-\tfrac{121}{16},\qquad
B_{\rm th}(w_{\rm th})=-12w_{\rm th}^3-43w_{\rm th}^2-32w_{\rm th}+\tfrac{49}{4}.
\end{aligned}
\tag{19}
$$

To certify $\widehat E>0$ globally at $r=1$ without grid sampling: where $B_{\rm th}\ge 0$ we have $w_{\rm th}\le 7/25$ and $S_{\rm th}\ge(1-w_{\rm th})^2$, yielding the lower bound $75/16-573w_{\rm th}/16+241w_{\rm th}^2/4+43w_{\rm th}^3$ since $199/4-19w_{\rm th}-12w_{\rm th}^2\ge43$; replacing just the cubic power by its tangent at $w_0=6/25$ gives an upward quadratic with negative discriminant; where $B_{\rm th}<0$ we have $w_{\rm th}\ge 27/100$ and $S_{\rm th}\le(1+w_{\rm th}+w_{\rm th}^2/2)^{-2}$, and expanding $P_{\rm th}(1+w_{\rm th}+w_{\rm th}^2/2)^2+B_{\rm th}$ in powers of $w_{\rm th}-27/100$ produces all eight coefficients strictly positive. Since $\zeta(x)=\int_0^x b^{-1}dx$ maps $\mathbb R$ onto $\mathbb R$, the conformal map $(e^{-\tau}\cosh\zeta,e^{-\tau}\sinh\zeta,y_P,z_P)$ with $\Omega=be^\tau$ establishes conformal flatness, $|d\zeta|\le d\tau$ and $|dy_P|,|dz_P|\le e^{-\tau}d\tau$ prove `CauchyTime`, and the diagonal null line $\tau=\zeta, y_P=z_P=0$ ($d\lambda=b\,dx$) is complete and achronal with $\mathcal I=-2\int_{\mathbb R}(Y_{\rm th}/b)\,dx<0$, proving Theorem 4.1(3). The clock $b\,dx$ has units of length squared. At the neck $o=b(0)^{-1}\partial_\tau$ measures $\mathcal E_o=1/b(0)$; divide this clock by $b(0)$ and multiply $\mathcal I$ by $b(0)$ for unit reference energy.

*(Complementary open-FRW note: the remaining positive-$\beta$ WEC gap $\alpha<0, 0\le\beta<|\alpha|$ is covered separately by the horospheric open-FRW bounce G3 in [`anec-m2gh-wec-gap`](../proofs/anec-m2gh-wec-gap/Challenge.lean#L272), receipts 170/171, which is an FRW chart rather than a non-Friedmann throat.)*

**Sharp DEC threshold, scales, full-slice completion, algebraic shifted-tensor split, and external precedents `[Analytical]`:**
- *Strong curvature and negative effective coupling:* At the neck $w_{\rm th}=0$, $|\alpha R(0)|=32/3$, $|\beta R^x{}_x(0)|=16r$, $A|R''(0)/R(0)|=32/3$, $f_{\min}=-23/9$, and $F_{\min}=1-64(r+1/2)/9<0$; both $f$ and $F$ cross zero.
- *Sharp DEC threshold $r_*$ (R20v3M3):* Since $p>0$ and WEC holds, DEC holds everywhere iff $\widehat E-\widehat p\ge 0$ for all $w_{\rm th}\ge 0$. From (19), $\widehat E-\widehat p=4S_{\rm th}(1+w_{\rm th})[r-d_*(w_{\rm th})]$ with
  $$
  d_*(w_{\rm th})=1-\frac{e^{2w_{\rm th}}P_*+Q_*}{128(1+w_{\rm th})},\qquad
  P_*=248w_{\rm th}^3+492w_{\rm th}^2-262w_{\rm th}-407,\qquad Q_*=-384w_{\rm th}^3-1088w_{\rm th}^2-352w_{\rm th}+368.
  $$
  Differentiating gives $-128(1+w_{\rm th})^2 d_*'(w_{\rm th})=e^{2w_{\rm th}}(496w_{\rm th}^4+1976w_{\rm th}^3+1696w_{\rm th}^2-354w_{\rm th}-669)-(768w_{\rm th}^3+2240w_{\rm th}^2+2176w_{\rm th}+720)$, whose quotient by $w_{\rm th}^2$ is strictly increasing on $w_{\rm th}>0$, proving a unique positive maximizer $w_*$. Indeed the numerator on the right starts with coefficients $-1389,-3868,-2590,3000$ and for degree $j\ge4$ its coefficient times $j!/2^j$ is at least $424j(j-1)-177j-669>0$. Bounding $e^{2w_{\rm th}}$ by its degree-20 Taylor sum and that sum plus $(2w_{\rm th})^{21}/[21!(1-2w_{\rm th}/22)]$ at the following endpoints gives numerator signs $-,+$; enclosing the negative $P_*,Q_*$ by monotonicity on this bracket yields (20) [R20 v7, §4.1](cauchy-chart-counterexamples.md#41-global-signs-and-possible-matter). These rational tests locate $w_*\in(0.7294867957,0.7294867958)$ and prove **residual DEC holds everywhere iff $r\ge r_*$**, with
  $$
  8.450481829 < r_* < 8.450481834.
  \tag{20}
  $$
  (The neck alone only requires $r\ge 167/128\simeq 1.305$, so $r=2$ passes centrally and fails off-neck at $w_{\rm th}=1/2$.) SEC fails globally because $\widehat E$ grows cubically while $\widehat p$ grows quadratically. An inverse canonical scalar $\psi'=\sqrt{E+p}$, $\mathcal V=(E-p)/2$ exists on the open field range.
- *Planar incompleteness vs. full $\mathbb R\times\mathrm{dS}_3$ completion (and separation from R22):* On the certified planar chart (18), fixed-$x$ null rays of the planar slice have finite past affine length $\propto\int_{-\infty}^0 e^\tau d\tau$. Extending the fibre to full global $\mathrm{dS}_3$ ($\mathbb R\times\mathrm{dS}_3$, topology $\mathbb R^2\times S^2$) preserves all local signs, global hyperbolicity, and achronality of the crossing line ($T_{\rm dS}=\zeta$, $|d\zeta|<dT_{\rm dS}$), and achieves **all-geodesic completeness** (the reparametrized fibre geodesic has constant squared speed $C_H$, keeping $(dx/d\lambda_g)^2=\varepsilon_g-C_H/b^2$ bounded by $b\ge b(0)>0$), hence $C^2$-inextendibility by the broken-null argument of §4.2—at the cost of leaving a single $\mathbb R^4$ chart. **Crucially, the null-complete bag of §5 (R22) has a different neck ($|\alpha R|=803/75\ne 32/3$) and a different potential; R22 is NOT an extension proof for R20.**
- *Algebraic shifted-tensor profile, distinct from the conditional scalar transport in §7.1:* Evaluating the $r=0$ normalized null sum $N_0:=(\widehat p+\widehat E)\big|_{r=0}$ from (19) (the algebraic piece entering the shifted tensor $\mathcal T_{\rm th}:=D+Q_q=G-\frac{A+a_q}{6}H^{(1)}=(1+q_{\rm sh})(G-\frac{A}{6}H^{(1)})-q_{\rm sh}G$ with $q_{\rm sh}:=a_q/A\ge 0$), exact expansion from (19) and independent direct 4D metric-jet evaluation of (18) both yield
  $$
  32 e^{2w_{\rm th}}N_0=e^{2w_{\rm th}}\bigl(-77+1586w_{\rm th}+1236w_{\rm th}^2+248w_{\rm th}^3\bigr)
  +\bigl(96-1824w_{\rm th}-1664w_{\rm th}^2-384w_{\rm th}^3\bigr),
  $$
  confirming the linear coefficients $(1586w_{\rm th}, -1824w_{\rm th})$ rather than the erroneous $(1509w_{\rm th}, -1728w_{\rm th})$ reported in an earlier review draft. Its Taylor series begins $19-392w_{\rm th}+2590w_{\rm th}^2+\frac{16216}{3}w_{\rm th}^3+\cdots$, with negative quadratic discriminant ($-43176$) and strictly positive coefficients for every degree $j\ge 3$ (scaled by $j!/2^j$, at least $-77+1586j/2>0$ for $j\ge 4$), so $N_0>0$ globally on $w_{\rm th}\ge 0$. At the purely algebraic counterterm-split level (identical in status to R22's §5.2 split), since $N_0>0$ and $G(k,k)=-2Y_{\rm th}/b^2<0$ globally, $\mathcal T_{\rm th}$ satisfies **pointwise NEC (`Y*`) and strictly positive crossing average** $\int\mathcal T_{\rm th}(k,k)\,d\lambda>0$ for all $q_{\rm sh}\ge 0$; however, **pointwise WEC and DEC fail at the neck**, where exact evaluation gives normalized observer density $\widehat E_{\rm th,shift}(0)=-(37+28q_{\rm sh})/16<0$ for all $q_{\rm sh}\ge 0$, **pointwise SEC fails asymptotically**, where $\widehat p_{\rm th,shift}-\widehat E_{\rm th,shift}\sim -\frac{31+32q_{\rm sh}}{4}w_{\rm th}^3<0$ as $w_{\rm th}\to\infty$, and the shifted divisor remains strictly negative at the neck: $f_{\rm th,shift}(0)=1-\frac{32}{9}(1+q_{\rm sh})<0$ for all $q_{\rm sh}\ge 0$. This evaluates a polynomial at $r=0$ without changing the actual metric or asserting the theorem there. In the same normalization the null coefficients at the neck are $N_G=-45/32$, $N_0=19/32$, $N[Q_{\rm grav}]=-2(1+q_{\rm sh})$, $N[Q_q]=2q_{\rm sh}-10r$. In particular both separate terms fail all four tests for $0\le q_{\rm sh}\le r$. For the scalar prescription $q_{\rm sh}=r$ see the conditional candidate in §7.1. In this clock [R20 v7, §4.4, “Vacuum alone on the crossing”](cauchy-chart-counterexamples.md#44-state-transport-stress-and-the-finite-term) gives $\mathcal I[Q_q]\le-\beta\mu^4/8<0$ by using $H^{(3)}_{kk}=2X_{\rm th}G_{kk}$ and bounding the sign-changing weight at $Z_{\rm th}=2$. This assumes no independent slice-symmetric traceless contribution proportional to $b^{-4}$; conservation alone would allow it [13, (3.3)]. At $q_{\rm sh}=-1$ the sum is simply $G$, outside the positive conclusion.
- *External precedents:* Grisa and Pujolàs [13, Eqs. (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10)] studied the same de Sitter slicing and conservation law $p'+3K(p+E)=0$ in holographic domain walls; their horizon regularity eliminates an independent $b^{-4}$ stress, and their supersymmetric specialization sets the $\Box R$ coefficient to zero and omits the optional finite shift; our positive slice radius does not impose their horizon condition. Bachelot [15, §VII, Eqs. (VII.2)–(VII.7), opposite metric signature] analyzed the conformally flat Lorentzian Hawking wormhole on $\mathbb R^2\times S^2$ with $b_H(x)=\sqrt{x^2+a_H^2}$ and $R=0$, which also has a complete achronal crossing line of negative total contraction ($G(k,k)=-4a_H^2/b_H^6$), but in our conventions its algebraic tail gives $D(k,k)=(1+2\beta X_{\rm th})G(k,k)<0$ far out for every fixed $(\alpha,\beta)$; the exponential decay of $S_{\rm th}=e^{-2w_{\rm th}}$ in (18) is what enables residual WEC. Mehdizadeh, Ziaie, and Lobo [16, Eqs. (1)–(10)] study static spherical Morris–Thorne wormholes with areal radius rather than a de Sitter slice radius, setting classical stress to zero after their Eq. (8).

---

## 5. Single-chart global null completeness with residual WEC (R22)

Restoring completeness in §4.3 changed the topology to $\mathbb R^2\times S^2$. Here we instead cap one side of a *distinct* throat smoothly with a constant-curvature de Sitter cap and join the outgoing side smoothly to an **exactly flat** exterior, obtaining a single globally null-complete $\mathbb R^4$ chart with certified residual WEC across the entire wedge $\alpha<0, r=\beta/|\alpha|\ge 1$. (Again, this changes the potential even at the neck—$|\alpha R|=803/75$ vs. $32/3$—and is not an extension of §4.3.)

### 5.1. Capped-throat bag geometry, WEC certificate, and all-null completeness

**Theorem 5.1 (`MasterConjecture.wedge_bag_acomplete`, `[Lean: 4D chart]`).** *For every $\alpha<0$ and $\beta\ge -\alpha$, $\neg\,\mathrm{MC}(T_{\rm anomW}(\alpha,\beta),\,A_{\rm complete})$.*

*Proof sketch.* Set $A=-\alpha>0$, $r=\beta/A\ge 1$, and $L=\sqrt{A/8}$ (so in $L$-units the coefficients are $(-8,8r)$). In dimensionless Minkowski coordinates $X=(T,\mathbf x)$ with $\sigma=|\mathbf x|^2-T^2$, define the proper open subset $\mathcal U=\{\sigma>-1\}\subset\mathbb R^4$ and the diffeomorphism from unrestricted $(t_{\rm bag},\mathbf x)\in\mathbb R^4$ onto $\mathcal U$:

$$
T=\sqrt{1+|\mathbf x|^2}\tanh t_{\rm bag},\qquad g=L^2\exp\bigl(2W(\sigma)\bigr)\eta.
\tag{21}
$$

This is a conformal coordinate image, not an isometric inclusion into flat space or a proper map into $\mathbb R^4$. On $\sigma>0$, set $\zeta_{\rm b}=\frac12\log\sigma$, $Z=\exp(W+\zeta_{\rm b})$. Then $g/L^2=dx_{\rm b}^2+Z^2g_{\mathrm{dS}_3}$ with $dx_{\rm b}=Z\,d\zeta_{\rm b}$ and unit slice metric $-dT_{\rm b}^2+\cosh^2 T_{\rm b}\,d\Omega_2^2$. The neck slice curvature radius is $Lz_0$; its two-spheres have radius $Lz_0\cosh T_{\rm b}$. The simple spacelike mixed Ricci direction identifies the slice foliation in the layers. Its intrinsic radius is stationary only at the turn; there $(Lz_0)^2R=-2409/800$ rather than $b(0)^2R=-3$ in (18). Even a constant rescaling cannot identify the necks [R22 v5, §1](null-complete-bag.md#1-statement-and-distinction-from-the-cauchy-example). Set $z_0=3/2$, $z_c=43/2$, and

$$
S_{\rm bag}(z_{\rm r})=\exp\bigl(\tfrac{1}{20}-2(z_{\rm r}-z_0)\bigr)J(z_c-z_{\rm r}),\qquad
u_{e_{\rm cap}}(z_{\rm r})=S_{\rm bag}(z_{\rm r})+e_{\rm cap} z_{\rm r}^2\theta(z_{\rm r}-2).
\tag{22}
$$

Choose $\epsilon=\min(\epsilon_0,1/(8r))$ with an existential threshold $0<\epsilon_0\le 1/50000$ supplied by the compactness step below. On $-1<\sigma\le e^{2\zeta_1}$ (covering the light cone $\sigma=0$ smoothly with no excised origin), prescribe the exact constant-curvature de Sitter cap $\exp W=2/(\sqrt\epsilon(1+\sigma))$, i.e., $Z=\epsilon^{-1/2}\operatorname{sech}\zeta_{\rm b}$ for $\sigma>0$ (choose $\zeta_1>0$ sufficiently near zero that $Z(\zeta_1)>z_c$, possible since $\epsilon^{-1/2}\ge\sqrt{50000}$). Continue inward toward the throat using $e_{\rm cap}=\epsilon$, then outward past the throat using $e_{\rm cap}=0$, via the smooth ODE

$$
Z_{\zeta_{\rm b}}=Z V_{\rm r},\qquad V_{{\rm r},\zeta_{\rm b}}=-\tfrac12 Z u_{e_{\rm cap}}'(Z),\qquad V_{\rm r}^2+u_{e_{\rm cap}}(Z)=1.
\tag{23}
$$

Write $u=u_{e_{\rm cap}}$. Both potentials agree below $z_{\rm r}=2$, and $u<1$ on $(z_0,z_c)$ since above 2 the two terms are at most $e^{-1}$ and $z_c^2/50000$ respectively. At $z_0$ we have $u=1$, $u'=-801/400$, so the inverse square-root singularity in the travel time is integrable and the profile turns smoothly ($V_{{\rm r},\zeta_{\rm b}}>0$). On reaching $z_c=43/2$ outward at $\zeta_{\rm b}=\zeta_2$ it has $V_{\rm r}=1$ and $W=\log Z-\zeta_{\rm b}$ constant, producing an **exactly flat** exterior.

In $L$-units (with primes for $d/dz_{\rm r}$, and $Y_{\rm bag}=u-z_{\rm r}u'/2$), the normal and slice mixed Ricci entries are $m_x=\frac{3u'}{2z_{\rm r}}$ and $m_\parallel=\frac{2u}{z_{\rm r}^2}+\frac{u'}{2z_{\rm r}}$, with $\mathcal R=L^2R=m_x+3m_\parallel$ and mixed Hessian entries $h_x=(1-u)\mathcal R''-\frac12 u'\mathcal R'$, $h_\parallel=(1-u)\mathcal R'/z_{\rm r}$. Evaluating (2) in $L$-units gives $D=-E(g/L^2)+N\,dx_{\rm b}^2$ (with $E,p,N$ dimensionless numbers equal to $L^2$ times the physical components) and $\Phi_N=z_{\rm r}^4(d_x-d_\parallel)=z_{\rm r}^4 N$, $\Phi_E=-z_{\rm r}^4 d_\parallel=z_{\rm r}^4 E$. On the pure cap $L^2\mathrm{Ric}=3\epsilon g$ and $D=-3\epsilon(1-8r\epsilon)g/L^2$, obeying WEC since $8r\epsilon\le 1$.

*Sign verification on the layers ($z_{\rm r}\ge z_0$, separating the pure cap tail):* For a general potential $u$, the $r$-slopes of $\Phi_N,\Phi_E$ are $\partial_r\Phi_N=32uY_{\rm bag}$ and $\partial_r\Phi_E=8u(u-2z_{\rm r}u')$. Crucially, for the pure quadratic tail $u=e_{\rm cap}z_{\rm r}^2$ ($e_{\rm cap}>0$), one gets $\Phi_N[e_{\rm cap}z_{\rm r}^2]=0$ and $\Phi_E[e_{\rm cap}z_{\rm r}^2]=3e_{\rm cap}z_{\rm r}^4(1-8e_{\rm cap}r)\ge 0$ (since $8e_{\rm cap}r\le 1$), whose $r$-slope is $\partial_r\Phi_E[e_{\rm cap}z_{\rm r}^2]=-24e_{\rm cap}^2 z_{\rm r}^4<0$—negative even just inside the cutoff $z_{\rm r}<z_c$ by continuity whenever $e_{\rm cap}>0$. Consequently, the unsubtracted $r$-slope of $\Phi_E$ is **not** nonnegative everywhere on the incoming tail. Following [R22 v5, §3](null-complete-bag.md#3-tensor-reduction-and-uniform-signs), on the constant-step intervals **within $3/2\le z_{\rm r}<z_c$** outside $[2,3]$ (where $u=S_{\rm bag}+e_{\rm cap}z_{\rm r}^2$ with effective coefficient $e_{\rm cap}=0$ on both branches below 2 and on the outgoing branch above 3, $e_{\rm cap}=\epsilon$ only on the incoming branch above 3), one **first subtracts the nonnegative pure term** $\Phi[e_{\rm cap}z_{\rm r}^2]$ and divides by $S_{\rm bag}$, obtaining $(\Phi[S_{\rm bag}+e_{\rm cap}z_{\rm r}^2]-\Phi[e_{\rm cap}z_{\rm r}^2])/S_{\rm bag}=a_{\rm rem}+j_{\rm rem}S_{\rm bag}$ ($a_{\rm rem}$ affine in $e_{\rm cap}$, $j_{\rm rem}$ independent of $e_{\rm cap}$). Writing $w_{\rm r}=z_{\rm r}-z_0$, $b_{\rm c}=20-w_{\rm r}=z_c-z_{\rm r}$, $y_{\rm bag}=2w_{\rm r}+w_{\rm r}/(20b_{\rm c})$, and $l_{\rm r}=S_{\rm bag}'/S_{\rm bag}=-2-b_{\rm c}^{-2}<-2$, the $r$-slopes of the **subtracted** remainders are

$$
\partial_r\left(\frac{\Phi_N[S_{\rm bag}+e_{\rm cap}z_{\rm r}^2]}{S_{\rm bag}}\right)=16e_{\rm cap}z_{\rm r}^2(2-z_{\rm r}l_{\rm r})+16(2-z_{\rm r}l_{\rm r})S_{\rm bag}>0,
\qquad
\partial_r\left(\frac{\Phi_E[S_{\rm bag}+e_{\rm cap}z_{\rm r}^2]-\Phi_E[e_{\rm cap}z_{\rm r}^2]}{S_{\rm bag}}\right)=-16e_{\rm cap}z_{\rm r}^2(1+z_{\rm r}l_{\rm r})+8(1-2z_{\rm r}l_{\rm r})S_{\rm bag}>0,
$$

both strictly positive since $z_{\rm r}l_{\rm r}<-3$ on this half-open domain. At and beyond $z_c$ use the pure cap or flat tail directly: $S_{\rm bag}=0$, so neither its logarithmic derivative nor these quotients exist. Before the cutoff the subtracted remainder reduces to $r=1$, where exact Taylor bounds for $S_{\rm bag}=e^{-y_{\rm bag}}$ require **12 off-switch tests** (four below 2 and eight from 3, including both cap-coefficient endpoints) and **four switch-baseline tests** at $e_{\rm cap}=0$, in all 16 rational Bernstein polynomial certificates (degrees $d_{\rm B}\in\{9,11,13,15,17\}$ in Bernstein coordinate $t_{\rm B}\in[0,1]$, 1–9 bisected subintervals each). On the switch interval $[2,3]$, the $e_{\rm cap}=0,r=1$ certificate gives strict positivity $\Phi_N,\Phi_E\ge S_{\rm bag}>0$ together with $Y_{\rm bag}>0$ and $u-2z_{\rm r}u'>0$; restoring the smooth step $\theta(z_{\rm r}-2)$, all four strict inequalities persist at $r=1$ for all $e_{\rm cap}\in[0,\epsilon_0]$ by compactness and continuity through the third jet, and on $[2,3]$ the positive slopes $32uY_{\rm bag},8u(u-2z_{\rm r}u')$ then lift positivity to every $r\ge 1$.

For **all-null-geodesic completeness** (`A_complete`): any Minkowski null line $X=X_0+s_{\rm line}n$ through $X_0\in\mathcal U$ has $\sigma=\sigma_0+2a_* s_{\rm line}$ ($a_*=\eta(X_0,n)$), intersecting $\mathcal U$ in either the whole line ($a_*=0$) or a half-line ($a_*\ne 0$). Use the affine normalization $d\lambda=L\exp(2W)\,ds_{\rm line}$, dividing the clock from the full squared conformal factor by the constant $L$: at the cap pole $\sigma\to -1$, the affine cost diverges as $\int(1+\sigma)^{-2}d\sigma=\infty$; at $\sigma\to+\infty$, $W$ is constant so the exterior cost diverges; for $a_*=0$, $W$ is constant and the line is complete with **identically zero** null Ricci contraction and zero ANEC integral (so all-null completeness does not mean negativity for every null line). On a general crossing ($a_*\ne 0$), $G(n,n)=-2a_*^2 Y_{\rm bag}/\sigma^2$ on the layers and vanishes on the cap and flat exterior. Taking the normalized witness $X_0=(1/2,1/2,0,0)$ and $n=(-1,1,0,0)$ gives $a_*=\eta(X_0,n)=1$ and $\sigma=2s_{\rm line}$ ($s_{\rm line}>-1/2$; running toward decreasing $T$, with reversal preserving the integral), yielding the compactly supported, strictly negative crossing integral

$$
\int_{\mathbb R}G(k,k)\,d\lambda = -\frac{2|a_*|}{L}\int_{\zeta_1}^{\zeta_2}\frac{Y_{\rm bag}}{Z^2}\,d\zeta_{\rm b} < 0
\qquad (a_*\ne 0;\quad \text{zero for }a_*=0),
\tag{24}
$$

evaluated at $a_*=1$ for the certified witness (Lean's `geo_gB` absorbs $L$ into $W_{\rm Lean}=W+\log L$, so the formal clock is $L\,d\lambda$ and the integral is divided by $L$). Our (24) uses a **length** clock. For the reversed, future-directed witness the unit observer $o=e^{-W}\partial_T/L$ measures $\mathcal E_o=e^{-W}$ at the chosen reference event, e.g. $\sqrt\epsilon/2$ at $\sigma=0$. A cut there would discard a finite-affine segment endpoint, unlike the missing pole at $-1$. Since $dT=\sqrt{1+|\mathbf x|^2}\operatorname{sech}^2 t_{\rm bag}\,dt_{\rm bag}+\tanh t_{\rm bag}\,(\mathbf x\cdot d\mathbf x)/\sqrt{1+|\mathbf x|^2}$ has spatial gradient norm $<1$, $dt_{\rm bag}$ is timelike with the Minkowski time orientation, so future timelike curves satisfy $dT>|d\mathbf x|$ and cannot join two points of any null line, proving achronality and Theorem 5.1. $\square$

### 5.2. Analytical limits: strong curvature, off-neck DEC failure, and three distinct averages `[Analytical]`

All diagnostics below lie outside the Lean certificate `anec-wedge-bag`:

1. **Cauchy time, all-geodesic completeness, and $C^2/C^0$-inextendibility:** Because $T\pm\sqrt{1+|\mathbf x|^2}$ are strictly increasing along future causal curves in $\mathcal U$, the chart coordinate $t_{\rm bag}$ in (21) satisfies `CauchyTime` analytically (though `A_gh` is **not** a conjunct of `wedge_bag_acomplete`) and $\mathcal U$ is causally convex. Indeed $|d\mathbf x|\le dT$ forces $\tanh t_{\rm bag}\to1$ if $T\to+\infty$; otherwise the spatial coordinates converge, bounded time excludes the upper boundary and monotonicity excludes the lower. Reverse time at the other end. For any affine geodesic with $P_{\rm geo}=\exp(2W)\dot X$ and constant $h_g=\exp(2W)\eta(\dot X,\dot X)$, the geodesic equation gives $\dot P_{\rm geo}=2h_g W_\sigma X$, whence $C_*=\eta(P_{\rm geo},X)^2-h_g\sigma\exp(2W)$ is constant and $|\dot\sigma|=O(1+\sigma)$ near $\sigma=-1$ and $O(1+\sqrt\sigma)$ as $\sigma\to+\infty$; Grönwall's inequality on compact $\sigma$-intervals excludes finite-parameter escape, proving completeness for **all** geodesic types (hence $C^2$-inextendibility via convex normal neighborhoods, and $C^0$-inextendibility via Galloway, Ling, and Sbierski [20, Theorem 1]).
2. **Strong curvature, negative $f,F$, and diverging relative derivatives at the flat join:** At the neck $z_0=3/2$, $u'=-801/400$, $u''=(801/400)^2-1/4000$, $\mathcal R=-803/600$ ($|\alpha R|=803/75\simeq 10.71$), $m_x=-801/400$ ($|\beta R^x{}_x|=801r/50=16.02r$), $\mathcal R_{xx}=114956761/64000000$, and in the adapted orthonormal frame $e_x=L^{-1}\partial_{x_{\rm b}}$ (subscripts $x$ on bag entries refer to $x_{\rm b}$),
   $$
   A\left|\frac{(\nabla^2 R)(e_x,e_x)}{R}\right|=\frac{344870283}{32120000}\simeq 10.737,
   \qquad B_*\left|\frac{(\nabla^2 R)(e_x,e_x)}{R}\right|>10.7r
   \qquad(\text{variation length }\simeq 0.3052\sqrt A).
   $$
   To locate the minima, put $d_S=2+b_{\rm c}^{-2}$ below the cutoff. For $u=S_{\rm bag}$ the derivative of $f$ has the sign of $z_{\rm r}^2(d_S^2-2/b_{\rm c}^3)-z_{\rm r}d_S-4>0$: when $b_{\rm c}\ge1$, use $d_S\le3$, $d_S^2-2/b_{\rm c}^3\ge4$; otherwise $z_{\rm r}>20$ and $d_S^2-2/b_{\rm c}^3>d_S$. The step adds $32e_{\rm cap}\theta+8e_{\rm cap}z_{\rm r}\theta'\ge0$ to $f$. Also $(u/z_{\rm r}^2)'=-2Y_{\rm bag}/z_{\rm r}^3\le0$. Thus both $f=1+16u/z_{\rm r}^2+8u'/z_{\rm r}$ and $F=f-16ru/z_{\rm r}^2$ achieve strictly negative minima at the neck: $f_{\min}=-578/225\simeq -2.569$ and $F_{\min}=-578/225-64r/9$ (preventing any positive-divisor Jordan-frame continuation as in Lobo and Oliveira [26, Eqs. (19)–(20)]). Approaching the flat cutoff $z_{\rm r}\uparrow z_c$, $\mathcal R\sim -3S_{\rm bag}/(z_{\rm r}b_{\rm c}^2)$ so $|\mathcal R_{xx}/\mathcal R|\sim b_{\rm c}^{-4}\to\infty$ even before hitting a zero of $R$: no finite global relative-derivative tolerance holds.
   **Global amplitudes, not frame bounds** ([R22 v5, §5.4](null-complete-bag.md#54-coupling-and-simultaneous-scale-test)). On $u=S_{\rm bag}$, $\mathcal R$ increases from $-803/600$ to zero and $(d_SS_{\rm bag})'<0$ by the same derivative estimates. Thus $m_x$ increases from $-801/400$ to zero and $-801/1200\le m_\parallel\le8/9$. The step adds
   $\epsilon(12\theta+3z_{\rm r}\theta',\,3\theta+3z_{\rm r}\theta'/2,\,3\theta+z_{\rm r}\theta'/2)$
   to $(\mathcal R,m_x,m_\parallel)$ on the incoming side, bounded between zero and $(48,21,9)/50000$ by item 5, and absent at the neck. Including the pure regions, the two neck magnitudes $803/75,801r/50$ are therefore **attained global maxima** of the scalar and spectral tests. This makes the bag thresholds in §7.1 global for those two tests only.
3. **Energy conditions for $D$, off-neck DEC failure at $z_{\rm r}=9/4$ (R22M3 / A07i.4c), and scalar regularity (R22P4):** Given WEC and scaled principal pressures $(p,-E,-E)$, DEC requires $\Delta_D:=2\Phi_E-\Phi_N\ge 0$ and SEC requires $\Delta_D\le 0$. Near the outgoing cutoff $N/E\to 1$, so SEC fails globally. At the neck, $-\Delta_D=1284759747/128000000-(8015/250)(r-1)$, which fails DEC for $1\le r<5388439747/4103680000\simeq 1.3131$. More sharply, **off-neck at $z_{\rm r}=9/4$ on the outgoing branch ($e_{\rm cap}=0$), DEC fails across $1\le r\le 8$**: with $j_i=z_{\rm r}^i S_{\rm bag}^{(i)}/S_{\rm bag}$ at $b_{\rm c}=77/4$ and $y_{\rm bag}>3/2\Rightarrow S_{\rm bag}<1/T_3(3/2)=16/67$, outward rational bounds at $r=8$ give $\Delta_D/S_{\rm bag}<-54+225(16/67)<0$ with $\partial_r\Delta_D=-16S_{\rm bag}^2(1+j_1)>0$. A stronger **analytical comparison** is [R22 v5, §5.3, (14) and the quantified cap test](null-complete-bag.md#53-pointwise-conditions-and-the-residual). Its cleared-polynomial and outward interval tests on the actual step give WEC for every $0<\epsilon\le\min(1/50000,1/(8r))$. At $z_{\rm r}=89/40$ outgoing it encloses $\Delta_D$ between $-0.016839$ and $-0.016838$ at $r=8.43$; monotonicity excludes DEC through that ratio. It proves DEC for all these caps at $r\ge8.6$, and for $\epsilon\le10^{-6}$ at $r\ge8.5$. At $r=8.5$ the largest cap $1/50000$ fails (incoming $z_{\rm r}=11/5$). Other intermediate pairs are only partly classified here: neither universal cap dependence nor a sharp curve is asserted. These bounds do not identify the existential constant of the formal construction. The flat exterior precludes a positive global density floor.

   **Which scalar model is excluded?** For $D$ or, separately, $\mathcal T$ at $q_{\rm sh}\ge0$, denote the corresponding scaled entries by $E_\star,p_\star,N_\star=E_\star+p_\star$. In a finite minimally coupled canonical multiplet with positive Euclidean kinetic metric, slice-null saturation kills each tangential derivative by a sum of squares. In geometric field units with dimensionless potential $\mathcal V_{\rm b}=8\pi G_{\rm N}L^2 V_{\rm phys}$ this leaves
   $$
   |\partial_{x_{\rm b}}\phi_{\rm b}|^2=N_\star,\qquad
   \mathcal V_{\rm b}=N_\star/2-p_\star,\qquad
   \partial_{x_{\rm b}}^2\phi_{\rm b}+3(V_{\rm r}/Z)\partial_{x_{\rm b}}\phi_{\rm b}=\nabla_{\phi_{\rm b}}\mathcal V_{\rm b}.
   $$
   The flat exterior forces constant critical data. A **locally Lipschitz force**, in particular a smooth potential, gives uniqueness across the regular join, contradicting $N_\star>0$ just inside (item 5).

   Smooth profiles alone are not excluded. As in [R22 v5, §5.3, “Classical sources”](null-complete-bag.md#L473-L508), integrate $\partial_{x_{\rm b}}\phi_{\rm b}=\sqrt{N_\star}$ through the turn and define the potential on this increasing field image. Pressure conservation gives the equation there. Near either join put $v_c^2=1-e_{\rm cap}z_c^2$ and $c_\star=1$ for $D$, $1+q_{\rm sh}$ for $\mathcal T$. The leading pressure change from its constant value is $24c_\star v_c^2 S_{\rm bag}b_{\rm c}^{-4}/z_c^2$; $3N_\star=-z_{\rm r}p_\star'$ then gives $N_\star\sim8c_\star v_c^2 S_{\rm bag}b_{\rm c}^{-6}/z_c$. The factors remaining after extracting the exponential and poles are smooth and positive at the boundary, so $\sqrt{N_\star}$ extends smoothly by zero. At field distance $d_\phi$ from an endpoint, integration gives $d_\phi\sim2\sqrt{8c_\star/z_c}\sqrt{S_{\rm bag}}/b_{\rm c}$ and $|\mathcal V_{\rm b}'|\sim4v_c^2d_\phi\log^4(1/d_\phi)$. Thus extension by the respective constants gives a $C^1$ potential with continuous **non-Lipschitz** force and a smooth on-shell field. Reconstructing either tensor this way neither realizes the other nor supplies a quantum state or a stability result.
4. **Crossing moments.** The $+12$ field prescription of §7.1 gives $0\le q_{\rm sh}\le r$. We state each sign with its own range. With $\alpha=-A$ the general split of §1.1 reads
   $$
   \mathcal T:=D+Q_q=G-\frac{A+a_q}{6}H^{(1)}=(1+q_{\rm sh})\left(G-\frac{A}{6}H^{(1)}\right)-q_{\rm sh}G.
   $$
   Note that this is an exact algebraic identity for the specified counterterm split—it does **not** identify a realized physical matter source or quantum state, and does not alter Theorem 5.1. Because $R$ is constant on both the cap and flat exterior, $H^{(1)}_{kk}=2\,d^2R/d\lambda^2-2RG_{kk}$ integrates along any null line $X=X_0+s_{\rm line}n$ ($a_*=\eta(X_0,n)$) to
   $$
   \int_{\mathbb R}\mathcal T_{kk}\,d\lambda
   =\int_{\mathbb R}f_{\rm shift}\,G_{kk}\,d\lambda
   =\frac{2|a_*|}{L}\sum_{\text{in, out}}\bigl[(1+q_{\rm sh})B_{\rm bag}-M_{\rm bag}\bigr]
   \qquad (a_*\ne 0;\quad \text{zero for }a_*=0),
   \tag{25}
   $$
   where $f_{\rm shift}:=1+(A+a_q)R/3=1+(1+q_{\rm sh})(AR/3)$ (named separately from $f,F$), $v_{\rm r}=\sqrt{1-u}$, $d\mu=Y_{\rm bag}\,dz_{\rm r}/(z_{\rm r}^3 v_{\rm r})$, $M_{\rm bag}=\int_{z_0}^{z_c}d\mu$, and $B_{\rm bag}=\int_{z_0}^{z_c}(-AR/3)\,d\mu$.
   - *Tightened moment bounds and non-restored divisor (A07i.4e, R22v2P2):* Keeping the upper endpoint term $z_c^{-2}$ in $d\mu=d(v_{\rm r}/z_{\rm r}^2)+(v_{\rm r}^{-1}+v_{\rm r})dz_{\rm r}/z_{\rm r}^3$ and using the $29/60$ lower integral yields exact rational bounds per branch valid over all permitted $\epsilon\le 1/50000$:
     $$
     M_{\rm bag}\le U_M:=\frac{5566574}{7338681}\simeq 0.758525,\qquad
     B_{\rm bag}\ge\frac{524987060617}{619201209375}\simeq 0.847846,\qquad
     \frac{B_{\rm bag}}{M_{\rm bag}}\ge\frac{B_{\rm bag}}{U_M}>1.1177.
     $$
     Thus **(25) is strictly positive on every crossing line ($a_*\ne 0$) for every $q_{\rm sh}\ge 0$** (even at $q_{\rm sh}=0$), while vanishing identically on every constant-$\sigma$ line ($a_*=0$). Meanwhile, the shifted action-derivative factor $f_{\rm shift}$ has neck minimum $1-(803/225)(1+q_{\rm sh})<0$—strictly negative for all $q_{\rm sh}\ge 0$, **not** a restored positive divisor.
   - *Pointwise WEC, DEC, and SEC fail for $\mathcal T$ (A07i.4f):* At the neck ($z_0=3/2$, $u=1$, $u'=-801/400$, $u''=(801/400)^2-1/4000$), substituting into the mixed slice entry gives the exact scaled observer density of $\mathcal T$:
     $$
     L^2 z_0^4\,\mathcal E_{\rm shift}(z_0)=-\frac{2395148947+1818068947\,q_{\rm sh}}{128000000}<0\qquad(\forall\,q_{\rm sh}\ge 0).
     $$
     Hence **pointwise WEC and DEC fail for $\mathcal T$** despite its positive crossing average (and SEC fails on the cap where $H^{(1)}=0$ and $\mathcal T=G=-3\epsilon g/L^2$, while $Q_q$ itself violates NEC, WEC, DEC, and SEC at the neck for $0\le q_{\rm sh}\le r$). None of this affects the certified WEC result for $D$.
   - *Field term, not sum.* Put $C_{\rm bag}=16\int (u/z_{\rm r}^2)d\mu$ per branch. Since $H^{(3)}_{kk}=-2uG_{kk}/(L^2z_{\rm r}^2)$ on the layers,
     $$
     \mathcal I[Q_q]=\frac{2|a_*|}{L}\sum_{\rm in,out}(q_{\rm sh}B_{\rm bag}-rC_{\rm bag}),\quad
     \frac{C_{\rm bag}-B_{\rm bag}}8
       =\int_{z_0}^{z_c}\frac{(4u+z_{\rm r}u')Y_{\rm bag}}{z_{\rm r}^5v_{\rm r}}\,dz_{\rm r}.
     $$
     To check the second sign, set $d_S=2+b_{\rm c}^{-2}$. On $0<w_{\rm r}\le1/4$, $4u+z_{\rm r}u'>(12/25)S_{\rm bag}$, $Y_{\rm bag}\ge5S_{\rm bag}/2$, $v_{\rm r}\le3\sqrt{w_{\rm r}}/2$. Using $S_{\rm bag}^2(z_0/z_{\rm r})^5\ge1-(21/5+10/3)w_{\rm r}$ gives a contribution greater than $(12/25)(5/2)[1-(21/5+10/3)/12]/[(3/2)z_0^5]>0.039$. Up to $w_{\rm r}=9/20$ the rest is nonnegative. Beyond this, even on the step, $4u+z_{\rm r}u'\ge(4-z_{\rm r}d_S)S_{\rm bag}$ and $0\le Y_{\rm bag}\le(1+z_{\rm r}d_S/2)S_{\rm bag}$. The negative part of their product is at most $z_{\rm r}^2(d_SS_{\rm bag})^2/2$. Maximizing $b_{\rm c}^{-2}\exp(-1/b_{\rm c})$ gives $d_SS_{\rm bag}\le(11/4)e^{-2w_{\rm r}}$. With $v_{\rm r}>3/5$ and $\exp(9/5)>6$, the negative integral is bounded in magnitude by $(11/4)^2/[2(39/20)^3(3/5)\cdot24]<0.036$.

     Hence $C_{\rm bag}>B_{\rm bag}>M_{\rm bag}>0$ on each branch. On crossings the **field term is negative for $0\le q_{\rm sh}\le r$** (indeed for $q_{\rm sh}\le r$), the **sum is positive for $q_{\rm sh}\ge0$**, and **$G$ is negative**. The residual integral is positive by subtraction; $Q=G-D$ has negative integral. All vanish on $a_*=0$ lines, including entire lines in the flat exterior; no null genericity is inferred. For other ratios (25) has its zero at $q_{\rm sh}=\sum M_{\rm bag}/\sum B_{\rm bag}-1\in(-1,0)$; at $-1$ it recovers (24). Compare [3, §III, (37)–(42)]: a perturbative negative anomalous vacuum integral on a prescribed Gaussian deformation, not a uniform cap estimate with simultaneous residual WEC.

5. **Pointwise shifted NEC including the actual step.** The following is the analytical argument of [R22 v5, §5.3, (11)–(13)](null-complete-bag.md#53-pointwise-conditions-and-the-residual), not a new clause of `bag_kernel`. In units $L^2 z_{\rm r}^4$ let $\mathcal N_0$ denote the normal-minus-slice entry of $G-AH^{(1)}/6$. In (2) set the **polynomial** parameter $r$ to zero at fixed profile, and put $\chi_i=z_{\rm r}^i u^{(i)}$. One obtains
   $$
   \mathcal N_0=96u^2-72u\chi_1-8u\chi_2+8u\chi_3-(2z_{\rm r}^2+128)u
        +12\chi_1^2+4\chi_1\chi_2+(z_{\rm r}^2+56)\chi_1+8\chi_2-8\chi_3.
   $$
   A reproducible rational check is as follows. Only for $z_0\le z_{\rm r}<z_c$, with $u=S_{\rm bag}+e_{\rm cap}z_{\rm r}^2$, substitute the jet of $S_{\rm bag}$, namely its value times $(1,l_{\rm r},l_{\rm r}^2-2/b_{\rm c}^3,l_{\rm r}^3-6l_{\rm r}/b_{\rm c}^3-6/b_{\rm c}^4)$, before forming the $\chi_i$. The pure quadratic term contributes zero. Treat $S_{\rm bag}$ as a formal amplitude and collect $\mathcal N_0/S_{\rm bag}$, affine in that amplitude and affine in $e_{\rm cap}$. Test both endpoints of the following enclosures, writing $T_j(t)=\sum_{i=0}^j t^i/i!$:
   - $0\le w_{\rm r}\le1/2$, $e_{\rm cap}=0$: $T_3(-y_{\rm bag}),1/T_4(y_{\rm bag})$; clear with $b_{\rm c}^9,b_{\rm c}^{10}T_4(y_{\rm bag})$ respectively.
   - $1/2\le w_{\rm r}\le3/2$, $e_{\rm cap}=0$: $0,1/T_2(y_{\rm bag})$; **subtract $4z_{\rm r}^5$ before clearing** with $b_{\rm c}^6,b_{\rm c}^8T_2(y_{\rm bag})$.
   - $3/2\le w_{\rm r}<20$, $e_{\rm cap}=0,1/50000$: $0,1/16$, both cleared with $b_{\rm c}^6$.

   Close the last interval only after clearing. On each interval rescale to $t_{\rm B}\in[0,1]$ and expand in powers with coefficients $p_i^{\rm B}$ and actual degree $d_{\rm B}$. Require $\sum_{i\le j}p_i^{\rm B}\binom ji/\binom{d_{\rm B}}i>0$ for each $0\le j\le d_{\rm B}$, bisecting at midpoints as needed. In row order, lower then upper, the degrees are $(15,17),(11,15),(9,9),(11,11)$ and accepted interval counts $(2,2),(1,1),(7,7),(7,7)$, maximum depth six. This proves positivity off the switch and the baseline $\mathcal N_0[S_{\rm bag}]\ge4z_{\rm r}^5 S_{\rm bag}$ on $[2,3]$, **not yet the switched case**.

   For the step argument $t_s=z_{\rm r}-2$ reflect to $0<t_s\le1/2$. Write $g_s=\theta(1-\theta)$, $p_s=t_s^{-2}+(1-t_s)^{-2}$, $q_s=2t_s^{-3}$, $d_s=6[t_s^{-4}+(1-t_s)^{-4}]$. Differentiating the logistic expression bounds $|\theta'|,|\theta''|,|\theta'''|$ by
   $$
   g_s\big(p_s,\ \max(q_s,p_s^2),\ \max(d_s+p_s^3,3p_s q_s+p_s^3/2)\big).
   $$
   Up to $1/4$ use $g_s\le\exp(4/3-1/t_s)$ and $g_st_s^{-i}\le i^i/T_{12}(i-4/3)$ for $i=4,5,6$. On cells cut by $1/4,27/100,3/10,7/20,1/2$ use $p_s,q_s,d_s$ at the left and $g_s\le U_s^*/(1+U_s^*)^2$ with $U_s^*=T_{12}(1/t_s-1/(1-t_s))$ at the right. The resulting uniform bounds are $(4,32,850)$. On $[2,3]$, $1/22<S_{\rm bag}<3/8$; the step adds at most $e_{\rm cap}z_{\rm r}^5(1/8,5/4,81/4,952)$ in absolute jet entries $(u,\chi_1,\chi_2,\chi_3)$ by the product rule. Along the interpolating jet segment the entries are bounded by $(0.4,2,8,32)$ using $|l_{\rm r}|<2.01$, $b_{\rm c}\ge18.5$ and $z_{\rm r}^i e^{-2w_{\rm r}}\le2^i/\exp(1)$ for $i\le3$. The absolute partials of the displayed polynomial are then bounded by $(700,180,16,8)$, so the loss is at most $8252.5e_{\rm cap}z_{\rm r}^5\le(3301/20000)z_{\rm r}^5<(4/22)z_{\rm r}^5$, strictly below the baseline. The cap and exterior have zero null difference. Since $G_{kk}\le0$, the combination $(1+q_{\rm sh})(G-AH^{(1)}/6)-q_{\rm sh}G$ satisfies NEC everywhere for $q_{\rm sh}\ge0$. This resolves the old switch uncertainty analytically, not by sampling and without setting $\epsilon_0$ equal to its ceiling. The companion's separate signed-allocation test [R22 v5, §5.3, (15)](null-complete-bag.md#53-pointwise-conditions-and-the-residual) gives NEC iff $q_{\rm sh}\ge-\rho_*/(1+\rho_*)$, where $0.106<\rho_*<0.107$ is the minimum of $\mathcal N_0/(2z_{\rm r}^2Y_{\rm bag})$ **where $Y_{\rm bag}>0$**. At $q_{\rm sh}=-1/10$ this fails despite a positive crossing integral by (25). **No real allocation gives WEC or DEC of the sum**: NEC requires $q_{\rm sh}>-1/10$, but the affine density in item 4 is already negative at $-1/10$ and decreases thereafter. SEC always fails on the cap. These are not tests of residual DEC or existence of a state.

---

## 6. Completeness-induced rigidity on 1D profiles and the open small-and-slow problem (A08e)

Sections 3–5 show that small curvature amplitude is achievable on extendible pinched lenses (A02, A02c), whereas global null completeness on a single chart is achievable at strong curvature (R22). What happens when small curvature amplitude is combined with **completeness along a full real line**? Outside FRW symmetry, a sufficient 1D rigidity test arises from the Lorentz-invariant conformal ansatz $g=\Psi_{\rm L}(q_{\rm L})^{-2}\eta$, $q_{\rm L}=\eta(\mathbf X_{\rm L},\mathbf X_{\rm L})$. Compare [21, §2, (1)–(3)]: opposite signature, argument $-q_{\rm L}$, conformal multiplier corresponding to $\Psi_{\rm L}^{-2}$, and scalar matter rather than the residual inequality (28). Bold $\mathbf X_{\rm L}$ denotes position, not the scalar jet combination $X_L$ below.

### 6.1. Lorentz-invariant fourth-order jet rigidity

Let $\alpha,\beta,c\in\mathbb R$ and $Q_{\rm jet},p_0,p_1,p_2,p_3,p_4:\mathbb R\to\mathbb R$, with dots denoting $d/d\ell_{\rm jet}$. Define

$$
\begin{aligned}
m_L&=p_0 p_1-Q_{\rm jet}p_1^2, & X_L&=Q_{\rm jet}p_0 p_2, & R_L&=48m_L+24X_L,\\
u_L&=12m_L+4X_L, & v_L&=12m_L+12X_L,\\
N_L&=8\alpha Q_{\rm jet}p_0^3 p_4+32\alpha p_0^3 p_3+p_0\bigl[2+16(\alpha-\beta)m_L-40\alpha X_L\bigr]p_2.
\end{aligned}
\tag{26}
$$

**Proposition 6.1 (`LorentzClass.lorentz_class_rigid`, `[Lean: 1D jet]`).** *Suppose $c\le 3/11$ and everywhere on $\mathbb R$:*

$$
p_0>0,\qquad \dot Q_{\rm jet}=p_0^2,\qquad \dot p_j=p_0^2 p_{j+1}\quad(0\le j\le 3),
\tag{27}
$$

$$
|\alpha|\,|R_L|\le c,\qquad |\beta|\,|u_L|\le c,\qquad |\beta|\,|v_L|\le c,\qquad N_L\ge 0.
\tag{28}
$$

*Then $p_1(\ell_{\rm jet})=p_2(\ell_{\rm jet})=0$ for all $\ell_{\rm jet}$.* It follows that $p_0$ is constant and $Q_{\rm jet}=p_0^2\ell_{\rm jet}+Q_0$ is onto. The **second certified conjunct**, for $\alpha,\beta\in\mathbb R$ and $c\ge0$, substitutes $Q_{\rm jet}=\mathrm{id},\ p_0=1,\ p_1=\cdots=p_4=0$ and checks **exactly three things**: $\dot Q_{\rm jet}=1^2$, $|\alpha|\,|R_L|\le c$, and $N_L\ge0$. Separately, $1>0$, the other four derivative laws hold and $u_L=v_L=0$. Thus this witnesses all premises for $0\le c\le3/11$. No continuity of $p_4$ is assumed.

*Proof.* Set $f=1-\alpha R_L/3$, $\theta_L=-p_0 p_1$, $\kappa_L=2p_0^3 p_2$, and $T_L=p_0^2 N_L\ge 0$. Differentiating via $D_{\rm jet}=p_0^{-2}d/d\ell_{\rm jet}$ gives $\dot\theta_L=-\theta_L^2-\kappa_L/2$ and $\ddot f=(f-8\beta m_L)\kappa_L-T_L$. Unlike flat FRW (A08a), the uncontrolled remainder $-8\beta m_L\kappa_L$ cannot be absorbed by a pure cubic in $\theta_L$; instead, the $Q_{\rm jet}$-dependent product identity

$$
(\theta_L B_L)^{\displaystyle\cdot}=-2m_L\kappa_L-A_L\theta_L^2,\qquad B_L:=2m_L,\quad A_L:=2(m_L-X_L),
\tag{29}
$$

cancels $-8\beta m_L\kappa_L$ completely in $W_L:=\dot f+2f\theta_L-4\beta\theta_L B_L$, leaving $\dot W_L=-T_L-2f\theta_L^2+2\theta_L\dot f+4\beta A_L\theta_L^2$. From $8X_L=v_L-u_L$ and $24m_L=3u_L-v_L$, (28) gives $|\beta X_L|\le c/4$, $|\beta m_L|\le c/6$, $|\beta(m_L-X_L)|\le 5c/12$, and hence $f\ge 1-c/3\ge 10/11$, $|4\beta B_L|\le 4c/3\le f$, and $|4\beta A_L|\le 10c/3\le f$ whenever $c\le3/11$ by these sufficient estimates. Writing $s_f=\dot f/f$, $e_L=4\beta B_L/f$, $h_L=4\beta A_L/f$, and $Z_L=W_L/f=s_f+(2-e_L)\theta_L$ yields

$$
\dot Z_L\le -T_L/f-\tfrac12\bigl(s_f^2+\theta_L^2\bigr)\le -\tfrac{1}{20}Z_L^2,
$$

using the compensated focusing helpers `riccati_weight` and `comp_kernel` with weight one and kernel parameter $4m_L$. [Plane proof lines 11–181](../proofs/anec-small-plane/src/Main.lean#L11-L181) recur verbatim at [Lorentz lines 22–192](../proofs/anec-small-lorentz/src/Main.lean#L22-L192); this is copied code, not an import of a plane or FRW chart theorem. A negative $Z_L$ forces finite-time blowup to the right and a positive one to the left by differentiating $1/Z_L$. Hence $Z_L=0$ identically and $\theta_L=s_f=T_L=\kappa_L=0$. $\square$

**Analytical improvement, not in the receipts.** The [v6 jet companion, §2](lorentz-jet-rigidity.md#analytical-extension-through-one-half) proves the same implication through $c=1/2$. To see the distinction, put $Y_J=W_L f^{-5/3}$, $y_J=\beta u_L/f$, $z_J=\beta v_L/f$. Now $5/6\le f\le7/6$, $|y_J|,|z_J|\le3/5$, $e_L=y_J-z_J/3$, $h_L=2y_J-4z_J/3$, and
$$
-f^{2/3}\dot Y_J=T_L/f+\mathcal P_J,\qquad
\mathcal P_J=\tfrac53s_f^2+\tfrac{4-5e_L}{3}s_f\theta_L+(2-h_L)\theta_L^2 .
$$
The matrix is affine in the square coordinates; in corner order $(++,+-,-+,--)$ its determinants are $23/9,0,44/9,3$. Away from $(3/5,-3/5)$ it is positive definite. On a compact subsquare avoiding the corner this gives $\dot Y_J\le-\delta_J Y_J^2$ for some $\delta_J>0$, covering strict inequality and also $\alpha\beta=0$.

At equality with $\alpha\beta\ne0$, $m_L,X_L$ are bounded. Put $\lambda_J=Q_{\rm jet}/p_0^2$; then $\dot\lambda_J^2=1-4\lambda_Jm_L$. In a sufficiently narrow strip about zero $|\dot\lambda_J|\ge1/2$; each visit crosses zero and there is at most one since $\dot Q_{\rm jet}>0$. Thus $a_J=1/\lambda_J$ is bounded on both distant tails and
$$
\theta_L^2=-a_J(m_L+\theta_L),\quad
\dot\theta_L=-\theta_L^2-a_JX_L,\quad \dot m_L=(a_J+2\theta_L)X_L .
$$
If $Y_J$ ever differs from zero, take the tail where monotonicity keeps it away from zero. Its limit is finite: otherwise bounded $\theta_L$ would force $s_f$ eventually of fixed sign with magnitude above one, contradicting bounded $\log f$. Hence $f,m_L,\theta_L$ are Lipschitz there, as is $X_L=(1-f-16\alpha m_L)/(8\alpha)$. The formula for $Y_J$ now gives uniform continuity of $s_f$ and $\mathcal P_J$. Comparing $Y_J$ with a primitive of $(7/6)^{-2/3}\mathcal P_J$ by the mean value theorem proves integrability of the nonnegative form on that tail, hence convergence to zero; no integration of $p_4$ is needed. Every cluster point must be the degenerate corner, with $s_f=0$, $f=5/6$, $\theta_L\to t_*\ne0$, $\beta m_L\to1/12$, $\beta X_L\to-1/8$. The first tail identity forces $a_J$ to converge (its denominator cannot tend to zero). The other derivatives thus have limits, necessarily zero. They give $a_J\to-2t_*$ and $X_L\to t_*/2$, whence $m_L\to-t_*/2$, contradicting $\beta(m_L+X_L)\to-1/24$. So $Y_J=0$; even at the corner $\mathcal P_J=0$ forces $s_f=0$ and then $\theta_L=0$. This is a sufficient range, **not a sharp threshold**. **Stronger comparison.** [R17 v6, §2, (7c)–(7e)](lorentz-jet-rigidity.md#a-second-correction-through-1526) reaches $c=15/26$ under the same two-ended transport and sign assumptions, without assuming $Q_{\rm jet}$ onto or a bound on $p_0$. Its additional coefficient-weighted slope estimates are $|\beta\theta_L|\le0.371c$, $|\beta(-\theta_L+m_L/2)|\le0.446c$. It replaces $W_L$ by $W_L-3\beta(Q_{\rm jet}\theta_L/p_0^2)\theta_L^2$ and the weight by $f^{-12/5}$; no division by $Q_{\rm jet}$ is allowed at zero. Now $f\ge21/26$, $B_c=c/(1-c/3)\le5/7$, and $t_J=\beta\theta_L/f$ obeys $|t_J|\le0.371B_c$, $|t_J-(3y_J-z_J)/48|\le0.446B_c$ in the square $|y_J|,|z_J|\le B_c$. The corrected quadratic form has pivot $12/5$ and minimum vertex determinant $29279/12250000$ over the twelve lifts at $B_c=5/7$; it is the **matrix** that is affine. See that proof for the slope bounds and reciprocal argument. This is a separate analytical result, not a larger constant in Proposition 6.1 or a general spacetime bound.

**What integrability adds `[Analytical]`.** Assume (27)–(28), still with the **prescribed** $N_L$ in (26), but now $c\le3/4$ and $\kappa_L\in L^1(d\ell_{\rm jet})$. Then $p_1=p_2=0$. Here is a two-ended proof adapted from [A08e.34–36](../../logs/20261230T050002Z.md#a-one-sided-test-for-the-total-integral), separate from R17 v6 and the receipts. We do not need the later selected-end or $94/125$ refinements. For $\beta=0$ the original $Z_L$ comparison works with $e_L=h_L=0$ and $f\ge3/4$. Otherwise write $q_J=Q_{\rm jet}$ on its open image, $H_J=p_0^2$, $U_J=-\theta_L$, $\Phi_J=-H_J W_L$, with $D_{\rm jet}=d/dq_J$. Then
$$
D_{\rm jet}H_J=2U_J,\qquad q_J U_J^2=H_J(U_J-m_L),\qquad
D_{\rm jet}(U_J/q_J)=(X_L-m_L)/q_J^2\quad(q_J\ne0).
$$
On either sign interval $U_J/q_J$ has a finite limit at its outer end by the last identity. At infinity a nonzero limit would also be the limit of $H_J/q_J^2$, contradicting positivity or divergence of $\int dq_J/H_J$. At a finite outer end bounded slope and affine divergence force $H_J\to0$, hence $U_J\to0$ by the middle identity. Integration back gives $|\beta U_J|\le5c/12$, also at zero by $U_J=m_L$. Since $\kappa_L=2\dot U_J-2U_J^2$, integrability now implies $U_J\in L^2$ on both affine tails. At an infinite argument end $H_J/|q_J|$ is bounded by the slope bound, so $\dot U_J=U_J^2+(H_J/q_J)X_L$ is bounded there. Uniform continuity and square integrability give $U_J\to0$ there as well.

Differentiation with (29) gives
$$
D_{\rm jet}\Phi_J=T_L+[6-2\alpha R_L-\beta(4u_L-2v_L)]U_J^2
\ge T_L+(6-8c)U_J^2 .
$$
A nonzero flux would give $\Phi_J\ge a_0>0$ on a future tail, after reflection if necessary: replace $Q_{\rm jet}(\ell)$ by $-Q_{\rm jet}(-\ell)$, $p_j(\ell)$ by $(-1)^jp_j(-\ell)$ and negate both coefficients, preserving (27)–(28) and reversing the flux. A finite upper argument end forces $H_J\to0$ as before, so $\dot f=(2f-8\beta m_L)U_J-\Phi_J/H_J$ contradicts bounded $f$. Thus $q_J\to+\infty$.

Set $d_J=8/3$, $W_d=W_L-d_J\beta(q_J\theta_L/H_J)\theta_L^2$, $Y_d=W_d/f$, $M_d=\beta m_L/f$, $V_d=\beta U_J/f$. Differentiating (or [R17 §2, (7d)](lorentz-jet-rigidity.md#a-second-correction-through-1526) with this coefficient and weight exponent one) gives
$$
-\dot Y_d=T_L/f+s_f^2-e_d s_f\theta_L+(2-h_d)\theta_L^2,\qquad
e_d=8(2M_d+V_d)/3,\quad h_d=16(M_d+V_d)/3.
$$
Since $|M_d|\le1/6$ and $V_d\to0$, both coefficient magnitudes are eventually below one. The form dominates $(s_f^2+\theta_L^2)/2$, and $Y_d=s_f+(2-e_d)\theta_L$; reciprocal comparison on this future tail forces $Y_d\ge0$. Hence $0<a_0\le\Phi_J\le d_J\beta q_J U_J^3$. For negative $\beta$ this makes $D_{\rm jet}H_J$ negative with magnitude at least $2(a_0/(d_J|\beta|q_J))^{1/3}$, impossible. For positive $\beta$ the reversed bound forces $H_J\to\infty$ but $s_f\ge(2-e_d)U_J\ge U_J=(\log H_J)^{\displaystyle\cdot}/2$, again impossible.

Thus $\Phi_J=0$. At $c<3/4$ this forces $U_J=0$ directly. At equality any interval with $U_J\ne0$ would require $\alpha R_L=\beta u_L=-\beta v_L=3/4$, hence constant $m_L,X_L$ with $X_L\ne0$. But $D_{\rm jet}m_L=(p_0-2q_Jp_1)p_2=0$ then gives $p_1=p_0/(2q_J)$ away from zero, whence $v_L=0$, a contradiction. This proves the assertion, **not** sharpness under integrability. An independent conserved traceless addition changes the residual inequality; for example on the products below the radial-first mixed tensor proportional to $\operatorname{diag}(3,-1,-1,-1)$ is parallel and traceless. Conservation alone cannot remove that freedom or select a state.

**Local metric bridge and tests `[Analytical]`.** Require **one single-valued** smooth positive profile $\Psi_{\rm L}(q_{\rm L})$ on the arguments sampled by the domain, not independent profiles on different sheets. With $x_a^{\rm L}=\eta_{ab}\mathbf X_{\rm L}^b$, (3) gives $\mathrm{Ric}_{ab}=u_Lg_{ab}+8(\Psi_{\rm L}''/\Psi_{\rm L})x_a^{\rm L}x_b^{\rm L}$, characteristic polynomial $(z-u_L)^3(z-v_L)$. Using $\partial_a q_{\rm L}=2x_a^{\rm L}$, $\partial_a\partial_b q_{\rm L}=2\eta_{ab}$ in (2) gives $D(n,n)=b_{\rm ch}^2N_L/\Psi_{\rm L}^2$ for $b_{\rm ch}=2\eta(\mathbf X_{\rm L},n)$. On one unbroken straight null chord $\mathbf X_{\rm L}=\mathbf X_{\rm L,0}+\sigma_{\rm ch}n$ with $b_{\rm ch}\ne0$, rescale $n$ to make $b_{\rm ch}=1$, reversing orientation if needed. Then $q_{\rm L}=q_0+\sigma_{\rm ch}$, $p_j=\Psi_{\rm L}^{(j)}(q_{\rm L})$, $d\ell_{\rm jet}=d\sigma_{\rm ch}/\Psi_{\rm L}^2$, $G_{kk}=\kappa_L$ and $D_{kk}=T_L$. With dimensional positions and dimensionless profile, $\sigma_{\rm ch},\ell_{\rm jet}$ have units of length squared, $p_j$ of length to power $-2j$, and $\kappa_L,N_L,T_L$ of inverse length to the fourth. These are not unit-observer components: the reference energy for $\Psi_{\rm L}\partial_{\mathbf X_{\rm L}^0}$ is $\Psi_{\rm L}|n^0|$ since $k=\Psi_{\rm L}^2 n$ up to orientation. Numerical jet examples below use one fixed length unit. Divergence at **both ends of this chart interval** gives (27) on $\mathbb R$. Only after rigidity is $Q_{\rm jet}$ onto; single-valuedness then forces the same constant on the domain. This neither fills holes elsewhere nor proves completeness of other geodesics. The chord is achronal by the flat cones, not necessarily in arbitrary extensions.

- On $\ell_{\rm jet}>0$, $Q_{\rm jet}=-1/\ell_{\rm jet}$, $p_0=1/\ell_{\rm jet}$, $p_1=-1$ and higher jets zero give $m_L=X_L=N_L=0$. This one-ended inversion patch is flat, with $G,Q,D$ zero.
- At $b_{\rm ch}=0$ the null contraction vanishes independently of $N_L$. In the stereographic patch $\Psi_{\rm L}=1+q_{\rm L}/(4L_0^2)>0$, **$\alpha=\beta=L_0^2/48$**, $(R_L,u_L,v_L)=(12,3,3)/L_0^2$, amplitudes $(1/4,1/16,1/16)$, $f=11/12,F=7/8,N_L=0$. Lines through zero are complete. Each **maximal** variable-argument chord covers $-4L_0^2<q_{\rm L}<\infty$; the primitive $-4L_0^2/\Psi_{\rm L}$ diverges only at the lower end. Subchords can have two finite endpoints. The full de Sitter extension is complete, and finite null segments on its cylinder travel less than $\pi$ on $S^3$ and remain minimizing. This does not complete a variable-argument chord **in the patch**. Each of $G,Q,D$ is a negative multiple of $g$ (NEC/WEC/DEC yes, SEC no).
- At $q_{\rm L}=0,\ \mathbf X_{\rm L}\ne0$, $\Psi_{\rm L}=1-q_{\rm L}^2/2+q_{\rm L}^3/6$, $\alpha=\beta=1$ give $R_L=u_L=v_L=0,N_L=30$ but $\mathrm{Ric}=-8x_a^{\rm L}x_b^{\rm L}$, $\kappa_L=-2$. Here $D=144g+120x_a^{\rm L}x_b^{\rm L}$ has NEC and SEC, not WEC or DEC; $G,Q$ fail all four. This is a point test, not a full-line jet.
- On either sign component $w_J=\operatorname{sgn}q_{\rm L}=\pm1$, take $\Psi_{\rm L}=\sqrt{|q_{\rm L}|}/L_0$, $(\alpha,\beta)=w_J L_0^2(1,3)/8$. Then $Q_{\rm jet}=w_JL_0^2\exp(w_J\ell_{\rm jet}/L_0^2)$, $m_L=-X_L=w_J/(4L_0^2)$, $(R_L,u_L,v_L)=w_J(6,2,0)/L_0^2$, $f=3/4,F=N_L=0$. These are nonconstant whole-line jets at $c=3/4$, not positive smooth profiles on all real arguments. Radial logarithm and unit hyperquadric coordinates give the complete products time times $H^3$ or space times $\mathrm{dS}_3$. Their curvature is parallel, but the amplitude is not small. On variable-argument lines $G_{kk}=Q_{kk}=-1/(2L_0^4)$, so the integral is **$-\infty$, not $L^1$**. Both tensors fail all four tests; $D=-3w_Jg/(2L_0^2)$ has NEC, WEC and DEC but not SEC for $w_J=+1$, NEC and SEC only for $w_J=-1$. On these products alone $F=1-2w_J(\alpha+\beta)/L_0^2\le0$ is necessary for residual NEC. Since $|\alpha|\le cL_0^2/6$ and $|\beta|\le cL_0^2/2$, $3/4$ is optimal **within this family only**.

**Focusing is not splitting.** At $\beta=0$, $Z_L=2\theta_L+(\log f)^{\displaystyle\cdot}$ has the expansion-plus-entropy-derivative form of [22, (24)–(25)], not its black-hole horizon hypotheses. For potential $\varphi_J=-\log f$ the synthetic-dimension-five curvature in four dimensions is instead
$$
\mathrm{Ric}^{5}_{\varphi_J}(k,k)=\kappa_L+\ddot\varphi_J-\dot\varphi_J^2
=\kappa_L-\ddot f/f=(T_L+8\beta m_L\kappa_L)/f .
$$
Its sign follows at $\beta=0$, not in general. Woolgar–Wylie [23, (1.1), Definition 1.3, Theorem 1.6(i)] require a null-complete spacetime, a null line and a global null curvature-dimension bound. Their **printed** weighted-completeness proviso concerns $N\in[-\infty,2)\cup\{\infty\}$, not finite five. Yet the following discussion and §5 proof use weighted completeness to pass to the conformal metric before applying their Theorem 5.1, the geometric splitting theorem [24, Theorem 4.1]. By [23, (4.7)] the weighted measure here is $f\,d\ell_{\rm jet}$. Our floor ensures completeness on this chord, not automatically throughout spacetime.

For the smooth **full** flat FRW chart with $\beta=0$, global $f>0$, global residual NEC and a two-sided complete null geodesic, all null directions share affine length proportional to $\int a(t_{\rm fl})\,dt_{\rm fl}$ and their conformal images are whole spatial straight tracks over the conformal-time interval, hence achronal. Thus there are null lines and ordinary null completeness; a global positive floor for $f$ suffices for the additional weighted step (or verify its integral separately). The conditional signs of A09b I do not give these global hypotheses. Folkestad–Hernández-Cuenca [5, §4, Lemmas 1–2] start with a **two-sided complete background null geodesic** in zero null curvature for Lemma 1: preserving geometric null convergence requires a constant factor along it or at least reciprocal decay at one end. Bounds on the factor or its inverse transfer completeness in the respective directions. Here only the rescaled chord is assumed complete, and the input sign is residual, not geometric.

### 6.2. The central open problem: small amplitude, slow variation, and global completeness

**Joint diagnostic.** Require `A_small` at $c=10^{-2}$ and, simultaneously, $\sqrt{B_*}|e_i R|\le10^{-2}|R|$ and $B_*|(\nabla^2R)(e_i,e_j)|\le10^{-2}|R|$ for every component in a frame fixed in advance. Use the conformally scaled Cartesian frame for waves (including the inverse square root of any homothety) and the unit normal and orthonormal slice frames in the warped regions; the bag cap and exterior have constant $R$. At zeros impose the inequalities without division, hence vanishing derivatives for $B_*>0$. These component tests are not invariant under arbitrary boosts. There is also a qualitative restriction, independent of the choice $10^{-2}$. Along any compact piecewise smooth path with tangent $\sum_i a^i e_i$ in regular local frames, the first-order inequality at any finite tolerance $\delta_{\rm rel}$ implies
$$
\left|\frac{dR}{d\tau_{\rm path}}\right|
\le\frac{\delta_{\rm rel}}{\sqrt{B_*}}\left(\sum_i|a^i|\right)|R| \qquad (B_*>0).
$$
On compact subarcs the coefficient is integrable. Grönwall in both directions, patching frames (including at angular coordinate poles), propagates any zero to the whole connected domain. Thus $R$ is either everywhere of one strict sign or identically zero. The test excludes a nontrivial scalar-curvature pulse joined to flat space even by infinite-order matching; conversely $R\equiv0$ leaves derivatives of traceless Ricci entirely untested. It is neither absolute derivative control nor a bound on all curvature components. The explicit nonzero-point limits in §3 are additional obstructions. Both §3 pulses fail the Hessian test at interior points approaching the edge, independently of the contracted first derivative in §3.3. All §4 and §5 witnesses already fail amplitude at $9/11$, and also fail the relative Hessian test. The §6 products are slow but fail amplitude at $10^{-2}$ and integrability.

> **Open problem.** Under residual NEC and sufficiently small simultaneous bounds of this kind, must the integrable achronal total average be nonnegative? Ask separately on a Cauchy chart and with all-null completeness added. With amplitude alone, does all-null completeness or, separately, $C^2$-inextendibility suffice? The latter two hypotheses are not equivalent (§4.2).

**Remaining coefficients and hand arguments.** At $\beta=0$, $c<3$ already gives $f>0$ and $D_{kk}=fG_{kk}-f''$ in affine derivatives. Integration by parts with a compactly supported smooth cutoff $\chi_0$ gives $\int\chi_0^2G_{kk}\ge\int[(\chi_0(\log f)'-\chi_0')^2-(\chi_0')^2]$. Dilating a cutoff equal to one near zero kills the derivative cost; integrability gives nonnegativity. The pure Euler axis $\alpha=0,\beta\ne0$ is outside both certified small-amplitude wedges and cannot be obtained by division by $|\alpha|$.

**Pure Euler comparison `[Analytical]`** ([R11 v5, §7.6.2](small-curvature.md#762-what-changes-for-a-pure-euler-term)). Keep (1) without extra state stress. The scalar part of `A_small` is vacuous here, but the derivative scale is $B_*=|\beta|$, not zero. Use a regular orthonormal frame and the same undivided inequalities at zeros. Put $L_E=|\beta|M$, $S_E=\operatorname{tr}L_E$, $\sigma_E=\operatorname{sgn}\beta$. Then $|\beta|g^{-1}D=P_E(L_E)$ where, freezing trace coefficients,
$$
 P_E(z_E)=z_E-S_E/2+\sigma_E[z_E^2-2S_Ez_E/3+S_E^2/4-\operatorname{tr}(L_E^2)/2].
$$
Use the Lorentz canonical forms [27, §2.1, (2.9), (2.11), (2.16), (2.18)] with one index lowered. In I–II let $t_E$ denote the time or repeated eigenvalue and $x_E\le y_E\le z_E$ the other entries including the repeated copy in II. NEC requires each gap
$$
 P_E(i)-P_E(t_E)=(i-t_E)[1+\sigma_E(t_E+i-2j-2k)/3]\ge0
$$
for the other two entries $j,k$. In II the dust is multiplied by $P_E'(t_E)$: test on the opposite null ray, and boost toward the repeated ray to suppress dust for the diagonal tests. In III the linear nilpotent term gives a signed cubic on null tilts $l+\delta e+\delta^2 n/2$ ($l\cdot n=-1$, unit screen $e$ along the mixing, orthogonal to both); the square gives positive dust times $\sigma_E$ at fourth order. NEC therefore requires the derivative at the triple value to vanish and excludes negative sign.

- **Complex pair (IV).** With pair $a_E\pm i w_E$, $w_E\ne0$, and screens $n_E\le m_E$, opposite plane-null tests force $1+2\sigma_E(a_E-S_E/3)=0$, hence $a_E=m_E+n_E-3\sigma_E/2$. The plane value of $P_E$ is $-\sigma_E[3+(m_E-n_E)^2]/4$; screen gaps are $\sigma_E[(i-a_E)^2+w_E^2]$. This excludes IV for negative sign. For positive sign the residual passes WEC although Ricci has both null signs. Writing $\rho_E=[3+(m_E-n_E)^2]/4$, SEC uses the **sum** of the two gaps minus $2\rho_E$, not two separate comparisons. This equals $3-3(m_E+n_E)+(m_E+n_E)^2/2+2w_E^2$, positive through $c=(3-\sqrt3)/2$. DEC needs the larger gap at most $2\rho_E$, impossible through $c=3/2-\sqrt{3/2}$: $(3/2-n_E)^2+w_E^2-3/2-(m_E-n_E)^2/2$ decreases up to $n_E=m_E$ and is still positive there. These are pointwise tests, not existence of IV metrics.
- **$\beta>0$.** For real spectrum the divided differences and repeated derivatives are at least $1-2c$. For $c<1/2$ this transfers residual NEC to geometric null convergence and rules out III. One **entirely real spectrum at one point** suffices on a connected chart: on IV, $a_E\le2c-3/2<-c$ prevents continuous collision into a real spectrum. Otherwise IV must persist everywhere with $|\beta R+3|\le6c$; bounding only the real entries does not preclude this. At $c=0.01$ this leaves an open NEC/WEC case, not a DEC case. A stronger $|\beta R|\le c$ would change the predicate. At $c=1/2$ a II jet with $t_E=-1/2$, screens $1/2$ and negative Ricci dust has $P_E'(t_E)=0$ and residual DEC; this is not a chart.
- **$\beta<0$.** For a bad gap $x_E<t_E$ put $j_E=y_E-x_E$, $k_E=z_E-x_E$, $h_E=j_E+k_E$, $u_E=t_E-3x_E-h_E$. The gap requires $4c\ge t_E-3x_E\ge3+2h_E$. WEC also requires $P_E(t_E)=u_E(6-u_E)/12+[j_E^2+k_E^2+(j_E-k_E)^2]/6\le0$, hence $4c\ge u_E\ge6$. With no bad gap, II screens $i,j\ge t_E$ give $P_E'(t_E)=1+2(i+j-t_E)/3\ge1-2c/3$; equality at $3/2$ forces all entries $-3/2$ and violates WEC. Thus NEC through $3/4$ or WEC through $3/2$ suffices on smooth conformally flat domains. To include the endpoints, a strict negative Ricci contraction would persist on an open set, forcing the constant distinct eigenvalues $t_E=c$, $x_E=y_E=z_E=-c$ there. Codazzi for Schouten with the timelike unit eigenfield and an orthogonal vector equates spatial and temporal derivatives, forcing both acceleration and all spatial derivatives of the eigenfield to vanish. A parallel timelike field contradicts nonzero timelike Ricci.
  
  Under DEC one can take $c<3$. For a bad gap put $d_E=u_E-3-h_E\ge0$. Direct expansion gives $0\ge6[P_E(t_E)+P_E(x_E)]=9+3(j_E-k_E)^2+d_E(u_E+3+h_E+4x_E)$. Hence $d_E>0$ and $-4x_E\ge6+2h_E+d_E+9/d_E\ge12$. Without a bad gap, negative Ricci dust would require $i+j\le t_E-3/2$, hence $t_E\le-3/2$ and $u_E=-i-j\ge3$; WEC again forces $u_E\ge6$, impossible below three.

Whenever null convergence follows, applying the change to the flat target $\Omega^{-2}g$ in **physical affine time** gives $0=G_{kk}+2(\Omega\circ\Gamma)''/(\Omega\circ\Gamma)$ [5, (2.3), (3.1)]. The pullback is nondegenerate, hence locally invertible; no global inverse is needed. Positive concavity on a whole line forces constancy, hence zero total contraction. With all null data complete, null vectors span and $d\Omega=0$, so the chart is flat.

**Boundary test, not a seventh certified construction.** At $\beta<0$ take $g=|\beta|U_E^{-2}\eta$, $U_E=1+\xi-s^2>0$ (write $\xi=e^{\xi_E}+s^2-1$ for an unrestricted spatial coordinate). In $|\beta|$ units (3) gives $\mathrm{Ric}=-3g-4ds^2/U_E$, $R=-12$, $f=1,F=-1$. The mixed correction squares to zero, $P_E(-3)=0$, $P_E'(-3)=-1$, so $D=4ds^2/U_E$ passes all four tests while $G,Q$ fail all four. No free-field split is assigned. The scalar derivative tests pass but $c=3$. Every changing-$s$ chord has two simple end roots with infinite affine cost, and $\partial_v$ lines are complete with zero contraction. All are achronal by flat cones; §4.2 excludes connected $C^2$ extension. With $d\lambda=U_E^{-2}ds$ the axis gives $-4\int_{-1}^1(1-s^2)ds=-16/3$, or $-32/(3\sqrt{|\beta|})$ at unit energy for the central Cartesian observer. This endpoint is **not GH**. No GH open cut retains such a complete changing-$s$ chord: its finite past flat endpoint is on the timelike boundary ($|dU_E|_\eta^2=1$). A point just timelike future of an interior chord point in the cut is timelike future of the past endpoint. A short outward future timelike step there is still before the chosen point and is reached from sufficiently early points of the chord. The diamond argument of §3.2 would force that exterior point into the cut. This is not a general GH obstruction for changed profiles.

For $\alpha\ne0$ write $\hat a=\operatorname{sgn}\alpha$, $\hat b=\beta/|\alpha|$. [A02d–e, §§1–3.4](../anec/round2/smallrest.md) propose further *spectral-only* lens cases:
- For the remaining $\hat b>0$ sectors, take $w_1=h(s)H_1(\xi)$, $H_1''=-H_1/\hat a$ with $H_1(0)=1$. The second-order integrated axis budget $[-6+4\hat b(H_1'(0)^2-1/\hat a)]\int(h')^2ds$ is positive for $H_1'(0)^2>3/(2\hat b)+1/\hat a$. The off-crest profiles are $\cosh\xi+H_1'(0)\sinh\xi$ for negative sign and $\cos\xi+H_1'(0)\sin\xi$ for positive. Hyperbolic jets are bounded on the thin support lens, not on the plane. A positive integral does not give the full null block.
- For $\alpha<0,\beta<0$ or $\alpha>0,-3\alpha/2\le\beta<0$, the proposed leading mode is linear in the other null coordinate. The fixed-envelope boost $(s,v)\mapsto(\delta_b s,v/\delta_b)$ is an isometry; rescaling the envelope alone would invalidate derivative estimates. There is a distinct gap in §3.4(e): if $j(t)=tj_1+t^2j_2$ and $\mathscr E$ denotes the null-contraction function of the jet, then
  $$
  (\mathscr E\circ j)'''=D^3\mathscr E[j',j',j']+6D^2\mathscr E[j',j_2].
  $$
  The unit-ball third jet derivative alone misses the second term and need not cover the image. Even $\mathscr E(z)=z^2,\ j_1=j_2=1$ shows both defects. Use instead a bound on $|(\mathscr E\circ j)'''|/6$ over the compact normalized parameter box, unit null directions and $0\le t\le1$. This gives qualitative finiteness, not the claimed numerical constant or independent control of all the coefficient and Lipschitz sums. We leave the full uniform and domain estimates unchecked, **not** a full-plane classification.

**Different analytical construction, not a validation of that box.** [R11 v5, §7.6.1](small-curvature.md#761-a-different-two-null-coordinate-construction) treats fixed $\alpha\beta\ne0$ with a different second-order transverse coefficient and a new full-component remainder. It divides by the squared frozen amplitude in the pulse interior, chooses the transverse coefficient for the **divided zero-amplitude** stress first, then bounds every component on a smaller box. In the conformal Hessian correction $-w_iR_j-w_jR_i+\eta_{ij}\,dw\cdot dR$, independence of $y$ leaves at most three products (three for $yy$, cancellation for $\xi\xi$ and $sv$), explaining the $3\cdot168$ term there. The changed aperture requires a separate dilation of the lens as well as a reciprocal boost of the field. Its analytical signs are residual NEC/WEC/DEC but not SEC and failure of all four for $G,Q$; this does not enlarge either chart certificate. Flat matching gives zero stress at the edges, not the divided limit. The cut still loses transverse null rays. In the natural continuation the opposite-null quadratic term makes the two affine tails finite at fixed active $s$ on the symmetry axis, with scalar divergence and residual NEC failure on a tail (the fifth-degree coefficient cancels at $\hat b=3\hat a$, but a nonzero linear term remains). This does not classify all continuations.

In particular $\alpha=\beta=n_0\ell_{\rm P}^2/(360\pi)>0$ is **outside the two certified wedges**, not outside this analytical comparison. Without a finite term $\mathcal T=G$, $Q_q=Q$ and $\mathcal I[Q_q]\le\mathcal I[G]<0$ on the axis. $Q_{\rm grav}=0$ passes all tests. The linear trace operator is $\Box_g+1/\alpha$, not a stability claim. At an edge $|\alpha|\Box_gR/R\to-1/\hat a$ from the interior even at fixed positive amplitude, so the joint test fails. The [equal-coefficient estimate, A02e.13–13a](../../logs/20261229T210002Z.md#an-explicit-equal-coefficient-test) illustrates the frame cost, not a new certified benchmark. Its choices $X_0=10^{-47}$, $\varepsilon=10^{-65}$ give dilation $\delta_{\rm ap}=X_0/\operatorname{arcosh}2$ and short length $\delta_{\rm ap}\sqrt\alpha$, reaching $\ell_{\rm P}$ only for $n_0\ge360\pi/\delta_{\rm ap}^2\simeq1.96\,10^{97}$. At pre-boost $s=-1/2$ the axis has $h'''=(25/16)(16/9)^3e^{-4/3}$; the leading $R_{ss}$ in the new coordinates is $-2\varepsilon h'''/\delta_{\rm ap}^2$. The unit incident tangent $(2/\sqrt\alpha)e^{-2w}\partial_s$ therefore gives a leading Planck contraction about $-3.63\,10^{33}/n_0$ despite small real eigenvalues. Here $w$ denotes that construction's exponent. This frame estimate uses the journal's specialization, not the §3.2 exponential amplitude or an invariant lower bound on species. No uniform amplitude as $\beta\to0$, ordinary matter model, state or all-null completeness follows.

**Whole-plane results require different hypotheses.** For smooth positive $\Psi_{\rm pl}(s,\xi)$ on the entire plane, full residual null block, all-null completeness and a sufficiently small existential amplitude cutoff, [A08t.10](../anec/round2/verdict2.md#133-class-ψu-x-growth-free-results) reports growth-free rigidity at hand level for $\alpha>0,\beta\ne0$ or both negative. Its positive-positive two-screen variant requires identically zero transverse Hessian determinant, not a general screen. For $\alpha<0,\beta>0$, [A08t.11, §4](../anec/round2/record-q.md) proposes $0<r<1/4$ via $6-8r>4$. The [record-chain kernel](../proofs/anec-record-q/Challenge.lean) is not a proof of the spacetime bridge. The fixed restart input uses $49/20$, requiring strict slack $6-8r>4.9$ ($r<0.1375$); above that to $1/4$ the seed, secant and restart arguments are by hand. The endpoint is a method limit, not a counterexample. None of this supplies a joint derivative theorem or upgrades the comparison table. In particular the older, larger end-controlled range must be considered separately:
- *Window-derivative obstruction (A08t.8, A08t.8a):* Perturbatively around $\Psi_{\rm pl}=1+\varepsilon_{\rm pl}\phi_{\rm pl}+O(\varepsilon_{\rm pl}^2)$ with $\phi_{\rm pl}=A_{\rm pl}(s)e^\xi+B_{\rm pl}(s)e^{-\xi}$, the window-derivative method loses sign at every $r\ge 3/4$ (including equality $r=3/4$ on bounded periodic tubes); these are analytical method limits, not counterexamples to rigidity.
- *Proposed planar end-growth rigidity for $0<r<3/4$ (A08t.9–9d):* Under full planar residual NEC, all-null completeness, small literal amplitude, and uniform exponential end-growth bounds $O(e^{\epsilon_{\rm end}|\sigma_{\rm tr}|/4})$ for $|s|\ge s_0$, a negative-$\alpha$ companion to positive-$\alpha$ planar rigidity has been proposed. However, **A08t.9c is currently held** because the second integration by parts in its core estimate invokes an unsupported upper bound on the second derivative of its profile factor $\chi_{\rm pl}$ (refuted pointwise at zero-amplitude static jets); a conditional one-integration replacement (**A08t.9d**) avoids differentiating the weighted profile twice with changed constants ($\|v_{\rm pl}'\|_\rho^2\le 10\|v_{\rm pl}\|_\rho^2+3\|v_{\rm pl}''\|_\rho^2$), but still requires explicit constant propagation and interface checks before reinstating any rigidity ceiling. None of A08t.8–9d is a Lean theorem or a general 4D spacetime result.

---

## 7. Physical scales, renormalization schemes, energy conditions, and limits `[Analytical]`

### 7.1. Unified field-content dictionary and scheme dependence

Tracing (1) on any four-dimensional conformally flat metric (where $R_{abcd}R^{abcd}=2R_{ab}R^{ab}-R^2/3$ and $E_4=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2$) yields

$$
\operatorname{tr}_g H^{(1)}=-6\Box R,\qquad \operatorname{tr}_g H^{(3)}=\tfrac12 E_4,\qquad
\operatorname{tr}_g Q=\alpha\Box R-\tfrac{\beta}{2}E_4.
$$

Restoring $\hbar=c_{\rm light}=1$, $\ell_{\rm P}^2=G_{\rm N}$, and multiplying physical stress by $8\pi G_{\rm N}$ maps the conformal-vacuum trace anomaly of $n_0$ real conformal scalars, $n_D$ massless Dirac fermions (equivalently $N_{1/2}=2n_D$ Majorana fermions), and $n_1$ Maxwell vectors to Einstein units (Carlson et al. [19, Eqs. (2.5)–(2.15)], Hawking–Hertog–Reall [9, Eqs. (2.2)–(2.11)], Grisa–Pujolàs [13, Eqs. (3.4)–(3.9)]). Adding a finite local gravitational $R^2$ counterterm $+\kappa\int\sqrt{-g}\,R^2$ to the full Lorentzian action produces $\delta(\int\sqrt{-g}\,R^2)/\delta g^{ab}=-\sqrt{-g}\,H^{(1)}_{ab}$, hence $\delta T_{ab}=+2\kappa H^{(1)}_{ab}$ before multiplying by $8\pi G_{\rm N}$ and an effective shift $-\Delta\alpha/6=16\pi G_{\rm N}\kappa$, i.e. **$\Delta\alpha=-96\pi G_{\rm N}\kappa=-96\pi\ell_{\rm P}^2\kappa$** (matching Companion Paper 1; in Carlson et al.'s convention $+\frac12\alpha_0\int\sqrt{-g}\,R^2$, where $\alpha_0=2\kappa$, this reads $\Delta\alpha=-48\pi\ell_{\rm P}^2\alpha_0$):

$$
\frac{\alpha}{\ell_{\rm P}^2}=\frac{n_0+6n_D+v_1 n_1}{360\pi}-96\pi\kappa
=\frac{n_0+6n_D+v_1 n_1}{360\pi}-48\pi\alpha_0,\qquad
\frac{\beta}{\ell_{\rm P}^2}=\frac{n_0+11n_D+62n_1}{360\pi}.
\tag{30}
$$

Here $v_1=+12$ in dimensional regularization ([19], [9]) and $v_1=-18$ in zeta-function or point-splitting regularization ([9], [13, Eq. (3.8)]). Emulating the change from $v_1=+12$ to $v_1=-18$ at fixed field counts increases $\kappa$ by $n_1/(1152\pi^2)$ (i.e. increases $\alpha_0$ by $n_1/(576\pi^2)$); conversely, holding effective $\alpha$ fixed when switching from $+12$ to $-18$ decreases $\kappa$ by $n_1/(1152\pi^2)$ (decreases $\alpha_0$ by $n_1/(576\pi^2)$). See also Flanagan–Wald [2, Eqs. (2.8)–(2.9)] and Asorey–Gorbar–Shapiro [8, Eqs. (12)–(15)].

In (30) the first, field-only term in $\alpha$ is $a_q$. Carlson et al. [19, (2.7)–(2.15)] use a flat FRW density with $+3H^4=-H^{(3)}_{tt}$ in our notation; the symbols in their (2.15) are not our coefficients. The $+12$ versus $-18$ choice is explicit after [9, (2.8)]; [13, (3.8)] uses Majorana counting. Flanagan–Wald's source ambiguity $B_{ab}$ [2, (2.8)–(2.9)] equals our $H^{(1)}$, not an action coefficient. The $+12$ times the local action coefficient in the trace of [8, (12)–(15)] uses their metric-variation convention; here the stress-side $+2\kappa H^{(1)}$ has trace $-12\kappa\Box R$ before multiplication by $8\pi G_{\rm N}$. Holding the net law fixed preserves $G,D,Q$ but need not preserve the split.

**Conditional scalar comparison.** For massless conformally coupled real scalars one may restrict the flat vacuum to a causally convex globally hyperbolic flat domain, then transport it with consistent time and space orientations. For $\Omega^2\eta$ the two-point function is $W_g(P_1,P_2)=W_\eta(P_1,P_2)/[\Omega(P_1)\Omega(P_2)]$; the volume factor gives $\Omega^3$ on each physical test, preserving positivity. Pinamonti [17, Definitions 1.1–1.2, Lemmas 2.1–2.4] intertwines the wave operator and causal propagator with field/test weights one/three and transports the microlocal spectrum condition. This is not a stress prescription. Additionally take zero flat renormalized stress and the **local** mixed transformation [3, (28)–(35)] before discarding derivatives; matching the metric and two-point function locally by cutting off $\log\Omega$ suffices for local point splitting with the same finite terms. This gives $Q_q$ at $a_q=\beta$, not $Q_{\rm grav}$ or $D$. It does not require the actual multiplier to obey the excited-state assumptions [3, (5)–(7)].

For (13) use all Minkowski coordinates and then the lens (§2). For (18) the full-slice map $e^\zeta(\sinh T_{\rm dS},\cosh T_{\rm dS}\,\mathbf n)$, $\mathbf n\in S^2$, has $\Omega=b e^{-\zeta}$ on the exterior of the flat light cone. This exterior is causally convex: no future causal curve can enter the future cone and return, or enter the past cone from outside. Restrict first there and then to the expanding planar cut $X^0+X^3>0$, a monotone null-coordinate cut. This is the scalar candidate of [R20 v7, §4.4](cauchy-chart-counterexamples.md#44-state-transport-stress-and-the-finite-term), not a claim of generic state transport or a vacuum chosen using the opposite time orientation of the planar map. For (21) use the causally convex $\mathcal U$ with $\Omega=L e^W$, unbounded at the missing pole but smooth inside. For the bag the engineered non-Lipschitz source of §5.2 is separate from this transport; it gives no conventional smooth-potential model. No spinor or Maxwell state follows by matching counts.

Matching (30) immediately exposes the physical status of each sector in this paper:

- **Unshifted ($\kappa=\alpha_0=0$) field-content benchmarks:**
  - *Urban–Olum single conformal scalar ($n_0=1, n_D=n_1=0, \kappa=0$):* gives $\alpha=\beta=\ell_{\rm P}^2/(360\pi)>0$ (in [3, Eqs. (28)–(32)], $\bar I=H^{(1)}$, $\bar H=-H^{(3)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$). This lies **outside** A02, A07i, and A07i.4 ($\alpha<0$), outside A02c and A07h.1 ($\beta<0$), and outside A07l ($\beta/\alpha=1<(\sqrt{61}-1)/2$).
  - *Pure Maxwell vectors at $\kappa=\alpha_0=0$ ($n_1>0, n_0=n_D=0$):* In the $v_1=-18$ scheme, (30) gives $\alpha=-n_1\ell_{\rm P}^2/(20\pi)<0$, $\beta=31n_1\ell_{\rm P}^2/(180\pi)>0$, hence $r=\beta/|\alpha|=31/9\simeq 3.444$ (landing inside A02, A07i, and A07i.4 at $q_{\rm sh}=-1$, **zero** gravitational counterterm, $\mathcal T=G$ and negative crossing integral, outside the $q_{\rm sh}\ge0$ guarantees) and scalaron length $\sqrt{|\alpha|}/\ell_{\rm P}=\sqrt{n_1/(20\pi)}\simeq 0.1262\sqrt{n_1}$, reaching $\ell_{\rm P}$ at $n_1=63$ (with $\sup\ell_{\rm P}^2|R|\simeq 0.365/n_1$ at $c=0.01$ in A02, §3.2). Keeping neck $|R^x{}_x(0)|\ell_{\rm P}^2<1$ at $v_1=-18, \kappa=0$ requires $|R^x{}_x(0)|\ell_{\rm P}^2=320\pi/n_1<1\iff n_1\ge 1006$ in **A07i** (§4.3, vs. scalar $n_0\ge 62330$ at $r=31/9$) and $|R^x{}_x(0)|\ell_{\rm P}^2=1602\pi/(5n_1)<1\iff n_1\ge 1007$ in **A07i.4** (§5, vs. scalar $n_0\ge 62408$ at $r=31/9$). In the $v_1=+12$ dimensional-regularization scheme at $\kappa=\alpha_0=0$, pure Maxwell instead gives $\alpha=n_1\ell_{\rm P}^2/(30\pi)>0$ and $\beta/\alpha=31/6\simeq 5.167>(\sqrt{61}-1)/2$, landing **directly inside A07l** (§4.2) with **zero gravitational counterterm** ($Q_{\rm grav}=0$, so A07l's negative changing-$s$ average is already unshifted); curvature at $\chi=0$ is $R\ell_{\rm P}^2=540\pi/(43n_1)\simeq 39.45/n_1$ (sub-Planckian centrally for $n_1\ge 40$, while both transverse ends remain trans-Planckian for every finite $n_1$).
- **Large species counts do not cure anomaly-scale curvature:** For $n_0$ real conformal scalars alone, reaching $\alpha<0,\beta/|\alpha|=r\ge 1$ requires $\kappa=n_0(1+1/r)/(34560\pi^2)$ ($\alpha_0=n_0(1+1/r)/(17280\pi^2)$). Keeping $|R|\ell_{\rm P}^2<1$ and $|R^x{}_x|\ell_{\rm P}^2<1$ at the neck requires $n_0>5760\pi r$ in A07i (§4.3, where $b(0)^2/\ell_{\rm P}^2=n_0/(1280\pi r)$) and $n_0>28836\pi r/5$ in A07i.4 (§5, where $L^2/\ell_{\rm P}^2=n_0/(2880\pi r)$). For the bag, §5.2 item 2 makes the scalar and spectral neck tests sufficient globally as well, for both these tuned counts and the $1007$-vector threshold above; neither controls arbitrary orthonormal components. In A07l (§4.2, tuned $\alpha=0$ via $\kappa=n_0/(34560\pi^2)$), $R\ell_{\rm P}^2=1080\pi/n_0$ at $\chi=0$ still leaves both transverse ends trans-Planckian for every finite $n_0$. At $\beta=4\alpha>0$ the corresponding values are $R\ell_{\rm P}^2=720\pi/n_0$ at the centre and $\kappa_D^{-2}/\ell_{\rm P}^2=n_0/(120\pi)$. In these strong examples (§§4–5), raising species counts does not remove the order-one or larger anomaly-scaled curvature and derivative obstructions. The §3 amplitudes *can* be arbitrarily small. Neither small eigenvalues nor many species bound omitted operators or stress fluctuations, or establish stability.
- **Outside this free-field dictionary ($\beta<0$):** Both A02c (§3.3) and A07h.1 (§4.1) require $\beta<0$, which cannot arise from any nonnegative free-field counts in (30) regardless of $\kappa$. This does not classify all unitary theories.

### 7.2. Unified energy-condition summary, order reduction, and non-Alcubierre boundary

In every counterexample below, $G$ and $Q$ violate NEC, WEC, DEC, and SEC somewhere (since $\int G(k,k)\,d\lambda<0$ and $D(k,k)\ge 0$ force $Q(k,k)\le G(k,k)<0$ somewhere, and all stronger conditions imply NEC by continuity). Table 2 gives global pointwise `NEC / WEC / DEC / SEC` verdicts, not signs at every event. $Q=T^Q$ is the **net local term** $Q_q+Q_{\rm grav}$, not generally the assigned field $Q_q$. The last column is the algebraic sum $D+Q_q$, a matter-plus-vacuum interpretation only under separate source and state assumptions. With $Q_{\rm grav}=0$ it is just $G$, not a second example. Average signs refer to the named lines; they are independent of positive clock dilation. For magnitudes, divide the raw geometric integral by the reference energy given in §§3–5 and for stress divide again by $8\pi G_{\rm N}$; the resulting stress integral has units of inverse length cubed.

| Construction & Domain | $G$ (NEC/WEC/DEC/SEC) | $Q=T^Q$ (NEC/WEC/DEC/SEC) | Residual $D=G-Q$ (NEC/WEC/DEC/SEC) | Shifted tensor ($\mathcal T=D+Q_q$ or $G-Q_{\rm grav}$): pointwise & crossing average |
| --- | --- | --- | --- | --- |
| A02 pulse on lens $V$ (§3.2) | N/N/N/N | N/N/N/N | **Y**/Y*/Y*/N* | N/N/N/N; negative for $q_{\rm sh}\ge-1$ on the guarded sheet below; positive at $r=7$ on axis and mixed signs near $31/6$ for the indicated negative splits |
| A02 ambient $\mathbb R^4$ | N/N/N/N | N/N/N/N | N/N/N/N | N/N/N/N; same central line, not a global residual sign |
| A02c cosh lens (§3.3) | N/N/N/N | N/N/N/N | **Y**/Y*/Y*/N* for small pulses | ?/?/?/?; no free-field split for $\beta<0$ |
| A02c ambient $\mathbb R^4$ | N/N/N/N | N/N/N/N | N/N/N/N for small pulses | ?/?/?/? |
| A07h.1 AdS lens (§4.1) | N/N/N/N | N/N/N/N | **Y**/N/N/N | ?/?/?/?; no free-field split for $\beta<0$ |
| A07h.1 ambient $\mathbb R^4$ | N/N/N/N | N/N/N/N | N/N/N/N | ?/?/?/? |
| A07l shifted wave (§4.2) | N/N/N/N | N/N/N/N | **Y**/**Y**/N/N on $V$; same analytically on full domain | N/N/N/N; on changing-$s$ lines scalar sum positive at $\alpha=0$, both signs at $\beta=4\alpha$; unshifted $+12$ Maxwell negative; full-domain $\partial_v$ gives zero |
| A07i throat (§4.3) | N/N/N/N | N/N/N/N | **Y**/**Y**/iff $r\ge r_*$*/N on planar chart; same analytically on full slices | Y/N/N/N and positive crossing integral for $q_{\rm sh}\ge0$; at $-1$ as $G$ |
| A07i.4 bag (§5) | N/N/N/N | N/N/N/N | **Y**/**Y**/N through $8.43$, Y from $8.6$, cap-dependent at $8.5$ (§5.2)/N | Y/N/N/N and positive on crossings for $q_{\rm sh}\ge0$; N/N/N/N but positive at $-1/10$; at $-1$ as $G$; zero on constant-$\sigma$ lines |

Bold **Y** for $D$ records the chart sign in the archived proof (including NEC implied by WEC). For the bag this refers to the existential small cap, not the analytical extension to every cap through $\min(1/50000,1/(8r))$. For A02 take the strict pulse sign range of (9) and $c\le1$ for the whole-sheet comparison [R11 v5, §7.5](small-curvature.md#75-exact-split-on-the-complete-sheet), including both §3.2 benchmark intervals. On each generator the shifted-to-total ratio is $1+(1+q_{\rm sh})K_p/3$ with the corresponding offset in the moment. Its limit $3+2q_{\rm sh}$ only gives a strict sign away from its zero for sufficiently small amplitude at fixed ratios. The $r=7$ axis at $10^{-4}$ and the mixed-offset example at $0.0008$ use finite bounds, not this extrapolation. In the latter example, changing to $+12$ Maxwell and compensating the finite term to keep the net law fixed gives $q_{\rm sh}=6r/31>0$: the shifted sum is then negative on every generator while $G,Q,D$ are unchanged. The extensions, starred refinements and **all split tests** are analytical. Unlisted splits and `?` are undetermined here. For the separate terms, in the same NEC/WEC/DEC/SEC order:
- On A02, $Q_q$ fails all four for each fixed ratio in §3.2; $Q_{\rm grav}$ does too when nonzero since the leading null Hessian changes sign. These violations persist on the ambient domain.
- On A07l for the §4.2 scalar prescription, and on the throat and bag for $0\le q_{\rm sh}\le r$, both $Q_q$ and $Q_{\rm grav}$ fail all four. For the bag the field integral is negative and the finite integral is $\mathcal I[G]-\mathcal I[\mathcal T]<0$; both also fail all four at $q_{\rm sh}=-1/10$ by the same crossing signs. For the throat the direct neck contractions suffice. For any **unshifted** benchmark $Q_q=Q$ fails all four, while $Q_{\rm grav}=0$ satisfies all four. Negative-$\beta$ rows have no such free-field identification for either term; their physical signs are unknown.

**Order reduction and physical scope.** Parker–Simon [11, (2.6), (3.5)–(3.11)] attach explicit $\hbar$ to the local corrections and substitute lower-order radiation FRW dynamics through first order, dividing by nonzero scale-factor velocity at (3.8). We use that order assignment, not a coefficient identification from their printed (2.3)–(2.5) or a continuation through a turn. Reallocating terms leaves the order-selection argument unchanged **only at the same assigned perturbative order**. With Einstein gravity leading and the entire net correction $O(\hbar)$, a regular expansion discards the independent fourth-order homogeneous mode. If instead $+\kappa R^2$ belongs to the leading classical action, restoring loop counting at fixed $G_{\rm N}$ gives $a_q,\beta=O(\hbar)$ but $\alpha=-96\pi G_{\rm N}\kappa+O(\hbar)$. Reducing loops alone then leaves a fourth-order leading operator and need not discard its homogeneous mode. Neither prescription follows from a small spectral amplitude. The pulses exploit homogeneous scalaron modes; the other witnesses have order-one or larger coefficient-scaled curvature, including at $\alpha=0$ where the relevant scale is $\beta$. No order-reduced solution is claimed. In metric $f(R)$ gravity [12, (3), (5)–(10), opposite fluid signature; 26, (1)–(2), (19)–(20)] the action derivative enters focusing together with its Hessian. The local action $R-\alpha R^2/6$ gives our $f$, not the additional $-4\beta\nu_{\rm Sch}$; the throat and bag violate a positive-divisor hypothesis even after the nonnegative-ratio shift.

Urban–Olum [3, §III; 4, (22)] distinguish a prescribed background from self-consistency. Kontou–Olum [6, §II, (3)–(5), Theorem 1] treat a minimally coupled field in a Hadamard state and exclude uniform negative convergence across a causally isolated tube with geometric convergence and curvature derivative bounds. The original complete lens generators form a sheet, and the open tilted family of §3.2 is not obtained by the required parallel transport. Residual NEC is not geometric null convergence. Compare [25, (83)] for the affine ANEC convention. Graham–Olum [1, (1), Condition 1] print strict positivity in (1); `MC` asks for nonnegativity, so zero lines meet our test. A negative crossing fails either sign test but does not refute their **self-consistent semiclassical** conjecture. No Alcubierre geometry or superluminal signaling is analyzed.

---

## Appendix A. Formal-vs-analytical provenance map and supersession table

### A.1. Per-theorem verification tiers and Lean archive bindings

The [immutable public export](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) was matched by content ID for 95 files in these ten directories in the [dated inventory](../../logs/20261228T190002Z.md#evidence-and-formal-scope) (nine files each, fourteen for the bag including five imports). The [public tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/ac594619384a5e967345031d24b2ecf6b5ba4809?recursive=1) also matches all 95 local blob IDs for this revision check. In table order the one-based LF declaration lines in `Challenge.lean` are 271, 271, 269, 273, 270, 272, 278, 63, 36, 25; in `src/Main.lean` they are 4509, 4435, 3918, 4446, 2451, 2078, 64, 1545, 215, 306. Project links point to the assertions and target names to the proof declarations. This is static evidence, not execution. The input SHA-256 values match `SHA256SUMS` and `receipts.json`; the two receipt modes per target record acceptance, exit 0 and the same Challenge/Main pair. The comparator selects `Challenge` versus `Main`, nanoda enabled, permitting `propext`, `Classical.choice`, `Quot.sound` only. Lean is `v4.35.0`; all nine resolved revisions agree across [manifests](../proofs/anec-wgh-full/lake-manifest.json), with Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matching the export record. Freeze `rev`, not a moving `inputRev`. These are **public inputs and internal run records**, not a reproduced build.

For the chart targets see [common definitions](../proofs/anec-wgh-full/Challenge.lean#L19-L221): (1) uses lines 19–64, the line and timelike exclusion 104–134, `MC` 158–191 and residual NEC and conformal pullback 199–221. Lines 226–260 give the real eigenpair test and bounded-time endpoint implications. [Bag lines 223–272](../proofs/anec-wedge-bag/Challenge.lean#L223-L272) separate WEC on **all causal** vectors from the all-null initial-value predicate. Integrability belongs to the effective total, not the residual. A specification hole is not a proof: follow `src/Main.lean` and its imports, particularly the [bag assembly](../proofs/anec-wedge-bag/src/Main.lean). The jet root and plane comparison have no chart predicate. Apart from the specified G3 comparison, the table does not audit the ancillary FRW literature or its formal projects, the record-chain kernel, or any hand-sector argument.

| Paper Section & Theorem | Tier tag | Lean project & target | Accepted receipts (exit 0) | Verified SHA-256 (`Challenge.lean` / `src/Main.lean`) |
| --- | --- | --- | --- | --- |
| §3.1 Thm 3.1 (A02 small-curvature NEC + GH) | `[Lean: 4D chart]` | [`anec-wgh-full`](../proofs/anec-wgh-full/Challenge.lean#L271) · [`MasterConjecture.wgh_full`](../proofs/anec-wgh-full/src/Main.lean#L4509) | [139 plain, 140 paranoid](../proofs/anec-wgh-full/receipts.json) | `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242`<br>`af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907` |
| §3.3 Thm 3.2 (A02c mirror small-curvature NEC + GH) | `[Lean: 4D chart]` | [`anec-wgh-mirror`](../proofs/anec-wgh-mirror/Challenge.lean#L271) · [`MasterConjecture.wgh_mirror`](../proofs/anec-wgh-mirror/src/Main.lean#L4435) | [374 plain, 376 paranoid](../proofs/anec-wgh-mirror/receipts.json) | `080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5`<br>`b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b` |
| §4.1 Thm 4.1(1) (A07h.1 AdS corner NEC + GH) | `[Lean: 4D chart]` | [`anec-corner-nec-gh`](../proofs/anec-corner-nec-gh/Challenge.lean#L269) · [`MasterConjecture.corner_nec_gh`](../proofs/anec-corner-nec-gh/src/Main.lean#L3918) | [166 plain, 185 paranoid](../proofs/anec-corner-nec-gh/receipts.json) | `14219635c5a5722473ccb94687a7f08b0c62029a0e2b1c8ffccf0a7edf3b761c`<br>`9a5b4b525536bd751ac2ac6d5bc89e57bee899e4472b2b544023e3bf8fdfcc01` |
| §4.2 Thm 4.1(2) (A07l shifted-cosh WEC/NEC + GH) | `[Lean: 4D chart]` | [`anec-m2gh-dswave`](../proofs/anec-m2gh-dswave/Challenge.lean#L273) · [`MasterConjecture.m2gh_ds_wave`](../proofs/anec-m2gh-dswave/src/Main.lean#L4446) | [176 plain, 186 paranoid](../proofs/anec-m2gh-dswave/receipts.json) | `085230d891efec536f95ba091ca091364652677749733acad54ccef42220fdde`<br>`cf13a5464fc91378d9d289ee83a933d8d07bbc8a539fe4301d86bad3b8efdfe1` |
| §4.3 Thm 4.1(3) (A07i de Sitter throat WEC + GH) | `[Lean: 4D chart]` | [`anec-m2gh-wedge`](../proofs/anec-m2gh-wedge/Challenge.lean#L270) · [`MasterConjecture.m2gh_wedge`](../proofs/anec-m2gh-wedge/src/Main.lean#L2451) | [164 plain, 184 paranoid](../proofs/anec-m2gh-wedge/receipts.json) | `2387a736db02cbf67b8bb05a30a9ea5bdfb322975d21aa2ba6b6ca04d458527d`<br>`4e6f1ddd360ea63563991a3343e4a6ec6aa1f21e9d9e196e41f54a622793260a` |
| §4.3 comparison G3 (open-FRW WEC gap) | `[Lean: 4D chart]` | [`anec-m2gh-wec-gap`](../proofs/anec-m2gh-wec-gap/Challenge.lean#L272) · [`MasterConjecture.m2gh_wec_gap`](../proofs/anec-m2gh-wec-gap/src/Main.lean#L2078) | [170 plain, 171 paranoid](../proofs/anec-m2gh-wec-gap/receipts.json) | `ce41afa25f19f2e66c6de8756e3ee3ea217a04ffaa3f475d46b1a8d48c56c824`<br>`ca9d8488a2b1294c46e722339d9e3e40a171562ea66c5004b9527897dae82440` |
| §5.1 Thm 5.1 (A07i.4 bag WEC + `A_complete`) | `[Lean: 4D chart]` | [`anec-wedge-bag`](../proofs/anec-wedge-bag/Challenge.lean#L278) · [`MasterConjecture.wedge_bag_acomplete`](../proofs/anec-wedge-bag/src/Main.lean#L64) | [188 plain, 190 paranoid](../proofs/anec-wedge-bag/receipts.json) | `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6`<br>`b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3` |
| §5.1 supporting Bernstein kernel (`BagKernel.bag_kernel`) | `[Lean: 1D kernel]` | [`anec-wedge-bag-k1`](../proofs/anec-wedge-bag-k1/Challenge.lean#L63) · [`BagKernel.bag_kernel`](../proofs/anec-wedge-bag-k1/src/Main.lean#L1545) | [174 plain, 175 paranoid](../proofs/anec-wedge-bag-k1/receipts.json) | `d5d4f7a65d7d345822071699aff560990eb2e01722e2346423866b02e6bd6bf7`<br>`9e21cfa57ee8e2740e1070932a2b22dd3c3255023ac6f50ac9ec386be7ff76b6` |
| §6.1 Prop 6.1 (A08e Lorentz-jet rigidity) | `[Lean: 1D jet]` | [`anec-small-lorentz`](../proofs/anec-small-lorentz/Challenge.lean#L36) · [`LorentzClass.lorentz_class_rigid`](../proofs/anec-small-lorentz/src/Main.lean#L215) | [144 plain, 145 paranoid](../proofs/anec-small-lorentz/receipts.json) | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5`<br>`f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| §6.1 reused Riccati kernel (`SmallCurvaturePlane.small_curvature_plane`) | `[Lean: 1D jet]` | [`anec-small-plane`](../proofs/anec-small-plane/Challenge.lean#L25) · [`SmallCurvaturePlane.small_curvature_plane`](../proofs/anec-small-plane/src/Main.lean#L306) | [88 plain, 95 paranoid](../proofs/anec-small-plane/receipts.json) | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5`<br>`e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| §§3.2–3.3 refinements, 4 scope, 5.2, 6.1 bridge, $1/2$, companion $15/26$ and $3/4$ with integrable total, 6.2, 7 | `[Analytical]` | Outside the roots | — | Includes actual-switch NEC and separate moment signs; hand proposals in §6.2 remain delimited |

**Reproducing the reductions.** Start with (3), form $R$, differentiate it twice before imposing axis values, and insert $M,J_R$ including the nilpotent blocks into (2). For the normal products use the two eigenvalues and Hessian entries $R'',KR'$ or the dimensionless §5.1 entries; in §5.2 the scaled jet polynomial also follows by differentiating the pressure via conservation. Independent executable reductions are attached to the [pulse](small-curvature.md#81-reproducing-the-tensor-reduction), [mirror and throat](non-frw-anec-counterexamples.review3.md#4-attached-independent-runnable-calculation), [chart](cauchy-chart-counterexamples.md#6-formal-scope-and-reproducibility), [bag](null-complete-bag.review5.md), [cap comparison](null-complete-bag.review7.md) and [jet](lorentz-jet-rigidity.md#reproducing-the-tensor-reduction) records. These check particular formulas, not all revisions, global inequalities or state claims; none was run as a comparator here.

### A.2. Supersession map to archived constituent drafts

This is **v6** of the synthesis. Public [v1](https://github.com/benbromhead/alcubierre_metric/blob/916d338af871b5fbca4c10f6d86eb62cfdfdc0dd/research/papers/non-frw-anec-counterexamples.md) `56685ec5b12553cfda0c8cc5163fcf27d6ff67e08c8e3b30dc0ba8fd89e957e4` precedes the v2 [correctness](non-frw-anec-counterexamples.review.md) and [physics](non-frw-anec-counterexamples.review2.md) target `d8e68a63fd1f8d040e1488288d44e9b2bf3604559317ab76442d967b9c9f5ea5` (reported, intermediate public bytes not recovered). Public [v3](https://github.com/benbromhead/alcubierre_metric/blob/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/non-frw-anec-counterexamples.md) `14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967` is the target of reports [3](non-frw-anec-counterexamples.review3.md) and [4](non-frw-anec-counterexamples.review4.md), **not** this revision. The [earlier defects and reopening](../../logs/20261228T190002Z.md#historical-track-b-evidence) precede v4 `cbe9a2a26bdf3d687f2c1e737f829b0089ba72b6ae9c4f178daed2d4f181b10c`, the target of [5](non-frw-anec-counterexamples.review5.md) and [6](non-frw-anec-counterexamples.review6.md). Their [revise-and-hold closeout](../../logs/20261228T190002Z.md#non-frw-review) stands. Reports [7](non-frw-anec-counterexamples.review7.md) and [8](non-frw-anec-counterexamples.review8.md) concern **v5** `814701f2c5a48426be6af79a8c413390e8261d3a4dccafd3c6e27202364ed87b`. Both support the **simple** active branch at $31/9$ (§3.2), not report 5 §2's “triple” reading; the [v5 disposition](../../logs/20261229T100002Z.md#L259-L330) retains the other objections on those bytes. Neither report reviews v6.

Historical SHA-256 bindings below identify v3 and v4 inputs, **not** today's comparison texts. Relative links follow live files.

| Companion | Historical SHA-256 | Comparison SHA-256 used by v4 | Scope here |
| --- | --- | --- | --- |
| [A02](small-curvature.md) | `26d03a1e43ed0aa77a81154fd30f0199c86032e8f02f043d6c900cba174cc098` | v3 `e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322` | §§1–3, 7; separate mirror proof in A.1 |
| [R20](cauchy-chart-counterexamples.md) | v4 `94d748ebf8d8bbc941fe668a43d652d08b6409822d2f6b6fe1fccf61414adbd7` | v5 `1593bded85dfae38154cf9ed55372237f258020cb141b57c61a96b68eed631b5` | §4; [5](cauchy-chart-counterexamples.review5.md) and [6](cauchy-chart-counterexamples.review6.md) concerned v3 `31ceb7f6…`, [9](cauchy-chart-counterexamples.review9.md) and [10](cauchy-chart-counterexamples.review10.md) concern v5 |
| [R22](null-complete-bag.md) | v2 `92c06febe012f0f0b0d47de0494b1af9d32c9a033bfc421cc7941460ebaa72f7` | v3 `6b1f88e012c20ae3128ea559bc3e0ce48549ada6974db2e910b7211b28cdb50b` | §5; v1 `726fe599…` predates the split checks |
| [R17](lorentz-jet-rigidity.md) | `bcb61a880f4510def43bede0f259104e248b2459d7de70dc794c4e64c4806d44` | v4 `657291567e29d47b7829cff92c1ff33650be17177cdbd850d6c8102848d52acd` | §6; intervening v3 `7184aa9efc8ba46006b0e7a356eae86f5da541a934fc17d888aeadc1343af07c` did not include the endpoint proof |

**Comparison inputs for v5.** Later reports concern these companions, not the present synthesis. For R20 the intervening v4 reviews [7](cauchy-chart-counterexamples.review7.md) and [8](cauchy-chart-counterexamples.review8.md) sit between the two pairs in the historical row. These are scoped comparisons, not imported certifications.

| Companion | SHA-256 of comparison text | Scope and later reports |
| --- | --- | --- |
| R11 v4 | `9ec42c65e46e51008f327f719444a80cdfe88b2a48da01e4344e8438a8c32892` | §§7.1–7.6, aperture, signs and offsets; [6](small-curvature.review6.md), [7](small-curvature.review7.md) |
| R20 v6 | `5044d0a0b4faa1649364d36fe0686f665c91264d5c031c29cadc7c17293618b3` | §§3–4, cuts, throat and scalar assignment; [11](cauchy-chart-counterexamples.review11.md), [12](cauchy-chart-counterexamples.review12.md) |
| R22 v4 | `c5ec6fa001a232b47fbd4e83083befeb26c51924a390bcb1b886dcab89625cf1` | §§4–5, cap and signed split; [7](null-complete-bag.review7.md), [8](null-complete-bag.review8.md) |
| R17 v5 | `edeae436141633df3598f01e40338912fa01cc23107e17478563d94019f65803` | §§2–3, two analytical ranges and metric bridge; [8](lorentz-jet-rigidity.review8.md), [9](lorentz-jet-rigidity.review9.md) |

**Comparison inputs for v6.** The preceding table remains historical. The current comparisons use:

| Input | SHA-256 | Analytical scope, not additional receipts |
| --- | --- | --- |
| [R11 v5](small-curvature.md) | `ba5c5f3b816f23e73e37353eaac2a55ad6199222d2c013e55fd92731ce13ad7a` | §§7.3–7.6.2; two-null construction and pure Euler comparison. The connected-width and tilted cuts in §3.2 are separate journal arguments. |
| [R17 v6](lorentz-jet-rigidity.md) | `4dbeffcb87f9b21326572783b770375a5d5ab5b0f80dd27e9d27003810fa9e98` | §2 through $15/26$ with (26)–(28), §3 single-profile bridge. The $L^1$ comparison in §6.1 is separate; no free traceless stress, no general chart or state conclusion. |
| [R19](frw-classification.md) | `5953222a30ed5ec0bd5417a4371af8fc96303b88df59fd74d5b29f3de0d592f2` | §2 I versus II; closed recipes in §4.1 and sign tests in §5. |
| [R20 v7](cauchy-chart-counterexamples.md) | `e5a502844497a2cbeb02e4409139382be2be88827f7e2b1396e2f3d81600b5f2` | §§3.4–3.5, 4.4; [13](cauchy-chart-counterexamples.review13.md), [14](cauchy-chart-counterexamples.review14.md). Fixed cuts and incident clocks, not arbitrary extensions or a state on every cut. |
| [R22 v5](null-complete-bag.md) | `6cd05d0e1a10e12cc5a879770834724f127d6220abf26c28b02c169ee12c8378` | §§3, 5.1–5.4; force regularity, allocations and invariant maxima. Neither a smooth-potential source nor an extension of R20. |

### A.3. Open external blockers and reproducibility limits (R1, R8, S11a, S12)

Replay instructions, the historical manifest warning and archive limitations are documented in [`research/proofs.md`](../proofs.md). The recorded plain acceptances order the plane kernel, pulse, Lorentz jet, throat, corner, G3, bag kernel, shifted wave, bag and mirror. This is **not** an ordered history of private drafts or proof edits. In particular [the first backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) exposed the bag kernel, not yet the full [bag export](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag). The earlier full run was internal-only, not replayable there. Separate mathematical and physical checks with independent calculations on **this digest** remain required (S12a); no older verdict transfers.

- **R1 / S12b (Independent clean replay and pre-backfill history):** The receipts above are local comparator records against exported inputs, not independent third-party clean replays, authenticated historical dependency/import caches, exact checker build records, or a cryptographically signed pre-backfill revision sequence.
- **R8 / S12c (Human specialist review):** All attached review reports across constituent drafts are AI agent reviews, not peer review. **Independent human specialist review in quantum field theory on curved spacetime remains mandatory before any external submission.**
- **S11 (Primary-text limits):** Fischetti–Hartle–Hu 1979, Starobinsky 1980 and Anderson 1983–84 remain unchecked at equation level. Brown–Cassidy [7] was access-restricted and the Simon [10] scan not independently readable here. See the [earlier source check](../../logs/20261228T190002Z.md#additional-independent-checks) on [10, §§V–VI, p. 3730]; this 1990 citation must not be conflated with later cosmological applications. Neither unchecked source supports a bound or priority claim here. The reduction-of-order comparison uses [11].

---

## References

1. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/abs/0705.3193), *Physical Review D* **76**, 064001 (2007), arXiv:0705.3193.
2. É. É. Flanagan and R. M. Wald, [Does backreaction enforce the averaged null energy condition in semiclassical gravity?](https://arxiv.org/abs/gr-qc/9602052), *Physical Review D* **54**, 6233 (1996), arXiv:gr-qc/9602052.
3. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/abs/0910.5925), *Physical Review D* **81**, 024039 (2010), arXiv:0910.5925.
4. D. Urban and K. D. Olum, [Spacetime averaged null energy condition](https://arxiv.org/abs/1002.4689), *Physical Review D* **81**, 124004 (2010), arXiv:1002.4689.
5. Å. Folkestad and S. Hernández-Cuenca, [Conformal rigidity from focusing](https://arxiv.org/abs/2106.09037), *Classical and Quantum Gravity* **38**, 195017 (2021), arXiv:2106.09037.
6. E.-A. Kontou and K. D. Olum, [Proof of the averaged null energy condition in a classical curved spacetime using a null-projected quantum inequality](https://arxiv.org/abs/1507.00297), *Physical Review D* **92**, 124009 (2015), arXiv:1507.00297.
7. L. S. Brown and J. P. Cassidy, [Stress tensors and their trace anomalies in conformally flat space-time](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.16.1712), *Physical Review D* **16**, 1712 (1977).
8. M. Asorey, E. V. Gorbar and I. L. Shapiro, [Universality and Ambiguities of the Conformal Anomaly](https://arxiv.org/abs/hep-th/0307187), *Classical and Quantum Gravity* **21**, 163 (2004), arXiv:hep-th/0307187.
9. S. W. Hawking, T. Hertog and H. S. Reall, [Trace anomaly driven inflation](https://arxiv.org/abs/hep-th/0010232), *Physical Review D* **63**, 083504 (2001), arXiv:hep-th/0010232.
10. J. Z. Simon, [Higher-derivative Lagrangians, nonlocality, problems, and solutions](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.41.3720), *Physical Review D* **41**, 3720 (1990).
11. L. Parker and J. Z. Simon, [Einstein equation with quantum corrections reduced to second order](https://arxiv.org/abs/gr-qc/9211002), *Physical Review D* **47**, 1339 (1993), arXiv:gr-qc/9211002.
12. J. Santos, J. S. Alcaniz, M. J. Rebouças and F. C. Carvalho, [Energy conditions in $f(R)$-gravity](https://arxiv.org/abs/0708.0411), *Physical Review D* **76**, 083513 (2007), arXiv:0708.0411.
13. L. Grisa and O. Pujolàs, [Dressed domain walls and holography](https://arxiv.org/abs/0712.2786), *Journal of High Energy Physics* **0806**, 059 (2008), arXiv:0712.2786.
14. E. Ayón-Beato and M. Hassaïne, [Higher-dimensional AdS waves and pp-waves with conformally related sources](https://arxiv.org/abs/hep-th/0612068), *Physical Review D* **75**, 064025 (2007), arXiv:hep-th/0612068.
15. A. Bachelot, [Waves in the Witten bubble of nothing and the Hawking wormhole](https://arxiv.org/abs/1601.03682), *Communications in Mathematical Physics* **351**, 599–651 (2017), arXiv:1601.03682.
16. M. R. Mehdizadeh, A. H. Ziaie and F. S. N. Lobo, [Trace anomaly contributions to semi-classical wormhole geometries](https://arxiv.org/abs/2509.04049), *Physical Review D* **113**, 064008 (2026), arXiv:2509.04049.
17. N. Pinamonti, [Conformal generally covariant quantum field theory: The scalar field and its Wick products](https://arxiv.org/abs/0806.0803), *Communications in Mathematical Physics* **288**, 1117–1135 (2009), arXiv:0806.0803.
18. A. Chamblin and G. W. Gibbons, [Supergravity on the brane](https://arxiv.org/abs/hep-th/9909130), *Physical Review Letters* **84**, 1090–1093 (2000), arXiv:hep-th/9909130.
19. E. D. Carlson, P. R. Anderson, J. R. Einhorn, B. Hicks and A. J. Lundeen, [Future singularities if the universe underwent Starobinsky inflation in the past](https://arxiv.org/abs/1607.01699), arXiv:1607.01699 (2016).
20. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/abs/1704.00353), *Communications in Mathematical Physics* **359**, 937–949 (2018), arXiv:1704.00353.
21. D. E. Afanasev and M. O. Katanaev, [Lorentz-invariant cosmologies and black holes](https://doi.org/10.1140/epjc/s10052-026-16100-5), *The European Physical Journal C* **86**, 826 (2026). [Primary text](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98).
22. T. Jacobson, G. Kang and R. C. Myers, [Increase of black hole entropy in higher curvature gravity](https://arxiv.org/abs/gr-qc/9503020), *Physical Review D* **52**, 3518 (1995), arXiv:gr-qc/9503020.
23. E. Woolgar and W. Wylie, [Curvature-dimension bounds for Lorentzian splitting theorems](https://arxiv.org/abs/1707.09058), *Journal of Geometry and Physics* **132**, 131–145 (2018), arXiv:1707.09058.
24. G. J. Galloway, [Maximum principles for null hypersurfaces and null splitting theorems](https://arxiv.org/abs/math/9909158), *Annales Henri Poincaré* **1**, 543–567 (2000), arXiv:math/9909158.
25. E.-A. Kontou and K. Sanders, [Energy conditions in general relativity and quantum field theory](https://arxiv.org/abs/2003.01815), *Classical and Quantum Gravity* **37**, 193001 (2020), arXiv:2003.01815.
26. F. S. N. Lobo and M. A. Oliveira, [Wormhole geometries in $f(R)$ modified theories of gravity](https://arxiv.org/abs/0909.5539), *Physical Review D* **80**, 104012 (2009), arXiv:0909.5539.
27. P. Martín-Moruno and M. Visser, [Classical and semi-classical energy conditions](https://arxiv.org/pdf/1702.05915), arXiv:1702.05915 (2017), §2.1.
